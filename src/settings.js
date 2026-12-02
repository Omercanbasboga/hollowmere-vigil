const KEY = 'vigil-settings-v2';

export const SPEEDS = ['instant', 'normal', 'slow'];
export const MUSIC = ['off', 'theme', 'ambience'];
export const DEFAULTS = { sound: true, volume: 70, music: 'off', speed: 'normal' };

// Anything unreadable falls back to the default for that field.
export function sanitize(raw) {
  const data = raw !== null && typeof raw === 'object' ? raw : {};
  const volume = Number.isFinite(data.volume) ? Math.min(100, Math.max(0, Math.round(data.volume))) : DEFAULTS.volume;
  return {
    sound: typeof data.sound === 'boolean' ? data.sound : DEFAULTS.sound,
    volume,
    music: MUSIC.includes(data.music) ? data.music : DEFAULTS.music,
    speed: SPEEDS.includes(data.speed) ? data.speed : DEFAULTS.speed,
  };
}

// Reads and writes through `injected` or localStorage; both may be missing or throw.
export function createSettings(injected) {
  const attempt = (fn) => {
    try { return fn(); } catch { return undefined; }
  };
  const storage = injected ?? attempt(() => globalThis.localStorage);
  const listeners = new Set();
  const raw = attempt(() => JSON.parse(storage.getItem(KEY)));
  let values = sanitize(raw);

  return {
    get values() { return values; },
    update(patch) {
      values = sanitize({ ...values, ...patch });
      attempt(() => storage.setItem(KEY, JSON.stringify(values)));
      for (const fn of listeners) fn(values);
    },
    onChange(fn) {
      listeners.add(fn);
      return () => listeners.delete(fn);
    },
  };
}
