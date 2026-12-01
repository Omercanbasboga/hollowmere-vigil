# title: Hollowmere: The Vigil

VAR might = 0
VAR wits = 0
VAR nerve = 0
VAR race = ""
VAR cls = ""
VAR name = ""
VAR blood_spilled = false
VAR act3_choice = "abandon"
VAR ward_strength = 0
VAR trust = 0
VAR fate_bell = ""

EXTERNAL has_tag(tag)
EXTERNAL roll(stat_name, dc)
EXTERNAL remembers(key)
EXTERNAL learn_secret(key)
EXTERNAL resolve_ending()

-> gate

=== gate ===
The lantern gutters as you step through the gate of Hollowmere, {name}. # bg:corridor
Somewhere below, a bell rings once and stops. # portrait:player:calm
{remembers("bell"): You have heard it before. Last time it sounded further away. # dejavu}
~ learn_secret("bell")
* {has_tag("read_wards")} [Read the ward over the gate]
    ~ ward_strength = ward_strength + 4
    The ward is old, and it is holding by habit.
    -> gate_choice
* {has_tag("persuade")} [Call out to whoever is below]
    ~ trust = trust + 4
    Nobody answers, but the bell does not ring again.
    -> gate_choice
* [Put your shoulder to the gate]
    {roll("might", 11):
        The gate gives with a groan, and dust falls from the arch.
        ~ ward_strength = ward_strength + 2
    - else:
        The gate holds. Something on the other side shifts its weight.
        ~ blood_spilled = true
        You skin your hands raw on the iron.
        # portrait:player:wounded
    }
    -> gate_choice

= gate_choice
The stairs go down into the mere. # bg:corridor
+ [Seal the stair behind you]
    ~ act3_choice = "renew"
    -> ending
+ [Burn the lantern oil on the steps]
    ~ act3_choice = "break"
    -> ending
+ [Run for the road]
    ~ act3_choice = "abandon"
    -> ending

=== ending ===
~ temp e = resolve_ending()
~ fate_bell = "tolled"
The bell rings a second time, and this time you stay to hear it out. # ending:{e}
-> END
