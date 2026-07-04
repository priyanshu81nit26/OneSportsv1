import { onSchedule } from "firebase-functions/v2/scheduler";
import { db, REGION } from "../../_shared/admin";
import { logger } from "../../_shared/logger";
import { canReleaseEscrow, nextEscrowState } from "../service";

/**
 * `scheduler.escrowReleaseSweep` — docs/03 §5 registration→payment→escrow
 * flow. Runs hourly; transitions `held` payments to `released` once
 * event-end + 24h cooling + 7-day dispute window have all elapsed with no
 * open dispute (ADR-007). Actual fund movement already happened via the
 * Razorpay Route `transfers[]` created at order time — this sweep updates
 * our bookkeeping state and triggers the organizer payout notification.
 */
export const paymentsEscrowReleaseSweep = onSchedule(
  { region: REGION, schedule: "every 60 minutes" },
  async () => {
    const now = new Date();
    const heldPayments = await db
      .collection("payments")
      .where("escrowState", "==", "held")
      .where("method", "==", "online")
      .get();

    let releasedCount = 0;

    for (const doc of heldPayments.docs) {
      const data = doc.data();
      const eventEndAt = data.eventEndAt ? new Date(data.eventEndAt) : null;
      if (!eventEndAt) continue;

      const eligible = canReleaseEscrow({
        eventEndAt,
        disputeState: data.disputeState ?? "none",
        now,
      });

      if (eligible) {
        await doc.ref.update({ escrowState: nextEscrowState(data.escrowState, "release") });
        releasedCount += 1;
      }
    }

    logger.info("escrow release sweep completed", { releasedCount, scanned: heldPayments.size });
  },
);
