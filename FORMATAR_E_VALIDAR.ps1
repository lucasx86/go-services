# Execute este script no PowerShell, dentro da pasta do aplicativo.
# Formata os arquivos Dart sem modificar a lógica de negócio.
# Em seguida, verifica a análise estática e executa os testes.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
flutter pub get
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
dart format lib test
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
flutter analyze lib test
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
flutter test
exit $LASTEXITCODE
