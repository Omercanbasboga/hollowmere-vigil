import {
  Pic, W, H, RAMP, hash, noise, pick, flat, glow, masonry, rock, planks, water, flame, mist,
  room, perspectiveMasonry, flagstones, vignette, warmed, wardLight, hollowLight, shift, edgesAt,
  arch, moth, sky, stars, shaft, dust, torch, smoke,
} from '../scene-kit.js';

// The stone room under the keep. The ward-stone stands in the middle with the Nail through it,
// a crack glowing ward-teal from the Nail to the floor, and the mere seeping up into a pool.
function wardstone(frame) {
  const p = new Pic('a');
  const r = room({ x0: 34, y0: 10, x1: 126, y1: 58 });
  rock(p, { x: 0, y: 0, w: W, h: H }, { base: 0.9, seed: 21, scale: 7 });
  masonry(p, { x: r.back.x0, y: r.back.y0, w: r.back.x1 - r.back.x0 + 1, h: r.back.y1 - r.back.y0 }, { base: 2, course: 4, block: 8, seed: 22 });
  perspectiveMasonry(p, r, { base: 1.5, courses: 10, seed: 23, lit: (x, y, w) => w.u * 0.5 });
  p.poly(r.ceiling, (x, y) => pick(RAMP.stone, 0.3 + noise(x, y, 5, 24) * 0.8, x, y));
  flagstones(p, r, { base: 1.3, seed: 25 });

  // the stair coming down on the left
  for (let s = 0; s < 7; s++) {
    const x = 2 + s * 4;
    const y = 50 + s * 5;
    p.rect(x, y, 14 - s, 2, 'd');
    p.rect(x, y + 2, 14 - s, 3, 'b');
    p.hline(x, x + 13 - s, y, 'e');
  }

  // the pool at the stone's foot
  const pool = (x, y) => ((x - 80) / 42) ** 2 + ((y - 72) / 11) ** 2 <= 1;
  const pulse = [0, 0.15, 0.3, 0.15][frame];
  water(p, { x: 36, y: 61, w: 90, h: 22 }, {
    frame, base: 0.3, seed: 26, inside: pool, density: 0.1,
    reflect: [{ x: 79, top: 63, bottom: 82, colours: 'vuut', width: 1 }],
  });
  // a wet dark rim round the pool
  p.each((x, y, old) => {
    const d = ((x - 80) / 44) ** 2 + ((y - 72) / 12.5) ** 2;
    return d > 1 && d < 1.25 ? shift(old, -1) : null;
  }, { x: 30, y: 56, w: 100, h: 32 });

  // the stone: black, a man's height, wet. A thin ward-lit rim keeps it off the wall behind.
  const stone = [[69, 14], [86, 12], [92, 18], [94, 40], [93, 66], [67, 67], [66, 40], [67, 20]];
  p.poly(stone, (x, y) => {
    const wet = hash(x, y, 28) < 0.04 ? 1 : 0;
    return flat(RAMP.stone, noise(x, y, 5, 27) * 0.9 + wet + (y < 17 ? 0.6 : 0));
  });
  for (let y = 15; y < 67; y++) {
    const [left, right] = edgesAt(stone, y);
    if (hash(y, 4, 31) < 0.8) p.set(left, y, y > 30 ? 't' : 'c');
    if (hash(y, 5, 31) < 0.6) p.set(right, y, 'c');
  }

  // the crack's path, from the Nail to the floor, worked out first so the stone can catch its light
  const crack = new Map();
  let cx = 80;
  for (let y = 39; y <= 66; y++) {
    if (hash(y, 1, 29) < 0.35) cx += hash(y, 2, 29) < 0.5 ? -1 : 1;
    crack.set(y, cx);
  }
  const inStone = (x, y) => {
    if (y < 15 || y > 66) return false;
    const [l, r] = edgesAt(stone, y);
    return x > l && x < r;
  };
  // the wet stone either side of the crack takes its light
  p.light((x, y) => {
    if (!inStone(x, y)) return 0;
    const c = crack.get(Math.max(39, Math.min(66, y)));
    const d = Math.abs(x - c) + (y < 39 ? (39 - y) * 0.6 : 0);
    return d < 10 ? (1 - d / 10) * (3.2 + pulse * 2) : 0;
  }, wardLight, { x: 66, y: 15, w: 29, h: 53 });

  // ward-light falls on the floor and the pool in front, not on the stone's face
  const floorGlow = glow(80, 68, 34, 2.5 + pulse * 2, 0.45);
  p.light((x, y) => (y > 60 ? floorGlow(x, y) : 0), wardLight, { x: 36, y: 58, w: 88, h: 32 });

  // rings spreading out across the pool from where the crack meets it, one ring a frame further
  p.light((x, y) => {
    if (!pool(x, y)) return 0;
    const d = Math.hypot(x - 80, (y - 70) * 3.6);
    if (d < 4) return 0;
    const ring = (((d - frame * 3) % 12) + 12) % 12;
    const fade = Math.max(0, 1 - d / 46);
    if (ring < 1) return 2 * fade + 0.4;
    if (ring < 2) return (x + y) % 2 ? 0.9 * fade : 0;
    return 0;
  }, wardLight, { x: 36, y: 60, w: 90, h: 24 });

  // the crack: a three-pixel seam with a white-teal core; a brighter run slides down it each frame
  for (const [y, c] of crack) {
    const hot = ((y - 39 - frame * 7) % 28 + 28) % 28 < 5;
    if (hash(c, y, 32) < 0.45) p.set(c - 2, y, 't');
    if (hash(c, y, 33) < 0.3) p.set(c + 2, y, 't');
    p.set(c - 1, y, hot ? 'v' : 'u');
    p.set(c, y, 'v');
    p.set(c + 1, y, hot || frame === 2 ? 'u' : 't');
  }
  // above the Nail the crack runs on as a hairline to the top of the stone
  cx = 80;
  for (let y = 33; y >= 16; y--) {
    if (hash(y, 6, 29) < 0.3) cx += hash(y, 7, 29) < 0.5 ? -1 : 1;
    p.set(cx, y, y > 24 ? 'u' : 't');
  }
  // the crack's foot spills into the pool
  p.hline(78, 82, 67, 'u');
  p.hline(79, 81, 67, 'v');

  // the Nail, driven in to the head
  p.rect(77, 34, 6, 5, 'a');
  p.rect(78, 35, 4, 3, 'c');
  p.hline(78, 80, 35, 'e');
  p.set(78, 36, 'd');
  p.rect(80, 39, 1, 2, 'b');

  vignette(p, 1.1, 80, 46);
  return p;
}

// Aldous's room at the top of the tower: the lamp on the desk, the ledger open under it,
// shelves of old ledgers, and the night mere through the window.
function tower(frame) {
  const p = new Pic('a');
  masonry(p, { x: 0, y: 0, w: W, h: 68 }, { base: 1.2, course: 5, block: 11, seed: 41 });
  planks(p, { x: 0, y: 68, w: W, h: 22 }, { width: 3, base: 0.7, seed: 42 });
  p.hline(0, W - 1, 68, 'a');

  // the window, deep in the wall
  const outer = arch(124, 12, 8, 48);
  const glass = arch(124, 8, 13, 45);
  p.each((x, y) => (outer(x, y) && !glass(x, y) ? flat(RAMP.stone, x < 124 ? 2.4 : 1.2) : null), { x: 110, y: 6, w: 30, h: 44 });
  sky(p, 13, 34, 'a{{}', { x0: 115, x1: 133, inside: glass });
  stars(p, { x: 116, y: 14, w: 17, h: 16 }, { count: 6, seed: 43 });
  // a low moon in the right-hand light, and its cold edge on the window's left reveal
  p.ellipse(128.5, 20.5, 2.5, 2.5, (x, y) => (x + y < 147 ? 'f' : 'e'));
  p.each((x, y) => (outer(x, y) && !glass(x, y) && glass(x + 2, y) && x < 124 ? 'e' : null), { x: 110, y: 6, w: 14, h: 44 });
  // the far shore and the mere under it
  p.each((x, y) => {
    if (!glass(x, y)) return null;
    if (y === 34 || (y === 33 && hash(x, 1, 44) < 0.5)) return 'a';
    if (y > 34) return (y + x * 3 + frame * 2) % 8 === 0 && hash(x, y, 45) < 0.6 ? 'l' : 'k';
    return null;
  }, { x: 115, y: 30, w: 20, h: 16 });
  p.vline(124, 13, 45, 'a');
  p.hline(116, 132, 29, 'a');
  p.hline(111, 137, 48, 'd');
  p.hline(111, 137, 49, 'b');

  // shelves of ledgers on the left
  for (const sy of [22, 38, 54]) {
    let x = 6;
    while (x < 40) {
      const w = 2 + Math.floor(hash(x, sy, 46) * 2);
      const h = 9 + Math.floor(hash(x, sy, 47) * 4);
      const spine = 'POxlqP'[Math.floor(hash(x, sy, 48) * 6)];
      p.rect(x, sy - h, w, h, spine);
      p.vline(x, sy - h, sy - 1, shift(spine, 1));
      if (h > 10) p.hline(x, x + w - 1, sy - h + 2, 'q');
      x += w + (hash(x, sy, 49) < 0.15 ? 2 : 0);
    }
    p.rect(4, sy, 38, 2, 'P');
    p.hline(4, 41, sy, 'Q');
    p.hline(4, 41, sy + 2, 'a');
  }

  // the desk
  p.rect(44, 57, 64, 3, 'P');
  p.hline(44, 107, 57, 'Q');
  planks(p, { x: 46, y: 60, w: 60, h: 18 }, { width: 6, base: 0.6, vertical: true, seed: 50 });
  p.hline(46, 105, 60, 'O');
  p.rect(46, 78, 3, 6, 'O');
  p.rect(103, 78, 3, 6, 'O');
  // the ledger, open
  p.poly([[54, 56], [68, 53], [68, 56]], 'r');
  p.poly([[68, 53], [82, 56], [68, 56]], 's');
  p.rect(54, 56, 28, 1, 'q');
  for (const [x0, y0] of [[57, 55], [60, 54], [63, 54], [71, 54], [74, 55], [77, 55]]) p.hline(x0, x0 + 2, y0, 'q');
  p.vline(68, 53, 56, 'q');
  // a loose sheet and a quill beside it
  p.poly([[84, 56], [94, 55], [97, 56], [86, 57]], 'r');
  p.hline(87, 93, 56, 's');
  p.line(98, 51, 101, 55, 'r');
  p.set(98, 51, 's');

  // the lamp's light, held still; only the flame moves
  const lamp = { x: 92, y: 46 };
  const lit = glow(lamp.x, lamp.y, 78, 3.5, 0.8);
  p.light((x, y) => (outer(x, y) ? 0 : lit(x, y)), warmed);

  // the lamp: brass foot, glass chimney
  p.rect(89, 53, 7, 3, 'n');
  p.hline(89, 95, 53, 'o');
  p.rect(90, 50, 5, 3, 'm');
  p.rect(90, 40, 5, 10, (x, y) => (x === 90 || x === 94 ? 'o' : null));
  p.hline(90, 94, 39, 'n');
  flame(p, 92, 48, 7, frame, { wide: 0.8 });

  vignette(p, 1, 80, 48);
  return p;
}

// The keep courtyard in the last of the light: the bell tower against a sky the colour of weak tea,
// a lantern at the keep door, smoke from the kitchen chimney.
function courtyard(frame) {
  const p = new Pic('a');
  sky(p, 0, 52, '{{}<>~', { bias: (x) => -Math.abs(x - 118) / 160 });
  // a band of low cloud
  p.each((x, y, old) => (noise(x, y * 3, 9, 51) > 0.62 ? shift(old, -1) : null), { x: 0, y: 14, w: W, h: 16 });

  // the curtain wall across the back, dark against the sky
  const wallTop = 38;
  masonry(p, { x: 0, y: wallTop, w: W, h: 30 }, { base: 0.9, course: 4, block: 9, seed: 52 });
  for (let x = 0; x < W; x += 9) p.rect(x, wallTop - 4, 5, 4, (xx, yy) => flat(RAMP.stone, yy === wallTop - 4 ? 1.4 : 0.8));
  p.hline(0, W - 1, wallTop, 'c');

  // the kitchen range on the left, with its chimney
  p.poly([[6, 46], [22, 34], [42, 34], [58, 46]], (x, y) => flat('OPQ', (y % 3 ? 0.4 : 0) + (x < 30 ? 0.5 : 0)));
  masonry(p, { x: 10, y: 46, w: 44, h: 24 }, { base: 1.4, course: 4, block: 10, seed: 53 });
  p.rect(28, 22, 6, 14, (x, y) => flat(RAMP.stone, x === 28 ? 1.8 : 1));
  p.hline(27, 34, 22, 'c');
  smoke(p, 31, 20, frame, { rise: 18, lean: 12, ramp: '}<' });
  p.rect(36, 54, 4, 5, 'o');
  p.rect(37, 55, 2, 3, 'p');
  p.vline(38, 54, 58, 'n');

  // the keep and its bell tower on the right
  masonry(p, { x: 98, y: 14, w: 46, h: 56 }, { base: 1.3, course: 5, block: 8, seed: 54, lit: (x) => (x < 104 ? 0.6 : 0) });
  p.poly([[96, 15], [121, -2], [146, 15]], (x, y) => flat('aOP', x < 121 ? 1.6 - y / 30 : 0.6));
  p.hline(96, 145, 15, 'a');
  // belfry opening with the bell
  const belfry = arch(121, 8, 18, 34);
  p.each((x, y) => (belfry(x, y) ? 'a' : null), { x: 110, y: 18, w: 24, h: 17 });
  p.vline(121, 20, 22, 'b');
  const sway = frame === 3 ? 1 : 0;
  p.poly([[116 + sway, 31], [118 + sway, 23], [124 + sway, 23], [126 + sway, 31]], (x, y) => flat('OPQn', x < 120 + sway ? 2.4 : 1.2 + (y > 29 ? 0.8 : 0)));
  p.hline(115 + sway, 127 + sway, 31, 'P');
  p.set(121 + sway, 33, 'Q');
  // the lit window and the door
  p.rect(132, 40, 3, 5, 'o');
  p.set(133, 41, 'p');
  const door = arch(114, 6, 54, 70);
  p.each((x, y) => (door(x, y) ? (x === 109 || x === 119 ? 'P' : 'O') : null), { x: 107, y: 54, w: 14, h: 17 });

  // the courtyard flags, coming toward us
  p.each((x, y) => {
    const t = (y - 70) / 20;
    const row = Math.floor(Math.sqrt(t) * 6);
    const lr = Math.sqrt(t) * 6 - row;
    const col = Math.floor((x - 80) / (8 + t * 14) + row * 0.5);
    let v = 1.3 + (hash(col, row, 55) - 0.5) * 0.8 + t * 0.4;
    if (lr < 0.16 || (((x - 80) / (8 + t * 14) + row * 0.5) % 1 + 1) % 1 < 0.08) v -= 1.2;
    return flat(RAMP.stone, v);
  }, { x: 0, y: 70, w: W, h: 20 });
  p.hline(0, W - 1, 70, 'b');

  // lantern by the door
  p.rect(103, 56, 3, 4, 'a');
  p.set(104, 57, frame % 2 ? 'p' : 'o');
  p.set(104, 58, 'o');
  p.light(glow(104, 60, 22, 2.5, 0.8), warmed, { x: 80, y: 40, w: 50, h: 50 });
  p.light(glow(38, 60, 14, 2, 0.8), warmed, { x: 20, y: 46, w: 36, h: 30 });

  vignette(p, 0.9, 100, 36);
  return p;
}

// Pointed lancet: straight sides, two arcs meeting at the top.
function lancet(cx, halfW, top, bottom) {
  const spring = top + halfW * 1.6;
  return (x, y) => {
    if (y > bottom || y < top) return false;
    const dx = Math.abs(x + 0.5 - cx);
    if (y >= spring) return dx <= halfW;
    const r = halfW * 2;
    const ox = halfW - r; // centre of the arc on the far side
    const dy = y + 0.5 - spring;
    return (dx - ox) ** 2 + dy * dy <= r * r && dx <= halfW;
  };
}

// Light on the chapel's violet stone: climbs the nave ramp, never past `cap`.
const naveLift = (cap = 4) => (ch, n) => {
  const i = RAMP.nave.indexOf(ch);
  if (i < 0 || i > cap) return shift(ch, n);
  return RAMP.nave[Math.max(0, Math.min(cap, i + n))];
};
// Candlelight on the same stone: the violet steps warm up instead of brightening.
const naveCandle = (ch, n) => {
  const i = RAMP.nave.indexOf(ch);
  if (i < 0 || i > 3) return shift(ch, n);
  return RAMP.warm[Math.max(0, Math.min(3, i + n - 1))];
};

// The chapel of names: one tall window of white glass in the end wall, the walls either side
// cut with names from floor to vault, an altar under the window and a candle each side of it.
function chapel(frame) {
  const p = new Pic('κ');
  const VY = 30; // the floor runs away to a point under the window
  const outer = lancet(80, 19, 2, 60);
  const order = lancet(80, 17, 4, 60);
  const reveal = lancet(80, 15, 6, 58);
  const panes = [lancet(71, 3.8, 24, 55), lancet(80, 3.8, 20, 55), lancet(89, 3.8, 24, 55)];
  const rose = (x, y) => Math.hypot(x + 0.5 - 80, y + 0.5 - 13) <= 5.6;
  const glass = (x, y) => panes.some((f) => f(x, y)) || rose(x, y);

  // the end wall: big worn blocks, lit hard by the window and falling to near black at the edges
  const wallLight = (x, y) => {
    const d = Math.hypot((x - 80) / 1.15, (y - 30) * 1.1);
    return Math.max(0, 3.4 - d / 16) + (noise(x, y, 4, 61) - 0.5) * 0.6;
  };
  // Big ashlar blocks whose joints come and go: worn mortar, not a drawn grid.
  p.each((x, y) => {
    const row = Math.floor(y / 7);
    const ly = y - row * 7;
    const xx = x + (row % 2) * 7 + Math.floor(hash(row, 3, 61) * 5);
    const col = Math.floor(xx / 15);
    const lx = xx - col * 15;
    let v = 0.5 + wallLight(x, y) + (hash(col, row, 61) - 0.5) * 0.8;
    const joint = (ly === 0 && hash(x >> 2, row, 63) > 0.25) || (lx === 0 && hash(col, y >> 1, 63) > 0.2);
    if (joint) v -= 1.2;
    else if (ly === 1) v += 0.35;
    return flat(RAMP.nave.slice(0, 5), v);
  }, { x: 0, y: 0, w: W, h: 64 });
  // worn faces: lighter flecks where the stone has spalled, only where the light reaches
  p.each((x, y, old) => {
    if (outer(x, y) || wallLight(x, y) < 0.9) return null;
    return noise(x, y, 3, 62) > 0.68 && old !== 'a' ? naveLift(4)(old, 1) : null;
  }, { x: 0, y: 0, w: W, h: 64 });

  // names: cut in lines across every block, each stroke dark with the lit lip of the cut under it
  for (let y = 3; y < 62; y += 7) {
    for (const dy of [0, 3]) {
      for (let x = 1; x < W - 5; x++) {
        if (hash(x, y + dy, 64) > 0.3) continue;
        const len = 3 + Math.floor(hash(x, y + dy, 65) * 5);
        for (let i = 0; i < len; i++) {
          if (hash(x + i, y + dy, 67) < 0.18) continue; // gaps between letters
          const c = p.get(x + i, y + dy);
          if (outer(x + i, y + dy) || c === 'a' || c === 'κ') continue;
          p.set(x + i, y + dy, naveLift(4)(c, -1));
          p.set(x + i, y + dy + 1, (xx, yy, o) => (o === c ? naveLift(4)(o, 1) : null));
        }
        x += len + 2;
      }
    }
  }

  // the window: two orders of moulding, a deep reveal, three lancets and a rose of white glass
  p.each((x, y) => {
    if (!outer(x, y)) return null;
    if (!order(x, y)) return x < 80 ? '6' : 'μ';
    if (!reveal(x, y)) return 'κ';
    return x < 80 ? 'μ' : 'λ';
  }, { x: 58, y: 0, w: 44, h: 62 });
  p.each((x, y) => {
    if (!glass(x, y)) return null;
    const edge = !glass(x - 1, y) || !glass(x + 1, y) || !glass(x, y - 1) || !glass(x, y + 1);
    if (edge) return 'A';
    if (!rose(x, y) && (y - 25) % 8 === 0) return 'A'; // lead cames
    return 'ν';
  }, { x: 60, y: 6, w: 40, h: 52 });
  // the rose's tracery: a cross of stone with a boss in the middle
  p.hline(76, 84, 13, 'μ');
  p.vline(80, 9, 17, 'μ');
  p.set(80, 13, 'λ');
  // one pane catches the light a shade differently each frame
  for (let y = 30 + frame * 6; y < 33 + frame * 6; y++) {
    for (let x = 87; x <= 92; x++) if (p.get(x, y) === 'ν' && (x + y) % 2) p.set(x, y, 'A');
  }
  // the sill
  p.hline(61, 99, 58, '6');
  p.hline(61, 99, 59, 'μ');
  p.hline(61, 99, 60, 'κ');

  // the floor: flagstones running to a point under the window
  p.each((x, y) => {
    const d = y - VY;
    const row = 140 / d;
    const r = Math.floor(row);
    const lat = (x - 80) / d * 2.2 + (r % 2) * 0.5;
    const c = Math.floor(lat);
    let v = 1.9 - Math.abs(x - 80) / 70 + (hash(c, r, 66) - 0.5) * 0.7 - (y < 70 ? 0.4 : 0);
    if (row - r > 1 - 4 / d) v -= 1.1;
    else if (lat - c < 4 / d) v -= 1;
    return flat(RAMP.nave.slice(0, 4), v);
  }, { x: 0, y: 64, w: W, h: H - 64 });
  // the window laid out on the floor, three pale strips leaning the way the light falls
  for (const [l, r] of [[66, 75], [77, 83], [85, 94]]) {
    shaft(p, [[l, 64], [r + 1, 64], [r + 15, 90], [l + 12, 90]], 1.3, naveLift(5));
    shaft(p, [[l + 2, 64], [r - 1, 64], [r + 12, 90], [l + 15, 90]], 1.1, naveLift(5));
  }

  // the altar under the window
  p.rect(66, 61, 29, 2, '6');
  p.hline(66, 94, 61, 'A');
  p.rect(67, 63, 27, 6, 'λ');
  p.rect(67, 63, 27, 1, 'κ');
  p.vline(67, 63, 68, 'μ');
  p.rect(77, 64, 7, 4, 'κ');
  p.hline(78, 82, 65, 'μ');

  // pews, nearest the eye, dark against the floor with the window catching their tops
  // and the inner ends. Drawn on the left, then mirrored.
  const pew = (q, end, top, foot) => {
    q.poly([[0, top - 5], [end, top], [end, foot], [0, foot]], 'a');
    q.line(0, top - 5, end - 1, top, 'μ');
    q.line(0, top - 4, end - 1, top + 1, 'κ');
    q.rect(end, top - 2, 4, foot - top + 2, 'κ');
    q.hline(end, end + 3, top - 2, '6');
    q.vline(end + 3, top - 1, foot, 'μ');
    q.vline(end + 2, top - 1, foot, 'λ');
  };
  const pews = new Pic('.');
  pew(pews, 28, 72, 84);
  pew(pews, 40, 80, 90);
  for (let y = 60; y < H; y++) {
    for (let x = 0; x < 48; x++) {
      const c = pews.get(x, y);
      if (c === '.') continue;
      p.set(x, y, c);
      p.set(W - 1 - x, y, c === 'λ' || c === 'μ' || c === '6' ? shift(c, -1) : c);
    }
  }

  // two candles on iron prickets, one each side of the altar
  for (const [i, cx] of [[0, 54], [1, 106]]) {
    p.vline(cx, 62, 74, 'a');
    p.hline(cx - 2, cx + 2, 74, 'a');
    p.hline(cx - 1, cx + 1, 62, 'a');
    p.rect(cx, 58, 1, 4, 's');
    p.set(cx + (i ? -1 : 1), 59, 'r');
    p.set(cx + (i ? -1 : 1), 60, 'r');
    p.set(cx + (i ? -1 : 1), 61, 'q');
    p.set(cx + (i ? -1 : 1), 58, 'r');
    p.light(glow(cx, 56, 9, 1.3), naveCandle, { x: cx - 10, y: 46, w: 21, h: 21 });
    flame(p, cx, 57, 4, (frame + i * 2) % 4, { wide: 0.6 });
  }

  // grave moths asleep on the names
  for (let k = 0; k < 22; k++) {
    const x = 4 + Math.floor(hash(k, 1, 68) * (W - 8));
    const y = 6 + Math.floor(hash(k, 2, 68) * 50);
    if (outer(x, y) || outer(x - 2, y) || outer(x + 2, y) || wallLight(x, y) < 0.5) continue;
    moth(p, x, y, (k === 3 && frame === 1) || (k === 11 && frame === 3));
  }

  vignette(p, 1.0, 80, 36);
  return p;
}

// The walled garrison: a long barrel vault with bones stacked like firewood along both walls,
// a low arch two thirds down, the court at its table of shields, and the niche at the end.
function vault(frame) {
  const p = new Pic('a');
  const r = room({ x0: 58, y0: 34, x1: 102, y1: 62 });
  // bones on the side walls, from the floor up to where the roof starts to curve
  for (const side of ['left', 'right']) {
    p.poly(side === 'left' ? r.leftWall : r.rightWall, (x, y) => {
      const { z, t } = r.side(x, y);
      if (t < 0.4) {
        // the vault's curve above the stacks
        const row = Math.floor(t * 14);
        return flat(RAMP.stone, 0.6 + (hash(Math.floor(z * 3), row, 71) - 0.5) * 0.8 + (t * 14 - row < 0.15 ? -1 : 0) + t);
      }
      // stacked long bones, ends out, sized in screen pixels so the near ones stay round;
      // the top row of each of the two stacks is a line of skulls
      const rows = 8;
      const u = r.side(x, y).u;
      const rowH = ((H + (r.back.y1 - H) * u) - r.back.y0 * u) * 0.6 / rows;
      const rt = (t - 0.4) / 0.6 * rows;
      const row = Math.floor(rt);
      const skull = row === 0 || row === 4;
      const cellW = rowH * (skull ? 1.15 : 0.85);
      const cols = x / cellW + (row % 2) * 0.5;
      const col = Math.floor(cols);
      const fx = (cols - col - 0.5) * cellW;
      const fy = (rt - row - 0.5) * rowH;
      const rad = rowH * (skull ? 0.5 : 0.4);
      const d = Math.hypot(fx, fy * (skull ? 1.1 : 1)) / rad;
      if (d > 1) return 'a';
      if (skull && rowH > 3.5 && fy > -rowH * 0.12 && fy < rowH * 0.12 && Math.abs(Math.abs(fx) - rad * 0.4) < rad * 0.2) return 'a';
      if (!skull && rowH > 4 && d < 0.3) return 'q';
      const lean = (fx + fy) / rad;
      const tone = 1.2 - u * 0.9 + (hash(col, row, 73) - 0.5) * 0.5 + (lean < -0.55 ? 1 : lean > 0.5 ? -1 : 0) - (skull ? 0 : 0.2);
      return flat('aBqrs', tone);
    });
  }
  // the barrel roof
  p.poly(r.ceiling, (x, y) => {
    const u = y / r.back.y0;
    const row = Math.floor(Math.abs(x - 80) / (6 + (1 - u) * 18));
    return flat(RAMP.stone, 0.5 + u * 0.6 + (hash(row, Math.floor(u * 8), 74) - 0.5) * 0.6);
  });
  // corners of the roof cut away into the curve
  p.each((x, y) => {
    const dx = (x - 80) / 82;
    const dy = (y - 40) / 44;
    return dx * dx + dy * dy > 1 ? 'a' : null;
  }, { x: 0, y: 0, w: W, h: 40 });
  flagstones(p, r, { base: 1, seed: 75 });

  // the back: brick end wall with the niche
  masonry(p, { x: 58, y: 34, w: 45, h: 28 }, { ramp: 'aBB1', base: 1.4, course: 3, block: 5, seed: 76 });
  const niche = arch(80, 5, 38, 52);
  const pulse = [0, 0.3, 0.5, 0.2][frame];
  p.each((x, y) => (niche(x, y) ? flat('a5', 0.6 + (y > 46 ? 0.4 : 0)) : null), { x: 74, y: 37, w: 12, h: 17 });
  p.rect(78, 45, 4, 6, 'r');
  p.hline(78, 81, 45, 's');
  for (const y of [47, 49]) p.hline(79, 80, y, 'q');
  p.light(glow(80, 46, 18 + pulse * 4, 2 + pulse, 1), hollowLight, { x: 56, y: 30, w: 48, h: 34 });

  // the court at the table of shields
  for (let k = 0; k < 6; k++) {
    const x = 64 + k * 6 + (k > 2 ? 2 : 0);
    if (Math.abs(x - 80) < 4) continue;
    p.rect(x, 50, 3, 5, 'q');
    p.rect(x, 48, 3, 2, 'r');
    p.set(x + 1, 49, 'a');
  }
  p.rect(60, 55, 41, 2, 'P');
  for (let k = 0; k < 7; k++) p.ellipse(63 + k * 6, 58, 2.6, 2, (x, y) => (y < 58 ? 'e' : 'c'));

  // seep water standing on the floor in front of the court, holding the niche's light
  const seep = (x, y) => ((x - 80) / 22) ** 2 + ((y - 67) / 4.2) ** 2 <= 1;
  p.each((x, y) => (seep(x, y) ? (seep(x, y - 1) ? 'a' : 'c') : null), { x: 57, y: 62, w: 46, h: 10 });
  // the niche upside down in it, broken into dashes that slide with the frame
  for (let y = 64; y <= 70; y++) {
    if ((y + frame) % 3 === 0) continue;
    const half = 1 + (y - 64) * 0.4;
    const off = Math.round(Math.sin(y * 1.7 + frame * 1.6));
    p.hline(Math.round(80 - half + off), Math.round(80 + half + off), y, y < 66 ? '6' : '5');
  }
  p.set(80 + (frame % 3) - 1, 64, 'A');
  // the court's shields as a dark smear along the far edge
  for (let x = 62; x < 99; x += 2) if (seep(x, 64)) p.set(x, 64, 'b');

  // the low arch two thirds down the vault
  const near = arch(80, 34, 20, 70);
  const inner = arch(80, 29, 25, 70);
  p.each((x, y) => {
    if (!near(x, y) || inner(x, y)) return null;
    const ring = Math.floor(Math.atan2(y - 54, x - 80) * 6);
    return flat(RAMP.stone, 1.8 + (x < 80 ? 0.6 : -0.4) + (hash(ring, 1, 78) - 0.5) * 0.6);
  }, { x: 44, y: 18, w: 72, h: 54 });
  p.each((x, y) => (inner(x, y) && !inner(x - 1, y - 1) ? 'a' : null), { x: 48, y: 22, w: 66, h: 50 });
  // our own lamp, low and close
  p.light(glow(80, 96, 70, 2.4, 0.8), warmed);

  // dust in the still air
  dust(p, (x, y) => inner(x, y) && p.get(x, y) !== 'r', { x: 54, y: 28, w: 52, h: 36 }, { frame, count: 9, seed: 77, colour: 'd', fall: 6 });

  vignette(p, 1.2, 80, 46);

  // a cobweb across the near top corner, catching the lamp
  for (const [ex, ey] of [[0, 16], [7, 13], [13, 7], [17, 0]]) p.line(0, 0, ex, ey, 'c');
  for (const k of [5, 10]) {
    p.line(0, k + 1, Math.round(k * 0.45), Math.round(k * 0.85), 'b');
    p.line(Math.round(k * 0.45), Math.round(k * 0.85), Math.round(k * 0.85), Math.round(k * 0.45), 'c');
    p.line(Math.round(k * 0.85), Math.round(k * 0.45), k + 1, 0, 'b');
  }
  return p;
}

// The undercroft under the hall: peat stacks and old chairs, and at the far end the bricked-up
// arch with marks cut in its keystone, grey light from the grating falling on it.
function undercroft(frame) {
  const p = new Pic('a');
  const r = room({ x0: 50, y0: 28, x1: 110, y1: 60 });
  perspectiveMasonry(p, r, { base: 1.1, courses: 9, seed: 81 });
  flagstones(p, r, { base: 1, seed: 82 });
  // a low ceiling of joists
  p.poly(r.ceiling, (x, y) => {
    const u = y / r.back.y0;
    const zz = 1 / (1 - u * 0.62);
    return (zz * 3) % 1 < 0.3 ? flat('OP', 1 - u) : flat(RAMP.stone, 0.2 + u * 0.3);
  });
  masonry(p, { x: 50, y: 28, w: 61, h: 32 }, { base: 1.2, course: 4, block: 9, seed: 83 });

  // the old arch, filled with small black bricks
  const outer = arch(80, 14, 30, 60);
  const fill = arch(80, 11, 33, 60);
  p.each((x, y) => (outer(x, y) && !fill(x, y) ? flat(RAMP.stone, 2.2 - (x > 80 ? 0.8 : 0)) : null), { x: 64, y: 29, w: 32, h: 32 });
  masonry(p, { x: 69, y: 33, w: 23, h: 27 }, { base: 0.6, course: 3, block: 4, seed: 84, inside: fill });
  // the keystone with its marks
  p.rect(77, 28, 6, 6, 'd');
  p.hline(77, 82, 28, 'e');
  for (const x of [78, 80, 82]) p.vline(x, 30, 32, 'b');
  p.line(78, 33, 82, 29, 'a');

  // grey light through the grating, falling on the arch
  p.rect(70, 2, 20, 4, 'b');
  for (let x = 71; x < 90; x += 3) p.rect(x, 3, 2, 2, 'e');
  shaft(p, [[70, 6], [90, 6], [98, 60], [64, 60]], 0.9);
  shaft(p, [[64, 60], [98, 60], [104, 70], [58, 70]], 0.9);
  // the arch's upper rim and inner edge catch the grey light
  p.each((x, y) => {
    if (!outer(x, y) || fill(x, y)) return null;
    if (!outer(x, y - 1)) return 'f';
    return fill(x + 1, y) && x < 80 ? 'e' : null;
  }, { x: 64, y: 29, w: 32, h: 32 });
  p.each((x, y) => (fill(x, y) && !fill(x, y - 1) ? 'c' : null), { x: 66, y: 32, w: 28, h: 4 });

  // peat stacked along the left wall, chairs heaped on the right
  for (let row = 0; row < 4; row++) {
    for (let k = 0; k < 7; k++) {
      const x = 2 + k * 7 + (row % 2) * 3;
      const y = 82 - row * 5 - Math.floor(k * 1.4);
      if (x > 46) continue;
      p.rect(x, y, 6, 4, 'O');
      p.hline(x, x + 5, y, 'P');
      p.set(x, y + 1, 'P');
    }
  }
  const chair = (x, y, s) => {
    p.rect(x, y, 1, 10 * s, 'P');
    p.rect(x + Math.round(6 * s), y + Math.round(4 * s), 1, Math.round(6 * s), 'O');
    p.hline(x, x + Math.round(6 * s), y + Math.round(5 * s), 'Q');
    p.hline(x, x + 1, y, 'Q');
    p.hline(x, x, y + 2, 'O');
  };
  chair(130, 64, 1.4);
  chair(118, 66, 1.1);
  chair(140, 58, 1.6);
  p.line(126, 60, 150, 76, 'P');

  dust(p, (x, y) => x > 62 && x < 100 && y > 8 && y < 68 && Math.abs(x - (80 + (y - 6) * 0.1)) < 10 + y * 0.15, { x: 64, y: 8, w: 34, h: 60 }, { frame, count: 16, seed: 85, colour: 'e', fall: 10 });

  vignette(p, 1.2, 80, 44);
  return p;
}

// A fluted column from y0 to y1, lit on one edge. `rim` is the side the light comes from.
function column(p, x0, w, y0, y1, { rim = 'right', flute = 3, edge = 'ο' } = {}) {
  for (let x = x0; x < x0 + w; x++) {
    const u = (x - x0 + 0.5) / w; // 0..1 across the shaft
    const lit = rim === 'right' ? u : 1 - u;
    let v = 0.6 + lit * 1.9;
    if ((x - x0) % flute === 0 && x > x0 && x < x0 + w - 1) v -= 0.9;
    for (let y = y0; y <= y1; y++) p.set(x, y, flat('ξklz', v));
  }
  p.vline(rim === 'right' ? x0 + w - 1 : x0, y0, y1, edge);
}

// A Warden laid out in a niche, seen from the side: a long shroud with the head to the left,
// the feet raised at the right end, folds across it. Fills the niche rect it is given.
function warden(p, x0, y0, w, h, lit = 'z') {
  const base = y0 + h - 1;
  p.hline(x0 + 1, x0 + w - 2, base, 'k'); // the shelf they lie on
  const body = (x) => {
    const t = (x - x0) / (w - 1);
    if (t < 0.18) return 4; // head
    if (t < 0.24) return 3; // neck
    if (t > 0.86) return 5; // feet
    return 3 + (t > 0.3 && t < 0.5 ? 1 : 0); // chest, hands folded
  };
  const folds = [x0 + Math.round(w * 0.4), x0 + Math.round(w * 0.62)];
  for (let x = x0 + 2; x < x0 + w - 2; x++) {
    const top = base - body(x);
    for (let y = top; y < base; y++) p.set(x, y, y === top ? lit : folds.includes(x) && y > top + 1 ? 'k' : 'l');
  }
  // the hooded head, round against the back of the niche
  p.set(x0 + 2, base - 4, 'k');
  p.hline(x0 + 3, x0 + 5, base - 5, lit);
  p.set(x0 + 6, base - 4, 'k');
}

// The Wardens' Gallery: a low passage cut through the rock under the stair, both walls niches,
// a Warden in each under their own name, all of it furred with grave moths. Our lamp lights the
// near end; the far end, and the far door, are in the dark.
function gallery(frame) {
  const p = new Pic('ξ');
  const r = room({ x0: 40, y0: 14, x1: 120, y1: 62 });
  const arch = lancet(80, 10, 22, 62);

  // rock walls and roof in the dark teal
  perspectiveMasonry(p, r, { ramp: 'ξkl', base: 0.55, courses: 9, blocks: 1.4, seed: 91 });
  masonry(p, { x: 40, y: 14, w: 81, h: 48 }, { ramp: 'ξkl', base: 0.45, course: 5, block: 11, seed: 92 });
  p.poly(r.ceiling, (x, y) => (Math.abs(((x - 80) / Math.max(1, 14 - y)) % 4) < 0.25 ? 'k' : 'ξ'));

  // niches on the near walls, two tiers, running away in perspective
  for (const side of ['left', 'right']) {
    p.poly(side === 'left' ? r.leftWall : r.rightWall, (x, y) => {
      const { z, t } = r.side(x, y);
      const slot = (z * 0.9) % 1;
      if (slot < 0.25) return null;
      for (const [a, b] of [[0.2, 0.42], [0.54, 0.76]]) {
        if (t < a || t > b) continue;
        if (t < a + 0.03) return 'l'; // the lip
        if (t > b - 0.12 && slot > 0.32 && slot < 0.95) return t > b - 0.04 ? 'k' : 'l'; // shroud
        return 'ξ';
      }
      return null;
    });
  }
  // niches on the far walls either side of the door, each Warden with a name cut under them
  for (const [nx, ny] of [[43, 18], [95, 18], [43, 37], [95, 37]]) {
    p.rect(nx - 1, ny - 1, 24, 13, 'l');
    p.rect(nx, ny, 22, 11, 'ξ');
    warden(p, nx, ny + 2, 22, 9);
    for (let x = nx + 4; x < nx + 18; x++) if (hash(x, ny, 98) > 0.3) p.set(x, ny + 13, 'ξ'); // the name
  }

  // the far door: only a little pale light comes back from beyond it
  p.each((x, y) => {
    if (!arch(x, y)) return null;
    const d = Math.hypot(x - 80, (y - 46) * 0.8);
    return pick('ξkl', 1.6 - d / 6, x, y);
  }, { x: 69, y: 22, w: 23, h: 41 });
  p.rect(77, 38, 7, 25, 'ξ');
  p.rect(79, 41, 3, 21, 'k');
  for (let y = 44; y < 60; y++) if ((y + frame) % 3) p.set(80, y, 'l');
  p.each((x, y) => {
    if (arch(x, y) || !lancet(80, 12, 20, 62)(x, y)) return null;
    return x < 80 ? 'l' : 'k';
  }, { x: 66, y: 18, w: 29, h: 45 });

  // a stone floor worn smooth, running away to the door
  p.poly(r.floor, (x, y) => {
    const d = y - 42;
    const row = Math.floor(160 / d);
    const lat = (x - 80) / d * 3 + (row % 2) * 0.5;
    if (y < 66) return 'ξ';
    if ((160 / d) % 1 < 0.12 || lat % 1 < 0.08) return 'ξ';
    return flat('ξkl', 0.6 + (hash(Math.floor(lat), row, 94) - 0.5) * 0.6 + (y - 62) / 30);
  });

  // grave moths on every surface, thickest on the lips of the niches
  for (let k = 0, placed = 0; k < 1200 && placed < 80; k++) {
    const x = 2 + Math.floor(hash(k, 1, 97) * (W - 4));
    const y = 4 + Math.floor(hash(k, 2, 97) * 76);
    const c = p.get(x, y);
    if (Math.abs(x - 80) < 12 && y < 66) continue;
    const lip = c === 'l' && p.get(x, y + 1) === 'ξ';
    if (!lip && hash(k, 3, 97) > 0.25) continue;
    moth(p, x, y, (k % 11 === frame * 2) || (k % 13 === frame * 3 + 1), x > 40 && x < 120 ? 1 : 0);
    placed++;
  }

  // the columns: the far pair at the corners of the far wall, the near pair framing the view
  column(p, 34, 7, 8, 70, { rim: 'left', edge: 'z' });
  column(p, 120, 7, 8, 70, { rim: 'left', edge: 'z' });
  for (const cx of [37.5, 123.5]) {
    const x0 = Math.round(cx - 5);
    p.rect(x0, 6, 10, 3, 'l');
    p.hline(x0, x0 + 9, 6, 'z');
    p.rect(x0, 70, 10, 3, 'k');
    p.hline(x0, x0 + 9, 70, 'l');
  }
  column(p, 0, 12, 0, 82, { rim: 'right' });
  column(p, 148, 12, 0, 82, { rim: 'left' });
  p.rect(0, 82, 15, 8, 'k');
  p.hline(0, 14, 82, 'z');
  p.vline(14, 83, 89, 'l');
  p.rect(145, 82, 15, 8, 'k');
  p.hline(145, 159, 82, 'l');
  p.vline(145, 83, 89, 'z');
  // moths on the columns too
  for (let k = 0; k < 10; k++) {
    const x = [4, 8, 151, 155, 37, 123][k % 6];
    moth(p, x, 10 + Math.floor(hash(k, 5, 99) * 60), k === frame + 4, k % 6 > 3 ? 1 : 0);
  }

  // our lamp, held low at the near end: warm on the floor and the nearest niches
  p.light(glow(80, 100, 66, 1.4, 0.7));
  vignette(p, 0.9, 80, 50);
  return p;
}

// The old gatehouse: grey light through the arrow slits, a cold hearth, Corran's bedroll on the floor,
// the stair going up.
function gatehouse(frame) {
  const p = new Pic('a');
  masonry(p, { x: 0, y: 0, w: W, h: 70 }, { base: 1.1, course: 5, block: 12, seed: 101 });
  p.each((x, y) => {
    const t = (y - 70) / 20;
    const row = Math.floor(t * 4 + t * t * 2);
    const col = Math.floor(x / (10 + t * 10) + row * 0.5);
    const edge = (x / (10 + t * 10) + row * 0.5) % 1 < 0.08 || (t * 4 + t * t * 2) % 1 < 0.14;
    return flat(RAMP.stone, edge ? 0.5 : 1.4 + (hash(col, row, 102) - 0.5) * 0.7);
  }, { x: 0, y: 70, w: W, h: 20 });
  p.hline(0, W - 1, 70, 'a');

  const slits = [70, 98];
  for (const sx of slits) {
    p.rect(sx - 2, 16, 5, 30, 'b');
    p.rect(sx, 18, 1, 26, 'f');
    p.vline(sx + 1, 20, 42, 'd');
    p.set(sx, 17, 'e');
    p.vline(sx - 1, 18, 43, 'c');
    p.hline(sx - 2, sx + 2, 46, 'd');
  }
  for (const sx of slits) shaft(p, [[sx - 1, 47], [sx + 2, 47], [sx + 2 - 26, 86], [sx - 1 - 34, 86]], 1.5);
  dust(p, (x, y) => slits.some((sx) => {
    const t = (y - 47) / 39;
    return y > 47 && y < 86 && x > sx - 1 - 34 * t && x < sx + 2 - 26 * t;
  }), { x: 30, y: 48, w: 72, h: 36 }, { frame, count: 14, seed: 103, colour: 'e', fall: 8 });

  // the hearth, cold, a pot of porridge gone hard
  masonry(p, { x: 6, y: 30, w: 36, h: 40 }, { base: 1.8, course: 4, block: 6, seed: 104 });
  p.rect(4, 28, 40, 3, 'd');
  p.hline(4, 43, 28, 'e');
  const mouth = arch(24, 11, 40, 69);
  p.each((x, y) => (mouth(x, y) ? (y > 64 ? flat('bcd', hash(x, y, 105) * 2) : 'a') : null), { x: 12, y: 40, w: 24, h: 30 });
  p.ellipse(24, 61, 4, 3, (x, y) => (y < 60 ? 'c' : 'b'));
  p.vline(21, 52, 58, 'b');
  p.vline(27, 52, 58, 'b');
  p.hline(21, 27, 52, 'c');

  // the bedroll and the coat
  p.ellipse(52, 81, 15, 4, (x, y) => (y < 79 ? 'Q' : y < 82 ? 'P' : 'O'));
  for (const sx of [44, 58]) p.vline(sx, 77, 85, 'O');
  p.ellipse(38, 80, 4, 4, (x, y) => (x < 38 ? 'l' : 'k'));

  // the stair going up on the right
  for (let s = 0; s < 9; s++) {
    const x = 116 + s * 5;
    const y = 66 - s * 6;
    p.rect(x, y, W - x, 6, (xx, yy) => (yy === y ? 'e' : flat(RAMP.stone, 1.4 - (xx - x) / 60)));
    p.hline(x, W - 1, y + 5, 'a');
    // the riser's front edge, toward the lamp
    p.vline(x, y + 1, y + 4, 'd');
  }

  // the portcullis chain: over a pulley hung from the vault, down to a ring in the floor
  p.rect(112, 0, 3, 5, 'b');
  p.vline(113, 0, 5, 'c');
  p.ellipse(113.5, 10.5, 5, 5, (x, y) => {
    const d = Math.hypot(x + 0.5 - 113.5, y + 0.5 - 10.5);
    if (d < 1.6) return 'c';
    if (d < 3.6) return (x + y) % 3 ? 'O' : 'a';
    return x < 113 || y < 9 ? 'Q' : 'P';
  });
  for (let y = 15; y < 66; y++) p.set(108 + (y % 2), y, y % 2 ? 'd' : 'b');
  for (let y = 15; y < 30; y++) p.set(118 + (y % 2), y, y % 2 ? 'c' : 'b');
  p.rect(106, 66, 5, 2, 'b');
  p.hline(106, 110, 66, 'd');

  // a table by the stair foot with a lantern on it: someone lives here now
  p.rect(90, 63, 22, 2, 'P');
  p.hline(90, 111, 63, 'Q');
  for (const x of [91, 109]) p.rect(x, 65, 2, 9, 'O');
  p.rect(94, 61, 4, 2, 'c');
  p.hline(94, 97, 61, 'd');
  p.light(glow(103, 56, 46, 3.2, 0.75), warmed);
  p.rect(101, 54, 5, 8, (x, y) => (x === 101 || x === 105 || y === 54 || y === 61 ? 'a' : null));
  p.hline(102, 104, 53, 'b');
  p.rect(102, 55, 3, 6, (x, y) => (y === 60 ? 'n' : x === 104 && y < 58 ? 'p' : 'o'));
  p.vline(103, 57, 59, 'p');
  p.set(103, frame === 2 ? 57 : 58, 's');
  p.set(103, 52, 'b');

  vignette(p, 1.1, 84, 40);
  return p;
}

// The keep gate at night, from the causeway: torches either side of the arch, the doors barred,
// mist coming off the mere over the stones.
function gate(frame) {
  const p = new Pic('a');
  sky(p, 0, 18, 'a{{', {});
  stars(p, { x: 0, y: 0, w: W, h: 14 }, { count: 14, seed: 111 });
  masonry(p, { x: 0, y: 12, w: W, h: 60 }, { base: 1.2, course: 5, block: 10, seed: 112 });
  for (let x = 2; x < W; x += 12) p.rect(x, 7, 7, 5, (xx, yy) => flat(RAMP.stone, yy === 7 ? 1.6 : 1));
  // gate towers either side, standing out a little
  for (const tx of [20, 120]) {
    masonry(p, { x: tx, y: 4, w: 20, h: 68 }, { base: 1.6, course: 5, block: 7, seed: 113 + tx, lit: (x) => (x < tx + 4 ? 0.5 : x > tx + 16 ? -0.6 : 0) });
    for (let x = tx; x < tx + 20; x += 7) p.rect(x, 0, 4, 4, (xx, yy) => flat(RAMP.stone, yy === 0 ? 1.8 : 1.2));
    p.rect(tx + 9, 26, 2, 6, 'a');
  }

  // the arch and the doors
  const outer = arch(80, 24, 22, 72);
  const doors = arch(80, 20, 26, 72);
  p.each((x, y) => (outer(x, y) && !doors(x, y) ? flat(RAMP.stone, 2.4 - (x > 80 ? 1 : 0)) : null), { x: 54, y: 20, w: 52, h: 53 });
  planks(p, { x: 60, y: 26, w: 41, h: 46 }, { width: 5, base: 0.8, vertical: true, seed: 114, inside: doors });
  for (const by of [38, 52, 64]) {
    p.each((x, y) => (doors(x, y) ? 'b' : null), { x: 60, y: by, w: 41, h: 2 });
    for (let x = 62; x < 100; x += 5) p.set(x, by, 'e');
    // the band's top edge catches the torch on its own side
    p.each((x, y) => (doors(x, y) && (x < 68 || x > 92) ? 'd' : null), { x: 60, y: by, w: 41, h: 1 });
  }
  // iron ring pulls either side of the join
  for (const rx of [76, 84]) {
    p.set(rx, 50, 'd'); p.set(rx - 1, 51, 'c'); p.set(rx + 1, 51, 'c'); p.set(rx, 52, 'b');
  }
  p.vline(80, 26, 71, 'a');
  p.rect(77, 46, 7, 3, 'c');
  p.hline(77, 83, 46, 'd');

  // the causeway stones
  p.each((x, y) => {
    const t = (y - 72) / 18;
    const row = Math.floor(t * 5 + t * t * 2);
    const col = Math.floor((x - 80) / (4 + t * 9) + row * 0.5);
    const edge = ((((x - 80) / (4 + t * 9) + row * 0.5) % 1) + 1) % 1 < 0.12;
    return flat(RAMP.stone, edge ? 0.4 : 1.3 + (hash(col, row, 115) - 0.5) * 0.9 + t * 0.3);
  }, { x: 0, y: 72, w: W, h: 18 });

  // the torches and their light
  const torches = [[50, 40], [110, 40]];
  for (const [x, y] of torches) p.light(glow(x, y, 30, 2.8, 1.1), warmed);
  mist(p, { x: 0, y: 64, w: W, h: 26 }, { frame, strength: 1, seed: 116 });
  for (const [x, y] of torches) torch(p, x, y, (frame + (x > 80 ? 2 : 0)) % 4);

  vignette(p, 0.9, 80, 46);
  return p;
}

export default [
  { name: 'wardstone', paint: wardstone, frames: 4, durations: [260, 200, 320, 200] },
  { name: 'tower', paint: tower, frames: 4, durations: [120, 110, 130, 110] },
  { name: 'courtyard', paint: courtyard, frames: 4, durations: [220, 220, 220, 220] },
  { name: 'chapel', paint: chapel, frames: 4, durations: [140, 120, 140, 120] },
  { name: 'vault', paint: vault, frames: 4, durations: [300, 260, 300, 260] },
  { name: 'undercroft', paint: undercroft, frames: 4, durations: [320, 320, 320, 320] },
  { name: 'gallery', paint: gallery, frames: 4, durations: [260, 200, 260, 200] },
  { name: 'gatehouse', paint: gatehouse, frames: 4, durations: [320, 320, 320, 320] },
  { name: 'gate', paint: gate, frames: 4, durations: [110, 100, 120, 100] },
];
