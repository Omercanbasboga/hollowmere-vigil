// Helpers for building animation frames out of text grids.

// Turns an indented template literal into rows of palette characters.
export const grid = (text) => text.trim().split('\n').map((row) => row.trim());

// Returns a copy of rows with patch written over it, top-left corner at x, y.
export function stamp(rows, x, y, patch) {
  const out = rows.slice();
  patch.forEach((line, i) => {
    const row = out[y + i];
    if (row === undefined) throw new Error(`stamp: row ${y + i} is outside the ${rows.length} rows`);
    out[y + i] = row.slice(0, x) + line + row.slice(x + line.length);
  });
  return out;
}

// Moves rows `from` to `to - 1` up by one pixel; row `to - 1` repeats so no gap opens, and the
// rows from `to` down stay where they are. By default everything below `from` moves.
export function lift(rows, from, to = rows.length) {
  return [...rows.slice(0, from - 1), ...rows.slice(from, to), rows[to - 1], ...rows.slice(to)];
}
