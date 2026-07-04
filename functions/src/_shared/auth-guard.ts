import type { CallableRequest } from "firebase-functions/v2/https";
import { apiError } from "./error-envelope";

/**
 * Every callable in this codebase must call this first — docs/06-security-rules.md
 * §2/§3: App Check + auth are non-negotiable, not opt-in per function.
 */
export function requireAuth(request: CallableRequest): string {
  if (!request.auth) {
    throw apiError("unauthenticated", "Sign in required.");
  }
  return request.auth.uid;
}

/**
 * App Check is enforced platform-wide via `enforceAppCheck: true` on each
 * `onCall`/`onRequest` (docs/06 §3) — this is a defense-in-depth check for
 * code paths that need to branch on it explicitly.
 */
export function requireAppCheck(request: CallableRequest): void {
  if (!request.app) {
    throw apiError("permission-denied", "Request did not pass App Check.");
  }
}

/** Admin-only callables (docs/07 §admin, §payments disputes/refunds) check a custom claim. */
export function requireAdmin(request: CallableRequest): string {
  const uid = requireAuth(request);
  if (request.auth?.token?.admin !== true) {
    throw apiError("permission-denied", "Admin access required.");
  }
  return uid;
}
