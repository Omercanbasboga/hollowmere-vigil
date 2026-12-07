// Each rule lists the story variables it needs; a rule matches when all of them do.
// A condition is an exact value, {min, max} or {in: [...]}.
// An ending may have a second rule with the same id and priority: fortune standing in for one condition.

const ACT3_CHOICES = ['none', 'renew', 'break', 'rename', 'abandon', 'wake', 'taken', undefined];
const DUNGEONS = ['none', 'tunnel', 'shrine', 'vault', undefined];

export const ENDING_RULES = [
  { id: 'ending_12', priority: 120, when: { act3_choice: 'wake', echoes: { min: 3 }, names_known: { min: 5 } } },
  { id: 'ending_10', priority: 100, when: { act3_choice: 'taken', fate_corran: 'betrayer', fate_reeve: 'ruling', corran_trust: { max: -1 } } },
  { id: 'ending_08', priority: 90, when: { act3_choice: 'rename', names_known: { min: 6 }, truth: { min: 3 } } },
  { id: 'ending_07', priority: 80, when: { act3_choice: 'break', names_known: { min: 5 }, creatures_slain: { max: 2 } } },
  { id: 'ending_11', priority: 75, when: { act3_choice: 'break', names_known: { max: 4 }, echoes: { min: 2 }, fate_pip: 'with', pip_trust: { min: 3 } } },
  { id: 'ending_11', priority: 75, when: { act3_choice: 'break', names_known: { max: 4 }, echoes: { min: 2 }, fate_pip: 'with', fortune: { min: 2 } } },
  { id: 'ending_06', priority: 70, when: { act3_choice: 'break', kin: true, creatures_slain: { max: 1 }, truth: { min: 2 } } },
  { id: 'ending_03', priority: 65, when: { act3_choice: 'renew', offering: 'ilse', ilse_trust: { min: 3 }, ilse_voice: true, names_known: { min: 3 } } },
  { id: 'ending_04', priority: 60, when: { act3_choice: 'renew', offering: 'corran', corran_trust: { min: 2 }, fate_pip: { in: ['with', 'village'] } } },
  { id: 'ending_02', priority: 55, when: { act3_choice: 'renew', offering: { in: ['pilgrim', 'pip', 'lost'] }, fate_reeve: 'ruling', spoils: { min: 2 } } },
  { id: 'ending_05', priority: 50, when: { act3_choice: 'renew', offering: 'self', truth: { min: 2 }, ward_strength: { min: 3 } } },
  { id: 'ending_05', priority: 50, when: { act3_choice: 'renew', offering: 'self', truth: { min: 2 }, fortune: { min: 2 } } },
  { id: 'ending_09', priority: 40, when: { act3_choice: 'abandon', village_trust: { min: 2 }, ward_strength: { min: 2 } } },
  { id: 'ending_09', priority: 40, when: { act3_choice: 'abandon', village_trust: { min: 2 }, fortune: { min: 2 } } },
  // Fallback: matches every state, including an empty vars object.
  { id: 'ending_01', priority: 10, when: { act3_choice: { in: ACT3_CHOICES }, dungeon: { in: DUNGEONS } } },
];

// Each ending once, in rule order.
export const ENDING_IDS = [...new Set(ENDING_RULES.map((r) => r.id))];

export function matches(condition, value) {
  if (condition !== null && typeof condition === 'object') {
    if ('in' in condition) return condition.in.includes(value);
    if (typeof value !== 'number') return false;
    if ('min' in condition && value < condition.min) return false;
    if ('max' in condition && value > condition.max) return false;
    return true;
  }
  return value === condition;
}

const BY_PRIORITY = [...ENDING_RULES].sort((a, b) => b.priority - a.priority);

export function resolveEnding(vars) {
  const v = vars ?? {};
  const hit = BY_PRIORITY.find((rule) =>
    Object.entries(rule.when).every(([k, c]) => matches(c, v[k])));
  if (!hit) throw new Error(`no ending matches vars: ${JSON.stringify(v)}`);
  return hit.id;
}
