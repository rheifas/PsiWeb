-- PsiWeb - Modelo relacional de referência (MySQL 8.0.16+)
-- Projeto acadêmico de modelagem: executar e validar em ambiente de testes.
-- As restrições CHECK são efetivamente aplicadas a partir do MySQL 8.0.16.

CREATE DATABASE IF NOT EXISTS psiweb
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE psiweb;

CREATE TABLE usuario (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(180) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NOT NULL,
    status ENUM('ATIVO','BLOQUEADO','INATIVO') NOT NULL DEFAULT 'ATIVO',
    criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE perfil (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(60) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE permissao (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    codigo VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE usuario_perfil (
    usuario_id BIGINT NOT NULL,
    perfil_id BIGINT NOT NULL,
    PRIMARY KEY(usuario_id,perfil_id),
    FOREIGN KEY(usuario_id) REFERENCES usuario(id),
    FOREIGN KEY(perfil_id) REFERENCES perfil(id)
) ENGINE=InnoDB;

CREATE TABLE perfil_permissao (
    perfil_id BIGINT NOT NULL,
    permissao_id BIGINT NOT NULL,
    PRIMARY KEY(perfil_id,permissao_id),
    FOREIGN KEY(perfil_id) REFERENCES perfil(id),
    FOREIGN KEY(permissao_id) REFERENCES permissao(id)
) ENGINE=InnoDB;

CREATE TABLE psicologo (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    usuario_id BIGINT UNIQUE NULL,
    nome VARCHAR(140) NOT NULL,
    crp VARCHAR(30) NOT NULL UNIQUE,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    FOREIGN KEY(usuario_id) REFERENCES usuario(id)
) ENGINE=InnoDB;

CREATE TABLE paciente (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    usuario_id BIGINT UNIQUE NULL,
    nome VARCHAR(140) NOT NULL,
    contato VARCHAR(180),
    status ENUM('ATIVO','INATIVO') NOT NULL DEFAULT 'ATIVO',
    FOREIGN KEY(usuario_id) REFERENCES usuario(id)
) ENGINE=InnoDB;

CREATE TABLE area_atuacao (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE psicologo_area (
    psicologo_id BIGINT NOT NULL,
    area_id BIGINT NOT NULL,
    PRIMARY KEY(psicologo_id,area_id),
    FOREIGN KEY(psicologo_id) REFERENCES psicologo(id),
    FOREIGN KEY(area_id) REFERENCES area_atuacao(id)
) ENGINE=InnoDB;

CREATE TABLE vinculo_profissional (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    psicologo_id BIGINT NOT NULL,
    paciente_id BIGINT NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(psicologo_id) REFERENCES psicologo(id),
    FOREIGN KEY(paciente_id) REFERENCES paciente(id),
    INDEX idx_vinculo_psicologo_paciente(psicologo_id,paciente_id)
) ENGINE=InnoDB;

CREATE TABLE disponibilidade (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    psicologo_id BIGINT NOT NULL,
    inicio DATETIME NOT NULL,
    fim DATETIME NOT NULL,
    CHECK(inicio < fim),
    FOREIGN KEY(psicologo_id) REFERENCES psicologo(id),
    INDEX idx_disp_psico_intervalo(psicologo_id,inicio,fim)
) ENGINE=InnoDB;

CREATE TABLE agendamento (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    psicologo_id BIGINT NOT NULL,
    paciente_id BIGINT NOT NULL,
    inicio DATETIME NOT NULL,
    fim DATETIME NOT NULL,
    status ENUM('PENDENTE','CONFIRMADO','CANCELADO','REALIZADO','EXPIRADO') NOT NULL DEFAULT 'PENDENTE',
    CHECK(inicio < fim),
    FOREIGN KEY(psicologo_id) REFERENCES psicologo(id),
    FOREIGN KEY(paciente_id) REFERENCES paciente(id),
    INDEX idx_agenda_psicologo(psicologo_id,inicio,fim,status)
) ENGINE=InnoDB;

CREATE TABLE atendimento (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    agendamento_id BIGINT NOT NULL UNIQUE,
    registrado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'CONCLUIDO',
    FOREIGN KEY(agendamento_id) REFERENCES agendamento(id)
) ENGINE=InnoDB;

CREATE TABLE lembrete (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    agendamento_id BIGINT NOT NULL,
    envio_previsto DATETIME NOT NULL,
    enviado_em DATETIME NULL,
    status ENUM('PENDENTE','PROCESSANDO','ENVIADO','FALHOU','CANCELADO') NOT NULL DEFAULT 'PENDENTE',
    FOREIGN KEY(agendamento_id) REFERENCES agendamento(id),
    INDEX idx_lembrete_fila(status,envio_previsto)
) ENGINE=InnoDB;

CREATE TABLE registro_auditoria (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    usuario_id BIGINT NULL,
    acao VARCHAR(80) NOT NULL,
    entidade VARCHAR(80) NOT NULL,
    entidade_id BIGINT NULL,
    instante DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(usuario_id) REFERENCES usuario(id)
) ENGINE=InnoDB;

-- Integridade e ciclo de vida:
-- As associações de composição Psicologo-Disponibilidade,
-- Agendamento-Atendimento e Agendamento-Lembrete não utilizam
-- ON DELETE CASCADE no banco físico. As FKs aplicam RESTRICT/NO ACTION
-- (comportamento padrão do InnoDB), preservando o histórico e evitando
-- exclusões acidentais. Inativação e retenção devem ser tratadas
-- pelas regras de negócio da aplicação, com trilha de auditoria.
--
-- Os status de usuario, paciente, agendamento e lembrete usam ENUM,
-- de acordo com os tipos enumerados correspondentes no modelo UML.
-- Exceção: atendimento.status é VARCHAR(30) e corresponde a String na UML.
--
-- Regras entre registros, incluindo sobreposição de horários,
-- autorização e transições de estado, exigem validação transacional
-- na camada de aplicação; não são garantidas apenas por este DDL.

