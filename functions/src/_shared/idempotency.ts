import { db } from "./admin";
import { apiError } from "./error-envelope";

/**
 * Idempotency guard for mutating callables — docs/07-api-contracts.md §1.
 * Reserves `idempotencyKeys/{key}` transactionally; a second call with the
 * same key throws `already-exists` instead of double-charging/double-writing.
 * Caller supplies a globally-unique key (e.g. `payments:createOrder:{regId}`).
 */
export async function reserveIdempotencyKey(key: string): Promise<void> {
  const ref = db.collection("_idempotencyKeys").doc(key);

  await db.runTransaction(async (tx) => {
    const snap = await tx.get(ref);
    if (snap.exists) {
      throw apiError("already-exists", "This operation has already been processed.");
    }
    tx.set(ref, { createdAt: new Date().toISOString() });
  });
}
