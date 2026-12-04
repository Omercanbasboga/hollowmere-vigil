VAR might = 0
VAR wits = 0
VAR nerve = 0
VAR presence = 0
VAR luck = 0
VAR race = ""
VAR cls = ""
VAR name = ""
VAR blood_spilled = false
VAR waits = 0

EXTERNAL has_tag(tag)
EXTERNAL roll(stat, dc)
EXTERNAL remembers(key)
EXTERNAL learn_secret(key)
EXTERNAL resolve_ending()

-> start

=== start ===
The well is dry.
-> yard

=== yard ===
You stand in the yard.
+ {waits < 2} [Wait]
    ~ waits++
    -> yard
+ {waits >= 2} [Look at the well] -> well

=== well ===
The well is dry.
~ temp e = resolve_ending()
You leave. # ending:{e}
-> END
