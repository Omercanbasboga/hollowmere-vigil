// İkinci perde, Eski Boğulmuşlar Yolu: geçidin altındaki eski balıkçı tüneli, Bataklık Yılanı ve savak.

=== tunnel ===
Su merdiveni son lamba demirini geçiyor ve inmeye devam ediyor. # bg:tunnel # portrait:none
Su çizgisinin altında basamaklar yosundan kapkara ve yumuşak. Sonra suya gömülüyorlar; tünel geçidin altından sürüp gidiyor. Su beline kadar, tavan da elini uzatsan değecek kadar alçak.
{ fate_pip == "with": Son basamağa ilk Pip varıyor, suya ayağını en son o sokuyor. }
{ fate_corran == "with": Corran elinde kayık kancası, omzunda bir kangal halatla arkandan iniyor. Lambaya ihtiyacı yok. Bunu ancak sonra fark ediyorsun. }
{ fate_ilse == "with": Ilse paltosunun eteğini toplayıp kimse söylemeden suya giriyor, tahtasını ıslanmasın diye yukarıda tutuyor. }
{ has_tag("hear_creatures"): Çandan önce duyduğun sesler burada daha yüksek. İleride bir yerdeler, duvarın ardından duyulan bir kalabalık gibi. }
{ has_tag("cannot_hide"): Her adımının sesi tavandan iki kez yankılanıyor. Aşağıda ne varsa geldiğini biliyor. }
{ remembers("drowned_names"):
    -> known_way
}
-> stair

= stair
Yirmi adım sonra zemin ansızın ikinci bir merdivenle aşağı iniyor; basamaklarını ancak ayaklarınla bulabiliyorsun.
* {fate_pip == "with"} [Pip önden gitsin, basamakları yoklasın]
    "En hafif olan önden gider," diyorsun. Sen sözünü bitirmeden o, bir eli duvarda, üç basamak aşağı inmiş bile.
    "Üçüncüsü yok," diye sesleniyor. "Uzun at adımı. Ondan sonrası sağlam." Sesinde bir gurur var, hakkı da var.
    ~ shift(pip_trust, 1)
* [Önden sen git]
    { has_tag("water_breath"):
        Başını suya sokup gözlerin açık iniyorsun. Kara su sana vız gelir. Üçüncü basamak ekmek gibi yumuşak. Yukarı çıkıyorsun{has_company():, ötekilere de adımlarını uzun atmalarını söylüyorsun}.
    - else:
        { roll("nerve", 13):
            Üçüncü basamak topuğunun altında çöküyor. Duvarı tam zamanında yakalıyorsun, kalbin küt küt atarken bir süre öyle kalıyorsun{has_company():, sonra ötekilere adımlarını uzun atmalarını söylüyorsun}.
        - else:
            Üçüncü basamak topuğunun altında çöküyor ve suyun altına gidiyorsun. Soğuk göğsünü sıkıp nefesini kesiyor. Çıktığında başını bir yere çarpmışsın; görebildiğin tek şey lamba. # portrait:player:wounded
            { has_tag("frail"): Ellerin lambayı tutabilecek kadar sakinleşene dek uzun zaman geçiyor. }
        }
    }
- -> way_in

// Buraya daha önce inmiş bir Bekçi çürük basamağı bilir.
= known_way
İkinci merdivenin başında elinde olmadan duruyorsun. "Üçüncü basamak çürük," diyorsun. # dejavu
Buraya hiç inmedin. Yine de üstünden uzun bir adımla geçiyorsun. Basamak gerçekten çürük{has_company():, arkanda biri tuttuğu nefesi bırakıyor}. # dejavu
Dipte biri duvara, bir çocuğun omzu hizasına bir isim kazımış: EBBA. Lamba onu bulmadan orada olduğunu biliyordun. # dejavu
~ add_name(name_ebba)
-> way_in

// İçeri yürüyüş, henüz bir şey olmadan.
= way_in
İkinci merdivenden sonra tünel düzleşiyor, yürüyebiliyorsun. Su o kadar soğuk ki bir yerden sonra su gibi gelmiyor, bacaklarına asılmış bir ağırlık gibi geliyor.
Burayı kazan balıkçılar kalıcı olsun diye yapmış. Duvarlar yontma taş; birkaç adımda bir, omuz hizasında, ağ kurutmak için bir demir kanca çakılı. Biri duvara kireçle su çizgileri çekmiş, her birinin yanına da bir yıl yazmış. Yıllar iki yüz yıl önce bitiyor. Son çizginin üstündeki kireç yukarıdan aşağı, tek ve uzun bir sürtmeyle kazınmış.
Kancaların yanında, duvardaki bir girintide, yumuşak taştan oyulmuş küçük bir yılan balığı duruyor. Sazlık halkı uğur getirsin diye hâlâ kapısının üstüne böylesini koyar. Önüne biri, çok da eskiden değil, bir midye kabuğu bırakmış. Kabuğun içi hâlâ sedef gibi parlıyor.
{ has_tag("serpent_kin"): Düşünmeden iki parmağınla yılan balığının başına dokunuyorsun. Annen girdiği her kapıda böyle yapardı. }
{ has_tag("sense_wards"): Tünelin tavanı boyunca uzanan mührü ensende hafif bir çekim olarak duyuyorsun. İçeri girdikçe güçleniyor. }
{ has_tag("stoneskin"): Soğuk herkesin kemiğine işliyor, seninkine daha yavaş. Sonunda lambayı sen taşıyorsun, çünkü hâlâ titremeyen eller yalnızca seninkiler. }
{ fate_corran == "with" && fate_pip == "with": Corran Pip'in arkasından yürüyor, bir elini kızın yakasının yakınında tutuyor. Dokunmuyor, hazır bekliyor. }
{ fate_corran != "with" && fate_pip != "with" && fate_ilse != "with": Burayı tek başına yürüyorsun; karanlıkta bunu daha önce hiç yapmadın. Lamba etrafında küçük bir oda açıyor, tünel o odanın dışında sürüp gidiyor. }
-> rail

// ----------------------------------------------------------------------------

= rail
Merdivenlerden sonra duvar boyunca, el hizasında bir demir korkuluk uzanıyor. Yıllardan yeşil pas bağlamış; insanlar karanlıkta tutunsun diye konmuş. Biri üstüne bez parçaları bağlamış. Önce gri paçavralar, ilerledikçe daha yenileri. # portrait:none
{ door.walked_out: Bu bezleri tanıyorsun. Surun dışındaki yolcu basamaklarında gördüklerinin aynısı; demek korkuluk ta oradan buraya kadar iniyor. }
En yenisi mavi bir sazlık şalı. Bir perçine takılmış, suya sarkıyor.
{ door.walked_out: Bu gece yolcu basamaklarında gördüğün şal bu. O zamandan beri bir şey onu buraya taşımış. }
{ fate_pip == "with":
    -> pip_shawl
}
Perçinden kurtarıp sıkıyorsun. İyi yün; bir köşesi başka bir maviyle yamanmış.
{ fate_corran == "with":
    -> corran_at_rail
}
-> shawl_choice

= pip_shawl
Pip suyun içinde kalakalıyor.
"Annemin bu." Suyu yararak gidiyor, şalı perçinden çekip alıyor ve iki eliyle sudan yukarı kaldırıyor. "Annemin bu işte, annemin. O köşeyi kendi yamadı. Yamadan hiç anlamazdı."
Şalı ıslak ıslak kendi boynuna bağlıyor.
{ fate_corran == "with":
    { Learned ? corran_escort:
        Corran şalı tanıyor. Yüzünü duvara çevirip kızın işinin bitmesini bekliyor.
    - else:
        Corran da durmuş. Kıza değil, şala bakıyor.
    }
}
"Niye burada bıraksın ki?" diyor Pip. "En iyi şalıydı."
{ fate_corran == "with" && not (Learned ? corran_escort) && corran_trust >= 1:
    -> corran_hangs_back
}
-> pips_question

= corran_hangs_back
Pip yerinde duramıyor; lambayı alıp kayıklara bakmak için öne gidiyor. Corran olduğu yerde kalıyor.
* [Corran'la geride kal]
    -> confess_here
* [Pip'in peşinden git]
    Corran birkaç adım arkadan, ağzını açmadan geliyor. Sen de onu kendi hâline bırakıyorsun.
    -> pips_question

= confess_here
-> confession_words ->
-> pips_question

// Corran'ın korkuluk başındaki itirafı; nerede açılırsa açılsın.
= confession_words
"Buraya daha önce indin," diyorsun.
Cevap vermeden önce bezlere bakıyor.
"Geçen kış. Reis sonunda af var dedi, ben de yolcuyu aşağı indirdim. Sazlık doğumlu bir kadın. Yol boyu o korkuluğa tutundu, yol boyu da kızına yemek veren olacak mı diye sordu. Ben hallederim dedim." Gözü korkuluk boyunca, taşa doğru saptığı yere gidiyor. "Onu oraya kadar indirdim, yukarı tek başıma çıktım. Ertesi sabah kapıdan çıktım, bir daha da durmadım."
{ has_tag("sense_lie"): İçinde tek bir yalan yok. }
"Hiçbir şeyi halletmedim," diyor.
~ learn(corran_escort)
~ learn_secret("corran_confessed")
~ shift(corran_trust, 1)
->->

// Bekçi Nell'in nereye gittiğini biliyorsa Pip sorar.
= pips_question
{ not warden_knows_nell():
    Ona insanların korkuluğa uğur için her türlü şeyi bıraktığını söylüyorsun. Biraz düşünüyor ve şimdilik buna inanmaya karar veriyor.
    -> fork
}
Lambayla yanına dönüyor ve kayık eksik tayfayla döndüğünde iskelede bekleyen balıkçı kadınları gibi, lafı dolandırmadan soruyor.
"Yaşıyor mu? Annem. Biliyorsun sen. Yüzünden belli."
* [Ona doğruyu söyle]
    -> told
* (lied_pip) ["Sıcak bir yerde, Pip."]
    "Sıcak bir yerde," diyorsun. "Yoluna devam etti, o kadar."
    Pip bir süre sana bakıyor. Sonra başını sallıyor, ıslak şalı boynuna daha sıkı dolayıp yürümeye devam ediyor.
    -> fork
* (corran_told_pip) {Learned ? corran_escort && fate_corran == "with"} [Corran'a bak]
    Ona baktığını görüyor ve ne istediğini anlıyor. Yüzü kızınkiyle aynı hizaya gelsin diye suyun içinde çömeliyor. Söze ancak üçüncü denemede başlayabiliyor.
    Anlatıyor. Annesini bu tünelden aşağı kendisinin indirdiğini, kadının yol boyu ona ne sorduğunu anlatıyor. Kendini hiç kayırmıyor.
    Pip kıpırdamadan sonuna kadar dinliyor. Corran sözünü bitirince göğsüne bir kez, sert bir yumruk atıyor. Corran engel olmuyor. Sonra Pip gelip senin yanında, öbür tarafında, ondan uzakta duruyor.
    ~ shift(corran_trust, 1)
    ~ shift(pip_trust, 1)
    -> fork

= told
"Hayır," diyorsun. "Geçen kış taşa indi ve geri çıkmadı. Çan gecelerinde geçitten yukarı çıkanlar, aşağı inenlerden geriye kalanlar. Bence o da onların arasında."
{ pip_trust < 1:
    -> told_cold
}
Pip bir şey demiyor. Suyun içinde şalın uçlarını tutup duruyor; bir süre sonra yanına yaslanıyor, sen de kolunu ona doluyorsun. Yürümeye hazır olana kadar orada bekliyorsunuz.
"Yalan söylemedin ya," diyor sonunda, yüzü paltonda. "Sağ ol."
~ shift(pip_trust, 2)
-> fork

// Gerçeği güvenmediği birinden duydu. Şafakta kaçacak.
= told_cold
Pip sana hiç tanımadığı biriymişsin gibi bakıyor.
Sonra lambayla öne geçiyor; öyle uzağa ki onu değil, yalnızca ışığı görebiliyorsun. Kayıklara kadar bu mesafeyi koruyor.
-> fork

= corran_at_rail
Corran elini uzatıp şala bir kez, yalnızca bir kez dokunuyor.
{
- Learned ? corran_escort:
    "Bu üstündeydi," diyor. "Yol boyunca."
- corran_trust >= 1:
    -> confession_words ->
- else:
    Elini geri çekip tek kelime etmeden yeniden yola koyuluyor, öncekinden hızlı.
    -> ask_corran ->
}
{ fate_pip == "dead" && warden_knows_nell() && door_outcome() == "listened":
    -> the_gate_was_nell
}
-> shawl_choice

// Şal hakkında konuşmayacak. Bekçi onu konuşturmayı deneyebilir.
= ask_corran
* [Şalın kimin olduğunu sor # check:presence:13]
    "Corran. Kimindi bu?"
    { roll_tag("presence", 13, "persuade"):
        Sırtı sana dönük, duruyor. Bir süre bacaklarının arasından akan sudan başka ses yok. Sonra dönüyor.
        -> confession_words ->
    - else:
        "Tanımazsın," diyor omzunun üstünden, yürümeyi sürdürüyor.
        { has_tag("sense_lie"): Yalan bu, hem de kötü bir yalan. }
        Teknelere varana dek lambanın ışığına hiç girmiyor, ona bir şey dediğinde de olabildiğince az sözle karşılık veriyor.
        ~ shift(corran_trust, -1)
    }
* [Bırak yürüsün]
    Öne geçmesine izin veriyorsun. Derdi neyse, bir süre daha kendisi taşıyabilir.
- ->->

// Pip kapıda öldü. Onu alan şey annesiydi.
= the_gate_was_nell
Bilmiyor. Kapıdaki şeyin Pip'i aldığını gördü ama ona hiçbir zaman bir ad koymadı.
* [O şeyin kim olduğunu söyle]
    Söylüyorsun. Eli hâlâ korkulukta, dinliyor. Bitirdiğinde şalı elinden alıyor, küçücük katlıyor ve paltosunun içine, göğsünün üstüne koyuyor.
    "Peki," diyor. Uzun bir yol boyunca ağzından çıkan tek söz bu.
* [Bilmeden kalsın]
    Bir şey demiyorsun. Şalı sana geri veriyor, yola devam ediyorsunuz.
- -> fork

= shawl_choice
{ fate_pip == "dead":
    Şalı katlayıp paltona koyuyorsun. Kimin için sakladığını bilmiyorsun.
    -> fork
}
* [Pip için sakla]
    Katlayıp paltona koyuyorsun. Ne derse desin, isteyecektir.
* [Korkulukta bırak]
    Bulduğun yere geri asıyorsun. Onu oraya bağlayan, orada kalsın istemiş.
- -> fork

// ----------------------------------------------------------------------------

= fork
Tünel, balıkçıların eskiden kayıklarını tuttuğu yerde genişliyor. Üç kayık hâlâ burada; çatısız, kaburgaları havada, balçığa gömülü. Karşı duvarın yükseğinde biri bir kovuk oymuş, oraya kadar da tutamaklar açmış. Hiçbir suyun yetişemeyeceği bir yükseklik. # portrait:none
{ not tam_stays_home(): Soldaki yan galeriden birinin öksürdüğü duyuluyor, sonra hiçbir şey, sonra yine öksürük. }
Bezli korkuluk bu yöne gelmiyor. Kayıklardan hemen önce kaleye, taşa doğru tırmanan dar bir yola sapıyor; bezler de onunla gidiyor.
İleride, her şeyin altında savağı duyabiliyorsun: derin, ağır bir vuruş, taşa çarpan tahta.
- (fork_opts)
* [Kovuğa tırman]
    -> alcove ->
    -> fork_opts
* {not tam_stays_home()} [Yan galeriye gir]
    -> gallery ->
    -> fork_opts
+ [Savağa doğru ilerle]
    -> serpent

= alcove
Tutamaklar derin derin aşınmış. Pek çok kişi tırmanmış buraya, hem de aceleyle. # bg:tunnel
Tepede, sıkışık otururlarsa belki on iki kişilik yer var. Duvarlar baştan aşağı isim dolu; bıçakla, çiviyle, olta iğnesiyle kazınmışlar, kimisi yalnızca tırnakla. Yere yakın olanlar derin ve düzgün. Yukarı çıktıkça aceleleşiyorlar. En tepeye yakın birinde, bir çocuğun omzu hizasında EBBA yazıyor. Ardından ikinci bir kelimenin hiç bitirilmemiş başı geliyor.
Suyun geleceğini biliyorlardı. Geçip gitmesini beklemek için buraya tırmandılar.
~ learn(drowned_names)
~ add_name(name_ebba)
{ fate_ilse == "with":
    Ilse paltosuyla uğraşa uğraşa, ağır ağır arkandan tırmanıyor.
    { has_tag("ward_blind"):
        Elini tutup parmaklarını harflere yerleştiriyor, her seferinde bir isim; kazındıkları yazıyı okuyamasan da hissedebilesin diye. Alt sıranın tamamını bitirene kadar elini bırakmıyor.
    - else:
        İsimleri tahtasına küçük küçük, tahta dolana kadar yazıyor. Sonra silmek için yenini kaldırıyor ve silmiyor. İsimleri silmeden tahtayı boynuna geri asıyor.
    }
}
Kovuğun dip duvarı boyunca aileler yanlarında ne varsa bırakmış. Düzgünce dizilmiş bir sıra yüzük, boynuzdan bir tarak, küçük bir kese balıkçı altını. Kalenin kendi parası olmadan önce kayıklara bu sikkeyle ödenirdi.
* [Altını al]
    Keseyi paltona koyuyorsun. Göründüğünden ağır.
    ~ spoils = spoils + 1
    ~ shift_ward(-1)
    {
    - fate_pip == "with":
        Pip seni izliyor. Hırsızlıkla geçiniyor ama ölüden çalmaz; yolun geri kalanında senden birkaç adım daha uzakta yürüyor.
        ~ shift(pip_trust, -1)
    - fate_ilse == "with":
        Ilse görüyor. Tahtasının yüzünü paltosuna doğru çeviriyor.
        ~ shift(ilse_trust, -1)
    - fate_corran == "with":
        Corran görüyor. "Ölü parası," diyor. "Hayrını gör."
        ~ shift(corran_trust, -1)
    }
* [Hepsini olduğu yerde bırak]
    Yüzükleri sıralarında bırakıyorsun.
- ->->

= gallery
Yan galeri eğri bir açıyla ayrılıyor ve tavan suya değene kadar alçalıyor.
Tam galerinin sonunda, su çenesine kadar, balçıktan çıkan bir kayık kaburgasına tutunmuş. Dudakları mosmor. Lambayı görüp bir şey söylemeye çalışıyor, onun yerine su yutuyor.
"Yolcuların peşinden geldim," diyebiliyor. "Coll amcam nereye gitti, görecektim. Su yükseldi."
* {has_tag("water_breath") && has_tag("heal")} [Dalıp onu çıkar]
    Suya dalıp onu alttan kavrıyorsun; sazlık çocuklarına batan ağı böyle tutmayı öğretirler. Gücü tükenene kadar seninle boğuşuyor. Sekide gri ve nefessiz yatıyor. Onu yan yatırıp ciğerindeki suyu bastıra bastıra çıkarıyorsun; her Şifacıya ilk haftada öğretilen iş bu. Sonunda yuttuğu suyu öksürüp çıkarıyor.
    -> tam_safe
* {fate_corran == "with"} [Corran'ı halatla gönder]
    Corran halatı kendi beline bağlayıp ucunu sana veriyor. "Sakın bırakma bunu," diyor ve su başının üstünde kapanana kadar yürüyor.
    Halat geriliyor ve istediğinden uzun süre öyle kalıyor. Sonra gevşiyor; Corran çocuğu omzunda çıkarıyor ve ikisi de sekide yatıp soluk soluğa kalıyor.
    ~ shift(corran_trust, 1)
    -> tam_safe
* [Peşinden sen gir]
    { has_tag("water_breath"):
        O daha batmayı bitirmeden sen dalıp yanına varmışsın bile. Boğuluyor, korkuyor, ama yaşıyor.
        -> tam_safe
    }
    { roll("might", 13):
        Bir kolunu göğsüne dolayıp onu kaburga boyunca el el çekerek geri getiriyor ve sekiye çıkarıyorsun.
        -> tam_safe
    }
    Tutunduğu kaburga balçıktan kopuyor. Suya gömülüyor, sen de ardından üç kez dalıyorsun. Üçüncüsünde soğuk kollarındaki gücü çekip alıyor ve yüzeye tek başına çıkıyorsun. # portrait:player:wounded
    { has_tag("heal"):
        Sırf inatla bir kez daha iniyorsun ve şans eseri yakasını buluyorsun. Sekide, nefes alana kadar başından ayrılmıyorsun.
        -> tam_safe
    }
    { roll("luck", 13):
        Ne yaptığını düşünmeden dördüncü kez dalıyorsun. Elin balçığın içinde yüne değiyor; yakası bu. Onu sekiye çekip sırtına vuruyorsun, ta ki yuttuğu suyu çıkarıp ağlamaya başlayana dek. # luck:good
        ~ fortune += 1
        -> tam_safe
    - else:
        Dördüncü kez dalıyorsun. Aşağıda balçık var, bir de kaburganın kırık ucu. O kadar. # luck:bad
    }
    -> tam_lost

= tam_safe
~ learn_secret("tam_saved")
Paltona sarınmış oturuyor, dişleri takırdıyor. "Ninem söylemişti," diyor. "Ninem gitme demişti."
Onu yedek lambayla tünelden yukarı gönderiyor, yol boyu elini korkuluktan ayırmamasını söylüyorsun. Gidiyor.
->->

= tam_lost
Ayağa kalkabilecek hâle gelene kadar lambayla sekide oturuyorsun. {has_company(): Sonra ötekilerin yanına dönüp anlatıyorsun. Kimse ikinci kez anlatmanı istemiyor.|Sonra yola devam ediyorsun; dönüp anlatacağın kimse yok.}
->->

// ----------------------------------------------------------------------------

= serpent
Tünelin son parçası kayaya oyulmuş yuvarlak bir odada bitiyor. Odanın öbür yanını boydan boya savak kaplıyor: kara meşeden, demir kuşaklı, iki adam boyu bir kapak. Aralıklarından su çarşaf çarşaf akıyor. Öbür tarafta bir şey ona vuruyor, ağır ağır, sabırla. # bg:sluice
Sonra vurmayı bırakıp dolanıyor. Oda zemininin altında bir yerde eski kanal kapağın ardındaki suya bağlanıyor olmalı, çünkü şey ayaklarının dibindeki kara havuzdan yükseliyor.
Solgun, uzun, bir kayık kalınlığında; kendi üstüne kat kat sarılmış. Boyu boyunca ışıklar var, küçük ve sarı, düzinelercesi; eve dönen kayıkların fenerleri gibi. Ağzını açınca içinden aynı anda bir sürü ses çıkıyor. # portrait:serpent:calm
Suyun inip kalkmasından konuşuyorlar. Çevir şunu. Ağlara dikkat. Oğlan nerede, oğlanı gören var mı. Balıkçı sesleri bunlar, kadın erkek; her biri burada olmayan birine konuşuyor.
~ learn(creatures_were_people)
{ has_tag("serpent_kin"): Üstüne gelmiyor. Yaklaşıp duruyor, en yakındaki ışıklar seni süzüyor ve seslerden biri sazlık dilinde, büyükannenin kuzenlere dediği kelimeyi söylüyor. }
{ fate_corran == "with": Corran kayık kancasını kaldırmış. Sapı kavrayan parmaklarının eklemleri bembeyaz. }
{ has_tag("serpent_kin") && has_tag("fighter") && fate_pip == "with":
    -> strikes_at_pip
}
* {has_tag("serpent_kin") && has_tag("speak_creatures")} [Onunla sazlık dilinde konuş]
    -> bargain
* {has_tag("speak_creatures") && not has_tag("serpent_kin")} [Onunla konuş]
    Ürkmüş bir atla konuşur gibi alçak ve düz bir sesle konuşuyorsun. Seslerin çoğu suyu anlatmayı sürdürüyor. Biri susup cevap veriyor.
    "Maddoc," diyor. "Adım Maddoc. Kayığım döndü mü?"
    Kayığının döndüğünü söylüyorsun. Boyu boyunca ışıklar biraz kısılıyor.
    ~ add_name(name_maddoc)
    -> plaque
* {has_tag("hear_creatures")} [Sesleri dinle]
    -> listened_in
* [Kıpırdama, sana bakmasına izin ver]
    Suyun içinde kıpırdamadan durup gelmesine izin veriyorsun. Küt başını öyle yakına getiriyor ki üstünden yayılan soğuğu hissediyorsun. Işıklar birer birer üstünden geçiyor{ fate_pip == "with":, sonra Pip'in üstünden; Pip o süre boyunca nefes almıyor}.
    { has_tag("creature_kin") && has_tag("fighter"):
        -> bowed_head
    }
    { roll("luck", 13):
        Işıklardan biri yüzünde durup orada kalıyor. Seslerin arasından biri sıyrılıp netleşiyor: bir erkek, kayığı dönmüş mü diye soruyor ve sonunda adını da söylüyor, iskelede sayımı tutan senmişsin gibi. Maddoc. # luck:good
        ~ add_name(name_maddoc)
        ~ fortune += 1
    - else:
        Sana bakarken nefesi ellerinin üstünden geçiyor, sudan da soğuk. Ellerin bembeyaz kesiliyor ve öyle kalıyor; parmaklarını lambanın sapına kapayabilmen uzun sürüyor. # luck:bad # portrait:player:wounded
        { fate_pip == "with": Pip sormadan lambayı elinden alıp kendisi taşıyor. }
    }
    Sonra havuza geri çekilip savağın dibine, seninle kapak arasına uzanıyor ve bekliyor.
    -> plaque

= listened_in
Anlamaya çalışmayı bırakıp sesleri birer birer dinliyorsun.
Çoğu suyu konuşuyor. Biri, bir erkek sesi, kayığının dönüp dönmediğini durmadan soruyor. Her sorduğunda, sorunun altında bir de kendi adını söylüyor. Maddoc.
~ add_name(name_maddoc)
{ has_tag("fighter"):
    -> bowed_head
}
Savağın dibine uzanıp bekliyor.
-> plaque

// Oyuk Damgalı Kılıçlı: ne olduğunu biliyor ve kendini sunuyor.
= bowed_head
Başını önünde suya indirip kıpırdamadan duruyor. Bütün ışıkları sende. Bekliyor ve korkmuyor.
{ fate_corran == "with": Arkanda Corran dişlerinin arasından küfredip sırtını dönüyor. Bunu yapmanı izleyemez, yapmamanı da. }
* [Vur]
    Bir kez vuruyorsun. Seni durdurmak için kıpırdamıyor.
    -> serpent_dies(false) ->
    -> plaque
* [Kılıcını indir]
    Kılıcı indiriyorsun. Bir süre sonra baş yavaşça yeniden kalkıyor ve gidip savağın dibine uzanıyor.
    { fate_corran == "with": Dönüp baktığında Corran seni izliyor. Gözlerini ilk o kaçırıyor. }
    -> plaque

// Sazlık Halkından Kılıçlı, Pip yanında: akrabaya dokunmaz, o yüzden akraba olmayana saldırır.
= strikes_at_pip
Sonra yanından geçip Pip'e atılıyor, hızla, başı suya yakın.
* [Aralarına gir]
    Düşünmeden önüne çıkıyorsun.
    Göğsüne bir karış kala duruyor. Sana en yakın ışıklar sönüp parlıyor, sönüp parlıyor. Bir an, cenaze evinde yüzünü nereden tanıdığını çıkarmaya çalışan yaşlı bir hala gibi seni süzüyor ve sesler hep birlikte susuyor.
    Pip arkanda, iki yumruğuyla paltonun arkasına yapışmış.
    ~ shift(pip_trust, 1)
    ** [Şimdi öldür]
        Karşılık vermiyor. Geri çekilmiyor bile.
        -> serpent_dies(true) ->
        -> plaque
    ** [Bırak gitsin]
        Geri çekilene kadar kıpırdamıyorsun. Gidip savağın dibine uzanıyor ve Pip'e bir daha bakmıyor.
        -> plaque

= bargain
Onunla sazlık dilinde konuşuyorsun, ihtiyar kadınların suda ağ atarken kullandığı dilde. O dilde akrabalık için başka her şeyden çok kelime vardır.
Dinliyor. Sesler birbiri ardına susuyor, tek bir ses kalana dek; o da sana aynı dilde cevap veriyor.
Eve gitmek istiyor. Kapağın açılmasını istiyor. İki yüz yıldır ona vuruyor.
Sen geçmek için yol istiyorsun, bir de adlarını.
Sana üç ad veriyor. Kayığının dönüp dönmediğini merak eden Maddoc adında bir balıkçı. Ebba adında bir çocuk. Bir de hepsinden sorumlu olan kadın, Annis Crane.
"Aç onu," diyor, büyükannenin sesiyle ya da ona çok yakın bir sesle. "Söz ver."
Söz veriyorsun.
{ has_tag("oathbound"): Bu, bildiğin en eski dilde verilmiş bir Arabulucu sözü. Seni bağlayacak. }
~ add_name(name_maddoc)
~ add_name(name_ebba)
~ add_name(name_annis)
~ learn(drowned_names)
Geri çekilip yolundan çıkıyor, savağın dibine uzanıyor.
-> plaque

// Yılan ölür. Corran arkasını döndüyse corran_could_watch false olur.
= serpent_dies(corran_could_watch)
{ pip_taken:
    Kızın ardından suya gömülüyor ve ışıkları suyun altında sönüyor.
- else:
    Suyun içinde, halka halka, yavaş yavaş dağılıyor. Işıklar birer birer sönüyor. Sesler söyledikleri şeyin ortasında kesiliyor. Yalnızca biri, hâlâ kayığının dönüp dönmediğini soran ses bir süre daha sürüyor, sonra o da susuyor.
}
~ creatures_slain = creatures_slain + 1
~ shift_ward(-1)
{ fate_ilse == "with":
    ~ shift(ilse_trust, -1)
}
{ cls == "mender":
    ~ blood_spilled = true
}
{ has_tag("bloodoath"): Şifanın ellerinden çekilip gittiğini hissediyorsun. Eski kural geçerli. Artık kimseyi geri getiremeyeceksin. }
{ corran_could_watch && fate_corran == "with":
    Corran tuttuğu nefesi bırakıyor. "Bu iş de bitti," diyor.
    ~ shift(corran_trust, 1)
}
{ fate_ilse == "with": Ilse suya bakıyor, tebeşirini cebinden çıkarmıyor. }
->->

// ----------------------------------------------------------------------------

= plaque
Savağın üstünde, kayaya gömülü, yeşillenmiş bir tunç levha var. Üstündeki balçığı yeninle siliyorsun. # portrait:none
GÖL, ONLARIN ADAĞIYLA YERİNDE DURUR.
Altında daha küçük harflerle: Boğulmuşlar Yolu'nun balıkçı aileleri burada kendilerini kale için verdiler; taş bağlansın diye, emir üzerine, sular üstlerine salındı. Ardından bir hane listesi geliyor. En üstte Crane var. Annis Crane ve hanesi.
En altta: Kalenin birinci yılında Bekçi Ure eliyle mühürlenmiştir.
~ learn(founders_pact)
~ add_name(name_annis)
{ not (Learned ? drowned_names):
    -> households ->
}
{ has_tag("ancestral_guilt"):
    -> ure
}
-> sluice

// Crane'in altındaki küçük yazı, adları Bekçi'ye henüz kimse söylemediyse.
= households
Crane'in altında harfler küçülüyor, çoğunun içine de yeşil pas işlemiş.
* [Adının altındaki haneyi oku # check:wits:13]
    { fate_ilse == "with": Ilse lambayı senin için tunca yaklaştırıyor. }
    { roll("wits", 13):
        Başparmağının tırnağıyla harf harf üstünden geçiyorsun; pasın nereleri yediğini tahmin edip her tahmini bir sonraki kelimeyle sınıyorsun. Annis Crane, bir koca, kocanın annesi, üç oğlan. Son satırda bir çocuk var: Ebba. Yanında yaşı yok. Yazmak kimsenin aklına gelmemiş.
        ~ learn(drowned_names)
        ~ add_name(name_ebba)
    - else:
        Bir T ile bir M seçebiliyorsun, bir de ad mı zanaat mı belli olmayan bir şey. Gerisini pas yemiş. Adlar orada, altta, ama çıkaramıyorsun.
    }
* [Kapağa yürü]
    Balçık iki yüz yıldır bu küçük yazının üstünde. Sen de dokunmuyorsun.
- ->->

// Kale Soyu: onları boğan Bekçi aileden biriydi.
= ure
Ure. Senin ailenin adı. Büyükannen bu adı, övündüğü bir sikkeyi gösterir gibi söylerdi.
{ fate_ilse == "with": Ilse okuyuşunu izliyor. }
* [Adı yüksek sesle oku]
    "Bekçi Ure," diyorsun odaya. "Büyükannemin büyükannesinin dedesi, aşağı yukarı. Bunu o yaptı."
    { fate_ilse == "with":
        Ilse bir anlığına elini koluna koyuyor.
        ~ shift(ilse_trust, 1)
    }
* [Adı bıçağınla kazı]
    Yeşil pas dökülüp altından parlak tunç görünene, harfler yok olana kadar kazıyorsun.
    { fate_ilse == "with":
        Ilse kazıyışını izliyor. Başını kaldırdığında arkasını dönmüş.
        ~ shift(ilse_trust, -2)
    }
* [Olduğu gibi bırak]
    Olduğu yerde bırakıyorsun. İki yüz yıldır senin yardımın olmadan orada duruyor.
- -> sluice

// Savak.
= sluice
Çapa kapağın ta kendisi. Mühür ipliği demirin içinden geçiyor; kapağın sızdırdığı yerlerde iplik incelmiş. Öyle ya da böyle, onu yeniden düğümlemen gerekecek.
{ has_tag("sense_wards"): Ayak tabanlarından hissediyorsun; taşınkiyle aynı çekim. Kapak da beslenmek istiyor. }
{ has_tag("ward_blind") && fate_ilse == "with": Ilse onlar işaretini yapıp önce kapağı, sonra havuzu gösteriyor. }
{ serpent_fate() == "slain":
    -> knot_empty
}
{ has_tag("hear_creatures"): Arkada, havuzda, sesler yine suyun inip kalkmasına dönmüş. }
-> voices_on_the_gate ->
- (sluice_opts)
* [Savağı aç, evine gitsin]
    -> open_it
* [Kapağı yeniden mühürle, o içeride kalsın]
    -> seal_it
* {not has_tag("no_combat")} [Onu öldür, kapağı üstüne düğümle]
    -> kill_it
* (corran_slew_it) {has_tag("no_combat") && fate_corran == "with"} [Corran'dan onu öldürmesini iste]
    -> kill_it
* {has_tag("water_breath") && has_tag("read_wards") && has_tag("mend_wards")} [Dal ve kapağı öyle düğümle ki su kalsın, ölüler geçsin]
    -> third_knot

// Yanındaki herkesin kapak hakkında bir fikri var ve bir kez söylüyor.
= voices_on_the_gate
{has_company(): Onlara defterin ne dediğini, sence seçeneklerin neler olduğunu anlatıyorsun.|Defterin ne dediğini, seçeneklerin neler olduğunu bir kez daha düşünüyorsun.} Kapak açılırsa ardındaki su göle boşalır, Yılan da onunla gider, aşağı tarlalar da su altında kalır. Mühürlersen mühür tutar, o şey de hep olduğu yerde kalır.
{ fate_pip == "with":
    "Bırak çıksın," diyor Pip hemen. "Vurup duruyor. Duydun işte. Bir şey kapı çalıyorsa öyle bırakılmaz."
}
{ fate_corran == "with":
    Corran çenesini ovuşturuyor. "O arpa köyün kışlığının yarısı," diyor. "Ben aç kış gördüm. İnsan aç kışta neler yapar, bilirim." Hangi yanda olduğunu söylemiyor. Yeterince emir almış, sana bir emir vermeye de hiç niyeti yok gibi.
}
{ fate_ilse == "with":
    { has_tag("ward_blind"):
        Ilse havuzu, sonra kapağı gösterip bekle işaretini yapıyor. Bunu şimdiye kadar düşündüğünden daha uzun düşünmeni istiyor.
    - else:
        Ilse yazıyor, siliyor, yeniden yazıyor. BUNU ONLAR SEÇMEDİ. KÖY DE SEÇMEDİ. Yazdığına bakıp ikinci satırın altını çiziyor.
    }
}
{ fate_pip != "with" && fate_corran != "with" && fate_ilse != "with":
    Soracak kimse yok. Elinde lambayla soğukta durup kendi kendinle tartışıyorsun, kazanan çıkmıyor.
}
->->

= open_it
Kapağın dibinde yarısı paslanıp çürümüş eski pimleri buluyorsun. { fate_corran == "with": Corran omzunu seninkinin yanına, sürgüye dayıyor. }
Pimler birer birer çıkıyor ve sonuncusunda kapak açılıyor.
Odadaki su bir anda boşalıyor, Yılan da onunla birlikte eski kanaldan göle çıkıyor. Şarkı söylüyor. Giderken şarkının içinde isimleri duyuyorsun, koca bir köyün isimlerini. Biri ötekilerin üstüne çıkıyor: kıyıdan biri cevap verecekmiş gibi suyun üstünden kendi adını seslenen bir erkek sesi. Maddoc.
~ add_name(name_maddoc)
Kanalın ötesinde göl yükselip aşağı tarlaları basıyor. Kışlık arpa o tarlalarda. Suyun setleri aştığını duyuyorsun ve yapılacak hiçbir şey yok.
Mühür ipliğinden geriye ne kaldıysa açık kapağa düğümlüyorsun. Tutuyor, kıl payı. Eskisinden zayıf.
{ has_tag("serpent_kin"): Açık suda bir an, sazlık dilinden başka hiçbir dilde adı olmayan bir şey hissediyorsun. Biri evine döndü. }
{ fate_pip == "with":
    Pip şalı ağzına kadar çekmiş, gidişini izliyor. "İyi," diyor. "İyi oldu."
    ~ shift(pip_trust, 1)
}
~ shift_village(-2)
~ shift_ward(-1)
-> climb

= seal_it
{ bargain:
    Hâlâ kapağın dibinde, sana yol vermiş, öylece yatıyor; çünkü ondan geçit istedin.
}
Pimleri yerine çakıp ipliği demirin içinden, defterin dediği gibi sıkı sıkı yeniden düğümlüyorsun. Kapak sızdırmayı kesiyor. Mühür içinden güçlü akıyor; sen doğalı beri hiç bu kadar güçlü olmamıştı.
Köy tarlalarını da kışını da kurtarıyor.
Öbür tarafta Yılan yeniden vurmaya başlıyor, ağır ağır, sabırla. İki yüz yıldır alışkın. Sesler suyun altında sürüp gidiyor.
~ shift_ward(2)
{ fate_ilse == "with":
    ~ shift(ilse_trust, -1)
}
{ fate_pip == "with":
    Pip önce kapağa, sonra sana bakıyor. Çıkarken yanına gelip durmuyor.
    ~ shift(pip_trust, -1)
}
{ bargain:
    Vuruş kesiliyor. Sonra tahtanın içinden, sazlık dilinde tek bir ses geliyor. Bozulan söz için kullanılan kelimeyi söylüyor; aynı kelime kesilip salınmış ağ için de kullanılır.
    ~ break_promise()
    { has_tag("oathbound"): Ağzında hissediyorsun, düşen bir diş gibi. Artık kimseyi lafla yola getiremeyeceksin. }
}
-> climb

= kill_it
{ bargain:
    Hâlâ kapağın dibinde, sana yol vermiş, öylece yatıyor. Hiçbir şey beklemiyor.
    ~ break_promise()
    { has_tag("oathbound"): Sözün gittiğini hissediyorsun. Artık kimseyi lafla yola getiremeyeceksin. }
}
{
- tunnel.sluice.corran_slew_it:
    "Corran," diyorsun. Kendin yapamıyorsun; o da bunu sana söyletmiyor.
    Kayık kancasıyla göğsüne kadar suya giriyor.
- has_tag("fighter"):
    Kılıcınla peşinden suya giriyorsun.
- else:
    Elinde ne varsa onunla, bıçağın ve lamba kancasıyla peşinden suya giriyorsun.
}
{ fate_pip == "with":
    Hepinizden büyük ve canı yandığında boydan boya, bir anda çırpınıyor.
    { roll("might", 13):
        Pip'e geri çekilmesi için bağırıyorsun. Çekiliyor ve kuyruk az önce durduğu yerin üstünden geçiyor.
        -> serpent_dies(true) ->
        -> knot_empty
    - else:
        -> pip_taken
    }
}
-> serpent_dies(true) ->
-> knot_empty

= pip_taken
Pip'e geri çekilmesi için bağırıyorsun, ama geç. Kuyruk inerken onu çıkıntıdan süpürüyor ve su ikisinin de üstüne kapanıyor.
~ set_fate("pip", "dead")
-> serpent_dies(false) ->
-> knot_empty

= knot_empty
Ardında bir şey kalmayınca kapak yalnızca bir kapak. Pimleri yerine çakıp ipliği demirin içinden düğümlüyorsun ve tutuyor. Odada çıt çıkmıyor. Havuzun suyu duruluyor ve öyle kalıyor.
-> climb

// Sazlık Halkından Mühürcü: kurucuların hiç akıl etmediği bir düğüm.
= third_knot
Lambayı arkanda yukarıda tutarak dalıyor ve kapağı bir ağ gibi, düğüm düğüm okuyorsun. İplik demirin içinden tek, uzun bir damar gibi geçiyor. Damar boyunca değil de enine bağlansaydı su kalırdı, ama durduracak bedeni olmayan ne varsa geçip giderdi.
Uzun bir düğüm bu. Baştan sona nefesini tutman gerekiyor.
{ roll("wits", 17):
    -> knot_holds
}
Yarı yolda iplik ısırıyor. Ellerinin arasından tel gibi kayıyor. İki avucun da kesilmiş, öksürerek yüzeye çıkıyorsun; bağladığın düğüm kayıp çözülüyor ve gidiyor. # portrait:player:wounded
{ has_tag("frail"): Gözünün kenarlarından sızan karanlık çekilene kadar odanın duvarına yaslanıp suyun içinde oturuyorsun. }
Bu gece bunu ikinci kez yapamazsın.
-> sluice.sluice_opts

= knot_holds
Son turu ciğerlerin yanarak atıyor ve havaya çıkıyorsun. Kapak kapalı kalıyor. Hiçbir yerden su sızmıyor.
Yılan başını tahtaya dayıyor ve yavaşça içinden geçiyor. Geçtikçe sesler birer birer inceliyor; sonunda oda boşalıyor ve öbür taraftan gölün durgun sesini duyuyorsun.
Tarlalar kuru kalacak, mühür de bundan güç buluyor. Nefesin yerine gelene kadar epey zaman geçiyor.
~ shift_ward(1)
-> climb

// ----------------------------------------------------------------------------

// Yukarı çıkış: tünel sazlık iskelesinden çıkar, ardından act2-common.ink içindeki geçitte şafak gelir.
= climb
Savağın ötesinde tünel sazlık ucuna doğru yokuş yukarı kıvrılıyor. Su dizlerine, sonra bileklerine iniyor ve derken karanlığın içine durmadan yükselen kuru basamaklardasın. # portrait:none
{ not pip_taken && (fate_pip == "with" || fate_corran == "with" || fate_ilse == "with"):
    -> landing
}
-> daylight

// Yukarı çıkarken, hâlâ yanında kim varsa onunla sessiz bir an.
= landing
Yarı yolda kayaya oyulmuş bir sahanlık var. Bir yanında taş bir sıra uzanıyor; balıkçılar sırtlarında avla burada oturup soluklanırmış. Siz de duruyorsunuz. Herkesin buna ihtiyacı var.
* {fate_pip == "with"} [Pip'in yanına otur]
    -> quiet_pip_landing
* {fate_corran == "with"} [Corran'ın yanına otur]
    -> quiet_corran_landing
* {fate_ilse == "with"} [Ilse'nin yanına otur]
    -> quiet_ilse_landing
* [Basamakların başında nöbet tut]
    Lambayla bir sonraki merdivenin başında durup tünelin aşağısını dinliyorsun. Damlayan sudan başka duyulacak bir şey yok. Bir süre sonra ötekiler kimse söylemeden kalkıyor ve yola devam ediyorsunuz.
    -> daylight

= quiet_pip_landing
Pip şalı çıkarmış, basamakların üstünde sıkıyor. Yamayı çekmemek için azar azar, büyük bir dikkatle büküyor.
{
- told_cold:
    Sıranın öbür ucunda, senden olabildiğince uzakta oturuyor. Şalda tek damla su kalmayana kadar sıkıyor, sonra sıkmaya devam ediyor.
- told:
    "Beni tanır mı?" diye soruyor. "Geçitten yukarı çıksa. Ben olduğumu anlar mı?"
    Bilmediğini söylüyorsun. Başını sallıyor. Beklediği cevap buymuş gibi.
    "Yılan balığı ninnisini söylerdi," diyor Pip. "Ninni, yılan balığım. Devam etsin diye uyuyor numarası yapardım." Şalı dörde katlayıp paltosunun içine koyuyor.
- pips_question.lied_pip:
    "Annem dönünce," diyor Pip, "okuma bildiğimi göstereceğim ona." Bilmiyor. Yine de söylüyor. "Sen öğretirsin bana. Değil mi? O dönmeden."
    Öğretebileceğini söylüyorsun. Sana yaslanıyor ve bir dakikada uyuyakalıyor, ıslak şal kucağında.
- pips_question.corran_told_pip:
    Sırtını Corran'a, omzunu sana vermiş oturuyor. Bir süre sonra dönmeden, "Hiç söylemeyebilirdi," diyor. Sonra daha alçak sesle: "İyi ki söyledi."
    Sahanlığın öbür ucunda Corran duymamış gibi yapıyor, pek de beceremiyor.
- else:
    Yüzme bilip bilmediğini soruyor. Evet diyorsun. Kendisinin de biraz bildiğini, annesinin ona sazlık iskelesinde öğrettiğini söylüyor; annesi gölü durmadan bir uçtan öbür uca yüzüp geri dönebilirmiş. Bu doğru değil, sen de itiraz etmiyorsun.
}
-> daylight

= quiet_corran_landing
Corran çizmelerini çıkarmış, çoraplarını sıkıyor. Onu hiç bu kadar askerlikten uzak görmemiştin.
{
- Learned ? corran_escort:
    "O gece basamakları saydım," diyor. "Dönerken. İki yüz on iki. Niye saydım, bilmiyorum." Bir çorabını geri giyiyor. "İki yüz on iki, ama yine de çabuk bitti."
- serpent_fate() == "slain":
    "Zamanında çok şey öldürdüm," diyor. "Çoğu insandı. İnsanla ne yaptığını bilirsin." Dönüp karanlığın aşağısına bakıyor. "Çıkardığı ses hoşuma gitmedi. Hepsi birden."
- else:
    Garnizondaki ilk kışını anlatıyor. On altı yaşındaymış; çavuş uyanık kalmayı öğrensin diye onu kapı kulesinde, kapı açık yatırırmış. "Ben de ayakta uyumayı öğrendim," diyor. "Otuz yıl o sayede hayatta kaldım."
}
Çizmelerini giyip ilk ayağa kalkan o oluyor.
-> daylight

= quiet_ilse_landing
Ilse sırada dimdik oturuyor, tahtası kucağında.
{
- has_tag("ward_blind"):
    Elini alıp avucunu yukarı çeviriyor ve tek parmağıyla, yavaşça, önce onlar işaretini, sonra bekle işaretini çiziyor. Sen başını sallayana kadar iki kez daha yapıyor. Aşağıdakileri kastettiğini düşünüyorsun. Onlar için geri gelmeni istiyor gibi.
- alcove:
    Kovuktaki isimler hâlâ tahtasında. Tahtayı sana uzatıp önce ağzını, sonra tahtayı gösteriyor. Kendisi söyleyemiyor. Birinin söylemesini istiyor.
    Hepsini okuyorsun, sahanlıkta, karanlıkta, alçak sesle. Bitirdiğinde kovuktan beri ilk kez tahtayı siliyor ve başını sallıyor.
- else:
    Şunu yazıyor: KORONUN KAYIKLAR İÇİN BİR İLAHİSİ VARDI. Sonra KAYIKLAR'ı silip yerine BOĞULANLAR yazıyor. Sonra hepsini siliyor ve gitme vakti gelene kadar tahtayı göğsüne bastırıp oturuyor.
}
-> daylight

= daylight
Tepede, önündeki basamaklara gri bir ışık vuruyor, saz kokusu geliyor. Güneş doğarken geçidin öbür ucundaki eski sazlık iskelesinden dışarı çıkıyorsun. # bg:fen # portrait:none
{
- serpent_fate() == "home":
    Aşağı tarlalar gölün altında kalmış. Geçitte insanlar evlerinden çıkmış, suya bakıyorlar. Kimileri de sana bakıyor.
- serpent_fate() == "sealed":
    Arkanda, kayanın derinlerinde bir şey tahtaya bir kez vuruyor. Sonra yalnızca sazların hışırtısı kalıyor.
- serpent_fate() == "passed":
    Tarlalar kuru. Gölün açığında uzun, solgun bir şekil bir an suyun üstünde yatıyor, sonra batıyor; sazlıklardan bir ördek sürüsü hep birden havalanıyor.
- else:
    Göl dümdüz ve gri. Üstünde hiçbir şey kıpırdamıyor.
}
{
- tam_fate() == "saved":
    Agathe Ana şalına sarınmış, iskelede bekliyor. Tam da yanında, bir battaniyeye sarılı. Sana teşekkür etmiyor. Elini iki elinin arasına alıp sımsıkı tutuyor; akşama bütün köy ne yaptığını bilecek.
    ~ shift_village(2)
- tam_fate() == "lost":
    Agathe Ana şalına sarınmış, iskelede bekliyor. Yüzüne bakınca sormasına gerek kalmıyor. Arkasını dönüp geçitten tek başına yukarı yürüyor, sen de gitmesine ses etmiyorsun.
- tam_fate() == "missing":
    Agathe Ana iskelede, geçitten gelen herkese Tam'ı görüp görmediklerini soruyor.
}
{ pip_taken:
    -> after_pip
}
-> dawn

= after_pip
Yukarı çıkarken pek konuşan olmuyor.
{ fate_corran == "with":
    { Learned ? corran_escort:
        Corran bir kez bile sana bakmıyor. Anneyi bu tünelden aşağı o indirdi, şimdi de kızı olmadan geri çıktı. İskelede sırtını sana dönüp basamaklara oturuyor.
        ~ shift(corran_trust, -3)
    - else:
        Lambayı Corran taşıyor. Sana hiçbir şey sormuyor, sen de buna minnettarsın.
    }
}
{ fate_ilse == "with": Ilse yol boyu hiçbir şey yazmıyor. Tahtası boş kalıyor. }
-> dawn

// ----------------------------------------------------------------------------

// Tünelden, bir sonraki perdenin okuduğu bilgiler.

// Yılan'a ne oldu: "home", "sealed", "slain", "passed"; tünele inilmediyse "none".
=== function serpent_fate() ===
{
- tunnel.serpent_dies:
    ~ return "slain"
- tunnel.open_it:
    ~ return "home"
- tunnel.seal_it:
    ~ return "sealed"
- tunnel.knot_holds:
    ~ return "passed"
- else:
    ~ return "none"
}

// Hiç inmediyse "home"; sonra "saved", "lost", ya da galeriye kimse girmediyse "missing".
=== function tam_fate() ===
{
- tam_stays_home():
    ~ return "home"
- tunnel.tam_safe:
    ~ return "saved"
- tunnel.tam_lost:
    ~ return "lost"
- else:
    ~ return "missing"
}

=== function promised_serpent() ===
~ return tunnel.bargain > 0
