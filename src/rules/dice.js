export const DC = { easy: 9, normal: 13, hard: 17 };

// Still Water makes every check easier by 3, Black Water harder by 3.
export const DIFFICULTIES = ['still', 'rising', 'black'];
const DC_SHIFT = { still: -3, rising: 0, black: 3 };

// Anything unknown, including a character from an older save, is Rising Water.
export function difficultyKey(value) {
  return DIFFICULTIES.includes(value) ? value : 'rising';
}

export const shiftDc = (dc, difficulty) => dc + DC_SHIFT[difficultyKey(difficulty)];

// The word the player sees for a DC.
export function difficultyOf(dc) {
  if (dc <= 10) return 'easy';
  if (dc <= 14) return 'normal';
  return 'hard';
}

// d20 plus twice the stat, plus any class bonus, against a difficulty.
// A natural 1 or 20 settles it.
export function rollCheck(stat, dc, rng = Math.random, tagBonus = 0) {
  const d20 = Math.floor(rng() * 20) + 1;
  const bonus = 2 * stat + tagBonus;
  const total = d20 + bonus;
  const success = d20 === 20 || (d20 !== 1 && total >= dc);
  return { d20, bonus, total, success };
}

export const roll = (stat, dc, rng = Math.random, tagBonus = 0) => rollCheck(stat, dc, rng, tagBonus);
