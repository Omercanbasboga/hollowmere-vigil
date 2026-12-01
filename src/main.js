import { startGame } from './engine.js';
import { createMemory } from './rules/memory.js';
import { renderCreation } from './ui/creation.js';
import { renderScene } from './ui/scene.js';
import { renderGallery } from './ui/gallery.js';
import { persistRun } from './save.js';
import { h } from './ui/dom.js';
import { t } from './text/en.js';

const SAVE_KEY = 'vigil-run-v2';
const root = document.getElementById('story');
const memory = createMemory();

// Storage can be missing or blocked, the game still runs without it.
function readSave() {
  try { return JSON.parse(localStorage.getItem(SAVE_KEY)); } catch { return null; }
}
function writeSave(text) {
  try { localStorage.setItem(SAVE_KEY, text); } catch { /* no storage */ }
}
function clearSave() {
  try { localStorage.removeItem(SAVE_KEY); } catch { /* no storage */ }
}

function showError(detail) {
  root.replaceChildren(h('p', { class: 'load-error', role: 'alert' }, t('error.story', { detail })));
}

let storyJson;
try {
  const res = await fetch('./story.json');
  if (!res.ok) throw new Error(`${res.status} ${res.statusText}`.trim());
  storyJson = await res.text();
} catch (e) {
  showError(e.message);
}

function play(character, saved) {
  const game = startGame({ storyJson, character, memory });
  if (saved) game.loadState(saved);
  renderScene(root, {
    game,
    character,
    resumed: Boolean(saved),
    onStep: (g, step) => persistRun(g, step, { write: writeSave, clear: clearSave }),
    onAgain: () => { clearSave(); home(); },
    onGallery: () => { clearSave(); gallery(home); },
  });
}

function gallery(back) {
  renderGallery(root, { memory, onBack: back });
}

function home(initial) {
  const saved = readSave();
  let onContinue;
  if (saved?.story && saved.character) {
    onContinue = () => {
      try { play(saved.character, JSON.stringify(saved)); } catch { clearSave(); home(); }
    };
  }
  renderCreation(root, {
    initial,
    onStart: (character) => play(character),
    onContinue,
    onGallery: () => gallery(() => home(initial)),
  });
}

if (storyJson) home();
