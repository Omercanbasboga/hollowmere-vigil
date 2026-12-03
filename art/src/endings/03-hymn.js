import { picture, grid, bayer } from '../scene.js';
import { W, sky, mere, reeds, stars } from './common.js';

// The Hymn Sung Twice: a still night on the mere. Two fishers have stopped rowing and sit with their
// oars up, listening. Under the boat the singing rises as slow rings of ward-light from far down.

const HORIZON = 34;
const BOAT_X = 60;
const BOAT_Y = 50;

const FISHERS = grid(`
  ...........................ll....
  ..ll......................lzzl...
  .lzzl.....................lzzl...
  .lzzl......................ll....
  ..ll......................lllll..
  .lllll...................llzlll..
  lllzlll..................llzlll..
  lllzlll..................llllll..
`);

export default picture('ending_03', { frames: 3, durations: [900, 900, 900] }, (c, f) => {
  sky(c, HORIZON, ['a', 'a', 'b', 'b', 'c'], 3);
  stars(c, HORIZON - 4, { col: 'd', bright: 'e', seed: 31, count: 34 });
  // a thin moon high on the right, a faint ring of haze round it
  c.each((x, y, ch) => ('ab'.includes(ch) && Math.hypot(x - 132, y - 10) < 9 && bayer(x, y, 0.5) ? 'c' : null));
  c.ellipse(132, 10, 4, 4, 'ι').ellipse(134, 9, 3.5, 4, 'a');
  // the far shore: a low line of reeds and the keep, tiny
  c.rect(0, HORIZON - 1, W, 2, 'a');
  reeds(c, 0, W, HORIZON - 1, { tall: 3, cols: ['a', 'a'], tip: null, density: 0.4, seed: 5 });
  c.rect(20, HORIZON - 9, 4, 8, 'a').rect(24, HORIZON - 5, 7, 4, 'a').set(21, HORIZON - 10, 'a').set(23, HORIZON - 10, 'a');
  c.set(22, HORIZON - 7, 'o');

  // the water, and the moon's broken line down it
  mere(c, HORIZON + 1, 90, f, { base: ['c', 'b', 'ζ', 'b', 'a'], glint: 'ζ', far: 'd', seed: 13, density: 0.22 });
  for (let y = HORIZON + 2; y < 58; y += 3) {
    const len = 1 + ((y * 7) % 4);
    c.rect(131 - (len >> 1) + (((y >> 1) + f) % 3) - 1, y, len, 1, y < 44 ? 'ι' : 'θ');
  }

  // the singing, rising from far under the boat as rings of ward-light
  const cx = BOAT_X + 20;
  for (let k = 0; k < 3; k++) {
    const r = 6 + k * 9 + f * 3;
    for (let a = 0; a < Math.PI * 2; a += 0.02) {
      const x = Math.round(cx + Math.cos(a) * r * 1.8);
      const y = Math.round(76 + Math.sin(a) * r * 0.42);
      if (y <= BOAT_Y + 9 || y >= 90) continue;
      const fade = r > 20 ? 0.3 : 0.6;
      if (bayer(x, y, fade)) c.set(x, y, r < 22 ? 'u' : 't');
    }
  }
  c.ellipse(cx, 80, 6, 2, 't').ellipse(cx, 80, 3, 1, 'u').set(cx, 80, 'v');

  // the boat, side on, lit faintly from the moon on the right
  c.poly([[BOAT_X, BOAT_Y + 6], [BOAT_X + 42, BOAT_Y + 6], [BOAT_X + 37, BOAT_Y + 11], [BOAT_X + 6, BOAT_Y + 11]], 'O');
  c.rect(BOAT_X + 1, BOAT_Y + 6, 41, 1, 'Q').rect(BOAT_X + 4, BOAT_Y + 8, 36, 1, 'P');
  c.rect(BOAT_X - 1, BOAT_Y + 4, 2, 3, 'P').rect(BOAT_X + 41, BOAT_Y + 4, 2, 3, 'P');
  c.stamp(BOAT_X + 4, BOAT_Y - 2, FISHERS, { l: 'a', z: 'a' });
  // moonlight on the right-hand edge of their heads and shoulders
  FISHERS.forEach((row, j) => {
    for (let i = row.length - 1; i >= 0; i--) {
      if (row[i] === '.') continue;
      if (i === row.length - 1 || row[i + 1] === '.') c.set(BOAT_X + 4 + i, BOAT_Y - 2 + j, j < 4 ? 'e' : 'd');
    }
  });
  // the oars, lifted clear of the water, dripping
  c.line(BOAT_X + 10, BOAT_Y + 4, BOAT_X - 6, BOAT_Y - 4, 'P').line(BOAT_X - 7, BOAT_Y - 5, BOAT_X - 10, BOAT_Y - 7, 'Q');
  c.line(BOAT_X + 32, BOAT_Y + 4, BOAT_X + 49, BOAT_Y - 3, 'P').line(BOAT_X + 50, BOAT_Y - 4, BOAT_X + 53, BOAT_Y - 6, 'Q');
  const drip = (f % 3) * 2;
  c.set(BOAT_X - 10, BOAT_Y - 4 + drip, 'θ').set(BOAT_X + 53, BOAT_Y - 3 + ((drip + 2) % 6), 'θ');
  // the boat's reflection, short and broken
  for (let x = BOAT_X + 4; x < BOAT_X + 38; x++) if (bayer(x, BOAT_Y + 12, 0.5)) c.set(x, BOAT_Y + 12, 'ζ');
  for (let x = BOAT_X + 8; x < BOAT_X + 34; x += 3) c.set(x + f, BOAT_Y + 13, 'θ');
});
