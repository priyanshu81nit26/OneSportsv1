# 12 — Development Phases (execution detail)

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Architect. Last updated: 2026-07-04. High-level view in [11-roadmap](11-roadmap.md). Each phase has an **exit gate**; nothing ships without its security + test bar.

## Phase 0 — Foundation (Weeks 0–4) — no user features
Deliverables: monorepo (melos) · 3 Firebase projects (dev/staging/prod, `asia-south1`) · `design_system` + `ui_kit` (tokens + core glass components) · `core/` (router, DI, Result, offline outbox skeleton, analytics API, i18n en/hi) · CI/CD (GitHub Actions + Fastlane, flavors, signing) · Emulator Suite + seed · rules-test harness · deny-by-default `firestore.rules` + App Check.
**Exit gate:** "hello glass" build runs on Android 8 / iOS 14 via App Distribution; CI green; rules tests run. **Close open items** from [15-decisions](15-decisions.md) §Pending (commission %, tax, KYC, illustration source, Algolia/Typesense threshold).

## MVP 1 — "The Event Machine" (Months 1–3)
Build: Auth+Username+Friends/Follow+Profiles(basic stats) · Event Creation (3–4 templates+custom) · Discovery/Maps(radius) · Registration(solo/team) · Payments (Razorpay Route + cash) + escrowState machine · QR Check-in · RSVP/Free · Web Scorecard Viewer (read-only) · Unified Calendar · Push · deep links.
Notes: payments on Route from day one (not manual); web viewer live (viral hook).
**Exit gate / validating:** end-to-end create→register→pay works; 70% payment completion; rules tests cover payments/registrations; one-city/one-sport pilot demonstrates the loop. **Metric:** 50 events, 500 regs, 70% completion.
**Cost re-model:** validate against real Firestore reads/writes + SMS OTP spend; set budget alerts.

## MVP 2 — "Community & Live Hub" (Months 4–6)
Build: Communities (feed/chat/discussions/challenges) · Live Scorecard (Cricket+Football first) + offline scoring (append+aggregate+shards+outbox) · Leaderboards + Regional · Post-event Results/Certificates (**co-branded ONESPORTS + organizer, platform template set** — [ADR-008](ADR/ADR-008-v1-design-scope.md)) · Event Boost (server-side activation) · Recurring/Seasons · Player Stats · Stories · Child/Minor Profiles · Volunteer sign-up · Multi-day · Attendee/Performer types · Social Proof.
**Exit gate:** scoring correct under concurrent scorers + offline→sync test; certificates generate; DPDP parental-consent flow legal-reviewed; moderation live (content now exists). **Metric:** 20 communities, 3× DAU live, 10% boost.

## MVP 3 — "The Marketplace" (Months 7–9)
Build: Organizer Analytics + CRM · Coaching · Vendor · Corporate/College · Championships · Find Your Squad · Judge Panel + Audience Voting (viewer gains rate-limited authenticated vote — resolves C6) · Hindi full · advanced brackets · bulk CSV · venue listing · company-vs-company · Organizer Services.
Notes: Algolia→Typesense if record count warrants.
**Exit gate:** 1+ B2B onboarded; marketplace payout paths audited; moderation queue staffed. **Metric:** 15K users, ₹10L+ GMV, 3+ corporate.

## V2 — Agentic AI + RAG (Months 10–15) — design-only in V1
Prompt-to-event · RAG assistant · AI matching/commentary/insights · AI translation · drag-drop builder · voice-to-event. V1 obligation: `/activity` log + rich metadata + stateless contract-first functions so no migration is needed.

## Phase gating rule
A phase is complete only when its exit gate + all cross-cutting workstream bars ([11 §Cross-cutting](11-roadmap.md)) are met and the corresponding docs/ADRs/memory are updated per the [living-document protocol](README.md#living-document-protocol).
