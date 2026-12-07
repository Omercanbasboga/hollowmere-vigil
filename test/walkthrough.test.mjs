import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { Compiler, CompilerOptions, JsonFileHandler } from 'inkjs/full';
import { compileInk } from '../scripts/compile-ink.mjs';
import { ENDING_IDS } from '../src/rules/endings.js';
import { emptyMemory, veteranMemory } from './helpers/memory-keys.mjs';
import { walkAll, walkAllParallel, walkOnce, RACES, CLASSES } from './helpers/walk.mjs';
import { playScript } from './helpers/script.mjs';
import { ROUTES } from './helpers/routes.mjs';

// Every ending must be reached, by the random walks or by a scripted route.
const EXPECT_ALL_ENDINGS = true;

// Lines that may be shown more than once in one run, each with the reason. Every other
// line showing up twice means a divert has sent the reader back through text they have read.
const REPEATABLE_LINES = new Map([
]);

// Quick by default; `npm run test:slow` and `npm run test:all` set FUZZ_FULL=1 for the full counts.
const FULL = process.env.FUZZ_FULL === '1';
const RUNS = Number.parseInt(process.env.FUZZ_RUNS ?? '', 10) || (FULL ? 40 : 4);

// The Turkish story is walked too, with fewer runs, so a broken translation cannot ship.
const TR_RUNS = Number.parseInt(process.env.FUZZ_RUNS_TR ?? '', 10) || (FULL ? 5 : 1);

const { json: storyJson, problems: compileProblems } = compileInk();
const { json: trStoryJson, problems: trCompileProblems } = compileInk('tr');

function report(problems) {
  const shown = problems.slice(0, 8).join('\n');
  return `${problems.length} problem(s):\n${shown}${problems.length > 8 ? '\n...' : ''}`;
}

test('story compiles', () => {
  assert.deepEqual(compileProblems, []);
  assert.deepEqual(trCompileProblems, []);
});

const reached = new Set();
// How often the random walks land on each ending, printed on the full run.
const tally = {};

for (const [label, memoryKind, expectDejavu] of [
  ['empty memory', 'emptyMemory', false],
  ['veteran memory', 'veteranMemory', true],
]) {
  test(`${RACES.length * CLASSES.length} combos x ${RUNS} runs, ${label}`, async () => {
    const { problems, endings, counts } = await walkAllParallel({ storyJson, memoryKind, runs: RUNS, expectDejavu, repeatable: REPEATABLE_LINES });
    for (const e of endings) reached.add(e);
    for (const [id, n] of Object.entries(counts)) {
      tally[id] ??= {};
      tally[id][label] = n;
    }
    assert.equal(problems.length, 0, report(problems));
  });
}

for (const [label, memoryKind, expectDejavu] of [
  ['empty memory', 'emptyMemory', false],
  ['veteran memory', 'veteranMemory', true],
]) {
  test(`Turkish story: ${RACES.length * CLASSES.length} combos x ${TR_RUNS} runs, ${label}`, async () => {
    const { problems } = await walkAllParallel({ storyJson: trStoryJson, memoryKind, runs: TR_RUNS, expectDejavu, repeatable: REPEATABLE_LINES });
    assert.equal(problems.length, 0, report(problems));
  });
}

for (const route of ROUTES) {
  test(`scripted route reaches ${route.ending} (${route.character.race} ${route.character.cls})`, () => {
    const { ending } = playScript({ storyJson, character: route.character, memory: route.memory(), prefer: route.prefer });
    reached.add(ending);
    assert.equal(ending, route.ending);
  });
}

test('endings reached across all runs', () => {
  const all = ENDING_IDS;
  const missing = all.filter((id) => !reached.has(id));
  if (FULL) {
    const rows = [...all].sort().map((id) => `${id}: empty ${tally[id]?.['empty memory'] ?? 0}, veteran ${tally[id]?.['veteran memory'] ?? 0}`);
    console.log(`random-walk endings (${RUNS} runs per combo):\n${rows.join('\n')}`);
  }
  if (EXPECT_ALL_ENDINGS) {
    assert.deepEqual(missing, [], `never reached: ${missing.join(', ')}`);
  } else {
    console.log(`endings reached: ${[...reached].sort().join(', ')} (${reached.size}/${all.length})`);
  }
});

function compileFixture(name) {
  const source = readFileSync(new URL(`./fixtures/${name}.ink`, import.meta.url), 'utf8');
  const options = new CompilerOptions(null, [], false, (m, type) => { if (type >= 1) throw new Error(m); }, new JsonFileHandler({}));
  return new Compiler(source, options).Compile().ToJson();
}

test('the harness flags a revive line after blood, in the same step and a later one', () => {
  const { problems } = walkAll({ storyJson: compileFixture('revive'), makeMemory: emptyMemory, runs: 1 });
  const hits = problems.filter((p) => p.includes('revive line after blood'));
  assert.ok(hits.some((p) => p.includes('same step')), 'same-step revive not reported');
  assert.ok(hits.some((p) => p.includes('later step')), 'later-step revive not reported');
  assert.ok(!hits.some((p) => p.includes('Before the blood')), 'line before the blood was flagged');
});

test('the harness flags a roll that Ink can run twice', () => {
  const storyJson = compileFixture('double-roll');
  const clean = walkAll({ storyJson, makeMemory: emptyMemory, runs: 1 });
  assert.deepEqual(clean.problems, []);
  const loose = walkAll({ storyJson, makeMemory: emptyMemory, runs: 1, engineOptions: { rollLookaheadSafe: true } });
  assert.ok(loose.problems.some((p) => p.includes('lookahead-safe')));
});

test('a failing ending resolver falls back to ending_01 and the harness reports it', (t) => {
  t.mock.method(console, 'error', () => {});
  const throwing = () => { throw new Error('no rule'); };
  const result = walkOnce({
    storyJson, character: { name: 'Isen', race: 'fenfolk', cls: 'speaker' }, memory: emptyMemory(),
    seed: 1, engineOptions: { resolveEnding: throwing },
  });
  assert.equal(result.ending, 'ending_01');
  assert.ok(result.problems.some((p) => p.includes('ending resolver failed 1 time')));
  assert.equal(console.error.mock.callCount(), 1);
});

test('the harness catches a dead end and an ungated dejavu line', () => {
  const source = readFileSync(new URL('./fixtures/dead-end.ink', import.meta.url), 'utf8');
  const options = new CompilerOptions(null, [], false, (m, type) => { if (type >= 1) throw new Error(m); }, new JsonFileHandler({}));
  const broken = new Compiler(source, options).Compile().ToJson();
  const { problems } = walkAll({ storyJson: broken, makeMemory: emptyMemory, runs: 10 });
  assert.ok(problems.some((p) => p.includes('dead end')), 'dead end not reported');
  assert.ok(problems.some((p) => p.includes('dejavu line with empty memory')), 'dejavu not reported');
});

test('the harness flags a line shown twice, unless it is allowed to repeat', () => {
  const storyJson = compileFixture('replay');
  const repeatable = new Map([['You stand in the yard.', 'fixture hub line']]);
  const { problems } = walkAll({ storyJson, makeMemory: emptyMemory, runs: 1, repeatable });
  const hits = problems.filter((p) => p.includes('line shown twice'));
  assert.ok(hits.some((p) => p.includes('The well is dry.')), 'replayed line not reported');
  assert.ok(!hits.some((p) => p.includes('You stand in the yard.')), 'allowed line was reported');
  const strict = walkAll({ storyJson, makeMemory: emptyMemory, runs: 1 });
  assert.ok(strict.problems.some((p) => p.includes('You stand in the yard.')), 'hub line passed without the allow-list');
});

test('the harness reports a runaway step instead of hanging', () => {
  const { problems } = walkAll({ storyJson: compileFixture('runaway'), makeMemory: emptyMemory, runs: 1 });
  assert.ok(problems.length > 0);
  assert.ok(problems.every((p) => p.includes('more than 2000 lines in one step') && p.includes('loop')), problems[0]);
});
