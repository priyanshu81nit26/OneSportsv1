import * as crypto from "crypto";
import {
  COMMISSION_RATE,
  COOLING_PERIOD_HOURS,
  DISPUTE_WINDOW_DAYS,
  GST_ON_COMMISSION_RATE,
  TCS_RATE,
  type CommissionBreakdown,
  type EscrowState,
} from "./contracts";

/**
 * Pure money math — ADR-007. All amounts in paise (integer) to avoid float
 * rounding. Organizer nets (amount - commission - GST-on-commission - TCS);
 * platform keeps commission + GST-on-commission; TCS is withheld/remitted,
 * not platform revenue.
 */
export function computeCommissionBreakdown(amountPaise: number): CommissionBreakdown {
  const commissionPaise = Math.round(amountPaise * COMMISSION_RATE);
  const gstOnCommissionPaise = Math.round(commissionPaise * GST_ON_COMMISSION_RATE);
  const tcsPaise = Math.round(amountPaise * TCS_RATE);
  const organizerNetPaise = amountPaise - commissionPaise - gstOnCommissionPaise - tcsPaise;

  return {
    amountPaise,
    commissionPaise,
    gstOnCommissionPaise,
    tcsPaise,
    organizerNetPaise,
  };
}

/**
 * Razorpay webhook signature verification — docs/06-security-rules.md §5:
 * `X-Razorpay-Signature` is HMAC-SHA256 over the raw request body, keyed by
 * the webhook secret. Must run against the *raw* (unparsed) body.
 */
export function verifyRazorpaySignature(
  rawBody: string,
  signatureHeader: string,
  webhookSecret: string,
): boolean {
  const expected = crypto.createHmac("sha256", webhookSecret).update(rawBody).digest("hex");
  // Constant-time comparison to avoid timing side-channels.
  const expectedBuf = Buffer.from(expected, "utf8");
  const actualBuf = Buffer.from(signatureHeader, "utf8");
  if (expectedBuf.length !== actualBuf.length) return false;
  return crypto.timingSafeEqual(expectedBuf, actualBuf);
}

/**
 * Escrow release gate — ADR-003/ADR-007: event-end + 24h cooling + 7-day
 * dispute window closed + no open dispute.
 */
export function canReleaseEscrow(params: {
  eventEndAt: Date;
  disputeState: "none" | "open" | "resolved";
  now: Date;
}): boolean {
  if (params.disputeState === "open") return false;

  const coolingEndsAt = new Date(
    params.eventEndAt.getTime() + COOLING_PERIOD_HOURS * 60 * 60 * 1000,
  );
  const disputeWindowEndsAt = new Date(
    params.eventEndAt.getTime() + DISPUTE_WINDOW_DAYS * 24 * 60 * 60 * 1000,
  );

  return params.now >= coolingEndsAt && params.now >= disputeWindowEndsAt;
}

export function nextEscrowState(
  current: EscrowState,
  event: "release" | "refund" | "dispute" | "resolveDispute",
): EscrowState {
  switch (event) {
    case "dispute":
      return "disputed";
    case "resolveDispute":
      return current === "disputed" ? "held" : current;
    case "release":
      return "released";
    case "refund":
      return "refunded";
    default:
      return current;
  }
}
