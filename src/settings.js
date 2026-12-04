const KEY = 'vigil-settings-v2';
// The first version of the game kept its settings here.
const LEGACY_KEY = 'hollowmere-vigil-settings';

export const SPEEDS = ['instant', 'normal', 'slow'];
export const MUSIC = ['off', 'theme', 'ambience'];
export const LANGS = ['en', 'tr'];
export const DEFAULTS = { sound: true, volume: 70, music: 'off', speed: 'normal', lang: 'en' };

// Turkish for browsers set to Turkish, English for everything else.
export function languageFor(browserLanguage) {
  return typeof browserLanguage === 'string' && browserLanguage.toLowerCase().startsWith('tr') ? 'tr' : 'en';
}

// Anything unreadable falls back to the default for that field.
export function sanitize(raw, fallbackLang = DEFAULTS.lang) {
  const data = raw !== null && typeof raw === 'object' ? raw : {};
  const volume = Number.isFinite(data.volume) ? Math.min(100, Math.max(0, Math.round(data.volume))) : DEFAULTS.volume;
  return {
    sound: typeof data.sound === 'boolean' ? data.sound : DEFAULTS.sound,
    volume,
    music: MUSIC.includes(data.music) ? data.music : DEFAULTS.music,
    speed: SPEEDS.includes(data.speed) ? data.speed : DEFAULTS.speed,
    lang: LANGS.includes(data.lang) ? data.lang : fallbackLang,
  };
}

// Reads and writes through `injected` or localStorage; both may be missing or throw.
// `browserLanguage` picks the language when none has been saved.
export function createSettings(injected, browserLanguage) {
  const attempt = (fn) => {
    try { return fn(); } catch { return undefined; }
  };
  const storage = injected ?? attempt(() => globalThis.localStorage);
  const listeners = new Set();
  attempt(() => storage.removeItem(LEGACY_KEY));
  const raw = attempt(() => JSON.parse(storage.getItem(KEY)));
  const initialLang = languageFor(browserLanguage);
  let values = sanitize(raw, initialLang);

  return {
    get values() { return values; },
    update(patch) {
      values = sanitize({ ...values, ...patch }, initialLang);
      attempt(() => storage.setItem(KEY, JSON.stringify(values)));
      for (const fn of listeners) fn(values);
    },
    onChange(fn) {
      listeners.add(fn);
      return () => listeners.delete(fn);
    },
  };
}
