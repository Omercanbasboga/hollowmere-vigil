import { idle, IDLE_DURATIONS } from '../portrait.js';
import { SIZE, blank, heads, rimLight } from './player.js';

// Shared shapes for outfit layers. Every outfit has to sit over every race base, so the
// hood opening and the neckline are fixed here: wide enough for the Barrowkin jaw and
// open at the sides so Fenfolk fins still show.

const span = (from, to) => ({ from, to });

// Outer edge of a hood, by row.
export const HOOD = {
  1: span(19, 28), 2: span(16, 31), 3: span(14, 33), 4: span(12, 35), 5: span(11, 36),
  6: span(10, 37), 7: span(9, 38), 8: span(9, 38), 9: span(8, 39), 10: span(8, 39), 11: span(8, 39),
  12: span(7, 40), 13: span(6, 41), 14: span(6, 41), 15: span(6, 41), 16: span(6, 41), 17: span(6, 41),
  18: span(6, 41), 19: span(6, 41), 20: span(6, 41), 21: span(6, 41), 22: span(7, 40), 23: span(8, 39),
  24: span(8, 39), 25: span(8, 39), 26: span(8, 39), 27: span(8, 39), 28: span(7, 40),
};

// The face opening of a hood, by row.
export const HOOD_OPENING = {
  6: span(21, 26), 7: span(18, 29), 8: span(16, 31), 9: span(14, 33), 10: span(13, 34), 11: span(13, 34),
  12: span(12, 35), 13: span(11, 36), 14: span(10, 37), 15: span(10, 37), 16: span(10, 37), 17: span(10, 37),
  18: span(10, 37), 19: span(10, 37), 20: span(10, 37), 21: span(10, 37), 22: span(11, 36), 23: span(11, 36),
  24: span(11, 36), 25: span(12, 35), 26: span(13, 34), 27: span(14, 33), 28: span(15, 32), 29: span(17, 30),
  30: span(18, 29), 31: span(19, 28), 32: span(19, 28), 33: span(20, 27), 34: span(21, 26),
};

// Shoulders and chest. Rows past the end of the table run the full width.
export const SHOULDERS = {
  29: span(6, 41), 30: span(4, 43), 31: span(3, 44), 32: span(2, 45), 33: span(1, 46),
};

// The neck stays bare inside this opening on outfits without a hood.
export const NECKLINE = {
  29: span(13, 34), 30: span(15, 32), 31: span(17, 30), 32: span(18, 29), 33: span(19, 28), 34: span(20, 27), 35: span(21, 26),
};

// Fills a shape row by row, lit from the left: light, mid and dark bands across each row.
// ramp is [dark, mid, light]; back (optional) is drawn on the far right pixel of each row,
// the edge turned away from the light.
export function fill(rows, shape, ramp, { light = 0.28, shade = 0.7, back } = {}) {
  const [dark, mid, lit] = ramp;
  return rows.map((row, y) => {
    const s = typeof shape === 'function' ? shape(y) : shape[y];
    if (!s) return row;
    let out = '';
    for (let x = 0; x < SIZE; x++) {
      if (x < s.from || x > s.to) { out += row[x]; continue; }
      const t = (x - s.from) / Math.max(1, s.to - s.from);
      let ch = t < light ? lit : t < shade ? mid : dark;
      if (back && x === s.to) ch = back;
      out += ch;
    }
    return out;
  });
}

// Clears a shape back to transparent.
export function cut(rows, shape) {
  return rows.map((row, y) => {
    const s = shape[y];
    if (!s) return row;
    return row.slice(0, s.from) + '.'.repeat(s.to - s.from + 1) + row.slice(s.to + 1);
  });
}

// Paints one pixel just outside each side of a shape, for a hem or a folded edge.
export function edge(rows, shape, left, right = left) {
  return rows.map((row, y) => {
    const s = shape[y];
    if (!s) return row;
    const put = (r, x, ch) => (ch && x >= 0 && x < SIZE ? r.slice(0, x) + ch + r.slice(x + 1) : r);
    return put(put(row, s.from - 1, left), s.to + 1, right);
  });
}

// The body below the neck: the full width from row 34 down, tapering up to the shoulders.
export const torso = (y) => SHOULDERS[y] ?? (y > 33 ? span(0, SIZE - 1) : null);

// The bare head and shirt every outfit is worn over. An outfit edge against the head is not
// an outer edge, so it gets no rim light.
const wearer = heads()[0];

// Puts a single drawn frame through the shared breathing loop, with the light from the upper
// left catching its outer edge. rim maps each cloth colour to its lit edge colour.
export function outfit(name, rest, rim = {}) {
  const lit = rimLight(rest, rim, wearer);
  return { name, size: [SIZE, SIZE], palette: 'hollow', durations: IDLE_DURATIONS, frames: idle(lit) };
}

export { blank };
