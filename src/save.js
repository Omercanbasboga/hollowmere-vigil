// Decides what to do with the stored mid-run save after each step.
// A finished run must never stay saved, or Continue would play the ending again.
export function persistRun(game, step, store) {
  if (step.ending) store.clear();
  else store.write(game.saveState());
}
