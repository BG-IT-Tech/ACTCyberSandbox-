# Starter queries for WIN-001
$path = Join-Path $PSScriptRoot "..\data\security-sample.jsonl"
$events = Get-Content $path | ForEach-Object { $_ | ConvertFrom-Json }

"Top failed accounts:"
$events | Where-Object { $_.EventID -eq 4625 } |
  Group-Object TargetUserName | Sort-Object Count -Descending | Select-Object -First 10 |
  Format-Table Count, Name

"Top source IPs for failures:"
$events | Where-Object { $_.EventID -eq 4625 } |
  Group-Object IpAddress | Sort-Object Count -Descending | Select-Object -First 10 |
  Format-Table Count, Name

"Logon types seen in failures:"
$events | Where-Object { $_.EventID -eq 4625 } |
  Select-Object -ExpandProperty LogonType | Sort-Object -Unique

"Successful logons for a given account (edit `$acct`):"
$acct = "j.smith"
$events | Where-Object { $_.EventID -eq 4624 -and $_.TargetUserName -eq $acct } |
  Select-Object TimeCreated, TargetUserName, IpAddress, WorkstationName, LogonType |
  Format-Table
