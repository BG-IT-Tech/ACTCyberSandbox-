Import-Module (Join-Path $PSScriptRoot "..\..\..\tooling\powershell\common.psm1") -Force

Write-Section "WIN-001 Validation"

$submissionPath = Join-Path $PSScriptRoot "..\submission\results.json"
$dataPath       = Join-Path $PSScriptRoot "..\data\security-sample.jsonl"

Assert-FileExists $submissionPath
Assert-FileExists $dataPath

$submission = Get-Content $submissionPath -Raw | ConvertFrom-Json
$events = Get-Content $dataPath | ForEach-Object { $_ | ConvertFrom-Json }

$failures = $events | Where-Object { $_.EventID -eq 4625 }

$expectedTopAcct = ($failures | Group-Object TargetUserName | Sort-Object Count -Descending | Select-Object -First 1).Name
$expectedTopIP   = ($failures | Group-Object IpAddress      | Sort-Object Count -Descending | Select-Object -First 1).Name
$expectedSuspicious = @(3, 10)

$lastFailureTime = ($failures | Where-Object { $_.TargetUserName -eq $expectedTopAcct } | Sort-Object TimeCreated | Select-Object -Last 1).TimeCreated
$successAfter = $events | Where-Object {
  $_.EventID -eq 4624 -and $_.TargetUserName -eq $expectedTopAcct -and ([datetime]$_.TimeCreated) -gt ([datetime]$lastFailureTime)
}
$expectedSuccessAfter = @($successAfter).Count -gt 0

if (-not $submission.topFailedAccount) { Fail "topFailedAccount is empty." }
if (-not $submission.topSourceIP)      { Fail "topSourceIP is empty." }

if ($submission.topFailedAccount -ne $expectedTopAcct) {
  Fail "topFailedAccount mismatch. Expected '$expectedTopAcct', got '$($submission.topFailedAccount)'."
}
if ($submission.topSourceIP -ne $expectedTopIP) {
  Fail "topSourceIP mismatch. Expected '$expectedTopIP', got '$($submission.topSourceIP)'."
}

$submittedTypes = @($submission.suspiciousLogonTypes | ForEach-Object { [int]$_ }) | Sort-Object -Unique
foreach ($t in $expectedSuspicious) {
  if ($submittedTypes -notcontains $t) {
    Fail "suspiciousLogonTypes must include $t. Submitted: $($submittedTypes -join ', ')"
  }
}

if ([bool]$submission.successfulLogonAfterFailures -ne $expectedSuccessAfter) {
  Fail "successfulLogonAfterFailures mismatch. Expected '$expectedSuccessAfter', got '$($submission.successfulLogonAfterFailures)'."
}

Write-Host "WIN-001 validation passed."
