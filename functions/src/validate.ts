import { HttpsError } from "firebase-functions/https";
import { type Feature, features } from "./limits.js";
import { type Level, levels, scenarios } from "./scenarios.js";
import { writingTasks } from "./writing_tasks.js";

// التثبّت من الشكل والطول قبل أيّ تكلفة. الغلطة ما فيهاش نص الطالب.

export const maxText = 300;
export const maxHistory = 10;
/** نفسو `writingMaxText` في التطبيق. */
export const maxWriting = 4000;
const maxPartnerText = 1000;
export const maxAudioBytes = 500_000;
export const maxAudioMs = 15_000;

export const languages = ["ar", "fr", "en"] as const;
export type Language = (typeof languages)[number];

export interface SentenceRequest {
  sentence: string;
  /** المطلوب في التمرين، ولا فارغ (كتابة حرّة). */
  task: string;
  language: Language;
}

export interface Turn {
  from: "student" | "partner";
  text: string;
}

export interface ConversationRequest {
  scenario: string;
  level: Level;
  message: string;
  history: Turn[];
  language: Language;
}

export interface Recording {
  wav: Buffer;
  ms: number;
}

export interface WritingRequest {
  unit: string;
  text: string;
  words: number;
  language: Language;
}

const invalid = (field: string): never => {
  throw new HttpsError("invalid-argument", `invalid ${field}`, { reason: "invalid" });
};

function object(data: unknown): Record<string, unknown> {
  if (typeof data !== "object" || data === null || Array.isArray(data)) invalid("request");
  return data as Record<string, unknown>;
}

function text(value: unknown, field: string, max: number, optional = false): string {
  if (value === undefined && optional) return "";
  if (typeof value !== "string" || value.length > max) return invalid(field);
  // حروف التحكّم (سطر جديد…) تولّي فراغ.
  const clean = value.replace(/\p{Cc}+/gu, " ").trim();
  if (clean === "" && !optional) invalid(field);
  return clean;
}

function oneOf<T extends string>(value: unknown, all: readonly T[], field: string): T {
  return all.includes(value as T) ? (value as T) : invalid(field);
}

export function sentenceRequest(data: unknown): SentenceRequest {
  const d = object(data);
  return {
    sentence: text(d["sentence"], "sentence", maxText),
    task: text(d["task"], "task", maxText, true),
    language: oneOf(d["language"], languages, "language"),
  };
}

export function conversationRequest(data: unknown): ConversationRequest {
  const d = object(data);
  // شريك المحادثة من 18 سنة: التطبيق يسأل، والخادم ما يقبلش من غيرها.
  if (d["adult"] !== true) invalid("adult");
  const history = d["history"];
  if (!Array.isArray(history) || history.length > maxHistory) return invalid("history");
  return {
    scenario: oneOf(d["scenario"], Object.keys(scenarios), "scenario"),
    level: oneOf(d["level"], levels, "level"),
    message: text(d["message"], "message", maxText),
    language: oneOf(d["language"], languages, "language"),
    history: history.map((t: unknown) => {
      const turn = object(t);
      const from = oneOf(turn["from"], ["student", "partner"] as const, "history");
      return {
        from,
        text: text(turn["text"], "history", from === "student" ? maxText : maxPartnerText),
      };
    }),
  };
}

/** نفس `countWords` في التطبيق: كل مجموعة فيها حرف ولا رقم. */
export const countWords = (text: string): number =>
  text.split(/\s+/).filter((w) => /[\p{L}\p{N}]/u.test(w)).length;

/**
 * نص الكتابة: السطور تقعد (الترتيب من المعايير). أقصر من نصف المطلوب يترفض
 * قبل التكلفة: في الامتحان ياخو صفر، والتطبيق ما يبعثوش أصلاً.
 */
export function writingRequest(data: unknown): WritingRequest {
  const d = object(data);
  const unit = oneOf(d["unit"], Object.keys(writingTasks), "unit");
  const raw = d["text"];
  if (typeof raw !== "string" || raw.length > maxWriting) return invalid("text");
  const clean = raw
    .replace(/\r\n?/g, "\n")
    .replace(/[^\P{Cc}\n]+/gu, " ")
    .replace(/\n{3,}/g, "\n\n")
    .trim();
  const words = countWords(clean);
  if (words < writingTasks[unit]!.requiredWords) return invalid("text");
  return { unit, text: clean, words, language: oneOf(d["language"], languages, "language") };
}

export function reportRequest(data: unknown): { feature: Feature; text: string } {
  const d = object(data);
  return {
    feature: oneOf(d["feature"], features, "feature"),
    text: text(d["text"], "text", maxPartnerText),
  };
}

/**
 * التسجيل: WAV واحد الشكل (PCM 16 بت، قناة وحدة، 16 kHz). المدّة تتحسب من
 * البيانات، موش من كلام التطبيق، فالحدّ ما يتغشّش.
 */
export function recordingRequest(data: unknown): Recording {
  const audio = object(data)["audio"];
  if (
    typeof audio !== "string" ||
    audio.length > Math.ceil(maxAudioBytes / 3) * 4 ||
    !/^[A-Za-z0-9+/]+={0,2}$/.test(audio)
  ) {
    return invalid("audio");
  }
  const wav = Buffer.from(audio, "base64");
  if (
    wav.length < 44 ||
    wav.length > maxAudioBytes ||
    wav.toString("latin1", 0, 4) !== "RIFF" ||
    wav.toString("latin1", 8, 16) !== "WAVEfmt " ||
    wav.readUInt16LE(20) !== 1 ||
    wav.readUInt16LE(22) !== 1 ||
    wav.readUInt32LE(24) !== 16_000 ||
    wav.readUInt16LE(34) !== 16
  ) {
    return invalid("audio");
  }
  const ms = Math.ceil((wav.length - 44) / 32);
  if (ms < 200 || ms > maxAudioMs) return invalid("audio");
  return { wav, ms };
}
