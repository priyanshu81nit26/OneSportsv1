# 15 — Decision Log

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Architect. Last updated: 2026-07-04. This is the human-readable index of decisions; each material decision has a full **ADR** in [ADR/](ADR/) and a mirror in codebase-memory.

## 1. Accepted decisions (→ ADR)
| ID | Decision | Status | ADR |
|---|---|---|---|
| D-001 | Brand = **ONESPORTS** (`com.onesports.app`, `onesports.app`) | Accepted 2026-07-04 | [ADR-001](ADR/ADR-001-brand-onesports.md) |
| D-002 | Backend = **Firebase organized into extractable service-domains** | Accepted 2026-07-04 | [ADR-002](ADR/ADR-002-backend-service-domains.md) |
| D-003 | Payments = **Razorpay Route split-settlement + escrowState machine** (no fund custody) | Accepted 2026-07-04 | [ADR-003](ADR/ADR-003-payments-razorpay-route.md) |
| D-004 | Scope = **Full V1 (22 modules)** across Phase 0 → MVP 1/2/3 | Accepted 2026-07-04 | [ADR-004](ADR/ADR-004-scope-full-v1.md) |
| D-005 | Scoring = **append + aggregate** (not last-write-wins) + sharded counters | Accepted 2026-07-04 | [ADR-005](ADR/ADR-005-scoring-append-aggregate.md) |
| D-006 | Residency `asia-south1`; sharding/pagination/media budgets; Algolia→Typesense | Accepted 2026-07-04 | [ADR-006](ADR/ADR-006-residency-and-scale.md) |
| D-007 | Commission **6% all-in** (gateway absorbed; free=0%); GST e-comm operator (18% GST on commission, 1% TCS); KYC before first payout; escrow release after event-end + 24h + **7-day dispute window**; cash commission invoiced monthly | Accepted 2026-07-04 | [ADR-007](ADR/ADR-007-monetization-and-compliance.md) |
| D-008 | **Dark-only V1** (theme-able tokens, light toggle hidden); **licensed illustrations** for MVP, bespoke later; **co-branded certificates** on platform templates | Accepted 2026-07-04 | [ADR-008](ADR/ADR-008-v1-design-scope.md) |

## 2. Provisional decisions (defaulted, revisit)
| ID | Decision | Default taken | Revisit at |
|---|---|---|---|
| P-01 | Search backend | Algolia for MVP, Typesense past ~50K records | MVP 3 |
| P-02 | Web viewer writes | Read-only except rate-limited authenticated audience vote (resolves C6) | MVP 3 |
| P-03 | No-show flagging | Private organizer signal + appeal path (not public shaming) | MVP 2 |
| P-04 | Cash commission | **Resolved** by [ADR-007](ADR/ADR-007-monetization-and-compliance.md): 6% invoiced via monthly statement; unpaid → publishing restricted | — |

## 3. Pending — RESOLVED 2026-07-04
All eight Phase-0 blockers are closed (→ [ADR-007](ADR/ADR-007-monetization-and-compliance.md), [ADR-008](ADR/ADR-008-v1-design-scope.md)):
| ID | Question | Resolution |
|---|---|---|
| Q-01 | Commission % + gateway-fee bearer | **6% all-in**, platform absorbs gateway fee; free/RSVP = 0% |
| Q-02 | GST/TCS + platform registration | Platform = **GST e-commerce operator**; 18% GST on commission, 1% TCS on payouts; CF invoices from MVP 1 |
| Q-03 | Organizer payout KYC | Razorpay linked-account KYC required **before first payout** |
| Q-04 | Dispute/chargeback workflow | Event-end + 24h + **7-day dispute window**; admin-mediated queue; chargebacks deducted from payout |
| Q-05 | Certificate branding | **Co-branded** ONESPORTS + organizer on platform templates |
| Q-06 | Moderation staffing | **Automated-first**, founder-cleared, dedicated hire ~30K users |
| Q-07 | Illustrations | **Licensed library** themed for MVP, bespoke set post-launch |
| Q-08 | Light theme | **Dark-only V1**, tokens theme-able, toggle hidden until post-launch |

### Remaining Phase-0 actions (execution, not open decisions)
- CA sign-off on exact GST/TCS mechanics (treatment decided; figures to be confirmed).
- Draft the six legal documents, incl. the Organizer Agreement codifying commission, KYC, disputes ([06 §10](06-security-rules.md)).
- Select the specific licensed illustration library + recolor to tokens.

## 4. How to change a decision
Follow the [living-document protocol](README.md#living-document-protocol): update the affected docs, add/supersede the ADR, mirror to codebase-memory, link related decisions, add a row here with a date. Never let docs and memory diverge.
