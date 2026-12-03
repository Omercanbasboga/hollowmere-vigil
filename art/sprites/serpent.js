import { grid } from '../frames.js';
import { canvas, curve, put, tube } from '../src/creature.js';
import { paint } from '../src/npc.js';

// The Fen Serpent: the fisher families drowned in the old tunnel, grown together into one
// long pale coil. Small yellow lights run along it like lanterns on boats coming home, and
// here and there the shape of a face shows through the skin. Its mouth hangs open on all
// the voices at once.

const SIZE = 48;
const FRAMES = 6;
// The head rises and settles; the coil stays where it lies.
const BOB = [0, 0, 1, 1, 1, 0];
const RAMP = ['K', 'L', 'q', 'r', 's'];

// Round and round on itself: a loose helix climbing from the tail, which comes in from the
// left, to the neck, which rises out of the back of the top loop.
function coil(dy) {
  const points = [[-6, 45]];
  for (let k = 0; k <= 18; k++) {
    const a = Math.PI * 0.85 - (k / 18) * Math.PI * 3.4;
    const turn = k / 18;
    points.push([24 + (19 - 6 * turn) * Math.cos(a), 41 - 11 * turn + (6 - 1.5 * turn) * Math.sin(a)]);
  }
  points.push([31, 24 + dy * 0.3], [32, 17 + dy * 0.7], [29, 10 + dy]);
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
  const dy = BOB[f];
  const path = coil(dy);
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
  return paint([[13, 3 + dy, head]], rows);
}

export default {
  name: 'serpent',
  size: [SIZE, SIZE],
  palette: 'hollow',
  durations: [220, 180, 200, 220, 180, 200],
  frames: Array.from({ length: FRAMES }, (_, f) => frame(f)),
};
