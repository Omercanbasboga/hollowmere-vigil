// Act 2, the Drowned Way: the old fisher tunnel under the causeway, the Fen Serpent and the sluice.

=== tunnel ===
The water stair goes down past the last lamp bracket and keeps going. # bg:tunnel # portrait:none
Below the tide line the steps are black and soft with weed. Then they go under, and the tunnel runs on beneath the causeway with the water in it up to your waist and the roof low enough to touch.
{ fate_pip == "with": Pip is first to the bottom step and last to put a foot in the water. }
{ fate_corran == "with": Corran comes down behind you with the boat hook and a coil of rope over his shoulder. He doesn't need the lamp. You only notice that later. }
{ fate_ilse == "with": Ilse hitches her coat up and wades in without being asked, holding the slate up out of the wet. }
{ has_tag("hear_creatures"): The voices you heard before the bell are louder down here, somewhere ahead, a crowd heard through a wall. }
{ has_tag("cannot_hide"): Every step you take comes back off the roof twice. Whatever is down here knows you are coming. }
{ remembers("drowned_names"):
    -> known_way
}
-> stair

= stair
Twenty yards in, the floor drops into a second flight of steps that you can only find with your feet.
* {fate_pip == "with"} [Let Pip go first and feel out the steps]
    "Lightest goes first," you say. She is three steps down before you have finished saying it, with one hand on the wall.
    "Third one's gone," she calls back. "Step long. Then it's all right." She sounds pleased with herself, and she has a right to be.
    ~ shift(pip_trust, 1)
* [Go first]
    { has_tag("water_breath"):
        You duck under and go down with your eyes open. The black water is nothing to you. The third step is soft as bread, and you come up{has_company(): and tell the others to step long}.
    - else:
        { roll("nerve", 13):
            The third step gives under your heel. You catch the wall in time and stand there with your heart going{has_company():, and then you tell the others to step long}.
        - else:
            The third step gives under your heel and you go under. The cold shuts round your chest and squeezes the air out of you. When you come up you have hit your head on something, and the lamp is the only thing you can see. # portrait:player:wounded
            { has_tag("frail"): It is a long while before your hands stop shaking enough to hold it. }
        }
    }
- -> way_in

// A Warden who has been down here before knows the rotten step.
= known_way
At the top of the second flight you stop without meaning to. "Third step's rotten," you say. # dejavu
You have never been down here. You step long over it all the same, and it is rotten{has_company():, and somebody behind you lets out a breath}. # dejavu
At the bottom someone has cut a name into the wall at the height of a child's shoulder: EBBA. You knew it would be there before the lamp found it. # dejavu
~ add_name(name_ebba)
-> way_in

// The walk in, before anything happens.
= way_in
After the second flight the tunnel levels out and you can walk. The water is so cold it stops feeling like water and starts feeling like a weight round your legs.
The fishers who dug this made it to last. The walls are dressed stone, and every few yards there is an iron hook at shoulder height where a net could be hung to dry. Someone painted tide marks on the wall in white lime, with a year beside each one. The years stop two hundred years ago. Above the last mark the lime has been scraped off in a long smear, top to bottom.
In a niche by the hooks there is a small eel cut in soft stone, the kind fen people still put over a door for luck. Somebody has left a mussel shell in front of it, not long ago. The shell is still pearly inside.
{ has_tag("serpent_kin"): You touch the eel's head with two fingers without thinking. Your mother did it at every door she went through. }
{ has_tag("sense_wards"): You can feel the ward along the roof of the tunnel, a faint pull at the back of your neck. It gets stronger the further in you go. }
{ has_tag("stoneskin"): The cold gets into everyone else's bones. It gets into yours more slowly. You end up carrying the lamp, because your hands are the only ones still steady. }
{ fate_corran == "with" && fate_pip == "with": Corran walks behind Pip with one hand held out near her collar, not touching it, ready. }
{ fate_corran != "with" && fate_pip != "with" && fate_ilse != "with": You walk it alone, which you have never done in the dark before. The lamp makes a small room around you and the tunnel goes on outside it. }
-> rail

// ----------------------------------------------------------------------------

= rail
Past the steps an iron rail runs along the wall at hand height, green with age, for people to hold in the dark. Somebody has tied rags to it. They start as grey tatters and get newer the further in you go. # portrait:none
{ door.walked_out: You know these rags. They are the same kind as the ones at the pilgrim steps outside the wall, so the rail must run all the way down from there. }
The newest is a fen shawl, blue, caught on a rivet and hanging in the water.
{ door.walked_out: It is the shawl you saw at the pilgrim steps tonight. Something has carried it down here since. }
{ fate_pip == "with":
    -> pip_shawl
}
You unhook it from the rivet and wring it out. It is good wool, darned at one corner with a different blue.
{ fate_corran == "with":
    -> corran_at_rail
}
-> shawl_choice

= pip_shawl
Pip stops dead in the water.
"That's Mum's." She wades over and pulls it off the rivet and holds it up out of the water with both hands. "That's Mum's, that is. She darned that corner herself. She was never any good at darning."
She ties it round her own neck, wet as it is.
{ fate_corran == "with":
    { Learned ? corran_escort:
        Corran knows the shawl. He turns his face to the wall and waits for her to be done.
    - else:
        Corran has stopped too. He is looking at the shawl and not at the girl.
    }
}
"Why would she leave it here?" Pip says. "It was her good one."
{ fate_corran == "with" && not (Learned ? corran_escort) && corran_trust >= 1:
    -> corran_hangs_back
}
-> pips_question

= corran_hangs_back
Pip takes the lamp and goes on ahead to look at the boats, because she cannot stand still. Corran stays where he is.
* [Stay back with Corran]
    -> confess_here
* [Go after Pip]
    Corran follows a few steps behind, keeping his own counsel, and you leave him to it.
    -> pips_question

= confess_here
-> confession_words ->
-> pips_question

// Corran's confession at the rail, wherever it comes up.
= confession_words
"You've been down here before," you say.
He looks at the rags before he answers.
"Last winter. The Reeve said there'd be a pardon in it, so I walked the pilgrim down. A fen woman. She held that rail the whole way, and the whole way she asked me if her girl would be fed. I said I'd see to it." He looks along the rail to where it turns off toward the stone. "I walked her down there and I came back up on my own. The next morning I walked out of the gate and kept going."
{ has_tag("sense_lie"): There is not a lie anywhere in it. }
"I haven't seen to anything," he says.
~ learn(corran_escort)
~ learn_secret("corran_confessed")
~ shift(corran_trust, 1)
->->

// Pip asks, if the Warden knows where Nell went.
= pips_question
{ not warden_knows_nell():
    You tell her people leave all sorts on the rail, for luck. She thinks about that and decides to believe it, for now.
    -> fork
}
She comes back to you with the lamp and asks it straight out, like a fishwife on the landing when a boat comes in short-handed.
"Is she alive? My mum. You know. I can see you know."
* [Tell her the truth]
    -> told
* (lied_pip) ["She's somewhere warm, Pip."]
    "She's somewhere warm," you say. "She went on, that's all."
    Pip looks at you for a while. Then she nods, and pulls the wet shawl tighter round her neck, and walks on.
    -> fork
* (corran_told_pip) {Learned ? corran_escort && fate_corran == "with"} [Look at Corran]
    He sees you look at him and understands what you are asking. He crouches down in the water so that his face is level with hers. It takes him three goes to start.
    He tells her. He tells her he walked her mum down this tunnel, and what she asked him the whole way. He doesn't spare himself any of it.
    Pip hears him out without moving. When he has finished she hits him once, hard, in the chest. He lets her. Then she comes and stands next to you, on your other side, away from him.
    ~ shift(corran_trust, 1)
    ~ shift(pip_trust, 1)
    -> fork

= told
"No," you say. "She went down to the stone last winter, and she didn't come back up. What comes up the causeway on bell nights is what's left of the people who went down. I think she's one of them."
{ pip_trust < 1:
    -> told_cold
}
Pip doesn't say anything. She stands in the water holding the ends of the shawl, and after a while she leans against your side, and you put your arm round her. You wait there until she is ready to move.
"Thanks for not lying," she says at last, into your coat.
~ shift(pip_trust, 2)
-> fork

// The truth from someone she does not trust. She will run at dawn.
= told_cold
Pip looks at you as though she has never seen you before.
Then she goes on ahead with the lamp, far enough that you can only see the light and not her, and she keeps that distance all the way to the boats.
-> fork

= corran_at_rail
Corran puts a hand out and touches the shawl, just once.
{
- Learned ? corran_escort:
    "She had that on," he says. "All the way down."
- corran_trust >= 1:
    -> confession_words ->
- else:
    He takes his hand back and starts off again without a word, faster than before.
    -> ask_corran ->
}
{ fate_pip == "dead" && warden_knows_nell() && door_outcome() == "listened":
    -> the_gate_was_nell
}
-> shawl_choice

// He won't talk about the shawl. The Warden can try to make him.
= ask_corran
* [Ask him who wore it] # check:presence:13
    "Corran. Who wore it?"
    { roll_tag("presence", 13, "persuade"):
        He stops with his back to you. For a while the only sound is the water going past his legs. Then he turns round.
        -> confession_words ->
    - else:
        "Nobody you'd know," he says over his shoulder, and keeps going.
        { has_tag("sense_lie"): It is a lie, and not a good one. }
        All the way to the boats he keeps out of the lamplight, and when you speak to him he answers in as few words as he can.
        ~ shift(corran_trust, -1)
    }
* [Let him walk]
    You let him get ahead. Whatever it is, he can carry it a while longer.
- ->->

// Pip died at the gate. The thing that took her was her mother.
= the_gate_was_nell
He doesn't know. He saw the thing at the gate take Pip, and he has never put a name to it.
* [Tell him whose it was]
    You tell him. He listens with his hand still on the rail. When you have finished he takes the shawl from you, folds it small, and puts it inside his coat next to his chest.
    "Right," he says. That is all he says for a long way.
* [Let him keep not knowing]
    You say nothing. He gives the shawl back to you, and you go on.
- -> fork

= shawl_choice
{ fate_pip == "dead":
    You fold it into your coat. You do not know who you are keeping it for.
    -> fork
}
* [Keep it for Pip]
    You fold it into your coat. She will want it, whatever she says.
* [Leave it on the rail]
    You hang it back where it was. Whoever tied it there meant it to stay.
- -> fork

// ----------------------------------------------------------------------------

= fork
The tunnel opens out where the fishers used to keep their boats. Three of them are still here, roofless, ribs up, sunk in silt. High in the far wall someone cut an alcove with handholds up to it, above where any water could reach. # portrait:none
{ not tam_stays_home(): From a side gallery on the left comes the sound of somebody coughing, then nothing, then coughing again. }
The rail with its rags does not come this way. Just before the boats it turns off into a narrow passage that climbs back toward the keep, toward the stone, and the rags go with it.
Ahead, under everything, you can hear the sluice: a deep, slow knocking, wood against stone.
- (fork_opts)
* [Climb to the alcove]
    -> alcove ->
    -> fork_opts
* {not tam_stays_home()} [Go into the side gallery]
    -> gallery ->
    -> fork_opts
+ [Go on toward the sluice]
    -> serpent

= alcove
The handholds are worn deep. Many people climbed them, and in a hurry. # bg:tunnel
At the top there is room for perhaps a dozen to sit, if they sat close. The walls are covered in names, scratched with knives and nails and fish-hooks, and some with nothing but fingernails. The ones near the floor are cut deep and neat. Higher up they get quicker. One near the top, at the height of a child's shoulder, says EBBA, and then the start of a second word that was never finished.
They knew the water was coming. They climbed up here to wait it out.
~ learn(drowned_names)
~ add_name(name_ebba)
{ fate_ilse == "with":
    Ilse climbs up after you, slowly, coat and all.
    { has_tag("ward_blind"):
        She takes your hand and puts your fingers in the letters, one name at a time, so that you can feel them even though you cannot read the hand they are cut in. She does not let go until you have done the whole of the bottom row.
    - else:
        She copies the names onto her slate, small, until it is full. Then she stops with her sleeve up to wipe it and does not. She hangs it back round her neck with the names still on it.
    }
}
Along the back of the shelf the families left what they had with them. A row of rings set down neatly, a horn comb, a little bag of fisher-gold, the coin the boats used to be paid in before the keep had its own.
* [Take the gold]
    You put the bag in your coat. It is heavier than it looks.
    ~ spoils = spoils + 1
    ~ shift_ward(-1)
    {
    - fate_pip == "with":
        Pip watches you do it. She steals for a living, but never from the dead, and for the rest of the way she walks a few steps further off than before.
        ~ shift(pip_trust, -1)
    - fate_ilse == "with":
        Ilse sees. She turns her slate face in against her coat.
        ~ shift(ilse_trust, -1)
    - fate_corran == "with":
        Corran sees. "Dead men's pay," he says. "Hope it spends."
        ~ shift(corran_trust, -1)
    }
* [Leave it all where it is]
    You leave the rings in their row.
- ->->

= gallery
The side gallery goes off at an angle and slopes down until the roof meets the water.
Tam is at the end of it, up to his chin, hanging on to a boat rib that sticks out of the silt. His lips are blue. He sees the lamp and tries to say something and swallows water instead.
"Came after the pilgrims," he manages. "Wanted to see where Uncle Coll went. Tide came in."
* {has_tag("water_breath") && has_tag("heal")} [Dive for him]
    You go under and take him from below, as fen children are taught to take a sinking net. He fights you until he doesn't. On the shelf he is grey and not breathing, and you turn him on his side and press the water out of him, as every Mender is taught in the first week, until he coughs up the tide.
    -> tam_safe
* {fate_corran == "with"} [Send Corran in with the rope]
    Corran ties the rope round his own middle and hands you the end. "Don't let go of that," he says, and walks into the water until it closes over his head.
    The rope goes taut and stays taut for longer than you like. Then it slackens, and he comes up with the boy over his shoulder, and they both lie on the shelf breathing.
    ~ shift(corran_trust, 1)
    -> tam_safe
* [Go in after him]
    { has_tag("water_breath"):
        You are under and back with him before he has finished going under. He is choking and frightened and alive.
        -> tam_safe
    }
    { roll("might", 13):
        You get an arm round his chest and drag him back along the rib, hand over hand, and get him up onto the shelf.
        -> tam_safe
    }
    The rib he is holding breaks off in the silt. He goes under, and you go under after him, three times. The third time the cold takes the strength out of your arms, and you come up alone. # portrait:player:wounded
    { has_tag("heal"):
        You go down once more on nothing but stubbornness and find his collar by luck. On the shelf you work on him until he breathes.
        -> tam_safe
    }
    { roll("luck", 13):
        You go down a fourth time without deciding to. Your hand closes on wool in the silt, and it is his collar. You haul him onto the shelf and pound his back until he brings up the tide and starts to cry. # luck:good
        ~ fortune += 1
        -> tam_safe
    - else:
        You go down a fourth time. There is silt down there, and the broken end of the rib, and that is all. # luck:bad
    }
    -> tam_lost

= tam_safe
~ learn_secret("tam_saved")
He sits wrapped in your coat with his teeth going. "Gran told me," he says. "Gran told me not to."
You send him back up the tunnel with the spare lamp and tell him to keep a hand on the rail the whole way. He goes.
->->

= tam_lost
You sit on the shelf with the lamp until you can stand. {has_company(): Then you go back to the others and tell them, and nobody asks you to tell it twice.|Then you go on, because there is nobody to go back and tell.}
->->

// ----------------------------------------------------------------------------

= serpent
The last stretch of tunnel ends in a round chamber cut out of the rock, and across the far side of it is the sluice: a gate of black oak bound in iron, twice the height of a man. Water comes through its seams in sheets. Something on the other side knocks against it, slow and patient. # bg:sluice
Then it stops knocking and comes round. Somewhere under the chamber floor the old cut must join up with the water behind the gate, because it rises out of the black pool at your feet.
It is pale, long and as thick as a boat, coiled round and round on itself. Along its length there are lights, small and yellow, dozens of them, like lanterns on boats coming home. When it opens its mouth a lot of voices come out at once. # portrait:serpent:calm
They are talking about tides. Bring her round. Mind the nets. Where's the boy, has anyone seen the boy. They are fisher voices, men and women both, and every one of them is talking to someone who isn't here.
~ learn(creatures_were_people)
{ has_tag("serpent_kin"): It does not come at you. It comes close and stops, and the nearest lights look you over, and one of the voices says a word in fen-speech that your grandmother used for cousins. }
{ fate_corran == "with": Corran has the boat hook up. His knuckles are white on it. }
{ has_tag("serpent_kin") && has_tag("fighter") && fate_pip == "with":
    -> strikes_at_pip
}
* {has_tag("serpent_kin") && has_tag("speak_creatures")} [Speak to it in fen-speech]
    -> bargain
* {has_tag("speak_creatures") && not has_tag("serpent_kin")} [Speak to it]
    You talk to it low and even, as you would to a frightened horse. Most of the voices go on about the tide. One of them stops and answers.
    "Maddoc," it says. "Maddoc's my name. Is my boat in?"
    You tell it the boat is in. The lights dim a little, all along it.
    ~ add_name(name_maddoc)
    -> plaque
* {has_tag("hear_creatures")} [Listen to the voices]
    -> listened_in
* [Hold still and let it look at you]
    You stand still in the water and let it come. It puts its blunt head close enough that you can feel the cold coming off it. The lights go over you one by one{ fate_pip == "with": and then over Pip, who does not breathe the whole time}.
    { has_tag("creature_kin") && has_tag("fighter"):
        -> bowed_head
    }
    { roll("luck", 13):
        One of the lights stops on your face and stays there. Out of all the voices one comes clear, a man's, asking whether his boat is in, and he gives his name at the end of it, as if you were the one keeping the tally on the landing. Maddoc. # luck:good
        ~ add_name(name_maddoc)
        ~ fortune += 1
    - else:
        Its breath goes over your hands while it looks, colder than the water. They turn white and stay white, and it is a long time before you can close your fingers round the lamp. # luck:bad # portrait:player:wounded
        { fate_pip == "with": Pip takes the lamp off you without being asked and carries it. }
    }
    Then it draws back into the pool and lies across the foot of the sluice, between you and the gate, and waits.
    -> plaque

= listened_in
You stop trying to make sense of it and let the voices come at you one at a time.
Most are talking about the tide. One of them, a man's, is asking over and over whether his boat is in. Under the question, when he asks it, he says his own name. Maddoc.
~ add_name(name_maddoc)
{ has_tag("fighter"):
    -> bowed_head
}
It lies down across the foot of the sluice and waits.
-> plaque

// Hollowtouched Blade: it knows what you are, and it offers itself.
= bowed_head
It lowers its head to the water in front of you and holds still. All its lights are on you. It is waiting, and it is not afraid.
{ fate_corran == "with": Behind you Corran swears under his breath and turns his back. He cannot watch you do it, and he cannot watch you not do it either. }
* [Strike]
    You strike once. It does not move to stop you.
    -> serpent_dies(false) ->
    -> plaque
* [Lower your blade]
    You lower the blade. After a while the head comes up again, slowly, and it goes back to lie across the foot of the sluice.
    { fate_corran == "with": When you look round, Corran is watching you. He looks away first. }
    -> plaque

// Fenfolk Blade with Pip: it will not touch kin, so it goes for the one who isn't.
= strikes_at_pip
Then it goes past you for Pip, fast, the head low over the water.
* [Step between them]
    You step into its way without thinking about it.
    It stops a hand's breadth from your chest. The lights nearest you go dim and bright, dim and bright. For a moment it studies you like an old aunt at a wake trying to place your face, and the voices all go quiet together.
    Pip is behind you with both fists in the back of your coat.
    ~ shift(pip_trust, 1)
    ** [Kill it now]
        It does not fight back. It does not even pull away.
        -> serpent_dies(true) ->
        -> plaque
    ** [Let it go]
        You hold still until it draws back. It goes to lie across the foot of the sluice and does not look at Pip again.
        -> plaque

= bargain
You speak to it in the fen-speech the old women use on the water when they set the nets, which has more words for kin than for anything else.
It listens. The voices go quiet one after another until only one is left, and that one speaks back to you in the same tongue.
It wants to go home. It wants the gate open. It has been knocking on it for two hundred years.
You ask for the way past, and its names.
It gives you three. A fisher called Maddoc who wants to know if his boat is in. A child called Ebba. The woman who had charge of them all, Annis Crane.
"Open it," it says, in your grandmother's voice, or near enough. "You promise."
You promise.
{ has_tag("oathbound"): It is a Speaker's promise, made in the oldest tongue you know. It will hold you. }
~ add_name(name_maddoc)
~ add_name(name_ebba)
~ add_name(name_annis)
~ learn(drowned_names)
It draws back and lies across the foot of the sluice, out of your way.
-> plaque

// The Serpent dies. corran_could_watch is false when he had turned his back.
= serpent_dies(corran_could_watch)
{ pip_taken:
    It goes down after her, and its lights go out under the water.
- else:
    It comes apart in the water, slowly, coil by coil. The lights go out one at a time. The voices stop in the middle of what they were saying, all except one that is still asking whether his boat is in, and then that one stops too.
}
~ creatures_slain = creatures_slain + 1
~ shift_ward(-1)
{ fate_ilse == "with":
    ~ shift(ilse_trust, -1)
}
{ cls == "mender":
    ~ blood_spilled = true
}
{ has_tag("bloodoath"): You feel the mending go out of your hands. The old rule holds. You will not be bringing anyone back now. }
{ corran_could_watch && fate_corran == "with":
    Corran lets his breath out. "That's done, then," he says.
    ~ shift(corran_trust, 1)
}
{ fate_ilse == "with": Ilse looks at the water and keeps her chalk in her pocket. }
->->

// ----------------------------------------------------------------------------

= plaque
Over the sluice, set into the rock, there is a bronze plate gone green. You wipe the slime off it with your sleeve. # portrait:none
BY THEIR GIVING THE MERE IS HELD.
Under that, smaller: Here the fisher families of the Drowned Way gave themselves for the keep, and the water was let in upon them by order, that the stone be bound. A list of households follows. Crane is at the top. Annis Crane and her house.
At the bottom: Sealed by Warden Ure, in the first year of the keep.
~ learn(founders_pact)
~ add_name(name_annis)
{ not (Learned ? drowned_names):
    -> households ->
}
{ has_tag("ancestral_guilt"):
    -> ure
}
-> sluice

// The small print under Crane, if nobody has told the Warden the names yet.
= households
Under Crane the letters get smaller, and the green has got into most of them.
* [Read the household under her name] # check:wits:13
    { fate_ilse == "with": Ilse holds the lamp up to the bronze for you. }
    { roll("wits", 13):
        You go over it with your thumbnail, guessing where the green has eaten through and checking each guess against the next word. Annis Crane, a husband, his mother, three boys. The last line is a child, Ebba, with no age beside it. Nobody thought to put one.
        ~ learn(drowned_names)
        ~ add_name(name_ebba)
    - else:
        You make out a T and an M, and something that might be a name or might be a trade. After that the green has it. The names are under there and you cannot get them out.
    }
* [Go on to the gate]
    The slime has had the small print for two hundred years. You leave it be.
- ->->

// Keepborn: the Warden who drowned them was family.
= ure
Ure. It is your family's name. Your grandmother said it like a coin she was proud of.
{ fate_ilse == "with": Ilse is watching you read it. }
* [Read the name aloud]
    "Warden Ure," you say, to the chamber. "My grandmother's grandmother's grandfather, or near enough. He did this."
    { fate_ilse == "with":
        Ilse puts her hand on your arm, just for a moment.
        ~ shift(ilse_trust, 1)
    }
* [Scrape the name off with your knife]
    You scrape at it until the green comes off and the bronze shows bright underneath, and the letters are gone.
    { fate_ilse == "with":
        Ilse watches you do it. When you look up, she has turned away.
        ~ shift(ilse_trust, -2)
    }
* [Leave it]
    You leave it where it is. It has been there two hundred years without your help.
- -> sluice

// The Sluice.
= sluice
The anchor is the gate itself. The ward-thread runs through its iron, and where the gate leaks, the thread has worn thin. You will have to knot it again, one way or another.
{ has_tag("sense_wards"): You can feel it through the soles of your feet, the same pull as the stone. The gate wants feeding too. }
{ has_tag("ward_blind") && fate_ilse == "with": Ilse makes the sign for them and points at the gate, and then at the pool. }
{ serpent_fate() == "slain":
    -> knot_empty
}
{ has_tag("hear_creatures"): Behind it, in the pool, the voices have gone back to the tide. }
-> voices_on_the_gate ->
- (sluice_opts)
* [Open the sluice and let it go home]
    -> open_it
* [Seal the gate again with it on this side]
    -> seal_it
* {not has_tag("no_combat")} [Kill it, and knot the gate over it]
    -> kill_it
* (corran_slew_it) {has_tag("no_combat") && fate_corran == "with"} [Ask Corran to kill it]
    -> kill_it
* {has_tag("water_breath") && has_tag("read_wards") && has_tag("mend_wards")} [Go under and knot the gate so the water stays and the dead can pass]
    -> third_knot

// Everyone with you has an opinion about the gate, and says it once.
= voices_on_the_gate
{has_company(): You tell them what the ledger says, and what you think the choices are.|You go over what the ledger says, and what you think the choices are.} If the gate opens, the water behind it goes out into the mere, and the Serpent with it, and the lower fields go under. If you seal it, the ward holds and the thing stays where it has always been.
{ fate_pip == "with":
    "Let it out," Pip says at once. "It's been knocking. You heard it. You don't leave something knocking."
}
{ fate_corran == "with":
    Corran rubs his jaw. "That barley's half the village's winter," he says. "I've seen a hungry winter. People do things in a hungry winter." He doesn't say which way he'd go. He has been given enough orders, and he does not seem to want to give you one.
}
{ fate_ilse == "with":
    { has_tag("ward_blind"):
        Ilse points at the pool, and then at the gate, and makes the sign for wait. She wants you to think about it longer than you have.
    - else:
        Ilse writes, rubs it out, and writes again. THEY DID NOT CHOOSE THIS. THE VILLAGE DID NOT CHOOSE IT EITHER. She looks at what she has written and underlines the second line.
    }
}
{ fate_pip != "with" && fate_corran != "with" && fate_ilse != "with":
    There is nobody to ask. You stand in the cold with the lamp and argue it with yourself, and neither of you wins.
}
->->

= open_it
You find the old pins at the gate's foot, half rusted through. { fate_corran == "with": Corran puts his shoulder to the bar beside yours. }
They come out one at a time, and on the last one the gate swings.
The water goes out of the chamber all at once, and the Serpent goes with it, out through the old cut into the mere. It is singing. You can hear the names in it as it goes, a whole village of them. One carries over the rest, a man's voice calling his own name across the water as if someone on the shore might answer. Maddoc.
~ add_name(name_maddoc)
Out beyond the cut the mere comes up over the lower fields. The winter barley is in those fields. You can hear the water going over the dykes, and there is nothing to be done about it.
You knot what is left of the ward-thread round the open gate. It holds, just. It is weaker than it was.
{ has_tag("serpent_kin"): For a moment, in the open water, you feel something you have no word for in any tongue but fen. Somebody has come home. }
{ fate_pip == "with":
    Pip watches it go with the shawl pulled up over her mouth. "Good," she says. "Good."
    ~ shift(pip_trust, 1)
}
~ shift_village(-2)
~ shift_ward(-1)
-> climb

= seal_it
{ bargain:
    It is still lying across the foot of the gate, out of your way, because you asked it for the way past.
}
You drive the pins home and knot the thread fresh through the iron, tight, as the ledger says to. The gate stops leaking. The ward runs strong through it, stronger than it has been in your lifetime.
The village keeps its fields and its winter.
On the other side, the Serpent starts knocking again, slow and patient. It has had two hundred years of practice. The voices go on under the water.
~ shift_ward(2)
{ fate_ilse == "with":
    ~ shift(ilse_trust, -1)
}
{ fate_pip == "with":
    Pip looks at the gate and then at you, and does not come and stand next to you on the way out.
    ~ shift(pip_trust, -1)
}
{ bargain:
    The knocking stops. Then one voice comes through the wood, in fen-speech. It says the word for a promise broken, which is the same word as for a net cut loose.
    ~ break_promise()
    { has_tag("oathbound"): You feel it in your mouth, like a tooth gone. You will not talk anyone round again. }
}
-> climb

= kill_it
{ bargain:
    It is still lying across the foot of the gate, out of your way. It does not expect anything.
    ~ break_promise()
    { has_tag("oathbound"): You feel the promise go. You will not talk anyone round again. }
}
{
- tunnel.sluice.corran_slew_it:
    "Corran," you say. You can't do it yourself, and he doesn't make you say so.
    He goes in up to his chest with the boat hook.
- has_tag("fighter"):
    You go in after it with your blade.
- else:
    You go in after it with your knife and the lamp-hook, which is what you have.
}
{ fate_pip == "with":
    It is bigger than any of you, and it thrashes when it is hurt, all along its length at once.
    { roll("might", 13):
        You shout for Pip to get back. She does, and the tail goes over the place where she was standing.
        -> serpent_dies(true) ->
        -> knot_empty
    - else:
        -> pip_taken
    }
}
-> serpent_dies(true) ->
-> knot_empty

= pip_taken
You shout for Pip to get back, too late. The tail takes her off the ledge on its way down, and the water closes over both of them.
~ set_fate("pip", "dead")
-> serpent_dies(false) ->
-> knot_empty

= knot_empty
With nothing on the other side of it, the gate is only a gate. You drive the pins home and knot the thread through the iron, and it holds. The chamber is very quiet. The water in the pool goes flat and stays flat.
-> climb

// Fenfolk Rite: a knot the founders never thought to tie.
= third_knot
You go under with the lamp held up behind you and read the gate like a net, knot by knot. The thread runs through the iron in one long seam. If it were tied across the seam instead of along it, the water would stay and anything with no body to stop it could pass.
It is a long knot. You have to hold your breath for all of it.
{ roll("wits", 17):
    -> knot_holds
}
Halfway through, the thread bites back. It goes through your hands like wire. You come up choking, with both palms cut open, and the knot you were tying slides loose and is gone. # portrait:player:wounded
{ has_tag("frail"): You sit in the water against the chamber wall until the dark stops coming in at the edges. }
You cannot do it twice tonight.
-> sluice.sluice_opts

= knot_holds
You tie the last turn with your lungs burning and come up into the air. The gate stays shut. Nothing leaks.
The Serpent puts its head against the wood and goes through it, slowly, and as it goes the voices thin out, one by one, until the chamber is empty and you can hear the mere on the far side, calm.
The fields will stay dry, and the ward is stronger for it. It is some time before you have your breath back.
~ shift_ward(1)
-> climb

// ----------------------------------------------------------------------------

// The climb out: the tunnel comes up at the fen landing, then dawn on the causeway in act2-common.ink.
= climb
Past the sluice the tunnel turns uphill toward the fen end. The water drops to your knees, then your ankles, and then you are on dry steps that go up and up into the dark. # portrait:none
{ not pip_taken && (fate_pip == "with" || fate_corran == "with" || fate_ilse == "with"):
    -> landing
}
-> daylight

// One quiet moment on the way up, with whoever is still there.
= landing
Halfway up there is a landing cut into the rock, with a stone bench along one side where the fishers used to sit and get their breath with a catch on their backs. You stop there. Everybody needs it.
* {fate_pip == "with"} [Sit with Pip]
    -> quiet_pip_landing
* {fate_corran == "with"} [Sit with Corran]
    -> quiet_corran_landing
* {fate_ilse == "with"} [Sit with Ilse]
    -> quiet_ilse_landing
* [Keep watch at the top of the steps]
    You stand at the top of the next flight with the lamp and listen down the tunnel. There is nothing to hear but water dripping. After a while the others get up without being told, and you go on.
    -> daylight

= quiet_pip_landing
Pip has taken the shawl off and is wringing it out over the steps, a twist at a time, very carefully, so as not to pull the darn.
{
- told_cold:
    She sits at the far end of the bench, as far from you as it goes, and wrings out the shawl until there is no water left in it, and then goes on wringing it.
- told:
    "Would she know me?" she asks. "If she came up the causeway. Would she know it was me?"
    You tell her you don't know. She nods. It seems to be the answer she expected.
    "She used to sing the eel song," Pip says. "Hush now, eel. I used to pretend to be asleep so she'd keep going." She folds the shawl in four and puts it inside her coat.
- pips_question.lied_pip:
    "When she comes back," Pip says, "I'm going to show her I can read." She can't. She says it anyway. "You could teach me. Couldn't you? Before she comes back."
    You say you could. She leans against you and is asleep in a minute, with the wet shawl in her lap.
- pips_question.corran_told_pip:
    She sits with her back to Corran and her shoulder against you. After a while she says, without turning round, "He could have just not told me." Then, more quietly: "I'm glad he did."
    Across the landing Corran pretends not to have heard, and does a bad job of it.
- else:
    She asks if you can swim. You say yes. She says she can too, a bit, her mum taught her off the fen landing, and that her mum could swim the whole way across the mere and back without stopping, which is not true and which you do not argue with.
}
-> daylight

= quiet_corran_landing
Corran has his boots off and is wringing out his socks, which is the least soldierly thing you have ever seen him do.
{
- Learned ? corran_escort:
    "I counted the steps," he says, "that night. Coming back up. Two hundred and twelve. I don't know why I counted." He puts one sock back on. "Two hundred and twelve, and it didn't take long enough."
- serpent_fate() == "slain":
    "I've killed things in my time," he says. "Men, mostly. You know where you are with men." He looks back down the dark. "I didn't like the sound it made. All of them at once."
- else:
    He tells you about his first winter in the garrison, when he was sixteen and the sergeant made him sleep in the gatehouse with the door open so he would learn to stay awake. "I learned to sleep standing up instead," he says. "Kept me alive for thirty years."
}
He puts his boots back on and is first on his feet.
-> daylight

= quiet_ilse_landing
Ilse sits very straight on the bench with her slate in her lap.
{
- has_tag("ward_blind"):
    She takes your hand and turns it palm up, and with one finger she draws the sign for them, slowly, and then the sign for wait. She does it twice more, until you nod. You think she means the ones below. You think she is asking you to come back for them.
- alcove:
    The names from the alcove are still on her slate. She holds it out to you and points at your mouth and then at the slate. She cannot say them. She wants someone to.
    You read them out, all of them, quietly, on the landing in the dark. When you have finished she wipes the slate clean for the first time since the alcove, and nods.
- else:
    She writes: THE CHOIR HAD A HYMN FOR THE BOATS. Then she rubs out BOATS and writes DROWNED. Then she rubs it all out and sits holding the slate against her chest until it is time to go.
}
-> daylight

= daylight
At the top there is grey light on the steps ahead and the smell of reeds. You come out at the old fen landing, at the far end of the causeway, as the sun comes up. # bg:fen # portrait:none
{
- serpent_fate() == "home":
    The lower fields are gone under the mere. Up on the causeway people have come out of their houses to look at it, and some of them are looking at you.
- serpent_fate() == "sealed":
    Behind you, down in the rock, something knocks once against wood. Then it is only the reeds.
- serpent_fate() == "passed":
    The fields are dry. Out on the mere, a long pale shape lies on the water for a moment and then goes under, and a flight of duck gets up off the reeds all together.
- else:
    The mere is flat and grey. Nothing moves on it.
}
{
- tam_fate() == "saved":
    Mother Agathe is at the landing in her shawl, and Tam is beside her, wrapped in a blanket. She does not thank you. She takes your hand in both of hers and holds on, and that night the whole village will know what you did.
    ~ shift_village(2)
- tam_fate() == "lost":
    Mother Agathe is at the landing in her shawl. She looks at your face and does not need to ask. She turns round and walks back up the causeway on her own, and you let her.
- tam_fate() == "missing":
    Mother Agathe is at the landing, asking everyone who comes up the causeway whether they have seen Tam.
}
{ pip_taken:
    -> after_pip
}
-> dawn

= after_pip
Hardly a word was said on the way up.
{ fate_corran == "with":
    { Learned ? corran_escort:
        Corran does not look at you once. He walked the mother down this tunnel, and now he has walked back up it without the daughter. At the landing he sits down on the steps with his back to you.
        ~ shift(corran_trust, -3)
    - else:
        Corran carries the lamp. He does not ask you anything, and you are grateful for it.
    }
}
{ fate_ilse == "with": Ilse writes nothing all the way up. Her slate stays blank. }
-> dawn

// ----------------------------------------------------------------------------

// Facts from the tunnel that the next act reads.

// What became of the Serpent: "home", "sealed", "slain", "passed", or "none" if the tunnel was not taken.
=== function serpent_fate() ===
{
- tunnel.serpent_dies:
    ~ return "slain"
- tunnel.open_it:
    ~ return "home"
- tunnel.seal_it:
    ~ return "sealed"
- tunnel.knot_holds:
    ~ return "passed"
- else:
    ~ return "none"
}

// "home" if he never came down, then "saved", "lost", or "missing" if nobody went into the gallery.
=== function tam_fate() ===
{
- tam_stays_home():
    ~ return "home"
- tunnel.tam_safe:
    ~ return "saved"
- tunnel.tam_lost:
    ~ return "lost"
- else:
    ~ return "missing"
}

=== function promised_serpent() ===
~ return tunnel.bargain > 0
