// The Vigil remembers: the déjà vu beats of Act 3, and the checks that open them.
// Every line in a knot here is behind remembers() or echoes, and carries # dejavu.

// Three vigils remembered, and this one has seen the Warden's own name cut.
=== function wake_open() ===
~ return echoes >= 3 && remembers("vigil_repeats") && (Learned ? vigil_repeats)

// How far Corran must trust the Warden before he offers himself. Less if he has gone in before.
=== function corran_volunteer_trust() ===
{ remembers("corran_bound"):
    ~ return 1
}
~ return 2

// Echoes 2 or more: the moths know the Warden and let them by.
=== moths_part ===
The moths do not lift when you come in. They walk down off the niches onto the floor, hundreds of them, and arrange themselves in rows. # dejavu
When you hold the lamp up they have spelled a word across the flags in grey wings. WARDEN. Then they part down the middle and leave you a path to the far door. # dejavu
->->

// The fifth layer, for a Warden who missed their name in the chapel.
=== own_niche ===
Past Aldous there is one more niche, swept clean and empty. The name over it is cut so fresh that the dust is still in the letters. It is yours. # dejavu
The moths come down off the wall round it and settle on your hands and wrists, as many as will fit. They are not strangers. You have stood in this gallery before, and you have lain in it. # dejavu
~ learn(vigil_repeats)
->->

// A Warden who has read Aldous's letter in another vigil does not need to be sure first.
=== knows_the_stone ===
"I know what this stone is," you say. Nobody asked. # dejavu
You lift Aldous's hands off his chest, gently, and take out the letter you knew would be under them. # dejavu
->->

=== corran_dreamed ===
"I dreamed this part," Corran says, to nobody in particular. "I wasn't afraid in it." # dejavu
->->

=== pip_offers_again ===
Before you can answer her, the humming comes up the far stair from the pool, slow, going up at the end of every line. Pip stops to listen. # dejavu
The others do not wait for you to speak. # dejavu
->->

=== stood_inside ===
You know the crack the moment you see it. You have stood inside it, and it was quiet in there. # dejavu
->->

// Names from other vigils. Two at most, and only ones this vigil has not given yet.
=== known_names ===
~ temp said = 0
{ remembers("drowned_names") && not (NamesHeard ? name_ebba):
    A name comes into your mouth and you say it to the pool before you know you are going to. "Ebba." A small one near the edge turns its head. # dejavu
    ~ add_name(name_ebba)
    ~ said = said + 1
}
{ said < 2 && remembers("burned_choir") && not (NamesHeard ? name_wenna):
    "Wenna," you say. You have never known anyone called Wenna, and your throat goes tight on it all the same. # dejavu
    ~ add_name(name_wenna)
    ~ said = said + 1
}
{ said < 2 && remembers("walled_garrison") && not (NamesHeard ? name_dunstan):
    "Dunstan," you say, and somewhere far up the stair a drumstick taps once on stone. # dejavu
    ~ add_name(name_dunstan)
}
->->
