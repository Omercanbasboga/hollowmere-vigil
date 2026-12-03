import { picture, grid, bayer, hash } from '../scene.js';
import { blockWall, rimLight } from './common.js';

// A Soldier's Last Watch: Corran's coat folded on the bottom step of the stone room, and a turnip
// beside it, the first year's offering. Daylight comes down the stair from the right; the stone
// stands in the dark on the left with its crack shut.

const COAT = grid(`
  .........OPPPPPPPPPPPPPPPPPPPPPOO.....
  ......OOPQQQQQQQQQQQQQQQQQQQQQQQPO....
  ....OOPQQrrrQQQQQQQQQQQQQQQQQQQQQPPO..
  ...OPQQrrrrrrQQQQQQQPQQQQQQQQQQQQQQPO.
  ...OPQQQrrrrQQQQQQQQpQQQQQQQQQQQQQQPO.
  ...OPPQQQQQQQQQQQQQQPQQQQQQQQQQQQQPPO.
  ...OOPPPQQQQQQQQQQQQpQQQQQQQQQQPPPPOO.
  ....OOOPPPPPPPPPPPPPPPPPPPPPPPPPPOOO..
  ...OPQQQQQQQQQQQQQQQQQQQQQQQQQPPPOQQPO
  ..OPPQQQQQQQQQQQQQQQQQQQQQQQQQPPPOPPPO
  ..OOPPPPPPPPPPPPPPPPPPPPPPPPPPPPPOOOOO
  ...OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO...
`);

const TURNIP = grid(`
  ......j....i...
  ....i.jj..ii...
  .....ijjjii....
  ......ijji.....
  .......ii......
  .....55666.....
  ....5666AAA....
  ...566666AAs...
  ..5r6666AAsss..
  ..qr666Asssss..
  ..qrrr6ssssrr..
  ..qqrrrrsssrr..
  ...qqrrrrrrq...
  ....qqqrrrq....
  ......qqq......
  .......q.......
`);

export default picture('ending_04', { frames: 2, durations: [1400, 1400] }, (c, f) => {
  // back wall, dark, picking up the daylight toward the right
  blockWall(c, 0, 0, 160, 66, { face: 'b', shade: 'b', mortar: 'a', seed: 4, light: (x) => (x > 100 ? 'c' : null) });
  c.each((x, y) => (y < 66 && x > 96 && bayer(x, y, Math.min(1, (x - 96) / 70)) && c.get(x, y) === 'b' ? 'c' : null));
  // floor
  c.rect(0, 66, 160, 24, 'a');
  c.each((x, y) => (y >= 66 && bayer(x, y, 0.25 - (y - 66) * 0.01) ? 'b' : null));

  // the stone, left, a dark slab with the crack closed
  c.poly([[6, 72], [10, 20], [16, 8], [26, 4], [38, 9], [44, 22], [46, 72]], 'b');
  c.poly([[30, 72], [36, 9], [38, 9], [44, 22], [46, 72]], 'a');
  c.poly([[10, 26], [14, 12], [20, 8], [17, 40], [12, 64]], 'c');
  for (let y = 12; y < 66; y++) {
    const x = 26 + Math.round(Math.sin(y * 0.45) * 1.5 + (y % 7 === 0 ? 1 : 0));
    c.set(x, y, 'a');
    if (y === 30 || y === 47) c.set(x + 1, y, 't');
  }
  // the pool in front of it, flat and black with one cold line
  c.ellipse(30, 78, 26, 5, 'a').rect(10, 77, 36, 1, 'ζ');
  c.rect(16, 79, 10, 1, 't');

  // the stair, coming down from the doorway at the top right
  const steps = [
    [62, 70, 98], [76, 61, 98], [90, 52, 98], [104, 43, 98], [117, 34, 98], [130, 25, 98], [142, 16, 98],
  ];
  steps.slice().reverse().forEach(([x, y], i) => {
    const lit = 6 - i;
    c.rect(x, y, 160 - x, 9, 'b');
    c.rect(x, y, 160 - x, 2, lit < 2 ? 'd' : 'e');
    c.rect(x, y + 2, 1, 7, 'a');
    if (lit > 3) c.rect(x + 1, y + 2, 160 - x - 1, 3, 'c');
  });
  // the bottom step is the big one, close to us
  c.rect(52, 70, 108, 12, 'c').rect(52, 70, 108, 2, 'e').rect(52, 72, 108, 1, 'd').rect(52, 82, 108, 1, 'a');
  c.rect(52, 78, 108, 4, 'b');
  for (let x = 58; x < 160; x += 23) c.rect(x, 73, 1, 9, 'b');
  // the doorway's daylight, falling down the stair
  c.rect(150, 0, 10, 16, 'f');
  c.each((x, y) => {
    const band = x - (150 - (y - 16) * 1.05);
    if (y < 16 || band < -2 || band > 30) return null;
    const ch = c.get(x, y);
    const t = 0.35 - Math.abs(band - 14) * 0.02;
    if (ch === 'e' && bayer(x, y, 0.6)) return 'f';
    if ((ch === 'b' || ch === 'c') && bayer(x, y, t)) return ch === 'b' ? 'c' : 'd';
    return null;
  });

  // dust in the light, drifting
  for (let k = 0; k < 10; k++) {
    const x = 112 + Math.floor(hash(k, 1, 7) * 40);
    const y = 8 + Math.floor(hash(k, 2, 7) * 50) + (f ? (k & 1 ? 1 : -1) : 0);
    if (y > 4 && c.get(x, y) !== 'f') c.set(x, y, 'e');
  }

  // the coat, folded, and the turnip beside it
  // a patch of the daylight lands on the step where they sit
  c.each((x, y) => (y >= 70 && y < 72 && x > 60 && x < 136 && bayer(x, y, 0.75 - Math.abs(x - 96) / 60) ? 'f' : null));
  c.rect(66, 71, 36, 1, 'a');
  c.stamp(62, 59, COAT);
  c.rect(108, 71, 13, 1, 'a');
  c.stamp(107, 55, TURNIP);
  // the daylight from the doorway catches their tops and the sides turned toward it
  rimLight(c, 62, 59, COAT, 'top', 'Q');
  rimLight(c, 107, 55, TURNIP, 'right', 's', { skip: 'ij' });
  rimLight(c, 107, 55, TURNIP, 'top', 'j', { skip: '56Aqrs' });
});
