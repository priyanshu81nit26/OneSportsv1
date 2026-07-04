import { onCall } from "firebase-functions/v2/https";
import { db, REGION } from "../../_shared/admin";
import { requireAuth } from "../../_shared/auth-guard";
import { enforceRateLimit } from "../../_shared/rate-limit";
import { logger } from "../../_shared/logger";
import { reserveUsernameRequestSchema } from "../contracts";
import { reserveUsernameForUser } from "../service";

/** `identityReserveUsername` — docs/07-api-contracts.md §identity. */
export const identityReserveUsername = onCall(
  { region: REGION, enforceAppCheck: true },
  async (request) => {
    const uid = requireAuth(request);
    const { username } = reserveUsernameRequestSchema.parse(request.data);

    await enforceRateLimit({
      bucket: "reserveUsername",
      subjectId: uid,
      maxCount: 5,
      windowMs: 60 * 60 * 1000,
    });

    await reserveUsernameForUser(db, uid, username);
    logger.info("username reserved", { uid });

    return { ok: true };
  },
);
