VAR might = 0
VAR wits = 0
VAR nerve = 0
VAR presence = 0
VAR luck = 0
VAR race = ""
VAR cls = ""
VAR name = ""
VAR blood_spilled = false
VAR door = "shut"

EXTERNAL has_tag(tag)
EXTERNAL roll(stat, dc)
EXTERNAL remembers(key)
EXTERNAL learn_secret(key)
EXTERNAL resolve_ending()

-> yard

=== yard ===
The yard is empty. {name} waits.
~ temp r = roll("might", 8)
{r: The latch gives.|The latch holds.}
* [Knock] You knock. # sfx:click
    ~ door = "knocked"
    -> yard_two
* [Wait for {name == "Isen": the old guard|someone}]
    ~ door = "waited"
    -> yard_two

=== yard_two ===
Evening comes.
+ {door == "knocked"} [Knock again]
    -> finish
+ [Leave]
    -> finish

=== finish ===
~ temp e = resolve_ending()
Done. # ending:{e}
-> END
