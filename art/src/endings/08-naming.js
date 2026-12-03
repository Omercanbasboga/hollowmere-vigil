import { picture, canvas, grid, bayer, hash } from '../scene.js';
import { blockWall, carve, relight } from './common.js';

// The Naming: noon in the stone room. The stone is made of names now; the crack has closed over its
// own words. The pool lies still and holds the stone upside down. You sit at the edge with your back
// to us, and you could not say which of the names is yours.

// The names gathered on the vigils, cut again and again until they cover the stone.
const NAMES = [
  'ALDITH', 'ANNIS', 'AVELINE', 'BRYN', 'CASS', 'COLL', 'DUNSTAN', 'EBBA', 'EDRIC', 'GIL', 'HESK', 'HESTA',
  'HOB', 'IDONY', 'JORY', 'LETTICE', 'MADDOC', 'MARIT', 'NELL', 'OSWY', 'SABINE', 'TOBIN', 'WAT', 'WENNA', 'URE', 'ALDOUS',
];
const STONE = [[48, 84], [50, 30], [58, 12], [72, 4], [88, 3], [102, 10], [110, 28], [112, 84]];

const YOU = grid(`
  ..kkk..
  .kllkk.
  .klllk.
  ..kkk..
  .kllkk.
  kllllkk
  kllllkk
  kkkkkkk
`);

export default picture('ending_08', {}, (c) => {
  blockWall(c, 0, 0, 160, 66, { face: 'b', shade: 'b', mortar: 'a', seed: 31 });
  c.rect(0, 66, 160, 24, 'b');

  // the stone, lit from straight above
  c.poly(STONE, 'd');
  c.poly([[96, 84], [100, 12], [102, 10], [110, 28], [112, 84]], 'c');
  c.poly([[50, 30], [58, 12], [72, 4], [88, 3], [86, 10], [60, 18], [54, 34]], 'e');
  // names cut over all of it, row on row, small, and only inside the stone
  const before = c.rows();
  const mask = canvas(160, 90, '.').poly(STONE, 'd');
  for (let y = 9, row = 0; y < 82; y += 7, row++) {
    let x = 44 + (row % 3) * 2;
    while (x < 114) {
      const word = NAMES[Math.floor(hash(x, y, 4) * NAMES.length)];
      const used = carve(c, x, y, word, { cut: 'c', lip: null });
      x += used + 3;
    }
  }
  c.each((x, y) => (mask.get(x, y) === '.' ? before[y][x] : null));
  // the seam where the crack was, closed now, written over like the rest
  for (let y = 6; y < 82; y++) c.set(80 + Math.round(Math.sin(y * 0.4) * 1.5), y, y % 3 ? 'c' : 'e');

  // noon light down through the shaft above
  relight(c, (x, y) => (mask.get(x, y) === '.' ? 0 : Math.max(-1, Math.min(1, 0.9 - y / 60))));
  // the noon is warm where it first lands, on the crown of the stone
  c.each((x, y, ch) => (y < 22 && mask.get(x, y) === 'd' && 'ef'.includes(ch) && bayer(x, y, 0.45 - y / 40) ? (ch === 'f' ? 's' : 'r') : null));

  // the pool, still as glass, with the stone in it upside down
  c.ellipse(80, 80, 66, 9, 'a');
  for (let y = 73; y < 90; y++) {
    for (let x = 14; x < 146; x++) {
      if (c.get(x, y) !== 'a') continue;
      const src = before[Math.max(0, 2 * 72 - y)]?.[x];
      if (mask.get(x, 2 * 72 - y) === 'd' && y % 2 === 0) c.set(x, y, src === 'e' ? 'c' : 'b');
    }
  }
  c.rect(26, 72, 108, 1, 'c').rect(46, 72, 68, 1, 'd');
  // you, sitting at the edge with your back to us, the noon light on your shoulders
  c.stamp(124, 63, YOU);
  c.rect(126, 63, 3, 1, 'z').rect(125, 67, 4, 1, 'z');
});
