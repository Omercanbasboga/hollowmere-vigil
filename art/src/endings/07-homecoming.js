import { picture, grid, bayer, hash } from '../scene.js';
import { sky, mere, relight } from './common.js';

// Homecoming: the street at the foot of the causeway, late morning. Every door has someone sitting
// on its step: the ones who came home, wet and grey from the mere, and beside some of them the
// family who opened the door and sat down too. Nobody touches anybody.

// Sitting on a step, facing us. H hair or hood, S skin, T skin shadow, C coat, D legs.
const SITTER = grid(`
  ..HHHH..
  .HSSSTH.
  .HSSSTH.
  ..SSTT..
  .CCCCCC.
  CCCCCCCC
  CCCCCCCC
  CCCCCCCC
  .DDDDDD.
  .DDDDDDD
  ..D..D..
  .DD..DD.
`);
const SMALL_SITTER = grid(`
  .HHH.
  HSST.
  .STT.
  CCCCC
  CCCCC
  .DDD.
  .D.D.
`);

const RISEN = { H: 'ζ', S: 'θ', T: 'η', C: 'η', D: 'ζ' };
const LIVING = [
  { H: 'P', S: '3', T: '2', C: 'l', D: 'k' },
  { H: 'f', S: '3', T: '2', C: 'P', D: 'O' },
  { H: 'O', S: '2', T: '1', C: 'm', D: 'B' },
];

const HOUSES = [
  { x: 0, w: 38, roof: 12, door: 14, living: 0, open: true },
  { x: 40, w: 36, roof: 16, door: 54, living: null },
  { x: 78, w: 40, roof: 10, door: 96, living: 1, open: true },
  { x: 120, w: 40, roof: 14, door: 132, living: 2 },
];
const GROUND = 72;

export default picture('ending_07', { frames: 2, durations: [1600, 1600] }, (c, f) => {
  // the sun low and warm over the mere, the same light the keep had at the end
  sky(c, 22, ['β', 'γ', 'δ'], 3);
  // the mere at the end of the street, between the houses, holding the sky
  mere(c, 18, 30, f, { base: ['γ', 'η'], glint: 'δ', far: 'ε', seed: 3, density: 0.3 });

  for (const h of HOUSES) {
    const top = h.roof + 6;
    // reed thatch, then a plastered front
    c.poly([[h.x - 2, top + 2], [h.x + h.w / 2, h.roof - 4], [h.x + h.w + 2, top + 2]], '[');
    c.poly([[h.x - 2, top + 2], [h.x + h.w / 2, h.roof - 4], [h.x + h.w / 2, top + 2]], ']');
    for (let x = h.x; x < h.x + h.w; x += 3) c.line(x, top + 2, h.x + h.w / 2, h.roof - 3, '[');
    c.rect(h.x - 2, top + 2, h.w + 4, 1, 'O');
    // plaster warmed by the low sun, a line of shade under the eaves
    c.rect(h.x, top + 3, h.w, GROUND - top - 3, 'q').rect(h.x, top + 3, h.w, 1, 'B');
    c.rect(h.x, top + 3, 2, GROUND - top - 3, 'B').rect(h.x + h.w - 2, top + 3, 2, GROUND - top - 3, 'B');
    // timbers
    c.rect(h.x + 2, top + 9, h.w - 4, 1, 'P');
    // a window
    const wx = h.door > h.x + h.w / 2 ? h.x + 5 : h.x + h.w - 12;
    c.rect(wx, top + 12, 7, 6, 'P').rect(wx + 1, top + 13, 5, 4, h.open ? 'n' : 'b').rect(wx + 3, top + 13, 1, 4, 'P');
    // the door
    const dy = GROUND - 22;
    c.rect(h.door - 1, dy - 1, 14, 22, 'P');
    if (h.open) {
      c.rect(h.door, dy, 12, 21, 'o').rect(h.door, dy, 12, 3, 'n').rect(h.door + 9, dy, 3, 21, 'n');
      c.rect(h.door - 3, dy, 3, 21, 'Q');
    } else {
      c.rect(h.door, dy, 12, 21, 'O').rect(h.door + 5, dy, 1, 21, 'P').set(h.door + 9, dy + 11, 'q');
    }
    // the step
    c.rect(h.door - 6, GROUND - 2, 24, 3, 'c').rect(h.door - 6, GROUND - 2, 24, 1, 'e');
  }

  // the street
  c.rect(0, GROUND + 1, 160, 17, 'c');
  for (let y = GROUND + 2; y < 90; y += 4) {
    for (let x = ((y >> 2) % 2) * 5; x < 160; x += 10) c.rect(x, y, 9, 3, hash(x, y, 1) < 0.5 ? 'd' : 'c');
  }
  c.rect(0, GROUND + 1, 160, 1, 'b');
  // a wet trail up the street from the mere, already drying
  c.each((x, y, ch) => (y > GROUND + 1 && Math.abs(x - 80 - (y - GROUND) * 0.4) < 4 && bayer(x, y, 0.4) ? 'η' : null));

  // the open doors throw their light out over the step and into the street
  for (const h of HOUSES.filter((d) => d.open)) {
    const cx = h.door + 6;
    c.each((x, y, ch) => {
      // a wedge of light, widening as it comes out toward us, broken up at its far edge
      const dy = y - GROUND;
      if (dy < -2 || dy > 7 || Math.abs(x - cx) > 7 + dy) return null;
      if ((dy > 4 || Math.abs(x - cx) > 5 + dy) && !bayer(x, y, 0.5)) return null;
      return { b: 'P', c: 'Q', d: 'q', e: 'r' }[ch] ?? null;
    });
  }
  // the near street falls into shade so the eye stays on the steps
  relight(c, (x, y) => (y > GROUND + 6 ? -Math.min(1, (y - GROUND - 6) / 8) : 0));

  // on every step, one who came home; beside some, the living
  for (const h of HOUSES) {
    const sy = GROUND - 12;
    c.stamp(h.door + 2, sy, SITTER, RISEN);
    // drips round the risen, alternating
    c.set(h.door + 3 + (f ? 5 : 0), GROUND + 2, 'η');
    if (h.living !== null) c.stamp(h.door + 11, sy, SITTER, LIVING[h.living]);
  }
  // in the empty house's doorway nobody has come yet, but the door's open a crack
  c.rect(58, GROUND - 22, 1, 21, 'n');
  // a child on the end step, watching
  c.stamp(4, GROUND - 7, SMALL_SITTER, { H: 'P', S: '3', T: '2', C: 'z', D: 'k' });
});
