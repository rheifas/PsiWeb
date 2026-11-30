@echo off
setlocal EnableDelayedExpansion

if not "%~1"=="" (
  set "JAR=%~1"
) else if exist "%~dp0plantuml.jar" (
  set "JAR=%~dp0plantuml.jar"
) else (
  for %%J in ("%~dp0plantuml*.jar") do (
    set "JAR=%%~fJ"
    goto :achou_jar
  )
)

:achou_jar
if not defined JAR (
  echo ERRO: JAR do PlantUML nao encontrado em "%~dp0" e nenhum caminho foi informado.
  echo Coloque o arquivo .jar na pasta validacao ou execute: validar_plantuml.bat "caminho\plantuml.jar"
  exit /b 2
)

if not exist "%JAR%" (
  echo ERRO: arquivo PlantUML JAR nao encontrado: "%JAR%"
  exit /b 2
)

where java >nul 2>&1
if errorlevel 1 (
  echo ERRO: Java nao encontrado no PATH.
  exit /b 2
)

set "PROJETO=%~dp0.."
set "ORIGEM=%PROJETO%\diagramas\Arquivos PlantUML"
set "DESTINO=%PROJETO%\diagramas\Exportacoes"

if not exist "%ORIGEM%" (
  echo ERRO: pasta de origem nao encontrada: "%ORIGEM%"
  exit /b 2
)

if not exist "%DESTINO%" mkdir "%DESTINO%"

set /a TOTAL=0
set /a FALHAS=0

for %%F in ("%ORIGEM%\*.puml") do (
  set /a TOTAL+=1
  echo.
  echo [!TOTAL!] Verificando %%~nxF
  java -jar "%JAR%" -charset UTF-8 -checkonly "%%~fF"
  if errorlevel 1 (
    echo ERRO de verificacao em %%~nxF
    set /a FALHAS+=1
  ) else (
    java -jar "%JAR%" -charset UTF-8 -tpng -o "%DESTINO%" "%%~fF"
    if errorlevel 1 (
      echo ERRO ao gerar PNG de %%~nxF
      set /a FALHAS+=1
    ) else (
      if not exist "%DESTINO%\%%~nF.png" (
        echo ERRO: PNG ausente para %%~nxF
        set /a FALHAS+=1
      ) else (
        echo OK: %%~nxF
      )
    )
  )
)

echo.
echo Total de fontes: !TOTAL!
echo Falhas detectadas: !FALHAS!
if not "!TOTAL!"=="14" exit /b 1
if !FALHAS! GTR 0 exit /b 1
exit /b 0
