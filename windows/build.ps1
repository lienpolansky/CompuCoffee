# Builds dist\CompuCoffee-Windows.exe with the C# compiler that ships in Windows.
$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")
New-Item -ItemType Directory -Force dist | Out-Null
$csc = "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
& $csc /nologo /target:winexe /platform:anycpu /optimize+ `
    /out:dist\CompuCoffee-Windows.exe `
    /win32icon:assets\icon.ico `
    "/resource:assets\icon-256.png,icon.png" `
    /reference:System.Windows.Forms.dll /reference:System.Drawing.dll `
    windows\CompuCoffee.cs
if ($LASTEXITCODE -ne 0) { throw "csc failed" }
