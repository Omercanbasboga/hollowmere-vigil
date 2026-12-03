import {
  Pic, W, H, RAMP, hash, noise, flat, glow, masonry, rock, planks, water, flame, motes,
  room, perspectiveMasonry, vignette, warmed, shift, arch, sky, stars, dust, bayer,
} from '../scene-kit.js';

// Cuts the top corners of a room into a barrel roof.
function barrel(p, cx, cy, rx, ry) {
  p.each((x, y) => (((x - cx) / rx) ** 2 + ((y - cy) / ry) ** 2 > 1 ? 'a' : null), { x: 0, y: 0, w: W, h: Math.ceil(cy) });
}

// The Drowned Way: the old fisher tunnel under the causeway, flooded to the waist, the roof low,
// weed at the tide line, our lamp on the black water and the dark going on ahead.
function tunnel(frame) {
  const p = new Pic('a');
  const r = room({ x0: 64, y0: 30, x1: 96, y1: 58 });
  const level = 0.66;
  perspectiveMasonry(p, r, { base: 1.2, courses: 8, seed: 301, blocks: 2 });
  p.poly(r.ceiling, (x, y) => flat(RAMP.stone, 0.8 + ((1 / (1 - (y / 30) * 0.69)) * 2.2 % 1 < 0.12 ? -0.8 : 0) + (hash(x >> 2, y >> 1, 302) - 0.5) * 0.6));
  p.rect(64, 30, 33, 29, (x, y) => (arch(80, 13, 33, 58)(x, y) ? 'a' : flat(RAMP.stone, 0.8 + (hash(x >> 2, y >> 1, 306) - 0.5) * 0.6)));
  barrel(p, 80, 66, 86, 68);

  // weed and wet below the tide line on both walls
  p.each((x, y, old) => {
    if (x >= 64 && x <= 96) return null;
    const { t } = r.side(x, y);
    // weed hangs in strands of uneven length from a wet line, darker as it nears the water
    const len = 0.05 + hash(x, 0, 303) * 0.13;
    if (t > level - 0.2 && t < level - 0.2 + 0.012) return 'd';
    if (t > level - len && t < level) return hash(x, 7, 303) < 0.75 ? flat('ghi', (level - t) * 14 - 0.4 + hash(x >> 1, 1, 304) * 0.8) : shift(old, -1);
    if (t > level - 0.2 && t < level) return shift(old, -1);
    return null;
  });

  // the water, from wall to wall
  const near = Math.round(H * level);
  const far = Math.round(r.back.y0 + (r.back.y1 - r.back.y0) * level);
  const surface = (x, y) => {
    const u = x < 64 ? x / 64 : x > 96 ? (W - 1 - x) / (W - 1 - 96) : 1;
    return y >= Math.round(near + (far - near) * u);
  };
  water(p, { x: 0, y: far, w: W, h: H - far }, {
    frame, ramp: 'akl', base: 0.4, seed: 305, inside: surface, density: 0.14,
    lit: (x, y) => (y - far) / 60,
    reflect: [{ x: 72, top: far + 2, bottom: H, colours: 'nmm', width: 1 }],
  });

  // our lamp caught in the near water: bright dashes that slide along their rows each frame
  for (let k = 0; k < 9; k++) {
    const y = near + 4 + Math.floor(hash(k, 1, 307) * (H - near - 6));
    const x = 30 + Math.floor(hash(k, 2, 307) * 50) + ((frame * (k % 2 ? 2 : -2)) % 6);
    const len = 2 + Math.floor((y - near) / 8);
    p.hline(x, x + len, y, y > 80 ? 'o' : 'z');
    if (y > 80) p.set(x + len + 1, y, 'n');
  }
  // the last lamp bracket on the left wall, cold, its reflection the only light ahead
  p.rect(70, 44, 3, 2, 'c');
  p.set(71, 43, 'd');
  p.set(71, 46, 'n');
  for (let k = 0; k < 2; k++) {
    const gy = far + 3 + ((k * 7 + frame * 2) % 12);
    p.set(72 + ((gy + k) % 2), gy, 'o');
  }

  // the water stair going under, bottom left
  for (let s = 0; s < 3; s++) p.rect(0, 64 + s * 6, 16 - s * 5, 2, s === 0 ? 'd' : 'c');

  // our lamp, held low over the water on the left
  p.light(glow(54, 92, 86, 3, 0.8), warmed);
  vignette(p, 1, 80, 46);
  return p;
}

// The sluice: a round chamber at the end of the tunnel, a gate of black oak bound in iron
// twice a man's height, water coming through its seams in sheets into the black pool.
function sluice(frame) {
  const p = new Pic('a');
  rock(p, { x: 0, y: 0, w: W, h: H }, { base: 1.1, seed: 311, scale: 6, lit: (x) => -Math.abs(x - 80) / 70 });
  // the dressed stone frame the gate sits in
  masonry(p, { x: 42, y: 0, w: 76, h: 74 }, { base: 1.5, course: 5, block: 8, seed: 312, lit: (x) => (x < 80 ? 0.3 : -0.3) });

  // the gate
  const g = { x: 50, y: 4, w: 60, h: 68 };
  planks(p, g, { width: 6, base: 0.7, vertical: true, seed: 313 });
  for (const by of [12, 30, 48, 64]) {
    p.rect(g.x, by, g.w, 3, (x, y) => (y === by ? 'd' : 'b'));
    for (let x = g.x + 3; x < g.x + g.w; x += 6) p.set(x, by + 1, 'e');
  }
  p.rect(g.x - 2, g.y - 2, 2, g.h + 2, 'a');
  p.rect(g.x + g.w, g.y - 2, 2, g.h + 2, 'a');

  // water forcing through the seams and running down the face in sheets
  const sheets = [56, 62, 74, 92, 98, 104];
  for (const [k, sx] of sheets.entries()) {
    const start = 8 + Math.floor(hash(k, 1, 314) * 30);
    for (let y = start; y < g.y + g.h; y++) {
      const fall = (y - frame * 2 + k * 3 + 80) % 8; // two pixels down a frame, so four frames make one 8px cycle
      const spread = Math.min(3, Math.floor((y - start) / 12));
      for (let i = -1; i <= spread; i++) {
        const c = fall < 2 && i >= 0 && i < 2 ? 'f' : (i === -1 || i === spread) ? 'l' : 'z';
        if (i === -1 && hash(y, k, 315) < 0.5) continue;
        p.set(sx + i, y, c);
      }
    }
  }
  // a broad sheet over the bottom of the gate where the seams meet
  for (let x = g.x; x < g.x + g.w; x++) {
    for (let y = 66; y < 72; y++) {
      const v = (x * 3 + (y - frame * 2) * 7 + 800) % 8;
      if (hash(x, 1, 316) < 0.7) p.set(x, y, v < 2 ? 'f' : v < 4 ? 'z' : 'l');
    }
  }

  // the pool, foam at the foot of the gate
  water(p, { x: 0, y: 72, w: W, h: 18 }, { frame, ramp: 'akl', base: 0.6, seed: 317, density: 0.2, lit: (x) => 0.6 - Math.abs(x - 80) / 80 });
  // foam: a churned band along the gate's foot, piled highest where each sheet lands,
  // lit on top, with spray thrown up off the heaps
  for (let x = g.x - 6; x < g.x + g.w + 6; x++) {
    const heap = Math.max(...sheets.map((sx) => 4 - Math.abs(x - sx - 1) * 0.6), 1.2);
    const h = Math.max(1, Math.round(heap + Math.sin(x * 0.9 + frame * 1.7) * 0.8));
    for (let j = 0; j < h; j++) {
      const y = 73 - j;
      if (j === h - 1) p.set(x, y, (x + frame) % 3 ? 'f' : 'e');
      else p.set(x, y, j === 0 ? 'z' : 'e');
    }
    p.set(x, 74, hash(x, frame, 318) < 0.5 ? 'z' : 'l');
    if ((x + 2 * frame) % 4 === 0 && hash(x, 1, 319) < 0.6 && heap > 2) p.set(x, 73 - h - 1 - (frame % 2), 'e');
  }
  // foam trails drifting out across the pool
  for (let k = 0; k < 10; k++) {
    const y = 76 + Math.floor(hash(k, 1, 320) * 12);
    const x = 40 + Math.floor(hash(k, 2, 320) * 80) + (frame % 2);
    p.hline(x, x + 1 + Math.floor(hash(k, 3, 320) * 3), y, y < 82 ? 'z' : 'l');
  }

  p.light(glow(30, 96, 90, 2.6, 0.8), warmed);
  vignette(p, 1, 80, 40);
  return p;
}

// The Ash Choir's shrine: a long nave cut into the hill, pillars down both sides, the floor deep
// in ash, ember figures standing in the stalls, the choir-flame burning in the apse.
function shrine(frame) {
  const p = new Pic('a');
  const r = room({ x0: 64, y0: 22, x1: 96, y1: 58 });
  perspectiveMasonry(p, r, { base: 0.7, courses: 10, seed: 321, blocks: 2.4 });
  p.poly(r.ceiling, (x, y) => flat(RAMP.stone, 0.3 + (hash(x >> 2, y >> 1, 322) < 0.3 ? 0.6 : 0)));
  // the floor, deep in grey ash, rippled where people walked
  p.poly(r.floor, (x, y) => flat('bcdq', 1.4 + (noise(x * 0.6, y * 2, 4, 323) - 0.5) * 1.1 + (y - 58) / 50));
  // the apse: a round-headed recess with the altar
  masonry(p, { x: 64, y: 22, w: 33, h: 36 }, { base: 0.8, course: 3, block: 6, seed: 324 });
  const apse = arch(80, 10, 26, 58);
  p.each((x, y) => (apse(x, y) ? flat(RAMP.stone, 0.4 + (y - 26) / 40) : null), { x: 68, y: 24, w: 24, h: 35 });
  p.rect(73, 50, 15, 8, (x, y) => flat(RAMP.stone, y === 50 ? 2.6 : 1.6));
  // two shallow steps up to it, their edges catching the flame
  p.rect(70, 58, 21, 2, (x, y) => (y === 58 ? 'e' : 'c'));
  p.rect(67, 60, 27, 2, (x, y) => (y === 60 ? 'd' : 'b'));

  // pillars, walking back in pairs
  const sBack = (r.back.y1 - r.back.y0) / H;
  for (const z of [1.25, 1.7, 2.5]) {
    const s = 1 / z;
    const u = (1 - s) / (1 - sBack);
    const top = Math.round(r.back.y0 * u);
    const bottom = Math.round(H + (r.back.y1 - H) * u);
    const w = Math.max(2, Math.round(9 * s));
    for (const side of [-1, 1]) {
      const edge = side < 0 ? Math.round(r.back.x0 * u) + Math.round(6 * s) : Math.round(W - 1 - (W - 1 - r.back.x1) * u) - Math.round(6 * s) - w;
      p.rect(edge, top, w, bottom - top, (x, y) => {
        const inner = side < 0 ? (x - edge) / w : 1 - (x - edge) / w;
        return flat(RAMP.stone, 0.6 + inner * 1.4 + ((y - top) % Math.max(3, Math.round(7 * s)) === 0 ? -0.8 : 0));
      });
      // ember singers in the stall between this pillar and the next
      const fx = side < 0 ? edge + w + Math.round(5 * s) : edge - Math.round(9 * s);
      const fy = bottom - Math.round(26 * s);
      const fs = Math.max(1, Math.round(3 * s));
      const breath = (frame + (side < 0 ? 0 : 2) + Math.round(z * 3)) % 4 === 0;
      p.ellipse(fx + fs, fy, fs, fs * 1.2, breath ? 'n' : 'm');
      p.rect(fx - Math.round(fs * 0.4), fy + fs, fs * 3, Math.round(12 * s), (x, y) => (breath && hash(x, y, 325) < 0.5 ? 'n' : 'm'));
      p.set(fx + fs, fy - Math.max(0, fs - 1), breath ? 'o' : 'n');
    }
  }

  // the choir-flame and the light it throws down the nave
  p.light(glow(80, 46, 84, 3.6, 0.75), warmed);
  flame(p, 80, 49, 15, frame, { wide: 1.2 });
  motes(p, 80, 36, { count: 5, spread: 12, rise: 16, frame, seed: 326 });
  // ash drifting in the air
  dust(p, (x, y) => p.get(x, y) !== 's' && p.get(x, y) !== 'p', { x: 20, y: 10, w: 120, h: 70 }, { frame, count: 14, seed: 327, colour: 'q', fall: 6 });

  vignette(p, 1, 80, 46);
  return p;
}

// The hill path to the shrine at night: gorse and old field walls, frost on the gorse, and the
// door cut into the hillside under its stone hood, the rock around it burnt black and warm.
function hill(frame) {
  const p = new Pic('a');
  sky(p, 0, 40, 'a{{}', { bias: (x) => -x / 400 });
  stars(p, { x: 0, y: 0, w: W, h: 30 }, { count: 18, seed: 331 });
  // the mere far below on the left, and the keep on it
  p.rect(0, 40, 70, 8, 'k');
  for (let x = 0; x < 70; x += 1) if (hash(x, 1, 332) < 0.2) p.set(x, 42 + (x % 4), 'l');
  p.ellipse(28, 40, 6, 3, (x, y) => (y < 40 ? 'a' : null));
  p.rect(25, 33, 4, 7, 'a');
  p.set(26, 35, 'o');

  // the hillside, rising to the right
  const ridge = (x) => 46 - x * 0.24 + Math.sin(x / 13) * 2;
  p.each((x, y) => {
    if (y < ridge(x)) return null;
    const n = noise(x, y, 5, 333);
    return flat('abgh', 0.9 + (n - 0.5) * 1.4 + (y - ridge(x)) / 120);
  });

  // the door under its hood, and the black rock round it
  const dx = 102;
  const dy = 26;
  p.ellipse(dx, dy + 14, 18, 18, (x, y, old) => (hash(x, y, 334) < 0.85 ? flat('aab', hash(x >> 1, y, 335) * 2) : old));
  masonry(p, { x: dx - 11, y: dy - 4, w: 23, h: 5 }, { base: 2.2, course: 5, block: 6, seed: 336 });
  p.rect(dx - 10, dy + 1, 3, 22, (x) => flat(RAMP.stone, x === dx - 10 ? 2.6 : 1.6));
  p.rect(dx + 8, dy + 1, 3, 22, (x) => flat(RAMP.stone, x === dx + 8 ? 1.6 : 0.8));
  planks(p, { x: dx - 7, y: dy + 1, w: 15, h: 22 }, { width: 3, base: 0.4, vertical: true, seed: 337, ramp: 'aOP' });
  // ember light in the seams: the hill is warm from inside
  const beat = [0, 1, 2, 1][frame];
  for (let y = dy + 1; y < dy + 23; y++) {
    for (const sx of [dx - 4, dx - 1, dx + 2]) if (hash(sx, y, 338) < 0.2 + beat * 0.1) p.set(sx, y, beat > 1 && hash(sx, y, 339) < 0.2 ? 'o' : y > dy + 14 ? 'n' : 'm');
  }
  p.hline(dx - 7, dx + 7, dy + 23, beat ? 'o' : 'n');
  // the warmth spills down the slope in three clean steps, dithered only where they meet
  const spill = glow(dx, dy + 24, 36, 3.4 + beat * 0.25, 0.55);
  p.each((x, y, old) => {
    if (y < dy + 22) return null;
    const a = spill(x, y);
    if (a <= 0.3) return null;
    const n = Math.floor(a) + (Math.min(1, Math.max(0, (a % 1 - 0.44) / 0.12)) > bayer(x, y) ? 1 : 0);
    return n ? warmed(old, n) : null;
  });

  // the path climbing to it, between two field walls
  p.poly([[34, 90], [56, 90], [dx + 2, dy + 24], [dx - 4, dy + 24]], (x, y) => flat('bcd', 1.2 + (hash(x >> 1, y, 340) - 0.5) * 1.2));
  const wall = (x0, y0, x1, y1, seed) => {
    const n = Math.max(Math.abs(x1 - x0), Math.abs(y1 - y0));
    for (let i = 0; i <= n; i++) {
      const x = Math.round(x0 + ((x1 - x0) * i) / n);
      const y = Math.round(y0 + ((y1 - y0) * i) / n);
      p.rect(x, y - 2, 1, 3, (xx, yy) => (hash(xx, yy, seed) < 0.25 ? 'a' : flat(RAMP.stone, yy === y - 2 ? 2.4 : 1.4)));
    }
  };
  wall(0, 74, 46, 62, 341);
  wall(64, 88, 150, 52, 342);

  // gorse, dark and round, frost on top
  for (let k = 0; k < 16; k++) {
    const x = Math.floor(hash(k, 1, 343) * W);
    const y = Math.max(ridge(x) + 6, 40 + Math.floor(hash(k, 2, 343) * 50));
    const s = 3 + hash(k, 3, 343) * 5;
    if (Math.abs(x - dx) < 16 && y < dy + 30) continue;
    p.ellipse(x, y, s, s * 0.7, (xx, yy) => (yy < y - s * 0.3 && hash(xx, yy, 344) < 0.5 ? 'e' : hash(xx, yy, 345) < 0.4 ? 'h' : 'g'));
  }

  vignette(p, 0.8, 100, 40);
  return p;
}

export default [
  { name: 'tunnel', paint: tunnel, frames: 4, durations: [220, 200, 220, 200] },
  { name: 'sluice', paint: sluice, frames: 4, durations: [110, 110, 110, 110] },
  { name: 'shrine', paint: shrine, frames: 4, durations: [120, 110, 130, 110] },
  { name: 'hill', paint: hill, frames: 4, durations: [340, 220, 340, 220] },
];
