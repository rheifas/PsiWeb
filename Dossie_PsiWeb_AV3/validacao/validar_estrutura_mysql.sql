-- PSIWEB | VALIDADOR DE ESTRUTURA | SOMENTE LEITURA
-- Executar DEPOIS do arquivo banco/PsiWeb_SQL_v1_2.sql no MySQL 8.0.16+.
-- Este script não altera o schema nem os dados.

SELECT VERSION() AS versao_mysql;

SELECT 'TABELAS' AS item, COUNT(*) AS encontrado, 15 AS esperado,
       IF(COUNT(*) = 15, 'OK', 'REVISAR') AS resultado
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'psiweb' AND TABLE_TYPE = 'BASE TABLE'
UNION ALL
SELECT 'COLUNAS', COUNT(*), 57,
       IF(COUNT(*) = 57, 'OK', 'REVISAR')
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'psiweb'
UNION ALL
SELECT 'CHAVES_ESTRANGEIRAS', COUNT(*), 16,
       IF(COUNT(*) = 16, 'OK', 'REVISAR')
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'psiweb' AND REFERENCED_TABLE_NAME IS NOT NULL
UNION ALL
SELECT 'RESTRICOES_CHECK', COUNT(*), 2,
       IF(COUNT(*) = 2, 'OK', 'REVISAR')
FROM information_schema.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'psiweb' AND CONSTRAINT_TYPE = 'CHECK';

-- Tipos dos campos de status para conferência humana.
SELECT TABLE_NAME, COLUMN_NAME, COLUMN_TYPE
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'psiweb'
  AND COLUMN_NAME = 'status'
ORDER BY TABLE_NAME;

-- Lista de todas as relações FK efetivamente instaladas.
SELECT TABLE_NAME, COLUMN_NAME, REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'psiweb' AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, COLUMN_NAME;
