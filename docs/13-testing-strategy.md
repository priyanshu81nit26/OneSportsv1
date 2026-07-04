# 13 — Testing Strategy

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Architect + QA. Last updated: 2026-07-04.

## 1. Testing pyramid
| Level | Tool | Coverage target |
|---|---|---|
| Unit | Flutter `test` / vitest (functions) | domain + services **80%+** |
| Widget | `flutter_test` | key components render + all UX states |
| Integration | `integration_test` + Firebase Emulator Suite | e2e: auth→create→register→pay; scoring offline→sync |
| Security Rules | `@firebase/rules-unit-testing` | every collection's access matrix |
| Manual | Firebase App Distribution | Android 8+/iOS 14+ real devices |
| Performance | Firebase Performance Monitoring | screen render, network latency, cold start |

## 2. Non-negotiables (tied to DoD)
- **No rule ships untested** — each Firestore rule has a rules-unit test in CI.
- **Anything writing money/counts/scores** has unit tests on its `service.ts` + an integration test through the emulator.
- **Every screen** has widget tests for loading/empty/error/success states.
- Tests mirror source paths under `test/`.

## 3. Critical test scenarios
- **Payments:** webhook signature valid/invalid; idempotency (duplicate webhook → single effect); commission split correctness; escrow release only after end+24h+no-dispute; refund admin-only; cash mark-received.
- **Scoring:** concurrent scorers append without loss; offline writes queue → reconcile; aggregate matches sum of shards; additive vs mutable-field conflict policy.
- **Auth/abuse:** OTP rate limits; duplicate registration rejection; reserved/duplicate username.
- **Access control:** non-owner cannot write event/payment; non-member cannot post; child docs not publicly readable.
- **Offline/degradation:** airplane mode scorecard caching; low-bandwidth mode; reconnection sync indicator.

## 4. Device & network matrix (India-focused)
Low-end: 2GB RAM, Android 8.0 (Samsung M / Redmi). Networks: 3G throttle, 500ms+ latency, offline. Locale: Hindi (string render + overflow). iOS 14 baseline.

## 5. CI integration
PR pipeline runs lint + unit + widget + rules tests against the emulator; merge to `develop` adds integration tests + App Distribution build; nightly perf + full device-lab pass. CI fails on analyzer warnings or any failing rules test. See [14-deployment](14-deployment.md).

## 6. Quality gates by phase
Each phase's exit gate ([12](12-development-phases.md)) names the scenarios that must be green before it ships (e.g. MVP 2 cannot ship until concurrent-scorer + offline→sync tests pass).
