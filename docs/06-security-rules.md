# 06 — Security Rules & Security/Privacy Checklist

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Architect + Security. Last updated: 2026-07-04. Payments + PII + minors → security gates every phase, not a hardening sprint.

## 1. Firestore Rules — principles
Deny-by-default; every collection explicitly allowed; owner/role/membership checks; money/counts/stats `write:false` (CF admin SDK only); every rule has a passing `@firebase/rules-unit-testing` test in CI.

## 2. Baseline rules (extract — full in `firestore.rules`)
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == userId;
      match /children/{childId} {                       // minors: parent + organizer only
        allow read, write: if request.auth.uid == userId;
      }
    }

    match /events/{eventId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && request.resource.data.creatorId == request.auth.uid;
      allow update, delete: if request.auth != null && resource.data.creatorId == request.auth.uid;

      match /registrations/{regId} {
        allow create: if request.auth != null;
        allow read: if request.auth != null &&
          (request.auth.uid == resource.data.userId ||
           request.auth.uid == get(/databases/$(database)/documents/events/$(eventId)).data.creatorId);
      }
      match /scores/{matchId} {
        allow read: if request.auth != null;
        allow write: if request.auth != null &&
          request.auth.uid in get(/databases/$(database)/documents/events/$(eventId)).data.scorerIds;
      }
    }

    match /communities/{communityId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null && request.auth.uid == resource.data.adminId;
      match /posts/{postId} {
        allow read: if request.auth != null;
        allow create: if request.auth != null &&
          exists(/databases/$(database)/documents/communities/$(communityId)/members/$(request.auth.uid));
      }
    }

    match /payments/{paymentId} {
      allow read: if request.auth != null && request.auth.uid == resource.data.userId;
      allow write: if false;                             // Cloud Functions only
    }
  }
}
```
Also `write:false`: `/payouts`, `/leaderboards`, `/analytics`, `/auditLog`, boost impression counters, and all `*Count`/`stats` fields.

## 3. App Check & API keys
App Check enforced on Firestore/Functions/Storage/Auth (Play Integrity / App Attest). Android key restricted by package + SHA-256; iOS by bundle id; keys scoped to needed APIs; separate per env; none in git.

## 4. OWASP Mobile Top-10 mapping
M1 App Check+key restriction · M2 Secure Storage for tokens (no SharedPreferences secrets) · M3 TLS 1.3 + cert-pin Razorpay callbacks · M4 Firebase Auth MFA + 30-day session + re-auth for sensitive ops · M5 Google-managed keys only · M6 rules row-level authz · M7 `--obfuscate --split-debug-info` · M8 App Check/Play Integrity tamper detection · M9 R8/ProGuard + bitcode + sensitive logic in CF · M10 strip debug/test/backdoors in release.

## 5. Payments security (Razorpay Route)
Server-side only; webhook HMAC-SHA256 verified before effect; idempotency keys; never store card/UPI (only `order_id`,`payment_id`,`status`,`transfer_id`); commission **6% all-in** + 18% GST on commission + 1% TCS on payouts computed server-side ([ADR-007](ADR/ADR-007-monetization-and-compliance.md)); escrow release = event-completed + 24h cooling **+ 7-day dispute window closed**; disputes → admin-mediated queue, chargebacks deducted from payout; refunds admin-only via CF; amount mismatch client vs server rejected; **organizer must complete Razorpay linked-account KYC before first payout**.

## 6. Rate limiting & abuse
OTP: Firebase per-phone + CF per-IP(10/hr) + per-device(3/hr). Registration: reject dup phone/event, >5 regs/hr/user, honeypot + reCAPTCHA Enterprise. Write throttles (CF): posts 5/hr, replies 20/hr, event 3/day, score 2/s/match, profile 10/day. Boost server-side only. `maxInstances` caps + budget alerts (₹5K/10K/25K) + kill-switch flags.

## 7. Content moderation
Text profanity filter (CF pre-write); image NSFW/violence scan (ML Kit + Cloud Vision) on upload; 3 reports → auto-hide + queue; 5+ on a user → auto-suspend; escalation warning→suspension→ban; admin actions audit-logged. No-show flag reworked to private organizer signal + appeal (avoid defamation).

## 8. Privacy — DPDP 2023 + GDPR
Residency `asia-south1`; data minimization; never store raw Aadhaar/PAN (only verification boolean); data export (JSON) + deletion purge ≤30 days; explicit opt-in consent for marketing/analytics; per-category notification prefs enforced at send; **verifiable parental consent** for minors (not a checkbox); privacy controls (profile visibility, request-permission, block/unfriend).

## 9. Secrets, CI/CD, ops
Secrets in GCP Secret Manager / GitHub Encrypted Secrets; signing keys never in repo; least-privilege per-env service accounts; Dependabot + SAST; daily Firestore export + restore runbook; **security review required on any PR touching payments, rules, scoring, or auth**.

## 10. Legal artifacts before launch
Terms · Privacy (DPDP) · Refund · Community Guidelines · Organizer Agreement · Cookie/Tracking. Owners assigned in Phase 0.
