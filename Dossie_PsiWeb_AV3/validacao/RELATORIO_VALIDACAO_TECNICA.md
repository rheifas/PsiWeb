# PsiWeb — Relatório de validação técnica

**Base examinada:** `Dossie_PsiWeb_AV3_Revisao_Cruzada.zip` (último pacote consolidado).

**Escopo desta etapa:** conferência estática do DDL MySQL, fontes PlantUML, dicionário, DER, matriz e imagens. O objetivo é registrar evidências reais, sem declarar testes externos como executados.

## 1. Resultado da conferência estática

| Item | Resultado | Situação |
|---|---:|---|
| Tabelas no DDL | 15 | Correspondentes ao DER |
| Campos no DDL | 57 | Correspondentes ao dicionário de dados e ao DER |
| Referências de chaves estrangeiras | 16 | Tabelas e colunas de destino identificadas no DDL |
| Restrições CHECK | 2 | Em `disponibilidade` e `agendamento` (`inicio < fim`) |
| Domínios ENUM | 4 | `usuario`, `paciente`, `agendamento` e `lembrete` compatíveis com os enums UML |
| Requisitos funcionais | 14 | Presentes na matriz |
| Requisitos não funcionais | 7 | Presentes na matriz |
| Casos de uso | 9 | `UC-01` a `UC-09` representados e rastreados |
| Fontes PlantUML | 14 | Marcadores `@startuml` e `@enduml` presentes |
| Imagens PNG | 14 | Todas abrem como arquivo de imagem válido |

**Observação:** `atendimento.status` é `VARCHAR(30)` e corresponde a `String` na UML, como previsto na documentação. `Não aplicável diretamente` em linhas de RNF da matriz é uma observação textual, não um nome de tabela.

## 2. O que ainda NÃO foi executado

- **PlantUML:** não foi possível executar a compilação oficial das 14 fontes. A presença de PNGs e a inspeção superficial do código não substituem a compilação. Executar `validar_plantuml.bat` em um Windows com Java e PlantUML `.jar` disponíveis.
- **MySQL:** não houve execução real do script `banco/PsiWeb_SQL_v1_2.sql` em MySQL 8.0.16+ nesta etapa. Executar o DDL em uma **instância de testes** e, em seguida, `validar_estrutura_mysql.sql` no Workbench.
- **Regras transacionais:** ausência de conflito de horários, permissões e transições de estado dependem de lógica de aplicação não implementada neste projeto de modelagem. Não são garantidas pelo DDL.

## 3. Procedimento no MySQL Workbench

1. Conectar-se a uma instância **de testes** do MySQL 8.0.16 ou superior.
2. Confirmar que não existem tabelas PsiWeb prévias que possam causar conflito; o script de criação de tabelas não é idempotente.
3. Abrir `banco/PsiWeb_SQL_v1_2.sql` e executar todos os comandos.
4. Abrir `validacao/validar_estrutura_mysql.sql` e executar; verificar se os quatro indicadores apresentam `OK`.
5. Guardar a saída do Workbench (captura ou arquivo) como evidência e registrar eventuais mensagens de erro.

**Não executar `DROP DATABASE` no banco que possua dados importantes.** O validador fornecido realiza apenas consultas, sem alterar dados.

## 4. Procedimento para compilar os diagramas no Windows

1. Manter as 14 fontes em `diagramas/Arquivos PlantUML/`.
2. Ter Java instalado e baixar o arquivo `.jar` do PlantUML pela página oficial: https://plantuml.com/download
3. Abrir o Prompt de Comando na pasta `validacao` e executar:

   `validar_plantuml.bat "C:\caminho\para\plantuml.jar"`

4. Examinar o resultado de cada fonte. As imagens geradas serão gravadas em `validacao/plantuml_renderizados/`, sem substituir os PNGs existentes.
5. Conferir a legibilidade dos diagramas, especialmente o DER e o de classes, e corrigir eventuais erros indicados pelo compilador.

## 5. Conclusão provisória

**Conferência estática: concluída, sem divergências estruturais detectadas nas correspondências verificadas.**

**Compilação PlantUML: pendente de execução.**

**Execução MySQL Workbench: pendente de execução.**

A próxima etapa após esses testes é registrar as evidências e eventuais correções; somente depois integrar as imagens finais ao dossiê e preparar a gravação do pitch.
