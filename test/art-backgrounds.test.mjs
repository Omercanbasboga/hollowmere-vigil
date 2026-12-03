import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readdirSync, readFileSync } from 'node:fs';
import { buildSheet } from '../art/sprite.js';
import palettes from '../art/palette.js';
import backgrounds from '../art/sprites/backgrounds.js';

const storyDir = new URL('../src/story/', import.meta.url);
const tagged = new Set();
for (const file of readdirSync(storyDir).filter((f) => f.endsWith('.ink'))) {
  for (const [, name] of readFileSync(new URL(file, storyDir), 'utf8').matchAll(/#\s*bg:\s*([a-z0-9_-]+)/g)) tagged.add(name);
}
const byName = new Map(backgrounds.map((s) => [s.name, s]));

test('every bg tag in the story has a banner sheet under the same name, and nothing extra', () => {
  assert.ok(tagged.size >= 19, `found only ${tagged.size} bg tags`);
  assert.deepEqual([...byName.keys()].sort(), [...tagged].sort());
});

test('banners are 160x90 with one to four frames', () => {
  for (const sprite of backgrounds) {
    const { meta } = buildSheet(sprite);
    assert.equal(meta.frameW, 160, sprite.name);
    assert.equal(meta.frameH, 90, sprite.name);
    assert.ok(meta.frames >= 1 && meta.frames <= 4, `${sprite.name} has ${meta.frames} frames`);
    if (sprite.durations) assert.equal(sprite.durations.length, meta.frames, sprite.name);
  }
});

test('banners only use colours from the shared palette', () => {
  const keys = new Set(Object.keys(palettes.hollow));
  for (const sprite of backgrounds) {
    assert.equal(sprite.palette, 'hollow');
    for (const [f, rows] of sprite.frames.entries()) {
      for (const row of rows) {
        for (const ch of row) assert.ok(keys.has(ch), `${sprite.name} frame ${f} uses "${ch}"`);
      }
    }
  }
});

test('an animated banner moves only a small part of the picture', () => {
  for (const sprite of backgrounds.filter((s) => s.frames.length > 1)) {
    const [first, ...rest] = sprite.frames;
    for (const [i, rows] of rest.entries()) {
      let changed = 0;
      rows.forEach((row, y) => { for (let x = 0; x < row.length; x++) if (row[x] !== first[y][x]) changed++; });
      const share = changed / (160 * 90);
      assert.ok(share > 0, `${sprite.name} frame ${i + 1} is identical to frame 0`);
      assert.ok(share < 0.3, `${sprite.name} frame ${i + 1} changes ${(share * 100).toFixed(1)}% of the picture`);
    }
  }
});

test('the scene kit paints the same picture every time', async () => {
  const again = (await import('../art/sprites/backgrounds.js?again')).default;
  for (const sprite of again) assert.deepEqual(sprite.frames, byName.get(sprite.name).frames, sprite.name);
});
