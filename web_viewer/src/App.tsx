import { useEffect, useState } from "react";
import { doc, onSnapshot } from "firebase/firestore";
import { db } from "./firebase";

/**
 * Public live-scorecard viewer — `onesports.app/live/{eventId}` (docs/01 §2
 * Module 16). Read-only real-time view of `/events/{eventId}/scores/{matchId}`
 * (the CF-aggregated document, per docs/05 §2 append+aggregate). Routing to
 * per-event pages, OG meta injection, and the "Download ONESPORTS" banner are
 * MVP 1 work — this Phase-0 slice proves the Firestore real-time wiring.
 */
export default function App() {
  const eventId = new URLSearchParams(window.location.search).get("eventId");
  const [status, setStatus] = useState<"idle" | "connecting" | "live" | "not-found">("idle");

  useEffect(() => {
    if (!eventId) {
      setStatus("idle");
      return;
    }
    setStatus("connecting");
    const unsubscribe = onSnapshot(
      doc(db, "events", eventId),
      (snap) => setStatus(snap.exists() ? "live" : "not-found"),
      () => setStatus("not-found"),
    );
    return unsubscribe;
  }, [eventId]);

  return (
    <main style={{ fontFamily: "system-ui", padding: "2rem", color: "#F2F5F9", background: "#0D1117", minHeight: "100vh" }}>
      <h1>ONESPORTS — Live</h1>
      {!eventId && <p>Append <code>?eventId=&lt;id&gt;</code> to view a live event.</p>}
      {eventId && <p>Event {eventId}: {status}</p>}
    </main>
  );
}
