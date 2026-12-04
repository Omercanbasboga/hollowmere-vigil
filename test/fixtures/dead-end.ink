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
You stand at a door.
You have been here before. # dejavu
+ [Go through]
    -> pit
+ [Turn back]
    -> done

=== pit ===
The floor ends and so does the story.
-> DONE

=== done ===
You leave. # ending:ending_01
-> END
