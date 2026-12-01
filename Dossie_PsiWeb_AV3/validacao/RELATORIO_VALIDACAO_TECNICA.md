# Relatório de verificação técnica do PsiWeb

Revisão documental 1.6, complementada em 29 de novembro de 2026 (a revisão 1.5 foi realizada em 27/11). A versão está destinada à verificação e validação do líder na branch av3-revisao-modelagem. A main não integra esta publicação.

## Resultados desta revisão

| Verificação | Resultado | Natureza da evidência |
| --- | --- | --- |
| Sintaxe PlantUML | 14 fontes aceitas, código de saída zero | Execução de checkonly no PlantUML 1.2026.10 |
| Exportações | 14 PNGs gerados a partir das fontes | Execução de tpng e inspeção visual |
| Tabelas e campos | 15 tabelas e 57 campos | Leitura e comparação estrutural do DDL |
| Chaves estrangeiras e CHECK | 16 referências e 2 restrições | Contagem das declarações no DDL |
| Dicionário | 57 campos com nomes e tipos correspondentes ao DDL | Execução de verificar_consistencia.ps1 |
| DER | Tabelas e campos presentes | Comparação estrutural com o DDL |
| Matriz | 15 RF e 7 RNF, com 22 identificadores únicos | Execução do verificador |
| Contratos | Repositórios das sequências declarados nos pacotes | Comparação dos nomes nas fontes |
| Situações do lembrete | PROCESSANDO presente na classe, no DER, no DDL e no dicionário | Comparação dos domínios |
| Regra de expiração | PENDENTE expira em agora maior ou igual ao início | Inspeção da guarda e conferência da classe |
| Dossiê | Word aberto, sumário atualizado e PDF exportado para conferência | Conferência no Word e inspeção das páginas renderizadas |

A auditoria anterior utilizou Java OpenJDK 25 e PlantUML 1.2026.10. Nesta revisão 1.6, a checagem sintática das 14 fontes foi repetida em Java OpenJDK 21, utilizando o arquivo PlantUML 1.2026.10 incluído no pacote. O SHA-256 do JAR utilizado é 05edfacdd4b09ddde01f9f27fcb2e13cd10fd38b8edb82e9a37b65ae43c392d0. O resultado textual da comparação estrutural anterior está descrito em resultado_consistencia.txt; o verificador PowerShell atualizado ainda deve ser reexecutado no Windows do grupo.

## Correções verificadas

RF-004 e UC-03 descrevem os limites da edição do próprio perfil. RF-015 e UC-04 identificam a consulta exclusiva da própria agenda, com o paciente obtido pela conta autenticada. As sequências e os pacotes utilizam os mesmos nomes de repositórios. RN-009 define o prazo e a revalidação da expiração. RN-010 define a aquisição do lembrete em PROCESSANDO, uma tentativa automática e o encerramento em ENVIADO, FALHOU ou CANCELADO conforme o resultado.

As descrições das figuras foram alinhadas aos respectivos diagramas. O dossiê, os requisitos, a matriz, as fontes, as exportações e o roteiro refletem as mesmas decisões técnicas.

## Limites

O verificador faz comparação estrutural e algumas verificações semânticas explícitas. Não demonstra correção funcional de uma aplicação. A compilação de UML demonstra aceitação sintática das fontes e permite examinar as imagens, sem comprovar todas as propriedades do modelo.

Não foi executado o DDL revisado em MySQL ou MariaDB nesta etapa. O registro anterior de execução em MariaDB 10.4.32 pertence ao esquema anterior. O novo estado PROCESSANDO altera o domínio de uma coluna, mantendo quinze tabelas e cinquenta e sete campos. O DDL deve ser aplicado apenas a uma base nova de testes; não constitui migração para uma base existente.

Não foram executados testes de autenticação real, concorrência, transações, entrega de mensagens, TLS, desempenho ou acessibilidade. Esses testes dependem de implementação. A revisão não atribui contribuições a integrantes nem presume aprovação do líder.

## Conclusão para a apresentação

As verificações executadas permitem apresentar a revisão como um conjunto de artefatos de análise e projeto conferidos. A identificação e as contribuições da equipe constam do dossiê a partir da revisão 1.7. Cabe ao grupo validar as decisões com o líder e gravar o vídeo com pelo menos dois participantes. O roteiro v1.8 em apresentacao/roteiro_pitch.md acompanha esta revisão.

## Complemento executado na revisão 1.6 (29/11/2026)

- Comparação entre main e `av3-revisao-modelagem`: a segunda contém requisitos adicionais e dossiê mais detalhado, sendo preservada como base. Não houve merge executado em repositório remoto.
- `03_classes.puml`: cinco operações de domínio receberam tipos explícitos; `Intervalo` passou a existir como objeto de valor com início, fim e invariante temporal; o SQL permaneceu inalterado.
- `12_componentes.puml`: interfaces de serviços, repositórios e gateway são apresentadas como requeridas/fornecidas; os adaptadores são os únicos a acessar MySQL e serviço externo. O desenho agrupa alguns contratos apenas para a legibilidade da figura; o catálogo e o diagrama de pacotes preservam as interfaces individuais.
- **PlantUML**: 14 fontes verificadas sintaticamente com PlantUML 1.2026.10 / OpenJDK 21, sem falhas. As figuras 3 e 12 foram regeneradas e os novos arquivos PNG são idênticos aos dados incorporados no DOCX.
- **Word / PDF**: as figuras 3 e 12 e suas explicações foram substituídas. O critério CA-RNF-006, a revisão de arquitetura, o sumário e a paginação foram conferidos após renderização em 49 páginas.
- **Verificador de consistência**: a expressão de busca da operação `expirar(agora: DateTime)` e as verificações de outras assinaturas, Intervalo e componentes foram atualizadas no PowerShell. **O PowerShell não foi executado nesta sessão**, portanto sua execução permanece pendente no Windows do grupo.
- **Banco**: o DDL vigente não foi modificado nesta revisão. O teste de 4/4 verificações estruturais anterior ocorreu no MariaDB para versão anterior do esquema; não é apresentado como teste da versão revisada.


## Complemento da revisão 1.8 (01/12/2026)

- **Fontes UML:** 14/14 arquivos aprovados em verificação de sintaxe por PlantUML 1.2026.10 em OpenJDK 21 (ambiente de elaboração); fontes 02, 03, 04, 11, 12, 13 foram regeneradas como PNG.
- **Matriz:** 32 entradas com IDs únicos (15 RF, 7 RNF, 10 RN), com qualidade específica por requisito e tabelas do DDL referenciadas; esta é uma checagem independente de estrutura, não teste de aplicação.
- **Diagramas:** operações de ativação/perfil em Usuario e Perfil, serviços funcionais individualizados, pacotes com elementos próprios, implantação com ambientes conceituais.
- **Evidência PowerShell:** o verificador anterior passou no Windows em 30/11/2026, após correção de codificação UTF-8. Em 01/12/2026, o script 1.8 ampliado e o verificador de organização passaram em PowerShell 7.4.6.
- **MySQL:** em 01/12/2026, o DDL 1.8 foi executado em bases descartáveis MySQL 8.0.33 e 9.7.4; validador estrutural OK (15 tabelas, 57 colunas, 16 FKs, 2 CHECKs) e teste de integridade com dados fictícios com o comportamento esperado (`resultado_mysql.txt`).
- **Equipe e vídeo:** a participação da equipe está registrada na seção 14 do dossiê 1.8. O vídeo-pitch foi gravado em 01/12/2026 com Guilherme Sales Junqueira Xavier, Gilson de Araújo Prata Júnior, Pedro Gustavo Bispo dos Santos e Ivan Ramos de Oliveira Mourão falando.
