// The engine overwrites these from the character before the first line runs.
VAR name = ""
VAR race = ""
VAR cls = ""
VAR might = 0
VAR wits = 0
VAR nerve = 0
VAR presence = 0
VAR luck = 0
VAR difficulty = "rising"
VAR echoes = 0

// Story state. The ending rules read these, so keep the names as they are.
VAR act3_choice = "none"
VAR offering = "none"
VAR dungeon = "none"
VAR ward_strength = 5
VAR village_trust = 0
VAR names_known = 0
VAR truth = 0
VAR creatures_slain = 0
VAR corran_trust = 0
VAR ilse_trust = 0
VAR pip_trust = 0
VAR fate_corran = "unmet"
VAR fate_ilse = "unmet"
VAR fate_pip = "unmet"
VAR ilse_voice = true
VAR fate_reeve = "ruling"
VAR promises_broken = 0
VAR blood_spilled = false
VAR spoils = 0
VAR kin = false
// The thing on the water stair touched the Warden in the opening.
VAR opening_marked = false
// Good luck adds to this; bad luck never takes it away.
VAR fortune = 0

// What this run has found out, so nothing counts twice. The first five are the core layers.
LIST Learned = creatures_were_people, founders_pact, last_renewal, stone_hunger, vigil_repeats, corran_escort, ilse_sang, tithe_ledger, nell_named, drowned_names, burned_choir, walled_garrison

// Every name the Warden can learn, one entry each.
LIST NamesHeard = name_oswy, name_nell, name_coll, name_jory, name_sabine, name_hesta, name_ebba, name_maddoc, name_annis, name_idony, name_marit, name_wenna, name_aldith, name_cass, name_tobin, name_dunstan, name_hesk, name_wat, name_bryn, name_gil, name_edric, name_lettice, name_hob, name_aveline
