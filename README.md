# 🧿 DotAI Boiler

DotAI Boiler turns a bare repository into an Exocortex-ready project. It merges a reasoning-first meta profile, archetype-driven scaffolding, and automation hooks so humans or agents can spin up new workstreams with guardrails already in place.

## Why You Might Use It
- **You value structured creation.** `.dotai/meta_profile.json` codifies the reasoning contract and keeps assistants tethered to project invariants.
- **You need repeatable spin-ups.** Archetypes for web apps, APIs, and research agents generate PRDs, docs, and CLAUDE context in seconds.
- **You enforce safe collaboration.** Tag preflight scripts and CI checks make "never work on master" a hard rule instead of a suggestion.
- **You want compounding memory.** Flashback workflows and constitution files keep improvements versioned and verifiable.

## How It Works
- **Meta constitution (`.dotai/constitution/`)** formalizes rules (`rules.yml`) and stage definitions (`project_stages.yml`).
- **Archetypes (`.dotai/archetypes/*`)** contain template bundles and post-actions that call Task Master to parse PRDs and expand tasks.
- **DotAI CLI (`bin/dotai`)** renders archetypes, seeds Task Master tags, and validates repository health with `check`.
- **Automation & guards** include `scripts/tag-preflight.sh`, `scripts/parse-prd-tag.sh`, `tools/rules-lint.js`, and the formal invariant spec under `tools/taskmaster_invariants.tla`.
- **CI (`.github/workflows/dotai-ci.yml`)** ensures the meta profile stays valid and blocks work if the active tag drifts back to `master`.
- **Knowledge base (`.ai/*` & `project.md`)** remains the narrative companion: use it to understand history, blueprints, and daily rituals.

## Quickstart
1. **Orient yourself** – open `project.md`. It is the canonical playbook and links every workflow, rule, and automation.
2. **Bootstrap a feature** – run `./bin/dotai init --archetype=webapp --name=ledger --org=ude` (or choose `api` / `agent`). The CLI writes docs, installs CLAUDE context, and runs Task Master parsing & expansion for the new tag.
3. **Work inside a tag** – the preflight script (`scripts/tag-preflight.sh`) can be wired into Git via a pre-commit hook (symlink or copy `scripts/pre-commit.sh` into `.git/hooks/pre-commit`).
4. **Parse additional PRDs** – use `./scripts/parse-prd-tag.sh <tag> <prd-path>` to align docs, tasks, and research expansions.
5. **Verify the state** – run `./bin/dotai check` locally or rely on the `dotai-ci` workflow to confirm invariants before merging.

## Daily Loop
- Start sessions with Task Master `/task:next` inside your active feature tag.
- Reference `.dotai/constitution/rules.yml` and relevant `.ai/` blueprints before coding.
- Capture insights using Flashbacker (`.claude/flashback/...` if enabled) and propose weekly rule deltas per the constitution.
- End sessions by updating `/fb:working-plan` and running `scripts/tag-preflight.sh` to ensure the next handoff stays clean.

## Repository Map
- `.dotai/meta_profile.json` – reasoning-first profile adopted by agents.
- `.dotai/constitution/` – formal rule store and stage definitions.
- `.dotai/archetypes/` – manifests + templates for `webapp`, `api`, and `agent` projects.
- `bin/dotai` – CLI for initialization and health checks.
- `scripts/` – operational helpers (`tag-preflight.sh`, `parse-prd-tag.sh`, `pre-commit.sh`, `tree.sh`).
- `tools/` – companion utilities (`rules-lint.js`, `taskmaster_invariants.tla`).
- `.github/workflows/dotai-ci.yml` – CI enforcement for the metasystem.
- `.ai/` & `project.md` – knowledge base, history, and extended playbooks.

## Operations & Maintenance
- Keep `CLAUDE.md` updated only through the stage section (`## Project Status`).
- Regenerate filesystem snapshots with `./scripts/tree.sh` when structure changes.
- Schedule weekly meta-improvement PRs (`chore(rules): weekly self-improve`) using flashback data and rule lint results.

The result is a living project OS: run `bin/dotai` to instantiate work, let the guards and CI watch the rails, and rely on the knowledge base to keep humans and agents aligned.
