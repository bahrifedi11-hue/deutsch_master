// حدود الاستعمال ومفاتيح الإيقاف. القيم الحقيقية في وثيقة `config/ai`، تتبدّل
// بلا نشر؛ والوثيقة الناقصة ولا الغالطة معناها **مطفي** (الأأمن).

export const features = ["sentence", "pronunciation", "conversation", "writing"] as const;
export type Feature = (typeof features)[number];

export interface FeatureLimits {
  enabled: boolean;
  /** لكل طالب في اليوم (UTC). */
  perDay: number;
  /** لكل الطلبة مع بعضهم في اليوم. */
  globalPerDay: number;
}

export interface Limits {
  features: Record<Feature, FeatureLimits>;
  /** أي طلب، لكل طالب. */
  perMinute: number;
  /** مجموع مدّة التسجيلات لكل طالب في اليوم. */
  audioSecondsPerDay: number;
}

const defaults: Limits = {
  features: {
    sentence: { enabled: false, perDay: 20, globalPerDay: 1000 },
    pronunciation: { enabled: false, perDay: 30, globalPerDay: 1000 },
    conversation: { enabled: false, perDay: 30, globalPerDay: 1000 },
    writing: { enabled: false, perDay: 5, globalPerDay: 80 },
  },
  perMinute: 6,
  audioSecondsPerDay: 300,
};

const record = (v: unknown): Record<string, unknown> =>
  typeof v === "object" && v !== null ? (v as Record<string, unknown>) : {};

const count = (v: unknown, fallback: number): number =>
  typeof v === "number" && Number.isInteger(v) && v >= 0 ? v : fallback;

/** يقرا `config/ai`. مفتاح ما هوش `true` بالضبط يقعد مطفي. */
export function parseLimits(data: unknown): Limits {
  const d = record(data);
  const read = (feature: Feature): FeatureLimits => {
    const f = record(d[feature]);
    const base = defaults.features[feature];
    return {
      enabled: f["enabled"] === true,
      perDay: count(f["perDay"], base.perDay),
      globalPerDay: count(f["globalPerDay"], base.globalPerDay),
    };
  };
  return {
    features: {
      sentence: read("sentence"),
      pronunciation: read("pronunciation"),
      conversation: read("conversation"),
      writing: read("writing"),
    },
    perMinute: count(d["perMinute"], defaults.perMinute),
    audioSecondsPerDay: count(d["audioSecondsPerDay"], defaults.audioSecondsPerDay),
  };
}
