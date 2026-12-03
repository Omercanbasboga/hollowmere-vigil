import { grid } from '../frames.js';
import { canvas, curve, put, tube } from '../src/creature.js';
import { paint } from '../src/npc.js';

// A Bonewretch: one of the founders' garrison, walled into the vault for refusing an order.
// Clean old bone put back together in the shape of a soldier, standing at attention in a
// rusted kettle hat, with the rags of the garrison's red still hanging off the ribs. Now and
// then the jaw moves: it is numbering off.

const FRAMES = 6;
// Jaw open on the third and fifth frames; the eye-lights flare as it speaks.
const JAW = [0, 0, 1, 0, 1, 0];
const BONE = ['B', 'q', 'r', 's'];

const helmet = grid(`
  ............ddddddd...........
  .........ddeeeeeeedddc........
  .......deeffeeeeeedddccb......
  ......deffeeeeeedddPcccbb.....
  .....deffeeeeeddddnPcccbbb....
  .....deeeeeddddddddnPccbbb....
  .....deeeeedPddddddcnccbbb....
  .....ccdddnPPdddddccnPcbbbb...
  ..ccdeeeeeeQnddddddddcPccbb.
  .cddddnPddddddddddddccPcbbbbb
  ..bbbbbbnbbbbbbbbbbbbbbnbbbb.
`);

// The skull below the brim; the top rows sit in the hat's shadow. A point of cold light
// stays lit deep in each socket.
const skull = grid(`
  .qqqqqqqqqqqqqqqBBB.
  qrrrrrrrrrrrrqqqqqqB
  rrrrraaaarrraaaaqqqB
  rrrraaaaaarraaaaaaqB
  rrraaauaaarrraauaaqB
  srrraaaarrrrrqaaaqqB
  .srrrrrraBarrrrqqqB.
  .srrqrrraaarrrqqqqB.
  ..srrqrrrrrrrqqqqB..
  ..sqrrrrrrrrrrrqqB..
  ...rsrsrsrsrsqrqB...
`);
const jaw = grid(`
  ...rsrsrsrsrsqrqB...
  ...srrrrrrrrrrqqqB..
  ....srrrrrrrrqqqB...
  .....ssrrrrrqqBB....
  .......qqqqqqB......
`);
// A leather chin strap rotted through on one side.
const strap = grid(`
  O..................
  O..................
  O..................
  .O.................
  .O.................
  ..O................
  ..O................
`);

function body() {
  let rows = canvas(48, 48);
  // Shoulders first, then collarbones over them.
  for (const [cx, dir] of [[9, -1], [38, 1]]) {
    rows = tube(rows, curve([[cx - dir, 36], [cx + dir * 2, 41], [cx + dir * 2, 47]], 12), { ramp: BONE, radius: (t) => 3.2 - t }).rows;
  }
  rows = tube(rows, curve([[22, 32], [16, 33], [10, 35]], 12), { ramp: BONE, radius: () => 1.1 }).rows;
  rows = tube(rows, curve([[25, 32], [31, 33], [37, 35]], 12), { ramp: BONE, radius: () => 1.1 }).rows;
  // Ribs curving out and down from the breastbone, lit on the left.
  for (let k = 0; k < 4; k++) {
    const y = 35 + k * 3;
    const reach = 9 + Math.min(k, 2);
    for (const dir of [-1, 1]) {
      const rib = curve([[23.5 + dir * 1.5, y], [23.5 + dir * reach * 0.6, y - 0.5], [23.5 + dir * reach, y + 1.5], [23.5 + dir * (reach + 0.5), y + 4]], 10);
      rib.forEach(([x, ry], i) => put(rows, Math.round(x - 0.5), Math.round(ry - 0.5), dir < 0 ? (i < 18 ? 's' : 'r') : (i < 14 ? 'r' : 'q')));
      rib.forEach(([x, ry]) => {
        const px = Math.round(x - 0.5);
        const py = Math.round(ry - 0.5) + 1;
        if (rows[py]?.[px] === '.') put(rows, px, py, 'B');
      });
    }
  }
  return rows;
}

// The spine and breastbone, stacked like coins.
const spine = grid(`
  .qrrq.
  .Bqq..
  .qsrq.
  .Bqq..
  .qsrq.
  ..qB..
  .qrrq.
  .rssq.
  .qrrq.
  .rssq.
  .qrrq.
  .rssq.
  .qrrq.
  .rssq.
`);

// Rags of the garrison's madder red over the lower ribs, and a rusted belt buckle.
const rags = grid(`
  ........V..............................W.......
  .......WV.V.......................V...WV.......
  ......WWVVVV.V..........V......V.VV..WWVV......
  .....WWWVVVVVVV.V..V...VVV....VVVVVVWWVVVm.....
  ....WWWVVVVVVVVVVVVVV.VVVVV..VVVVVVVVVVVmm.....
  ...WWVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVmmm....
  ..WWWVVVVVVVVVVVVVPPPPPPPPPVVVVVVVVVVVVmmmm....
  .WWVVVVVVVVVVVVVPPOnppnOPPPPPPPPVVVVVVmmmmm....
`);

const bodyRows = paint([[21, 27, spine]], body());

function frame(f) {
  let rows = paint([[0, 40, rags]], bodyRows);
  rows = paint([[14, 12, skull], [14, 22 + JAW[f], jaw]], rows);
  if (JAW[f]) rows = paint([[17, 22, ['BBBBBBBBBBBBB']], [20, 16, ['v........v']]], rows);
  return paint([[9, 2, helmet], [13, 12, strap]], rows);
}

export default {
  name: 'bonewretch',
  size: [48, 48],
  palette: 'hollow',
  durations: [700, 300, 180, 240, 180, 900],
  frames: Array.from({ length: FRAMES }, (_, f) => frame(f)),
};
