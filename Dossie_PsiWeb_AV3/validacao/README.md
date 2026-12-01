# Verificação técnica do PsiWeb

O pacote contém 14 fontes editáveis em diagramas/Arquivos PlantUML e um único conjunto de 14 PNGs em diagramas/Exportacoes.

Executar validar_plantuml.bat na pasta validacao. O script utiliza Java e o JAR fornecido, verifica a sintaxe em UTF-8 e atualiza diretamente Exportacoes. A quantidade de fontes diferente de 14 encerra a execução com erro. O processo não cria pastas alternativas de imagens.

Executar verificar_consistencia.ps1 por PowerShell para comparar DDL, dicionário, DER, contratos e matriz. Executar verificar_organizacao.ps1 para conferir o inventário e os links Markdown locais.

O arquivo validar_estrutura_mysql.sql contém consultas destinadas a uma base de testes criada pelo DDL. Em 01/12/2026, o esquema 1.8 foi executado em bases descartáveis MySQL 8.0.33 e 9.7.4, com este validador e com teste_integridade_mysql.sql (dados fictícios); os resultados estão em resultado_mysql.txt. Compilação de PlantUML e comparação estática não comprovam comportamento funcional ou concorrência.

A conferência dos requisitos do professor está em ../documentacao/conferencia_entrega.md. O resultado técnico anterior permanece em RELATORIO_VALIDACAO_TECNICA.md.
Na revisão 1.6, o verificador inclui a assinatura `expirar(agora: DateTime)` e a checagem de `Intervalo`. A execução deste verificador em PowerShell deve ser confirmada no ambiente Windows da equipe; a compilação PlantUML será registrada separadamente. Não confundir execução de SQL em MariaDB da versão anterior com execução do esquema vigente.


**Revisão 1.8:** a matriz contém 15 RF, 7 RNF e 10 RN; o validador PowerShell foi estendido e salvo em UTF-8 com BOM para Windows PowerShell 5.1. Ambos os scripts foram executados com sucesso em PowerShell 7.4 em 01/12/2026 (resultado_consistencia.txt e resultado_organizacao.txt); a execução em Windows PowerShell 5.1 é opcional para evidência no ambiente Windows.
