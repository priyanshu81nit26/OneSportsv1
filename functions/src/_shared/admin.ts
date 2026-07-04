import { initializeApp, getApps } from "firebase-admin/app";
import { getFirestore } from "firebase-admin/firestore";
import { getAuth } from "firebase-admin/auth";
import { getStorage } from "firebase-admin/storage";

/** Single admin-SDK init point — every domain imports `db`/`auth`/`storage` from here. */
if (getApps().length === 0) {
  initializeApp();
}

export const db = getFirestore();
export const auth = getAuth();
export const storage = getStorage();

export const REGION = "asia-south1"; // docs/03 §6, ADR-006 data residency
