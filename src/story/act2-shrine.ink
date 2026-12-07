// Act 2, the Ash Choir: the shrine in the hill, the Ashlings and the choir-flame.

=== shrine ===
The path to the shrine leaves the keep by the postern and climbs the hill in the dark, between gorse and old field walls. # bg:hill # portrait:none
Halfway up you can smell it, a dry smell of old fires. The door is cut straight into the hillside under a stone hood, and the rock around it is black to the height of a man. It is warm to the touch, on a night cold enough to put frost on the gorse.
{ fate_ilse == "with": Ilse goes up the path ahead of you without a lamp. She does not need one. }
{ fate_corran == "with": Corran puts his palm against the black rock, takes it away, and wipes it on his coat. }
{ fate_pip == "with": Pip holds her hands to the door to warm them. Then she thinks about why it is warm, and puts them in her armpits instead. }
{ has_tag("fire_weak"): The heat comes through the wood at you. Every Ashen child is told to keep off this hill, and now you know why. Your eyes are running before the door is even open. }
{ has_tag("sense_wards"): The ward is stronger here than at the stone. It draws at you from inside the hill, slow and steady, like air going up a chimney. }
{ has_tag("hear_creatures"): Through the door you can hear singing, a great many voices on one tune, all of them very far away, though they cannot be more than a few yards off. }
{ remembers("burned_choir"):
    -> known_way
}
-> nave_floor

= nave_floor
Inside, the floor is ash. It lies knee-deep from the door to the far end, grey and soft and warm, and it swallows the lamplight. Under it there must be boards, and under the boards the crypt where the choir kept its dead. Aldous wrote that the boards had burned through in places, long before his time.
At the far end a flame is burning, and now everyone can hear the singing.
* {fate_ilse == "with"} [Let Ilse lead]
    Ilse looks at you, and then walks into the ash without testing it. She keeps to the left wall as far as the third pillar, cuts across to the right, and comes back left at the fifth. She never looks down. You put your feet where she puts hers, and so do the others.
    She has walked this floor before, many times, in procession. You don't ask her when.
    ~ shift(ilse_trust, 1)
* [Feel your way forward]
    { has_tag("sense_wards"):
        You can feel the ward-lines under the ash, running the length of the shrine where the joists must be. You walk on them, and wherever they run, the floor holds.
    - else:
        { roll("wits", 13):
            You go a step at a time, pushing the lamp-hook down into the ash ahead of you. Twice it goes through into nothing. You go round both holes{has_company(): and call back where they are}.
        - else:
            On the fourth step the board under the ash goes, and you drop through to the hip. Below the floor the ash is hotter than above it. # portrait:player:wounded
            { fate_corran == "with" || fate_pip == "with" || fate_ilse == "with":
                Hands get you by the coat and haul you out, and your leg burns from the hip to the knee.
            - else:
                You get your elbows on a board that holds and drag yourself out, and your leg burns from the hip to the knee.
            }
            { has_tag("fire_weak"): An Ashen burn does not stop when the heat does. You will feel this one all night. }
            { has_tag("frail"): You lean on a pillar for a while before you trust the leg. }
        }
    }
- -> nave

// A Warden who has been in here before knows where the floor is gone.
= known_way
In the doorway you stop. "Keep left," you say. "The middle went through years ago." # dejavu
You have never set foot in here. You keep left all the same, and to your right, down the middle of the nave, the ash has sunk into a long trough with nothing under it. # dejavu
On the end of the first bench a child has cut a name with a knife, very small: IDONY. You were looking for it before the lamp got there. # dejavu
~ add_name(name_idony)
-> nave

// ----------------------------------------------------------------------------

= nave
The shrine is long and narrow, cut back into the hill, with a row of pillars down each side and a loft over the door. # bg:shrine
Between the pillars there are choir stalls along both walls, and there are people standing in them.
They are made of ember. They are the dull red and grey of a fire banked for the night, and when they draw breath to sing they brighten all over. They have the shapes of choir coats, and they have faces. They are singing together, turned toward the flame at the end, and none of them looks round at you.
~ learn(creatures_were_people)
The tune is slow and drops at the end of every line. You know it. The village sings it at burials, with other words.
{ has_tag("hear_creatures"): Close to, the words are names. Each of them is singing someone else's, over and over, so that none of the choir is forgotten while the song lasts. }
{ has_tag("cannot_hide"): The ash takes the sound of your feet. For once, nothing hears you coming. }
{ has_tag("speak_creatures"): You wish the nearest one good evening. It goes on singing, but it lifts one hand an inch off the stall rail: not now. }
{ fate_corran == "with": Corran stays in the doorway longer than the rest of you. "Garrison used to say there were singers in the hill," he says. "I put it down to the wind." }
Over the door, the choir loft. At the far end, at the top of the apse steps, a bronze lectern stands so near the flame that the book on it has caught.
{ fate_pip == "with":
    -> pip_and_the_choir
}
-> nave_choices

// Pip works out what the singers are, and what that makes the things on the causeway.
= pip_and_the_choir
Pip has gone right up to the nearest stall. She stares into the face.
"They're people," she says. "Aren't they. Or they were."
{ not warden_knows_nell():
    You tell her yes. She thinks about it. "Do they know?" she asks. You don't know, and you tell her so.
    -> nave_choices
}
Then she turns round, and you watch her work it out, and you can see the moment it comes right.
"The ones on the causeway," she says. "On bell nights. Mum went on pilgrimage." She does not make it a question at first. Then she does. "Is she one of them?"
* [Tell her the truth]
    -> pip_told
* (pip_lied) ["She's somewhere warm, Pip."]
    "She's somewhere warm," you say. "She went on, that's all."
    Pip looks past you at the singers, red and grey in their stalls, and then back at you. She decides you did not mean it like that. She nods.
    -> nave_choices
* (corran_tells_pip) {Learned ? corran_escort && fate_corran == "with"} [Look at Corran]
    Corran sees you look, and comes in from the doorway. He sits down on the end of a bench so that he is no taller than she is.
    He tells her. He walked her mum down to the stone last winter, by the tunnel, on the Reeve's word. She asked about Pip the whole way. He tells her that part twice, because the first time his voice goes.
    Pip stands there with her fists shut. She doesn't hit him. She walks round him, wide, and comes to stand by you, and when he gets up she moves so that you are between them.
    ~ shift(corran_trust, 1)
    ~ shift(pip_trust, 1)
    -> nave_choices

= pip_told
"Yes," you say. "She went to the stone last winter and never came back up. The ones who go to the stone come back like these, after. Not singing. Walking up the causeway on bell nights. I think she's one of them."
{ pip_trust < 1:
    -> pip_told_cold
}
Pip stands in the ash and says nothing at all. After a while she comes and stands against your side, and you put your hand on her shoulder, and the choir sings on over the two of you.
"Did she sing like that?" she says at last. "After?"
"I don't know," you say. "I heard her humming."
She nods into your coat.
~ shift(pip_trust, 2)
-> nave_choices

// The truth from someone she does not trust. She will run at dawn.
= pip_told_cold
Pip stares at you. Then she walks off down the side of the nave to the back wall, as far from you as the shrine goes, and she stays there with her back against the stone and her arms folded, watching the door.
-> nave_choices

= nave_choices
- (nave_opts)
* [Climb to the loft]
    -> loft ->
    -> nave_opts
* [Look at the lectern]
    -> lectern ->
    -> nave_opts
* [Speak to the nearest singer] # check:presence:13
    -> singer ->
    -> nave_opts
+ [Go up toward the flame]
    You go up the middle of the nave between the stalls, close enough to feel the heat of each singer as you pass.
    { roll("luck", 13):
        In the last stall on the left a big man in a bass's coat turns his head to watch you go by. When you come level he sings one word that is not in the hymn, low and plain. "Tobin." Then he is back on the tune with the rest. # luck:good
        ~ add_name(name_tobin)
        ~ fortune += 1
    - else:
        In the last stall the singer draws breath as you come level and brightens all over. A flake of ember lifts off his sleeve and lands on the back of your hand, and it has burnt down to nothing before you can shake it off. It leaves a blister the size of a coin. # luck:bad # portrait:player:wounded
    }
    -> niches

// Asking a singer her name, in the breath between two lines.
= singer
{ has_tag("speak_creatures"):
    They will not stop for you. You learnt that at the door. So you wait for the end of a line, where the tune drops and they all breathe in together, and you put your question into the gap.
- else:
    You wait for the end of a line, where the tune drops and they all breathe in together, and you put your question into the gap. You ask the nearest of them her name.
}
{ roll_tag("presence", 13, "speak_creatures"):
    She answers on the in-breath, in a voice like a coal settling in a grate. "Aldith." Then the line starts again and she is singing with the others, but her face stays turned a little toward you.
    ~ add_name(name_aldith)
    { fate_ilse == "with":
        Ilse saw you wait for the breath. She gives you one short nod, the nod a novice gets for coming in on time.
        ~ shift(ilse_trust, 1)
    }
- else:
    You are a beat late, and your words land on top of the first word of the next line. The singer in front of you stops. So does the next one, and the next, all down the row, and as the tune falters the heat comes up off the stalls at you in one hard breath.
    { fate_ilse == "with":
        Ilse has you by the arm and pulls you back from the stall.
        { has_tag("ward_blind"):
            She presses her flat hand down at you, twice, hard. Not while they sing.
        - else:
            She writes NOT WHILE THEY SING and underlines it twice.
        }
        She keeps away from you until the choir has found the tune again.
        ~ shift(ilse_trust, -1)
        { difficulty == "black":
            She was not quick enough, all the same. The skin of your face has gone tight and sore. # portrait:player:wounded
        }
    - else:
        It catches you full in the face. You back off with your eyes streaming, and by the time you can see again they have found the tune and closed over the gap. # portrait:player:wounded
    }
}
->->

= loft
The ladder to the loft has burned away. Its two top rungs still hang from the edge, out of reach.
* {fate_pip == "with" && not pip_told_cold} [Give Pip a leg up]
    You make a step of your hands. She goes up off them, catches the rungs, and is over the edge before you have straightened your back, with a shower of ash coming down on your head.
    "It's paper," she calls. "Loads of it. Want it?"
    She drops it down to you a sheet at a time.
    ~ shift(pip_trust, 1)
* [Climb up yourself]
    You get a foot on a stall rail and a hand on the rungs. { roll("might", 9): You pull yourself up and over the edge. | The rung comes away in your hand and you come down on your back in the ash. The second time you go up slower, and it holds. }
    The loft is full of paper, drifted in heaps against the rail. You bring down what you can carry.
- They are hymn-scores, gone the colour of tea. On each sheet, in the margin beside every line of music, someone has written who was to sing it.
{ has_tag("ward_blind"): The notes are choir-hand and slide away when you look at them. The names in the margin are plain. }
The same hymn is on every sheet. THE LAST HYMN, for the keeping of the stone. Beside the top line, the highest part, in big careful letters a child made: IDONY PELL, TREBLE.
~ add_name(name_idony)
{ fate_pip == "with" && not pip_told_cold:
    "What's that say?" Pip asks, with her finger on it. You tell her: a girl's name, the one who sang the high part.
    "Mum couldn't sing high," Pip says. "She did anyway."
}
{ fate_ilse == "with": Ilse takes the top sheet from you and looks at it, and gives it back. She does not need it. }
{ roll("luck", 13):
    One sheet near the bottom of the pile has two names beside the alto line. WENNA COPE, and under it, smaller, in another hand: ALDITH IF WENNA'S CHEST IS BAD. # luck:good
    ~ add_name(name_wenna)
    ~ add_name(name_aldith)
    ~ fortune += 1
- else:
    The last of the paper is still coming down when the loft rail follows it. It has been burnt through at the posts for years. A length of it catches you across the shoulder on its way to the floor, and for the rest of the night that arm is slow to lift. # luck:bad # portrait:player:wounded
}
->->

= lectern
The lectern is a bronze eagle with its wings out. The book on its back is burning at the edges, very slowly, a line at a time, and never burns through. It is a roll of the choir, every name they had, written small in columns. # portrait:none
Round the eagle's feet hangs a rail of little silver bells, the kind a choir rings to begin. On the step below sits a silver alms dish with the choir's mark on the rim.
* {has_tag("steal") && has_tag("fire_weak")} [Lift the roll out of the fire]
    -> the_roll ->
* [Take the silver]
    You unhook the bells from the rail and put the dish inside your coat. Their clappers have fused with the heat, and they make no sound.
    ~ spoils = spoils + 1
    ~ shift_ward(-1)
    {
    - fate_ilse == "with":
        Ilse sees. It was her choir's silver. She holds out her hand for it, and when you don't give it to her, she takes the hand back and does not look at you again until the apse.
        ~ shift(ilse_trust, -1)
    - fate_pip == "with":
        Pip watches you do it. "That's church stuff," she says, as if you might not know, and for the rest of the night she keeps a step further off.
        ~ shift(pip_trust, -1)
    - fate_corran == "with":
        "Church silver," Corran says. "My mother would have had something to say about that."
        ~ shift(corran_trust, -1)
    }
* [Read the roll before the fire does] # check:wits:13
    The fire takes the roll a line at a time from the top edge down. If you are quick you can read ahead of it.
    { roll_tag("wits", 13, "read_wards"):
        Most of the names are too small to make out through the shimmer. One comes clear a line below the burning edge: CASS FENNICK, ALTO. You have read it twice before the fire gets there.
        ~ add_name(name_cass)
    - else:
        The heat makes the letters swim. You find a line you can read at last, and the fire reaches it while you are still on the first word. All you keep is the end of a surname, ENNICK, with nothing in front of it.
    }
* [Leave it]
    You leave the bells on their rail.
- ->->

// Ashen Shadow: the roll comes out of the fire, at a price.
= the_roll
You wait for the heat to breathe in, as every fire does, and go in on the breath.
{ roll("nerve", 13):
    You have the roll off the eagle and out of the flame before it breathes out again. Only the tips of your fingers blister.
- else:
    The fire breathes out early. You come away with the roll and with both hands burned across the backs, and for a minute you can't open them. # portrait:player:wounded
}
You beat out the edges against your coat. The oldest columns are gone. Lower down, two names come clear: CASS FENNICK, ALTO. TOBIN HALE, BASS.
~ add_name(name_cass)
~ add_name(name_tobin)
->->

// ----------------------------------------------------------------------------

// Marit's niche. If Ilse is here, her secret comes out whether she wants it to or not.
= niches
Before the apse steps the walls are cut with niches, square holes the size of a bread oven, each with a clay urn in it and a name painted over it. The oldest have faded until there is only the shape of paint. # portrait:none
The newest niche is at the foot of the steps, on the left. The flame has grown out over the step toward it, and its urn stands in the edge of the fire. The paint over it is still white.
{ fate_ilse == "with":
    -> ilse_at_niche
}
-> read_niche

= ilse_at_niche
Ilse has stopped in front of it, between you and the paint. # portrait:ilse:calm
{ remembers("ilse_spoke"):
    She puts two fingers to her throat. # dejavu
    { has_tag("ward_blind"):
        Then she looks at you, with her eyebrows up, and waits. # dejavu
    - else:
        She writes one word and turns the slate round. AGAIN? # dejavu
    }
}
* [Wait for her]
    { has_tag("ward_blind") && ilse_trust <= 0:
        You wait. She looks at you for a while, and then she points at the paint, makes the sign for no, and steps aside.
        -> read_niche
    }
    { has_tag("ward_blind"):
        -> ilse_signs
    }
    You wait. She writes, rubs it out with her sleeve, and writes again. It takes a long time.
    { ilse_trust <= 0:
        In the end she shows you only two words. READ IT. She steps aside.
        -> read_niche
    }
    -> ilse_confesses
* [Step round her and read it]
    You step round her. She lets you. She watches your face the whole time you are reading.
    -> read_niche

= ilse_confesses
MY SISTER. THE LOT FELL ON ME. SHE TOOK IT.
She rubs that out and writes the rest.
I SANG HER INTO THE STONE. I WAS SIXTEEN. I HAVE NOT SUNG SINCE.
She holds the slate out for as long as it takes you to read it twice. Then she wipes it clean and stands back so that you can see the niche.
~ shift(ilse_trust, 1)
-> read_niche

// A Warden who cannot read the choir's hand gets it in signs.
= ilse_signs
She takes your hand and lays it flat on the paint, on the one word that is in plain capitals: MARIT. Then she lays it on her own chest. Sister. She nods when you say it.
Then she moves your hand up to her throat and holds it there, and with her other hand she makes the sign for them and points down, through the floor, toward the stone under the keep.
It takes you a long time. She waits until you have it, and then she lets go.
~ learn(last_renewal)
~ learn(ilse_sang)
~ add_name(name_marit)
~ shift(ilse_trust, 1)
-> after_niche

= read_niche
{ has_tag("ward_blind"):
    The paint is in the choir's hand, all hooks and ward-marks, and your eyes slide off it. One word has been gone over in plain capitals, as though someone came back later to be sure: MARIT.
    { anchors.quiet_ilse: Five letters. You have had them traced on your palm. }
    ~ add_name(name_marit)
    -> after_niche
}
MARIT OF THE CHOIR. SHE WENT DOWN IN HER SISTER'S PLACE IN THE HUNDRED AND SIXTY-NINTH WINTER OF THE KEEP, AND SANG WITH US AFTER. HER SISTER ILSE SANG HER IN.
You count it back. Thirty-one winters.
{ Learned ? tithe_ledger: It is the first name on Pip's page, in Aldous's hand. Renewed this night. Marit of the Choir, in her sister's place. }
~ learn(last_renewal)
~ learn(ilse_sang)
~ add_name(name_marit)
-> after_niche

// Corran was on the door at that renewal. He has not put it together until now.
= after_niche
{ fate_corran == "with":
    -> corran_remembers
}
-> urn_or_steps

= corran_remembers
{ has_tag("ward_blind") && not (Learned ? ilse_sang):
    Corran reads the paint over your shoulder, slowly, moving his lips. Then he reads it out to you.
    ~ learn(last_renewal)
    ~ learn(ilse_sang)
}
"Hundred and sixty-ninth winter," Corran says. "That was my first winter in the garrison. I was sixteen. They put me on the door of the stone room, because I was new and it was cold."
"Two choir girls came down the stair with old Aldous. Sisters, you could tell by how they walked. One of them went in. The other stood at the stone and sang until it was done."
{
- fate_ilse == "with" && (ilse_confesses || ilse_signs):
    He looks at Ilse for a long moment. "I was on the door," he tells her. "I remember you. You never missed a note." She nods, once.
- fate_ilse == "with":
    He looks at Ilse. She looks back.
    "That was you," he says. She nods, once.
}
{ corran_trust >= 1 && not (Learned ? corran_escort):
    -> corran_confesses
}
He doesn't say anything else. He goes and stands by a pillar with his arms folded, looking at the urn in the fire.
-> urn_or_steps

= corran_confesses
He goes on, more quietly, so that it stays between the two of you.
"I thought that was the worst thing I'd ever see. Stood on that door and watched." He looks at the niche and not at you. "Last winter the Reeve sent for me. Said there'd be a pardon in it. I walked that winter's pilgrim down to the stone myself. A fen woman. She asked me the whole way if her girl would be fed." He stops. "I said I'd see to it. Then I walked out of the gate in the morning, and I haven't seen to anything."
{ has_tag("sense_lie"): There is no lie in any of it. }
~ learn(corran_escort)
~ learn_secret("corran_confessed")
~ shift(corran_trust, 1)
-> urn_or_steps

= urn_or_steps
{ has_tag("force") && has_tag("fire_weak"):
    -> urn_choice
}
-> apse

// Ashen Blade: Marit's urn comes out of the fire in your bare arms.
= urn_choice
* [Reach into the fire for Marit's urn]
    -> urn
* [Leave it where it stands]
    -> apse

= urn
You know what fire does to you. You go in anyway, down on one knee on the step with your sleeves pushed up, and you get both arms round the urn and pull. # portrait:player:wounded
It comes out black on one side. Your arms come out red from the wrist to the elbow, and the pain arrives a breath later and does not go away. It will be with you all night, and the marks for longer.
Inside the urn there is no ash. There is a choir collar, folded small, and a stub of chalk.
{ fate_ilse == "with":
    You hold it out to Ilse. She takes it in both hands. She turns the chalk over in her fingers, and then puts it in her pocket with her own.
    ~ shift(ilse_trust, 2)
- else:
    You set it on the floor by the door, away from the heat, where somebody can find it.
}
-> apse

// ----------------------------------------------------------------------------

= apse
You go up the steps into the apse.
Over the arch, in letters cut a hand high: HERE THE CHOIR OF THE LAST HYMN GAVE THEIR VOICES AND THEMSELVES TO THE KEEPING OF THE STONE. SABINE URE, CHOIRMISTRESS, LED THEM IN. SEALED BY WARDEN URE, IN THE FIRST YEAR OF THE KEEP.
~ learn(founders_pact)
~ learn(burned_choir)
~ add_name(name_sabine)
{ agathe.hymnbook: The little black hymnbook in your coat has the same name on its flyleaf. Sabine Ure, choirmistress, her book. }
{ has_tag("ancestral_guilt"):
    -> ure
}
-> flame

// Keepborn: the Warden who sealed the choir in, and the choirmistress who led them, were both family.
= ure
Ure, twice in one line. Your family sealed this fire, and the woman who led the choir into it was one of yours as well.
{ fate_ilse == "with": Ilse is watching you read it. }
* [Say both names aloud]
    "Sabine Ure," you say, up at the arch. "Warden Ure. They were mine, both of them."
    { fate_ilse == "with":
        Ilse comes and stands beside you while you look up at it, close enough that her sleeve touches yours.
        ~ shift(ilse_trust, 1)
    }
* [{fate_ilse == "with":Tell Ilse|Tell yourself} it's a common name on the causeway]
    "Half the causeway's called Ure," you say{fate_ilse != "with": to yourself}. "It doesn't mean anything."
    { fate_ilse == "with":
        Ilse looks at you, and then at the arch, and then she turns away.
        ~ shift(ilse_trust, -2)
    }
* [Say nothing]
    You say nothing, and go on.
- -> flame

= flame
The flame stands in a stone basin in the middle of the apse, as tall as a man, and burns on nothing. There is no wood in the basin and no oil, only ash. For a fire it is very quiet. # portrait:ashling:calm
The heat comes off it in a wall.{ has_tag("fire_weak"): You cannot go further than the top step. The skin of your face goes tight.}
Nearest the flame, closer than anyone alive could stand, one of the choir stands on her own. She is smaller than the others, and brighter, and younger. Her coat is a novice's, with no collar. She sings with her eyes on the fire.
{ Learned ? ilse_sang:
    Marit.
}
{ fate_ilse == "with": Ilse has stopped on the top step. She is holding her slate against her chest with both hands. }
When you come into the apse the singing changes. It does not stop. But the whole choir turns its head together and looks at you, and the heat comes up another notch.
{ has_tag("creature_kin") && has_tag("fighter"):
    -> bowed_head
}
-> before_the_fire

// Hollowtouched Blade: one of them knows what you are, and offers itself.
= bowed_head
In the back stall on the right, an old woman with a choirmistress's collar stops singing. She comes down out of the stall and across the ash toward you, and kneels, and bows her head. Her ember has gone low and steady. She is waiting, and she is not afraid.
{ fate_corran == "with": Behind you Corran swears under his breath and turns his back. Whatever you do next, he does not want to have watched it. }
* (struck) [Strike]
    You strike once. She goes out like a coal under a boot, and there is a grey heap on the floor that is no different from the rest of the ash.
    The choir does not stop singing. One voice is missing from it.
    ~ creatures_slain = creatures_slain + 1
    ~ shift_ward(-1)
    { fate_ilse == "with":
        Ilse makes no sign and writes nothing. She looks at the place where the old woman knelt.
        ~ shift(ilse_trust, -1)
    }
* [Lower your blade]
    You lower the blade. After a while she gets up, slowly, and goes back to her stall, and picks up the tune where the others have got to.
    { fate_corran == "with": Corran turns round again when he hears her go back. He doesn't say anything, but he walks up the last step beside you. }
- -> before_the_fire

= before_the_fire
{ has_tag("heal") && has_tag("sense_wards") && has_tag("fire_weak") && fate_ilse == "with":
    -> mender_choice
}
-> fire_knot

// Ashen Mender: for one sentence, Marit can speak.
= mender_choice
* [Lay your hands on Marit's ember]
    -> marit_speaks
* [Leave her to her singing]
    -> fire_knot

= marit_speaks
You go down the steps toward her with your hands out. Every step is hotter than the last, and for an Ashen it hurts from the first. # portrait:player:wounded
You put your palms flat on her shoulders. They are ember, and they burn. You hold on, and do what Menders do, and for as long as you can bear it you give her back a little of what a body was.
For one breath she is a girl in a novice's coat, with soot on her face. She looks past you at Ilse.
She says something. It is one sentence, quick and low, and it is not for you, and you let go before you can be sure of the words.
Ilse has both hands over her mouth. When she takes them away, she is not crying. She does not tell you what her sister said.
~ learn(last_renewal)
~ shift(ilse_trust, 2)
-> fire_knot

// ----------------------------------------------------------------------------

// Marit's Fire.
= fire_knot
The anchor is the flame. The ward-thread comes up out of the basin through the middle of the fire, and where it rises it has worn as thin as a hair. Before the stone can be touched, it has to be knotted fresh, one way or another.
{ has_tag("sense_wards"): You can feel what holds it up. It is the singing. Every line they sing, the thread draws a little tighter. }
{ has_tag("ward_blind") && fate_ilse == "with": Ilse points at the choir, makes the sign for them, and then points at the flame. }
-> voices_on_the_fire ->
* [Feed the flame]
    -> feed_it
* [Smother it with the ash]
    -> smother_it
* {ilse_can_sing()} [Let Ilse sing]
    -> ilse_sings
* {has_tag("mend_wards") && has_tag("sense_wards") && has_tag("fire_weak")} [Reach into the fire and knot the thread by hand]
    -> rite_knot

// Everyone with you has a view on the fire, and says it once.
= voices_on_the_fire
{has_company(): You tell them what the ledger says.|The ledger is plain about it.} Feed the flame and the ward holds, and the choir sings on inside it. Put it out and the choir goes quiet, and the ward loses whatever their singing gave it.
{ fate_pip == "with":
    { pip_told_cold:
        Pip speaks from the back wall without coming any nearer. "Put it out. They want to stop. Anyone can see that."
    - else:
        "Put it out," Pip says. "Look at them. They want to stop."
    }
}
{ fate_corran == "with":
    Corran is looking at the doorway, where the night is. "A fire you've got going is worth two you'd have to light," he says. Then he shakes his head. "That's what my sergeant used to say. Don't take it from me."
}
{ fate_ilse == "with":
    -> ilse_on_the_fire ->
}
{ fate_pip != "with" && fate_corran != "with" && fate_ilse != "with":
    You have no one to ask. The choir sings, and the heat comes and goes against your face, and you decide on your own.
}
->->

// What Ilse wants depends on how far she trusts the Warden with the rest of it.
= ilse_on_the_fire
{
- ilse_can_sing():
    { has_tag("ward_blind"):
        Ilse takes your hand and lays it on her throat, and holds it there, and looks at you. She is asking.
    - else:
        Ilse writes, and this time she does not rub any of it out. LET ME SING HER OUT. ONLY HER. I KNOW THE VERSE. She holds it up to you, not to the others. She is asking you.
    }
- ilse_trust <= 0:
    -> ilse_says_feed
- else:
    { has_tag("ward_blind"):
        Ilse makes the sign for no at the basin. Then she points at the choir and opens her hand slowly, letting something go.
    - else:
        Ilse writes: LET THEM STOP.
    }
}
->->

// At low trust she does not believe the Warden can do better than the old way.
= ilse_says_feed
{ has_tag("ward_blind"):
    Ilse points at the flame and presses her flat hand down, twice. Wait. Leave it. Then she turns her back on the basin.
- else:
    Ilse writes, hard enough to squeal. THEY GAVE THEMSELVES FOR IT. DO NOT MAKE IT FOR NOTHING.
}
->->

= feed_it
You pour the oil from your lamp into the basin{has_company():, and then the oil from everyone's}.{ loft: You feed in the hymn-scores from the loft, a sheet at a time.} You break up the end of a bench and put that in too.
The flame takes it all and climbs. The singing climbs with it, louder and surer, and Marit, nearest the fire, burns brightest of them all. You knot the thread in the heat with your sleeves over your hands. It pulls tight and holds, stronger than it has been in your lifetime.
~ shift_ward(2)
{ fate_ilse == "with":
    { ilse_says_feed:
        Ilse watches it climb. Her face doesn't change.
    - else:
        Ilse goes down the apse steps and out through the nave without looking back. When you come out, she is sitting on the hill with her slate face down in the grass.
        ~ shift(ilse_trust, -2)
    }
}
{ fate_pip == "with" && not pip_told_cold: Pip doesn't say anything. She stands a long way back from the heat. }
-> way_out

= smother_it
You push the floor into the basin with your hands and boots, armful after armful of grey ash.{ fate_corran == "with": Corran takes off his coat and uses it as a shovel.}{ fate_pip == "with" && not pip_told_cold: Pip works next to you without being asked.}
The flame sinks. As it sinks, the singing thins.
One by one, the choir stop. Each of them goes dark from the edges inward, and settles where they stand, and is a heap of cold ash on the floor of a stall. As each one goes, a name goes quiet in your head, and you find you know it. Wenna. Aldith. Others too fast to keep.
~ add_name(name_wenna)
~ add_name(name_aldith)
Marit is the last. When the fire is down to a red glow in the basin she turns from it, for the first time, and looks up the apse steps.{ fate_ilse == "with": She looks at her sister.} Then she settles too.
You knot the thread over the cold basin. It holds, but there is less in it.
~ shift_ward(-2)
{ fate_ilse == "with":
    Ilse goes down on her knees in the ash at the foot of the basin. After a while she takes a handful of it and puts it in her pocket.
    ~ shift(ilse_trust, 2)
}
-> way_out

// Ilse breaks her vow. She will not be able to sing at the stone.
= ilse_sings
You nod.
Ilse goes down the apse steps to the edge of the basin, as close as Marit stands, and puts her slate down on the floor.
She opens her mouth, and nothing comes. She tries again. What comes the second time is rough and cracked and thirty-one years out of use, and then it steadies. It is the last verse of the Last Hymn, the one for the end, and she sings it straight at the flame.
The choir stop. They stand in their stalls with their mouths closed and listen to the living sing over them.
Marit stops too. She turns round, slowly, away from the fire she has faced for thirty-one years, and looks at her sister. Ilse sings the verse to the end without looking away.
Then Marit goes out. She goes very quietly, a coal going grey. There is nothing left on the floor where she stood.
The flame sinks to a small steady burning, the size it must have been at the start. You knot the thread through it. It holds. The ward is no stronger and no weaker than it was.
Ilse picks up her slate. Her voice has gone again, nearly all of it.
~ ilse_voice = false
~ learn_secret("ilse_spoke")
~ shift(ilse_trust, 1)
{ fate_corran == "with": Corran has taken his hat off. }
{ fate_pip == "with" && not pip_told_cold: Pip is crying, angrily, and wipes it on her sleeve before anyone can see. }
-> way_out

// Ashen Rite: a knot that holds without feeding them, and it costs your hands.
= rite_knot
You can feel the knot the founders tied. It runs through the fire in a long loop, and every line the choir sings is a pull on it. Tied the other way, it would hold on its own, with nobody singing.
There is no way to reach it except with your hands, through the fire.
You put them in. # portrait:player:wounded
You keep them there long enough to tie it. Afterwards you cannot remember how long that was, only that the singing never stopped, and that you counted the turns of the knot out loud so as not to lose them.
When you take your hands out the thread is tight and the flame is the same size as before. The choir is still singing, but the thread no longer pulls when they do.
~ shift_ward(1)
{ fate_ilse == "with":
    Ilse tears the hem off her coat and wraps your hands, round and round, very tight. She keeps hold of your wrists until you stop shaking.
- else:
    You wrap your own hands in strips of your shirt, badly. They will be no use to you for anything fine tonight.
}
-> way_out

// ----------------------------------------------------------------------------

// Out of the shrine onto the hill, and the one quiet moment of the night.
= way_out
You go back down the nave through the ash. # portrait:none
{
- smother_it:
    The stalls are full of grey heaps. You walk between them, and the only sound is your feet.
- ilse_sings:
    The choir stand silent in their stalls. They do not turn to watch you go.
- else:
    Behind you the choir sings on.
}
Outside it is not night any longer. The sky over the mere has gone the colour of pewter, and the hill is wet with dew. # bg:hill
{ fate_pip == "with" || fate_corran == "with" || fate_ilse == "with":
    -> shrine_step
}
-> daylight

= shrine_step
There is a stone step outside the door, worn hollow in the middle. You sit down on it, because your legs want you to.
* {fate_pip == "with"} [Sit with Pip]
    -> quiet_pip_step
* {fate_corran == "with"} [Sit with Corran]
    -> quiet_corran_step
* {fate_ilse == "with"} [Sit with Ilse]
    -> quiet_ilse_step
* [Watch the causeway on your own]
    You sit and watch the causeway come out of the dark below you, one roof at a time. After a while the others come and stand behind you, and you get up.
    -> daylight

= quiet_pip_step
{
- pip_told_cold:
    Pip sits at the far end of the step with her knees up and her face on them. When you say her name she doesn't move.
- pip_told:
    Pip sits close, so that her shoulder is against your arm.
    "If they put the fire out under her," she says. "Down at the stone. Would she stop too?"
    You tell her you don't know yet. She says that's all right, and goes on watching the causeway.
- pip_and_the_choir.pip_lied:
    "Somewhere warm," Pip says. She looks back at the shrine door. "You didn't mean like that."
    "No," you say.
    She nods, and leans on you, and you sit there with the lie between you, and she is asleep before the sun is up.
- pip_and_the_choir.corran_tells_pip:
    Pip sits on your other side from Corran. After a while she says, to her knees, "He said she asked about me. The whole way." She is quiet. "That's something, isn't it."
- else:
    Pip asks if you can sing. You say not much. She says she can't either, but she knows the eel song, and she hums a bit of it, and stops when she gets to the part she doesn't remember.
}
-> daylight

= quiet_corran_step
Corran sits down heavily and puts his elbows on his knees.
{
- Learned ? corran_escort:
    "Twice now," he says. "Once on the door at sixteen. Once with my own feet, last winter." He looks at his boots. "The first time I told myself I was only a boy on a door."
- bowed_head.struck:
    He doesn't talk about the old woman in the collar. He talks about the garrison's winter quarters instead, the bread and the damp, until the sun is up.
- else:
    "Used to lay bets in the guardroom," he says. "Whether the hill was singing or it was the wind. I lost a month's pay on the wind." He shakes his head. "Should have come up and looked."
}
He gets up first and gives you a hand up.
-> daylight

= quiet_ilse_step
Ilse sits upright on the step with her slate in her lap.
{
- ilse_sings:
    She clears her throat, and tries, and a word comes out, rough as a gate. It is your name.
    { has_tag("ward_blind"):
        Then she touches her throat and shakes her head. That was the one verse she had.
    - else:
        Then she writes on her slate, out of habit: ONE VERSE. THAT WAS ALL I HAD.
    }
- smother_it:
    She takes the ash out of her pocket and looks at it in her palm, and then she closes her hand and puts it back.
    { has_tag("ward_blind"):
        She makes the sign for them, gently, and then lays her hand flat on her chest.
    - else:
        She writes: THEY CAN REST. THANK YOU. Then she rubs out THANK YOU, as if it were too small, and leaves the rest.
    }
- feed_it:
    She sits with her slate face down in her lap and writes nothing at all.
- has_tag("ward_blind"):
    She takes your hand and turns it palm up, and traces five letters on it again, slowly. Then she folds your fingers shut over them.
- else:
    She writes: THEY ARE STILL SINGING. Then, under it, smaller: SO IS SHE.
}
-> daylight

= daylight
The sun comes up over the far side of the mere. From the hill you can see the whole causeway, the keep at the top of it and the village at the foot. # bg:causeway-dawn
{
- smother_it:
    For the first time in two hundred years there is no smoke going up from the hill behind you. Down on the causeway people have come out of their doors to stare up at it.
- feed_it:
    Behind you a column of smoke goes up from the hill, thick and grey and straight, and you can see it leaning out over the mere for miles. Down on the causeway, people are looking up at it.
- ilse_sings:
    Behind you a thin thread of smoke goes up from the hill, much thinner than it was, and breaks up in the wind.
- else:
    Behind you the same grey thread of smoke goes up from the hill that has always gone up from it.
}
-> dawn

// ----------------------------------------------------------------------------

// Facts from the shrine that the next act reads.

// Ilse can ask to sing Marit out: she is here, she trusts the Warden enough, and her voice is unspent.
=== function ilse_can_sing() ===
~ return fate_ilse == "with" && ilse_trust >= 2 && ilse_voice

// What became of the choir-flame: "fed", "smothered", "sung", "knotted", or "none" if the shrine was not taken.
=== function choir_fire() ===
{
- shrine.feed_it:
    ~ return "fed"
- shrine.smother_it:
    ~ return "smothered"
- shrine.ilse_sings:
    ~ return "sung"
- shrine.rite_knot:
    ~ return "knotted"
- else:
    ~ return "none"
}

// The Ashen Blade carried Marit's urn out of the fire, and the burns last all run.
=== function arms_burned() ===
~ return shrine.urn > 0

// The Ashen Mender let Marit speak to her sister.
=== function marit_spoke() ===
~ return shrine.marit_speaks > 0
