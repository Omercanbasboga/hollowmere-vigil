import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, readdirSync } from 'node:fs';
import { createSettings, sanitize, DEFAULTS } from '../src/settings.js';
import { persistRun, usableSave, viewFrom, savedRun } from '../src/save.js';
import { charsShown, revealDuration } from '../src/ui/reveal.js';
import { galleryCards, runsLine } from '../src/ui/gallery.js';
import { createMemory } from '../src/rules/memory.js';
import { ENDING_RULES } from '../src/rules/endings.js';
import { SOUND_NAMES } from '../src/audio.js';

const blank = () => {
  const data = new Map();
  return { getItem: (k) => data.get(k) ?? null, setItem: (k, v) => data.set(k, v), removeItem: (k) => data.delete(k), data };
};

test('settings fall back to defaults for anything unreadable', () => {
  assert.deepEqual(sanitize(null), DEFAULTS);
  assert.deepEqual(sanitize({ volume: 'loud', music: 'jazz', speed: 'warp', sound: 'yes' }), DEFAULTS);
  assert.equal(sanitize({ volume: 250 }).volume, 100);
  assert.equal(sanitize({ volume: -5 }).volume, 0);
  assert.equal(sanitize({ speed: 'slow', music: 'theme', sound: false }).speed, 'slow');
});

test('settings persist and survive storage that throws', () => {
  const storage = blank();
  const a = createSettings(storage);
  a.update({ speed: 'slow', volume: 30 });
  const b = createSettings(storage);
  assert.equal(b.values.speed, 'slow');
  assert.equal(b.values.volume, 30);

  const broken = { getItem() { throw new Error('blocked'); }, setItem() { throw new Error('blocked'); } };
  const c = createSettings(broken);
  assert.deepEqual(c.values, DEFAULTS);
  let seen = null;
  c.onChange((v) => { seen = v; });
  c.update({ sound: false });
  assert.equal(seen.sound, false);
});

test('the old game\'s settings key is removed', () => {
  const storage = blank();
  storage.setItem('hollowmere-vigil-settings', '{"volume":10}');
  createSettings(storage);
  assert.equal(storage.data.has('hollowmere-vigil-settings'), false);
});

test('a save carries the banner and portrait state, and a finished run clears it', () => {
  let saved = null;
  const store = { write: (text) => { saved = text; }, clear: () => { saved = null; } };
  const game = { saveState: () => JSON.stringify({ story: '{}', character: { name: 'Wren', race: 'ashen', cls: 'rite', points: { wits: 2, luck: 1 } }, secrets: [] }) };
  const view = { bg: 'courtyard', player: 'wounded', other: { who: 'pip', state: 'calm' } };
  persistRun(game, { choices: [] }, store, view);
  const data = JSON.parse(saved);
  assert.ok(usableSave(data));
  assert.deepEqual(viewFrom(data), view);
  persistRun(game, { ending: 'ending_01' }, store, view);
  assert.equal(saved, null);
});

test('Continue needs a story and a character, and odd views are ignored', () => {
  assert.equal(usableSave(null), false);
  assert.equal(usableSave({ story: '{}' }), false);
  assert.equal(usableSave({ character: {} }), false);
  assert.equal(usableSave({ story: '{}', character: { race: 'ashen', cls: 'rite' } }), false);
  assert.equal(usableSave({ story: '{}', character: { race: 'ashen', cls: 'rite', points: { wits: 3 } } }), false);
  assert.deepEqual(viewFrom({ view: { bg: 4, player: null, other: { who: 'pip' } } }), { bg: null, player: 'calm', other: null });
  assert.deepEqual(viewFrom({}), { bg: null, player: 'calm', other: null });
});

test('a save from before points existed is cleared, not offered', () => {
  // Shaped like a run saved by the three-stat game.
  const old = {
    story: '{"flows":{}}',
    checkpoint: { state: '{"flows":{}}', draws: [0.42] },
    character: { name: 'Wren', race: 'keepborn', cls: 'speaker' },
    secrets: [],
    view: { bg: 'courtyard', player: 'calm', other: null },
  };
  let stored = old;
  let cleared = 0;
  const store = { read: () => stored, clear: () => { stored = null; cleared += 1; } };
  assert.equal(savedRun(store), null);
  assert.equal(cleared, 1);
  assert.equal(stored, null);

  const fresh = { ...old, character: { ...old.character, points: { presence: 1, luck: 2 } } };
  stored = fresh;
  assert.equal(savedRun(store), fresh);
  assert.equal(cleared, 1);

  // Nothing stored: nothing to clear.
  stored = null;
  assert.equal(savedRun(store), null);
  assert.equal(cleared, 1);
});

test('the typewriter shows more text over time and everything when instant', () => {
  assert.equal(charsShown(0, 'normal'), 0);
  assert.ok(charsShown(1000, 'normal') > charsShown(1000, 'slow'));
  assert.equal(charsShown(0, 'instant'), Infinity);
});

test('a reveal has a bounded duration for the hidden-tab fallback', () => {
  assert.equal(revealDuration(100, 'instant'), 0);
  assert.ok(revealDuration(100, 'slow') > revealDuration(100, 'normal'));
});

test('the credits link the CC-BY licence', () => {
  const credits = readFileSync(new URL('../assets/CREDITS.md', import.meta.url), 'utf8');
  assert.ok(credits.includes('https://creativecommons.org/licenses/by/3.0/'));
});

test('the gallery has a title and hint for every ending, and marks what was found', () => {
  const memory = createMemory(blank());
  memory.recordRun({ ending: 'ending_05' });
  memory.recordRun({ ending: 'ending_01' });
  const cards = galleryCards(memory);
  assert.equal(cards.length, 12);
  assert.equal(cards.length, ENDING_RULES.length);
  for (const c of cards) {
    assert.ok(c.title && c.hint, c.id);
  }
  assert.deepEqual(cards.filter((c) => c.found).map((c) => c.id), ['ending_01', 'ending_05']);
  assert.deepEqual(cards.filter((c) => c.hidden).map((c) => c.id), ['ending_11', 'ending_12']);
  assert.equal(runsLine(0), 'No vigil finished yet');
  assert.equal(runsLine(1), 'One vigil kept');
  assert.equal(runsLine(3), '3 vigils kept');
});

test('every sfx tag in the story has a sound, and every audio file is credited', () => {
  const tags = new Set();
  for (const f of readdirSync(new URL('../src/story/', import.meta.url))) {
    if (!f.endsWith('.ink')) continue;
    for (const m of readFileSync(new URL(`../src/story/${f}`, import.meta.url), 'utf8').matchAll(/# sfx:(\w+)/g)) tags.add(m[1]);
  }
  for (const tag of tags) assert.ok(SOUND_NAMES.includes(tag), tag);
  const credits = readFileSync(new URL('../assets/CREDITS.md', import.meta.url), 'utf8');
  for (const file of readdirSync(new URL('../audio/', import.meta.url))) {
    assert.ok(credits.includes(`audio/${file}`), `${file} is not credited`);
  }
});

test('a save from before the difficulty setting plays as Rising Water', async () => {
  const { difficultyKey } = await import('../src/rules/dice.js');
  assert.equal(difficultyKey({ race: 'fenfolk', cls: 'speaker', points: {} }.difficulty), 'rising');
  assert.equal(difficultyKey('still'), 'still');
  assert.equal(difficultyKey('black'), 'black');
  assert.equal(difficultyKey('whatever'), 'rising');
});
