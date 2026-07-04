# ADR-008 — V1 design scope: dark-only theme, licensed illustrations, co-branded certificates

- **Status:** Accepted
- **Date:** 2026-07-04
- **Deciders:** Founder + Design
- **Related docs:** [../10-ui-design-system.md](../10-ui-design-system.md), [../13-testing-strategy.md](../13-testing-strategy.md), [../12-development-phases.md](../12-development-phases.md)

## Context
The spec's design identity is dark glassmorphism but also lists a Dark/Light toggle (only dark tokens defined), calls for a custom illustration set, and leaves certificate branding open (pending Q-05, Q-07, Q-08). Each has a cost/scope trade-off that affects Phase-0 and per-screen QA.

## Decision
- **Theme:** ship **dark-only in V1**. The token system stays fully theme-able (`ThemeExtension`), but the **light toggle is hidden until post-launch**. This halves per-screen design QA and keeps the signature look tight.
- **Illustrations:** use a **licensed library (e.g. Storyset/unDraw) recolored to the dark-glass tokens** for MVP; **commission a bespoke set** once brand identity settles. No Phase-0 schedule dependency.
- **Certificates:** **co-branded** — ONESPORTS + organizer logo on **platform-controlled templates** (organizer picks from a set). Consistent quality + brand spread.

## Consequences
- Faster QA and a coherent launch aesthetic; light-mode parity and bespoke illustrations become post-launch backlog items (tokens/assets structured so neither is a rewrite).
- Certificate templates are a platform design asset built in MVP 2 (where certificates land).
- Settings still shows theme as "Dark" without an active toggle until light ships.
