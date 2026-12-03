import { picture, hash } from '../scene.js';
import { blockWall, carve, relight } from './common.js';
import { MOTH_BIG } from './figures.js';

// The Warden, Tithed: close on the chapel wall in winter. Aldous's name, and under it a new one,
// and on the new one a single moth with its wings folded. Cold light from a slit on the right.

export default picture('ending_10', { frames: 2, durations: [2600, 260] }, (c, f) => {
  blockWall(c, 0, 0, 160, 90, { face: 'c', shade: 'b', mortar: 'a', seed: 21 });
  // the panel, filling most of the frame
  c.rect(14, 6, 132, 78, 'd');
  c.rect(13, 5, 134, 1, 'e').rect(13, 6, 1, 78, 'e').rect(146, 6, 1, 78, 'b').rect(13, 84, 134, 1, 'a');
  // grain in the stone
  for (let k = 0; k < 70; k++) {
    const x = 16 + Math.floor(hash(k, 1, 6) * 128);
    const y = 8 + Math.floor(hash(k, 2, 6) * 74);
    c.set(x, y, hash(k, 3, 6) < 0.6 ? 'c' : 'e');
  }

  // the last of the old names, worn, then Aldous, then yours
  carve(c, 20, 10, 'OSWIN', { cut: 'c', lip: 'e', size: 2 });
  carve(c, 20, 30, 'ALDOUS', { cut: 'b', lip: 'e', size: 2 });
  carve(c, 66, 54, 'WARDEN', { cut: 'q', lip: 's', size: 2 });
  // stone dust still in the letters and gathered under them
  for (let k = 0; k < 30; k++) {
    const x = 66 + Math.floor(hash(k, 4, 2) * 48);
    c.set(x, 65 + (hash(k, 5, 2) < 0.4 ? 1 : 0), hash(k, 6, 2) < 0.5 ? 'r' : 'q');
  }

  // a slit window off to the right; its cold light rakes across the new name and the rest sinks
  c.rect(152, 0, 8, 90, 'a').rect(154, 18, 3, 54, 'θ').rect(155, 18, 1, 54, 'ι');
  relight(c, (x, y) => {
    if (x > 150) return 0;
    // a raking band from the slit, low across the wall, strongest by the window and fading left
    const band = 1 - Math.abs(y - 56 + (150 - x) * 0.08) / 16;
    return Math.max(-1.5, Math.min(1, band * (0.55 + x / 220) - 0.25));
  });
  // the moth, settled across the new name; its antennae twitch once
  const behind = [c.get(86, 46), c.get(92, 46)];
  c.stamp(79, 46, MOTH_BIG);
  if (f === 1) c.set(86, 46, behind[0]).set(85, 46, 'q').set(92, 46, behind[1]).set(93, 46, 'q');
  // its shadow, falling left, away from the window
  c.each((x, y) => (y > 49 && y < 68 && x > 78 && x < 101 && 'de'.includes(c.get(x, y)) && c.get(x + 2, y - 1) && 'qrs1A6'.includes(c.get(x + 2, y - 1)) ? 'c' : null));
});
