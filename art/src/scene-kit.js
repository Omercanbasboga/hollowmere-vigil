// Shared painting kit for the 160x90 scene banners. Every scene is painted with these same
// stones, waters, reeds and lights so the keep, the mere and the village read as one place.
// A picture is a grid of palette characters; light is applied afterwards by moving each pixel
// up or down its own colour ramp, with an ordered dither so falloffs stay soft.

export const W = 160;
export const H = 90;

const BAYER = [
  [0, 8, 2, 10],
  [12, 4, 14, 6],
  [3, 11, 1, 9],
  [15, 7, 13, 5],
];
export const bayer = (x, y) => (BAYER[y & 3][x & 3] + 0.5) / 16;

// Stable 0..1 hash, so the same seed always paints the same stones.
export function hash(x, y, seed = 0) {
  let h = (Math.imul(x | 0, 374761393) + Math.imul(y | 0, 668265263) + Math.imul(seed | 0, 1013904223)) | 0;
  h = Math.imul(h ^ (h >>> 13), 1274126177);
  h ^= h >>> 16;
  return (h >>> 0) / 4294967296;
}

const smooth = (t) => t * t * (3 - 2 * t);

// Value noise, 0..1, with cells `scale` pixels wide. `wrap` makes it tile across that many cells in x.
export function noise(x, y, scale, seed = 0, wrap = 0) {
  const gx = x / scale;
  const gy = y / scale;
  const x0 = Math.floor(gx);
  const y0 = Math.floor(gy);
  const cx = (c) => (wrap ? ((c % wrap) + wrap) % wrap : c);
  const tx = smooth(gx - x0);
  const ty = smooth(gy - y0);
  const a = hash(cx(x0), y0, seed);
  const b = hash(cx(x0 + 1), y0, seed);
  const c = hash(cx(x0), y0 + 1, seed);
  const d = hash(cx(x0 + 1), y0 + 1, seed);
  return a + (b - a) * tx + (c - a) * ty + (a - b - c + d) * tx * ty;
}

// Squeezes the dither into a narrow seam between two steps, so most of a gradient is clean flat
// bands and only the joins are dithered.
const seam = (f) => Math.max(0, Math.min(1, (f - 0.3) / 0.4));

// Picks from a ramp string at a fractional position, dithering only at the seams between steps.
export function pick(ramp, v, x, y) {
  const top = ramp.length - 1;
  if (!(v > 0)) return ramp[0];
  if (v >= top) return ramp[top];
  const i = Math.floor(v);
  return ramp[seam(v - i) > bayer(x, y) ? i + 1 : i];
}

// Picks the nearest ramp step with no dither, for textures: each block or board stays one colour.
export function flat(ramp, v) {
  return ramp[Math.max(0, Math.min(ramp.length - 1, Math.round(v)))];
}

// Colour ramps, dark to light. A character belongs to the first ramp that lists it.
export const RAMP = {
  stone: 'abcdef',
  warm: 'aB1234', // stone in firelight
  bog: 'ghij',
  ember: 'mnop',
  bone: 'qrs',
  ward: 'tuv',
  hollow: '56A',
  wood: 'OPQ',
  mere: 'klz',
  dusk: '{}<>~',
  reed: '[]',
  blood: 'wxy',
  nave: 'aκλμ6Aν', // chapel stone, deep violet up to the window's white
  hall: 'ξklzο', // the gallery's teal, void to moonlit edge
};
const home = new Map();
for (const ramp of Object.values(RAMP)) {
  for (const [i, ch] of [...ramp].entries()) if (!home.has(ch)) home.set(ch, { ramp, i });
}

// Moves one character `steps` along its own ramp (negative is darker). Unknown characters stay put.
export function shift(ch, steps) {
  const at = home.get(ch);
  if (!at || !steps) return ch;
  const i = Math.max(0, Math.min(at.ramp.length - 1, at.i + steps));
  return at.ramp[i];
}

// Firelight: cool stone turns to the warm ramp at the same height, then brightens.
export function warmed(ch, steps) {
  const s = RAMP.stone.indexOf(ch);
  if (s >= 0) return RAMP.warm[Math.max(0, Math.min(5, s + steps - 1))];
  if (ch === 'k') return steps > 1 ? 'l' : ch;
  if (RAMP.wood.includes(ch) && steps >= 1) return shift(ch, Math.round(steps));
  return shift(ch, Math.round(steps));
}

// Coloured light on stone: each stone step maps onto `ramp` at the same height, then brightens.
// Anything that is not stone just brightens along its own ramp.
export const tint = (ramp) => (ch, n) => {
  const s = RAMP.stone.indexOf(ch);
  if (s < 0) return shift(ch, n);
  const at = Math.min(s, ramp.length - 1);
  return ramp[Math.max(0, Math.min(ramp.length - 1, at + n - 1))];
};
export const wardLight = tint('abtuuv');
export const hollowLight = tint('ab556A');

// Splits a fractional amount of light into whole steps. A slow noise bends each step's edge so a
// round light does not come out as perfect rings, and the dither stays in a thin seam.
export const steps = (amount, x, y) => {
  const a = amount + (noise(x, y, 6, 91) - 0.5) * 0.45 * Math.min(1, amount);
  if (a <= 0) return 0;
  const n = Math.floor(a);
  return seam(a - n) > bayer(x, y) ? n + 1 : n;
};

export class Pic {
  constructor(fill = 'a') {
    this.px = Array.from({ length: H }, () => Array(W).fill(fill));
  }

  get(x, y) {
    return this.px[y]?.[x];
  }

  // `c` is a character or fn(x, y, old) returning one (or null to leave the pixel alone).
  set(x, y, c) {
    x = Math.round(x);
    y = Math.round(y);
    if (x < 0 || y < 0 || x >= W || y >= H || c == null) return;
    const v = typeof c === 'function' ? c(x, y, this.px[y][x]) : c;
    if (v != null) this.px[y][x] = v;
  }

  rect(x, y, w, h, c) {
    for (let j = y; j < y + h; j++) for (let i = x; i < x + w; i++) this.set(i, j, c);
  }

  each(c, box = { x: 0, y: 0, w: W, h: H }) {
    this.rect(box.x, box.y, box.w, box.h, c);
  }

  hline(x0, x1, y, c) {
    for (let x = Math.min(x0, x1); x <= Math.max(x0, x1); x++) this.set(x, y, c);
  }

  vline(x, y0, y1, c) {
    for (let y = Math.min(y0, y1); y <= Math.max(y0, y1); y++) this.set(x, y, c);
  }

  line(x0, y0, x1, y1, c) {
    x0 = Math.round(x0); y0 = Math.round(y0); x1 = Math.round(x1); y1 = Math.round(y1);
    const dx = Math.abs(x1 - x0);
    const dy = -Math.abs(y1 - y0);
    const sx = x0 < x1 ? 1 : -1;
    const sy = y0 < y1 ? 1 : -1;
    let err = dx + dy;
    for (;;) {
      this.set(x0, y0, c);
      if (x0 === x1 && y0 === y1) return;
      const e2 = 2 * err;
      if (e2 >= dy) { err += dy; x0 += sx; }
      if (e2 <= dx) { err += dx; y0 += sy; }
    }
  }

  // Filled polygon, pixel centres inside the outline.
  poly(points, c) {
    const ys = points.map((p) => p[1]);
    for (let y = Math.max(0, Math.floor(Math.min(...ys))); y <= Math.min(H - 1, Math.ceil(Math.max(...ys))); y++) {
      const cy = y + 0.5;
      const xs = [];
      for (let i = 0; i < points.length; i++) {
        const [ax, ay] = points[i];
        const [bx, by] = points[(i + 1) % points.length];
        if ((ay <= cy && by > cy) || (by <= cy && ay > cy)) xs.push(ax + ((cy - ay) / (by - ay)) * (bx - ax));
      }
      xs.sort((a, b) => a - b);
      for (let k = 0; k + 1 < xs.length; k += 2) {
        for (let x = Math.ceil(xs[k] - 0.5); x <= Math.floor(xs[k + 1] - 0.5); x++) this.set(x, y, c);
      }
    }
  }

  ellipse(cx, cy, rx, ry, c) {
    for (let y = Math.floor(cy - ry); y <= Math.ceil(cy + ry); y++) {
      for (let x = Math.floor(cx - rx); x <= Math.ceil(cx + rx); x++) {
        const dx = (x + 0.5 - cx) / rx;
        const dy = (y + 0.5 - cy) / ry;
        if (dx * dx + dy * dy <= 1) this.set(x, y, c);
      }
    }
  }

  // Applies fn(x, y) -> steps to every pixel through `how` (shift or warmed).
  light(fn, how = shift, box = { x: 0, y: 0, w: W, h: H }) {
    this.each((x, y, old) => {
      const a = fn(x, y);
      if (!a) return null;
      const n = steps(Math.abs(a), x, y) * Math.sign(a);
      return n ? how(old, n) : null;
    }, box);
  }

  rows() {
    return this.px.map((r) => r.join(''));
  }

  clone() {
    const p = new Pic();
    p.px = this.px.map((r) => r.slice());
    return p;
  }
}

// The leftmost and rightmost pixel a polygon covers on row y.
export function edgesAt(points, y) {
  const cy = y + 0.5;
  const xs = [];
  for (let i = 0; i < points.length; i++) {
    const [ax, ay] = points[i];
    const [bx, by] = points[(i + 1) % points.length];
    if ((ay <= cy && by > cy) || (by <= cy && ay > cy)) xs.push(ax + ((cy - ay) / (by - ay)) * (bx - ax));
  }
  xs.sort((a, b) => a - b);
  return [Math.ceil(xs[0] - 0.5), Math.floor(xs[xs.length - 1] - 0.5)];
}

// Inside test for a round-headed arch: straight sides from `bottom` up to the spring line, then a half circle.
export function arch(cx, halfW, top, bottom) {
  const spring = top + halfW;
  return (x, y) => {
    if (y > bottom || y < top) return false;
    const dx = x + 0.5 - cx;
    if (y >= spring) return Math.abs(dx) <= halfW;
    const dy = y + 0.5 - spring;
    return dx * dx + dy * dy <= halfW * halfW;
  };
}

// A small grave moth at rest (open: false) or with its wings spread. `dim` drops it a step for
// moths deep in shadow.
export function moth(pic, x, y, open = false, dim = 0) {
  const c = (ch) => shift(ch, -dim);
  // folded, a moth is a small grey tent; open, two pale wings either side of a dark body
  if (open) {
    pic.set(x - 2, y, c('d')); pic.set(x - 1, y, c('e')); pic.set(x, y, 'b'); pic.set(x + 1, y, c('e')); pic.set(x + 2, y, c('d'));
    pic.set(x - 1, y + 1, c('c')); pic.set(x, y + 1, 'b'); pic.set(x + 1, y + 1, c('c'));
  } else {
    pic.set(x - 1, y + 1, c('c')); pic.set(x, y, c('e')); pic.set(x + 1, y + 1, c('c'));
    pic.set(x, y + 1, c('d'));
  }
}

// A round light falling off from (cx, cy): `power` steps at the centre, zero at `radius`.
// The falloff is eased and the dither threshold varies per pixel, so it does not band into rings.
export function glow(cx, cy, radius, power, squash = 1) {
  return (x, y) => {
    const d = Math.hypot(x - cx, (y - cy) / squash) / radius;
    if (d >= 1) return 0;
    const t = 1 - d;
    return power * t * t * (0.85 + 0.3 * hash(x >> 1, y >> 1, 77));
  };
}

// Coursed stone on a flat face. `base` is the ramp position of an average block; `lit(x, y)` adds to it.
export function masonry(pic, box, { ramp = RAMP.stone, course = 5, block = 9, base = 1.6, seed = 1, lit = () => 0, inside = () => true } = {}) {
  pic.each((x, y) => {
    if (!inside(x, y)) return null;
    const ly0 = y - box.y;
    const row = Math.floor(ly0 / course);
    const ly = ly0 - row * course;
    const xx = x - box.x + (row % 2) * Math.floor(block / 2) + Math.floor(hash(row, 3, seed) * 4);
    const col = Math.floor(xx / block);
    const lx = xx - col * block;
    let v = base + (hash(col, row, seed) - 0.5) * 0.9 + lit(x, y);
    if (ly === 0 || lx === 0) v -= 1.25;
    else if (ly === 1) v += 0.55;
    else if (ly === course - 1) v -= 0.35;
    else if (lx === 1) v += 0.25;
    if (hash(x, y, seed + 9) < 0.04) v -= 0.6;
    return flat(ramp, v);
  }, box);
}

// Rough fieldstone or bedrock: no courses, just lumps lit from the upper left.
export function rock(pic, box, { ramp = RAMP.stone, base = 1.4, scale = 6, seed = 2, lit = () => 0, inside = () => true } = {}) {
  pic.each((x, y) => {
    if (!inside(x, y)) return null;
    const n = noise(x, y, scale, seed);
    const edge = noise(x - 1, y - 1, scale, seed) - n;
    const v = base + (n - 0.5) * 1.4 + edge * 6 + lit(x, y);
    return flat(ramp, v);
  }, box);
}

// Planks running across (vertical: false) or up and down. Grain is a few darker pixels per board.
export function planks(pic, box, { ramp = RAMP.wood, width = 4, base = 1, seed = 3, vertical = false, lit = () => 0, inside = () => true } = {}) {
  pic.each((x, y) => {
    if (!inside(x, y)) return null;
    const a = vertical ? x - box.x : y - box.y;
    const b = vertical ? y : x;
    const board = Math.floor(a / width);
    const la = a - board * width;
    if (la === 0) return ramp[0];
    let v = base + (hash(board, 1, seed) - 0.5) * 0.6 + lit(x, y);
    if (la === 1) v += 0.4;
    if (hash(board, Math.floor(b / 3), seed + 1) < 0.12 && la === 2) v -= 0.8;
    return flat(ramp, v);
  }, box);
}

// Open water. Dark at depth, ripple dashes that slide one way per row and loop over `frames`.
// `reflect` is a list of { x, top, bottom, colours, width } lights mirrored on the water as broken dashes.
export function water(pic, box, { frame = 0, frames = 4, ramp = RAMP.mere, base = 0.6, seed = 4, lit = () => 0, reflect = [], density = 0.16, inside = () => true } = {}) {
  const phase = (frame / frames) * Math.PI * 2;
  pic.each((x, y) => {
    if (!inside(x, y)) return null;
    const depth = (y - box.y) / Math.max(1, box.h);
    const r = Math.floor(y);
    const dir = hash(r, 0, seed) < 0.5 ? -1 : 1;
    const len = 4 + Math.floor(hash(r, 1, seed) * 6) + Math.floor(depth * 6);
    const off = hash(r, 2, seed) * 200;
    const wave = Math.sin(((x + off) / len) * 0.9 + dir * phase);
    const crest = Math.sin(((x + off) / (len * 3.1)) + dir * phase) > 0.2;
    let v = base + lit(x, y) - (1 - depth) * 0.15;
    if (crest && wave > 1 - density * 2) v += 1;
    return flat(ramp, v);
  }, box);
  // A reflected light breaks into short horizontal dashes that widen and thin out with distance
  // from the source and slide a pixel or two as the water moves.
  for (const { x: rx, top, bottom = box.y + box.h, colours = 'opn', width = 2 } of reflect) {
    for (let y = top; y < bottom; y++) {
      const t = (y - top) / Math.max(1, bottom - top);
      const gap = t > 0.1 && hash(y, 3, seed) < 0.4;
      if (gap || hash(rx, y, seed) < t * 0.55) continue;
      const half = (width + t * 4 + hash(y, 1, seed) * 2) / 2;
      const slide = Math.sin(y * 0.45 + phase * (hash(y, 2, seed) < 0.5 ? 1 : -1)) * (0.5 + t * 2);
      const c = colours[Math.min(colours.length - 1, Math.floor(t * colours.length))];
      for (let i = Math.round(-half + slide); i <= Math.round(half + slide); i++) {
        if (inside(rx + i, y)) pic.set(rx + i, y, Math.abs(i - slide) > half - 1 ? colours[Math.min(colours.length - 1, Math.floor(t * colours.length) + 1)] : c);
      }
    }
  }
}

// A stand of reeds along a bank, rooted at baseY(x). Heads lean with `sway` (in pixels, may change per frame).
export function reeds(pic, x0, x1, baseY, { height = 14, seed = 5, sway = 0, ramp = 'h[]', thin = 0.45, dark = false } = {}) {
  for (let x = x0; x <= x1; x++) {
    if (hash(x, 0, seed) < thin) continue;
    const h = Math.round(height * (0.45 + hash(x, 1, seed) * 0.7));
    const by = Math.round(typeof baseY === 'function' ? baseY(x) : baseY);
    const lean = (hash(x, 2, seed) - 0.5) * 3 + sway * (0.6 + hash(x, 5, seed) * 0.6);
    const shade = dark ? 0 : Math.floor(hash(x, 3, seed) * ramp.length);
    for (let j = 0; j < h; j++) {
      const t = j / h;
      const xx = x + Math.round(lean * t * t);
      pic.set(xx, by - j, ramp[Math.min(ramp.length - 1, dark ? 0 : shade + (t > 0.7 ? 1 : 0))] ?? ramp[0]);
    }
    if (!dark && hash(x, 4, seed) < 0.3) {
      const xx = x + Math.round(lean);
      pic.vline(xx, by - h - 2, by - h, 'P');
    }
  }
}

// One flame, `h` pixels tall, rooted at (x, y). Four frames of a loop: tongues trade height
// and lean, the core stays put so the light source never jumps.
const FLAME_SHAPES = [
  { lean: 0, tip: 1, side: 0.55 },
  { lean: 1, tip: 0.85, side: 0.7 },
  { lean: 0, tip: 1.1, side: 0.5 },
  { lean: -1, tip: 0.9, side: 0.65 },
];
export function flame(pic, x, y, h, frame, { wide = 1 } = {}) {
  const s = FLAME_SHAPES[frame % 4];
  const hh = Math.max(2, Math.round(h * s.tip));
  for (let j = 0; j < hh; j++) {
    const t = j / hh;
    const half = Math.max(0, (1 - t) * (0.6 + t * 1.6) * wide * h * 0.22);
    const cx = x + Math.round(s.lean * t * t * 1.5);
    for (let i = Math.floor(-half); i <= Math.ceil(half); i++) {
      const edge = Math.abs(i) / Math.max(0.5, half);
      const heat = (1 - t) * 1.25 - edge * 0.7;
      const c = heat > 0.85 ? 's' : heat > 0.55 ? 'p' : heat > 0.2 ? 'o' : 'n';
      if (edge <= 1.05) pic.set(cx + i, y - j, c);
    }
  }
  // a side tongue that comes and goes
  const sx = x + (frame % 2 ? 1 : -1) * Math.max(1, Math.round(h * 0.18 * wide));
  const sh = Math.round(h * s.side * 0.6);
  for (let j = 1; j < sh; j++) pic.set(sx + (j > sh * 0.6 ? (frame % 2 ? 1 : -1) : 0), y - j, j < sh * 0.5 ? 'o' : 'n');
}

// Sparks or ash drifting up from (x, y) on a loop: each mote rises `rise` px over the four frames.
export function motes(pic, x, y, { count = 4, spread = 6, rise = 12, frame = 0, seed = 8, colours = 'pon' } = {}) {
  for (let k = 0; k < count; k++) {
    const t = ((frame / 4) + hash(k, 1, seed)) % 1;
    const mx = x + Math.round((hash(k, 2, seed) - 0.5) * spread + Math.sin(t * 6.28 + k) * 1.2);
    const my = y - Math.round(t * rise);
    pic.set(mx, my, colours[Math.min(colours.length - 1, Math.floor(t * colours.length))]);
  }
}

// Low mist: lifts the ground one step in soft wisps that roll along over the loop.
export function mist(pic, box, { frame = 0, frames = 4, strength = 0.8, seed = 6, how = shift, wavelength = 36 } = {}) {
  const phase = (frame / frames) * Math.PI * 2;
  pic.light((x, y) => {
    const v = (y - box.y) / box.h;
    const body = Math.sin(v * Math.PI);
    const roll = 0.5 + 0.25 * Math.sin(x / wavelength * 6.28 + phase + v * 2) + 0.25 * Math.sin(x / (wavelength * 0.55) * 6.28 - phase * 2 + seed);
    return strength * body * roll;
  }, how, box);
}

// One-point perspective room. `back` is the far wall rectangle; the side walls, ceiling and floor
// run from the frame edge to it. Returns helpers that map a pixel to wall coordinates.
export function room(back) {
  const { x0, y0, x1, y1 } = back;
  const depthLeft = (x) => (x0 <= 0 ? 1 : Math.min(1, x / x0));
  const depthRight = (x) => (x1 >= W ? 1 : Math.min(1, (W - 1 - x) / (W - 1 - x1)));
  const scale = (u) => 1 - u * (1 - (y1 - y0) / H);
  const z = (u) => 1 / scale(u);
  const top = (u) => y0 * u;
  const bottom = (u) => H + (y1 - H) * u;
  return {
    back,
    leftWall: [[0, 0], [x0, y0], [x0, y1], [0, H]],
    rightWall: [[W, 0], [x1 + 1, y0], [x1 + 1, y1], [W, H]],
    ceiling: [[0, 0], [W, 0], [x1 + 1, y0], [x0, y0]],
    floor: [[0, H], [x0, y1], [x1 + 1, y1], [W, H]],
    // For a side-wall pixel: depth (0 near .. 1 far), z for spacing, and 0..1 up the wall.
    side(x, y) {
      const u = x < x0 ? depthLeft(x) : depthRight(x);
      const t = (y - top(u)) / (bottom(u) - top(u));
      return { u, z: z(u), t };
    },
    // For a floor pixel: z grows with distance, and a lateral coordinate in back-wall units.
    ground(x, y) {
      const t = (y - y1) / (H - y1); // 0 at the back, 1 at the front edge
      const zz = 1 / (scale(1) + (1 - scale(1)) * t);
      const cx = (x0 + x1) / 2;
      const lateral = (x - cx) / ((x1 - x0) / 2 + ((W / 2) - (x1 - x0) / 2) * t);
      return { t, z: zz, lateral };
    },
  };
}

// Side walls laid in courses that shrink toward the back. `lit` gets the pixel and its depth.
export function perspectiveMasonry(pic, r, { seed = 11, base = 1.4, ramp = RAMP.stone, courses = 12, blocks = 2.2, lit = () => 0, which = ['left', 'right'] } = {}) {
  for (const side of which) {
    const poly = side === 'left' ? r.leftWall : r.rightWall;
    pic.poly(poly, (x, y) => {
      const { z, t } = r.side(x, y);
      const row = Math.floor(t * courses);
      const lt = t * courses - row;
      const col = Math.floor(z * blocks + (row % 2) * 0.5);
      const lc = z * blocks + (row % 2) * 0.5 - col;
      let v = base + (hash(col, row, seed + (side === 'left' ? 0 : 50)) - 0.5) * 0.9 + lit(x, y, r.side(x, y));
      const mortarH = 1 / (Math.max(3, (1 / z) * (H / courses)));
      if (lt < mortarH * 1.1) v -= 1.25;
      else if (lt < mortarH * 2.2) v += 0.5;
      if (lc < 0.06 * z) v -= 1.1;
      return flat(ramp, v);
    });
  }
}

// Flagstone floor in perspective.
export function flagstones(pic, r, { seed = 12, base = 1.2, ramp = RAMP.stone, lit = () => 0, size = 1.2 } = {}) {
  pic.poly(r.floor, (x, y) => {
    const g = r.ground(x, y);
    const rowF = g.z * 1.6 / size;
    const row = Math.floor(rowF);
    const colF = g.lateral * 2.2 / size + (row % 2) * 0.5;
    const col = Math.floor(colF);
    let v = base + (hash(col, row, seed) - 0.5) * 0.8 + lit(x, y, g);
    const pxPerRow = 1 / Math.max(0.0001, Math.abs(r.ground(x, y + 1).z - g.z) * 1.6 / size);
    if (rowF - row < 1 / Math.max(2, pxPerRow)) v -= 1.2;
    if (colF - col < 0.04 * g.z * 2) v -= 1;
    return flat(ramp, v);
  });
}

// A sky that runs down `ramp` from y0 to y1, dithered between steps. `bias(x, y)` can warm one side.
export function sky(pic, y0, y1, ramp, { bias = () => 0, x0 = 0, x1 = W - 1, inside = () => true } = {}) {
  pic.each((x, y) => {
    if (!inside(x, y)) return null;
    const t = (y - y0) / Math.max(1, y1 - y0);
    return pick(ramp, t * (ramp.length - 1) + bias(x, y), x, y);
  }, { x: x0, y: y0, w: x1 - x0 + 1, h: y1 - y0 + 1 });
}

// A few stars, fixed, never on the bright part of the sky.
export function stars(pic, box, { count = 12, seed = 13, on = 'a{b' } = {}) {
  for (let k = 0; k < count; k++) {
    const x = box.x + Math.floor(hash(k, 1, seed) * box.w);
    const y = box.y + Math.floor(hash(k, 2, seed) * box.h);
    if (on.includes(pic.get(x, y))) pic.set(x, y, hash(k, 3, seed) < 0.3 ? 'f' : 'd');
  }
}

// Light through an opening, as a polygon that lifts what it falls on.
export function shaft(pic, points, amount = 1, how = shift) {
  const lit = new Pic();
  lit.px = pic.px.map((r) => r.map(() => '.'));
  lit.poly(points, 'x');
  pic.light((x, y) => (lit.get(x, y) === 'x' ? amount : 0), how);
}

// Dust turning slowly in a beam of light: motes inside `inside` that sink and drift on a loop.
export function dust(pic, inside, box, { frame = 0, count = 14, seed = 15, colour = 'f', fall = 8 } = {}) {
  for (let k = 0; k < count; k++) {
    const t = ((frame / 4) + hash(k, 1, seed)) % 1;
    const x = box.x + Math.floor(hash(k, 2, seed) * box.w) + Math.round(Math.sin(t * 6.28 + k) * 1.5);
    const y = box.y + Math.floor(hash(k, 3, seed) * (box.h - fall)) + Math.round(t * fall);
    if (inside(x, y)) pic.set(x, y, colour);
  }
}

// A wall torch on an iron bracket, flame rooted at (x, y).
export function torch(pic, x, y, frame, h = 7) {
  pic.rect(x - 1, y + 4, 3, 2, 'a');
  pic.set(x - 1, y + 6, 'c');
  pic.vline(x, y + 1, y + 5, 'P');
  pic.set(x, y + 1, 'O');
  pic.rect(x - 1, y, 3, 2, 'm');
  flame(pic, x, y - 1, h, frame);
}

// A puff of chimney smoke rising from (x, y) and leaning with the wind, looping over four frames.
export function smoke(pic, x, y, frame, { rise = 26, lean = 10, ramp = 'cd', seed = 16 } = {}) {
  for (let k = 0; k < 4; k++) {
    // each puff takes the next one's place after four frames, so the loop has no seam
    const t = (k + frame / 4) / 4 + 0.08;
    const px = x + t * lean + Math.sin(t * 5 + seed) * 1.5;
    const py = y - t * rise;
    const r = 1.4 + t * 3.2;
    pic.ellipse(px, py, r, r * 0.75, (xx, yy, old) => {
      const fade = t > 0.75 && bayer(xx, yy) < (t - 0.75) * 3;
      return fade ? null : ramp[yy < py ? 1 : 0];
    });
  }
}

// Darkens toward the edges and corners of the frame so the eye goes to the middle.
export function vignette(pic, strength = 1.2, cx = W / 2, cy = H / 2) {
  pic.light((x, y) => {
    const d = Math.hypot((x - cx) / (W * 0.62), (y - cy) / (H * 0.62));
    return -Math.max(0, d - 0.55) * strength * 2.2;
  });
}
