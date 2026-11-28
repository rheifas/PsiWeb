# Contratos da aplicação

Os nomes abaixo são utilizados nos pacotes e nas sequências. Os serviços coordenam os casos de uso. As interfaces de persistência são declaradas na aplicação e implementadas pela infraestrutura.

| Serviço ou interface | Operações e responsabilidade |
| --- | --- |
| ServicoAutenticacao | autenticar(email, senha), verificar o hash e a situação da conta |
| ServicoAutorizacao | carregarPermissoes(usuario), validarPermissao(ator, operacao), conferirVinculoEPermissao(ator, agendamentoId) |
| ServicoCadastro | atualizarPerfilProprio(ator, nome, areas), resolver o psicólogo pela conta e aplicar os limites de RF-004 |
| ServicoAgenda | agendar(ator, psicologo, paciente, intervalo), consultarPropriaAgenda(ator, periodo), confirmar(ator, agendamentoId), expirarPendentes(agora) |
| ServicoAtendimento | registrar(ator, agendamentoId), assegurar autorização, unicidade e transação com a realização do agendamento |
| ServicoNotificacoes | programarLembrete(agendamento), processarPendentes(agora), adquirir o trabalho e registrar o resultado de RN-010 |
| RepositorioUsuario | buscarPorEmail(email) |
| RepositorioPsicologo | buscarPorUsuario(usuarioId), salvarPerfil(psicologo) |
| RepositorioPaciente | buscarPorUsuario(usuarioId) |
| RepositorioVinculoProfissional | verificarVinculoAtivo(psicologo, paciente) |
| RepositorioDisponibilidade | verificarDisponibilidade(psicologo, intervalo) |
| RepositorioAgendamento | verificarConflito(psicologo, intervalo), salvar(agendamento), consultar(id), listarPorPaciente(pacienteId, periodo), atualizarStatus(id, status), expirarPendentes(agora) |
| RepositorioAtendimento | existePorAgendamento(id), salvar(atendimento) |
| RepositorioLembrete | listarPendentes(agora), adquirirPendente(id), registrarResultado(id, status, enviadoEm) |
| GatewayNotificacao | enviar(chaveCorrelacao, destinatario, mensagemAdministrativa) |

As operações mutáveis também registram auditoria. Consultas de conflitos e alterações de situação exigem revalidação na mesma transação na futura implementação. adquirirPendente realiza uma alteração condicional de PENDENTE para PROCESSANDO e informa se a aquisição foi bem sucedida.

No modelo de domínio, Psicologo.atualizarPerfilProprio representa a alteração permitida dos dados profissionais. Agendamento.confirmar, Agendamento.expirar e Agendamento.marcarRealizado representam as transições de estado. Lembrete.iniciarProcessamento, Lembrete.marcarEnviado, Lembrete.marcarFalha e Lembrete.cancelar representam o resultado do processamento.
