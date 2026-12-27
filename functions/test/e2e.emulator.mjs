// الدوال كاملة في المحاكي (حساب، قواعد، حصص) بذكاء اصطناعي مزيّف.
import assert from "node:assert/strict";
import { test } from "node:test";
import { initializeApp } from "firebase-admin/app";
import { getAuth } from "firebase-admin/auth";
import { getFirestore } from "firebase-admin/firestore";

const project = "demo-deutsch-master";
assert.ok(process.env.FIRESTORE_EMULATOR_HOST, "المحاكي برك");
process.env.FIREBASE_AUTH_EMULATOR_HOST ??= "127.0.0.1:9099";
initializeApp({ projectId: project });

async function signUp(email, emailVerified) {
  await getAuth().createUser({ email, password: "test-only-1", emailVerified });
  const r = await fetch(
    `http://${process.env.FIREBASE_AUTH_EMULATOR_HOST}/identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=x`,
    {
      method: "POST", headers: { "content-type": "application/json" },
      body: JSON.stringify({ email, password: "test-only-1", returnSecureToken: true }),
    },
  );
  return (await r.json()).idToken;
}

async function call(name, data, token) {
  const r = await fetch(`http://127.0.0.1:5001/${project}/europe-west9/${name}`, {
    method: "POST",
    headers: { "content-type": "application/json", ...(token && { authorization: `Bearer ${token}` }) },
    body: JSON.stringify({ data }),
  });
  const body = await r.json();
  return body.error ? { reason: body.error.details?.reason, status: body.error.status } : body.result;
}

test("من الطلب للجواب", async () => {
  const data = { sentence: "Ich gehen nach Hause.", language: "en" };
  assert.equal((await call("correctSentence", data)).reason, "account");
  assert.equal((await call("correctSentence", data, await signUp("a@example.com", false))).reason, "email");
  const token = await signUp("b@example.com", true);
  assert.equal((await call("correctSentence", data, token)).reason, "off");
  await getFirestore().doc("config/ai").set({
    sentence: { enabled: true, perDay: 2 }, conversation: { enabled: true }, writing: { enabled: true },
  });
  const r = await call("correctSentence", data, token);
  assert.deepEqual([r.corrected, r.remaining], ["Ich gehe nach Hause.", 1]);
  assert.equal((await call("correctSentence", data, token)).remaining, 0);
  assert.equal((await call("correctSentence", data, token)).reason, "daily");
  const turn = await call("conversationTurn", {
    scenario: "conv-family", level: "A1", message: "Hallo", history: [], language: "ar", adult: true,
  }, token);
  assert.match(turn.reply, /Guten Tag/);
  const text = await call("correctWriting", {
    unit: "schreiben-a2-1-01", text: "Hallo Tim, ich gehen heute nicht in den Kurs. Bis morgen!", language: "ar",
  }, token);
  assert.deepEqual([text.points, text.maxPoints, text.errors[0].start], [9, 10, 15]);
  assert.equal((await call("checkPronunciation", { audio: "x" }, token)).reason, "invalid");
  assert.deepEqual(await call("reportReply", { feature: "conversation", text: "x" }, token), { ok: true });
});
