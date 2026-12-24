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
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  serverTimestamp,
  setDoc,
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

before(async () => {
  env = await initializeTestEnvironment({
    projectId: 'demo-deutsch-master',
    firestore: {
      rules: readFileSync(new URL('../firestore.rules', import.meta.url), 'utf8'),
    },
  });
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

test('الباقي الكل مقفول، حتى الملف والترتيب (قبل المرحلة 3)', async () => {
  const db = as('lina');
  for (const path of [
    'users/lina',
    'users/lina/progress/other',
    'users/lina/secret/x',
    'leaderboards/A1_2027-W05/entries/lina',
    'other/x',
  ]) {
    await assertFails(setDoc(doc(db, path), part()));
  }
  for (const path of ['users/lina', 'users/lina/secret/x', 'other/x']) {
    await assertFails(getDoc(doc(db, path)));
  }
});
