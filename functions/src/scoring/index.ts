/**
 * scoring domain — docs/03-system-architecture.md §4.
 * Sole writer of: scores (append+aggregate), judgeScores, votes.
 * Planned entry points (docs/07-api-contracts.md): submitAction, aggregateShards (trigger), recomputeLeaderboard, submitJudgeScore, castAudienceVote.
 * Build wave: MVP 2 (docs/11-roadmap.md).
 *
 * Not yet implemented. See identity/ and payments/ for the reference
 * pattern this domain should follow: contracts.ts (zod schemas + types),
 * service.ts (pure, unit-tested business logic), handlers/ (thin onCall
 * /onRequest/onSchedule/onDocumentCreated adapters), *.test.ts.
 */
export {};
