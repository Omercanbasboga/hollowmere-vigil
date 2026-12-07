import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readdirSync, readFileSync } from 'node:fs';
import { createFx, FX_SIZE } from '../src/ui/fx.js';
import { FX_SCENES } from '../src/ui/fx-scenes.js';

const storyDir = new URL('../src/story/', import.meta.url);
const tagged = new Set();
for (const file of readdirSync(storyDir).filter((f) => f.endsWith('.ink'))) {
  for (const [, name] of readFileSync(new URL(file, storyDir), 'utf8').matchAll(/#\s*bg:\s*([a-z0-9_-]+)/g)) tagged.add(name);
}

function fakeCanvas(w, h) {
  const ctx = new Proxy({}, {
    get: (t, k) => (k === 'createImageData' ? (iw, ih) => ({ data: new Uint8ClampedArray(iw * ih * 4) }) : t[k] ?? (() => {})),
    set: (t, k, v) => { t[k] = v; return true; },
  });
  return { width: w, height: h, style: {}, getContext: () => ctx, setAttribute() {}, remove() { this.removed = true; } };
}

function setup(opts = {}) {
  const calls = { raf: 0, caf: 0 };
  const listeners = new Set();
  const doc = {
    hidden: false,
    addEventListener: (_, fn) => listeners.add(fn),
    removeEventListener: (_, fn) => listeners.delete(fn),
  };
  const host = { append() {} };
  const queue = [];
  const fx = createFx(host, {
    doc,
    makeCanvas: fakeCanvas,
    raf: (fn) => { calls.raf++; queue.push(fn); return queue.length; },
    caf: () => { calls.caf++; },
    ...opts,
  });
  return { fx, calls, listeners, doc, queue };
}

test('an unknown scene is a no-op: hidden overlay, no loop, no listener', () => {
  const { fx, calls, listeners } = setup();
  fx.setScene('nowhere');
  assert.equal(fx.canvas.style.display, 'none');
  assert.equal(calls.raf, 0);
  assert.equal(listeners.size, 0);
});

test('reduced motion draws one frame and never asks for an animation frame', () => {
  const { fx, calls, listeners } = setup({ reduceMotion: true });
  fx.setScene('gate');
  fx.resume();
  assert.equal(fx.canvas.style.display, '');
  assert.equal(calls.raf, 0);
  assert.equal(listeners.size, 0);
});

test('animated scenes loop, pause when the tab hides, and clean up on destroy', () => {
  const { fx, calls, listeners, doc, queue } = setup();
  fx.setScene('shrine');
  assert.equal(calls.raf, 1);
  assert.equal(listeners.size, 1);
  queue.shift()(1000);
  assert.equal(calls.raf, 2);
  doc.hidden = true;
  [...listeners][0]();
  assert.equal(calls.caf, 1);
  doc.hidden = false;
  [...listeners][0]();
  assert.equal(calls.raf, 3);
  fx.destroy();
  assert.equal(listeners.size, 0);
  assert.equal(fx.canvas.removed, true);
  fx.setScene('gate');
  assert.equal(calls.raf, 3);
});

test('the loop tears itself down once the scene is gone', () => {
  let alive = true;
  const { fx, calls, listeners, queue } = setup({ isAlive: () => alive });
  fx.setScene('fen');
  queue.shift()(500);
  alive = false;
  queue.shift()(700);
  assert.equal(fx.canvas.removed, true);
  assert.equal(listeners.size, 0);
  assert.equal(calls.raf, 2);
});

test('changing scenes does not stack listeners', () => {
  const { fx, listeners } = setup();
  for (const name of Object.keys(FX_SCENES)) fx.setScene(name);
  assert.equal(listeners.size, 1);
});

test('every fx scene is a real bg name from the ink tags', () => {
  for (const name of Object.keys(FX_SCENES)) assert.ok(tagged.has(name), `${name} is not a bg tag`);
});

test('lights, rays and particles stay inside 160x90', () => {
  const inside = (x, y, what) => {
    assert.ok(x >= 0 && x < FX_SIZE.w && y >= 0 && y < FX_SIZE.h, `${what} at ${x},${y}`);
  };
  for (const [name, def] of Object.entries(FX_SCENES)) {
    assert.ok(def.vignette >= 0.25 && def.vignette <= 0.4, `${name} vignette`);
    for (const l of def.lights ?? []) {
      inside(l.x, l.y, `${name} light`);
      assert.ok(l.r >= 2 && l.r <= 40, `${name} light radius`);
      assert.ok(l.flicker >= 0 && l.flicker <= 1, `${name} flicker`);
    }
    for (const r of def.rays ?? []) {
      inside(r.x, r.y, `${name} ray`);
      assert.ok(r.w >= 1 && r.w <= 20 && r.alpha > 0 && r.alpha <= 0.3, `${name} ray size`);
    }
    for (const pulse of def.pulses ?? []) {
      inside(pulse.x, pulse.y, `${name} pulse`);
      assert.ok(pulse.r >= 4 && pulse.r <= 40 && pulse.alpha > 0 && pulse.alpha <= 0.4, `${name} pulse size`);
    }
    let total = 0;
    for (const g of [].concat(def.particles ?? [])) {
      total += g.n;
      if (g.area) {
        const [x0, y0, x1, y1] = g.area;
        inside(x0, y0, `${name} particle area`);
        assert.ok(x1 <= FX_SIZE.w && y1 <= FX_SIZE.h && x1 > x0 && y1 > y0, `${name} particle area`);
      }
      for (const x of g.xs ?? []) inside(x, 0, `${name} drip`);
      for (const [x, y] of g.points ?? []) inside(x, y, `${name} point`);
    }
    assert.ok(total <= 24, `${name} has ${total} particles`);
  }
});

test('a luck flash plays a few frames, even over a scene with no light of its own', () => {
  const { fx, calls, queue } = setup();
  fx.setScene('nowhere');
  fx.flash('good');
  assert.equal(fx.canvas.style.display, '');
  assert.equal(calls.raf, 1);
  let now = 1000;
  while (queue.length && now < 5000) { queue.shift()(now); now += 100; }
  assert.equal(queue.length, 0, 'the flash ends by itself');
  assert.equal(fx.canvas.style.display, 'none');
  fx.flash('bad');
  assert.equal(calls.raf > 1, true);
});

test('a luck flash keeps the scene loop going afterwards', () => {
  const { fx, queue } = setup();
  fx.setScene('shrine');
  fx.flash('bad');
  let now = 1000;
  for (let i = 0; i < 20; i++) { queue.shift()(now); now += 100; }
  assert.equal(queue.length, 1);
  assert.equal(fx.canvas.style.display, '');
});

test('reduced motion skips the luck flash', () => {
  const { fx, calls } = setup({ reduceMotion: true });
  fx.setScene('nowhere');
  fx.flash('good');
  assert.equal(calls.raf, 0);
  assert.equal(fx.canvas.style.display, 'none');
});
