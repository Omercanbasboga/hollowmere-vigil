import { grid } from '../frames.js';
import { cut, fill } from '../src/outfit.js';
import { put } from '../src/creature.js';
import { paint, rowsOf } from '../src/npc.js';

// An Ashling: one of the Choir of the Last Hymn, burned into the ward-flame. Charred ember
// in the shape of a choir coat and a face, eyes shut, singing, with the fire showing through
// the cracks and the open mouth. Banked dull red between breaths; when it draws breath to
// sing it brightens all over. It falls away into smoke below the chest.
//
// Drawn as heat, 0 (coldest) to 5, and lit per frame. Ash (C, D, E) stays grey.

const FRAMES = 6;
const HEAT = ['B', 'm', 'V', 'n', 'o', 'p'];
// Breath: banked, drawing in, singing, singing, letting go, banked.
const BREATH = [0, 1, 2, 2, 1, 0];

const face = rowsOf('ashling face', 22, [
  '.......2222211........',
  '.....23322221111......',
  '...2332222221111111...',
  '..233222232111111110..',
  '..232223221111111110..',
  '.2322232211111111100..',
  '.2322222211111111100..',
  '.2322111221111111100..',
  '.2321344221114431100..',
  '.2322222221111111100..',
  '.2322222231111111100..',
  '..232222213111111100..',
  '..232222211111111100..',
  '...2322221000111100...',
  '...232221045401100....',
  '....232211444111......',
  '.....2322100011.......',
  '.......2322111........',
  '........211100........',
  '........211100........',
  '........211100........',
]);

// Hair burned down to a char cap over a round crown, lighter where the strands catch the
// glow, with a thread of smoke lifting off it that drifts between two positions.
const cap = grid(`
  .........1221.........
  ......1122222111......
  ....11233222211111....
  ...1123222222111111...
  ..112222222211111110..
  ..122222222111111110..
  ..122222222111111110..
  ...1111.......11100...
  ...11...........110...
`);
const hair = [['..........C', '.........DC'], ['...........C', '..........CD']].map((smoke) => [...smoke, ...cap]);

// The choir coat: a standing collar and a coat, cracked through with ember.
const span = (from, to) => ({ from, to });
const COAT = { 29: span(9, 38), 30: span(6, 41), 31: span(4, 43), 32: span(3, 44), 33: span(2, 45) };
let coat = fill(paint([]), (y) => COAT[y] ?? (y > 33 ? span(1, 46) : null), ['0', '1', '2'], { light: 0.3, shade: 0.7 });
coat = cut(coat, { 29: span(18, 29) });

const collar = grid(`
  ...12222222222221100...
  ..1233333333332221100..
  ...11222222222221100...
  ...........0...........
  ...........0...........
`);

// Cracks in the coat where the fire shows, and flakes of grey ash on the cold side.
const cracks = grid(`
  .....4.......................D.......
  ......4...........1.........DD.......
  ......34..........1..........D...E...
  .......4.........................EE..
  ........4..........1.................
  .......43..........1........4........
  .......4..........1........4.....D...
  ......4...................34....DD...
  .....4....................4..........
  ....3.....................4..........
`);

// Below the chest the coat thins to smoke.
function smoke(rows) {
  return rows.map((row, y) => {
    if (y < 40) return row;
    return [...row].map((ch, x) => {
      if (ch === '.') return ch;
      const fade = y - 39;
      if (fade > 6) return '.';
      const cell = (x * 3 + y * 5) % 7;
      if (cell < fade - 1) return '.';
      return cell < fade + 1 ? '0' : ch;
    }).join('');
  });
}

// Sparks lifting off the shoulders: [x, y, heat] in each frame, heat 5 when left out.
const SPARKS = [
  [[8, 30], [8, 28], [9, 26], [9, 24], [10, 22], null],
  [[39, 27], [40, 25], null, [37, 31], [37, 29], [38, 28]],
  [null, [16, 6], [16, 4], [17, 2], null, null],
  // Embers rising off the collar and cooling as they climb.
  [[37, 28, 5], [38, 26, 5], [38, 24, 4], [37, 22, 4], [38, 20, 3], null],
  [null, null, [11, 30, 5], [11, 28, 5], [10, 26, 4], [11, 24, 3]],
  [[6, 22, 3], null, null, null, [7, 28, 5], [6, 25, 4]],
];

function frame(f) {
  let rows = paint([[13, 9, face], [13, 0, hair[f < 3 ? 0 : 1]]]);
  rows = paint([[0, 0, coat], [12, 28, collar], [5, 32, cracks]], rows);
  rows = smoke(rows);
  for (const path of SPARKS) {
    const at = path[f];
    if (at) rows = put(rows.slice(), at[0], at[1], String(at[2] ?? 5));
  }
  // The cracks flare more than the char around them.
  const heat = (h) => HEAT[Math.min(HEAT.length - 1, h + (h >= 3 ? BREATH[f] : Math.min(1, BREATH[f])))];
  return rows.map((row) => [...row].map((ch) => (ch >= '0' && ch <= '5' ? heat(Number(ch)) : ch)).join(''));
}

export default {
  name: 'ashling',
  size: [48, 48],
  palette: 'hollow',
  durations: [500, 220, 600, 500, 220, 400],
  frames: Array.from({ length: FRAMES }, (_, f) => frame(f)),
};
