# 11 — Roadmap (high-level)

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Founder + Architect. Last updated: 2026-07-04. Detailed execution in [12-development-phases](12-development-phases.md). Scope: [ADR-004](ADR/ADR-004-scope-full-v1.md).

## Timeline overview
```
Phase 0 Foundation        Weeks 0–4   scaffold, no user features
MVP 1  Event Machine      Months 1–3  create → discover → register → pay → web viewer
MVP 2  Community & Live    Months 4–6  communities + offline live scoring + boost + seasons
MVP 3  Marketplace        Months 7–9  coaching/vendor/corporate + championships + judging + AI-ready
V2     Agentic AI + RAG   Months 10–15 design-for in V1, build later
```

## Module → wave mapping
| Wave | Modules |
|---|---|
| Phase 0 | (infra only) design system, CI/CD, rules harness, App Check, 3 Firebase projects |
| MVP 1 | 1 Auth/Profiles/Social · 2 Event Creation (3–4 templates) · 3 Discovery/Maps · 4 Registration/Payments(+cash) · 16 Web Viewer · 17 QR Check-in · 18 RSVP/Free · 21 Calendar · 14 Notifications · deep links |
| MVP 2 | 5 Live Scoring(+offline) · 6 Communities · 8 Boost · 13 Content/Certificates · recurring/seasons · child profiles · regional leaderboards · social proof · multi-day · attendee/performer types |
| MVP 3 | 7 Organizer Services · 9 Coaching · 10 Corporate/College · 11 Championships · 12 Find Your Squad · 19 Judge/Voting · 15 Hindi full · advanced brackets · CRM · bulk CSV · venue listing |
| V2 | AI event creation · RAG assistant · AI matching/commentary/insights · AI translation · drag-drop builder · voice-to-event |

## Success metrics (from spec)
- **MVP 1:** 50 events, 500 registrations, 70% payment completion.
- **MVP 2:** 20 active communities, 3× DAU during live events, 10% boost adoption.
- **MVP 3:** 15K users, ₹10L+ monthly GMV, 3+ corporate clients.

## Scale trajectory
Month 3 ≈ 10–15K/1 city · Month 6 ≈ 30K/2–3 cities · Month 9 ≈ 50K/₹10L+ GMV · Month 12 ≈ 100K+/B2B.

## Cross-cutting workstreams (every wave)
Security & privacy (gate on [06](06-security-rules.md)) · observability & cost re-model · accessibility + localization QA · content moderation from MVP 2 — **automated-first (Cloud Vision + profanity + report thresholds), founder/small-team clears the queue, dedicated moderator hired ~30K users** ([ADR-008 context / D-006](15-decisions.md)) · admin console (grows alongside).

## Guardrails ([00 §9](00-product-vision.md))
Pilot one city/one sport despite full-V1 codebase · no GenAI before ~5K active · UPI primary · no upfront organizer charges · mobile-first.
