# 01 — Requirements

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Founder + Architect. Source: `../idea.md` v1.3. Last updated: 2026-07-04.

## 1. Scope decision
**Full V1 = all 22 modules** ([ADR-004](ADR/ADR-004-scope-full-v1.md)), delivered in waves (see [11-roadmap](11-roadmap.md), [12-development-phases](12-development-phases.md)).

## 2. Functional requirements — 22 modules

| # | Module | Core requirements (abridged) |
|---|---|---|
| 1 | Auth & Profiles & Social graph | Email/Google/Phone-OTP; unique `@username`; friend-requests (mutual) + follow (one-way); switchable roles (Participant/Organizer/Community Leader/Coach/Parent/Vendor); child/minor linked profiles; verification tiers; lifetime + sport-specific stats; regional leaderboards; shareable stat cards; QR profile; contact sync; privacy controls. |
| 2 | Event Creation Engine | Type selector (sports/fitness/cultural/academic/eSports/custom); dynamic smart forms; rules engine; auto timeline generator; bracket generator (single/double elim, round-robin, Swiss, league); pricing tiers; media/branding; draft→preview→publish; co-organizer roles; recurring events & seasons. |
| 3 | Discovery & Maps | Google Maps pins + clustering; radius 1–50km; geo-level filters; category filters; trending; ML "For You"; saved/recently-viewed; deep-link social sharing. |
| 4 | Registration & Payments | Solo/team + invites + roster; waitlist; Razorpay (UPI primary, cards, netbanking, wallets, EMI); Razorpay Route split ([ADR-003](ADR/ADR-003-payments-razorpay-route.md)); refund engine; GST invoices; group/split pay; coupons; payout dashboard; cash/manual payment. |
| 5 | Live Experience / Scoring | Real-time scorecard, per-sport templates (cricket/football/badminton/swimming/athletics/chess/eSports/custom); live leaderboard/standings; commentary; live media; push; post-event results, auto-certificates, MVP awards; offline-first scoring ([ADR-005](ADR/ADR-005-scoring-append-aggregate.md)). |
| 6 | Communities | Creation; levels; membership types; feed; discussions; chat; challenges; cross-discovery; roles (admin/mod/member/banned). |
| 7 | Organizer Services (concierge) | Memorial/tribute events; full-service organizing; consultation. |
| 8 | Boost & Promotions | Event boost tiers; community boost; analytics dashboard; A/B pages. |
| 9 | Coaching marketplace | Coach profiles; booking; sessions; event integration; commission. |
| 10 | Corporate & College | Internal leagues; inter-dept tournaments; white-label branding; B2B pricing. |
| 11 | Platform-owned Championships | ONESPORTS Cup; colony→national progression; sponsorship+entry funded. |
| 12 | Find Your Squad matchmaking | Rule-based nearby skill match; squad formation; filters. |
| 13 | Content & Media | Stories/reels; auto highlight reels; digital certificates & trophies. |
| 14 | Notifications | FCM push; in-app center; per-category prefs enforced at send. |
| 15 | Multi-language | EN + HI (v1); ARB i18n; RTL-ready; expandable. |
| 16 | Web Scorecard Viewer (PWA) | Public `onesports.app/live/{eventId}`; read-only + OG share; embed. |
| 17 | QR Check-in & Attendance | Per-registration QR; scanner; bulk; dashboard; offline; no-show. |
| 18 | RSVP & Free + Attendee types | RSVP capacity; participant/performer/audience/volunteer/judge/VIP; multi-ticket. |
| 19 | Audience Voting & Judge Panel | Rate-limited 1-vote audience voting; multi-judge scoring; weight config; reveal control. |
| 20 | Offline-first Scoring | Firestore persistence + outbox; sync indicator; low-bandwidth mode. |
| 21 | Unified Calendar | Aggregate all commitments; month/week/list; ICS export; conflict detection. |
| 22 | Cash & Manual Payment | Organizer cash toggle; pending→received; digital receipt; hybrid events; reporting. |

## 3. Non-functional requirements
- **Platforms:** Android 8+ / iOS 14+, single Flutter codebase; web (React) for admin + public viewer.
- **Performance (India-first):** FMP < 2s on 3G with skeletons; 60fps on 2GB/Android 8; progressive images.
- **Offline:** scoring + check-in work offline, reconcile on reconnect.
- **Residency & compliance:** `asia-south1`; DPDP 2023 + GDPR; GST-compliant invoices.
- **Security:** deny-by-default rules, App Check, OWASP Mobile Top-10 (see [06-security-rules](06-security-rules.md)).
- **Accessibility:** WCAG 2.1 AA; touch ≥48dp; screen-reader; EN+HI without overflow.
- **Scale:** 100K+ users by month 12 ([ADR-006](ADR/ADR-006-residency-and-scale.md)).

## 4. Contradictions found in the spec (resolved)
C1 Arena vs ONESPORTS → [ADR-001](ADR/ADR-001-brand-onesports.md). C2 Firebase vs microservice → [ADR-002](ADR/ADR-002-backend-service-domains.md). C3 escrow vs RBI → [ADR-003](ADR/ADR-003-payments-razorpay-route.md). C8 offline LWW vs scoring → [ADR-005](ADR/ADR-005-scoring-append-aggregate.md). C7 scale-cost mismatch → [ADR-006](ADR/ADR-006-residency-and-scale.md). C6 web-viewer read-only vs voting → resolved: voting is a guarded authenticated write, viewer otherwise read-only (see [07-api-contracts](07-api-contracts.md)). C4 cash vs commission, C5 search infra, C9 roadmap-label → tracked in [15-decisions](15-decisions.md).

## 5. Known open requirements (to close in Phase 0)
Exact commission % + gateway-fee bearer; GST/TDS/TCS + platform tax registration; organizer payout KYC; dispute/chargeback SLA; certificate branding ownership; no-show flag privacy/appeal; moderation staffing; light-theme token finalization; Algolia→Typesense threshold. Tracked in [15-decisions](15-decisions.md).
