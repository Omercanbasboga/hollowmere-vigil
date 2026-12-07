import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { Compiler, CompilerOptions, JsonFileHandler } from 'inkjs/full';
import { startGame } from '../src/engine.js';
import { createMemory } from '../src/rules/memory.js';
import { statsOf } from '../src/rules/traits.js';

const source = readFileSync(new URL('./fixtures/engine.ink', import.meta.url), 'utf8');
const storyJson = new Compiler(source, new CompilerOptions(null, [], false, (m, type) => { if (type >= 1) throw new Error(m); }, new JsonFileHandler({}))).Compile().ToJson();

const blankStorage = () => {
  const data = {};
  return {
    getItem: (k) => (k in data ? data[k] : null),
    setItem: (k, v) => { data[k] = String(v); },
    removeItem: (k) => { delete data[k]; },
  };
};

const fenSpeaker = { name: 'Isen', race: 'fenfolk', cls: 'speaker' };
const fenShadow = { name: 'Isen', race: 'fenfolk', cls: 'shadow' };

function begin(character, memory = createMemory(blankStorage()), rng = () => 0.5) {
  return { memory, game: startGame({ storyJson, character, memory, rng }) };
}

const texts = (step) => step.choices.map((c) => c.text);

test('stats come from race and class', () => {
  assert.deepEqual(statsOf(fenSpeaker), { might: 0, wits: 0, nerve: 1, presence: 2, luck: 0 });
  assert.deepEqual(statsOf({ race: 'barrowkin', cls: 'blade' }), { might: 3, wits: 0, nerve: 0, presence: 0, luck: 0 });
  const { game } = begin(fenSpeaker);
  assert.equal(game.story.variablesState.presence, 2);
  assert.equal(game.story.variablesState.race, 'fenfolk');
});

test('has_tag hides a choice the character cannot take', () => {
  const plain = begin(fenSpeaker).game.step();
  assert.deepEqual(texts(plain), ['Walk in', 'Spill blood']);
  const sneaky = begin(fenShadow).game.step();
  assert.deepEqual(texts(sneaky), ['Slip past the guard', 'Walk in', 'Spill blood']);
});

test('bg tags and paragraphs come through step()', () => {
  const step = begin(fenSpeaker).game.step();
  assert.deepEqual(step.paragraphs, ['You stand at the gate.']);
  assert.ok(step.tags.includes('bg:gate'));
  assert.equal(step.ending, undefined);
});

test('remembers is false, then true after recordRun', () => {
  const memory = createMemory(blankStorage());
  assert.deepEqual(begin(fenSpeaker, memory).game.step().paragraphs, ['You stand at the gate.']);
  memory.recordRun({ ending: 'ending_01' });
  const again = begin(fenSpeaker, memory).game.step();
  assert.deepEqual(again.paragraphs, ['You stand at the gate.', 'You have been here before.']);
  assert.deepEqual(again.lines[1].tags, ['dejavu']);
});

test('roll uses the injected rng and reports the dice', () => {
  const win = begin(fenSpeaker, undefined, () => 0.99); // d20 = 20
  win.game.step();
  win.game.choose(0);
  const step = win.game.step();
  assert.ok(step.paragraphs[0].startsWith('The door gives.'));
  assert.deepEqual(
    { d20: step.roll.d20, success: step.roll.success, dc: step.roll.dc },
    { d20: 20, success: true, dc: 12 },
  );
  const lose = begin(fenSpeaker, undefined, () => 0); // d20 = 1
  lose.game.step();
  lose.game.choose(0);
  assert.ok(lose.game.step().paragraphs[0].startsWith('The door holds.'));
});

test('reaching the ending knot resolves it and records the run', () => {
  const { game, memory } = begin(fenShadow);
  game.step();
  game.choose(0); // slip past
  const end = game.step();
  assert.equal(end.ending, 'ending_05');
  assert.equal(memory.runs, 1);
  assert.ok(memory.endings.has('ending_05'));
  assert.ok(memory.secrets.has('back_door'));
  assert.equal(memory.fates.fate_lantern, 'lit');
  assert.ok(memory.remembers('back_door'));
});

test('story variables changed along the way reach the ending rules', () => {
  const { game } = begin(fenSpeaker);
  game.step();
  game.choose(1); // spill blood
  game.step();
  game.choose(0); // walk in
  assert.equal(game.step().ending, 'ending_01'); // ward too weak for the vigil
});

test('saveState and loadState restore the position', () => {
  const { game } = begin(fenShadow);
  game.step();
  const saved = game.saveState();
  game.choose(1);
  assert.ok(game.step().ending);
  const fresh = begin(fenShadow).game;
  fresh.loadState(saved);
  assert.deepEqual(texts(fresh.step()), ['Slip past the guard', 'Walk in', 'Spill blood']);
});

test('a finished run is not left saved, so Continue cannot record it twice', async () => {
  const { persistRun } = await import('../src/save.js');
  let saved = null;
  const store = { write: (text) => { saved = text; }, clear: () => { saved = null; } };
  const { game, memory } = begin(fenShadow);
  let step = game.step();
  persistRun(game, step, store);
  assert.ok(saved);
  game.choose(1);
  step = game.step();
  persistRun(game, step, store);
  assert.equal(step.ending, 'ending_05');
  assert.equal(memory.runs, 1);
  assert.equal(saved, null);
});

test('echoes starts from what the Vigil remembers', () => {
  const src = readFileSync(new URL('./fixtures/engine.ink', import.meta.url), 'utf8')
    .replace('VAR name = ""', 'VAR name = ""\nVAR echoes = 0')
    .replace('You stand at the gate. # bg:gate', 'You stand at the gate. # bg:gate\n{echoes} echoes.');
  const json = new Compiler(src, new CompilerOptions(null, [], false, (m, type) => { if (type >= 1) throw new Error(m); }, new JsonFileHandler({}))).Compile().ToJson();
  const play = (memory) => startGame({ storyJson: json, character: fenSpeaker, memory, rng: () => 0.5 }).step().paragraphs[1];
  const memory = createMemory(blankStorage());
  assert.equal(play(memory), '0 echoes.');
  memory.recordRun({ ending: 'ending_07', secrets: ['stone_hunger', 'pip_bound'] });
  assert.equal(play(memory), '4 echoes.');
});

const compile = (src) => new Compiler(src, new CompilerOptions(null, [], false, (m, type) => { if (type >= 1) throw new Error(m); }, new JsonFileHandler({}))).Compile().ToJson();
const tagHead = 'VAR might = 0\nVAR wits = 0\nVAR nerve = 0\nVAR presence = 0\nVAR luck = 0\nVAR fortune = 0\nVAR race = ""\nVAR cls = ""\nVAR name = ""\nVAR blood_spilled = false\n'
  + 'EXTERNAL has_tag(tag)\nEXTERNAL roll(stat, dc)\nEXTERNAL roll_tag(stat, dc, tag)\nEXTERNAL remembers(key)\nEXTERNAL learn_secret(key)\nEXTERNAL resolve_ending()\n';

test('spent points reach the story, luck and presence included', () => {
  const json = compile(`${tagHead}Hi.\n-> END\n`);
  const character = { name: 'Isen', race: 'keepborn', cls: 'speaker', points: { luck: 2, nerve: 1 } };
  const game = startGame({ storyJson: json, character, memory: createMemory(blankStorage()) });
  const vars = game.story.variablesState;
  assert.deepEqual(
    { might: vars.might, wits: vars.wits, nerve: vars.nerve, presence: vars.presence, luck: vars.luck },
    statsOf(character),
  );
  assert.equal(vars.presence, 3);
  assert.equal(vars.luck, 2);
});

test('roll_tag adds two only when the tag fits the stat', () => {
  const json = compile(`${tagHead}{ roll_tag("presence", 13, "persuade"): Yes. | No. }\n-> END\n`);
  const play = (character) => {
    const game = startGame({ storyJson: json, character, memory: createMemory(blankStorage()), rng: () => 0.5 });
    return game.step().roll;
  };
  // d20 11; a Fenfolk Speaker has presence 2.
  assert.deepEqual(play(fenSpeaker), {
    stat: 'presence', dc: 13, d20: 11, bonus: 6, tagBonus: 2, tag: 'persuade', total: 17, success: true,
  });
  const blade = play({ name: 'Isen', race: 'fenfolk', cls: 'blade' });
  assert.equal(blade.tagBonus, 0);
  assert.equal(blade.bonus, 0);
  assert.equal(blade.total, 11);
  assert.equal(blade.success, false);
  // A tag that belongs to another stat gives nothing.
  const wrong = compile(`${tagHead}{ roll_tag("might", 13, "persuade"): Yes. | No. }\n-> END\n`);
  const game = startGame({ storyJson: wrong, character: fenSpeaker, memory: createMemory(blankStorage()), rng: () => 0.5 });
  assert.equal(game.step().roll.tagBonus, 0);
});

test('a plain roll doubles the stat and records no tag', () => {
  const json = compile(`${tagHead}{ roll("nerve", 13): Yes. | No. }\n-> END\n`);
  const game = startGame({ storyJson: json, character: fenShadow, memory: createMemory(blankStorage()), rng: () => 0.5 });
  assert.deepEqual(game.step().roll, {
    stat: 'nerve', dc: 13, d20: 11, bonus: 6, tagBonus: 0, tag: null, total: 17, success: true,
  });
});

test('difficulty moves the DC of every roll: still -3, rising 0, black +3, old characters count as rising', () => {
  const json = compile(`${tagHead}{ roll("nerve", 13): Yes. | No. }\n-> END\n`);
  const dcFor = (difficulty) => startGame({
    storyJson: json, character: { ...fenShadow, ...(difficulty && { difficulty }) }, memory: createMemory(blankStorage()), rng: () => 0.5,
  }).step().roll.dc;
  assert.equal(dcFor('still'), 10);
  assert.equal(dcFor('rising'), 13);
  assert.equal(dcFor('black'), 16);
  assert.equal(dcFor(undefined), 13);
  assert.equal(dcFor('nonsense'), 13);
});

test('roll_tag shifts the DC too, and the story can read the difficulty', () => {
  const json = compile(`${tagHead}VAR difficulty = "rising"\n{ roll_tag("presence", 13, "persuade"): Yes. | No. } {difficulty}\n-> END\n`);
  const game = startGame({
    storyJson: json, character: { ...fenSpeaker, difficulty: 'black' }, memory: createMemory(blankStorage()), rng: () => 0.5,
  });
  const step = game.step();
  assert.equal(step.roll.dc, 16);
  assert.match(step.paragraphs.join(' '), /black/);
});
