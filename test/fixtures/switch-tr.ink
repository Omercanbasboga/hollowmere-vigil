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
Avlu bos. {name} bekliyor.
~ temp r = roll("might", 8)
{r: Sürgü açıldı.|Sürgü tutuyor.}
* [Kapıyı çal] Kapıyı çalıyorsun. # sfx:click
    ~ door = "knocked"
    -> yard_two
* [Bekle: {name == "Isen": eski nöbetçiyi|birini}]
    ~ door = "waited"
    -> yard_two

=== yard_two ===
Akşam oluyor.
+ {door == "knocked"} [Yine çal]
    -> finish
+ [Git]
    -> finish

=== finish ===
~ temp e = resolve_ending()
Bitti. # ending:{e}
-> END
