import { test } from 'node:test';
import assert from 'node:assert/strict';
import { compileInk } from '../scripts/compile-ink.mjs';
import { startGame } from '../src/engine.js';
import { createMemory } from '../src/rules/memory.js';

test('main.ink compiles and plays to an ending', () => {
  const { json, problems } = compileInk();
  assert.deepEqual(problems, []);
  const memory = createMemory({ getItem: () => null, setItem() {}, removeItem() {} });
  const game = startGame({ storyJson: json, character: { name: 'Isen', race: 'fenfolk', cls: 'speaker' }, memory });
  let step = game.step();
  assert.ok(step.paragraphs.length > 0);
  for (let i = 0; i < 20 && !step.ending; i++) {
    game.choose(step.choices[0].index);
    step = game.step();
  }
  assert.ok(step.ending);
});
