// Sound effects and music, driven by the settings. Everything is optional: if the
// browser refuses to play, the game stays silent and carries on.
const FILES = { click: 'click.mp3', select: 'select.mp3', hit: 'hit.mp3' };
const TRACKS = { theme: 'theme.mp3', ambience: 'ambience.ogg' };
const MUSIC_LEVEL = 0.45;

// Made in the browser like the bell, so they need no file either.
const SYNTH = ['bell', 'luck-good', 'luck-bad'];

export const SOUND_NAMES = [...SYNTH, ...Object.keys(FILES)];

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

  // A master gain at the current volume, or null when the browser has no Web Audio.
  function output(level0) {
    const Ctx = globalThis.AudioContext ?? globalThis.webkitAudioContext;
    if (!Ctx) return null;
    context ??= new Ctx();
    context.resume?.();
    const master = context.createGain();
    master.gain.setValueAtTime(level0 * level(), context.currentTime);
    master.connect(context.destination);
    return master;
  }

  function tone(master, { type = 'sine', freq, to, start, decay, gain, attack = 0 }) {
    const osc = context.createOscillator();
    const env = context.createGain();
    osc.type = type;
    osc.frequency.setValueAtTime(freq, start);
    if (to) osc.frequency.exponentialRampToValueAtTime(to, start + decay);
    if (attack) {
      env.gain.setValueAtTime(0.0001, start);
      env.gain.exponentialRampToValueAtTime(gain, start + attack);
    } else {
      env.gain.setValueAtTime(gain, start);
    }
    env.gain.exponentialRampToValueAtTime(0.0001, start + decay);
    osc.connect(env).connect(master);
    osc.start(start);
    osc.stop(start + decay + 0.05);
  }

  // The bell is made from a few detuned sine tones.
  function bell() {
    const master = output(0.5);
    if (!master) return;
    const now = context.currentTime;
    for (const [ratio, gain, decay] of [[1, 1, 3.2], [2.4, 0.5, 2.2], [3.9, 0.3, 1.4], [5.4, 0.15, 0.8]]) {
      tone(master, { freq: 196 * ratio, start: now, decay, gain });
    }
  }

  // Good luck: three quick notes climbing a major chord, with a faint shimmer above.
  function luckGood() {
    const master = output(0.32);
    if (!master) return;
    const now = context.currentTime;
    [659.3, 830.6, 1318.5].forEach((freq, i) => {
      const start = now + i * 0.075;
      tone(master, { type: 'triangle', freq, start, decay: 0.55, gain: 0.8, attack: 0.01 });
      tone(master, { freq: freq * 2.01, start, decay: 0.35, gain: 0.18, attack: 0.01 });
    });
  }

  // Bad luck: a low tone sagging down a fifth, with a rough undertone.
  function luckBad() {
    const master = output(0.45);
    if (!master) return;
    const now = context.currentTime;
    tone(master, { freq: 196, to: 130.8, start: now, decay: 0.9, gain: 0.9, attack: 0.03 });
    tone(master, { type: 'triangle', freq: 98.6, to: 65.4, start: now + 0.02, decay: 0.95, gain: 0.45, attack: 0.03 });
  }

  function play(name) {
    if (!settings.values.sound || level() === 0) return;
    try {
      if (name === 'bell') { bell(); return; }
      if (name === 'luck-good') { luckGood(); return; }
      if (name === 'luck-bad') { luckBad(); return; }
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
