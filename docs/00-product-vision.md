# 00 — Product Vision

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Founder. Last updated: 2026-07-04.

## 1. One-liner
The operating system for India's competitive spirit — create, discover, join, and live-score any event, from a colony cricket match to a state swimming championship.

## 2. Problem
In India there is no single platform to (1) create a professionally structured event with rules/timelines/brackets, (2) get discovered by nearby participants via location search, (3) handle registration + payments, (4) run live scoring + leaderboards, and (5) build a lasting community around the activity. People juggle WhatsApp + Google Forms + Paytm links + manual scorekeeping. ONESPORTS replaces all of it.

## 3. The wedge — own the full loop
**Create → Discover → Register → Pay → Participate → Score → Community.** Indian incumbents each cover only part: Playo (venue booking), BookMyShow (commercial ticketing), SportVot (streaming), AllEvents (discovery), SportEve (sports scoring). Nobody owns the *entire* loop as a community-first platform. That gap is the 10x opportunity — a new category, not a feature war.

## 4. Target users
- **Organizers** — college committees, RWA sports secretaries, coaching academies, fitness trainers, corporate HR, hobbyist + eSports organizers.
- **Participants** — amateur athletes, students, recreational players, fitness enthusiasts, gamers.
- **Community leaders**, **coaches**, **vendors** (photographers, caterers, referees, equipment).

## 5. Engines of the business
- **Viral engine:** shareable live scorecards (web + app) + Spotify-Wrapped-style stat cards.
- **Retention engine:** communities + recurring events/seasons.
- **Revenue engine:** 6% all-in transaction commission (gateway fee absorbed; free/RSVP = 0%) + boosts + B2B/SaaS + coaching/vendor marketplaces. See [ADR-007](ADR/ADR-007-monetization-and-compliance.md).

## 6. Revenue streams (priority)
Transaction commission **6% all-in** (primary) · Event boost ₹99–2,999 · Community boost ₹49–999 · Organizer Premium SaaS ₹499/mo · Coaching 10–15% · Organizing services 15–25% · Corporate/College ₹5K–50K/yr · Championships (entry+sponsorship) · Vendor marketplace · In-app ads (post-50K users only). Tax: platform is a GST e-commerce operator (18% GST on commission, 1% TCS on payouts) — [ADR-007](ADR/ADR-007-monetization-and-compliance.md).

## 7. Honest risks (carried into design)
- **Cold start** (two-sided): GTM answer = organizer-first, one city / one sport.
- **Payments compliance:** RBI/escrow → solved via Razorpay Route ([ADR-003](ADR/ADR-003-payments-razorpay-route.md)).
- **Live-scoring accuracy** offline: solved via append+aggregate ([ADR-005](ADR/ADR-005-scoring-append-aggregate.md)).
- **Community retention:** hard; treated as the long-term moat, not an afterthought.

## 8. North-star & scale targets
North-star metric: **weekly live-scored events shared externally** (captures create + score + viral loop). Scale: Month 3 ≈ 10–15K users / 1 city; Month 6 ≈ 30K / 2–3 cities; Month 9 ≈ 50K / ₹10L+ GMV; Month 12 ≈ 100K+ / B2B clients.

## 9. What we will NOT do (guardrails)
No all-India launch in month 1 · no GenAI before ~5K active users (but design for it) · no competing with BookMyShow on commercial ticketing · no web-first (mobile-first MVP) · no upfront organizer charges · UPI is always primary.

## 10. V2 direction (design-for, don't build)
Agentic AI event creation, RAG community assistant, AI matching/commentary/insights, AI translation, drag-and-drop builder, voice-to-event. V1 obligation: keep data AI-consumable ([ADR-006](ADR/ADR-006-residency-and-scale.md)).
