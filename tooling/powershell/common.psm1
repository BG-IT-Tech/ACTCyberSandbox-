Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Assert-FileExists {
  param([Parameter(Mandatory)][string]$Path)
  if (-not (Test-Path $Path)) {
    throw "Required file not found: $Path"
  }
}

function Write-Section {
  param([Parameter(Mandatory)][string]$Title)
  Write-Host ""
  Write-Host "=== $Title ==="
}

function Fail {
  param([Parameter(Mandatory)][string]$Message)
  Write-Error $Message
  exit 1
}

Export-ModuleMember -Function Assert-FileExists, Write-Section, Fail
