# Documentação do PsiWeb
A revisão documental 1.6 integra o dossiê da AV3 de Análise Orientada a Objetos. O projeto descreve a análise e o projeto de uma plataforma administrativa para profissionais da Psicologia. A implementação funcional não é o produto principal solicitado.

## Arquivos vigentes
Os caminhos são relativos a Dossie_PsiWeb_AV3.

| Artefato | Caminho |
| --- | --- |
| Dossiê editável | DossiePsiWebAV3.docx |
| Consulta do dossiê | DossiePsiWebAV3.pdf |
| Fontes UML | diagramas/Arquivos PlantUML |
| Imagens vigentes | diagramas/Exportacoes |
| Estrutura relacional | banco/PsiWeb_SQL_v1_2.sql |
| Dicionário completo | documentacao/dicionario_dados.csv |
| Matriz completa | documentacao/matriz_rastreabilidade.csv |
| Decisões desta revisão | documentacao/decisoes_revisao.md |
| Contratos da aplicação | documentacao/contratos_aplicacao.md |
| Verificação técnica | validacao/RELATORIO_VALIDACAO_TECNICA.md |
| Roteiro para dois apresentadores | apresentacao/roteiro_pitch.md |

O Word e o PDF indicados acima são os únicos dossiês vigentes deste pacote. As fontes editáveis ficam em Arquivos PlantUML e as imagens correspondentes em Exportacoes. As versões anteriores podem ser recuperadas no histórico do Git. O nome legado PsiWeb_SQL_v1_2.sql identifica o único DDL vigente, com o estado PROCESSANDO. Consulte conferencia_entrega.md para conhecer os resultados e as ressalvas da auditoria.

## Conteúdo consolidado
O catálogo reúne 15 requisitos funcionais, 7 requisitos não funcionais, 10 regras de negócio e 9 casos de uso. Há 14 fontes UML. O DDL, o DER e o dicionário mantêm 15 tabelas e 57 campos. A matriz relaciona requisito, caso de uso, classe, persistência, interação, qualidade e teste conceitual. Os arquivos CSV usam UTF-8 e ponto e vírgula como separador.

A edição limitada do próprio perfil está em RF-004 e UC-03. A consulta exclusiva da própria agenda está em RF-015 e UC-04. RN-009 define a expiração dos agendamentos PENDENTES ao alcançar o início. RN-010 define uma tentativa automática de lembrete e a aquisição atômica no estado PROCESSANDO. O catálogo de contratos padroniza os nomes e a tipagem conceitual das interfaces utilizadas pelos serviços. A UML de classes explicita o objeto de valor Intervalo e a UML de componentes identifica interfaces requeridas/fornecidas e adaptadores SQL/e-mail.

Essas definições pertencem à proposta desta revisão. O líder deverá verificá-las antes de incorporá-las à main. Não são apresentadas como decisões anteriormente aprovadas pelo grupo.

## Verificação
O relatório técnico distingue compilação de UML, comparação estrutural, revisão conceitual e testes de aplicação. A execução anterior em MariaDB pertence à versão anterior do esquema. A alteração do ENUM de lembrete.status exige uma nova execução para comprovar a versão revisada em um SGBD. O script atual descreve criação de base nova, não migração de dados existentes.

Para compilar as fontes, utilizar Java e o PlantUML fornecido na pasta validacao. A rotina gera as imagens diretamente em diagramas/Exportacoes, sem criar outro conjunto de PNGs. Em validacao, executar validar_plantuml.bat com o caminho do JAR. O verificador de consistência é verificar_consistencia.ps1, executado na pasta validacao por PowerShell. Consultar o relatório produzido nesta revisão para os resultados efetivamente obtidos.

## Conclusão da entrega
A equipe preencherá os nomes, as matrículas e as contribuições reais dos integrantes. O vídeo deve contar com pelo menos dois alunos explicando partes diferentes. O roteiro acompanha os artefatos atuais e recomenda uma apresentação de seis a sete minutos, sem tratar essa duração como exigência do professor.

Antes da entrega, validar a revisão com o líder, preencher os dados da equipe, conferir a gravação e verificar a correspondência entre os arquivos enviados e o vídeo.


## Correções finais de tipagem e componentes

Na revisão 1.6, as operações `autenticar`, `autoriza`, `atualizarPerfilProprio`, `contem` e `expirar` foram tipadas. O tipo `Intervalo` não representa tabela adicional. A Figura 12 separa as interfaces de serviços, os contratos exigidos pela aplicação e os adaptadores de persistência/e-mail; `Repositorios` indica um agrupamento visual dos oito contratos declarados individualmente na visão de pacotes. A geração dos PNGs e o relatório técnico devem acompanhar estas fontes.
