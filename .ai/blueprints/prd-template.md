# Feature PRD Template

**Purpose**: Provide just enough structure for features that warrant Taskmaster planning or multi-session execution.

## How to Use
1. Duplicate this template into `.ai/status/prd-<feature>.md`.
2. Pair it with the Tech Stack and App Design docs to preserve shared context.
3. When ready, feed the PRD to `/parse-prd` (Taskmaster) or distribute action items manually.

---

## 0. Metadata
- **Feature Tag**: (e.g. `billing-v1`)
- **Author / DRI**:
- **Last Updated**: (UTC timestamp)
- **Links**: Designs, research, related PRs.

## 1. Objective & Success
- **Problem Statement**: Why this matters now.
- **Success Metrics**: Quantitative or qualitative signals.
- **Impact Radius**: Systems, personas, contracts touched.

## 2. Scope
### In Scope
- Bullet list of deliverables that must land.

### Out of Scope
- Explicitly list what is deferred to protect focus.

### Dependencies
- External teams, services, or decisions required first.

## 3. User Stories
For each story include acceptance criteria using Given/When/Then.

- **Story 1**  
  - Context:  
  - Acceptance:  
- **Story 2**  
  - Context:  
  - Acceptance:  

## 4. UX Notes
- Key flows, states, and validation messages.
- Links to design files or prototypes.
- Accessibility and internationalisation calls.

## 5. Technical Notes
- Data model updates (tables, fields, migrations).
- API surfaces (REST, RPC, events) with payload snapshots.
- Operational requirements: logging, monitoring, rollout strategy.

## 6. Risks & Mitigations
- Technical or organisational risks, each with mitigation.

## 7. Rollout & Follow Up
- Launch checklist, metrics to watch, fallback plan.
- Post-launch tasks or experiments (if any).

## Appendix
- Glossary, research excerpts, calculations, or anything else that keeps the feature self-contained.
