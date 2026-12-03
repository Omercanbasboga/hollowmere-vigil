import { grid } from '../frames.js';
import { cut, fill } from '../src/outfit.js';
import { npc, paint, rowsOf } from '../src/npc.js';

// Sister Ilse: about fifty, grey and silent for thirty years. Brows drawn up in the middle,
// a mouth pressed shut, a choir-sister's high collar, and the slate on its string.
const face = rowsOf('ilse face', 26, [
  '.........33333322.........',
  '.......334444333222.......',
  '.....3344444333322221.....',
  '....334444433333222211....',
  '...33444443333333222111...',
  '..2344444333333332222111..',
  '..2344433333333332222111..',
  '..2344333332333322222111..',
  '..234333333d3332d222221...',
  '232333dddd34432dddd2221121',
  '34234332222433222222211121',
  '3423433aaaa4322aaaa2211121',
  '3223433afda4322afda2111121',
  '32234443cc243222cc22111121',
  '.223444433243212222211111.',
  '...34423323421122212111...',
  '....342333332122221111....',
  '.....3423111111221111.....',
  '......32433322222211......',
  '.......234433322111.......',
  '........2234432211........',
  '.........11222211.........',
  '.........11111111.........',
  '.........32211111.........',
  '.........33221111.........',
  '.........33322111.........',
  '.........33322111.........',
  '.........33322111.........',
]);

// Grey hair parted in the middle and drawn back tight over the ears.
const hair = grid(`
  ...........DDDDD...........
  ........DDEEEFDCCC.........
  ......DEEFFFFDDDDDDCC......
  .....DEFFFFFFDDDDDDDCC.....
  ....DEFFEEEEEDDDDDDDDCC....
  ...DEFFEEEEE.DDDDDDDDDCC...
  ...DEFEEE.........DDDDDCC..
  ..DEFEE............DDDDCC..
  ..DEEE..............DDDCC..
  ..DEE................DDCC..
  ..DEE.................DCC..
  ..DEE.................DCC..
  ..DEE.................DCC..
  ..DEE.................DC...
  ...DE.................DC...
  ...D...................C...
`);

const span = (from, to) => ({ from, to });
const COAT = { 29: span(8, 39), 30: span(6, 41), 31: span(4, 43), 32: span(3, 44), 33: span(2, 45) };
let coat = fill(paint([]), (y) => COAT[y] ?? (y > 33 ? span(1, 46) : null), ['a', 'b', 'c'], { light: 0.3, shade: 0.68 });
coat = cut(coat, { 29: span(18, 29), 30: span(18, 29) });

// The standing collar with a bone-white band, buttoned to the throat.
const collar = grid(`
  ...rrrqqqqqqqqqqqq...
  ..rssrrrrrrrrrrrrq...
  ..rrrrqqqqqqqqqqqq...
  .........e...........
  .........d...........
`);

// The slate hangs on a string round her neck: a wooden frame catching the light at its corner,
// two lines of chalk writing, the last word struck through.
const slate = grid(`
  ..q...............q..
  ...q.............q...
  ....q...........q....
  .....q.........q.....
  ..ppQQQQQQQQQQQQQQP..
  ..paaaaaaaaaaaaaaaP..
  ..QabbbbbbbbbbbbbaP..
  ..QabfbfffbbffbfbaP..
  ..QabffbfbbfbfbfbaP..
  ..QabbbbbbbbbbbbbaP..
  ..QabfbbfbffbfbbbaP..
  ..QabffeeeeebfbbbaP..
`);

let rest = paint([[11, 7, face]]);
rest = paint([[0, 0, coat], [13, 29, collar], [13, 32, slate], [10, 3, hair]], rest);

export default npc({
  name: 'ilse-calm',
  rest,
  blink: [[18, 18, grid(`
    3333....3322
    3333....3222
    2aaa....aaa2
  `)]],
  half: [[18, 18, grid(`
    3333....3322
    aaaa....aaaa
  `)]],
  rim: { C: 'r', D: 'r', E: 'r', a: 'd', b: 'd', c: 'd', 2: 'π', 3: 'π' },
});
