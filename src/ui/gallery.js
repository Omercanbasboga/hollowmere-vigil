import { h } from './dom.js';
import { ENDING_RULES } from '../rules/endings.js';
import en, { t } from '../text/en.js';

// Placeholder gallery: one slot per ending, found ones lit.
export function renderGallery(root, { memory, onBack }) {
  const ids = ENDING_RULES.map((r) => r.id).sort();
  const found = ids.filter((id) => memory.endings.has(id)).length;
  root.replaceChildren(
    h(
      'section',
      { class: 'gallery' },
      h('h1', {}, en['gallery.heading']),
      h('p', { class: 'tagline' }, t('gallery.found', { found, total: ids.length })),
      h(
        'ul',
        { class: 'slots' },
        ids.map((id, i) => h(
          'li',
          { class: memory.endings.has(id) ? 'slot found' : 'slot' },
          memory.endings.has(id) ? t('ending.slot', { n: i + 1 }) : en['gallery.locked'],
        )),
      ),
      h('button', { type: 'button', class: 'btn', onClick: onBack }, en['gallery.back']),
    ),
  );
}
