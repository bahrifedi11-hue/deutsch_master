// محتوى المحادثة: 12 موضوع في كل مستوى (A1–B2)، ومواضيع مستوى واحد
// (`conv-a1-…`) باش يولّي موضوع لكل نهار؛ كل واحد كامل وبكل لغة
// شرح (العربية في الكود، الفرنسية والإنجليزية في assets/content/).
import 'dart:io';

import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/content/content_walker.dart';
import 'package:deutsch_master/data/conversation_catalog.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/conversation.dart';
import 'package:flutter_test/flutter_test.dart';

const _ids = [
  'conv-introductions',
  'conv-family',
  'conv-work',
  'conv-shopping',
  'conv-restaurant',
  'conv-doctor',
  'conv-travel',
  'conv-housing',
  'conv-appointments',
  'conv-weather',
  'conv-hobbies',
  'conv-job-interview',
];

/// المواضيع في كل مستوى: واحد لكل نهار (`docs/daily_content_plan.md`).
const _topicCount = {'A1': 56, 'A2': 70, 'B1': 84, 'B2': 98, 'C1': 113};

/// مستويات الموضوع: `conv-a1-bakery` في A1 برك.
List<String> _levelsOf(ConversationTopic t) {
  final one = RegExp(r'^conv-([abc]\d)-').firstMatch(t.id);
  return one == null ? const ['A1', 'A2', 'B1', 'B2'] : [one[1]!.toUpperCase()];
}

/// النصوص اللي تتترجم في موضوع: العنوان، ومن بعد كل وحدة.
List<String> _texts(ConversationTopic t) => [
  t.title,
  for (final u in t.units) ...[
    for (final d in u.dialogue) d.translation,
    for (final p in [...u.phrases, ...u.questions]) p.translation,
  ],
];

void main() {
  const topics = ConversationCatalog.all;

  test('المواضيع الـ12 الأوائل بمعرّفاتها وترتيبها، والعدد في كل مستوى', () {
    expect([for (final t in topics.take(_ids.length)) t.id], _ids);
    expect({for (final t in topics) t.id}, hasLength(topics.length));
    expect({
      for (final code in conversationLevels)
        code: topics.where((t) => _levelsOf(t).contains(code)).length,
    }, _topicCount);
  });

  for (final topic in topics) {
    group(topic.id, () {
      test('كل مستوى: حوار، 10 جمل، 5 أسئلة', () {
        expect(topic.titleGerman.trim(), isNotEmpty);
        expect([for (final u in topic.units) u.levelCode], _levelsOf(topic));
        for (final code in _levelsOf(topic)) {
          final u = topic.unit(code);
          expect(u.dialogue.length, inInclusiveRange(6, 8), reason: code);
          expect(
            {for (final d in u.dialogue) d.speaker},
            hasLength(2),
            reason: '$code: الحوار بين زوز',
          );
          expect(u.phrases, hasLength(conversationPhraseCount), reason: code);
          expect(
            u.questions,
            hasLength(conversationQuestionCount),
            reason: code,
          );
        }
      });

      test('الألماني بلا عربي، والترجمة بالعربية بلا ألماني', () {
        for (final u in topic.units) {
          for (final (german, translation) in [
            for (final d in u.dialogue) (d.german, d.translation),
            for (final p in [...u.phrases, ...u.questions])
              (p.german, p.translation),
          ]) {
            expect(german.trim(), isNotEmpty);
            expect(isSourceText(german), isFalse, reason: german);
            expect(isSourceText(translation), isTrue, reason: german);
            expect(translation, isNot(contains(RegExp('[A-Za-z]'))));
          }
        }
      });

      for (final lang in AppLanguage.values) {
        if (lang == AppLanguage.arabic) continue;
        test('مترجم كامل: ${lang.code}', () {
          final levels = _levelsOf(topic);
          final name = levels.length == 1
              ? 'conversations_${levels.single.toLowerCase()}'
              : topic.id;
          final translations = ContentTranslations.parse([
            File('${ContentTranslations.folder(lang.code)}$name.json')
                .readAsStringSync(),
          ]);
          final missing = <String>[];
          final translated = ContentWalker((key, text) {
            final t = translations.lookup(key, text);
            if (t == null) missing.add(key);
            return t ?? text;
          }).conversation(topic);
          expect(missing, isEmpty);
          final texts = _texts(translated);
          expect(texts, hasLength(_texts(topic).length));
          for (final text in texts) {
            expect(text.trim(), isNotEmpty);
            expect(isSourceText(text), isFalse, reason: text);
          }
          // الألماني ما يتبدّلش مع الترجمة.
          for (final (i, u) in translated.units.indexed) {
            expect(
              [for (final q in u.questions) q.german],
              [for (final q in topic.units[i].questions) q.german],
            );
          }
        });
      }
    });
  }

  test('حتى جملة ولا سؤال ما يتعاود بين المواضيع والمستويات', () {
    final seen = <String>{};
    for (final t in topics) {
      for (final u in t.units) {
        for (final p in [...u.phrases, ...u.questions]) {
          expect(seen.add(p.german), isTrue, reason: '${t.id}: ${p.german}');
        }
      }
    }
  });
}
