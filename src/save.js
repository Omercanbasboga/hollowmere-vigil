// Decides what to do with the stored mid-run save after each step.
// A finished run must never stay saved, or Continue would play the ending again.
// `view` is what the screen shows (banner, portraits), which the story state does not hold.
export function persistRun(game, step, store, view) {
  if (step.ending) {
    store.clear();
    return;
  }
  const state = JSON.parse(game.saveState());
  store.write(JSON.stringify(view ? { ...state, view } : state));
}

// A save is only worth offering when it has a story position and a character.
export function usableSave(saved) {
  return Boolean(saved && typeof saved === 'object' && saved.story && saved.character);
}

// Takes the view out of a stored save, ignoring anything of the wrong shape.
export function viewFrom(saved) {
  const view = saved?.view;
  if (!view || typeof view !== 'object') return { bg: null, player: 'calm', other: null };
  const other = view.other;
  return {
    bg: typeof view.bg === 'string' ? view.bg : null,
    player: typeof view.player === 'string' ? view.player : 'calm',
    other: other && typeof other.who === 'string' && typeof other.state === 'string'
      ? { who: other.who, state: other.state }
      : null,
  };
}
