# ADR-005 — Scoring = append + aggregate (not last-write-wins)

- **Status:** Accepted
- **Date:** 2026-07-04
- **Deciders:** Architect
- **Related docs:** [../03-system-architecture.md](../03-system-architecture.md), [../04-database-design.md](../04-database-design.md), [../05-firestore-schema.md](../05-firestore-schema.md)

## Context
The spec's offline scoring says "last-write-wins by timestamp" for concurrent scorers (contradiction **C8**). But scoring is largely **additive** (cricket ball-by-ball, goals, points) — LWW would silently drop deliveries when two scorers or an offline reconciliation collide. A single Firestore doc also caps at ~1 write/sec, too slow for a hot match.

## Decision
Raw scoring actions are **append-only immutable events** at `/events/{eventId}/scores/{matchId}/events/{seq}` written through an **offline outbox**. A Cloud Function folds them (with **sharded counters** `/shards/{k}`) into a read-optimized aggregate `/scores/{matchId}` that viewers listen to. Additive data is never overwritten; only **mutable derived fields** (e.g. final result) resolve by **server timestamp** LWW.

## Consequences
- Correct under concurrency + offline sync; no lost deliveries.
- Slightly more complex read path (aggregate) and a reconciliation function.
- Enables the distributed-counter hot-spot mitigation the spec's scale section requires.
- Must be covered by concurrent-scorer + offline→sync tests before MVP 2 ships ([../13-testing-strategy.md](../13-testing-strategy.md)).
