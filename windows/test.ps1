# Checks that Windows reports the keep-awake request while the app is open,
# and that closing the window releases it. Needs an administrator shell.
$ErrorActionPreference = "Stop"
$exe = Join-Path $PSScriptRoot "..\dist\CompuCoffee-Windows.exe"
$p = Start-Process $exe -PassThru
Start-Sleep 5
$on = powercfg /requests | Out-String
Write-Host $on
$count = ([regex]::Matches($on, "CompuCoffee-Windows\.exe")).Count
if ($count -lt 2) { throw "expected display and system requests, found $count" }

Add-Type -AssemblyName System.Windows.Forms, System.Drawing
$b = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$bmp = New-Object System.Drawing.Bitmap $b.Width, $b.Height
[System.Drawing.Graphics]::FromImage($bmp).CopyFromScreen(0, 0, 0, 0, $bmp.Size)
$bmp.Save((Join-Path $PSScriptRoot "..\windows-screenshot.png"))

if (-not $p.CloseMainWindow()) { throw "window did not accept close" }
if (-not $p.WaitForExit(10000)) { throw "app did not exit" }
$off = powercfg /requests | Out-String
if ($off -match "CompuCoffee") { throw "request still held after exit" }
Write-Host "PASS"
