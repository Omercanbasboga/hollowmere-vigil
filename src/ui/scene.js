import { h } from './dom.js';
import { createSprite, layersFor, loadSheet } from './portrait.js';
import { statsOf, STAT_NAMES } from '../rules/traits.js';
import { tagValue } from '../engine.js';
import en, { t } from '../text/en.js';

const BANNER = { w: 160, h: 90 };

function rollLine(r) {
  return t('scene.rollLine', {
    stat: en[`stat.${r.stat}`] ?? r.stat,
    d20: r.d20,
    bonus: r.bonus,
    total: r.total,
    dc: r.dc,
    result: t(r.success ? 'scene.rollSuccess' : 'scene.rollFail'),
  });
}

// Plays one game in `root`. Callbacks: onProgress(game) after every step with choices,
// onEnded(ending), onAgain(), onGallery().
export function renderScene(root, { game, character, resumed = false, onProgress, onAgain, onGallery }) {
  const stats = statsOf(character);
  const portraitScale = matchMedia('(max-width: 720px)').matches ? 3 : 5;
  let playerSprite = createSprite({ layers: layersFor(character, 'calm'), scale: portraitScale });
  const otherSlot = h('div', { class: 'other-portrait', hidden: true });
  const banner = h('div', { class: 'banner', 'aria-hidden': 'true' });
  const log = h('div', { class: 'log', 'aria-live': 'polite' });
  const choiceList = h('ol', { class: 'choice-list' });
  const portraitFrame = h('div', { class: 'portrait-frame' }, playerSprite.canvas);

  let bannerSprite = null;
  let bannerName = null;

  function fitBanner() {
    if (!bannerSprite) return;
    const room = banner.clientWidth || BANNER.w;
    bannerSprite.setScale(Math.min(room, 960) / BANNER.w);
  }
  window.addEventListener('resize', fitBanner);

  function setBackground(name) {
    if (name === bannerName) return;
    bannerName = name;
    const sprite = createSprite({ layers: [name], scale: 1, size: BANNER, silhouette: false });
    bannerSprite = sprite;
    banner.replaceChildren(sprite.canvas);
    sprite.ready.then(() => {
      if (bannerSprite !== sprite) return;
      const found = sprite.sheets.length > 0;
      banner.classList.toggle('empty', !found);
      fitBanner();
    });
    fitBanner();
  }

  function setPlayerState(state) {
    const next = createSprite({ layers: layersFor(character, state), scale: portraitScale });
    playerSprite = next;
    portraitFrame.replaceChildren(next.canvas);
    portraitFrame.dataset.state = state;
  }

  async function setOther(who, state) {
    if (who === 'none') {
      otherSlot.hidden = true;
      return;
    }
    const sheet = await loadSheet(`${who}-${state}`) ?? await loadSheet(who);
    if (!sheet) {
      otherSlot.hidden = true;
      return;
    }
    const sprite = createSprite({ layers: [sheet.name], scale: 3 });
    otherSlot.replaceChildren(sprite.canvas, h('span', { class: 'other-name' }, who.replace(/-/g, ' ')));
    otherSlot.hidden = false;
  }

  function applyTags(tags) {
    const bg = tagValue(tags, 'bg');
    if (bg) setBackground(bg);
    for (const tag of tags) {
      if (!tag.startsWith('portrait:')) continue;
      const [, who, state = 'calm'] = tag.split(':').map((p) => p.trim());
      if (who === 'player') setPlayerState(state);
      else setOther(who, state);
    }
  }

  function addBlock(step, echo) {
    const block = h('div', { class: 'block' });
    if (echo) block.append(h('p', { class: 'echo' }, echo));
    for (const r of step.rolls ?? []) block.append(h('p', { class: 'roll', 'data-success': r.success ? 'yes' : 'no' }, rollLine(r)));
    for (const line of step.lines) {
      block.append(h('p', { class: line.tags.includes('dejavu') ? 'line dejavu' : 'line' }, line.text));
    }
    for (const old of log.querySelectorAll('.block:not(.old)')) old.classList.add('old');
    log.append(block);
    block.scrollIntoView({ block: 'start', behavior: matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth' });
  }

  function addEnding(step) {
    const id = step.ending;
    const n = Number(id.replace(/\D/g, '')) || 0;
    log.append(h(
      'div',
      { class: 'ending-panel' },
      h('h2', {}, en['ending.heading']),
      h('p', { class: 'ending-slot' }, t('ending.slot', { n })),
      h(
        'div',
        { class: 'ending-actions' },
        h('button', { type: 'button', class: 'btn primary', onClick: onAgain }, en['ending.again']),
        h('button', { type: 'button', class: 'btn', onClick: onGallery }, en['ending.gallery']),
      ),
    ));
  }

  function showChoices(choices) {
    choiceList.replaceChildren(...choices.map((c, i) => h(
      'li',
      {},
      h('button', { type: 'button', class: 'choice', onClick: () => pick(c) }, h('kbd', {}, String(i + 1)), h('span', {}, c.text)),
    )));
  }

  function show(step, echo) {
    applyTags(step.tags);
    if (step.lines.length || step.rolls?.length || echo) addBlock(step, echo);
    if (step.ending) {
      choiceList.replaceChildren();
      addEnding(step);
      return;
    }
    showChoices(step.choices);
    onProgress?.(game);
  }

  function pick(choice) {
    choiceList.replaceChildren();
    game.choose(choice.index);
    show(game.step(), choice.text);
  }

  const onKey = (e) => {
    if (!root.isConnected) { document.removeEventListener('keydown', onKey); return; }
    if (e.ctrlKey || e.metaKey || e.altKey || e.target.closest?.('input, textarea')) return;
    const n = Number(e.key);
    if (n >= 1 && n <= 9) choiceList.querySelectorAll('.choice')[n - 1]?.click();
  };
  document.addEventListener('keydown', onKey);

  root.replaceChildren(
    h(
      'section',
      { class: 'scene' },
      h(
        'aside',
        { class: 'rail' },
        portraitFrame,
        h('p', { class: 'hero-name' }, character.name),
        h('p', { class: 'hero-kind' }, `${en[`race.${character.race}`]} ${en[`class.${character.cls}`]}`),
        h('dl', { class: 'stat-list compact' }, STAT_NAMES.flatMap((n) => [h('dt', {}, en[`stat.${n}`]), h('dd', {}, String(stats[n]))])),
        otherSlot,
      ),
      h('div', { class: 'main' }, banner, log, choiceList),
    ),
  );

  if (resumed) {
    log.append(h('div', { class: 'block' }, h('p', { class: 'line' }, en['scene.resumed'])));
    show({ lines: [], tags: [], rolls: [], choices: game.story.currentChoices.map((c) => ({ index: c.index, text: c.text, tags: [] })) });
  } else {
    show(game.step());
  }
}
