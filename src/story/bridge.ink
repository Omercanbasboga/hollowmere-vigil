// Stand-in for act 3 so the story still reaches an ending. Replaced when it is written.

=== stone_stub ===
You stand in front of the ward-stone with the Nail under your hand. # bg:wardstone
+ [Renew the ward]
    ~ act3_choice = "renew"
    -> offering_stub
+ [Pull the Nail]
    ~ act3_choice = "break"
    -> ending
+ {names_known >= 3} [Speak the names into the stone]
    ~ act3_choice = "rename"
    -> ending
+ [Ring the bell and empty the village]
    ~ act3_choice = "abandon"
    -> ending

= offering_stub
Who goes into the stone?
+ [One of the lost]
    ~ offering = "lost"
+ [Yourself]
    ~ offering = "self"
    ~ learn_secret("self_bound")
+ {fate_reeve == "ruling"} [The pilgrim on the cart]
    ~ offering = "pilgrim"
+ {fate_reeve == "exposed" || fate_reeve == "seized"} [The Reeve]
    ~ offering = "reeve"
    ~ learn_secret("reeve_tithed")
+ {fate_corran == "with" && corran_trust >= 2} [Corran]
    ~ offering = "corran"
    ~ set_fate("corran", "bound")
+ {fate_ilse == "with"} [Ilse]
    ~ offering = "ilse"
    ~ set_fate("ilse", "bound")
+ {fate_pip == "with"} [Pip]
    ~ offering = "pip"
    ~ set_fate("pip", "bound")
- -> ending
