import { z } from "zod";
import { writingTasks } from "./writing_tasks.js";

// تقييم الكتابة: التقديرات (A–E) من النموذج، والنقاط من جدول الامتحان
// (`docs/schreiben_plan.md`). النموذج ما يحسبش النقاط.

const errorTypes = [
  "spelling", "capitalization", "article", "case", "verb",
  "word-order", "preposition", "word-choice", "punctuation", "other",
] as const;

export const errorSchema = z.object({
  type: z.enum(errorTypes),
  wrong: z.string(),
  right: z.string(),
  explanation: z.string(),
});
export type WritingError = z.infer<typeof errorSchema>;

const criterionSchema = z.object({
  grade: z.enum(["A", "B", "C", "D", "E"]),
  comment: z.string(),
});

export const assessmentSchema = z.object({
  task: criterionSchema,
  coherence: criterionSchema,
  vocabulary: criterionSchema,
  grammar: criterionSchema,
  errors: z.array(errorSchema),
  corrected: z.string(),
});
export type Assessment = z.infer<typeof assessmentSchema>;
type Grade = Assessment["task"]["grade"];
type Criterion = "task" | "coherence" | "vocabulary" | "grammar";

const usual: Record<Grade, number> = { A: 1, B: 0.75, C: 0.5, D: 0.25, E: 0 };
/** A2: 5 / 3,5 / 2 / 0,5 / 0. */
const a2: Record<Grade, number> = { A: 1, B: 0.7, C: 0.4, D: 0.1, E: 0 };

/** النقاط القصوى: المهمّة، الترتيب، المفردات، القواعد. */
function weights(level: string, part: number): [number, number, number, number] {
  switch (level) {
    // A1: ثلاث نقاط لكل نقطة محتوى، ونقطة للتحية والختام؛ القواعد ما تتحسبش.
    case "A1":
      return [9, 1, 0, 0];
    // A2: خمسة للمهمّة وخمسة للّغة (الثلاثة الباقين مع بعضهم).
    case "A2":
      return [5, 5 / 3, 5 / 3, 5 / 3];
    case "B1":
      return part === 3 ? [5, 5, 5, 5] : [10, 10, 10, 10];
    default:
      return part === 1 ? [14, 14, 16, 16] : [10, 10, 10, 10];
  }
}

/** مقرّبة لنصف نقطة. المهمّة E = النص الكل صفر. */
export function score(
  unit: string,
  criteria: Record<Criterion, { grade: Grade }>,
): { points: number; maxPoints: number } {
  const { level, part } = writingTasks[unit]!;
  const [task, coherence, vocabulary, grammar] = weights(level, part);
  const factor = level === "A2" ? a2 : usual;
  const half = (n: number) => Math.round(n * 2) / 2;
  const points =
    task * factor[criteria.task.grade] +
    coherence * factor[criteria.coherence.grade] +
    vocabulary * factor[criteria.vocabulary.grade] +
    grammar * factor[criteria.grammar.grade];
  return {
    points: criteria.task.grade === "E" ? 0 : half(points),
    maxPoints: half(task + coherence + vocabulary + grammar),
  };
}

/** بلاصة كل غلطة في النص، بالترتيب: نفس الكلمة مرّتين = بلاصتين. */
export function locate(
  text: string,
  errors: WritingError[],
): (WritingError & { start: number })[] {
  let from = 0;
  return errors.map((e) => {
    if (e.wrong === "") return { ...e, start: -1 };
    const next = text.indexOf(e.wrong, from);
    const start = next >= 0 ? next : text.indexOf(e.wrong);
    if (next >= 0) from = next + e.wrong.length;
    return { ...e, start };
  });
}
