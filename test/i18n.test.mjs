import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, readdirSync } from 'node:fs';
import { Compiler, CompilerOptions, JsonFileHandler } from 'inkjs/full';
import { compileInk } from '../scripts/compile-ink.mjs';
import { startGame } from '../src/engine.js';
import { createSettings, languageFor } from '../src/settings.js';
import en from '../src/text/en.js';
import tr from '../src/text/tr.js';
import { setLanguage, t } from '../src/text/index.js';
import { shapeOf, namedContainers, tagsByContainer, externals, firstDifference } from './helpers/ink-shape.mjs';
import { blankStorage, emptyMemory } from './helpers/memory-keys.mjs';
import { seeded } from './helpers/prng.mjs';
import { RACES, CLASSES } from './helpers/walk.mjs';

const english = compileInk('en');
const turkish = compileInk('tr');
const enShape = shapeOf(english.json);
const trShape = shapeOf(turkish.json);

function compileSource(source) {
  const options = new CompilerOptions(null, [], false, (m, type) => { if (type >= 1) throw new Error(m); }, new JsonFileHandler({}));
  return new Compiler(source, options).Compile().ToJson();
}
const fixture = (name) => readFileSync(new URL(`./fixtures/${name}.ink`, import.meta.url), 'utf8');

function sameText(a, b) {
  const only = (x, y) => x.filter((v) => !y.includes(v));
  return `only in English: ${only(a, b).slice(0, 5).join(', ') || '-'}; only in Turkish: ${only(b, a).slice(0, 5).join(', ') || '-'}`;
}

test('both stories compile without warnings', () => {
  assert.deepEqual(english.problems, []);
  assert.deepEqual(turkish.problems, []);
});

test('the Turkish story has the same knots, stitches and labels', () => {
  const a = namedContainers(enShape);
  const b = namedContainers(trShape);
  assert.ok(a.length > 100);
  assert.deepEqual(b, a, sameText(a, b));
});

test('the Turkish story has the same variables and starting values', () => {
  assert.deepEqual(trShape.root.at(-1)['global decl'], enShape.root.at(-1)['global decl']);
  assert.deepEqual(trShape.listDefs, enShape.listDefs);
});

test('the Turkish story calls the same externals', () => {
  assert.deepEqual(externals(trShape), externals(enShape));
});

test('the Turkish story has the same tags in every container', () => {
  const a = tagsByContainer(enShape);
  const b = tagsByContainer(trShape);
  assert.deepEqual(Object.keys(b), Object.keys(a));
  for (const key of Object.keys(a)) assert.deepEqual(b[key], a[key], `tags differ in ${key || 'the top level'}`);
});

test('the whole structure matches, and a difference points at where it is', () => {
  const diff = firstDifference(enShape, trShape);
  assert.equal(diff, null, diff ?? '');
});

// What a translator might get wrong; each must be caught.
const BASE = '=== start ===\nHello.\n* [Go] You go. # sfx:click\n    -> next\n* [Stay] You stay.\n    -> next\n=== next ===\nThe end. # bg:yard\n-> END\n';
function drift(source) {
  return firstDifference(shapeOf(compileSource(BASE)), shapeOf(compileSource(source)));
}

test('the checker accepts rewritten text', () => {
  const same = '=== start ===\nMerhaba, dünya.\nYine de.\n* [Git] Gidiyorsun. # sfx:click\n    -> next\n* [Kal] Kalıyorsun.\n    -> next\n=== next ===\nSon. # bg:yard\n-> END\n';
  assert.equal(drift(same), null);
});

test('the checker catches a dropped choice', () => {
  const bad = BASE.replace('* [Stay] You stay.\n    -> next\n', '');
  assert.match(drift(bad), /^root/);
});

test('the checker catches a renamed knot', () => {
  assert.match(drift(BASE.replaceAll('next', 'sonraki')), /next|sonraki/);
});

test('the checker catches a changed tag', () => {
  assert.match(drift(BASE.replace('sfx:click', 'sfx:klik')), /sfx:/);
});

test('the checker catches a changed condition string', () => {
  const source = (word) => `VAR x = "with"\n=== start ===\nHi.\n* {x == "${word}"} [Go]\n    -> END\n* [Stay]\n    -> END\n`;
  const diff = firstDifference(shapeOf(compileSource(source('with'))), shapeOf(compileSource(source('ile'))));
  assert.match(diff, /with|ile/);
});

test('the checker catches a changed starting value and a choice that lost its brackets', () => {
  assert.notEqual(drift(BASE.replace('* [Go] You go.', '* Go [away] You go.')), null);
  const withVar = (v) => shapeOf(compileSource(`VAR door = "${v}"\n${BASE}`));
  assert.match(firstDifference(withVar('shut'), withVar('kapalı')), /global decl/);
});

test('the checker catches a dropped tag', () => {
  assert.notEqual(drift(BASE.replace(' # bg:yard', '')), null);
});

// STATUS.json says which files still hold the English text.
test('the Turkish folder mirrors the English files and says which are translated', () => {
  const dir = new URL('../src/story/', import.meta.url);
  const files = readdirSync(dir).filter((f) => f.endsWith('.ink')).sort();
  const status = JSON.parse(readFileSync(new URL('tr/STATUS.json', dir), 'utf8'));
  assert.deepEqual(Object.keys(status).sort(), files);
  assert.deepEqual(readdirSync(new URL('tr/', dir)).filter((f) => f.endsWith('.ink')).sort(), files);
  for (const file of files) {
    assert.ok(['en', 'tr'].includes(status[file]), `${file}: status must be "en" or "tr"`);
    const same = readFileSync(new URL(file, dir), 'utf8') === readFileSync(new URL(`tr/${file}`, dir), 'utf8');
    assert.equal(same, status[file] === 'en', `${file} is marked "${status[file]}" but ${same ? 'is identical to' : 'differs from'} the English file`);
  }
});

// UI copy
test('tr.js has exactly the keys of en.js', () => {
  const a = Object.keys(en);
  const b = Object.keys(tr);
  assert.deepEqual(b.sort(), a.sort(), sameText(a, b));
});

test('every placeholder in the English copy is in the Turkish line too', () => {
  const holes = (s) => (s.match(/\{\w+\}/g) ?? []).sort();
  for (const key of Object.keys(en)) assert.deepEqual(holes(tr[key]), holes(en[key]), key);
});

test('no Turkish line is empty', () => {
  for (const [key, line] of Object.entries(tr)) assert.ok(line.trim().length > 0, key);
});

test('t() follows the chosen language', () => {
  try {
    setLanguage('tr');
    assert.equal(t('gallery.runs.many', { runs: 3 }), '3 nöbet tutuldu');
    setLanguage('en');
    assert.equal(t('gallery.runs.many', { runs: 3 }), '3 vigils kept');
  } finally {
    setLanguage('en');
  }
});

// Language setting
test('the language defaults to the browser language and is remembered', () => {
  assert.equal(languageFor('tr-TR'), 'tr');
  assert.equal(languageFor('TR'), 'tr');
  assert.equal(languageFor('en-US'), 'en');
  assert.equal(languageFor(undefined), 'en');
  const storage = blankStorage();
  const first = createSettings(storage, 'tr-TR');
  assert.equal(first.values.lang, 'tr');
  first.update({ lang: 'en' });
  assert.equal(createSettings(storage, 'tr-TR').values.lang, 'en');
  assert.equal(createSettings(blankStorage(), 'de').values.lang, 'en');
});

test('a bad language value falls back instead of breaking', () => {
  const storage = blankStorage();
  storage.setItem('vigil-settings-v2', JSON.stringify({ lang: 'xx' }));
  assert.equal(createSettings(storage, 'tr').values.lang, 'tr');
});

// Switching language in the middle of a run
function allVariables(game) {
  const vars = game.story.variablesState;
  return Object.fromEntries(Object.keys(vars).map((name) => [name, typeof vars[name] === 'object' ? String(vars[name]) : vars[name]]));
}

test('switching language keeps the choices, the variables and the dice, and renews the text', () => {
  const enJson = compileSource(fixture('switch-en'));
  const trJson = compileSource(fixture('switch-tr'));
  const character = { name: 'Isen', race: 'fenfolk', cls: 'speaker' };
  const game = startGame({ storyJson: enJson, character, memory: emptyMemory(), rng: () => 0.5 });
  const first = game.step();
  assert.equal(first.roll.d20, 11);
  assert.deepEqual(first.choices.map((c) => c.text), ['Knock', 'Wait for  the old guard']);
  const before = allVariables(game);

  assert.equal(game.switchStory(trJson), 'kept');
  assert.deepEqual(game.currentChoices().map((c) => c.text), ['Kapıyı çal', 'Bekle:  eski nöbetçiyi']);
  assert.deepEqual(allVariables(game), before);

  // The saved run resumes in the other language too.
  game.choose(0);
  const second = game.step();
  assert.deepEqual(second.paragraphs, ['Kapıyı çalıyorsun.', 'Akşam oluyor.']);
  assert.deepEqual(second.choices.map((c) => c.text), ['Yine çal', 'Git']);
  assert.equal(game.switchStory(enJson), 'kept');
  assert.deepEqual(game.currentChoices().map((c) => c.text), ['Knock again', 'Leave']);
  assert.equal(game.story.variablesState.door, 'knocked');
});

test('a saved run is read back in the language that is chosen now', () => {
  const enJson = compileSource(fixture('switch-en'));
  const trJson = compileSource(fixture('switch-tr'));
  const character = { name: 'Isen', race: 'fenfolk', cls: 'speaker' };
  const game = startGame({ storyJson: enJson, character, memory: emptyMemory(), rng: () => 0.5 });
  game.step();
  const saved = game.saveState();
  const other = startGame({ storyJson: trJson, character, memory: emptyMemory(), rng: () => 0.5 });
  other.loadState(saved);
  assert.deepEqual(other.currentChoices().map((c) => c.text), ['Kapıyı çal', 'Bekle:  eski nöbetçiyi']);
});

test('a state that will not load restarts the current knot', (ctx) => {
  const enJson = compileSource(fixture('switch-en'));
  const trJson = compileSource(fixture('switch-tr'));
  const character = { name: 'Isen', race: 'fenfolk', cls: 'speaker' };
  const game = startGame({ storyJson: enJson, character, memory: emptyMemory(), rng: () => 0.5 });
  game.step();
  game.choose(0);
  game.step();
  const stateClass = Object.getPrototypeOf(game.story.state);
  ctx.mock.method(stateClass, 'LoadJson', () => { throw new Error('bad state'); }, { times: 1 });
  assert.equal(game.switchStory(trJson), 'restarted');
  const step = game.step();
  assert.deepEqual(step.paragraphs, ['Akşam oluyor.']);
  assert.deepEqual(step.choices.map((c) => c.text), ['Yine çal', 'Git']);
  assert.equal(game.story.variablesState.door, 'knocked');
  assert.equal(game.story.variablesState.name, 'Isen');
});

test('after a restart the game reads the restored variables', (ctx) => {
  const enJson = compileSource(fixture('switch-en'));
  const trJson = compileSource(fixture('switch-tr'));
  const character = { name: 'Isen', race: 'fenfolk', cls: 'speaker' };
  let seen = null;
  const resolveEnding = (vars) => { seen = vars; return 'ending_01'; };
  const game = startGame({ storyJson: enJson, character, memory: emptyMemory(), rng: () => 0.5, resolveEnding });
  game.step();
  game.choose(0);
  game.step();
  const stateClass = Object.getPrototypeOf(game.story.state);
  ctx.mock.method(stateClass, 'LoadJson', () => { throw new Error('bad state'); }, { times: 1 });
  assert.equal(game.switchStory(trJson), 'restarted');
  game.step();
  game.choose(0);
  game.step();
  assert.equal(seen.door, 'knocked');
  assert.equal(seen.name, 'Isen');
});

test('a switch that cannot load at the end of a run keeps the finished story', (ctx) => {
  const enJson = compileSource(fixture('switch-en'));
  const trJson = compileSource(fixture('switch-tr'));
  const character = { name: 'Isen', race: 'fenfolk', cls: 'speaker' };
  const game = startGame({ storyJson: enJson, character, memory: emptyMemory(), rng: () => 0.5 });
  game.step();
  game.choose(0);
  game.step();
  game.choose(0);
  assert.ok(game.step().ending);
  const stateClass = Object.getPrototypeOf(game.story.state);
  ctx.mock.method(stateClass, 'LoadJson', () => { throw new Error('bad state'); }, { times: 1 });
  assert.equal(game.switchStory(trJson), 'kept');
  assert.equal(game.story.canContinue, false);
  assert.deepEqual(game.currentChoices(), []);
});

test('a replay that needs more dice than were drawn falls back to the saved state', () => {
  const head = 'VAR might = 0\nVAR wits = 0\nVAR nerve = 0\nVAR presence = 0\nVAR luck = 0\nVAR race = ""\nVAR cls = ""\nVAR name = ""\nVAR blood_spilled = false\n'
    + 'EXTERNAL has_tag(tag)\nEXTERNAL roll(stat, dc)\nEXTERNAL remembers(key)\nEXTERNAL learn_secret(key)\nEXTERNAL resolve_ending()\n';
  const enJson = compileSource(head + '~ temp a = roll("might", 8)\n* {a} [Yes] -> END\n* {not a} [Other] -> END\n* [No] -> END\n');
  const trJson = compileSource(head + '~ temp a = roll("might", 8)\n~ temp b = roll("might", 8)\n* {b} [Evet] -> END\n* {not b} [Başka] -> END\n* [Hayır] -> END\n');
  const character = { name: 'Isen', race: 'fenfolk', cls: 'speaker' };
  const game = startGame({ storyJson: enJson, character, memory: emptyMemory(), rng: () => 0.5 });
  assert.deepEqual(game.step().choices.map((c) => c.text), ['Yes', 'No']);
  game.switchStory(trJson);
  assert.deepEqual(game.currentChoices().map((c) => c.text), ['Yes', 'No']);
});

test('switching language right after a class roll replays the same roll', () => {
  const head = 'VAR might = 0\nVAR wits = 0\nVAR nerve = 0\nVAR presence = 0\nVAR luck = 0\nVAR fortune = 0\nVAR race = ""\nVAR cls = ""\nVAR name = ""\nVAR blood_spilled = false\n'
    + 'EXTERNAL has_tag(tag)\nEXTERNAL roll(stat, dc)\nEXTERNAL roll_tag(stat, dc, tag)\nEXTERNAL remembers(key)\nEXTERNAL learn_secret(key)\nEXTERNAL resolve_ending()\n';
  const body = (yes, no, words) => `* [${words[0]}] -> talk\n* [${words[1]}] -> END\n=== talk ===\n{ roll_tag("presence", 17, "persuade"): ${yes} | ${no} }\n* {nerve >= 0} [${words[2]}] -> END\n`;
  const enJson = compileSource(head + body('He listens.', 'He turns away.', ['Talk', 'Leave', 'Go on']));
  const trJson = compileSource(head + body('Dinliyor.', 'Arkasını dönüyor.', ['Konuş', 'Git', 'Devam']));
  const character = { name: 'Isen', race: 'keepborn', cls: 'speaker', points: { presence: 1, might: 2 } };
  // Each draw differs, so a replay that draws anew would show.
  let n = 0;
  const rng = () => [0.3, 0.9, 0.05][n++ % 3];
  const game = startGame({ storyJson: enJson, character, memory: emptyMemory(), rng });
  game.step();
  game.choose(0);
  const step = game.step();
  assert.deepEqual(step.paragraphs, ['He listens.']);
  assert.deepEqual(step.roll, {
    stat: 'presence', dc: 17, d20: 7, bonus: 10, tagBonus: 2, tag: 'persuade', total: 17, success: true,
  });
  const before = game.lastRoll;
  assert.equal(game.switchStory(trJson), 'kept');
  assert.deepEqual(game.currentChoices().map((c) => c.text), ['Devam']);
  assert.deepEqual(game.lastRoll, before);
  assert.equal(n, 1);
  // Read back from a save, the replay finds the same roll too.
  const again = startGame({ storyJson: trJson, character, memory: emptyMemory(), rng: () => 0.99 });
  again.loadState(game.saveState());
  assert.deepEqual(again.currentChoices().map((c) => c.text), ['Devam']);
});

// The real story, English into Turkish and back, at random points.
test('the real story switches language at random points without losing anything', () => {
  const pick = seeded(77);
  for (let run = 0; run < 6; run++) {
    const race = RACES[run % RACES.length];
    const cls = CLASSES[(run * 2) % CLASSES.length];
    const rng = seeded(run + 1);
    const game = startGame({ storyJson: english.json, character: { name: 'Isen', race, cls }, memory: emptyMemory(), rng });
    let lang = 'en';
    const stopAt = 3 + Math.floor(pick() * 40);
    let step = game.step();
    for (let i = 0; i < 400 && step.ending === undefined; i++) {
      if (i === stopAt || i === stopAt * 2) {
        const expected = game.currentChoices();
        const expectedPaths = game.story.currentChoices.map((c) => c.targetPath?.toString());
        const vars = allVariables(game);
        const how = game.switchStory(lang === 'en' ? turkish.json : english.json);
        lang = lang === 'en' ? 'tr' : 'en';
        assert.equal(how, 'kept', `run ${run} step ${i}`);
        // The text changes with the language; the choices themselves (where each leads) must not.
        const shape = (cs) => cs.map((c) => ({ index: c.index, tags: c.tags }));
        assert.deepEqual(shape(game.currentChoices()), shape(expected), `run ${run} step ${i}: choices`);
        assert.deepEqual(game.story.currentChoices.map((c) => c.targetPath?.toString()), expectedPaths, `run ${run} step ${i}: choice targets`);
        assert.deepEqual(allVariables(game), vars, `run ${run} step ${i}: variables`);
      }
      if (step.choices.length === 0) assert.fail(`dead end in run ${run} step ${i}`);
      game.choose(step.choices[Math.floor(pick() * step.choices.length)].index);
      step = game.step();
    }
    assert.ok(step.ending, `run ${run} did not finish`);
  }
});
