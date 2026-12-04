VAR might = 0
VAR wits = 0
VAR nerve = 0
VAR presence = 0
VAR luck = 0
VAR race = ""
VAR cls = ""
VAR name = ""
VAR blood_spilled = false

EXTERNAL has_tag(tag)
EXTERNAL roll(stat, dc)
EXTERNAL remembers(key)
EXTERNAL learn_secret(key)
EXTERNAL resolve_ending()

-> start

=== start ===
Before the blood. # revive
~ blood_spilled = true
After the blood, same step. # revive
+ [Go on] -> later

=== later ===
After the blood, later step. # revive
+ [Finish] -> finish

=== finish ===
~ temp e = resolve_ending()
Done. # ending:{e}
-> END
