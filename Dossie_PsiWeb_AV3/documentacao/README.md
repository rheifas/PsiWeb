# Documentação complementar — PsiWeb

**Dossiê documental vigente: 1.8 (01/12/2026).** Esta pasta reúne os documentos auxiliares da AV3 de Análise Orientada a Objetos. A entrega é um **projeto de modelagem**, não uma aplicação implementada.

## Onde encontrar os arquivos

Os caminhos abaixo são relativos a `Dossie_PsiWeb_AV3/documentacao/`:

| Artefato | Link |
| --- | --- |
| Dossiê Word 1.8 | [DossiePsiWebAV3_v1_8.docx](../DossiePsiWebAV3_v1_8.docx) |
| Dossiê PDF 1.8 | [DossiePsiWebAV3_v1_8.pdf](../DossiePsiWebAV3_v1_8.pdf) |
| Slides do pitch | [SlidesPitchPsiWebAV3.pptx](../SlidesPitchPsiWebAV3.pptx) |
| Slides do pitch em PDF | [SlidesPitchPsiWebAV3.pdf](../SlidesPitchPsiWebAV3.pdf) |
| Vídeo-pitch gravado | [video_pitch_PsiWeb_AV3.mp4](../apresentacao/video_pitch_PsiWeb_AV3.mp4) |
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
- O verificador PowerShell da revisão 1.7 passou no Windows em 30/11/2026. Em 01/12/2026, os scripts da revisão 1.8 passaram em PowerShell 7.4 e o DDL 1.8 passou em MySQL 8.0.33 e 9.7.4 (ver `validacao/resultado_mysql.txt`).
- O quadro da equipe na seção 14 registra as funções e atuações de cada integrante. O vídeo-pitch foi gravado em 01/12/2026, com Guilherme Sales Junqueira Xavier, Gilson de Araújo Prata Júnior, Pedro Gustavo Bispo dos Santos e Ivan Ramos de Oliveira Mourão falando.
- O vídeo-pitch atende à exigência de pelo menos **dois integrantes falando** e usa os slides alinhados ao dossiê 1.8.
- A incorporação à `main` deve ocorrer somente após a revisão da branch `av3-revisao-modelagem`.

Consulte o [README da raiz](../../README.md) para visão geral, procedimentos de verificação e checklist da entrega.


## Revisão documental 1.8

A revisão 1.8 alinha os nomes de casos de uso, documenta a programação do lembrete na confirmação, incorpora as dez regras de negócio na matriz, explicita a administração de usuários/perfis e individualiza os serviços, pacotes e ambientes de execução. A verificação estática local deverá ser repetida com o validador atualizado. O vídeo-pitch foi gravado em 01/12/2026.
