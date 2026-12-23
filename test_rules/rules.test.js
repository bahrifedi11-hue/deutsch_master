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
  setDoc,
} from 'firebase/firestore';

let env;
const as = (uid) => env.authenticatedContext(uid).firestore();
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
    await setDoc(doc(ctx.firestore(), 'users/lina'), { language: 'ar' });
    await setDoc(doc(ctx.firestore(), 'users/lina/progress/core'), { v: 1 });
  });
});
after(() => env?.cleanup());

test('الطالب يقرا ويكتب ويحذف بياناتو', async () => {
  const db = as('lina');
  await assertSucceeds(getDoc(doc(db, 'users/lina')));
  await assertSucceeds(setDoc(doc(db, 'users/lina'), { language: 'fr' }));
  for (const part of ['core', 'vocab', 'mistakes', 'writing']) {
    await assertSucceeds(setDoc(doc(db, `users/lina/progress/${part}`), { v: 2 }));
    await assertSucceeds(getDoc(doc(db, `users/lina/progress/${part}`)));
    await assertSucceeds(deleteDoc(doc(db, `users/lina/progress/${part}`)));
  }
  await assertSucceeds(getDocs(collection(db, 'users/lina/progress')));
  await assertSucceeds(deleteDoc(doc(db, 'users/lina')));
});

for (const [name, db] of [
  ['طالب آخر', () => as('omar')],
  ['بلا حساب', guest],
]) {
  test(`${name}: ما يقراش وما يكتبش وما يحذفش`, async () => {
    for (const path of ['users/lina', 'users/lina/progress/core']) {
      await assertFails(getDoc(doc(db(), path)));
      await assertFails(setDoc(doc(db(), path), { v: 9 }));
      await assertFails(deleteDoc(doc(db(), path)));
    }
    await assertFails(getDocs(collection(db(), 'users')));
    await assertFails(getDocs(collection(db(), 'users/lina/progress')));
  });
}

test('وثيقة موش معروفة في progress: ممنوعة', async () => {
  await assertFails(setDoc(doc(as('lina'), 'users/lina/progress/other'), { v: 1 }));
});

test('الباقي الكل مقفول، حتى الترتيب (قبل المرحلة 3)', async () => {
  const db = as('lina');
  for (const path of ['leaderboards/A1_2027-W05/entries/lina', 'other/x', 'users/lina/secret/x']) {
    await assertFails(getDoc(doc(db, path)));
    await assertFails(setDoc(doc(db, path), { v: 1 }));
  }
});
