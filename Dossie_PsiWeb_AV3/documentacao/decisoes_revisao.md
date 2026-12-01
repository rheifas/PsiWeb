# Decisões da revisão para validação do líder

Esta revisão 1.6 conclui a tipagem dos parâmetros e explicita a inversão de dependências na visão de componentes, preservando as regras de negócio indicadas no dossiê. As decisões abaixo integram a proposta de análise e projeto que será submetida à validação do líder antes de qualquer incorporação à main.

## Perfil profissional

RF-004 e UC-03 permitem que o psicólogo autenticado edite somente o nome e as áreas de atuação do próprio cadastro ativo. O sistema identifica o cadastro pela conta autenticada, exige a permissão correspondente e registra a alteração na auditoria. A edição exige áreas cadastradas, sem associações duplicadas. CRP, situação, vínculo com a conta, perfis e permissões permanecem sob controle administrativo. Um psicólogo não pode alterar o cadastro de outro profissional.

## Consulta da própria agenda

RF-015 complementa UC-04. O paciente autenticado informa um período válido. O serviço localiza o paciente pela conta da sessão e consulta exclusivamente seus agendamentos. Um identificador arbitrário recebido da interface não define o escopo da consulta. O retorno contém profissional, intervalo e situação, sem registros de atendimento ou dados de terceiros. Ausência de agendamentos produz uma lista vazia. Ausência de cadastro vinculado ou de autorização impede a consulta.

## Expiração de agendamentos

RN-009 estabelece que um agendamento PENDENTE expira quando o instante atual alcança seu início. A criação exige início futuro. A confirmação exige autorização, situação PENDENTE e instante atual anterior ao início. No limite exato, a expiração prevalece. A rotina temporal verifica pendências vencidas, e a própria confirmação revalida o prazo, evitando depender da frequência dessa rotina. A transição condicional é atômica e auditada. CONFIRMADO não expira automaticamente, pois ausência e realização não são equivalentes. CANCELADO, REALIZADO e EXPIRADO não retornam a PENDENTE por esse fluxo.

## Processamento dos lembretes

RN-010 prevê uma tentativa automática por lembrete. O disparador seleciona registros PENDENTES cujo envio previsto foi atingido e cujo agendamento permanece CONFIRMADO, antes de seu início. Um lembrete inelegível passa a CANCELADO. A aquisição do trabalho altera PENDENTE para PROCESSANDO de forma atômica, permitindo que somente um trabalhador obtenha o registro.

O envio usa GatewayNotificacao e uma chave de correlação baseada no identificador do lembrete. Uma resposta de aceitação produz ENVIADO e preenche enviadoEm. Uma falha ou resposta incerta, inclusive timeout, produz FALHOU, sem reenvio automático. FALHOU não comprova ausência de entrega, e ENVIADO representa aceitação pelo serviço externo, não leitura pelo destinatário. A chave de correlação não representa garantia de idempotência do fornecedor.

Um registro PROCESSANDO deixado por interrupção exige reconciliação administrativa antes de qualquer nova ação, sem retorno automático a PENDENTE. Essa política evita presumir entrega exatamente uma vez. A recuperação operacional dessa situação pertence à implementação futura. Novos envios manuais não integram o escopo desta revisão.

## Correspondência dos artefatos

O catálogo possui 15 requisitos funcionais, 7 requisitos não funcionais, 10 regras de negócio e 9 casos de uso. As 14 fontes UML continuam editáveis. O banco mantém 15 tabelas e 57 campos. O domínio de lembrete.status acrescenta PROCESSANDO no DDL, no DER, no dicionário e na classe enumerada.

O script DDL descreve a criação de uma base nova de testes. Não é uma migração de banco existente. Os resultados anteriores em MariaDB pertencem à versão anterior do esquema e não comprovam a execução desta revisão em MySQL.

## Decisões de tipagem e arquitetura (1.6)

As cinco operações de domínio listadas em `contratos_aplicacao.md` agora possuem parâmetros tipados. A coleção `Set<AreaAtuacao>` evita representação duplicada das áreas informadas, sem substituir as regras de autorização. `Intervalo` é um valor temporal imutável, com `[inicio, fim)` e `inicio < fim`, sem tabela própria. A visão de componentes passa a identificar interfaces fornecidas e requeridas, `ServicoAutenticacao` e `ServicoAutorizacao` como serviços separados e adaptadores SQL/e-mail como únicos acessos diretos às tecnologias externas.

As novas imagens de classes e componentes foram regeneradas a partir das fontes editáveis. O diagrama de componentes exibe os oito repositórios como um **agrupamento visual**; os contratos reais continuam nomeados individualmente no diagrama de pacotes. A correção não altera o script SQL nem comprova que o novo desenho tenha sido implementado.


## Revisão 1.8 (01/12/2026)
- UC-02/03/08 uniformizados com dossiê; UC-04 programa lembrete após confirmação, UC-08 apenas processa.
- Usuario, Perfil e ServicoGestaoAcesso explicitam ações administrativas e autorização.
- Pacotes com elementos próprios, componentes de serviços funcionais separados e implantação com ambientes de execução conceituais.
- Dez RN incluídas como linhas de rastreabilidade; qualidade dos RF individualizada.
- 04_objetos e 13_implantacao regenerados em maior resolução.
- Evidências prévias não significam execução nova de banco; confirmação das atividades da equipe permanece necessária.
