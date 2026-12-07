import { test } from 'node:test';
import assert from 'node:assert/strict';
import { installDom } from './helpers/fake-dom.mjs';
import { setLanguage } from '../src/text/index.js';
import { SOUND_NAMES } from '../src/audio.js';
import en from '../src/text/en.js';
import tr from '../src/text/tr.js';

const { checkChip, rollLine, luckOf, renderBlock, stepSound } = await import('../src/ui/scene.js');

const speaker = { name: 'Wren', race: 'keepborn', cls: 'speaker', points: { presence: 1, luck: 2 } };

test('a check tag on a choice reads as stat and difficulty', () => {
  setLanguage('en');
  assert.equal(checkChip(['check:presence:17']), 'Presence · hard');
  assert.equal(checkChip(['other', 'check: wits : 9']), 'Wits · easy');
  assert.equal(checkChip(['check:might:13']), 'Might · normal');
  assert.equal(checkChip([]), null);
  assert.equal(checkChip(['check:charm:13']), null);
  setLanguage('tr');
  assert.equal(checkChip(['check:presence:17']), 'Söz · zor');
  assert.equal(checkChip(['check:nerve:13']), 'Yürek · orta');
  assert.equal(checkChip(['check:luck:9']), 'Şans · kolay');
  setLanguage('en');
});

test('the roll line shows a class or race bonus when there is one', () => {
  setLanguage('en');
  const tagged = { stat: 'presence', dc: 17, d20: 11, bonus: 6, tagBonus: 2, tag: 'persuade', total: 17, success: true };
  assert.equal(rollLine(tagged, speaker), 'Presence check: d20 11 + 4 + 2 (Speaker) = 17 against 17, success');
  const race = { stat: 'presence', dc: 13, d20: 5, bonus: 4, tagBonus: 2, tag: 'villagers_trust', total: 9, success: false };
  assert.equal(rollLine(race, speaker), 'Presence check: d20 5 + 2 + 2 (Keepborn) = 9 against 13, failure');
  const plain = { stat: 'luck', dc: 13, d20: 8, bonus: 4, tagBonus: 0, tag: null, total: 12, success: false };
  assert.equal(rollLine(plain, speaker), 'Luck check: d20 8 + 4 = 12 against 13, failure');
  setLanguage('tr');
  assert.equal(rollLine(tagged, speaker), 'Söz sınaması: d20 11 + 4 + 2 (Arabulucu) = 17, zorluk 17, başarı');
  setLanguage('en');
});

test('luck tags are read from a line', () => {
  assert.equal(luckOf(['luck:good']), 'good');
  assert.equal(luckOf(['bg:well', 'luck: bad']), 'bad');
  assert.equal(luckOf(['luck:none']), null);
  assert.equal(luckOf([]), null);
});

test('good and bad luck lines each get their own badge', () => {
  setLanguage('en');
  installDom();
  const step = {
    rolls: [{ stat: 'luck', dc: 13, d20: 15, bonus: 4, tagBonus: 0, tag: null, total: 19, success: true }],
    lines: [
      { text: 'The rope holds.', tags: ['luck:good'] },
      { text: 'Plain words.', tags: [] },
      { text: 'The lamp goes out.', tags: ['luck:bad'] },
    ],
  };
  const block = renderBlock(step, 'Pull', speaker);
  const badges = block.querySelectorAll('.luck-badge');
  assert.equal(badges.length, 2);
  assert.equal(badges[0].dataset.luck, 'good');
  assert.equal(badges[1].dataset.luck, 'bad');
  assert.match(badges[0].textContent, /Luck/);
  assert.notEqual(badges[0].textContent, badges[1].textContent);
  const lines = block.querySelectorAll('.line');
  assert.equal(lines.length, 3);
  assert.equal(lines[0].dataset.luck, 'good');
  assert.equal(lines[1].dataset.luck, undefined);
  assert.equal(lines[2].dataset.luck, 'bad');
  // the badge sits right before its line
  const kids = block.children;
  assert.equal(kids[kids.indexOf(lines[0]) - 1], badges[0]);
  assert.match(block.querySelector('.roll').textContent, /^Luck check/);
});

test('a choice with a check tag shows the chip before its words', async () => {
  setLanguage('en');
  const { choiceButton } = await import('../src/ui/scene.js');
  installDom();
  const b = choiceButton({ index: 0, text: 'Talk him down', tags: ['check:presence:17'] }, 0, () => {});
  const chip = b.querySelector('.check');
  assert.equal(chip.textContent, 'Presence · hard');
  assert.match(b.textContent, /Presence · hard.*Talk him down/);
  const bare = choiceButton({ index: 1, text: 'Leave', tags: [] }, 1, () => {});
  assert.equal(bare.querySelector('.check'), null);
});

test('luck plays its own sound, a plain failure still plays the hit', () => {
  assert.ok(SOUND_NAMES.includes('luck-good'));
  assert.ok(SOUND_NAMES.includes('luck-bad'));
  const fail = { stat: 'might', success: false };
  assert.equal(stepSound({ tags: ['luck:good'], rolls: [{ ...fail, success: true }] }), 'luck-good');
  assert.equal(stepSound({ tags: ['luck:bad'], rolls: [fail] }), 'luck-bad');
  assert.equal(stepSound({ tags: [], rolls: [fail] }), 'hit');
  assert.equal(stepSound({ tags: ['luck:none'], rolls: [] }), null);
  assert.equal(stepSound({ tags: [], rolls: [] }), null);
});

test('every new interface string exists in both languages', () => {
  const keys = ['create.add', 'create.take', 'create.you', 'create.fromNone', 'create.pointsMany', 'create.pointsOne', 'create.pointsDone',
    'create.pointsHelp', 'create.beginBlocked', 'scene.check', 'scene.rollLineTag', 'check.easy', 'check.normal', 'check.hard',
    'luck.badge', 'luck.good', 'luck.bad'];
  for (const k of keys) {
    assert.ok(en[k], `en ${k}`);
    assert.ok(tr[k], `tr ${k}`);
  }
});

test('the check chip and the roll line follow the chosen difficulty', () => {
  setLanguage('en');
  assert.equal(checkChip(['check:presence:13'], 'still'), 'Presence · easy');
  assert.equal(checkChip(['check:presence:13'], 'rising'), 'Presence · normal');
  assert.equal(checkChip(['check:presence:13'], 'black'), 'Presence · hard');
  assert.equal(checkChip(['check:presence:13']), 'Presence · normal');
  assert.equal(checkChip(['check:wits:17'], 'still'), 'Wits · normal');
  setLanguage('tr');
  assert.equal(checkChip(['check:wits:9'], 'black'), 'Akıl · orta');
  setLanguage('en');
});
