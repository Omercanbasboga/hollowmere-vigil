VAR might = 0
VAR wits = 0
VAR nerve = 0
VAR presence = 0
VAR luck = 0
VAR race = ""
VAR cls = ""
VAR name = ""
VAR blood_spilled = false
VAR act3_choice = "renew"
VAR offering = "self"
VAR truth = 2
VAR ward_strength = 3
VAR fate_lantern = ""

EXTERNAL has_tag(tag)
EXTERNAL roll(stat, dc)
EXTERNAL remembers(key)
EXTERNAL learn_secret(key)
EXTERNAL resolve_ending()

-> start

=== start ===
You stand at the gate. # bg:gate
{remembers("ending_01"): You have been here before. # dejavu}
+ {has_tag("sneak")} [Slip past the guard] -> sneak
+ [Walk in] -> hall
+ [Spill blood]
  ~ blood_spilled = true
  ~ ward_strength = 0
  -> start

=== sneak ===
You slip by.
~ learn_secret("back_door")
-> hall

=== hall ===
{roll("might", 12): The door gives. | The door holds.}
~ fate_lantern = "lit"
-> ending

=== ending ===
~ temp e = resolve_ending()
The end. # ending:{e}
-> END
