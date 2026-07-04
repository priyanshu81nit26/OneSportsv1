import { onCall } from "firebase-functions/v2/https";
import { FieldValue } from "firebase-admin/firestore";
import { db, REGION } from "../../_shared/admin";
import { requireAuth } from "../../_shared/auth-guard";
import { logger } from "../../_shared/logger";
import { markCashReceivedRequestSchema } from "../contracts";
import { computeCommissionBreakdown } from "../service";

/**
 * `paymentsMarkCashReceived` — docs/01 §2 Module 22 Cash & Manual Payment.
 * Cash bypasses escrow entirely (organizer collects directly); the 6%
 * commission is accrued to a monthly statement instead (ADR-007). Unpaid
 * statements restrict further event publishing (enforced in `events` domain).
 */
export const paymentsMarkCashReceived = onCall(
  { region: REGION, enforceAppCheck: true },
  async (request) => {
    const organizerId = requireAuth(request);
    const { regId } = markCashReceivedRequestSchema.parse(request.data);

    const regSnap = await db.collectionGroup("registrations").where("__name__", "==", regId).limit(1).get();
    const regDoc = regSnap.docs[0];
    const amountPaise = (regDoc?.data()?.amountPaise as number) ?? 0;
    const breakdown = computeCommissionBreakdown(amountPaise);

    const paymentRef = db.collection("payments").doc();
    await paymentRef.set({
      regId,
      organizerId,
      ...breakdown,
      method: "cash",
      escrowState: "released", // cash bypasses escrow — organizer already has the money
      status: "cash_received",
      createdAt: new Date().toISOString(),
    });

    // Accrue onto the organizer's monthly statement — docs/05 cash reporting.
    const monthKey = new Date().toISOString().slice(0, 7); // YYYY-MM
    const statementRef = db.collection("cashStatements").doc(`${organizerId}_${monthKey}`);
    await statementRef.set(
      {
        organizerId,
        month: monthKey,
        commissionOwedPaise: FieldValue.increment(
          breakdown.commissionPaise + breakdown.gstOnCommissionPaise,
        ),
        paid: false,
      },
      { merge: true },
    );

    logger.info("cash payment recorded", { regId, organizerId });
    return { paymentId: paymentRef.id };
  },
);
