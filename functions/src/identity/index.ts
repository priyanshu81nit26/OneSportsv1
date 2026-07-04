/**
 * identity domain — docs/03-system-architecture.md §4. Sole writer of
 * `usernames/` and auth-related claims. See docs/07-api-contracts.md §identity.
 */
export { identityReserveUsername } from "./handlers/reserve-username";
export { identityChangeUsername } from "./handlers/change-username";
export { onUserProfileCreated } from "./handlers/on-user-create";
