import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readdirSync, readFileSync } from 'node:fs';
import { ENDING_IDS, STORY_SECRETS, OUTCOME_SECRETS, FATES } from './helpers/memory-keys.mjs';

// The veteran memory in the helpers is copied from the bible by hand. These tests hold it to
// what the Ink actually records and reads, so a renamed key cannot slip past the fuzz walks.

const dir = new URL('../src/story/', import.meta.url);
const ink = readdirSync(dir).filter((f) => f.endsWith('.ink')).map((f) => readFileSync(new URL(f, dir), 'utf8')).join('\n');

const all = (re) => [...ink.matchAll(re)];
const sorted = (xs) => [...new Set(xs)].sort();

const learnedList = ink.match(/^LIST Learned = (.+)$/m)[1].split(',').map((k) => k.trim());
const learnCalls = all(/(?<!function )\blearn\((\w+)\)/g).map((m) => m[1]);
const literalSecrets = all(/learn_secret\("([a-z_]+)"\)/g).map((m) => m[1]);
const fateSecrets = all(/set_fate\("(\w+)", "(\w+)"\)/g).map((m) => `${m[1]}_${m[2]}`);
const remembered = all(/remembers\("(\w+)"\)/g).map((m) => m[1]);

test('the story secrets match the Learned list in vars.ink', () => {
  assert.deepEqual(sorted(learnedList), sorted(STORY_SECRETS));
});

test('every learn() call names a key on the Learned list', () => {
  assert.deepEqual(learnCalls.filter((k) => !learnedList.includes(k)), []);
});

test('the outcome secrets are exactly the keys the story records', () => {
  assert.deepEqual(sorted([...literalSecrets, ...fateSecrets]), sorted(OUTCOME_SECRETS));
});

test('every remembers() key is something a finished run can record', () => {
  const known = new Set([...ENDING_IDS, ...STORY_SECRETS, ...OUTCOME_SECRETS, ...Object.keys(FATES)]);
  assert.deepEqual(sorted(remembered.filter((k) => !known.has(k))), []);
});

test('every fate in the veteran memory is a VAR in the story', () => {
  const vars = new Set(all(/^VAR (\w+)/gm).map((m) => m[1]));
  assert.deepEqual(Object.keys(FATES).filter((k) => !vars.has(k)), []);
});
