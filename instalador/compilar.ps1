# Gera os programas de dist/ com o compilador que ja vem no Windows
# compilar.ps1            os dois;   compilar.ps1 realms   so o AtualizarRealms.exe
param([string]$qual = 'todos')
$csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$comum = '/nologo', '/target:winexe', '/optimize+', '/win32icon:icone.ico', '/win32manifest:app.manifest',
    '/r:System.IO.Compression.dll', '/r:System.IO.Compression.FileSystem.dll'
Push-Location $PSScriptRoot
$codigo = 0
if ($qual -ne 'realms') {
    & $csc $comum /out:..\dist\InstalarMinimapa.exe Instalador.cs
    $codigo += $LASTEXITCODE
}
& $csc $comum /define:REALMS /main:ProgramaRealms /out:..\dist\AtualizarRealms.exe AtualizarRealms.cs Instalador.cs
$codigo += $LASTEXITCODE
Pop-Location
exit $codigo
