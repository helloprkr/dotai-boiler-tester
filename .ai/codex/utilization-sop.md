# DotAI Utilization SOP (Always-On)

## Objective
Ensure the `.ai/` framework is used every session, maximizing accuracy, detail, and efficiency for project management and documentation.

## Golden Rules
- Always operate inside `.ai/` for memory, status, rules, and blueprints.
- Every session has a day file in `.ai/status/YYYY-MM-DD.md` with live timestamps.
- Every meaningful change updates the session status and references relevant `.ai` docs.
- End every day with an EOD file per `end-session.md`.

## Start of Session (≤1 min)
1. Create/confirm today’s status file per `session/start-session.md`.
2. Initialize timestamps with UTC time per `status/timestamp-template.md`.
3. Add “Session Focus” bullets (what you’ll do now, blockers, references).

### Helper
```bash
TODAY=$(date -u +%Y-%m-%d)
NOW=$(date -u +"%Y-%m-%d %H:%M:%S UTC")
FILE=.ai/status/$TODAY.md
[ -f "$FILE" ] || cat > "$FILE" <<TXT
# Session Update: $TODAY

## Timestamp
- **Creation Time**: $NOW
- **Last Updated**: $NOW
- **Session Duration**: In progress
- **Contributors**: @maximvs, AI assistant
- **Related Sessions**: N/A

## Context
- Session started. See referenced docs below.
TXT
```

## During Work (repeatable loop)
- Update “Last Updated” every 30–60 min or after any meaningful step.
- Log what changed under “Development Steps” (file paths, 1–2 bullets each).
- Reference applicable `.ai` assets:
  - Blueprints for implementation steps.
  - Rules for conventions.
  - Snippets for repeatable code patterns.
  - Codex for learnings/errors.

### Timestamp refresher
```bash
perl -0777 -pe "s/- \*\*Last Updated\*\*: .*/- **Last Updated**: $(date -u +'%Y-%m-%d %H:%M:%S UTC')/" -i .ai/status/$(date -u +%Y-%m-%d).md
```

## End of Day (EOD)
1. Create `.ai/status/YYYY-MM-DD-EOD.md` using `session/end-session.md` structure.
2. Summarize: Development Steps, Key Decisions, Next Steps (3–5 items), update final timestamp.
3. Commit docs with a clear message referencing `.ai` artifacts.

## Definition of Done (Docs)
- Today’s status exists and has accurate timestamps.
- At least one update in “Development Steps” with file references.
- If new knowledge emerged, a Codex entry was added or updated.
- If a new pattern emerged, a Rule or Snippet was created/updated.
- EOD file present on days with work.

## Codex Updates (When to write)
- New error pattern → add entry in `.ai/codex/errors/`.
- New learning or decision → append to `.ai/codex/codex.md` or a new note in `.ai/codex/`.
- Blueprint-worthy flows → add/update `.ai/blueprints/`.

## Commit Hygiene
- Group doc updates logically.
- Reference `.ai` artifacts in commit body (status, codex, blueprint links).
- Prefer messages like: `docs(ai): update status + codex (React render loop fix)`.

## Quality Gate (Before merge)
- Status file timestamps current.
- Clear steps and decisions are documented.
- New patterns codified (rules/snippets) when applicable.
- Links between status ↔ codex/blueprints are present.

## Optional Enhancements
- Add a `scripts/tree.sh` to snapshot structure into `.ai/status/project-structure.md` weekly.
- Create small shell aliases for timestamp updates.
- Periodically refactor `.ai/` to keep it lean and relevant.

