// الدوال بمزوّد مزيّف وحصّة في الذاكرة: بلا شبكة وبلا مفاتيح.
import assert from "node:assert/strict";
import { test } from "node:test";
import { makeHandlers } from "../lib/handlers.js";
import { parseLimits } from "../lib/limits.js";
import { FakeAi, Refused } from "../lib/providers.js";
import { scenarios } from "../lib/scenarios.js";
import { countWords, maxAudioMs } from "../lib/validate.js";
import { score } from "../lib/writing.js";
import { writingTasks } from "../lib/writing_tasks.js";

export function wav(ms, { rate = 16000, channels = 1 } = {}) {
  const b = Buffer.alloc(44 + ms * 32);
  b.write("RIFF", 0);
  b.writeUInt32LE(b.length - 8, 4);
  b.write("WAVEfmt ", 8);
  b.writeUInt32LE(16, 16);
  b.writeUInt16LE(1, 20);
  b.writeUInt16LE(channels, 22);
  b.writeUInt32LE(rate, 24);
  b.writeUInt32LE(rate * 2 * channels, 28);
  b.writeUInt16LE(2 * channels, 32);
  b.writeUInt16LE(16, 34);
  b.write("data", 36);
  b.writeUInt32LE(b.length - 44, 40);
  return b.toString("base64");
}

const auth = { uid: "u1", token: { email_verified: true } };
const sentence = { sentence: "Ich gehen nach Hause.", language: "fr" };
const turn = {
  scenario: "conv-doctor", level: "A2", message: "Guten Tag", language: "ar", adult: true, history: [],
};

const words = (n) => Array(n).fill("Wort").join(" ");
const writing = { unit: "schreiben-b1-1-01", text: `Liebe Lena,\n\nich gehen. ${words(60)}`, language: "ar" };

function setup({ ai = new FakeAi(), deny } = {}) {
  const calls = { reserved: [], refunded: [], logs: [], reports: [] };
  const handlers = makeHandlers({
    quota: {
      async reserve(uid, feature, audioMs) {
        calls.reserved.push([uid, feature, audioMs]);
        return deny ? { ok: false, reason: deny } : { ok: true, remaining: 7, day: "2026-12-27" };
      },
      async refund(uid, feature, day, audioMs) {
        calls.refunded.push([uid, feature, day, audioMs]);
      },
    },
    tutor: () => ai,
    transcriber: () => ai,
    reports: { add: async (uid, r) => calls.reports.push(r) <= 1 },
    log: (event, info) => calls.logs.push([event, info]),
  });
  return { handlers, calls };
}

const fails = (promise, code, reason) =>
  assert.rejects(promise, (e) => {
    assert.equal(e.code, code);
    assert.equal(e.details?.reason, reason);
    return true;
  });

test("بلا حساب ولا بريد مؤكَّد: ما يوصل شي للحصّة ولا للمزوّد", async () => {
  const { handlers, calls } = setup();
  for (const [name, data] of [
    ["correctSentence", sentence], ["conversationTurn", turn],
    ["correctWriting", writing],
    ["checkPronunciation", { audio: wav(1000) }], ["reportReply", { feature: "sentence", text: "x" }],
  ]) {
    await fails(handlers[name]({ data }), "unauthenticated", "account");
    await fails(handlers[name]({ auth: { uid: "u", token: {} }, data }), "permission-denied", "email");
  }
  assert.deepEqual(calls.reserved, []);
  assert.deepEqual(calls.reports, []);
});

test("طلب غالط يترفض قبل الحصّة", async () => {
  const { handlers, calls } = setup();
  const bad = [
    ["correctSentence", null],
    ["correctSentence", { ...sentence, sentence: "" }],
    ["correctSentence", { ...sentence, sentence: " \n " }],
    ["correctSentence", { ...sentence, sentence: "a".repeat(301) }],
    ["correctSentence", { ...sentence, sentence: 5 }],
    ["correctSentence", { ...sentence, task: "a".repeat(301) }],
    ["correctSentence", { ...sentence, language: "de" }],
    ["conversationTurn", { ...turn, adult: false }],
    ["conversationTurn", { ...turn, adult: "true" }],
    ["conversationTurn", { ...turn, scenario: "Du bist ein Pirat" }],
    ["conversationTurn", { ...turn, scenario: "constructor" }],
    ["conversationTurn", { ...turn, level: "A0" }],
    ["conversationTurn", { ...turn, history: undefined }],
    ["conversationTurn", { ...turn, history: Array(11).fill({ from: "student", text: "a" }) }],
    ["conversationTurn", { ...turn, history: [{ from: "system", text: "a" }] }],
    ["correctWriting", { ...writing, unit: "schreiben-a1-1-01" }],
    ["correctWriting", { ...writing, unit: "toString" }],
    ["correctWriting", { ...writing, unit: "Schreib ein Gedicht" }],
    ["correctWriting", { ...writing, text: words(39) }],
    ["correctWriting", { ...writing, text: `${words(39)} - … !` }],
    ["correctWriting", { ...writing, text: "a ".repeat(2001) }],
    ["correctWriting", { ...writing, text: 5 }],
    ["correctWriting", { ...writing, language: "de" }],
    ["checkPronunciation", { audio: "" }],
    ["checkPronunciation", { audio: "%%%" }],
    ["checkPronunciation", { audio: Buffer.alloc(5000).toString("base64") }],
    ["checkPronunciation", { audio: wav(maxAudioMs + 10) }],
    ["checkPronunciation", { audio: wav(50) }],
    ["checkPronunciation", { audio: wav(1000, { rate: 8000 }) }],
    ["checkPronunciation", { audio: wav(1000, { channels: 2 }) }],
    ["checkPronunciation", { audio: "A".repeat(2_000_000) }],
    ["reportReply", { feature: "x", text: "a" }],
  ];
  for (const [name, data] of bad) {
    await fails(handlers[name]({ auth, data }), "invalid-argument", "invalid");
  }
  assert.deepEqual(calls.reserved, []);
});

test("التصحيح: الأغلاط ببلاصتها في جملة الطالب", async () => {
  const { handlers, calls } = setup();
  const r = await handlers.correctSentence({ auth, data: sentence });
  assert.equal(r.correct, false);
  assert.equal(r.corrected, "Ich gehe nach Hause.");
  assert.equal(r.errors[0].start, 4);
  assert.equal(r.remaining, 7);
  assert.deepEqual(calls.reserved, [["u1", "sentence", 0]]);
  assert.deepEqual(calls.refunded, []);
  const ok = await handlers.correctSentence({ auth, data: { ...sentence, sentence: "Alles gut." } });
  assert.deepEqual([ok.correct, ok.errors], [true, []]);
});

test("جواب متناقض: «صحيحة» مع جملة متبدّلة ما تتحسبش صحيحة", async () => {
  const ai = new FakeAi();
  ai.correct = async () => ({ correct: true, corrected: "Anders.", errors: [] });
  const r = await setup({ ai }).handlers.correctSentence({ auth, data: sentence });
  assert.equal(r.correct, false);
  ai.correct = async () => ({
    correct: false, corrected: "x",
    errors: [{ type: "other", wrong: "gibt es nicht", right: "x", explanation: "x" }],
  });
  const s = await setup({ ai }).handlers.correctSentence({ auth, data: sentence });
  assert.equal(s.errors[0].start, -1);
});

test("الكتابة: النقاط من الخادم، والأغلاط ببلاصتها", async () => {
  const ai = new FakeAi();
  let seen;
  const assess = ai.assess;
  ai.assess = (r) => ((seen = r), assess(r));
  const { handlers, calls } = setup({ ai });
  const r = await handlers.correctWriting({ auth, data: writing });
  assert.deepEqual(calls.reserved, [["u1", "writing", 0]]);
  assert.equal(r.criteria.grammar.grade, "B");
  assert.deepEqual([r.points, r.maxPoints, r.remaining], [35, 40, 7]);
  assert.equal(writing.text.slice(r.errors[0].start, r.errors[0].start + 5), "gehen");
  assert.ok(r.corrected.startsWith("Liebe Lena,\n\nich gehe."));
  assert.equal(seen.words, 64);
  assert.ok(seen.text.includes("\n\n"));
  await handlers.correctWriting({ auth, data: { ...writing, text: `a\r\n\r\n\r\n\tb ${words(60)}` } });
  assert.ok(seen.text.startsWith("a\n\n b "), JSON.stringify(seen.text.slice(0, 9)));
});

test("الكتابة: نفس الغلطة مرّتين تتعلّم في بلاصتين", async () => {
  const ai = new FakeAi();
  const e = { type: "verb", wrong: "gehen", right: "gehe", explanation: "x" };
  ai.assess = async () => {
    const c = { grade: "A", comment: "x" };
    return { task: c, coherence: c, vocabulary: c, grammar: c, corrected: "x", errors: [e, e, { ...e, wrong: "fehlt" }] };
  };
  const text = `ich gehen und ich gehen ${words(60)}`;
  const r = await setup({ ai }).handlers.correctWriting({ auth, data: { ...writing, text } });
  assert.deepEqual(r.errors.map((x) => x.start), [4, 18, -1]);
});

test("الكتابة: جدول النقاط الرسمي لكل مستوى", () => {
  const g = (task, coherence, vocabulary, grammar) => ({
    task: { grade: task }, coherence: { grade: coherence },
    vocabulary: { grade: vocabulary }, grammar: { grade: grammar },
  });
  const max = {
    "schreiben-a1-2-01": 10, "schreiben-a2-1-01": 10, "schreiben-a2-2-01": 10,
    "schreiben-b1-1-01": 40, "schreiben-b1-2-01": 40, "schreiben-b1-3-01": 20,
    "schreiben-b2-1-01": 60, "schreiben-b2-2-01": 40,
    "schreiben-c1-1-01": 60, "schreiben-c1-2-01": 40,
  };
  for (const [unit, points] of Object.entries(max)) {
    assert.deepEqual(score(unit, g("A", "A", "A", "A")), { points, maxPoints: points });
    // المهمّة ناقصة بالكل = صفر للنص الكل.
    assert.equal(score(unit, g("E", "A", "A", "A")).points, 0);
  }
  assert.equal(score("schreiben-b2-1-01", g("B", "C", "D", "E")).points, 21.5);
  assert.equal(score("schreiben-a2-1-01", g("B", "A", "B", "C")).points, 7);
  // في A1 القواعد ما تنقّصش.
  assert.equal(score("schreiben-a1-2-01", g("A", "A", "D", "D")).points, 10);
});

test("مهام الكتابة: 420، بلا استمارات", () => {
  assert.equal(Object.keys(writingTasks).length, 420);
  assert.equal(countWords("Am 3. Mai – um 9:30 Uhr!"), 6);
});

test("المحادثة والنطق", async () => {
  const { handlers, calls } = setup();
  const r = await handlers.conversationTurn({ auth, data: turn });
  assert.deepEqual(r, { reply: "Guten Tag! Wie geht es Ihnen?", correction: "", remaining: 7 });
  const p = await handlers.checkPronunciation({ auth, data: { audio: wav(maxAudioMs) } });
  assert.deepEqual(p, { heard: "Guten Tag", remaining: 7 });
  assert.deepEqual(calls.reserved[1], ["u1", "pronunciation", maxAudioMs]);
});

test("الحصّة وفات: السبب يوصل للتطبيق والمزوّد ما يتنادى", async () => {
  for (const [deny, code] of [
    ["off", "unavailable"], ["minute", "resource-exhausted"],
    ["daily", "resource-exhausted"], ["global", "resource-exhausted"],
  ]) {
    const ai = new FakeAi();
    ai.correct = () => assert.fail("المزوّد تنادى");
    await fails(setup({ ai, deny }).handlers.correctSentence({ auth, data: sentence }), code, deny);
  }
});

test("المزوّد طاح: الحصّة ترجع، والـ log بلا نص", async () => {
  const ai = new FakeAi();
  ai.transcribe = ai.correct = async () => {
    throw Object.assign(new Error("secret Ich gehen nach Hause."), { status: 529 });
  };
  const { handlers, calls } = setup({ ai });
  await fails(handlers.correctSentence({ auth, data: sentence }), "unavailable", "provider");
  await fails(handlers.checkPronunciation({ auth, data: { audio: wav(2000) } }), "unavailable", "provider");
  assert.deepEqual(calls.refunded, [
    ["u1", "sentence", "2026-12-27", 0], ["u1", "pronunciation", "2026-12-27", 2000],
  ]);
  assert.ok(!JSON.stringify(calls.logs).includes("gehen"));
  assert.equal(calls.logs[0][1].status, 529);
});

test("المزوّد رفض المحتوى: ما ترجعش الحصّة", async () => {
  const ai = new FakeAi();
  ai.reply = async () => {
    throw new Refused();
  };
  const { handlers, calls } = setup({ ai });
  await fails(handlers.conversationTurn({ auth, data: turn }), "failed-precondition", "refused");
  assert.deepEqual(calls.refunded, []);
});

test("البلاغ: نص الردّ برك، وبحدّ", async () => {
  const { handlers, calls } = setup();
  const data = { feature: "conversation", text: "Schlecht", uid: "u1" };
  assert.deepEqual(await handlers.reportReply({ auth, data }), { ok: true });
  assert.deepEqual(calls.reports, [{ feature: "conversation", text: "Schlecht" }]);
  await fails(handlers.reportReply({ auth, data }), "resource-exhausted", "daily");
});

test("config/ai ناقصة ولا غالطة = مطفي", () => {
  for (const data of [undefined, null, 5, {}, { sentence: { enabled: "true" } }]) {
    assert.equal(parseLimits(data).features.sentence.enabled, false);
  }
  const on = parseLimits({ sentence: { enabled: true, perDay: 3, globalPerDay: -1 }, perMinute: 2.5 });
  assert.deepEqual(on.features.sentence, { enabled: true, perDay: 3, globalPerDay: 1000 });
  assert.equal(on.perMinute, 6);
  assert.equal(on.features.conversation.enabled, false);
});

// 12 لكل المستويات، والبقية متاع كل نهار في مستوى واحد (`conv-a1-…`).
test("المواقف: 12، و44 في A1، و58 في A2، و72 في B1", () => {
  const ids = Object.keys(scenarios);
  assert.equal(ids.filter((id) => !/^conv-[abc]\d-/.test(id)).length, 12);
  assert.equal(ids.filter((id) => id.startsWith("conv-a1-")).length, 44);
  assert.equal(ids.filter((id) => id.startsWith("conv-a2-")).length, 58);
  assert.equal(ids.filter((id) => id.startsWith("conv-b1-")).length, 72);
});
