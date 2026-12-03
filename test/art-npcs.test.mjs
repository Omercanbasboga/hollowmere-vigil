import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, readdirSync } from 'node:fs';
import { buildSheet } from '../art/sprite.js';
import palettes from '../art/palette.js';
import { IDLE_DURATIONS } from '../art/portrait.js';

const NPCS = ['pip', 'ilse', 'corran', 'reeve', 'agathe'];
const CREATURES = ['grave-moth', 'serpent', 'drowspawn', 'bonewretch', 'ashling'];
const load = async (name) => (await import(`../art/sprites/${name}.js`)).default;

const npcs = Object.fromEntries(await Promise.all(NPCS.map(async (n) => [n, await load(n)])));
const creatures = Object.fromEntries(await Promise.all(CREATURES.map(async (n) => [n, await load(n)])));

// Transparent pixels that cannot be reached from the edge of the frame, inside box [x0, y0, x1, y1].
function holes(rows, [x0, y0, x1, y1] = [0, 0, rows[0].length - 1, rows.length - 1]) {
  const h = rows.length;
  const w = rows[0].length;
  const seen = rows.map((row) => [...row].map(() => false));
  const queue = [];
  for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) {
    if ((x === 0 || y === 0 || x === w - 1 || y === h - 1) && rows[y][x] === '.') {
      seen[y][x] = true;
      queue.push([x, y]);
    }
  }
  while (queue.length) {
    const [x, y] = queue.pop();
    for (const [dx, dy] of [[1, 0], [-1, 0], [0, 1], [0, -1]]) {
      const nx = x + dx;
      const ny = y + dy;
      if (nx < 0 || ny < 0 || nx >= w || ny >= h || seen[ny][nx] || rows[ny][nx] !== '.') continue;
      seen[ny][nx] = true;
      queue.push([nx, ny]);
    }
  }
  const found = [];
  for (let y = y0; y <= y1; y++) for (let x = x0; x <= x1; x++) {
    if (rows[y][x] === '.' && !seen[y][x]) found.push(`${x},${y}`);
  }
  return found;
}

test('village portraits are 48x48 sheets named <who>-calm, breathing on the player clock', () => {
  for (const n of NPCS) {
    const sprite = npcs[n];
    assert.equal(sprite.name, `${n}-calm`);
    const { meta } = buildSheet(sprite);
    assert.deepEqual([meta.frameW, meta.frameH, meta.frames], [48, 48, 6], n);
    assert.deepEqual(sprite.durations, IDLE_DURATIONS, n);
    // Frames 1 to 3 are the breath, 4 and 5 the blink: all differ from the rest frame.
    const [rest, up, full, down, shut, half] = sprite.frames;
    assert.notDeepEqual(up, rest, `${n} breath`);
    assert.notDeepEqual(full, up, `${n} full breath`);
    assert.deepEqual(down, up, `${n} breath out`);
    for (const lids of [shut, half]) {
      assert.notDeepEqual(lids, rest, `${n} blink`);
      // The blink touches the eyes only, so nothing below the face moves with it.
      assert.deepEqual(lids.slice(24), rest.slice(24), `${n} blink moves more than the eyes`);
    }
  }
});

test('creatures are square sheets named <who>, with an idle loop', () => {
  for (const n of CREATURES) {
    const sprite = creatures[n];
    assert.equal(sprite.name, n);
    const { meta } = buildSheet(sprite);
    assert.ok([32, 48].includes(meta.frameW) && meta.frameW === meta.frameH, `${n} is ${meta.frameW}x${meta.frameH}`);
    assert.ok(meta.frames >= 4, `${n} has ${meta.frames} frames`);
    assert.equal(meta.durations?.length, meta.frames, `${n} durations`);
    const distinct = new Set(sprite.frames.map((f) => f.join('\n')));
    assert.ok(distinct.size > 1, `${n} does not move`);
  }
});

test('village and creature sheets use only the shared palette', () => {
  const keys = new Set(Object.keys(palettes.hollow));
  for (const sprite of [...Object.values(npcs), ...Object.values(creatures)]) {
    sprite.frames.forEach((rows, f) => rows.forEach((row, y) => {
      for (const ch of row) assert.ok(ch === '.' || keys.has(ch), `${sprite.name} frame ${f} row ${y}: "${ch}"`);
    }));
  }
});

test('faces and bodies have no see-through holes', () => {
  for (const sprite of [...Object.values(npcs), creatures.drowspawn]) {
    sprite.frames.forEach((rows, f) => assert.deepEqual(holes(rows), [], `${sprite.name} frame ${f}`));
  }
  // The ashling thins to smoke below the chest, which is meant to show through.
  creatures.ashling.frames.forEach((rows, f) => assert.deepEqual(holes(rows, [0, 0, 47, 39]), [], `ashling frame ${f}`));
  // The bonewretch's ribs are open; its skull and hat are not.
  creatures.bonewretch.frames.forEach((rows, f) => assert.deepEqual(holes(rows, [9, 2, 38, 27]), [], `bonewretch frame ${f}`));
});

// scene.js loads `<who>-<state>` and then `<who>`, so every portrait tag in the story needs one of them.
test('every portrait tag in the story has a sheet', async () => {
  const names = new Set();
  for (const file of readdirSync(new URL('../art/sprites/', import.meta.url)).filter((f) => f.endsWith('.js'))) {
    for (const s of [(await import(`../art/sprites/${file}`)).default].flat()) names.add(s.name);
  }
  const dir = new URL('../src/story/', import.meta.url);
  const tags = new Set();
  for (const file of readdirSync(dir).filter((f) => f.endsWith('.ink'))) {
    for (const [, who, state = 'calm'] of readFileSync(new URL(file, dir), 'utf8').matchAll(/#\s*portrait:([a-z-]+)(?::([a-z]+))?/g)) {
      if (who !== 'player' && who !== 'none') tags.add(`${who}:${state}`);
    }
  }
  assert.ok(tags.size >= 10);
  for (const tag of tags) {
    const [who, state] = tag.split(':');
    assert.ok(names.has(`${who}-${state}`) || names.has(who), `no sheet for # portrait:${tag}`);
  }
});
