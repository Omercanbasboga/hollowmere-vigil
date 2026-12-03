import { grid } from '../frames.js';
import { canvas, curve, put, tube } from '../src/creature.js';
import { paint } from '../src/npc.js';

// The Fen Serpent: the fisher families drowned in the old tunnel, grown together into one
// long pale coil. Small yellow lights run along it like lanterns on boats coming home, and
// here and there the shape of a face shows through the skin. Its mouth hangs open on all
// the voices at once.

const SIZE = 48;
const FRAMES = 6;
// The head sways round in a small loop, left and down, then right and back up; the coil
// stays where it lies.
const SWAY = [0, -1, -1, 0, 1, 1];
const BOB = [0, 0, 1, 1, 1, 0];
// The tongue flicks out over two frames and is gone again: [x, y, rows] from the head's corner.
const TONGUE = [null, null, [-1, 8, ['yy']], [-3, 7, ['y...', '.yyy', 'y...']], null, null];
const RAMP = ['K', 'L', 'q', 'r', 's'];

// Round and round on itself: a loose helix climbing from the tail, which comes in from the
// left, to the neck, which rises out of the back of the top loop.
function coil(dx, dy) {
  const points = [[-6, 45]];
  for (let k = 0; k <= 18; k++) {
    const a = Math.PI * 0.85 - (k / 18) * Math.PI * 3.4;
    const turn = k / 18;
    points.push([24 + (19 - 6 * turn) * Math.cos(a), 41 - 11 * turn + (6 - 1.5 * turn) * Math.sin(a)]);
  }
  points.push([31 + dx * 0.3, 24 + dy * 0.3], [32 + dx * 0.6, 17 + dy * 0.7], [29 + dx, 10 + dy]);
  return curve(points, 16);
}
const radius = (t) => 5.2 - 1.2 * t;

// The head in profile, turned to the left, the jaw hanging open.
const head = grid(`
  ..........rrrrrrr...
  .......rrrsssssssrq.
  .....rrssssssssrrrqq
  ...rrsssspossrrrrqqL
  ..rssssssssssrrrqqqL
  .rssrrrsssrrrrrqqqqL
  rrrqqqqrrrrrrrqqqqLL
  rqLLLLLLLqqrrqqqqLL.
  .KaaaaaaaaLLqqqqLL..
  ..LaaaaaaaaaLqqLL...
  ...qqLLLLLLLLLLL....
`);

// Faces pressed up under the skin of the coil, no more than hollows.
const ghost = grid(`
  L.L
  ...
  .L.
`);
const FACES = [[12, 42], [30, 43], [36, 33], [15, 33]];

function frame(f) {
  const dx = SWAY[f];
  const dy = BOB[f];
  const path = coil(dx, dy);
  let { rows, along } = tube(canvas(SIZE, SIZE), path, { ramp: RAMP, radius });

  for (const [x, y] of FACES) {
    ghost.forEach((line, j) => [...line].forEach((ch, i) => {
      if (ch !== '.' && 'qrs'.includes(rows[y + j][x + i])) rows = put(rows.slice(), x + i, y + j, ch);
    }));
  }

  // Lanterns along the flank, each flickering on its own beat.
  const step = Math.round(path.length / 16);
  for (let k = 1; k * step < path.length - step * 1.5; k++) {
    const i = k * step;
    const [cx, cy] = path[i];
    const [nx, ny] = path[Math.min(path.length - 1, i + 1)];
    const len = Math.hypot(nx - cx, ny - cy) || 1;
    // Sit a little toward the lit side of the body.
    const side = (ny - cy) / len > 0 ? 1 : -1;
    const x = Math.round(cx + side * ((ny - cy) / len) * 1.5 - 0.5);
    const y = Math.round(cy - side * ((nx - cx) / len) * 1.5 - 0.5);
    if (along[y]?.[x] === undefined || along[y][x] < i - step) continue;
    const beat = (k * 2 + f) % FRAMES;
    rows = rows.slice();
    if (beat === 0) {
      put(rows, x, y, 'p');
      put(rows, x - 1, y, 'o');
      put(rows, x + 1, y, 'o');
    } else if (beat < 3) {
      put(rows, x, y, 'p');
      put(rows, x + 1, y, 'o');
    } else {
      put(rows, x, y, 'o');
    }
  }
  // A glint of wet light slides along the coil, two of them half a body apart.
  const coilEnd = path.length - 3 * 16;
  for (const start of [0, 0.5]) {
    const i = Math.floor(((start + f / FRAMES) % 1) * coilEnd);
    const [cx, cy] = path[i];
    const r = radius(i / (path.length - 1)) * 0.35;
    const x = Math.round(cx - 0.6 * r - 0.5);
    const y = Math.round(cy - 0.8 * r - 0.5);
    if (Math.abs((along[y]?.[x] ?? -99) - i) > step) continue;
    rows = rows.slice();
    for (const ox of [-1, 0, 1]) if ('Lqrs'.includes(rows[y][x + ox])) put(rows, x + ox, y, ox ? 's' : 'ν');
  }

  // The eye smoulders, dimming every third frame.
  const eye = f % 3 === 2 ? ['.........oo'] : ['...........'];
  rows = paint([[13 + dx, 3 + dy, head], [13 + dx, 6 + dy, eye]], rows);
  const tongue = TONGUE[f];
  return tongue ? paint([[13 + dx + tongue[0], 3 + dy + tongue[1], tongue[2]]], rows) : rows;
}

export default {
  name: 'serpent',
  size: [SIZE, SIZE],
  palette: 'hollow',
  durations: [260, 200, 140, 120, 200, 240],
  frames: Array.from({ length: FRAMES }, (_, f) => frame(f)),
};
