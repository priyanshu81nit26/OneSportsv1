# Architecture Decision Records

One immutable record per material decision. ADRs are the *why* behind the Project Design Pack. Human-readable index: [../15-decisions.md](../15-decisions.md). Mirrored to codebase-memory (`manage_adr`).

| ADR | Title | Status |
|---|---|---|
| [000](ADR-000-template.md) | Template | — |
| [001](ADR-001-brand-onesports.md) | Brand = ONESPORTS | Accepted |
| [002](ADR-002-backend-service-domains.md) | Firebase → extractable service-domains | Accepted |
| [003](ADR-003-payments-razorpay-route.md) | Razorpay Route + escrow state machine | Accepted |
| [004](ADR-004-scope-full-v1.md) | Full V1 (22 modules) | Accepted |
| [005](ADR-005-scoring-append-aggregate.md) | Scoring append + aggregate (not LWW) | Accepted |
| [006](ADR-006-residency-and-scale.md) | Residency asia-south1 + scale + search | Accepted |
| [007](ADR-007-monetization-and-compliance.md) | Commission 6%, GST/TCS, payout KYC, disputes | Accepted |
| [008](ADR-008-v1-design-scope.md) | Dark-only V1, licensed illustrations, co-branded certs | Accepted |

## Rules
- One decision per file; filename `ADR-NNN-short-slug.md`.
- Immutable once Accepted — supersede with a new ADR, link both ways.
- Every ADR follows [ADR-000-template.md](ADR-000-template.md) and completes its sync checklist ([living-document protocol](../README.md#living-document-protocol)).
