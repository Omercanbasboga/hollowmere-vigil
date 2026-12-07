import { availableParallelism } from 'node:os';
import { Worker } from 'node:worker_threads';
import { Story } from 'inkjs';
import { startGame, truthy } from '../../src/engine.js';
import { TRAITS, hasTag, STAT_NAMES, ALLOCATION, validPoints } from '../../src/rules/traits.js';
import { ENDING_RULES } from '../../src/rules/endings.js';
import { seeded } from './prng.mjs';

export const RACES = Object.keys(TRAITS).filter((id) => TRAITS[id].kind === 'race');
export const CLASSES = Object.keys(TRAITS).filter((id) => TRAITS[id].kind === 'class');
export const STEP_CAP = 500;

// Every legal way to spend the starting points: ALLOCATION.total points, at most perStatMax in one stat.
export const ALLOCATIONS = [];
(function fill(index, left, points) {
  if (index === STAT_NAMES.length) {
    if (left === 0 && validPoints(points)) ALLOCATIONS.push(points);
    return;
  }
  for (let n = 0; n <= Math.min(left, ALLOCATION.perStatMax); n++) {
    fill(index + 1, left - n, { ...points, [STAT_NAMES[index]]: n });
  }
})(0, ALLOCATION.total, {});

// A random legal allocation for a seed. `luck` limits it to allocations with that many points in luck.
export function pointsFor(seed, luck) {
  const pool = luck === undefined ? ALLOCATIONS : ALLOCATIONS.filter((p) => p.luck === luck);
  return pool[Math.floor(seeded(seed ^ 0x5bd1e995)() * pool.length)];
}

// One parsed Story per compiled json; startGame resets it between runs.
const stories = new Map();
function storyFor(storyJson) {
  if (!stories.has(storyJson)) stories.set(storyJson, new Story(storyJson));
  return stories.get(storyJson);
}

const ENDING_IDS = new Set(ENDING_RULES.map((r) => r.id));

// Story facts a line or a choice must not get wrong, in both languages.
// Each check gets the text, the story and the character, and returns a complaint or nothing.
const visited = (story, path) => story.state.VisitCountAtPathString(path) > 0;
// Only Ilse writes in capitals, and only on her slate.
const SLATE = /(writes|yazıyor|yazıp).*[A-ZÇĞİÖŞÜ]{4,}/u;
const LINE_CHECKS = [
  (text, story, character) => hasTag(character, 'ward_blind') && SLATE.test(text)
    && 'a ward-blind Warden is shown what Ilse wrote',
  (text, story) => /yesterday|[Dd]ün gördüğün|dün olduğu gibi/.test(text) && !visited(story, 'stone_room')
    && 'the stone room is remembered but was never visited',
  (text, story) => /what she told you|Pip'in sana anlattıklarını/.test(text) && !visited(story, 'market.meet')
    && 'Pip is said to have told the Warden something she never said',
];
// Before the first hub choice the player has rolled once and heard the rule of the lot.
const LOT_RULE = [
  [/\blot\b/, /pilgrim/, /tend the wards/],
  [/kura/, /yolcu/, /mühürlere bakmaya/],
];
const heardRule = (text) => LOT_RULE.some((words) => words.every((w) => w.test(text)));

const CHOICE_CHECKS = [
  (text, story) => /Ilse/.test(text) && story.variablesState.fate_ilse !== 'with'
    && 'a choice talks to Ilse when she is not there',
];

// Plays one seeded random run and returns what went wrong, if anything.
// `repeatable` maps the few lines that may be shown more than once in a run to the reason why.
export function walkOnce({ storyJson, character, memory, seed, expectDejavu = false, engineOptions = {}, repeatable = new Map() }) {
  const problems = [];
  const where = () => `${character.race}/${character.cls} seed ${seed} points ${JSON.stringify(character.points ?? {})}`;
  const fail = (what, extra = '') => problems.push(`${where()}: ${what}${extra ? `\n${extra}` : ''}`);

  const pick = seeded(seed);
  let rngCalls = 0;
  const rng = seeded(seed ^ 0x9e3779b9);
  const countedRng = () => { rngCalls += 1; return rng(); };
  const recent = [];
  const shown = new Set();
  const replayed = new Set();
  let textBeforeHub = '';
  let rollsBeforeHub = 0;
  let hubSeen = false;

  let game;
  let ending = null;
  try {
    game = startGame({ storyJson, reuseStory: storyFor(storyJson), character, memory, rng: countedRng, ...engineOptions });
    // A roll bound as lookahead-safe is run twice by Ink, once while peeking ahead.
    // _externals is an inkjs 2.4 internal; recheck it if inkjs is upgraded.
    for (const name of ['roll', 'roll_tag']) {
      if (game.story._externals.get(name)?.lookAheadSafe) fail(`${name} is bound lookahead-safe, so it can run twice per roll`);
    }
    for (let steps = 0; steps < STEP_CAP; steps++) {
      const callsBefore = rngCalls;
      const step = game.step();
      for (const line of step.lines) {
        recent.push(line.text);
        if (shown.has(line.text) && !repeatable.has(line.text) && !replayed.has(line.text)) {
          replayed.add(line.text);
          fail('line shown twice in one run', `  ${line.text}`);
        }
        shown.add(line.text);
      }
      recent.splice(0, Math.max(0, recent.length - 5));
      for (const line of step.lines) {
        for (const check of LINE_CHECKS) {
          const wrong = check(line.text, game.story, character);
          if (wrong) fail(wrong, `  ${line.text}`);
        }
      }
      for (const choice of step.choices) {
        for (const check of CHOICE_CHECKS) {
          const wrong = check(choice.text, game.story, character);
          if (wrong) fail(wrong, `  [${choice.text}]`);
        }
      }

      if (!hubSeen) {
        textBeforeHub += step.lines.map((l) => l.text).join('\n') + '\n';
        rollsBeforeHub += step.rolls.length;
        if (game.story.currentChoices.some((c) => c.sourcePath?.startsWith('hub.'))) {
          hubSeen = true;
          if (rollsBeforeHub === 0) fail('first hub choice comes before the first roll');
          if (!heardRule(textBeforeHub)) fail('first hub choice comes before the rule of the lot is told');
        }
      }
      if (step.rolls.length !== rngCalls - callsBefore) {
        fail(`${rngCalls - callsBefore} rolls invoked but ${step.rolls.length} reported in one step`);
      }
      if (!expectDejavu && step.lines.some((l) => l.tags.includes('dejavu'))) {
        fail('dejavu line with empty memory', step.lines.filter((l) => l.tags.includes('dejavu')).map((l) => `  ${l.text}`).join('\n'));
      }
      for (const line of step.lines) {
        if (line.blood && line.tags.includes('revive')) fail('revive line after blood was spilled', `  ${line.text}`);
      }
      const spilledBefore = truthy(game.story.variablesState.blood_spilled);
      if (spilledBefore && hasTag({ ...character, blood_spilled: true }, 'can_revive')) {
        fail('can_revive still on after blood was spilled');
      }

      if (step.ending !== undefined) {
        ending = step.ending;
        if (!ENDING_IDS.has(ending)) fail(`unknown ending id "${ending}"`);
        break;
      }
      if (step.choices.length === 0) {
        fail('dead end: no choices and no ending',
          `  at ${game.story.state.currentPathString}\n${recent.map((t) => `  | ${t}`).join('\n')}`);
        break;
      }
      game.choose(step.choices[Math.floor(pick() * step.choices.length)].index);
      if (steps === STEP_CAP - 1) fail(`no ending within ${STEP_CAP} steps`, `  at ${game.story.state.currentPathString}`);
    }
  } catch (e) {
    fail(`threw ${e.message}`, `  last lines: ${recent.join(' / ')}`);
  }
  if (game && game.endingErrors > 0) fail(`ending resolver failed ${game.endingErrors} time(s)`);
  return { problems, ending };
}

// Every race and class pair, `runs` times each, one fresh memory per run.
// `races` limits the walk to some races; seeds stay the same either way.
// `luck` pins the points spent on luck (0 and 2 are the interesting ones); otherwise any allocation goes.
export function walkAll({ storyJson, makeMemory, runs, expectDejavu = false, engineOptions = {}, races = RACES, repeatable, luck, difficulty }) {
  const problems = [];
  const endings = new Set();
  const counts = {};
  let combo = 0;
  for (const race of RACES) {
    for (const cls of CLASSES) {
      combo += 1;
      if (!races.includes(race)) continue;
      for (let i = 0; i < runs; i++) {
        const seed = combo * 100003 + i + 1;
        const result = walkOnce({
          storyJson,
          character: { name: 'Isen', race, cls, points: pointsFor(seed, luck), ...(difficulty && { difficulty }) },
          memory: makeMemory(),
          seed,
          expectDejavu,
          engineOptions,
          repeatable,
        });
        problems.push(...result.problems);
        if (result.ending) {
          endings.add(result.ending);
          counts[result.ending] = (counts[result.ending] ?? 0) + 1;
        }
      }
    }
  }
  return { problems, endings, counts };
}

// Same result as walkAll, spread over worker threads, each parsing the story once.
// memoryKind is the name of an export in memory-keys.mjs.
export async function walkAllParallel({ storyJson, memoryKind, runs, expectDejavu = false, repeatable, luck, difficulty }) {
  const count = Math.min(RACES.length, Math.max(1, availableParallelism() - 1));
  const slices = Array.from({ length: count }, (_, i) => RACES.filter((_r, j) => j % count === i));
  const parts = await Promise.all(slices.map((races) => new Promise((resolve, reject) => {
    const worker = new Worker(new URL('./walk-worker.mjs', import.meta.url), {
      workerData: { storyJson, memoryKind, runs, expectDejavu, races, repeatable, luck, difficulty },
    });
    worker.once('message', resolve);
    worker.once('error', reject);
  })));
  const order = new Map(RACES.map((r, i) => [r, i]));
  const problems = parts.flatMap((p) => p.problems);
  problems.sort((a, b) => order.get(a.split('/')[0]) - order.get(b.split('/')[0]));
  const counts = {};
  for (const part of parts) {
    for (const [id, n] of Object.entries(part.counts)) counts[id] = (counts[id] ?? 0) + n;
  }
  return { problems, endings: new Set(parts.flatMap((p) => p.endings)), counts };
}
