import { grid } from '../frames.js';
import { cut, fill } from '../src/outfit.js';
import { npc, paint, rowsOf, shade } from '../src/npc.js';

// Corran Vey: a big, tired ex-sergeant, grey at the temples, red-eyed from a year of bad
// sleep, with a crooked half smile. His garrison coat has had the badges cut off.
const face = rowsOf('corran face', 28, [
  ['.........', '3333333322', '.........'],
  ['......', '3344444333332222', '......'],
  ['....', '33444444333333222211', '....'],
  ['...', '3344444433333333322111', '...'],
  ['..', '334444433333333333322111', '..'],
  ['..', '234444333333333333322111', '..'],
  ['..', '234443333333333333322111', '..'],
  ['..', '234433333333333333222111', '..'],
  ['..', '233', '4444444', '434', '4444433', '2111', '..'],
  ['23', '233', 'POOOOOO', '332', 'OOOOOOP', '2111', '21'],
  ['34', '23433', '222222', '43', '222222', '22111', '21'],
  ['34', '23433', '2', 'aaaa', '4332', 'aaaa', '2', '22111', '21'],
  ['32', '23433', '2', 'rsPa', '4322', 'qsPa', '2', '22111', '21'],
  ['32', '23444', '3', 'mQPm', '4322', 'mQPm', '2', '22111', '21'],
  ['.2', '234444', '2222', '4421', '2222', '222111', '1.'],
  ['..', '234443333', '3442111', '33222111', '..'],
  ['..', '23444333333', '22111', '33322111', '..'],
  ['..', '2344333333', '3333333', '1', '322111', '..'],
  ['..', '234433333', '11111111', '2', '322111', '..'],
  ['..', '22344333', '2344443', '32', '2221111', '..'],
  ['....', '22344333333222221111', '....'],
  ['......', '1122222222221111', '......'],
  ['.......', '11111111111111', '.......'],
  ['.......', '33221111111111', '.......'],
  ['.......', '33332222221111', '.......'],
  ['......', '3333322222221111', '......'],
  ['.....', '233333322222221111', '.....'],
  ['...', '2233333333222222211111', '...'],
]);

// Cropped brown hair pushed back off the brow, going grey over the ears.
const hair = grid(`
  ...........OOOOOOOO...........
  ........OOPPQQQQPPPOOO........
  ......OPPQQQQQPPPPPPPPOO......
  ....OPPQQQQPPPPPPPOPPPPPO.....
  ...OPQQQPPPPPPPPPOPPPPPPPO....
  ...OPQPPPPPPPPPPOPPPPPPPPPO...
  ..OPQPPPOPPPPPOO.OOPPPPPPPDO..
  ..EQPPPO.OOOOO.....OOPPPPPDO..
  ..EPPPO.............OOPPPPD...
  ..EEPO................OOPDD...
  ..EE....................DD....
  ..E......................D....
`);

const span = (from, to) => ({ from, to });
const COAT = { 29: span(7, 40), 30: span(4, 43), 31: span(2, 45), 32: span(1, 46) };
// Where the coat hangs open at the throat.
const OPEN = {
  29: span(16, 31), 30: span(17, 30), 31: span(17, 30), 32: span(18, 29), 33: span(18, 29),
  34: span(19, 28), 35: span(20, 27), 36: span(21, 26), 37: span(22, 25), 38: span(23, 24),
};
let coat = fill(paint([]), (y) => COAT[y] ?? (y > 32 ? span(0, 47) : null), ['m', 'V', 'W'], { light: 0.3, shade: 0.66 });
coat = cut(coat, OPEN);

// A grubby shirt in the open collar, under the neck.
const shirt = grid(`
  rrrqqqqqqqqq
  rrrqqqqqqqqq
  .rrrqqqqqqq.
  ..rrqqqqqq..
  ...rrqqqq...
  ....rqqq....
`);

// The collar stands up behind the neck. Down the front, a seam and two dull buttons.
const collar = grid(`
  .........WW..............mm.........
  ........WVVm............mVVm........
  .......WVVVm............mVVVm.......
  ......WVVVVm............mVVVm.......
  ..........m..............m..........
  ...........m............m...........
  ............m..........m............
  .............m........m.............
  ..............m......m..............
  ...............m....m...............
  ................mmmm................
  .................mm.................
  ..................m.................
  .................qm.................
  ..................m.................
  ..................m.................
  ..................m.................
  .................qm.................
  ..................m.................
`);

// The cut-off badges: darker, unfaded patches with the stitch holes still in them,
// and a thread end hanging from the one on the chest.
const chestBadge = grid(`
  mVVVVm
  VWWWWV
  VWVVWV
  VWWWWV
  mVVVVm
  ..q...
  ..q...
  ...q..
`);
const shoulderBadge = grid(`
  .mmmm.
  mVVVVm
  mmmmmm
`);

let rest = paint([[18, 33, shirt], [10, 7, face]]);
// A short beard, close-cropped: one flat tone with a darker edge, lighter where the light catches the jaw.
rest = shade(rest, [12, 24, 35, 28], { 4: 'Q', 3: 'P', 2: 'P', 1: 'O' });
rest = paint([[0, 0, coat], [6, 28, collar], [6, 37, chestBadge], [38, 33, shoulderBadge], [9, 3, hair]], rest);

export default npc({
  name: 'corran-calm',
  rest,
  blink: [[18, 18, grid(`
    3333....3333
    2333....2222
    aaaa....aaaa
  `)]],
  half: [[18, 18, grid(`
    3333....3333
    aaaa....aaaa
  `)]],
  rim: { O: ']', P: ']', Q: ']', E: 's', m: 'W', V: 'W', 2: 'π', 3: 'π' },
});
