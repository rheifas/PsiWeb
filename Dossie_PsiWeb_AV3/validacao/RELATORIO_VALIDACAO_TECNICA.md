# Relatório de verificação técnica do PsiWeb

Revisão documental 1.5, realizada em 27 de novembro de 2026. A versão está destinada à verificação e validação do líder na branch av3-revisao-modelagem. A main não integra esta publicação.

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

O ambiente de compilação utiliza Java OpenJDK 25 e PlantUML 1.2026.10. O SHA-256 do JAR utilizado é 05edfacdd4b09ddde01f9f27fcb2e13cd10fd38b8edb82e9a37b65ae43c392d0. O resultado textual da comparação estrutural está em resultado_consistencia.txt.

## Correções verificadas

RF-004 e UC-03 descrevem os limites da edição do próprio perfil. RF-015 e UC-04 identificam a consulta exclusiva da própria agenda, com o paciente obtido pela conta autenticada. As sequências e os pacotes utilizam os mesmos nomes de repositórios. RN-009 define o prazo e a revalidação da expiração. RN-010 define a aquisição do lembrete em PROCESSANDO, uma tentativa automática e o encerramento em ENVIADO, FALHOU ou CANCELADO conforme o resultado.

As descrições das figuras foram alinhadas aos respectivos diagramas. O dossiê, os requisitos, a matriz, as fontes, as exportações e o roteiro refletem as mesmas decisões técnicas.

## Limites

O verificador faz comparação estrutural e algumas verificações semânticas explícitas. Não demonstra correção funcional de uma aplicação. A compilação de UML demonstra aceitação sintática das fontes e permite examinar as imagens, sem comprovar todas as propriedades do modelo.

Não foi executado o DDL revisado em MySQL ou MariaDB nesta etapa. O registro anterior de execução em MariaDB 10.4.32 pertence ao esquema anterior. O novo estado PROCESSANDO altera o domínio de uma coluna, mantendo quinze tabelas e cinquenta e sete campos. O DDL deve ser aplicado apenas a uma base nova de testes; não constitui migração para uma base existente.

Não foram executados testes de autenticação real, concorrência, transações, entrega de mensagens, TLS, desempenho ou acessibilidade. Esses testes dependem de implementação. A revisão não atribui contribuições a integrantes nem presume aprovação do líder.

## Conclusão para a apresentação

As verificações executadas permitem apresentar a revisão como um conjunto de artefatos de análise e projeto conferidos. A equipe deverá preencher sua identificação e suas contribuições, validar as decisões com o líder e gravar o vídeo com pelo menos dois participantes. O roteiro em apresentacao/roteiro_pitch.md acompanha esta revisão.
