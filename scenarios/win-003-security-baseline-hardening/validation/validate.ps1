Import-Module (Join-Path $PSScriptRoot "..\..\..\tooling\powershell\common.psm1") -Force
Write-Section "WIN-003 Validation"

$profiles = Get-NetFirewallProfile -Profile Domain,Private,Public
$disabled = $profiles | Where-Object { $_.Enabled -ne $true }
if ($disabled) {
  $disabled | Select-Object Name, Enabled | Format-Table | Out-Host
  Fail "Firewall is not enabled for all profiles."
}
Write-Host "Firewall baseline: PASS"

function Get-AuditPolSetting {
  param([Parameter(Mandatory)][string]$Subcategory)
  $out = (auditpol /get /subcategory:$Subcategory) 2>$null
  if (-not $out) { throw "auditpol output empty for subcategory: $Subcategory" }
  $line = $out | Where-Object { $_ -match "^\s*$([regex]::Escape($Subcategory))\s+" } | Select-Object -First 1
  if (-not $line) { $line = $out | Where-Object { $_ -match "\b$([regex]::Escape($Subcategory))\b" } | Select-Object -First 1 }
  if (-not $line) { throw "Could not locate auditpol line for subcategory: $Subcategory" }
  ($line -replace "^\s*", "") -split "\s{2,}" | Select-Object -Last 1
}

foreach ($t in @("Logon","Account Logon")) {
  $setting = Get-AuditPolSetting -Subcategory $t
  Write-Host "$t audit setting: $setting"
  if ($setting -ne "Success and Failure") {
    Fail "Audit policy for '$t' is not 'Success and Failure'. Got: '$setting'"
  }
}
Write-Host "Audit policy baseline: PASS"
Write-Host "WIN-003 validation passed."
