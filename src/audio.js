// Sound effects and music, driven by the settings. Everything is optional: if the
// browser refuses to play, the game stays silent and carries on.
const FILES = { click: 'click.mp3', select: 'select.mp3', hit: 'hit.mp3' };
const TRACKS = { theme: 'theme.mp3', ambience: 'ambience.ogg' };
const MUSIC_LEVEL = 0.45;

export const SOUND_NAMES = ['bell', ...Object.keys(FILES)];

export function createAudio(settings) {
  const players = new Map();
  let context = null;
  let playing = null;

  const level = () => settings.values.volume / 100;

  function fileFor(name) {
    if (!players.has(name)) {
      const file = FILES[name] ?? TRACKS[name];
      players.set(name, new Audio(`./audio/${file}`));
    }
    return players.get(name);
  }

  // The bell is made from a few detuned sine tones, so it needs no file.
  function bell() {
    const Ctx = globalThis.AudioContext ?? globalThis.webkitAudioContext;
    if (!Ctx) return;
    context ??= new Ctx();
    context.resume?.();
    const now = context.currentTime;
    const master = context.createGain();
    master.gain.setValueAtTime(0.5 * level(), now);
    master.connect(context.destination);
    for (const [ratio, gain, decay] of [[1, 1, 3.2], [2.4, 0.5, 2.2], [3.9, 0.3, 1.4], [5.4, 0.15, 0.8]]) {
      const osc = context.createOscillator();
      const env = context.createGain();
      osc.type = 'sine';
      osc.frequency.value = 196 * ratio;
      env.gain.setValueAtTime(gain, now);
      env.gain.exponentialRampToValueAtTime(0.0001, now + decay);
      osc.connect(env).connect(master);
      osc.start(now);
      osc.stop(now + decay + 0.05);
    }
  }

  function play(name) {
    if (!settings.values.sound || level() === 0) return;
    try {
      if (name === 'bell') { bell(); return; }
      if (!FILES[name]) return;
      const sound = fileFor(name);
      sound.volume = level();
      sound.currentTime = 0;
      sound.play().catch(() => {});
    } catch { /* no audio available */ }
  }

  // Starts, switches or stops the music to match the settings.
  function syncMusic() {
    try {
      const { sound, music } = settings.values;
      const want = sound && music !== 'off' && level() > 0 ? music : null;
      if (playing && playing !== want) fileFor(playing).pause();
      playing = want;
      if (!want) return;
      const track = fileFor(want);
      track.loop = true;
      track.volume = level() * MUSIC_LEVEL;
      track.play().catch(() => {});
    } catch { /* no audio available */ }
  }

  settings.onChange(syncMusic);
  // Browsers only allow sound after a first click or key press.
  const unlock = () => {
    document.removeEventListener('pointerdown', unlock);
    document.removeEventListener('keydown', unlock);
    syncMusic();
  };
  document.addEventListener('pointerdown', unlock);
  document.addEventListener('keydown', unlock);

  return { play, syncMusic };
}
