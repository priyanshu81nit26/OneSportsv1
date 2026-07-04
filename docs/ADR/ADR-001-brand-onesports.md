# ADR-001 — Brand name = ONESPORTS

- **Status:** Accepted
- **Date:** 2026-07-04
- **Deciders:** Founder
- **Related docs:** [../00-product-vision.md](../00-product-vision.md), [../01-requirements.md](../01-requirements.md)

## Context
`idea.md` used two brand names interchangeably — "Arena" (problem statement, concierge, championships, viral loops) and "ONESPORTS" (title, master prompt). This is contradiction **C1**; it blocks package IDs, deep-link domains, theming, and all copy.

## Decision
Official name = **ONESPORTS**. Android package `com.onesports.app`; iOS bundle `com.onesports.app`; domain `onesports.app`; deep links `onesports.app/@user`, `/live/{eventId}`, `/event/{id}`.

## Consequences
All "Arena" references in the spec are retired. Copy, assets, store listings, and legal docs use ONESPORTS. No further ambiguity.
