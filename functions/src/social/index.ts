/**
 * social domain — docs/03-system-architecture.md §4.
 * Sole writer of: friendRequests, friends, follows.
 * Planned entry points (docs/07-api-contracts.md): sendFriendRequest, respondFriendRequest, block, contactSync.
 * Build wave: MVP 1 (docs/11-roadmap.md).
 *
 * Not yet implemented. See identity/ and payments/ for the reference
 * pattern this domain should follow: contracts.ts (zod schemas + types),
 * service.ts (pure, unit-tested business logic), handlers/ (thin onCall
 * /onRequest/onSchedule/onDocumentCreated adapters), *.test.ts.
 */
export {};
