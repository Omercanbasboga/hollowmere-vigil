// d20 plus a stat against a difficulty. A natural 1 or 20 settles it.
export function roll(stat, dc, rng = Math.random) {
  const d20 = Math.floor(rng() * 20) + 1;
  const total = d20 + stat;
  const success = d20 === 20 || (d20 !== 1 && total >= dc);
  return { d20, total, success };
}
