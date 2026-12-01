# Revisão cruzada dos artefatos
A revisão confronta o dossiê 1.6, as fontes UML, o DDL, o dicionário, a matriz e o roteiro. As decisões são submetidas à validação do líder.

| Ponto | Correspondência |
| --- | --- |
| Perfil próprio | RF-004, UC-03, Psicologo.atualizarPerfilProprio, casos de uso e serviço de cadastro |
| Própria agenda | RF-015, UC-04, sequência de agenda, RepositorioPaciente e RepositorioAgendamento |
| Prazo | RF-009, RN-009, Agendamento.expirar, máquina de estados e disparador temporal |
| Lembrete | RF-013, RN-008, RN-010, StatusLembrete, componentes, DDL, DER e dicionário |
| Contratos | Nomes dos serviços e repositórios uniformes entre sequências, comunicação, pacotes e catálogo |
| Documentação | Matriz com 15 RF e 7 RNF, roteiro para dois apresentadores e README com caminhos vigentes |

A compilação confirma que a sintaxe das fontes é aceita pelo PlantUML. A comparação estrutural confirma as correspondências verificadas entre DDL, DER, dicionário e matriz. Essas verificações não substituem testes funcionais, transacionais, de concorrência, de acessibilidade ou de integração de uma aplicação.

Os nomes, as matrículas, as contribuições da equipe, a validação do líder e a gravação permanecem sob responsabilidade dos participantes.


## Conferência adicional da revisão 1.6

- Os parâmetros `senha: String`, `codigo: String`, `nome: String`, `areas: Set<AreaAtuacao>`, `intervalo: Intervalo` e `agora: DateTime` estão presentes na fonte `03_classes.puml`.
- `Intervalo` está declarado como objeto de valor sem tabela própria; não altera as 15 tabelas do DDL.
- `12_componentes.puml` nomeia `ServicoAutenticacao`, `ServicoAutorizacao`, suas interfaces e portas de persistência/notificação. Interfaces **requeridas** e **fornecidas** são explicitadas; só os adaptadores se ligam ao MySQL e ao provedor de e-mail.
- Figuras 3 e 12, descrições do dossiê, CA-RNF-006 e documentos auxiliares devem permanecer sincronizados com os arquivos de origem.


## Revisão cruzada complementar — 1.8

- UC-02 e UC-03 receberam os mesmos títulos no diagrama e no texto do dossiê; UC-08 é acionado pelo disparador, depois de UC-04 programar o lembrete em situação PENDENTE após confirmação.
- RF-002 e RF-003 agora correspondem às operações de Usuario/Perfil, cuja orquestração administrativa foi atribuída a ServicoGestaoAcesso.
- As RN-001 a RN-010 têm linhas próprias na matriz, com ligação a UC, classes, persistência e teste conceitual; qualidade dos RF foi individualizada.
- Pacotes apresentam componentes ou classes internas; implantação representa ambientes de execução conceituais e rotina temporal interna.
- As 14 fontes foram conferidas sintaticamente na elaboração 1.8. A reexecução do validador PowerShell no Windows e a validação do grupo permanecem necessárias.
