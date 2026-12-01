-- PSIWEB | TESTE DE INTEGRIDADE | SOMENTE EM BASE DESCARTAVEL DE TESTES
-- Executar DEPOIS de banco/PsiWeb_SQL_v1_2.sql em uma base nova. Insere dados ficticios.
-- Os erros de T1, T2, T3, T5 (segundo INSERT), T6 e T7 sao esperados: comprovam as restricoes.
-- Executar com o cliente mysql usando --force para continuar apos cada erro esperado.
USE psiweb;
-- Dados ficticios minimos (sem dados reais)
INSERT INTO usuario(email,senha_hash) VALUES ('ana.ficticia@exemplo.test','hash-ficticio');
INSERT INTO psicologo(usuario_id,nome,crp) VALUES (1,'Ana (ficticia)','00/00000');
INSERT INTO paciente(nome) VALUES ('Paciente (ficticio)');
INSERT INTO vinculo_profissional(psicologo_id,paciente_id) VALUES (1,1);
INSERT INTO agendamento(psicologo_id,paciente_id,inicio,fim) VALUES (1,1,'2027-01-10 09:00','2027-01-10 10:00');
SELECT 'T0 insercoes validas' AS teste, COUNT(*) AS agendamentos FROM agendamento;
SELECT 'T1 CHECK inicio<fim (deve falhar)' AS teste;
INSERT INTO agendamento(psicologo_id,paciente_id,inicio,fim) VALUES (1,1,'2027-01-10 10:00','2027-01-10 09:00');
SELECT 'T2 FK paciente inexistente (deve falhar)' AS teste;
INSERT INTO agendamento(psicologo_id,paciente_id,inicio,fim) VALUES (1,999,'2027-01-11 09:00','2027-01-11 10:00');
SELECT 'T3 ENUM invalido (deve falhar)' AS teste;
INSERT INTO lembrete(agendamento_id,envio_previsto,status) VALUES (1,'2027-01-09 09:00','INEXISTENTE');
SELECT 'T4 lembrete valido PENDENTE -> PROCESSANDO' AS teste;
INSERT INTO lembrete(agendamento_id,envio_previsto) VALUES (1,'2027-01-09 09:00');
UPDATE lembrete SET status='PROCESSANDO' WHERE id=1 AND status='PENDENTE';
SELECT ROW_COUNT() AS linhas_adquiridas;
SELECT 'T5 atendimento unico por agendamento (2o deve falhar)' AS teste;
INSERT INTO atendimento(agendamento_id) VALUES (1);
INSERT INTO atendimento(agendamento_id) VALUES (1);
SELECT 'T6 email UNIQUE (deve falhar)' AS teste;
INSERT INTO usuario(email,senha_hash) VALUES ('ana.ficticia@exemplo.test','x');
SELECT 'T7 exclusao com dependentes bloqueada (deve falhar)' AS teste;
DELETE FROM agendamento WHERE id=1;
SELECT 'FIM' AS teste, (SELECT COUNT(*) FROM agendamento) ag, (SELECT COUNT(*) FROM lembrete) lb, (SELECT COUNT(*) FROM atendimento) at;
