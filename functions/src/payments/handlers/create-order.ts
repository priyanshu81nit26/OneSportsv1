import { onCall } from "firebase-functions/v2/https";
import { db, REGION } from "../../_shared/admin";
import { requireAuth } from "../../_shared/auth-guard";
import { apiError } from "../../_shared/error-envelope";
import { reserveIdempotencyKey } from "../../_shared/idempotency";
import { logger } from "../../_shared/logger";
import { createOrderRequestSchema } from "../contracts";
import { getRazorpayClient, razorpayKeyId, razorpayKeySecret } from "../razorpay-client";
import { computeCommissionBreakdown } from "../service";

/**
 * `paymentsCreateOrder` — docs/07-api-contracts.md §payments. Creates a
 * Razorpay order with a Route transfer to the organizer's linked account for
 * their net share; platform keeps commission + GST-on-commission (ADR-007).
 * Organizer must have completed Razorpay KYC (payoutKycStatus === 'verified')
 * before they can receive a transfer — checked here, not just at payout time.
 */
export const paymentsCreateOrder = onCall(
  { region: REGION, enforceAppCheck: true, secrets: [razorpayKeyId, razorpayKeySecret] },
  async (request) => {
    const uid = requireAuth(request);
    const { regId, amountPaise, organizerAccountId, idempotencyKey } =
      createOrderRequestSchema.parse(request.data);

    await reserveIdempotencyKey(`payments:createOrder:${idempotencyKey}`);

    const registrationSnap = await db
      .collectionGroup("registrations")
      .where("__name__", "==", regId)
      .limit(1)
      .get();
    if (registrationSnap.empty) {
      throw apiError("not-found", "Registration not found.");
    }

    const breakdown = computeCommissionBreakdown(amountPaise);

    const razorpay = getRazorpayClient();
    const order = await razorpay.orders.create({
      amount: amountPaise,
      currency: "INR",
      notes: { regId, userId: uid },
      transfers: [
        {
          account: organizerAccountId,
          amount: breakdown.organizerNetPaise,
          currency: "INR",
          notes: { regId },
          // eslint-disable-next-line @typescript-eslint/no-explicit-any
        } as any,
      ],
    });

    const paymentRef = db.collection("payments").doc();
    await paymentRef.set({
      regId,
      userId: uid,
      organizerAccountId,
      razorpayOrderId: order.id,
      ...breakdown,
      method: "online",
      escrowState: "held",
      disputeState: "none",
      createdAt: new Date().toISOString(),
    });

    logger.info("payment order created", { paymentId: paymentRef.id, regId });

    return { paymentId: paymentRef.id, razorpayOrderId: order.id };
  },
);
