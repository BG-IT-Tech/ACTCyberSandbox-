Import-Module (Join-Path $PSScriptRoot "..\..\..\tooling\powershell\common.psm1") -Force
Write-Section "WIN-002 Validation"

$svcName = "DemoSandboxSvc"
$logPath = Join-Path $env:TEMP "DemoSandboxSvc.log"

sc.exe start $svcName | Out-Null
Start-Sleep -Seconds 3

$svc = Get-Service -Name $svcName -ErrorAction SilentlyContinue
if (-not $svc) { Fail "Service $svcName not found." }

if ($svc.Status -ne "Running") {
  sc.exe query $svcName | Out-Host
  Fail "Service $svcName is not running. Status: $($svc.Status)"
}

if (-not (Test-Path $logPath)) {
  Fail "Expected heartbeat log not found at $logPath."
}

$lines = Get-Content $logPath -ErrorAction Stop
if ($lines.Count -lt 2) {
  Fail "Heartbeat log exists but appears too small."
}

Write-Host "WIN-002 validation passed."
