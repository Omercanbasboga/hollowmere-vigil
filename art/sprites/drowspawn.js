import { grid } from '../frames.js';
import { fill } from '../src/outfit.js';
import { put } from '../src/creature.js';
import { paint, rowsOf } from '../src/npc.js';

// A Drowspawn: one of the pilgrims the Reeve sent down to the stone, come back up the
// causeway. Still a person, mostly. Hair plastered flat, eyes gone milky under heavy lids,
// a sodden travelling cloak with the pilgrim's token still on its cord. Water runs off it
// and does not stop running. It is humming.

const FRAMES = 6;

const face = rowsOf('drowspawn face', 22, [
  '.......TTTTTSS........',
  '.....TTUUUTTTTSSS.....',
  '...TTUUUUTTTTTTSSSR...',
  '..TTUUUUTTTTTTTTSSSR..',
  '..TUUUUTTTTTTTTTSSSR..',
  '.STUUUTTTTTTTTTSSSSRR.',
  '.STUUTTTTTTTTTTSSSSRR.',
  '.STUTSSSSTTTSSSSSSSRR.',
  '.STTSRRRRSTTSRRRRSSRR.',
  '.STTSTUTRSTSSTUTRSSRR.',
  '.STTTSSSSTTSSSSSSSSRR.',
  '..STTTTTTUTSSSSSSSSR..',
  '..STTTTTTUSSSSSSSSRR..',
  '...STTTTTTSSSSSSSRR...',
  '...STTTTSRRRSSSSSRR...',
  '...STTTSRaaaRSSSRR....',
  '....STTTSRRRSSSSRR....',
  '.....STTTSSSSSSRR.....',
  '.......STTSSSSRR......',
  '........SSSRRR........',
  '........TSSRRR........',
  '........TSSSRR........',
  '........TSSSRR........',
]);

// Humming: the lips part a little more on the long notes.
const hum = [
  ['SRRRS', 'RaaaR'],
  ['SRaRS', 'RaaaR'],
  ['RaaaR', 'RaKaR'],
];
const HUM = [0, 1, 2, 2, 1, 0];

// Long hair hanging straight and wet, one hank stuck across the right eye, weed caught in it.
const hair = grid(`
  ..........aaaaaa..........
  .......aaRRSSSRRRaa.......
  .....aRRSSTTSSRRRRRa......
  ....aRSSTTSSRRRRRRRRa.....
  ...aRSTTSRRRRRRRRRRRRa....
  ...aRSTSRRRa....aRRRRa....
  ..aRSTSRa.........aRRRa...
  ..aRSSRa..........aRRRRa..
  ..aRSRa...........aRRRRa..
  ..aRSRa............aRRRa..
  ..aRSRa............RaRRa..
  ..aRSRa............RaRRRa.
  ..aRSRa............RaRhRa.
  ..aRSRa............aRRhRa.
  ..aRSRa.............aRRRa.
  ..aRShRa............aRRRa.
  ..aRSRRa............aRiRa.
  ..aRShRa............aRRRa.
  ...aRSRa............aRRa..
  ...aRSRa............aRRa..
  ...aRSRa............aRhRa.
  ...aRShRa..........aRRRa..
  ...aRSRRa..........aRRRa..
  ....aRSRa..........aRRa...
  ....aRSRa...........aRa...
  ....aRhRa...........aRa...
  .....aRa.............a....
`);
const strand = grid(`
  aR.
  aR.
  .aR
  .aR
  .aR
  ..a
`);

// The ends of the hair lie wet over the cloak in front of the shoulders.
const hairFront = grid(`
  aRSRa................aRRa.
  aRSRa................aRRa.
  .aRSRa..............aRRRa.
  .aRSRa..............aRhRa.
  .aRSRa..............aRRa..
  ..aRSa.............aRRRa..
  ..aRhRa............aRRa...
  ..aRSa.............aRRa...
  ...aRa..............aRa...
  ...aRa..............aa....
  ....a.....................
`);

// The cloak slumps lower on the right, where it has taken its weight.
const span = (from, to) => ({ from, to });
const CLOAK = {
  29: span(9, 36), 30: span(6, 39), 31: span(4, 41), 32: span(3, 42), 33: span(2, 43),
  34: span(1, 44), 35: span(1, 45), 36: span(0, 46),
};
const cloak = fill(paint([]), (y) => CLOAK[y] ?? (y > 36 ? span(0, 47) : null), ['k', 'l', 'z'], { light: 0.22, shade: 0.6 });

// Neck opening, weed draped over the shoulder, and the lead token on its cord.
const front = grid(`
  ............kkkkkkkk...........
  ...........klllllllkk..........
  ..h........kl......kk.......h..
  .hih........kl....kk.......hih.
  ..hi.........kl..kk.........ih.
  ...h..........kllk...........h.
  ..............e..e.............
  ...............ee..............
  ..............edde.............
  ..............dccd.............
  ...............dd..............
`);

// Water running off it: short streaks sliding down, each on its own beat.
const DRIPS = [
  [14, 30, 44, 0], [17, 36, 47, 3], [33, 31, 45, 2], [36, 35, 47, 5],
  [23, 34, 46, 1], [9, 38, 47, 4], [41, 37, 47, 1], [27, 39, 47, 3],
];
function drip(rows, f) {
  let out = rows.slice();
  for (const [x, top, bottom, beat] of DRIPS) {
    const travel = bottom - top;
    const y = top + ((f + beat) * 2) % travel;
    out = put(put(out, x, y, 'U'), x, y - 1, 'T');
  }
  // A drop gathering and falling from the chin.
  const chin = [[24, 35], [24, 36], [24, 37], [24, 39], [24, 41], [24, 43]][f];
  return put(out, chin[0], chin[1], 'U');
}

function frame(f) {
  const [lips, open] = hum[HUM[f]];
  // Shadowed hair behind the neck fills the space between the hanks.
  let rows = paint([[15, 22, Array(9).fill('R'.repeat(19))], [11, 4, hair], [13, 9, face]]);
  rows = paint([[21, 23, [lips]], [21, 24, [open]]], rows);
  rows = paint([[0, 0, cloak], [8, 28, front], [12, 29, hairFront], [27, 17, strand]], rows);
  // Wet shine on the brow, the cheekbone, the nose and the hair. It slips by a pixel on
  // the long notes, as the face moves under the water on it.
  const shine = HUM[f] === 2 ? [[18, 12], [16, 20], [22, 21], [19, 8]] : [[18, 11], [17, 20], [22, 20], [19, 7]];
  for (const [x, y] of shine) rows = put(rows, x, y, 'ν');
  // The cheek hollows under the bone.
  for (const x of [16, 17]) rows = put(rows, x, 22, 'S');
  return float(drip(rows, f), f);
}

// Drops of water lift off it and drift upward beside the head, as if it were still under.
const FLOAT = [[8, 27, 0], [40, 25, 2], [6, 17, 4]];
function float(rows, f) {
  let out = rows;
  for (const [x, low, beat] of FLOAT) {
    const step = (f + beat) % FRAMES;
    const y = low - step * 2;
    const sway = step % 3 === 1 ? 1 : 0;
    out = put(put(out, x + sway, y, 'U'), x + sway, y + 1, step < 4 ? 'T' : 'S');
  }
  return out;
}

export default {
  name: 'drowspawn',
  size: [48, 48],
  palette: 'hollow',
  durations: [200, 160, 260, 260, 160, 200],
  frames: Array.from({ length: FRAMES }, (_, f) => frame(f)),
};
