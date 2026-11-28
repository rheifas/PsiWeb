# Verificação técnica do PsiWeb

O relatório desta pasta registra os resultados e seus limites. A revisão 1.5 possui 14 fontes UML e 14 exportações vigentes em diagramas/Exportacoes.

Para conferir a sintaxe e gerar imagens, executar validar_plantuml.bat com Java e um JAR do PlantUML. A rotina antiga grava sua saída em plantuml_renderizados. Conferir essas imagens e somente então atualizar Exportacoes e o dossiê.

Para comparar DDL, dicionário, DER, contratos e matriz, executar verificar_consistencia.ps1 com PowerShell. O arquivo resultado_consistencia.txt contém a saída desta revisão.

validar_estrutura_mysql.sql contém consultas para uma base de testes criada pelo DDL. Nenhuma execução do banco revisado é presumida pelo verificador estático.

