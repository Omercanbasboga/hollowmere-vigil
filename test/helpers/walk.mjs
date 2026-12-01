import { startGame, truthy } from '../../src/engine.js';
import { TRAITS, hasTag } from '../../src/rules/traits.js';
import { ENDING_RULES } from '../../src/rules/endings.js';
import { seeded } from './prng.mjs';

export const RACES = Object.keys(TRAITS).filter((id) => TRAITS[id].kind === 'race');
export const CLASSES = Object.keys(TRAITS).filter((id) => TRAITS[id].kind === 'class');
export const STEP_CAP = 500;

const ENDING_IDS = new Set(ENDING_RULES.map((r) => r.id));

// Plays one seeded random run and returns what went wrong, if anything.
export function walkOnce({ storyJson, character, memory, seed, expectDejavu = false, engineOptions = {} }) {
  const problems = [];
  const where = () => `${character.race}/${character.cls} seed ${seed}`;
  const fail = (what, extra = '') => problems.push(`${where()}: ${what}${extra ? `\n${extra}` : ''}`);

  const pick = seeded(seed);
  let rngCalls = 0;
  const rng = seeded(seed ^ 0x9e3779b9);
  const countedRng = () => { rngCalls += 1; return rng(); };
  const recent = [];

  let game;
  let ending = null;
  try {
    game = startGame({ storyJson, character, memory, rng: countedRng, ...engineOptions });
    // A roll bound as lookahead-safe is run twice by Ink, once while peeking ahead.
    if (game.story._externals.get('roll')?.lookAheadSafe) fail('roll is bound lookahead-safe, so it can run twice per roll');
    for (let steps = 0; steps < STEP_CAP; steps++) {
      const callsBefore = rngCalls;
      const step = game.step();
      for (const line of step.lines) recent.push(line.text);
      recent.splice(0, Math.max(0, recent.length - 5));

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
export function walkAll({ storyJson, makeMemory, runs, expectDejavu = false, engineOptions = {} }) {
  const problems = [];
  const endings = new Set();
  let combo = 0;
  for (const race of RACES) {
    for (const cls of CLASSES) {
      combo += 1;
      for (let i = 0; i < runs; i++) {
        const result = walkOnce({
          storyJson,
          character: { name: 'Isen', race, cls },
          memory: makeMemory(),
          seed: combo * 100003 + i + 1,
          expectDejavu,
          engineOptions,
        });
        problems.push(...result.problems);
        if (result.ending) endings.add(result.ending);
      }
    }
  }
  return { problems, endings };
}
