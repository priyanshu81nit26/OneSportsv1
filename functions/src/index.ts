/**
 * Barrel — exports every deployed Cloud Function, grouped by service-domain
 * (docs/03-system-architecture.md §4, docs/08-folder-structure.md §4).
 * Only `identity` and `payments` are implemented in Phase 0 (reference
 * pattern); the remaining domains are documented stubs — see each domain's
 * index.ts for its planned entry points and build wave.
 */
export * from "./identity";
export * from "./payments";

// Stub domains (no exports yet — see docs/11-roadmap.md for build wave):
// social, events, registration, scoring, communities, notifications,
// search_indexer, media, moderation, boost, coaching, vendors, matchmaking,
// analytics, admin, scheduler.
