// الحصص في محاكي Firestore: الطلبات المتزامنة ما تفوتش الحدّ.
import assert from "node:assert/strict";
import { beforeEach, test } from "node:test";
import { initializeApp } from "firebase-admin/app";
import { getFirestore } from "firebase-admin/firestore";
import { FirestoreQuota, FirestoreReports } from "../lib/quota.js";

assert.ok(process.env.FIRESTORE_EMULATOR_HOST, "المحاكي برك");
initializeApp({ projectId: "demo-deutsch-master" });
const db = getFirestore();
let now = new Date("2026-12-27T23:59:00Z");
const quota = new FirestoreQuota(db, () => now);
const minutes = (n) => { now = new Date(now.getTime() + n * 60_000); };
const config = (extra = {}) => db.doc("config/ai").set({
  sentence: { enabled: true, perDay: 4, globalPerDay: 6 },
  pronunciation: { enabled: true, perDay: 30, globalPerDay: 100 },
  perMinute: 100, audioSecondsPerDay: 20, ...extra,
});

beforeEach(async () => {
  now = new Date("2026-12-27T12:00:00Z");
  for (const c of ["config", "usage", "aiTotals", "aiReports"]) {
    await db.recursiveDelete(db.collection(c));
  }
});

test("بلا config/ai: مطفي، وما يتكتب شي", async () => {
  assert.deepEqual(await quota.reserve("a", "sentence"), { ok: false, reason: "off" });
  assert.equal((await db.collection("aiTotals").get()).size, 0);
});

test("8 طلبات في نفس الوقت، والحدّ 4: يتعدّاو 4 بالضبط", async () => {
  await config();
  const all = await Promise.all(Array.from({ length: 8 }, () => quota.reserve("a", "sentence")));
  assert.equal(all.filter((r) => r.ok).length, 4);
  assert.deepEqual(all.filter((r) => r.ok).map((r) => r.remaining).sort(), [0, 1, 2, 3]);
  assert.ok(all.filter((r) => !r.ok).every((r) => r.reason === "daily"));
});

test("الحدّ العام على الطلبة الكل، ونهار جديد يصفّر", async () => {
  await config();
  for (let i = 0; i < 6; i++) assert.ok((await quota.reserve(`u${i % 3}`, "sentence")).ok);
  assert.deepEqual(await quota.reserve("other", "sentence"), { ok: false, reason: "global" });
  minutes(12 * 60);
  assert.ok((await quota.reserve("other", "sentence")).ok);
});

test("الدقيقة تتحسب على الميزات الكل", async () => {
  await config({ perMinute: 2 });
  assert.ok((await quota.reserve("a", "sentence")).ok);
  assert.ok((await quota.reserve("a", "pronunciation", 1000)).ok);
  assert.deepEqual(await quota.reserve("a", "sentence"), { ok: false, reason: "minute" });
  minutes(1);
  assert.ok((await quota.reserve("a", "sentence")).ok);
});

test("مدّة التسجيلات، والترجيع كي يطيح المزوّد (حتى بعد نص الليل)", async () => {
  await config();
  const first = await quota.reserve("a", "pronunciation", 15_000);
  assert.ok(first.ok);
  assert.equal((await quota.reserve("a", "pronunciation", 6_000)).reason, "daily");
  minutes(13 * 60);
  await quota.refund("a", "pronunciation", first.day, 15_000);
  const old = (await db.doc(`usage/a/days/${first.day}`).get()).data();
  assert.deepEqual([old.pronunciation, old.audioMs], [0, 0]);
  assert.equal((await db.doc(`aiTotals/${first.day}`).get()).data().pronunciation, 0);
});

test("البلاغ بلا معرّف الطالب، و10 في النهار", async () => {
  const reports = new FirestoreReports(db, () => now);
  for (let i = 0; i < 10; i++) assert.ok(await reports.add("a", { feature: "sentence", text: "x" }));
  assert.equal(await reports.add("a", { feature: "sentence", text: "x" }), false);
  const saved = await db.collection("aiReports").get();
  assert.equal(saved.size, 10);
  assert.deepEqual(Object.keys(saved.docs[0].data()).sort(), ["createdAt", "feature", "text"]);
});
