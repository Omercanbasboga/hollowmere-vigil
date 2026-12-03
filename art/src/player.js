import { idle, IDLE_DURATIONS } from '../portrait.js';

// Shared pieces for the player portrait. Every race is drawn from the same face so the
// eyes, mouth and neck sit on the same pixels, which lets one outfit and one wound layer
// fit all of them.
//
// The face is drawn with stand-in characters and recoloured per race:
//   1-4  skin, dark to light       =  brow
//   @    lid line                  ^ * %  iris light, mid, dark

export const SIZE = 48;
export const blank = () => Array(SIZE).fill('.'.repeat(SIZE));

// Like stamp, but '.' in the patch leaves the pixel underneath alone.
export function overlay(rows, x, y, patch) {
  const out = rows.slice();
  patch.forEach((line, i) => {
    const row = out[y + i];
    if (row === undefined) throw new Error(`overlay: row ${y + i} is outside the ${rows.length} rows`);
    if (x < 0 || x + line.length > row.length) throw new Error(`overlay: patch row ${i} runs past the edge`);
    let next = '';
    for (let j = 0; j < row.length; j++) {
      const ch = j >= x && j < x + line.length ? line[j - x] : '.';
      next += ch === '.' ? row[j] : ch;
    }
    out[y + i] = next;
  });
  return out;
}

export const recolor = (rows, map) => rows.map((row) => [...row].map((ch) => map[ch] ?? ch).join(''));

// Joins row segments and checks each row comes out the right width.
function rowsOf(width, segments) {
  return segments.map((parts, i) => {
    const row = parts.join('');
    if (row.length !== width) throw new Error(`player face row ${i} is ${row.length} wide, expected ${width}`);
    return row;
  });
}

// Head and neck, 26 wide, top-left at (FACE_X, FACE_Y). Light comes from the upper left.
const FACE_X = 11;
const FACE_Y = 7;
const face = rowsOf(26, [
  ['.........', '33333322', '.........'],
  ['.......', '334444333222', '.......'],
  ['.....', '3344444333322221', '.....'],
  ['....', '334444433333222211', '....'],
  ['...', '33444443333333222111', '...'],
  ['..', '2344444333333332222111', '..'],
  ['..', '2344433333333332222111', '..'],
  ['..', '2344333333333322222111', '..'],
  ['..', '2343333333333322222111', '..'],
  ['23', '2333', '=====', '3443', '=====', '2211', '21'],
  ['34', '2343', '32222', '4332', '22222', '2111', '21'],
  ['34', '2', '343', '3', '@@@@', '4322', '@@@@', '22111', '21'],
  ['32', '2', '3433', '@^*@', '4322', '@^*@', '21111', '21'],
  ['32', '2', '3444', '3%%2', '4322', '2%%2', '21111', '21'],
  ['.2', '2', '3444', '4332', '4321', '2222', '21111', '1.'],
  ['...', '3443332', '34211', '22222111', '...'],
  ['....', '344333', '3321', '22222111', '....'],
  ['.....', '34433', '211112', '22111', '.....'],
  ['......', '3443', '334222', '2211', '......'],
  ['.......', '234433322111', '.......'],
  ['........', '2234432211', '........'],
  ['.........', '11222211', '.........'],
  ['.........', '11111111', '.........'],
  ['.........', '32211111', '.........'],
  ['.........', '33221111', '.........'],
  ['.........', '33322111', '.........'],
  ['.........', '33322111', '.........'],
  ['.........', '33322111', '.........'],
]);

// Eyes shut: the lid comes down to the lash line. left and right are the eye columns in the face rows.
// With half set, the lid stops across the middle of the eye, showing the bottom of the iris.
export function closeEyes(rows, left = 7, right = 15, { half = false } = {}) {
  const put = (row, x, part) => row.slice(0, x) + part + row.slice(x + part.length);
  const out = rows.slice();
  out[11] = put(put(out[11], left, '3333'), right, '3332');
  if (half) {
    out[12] = put(put(out[12], left, '@@@@'), right, '@@@@');
  } else {
    out[12] = put(put(out[12], left, '3333'), right, '3322');
    out[13] = put(put(out[13], left, '2@@@'), right, '@@@2');
  }
  return out;
}
const faceShut = closeEyes(face);
const faceHalf = closeEyes(face, 7, 15, { half: true });

// A plain shirt under whatever the outfit is. Outfits cover all of this.
// The neck carries on from the last face row and narrows into a v at the collar.
function body(rows, neckRow) {
  const out = rows.slice();
  const spans = [[16, 31], [14, 33], [12, 35], [10, 37], [8, 39], [6, 41], [4, 43], [2, 45]];
  for (let y = 35; y < SIZE; y++) {
    const [from, to] = spans[y - 35] ?? [0, 47];
    let row = '';
    for (let x = 0; x < SIZE; x++) row += x < from || x > to ? '.' : x < 24 ? 'c' : 'b';
    out[y] = row;
  }
  const from = neckRow.search(/[^.]/);
  const to = neckRow.trimEnd().replace(/\.+$/, '').length;
  for (let i = 0; from + i < to - i && i < 6; i++) {
    out[35 + i] = out[35 + i].slice(0, from + i) + neckRow.slice(from + i, to - i) + out[35 + i].slice(to - i);
  }
  return out;
}

// Builds the three face states (open, shut, half shut) on an empty canvas with the shirt underneath.
export function heads({ faceRows = face, shutRows = faceShut, halfRows = faceHalf, x = FACE_X } = {}) {
  const neckRow = overlay(blank(), x, 0, [faceRows[faceRows.length - 1]])[0];
  return [faceRows, shutRows, halfRows].map((f) => overlay(body(blank(), neckRow), x, FACE_Y, f));
}

// Light from the upper left catches the outer edge of a figure: a pixel with open air to its
// left or above it takes the lighter colour colours[ch]. open is the silhouette that counts
// as solid, when something else will be drawn underneath.
export function rimLight(rows, colours, open = rows) {
  const air = (x, y) => (open[y]?.[x] ?? '.') === '.' && (rows[y]?.[x] ?? '.') === '.';
  return rows.map((row, y) => [...row].map((ch, x) => {
    const rim = colours[ch];
    return rim && (air(x - 1, y) || air(x, y - 1)) ? rim : ch;
  }).join(''));
}

// Where the eye takes the light: the top-left pixel of each iris.
const CATCHLIGHTS = [[19, 19, ['s']], [27, 19, ['s']]];

// Long hair hanging down the back and around the neck, drawn behind the head.
// , ; : are dark, mid and light hair; each race maps them to its own colours.
export const LONG_HAIR = { x: 12, y: 14, rows: [
  ',;;,................,;;,',
  ',;;,................,;;,',
  ',;;;,..............,;;;,',
  ',;;;,..............,;;,.',
  '.,;;,..............,;;,.',
  '.,;;;,............,;;;,.',
  '.,;;;,............,;;,..',
  '.,,;;,............,;;,..',
  '..,;;;,..........,;;;,..',
  '..,;;;,..........,;;,...',
  '..,,;;;,........,;;;,...',
  '...,;;;,........,;;,,...',
  '..,;;;;,........,;;;;,..',
  '..,;;:;,........,;;;;,..',
  '..,;;;;,........,;;;,...',
  '..,;;;;,........,;;;;,..',
  '..,,;;;,........,;;;,,..',
  '...,;;;,........,;;;,...',
  '...,;;,,........,,;;,...',
  '...,,;,..........,;,,...',
  '....,,............,,....',
] };

// Turns a race description into the idle sprite.
//   map:     stand-in character -> palette character
//   behind:  [x, y, rows] patches drawn before the head (long hair at the back)
//   over:    patches drawn after the head (hair, fins, marks)
//   eyes:    patches drawn on the open-eyed frames only
//   rim:     palette character -> the lighter colour it takes on an edge facing the light
//   catchlight: false for eyes that should stay dull
//   head:    optional (open, shut, half shut) rows from heads() for races with their own build
export function raceBase({ name, map, behind = [], over = [], eyes = [], rim = {}, catchlight = true, head = heads() }) {
  const [open, shut, half] = head.map((h, i) => {
    let rows = blank();
    for (const [x, y, patch] of behind) rows = overlay(rows, x, y, patch);
    rows = overlay(rows, 0, 0, h);
    for (const [x, y, patch] of [...over, ...(i === 0 ? eyes : [])]) rows = overlay(rows, x, y, patch);
    rows = rimLight(recolor(rows, map), rim);
    if (i === 0 && catchlight) for (const [x, y, patch] of CATCHLIGHTS) rows = overlay(rows, x, y, patch);
    return rows;
  });
  return {
    name,
    size: [SIZE, SIZE],
    palette: 'hollow',
    durations: IDLE_DURATIONS,
    frames: idle(open, shut, half),
  };
}
