// المعارك بين الطلبة: تستات firestore.rules في المحاكي. مشروع demo آخر باش
// تخدم مع rules.test.js في نفس الوقت بلا ما يتلخبطو.
import { readFileSync } from 'node:fs';
import { after, before, beforeEach, test } from 'node:test';
import {
  assertFails,
  assertSucceeds,
  initializeTestEnvironment,
} from '@firebase/rules-unit-testing';
import {
  collection,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  limit,
  orderBy,
  query,
  serverTimestamp,
  setDoc,
  setLogLevel,
  Timestamp,
  updateDoc,
  where,
  writeBatch,
} from 'firebase/firestore';

setLogLevel('silent');
const rules = readFileSync(new URL('../firestore.rules', import.meta.url), 'utf8');

let env;
before(async () => {
  env = await initializeTestEnvironment({
    projectId: 'demo-deutsch-battles',
    firestore: { rules },
  });
});
beforeEach(() => env.clearFirestore());
after(() => env?.cleanup());

const as = (uid) =>
  env.authenticatedContext(uid, { email_verified: true }).firestore();
const unverified = (uid) => env.authenticatedContext(uid).firestore();
const guest = () => env.unauthenticatedContext().firestore();

const CODE = 'ABCD2345';
const SET = 'a1-battle-06';
const ref = (db, code = CODE) => doc(db, `battles/${code}`);
const ago = (seconds) => Timestamp.fromMillis(Date.now() - seconds * 1000);
const DAY = 86400;

const battle = (more = {}) => ({
  level: 'A1',
  quarter: 2,
  set: SET,
  order: [3, 1, 0, 2, 9, 8, 7, 6, 5, 4],
  open: false,
  host: 'lina',
  guest: '',
  createdAt: serverTimestamp(),
  hostStartedAt: null,
  guestStartedAt: null,
  hostScore: null,
  guestScore: null,
  ghost: null,
  ...more,
});

/// معركة موجودة من قبل (بلا قواعد).
const seed = (more = {}, code = CODE) =>
  env.withSecurityRulesDisabled((ctx) =>
    setDoc(ref(ctx.firestore(), code), battle({ createdAt: ago(60), ...more })),
  );
const read = async (code = CODE) => {
  let data;
  await env.withSecurityRulesDisabled(async (ctx) => {
    data = (await getDoc(ref(ctx.firestore(), code))).data();
  });
  return data;
};

const keyOf = (set) =>
  rules.match(new RegExp(`'${set}': '([0-9,]+)'`))[1].split(',').map(Number);
/// أجوبة فيها [n] صحاح، والبقية غالطة.
const answers = (n, set = SET) =>
  keyOf(set).map((k, i) => (i < n ? k : (k + 1) % 4));
const score = (correct, ms) => ({
  points:
    correct * 10 + (correct < 6 ? 0 : ms <= 60000 ? 20 : ms <= 100000 ? 10 : 0),
  correct,
  ms,
});

/// نفس الكتابة متاع FirestoreBattles.finish.
const finish = (db, uid, { side = 'host', sent, result, code = CODE, stamp }) => {
  const batch = writeBatch(db);
  if (sent !== null) {
    batch.set(doc(db, `users/${uid}/battle/answers`), {
      battle: code,
      answers: sent,
      updatedAt: stamp ?? serverTimestamp(),
    });
  }
  batch.update(ref(db, code), { [`${side}Score`]: result });
  return batch.commit();
};

test('معركة كاملة: إنشاء، دخول بالرمز، بداية ونتيجة للزوز', async () => {
  const [lina, omar] = [as('lina'), as('omar')];
  await assertSucceeds(setDoc(ref(lina), battle()));
  await assertSucceeds(updateDoc(ref(lina), { hostStartedAt: serverTimestamp() }));
  await assertSucceeds(
    finish(lina, 'lina', { sent: answers(8), result: score(8, 40000) }),
  );
  await assertSucceeds(getDoc(ref(omar)));
  await assertSucceeds(updateDoc(ref(omar), { guest: 'omar' }));
  await assertSucceeds(updateDoc(ref(omar), { guestStartedAt: serverTimestamp() }));
  await assertSucceeds(
    finish(omar, 'omar', { side: 'guest', sent: answers(10), result: score(10, 70000) }),
  );
  const end = await read();
  if (end.hostScore.points !== 100 || end.guestScore.points !== 110) {
    throw new Error(JSON.stringify(end));
  }
});

test('كل مستوى عندو مفاتيحو، وكل مجموعة 10 أجوبة', async () => {
  for (const level of ['A1', 'A2', 'B1', 'B2', 'C1']) {
    for (let n = 1; n <= 20; n++) {
      const key = keyOf(`${level.toLowerCase()}-battle-${`${n}`.padStart(2, '0')}`);
      if (key.length !== 10 || key.some((k) => !(k >= 0 && k < 4))) {
        throw new Error(`${level} ${n}`);
      }
    }
    const set = `${level.toLowerCase()}-battle-20`;
    const code = `${level}CD2345`.replace('1', '3');
    const db = as('lina');
    await assertSucceeds(setDoc(ref(db, code), battle({ level, set, quarter: 4 })));
    await assertSucceeds(
      updateDoc(ref(db, code), { hostStartedAt: serverTimestamp() }),
    );
    await assertSucceeds(
      finish(db, 'lina', { code, sent: answers(10, set), result: score(10, 30000) }),
    );
  }
});

test('الإنشاء: حساب مؤكَّد، وشكل صحيح برك', async () => {
  await assertFails(setDoc(ref(guest()), battle()));
  await assertFails(setDoc(ref(unverified('lina')), battle()));
  const db = as('lina');
  for (const code of ['abcd2345', 'ABCD234', 'ABCD23456', 'ABCD1234', 'ABCDO234']) {
    await assertFails(setDoc(ref(db, code), battle()));
  }
  const missing = battle();
  delete missing.ghost;
  for (const bad of [
    missing,
    battle({ host: 'omar' }),
    battle({ guest: 'omar' }),
    battle({ name: 'Lina' }),
    battle({ createdAt: ago(60) }),
    battle({ level: 'C1' }),
    battle({ level: 'A2' }),
    battle({ set: 'a1-battle-21' }),
    battle({ quarter: 1 }),
    battle({ quarter: '2' }),
    battle({ order: [0, 1, 2, 3, 4, 5, 6, 7, 8, 8] }),
    battle({ order: [0, 1, 2] }),
    battle({ open: 1 }),
    battle({ hostStartedAt: serverTimestamp() }),
    battle({ hostScore: score(10, 1000) }),
    battle({ guestScore: score(0, 1000) }),
  ]) {
    await assertFails(setDoc(ref(db), bad));
  }
  for (const [n, quarter] of [['01', 1], ['05', 1], ['08', 2], ['16', 4]]) {
    await assertSucceeds(
      setDoc(ref(db, `ABCD23${n.replace(/[01]/g, '9')}`), battle({ set: `a1-battle-${n}`, quarter })),
    );
  }
});

test('الأسئلة والترتيب ما يتبدّلوش بعد الإنشاء', async () => {
  await seed({ guest: 'omar' });
  for (const uid of ['lina', 'omar', 'sami']) {
    for (const change of [
      { set: 'a1-battle-07' },
      { order: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] },
      { quarter: 1 },
      { open: true },
      { createdAt: serverTimestamp() },
      { host: 'sami' },
      { guest: 'sami' },
      { guest: '' },
      { extra: 1 },
    ]) {
      await assertFails(updateDoc(ref(as(uid)), change));
    }
    await assertFails(setDoc(ref(as(uid)), battle()));
  }
});

test('الدخول: مرّة وحدة، موش صاحبها، وقبل 7 أيام', async () => {
  await seed();
  await assertFails(updateDoc(ref(as('lina')), { guest: 'lina' }));
  await assertFails(updateDoc(ref(as('omar')), { guest: 'sami' }));
  await assertFails(updateDoc(ref(unverified('omar')), { guest: 'omar' }));
  await assertFails(updateDoc(ref(guest()), { guest: 'omar' }));
  await assertFails(
    updateDoc(ref(as('omar')), { guest: 'omar', guestScore: score(10, 1000) }),
  );
  await assertSucceeds(updateDoc(ref(as('omar')), { guest: 'omar' }));
  await assertFails(updateDoc(ref(as('sami')), { guest: 'sami' }));
  await seed({ createdAt: ago(7 * DAY + 60) });
  await assertFails(updateDoc(ref(as('omar')), { guest: 'omar' }));
  await assertFails(updateDoc(ref(as('lina')), { hostStartedAt: serverTimestamp() }));
});

test('البداية: مرّة وحدة، بوقت الخادم، وكل واحد لروحو', async () => {
  await seed({ guest: 'omar' });
  const lina = as('lina');
  await assertFails(updateDoc(ref(lina), { hostStartedAt: ago(-60) }));
  await assertFails(updateDoc(ref(lina), { guestStartedAt: serverTimestamp() }));
  await assertFails(updateDoc(ref(as('sami')), { hostStartedAt: serverTimestamp() }));
  await assertSucceeds(updateDoc(ref(lina), { hostStartedAt: serverTimestamp() }));
  await assertFails(updateDoc(ref(lina), { hostStartedAt: serverTimestamp() }));
  await assertFails(updateDoc(ref(lina), { hostStartedAt: null }));
});

test('النتيجة: القواعد تصحّح الأجوبة', async () => {
  const db = as('lina');
  await seed({ hostStartedAt: ago(50) });
  for (const bad of [
    { sent: answers(5), result: score(10, 40000) },
    { sent: answers(8), result: { ...score(8, 40000), points: 120 } },
    { sent: answers(8), result: { ...score(8, 40000), points: 80 } },
    { sent: answers(8), result: { ...score(8, 40000), extra: 1 } },
    { sent: answers(8), result: { points: 100, correct: 8 } },
    { sent: answers(8).slice(1), result: score(8, 40000) },
    { sent: null, result: score(8, 40000) },
    { sent: answers(8), result: score(8, 40000), stamp: ago(5) },
    { sent: answers(8), result: null },
  ]) {
    await assertFails(finish(db, 'lina', bad));
  }
  // أجوبة معركة أخرى.
  const batch = writeBatch(db);
  batch.set(doc(db, 'users/lina/battle/answers'), {
    battle: 'XXXX2345',
    answers: answers(8),
    updatedAt: serverTimestamp(),
  });
  batch.update(ref(db), { hostScore: score(8, 40000) });
  await assertFails(batch.commit());
  // طالب آخر باسمها.
  await assertFails(
    finish(as('omar'), 'omar', { sent: answers(8), result: score(8, 40000) }),
  );
  // بلا جواب = -1.
  const partial = answers(4).map((a, i) => (i < 4 ? a : -1));
  await assertSucceeds(finish(db, 'lina', { sent: partial, result: score(4, 40000) }));
});

test('النتيجة ما تتبدّلش بعد ما تتبعث', async () => {
  const db = as('lina');
  await seed({ hostStartedAt: ago(50), hostScore: score(3, 40000) });
  await assertFails(finish(db, 'lina', { sent: answers(10), result: score(10, 40000) }));
  await assertFails(updateDoc(ref(db), { hostScore: null }));
  await assertFails(deleteDoc(ref(db)));
  await assertFails(updateDoc(ref(db), { hostStartedAt: serverTimestamp() }));
});

test('الوقت: من الخادم، بـ15 ثانية تسامح و3 دقايق على الأكثر', async () => {
  const db = as('lina');
  // بلا بداية.
  await seed();
  await assertFails(finish(db, 'lina', { sent: answers(8), result: score(8, 40000) }));
  // 90 ثانية على الخادم، ويقول 50: كذب.
  await seed({ hostStartedAt: ago(90) });
  await assertFails(finish(db, 'lina', { sent: answers(8), result: score(8, 50000) }));
  await assertFails(finish(db, 'lina', { sent: answers(8), result: score(8, -1) }));
  await assertFails(finish(db, 'lina', { sent: answers(8), result: score(8, 80000.5) }));
  await assertSucceeds(finish(db, 'lina', { sent: answers(8), result: score(8, 85000) }));
  // 3 دقايق فاتو.
  await seed({ hostStartedAt: ago(185) });
  await assertFails(finish(db, 'lina', { sent: answers(8), result: score(8, 180000) }));
  await seed({ hostStartedAt: ago(170) });
  await assertSucceeds(finish(db, 'lina', { sent: answers(8), result: score(8, 165000) }));
});

test('الأجوبة: لصاحبها برك', async () => {
  const path = 'users/lina/battle/answers';
  const data = { battle: CODE, answers: answers(3), updatedAt: serverTimestamp() };
  await assertSucceeds(setDoc(doc(as('lina'), path), data));
  for (const db of [as('omar'), guest()]) {
    await assertFails(getDoc(doc(db, path)));
    await assertFails(setDoc(doc(db, path), data));
    await assertFails(deleteDoc(doc(db, path)));
  }
  await assertFails(setDoc(doc(as('lina'), path), { ...data, note: 'x' }));
  await assertFails(setDoc(doc(as('lina'), 'users/lina/battle/other'), data));
  await assertSucceeds(getDoc(doc(as('lina'), path)));
  await assertSucceeds(deleteDoc(doc(as('lina'), path)));
});

test('النتيجة المسجّلة: منقولة صحيحة من معركة عشوائية برك', async () => {
  const done = score(7, 50000);
  const from = 'GHST2345';
  await seed({ open: true, host: 'omar', hostStartedAt: ago(50), hostScore: done }, from);
  await seed({ host: 'omar', hostStartedAt: ago(50), hostScore: done }, 'PRVT2345');
  const ghost = { battle: from, uid: 'omar', score: done };
  const db = as('lina');
  for (const bad of [
    battle({ open: true, ghost: { ...ghost, score: score(1, 50000) } }),
    battle({ open: true, ghost: { ...ghost, uid: 'sami' } }),
    battle({ open: true, ghost: { ...ghost, battle: 'NNNN2345' } }),
    battle({ open: true, ghost: { ...ghost, battle: 'PRVT2345' } }),
    battle({ open: true, ghost: { ...ghost, name: 'x' } }),
    battle({ open: true, ghost: { ...ghost, uid: '', score: null } }),
    battle({ open: false, ghost }),
    battle({ open: true, ghost, order: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9] }),
    battle({ open: true, ghost, set: 'a1-battle-07' }),
  ]) {
    await assertFails(setDoc(ref(db), bad));
  }
  await assertFails(setDoc(ref(as('omar')), battle({ host: 'omar', open: true, ghost })));
  await assertSucceeds(setDoc(ref(db), battle({ open: true, ghost })));
});

test('القوائم: معاركو، والعشوائية بحدّ 20', async () => {
  await seed({ guest: 'omar' });
  await seed({ open: true, host: 'sami' }, 'PQQL2345');
  const all = (db) => collection(db, 'battles');
  const mine = (uid, side) =>
    query(all(as(uid)), where(side, '==', uid), orderBy('createdAt', 'desc'), limit(20));
  for (const [uid, side] of [['lina', 'host'], ['omar', 'guest']]) {
    const page = await assertSucceeds(getDocs(mine(uid, side)));
    if (page.size !== 1) throw new Error(`${uid} ${page.size}`);
  }
  await assertSucceeds(
    getDocs(query(all(unverified('lina')), where('host', '==', 'lina'), limit(100))),
  );
  await assertSucceeds(
    getDocs(query(all(as('lina')), where('ghost.uid', '==', 'lina'), limit(100))),
  );
  const pool = (db, n) =>
    query(
      all(db),
      where('open', '==', true),
      where('level', '==', 'A1'),
      where('quarter', '==', 2),
      orderBy('createdAt', 'desc'),
      limit(n),
    );
  const found = await assertSucceeds(getDocs(pool(as('omar'), 20)));
  if (found.size !== 1) throw new Error(`pool ${found.size}`);
  await assertFails(getDocs(pool(as('omar'), 21)));
  await assertFails(getDocs(pool(guest(), 20)));
  await assertFails(getDocs(pool(unverified('omar'), 20)));
  // معارك الأصحاب ما تتشافش في القوائم.
  await assertFails(getDocs(query(all(as('sami')), limit(5))));
  await assertFails(
    getDocs(query(all(as('sami')), where('host', '==', 'lina'), limit(5))),
  );
  await assertFails(getDoc(ref(guest())));
  await assertFails(getDoc(ref(unverified('sami'))));
});

test('حذف الحساب: المعرّف يتنحّى ونتيجة الخصم تقعد', async () => {
  const done = score(7, 50000);
  await seed({
    open: true,
    guest: 'omar',
    hostScore: done,
    guestScore: done,
    ghost: { battle: 'GHST2345', uid: 'sami', score: done },
  });
  await assertFails(updateDoc(ref(as('omar')), { host: 'deleted' }));
  await assertFails(updateDoc(ref(as('omar')), { 'ghost.uid': 'deleted' }));
  await assertFails(updateDoc(ref(as('sami')), { 'ghost.uid': 'lina' }));
  await assertFails(
    updateDoc(ref(as('sami')), { 'ghost.uid': 'deleted', 'ghost.score.points': 0 }),
  );
  await assertFails(updateDoc(ref(as('lina')), { host: 'deleted', hostScore: null }));
  await assertSucceeds(updateDoc(ref(unverified('lina')), { host: 'deleted' }));
  await assertSucceeds(updateDoc(ref(as('omar')), { guest: 'deleted' }));
  await assertSucceeds(updateDoc(ref(as('sami')), { 'ghost.uid': 'deleted' }));
  const end = await read();
  if (
    [end.host, end.guest, end.ghost.uid].some((u) => u !== 'deleted') ||
    end.hostScore.points !== done.points
  ) {
    throw new Error(JSON.stringify(end));
  }
});

test('التنظيف: بعد 30 يوم، والأطراف برك', async () => {
  await seed({ guest: 'omar', createdAt: ago(29 * DAY) });
  await assertFails(deleteDoc(ref(as('lina'))));
  await seed({ guest: 'omar', createdAt: ago(31 * DAY) });
  await assertFails(deleteDoc(ref(as('sami'))));
  await assertFails(deleteDoc(ref(guest())));
  await assertSucceeds(deleteDoc(ref(as('omar'))));
});
