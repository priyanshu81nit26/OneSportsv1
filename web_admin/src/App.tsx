import { useEffect, useState } from "react";
import { onAuthStateChanged, signInWithPopup, GoogleAuthProvider, signOut, type User } from "firebase/auth";
import { auth } from "./firebase";

/**
 * Admin console shell — docs/06-security-rules.md §admin panel (user/event/
 * community/payment/moderation management, docs/03 §6). Authorization is
 * enforced server-side via the `admin` custom claim (see `functions/src/
 * _shared/auth-guard.ts requireAdmin`) — this UI gate is a convenience, not
 * the security boundary. Dashboards for each management area are MVP 3 work
 * (docs/12-development-phases.md); this Phase-0 slice proves auth wiring.
 */
export default function App() {
  const [user, setUser] = useState<User | null>(null);

  useEffect(() => onAuthStateChanged(auth, setUser), []);

  if (!user) {
    return (
      <main style={{ fontFamily: "system-ui", padding: "2rem" }}>
        <h1>ONESPORTS Admin</h1>
        <button onClick={() => signInWithPopup(auth, new GoogleAuthProvider())}>
          Sign in with Google
        </button>
      </main>
    );
  }

  return (
    <main style={{ fontFamily: "system-ui", padding: "2rem" }}>
      <h1>ONESPORTS Admin</h1>
      <p>Signed in as {user.email}</p>
      <button onClick={() => signOut(auth)}>Sign out</button>
    </main>
  );
}
