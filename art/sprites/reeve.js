import { grid } from '../frames.js';
import { fill } from '../src/outfit.js';
import { npc, paint, rowsOf } from '../src/npc.js';

// Reeve Odo Harl: a neat, tired man in a good coat, used to being believed. Long face,
// clean-shaven, hair combed flat with a careful parting, grey coming in. The coat is
// buttoned to the neck, with a fur collar and the reeve's chain over it.
const face = rowsOf('reeve face', 24, [
  '........33333322........',
  '......334444333222......',
  '....3344444333322221....',
  '...334444433333222211...',
  '..33444443333333222111..',
  '..34444433333333222211..',
  '.234444333333332222111..',
  '.234443333333333222211..',
  '.234433333333332222211..',
  '2234OOOOP3443POOOO221121',
  '323433222243322222222112',
  '323433aaaa4322aaaa221121',
  '323433asdaa322asda211121',
  '3223442cc2432222cc211121',
  '.2234422224322122221111.',
  '..23444333342112222111..',
  '..2344433334211222211...',
  '...234433332111222111...',
  '...23443333322222111....',
  '....234431111112211.....',
  '....2344333332222111....',
  '.....234443322221111....',
  '......2344443222111.....',
  '........2222221111......',
  '.........11111111.......',
  '.........32211111.......',
  '.........33221111.......',
  '.........33322111.......',
]);

// Dark hair combed flat from a side parting, grey at the temples, a little thin on top.
const hair = grid(`
  ..........aaaaaaaa........
  .......aaOOPOOOOOOaaa.....
  .....aOOPO3OOOOBOOOOOaa...
  ....aOPPOO3PPOOOOBOOOOOa..
  ...aOPOOOa3OPPPOOOOBOOOOa.
  ...aOOOOa.aOOOPPPOOOOBOOa.
  ..aOOOa.....aaOOOPPOOOOOa.
  ..EOa..........aaaOOOOOEa.
  ..EO..............aaOOOE..
  ..E....................E..
`);

const span = (from, to) => ({ from, to });
const COAT = { 30: span(7, 40), 31: span(4, 43), 32: span(2, 45), 33: span(1, 46) };
const coat = fill(paint([]), (y) => COAT[y] ?? (y > 33 ? span(0, 47) : null), ['g', 'h', 'i'], { light: 0.18, shade: 0.66 });

// A white stock at the throat, the fur collar, brass buttons down the front and the chain.
const front = grid(`
  ...........OPPPPrsssrrrrqPPPPO...........
  ........OPPQQPPPPrsrrrqPPPPPPPPPO........
  ......OPQQQPPPPPPPrrrqPPPPPPPPPPOOO......
  ....OPQQQPPPPPPPPPPhhPPPPPPPPPPPOOOOO....
  ...OPQQPPPPPPPP....hg.....OPPPPPOOOOOO...
  ..OPQPPPPPPP........hp......OPPPPPOOOO...
  ..OPPPPPP...........hg.........OOOOOO....
  ...OOO..............hg.......o...........
  .....r..............hp......r............
  ......r.............hg.....o.............
  .......o............hg....r..............
  ........r...........hp...o...............
  .........o..........hg..r................
  ..........r.........hg.o.................
  ...........o.r.o.r.ohp...................
  ...................pop...................
  ....................p....................
`);

let rest = paint([[12, 7, face]]);
rest = paint([[0, 0, coat], [4, 29, front], [11, 3, hair]], rest);

export default npc({
  name: 'reeve-calm',
  rest,
  blink: [[18, 18, grid(`
    3333....3322
    3333....2222
    2aaa....aaa2
  `)]],
  half: [[18, 18, grid(`
    3333....3322
    aaaa....aaaa
  `)]],
  rim: { a: 'd', O: ']', P: ']', Q: ']', E: 'r', g: 'j', h: 'j', i: 'j', 2: 'π', 3: 'π' },
});
