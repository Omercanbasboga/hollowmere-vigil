// Placeholder conditions. The real ones follow the story variables.
// A condition is an exact value, {min, max} or {in: [...]}.
const CHOICES = ['seal', 'burn', 'bargain', 'flee'];

export const ENDING_RULES = [
  { id: 'ending_01', priority: 120, when: { act3_choice: 'seal', ward_strength: { min: 8 } } },
  { id: 'ending_02', priority: 110, when: { act3_choice: 'seal', ward_strength: { min: 4, max: 7 } } },
  { id: 'ending_03', priority: 100, when: { act3_choice: 'seal', ward_strength: { max: 3 } } },
  { id: 'ending_04', priority: 90, when: { act3_choice: 'burn', blood_spilled: true } },
  { id: 'ending_05', priority: 80, when: { act3_choice: 'burn', blood_spilled: false } },
  { id: 'ending_06', priority: 70, when: { act3_choice: 'bargain', trust: { min: 5 } } },
  { id: 'ending_07', priority: 60, when: { act3_choice: 'bargain', trust: { max: 4 } } },
  { id: 'ending_08', priority: 50, when: { act3_choice: 'flee', ward_strength: { min: 5 } } },
  { id: 'ending_09', priority: 40, when: { act3_choice: 'flee', ward_strength: { max: 4 } } },
  { id: 'ending_10', priority: 30, when: { act3_choice: { in: ['seal', 'bargain'] }, blood_spilled: true } },
  { id: 'ending_11', priority: 20, when: { act3_choice: { in: ['burn', 'flee'] }, trust: { min: 5 } } },
  // Last resort, matches any normal run.
  { id: 'ending_12', priority: 10, when: { act3_choice: { in: CHOICES }, ward_strength: { min: -999 } } },
];

function matches(condition, value) {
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
const FALLBACK = BY_PRIORITY[BY_PRIORITY.length - 1].id;

export function resolveEnding(vars) {
  const v = vars ?? {};
  for (const rule of BY_PRIORITY) {
    if (Object.entries(rule.when).every(([k, c]) => matches(c, v[k]))) return rule.id;
  }
  return FALLBACK;
}
