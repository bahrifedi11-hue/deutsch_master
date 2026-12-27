import { type Firestore, Timestamp } from "firebase-admin/firestore";
import { type Feature, parseLimits } from "./limits.js";

/** علاش الطلب ما تقبلش (يوصل للتطبيق في `details.reason`). */
export type Denial = "off" | "minute" | "daily" | "global";

export type Reservation =
  | { ok: true; remaining: number; day: string }
  | { ok: false; reason: Denial };

export interface Quota {
  /** يحجز طلب واحد قبل ما ننادو المزوّد. */
  reserve(uid: string, feature: Feature, audioMs?: number): Promise<Reservation>;
  /** المزوّد ما جاوبش: الطلب ما يتحسبش على الطالب. */
  refund(uid: string, feature: Feature, day: string, audioMs?: number): Promise<void>;
}

const num = (v: unknown): number => (typeof v === "number" && v > 0 ? v : 0);

/**
 * العدّادات في Firestore، تكتبهم الدوال برك:
 * - `usage/{uid}/days/{yyyy-mm-dd}`: الطالب (يقراه برك).
 * - `aiTotals/{yyyy-mm-dd}`: الكل مع بعضهم (مسكّر على التطبيق).
 *
 * اليوم بتوقيت الخادم (UTC): تبديل تاريخ الهاتف ما ينفعش.
 */
export class FirestoreQuota implements Quota {
  constructor(
    private readonly db: Firestore,
    private readonly now: () => Date = () => new Date(),
  ) {}

  private refs(uid: string, day: string) {
    return {
      user: this.db.doc(`usage/${uid}/days/${day}`),
      total: this.db.doc(`aiTotals/${day}`),
    };
  }

  async reserve(uid: string, feature: Feature, audioMs = 0): Promise<Reservation> {
    const now = this.now();
    const day = now.toISOString().slice(0, 10);
    const minute = Math.floor(now.getTime() / 60_000);
    const { user, total } = this.refs(uid, day);
    return this.db.runTransaction(async (tx): Promise<Reservation> => {
      const [config, mine, all] = await tx.getAll(this.db.doc("config/ai"), user, total);
      const limits = parseLimits(config!.data());
      const limit = limits.features[feature];
      if (!limit.enabled) return { ok: false, reason: "off" };

      const u = mine!.data() ?? {};
      const t = all!.data() ?? {};
      const thisMinute = u["minute"] === minute ? num(u["minuteCount"]) : 0;
      if (thisMinute >= limits.perMinute) return { ok: false, reason: "minute" };
      const used = num(u[feature]);
      const audio = num(u["audioMs"]) + audioMs;
      if (used >= limit.perDay || audio > limits.audioSecondsPerDay * 1000) {
        return { ok: false, reason: "daily" };
      }
      if (num(t[feature]) >= limit.globalPerDay) return { ok: false, reason: "global" };

      // `expireAt` لسياسة TTL (شوف README): العدّادات القديمة تتحذف وحدها.
      const expireAt = Timestamp.fromMillis(now.getTime() + 3 * 24 * 3600 * 1000);
      tx.set(
        user,
        {
          [feature]: used + 1,
          audioMs: audio,
          minute,
          minuteCount: thisMinute + 1,
          expireAt,
        },
        { merge: true },
      );
      tx.set(total, { [feature]: num(t[feature]) + 1, expireAt }, { merge: true });
      return { ok: true, remaining: limit.perDay - used - 1, day };
    });
  }

  async refund(uid: string, feature: Feature, day: string, audioMs = 0): Promise<void> {
    const { user, total } = this.refs(uid, day);
    await this.db.runTransaction(async (tx) => {
      const [mine, all] = await tx.getAll(user, total);
      const u = mine!.data() ?? {};
      const t = all!.data() ?? {};
      // عدّاد الدقيقة ما يرجعش: يحمي المزوّد وهو طايح.
      tx.set(
        user,
        {
          [feature]: Math.max(0, num(u[feature]) - 1),
          audioMs: Math.max(0, num(u["audioMs"]) - audioMs),
        },
        { merge: true },
      );
      tx.set(total, { [feature]: Math.max(0, num(t[feature]) - 1) }, { merge: true });
    });
  }
}

/** البلاغات: بلا معرّف الطالب. حدّ خاص بيها في وثيقة اليوم. */
export class FirestoreReports {
  static readonly perDay = 10;

  constructor(
    private readonly db: Firestore,
    private readonly now: () => Date = () => new Date(),
  ) {}

  /** false: الطالب وصل للحدّ. */
  async add(uid: string, report: { feature: Feature; text: string }): Promise<boolean> {
    const now = this.now();
    const user = this.db.doc(`usage/${uid}/days/${now.toISOString().slice(0, 10)}`);
    return this.db.runTransaction(async (tx) => {
      const used = num((await tx.get(user)).data()?.["reports"]);
      if (used >= FirestoreReports.perDay) return false;
      tx.set(
        user,
        {
          reports: used + 1,
          expireAt: Timestamp.fromMillis(now.getTime() + 3 * 24 * 3600 * 1000),
        },
        { merge: true },
      );
      tx.create(this.db.collection("aiReports").doc(), {
        ...report,
        createdAt: Timestamp.fromDate(now),
      });
      return true;
    });
  }
}

