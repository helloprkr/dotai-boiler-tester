# Taskmaster Bridge Rules

Quick guardrails for using Taskmaster within the otherwise lightweight DotAI Boiler workflow.

## Planning
- One feature tag per discrete outcome (e.g. `auth-v2`, `billing-metrics`). Avoid reusing tags once shipped.
- Every tag starts with a PRD stored under `.ai/status/` plus linked design/tech updates.
- Capture assumptions or constraints via `/spec` so future agents can audit the reasoning.

## Execution
- Begin each session with `task-master use-tag <tag> && task-master list` to restore context.
- Use `/expand` before coding when a task feels ambiguous; never work from vague bullet points.
- When pairing Taskmaster with Cursor, mention the active task ID in commit messages or PR descriptions for traceability.

## Verification & Closure
- Run `/done <id>` only after code, tests, and docs land. Note follow-ups in the PRD if work continues.
- Sync key learnings back into `.ai/status/<date>.md` (successes, surprises, blockers).
- Trigger `/fb:working-plan` (if Flashbacker is enabled) at the end of the feature to snapshot the final state.

## Hygiene
- Weekly: prune abandoned tasks or resurrect them with refreshed context.
- Archive completed PRDs and tag summaries into `.ai/status/archive/` if they clutter the root.
- Keep Taskmaster CLI updated to the latest stable release to benefit from debt scanning and safety checks.
