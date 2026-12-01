# Conferência da entrega AV3

Data da revisão complementar: 29 de novembro de 2026. Base documental: enunciado AV3-AOO (2).docx enviado pelo grupo, dossiê na revisão 1.6 e artefatos da branch av3-revisao-modelagem.

## Parecer

O conjunto contempla os tipos de artefatos solicitados, incluindo três sequências críticas. As 14 fontes passam na verificação sintática e os 14 PNGs são idênticos, byte a byte, às imagens regeneradas nesta auditoria com PlantUML 1.2026.10 e UTF-8. Isso comprova a correspondência das exportações com as fontes conferidas. Não comprova, isoladamente, a correção semântica integral da UML ou a aprovação do trabalho pelo professor.

A entrega ainda exige ajustes de detalhamento e conferência de leitura dos diagramas densos, além da identificação e participação dos integrantes, da validação do líder e do vídeo. O dossiê e suas figuras foram preservados neste pacote de organização, sem introduzir figuras externas diferentes das incorporadas no documento.

## Confronto com o enunciado

| Exigência | Evidência disponível | Resultado da conferência |
| --- | --- | --- |
| Problema, objetivos, fronteiras e premissas | Seções iniciais do dossiê | Documentado |
| Interessados, atores e glossário | Dossiê e contexto | Documentado |
| Requisitos e critérios verificáveis | 15 RF, 7 RNF, 10 regras e critérios de aceite | Documentado |
| Casos de uso com condições, fluxos e exceções | 9 casos textuais e diagrama 02 | Documentado; a validação das decisões permanece com o grupo |
| Classes com atributos, operações, tipos e multiplicidades | Diagrama 03 | Corrigido na revisão 1.6: parâmetros explicitamente tipados, Intervalo definido como objeto de valor e Figura 3 atualizada |
| Objetos e ligações de um cenário | Diagrama 04 | Cenário fictício presente e compatível com os vínculos representados |
| Pelo menos três sequências críticas | Diagramas 05, 06 e 07 | Três sequências presentes: autenticação, agenda e atendimento |
| Comunicação | Diagrama 08 | Colaboração numerada presente; a leitura em página reduzida exige ampliação |
| Atividades com decisões, paralelismo e responsabilidades | Diagrama 09 | Raias, decisões e verificações paralelas presentes |
| Estados e transições | Diagrama 10 | Estados de agendamento e guarda de expiração presentes |
| Pacotes e dependências | Diagrama 11 | Contratos de repositório e gateway declarados na aplicação, com dependências dos adaptadores |
| Componentes, interfaces e dependências | Diagrama 12 e catálogo de contratos | Corrigido na revisão 1.6: serviços, contratos requeridos/fornecidos e adaptadores identificados no diagrama de componentes; repositórios agrupados somente na representação gráfica |
| Implantação | Diagrama 13 | Nós, artefatos e canais protegidos presentes |
| Persistência relacional, chaves e dicionário | Diagrama 14, DDL, dicionário e mapeamento no dossiê | Conferência estática passou: 15 tabelas, 57 campos, 16 chaves estrangeiras e 2 CHECKs |
| Rastreabilidade completa | matriz_rastreabilidade.csv | 22 linhas, com requisito, caso de uso, classe, persistência, interação, qualidade e teste conceitual preenchidos |
| Princípios de orientação a objetos | Seção 8, classes, pacotes e contratos | Encapsulamento, responsabilidade única, inversão de dependências e justificativa para ausência de herança entre paciente e usuário documentados |
| Qualidade do produto | Seção 9 e matriz | Sete características selecionadas e critérios propostos. A execução dos critérios depende de implementação ou protótipo quando aplicável |
| Normas e processo | Seções 9, 10 e 13 | Referências históricas e atuais distinguidas, autoavaliação e ciclo de vida documentados. A aplicação resumida de qualidade em uso pode ser fortalecida com contexto da tarefa, indicadores e forma de avaliação |
| Fontes editáveis e exportações legíveis | 14 arquivos PUML e 14 PNGs | Fontes e PNGs correspondentes. Sem erro de renderização aparente na inspeção visual. Os diagramas 02, 03, 06, 08, 11 e 14 exigem cuidado com a redução no dossiê ou no vídeo |
| Dossiê organizado | Um DOCX e um PDF na revisão 1.6 | Versão vigente identificada. A organização não equivale a uma certificação de conformidade ABNT |
| Histórico e organização do repositório | README, documentação e histórico Git | Uma versão vigente de cada artefato, com versões superadas recuperáveis no histórico Git |
| Identificação e relatório de participação | Campos reservados no dossiê | Pendente de preenchimento pelo grupo, conforme combinado |
| Vídeo com pelo menos dois alunos | Roteiro em apresentacao | Roteiro disponível; gravação e conferência pendentes. Seis a sete minutos são uma sugestão do roteiro, não exigência identificada no enunciado |

## Leitura dos PNGs

O resultado da regeneração está em ../validacao/conferencia_png.csv. Para a gravação, abrir as imagens diretamente em Exportacoes, com zoom que permita ler nomes, guardas e mensagens. Evitar mostrar um diagrama extenso inteiro em uma janela reduzida enquanto se explica um detalhe. A imagem da agenda mede 1755 por 1397 pixels; o DER mede 2074 por 899 pixels. A resolução de origem está preservada, mas a redução para a largura de uma página pode tornar o texto pequeno.

## Organização adotada

Há um DOCX vigente, um PDF correspondente, 14 fontes editáveis e 14 PNGs. As versões PsiWeb_Dossie_v1 e PsiWeb_Dossie_Organizado_v1_3 não fazem parte deste pacote. As pastas Diagramas_att_png e plantuml_renderizados também não fazem parte do conjunto vigente. As versões anteriores permanecem recuperáveis pelo histórico do Git.

O DDL mantém o nome legado PsiWeb_SQL_v1_2.sql para preservar os caminhos usados no dossiê. Seu conteúdo vigente inclui PROCESSANDO no estado do lembrete. Não existe outro DDL concorrente neste pacote. O gerador foi ajustado para escrever somente em diagramas/Exportacoes.

## Verificações efetivamente executadas

1. Compilação sintática das 14 fontes com PlantUML 1.2026.10, sem erros.
2. Regeneração dos 14 PNGs em diretório de conferência e comparação por SHA-256 com as exportações vigentes, com igualdade em todos os pares.
3. Inspeção visual dos 14 diagramas em pranchas de conferência, sem imagem de erro, truncamento externo evidente ou conteúdo ausente aparente.
4. Comparação estática entre DDL, dicionário, DER, matriz, estados e contratos pelo verificador existente. As 14 imagens também foram localizadas no conteúdo de mídia do Word pelo mesmo SHA-256, confirmando a correspondência com as figuras incorporadas.
5. Conferência de inventário e de destinos dos links Markdown locais pelo verificador de organização.
6. Consulta das referências externas da bibliografia. As páginas da ISO bloquearam a abertura automatizada direta com HTTP 403, mas os respectivos títulos e identificadores foram confirmados no índice de busca do domínio oficial. UFSC e PlantUML abriram diretamente. Portanto, a existência da referência foi conferida, sem afirmar resposta HTTP 200 em todos os endereços.

Não foram executados testes funcionais, de concorrência, acessibilidade ou integração de uma aplicação. O DDL revisado não foi executado no MySQL. As verificações estáticas não substituem essas etapas.

## Referências externas conferidas

| Referência | Endereço |
| --- | --- |
| ISO/IEC 25010:2023 | https://www.iso.org/standard/78176.html |
| ISO/IEC 25019:2023 | https://www.iso.org/standard/78177.html |
| ISO/IEC 19505-2:2012 | https://www.iso.org/standard/52854.html |
| ISO/IEC/IEEE 12207:2026 | https://www.iso.org/standard/90219.html |
| ISO/IEC/IEEE 29148:2018 | https://www.iso.org/standard/72089.html |
| ISO/IEC/IEEE 42010:2022 | https://www.iso.org/standard/74393.html |
| ISO/IEC 33001:2015 | https://www.iso.org/standard/54175.html |
| Tutorial de relatório técnico da UFSC | https://repositorio.ufsc.br/handle/123456789/198047 |
| PlantUML | https://plantuml.com/ |

## Controle da revisão

A organização mantém uma única versão vigente de cada material. Os commits registram as retiradas e atualizações, preservando as versões anteriores no histórico Git. A revisão permanece na branch av3-revisao-modelagem. A incorporação à main depende da verificação e validação do líder.

## Atualização complementar em 29/11/2026

A revisão 1.6 corrige `03_classes.puml` e `12_componentes.puml`, regenera `03_classes.png` e `12_componentes.png`, substitui as figuras correspondentes no Word e atualiza as descrições e o critério CA-RNF-006. `Intervalo` é um objeto de valor, não uma nova entidade persistente. O agrupamento `Repositorios` na Figura 12 é visual; os oito contratos efetivos estão individualizados no diagrama de pacotes.

Nesta revisão foi executada a compilação PlantUML em ambiente Java 21 e foi conferida a presença dos 14 PNGs e das suas fontes. O script `verificar_consistencia.ps1` foi ajustado, mas **deve ser novamente executado em PowerShell no Windows** para confirmar os testes específicos do ambiente de entrega. Não houve execução do DDL MySQL nem de uma aplicação. As fotografias de teste do MariaDB referem-se à estrutura anterior ao acréscimo de `PROCESSANDO`.


## Complemento da revisão 1.8
Os diagramas 02, 03, 04, 11, 12 e 13 foram exportados novamente em alta resolução; a leitura no PDF deve ser conferida após a exportação final. A matriz tem 32 registros (15 RF, 7 RNF e 10 RN). O script PowerShell atualizado precisa ser reexecutado no Windows depois do commit. Conferir evidência de participação individual e gravação do vídeo.
