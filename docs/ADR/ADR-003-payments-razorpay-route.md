# ADR-003 — Payments = Razorpay Route split-settlement + escrow release state machine

- **Status:** Accepted
- **Date:** 2026-07-04
- **Deciders:** Founder + Architect
- **Related docs:** [../06-security-rules.md](../06-security-rules.md), [../07-api-contracts.md](../07-api-contracts.md), [../04-database-design.md](../04-database-design.md)
- **Refined by:** [ADR-007](ADR-007-monetization-and-compliance.md) — pins exact commission (6% all-in), GST/TCS, payout-KYC timing, and dispute workflow.

## Context
The spec promises fund-holding **escrow**, but true escrow requires an RBI payment-aggregator (PA/PG) licence / nodal account — Firebase cannot legally custody third-party funds. Contradiction **C3**. MVP-1 also loosely says "manual release." Cash payments (C4) further complicate commission capture.

## Decision
Use **Razorpay Route**: organizers onboard as linked accounts; platform commission is auto-split at settlement. A platform-controlled **`escrowState` machine** (`held → releasable → released | refunded | disputed`) simulates escrow semantics without holding funds. Release requires **event-completed timestamp + 24h cooling + no open dispute**. All payment writes are Cloud-Functions-only, webhook-signature-verified (HMAC-SHA256), and idempotent. Card/UPI data never stored (only `order_id`, `payment_id`, `status`, `transfer_id`). Cash: organizer marks received, commission invoiced monthly (reconciliation mechanism = pending P-04).

## Consequences
- Compliant without a PA licence; faster to launch.
- "Escrow" is a release state machine over Route settlements, not literal custody — set expectations accordingly in the Organizer Agreement.
- Organizer payout requires Razorpay KYC (pending Q-03).
