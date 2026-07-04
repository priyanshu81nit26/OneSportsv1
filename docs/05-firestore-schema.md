# 05 — Firestore Schema (concrete)

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Architect. Last updated: 2026-07-04. Conceptual model in [04-database-design](04-database-design.md).

## 1. Collection map (writer-owner → [03](03-system-architecture.md) §4 domains)
```
/users/{userId}                         [identity/profile]  profile, username, interests, skillLevel,
   │                                                        stats{}, badges[], settings, verificationTier,
   │                                                        privacy, friendCount, followerCount (CF-maintained),
   │                                                        payoutKycStatus(none|pending|verified), schemaVersion
   ├── /children/{childId}              [profile]           minor profiles (not publicly searchable)
   ├── /registeredEvents/{eventId}      [registration]      denormalized "my events" refs
   └── /fcmTokens/{tokenId}             [notifications]     token, platform, lastSeen
/usernames/{username}                   [identity]          → userId (uniqueness transaction)
/friendRequests/{requestId}             [social]            from,to,status,ts
/friends/{userId}/list/{friendId}       [social]            bilateral edge
/follows/{userId}/following/{targetId}  [social]            one-way edge

/events/{eventId}                       [events]            details, type, rules, geohash, status, pricing,
   │                                                        scorerIds[], registrationCount(sharded), liveNow,
   │                                                        attendeeTypes[], cashEnabled, boostState, schemaVersion
   ├── /registrations/{regId}           [registration]      user/team, attendeeType, paymentStatus, checkinStatus, qr
   ├── /scores/{matchId}                [scoring]           read-optimized aggregate (CF-written)
   │      ├── /events/{seq}             [scoring]           APPEND-only scoring actions (immutable)
   │      └── /shards/{k}               [scoring]           distributed counter shards
   ├── /brackets/{roundId}             [events]            bracket structure + progression
   ├── /media/{mediaId}                [media]             photos/videos/stories (+derivative URLs)
   ├── /votes/{voteId}                 [scoring]           audience votes (1/person/item, rate-limited)
   ├── /judgeScores/{judgeId}          [scoring]           per-judge criteria scores
   ├── /checkins/{userId}              [registration]      QR check-in + ts (offline-synced)
   ├── /volunteers/{userId}            [registration]      duty assignments
   └── /waitlist/{userId}              [registration]      queue position

/communities/{communityId}              [communities]       details, geohash, level, membershipType,
   │                                                        memberCount(sharded), rules
   ├── /members/{userId}               [communities]       role(admin/mod/member/banned), joinDate
   ├── /posts/{postId}                 [communities]       text/photo/poll, reportCount(CF)
   ├── /discussions/{threadId}         [communities]       thread(+replies)
   ├── /messages/{msgId}               [communities]       community chat
   └── /challenges/{challengeId}       [communities]       challenge + leaderboard

/payments/{paymentId}                   [payments]          orderId, paymentId, amount, method(online/cash),
                                                            escrowState(held|releasable|released|refunded|disputed),
                                                            commission(6%), gstOnCommission, tcs, razorpayTransferId,
                                                            idempotencyKey, disputeWindowEndsAt, invoiceUrl
/payouts/{payoutId}                     [payments]          organizer payout tracking
/boosts/{boostId}                       [boost]             tier, geo, duration, impressions/clicks (CF counters)
/coaching/{coachId}                     [coaching]          profile, availability, reviews
   ├── /sessions/{sessionId}           [coaching]           bookings
   └── /students/{studentId}           [coaching]           progress
/vendors/{vendorId}                     [vendors]           profile, services, reviews, portfolio
/notifications/{userId}/items/{notifId} [notifications]     queue, category, read
/matchmaking/{requestId}                [matchmaking]       sport, skill, time, geo, matches[]
/organizations/{orgId}                  [corporate]         corporate/college profile
   └── /leagues/{leagueId}             [corporate]          org leagues
/championships/{champId}                 [events/admin]      platform-owned events
/analytics/{eventId}                     [analytics]        views, clicks, conversions
/leaderboards/{sport}_{region}           [analytics]        pre-computed rankings
/calendar/{userId}/items/{calItemId}     [registration]     unified calendar entries
/reports/{reportId}                      [moderation]       content reports
/auditLog/{logId}                        [admin]            privileged action trail
/activity/{activityId}                   [all/analytics]    domain-event log (AI/RAG substrate, V2-ready)
```

## 2. Hot-spot strategy
Sharded counters (k=0..9) for `events.registrationCount`, `communities.memberCount`, `scores` aggregate, `boosts.impressions`. Scoring: raw actions append to `/scores/{matchId}/events/{seq}` (immutable, offline-safe), CF folds to `/scores/{matchId}`. Offline outbox reconciles on reconnect with a sync-status indicator. Resolves spec C8.

## 3. Composite indexes (baseline — see `firestore.indexes.json`)
```
events:        [category, geohash, startDate]
events:        [status, geohash, registrationCount]
events:        [creatorId, status, startDate]
communities:   [category, geohash, memberCount]
registrations: [eventId, status]
registrations: [userId, status, startDate]
payments:      [userId, status, createdAt]
payments:      [escrowState, eventEndAt]
boosts:        [status, expiresAt, tier]
notifications: [category, createdAt]
```

## 4. Server-only (write:false) fields/collections
`payments/`, `payouts/`, `leaderboards/`, `analytics/`, `auditLog/`, all `*Count`/`stats` fields, `boosts` impression counters. See [06-security-rules](06-security-rules.md).

## 5. Denormalization contracts (CF-only)
```
registration confirmed → event.registrationCount++ , user.registeredEvents+=ref , user.stats.eventsJoined++
score write            → scores aggregate , bracket progression , event.liveNow=true , participant sport-stats ,
                         regional leaderboard recompute (batched)
friend accepted        → both friendCount++ , both /friends/*/list entries
community join         → community.memberCount++ , members/{uid} doc
```
Clients read these; never write them.
