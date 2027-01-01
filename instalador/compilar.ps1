# Gera dist/InstalarMinimapa.exe com o compilador que ja vem no Windows
$csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
Push-Location $PSScriptRoot
& $csc /nologo /target:winexe /optimize+ /out:..\dist\InstalarMinimapa.exe /win32icon:icone.ico /win32manifest:app.manifest `
    /r:System.IO.Compression.dll /r:System.IO.Compression.FileSystem.dll Instalador.cs
$codigo = $LASTEXITCODE
Pop-Location
exit $codigo
