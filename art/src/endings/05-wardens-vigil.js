import { picture, bayer, hash } from '../scene.js';
import { blockWall, carve, relight } from './common.js';
import { MOTH_FLAT, MOTH_UP } from './figures.js';

// The Warden's Vigil: the Wardens' row in the chapel of names, in spring. Under Aldous a name so
// fresh the stone dust is still in the letters, and the moths have settled on it. The window
// light falls across it; a broom leans where they stopped sweeping.

const COLUMNS = [
  ['URE', 'HALE', 'OSRIC', 'MAUD', 'BENNET', 'EDWY', 'TOMAS'],
  ['IVO', 'GRETE', 'SEWARD', 'ANSEL', 'WYN', 'ROWAN', 'HILDE'],
  ['CORM', 'ELSPET', 'DUNSTAN', 'MAREN', 'OSWIN', 'ALDOUS'],
];
const PANEL = { x: 34, y: 8, w: 112, h: 58 };
const NEW_NAME = { x: PANEL.x + 5 + 2 * 37, y: PANEL.y + 4 + 6 * 7 };

export default picture('ending_05', { frames: 2, durations: [2200, 500] }, (c, f) => {
  blockWall(c, 0, 0, 160, 76, { face: 'c', shade: 'b', mortar: 'a', seed: 12 });
  c.rect(0, 76, 160, 14, 'b').rect(0, 76, 160, 1, 'a');
  c.each((x, y) => (y > 77 && bayer(x, y, 0.2) ? 'a' : null));

  // the panel the names are cut into: smoother stone, a raised lip
  c.rect(PANEL.x, PANEL.y, PANEL.w, PANEL.h, 'd');
  c.rect(PANEL.x - 1, PANEL.y - 1, PANEL.w + 2, 1, 'e').rect(PANEL.x - 1, PANEL.y + PANEL.h, PANEL.w + 2, 1, 'a');
  c.rect(PANEL.x - 1, PANEL.y, 1, PANEL.h, 'e').rect(PANEL.x + PANEL.w, PANEL.y, 1, PANEL.h, 'b');
  // a ledge under it, where the dust fell
  c.rect(PANEL.x - 3, PANEL.y + PANEL.h + 1, PANEL.w + 6, 2, 'e').rect(PANEL.x - 3, PANEL.y + PANEL.h + 3, PANEL.w + 6, 1, 'b');

  COLUMNS.forEach((names, col) => {
    names.forEach((name, row) => carve(c, PANEL.x + 5 + col * 37, PANEL.y + 4 + row * 7, name, { cut: 'b', lip: 'e' }));
  });

  // the window, high on the left, and the light it throws across the wall onto the new name
  c.rect(6, 10, 12, 40, 'a').ellipse(12, 10, 6, 6, 'a');
  c.rect(8, 12, 8, 36, 'ι').ellipse(12, 12, 4, 4, 'ι').rect(11, 8, 2, 40, 'θ').rect(8, 28, 8, 1, 'θ');
  // the light pools low on the right, where the new name is; the rest of the wall sinks
  // a shaft from the window down across the wall, ending on the new name
  const shaft = (x, y) => {
    const [ax, ay, bx, by] = [16, 18, 120, 56];
    const len = Math.hypot(bx - ax, by - ay);
    const along = ((x - ax) * (bx - ax) + (y - ay) * (by - ay)) / len;
    const across = Math.abs((x - ax) * (by - ay) - (y - ay) * (bx - ax)) / len;
    return { along, across, len };
  };
  relight(c, (x, y) => {
    if (x < 20) return 0;
    const { along, across, len } = shaft(x, y);
    const wide = 5 + along * 0.08;
    const inShaft = along > 0 && along < len + 14 ? 1 - across / wide : -1;
    return Math.max(-1.3, Math.min(1, inShaft * 1.2 - 0.3));
  });
  c.each((x, y, ch) => {
    const { along, across, len } = shaft(x, y);
    const warm = along > len - 26 && along < len + 12 && across < 6;
    return 'def'.includes(ch) && warm && (across < 4 || bayer(x, y, 0.5)) ? { d: 'q', e: 'r', f: 's' }[ch] : null;
  });

  // the new name, cut pale, with its dust on the ledge
  carve(c, NEW_NAME.x, NEW_NAME.y, 'WARDEN', { cut: 'P', lip: 's' });
  for (let k = 0; k < 22; k++) {
    const x = NEW_NAME.x + Math.floor(hash(k, 1, 3) * 26);
    const y = PANEL.y + PANEL.h + 1 - (hash(k, 2, 3) < 0.3 ? 1 : 0);
    c.set(x, y, hash(k, 3, 3) < 0.5 ? 's' : 'r');
  }

  // moths round the new name, leaving the letters and Aldous above clear.
  // One lifts its wings now and then, and the light catches a wing or two.
  const moths = [[NEW_NAME.x - 10, 53], [NEW_NAME.x + 2, 60], [NEW_NAME.x + 11, 61], [NEW_NAME.x + 20, 59], [NEW_NAME.x + 29, 54]];
  moths.forEach(([x, y], i) => c.stamp(x, y, i === 2 && f === 1 ? MOTH_UP : MOTH_FLAT));
  for (const i of f ? [0, 3] : [1, 4]) c.set(moths[i][0] + 1, moths[i][1] + 1, 'ι');
  // and a few still on the older names
  c.stamp(44, 24, MOTH_FLAT).stamp(86, 31, MOTH_FLAT);

  // the broom, leaning under the window where the sweeping stopped; the window catches its handle
  c.line(30, 44, 21, 80, 'O').line(31, 44, 22, 80, 'P').line(30, 44, 26, 60, 'Q');
  c.poly([[17, 79], [26, 79], [28, 86], [14, 86]], 'q');
  c.line(15, 85, 27, 85, 'r').rect(18, 78, 8, 1, 'O');
  for (let x = 16; x < 27; x += 2) c.set(x, 86, 'B');
});
