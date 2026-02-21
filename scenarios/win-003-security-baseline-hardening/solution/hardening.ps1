Import-Module (Join-Path $PSScriptRoot "..\..\..\tooling\powershell\common.psm1") -Force
Write-Section "WIN-003 Hardening (EDIT THIS FILE)"

# Goal baseline:
# - Firewall Enabled=True for Domain, Private, Public
# - auditpol subcategories "Logon" and "Account Logon" have Success=Enabled and Failure=Enabled

# TODO: implement remediation.
# Hint:
# Set-NetFirewallProfile -Profile Domain,Private,Public -Enabled True
# auditpol /set /subcategory:"Logon" /success:enable /failure:enable
# auditpol /set /subcategory:"Account Logon" /success:enable /failure:enable

Write-Host "Hardening script executed (but you must implement it)."
