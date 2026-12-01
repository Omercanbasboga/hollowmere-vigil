import { test } from 'node:test';
import assert from 'node:assert/strict';
import { Story } from 'inkjs';
import { compileInk } from '../scripts/compile-ink.mjs';

test('main.ink compiles and plays its first line', () => {
  const { json, problems } = compileInk();
  assert.deepEqual(problems, []);
  const story = new Story(json);
  const text = story.Continue().trim();
  assert.ok(text.length > 0);
});
