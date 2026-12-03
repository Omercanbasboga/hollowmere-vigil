// Small figures and props drawn by hand, shared by more than one picture.
import { grid } from '../scene.js';

// A grave moth at rest, seen from above, wings spread flat and wings half raised.
export const MOTH_FLAT = grid(`
  .q...q.
  qrq.qrq
  qrs1srq
  .qr1rq.
  ..q.q..
`);
export const MOTH_UP = grid(`
  ..q.q..
  .qrqrq.
  ..s1s..
  ..r1r..
  ...q...
`);

// The same moth large, wings folded over its back in a roof, the skull mark showing.
// Lit from the left, so the left wing is the pale one.
export const MOTH_BIG = grid(`
  .......q.....q........
  ........q...q.........
  .........q.q..........
  .........1rr1.........
  ........1rssr1........
  .......qrssssrq.......
  ......qrss11srrq......
  .....qrrss11srrrq.....
  ....qrrrs1111rrrqq....
  ....qrrrss1srrrrqq....
  ...qrrsrrs11rrrrqqq...
  ...qrrrrrssrrrrrqqq...
  ..qrrA6rrssrrr6Aqqqq..
  ..qrr66rrrsrrr66qqqq..
  .qrrrrrrrrsrrrrqqqqqq.
  .qrrrrrrrrsrrrqqqqqqq.
  .qqrrrrrrrsrrrqqqqqqq.
  ..qqqrrrrrsrrqqqqqqq..
  ....qqqqrrsrqqqqqq....
  .......qqq1qqqq.......
  ..........1...........
`);

// People seen from a long way off: head, shoulders, legs. b = a bundle on the back, k = a child on the shoulders.
export const WALKER = [
  grid(`
    .1.
    111
    111
    111
    1.1
    1.1
  `),
  grid(`
    .1..
    1111
    1111
    111.
    1.1.
    1..1
  `),
  grid(`
    .1.
    .1.
    111
    111
    111
    1.1
    1.1
  `),
  grid(`
    .11.
    .11.
    .1..
    111.
    111.
    1.1.
    1.1.
  `),
];
