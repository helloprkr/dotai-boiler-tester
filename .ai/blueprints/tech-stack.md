# Tech Stack Inventory Template

**Purpose**: Track the authoritative list of runtimes, frameworks, libraries, and services so agents always work against the same assumptions.

## How to Use
1. Refresh after every dependency change, infrastructure update, or architectural decision.
2. Note status as `adopted`, `experimental`, or `proposal` to clarify maturity.
3. Link back to the originating PRD or decision record when something major moves.

---

## Stack Snapshot
| Layer | Selection | Version | Status | Notes |
| --- | --- | --- | --- | --- |
| Runtime |  |  | adopted |  |
| Web Framework |  |  | adopted |  |
| Data |  |  | adopted |  |
| Operations |  |  | adopted |  |
| Tooling |  |  | adopted |  |

## Runtime & Framework
- **Primary Runtime**: Node, Python, Go, etc. include versioning and upgrade cadence.
- **Application Framework(s)**: Next.js, FastAPI, Nest, etc.
- **State Management**: Redux, Zustand, React Query, cache strategy.

## Core Libraries
- **Data & Validation**: ORM, query builders, schema validators.
- **Networking**: HTTP clients, websocket layers, message buses.
- **UI Toolkit**: Component libraries, design systems, styling conventions.

## Infrastructure & Services
- **Hosting**: Platform, regions, scaling strategy.
- **Storage**: Databases, buckets, queues, caching layers.
- **Third-Party APIs**: Auth providers, payments, analytics, comms.

## Tooling & Quality
- **Build Pipeline**: CI/CD services, commands, artifact storage.
- **Testing Strategy**: Unit, integration, e2e, visual tooling and coverage targets.
- **Observability**: Logging stacks, tracing, monitoring dashboards.

## Operational Notes
- Highlight upcoming changes, migration work, or areas that need validation.
- Capture TODOs and assign owners when cleanup is required.
