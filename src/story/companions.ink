// Small helpers for trust, fates, secrets and names. None of them print anything.

// Moves a trust value and keeps it inside -3..5.
=== function shift(ref value, by) ===
~ value = value + by
{ value > 5:
    ~ value = 5
}
{ value < -3:
    ~ value = -3
}

// The village cannot trust a Hollowtouched Warden past 1.
=== function shift_village(by) ===
~ shift(village_trust, by)
{ has_tag("feared") && village_trust > 1:
    ~ village_trust = 1
}

=== function shift_ward(by) ===
~ ward_strength = ward_strength + by
{ ward_strength > 10:
    ~ ward_strength = 10
}
{ ward_strength < 0:
    ~ ward_strength = 0
}

// Where everyone stands before the first scene, from the character's tags.
=== function starting_trust() ===
{ has_tag("distrusted"):
    ~ shift(corran_trust, -1)
    ~ shift(ilse_trust, -1)
    ~ shift(pip_trust, 1)
}
{ has_tag("feared"):
    ~ shift(corran_trust, -1)
    ~ shift_village(-1)
}
{ has_tag("outcast"):
    ~ shift_village(-1)
    ~ shift(pip_trust, 1)
}
{ has_tag("villagers_trust"):
    ~ shift_village(1)
}

// A Speaker who has broken a promise can no longer talk anyone round.
=== function can_persuade() ===
~ return has_tag("persuade") && promises_broken == 0

=== function break_promise() ===
{ promises_broken < 3:
    ~ promises_broken = promises_broken + 1
}

// Records a secret once. The five core layers also raise truth.
=== function learn(key) ===
{ Learned ? key:
    ~ return
}
~ Learned += key
~ learn_secret("{key}")
{ LIST_VALUE(key) <= 5:
    ~ truth = truth + 1
}

// Sets fate_<who> and records "<who>_<value>" so later runs can remember it.
=== function set_fate(who, value) ===
{ who:
- "corran":
    ~ fate_corran = value
- "ilse":
    ~ fate_ilse = value
- "pip":
    ~ fate_pip = value
- "reeve":
    ~ fate_reeve = value
}
~ learn_secret("{who}_{value}")

=== function add_name(who) ===
{ NamesHeard ? who:
    ~ return
}
~ NamesHeard += who
{ names_known < 10:
    ~ names_known = names_known + 1
}

// Somebody came along: Corran, Pip or Ilse.
=== function has_company() ===
~ return fate_corran == "with" || fate_pip == "with" || fate_ilse == "with"
