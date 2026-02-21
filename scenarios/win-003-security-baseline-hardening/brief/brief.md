# WIN-003: Security baseline hardening (GitHub Actions runner)

CI injects insecure baseline drift:
- Windows Firewall profiles disabled
- Audit policy for Logon + Account Logon set to "No Auditing"

Deliverable:
- Edit `solution/hardening.ps1` so CI passes.
