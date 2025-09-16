# Flashbacker Session Boost (Optional)

Flashbacker automates session restoration by replaying the working plan at the start of every Claude session. Keep it optional—use it when you need stronger continuity across long-running efforts.

## When to Opt In
- You frequently context-switch between large Taskmaster tags.
- Sessions are long enough that Claude's history truncates critical plans.
- Multiple agents share the same repo and need a consistent résumé of the workstream.

## Installation
1. Check out the `ucode-dotai` (old Taskmaster) repo locally or copy its `.claude/flashback/scripts` directory.
2. Run the installer from that repo:  
   ```bash
   bash .claude/flashback/scripts/install-flashbacker.sh && source ~/.zshrc
   ```
3. Verify `flashback` is available: `flashback --help`.

If you prefer a manual setup, install [Flashbacker](https://github.com/agentsea/flashbacker) globally and point it at this project's workspace.

## Wiring It Into This Repo
- Place the repo-specific memory file at `.ai/session/WORKING_PLAN.md`.
- Configure your Claude session start command to run:  
  ```bash
  flashback load "$(pwd)/.ai/session/WORKING_PLAN.md"
  ```
- At the end of each session, export the latest plan:  
  ```bash
  flashback save "$(pwd)/.ai/session/WORKING_PLAN.md"
  ```

## Operating Notes
- Update `.ai/session/WORKING_PLAN.md` whenever major decisions land so Flashbacker always rehydrates the latest truth.
- If Flashbacker is not installed, fall back to the manual session docs (`.ai/status/<date>.md` and `.ai/session/` summaries); nothing breaks.
- Do not commit machine-specific Flashbacker configs—keep them in your shell profile.
