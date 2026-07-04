# MEMORY.md — Source-of-Truth Index

> Project-level memory index for the Project Design Pack. Mirrored into codebase-memory (ADR store + `~/.claude` memory files) so every session loads the current truth. Keep this in sync per the [living-document protocol](README.md#living-document-protocol). Last updated: 2026-07-04.

## What this project is
ONESPORTS — greenfield Flutter (Android+iOS) + Firebase competitive-events + community super-app for India. Owns the loop Create → Discover → Register → Pay → Participate → Score → Community. Full V1 = 22 modules. Only pre-existing content: [`../idea.md`](../idea.md) v1.3. **No app code yet — awaiting approval to implement.**

## Locked decisions (details in ADR/)
1. Brand = **ONESPORTS** — [ADR-001](ADR/ADR-001-brand-onesports.md)
2. Backend = **Firebase, extractable service-domains** — [ADR-002](ADR/ADR-002-backend-service-domains.md)
3. Payments = **Razorpay Route + escrow state machine** — [ADR-003](ADR/ADR-003-payments-razorpay-route.md)
4. Scope = **Full V1 (22 modules)** — [ADR-004](ADR/ADR-004-scope-full-v1.md)
5. Scoring = **append + aggregate** (not LWW) — [ADR-005](ADR/ADR-005-scoring-append-aggregate.md)
6. Residency **asia-south1** + scale + Algolia→Typesense — [ADR-006](ADR/ADR-006-residency-and-scale.md)
7. **Commission 6% all-in**, GST e-comm operator (18% GST + 1% TCS), KYC before first payout, 7-day dispute window, cash invoiced monthly — [ADR-007](ADR/ADR-007-monetization-and-compliance.md)
8. **Dark-only V1** (theme-able), licensed illustrations for MVP, co-branded certificates, automated-first moderation — [ADR-008](ADR/ADR-008-v1-design-scope.md)

## Standards (must load before coding)
- Layering + Riverpod + DoD → [09-state-management](09-state-management.md)
- Design tokens (dark glass) + premium checklist → [10-ui-design-system](10-ui-design-system.md)
- Security/DPDP/rules → [06-security-rules](06-security-rules.md)
- Firestore schema + writer-ownership → [05-firestore-schema](05-firestore-schema.md)
- API contracts (client never writes money/truth) → [07-api-contracts](07-api-contracts.md)
- Folder structure → [08-folder-structure](08-folder-structure.md)

## Open items
All eight Phase-0 blockers RESOLVED 2026-07-04 (→ ADR-007/008). Remaining are execution actions only: CA sign-off on GST/TCS figures, draft the 6 legal docs (incl. Organizer Agreement), pick the licensed illustration library. See [15-decisions](15-decisions.md) §3. Still-provisional (revisit later): search backend (P-01), web-viewer voting (P-02), no-show flagging (P-03).

## Index of the pack
See [README.md](README.md) for the full 00–15 + ADR map and read order.

## Codebase-memory mirror
The above is also stored via `manage_adr` (project `D-ONSSPORTSV1`) and in the session memory files (`project-onesports-overview`, `onesports-architecture`, `onesports-open-decisions`). If you change a decision, update **all three** (doc, ADR, memory).
