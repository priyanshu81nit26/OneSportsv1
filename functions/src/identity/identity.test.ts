import { assertCooldownElapsed, assertValidUsername } from "./service";

describe("assertValidUsername", () => {
  it("accepts a valid username", () => {
    expect(() => assertValidUsername("captain_vikas")).not.toThrow();
  });

  it("rejects usernames shorter than 3 characters", () => {
    expect(() => assertValidUsername("ab")).toThrow();
  });

  it("rejects uppercase characters", () => {
    expect(() => assertValidUsername("CaptainVikas")).toThrow();
  });

  it("rejects reserved usernames", () => {
    expect(() => assertValidUsername("admin")).toThrow();
  });
});

describe("assertCooldownElapsed", () => {
  it("allows the change when there is no prior change", () => {
    expect(() => assertCooldownElapsed(null, new Date())).not.toThrow();
  });

  it("blocks a change within the 30-day cooldown", () => {
    const now = new Date("2026-07-04T00:00:00Z");
    const last = new Date("2026-06-20T00:00:00Z"); // 14 days ago
    expect(() => assertCooldownElapsed(last, now)).toThrow();
  });

  it("allows a change after the 30-day cooldown", () => {
    const now = new Date("2026-07-04T00:00:00Z");
    const last = new Date("2026-05-01T00:00:00Z"); // 64 days ago
    expect(() => assertCooldownElapsed(last, now)).not.toThrow();
  });
});
