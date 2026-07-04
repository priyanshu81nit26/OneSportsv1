import { onDocumentCreated } from "firebase-functions/v2/firestore";
import { REGION } from "../../_shared/admin";
import { logger } from "../../_shared/logger";

/**
 * Seeds default profile fields the moment Firebase Auth creates a user and
 * the client writes the initial `/users/{uid}` doc (docs/05 §1 defaults:
 * verificationTier, privacy, counters start at 0 — client cannot set these
 * per docs/06 rules, so this trigger is what actually initializes them).
 */
export const onUserProfileCreated = onDocumentCreated(
  { region: REGION, document: "users/{userId}" },
  async (event) => {
    const snap = event.data;
    if (!snap) return;

    await snap.ref.set(
      {
        verificationTier: "unverified",
        privacy: "public",
        friendCount: 0,
        followerCount: 0,
        payoutKycStatus: "none",
        schemaVersion: 1,
      },
      { merge: true },
    );

    logger.info("profile seeded", { userId: event.params.userId });
  },
);
