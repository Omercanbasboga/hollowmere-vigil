// Act 2, shared: 2.9, Dawn on the Causeway. Every dungeon ends here once it has come up into the light.

// Whoever has had enough of the Warden goes now. Wording follows where the dungeon comes out.
=== dawn ===
{ fate_pip == "with" && pip_runs():
    { pip_runs_to_mere():
        {dungeon == "tunnel":Pip hangs back on the landing steps.|{dungeon == "vault":Pip drops behind on the vault stair.|Pip drops behind on the hill path.}} When you turn round to call her, she is gone. Later someone says they saw a girl{tunnel.pip_shawl: in a blue shawl} walking out into the shallows at the fen end, not hurrying, as if she knew where she was going.
        ~ set_fate("pip", "mere")
    - else:
        {dungeon == "tunnel":Pip goes off up the causeway toward the village|{dungeon == "vault":Pip goes out through the keep gate toward the village|Pip goes off down the hill toward the village}} without a word. She does not look back.
        ~ set_fate("pip", "village")
    }
}
{ fate_ilse == "with" && ilse_trust <= -2:
    { has_tag("ward_blind"):
        Ilse makes the sign for no, once, close to her chest.
    - else:
        Ilse writes on her slate and shows it to you. NO FURTHER.
    }
    She walks {dungeon == "tunnel":down the causeway|{dungeon == "vault":out through the keep gate and down the causeway|down the hill path}} to the village, slowly, and does not come back.
    ~ set_fate("ilse", "left")
}
{dungeon == "tunnel":You climb the causeway to the keep|{dungeon == "vault":You come up out of the vault into the keep|You go down the hill path to the keep}} in the early light. The bell under the mere has not rung again.
-> stone_stub

// Facts from whichever dungeon was taken, for the dawn and for Act 3.

// The Warden has enough to know Nell is among the risen.
=== function warden_knows_nell() ===
~ return (Learned ? nell_named) || (Learned ? corran_escort) || ((Learned ? tithe_ledger) && (Learned ? creatures_were_people))

=== function lied_to_pip() ===
~ return tunnel.pips_question.lied_pip > 0 || shrine.pip_and_the_choir.pip_lied > 0

// Pip has been told her mother went to the stone.
=== function pip_knows_nell() ===
~ return tunnel.told > 0 || tunnel.pips_question.corran_told_pip > 0 || shrine.pip_told > 0 || shrine.pip_and_the_choir.corran_tells_pip > 0

// Pip's trust has gone, or the truth came from someone she did not trust.
=== function pip_runs() ===
~ return pip_trust <= -1 || tunnel.told_cold > 0 || shrine.pip_told_cold > 0

=== function pip_runs_to_mere() ===
~ return (pip_heard_lullaby() || tunnel.told > 0 || shrine.pip_told > 0) && not pip_kept_from_mere()
