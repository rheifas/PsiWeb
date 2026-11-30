# Contratos da aplicação

Os nomes abaixo são utilizados nos pacotes e nas sequências. Os serviços coordenam os casos de uso. As interfaces de persistência são declaradas na aplicação e implementadas pela infraestrutura.

| Serviço ou interface | Operações e responsabilidade |
| --- | --- |
| ServicoAutenticacao | autenticar(email: String, senha: String), verificar o hash e a situação da conta |
| ServicoAutorizacao | carregarPermissoes(usuario), validarPermissao(ator, operacao), conferirVinculoEPermissao(ator, agendamentoId) |
| ServicoCadastro | atualizarPerfilProprio(ator: Usuario, nome: String, areas: Set<AreaAtuacao>), resolver o psicólogo pela conta e aplicar os limites de RF-004 |
| ServicoAgenda | agendar(ator: Usuario, psicologo: Psicologo, paciente: Paciente, intervalo: Intervalo), consultarPropriaAgenda(ator, periodo), confirmar(ator, agendamentoId), expirarPendentes(agora: DateTime) |
| ServicoAtendimento | registrar(ator, agendamentoId), assegurar autorização, unicidade e transação com a realização do agendamento |
| ServicoNotificacoes | programarLembrete(agendamento), processarPendentes(agora: DateTime), adquirir o trabalho e registrar o resultado de RN-010 |
| RepositorioUsuario | buscarPorEmail(email) |
| RepositorioPsicologo | buscarPorUsuario(usuarioId), salvarPerfil(psicologo) |
| RepositorioPaciente | buscarPorUsuario(usuarioId) |
| RepositorioVinculoProfissional | verificarVinculoAtivo(psicologo, paciente) |
| RepositorioDisponibilidade | verificarDisponibilidade(psicologo: Psicologo, intervalo: Intervalo) |
| RepositorioAgendamento | verificarConflito(psicologo: Psicologo, intervalo: Intervalo), salvar(agendamento), consultar(id), listarPorPaciente(pacienteId, periodo), atualizarStatus(id, status), expirarPendentes(agora: DateTime) |
| RepositorioAtendimento | existePorAgendamento(id), salvar(atendimento) |
| RepositorioLembrete | listarPendentes(agora), adquirirPendente(id), registrarResultado(id, status, enviadoEm) |
| GatewayNotificacao | enviar(chaveCorrelacao, destinatario, mensagemAdministrativa) |

As operações mutáveis também registram auditoria. Consultas de conflitos e alterações de situação exigem revalidação na mesma transação na futura implementação. adquirirPendente realiza uma alteração condicional de PENDENTE para PROCESSANDO e informa se a aquisição foi bem sucedida.

No modelo de domínio, Psicologo.atualizarPerfilProprio representa a alteração permitida dos dados profissionais. Agendamento.confirmar, Agendamento.expirar e Agendamento.marcarRealizado representam as transições de estado. Lembrete.iniciarProcessamento, Lembrete.marcarEnviado, Lembrete.marcarFalha e Lembrete.cancelar representam o resultado do processamento.

## Tipagem das operações e objeto de valor Intervalo (revisão 1.6)

A UML declara `Usuario.autenticar(senha: String): Boolean`, `Perfil.autoriza(codigo: String): Boolean`, `Psicologo.atualizarPerfilProprio(nome: String, areas: Set<AreaAtuacao>): void`, `Disponibilidade.contem(intervalo: Intervalo): Boolean` e `Agendamento.expirar(agora: DateTime): void`.

`Intervalo` é um **objeto de valor imutável**, formado por `inicio: DateTime` e `fim: DateTime`, com invariante `inicio < fim` e sem identidade persistente própria. A convenção temporal é `[inicio, fim)`, útil para checar sobreposições. `Disponibilidade.contem` retorna verdadeiro quando o período recebido está inteiramente contido na janela cadastrada. O tipo não cria uma nova tabela: os instantes são persistidos nos registros de disponibilidade e agendamento.

**Assinaturas de serviços (contratos conceituais):** `ServicoAutenticacao.autenticar(email: String, senha: String)` e `ServicoAutorizacao.validarPermissao(ator: Usuario, operacao: String)` mantêm a autenticação e autorização coordenadas na aplicação. `ServicoCadastro.atualizarPerfilProprio(ator: Usuario, nome: String, areas: Set<AreaAtuacao>)`; `ServicoAgenda.agendar(ator: Usuario, psicologo: Psicologo, paciente: Paciente, intervalo: Intervalo)`, `ServicoAgenda.expirarPendentes(agora: DateTime)` e `ServicoNotificacoes.processarPendentes(agora: DateTime)` recebem tipos verificáveis, sem supor que o sistema esteja implementado.

## Serviços, interfaces e adaptadores (revisão 1.6)

No diagrama de componentes, `ServicoAutenticacao` fornece `IAutenticacao`, `ServicoAutorizacao` fornece `IAutorizacao` e os demais serviços fornecem interfaces de caso de uso. A API **requer** essas interfaces. As operações dos serviços **requerem** interfaces de repositório e `GatewayNotificacao`, declaradas na aplicação. A figura reúne graficamente os oito contratos de repositório sob `Repositorios` somente para legibilidade; os nomes individuais permanecem na UML de pacotes e no catálogo. Os **Adaptadores SQL fornecem** os contratos de persistência e são os únicos componentes representados acessando diretamente o MySQL; o **Adaptador de e-mail fornece** o `GatewayNotificacao` e se conecta ao provedor externo por canal protegido. Serviços não se conectam diretamente ao MySQL ou ao provedor.
