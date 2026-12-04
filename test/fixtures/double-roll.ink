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
The door.
{roll("might", 5): It opens.|It holds.}
~ temp r = roll("might", 5)
Second try {r}.
~ temp e = resolve_ending()
Done. # ending:{e}
-> END
