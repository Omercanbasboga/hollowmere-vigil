import { Story } from 'inkjs';
import { statsOf, hasTag } from './rules/traits.js';
import { roll as rollDice } from './rules/dice.js';
import { ENDING_RULES, resolveEnding as defaultResolveEnding } from './rules/endings.js';

const ENDING_VARS = [...new Set(ENDING_RULES.flatMap((r) => Object.keys(r.when)))];

export function truthy(v) {
  return v === true || v === 1;
}

// Tags look like "portrait:fen:calm". Returns the parts after the first colon.
export function tagValue(tags, name) {
  const prefix = `${name}:`;
  const hit = tags.find((t) => t.startsWith(prefix));
  return hit === undefined ? undefined : hit.slice(prefix.length).trim();
}

// How much of past runs the Vigil carries into this one, 0 to 5.
export function echoesFrom(memory) {
  const any = (keys) => keys.some((k) => memory.remembers(k));
  const endings = Array.from({ length: 12 }, (_, i) => `ending_${String(i + 1).padStart(2, '0')}`);
  return [
    any(endings),
    memory.remembers('stone_hunger'),
    memory.remembers('vigil_repeats'),
    any(['ending_07', 'ending_08']),
    any(['corran_bound', 'ilse_bound', 'pip_bound', 'self_bound', 'reeve_tithed']),
  ].filter(Boolean).length;
}

// resolveEnding and rollLookaheadSafe are seams for tests; leave them alone in the game.
export function startGame({
  storyJson, character, memory, rng = Math.random,
  resolveEnding = defaultResolveEnding, rollLookaheadSafe = false,
  maxLinesPerStep = 2000, reuseStory = null,
}) {
  // reuseStory lets a caller that plays many runs parse the story once.
  const story = reuseStory ?? new Story(storyJson);
  if (reuseStory) {
    story.ResetState();
    for (const name of [...story._externals.keys()]) story.UnbindExternalFunction(name);
  }
  const runSecrets = new Set();
  let lastRoll = null;
  let rolls = [];
  let ended = null;
  let endingErrors = 0;

  const vars = story.variablesState;
  const readVars = (names) => Object.fromEntries(
    names.filter((n) => story.variablesState.GlobalVariableExistsWithName(n)).map((n) => [n, vars[n]]),
  );

  function seedVariables() {
    const stats = statsOf(character);
    for (const [name, value] of Object.entries(stats)) vars[name] = value;
    vars.race = character.race;
    vars.cls = character.cls;
    vars.name = character.name ?? '';
    if (story.variablesState.GlobalVariableExistsWithName('echoes')) {
      vars.echoes = echoesFrom(memory);
    }
  }

  story.onError = (message) => { throw new Error(`Ink: ${message}`); };

  story.BindExternalFunction('has_tag', (tag) => (
    hasTag({ ...character, blood_spilled: truthy(vars.blood_spilled) }, String(tag))
  ), true);

  story.BindExternalFunction('roll', (stat, dc) => {
    const bonus = typeof vars[stat] === 'number' ? vars[stat] : 0;
    lastRoll = { ...rollDice(bonus, dc, rng), dc, stat, bonus };
    rolls.push(lastRoll);
    return lastRoll.success ? 1 : 0;
  }, rollLookaheadSafe);

  story.BindExternalFunction('remembers', (key) => memory.remembers(String(key)), true);

  story.BindExternalFunction('learn_secret', (key) => {
    runSecrets.add(String(key));
  }, false);

  story.BindExternalFunction('resolve_ending', () => {
    const names = [...new Set([...ENDING_VARS, ...Object.keys(vars)])];
    try {
      return resolveEnding(readVars(names));
    } catch (e) {
      // A broken rule must not strand the player; the fuzz test fails on this counter.
      endingErrors += 1;
      console.error(e);
      return 'ending_01';
    }
  }, false);

  seedVariables();

  function fates() {
    const out = {};
    for (const key of Object.keys(vars)) {
      if (key.startsWith('fate_') && typeof vars[key] === 'string') out[key] = vars[key];
    }
    return out;
  }

  const game = {
    story,
    character,

    get lastRoll() { return lastRoll; },
    get endingErrors() { return endingErrors; },
    get secrets() { return [...runSecrets]; },

    // Plays until the next choice or the end of the story.
    step() {
      const lines = [];
      const tags = [];
      lastRoll = null;
      rolls = [];
      let count = 0;
      while (story.canContinue) {
        count += 1;
        if (count > maxLinesPerStep) {
          throw new Error(`more than ${maxLinesPerStep} lines in one step, at ${story.state.currentPathString}`);
        }
        const text = story.Continue().trim();
        const lineTags = story.currentTags ?? [];
        tags.push(...lineTags);
        if (text) lines.push({ text, tags: [...lineTags], blood: truthy(vars.blood_spilled) });
      }
      const result = {
        paragraphs: lines.map((l) => l.text),
        lines,
        tags,
        choices: story.currentChoices.map((c) => ({ index: c.index, text: c.text, tags: c.tags ?? [] })),
        roll: lastRoll,
        rolls,
      };
      const ending = tagValue(tags, 'ending');
      if (ending !== undefined) {
        if (!ended) {
          ended = ending;
          memory.recordRun({ ending, secrets: [...runSecrets], fates: fates() });
        }
        result.ending = ended;
      }
      return result;
    },

    choose(index) {
      story.ChooseChoiceIndex(index);
    },

    saveState() {
      return JSON.stringify({
        story: story.state.ToJson(),
        character,
        secrets: [...runSecrets],
      });
    },

    loadState(text) {
      const data = JSON.parse(text);
      story.state.LoadJson(data.story);
      runSecrets.clear();
      for (const s of data.secrets ?? []) runSecrets.add(s);
      ended = null;
    },
  };
  return game;
}
