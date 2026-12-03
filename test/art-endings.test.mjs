import { test } from 'node:test';
import assert from 'node:assert/strict';
import { buildSheet } from '../art/sprite.js';
import palettes from '../art/palette.js';
import { ENDING_RULES } from '../src/rules/endings.js';
import endings from '../art/sprites/endings.js';

const byName = new Map(endings.map((s) => [s.name, s]));

test('every ending the gallery lists has a picture', () => {
  const ids = ENDING_RULES.map((r) => r.id).sort();
  assert.equal(ids.length, 12);
  assert.deepEqual([...byName.keys()].sort(), ids);
});

test('ending pictures are 160x90 on every frame', () => {
  for (const sprite of endings) {
    const { meta } = buildSheet(sprite);
    assert.deepEqual([meta.frameW, meta.frameH], [160, 90], sprite.name);
    for (const rows of sprite.frames) {
      assert.equal(rows.length, 90, sprite.name);
      for (const row of rows) assert.equal(row.length, 160, sprite.name);
    }
  }
});

test('ending pictures use only the shared palette and fill the whole frame', () => {
  const keys = new Set(Object.keys(palettes.hollow));
  for (const sprite of endings) {
    assert.equal(sprite.palette, 'hollow', sprite.name);
    sprite.frames.forEach((rows, f) => {
      for (const row of rows) {
        for (const ch of row) assert.ok(keys.has(ch), `${sprite.name} frame ${f}: "${ch}" is not in the palette`);
      }
    });
  }
});

test('a looping picture only moves a little between frames', () => {
  for (const sprite of endings) {
    const [first, ...rest] = sprite.frames;
    for (const rows of rest) {
      let changed = 0;
      rows.forEach((row, y) => {
        for (let x = 0; x < row.length; x++) if (row[x] !== first[y][x]) changed++;
      });
      assert.ok(changed > 0, `${sprite.name}: a frame identical to the first`);
      assert.ok(changed < 160 * 90 * 0.08, `${sprite.name}: ${changed} pixels change between frames`);
    }
  }
});
