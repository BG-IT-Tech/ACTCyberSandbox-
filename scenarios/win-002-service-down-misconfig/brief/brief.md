# WIN-002: Service down due to misconfiguration (runs on GitHub Actions)

CI creates a demo Windows Service, injects a fault (invalid binPath), and expects your fix script to restore it.

Deliverable:
- Edit `solution/fix.ps1` so CI passes.
