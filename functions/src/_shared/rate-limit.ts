import { db } from "./admin";
import { apiError } from "./error-envelope";

/**
 * Fixed-window rate limiter backed by a Firestore counter doc — docs/06-security-rules.md
 * §5 (e.g. "Event creation: max 3 per user per day", "Score updates: max 2/s/match").
 * Not a distributed-rate-limiter for extreme throughput — for that (score
 * updates), scoring domain's shard pattern (docs/05 §2) is the real guard;
 * this covers the abuse-prevention counters.
 */
export async function enforceRateLimit(params: {
  bucket: string; // e.g. "eventCreate", "communityPost"
  subjectId: string; // e.g. userId or ip
  maxCount: number;
  windowMs: number;
}): Promise<void> {
  const { bucket, subjectId, maxCount, windowMs } = params;
  const now = Date.now();
  const windowStart = now - windowMs;
  const ref = db.collection("_rateLimits").doc(`${bucket}_${subjectId}`);

  await db.runTransaction(async (tx) => {
    const snap = await tx.get(ref);
    const timestamps: number[] = snap.exists ? (snap.data()?.timestamps ?? []) : [];
    const recent = timestamps.filter((t) => t > windowStart);

    if (recent.length >= maxCount) {
      throw apiError("resource-exhausted", "Too many requests — please slow down.");
    }

    recent.push(now);
    tx.set(ref, { timestamps: recent, updatedAt: now });
  });
}
