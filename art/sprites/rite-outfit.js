import { grid } from '../frames.js';
import { overlay } from '../src/player.js';
import { NECKLINE, blank, cut, fill, outfit, torso } from '../src/outfit.js';

// Rite: a ward-keeper's slate robe with the cowl down, a teal stole chalked with ward
// signs that still give off a little light, and a small ledger hung at the chest.
let rows = blank();
rows = fill(rows, torso, ['b', 'c', 'd']);
rows = cut(rows, NECKLINE);

// Cowl lying in folds round the neck and shoulders.
rows = overlay(rows, 4, 27, grid(`
  ..........ddc..............ccb..........
  .......ddddcc..............cccbbb.......
  .....eddddcc................ccbbbbb.....
  ...eeddddccb................bcccbbbba...
  ..eedddccbb..................bbccbbbba..
  .eeddcccbb....................bbbcbbbba.
  eeddcccbb......................abbbcbbba
  eddcccbbbcc..................ccbbbbcbbba
  dddcccbbbbccc..............cccbbbbbcbbba
  .ddccbbbbbbbccdd........ddccbbbbbbbbbba.
  ..dcccbbbbbbbbccdddddddddccbbbbbbbbbaa..
  ....ccbbbbbbbbbbbccccccccbbbbbbbbbaa....
`));

// The stole: two teal bands down the front with chalk signs and ward-light.
rows = overlay(rows, 13, 37, grid(`
  tuut................tuut
  tuvt................tvut
  tsut................tust
  tuut................tuut
  trst................tsrt
  tuut................tuut
  tuvt................tvut
  tust................tsut
  tuut................tuut
  tsrt................trst
  tuut................tuut
`));

// Chalk ward-marks drawn on the robe itself.
rows = overlay(rows, 3, 39, grid(`
  ..r.....................................
  .rvr....................................
  ..r...................................r.
  .....................................rur
  ......................................r.
`));

// The ledger, hanging from a cord: leather boards, pages showing at the edge, a clasp.
rows = overlay(rows, 18, 36, grid(`
  q.........
  .q........
  ..q.......
  ..OQQPPO..
  ..Q]QQPrr.
  ..PQpQPsr.
  ..PQQQPsr.
  ..PQQQPrr.
  ..OPPPPO..
`));

export default outfit('rite-outfit', rows, { b: 'e', c: 'e', d: 'e', a: 'd' });
