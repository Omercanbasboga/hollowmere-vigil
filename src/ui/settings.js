import { h } from './dom.js';
import { SPEEDS, MUSIC, LANGS } from '../settings.js';
import copy from '../text/index.js';

const cap = (word) => word[0].toUpperCase() + word.slice(1);

// A group of radio-style buttons; `current` marks the selected one.
function choiceRow(label, options, current, onPick) {
  return h(
    'div',
    { class: 'setting', role: 'radiogroup', 'aria-label': label },
    h('span', { class: 'setting-label' }, label),
    h(
      'div',
      { class: 'segmented' },
      options.map(({ value, text }) => h(
        'button',
        {
          type: 'button',
          role: 'radio',
          class: 'seg',
          'data-key': `${options.map((o) => o.value).join()}:${value}`,
          'aria-checked': value === current ? 'true' : 'false',
          onClick: () => onPick(value),
        },
        text,
      )),
    ),
  );
}

// Adds a Settings button and its dialog to the page. `onForget` runs after the
// player confirms; the confirmation happens inside the dialog.
export function mountSettings({ settings, audio, onForget }) {
  const dialog = h('dialog', { class: 'settings', 'aria-labelledby': 'settings-title' });
  const opener = h('button', { type: 'button', class: 'settings-open', onClick: open }, copy['settings.open']);
  let asking = false;
  let forgotten = false;

  function open() {
    asking = false;
    forgotten = false;
    draw();
    dialog.showModal();
  }
  function close() { dialog.close(); }

  function draw() {
    const keep = dialog.querySelector(':focus')?.dataset.key;
    const v = settings.values;
    opener.textContent = copy['settings.open'];
    const change = (patch) => { settings.update(patch); draw(); };
    const volume = h('input', {
      id: 'setting-volume',
      type: 'range',
      min: '0',
      max: '100',
      step: '5',
      value: String(v.volume),
      onInput: (e) => settings.update({ volume: Number(e.target.value) }),
      onChange: () => audio?.play('select'),
    });

    const forget = asking
      ? h(
        'div',
        { class: 'forget-ask', role: 'alertdialog', 'aria-label': copy['settings.forget'] },
        h('p', {}, copy['settings.forgetAsk']),
        h(
          'div',
          { class: 'forget-actions' },
          h('button', { type: 'button', class: 'btn danger', id: 'forget-yes', onClick: () => { forgotten = true; asking = false; onForget(); draw(); } }, copy['settings.forgetConfirm']),
          h('button', { type: 'button', class: 'btn', id: 'forget-no', onClick: () => { asking = false; draw(); document.getElementById('forget-start')?.focus(); } }, copy['settings.forgetCancel']),
        ),
      )
      : h(
        'div',
        { class: 'forget' },
        h('button', { type: 'button', class: 'btn danger-quiet', id: 'forget-start', onClick: () => { asking = true; draw(); document.getElementById('forget-no')?.focus(); } }, copy['settings.forget']),
        h('p', { class: 'note', role: 'status' }, forgotten ? copy['settings.forgotten'] : copy['settings.forgetNote']),
      );

    dialog.replaceChildren(
      h(
        'div',
        { class: 'settings-body' },
        h('h2', { id: 'settings-title' }, copy['settings.heading']),
        choiceRow(
          copy['settings.language'],
          LANGS.map((value) => ({ value, text: copy[`settings.lang${cap(value)}`] })),
          v.lang,
          (lang) => change({ lang }),
        ),
        choiceRow(
          copy['settings.sound'],
          [{ value: true, text: copy['settings.soundOn'] }, { value: false, text: copy['settings.soundOff'] }],
          v.sound,
          (sound) => change({ sound }),
        ),
        h(
          'div',
          { class: 'setting' },
          h('label', { class: 'setting-label', for: 'setting-volume' }, copy['settings.volume']),
          volume,
        ),
        choiceRow(
          copy['settings.music'],
          MUSIC.map((value) => ({ value, text: copy[`settings.music${cap(value)}`] })),
          v.music,
          (music) => change({ music }),
        ),
        choiceRow(
          copy['settings.speed'],
          SPEEDS.map((value) => ({ value, text: copy[`settings.speed${cap(value)}`] })),
          v.speed,
          (speed) => change({ speed }),
        ),
        h('p', { class: 'note' }, copy['settings.speedNote']),
        forget,
        h('button', { type: 'button', class: 'btn primary', id: 'settings-close', onClick: close }, copy['settings.close']),
      ),
    );
    if (keep) [...dialog.querySelectorAll('[data-key]')].find((el) => el.dataset.key === keep)?.focus();
  }

  // A click on the backdrop (the dialog element itself) closes it.
  dialog.addEventListener('click', (e) => { if (e.target === dialog) close(); });
  document.body.append(opener, dialog);
  return { open, close, dialog, opener };
}
