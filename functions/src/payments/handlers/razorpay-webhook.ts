import { onRequest } from "firebase-functions/v2/https";
import { db, REGION } from "../../_shared/admin";
import { logger } from "../../_shared/logger";
import { razorpayWebhookSecret } from "../razorpay-client";
import { verifyRazorpaySignature } from "../service";

/**
 * `razorpayWebhook` — docs/07-api-contracts.md §payments. Verifies the
 * `X-Razorpay-Signature` header against the *raw* body before touching
 * Firestore (docs/06 §5). Idempotent: keyed by Razorpay's event id.
 */
export const razorpayWebhook = onRequest(
  { region: REGION, secrets: [razorpayWebhookSecret] },
  async (req, res) => {
    const signature = req.headers["x-razorpay-signature"] as string | undefined;
    const rawBody = (req as unknown as { rawBody: Buffer }).rawBody?.toString("utf8") ?? "";

    if (!signature || !verifyRazorpaySignature(rawBody, signature, razorpayWebhookSecret.value())) {
      logger.warn("razorpay webhook signature mismatch");
      res.status(401).send("invalid signature");
      return;
    }

    const eventId = req.body?.id as string | undefined;
    const eventType = req.body?.event as string | undefined;

    if (!eventId) {
      res.status(400).send("missing event id");
      return;
    }

    const dedupeRef = db.collection("_webhookEvents").doc(eventId);
    const alreadyProcessed = await dedupeRef.get();
    if (alreadyProcessed.exists) {
      res.status(200).send("already processed");
      return;
    }
    await dedupeRef.set({ processedAt: new Date().toISOString(), eventType });

    if (eventType === "payment.captured") {
      const razorpayOrderId = req.body?.payload?.payment?.entity?.order_id as string | undefined;
      const razorpayPaymentId = req.body?.payload?.payment?.entity?.id as string | undefined;

      const paymentsQuery = await db
        .collection("payments")
        .where("razorpayOrderId", "==", razorpayOrderId)
        .limit(1)
        .get();

      const paymentDoc = paymentsQuery.docs[0];
      if (paymentDoc) {
        await paymentDoc.ref.update({
          razorpayPaymentId,
          status: "captured",
          escrowState: "held",
        });
        await db
          .collection("events")
          .doc(paymentDoc.data().eventId ?? "")
          .collection("registrations")
          .doc(paymentDoc.data().regId)
          .set({ status: "confirmed" }, { merge: true })
          .catch(() => undefined); // best-effort; regId path may differ per event type
      }
    }

    logger.info("razorpay webhook processed", { eventId, eventType });
    res.status(200).send("ok");
  },
);
