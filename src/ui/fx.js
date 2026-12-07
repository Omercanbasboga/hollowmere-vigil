// Light and air over the banner: glow with stepped flicker, a few 1px particles,
// light shafts, vignette. One 160x90 canvas, shown at the same whole-number scale
// as the banner art. Nothing here blurs or smooths.
import { FX_SCENES } from './fx-scenes.js';

export const FX_SIZE = { w: 160, h: 90 };
const TICK_MS = 100; // flicker and particles move ten times a second
const MAX_PARTICLES = 24;
const BAYER = [0.125, 0.625, 0.875, 0.375];

function hex(color) {
  const n = parseInt(color.slice(1), 16);
  return [(n >> 16) & 255, (n >> 8) & 255, n & 255];
}

function rgba(color, a) {
  const [r, g, b] = hex(color);
  return `rgba(${r},${g},${b},${a})`;
}

function seeded(text) {
  let s = 2166136261;
  for (const ch of text) s = Math.imul(s ^ ch.charCodeAt(0), 16777619);
  return () => {
    s = (s + 0x6d2b79f5) | 0;
    let t = Math.imul(s ^ (s >>> 15), 1 | s);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

// Stepped noise in 0..2 for a light at a tick; no smooth curves.
function level(tick, i) {
  let x = Math.imul(tick + 1, 374761393) ^ Math.imul(i + 7, 668265263);
  x = Math.imul(x ^ (x >>> 13), 1274126177);
  return ((x ^ (x >>> 16)) >>> 0) % 3;
}

// Glow disc in three steps, with a checker dither on each step edge.
function glowPixels(r, color) {
  const size = r * 2 + 1;
  const data = new Uint8ClampedArray(size * size * 4);
  const [cr, cg, cb] = hex(color);
  const alphas = [0.1, 0.2, 0.32];
  for (let y = 0; y < size; y++) {
    for (let x = 0; x < size; x++) {
      const d = Math.hypot(x - r, y - r) / r;
      if (d > 1) continue;
      let band = d < 1 / 3 ? 2 : d < 2 / 3 ? 1 : 0;
      const edge = (d * 3) % 1;
      if (edge > 0.8 && band > 0 && (x + y) % 2) band -= 1;
      else if (edge < 0.15 && band < 2 && d > 0.05 && (x + y) % 2) band += 1;
      const o = (y * size + x) * 4;
      data[o] = cr; data[o + 1] = cg; data[o + 2] = cb;
      data[o + 3] = Math.round(alphas[band] * 255);
    }
  }
  return { size, data };
}

function vignettePixels(color, strength) {
  const { w, h } = FX_SIZE;
  const data = new Uint8ClampedArray(w * h * 4);
  const [cr, cg, cb] = hex(color);
  for (let y = 0; y < h; y++) {
    for (let x = 0; x < w; x++) {
      const d = Math.hypot((x - w / 2) / (w / 2), (y - h / 2) / (h / 2));
      const v = Math.min(1, Math.max(0, (d - 0.7) / 0.5)) * 4;
      const base = Math.floor(v);
      const lv = base + (v - base > BAYER[(y & 1) * 2 + (x & 1)] ? 1 : 0);
      const o = (y * w + x) * 4;
      data[o] = cr; data[o + 1] = cg; data[o + 2] = cb;
      data[o + 3] = Math.round(Math.min(lv, 4) / 4 * strength * 255);
    }
  }
  return data;
}

// Particles live in plain objects; step() moves them one tick, draw() paints them.
function makeParticles(group, rand, lightColor) {
  const n = Math.min(group.n ?? 0, MAX_PARTICLES);
  const [x0, y0, x1, y1] = group.area ?? [0, 0, FX_SIZE.w, FX_SIZE.h];
  const wind = group.wind ?? [0, 0];
  const at = () => [x0 + rand() * (x1 - x0), y0 + rand() * (y1 - y0)];
  const list = [];
  for (let i = 0; i < n; i++) {
    const [x, y] = group.points?.[i] ?? at();
    const life = group.life ?? 40;
    list.push({ x, y, age: Math.floor(rand() * life), life, phase: rand() * 6.28, wait: 5 + Math.floor(rand() * 25), fall: 0, state: 'wait', col: group.xs ? group.xs[i % group.xs.length] : x });
  }
  const color = group.color ?? lightColor ?? '#e8d9b0';

  function step(p) {
    p.age++;
    if (group.kind === 'dust') {
      p.x += wind[0] * (0.5 + Math.sin(p.phase + p.age * 0.08) * 0.5);
      p.y += wind[1] + Math.cos(p.phase + p.age * 0.05) * 0.12;
      if (p.x > x1) p.x = x0;
      if (p.x < x0) p.x = x1;
      if (p.y > y1) p.y = y0;
      if (p.y < y0) p.y = y1;
    } else if (group.kind === 'embers') {
      if (p.age >= p.life) { [p.x, p.y] = at(); p.age = 0; return; }
      p.y -= 0.5;
      p.x += Math.sin(p.phase + p.age * 0.3) * 0.25 + wind[0];
    } else if (group.kind === 'mist') {
      p.x += wind[0];
      if (p.x > x1 + 2) p.x = x0 - 2;
      if (p.x < x0 - 2) p.x = x1 + 2;
    } else if (group.kind === 'twinkle') {
      // fixed in place; only the brightness steps
    } else if (group.kind === 'drips') {
      if (p.state === 'wait') {
        if (--p.wait <= 0) { p.state = 'fall'; p.y = y0; p.fall = 0; }
      } else if (p.state === 'fall') {
        p.fall++;
        p.y += 1 + Math.floor(p.fall / 6);
        if (p.y >= y1) { p.y = y1; p.state = 'splash'; p.age = 0; }
      } else if (++p.age > 3) {
        p.state = 'wait'; p.wait = 8 + Math.floor(rand() * 30);
      }
    }
  }

  function draw(ctx, p) {
    const x = Math.floor(p.x);
    const y = Math.floor(p.y);
    if (group.kind === 'dust') {
      ctx.globalAlpha = [0.35, 0.6, 0.85, 0.6][Math.floor(p.age / 4 + p.phase) & 3];
      ctx.fillStyle = color;
      ctx.fillRect(x, y, 1, 1);
    } else if (group.kind === 'embers') {
      const k = p.age / p.life;
      ctx.fillStyle = k < 0.4 ? '#ffb35a' : k < 0.75 ? '#ff7a30' : '#c4412c';
      ctx.globalAlpha = k > 0.8 ? 0.5 : 0.95;
      ctx.fillRect(x, y, 1, 1);
    } else if (group.kind === 'mist') {
      ctx.fillStyle = group.color ?? '#aab4cc';
      ctx.globalAlpha = [0.1, 0.16, 0.22, 0.16][Math.floor(p.age / 12 + p.phase) & 3];
      ctx.fillRect(x, y, 2, 1);
    } else if (group.kind === 'twinkle') {
      ctx.globalAlpha = [0.2, 0.55, 0.9, 0.55, 0.2, 0, 0, 0.2][(Math.floor(p.age / 3) + Math.floor(p.phase * 4)) & 7];
      ctx.fillStyle = color;
      ctx.fillRect(x, y, 1, 1);
    } else if (group.kind === 'drips') {
      ctx.fillStyle = color;
      if (p.state === 'fall') {
        ctx.globalAlpha = 0.9;
        ctx.fillRect(p.col, y, 1, 1);
        ctx.globalAlpha = 0.4;
        ctx.fillRect(p.col, y - 1, 1, 1);
      } else if (p.state === 'splash') {
        ctx.globalAlpha = 0.6;
        const s = Math.min(p.age, 2);
        ctx.fillRect(p.col - s, y, 1, 1);
        ctx.fillRect(p.col + s, y, 1, 1);
      }
    }
  }
  return { list, step, draw };
}

function drawRay(ctx, ray, pulse) {
  const len = ray.len ?? FX_SIZE.h - ray.y;
  for (let i = 0; i < len; i++) {
    const y = ray.y + i;
    if (y >= FX_SIZE.h) break;
    const x = Math.round(ray.x + (i * ray.dx) / ray.dy);
    ctx.globalAlpha = ray.alpha * pulse * (i < len * 0.5 ? 1 : i < len * 0.8 ? 0.65 : 0.35);
    ctx.fillStyle = ray.color;
    ctx.fillRect(x, y, ray.w, 1);
  }
}

// A ring of light swelling out from a point and fading, one pixel wide, squashed flat
// when it lies on water. t runs 0..1 over the pulse.
function drawPulse(ctx, pulse, t) {
  const r = 2 + t * (pulse.r - 2);
  const squash = pulse.squash ?? 1;
  ctx.globalAlpha = (pulse.alpha ?? 0.3) * (t < 0.5 ? 1 : t < 0.8 ? 0.6 : 0.3);
  ctx.fillStyle = pulse.color;
  const seen = new Set();
  const n = Math.ceil(r * 7);
  for (let i = 0; i < n; i++) {
    const a = (i / n) * Math.PI * 2;
    const x = Math.round(pulse.x + Math.cos(a) * r);
    const y = Math.round(pulse.y + Math.sin(a) * r * squash);
    const key = y * 256 + x;
    if (seen.has(key)) continue;
    seen.add(key);
    // the far half of the ring is broken up, so it reads as lying on the surface
    if (y < pulse.y && (x + y) % 2) continue;
    ctx.fillRect(x, y, 1, 1);
  }
}

// Luck flashes, one frame per tick. Good luck is a gold glint sweeping across,
// bad luck a cold dimming that stutters twice before it lets go.
const FLASH_TICKS = { good: 7, bad: 6 };
const DIM = [0.42, 0.12, 0.5, 0.22, 0.32, 0.1];

function drawFlash(ctx, kind, i) {
  const { w, h } = FX_SIZE;
  if (kind === 'bad') {
    ctx.globalAlpha = DIM[i] ?? 0;
    ctx.fillStyle = '#05070d';
    ctx.fillRect(0, 0, w, h);
    ctx.globalAlpha = (DIM[i] ?? 0) * 0.35;
    ctx.fillStyle = '#3a5a8c';
    ctx.fillRect(0, 0, w, h);
    return;
  }
  // A slanted band, brightest in the middle, with checker-dithered edges.
  const center = -30 + (i / (FLASH_TICKS.good - 1)) * (w + 60);
  ctx.globalCompositeOperation = 'lighter';
  for (let y = 0; y < h; y++) {
    const mid = center - y * 0.45;
    for (let dx = -10; dx <= 10; dx++) {
      const x = Math.round(mid + dx);
      if (x < 0 || x >= w) continue;
      const d = Math.abs(dx);
      if (d > 6 && (x + y) % 2) continue;
      ctx.globalAlpha = d < 3 ? 0.34 : d < 7 ? 0.2 : 0.1;
      ctx.fillStyle = d < 3 ? '#fff1b8' : '#f0b44a';
      ctx.fillRect(x, y, 1, 1);
    }
  }
  // A few sparks left behind the band.
  const rand = seeded(`glint${i}`);
  ctx.globalAlpha = 0.9;
  ctx.fillStyle = '#ffe59a';
  for (let n = 0; n < 6; n++) {
    const y = Math.floor(rand() * h);
    const x = Math.round(center - y * 0.45 - 12 - rand() * 20);
    if (x >= 0 && x < w) ctx.fillRect(x, y, 1, 1);
  }
  ctx.globalCompositeOperation = 'source-over';
}

// host: element the overlay canvas is appended to (the banner).
// Options are injectable so the logic can run without a DOM.
export function createFx(host, {
  reduceMotion = false,
  isAlive = () => true,
  scenes = FX_SCENES,
  doc = globalThis.document,
  raf = globalThis.requestAnimationFrame?.bind(globalThis),
  caf = globalThis.cancelAnimationFrame?.bind(globalThis),
  makeCanvas = (w, h) => Object.assign(doc.createElement('canvas'), { width: w, height: h }),
} = {}) {
  const canvas = makeCanvas(FX_SIZE.w, FX_SIZE.h);
  canvas.className = 'fx';
  canvas.setAttribute?.('aria-hidden', 'true');
  canvas.style.display = 'none';
  host.append(canvas);
  const ctx = canvas.getContext('2d');

  let scene = null;
  let built = null;
  let frame = 0;
  let lastTick = -1;
  let paused = false;
  let destroyed = false;
  let watching = false;
  let flashing = null; // { kind, start } while a luck flash plays

  function build(name) {
    const def = scenes[name];
    if (!def) return null;
    const rand = seeded(name);
    const groups = [].concat(def.particles ?? []);
    const lightColor = def.lights?.[0]?.color;
    const vig = makeCanvas(FX_SIZE.w, FX_SIZE.h);
    const vctx = vig.getContext('2d');
    const img = vctx.createImageData(FX_SIZE.w, FX_SIZE.h);
    img.data.set(vignettePixels(def.grade ?? '#000000', def.vignette ?? 0.3));
    vctx.putImageData(img, 0, 0);
    return {
      def,
      vig,
      glows: (def.lights ?? []).map((l) => {
        const { size, data } = glowPixels(l.r, l.color);
        const c = makeCanvas(size, size);
        const g = c.getContext('2d');
        const gi = g.createImageData(size, size);
        gi.data.set(data);
        g.putImageData(gi, 0, 0);
        return c;
      }),
      parts: groups.map((g) => makeParticles(g, rand, lightColor)),
    };
  }

  function render(tick) {
    ctx.globalCompositeOperation = 'source-over';
    ctx.globalAlpha = 1;
    ctx.clearRect(0, 0, FX_SIZE.w, FX_SIZE.h);
    if (built) renderScene(tick);
    ctx.globalAlpha = 1;
  }

  // Only the animation loop moves a flash on.
  function renderFlash(tick) {
    if (flashing.start < 0) flashing.start = tick;
    const i = tick - flashing.start;
    if (i >= FLASH_TICKS[flashing.kind]) { endFlash(); return; }
    drawFlash(ctx, flashing.kind, i);
    ctx.globalAlpha = 1;
  }

  function endFlash() {
    flashing = null;
    if (!built) {
      canvas.style.display = 'none';
      ctx.clearRect(0, 0, FX_SIZE.w, FX_SIZE.h);
    }
  }

  function renderScene(tick) {
    const { def } = built;
    // Flat grade first, then glow on top of it.
    ctx.globalAlpha = 0.06;
    ctx.fillStyle = def.grade ?? '#000';
    ctx.fillRect(0, 0, FX_SIZE.w, FX_SIZE.h);
    ctx.globalAlpha = 1;
    ctx.drawImage(built.vig, 0, 0);
    ctx.globalCompositeOperation = 'lighter';
    (def.lights ?? []).forEach((l, i) => {
      const drop = reduceMotion ? 0 : (2 - level(tick, i)) / 2;
      ctx.globalAlpha = 1 - (l.flicker ?? 0) * 0.55 * drop;
      ctx.drawImage(built.glows[i], Math.round(l.x - l.r), Math.round(l.y - l.r));
    });
    (def.rays ?? []).forEach((ray, i) => {
      const pulse = reduceMotion ? 1 : [1, 0.94, 1.06][level(tick >> 3, i + 20)];
      drawRay(ctx, ray, pulse);
    });
    (def.pulses ?? []).forEach((pulse) => {
      const period = pulse.period ?? 30;
      const t = reduceMotion ? 0.45 : ((tick + (pulse.offset ?? 0)) % period) / period;
      drawPulse(ctx, pulse, t);
    });
    ctx.globalCompositeOperation = 'source-over';
    for (const group of built.parts) for (const p of group.list) group.draw(ctx, p);
    ctx.globalAlpha = 1;
  }

  function simulate(toTick) {
    while (lastTick < toTick) {
      lastTick++;
      for (const group of built.parts) for (const p of group.list) group.step(p);
    }
  }

  let rafId = 0;
  function loop(now) {
    rafId = 0;
    if (destroyed) return;
    if (!isAlive()) { destroy(); return; }
    const tick = Math.floor(now / TICK_MS);
    if (tick !== frame) {
      frame = tick;
      if (built) {
        if (lastTick < 0) lastTick = tick - 1;
        simulate(Math.min(tick, lastTick + 3));
      }
      render(tick);
      if (flashing) renderFlash(tick);
    }
    schedule();
  }

  function schedule() {
    if (rafId || destroyed || paused || reduceMotion || doc?.hidden) return;
    // With no scene lights, frames are only needed while a flash plays.
    if (!built && !flashing) return;
    rafId = raf(loop);
  }

  function stopLoop() {
    if (rafId) caf?.(rafId);
    rafId = 0;
  }

  function onVisibility() {
    if (destroyed) return;
    if (!isAlive()) { destroy(); return; }
    if (doc.hidden) stopLoop();
    else schedule();
  }

  function setScene(name) {
    if (destroyed) return;
    stopLoop();
    scene = name;
    built = build(name);
    lastTick = -1;
    frame = -1;
    canvas.style.display = built || flashing ? '' : 'none';
    if (!built) { ctx.clearRect(0, 0, FX_SIZE.w, FX_SIZE.h); schedule(); return; }
    render(0);
    watch();
    schedule();
  }

  function watch() {
    if (!reduceMotion && !watching && doc?.addEventListener) {
      watching = true;
      doc.addEventListener('visibilitychange', onVisibility);
    }
  }

  // Plays a short luck flash over the banner: 'good' or 'bad'. Skipped with reduced motion.
  function flash(kind) {
    if (destroyed || reduceMotion || !FLASH_TICKS[kind]) return;
    flashing = { kind, start: -1 };
    canvas.style.display = '';
    watch();
    schedule();
  }

  function setScale(n) {
    const s = Math.max(1, Math.floor(n));
    canvas.style.width = `${FX_SIZE.w * s}px`;
    canvas.style.height = `${FX_SIZE.h * s}px`;
  }

  function pause() { paused = true; stopLoop(); }
  function resume() { paused = false; schedule(); }

  function destroy() {
    destroyed = true;
    stopLoop();
    if (watching) doc.removeEventListener('visibilitychange', onVisibility);
    watching = false;
    built = null;
    canvas.remove?.();
  }

  return { canvas, get scene() { return scene; }, setScene, flash, pause, resume, setScale, destroy };
}
