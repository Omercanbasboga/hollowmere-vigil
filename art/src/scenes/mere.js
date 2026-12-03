import {
  Pic, W, H, RAMP, hash, noise, flat, glow, masonry, rock, planks, water, flame, motes, mist,
  vignette, warmed, shift, sky, smoke, reeds, arch, shaft, bayer,
} from '../scene-kit.js';

// The keep on its rise, as seen from the mere or the village: a squat keep, a bell tower and a
// curtain wall, all near-black against the sky, with one lit window. `s` scales it down for distance.
function keepSilhouette(p, x, base, s = 1, { window = true, ramp = 'a{' } = {}) {
  const S = (n) => Math.round(n * s);
  const fill = (xx, yy) => flat(ramp, hash(xx >> 1, yy >> 1, 201) < 0.25 ? 1 : 0);
  // the rock it stands on
  p.poly([[x - S(34), base], [x - S(22), base - S(8)], [x + S(26), base - S(9)], [x + S(40), base]], fill);
  // curtain wall with merlons
  p.rect(x - S(26), base - S(20), S(56), S(12), fill);
  for (let k = x - S(26); k < x + S(30); k += Math.max(2, S(5))) p.rect(k, base - S(23), Math.max(1, S(3)), S(3), fill);
  // the keep
  p.rect(x - S(10), base - S(36), S(22), S(18), fill);
  // the bell tower and its roof
  p.rect(x + S(12), base - S(46), S(10), S(28), fill);
  p.poly([[x + S(11), base - S(46)], [x + S(17), base - S(54)], [x + S(23), base - S(46)]], fill);
  if (window) {
    p.rect(x + S(16), base - S(38), Math.max(1, S(2)), Math.max(2, S(3)), 'o');
    p.set(x + S(16), base - S(38), 'p');
    p.rect(x - S(4), base - S(30), Math.max(1, S(2)), Math.max(1, S(2)), 'n');
  }
}

// A cottage: stone or daub walls, a heavy thatch, one small window that may be lit.
function cottage(p, x, ground, w, h, { lit = false, seed = 1, roof = 8 } = {}) {
  masonry(p, { x, y: ground - h, w, h }, { base: 1.1, course: 3, block: 5, seed });
  p.poly([[x - 3, ground - h + 1], [x + w / 2, ground - h - roof], [x + w + 3, ground - h + 1]], (xx, yy) => {
    const streak = hash(xx, 0, seed) < 0.3 ? -0.6 : 0;
    return flat('a[]', (xx < x + w / 2 ? 1.4 : 0.8) + streak - (yy > ground - h - 1 ? 0.8 : 0));
  });
  const wx = x + Math.floor(w * 0.6);
  p.rect(wx, ground - h + 3, 3, 3, lit ? 'o' : 'a');
  if (lit) p.set(wx, ground - h + 3, 'p');
  p.rect(x + 2, ground - 6, 3, 6, 'O');
}

// Dusk over the mere from the shore below the village: the causeway running out across the water
// to the keep on its rock, one window lit, the village at the near end. With `dawn` the same view
// at sunrise: the sun coming up over the far shore and the lamps out.
function causeway(frame, { dawn = false } = {}) {
  const p = new Pic('a');
  const SUN = { x: 66, y: 46 };
  if (dawn) {
    sky(p, 0, 50, '{}<>~~|', { bias: (x, y) => 0.6 - Math.hypot(x - SUN.x, (y - SUN.y) * 2) / 70 });
  } else {
    sky(p, 0, 50, '{{}}<>~', { bias: (x) => -Math.abs(x - 112) / 120 });
  }
  p.each((x, y, old) => (noise(x * 0.5, y * 4, 8, 202) > 0.64 ? shift(old, -1) : null), { x: 0, y: 8, w: W, h: 22 });
  // the far shore, a low line of fen
  const shore = (x) => 49 - Math.round(noise(x, 0, 14, 203) * 3);
  p.each((x, y) => (y >= shore(x) ? (dawn ? '}' : '{') : null), { x: 0, y: 45, w: W, h: 6 });
  if (dawn) {
    // the sun, half up over the far shore, in a ring of its own light
    const up = (x, y) => y < shore(x);
    p.ellipse(SUN.x, SUN.y, 12, 9, (x, y) => (up(x, y) && bayer(x, y) < 0.5 ? '|' : null));
    p.ellipse(SUN.x, SUN.y, 7, 6, (x, y) => (up(x, y) ? '|' : null));
    p.ellipse(SUN.x, SUN.y, 5, 4, (x, y) => (up(x, y) ? 's' : null));
  }

  // the mere, taking the sky's colour near the horizon
  water(p, { x: 0, y: 51, w: W, h: 39 }, dawn ? {
    frame, ramp: 'akl<>', base: 1.4, density: 0.14, seed: 204,
    lit: (x, y) => Math.max(-0.2, 1.4 - Math.hypot((x - SUN.x) / 50, (y - 51) / 20)),
    reflect: [{ x: SUN.x, top: 52, bottom: 80, colours: '|~>', width: 3 }],
  } : {
    frame, ramp: 'akl<', base: 1.2, density: 0.14, seed: 204,
    lit: (x, y) => (y < 58 ? 0.6 - Math.abs(x - 112) / 200 : -0.2),
    reflect: [{ x: 127, top: 52, bottom: 78, colours: 'onmm', width: 1 }, { x: 34, top: 66, bottom: 84, colours: 'nmm', width: 1 }],
  });

  if (dawn) {
    // the sun's road breaking up: a different few glints each frame
    for (let k = 0; k < 5; k++) {
      const gy = 54 + Math.floor(hash(k, frame, 214) * 22);
      const gx = SUN.x + Math.round((hash(k, frame + 9, 214) - 0.5) * (6 + (gy - 54) * 0.6));
      p.hline(gx, gx + 1, gy, '|');
    }
  } else {
    // the lit window's light breaking up on the water: three glints that wander down the streak
    for (let k = 0; k < 3; k++) {
      const gy = 55 + ((k * 8 + frame * 3) % 22);
      const gx = 127 + Math.round(Math.sin(gy * 0.7 + k) * (1 + (gy - 55) / 10));
      p.set(gx, gy, 'p');
      p.set(gx + (k % 2 ? -1 : 1), gy, 'o');
    }
  }

  // the keep on its rock
  keepSilhouette(p, 112, 52, 0.85, { window: !dawn });
  // the causeway: a long low wall of stones running from the near shore to the keep
  for (let x = 0; x < 100; x++) {
    const t = x / 100;
    const top = Math.round(66 - t * 13);
    const thick = Math.round(5 - t * 3);
    for (let y = top; y < top + thick; y++) p.set(x, y, flat(RAMP.stone, y === top ? 4 - t * 1.5 : 2.6 - t + (hash(x >> 1, y, 205) < 0.3 ? -0.8 : 0)));
    p.set(x, top + thick, (hash(x, 1, 206) < 0.5 ? 'k' : 'a'));
    // arches under the road for the water
    if ((x % 14) < 4 && t < 0.8) p.set(x, top + thick - 1, 'a');
  }

  // the village at the near end, on the left
  const ground = 70;
  p.rect(0, ground - 1, 44, 21, 'a');
  cottage(p, 2, ground, 14, 8, { lit: !dawn, seed: 207 });
  cottage(p, 22, ground - 2, 12, 7, { seed: 208, roof: 6 });
  cottage(p, 33, ground + 1, 10, 6, { lit: !dawn, seed: 209, roof: 5 });
  if (!dawn) p.light(glow(34, 72, 12, 1.6), warmed, { x: 20, y: 60, w: 30, h: 24 });
  smoke(p, 8, 52, frame, { rise: 14, lean: 8, ramp: '{}' });

  // mist on the water near the causeway, thicker in the morning
  mist(p, { x: 0, y: 54, w: W, h: 16 }, { frame, strength: dawn ? 1.1 : 0.9, seed: 210, wavelength: 50 });
  // reeds on the near shore
  reeds(p, 44, 159, (x) => 89 - Math.round(noise(x, 0, 10, 211) * 3), { height: 10, seed: 212, ramp: 'a', dark: true, thin: 0.55 });
  reeds(p, 0, 159, 90, { height: 6, seed: 213, ramp: 'a', dark: true, thin: 0.3 });

  if (dawn) vignette(p, 0.45, SUN.x, 46);
  else vignette(p, 0.6, 112, 40);
  return p;
}

// The market at the foot of the causeway, packing up early: stalls under their awnings,
// an eel stall with its catch hanging, the keep high above on the right.
function village(frame) {
  const p = new Pic('a');
  sky(p, 0, 40, '{}}<>', { bias: (x) => -Math.abs(x - 120) / 140 });
  keepSilhouette(p, 124, 36, 0.62, { ramp: 'a{' });
  p.rect(100, 36, 60, 8, (x, y) => flat('a{', hash(x >> 1, y >> 1, 221) < 0.2 ? 1 : 0));

  // the houses behind the market
  const ground = 66;
  p.rect(0, 40, W, 30, 'a');
  cottage(p, 4, 58, 24, 18, { lit: true, seed: 222, roof: 12 });
  cottage(p, 34, 56, 20, 14, { seed: 223, roof: 10 });
  cottage(p, 94, 60, 22, 16, { lit: true, seed: 224, roof: 11 });
  cottage(p, 124, 60, 30, 14, { seed: 225, roof: 9 });
  smoke(p, 16, 32, frame, { rise: 16, lean: 9, ramp: '}<' });
  smoke(p, 104, 38, (frame + 2) % 4, { rise: 14, lean: -8, ramp: '}<', seed: 19 });

  // the street, cobbled and wet
  p.each((x, y) => {
    const t = (y - ground) / (H - ground);
    const row = Math.floor(t * 7);
    const col = Math.floor(x / (3 + t * 4) + row * 0.5);
    const edge = (x / (3 + t * 4) + row * 0.5) % 1 < 0.2 || (t * 7) % 1 < 0.15;
    return flat(RAMP.stone, edge ? 0.3 : 1 + (hash(col, row, 226) - 0.5) * 0.8);
  }, { x: 0, y: 58, w: W, h: 32 });
  p.hline(0, W - 1, 58, 'b');

  // stalls: trestles under striped awnings
  const stall = (x, w, stripes, goods) => {
    p.poly([[x - 2, 44], [x + w + 2, 44], [x + w + 4, 50], [x - 4, 50]], (xx, yy) => (Math.floor((xx - x) / 3) % 2 ? stripes[0] : stripes[1]));
    p.hline(x - 4, x + w + 4, 50, 'a');
    p.vline(x - 3, 50, 68, 'P');
    p.vline(x + w + 3, 50, 68, 'O');
    p.rect(x - 3, 60, w + 7, 2, 'Q');
    p.rect(x - 3, 62, w + 7, 2, 'P');
    goods(x, w);
  };
  stall(56, 26, 'xP', (x, w) => {
    // eels hanging from the awning bar
    for (let k = 0; k < 7; k++) {
      const ex = x + 1 + k * 4;
      const len = 6 + Math.floor(hash(k, 1, 227) * 4);
      for (let j = 0; j < len; j++) p.set(ex + (j > len * 0.6 ? (k % 2 ? 1 : -1) : 0), 51 + j, j === 0 ? 'b' : 'l');
    }
    p.ellipse(x + 6, 59, 4, 1.5, 'z');
    p.ellipse(x + 18, 59, 4, 1.5, 'l');
  });
  stall(88, 20, 'lz', (x) => {
    for (let k = 0; k < 4; k++) p.ellipse(x + 2 + k * 5, 58.5, 2, 1.5, (xx, yy) => (yy < 58 ? 'Q' : 'P'));
  });
  // the lantern on the eel stall
  p.light(glow(70, 54, 26, 2.4, 0.9), warmed, { x: 40, y: 30, w: 64, h: 50 });
  p.rect(68, 52, 4, 4, 'a');
  p.rect(69, 53, 2, 2, frame % 2 ? 'p' : 'o');
  p.set(69, 53, frame === 2 ? 's' : 'p');

  // a puddle in the street holding the sky and the lantern
  p.ellipse(68, 80, 11, 2.4, (x, y) => (y < 79 ? '{' : 'a'));
  for (let y = 79; y <= 82; y++) {
    if ((y + frame) % 3 === 0) continue;
    const off = Math.round(Math.sin(y * 2.1 + frame * 1.6));
    p.hline(69 + off, 71 + off - (y > 80 ? 1 : 0), y, y < 81 ? 'o' : 'n');
  }

  // a shutter coming down, a handcart left in the street
  p.rect(132, 52, 10, 8, 'P');
  for (let y = 52; y < 60; y += 2) p.hline(132, 141, y, 'O');
  p.rect(18, 72, 18, 5, 'P');
  p.hline(18, 35, 72, 'Q');
  p.ellipse(22, 78, 3, 3, (x, y) => (x === 22 || y === 78 ? 'Q' : 'O'));
  p.line(36, 72, 44, 68, 'P');

  vignette(p, 0.8, 76, 44);
  return p;
}

// The village well at dusk with half the village round it: the stone ring, its frame and bucket,
// a lantern hung on the post, the houses beyond.
function well(frame) {
  const p = new Pic('a');
  sky(p, 0, 34, '{}}<>', { bias: (x) => -Math.abs(x - 50) / 150 });
  cottage(p, 2, 54, 30, 18, { lit: true, seed: 231, roof: 12 });
  cottage(p, 40, 50, 22, 12, { seed: 232, roof: 9 });
  cottage(p, 104, 54, 26, 18, { lit: true, seed: 233, roof: 12 });
  cottage(p, 134, 52, 24, 14, { seed: 234, roof: 10 });
  p.rect(62, 38, 42, 12, (x, y) => flat('a{', hash(x >> 1, y, 235) < 0.15 ? 1 : 0));
  p.each((x, y) => {
    const t = (y - 54) / 36;
    const col = Math.floor((x - 80) / (5 + t * 10) + Math.floor(t * 6) * 0.5);
    const edge = (((x - 80) / (5 + t * 10) + Math.floor(t * 6) * 0.5) % 1 + 1) % 1 < 0.14 || (t * 6) % 1 < 0.12;
    return flat(RAMP.stone, edge ? 0.3 : 1.1 + (hash(col, Math.floor(t * 6), 236) - 0.5) * 0.8);
  }, { x: 0, y: 54, w: W, h: 36 });
  p.hline(0, W - 1, 54, 'b');

  // the well: a round stone ring, the near half lit
  const cx = 80;
  p.ellipse(cx, 60, 20, 5, (x, y) => (y < 60 ? 'a' : null));
  p.rect(cx - 20, 60, 41, 14, (x, y) => {
    const col = Math.floor((Math.asin(Math.max(-1, Math.min(1, (x - cx) / 20.5))) / Math.PI) * 14 + ((y - 60) >> 2) * 0.5);
    const edge = ((y - 60) % 4 === 0) || Math.abs(((Math.asin(Math.max(-1, Math.min(1, (x - cx) / 20.5))) / Math.PI) * 14 + ((y - 60) >> 2) * 0.5) % 1) < 0.12;
    return flat(RAMP.stone, edge ? 0.6 : 1.8 - (x - cx) / 30 + (hash(col, y >> 2, 237) - 0.5) * 0.7);
  });
  p.ellipse(cx, 74, 20.5, 4, (x, y) => (y >= 74 ? flat(RAMP.stone, 1.4 - (x - cx) / 30) : null));
  p.ellipse(cx, 60, 20.5, 5, (x, y, old) => {
    const d = ((x + 0.5 - cx) / 20.5) ** 2 + ((y + 0.5 - 60) / 5) ** 2;
    return d > 0.6 ? (y < 60 ? 'e' : 'd') : old;
  });
  // the frame, windlass and bucket
  p.rect(cx - 17, 30, 3, 32, 'P');
  p.rect(cx + 15, 30, 3, 32, 'O');
  p.vline(cx - 17, 30, 61, 'Q');
  p.rect(cx - 19, 28, 39, 3, 'P');
  p.hline(cx - 19, cx + 19, 28, 'Q');
  // the windlass drum, rope wound round it in slanting turns, a crank on the right
  p.rect(cx - 7, 33, 15, 6, (x, y) => {
    if (y === 33 || y === 38) return 'O';
    const turn = (x * 2 + y) % 4;
    return turn === 0 ? 'P' : y === 34 ? 'r' : y < 37 ? 'q' : 'P';
  });
  p.vline(cx - 8, 33, 38, 'Q');
  p.vline(cx + 8, 33, 38, 'O');
  p.hline(cx + 9, cx + 11, 35, 'b');
  p.vline(cx + 11, 36, 40, 'c');
  p.set(cx + 11, 40, 'd');
  // the rope down to the bucket
  p.vline(cx, 39, 46, 'q');
  p.set(cx, 41, 'r');
  // the bucket: staves, two iron hoops, lit from the lantern side
  p.rect(cx - 3, 47, 7, 6, (x) => (x === cx - 3 ? 'Q' : x === cx + 3 ? 'O' : 'P'));
  p.hline(cx - 3, cx + 3, 47, 'r');
  for (const y of [49, 51]) p.hline(cx - 3, cx + 3, y, 'c');
  p.set(cx - 3, 49, 'e');
  p.set(cx - 3, 51, 'd');
  p.line(cx - 3, 47, cx, 44, 'b');
  p.line(cx + 3, 47, cx, 44, 'b');
  // the right-hand post's inner edge takes the lantern too
  p.vline(cx + 15, 30, 61, 'P');

  // the lantern on the post and its light
  p.light(glow(cx - 22, 40, 44, 2.8, 0.9), warmed);
  const lx = cx - 24 + (frame === 1 ? 1 : frame === 3 ? -1 : 0);
  p.hline(cx - 22, cx - 18, 33, 'a');
  p.set(lx + 2, 34, 'a');
  p.set(lx + 2, 35, 'b');
  p.rect(lx, 36, 4, 5, 'a');
  p.rect(lx + 1, 37, 2, 3, 'o');
  p.set(lx + 1, 37, frame % 2 ? 's' : 'p');
  p.set(lx + 2, 38, 'oopo'[frame]);
  p.set(lx + 1, 39, 'onoo'[frame]);

  // the crowd, heads and shoulders along the bottom edge
  for (let k = 0; k < 9; k++) {
    const hx = 6 + k * 18 + Math.floor(hash(k, 1, 238) * 8);
    if (Math.abs(hx - cx) < 26) continue;
    const top = 74 + Math.floor(hash(k, 2, 238) * 6);
    p.ellipse(hx, top + 3, 3.2, 3.6, 'a');
    p.ellipse(hx, top + 14, 8, 8, 'a');
    p.set(hx - 2, top + 1, hx < cx ? 'B' : 'b');
  }

  vignette(p, 0.8, 80, 50);
  return p;
}

// Mother Agathe's hut: a peat fire on the hearth, a net hung to mend, her stool, and the door
// open on the reeds and the dusk.
function hut(frame) {
  const p = new Pic('a');
  // daub walls on a timber frame, smooth but for a few short cracks in the daub
  p.each(() => 'B', { x: 0, y: 0, w: W, h: 70 });
  for (let k = 0; k < 26; k++) {
    const x = Math.floor(hash(k, 1, 241) * W);
    const y = 14 + Math.floor(hash(k, 2, 241) * 54);
    p.hline(x, x + 2 + Math.floor(hash(k, 3, 241) * 3), y, 'a');
  }
  for (const x of [0, 50, 108, 156]) p.rect(x, 0, 4, 70, (xx) => (xx === x ? 'P' : 'O'));
  p.rect(0, 10, W, 3, 'O');
  p.hline(0, W - 1, 10, 'P');
  // earth floor
  p.each((x, y) => flat('OP', 0.5 + (noise(x, y * 2, 6, 242) - 0.5) * 0.9 + (y - 70) / 40), { x: 0, y: 70, w: W, h: 20 });

  // the open door with dusk outside
  const door = { x: 116, y: 22, w: 26, h: 48 };
  sky(p, door.y, door.y + 26, '{}<>', { x0: door.x, x1: door.x + door.w - 1 });
  water(p, { x: door.x, y: door.y + 27, w: door.w, h: 21 }, { frame, ramp: 'akl<', base: 1, seed: 243, density: 0.2 });
  reeds(p, door.x, door.x + door.w - 1, door.y + door.h - 1, { height: 22, seed: 244, ramp: 'a', dark: true, thin: 0.3, sway: frame % 2 ? 1 : 0 });
  p.rect(door.x - 3, door.y - 3, 3, door.h + 3, 'P');
  p.rect(door.x + door.w, door.y - 3, 3, door.h + 3, 'O');
  p.rect(door.x - 3, door.y - 3, door.w + 6, 3, 'P');
  p.hline(door.x - 3, door.x + door.w + 2, door.y - 3, 'Q');

  // a net hung on the wall to mend: a coarse mesh sagging from its pegs, floats along the foot
  for (let x = 6; x < 46; x++) {
    const sag = Math.sin(((x - 6) / 39) * Math.PI) * 6;
    for (let y = 17; y < 48; y++) {
      const yy = y - sag;
      if (yy < 17 || yy > 42) continue;
      const a = (x + Math.floor(yy)) % 7;
      const b = (x - Math.floor(yy) + 140) % 7;
      if (a === 0 || b === 0) p.set(x, y, a === 0 && b === 0 ? 'Q' : 'P');
    }
    if (x % 6 === 2) p.rect(x, Math.round(43 + sag), 2, 2, (xx, yy) => (yy === Math.round(43 + sag) ? 'Q' : 'P'));
  }
  p.hline(6, 45, 16, 'P');
  for (const x of [6, 25, 45]) p.set(x, 16, 'Q');

  // the hearth: a stone kerb, the peat fire, a pot on a chain
  const fx = 76;
  p.rect(60, 66, 34, 6, (x, y) => flat(RAMP.stone, y === 66 ? 2 : 1 + (hash(x >> 2, y, 245) - 0.5)));
  p.rect(66, 63, 22, 4, (x) => (x % 4 === 0 ? 'O' : 'P'));
  p.vline(fx, 13, 40, 'b');
  p.ellipse(fx, 44, 6, 4, (x, y) => (y < 43 ? 'c' : 'a'));
  p.hline(fx - 6, fx + 6, 41, 'd');

  // firelight over everything, then the fire itself
  // firelight in clean bands, dithered only along a narrow seam between them
  const fire = glow(fx, 60, 84, 2.3, 0.75);
  p.each((x, y, old) => {
    const a = fire(x, y);
    if (a <= 0) return null;
    const n = Math.floor(a) + (Math.min(1, Math.max(0, (a % 1 - 0.44) / 0.12)) > bayer(x, y) ? 1 : 0);
    return n ? warmed(old, n) : null;
  });
  flame(p, fx - 4, 63, 12, frame, { wide: 1 });
  flame(p, fx + 3, 63, 9, (frame + 2) % 4, { wide: 0.9 });
  motes(p, fx, 52, { count: 4, spread: 10, rise: 12, frame, seed: 246 });

  // her stool and a brick warming by the fire
  p.rect(98, 70, 12, 2, 'Q');
  p.vline(99, 72, 79, 'P');
  p.vline(108, 72, 79, 'P');
  p.rect(90, 74, 5, 3, 'n');
  p.hline(90, 94, 74, 'o');

  vignette(p, 0.9, 80, 52);
  return p;
}

// An upright cask: staves running up, two iron hoops, the belly lit from the left.
function cask(p, x0, y0, w, h, light = 0) {
  const cx = x0 + w / 2;
  for (let y = y0; y < y0 + h; y++) {
    const bulge = 1 + Math.sin(((y - y0) / h) * Math.PI) * 1.5; // wider in the middle
    for (let x = Math.round(x0 - bulge + 1.5); x <= Math.round(x0 + w + bulge - 2.5); x++) {
      const u = (x - cx) / (w / 2 + bulge);
      let v = 1.3 - u * 0.9 + light - Math.abs(u) ** 3 * 0.8;
      if (((x - x0 + 40) % 4) === 0) v -= 0.6;
      p.set(x, y, flat(RAMP.wood, v));
    }
  }
  for (const t of [0.18, 0.8]) {
    const y = Math.round(y0 + h * t);
    for (let x = x0 - 1; x <= x0 + w; x++) if (p.get(x, y) !== 'a') p.set(x, y, x < cx ? 'd' : 'b');
  }
  p.hline(x0, x0 + w - 1, y0, 'O');
}

// A crate of rough boards with a brace across its face.
function crate(p, x0, y0, w, h, seed, light = 0) {
  planks(p, { x: x0, y: y0, w, h }, { width: 4, base: 1 + light, seed });
  p.line(x0 + 1, y0 + h - 2, x0 + w - 2, y0 + 1, 'P');
  p.line(x0 + 1, y0 + h - 1, x0 + w - 2, y0 + 2, 'O');
  p.rect(x0, y0, w, 2, 'P');
  p.hline(x0, x0 + w - 1, y0, 'Q');
  p.rect(x0, y0 + h - 2, w, 2, 'O');
  p.vline(x0, y0, y0 + h - 1, 'O');
  p.vline(x0 + w - 1, y0, y0 + h - 1, 'a');
}

// The way into the Reeve's house: the low passage comes up behind his wine racks into a vaulted
// cellar of casks and crates, and through the arch at the far side his study, lit by one candle
// on a desk with a ledger on it.
function cellar(frame) {
  const p = new Pic('a');
  masonry(p, { x: 0, y: 0, w: W, h: 76 }, { base: 1, course: 5, block: 10, seed: 251 });
  masonry(p, { x: 0, y: 76, w: W, h: 14 }, { base: 0.9, course: 4, block: 15, seed: 252 });
  // the vault closes in overhead
  p.each((x, y) => (((x - 80) / 92) ** 2 + ((y - 70) / 72) ** 2 > 1 ? 'a' : null), { x: 0, y: 0, w: W, h: 70 });
  p.each((x, y) => {
    const e = ((x - 80) / 92) ** 2 + ((y - 70) / 72) ** 2;
    return e > 0.9 && e <= 1 ? 'b' : null;
  }, { x: 0, y: 0, w: W, h: 70 });

  // the study beyond the arch
  const door = arch(80, 15, 22, 76);
  const study = { x: 65, y: 22, w: 30, h: 55 };
  masonry(p, study, { ramp: 'aBB1', base: 1.7, course: 5, block: 11, seed: 253, inside: door });
  planks(p, { x: 65, y: 68, w: 30, h: 9 }, { width: 2, base: 0.8, seed: 254, inside: door });
  // the desk, the ledger and the candle
  p.rect(68, 56, 24, 2, 'Q');
  p.rect(70, 58, 2, 10, 'O');
  p.rect(88, 58, 2, 10, 'O');
  p.rect(73, 54, 9, 2, 'P');
  p.hline(73, 81, 54, 'O');
  p.rect(74, 53, 7, 1, 'q');
  p.set(77, 53, 'r');
  p.rect(86, 49, 2, 7, 'r');
  p.set(86, 49, 's');
  // a chair back, empty: he has gone to see to the fire
  p.rect(68, 46, 2, 22, 'O');
  p.rect(68, 46, 5, 2, 'P');
  p.light(glow(87, 46, 30, 3, 0.9), warmed, study);
  flame(p, 87, 48, 5, frame, { wide: 0.7 });
  // the arch: a ring of dressed voussoirs
  const ring = arch(80, 19, 18, 76);
  p.each((x, y) => {
    if (!ring(x, y) || door(x, y)) return null;
    const a = Math.atan2(y + 0.5 - 37, x + 0.5 - 80);
    const block = Math.floor((a + Math.PI) / 0.32);
    const joint = ((a + Math.PI) / 0.32) % 1 < 0.14 && y < 38;
    return joint ? 'a' : flat(RAMP.stone, 2.2 + (hash(block, 1, 256) - 0.5) * 0.8 + (x < 80 ? 0.3 : -0.3));
  }, { x: 60, y: 17, w: 41, h: 60 });
  // the candle's light out through the arch and across the cellar floor
  shaft(p, [[66, 76], [95, 76], [112, 90], [48, 90]], 1.2, warmed);
  shaft(p, [[71, 76], [90, 76], [100, 90], [60, 90]], 0.9, warmed);

  // wine racks on the left wall: shelves of bottle ends, the passage comes up behind them
  const rackX = [6, 44];
  p.rect(rackX[0], 18, rackX[1] - rackX[0], 42, 'a');
  for (const y of [18, 28, 38, 48, 58]) {
    p.rect(rackX[0], y, rackX[1] - rackX[0], 2, 'P');
    p.hline(rackX[0], rackX[1] - 1, y, 'Q');
  }
  for (const x of [rackX[0], 25, rackX[1] - 2]) p.rect(x, 18, 2, 42, 'O');
  for (let y = 21; y < 58; y += 10) {
    for (let x = rackX[0] + 3; x < rackX[1] - 3; x += 4) {
      if (x >= 24 && x <= 27) continue;
      if (hash(x, y, 257) < 0.15) continue; // an empty slot
      p.rect(x, y + 1, 3, 3, 'g');
      p.rect(x, y + 4, 3, 2, 'g');
      p.set(x + 1, y + 2, 'h');
      p.set(x + 2, y + 1, 'i');
      p.set(x + 1, y + 1, 'a');
      p.set(x + 1, y + 3, 'a');
    }
  }

  // two casks in front of the racks, three crates stacked on the right
  cask(p, 5, 60, 14, 26, 0.2);
  cask(p, 24, 62, 14, 25, 0.5);
  crate(p, 116, 68, 21, 20, 258, 0.3);
  crate(p, 137, 64, 21, 24, 259, -0.1);
  crate(p, 123, 50, 19, 18, 260, 0.1);

  // a candle in a sconce on the wall either side of the arch
  for (const [i, sx] of [[0, 52], [1, 108]]) {
    p.rect(sx - 2, 40, 5, 1, 'O');
    p.vline(sx, 41, 43, 'O');
    p.rect(sx, 37, 1, 3, 'r');
    p.set(sx, 37, 's');
    p.light(glow(sx, 38, 18, 3, 0.85), warmed, { x: sx - 19, y: 20, w: 39, h: 36 });
    flame(p, sx, 36, 4, (frame + i * 2) % 4, { wide: 0.6 });
  }

  vignette(p, 1, 80, 50);
  return p;
}

// Dawn at the old fen landing at the far end of the causeway: a low pale sun, flat water,
// reeds close on both sides, the landing stage going out.
function fen(frame) {
  const p = new Pic('a');
  sky(p, 0, 46, 'c<>>~|', { bias: (x, y) => -Math.hypot(x - 52, (y - 44) * 2) / 90 });
  // the sun, just up
  p.ellipse(52, 42, 6, 6, (x, y) => (y < 45 ? ((x - 52) ** 2 + (y - 42) ** 2 < 14 ? '|' : '~') : null));
  // far shore and the causeway with the keep, small
  p.each((x, y) => (y >= 45 - Math.round(noise(x, 0, 10, 261) * 2) ? 'c' : null), { x: 0, y: 42, w: W, h: 5 });
  keepSilhouette(p, 132, 46, 0.4, { ramp: 'cd', window: false });
  p.rect(70, 44, 50, 2, 'c');

  // still water, the sun lying on it
  water(p, { x: 0, y: 46, w: W, h: 44 }, {
    frame, ramp: 'bcd<>', base: 1.4, seed: 262, density: 0.16,
    lit: (x, y) => 1.2 - Math.abs(x - 52) / 50 - (y - 46) / 50,
    reflect: [{ x: 51, top: 47, bottom: 72, colours: '|~>', width: 3 }],
  });
  mist(p, { x: 0, y: 44, w: W, h: 14 }, { frame, strength: 1, seed: 263, wavelength: 60 });
  // bright glints on the sun's road, a different few each frame
  for (let k = 0; k < 5; k++) {
    const gy = 50 + Math.floor(hash(k, frame, 268) * 20);
    const gx = 51 + Math.round((hash(k, frame + 9, 268) - 0.5) * (6 + (gy - 50) * 0.6));
    p.hline(gx, gx + 1, gy, '|');
  }

  // the landing stage
  p.poly([[84, 66], [100, 66], [126, 90], [92, 90]], (x, y) => {
    const row = Math.floor(Math.sqrt((y - 66) / 24) * 8);
    return (Math.sqrt((y - 66) / 24) * 8) % 1 < 0.2 ? 'O' : flat('OPQ', 1.6 + (hash(row, 1, 264) - 0.5) * 0.6);
  });
  for (const [x, y, h] of [[85, 65, 4], [99, 65, 4], [92, 76, 8], [124, 84, 8]]) p.rect(x, y - h, 2, h + 3, 'O');

  // reeds crowding in from both sides, swaying a pixel
  const sway = [0, 1, 0, -1][frame];
  reeds(p, 0, 50, (x) => 90 - x * 0.2, { height: 34, seed: 265, sway, ramp: 'h[]', thin: 0.2 });
  reeds(p, 128, 159, (x) => 82 + (x - 128) * 0.25, { height: 30, seed: 266, sway, ramp: 'h[]', thin: 0.25 });
  reeds(p, 0, 159, 90, { height: 8, seed: 267, sway, ramp: 'g', dark: true, thin: 0.5 });

  vignette(p, 0.5, 60, 44);
  return p;
}

export default [
  { name: 'causeway', paint: causeway, frames: 4, durations: [240, 240, 240, 240] },
  { name: 'causeway-dawn', paint: (f) => causeway(f, { dawn: true }), frames: 4, durations: [240, 240, 240, 240] },
  { name: 'village', paint: village, frames: 4, durations: [200, 160, 220, 160] },
  { name: 'well', paint: well, frames: 4, durations: [160, 140, 180, 140] },
  { name: 'hut', paint: hut, frames: 4, durations: [110, 100, 120, 100] },
  { name: 'cellar', paint: cellar, frames: 4, durations: [140, 120, 140, 120] },
  { name: 'fen', paint: fen, frames: 4, durations: [300, 300, 300, 300] },
];
