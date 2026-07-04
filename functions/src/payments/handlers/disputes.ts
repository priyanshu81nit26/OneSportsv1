import { onCall } from "firebase-functions/v2/https";
import { db, REGION } from "../../_shared/admin";
import { requireAdmin, requireAuth } from "../../_shared/auth-guard";
import { apiError } from "../../_shared/error-envelope";
import { logger } from "../../_shared/logger";
import { raiseDisputeRequestSchema, refundRequestSchema } from "../contracts";
import { nextEscrowState } from "../service";

/**
 * `paymentsRaiseDispute` — any party (participant/organizer) can flag a
 * payment during the 7-day window; blocks escrow release until an admin
 * resolves it (docs/07 §payments).
 */
export const paymentsRaiseDispute = onCall(
  { region: REGION, enforceAppCheck: true },
  async (request) => {
    const uid = requireAuth(request);
    const { paymentId, reason } = raiseDisputeRequestSchema.parse(request.data);

    const paymentRef = db.collection("payments").doc(paymentId);
    const snap = await paymentRef.get();
    if (!snap.exists) throw apiError("not-found", "Payment not found.");

    await paymentRef.update({
      disputeState: "open",
      escrowState: nextEscrowState(snap.data()?.escrowState, "dispute"),
      disputeReason: reason,
      disputeRaisedBy: uid,
      disputeRaisedAt: new Date().toISOString(),
    });

    logger.info("payment dispute raised", { paymentId, uid });
    return { ok: true };
  },
);

/** `paymentsResolveDispute` — admin-mediated queue (docs/07 §payments). */
export const paymentsResolveDispute = onCall(
  { region: REGION, enforceAppCheck: true },
  async (request) => {
    const adminUid = requireAdmin(request);
    const { paymentId } = raiseDisputeRequestSchema
      .pick({ paymentId: true })
      .parse(request.data);

    const paymentRef = db.collection("payments").doc(paymentId);
    await paymentRef.update({
      disputeState: "resolved",
      escrowState: "held", // returns to the normal release-sweep pipeline
      disputeResolvedBy: adminUid,
      disputeResolvedAt: new Date().toISOString(),
    });

    logger.info("payment dispute resolved", { paymentId, adminUid });
    return { ok: true };
  },
);

/** `paymentsRefund` — admin-only, never client-initiated directly (docs/06 §5). */
export const paymentsRefund = onCall({ region: REGION, enforceAppCheck: true }, async (request) => {
  const adminUid = requireAdmin(request);
  const { paymentId, reason } = refundRequestSchema.parse(request.data);

  const paymentRef = db.collection("payments").doc(paymentId);
  const snap = await paymentRef.get();
  if (!snap.exists) throw apiError("not-found", "Payment not found.");

  // Real implementation calls razorpay.payments.refund(razorpayPaymentId, ...) here.
  await paymentRef.update({
    escrowState: nextEscrowState(snap.data()?.escrowState, "refund"),
    refundReason: reason,
    refundedBy: adminUid,
    refundedAt: new Date().toISOString(),
  });

  logger.info("payment refunded", { paymentId, adminUid });
  return { ok: true };
});
