const def = (kind, id, tags, weakTags) => ({
  kind,
  strength: `trait.${id}.strength`,
  weakness: `trait.${id}.weakness`,
  tags,
  weakTags,
});

export const TRAITS = {
  keepborn: def('race', 'keepborn', ['villagers_trust', 'keep_lore'], ['ancestral_guilt']),
  fenfolk: def('race', 'fenfolk', ['water_breath', 'serpent_kin'], ['outcast']),
  ashen: def('race', 'ashen', ['sense_wards'], ['fire_weak']),
  barrowkin: def('race', 'barrowkin', ['stoneskin', 'barrow_tongue'], ['cannot_hide']),
  hollowtouched: def('race', 'hollowtouched', ['hear_creatures', 'creature_kin'], ['feared']),
  blade: def('class', 'blade', ['force', 'fighter'], ['ward_blind']),
  rite: def('class', 'rite', ['read_wards', 'mend_wards'], ['frail']),
  shadow: def('class', 'shadow', ['sneak', 'steal', 'hidden_paths'], ['distrusted']),
  speaker: def('class', 'speaker', ['persuade', 'sense_lie', 'speak_creatures'], ['no_combat', 'oathbound']),
  mender: def('class', 'mender', ['heal', 'can_revive'], ['bloodoath']),
};

function lookup(id, kind) {
  const t = TRAITS[id];
  if (!t || t.kind !== kind) throw new Error(`Unknown ${kind}: ${id}`);
  return t;
}

// All tags the character has right now, strengths and weaknesses.
export function tagsOf(character) {
  const race = lookup(character.race, 'race');
  const cls = lookup(character.cls, 'class');
  const tags = new Set([...race.tags, ...race.weakTags, ...cls.tags, ...cls.weakTags]);
  if (character.blood_spilled === true) {
    tags.delete('heal');
    tags.delete('can_revive');
  }
  if (tags.has('cannot_hide')) tags.delete('sneak');
  return [...tags];
}

export function hasTag(character, tag) {
  return tagsOf(character).includes(tag);
}
