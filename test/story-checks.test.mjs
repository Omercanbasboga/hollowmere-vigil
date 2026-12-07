import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readdirSync, readFileSync } from 'node:fs';
import { compileInk } from '../scripts/compile-ink.mjs';
import { ENDING_IDS } from '../src/rules/endings.js';
import { STAT_NAMES } from '../src/rules/traits.js';
import { difficultyOf } from '../src/rules/dice.js';
import { walkAllParallel, walkOnce, RACES, CLASSES, ALLOCATIONS, pointsFor } from './helpers/walk.mjs';
import { emptyMemory } from './helpers/memory-keys.mjs';
import { playScript } from './helpers/script.mjs';
import { ROUTES } from './helpers/routes.mjs';

// Floors and ceiling for the dice in the story. Content tasks raise the floors as they add rolls.
export const MIN_ROLL_SITES = 48;
export const MAX_ROLL_SITES = 50;
export const MIN_PER_STAT = { might: 11, wits: 8, nerve: 9, presence: 11, luck: 9 };
export const MIN_LUCK_MOMENTS = 9;

const FULL = process.env.FUZZ_FULL === '1';
const LUCK_RUNS = Number.parseInt(process.env.FUZZ_RUNS_LUCK ?? '', 10) || 5;

const STORY_DIRS = {
  en: new URL('../src/story/', import.meta.url),
  tr: new URL('../src/story/tr/', import.meta.url),
};

// Every .ink file of a language as { name, lines }, comments blanked so they never count.
function readStory(lang) {
  const dir = STORY_DIRS[lang];
  return readdirSync(dir).filter((f) => f.endsWith('.ink')).sort().map((name) => ({
    name,
    lines: readFileSync(new URL(name, dir), 'utf8').replace(/^﻿/, '').split('\n')
      .map((l) => l.replace(/\/\/.*$/, '')),
  }));
}

const ROLL = /\broll(?:_tag)?\(\s*"(\w+)"\s*,\s*(\d+)/g;
const CHOICE = /^\s*([*+](?:\s*[*+])*)/;
const depthOf = (line) => (line.match(CHOICE)[1].match(/[*+]/g) ?? []).length;
const isChoice = (line) => CHOICE.test(line);
const isHeader = (line) => /^\s*=+\s*(?:function\s+)?\w+/.test(line);
// A gather ends a choice body; a conditional branch (`- else:`, `- {x}:`) does not.
const isGather = (line) => /^\s*-+(?![->])\s/.test(line) && !/:\s*$/.test(line) && !/^\s*-\s*else\b/.test(line);
const rollsIn = (text) => [...text.matchAll(ROLL)].map((m) => ({ stat: m[1], dc: Number(m[2]) }));

// Knots and stitches by name, so a body that diverts to one can be followed.
function blocksOf(files) {
  const blocks = new Map();
  for (const { lines } of files) {
    let name = null;
    for (const line of lines) {
      const head = line.match(/^\s*=+\s*(?:function\s+)?(\w+)/);
      if (head) { name = head[1]; if (!blocks.has(name)) blocks.set(name, []); }
      if (name) blocks.get(name).push(line);
    }
  }
  return blocks;
}

// The text under a choice, until the next choice at its depth or lower, a gather or a header.
function bodyOf(lines, at) {
  const depth = depthOf(lines[at]);
  const body = [];
  for (let i = at + 1; i < lines.length; i++) {
    const line = lines[i];
    if (isHeader(line) || isGather(line) || (isChoice(line) && depthOf(line) <= depth)) break;
    body.push(line);
  }
  return body.join('\n');
}

// Rolls in a body, plus the ones in knots it diverts to, a few hops deep.
function rollsReachedFrom(text, blocks, seen = new Set(), hops = 3) {
  const found = rollsIn(text);
  if (hops === 0) return found;
  for (const m of text.matchAll(/->\s*([\w.]+)/g)) {
    const name = m[1].split('.').pop();
    if (seen.has(name) || !blocks.has(name)) continue;
    seen.add(name);
    found.push(...rollsReachedFrom(blocks.get(name).join('\n'), blocks, seen, hops - 1));
  }
  return found;
}

// The `{ roll("luck", n): ... - else: ... }` block that starts on a line, through its closing brace.
function blockFrom(lines, at) {
  const text = lines.slice(at).join('\n');
  const open = text.search(/\{[^{}]*\broll(?:_tag)?\(\s*"luck"/);
  let depth = 0;
  for (let i = open; i < text.length; i++) {
    if (text[i] === '{') depth++;
    if (text[i] === '}' && --depth === 0) return text.slice(open, i + 1);
  }
  return text.slice(open);
}

function scan(lang) {
  const files = readStory(lang);
  const blocks = blocksOf(files);
  const complaints = [];
  const sites = Object.fromEntries(STAT_NAMES.map((s) => [s, 0]));
  let total = 0;
  let luck = 0;
  let checks = 0;
  for (const { name, lines } of files) {
    const at = (i) => `${lang}/${name}:${i + 1}`;
    lines.forEach((line, i) => {
      if (/^\s*EXTERNAL\b/.test(line)) return;
      const rolls = rollsIn(line);
      if (isChoice(line)) {
        if (/\broll(?:_tag)?\(/.test(line)) complaints.push(`${at(i)}: a roll inside a choice line`);
        const tag = line.match(/#\s*check:(\w+):(\d+)/);
        if (tag) {
          checks++;
          // Ink gives a tag after the closing bracket to the line that follows, not to the choice.
          if (line.includes(']') && line.indexOf(tag[0]) > line.lastIndexOf(']')) {
            complaints.push(`${at(i)}: check tag sits after the ], so the choice never gets it`);
          }
          const [, stat, dc] = tag;
          if (!STAT_NAMES.includes(stat)) complaints.push(`${at(i)}: check tag names unknown stat "${stat}"`);
          const reached = rollsReachedFrom(bodyOf(lines, i), blocks);
          const band = difficultyOf(Number(dc));
          if (!reached.some((r) => r.stat === stat && difficultyOf(r.dc) === band)) {
            const seen = reached.map((r) => `${r.stat} ${r.dc}`).join(', ') || 'none';
            complaints.push(`${at(i)}: check:${stat}:${dc} but the body rolls ${seen}`);
          }
        }
        return;
      }
      if (/#\s*check:/.test(line)) complaints.push(`${at(i)}: check tag on a line that is not a choice`);
      for (const r of rolls) {
        if (!STAT_NAMES.includes(r.stat)) { complaints.push(`${at(i)}: roll on unknown stat "${r.stat}"`); continue; }
        total++;
        sites[r.stat]++;
        if (r.stat !== 'luck') continue;
        luck++;
        const block = blockFrom(lines, i);
        const split = block.search(/^\s*-\s*else\s*:/m);
        const split2 = split >= 0 ? split : block.indexOf('|');
        const win = split2 >= 0 ? block.slice(0, split2) : block;
        const lose = split2 >= 0 ? block.slice(split2) : '';
        if (!/#\s*luck:good\b/.test(win)) complaints.push(`${at(i)}: luck roll without # luck:good on the success branch`);
        if (!/#\s*luck:(bad|none)\b/.test(lose)) complaints.push(`${at(i)}: luck roll without # luck:bad or # luck:none on the failure branch`);
      }
    });
  }
  return { sites, total, luck, checks, complaints };
}

const found = { en: scan('en'), tr: scan('tr') };

test('check tags match the rolls in their bodies, no roll sits in a choice, luck rolls are tagged', () => {
  for (const lang of ['en', 'tr']) {
    assert.deepEqual(found[lang].complaints, [], `${lang}: ${found[lang].complaints.length} problem(s)`);
  }
});

test('roll counts stay within the floors and the ceiling, and Turkish has the same dice', () => {
  const { en, tr } = found;
  console.log(`roll sites ${en.total} (${STAT_NAMES.map((s) => `${s} ${en.sites[s]}`).join(', ')}), luck moments ${en.luck}, check tags ${en.checks}`);
  console.log(`Turkish: roll sites ${tr.total}, luck moments ${tr.luck}, check tags ${tr.checks}`);
  assert.ok(en.total >= MIN_ROLL_SITES, `only ${en.total} roll sites, floor is ${MIN_ROLL_SITES}`);
  assert.ok(en.total <= MAX_ROLL_SITES, `${en.total} roll sites, ceiling is ${MAX_ROLL_SITES}`);
  assert.ok(en.luck >= MIN_LUCK_MOMENTS, `only ${en.luck} luck moments, floor is ${MIN_LUCK_MOMENTS}`);
  for (const stat of STAT_NAMES) {
    assert.ok(en.sites[stat] >= MIN_PER_STAT[stat], `only ${en.sites[stat]} ${stat} rolls, floor is ${MIN_PER_STAT[stat]}`);
  }
  assert.deepEqual(tr.sites, en.sites, 'Turkish story has different roll sites per stat');
  assert.equal(tr.luck, en.luck, 'Turkish story has different luck moments');
  assert.equal(tr.checks, en.checks, 'Turkish story has different check tags');
});

test('the parser finds what it should in a made-up story', () => {
  const lines = [
    '* [Climb # check:might:13]',
    '    You climb.',
    '    { roll("might", 12): Up. | Down. }',
    '* [Sneak # check:nerve:9]',
    '    { roll("nerve", 17): Past. | Caught. }',
    '- done',
  ];
  assert.deepEqual(rollsIn(bodyOf(lines, 0)), [{ stat: 'might', dc: 12 }]);
  assert.equal(difficultyOf(12), difficultyOf(13));
  assert.notEqual(difficultyOf(17), difficultyOf(9));
  const luck = ['{ roll("luck", 13):', '  Found. # luck:good', '- else:', '  Lost. # luck:bad', '}', 'after'];
  assert.match(blockFrom(luck, 0), /luck:bad[\s\S]*\}$/);
});

// The opening rolls once and the Reeve's clerk tells the rule of the lot before the player picks a place.
test('every race and class rolls and hears the lot before the first hub choice, in both languages', () => {
  for (const lang of ['en', 'tr']) {
    const { json } = compileInk(lang);
    let seed = 7;
    for (const race of RACES) {
      for (const cls of CLASSES) {
        seed += 1;
        const { problems } = walkOnce({
          storyJson: json, character: { name: 'Isen', race, cls, points: pointsFor(seed) }, memory: emptyMemory(), seed,
        });
        const opening = problems.filter((p) => /first hub choice/.test(p));
        assert.deepEqual(opening, [], `${lang}: ${opening.join('\n')}`);
      }
    }
  }
});

// With no points in luck, every ending must still be there, and no allocation may dead-end.
const luck0 = ALLOCATIONS.filter((p) => p.luck === 0);
const ALL_ENDINGS = ENDING_IDS;

test('allocations: luck 0 and luck 2 both exist, none overspends', () => {
  assert.ok(luck0.length > 0);
  assert.ok(ALLOCATIONS.some((p) => p.luck === 2));
  for (const p of ALLOCATIONS) assert.equal(Object.values(p).reduce((a, b) => a + b, 0), 3);
});

for (const [lang, key] of [['en', 'story'], ['tr', 'story-tr']]) {
  if (lang === 'tr' && !FULL) continue;
  test(`${lang}: random walks with no luck points reach every ending, no dead ends`, async () => {
    const { json, problems: compileProblems } = compileInk(lang);
    assert.deepEqual(compileProblems, []);
    const reached = new Set();
    for (const route of lang === 'en' ? ROUTES : []) {
      const { ending } = playScript({
        storyJson: json, character: { ...route.character, points: luck0[0] }, memory: route.memory(), prefer: route.prefer,
      });
      reached.add(ending);
    }
    for (const memoryKind of ['emptyMemory', 'veteranMemory']) {
      const { problems, endings } = await walkAllParallel({
        storyJson: json, memoryKind, runs: FULL ? LUCK_RUNS * 5 : 1, expectDejavu: memoryKind === 'veteranMemory', luck: 0,
      });
      assert.equal(problems.length, 0, `${key}: ${problems.length} problem(s)\n${problems.slice(0, 8).join('\n')}`);
      for (const e of endings) reached.add(e);
    }
    // A few quick runs cannot be expected to find every ending; the full run does.
    if (lang === 'en' && FULL) {
      const missing = ALL_ENDINGS.filter((id) => !reached.has(id));
      assert.deepEqual(missing, [], `never reached with luck 0: ${missing.join(', ')}`);
    }
  });
}

test('the compiled story hands check tags to the choices themselves', async () => {
  const { startGame } = await import('../src/engine.js');
  for (const lang of ['en', 'tr']) {
    const { json } = compileInk(lang);
    const game = startGame({ storyJson: json, character: { name: 'Isen', race: 'fenfolk', cls: 'speaker', points: pointsFor(1) }, memory: emptyMemory() });
    const tags = game.step().choices.map((c) => c.tags.find((t) => t.startsWith('check:')));
    assert.deepEqual(tags, ['check:nerve:13', 'check:might:13', 'check:presence:13', 'check:wits:13'], lang);
  }
});

test(`${RACES.length * CLASSES.length} combos with two luck points hit no dead end`, async () => {
  const { json } = compileInk('en');
  for (const memoryKind of ['emptyMemory', 'veteranMemory']) {
    const { problems } = await walkAllParallel({
      storyJson: json, memoryKind, runs: FULL ? LUCK_RUNS * 3 : 1, expectDejavu: memoryKind === 'veteranMemory', luck: 2,
    });
    assert.equal(problems.length, 0, `${problems.length} problem(s)\n${problems.slice(0, 8).join('\n')}`);
  }
});

// Still and Black Water move every DC; both must stay playable from start to every ending.
for (const difficulty of ['still', 'black']) {
  test(`${difficulty} water: no dead ends, every ending reachable`, async () => {
    const { json } = compileInk('en');
    const reached = new Set();
    // The scripted routes cover the rare endings the random walks seldom find.
    for (const route of ROUTES) {
      const { ending } = playScript({
        storyJson: json, character: { ...route.character, points: luck0[0], difficulty }, memory: route.memory(), prefer: route.prefer,
      });
      reached.add(ending);
    }
    for (const memoryKind of ['emptyMemory', 'veteranMemory']) {
      const { problems, endings } = await walkAllParallel({
        storyJson: json, memoryKind, runs: FULL ? LUCK_RUNS * 3 : 1, expectDejavu: memoryKind === 'veteranMemory', difficulty,
      });
      assert.equal(problems.length, 0, `${difficulty}: ${problems.length} problem(s)\n${problems.slice(0, 8).join('\n')}`);
      for (const e of endings) reached.add(e);
    }
    if (FULL) {
      const missing = ALL_ENDINGS.filter((id) => !reached.has(id));
      assert.deepEqual(missing, [], `never reached on ${difficulty}: ${missing.join(', ')}`);
    }
  });
}
