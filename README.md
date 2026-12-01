# PsiWeb — AV3 de Análise Orientada a Objetos

**Dossiê técnico vigente: versão 1.8 (01/12/2026)**  
**Instituição:** Centro Universitário Jorge Amado (UNIJORGE)  
**Unidade curricular:** Análise Orientada a Objetos  
**Professor:** Celso Barreto da Silva

## Sobre o projeto

O **PsiWeb** é uma proposta de **modelagem orientada a objetos** de uma plataforma web de apoio à gestão administrativa de profissionais da Psicologia. O projeto organiza identidade e acesso, cadastros, vínculos entre psicólogos e pacientes, disponibilidade, agendamentos, registros administrativos de atendimento, auditoria e notificações.

A inovação proposta é o **envio programado de lembretes de agendamentos**, com conteúdo administrativo mínimo. A proposta **não é um sistema implementado nem um prontuário clínico completo**: a entrega da AV3 consiste em documentação, modelos, fontes editáveis, evidências de verificação e vídeo-pitch.

## Artefatos principais

Os links abaixo correspondem aos **nomes e caminhos existentes no repositório** na revisão 1.8.

| Material | Arquivo ou pasta |
| --- | --- |
| **Dossiê técnico 1.8 — Word** | [DossiePsiWebAV3_v1_8.docx](Dossie_PsiWeb_AV3/DossiePsiWebAV3_v1_8.docx) |
| **Dossiê técnico 1.8 — PDF** | [DossiePsiWebAV3_v1_8.pdf](Dossie_PsiWeb_AV3/DossiePsiWebAV3_v1_8.pdf) |
| Slides para o pitch | [SlidesPitchPsiWebAV3.pptx](Dossie_PsiWeb_AV3/SlidesPitchPsiWebAV3.pptx) |
| Roteiro do vídeo | [roteiro_pitch.md](Dossie_PsiWeb_AV3/apresentacao/roteiro_pitch.md) |
| **14 diagramas UML editáveis** | [Arquivos PlantUML](Dossie_PsiWeb_AV3/diagramas/Arquivos%20PlantUML/) |
| **14 exportações PNG** | [Exportacoes](Dossie_PsiWeb_AV3/diagramas/Exportacoes/) |
| Modelo de banco de dados (DDL) | [PsiWeb_SQL_v1_2.sql](Dossie_PsiWeb_AV3/banco/PsiWeb_SQL_v1_2.sql) |
| Dicionário de dados | [dicionario_dados.csv](Dossie_PsiWeb_AV3/documentacao/dicionario_dados.csv) |
| Matriz de rastreabilidade | [matriz_rastreabilidade.csv](Dossie_PsiWeb_AV3/documentacao/matriz_rastreabilidade.csv) |
| Contratos da aplicação | [contratos_aplicacao.md](Dossie_PsiWeb_AV3/documentacao/contratos_aplicacao.md) |
| Decisões e revisão cruzada | [Documentação complementar](Dossie_PsiWeb_AV3/documentacao/) |
| Relatório técnico de verificação | [RELATORIO_VALIDACAO_TECNICA.md](Dossie_PsiWeb_AV3/validacao/RELATORIO_VALIDACAO_TECNICA.md) |
| Conferência da entrega | [conferencia_entrega.md](Dossie_PsiWeb_AV3/documentacao/conferencia_entrega.md) |
| Orientações dos scripts | [README de validação](Dossie_PsiWeb_AV3/validacao/README.md) |

**Nota sobre versões:** `PsiWeb_SQL_v1_2.sql` é o nome histórico mantido para o script SQL vigente. Os relatórios de validação incluem o histórico 1.6/1.7 e a conferência PlantUML 1.8; o dossiê documental, com identificação e responsabilidades da equipe, está na **1.8**. Esses números de versão se referem a artefatos diferentes.

## Conteúdo modelado

- **15 requisitos funcionais**, **7 requisitos não funcionais**, **10 regras de negócio** e **9 casos de uso**.
- **14 diagramas**: contexto, casos de uso, classes, objetos, três sequências, comunicação, atividades, estados, pacotes, componentes, implantação e DER lógico.
- **Modelo relacional com 15 tabelas e 57 campos**, documentado em DDL e dicionário de dados.
- Matriz de rastreabilidade relacionando requisitos, casos de uso, classes, persistência, interações, qualidade e verificações conceituais.
- Plano de qualidade, referências normativas, processo, decisões arquiteturais e autoavaliação no dossiê.

As revisões da modelagem contemplam a edição limitada do próprio perfil (RF-004/UC-03), a consulta da própria agenda (RF-015/UC-04), a expiração de agendamentos pendentes (RN-009), a tentativa automática de lembrete (RN-010), parâmetros tipados, o objeto de valor `Intervalo` e as interfaces/adaptadores no diagrama de componentes.

## Equipe e responsabilidades

Os seis integrantes estão identificados na capa e na folha de rosto do dossiê 1.8. A **seção 14 (Participação e responsabilidades da equipe)** registra as funções e atuações de cada um.

| Integrante | Função na equipe |
| --- | --- |
| Guilherme Sales Junqueira Xavier | Modelagem UML, revisão e vídeo-pitch |
| Gustavo Gomes Ferraz | Documentação e requisitos |
| Gilson de Araújo Prata Júnior | Modelagem UML, revisão e vídeo-pitch |
| Pedro Gustavo Bispo dos Santos | Modelagem UML, revisão e vídeo-pitch |
| Ivan Ramos de Oliveira Mourão | Modelagem UML, revisão e vídeo-pitch |
| Rafael Mendes Sampaio Scherer | Documentação e requisitos |

O vídeo-pitch foi gravado em 01/12/2026 com quatro integrantes falando partes diferentes do projeto (Guilherme Sales Junqueira Xavier, Gilson de Araújo Prata Júnior, Pedro Gustavo Bispo dos Santos e Ivan Ramos de Oliveira Mourão), conforme o [roteiro v1.8](Dossie_PsiWeb_AV3/apresentacao/roteiro_pitch.md) e os [slides](Dossie_PsiWeb_AV3/SlidesPitchPsiWebAV3.pptx).

## Estrutura do repositório

```text
README.md
Dossie_PsiWeb_AV3/
├── DossiePsiWebAV3_v1_8.docx
├── DossiePsiWebAV3_v1_8.pdf
├── SlidesPitchPsiWebAV3.pptx
├── apresentacao/
│   └── roteiro_pitch.md
├── banco/
│   └── PsiWeb_SQL_v1_2.sql
├── diagramas/
│   ├── Arquivos PlantUML/       # 14 arquivos .puml
│   └── Exportacoes/            # 14 imagens .png
├── documentacao/               # matriz, dicionário, contratos e revisões
└── validacao/                  # scripts, resultados e relatório técnico
```

## Verificações técnicas e limitações

Os registros da revisão **1.6** relatam verificação sintática das **14 fontes PlantUML** e conferência de suas exportações, além de comparação estrutural entre DDL, DER, dicionário e matriz. Isso **não equivale a testes funcionais** de uma aplicação.

Para repetir as verificações no **Windows**, abra um terminal na pasta `Dossie_PsiWeb_AV3/validacao`:

```bat
validar_plantuml.bat
```

O `.bat` usa Java e o JAR incluído na pasta `validacao` e atualiza as imagens de `diagramas/Exportacoes`. Para as verificações de consistência e organização, execute no **PowerShell**, na mesma pasta:

```powershell
.\verificar_consistencia.ps1
.\verificar_organizacao.ps1
```

Em **01/12/2026**, os dois verificadores da revisão 1.8 foram executados com sucesso em PowerShell 7.4 ([resultado_consistencia.txt](Dossie_PsiWeb_AV3/validacao/resultado_consistencia.txt) e [resultado_organizacao.txt](Dossie_PsiWeb_AV3/validacao/resultado_organizacao.txt)). O DDL foi executado em bases descartáveis **MySQL 8.0.33 e 9.7.4**, com o validador estrutural e um teste de integridade com dados fictícios ([resultado_mysql.txt](Dossie_PsiWeb_AV3/validacao/resultado_mysql.txt)). Caso faça novos testes de banco, utilize apenas **uma base descartável de testes**, seguindo as instruções de `validacao/README.md`.

## Estado da entrega

- [x] Dossiê 1.8 em DOCX e PDF, com identificação dos seis integrantes e quadro de responsabilidades (seção 14).
- [x] 14 fontes PlantUML editáveis e 14 exportações PNG, idênticas às figuras do dossiê.
- [x] Slides alinhados às figuras da revisão 1.8 e roteiro v1.8 do vídeo-pitch.
- [x] DDL, dicionário de dados, matriz de rastreabilidade, contratos e documentos de revisão.
- [x] Vídeo-pitch gravado em 01/12/2026, com quatro integrantes falando.

**Ressalvas declaradas** (limites da verificação, não itens em aberto da entrega):

- Os verificadores PowerShell da revisão 1.8 passaram em PowerShell 7.4 em 01/12/2026; a execução no Windows PowerShell 5.1 foi feita apenas na revisão 1.7 (30/11/2026).
- O DDL 1.8 passou em MySQL 8.0.33 e 9.7.4 (estrutura e integridade); a compilação PlantUML da revisão 1.8 consta do relatório de elaboração e não foi repetida nesta conferência.
- As verificações são estáticas e não substituem testes funcionais de uma aplicação.

As versões anteriores ficam preservadas no histórico do Git.


## Revisão documental 1.8

A revisão 1.8 alinha os nomes de casos de uso, documenta a programação do lembrete na confirmação, incorpora as dez regras de negócio na matriz, explicita a administração de usuários/perfis e individualiza os serviços, pacotes e ambientes de execução. Nesta revisão, os slides 6, 7 e 11 passaram a exibir as figuras vigentes dos diagramas de casos de uso, classes, pacotes e componentes, e o roteiro do vídeo foi substituído pela versão 1.8.
