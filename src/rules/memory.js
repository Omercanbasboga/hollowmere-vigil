const KEY = 'vigil-memory-v2';
const LEGACY_KEY = 'hollowmere-vigil-save';

function isObject(v) {
  return v !== null && typeof v === 'object' && !Array.isArray(v);
}

function strings(v) {
  return Array.isArray(v) ? v.filter((x) => typeof x === 'string') : [];
}

export function createMemory(injected) {
  const attempt = (fn) => {
    try { return fn(); } catch { return undefined; }
  };
  // Reading localStorage itself can throw when site data is blocked.
  const storage = injected ?? attempt(() => globalThis.localStorage);

  const memory = {
    runs: 0,
    endings: new Set(),
    secrets: new Set(),
    fates: {},

    remembers(key) {
      return memory.endings.has(key) || memory.secrets.has(key) || Object.hasOwn(memory.fates, key);
    },

    recordRun({ ending, secrets = [], fates = {} } = {}) {
      memory.runs += 1;
      if (ending) memory.endings.add(ending);
      for (const s of secrets) memory.secrets.add(s);
      Object.assign(memory.fates, fates);
      save();
    },

    reset() {
      memory.runs = 0;
      memory.endings = new Set();
      memory.secrets = new Set();
      memory.fates = {};
      attempt(() => storage.removeItem(KEY));
    },
  };

  function save() {
    const data = {
      runs: memory.runs,
      endings: [...memory.endings],
      secrets: [...memory.secrets],
      fates: memory.fates,
    };
    attempt(() => storage.setItem(KEY, JSON.stringify(data)));
  }

  attempt(() => storage.removeItem(LEGACY_KEY));
  const raw = attempt(() => storage.getItem(KEY));
  if (typeof raw === 'string') {
    const data = attempt(() => JSON.parse(raw));
    if (isObject(data)) {
      memory.runs = Number.isInteger(data.runs) && data.runs > 0 ? data.runs : 0;
      memory.endings = new Set(strings(data.endings));
      memory.secrets = new Set(strings(data.secrets));
      if (isObject(data.fates)) {
        for (const [k, v] of Object.entries(data.fates)) {
          if (typeof v === 'string') memory.fates[k] = v;
        }
      }
    }
  }
  return memory;
}
