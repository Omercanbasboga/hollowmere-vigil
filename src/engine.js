import { Story } from 'inkjs';
import { statsOf, hasTag, TAG_STAT } from './rules/traits.js';
import { rollCheck, shiftDc, difficultyKey } from './rules/dice.js';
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
  let story = reuseStory ?? new Story(storyJson);
  if (reuseStory) {
    story.ResetState();
    for (const name of [...story._externals.keys()]) story.UnbindExternalFunction(name);
  }
  const difficulty = difficultyKey(character.difficulty);
  const runSecrets = new Set();
  let lastRoll = null;
  let rolls = [];
  let ended = null;
  let endingErrors = 0;

  let vars = story.variablesState;
  // The state just after the last choice was taken, and the dice it drew since.
  // Choice text is stored in the saved state, so a language switch replays from here.
  let checkpoint = null;
  let replayDraws = null;
  const draw = () => {
    // A replay that asks for more dice than were drawn has taken another path.
    if (replayDraws) {
      if (!replayDraws.length) throw new Error('replay ran out of dice');
      return replayDraws.shift();
    }
    const value = rng();
    checkpoint?.draws.push(value);
    return value;
  };
  const readVars = (names) => Object.fromEntries(
    names.filter((n) => story.variablesState.GlobalVariableExistsWithName(n)).map((n) => [n, vars[n]]),
  );

  function seedVariables() {
    const stats = statsOf(character);
    for (const [name, value] of Object.entries(stats)) vars[name] = value;
    vars.race = character.race;
    vars.cls = character.cls;
    vars.name = character.name ?? '';
    if (story.variablesState.GlobalVariableExistsWithName('difficulty')) vars.difficulty = difficulty;
    if (story.variablesState.GlobalVariableExistsWithName('echoes')) {
      vars.echoes = echoesFrom(memory);
    }
  }

  const bind = (target) => {
    target.onError = (message) => { throw new Error(`Ink: ${message}`); };

    const tagged = (tag) => hasTag({ ...character, blood_spilled: truthy(vars.blood_spilled) }, tag);

    target.BindExternalFunction('has_tag', (tag) => tagged(String(tag)), true);

    const check = (stat, baseDc, tag) => {
      // The one place difficulty touches a roll; the story only ever names the base DC.
      const dc = shiftDc(baseDc, difficulty);
      const value = typeof vars[stat] === 'number' ? vars[stat] : 0;
      const tagBonus = tag && TAG_STAT[tag] === stat && tagged(tag) ? 2 : 0;
      const { d20, bonus, total, success } = rollCheck(value, dc, draw, tagBonus);
      lastRoll = { stat, dc, d20, bonus, tagBonus, tag, total, success };
      rolls.push(lastRoll);
      return success ? 1 : 0;
    };

    target.BindExternalFunction('roll', (stat, dc) => check(String(stat), dc, null), rollLookaheadSafe);

    // A roll the character's class or race helps with: +2 when the tag fits the stat.
    target.BindExternalFunction('roll_tag', (stat, dc, tag) => (
      check(String(stat), dc, String(tag))
    ), rollLookaheadSafe);

    target.BindExternalFunction('remembers', (key) => memory.remembers(String(key)), true);

    target.BindExternalFunction('learn_secret', (key) => {
      runSecrets.add(String(key));
    }, false);

    target.BindExternalFunction('resolve_ending', () => {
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
  };
  bind(story);

  seedVariables();
  checkpoint = { state: story.state.ToJson(), draws: [] };

  function fates() {
    const out = {};
    for (const key of Object.keys(vars)) {
      if (key.startsWith('fate_') && typeof vars[key] === 'string') out[key] = vars[key];
    }
    return out;
  }

  // Choice text is baked into a saved state, so play the last step again to get it
  // in this story's language. The same dice are fed back so nothing changes.
  function refreshChoices(target, savedJson, expected) {
    if (!checkpoint) return;
    const keepRoll = lastRoll;
    const keepRolls = rolls;
    try {
      target.state.LoadJson(checkpoint.state);
      replayDraws = [...checkpoint.draws];
      while (target.canContinue) target.Continue();
      if (target.currentChoices.length !== expected) throw new Error('choices differ after replay');
    } catch {
      target.state.LoadJson(savedJson);
    } finally {
      replayDraws = null;
      lastRoll = keepRoll;
      rolls = keepRolls;
    }
  }

  const game = {
    get story() { return story; },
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
      checkpoint = { state: story.state.ToJson(), draws: [] };
    },

    // The choices the story is waiting on, as step() reports them.
    currentChoices() {
      return story.currentChoices.map((c) => ({ index: c.index, text: c.text, tags: c.tags ?? [] }));
    },

    saveState() {
      return JSON.stringify({
        story: story.state.ToJson(),
        checkpoint,
        character,
        secrets: [...runSecrets],
      });
    },

    loadState(text) {
      const data = JSON.parse(text);
      story.state.LoadJson(data.story);
      checkpoint = data.checkpoint ?? null;
      refreshChoices(story, data.story, story.currentChoices.length);
      runSecrets.clear();
      for (const s of data.secrets ?? []) runSecrets.add(s);
      ended = null;
    },

    // Moves the run into another compilation of the story (the other language).
    // Returns 'kept' when the state carried over, 'restarted' when the current
    // knot had to be started again; then step() plays it to the next choices.
    switchStory(otherJson) {
      const current = story.state.ToJson();
      const expected = story.currentChoices.length;
      const next = new Story(otherJson);
      const previous = { story, vars };
      story = next;
      vars = next.variablesState;
      bind(next);
      try {
        next.state.LoadJson(current);
        refreshChoices(next, current, expected);
        return 'kept';
      } catch {
        const knot = previous.story.currentChoices[0]?.sourcePath?.split('.')[0];
        if (!knot) {
          // Nothing to restart from (the run is over), so stay in the old story.
          story = previous.story;
          vars = previous.vars;
          return 'kept';
        }
        next.ResetState();
        // ResetState makes a new variables object.
        vars = next.variablesState;
        for (const name of Object.keys(previous.vars)) {
          if (next.variablesState.GlobalVariableExistsWithName(name)) next.variablesState[name] = previous.vars[name];
        }
        next.ChoosePathString(knot);
        checkpoint = { state: next.state.ToJson(), draws: [] };
        return 'restarted';
      }
    },
  };
  return game;
}
