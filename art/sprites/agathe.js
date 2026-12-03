import { grid } from '../frames.js';
import { cut, fill } from '../src/outfit.js';
import { npc, paint, rowsOf } from '../src/npc.js';

// Mother Agathe: the oldest woman in Hollowmere, leaning on the trough at the well with a
// shawl over her head. Hooded eyes, a mouth fallen in, white wisps under the wool, and a
// net needle in her hand out of habit.
const face = rowsOf('agathe face', 24, [
  '........33333322........',
  '......334444333222......',
  '....3344444333322221....',
  '...334444433333222211...',
  '..33444443333333222111..',
  '..34433333322223222211..',
  '.2344433333333332222111.',
  '.234444333332222222211..',
  '2234Drrr3433332rrrD21121',
  '3234322223433322222D1121',
  '3234332aaa4322aaa2221121',
  '3234332ada4322ada2211121',
  '322344222243222222211121',
  '.2234232224321222232111.',
  '..23422333442112221211..',
  '..23423333442112221211..',
  '...2342323232212221.....',
  '...2342111111112221.....',
  '...2342332322221221.....',
  '....234423322221111.....',
  '.....23444332221111.....',
  '......2234432222111.....',
  '........2222221111......',
  '.........11111111.......',
  '.........32211111.......',
  '.........33221111.......',
]);

const span = (from, to) => ({ from, to });
const rows = (from, to, s) => Object.fromEntries(Array.from({ length: to - from + 1 }, (_, i) => [from + i, s]));

// The shawl: over the head, round the face and down over the shoulders.
const SHAWL = {
  3: span(17, 30), 4: span(14, 33), 5: span(12, 35), 6: span(10, 37), 7: span(9, 38),
  ...rows(8, 17, span(8, 39)), ...rows(18, 27, span(7, 40)), ...rows(28, 30, span(6, 41)),
  31: span(4, 43), 32: span(2, 45),
};
const FACE_OPENING = {
  9: span(19, 28), 10: span(16, 31), 11: span(15, 32), 12: span(14, 33), ...rows(13, 25, span(13, 34)),
  26: span(14, 33), 27: span(15, 32), 28: span(16, 31), 29: span(17, 30), 30: span(18, 29), 31: span(20, 27), 32: span(22, 25),
};
let shawl = fill(paint([]), (y) => SHAWL[y] ?? (y > 32 ? span(1, 46) : null), ['k', 'l', 'z'], { light: 0.3, shade: 0.7 });
// Cut no wider than the face itself, so no gap opens between the wool and the cheek.
const hug = Object.fromEntries(Object.entries(FACE_OPENING).map(([y, { from, to }]) => {
  const row = face[y - 9] ?? '';
  const left = row.search(/[^.]/) + 12;
  const right = row.replace(/\.+$/, '').length - 1 + 12;
  return [y, span(Math.max(from, left), Math.min(to, right))];
}));
shawl = cut(shawl, hug);

// A band of white hair showing under the wool, folds and a fringe where the ends cross on her chest.
const folds = grid(`
  .........qrssrrrrrrq........
  .........r..........r........
  ............................
  ..k........................k
  ..k.........................k
  .k...........................k
  .k...........................k
`);
const ends = grid(`
  ..........kkkkkkk.........
  .....zzzlllkkkkllllkkk....
  ...zzlllllkkkkkkllllkkk...
  ..zlllllkk.......klllkkk..
  .zlll.kk...........kkllk..
  .z.l.z.k...........k.k.k..
  .l.z.l...............k.k..
`);

// Her hands on the trough rim, the net needle in one of them.
const trough = grid(`
  ............................................QQ..
  ......3443........................3332.......Q..
  .....344433.......................33332....PQ...
  ....34443432....................2333322.QP......
  ....3443433222..................2333221QP.......
  eeeeeeeeeeeeeeeeeeeeeeeeeeeeeedddddddddddddddddd
  ddddddddddddddddddddddddddddddcccccccccccccccccc
  dcdddcddddcdddddcddddddcddddddcccbccccccbccccccc
  ddddddddddddddddddddddddddddddcccccccccccccccccc
`);

let rest = paint([[12, 9, face]]);
rest = paint([[0, 0, shawl], [10, 13, folds], [11, 34, ends], [0, 39, trough]], rest);
// Lantern light from the left catches the edge of her cheek inside the shawl.
rest = rest.map((row, y) => {
  if (y < 17 || y > 24) return row;
  const x = row.slice(12).search(/[1-4]/) + 12;
  return row.slice(0, x) + 'π' + row.slice(x + 1);
});

export default npc({
  name: 'agathe-calm',
  rest,
  still: 39,
  blink: [[19, 19, grid(`
    332....222
    aaa....aaa
  `)]],
  rim: { k: 'T', l: 'T', z: 'T' },
});
