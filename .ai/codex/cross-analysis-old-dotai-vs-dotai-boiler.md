# Cross-Analysis: DotAI Boiler (.ai) vs Old DotAI (Claude + Taskmaster)

## Scope
- Compare current repo (DotAI Boiler with `.ai/`) against `old-dotai` (Claude Code + Taskmaster + Flashbacker).
- Highlight similarities, differences, and pick the better fit for this project with rationale.

## Executive Verdict
- For this Cursor-first repo, **DotAI Boiler** is the better fit: lighter, editor-native, minimal dependencies, fast to adopt, and easy to keep evergreen.
- Use a selective adoption from `old-dotai` for advanced planning (PRDs, tech stack, app design, project-structure script) when needed.

## Where They Are the Same
- **External memory layer**: File-based knowledge, session continuity, repeatable workflows.
- **Standardized docs**: Blueprints/rules/snippets patterns to enforce consistency.
- **Status discipline**: Daily session updates and timestamps to maintain context.
- **MCP awareness**: Both reference MCP concepts for tool-driven workflows.

## Where They Differ
- **Editor alignment**
  - DotAI Boiler: Cursor-first, simple `.ai/` with direct docs and status.
  - old-dotai: Claude Code-first with `.claude/`, `.taskmaster/`, and `.cursor/` rules.
- **Task system**
  - DotAI Boiler: Lightweight, no task engine; uses status + codex notes.
  - old-dotai: Full tagged task engine via Taskmaster (MCP + CLI), multi-tag contexts, PRD parsing, complexity analysis, expand/update workflows.
- **Automation surface**
  - DotAI Boiler: Minimal shell helpers; manual cadence, low overhead.
  - old-dotai: Extensive commands (slash + MCP), Flashbacker hooks, session auto-restore, tree generation, scripted ops.
- **Cognitive load**
  - DotAI Boiler: Low; easy onboarding; fewer moving parts.
  - old-dotai: High; powerful but heavier to maintain and teach.
- **Footprint & portability**
  - DotAI Boiler: Small, markdown-only, no required global installs.
  - old-dotai: Requires Taskmaster/Flashbacker setup, npm global/link, more directories.
- **Documentation scope**
  - DotAI Boiler: Codex + Blueprints + Status focused on continuity and standards.
  - old-dotai: Adds App Design, Tech Stack, PRD pipelines, project structure snapshots, rule ecosystems.

## Which Is Better and Why (for this repo)
- **DotAI Boiler wins** for this codebase because it:
  - Matches Cursor-native workflows and your existing `.ai` convention.
  - Minimizes setup and avoids external CLIs, ensuring reliability and speed.
  - Keeps focus on actionable status + codex without imposing task engines.
- **old-dotai is superior** if you require:
  - Multi-context, PRD-driven planning with parsed tasks and complexity analysis.
  - Claude Code-first operations, Flashbacker session hooks, and tagged workflows.

## Recommended Integration Path
- Keep DotAI Boiler as the base. Selectively import high-value `old-dotai` components:
  - **Planning docs**: `.taskmaster/docs/app-design-document.md`, `tech-stack.md`, PRD templates → replicate as `.ai/blueprints` or `.ai/codex` entries.
  - **Project tree snapshot**: Port `.claude/scripts/tree.sh` concept into a simple `scripts/tree.sh` that writes to `.ai/status/project-structure.md`.
  - **Rules**: Translate only the relevant `.cursor/rules/*` into `.ai/rules/*` guidelines (no MCP coupling required).
  - **PRD flow (optional)**: Use PRD templates for large features, but keep tasks lightweight (status-driven) unless Taskmaster is explicitly adopted.

## Migration Notes
- Do not bring Taskmaster/Flashbacker by default; they add dependencies and ceremony.
- Mirror only the documents and templates that increase clarity (App Design, Tech Stack, PRD scaffolds).
- Preserve DotAI Boiler’s simplicity; add automation only where it measurably reduces friction.

## Quick Mapping (Keep vs Selective)
- **Keep (DotAI Boiler core)**: `.ai/codex`, `.ai/blueprints`, `.ai/status`, `.ai/session`, `.ai/rules`, `.ai/snippets`.
- **Selective from old-dotai**: App design doc, tech stack doc, PRD templates, project-structure snapshot, a subset of Cursor rules as written guidance.

