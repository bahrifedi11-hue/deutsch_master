// الدوال اللي بين التطبيق ومزوّدي الذكاء الاصطناعي (docs/phase3_ai_plan.md).
// **ما تنشرش** قبل القرارات في docs/decisions_pending.md؛ الخطوات في README.
import { initializeApp } from "firebase-admin/app";
import { getFirestore } from "firebase-admin/firestore";
import { type CallableOptions, onCall } from "firebase-functions/https";
import { logger } from "firebase-functions";
import { defineSecret } from "firebase-functions/params";
import { makeHandlers } from "./handlers.js";
import { ClaudeTutor, FakeAi, OpenAiTranscriber } from "./providers.js";
import { FirestoreQuota, FirestoreReports } from "./quota.js";

// القيم في Secret Manager برك.
const anthropicKey = defineSecret("ANTHROPIC_API_KEY");
const openAiKey = defineSecret("OPENAI_API_KEY");

// في المحاكي: ذكاء اصطناعي مزيّف ديما، فما فماش مفاتيح ولا تكلفة.
const emulated = process.env["FUNCTIONS_EMULATOR"] === "true";

initializeApp();
const db = getFirestore();
const handlers = makeHandlers({
  quota: new FirestoreQuota(db),
  reports: new FirestoreReports(db),
  tutor: () => (emulated ? new FakeAi() : new ClaudeTutor(anthropicKey.value())),
  transcriber: () => (emulated ? new FakeAi() : new OpenAiTranscriber(openAiKey.value())),
  log: (event, info) => logger.warn(event, info),
});

const options: CallableOptions = {
  region: "europe-west9",
  // المحاكي ما عندوش App Check؛ في الخادم الطلب لازم يجي من التطبيق.
  enforceAppCheck: !emulated,
  timeoutSeconds: 30,
  memory: "256MiB",
  maxInstances: 5,
};
const withSecret = (secret: typeof anthropicKey): CallableOptions =>
  emulated ? options : { ...options, secrets: [secret] };

export const correctSentence = onCall(withSecret(anthropicKey), handlers.correctSentence);
/** نص كامل ياخو وقت أكثر من جملة. */
export const correctWriting = onCall(
  { ...withSecret(anthropicKey), timeoutSeconds: 90 },
  handlers.correctWriting,
);
export const conversationTurn = onCall(withSecret(anthropicKey), handlers.conversationTurn);
export const checkPronunciation = onCall(withSecret(openAiKey), handlers.checkPronunciation);
export const reportReply = onCall(options, handlers.reportReply);
