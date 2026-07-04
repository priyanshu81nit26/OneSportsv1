import { defineSecret } from "firebase-functions/params";
import Razorpay from "razorpay";

/**
 * Configured via `firebase functions:secrets:set RAZORPAY_KEY_ID` /
 * `RAZORPAY_KEY_SECRET` / `RAZORPAY_WEBHOOK_SECRET` per environment
 * (docs/14-deployment.md §2) — never hardcoded, never in git.
 */
export const razorpayKeyId = defineSecret("RAZORPAY_KEY_ID");
export const razorpayKeySecret = defineSecret("RAZORPAY_KEY_SECRET");
export const razorpayWebhookSecret = defineSecret("RAZORPAY_WEBHOOK_SECRET");

export function getRazorpayClient(): Razorpay {
  return new Razorpay({
    key_id: razorpayKeyId.value(),
    key_secret: razorpayKeySecret.value(),
  });
}
