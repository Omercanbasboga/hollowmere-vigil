# title: Hollowmere: The Vigil

// Türkçe hikâye buradan başlar. Dosyalar İngilizcedekiyle aynı sırada eklenir.
INCLUDE vars.ink
INCLUDE companions.ink
INCLUDE act1.ink
INCLUDE act2-common.ink
INCLUDE act2-tunnel.ink
INCLUDE act2-shrine.ink
INCLUDE act2-vault.ink
INCLUDE act3.ink
INCLUDE endings.ink
INCLUDE memory.ink

EXTERNAL has_tag(tag)
EXTERNAL roll(stat_name, dc)
EXTERNAL roll_tag(stat_name, dc, tag)
EXTERNAL remembers(key)
EXTERNAL learn_secret(key)
EXTERNAL resolve_ending()

-> act1
