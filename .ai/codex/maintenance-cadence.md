# Maintenance Cadence

Quarterly hygiene keeps the documentation and automation useful. Schedule a 30-minute review at the start of each quarter (or after major releases).

## Quarterly Checklist
- **Docs Alignment**: Compare `.ai/blueprints/*` and active `.ai/status/prd-*.md` files. Archive or merge duplicates.
- **Tech Stack Validation**: Confirm versions in `.ai/blueprints/tech-stack.md` match `package.json`, lockfiles, and infrastructure manifests.
- **App Design Refresh**: Ensure the App Design doc reflects shipped architecture; note divergences as follow-up tasks.
- **Automation Audit**: Test `scripts/timestamp.sh` and `scripts/tree.sh`. File issues if they drift from expectations.
- **Task Mode Review**: Inspect `.ai/codex/task-modes.md` triggers—adjust based on the previous quarter's friction.

## Output
- Record outcomes and new actions in `.ai/status/<date>-maintenance.md`.
- Convert larger cleanups into PRDs or Taskmaster tags when warranted.

## Tips
- Rotate ownership so every engineer experiences the review at least once a year.
- Time-box the session; unresolved items become explicit TODOs rather than lingering debt.
