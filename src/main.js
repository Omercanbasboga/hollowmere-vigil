import { startGame } from './engine.js';
import { createMemory } from './rules/memory.js';
import { renderCreation } from './ui/creation.js';
import { renderScene } from './ui/scene.js';
import { renderGallery } from './ui/gallery.js';
import { persistRun, usableSave } from './save.js';
import { createSettings } from './settings.js';
import { createAudio } from './audio.js';
import { mountSettings } from './ui/settings.js';
import { h } from './ui/dom.js';
import en, { t } from './text/en.js';

const SAVE_KEY = 'vigil-run-v2';
const root = document.getElementById('story');
const memory = createMemory();
const settings = createSettings();
const audio = createAudio(settings);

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

function play(character, saved, viewOf) {
  const game = startGame({ storyJson, character, memory });
  if (saved) game.loadState(saved);
  renderScene(root, {
    game,
    character,
    resumed: Boolean(saved),
    view: viewOf,
    audio,
    settings,
    onStep: (g, step, view) => persistRun(g, step, { write: writeSave, clear: clearSave }, view),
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
  if (usableSave(saved)) {
    onContinue = () => {
      try { play(saved.character, JSON.stringify(saved), saved.view); } catch { clearSave(); home(); }
    };
  }
  renderCreation(root, {
    initial,
    audio,
    onStart: (character) => play(character),
    onContinue,
    onGallery: () => gallery(() => home(initial)),
  });
}

if (storyJson) {
  const link = (href, text) => h('a', { href, target: '_blank', rel: 'noopener' }, text);
  document.body.append(h(
    'footer',
    { class: 'credits' },
    en['credits.sounds'],
    link('https://opengameart.org/content/8-bit-sound-effects-library', en['credits.sfxTitle']),
    en['credits.by'],
    link('https://www.littlerobotsoundfactory.com', en['credits.sfxAuthor']),
    en['credits.under'],
    link('https://creativecommons.org/licenses/by/3.0/', en['credits.licence']),
    en['credits.music'],
    link('./assets/CREDITS.md', en['credits.all']),
    '.',
  ));
  mountSettings({
    settings,
    audio,
    onForget: () => { memory.reset(); clearSave(); home(); },
  });
  home();
}
