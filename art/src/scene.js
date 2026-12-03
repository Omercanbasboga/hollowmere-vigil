// A small drawing kit for the wide pictures: a grid of palette characters with a few
// shape and dither tools. Everything lands on whole pixels; nothing is blended.

const BAYER = [
  [0, 8, 2, 10],
  [12, 4, 14, 6],
  [3, 11, 1, 9],
  [15, 7, 13, 5],
];

// True when pixel x, y should take the second colour of a dither at strength t (0..1).
export const bayer = (x, y, t) => BAYER[y & 3][x & 3] < Math.round(t * 16);

export function canvas(w, h, fill = 'a') {
  const px = Array.from({ length: h }, () => Array(w).fill(fill));
  const inside = (x, y) => x >= 0 && y >= 0 && x < w && y < h;

  const c = {
    w,
    h,
    get: (x, y) => (inside(x, y) ? px[y][x] : undefined),
    set(x, y, ch) {
      x = Math.round(x);
      y = Math.round(y);
      if (inside(x, y) && ch && ch !== '.') px[y][x] = ch;
      return c;
    },
    rect(x, y, rw, rh, ch) {
      for (let j = y; j < y + rh; j++) for (let i = x; i < x + rw; i++) c.set(i, j, ch);
      return c;
    },
    // Fills a rect, mixing `b` into `a` at strength t with an ordered dither.
    dither(x, y, rw, rh, a, b, t) {
      for (let j = y; j < y + rh; j++) for (let i = x; i < x + rw; i++) c.set(i, j, bayer(i, j, t) ? b : a);
      return c;
    },
    // Flat bands of colour from y0 to y1 with a short dithered seam of `blend` rows between them.
    vbands(x, y0, rw, y1, stops, blend = 4) {
      const band = (y1 - y0) / stops.length;
      for (let j = y0; j < y1; j++) {
        const pos = (j - y0) / band;
        const k = Math.min(Math.floor(pos), stops.length - 1);
        const into = (pos - k) * band;
        const t = k < stops.length - 1 && into > band - blend ? (into - (band - blend)) / (blend + 1) : 0;
        for (let i = x; i < x + rw; i++) c.set(i, j, t > 0 && bayer(i, j, t) ? stops[k + 1] : stops[k]);
      }
      return c;
    },
    line(x0, y0, x1, y1, ch) {
      x0 = Math.round(x0); y0 = Math.round(y0); x1 = Math.round(x1); y1 = Math.round(y1);
      const dx = Math.abs(x1 - x0);
      const dy = -Math.abs(y1 - y0);
      const sx = x0 < x1 ? 1 : -1;
      const sy = y0 < y1 ? 1 : -1;
      let err = dx + dy;
      for (;;) {
        c.set(x0, y0, ch);
        if (x0 === x1 && y0 === y1) break;
        const e2 = 2 * err;
        if (e2 >= dy) { err += dy; x0 += sx; }
        if (e2 <= dx) { err += dx; y0 += sy; }
      }
      return c;
    },
    ellipse(cx, cy, rx, ry, ch) {
      for (let j = Math.floor(cy - ry); j <= Math.ceil(cy + ry); j++) {
        for (let i = Math.floor(cx - rx); i <= Math.ceil(cx + rx); i++) {
          const nx = (i - cx) / rx;
          const ny = (j - cy) / ry;
          if (nx * nx + ny * ny <= 1) c.set(i, j, ch);
        }
      }
      return c;
    },
    // Even-odd scanline fill of a closed polygon given as [[x, y], ...].
    poly(points, ch) {
      const ys = points.map((p) => p[1]);
      for (let j = Math.floor(Math.min(...ys)); j <= Math.ceil(Math.max(...ys)); j++) {
        const yc = j + 0.5;
        const xs = [];
        points.forEach(([ax, ay], k) => {
          const [bx, by] = points[(k + 1) % points.length];
          if ((ay <= yc && by > yc) || (by <= yc && ay > yc)) xs.push(ax + ((yc - ay) / (by - ay)) * (bx - ax));
        });
        xs.sort((p, q) => p - q);
        for (let k = 0; k + 1 < xs.length; k += 2) {
          for (let i = Math.ceil(xs[k] - 0.5); i <= Math.floor(xs[k + 1] - 0.5); i++) c.set(i, j, ch);
        }
      }
      return c;
    },
    // Writes a grid of rows at x, y. '.' leaves the pixel underneath; `map` recolours characters.
    stamp(x, y, rows, map = {}) {
      rows.forEach((row, j) => {
        [...row].forEach((ch, i) => c.set(x + i, y + j, map[ch] ?? ch));
      });
      return c;
    },
    // Recolours every pixel where test(x, y, ch) returns a character.
    each(test) {
      for (let j = 0; j < h; j++) {
        for (let i = 0; i < w; i++) {
          const out = test(i, j, px[j][i]);
          if (out) px[j][i] = out;
        }
      }
      return c;
    },
    rows: () => px.map((r) => r.join('')),
  };
  return c;
}

// Same as frames.js grid, kept here so figure templates can sit beside the scene code.
export const grid = (text) => text.trim().split('\n').map((row) => row.trim());

// A cheap, repeatable noise so textures do not shift when a file is edited elsewhere.
export function hash(x, y, seed = 0) {
  let n = (x * 374761393 + y * 668265263 + seed * 982451653) | 0;
  n = Math.imul(n ^ (n >>> 13), 1274126177);
  return ((n ^ (n >>> 16)) >>> 0) / 4294967296;
}

// Builds one ending sheet. draw(c, frame) paints a fresh canvas for each frame.
export function picture(name, { frames = 1, durations, fill = 'a' } = {}, draw) {
  const out = [];
  for (let f = 0; f < frames; f++) {
    const c = canvas(160, 90, fill);
    draw(c, f);
    out.push(c.rows());
  }
  return { name, size: [160, 90], palette: 'hollow', frames: out, ...(durations ? { durations } : { fps: 4 }) };
}
