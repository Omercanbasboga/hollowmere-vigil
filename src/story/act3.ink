// Act 3: the tithe cart at dawn, the Wardens' Gallery, and the ward-stone.

=== cart ===
The keep gate stands open on the morning. # bg:causeway # portrait:none
Mist lies on the mere in a flat white sheet, and the causeway runs down out of it to the village with every roof still wet. Somebody down there is splitting wood.
{ garrison_guards(): The watch has come out of the keep behind you. Forty men stand in two ranks along the causeway wall with their captain at their head, and the knot in his skull pulls toward the stone. At the foot of the causeway people have stopped to stare up at them. They keep their distance. }
{ garrison_guards() && vault.kept_watch: Corran is at the end of the rear rank, eyes front. He does not look at you. }
{ fate_corran == "with": Corran leans on the gatepost with the boat hook, watching the road. }
{ fate_pip == "with": Pip sits on the mounting block, kicking her heels against it{tunnel.pip_shawl:, with the blue shawl knotted at her throat}. }
{ fate_ilse == "with": Ilse stands a little apart with her slate held flat against her coat. }
{ fate_corran != "with" && fate_pip != "with" && fate_ilse != "with" && not garrison_guards(): There is nobody at the gate but you. }
{ fate_reeve:
- "ruling":
    -> ruling
- "exposed":
    -> exposed
- "seized":
    -> seized
- else:
    -> agathe_alone
}

// The Reeve still rules, and the lot has been drawn.
= ruling
The tithe cart comes up out of the mist at a walk. It is a peat cart with the sides taken off, drawn by the Reeve's grey mare. # portrait:reeve:calm
{ corran_on_cart():
    Corran is on the box with the reins. He has a garrison coat on again, with new badges sewn to it, and he does not look up at the gate.
- else:
    One of the Reeve's men leads the mare by the bridle.
}
Another man walks behind with a cudgel through his belt, and Reeve Odo Harl walks beside the wheel in his good coat.
{
- cart_pilgrim() == "tam":
    Tam sits in the back with his knees drawn up. The lot fell on him at first light. He has his boots on, laced to the top, and he keeps looking at them.
- tam_fate() == "saved":
    Mother Agathe sits in the back on a folded sack. The lot fell on Tam at first light, and she climbed into the cart before the clerk had finished reading it out. She has her net needle in her hand and nothing to mend.
- tam_fate() == "lost":
    Mother Agathe sits in the back on a folded sack. When the lot came out with a stranger's name on it she asked to go instead. There is nobody left in her house to stop her.
- else:
    Mother Agathe sits in the back on a folded sack. Tam never came home from the water stair. She waited at the landing until the lot was drawn, and then she put her own name in the cart.
}
{ fate_pip == "with": Pip has stopped kicking her heels. She knows {pilgrim_is_tam():Tam|Agathe}. Everybody in the village does. }
{ betrayal_fires():
    -> betrayal
}
-> ruling_choice

= ruling_choice
{ spoils >= 1 && not betrayal:
    The Reeve sees you at the gate and comes up ahead of the cart. He greets you by your office, warmly, as one man of business greets another.
    "There's a seat on the council going, now Aldous is gone," he says, low. "And a share of the tithe-rights with it. The keep's share. It always should have had one." He glances back at the cart. "We'll see this done first, of course."
}
{ betrayal: The Reeve has not moved from the wheel. "Then it's the lot," he says, "as it always was," and his voice is not quite steady. }
* (let_through) [Stand aside and let the cart go down]
    You step back from the gate. The cart goes past you and round to the stair door, and the Reeve's man helps {pilgrim_is_tam():Tam|Agathe} down, quite kindly.
    -> cart_went_down
* (freed) {can_free()} [Take {pilgrim_is_tam():Tam|Agathe} off the cart]
    -> free_pilgrim
* (talked_round) {can_persuade() || has_tag("sense_lie")} [Talk the Reeve round]
    -> words
* (took_seat) {spoils >= 1 && not betrayal} [Take the seat, and let the cart go down]
    "The keep's share," you say. "Yes."
    He shakes your hand on it in front of his men. Then the cart goes past you and round to the stair door, and the Reeve's man helps {pilgrim_is_tam():Tam|Agathe} down.
    ~ spoils = spoils + 1
    -> cart_went_down

// Whoever watched the pilgrim go by says so, once.
= cart_went_down
{ fate_ilse == "with":
    { has_tag("ward_blind"):
        Ilse makes the sign for no, once, and then turns her back on the cart.
    - else:
        Ilse writes nothing. She turns the slate face in against her coat and keeps it there.
    }
    ~ shift(ilse_trust, -2)
}
{ fate_pip == "with":
    { pilgrim_is_tam():
        "That's Tam," Pip says to you, as though you might not have noticed. "He gave me his old cap."
    - else:
        "That's Agathe," Pip says to you, as though you might not have noticed. "She gives me bread."
    }
    ~ shift(pip_trust, -2)
}
-> descent

= free_pilgrim
You walk out to the cart and hold up your hand for {pilgrim_is_tam():Tam|Agathe} to take.
The man with the cudgel takes it out of his belt.
{
- garrison_guards():
    Behind you forty men take one step forward together. The sound of it carries all the way down to the village. The man with the cudgel puts it back through his belt.
    -> freed_home
- has_tag("no_combat") && can_persuade():
    You cannot fight him, so you talk to him instead, quietly, about his own children, and the lot-crock, and how many shells are left in it. He looks at the Reeve. The Reeve does not look back. In the end he steps aside.
    -> freed_home
- has_tag("no_combat"):
    Corran steps in front of you with the boat hook held crossways. "Go on," he says to the man. "Try."
    { roll("might", 13):
        The man looks at the boat hook and at Corran's face, and steps back.
        -> freed_home
    - else:
        The man tries. Corran goes down on one knee on the causeway with blood on his mouth, and the cart goes on round to the stair door with {pilgrim_is_tam():Tam|Agathe} still in it.
        -> free_failed
    }
- else:
    { roll("might", 13):
        He swings once. You take it on the arm and put him down on the stones, and he stays there.
        -> freed_home
    - else:
        He swings once, and you are on the causeway with your ears ringing and the taste of iron in your mouth. # portrait:player:wounded
        By the time you can stand the cart has gone on round to the stair door with {pilgrim_is_tam():Tam|Agathe} still in it.
        -> free_failed
    }
}

= freed_home
{ pilgrim_is_tam():
    Tam gets down off the cart and stands in the road. Then he runs, all elbows, down the causeway toward his grandmother's door.
- else:
    Agathe gets down off the cart slowly, one hand on your arm. "Well," she says. She puts the net needle away in her apron and walks home.
}
The Reeve looks at you, and then up at the gate. "Then whatever comes up the causeway tonight is yours," he says, and takes the mare's head himself and turns the cart round.
~ shift_village(1)
-> descent

= free_failed
{ has_tag("no_combat"):
    Corran gets up and wipes his mouth on his sleeve. He does not say anything.
- else:
    You get up on your own.
}
The Reeve has gone round to the stair door with the cart.
-> descent

= words
{
- can_persuade():
    You talk to him at the wheel where his men cannot hear. You do not tell him he is wrong. You tell him he is tired, and that he has been carrying the lot-crock up and down this causeway for nine years, and that he could put it down.
- well_meeting.went_alone:
    "You said you drew Edric's name and didn't put it back," you say. "That was true. You've told yourself every winter since that the stone needed him. That part you never believed. I can hear it."
- else:
    You tell him what you hear in his voice when he says the wards want tending: a man repeating something he stopped believing a long time ago. You tell him the whole causeway would hear it too, if he gave them the chance.
}
He stands with his hand on the wheel for a long while.
Then he tells his man to turn the cart round. {pilgrim_is_tam():Tam|Agathe} gets down and walks home beside the mare, and nobody stops {pilgrim_is_tam():him|her}.
By noon, you hear later, the Reeve had gone to the well on his own and told the whole village what the pilgrimage was, and stepped down off the curb, and gone home.
~ set_fate("reeve", "exposed")
-> descent

// The Reeve offers Corran his pardon in exchange for the Warden.
= betrayal
{ corran_on_cart():
    Corran ties off the reins and gets down off the box.
- else:
    Corran pushes himself off the gatepost.
}
The Reeve does not look at you. He speaks to Corran.
"Same as last winter, Sergeant. The pardon stands. Aldous wrote it himself, in his book: a Warden in the stone holds it a lifetime. Nobody else's child goes down for thirty years." He nods at the gate. "Walk the Warden down, and it's done."
Corran has a coil of rope over his shoulder. He looks at it, and then at you.
{ garrison_guards():
    -> watch_stands
}
{ fate_pip == "with" && pip_trust >= 2:
    -> pip_warns
}
-> scuffle

= watch_stands
He takes one step toward the gate, and forty men move between him and you without a word of command. The captain's body stands in front of them with your knot pulling at its chest.
Corran stops. He looks along the ranks. He knows what a line looks like.
He drops the rope on the causeway and walks away down it, past the cart and the Reeve, toward the fen road, and he does not look back.
~ set_fate("corran", "left")
-> ruling_choice

= pip_warns
Pip is off the mounting block before anyone else has moved.
"He's going to tie you," she says, loud enough for the village to hear. "He's got his hand on the rope. Look at his hand."
Everybody looks at his hand. Corran looks down at it too.
He lets the rope fall. "She's right," he says, to no one in particular, and walks away down the causeway, past the cart and the Reeve, toward the fen road, without once looking at her.
~ set_fate("corran", "left")
-> ruling_choice

= scuffle
He comes at you fast and low. Somebody taught him how to take a man who might run.
{ roll_tag("might", 13, strong_tag()):
    You get your arm free and your weight under him, and the two of you go into the causeway wall together. He goes over it. The mere is deep under the keep, and he is in a soldier's coat.
    You stand at the wall with the Reeve's men and look at the water. It closes and goes flat, and he does not come up.
    ~ set_fate("corran", "dead")
    { fate_pip == "with": Pip has both hands over her mouth. }
    { fate_ilse == "with": Ilse writes nothing at all. }
    -> ruling_choice
- else:
    -> taken
}

// He wins. The Warden goes to the stone instead of the pilgrim.
= taken
He is quicker than you, and he has done this before. The rope is round your wrists before you have finished turning. # portrait:player:wounded
"I'm sorry," he says, and he means it, and he ties the knot anyway.
{ fate_pip == "with":
    Pip goes for him with both fists. The Reeve's man catches her by the collar and holds her off the ground, not hard, until she stops.
}
{ fate_ilse == "with":
    { has_tag("ward_blind"):
        Ilse makes the sign for no in Corran's face, again and again. He does not know what it means, and he does not ask.
    - else:
        Ilse writes on her slate and holds it up in front of Corran's face. He reads it, and keeps walking you to the door.
    }
}
{pilgrim_is_tam():Tam|Agathe} climbs down off the cart. There is no need for a pilgrim this winter. The Reeve sends {pilgrim_is_tam():him|her} home.
~ act3_choice = "taken"
~ set_fate("corran", "betrayer")
-> ending

// The village has turned on the Reeve, and brings him to the Warden.
= exposed
The village comes up the causeway. # portrait:reeve:calm
Not all of it, but a good part: the smith, the fishwife from the eel stall, the woman who held her son too hard at the well. They have the Reeve in the middle of them with his hands tied in front of him with net cord. {well_meeting.expose: There is a lantern burn across his cheek from last night.|His good coat is torn at the shoulder.} He walks up on his own feet and does not argue.
"Take him down," the smith says. "He sent ours. Let him go himself, and that's the end of the lot."
They are all looking at you. They want somebody else to be the one who does it.
~ shift_village(2)
* (took_reeve) [Take him down with you]
    You take the end of the cord from the smith. The Reeve comes without being pulled.
    "I'd have done the same," he says to you on the step, quietly. "In their place."
* [Send them home, and him with them # check:presence:13]
    "Nobody's going down for the lot," you say. "Not him either. Take him home."
    { roll_tag("presence", 13, "villagers_trust"):
        You say it again to the smith, and then to the others one at a time, by name where you know it. The fishwife is the first to look away. The smith picks at the knot until the net cord comes off the Reeve's wrists, winds it round his fingers and puts it in his pocket. They go back down the causeway in twos and threes, and the Reeve walks among them with nobody holding him.
    - else:
        They do not like it. The smith says something you do not catch, and somebody laughs at it. They go back down the causeway with the Reeve still tied in the middle of them, and the fishwife spits on the keep step before she follows.
        ~ shift_village(-2)
    }
- -> descent

// The Reeve has been in the cold store since the cellar. Nobody else knows.
= seized
The causeway is empty this morning. Down at the well, people are standing about waiting for a lot that nobody is there to draw. They keep looking up at the keep.
The Reeve has spent the night in the old cold store among Aldous's apples. When you unlock the door he is sitting on a barrel with his coat buttoned to the neck. # portrait:reeve:calm
"They'll be at the well," he says. "Waiting. They won't know what to do with themselves." He sounds almost sorry for them.
* (brought_reeve) [Bring him down to the stone]
    "Up," you say. He gets up. He knows where you are taking him, and he walks ahead of you to the stair without being told the way.
* [Lock the door on him again]
    You lock it again. He does not call out. You hear him sit back down on the barrel.
* [Let him go home]
    You leave the door open and stand aside. He looks at you, and at the door, and walks out past you and down the causeway to the village without a word. Whatever he tells them at the well, he does not mention the cold store.
- -> descent

// The Reeve is dead. Agathe comes up alone to finish what he started.
= agathe_alone
No lot is drawn this morning. There is no one left to draw it.
Mother Agathe comes up the causeway alone, with her shawl over her head and her net needle in her apron. # portrait:agathe:calm
"They're frightened," she says. "Odo's dead, and nobody knows whose turn it is, and they'll be at each other's doors by tonight." She looks past you at the stair. "Somebody has to go down. Better an old woman than a child."
{ tam_fate() == "lost": She does not say Tam's name. }
* (agathe_kept) [Let her come down with you]
    "All right," you say. She nods once and comes in through the gate.
* [Send her home # check:presence:13]
    "Go home, Agathe."
    "And tell them what?" she says.
    { roll_tag("presence", 13, "persuade"):
        "Tell them nobody's going," you say. "Not this winter. Tell them the Warden said so, and if they want to hear it from me they know where the keep is."
        She looks at you for a while. Then she nods and goes. From the gate you watch her stop at the well and talk, and one by one the people round it give up waiting and go back to their own doors.
        ~ shift_village(1)
    - else:
        You have nothing to give her that she would believe. She goes anyway, slowly, and the people waiting at the foot of the causeway watch her come back down it alone.
        ~ shift_village(-1)
    }
- -> descent

// ----------------------------------------------------------------------------

=== descent ===
Halfway down the stair to the stone there is a door you have walked past more times than you could count. # bg:gallery # portrait:none
Aldous kept its key on his belt. It is on yours now. The ledger is plain about it, in the old hand at the front: nobody draws or drives the Nail who has not first walked the Wardens' Gallery. It does not say why.
{ pilgrim_at_stone():
    { cart.agathe_kept:
        Agathe comes down behind you, one hand on the wall.
    - else:
        {pilgrim_is_tam():Tam|Agathe} comes down behind you with the Reeve's man at {pilgrim_is_tam():his|her} elbow.
    }
}
{ reeve_at_stone(): The Reeve goes down ahead of you with his hands tied. He knows the stair better than you do. }
{ garrison_guards(): The watch halts on the stair above. There is no room for forty men in the gallery, and they do not ask for it. }
The gallery is a low passage cut through the rock, longer than the keep above it. Both walls are niches, and in each niche a Warden lies under their own name, the oldest at the far end in the dark.
Every surface is covered in grave moths, so thick that the niches look furred with them. The lamp makes them shift their wings. # portrait:grave-moth:calm
{ echoes >= 2:
    -> moths_part ->
- else:
    -> moth_storm ->
}
-> aldous

// The moths lift when strangers come in. They are only frightening.
= moth_storm
At the first step they lift, all of them at once, and the passage is full of them. They are cold against your face and in your hair and at the corners of your mouth. You cannot see the lamp in your own hand.
* [Walk on through them]
    { roll("nerve", 13):
        You shut your eyes, put one hand on the wall, and walk. They brush past you and over you and do not hurt you. When you open your eyes again they have settled, and you are halfway down the gallery.
    - else:
        You put your hands up to beat them off, and feel them come apart against your palms, dry as ash. You stop at once. It is too late for a few dozen of them. The rest settle back onto the niches, and the ward under the floor feels a little thinner.
        ~ shift_ward(-1)
    }
* [Stand still until they settle]
    You stand still. It takes a long time, and nobody behind you moves either.
    { roll("luck", 13):
        Then they settle, a few at a time, back onto the names they came from. The last one comes down on the back of your hand and stays there. It rides with you the length of the gallery, opening and shutting its wings. # luck:good
        ~ fortune += 1
        {
        - fate_pip == "with":
            Pip walks at your elbow the whole way so she can watch it, and forgets to be frightened.
            ~ shift(pip_trust, 1)
        - fate_corran == "with":
            "They did that for Aldous," Corran says. "Never for anybody else." He walks at your shoulder after that.
            ~ shift(corran_trust, 1)
        - fate_ilse == "with":
            Ilse sees it and lays two fingers on the back of her own hand, in the same place. She keeps them there until the far door.
            ~ shift(ilse_trust, 1)
        }
    - else:
        Then a draught comes down the stair behind you and they go up again, all of them, and the lamp goes out. You feel your way on in the dark with one hand on the niches. Somewhere past the middle you walk into the corner of one, and it opens your eyebrow. # luck:bad # portrait:player:wounded
        By the time the lamp is lit again they have settled, and there is blood in your eye.
    }
- ->->

= aldous
Aldous is in the last occupied niche, near the far door, where you and the stable boy carried him in the spring. He is in his good coat with his boots on. Moths sit on his chest.
{ echoes >= 1 && not (Learned ? vigil_repeats):
    -> own_niche ->
}
His hands are folded on his chest, over something flat and square.
{
- truth >= 2:
    You know enough now to look. You lift his hands, and under them there is a letter, sealed, with your name on the front in his small square writing.
    -> aldous_letter ->
- remembers("stone_hunger"):
    -> stone_known
- else:
    You do not move them. It seems a poor thing to do to a dead man on a hunch.
}
-> after_letter

= stone_known
* ["I know what this stone is."]
    -> knows_the_stone ->
    -> aldous_letter ->
* [Leave him be]
    You leave his hands where they are.
- -> after_letter

// Aldous's last letter. The fourth layer.
= aldous_letter
You break the seal and read it by the lamp.
If you are reading this, you walked down here first as the book says, and you knew enough to look under an old man's hands. Good.
I renewed the ward thirty-one winters ago with Marit of the Choir, who went in her sister's place. I told myself it held back the Hollow. There is no Hollow. I have read every page the founders left, and not one of them says what is under the mere. They only say what the stone needs.
The stone eats to stay a stone. What it eats does not rest. It comes back up the causeway on bell nights as the very thing we tell the village the stone keeps out.
I should have pulled the Nail, and I did not. I did not know what would come up the causeway if I did, and by the time I was sure, Odo's boy was on the list. I know that is not a reason.
Do not trust anyone who is sure. I was sure for thirty years. A.
~ learn(stone_hunger)
~ learn(last_renewal)
~ add_name(name_marit)
{ fate_corran == "with": Corran reads it over your shoulder, moving his lips. When he gets to the end he goes and stands by the far door with his back to you. }
->->

= after_letter
{ fate_ilse == "with" && not (Learned ? ilse_sang) && ilse_trust >= 1:
    -> ilse_tells
}
-> pips_truth

// Ilse tells the Warden in front of the man who ordered it.
= ilse_tells
Ilse has stopped at Aldous's niche. She looks at him for a long time. # portrait:ilse:calm
{ has_tag("ward_blind"):
    Then she takes your hand and lays it on her own chest, and then on her throat. She makes the sign for them and points through the far door, down, toward the stone. Then she points at Aldous.
    You say it out loud, slowly, to be sure. Her sister. Her voice. The stone. Him. She nods at each one.
- else:
    Then she writes, and for once she does not rub any of it out.
    HE BROUGHT US DOWN THIS STAIR. MARIT AND ME. THE LOT WAS MINE. SHE TOOK IT. I SANG HER IN.
    She lets you read it twice.
}
~ learn(ilse_sang)
~ learn(last_renewal)
~ add_name(name_marit)
~ shift(ilse_trust, 1)
-> pips_truth

// Pip's question in Act 3, for a Pip who has not asked yet.
= pips_truth
{ fate_pip != "with" || not warden_knows_nell() || pip_knows_nell() || lied_to_pip():
    -> collapse
}
Pip has been reading the names on the niches with her finger, or pretending to. She stops and comes back to you. # portrait:pip:calm
"These are all dead," she says. "All of them down here." Then, before she can stop herself: "Is my mum? You know. You've known all night."
* (pip_told_now) [Tell her the truth]
    "Yes," you say. "She went down to the stone last winter and she didn't come back up. What comes up the causeway on bell nights is what's left of the ones who went down. She's one of them."
    { pip_trust < 1:
        Pip backs away from you along the niches. Then she turns round and runs, back down the gallery and up the stair, and you hear the door at the top bang shut.
        ~ set_fate("pip", "ran")
        -> collapse
    }
    Pip doesn't say anything for a long time. Then she takes hold of your sleeve, and keeps hold of it.
    ~ shift(pip_trust, 2)
* (pip_lie_now) ["She's somewhere warm, Pip."]
    "Somewhere warm," you say. "Not down here."
    Pip looks at the niches, and at you, and nods. She lets it be true because she wants it to be.
* (corran_tells_now) {fate_corran == "with" && (Learned ? corran_escort)} [Look at Corran]
    Corran sees you look, and sees what you are asking. He crouches down in front of her on the gallery floor, among the moths.
    He tells her that he walked her mum down to the stone, and what she asked him all the way down. He doesn't make it any smaller than it was.
    Pip hears him out. Then she hits him in the chest, once, as hard as she can. He lets her. She comes and stands on your far side, away from him.
    ~ shift(corran_trust, 1)
    ~ shift(pip_trust, 1)
- -> collapse

// The gallery roof. A Pip who trusts the Warden and knows her mother is below runs for the Nail.
= collapse
{ fate_pip != "with" || pip_trust < 2 || not pip_knows_now():
    -> volunteers
}
The far door stands open on the last stair down. Pip sees it before you do.
"If the nail's out, nobody has to go in," she says. "That's right, isn't it? Nobody." She is already running.
The props at the far end of the gallery were set when Aldous was a boy. You hear the first one go as she passes it.
{ has_tag("stoneskin") && has_tag("can_revive"):
    -> shielded
}
* (ran_after) [Go after her]
    { roll_tag("might", 9, "force"):
        You reach her two strides from the door and take her by the collar and the coat and throw yourself backwards with her. The roof comes down where she was. The noise goes on for a long time.
        -> pip_held
    - else:
        -> roof_falls
    }
* [Shout for her to stop]
    "Pip! Stop!"
    { roll("nerve", 13):
        She stops dead, and turns round to see what you want, and the roof comes down between her and the door.
        -> pip_held
    - else:
        -> roof_falls
    }

// Barrowkin Mender: the roof comes down on a back that can take it.
= shielded
You are already moving. You catch her two strides from the door and put her down against the wall and put yourself over her, hands flat on the rock on either side of her head.
The roof comes down on your back. It is very heavy, and then it is very heavy for a long time, and then it stops. You stand up out of it with stone running off your shoulders. # portrait:player:wounded
Pip is under you without a mark on her, white with dust and furious. "I nearly had it," she says.
-> pip_held

= pip_held
When the dust settles there is a gap at the top of the fall, and beyond it the far door and the last stair, still standing.
{ fate_corran == "with" && (Learned ? corran_escort): Corran has Pip by both shoulders. He doesn't say anything. He doesn't let go either. }
-> volunteers

= roof_falls
The roof at the end of the gallery comes down. It is very loud, and then it is very quiet, and the moths come down out of the air and settle on the stones. # portrait:none
{ has_tag("can_revive") && not door.revived:
    -> pip_revived
}
You dig until your hands are no use. She is under the last of it, by the door, and it was quick.
~ set_fate("pip", "dead")
{ fate_corran == "with" && (Learned ? corran_escort):
    { collapse.ran_after:
        Corran digs beside you the whole time. When it is done he puts his hand on the back of your neck, once, and leaves it there.
        ~ shift(corran_trust, 2)
    - else:
        Corran digs with his hands. He does not look at you, and when you try to help he moves along so that you cannot.
        ~ shift(corran_trust, -3)
    }
}
{ fate_ilse == "with": Ilse writes nothing. Her slate hangs blank against her coat. }
There is a gap at the top of the fall. The far door is still standing.
-> volunteers

= pip_revived
You dig her out with your hands. She is not breathing.
You put your hands on her and do the thing Menders are told never to do lightly. It takes longer than it should. Then she coughs, and coughs again, and goes on coughing, and starts to swear. # revive
{ fate_corran == "with" && (Learned ? corran_escort): Corran sits down hard on the rubble and puts his face in his hands. # revive }
-> pip_held

// Pip's offer, and the grown-ups who will not let it stand alone.
= volunteers
{ fate_pip == "with" && pip_trust >= 3 && pip_knows_now():
    -> pips_offer
}
-> stone

= pips_offer
Pip stands at the far door looking down the last stair. You can hear the pool from here, and something in it humming. # portrait:pip:calm
"I'll go in," she says. "In the stone. Then I'm with her, aren't I." She says it quite reasonably. She has been thinking about it {tunnel.pip_shawl:since the shawl on the rail|all the way down the stair}.
{ remembers("pip_bound"):
    -> pip_offers_again ->
}
{ corran_offers():
    "No," Corran says. "Not you. Me, if it's anybody." He says it to you, not to her.
}
{ fate_ilse == "with" && (Learned ? ilse_sang):
    { has_tag("ward_blind"):
        Ilse puts her hand flat on her own chest and holds it there, looking at you.
    - else:
        Ilse writes, fast. ME. NOT HER. She underlines it twice.
    }
}
* ["No, Pip."]
    "No," you say.
    "You don't get to say," Pip says, but she takes your hand to go down the stair.
* [Say nothing]
    You say nothing. Pip looks at you to see if you will, and then goes down the stair ahead of you.
- -> stone

// ----------------------------------------------------------------------------

=== stone ===
The last stair comes out on the floor of the stone room, behind the stone. # bg:wardstone # portrait:none
{stone_room:The crack you saw yesterday runs|A crack runs} the whole height of it now, wide enough to put a hand in. The Nail stands in it, and the stone has let go of it a finger's width.
At the stone's foot the pool has come up through the floor, and the risen stand in it to their waists with their faces turned to the stone. A great many of them. Water runs off them and does not stop running. Near the front one of them is humming the eel song, slow, going up at the end of every line. There is a tin ring on its hand.
{
- serpent_fate() == "sealed": Under the floor, a long way off, something knocks on wood.
- serpent_fate() == "home": The pool is still rising. The mere has come up with the fields.
}
{
- choir_fire() == "fed": The room is warm. Somewhere in the hill behind the keep the choir is singing louder than it did last night.
- choir_fire() == "smothered": There is a fine grey ash floating on the pool.
}
{ garrison_guards(): The watch has come down the main stair behind you and formed up along the wall, the captain at their head. { vault.kept_watch: Corran stands at the end of the rank with his hat under his arm. } }
{ has_tag("hear_creatures"):
    -> heard_edric ->
}
{ fate_pip == "with":
    -> pip_at_the_pool ->
}
{ has_tag("keep_lore") && has_tag("read_wards"):
    -> founders_line ->
}
{ has_tag("sense_wards") && has_tag("sense_lie"):
    -> stone_lies ->
}
{ has_tag("speak_creatures") && has_tag("hear_creatures"):
    -> all_the_risen ->
}
{ fate_ilse == "with" && ilse_voice && ilse_trust >= 3:
    -> hymn_on_the_slate ->
}
-> known_names ->
{ corran_offers() && not descent.pips_offer:
    { remembers("corran_bound"):
        -> corran_dreamed ->
    }
    Corran comes and stands at your shoulder. "If it's to be somebody," he says, "it's me. I've walked enough people down here."
}
{ fate_ilse == "with" && (Learned ? ilse_sang) && not descent.pips_offer:
    {
    - has_tag("ward_blind"):
        Ilse puts her hand on her own chest and then on the stone, and looks at you.
    - ilse_trust >= 1:
        Ilse writes: IT WAS MINE THE FIRST TIME. LET ME.
    - else:
        Ilse writes: IT SHOULD HAVE BEEN ME. IT STILL SHOULD.
    }
}
{ not (Learned ? founders_pact):
    -> read_crack ->
}
{ remembers("self_bound"):
    -> stood_inside ->
}
You put your hand on the Nail. It is cold, and it is only iron{stone_room.touched_nail:, the same as yesterday}.
* [Renew the ward]
    -> renew
* [Pull the Nail]
    -> pull
* {rename_open()} [Speak the names into the stone]
    -> rename
* [Go up and ring the bell]
    -> ring
* {wake_open()} [Wake up]
    -> wake

// The crack is open far enough to show what the founders cut inside it.
= read_crack
The crack is wide enough now to see a little way into the stone. There are marks cut on its inner faces, small and close together, in rows.
* [Read the marks inside the crack # check:wits:13]
    You hold the lamp up to the crack and follow the rows in as far as the light goes.
    { roll_tag("wits", 13, "read_wards"):
        They are ward-marks, and they are writing as well. Whoever cut them knew both. BY THEIR GIVING THE STONE IS BOUND. Under that there is a list of households, too long to read by one lamp, and at the bottom: Sealed by Warden Ure, in the first year of the keep. None of those households ever drew a lot.
        ~ learn(founders_pact)
    - else:
        The light gives out a hand's depth in. You put your fingers into the crack to feel for the rest, and something in there closes on them, cold and slow. You pull free. When you look again the crack is a hair wider than it was.
        ~ shift_ward(-1)
        { difficulty == "black": Your fingers stay white to the second knuckle and will not warm. }
    }
* [Leave the marks alone]
    You leave them where they are.
- ->->

// Hollowtouched: one voice in the pool is asking for someone.
= heard_edric
Under the humming you can hear the rest of them, all talking at once, none of them to you. One voice, a young man's, keeps asking whether his father is coming. Under the question, he says his own name. Edric.
~ add_name(name_edric)
->->

// Pip and the song at the door.
= pip_at_the_pool
{
- pip_lied_to():
    Pip has heard the humming. She goes to the edge of the pool and stands there, and then she turns round to you.
    "Somewhere warm," she says. That is all she says. She goes and stands by the stair, as far from you as the room allows.
    ~ shift(pip_trust, -3)
    { promised_pip():
        ~ break_promise()
        { market.ask_to_come.promised:
            You told her you would find out where her mum went. You did, and then you told her something else.
        - else:
            At the market you told her you would not give her away, not this time. Then you lied to her about her mum.
        }
        { has_tag("oathbound"): A Speaker's promise. You feel it go. You will not talk anyone round again. }
    }
- door_outcome() == "killed" && not nightfall.pip_inside:
    Pip has heard the humming. She knows the tune, and she knows where she heard it last: at the gate, last night, before the thing there came apart on the stones.
    { door.corran_kills:
        "That's the one Corran killed," she says. "That's my mum's song. You told him to. You stood there and told him."
    - else:
        "That's the one you killed," she says. "That's my mum's song. You killed her at the gate."
    }
    You tell her the stone takes them back and they come up again. It does not help, and you did not expect it to. She will not come near you after that.
    ~ shift(pip_trust, -3)
- not pip_knows_now():
    Pip goes still. "That's Mum's song," she says. "The eel one." She looks at the ring on its hand, and she knows it, and she doesn't ask you anything at all.
}
->->

// Keepborn Rite: the founders' line round the foot of the stone.
= founders_line
Round the foot of the stone, under the water line, the founders cut their own names in ward-marks, so the stone would know who had bound it. You read them without meaning to. The first is URE.
{ fate_ilse == "with": Ilse sees where you are looking. }
* [Read it aloud]
    "Ure," you say. "Warden Ure. My family." You read the rest of the line after it, every name, out loud, to the risen in the pool.
    { fate_ilse == "with":
        Ilse comes and stands beside you until you have finished.
        ~ shift(ilse_trust, 2)
    }
    ~ learn(founders_pact)
* [Scratch it out]
    You kneel in the water and work at the name with the point of your knife until the marks are gone.
    { fate_ilse == "with":
        Ilse watches you do it. When you stand up, she has moved to the other side of the room.
        ~ shift(ilse_trust, -2)
    }
- ->->

// Ashen Speaker: the stone talks through the palm, and the heat shifts when it lies.
= stone_lies
You put your palm flat on the stone. It is warm, which it should not be, and it pulls.
It tells you, in the only way it can, that it needs a life to hold. That one will do. That then it will be quiet.
On the last part, the warmth under your hand shifts, the same small shift you have felt in a man's voice when he says he is not afraid. It will not be quiet. It has never once been quiet.
~ learn(stone_hunger)
->->

// Hollowtouched Speaker: all of them at once.
= all_the_risen
You speak to them. Not to one of them, to all of them, as you would speak to a crowd at the well.
The humming stops. One by one they turn from the stone to you, and the ones nearest give you their names, one after another. A fisher's wife called Lettice Fane. A boy called Hob, who says he is a Marrow, and that Coll is his uncle.
~ add_name(name_lettice)
~ add_name(name_hob)
->->

// Ilse has her voice and trusts the Warden: she gives them the hymn's first name.
= hymn_on_the_slate
{ has_tag("ward_blind"):
    Ilse takes your hand and turns it over and traces letters on your palm, one at a time, until you have them. AVELINE. Then she touches her throat and points at the stone. The first name in the Last Hymn. The first one the choir ever sang in.
- else:
    Ilse writes the first line of the Last Hymn on her slate and shows you. It is a name. AVELINE, WHO WENT IN FIRST. The choir has sung it at every renewal since.
}
~ add_name(name_aveline)
->->

// ----------------------------------------------------------------------------

// Renewing: one goes in, and the Nail goes home behind them.
= renew
The ledger's way is plain. One goes into the crack, and the Nail is driven home behind them, and the stone closes.
- (offer_menu)
* (chose_pilgrim) {pilgrim_at_stone()} [Give {pilgrim_is_tam():Tam|Agathe} to the stone]
    { fate_ilse == "with":
        -> objection(-> give_pilgrim, -2)
    }
    -> give_pilgrim
* (chose_reeve) {reeve_at_stone()} [Give the Reeve to the stone]
    { fate_ilse == "with":
        -> objection(-> give_reeve, -2)
    }
    -> give_reeve
* (chose_lost) [Push one of the lost back in]
    { fate_ilse == "with":
        -> objection(-> give_lost, -2)
    }
    -> give_lost
* {corran_offers()} [Let Corran go]
    -> give_corran
* {fate_ilse == "with" && (Learned ? ilse_sang)} [Let Ilse go]
    -> give_ilse
* {fate_pip == "with" && descent.pips_offer} [Let Pip go]
    -> pip_cost
* {fate_pip == "with" && not descent.pips_offer} [Give Pip. Nobody will come asking after her.]
    -> pip_cost
* [Go in yourself]
    -> give_self

// Ilse objects to an unwilling offering. Heeding her once sends the Warden back to choose again.
= objection(-> go_on, cost)
{ has_tag("ward_blind"):
    {Ilse steps in front of you and makes the sign for no, close to your face.|Ilse makes the sign for no again, slower, so that you cannot pretend to have missed it.}
- else:
    {Ilse writes NO and holds it up between you and the stone.|Ilse holds up the same word. She has not rubbed it out.}
}
* (heeded) [Heed her]
    You take your hand off the Nail. She lowers the {has_tag("ward_blind"):hand|slate}.
    ~ shift(ilse_trust, 1)
    -> offer_menu
+ {not heeded} [Go on]
    ~ shift(ilse_trust, cost)
    She turns her back on you, and on the stone.
    -> go_on
+ {heeded} [Step past her this time]
    ~ shift(ilse_trust, cost)
    You step round her. She lets you, and does not look at you again.
    -> go_on

= give_pilgrim
{ fate_pip == "with":
    Pip does not stay to see it. You hear her on the stair, going up two at a time, and then the door at the top.
    ~ set_fate("pip", "ran")
}
{ fate_corran == "with":
    ~ shift(corran_trust, -1)
}
{
- pilgrim_is_tam():
    Tam goes to the stone because the Reeve's man tells him to. He looks back once, at the stair, and then he goes in.
- tam_alive():
    Agathe gives you her net needle to hold. "Mind you give that to Tam," she says. "He'll lose it, but give it him." Then she goes to the stone.
- else:
    Agathe gives you her net needle to hold. "Somebody might want it," she says. Then she goes to the stone.
}
The crack takes {pilgrim_is_tam():him|her}, and closes, and you drive the Nail home.
~ act3_choice = "renew"
~ offering = "pilgrim"
-> ending

= give_reeve
The Reeve walks to the stone himself. Nobody has to make him.
At the crack he stops and says one word, quite clearly. Edric. Then he goes in, and you drive the Nail home behind him.
~ learn_secret("reeve_tithed")
~ act3_choice = "renew"
~ offering = "reeve"
-> ending

= give_lost
You wade into the pool. The risen do not move out of your way, and they do not stop you.
{ fate_pip == "with":
    You choose one near the back, away from the one with the tin ring. Pip watches which one you choose, and her breath goes out of her when it is not that one.
- else:
    You choose one near the back. It does not look at you.
}
You take it by the arm and walk it to the crack, and it goes in without a sound. You drive the Nail home behind it.
~ act3_choice = "renew"
~ offering = "lost"
-> ending

= give_corran
"Right," Corran says, when you nod.
He takes off his coat with the badges cut off it and folds it and puts it on the bottom stair. { fate_pip == "with": He gives Pip the boat hook to hold, and she holds it in both hands and does not say anything. }
He goes to the stone without hurrying, and stands in front of it a moment with his heels together. Then he goes in, and you drive the Nail home.
~ set_fate("corran", "bound")
~ act3_choice = "renew"
~ offering = "corran"
-> ending

= give_ilse
Ilse takes the slate from round her neck and puts it in your hands, string and chalk and all.
{ ilse_voice && ilse_trust >= 3:
    Then she clears her throat.
- else:
    { has_tag("ward_blind"):
        She does not make any sign. She goes to the stone.
    - else:
        The last thing on the slate is in her hand from a moment ago. GOOD.
    }
}
~ set_fate("ilse", "bound")
~ act3_choice = "renew"
~ offering = "ilse"
-> ending

// Offering Pip costs the adults who would have gone instead.
= pip_cost
{ fate_ilse == "with" && not objection:
    -> objection(-> pip_corran, -3)
}
{ fate_ilse == "with":
    ~ shift(ilse_trust, -3)
    Ilse turns her back.
}
-> pip_corran

= pip_corran
{ fate_corran == "with" && (Learned ? corran_escort):
    -> corran_between
}
-> give_pip

// Corran knows whose daughter she is. The Warden has to order him out of the way.
= corran_between
Corran puts himself between Pip and the stone. He does not raise the boat hook. He just stands there.
"No," he says. "I walked her mother down. I'm not doing this one."
* ["Stand aside, Sergeant."]
    It is an order, and you give it as one, out loud, in front of all of them.
    He stands aside. He goes and sits on the bottom stair with his face in his hands.
    ~ shift(corran_trust, -3)
- -> give_pip

= give_pip
{ descent.pips_offer:
    Pip gives you the shawl to keep{tunnel.pip_shawl:, the blue one}. "So you've got something," she says.
    She walks to the stone on her own, and she does not look back, because she is eleven and she has decided.
- else:
    Pip understands before you have moved. "Don't," she says. "I'm scared."
    You take her hand.
}
The Nail goes home.
~ set_fate("pip", "bound")
~ act3_choice = "renew"
~ offering = "pip"
-> ending

= give_self
{ fate_corran == "with" || fate_ilse == "with" || fate_pip == "with":
    You give the Nail to {fate_corran == "with":Corran|{fate_ilse == "with":Ilse|Pip}}, and show {fate_corran == "with":him|her} where it goes, and how hard.
- else:
    There is nobody to drive the Nail behind you. You set it in the crack at the height of your hand, where the stone will close on it.
}
{ remembers("self_bound"):
    You walk into the crack without stopping. You have done it before.
- else:
    { roll("nerve", 13):
        You walk into the crack without stopping.
    - else:
        At the crack your body stops without asking you. You stand there with the cold coming out of the stone onto your face, and it is a long time before you can make it go on. The stone feels the waiting. Something in the knot slips.
        ~ shift_ward(-2)
    }
}
~ learn_secret("self_bound")
~ act3_choice = "renew"
~ offering = "self"
-> ending

// ----------------------------------------------------------------------------

= pull
You take hold of the Nail with both hands, set your feet, and pull.
It does nothing for a long time, and then it comes out all at once. The crack opens behind it, top to bottom, with a sound you feel in your back teeth more than hear.
In the pool, the risen turn round.
~ act3_choice = "break"
-> ending

= rename
You leave the Nail where it is and put both hands flat on the stone.
{ has_tag("read_wards"): The ward is a net of knots, and every knot was tied round a life. You can see where to put a name instead. }
{ has_tag("hear_creatures"): The stone is made of their voices. You can hear where a name would fit. }
{ not has_tag("read_wards") && not has_tag("hear_creatures"): Ilse stands at your shoulder{has_tag("ward_blind"):, and when you falter she traces the first letter of the next name on the back of your hand, and that is enough| with her slate, and when you falter she writes the next name for you}. }
You open your mouth and begin.
~ act3_choice = "rename"
-> ending

= ring
You leave the Nail where it is. You go back up the stair, past the gallery and up through the keep, to the tower, where the great bell hangs above the small one that rings the hours. Nobody has pulled its rope since Aldous's funeral.
{ fate_corran == "with" || fate_ilse == "with" || fate_pip == "with": The others come after you without asking why. }
You take hold of the rope.
{ roll("luck", 13):
    It is dry, and sound all the way up. The first stroke goes out over the mere and comes back off the ridge, and before the second one, down at the foot of the causeway, a door opens. # luck:good
    ~ fortune += 1
    ~ shift_village(1)
- else:
    The rope has hung in the damp all year, and it has gone as stiff as a root. It fights you on every pull, and by the tenth it has taken the skin off both your palms. # luck:bad # portrait:player:wounded
}
~ act3_choice = "abandon"
-> ending

= wake
You look at the crack, and at the moths on the stair, and at your own hands on the Nail, and you remember.
~ act3_choice = "wake"
-> ending

// ----------------------------------------------------------------------------

// Facts Act 3 reads.

// Who rides in the tithe cart when the Reeve still rules: "tam" or "agathe".
=== function cart_pilgrim() ===
{ tam_fate() == "saved" || tam_fate() == "lost" || (dungeon == "tunnel" && tam_fate() == "missing"):
    ~ return "agathe"
}
~ return "tam"

=== function pilgrim_is_tam() ===
~ return not cart.agathe_kept && cart_pilgrim() == "tam"

// Corran was handed to the Reeve, and comes back driving the cart.
=== function corran_on_cart() ===
~ return gatehouse.turned_in && fate_reeve == "ruling"

// The Reeve turns Corran on the Warden. Not when he owes the Warden, or has told them about his son.
=== function betrayal_fires() ===
~ return fate_reeve == "ruling" && spoils == 0 && not reeve_cornered() && corran_trust <= -1 && (fate_corran == "with" || corran_on_cart())

// The Barrowkin hide or the Blade's training, whichever the Warden has.
=== function strong_tag() ===
{ has_tag("stoneskin"):
    ~ return "stoneskin"
}
~ return "force"

// Taking the pilgrim off the cart needs a fight, a voice, or someone to stand in front.
=== function can_free() ===
~ return not has_tag("no_combat") || can_persuade() || fate_corran == "with" || garrison_guards()

=== function pilgrim_at_stone() ===
~ return cart.let_through || cart.took_seat || cart.free_failed || cart.agathe_kept

=== function reeve_at_stone() ===
~ return cart.took_reeve || cart.brought_reeve

// Pip has been told, one way or another, that her mother went to the stone.
=== function pip_knows_now() ===
~ return pip_knows_nell() || descent.pips_truth.pip_told_now || descent.pips_truth.corran_tells_now

=== function tam_alive() ===
~ return tam_fate() != "lost" && not (dungeon == "tunnel" && tam_fate() == "missing")

=== function pip_lied_to() ===
~ return lied_to_pip() || descent.pips_truth.pip_lie_now

=== function corran_offers() ===
~ return fate_corran == "with" && (Learned ? corran_escort) && corran_trust >= corran_volunteer_trust()

// Speaking the names needs enough of them, and a way to hear where they go.
=== function rename_open() ===
~ temp needed = 3
{ has_tag("read_wards") && has_tag("hear_creatures"):
    ~ needed = 2
}
~ return names_known >= needed && (has_tag("read_wards") || has_tag("hear_creatures") || (fate_ilse == "with" && ilse_voice && ilse_trust >= 2))
