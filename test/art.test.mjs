import { test } from 'node:test';
import assert from 'node:assert/strict';
import { inflateSync } from 'node:zlib';
import { encodePNG } from '../art/png.js';
import { buildSheet } from '../art/sprite.js';
import palettes from '../art/palette.js';

const SIGNATURE = Buffer.from([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]);

// Returns width, height and the raw RGBA bytes of a PNG made by encodePNG.
function decode(png) {
  const chunks = {};
  for (let at = 8; at < png.length; ) {
    const len = png.readUInt32BE(at);
    chunks[png.toString('latin1', at + 4, at + 8)] = png.subarray(at + 8, at + 8 + len);
    at += 12 + len;
  }
  const w = chunks.IHDR.readUInt32BE(0);
  const h = chunks.IHDR.readUInt32BE(4);
  const raw = inflateSync(chunks.IDAT);
  const rgba = Buffer.alloc(w * h * 4);
  for (let y = 0; y < h; y++) raw.copy(rgba, y * w * 4, y * (w * 4 + 1) + 1, (y + 1) * (w * 4 + 1));
  return { w, h, rgba, chunks };
}

const pixel = (img, x, y) => [...img.rgba.subarray((y * img.w + x) * 4, (y * img.w + x) * 4 + 4)];

test('encodePNG writes a valid signature and header', () => {
  const png = encodePNG(3, 2, new Uint8Array(3 * 2 * 4));
  assert.deepEqual(png.subarray(0, 8), SIGNATURE);
  const img = decode(png);
  assert.equal(img.w, 3);
  assert.equal(img.h, 2);
  assert.ok('IEND' in img.chunks);
});

test('encodePNG keeps pixel data intact', () => {
  const rgba = Uint8Array.from([255, 0, 0, 255, 0, 0, 255, 128, 1, 2, 3, 0, 9, 8, 7, 255]);
  const img = decode(encodePNG(2, 2, rgba));
  assert.deepEqual([...img.rgba], [...rgba]);
});

test('encodePNG rejects a buffer of the wrong length', () => {
  assert.throws(() => encodePNG(2, 2, new Uint8Array(5)), /length/);
});

test('the hollow palette has valid colours and keeps . free', () => {
  const hollow = palettes.hollow;
  assert.ok(hollow);
  assert.ok(!('.' in hollow));
  for (const [key, hex] of Object.entries(hollow)) {
    assert.equal(key.length, 1);
    assert.match(hex, /^#[0-9a-f]{6}([0-9a-f]{2})?$/i);
  }
});

const rows = (...r) => r;
const base = (extra = {}) => ({
  name: 'dot',
  size: [4, 4],
  palette: 'hollow',
  frames: [
    rows('a...', '.a..', '..a.', '...a'),
    rows('...a', '..a.', '.a..', 'a...'),
  ],
  ...extra,
});

test('buildSheet lays frames side by side', () => {
  const { png, meta } = buildSheet(base());
  const img = decode(png);
  assert.equal(img.w, 8);
  assert.equal(img.h, 4);
  assert.deepEqual(meta, { frameW: 4, frameH: 4, frames: 2, fps: 6 });
  assert.deepEqual(pixel(img, 0, 0), [0x12, 0x14, 0x1c, 255]);
  assert.equal(pixel(img, 1, 0)[3], 0);
  assert.deepEqual(pixel(img, 7, 0), [0x12, 0x14, 0x1c, 255]);
});

test('fps comes from the sprite source', () => {
  assert.equal(buildSheet(base({ fps: 10 })).meta.fps, 10);
});

test('unknown palette char names the sprite, row and column', () => {
  const bad = base({ frames: [rows('a...', '.a..', '..?.', '...a')] });
  assert.throws(() => buildSheet(bad), /dot.*row 2.*col 2.*"\?"/s);
});

test('unknown palette name throws', () => {
  assert.throws(() => buildSheet(base({ palette: 'nope' })), /dot.*palette.*nope/s);
});

test('frames with mismatched row lengths throw', () => {
  const bad = base({ frames: [rows('a...', '.a.', '..a.', '...a')] });
  assert.throws(() => buildSheet(bad), /dot.*row 1.*3.*4/s);
});

test('frames with the wrong row count throw', () => {
  const bad = base({ frames: [rows('a...', '.a..')] });
  assert.throws(() => buildSheet(bad), /dot.*2 rows.*4/s);
});

const layer = (name, frames) => ({ name, size: [4, 4], palette: 'hollow', frames });

test('layers composite in order and skip transparent pixels', () => {
  const under = layer('under', [rows('aaaa', 'aaaa', 'aaaa', 'aaaa')]);
  const over = layer('over', [rows('....', '.s..', '....', '....')]);
  const { png, meta } = buildSheet({ name: 'combo', layers: [under, over] });
  const img = decode(png);
  assert.equal(meta.frames, 1);
  assert.deepEqual(pixel(img, 0, 0), [0x12, 0x14, 0x1c, 255]);
  assert.deepEqual(pixel(img, 1, 1), [0xec, 0xe3, 0xcc, 255]);
});

test('a one-frame layer is reused for every frame of the base', () => {
  const under = layer('under', [rows('a...', '....', '....', '....'), rows('...a', '....', '....', '....')]);
  const over = layer('over', [rows('....', '....', '....', 's...')]);
  const { png, meta } = buildSheet({ name: 'combo', layers: [under, over], fps: 3 });
  const img = decode(png);
  assert.deepEqual(meta, { frameW: 4, frameH: 4, frames: 2, fps: 3 });
  assert.equal(pixel(img, 0, 3)[3], 255);
  assert.equal(pixel(img, 4, 3)[3], 255);
});

test('layers with different sizes throw', () => {
  const small = { name: 'small', size: [2, 2], palette: 'hollow', frames: [rows('aa', 'aa')] };
  const big = layer('big', [rows('aaaa', 'aaaa', 'aaaa', 'aaaa')]);
  assert.throws(() => buildSheet({ name: 'combo', layers: [big, small] }), /combo.*size/s);
});

test('layers with different frame counts throw', () => {
  const two = layer('two', [rows('a...', '....', '....', '....'), rows('...a', '....', '....', '....')]);
  const three = layer('three', [two.frames[0], two.frames[1], two.frames[0]]);
  assert.throws(() => buildSheet({ name: 'combo', layers: [two, three] }), /combo.*frames/s);
});

test('per-frame durations pass through to the metadata', () => {
  const { meta } = buildSheet(base({ durations: [500, 100] }));
  assert.deepEqual(meta.durations, [500, 100]);
  assert.equal('durations' in buildSheet(base()).meta, false);
});

test('durations must match the frame count', () => {
  assert.throws(() => buildSheet(base({ durations: [500] })), /dot.*durations/s);
});

test('stamp writes a patch over a copy of the rows', async () => {
  const { stamp } = await import('../art/frames.js');
  const rows = ['....', '....', '....'];
  assert.deepEqual(stamp(rows, 1, 1, ['ab', 'cd']), ['....', '.ab.', '.cd.']);
  assert.deepEqual(rows, ['....', '....', '....']);
});

test('lift raises the rows below a line by one and keeps the height', async () => {
  const { lift } = await import('../art/frames.js');
  assert.deepEqual(lift(['a', 'b', 'c', 'd'], 2), ['a', 'c', 'd', 'd']);
});

test('lift can stop above a row, leaving the rows below it in place', async () => {
  const { lift } = await import('../art/frames.js');
  assert.deepEqual(lift(['a', 'b', 'c', 'd', 'e'], 2, 4), ['a', 'c', 'd', 'd', 'e']);
});

test('a frame that is not a list of strings gets a named error', () => {
  assert.throws(() => buildSheet(base({ frames: ['a...'] })), /dot.*frame 0.*rows/s);
  assert.throws(() => buildSheet(base({ frames: [rows('a...', 4, '..a.', '...a')] })), /dot.*frame 0.*row 1/s);
});

test('durations must all be positive numbers', () => {
  assert.throws(() => buildSheet(base({ durations: [500, 0] })), /dot.*durations.*1/s);
  assert.throws(() => buildSheet(base({ durations: [500, -20] })), /dot.*durations/s);
  assert.throws(() => buildSheet(base({ durations: [500, 'slow'] })), /dot.*durations/s);
});

test('stamp refuses a patch that runs off the rows', async () => {
  const { stamp } = await import('../art/frames.js');
  assert.throws(() => stamp(['....', '....'], 0, 1, ['ab', 'cd']), /stamp.*row 2/s);
  assert.throws(() => stamp(['....', '....'], 0, -1, ['ab']), /stamp.*row -1/s);
});
