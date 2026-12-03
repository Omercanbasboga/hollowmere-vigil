import { picture, bayer, hash } from '../scene.js';
import { W, sky, mere, reeds, keep } from './common.js';

// Dawn, Regardless: the sun coming up over the far reeds, the same as it always has.
// The keep sits dark on the left; the sun's path runs down the water and shivers.
const HORIZON = 56;
const SUN_X = 104;

export default picture('ending_01', { frames: 3, durations: [700, 700, 700] }, (c, f) => {
  sky(c, HORIZON, ['a', 'α', 'β', 'γ', 'δ'], 4);
  // the sun, half up, in three clean rings of halo; only the outermost is dithered into the sky
  c.each((x, y) => {
    if (y >= HORIZON) return null;
    const d = Math.hypot((x - SUN_X) / 1.15, y - (HORIZON - 5));
    if (d < 5.5) return 's';
    if (d < 7.5) return 'ε';
    if (d < 10) return 'δ';
    if (d < 13) return 'γ';
    return d < 16 && bayer(x, y, 0.5) ? 'γ' : null;
  });
  // long low clouds, lit from below
  for (const [x, y, len] of [[10, 26, 40], [64, 18, 30], [118, 30, 34], [80, 38, 16]]) {
    c.rect(x + 4, y - 1, len - 12, 1, 'α').rect(x, y, len, 1, 'α').rect(x + 2, y + 1, len - 4, 1, y > 25 ? 'γ' : 'β');
  }
  // far reeds along the horizon
  c.rect(0, HORIZON - 1, W, 2, 'α');
  reeds(c, 0, W, HORIZON - 1, { tall: 4, cols: ['α', 'α'], tip: null, density: 0.35, seed: 11 });
  // water: the sky again, darker, then the night still in it at our feet
  mere(c, HORIZON + 1, 90, f, { base: ['γ', 'β', 'α', 'α', 'b'], glint: 'β', far: 'δ', seed: 4, density: 0.2 });
  // the sun's path, broken dashes widening toward us
  for (let y = HORIZON + 1; y < 90; y++) {
    const half = 2 + Math.floor((y - HORIZON) / 4);
    const shift = ((y + f) % 3) - 1;
    for (let x = SUN_X - half; x <= SUN_X + half; x += 2) {
      const r = hash(x >> 1, y, f);
      if (r < 0.6 - (y - HORIZON) * 0.01) {
        const col = y < HORIZON + 8 ? 's' : y < HORIZON + 20 ? 'ε' : 'δ';
        c.set(x + shift, y, col).set(x + shift + 1, y, col);
      }
    }
  }
  // the keep and the causeway, in silhouette
  keep(c, 22, HORIZON + 3, { lit: 'B', dark: 'α', window: 'o' });
  c.rect(66, HORIZON + 1, 46, 2, 'α');
  for (let x = 68; x < 112; x += 8) c.rect(x, HORIZON + 3, 2, 2, 'α');
  // near reeds in the corners, almost black against the light
  reeds(c, 0, 30, 90, { tall: 30, cols: ['a', 'a'], tip: 'B', density: 0.45, seed: 2 });
  reeds(c, 134, W, 90, { tall: 24, cols: ['a', 'a'], tip: 'B', density: 0.45, seed: 8 });
});
