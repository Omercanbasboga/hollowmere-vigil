import { picture, grid, bayer, hash } from '../scene.js';
import { W, sky, mere, reeds, stars, rimLight } from './common.js';

// Among the Lost: from the fen landing at night, a light moving along the bottom of the mere with a
// great many smaller lights behind it. Two fen children sit at the end of the landing and watch.
// They are not afraid of it.

const HORIZON = 28;

// Two children from behind, sitting on the edge with their legs over the water.
// The glow out on the water catches the tops of their heads and shoulders.
const CHILDREN = grid(`
  ...ccc.........ccc...
  ..cabac.......cabac..
  ..aaaaa.......aaaaa..
  ...aaa.........aaa...
  ..caaac.......caaaac.
  .caaaaac.....caaaaaa.
  .aaaaaaa.....aaaaaaa.
  .aaaaaaa.....aaaaaaa.
  .aaaaaaa......aaaaa..
  ..a...a.......a...a..
  ..a...a.......a...a..
  ..a...a........a..a..
`);

const SHELL = grid(`
  .5c.
  5c65
  .55.
`);

// The path of the procession: from far off by the left shore, curving in toward the landing.
const path = (t) => ({ x: 8 + t * 108 + Math.sin(t * 3.2) * 10, y: HORIZON + 4 + t * t * 36 });
const LEAD = path(1);

export default picture('ending_06', { frames: 3, durations: [800, 800, 800] }, (c, f) => {
  sky(c, HORIZON, ['a', 'a', 'b'], 3);
  stars(c, HORIZON - 3, { col: 'c', bright: 'e', seed: 6, count: 30 });
  c.rect(0, HORIZON - 1, W, 2, 'a');
  reeds(c, 0, W, HORIZON - 1, { tall: 4, cols: ['a', 'a'], tip: null, density: 0.45, seed: 14 });

  mere(c, HORIZON + 1, 90, f, { base: ['b', 'b', 'ζ', 'b', 'a'], glint: 'ζ', far: 'c', seed: 2, density: 0.15 });

  // the halo of the leader, wide and faint, spreading under the surface
  c.each((x, y) => {
    const d = Math.hypot((x - LEAD.x) / 2.4, y - LEAD.y);
    if (y <= HORIZON + 2 || d > 12) return null;
    return bayer(x, y, Math.min(0.5, (12 - d) / 14) + (f === 1 ? 0.06 : 0)) ? 't' : null;
  });

  // the followers: dim and small far off, larger near the leader; each one flickers in turn
  for (let k = 0; k < 44; k++) {
    const t = k / 44;
    const p = path(t);
    const x = Math.round(p.x + (hash(k, 2, 4) - 0.5) * (3 + t * 12));
    const y = Math.round(p.y + (hash(k, 3, 4) - 0.5) * (1 + t * 6));
    const bright = (k + f) % 3 !== 0;
    if (t < 0.3) {
      c.set(x, y, bright ? 't' : 'ζ');
    } else if (t < 0.65) {
      c.set(x, y, bright ? 'u' : 't').set(x + 1, y, 't');
    } else {
      c.rect(x - 1, y, 4, 1, 't').rect(x, y, 2, 1, bright ? 'u' : 't');
      if (bright) c.set(x, y - 1, 't').set(x + 1, y - 1, 't');
      if (bright && hash(k, 5, 4) < 0.4) c.set(x, y, 'v');
    }
  }
  // the leader: the Warden walking the bottom
  const lx = Math.round(LEAD.x);
  const ly = Math.round(LEAD.y);
  c.ellipse(lx, ly, 6, 2.5, 'u').ellipse(lx, ly, 3, 1.5, 'v').rect(lx - 1, ly, 3, 1, 'ι');
  // the surface passing over the lights, so they read as under the water
  for (let y = HORIZON + 4; y < 90; y += 3) {
    for (let x = 0; x < W; x++) {
      const px = (x + (y % 2 ? f : -f) + W) % W;
      if (hash(x >> 2, y, 3) < 0.35 && 'tuv'.includes(c.get(px, y))) c.set(px, y, c.get(px, y) === 'v' ? 'u' : 'ζ');
    }
  }

  // the glow breaks on the surface into points of light, more of them nearer the leader
  for (let k = 0; k < 36; k++) {
    const a = hash(k, 1, 12) * Math.PI * 2;
    const d = 4 + hash(k, 2, 12) * 34;
    const x = Math.round(LEAD.x + Math.cos(a) * d * 1.6);
    const y = Math.round(LEAD.y + Math.sin(a) * d * 0.35);
    if (y <= HORIZON + 2 || (k + f) % 3 === 0) continue;
    c.set(x, y, d < 14 ? 'v' : 'u');
  }

  // the landing: boards out from the left, posts into the water
  c.poly([[0, 72], [70, 70], [70, 74], [0, 80]], 'O');
  c.line(0, 72, 70, 70, 'P');
  for (let x = 4; x < 70; x += 7) c.line(x, 72 - Math.round(x / 35), x + 1, 79 - Math.round(x / 11), 'a');
  c.poly([[0, 80], [70, 74], [70, 76], [0, 83]], 'a');
  for (const x of [6, 32, 60]) c.rect(x, 76, 3, 14, 'a').rect(x, 76, 1, 14, 'O');
  // the children at the end, and a mussel shell on the boards for the Warden
  c.stamp(44, 59, CHILDREN);
  // both of them caught along the top and the side turned toward the glow
  rimLight(c, 44, 59, CHILDREN, 'top', 'u');
  rimLight(c, 44, 59, CHILDREN, 'right', 't');
  c.stamp(30, 69, SHELL);
  // near reeds, bottom right, black
  reeds(c, 132, W, 90, { tall: 26, cols: ['a', 'a'], tip: 'b', density: 0.5, seed: 16 });
});
