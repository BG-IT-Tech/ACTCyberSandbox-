# Windows Cyber Sandbox (GitHub-only)

This repo is a GitHub-only sandbox for Windows IT + cyber fault scenarios:
- Run labs in **GitHub Codespaces** (authoring/submissions)
- Validate fixes via **GitHub Actions** on `windows-latest`

## Scenarios
### WIN-001: Eventlog brute-force hunt (dataset-based)
Synthetic Security event dataset (JSONL) that mimics Event IDs:
- 4625 (failed logon), 4624 (success), 4672 (special privileges)

Learners fill `submission/results.json`. CI validates.

### WIN-002: Service down due to misconfiguration (real runner)
CI creates a demo service, injects a fault, then expects `solution/fix.ps1` to remediate.

### WIN-003: Security baseline hardening (real runner)
CI disables firewall + disables auditing, then expects `solution/hardening.ps1` to restore baseline.

## Learner workflow
1. Create a branch
2. Complete scenario tasks
3. Commit and open a PR
4. GitHub Actions validates
