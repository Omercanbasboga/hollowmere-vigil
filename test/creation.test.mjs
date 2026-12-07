import { test } from 'node:test';
import assert from 'node:assert/strict';
import { installDom } from './helpers/fake-dom.mjs';
import { setLanguage } from '../src/text/index.js';
import { validPoints } from '../src/rules/traits.js';

const { renderCreation } = await import('../src/ui/creation.js');

function draw(opts = {}) {
  const { root } = installDom();
  const started = [];
  const form = renderCreation(root, { onStart: (c) => started.push(c), initial: { race: 'keepborn', cls: 'speaker' }, ...opts });
  const q = (sel) => root.querySelector(sel);
  const row = (stat) => q(`.stat-row[data-stat="${stat}"]`);
  const add = (stat) => row(stat).querySelector('.add').click();
  const take = (stat) => row(stat).querySelector('.take').click();
  const off = (el) => el.getAttribute('aria-disabled') === 'true';
  const begin = q('.begin');
  return { root, form, started, q, row, add, take, off, begin };
}

test('Start stays shut, with a reason, until all three points are spent', () => {
  setLanguage('en');
  const ui = draw();
  const counter = ui.q('.points-left');
  assert.equal(counter.getAttribute('aria-live'), 'polite');
  assert.match(counter.textContent, /3/);
  assert.ok(ui.off(ui.begin));
  const note = ui.q('#begin-note');
  assert.equal(ui.begin.getAttribute('aria-describedby'), 'begin-note');
  assert.ok(!note.hidden && note.textContent.length > 0);

  ui.begin.click();
  assert.equal(ui.started.length, 0);

  ui.add('wits');
  ui.add('luck');
  assert.match(counter.textContent, /1/);
  assert.ok(ui.off(ui.begin));
  ui.add('luck');
  assert.ok(!ui.off(ui.begin));
  assert.ok(note.hidden);
  assert.notEqual(counter.textContent, '');

  ui.begin.click();
  assert.equal(ui.started.length, 1);
  assert.ok(validPoints(ui.started[0].points));
  assert.equal(ui.started[0].points.luck, 2);
  assert.equal(ui.started[0].points.wits, 1);
});

test('+ stops at two on a stat and when nothing is left, - stops at zero', () => {
  setLanguage('en');
  const ui = draw();
  const plus = (s) => ui.row(s).querySelector('.add');
  const minus = (s) => ui.row(s).querySelector('.take');
  for (const s of ['might', 'wits', 'nerve', 'presence', 'luck']) assert.ok(ui.off(minus(s)), s);
  ui.add('nerve');
  ui.add('nerve');
  assert.ok(ui.off(plus('nerve')));
  ui.add('nerve');
  assert.equal(ui.form.current().points.nerve, 2);
  ui.add('might');
  for (const s of ['might', 'wits', 'presence', 'luck']) assert.ok(ui.off(plus(s)), s);
  ui.add('wits');
  assert.equal(ui.form.current().points.wits, 0);
  ui.take('might');
  ui.take('might');
  assert.equal(ui.form.current().points.might, 0);
  assert.ok(ui.off(minus('might')));
  assert.ok(!ui.off(plus('wits')));
});

test('every step button is a real labelled button', () => {
  setLanguage('en');
  const ui = draw();
  const steps = ui.root.querySelectorAll('.stat-row button');
  assert.equal(steps.length, 10);
  for (const b of steps) {
    assert.equal(b.tagName, 'BUTTON');
    assert.equal(b.getAttribute('type'), 'button');
    assert.ok(b.getAttribute('aria-label')?.length > 4);
  }
  assert.equal(ui.row('might').querySelector('.add').getAttribute('aria-label'), 'Add a point to Might');
});

test('the breakdown names race, class and your own points', () => {
  setLanguage('en');
  const ui = draw();
  ui.add('presence');
  const presence = ui.row('presence');
  assert.equal(presence.querySelector('.stat-total').textContent, '4');
  assert.equal(presence.querySelector('.stat-from').textContent, 'Keepborn +1, Speaker +2, you +1');
  assert.equal(ui.row('luck').querySelector('.stat-from').textContent, 'nothing yet');
  setLanguage('tr');
  const tr = draw({ initial: { race: 'keepborn', cls: 'speaker', points: { presence: 1, luck: 2 } } });
  assert.equal(tr.row('presence').querySelector('.stat-from').textContent, 'Kale Soyu +1, Arabulucu +2, sen +1');
  assert.equal(tr.row('luck').querySelector('.stat-from').textContent, 'sen +2');
  setLanguage('en');
});

test('changing race or class keeps the points', () => {
  setLanguage('en');
  const ui = draw();
  ui.add('luck');
  ui.add('might');
  ui.root.querySelector('.trait-card[data-id="barrowkin"]').click();
  ui.root.querySelector('.trait-card[data-id="blade"]').click();
  const now = ui.form.current();
  assert.equal(now.race, 'barrowkin');
  assert.equal(now.cls, 'blade');
  assert.deepEqual({ luck: now.points.luck, might: now.points.might }, { luck: 1, might: 1 });
  assert.equal(ui.row('might').querySelector('.stat-total').textContent, '4');
});

test('a redraw (gallery or language) brings the points back', () => {
  setLanguage('en');
  const first = draw();
  first.add('wits');
  first.add('wits');
  first.add('nerve');
  const picked = first.form.current();
  setLanguage('tr');
  const again = draw({ initial: picked });
  assert.deepEqual(again.form.current().points, picked.points);
  assert.ok(!again.off(again.begin));
  assert.match(again.q('.points-left').textContent, /dağıt/i);
  setLanguage('en');
});

test('broken points from a redraw are ignored, not trusted', () => {
  setLanguage('en');
  const ui = draw({ initial: { race: 'ashen', cls: 'rite', points: { luck: 9, wits: -1, charm: 2 } } });
  const p = ui.form.current().points;
  assert.ok(Object.values(p).every((v) => v >= 0 && v <= 2));
  assert.ok(Object.values(p).reduce((a, b) => a + b, 0) <= 3);
  assert.equal(p.charm, undefined);
});

test('difficulty is a radiogroup of three, Rising Water by default, and goes to onStart', () => {
  setLanguage('en');
  const ui = draw();
  const group = ui.q('.difficulty-list');
  assert.equal(group.getAttribute('role'), 'radiogroup');
  assert.ok(group.getAttribute('aria-label'));
  const cards = () => [...group.querySelectorAll('[role="radio"]')];
  assert.deepEqual(cards().map((c) => c.getAttribute('data-id')), ['still', 'rising', 'black']);
  assert.deepEqual(cards().map((c) => c.getAttribute('aria-checked')), ['false', 'true', 'false']);
  const text = cards().map((c) => c.textContent).join('|');
  for (const name of ['Still Water', 'Rising Water', 'Black Water']) assert.ok(text.includes(name), name);
  assert.ok(!/easy|hard|normal/i.test(text));
  cards()[2].click();
  assert.deepEqual(cards().map((c) => c.getAttribute('aria-checked')), ['false', 'false', 'true']);
  assert.equal(ui.form.current().difficulty, 'black');
  ui.add('wits'); ui.add('luck'); ui.add('luck');
  ui.begin.click();
  assert.equal(ui.started[0].difficulty, 'black');
});

test('a redraw keeps the chosen difficulty, and Turkish has the names', () => {
  setLanguage('tr');
  const ui = draw({ initial: { race: 'keepborn', cls: 'speaker', difficulty: 'still' } });
  const cards = [...ui.q('.difficulty-list').querySelectorAll('[role="radio"]')];
  assert.deepEqual(cards.map((c) => c.getAttribute('aria-checked')), ['true', 'false', 'false']);
  const text = cards.map((c) => c.textContent).join('|');
  for (const name of ['Durgun Su', 'Yükselen Su', 'Kara Su']) assert.ok(text.includes(name), name);
  setLanguage('en');
});

test('picking a card from the keyboard leaves focus on that card', () => {
  setLanguage('en');
  const ui = draw();
  for (const sel of ['.difficulty-card[data-id="black"]', '.difficulty-list .trait-card', '[role="radiogroup"] .trait-card']) {
    const card = ui.q(sel);
    card.focus();
    card.click();
    const now = document.activeElement;
    assert.ok(now && now !== card, `${sel}: focus should move to the redrawn card`);
    assert.equal(now.getAttribute('aria-checked'), 'true');
  }
});
