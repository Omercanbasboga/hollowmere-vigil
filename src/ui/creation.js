import { h } from './dom.js';
import { createSprite, layersFor } from './portrait.js';
import { TRAITS, STATS, STAT_NAMES, ALLOCATION, statsOf } from '../rules/traits.js';
import { DIFFICULTIES, difficultyKey } from '../rules/dice.js';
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

function difficultyCard(id, selected, onPick) {
  return h(
    'button',
    { type: 'button', class: 'trait-card difficulty-card', role: 'radio', 'aria-checked': selected ? 'true' : 'false', 'data-id': id, onClick: () => onPick(id) },
    h('span', { class: 'trait-name' }, copy[`difficulty.${id}`]),
    h('span', { class: 'difficulty-line' }, copy[`difficulty.${id}.line`]),
  );
}

// Points from a redraw, kept only if they could have been spent here.
function startingPoints(given) {
  const points = Object.fromEntries(STAT_NAMES.map((n) => [n, 0]));
  if (!given || typeof given !== 'object') return points;
  let sum = 0;
  for (const n of STAT_NAMES) {
    const v = given[n] ?? 0;
    if (!Number.isInteger(v) || v < 0 || v > ALLOCATION.perStatMax) return Object.fromEntries(STAT_NAMES.map((k) => [k, 0]));
    points[n] = v;
    sum += v;
  }
  return sum <= ALLOCATION.total ? points : Object.fromEntries(STAT_NAMES.map((k) => [k, 0]));
}

// "Keepborn +1, Speaker +2, you +1": where a stat's value comes from.
function breakdown(pick, points, n) {
  const parts = [];
  const race = STATS[pick.race][n];
  const cls = STATS[pick.cls][n];
  if (race) parts.push(`${copy[`race.${pick.race}`]} +${race}`);
  if (cls) parts.push(`${copy[`class.${pick.cls}`]} +${cls}`);
  if (points[n]) parts.push(`${copy['create.you']} +${points[n]}`);
  return parts.length ? parts.join(', ') : copy['create.fromNone'];
}

// Five slots per stat: race and class first, then the player's own.
function pips(base, mine) {
  const slots = [];
  for (let i = 0; i < 5; i++) slots.push(h('i', { class: i < base ? 'pip base' : i < base + mine ? 'pip mine' : 'pip' }));
  return h('span', { class: 'pip-row', 'aria-hidden': 'true' }, slots);
}

// Calls onStart(character) when the player begins. onContinue is optional.
// `initial` ({race, cls, name, points, difficulty}) fills the form again after a redraw.
export function renderCreation(root, { onStart, onContinue, onGallery, initial, audio }) {
  const pick = { race: initial?.race ?? 'fenfolk', cls: initial?.cls ?? 'speaker' };
  let difficulty = difficultyKey(initial?.difficulty);
  let name = initial?.name ?? '';
  const points = startingPoints(initial?.points);
  const left = () => ALLOCATION.total - STAT_NAMES.reduce((sum, n) => sum + points[n], 0);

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
  const statRows = h('div', { class: 'stat-rows' });
  const counter = h('p', { class: 'points-left', 'aria-live': 'polite' });
  const beginNote = h('p', { id: 'begin-note', class: 'begin-note' }, copy['create.beginBlocked']);
  const beginButton = h('button', { type: 'button', class: 'btn primary begin', 'aria-describedby': 'begin-note', onClick: () => begin() }, copy['create.begin']);
  let sprite = null;

  const raceGroup = h('div', { class: 'trait-list', role: 'radiogroup', 'aria-label': t('create.race') });
  const classGroup = h('div', { class: 'trait-list', role: 'radiogroup', 'aria-label': t('create.class') });

  const difficultyGroup = h('div', { class: 'trait-list difficulty-list', role: 'radiogroup', 'aria-label': t('create.difficulty') });

  // Redrawing a group drops the focused card, so put focus back on the picked one.
  function redraw(group, cards) {
    const had = group.contains(document.activeElement);
    group.replaceChildren(...cards);
    if (had) group.querySelector('[aria-checked="true"]')?.focus();
  }

  function drawDifficulty() {
    redraw(difficultyGroup, DIFFICULTIES.map((id) => difficultyCard(id, difficulty === id, (v) => { difficulty = v; audio?.play('select'); drawDifficulty(); })));
  }

  function refresh() {
    drawDifficulty();
    redraw(raceGroup, RACES.map((id) => traitCard('race', id, pick.race === id, (v) => { pick.race = v; audio?.play('select'); refresh(); })));
    redraw(classGroup, CLASSES.map((id) => traitCard('class', id, pick.cls === id, (v) => { pick.cls = v; audio?.play('select'); refresh(); })));
    const scale = window.matchMedia('(max-width: 720px)').matches ? 4 : 5;
    sprite = createSprite({ layers: layersFor({ race: pick.race, cls: pick.cls }), scale });
    stage.replaceChildren(sprite.canvas);
    drawPoints();
  }

  // aria-disabled rather than disabled, so a button keeps focus when it runs out
  // and Start can still be reached and explain itself.
  const stepButton = (kind, label, enabled, onPress) => h('button', {
    type: 'button',
    class: `step ${kind}`,
    'aria-label': label,
    'aria-disabled': enabled ? 'false' : 'true',
    onClick: () => { if (enabled) onPress(); },
  }, kind === 'add' ? '+' : '−');

  function drawPoints() {
    const base = statsOf({ race: pick.race, cls: pick.cls });
    const free = left();
    const focused = document.activeElement?.closest?.('.stat-row button');
    const refocus = focused && `.stat-row[data-stat="${focused.closest('.stat-row').getAttribute('data-stat')}"] .${focused.classList.contains('add') ? 'add' : 'take'}`;
    statRows.replaceChildren(...STAT_NAMES.map((n) => {
      const stat = copy[`stat.${n}`];
      const change = (by) => { points[n] += by; audio?.play('select'); drawPoints(); };
      return h(
        'div',
        { class: 'stat-row', role: 'group', 'aria-label': stat, 'data-stat': n },
        h('span', { class: 'stat-name' }, stat),
        h('span', { class: 'stat-from' }, breakdown(pick, points, n)),
        pips(base[n], points[n]),
        h(
          'span',
          { class: 'stat-steps' },
          stepButton('take', t('create.take', { stat }), points[n] > 0, () => change(-1)),
          h('span', { class: 'stat-total' }, String(base[n] + points[n])),
          stepButton('add', t('create.add', { stat }), free > 0 && points[n] < ALLOCATION.perStatMax, () => change(1)),
        ),
      );
    }));
    if (refocus) statRows.querySelector(refocus)?.focus();
    counter.textContent = free === 0 ? copy['create.pointsDone'] : free === 1 ? copy['create.pointsOne'] : t('create.pointsMany', { n: free });
    counter.classList.toggle('done', free === 0);
    beginButton.setAttribute('aria-disabled', free === 0 ? 'false' : 'true');
    beginNote.hidden = free === 0;
  }

  const begin = () => {
    if (left() !== 0) {
      // Point the player at what is missing instead of starting.
      beginNote.classList.remove('nudge');
      void beginNote.offsetWidth;
      beginNote.classList.add('nudge');
      return;
    }
    audio?.play('click');
    onStart({
      name: name.trim() || t('create.defaultName'),
      race: pick.race,
      cls: pick.cls,
      points: { ...points },
      difficulty,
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
          h('div', { class: 'points' }, counter, h('p', { class: 'points-help' }, copy['create.pointsHelp']), statRows),
        ),
        h('div', { class: 'choices-col' }, h('h2', {}, copy['create.race']), raceGroup),
        h('div', { class: 'choices-col' }, h('h2', {}, copy['create.class']), classGroup),
      ),
      h('div', { class: 'difficulty-block' }, h('h2', {}, copy['create.difficulty']), difficultyGroup),
      h(
        'footer',
        { class: 'creation-foot' },
        beginButton,
        onGallery && h('button', { type: 'button', class: 'btn quiet', onClick: onGallery }, copy['gallery.heading']),
        beginNote,
      ),
    ),
  );
  refresh();
  nameInput.focus({ preventScroll: true });
  // What the player has picked so far, so a redraw can keep it.
  return { current: () => ({ race: pick.race, cls: pick.cls, name, points: { ...points }, difficulty }) };
}
