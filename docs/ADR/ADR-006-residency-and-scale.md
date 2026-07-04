# ADR-006 — Data residency `asia-south1` + scale patterns + search evolution

- **Status:** Accepted
- **Date:** 2026-07-04
- **Deciders:** Architect
- **Related docs:** [../03-system-architecture.md](../03-system-architecture.md), [../05-firestore-schema.md](../05-firestore-schema.md), [../14-deployment.md](../14-deployment.md)

## Context
The spec costs the stack "for 10–15K users / ₹5–8K/mo" but targets 100K+ by month 12 (contradiction **C7**); Firestore/Algolia/SMS costs and hot-spot risks differ by an order of magnitude at that scale. DPDP 2023 also implies India data residency.

## Decision
- **Residency:** Firestore, Functions, Storage in **`asia-south1` (Mumbai)**.
- **Scale patterns:** sharded counters on all hot docs; cursor pagination everywhere; media compressed to WebP (3 sizes) + H.264 ≤720p; `minInstances:1` on payments/scoring; `maxInstances` caps + budget alerts (₹5K/10K/25K); kill-switch flags.
- **Search evolution:** Algolia (free tier) for MVP; migrate to **Typesense on Cloud Run** past ~50K records, isolated behind the `search-indexer` domain (no client change).
- **AI-readiness:** `/activity` domain-event log + rich metadata + stateless contract-first functions.
- Costs are **re-modeled per roadmap phase**, not assumed flat.

## Consequences
- DPDP-aligned; predictable spend with guardrails; clean search-backend swap.
- Requires per-phase cost review and the counter/pagination discipline in code review.
