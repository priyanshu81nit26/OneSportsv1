# ADR-002 — Backend = Firebase organized into extractable service-domains

- **Status:** Accepted
- **Date:** 2026-07-04
- **Deciders:** Founder + Architect
- **Related docs:** [../03-system-architecture.md](../03-system-architecture.md), [../07-api-contracts.md](../07-api-contracts.md), [../08-folder-structure.md](../08-folder-structure.md)

## Context
The spec prescribes a Firebase BaaS monolith (Cloud Functions) for speed/cost; the founder asked for a **microservice** structure. Contradiction **C2**. Pure microservices from day one contradicts the Firebase choice and slows time-to-market; a pure monolith is hard to extract later.

## Decision
Stay on Firebase/Cloud Functions (Node 20) for V1, but organize the backend into strict **service-domains** (identity, social, events, registration, payments, scoring, communities, notifications, search-indexer, media, moderation, boost, coaching, vendors, matchmaking, analytics, admin, scheduler). Each domain is the **sole writer** of its collections and communicates with others only via emitted Firestore/PubSub events + published contracts. Client binds to contracts, not implementations.

## Consequences
- Fast to market with Firebase; clean seams for later extraction of payments/scoring/search into Cloud Run + Postgres/Redis behind a gateway — an implementation swap, not an interface change.
- Requires discipline: no cross-domain foreign-collection writes; contracts live in `shared/`.
- Slightly more boilerplate than a naive monolith.

## Sync checklist
- [x] docs updated · [x] codebase-memory mirrored · [x] decision-log row · [x] links
