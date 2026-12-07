// İkinci perde, Kül Korosu: tepedeki türbe, Külcükler ve koro alevi.

=== shrine ===
Türbenin yolu kaleden arka kapıdan çıkıyor ve karanlıkta, karaçalılarla eski tarla duvarlarının arasından tepeye tırmanıyor. # bg:hill # portrait:none
Yarı yolda kokusunu alıyorsun, eski ateşlerin kuru kokusu. Kapı taş bir saçağın altında doğrudan yamaca oyulmuş, çevresindeki kaya bir adam boyu yüksekliğe kadar kapkara. Karaçalıları kırağı tutacak kadar soğuk bir gecede, elini sürünce ılık geliyor.
{ fate_ilse == "with": Ilse yokuşu senden önde çıkıyor, elinde lamba yok. İhtiyacı da yok. }
{ fate_corran == "with": Corran avucunu kara kayaya dayıyor, çekiyor, paltosuna siliyor. }
{ fate_pip == "with": Pip ısınsın diye ellerini kapıya tutuyor. Sonra kapının neden ılık olduğunu düşünüyor ve ellerini koltuk altlarına sokuyor. }
{ has_tag("fire_weak"): Sıcaklık tahtanın içinden sana doğru vuruyor. Bütün Küldoğan çocuklarına bu tepeden uzak durmaları söylenir, şimdi nedenini anlıyorsun. Daha kapı açılmadan gözlerin sulanıyor. }
{ has_tag("sense_wards"): Mühür burada taştakinden güçlü. Tepenin içinden seni çekiyor, ağır ve düzenli, bacadan yükselen hava gibi. }
{ has_tag("hear_creatures"): Kapının ardından ilahi duyuyorsun, tek ezgide birleşmiş bir sürü ses. Hepsi çok uzaktan geliyor gibi, oysa birkaç adım öteden ileri olamazlar. }
{ remembers("burned_choir"):
    -> known_way
}
-> nave_floor

= nave_floor
İçeride zemin kül. Kapıdan ta öbür uca kadar diz boyu birikmiş, gri, yumuşak, ılık; lambanın ışığını yutuyor. Altında tahta olmalı, tahtanın altında da koronun ölülerini koyduğu mahzen. Aldous tahtaların yer yer yanıp çöktüğünü yazmıştı, kendi zamanından çok önce.
Öbür uçta bir alev yanıyor ve ilahiyi artık herkes duyuyor.
* {fate_ilse == "with"} [Ilse yolu göstersin]
    Ilse sana bakıyor, sonra yoklamadan küle giriyor. Üçüncü sütuna kadar sol duvara yakın gidiyor, sağa kesiyor, beşincide yeniden sola dönüyor. Bir kez bile ayağının altına bakmıyor. Sen de ayağını onun bastığı yere basıyorsun, ötekiler de öyle.
    Bu zeminde daha önce yürümüş, defalarca, tören alayıyla. Ne zaman olduğunu sormuyorsun.
    ~ shift(ilse_trust, 1)
* [El yordamıyla ilerle]
    { has_tag("sense_wards"):
        Külün altındaki mühür hatlarını hissediyorsun; kirişlerin olması gereken yerde türbe boyunca uzanıyorlar. Üstlerinden yürüyorsun, hatlar nereden geçiyorsa zemin oradan seni taşıyor.
    - else:
        { roll("wits", 13):
            Adım adım ilerliyor, lamba kancasını önündeki küle bastırıyorsun. İki kez boşluğa giriyor. İki deliğin de çevresinden dolaşıyorsun{has_company():, yerlerini de arkadakilere sesleniyorsun}.
        - else:
            Dördüncü adımda külün altındaki tahta çöküyor, kalçana kadar içeri gömülüyorsun. Zeminin altındaki kül üstündekinden daha sıcak. # portrait:player:wounded
            { fate_corran == "with" || fate_pip == "with" || fate_ilse == "with":
                Eller paltondan yakalayıp seni dışarı çekiyor; bacağın kalçandan dizine kadar yanıyor.
            - else:
                Dirseklerini sağlam bir tahtaya dayayıp kendini dışarı sürüklüyorsun; bacağın kalçandan dizine kadar yanıyor.
            }
            { has_tag("fire_weak"): Küldoğan yanığı ateş çekilince geçmez. Bunu bütün gece hissedeceksin. }
            { has_tag("frail"): Bacağına güvenmeden önce bir süre bir sütuna yaslanıyorsun. }
        }
    }
- -> nave

// Buraya daha önce girmiş bir Bekçi zeminin nerede çöktüğünü bilir.
= known_way
Kapı ağzında duruyorsun. "Soldan gidin," diyorsun. "Ortası yıllar önce çöktü." # dejavu
Buraya hiç ayak basmadın. Yine de soldan gidiyorsun ve sağında, salonun tam ortasında, kül uzun bir yalak gibi çökmüş, altı bomboş. # dejavu
İlk sıranın ucuna bir çocuk bıçakla bir isim kazımış, minicik: IDONY. Lamba oraya varmadan sen onu arıyordun bile. # dejavu
~ add_name(name_idony)
-> nave

// ----------------------------------------------------------------------------

= nave
Türbe uzun ve dar, tepenin içine doğru oyulmuş. İki yanında birer sıra sütun, kapının üstünde de bir balkon var. # bg:shrine
Sütunların arasında, iki duvar boyunca koro sıraları uzanıyor ve sıralarda insanlar ayakta duruyor.
Közden yapılmışlar. Gece için küllenmiş bir ateşin donuk kırmızısı ve grisi var üstlerinde, ilahi için nefes aldıklarında baştan aşağı parlıyorlar. Koro cüppelerinin biçimini taşıyorlar, yüzleri de var. Hep bir ağızdan söylüyorlar, yüzleri uçtaki aleve dönük. Hiçbiri dönüp sana bakmıyor.
~ learn(creatures_were_people)
Ezgi ağır, her dizenin sonunda aşağı düşüyor. Bu ezgiyi tanıyorsun. Köyde cenazelerde başka sözlerle söylenir.
{ has_tag("hear_creatures"): Yakından duyunca sözlerin isim olduğunu anlıyorsun. Her biri bir başkasının adını söylüyor, tekrar tekrar; ilahi sürdükçe koroda kimse unutulmasın diye. }
{ has_tag("cannot_hide"): Kül ayak sesini yutuyor. Bu sefer kimse geldiğini duymuyor. }
{ has_tag("speak_creatures"): En yakındakine iyi akşamlar diliyorsun. Söylemeyi sürdürüyor, ama bir elini sıranın korkuluğundan bir parmak kaldırıyor: şimdi olmaz. }
{ fate_corran == "with": Corran kapı ağzında hepinizden uzun oyalanıyor. "Garnizonda tepede ilahi söyleyenler var derlerdi," diyor. "Ben rüzgârdır derdim." }
Kapının üstünde koro balkonu. Öbür uçta, apsis basamaklarının tepesinde, tunç bir kürsü alevin öyle dibinde duruyor ki üstündeki kitap tutuşmuş.
{ fate_pip == "with":
    -> pip_and_the_choir
}
-> nave_choices

// Pip ilahi söyleyenlerin ne olduğunu çıkarıyor, geçittekilerin ne olduğunu da.
= pip_and_the_choir
Pip en yakın sıranın dibine kadar gitmiş. Gözlerini yüze dikmiş.
"Bunlar insan," diyor. "Di mi? Ya da insandılar."
{ not warden_knows_nell():
    Evet diyorsun. Düşünüyor. "Biliyorlar mı peki?" diye soruyor. Bilmiyorsun, bunu da söylüyorsun.
    -> nave_choices
}
Sonra dönüyor, kafasında evirip çevirişini izliyorsun, parçaların yerine oturduğu anı görüyorsun.
"Geçittekiler," diyor. "Çan gecelerinde. Annem yolcu gitti." Önce soru gibi sormuyor. Sonra soruyor. "O da onlardan mı?"
* [Gerçeği söyle]
    -> pip_told
* (pip_lied) ["Sıcak bir yerde, Pip."]
    "Sıcak bir yerde," diyorsun. "Yola devam etti, o kadar."
    Pip senin arkandaki, sıralarında kızıl ve gri duranlara bakıyor, sonra yine sana. O anlamda demediğine karar veriyor. Başını sallıyor.
    -> nave_choices
* (corran_tells_pip) {Learned ? corran_escort && fate_corran == "with"} [Corran'a bak]
    Corran baktığını görüp kapı ağzından içeri geliyor. Bir sıranın ucuna oturuyor, boyu kızınkini geçmesin diye.
    Anlatıyor. Geçen kış reisin sözüyle annesini tünelden taşa kadar kendisi indirmiş. Kadın yol boyu Pip'i sormuş. O kısmı iki kez anlatıyor, çünkü ilkinde sesi kesiliyor.
    Pip yumrukları sıkılı duruyor. Ona vurmuyor. Geniş bir yay çizip etrafından dolaşıyor, gelip senin yanında duruyor; Corran kalkınca da araya seni alacak şekilde yer değiştiriyor.
    ~ shift(corran_trust, 1)
    ~ shift(pip_trust, 1)
    -> nave_choices

= pip_told
"Evet," diyorsun. "Geçen kış taşa indi, bir daha çıkmadı. Taşa inenler sonra bunlar gibi geri dönüyor. Bunlar gibi ilahi söylemiyorlar. Çan gecelerinde geçitten yukarı yürüyorlar. Bence o da onlardan biri."
{ pip_trust < 1:
    -> pip_told_cold
}
Pip külün içinde durup tek kelime etmiyor. Bir süre sonra gelip böğrüne yaslanıyor, sen elini omzuna koyuyorsun ve koro ikinizin üstünden söylemeyi sürdürüyor.
"Öyle mi söylüyordu?" diyor sonunda. "Sonra?"
"Bilmiyorum," diyorsun. "Mırıldandığını duydum."
Yüzü paltona gömülü, başını sallıyor.
~ shift(pip_trust, 2)
-> nave_choices

// Gerçeği güvenmediği birinden duydu. Şafakta kaçacak.
= pip_told_cold
Pip sana bakakalıyor. Sonra salonun kenarından arka duvara yürüyüp gidiyor, türbede senden gidebileceği en uzak yere. Orada sırtını taşa vermiş, kollarını kavuşturmuş, gözü kapıda bekliyor.
-> nave_choices

= nave_choices
- (nave_opts)
* [Balkona tırman]
    -> loft ->
    -> nave_opts
* [Kürsüye bak]
    -> lectern ->
    -> nave_opts
* [En yakındaki koristle konuş] # check:presence:13
    -> singer ->
    -> nave_opts
+ [Aleve doğru çık]
    Salonun ortasından, sıraların arasından yukarı yürüyorsun. Öyle yakından geçiyorsun ki her koristin sıcaklığı tek tek yüzüne vuruyor.
    { roll("luck", 13):
        Soldaki son sırada, bas cüppeli iri bir adam başını çevirip geçişini izliyor. Hizasına geldiğinde ilahide olmayan tek bir kelime söylüyor, alçak sesle, açık açık. "Tobin." Sonra yeniden ötekilerle birlikte ezgiye dönüyor. # luck:good
        ~ add_name(name_tobin)
        ~ fortune += 1
    - else:
        Son sıradaki korist, tam hizasına geldiğinde nefes alıyor ve baştan aşağı parlıyor. Kolundan bir köz kırıntısı kopup elinin üstüne konuyor; sen silkeleyemeden yanıp sönüyor bile. Geride metelik büyüklüğünde bir kabarcık kalıyor. # luck:bad # portrait:player:wounded
    }
    -> niches

// İki dize arasındaki nefeste bir koriste adını sormak.
= singer
{ has_tag("speak_creatures"):
    Senin için susmayacaklarını kapıda anladın. O yüzden bir dizenin bitmesini bekliyorsun; ezginin aşağı düştüğü, hepsinin birden nefes aldığı yeri. Sorunu o boşluğa bırakıyorsun.
- else:
    Bir dizenin bitmesini bekliyorsun; ezginin aşağı düştüğü, hepsinin birden nefes aldığı yeri. Sorunu o boşluğa bırakıyorsun. En yakındakine adını soruyorsun.
}
{ roll_tag("presence", 13, "speak_creatures"):
    Nefes alırken cevap veriyor, ocakta yerine oturan bir kömürün sesiyle. "Aldith." Sonra dize yeniden başlıyor ve o da ötekilerle söylüyor, ama yüzü hâlâ biraz sana dönük.
    ~ add_name(name_aldith)
    { fate_ilse == "with":
        Nefesi beklediğini Ilse de gördü. Sana kısaca başıyla onay veriyor, vaktinde giren bir çırağa verilen onayı.
        ~ shift(ilse_trust, 1)
    }
- else:
    Bir vuruş geç kalıyorsun, sözlerin yeni dizenin ilk kelimesinin üstüne biniyor. Önündeki korist susuyor. Yanındaki de susuyor, onun yanındaki de, sıra boyunca. Ezgi bocalarken sıcak, sıraların üstünden tek ve sert bir soluk halinde sana vuruyor.
    { fate_ilse == "with":
        Ilse kolundan yakalayıp seni sıradan geri çekiyor.
        { has_tag("ward_blind"):
            Düz elini sana doğru iki kez sertçe bastırıyor. Onlar söylerken olmaz.
        - else:
            ONLAR SÖYLERKEN OLMAZ diye yazıp altını iki kez çiziyor.
        }
        Koro ezgiyi yeniden bulana kadar senden uzak duruyor.
        ~ shift(ilse_trust, -1)
        { difficulty == "black":
            Yine de yeterince hızlı davranamadı. Yüzünün derisi gerilmiş, sızlıyor. # portrait:player:wounded
        }
    - else:
        Sıcak tam yüzüne çarpıyor. Gözlerin yaşararak geri çekiliyorsun; yeniden görebildiğinde ezgiyi bulmuşlar, boşluk kapanmış. # portrait:player:wounded
    }
}
->->

= loft
Balkonun merdiveni yanıp gitmiş. En üstteki iki basamağı hâlâ kenardan sarkıyor, eli yetişmeyecek yükseklikte.
* {fate_pip == "with" && not pip_told_cold} [Pip'i yukarı kaldır]
    Ellerini birleştirip basamak yapıyorsun. Pip üstünden sıçrıyor, basamakları yakalıyor ve sen daha belini doğrultmadan kenardan aşmış; başından aşağı kül yağıyor.
    "Kâğıt bunlar," diye sesleniyor. "Bir sürü. İster misin?"
    Sayfaları birer birer aşağı atıyor.
    ~ shift(pip_trust, 1)
* [Kendin tırman]
    Bir ayağını sıranın korkuluğuna, bir elini basamaklara atıyorsun. { roll("might", 9): Kendini çekip kenardan aşıyorsun. | Basamak elinde kalıyor ve sırtüstü küle düşüyorsun. İkinci sefer daha yavaş çıkıyorsun, bu kez tutuyor. }
    Balkon kâğıt dolu, korkuluğun dibine yığın yığın birikmiş. Taşıyabildiğin kadarını aşağı indiriyorsun.
- İlahi notaları bunlar, çay rengine dönmüş. Her sayfada, her nota satırının hizasına, kenar boşluğuna biri o satırı kimin söyleyeceğini yazmış.
{ has_tag("ward_blind"): Notalar koro yazısıyla, baktıkça gözünden kayıyor. Kenardaki isimler düz yazılmış. }
Bütün sayfalarda aynı ilahi var. SON İLAHİ, taşın korunması için. En üst satırın, en ince sesin yanında, bir çocuğun büyük ve özenli harfleriyle: IDONY PELL, TİZ SES.
~ add_name(name_idony)
{ fate_pip == "with" && not pip_told_cold:
    "Bu ne yazıyor?" diye soruyor Pip, parmağı üstünde. Söylüyorsun: bir kızın adı, ince sesi söyleyen kızın.
    "Annem inceden söyleyemezdi," diyor Pip. "Gene de söylerdi."
}
{ fate_ilse == "with": Ilse en üstteki sayfayı elinden alıp bakıyor ve geri veriyor. Okumasına gerek yok. }
{ roll("luck", 13):
    Destenin dibine yakın bir sayfada alto satırının yanında iki isim var. WENNA COPE, altında da başka bir elden, daha küçük harflerle: WENNA'NIN GÖĞSÜ KÖTÜYSE ALDITH. # luck:good
    ~ add_name(name_wenna)
    ~ add_name(name_aldith)
    ~ fortune += 1
- else:
    Son kâğıtlar daha inerken balkonun korkuluğu da arkalarından geliyor. Dikmelerinin dibi yıllardır yanık. Bir parçası yere düşerken omzuna çarpıyor; o kol gece boyunca zor kalkıyor. # luck:bad # portrait:player:wounded
}
->->

= lectern
Kürsü, kanatlarını açmış tunç bir kartal. Sırtındaki kitap kenarlarından yanıyor, çok yavaş, satır satır, ama hiç yanıp bitmiyor. Koronun isim defteri bu; bütün isimleri, sütun sütun ufak harflerle yazılmış. # portrait:none
Kartalın ayaklarının çevresinde, bir korkuluğa dizili küçük gümüş çıngıraklar asılı; koronun başlarken çaldığı türden. Bir alt basamakta, kenarında koronun işareti olan gümüş bir sadaka tası duruyor.
* {has_tag("steal") && has_tag("fire_weak")} [İsim defterini ateşten çek al]
    -> the_roll ->
* [Gümüşleri al]
    Çıngırakları korkuluktan çözüp tasla birlikte paltonun içine sokuyorsun. Dilleri sıcaktan kaynamış, hiç ses çıkarmıyorlar.
    ~ spoils = spoils + 1
    ~ shift_ward(-1)
    {
    - fate_ilse == "with":
        Ilse görüyor. Bu gümüş onun korosunundu. Elini uzatıp istiyor; vermeyince elini geri çekiyor ve apsise varana kadar yüzüne bir daha bakmıyor.
        ~ shift(ilse_trust, -1)
    - fate_pip == "with":
        Pip seyrediyor. "Onlar kilise malı," diyor, bilmiyormuşsun gibi. Gecenin geri kalanında senden bir adım daha uzakta duruyor.
        ~ shift(pip_trust, -1)
    - fate_corran == "with":
        "Kilise gümüşü," diyor Corran. "Annem görse sana iki çift lafı olurdu."
        ~ shift(corran_trust, -1)
    }
* [Defteri ateşten önce oku] # check:wits:13
    Ateş defteri üst kenarından başlayıp satır satır yiyor. Çabuk davranırsan ondan önce okuyabilirsin.
    { roll_tag("wits", 13, "read_wards"):
        İsimlerin çoğu sıcağın titreşiminde seçilemeyecek kadar ufak. Biri, yanan kenarın bir satır altında, açık açık okunuyor: CASS FENNICK, ALTO. Ateş oraya varmadan iki kez okumuş oluyorsun.
        ~ add_name(name_cass)
    - else:
        Sıcakta harfler oynuyor. Sonunda okuyabildiğin bir satır buluyorsun, ama sen daha ilk kelimedeyken ateş ona varıyor. Elinde bir soyadının sonu kalıyor, ENNICK, önünde hiçbir şey yok.
    }
* [Dokunma]
    Çıngırakları korkuluklarında bırakıyorsun.
- ->->

// Küldoğan Gölge: isim defteri ateşten çıkıyor, bir bedeli var.
= the_roll
Her ateş gibi bunun da nefes almasını bekliyorsun, nefesle birlikte içeri dalıyorsun.
{ roll("nerve", 13):
    Ateş nefesini vermeden defteri kartalın sırtından alıp alevden çıkarmışsın bile. Yalnızca parmak uçların su topluyor.
- else:
    Ateş nefesini erken veriyor. Defterle birlikte çıkıyorsun, iki elinin sırtı boydan boya yanık; bir dakika boyunca ellerini açamıyorsun. # portrait:player:wounded
}
Kenarlarını paltona vura vura söndürüyorsun. En eski sütunlar gitmiş. Aşağılarda iki isim seçiliyor: CASS FENNICK, ALTO. TOBIN HALE, BAS.
~ add_name(name_cass)
~ add_name(name_tobin)
->->

// ----------------------------------------------------------------------------

// Marit'in girintisi. Ilse buradaysa sırrı, istese de istemese de ortaya çıkıyor.
= niches
Apsis basamaklarının önünde duvarlara girintiler oyulmuş; ekmek fırını büyüklüğünde kare oyuklar, her birinde bir toprak küp, üstünde boyayla yazılmış bir isim. En eskilerin boyası öyle solmuş ki yalnızca boyanın izi kalmış. # portrait:none
En yeni girinti basamakların dibinde, solda. Alev basamağın üstünden ona doğru taşmış, küpü ateşin kıyısında duruyor. Üstündeki boya hâlâ beyaz.
{ fate_ilse == "with":
    -> ilse_at_niche
}
-> read_niche

= ilse_at_niche
Ilse girintinin önünde durmuş, seninle boyanın arasında. # portrait:ilse:calm
{ remembers("ilse_spoke"):
    İki parmağını boğazına götürüyor. # dejavu
    { has_tag("ward_blind"):
        Sonra kaşlarını kaldırıp sana bakıyor ve bekliyor. # dejavu
    - else:
        Tek bir kelime yazıp tahtayı sana çeviriyor. YİNE Mİ? # dejavu
    }
}
* [Onu bekle]
    { has_tag("ward_blind") && ilse_trust <= 0:
        Bekliyorsun. Bir süre sana bakıyor, sonra boyayı gösterip hayır işareti yapıyor ve kenara çekiliyor.
        -> read_niche
    }
    { has_tag("ward_blind"):
        -> ilse_signs
    }
    Bekliyorsun. Yazıyor, yeniyle siliyor, yeniden yazıyor. Uzun sürüyor.
    { ilse_trust <= 0:
        Sonunda sana yalnızca iki kelime gösteriyor. ŞUNU OKU. Kenara çekiliyor.
        -> read_niche
    }
    -> ilse_confesses
* [Yanından geçip oku]
    Yanından geçiyorsun. Engel olmuyor. Okuduğun sürece gözünü yüzünden ayırmıyor.
    -> read_niche

= ilse_confesses
KIZ KARDEŞİM. KURA BANA ÇIKMIŞTI. YERİME O GİTTİ.
Bunu silip devamını yazıyor.
ONU İLAHİYLE TAŞA UĞURLADIM. ON ALTI YAŞINDAYDIM. O GÜNDEN BERİ SÖYLEMEDİM.
Sen iki kez okuyana kadar tahtayı tutuyor. Sonra temizleyip geri çekiliyor, girintiyi görebilesin diye.
~ shift(ilse_trust, 1)
-> read_niche

// Koro yazısını okuyamayan bir Bekçi meseleyi işaretlerden öğreniyor.
= ilse_signs
Senin elini alıp boyanın üstüne, düz büyük harflerle yazılmış tek kelimenin üstüne yatırıyor: MARIT. Sonra elini kendi göğsüne götürüyor. Kız kardeş. Sen söyleyince başını sallıyor.
Sonra elini kendi boğazına götürüp orada tutuyor, öbür eliyle onlar işaretini yapıp aşağıyı gösteriyor; zeminin içinden, kalenin altındaki taşa doğru.
Anlaman uzun sürüyor. Sen anlayana kadar bekliyor, sonra elini bırakıyor.
~ learn(last_renewal)
~ learn(ilse_sang)
~ add_name(name_marit)
~ shift(ilse_trust, 1)
-> after_niche

= read_niche
{ has_tag("ward_blind"):
    Boya koro yazısıyla, hep çengel, hep mühür işareti; gözün üstünden kayıyor. Yalnızca bir kelimenin üstünden düz büyük harflerle geçilmiş, sanki biri sonradan gelip emin olmak istemiş: MARIT.
    { anchors.quiet_ilse: Beş harf. Bunları avucuna çizmişlerdi. }
    ~ add_name(name_marit)
    -> after_niche
}
KORODAN MARIT. KALENİN YÜZ ALTMIŞ DOKUZUNCU KIŞINDA KIZ KARDEŞİNİN YERİNE AŞAĞI İNDİ VE O GÜNDEN BERİ BİZİMLE SÖYLER. KIZ KARDEŞİ ILSE ONU İLAHİYLE UĞURLADI.
Geriye doğru sayıyorsun. Otuz bir kış.
{ Learned ? tithe_ledger: Pip'in sayfasındaki ilk isim bu, Aldous'un eliyle. Bu gece yenilendi. Korodan Marit, kız kardeşinin yerine. }
~ learn(last_renewal)
~ learn(ilse_sang)
~ add_name(name_marit)
-> after_niche

// O yenilemede kapıda Corran vardı. Şimdiye kadar ikisini birleştirmemişti.
= after_niche
{ fate_corran == "with":
    -> corran_remembers
}
-> urn_or_steps

= corran_remembers
{ has_tag("ward_blind") && not (Learned ? ilse_sang):
    Corran senin omzunun üstünden boyayı okuyor, yavaş yavaş, dudaklarını oynatarak. Sonra sana sesli okuyor.
    ~ learn(last_renewal)
    ~ learn(ilse_sang)
}
"Yüz altmış dokuzuncu kış," diyor Corran. "Garnizondaki ilk kışımdı. On altı yaşındaydım. Taşın durduğu odanın kapısına beni diktiler, yeniydim, hava da soğuktu."
"İhtiyar Aldous'la merdivenden iki koro kızı indi. Kardeştiler, yürüyüşlerinden belliydi. Biri içeri girdi. Öbürü taşın başında durup iş bitene kadar ilahi söyledi."
{
- fate_ilse == "with" && (ilse_confesses || ilse_signs):
    Uzun bir an Ilse'ye bakıyor. "Kapıdaydım," diyor ona. "Seni hatırlıyorum. Tek bir notayı kaçırmadın." Ilse bir kez başını sallıyor.
- fate_ilse == "with":
    Ilse'ye bakıyor. Ilse de ona.
    "O sendin," diyor. Ilse bir kez başını sallıyor.
}
{ corran_trust >= 1 && not (Learned ? corran_escort):
    -> corran_confesses
}
Başka bir şey demiyor. Gidip kollarını kavuşturmuş halde bir sütunun dibinde duruyor, ateşteki küpe bakıyor.
-> urn_or_steps

= corran_confesses
Sesini alçaltıp sürdürüyor, ikinizin arasında kalsın diye.
"Gördüğüm en kötü şey o sanmıştım. Kapıda dikilip seyretmek." Sana değil, girintiye bakıyor. "Geçen kış reis beni çağırttı. İşin ucunda af var dedi. O kışın yolcusunu taşa kendim indirdim. Sazlıktan bir kadın. Yol boyu kızının karnı doyacak mı diye sordu." Duruyor. "Ben hallederim dedim. Sonra sabah kapıdan çıkıp gittim. Hiçbir şeyi halletmedim."
{ has_tag("sense_lie"): Hiçbirinde yalan yok. }
~ learn(corran_escort)
~ learn_secret("corran_confessed")
~ shift(corran_trust, 1)
-> urn_or_steps

= urn_or_steps
{ has_tag("force") && has_tag("fire_weak"):
    -> urn_choice
}
-> apse

// Küldoğan Kılıçlı: Marit'in küpü çıplak kollarla ateşten çıkıyor.
= urn_choice
* [Marit'in küpü için ateşe uzan]
    -> urn
* [Olduğu yerde bırak]
    -> apse

= urn
Ateşin sana ne yaptığını biliyorsun. Yine de giriyorsun; kollarını sıvamış, basamağa tek dizinin üstüne çökmüşsün. İki kolunu küpe dolayıp çekiyorsun. # portrait:player:wounded
Küp bir yanı kararmış halde çıkıyor. Kolların bilekten dirseğe kıpkırmızı çıkıyor, acı bir nefes sonra geliyor ve geçmiyor. Bütün gece seninle kalacak, izleri daha da uzun.
Küpün içinde kül yok. Küçücük katlanmış bir koro yakası var, bir de tebeşir kalıntısı.
{ fate_ilse == "with":
    Küpü Ilse'ye uzatıyorsun. İki eliyle alıyor. Tebeşiri parmaklarının arasında çeviriyor, sonra kendi tebeşiriyle birlikte cebine koyuyor.
    ~ shift(ilse_trust, 2)
- else:
    Sıcaktan uzakta, kapının yanında yere bırakıyorsun; biri bulsun diye.
}
-> apse

// ----------------------------------------------------------------------------

= apse
Basamaklardan apsise çıkıyorsun.
Kemerin üstünde, karış boyu oyulmuş harflerle: SON İLAHİNİN KOROSU BURADA TAŞIN KORUNMASI İÇİN SESLERİNİ VE CANLARINI ADADI. KORO USTASI SABINE URE ONLARI İÇERİ GÖTÜRDÜ. KALENİN BİRİNCİ YILINDA BEKÇİ URE ELİYLE MÜHÜRLENMİŞTİR.
~ learn(founders_pact)
~ learn(burned_choir)
~ add_name(name_sabine)
{ agathe.hymnbook: Paltondaki küçük siyah ilahi kitabının ilk boş sayfasında da aynı isim var. Sabine Ure, koro ustası, bu kitap onundur. }
{ has_tag("ancestral_guilt"):
    -> ure
}
-> flame

// Kale Soyu: koroyu içeri mühürleyen Bekçi de koroyu içeri götüren usta da aileden.
= ure
Tek satırda iki kez Ure. Bu ateşi senin ailen mühürledi, koroyu içine götüren kadın da sizdendi.
{ fate_ilse == "with": Ilse okuyuşunu izliyor. }
* [İki ismi de yüksek sesle söyle]
    "Sabine Ure," diyorsun kemere bakarak. "Bekçi Ure. İkisi de benim kanımdan."
    { fate_ilse == "with":
        Sen kemere bakarken Ilse gelip yanında duruyor, kolu koluna değecek kadar yakın.
        ~ shift(ilse_trust, 1)
    }
* [{fate_ilse == "with":Ilse'ye|Kendine} geçitte çok Ure olduğunu söyle]
    "Geçidin yarısının adı Ure," diyorsun{fate_ilse != "with":, kendi kendine}. "Bir anlamı yok."
    { fate_ilse == "with":
        Ilse önce sana, sonra kemere bakıyor, sonra arkasını dönüyor.
        ~ shift(ilse_trust, -2)
    }
* [Bir şey deme]
    Bir şey demeden yürümeye devam ediyorsun.
- -> flame

= flame
Alev apsisin ortasındaki taş bir teknede duruyor, adam boyu, yakacaksız yanıyor. Teknede ne odun var ne yağ, yalnızca kül. Bir ateşe göre çok sessiz. # portrait:ashling:calm
Sıcaklık bir duvar gibi vuruyor.{ has_tag("fire_weak"): En üst basamaktan ileri gidemiyorsun. Yüzünün derisi geriliyor.}
Alevin en dibinde, hiçbir canlının duramayacağı kadar yakınında, korodan biri tek başına duruyor. Ötekilerden küçük, daha parlak, daha genç. Sırtındaki cüppe bir çömezin, yakasız. Gözü ateşte, ilahi söylüyor.
{ Learned ? ilse_sang:
    Marit.
}
{ fate_ilse == "with": Ilse en üst basamakta durmuş. Tahtasını iki eliyle göğsüne bastırıyor. }
Apsise girdiğinde ilahi değişiyor. Kesilmiyor. Ama bütün koro başını aynı anda çevirip sana bakıyor ve sıcaklık bir kat daha artıyor.
{ has_tag("creature_kin") && has_tag("fighter"):
    -> bowed_head
}
-> before_the_fire

// Oyuk Damgalı Kılıçlı: içlerinden biri ne olduğunu biliyor ve kendini sunuyor.
= bowed_head
Sağdaki en arka sırada, boynunda koro ustası yakası olan yaşlı bir kadın susuyor. Sırasından inip külün içinden sana doğru geliyor, diz çöküyor, başını eğiyor. Közü alçalmış, durulmuş. Bekliyor ve korkmuyor.
{ fate_corran == "with": Arkanda Corran dişlerinin arasından bir küfür savuruyor ve arkasını dönüyor. Şimdi ne yaparsan yap, görmüş olmak istemiyor. }
* (struck) [Vur]
    Bir kez vuruyorsun. Çizme altındaki bir kor gibi sönüyor. Yerde gri bir yığın kalıyor, külün geri kalanından hiçbir farkı yok.
    Koro ilahiyi kesmiyor. İçinden bir ses eksik.
    ~ creatures_slain = creatures_slain + 1
    ~ shift_ward(-1)
    { fate_ilse == "with":
        Ilse ne işaret yapıyor ne yazıyor. Yaşlı kadının diz çöktüğü yere bakıyor.
        ~ shift(ilse_trust, -1)
    }
* [Kılıcını indir]
    Kılıcını indiriyorsun. Bir süre sonra kadın yavaşça kalkıp sırasına dönüyor ve ilahiyi ötekilerin geldiği yerden yakalıyor.
    { fate_corran == "with": Kadının geri döndüğünü duyunca Corran yeniden yüzünü çeviriyor. Bir şey demiyor ama son basamağı senin yanında çıkıyor. }
- -> before_the_fire

= before_the_fire
{ has_tag("heal") && has_tag("sense_wards") && has_tag("fire_weak") && fate_ilse == "with":
    -> mender_choice
}
-> fire_knot

// Küldoğan Şifacı: bir cümlelik süre Marit konuşabiliyor.
= mender_choice
* [Ellerini Marit'in közüne koy]
    -> marit_speaks
* [Bırak ilahisini söylesin]
    -> fire_knot

= marit_speaks
Ellerin önde, basamaklardan ona doğru iniyorsun. Her basamak bir öncekinden sıcak, bir Küldoğan için daha ilkinden acıtıyor. # portrait:player:wounded
Avuçlarını omuzlarına bastırıyorsun. Omuzları köz, yakıyor. Bırakmıyorsun, Şifacıların yaptığını yapıyorsun ve dayanabildiğin sürece ona bir bedenin ne olduğundan biraz geri veriyorsun.
Bir nefeslik süre çömez cüppeli, yüzü isli bir kız oluyor. Senin arkana, Ilse'ye bakıyor.
Bir şey söylüyor. Tek bir cümle, hızlı ve alçak sesle; sana değil. Sözlerinden emin olamadan elini çekiyorsun.
Ilse iki eliyle ağzını kapatmış. Ellerini indirdiğinde ağlamıyor. Kardeşinin ne dediğini sana söylemiyor.
~ learn(last_renewal)
~ shift(ilse_trust, 2)
-> fire_knot

// ----------------------------------------------------------------------------

// Marit'in Ateşi.
= fire_knot
Çapa alevin kendisi. Mühür ipliği teknenin içinden, ateşin ortasından yukarı çıkıyor ve yükseldiği yerde kıl kadar incelmiş. Taşa dokunulmadan önce şu ya da bu yolla yeniden düğümlenmesi gerek.
{ has_tag("sense_wards"): Onu neyin ayakta tuttuğunu hissediyorsun. İlahi. Söyledikleri her dizeyle iplik biraz daha geriliyor. }
{ has_tag("ward_blind") && fate_ilse == "with": Ilse koroyu gösterip onlar işaretini yapıyor, sonra alevi gösteriyor. }
-> voices_on_the_fire ->
* [Aleve yakıt ver]
    -> feed_it
* [Külle boğ]
    -> smother_it
* {ilse_can_sing()} [Ilse söylesin]
    -> ilse_sings
* {has_tag("mend_wards") && has_tag("sense_wards") && has_tag("fire_weak")} [Ateşe uzan, ipliği elinle düğümle]
    -> rite_knot

// Yanındaki herkesin ateş hakkında bir fikri var, bir kez söylüyor.
= voices_on_the_fire
{has_company(): Onlara defterde yazanı anlatıyorsun.|Defter bu konuda açık.} Alevi beslersen mühür tutar, koro da içinde söylemeyi sürdürür. Söndürürsen koro susar, ilahileriyle mühre ne kattılarsa o da gider.
{ fate_pip == "with":
    { pip_told_cold:
        Pip hiç yaklaşmadan arka duvardan sesleniyor. "Söndür. Susmak istiyorlar. Görmeyen yok."
    - else:
        "Söndür," diyor Pip. "Baksana şunlara. Susmak istiyorlar."
    }
}
{ fate_corran == "with":
    Corran kapı ağzına, gecenin olduğu yere bakıyor. "Yanan bir ateş, yakılacak iki ateşe bedeldir," diyor. Sonra başını iki yana sallıyor. "Çavuşum öyle derdi. Benden duymuş olma."
}
{ fate_ilse == "with":
    -> ilse_on_the_fire ->
}
{ fate_pip != "with" && fate_corran != "with" && fate_ilse != "with":
    Soracak kimsen yok. Koro söylüyor, sıcaklık gelip gelip yüzüne çarpıyor ve kararı tek başına veriyorsun.
}
->->

// Ilse'nin ne istediği, gerisi için Bekçi'ye ne kadar güvendiğine bağlı.
= ilse_on_the_fire
{
- ilse_can_sing():
    { has_tag("ward_blind"):
        Ilse senin elini alıp kendi boğazına koyuyor, orada tutup gözünün içine bakıyor. Senden izin istiyor.
    - else:
        Ilse yazıyor ve bu kez hiçbir şeyi silmiyor. BIRAK ONU BEN UĞURLAYAYIM. YALNIZ ONU. KITAYI BİLİYORUM. Tahtayı ötekilere değil, sana kaldırıyor. Senden izin istiyor.
    }
- ilse_trust <= 0:
    -> ilse_says_feed
- else:
    { has_tag("ward_blind"):
        Ilse tekneye doğru hayır işareti yapıyor. Sonra koroyu gösterip elini yavaşça açıyor, bir şeyi salıverir gibi.
    - else:
        Ilse yazıyor: BIRAK SUSSUNLAR.
    }
}
->->

// Güveni düşükken Bekçi'nin eski yoldan iyisini yapabileceğine inanmıyor.
= ilse_says_feed
{ has_tag("ward_blind"):
    Ilse alevi gösterip açık elini iki kez aşağı bastırıyor. Bekle. Dokunma. Sonra tekneye sırtını dönüyor.
- else:
    Ilse tebeşir gıcırdayacak kadar bastırarak yazıyor. KENDİLERİNİ BUNA ADADILAR. BOŞA GİTMESİN.
}
->->

= feed_it
Lambandaki yağı tekneye döküyorsun{has_company():, sonra herkesinkini}.{ loft: Balkondan indirdiğin ilahi notalarını da sayfa sayfa atıyorsun.} Bir sıranın ucunu kırıp onu da ekliyorsun.
Alev hepsini alıp yükseliyor. İlahi de onunla yükseliyor, daha gür, daha emin; ateşe en yakın duran Marit hepsinden parlak yanıyor. Yenlerini ellerinin üstüne çekip ipliği sıcağın içinde düğümlüyorsun. Gerilip tutuyor, hiç olmadığı kadar sağlam.
~ shift_ward(2)
{ fate_ilse == "with":
    { ilse_says_feed:
        Ilse alevin yükselişini izliyor. Yüzü değişmiyor.
    - else:
        Ilse dönüp bakmadan apsis basamaklarından inip salondan dışarı çıkıyor. Sen çıktığında tepede oturuyor, tahtası çimenlerin üstünde, yüzü aşağı dönük.
        ~ shift(ilse_trust, -2)
    }
}
{ fate_pip == "with" && not pip_told_cold: Pip bir şey demiyor. Sıcaktan çok uzakta duruyor. }
-> way_out

= smother_it
Yerdeki külü tekneye itiyorsun, ellerinle, çizmelerinle, kucak kucak.{ fate_corran == "with": Corran paltosunu çıkarıp kürek gibi kullanıyor.}{ fate_pip == "with" && not pip_told_cold: Pip kimse söylemeden yanında çalışıyor.}
Alev alçalıyor. Alçaldıkça ilahi inceliyor.
Koro birer birer susuyor. Her biri kenarlarından içe doğru kararıyor, olduğu yere çöküyor ve bir sıranın dibinde bir avuç soğuk kül oluyor. Her biri giderken kafanın içinde bir isim susuyor ve o ismi bildiğini fark ediyorsun. Wenna. Aldith. Aklında tutamayacağın kadar hızlı gelen başkaları.
~ add_name(name_wenna)
~ add_name(name_aldith)
Marit en son kalıyor. Ateş teknede kızıl bir parıltıya inince ilk kez ondan yüzünü çeviriyor ve apsis basamaklarına bakıyor.{ fate_ilse == "with": Kız kardeşine bakıyor.} Sonra o da çöküyor.
İpliği soğumuş teknenin üstünde düğümlüyorsun. Tutuyor, ama içinde daha az şey var.
~ shift_ward(-2)
{ fate_ilse == "with":
    Ilse teknenin dibinde, külün içine diz çöküyor. Bir süre sonra bir avuç alıp cebine koyuyor.
    ~ shift(ilse_trust, 2)
}
-> way_out

// Ilse yeminini bozuyor. Taşın başında söyleyemeyecek.
= ilse_sings
Başını sallıyorsun.
Ilse apsis basamaklarından inip teknenin kıyısına, Marit kadar yakına gidiyor ve tahtasını yere bırakıyor.
Ağzını açıyor, ses gelmiyor. Bir daha deniyor. İkincide gelen ses pürüzlü, çatlak, otuz bir yıldır paslanmış; sonra yavaş yavaş yerine oturuyor. Son İlahinin son kıtası bu, sona ayrılan kıta. Doğrudan aleve söylüyor.
Koro susuyor. Sıralarında ağızları kapalı duruyor, yaşayan birinin sesini dinliyorlar.
Marit de susuyor. Otuz bir yıldır yüzünü döndüğü ateşten ağır ağır dönüp kız kardeşine bakıyor. Ilse gözünü ayırmadan kıtayı sonuna kadar söylüyor.
Sonra Marit sönüyor. Çok sessizce gidiyor, grileşen bir kor gibi. Durduğu yerde hiçbir şey kalmıyor.
Alev küçülüp sakin bir yanışa iniyor; ilk yandığında herhalde bu boydaydı. İpliği içinden geçirip düğümlüyorsun. Tutuyor. Mühür ne güçlenmiş ne zayıflamış.
Ilse tahtasını yerden alıyor. Sesi yine gitmiş, neredeyse tamamen.
~ ilse_voice = false
~ learn_secret("ilse_spoke")
~ shift(ilse_trust, 1)
{ fate_corran == "with": Corran şapkasını çıkarmış. }
{ fate_pip == "with" && not pip_told_cold: Pip ağlıyor, öfkeyle, kimse görmeden yüzünü koluna siliyor. }
-> way_out

// Küldoğan Mühürcü: onları beslemeden tutan bir düğüm, bedelini ellerin ödüyor.
= rite_knot
Kurucuların attığı düğümü hissedebiliyorsun. Ateşin içinden uzun bir ilmek halinde geçiyor ve koronun söylediği her dize onu bir kez çekiyor. Öbür türlü atılsa kimse ilahi söylemeden de kendi kendine tutar.
Ona ulaşmanın tek yolu elini ateşe sokmak.
Ellerini sokuyorsun. # portrait:player:wounded
Düğümü atacak kadar orada tutuyorsun. Sonra ne kadar sürdüğünü hatırlayamıyorsun; yalnızca ilahinin hiç kesilmediğini hatırlıyorsun, bir de düğümün dönüşlerini şaşırmamak için yüksek sesle saydığını.
Ellerini çıkardığında iplik gergin, alev de eski boyunda. Koro hâlâ söylüyor, ama söyledikçe iplik artık çekmiyor.
~ shift_ward(1)
{ fate_ilse == "with":
    Ilse paltosunun eteğini yırtıp ellerini sarıyor, kat kat, sımsıkı. Titremen geçene kadar bileklerini bırakmıyor.
- else:
    Gömleğinden yırttığın şeritlerle ellerini kendin sarıyorsun, beceriksizce. Bu gece ince bir iş için hiçbirine güvenemezsin.
}
-> way_out

// ----------------------------------------------------------------------------

// Türbeden tepeye çıkış ve gecenin tek sessiz anı.
= way_out
Külün içinden salonu geri yürüyorsun. # portrait:none
{
- smother_it:
    Sıralar gri yığınlarla dolu. Aralarından geçiyorsun, tek ses kendi ayak seslerin.
- ilse_sings:
    Koro sıralarında sessiz duruyor. Gidişine dönüp bakmıyorlar.
- else:
    Arkanda koro söylemeyi sürdürüyor.
}
Dışarıda artık gece değil. Gölün üstünde gök kalay rengine dönmüş, tepe çiyden ıslak. # bg:hill
{ fate_pip == "with" || fate_corran == "with" || fate_ilse == "with":
    -> shrine_step
}
-> daylight

= shrine_step
Kapının dışında ortası aşınıp çukurlaşmış bir taş basamak var. Üstüne oturuyorsun, çünkü bacakların öyle istiyor.
* {fate_pip == "with"} [Pip'in yanına otur]
    -> quiet_pip_step
* {fate_corran == "with"} [Corran'ın yanına otur]
    -> quiet_corran_step
* {fate_ilse == "with"} [Ilse'nin yanına otur]
    -> quiet_ilse_step
* [Geçidi tek başına seyret]
    Oturup aşağıda geçidin karanlıktan çıkışını seyrediyorsun, çatı çatı. Bir süre sonra ötekiler gelip arkanda duruyor, sen de kalkıyorsun.
    -> daylight

= quiet_pip_step
{
- pip_told_cold:
    Pip basamağın öbür ucunda oturuyor, dizlerini çekmiş, yüzünü dizlerine gömmüş. Adını söylediğinde kıpırdamıyor.
- pip_told:
    Pip yakınına oturuyor, omzu koluna değiyor.
    "Aşağıda, taşın orada," diyor. "Onun altındaki ateşi söndürseler. O da susar mı?"
    Henüz bilmediğini söylüyorsun. Olsun diyor ve geçidi seyretmeye devam ediyor.
- pip_and_the_choir.pip_lied:
    "Sıcak bir yerde," diyor Pip. Dönüp türbenin kapısına bakıyor. "O anlamda demedin."
    "Hayır," diyorsun.
    Başını sallıyor, sana yaslanıyor; aranızdaki yalanla öylece oturuyorsunuz, güneş doğmadan uyuyakalıyor.
- pip_and_the_choir.corran_tells_pip:
    Pip yanına, Corran'dan uzak tarafa oturuyor. Bir süre sonra dizlerine doğru konuşuyor: "Beni sormuş dedi. Yol boyu." Susuyor. "Bu da bir şey, di mi?"
- else:
    Pip şarkı söyleyebiliyor musun diye soruyor. Pek değil diyorsun. Kendisinin de söyleyemediğini ama yılan balığı ninnisini bildiğini söylüyor, biraz mırıldanıyor, hatırlamadığı yere gelince susuyor.
}
-> daylight

= quiet_corran_step
Corran ağır ağır oturup dirseklerini dizlerine dayıyor.
{
- Learned ? corran_escort:
    "İki oldu," diyor. "Bir, on altımda kapıda. Bir de geçen kış, kendi ayaklarımla." Çizmelerine bakıyor. "İlkinde kendime, kapıdaki bir çocuktum sadece, demiştim."
- bowed_head.struck:
    Yakalı yaşlı kadından hiç söz etmiyor. Onun yerine garnizonun kışlığını anlatıyor, ekmeği, rutubeti; güneş doğana kadar.
- else:
    "Nöbet odasında bahse girerdik," diyor. "Tepe mi söylüyor, rüzgâr mı. Ben rüzgâr dedim, bir aylığımı kaptırdım." Başını iki yana sallıyor. "Çıkıp bakmalıydım."
}
Önce o kalkıyor ve kalkman için elini uzatıyor.
-> daylight

= quiet_ilse_step
Ilse basamakta dimdik oturuyor, tahtası kucağında.
{
- ilse_sings:
    Boğazını temizliyor, deniyor ve eski bir kapı gibi gıcırtılı bir kelime çıkıyor ağzından. Senin adın.
    { has_tag("ward_blind"):
        Sonra boğazına dokunup başını iki yana sallıyor. Elinde kalan tek kıta oydu.
    - else:
        Sonra alışkanlıkla tahtasına yazıyor: TEK KITA. BENDE O KADARI VARDI.
    }
- smother_it:
    Cebinden külü çıkarıp avucunda bakıyor, sonra elini kapatıp geri koyuyor.
    { has_tag("ward_blind"):
        Yavaşça onlar işaretini yapıyor, sonra elini göğsüne yatırıyor.
    - else:
        Yazıyor: ARTIK DİNLENEBİLİRLER. SAĞ OL. Sonra SAĞ OL'u siliyor, çok küçük kalmış gibi, gerisini bırakıyor.
    }
- feed_it:
    Tahtası yüzü aşağı kucağında, hiçbir şey yazmadan oturuyor.
- has_tag("ward_blind"):
    Senin elini alıp avucunu yukarı çeviriyor ve beş harfi yine, yavaşça çiziyor. Sonra parmaklarını harflerin üstüne kapatıyor.
- else:
    Yazıyor: HÂLÂ SÖYLÜYORLAR. Sonra altına, daha küçük: O DA.
}
-> daylight

= daylight
Güneş gölün öbür yakasından doğuyor. Tepeden bütün geçit görünüyor, en üstünde kale, eteğinde köy. # bg:causeway-dawn
{
- smother_it:
    İki yüz yıldır ilk kez arkandaki tepeden duman yükselmiyor. Aşağıda, geçitte insanlar kapılarından çıkmış, gözlerini dikip oraya bakıyor.
- feed_it:
    Arkanda tepeden bir duman sütunu yükseliyor, kalın, gri, dimdik; göl üstünde ta uzaklara kadar eğildiğini görebiliyorsun. Aşağıda, geçitte insanlar başlarını kaldırmış ona bakıyor.
- ilse_sings:
    Arkanda tepeden ince bir duman ipliği yükseliyor, eskisinden çok daha ince, rüzgârda dağılıp gidiyor.
- else:
    Arkanda tepeden, hep yükseldiği gibi, aynı gri duman ipliği yükseliyor.
}
-> dawn

// ----------------------------------------------------------------------------

// Türbede olup bitenlerden sonraki perdenin okuduğu bilgiler.

// Ilse Marit'i ilahiyle uğurlamak isteyebilir: burada, Bekçi'ye yeterince güveniyor ve sesini henüz harcamadı.
=== function ilse_can_sing() ===
~ return fate_ilse == "with" && ilse_trust >= 2 && ilse_voice

// Koro alevine ne oldu: "fed", "smothered", "sung", "knotted", türbeye gidilmediyse "none".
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

// Küldoğan Kılıçlı Marit'in küpünü ateşten çıkardı, yanıklar oyun boyunca kalıyor.
=== function arms_burned() ===
~ return shrine.urn > 0

// Küldoğan Şifacı Marit'in kız kardeşiyle konuşmasına izin verdi.
=== function marit_spoke() ===
~ return shrine.marit_speaks > 0
