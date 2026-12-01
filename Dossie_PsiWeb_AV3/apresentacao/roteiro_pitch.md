# Roteiro do vídeo-pitch do PsiWeb (versão 1.8)

## Base e regras deste roteiro

- Base: enunciado da AV3 (`AV3-AOO (2).docx`), seção 17 ("Vídeo em formato de pitch"), seção 18.2 (critérios do pitch) e seção 19 (participação mínima de dois alunos). O conteúdo vem do dossiê PsiWeb versão 1.8 e dos slides `SlidesPitchPsiWebAV3.pptx`.
- Ordem: as sete partes seguem exatamente a ordem do quadro do §17: **Abertura, Contexto, Solução, Modelagem, Qualidade, Decisões e Encerramento**.
- Orientação do professor (§17): "o pitch deve destacar decisões e coerência". Ler o documento ou apenas exibir diagramas não demonstra domínio. Por isso, cada fala explica **uma decisão** e **onde ela aparece nos artefatos**. Os textos abaixo devem ser falados com naturalidade, sem leitura literal na tela.
- Participação: quatro integrantes falam partes diferentes (o §17 exige pelo menos dois). A divisão segue os slides: Guilherme Sales Junqueira Xavier (slides 1 a 6), Gilson de Araújo Prata Júnior (slides 7 a 9), Pedro Gustavo Bispo dos Santos (slides 10 a 13) e Ivan Ramos de Oliveira Mourão (slides 14 a 17).
- Duração: cerca de 8 minutos e 20 segundos, somando os tempos abaixo. O enunciado não fixa duração; o tempo é uma escolha do grupo.
- Critérios que o roteiro procura cobrir (§18.2): "Pitch: problema, solução e inovação" (0,80), "Pitch: domínio e comunicação" (0,70) e "Coerência entre dossiê e pitch" (0,50).

| Parte do §17 | Conteúdo esperado pelo enunciado | Slides | Quem fala | Tempo |
| --- | --- | --- | --- | --- |
| Abertura | Nome do projeto, integrantes e problema | 1 e 2 | Guilherme | 60 s |
| Contexto | Quem são os usuários e por que a modelagem é necessária | 3 | Guilherme | 30 s |
| Solução | Visão geral do sistema e inovação proposta | 4 e 5 | Guilherme | 60 s |
| Modelagem | Casos de uso, classes, sequência, estados, arquitetura e persistência | 6 a 12 | Guilherme, Gilson e Pedro | 205 s |
| Qualidade | Como normas, rastreabilidade e critérios de qualidade foram aplicados | 13 e 14 | Pedro e Ivan | 70 s |
| Decisões | Alternativas consideradas e justificativas | 15 | Ivan | 40 s |
| Encerramento | Valor do modelo para futura implementação, limitações e próximos passos | 16 e 17 | Ivan | 35 s |

---

## 1. Abertura: nome do projeto, integrantes e problema

**Guilherme Sales Junqueira Xavier. Slides 1 e 2. Cerca de 60 segundos.**
Exibir o slide 1 (capa com a equipe) e, depois, o slide 2 (problema e questão do problema).

> "Olá. Este é o PsiWeb, o projeto de modelagem orientada a objetos de uma plataforma para profissionais da Psicologia, desenvolvido para a AV3 de Análise Orientada a Objetos, com o professor Celso Barreto da Silva. A equipe é formada por Guilherme Sales Junqueira Xavier, Gustavo Gomes Ferraz, Gilson de Araújo Prata Júnior, Pedro Gustavo Bispo dos Santos, Ivan Ramos de Oliveira Mourão e Rafael Mendes Sampaio Scherer.
>
> O problema é o de uma organização que reúne psicólogos de várias áreas. Cadastros, permissões, atendimentos, agenda e documentos estão em planilhas e ferramentas sem integração. A organização não sabe com clareza quem pode acessar cada informação nem como as entidades do domínio se relacionam. A questão que guiou o trabalho foi: como modelar uma plataforma flexível e segura, garantindo que diagramas, requisitos, regras, dados e critérios de qualidade descrevam o mesmo produto?"

Fonte no dossiê: seções 1 e 2; enunciado §2.

## 2. Contexto: quem são os usuários e por que a modelagem é necessária

**Guilherme Sales Junqueira Xavier. Slide 3. Cerca de 30 segundos.**
Exibir o diagrama de contexto (Figura 1) e o quadro de atores.

> "Os usuários são o administrador, o psicólogo, o atendente e, opcionalmente, o paciente com conta, além de um serviço externo de notificação. Cada um tem limites claros: o administrador gerencia acessos e auditoria sem ver senha em texto puro, e o paciente consulta apenas as próprias informações. A modelagem é necessária porque a organização exige o projeto antes de contratar a construção: outra equipe deve conseguir entender o sistema e iniciar o desenvolvimento usando apenas o dossiê."

Fonte no dossiê: seções 2 e 3; enunciado §1 e §6.

## 3. Solução: visão geral do sistema e inovação proposta

**Guilherme Sales Junqueira Xavier. Slides 4 e 5. Cerca de 60 segundos.**
Exibir os módulos e os números (slide 4) e, depois, o ciclo do lembrete (slide 5).

> "A solução é uma especificação única e rastreável, que cobre os módulos de identidade e acesso, administração, psicólogos, pacientes e vínculos, agenda, atendimento e a inovação. São quinze requisitos funcionais, sete não funcionais, dez regras de negócio, nove casos de uso, quatorze diagramas UML editáveis e um banco com quinze tabelas. O atendimento é um registro administrativo, não um prontuário clínico.
>
> A inovação é o lembrete programado de consultas confirmadas. A agenda programa o lembrete, e um disparador temporal inicia o envio no horário previsto. Só há envio se o agendamento estiver confirmado e antes do início, com mensagem mínima e sem conteúdo clínico. Decidimos fazer uma única tentativa automática: falha ou timeout ficam registrados como FALHOU, sem reenvio, para não presumir que a mensagem foi entregue."

Fonte no dossiê: seções 2, 4, 4.2 (RN-008, RN-010) e 5.8 (UC-08).

## 4. Modelagem: casos de uso, classes, sequência, estados, arquitetura e persistência

### 4.1 Casos de uso

**Guilherme Sales Junqueira Xavier. Slide 6. Cerca de 30 segundos.**
Exibir o diagrama de casos de uso (Figura 2), ampliado.

> "Os nove casos de uso cobrem autenticar, administrar acesso, manter cadastros, gerenciar agenda, registrar atendimento, consultar histórico, consultar auditoria, enviar lembrete e consultar o painel. As validações comuns de autorização aparecem como include. Uma decisão: o envio de lembrete não estende a agenda, porque é um processo autônomo, acionado pelo tempo. Cada caso tem especificação textual com atores, condições prévias, fluxo principal, alternativas e exceções, e todos estão ligados a requisitos."

Fonte no dossiê: seções 5 e 6.

### 4.2 Classes

**Gilson de Araújo Prata Júnior. Slide 7. Cerca de 35 segundos.**
Exibir o diagrama de classes (Figura 3), ampliando Usuario, Paciente e VinculoProfissional.

> "No diagrama de classes, a decisão principal foi separar a conta de acesso do cadastro de paciente. Um paciente pode existir sem conta; por isso, a ligação com Usuario é uma associação opcional, e não herança. O vínculo entre psicólogo e paciente é uma classe própria, porque tem estado. O período de tempo foi modelado como o objeto de valor Intervalo, de início a fim, sem tabela própria. As classes trazem atributos, operações, tipos, visibilidades e multiplicidades."

Fonte no dossiê: seções 6 (Figura 3), 6.1 e 8.

### 4.3 Persistência

**Gilson de Araújo Prata Júnior. Slide 8. Cerca de 35 segundos.**
Exibir o DER lógico (Figura 14), ampliado.

> "Na persistência, as classes são mapeadas para quinze tabelas e cinquenta e sete campos, descritos no dicionário de dados. As associações muitos para muitos viram tabelas de junção, como usuario_perfil e psicologo_area. As chaves estrangeiras usam restrição, sem exclusão em cascata, e os cadastros são inativados logicamente para preservar o histórico. A normalização foi justificada até a terceira forma normal, e não há herança a mapear."

Fonte no dossiê: seção 7, dicionário de dados e DDL.

### 4.4 Sequência

**Gilson de Araújo Prata Júnior. Slide 9. Cerca de 35 segundos.**
Exibir a sequência de agendamento (Figura 6), ampliada.

> "Há três diagramas de sequência para casos críticos: autenticação, agendamento e atendimento. No agendamento, o sistema verifica, nesta ordem, a permissão, o vínculo ativo, a disponibilidade do psicólogo e a ausência de conflito, e só então cria o agendamento como PENDENTE. As mensagens correspondem às operações dos serviços e repositórios. Na consulta da própria agenda, o paciente é identificado pela conta autenticada, e não por um identificador enviado pela tela."

Fonte no dossiê: seções 5.4 e 6 (Figuras 5, 6 e 7); RF-015.

### 4.5 Estados

**Pedro Gustavo Bispo dos Santos. Slide 10. Cerca de 30 segundos.**
Exibir a máquina de estados do agendamento (Figura 10).

> "A máquina de estados mostra o ciclo de vida do agendamento: PENDENTE, CONFIRMADO, CANCELADO, REALIZADO e EXPIRADO. Um agendamento pendente expira quando o horário de início chega, e a confirmação revalida esse prazo. Decidimos que um agendamento confirmado não expira sozinho, porque ausência e realização são situações diferentes. Os estados finais não voltam para pendente."

Fonte no dossiê: RN-009 (seção 4.2), UC-04 e Figura 10.

### 4.6 Arquitetura

**Pedro Gustavo Bispo dos Santos. Slide 11. Cerca de 40 segundos.**
Exibir os pacotes (Figura 11) e os componentes (Figura 12).

> "A arquitetura separa apresentação, aplicação, domínio e infraestrutura. A aplicação declara as interfaces, como os repositórios e o GatewayNotificacao, e a infraestrutura fornece as implementações. Somente os adaptadores SQL e de e-mail acessam o MySQL e o provedor externo. Assim, não há ciclos entre pacotes e os serviços não dependem de tecnologia. O diagrama de implantação mostra os nós e os canais protegidos."

Fonte no dossiê: seções 6 (Figuras 11, 12 e 13) e 8; RNF-006.

### 4.7 Princípios de orientação a objetos

**Pedro Gustavo Bispo dos Santos. Slide 12. Cerca de 30 segundos.**

> "Os princípios de orientação a objetos aparecem no próprio modelo. As classes abstraem os conceitos do domínio e protegem seu estado com atributos privados e operações como confirmar e expirar. Não usamos herança entre papéis, porque o papel vem dos perfis. O polimorfismo está nos contratos: repositórios e gateway de notificação podem ter implementações substituíveis. Isso também expressa os princípios SOLID, em especial responsabilidade única e inversão de dependências."

Fonte no dossiê: seção 8; enunciado §11.

## 5. Qualidade: como normas, rastreabilidade e critérios de qualidade foram aplicados

**Pedro Gustavo Bispo dos Santos. Slide 13. Cerca de 30 segundos.**
Exibir o quadro de qualidade.

> "O plano de qualidade seleciona sete características da ISO/IEC 25010 de 2023, acima das cinco pedidas. Cada uma virou um critério verificável. Por exemplo, flexibilidade: acrescentar uma área de atuação exige apenas um novo registro e uma associação, sem alterar as classes centrais. Esses critérios são conceituais e serão medidos quando houver implementação ou protótipo."

**Ivan Ramos de Oliveira Mourão. Slide 14. Cerca de 40 segundos.**
Exibir as normas e a linha da matriz (RF-015).

> "As normas orientaram cada parte do trabalho: a 29148 nos requisitos, a 42010 nas visões de arquitetura, a 12207 no ciclo de vida, a 25019 na qualidade em uso, a família 330xx na autoavaliação do processo e a UML 2 na notação. As normas retiradas, 9126 e 15504, aparecem só como histórico. A rastreabilidade liga cada requisito a caso de uso, classe, persistência, interação, qualidade e teste conceitual. Por exemplo, o RF-015 liga-se ao caso de uso de agenda, às classes Usuario, Paciente e Agendamento e à recusa de acesso a dados de outra pessoa."

Fonte no dossiê: seções 9, 9.1, 10, 11 e 12; enunciado §12 e §13.

## 6. Decisões: alternativas consideradas e justificativas

**Ivan Ramos de Oliveira Mourão. Slide 15. Cerca de 40 segundos.**
Exibir o quadro de alternativas.

> "Algumas alternativas foram consideradas e descartadas. Paciente como subclasse de usuário: descartado, porque um paciente pode existir sem conta. Lembrete ligado à agenda por extend: descartado, porque o envio é um processo autônomo. Exclusão em cascata no banco: substituída por restrição e inativação lógica, para preservar o histórico. Reenvio automático do lembrete: substituído por uma única tentativa registrada, para não presumir entrega."

Fonte no dossiê: seções 6, 6.1 e 8; RN-010.

## 7. Encerramento: valor do modelo para futura implementação, limitações e próximos passos

**Ivan Ramos de Oliveira Mourão. Slides 16 e 17. Cerca de 35 segundos.**
Exibir o slide 16 e encerrar no slide 17.

> "O valor do modelo é entregar uma especificação organizada do comportamento, da estrutura e da persistência, com fontes editáveis e rastreabilidade, para que outra equipe possa iniciar o desenvolvimento. As limitações: não é um software implantado nem um prontuário clínico, e ainda não há testes de desempenho, acessibilidade ou execução do banco atual em MySQL. Os próximos passos são implementar e testar autorização, concorrência, transações e integração externa. Obrigado."

Fonte no dossiê: seções 13 e 16.

---

## Conferência antes de gravar

1. Cada um dos quatro apresentadores deve falar a sua parte com as próprias palavras, mantendo as decisões e os termos acima. O professor avalia "domínio e comunicação": ler o texto na tela reduz a nota.
2. Ampliar cada diagrama durante a explicação. Os diagramas 02, 03, 06, 08, 11 e 14 ficam ilegíveis em página inteira.
3. Mostrar somente artefatos que constam no dossiê 1.8, para garantir a "coerência entre dossiê e pitch".
4. Conferir o áudio, o início com o nome do projeto e dos integrantes e o encerramento.
5. Depois da gravação, atualizar a seção 14 do dossiê de "prevista" para "realizada".
