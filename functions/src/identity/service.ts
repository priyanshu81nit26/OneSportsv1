import { Firestore } from "firebase-admin/firestore";
import { apiError } from "../_shared/error-envelope";
import {
  RESERVED_USERNAMES,
  USERNAME_CHANGE_COOLDOWN_DAYS,
  usernameSchema,
} from "./contracts";

/** Pure validation — no Firestore — so it's unit-testable without the emulator. */
export function assertValidUsername(username: string): void {
  const parsed = usernameSchema.safeParse(username);
  if (!parsed.success) {
    throw apiError("invalid-argument", "Invalid username format.");
  }
  if (RESERVED_USERNAMES.has(username)) {
    throw apiError("already-exists", "This username is reserved.");
  }
}

/** Pure cooldown check — testable without the emulator. */
export function assertCooldownElapsed(lastChangedAt: Date | null, now: Date): void {
  if (!lastChangedAt) return;
  const elapsedDays = (now.getTime() - lastChangedAt.getTime()) / (1000 * 60 * 60 * 24);
  if (elapsedDays < USERNAME_CHANGE_COOLDOWN_DAYS) {
    throw apiError(
      "failed-precondition",
      `You can change your username again in ${Math.ceil(USERNAME_CHANGE_COOLDOWN_DAYS - elapsedDays)} day(s).`,
    );
  }
}

/**
 * Transactional uniqueness reservation — docs/05-firestore-schema.md
 * `/usernames/{username}` maps username -> userId. This is the sole writer
 * of that collection (docs/03 §4 identity domain).
 */
export async function reserveUsernameForUser(
  db: Firestore,
  uid: string,
  username: string,
): Promise<void> {
  assertValidUsername(username);

  const usernameRef = db.collection("usernames").doc(username);
  const userRef = db.collection("users").doc(uid);

  await db.runTransaction(async (tx) => {
    const usernameSnap = await tx.get(usernameRef);
    if (usernameSnap.exists) {
      throw apiError("already-exists", "That username is taken.");
    }
    tx.set(usernameRef, { userId: uid, reservedAt: new Date().toISOString() });
    tx.set(userRef, { username }, { merge: true });
  });
}
