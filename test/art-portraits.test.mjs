import { test } from 'node:test';
import assert from 'node:assert/strict';
import { buildSheet } from '../art/sprite.js';
import { IDLE_DURATIONS } from '../art/portrait.js';

const RACES = ['keepborn', 'fenfolk', 'ashen', 'barrowkin', 'hollowtouched'];
const CLASSES = ['blade', 'rite', 'shadow', 'speaker', 'mender'];
const load = async (name) => (await import(`../art/sprites/${name}.js`)).default;

const bases = Object.fromEntries(await Promise.all(RACES.map(async (r) => [r, await load(`${r}-base`)])));
const outfits = Object.fromEntries(await Promise.all(CLASSES.map(async (c) => [c, await load(`${c}-outfit`)])));
const wound = await load('wound');

const at = (rows, x, y) => rows[y][x];
const filled = (rows, x, y) => at(rows, x, y) !== '.';

test('each race and calling has a 48x48 sheet named the way the game loads it', () => {
  for (const r of RACES) assert.equal(bases[r].name, `${r}-base`);
  for (const c of CLASSES) assert.equal(outfits[c].name, `${c}-outfit`);
  assert.equal(wound.name, 'wound');
  for (const sprite of [...Object.values(bases), ...Object.values(outfits), wound]) {
    const { meta } = buildSheet(sprite);
    assert.deepEqual([meta.frameW, meta.frameH, meta.frames], [48, 48, 6], sprite.name);
  }
});

// The game times every layer off the first one, so they all have to agree or a composite tears.
test('portrait layers share the breathing timing', () => {
  for (const sprite of [...Object.values(bases), ...Object.values(outfits), wound]) {
    assert.deepEqual(sprite.durations, IDLE_DURATIONS, sprite.name);
  }
});

test('the breath rises and falls through the loop, and the blink comes after it', () => {
  for (const sprite of [...Object.values(bases), ...Object.values(outfits)]) {
    const [rest, up, full, down, shut, half] = sprite.frames;
    assert.deepEqual(up, down, `${sprite.name} breathes out the way it breathed in`);
    for (const breath of [up, full]) assert.notDeepEqual(breath, rest, `${sprite.name} breath`);
    assert.notDeepEqual(full, up, `${sprite.name} full breath`);
    // The head holds still while the chest moves.
    assert.deepEqual(full.slice(0, 32), rest.slice(0, 32), `${sprite.name} head moves with the breath`);
    for (const lids of [shut, half]) assert.deepEqual(lids.slice(24), rest.slice(24), `${sprite.name} blink moves more than the eyes`);
  }
});

test('every race and calling composite builds, wounded too', () => {
  for (const r of RACES) {
    for (const c of CLASSES) {
      const { meta } = buildSheet({ name: `${r}-${c}`, layers: [bases[r], outfits[c], wound] });
      assert.equal(meta.frames, 6);
    }
  }
});

test('every race has its eyes on the same pixels, so the wound and outfits line up', () => {
  for (const r of RACES) {
    const open = bases[r].frames[0];
    for (const x of [18, 19, 20, 21, 26, 27, 28, 29]) {
      assert.ok(filled(open, x, 19) && filled(open, x, 20), `${r} eye at ${x}`);
    }
    // The blink really closes the eyes, and the frame after it has them half open.
    const [shut, half] = bases[r].frames.slice(4);
    assert.notDeepEqual(shut.slice(18, 21), open.slice(18, 21), `${r} blink`);
    assert.notDeepEqual(half.slice(18, 21), open.slice(18, 21), `${r} half open`);
    assert.notDeepEqual(half.slice(18, 21), shut.slice(18, 21), `${r} half open is not shut`);
  }
});

test('the wound uses no skin colours and leaves the eyes alone', () => {
  const skin = /[0-47-9C-N]/;
  for (const frame of wound.frames) {
    for (const row of frame) assert.doesNotMatch(row, skin);
    for (const y of [19, 20]) {
      for (const x of [18, 19, 20, 21, 26, 27, 28, 29]) assert.equal(at(frame, x, y), '.', `wound over eye at ${x},${y}`);
    }
  }
});

// Below the chin, and on every row of a hood, the head and hair have to stay inside the outfit's outline.
test('outfits cover the base body and nothing pokes out past their edges', () => {
  for (const r of RACES) {
    for (const c of CLASSES) {
      const hooded = filled(outfits[c].frames[0], 8, 20);
      bases[r].frames.forEach((base, f) => {
        const over = outfits[c].frames[f];
        for (let y = 0; y < 48; y++) {
          const xs = [...over[y]].flatMap((ch, x) => (ch === '.' ? [] : [x]));
          for (let x = 0; x < 48; x++) {
            if (!filled(base, x, y) || filled(over, x, y)) continue;
            assert.ok(y < 36, `${r} under ${c}: base shows at ${x},${y} in frame ${f}`);
            if (xs.length && (hooded || y >= 29)) {
              assert.ok(x > xs[0] && x < xs[xs.length - 1], `${r} under ${c}: base pokes out at ${x},${y} in frame ${f}`);
            }
          }
        }
      });
    }
  }
});

test('Fenfolk fins still show under every outfit', () => {
  const base = bases.fenfolk.frames[0];
  for (const c of CLASSES) {
    const over = outfits[c].frames[0];
    for (const [from, to] of [[8, 12], [35, 39]]) {
      let showing = 0;
      for (let y = 13; y <= 22; y++) {
        for (let x = from; x <= to; x++) if (filled(base, x, y) && !filled(over, x, y)) showing++;
      }
      assert.ok(showing >= 4, `${c} hides a fin (${showing} pixels showing at ${from}-${to})`);
    }
  }
});
