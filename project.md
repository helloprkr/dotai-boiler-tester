# DotAI Boiler — Project Master Guide

> **Purpose**: Hand this file to any AI assistant or teammate as the authoritative map of the repo. Follow the sections in order whenever you kick off new work so every required document, tool, and option is considered.

## 1. How to Use This Guide
1. Load this file first in every new AI session.
2. Follow the "Kickoff Checklist" to initialise docs and context.
3. Dive into the relevant sections (planning, execution mode, automation) based on scope.
4. Keep the live artefacts updated (status file, planning templates, tech stack) as you work.

## 2. Project Snapshot
- **Codebase**: Cursor-first DotAI Boiler template with AI knowledge system under `.ai/`.
- **Primary Goal**: Maintain lightweight daily flow with optional escalation into Taskmaster/Flashbacker for complex features.
- **Key Principles**: Single source of truth, explicit context capture, automation without excess ceremony.

## 3. Kickoff Checklist (Run Every New Initiative)
1. Read `.ai/codex/task-modes.md` to decide between lightweight status updates and the Taskmaster pipeline.
2. Create or update the daily status file with `./scripts/timestamp.sh start` (writes `.ai/status/YYYY-MM-DD.md`).
3. Generate a fresh project map with `./scripts/tree.sh` so `.ai/status/project-structure.md` matches the repo.
4. For major features, clone the planning templates:
   - `.ai/blueprints/app-design-document.md`
   - `.ai/blueprints/tech-stack.md`
   - `.ai/blueprints/prd-template.md`
5. Review the existing Codex (`.ai/codex/codex.md`, `.ai/codex/learn.md`, `.ai/codex/errors/`) and relevant Blueprints/Rules before coding.

## 4. Knowledge Base Directory Map
- `.ai/codex/` — Institutional memory, SOPs, and operations docs
  - `codex.md` (load silently), `learn.md` template, `errors/` catalogue
  - `task-modes.md`, `flashbacker-boost.md`, `maintenance-cadence.md`, `utilization-sop.md`
- `.ai/blueprints/` — Architecture and planning templates (Supabase, MCP, App Design, Tech Stack, PRD)
- `.ai/rules/` — Behaviour constraints and tool-agnostic guardrails (`taskmaster-bridge.md`, `mcp/`, `nextjs/`, `typescript/`)
- `.ai/snippets/` — Implementation patterns (`react/`, `nextjs/`, `typescript/`, `create-snippet.md`)
- `.ai/plugins/` — Integration guidance (Replicate, v0, and future tooling notes)
- `.ai/session/` — Session start/end templates plus optional `WORKING_PLAN.md` for Flashbacker
- `.ai/status/` — Daily logs, timestamp template, generated `project-structure.md`
- `scripts/` — Automations (`timestamp.sh`, `tree.sh`) documented in `scripts/README.md`

## 5. Task Execution Modes
See `.ai/codex/task-modes.md` for full detail.
- **Mode 1: Lightweight Status Updates** — default. Track progress in the daily status file, keep TODOs inline.
- **Mode 2: Taskmaster Pipeline (Optional)** — use when scope spans sessions/teams or needs strict traceability. Requires Taskmaster CLI and tagged tasks (`old-dotai.md` contains setup reference).
- Always link the active Taskmaster tag in the daily status doc. Sync outcomes back to the PRD/App Design/Tech Stack when tasks close.

## 6. Planning Artefacts
- **App Design** (`.ai/blueprints/app-design-document.md`): Narrate problem, flows, architecture, and data contracts before large builds.
- **Tech Stack Inventory** (`.ai/blueprints/tech-stack.md`): Track authoritative runtimes, frameworks, libraries, and operational tooling.
- **Feature PRD** (`.ai/blueprints/prd-template.md`): Capture scope, user stories, acceptance criteria, risks, and rollout plan. Feed to Taskmaster `/parse-prd` if using the pipeline.
- Store filled-in copies under `.ai/status/` (e.g. `prd-auth-v2.md`) and link them from the daily status log.

## 7. Session Management & Memory
- **Daily Flow**: `./scripts/timestamp.sh start|update|end` to manage `.ai/status` files (see `scripts/README.md`).
- **Session Templates**: `.ai/session/start-session.md` and `.ai/session/end-session.md` for manual journaling.
- **Project Structure**: Refresh `.ai/status/project-structure.md` via `./scripts/tree.sh` whenever directories change.
- **Optional Flashbacker**: Follow `.ai/codex/flashbacker-boost.md` to sync `.ai/session/WORKING_PLAN.md` across Claude sessions. Falls back gracefully if unused.

## 8. Automation & External Tools
- **Scripts**: Documented in `scripts/README.md`. All scripts expect execution from repo root.
- **Taskmaster** (optional): Provides tagged task management, `/parse-prd`, `/next`, `/expand`, etc. Configure per `.ai/rules/taskmaster-bridge.md` and the legacy notes in `old-dotai.md`.
- **Flashbacker** (optional): Keeps long-lived working plans fresh; install instructions in `.ai/codex/flashbacker-boost.md`.
- **Cursor MCP Rules**: See `.ai/rules/mcp/` and `.cursor/rules/` for IDE guidance. Mirror relevant rules into `.ai/rules/` for any non-Cursor agents.

## 9. Maintenance Cadence
- Run the quarterly review in `.ai/codex/maintenance-cadence.md` (docs alignment, tech stack validation, automation audit, task mode review).
- Record maintenance outcomes in a dated status file (e.g. `.ai/status/2025-01-05-maintenance.md`).
- Prune or archive stale PRDs, task tags, and Codex learnings during the review.

## 10. Additional References & Analyses
- `.ai/codex/Gemini-2.5-analysis.md` and `.ai/codex/cross-analysis-old-dotai-vs-dotai-boiler.md` capture prior evaluations of repository workflows.
- `old-dotai.md` summarises the Taskmaster/Claude-first stack for deeper automation.
- Keep this `project.md` updated whenever new tools or processes become mandatory so it remains the single source of truth.

---

**Responsibility**: Whoever initiates new work ensures this guide, the planning templates, and status artefacts are current. Update this file immediately when processes change.
