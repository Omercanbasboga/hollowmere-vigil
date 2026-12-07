import { test } from 'node:test';
import assert from 'node:assert/strict';
import {
  TRAITS, hasTag, tagsOf, STAT_NAMES, ALLOCATION, validPoints, statsOf, baseStatsOf, TAG_STAT,
} from '../src/rules/traits.js';
import { roll, rollCheck, DC, difficultyOf } from '../src/rules/dice.js';
import { createMemory } from '../src/rules/memory.js';
import { ENDING_IDS, ENDING_RULES, matches, resolveEnding } from '../src/rules/endings.js';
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

test('rollCheck doubles the stat and adds the tag bonus', () => {
  // 0.5 -> d20 of 11
  assert.deepEqual(rollCheck(2, 15, seq(0.5)), { d20: 11, bonus: 4, total: 15, success: true });
  assert.deepEqual(rollCheck(2, 17, seq(0.5), 2), { d20: 11, bonus: 6, total: 17, success: true });
  assert.equal(rollCheck(2, 16, seq(0.5)).success, false);
  assert.deepEqual(roll(2, 15, seq(0.5)), rollCheck(2, 15, seq(0.5)));
});

test('natural 1 always fails and natural 20 always succeeds', () => {
  assert.equal(rollCheck(5, 5, seq(0)).success, false);
  assert.equal(rollCheck(5, 5, seq(0)).d20, 1);
  assert.equal(rollCheck(0, 30, seq(0.99)).success, true);
  assert.equal(rollCheck(0, 30, seq(0.99)).d20, 20);
});

test('stats move the odds on a normal check', () => {
  const odds = (stat, dc) => {
    let wins = 0;
    for (let face = 0; face < 20; face += 1) {
      if (rollCheck(stat, dc, () => (face + 0.5) / 20).success) wins += 1;
    }
    return wins / 20;
  };
  assert.ok(Math.abs(odds(0, DC.normal) - 0.40) < 0.001);
  assert.ok(Math.abs(odds(2, DC.normal) - 0.60) < 0.001);
  assert.ok(Math.abs(odds(4, DC.normal) - 0.80) < 0.001);
});

test('difficulty words come from the DC', () => {
  assert.deepEqual(DC, { easy: 9, normal: 13, hard: 17 });
  assert.equal(difficultyOf(9), 'easy');
  assert.equal(difficultyOf(10), 'easy');
  assert.equal(difficultyOf(11), 'normal');
  assert.equal(difficultyOf(13), 'normal');
  assert.equal(difficultyOf(14), 'normal');
  assert.equal(difficultyOf(15), 'hard');
  assert.equal(difficultyOf(17), 'hard');
});

test('five stats and a three point budget', () => {
  assert.deepEqual(STAT_NAMES, ['might', 'wits', 'nerve', 'presence', 'luck']);
  assert.deepEqual(ALLOCATION, { total: 3, perStatMax: 2 });
});

test('validPoints only takes three points, at most two in one stat', () => {
  assert.ok(validPoints({ wits: 2, luck: 1 }));
  assert.ok(validPoints({ might: 1, nerve: 1, presence: 1 }));
  assert.ok(!validPoints({ wits: 2 }));
  assert.ok(!validPoints({ wits: 2, luck: 1, might: 1 }));
  assert.ok(!validPoints({ luck: 3 }));
  assert.ok(!validPoints({ wits: 2, charm: 1 }));
  assert.ok(!validPoints({ wits: 2, luck: 2, might: -1 }));
  assert.ok(!validPoints({ wits: 1.5, luck: 1.5 }));
  assert.ok(!validPoints({ wits: '2', luck: 1 }));
  assert.ok(!validPoints(undefined));
  assert.ok(!validPoints(null));
  assert.ok(!validPoints([1, 2]));
});

test('statsOf adds spent points to race and class', () => {
  assert.deepEqual(
    statsOf({ race: 'keepborn', cls: 'speaker', points: { luck: 2, might: 1 } }),
    { might: 1, wits: 0, nerve: 0, presence: 3, luck: 2 },
  );
  assert.deepEqual(
    baseStatsOf({ race: 'keepborn', cls: 'speaker', points: { luck: 2, might: 1 } }),
    { might: 0, wits: 0, nerve: 0, presence: 3, luck: 0 },
  );
  // No points yet is fine, for fixtures and the creation panel.
  assert.deepEqual(statsOf({ race: 'barrowkin', cls: 'blade' }), { might: 3, wits: 0, nerve: 0, presence: 0, luck: 0 });
});

test('no race or class gives luck', () => {
  for (const race of RACES) {
    for (const cls of CLASSES) assert.equal(baseStatsOf({ race, cls }).luck, 0, `${race} ${cls}`);
  }
});

test('every tag bonus points at a real stat and a real tag', () => {
  const allTags = new Set(Object.values(TRAITS).flatMap((t) => [...t.tags, ...t.weakTags]));
  assert.deepEqual(TAG_STAT, {
    force: 'might', fighter: 'might', read_wards: 'wits', mend_wards: 'wits', sense_wards: 'wits',
    persuade: 'presence', sense_lie: 'presence', speak_creatures: 'presence', villagers_trust: 'presence',
    sneak: 'nerve', water_breath: 'nerve', stoneskin: 'might',
  });
  for (const [tag, stat] of Object.entries(TAG_STAT)) {
    assert.ok(allTags.has(tag), tag);
    assert.ok(STAT_NAMES.includes(stat), stat);
    assert.notEqual(stat, 'luck');
  }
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
  assert.deepEqual(ENDING_IDS, [...new Set(ENDING_RULES.map((r) => r.id))]);
  assert.equal(new Set(ENDING_RULES.map((r) => r.priority)).size, 12);
  for (const r of ENDING_RULES) {
    assert.ok(Object.keys(r.when).length >= 2, r.id);
  }
});

test('a second rule for an ending shares its priority', () => {
  const first = new Map();
  for (const r of ENDING_RULES) {
    if (!first.has(r.id)) first.set(r.id, r.priority);
    assert.equal(r.priority, first.get(r.id), r.id);
  }
});

// Fortune stands in for one condition of three endings; the other conditions still hold.
test('fortune 2 stands in for ward_strength in ending_05 and ending_09', () => {
  const self = { act3_choice: 'renew', offering: 'self', truth: 2, ward_strength: 0 };
  assert.notEqual(resolveEnding({ ...self, fortune: 1 }), 'ending_05');
  assert.equal(resolveEnding({ ...self, fortune: 2 }), 'ending_05');
  assert.notEqual(resolveEnding({ ...self, fortune: 2, truth: 1 }), 'ending_05');
  assert.notEqual(resolveEnding({ ...self, fortune: 2, offering: 'pilgrim' }), 'ending_05');

  const bell = { act3_choice: 'abandon', village_trust: 2, ward_strength: 1 };
  assert.notEqual(resolveEnding({ ...bell, fortune: 1 }), 'ending_09');
  assert.equal(resolveEnding({ ...bell, fortune: 2 }), 'ending_09');
  assert.notEqual(resolveEnding({ ...bell, fortune: 3, village_trust: 1 }), 'ending_09');
});

test('fortune 2 stands in for pip_trust in ending_11', () => {
  const lullaby = { act3_choice: 'break', names_known: 4, echoes: 2, fate_pip: 'with', pip_trust: 0 };
  assert.notEqual(resolveEnding({ ...lullaby, fortune: 1 }), 'ending_11');
  assert.equal(resolveEnding({ ...lullaby, fortune: 2 }), 'ending_11');
  assert.notEqual(resolveEnding({ ...lullaby, fortune: 2, fate_pip: 'village' }), 'ending_11');
  assert.notEqual(resolveEnding({ ...lullaby, fortune: 2, echoes: 1 }), 'ending_11');
  assert.notEqual(resolveEnding({ ...lullaby, fortune: 2, names_known: 5 }), 'ending_11');
});

test('fortune opens no ending on its own', () => {
  for (const act3_choice of ['renew', 'break', 'abandon', 'none']) {
    assert.equal(resolveEnding({ act3_choice, fortune: 9 }), 'ending_01');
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
  for (const vars of [{}, { ward_strength: 'x' }, { act3_choice: 'break', names_known: 'x' }, { a: 1 }, null, undefined]) {
    assert.ok(ids.has(resolveEnding(vars)));
  }
});

const REACH = {
  ending_12: { act3_choice: 'wake', echoes: 3, names_known: 5 },
  ending_10: { act3_choice: 'taken', fate_corran: 'betrayer', fate_reeve: 'ruling', corran_trust: -1 },
  ending_08: { act3_choice: 'rename', names_known: 6, truth: 3 },
  ending_07: { act3_choice: 'break', names_known: 5, creatures_slain: 2 },
  ending_11: { act3_choice: 'break', names_known: 4, echoes: 2, fate_pip: 'with', pip_trust: 3 },
  ending_06: { act3_choice: 'break', names_known: 0, kin: true, creatures_slain: 1, truth: 2 },
  ending_03: { act3_choice: 'renew', offering: 'ilse', ilse_trust: 3, ilse_voice: true, names_known: 3 },
  ending_04: { act3_choice: 'renew', offering: 'corran', corran_trust: 2, fate_pip: 'village' },
  ending_02: { act3_choice: 'renew', offering: 'pip', fate_reeve: 'ruling', spoils: 2 },
  ending_05: { act3_choice: 'renew', offering: 'self', truth: 2, ward_strength: 3 },
  ending_09: { act3_choice: 'abandon', village_trust: 2, ward_strength: 2 },
  ending_01: { act3_choice: 'renew', offering: 'pilgrim', dungeon: 'vault' },
};

test('every ending is reachable from its sketch state', () => {
  assert.deepEqual(Object.keys(REACH).sort(), [...ENDING_IDS].sort());
  for (const [id, vars] of Object.entries(REACH)) {
    assert.equal(resolveEnding(vars), id);
  }
});

test('the fallback matches every state, including empty and random vars', () => {
  const fallback = ENDING_RULES.find((r) => r.id === 'ending_01');
  const states = [{}, { act3_choice: 'break' }, { act3_choice: 'renew', offering: 'pip' },
    { act3_choice: 'wake', echoes: 0, names_known: 1 }, { x: 1, y: 'z' }];
  for (const vars of states) {
    const all = Object.entries(fallback.when).every(([k, c]) => c.in.includes(vars[k]));
    assert.ok(all, JSON.stringify(vars));
  }
  assert.equal(resolveEnding({}), 'ending_01');
  assert.equal(resolveEnding({ act3_choice: 'renew', offering: 'pip' }), 'ending_01');
  assert.equal(resolveEnding({ act3_choice: 'break' }), 'ending_01');
});

test('when two rules match, the higher priority wins', () => {
  // Matches both ending_07 (80) and ending_06 (70).
  const vars = { act3_choice: 'break', names_known: 5, creatures_slain: 1, kin: true, truth: 2 };
  const byId = Object.fromEntries(ENDING_RULES.map((r) => [r.id, r]));
  const fits = (r) => Object.entries(r.when).every(([k, c]) => matches(c, vars[k]));
  assert.ok(fits(byId.ending_07) && fits(byId.ending_06));
  assert.ok(byId.ending_07.priority > byId.ending_06.priority);
  assert.equal(resolveEnding(vars), 'ending_07');
});

test('ending_10 needs Corran distrust and ending_03 needs three names', () => {
  assert.notEqual(resolveEnding({ ...REACH.ending_10, corran_trust: 0 }), 'ending_10');
  assert.notEqual(resolveEnding({ ...REACH.ending_03, names_known: 2 }), 'ending_03');
});

test('resolveEnding throws and names the vars when no rule matches', () => {
  assert.throws(() => resolveEnding({ act3_choice: 5 }), /no ending matches vars.*"act3_choice":5/);
});

test('a missing var fails range conditions instead of passing them', () => {
  assert.equal(resolveEnding({ act3_choice: 'break', creatures_slain: 0 }), 'ending_01');
  assert.equal(resolveEnding({ act3_choice: 'abandon', village_trust: 5 }), 'ending_01');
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
