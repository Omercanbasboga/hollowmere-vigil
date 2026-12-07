import { h } from './dom.js';
import { createSprite, layersFor, loadSheet } from './portrait.js';
import { statsOf, STAT_NAMES, TRAITS } from '../rules/traits.js';
import { difficultyOf, shiftDc } from '../rules/dice.js';
import { tagValue } from '../engine.js';
import { reveal } from './reveal.js';
import { createFx } from './fx.js';
import { viewFrom } from '../save.js';
import copy, { t } from '../text/index.js';

const BANNER = { w: 160, h: 90 };

// The race or class a tag comes from, for the roll line.
function tagSource(tag, character) {
  if (!tag || !character) return null;
  if (TRAITS[character.cls]?.tags.includes(tag)) return copy[`class.${character.cls}`];
  if (TRAITS[character.race]?.tags.includes(tag)) return copy[`race.${character.race}`];
  return null;
}

// `bonus` already holds the tag bonus; it is split out again when there is one.
export function rollLine(r, character) {
  const values = {
    stat: copy[`stat.${r.stat}`] ?? r.stat,
    d20: r.d20,
    bonus: r.bonus,
    total: r.total,
    dc: r.dc,
    result: t(r.success ? 'scene.rollSuccess' : 'scene.rollFail'),
  };
  if (!r.tagBonus) return t('scene.rollLine', values);
  const source = tagSource(r.tag, character) ?? r.tag;
  return t('scene.rollLineTag', { ...values, bonus: r.bonus - r.tagBonus, tagBonus: r.tagBonus, source });
}

// "# check:presence:17" on a choice -> "Presence · hard".
export function checkChip(tags = [], difficulty) {
  for (const tag of tags) {
    const [kind, stat, dc] = tag.split(':').map((p) => p.trim());
    if (kind !== 'check' || !STAT_NAMES.includes(stat) || !Number.isFinite(Number(dc))) continue;
    return t('scene.check', { stat: copy[`stat.${stat}`], level: copy[`check.${difficultyOf(shiftDc(Number(dc), difficulty))}`] });
  }
  return null;
}

// 'good' or 'bad' for a line tagged "# luck:good" / "# luck:bad".
export function luckOf(tags = []) {
  for (const tag of tags) {
    const [kind, value] = tag.split(':').map((p) => p.trim());
    if (kind === 'luck' && (value === 'good' || value === 'bad')) return value;
  }
  return null;
}

// Luck has its own sound, so it is not mistaken for a plain failed roll.
export function stepSound(step) {
  const luck = luckOf(step.tags ?? []);
  if (luck) return `luck-${luck}`;
  return step.rolls?.some((r) => !r.success) ? 'hit' : null;
}

export function renderBlock(step, echo, character) {
  const block = h('div', { class: 'block' });
  if (echo) block.append(h('p', { class: 'echo' }, echo));
  for (const r of step.rolls ?? []) block.append(h('p', { class: 'roll', 'data-success': r.success ? 'yes' : 'no' }, rollLine(r, character)));
  for (const line of step.lines) {
    const luck = luckOf(line.tags);
    if (luck) {
      block.append(h(
        'p',
        { class: 'luck-badge', 'data-luck': luck },
        h('span', { 'aria-hidden': 'true' }, copy['luck.badge']),
        h('span', { class: 'sr-only' }, copy[`luck.${luck}`]),
      ));
    }
    block.append(h('p', { class: line.tags.includes('dejavu') ? 'line dejavu' : 'line', 'data-luck': luck ?? undefined }, line.text));
  }
  return block;
}

export function choiceButton(c, i, onPick, difficulty) {
  const chip = checkChip(c.tags, difficulty);
  return h(
    'button',
    { type: 'button', class: 'choice', onClick: (e) => { e.stopPropagation(); onPick(c); } },
    h('kbd', {}, String(i + 1)),
    h('span', {}, chip && h('span', { class: 'check' }, chip), chip && ' ', c.text),
  );
}

// Plays one game in `root`. Callbacks: onStep(game, step, view) after every step,
// onAgain(), onGallery(). `view` is the banner and portraits a resumed run starts with.
export function renderScene(root, { game, character, resumed = false, view: savedView, audio, settings, onStep, onAgain, onGallery }) {
  const reduceMotion = matchMedia('(prefers-reduced-motion: reduce)').matches;
  const view = viewFrom({ view: savedView });
  let revealing = null;
  const stats = statsOf(character);
  const portraitScale = matchMedia('(max-width: 720px)').matches ? 3 : 5;
  let playerSprite = createSprite({ layers: layersFor(character, 'calm'), scale: portraitScale });
  const otherSlot = h('div', { class: 'other-portrait', hidden: true });
  const banner = h('div', { class: 'banner', 'aria-hidden': 'true' });
  const log = h('div', { class: 'log', 'aria-live': 'polite' });
  const choiceList = h('ol', { class: 'choice-list' });
  const heroKind = h('p', { class: 'hero-kind' });
  const statList = h('dl', { class: 'stat-list compact' });
  let endingStep = null;
  const portraitFrame = h('div', { class: 'portrait-frame' }, playerSprite.canvas);

  let bannerSprite = null;
  let bannerName = null;
  const fx = createFx(banner, { reduceMotion, isAlive: () => banner.isConnected && sceneIsShown() });

  function fitBanner() {
    if (!banner.isConnected) { window.removeEventListener('resize', fitBanner); fx.destroy(); return; }
    if (!bannerSprite) return;
    // The box shrinks to the picture, so measure the column it sits in (minus the 2px borders).
    const room = (banner.parentElement?.clientWidth || BANNER.w + 4) - 4;
    const scale = Math.max(1, Math.min(6, Math.floor(room / BANNER.w)));
    bannerSprite.setScale(scale);
    fx.setScale(scale);
  }
  window.addEventListener('resize', fitBanner);

  function setBackground(name) {
    if (name === bannerName) return;
    bannerName = name;
    view.bg = name;
    const sprite = createSprite({ layers: [name], scale: 1, size: BANNER, silhouette: false });
    bannerSprite?.canvas.remove();
    bannerSprite = sprite;
    banner.prepend(sprite.canvas);
    fx.setScene(name);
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
    view.player = state;
  }

  // One step can name several portraits, and sheets load slowly, so only the last one counts.
  let otherWanted = 0;
  async function setOther(who, state) {
    const wanted = ++otherWanted;
    view.other = who === 'none' ? null : { who, state };
    if (who === 'none') {
      otherSlot.hidden = true;
      return;
    }
    const sheet = await loadSheet(`${who}-${state}`) ?? await loadSheet(who);
    if (wanted !== otherWanted) return;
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
      if (tag.startsWith('sfx:')) audio?.play(tag.slice(4).trim());
      if (!tag.startsWith('portrait:')) continue;
      const [, who, state = 'calm'] = tag.split(':').map((p) => p.trim());
      if (who === 'player') setPlayerState(state);
      else setOther(who, state);
    }
  }

  function addBlock(step, echo) {
    const block = renderBlock(step, echo, character);
    for (const old of log.querySelectorAll('.block:not(.old)')) old.classList.add('old');
    log.append(block);
    block.scrollIntoView({ block: 'start', behavior: reduceMotion ? 'auto' : 'smooth' });
    return block;
  }

  // Everything on the rail that is words, so a language switch can redo it.
  function drawRail() {
    heroKind.textContent = `${copy[`race.${character.race}`]} ${copy[`class.${character.cls}`]}`;
    statList.replaceChildren(...STAT_NAMES.flatMap((n) => [h('dt', {}, copy[`stat.${n}`]), h('dd', {}, String(stats[n]))]));
  }

  function addEnding(step) {
    endingStep = step;
    const id = step.ending;
    const n = String(Number(id.replace(/\D/g, '')) || 0).padStart(2, '0');
    log.append(h(
      'div',
      { class: 'ending-panel' },
      h('h2', {}, copy['ending.heading']),
      h('p', { class: 'ending-slot' }, copy[`ending.${n}.title`] ?? t('ending.slot', { n: Number(n) })),
      h(
        'div',
        { class: 'ending-actions' },
        h('button', { type: 'button', class: 'btn primary', onClick: onAgain }, copy['ending.again']),
        h('button', { type: 'button', class: 'btn', onClick: onGallery }, copy['ending.gallery']),
      ),
    ));
  }

  function showChoices(choices) {
    choiceList.replaceChildren(...choices.map((c, i) => h('li', {}, choiceButton(c, i, pick, character.difficulty))));
  }

  function show(step, echo) {
    applyTags(step.tags);
    const sound = stepSound(step);
    if (sound) audio?.play(sound);
    const luck = luckOf(step.tags ?? []);
    if (luck) fx.flash(luck);
    const block = step.lines.length || step.rolls?.length || echo ? addBlock(step, echo) : null;
    onStep?.(game, step, view);
    let done = false;
    const finish = () => {
      if (done) return;
      done = true;
      revealing = null;
      finishShown = null;
      if (!sceneIsShown()) return;
      if (step.ending) {
        choiceList.replaceChildren();
        addEnding(step);
      } else {
        showChoices(step.choices);
      }
    };
    const lines = block ? [...block.querySelectorAll('.line')] : [];
    if (!lines.length || !settings) {
      finish();
      return;
    }
    // Choices wait until the text is out; any click or key skips ahead.
    choiceList.replaceChildren();
    revealing = reveal(lines, settings.values.speed, { reduceMotion, isAlive: sceneIsShown });
    finishShown = finish;
    revealing.done.then(finish);
  }

  // `root` stays in the page for every screen, so ask the scene's own content.
  function sceneIsShown() { return choiceList.isConnected; }

  // The choices or ending of the step still being revealed, if any.
  let finishShown = null;

  function skipReveal() {
    if (!revealing) return false;
    revealing.skip();
    return true;
  }

  function pick(choice) {
    audio?.play('click');
    choiceList.replaceChildren();
    game.choose(choice.index);
    show(game.step(), choice.text);
  }

  const onKey = (e) => {
    if (!sceneIsShown()) { document.removeEventListener('keydown', onKey); return; }
    if (e.ctrlKey || e.metaKey || e.altKey || e.target.closest?.('input, textarea, dialog')) return;
    if (document.querySelector('dialog[open]')) return;
    if (e.key === 'Shift' || e.key === 'Tab') return;
    // The first key press only shows the rest of the text; the next one picks.
    if (skipReveal()) return;
    const n = Number(e.key);
    if (n >= 1 && n <= 9) choiceList.querySelectorAll('.choice')[n - 1]?.click();
  };
  document.addEventListener('keydown', onKey);

  drawRail();
  root.replaceChildren(
    h(
      'section',
      { class: 'scene' },
      h(
        'aside',
        { class: 'rail' },
        portraitFrame,
        h('p', { class: 'hero-name' }, character.name),
        heroKind,
        statList,
        otherSlot,
      ),
      h('div', { class: 'main', onClick: skipReveal }, banner, log, choiceList),
    ),
  );

  if (resumed) {
    if (view.bg) setBackground(view.bg);
    if (view.player !== 'calm') setPlayerState(view.player);
    if (view.other) setOther(view.other.who, view.other.state);
  }

  if (resumed) {
    log.append(h('div', { class: 'block' }, h('p', { class: 'line' }, copy['scene.resumed'])));
    show({ lines: [], tags: [], rolls: [], choices: game.currentChoices() });
  } else {
    show(game.step());
  }

  return {
    // Moves the run into the other language's story and redraws the words on screen.
    // The text already in the log stays as it was written.
    switchLanguage(storyJson) {
      // Finish the step on screen now, so its old-language choices are not drawn later.
      skipReveal();
      finishShown?.();
      const how = game.switchStory(storyJson);
      drawRail();
      if (endingStep) {
        log.querySelector('.ending-panel')?.remove();
        addEnding(endingStep);
      } else if (how === 'restarted') {
        show(game.step());
      } else {
        const choices = game.currentChoices();
        showChoices(choices);
        onStep?.(game, { lines: [], tags: [], rolls: [], choices }, view);
      }
    },
  };
}
