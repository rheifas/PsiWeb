# Roteiro da apresentação do PsiWeb

O vídeo apresenta o dossiê de Análise Orientada a Objetos e as decisões que permitem orientar uma implementação futura. A duração sugerida é de seis a sete minutos. Essa duração é uma escolha de organização, pois o enunciado exige participação mínima de dois alunos, sem fixar duração.

Antes de gravar, substituir as identificações dos apresentadores pelos nomes reais. Os dois participantes devem explicar partes diferentes, com voz audível e diagramas legíveis. Exibir somente os artefatos desta revisão. A validação do líder e os dados da equipe devem ser concluídos antes da entrega definitiva.

## Abertura e problema

Apresentador 1, aproximadamente 45 segundos. Exibir a capa e o diagrama de contexto.

“Somos a equipe responsável pelo PsiWeb, uma proposta de plataforma administrativa para profissionais da Psicologia. O problema apresentado envolve cadastros, agendas, permissões e registros distribuídos entre ferramentas sem integração. Nosso trabalho organiza esses elementos em um dossiê de análise e projeto que poderá orientar o desenvolvimento do sistema. A proposta centraliza as informações administrativas e delimita o acesso de cada participante.”

## Escopo e inovação

Apresentador 2, aproximadamente 45 segundos. Exibir o diagrama de casos de uso.

“O modelo contempla identidade e acesso, cadastros, vínculos profissionais, disponibilidade, agenda, atendimento administrativo e auditoria. O psicólogo pode editar os dados permitidos do próprio perfil. O paciente com conta consulta somente sua própria agenda. A inovação escolhida consiste no lembrete programado de consultas confirmadas, com uma mensagem administrativa mínima e sem conteúdo clínico.”

## Objetos e persistência

Apresentador 1, aproximadamente 60 segundos. Exibir o diagrama de classes e ampliar os vínculos. Em seguida, exibir o DER.

“Uma decisão importante foi separar a conta de acesso do cadastro de paciente. Um paciente pode existir sem conta, e o vínculo profissional associa esse cadastro ao psicólogo. Perfis e permissões controlam as operações autorizadas. As associações com várias ocorrências são representadas por tabelas de junção. O banco possui quinze tabelas e cinquenta e sete campos, descritos no dicionário de dados. A revisão preserva essas quantidades e acrescenta o estado PROCESSANDO ao domínio do lembrete.”

## Comportamento e situações de recusa

Apresentador 2, aproximadamente 90 segundos. Exibir a sequência de agendamento, a sequência de atendimento e a máquina de estados, em momentos separados.

“A criação do agendamento verifica permissão, vínculo ativo, disponibilidade e ausência de conflito. Na consulta da própria agenda, o sistema identifica o paciente pela conta autenticada e não aceita um identificador arbitrário para ampliar o acesso. O registro de atendimento exige um agendamento confirmado e não pode ser duplicado. O atendimento e a alteração para REALIZADO pertencem à mesma transação conceitual.

Também definimos o prazo de expiração. Um agendamento ainda PENDENTE expira quando seu início é alcançado. A confirmação revalida essa condição, inclusive se a rotina temporal ainda não tiver sido executada. Um agendamento CONFIRMADO não expira automaticamente, pois ausência e realização representam situações diferentes.”

## Arquitetura e lembretes

Apresentador 1, aproximadamente 65 segundos. Exibir os pacotes e, depois, os componentes.

“A arquitetura separa apresentação, aplicação, domínio e infraestrutura. Os serviços utilizam interfaces declaradas na aplicação, e a infraestrutura fornece suas implementações. Os nomes desses contratos foram padronizados entre os diagramas.

No lembrete, a agenda programa o envio, e o disparador temporal inicia o processamento. A aquisição do registro altera seu estado de PENDENTE para PROCESSANDO de forma atômica. Há uma tentativa automática. Aceitação pelo serviço externo gera ENVIADO, enquanto falha ou resposta incerta gera FALHOU, sem reenvio automático. Essa decisão evita presumir entrega exatamente uma vez e mantém explícito o tratamento das falhas.”

## Qualidade e rastreabilidade

Apresentador 2, aproximadamente 65 segundos. Exibir uma linha da matriz completa e o quadro de qualidade.

“A matriz relaciona os quinze requisitos funcionais e os sete requisitos não funcionais aos casos de uso, classes, persistência, diagramas, qualidade e testes conceituais. Por exemplo, o requisito de consultar a própria agenda está ligado ao caso de uso de agenda e ao filtro do paciente autenticado. O cenário de acesso a dados de outra pessoa deve ser recusado.

O plano de qualidade utiliza características da ISO IEC 25010, incluindo segurança, adequação funcional, confiabilidade e manutenibilidade. As normas também orientam os requisitos, a arquitetura e a autoavaliação do processo. A coerência é demonstrada pelas correspondências entre os artefatos e pelas verificações registradas, sem apresentar testes de uma aplicação que ainda não foi implementada.”

## Encerramento

Apresentador 1, aproximadamente 30 segundos. Exibir a organização dos arquivos e retornar à capa.

“O resultado é uma especificação organizada do comportamento, da estrutura e da persistência do PsiWeb. A futura implementação deverá desenvolver e testar autorização, concorrência, transações e comunicação externa. As fontes editáveis, os diagramas e o dossiê permitem revisar essas decisões com rastreabilidade. A versão de trabalho será incorporada à principal após a validação do líder.”

## Conferência antes da gravação

1. Preencher a identificação e as contribuições reais da equipe.
2. Validar com o líder as decisões da revisão, especialmente a expiração e a tentativa única de lembrete.
3. Ensaiar a troca entre os dois apresentadores e ajustar a duração.
4. Ampliar cada diagrama durante a explicação, evitando exibir páginas inteiras com texto pequeno.
5. Utilizar o relatório de validação para mencionar somente as verificações efetivamente executadas.
6. Conferir áudio, início, encerramento e correspondência entre o vídeo e os arquivos finais.
