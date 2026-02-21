Import-Module (Join-Path $PSScriptRoot "..\..\..\tooling\powershell\common.psm1") -Force
Write-Section "WIN-002 Fix (EDIT THIS FILE)"

$svcName   = "DemoSandboxSvc"
$root      = Join-Path $PSScriptRoot ".."
$runScript = Join-Path $root "setup\service-worker.ps1"

# TODO: Repair the service configuration so it can start.
# Hint:
# $psExe = "$env:WINDIR\System32\WindowsPowerShell\v1.0\powershell.exe"
# $binPath = "`"$psExe`" -NoProfile -ExecutionPolicy Bypass -File `"$runScript`""
# sc.exe config $svcName binPath= $binPath start= demand
# sc.exe start $svcName

Write-Host "Fix script executed (but you must implement it)."
