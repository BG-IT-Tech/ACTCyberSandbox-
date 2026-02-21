Import-Module (Join-Path $PSScriptRoot "..\..\..\tooling\powershell\common.psm1") -Force
Write-Section "WIN-002 Setup"

$svcName = "DemoSandboxSvc"
$root    = Join-Path $PSScriptRoot ".."
$runScript = Join-Path $root "setup\service-worker.ps1"

Set-Content -Path $runScript -Encoding UTF8 -Value @'
$ErrorActionPreference = "Stop"
$log = Join-Path $env:TEMP "DemoSandboxSvc.log"
"Started at $(Get-Date -Format o)" | Out-File -FilePath $log -Append
while ($true) {
  "Heartbeat $(Get-Date -Format o)" | Out-File -FilePath $log -Append
  Start-Sleep -Seconds 2
}
'@

if (Get-Service -Name $svcName -ErrorAction SilentlyContinue) {
  sc.exe stop $svcName | Out-Null
  sc.exe delete $svcName | Out-Null
  Start-Sleep -Seconds 1
}

$psExe = "$env:WINDIR\System32\WindowsPowerShell\v1.0\powershell.exe"
$binPath = "`"$psExe`" -NoProfile -ExecutionPolicy Bypass -File `"$runScript`""
sc.exe create $svcName binPath= $binPath start= demand | Out-Null

Write-Host "Created service: $svcName"
