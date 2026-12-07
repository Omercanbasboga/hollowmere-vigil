// Üçüncü perde: şafakta haraç arabası, Bekçiler Galerisi ve mühür taşı.

=== cart ===
Kale kapısı sabaha açılmış duruyor. # bg:causeway # portrait:none
Gölün üstünde sis dümdüz, beyaz bir örtü halinde yatıyor. Geçit o sisin içinden köye iniyor; damların hepsi hâlâ ıslak. Aşağıda biri odun yarıyor.
{ garrison_guards(): Nöbetçiler arkandan kaleden çıkmış. Kırk adam, başlarında yüzbaşıları, geçit duvarı boyunca iki saf halinde dikiliyor; yüzbaşının kafatasındaki düğüm onu taşa doğru çekiyor. Geçidin dibinde insanlar durmuş, yukarı bakıyor. Yaklaşmıyorlar. }
{ garrison_guards() && vault.kept_watch: Corran arka safın en ucunda, gözleri ileride. Sana bakmıyor. }
{ fate_corran == "with": Corran kayık kancasıyla kapı direğine yaslanmış, yolu gözlüyor. }
{ fate_pip == "with": Pip binek taşına oturmuş, topuklarını taşa vurup duruyor{tunnel.pip_shawl:; mavi şalı boynunda düğümlü}. }
{ fate_ilse == "with": Ilse biraz ötede duruyor, yazı tahtasını paltosuna bastırmış. }
{ fate_corran != "with" && fate_pip != "with" && fate_ilse != "with" && not garrison_guards(): Kapıda senden başka kimse yok. }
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

// Reis hâlâ başta, kura da çekildi.
= ruling
Haraç arabası sisin içinden ağır ağır çıkıyor. Yanları sökülmüş bir turba arabası bu, reisin kır kısrağı çekiyor. # portrait:reeve:calm
{ corran_on_cart():
    Arabacı yerinde, dizginler elinde, Corran oturuyor. Sırtında yine bir garnizon ceketi var, nişanları yeni dikilmiş. Başını kaldırıp kapıya bakmıyor.
- else:
    Kısrağı reisin adamlarından biri yularından çekiyor.
}
Arkadan, kuşağına sopa sokmuş başka bir adam yürüyor. Reis Odo Harl da iyi paltosunu giymiş, tekerleğin yanında yürüyor.
{
- cart_pilgrim() == "tam":
    Tam arkada, dizlerini karnına çekmiş oturuyor. Kura ona şafakta çıktı. Çizmelerini giymiş, bağcıklarını en üste kadar bağlamış; gözü durmadan çizmelerine gidiyor.
- tam_fate() == "saved":
    Agathe Ana arkada, katlanmış bir çuvalın üstünde oturuyor. Kura şafakta Tam'a çıktı; kâtip daha okumayı bitirmeden Agathe arabaya binmişti bile. Elinde ağ iğnesi var, yamayacak bir şeyi yok.
- tam_fate() == "lost":
    Agathe Ana arkada, katlanmış bir çuvalın üstünde oturuyor. Kuradan bir yabancının adı çıkınca onun yerine kendisi gitmek istedi. Evinde onu durduracak kimse kalmadı.
- else:
    Agathe Ana arkada, katlanmış bir çuvalın üstünde oturuyor. Tam su merdiveninden eve hiç dönmedi. Agathe kura çekilene dek iskelede bekledi, sonra arabaya kendi adını yazdırdı.
}
{ fate_pip == "with": Pip topuklarını vurmayı bırakmış. {pilgrim_is_tam():Tam'ı|Agathe'yi} tanıyor. Köyde tanımayan yok. }
{ betrayal_fires():
    -> betrayal
}
-> ruling_choice

= ruling_choice
{ spoils >= 1 && not betrayal:
    Reis seni kapıda görünce arabanın önüne geçip yanına geliyor. Sana sıcak bir sesle "Bekçi" diye sesleniyor, iş bilen bir adam iş bilen bir başkasına nasıl seslenirse öyle.
    "Aldous gittiğine göre mecliste bir koltuk boşaldı," diyor alçak sesle. "Haraç haklarından bir pay da onunla gelir. Kalenin payı. Zaten hep olması gerekirdi." Dönüp arabaya bakıyor. "Tabii önce şu işi bir bitirelim."
}
{ betrayal: Reis tekerleğin yanından kıpırdamamış. "O zaman kura," diyor, "eskiden beri olduğu gibi." Sesi pek sağlam çıkmıyor. }
* (let_through) [Kenara çekil, araba insin]
    Kapıdan geri çekiliyorsun. Araba önünden geçip merdiven kapısına dolanıyor; reisin adamı {pilgrim_is_tam():Tam'ın|Agathe'nin} inmesine yardım ediyor, hem de epey nazikçe.
    -> cart_went_down
* (freed) {can_free()} [Arabadan {pilgrim_is_tam():Tam'ı|Agathe'yi} indir]
    -> free_pilgrim
* (talked_round) {can_persuade() || has_tag("sense_lie")} [Reisi lafla yola getir]
    -> words
* (took_seat) {spoils >= 1 && not betrayal} [Koltuğu kabul et, araba insin]
    "Kalenin payı," diyorsun. "Olur."
    Adamlarının önünde elini sıkıyor. Sonra araba önünden geçip merdiven kapısına dolanıyor; reisin adamı {pilgrim_is_tam():Tam'ın|Agathe'nin} inmesine yardım ediyor.
    ~ spoils = spoils + 1
    -> cart_went_down

// Yolcunun gidişini kim seyrettiyse bir kez söylüyor.
= cart_went_down
{ fate_ilse == "with":
    { has_tag("ward_blind"):
        Ilse bir kez hayır işareti yapıyor, sonra arabaya sırtını dönüyor.
    - else:
        Ilse hiçbir şey yazmıyor. Tahtasının yüzünü paltosuna çeviriyor ve öyle tutuyor.
    }
    ~ shift(ilse_trust, -2)
}
{ fate_pip == "with":
    { pilgrim_is_tam():
        "Bu Tam," diyor Pip, sanki sen fark etmemişsin gibi. "Eski kasketini bana o verdi."
    - else:
        "Bu Agathe," diyor Pip, sanki sen fark etmemişsin gibi. "Bana ekmek verir."
    }
    ~ shift(pip_trust, -2)
}
-> descent

= free_pilgrim
Arabaya yürüyüp {pilgrim_is_tam():Tam|Agathe} tutsun diye elini uzatıyorsun.
Sopalı adam sopasını kuşağından çekiyor.
{
- garrison_guards():
    Arkanda kırk adam hep birlikte bir adım öne çıkıyor. Sesi ta köye kadar iniyor. Sopalı adam sopayı kuşağına geri sokuyor.
    -> freed_home
- has_tag("no_combat") && can_persuade():
    Onunla dövüşemezsin, o yüzden konuşuyorsun. Alçak sesle kendi çocuklarını anlatıyorsun ona, kura çömleğini, çömlekte kaç kabuk kaldığını. Adam reise bakıyor. Reis ona bakmıyor. Sonunda adam kenara çekiliyor.
    -> freed_home
- has_tag("no_combat"):
    Corran kayık kancasını yatay tutarak önüne geçiyor. "Hadi," diyor adama. "Dene bakalım."
    { roll("might", 13):
        Adam kancaya bakıyor, Corran'ın yüzüne bakıyor ve geri çekiliyor.
        -> freed_home
    - else:
        Adam deniyor. Corran ağzı kan içinde, geçidin taşlarına tek dizinin üstüne çöküyor; araba da {pilgrim_is_tam():Tam|Agathe} hâlâ içindeyken merdiven kapısına dolanıp gidiyor.
        -> free_failed
    }
- else:
    { roll("might", 13):
        Bir kez savuruyor. Darbeyi kolunla karşılayıp onu taşlara yapıştırıyorsun. Kalkmıyor.
        -> freed_home
    - else:
        Bir kez savuruyor ve kendini geçidin taşlarında buluyorsun, kulakların çınlıyor, ağzında demir tadı var. # portrait:player:wounded
        Ayağa kalkabildiğinde araba çoktan merdiven kapısına dolanmış. {pilgrim_is_tam():Tam|Agathe} hâlâ içinde.
        -> free_failed
    }
}

= freed_home
{ pilgrim_is_tam():
    Tam arabadan inip yolun ortasında dikiliyor. Sonra dirsekleri iki yana savrularak geçitten aşağı, büyükannesinin kapısına doğru koşuyor.
- else:
    Agathe bir eli kolunda, arabadan yavaş yavaş iniyor. "Eh," diyor. Ağ iğnesini önlüğüne kaldırıp evinin yolunu tutuyor.
}
Reis önce sana, sonra başını kaldırıp kapıya bakıyor. "O halde bu gece geçitten ne çıkarsa sizindir," diyor. Kısrağın başını kendisi tutup arabayı geri çeviriyor.
~ shift_village(1)
-> descent

= free_failed
{ has_tag("no_combat"):
    Corran kalkıp ağzını yeniyle siliyor. Hiçbir şey söylemiyor.
- else:
    Kendi başına kalkıyorsun.
}
Reis arabayla birlikte merdiven kapısına dolanmış.
-> descent

= words
{
- can_persuade():
    Adamlarının duyamayacağı yerde, tekerleğin başında onunla konuşuyorsun. Haksız olduğunu söylemiyorsun. Yorgun olduğunu söylüyorsun. Dokuz yıldır o kura çömleğini bu geçitte bir aşağı bir yukarı taşıdığını, artık elinden bırakabileceğini.
- well_meeting.went_alone:
    "Edric'in adını çektim, geri koymadım dedin," diyorsun. "O doğruydu. O günden beri her kış, taşın ona ihtiyacı vardı diye avuttun kendini. İşte ona hiç inanmadın. Sesinden duyuyorum."
- else:
    Mühürlerin bakım istediğini söylerken sesinde ne duyduğunu anlatıyorsun ona: çoktan inanmayı bıraktığı bir sözü tekrarlayan bir adam. Fırsat verse bütün geçidin de bunu duyacağını söylüyorsun.
}
Elini tekerleğe dayamış, uzun süre öyle duruyor.
Sonra adamına arabayı geri çevirmesini söylüyor. {pilgrim_is_tam():Tam|Agathe} arabadan inip kısrağın yanında evine yürüyor; kimse {pilgrim_is_tam():onu|onu} durdurmuyor.
Sonradan duyduğuna göre reis öğlene doğru tek başına kuyuya inmiş, yolculuğun ne olduğunu bütün köye anlatmış, sonra bilezikten inip evine gitmiş.
~ set_fate("reeve", "exposed")
-> descent

// Reis, Bekçiyi vermesi karşılığında Corran'a affını önerir.
= betrayal
{ corran_on_cart():
    Corran dizginleri bağlayıp arabacı yerinden iniyor.
- else:
    Corran kapı direğinden doğruluyor.
}
Reis sana bakmıyor. Corran'la konuşuyor.
"Geçen kışki gibi, Çavuş. Af geçerli. Aldous kendi eliyle yazmış, kendi defterine: taştaki bir Bekçi onu bir ömür tutar. Otuz yıl kimsenin çocuğu aşağı inmez." Başıyla kapıyı gösteriyor. "Bekçiyi aşağı indir, iş biter."
Corran'ın omzunda bir kangal halat var. Önce halata, sonra sana bakıyor.
{ garrison_guards():
    -> watch_stands
}
{ fate_pip == "with" && pip_trust >= 2:
    -> pip_warns
}
-> scuffle

= watch_stands
Kapıya doğru bir adım atıyor, kırk adam tek bir emir beklemeden onunla senin aranıza giriyor. Önlerinde yüzbaşının bedeni duruyor; göğsünü senin düğümün çekiyor.
Corran duruyor. Gözünü safların boyunca gezdiriyor. Saf nasıl tutulur, bilir.
Halatı geçidin taşlarına bırakıp yürüyor. Arabanın, reisin önünden geçip sazlık yoluna sapıyor ve bir kez olsun arkasına bakmıyor.
~ set_fate("corran", "left")
-> ruling_choice

= pip_warns
Kimse kıpırdamadan Pip binek taşından inmiş bile.
"Seni bağlayacak," diyor, köy duysun diye yüksek sesle. "Eli halatta. Eline bakın."
Herkes onun eline bakıyor. Corran da dönüp kendi eline bakıyor.
Halatı yere bırakıyor. "Haklı," diyor ortaya. Sonra arabanın ve reisin önünden geçip geçitten aşağı, sazlık yoluna yürüyor; Pip'e bir kez olsun dönüp bakmıyor.
~ set_fate("corran", "left")
-> ruling_choice

= scuffle
Üstüne hızlı ve alçaktan geliyor. Kaçabilecek bir adamın nasıl yakalanacağını ona biri öğretmiş.
{ roll_tag("might", 13, strong_tag()):
    Kolunu kurtarıp ağırlığını onun altına veriyorsun, ikiniz birlikte geçit duvarına çarpıyorsunuz. O duvarın üstünden aşıyor. Kalenin altında göl derin, sırtında da asker ceketi var.
    Reisin adamlarıyla duvarın başında durup suya bakıyorsunuz. Su kapanıyor, düzleşiyor. O yukarı çıkmıyor.
    ~ set_fate("corran", "dead")
    { fate_pip == "with": Pip iki eliyle ağzını kapatmış. }
    { fate_ilse == "with": Ilse tahtasına tek kelime yazmıyor. }
    -> ruling_choice
- else:
    -> taken
}

// O kazanır. Taşa yolcunun yerine Bekçi gider.
= taken
Senden hızlı, bu işi daha önce de yapmış. Sen daha dönmeyi bitiremeden halat bileklerine dolanmış. # portrait:player:wounded
"Üzgünüm," diyor. Gerçekten üzgün. Düğümü yine de atıyor.
{ fate_pip == "with":
    Pip iki yumruğunu sıkıp üstüne atılıyor. Reisin adamı onu yakasından tutup ayaklarını yerden kesiyor, canını yakmadan, o durulana kadar öyle tutuyor.
}
{ fate_ilse == "with":
    { has_tag("ward_blind"):
        Ilse, Corran'ın yüzüne karşı hayır işaretini yapıyor, bir daha, bir daha. Corran ne demek olduğunu bilmiyor, sormuyor da.
    - else:
        Ilse tahtasına bir şey yazıp Corran'ın yüzüne tutuyor. Corran okuyor ve seni kapıya yürütmeye devam ediyor.
    }
}
{pilgrim_is_tam():Tam|Agathe} arabadan iniyor. Bu kış yolcuya gerek yok. Reis {pilgrim_is_tam():onu|onu} evine yolluyor.
~ act3_choice = "taken"
~ set_fate("corran", "betrayer")
-> ending

// Köy reise sırtını döndü ve onu Bekçiye getiriyor.
= exposed
Köy geçitten yukarı çıkıyor. # portrait:reeve:calm
Hepsi değil ama epey bir kısmı: demirci, yılan balığı tezgâhındaki balıkçı kadın, kuyu başında oğlunu fazla sıkı tutan kadın. Reis ortalarında, elleri önden ağ ipiyle bağlı. {well_meeting.expose: Yanağında dün geceden kalma bir fener yanığı var.|İyi paltosu omzundan yırtılmış.} Kendi ayaklarıyla yürüyor, itiraz etmiyor.
"Aşağı indir onu," diyor demirci. "Bizimkileri o yolladı. Bu sefer kendi gitsin, kura da bitsin."
Hepsi sana bakıyor. Bu işi yapanın bir başkası olmasını istiyorlar.
~ shift_village(2)
* (took_reeve) [Onu yanına alıp aşağı in]
    İpin ucunu demirciden alıyorsun. Reis çekiştirilmeden peşinden geliyor.
    "Onların yerinde olsam ben de aynısını yapardım," diyor basamakta, alçak sesle.
* [Hepsini evlerine yolla, onu da # check:presence:13]
    "Kura için kimse aşağı inmiyor," diyorsun. "O da inmiyor. Götürün onu evine."
    { roll_tag("presence", 13, "villagers_trust"):
        Demirciye bir daha söylüyorsun, sonra ötekilere tek tek, tanıdıklarına adlarıyla. İlk gözünü kaçıran balıkçı kadın oluyor. Demirci düğümü didikleyip ağ ipini reisin bileklerinden çözüyor, parmaklarına sarıp cebine koyuyor. Geçitten ikişer üçer dönüyorlar. Reis de aralarında, kolundan tutan olmadan yürüyor.
    - else:
        Hoşlarına gitmiyor. Demirci bir şey söylüyor, anlayamıyorsun, biri de buna gülüyor. Reis hâlâ elleri bağlı, ortalarında, geçitten aşağı dönüyorlar. Balıkçı kadın peşlerinden gitmeden önce kalenin eşiğine tükürüyor.
        ~ shift_village(-2)
    }
- -> descent

// Reis kilerdeki geceden beri soğuk depoda. Başka kimse bilmiyor.
= seized
Geçit bu sabah bomboş. Aşağıda kuyunun başında insanlar, çekecek kimsenin gelmediği bir kurayı bekleyip duruyor. Gözleri durmadan kaleye kayıyor.
Reis geceyi eski soğuk depoda, Aldous'un elmalarının arasında geçirdi. Kapının kilidini açtığında bir fıçının üstünde oturuyor, paltosunu boğazına kadar iliklemiş. # portrait:reeve:calm
"Kuyunun başındadırlar," diyor. "Bekliyorlardır. Ne yapacaklarını bilemezler şimdi." Sesinde onlara acır gibi bir şey var.
* (brought_reeve) [Onu taşa indir]
    "Kalk," diyorsun. Kalkıyor. Onu nereye götürdüğünü biliyor; yolu sormadan önüne düşüp merdivene yürüyor.
* [Kapıyı yine üstüne kilitle]
    Yeniden kilitliyorsun. Seslenmiyor. Fıçıya geri oturduğunu duyuyorsun.
* [Bırak evine gitsin]
    Kapıyı açık bırakıp kenara çekiliyorsun. Sana bakıyor, kapıya bakıyor, sonra tek kelime etmeden yanından geçip geçitten köye iniyor. Kuyunun başında onlara ne anlattıysa anlatsın, soğuk depodan söz etmiyor.
- -> descent

// Reis öldü. Agathe onun başladığı işi bitirmek için tek başına çıkıyor.
= agathe_alone
Bu sabah kura çekilmiyor. Çekecek kimse kalmadı.
Agathe Ana geçitten tek başına çıkıyor, şalı başında, ağ iğnesi önlüğünün cebinde. # portrait:agathe:calm
"Korkuyorlar," diyor. "Odo öldü, sıranın kimde olduğunu bilen yok. Akşama birbirlerinin kapısına dayanırlar." Seni geçip merdivene bakıyor. "Birinin inmesi lazım. Çocuk gideceğine yaşlı bir kadın gitsin."
{ tam_fate() == "lost": Tam'ın adını anmıyor. }
* (agathe_kept) [Seninle aşağı insin]
    "Peki," diyorsun. Başını bir kez sallıyor ve kapıdan içeri giriyor.
* [Onu evine gönder # check:presence:13]
    "Evine git, Agathe."
    "Gidip onlara ne diyeyim?" diyor.
    { roll_tag("presence", 13, "persuade"):
        "Kimse gitmiyor de onlara," diyorsun. "Bu kış kimse. Bekçi'nin sözü bu. Benden duymak isteyen varsa kalenin yolunu bilir."
        Bir süre yüzüne bakıyor. Sonra başını sallayıp gidiyor. Kapıdan, kuyunun başında durup konuştuğunu görüyorsun. Etrafındakiler birer birer beklemekten vazgeçip evlerine dağılıyor.
        ~ shift_village(1)
    - else:
        Ona inanacağı bir söz bulamıyorsun. Yine de gidiyor, ağır ağır. Geçidin dibinde bekleyenler onun yokuştan tek başına inişini seyrediyor.
        ~ shift_village(-1)
    }
- -> descent

// ----------------------------------------------------------------------------

=== descent ===
Taşa inen merdivenin yarısında, önünden sayısız kez geçip gittiğin bir kapı var. # bg:gallery # portrait:none
Anahtarını Aldous kuşağında taşırdı. Şimdi senin kuşağında. Defter bu konuda açık, en baştaki eski yazıyla: Bekçiler Galerisi'ni yürüyüp geçmemiş kimse Çivi'yi ne çeker ne çakar. Nedenini söylemiyor.
{ pilgrim_at_stone():
    { cart.agathe_kept:
        Agathe bir eli duvarda, arkandan iniyor.
    - else:
        {pilgrim_is_tam():Tam|Agathe} arkandan iniyor, reisin adamı da {pilgrim_is_tam():yanı başında|yanı başında}.
    }
}
{ reeve_at_stone(): Reis elleri bağlı, önünden iniyor. Merdiveni senden iyi biliyor. }
{ garrison_guards(): Nöbetçiler yukarıda, merdivende duruyor. Galeride kırk adama yer yok, istemiyorlar da. }
Galeri, kayaya oyulmuş alçak bir dehliz; üstündeki kaleden de uzun. İki duvar baştan sona girinti. Her girintide bir Bekçi kendi adının altında yatıyor, en eskileri en uçta, karanlıkta.
Her yer mezar güveleriyle kaplı; öyle sıklar ki girintiler tüylenmiş gibi görünüyor. Lambanın ışığında kanatlarını kıpırdatıyorlar. # portrait:grave-moth:calm
{ echoes >= 2:
    -> moths_part ->
- else:
    -> moth_storm ->
}
-> aldous

// Yabancı girince güveler havalanır. Yalnızca korkuturlar.
= moth_storm
İlk adımda hepsi birden havalanıyor ve dehliz güveyle doluyor. Yüzüne, saçlarına, ağzının kenarlarına soğuk soğuk değiyorlar. Kendi elindeki lambayı göremiyorsun.
* [Aralarından yürü]
    { roll("nerve", 13):
        Gözlerini yumup bir elini duvara koyuyor ve yürüyorsun. Yanından, üstünden sürtünüp geçiyorlar, canını yakmıyorlar. Gözlerini açtığında yerlerine konmuşlar, sen de galerinin yarısına gelmişsin.
    - else:
        Kovalamak için ellerini kaldırıyorsun ve avuçlarında kül gibi kuru kuru dağıldıklarını hissediyorsun. Hemen duruyorsun. Birkaç düzinesi için iş işten geçmiş. Kalanlar girintilere geri konuyor; döşemenin altındaki mühür biraz incelmiş gibi.
        ~ shift_ward(-1)
    }
* [Konana kadar kıpırdama]
    Kıpırdamıyorsun. Uzun sürüyor, arkandakiler de kıpırdamıyor.
    { roll("luck", 13):
        Sonra azar azar, geldikleri isimlerin üstüne geri konuyorlar. Sonuncusu elinin üstüne iniyor ve kalkmıyor. Galerinin sonuna kadar seninle geliyor, kanatlarını açıp kapayarak. # luck:good
        ~ fortune += 1
        {
        - fate_pip == "with":
            Pip onu seyredebilmek için yol boyu dirseğinin dibinden ayrılmıyor, korkmayı unutuyor.
            ~ shift(pip_trust, 1)
        - fate_corran == "with":
            "Aldous'a da böyle yaparlardı," diyor Corran. "Başka kimseye yapmazlardı." Ondan sonra hep omzunun yanında yürüyor.
            ~ shift(corran_trust, 1)
        - fate_ilse == "with":
            Ilse görüyor ve iki parmağını kendi elinin üstüne, aynı yere koyuyor. Uzak kapıya varana kadar orada tutuyor.
            ~ shift(ilse_trust, 1)
        }
    - else:
        Sonra arkadaki merdivenden bir hava akımı iniyor, hepsi yeniden havalanıyor ve lamba sönüyor. Karanlıkta bir elin nişlerin üstünde, yolunu yoklayarak ilerliyorsun. Yarıyı geçince birinin köşesine çarpıyorsun, kaşın yarılıyor. # luck:bad # portrait:player:wounded
        Lamba yeniden yandığında güveler yerlerine konmuş, kaşından gözüne kan sızıyor.
    }
- ->->

= aldous
Aldous dolu olan son girintide, uzak kapının yakınında yatıyor; baharda seyis çırağıyla onu buraya sen taşımıştın. Sırtında iyi paltosu, ayağında çizmeleri var. Göğsünde güveler oturuyor.
{ echoes >= 1 && not (Learned ? vigil_repeats):
    -> own_niche ->
}
Elleri göğsünde kavuşturulmuş; altında yassı, dört köşe bir şey var.
{
- truth >= 2:
    Artık bakacak kadar şey biliyorsun. Ellerini kaldırıyorsun. Altında mühürlü bir mektup var, üstünde onun küçük, köşeli yazısıyla senin adın.
    -> aldous_letter ->
- remembers("stone_hunger"):
    -> stone_known
- else:
    Ellerine dokunmuyorsun. Bir önseziye dayanıp ölü bir adama bunu yapmak sana yakışık almaz geliyor.
}
-> after_letter

= stone_known
* ["Bu taşın ne olduğunu biliyorum."]
    -> knows_the_stone ->
    -> aldous_letter ->
* [Rahat bırak onu]
    Ellerini olduğu yerde bırakıyorsun.
- -> after_letter

// Aldous'un son mektubu. Dördüncü katman.
= aldous_letter
Mum damgayı kırıp mektubu lambanın ışığında okuyorsun.
Bunu okuyorsan defterin dediği gibi önce buraya inmişsin demektir, yaşlı bir adamın ellerinin altına bakacak kadar da şey öğrenmişsin. İyi.
Mührü otuz bir kış önce, kız kardeşinin yerine giden Korodan Marit'le yeniledim. Bunun Oyuk'u gölün altında tuttuğuna inandırdım kendimi. Oyuk diye bir şey yok. Kurucuların bıraktığı her sayfayı okudum, bir tanesi bile gölün altında ne olduğunu söylemiyor. Yalnızca taşın neye ihtiyacı olduğunu yazıyorlar.
Taş, taş kalabilmek için can yer. Yediği can dinlenmez. Çan gecelerinde geçitten geri çıkar. Köye taşın uzak tuttuğunu söylediğimiz şey, işte odur.
Çivi'yi çekmem gerekirdi, çekmedim. Çekersem geçitten ne çıkacağını bilmiyordum. Emin olduğumda da Odo'nun oğlu listedeydi. Bunun bir mazeret olmadığını biliyorum.
Emin olan kimseye güvenme. Ben otuz yıl emindim. A.
~ learn(stone_hunger)
~ learn(last_renewal)
~ add_name(name_marit)
{ fate_corran == "with": Corran senin omzunun üstünden, dudaklarını kıpırdatarak okuyor. Sona gelince gidip uzak kapının yanında, sırtı sana dönük duruyor. }
->->

= after_letter
{ fate_ilse == "with" && not (Learned ? ilse_sang) && ilse_trust >= 1:
    -> ilse_tells
}
-> pips_truth

// Ilse, emri veren adamın önünde Bekçiye anlatır.
= ilse_tells
Ilse Aldous'un girintisinin önünde durmuş. Uzun uzun ona bakıyor. # portrait:ilse:calm
{ has_tag("ward_blind"):
    Sonra elini tutup önce kendi göğsüne, sonra boğazına koyuyor. Onlar işaretini yapıp uzak kapıyı gösteriyor, aşağıyı, taşı. Sonra Aldous'u gösteriyor.
    Emin olmak için yavaş yavaş, sesli söylüyorsun. Kız kardeşi. Sesi. Taş. O. Her birinde başını sallıyor.
- else:
    Sonra yazıyor ve bu sefer hiçbirini silmiyor.
    BİZİ BU MERDİVENDEN O İNDİRDİ. MARIT'LE BENİ. KURA BANA ÇIKMIŞTI. YERİME O GİTTİ. ONU İLAHİYLE TAŞA UĞURLADIM.
    İki kez okumanı bekliyor.
}
~ learn(ilse_sang)
~ learn(last_renewal)
~ add_name(name_marit)
~ shift(ilse_trust, 1)
-> pips_truth

// Pip'in sorusu, üçüncü perdede, henüz sormamış bir Pip için.
= pips_truth
{ fate_pip != "with" || not warden_knows_nell() || pip_knows_nell() || lied_to_pip():
    -> collapse
}
Pip parmağını girintilerdeki isimlerin üstünde gezdirip okuyor, ya da okuyormuş gibi yapıyor. Sonra bırakıp yanına dönüyor. # portrait:pip:calm
"Bunların hepsi ölü," diyor. "Buradakilerin hepsi." Sonra, kendini tutamadan: "Annem de mi? Biliyorsun işte. Bütün gece biliyordun."
* (pip_told_now) [Ona doğruyu söyle]
    "Evet," diyorsun. "Geçen kış taşa indi, bir daha yukarı çıkmadı. Çan gecelerinde geçitten yukarı çıkanlar, aşağı inenlerden geriye kalanlar. O da onlardan biri."
    { pip_trust < 1:
        Pip girintiler boyunca geri geri senden uzaklaşıyor. Sonra dönüp koşuyor, galeriden geri, merdivenden yukarı. Yukarıdaki kapının çarpıldığını duyuyorsun.
        ~ set_fate("pip", "ran")
        -> collapse
    }
    Pip uzun süre hiçbir şey demiyor. Sonra yeninden tutuyor ve bırakmıyor.
    ~ shift(pip_trust, 2)
* (pip_lie_now) ["Sıcak bir yerde, Pip."]
    "Sıcak bir yerde," diyorsun. "Burada değil."
    Pip girintilere bakıyor, sana bakıyor, başını sallıyor. Öyle olmasını istediği için inanıyor.
* (corran_tells_now) {fate_corran == "with" && (Learned ? corran_escort)} [Corran'a bak]
    Corran bakışını görüyor, ne istediğini de anlıyor. Galerinin zemininde, güvelerin arasında Pip'in önüne çömeliyor.
    Annesini taşa kendisinin indirdiğini, yol boyu annesinin ona ne sorduğunu anlatıyor. Olduğundan küçük göstermiyor.
    Pip sonuna kadar dinliyor. Sonra bütün gücüyle göğsüne bir yumruk atıyor, bir kez. Corran ses etmiyor. Pip gelip senin öbür yanına, ondan uzağa geçiyor.
    ~ shift(corran_trust, 1)
    ~ shift(pip_trust, 1)
- -> collapse

// Galerinin tavanı. Bekçiye güvenen ve annesinin aşağıda olduğunu bilen Pip, Çivi'ye koşar.
= collapse
{ fate_pip != "with" || pip_trust < 2 || not pip_knows_now():
    -> volunteers
}
Uzak kapı son merdivene açılıyor. Pip onu senden önce görüyor.
"Çivi çıkarsa kimse içeri girmek zorunda kalmaz," diyor. "Öyle değil mi? Hiç kimse." Koşmaya başlamış bile.
Galerinin ucundaki dikmeler Aldous çocukken konmuş. O yanından geçerken ilkinin çatırdayıp gittiğini duyuyorsun.
{ has_tag("stoneskin") && has_tag("can_revive"):
    -> shielded
}
* (ran_after) [Peşinden koş]
    { roll_tag("might", 9, "force"):
        Kapıya iki adım kala yetişiyorsun. Onu yakasından, paltosundan yakalayıp kendini onunla birlikte geriye atıyorsun. Tavan biraz önce durduğu yere çöküyor. Gürültü uzun süre dinmiyor.
        -> pip_held
    - else:
        -> roof_falls
    }
* [Durması için bağır]
    "Pip! Dur!"
    { roll("nerve", 13):
        Olduğu yerde kalakalıyor, ne istediğini anlamak için dönüyor ve tavan onunla kapının arasına çöküyor.
        -> pip_held
    - else:
        -> roof_falls
    }

// Höyük Soyu Şifacı: tavan, onu taşıyabilecek bir sırta iner.
= shielded
Sen çoktan harekete geçmişsin. Kapıya iki adım kala onu yakalıyor, duvarın dibine bırakıp üstüne kapanıyorsun; ellerin başının iki yanında, kayaya dayalı.
Tavan sırtına iniyor. Çok ağır; sonra uzun süre çok ağır kalıyor, sonra bitiyor. Omuzlarından taş döküle döküle molozun içinden doğruluyorsun. # portrait:player:wounded
Pip altında, üstünde tek çizik yok; tozdan bembeyaz, öfkeden kudurmuş. "Az kalsın yetişiyordum," diyor.
-> pip_held

= pip_held
Toz yatışınca yığının tepesinde bir aralık kalıyor. Ardında uzak kapı ve son merdiven hâlâ ayakta.
{ fate_corran == "with" && (Learned ? corran_escort): Corran Pip'i iki omzundan tutmuş. Bir şey demiyor. Bırakmıyor da. }
-> volunteers

= roof_falls
Galerinin ucunda tavan çöküyor. Önce çok gürültülü, sonra çok sessiz. Güveler havadan inip taşların üstüne konuyor. # portrait:none
{ has_tag("can_revive") && not door.revived:
    -> pip_revived
}
Ellerin işe yaramaz hale gelene kadar kazıyorsun. Onu en dipte, kapının yanında buluyorsun. Çabuk olmuş.
~ set_fate("pip", "dead")
{ fate_corran == "with" && (Learned ? corran_escort):
    { collapse.ran_after:
        Corran baştan sona yanında kazıyor. İş bitince elini bir kez ensene koyuyor ve orada bırakıyor.
        ~ shift(corran_trust, 2)
    - else:
        Corran elleriyle kazıyor. Sana bakmıyor; yardım etmeye kalktığında, yanına gelemeyesin diye öteye kayıyor.
        ~ shift(corran_trust, -3)
    }
}
{ fate_ilse == "with": Ilse hiçbir şey yazmıyor. Tahtası paltosunun önünde boş sallanıyor. }
Yığının tepesinde bir aralık var. Uzak kapı hâlâ ayakta.
-> volunteers

= pip_revived
Onu ellerinle kazıp çıkarıyorsun. Nefes almıyor.
Ellerini üstüne koyup Şifacılara asla gelişigüzel yapılmasın diye öğretilen şeyi yapıyorsun. Gerekenden uzun sürüyor. Sonra öksürüyor, bir daha öksürüyor, öksürmeyi bırakmıyor, ardından da küfretmeye başlıyor. # revive
{ fate_corran == "with" && (Learned ? corran_escort): Corran molozun üstüne çöküveriyor, yüzünü ellerine gömüyor. # revive }
-> pip_held

// Pip'in teklifi ve onu bununla yalnız bırakmayan büyükler.
= volunteers
{ fate_pip == "with" && pip_trust >= 3 && pip_knows_now():
    -> pips_offer
}
-> stone

= pips_offer
Pip uzak kapıda durmuş, son merdivenden aşağı bakıyor. Havuzun sesi buraya kadar geliyor, içinde bir şey mırıldanıyor. # portrait:pip:calm
"Ben girerim," diyor. "Taşın içine. O zaman onun yanında olurum, değil mi?" Gayet aklı başında bir sesle söylüyor. {tunnel.pip_shawl:Korkuluktaki şalı gördüğünden beri|Merdivenden inerken yol boyu} bunu düşünmüş.
{ remembers("pip_bound"):
    -> pip_offers_again ->
}
{ corran_offers():
    "Hayır," diyor Corran. "Sen değil. Biri gidecekse ben." Bunu ona değil, sana söylüyor.
}
{ fate_ilse == "with" && (Learned ? ilse_sang):
    { has_tag("ward_blind"):
        Ilse elini kendi göğsüne bastırıp öyle tutuyor, sana bakıyor.
    - else:
        Ilse hızlı hızlı yazıyor. BEN. O DEĞİL. Altını iki kez çiziyor.
    }
}
* ["Hayır, Pip."]
    "Hayır," diyorsun.
    "Sana soran olmadı," diyor Pip, ama merdivenden inerken elini tutuyor.
* [Bir şey deme]
    Bir şey demiyorsun. Pip bir şey diyecek misin diye sana bakıyor, sonra önüne düşüp merdivenden iniyor.
- -> stone

// ----------------------------------------------------------------------------

=== stone ===
Son merdiven taş odanın zeminine, taşın arkasına çıkıyor. # bg:wardstone # portrait:none
{stone_room:Dün gördüğün çatlak artık|Bir çatlak} taşı boydan boya yarmış, içine el sokulacak kadar açılmış. Çivi çatlağın içinde duruyor; taş onu bir parmak kadar salıvermiş.
Taşın dibinde havuz zeminden yukarı taşmış. Geri dönenler beline kadar suyun içinde duruyor, yüzleri taşa dönük. Sayıları çok. Üstlerinden su akıyor, akması da durmuyor. Öne yakın biri yılan balığı ninnisini mırıldanıyor, ağır ağır, her dizenin sonunda sesi yükselerek. Elinde teneke bir yüzük var.
{
- serpent_fate() == "sealed": Döşemenin altında, çok uzakta, bir şey tahtaya vuruyor.
- serpent_fate() == "home": Havuz hâlâ yükseliyor. Göl tarlalara taşmış, havuz da onunla kabarıyor.
}
{
- choir_fire() == "fed": Oda ılık. Kalenin arkasındaki tepede bir yerde koro dün geceden daha gür söylüyor.
- choir_fire() == "smothered": Havuzun üstünde ince, gri bir kül yüzüyor.
}
{ garrison_guards(): Nöbetçiler ana merdivenden arkandan inmiş, başlarında yüzbaşı, duvar boyunca dizilmiş. { vault.kept_watch: Corran safın ucunda, şapkası koltuğunun altında. } }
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
    Corran gelip omzunun yanında duruyor. "Biri gidecekse," diyor, "o ben olayım. Buraya yeterince insan indirdim."
}
{ fate_ilse == "with" && (Learned ? ilse_sang) && not descent.pips_offer:
    {
    - has_tag("ward_blind"):
        Ilse elini önce kendi göğsüne, sonra taşa koyuyor ve sana bakıyor.
    - ilse_trust >= 1:
        Ilse yazıyor: İLK SEFERİNDE SIRA BENDEYDİ. BIRAK BEN GİDEYİM.
    - else:
        Ilse yazıyor: BEN GİTMELİYDİM. HÂLÂ BEN GİTMELİYİM.
    }
}
{ not (Learned ? founders_pact):
    -> read_crack ->
}
{ remembers("self_bound"):
    -> stood_inside ->
}
Elini Çivi'ye koyuyorsun. Soğuk. Düpedüz demir{stone_room.touched_nail:, dün olduğu gibi}.
* [Mührü yenile]
    -> renew
* [Çivi'yi çek]
    -> pull
* {rename_open()} [İsimleri taşa söyle]
    -> rename
* [Yukarı çık, çanı çal]
    -> ring
* {wake_open()} [Uyan]
    -> wake

// Yarık, kurucuların içine kazıdıklarını gösterecek kadar açılmış.
= read_crack
Yarık artık taşın biraz içini görecek kadar açılmış. İç yüzlerine sıra sıra, küçük ve sık işaretler kazınmış.
* [Yarığın içindeki işaretleri oku # check:wits:13]
    Lambayı yarığa tutuyor, sıraları ışığın yettiği yere kadar izliyorsun.
    { roll_tag("wits", 13, "read_wards"):
        Mühür işaretleri bunlar, ama aynı zamanda yazı. Kazıyan ikisini de biliyormuş. TAŞ, ONLARIN ADAĞIYLA BAĞLANIR. Altında tek lambayla okunamayacak kadar uzun bir hane listesi var. En altta: Kalenin birinci yılında Bekçi Ure eliyle mühürlenmiştir. O hanelerin hiçbiri kura çekmemiş.
        ~ learn(founders_pact)
    - else:
        Işık bir karış içeride tükeniyor. Gerisini yoklamak için parmaklarını yarığa sokuyorsun ve içerideki bir şey soğuk soğuk, ağır ağır parmaklarına kapanıyor. Çekip kurtarıyorsun. Yeniden baktığında yarık bir kıl payı genişlemiş.
        ~ shift_ward(-1)
        { difficulty == "black": Parmakların ikinci boğuma kadar bembeyaz kalıyor, bir türlü ısınmıyor. }
    }
* [İşaretlere dokunma]
    Onları olduğu gibi bırakıyorsun.
- ->->

// Oyuk Damgalı: havuzdaki seslerden biri birini soruyor.
= heard_edric
Mırıltının altında ötekileri de duyuyorsun. Hepsi aynı anda konuşuyor, hiçbiri sana seslenmiyor. Genç bir adamın sesi babasının gelip gelmeyeceğini sorup duruyor. Sorusunun altında kendi adını söylüyor. Edric.
~ add_name(name_edric)
->->

// Pip ve kapıdaki ezgi.
= pip_at_the_pool
{
- pip_lied_to():
    Pip mırıltıyı duymuş. Havuzun kıyısına gidip orada duruyor, sonra sana dönüyor.
    "Sıcak bir yerde," diyor. Başka bir şey demiyor. Gidip merdivenin yanında, odanın el verdiği kadar senden uzakta duruyor.
    ~ shift(pip_trust, -3)
    { promised_pip():
        ~ break_promise()
        { market.ask_to_come.promised:
            Annesinin nereye gittiğini bulacağına söz vermiştin. Buldun, sonra ona başka bir şey söyledin.
        - else:
            Pazarda onu ele vermeyeceğine, bu sefer vermeyeceğine söz vermiştin. Sonra ona annesi hakkında yalan söyledin.
        }
        { has_tag("oathbound"): Bir Arabulucu sözüydü. Koptuğunu hissediyorsun. Artık kimseyi lafla yola getiremeyeceksin. }
    }
- door_outcome() == "killed" && not nightfall.pip_inside:
    Pip mırıltıyı duymuş. Ezgiyi biliyor, en son nerede duyduğunu da: dün gece kapıda, oradaki şey taşların üstünde dağılmadan önce.
    { door.corran_kills:
        "Bu Corran'ın öldürdüğü," diyor. "Bu annemin ninnisi. Öldür diyen sendin. Orada durup ona sen söyledin."
    - else:
        "Bu senin öldürdüğün," diyor. "Bu annemin ninnisi. Onu kapıda sen öldürdün."
    }
    Taşın onları geri aldığını, sonra yeniden çıktıklarını anlatıyorsun. İşe yaramıyor, yarayacağını da sanmıyordun. Ondan sonra yanına yaklaşmıyor.
    ~ shift(pip_trust, -3)
- not pip_knows_now():
    Pip kaskatı kesiliyor. "Bu annemin ninnisi," diyor. "Hani yılan balığı olan." Elindeki yüzüğe bakıyor, yüzüğü tanıyor ve sana hiçbir şey sormuyor.
}
->->

// Kale Soyu Mühürcü: taşın dibindeki kurucular satırı.
= founders_line
Taşın dibinde, su çizgisinin altında, kurucular taş onu kimin bağladığını bilsin diye kendi adlarını mühür işaretleriyle kazımış. Farkına varmadan okuyorsun. İlki URE.
{ fate_ilse == "with": Ilse nereye baktığını görüyor. }
* [Sesli oku]
    "Ure," diyorsun. "Bekçi Ure. Benim ailem." Ardından satırın gerisini, her ismi tek tek, havuzdaki geri dönenlere yüksek sesle okuyorsun.
    { fate_ilse == "with":
        Ilse gelip sen bitirene kadar yanında duruyor.
        ~ shift(ilse_trust, 2)
    }
    ~ learn(founders_pact)
* [Kazıyıp sil]
    Suya diz çöküp ismi bıçağının ucuyla, işaretler kaybolana kadar kazıyorsun.
    { fate_ilse == "with":
        Ilse yaptığını seyrediyor. Doğrulduğunda odanın öbür ucuna geçmiş.
        ~ shift(ilse_trust, -2)
    }
- ->->

// Küldoğan Arabulucu: taş avuçtan konuşur, yalan söylerken sıcaklığı kayar.
= stone_lies
Avucunu taşa düz koyuyorsun. Olmaması gerektiği halde ılık. Bir de çekiyor.
Elinden gelen tek yoldan, tutunmak için bir cana ihtiyacı olduğunu söylüyor sana. Bir tanesi yeter. Sonra susacak.
Son kısımda elinin altındaki sıcaklık kayıyor; korkmadığını söyleyen bir adamın sesinde duyduğun o küçük kayma. Susmayacak. Hiçbir zaman, bir kez bile susmadı.
~ learn(stone_hunger)
->->

// Oyuk Damgalı Arabulucu: hepsiyle birden.
= all_the_risen
Onlarla konuşuyorsun. Hepsiyle birden, kuyu başında bir kalabalığa konuşur gibi.
Mırıltı kesiliyor. Birer birer yüzlerini taştan sana çeviriyorlar. En yakındakiler adlarını veriyor, biri ardından öbürü. Lettice Fane adında bir balıkçı karısı. Hob adında bir oğlan; Marrow'lardanmış, Coll da amcasıymış.
~ add_name(name_lettice)
~ add_name(name_hob)
->->

// Ilse'nin sesi var ve Bekçiye güveniyor: ilahideki ilk adı veriyor.
= hymn_on_the_slate
{ has_tag("ward_blind"):
    Ilse elini alıp avucunu yukarı çeviriyor ve harfleri tek tek parmağıyla çiziyor, sen hepsini anlayana kadar. AVELINE. Sonra boğazına dokunup taşı gösteriyor. Son İlahideki ilk ad. Koronun ilahiyle taşa uğurladığı ilk kişi.
- else:
    Ilse Son İlahinin ilk dizesini tahtasına yazıp sana gösteriyor. Bir isim bu. İLK GİREN AVELINE. Koro o günden beri her yenilemede onu söyler.
}
~ add_name(name_aveline)
->->

// ----------------------------------------------------------------------------

// Yenileme: biri içeri girer, Çivi arkasından çakılır.
= renew
Defterin yolu açık. Biri çatlağa girer, Çivi arkasından sonuna kadar çakılır, taş kapanır.
- (offer_menu)
* (chose_pilgrim) {pilgrim_at_stone()} [Taşa {pilgrim_is_tam():Tam'ı|Agathe'yi} ver]
    { fate_ilse == "with":
        -> objection(-> give_pilgrim, -2)
    }
    -> give_pilgrim
* (chose_reeve) {reeve_at_stone()} [Reisi taşa ver]
    { fate_ilse == "with":
        -> objection(-> give_reeve, -2)
    }
    -> give_reeve
* (chose_lost) [Geri dönenlerden birini içeri it]
    { fate_ilse == "with":
        -> objection(-> give_lost, -2)
    }
    -> give_lost
* {corran_offers()} [Corran gitsin]
    -> give_corran
* {fate_ilse == "with" && (Learned ? ilse_sang)} [Ilse gitsin]
    -> give_ilse
* {fate_pip == "with" && descent.pips_offer} [Pip gitsin]
    -> pip_cost
* {fate_pip == "with" && not descent.pips_offer} [Pip'i ver. Arayıp soran olmaz.]
    -> pip_cost
* [Kendin gir]
    -> give_self

// Ilse, isteği dışında verilen birine karşı çıkar. Onu bir kez dinleyen Bekçi yeniden seçer.
= objection(-> go_on, cost)
{ has_tag("ward_blind"):
    {Ilse önüne geçip yüzüne yakın hayır işaretini yapıyor.|Ilse hayır işaretini bir daha yapıyor, bu sefer daha yavaş, görmemiş gibi yapamayasın diye.}
- else:
    {Ilse HAYIR yazıp tahtayı seninle taşın arasına tutuyor.|Ilse aynı kelimeyi kaldırıyor. Silmemiş.}
}
* (heeded) [Onu dinle]
    Elini Çivi'den çekiyorsun. Ilse {has_tag("ward_blind"):elini|tahtasını} indiriyor.
    ~ shift(ilse_trust, 1)
    -> offer_menu
+ {not heeded} [Devam et]
    ~ shift(ilse_trust, cost)
    Sana da, taşa da sırtını dönüyor.
    -> go_on
+ {heeded} [Bu sefer yanından geç]
    ~ shift(ilse_trust, cost)
    Etrafından dolaşıyorsun. Ses etmiyor, bir daha da yüzüne bakmıyor.
    -> go_on

= give_pilgrim
{ fate_pip == "with":
    Pip görmek için kalmıyor. Merdivenden basamakları ikişer ikişer çıktığını duyuyorsun, sonra yukarıdaki kapıyı.
    ~ set_fate("pip", "ran")
}
{ fate_corran == "with":
    ~ shift(corran_trust, -1)
}
{
- pilgrim_is_tam():
    Tam taşa gidiyor, çünkü reisin adamı git diyor. Bir kez dönüp merdivene bakıyor, sonra içeri giriyor.
- tam_alive():
    Agathe ağ iğnesini tutasın diye sana veriyor. "Bunu Tam'a vermeyi unutma," diyor. "Kaybeder ama sen yine de ver." Sonra taşa gidiyor.
- else:
    Agathe ağ iğnesini tutasın diye sana veriyor. "Belki isteyen olur," diyor. Sonra taşa gidiyor.
}
Çatlak {pilgrim_is_tam():onu|onu} içine alıp kapanıyor, sen de Çivi'yi sonuna kadar çakıyorsun.
~ act3_choice = "renew"
~ offering = "pilgrim"
-> ending

= give_reeve
Reis taşa kendisi yürüyor. Kimsenin onu zorlaması gerekmiyor.
Çatlağın önünde durup tek bir kelime söylüyor, gayet açık seçik. Edric. Sonra içeri giriyor, sen de arkasından Çivi'yi sonuna kadar çakıyorsun.
~ learn_secret("reeve_tithed")
~ act3_choice = "renew"
~ offering = "reeve"
-> ending

= give_lost
Havuza giriyorsun. Geri dönenler önünden çekilmiyor, seni durdurmuyor da.
{ fate_pip == "with":
    Arkalardan, teneke yüzüklüden uzakta birini seçiyorsun. Pip hangisini seçtiğini gözlüyor; o olmadığını görünce tuttuğu nefesi bırakıyor.
- else:
    Arkalardan birini seçiyorsun. Sana bakmıyor.
}
Kolundan tutup çatlağa yürütüyorsun, tek ses çıkarmadan içeri giriyor. Arkasından Çivi'yi sonuna kadar çakıyorsun.
~ act3_choice = "renew"
~ offering = "lost"
-> ending

= give_corran
Başını sallayınca "Tamam," diyor Corran.
Nişanları sökülmüş ceketini çıkarıp katlıyor ve en alt basamağa koyuyor. { fate_pip == "with": Kayık kancasını tutsun diye Pip'e veriyor; Pip iki eliyle tutuyor, bir şey demiyor. }
Acele etmeden taşa gidiyor, önünde bir an topuklarını birleştirip duruyor. Sonra içeri giriyor, sen de Çivi'yi sonuna kadar çakıyorsun.
~ set_fate("corran", "bound")
~ act3_choice = "renew"
~ offering = "corran"
-> ending

= give_ilse
Ilse tahtayı boynundan çıkarıp ipiyle, tebeşiriyle birlikte ellerine bırakıyor.
{ ilse_voice && ilse_trust >= 3:
    Sonra boğazını temizliyor.
- else:
    { has_tag("ward_blind"):
        Hiç işaret yapmıyor. Taşa gidiyor.
    - else:
        Tahtadaki son kelimeyi biraz önce yazmış. İYİ.
    }
}
~ set_fate("ilse", "bound")
~ act3_choice = "renew"
~ offering = "ilse"
-> ending

// Pip'i vermenin bedelini, onun yerine gidecek büyükler öder.
= pip_cost
{ fate_ilse == "with" && not objection:
    -> objection(-> pip_corran, -3)
}
{ fate_ilse == "with":
    ~ shift(ilse_trust, -3)
    Ilse sırtını dönüyor.
}
-> pip_corran

= pip_corran
{ fate_corran == "with" && (Learned ? corran_escort):
    -> corran_between
}
-> give_pip

// Corran onun kimin kızı olduğunu biliyor. Bekçi onu emirle yoldan çekmek zorunda.
= corran_between
Corran, Pip'le taşın arasına giriyor. Kayık kancasını kaldırmıyor. Öylece duruyor.
"Hayır," diyor. "Annesini ben indirdim. Bunu yapmam."
* ["Çekil, Çavuş."]
    Bu bir emir ve sen de emir gibi veriyorsun, yüksek sesle, hepsinin önünde.
    Kenara çekiliyor. Gidip en alt basamağa oturuyor, yüzünü ellerine gömüyor.
    ~ shift(corran_trust, -3)
- -> give_pip

= give_pip
{ descent.pips_offer:
    Pip şalını saklaman için sana veriyor{tunnel.pip_shawl:, mavi olanı}. "Elinde bir şey kalsın," diyor.
    Taşa kendi başına yürüyor ve arkasına bakmıyor. On bir yaşında ve kararını vermiş.
- else:
    Pip sen kıpırdamadan anlıyor. "Yapma," diyor. "Korkuyorum."
    Elini tutuyorsun.
}
Çivi yerine oturuyor.
~ set_fate("pip", "bound")
~ act3_choice = "renew"
~ offering = "pip"
-> ending

= give_self
{ fate_corran == "with" || fate_ilse == "with" || fate_pip == "with":
    Çivi'yi {fate_corran == "with":Corran'a|{fate_ilse == "with":Ilse'ye|Pip'e}} veriyorsun; nereye girdiğini, ne kadar sert vurulacağını {fate_corran == "with":ona|ona} gösteriyorsun.
- else:
    Arkandan Çivi'yi çakacak kimse yok. Onu çatlağa, elinin hizasına, taş kapanınca kavrayacağı yere yerleştiriyorsun.
}
{ remembers("self_bound"):
    Duraksamadan çatlağa giriyorsun. Bunu daha önce de yaptın.
- else:
    { roll("nerve", 13):
        Duraksamadan çatlağa giriyorsun.
    - else:
        Çatlağın önünde bedenin sana sormadan duruyor. Taştan yüzüne vuran soğukta öylece dikiliyorsun ve onu yeniden yürütmen uzun sürüyor. Taş bu beklemeyi hissediyor. Düğümde bir şey kayıyor.
        ~ shift_ward(-2)
    }
}
~ learn_secret("self_bound")
~ act3_choice = "renew"
~ offering = "self"
-> ending

// ----------------------------------------------------------------------------

= pull
Çivi'yi iki elinle kavrıyor, ayaklarını sağlam basıyor ve çekiyorsun.
Uzun süre hiçbir şey olmuyor, sonra birden bütünüyle çıkıyor. Arkasında çatlak tepeden tabana açılıyor; çıkan sesi kulağından çok azı dişlerinde duyuyorsun.
Havuzdaki geri dönenler yüzlerini taştan çeviriyor.
~ act3_choice = "break"
-> ending

= rename
Çivi'yi olduğu yerde bırakıp iki elini taşa düz koyuyorsun.
{ has_tag("read_wards"): Mühür bir düğümler ağı, her düğüm bir canın etrafına atılmış. Bir canın yerine bir ismi nereye koyacağını görebiliyorsun. }
{ has_tag("hear_creatures"): Taş onların seslerinden yapılmış. Bir ismin nereye oturacağını duyabiliyorsun. }
{ not has_tag("read_wards") && not has_tag("hear_creatures"): Ilse {has_tag("ward_blind"):omzunun yanında duruyor; takıldığında sıradaki ismin ilk harfini parmağıyla elinin sırtına çiziyor, o kadarı yetiyor|tahtasıyla omzunun yanında duruyor; takıldığında sıradaki ismi senin için yazıyor}. }
Ağzını açıp başlıyorsun.
~ act3_choice = "rename"
-> ending

= ring
Çivi'yi olduğu yerde bırakıyorsun. Merdivenden geri çıkıp galerinin önünden geçiyor, kalenin içinden kuleye tırmanıyorsun. Büyük çan orada, saatleri vuran küçük çanın üstünde asılı. Aldous'un cenazesinden beri ipini çeken olmadı.
{ fate_corran == "with" || fate_ilse == "with" || fate_pip == "with": Ötekiler neden diye sormadan peşinden geliyor. }
İpi kavrıyorsun.
{ roll("luck", 13):
    İp kuru, baştan sona sağlam. İlk vuruş gölün üstünden geçip sırttan geri dönüyor. İkinci vuruştan önce, geçidin dibinde bir kapı açılıyor. # luck:good
    ~ fortune += 1
    ~ shift_village(1)
- else:
    İp bütün yıl rutubette asılı kalmış, kök gibi kaskatı olmuş. Her çekişte direniyor ve onuncuda iki avucunun derisini de soyuyor. # luck:bad # portrait:player:wounded
}
~ act3_choice = "abandon"
-> ending

= wake
Çatlağa bakıyorsun, merdivendeki güvelere, Çivi'nin üstündeki kendi ellerine. Ve hatırlıyorsun.
~ act3_choice = "wake"
-> ending

// ----------------------------------------------------------------------------

// Üçüncü perdenin okuduğu bilgiler.

// Reis hâlâ baştayken haraç arabasında kim oturur: "tam" ya da "agathe".
=== function cart_pilgrim() ===
{ tam_fate() == "saved" || tam_fate() == "lost" || (dungeon == "tunnel" && tam_fate() == "missing"):
    ~ return "agathe"
}
~ return "tam"

=== function pilgrim_is_tam() ===
~ return not cart.agathe_kept && cart_pilgrim() == "tam"

// Corran reise teslim edildi, arabayı sürerek geri gelir.
=== function corran_on_cart() ===
~ return gatehouse.turned_in && fate_reeve == "ruling"

// Reis Corran'ı Bekçiye karşı kullanır. Bekçiye borçluysa ya da oğlunu anlattıysa kullanmaz.
=== function betrayal_fires() ===
~ return fate_reeve == "ruling" && spoils == 0 && not reeve_cornered() && corran_trust <= -1 && (fate_corran == "with" || corran_on_cart())

// Höyük Soyu derisi ya da Kılıç eğitimi, Bekçide hangisi varsa.
=== function strong_tag() ===
{ has_tag("stoneskin"):
    ~ return "stoneskin"
}
~ return "force"

// Yolcuyu arabadan indirmek için kavga, söz ya da öne çıkacak biri gerekir.
=== function can_free() ===
~ return not has_tag("no_combat") || can_persuade() || fate_corran == "with" || garrison_guards()

=== function pilgrim_at_stone() ===
~ return cart.let_through || cart.took_seat || cart.free_failed || cart.agathe_kept

=== function reeve_at_stone() ===
~ return cart.took_reeve || cart.brought_reeve

// Pip, şu ya da bu yoldan, annesinin taşa gittiğini öğrendi.
=== function pip_knows_now() ===
~ return pip_knows_nell() || descent.pips_truth.pip_told_now || descent.pips_truth.corran_tells_now

=== function tam_alive() ===
~ return tam_fate() != "lost" && not (dungeon == "tunnel" && tam_fate() == "missing")

=== function pip_lied_to() ===
~ return lied_to_pip() || descent.pips_truth.pip_lie_now

=== function corran_offers() ===
~ return fate_corran == "with" && (Learned ? corran_escort) && corran_trust >= corran_volunteer_trust()

// İsimleri söylemek için yeterince isim ve nereye gittiklerini duymanın bir yolu gerekir.
=== function rename_open() ===
~ temp needed = 3
{ has_tag("read_wards") && has_tag("hear_creatures"):
    ~ needed = 2
}
~ return names_known >= needed && (has_tag("read_wards") || has_tag("hear_creatures") || (fate_ilse == "with" && ilse_voice && ilse_trust >= 2))
