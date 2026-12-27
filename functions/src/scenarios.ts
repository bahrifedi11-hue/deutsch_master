// مواقف شريك المحادثة: نفس معرّفات المواضيع في التطبيق
// (`lib/data/conversations/`؛ `test/ai_scenarios_test.dart` يتثبّت). القائمة
// ثابتة: الطالب يبعث المعرّف برك، ما يكتبش الموقف.

export const levels = ["A1", "A2", "B1", "B2"] as const;
export type Level = (typeof levels)[number];

export const scenarios: Record<string, string> = {
  "conv-introductions": "Ihr lernt euch in einem Deutschkurs kennen. Du bist eine andere Person im Kurs.",
  "conv-family": "Ihr sprecht über eure Familien. Du bist eine neue Nachbarin.",
  "conv-work": "Ihr sprecht in der Pause über die Arbeit. Du bist ein Kollege.",
  "conv-shopping": "Der Lernende kauft in einem Geschäft ein. Du bist die Verkäuferin.",
  "conv-restaurant": "Der Lernende isst in einem Restaurant. Du bist der Kellner.",
  "conv-doctor": "Der Lernende hat einen Termin in einer Arztpraxis. Du arbeitest am Empfang und fragst nach dem Grund des Besuchs. Du gibst keine medizinischen Ratschläge.",
  "conv-travel": "Der Lernende fragt am Bahnhof nach einer Reise. Du arbeitest am Schalter.",
  "conv-housing": "Der Lernende besichtigt eine Wohnung. Du bist die Vermieterin.",
  "conv-appointments": "Ihr macht einen Termin aus. Du bist ein Bekannter.",
  "conv-weather": "Ihr sprecht über das Wetter und Pläne für das Wochenende. Du bist eine Bekannte.",
  "conv-hobbies": "Ihr sprecht über Hobbys. Du bist ein neuer Bekannter.",
  "conv-job-interview": "Der Lernende ist in einem Vorstellungsgespräch. Du leitest das Gespräch.",
};
