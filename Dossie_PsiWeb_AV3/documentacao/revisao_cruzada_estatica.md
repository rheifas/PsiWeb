# PsiWeb — Revisão cruzada estática (22/11/2026)

**Base examinada:** pacote `Dossie_PsiWeb_AV3_Dossie_Referencias_Atualizados.zip`. Esta revisão confronta requisitos, casos de uso, classes, interações, arquitetura, DER/DDL e matriz; não é execução de código.

## Verificações consistentes

- SQL: **15 tabelas e 57 colunas**; todas estão representadas no CSV do dicionário de dados com nomes de tabela/coluna idênticos.
- Matriz: **14 requisitos funcionais e 7 não funcionais**, com referências às **15 tabelas** do SQL.
- Casos de uso: **UC-01 a UC-09** presentes no diagrama e ligados na matriz.
- Persistência: estados e domínios de `usuario`, `paciente`, `agendamento`, `lembrete` correspondem aos enums das classes; `atendimento.status` continua `VARCHAR(30)`/`String`.
- Há 14 fontes PlantUML e 14 imagens PNG no pacote. Contagem e presença dos arquivos verificadas, mas a equivalência com a renderização oficial PlantUML ainda depende de teste.

## Divergências corrigidas nesta revisão

1. **RF-008 / UC-04:** `06_seq_agendamento.puml` inclui a checagem explícita de autorização e vínculo ativo, além de disponibilidade e conflito; `08_comunicacao.puml` reflete as mesmas mensagens.
2. **RF-010 / UC-05 / RN-007:** `07_seq_atendimento.puml` exige agendamento `CONFIRMADO`, impede duplicidade e registra atendimento + transição para `REALIZADO` em uma transação conceitual; `03_classes.puml` acrescenta `Agendamento.marcarRealizado()`.
3. **RF-013 / UC-08:** `12_componentes.puml` distingue a programação de um lembrete pela agenda do processamento por disparador temporal, respeitando elegibilidade e minimização de dados.
4. **Matriz:** referências de RF-008, RF-009, RF-010, RF-013 ajustadas; RNF-006 agora cita interfaces existentes (`RepositorioUsuario`, `RepositorioAgendamento`, `GatewayNotificacao`) e não declara a correção de pacotes como pendente.
5. **Dossiê:** fluxo e pós-condições de UC-05, descrições de artefatos, mapeamentos das associações/atributo `criadoEm` e registro da revisão atualizados.

## Estado e limites da validação

- **Concluído:** revisão estática das referências essenciais e checagem automática de integridade das tabelas/colunas e dos identificadores RF/RNF.
- **Não executado:** importação do SQL em MySQL 8.0.16+; compilação direta dos 14 arquivos `.puml` com PlantUML; validação operacional das regras de autorização, transações e concorrência.
- **Imagens atualizadas:** os PNGs alterados nesta etapa são visualizações equivalentes elaboradas localmente; recompilar as fontes no PlantUML e comparar antes de submeter.
- **Para o fim:** incorporação das imagens no Word, evidências reais dos integrantes, repositório com commits e gravação do vídeo-pitch.

Nenhuma mudança foi feita no arquivo SQL ou no DER nesta revisão.
