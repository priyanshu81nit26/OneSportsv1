import { onCall } from "firebase-functions/v2/https";
import { db, REGION } from "../../_shared/admin";
import { requireAuth } from "../../_shared/auth-guard";
import { apiError } from "../../_shared/error-envelope";
import { logger } from "../../_shared/logger";
import { changeUsernameRequestSchema, USERNAME_RELEASE_AFTER_DAYS } from "../contracts";
import { assertCooldownElapsed, reserveUsernameForUser } from "../service";

/**
 * `identityChangeUsername` — docs/01 §2 "change once per 30 days, old
 * username released after 90 days". The 90-day release is handled by
 * `scheduler` (a cron sweep deleting `usernames/{old}` docs past that mark),
 * not here.
 */
export const identityChangeUsername = onCall(
  { region: REGION, enforceAppCheck: true },
  async (request) => {
    const uid = requireAuth(request);
    const { newUsername } = changeUsernameRequestSchema.parse(request.data);

    const userSnap = await db.collection("users").doc(uid).get();
    if (!userSnap.exists) {
      throw apiError("not-found", "User profile not found.");
    }

    const lastChangedAtRaw = userSnap.data()?.usernameChangedAt as string | undefined;
    assertCooldownElapsed(lastChangedAtRaw ? new Date(lastChangedAtRaw) : null, new Date());

    const oldUsername = userSnap.data()?.username as string | undefined;
    await reserveUsernameForUser(db, uid, newUsername);

    await db.collection("users").doc(uid).update({ usernameChangedAt: new Date().toISOString() });

    if (oldUsername) {
      await db.collection("usernames").doc(oldUsername).update({
        releasedAt: new Date().toISOString(),
        releaseAfterDays: USERNAME_RELEASE_AFTER_DAYS,
      });
    }

    logger.info("username changed", { uid });
    return { ok: true };
  },
);
