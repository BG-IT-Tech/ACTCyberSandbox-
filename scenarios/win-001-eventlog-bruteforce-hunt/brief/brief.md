# WIN-001: Brute-force / suspicious logons hunt (dataset-based)

## Story
Helpdesk reports repeated login failures. Determine whether it looks like brute force, identify the top targeted account,
the top source IP, which logon types are involved, and whether a successful logon occurred after the failure burst.

## Data
`data/security-sample.jsonl` contains synthetic events that mimic Windows Security log fields:
- EventID 4625 (failed logon)
- EventID 4624 (successful logon)
- EventID 4672 (special privileges assigned)

## Deliverable
Fill in:
`submission/results.json`

Then open a PR. GitHub Actions will validate.
