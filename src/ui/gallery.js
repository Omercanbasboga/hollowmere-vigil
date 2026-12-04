import { h } from './dom.js';
import { createSprite } from './portrait.js';
import { ENDING_RULES } from '../rules/endings.js';
import copy, { t } from '../text/index.js';

const ART_SIZE = { w: 160, h: 90 };
// These two need earlier vigils to be reachable at all.
const HIDDEN = new Set(['ending_11', 'ending_12']);

// One entry per ending, in order, with what the card needs to show.
export function galleryCards(memory) {
  return ENDING_RULES.map((r) => r.id).sort().map((id) => {
    const n = id.slice(-2);
    const found = memory.endings.has(id);
    return {
      id,
      n,
      found,
      hidden: HIDDEN.has(id),
      title: copy[`ending.${n}.title`],
      hint: copy[`ending.${n}.hint`],
    };
  });
}

export function runsLine(runs) {
  if (runs <= 0) return copy['gallery.runs.none'];
  return runs === 1 ? copy['gallery.runs.one'] : t('gallery.runs.many', { runs });
}

function foundCard(card) {
  const sprite = createSprite({ layers: [`ending_${card.n}`], scale: 2, size: ART_SIZE, silhouette: false });
  const art = h('div', { class: 'ending-art' }, sprite.canvas);
  // Whole-number scale only, so the pixels stay crisp at any card width.
  const fit = () => sprite.setScale(Math.max(1, Math.floor(art.clientWidth / ART_SIZE.w)));
  if (typeof ResizeObserver !== 'undefined') new ResizeObserver(fit).observe(art);
  sprite.ready.then(() => {
    // No sheet yet: keep the frame and put a short note in it.
    if (sprite.sheets.length) return;
    art.classList.add('missing');
    art.replaceChildren(h('span', {}, copy['gallery.artMissing']));
  });
  return h(
    'li',
    { class: 'card found', 'aria-label': t('gallery.cardLabel', { n: Number(card.n), title: card.title }) },
    art,
    h('p', { class: 'card-no' }, t('ending.slot', { n: Number(card.n) })),
    h('h2', { class: 'card-title' }, card.title),
    h('p', { class: 'card-hint' }, card.hint),
  );
}

function lockedCard(card) {
  return h(
    'li',
    { class: 'card locked', 'aria-label': t('gallery.lockedLabel', { n: Number(card.n), hint: card.hint }) },
    h('div', { class: 'ending-art silhouette', 'aria-hidden': 'true' }, h('span', { class: 'shape' })),
    h('p', { class: 'card-no' }, t('ending.slot', { n: Number(card.n) })),
    h('h2', { class: 'card-title' }, copy['gallery.locked']),
    h('p', { class: 'card-hint' }, card.hint),
    card.hidden && h('p', { class: 'card-note' }, copy['gallery.hiddenNote']),
  );
}

export function renderGallery(root, { memory, onBack }) {
  const cards = galleryCards(memory);
  const found = cards.filter((c) => c.found).length;
  const back = h('button', { type: 'button', class: 'btn', onClick: onBack }, copy['gallery.back']);
  root.replaceChildren(
    h(
      'section',
      { class: 'gallery' },
      h(
        'header',
        { class: 'gallery-head' },
        h('div', {}, h('h1', {}, copy['gallery.heading']), h('p', { class: 'tagline' }, t('gallery.found', { found, total: cards.length }), ' · ', runsLine(memory.runs))),
        back,
      ),
      h('ul', { class: 'cards' }, cards.map((c) => (c.found ? foundCard(c) : lockedCard(c)))),
    ),
  );
  back.focus({ preventScroll: true });
}
