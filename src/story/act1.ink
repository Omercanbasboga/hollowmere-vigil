// Act 1: the bell, the keep and the village, up to nightfall and the three anchors.

=== act1 ===
~ kin = has_tag("creature_kin")
~ starting_trust()
-> opening

=== opening ===
Early in the afternoon the bell under the mere rings once. # bg:causeway # sfx:bell
{ race:
- "keepborn":
    Your grandmother told you the bell was a story for children who leaned too far over the wall. You are up on the wall walk with a pot of pitch when it rings, and you watch the pitch run black between the stones and think, stupidly, that she lied to you.
- "fenfolk":
    You are on the water stair rinsing Aldous's old cups when it rings. The sound comes up through your bare feet before it reaches your ears.
- "ashen":
    Wards have always felt to you like weather, and since noon a pressure has sat behind your eyes and would not lift. When the bell rings, the headache goes out like a pinched wick.
- "barrowkin":
    Your people talk to their dead on feast days, so a bell under a lake never struck you as strange. You stop in the courtyard with the firewood shifting in your arms. Somewhere under the water, something old has been asked a question.
- "hollowtouched":
    An hour before the bell you heard voices a long way down in the mere, all starting to talk at once. Then the bell rings, and they stop to listen. So do you.
}
{ echoes >= 1:
    You have heard this bell before. You are sure of it, and you could not say when. # dejavu
}
The sound does not come again. Down in the village a dog starts barking and keeps on.
{ race != "fenfolk": You go down to the water stair, because Aldous always went there first when the mere did anything strange. }
The water at the foot of the stair is flat and brown. Then it bulges, and something climbs out. # portrait:drowspawn:calm
It comes up the steps on its hands and then stands, the height of a woman, in a pilgrim's shawl of grey wool gone heavy with water. It is humming the eel song, the one every mother in Hollowmere sings over a cradle.
On the step where Aldous cut the ward-seal, it stops.
* [Stand your ground # check:nerve:13]
    You stay where you are. You can hear your own breathing over the humming.
    { roll("nerve", 13):
        It looks up at you for a long time. Then it turns and goes back down into the mere, and as it goes you see two letters worked into the corner of the shawl in red thread. H.C. # portrait:player:calm
        ~ truth = truth + 1
    - else:
        You take a step back without meaning to, and your heel goes on the weed. Its hand closes on your forearm as you fall. Then it lets go and slides back under. Where it held you there are four grey marks, and they stay cold. # portrait:player:wounded
        ~ opening_marked = true
    }
* [Strike at it # check:might:13]
    { roll_tag("might", 13, "fighter"):
        You hit it in the chest with all your weight and it goes off the step into the mere. The shawl stays in your fist. Somebody has darned one corner in small, careful stitches. Agathe taught that stitch to half the girls in the village. # portrait:player:calm
        ~ truth = truth + 1
    - else:
        It catches your wrist before the blow lands and holds on. The cold goes up your arm to the elbow. When it lets go and slips back under, the print of its fingers is still on your skin, grey, and it does not warm. # portrait:player:wounded
        ~ opening_marked = true
    }
* [Speak to it # check:presence:13]
    { roll("presence", 13):
        "Hush now, eel," you say. It is the first line of the song and the only thing you can think of.
        The humming stops. Then it answers you in a woman's voice, hoarse with water. "The boat's come in." It is the next line of the song. It goes back down the steps, and the mere closes over the grey shawl. # portrait:player:calm
        ~ truth = truth + 1
    - else:
        You say something. Afterwards you could not tell anyone what. Its humming goes high and thin, and it reaches up past the seal and lays a hand on your arm before it sinks. The skin there goes grey and stays cold. # portrait:player:wounded
        ~ opening_marked = true
    }
* [Read the seal on the step # check:wits:13]
    You crouch and look down at the seal. The lines are Aldous's, cut deep.
    { roll("wits", 13):
        Across them run scratches, five together, a hand's width. They start on the water side and run up the stone. Whoever made them was below the seal, trying to get out. When you look up again, it is already going back into the mere. # portrait:player:calm
        ~ truth = truth + 1
    - else:
        You look too long. When you raise your eyes it has bent down to you, and its fingers are on the back of your arm. Then it is gone into the water, and the place it touched stays grey and cold. # portrait:player:wounded
        ~ opening_marked = true
    }
- Warden Aldous died in the spring and left you the ledger, the iron Nail that pins the ward-stone, and a letter to open if the bell ever rang. You opened it in the summer, because the keep was very quiet.
It says: If it rings, it has started. Read the ledger. Do not trust anyone who is sure.
The last page of the ledger has been torn out. Along the stub there is a smear of red wax where a seal was pressed and pulled away.
-> gate_word

// The Reeve's word comes to the gate, so the player knows the rule and the hour before the hub.
=== gate_word ===
The Reeve's clerk is waiting at the keep gate, out of breath from the causeway, turning his hat in his hands. # bg:gate # portrait:none
"The Reeve's compliments, Warden. He's calling the village to the well at the next bell, to draw the lot." He looks at the hat. "Whoever it falls on goes down at first light as a pilgrim, to tend the wards. He wants you there. He was particular about that."
{ opening_marked: His eyes go to the grey marks on your arm. He does not ask about them. }
Behind him the causeway is full of people going back down to the village. For a moment a girl of about eleven, in a cap three sizes too big, stands still among them and looks up at you. Then the crowd closes over her.
"The next bell, Warden," the clerk says, and goes.
-> hub

=== hub ===
~ temp seen = spokes_seen()
{ seen == 1 && not well_meeting:
    -> well_meeting
}
{ seen >= 3:
    -> nightfall
}
{ seen:
- 0:
    The keep bell strikes the hour. Four more before dark. Aldous used to say that was time to do three things badly or one thing well, and then he would go and do three things. # bg:courtyard
    There is time for one thing before the well.
    If the lot has been drawn before, the names will be on the chapel wall. Mother Agathe is old enough to remember the last one. The girl in the big cap went down toward the market. Someone lit a fire in the old gatehouse this morning, and nobody has lived there for a year. Under your feet, the ward-stone will show you whether the wards need tending at all.
- 1:
    The meeting has cost you a bell. Two left before dark. # bg:courtyard
- else:
    The keep bell strikes again. One left before dark, and the light has gone the colour of weak tea. # bg:courtyard
}
+ {not chapel} [Go to the chapel of names]
    -> chapel
+ {not gatehouse} [Look in on the old gatehouse]
    -> gatehouse
+ {not market} [Walk down to the market]
    -> market
+ {not stone_room} [Go down to the ward-stone]
    -> stone_room
+ {not agathe} [Visit Mother Agathe]
    -> agathe
+ {not cellar && well_meeting && fate_reeve == "ruling" && has_tag("hidden_paths") && has_tag("keep_lore")} [Take the cellar passage to the Reeve's house]
    -> cellar

=== function spokes_seen() ===
~ temp n = 0
{ chapel:
    ~ n = n + 1
}
{ gatehouse:
    ~ n = n + 1
}
{ market:
    ~ n = n + 1
}
{ stone_room:
    ~ n = n + 1
}
{ agathe:
    ~ n = n + 1
}
{ cellar:
    ~ n = n + 1
}
~ return n

// Chapel moths and Agathe's story together are enough to see what the risen are.
=== function moths_and_story() ===
{ chapel && agathe:
    ~ learn(creatures_were_people)
}

=== function can_read_names() ===
~ return has_tag("read_wards") || has_tag("keep_lore") || has_tag("barrow_tongue") || (fate_ilse == "with" && ilse_trust >= 1)

// ----------------------------------------------------------------------------

=== chapel ===
The chapel is the oldest room in the keep and the coldest. # bg:chapel # portrait:grave-moth:calm
Every wall is cut with names, row on row, the oldest worn soft as soap. Grave moths sit on them with their wings folded, grey as wet ash. They do not stir when you come in. Aldous used to brush them off with his sleeve, and they always went back to the same names.
{ has_tag("keep_lore"):
    You know the bottom row by heart: the founders. Your family's name is there four times. As a child you were proud of that.{ has_tag("ancestral_guilt"): Tonight you would rather not look at it, and you could not say why.}
}
{ echoes >= 1:
    -> own_name ->
}
* {can_read_names()} [Read the names under the moths]
    {
    - has_tag("read_wards"):
        The letters are ward-marks as well as letters. Whoever cut them meant the stone to read them too.
    - has_tag("keep_lore"):
        You know which rows are whose, and where to start.
    - has_tag("barrow_tongue"):
        The oldest row is in barrow script, the square letters your people still use for grave-gifts, and you read it as easily as your own name.
    - else:
        { has_tag("ward_blind"):
            Ilse knows where every name is under the moths. She lifts the moths off one at a time with a fingertip and holds each one while you read what is underneath.
        - else:
            Ilse reads them for you. She chalks each name on her slate, wipes it off with her sleeve, and chalks the next.
        }
    }
    The biggest moth sits on a name near the floor: OSWY TARN, FISHER. HE WENT DOWN IN THE YEAR OF THE LONG ICE. Nobody went down anywhere in the year of the long ice. The mere froze to the bottom that winter. Aldous wrote about it.
    Higher up, the newest names have no years at all, only one word after each of them: PILGRIM. The cuts are still pale.
    ~ add_name(name_oswy)
* [Watch where the moths settle # check:wits:13]
    You stand by the door and count the moths instead of the names.
    { roll_tag("wits", 13, "read_wards"):
        It takes a while to see it. There are no moths on the founders' row, and none on the Wardens'. Every one of them sits on a pilgrim's name, one moth to a name, and none of those names has a year. The moth on the newest cut has drops of water on its wings. Nothing in this room is wet. It came up out of the mere tonight, the same as the thing on the stair.
        ~ learn(creatures_were_people)
    - else:
        You lose count twice, and the third time a moth lifts off and lands somewhere else and spoils it. In the end all you are sure of is that they keep off the Wardens' row.{ difficulty == "still": The one nearest the door has wet wings. You notice that, and then you think about something else.}
    }
* [Hold out your hand to the moths]
    Two of them walk onto your fingers. They weigh nothing and they are very cold. When you lower your hand they stay on it, and when you shake it they hold on.
* [Leave them in peace]
    You leave them where they are and read what you can of the walls from the door.
- When you go out, a few moths come with you. They settle on your collar and ride there like burrs.
{ agathe && not (Learned ? creatures_were_people):
    On the chapel step you think of Agathe's mother sitting up all night by the open door, and of the moths going back to the same names however often they are brushed off. Whatever comes up the causeway on bell nights knows where it used to live.
}
~ moths_and_story()
-> hub

= own_name
On the Wardens' row, under Aldous, there is a name cut so fresh that the stone dust is still in the letters. It is yours. # dejavu
Nobody has been in here with a chisel. You would have heard it from the tower. The moths come down off the wall one at a time and settle on the backs of your hands. # dejavu
~ learn(vigil_repeats)
->->

// ----------------------------------------------------------------------------

=== gatehouse ===
The gatehouse has stood empty since the garrison was pulled back to town last winter. Someone is using it now. # bg:gatehouse
There is a bedroll by the cold hearth, a pot of porridge gone hard, and a soldier's coat with the badges cut off. The man in the coat is sitting on the stair with a knife across his knees, peeling a turnip. He is big and grey at the temples, with the red eyes of a man who has not slept properly in a year. # portrait:corran:calm
"Warden." He does not get up. "Corran Vey. I'd say I was passing through, but you'd have seen me pass."
{ has_tag("distrusted"): He keeps half an eye on your hands. }
{ has_tag("feared"): He does not come any closer than the table, and he does not put the knife down. }
{ remembers("corran_betrayer"):
    He looks at you for a long moment, then away. "Have we..." He shakes his head. "No. Forget it." # dejavu
}
{ has_tag("force") && has_tag("keep_lore"):
    -> sigil
}
* {remembers("corran_betrayer")} ["I know what the Reeve will offer you."]
    -> confession(true) ->
    ~ set_fate("corran", "with")
    -> hub
* [Tell him he can stay]
    "Stay as long as you like," you say. "Nobody comes up here but me."
    He nods once and goes back to his turnip. When you are at the door he says, "If anything comes up that causeway tonight, I'll be at the gate." It is the nearest thing to thanks you are going to get.
    ~ shift(corran_trust, 1)
    ~ set_fate("corran", "with")
    -> hub
* (asked_why) [Ask him why he left the garrison]
    "Got tired of the food," he says, and smiles with half his mouth.
    { has_tag("sense_lie"): The food is the only true part of it. }
    He lets the silence go on until you have to fill it, and then he says he'll keep an eye on the gate tonight, if it's all the same to you.
    ~ set_fate("corran", "with")
    -> hub
* [Send for the Reeve's men]
    -> turned_in

= sigil
He sees the ring on your hand before he sees your face, and he is on his feet with his heels together before he knows he has done it. The knife clatters down the stair. "Sir." Your family's sigil still means something to the men who served under it.
* [Order him back to his post]
    "Then stand your post, Sergeant."
    He goes to the gate arch and stands there with his back to you, and he will do whatever you tell him now.
    ~ shift(corran_trust, -1)
* [Give him your family's oath-ring]
    You work the ring off and hold it out. He does not take it at first.
    "I'm not owed that."
    "Keep it anyway."
    It only fits his little finger. He keeps turning it with his thumb and does not say anything else.
    ~ shift(corran_trust, 2)
* {remembers("corran_betrayer")} ["I know what the Reeve will offer you."]
    -> confession(true) ->
- ~ set_fate("corran", "with")
-> hub

= turned_in
You send the stable boy running down the causeway. Corran watches him go and does not move.
The Reeve's men come within the hour, two of them, with a rope they do not need. Corran holds out his wrists. At the door he looks back at you and says, "Fair enough."
The older of the two men stays behind and counts five silver onto the table. The bounty on a deserter.
~ corran_trust = -3
~ set_fate("corran", "left")
* [Take the silver]
    You sweep it into your purse. Five silver for a sergeant. You had thought it would feel like more.
    ~ spoils = spoils + 1
* [Leave it on the table]
    The man shrugs and puts it back in his own purse.
- -> hub

// The early confession, for a Warden who has seen how Corran's story can end.
= confession(at_gatehouse)
"I know what the Reeve will offer you," you say. # dejavu
{ at_gatehouse:
    He puts the turnip down and looks at it for a while. # dejavu
- else:
    He comes in and sits on the end of Aldous's bed and looks at his hands for a while. # dejavu
}
"A pardon," he says. "He offered me one last winter as well, if I'd walk the pilgrim down. A fen woman. All the way down she kept asking if her girl would be fed. I said yes, I'd see to it. I walked her to the stone and I came back up on my own, and the next morning I walked out of the gate and kept walking." He rubs his face with both hands. "I haven't seen to anything." # dejavu
~ learn(corran_escort)
~ learn_secret("corran_confessed")
~ shift(corran_trust, 1)
->->

// ----------------------------------------------------------------------------

=== market ===
The market at the foot of the causeway is packing up early. Nobody says it is because of the bell. # bg:village
{ has_tag("villagers_trust"): The fishwife at the eel stall calls you by your family name and pushes a smoked eel into your hand without asking for the coin. }
{ has_tag("outcast"): The chandler sees you coming and pulls his shutter down. You hear the bolt go across inside. }
{ has_tag("feared"): A woman at the bread stall takes her small boy by the wrist and keeps him behind her skirts until you have gone by. }
{ remembers("pip_bound"):
    -> wary_pip
}
Somewhere between the eel stall and the well, your purse goes. You feel the cord give and turn in time to see a girl of about eleven, in a cap three sizes too big, walking away from you. She is not hurrying. The good ones never do.
* {has_tag("steal")} [Lift it back off her]
    You fall in beside her and take your purse back out of her coat, and a bit of her own string with it, for manners. She feels the second one go. She stops dead and looks up at you with open admiration.
    "Give us the string back," she says. "That's mine."
    ~ shift(pip_trust, 1)
    -> meet
* [Go after her]
    { has_tag("cannot_hide"): She hears you coming from the far end of the market. Everyone does. "You sound like a cart going downstairs!" she shouts over her shoulder, and runs. }
    { roll("nerve", 13):
        You corner her between the net sheds, both of you out of breath. She holds the purse out at arm's length and will not look at it.
        -> meet
    - else:
        She is gone between the net sheds before you have gone ten steps. Later you find your purse on the well-curb, empty except for one coin.
        -> hub
    }
* [Let her go]
    You let her go. Halfway to the well she stops, looks back, and walks back to you with the purse held out.
    "You didn't shout," she says. She sounds suspicious about it. "Why didn't you shout?"
    ~ shift(pip_trust, 1)
    -> meet

= wary_pip
A girl of about eleven, in a cap three sizes too big, is watching you from behind the eel stall. When you look at her she steps back. # dejavu
"You've got a face like someone who gave me away," she says, and she does not seem to know what she means by it either. # dejavu
~ shift(pip_trust, -1)
* (not_this_time) ["I won't. Not this time."]
    "I won't," you say. "Not this time." # dejavu
    { has_tag("oathbound"): A Speaker's promise binds. Break this one and you will not talk anyone round again. # dejavu }
    She thinks about it for a long time, for her, and comes out from behind the stall. # dejavu
    -> meet
* [Leave her be]
    -> hub

= meet
"Pip," she says, when you ask. "Just Pip." # portrait:pip:calm
She has a fen accent under the village one, and she is thinner than anyone should be at the start of winter. Her mum went on pilgrimage at midwinter, she tells you, to tend the wards. "They take ages, pilgrimages. She'll be back when they're done."
{ pip_trust >= 1:
    -> page
}
Twice while she talks her hand goes down to her left boot and pats it, checking.
* [Ask what she keeps in her boot # check:presence:13]
    "What's in the boot, Pip?"
    { roll_tag("presence", 13, "persuade"):
        She narrows her eyes at you. "You won't tell the Reeve?" You say you won't. She believes you, mostly.
        ~ shift(pip_trust, 1)
        -> page
    - else:
        "Feet," she says, and steps back out of reach. After that she keeps the boot turned away from you.
        ~ shift(pip_trust, -1)
    }
* [Don't ask]
- -> ask_to_come

= page
She decides something about you. Out of her boot comes a folded sheet of heavy paper with half a red wax seal still stuck to one corner.
"Found it at the Reeve's," she says, which means she stole it. "It's got a seal, so it's worth something. You can read, can't you? What's it say?"
The torn edge matches the stub in Aldous's ledger. You would know it anywhere.
* (read_page) [Read it]
    At the top, in Aldous's small square hand: Renewed this night. Marit of the Choir, in her sister's place, by her own consent. God forgive me. A.
    Below that the hand changes to the Reeve's clerk's, and it is only a list. A name for most winters since, and after every name the same word: pilgrim. Seven lines from the bottom, Edric Harl. The last two lines are the two winters just gone. Coll Marrow. Nell, fen-born.
    ~ learn(tithe_ledger)
    ~ learn(last_renewal)
    ~ add_name(name_coll)
    ~ add_name(name_nell)
    Pip is watching your face. "Well?"
    ** ["It's a list of names. Keep it safe."]
        "Names," you say. "Keep it safe. Don't sell it, and don't let the Reeve see it."
        She folds it back into her boot with great care.
        ~ shift(pip_trust, 1)
    ** (took_page) ["It's worth more to me than to you. Hand it over."]
        You hold out your hand. She looks at it, and then at you, and gives you the page because you are bigger than she is. She walks off without another word.
        ~ shift(pip_trust, -3)
        -> hub
* [Tell her to keep it hidden]
    "Put it back in your boot," you say, "and don't show anyone else."
    She does, quickly, pleased to have been right about it.
    ~ shift(pip_trust, 1)
- -> ask_to_come

= ask_to_come
"Can I come up the keep?" she asks. "I can carry things. I'm good at carrying."
* [Let her come]
    She is halfway up the causeway before you have finished saying yes.
    ~ shift(pip_trust, 1)
    ~ set_fate("pip", "with")
* (promised) ["Come on, then. And I'll find out where your mum went."]
    She stops being eleven for a second and looks at you like someone much older, deciding whether you are the lying kind. Then she nods and takes your bag off you without asking.
    { has_tag("oathbound"): It is a Speaker's promise now, and it will hold you. }
    ~ shift(pip_trust, 2)
    ~ set_fate("pip", "with")
* [Send her home]
    "Go home, Pip."
    She goes, kicking a stone ahead of her the whole way so you will be sure to notice.
    ~ shift(pip_trust, -1)
    ~ set_fate("pip", "village")
- -> hub

// ----------------------------------------------------------------------------

=== stone_room ===
Under the keep a stair goes down into the rock, and at the bottom of it is the ward-stone. # bg:wardstone
It is one black stone the height of a man, wet with the mere's breath, and Aldous's Nail is driven through the middle of it to the head. Tonight a crack runs from the Nail to the floor, thin as a hair.
{ has_tag("ward_blind"): Aldous always had to show you where the ward was. You can see a crack in a stone, and that is all you can see. }
{ fate_pip == "with": Pip stays on the bottom step. "Smells like the mere," she says, "only older." }
* {has_tag("mend_wards")} [Mend the crack]
    It takes most of an hour, with a thread of your own breath and Aldous's old words under it. By the end your hands are shaking{ has_tag("frail"): and you have to sit on the stair until the room stops tipping}. The crack is still there. It is narrower.
    ~ shift_ward(1)
* {has_tag("read_wards")} [Read the ward]
    A ward is a net of knots, and you read it the way a fisher reads a net, knot by knot, looking for new ones. Aldous tied the last knot thirty years ago, but there are newer ones. The newest is about a winter old, and it was not tied with thread.
* {has_tag("sense_wards")} [Lay your hand on it]
    The stone pulls at your palm the way a dog pulls at a lead. Hungry is the only word you have for it, and you do not like having it.
* {has_tag("hear_creatures")} [Listen to it]
    You put your ear to the wet stone. The voices you heard before the bell are inside it, far down, a great many of them, all talking at once, and none of them talking to you.
* [Look the crack up in Aldous's ledger # check:wits:13]
    You read by the stair lamp. Aldous wrote more about this stone than about anything else.
    { roll_tag("wits", 13, "read_wards"):
        The crack has been here before. Every winter he measured it with a knotted string and wrote the measure down: one knot, two knots, three. Thirty years ago it reached four knots in a single winter, and the line after that says only: Renewed. M. The next winter it is back to one knot, and it starts to grow again.
        ~ learn(last_renewal)
    - else:
        His hand is small and cramped, and the lamp keeps guttering. You find winters, weather, the price of pitch and a great many knots that mean nothing to you, and you go back up no wiser.
    }
* (touched_nail) [Put your hand on the Nail]
    The Nail is cold, and it is only iron. Whatever Aldous could do with it, he did not leave you the knack of. You stand there with your hand on it until the cold goes up to your elbow.
    { roll("luck", 13):
        When you take your hand away you see a tin box wedged in a niche above the Nail, black with damp. Inside is a lump of Aldous's ward-wax and a twist of thread. You press the wax into the crack with your thumb, as far down as it will go. The crack is still there. It looks less new. # luck:good
        ~ shift_ward(1)
        ~ fortune += 1
    - else:
        You lean on it without thinking. Something in the stone ticks, a small dry sound, and the crack runs on another finger's width toward the floor. You take your hand off the Nail very slowly. # luck:bad
        ~ shift_ward(-1)
    }
    Then you go back up.
- -> hub

// ----------------------------------------------------------------------------

=== agathe ===
Mother Agathe lives in the last hut before the reeds, and her door is open, as it always is. # bg:hut # portrait:agathe:calm
She is the oldest woman in Hollowmere and has buried a good part of it. She is mending a net by the fire with her feet on a hot brick.
{ has_tag("fire_weak"): The hearth is banked high. You take the stool furthest from it and still feel it on the side of your face like a hand. }
{ has_tag("heal") && has_tag("villagers_trust"): She is your grandmother's sister, though she has never let that get you out of carrying her peat. }
{ remembers("tam_saved"):
    Her grandson Tam is sitting just inside the door with his boots off, which is not like him. "Had a dream I drowned," he says, and he doesn't laugh about it. # dejavu
- else:
    Her grandson Tam is in the doorway, fifteen and all elbows, lacing his boots with the kind of care that means he is going somewhere he has been told not to.
}
"You heard it, then, {name}," Agathe says. She does not look up from the net.
{ opening_marked: Then she does look up, at your arm. She takes your wrist without asking, rubs goose fat into the grey marks and binds them with a strip of old sailcloth, and goes back to her net. }
"My brother Jory went on pilgrimage when I was nine. To tend the wards. That's what they called it then, too." She pulls a knot tight with her teeth. "The first winter after, there was a night the bell rang, and my mother left the door open. Something came up the causeway humming the song she used to sing him to sleep. She sat up with it till morning, and I never asked her what it was."
~ add_name(name_jory)
{ remembers("ending_07"):
    She looks at you sideways. "I dreamed he came home, Jory, with the Crane girl that went down the year after him. Hesta. They sat on our step together." She frowns. "He said a Warden walked them up the causeway. Was that you?" # dejavu
    ~ add_name(name_hesta)
}
{ has_tag("heal") && has_tag("villagers_trust"):
    -> hymnbook ->
- else:
    -> choir_book ->
}
{ remembers("tam_saved"):
    -> done
}
* (warned) [Tell Tam to stay home tonight]
    "Boots off, Tam. You're not going anywhere tonight."
    He looks at his grandmother. His grandmother looks at the fire. After a while he sits down and starts unlacing.
* [Leave the boy be]
    You say nothing to him. When you leave, he is already gone up the lane toward the water stair, where the pilgrims go down.
- (done)
{ chapel && not (Learned ? creatures_were_people):
    On the walk back you think of the moths on the chapel wall, going back to the same names however often Aldous brushed them off. Whatever came up the causeway to Agathe's mother knew its way home.
}
~ moths_and_story()
-> hub

= hymnbook
{ has_tag("heal") && has_tag("villagers_trust"):
    When you get up to go she reaches behind the salt box and puts a book in your hands: small, black, the spine mended with fishing line. The founders' hymnbook. "Your grandmother's, and her mother's. It wants to go back up the keep."
- else:
    She reaches behind the salt box and puts a book in your hands: small, black, the spine mended with fishing line. "It's been in this house longer than I have. My mother said it came down from the choir, and that it ought to go back up the keep one day."
}
On the flyleaf, in faded brown ink: Sabine Ure, choirmistress, her book.
~ add_name(name_sabine)
->->

= choir_book
* [Ask if the choir left anything in the village # check:presence:9]
    "When the choir went," you say, "did any of their things stay down here?"
    { roll_tag("presence", 9, "villagers_trust"):
        She looks at you over the net for a while. Then she puts it down.
        -> hymnbook ->
    - else:
        "Things stay where they're put," she says, and pulls the next knot tight, and that is the end of it.
        { difficulty == "black":
            Before you are out of the lane the woman next door has heard that the Warden came asking after the choir's things. By supper the whole lane will have heard it.
            ~ shift_village(-1)
        }
    }
* [Let her get on with the net]
    You sit with her a while and let her work.
- ->->

// ----------------------------------------------------------------------------

// Keepborn Shadows know the way under the causeway. Only open after the meeting.
=== cellar ===
Behind the kitchen hearth, under a flagstone your grandfather once showed you and told you to forget, a passage runs under the causeway to the Reeve's cellar. # bg:cellar
It is low and smells of eels, and it comes up behind his wine racks. Upstairs the Reeve is alone in his study, writing by one candle. On the desk beside him is a ledger bound in the same leather as Aldous's.
* [Read the ledger on his desk]
    You wait until he goes to see to the fire, and you read it over his chair. It is a fair copy of the page that is missing from Aldous's book. Marit of the Choir at the top. A name for most winters after. His son near the bottom. Coll Marrow, and a fen woman called Nell.
    ~ learn(tithe_ledger)
    ~ learn(last_renewal)
    ~ add_name(name_coll)
    ~ add_name(name_nell)
    ** [Take the page and pin it to the well-post]
        You cut it out with your knife and leave it on the nail at the well, where the whole village will see it at first light. Before you are back at the keep the shouting has started.
        ~ set_fate("reeve", "exposed")
        ~ shift_village(-1)
    ** [Leave it where it is]
        You leave it on the desk. If the page went missing he would know someone had been in the house.
* [Take him quietly]
    You come up behind him with the candle between you. He sees you in the window glass and puts his pen down.
    He does not call out. He walks down the cellar stair ahead of you with his hands where you can see them, and halfway along the passage he says, "I sent my own boy, you know." You lock him in the keep's old cold store. No one saw you take him.
    ~ set_fate("reeve", "seized")
* [Go back the way you came]
    You leave him to his candle.
- -> hub

// ----------------------------------------------------------------------------

=== well_meeting ===
The bell has brought the whole village to the well. # bg:well # portrait:reeve:calm
{ has_tag("outcast"):
    -> barred ->
}
{ has_tag("villagers_trust"): "Warden," somebody says, using your family name, and they make room for you at the front. }
{ has_tag("feared"): People leave a space around you without seeming to. A woman picks up her little girl and carries her indoors, though the girl was not cold. }
{ opening_marked:
    A man near the front sees the grey marks on your arm and nudges his wife. The whisper goes back through the crowd, and people shift a little further from you.
    ~ shift_village(-1)
}
Reeve Odo Harl stands on the well-curb with a lantern. He is a neat, tired man in a good coat. He has said all this before, and been believed.
{ remembers("reeve_tithed"):
    When he sees you his face goes grey. "I dreamed of its mouth," he says, to nobody, and then he collects himself and starts again. # dejavu
}
"Three of them were seen on the causeway last night. You know what that means. The wards want tending. At dawn one of us goes down, by lot, as before."
People nod. Nobody argues. A woman near the front is holding her son against her so hard that he complains.
Mother Agathe is there, leaning on the trough. The Reeve's clerk stands beside the curb holding the lot-crock against his chest, a clay pot of mussel shells with a name scratched inside each one.
At the edge of the crowd stands a grey woman in a choir-sister's coat, with a slate on a string round her neck. Sister Ilse. She has not spoken a word in thirty years, and she is looking at you.
{ remembers("ilse_bound"):
    -> ilse_dream ->
}
* (backed) [Back him]
    "The Reeve's right," you say. "Do as he says."
    The relief goes through the crowd like a draught. At the edge, Ilse lowers her slate.
    { has_tag("oathbound"): You have given the village your word now, in front of all of them, and a Speaker's word does not come back. }
    ~ shift_village(1)
    ~ shift(ilse_trust, -1)
* (priced) [Back him, and let him see it has a price]
    "The Reeve's right," you say, and you hold his eye while you say it so that he knows what it costs.
    He understands. After the crowd thins out he finds you by the trough and presses a purse into your hand. "For the keep's upkeep." Ilse is near enough to see it change hands.
    { has_tag("oathbound"): You have given the village your word, and taken his silver on top of it. }
    ~ shift_village(1)
    ~ shift(ilse_trust, -2)
    ~ spoils = spoils + 1
* (exposed) {reeve_proof()} [Tell them what the pilgrimage is]
    -> expose
* (voted) {has_tag("villagers_trust") && can_persuade()} [Put it to the village]
    "Then let the village decide," you say. "Not the Reeve, and not me. Hands up for the lot."
    For a while nobody moves. Then the hands go up, slowly, nearly all of them. They are frightened, and the lot is the thing they know. The Reeve looks at you with something like gratitude, which is not what you wanted.
    You told them you would abide by it.
    { has_tag("oathbound"): A Speaker's word, given in front of the whole village. It will hold you whether you like it or not. }
    ~ shift_village(2)
* (sold) {market.page.took_page && fate_reeve == "ruling"} [Show the Reeve the page, privately, and name a price]
    You catch him by the trough after and let him see the corner of the page with the wax on it. He goes still, then reaches for his purse without a word. He burns the page at the trough with his own lantern while you watch.
    ~ spoils = spoils + 1
* [Ask who saw the three on the causeway # check:presence:13]
    "Who saw them?" you say, loud enough for the back. "The three on the causeway. Who was out there?"
    { roll_tag("presence", 13, "villagers_trust"):
        Heads turn. People look at their neighbours, and their neighbours look at someone else. In the end it comes out that nobody saw anything. The clerk told the smith, and the smith told everyone. The Reeve says the clerk is a careful man, and for once nobody nods.
        At the edge of the crowd Ilse writes something on her slate, reads it over, and leaves it there.
        ~ shift_village(1)
        ~ shift(ilse_trust, 1)
    - else:
        It comes out sharper than you meant. "The Warden was up at the keep with the gate shut," the Reeve says, kindly. "We were down here." A few people laugh. Nobody answers your question.
        ~ shift_village(-1)
    }
    He steps down. The lot will be drawn at first light.
* (went_alone) [Find the Reeve afterwards, alone]
    -> cornered
* [Say nothing]
    You say nothing. The Reeve steps down. The lot will be drawn at first light, and you will be up at the keep when it is.
- -> ilse_joins

= barred
The Reeve's man at the end of the lane steps across to stop you. "Fen folk can hear the news from the reeds," he says.
{ has_tag("sneak"):
    So you do. You go round by the water and come up through the reeds behind the Reeve's house, where the kitchen window is open. The Reeve's clerk is reading names off a list, and the Reeve is saying, "Not her, she's got the twins. Not him, he's my wife's cousin."
    The lot is being chosen in that kitchen, name by name.
    By the time you come round to the well from the back, he is already up on the curb.
- else:
    You stand at the end of the lane and listen over the man's shoulder.
}
->->

= ilse_dream
She writes something on the slate and holds it up so that only you can see. # dejavu
{ has_tag("ward_blind"):
    You cannot read the choir's hand. But she is smiling at you, which is the last thing you expected, and she touches her throat. # dejavu
- else:
    I DREAMED I SANG INSIDE THE STONE. IT WAS NOT SO BAD. # dejavu
}
~ shift(ilse_trust, 1)
->->

= expose
{
- remembers("reeve_tithed"):
    "Ask him what the stone's mouth looks like," you say. "He's seen it. He sends them there." # dejavu
    The Reeve opens his mouth and nothing comes out, and that is all the proof anybody needs. # dejavu
- market.page.read_page:
    "There's no pilgrimage," you say. "There's a list. Aldous kept it and the Reeve's clerk finished it. One of you a winter, sent down to the ward-stone and not brought back. His own boy is on it."
- well_meeting.barred && has_tag("sneak"):
    "There's no lot," you say. "I heard him choosing at his kitchen window not an hour ago. Not her, she's got the twins. Not him, he's my wife's cousin."
- has_tag("sense_lie"):
    "He's lying," you say. "Not about the wards wanting tending. About the rest. Ask him where the pilgrims go."
    He tells them. He tells them badly, and the lie shows through every word of it, and they can all hear it now that you have shown them where to listen.
- else:
    "The keep's charter says nothing about pilgrims," you say. "I've read it. My family wrote it. Nobody was ever sent down to tend anything. Ask him where they go."
}
{ village_trust <= -1:
    For a moment the square is still. Then they pull him off the curb. You lose sight of him among the coats, and when the crowd opens again he is lying by the trough, and people are walking away from him without looking at each other.
    Nobody draws a lot tonight.
    ~ set_fate("reeve", "dead")
- else:
    They pull him off the curb. Someone hits him, and then someone else, and it is the smith who finally drags them off him. The Reeve sits in the mud by the trough with his lantern broken beside him and does not try to get up.
    There will be no lot tonight. People go home angry and frightened, and some of the anger is for you.
    ~ set_fate("reeve", "exposed")
}
~ shift_village(-1)
-> ilse_joins

= cornered
When the crowd has gone you find him alone at the trough, washing the lantern soot off his hands.
"You think I don't know what it costs," he says before you have said anything. "Nine years ago the lot was mine to draw and I drew my own boy's name. Edric. I could have put it back. Nobody would have known." He dries his hands on his good coat. "I didn't put it back. So don't you tell me about cost, Warden."
{ has_tag("sense_lie"): Every word of it is true, and he has told it often enough to know how it lands. }
* [Ask him who keeps the list # check:presence:17]
    "Somebody wrote his name down before you drew it," you say. "Who keeps the list, Odo?"
    { roll_tag("presence", 17, "sense_lie"):
        He is quiet for so long that you think he will just walk off. "The clerk," he says. "In a book bound like Aldous's. Aldous kept it before him, and his Warden before that. Edric's on it, if you want to look. Seven from the bottom."
        ~ learn(tithe_ledger)
        ~ add_name(name_edric)
    - else:
        "There's no list," he says. "There's a lot, and a village that would like to see the spring." He says it loudly, for the people still in their doorways. By morning half of Hollowmere will know the Warden went after the Reeve at the trough.
        ~ shift_village(-1)
    }
* [Let him go]
- He goes home. The lot will be drawn at dawn.
-> ilse_joins

// ----------------------------------------------------------------------------

=== ilse_joins ===
On the way back up the causeway Sister Ilse falls in beside you. # bg:causeway # portrait:ilse:calm
{ has_tag("ward_blind"):
    -> signs
}
She writes on her slate as she walks, holds it up, rubs half of it out with her sleeve and writes it again. YOU WILL NEED SOMEONE WHO KNOWS THE OLD HYMNS. I KNOW THEM.
-> choose

= signs
She writes something and holds it up. You shake your head; the choir's hand is half ward-marks, and you have never been able to see those. She looks at you for a while. Then she puts the slate away.
She holds up her right hand, flat, and presses it down twice: wait. A closed fist, turned sharply: no. Then all five fingers spread and pointed down at the black water: them.
She makes you do each one back to her until you get it right. It takes four goes for them. She does not seem to mind.
-> choose

= choose
* [Wait until she has finished]
    { has_tag("ward_blind"):
        You stop on the causeway and wait. It takes her a while to work out how to say it without the slate. In the end she taps your chest, makes the sign for wait, and bows her head to you. You get the feeling not many people wait for her.
    - else:
        You stop on the causeway and wait. She writes for a long time, and then rubs it all out, and writes only: THANK YOU FOR WAITING. MOST PEOPLE DON'T.
    }
    ~ shift(ilse_trust, 1)
    ~ set_fate("ilse", "with")
* {agathe.hymnbook} [Show her Agathe's hymnbook]
    You hand her the little black book. She opens it at the flyleaf and stands there in the wind reading Sabine Ure's name, and then she hands it back to you very carefully.
    ~ shift(ilse_trust, 1)
    ~ set_fate("ilse", "with")
* [Tell her she's welcome, and keep walking]
    "Come if you like," you say, and walk on. After a moment you hear her steps behind you.
    ~ set_fate("ilse", "with")
* [Tell her to go home]
    "Go home, Sister. This isn't choir work."
    She stands still on the causeway while you walk on. When you look back she is going down toward the village, slowly, with her slate held against her chest.
    ~ set_fate("ilse", "left")
- -> hub

// ----------------------------------------------------------------------------

=== nightfall ===
The last bell before dark. The sun goes down behind the far reeds, and the mere turns from grey to black all at once. # bg:courtyard # sfx:bell
You eat what there is in the kitchen, standing up.
{ fate_pip == "unmet":
    { market.meet:
        Something in the woodstack sneezes. It is Pip, with straw in her hair and her cap over one eye. She followed you up the causeway and has been in the woodstack for an hour. "I'm not going home," she says, before you can say it. "It's worse at home."
    - else:
        Something in the woodstack sneezes. {market: It is the girl from the market, with straw in her hair and her cap over one eye.|It is a girl of about eleven, with straw in her hair and a cap three sizes too big over one eye.} She followed you up the causeway and has been in the woodstack for an hour. "Pip," she says, when you ask. "I'm not going home. It's worse at home."
    }
    { market.page.took_page: She will not look at you, and she keeps one hand on her boot where the page used to be. }
    ~ set_fate("pip", "with")
}
{
- fate_corran == "with" && fate_pip == "with":
    Corran cuts Pip the heel of the loaf without being asked. She takes it without thanking him, and he does not seem to expect her to. He watches her eat it the way you might watch a fire you had been told to keep in.
- fate_corran == "with":
    Corran has carried a boat hook up from the gatehouse and is working the rust off its point on the step.
- fate_pip == "with":
    Pip has found the bread and eats it with both hands, watching the gate between bites.
}
{ fate_ilse == "with":
    Ilse goes round the courtyard lighting the lamps. She does it in a particular order, left side first, then the well, then the right.{ not has_tag("ward_blind"): When you ask, she writes: THE CHOIR'S ORDER. HABIT.}
}
{ fate_corran != "with" && fate_pip != "with" && fate_ilse != "with":
    Nobody eats with you. Aldous ate like this in his last winter, standing at the kitchen table, and you understand him a little better than you would like.
}
{ fate_pip == "with" && remembers("pip_mere"):
    Pip will not go near the water stair. When you ask, she says, "I dreamed I was cold for ages," and laughs. # dejavu
}
{ fate_pip == "with" && remembers("pip_dead"):
    { fate_corran == "with":
        Corran gets up from the step and goes to stand between Pip and the gate. Nothing has happened yet. He looks surprised to find himself there. # dejavu
    - else:
        You find you have got up and gone to stand between Pip and the gate. Nothing has happened yet. You could not say why you did it. # dejavu
    }
}
Then, from the gate, the humming starts.
- (choices)
* {fate_pip == "with" && remembers("pip_mere")} ["Stay out of the mere tonight, whatever you hear."]
    "Pip. Stay out of the mere tonight, whatever you hear. Whoever you hear." # dejavu
    { pip_trust >= 1:
        -> mere_promise ->
    - else:
        She shrugs. # dejavu
    }
    -> choices
* (pip_inside) {fate_pip == "with" && remembers("pip_dead")} ["Pip. Inside. Now."]
    "Pip. Inside. Now." # dejavu
    It comes out harder than you meant. She goes without arguing, which frightens you a little, and you hear the tower door bang behind her. # dejavu
    -> choices
+ [Go down to the gate]
    -> door

= mere_promise
She looks at the water. "All right," she says. "Whoever." # dejavu
->->

// ----------------------------------------------------------------------------

=== door ===
Something is standing outside the keep gate, humming. # bg:gate # portrait:drowspawn:calm
{
- fate_corran == "unmet":
    Corran is already there, between it and the gate, with a boat hook. He has a cut over one eye. "It won't go," he says, without looking round. "I've hit it twice. It won't go." You never asked him to come. He came anyway.
    ~ set_fate("corran", "with")
- fate_corran == "with":
    Corran is at your shoulder with the boat hook held low.
}
It is the size of a person. It stands a little bent, with its weight on one leg. Water runs off it and does not stop running. The tune is slow and goes up at the end of every line, the kind you sing to get a child to sleep.
Further down the causeway there are others, standing in the shallows like mooring posts. They are silent, listening to this one.
{ fate_pip == "with" && not nightfall.pip_inside: Pip goes very still beside you. }
{ has_tag("serpent_kin"): You know the tune. Every fen child knows it. Your mother sang it to you over the cradle. }
{ has_tag("hear_creatures"): You can hear the words under the hum. Hush now, eel. The reed's your roof, the mud's your bed. Hush now, I'm coming. }
* {remembers("nell_named")} ["Nell."]
    -> named
* {has_tag("heal") && has_tag("creature_kin")} [Lay your hands on it]
    -> laid_hands
* {has_tag("creature_kin") && has_tag("sneak")} [Walk out among them]
    -> walked_out
* {has_tag("speak_creatures")} [Speak to it]
    -> spoke
* {not has_tag("no_combat")} [Kill it]
    -> kill
* {has_tag("no_combat") && fate_corran == "with"} [Tell Corran to finish it]
    -> corran_kills
* [Drive it off with fire]
    -> drive_off
* (listened) [Listen]
    -> listen

= named
"Nell," you say. You do not know where the name comes from. It is just there in your mouth. # dejavu
The humming stops in the middle of a line. It stays where it is, the water running off it, and then it turns and goes back down the water stair without a sound. # dejavu
{ fate_pip == "with" && not nightfall.pip_inside:
    "That's my mum's name," Pip says. Her voice has gone small. "How do you know my mum's name?" # dejavu
}
~ learn(creatures_were_people)
~ learn(nell_named)
~ add_name(name_nell)
-> after

= laid_hands
You open the gate and put your hands on it. It is cold through, colder than the mere.
For one breath the weed and the water fall away, and there is a woman's face. Thin and fen-dark, looking past you for someone. Her name comes to you from somewhere inside your own head. "Nell," you say, before you can stop yourself.
Then it is water again, and it goes back down the stair.
{ fate_pip == "with" && not nightfall.pip_inside: "It had a face," Pip says. She is holding your sleeve. You don't think she knows she is. }
~ learn(creatures_were_people)
~ learn(nell_named)
~ add_name(name_nell)
-> after

= walked_out
You open the gate and walk out. It does not look at you. None of them do. You go down the causeway between them like one more post in the water, and nobody behind you breathes.
At the bottom of the causeway one of them turns and goes along the foot of the wall, and you follow it to where the old pilgrim steps go under. Somebody has tied rags to the iron rail there. A lot of rags, one above the other, the oldest gone white. The newest is a fen shawl, still blue.
It goes down the steps into the water and does not come up. You count the rags on the way back. You stop at thirty.
~ learn(last_renewal)
-> after

= spoke
You talk to it low and even, saying nothing in particular. It stops humming and turns its head toward you, slowly.
"Cold," it says. The voice is like a wet rope pulled through a ring.
Then it goes back down the water stair. The others go with it, one by one, until the shallows are empty.
~ learn(creatures_were_people)
-> after

= kill
{ roll_tag("might", 13, "fighter"):
    -> killed
- else:
    It catches your wrist as you come in, not hard, the way you would stop a child reaching for a pot.
    { has_tag("stoneskin"):
        Its grip slides off your skin like water off slate. It lets go, and steps back, and goes down into the mere.
    - else:
        It is stronger than it looks. Something gives in your wrist, and you are on your knees on the wet stones while it goes back down into the mere. # portrait:player:wounded
    }
    -> after
}

= killed
It does not fight back. It goes down onto the causeway stones and comes apart into water and weed, and the humming stops in the middle of a line. Down in the shallows the others turn, all together, and go under.
~ creatures_slain = creatures_slain + 1
~ shift_ward(-1)
{ cls == "mender":
    ~ blood_spilled = true
}
{ has_tag("bloodoath"): You feel it go out of your hands, the thing that let you mend. The old Menders' rule was plain: take a life and you lose the knack of giving one back. You will not be bringing anyone back now. }
{ fate_corran == "with":
    Corran lets out his breath. "Good," he says. "Good."
    ~ shift(corran_trust, 1)
}
{ fate_pip == "with" && not nightfall.pip_inside: Pip watches the place where it went into the stones. }
-> after

= corran_kills
"Corran," you say. You cannot do it, and he knows you cannot.
He does it with the boat hook, fast. It comes apart into water and weed on the stones, and the humming stops in the middle of a line. He stands over it for a while afterwards, breathing hard.
~ creatures_slain = creatures_slain + 1
~ shift_ward(-1)
~ shift(corran_trust, 1)
-> after

= drive_off
You take the torch out of the gate bracket.
{ has_tag("fire_weak"): The heat of it so close makes your eyes stream, and the pitch drips onto the back of your hand and stays there. You keep hold of it. # portrait:player:wounded }
{ has_tag("read_wards") || has_tag("mend_wards"): You draw Aldous's mark in the air with the burning end, and for a moment the old ward shows over the gate, pale as frost on a window. }
It backs away from the flame one step at a time, still humming, and goes down the water stair into the mere. For a while you can hear the tune under the water. Then you can't.
{ roll("luck", 13):
    On the top step, where it stood, there is a mussel shell like the ones in the lot-crock. Scratched inside it is a name: NELL. You put it in your pocket. # luck:good
    ~ add_name(name_nell)
    ~ fortune += 1
- else:
    A gust catches the torch as you turn, and a lump of burning pitch goes over the wall onto the reed roof of the net shed at the foot of the causeway. You put it out with buckets from the trough. By then every window in the village has a face in it, and every one of them saw the Warden set fire to the causeway. # luck:bad
    ~ shift_village(-1)
}
They always come back. Aldous's ledger says so in a dozen places.
-> after

= listen
{ fate_corran == "with" || fate_ilse == "with" || (fate_pip == "with" && not nightfall.pip_inside): You tell everyone to keep still, and you let it come.|You keep still, and you let it come.}
It climbs the last step slowly. Up close, under the weed, it has hands. There is a ring on one of them, a cheap tin one, the kind you buy a child at a fair.
~ learn(creatures_were_people)
{ fate_pip == "with" && not nightfall.pip_inside:
    -> grabs_pip
}
Then it lashes out at whoever is nearest, and whoever is nearest is you.
{
- has_tag("frail") && fate_corran == "with" && corran_trust >= 0:
    Corran gets in front of you. It catches him across the shoulder instead and he goes down on one knee, swearing, and gets up again. "Don't do that again," he says. "I'm too old to be doing that twice."
- has_tag("stoneskin"):
    It catches you across the chest and the blow slides off you like water off slate.
- has_tag("frail"):
    It catches you across the chest and you hear something in you crack. You lie on the stones for a long while, looking at the sky, before you can get up. # portrait:player:wounded
- else:
    It catches you across the chest and knocks the breath out of you. # portrait:player:wounded
}
It goes back down into the mere, humming.
-> after

= grabs_pip
Then it reaches past you for Pip. It has her by the arm and is going backwards down the water stair.
{ fate_corran == "with" && corran_trust >= 0:
    Corran is there before you are. He gets both arms round Pip and pulls, and it lets go of her all at once, and Corran sits down hard on the steps with her on top of him.
    -> pip_safe
}
{ has_tag("force"):
    You get hold of its arm and tear Pip loose. It lets her go without a fight, as if it had only been borrowing her.
    -> pip_safe
}
{ has_tag("water_breath"):
    You go in after them. Under the black water it is quiet, and you can hold your breath longer than anything down there expects. You find her coat and pull, and the cold lets go.
    -> pip_safe
}
{ has_tag("heal"):
    She goes under. You go down the steps after her and get her by the coat, and when you drag her out she is not breathing.
    { has_tag("can_revive"):
        -> revived ->
    }
    -> pip_safe
}
{ roll("nerve", 13):
    You throw yourself down the steps and get a fist in her collar, and hold on, and hold on, until it lets go.
    -> pip_safe
}
The water closes over both of them. It is very quick, and then the mere is flat again.
~ set_fate("pip", "dead")
You stay on the steps until your legs go numb. { fate_corran == "with": Corran stands at the top of the water stair and does not come away when you call him. } { fate_ilse == "with": Ilse writes nothing at all. }
-> after

// A Mender gets one of these a run. Act 3 checks whether it was spent here.
= revived
You put your hands on her chest and do the thing Menders are told never to do lightly, and she coughs up half the mere and starts to cry. # revive
->->

= pip_safe
She is soaked through and furious. "It was singing," she says, through her teeth. "It was singing at me."
-> after

= after
The gate is barred behind you. The causeway is empty. # bg:courtyard # portrait:none
{ fate_ilse == "with" && (Learned ? creatures_were_people):
    Ilse has written something on her slate. She reads it over, shows it to nobody, and wipes it off with her sleeve.
}
{ fate_pip == "with" && door_outcome() == "killed":
    Pip asks what it was. You don't answer, and she does not ask again.
}
-> anchors

// ----------------------------------------------------------------------------

=== anchors ===
Later, in the tower, you light the lamp and open the ledger again. # bg:tower
{ remembers("corran_betrayer") && not gatehouse && fate_corran == "with":
    Corran stands in the doorway and will not come in. He cannot quite meet your eyes. "Have we..." he says. "No. Forget it." # dejavu
}
Near the front of the book, in a hand much older than Aldous's, there is a page you always skipped as a child because the hand was so hard to read. Tonight you read it slowly, with your finger under the words. It is a set of instructions.
The stone is pinned by three anchors under the keep. When the stone cracks, one of them must be knotted again before the Nail can be drawn or driven. The old Drowned Way, the fisher tunnel under the causeway, flooded in the founders' time. The Ash Choir, the shrine cut into the hill, where a flame has burned since the keep was built. The Walled Garrison, the vault under this floor, bricked up two hundred years ago.
Aldous has written in the margin, in pencil: One will do. Choose the one you can bear.
{ fate_pip == "with":
    "Mum went that way," Pip says, and puts her finger on the tunnel. "Pilgrims go down the water stair. Everybody knows that."
}
{ fate_ilse == "with":
    { has_tag("ward_blind"):
        Ilse points up through the wall toward the hill, and makes the sign for them.
    - else:
        Ilse writes one word on her slate and taps it twice. SHRINE.
    }
}
{ fate_corran == "with":
    "Not the vault," Corran says, too fast. "They bricked it up for a reason." He does not say what the reason was.
}
{ has_tag("barrow_tongue"): Under the vault's name someone has copied the words cut over its door, in barrow script. You read them without meaning to. WE WOULD NOT. Nothing after that. }
{ has_tag("serpent_kin"): When you look at the tunnel's name you think of something long and pale lying still under the causeway, and you are not afraid of it. That ought to worry you more than it does. }
The bell under the mere has not rung again. You have until dawn.
* {remembers("corran_betrayer") && not gatehouse && fate_corran == "with"} ["I know what the Reeve will offer you."]
    -> gatehouse.confession(false) ->
    -> act2_choice
* {fate_corran == "with"} [Sit with Corran on the gate step]
    -> quiet_corran
* {fate_ilse == "with"} [Keep Ilse company while she sees to the lamps]
    -> quiet_ilse
* {fate_pip == "with"} [See that Pip gets some sleep]
    -> quiet_pip
* [Close the ledger]
    -> act2_choice

= quiet_corran
You find him on the gate step with the boat hook across his knees, watching the causeway. # bg:gate # portrait:corran:calm
{ gatehouse.asked_why:
    "Food was terrible," he says after a while. "That part was true."
- else:
    For a long while he says nothing, and neither do you.
}
{ fate_pip == "with":
    He tips his head back at the tower, where Pip is. "That girl. Has she got anyone?"
    { market.meet:
        You tell him what she told you, about the pilgrimage and how long they take. He looks down the causeway and asks nothing else.
    - else:
        You tell him you don't know. She hasn't said, and you haven't asked. He looks down the causeway and asks nothing else.
    }
- else:
    He tells you about a sergeant he served under who kept bees in the gatehouse roof, and how the whole garrison got stung the summer the swarm went. He laughs once, then stops.
}
"Go to bed, Warden," he says at last. "I'll wake you if it comes back."
You don't go. You sit with him until the lamp in the tower goes out.
-> act2_choice

= quiet_ilse
Ilse is trimming the lamps again, though they do not need it. You hold the ladder. # bg:courtyard # portrait:ilse:calm
When she comes down she turns her slate over. On the back there is one word in old chalk, gone over so many times that it has worn a groove in the slate.
{ has_tag("ward_blind"):
    You can't read it. She takes your hand and traces it on your palm, slowly, five letters, and you feel each one go by without knowing what they spell.
- else:
    MARIT.
}
She does not explain it, and you do not ask. She hangs the slate back round her neck with the word turned inward and goes on to the next lamp.
-> act2_choice

= quiet_pip
Pip says she is not tired. She says it twice more on the way up the tower stair. # bg:tower # portrait:pip:calm
{ market.page.read_page && page_holder() == "pip":
    She takes the page out of her boot and asks you to read her the names again. Only the names. You read them all, down to the bottom. When you get there she says, "Nell's my mum's name," and folds the page back into her boot. She does not ask what the list is for.
- else:
    She asks what Aldous was like. You tell her about the boots, and about doing three things badly. She laughs at the boots.
}
{ fate_corran == "with":
    When you look in on her later she is not in Aldous's bed. She has gone down to the gate and fallen asleep sitting up against Corran's arm, and he has not moved for an hour for fear of waking her.
- else:
    She is asleep before you have finished, with her boots on. Aldous slept like that too.
}
-> act2_choice

// ----------------------------------------------------------------------------

// Facts from this act that later acts read.

=== function pip_heard_lullaby() ===
~ return door.listened && fate_pip != "village" && not nightfall.pip_inside

=== function pip_kept_from_mere() ===
~ return nightfall.mere_promise > 0

=== function tam_stays_home() ===
~ return agathe.warned || remembers("tam_saved")

=== function promised_pip() ===
~ return market.ask_to_come.promised || market.wary_pip.not_this_time

=== function promised_village() ===
~ return well_meeting.backed || well_meeting.priced || well_meeting.voted

// Who holds Pip's ledger page now: "pip", "warden", "reeve" or "none".
=== function page_holder() ===
{
- well_meeting.sold:
    ~ return "reeve"
- market.page.took_page:
    ~ return "warden"
- market.page:
    ~ return "pip"
- else:
    ~ return "none"
}

// What happened to the thing at the door: "killed", "driven", "listened", "spoken" or "named".
=== function door_outcome() ===
{
- door.killed || door.corran_kills:
    ~ return "killed"
- door.listened:
    ~ return "listened"
- door.spoke:
    ~ return "spoken"
- door.named || door.laid_hands:
    ~ return "named"
- else:
    ~ return "driven"
}

// Proof enough to expose the Reeve at the well.
=== function reeve_proof() ===
~ return market.page.read_page || has_tag("sense_lie") || has_tag("keep_lore") || (has_tag("outcast") && has_tag("sneak")) || remembers("reeve_tithed")

// A Reeve who told the Warden about his son will not use Corran against them.
=== function reeve_cornered() ===
~ return well_meeting.went_alone > 0
