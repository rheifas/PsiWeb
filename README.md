# PsiWeb — AV3 de Análise Orientada a Objetos

**Dossiê técnico vigente: versão 1.8 (01/12/2026)**  
**Instituição:** Centro Universitário Jorge Amado (UNIJORGE)  
**Unidade curricular:** Análise Orientada a Objetos  
**Professor:** Celso Barreto da Silva

## Sobre o projeto

O **PsiWeb** é uma proposta de **modelagem orientada a objetos** de uma plataforma web de apoio à gestão administrativa de profissionais da Psicologia. O projeto organiza identidade e acesso, cadastros, vínculos entre psicólogos e pacientes, disponibilidade, agendamentos, registros administrativos de atendimento, auditoria e notificações.

A inovação proposta é o **envio programado de lembretes de agendamentos**, com conteúdo administrativo mínimo. A proposta **não é um sistema implementado nem um prontuário clínico completo**: a entrega da AV3 consiste em documentação, modelos, fontes editáveis, evidências de verificação e vídeo-pitch.

## Artefatos principais

Os links abaixo correspondem aos **nomes e caminhos existentes na branch `av3-revisao-modelagem`** da revisão 1.8.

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

Os **seis integrantes estão identificados na capa e na folha de rosto do dossiê 1.8**. A **seção 14 — Participação e responsabilidades da equipe** registra as funções e atuações informadas pelo grupo. A gravação do vídeo ainda estava indicada como pendente no documento de 30/11/2026; após a gravação, é necessário conferir e atualizar, se for o caso, o registro da participação efetiva.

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

O verificador de consistência da **revisão 1.7 foi executado com sucesso no Windows em 30/11/2026**, conforme a saída informada pelo grupo. A versão 1.8 foi ampliada para 10 regras de negócio e **ainda requer nova execução no Windows**. A execução do DDL revisado em MySQL também não foi comprovada neste pacote; a verificação anterior em MariaDB se referia a uma versão anterior do esquema. Caso faça novos testes de banco, utilize apenas **uma base descartável de testes**, seguindo as instruções de `validacao/README.md`.

## Pendências para a entrega

- [x] Dossiê 1.8 em DOCX/PDF, com identificação dos seis integrantes e quadro de responsabilidades.
- [x] Fontes UML, PNGs, SQL, matriz e documentos auxiliares presentes no repositório.
- [x] Roteiro e slides para a apresentação presentes no repositório.
- [ ] Gravar e entregar o **vídeo-pitch com pelo menos dois integrantes falando**.
- [ ] Conferir se as atividades reais e a participação no vídeo estão corretamente registradas no dossiê; atualizar o DOCX e reexportar o PDF se necessário.
- [ ] Executar novamente as verificações no ambiente do grupo e registrar os resultados efetivamente obtidos.
- [ ] Revisar a legibilidade dos diagramas e validar a documentação final com o grupo/líder.
- [ ] Conferir os commits, os arquivos enviados e, após aprovação, integrar a branch de revisão à `main` por Pull Request.

As pendências indicam o estado da revisão 1.8 na preparação do pacote (01/12/2026). As versões anteriores ficam preservadas no histórico do Git.


## Revisão documental 1.8

A revisão 1.8 alinha os nomes de casos de uso, documenta a programação do lembrete na confirmação, incorpora as dez regras de negócio na matriz, explicita a administração de usuários/perfis e individualiza os serviços, pacotes e ambientes de execução. A verificação estática local deverá ser repetida com o validador atualizado. A participação efetiva no vídeo permanece pendente até a gravação.
