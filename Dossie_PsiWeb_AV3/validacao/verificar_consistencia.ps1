$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot
function Require($condition,$message){if(-not $condition){throw $message}}
$sql=Get-Content -LiteralPath (Join-Path $root 'banco\PsiWeb_SQL_v1_2.sql') -Raw
$ddl=@{}
foreach($m in [regex]::Matches($sql,'(?ms)^CREATE TABLE (\w+) \((.*?)^\) ENGINE')){
 $cols=@{};foreach($line in ($m.Groups[2].Value -split "`n")){if($line -match '^\s+(\w+)\s+(BIGINT|VARCHAR\(\d+\)|BOOLEAN|DATETIME|ENUM\([^\r\n]+?\))(?=\s|,)'){$cols[$Matches[1]]=$Matches[2]}};$ddl[$m.Groups[1].Value]=$cols
}
Require ($ddl.Count -eq 15) 'Quantidade incorreta de tabelas'
$count=($ddl.Values|ForEach-Object {$_.Count}|Measure-Object -Sum).Sum
Require ($count -eq 57) 'Quantidade incorreta de campos'
Require ([regex]::Matches($sql,'(?m)^\s*FOREIGN KEY\(').Count -eq 16) 'Quantidade incorreta de chaves estrangeiras'
Require ([regex]::Matches($sql,'(?m)^\s*CHECK\(').Count -eq 2) 'Quantidade incorreta de restricoes CHECK'
$dictionary=Import-Csv -LiteralPath (Join-Path $root 'documentacao\dicionario_dados.csv') -Delimiter ';'
Require ($dictionary.Count -eq 57) 'Dicionario incompleto'
foreach($r in $dictionary){Require ($ddl.ContainsKey($r.tabela) -and $ddl[$r.tabela].ContainsKey($r.campo)) ('Campo ausente no DDL: '+$r.tabela+'.'+$r.campo);Require (($ddl[$r.tabela][$r.campo] -replace '\s','') -eq ($r.tipo_sql -replace '\s','')) ('Tipo divergente: '+$r.tabela+'.'+$r.campo)}
$sources=@(Get-ChildItem -LiteralPath (Join-Path $root 'diagramas\Arquivos PlantUML') -Filter '*.puml')
Require ($sources.Count -eq 14) 'Quantidade incorreta de fontes UML'
$der=Get-Content -LiteralPath (Join-Path $root 'diagramas\Arquivos PlantUML\14_der_logico.puml') -Raw
foreach($table in $ddl.Keys){$match=[regex]::Match($der,'(?ms)^entity '+$table+' \{(.*?)^\}');Require $match.Success ('Tabela ausente no DER: '+$table);foreach($col in $ddl[$table].Keys){Require ($match.Groups[1].Value -match ('(?m)^\s*'+$col+'\s*:')) ('Campo ausente no DER: '+$table+'.'+$col)}}
$matrix=Import-Csv -LiteralPath (Join-Path $root 'documentacao\matriz_rastreabilidade.csv') -Delimiter ';'
Require (@($matrix|Where-Object Requisito -match '^RF-').Count -eq 15) 'Matriz sem os 15 requisitos funcionais'
Require (@($matrix|Where-Object Requisito -match '^RNF-').Count -eq 7) 'Matriz sem os 7 requisitos nao funcionais'
Require (@($matrix|Where-Object Requisito -match '^RN-').Count -eq 10) 'Matriz sem as 10 regras de negocio'
Require (@($matrix.Requisito|Select-Object -Unique).Count -eq 32) 'IDs duplicados ou matriz incompleta'
foreach($r in $matrix){foreach($key in @('Caso de uso','Classe','Persistência','Interação/Diagrama','Qualidade','Teste conceitual')){Require (-not [string]::IsNullOrWhiteSpace($r.$key)) ('Rastreabilidade incompleta: '+$r.Requisito+' '+$key)};foreach($t in ($r.'Persistência' -split ',\s*')){if($t -ne 'Não aplicável diretamente'){Require $ddl.ContainsKey($t) ('Tabela inexistente na matriz: '+$t)}}}
$classes=Get-Content -LiteralPath (Join-Path $root 'diagramas\Arquivos PlantUML\03_classes.puml') -Raw
$lembrete=[regex]::Match($classes,'(?ms)enum StatusLembrete \{(.*?)\}').Groups[1].Value
foreach($status in @('PENDENTE','PROCESSANDO','ENVIADO','FALHOU','CANCELADO')){Require ($lembrete -match ('\b'+$status+'\b')) ('Estado ausente: '+$status);Require ($ddl.lembrete.status -match $status) 'ENUM divergente no banco';Require ($der -match ('ENUM\(PENDENTE,PROCESSANDO,ENVIADO,FALHOU,CANCELADO\)')) 'ENUM divergente no DER'}
$packages=Get-Content -LiteralPath (Join-Path $root 'diagramas\Arquivos PlantUML\11_pacotes.puml') -Raw
foreach($source in $sources){$text=Get-Content -LiteralPath $source.FullName -Raw;foreach($m in [regex]::Matches($text,'(?m)^participant (Repositorio\w+)')){Require ($packages -match ('interface '+$m.Groups[1].Value+'\b')) ('Contrato nao declarado em pacotes: '+$m.Groups[1].Value)}}
Require ($classes -match '\+autenticar\(senha:\s*String\)\s*:\s*Boolean') 'Tipo de senha ausente em autenticar'
Require ($classes -match '\+autoriza\(codigo:\s*String\)\s*:\s*Boolean') 'Tipo de codigo ausente em autoriza'
Require ($classes -match '\+atualizarPerfilProprio\(nome:\s*String,\s*areas:\s*Set<AreaAtuacao>\)\s*:\s*void') 'Tipos ausentes em atualizarPerfilProprio'
Require ($classes -match '\+contem\(intervalo:\s*Intervalo\)\s*:\s*Boolean') 'Tipo Intervalo ausente em contem'
Require ($classes -match 'class Intervalo <<value object>>') 'Objeto de valor Intervalo nao declarado'
Require ($classes -match '-inicio:\s*DateTime[\s\S]*?-fim:\s*DateTime') 'Atributos temporais do objeto Intervalo ausentes'
Require ($classes -match '\+expirar\(agora:\s*DateTime\)\s*:\s*void') 'Tipo de agora ausente em expirar'
Require ($classes -match '\+ativar\(\)\s*:\s*void') 'RF-002: Usuario.ativar ausente'
Require ($classes -match '\+atribuirPerfil\(perfil:\s*Perfil\)') 'RF-003: Usuario.atribuirPerfil ausente'
Require ($classes -match '\+revogarPerfil\(perfil:\s*Perfil\)') 'RF-003: Usuario.revogarPerfil ausente'
Require ($classes -match '\+concederPermissao\(permissao:\s*Permissao\)') 'RF-003: Perfil.concederPermissao ausente'
Require ($classes -match '\+obterIntervalo\(\)\s*:\s*Intervalo') 'Agendamento sem contrato Intervalo'
$components=Get-Content -LiteralPath (Join-Path $root 'diagramas\Arquivos PlantUML\12_componentes.puml') -Raw
foreach($name in @('ServicoAutenticacao','ServicoAutorizacao','IAutenticacao','IAutorizacao','GatewayNotificacao','Adaptadores SQL','Adaptador de e-mail')){Require ($components.Contains($name)) ('Contrato ou componente ausente: '+$name)}
Require ($components -match 'SQL --> DB') 'Adaptador SQL sem acesso explicito ao banco'
Require ($components -match 'EMAIL --> MAIL') 'Adaptador de e-mail sem provedor'
foreach($n in @('ServicoGestaoAcesso','ServicoCadastro','ServicoAgenda','ServicoAtendimento','ServicoNotificacoes')){Require ($components.Contains($n)) ('Servico individual ausente: '+$n)}
$deploy=Get-Content -LiteralPath (Join-Path $root 'diagramas\Arquivos PlantUML\13_implantacao.puml') -Raw
Require ($deploy -match 'executionEnvironment') 'Faltam ambientes de execucao na implantacao'
Require ($packages -match 'class Usuario' -and $packages -match 'class AdaptadorSQL') 'Pacotes de dominio ou infraestrutura sem elementos'
$states=Get-Content -LiteralPath (Join-Path $root 'diagramas\Arquivos PlantUML\10_estados.puml') -Raw
Require ($states -match 'PENDENTE --> EXPIRADO.*agora >= inicio') 'Guarda de expiracao ausente'
Require ($states -notmatch 'CONFIRMADO --> EXPIRADO') 'Expiracao incorreta de confirmado'
Write-Output 'OK: 15 tabelas, 57 campos, 16 FKs, 2 CHECKs, 15 RF, 7 RNF, 10 RN e 14 fontes UML'
Write-Output 'OK: campos e tipos do dicionario, presenca no DER, contratos tipados, Intervalo, componentes, rastreabilidade e estados verificados'
Write-Output 'Limite: verificacao estatica, sem execucao de banco ou aplicacao'
