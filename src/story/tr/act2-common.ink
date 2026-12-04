// İkinci perde, ortak kısım: birinci perdenin sonunda çapa seçimi ve 2.9, Geçitte Şafak; her zindan yukarı buradan çıkar.

=== act2_choice ===
Hangi çapaya iniyorsun? # bg:tower
+ [Eski Boğulmuşlar Yolu]
    ~ dungeon = "tunnel"
    { fate_pip == "with":
        ~ shift(pip_trust, 1)
    }
    -> tunnel
+ [Kül Korosu]
    ~ dungeon = "shrine"
    { fate_ilse == "with":
        ~ shift(ilse_trust, 1)
    }
    -> shrine
+ [Duvara Örülmüş Garnizon]
    ~ dungeon = "vault"
    { fate_corran == "with":
        ~ shift(corran_trust, 1)
    }
    -> vault


// Bekçi'den bıkan kim varsa şimdi gider. Cümleler zindanın nereden çıktığına göre değişir.
=== dawn ===
{ fate_pip == "with" && pip_runs():
    { pip_runs_to_mere():
        {dungeon == "tunnel":Pip iskele basamaklarında geride kalıyor.|{dungeon == "vault":{vault.side_door:Pip kapı kulesinin kapısında geride kalıyor.|Pip alt katta, turba yığınlarının arasında geride kalıyor.}|Pip tepe yolunda geride kalıyor.}} Ona seslenmek için döndüğünde yok. Sonradan biri, sazlık ucunda{tunnel.pip_shawl: mavi şallı} bir kızın sığlığa doğru yürüyüp gittiğini gördüğünü söylüyor; acele etmeden, nereye gittiğini bilir gibi.
        ~ set_fate("pip", "mere")
    - else:
        Pip tek kelime etmeden {dungeon == "tunnel":geçitten köye doğru gidiyor|{dungeon == "vault":avluyu geçip kapıdan köye doğru çıkıyor|tepeden köye doğru iniyor}}. Arkasına bakmıyor.
        ~ set_fate("pip", "village")
    }
}
{ fate_ilse == "with" && ilse_trust <= -2:
    { has_tag("ward_blind"):
        Ilse göğsünün hizasında, bir kez, hayır işaretini yapıyor.
    - else:
        Ilse tahtasına bir şey yazıp sana gösteriyor. BURAYA KADAR.
    }
    {dungeon == "tunnel":Geçitten aşağı|{dungeon == "vault":Avluyu geçip kapıdan çıkıyor, geçitten aşağı|Tepe yolundan aşağı}} köye yürüyor, yavaş yavaş. Geri dönmüyor.
    ~ set_fate("ilse", "left")
}
Sabahın ilk ışığında {dungeon == "tunnel":geçitten kaleye tırmanıyorsun|{dungeon == "vault":avluya çıkıyorsun|tepe yolundan kaleye iniyorsun}}. Göl altındaki çan bir daha çalmadı.
-> cart

// Hangi zindana inildiyse oradan gelen bilgiler; şafak ve üçüncü perde bunları okur.

// Bekçi, Nell'in yükselenlerin arasında olduğunu bilecek kadar şey biliyor.
=== function warden_knows_nell() ===
~ return (Learned ? nell_named) || (Learned ? corran_escort) || ((Learned ? tithe_ledger) && (Learned ? creatures_were_people))

=== function lied_to_pip() ===
~ return tunnel.pips_question.lied_pip > 0 || shrine.pip_and_the_choir.pip_lied > 0 || vault.pips_question.vault_lie > 0

// Pip'e annesinin taşa gittiği söylendi.
=== function pip_knows_nell() ===
~ return tunnel.told > 0 || tunnel.pips_question.corran_told_pip > 0 || shrine.pip_told > 0 || shrine.pip_and_the_choir.corran_tells_pip > 0 || vault.told > 0 || vault.pips_question.corran_says_it > 0 || vault.heard_trial > 0

// Pip'in güveni bitti ya da gerçeği güvenmediği birinden duydu.
=== function pip_runs() ===
~ return pip_trust <= -1 || tunnel.told_cold > 0 || shrine.pip_told_cold > 0 || vault.told_cold > 0 || vault.heard_cold > 0

=== function pip_runs_to_mere() ===
~ return (pip_heard_lullaby() || tunnel.told > 0 || shrine.pip_told > 0 || vault.told > 0 || vault.heard_trial > 0) && not pip_kept_from_mere()
