# 09 — State Management & Code Conventions

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Architect. Last updated: 2026-07-04. Applies to `app/` (Dart) primarily; TS conventions for `functions/` at §7.

## 1. State stack
- **Riverpod v2 (code-gen `@riverpod`)** — app + async state. **Flutter Hooks** — local widget state.
- No global mutable singletons except the DI root (`ProviderScope`). No `setState` for shared/business state.

## 2. Layering & responsibilities
```
presentation  widgets + Riverpod controllers (AsyncNotifier) — render only, no business logic
application   use-cases / services — orchestrate domain + repositories
domain        entities, value objects, repository INTERFACES — pure Dart, no Flutter/Firebase
data          repository impls, data sources, DTO<->entity mappers
```
Dependencies point inward only. Controllers call use-cases; use-cases call repository interfaces; data implements them.

## 3. Provider patterns
- Controllers extend generated `_$X` AsyncNotifier, expose `AsyncValue<State>`.
- Use `ref.watch(...).select(...)` to minimize rebuilds.
- Repositories/data sources are `@Riverpod(keepAlive: true)` where appropriate; screen state is auto-dispose.
- Never touch `BuildContext` across an async gap without a `mounted` check.

## 4. Models & errors
- `freezed` + `json_serializable`; immutable, `copyWith`; unions for state.
- **No exceptions across layers** — repositories return `Result<T, Failure>` (sealed). Firebase exceptions mapped to typed `Failure` at the data boundary.
- No `!` bang except provably-non-null with a comment.

## 5. Offline & real-time
- Firestore persistence enabled. Live surfaces use real-time listeners via providers.
- Scoring/check-in use the **outbox** pattern: local write → queued op → CF reconciles; UI shows `SyncStatusDot` (green/yellow/red).
- Low-bandwidth mode: disable images, throttle listeners to 10s.

## 6. UI conventions
- Consume `design_system` tokens + `ui_kit` only — **no hard-coded colors/sizes/radii/durations** in features (lint + review enforced).
- Every screen implements all 5 UX states ([10-ui-design-system](10-ui-design-system.md)).
- Lists: cursor pagination + `CachedNetworkImage` + skeleton shimmer. `const` constructors; heavy work via `compute`.

## 7. Cloud Functions (TS) conventions
Sole-writer rule; money/truth server-only; zod-validate + App-Check + auth + rate-limit + idempotency on every entry; webhooks signature-verified first; business logic in pure `service.ts` (unit-tested), thin handlers; `minInstances:1` on payments/scoring; `maxInstances` caps; structured logs (no PII/secrets).

## 8. Analytics taxonomy (typed API in `core/analytics`)
`object_action` snake_case: `event_created`, `registration_completed`, `payment_succeeded`, `payment_failed`, `scorecard_shared`, `community_joined`, `boost_purchased`. Standard params: `event_id, sport, city, role, amount, source`. No free-form string events in feature code.

## 9. Git & Definition of Done
Feature branches → PR → squash to `develop`; tag `main` for release; Conventional Commits. PR states which collections it writes + links rules tests. **DoD:** 5 UX states · tokens/ui_kit only · unit+widget+rules tests green · analytics emitted · i18n (en+hi) externalized · no analyzer warnings · security-reviewed if money/rules/scoring · offline-safe or graceful · verified on a low-end build. Lints: `flutter_lints` + `very_good_analysis`; CI fails on warnings.
