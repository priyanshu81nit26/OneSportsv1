import { HttpsError } from "firebase-functions/v2/https";

/**
 * Standard error codes every callable in this codebase uses — docs/07-api-contracts.md §1.
 * Client-side (`firebase_client` Dart package) maps these back onto typed `Failure`s.
 */
export type ApiErrorCode =
  | "unauthenticated"
  | "permission-denied"
  | "invalid-argument"
  | "failed-precondition"
  | "resource-exhausted"
  | "already-exists"
  | "not-found"
  | "internal";

export function apiError(code: ApiErrorCode, message: string, details?: unknown): HttpsError {
  return new HttpsError(code, message, details);
}
