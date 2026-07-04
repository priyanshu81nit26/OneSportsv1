# ADR-004 — Scope = Full V1 (all 22 modules)

- **Status:** Accepted
- **Date:** 2026-07-04
- **Deciders:** Founder
- **Related docs:** [../01-requirements.md](../01-requirements.md), [../11-roadmap.md](../11-roadmap.md), [../12-development-phases.md](../12-development-phases.md)

## Context
The spec's "MVP 1" already bundles ~14 feature clusters (contradiction **C9**), while its own Final Recommendations advise starting one city / one sport, organizer-first. The founder chose to design and build the **full V1 (22 modules)** as one program.

## Decision
Design and build all 22 modules across a **Phase 0 foundation → MVP 1 → MVP 2 → MVP 3** sequence, each with a hard exit gate. Even though the codebase supports full breadth, the **go-to-market pilots one city/one sport** (guardrail retained from [ADR/spec], see [../00-product-vision.md](../00-product-vision.md) §9).

## Consequences
- Maximum product surface; higher cost/time; validation happens per-wave via exit gates, not by cutting scope.
- Cross-cutting workstreams (security, cost, a11y/i18n, moderation, admin) run every wave.
- Provisional/pending items ([../15-decisions.md](../15-decisions.md)) must close on the schedule noted there.
