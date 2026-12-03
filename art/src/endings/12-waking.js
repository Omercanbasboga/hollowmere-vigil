import { picture, grid, bayer, hash } from '../scene.js';
import { W, sky, mere, reeds, keep } from './common.js';

// Waking: morning, and the mere flat and grey and not waiting for anything. You have walked down the
// causeway with your hands in your pockets; at the well somebody calls you by your name, and you
// turn round. High over the keep the last of the moths go up into the light and do not come back.

const HORIZON = 40;

// You, turned half round on the causeway; hands in pockets.
const YOU = grid(`
  .OOO.
  OO32O
  .O32.
  .lzl.
  lzzzl
  lzllz
  .lzl.
  .k.k.
  .k.k.
`);
// At the well, someone with an arm up, calling.
const CALLER = grid(`
  2....
  P.PP.
  .P32.
  .PP2.
  PmmmP
  .mmm.
  .mmm.
  .m.m.
  .O.O.
`);

export default picture('ending_12', { frames: 3, durations: [700, 700, 700] }, (c, f) => {
  // just after sunrise: rose high up, gold toward the water
  sky(c, HORIZON, ['β', 'γ', 'δ', 'δ'], 4);
  c.rect(0, HORIZON - 4, W, 3, 'ε');
  c.each((x, y) => (y === HORIZON - 5 && bayer(x, y, 0.5) ? 'ε' : null));
  // the moths, a thin grey drift going up from the keep and out of the picture
  for (let k = 0; k < 46; k++) {
    const t = k / 46;
    const x = Math.round(26 + t * 118 + (hash(k, 1, 7) - 0.5) * (6 + t * 26) + ((k + f) % 3) - 1);
    const y = Math.round(22 - t * 22 + (hash(k, 2, 7) - 0.5) * (4 + t * 14) - f);
    if (y < 0) continue;
    c.set(x, y, t < 0.5 ? 'α' : 'β');
    if (t < 0.4 && (k + f) % 2) c.set(x + 1, y, 'α');
  }
  // far shore
  c.rect(0, HORIZON - 1, W, 2, 'β');
  reeds(c, 0, W, HORIZON - 1, { tall: 3, cols: ['β', 'β'], tip: null, density: 0.35, seed: 23 });

  // the water, flat and grey: very few ripples
  mere(c, HORIZON + 1, 90, f, { base: ['γ', 'θ', 'η', 'η'], glint: 'δ', far: 'ε', seed: 9, density: 0.12 });

  // the keep, small and far on its rock, lit from the morning on the right
  keep(c, 12, HORIZON + 6, { lit: 'β', dark: 'α' });

  // the causeway: a stone road coming down from the keep toward us and the village on the right
  c.poly([[50, HORIZON + 4], [58, HORIZON + 4], [138, 90], [104, 90]], 'q');
  c.poly([[50, HORIZON + 4], [54, HORIZON + 4], [112, 90], [104, 90]], 'r');
  c.line(58, HORIZON + 4, 138, 90, 'P').line(50, HORIZON + 4, 104, 90, 'P');
  for (let y = HORIZON + 8; y < 90; y += 4) {
    const t = (y - HORIZON - 4) / (90 - HORIZON - 4);
    const xl = 50 + t * 54;
    const xr = 58 + t * 80;
    for (let x = Math.ceil(xl) + 1; x < xr - 1; x += 3 + Math.floor(t * 4)) c.set(x, y, 'P');
  }
  // the near end: the first houses of the village, and the well in front of them
  for (const [x, w, top] of [[118, 22, 40], [138, 24, 36]]) {
    c.poly([[x - 2, top + 8], [x + w / 2, top], [x + w + 2, top + 8]], '[');
    c.poly([[x + w / 2, top], [x + w + 2, top + 8], [x + w / 2, top + 8]], ']');
    c.rect(x, top + 8, w, 26, 'q').rect(x, top + 8, 2, 26, 'B').rect(x - 2, top + 8, w + 4, 1, 'O');
    c.rect(x + 6, top + 18, 6, 16, 'O').rect(x + w - 8, top + 12, 4, 4, 'P');
  }
  c.rect(112, 70, 48, 20, 'd');
  c.each((x, y) => (y > 70 && x > 112 && bayer(x, y, 0.25) ? 'c' : null));
  c.ellipse(146, 74, 10, 3, 'c').rect(136, 74, 21, 8, 'd').ellipse(146, 74, 8, 2, 'a');
  c.rect(136, 74, 21, 1, 'f').rect(137, 62, 1, 12, 'O').rect(155, 62, 1, 12, 'O').rect(136, 61, 21, 1, 'P');
  // someone at the well, calling up the road
  c.stamp(127, 63, CALLER);
  // you, on the causeway, turning round at your name
  c.stamp(92, 64, YOU);
  // your shadow on the stones, toward us and left, away from the morning
  c.rect(90, 73, 4, 1, 'Q').set(89, 74, 'Q');

  // reeds at the near left edge
  reeds(c, 0, 40, 90, { tall: 18, cols: ['h', 'i'], tip: 'q', density: 0.45, seed: 27 });
});
