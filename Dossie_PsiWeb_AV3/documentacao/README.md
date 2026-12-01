# Documentação complementar — PsiWeb

**Dossiê documental vigente: 1.8 (01/12/2026).** Esta pasta reúne os documentos auxiliares da AV3 de Análise Orientada a Objetos. A entrega é um **projeto de modelagem**, não uma aplicação implementada.

## Onde encontrar os arquivos

Os caminhos abaixo são relativos a `Dossie_PsiWeb_AV3/documentacao/`:

| Artefato | Link |
| --- | --- |
| Dossiê Word 1.8 | [DossiePsiWebAV3_v1_8.docx](../DossiePsiWebAV3_v1_8.docx) |
| Dossiê PDF 1.8 | [DossiePsiWebAV3_v1_8.pdf](../DossiePsiWebAV3_v1_8.pdf) |
| Slides do pitch | [SlidesPitchPsiWebAV3.pptx](../SlidesPitchPsiWebAV3.pptx) |
| Roteiro do pitch | [roteiro_pitch.md](../apresentacao/roteiro_pitch.md) |
| Fontes UML editáveis | [Arquivos PlantUML](../diagramas/Arquivos%20PlantUML/) |
| Exportações PNG | [Exportacoes](../diagramas/Exportacoes/) |
| DDL do banco | [PsiWeb_SQL_v1_2.sql](../banco/PsiWeb_SQL_v1_2.sql) |
| Dicionário de dados | [dicionario_dados.csv](dicionario_dados.csv) |
| Matriz de rastreabilidade | [matriz_rastreabilidade.csv](matriz_rastreabilidade.csv) |
| Contratos | [contratos_aplicacao.md](contratos_aplicacao.md) |
| Decisões de revisão | [decisoes_revisao.md](decisoes_revisao.md) |
| Revisão cruzada | [revisao_cruzada_estatica.md](revisao_cruzada_estatica.md) |
| Conferência de entrega | [conferencia_entrega.md](conferencia_entrega.md) |
| Relatório técnico | [RELATORIO_VALIDACAO_TECNICA.md](../validacao/RELATORIO_VALIDACAO_TECNICA.md) |

## Conteúdo e evolução

A modelagem contempla **15 RF, 7 RNF, 10 regras de negócio, 9 casos de uso, 14 fontes UML e 14 exportações PNG**. O DDL e o dicionário representam **15 tabelas e 57 campos**. Os arquivos CSV utilizam **UTF-8** e separador **ponto e vírgula (`;`)**.

Na revisão **1.6**, a modelagem consolidou parâmetros tipados nas operações, o objeto de valor `Intervalo`, interfaces e adaptadores de infraestrutura, além das figuras de classes e componentes. A revisão documental **1.7** identificou os seis integrantes e registrou suas funções e atuações na seção 14 do dossiê. Os relatórios técnicos da revisão 1.6 permanecem como **histórico de validação**, não como comprovação de testes da versão documental 1.8.

## Limites e providências finais

- A compilação do PlantUML e a inspeção das imagens não comprovam correção funcional de um sistema.
- O verificador PowerShell da revisão 1.7 passou no Windows em 30/11/2026; o script ampliado da revisão 1.8 ainda precisa de nova execução documentada no ambiente do grupo; a execução revisada do DDL em MySQL não foi comprovada no pacote.
- O quadro da equipe na seção 14 deve refletir as contribuições efetivamente realizadas. A participação no vídeo só deve ser registrada como realizada depois da gravação.
- O vídeo-pitch exige pelo menos **dois integrantes falando** e deve corresponder aos artefatos efetivamente entregues.
- A incorporação à `main` deve ocorrer somente após a revisão da branch `av3-revisao-modelagem`.

Consulte o [README da raiz](../../README.md) para visão geral, procedimentos de verificação e checklist da entrega.


## Revisão documental 1.8

A revisão 1.8 alinha os nomes de casos de uso, documenta a programação do lembrete na confirmação, incorpora as dez regras de negócio na matriz, explicita a administração de usuários/perfis e individualiza os serviços, pacotes e ambientes de execução. A verificação estática local deverá ser repetida com o validador atualizado. A participação efetiva no vídeo permanece pendente até a gravação.
