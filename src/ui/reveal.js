// Typewriter reveal for story lines. Speeds are milliseconds per character.
export const MS_PER_CHAR = { instant: 0, normal: 12, slow: 32 };

// How long a reveal of `total` characters takes, in milliseconds.
export function revealDuration(total, speed) {
  return total * (MS_PER_CHAR[speed] ?? MS_PER_CHAR.normal);
}

export function charsShown(elapsed, speed) {
  const ms = MS_PER_CHAR[speed] ?? MS_PER_CHAR.normal;
  return ms === 0 ? Infinity : Math.floor(elapsed / ms);
}

// Reveals the paragraphs one after another. Returns { skip, done } where done
// resolves once everything is visible. The full text stays in the layout from the
// start (the unseen part is only made transparent), so nothing jumps around.
export function reveal(paragraphs, speed, { reduceMotion = false, isAlive = () => true } = {}) {
  const parts = paragraphs.map((p) => {
    const full = p.textContent;
    const seen = document.createElement('span');
    const unseen = document.createElement('span');
    unseen.className = 'unseen';
    unseen.textContent = full;
    p.replaceChildren(seen, unseen);
    return { full, seen, unseen };
  });
  const total = parts.reduce((n, part) => n + part.full.length, 0);

  const paint = (count) => {
    let left = count;
    for (const part of parts) {
      const n = Math.max(0, Math.min(part.full.length, left));
      part.seen.textContent = part.full.slice(0, n);
      part.unseen.textContent = part.full.slice(n);
      left -= part.full.length;
    }
  };

  let finish;
  const done = new Promise((resolve) => { finish = resolve; });
  let frame = 0;
  let fallback = 0;
  let finished = false;

  const end = () => {
    if (finished) return;
    finished = true;
    cancelAnimationFrame(frame);
    clearTimeout(fallback);
    paint(total);
    for (const part of parts) part.unseen.remove();
    finish();
  };

  if (reduceMotion || speed === 'instant' || total === 0) {
    end();
    return { skip: end, done };
  }

  paint(0);
  const began = performance.now();
  const tick = (now) => {
    const n = charsShown(now - began, speed);
    // Stop when the scene is gone, or when the text is all out.
    if (n >= total || !isAlive()) { end(); return; }
    paint(n);
    frame = requestAnimationFrame(tick);
  };
  frame = requestAnimationFrame(tick);
  // Animation frames pause in a hidden tab; this timer still shows the choices.
  fallback = setTimeout(end, revealDuration(total, speed) + 400);
  return { skip: end, done };
}
