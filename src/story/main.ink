# title: Hollowmere: The Vigil

INCLUDE vars.ink
INCLUDE companions.ink
INCLUDE act1.ink
INCLUDE act2-common.ink
INCLUDE act2-tunnel.ink
INCLUDE act2-shrine.ink
INCLUDE act2-vault.ink
INCLUDE act3.ink
INCLUDE memory.ink

EXTERNAL has_tag(tag)
EXTERNAL roll(stat_name, dc)
EXTERNAL remembers(key)
EXTERNAL learn_secret(key)
EXTERNAL resolve_ending()

-> act1

=== ending ===
~ temp e = resolve_ending()
The bell rings a second time, and this time you stay to hear it out. # ending:{e}
-> END
