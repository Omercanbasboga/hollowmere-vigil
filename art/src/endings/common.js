// Pieces several ending pictures share: sky, the mere, reeds, the keep, stone walls, carved names, light.
import { bayer, hash } from '../scene.js';

export const W = 160;

// Open water from the horizon down. Ripple dashes get longer and lighter nearer the viewer;
// odd rows drift one way and even rows the other, a pixel per frame.
export function mere(c, top, bottom, frame, { base = ['η', 'ζ', 'b'], glint = 'θ', far = 'θ', seed = 1, density = 0.25 } = {}) {
  c.vbands(0, top, W, bottom, base, 3);
  for (let y = top; y < bottom; y++) {
    const depth = (y - top) / (bottom - top);
    const len = 1 + Math.floor(depth * 6);
    const shift = (y & 1 ? frame : -frame);
    for (let x = -8; x < W + 8; x += len + 3) {
      const r = hash(Math.floor(x / 4), y, seed);
      if (r > density) continue;
      const col = y - top < 3 ? far : glint;
      for (let i = 0; i < len; i++) c.set(x + i + shift + Math.floor(r * 7), y, col);
    }
  }
}

// A sky from top to the horizon through the given colours.
export const sky = (c, horizon, stops, blend = 4) => c.vbands(0, 0, W, horizon, stops, blend);

// A bank of reeds standing on baseY, between x0 and x1. Taller ones lean a little.
export function reeds(c, x0, x1, baseY, { tall = 10, cols = ['g', 'h'], tip = 'q', density = 0.5, seed = 3 } = {}) {
  for (let x = x0; x < x1; x++) {
    const r = hash(x, baseY, seed);
    if (r > density) continue;
    const ht = 3 + Math.floor(hash(x, 7, seed) * tall);
    const lean = ht > tall * 0.7 ? (r < density / 2 ? 1 : -1) : 0;
    for (let k = 0; k < ht; k++) {
      const px = x + (k > ht * 0.6 ? lean : 0);
      c.set(px, baseY - k, k > ht * 0.5 ? cols[1] : cols[0]);
    }
    if (ht > tall * 0.8 && tip) {
      const px = x + lean;
      c.set(px, baseY - ht, tip).set(px, baseY - ht - 1, tip);
    }
  }
}

// The keep on its rock: square tower, a hall, a stretch of wall. Drawn in two tones, lit side first.
export function keep(c, x, base, { lit = 'c', dark = 'b', window: win } = {}) {
  // rock
  c.poly([[x - 6, base], [x + 2, base - 5], [x + 34, base - 6], [x + 44, base]], dark);
  // hall
  c.rect(x + 12, base - 18, 22, 13, dark).rect(x + 12, base - 18, 9, 13, lit);
  c.poly([[x + 11, base - 18], [x + 23, base - 25], [x + 35, base - 18]], dark);
  c.poly([[x + 11, base - 18], [x + 23, base - 25], [x + 23, base - 18]], lit);
  // tower
  c.rect(x, base - 36, 12, 31, dark).rect(x, base - 36, 5, 31, lit);
  for (let i = 0; i < 12; i += 3) c.rect(x + i, base - 38, 2, 2, i < 5 ? lit : dark);
  if (win) c.rect(x + 6, base - 30, 2, 3, win).rect(x + 26, base - 14, 2, 2, win);
  // wall running off to the right
  c.rect(x + 34, base - 10, 10, 5, dark);
  for (let i = 34; i < 44; i += 3) c.set(x + i, base - 11, dark);
}

// Back wall of big uneven blocks with dark mortar, lit from the top.
export function blockWall(c, x0, y0, x1, y1, { face = 'c', shade = 'b', mortar = 'a', light, seed = 5 } = {}) {
  for (let y = y0, row = 0; y < y1; y += 6, row++) {
    let x = x0 - Math.floor(hash(row, 1, seed) * 10);
    while (x < x1) {
      const bw = 8 + Math.floor(hash(x, row, seed) * 9);
      for (let j = 0; j < 6 && y + j < y1; j++) {
        for (let i = 0; i < bw && x + i < x1; i++) {
          const px = x + i;
          if (px < x0) continue;
          let col = j === 5 || i === bw - 1 ? mortar : j >= 4 ? shade : face;
          if (light && j === 0 && i < bw - 1 && light(px, y + j)) col = light(px, y + j);
          c.set(px, y + j, col);
        }
      }
      x += bw;
    }
  }
}

// A scattering of single dim stars above maxY.
export function stars(c, maxY, { col = 'd', bright = 'f', seed = 9, count = 30 } = {}) {
  for (let k = 0; k < count; k++) {
    const x = Math.floor(hash(k, 1, seed) * W);
    const y = Math.floor(hash(k, 2, seed) * maxY);
    c.set(x, y, hash(k, 3, seed) < 0.2 ? bright : col);
  }
}

const RAMPS = ['abcdef', 'qrs', 'OPQ', 'ζηθι', 'tuv', '56A', 'ghij', 'αβγδε'];
const STEP = new Map();
for (const ramp of RAMPS) [...ramp].forEach((ch, i) => STEP.set(ch, { ramp, i }));

// Moves every pixel up or down its own colour ramp by level(x, y) steps; the fraction is dithered.
// Used to pool light on what matters and let the rest sink.
export function relight(c, level) {
  c.each((x, y, ch) => {
    const s = STEP.get(ch);
    if (!s) return null;
    const l = level(x, y);
    if (!l) return null;
    const whole = Math.trunc(l);
    // steep seams: mostly flat steps, a short dithered edge between them
    const frac = Math.max(0, Math.min(1, (Math.abs(l - whole) - 0.5) * 3 + 0.5));
    const n = whole + (bayer(x, y, frac) ? Math.sign(l) : 0);
    if (!n) return null;
    return s.ramp[Math.max(0, Math.min(s.ramp.length - 1, s.i + n))];
  });
}

// Rim light on a stamped figure: the outermost pixel of each row (side 'left' or 'right') or of
// each column ('top') takes `col`, or `col[ch]` when col maps template characters to colours.
// `skip` lists template characters that never take the rim.
export function rimLight(c, x, y, rows, side, col, { skip = '' } = {}) {
  const solid = (i, j) => (rows[j]?.[i] ?? '.') !== '.';
  rows.forEach((row, j) => [...row].forEach((ch, i) => {
    if (!solid(i, j) || skip.includes(ch)) return;
    const edge = side === 'top' ? !solid(i, j - 1) : side === 'left' ? !solid(i - 1, j) : !solid(i + 1, j);
    if (edge) c.set(x + i, y + j, typeof col === 'string' ? col : col[ch]);
  }));
}

// Capitals five pixels high, mostly three wide. M and W get five columns and N four, or at this
// size they read as H.
const FONT = {
  A: '.X.|X.X|XXX|X.X|X.X', B: 'XX.|X.X|XX.|X.X|XX.', C: '.XX|X..|X..|X..|.XX', D: 'XX.|X.X|X.X|X.X|XX.',
  E: 'XXX|X..|XX.|X..|XXX', F: 'XXX|X..|XX.|X..|X..', G: '.XX|X..|X.X|X.X|.XX', H: 'X.X|X.X|XXX|X.X|X.X',
  I: 'XXX|.X.|.X.|.X.|XXX', J: '..X|..X|..X|X.X|.X.', K: 'X.X|X.X|XX.|X.X|X.X', L: 'X..|X..|X..|X..|XXX',
  M: 'X...X|XX.XX|X.X.X|X...X|X...X', N: 'X..X|XX.X|X.XX|X..X|X..X', O: '.X.|X.X|X.X|X.X|.X.',
  P: 'XX.|X.X|XX.|X..|X..', Q: '.X.|X.X|X.X|XX.|.XX', R: 'XX.|X.X|XX.|X.X|X.X', S: '.XX|X..|.X.|..X|XX.',
  T: 'XXX|.X.|.X.|.X.|.X.', U: 'X.X|X.X|X.X|X.X|XXX', V: 'X.X|X.X|X.X|X.X|.X.', W: 'X...X|X...X|X.X.X|XX.XX|X...X',
  X: 'X.X|X.X|.X.|X.X|X.X', Y: 'X.X|X.X|.X.|.X.|.X.', Z: 'XXX|..X|.X.|X..|XXX',
};
const GLYPH = Object.fromEntries(Object.entries(FONT).map(([k, v]) => [k, v.split('|')]));

// Width in pixels of text at the given size, one column of space between letters.
export function textWidth(text, size = 1) {
  return [...text.toUpperCase()].reduce((w, ch) => w + ((GLYPH[ch]?.[0].length ?? 3) + 1) * size, 0);
}

// Cuts text into stone at x, y: the groove in `cut`, its lower lip catching the light in `lip`.
// `size` makes each letter pixel a size-by-size block. Returns the width used.
export function carve(c, x, y, text, { cut = 'a', lip = 'e', size = 1 } = {}) {
  let cx = x;
  for (const ch of text.toUpperCase()) {
    const g = GLYPH[ch];
    const gw = g?.[0].length ?? 3;
    const on = (i, j) => g && j >= 0 && j < 5 && g[j][i] === 'X';
    if (g) {
      for (let j = 0; j < 5; j++) {
        for (let i = 0; i < gw; i++) {
          if (!on(i, j)) continue;
          c.rect(cx + i * size, y + j * size, size, size, cut);
          if (lip && !on(i, j + 1)) c.rect(cx + i * size, y + (j + 1) * size, size, 1, lip);
        }
      }
    }
    cx += (gw + 1) * size;
  }
  return cx - x;
}
