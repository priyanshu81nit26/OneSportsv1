# 14 — Deployment, Environments & CI/CD

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Architect + DevOps. Last updated: 2026-07-04.

## 1. Environments
Three isolated Firebase projects, region `asia-south1`:
| Env | Project | Purpose |
|---|---|---|
| dev | `onesports-dev` | local + emulator + daily dev builds |
| staging | `onesports-staging` | pre-release QA, real integrations w/ test keys |
| prod | `onesports-prod` | production |
Each has its own API keys, Remote Config, Algolia app, Razorpay keys (test vs live), FCM. No shared state. Flutter **flavors** (`main_dev/staging/prod.dart`) select config.

## 2. CI/CD (GitHub Actions + Fastlane)
```
PR              → lint + unit + widget + rules tests (emulator)         [blocking]
merge develop   → integration tests + build + Firebase App Distribution [staging]
tag main vX.Y.Z → store release (Play Console + App Store via Fastlane) [prod]
functions       → deploy per-domain (grouped) on merge; canary on prod
web_viewer/admin→ Firebase Hosting deploy per env
```
Secrets in GitHub Encrypted Secrets / GCP Secret Manager. Signing keys never in repo. Least-privilege service account per env.

## 3. Release management
- **Versioning:** SemVer app version; Conventional-Commit-driven changelog.
- **Rollout:** staged Play Store rollout (10%→50%→100%); iOS phased release.
- **Feature flags:** Remote Config gates risky/costly features; kill-switch flags to disable without a release.
- **Rollback:** Hosting + Functions keep previous version; mobile rollback via halting rollout + hotfix tag.

## 4. Firestore rules & indexes deployment
`firestore.rules`, `firestore.indexes.json`, `storage.rules` deployed via CI (`firebase deploy --only firestore:rules,firestore:indexes,storage`). Rules changes require passing rules-unit tests + security review.

## 5. Observability & cost ops
Crashlytics (crashes) · Performance Monitoring · Cloud Logging with error alerts on payment/scoring functions · GA4 dashboards (defined taxonomy). Budget alerts at ₹5K/10K/25K; `maxInstances` caps; `minInstances:1` on payments/scoring. Kill-switch flags for cost spikes.

## 6. Backup / DR
Daily Firestore export → GCS bucket (30-day retention). Documented + periodically tested restore runbook. Storage objects versioned.

## 7. Search backend ops
MVP: Algolia (free tier). Migration trigger ~50K records or search-cost threshold → Typesense on Cloud Run, swapped behind the `search-indexer` domain with a reindex job. No client change (client uses a scoped search key).

## 8. Store & compliance prerequisites
Play Store + App Store accounts; **Apple Sign-In mandatory** because Google login is present; privacy nutrition labels / Data Safety form aligned with DPDP; content rating; Razorpay live-mode KYC for the platform entity.
