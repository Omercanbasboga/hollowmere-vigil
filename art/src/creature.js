// Helpers for the things below the keep. They are drawn in palette characters like the
// portraits, on their own canvas size, with light from the upper left.

export const canvas = (w, h) => Array(h).fill('.'.repeat(w));

// Sets one pixel in place and returns the rows; anything off the canvas is ignored.
export function put(rows, x, y, ch) {
  if (y < 0 || y >= rows.length || x < 0 || x >= rows[y].length) return rows;
  rows[y] = rows[y].slice(0, x) + ch + rows[y].slice(x + 1);
  return rows;
}

// A Catmull-Rom curve through the points, sampled finely enough for pixel work.
export function curve(points, perSegment = 24) {
  const out = [];
  const p = [points[0], ...points, points[points.length - 1]];
  for (let i = 1; i < p.length - 2; i++) {
    for (let s = 0; s < perSegment; s++) {
      const t = s / perSegment;
      const t2 = t * t;
      const t3 = t2 * t;
      const at = (k) => 0.5 * ((2 * p[i][k]) + (-p[i - 1][k] + p[i + 1][k]) * t
        + (2 * p[i - 1][k] - 5 * p[i][k] + 4 * p[i + 1][k] - p[i + 2][k]) * t2
        + (-p[i - 1][k] + 3 * p[i][k] - 3 * p[i + 1][k] + p[i + 2][k]) * t3);
      out.push([at(0), at(1)]);
    }
  }
  out.push(points[points.length - 1]);
  return out;
}

// Draws a round body along a path, thick at the start and thinner at the end, lit from the
// upper left. Later parts of the path lie on top of earlier ones and throw a shadow on them.
//   ramp:   [shadow, dark, mid, light] palette characters
//   radius: (t from 0 to 1) => radius in pixels
//   rings:  draw a darker band across the body every this many path samples (0 for none)
// Returns the rows and, for each pixel, how far along the path it lies (or -1).
export function tube(rows, path, { ramp, radius, rings = 0, ring = ramp[1] }) {
  const h = rows.length;
  const w = rows[0].length;
  const light = [-0.6, -0.8];
  const gap = Math.max(4, Math.round(path.length / 10));

  // First find the topmost stretch of body over each pixel, then shade the pixel from the
  // nearest point on that stretch so the lighting follows the body, not the drawing order.
  const covers = (i, x, y) => Math.hypot(x + 0.5 - path[i][0], y + 0.5 - path[i][1]) <= radius(i / (path.length - 1));
  const along = Array.from({ length: h }, () => Array(w).fill(-1));
  path.forEach(([cx, cy], i) => {
    const r = radius(i / (path.length - 1));
    for (let y = Math.max(0, Math.floor(cy - r)); y <= Math.min(h - 1, Math.ceil(cy + r)); y++) {
      for (let x = Math.max(0, Math.floor(cx - r)); x <= Math.min(w - 1, Math.ceil(cx + r)); x++) {
        if (covers(i, x, y)) along[y][x] = i;
      }
    }
  });

  const out = rows.slice();
  for (let y = 0; y < h; y++) {
    for (let x = 0; x < w; x++) {
      const top = along[y][x];
      if (top < 0) continue;
      let best = top;
      let bestD = Infinity;
      for (let i = Math.max(0, top - gap); i <= top; i++) {
        const d = Math.hypot(x + 0.5 - path[i][0], y + 0.5 - path[i][1]);
        if (d < bestD && covers(i, x, y)) { bestD = d; best = i; }
      }
      const [cx, cy] = path[best];
      const r = radius(best / (path.length - 1));
      const dx = x + 0.5 - cx;
      const dy = y + 0.5 - cy;
      const d = Math.hypot(dx, dy);
      const lit = d === 0 ? 1 : (dx * light[0] + dy * light[1]) / d;
      const edge = Math.min(1, d / r);
      let v = 0.5 + 0.5 * lit * edge;
      if (edge > 0.8 && lit < 0) v = 0;
      let ch = ramp[Math.min(ramp.length - 1, Math.max(0, Math.floor(v * ramp.length)))];
      if (rings && best % rings < 2 && ch !== ramp[0] && ch !== ramp[ramp.length - 1]) ch = ring;
      along[y][x] = best;
      put(out, x, y, ch);
    }
  }

  // Where a later part of the body crosses an earlier one, shade the pixels just under it.
  const shaded = out.slice();
  for (let y = 0; y < h; y++) {
    for (let x = 0; x < w; x++) {
      const here = along[y][x];
      if (here < 0) continue;
      const above = [[0, -1], [-1, 0], [-1, -1]].map(([ox, oy]) => along[y + oy]?.[x + ox] ?? -1);
      if (above.some((a) => a - here > gap)) put(shaded, x, y, ramp[0]);
    }
  }
  return { rows: shaded, along };
}
