# ONESPORTS — Project Design Pack

The single source of truth for ONESPORTS. Source spec: [`../idea.md`](../idea.md) (v1.3). **Status: design complete — awaiting founder approval before implementation. No app code written yet.**

## Locked decisions (2026-07-04)
Brand = **ONESPORTS** · Backend = **Firebase, extractable service-domains** · Payments = **Razorpay Route + escrow state machine** · Scope = **Full V1 (22 modules)**. Full list: [15-decisions](15-decisions.md) · rationale: [ADR/](ADR/).

## The pack
| # | Doc | Purpose |
|---|---|---|
| 00 | [Product Vision](00-product-vision.md) | Why, wedge, users, engines, guardrails |
| 01 | [Requirements](01-requirements.md) | 22 modules, NFRs, contradictions, open items |
| 02 | [User Flows](02-user-flows.md) | Navigation, screen map, journeys, UX states |
| 03 | [System Architecture](03-system-architecture.md) | Topology, client layering, service-domains, flows |
| 04 | [Database Design](04-database-design.md) | Stores, entities, modeling rules, lifecycle |
| 05 | [Firestore Schema](05-firestore-schema.md) | Concrete collections, indexes, sharding, denormalization |
| 06 | [Security Rules](06-security-rules.md) | Rules, App Check, OWASP, payments, DPDP, abuse |
| 07 | [API Contracts](07-api-contracts.md) | Cloud Functions callables/webhooks/triggers per domain |
| 08 | [Folder Structure](08-folder-structure.md) | Monorepo, Flutter feature-first, backend domains |
| 09 | [State Management](09-state-management.md) | Riverpod, layering, code conventions, DoD |
| 10 | [UI Design System](10-ui-design-system.md) | Dark-glass tokens + premium-feel checklist |
| 11 | [Roadmap](11-roadmap.md) | Waves, module mapping, metrics |
| 12 | [Development Phases](12-development-phases.md) | Execution detail + exit gates |
| 13 | [Testing Strategy](13-testing-strategy.md) | Pyramid, scenarios, device matrix, gates |
| 14 | [Deployment](14-deployment.md) | Envs, CI/CD, release, DR, ops |
| 15 | [Decision Log](15-decisions.md) | Accepted/provisional/pending + change process |
| — | [ADR/](ADR/) | One immutable record per material decision |
| — | [MEMORY.md](MEMORY.md) | Source-of-truth index mirrored to codebase-memory |

Read order for a new contributor: 00 → 01 → 03 → 08 → 09 → 10, then the rest as needed.

---

## Living-document protocol

Every file here is a **living document**. Docs, ADRs, and codebase-memory must never diverge. When any architectural or product decision changes:

1. **Update the document(s)** in `docs/` that the decision touches (bump "Last updated").
2. **Record the ADR** — add a new `ADR/ADR-NNN-slug.md`. ADRs are immutable once Accepted: to change one, write a new ADR that **supersedes** it and cross-link both (`Status: Superseded by ADR-NNN`).
3. **Store in codebase-memory** — update the ADR store (`manage_adr`) and the relevant memory file so future sessions load the current truth as context.
4. **Link related decisions** — cross-reference affected docs/ADRs so the graph stays navigable.
5. **Log it** — add a dated row in [15-decisions](15-decisions.md).
6. **Never let documentation and memory diverge** — a change is not "done" until docs + ADR + memory all agree. PRs that change architecture must include the doc/ADR/memory updates.

Ownership: each doc header names an owner. The Architect is accountable for keeping the pack internally consistent.
