# 08 — Repository & Folder Structure

> **Living document.** Change process in [README.md](README.md#living-document-protocol). Owner: Architect. Last updated: 2026-07-04. Governing ADR: [002](ADR/ADR-002-backend-service-domains.md).

## 1. Monorepo top-level
```
onesports/
├── app/                # Flutter mobile app (Android + iOS)
├── functions/          # Cloud Functions — service-domains (Node 20 / TS)
├── web_admin/          # React admin console (internal)
├── web_viewer/         # React PWA — public live scorecard viewer
├── packages/           # Shared Dart packages (design_system, ui_kit, models, core, firebase_client)
├── shared/             # Shared TS contracts/types (functions + web)
├── infra/              # firebase config, rules, indexes, remote config, emulator seed
├── docs/               # This Project Design Pack (source of truth)
├── .github/workflows/  # CI/CD
├── firebase.json · firestore.rules · firestore.indexes.json · storage.rules · melos.yaml
```

## 2. Flutter app (`app/lib/`)
```
lib/
├── main_{dev,staging,prod}.dart · bootstrap.dart
├── core/            router · di · network · error(Result) · offline(outbox) · i18n(en,hi)
│                    · analytics · permissions · utils(geohash)
├── features/        one folder per module (22), each: data/ · domain/ · presentation/
│   auth · profile · social · event_creation · discovery · registration · payments ·
│   live_scoring · live_viewer · communities · organizer_services · boost · coaching ·
│   vendors · corporate · championships · matchmaking · content · notifications ·
│   calendar · check_in · judging · settings · admin_mobile
└── shared_ui/       app-level shared widgets not in ui_kit
```
**Rules:** `core/` + `packages/` never import `features/`. Features never import each other's `data`/`domain` — cross-feature goes through `packages/models` interfaces or an app service. Layer deps point inward; `domain` has no Flutter/Firebase imports.

## 3. Shared Dart packages (`packages/`)
`design_system` (tokens) · `ui_kit` (GlassCard, GradientButton, SkeletonLoader, EmptyState, SyncStatusDot…) · `models` (freezed entities + Firestore converters) · `core` (Result, geohash, validators) · `firebase_client` (thin Firestore/Functions/Storage/Auth wrappers).

## 4. Backend service-domains (`functions/src/`)
```
functions/src/
├── index.ts                # barrel — grouped deploys per domain
├── _shared/                # admin init, auth guards, validators, idempotency,
│                           # rate-limit middleware, error envelope, logger
└── {identity, social, events, registration, payments, scoring, communities,
    notifications, search_indexer, media, moderation, boost, coaching, vendors,
    matchmaking, analytics, admin, scheduler}/
        index.ts · handlers/ · service.ts (pure, tested) · contracts.ts · *.test.ts
```
A domain writes **only its own collections**; cross-domain effects via emitted Firestore/PubSub events → extractable to Cloud Run later.

## 5. Web & infra
`web_viewer/` React+Vite PWA (reads Firestore; `live/{eventId}`; OG meta). `web_admin/` React+Vite (user/event/community/payment/moderation). `infra/` rules + indexes + `remote_config.json` (flag registry) + `emulators/` seed.

## 6. Naming & conventions
Dart files `snake_case.dart`; classes `PascalCase`; providers `camelCaseProvider`; screens `*_screen.dart`; controllers `*_controller.dart`. TS functions `domainVerbNoun`. Tests mirror source under `test/`. Flags `ff_<domain>_<capability>`. Full coding rules in [09-state-management](09-state-management.md) + [13-testing-strategy](13-testing-strategy.md).
