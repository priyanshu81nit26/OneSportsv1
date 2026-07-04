import { z } from "zod";

/** Mirrors docs/07-api-contracts.md §identity and docs/01 §2 Module 1 username rules. */
export const usernameSchema = z
  .string()
  .min(3)
  .max(30)
  .regex(/^[a-z0-9_]+$/, "lowercase alphanumeric and underscores only");

export const reserveUsernameRequestSchema = z.object({
  username: usernameSchema,
});
export type ReserveUsernameRequest = z.infer<typeof reserveUsernameRequestSchema>;

export const changeUsernameRequestSchema = z.object({
  newUsername: usernameSchema,
});
export type ChangeUsernameRequest = z.infer<typeof changeUsernameRequestSchema>;

export const RESERVED_USERNAMES = new Set([
  "onesports",
  "admin",
  "administrator",
  "support",
  "root",
  "moderator",
]);

export const USERNAME_CHANGE_COOLDOWN_DAYS = 30;
export const USERNAME_RELEASE_AFTER_DAYS = 90;
