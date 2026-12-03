import { picture, grid, bayer, hash } from '../scene.js';
import { relight } from './common.js';

// The Second Reeve: midwinter at the well. Your hand, in Odo's good coat, goes into the crock of
// mussel shells and comes up with one. The village stands in the snow behind and waits for the name.

const CROCK = grid(`
  ......OOOOOOOOOOOO......
  .....OPPQQQQQQQQPPO.....
  .....OOOOOOOOOOOOOO.....
  ......OPQQQQQQQQPO......
  .......PQQQQQQQQP.......
  ......PQQrQQQQQQQP......
  .....PQQrrQQQQQQQPP.....
  ....PQQrrQQQQQQQQQPP....
  ...PQQrrQQQQQQQQQQQPP...
  ..PQQrrQQQQQQQQQQQQQPP..
  ..PQrrQQQQQQQQQQQQQQPP..
  .PQQrQQQQQQQQQQQQQQQPPP.
  .PQQrQQQQQQQQQQQQQQQPPP.
  .PQQQQQQQQQQQQQQQQQQPPP.
  .PQQQQQQQQQQQQQQQQQPPPP.
  .PPQQQQQQQQQQQQQQQQPPPO.
  ..PQQQQQQQQQQQQQQQPPPO..
  ..PPQQQQQQQQQQQQQQPPPO..
  ...PPQQQQQQQQQQQQPPPO...
  ....PPPQQQQQQQQPPPOO....
  .....OPPPPPPPPPPPPO.....
  ......OOOOOOOOOOOO......
`);

// The hand, back up, pinching a mussel shell; the fur cuff of the sleeve above it.
const HAND = grid(`
  .......qrrrq...
  ......qrrsrrq..
  .....qrrrrrrq..
  ....34433qqq...
  ...3444333.....
  ..34443332.....
  ..3443332......
  ...43322.......
  ...3322........
  ..5c32.........
  .5c6c5.........
  .5cA65.........
  ..555..........
`);

export default picture('ending_02', { frames: 4, durations: [450, 450, 450, 450] }, (c, f) => {
  // night, and the village roofs against it
  c.rect(0, 0, 160, 90, 'a');
  for (const [x, top, w] of [[-4, 8, 30], [24, 2, 28], [50, 10, 24], [72, 4, 32], [102, 0, 26], [126, 6, 38]]) {
    c.poly([[x, top + 8], [x + w / 2, top], [x + w, top + 8], [x + w, 40], [x, 40]], 'b');
    c.line(x, top + 8, x + w / 2, top, 'd').line(x + w / 2, top, x + w, top + 8, 'c');
    if (hash(x, 1, 2) < 0.6) c.rect(x + 6, top + 13, 3, 3, 'n').set(x + 7, top + 14, 'o');
  }
  // the crowd, three rows deep, faces turned toward the well; only the near row shows faces
  for (let row = 0; row < 3; row++) {
    for (let k = 0; k < 15; k++) {
      const x = Math.floor(k * 11 + hash(k, row, 8) * 8 - 6 + row * 4);
      const y = 24 + row * 7 + Math.floor(hash(k, row + 5, 8) * 4);
      if (row === 2 && hash(k, 9, 8) < 0.3) continue;
      const body = row === 2 ? 'b' : 'a';
      c.ellipse(x + 4, y + 14, 6, 9, body);
      if (row === 2) c.line(x - 1, y + 9, x + 3, y + 6, 'c');
      const hood = hash(k, row, 3) < 0.5;
      c.ellipse(x + 4, y + 2, hood ? 3.5 : 3, hood ? 4 : 3.5, body);
      if (row === 2) {
        c.rect(x + 3, y + 2, 2, 3, '1');
        if (x < 70) c.set(x + 3, y + 2, '2');
      }
    }
  }

  // the lantern on its post at the left
  c.rect(10, 0, 2, 70, 'O').rect(10, 8, 12, 2, 'O').rect(19, 10, 1, 3, 'O');
  c.rect(16, 13, 7, 8, 'n').rect(17, 14, 5, 6, 'o').rect(18, 15, 3, 4, 'p').rect(16, 12, 7, 1, 'O').rect(16, 21, 7, 1, 'O');
  relight(c, (x, y) => Math.max(-1, 1.4 - Math.hypot(x - 19, (y - 17) * 1.2) / 30));
  // its glow in the frost on the air, breathing a pixel in and out as the flame moves
  const reach = 9 + [0, 1, 1, 0][f];
  c.each((x, y, ch) => {
    const d = Math.hypot(x - 19, (y - 17) * 1.1);
    if (d < 5 || d > reach || !'abc'.includes(ch)) return null;
    return bayer(x, y, d < reach - 3 ? 0.5 : 0.25) ? 'm' : null;
  });

  // the well curb along the bottom, snow on it
  c.rect(0, 70, 160, 20, 'c').rect(0, 70, 160, 4, 'f').rect(0, 74, 160, 1, 'd').rect(0, 89, 160, 1, 'b');
  for (let x = 0; x < 160; x++) if (hash(x >> 1, 1, 3) < 0.4) c.set(x, 69, 's');
  for (let x = 6; x < 160; x += 22) c.rect(x, 75, 1, 14, 'b');
  c.rect(0, 82, 160, 1, 'b');
  relight(c, (x, y) => (y >= 69 ? Math.max(-1, 0.6 - Math.hypot(x - 40, y - 60) / 60) : 0));

  // the crock, and your arm coming down to it from the right
  c.stamp(74, 48, CROCK);
  c.poly([[160, 18], [160, 27], [103, 40], [97, 34]], 'w');
  c.line(97, 34, 160, 18, 'm').line(98, 33, 160, 17, 'm');
  for (const x of [116, 131, 146]) c.line(x, 31 - (x - 116) * 0.27, x + 2, 35 - (x - 116) * 0.27, 'B');
  // a dark edge round the bare hand so it stands clear of the red sleeve and the crowd
  HAND.forEach((row, j) => [...row].forEach((ch, i) => {
    if (!'234'.includes(ch)) return;
    for (const [dx, dy] of [[1, 0], [0, 1], [-1, 0], [0, -1]]) {
      if ((HAND[j + dy]?.[i + dx] ?? '.') === '.') c.set(84 + i + dx, 30 + j + dy, 'a');
    }
  }));
  c.stamp(84, 30, HAND);
  // a shell already drawn this year, left on the curb
  c.stamp(38, 66, grid(`
    .5c.
    5c65
    .55.
  `));

  // snow, falling slowly; each flake loops inside its own 8-row strip so the cycle closes
  for (let k = 0; k < 70; k++) {
    const x = Math.floor(hash(k, 1, 5) * 160) + [0, 1, 0, -1][(f + k) % 4];
    const base = Math.floor(hash(k, 2, 5) * 88);
    const y = base - (base % 8) + ((base + f * 2) % 8);
    c.set(x, y, k % 4 === 0 ? 's' : 'e');
  }
});
