# App Design Document Template

**Purpose**: Keep a single narrative that connects product intent with the implementation plan before a major build begins.

## How to Use
1. Copy this template into `.ai/status/app-design-<date>.md` (or a feature specific file) when starting a new product area.
2. Fill it collaboratively with stakeholders; call out decisions in bold so they are easy to scan later.
3. Keep the document evergreen—update the same doc when decisions change instead of spinning up new copies.

---

## 1. Problem & Audience
- **Problem Statement**: What pains are we solving and why now?
- **Target Users**: Personas, environments, or contracts that set expectations.
- **Value Proposition**: The measurable win users will see after release.

## 2. Experience Narrative
- **Primary Flow**: Walk the reader from entry to success, step by step.
- **Edge Cases**: Identify unhappy paths, recoveries, and permissions.
- **UI/UX Considerations**: Critical states, accessibility promises, localisation, devices.

## 3. System Overview
- **Architecture Summary**: Modules, services, and boundaries that deliver the flow.
- **Key Integrations**: Third-party services, internal APIs, or background jobs.
- **Data Lifecycle**: Where data is created, transformed, cached, and removed.

## 4. Data Contracts
- **Domain Models**: Tables, documents, and schemas with important fields.
- **Interfaces / APIs**: Endpoint list including verbs, payloads, status codes.
- **Validation Rules**: Guards (zod, schema, auth) that must exist from day one.

## 5. Operational Constraints
- **Security & Privacy**: Authentication, authorization, data handling requirements.
- **Performance & Scale Goals**: SLAs, concurrency assumptions, rate limits.
- **Observability**: Logging, metrics, and alerting you expect before launch.

## 6. Roadmap & Dependencies
- **Milestones**: Break work into atomic increments that can ship independently.
- **External Dependencies**: Teams or vendors we rely on and their readiness.
- **Risks & Mitigations**: Known unknowns with the mitigation path.

## 7. Open Questions & Follow Ups
- Outstanding decisions, experiments, or research tasks.
- Add owners + target resolution dates for accountability.

## Appendix
- Figma links, research docs, reference repos, glossary, supporting data.
