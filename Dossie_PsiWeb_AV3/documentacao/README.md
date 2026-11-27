# PsiWeb — AV3 de Modelagem Orientada a Objetos

**Natureza do projeto:** dossiê acadêmico de modelagem, sem implementação funcional.  
**Estado desta cópia:** dossiê documental revisado para v1.2 e alinhado às correções de classes, casos de uso UC-08/UC-09, RNFs, dicionário de dados e pacotes. Permanecem pendentes as validações técnicas, a inserção final das imagens e o vídeo.  
**Versões presentes:** script SQL v1.2 (`banco/PsiWeb_SQL_v1_2.sql`) e dossiê documental v1.2, mantido com o nome `PsiWeb_Dossie_v1.docx` para substituição sem renomear arquivos.

## Arquivos e pastas reais do pacote

Os caminhos abaixo são relativos à pasta `Dossie_PsiWeb_AV3/`, após extrair o ZIP:

```text
Dossie_PsiWeb_AV3/
├── PsiWeb_Dossie_v1.docx
├── apresentacao/
│   └── roteiro_pitch.md
├── banco/
│   └── PsiWeb_SQL_v1_2.sql
├── diagramas/
│   ├── Arquivos PlantUML/       # 14 fontes .puml editáveis
│   └── Diagramas_att_png/       # 14 imagens .png já exportadas
└── documentacao/
    ├── matriz_rastreabilidade.csv
    ├── dicionario_dados.csv
    └── README.md
```

O dossiê traz a proposta de escopo, requisitos, arquitetura, normas e qualidade. O SQL descreve **15 tabelas** para MySQL **8.0.16+**, ainda não validado por execução. A matriz CSV relaciona **RF-001 a RF-014 e RNF-001 a RNF-007** com casos de uso, classes/contratos, persistência quando aplicável, diagramas, qualidade e testes conceituais propostos. Os PNGs estão no pacote, **mas ainda não foram incorporados ao documento Word**.

## Abrir e conferir os principais arquivos

- **Dossiê:** abra `PsiWeb_Dossie_v1.docx` (versão documental 1.2 indicada na capa) no Word ou em editor compatível.
- **Matriz:** abra `documentacao/matriz_rastreabilidade.csv` em uma planilha, usando **ponto e vírgula (`;`)** como separador e **UTF-8** como codificação.
- **Dicionário de dados:** consulte a seção 6.2 do dossiê ou `documentacao/dicionario_dados.csv` (15 tabelas, 57 campos, UTF-8 com separador `;`).
- **Banco:** abra `banco/PsiWeb_SQL_v1_2.sql` no MySQL Workbench. Execute primeiro em um **banco de testes**; o script não foi executado/validado aqui.
- **UML editável:** abra os arquivos `.puml` em `diagramas/Arquivos PlantUML/`.
- **Imagens existentes:** consulte `diagramas/Diagramas_att_png/`. As imagens já existentes devem ser confrontadas com as fontes antes da submissão.

## Renderização e validação dos diagramas

Para gerar novamente as imagens, instale o PlantUML e suas dependências (Java/Graphviz conforme a versão). Em um terminal **na pasta `Dossie_PsiWeb_AV3/`**, use:

```bash
plantuml -tpng "diagramas/Arquivos PlantUML"
```

A saída usual fica junto aos `.puml`, com os nomes-base das fontes (por exemplo, `02_casos_de_uso.png`). Isso não substitui automaticamente os PNGs pré-existentes na pasta `Diagramas_att_png/`; compare as versões e mantenha a correta. Caso o executável `plantuml` não esteja no PATH, execute-o pelo método de instalação disponível no seu computador.

## Lista de entrega — pendências ordenadas

O checklist abaixo traz **primeiro os problemas técnicos/documentais**. A inserção das imagens no dossiê e a gravação do vídeo ficam nas etapas finais, conforme o planejamento do grupo.

### Correções já tratadas

- [x] **Matriz CSV desatualizada:** RF-004 agora inclui `AreaAtuacao`, `area_atuacao` e `psicologo_area` e seu vínculo com o DER. Todas as 15 tabelas do SQL aparecem em pelo menos uma linha da matriz.
- [x] **README com nomes/caminhos antigos:** substituídos pelos nomes e pastas presentes neste ZIP; documentadas instruções de uso e estágio real do projeto.
- [x] **Diagrama de classes:** enums e atributos ausentes adicionados em `03_classes.puml` e `classes.png` (etapa anterior; regeneração com PlantUML segue pendente).
- [x] **Critérios de aceite dos RNFs:** CA-RNF-001 a CA-RNF-007 acrescentados ao Word; RNFs incluídos na matriz CSV. São critérios especificados, não testes executados.

### Demais problemas identificados na auditoria (a resolver)

- [x] **Dicionário de dados:** seção 6.2 do dossiê e CSV específico com as 15 tabelas e 57 campos, tipos, nulidade, chaves, domínios, regras e origem UML. Não equivale a validação executada do banco.
- [x] **Casos de uso / painel:** criado UC-09 (Consultar painel administrativo), associado ao Administrador; RF-014 ligado a UC-09 na matriz e no dossiê.
- [x] **Casos de uso / inovação:** UC-08 é processo programado independente da agenda; removido `<<extend>>` e incluída validação de elegibilidade do lembrete.
- [x] **Diagrama de pacotes:** dependências invertidas para que persistência e notificações implementem contratos da aplicação. `11_pacotes.puml` e `pacotes.png` atualizados; a compilação da fonte pelo PlantUML permanece pendente.
- [x] **Dossiê:** versão interna atualizada para 1.2, referências a caminhos reais verificadas e explicações alinhadas às correções dos modelos. O nome do arquivo Word foi mantido.
- [x] **Revisão cruzada estática:** alinhados os fluxos de agendamento/atendimento/lembretes nos diagramas, a matriz e o dossiê. Ainda restam a execução do DDL, a compilação PlantUML e a conferência final de imagens.
- [ ] **Validação técnica:** executar o DDL em MySQL 8.0.16+ e renderizar as fontes PlantUML, corrigindo eventuais erros encontrados.
- [ ] **Repositório e equipe:** publicar/organizar as fontes com histórico de versões e documentar, com evidências, as contribuições reais dos 6 integrantes.

### Etapas finais — depois das correções acima

- [ ] **Imagens dos diagramas:** revisar a legibilidade dos 14 PNGs e inserir as figuras adequadas no dossiê Word, com legendas e explicações.
- [ ] **Vídeo-pitch:** ajustar o roteiro aos artefatos finais e gravar o vídeo com no mínimo **2 integrantes** apresentando.

## Cuidados para submissão

- Não utilizar dados reais de pacientes.
- Arquivos `.puml` são as fontes editáveis; PNGs isolados não as substituem.
- O `README.md`, o dossiê e a matriz devem concordar sobre nomes e responsabilidades de artefatos.
- A marcação `[x]` indica apenas que o item do arquivo foi atualizado, não que todo o projeto foi testado ou aprovado.

## Registro da revisão do diagrama de casos de uso

- **UC-09** representa explicitamente o painel administrativo exigido por RF-014.
- **UC-08** é disparado por evento temporal; a notificação depende da elegibilidade do lembrete, sem relação `<<extend>>` com UC-04. O disparador temporal é um elemento de modelagem de evento, não uma integração externa adicional obrigatória.
- O PNG atualizado é uma visualização equivalente gerada localmente com Graphviz; a renderização direta da fonte `.puml` com PlantUML ainda precisa ser validada.
- Nesta revisão, o dossiê, a matriz CSV, o README e os arquivos do diagrama de casos de uso foram alinhados. O restante do projeto não foi alterado.

## Registro da revisão do diagrama de pacotes

- `apresentacao` depende de `aplicacao` (chamada dos casos de uso).
- `aplicacao` depende de `dominio` e **declara** os contratos `RepositorioUsuario`, `RepositorioAgendamento` e `GatewayNotificacao`.
- `infraestrutura.persistencia` depende dos contratos da aplicação para implementá-los e do domínio para mapear entidades.
- `infraestrutura.notificacoes` depende do contrato `GatewayNotificacao` para implementá-lo.
- Não há dependência de código `aplicacao → infraestrutura`. O fluxo de execução pode chamar implementações de infraestrutura por injeção de dependências, sem inverter a direção da dependência de código.
- O PNG foi redesenhado de forma correspondente para leitura. A fonte `.puml` ainda deverá ser compilada diretamente no PlantUML e comparada à figura antes da submissão.
- O diagrama de componentes permaneceu inalterado. Na revisão documental v1.2, a seção de arquitetura e a descrição de `11_pacotes.puml` foram conferidas para manter o sentido da inversão de dependências.

## Revisão documental v1.2 (22/11/2026)

- Capa ajustada para a versão documental v1.2; o nome `PsiWeb_Dossie_v1.docx` foi mantido para substituição direta.
- Referências internas do Word conferidas com os caminhos efetivos do pacote, incluindo SQL, matriz, dicionário, fontes UML e PNGs.
- Explicações da classe, UC-08/UC-09, pacotes, rastreabilidade e estado de validação alinhadas às revisões anteriores.
- **Escopo desta atualização:** somente `PsiWeb_Dossie_v1.docx` e `documentacao/README.md` foram modificados. O SQL, a matriz CSV, o dicionário, as fontes UML e os PNGs foram preservados.

## Revisão cruzada estática (22/11/2026)

- No componente de notificações, a **agenda programa** lembretes; o **disparador programado** aciona o envio quando chega a hora, em coerência com UC-08.
- A sequência de agendamento e a comunicação verificam **autorização, vínculo, disponibilidade e conflito** antes de criar `PENDENTE`, coerentemente com o diagrama de atividades.
- A sequência de atendimento verifica **CONFIRMADO**, evita registro duplicado e transiciona o agendamento a **REALIZADO** na mesma transação conceitual, conforme UC-05, RN-007 e a máquina de estados.
- A classe `Agendamento` ganhou `marcarRealizado()` como responsabilidade de domínio.
- Matriz CSV: RF-008, RF-009, RF-010, RF-013 e RNF-006 tiveram referências atualizadas; RNF-006 deixou de mencionar correção de pacotes como pendente.
- Correções estáticas **não equivalem** a compilação PlantUML nem a testes MySQL; validar antes de entrega.
