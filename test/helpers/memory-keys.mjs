import { createMemory } from '../../src/rules/memory.js';

export const ENDING_IDS = Array.from({ length: 12 }, (_, i) => `ending_${String(i + 1).padStart(2, '0')}`);

export const STORY_SECRETS = [
  'creatures_were_people', 'founders_pact', 'last_renewal', 'stone_hunger', 'vigil_repeats',
  'corran_escort', 'ilse_sang', 'tithe_ledger', 'nell_named',
  'drowned_names', 'burned_choir', 'walled_garrison',
];

export const OUTCOME_SECRETS = [
  'corran_with', 'corran_left', 'corran_dead', 'corran_bound', 'corran_betrayer', 'corran_confessed',
  'ilse_with', 'ilse_left', 'ilse_bound', 'ilse_spoke',
  'pip_with', 'pip_village', 'pip_ran', 'pip_mere', 'pip_dead', 'pip_bound',
  'reeve_exposed', 'reeve_seized', 'reeve_dead', 'reeve_tithed',
  'self_bound', 'tam_saved',
];

export const FATES = {
  fate_corran: 'bound', fate_ilse: 'bound', fate_pip: 'bound', fate_reeve: 'tithed',
};

export function blankStorage() {
  const data = {};
  return {
    getItem: (k) => (k in data ? data[k] : null),
    setItem: (k, v) => { data[k] = String(v); },
    removeItem: (k) => { delete data[k]; },
  };
}

export function emptyMemory() {
  return createMemory(blankStorage());
}

// Three finished runs that between them touched every ending, secret and fate.
export function veteranMemory() {
  const memory = createMemory(blankStorage());
  memory.recordRun({ ending: ENDING_IDS[0], secrets: STORY_SECRETS });
  memory.recordRun({ ending: ENDING_IDS[1], secrets: OUTCOME_SECRETS, fates: FATES });
  memory.recordRun({ ending: ENDING_IDS[2] });
  for (const id of ENDING_IDS) memory.endings.add(id);
  return memory;
}
