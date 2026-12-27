import { HttpsError } from "firebase-functions/https";
import type { Feature } from "./limits.js";
import { Refused, type Transcriber, type Tutor } from "./providers.js";
import type { Denial, Quota } from "./quota.js";
import {
  conversationRequest,
  recordingRequest,
  reportRequest,
  sentenceRequest,
  writingRequest,
} from "./validate.js";
import { locate, score } from "./writing.js";

/** اللي يهمّنا من `CallableRequest`. */
export interface Call {
  auth?: { uid: string; token: { email_verified?: boolean } } | undefined;
  data: unknown;
}

export interface Deps {
  quota: Quota;
  /** دوال: المفتاح يتقرا كي نستعملوه برك. */
  tutor: () => Tutor;
  transcriber: () => Transcriber;
  reports: { add(uid: string, report: { feature: Feature; text: string }): Promise<boolean> };
  /** نوع الغلطة برك: لا نص الطالب ولا رسالة المزوّد. */
  log: (event: string, info: Record<string, string | number>) => void;
}

function student(call: Call): string {
  if (!call.auth) {
    throw new HttpsError("unauthenticated", "sign in first", { reason: "account" });
  }
  if (call.auth.token.email_verified !== true) {
    throw new HttpsError("permission-denied", "verify your e-mail", { reason: "email" });
  }
  return call.auth.uid;
}

const denied = (reason: Denial) =>
  new HttpsError(reason === "off" ? "unavailable" : "resource-exhausted", reason, { reason });

export function makeHandlers(deps: Deps) {
  /** حجز ← مزوّد ← جواب؛ كان المزوّد طاح، الحصّة ترجع. */
  async function run<T extends object>(
    uid: string,
    feature: Feature,
    audioMs: number,
    ask: () => Promise<T>,
  ): Promise<T & { remaining: number }> {
    const reservation = await deps.quota.reserve(uid, feature, audioMs);
    if (!reservation.ok) throw denied(reservation.reason);
    try {
      return { ...(await ask()), remaining: reservation.remaining };
    } catch (error) {
      // رفض المزوّد كلّفنا: يتحسب على الطالب، وإلا ينجم يعاود بلا حدّ.
      if (error instanceof Refused) {
        deps.log("ai_refused", { feature });
        throw new HttpsError("failed-precondition", "refused", { reason: "refused" });
      }
      const status = (error as { status?: unknown }).status;
      deps.log("ai_failed", {
        feature,
        error: error instanceof Error ? error.constructor.name : "unknown",
        status: typeof status === "number" ? status : 0,
      });
      try {
        await deps.quota.refund(uid, feature, reservation.day, audioMs);
      } catch {
        deps.log("refund_failed", { feature });
      }
      throw new HttpsError("unavailable", "provider", { reason: "provider" });
    }
  }

  return {
    async correctSentence(call: Call) {
      const uid = student(call);
      const request = sentenceRequest(call.data);
      return run(uid, "sentence", 0, async () => {
        const result = await deps.tutor().correct(request);
        const errors = result.errors.slice(0, 5).map((e) => ({
          ...e,
          // بلاصة الغلطة في جملة الطالب، ولا -1: ما نثقوش في رقم من النموذج.
          start: e.wrong === "" ? -1 : request.sentence.indexOf(e.wrong),
        }));
        // «صحيحة» مع أغلاط ولا العكس: الأغلاط والجملة هوما اللي يقرّرو.
        const correct = errors.length === 0 && result.corrected.trim() === request.sentence;
        return {
          correct,
          corrected: correct ? request.sentence : result.corrected,
          errors,
        };
      });
    },

    /** تقييم نص كامل: التقديرات من النموذج، والنقاط يحسبها الخادم. */
    async correctWriting(call: Call) {
      const uid = student(call);
      const request = writingRequest(call.data);
      return run(uid, "writing", 0, async () => {
        const result = await deps.tutor().assess(request);
        if (result.corrected.trim() === "") throw new Error("empty correction");
        const { task, coherence, vocabulary, grammar } = result;
        const criteria = { task, coherence, vocabulary, grammar };
        return {
          criteria,
          ...score(request.unit, criteria),
          errors: locate(request.text, result.errors.slice(0, 12)),
          corrected: result.corrected.trim(),
        };
      });
    },

    async checkPronunciation(call: Call) {
      const uid = student(call);
      const recording = recordingRequest(call.data);
      return run(uid, "pronunciation", recording.ms, async () => ({
        heard: (await deps.transcriber().transcribe(recording)).slice(0, 1000),
      }));
    },

    async conversationTurn(call: Call) {
      const uid = student(call);
      const request = conversationRequest(call.data);
      return run(uid, "conversation", 0, async () => {
        const { reply, correction } = await deps.tutor().reply(request);
        if (reply.trim() === "") throw new Error("empty reply");
        return { reply: reply.trim().slice(0, 1000), correction: correction.trim().slice(0, 1000) };
      });
    },

    /** «أبلغ عن هذا الردّ»: نص الردّ برك، بلا معرّف الطالب. */
    async reportReply(call: Call) {
      const uid = student(call);
      const report = reportRequest(call.data);
      if (!(await deps.reports.add(uid, report))) throw denied("daily");
      return { ok: true };
    },
  };
}
