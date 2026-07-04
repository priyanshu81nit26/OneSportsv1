# 07 — API Contracts (Cloud Functions)

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Architect. Last updated: 2026-07-04. Every contract's TS types live in `shared/` and are imported by `functions/` + `web_*`. All callables: App-Check + auth verified, zod-validated input, rate-limited, idempotent where writing, standard error envelope.

## 1. Conventions
- **Callable** = HTTPS callable from app (auth context implicit). **Webhook** = external POST (signature-verified). **Trigger** = Firestore/PubSub reactive (no caller).
- Naming: `domainVerbNoun`. Errors: `{ code, message, details? }` (codes: `unauthenticated`, `permission-denied`, `invalid-argument`, `failed-precondition`, `resource-exhausted`, `already-exists`, `internal`).
- Idempotency: mutating callables accept `idempotencyKey`.

## 2. Contracts by domain (abridged signatures)

### identity
- `identityReserveUsername(name) → {ok}` — transactional uniqueness against `/usernames`.
- `identityChangeUsername(newName)` — ≤1/30 days; old released after 90 days.
- Trigger `onUserCreate` → seed profile, default settings, claims.

### social
- `socialSendFriendRequest(toUserId)`, `socialRespondFriendRequest(requestId, accept|decline|ignore)`, `socialBlock(userId)`, `socialContactSync(hashedContacts[]) → suggestions[]`.

### events
- `eventsCreateDraft(input) → {eventId}`, `eventsPublish(eventId)`, `eventsGenerateTimeline(params) → schedule`, `eventsGenerateBracket(format, teams[]) → bracket`, `eventsInviteCoOrganizer(eventId, userId, role)`.

### registration
- `registrationRegister(eventId, {attendeeType, team?, formData, idempotencyKey}) → {regId, paymentIntent?}`.
- `registrationInviteTeamMember(regId, username)`, `registrationPromoteWaitlist(eventId)`, `registrationCheckIn(eventId, qrToken) → {status}` (offline-queued).

### payments (Razorpay Route)
- `paymentsCreateOrder(regId, idempotencyKey) → {razorpayOrderId, transfers[]}` — computes **6% all-in** commission split to organizer linked account + 18% GST on commission + 1% TCS; generates GST-compliant invoice ([ADR-007](ADR/ADR-007-monetization-and-compliance.md)).
- Webhook `razorpayWebhook` — verify `X-Razorpay-Signature` (HMAC-SHA256) → set payment captured, registration confirmed, issue QR, notify.
- `paymentsMarkCashReceived(regId)` (organizer) → digital receipt; 6% commission accrued to organizer's **monthly statement** (unpaid → publishing restricted).
- `paymentsRaiseDispute(paymentId, reason)` / `paymentsResolveDispute(disputeId, outcome)` (admin) — admin-mediated queue during the 7-day window.
- `paymentsRefund(paymentId, reason)` (admin) · `paymentsOrganizerKycStatus(orgId)` (KYC gate before payout) · Trigger `scheduler.escrowReleaseSweep` → `releaseEscrow` (event-end + 24h cooling + 7-day dispute window closed + KYC complete).

### scoring
- `scoringSubmitAction(matchId, action) → {seq}` — append immutable action (offline-safe). Trigger `aggregateShards` → aggregate. `scoringRecomputeLeaderboard(eventId)`.
- `scoringSubmitJudgeScore(eventId, judgeId, criteria)`, `scoringCastAudienceVote(eventId, itemId, idempotencyKey)` — **the one authenticated write the web viewer may make**, rate-limited 1/person/item (resolves spec C6).

### communities
- `communitiesCreate(input)`, `communitiesPost(communityId, post)`, `communitiesJoin(communityId)`, `communitiesVoteChallenge(...)`. Membership enforced by rules + CF.

### notifications
- Triggers: `onScoreWrite→fanoutFollowers`, `onPostCreate→fanoutMembers`, `onMatch→notify`. Cron `digest`. All respect per-category prefs at send. `notificationsRegisterToken(token, platform)`.

### search-indexer
- Triggers `onEventWrite / onUserWrite / onCommunityWrite` → upsert Algolia/Typesense. No user-facing writes. (Client queries search backend directly with a scoped key.)

### media / moderation
- `mediaGetUploadUrl(kind) → signedUrl`; Trigger `onUpload → compress WebP(150/600/1200) / transcode H.264≤720p` then `moderationScan` (NSFW). `moderationReport(targetRef, reason)`.

### boost / coaching / vendors / matchmaking / analytics / admin
- `boostActivate(eventId, tier)` — **only after payment webhook**; impressions counted server-side.
- `coachingBookSession(coachId, slot, idempotencyKey)`, `vendorsHire(vendorId, eventId, idempotencyKey)` — reuse payments.
- `matchmakingCreateRequest(criteria)` → trigger `runMatch`.
- `analytics*` triggers pre-compute event analytics + regional leaderboards.
- `adminSuspendUser / adminForceCancelEvent / adminRefundAll` — privileged, audit-logged.

## 3. Client ↔ contract rule
The app never writes money/counts/scores/stats directly; it **calls these contracts**. Because callers bind to contracts (not implementations), a domain can later move to Cloud Run without client changes ([ADR-002](ADR/ADR-002-backend-service-domains.md)).
