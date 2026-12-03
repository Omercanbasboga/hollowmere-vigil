import { grid } from '../frames.js';
import { cut, fill } from '../src/outfit.js';
import { npc, paint, rowsOf, shade } from '../src/npc.js';

// Pip: eleven, too thin, quick and suspicious, in a flat cap three sizes too big that
// sits down on her ears. Fen-green eyes from her mother. A grown man's jacket, patched.
const face = rowsOf('pip face', 22, [
  '.......333332222......',
  '.....3344443333222....',
  '...33444443333332221..',
  '..3344444333333322211.',
  '..2344443333333322211.',
  '.234444333333333222111',
  '.234443333333333222111',
  '.23443POOO3333OOOO2111',
  '323443aaaa4332aaaa2121',
  '323443ajia4322ajia2121',
  '3234442hh243222hh22121',
  '.234444333443222222211',
  '..23444333442222221111',
  '..2344433334322221111.',
  '...234443322221111111.',
  '...23444311112221111..',
  '....234443444322111...',
  '.....2344433322211....',
  '.......2344322111.....',
  '........22222111......',
  '........33221111......',
  '........33322111......',
  '........33322111......',
]);

// The cap: a slouching wool crown with seams running out from the button, a band, and a
// brim that comes down low on the right.
const cap = grid(`
  ................ddc.................
  ...........ddeeedddddcc.............
  ........ddeeffeeeedddddddcc.........
  ......deeffeeeeeedddcddddddcc.......
  ....ddeeffeeeeeeeddcdddddddcccc.....
  ...deeeeeeeeeeeeddcddddddddccccc....
  ..deeeeeeeeeeeeddcdddddddddcccccb...
  .deeeeeeeeeeeddcddddddddddcccccccb..
  .deeeeeedddddddcddddddddcccccccccbb.
  dddeeddddddddddcddddddcccccccccbbbbb
  .cddddddddddddcccccccccccccbbbbbbbbb
  ..bccccccccccccccccccccccbbbbbbbbbbb
  ....bbcdddeeeeeeeeddddcccccbbbbbbb..
  ......bbccddddddddddcccccbbbbbbaa...
  ........aabbbbbbbbbbbbbbbbbaaaa.....
  ...........................aa.......
`);

// Dark hair sticking out under the cap at both sides.
const hairLeft = grid(`
  .OPO
  OPPO
  OPO.
  .OPO
  ..O.
`);
const hairRight = grid(`
  OPO.
  OPPO
  .OPPO
  OPO.
  .O..
`);

const span = (from, to) => ({ from, to });
const JACKET = { 31: span(12, 35), 32: span(9, 38), 33: span(7, 40), 34: span(5, 42), 35: span(4, 43) };
const OPEN = {
  31: span(18, 29), 32: span(19, 28), 33: span(19, 28), 34: span(20, 27), 35: span(20, 27),
  36: span(21, 26), 37: span(22, 25), 38: span(23, 24),
};
let jacket = fill(paint([]), (y) => JACKET[y] ?? (y > 35 ? span(3, 44) : null), ['O', 'P', 'Q'], { light: 0.3, shade: 0.68 });
jacket = cut(jacket, OPEN);

// A shirt gone grey, collarbones showing over it.
const shirt = grid(`
  rrrqqqqqqqqq
  rrrqqqqqqqqq
  rrrrqqqqqqqq
  rrrrqqqqqqqq
  .rrrrqqqqqq.
  ..rrrqqqqq..
  ...rrqqqq...
  ....rqqq....
`);

// Lapel edges, a patch sewn on the shoulder, and a torn pocket.
const details = grid(`
  ...........Q................O........
  ..........QP.................O.......
  .........QP...................O......
  ........QP.....................O.....
  .......QP.......................O....
  ......QP.........................O...
  ..zzzz..................................
  .zlllz..................................
  .zllll..................................
  .zlllz..............................OOOO
  ..zzz...............................OPPO
  ....................................O..O
`);

let rest = paint([[18, 31, shirt], [13, 12, face]]);
// The brim throws a shadow across the brow, and there is a smudge of mud on one cheek.
rest = shade(rest, [13, 18, 34, 19], { 4: '3', 3: '2', 2: '1' });
rest = shade(rest, [16, 23, 18, 24], { 4: '3' }, { checker: true });
rest = paint([[0, 0, jacket], [5, 30, details], [9, 15, hairLeft], [34, 15, hairRight], [6, 3, cap]], rest);

export default npc({
  name: 'pip-calm',
  rest,
  blink: [[19, 20, grid(`
    3333....2222
    3333....2222
    2aaa....aaa2
  `)]],
  half: [[19, 20, grid(`
    3333....2222
    aaaa....aaaa
  `)]],
  rim: { a: 'd', b: 'e', c: 'e', d: 'f', e: 'f', 1: 'π', 2: 'π', 3: 'π', O: ']', P: ']', Q: ']' },
});
