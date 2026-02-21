Import-Module (Join-Path $PSScriptRoot "..\..\..\tooling\powershell\common.psm1") -Force
Write-Section "WIN-003 Setup"

$null = Get-Command auditpol.exe -ErrorAction Stop
$null = Get-Command netsh.exe   -ErrorAction Stop

Write-Host "Setup OK."
