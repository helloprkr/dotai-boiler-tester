# Task Execution Modes

This repo supports two complementary ways to move work: a lightweight status-driven flow and an escalated Taskmaster flow for heavy features. Default to the simplest option that keeps you unblocked.

## Mode 1 — Lightweight Status Updates
- Capture progress in `.ai/status/YYYY-MM-DD.md` using the timestamp script.
- Break work into bite-sized TODOs inside the session doc.
- Ideal for refactors, bug fixes, research spikes, or any task that fits in a single session.

### Stay in Lightweight Mode When
- The change impacts a single contributor and one code area.
- Failure blast radius is low and mitigation is obvious.
- Requirements are already encoded in existing docs or issues.
- Work can finish without new cross-team dependencies.

## Mode 2 — Taskmaster Pipeline (Optional)
Use this mode when coordination, traceability, or scope control is critical.

### Preconditions
1. Prepare a PRD using `.ai/blueprints/prd-template.md` plus any relevant design/tech stack updates.
2. Ensure Taskmaster is installed (see `old-dotai.md` for setup notes) and initialise a feature tag.

### Recommended Flow
1. `/create-app-design` or update the app design doc if the feature adds new concepts.
2. `/parse-prd` to explode the PRD into tagged tasks.
3. `/next` or `/list` to drive execution, keeping `/expand` and `/spec` handy for clarification.
4. Reflect completion notes back into the originating PRD and the daily status file.

### Escalate to Taskmaster When
- A feature spans multiple sessions or contributors.
- Dependencies cross service boundaries or require coordination.
- You risk missing acceptance criteria without structured tracking.
- Stakeholders demand fine-grained visibility into progress.

## Bridging the Two Modes
- Always link the active Taskmaster tag inside the daily status doc so local context remains obvious.
- When a Taskmaster task closes, note the outcome (and file paths touched) in `.ai/status/<date>.md`.
- After a feature ships, archive the PRD under `.ai/status/` and update the App Design + Tech Stack docs.

## Quick Handoff Checklist
- [ ] PRD reviewed and stored in `.ai/status/`.
- [ ] Relevant design + tech stack sections refreshed.
- [ ] Taskmaster tag created and commands documented in the status file.
- [ ] Output artifacts synced back (docs, tests, metrics) before closing the feature.
