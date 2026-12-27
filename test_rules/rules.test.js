// تستات firestore.rules في المحاكي (مشروع demo-*: ما يمسّش المشروع الحقيقي).
//   cd test_rules && npm install && npm test
import { readFileSync } from 'node:fs';
import { after, before, beforeEach, test } from 'node:test';
import {
  assertFails,
  assertSucceeds,
  initializeTestEnvironment,
} from '@firebase/rules-unit-testing';
import {
  collection,
  collectionGroup,
  deleteDoc,
  doc,
  getCountFromServer,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  runTransaction,
  serverTimestamp,
  setDoc,
  where,
  writeBatch,
} from 'firebase/firestore';

let env;
const as = (uid) => env.authenticatedContext(uid).firestore();
const part = (more = {}) => ({
  schema: 1,
  data: '{}',
  updatedAt: serverTimestamp(),
  ...more,
});
const guest = () => env.unauthenticatedContext().firestore();

const rules = readFileSync(new URL('../firestore.rules', import.meta.url), 'utf8');
const load = (text) =>
  initializeTestEnvironment({
    projectId: 'demo-deutsch-master',
    firestore: { rules: text },
  });

before(async () => {
  env = await load(rules);
});
beforeEach(async () => {
  await env.clearFirestore();
  await env.withSecurityRulesDisabled(async (ctx) => {
    await setDoc(doc(ctx.firestore(), 'users/lina/progress/core'), part());
  });
});
after(() => env?.cleanup());

test('الطالب يقرا ويكتب ويحذف تقدّمو', async () => {
  const db = as('lina');
  for (const name of ['core', 'vocab', 'mistakes', 'writing']) {
    const ref = doc(db, `users/lina/progress/${name}`);
    await assertSucceeds(getDoc(ref));
    await assertSucceeds(setDoc(ref, part({ data: '{"a":1}' })));
    await assertSucceeds(deleteDoc(ref));
  }
  await assertSucceeds(getDocs(collection(db, 'users/lina/progress')));
});

for (const [name, db] of [
  ['طالب آخر', () => as('omar')],
  ['بلا حساب', guest],
]) {
  test(`${name}: ما يقراش وما يكتبش وما يحذفش`, async () => {
    const ref = doc(db(), 'users/lina/progress/core');
    await assertFails(getDoc(ref));
    await assertFails(setDoc(ref, part()));
    await assertFails(deleteDoc(ref));
    await assertFails(getDocs(collection(db(), 'users')));
    await assertFails(getDocs(collection(db(), 'users/lina/progress')));
  });
}

test('شكل غالط: ممنوع', async () => {
  const ref = doc(as('lina'), 'users/lina/progress/vocab');
  for (const bad of [
    { v: 1 },
    part({ extra: 1 }),
    part({ data: { a: 1 } }),
    part({ schema: '1' }),
    part({ schema: 0 }),
    part({ updatedAt: new Date(2020, 1, 1) }),
    part({ data: 'x'.repeat(900001) }),
  ]) {
    await assertFails(setDoc(ref, bad));
  }
  await assertSucceeds(setDoc(ref, part({ data: 'x'.repeat(900000) })));
});

test('نسخة قديمة ما تكتبش فوق شكل أحدث', async () => {
  const ref = doc(as('lina'), 'users/lina/progress/core');
  await assertSucceeds(setDoc(ref, part({ schema: 2 })));
  await assertFails(setDoc(ref, part({ schema: 1 })));
});

// ── الترتيب ──

const DAY = 86400000;
const now = Date.now();
/// الاثنين (UTC) متاع الأسبوع هذا، + [offset] أسابيع.
const monday = (offset = 0) => {
  const today = Math.floor(now / DAY);
  // 1970-01-01 كان خميس.
  const start = today - ((today + 3) % 7) + offset * 7;
  return new Date(start * DAY);
};
const id = (date) => date.toISOString().slice(0, 10);
const week = id(monday());
const verified = (uid) =>
  env.authenticatedContext(uid, { email_verified: true }).firestore();
/// XP نهار الاثنين برك: النهار هذا بدا في كل وقت من الأسبوع.
const entry = (more = {}) => ({
  name: '',
  xp: 300,
  days: [300, 0, 0, 0, 0, 0, 0],
  updatedAt: serverTimestamp(),
  ...more,
});
const slot = (db, uid = 'lina', w = week) =>
  doc(db, `leaderboards/${w}/entries/${uid}`);

test('الترتيب: الطالب يكتب ويحذف كان خانتو', async () => {
  await assertSucceeds(setDoc(slot(verified('lina')), entry()));
  await assertSucceeds(
    setDoc(slot(verified('lina')), entry({ xp: 10, days: [10, 0, 0, 0, 0, 0, 0] })),
  );
  await assertSucceeds(getDoc(slot(verified('lina'))));
  for (const db of [verified('omar'), guest()]) {
    await assertFails(setDoc(slot(db), entry()));
    await assertFails(deleteDoc(slot(db)));
    await assertFails(getDoc(slot(db)));
  }
  await assertSucceeds(deleteDoc(slot(verified('lina'))));
});

test('الترتيب: البريد لازم مؤكَّد', async () => {
  await assertFails(setDoc(slot(as('lina')), entry()));
  const db = env.authenticatedContext('lina', { email_verified: false });
  await assertFails(setDoc(slot(db.firestore()), entry()));
});

test('الترتيب: ما يفوتش 300 XP في النهار', async () => {
  const db = verified('lina');
  for (const bad of [
    entry({ xp: 301, days: [301, 0, 0, 0, 0, 0, 0] }),
    entry({ xp: 9999 }),
    entry({ xp: 299 }),
    entry({ xp: 0, days: [0, 0, 0, 0, 0, 0, 0] }),
    entry({ xp: 200, days: [300, -100, 0, 0, 0, 0, 0] }),
    entry({ xp: 1.5, days: [1.5, 0, 0, 0, 0, 0, 0] }),
    entry({ xp: '300' }),
    entry({ days: [300] }),
    entry({ days: [300, 0, 0, 0, 0, 0, 0, 0] }),
    entry({ days: { 0: 300 } }),
  ]) {
    await assertFails(setDoc(slot(db), bad));
  }
  // تحديث: نفس الحدود.
  await assertSucceeds(
    setDoc(slot(db), entry({ xp: 10, days: [10, 0, 0, 0, 0, 0, 0] })),
  );
  await assertFails(
    setDoc(slot(db), entry({ xp: 400, days: [400, 0, 0, 0, 0, 0, 0] })),
  );
});

test('الترتيب: نهار مازال ما بداش ما فيهش XP', async () => {
  const db = verified('lina');
  for (let i = 0; i < 7; i++) {
    const days = [0, 0, 0, 0, 0, 0, 0];
    days[i] = 20;
    const started = now >= monday().getTime() + i * DAY - 14 * 3600000;
    const write = setDoc(slot(db), entry({ xp: 20, days }));
    await (started ? assertSucceeds(write) : assertFails(write));
  }
  // أسبوع كامل بالحدّ الأقصى قبل نهار الأحد: ممنوع.
  if (now < monday().getTime() + 6 * DAY - 14 * 3600000) {
    await assertFails(
      setDoc(slot(db), entry({ xp: 2100, days: Array(7).fill(300) })),
    );
  }
});

test('الترتيب: الأسبوع الحالي برك', async () => {
  const db = verified('lina');
  for (const bad of [
    id(monday(-2)),
    id(monday(2)),
    id(new Date(monday().getTime() + DAY)),
    '2026-13-45',
    'A1',
    'x-y-z',
  ]) {
    await assertFails(setDoc(slot(db, 'lina', bad), entry()));
  }
});

const profile = (more = {}) => ({
  nickname: '',
  hidden: false,
  week,
  updatedAt: serverTimestamp(),
  ...more,
});

test('الترتيب: الأسماء المكتوبة مسكّرة', async () => {
  const db = verified('lina');
  for (const name of ['لينا', 'Lina_7', 'طالب 4821', 'lina@example.com', 7, null]) {
    await assertFails(setDoc(slot(db), entry({ name })));
    await assertFails(setDoc(doc(db, 'users/lina'), profile({ nickname: name })));
  }
  await assertSucceeds(setDoc(slot(db), entry()));
  await assertSucceeds(setDoc(doc(db, 'users/lina'), profile()));
});

test('الترتيب: كي تتفتح الأسماء، لا بريد ولا رابط', async (t) => {
  const open = rules.replace(/(function nicknamesOpen\(\) \{\s*return )false/, '$1true');
  if (open === rules) throw new Error('nicknamesOpen');
  const opened = await load(open);
  t.after(async () => {
    await opened.cleanup();
    // نرجّعو القواعد الحقيقية لبقية التستات.
    await (await load(rules)).cleanup();
  });
  const db = verified('lina');
  for (const name of [
    'lina@example.com',
    'example.com',
    'ab',
    ' lina',
    'lina ',
    'a'.repeat(21),
    'li\nna',
    '<b>x</b>',
    7,
    null,
  ]) {
    await assertFails(setDoc(slot(db), entry({ name })));
    await assertFails(setDoc(doc(db, 'users/lina'), profile({ nickname: name })));
  }
  for (const name of ['', 'لينا', 'سَلمى 22', 'Zoé-Müller_1', 'a'.repeat(20)]) {
    await assertSucceeds(setDoc(slot(db), entry({ name })));
    await assertSucceeds(
      setDoc(doc(db, 'users/lina'), profile({ nickname: name })),
    );
  }
});

test('الترتيب: لا حقول أخرى، والملف لصاحبو', async () => {
  const db = verified('lina');
  await assertFails(setDoc(slot(db), entry({ email: 'lina@example.com' })));
  await assertFails(setDoc(slot(db), entry({ updatedAt: new Date(2020, 1, 1) })));
  for (const more of [{ email: 'x' }, { hidden: 1 }, { week: 'x'.repeat(11) }]) {
    await assertFails(setDoc(doc(db, 'users/lina'), profile(more)));
  }
  // الملف لصاحبو برك.
  for (const other of [verified('omar'), guest()]) {
    await assertFails(getDoc(doc(other, 'users/lina')));
    await assertFails(setDoc(doc(other, 'users/lina'), profile()));
    await assertFails(deleteDoc(doc(other, 'users/lina')));
  }
  await assertSucceeds(setDoc(doc(db, 'users/lina'), profile()));
  await assertSucceeds(getDoc(doc(db, 'users/lina')));
  await assertSucceeds(deleteDoc(doc(db, 'users/lina')));
});

test('الترتيب: نفس العمليات متاع FirestoreLeaderboard (أسبوع جديد، حذف)', async () => {
  const oldWeek = id(monday(-1));
  await env.withSecurityRulesDisabled(async (ctx) => {
    const db = ctx.firestore();
    await setDoc(slot(db, 'lina', oldWeek), entry());
    await setDoc(doc(db, 'users/lina'), {
      nickname: '',
      hidden: false,
      week: oldWeek,
      updatedAt: serverTimestamp(),
    });
  });
  const db = verified('lina');
  const user = doc(db, 'users/lina');
  // publish: يقرا الملف وخانة ما فماش، ينحّي القديمة ويكتب الزوز.
  await assertSucceeds(
    runTransaction(db, async (tx) => {
      const profile = (await tx.get(user)).data();
      await tx.get(slot(db));
      tx.delete(slot(db, 'lina', profile.week));
      tx.set(slot(db), entry({ name: profile.nickname }));
      tx.set(user, { ...profile, week, updatedAt: serverTimestamp() });
    }),
  );
  // erase: قبل حذف الحساب.
  await assertSucceeds(
    runTransaction(db, async (tx) => {
      const profile = (await tx.get(user)).data();
      if (profile.week !== week) throw new Error('week');
      tx.delete(slot(db));
      tx.delete(user);
    }),
  );
  await env.withSecurityRulesDisabled(async (ctx) => {
    for (const w of [week, oldWeek]) {
      const left = await getDoc(slot(ctx.firestore(), 'lina', w));
      if (left.exists()) throw new Error(`left ${w}`);
    }
  });
});

test('الترتيب: أعلى 50 للكل، والبلاصة بـ count للحسابات', async () => {
  await env.withSecurityRulesDisabled(async (ctx) => {
    const db = ctx.firestore();
    const batch = writeBatch(db);
    for (let i = 1; i <= 60; i++) {
      batch.set(slot(db, `u${i}`), entry({ xp: i, days: [i, 0, 0, 0, 0, 0, 0] }));
    }
    await batch.commit();
  });
  const entries = (db) => collection(db, `leaderboards/${week}/entries`);
  const top = (db, n) => query(entries(db), orderBy('xp', 'desc'), limit(n));
  const page = await assertSucceeds(getDocs(top(guest(), 50)));
  if (page.size !== 50 || page.docs[0].data().xp !== 60) throw new Error('top');
  await assertFails(getDocs(top(guest(), 51)));
  await assertFails(getDocs(entries(guest())));
  await assertFails(getDocs(entries(as('lina'))));

  const ahead = (db) =>
    query(entries(db), where('xp', '>', 5), orderBy('xp', 'desc'), limit(1000));
  const count = await assertSucceeds(getCountFromServer(ahead(as('u5'))));
  if (count.data().count !== 55) throw new Error(`count ${count.data().count}`);
  await assertFails(getCountFromServer(ahead(guest())));
  await assertFails(
    getDocs(query(collectionGroup(as('u5'), 'entries'), limit(10))),
  );
});

test('عدّادات الذكاء الاصطناعي: قراءة لصاحبها، وكتابة للدوال برك', async () => {
  await env.withSecurityRulesDisabled((c) =>
    setDoc(doc(c.firestore(), 'usage/lina/days/2027-02-03'), { sentence: 20 }),
  );
  const mine = doc(as('lina'), 'usage/lina/days/2027-02-03');
  await assertSucceeds(getDoc(mine));
  await assertFails(setDoc(mine, { sentence: 0 }));
  await assertFails(deleteDoc(mine));
  await assertFails(getDoc(doc(as('omar'), 'usage/lina/days/2027-02-03')));
  for (const path of ['config/ai', 'aiTotals/2027-02-03', 'aiReports/x']) {
    await assertFails(getDoc(doc(as('lina'), path)));
    await assertFails(setDoc(doc(as('lina'), path), { enabled: true }));
  }
});

test('الباقي الكل مقفول', async () => {
  const db = as('lina');
  for (const path of [
    'users/lina/progress/other',
    'users/lina/secret/x',
    'leaderboards/A1_2027-W05/entries/lina',
    `leaderboards/${week}`,
    'other/x',
  ]) {
    await assertFails(setDoc(doc(db, path), part()));
  }
  for (const path of ['users/lina/secret/x', 'other/x']) {
    await assertFails(getDoc(doc(db, path)));
  }
});
