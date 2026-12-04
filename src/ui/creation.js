import { h } from './dom.js';
import { createSprite, layersFor } from './portrait.js';
import { TRAITS, statsOf, STAT_NAMES } from '../rules/traits.js';
import copy, { t } from '../text/index.js';

const RACES = ['keepborn', 'fenfolk', 'ashen', 'barrowkin', 'hollowtouched'];
const CLASSES = ['blade', 'rite', 'shadow', 'speaker', 'mender'];

function traitCard(kind, id, selected, onPick) {
  const trait = TRAITS[id];
  return h(
    'button',
    {
      type: 'button',
      class: 'trait-card',
      role: 'radio',
      'aria-checked': selected ? 'true' : 'false',
      'data-id': id,
      onClick: () => onPick(id),
    },
    h('span', { class: 'trait-name' }, copy[`${kind}.${id}`]),
    h('span', { class: 'trait-line strength' }, h('b', {}, t('create.strength')), ' ', copy[trait.strength]),
    h('span', { class: 'trait-line weakness' }, h('b', {}, t('create.weakness')), ' ', copy[trait.weakness]),
  );
}

// Calls onStart(character) when the player begins. onContinue is optional.
// `initial` ({race, cls, name}) fills the form again after a redraw.
export function renderCreation(root, { onStart, onContinue, onGallery, initial, audio }) {
  const pick = { race: initial?.race ?? 'fenfolk', cls: initial?.cls ?? 'speaker' };
  let name = initial?.name ?? '';

  const nameInput = h('input', {
    id: 'hero-name',
    type: 'text',
    maxlength: '24',
    autocomplete: 'off',
    placeholder: copy['create.namePlaceholder'],
    value: name,
    onInput: (e) => { name = e.target.value; },
    onKeydown: (e) => { if (e.key === 'Enter') begin(); },
  });

  const stage = h('div', { class: 'preview-stage' });
  const statList = h('dl', { class: 'stat-list' });
  let sprite = null;

  const raceGroup = h('div', { class: 'trait-list', role: 'radiogroup', 'aria-label': t('create.race') });
  const classGroup = h('div', { class: 'trait-list', role: 'radiogroup', 'aria-label': t('create.class') });

  function refresh() {
    raceGroup.replaceChildren(...RACES.map((id) => traitCard('race', id, pick.race === id, (v) => { pick.race = v; audio?.play('select'); refresh(); })));
    classGroup.replaceChildren(...CLASSES.map((id) => traitCard('class', id, pick.cls === id, (v) => { pick.cls = v; audio?.play('select'); refresh(); })));
    const scale = window.matchMedia('(max-width: 720px)').matches ? 4 : 5;
    sprite = createSprite({ layers: layersFor({ race: pick.race, cls: pick.cls }), scale });
    stage.replaceChildren(sprite.canvas);
    const stats = statsOf(pick);
    statList.replaceChildren(...STAT_NAMES.flatMap((n) => [
      h('dt', {}, copy[`stat.${n}`]),
      h('dd', {}, h('span', { class: 'pips', 'aria-label': String(stats[n]) }, '▮'.repeat(stats[n]) || '·'), ' ', String(stats[n])),
    ]));
  }

  const begin = () => {
    audio?.play('click');
    onStart({
      name: name.trim() || t('create.defaultName'),
      race: pick.race,
      cls: pick.cls,
    });
  };

  root.replaceChildren(
    h(
      'section',
      { class: 'creation' },
      h(
        'header',
        { class: 'masthead' },
        h('h1', {}, copy['game.title']),
        h('p', { class: 'tagline' }, copy['game.tagline']),
      ),
      onContinue && h(
        'div',
        { class: 'resume' },
        h('span', {}, copy['create.continueNote']),
        h('button', { type: 'button', class: 'btn', onClick: onContinue }, copy['create.continue']),
      ),
      h(
        'div',
        { class: 'creation-grid' },
        h(
          'aside',
          { class: 'preview' },
          stage,
          h('label', { for: 'hero-name' }, copy['create.name']),
          nameInput,
          statList,
        ),
        h('div', { class: 'choices-col' }, h('h2', {}, copy['create.race']), raceGroup),
        h('div', { class: 'choices-col' }, h('h2', {}, copy['create.class']), classGroup),
      ),
      h(
        'footer',
        { class: 'creation-foot' },
        h('button', { type: 'button', class: 'btn primary', onClick: begin }, copy['create.begin']),
        onGallery && h('button', { type: 'button', class: 'btn quiet', onClick: onGallery }, copy['gallery.heading']),
      ),
    ),
  );
  refresh();
  nameInput.focus({ preventScroll: true });
  // What the player has picked so far, so a redraw can keep it.
  return { current: () => ({ race: pick.race, cls: pick.cls, name }) };
}
