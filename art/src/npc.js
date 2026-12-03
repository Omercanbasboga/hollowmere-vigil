import { idle, IDLE_DURATIONS } from '../portrait.js';
import { SIZE, blank, overlay, rimLight } from './player.js';

// Village portraits. They are drawn straight in palette characters, one layer at a time,
// and breathe and blink on the same clock as the player so two portraits side by side
// stay in step.

export { SIZE, blank, overlay };

// Joins row segments and checks every row of a face comes out the same width.
export function rowsOf(name, width, segments) {
  return segments.map((parts, i) => {
    const row = [parts].flat().join('');
    if (row.length !== width) throw new Error(`${name} row ${i} is ${row.length} wide, expected ${width}`);
    return row;
  });
}

// Swaps colours inside a box (x0, y0 to x1, y1), on every pixel or on a checkerboard:
// a shadow under a brim, stubble, grime. steps maps each colour to its replacement.
export function shade(rows, [x0, y0, x1, y1], steps, { checker = false } = {}) {
  return rows.map((row, y) => {
    if (y < y0 || y > y1) return row;
    return [...row].map((ch, x) => {
      const inside = x >= x0 && x <= x1 && (!checker || (x + y) % 2 === 0);
      return inside && steps[ch] ? steps[ch] : ch;
    }).join('');
  });
}

// Draws [x, y, rows] patches in order onto an empty 48x48 canvas. '.' leaves what is under it.
export function paint(patches, base = blank()) {
  return patches.reduce((rows, [x, y, patch]) => overlay(rows, x, y, patch), base);
}

// The idle loop for a village portrait: rest, breathing in, full breath, breathing out, eyes
// shut, lids lifting.
//   rest:   the drawn frame
//   blink:  patches drawn over rest for the shut-eyed frame
//   half:   patches for the half-open frame after it (the blink again if left out)
//   rim:    palette character -> its lit colour, for edges that face the light (upper left)
//   still:  rows from here down stay put while the chest rises (something the sitter leans on)
export function npc({ name, rest, blink = [], half = blink, rim, still }) {
  const lit = rim ? rimLight(rest, rim) : rest;
  const frames = idle(lit, paint(blink, lit), paint(half, lit), still);
  return {
    name,
    size: [SIZE, SIZE],
    palette: 'hollow',
    durations: IDLE_DURATIONS,
    frames,
  };
}
