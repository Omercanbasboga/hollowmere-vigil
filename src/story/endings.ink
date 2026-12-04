// The twelve endings. The resolver picks one from the state; each text then reads the same state.
// The last line of every ending carries its id, which is how the game knows the run is over.

=== ending ===
~ temp e = resolve_ending()
{ e:
- "ending_12":
    -> end_waking
- "ending_10":
    -> end_tithed
- "ending_08":
    -> end_naming
- "ending_07":
    -> end_homecoming
- "ending_11":
    -> end_lullaby
- "ending_06":
    -> end_among_the_lost
- "ending_03":
    -> end_hymn
- "ending_04":
    -> end_last_watch
- "ending_02":
    -> end_second_reeve
- "ending_05":
    -> end_vigil
- "ending_09":
    -> end_exodus
- else:
    -> end_dawn
}

// ----------------------------------------------------------------------------

=== end_waking ===
It comes back all at once, and in no order. # bg:wardstone # portrait:player:calm
The bell, rung more times than you can count. Tam's boots, laced to the top. A rope on your wrists and Corran saying he was sorry. Pip in the water at the gate, and Pip at the edge of this pool, and Pip grown, at the well, with a child on her hip. Ilse's voice. The Nail in your hands, and the Nail driven home behind you. Every vigil you have kept on this causeway, and every time the stone kept what it wanted of you and sent the rest back up the stair, to wake in the tower with a letter and a ledger and nothing else.
You start to say the names. The ones in the pool first, all of them, because you know them all now. Then the fisher families, and the choir, and the forty of the watch. Then the Wardens, from the far end of the gallery to the near one, Ure first and Aldous last. Then your own, once for every time it was cut on the chapel wall.
The stone hears all of it. When you stop, there is nothing left inside it that it has not given back.
It is a stone. The crack runs up it, and nothing comes out of the crack, and nothing goes in.
In the pool the risen lie down in the water one at a time. The moths come off the stair in a grey cloud and go up past you, up through the keep and out into the morning, and they do not come back.
{ fate_corran == "with" || fate_ilse == "with" || fate_pip == "with":
    You go up the stair. {fate_corran == "with":Corran is waiting at the top with the boat hook.} {fate_ilse == "with":Ilse has her slate out, and for once she has not written anything on it.} {fate_pip == "with":Pip asks what happened, and you tell her you will explain when you understand it.}
}
In the morning you walk down the causeway with your hands in your pockets. The mere is flat and grey. It is not waiting for anything.
At the well somebody calls you by your name, and you turn round. # ending:ending_12
-> END

// ----------------------------------------------------------------------------

=== end_tithed ===
They take you down the stair at a walk, Corran on one side and the Reeve's man on the other, and none of them hurries. # bg:wardstone # portrait:none
At the stone the Reeve reads the old words out of the ledger with his finger under each line. Before the end Corran unties your hands. It seems to matter to him. He does not look at you while he does it.
The ward holds. A Warden is worth a lifetime to the stone, as Aldous wrote, and no lot is drawn on the causeway that winter, or the next, or for a long while after that.
Corran gets his pardon in writing, under the Reeve's seal. He carries it inside his coat. In the spring somebody sees him on the fen road walking north, and nobody on the causeway sees him again.
{ fate_pip == "with" || fate_pip == "village" || fate_pip == "ran":
    Pip does not go home. She goes up to the keep, where nobody stops her, and into the chapel of names. Under Aldous on the Wardens' row there is a name freshly cut, with the stone dust still in the letters. She cannot read it. She makes Agathe climb the causeway and read it to her twice, and after that she says it every night before she sleeps, so that somebody does.
}
{ fate_ilse == "with":
    Ilse goes back to the choir-house in the village. On the first bell night of the winter she climbs to the chapel with a stub of chalk and goes over the letters of your name until they are white.
}
The Reeve keeps the keep's ledger now. He writes in it once a week, the depth of the mere and the state of the seals.
On the chapel wall a new moth sits on your name with its wings folded. Some winter, when the ward thins again, the bell under the mere will ring, and somebody will wake in the tower with a letter and a ledger and no memory of having stood there before. # ending:ending_10
-> END

// ----------------------------------------------------------------------------

=== end_naming ===
You say the names in a plain voice, one after another, starting with the first one you learned on this vigil. # bg:wardstone # portrait:player:calm
{ NamesHeard ? name_oswy: Oswy Tarn, fisher, who went down in the year of the long ice. }{ NamesHeard ? name_jory: Jory, Agathe's brother. }{ NamesHeard ? name_annis: Annis Crane and her house. }{ NamesHeard ? name_marit: Marit of the Choir. }{ NamesHeard ? name_hesk: Hesk, captain of the watch. }
{ NamesHeard ? name_nell: When you say Nell, the one with the tin ring stops humming. }
Each name goes into the crack and stays there. In the pool, each of the risen turns round when it hears its own, and lies down in the water, and does not get up again.
When you run out of the names you know, the stone gives you more, and you say those too. It takes the whole morning. By noon the pool is still, and the crack has closed over its own words, and the stone is made of names instead of lives.
It takes yours last. You feel it go, and then you cannot say what it was.
You remember everyone else. Every pilgrim on the Reeve's page, every Warden in the gallery, every fisher on the plaque. You can stand at the well and tell any family on the causeway who they lost, and when, and what that person liked for supper.
{
- fate_pip == "with":
    Pip tells you your name every morning, and tests you on it at supper, and laughs when you get it wrong, which is every time.
- fate_ilse == "with":
    Ilse writes your name on her slate every morning and props it against the bread. You read it, and it is a word.
- fate_corran == "with":
    Corran calls you Warden. You answer to it. It does well enough.
- else:
    The village calls you Warden, and you answer to it.
}
When strangers on the causeway ask your name, you have to think about it, and then you give them somebody else's. # ending:ending_08
-> END

// ----------------------------------------------------------------------------

=== end_homecoming ===
The crack opens to the top, and the risen come up out of the pool and past you up the stair. You stand aside for them. # bg:causeway # portrait:none
They do not hurry, and they do not look at you. Out on the mere they are coming up too, all along the causeway in the early light, wading out of the shallows onto the stones. Down in the village somebody sees them and shouts, and doors bang shut one after another all the way down the street.
They do not try the doors. They know where they are going, and they know their names. Each of them walks to a door, and sits down on the step outside it, and waits.
{ NamesHeard ? name_jory:
    A boy of about twelve sits down on the step of the last hut before the reeds. After a while Agathe opens her door to look. She lowers herself onto the step beside him with her knees cracking, and says, "Jory."
}
{ NamesHeard ? name_coll:
    Coll Marrow sits on the Marrows' step with his boots off. His sister brings him out a cup he cannot drink, and sits with him anyway.
}
{ NamesHeard ? name_annis:
    At the fen landing Annis Crane sits on the wall with the fisher families round her, two hundred years late, looking out at the water where the boats used to come in.
}
{ NamesHeard ? name_edric && fate_reeve != "dead":
    A young man sits on the Reeve's step. Odo Harl opens the door in his good coat and stands there. Then he sits down on the step next to his son with his hands between his knees.
}
{ NamesHeard ? name_nell:
    At the fen end a thin woman sits on the step of an empty house with a tin ring on her hand. { fate_pip == "with" || fate_pip == "village" || fate_pip == "ran": Pip comes running the length of the causeway and sits down beside her, close, not touching. | Nobody comes to that door. }
}
By noon most of the doors are open. People sit on their own steps beside the ones who came home, and nobody touches them. They talk about the weather and the price of eels and who has married whom.
By dark the risen have gone back down into the mere, one at a time, without being asked. They do not come up again.
The village does not get over it, and does not try to. In the keep's ledger, under Aldous's last entry, somebody writes a list of names in a careful hand, and after every name the same word: home. # ending:ending_07
-> END

// ----------------------------------------------------------------------------

=== end_lullaby ===
The crack opens to the top, and the risen come up out of the pool past you and up the stair. You do not know their names. # bg:wardstone # portrait:none
Neither do they. They go up through the keep and out onto the causeway, cold and lost, and the village sees them coming and bars its doors. It is a long, frightened day at the foot of the causeway. When it is over there will be a few doors that do not open again, and some names for the ledger.
In the stone room Pip goes to the edge of the pool. She does not know any of their names either. She knows one song. # portrait:pip:calm
She sings it. Hush now, eel. The reed's your roof, the mud's your bed. Hush now, I'm coming. She gets the middle wrong and goes back and gets it right.
On the stair, one of them stops.
It comes back down with the water running off it, one step at a time, and by the time it reaches the bottom it is a thin fen woman in a wet dress, with a tin ring on her hand, looking round for somebody. Then she sees who it is, and stops looking.
Nell sits down on the bottom stair. Pip climbs into her lap, eleven years old and much too big for it, and neither of them minds.
{ fate_corran == "with": Corran goes up the stair and sits at the top of it with his back to them, keeping the door. }
{ fate_ilse == "with": Ilse sits on the far side of the pool with her slate in her lap and does not write on it. }
You go up and leave them to it.
They sit there all that day and all that night. Pip tells her everything that has happened since midwinter, and when she runs out of things to say, Nell hums. When the sun comes up the next morning, there is water and weed on the bottom stair, and the ring is in Pip's hand.
Pip wears it on a string round her neck after that, and never takes it off. # ending:ending_11
-> END

// ----------------------------------------------------------------------------

=== end_among_the_lost ===
The crack opens to the top, and in the pool the risen turn round, all of them together, and look at you. # bg:wardstone # portrait:none
They do not come past you. They wait.
You have heard them since the winter you went through the ice. Last night they were all talking at once, to nobody. Now they are quiet and listening, and it is you they are listening to.
{ fate_corran == "with": Corran takes his hat off. "Go on, then," he says. "Somebody had better." }
{ fate_ilse == "with":
    { has_tag("ward_blind"):
        Ilse makes the sign for them, and then points at you, and nods.
    - else:
        Ilse writes on her slate and hangs it round your neck. You read it on the way down. THEY WILL KNOW YOU.
    }
}
{ fate_pip == "with": Pip asks if she can come. You say no. She says she will come and visit, then, and you can tell she means it. }
You go down into the pool. The water has not been cold to you since you were small. They close round you without touching, and when you walk out through the old cut under the stone into the mere, they come after you.
The ward is gone. Nothing comes up the causeway on bell nights after that. The risen stay down on the bottom of the mere, because you are there, and they will not leave you.
{ fate_pip == "with": Every evening that summer Pip sits on the fen landing and drops a mussel shell in the water, so that you know she came. }
From the fen landing, some nights, a light can be seen moving along the bottom of the mere with a great many smaller lights behind it. The fen children call it the Warden's walk, and they are not afraid of it. # ending:ending_06
-> END

// ----------------------------------------------------------------------------

=== end_hymn ===
Ilse opens her mouth, and sings. # bg:wardstone # portrait:ilse:calm
It is the Last Hymn, and this time it is all of it. Her voice cracks on the first line, thirty-one years out of use, and steadies on the second. Where the choir sang the names of the founders' dead, she sings every name she knows. Aveline first, as the choir always did. Then Marit. Then the names off the walls and the plaques and the Reeve's page, and the ones you gave her on the way down.
The risen in the pool turn round to listen. One or two of them hum along.
She walks into the crack still singing, and you drive the Nail home behind her. The singing goes on inside the stone for a while. Then it is under the stone, and further down, and then you can only just hear it.
The ward holds. The risen stop coming up the causeway on bell nights, and they do not start again.
{ has_tag("ward_blind"):
    You keep her slate. You cannot read what is on it. You keep it anyway, and you do not rub it off.
- else:
    You keep her slate. The last thing on it, in her chalk, is your name. You do not rub it off.
}
{ fate_corran == "with": Corran goes to the village and asks for the choir-house key, and keeps it swept. }
{ fate_pip == "with": Pip wants to know what the hymn was called. When you tell her, she says it was a stupid name for something that good. }
On still nights the fishers out on the mere hear a woman singing under the water, and they stop rowing until she has finished. # ending:ending_03
-> END

// ----------------------------------------------------------------------------

=== end_last_watch ===
The ward holds, and it holds for a long time. # bg:causeway # portrait:none
The bell under the mere does not ring that winter, or the next. No lot is drawn. After a few years the Reeve's clerk uses the lot-crock for clothes pegs.
{
- fate_pip == "with":
    Pip carries the boat hook up the stair that afternoon and leans it in the gatehouse where he kept it, and goes back for his coat, and changes her mind and leaves the coat where he folded it.
- else:
    Pip hears it from Agathe at the well that afternoon. She runs the whole length of the causeway, and down the stair to the stone room, and finds his coat folded on the bottom step. She sits down next to it and does not cry, because he would have told her not to.
}
Pip grows up. She grows taller than you, which she enjoys, and learns to read off Aldous's ledger, which she enjoys less.
Every year, on the morning after the first frost, she goes down the stair to the stone and leaves something on the bottom step. A turnip, the first year, because she could not think what else he would want. The heel of a loaf. A pair of good socks. When she has children of her own she brings them too, and tells them there is a soldier in the stone, on watch, and that he went in so that she would not have to.
The coat on the bottom step has long since gone to rags. She folds it every year anyway. # ending:ending_04
-> END

// ----------------------------------------------------------------------------

=== end_second_reeve ===
The ward holds. # bg:causeway # portrait:reeve:calm
{
- offering == "pip":
    You go back up the stair on your own. When people ask after the thief girl, you say she ran off, and they believe it, because she always did.
- offering == "lost":
    The one you walked back into the crack will come up the causeway again some winter. They always do. By then the lot will be drawn again, and the stone will not go hungry.
- (cart.agathe_kept || not pilgrim_is_tam()) && tam_alive():
    You give Tam his grandmother's net needle at the foot of the causeway. He does not thank you. He does not come up to the keep again.
- cart.agathe_kept || not pilgrim_is_tam():
    You keep Agathe's net needle in the drawer of Aldous's desk. There is nobody left in her house to give it to.
- else:
    Agathe does not come to the well again. She sits in her doorway with the net in her lap and does not mend it.
}
Odo Harl comes up to the keep that evening. He looks at the stone room door, and then at you, and holds out the keep's ledger with the torn page tipped back in.
"Someone has to keep it," he says. "I'm getting old."
At midwinter he names you his heir, at the well, in front of the village, and nobody argues. Some of them are grateful the ward held. Some of them have noticed your new boots.
{ fate_ilse == "with": Ilse goes back to the choir-house in the village. She does not come up the causeway again, and when you pass her in the street she turns her slate to her chest. }
{ fate_corran == "with": Corran stays until the first snow. Then one morning the gatehouse is empty, and his bedroll is gone, and the boat hook is leaning by the gate where you will see it. }
{ corran_on_cart() && fate_corran == "left": Corran drives the tithe cart. He drives it every winter, and he never once looks up at the gate. }
Odo dies in his bed two winters later, with the lot-crock on the shelf above it. It comes to you, with his good coat and his seat on the council.
Every winter after that it is your hand that goes into the crock of mussel shells at the well, and your voice that reads out the name, and the village nods. # ending:ending_02
-> END

// ----------------------------------------------------------------------------

=== end_vigil ===
The Nail goes home behind you. You hear it go in, and then you do not hear anything for a long time. # bg:chapel # portrait:grave-moth:calm
The ward holds. It holds that winter and the next. The risen stop coming up the causeway on bell nights, and after a while people stop barring their doors.
{
- fate_corran == "with":
    Corran keeps the gate. In the first frost he moves his bedroll from the gatehouse into the tower, and sits up nights in Aldous's chair with the ledger open, writing a line a week, the depth of the mere and the state of the seals, because somebody has to.
}
{ fate_ilse == "with":
    Ilse trims the courtyard lamps every evening in the choir's order: the left side, then the well, then the right.
}
{ fate_pip == "with":
    Pip learns to read off Aldous's ledger, slowly, with her finger under the words, and complains about his handwriting.
}
{ fate_corran != "with" && fate_ilse != "with" && fate_pip != "with":
    The keep stands empty. Once a month the village sends a boy up the causeway to see that the roof is still on.
}
In the spring somebody goes into the chapel of names to sweep, and finds a name cut on the Wardens' row under Aldous's, so fresh that the stone dust is still in the letters. Nobody owns to cutting it.
{ fate_pip == "with": Pip is the one who reads it out. She reads it twice to be sure. }
It is yours. The moths settle on it that same day, and they do not leave it. # ending:ending_05
-> END

// ----------------------------------------------------------------------------

=== end_exodus ===
You ring the bell. # bg:tower # portrait:none # sfx:bell
You ring it until your arms give out, and then {fate_corran == "with":Corran takes the rope off you and rings it|{fate_pip == "with":Pip hangs on the rope with her whole weight and rings it|you lean against the wall until you can lift them, and ring it again}}. Down at the foot of the causeway, doors open, and people come out into the street to look up at the keep.
When they come up to the gate you tell them all of it: the stone, the pilgrims, what comes up the causeway on bell nights, and why. They believe you. You have given them reason to since the bell rang, and they are frightened enough to listen.
{ serpent_fate() == "home": There is no barley left to stay for. The mere has it already. }
By noon they are going, with what they can carry. Nets and bedding and the smoked eels off the eel stall, and the smallest children on their fathers' shoulders. Agathe walks at the front with her stick. { tam_fate() == "home" || tam_fate() == "saved": Tam carries her chair. } The lot-crock stays on the well-curb, and nobody picks it up.
A few stay. The chandler says he was born on this causeway and will not be hurried off it. He rows his boat up to the keep steps, which stand higher than anything, and says he will see how it goes from there.
{ fate_ilse == "with": Ilse walks with you. She has spent the morning in the chapel copying the names off the wall into {agathe.hymnbook:Agathe's hymnbook|the back of Aldous's ledger}, small, to the last page. }
At dusk you stand on the ridge road with all of them and feel the ward go. Nothing comes up the causeway that night. The mere only begins to rise, and it takes its time. By spring the water is in the street, and by midsummer it is over the roofs. The chandler rows across to the ridge road one morning in June with his cat in the bow, ties up at a fence post, and does not go back. The keep stands longest. Then it goes under too.
Hollowmere is under the mere. Its people go on without it, to the market towns and the fen villages and wherever will have them, and they take their names with them.
From under the water, a long way down, the bell rings once more, and then not again. # ending:ending_09
-> END

// ----------------------------------------------------------------------------

// The fallback. Never a failure screen: the sun comes up on whatever was done.
=== end_dawn ===
{ act3_choice:
- "renew":
    -> renewed
- "break":
    -> night_of_returning
- "rename":
    -> names_ran_out
- "abandon":
    -> rang_alone
- "wake":
    -> woke_too_soon
- else:
    -> plain_dawn
}

= renewed
{ offering:
- "reeve":
    { fate_reeve == "seized":
        -> kept_secret
    }
    -> crowds_choice
- "pip":
    -> smallest_offering
- "corran":
    -> soldier_alone
- "ilse":
    -> silent_verse
- "self":
    -> not_enough
- else:
    -> old_way
}

= old_way
The Nail goes home, and the crack closes over it, and the ward holds, the old way. # bg:tower # portrait:none
The bell under the mere is quiet that winter. The risen stay down. In a few winters the stone will be hungry again, and the ledger will say so.
{ offering == "lost":
    The one you walked back into the crack will come up the causeway again some bell night. They always do.
}
That evening you write the line in the ledger yourself, under the last of the Reeve's clerk's: {offering == "pilgrim":{pilgrim_is_tam():Tam|Agathe}, pilgrim.|one of the lost, returned.}
The sun comes up over the far reeds the next morning, the same as it always has. # ending:ending_01
-> END

= crowds_choice
When you come up the stair the village is waiting at the gate. # bg:causeway # portrait:none
You nod, and they cheer. Somebody claps you on the back. The smith says it is the first good day the causeway has had in nine years.
They go home in twos and threes, talking easily for the first time since the bell. It was not hard for them, in the end, to agree on who deserved the stone.
You stay at the gate long after they have gone.
The lot-crock stays in the clerk's cupboard that winter. You keep thinking about who the crowd will choose the next time it needs someone. # ending:ending_01
-> END

= kept_secret
The village never learns where the Reeve went. # bg:causeway # portrait:none
They look for him for a week, in the reeds and along the fen road, and his wife sits by the well every day until dark. In the end they decide he ran off, ashamed, and the clerk puts the lot-crock away in a cupboard.
You carry the key to the cold store on your belt next to the gallery key, and nobody ever asks what it opens.
You sleep badly that winter, and you are always awake before the light. # ending:ending_01
-> END

= smallest_offering
The ward holds. # bg:wardstone # portrait:none
{ fate_corran == "with": Corran leaves that afternoon. He does not say anything. You see him from the tower, going along the fen road with his bedroll, and he does not look back at the keep. }
{ fate_ilse == "with": Ilse kneels at the stone with a stub of chalk and writes Pip's name on it, small, at the height of a child's shoulder. Then she goes back up the stair and out of the gate. }
Nobody in the village asks after the thief girl for a month. When they do, and work out where she went, no one on the causeway will sell you so much as an eel again.
In the spring you find her cap behind the woodstack, three sizes too big. You put it on the peg by the tower door and leave it there. # ending:ending_01
-> END

= soldier_alone
{ fate_pip == "dead" || fate_pip == "mere":
    Corran goes into the stone for a girl who is not there to see it. # bg:wardstone # portrait:none
    The ward holds. There is nothing left on the causeway for him, that spring or after. You fold his coat and put it on the bottom stair, and in the spring it is still there.
- else:
    Corran goes into the stone. # bg:wardstone # portrait:none
    The ward holds for a while, the old way. You fold his coat and put it on the bottom stair. Nobody else thinks to.
}
The gate stands open with no one at it, and you cannot bring yourself to shut it. # ending:ending_01
-> END

= silent_verse
{
- ilse_voice && ilse_trust >= 3:
    Ilse sings as she goes, but she has too few names for it, and the hymn runs out before she reaches the crack. She goes the rest of the way in silence. # bg:wardstone # portrait:none
- ilse_voice:
    Ilse goes into the stone without a sound, with her back to you. She does not sing. She was never going to sing for you. # bg:wardstone # portrait:none
- else:
    Ilse goes into the stone without a sound. She spent her one verse in the hill, on Marit, and she does not try for another. # bg:wardstone # portrait:none
}
The ward holds, the old way. The risen keep away from the causeway that winter.
You hang her slate on the nail by the tower door. It stays blank.
Some mornings you catch yourself reaching for chalk to answer her. # ending:ending_01
-> END

= not_enough
The Nail goes home behind you. # bg:chapel # portrait:none
The stone takes you, and it is not enough. {truth < 2:You went in not knowing what it was, and it knew.|The ward was too worn to hold on one life, and the stone felt it.} The ward holds a winter, two at most.
In the spring there is a new name on the chapel wall, under Aldous's. The moths settle on it for a while, and then go back to the older ones.
In a year or two the bell under the mere will ring again, and somebody will wake in the tower to answer it. # ending:ending_01
-> END

= night_of_returning
The crack opens to the top, and the risen come up out of the pool and past you and up the stair, and none of them knows its name. # bg:causeway # portrait:none
{ kin:
    You hear them all that day and all night, the whole length of the causeway, frightened and cold and asking where they are. You walk up and down among them in the dark and talk to them until your voice goes. By morning most of them have gone back under, and you are hoarse.
- else:
    They go up through the keep and down the causeway in the grey morning, cold and lost, trying the doors. The village bars every one, and stays behind them all that day and all night with the lamps lit.
}
By morning they have gone back under the mere, or sat down on the steps and come apart into water and weed. There are a few doors at the foot of the causeway that do not open in the morning. Their names go into the ledger, in your hand.
You write them in before you sleep, and you make sure to spell every one of them right. # ending:ending_01
-> END

= names_ran_out
You say every name you have, and the risen in the pool turn when they hear theirs. # bg:wardstone # portrait:none
Then you run out.
The stone does not stop. It wants the rest, and there is only one name left in the room that it has not had. It takes that one. You feel it go, and the rest of you with it, slowly, from the hands in.
{ fate_corran == "with" || fate_ilse == "with" || fate_pip == "with": Somebody pulls you off the stone by the coat. You do not know who. They tell you later, and you do not keep that either. }
The ward holds, a little, on half a list. In the morning you sit in Aldous's chair at the tower window, and nothing out there is familiar. # ending:ending_01
-> END

= rang_alone
You ring the bell until your arms give out. # bg:tower # portrait:none # sfx:bell
A few people come up the causeway to see what the noise is. You tell them, and they look at each other, and go back down. { village_trust < 2: They have no reason to believe you, and you have given them none. | They believe you, but the ward is too far gone to wait for packing. It gives way that night, and the risen come up the causeway in the dark and try the doors. The village bars them and sits it out behind them, frightened, with the lamps lit. In the morning they are still there, deciding. }
At dawn you walk down the causeway on your own, with a bag on your shoulder, past the doors that stay shut.
At the bottom you hear the bell behind you. The tower is empty. It rings once, by itself, and you keep walking. # ending:ending_01
-> END

= woke_too_soon
You try to remember, and you nearly do. # bg:tower # portrait:none
There are names you should have, and you do not have enough of them. The memory goes past you and out of reach, a boat going out on a mist.
You wake in your bed in the tower. It is just past noon. The ledger is on Aldous's desk where you left it, and there is a letter beside it that you do not remember opening.
Under the mere, the bell rings once. # ending:ending_01
-> END

= plain_dawn
The sun comes up over the far reeds, the same as it always has. # bg:causeway-dawn # portrait:none # ending:ending_01
-> END
