@echo off
setlocal EnableDelayedExpansion
if "%~1"=="" (
  echo Uso: validar_plantuml.bat "C:\caminho\para\plantuml.jar"
  exit /b 2
)
set "JAR=%~1"
if not exist "%JAR%" (
  echo ERRO: arquivo PlantUML JAR nao encontrado: %JAR%
  exit /b 2
)
where java >nul 2>&1
if errorlevel 1 (
  echo ERRO: Java nao encontrado no PATH.
  exit /b 2
)
set "PROJETO=%~dp0.."
set "ORIGEM=%PROJETO%\diagramas\Arquivos PlantUML"
set "DESTINO=%~dp0plantuml_renderizados"
if not exist "%DESTINO%" mkdir "%DESTINO%"
set /a TOTAL=0
set /a FALHAS=0
for %%F in ("%ORIGEM%\*.puml") do (
  set /a TOTAL+=1
  echo.
  echo [!TOTAL!] Verificando %%~nxF
  java -jar "%JAR%" -checkonly "%%~fF"
  if errorlevel 1 (
    echo ERRO de verificacao em %%~nxF
    set /a FALHAS+=1
  ) else (
    java -jar "%JAR%" -tpng -o "%DESTINO%" "%%~fF"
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
if not "!TOTAL!"=="14" echo AVISO: esperadas 14 fontes PlantUML.
if !FALHAS! GTR 0 exit /b 1
exit /b 0
