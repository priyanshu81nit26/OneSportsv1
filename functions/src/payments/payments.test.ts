import * as crypto from "crypto";
import { canReleaseEscrow, computeCommissionBreakdown, verifyRazorpaySignature } from "./service";

describe("computeCommissionBreakdown", () => {
  it("applies 6% all-in commission (ADR-007)", () => {
    const result = computeCommissionBreakdown(100_000); // ₹1,000.00 in paise
    expect(result.commissionPaise).toBe(6_000); // 6% of 100,000
  });

  it("applies 18% GST on the commission, not on the ticket price", () => {
    const result = computeCommissionBreakdown(100_000);
    expect(result.gstOnCommissionPaise).toBe(1_080); // 18% of 6,000
  });

  it("applies 1% TCS on the gross amount", () => {
    const result = computeCommissionBreakdown(100_000);
    expect(result.tcsPaise).toBe(1_000); // 1% of 100,000
  });

  it("nets the organizer at amount minus commission, GST-on-commission, and TCS", () => {
    const result = computeCommissionBreakdown(100_000);
    // 100,000 - 6,000 - 1,080 - 1,000 = 91,920
    expect(result.organizerNetPaise).toBe(91_920);
  });

  it("returns zero commission for a free (0-amount) registration", () => {
    const result = computeCommissionBreakdown(0);
    expect(result.commissionPaise).toBe(0);
    expect(result.organizerNetPaise).toBe(0);
  });
});

describe("verifyRazorpaySignature", () => {
  const secret = "test_webhook_secret";
  const body = JSON.stringify({ event: "payment.captured", payload: {} });

  it("accepts a correctly-signed payload", () => {
    const signature = crypto.createHmac("sha256", secret).update(body).digest("hex");
    expect(verifyRazorpaySignature(body, signature, secret)).toBe(true);
  });

  it("rejects a tampered payload", () => {
    const signature = crypto.createHmac("sha256", secret).update(body).digest("hex");
    const tamperedBody = body.replace("captured", "failed");
    expect(verifyRazorpaySignature(tamperedBody, signature, secret)).toBe(false);
  });

  it("rejects a signature from the wrong secret", () => {
    const wrongSignature = crypto.createHmac("sha256", "wrong_secret").update(body).digest("hex");
    expect(verifyRazorpaySignature(body, wrongSignature, secret)).toBe(false);
  });
});

describe("canReleaseEscrow", () => {
  const eventEndAt = new Date("2026-07-01T00:00:00Z");

  it("blocks release before the 24h cooling period elapses", () => {
    const now = new Date("2026-07-01T12:00:00Z"); // +12h
    expect(canReleaseEscrow({ eventEndAt, disputeState: "none", now })).toBe(false);
  });

  it("blocks release before the 7-day dispute window elapses, even after cooling", () => {
    const now = new Date("2026-07-02T00:00:00Z"); // +24h, but well within 7 days
    expect(canReleaseEscrow({ eventEndAt, disputeState: "none", now })).toBe(false);
  });

  it("allows release after both cooling and dispute window elapse with no open dispute", () => {
    const now = new Date("2026-07-09T00:01:00Z"); // +8 days
    expect(canReleaseEscrow({ eventEndAt, disputeState: "none", now })).toBe(true);
  });

  it("blocks release while a dispute is open, regardless of elapsed time", () => {
    const now = new Date("2026-08-01T00:00:00Z"); // long past both windows
    expect(canReleaseEscrow({ eventEndAt, disputeState: "open", now })).toBe(false);
  });
});
