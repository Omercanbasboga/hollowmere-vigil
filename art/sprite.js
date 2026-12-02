import { encodePNG } from './png.js';
import palettes from './palette.js';

const DEFAULT_FPS = 6;

function parseColour(hex) {
  const n = hex.slice(1);
  return [0, 2, 4].map((i) => parseInt(n.slice(i, i + 2), 16)).concat(n.length === 8 ? parseInt(n.slice(6, 8), 16) : 255);
}

// Turns a plain sprite (name, size, palette, frames) into one rgba buffer per frame.
function rasterize(sprite) {
  const { name, size, frames } = sprite;
  const palette = palettes[sprite.palette];
  if (!palette) throw new Error(`${name}: unknown palette "${sprite.palette}"`);
  if (!Array.isArray(size) || size.length !== 2) throw new Error(`${name}: size must be [width, height]`);
  if (!Array.isArray(frames) || frames.length === 0) throw new Error(`${name}: no frames`);
  const [w, h] = size;
  const colours = new Map(Object.entries(palette).map(([key, hex]) => [key, parseColour(hex)]));

  return frames.map((rows, f) => {
    if (!Array.isArray(rows)) throw new Error(`${name}: frame ${f} must be a list of rows`);
    if (rows.length !== h) throw new Error(`${name}: frame ${f} has ${rows.length} rows, expected ${h}`);
    const rgba = new Uint8Array(w * h * 4);
    rows.forEach((row, y) => {
      if (typeof row !== 'string') throw new Error(`${name}: frame ${f} row ${y} is not a string`);
      if (row.length !== w) throw new Error(`${name}: frame ${f} row ${y} is ${row.length} wide, expected ${w}`);
      for (let x = 0; x < w; x++) {
        const ch = row[x];
        if (ch === '.') continue;
        const colour = colours.get(ch);
        if (!colour) throw new Error(`${name}: frame ${f} row ${y} col ${x}: "${ch}" is not in palette ${sprite.palette}`);
        rgba.set(colour, (y * w + x) * 4);
      }
    });
    return rgba;
  });
}

// Lays the layers over each other, in order. A layer with a single frame is reused for every frame.
function flatten(sprite) {
  const { name, layers } = sprite;
  if (layers.length === 0) throw new Error(`${name}: layers is empty`);
  const drawn = layers.map((layer) => ({ layer, frames: rasterize(layer) }));

  const [w, h] = drawn[0].layer.size;
  for (const { layer } of drawn) {
    if (layer.size[0] !== w || layer.size[1] !== h) {
      throw new Error(`${name}: layer ${layer.name} is ${layer.size.join('x')}, expected size ${w}x${h}`);
    }
  }
  const counts = drawn.map((d) => d.frames.length).filter((n) => n > 1);
  const count = counts.length ? counts[0] : 1;
  if (counts.some((n) => n !== count)) {
    throw new Error(`${name}: layers disagree on frames (${drawn.map((d) => `${d.layer.name}: ${d.frames.length}`).join(', ')})`);
  }

  const frames = [];
  for (let f = 0; f < count; f++) {
    const out = new Uint8Array(w * h * 4);
    for (const { frames: layerFrames } of drawn) {
      const src = layerFrames[layerFrames.length === 1 ? 0 : f];
      for (let i = 0; i < src.length; i += 4) {
        if (src[i + 3] !== 0) out.set(src.subarray(i, i + 4), i);
      }
    }
    frames.push(out);
  }
  return { size: [w, h], frames };
}

// Returns { png, meta } with all frames in one row, left to right.
export function buildSheet(sprite) {
  const { size, frames } = sprite.layers ? flatten(sprite) : { size: sprite.size, frames: rasterize(sprite) };
  const [w, h] = size;
  const sheet = new Uint8Array(w * frames.length * h * 4);
  frames.forEach((rgba, f) => {
    for (let y = 0; y < h; y++) {
      sheet.set(rgba.subarray(y * w * 4, (y + 1) * w * 4), (y * frames.length * w + f * w) * 4);
    }
  });
  const meta = { frameW: w, frameH: h, frames: frames.length, fps: sprite.fps ?? DEFAULT_FPS };
  // Optional hold time per frame in ms, for loops that need uneven timing (a quick blink, a long breath).
  if (sprite.durations) {
    if (sprite.durations.length !== frames.length) {
      throw new Error(`${sprite.name}: durations has ${sprite.durations.length} entries, expected ${frames.length}`);
    }
    sprite.durations.forEach((ms, i) => {
      if (typeof ms !== 'number' || !(ms > 0) || !Number.isFinite(ms)) {
        throw new Error(`${sprite.name}: durations entry ${i} is ${JSON.stringify(ms)}, expected a positive number of ms`);
      }
    });
    meta.durations = sprite.durations;
  }
  return { png: encodePNG(w * frames.length, h, sheet), meta };
}
