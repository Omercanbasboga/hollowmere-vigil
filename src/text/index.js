import en from './en.js';
import tr from './tr.js';

export const LANGUAGES = ['en', 'tr'];
const tables = { en, tr };
let current = 'en';

export function setLanguage(lang) {
  if (LANGUAGES.includes(lang)) current = lang;
}

export function getLanguage() {
  return current;
}

// The copy table of the current language, read by key: copy['stat.might'].
const copy = new Proxy({}, {
  get: (_, key) => tables[current][key],
  has: (_, key) => key in tables[current],
});
export default copy;

// Looks up a line and fills {placeholders}.
export function t(key, values = {}) {
  const line = tables[current][key];
  if (line === undefined) throw new Error(`Missing text: ${key}`);
  return line.replace(/\{(\w+)\}/g, (_, k) => String(values[k] ?? ''));
}
