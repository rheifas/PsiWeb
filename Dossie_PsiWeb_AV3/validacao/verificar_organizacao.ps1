$ErrorActionPreference='Stop'
$project=Split-Path $PSScriptRoot
$repo=Split-Path $project
$sources=@(Get-ChildItem -LiteralPath (Join-Path $project 'diagramas\Arquivos PlantUML') -Filter *.puml)
$images=@(Get-ChildItem -LiteralPath (Join-Path $project 'diagramas\Exportacoes') -Filter *.png)
if($sources.Count -ne 14 -or $images.Count -ne 14){throw 'Esperadas 14 fontes e 14 imagens'}
foreach($source in $sources){if(-not (Test-Path -LiteralPath (Join-Path $project ('diagramas\Exportacoes\'+$source.BaseName+'.png')))){throw ('PNG ausente: '+$source.BaseName)}}
if(@(Get-ChildItem -LiteralPath $repo -Recurse -Filter *.png).Count -ne 14){throw 'Existem PNGs fora do conjunto vigente'}
foreach($pattern in @('PsiWeb_Dossie*','baixar plantuml.jar para executar validacao.txt')){if(Get-ChildItem -LiteralPath $project -Recurse -Filter $pattern){throw ('Arquivo superado: '+$pattern)}}
foreach($extension in @('docx','pdf')){if(@(Get-ChildItem -LiteralPath $project -Recurse -Filter ('DossiePsiWebAV3*.'+$extension)).Count -ne 1){throw ('Esperado um unico dossie '+$extension)}}
foreach($pattern in @('~$*','~WRL*','*.tmp')){if(Get-ChildItem -LiteralPath $repo -Recurse -Force -Filter $pattern){throw ('Arquivo temporario do Office no pacote: '+$pattern)}}
$checked=0
foreach($file in Get-ChildItem -LiteralPath $repo -Recurse -Filter *.md){
 $text=[IO.File]::ReadAllText($file.FullName)
 foreach($match in [regex]::Matches($text,'(?<!!)\[[^\]]+\]\(([^\)]+)\)')){
  $link=$match.Groups[1].Value
  if($link -match '^(https?://|#|mailto:)'){continue}
  $path=[Uri]::UnescapeDataString(($link -split '#')[0])
  if(-not (Test-Path -LiteralPath (Join-Path $file.DirectoryName $path))){throw ('Link local inexistente: '+$file.Name+' -> '+$link)}
  $checked++
 }
}
'OK: um dossie DOCX, um dossie PDF, 14 fontes, 14 PNGs, pares completos, sem copias antigas nem temporarios do Office'
('OK: '+$checked+' links Markdown locais resolvidos')
'Limite: links externos e semantica UML exigem conferencia especifica'
