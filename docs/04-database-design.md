# 04 — Database Design (conceptual)

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Architect. Last updated: 2026-07-04. Concrete paths/fields/indexes in [05-firestore-schema](05-firestore-schema.md).

## 1. Store choices
- **Cloud Firestore (NoSQL)** — primary OLTP + real-time. Region `asia-south1`.
- **Firebase Storage** — media (avatars, banners, certificates, video), CDN-fronted.
- **Algolia → Typesense** — full-text search (events, users, communities). Firestore has no native full-text.
- **Firestore composite indexes** — geo+category+date discovery queries.
- **(Post-scale) Cloud Run + Postgres/Redis** — only if payments/scoring/search extract out.

## 2. Core entities & relationships
```
User ──< friends >── User            (bilateral, mutual)
User ──< follows >── User/Organizer/Community   (one-way)
User ──1..*── ChildProfile
User(organizer) ──1..*── Event
Event ──1..*── Registration ──1..1── Payment
Event ──1..*── Match(Score) ──*── ScoringEvent(append)
Event ──1..*── Bracket / Media / Vote / JudgeScore / CheckIn / Volunteer / Waitlist
Community ──1..*── Member / Post / Discussion / Challenge / Message
Coach ──1..*── Session ; Vendor ──1..*── Booking
Organization ──1..*── League
```

## 3. Modeling rules
1. **Denormalize aggressively** — duplicate read-hot fields to avoid joins; CF keeps copies in sync ([05](05-firestore-schema.md) §5).
2. **Sole-writer per collection** — one service-domain owns writes ([03](03-system-architecture.md) §4).
3. **Money/counts/stats are server-only** — `allow write: if false`, mutated via CF admin SDK ([06](06-security-rules.md)).
4. **Subcollections for nested, unbounded data** — registrations, scores, posts under their parent.
5. **Sharded counters for hot aggregates** — registrationCount, memberCount, scores, impressions.
6. **Append + aggregate for scoring** — raw actions immutable; aggregate derived ([ADR-005](ADR/ADR-005-scoring-append-aggregate.md)).
7. **Geohash on geo entities** — events + communities carry geohash for radius queries.
8. **AI-consumable metadata** — stable structured + free-text fields; `/activity` domain-event log.

## 4. Consistency & integrity
- Transactions for uniqueness (`usernames/{name}`) and atomic cross-doc writes.
- Denormalized fields reconciled only by CF triggers (never client) → single source of truth stays server-side.
- Idempotency keys on payment/registration writes prevent duplicates under retries.
- Conflict policy: additive data appends; mutable fields resolve by **server timestamp** LWW.

## 5. Data lifecycle & governance
- **Backup:** daily Firestore export to GCS (30-day retention) + tested restore runbook.
- **Schema evolution:** versioned document `schemaVersion` field; migrations via idempotent CF jobs.
- **Retention/deletion:** DPDP account deletion → full purge ≤30 days via scheduled CF; data export (JSON).
- **Residency:** all stores `asia-south1`.
