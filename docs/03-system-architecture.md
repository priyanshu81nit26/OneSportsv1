# 03 — System Architecture

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Architect. Last updated: 2026-07-04. Governing ADRs: [002](ADR/ADR-002-backend-service-domains.md), [005](ADR/ADR-005-scoring-append-aggregate.md), [006](ADR/ADR-006-residency-and-scale.md).

## 1. Principles
1. Fast to market via Firebase, but every backend concern is an **extractable service-domain** with a contract.
2. **Client is dumb about money & truth** — money/counts/scores/stats written only by Cloud Functions (admin SDK).
3. **Real-time by default, offline by design** (Firestore listeners + offline outbox).
4. **AI-consumable from day one** (rich metadata + `/activity` log) for V2 RAG.
5. **India-first non-functionals** (UPI-primary, `asia-south1`, low-end/3G, EN+HI, DPDP) are constraints.
6. **Deny by default** — rules, App Check, key restriction, rate limits are "done," not later.

## 2. Topology
```
CLIENTS: Flutter app (Android+iOS) · Web Viewer (React PWA) · Admin Console (React)
   │  Firebase SDK / HTTPS callable / REST
   ▼
FIREBASE PLATFORM (asia-south1): Auth · Firestore · Storage · FCM · Remote Config
   └── CLOUD FUNCTIONS (Node 20) — service-domains:
       identity · social · events · registration · payments · scoring · communities ·
       notifications · search-indexer · media · moderation · boost · coaching ·
       vendors · matchmaking · analytics · admin · scheduler(cron)
   ▼ external: Razorpay(Route/Payouts/Webhooks) · Algolia→Typesense · Google Maps · Cloud Vision · SendGrid
```

## 3. Client architecture (Flutter)
Feature-first modules, each layered **presentation → application → domain → data** (deps inward only; `domain` has no Flutter/Firebase imports). Riverpod v2 (code-gen) + Hooks; `go_router` typed routes + deep-link parser; `freezed` models; `Result/Either` errors; offline outbox for scoring/check-in. Shared `packages/` (design_system, ui_kit, models, core, firebase_client). Details: [08-folder-structure](08-folder-structure.md), [09-state-management](09-state-management.md).

## 4. Backend service-domains
Each domain = folder of Cloud Functions + a **public contract** (callable/HTTPS + Firestore triggers it owns + collections it is **sole writer** of). Domains interact via emitted Firestore/PubSub events — never by writing each other's collections. This is what makes them independently extractable.

| Domain | Sole-writer of | Notes |
|---|---|---|
| identity | `usernames/`, auth claims | username uniqueness via transaction |
| social | friendRequests, friends, follows | bilateral edges, activity fan-out |
| events | events core, brackets, timeline | draft→publish state machine, generators |
| registration | registrations, waitlist, checkins, volunteers | QR issuance, emits payment intent |
| payments | payments, payouts, escrowState | Razorpay Route, signature-verified, idempotent |
| scoring | scores aggregate+events, judgeScores, votes | append+aggregate, sharded counters |
| communities | communities, posts, discussions, challenges | membership-gated |
| notifications | notifications, fcmTokens | prefs enforced at send |
| search-indexer | Algolia/Typesense (external) | keeps search in sync |
| media | media, Storage derivatives | compress→WebP 3 sizes, transcode |
| moderation | reports, flags | NSFW scan, auto-hide |
| boost | boosts, impressions | server-side activation + counting |
| coaching | coaching, sessions | reuses payments |
| vendors | vendors, bookings | reuses payments |
| matchmaking | matchmaking | rule-based V1 |
| analytics | analytics, leaderboards | pre-computed regional |
| admin | admin actions, auditLog | backs admin console |
| scheduler | cron jobs | escrow sweep, digest, purge, boost expiry |

Contracts enumerated in [07-api-contracts](07-api-contracts.md). Extraction candidates (post-scale): payments, scoring, search-indexer → Cloud Run + Postgres/Redis behind a gateway; callers depend only on contracts, so it's an implementation swap.

## 5. Key flows
**Registration→Payment→Escrow release:** register (pending) → `payments.createOrder` (Route split, 6% all-in commission + GST/TCS) → user pays (UPI) → `razorpayWebhook` (verify HMAC, idempotent) → payment captured + registration confirmed + QR → notify → event end → `scheduler.escrowReleaseSweep` (end + 24h cooling **+ 7-day dispute window closed**, organizer KYC complete) → `releaseEscrow` settles organizer share, platform keeps 6% → notify. See [ADR-003](ADR/ADR-003-payments-razorpay-route.md) + [ADR-007](ADR/ADR-007-monetization-and-compliance.md).

**Live scoring (real-time + offline):** scorer appends event → local Firestore (offline ok) → `scores/{matchId}/events/{seq}` + `/shards/{k}` → `aggregateShards` (~5s) → read-optimized aggregate → viewers listen (<1–2s). Additive events appended (never overwritten); only mutable result fields use server-timestamp LWW. See [ADR-005](ADR/ADR-005-scoring-append-aggregate.md).

## 6. Cross-cutting infra
Three Firebase projects (dev/staging/prod, `asia-south1`, isolated keys/config). CI/CD GitHub Actions + Fastlane ([14-deployment](14-deployment.md)). Observability: Crashlytics + Performance + Cloud Logging alerts + GA4 with defined taxonomy ([09-state-management](09-state-management.md) §analytics). Remote Config flag registry with kill-switches. Daily Firestore export backup + restore runbook. Search = Algolia (MVP) → Typesense (isolated behind search-indexer).

## 7. Scale posture
Sharded counters on hot docs, cursor pagination everywhere, WebP 3-size + H.264 ≤720p media, `minInstances:1` on payments/scoring, `maxInstances` caps + budget alerts. Costs re-modeled per phase in [12-development-phases](12-development-phases.md) (spec's flat ₹5–8K/mo holds only to ~15K users). See [ADR-006](ADR/ADR-006-residency-and-scale.md).

## 8. V2 AI-readiness (design-only)
Structured + free-text metadata for RAG chunking; durable domain-event log (`/activity` or Pub/Sub); feature-vectors on matchmaking/scoring; stateless contract-first functions callable by a future agent layer.
