// Act 2, the Walled Garrison: the vault under the keep, the court of bones and Captain Hesk's seal.

=== vault ===
The undercroft runs the length of the keep under the hall. Aldous kept the peat down here, and the apples, and forty years of chairs he meant to mend. # bg:undercroft # portrait:none
At the far end, behind the last of the peat, an arch has been filled in with brick. The bricks are older than any others in the keep, small and nearly black, and whoever laid them did it in a hurry. There are marks cut into the keystone. Somebody cut them after the bricks were in, and somebody else has tried to chisel them off and given up halfway.
{ has_tag("barrow_tongue"): You read them again, now that you know where you are going. WE WOULD NOT. }
{ has_tag("keep_lore"): Your family has a story about this arch. A garrison mutinied in the first year of the keep, and the Warden walled them up for it, and that was the end of mutiny on the causeway. Your grandmother told it to you when you would not eat your supper. }
{ fate_corran == "with":
    Corran stops by the peat stack. "Every new boy in the garrison got told about this door," he says. "Mutineers, bricked up alive. The sergeant would bring you down here your first week and let you stand in front of it, so you'd know what came of saying no." He looks at the arch. "I said not the vault. I meant it." He comes the rest of the way anyway.
}
{ fate_pip == "with": Pip has found the apples. She has one in each pocket and one in her hand before anyone can tell her not to. }
{ fate_ilse == "with": Ilse holds her lamp up to the keystone for a long time. }
{ has_tag("sense_wards"): The ward comes through the brick at you, cold and dry, a cellar draught in high summer. It is pulling at something on the other side. }
{ remembers("walled_garrison"):
    -> known_way
}
-> brickwork

= brickwork
The bricks have to come out before anyone goes anywhere.
* {fate_corran == "with"} [Let Corran take the bricks down]
    He stands looking at the arch before he touches it. "Garrison masons," he says. "You take the top course first, or the lot comes in on you."
    He takes the top course out with the point of the boat hook, a brick at a time, and stacks them by the peat in a neat pile, square at the corners. Then the next course. He works fast and says nothing. When there is a gap wide enough to step through, he stands back from it and lets you go first.
* [Break through yourself]
    { roll_tag("might", 13, strong_tag()):
        { has_tag("stoneskin") || has_tag("force"):
            You set your shoulder to the middle of the arch and lean. The mortar has been dry for two hundred years. It gives all at once, and you go through in a slide of brick{ has_tag("stoneskin"):, and the bricks that come down on you break before you do}.
        - else:
            You work the middle bricks loose with the poker from the undercroft hearth, one at a time, and leave the top courses standing over the hole. They hold.
        }
    - else:
        You knock the middle bricks out, and the courses above have nothing left to sit on. They come down on your head and shoulders. # portrait:player:wounded
        { has_tag("frail"): You sit on the peat with your head between your knees until the undercroft stops tilting. }
        { fate_pip == "with": Pip brushes the brick dust out of your hair, harder than she needs to. }
    }
- -> stair

// A Warden who has been down here before knows which brick to pull.
= known_way
At the arch you put your hand flat on one brick, low on the left, before you have thought about it. "This one," you say. # dejavu
It comes out in your hand, and the ones round it come after it. The arch was bricked loose there. You could not have known that, and you did. # dejavu
Just inside lies a drum with its skin split. A name is painted round the rim, and you say it before the lamp reaches it. DUNSTAN. # dejavu
~ add_name(name_dunstan)
-> stair

// ----------------------------------------------------------------------------

= stair
Behind the arch a stair goes down through the rock, narrow, turning to the left. The air that comes up it is dry and still and smells of nothing at all. # bg:vault
At the bottom the vault opens out, long and low, with a barrel roof. Along both walls, from the floor to where the roof begins to curve, bones are stacked in rows. They are long bones with the ends outward, laid as carefully as a woodpile, and skulls are set in a line along the top of every stack.
Two thirds of the way down, a low arch crosses the vault. Beyond it, at the far end, is a table made of shields laid on trestles, and figures sitting along it. Behind them the end wall is brick, and in the middle of the brick is a niche, and in the niche is a skull with the ward-thread wound through it.
{ has_tag("sense_wards"): The pull you felt in the undercroft comes from that niche. Everything in the vault leans toward it. }
{ has_tag("cannot_hide"): Your boots ring on the last step, and the vault gives the sound back to you twice. Barrowkin never could come quietly into anywhere. }
{ fate_pip == "with": Pip stays on the bottom step. She is not frightened of bones, she says. There are bones in the fen all the time. She keeps close behind you all the same. }
-> hall

= hall
- (hall_opts)
* [Read the board by the stair]
    -> muster_roll ->
    -> hall_opts
+ [Walk down the vault toward the table]
    You go down the middle of the vault between the stacks, with the lamp held low.
    { roll("luck", 13):
        Near the low arch one stack has slumped over the years and spilled across the floor. In among the long bones lies a soldier's purse, the leather gone hard as horn. There are nine silver pennies in it, struck in the first year of the keep. It was his last pay, and nobody ever came down to spend it. # luck:good
        ~ fortune += 1
        -> found_purse
    - else:
        Your coat catches the end of a stack as you pass. A skull comes off the top and breaks on the flags, as loud as a dropped crock, and the vault sends the noise back to you twice. # luck:bad
        {
        - fate_corran == "with":
            Corran has stopped dead behind you. "You don't knock a man's head off on parade," he says, low. He walks the rest of the way on the far side of the floor.
            ~ shift(corran_trust, -1)
        - fate_ilse == "with":
            Ilse kneels and gathers the pieces into a small heap at the foot of the stack. When she gets up, she doesn't take the hand you hold out.
            ~ shift(ilse_trust, -1)
        - else:
            You crouch to gather up the pieces. A sharp edge of bone opens the ball of your thumb, and it bleeds more than a cut that small has any right to. # portrait:player:wounded
        }
    }
    -> the_rising

// Luck turns up a dead soldier's pay. Whether to take it is the Warden's choice.
= found_purse
* [Take the purse]
    You put it in your coat.
    ~ spoils = spoils + 1
    {
    - fate_corran == "with":
        Corran watches it go into your pocket. "That was a man's pay," he says, and leaves it there.
        ~ shift(corran_trust, -1)
    - fate_ilse == "with":
        Ilse sees you take it. She looks at the slumped stack for a moment, then goes on ahead of you.
    }
* [Leave it where it lies]
    You put the purse back among the bones, where he left it.
    {
    - fate_corran == "with":
        Corran gives you a short nod, the one a sergeant gives when a thing has been done properly.
        ~ shift(corran_trust, 1)
    - fate_ilse == "with":
        Ilse touches two fingers to the stack as she passes it.
        ~ shift(ilse_trust, 1)
    - fate_pip == "with":
        Pip had her eye on it. She watches you put it back, and after that she walks a little closer to you.
        ~ shift(pip_trust, 1)
    }
- -> the_rising

= muster_roll
A board hangs on a nail at the foot of the stair, painted black, with names on it in white. THE WATCH OF THE MERE GATE. Forty names in two columns, each one with a tick beside it. Somebody called the roll down here, at the end, and every man answered. # portrait:none
The last name is in a smaller hand than the rest, squeezed in under the others. DUNSTAN ORR, DRUMMER. AGED FOURTEEN YEARS.
~ add_name(name_dunstan)
{ fate_pip == "with":
    "Fourteen," Pip says, when you read it out. She counts on her fingers. "That's three more than me." She goes and looks at the stacks along the wall, at the height a boy of fourteen would be. She is trying to pick his out.
}
{ fate_corran == "with": Corran reads down both columns with his finger, slowly, a sergeant checking a roll. He stops at the drummer and doesn't say anything. }
{ fate_ilse == "with":
    { has_tag("ward_blind"):
        Ilse puts her hand flat on the board, over the names, and keeps it there for as long as it takes to say a short prayer.
    - else:
        Ilse writes DUNSTAN ORR on her slate, under nothing, and leaves it there.
    }
}
->->

// The garrison stands up.
= the_rising
Halfway down the vault, the stacks move. # portrait:bonewretch:calm
It starts at the top. A skull rolls down off a stack, and then the long bones under it slide out of the pile, and bones come together in the air, quickly and without any noise, finding each other. It happens all down both walls at once. When it is done there are soldiers standing along the vault on either side of you, two ranks deep. They are bone, in the shape of men, with rust on them where their buckles were.
They come to attention, all of them together. Heels, then hands, with a sound like a rack of staves knocked over.
They are facing you, as men face an officer at inspection.
~ learn(creatures_were_people)
{ fate_corran == "with": Beside you, Corran's heels have come together. He did not decide to do it. }
{ has_tag("hear_creatures"): Under the silence they are numbering off, one to forty down the line and back, and then names instead of numbers, and then numbers again. }
{ has_tag("speak_creatures"): You ask the nearest one what watch this is. Its jaw moves before the sound comes. "The last," it says. }
{ has_tag("keep_lore"): Your grandmother called them mutineers. You have seen mutineers hanged in the town, and none of them ever stood like this. }
{ has_tag("creature_kin") && has_tag("fighter"):
    -> bowed_head
}
{ has_tag("cannot_hide") && has_tag("hidden_paths"):
    -> one_of_their_own
}
-> court

// Hollowtouched Blade: one of them knows what you are, and offers itself.
= bowed_head
At the end of the near rank, a soldier with a sergeant's chain rusted onto his collarbone steps out of the line. He comes across the floor to you, and goes down on one knee, and bows his skull, and stays there.
{ fate_corran == "with": Behind you Corran swears and turns to face the wall. He can't watch you strike, and he can't watch you be the kind of thing they kneel to. }
* (struck_down) [Strike]
    You strike once. He comes apart on the floor into a heap of bones, no different from the stacks, and the rank closes up over the place he stood.
    ~ creatures_slain = creatures_slain + 1
    ~ shift_ward(-1)
    { fate_ilse == "with":
        Ilse looks at the heap and then at you. She does not write anything.
        ~ shift(ilse_trust, -1)
    }
* [Lower your blade]
    You lower the blade. He gets up, one joint at a time, and goes back to his place in the line and stands to attention again.
    { fate_corran == "with": When Corran turns round, he looks at the sergeant in the line for a long moment, and then at you, and keeps his thoughts to himself. }
- -> court

// Barrowkin Shadow: they cannot help seeing you, and they take you for one of theirs.
= one_of_their_own
An old soldier in the near rank turns his skull to look at you. He looks at your face, and your build, and at the way you stand. Half this garrison came down from the barrow hills. He takes you for one of his own.
He breaks step and jerks his head. Come.
Behind the stacks on the left, where nobody would look, there is a low doorway, bricked up from the inside with newer brick than the arch. Scratched in the wall beside it are tally marks, a great many of them, in rows. He lays his hand on the brick, and then on his chest, and shakes his head.
They dug a way out. Then they bricked it up again themselves, because going through it would have been deserting their post.
You know the passages under this keep better than anyone living. This one comes up under the old gatehouse. The brick would come out from this side in a minute.
He goes back to his rank.
-> court

// ----------------------------------------------------------------------------

= court
You go under the low arch. Its lintel is one long stone, cracked through the middle and holding. # portrait:none
There are seven at the table. At the head sits one bigger than the others, with the rags of an officer's sash across his ribs. He has no head. It is in the niche in the wall behind him. His right hand lies flat on a sheet of paper on the table, and next to the paper lies a sword in its scabbard.
When the voice comes, it comes from the niche. It is dry, and it carries without being loud.
"Hesk, Captain of the Watch of the Mere Gate. This court has sat since the wall went up. It sits until someone answers for an order. Nothing living goes past it to the seal until somebody has."
~ add_name(name_hesk)
{ fate_corran == "with":
    -> corran_called
}
-> warden_called

= corran_called
The empty eyes in the niche go past you. "You. Soldier. Stand forward."
Corran steps forward. His feet do it before the rest of him has agreed. Then he is standing to attention in front of the table, a big grey man in a coat with the badges cut off, and you can see in his face that he knows exactly what has just happened to him.
{ has_tag("distrusted"): He doesn't look at you. He expects you to say whatever gets you past them fastest. }
* [Let him answer]
    -> trial
* [Step in front of him and answer for yourself]
    -> shield
* {not has_tag("no_combat")} [Draw, and go for the seal]
    -> fight_court

= shield
You step between him and the table. "He came down here because I asked him to," you say. "I'm the Warden. Whatever you want answered, ask me."
{ corran_trust >= 1:
    Corran puts a hand on your shoulder and moves you aside, not roughly. "That's good of you," he says. "It's mine, though. I've carried it round long enough."
    ~ shift(corran_trust, 1)
    -> trial
}
Corran lets you. He steps back and stands with his eyes on the wall over the table, and his face closes up.
"Then answer for the Warden who sealed us," the voice says.
-> warden_trial

// ----------------------------------------------------------------------------

// Corran's trial. Whatever he has already told the Warden tonight, he tells the dead all of it.
= trial
"Name and post," says the voice.
"Corran Vey. Sergeant, Mere Gate, until last winter." He stops. "Deserter, since."
"You were given an order." It is not a question. "Say what it was."
{ fate_pip == "with":
    -> pip_at_trial
}
-> corran_speaks

= pip_at_trial
Corran looks round, and sees Pip, and something goes out of his face.
"Get the girl out of here," he says to you, low. "Please."
* (sent_up) [Send Pip up the stair]
    You tell her to go and wait at the top of the stair. She looks at you, and at Corran, and goes, slowly, kicking the bottom step on her way past. You hear her sit down somewhere above, out of sight.
    -> corran_speaks
* [Let her stay]
    You don't send her. Pip stays where she is. Corran looks at you a moment longer, and then he turns back to the table, because the court is waiting.
    -> corran_speaks

= corran_speaks
{ Learned ? corran_escort:
    He has told you this once already tonight. Now he tells it to them, standing to attention, and this time he leaves nothing out.
- else:
    He keeps his eyes on the wall over the table while he says it.
}
"Last winter the Reeve sent for me. There was a pilgrim to go down to the stone, and he wanted a soldier to walk her. It came with the Reeve's seal on it, and I was the sergeant, so I went."
"She was a fen woman, thin, in a blue shawl. Nell, her name was. I haven't said her name to anybody before now. I didn't think I had the right."
"She didn't fight. She asked me if her girl would be fed. She asked it on the causeway, and on the stair, and on every landing going down, and every time I told her yes. At the stone the Reeve's clerk took her arm, and she asked me once more, and I said yes, and I came back up on my own."
"In the morning I knew I'd do it again. If he sent for me, I'd go. So I went out of the gate before he could send."
"And before that," says the voice.
Corran's jaw works. "Sixteen. My first winter. I stood on the door of the stone room while a choir girl went in, and I held it shut behind her when they told me to." He breathes out. "That's all of it."
{ has_tag("sense_lie"): There is no lie anywhere in it. }
{ not (Learned ? corran_escort):
    ~ learn(corran_escort)
    ~ learn_secret("corran_confessed")
    ~ shift(corran_trust, 1)
}
{ fate_pip == "with" && not pip_at_trial.sent_up:
    -> heard_trial
}
-> after_confession

// Pip heard her mother's name in the court.
= heard_trial
Pip has not moved. She heard it all, the shawl and the name and the question her mother kept asking.
{ pip_trust < 1:
    -> heard_cold
}
She comes round behind you, so that you are between her and Corran, and takes a fistful of the back of your coat, and holds it. She doesn't cry. She looks at the back of Corran's head and does not stop looking.
~ shift(pip_trust, 1)
-> after_confession

// The truth from a court of the dead, with nobody she trusts beside her. She will run at dawn.
= heard_cold
Pip backs away from all of you, up the vault, between the two ranks of bone, until she reaches the stair. She sits down on the bottom step with her arms round her knees and stays there, watching you all from as far off as the vault allows.
-> after_confession

= after_confession
{ fate_pip == "dead" && door_outcome() == "listened":
    -> gate_was_nell
}
-> before_verdict

// Pip died at the gate. The thing that took her was the woman he walked down.
= gate_was_nell
You think of the thing at the gate, and the cheap tin ring on its hand. Corran saw it take Pip. He has never put a name to it.
* [Tell him whose it was]
    You tell him, there in front of the court. He hears you out at attention. When you have finished he shuts his eyes, and opens them again, and says, "Thank you, Warden," in a voice you have not heard him use before.
* [Let him go on not knowing]
    You say nothing. Whatever the court decides, he does not need to carry that as well tonight.
- -> before_verdict

= before_verdict
{ fate_ilse == "with":
    -> ilse_stands
}
-> verdict

// Ilse stands beside him, and at enough trust she tells the court what she did as well.
= ilse_stands
Ilse leaves your side and walks across the floor to stand next to Corran in front of the table. She does not look at him. # portrait:ilse:calm
{ ilse_trust >= 1 && not (Learned ? ilse_sang):
    { has_tag("ward_blind"):
        She lays her hand flat on her chest, then on her throat, and then she makes the sign for them and points down, through the floor, toward the stone.
        Corran is watching her hands. "Choir girl," he says slowly. "The other sister. The one who sang her in." Ilse nods once.
    - else:
        She writes and holds the slate up to the niche, so the court can read it, and then turns it round for you.
        MARIT WAS MY SISTER. THE LOT FELL ON ME AND SHE WENT IN MY PLACE. I SANG HER INTO THE STONE. HE HELD THE DOOR.
        Corran reads it over her shoulder. "That was you," he says. Ilse nods once.
    }
    ~ learn(last_renewal)
    ~ learn(ilse_sang)
    ~ add_name(name_marit)
    ~ shift(ilse_trust, 1)
- else:
    She stands beside him with her slate against her chest and writes nothing.
}
-> verdict

= verdict
"The court has heard him," the voice says. "Who speaks for him? Who speaks against?"
Every skull in both ranks turns toward you. You brought him down here.
* [Speak for him # check:presence:13]
    -> defended
* [Speak against him]
    -> accused
* {has_tag("barrow_tongue") && can_persuade()} [Answer in barrow-tongue, as his advocate]
    -> advocate

= defended
"He obeyed an order he should have refused," you say. "So has every soldier who ever lived, except the forty in this vault. He knew it was wrong by the morning, and he walked away, and he has carried it every day since. He came down here knowing you would ask, and he told you all of it. Let him go up and do better with what's left."
{ roll_tag("presence", 13, "persuade"):
    The seven at the table lean together. There is a sound like dry leaves. Then the officer's hand taps the paper, once.
    "He may go up," the voice says. "Stand a better watch, Sergeant."
    Corran doesn't move until you touch his arm. Then he steps back beside you, and you hear him let out a breath that he must have been holding since the arch.
    ~ shift(corran_trust, 2)
- else:
    Halfway through, you hear your voice go thin. It sounds like a Warden asking a favour, and the table hears that as well.
    The seven lean together for a long time. When the officer's hand comes down on the paper, it comes down slowly.
    "He may go up," the voice says. "For what he told us. The Warden's speech we could have done without."
    Corran steps back beside you. He heard how near it came, and he doesn't look at you.
    { difficulty == "black":
        All the way back up the vault he keeps a pace further off than he did coming down.
    - else:
        ~ shift(corran_trust, 1)
    }
}
{ heard_trial && not heard_cold: Pip lets go of your coat. }
-> after_court

= accused
"He walked a woman down to the stone and lied to her the whole way," you say. "Then he ran, and left her girl to the village. You're soldiers. You know what that is. Judge it."
Corran does not flinch. He stands at attention and hears it.
The seven lean together. When the voice comes again it is very quiet.
"He obeyed when we would not. He will stand watch with us until the watch is relieved."
Corran nods. "That's fair," he says, to the table, not to you. "I'll stand it."
~ shift(corran_trust, -2)
* [Let him stand it]
    -> kept_watch
* [Order him back up the stair with you]
    -> ordered_up

// He stays below with the garrison. He chose it, and the Warden let him.
= kept_watch
You say nothing. Corran turns about on his heel and walks down the line to the end of the rear rank, next to the place where a drummer would stand. He takes his hat off and holds it under his arm. The bones on either side of him do not move.
~ set_fate("corran", "left")
-> after_court

// He comes up because he was given an order. That is the thing he was afraid of.
= ordered_up
"Sergeant," you say. "You're needed at the stone. Fall in behind me."
He has turned before you have finished. He falls in behind you and stands there, eyes front, waiting for the next thing he will be told to do.
"Warden," the voice says from the niche. It sounds tired. "As you like."
~ shift(corran_trust, -1)
-> after_court

// Barrowkin Speaker: the court's own law-speech, spoken back to it. It is the only way past for a Warden who cannot fight.
= advocate
You answer in barrow-tongue, the old law-speech your people use when they go down under the hills on feast days to settle things with the dead. The court has not heard it spoken by the living in two hundred years. The seven at the table go very still.
{ trial:
    You do not argue that Corran is innocent. You argue that this court cannot judge him for obeying, because every man in it was given an order and refused it, and none of them can say what it cost to obey, only what it cost not to. A court of men who said no can judge a man who said no. It cannot judge one who said yes. It can only pity him.
- else:
    Instead of answering for the Warden who walled them in, you stand up as advocate for the watch itself, and plead their case to their own court: that they were given an order, that they refused it, and that two hundred years of standing guard over a stone they would not feed is a sentence already served.
}
The seven lean together for a long time.
Then the officer's hand comes up off the paper. He lifts the sheet and holds it up toward the niche, and the voice reads it aloud, every word, flat and slow. Then it calls the roll of the men who refused, beginning with the sergeant who carried the order back to the Warden with their answer written on it. Wat Ivory. Forty names, and every one answers.
~ add_name(name_wat)
{ trial:
    "He may go up," the voice says. "We were not asked to pity anyone, and we find we can."
    ~ shift(corran_trust, 2)
}
-> after_court

// ----------------------------------------------------------------------------

// With no soldier to try, the court tries the Warden, whose office gave the order.
= warden_called
The empty eyes in the niche find you. "Warden. Your office sealed this vault. Answer for it."
* [Answer for it]
    -> warden_trial
* {not has_tag("no_combat")} [Draw, and go for the seal]
    -> fight_court

= warden_trial
"I don't know what you were told to do," you say. "I know you didn't do it, and a Warden walled you in for it, and the keep has stood on that ever since."
"Then answer this," the voice says. "Was he right?"
* ["No. He was wrong, and you were right to refuse." # check:presence:13]
    "He was wrong," you say. "You were right."
    { roll_tag("presence", 13, "speak_creatures"):
        The seven do not move. Along the walls, the ranks stand a little straighter.
        "Two hundred years," says the voice, "and nobody has come down here to say that."
        -> sword_offered ->
        { fate_ilse == "with":
            Ilse's chalk moves, and stops. She looks at you for a while.
            ~ shift(ilse_trust, 1)
        }
    - else:
        It comes out too quickly. You can hear how it sounds, a Warden's apology in a Warden's coat, with the seal still in the wall behind the table.
        "Every Warden had words," the voice says. "The one who sealed us had a great many."
        The nearest man in the rank reaches out and takes you by the wrist. His grip is cold and very hard, and he holds on until the voice tells him to let go. Four white marks stay on your skin for an hour after. # portrait:player:wounded
        { fate_ilse == "with": Ilse's chalk stays where it is. }
    }
* ["It kept the keep standing for two hundred years."]
    "It held the stone," you say. "The keep is still here. So is the village."
    "So it is," the voice says. "Stand aside," it tells the ranks.
* {has_tag("barrow_tongue") && can_persuade()} [Answer in barrow-tongue, as advocate for the watch]
    -> advocate
- -> after_court

// The court hands the Warden its captain's sword.
= sword_offered
At the head of the table the officer's hand leaves the paper. It finds the sword beside it and pushes it across the boards toward you, a hand's width, and lies still.
->->

// The Warden fights through to the seal. They break, and stand up again, but it is enough.
= fight_court
{ has_tag("fighter"):
    You go for the table with your blade out.
- else:
    You go for the table with the poker from the undercroft, which is what you have.
}
{ fate_corran == "with":
    Corran comes with you, the boat hook low. Whatever else he is, he does not let you go in alone.
    ~ shift(corran_trust, 1)
}
The ranks close in front of the table. They are slow, but there are a great many of them.
{ roll_tag("might", 13, "fighter"):
    { has_tag("fighter"):
        You go through them as you were trained to, and they come apart under the blade, and the floor is covered in bones before you reach the trestles.
    - else:
        You break a way through with your shoulder and the poker, and they fall back in pieces, and you are at the trestles.
    }
- else:
    They close round you. Something strikes your ribs and something else your arm, and by the time you have broken through to the trestles you can barely lift the poker. # portrait:player:wounded
}
~ creatures_slain = creatures_slain + 1
~ shift_ward(-1)
{ cls == "mender":
    ~ blood_spilled = true
}
{ has_tag("bloodoath"): You feel the mending go out of your hands. There is no blood in a skeleton, and the old rule does not care. You will not be bringing anyone back now. }
{ fate_ilse == "with":
    Ilse has stayed under the arch. She watches the bones on the floor start to pull themselves back together, and keeps her chalk in her pocket.
    ~ shift(ilse_trust, -1)
}
"Enough," the voice says from the niche, and the ranks fall back to the walls.
-> after_court

// ----------------------------------------------------------------------------

= after_court
The ranks along the walls stand easy.{ not advocate: At the table the officer lifts his hand off the paper and lays it flat beside it.} # portrait:none
{ fate_pip == "with" && not heard_trial && warden_knows_nell():
    -> pips_question
}
-> seal

// Pip asks, now that the Warden knows where Nell went.
= pips_question
{ pip_at_trial.sent_up:
    Pip comes back down the stair when it is quiet. She looks at Corran's face, and then at yours, and she is not a stupid child.
    "It was about Mum," she says. "Wasn't it. What he said."
- else:
    Pip is walking along the rank, looking up into the skulls.
    "They stood up for us," she says. "They were people. Same as the ones on the causeway." She turns round. "Mum went on pilgrimage. Is she one of them now? You know. I can see you know."
}
* [Tell her the truth]
    -> told
* (vault_lie) ["She's somewhere warm, Pip."]
    "She's somewhere warm," you say. "She went on, that's all."
    Pip looks at you, and then along the line of bone soldiers standing to attention in the dark. Then she nods.
    -> seal
* (corran_says_it) {Learned ? corran_escort && fate_corran == "with"} [Look at Corran]
    Corran sees you look at him. He comes over and crouches down in front of Pip, so that she is the taller one.
    { pip_at_trial.sent_up:
        He tells her what he told the court. He tells it worse the second time, and slower, and he does not leave out the name.
    - else:
        He tells her. He walked her mum down to the stone last winter, on the Reeve's say-so, and he told her the whole way down that her girl would be fed.
    }
    Pip listens to the end. Then she says, "You said yes. Every time." He says he did. She walks away from him and comes and stands next to you, and stays there.
    ~ shift(corran_trust, 1)
    ~ shift(pip_trust, 1)
    -> seal

= told
"She went down to the stone last winter," you say. "She didn't come back up. The ones who go down come back up wrong, after. Not like these. They come up the causeway on bell nights. I think she's one of them."
{ pip_trust < 1:
    -> told_cold
}
Pip stands very still between the two ranks. Then she comes and leans against you, and you put your hand on her back, and the garrison stands to attention over the two of you and does not look.
"She'd hate being cold," Pip says at last, into your coat. "She always hated being cold."
~ shift(pip_trust, 2)
-> seal

// The truth from someone she does not trust. She will run at dawn.
= told_cold
Pip stares at you. Then she goes and sits on the bottom step of the stair, with her back to all of you, and stays there until you leave.
-> seal

// ----------------------------------------------------------------------------

// The order on the table, and the seal behind it.
= seal
{ advocate:
    You take the order from the table. You have heard it read.
- else:
    You take the paper from beside the officer's hand.
}
It is in a clerk's hand, plain and large, meant to be read aloud on a parade ground. # bg:vault
BY ORDER OF THE WARDEN. CAPTAIN HESK WILL TAKE THE WATCH INTO THE DROWNED WAY AND HOLD THE FISHER HOUSEHOLDS THERE, ANNIS CRANE'S HOUSE AND THE REST, UNTIL THE WATER IS LET IN. THE STONE WILL BE BOUND BY THEIR GIVING.
Under it, in another hand, heavier: WE WOULD NOT. HESK.
And under that, in the clerk's hand again: FOR REFUSING, THE WATCH WILL KEEP THE VAULT. SEALED BY WARDEN URE, IN THE FIRST YEAR OF THE KEEP.
~ learn(founders_pact)
~ learn(walled_garrison)
~ add_name(name_annis)
They would not drown the fisher families, so the founders found somebody else to do it, and walled these men in for refusing, and made a ward out of that as well.
{ fate_corran == "with": Corran reads it over your shoulder. "Mutineers," he says, very quietly. "Thirty years I told new boys they were mutineers." }
{ has_tag("ancestral_guilt"):
    -> ure
}
-> after_order

// Keepborn: the Warden who walled them in was family.
= ure
Ure. Your grandmother's name, and her grandmother's. The story she told you at supper was about this paper.
{ fate_ilse == "with": Ilse is watching you read it. }
* [Read the last line aloud, to the court]
    "Sealed by Warden Ure," you read, to the niche and the ranks. "He was my family. I'm sorry for it."
    { fate_ilse == "with":
        Ilse comes and stands at your shoulder until you have finished.
        ~ shift(ilse_trust, 1)
    }
* [Fold the paper so the name doesn't show]
    You fold the bottom of the sheet under, so the last line is hidden, and put it back on the table that way.
    { fate_ilse == "with":
        Ilse sees you do it. She reaches past you, unfolds it, and smooths it flat, and walks away.
        ~ shift(ilse_trust, -2)
    }
* [Put it back as it was]
    You lay it back on the table under the captain's hand.
- -> after_order

= after_order
{ has_tag("barrow_tongue") && has_tag("read_wards"):
    -> burial_wards
}
-> sword

// Barrowkin Rite: the burial wards round the niche, in barrow script.
= burial_wards
Round the niche, too small for anyone else to notice, the brick is cut with burial wards in barrow script. Your people cut the same marks over every grave under the hills. These were cut by someone in a hurry, with a knife, by bad light.
HERE THE WATCH OF IVO HESK, CAPTAIN, KEEPS THE VAULT. HIS LAST ORDER TO US: SIT DOWN, LADS. WE HAVE SAID NO, AND THAT IS THE LAST ORDER I WILL GIVE.
Under it, smaller: GIL SAYER CUT THIS. LAST OF THE WATCH.
~ add_name(name_gil)
You read it twice, aloud, as your people read the dead, and say the captain's whole name to the niche. The skull does not move. The thread through it tightens, very slightly.
-> sword

// The captain's sword.
= sword
The captain's sword lies on the table beside his hand, in a scabbard gone green at the throat. The hilt is wound in silver wire, and the wire is still bright.
* [Take the sword]
    { sword_offered:
        You lift it off the table. The captain's hand stays open where it left the sword. Along both walls the ranks watch you buckle it on, the way soldiers watch a new officer take up the colours.
        ~ spoils = spoils + 1
    - else:
        You lift it off the table. Nothing at the table stops you. Every skull in both ranks watches you do it.
        ~ spoils = spoils + 1
        ~ shift_ward(-1)
        {
        - fate_corran == "with":
            "That's an officer's sword," Corran says. "You don't take an officer's sword unless you've beaten him." He looks at the ranks. "They know that, even if you don't."
            ~ shift(corran_trust, -1)
        - fate_ilse == "with":
            Ilse watches you buckle it on. She turns her slate to her chest and keeps it there.
            ~ shift(ilse_trust, -1)
        - fate_pip == "with":
            Pip looks at the sword and then at you. "You said not to take off dead people," she says. You never said that. She keeps a step further off from then on.
            ~ shift(pip_trust, -1)
        }
    }
* [Leave it where it lies]
    You leave it beside his hand.
- -> seal_knot

// Captain Hesk's Seal.
= seal_knot
The anchor is the niche. The ward-thread comes up out of the floor, goes in through the brick and through the skull and out again, and down into the floor on the far side toward the stone. Where it winds through the skull, it has worn thin as a hair.
{ has_tag("sense_wards"): The skull is what holds it. Their captain is still in the wall, so the watch is still on duty, and while the watch is on duty, the thread stays tight. }
{ has_tag("ward_blind") && fate_ilse == "with": Ilse points at the niche, then at the ranks, and makes the sign for them. }
-> voices_on_the_seal ->
* [Take the skull up to the stone]
    -> take_skull
* [Break the seal and let them lie down]
    -> break_seal

// Everyone with you has a view on the seal, and says it once.
= voices_on_the_seal
{has_company(): You tell them what the ledger says.|The ledger is plain about it.} Take the skull out and the thread comes with it, and whatever it holds can be carried up and knotted into the stone. Break the seal, and the watch is over, and the ward loses whatever their standing gave it.
{ fate_pip == "with":
    { heard_cold || told_cold:
        Pip speaks from the stair, without getting up. "Let them sit down. Their captain said."
    - else:
        "Let them sit down," Pip says. "Their captain said. You read it out."
    }
}
{
- fate_corran == "with":
    Corran is looking at the ranks. "Take a man's captain and his men go with him," he says. "They'd follow that skull up the stair. They'd follow it into the stone." He rubs his face. "Whether they'd rather sit down, you'd have to ask them. Not me. I'm the last man to ask about orders."
- kept_watch:
    At the end of the rear rank, Corran stands at attention with his hat under his arm and says nothing. He is on watch.
}
{ fate_ilse == "with":
    {
    - has_tag("ward_blind"):
        Ilse makes the sign for them, and then opens her hand slowly, palm down, toward the floor. Let them lie.
    - ilse_trust >= 1:
        Ilse writes: THEY SAID NO ONCE. NOBODY HAS LET THEM STOP SAYING IT.
    - else:
        Ilse writes: THEY ARE STILL ON DUTY. ASK THEM, NOT US.
    }
}
{ fate_pip != "with" && fate_corran != "with" && fate_ilse != "with":
    There is no one to ask. The ranks stand along the walls, waiting, as they have been waiting since before the keep had a name.
}
->->

= take_skull
You take hold of the skull with both hands and draw it out of the niche. The thread comes with it, and you knot it fresh round the jaw and the brow as the ledger says to, tight and doubled. It holds. It pulls toward the stone harder than anything you have felt tonight.
At the table, the captain's body stands up. Along the walls, every man turns to face you, and there is the sound of heels coming together. The watch has its captain back, and it will go where he goes.
~ shift_ward(2)
{ kept_watch: Corran turns with the rest, at the end of the rear rank. He is one of the watch now. Where it goes, he goes. }
{ fate_pip == "with" && not heard_cold && not told_cold: Pip watches them line up behind you. "They're coming with us," she says. She doesn't sound sure whether that is good. }
-> the_fall

= break_seal
You take the skull out of the niche and pull the thread loose from it, turn by turn, until it hangs free. Then you set the skull down on the table in front of the captain's body, where his hand can reach it.
The hand comes up and rests on it.
Along the walls the ranks sit down, all at once and gratefully, men at the end of a long march. Once they are down they settle, and then they are stacks of bones again, and then they are less than that. As each one goes, the voice in the niche says his name, the last roll call. Wat Ivory. Bryn Achard. Dunstan Orr, drummer. It goes on until it has said all forty.
~ add_name(name_wat)
~ add_name(name_bryn)
~ add_name(name_dunstan)
~ learn(walled_garrison)
You knot the thread across the empty niche. It holds, but there is less in it.
~ shift_ward(-2)
{ kept_watch: At the end of the rear rank, well down the vault from the court, Corran is the only one left standing. He stays at attention until the roll is finished, and then he sits down on the floor among them with his back to the wall. You leave him a lamp. }
{ fate_ilse == "with": Ilse stands with her head bowed until the last name is said. }
-> the_fall

// ----------------------------------------------------------------------------

// With the seal out of it, the end wall comes down.
= the_fall
Then the wall behind the niche moves.
With the seal gone, the brick has nothing holding it up. Mortar comes down in a fine stream, then a brick, then a run of them, and the roof over the court groans along its whole length. The court end of the vault is coming in.
{ has_tag("stoneskin") && has_tag("force"):
    -> lintel
}
{ one_of_their_own:
    -> side_door
}
"Out," you shout, "under the arch," and everyone goes.
{ roll("nerve", 13):
    You are last under the arch, and the roof over the court comes down behind your heels with a noise that you feel in your teeth. Dust rolls down the vault after you and settles. The ranks along the walls stand clear of it{kept_watch:, and so does the end of the rear rank, where Corran is}.
- else:
    You are last under the arch, and not quick enough. A brick out of the roof takes you across the shoulder and puts you on your knees, and hands drag you the last yard as the court comes down. # portrait:player:wounded
    { has_tag("frail"): For a while afterwards you cannot lift that arm above your waist. }
}
-> stair_top

// Barrowkin Blade: hold the lintel while the rest get out.
= lintel
The long stone over the arch cracks the rest of the way through and starts to come down.
You get under it. You put your back to the stone and your hands on your knees, and it settles onto you, and you hold it.
Everyone goes under you and out. { take_skull: The watch goes too, two by two, the captain's body at the head with your knot pulling at its chest.}{ fate_corran == "with": Corran is the last of the living. He stops beside you and you tell him to go, and he goes. }
{ take_skull:
    The captain is last of all. As he passes he stops under the lintel, and turns, and his hand comes up to where his brow ought to be.
- else:
    Through the dust you see the captain's body at the table, the last thing standing in the court. It turns toward the arch, and its hand comes up to where its brow ought to be. Then it sits down at the table, where it has always sat.
}
You step out. The lintel comes down where you were, and the court with it. Your shoulders ache for the rest of the night.
-> stair_top

// Barrowkin Shadow: the way the watch dug and would not use.
= side_door
"This way," you say, and take them behind the stacks to the doorway the old soldier showed you.
The newer brick comes out in a minute, as you knew it would. Behind it the passage runs up through the rock, low and rough, dug with bayonets and bare hands. You get everyone into it before the court comes down.{ take_skull: The watch comes after you, the captain at their head, stooping under the roof.}
It comes up where you said it would, under the floor of the old gatehouse, among Corran's things.
-> stair_top

// ----------------------------------------------------------------------------

// The top of the stair, and the one quiet moment of the night.
= stair_top
{ side_door:
    You sit down on Corran's bedroll in the gatehouse, because your legs want you to. Grey light is coming in at the arrow slits. # bg:gatehouse # portrait:none
- else:
    At the top of the stair you sit down on the peat, because your legs want you to. Grey light is coming in through the grating at the end of the undercroft. # bg:undercroft # portrait:none
}
{ kept_watch:
    { break_seal:
        Down in the dark behind you there is a light. Corran has kept the lamp you left him, and it does not move.
    - else:
        Corran came up with the watch. He stands in the rank with the rest of them and does not look your way.
    }
}
{ fate_pip == "with" || fate_corran == "with" || fate_ilse == "with":
    -> rest_choice
}
-> daylight

= rest_choice
* {fate_pip == "with"} [Sit with Pip]
    -> quiet_pip_stair
* {fate_corran == "with"} [Sit with Corran]
    -> quiet_corran_stair
* {fate_ilse == "with"} [Sit with Ilse]
    -> quiet_ilse_stair
* [Sit on your own and get your breath]
    You sit with your head against the wall and your eyes shut and let the ache go through you. When you open them the others are standing, waiting for you.
    -> daylight

= quiet_pip_stair
{
- heard_cold || told_cold:
    Pip sits a long way off with her back to you, eating one of Aldous's apples down to the pips, and the pips as well. When you say her name, she keeps chewing.
- heard_trial || told:
    Pip sits down against your side.
    "He said her name," she says. "Nell. Nobody's said it since she went. Not even me." She thinks about it. "I'm going to say it more."
- pips_question.vault_lie:
    "Somewhere warm," Pip says. She looks back at the stair. "Like the drummer?"
    You don't answer. She leans on you anyway, and is asleep in a minute, with an apple in her hand.
- pips_question.corran_says_it:
    Pip sits down next to you, on the side away from Corran. "He didn't have to tell me," she says to her knees. After a while she adds, "He's still a liar. Saying yes all the way down." Then, smaller: "Mum would've wanted someone to say yes."
- else:
    Pip asks if the drummer was any good. You say you expect so, if they made him drummer at fourteen. She drums on her knees with two fingers, very fast, until she gets it wrong and stops.
}
-> daylight

= quiet_corran_stair
{ not ordered_up: Corran sits down heavily, with his back to the wall and his boat hook across his knees. }
{
- ordered_up:
    Corran doesn't sit by you. He sits a little way off, where a man sits when there is an officer in the room. "You gave me an order down there," he says, "and I came." He turns his hat round in his hands. "I'd have come for anyone."
- defended || (advocate && trial):
    "I used to stand new boys in front of that arch," he says. "I'd tell them the story and leave them there a while, so it sank in." He shakes his head. "I never once asked what the order was."
    After a while he says, "Thank you, Warden." He says it to the floor, and then he looks up and says it again.
- shield:
    "You stood in front of me," he says. "Down there." He doesn't say anything else for a long time, and then only, "I owe you that one."
- fight_court:
    "You didn't let them ask," he says. He isn't sure whether to thank you, and neither are you.
- else:
    He tells you about the sergeant who first brought him down to the bricked arch, at sixteen, and how he stood there for an hour after the man had gone up again, because nobody had told him he could leave.
}
{ ordered_up:
    When you get up, he gets up too, and waits to be told where to go.
- else:
    He gets up first, and gives you a hand up.
}
-> daylight

= quiet_ilse_stair
Ilse sits upright on the peat with her slate in her lap.
{
- ilse_stands && (Learned ? ilse_sang):
    { has_tag("ward_blind"):
        She takes your hand and puts it on her throat, and then on your own chest, and leaves it there. You think she means that you know now. You think she is glad.
    - else:
        She writes: I HAVE NOT TOLD ANYONE IN THIRTY-ONE YEARS. Then she rubs it out and writes: IT WAS EASIER IN FRONT OF THEM.
    }
- break_seal:
    { has_tag("ward_blind"):
        She makes the sign for them, and then lays both hands flat on her knees, palms down. Resting.
    - else:
        She writes the drummer's name, and the sergeant's, and then all the others she can remember from the roll call, small, until the slate is full.
    }
- take_skull:
    { has_tag("ward_blind"):
        She looks across at the watch, standing in the grey light, for a long time. Then she makes the sign for them and sits up straight with her chin raised, like a sentry.
    - else:
        She looks across at the watch, standing in the grey light. She writes nothing for a long time, and then only: STILL ON DUTY.
    }
- has_tag("ward_blind"):
    She takes your hand and turns it palm up, and with one finger she draws the sign for wait. Then she folds your fingers over it.
- else:
    She writes: THE CHOIR SANG AT THE WALLING. WE HAD A HYMN FOR IT. She reads it back to herself, and wipes the slate clean with her sleeve.
}
-> daylight

= daylight
{ side_door:
    The sun is up over the mere. It comes in at the gatehouse door and lies across Corran's cold hearth.
- else:
    The sun is up over the mere. It comes in level through the grating and lies across the undercroft floor in bars.
}
{
- take_skull && side_door:
    Behind you in the passage there is the sound of forty men coming up in step. The watch climbs out through the gatehouse floor into daylight for the first time in two hundred years, and forms up in two ranks under the gate arch, and waits for you to lead it to the stone.
- take_skull:
    Behind you on the stair there is the sound of forty men coming up in step. The watch comes up out of the vault into daylight for the first time in two hundred years, and forms up along the undercroft wall in two ranks, and waits for you to lead it to the stone.
- side_door:
    Behind you the passage is quiet, and the dust in it has settled.
- else:
    Below you the vault is quiet, and the dust on the stair has settled.
}
-> dawn

// ----------------------------------------------------------------------------

// Facts from the vault that the next act reads.

// What the Warden said about Corran at the bone court: "defended", "accused", or "none".
=== function corran_verdict() ===
{
- vault.defended || (vault.advocate && vault.trial):
    ~ return "defended"
- vault.accused:
    ~ return "accused"
- else:
    ~ return "none"
}

// What became of Hesk's seal: "taken" (the watch follows the skull), "broken", or "none".
=== function garrison_seal() ===
{
- vault.take_skull:
    ~ return "taken"
- vault.break_seal:
    ~ return "broken"
- else:
    ~ return "none"
}

// The watch stands between the Warden and the Reeve's men at the tithe cart.
=== function garrison_guards() ===
~ return vault.take_skull > 0
