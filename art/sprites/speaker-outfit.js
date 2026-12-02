import { grid } from '../frames.js';
import { overlay } from '../src/player.js';
import { HOOD, HOOD_OPENING, blank, cut, edge, fill, outfit, torso } from '../src/outfit.js';

// Speaker: a teal travelling hood and cloak trimmed in bone, a cord of oath-tokens across
// the chest. The tokens are round and strung with knots between them.
let rows = blank();
rows = fill(rows, HOOD, ['k', 'l', 'z'], { rim: 't' });
rows = fill(rows, torso, ['k', 'l', 'z'], { rim: 't' });
rows = cut(rows, HOOD_OPENING);
rows = edge(rows, HOOD_OPENING, 'z', 'k');

// Shadow under the hood's brow.
rows = overlay(rows, 14, 6, grid(`
  .......aaaaaa.......
  ....aaaaaaaaaaaa....
  ..aaaa........aaaa..
  .aa..............aa.
  aa................aa
`));

// Mantle over the shoulders with a bone-stitched hem, folds, the clasp and the token cord.
rows = overlay(rows, 0, 29, grid(`
  ......zzzz.........................llllkkkt.....
  ....zzzzzzl.......................lllkkkkkkt....
  ...zzzzzzzll.....................llllkkkkkkkt...
  ..zzzzzzzlllll..................lllllkkkkkkkkt..
  .zzzzzzzzlllllll..............klllllkkkkkkkkkkt.
  zzzzzzzllllllllllk...qrrq...kllllllkkkkkkkkkkkkt
  zzzzzzlllllllllllkkk.rssr.kkllllllkkkkkkkkkkkkkt
  zzzzzzllllllllllllkkkkqqkkkllllllkkkkkkkkkkkkkkt
  zzzzzlllllllllllllllkkbbkkklllllkkkkkkkkkkkkkkkt
  zzzzzllllllllllllllkkbbbbkkkllllkkkkkkkkkkkkkkkt
  qzzzzzlllllllllllllkkbbbbkkklllkkkkkkkkkkkkkkkkq
  .rqzzzzllllllllllkkbbbbbbkklllkkkkkkkkkkkkkkqr..
  ...qrqzzllllllllkkbbbbbbbbkkkkkkkkkkkkkkqrq.....
  zz....qrqrlllllkkbbbbbbbbbbkkkkkkkkkrqrq......kt
  zzz.......qrqrqrqbbbbbbbbbbqrqrqrqrq........kkkt
  zzzl.............lkbbbbbbbbkl.............kkkkkt
  zzzll...........lkkbbbbbbbbkkl...........kkkkkkt
  zzzlll.........llkkbbbbbbbbkkll.........kkkkkkkt
  zzzllll.......lllkkbbbbbbbbkklll.......kkkkkkkkt
`));

// Oath-tokens on a cord: a bone disc, a bronze coin, a ward-stone, a bone disc, a knot between each.
rows = overlay(rows, 13, 33, grid(`
  P....................P
  .P..................P.
  ..PP..............PP..
  ..rsr.PPP....PPP.qrq..
  ..qrq.nop.uvt.pon.rsr.
  ...q..non.tut.nmn.qrq.
  ...........t..........
`));

// Fold lines in the lower cloak.
rows = overlay(rows, 4, 42, grid(`
  ......k...............................l.....
  ......k...........................l...l.....
  .....kk.....k.....................l....l....
  .....k......k......................l...l....
  .....k.....kk.......................l...l...
  ....kk.....k........................l...l...
`));

export default outfit('speaker-outfit', rows);
