import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { Compiler, CompilerOptions, JsonFileHandler } from 'inkjs/full';
import { compileInk } from '../scripts/compile-ink.mjs';
import { ENDING_RULES } from '../src/rules/endings.js';
import { emptyMemory, veteranMemory } from './helpers/memory-keys.mjs';
import { walkAll, RACES, CLASSES } from './helpers/walk.mjs';

// Flipped to true once every act is written and all 12 endings can be reached.
const EXPECT_ALL_ENDINGS = false;

const RUNS = Number.parseInt(process.env.FUZZ_RUNS ?? '', 10) || 40;

const { json: storyJson, problems: compileProblems } = compileInk();

function report(problems) {
  const shown = problems.slice(0, 8).join('\n');
  return `${problems.length} problem(s):\n${shown}${problems.length > 8 ? '\n...' : ''}`;
}

test('story compiles', () => {
  assert.deepEqual(compileProblems, []);
});

const reached = new Set();

for (const [label, makeMemory, expectDejavu] of [
  ['empty memory', emptyMemory, false],
  ['veteran memory', veteranMemory, true],
]) {
  test(`${RACES.length * CLASSES.length} combos x ${RUNS} runs, ${label}`, () => {
    const { problems, endings } = walkAll({ storyJson, makeMemory, runs: RUNS, expectDejavu });
    for (const e of endings) reached.add(e);
    assert.equal(problems.length, 0, report(problems));
  });
}

test('endings reached across all runs', () => {
  const all = ENDING_RULES.map((r) => r.id);
  const missing = all.filter((id) => !reached.has(id));
  if (EXPECT_ALL_ENDINGS) {
    assert.deepEqual(missing, [], `never reached: ${missing.join(', ')}`);
  } else {
    console.log(`endings reached: ${[...reached].sort().join(', ')} (${reached.size}/${all.length})`);
  }
});

test('the harness catches a dead end and an ungated dejavu line', () => {
  const source = readFileSync(new URL('./fixtures/dead-end.ink', import.meta.url), 'utf8');
  const options = new CompilerOptions(null, [], false, (m, type) => { if (type >= 1) throw new Error(m); }, new JsonFileHandler({}));
  const broken = new Compiler(source, options).Compile().ToJson();
  const { problems } = walkAll({ storyJson: broken, makeMemory: emptyMemory, runs: 10 });
  assert.ok(problems.some((p) => p.includes('dead end')), 'dead end not reported');
  assert.ok(problems.some((p) => p.includes('dejavu line with empty memory')), 'dejavu not reported');
});
