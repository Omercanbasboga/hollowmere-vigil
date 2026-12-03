// Sprite sheets are horizontal strips in art/ with a .json next to them
// (frame size plus durations or fps). Layers are drawn on top of each other.
const ART = './art';
const cache = new Map();

function loadImage(src) {
  return new Promise((resolve, reject) => {
    const img = new Image();
    img.onload = () => resolve(img);
    img.onerror = () => reject(new Error(src));
    img.src = src;
  });
}

async function fetchSheet(name) {
  const res = await fetch(`${ART}/${name}.json`);
  if (!res.ok) throw new Error(`${name}: ${res.status}`);
  const meta = await res.json();
  const img = await loadImage(`${ART}/${name}.png`);
  const durations = meta.durations ?? Array(meta.frames).fill(1000 / meta.fps);
  return { name, img, meta, durations };
}

// Looks for the final art first, then the sample sheet. Resolves null when neither exists.
export function loadSheet(name) {
  if (!cache.has(name)) {
    const attempt = fetchSheet(name).catch(() => fetchSheet(`sample-${name}`)).catch(() => null);
    cache.set(name, attempt);
  }
  return cache.get(name);
}

function frameAt(durations, time) {
  const total = durations.reduce((a, b) => a + b, 0);
  let t = time % total;
  let frame = 0;
  while (t >= durations[frame]) t -= durations[frame++];
  return frame;
}

const players = new Set();
let running = false;

function tick(now) {
  for (const p of players) {
    if (!p.canvas.isConnected) {
      players.delete(p);
    } else {
      p.draw(now);
    }
  }
  if (players.size) requestAnimationFrame(tick);
  else running = false;
}

function start(player) {
  players.add(player);
  if (!running) {
    running = true;
    requestAnimationFrame(tick);
  }
}

// Placeholder shown when a sheet is missing: a hooded outline.
function drawSilhouette(ctx, w, h) {
  ctx.clearRect(0, 0, w, h);
  ctx.fillStyle = '#1e2230';
  const px = Math.max(1, Math.floor(w / 24));
  const rect = (x, y, rw, rh) => ctx.fillRect(x * px, y * px, rw * px, rh * px);
  rect(9, 4, 6, 3);
  rect(8, 7, 8, 7);
  rect(6, 14, 12, 8);
  ctx.fillStyle = '#12141c';
  rect(10, 8, 4, 4);
}

// Draws one or more layers into a canvas at an integer scale.
// `size` is the frame size of the first layer, used when nothing loads.
export function createSprite({ layers, scale = 4, size = { w: 48, h: 48 }, silhouette = true }) {
  // With reduced motion every sprite holds its first frame and never joins the animation loop.
  const still = globalThis.matchMedia?.('(prefers-reduced-motion: reduce)').matches ?? false;
  const canvas = document.createElement('canvas');
  canvas.className = 'sprite';
  const state = { sheets: [], canvas };
  let frameW = size.w;
  let frameH = size.h;

  const setScale = (s) => {
    scale = Math.max(1, Math.floor(s));
    canvas.width = frameW * scale;
    canvas.height = frameH * scale;
    canvas.style.width = `${canvas.width}px`;
    canvas.style.height = `${canvas.height}px`;
  };
  setScale(scale);

  const ctx = canvas.getContext('2d');
  ctx.imageSmoothingEnabled = false;

  state.draw = (now) => {
    ctx.imageSmoothingEnabled = false;
    if (!state.sheets.length) {
      if (silhouette) drawSilhouette(ctx, canvas.width, canvas.height);
      return;
    }
    const lead = state.sheets[0];
    const frame = still ? 0 : frameAt(lead.durations, now);
    ctx.clearRect(0, 0, canvas.width, canvas.height);
    for (const s of state.sheets) {
      const f = Math.min(frame, s.meta.frames - 1);
      ctx.drawImage(s.img, f * s.meta.frameW, 0, s.meta.frameW, s.meta.frameH, 0, 0, s.meta.frameW * scale, s.meta.frameH * scale);
    }
  };

  state.setScale = (s) => { setScale(s); state.draw(performance.now()); };
  state.ready = Promise.all(layers.map(loadSheet)).then((found) => {
    state.sheets = found.filter(Boolean);
    if (state.sheets.length) {
      frameW = state.sheets[0].meta.frameW;
      frameH = state.sheets[0].meta.frameH;
      setScale(scale);
    }
    state.draw(performance.now());
    return state;
  });
  state.draw(performance.now());
  if (!still) start(state);
  return state;
}

export function playerLayers(character) {
  return [`${character.race}-base`, `${character.cls}-outfit`];
}

export function layersFor(character, state) {
  const layers = playerLayers(character);
  if (state === 'wounded') layers.push('wound');
  return layers;
}
