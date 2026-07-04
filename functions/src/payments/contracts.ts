import { z } from "zod";

/** Money mechanics per ADR-007 (docs/ADR/ADR-007-monetization-and-compliance.md). */
export const COMMISSION_RATE = 0.06; // 6% all-in, platform absorbs gateway fee
export const GST_ON_COMMISSION_RATE = 0.18; // 18% GST on the commission (not on the ticket price)
export const TCS_RATE = 0.01; // 1% TCS withheld from organizer payout
export const COOLING_PERIOD_HOURS = 24;
export const DISPUTE_WINDOW_DAYS = 7;

export type EscrowState = "held" | "releasable" | "released" | "refunded" | "disputed";

export const createOrderRequestSchema = z.object({
  regId: z.string().min(1),
  amountPaise: z.number().int().positive(),
  organizerAccountId: z.string().min(1), // Razorpay linked-account id (Route)
  idempotencyKey: z.string().min(1),
});
export type CreateOrderRequest = z.infer<typeof createOrderRequestSchema>;

export const markCashReceivedRequestSchema = z.object({
  regId: z.string().min(1),
});
export type MarkCashReceivedRequest = z.infer<typeof markCashReceivedRequestSchema>;

export const raiseDisputeRequestSchema = z.object({
  paymentId: z.string().min(1),
  reason: z.string().min(1),
});

export const refundRequestSchema = z.object({
  paymentId: z.string().min(1),
  reason: z.string().min(1),
});

export interface CommissionBreakdown {
  amountPaise: number;
  commissionPaise: number;
  gstOnCommissionPaise: number;
  tcsPaise: number;
  organizerNetPaise: number;
}
