// İkinci perde, Duvara Örülmüş Garnizon: kalenin altındaki mahzen, kemik divanı ve Yüzbaşı Hesk'in bağı.

=== vault ===
Alt kat, salonun altında kalenin bir ucundan öbür ucuna uzanıyor. Aldous turbayı burada tutardı, elmaları da, bir gün tamir ederim dediği kırk yıllık sandalyeleri de. # bg:undercroft # portrait:none
En dipte, son turba yığınının arkasında, tuğlayla doldurulmuş bir kemer var. Tuğlalar kaledeki bütün tuğlalardan eski, küçük ve neredeyse kapkara. Onları kim ördüyse aceleyle örmüş. Kilit taşına işaretler kazınmış. Biri onları tuğlalar yerine oturduktan sonra kazımış, bir başkası da keskiyle silmeye uğraşıp yarıda bırakmış.
{ has_tag("barrow_tongue"): Nereye gittiğini artık bildiğin için bir kez daha okuyorsun. YAPMAYIZ DEDİK. }
{ has_tag("keep_lore"): Ailende bu kemerin bir hikâyesi anlatılır. Kalenin ilk yılında garnizon isyan etmiş, Bekçi de bu yüzden onları duvara ördürmüş. Geçitte isyan o gün bitmiş. Büyükannen bunu sana yemeğini yemediğin akşamlar anlatırdı. }
{ fate_corran == "with":
    Corran turba yığınının yanında duruyor. "Garnizona gelen her yeni çocuğa bu kapı anlatılırdı," diyor. "İsyancılar, diri diri tuğlaya örülmüş. Çavuş ilk haftanda seni buraya indirir, bunun önüne dikip öylece bırakırdı. Hayır demenin sonu neymiş, gör diye." Kemere bakıyor. "Mahzen olmaz dedim. Ciddiydim." Yine de yolun kalanını yürüyüp geliyor.
}
{ fate_pip == "with": Pip elmaları bulmuş. Kimse ona dur diyemeden iki cebine birer tane, eline de bir tane almış bile. }
{ fate_ilse == "with": Ilse lambasını kilit taşına doğru kaldırıp uzun süre öyle tutuyor. }
{ has_tag("sense_wards"): Mühür tuğlanın içinden sana doğru geliyor; kuru ve soğuk, yaz ortasında kilerden esen bir cereyan gibi. Öbür tarafta bir şeyi çekiyor. }
{ remembers("walled_garrison"):
    -> known_way
}
-> brickwork

= brickwork
Bir yere gidebilmek için önce şu tuğlaların sökülmesi lazım.
* {fate_corran == "with"} [Tuğlaları Corran söksün]
    Dokunmadan önce bir süre kemere bakıp duruyor. "Garnizon duvarcıları," diyor. "En üst sıradan başlayacaksın, yoksa hepsi tepene iner."
    En üst sırayı kayık kancasının ucuyla tuğla tuğla söküyor ve tuğlaları turbanın yanına, köşeleri gönyesinde, düzgün bir yığın hâlinde diziyor. Sonra bir alt sıra. Hızlı çalışıyor, ağzını açmıyor. İçinden geçilecek kadar bir açıklık oluşunca geri çekiliyor ve önce senin geçmeni bekliyor.
* [Kendin yık]
    { roll_tag("might", 13, strong_tag()):
        { has_tag("stoneskin") || has_tag("force"):
            Omzunu kemerin ortasına dayayıp yükleniyorsun. Harç iki yüz yıldır kupkuru. Birden çöküyor, sen de bir tuğla seliyle birlikte öbür tarafa kayıyorsun{ has_tag("stoneskin"):; üstüne düşen tuğlalar senden önce kırılıyor}.
        - else:
            Alt katın ocağından aldığın ocak demiriyle ortadaki tuğlaları teker teker gevşetiyor, üst sıraları deliğin üstünde ayakta bırakıyorsun. Dayanıyorlar.
        }
    - else:
        Ortadaki tuğlaları vurup düşürüyorsun ve üstteki sıraların oturacak yeri kalmıyor. Başına, omuzlarına iniyorlar. # portrait:player:wounded
        { has_tag("frail"): Alt kat dönmeyi bırakana kadar başın dizlerinin arasında, turbanın üstünde oturuyorsun. }
        { fate_pip == "with": Pip saçındaki tuğla tozunu silkeliyor, gerektiğinden sert. }
    }
- -> stair

// Daha önce buraya inmiş bir Bekçi hangi tuğlayı çekeceğini bilir.
= known_way
Kemere varınca daha düşünmeden avucunu soldaki alçak bir tuğlanın üstüne koyuyorsun. "Bu," diyorsun. # dejavu
Tuğla elinde kalıyor, çevresindekiler de arkasından geliyor. Kemer orada gevşek örülmüş. Bunu bilemezdin, ama biliyordun. # dejavu
Hemen içeride derisi yarılmış bir davul yatıyor. Kasnağının çevresine bir ad boyanmış, sen de lamba oraya ulaşmadan söylüyorsun. DUNSTAN. # dejavu
~ add_name(name_dunstan)
-> stair

// ----------------------------------------------------------------------------

= stair
Kemerin arkasında kayanın içinden aşağı dar bir merdiven iniyor, sola döne döne. Aşağıdan gelen hava kuru ve kıpırtısız; hiçbir şey kokmuyor. # bg:vault
Dipte mahzen açılıyor: uzun, basık, beşik tonozlu. İki duvar boyunca, yerden tonozun kıvrılmaya başladığı yere kadar kemikler sıra sıra istiflenmiş. Uzun kemikler uçları dışarı bakacak biçimde, odun yığını gibi özenle dizilmiş, her yığının tepesine de bir sıra kafatası yerleştirilmiş.
Mahzenin üçte ikisine gelince alçak bir kemer onu boydan boya kesiyor. Arkasında, en uçta, sehpaların üstüne kalkanlar yatırılarak yapılmış bir masa var, masa boyunca da oturmuş karaltılar. Onların gerisindeki dip duvar tuğla. Tuğlanın ortasında bir girinti, girintide de içinden mühür ipliği geçirilmiş bir kafatası.
{ has_tag("sense_wards"): Alt katta hissettiğin çekiş o girintiden geliyor. Mahzendeki her şey ona doğru eğiliyor. }
{ has_tag("cannot_hide"): Çizmelerin son basamakta çınlıyor, mahzen de sesi sana iki kez geri veriyor. Höyük Soyu hiçbir yere sessizce girmeyi beceremedi zaten. }
{ fate_pip == "with": Pip en alt basamakta kalıyor. Kemikten korkmuyormuş, diyor. Sazlıkta kemik her zaman olur. Yine de hep arkana yakın duruyor. }
-> hall

= hall
- (hall_opts)
* [Merdivenin yanındaki tahtayı oku]
    -> muster_roll ->
    -> hall_opts
+ [Mahzen boyunca masaya yürü]
    Feneri alçakta tutup yığınların arasından, mahzenin ortasından yürüyorsun.
    { roll("luck", 13):
        Alçak kemerin yakınında bir yığın yıllar içinde çökmüş, yere saçılmış. Uzun kemiklerin arasında bir askerin kesesi duruyor, derisi boynuz gibi sertleşmiş. İçinde kalenin ilk yılında basılmış dokuz gümüş var. Adamın son maaşıymış, harcamaya da kimse inmemiş. # luck:good
        ~ fortune += 1
        -> found_purse
    - else:
        Geçerken paltonun eteği bir yığının ucuna takılıyor. Tepeden bir kafatası düşüp taşa çarpıyor ve kırılıyor. Ses yere düşen bir küp kadar yüksek, mahzen onu sana iki kez geri yolluyor. # luck:bad
        {
        - fate_corran == "with":
            Corran arkanda olduğu yerde kalakalmış. "İçtimada adamın kafası yere düşürülmez," diyor alçak sesle. Yolun geri kalanını zeminin öbür yanından yürüyor.
            ~ shift(corran_trust, -1)
        - fate_ilse == "with":
            Ilse diz çöküp parçaları yığının dibinde küçük bir öbek hâlinde topluyor. Kalkarken uzattığın eli tutmuyor.
            ~ shift(ilse_trust, -1)
        - else:
            Parçaları toplamak için çömeliyorsun. Keskin bir kemik kenarı başparmağının etini açıyor. Bu kadar küçük bir kesik için fazla kanıyor. # portrait:player:wounded
        }
    }
    -> the_rising

// Şans, ölü bir askerin maaşını çıkarır karşına. Alıp almamak Bekçi'nin seçimi.
= found_purse
* [Keseyi al]
    Keseyi paltona koyuyorsun.
    ~ spoils = spoils + 1
    {
    - fate_corran == "with":
        Corran kesenin cebine girişini izliyor. "O bir adamın maaşıydı," diyor, gerisini getirmiyor.
        ~ shift(corran_trust, -1)
    - fate_ilse == "with":
        Ilse aldığını görüyor. Bir an çökmüş yığına bakıyor, sonra senden önce yürüyüp gidiyor.
    }
* [Olduğu yerde bırak]
    Keseyi kemiklerin arasına, adamın bıraktığı yere geri koyuyorsun.
    {
    - fate_corran == "with":
        Corran kısaca başını sallıyor; bir çavuşun, bir iş usulünce yapıldığında salladığı gibi.
        ~ shift(corran_trust, 1)
    - fate_ilse == "with":
        Ilse yanından geçerken iki parmağıyla yığına dokunuyor.
        ~ shift(ilse_trust, 1)
    - fate_pip == "with":
        Pip'in gözü kesedeydi. Geri koyuşunu izliyor, ondan sonra sana biraz daha yakın yürüyor.
        ~ shift(pip_trust, 1)
    }
- -> the_rising

= muster_roll
Merdivenin dibinde bir kancaya asılı, siyaha boyanmış bir tahta var, üstünde beyazla yazılmış adlar. GÖL KAPISI NÖBETÇİLERİ. İki sütunda kırk ad, her birinin yanında bir işaret. Biri sonunda burada yoklama almış ve her adam cevap vermiş. # portrait:none
Son ad ötekilerden küçük bir yazıyla en alta sıkıştırılmış. DUNSTAN ORR, DAVULCU. ON DÖRT YAŞINDA.
~ add_name(name_dunstan)
{ fate_pip == "with":
    "On dört," diyor Pip, sen okuyunca. Parmaklarıyla sayıyor. "Benden üç büyük." Gidip duvar boyundaki yığınlara, on dört yaşında bir oğlanın boyu hizasına bakıyor. Onunkileri seçmeye çalışıyor.
}
{ fate_corran == "with": Corran iki sütunu da parmağıyla yavaş yavaş okuyor, yoklamayı denetleyen bir çavuş gibi. Davulcuda duruyor ve bir şey söylemiyor. }
{ fate_ilse == "with":
    { has_tag("ward_blind"):
        Ilse avucunu tahtaya, adların üstüne koyuyor ve kısa bir dua okuyacak kadar orada tutuyor.
    - else:
        Ilse boş tahtasına DUNSTAN ORR yazıyor ve silmiyor.
    }
}
->->

// Garnizon ayağa kalkıyor.
= the_rising
Mahzenin ortasına geldiğinde yığınlar kıpırdıyor. # portrait:bonewretch:calm
Önce tepeden başlıyor. Bir kafatası yığından yuvarlanıyor, altındaki uzun kemikler kayıp dışarı çıkıyor ve kemikler havada, hızla ve hiç ses çıkarmadan birbirini bulup birleşiyor. Bu, iki duvar boyunca her yerde aynı anda oluyor. Bittiğinde mahzen boyunca iki yanında, iki saf hâlinde askerler dikiliyor. Kemikten yapılmışlar, insan biçiminde; tokalarının olduğu yerlerde pas izi var.
Hepsi birden hazırola geçiyor. Önce topuklar, sonra eller; bir sehpa dolusu sırık devrilmiş gibi bir ses çıkıyor.
Yüzleri sana dönük, teftişte subayın karşısına dikilen askerler gibi.
~ learn(creatures_were_people)
{ fate_corran == "with": Yanında Corran'ın topukları birleşmiş. Kendi isteğiyle yapmadı bunu. }
{ has_tag("hear_creatures"): Sessizliğin altında sayı sayıyorlar: hat boyunca birden kırka, sonra geri; sonra sayıların yerine adlar, sonra yine sayılar. }
{ has_tag("speak_creatures"): En yakındakine bunun hangi nöbet olduğunu soruyorsun. Ses gelmeden çenesi kıpırdıyor. "Sonuncusu," diyor. }
{ has_tag("keep_lore"): Büyükannen onlara isyancı derdi. Kasabada asılan isyancılar gördün, hiçbiri böyle dikilmezdi. }
{ has_tag("creature_kin") && has_tag("fighter"):
    -> bowed_head
}
{ has_tag("cannot_hide") && has_tag("hidden_paths"):
    -> one_of_their_own
}
-> court

// Oyuk Damgalı Kılıçlı: içlerinden biri ne olduğunu biliyor ve kendini sunuyor.
= bowed_head
Ön safın ucunda, köprücük kemiğine çavuş zinciri paslanıp yapışmış bir asker saftan çıkıyor. Zeminden geçip yanına geliyor, tek dizinin üstüne çöküyor, kafatasını eğiyor ve öyle kalıyor.
{ fate_corran == "with": Arkanda Corran küfredip yüzünü duvara dönüyor. Vuruşunu görmeye dayanamıyor; önünde diz çöktükleri türden bir şey olmanı görmeye de. }
* (struck_down) [Vur]
    Bir kez vuruyorsun. Asker yerde dağılıp duvardaki yığınlardan farksız bir kemik yığınına dönüyor, saf da onun durduğu yeri kapatıyor.
    ~ creatures_slain = creatures_slain + 1
    ~ shift_ward(-1)
    { fate_ilse == "with":
        Ilse yığına, sonra sana bakıyor. Hiçbir şey yazmıyor.
        ~ shift(ilse_trust, -1)
    }
* [Silahını indir]
    Silahını indiriyorsun. Asker eklem eklem doğruluyor, saftaki yerine dönüp yeniden hazırola geçiyor.
    { fate_corran == "with": Corran dönünce saftaki çavuşa uzun uzun bakıyor, sonra sana. Ne düşündüğünü kendine saklıyor. }
- -> court

// Höyük Soyu Gölge: seni görmeden edemiyorlar ve kendilerinden biri sanıyorlar.
= one_of_their_own
Ön saftaki yaşlı bir asker kafatasını çevirip sana bakıyor. Yüzüne, yapına, duruşuna bakıyor. Bu garnizonun yarısı höyük tepelerinden inmişti. Seni kendilerinden biri sanıyor.
Adımını bozup başıyla işaret ediyor. Gel.
Soldaki yığınların arkasında, kimsenin bakmayacağı yerde alçak bir kapı aralığı var. İçeriden, kemerdekinden yeni tuğlalarla örülmüş. Yanındaki duvara sıra sıra, sayısız çentik kazınmış. Asker elini tuğlaya, sonra göğsüne koyup başını iki yana sallıyor.
Bir çıkış kazmışlar. Sonra kendi elleriyle yeniden örmüşler, çünkü oradan geçmek nöbet yerini terk etmek olurdu.
Bu kalenin altındaki dehlizleri yaşayan herkesten iyi bilirsin. Bu dehliz eski kapı kulesinin altına çıkıyor. Tuğlalar bu taraftan bir dakikada sökülür.
Asker safına dönüyor.
-> court

// ----------------------------------------------------------------------------

= court
Alçak kemerin altından geçiyorsun. Lentosu tek, uzun bir taş; ortasından çatlamış ama dayanıyor. # portrait:none
Masada yedi kişi oturuyor. Başta ötekilerden iri biri var, kaburgalarının üstünde bir subay kuşağının paçavraları. Başı yok. Başı arkasındaki duvarda, girintide. Sağ eli masadaki bir kâğıdın üstünde dümdüz duruyor, kâğıdın yanında da kınında bir kılıç.
Ses geldiğinde girintiden geliyor. Kuru bir ses, yükselmeden her yere ulaşıyor.
"Hesk, Göl Kapısı nöbetçilerinin yüzbaşısı. Bu divan duvar örüldüğünden beri toplantıdadır. Bir emrin hesabını veren çıkana dek de dağılmaz. O hesap verilmeden hiçbir canlı bu divanı geçip girintiye varamaz."
~ add_name(name_hesk)
{ fate_corran == "with":
    -> corran_called
}
-> warden_called

= corran_called
Girintideki boş göz çukurları senin üstünden geçip gidiyor. "Sen. Asker. Öne çık."
Corran öne çıkıyor. Bunu önce ayakları yapıyor, gerisi daha razı olmadan. Sonra masanın önünde hazırolda duruyor: nişanları sökülmüş bir paltonun içinde iri, kır saçlı bir adam. Başına ne geldiğini çok iyi bildiği yüzünden okunuyor.
{ has_tag("distrusted"): Sana bakmıyor. Seni buradan en çabuk hangi söz geçirecekse onu söyleyeceğini bekliyor. }
* [Bırak o cevap versin]
    -> trial
* [Önüne geç, sen cevap ver]
    -> shield
* {not has_tag("no_combat")} [Silahını çek, girintiye yürü]
    -> fight_court

= shield
Onunla masanın arasına giriyorsun. "Buraya ben istedim diye indi," diyorsun. "Bekçi benim. Neyin hesabını soracaksanız bana sorun."
{ corran_trust >= 1:
    Corran elini omzuna koyup seni kenara çekiyor, kaba olmadan. "Sağ ol," diyor. "Ama bu benim hesabım. Yeterince sırtımda taşıdım."
    ~ shift(corran_trust, 1)
    -> trial
}
Corran ses etmiyor. Geri çekilip gözlerini masanın üstündeki duvara dikiyor, yüzü kapanıyor.
"Öyleyse bizi mühürleyen Bekçinin hesabını sen ver," diyor ses.
-> warden_trial

// ----------------------------------------------------------------------------

// Corran'ın yargılanması. Bekçiye bu gece ne anlatmış olursa olsun, ölülere hepsini anlatır.
= trial
"Adın ve görevin," diyor ses.
"Corran Vey. Göl Kapısı'nda çavuş, geçen kışa kadar." Duruyor. "O günden beri asker kaçağı."
"Sana bir emir verildi." Soru değil bu. "Neydi, söyle."
{ fate_pip == "with":
    -> pip_at_trial
}
-> corran_speaks

= pip_at_trial
Corran dönüp bakıyor, Pip'i görüyor ve yüzünden bir şey çekilip gidiyor.
"Kızı buradan çıkar," diyor sana, alçak sesle. "Ne olur."
* (sent_up) [Pip'i merdivenden yukarı gönder]
    Gidip merdivenin başında beklemesini söylüyorsun. Sana bakıyor, Corran'a bakıyor, sonra gidiyor; ağır ağır, geçerken en alt basamağa bir tekme atarak. Yukarıda, gözden uzak bir yere oturduğunu duyuyorsun.
    -> corran_speaks
* [Kalsın]
    Göndermiyorsun. Pip olduğu yerde kalıyor. Corran bir an daha sana bakıyor, sonra masaya dönüyor, çünkü divan bekliyor.
    -> corran_speaks

= corran_speaks
{ Learned ? corran_escort:
    Bunu sana bu gece bir kez anlattı. Şimdi onlara anlatıyor, hazırolda, bu sefer hiçbir şeyi atlamadan.
- else:
    Anlatırken gözlerini masanın üstündeki duvardan ayırmıyor.
}
"Geçen kış reis beni çağırttı. Taşa inecek bir yolcu vardı, yanında yürüyecek bir asker istiyordu. Emir reisin damgasıyla geldi, çavuş da bendim. Gittim."
"Sazlıktan bir kadındı, zayıf, mavi şallı. Adı Nell'di. Bu adı bugüne kadar kimseye söylemedim. Hakkım yok sanıyordum."
"Direnmedi. Kızının karnı doyacak mı diye sordu. Geçitte sordu, merdivende sordu, inerken her sahanlıkta sordu, ben de her seferinde evet dedim. Taşın başında reisin kâtibi kolundan tuttu. Bir kez daha sordu, evet dedim, yukarı tek başıma çıktım."
"Sabah olunca anladım ki yine yapardım. Beni çağırtsa giderdim. Ben de o çağırtmadan kapıdan çıkıp gittim."
"Ondan önce," diyor ses.
Corran'ın çenesi kasılıyor. "On altı yaşındaydım. İlk kışım. Koronun kızlarından biri taşın durduğu odaya girdi, kapıda ben duruyordum. Kapalı tut dediler, arkasından kapıyı kapalı tuttum." Soluğunu bırakıyor. "Hepsi bu."
{ has_tag("sense_lie"): Bütün bunların içinde tek bir yalan yok. }
{ not (Learned ? corran_escort):
    ~ learn(corran_escort)
    ~ learn_secret("corran_confessed")
    ~ shift(corran_trust, 1)
}
{ fate_pip == "with" && not pip_at_trial.sent_up:
    -> heard_trial
}
-> after_confession

// Pip annesinin adını divanda duydu.
= heard_trial
Pip yerinden kıpırdamamış. Hepsini duydu: şalı, adı, annesinin sorup durduğu soruyu.
{ pip_trust < 1:
    -> heard_cold
}
Arkandan dolanıp Corran'la arasında sen kalacak şekilde yerleşiyor, paltonun arkasını avuçlayıp sıkı sıkı tutuyor. Ağlamıyor. Corran'ın ensesine bakıyor ve gözünü ayırmıyor.
~ shift(pip_trust, 1)
-> after_confession

// Gerçeği ölülerin divanından duydu, yanında güvendiği kimse yokken. Şafakta kaçacak.
= heard_cold
Pip hepinizden geri geri uzaklaşıyor; mahzen boyunca, iki kemik safının arasından merdivene kadar. En alt basamağa oturup kollarını dizlerine doluyor ve orada kalıyor. Mahzenin elverdiği en uzak yerden hepinizi izliyor.
-> after_confession

= after_confession
{ fate_pip == "dead" && door_outcome() == "listened":
    -> gate_was_nell
}
-> before_verdict

// Pip kapıda öldü. Onu alan şey, Corran'ın aşağı indirdiği kadındı.
= gate_was_nell
Kapıdaki şeyi düşünüyorsun, elindeki ucuz teneke yüzüğü. Corran onu Pip'i alırken gördü. O şeye hâlâ bir ad vermedi.
* [Kim olduğunu söyle]
    Orada, divanın önünde söylüyorsun. Seni hazırolda sonuna kadar dinliyor. Bitirdiğinde gözlerini yumuyor, yeniden açıyor ve "Sağ ol, Bekçi," diyor; ondan daha önce hiç duymadığın bir sesle.
* [Bilmesin]
    Bir şey demiyorsun. Divan ne karar verirse versin, bu gece bunu da sırtlanması gerekmiyor.
- -> before_verdict

= before_verdict
{ fate_ilse == "with":
    -> ilse_stands
}
-> verdict

// Ilse onun yanında durur; güveni yeterliyse kendi yaptığını da divana anlatır.
= ilse_stands
Ilse yanından ayrılıyor, zemini geçip masanın önüne, Corran'ın yanına geliyor. Ona bakmıyor. # portrait:ilse:calm
{ ilse_trust >= 1 && not (Learned ? ilse_sang):
    { has_tag("ward_blind"):
        Avucunu önce göğsüne, sonra boğazına koyuyor; ardından onlar işaretini yapıp aşağıyı, zeminin içinden taşı gösteriyor.
        Corran ellerini izliyor. "Koro kızı," diyor yavaşça. "Öbür kardeş. Onu ilahiyle taşa uğurlayan." Ilse bir kez başını sallıyor.
    - else:
        Tahtasına yazıyor, divan okuyabilsin diye önce girintiye doğru tutuyor, sonra sana çeviriyor.
        MARIT KIZ KARDEŞİMDİ. KURA BANA ÇIKMIŞTI, YERİME O GİTTİ. ONU İLAHİYLE TAŞA UĞURLADIM. KAPIYI O TUTTU.
        Corran, Ilse'nin omzunun üstünden okuyor. "O sendin demek," diyor. Ilse bir kez başını sallıyor.
    }
    ~ learn(last_renewal)
    ~ learn(ilse_sang)
    ~ add_name(name_marit)
    ~ shift(ilse_trust, 1)
- else:
    Tahtasını göğsüne bastırmış, onun yanında duruyor ve hiçbir şey yazmıyor.
}
-> verdict

= verdict
"Divan onu dinledi," diyor ses. "Lehine kim konuşur? Aleyhine kim?"
İki saftaki bütün kafatasları sana dönüyor. Onu buraya sen getirdin.
* [Lehine konuş] # check:presence:13
    -> defended
* [Aleyhine konuş]
    -> accused
* {has_tag("barrow_tongue") && can_persuade()} [Onun vekili ol, höyük diliyle konuş]
    -> advocate

= defended
"Reddetmesi gereken bir emre uydu," diyorsun. "Bu mahzendeki kırk kişi dışında, gelmiş geçmiş her asker de öyle yaptı. Sabah olunca yanlış olduğunu anladı, çekip gitti ve o günden beri her gün bunu taşıyor. Soracağınızı bile bile buraya indi ve size hepsini anlattı. Bırakın yukarı çıksın, kalan ömrünü daha iyi kullansın."
{ roll_tag("presence", 13, "persuade"):
    Masadaki yedi kişi baş başa veriyor. Kuru yaprak hışırtısına benzer bir ses geliyor. Sonra subayın eli kâğıda bir kez vuruyor.
    "Yukarı çıkabilir," diyor ses. "Nöbetini daha iyi tut, Çavuş."
    Sen koluna dokunana kadar Corran kıpırdamıyor. Sonra geri çekilip yanına geliyor ve kemerden beri tuttuğu anlaşılan bir nefesi bıraktığını duyuyorsun.
    ~ shift(corran_trust, 2)
- else:
    Yarıya gelmeden sesinin inceldiğini duyuyorsun. Ricaya gelmiş bir Bekçi gibi konuşuyorsun, masa da bunu duyuyor.
    Yedisi uzun süre baş başa veriyor. Subayın eli sonunda kâğıda iniyor, ağır ağır.
    "Yukarı çıkabilir," diyor ses. "Bize anlattıkları için. Bekçi'nin nutkuna gerek yoktu."
    Corran geri çekilip yanına geliyor. İşin ne kadar az kalsın öbür yana döneceğini o da duydu. Sana bakmıyor.
    { difficulty == "black":
        Mahzenden geri çıkarken, inerken durduğundan bir adım daha uzakta yürüyor.
    - else:
        ~ shift(corran_trust, 1)
    }
}
{ heard_trial && not heard_cold: Pip paltonu bırakıyor. }
-> after_court

= accused
"Bir kadını taşa kadar indirdi, yol boyu da ona yalan söyledi," diyorsun. "Sonra kaçtı, kızını köyün insafına bıraktı. Siz askersiniz. Bunun ne demek olduğunu bilirsiniz. Hükmünü verin."
Corran gözünü kırpmıyor. Hazırolda durup dinliyor.
Yedisi baş başa veriyor. Ses yeniden geldiğinde çok alçak.
"Biz reddettik, o itaat etti. Nöbet devredilene dek bizimle nöbet tutacak."
Corran başını sallıyor. "Yerinde bir hüküm," diyor; sana değil, masaya. "Tutarım."
~ shift(corran_trust, -2)
* [Bırak tutsun]
    -> kept_watch
* [Seninle yukarı çıkmasını emret]
    -> ordered_up

// Aşağıda garnizonla kalır. Kendisi seçti, Bekçi de izin verdi.
= kept_watch
Bir şey demiyorsun. Corran topuğunun üstünde geri dönüyor ve hat boyunca arka safın ucuna, bir davulcunun duracağı yerin yanına yürüyor. Şapkasını çıkarıp koltuğunun altına alıyor. İki yanındaki kemikler kıpırdamıyor.
~ set_fate("corran", "left")
-> after_court

// Yukarı çıkar, çünkü ona emir verildi. Korktuğu şey de buydu zaten.
= ordered_up
"Çavuş," diyorsun. "Taşta sana ihtiyaç var. Arkama geç."
Sen sözünü bitirmeden dönmüş bile. Arkana geçiyor ve gözleri ileride, kendisine söylenecek bir sonraki şeyi bekleyerek orada duruyor.
"Bekçi," diyor girintideki ses. Yorgun geliyor. "Nasıl istersen."
~ shift(corran_trust, -1)
-> after_court

// Höyük Soyu Arabulucu: divanın kendi hukuk dili, ona geri söyleniyor. Dövüşemeyen bir Bekçi için tek yol bu.
= advocate
Höyük diliyle cevap veriyorsun; halkının bayram günleri tepelerin altına inip ölülerle hesaplaşırken konuştuğu eski hukuk diliyle. Divan iki yüz yıldır bu dili yaşayan birinin ağzından duymadı. Masadaki yedi kişi taş kesiliyor.
{ trial:
    Corran'ın masum olduğunu ileri sürmüyorsun. Bu divanın onu itaatinden ötürü yargılayamayacağını ileri sürüyorsun. Zira burada oturan her adama bir emir verilmiş, her biri o emri reddetmiştir. İçlerinden hiçbiri itaatin bedelini bilemez, yalnızca reddetmenin bedelini bilir. Hayır diyenlerin divanı hayır diyeni yargılar. Evet diyeni yargılayamaz. Ona ancak acıyabilir.
- else:
    Onları duvara ören Bekçi adına cevap vermek yerine nöbetçilerin vekili olarak ayağa kalkıyor, davalarını kendi divanlarında savunuyorsun: Kendilerine bir emir verilmiştir. O emri reddetmişlerdir. Beslemeyi reddettikleri bir taşın başında iki yüz yıl beklemiş olmaları, çekilmiş bir cezadır.
}
Yedisi uzun süre baş başa kalıyor.
Sonra subayın eli kâğıttan kalkıyor. Sayfayı alıp girintiye doğru kaldırıyor, ses de onu baştan sona, tek düze ve ağır ağır okuyor. Ardından reddedenlerin yoklamasını alıyor. İşe, cevaplarını emrin üstüne yazıp Bekçiye geri götüren çavuştan başlıyor. Wat Ivory. Kırk ad, her biri cevap veriyor.
~ add_name(name_wat)
{ trial:
    "Yukarı çıkabilir," diyor ses. "Bizden kimseye acımamız istenmedi. Acıyabildiğimizi şimdi gördük."
    ~ shift(corran_trust, 2)
}
-> after_court

// ----------------------------------------------------------------------------

// Yargılanacak asker yoksa divan, emri veren makamın sahibi olarak Bekçiyi yargılar.
= warden_called
Girintideki boş göz çukurları seni buluyor. "Bekçi. Bu mahzeni senin makamın mühürledi. Hesabını ver."
* [Hesabını ver]
    -> warden_trial
* {not has_tag("no_combat")} [Silahını çek, girintiye yürü]
    -> fight_court

= warden_trial
"Size ne emredildi, bilmiyorum," diyorsun. "Bildiğim, yapmadığınız. Bir Bekçi de bu yüzden sizi duvara ördü, kale de o günden beri bunun üstünde duruyor."
"Öyleyse şunu cevapla," diyor ses. "O haklı mıydı?"
* ["Hayır. O haksızdı, siz reddetmekte haklıydınız."] # check:presence:13
    "O haksızdı," diyorsun. "Siz haklıydınız."
    { roll_tag("presence", 13, "speak_creatures"):
        Yedisi de kıpırdamıyor. Duvarlar boyunca saflar biraz daha dikleşiyor.
        "İki yüz yıl," diyor ses, "ve bunu söylemek için buraya inen olmadı."
        -> sword_offered ->
        { fate_ilse == "with":
            Ilse'nin tebeşiri kıpırdıyor, duruyor. Bir süre sana bakıyor.
            ~ shift(ilse_trust, 1)
        }
    - else:
        Fazla çabuk çıkıyor ağzından. Kulağa nasıl geldiğini sen de duyuyorsun: Bekçi paltosunun içinden bir Bekçi özrü, mühür de hâlâ masanın arkasındaki duvarda.
        "Her Bekçi'nin bir sözü vardı," diyor ses. "Bizi duvara öreninki pek çoktu."
        Saftaki en yakın adam uzanıp bileğini kavrıyor. Eli soğuk ve çok sert. Ses bırakmasını söyleyene kadar tutuyor. Tenindeki dört beyaz iz bir saat geçmiyor. # portrait:player:wounded
        { fate_ilse == "with": Ilse'nin tebeşiri olduğu yerde kalıyor. }
    }
* ["Kaleyi iki yüz yıl ayakta tuttu."]
    "Taşı tuttu," diyorsun. "Kale hâlâ yerinde. Köy de."
    "Öyle," diyor ses. Sonra saflara dönüyor: "Yol verin."
* {has_tag("barrow_tongue") && can_persuade()} [Nöbetçilerin vekili ol, höyük diliyle konuş]
    -> advocate
- -> after_court

// Divan, Bekçi'ye yüzbaşısının kılıcını verir.
= sword_offered
Masanın başında subayın eli kâğıttan kalkıyor. Yanındaki kılıcı bulup tahtaların üstünden sana doğru bir karış itiyor, sonra kıpırdamadan duruyor.
->->

// Bekçi girintiye kadar dövüşerek ilerler. Kırılırlar, yeniden kalkarlar, ama bu kadarı yeter.
= fight_court
{ has_tag("fighter"):
    Silahın elinde, masaya yürüyorsun.
- else:
    Alt kattan aldığın ocak demiriyle masaya yürüyorsun. Elinde ne varsa o.
}
{ fate_corran == "with":
    Corran kayık kancasını alçakta tutarak seninle geliyor. Başka ne olursa olsun, seni oraya yalnız sokmaz.
    ~ shift(corran_trust, 1)
}
Saflar masanın önünde kapanıyor. Yavaşlar, ama çok kalabalıklar.
{ roll_tag("might", 13, "fighter"):
    { has_tag("fighter"):
        İçlerinden sana öğretildiği gibi geçiyorsun. Silahının altında dağılıyorlar, sen sehpalara varmadan zemin kemikle örtülüyor.
    - else:
        Omzunla ve ocak demiriyle kendine yol açıyorsun. Parça parça geri düşüyorlar ve sehpalara varıyorsun.
    }
- else:
    Etrafını sarıyorlar. Bir şey kaburgana, bir başkası koluna iniyor. Sehpalara vardığında ocak demirini ancak kaldırabiliyorsun. # portrait:player:wounded
}
~ creatures_slain = creatures_slain + 1
~ shift_ward(-1)
{ cls == "mender":
    ~ blood_spilled = true
}
{ has_tag("bloodoath"): Şifanın ellerinden çekildiğini hissediyorsun. İskelette kan olmaz, ama eski kural buna bakmaz. Artık kimseyi geri getiremeyeceksin. }
{ fate_ilse == "with":
    Ilse kemerin altında kalmış. Yerdeki kemiklerin yeniden birbirini toplamaya başlamasını izliyor, tebeşirini cebinde tutuyor.
    ~ shift(ilse_trust, -1)
}
"Yeter," diyor girintideki ses, saflar da duvarlara çekiliyor.
-> after_court

// ----------------------------------------------------------------------------

= after_court
Duvarlar boyunca saflar rahata geçiyor.{ not advocate: Masada subay elini kâğıttan kaldırıp yanına, düz bırakıyor.} # portrait:none
{ fate_pip == "with" && not heard_trial && warden_knows_nell():
    -> pips_question
}
-> seal

// Bekçi Nell'in nereye gittiğini artık bildiğine göre Pip soruyor.
= pips_question
{ pip_at_trial.sent_up:
    Ortalık sessizleşince Pip merdivenden iniyor. Corran'ın yüzüne bakıyor, sonra seninkine. Aptal bir çocuk değil.
    "Annemle ilgiliydi," diyor. "Değil mi? Söyledikleri."
- else:
    Pip safın boyunca yürüyor, başını kaldırıp kafataslarına bakıyor.
    "Bizim için ayağa kalktılar," diyor. "İnsanmışlar. Geçittekiler gibi." Dönüyor. "Annem yolcu gitti. O da şimdi onlardan biri mi? Biliyorsun. Bildiğin yüzünden belli."
}
* [Ona gerçeği söyle]
    -> told
* (vault_lie) ["Sıcak bir yerde, Pip."]
    "Sıcak bir yerde," diyorsun. "Yoluna gitti, o kadar."
    Pip sana bakıyor, sonra karanlıkta hazırolda duran kemik askerlerin dizisine. Sonra başını sallıyor.
    -> seal
* (corran_says_it) {Learned ? corran_escort && fate_corran == "with"} [Corran'a bak]
    Corran baktığını görüyor. Gelip Pip'in önüne çömeliyor; şimdi boyu uzun olan Pip.
    { pip_at_trial.sent_up:
        Divana anlattığını ona da anlatıyor. İkincisinde daha kötü, daha yavaş anlatıyor, adı da atlamıyor.
    - else:
        Anlatıyor. Geçen kış reisin sözüyle annesini taşa kadar indirmiş, yol boyu da ona kızının karnının doyacağını söylemiş.
    }
    Pip sonuna kadar dinliyor. Sonra "Evet demişsin. Her seferinde," diyor. Corran, "Dedim," diyor. Pip ondan uzaklaşıp gelip senin yanında duruyor ve orada kalıyor.
    ~ shift(corran_trust, 1)
    ~ shift(pip_trust, 1)
    -> seal

= told
"Geçen kış taşa indi," diyorsun. "Bir daha yukarı çıkmadı. Aşağı inenler sonra geri geliyor, ama başka türlü. Bunlar gibi değil. Çan gecelerinde geçitten yukarı yürüyorlar. Bence o da onlardan biri."
{ pip_trust < 1:
    -> told_cold
}
Pip iki safın arasında kıpırdamadan duruyor. Sonra gelip sana yaslanıyor, sen de elini sırtına koyuyorsun. Garnizon ikinizin başında hazırolda duruyor ve bakmıyor.
"Üşümekten nefret eder," diyor Pip sonunda, paltonun içine. "Hep nefret ederdi üşümekten."
~ shift(pip_trust, 2)
-> seal

// Gerçeği güvenmediği birinden duydu. Şafakta kaçacak.
= told_cold
Pip gözünü dikip sana bakıyor. Sonra gidip merdivenin en alt basamağına, sırtı hepinize dönük oturuyor ve siz gidene kadar orada kalıyor.
-> seal

// ----------------------------------------------------------------------------

// Masadaki emir ve arkasındaki bağ.
= seal
{ advocate:
    Emri masadan alıyorsun. Okunduğunu duydun.
- else:
    Kâğıdı subayın elinin yanından alıyorsun.
}
Kâtip yazısı; sade ve iri, içtima alanında yüksek sesle okunsun diye yazılmış. # bg:vault
BEKÇİNİN EMRİDİR. YÜZBAŞI HESK NÖBETÇİLERİ BOĞULMUŞLAR YOLU'NA İNDİRECEK, ANNIS CRANE'İN HANESİ VE ÖTEKİLER OLMAK ÜZERE BALIKÇI HANELERİNİ SU SALINANA DEK ORADA TUTACAKTIR. TAŞ, ONLARIN ADAĞIYLA BAĞLANACAKTIR.
Altında, başka bir elden, daha ağır: YAPMAYIZ DEDİK. HESK.
Onun da altında, yine kâtibin elinden: REDDETTİKLERİ İÇİN NÖBETÇİLER MAHZENİ BEKLEYECEKTİR. KALENİN BİRİNCİ YILINDA BEKÇİ URE ELİYLE MÜHÜRLENMİŞTİR.
~ learn(founders_pact)
~ learn(walled_garrison)
~ add_name(name_annis)
Balıkçı ailelerini boğmayı reddetmişler. Kurucular da işi görecek başka birini bulmuş, bu adamları reddettikleri için duvara örmüş ve bundan da bir mühür çıkarmışlar.
{ fate_corran == "with": Corran senin omzunun üstünden okuyor. "İsyancılar," diyor, çok alçak sesle. "Otuz yıl yeni gelen çocuklara bunların isyancı olduğunu anlattım." }
{ has_tag("ancestral_guilt"):
    -> ure
}
-> after_order

// Kale Soyu: onları duvara ören Bekçi aileden biriydi.
= ure
Ure. Büyükannenin taşıdığı ad, onun büyükannesinin de. Akşam yemeğinde sana anlattığı hikâye bu kâğıdın hikâyesiymiş.
{ fate_ilse == "with": Ilse okuyuşunu izliyor. }
* [Son satırı divana yüksek sesle oku]
    "Bekçi Ure eliyle mühürlenmiştir," diye okuyorsun, girintiye ve saflara. "Benim ailemdendi. Bunun için özür dilerim."
    { fate_ilse == "with":
        Ilse gelip sen bitirene kadar omzunun dibinde duruyor.
        ~ shift(ilse_trust, 1)
    }
* [Ad görünmesin diye kâğıdı katla]
    Kâğıdın altını içeri katlıyorsun, son satır gizleniyor. Masaya öyle geri bırakıyorsun.
    { fate_ilse == "with":
        Ilse bunu görüyor. Önünden uzanıp kâğıdı açıyor, düzgünce yayıyor ve uzaklaşıyor.
        ~ shift(ilse_trust, -2)
    }
* [Olduğu gibi geri koy]
    Kâğıdı masaya, yüzbaşının elinin altına geri bırakıyorsun.
- -> after_order

= after_order
{ has_tag("barrow_tongue") && has_tag("read_wards"):
    -> burial_wards
}
-> sword

// Höyük Soyu Mühürcü: girintinin çevresinde höyük yazısıyla gömü mühürleri.
= burial_wards
Girintinin çevresinde, başka kimsenin fark edemeyeceği kadar küçük, tuğlaya höyük yazısıyla gömü mühürleri kazınmış. Senin halkın tepelerin altındaki her mezarın üstüne aynı işaretleri kazır. Bunlar aceleyle, bıçakla, kötü ışıkta kazınmış.
BURADA YÜZBAŞI IVO HESK'İN NÖBETÇİLERİ MAHZENİ BEKLER. BİZE VERDİĞİ SON EMİR: OTURUN ÇOCUKLAR. HAYIR DEDİK. VERECEĞİM SON EMİR BUDUR.
Altında, daha küçük: BUNU GIL SAYER KAZIDI. NÖBETÇİLERİN SONUNCUSU.
~ add_name(name_gil)
Halkın ölülerini nasıl okursa öyle, iki kez ve yüksek sesle okuyorsun, sonra yüzbaşının tam adını girintiye söylüyorsun. Kafatası kıpırdamıyor. İçinden geçen iplik çok az geriliyor.
-> sword

// Yüzbaşının kılıcı.
= sword
Yüzbaşının kılıcı masada, elinin yanında duruyor. Kınının ağzı yeşile çalmış. Kabzası gümüş telle sarılı, tel hâlâ parlak.
* [Kılıcı al]
    { sword_offered:
        Kılıcı masadan kaldırıyorsun. Yüzbaşının eli, kılıcı bıraktığı yerde açık duruyor. Duvarlar boyunca saflar, askerlerin sancağı teslim alan yeni bir subayı izlediği gibi, kılıcı kuşanışını izliyor.
        ~ spoils = spoils + 1
    - else:
        Kılıcı masadan kaldırıyorsun. Masadakilerden hiçbiri seni durdurmuyor. İki saftaki her kafatası seni izliyor.
        ~ spoils = spoils + 1
        ~ shift_ward(-1)
        {
        - fate_corran == "with":
            "O bir subay kılıcı," diyor Corran. "Subayı yenmeden kılıcı alınmaz." Saflara bakıyor. "Sen bilmesen de onlar bilir."
            ~ shift(corran_trust, -1)
        - fate_ilse == "with":
            Ilse kılıcı kuşanışını izliyor. Tahtasını göğsüne çevirip öyle tutuyor.
            ~ shift(ilse_trust, -1)
        - fate_pip == "with":
            Pip önce kılıca, sonra sana bakıyor. "Ölülerin üstünden bir şey alınmaz demiştin," diyor. Sen öyle bir şey demedin. O andan sonra senden bir adım daha uzakta duruyor.
            ~ shift(pip_trust, -1)
        }
    }
* [Olduğu yerde bırak]
    Elinin yanında bırakıyorsun.
- -> seal_knot

// Yüzbaşı Hesk'in bağı.
= seal_knot
Çapa girintinin kendisi. Mühür ipliği zeminden çıkıyor, tuğladan içeri girip kafatasının içinden geçiyor, yeniden dışarı çıkıyor ve öbür yandan taşa doğru zemine iniyor. Kafatasının içinden geçtiği yerde kıl kadar incelmiş.
{ has_tag("sense_wards"): İpliği tutan kafatası. Yüzbaşıları hâlâ duvarda olduğu için nöbetçiler hâlâ görevde, nöbetçiler görevde oldukça da iplik gergin kalıyor. }
{ has_tag("ward_blind") && fate_ilse == "with": Ilse girintiyi, sonra safları gösterip onlar işaretini yapıyor. }
-> voices_on_the_seal ->
* [Kafatasını taşa götür]
    -> take_skull
* [Bağı çöz, dinlensinler]
    -> break_seal

// Yanındaki herkesin bağ hakkında bir fikri var ve bir kez söylüyor.
= voices_on_the_seal
{has_company(): Onlara defterde yazanı anlatıyorsun.|Defter bu konuda açık.} Kafatasını çıkarırsan iplik de onunla gelir; neyi tutuyorsa yukarı taşınıp taşa düğümlenebilir. Bağı çözersen nöbet biter; onların ayakta durmasından mühre ne geçtiyse o da gider.
{ fate_pip == "with":
    { heard_cold || told_cold:
        Pip yerinden kalkmadan merdivenden sesleniyor. "Bırak otursunlar. Yüzbaşıları öyle dedi."
    - else:
        "Bırak otursunlar," diyor Pip. "Yüzbaşıları öyle dedi. Sen okudun."
    }
}
{
- fate_corran == "with":
    Corran saflara bakıyor. "Bir adamın yüzbaşısını alırsan adamları da peşinden gelir," diyor. "O kafatasının arkasından merdiveni çıkarlar. Taşın içine de girerler." Yüzünü ovuyor. "Oturmayı mı yeğlerler, onlara soracaksın. Bana değil. Emir konusunda sorulacak en son adam benim."
- kept_watch:
    Arka safın ucunda Corran, şapkası koltuğunun altında, hazırolda duruyor ve bir şey söylemiyor. Nöbette.
}
{ fate_ilse == "with":
    {
    - has_tag("ward_blind"):
        Ilse onlar işaretini yapıyor, sonra elini avucu aşağı bakacak şekilde zemine doğru yavaşça açıyor. Yatsınlar.
    - ilse_trust >= 1:
        Ilse yazıyor: BİR KEZ HAYIR DEDİLER. KİMSE ONLARI BUNDAN AZAT ETMEDİ.
    - else:
        Ilse yazıyor: HÂLÂ GÖREVDELER. ONLARA SOR, BİZE DEĞİL.
    }
}
{ fate_pip != "with" && fate_corran != "with" && fate_ilse != "with":
    Soracak kimse yok. Saflar duvarlar boyunca dikilmiş bekliyor; kalenin daha adı bile yokken nasıl bekliyorlarsa öyle.
}
->->

= take_skull
Kafatasını iki elinle kavrayıp girintiden çıkarıyorsun. İplik de onunla geliyor. Defterin dediği gibi onu çenenin ve alnın çevresine yeniden, sıkı ve çift kat düğümlüyorsun. Tutuyor. Taşa doğru, bu gece hissettiğin her şeyden güçlü çekiyor.
Masada yüzbaşının bedeni ayağa kalkıyor. Duvarlar boyunca her adam sana dönüyor, topukların birleştiği duyuluyor. Nöbetçiler yüzbaşılarına kavuştu; o nereye, onlar oraya.
~ shift_ward(2)
{ kept_watch: Corran da arka safın ucunda ötekilerle birlikte dönüyor. Artık o da nöbetçilerden. Onlar nereye, o oraya. }
{ fate_pip == "with" && not heard_cold && not told_cold: Pip onların arkanda sıraya girişini izliyor. "Bizimle geliyorlar," diyor. Bunun iyi mi kötü mü olduğundan pek emin değil. }
-> the_fall

= break_seal
Kafatasını girintiden çıkarıyor, ipliği tur tur çözüp ondan ayırıyorsun. Sonunda iplik boşta sallanıyor. Sonra kafatasını masaya, yüzbaşının bedeninin önüne, elinin yetişeceği yere koyuyorsun.
El kalkıp üstüne konuyor.
Duvarlar boyunca saflar oturuyor; hep birden, minnetle, uzun bir yürüyüşün sonundaki adamlar gibi. Oturunca çöküyorlar, sonra yeniden kemik yığınlarına dönüyorlar, sonra o kadar bile kalmıyorlar. Her biri giderken girintideki ses adını söylüyor. Son yoklama bu. Wat Ivory. Bryn Achard. Dunstan Orr, davulcu. Kırkını da sayana kadar sürüyor.
~ add_name(name_wat)
~ add_name(name_bryn)
~ add_name(name_dunstan)
~ learn(walled_garrison)
İpliği boş girintinin üstünden geçirip düğümlüyorsun. Tutuyor, ama içinde daha az şey var.
~ shift_ward(-2)
{ kept_watch: Arka safın ucunda, divandan epey uzakta, ayakta kalan bir tek Corran. Yoklama bitene dek hazırolda duruyor, sonra sırtını duvara verip aralarına, yere oturuyor. Ona bir lamba bırakıyorsun. }
{ fate_ilse == "with": Ilse son ad söylenene dek başı eğik duruyor. }
-> the_fall

// ----------------------------------------------------------------------------

// Bağ çözülünce dip duvar çöker.
= the_fall
Sonra girintinin arkasındaki duvar kıpırdıyor.
Bağ çözülünce tuğlayı tutan bir şey kalmıyor. Önce ince bir harç akıntısı iniyor, sonra bir tuğla, sonra bir sürü. Divanın üstündeki tavan boydan boya inliyor. Mahzenin divan tarafı çöküyor.
{ has_tag("stoneskin") && has_tag("force"):
    -> lintel
}
{ one_of_their_own:
    -> side_door
}
"Dışarı," diye bağırıyorsun, "kemerin altından!" Herkes çıkıyor.
{ roll("nerve", 13):
    Kemerin altından en son sen geçiyorsun. Divanın üstündeki tavan topuklarının dibine iniyor; gürültüsünü dişlerinde hissediyorsun. Toz mahzen boyunca peşinden yuvarlanıp yatışıyor. Duvar boyundaki saflar tozun dışında kalıyor{kept_watch:, Corran'ın olduğu arka safın ucu da}.
- else:
    Kemerin altından en son sen geçiyorsun ve yeterince hızlı değilsin. Tavandan düşen bir tuğla omzuna iniyor ve seni dizlerinin üstüne düşürüyor; divan yıkılırken birilerinin elleri seni son adımda sürükleyip çıkarıyor. # portrait:player:wounded
    { has_tag("frail"): Sonra bir süre o kolu belinden yukarı kaldıramıyorsun. }
}
-> stair_top

// Höyük Soyu Kılıçlı: ötekiler çıkarken lentoyu tut.
= lintel
Kemerin üstündeki uzun taş çatlağın kalanını da yarıp inmeye başlıyor.
Altına giriyorsun. Sırtını taşa, ellerini dizlerine dayıyorsun. Taş üstüne oturuyor ve sen onu tutuyorsun.
Herkes altından geçip çıkıyor. { take_skull: Nöbetçiler de ikişer ikişer çıkıyor; başlarında yüzbaşının bedeni, göğsünü senin düğümün çekiyor.}{ fate_corran == "with": Yaşayanların sonuncusu Corran. Yanında duruyor, git diyorsun, gidiyor. }
{ take_skull:
    En son yüzbaşı geçiyor. Lentonun altında durup dönüyor ve eli alnının olması gereken yere kalkıyor.
- else:
    Tozun arasından yüzbaşının bedenini masada görüyorsun, divanda ayakta kalan son şey. Kemere doğru dönüyor, eli alnının olması gereken yere kalkıyor. Sonra hep oturduğu yere, masaya oturuyor.
}
Dışarı adım atıyorsun. Lento senin durduğun yere iniyor, divan da onunla. Gecenin geri kalanında omuzların sızlıyor.
-> stair_top

// Höyük Soyu Gölge: nöbetçilerin kazıp kullanmadığı yol.
= side_door
"Bu taraftan," diyorsun ve onları yığınların arkasına, yaşlı askerin sana gösterdiği kapı aralığına götürüyorsun.
Yeni tuğlalar, bildiğin gibi, bir dakikada sökülüyor. Arkasındaki dehliz kayanın içinden yukarı çıkıyor; basık, pürüzlü, süngüyle ve çıplak elle kazılmış. Divan çökmeden herkesi içine sokuyorsun.{ take_skull: Nöbetçiler arkandan geliyor, başlarında yüzbaşı, tavanın altında eğilerek.}
Dediğin yere çıkıyor: eski kapı kulesinin zemininin altına, Corran'ın eşyalarının arasına.
-> stair_top

// ----------------------------------------------------------------------------

// Merdivenin başı ve gecenin tek sakin anı.
= stair_top
{ side_door:
    Kapı kulesinde Corran'ın yatağına oturuyorsun, çünkü bacakların öyle istiyor. Mazgallardan gri bir ışık giriyor. # bg:gatehouse # portrait:none
- else:
    Merdivenin başında turbanın üstüne oturuyorsun, çünkü bacakların öyle istiyor. Alt katın ucundaki ızgaradan gri bir ışık giriyor. # bg:undercroft # portrait:none
}
{ kept_watch:
    { break_seal:
        Arkanda, aşağıda, karanlıkta bir ışık var. Corran bıraktığın lambayı yanık tutuyor; ışık kıpırdamıyor.
    - else:
        Corran nöbetçilerle birlikte yukarı çıktı. Ötekilerle birlikte safta duruyor ve senden yana bakmıyor.
    }
}
{ fate_pip == "with" || fate_corran == "with" || fate_ilse == "with":
    -> rest_choice
}
-> daylight

= rest_choice
* {fate_pip == "with"} [Pip'in yanına otur]
    -> quiet_pip_stair
* {fate_corran == "with"} [Corran'ın yanına otur]
    -> quiet_corran_stair
* {fate_ilse == "with"} [Ilse'nin yanına otur]
    -> quiet_ilse_stair
* [Tek başına otur, soluklan]
    Başını duvara yaslayıp gözlerini kapatarak oturuyor, sızının içinden geçip gitmesine izin veriyorsun. Gözlerini açtığında ötekiler ayakta, seni bekliyor.
    -> daylight

= quiet_pip_stair
{
- heard_cold || told_cold:
    Pip sırtı sana dönük, epey uzakta oturmuş; Aldous'un elmalarından birini koçanına kadar yiyor, koçanını da. Adını söylediğinde çiğnemeyi sürdürüyor.
- heard_trial || told:
    Pip gelip yanına sokuluyor.
    "Adını söyledi," diyor. "Nell. Gittiğinden beri kimse söylemedi. Ben bile." Biraz düşünüyor. "Artık daha çok söyleyeceğim."
- pips_question.vault_lie:
    "Sıcak bir yerde," diyor Pip. Dönüp merdivene bakıyor. "Davulcu gibi mi?"
    Cevap vermiyorsun. Yine de sana yaslanıyor ve bir dakikada uyuyakalıyor, elinde bir elma.
- pips_question.corran_says_it:
    Pip yanına, Corran'dan uzak tarafa oturuyor. "Bana söylemek zorunda değildi," diyor dizlerine. Bir süre sonra ekliyor: "Yine de yalancı. Yol boyu evet deyip durdu." Sonra, daha kısık: "Annem birinin evet demesini isterdi."
- else:
    Pip davulcunun iyi çalıp çalmadığını soruyor. On dört yaşında davulcu yaptıklarına göre iyiydi herhalde, diyorsun. İki parmağıyla dizlerine çok hızlı bir tempo tutturuyor, şaşırınca bırakıyor.
}
-> daylight

= quiet_corran_stair
{ not ordered_up: Corran sırtını duvara verip kayık kancasını dizlerinin üstüne koyarak ağır ağır oturuyor. }
{
- ordered_up:
    Corran yanına oturmuyor. Biraz ötede, odada bir subay varken bir askerin oturacağı yerde oturuyor. "Aşağıda bana bir emir verdin," diyor, "ben de geldim." Şapkasını ellerinde çeviriyor. "Kim verse gelirdim."
- defended || (advocate && trial):
    "Yeni çocukları o kemerin önüne dikerdim," diyor. "Hikâyeyi anlatır, kafalarına girsin diye bir süre orada bırakırdım." Başını iki yana sallıyor. "Emrin ne olduğunu bir kez bile sormadım."
    Bir süre sonra "Sağ ol, Bekçi," diyor. Yere bakarak söylüyor, sonra başını kaldırıp bir daha söylüyor.
- shield:
    "Önüme geçtin," diyor. "Aşağıda." Uzun süre başka bir şey demiyor, sonra yalnızca: "Bunu sana borçluyum."
- fight_court:
    "Sormalarına fırsat vermedin," diyor. Teşekkür mü etmeli, bilemiyor. Sen de bilemiyorsun.
- else:
    Onu ilk kez tuğlalı kemere indiren çavuşu anlatıyor; on altı yaşındaymış. Adam yukarı çıktıktan sonra bir saat orada dikilip kalmış, çünkü kimse ona gidebilirsin dememiş.
}
{ ordered_up:
    Sen kalkınca o da kalkıyor ve nereye gideceğinin söylenmesini bekliyor.
- else:
    Önce o kalkıyor ve kalkman için sana elini uzatıyor.
}
-> daylight

= quiet_ilse_stair
Ilse tahtası kucağında, turbanın üstünde dimdik oturuyor.
{
- ilse_stands && (Learned ? ilse_sang):
    { has_tag("ward_blind"):
        Elini alıp önce kendi boğazına, sonra senin göğsüne koyuyor ve orada bırakıyor. Artık bildiğini söylemek istiyor gibi geliyor sana. Buna sevindiğini düşünüyorsun.
    - else:
        Yazıyor: OTUZ BİR YILDIR KİMSEYE ANLATMADIM. Sonra siliyor ve yazıyor: ONLARIN ÖNÜNDE DAHA KOLAYDI.
    }
- break_seal:
    { has_tag("ward_blind"):
        Onlar işaretini yapıyor, sonra iki elini avuçları aşağıda, dizlerinin üstüne düz koyuyor. Dinleniyorlar.
    - else:
        Davulcunun adını, çavuşunkini, sonra yoklamadan aklında kalan bütün öteki adları ufak ufak, tahta dolana kadar yazıyor.
    }
- take_skull:
    { has_tag("ward_blind"):
        Gri ışıkta duran nöbetçilere uzun uzun bakıyor. Sonra onlar işaretini yapıyor ve bir nöbetçi gibi, çenesi havada, dimdik oturuyor.
    - else:
        Gri ışıkta duran nöbetçilere bakıyor. Uzun süre bir şey yazmıyor, sonra yalnızca: HÂLÂ GÖREVDELER.
    }
- has_tag("ward_blind"):
    Elini alıp avucunu yukarı çeviriyor ve tek parmağıyla içine bekle işaretini çiziyor. Sonra parmaklarını üstüne kapatıyor.
- else:
    Yazıyor: ÖRÜLDÜKLERİ GÜN KORO SÖYLEDİ. O İŞ İÇİN BİR İLAHİMİZ VARDI. Yazdığını kendi kendine bir daha okuyor, sonra tahtayı yeniyle silip temizliyor.
}
-> daylight

= daylight
{ side_door:
    Güneş gölün üstünde yükselmiş. Kapı kulesinin kapısından girip Corran'ın soğuk ocağının üstüne düşüyor.
- else:
    Güneş gölün üstünde yükselmiş. Izgaradan yatay giriyor ve alt katın zemininde şerit şerit uzanıyor.
}
{
- take_skull && side_door:
    Arkanda, dehlizde, kırk adamın adım uydurarak yukarı çıktığı duyuluyor. Nöbetçiler iki yüz yıl sonra ilk kez kapı kulesinin zemininden gün ışığına çıkıyor, kapı kemerinin altında iki saf hâlinde diziliyor ve onları taşa götürmeni bekliyor.
- take_skull:
    Arkanda, merdivende, kırk adamın adım uydurarak yukarı çıktığı duyuluyor. Nöbetçiler iki yüz yıl sonra ilk kez mahzenden gün ışığına çıkıyor, alt katın duvarı boyunca iki saf hâlinde diziliyor ve onları taşa götürmeni bekliyor.
- side_door:
    Arkanda dehliz sessiz, içindeki toz yatışmış.
- else:
    Aşağıda mahzen sessiz, merdivendeki toz yatışmış.
}
-> dawn

// ----------------------------------------------------------------------------

// Mahzende olup bitenlerden sonraki perdenin okuduğu bilgiler.

// Bekçinin kemik divanında Corran hakkında söylediği: "defended", "accused" ya da "none".
=== function corran_verdict() ===
{
- vault.defended || (vault.advocate && vault.trial):
    ~ return "defended"
- vault.accused:
    ~ return "accused"
- else:
    ~ return "none"
}

// Hesk'in bağına ne oldu: "taken" (nöbetçiler kafatasının ardından gider), "broken" ya da "none".
=== function garrison_seal() ===
{
- vault.take_skull:
    ~ return "taken"
- vault.break_seal:
    ~ return "broken"
- else:
    ~ return "none"
}

// Haraç arabasında nöbetçiler Bekçi ile reisin adamları arasında durur.
=== function garrison_guards() ===
~ return vault.take_skull > 0
