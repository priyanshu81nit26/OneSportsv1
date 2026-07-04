/**
 * search_indexer domain — docs/03-system-architecture.md §4.
 * Sole writer of: Algolia/Typesense indices (external).
 * Planned entry points (docs/07-api-contracts.md): triggers: onEventWrite, onUserWrite, onCommunityWrite.
 * Build wave: MVP 1 (docs/11-roadmap.md).
 *
 * Not yet implemented. See identity/ and payments/ for the reference
 * pattern this domain should follow: contracts.ts (zod schemas + types),
 * service.ts (pure, unit-tested business logic), handlers/ (thin onCall
 * /onRequest/onSchedule/onDocumentCreated adapters), *.test.ts.
 */
export {};
