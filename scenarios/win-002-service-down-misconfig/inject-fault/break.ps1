Import-Module (Join-Path $PSScriptRoot "..\..\..\tooling\powershell\common.psm1") -Force
Write-Section "WIN-002 Inject Fault"

$svcName = "DemoSandboxSvc"
sc.exe config $svcName binPath= "C:\does-not-exist\nope.exe" | Out-Null
Write-Host "Injected fault: invalid binPath for $svcName"
