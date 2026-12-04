import { startGame } from './engine.js';
import { createMemory } from './rules/memory.js';
import { renderCreation } from './ui/creation.js';
import { renderScene } from './ui/scene.js';
import { renderGallery } from './ui/gallery.js';
import { persistRun, savedRun } from './save.js';
import { createSettings } from './settings.js';
import { createAudio } from './audio.js';
import { mountSettings } from './ui/settings.js';
import { h } from './ui/dom.js';
import copy, { t, setLanguage } from './text/index.js';

const SAVE_KEY = 'vigil-run-v2';
const root = document.getElementById('story');
const memory = createMemory();
const settings = createSettings(undefined, navigator.language);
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

// One compiled story per language, fetched when first needed.
const storyFiles = { en: './story.json', tr: './story-tr.json' };
const stories = {};
async function loadStory(lang) {
  if (!stories[lang]) {
    const res = await fetch(storyFiles[lang]);
    if (!res.ok) throw new Error(`${res.status} ${res.statusText}`.trim());
    stories[lang] = await res.text();
  }
  return stories[lang];
}

function applyLanguageToPage(lang) {
  setLanguage(lang);
  document.documentElement.lang = lang;
}

let lang = settings.values.lang;
applyLanguageToPage(lang);
let storyJson;
try {
  storyJson = await loadStory(lang);
} catch (e) {
  showError(e.message);
}

// What is on screen, so a language switch can redraw it.
let screen = { redraw: null, switchStory: null };

function play(character, saved, viewOf) {
  const game = startGame({ storyJson: stories[lang], character, memory });
  if (saved) game.loadState(saved);
  const scene = renderScene(root, {
    game,
    character,
    resumed: Boolean(saved),
    view: viewOf,
    audio,
    settings,
    onStep: (g, step, view) => persistRun(g, step, { write: writeSave, clear: clearSave }, view),
    onAgain: () => { clearSave(); home(); },
    onGallery: () => { clearSave(); gallery(() => home()); },
  });
  screen = { redraw: null, switchStory: (json) => scene.switchLanguage(json) };
}

function gallery(back) {
  const draw = () => renderGallery(root, { memory, onBack: back });
  draw();
  screen = { redraw: draw, switchStory: null };
}

function home(initial) {
  const saved = savedRun({ read: readSave, clear: clearSave });
  let onContinue;
  if (saved) {
    onContinue = () => {
      try { play(saved.character, JSON.stringify(saved), saved.view); } catch { clearSave(); home(); }
    };
  }
  const form = renderCreation(root, {
    initial,
    audio,
    onStart: (character) => play(character),
    onContinue,
    onGallery: () => { const picked = form.current(); gallery(() => home(picked)); },
  });
  screen = { redraw: () => home(form.current()), switchStory: null };
}

function creditsContent() {
  const link = (href, text) => h('a', { href, target: '_blank', rel: 'noopener' }, text);
  return [
    copy['credits.sounds'],
    link('https://opengameart.org/content/8-bit-sound-effects-library', copy['credits.sfxTitle']),
    copy['credits.by'],
    link('https://www.littlerobotsoundfactory.com', copy['credits.sfxAuthor']),
    copy['credits.under'],
    link('https://creativecommons.org/licenses/by/3.0/', copy['credits.licence']),
    copy['credits.music'],
    link('./assets/CREDITS.md', copy['credits.all']),
    '.',
  ];
}

// Called by the settings panel's language buttons; the other screens redraw in place.
// `wanted` is the last language picked, which may still be loading.
let wanted = lang;
async function changeLanguage(next) {
  const previous = lang;
  try {
    const json = await loadStory(next);
    // Another language was picked while this one loaded.
    if (next !== wanted || next === lang) return;
    if (screen.switchStory) screen.switchStory(json);
    lang = next;
    credits.replaceChildren(...creditsContent());
    if (!screen.switchStory) screen.redraw?.();
  } catch (e) {
    if (next !== wanted) return;
    // The old story is still running, so keep its language.
    wanted = previous;
    lang = previous;
    applyLanguageToPage(previous);
    settings.update({ lang: previous });
    root.prepend(h('p', { class: 'load-error', role: 'alert' }, t('error.story', { detail: e.message })));
  }
}

const credits = h('footer', { class: 'credits' });
if (storyJson) {
  credits.replaceChildren(...creditsContent());
  document.body.append(credits);
  settings.onChange((v) => {
    if (v.lang === wanted) return;
    wanted = v.lang;
    // Words on the settings panel change at once, the story follows when it has loaded.
    applyLanguageToPage(v.lang);
    changeLanguage(v.lang);
  });
  mountSettings({
    settings,
    audio,
    onForget: () => { memory.reset(); clearSave(); home(); },
  });
  home();
}
