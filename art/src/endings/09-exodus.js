import { picture, bayer, hash } from '../scene.js';
import { W, sky, mere, reeds } from './common.js';
import { WALKER } from './figures.js';

// Exodus: Hollowmere under the mere, only the top of the keep still standing out of the water.
// Along the ridge road a line of people goes on with what they can carry. A boat is tied at a fence post.

const HORIZON = 46;

export default picture('ending_09', { frames: 3, durations: [800, 800, 800] }, (c, f) => {
  sky(c, HORIZON, ['α', 'α', 'β', 'γ', 'δ'], 4);
  // the last of the sun, low on the left
  c.ellipse(26, HORIZON, 9, 5, 'ε').ellipse(26, HORIZON, 5, 3, 's');
  for (const [x, y, len] of [[48, 20, 44], [100, 28, 36], [8, 30, 26]]) {
    c.rect(x, y, len, 1, 'β').rect(x + 5, y + 1, len - 10, 1, 'γ');
  }
  // far fen line
  c.rect(0, HORIZON - 1, W, 2, 'α');
  reeds(c, 0, W, HORIZON - 1, { tall: 3, cols: ['α', 'α'], tip: null, density: 0.35, seed: 19 });

  mere(c, HORIZON + 1, 90, f, { base: ['γ', 'β', 'α', 'α'], glint: 'β', far: 'δ', seed: 8, density: 0.25 });
  // the sun's line on the water
  for (let y = HORIZON + 1; y < 80; y += 2) {
    const len = 3 + ((y * 5) % 6);
    c.rect(26 - (len >> 1) + (((y >> 1) + f) % 3) - 1, y, len, 1, y < 56 ? 'ε' : 'δ');
  }

  // the keep's tower, the only thing left above the water
  const kx = 70;
  const ky = HORIZON + 8;
  c.rect(kx, ky - 16, 12, 16, 'α').rect(kx, ky - 16, 5, 16, 'β');
  for (let i = 0; i < 12; i += 3) c.rect(kx + i, ky - 18, 2, 2, i < 5 ? 'β' : 'α');
  c.rect(kx + 7, ky - 12, 2, 3, 'a');
  // its reflection, broken by the ripples
  for (let y = ky; y < ky + 14; y++) {
    for (let x = kx; x < kx + 12; x++) if (bayer(x + f, y, 0.55 - (y - ky) * 0.03)) c.set(x + ((y + f) & 1), y, 'α');
  }
  // two roof ridges just breaking the surface
  c.poly([[92, ky + 1], [97, ky - 2], [102, ky + 1]], 'α').poly([[106, ky + 3], [110, ky + 1], [114, ky + 3]], 'α');

  // the ridge road, rising out of the water to the right
  c.poly([[54, 90], [160, 56], [160, 90]], 'α');
  c.poly([[70, 90], [160, 61], [160, 66], [88, 90]], 'B');
  c.line(54, 90, 160, 56, 'β');
  for (let k = 0; k < 40; k++) {
    const x = 70 + Math.floor(hash(k, 1, 9) * 90);
    const y = 90 - Math.floor(hash(k, 2, 9) * 24);
    if (c.get(x, y) === 'α') c.set(x, y, 'g');
  }
  // fence posts along the edge, and the chandler's boat tied to one
  for (let x = 64; x < 160; x += 14) {
    const y = Math.round(90 - (x - 54) * (34 / 106));
    c.rect(x, y - 5, 1, 5, 'O');
  }
  c.poly([[42, 82], [60, 82], [57, 85], [45, 85]], 'O');
  c.rect(43, 82, 17, 1, 'P').set(44, 81, 'a').set(44, 80, 'a').set(45, 81, 'a');
  c.line(60, 82, 64, 78, 'q');

  // the line of people walking off along the road, each a little different
  const people = [
    [88, 0], [95, 2], [101, 1], [107, 3], [112, 0], [118, 2], [123, 1], [129, 3], [134, 0], [139, 1], [145, 2], [151, 0],
  ];
  people.forEach(([x, kind], i) => {
    const groundY = Math.round(90 - (x - 54) * (34 / 106)) - 2;
    const fig = WALKER[kind];
    c.stamp(x, groundY - fig.length, fig, { 1: i % 3 === 0 ? 'B' : 'a' });
  });
  // Agathe at the front with her stick
  const ax = 155;
  const ay = Math.round(90 - (ax - 54) * (34 / 106)) - 2;
  c.stamp(ax, ay - 6, WALKER[0], { 1: 'a' }).line(ax + 3, ay - 4, ax + 4, ay, 'O');
});
