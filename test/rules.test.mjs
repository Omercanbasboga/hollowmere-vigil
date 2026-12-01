import { test } from 'node:test';
import assert from 'node:assert/strict';
import { TRAITS, hasTag, tagsOf } from '../src/rules/traits.js';
import { roll } from '../src/rules/dice.js';
import { createMemory } from '../src/rules/memory.js';
import { ENDING_RULES, resolveEnding } from '../src/rules/endings.js';
import en from '../src/text/en.js';

const RACES = ['keepborn', 'fenfolk', 'ashen', 'barrowkin', 'hollowtouched'];
const CLASSES = ['blade', 'rite', 'shadow', 'speaker', 'mender'];

function fakeStorage(initial = {}) {
  const data = { ...initial };
  return {
    data,
    getItem: (k) => (k in data ? data[k] : null),
    setItem: (k, v) => { data[k] = String(v); },
    removeItem: (k) => { delete data[k]; },
  };
}

test('every race and class has copy and tags', () => {
  for (const id of [...RACES, ...CLASSES]) {
    const t = TRAITS[id];
    assert.ok(t, id);
    assert.ok(t.strength && t.weakness, id);
    assert.ok(t.tags.length >= 1, id);
    assert.ok(en[t.strength], `${id} strength copy`);
    assert.ok(en[t.weakness], `${id} weakness copy`);
  }
});

test('hasTag reads strength and weakness tags', () => {
  const c = { race: 'ashen', cls: 'blade' };
  assert.ok(hasTag(c, 'force'));
  assert.ok(hasTag(c, 'sense_wards'));
  assert.ok(hasTag(c, 'fire_weak'));
  assert.ok(!hasTag(c, 'heal'));
});

test('spilled blood costs a mender their healing', () => {
  const mender = { race: 'keepborn', cls: 'mender' };
  assert.ok(hasTag(mender, 'can_revive'));
  const stained = { ...mender, blood_spilled: true };
  assert.ok(!hasTag(stained, 'can_revive'));
  assert.ok(!hasTag(stained, 'heal'));
  assert.ok(hasTag(stained, 'bloodoath'));
});

test('barrowkin cannot sneak but shadow keeps its other tags', () => {
  const c = { race: 'barrowkin', cls: 'shadow' };
  assert.ok(!hasTag(c, 'sneak'));
  assert.ok(hasTag(c, 'steal'));
  assert.ok(hasTag(c, 'hidden_paths'));
  assert.ok(tagsOf(c).includes('cannot_hide'));
});

test('unknown race or class throws', () => {
  assert.throws(() => hasTag({ race: 'elf', cls: 'blade' }, 'force'));
  assert.throws(() => tagsOf({ race: 'ashen', cls: 'bard' }));
});

function seq(...values) {
  let i = 0;
  return () => values[i++ % values.length];
}

test('roll adds the stat to the d20', () => {
  // 0.5 -> d20 of 11
  const r = roll(3, 14, seq(0.5));
  assert.deepEqual(r, { d20: 11, total: 14, success: true });
  assert.equal(roll(2, 14, seq(0.5)).success, false);
});

test('natural 1 always fails and natural 20 always succeeds', () => {
  assert.equal(roll(30, 5, seq(0)).success, false);
  assert.equal(roll(30, 5, seq(0)).d20, 1);
  assert.equal(roll(-30, 50, seq(0.99)).success, true);
  assert.equal(roll(-30, 50, seq(0.99)).d20, 20);
});

test('fresh memory is empty', () => {
  const m = createMemory(fakeStorage());
  assert.equal(m.runs, 0);
  assert.equal(m.endings.size, 0);
  assert.equal(m.remembers('anything'), false);
});

test('recordRun persists across a new createMemory', () => {
  const s = fakeStorage();
  const m = createMemory(s);
  m.recordRun({ ending: 'ending_03', secrets: ['bell'], fates: { miller: 'dead' } });
  assert.equal(m.runs, 1);
  assert.ok(m.remembers('ending_03'));
  assert.ok(m.remembers('bell'));
  assert.ok(m.remembers('miller'));
  const again = createMemory(s);
  assert.equal(again.runs, 1);
  assert.ok(again.endings.has('ending_03'));
  assert.ok(again.secrets.has('bell'));
  assert.equal(again.fates.miller, 'dead');
});

test('reset clears memory', () => {
  const s = fakeStorage();
  const m = createMemory(s);
  m.recordRun({ ending: 'ending_01', secrets: [], fates: {} });
  m.reset();
  assert.equal(m.runs, 0);
  assert.equal(createMemory(s).runs, 0);
});

test('storage that throws never breaks memory', () => {
  const bad = {
    getItem() { throw new Error('no'); },
    setItem() { throw new Error('no'); },
    removeItem() { throw new Error('no'); },
  };
  const m = createMemory(bad);
  assert.equal(m.runs, 0);
  m.recordRun({ ending: 'ending_01', secrets: ['a'], fates: {} });
  assert.equal(m.runs, 1);
  m.reset();
  assert.equal(createMemory(null).runs, 0);
});

test('corrupted saves give empty memory', () => {
  for (const junk of ['{nope', 'null', '[1]', '{"runs":"x","endings":5}']) {
    const m = createMemory(fakeStorage({ 'vigil-memory-v2': junk }));
    assert.equal(m.runs, 0);
    assert.equal(m.endings.size, 0);
  }
});

test('legacy save key is removed', () => {
  const s = fakeStorage({ 'hollowmere-vigil-save': '{"old":1}' });
  createMemory(s);
  assert.equal('hollowmere-vigil-save' in s.data, false);
});

test('ending rules: 12 unique ids, each with two or more conditions', () => {
  assert.equal(new Set(ENDING_RULES.map((r) => r.id)).size, 12);
  assert.equal(new Set(ENDING_RULES.map((r) => r.priority)).size, 12);
  for (const r of ENDING_RULES) {
    assert.ok(Object.keys(r.when).length >= 2, r.id);
  }
});

test('resolveEnding picks the highest priority match', () => {
  const top = [...ENDING_RULES].sort((a, b) => b.priority - a.priority)[0];
  const vars = {};
  for (const [k, c] of Object.entries(top.when)) {
    vars[k] = c && typeof c === 'object'
      ? (c.in ? c.in[0] : (c.min ?? c.max))
      : c;
  }
  assert.equal(resolveEnding(vars), top.id);
});

test('resolveEnding is total', () => {
  const ids = new Set(ENDING_RULES.map((r) => r.id));
  for (const vars of [{}, { ward_strength: 'x' }, { act3_choice: 5 }, { a: 1 }, null, undefined]) {
    assert.ok(ids.has(resolveEnding(vars)));
  }
});

test('resolveEnding supports exact, range and in conditions', () => {
  assert.equal(resolveEnding({ act3_choice: 'seal', ward_strength: 9 }), 'ending_01');
  assert.equal(resolveEnding({ act3_choice: 'seal', ward_strength: 5 }), 'ending_02');
  assert.equal(resolveEnding({ act3_choice: 'burn', blood_spilled: false }), 'ending_05');
  assert.equal(resolveEnding({ act3_choice: 'bargain', blood_spilled: true, trust: 0 }), 'ending_07');
  assert.equal(resolveEnding({ act3_choice: 'flee', ward_strength: 0 }), 'ending_09');
  assert.equal(resolveEnding({}), 'ending_12');
});

test('a throwing localStorage getter does not break createMemory', () => {
  const had = Object.getOwnPropertyDescriptor(globalThis, 'localStorage');
  Object.defineProperty(globalThis, 'localStorage', {
    configurable: true,
    get() { throw new Error('SecurityError'); },
  });
  try {
    const m = createMemory();
    assert.equal(m.runs, 0);
    m.recordRun({ ending: 'ending_01' });
    assert.equal(m.runs, 1);
  } finally {
    if (had) Object.defineProperty(globalThis, 'localStorage', had);
    else delete globalThis.localStorage;
  }
});
