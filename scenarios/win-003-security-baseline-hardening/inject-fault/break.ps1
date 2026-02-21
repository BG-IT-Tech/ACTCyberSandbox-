Import-Module (Join-Path $PSScriptRoot "..\..\..\tooling\powershell\common.psm1") -Force
Write-Section "WIN-003 Inject Fault (Baseline Drift)"

Set-NetFirewallProfile -Profile Domain,Private,Public -Enabled False | Out-Null
Write-Host "Injected fault: Firewall disabled for Domain/Private/Public."

auditpol /set /subcategory:"Logon" /success:disable /failure:disable | Out-Null
auditpol /set /subcategory:"Account Logon" /success:disable /failure:disable | Out-Null
Write-Host "Injected fault: Audit policy disabled for Logon and Account Logon."
