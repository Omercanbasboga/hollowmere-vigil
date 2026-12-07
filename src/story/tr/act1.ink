// Birinci perde: çan, kale ve köy; geceye ve üç çapaya kadar.

=== act1 ===
~ kin = has_tag("creature_kin")
~ starting_trust()
-> opening

=== opening ===
Öğle yeni geçmişken gölün altındaki çan bir kez çalıyor. # bg:causeway # sfx:bell
{ race:
- "keepborn":
    Büyükannen sana çanın, surdan fazla sarkan çocuklar için uydurulmuş bir masal olduğunu söylemişti. Çan çaldığında elinde bir kova ziftle sur yolundasın; ziftin taşların arasından kapkara akışını izlerken aklından aptalca bir düşünce geçiyor: Büyükannen sana yalan söylemiş.
- "fenfolk":
    Çan çaldığında su merdiveninde Aldous'un eski kupalarını çalkalıyorsun. Ses kulağına varmadan çıplak ayaklarından yukarı tırmanıyor.
- "ashen":
    Mühürleri hep havayı sezer gibi sezmişsindir. Öğlenden beri gözlerinin ardına bir basınç oturmuş, bir türlü kalkmıyor. Çan çalınca baş ağrın, parmakla sıkılan bir fitil gibi sönüveriyor.
- "barrowkin":
    Senin halkın bayram günlerinde ölüleriyle konuşur; o yüzden göl altındaki bir çan sana hiç tuhaf gelmedi. Avluda duruyorsun, kucağındaki odunlar kayıyor. Suyun altında bir yerde, eski bir şeye bir soru sorulmuş.
- "hollowtouched":
    Çandan bir saat önce gölün çok aşağılarından sesler duydun, hepsi birden konuşmaya başladı. Sonra çan çalıyor ve susup dinliyorlar. Sen de dinliyorsun.
}
{ echoes >= 1:
    Bu çanı daha önce duydun. Bundan eminsin, ama ne zaman olduğunu söyleyemezsin. # dejavu
}
Ses bir daha gelmiyor. Aşağıda, köyde bir köpek havlamaya başlıyor ve susmuyor.
{ race != "fenfolk": Su merdivenine iniyorsun. Göl ne zaman bir tuhaflık etse Aldous ilk oraya koşardı. }
Merdivenin dibinde su dümdüz ve bulanık. Sonra kabarıyor ve içinden bir şey çıkıyor. # portrait:drowspawn:calm
Basamakları elleri üstünde tırmanıyor, sonra doğruluyor. Boyu bir kadın kadar, omzunda gri yünden, suyla ağırlaşmış bir yolcu şalı var. Yılan balığı ninnisini mırıldanıyor; Hollowmere'de her annenin beşik başında söylediği ninniyi.
Aldous'un mühür kazıdığı basamağa gelince duruyor.
* [Yerinden kıpırdama] # check:nerve:13
    Olduğun yerde kalıyorsun. Mırıltının üstünden kendi nefesini duyuyorsun.
    { roll("nerve", 13):
        Uzun uzun sana bakıyor. Sonra dönüp göle iniyor. Giderken şalın köşesinde kırmızı iplikle işlenmiş iki harf görüyorsun: H.C. # portrait:player:calm
        ~ truth = truth + 1
    - else:
        Farkında olmadan bir adım geri atıyorsun, topuğun yosuna basıp kayıyor. Düşerken eli kolunu kavrıyor. Sonra bırakıp suyun altına süzülüyor. Tuttuğu yerde dört gri iz kalıyor ve soğukları geçmiyor. # portrait:player:wounded
        ~ opening_marked = true
    }
* [Ona vur] # check:might:13
    { roll_tag("might", 13, "fighter"):
        Bütün ağırlığınla göğsüne vuruyorsun, basamaktan göle devriliyor. Şal yumruğunda kalıyor. Biri bir köşesini ufak, özenli ilmeklerle örmüş. Köydeki kızların yarısı bu ilmeği Agathe'den öğrendi. # portrait:player:calm
        ~ truth = truth + 1
    - else:
        Sen vuramadan bileğini yakalıyor ve bırakmıyor. Soğuk dirseğine kadar çıkıyor. Bırakıp suya kaydığında parmaklarının izi teninde kalıyor, gri, ısınmak da bilmiyor. # portrait:player:wounded
        ~ opening_marked = true
    }
* [Onunla konuş] # check:presence:13
    { roll("presence", 13):
        "Ninni, yılan balığım," diyorsun. Ninninin ilk dizesi bu, aklına gelen tek şey de bu.
        Mırıltı kesiliyor. Sonra suyla kısılmış bir kadın sesiyle cevap veriyor: "Kayık döndü kıyıya." Ninninin bir sonraki dizesi bu. Basamaklardan geri iniyor ve göl gri şalın üstüne kapanıyor. # portrait:player:calm
        ~ truth = truth + 1
    - else:
        Bir şey söylüyorsun. Sonradan ne dediğini kimseye anlatamazsın. Mırıltısı inceliyor, tizleşiyor; batmadan önce mührün üstünden uzanıp elini koluna koyuyor. Oradaki deri griye dönüyor, soğuğu da geçmiyor. # portrait:player:wounded
        ~ opening_marked = true
    }
* [Basamaktaki mührü oku] # check:wits:13
    Çömelip mühre bakıyorsun. Çizgiler Aldous'un, derin kazınmış.
    { roll("wits", 13):
        Üstlerinden çizikler geçiyor, beşi yan yana, bir el genişliğinde. Su tarafında başlayıp taşın yukarısına uzanıyorlar. Bunları kim yaptıysa mührün altındaymış, çıkmaya çalışıyormuş. Başını kaldırdığında o çoktan göle dönüyor. # portrait:player:calm
        ~ truth = truth + 1
    - else:
        Fazla uzun bakıyorsun. Gözlerini kaldırdığında sana doğru eğilmiş, parmakları kolunun arkasında. Sonra suya karışıp gidiyor; dokunduğu yer gri kalıyor, buz gibi. # portrait:player:wounded
        ~ opening_marked = true
    }
- Bekçi Aldous baharda öldü; sana defteri, mühür taşını yerinde tutan demir Çivi'yi ve çan çalarsa açılmak üzere bir mektup bıraktı. Mektubu yazın açtın, çünkü kale çok sessizdi.
Şöyle yazıyor: Çalarsa başlamış demektir. Defteri oku. Emin olan kimseye güvenme.
Defterin son sayfası koparılmış. Kalan dipte kırmızı bir mum izi var; oraya bir damga basılmış, sonra çekilip alınmış.
-> gate_word

// The Reeve's word comes to the gate, so the player knows the rule and the hour before the hub.
=== gate_word ===
Reisin kâtibi kale kapısında bekliyor. Geçidi koşarak çıkmış, soluk soluğa, şapkasını elinde evirip çeviriyor. # bg:gate # portrait:none
"Reisin selamı var, Bekçi. Bir sonraki çanda köyü kuyu başına çağırıyor, kura çekilecek." Gözünü şapkasına indiriyor. "Kura kime çıkarsa şafakta yolcu olarak aşağı inecek, mühürlere bakmaya. Sizi de orada istiyor. Özellikle tembihledi."
{ opening_marked: Gözü kolundaki gri izlere kayıyor. Bir şey sormuyor. }
Arkasında geçit köye dönen insanlarla dolu. Aralarında, kafasına üç beden büyük bir kasket geçirmiş on bir yaşlarında bir kız bir an duruyor ve başını kaldırıp sana bakıyor. Sonra kalabalık onu yutuyor.
"Bir sonraki çanda, Bekçi," diyor kâtip ve gidiyor.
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
    Kale çanı saati vuruyor. Karanlığa dört çan daha var. Aldous bunun üç işi baştan savma ya da bir işi adam gibi yapmaya yeteceğini söylerdi, sonra gidip üç iş yapardı. # bg:courtyard
    Kuyuya gitmeden bir işe vaktin var.
    Kura daha önce de çekildiyse isimler şapelin duvarındadır. Agathe Ana sonuncusunu hatırlayacak kadar yaşlı. Koca kasketli kız pazara doğru indi. Bu sabah biri eski kapı kulesinde ateş yakmış, oysa bir yıldır orada kimse yaşamıyor. Ayaklarının altındaki taş da sana mühürlerin gerçekten bakım isteyip istemediğini gösterir.
- 1:
    Toplantı bir çan vaktini yedi. Karanlığa iki çan kaldı. # bg:courtyard
- else:
    Kale çanı yine vuruyor. Karanlığa bir çan kaldı ve ışık açık çay rengine dönmüş. # bg:courtyard
}
+ {not chapel} [İsimler şapeline git]
    -> chapel
+ {not gatehouse} [Eski kapı kulesine bir bak]
    -> gatehouse
+ {not market} [Pazara in]
    -> market
+ {not stone_room} [Mühür taşının yanına in]
    -> stone_room
+ {not agathe} [Agathe Ana'ya uğra]
    -> agathe
+ {not cellar && well_meeting && fate_reeve == "ruling" && has_tag("hidden_paths") && has_tag("keep_lore")} [Dehlizden reisin evine geç]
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

// Şapeldeki güvelerle Agathe'nin hikâyesi birlikte, kalkanların ne olduğunu anlatmaya yeter.
=== function moths_and_story() ===
{ chapel && agathe:
    ~ learn(creatures_were_people)
}

=== function can_read_names() ===
~ return has_tag("read_wards") || has_tag("keep_lore") || has_tag("barrow_tongue") || (fate_ilse == "with" && ilse_trust >= 1)

// ----------------------------------------------------------------------------

=== chapel ===
Şapel kalenin en eski ve en soğuk odası. # bg:chapel # portrait:grave-moth:calm
Bütün duvarlara sıra sıra isimler oyulmuş, en eskileri sabun gibi aşınıp yumuşamış. Mezar güveleri kanatlarını katlamış, isimlerin üstünde oturuyor; ıslak kül gibi griler. İçeri girdiğinde kıpırdamıyorlar. Aldous onları yeniyle silkelerdi, onlar da hep aynı isimlere geri dönerdi.
{ has_tag("keep_lore"):
    En alt sırayı ezbere bilirsin: kurucular. Ailenin adı orada dört kez geçiyor. Çocukken bununla övünürdün.{ has_tag("ancestral_guilt"): Bu gece o isme bakmak istemiyorsun, nedenini de bilmiyorsun.}
}
{ echoes >= 1:
    -> own_name ->
}
* {can_read_names()} [Güvelerin altındaki isimleri oku]
    {
    - has_tag("read_wards"):
        Harfler aynı zamanda mühür işaretleri. Onları kim oyduysa taşın da okumasını istemiş.
    - has_tag("keep_lore"):
        Hangi sıranın kimin olduğunu, nereden başlayacağını bilirsin.
    - has_tag("barrow_tongue"):
        En eski sıra höyük yazısıyla, halkının mezar armağanlarına hâlâ kazıdığı o köşeli harflerle yazılmış. Kendi adını okur gibi rahat okuyorsun.
    - else:
        { has_tag("ward_blind"):
            Ilse güvelerin altındaki her ismin yerini biliyor. Güveleri parmak ucuyla tek tek kaldırıyor, sen altındakini okuyana kadar her birini tutuyor.
        - else:
            Ilse senin için okuyor. Her ismi tahtasına tebeşirle yazıyor, yeniyle siliyor, sonrakini yazıyor.
        }
    }
    En büyük güve yere yakın bir ismin üstünde: OSWY TARN, BALIKÇI. UZUN BUZ YILINDA SUYA İNDİ. Uzun buz yılında kimse hiçbir yere inmedi. O kış göl dibine kadar donmuştu. Aldous bunu yazmış.
    Daha yukarıda, en yeni isimlerin yanında yıl yok, her birinin ardında tek bir kelime var: YOLCU. Oymalar daha kararmamış.
    ~ add_name(name_oswy)
* [Güvelerin nereye konduğuna bak] # check:wits:13
    Kapının yanında durup güveleri tek tek sayıyorsun.
    { roll_tag("wits", 13, "read_wards"):
        Görmen biraz zaman alıyor. Kurucuların sırasında hiç güve yok, Bekçilerin sırasında da yok. Hepsi bir yolcunun adına konmuş, her isme bir güve, ve o isimlerin hiçbirinde yıl yok. En yeni oymanın üstündeki güvenin kanatlarında su damlaları var. Bu odada ıslak hiçbir şey yok. Bu gece gölden çıkıp gelmiş, merdivendeki şey gibi.
        ~ learn(creatures_were_people)
    - else:
        İki kez şaşırıyorsun, üçüncüsünde bir güve kalkıp başka yere konuyor ve sayım bozuluyor. Sonunda emin olduğun tek şey, Bekçilerin sırasından uzak durdukları.{ difficulty == "still": Kapıya en yakın olanın kanatları ıslak. Bunu fark ediyorsun, sonra aklın başka bir şeye kayıyor.}
    }
* [Elini güvelere uzat]
    İkisi parmaklarına yürüyor. Hiç ağırlıkları yok ve buz gibiler. Elini indirdiğinde üstünde kalıyorlar, salladığında tutunuyorlar.
* [Onları rahat bırak]
    Onları olduğu yerde bırakıyorsun, duvarlarda okuyabildiğin kadarını kapıdan okuyorsun.
- Çıkarken birkaç güve de seninle geliyor. Yakana konuyorlar ve pıtrak gibi yapışıp öyle geliyorlar.
{ agathe && not (Learned ? creatures_were_people):
    Şapelin basamağında Agathe'nin annesini düşünüyorsun, bütün gece açık kapının yanında oturuşunu. Bir de güveleri, kaç kez silkelenirlerse silkelensinler aynı isimlere dönüşlerini. Çan gecelerinde geçitten yukarı ne çıkıyorsa, eskiden nerede yaşadığını biliyor.
}
~ moths_and_story()
-> hub

= own_name
Bekçiler sırasında, Aldous'un altında, öyle taze oyulmuş bir isim var ki harflerin içinde hâlâ taş tozu duruyor. Senin adın. # dejavu
Buraya keskiyle giren olmadı. Olsa kuleden duyardın. Güveler duvardan teker teker inip ellerinin üstüne konuyor. # dejavu
~ learn(vigil_repeats)
->->

// ----------------------------------------------------------------------------

=== gatehouse ===
Kapı kulesi, garnizon geçen kış kasabaya çekildiğinden beri boş. Şimdi biri kullanıyor. # bg:gatehouse
Soğuk ocağın yanında bir döşek, kuruyup katılaşmış bir tencere lapa ve nişanları sökülmüş bir asker ceketi var. Ceketin sahibi merdivende oturmuş, bıçağını dizlerinin üstünde tutup şalgam soyuyor. İri bir adam, şakakları kırlaşmış; gözleri bir yıldır doğru dürüst uyumamış birininki gibi kıpkırmızı. # portrait:corran:calm
"Bekçi." Ayağa kalkmıyor. "Corran Vey. Yoldan geçiyordum derdim ama geçseydim görürdün."
{ has_tag("distrusted"): Bir gözü hep ellerinde. }
{ has_tag("feared"): Masadan öteye yaklaşmıyor, bıçağı da elinden bırakmıyor. }
{ remembers("corran_betrayer"):
    Uzun bir süre sana bakıyor, sonra başını çeviriyor. "Biz seninle..." Başını sallıyor. "Yok. Boş ver." # dejavu
}
{ has_tag("force") && has_tag("keep_lore"):
    -> sigil
}
* {remembers("corran_betrayer")} ["Reisin sana ne teklif edeceğini biliyorum."]
    -> confession(true) ->
    ~ set_fate("corran", "with")
    -> hub
* [Kalabileceğini söyle]
    "İstediğin kadar kal," diyorsun. "Buraya benden başka kimse gelmez."
    Bir kez başını sallayıp şalgamına dönüyor. Sen kapıdayken, "Bu gece o geçitten bir şey çıkarsa kapıda olurum," diyor. Ondan duyacağın teşekkür bu kadar.
    ~ shift(corran_trust, 1)
    ~ set_fate("corran", "with")
    -> hub
* (asked_why) [Garnizondan neden ayrıldığını sor]
    "Yemeklerden bıktım," diyor ve ağzının bir kenarıyla gülümsüyor.
    { has_tag("sense_lie"): Anlattıklarında doğru olan tek şey yemek. }
    Sessizliği sen bozmak zorunda kalana kadar uzatıyor, sonra sana da uyarsa bu gece kapıya göz kulak olacağını söylüyor.
    ~ set_fate("corran", "with")
    -> hub
* [Reisin adamlarını çağırt]
    -> turned_in

= sigil
Yüzünü görmeden parmağındaki yüzüğü görüyor ve ne yaptığını anlamadan ayağa fırlayıp topuklarını birleştiriyor. Bıçak merdivenden takırdayarak düşüyor. "Efendim." Ailenin armasının altında hizmet etmiş adamlar ona hâlâ saygı duyar.
* [Görev yerine dönmesini emret]
    "O halde nöbetinin başına, Çavuş."
    Kapı kemerine gidip sırtı sana dönük dikiliyor. Artık ona ne dersen yapacak.
    ~ shift(corran_trust, -1)
* [Ailenin yemin yüzüğünü ona ver]
    Yüzüğü parmağından çıkarıp uzatıyorsun. Önce almıyor.
    "Bunu hak etmedim."
    "Yine de sende kalsın."
    Ancak serçe parmağına oluyor. Başparmağıyla durmadan çeviriyor ve başka bir şey söylemiyor.
    ~ shift(corran_trust, 2)
* {remembers("corran_betrayer")} ["Reisin sana ne teklif edeceğini biliyorum."]
    -> confession(true) ->
- ~ set_fate("corran", "with")
-> hub

= turned_in
Seyis çırağını geçitten aşağı koşturuyorsun. Corran onun gidişini izliyor ve kıpırdamıyor.
Bir saat geçmeden reisin adamları geliyor, iki kişi, yanlarında hiç gerekmeyecek bir iple. Corran bileklerini uzatıyor. Kapıda dönüp sana bakıyor ve "Haklısın," diyor.
İki adamdan yaşlı olanı geride kalıp masaya beş gümüş sayıyor. Bir kaçağın başına konan ödül.
~ corran_trust = -3
~ set_fate("corran", "left")
* [Gümüşü al]
    Gümüşleri kesene süpürüyorsun. Bir çavuşa beş gümüş. Daha ağır gelir sanmıştın.
    ~ spoils = spoils + 1
* [Masada bırak]
    Adam omuz silkip gümüşleri kendi kesesine geri koyuyor.
- -> hub

// Corran'ın hikâyesinin nasıl bitebileceğini görmüş bir Bekçi için erken itiraf.
= confession(at_gatehouse)
"Reisin sana ne teklif edeceğini biliyorum," diyorsun. # dejavu
{ at_gatehouse:
    Şalgamı bırakıp bir süre ona bakıyor. # dejavu
- else:
    İçeri girip Aldous'un yatağının ucuna oturuyor ve bir süre ellerine bakıyor. # dejavu
}
"Af," diyor. "Geçen kış da teklif etmişti, yolcuyu aşağı ben götürürsem. Sazlıktan bir kadındı. Yol boyu kızının karnı doyacak mı diye sordu durdu. Evet dedim, ben bakarım. Onu taşa kadar götürdüm, yukarı tek başıma çıktım, ertesi sabah da kapıdan çıkıp yürüdüm, durmadan." Yüzünü iki eliyle ovuşturuyor. "Kimseye baktığım yok." # dejavu
~ learn(corran_escort)
~ learn_secret("corran_confessed")
~ shift(corran_trust, 1)
->->

// ----------------------------------------------------------------------------

=== market ===
Geçidin dibindeki pazar erkenden toplanıyor. Kimse bunun çan yüzünden olduğunu söylemiyor. # bg:village
{ has_tag("villagers_trust"): Yılan balığı tezgâhındaki balıkçı kadın sana aile adınla sesleniyor ve parasını sormadan eline tütsülenmiş bir yılan balığı tutuşturuyor. }
{ has_tag("outcast"): Mumcu seni görünce kepengini indiriyor. İçeriden sürgünün çekildiğini duyuyorsun. }
{ has_tag("feared"): Ekmek tezgâhındaki bir kadın küçük oğlunu bileğinden tutuyor ve sen geçip gidene kadar eteklerinin arkasında saklıyor. }
{ remembers("pip_bound"):
    -> wary_pip
}
Yılan balığı tezgâhıyla kuyu arasında bir yerde kesen gidiyor. İpin koptuğunu hissedip tam zamanında dönüyorsun: on bir yaşlarında, kafasına üç beden büyük bir kasket geçirmiş bir kız senden uzaklaşıyor. Acele etmiyor. İyiler hiç acele etmez.
* {has_tag("steal")} [Keseni geri arakla]
    Yanına sokulup keseni paltosundan geri alıyorsun, terbiye olsun diye de onun kendi ipinden bir parça. İkincisinin gittiğini hissediyor. Olduğu yerde kalıp sana açık bir hayranlıkla bakıyor.
    "Ver bakayım ipimi," diyor. "O benim."
    ~ shift(pip_trust, 1)
    -> meet
* [Peşine düş]
    { has_tag("cannot_hide"): Seni pazarın öbür ucundan duyuyor. Herkes duyuyor. "Merdivenden yuvarlanan araba gibisin!" diye bağırıyor omzunun üstünden ve koşmaya başlıyor. }
    { roll("nerve", 13):
        Onu ağ barakalarının arasında köşeye sıkıştırıyorsun, ikiniz de soluk soluğa. Keseyi kolunu sonuna kadar uzatıp sana tutuyor, gözünü de kaçırıyor.
        -> meet
    - else:
        Sen on adım atmadan ağ barakalarının arasında kayboluyor. Sonra keseni kuyu bileziğinin üstünde buluyorsun; içinde tek bir sikke bırakmış.
        -> hub
    }
* [Bırak gitsin]
    Gitmesine izin veriyorsun. Kuyuya giden yolun yarısında duruyor, dönüp bakıyor, sonra keseyi uzatarak sana geri geliyor.
    "Bağırmadın," diyor. Bundan kuşkulanmış gibi. "Niye bağırmadın?"
    ~ shift(pip_trust, 1)
    -> meet

= wary_pip
On bir yaşlarında, kafasına üç beden büyük bir kasket geçirmiş bir kız yılan balığı tezgâhının arkasından seni izliyor. Ona baktığında geri çekiliyor. # dejavu
"Beni elden çıkaran birinin suratı var sende," diyor. Ne demek istediğini kendisi de bilmiyor gibi. # dejavu
~ shift(pip_trust, -1)
* (not_this_time) ["Yapmayacağım. Bu sefer olmaz."]
    "Yapmayacağım," diyorsun. "Bu sefer olmaz." # dejavu
    { has_tag("oathbound"): Arabulucu sözü bağlar. Bunu bozarsan bir daha kimseyi ikna edemezsin. # dejavu }
    Kendine göre uzun sayılacak bir süre düşünüyor, sonra tezgâhın arkasından çıkıyor. # dejavu
    -> meet
* [Onu rahat bırak]
    -> hub

= meet
"Pip," diyor, sorduğunda. "Sadece Pip." # portrait:pip:calm
Köy ağzının altında bir sazlık şivesi var ve kış başında hiç kimsenin olmaması gerektiği kadar zayıf. Annesi kış ortasında yolcu olarak gitmiş, diye anlatıyor, mühürlere bakmaya. "Uzun sürer o yolculuklar. İşi bitince döner."
{ pip_trust >= 1:
    -> page
}
Konuşurken iki kez eli sol çizmesine gidip yokluyor.
* [Çizmesinde ne sakladığını sor] # check:presence:13
    "Çizmede ne var, Pip?"
    { roll_tag("presence", 13, "persuade"):
        Gözlerini kısıyor. "Reise söylemezsin, di mi?" Söylemeyeceğini söylüyorsun. İnanıyor, aşağı yukarı.
        ~ shift(pip_trust, 1)
        -> page
    - else:
        "Ayak," diyor ve elinin yetişmeyeceği yere çekiliyor. Ondan sonra çizmesini hep senden öbür yana tutuyor.
        ~ shift(pip_trust, -1)
    }
* [Sorma]
- -> ask_to_come

= page
Seni şöyle bir tartıp kararını veriyor. Çizmesinden katlanmış, kalın bir kâğıt çıkıyor; bir köşesinde yarım bir kırmızı mum damga hâlâ yapışık.
"Reisin evinde buldum," diyor, yani çalmış. "Damgalı, para eder bu. Sen okuma bilirsin, değil mi? Ne yazıyor?"
Yırtık kenarı Aldous'un defterinde kalan dibe birebir uyuyor. Onu nerede görsen tanırdın.
* (read_page) [Oku]
    En üstte, Aldous'un küçük, köşeli yazısıyla: Bu gece yenilendi. Korodan Marit, kız kardeşinin yerine, kendi rızasıyla. Tanrı beni affetsin. A.
    Altında yazı değişiyor, reisin kâtibinin eli bu; ondan sonrası yalnızca bir liste. O günden beri neredeyse her kış için bir isim, her ismin ardında aynı kelime: yolcu. Sondan yedinci satırda Edric Harl. Son iki satır, geride kalan son iki kışa ait. Coll Marrow. Nell, sazlık doğumlu.
    ~ learn(tithe_ledger)
    ~ learn(last_renewal)
    ~ add_name(name_coll)
    ~ add_name(name_nell)
    Pip yüzünü izliyor. "Eee?"
    ** ["Bir isim listesi. İyi sakla."]
        "İsimler," diyorsun. "İyi sakla. Satma, reise de gösterme."
        Büyük bir özenle katlayıp çizmesine geri koyuyor.
        ~ shift(pip_trust, 1)
    ** (took_page) ["Bu bana senden daha lazım. Ver onu."]
        Elini uzatıyorsun. Eline bakıyor, sonra sana. Sen ondan büyüksün; sayfayı veriyor. Tek kelime etmeden çekip gidiyor.
        ~ shift(pip_trust, -3)
        -> hub
* [Saklamasını söyle]
    "Çizmene geri koy," diyorsun, "başka kimseye de gösterme."
    Hemen koyuyor; haklı çıktığına sevinmiş.
    ~ shift(pip_trust, 1)
- -> ask_to_come

= ask_to_come
"Kaleye ben de gelebilir miyim?" diye soruyor. "Eşya taşırım. Taşımada iyiyimdir."
* [Gelsin]
    Sen evet demeyi bitirmeden geçidi yarılamış bile.
    ~ shift(pip_trust, 1)
    ~ set_fate("pip", "with")
* (promised) ["Gel o zaman. Annenin nereye gittiğini de bulacağım."]
    Bir anlığına on bir yaşında olmaktan çıkıyor; çok daha yaşlı biri gibi sana bakıp yalancı takımından olup olmadığını tartıyor. Sonra başını sallıyor ve sormadan çantanı elinden alıyor.
    { has_tag("oathbound"): Bu artık bir Arabulucu sözü ve seni bağlayacak. }
    ~ shift(pip_trust, 2)
    ~ set_fate("pip", "with")
* [Onu eve gönder]
    "Eve git, Pip."
    Gidiyor; sen fark et diye yol boyu önündeki taşı tekmeleye tekmeleye.
    ~ shift(pip_trust, -1)
    ~ set_fate("pip", "village")
- -> hub

// ----------------------------------------------------------------------------

=== stone_room ===
Kalenin altında kayaya oyulmuş bir merdiven iniyor, dibinde de mühür taşı var. # bg:wardstone
Adam boyunda tek bir kara taş bu, gölün nefesiyle ıslak. Aldous'un Çivisi tam ortasından başına kadar çakılı. Bu gece Çivi'den yere kadar kıl inceliğinde bir çatlak uzanıyor.
{ has_tag("ward_blind"): Mührün nerede olduğunu Aldous sana hep göstermek zorunda kalırdı. Taşta bir çatlak görebiliyorsun, o kadar. }
{ fate_pip == "with": Pip en alt basamakta kalıyor. "Göl gibi kokuyor," diyor, "ama daha eski." }
* {has_tag("mend_wards")} [Çatlağı onar]
    Neredeyse bir saat sürüyor; kendi nefesinden bir iplik, altında da Aldous'un eski sözleri. Sonunda ellerin titriyor{ has_tag("frail"):, oda dönmeyi bırakana kadar merdivene oturmak zorunda kalıyorsun}. Çatlak hâlâ orada. Ama daha dar.
    ~ shift_ward(1)
* {has_tag("read_wards")} [Mührü oku]
    Mühür bir düğüm ağıdır ve sen onu balıkçının ağ okuduğu gibi okursun, düğüm düğüm, yenilerini arayarak. Aldous son düğümü otuz yıl önce atmış, ama daha yenileri var. En yenisi aşağı yukarı bir kışlık ve iplikle atılmamış.
* {has_tag("sense_wards")} [Elini üstüne koy]
    Taş, tasmasını çeken bir köpek gibi avucunu çekiyor. Buna açlıktan başka ad bulamıyorsun. Bu adı bilmek de hiç hoşuna gitmiyor.
* {has_tag("hear_creatures")} [Dinle]
    Kulağını ıslak taşa dayıyorsun. Çandan önce duyduğun sesler orada, çok derinde. Bir sürü ses, hepsi aynı anda konuşuyor ama hiçbiri sana seslenmiyor.
* [Çatlağı Aldous'un defterinde ara] # check:wits:13
    Merdiven lambasının ışığında okuyorsun. Aldous hiçbir şey hakkında bu taş hakkında yazdığı kadar çok yazmamış.
    { roll_tag("wits", 13, "read_wards"):
        Bu çatlak daha önce de açılmış. Aldous her kış düğümlü bir iple ölçüp ölçüyü not etmiş: bir düğüm, iki düğüm, üç. Otuz yıl önce tek bir kışta dört düğüme varmış. Ondan sonraki satırda yalnızca şu yazıyor: Yenilendi. M. Ertesi kış çatlak yine bir düğüme inmiş ve yeniden büyümeye başlamış.
        ~ learn(last_renewal)
    - else:
        El yazısı küçük ve sıkışık, lamba da durmadan titreşiyor. Kışlar, hava durumu, ziftin fiyatı ve sana hiçbir şey anlatmayan bir sürü düğüm buluyorsun. Aşağı nasıl indiysen yukarı da öyle çıkıyorsun.
    }
* (touched_nail) [Elini Çivi'ye koy]
    Çivi soğuk ve yalnızca demir. Aldous onunla ne yapabiliyorduysa, o hüneri sana bırakmamış. Soğuk dirseğine kadar çıkana dek elin üstünde öylece duruyorsun.
    { roll("luck", 13):
        Elini çektiğinde Çivi'nin üstündeki bir oyuğa sıkışmış, nemden kararmış teneke bir kutu görüyorsun. İçinde bir parça Aldous'un mühür mumu ve bir tutam iplik var. Mumu başparmağınla çatlağa, gidebildiği kadar derine bastırıyorsun. Çatlak hâlâ orada. Artık eskisi kadar taze durmuyor. # luck:good
        ~ shift_ward(1)
        ~ fortune += 1
    - else:
        Farkında olmadan üstüne yükleniyorsun. Taşın içinde bir şey tıkırdıyor, küçük, kuru bir ses, ve çatlak yere doğru bir parmak daha uzuyor. Elini Çivi'den çok yavaş çekiyorsun. # luck:bad
        ~ shift_ward(-1)
    }
    Sonra yukarı çıkıyorsun.
- -> hub

// ----------------------------------------------------------------------------

=== agathe ===
Agathe Ana sazlıktan önceki son kulübede oturur ve kapısı her zamanki gibi açıktır. # bg:hut # portrait:agathe:calm
Hollowmere'in en yaşlı kadını; köyün epey bir kısmını toprağa vermiş. Ayaklarını sıcak bir tuğlaya dayamış, ateşin başında ağ yamıyor.
{ has_tag("fire_weak"): Ocak harıl harıl yanıyor. Ateşe en uzak tabureye oturuyorsun, yine de sıcağını yüzünün bir yanında bir el gibi hissediyorsun. }
{ has_tag("heal") && has_tag("villagers_trust"): Büyükannenin kız kardeşidir; gerçi bunu bahane edip turbasını taşımaktan bir kez bile yırtmana izin vermedi. }
{ remembers("tam_saved"):
    Torunu Tam kapının hemen içinde, çizmelerini çıkarmış oturuyor; hiç âdeti değildir. "Rüyamda boğuldum," diyor ve buna gülmüyor. # dejavu
- else:
    Torunu Tam kapı aralığında; on beş yaşında, sırık gibi bir oğlan. Çizmelerini, gitmemesi söylenen bir yere gidecek birinin özeniyle bağlıyor.
}
"Duydun demek, {name}," diyor Agathe. Gözünü ağdan kaldırmıyor.
{ opening_marked: Sonra kaldırıyor, koluna bakıyor. Sormadan bileğini tutuyor, gri izlere kaz yağı sürüp eski bir yelken bezi şeridiyle sarıyor ve yeniden ağına dönüyor. }
"Kardeşim Jory, ben dokuz yaşındayken yolcu olarak gitti. Mühürlere bakmaya. O zaman da öyle derlerdi." Bir düğümü dişleriyle sıkıyor. "Gittiği ilk kış, çanın çaldığı bir gece annem kapıyı açık bıraktı. Geçitten yukarı bir şey çıktı, annemin onu uyuturken söylediği türküyü mırıldanarak. Annem sabaha kadar onunla oturdu. Ne olduğunu ona hiç sormadım."
~ add_name(name_jory)
{ remembers("ending_07"):
    Sana yan gözle bakıyor. "Rüyamda Jory eve geldi, ondan bir yıl sonra aşağı inen Crane kızıyla. Hesta. İkisi yan yana bizim basamakta oturdular." Kaşlarını çatıyor. "Onları geçitten bir Bekçi çıkarmış, öyle dedi. Sen miydin?" # dejavu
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
* (warned) [Tam'a bu gece evde kalmasını söyle]
    "Çıkar çizmelerini, Tam. Bu gece hiçbir yere gitmiyorsun."
    Ninesine bakıyor. Ninesi ateşe bakıyor. Bir süre sonra oturup bağcıklarını çözmeye başlıyor.
* [Oğlanı kendi haline bırak]
    Ona bir şey demiyorsun. Sen çıkarken o çoktan sokaktan su merdivenine doğru gitmiş, yolcuların aşağı indiği yere.
- (done)
{ chapel && not (Learned ? creatures_were_people):
    Dönüş yolunda şapel duvarındaki güveleri düşünüyorsun; Aldous kaç kez silkelerse silkelesin aynı isimlere dönüşlerini. Agathe'nin annesine geçitten ne çıktıysa, evinin yolunu biliyormuş.
}
~ moths_and_story()
-> hub

= hymnbook
{ has_tag("heal") && has_tag("villagers_trust"):
    Kalkıp gitmek üzereyken tuz kutusunun arkasına uzanıyor ve eline bir kitap tutuşturuyor: küçük, siyah, sırtı olta ipiyle dikilmiş. Kurucuların ilahi kitabı. "Büyükannenindi, ondan önce de onun annesinin. Kaleye dönmek istiyor."
- else:
    Tuz kutusunun arkasına uzanıyor ve eline bir kitap tutuşturuyor: küçük, siyah, sırtı olta ipiyle dikilmiş. "Bu evde benden eski. Annem korodan kaldığını söylerdi. Bir gün kaleye geri gitmeli derdi."
}
İlk boş sayfada, solmuş kahverengi mürekkeple: Sabine Ure, koro ustası, bu kitap onundur.
~ add_name(name_sabine)
->->

= choir_book
* [Koro köyde bir şey bırakmış mı, sor] # check:presence:9
    "Koro gittiğinde," diyorsun, "eşyalarından burada kalan oldu mu?"
    { roll_tag("presence", 9, "villagers_trust"):
        Ağın üstünden sana bir süre bakıyor. Sonra ağı bırakıyor.
        -> hymnbook ->
    - else:
        "Her şey konduğu yerde durur," diyor, sıradaki düğümü sıkıyor ve konu orada kapanıyor.
        { difficulty == "black":
            Daha sokaktan çıkmadan yan komşu, Bekçi'nin gelip koronun eşyalarını sorduğunu duymuş bile. Akşama kadar bütün sokak duyar.
            ~ shift_village(-1)
        }
    }
* [Bırak ağını örsün]
    Bir süre yanında oturup işini yapmasına izin veriyorsun.
- ->->

// ----------------------------------------------------------------------------

// Kale Soyu Gölgeler geçidin altındaki yolu bilir. Toplantıdan önce açılmaz.
=== cellar ===
Mutfak ocağının arkasında, büyükbabanın bir zamanlar gösterip unutmanı söylediği bir döşeme taşının altından, geçidin altından reisin kilerine uzanan bir dehliz var. # bg:cellar
Alçak bir dehliz, yılan balığı kokuyor, reisin şarap raflarının arkasından çıkıyor. Yukarıda reis çalışma odasında yalnız, tek bir mumun ışığında yazı yazıyor. Masada, yanı başında, Aldous'unkiyle aynı deriden ciltlenmiş bir defter duruyor.
* [Masadaki defteri oku]
    Ateşe bakmaya kalkmasını bekleyip sandalyesinin arkasından okuyorsun. Aldous'un defterinden eksik olan sayfanın temize çekilmiş bir kopyası. En üstte Korodan Marit. Sonraki kışların çoğu için birer isim. Sona yakın kendi oğlu. Coll Marrow, bir de Nell adında sazlıklı bir kadın.
    ~ learn(tithe_ledger)
    ~ learn(last_renewal)
    ~ add_name(name_coll)
    ~ add_name(name_nell)
    ** [Sayfayı al, kuyu direğine as]
        Bıçağınla kesip çıkarıyorsun ve kuyudaki çiviye takıyorsun; ilk ışıkla bütün köy görecek. Sen kaleye varmadan bağırışlar başlıyor.
        ~ set_fate("reeve", "exposed")
        ~ shift_village(-1)
    ** [Olduğu yerde bırak]
        Masada bırakıyorsun. Sayfa kaybolsa evine birinin girdiğini anlardı.
* [Onu sessizce yakala]
    Aranızda mum kalacak şekilde arkasından yaklaşıyorsun. Seni pencere camında görüyor ve kalemini bırakıyor.
    Bağırmıyor. Ellerini görebileceğin yerde tutarak önünden kiler merdivenini iniyor, dehlizin yarısında da "Kendi oğlumu gönderdim, biliyor musunuz," diyor. Onu kalenin eski soğuk deposuna kilitliyorsun. Götürdüğünü kimse görmedi.
    ~ set_fate("reeve", "seized")
* [Geldiğin yoldan dön]
    Onu mumuyla baş başa bırakıyorsun.
- -> hub

// ----------------------------------------------------------------------------

=== well_meeting ===
Çan bütün köyü kuyunun başına toplamış. # bg:well # portrait:reeve:calm
{ has_tag("outcast"):
    -> barred ->
}
{ has_tag("villagers_trust"): Biri aile adını da ekleyerek sana "Bekçi" diye sesleniyor; önde yer açıyorlar. }
{ has_tag("feared"): İnsanlar fark ettirmeden etrafında bir boşluk bırakıyor. Bir kadın küçük kızını kucaklayıp içeri götürüyor, oysa kız hiç üşümüyordu. }
{ opening_marked:
    Öndeki bir adam kolundaki gri izleri görüp karısını dürtüyor. Fısıltı kalabalığın arkasına doğru yayılıyor ve insanlar senden biraz daha uzaklaşıyor.
    ~ shift_village(-1)
}
Reis Odo Harl elinde fenerle kuyu bileziğinin üstünde duruyor. Derli toplu, yorgun bir adam, sırtında iyi bir palto. Bunları daha önce de söylemiş, her seferinde de ona inanmışlar.
{ remembers("reeve_tithed"):
    Seni görünce yüzü kül gibi oluyor. "Rüyamda ağzını gördüm," diyor, kimseye bakmadan. Sonra kendini toparlayıp yeniden başlıyor. # dejavu
}
"Dün gece geçitte üç tanesi görülmüş. Bunun ne demek olduğunu hepiniz biliyorsunuz. Mühürlerin bakıma ihtiyacı var. Şafakta içimizden biri aşağı inecek, kurayla, her zamanki gibi."
İnsanlar başlarını sallıyor. Kimse itiraz etmiyor. Öndeki bir kadın oğlunu kendine öyle sıkı bastırıyor ki çocuk sızlanıyor.
Agathe Ana da orada, yalağa yaslanmış. Reisin kâtibi bileziğin yanında, kura çömleğini göğsüne bastırmış duruyor. Kilden bir çömlek bu; içindeki midye kabuklarının her birinin iç yüzüne bir isim kazınmış.
Kalabalığın kenarında kır saçlı bir kadın duruyor; sırtında koro rahibesi paltosu, boynunda iple asılı bir yazı tahtası. Rahibe Ilse. Otuz yıldır ağzından tek kelime çıkmadı. Şimdi sana bakıyor.
{ remembers("ilse_bound"):
    -> ilse_dream ->
}
* (backed) [Reisi destekle]
    "Reis haklı," diyorsun. "Ne diyorsa onu yapın."
    Kalabalığın içinden bir cereyan gibi rahatlama geçiyor. Kenarda Ilse tahtasını indiriyor.
    { has_tag("oathbound"): Artık herkesin önünde köye söz verdin. Arabulucu sözü geri alınmaz. }
    ~ shift_village(1)
    ~ shift(ilse_trust, -1)
* (priced) [Destekle, ama bunun bir bedeli olduğunu görsün]
    "Reis haklı," diyorsun, söylerken de gözünü onun gözünden ayırmıyorsun ki bunun kaça mal olduğunu bilsin.
    Anlıyor. Kalabalık seyrelince seni yalağın başında buluyor ve eline bir kese sıkıştırıyor. "Kalenin bakımı için." Ilse kesenin el değiştirdiğini görecek kadar yakında.
    { has_tag("oathbound"): Köye sözünü verdin, üstüne bir de onun gümüşünü aldın. }
    ~ shift_village(1)
    ~ shift(ilse_trust, -2)
    ~ spoils = spoils + 1
* (exposed) {reeve_proof()} [Yolculuğun ne olduğunu anlat]
    -> expose
* (voted) {has_tag("villagers_trust") && can_persuade()} [Kararı köye bırak]
    "O zaman köy karar versin," diyorsun. "Ne reis ne de ben. Kuradan yana olanlar el kaldırsın."
    Bir süre kimse kıpırdamıyor. Sonra eller kalkıyor, yavaş yavaş, neredeyse hepsi. Korkuyorlar ve bildikleri şey kura. Reis sana minnete benzer bir şeyle bakıyor; senin istediğin bu değildi.
    Sonuca uyacağını söyledin onlara.
    { has_tag("oathbound"): Bütün köyün önünde verilmiş bir Arabulucu sözü. İstesen de istemesen de seni bağlayacak. }
    ~ shift_village(2)
* (sold) {market.page.took_page && fate_reeve == "ruling"} [Sayfayı reise gizlice göster, fiyatını söyle]
    Toplantıdan sonra onu yalağın başında yakalıyorsun ve sayfanın mum damgalı köşesini ona şöyle bir gösteriyorsun. Donup kalıyor, sonra tek kelime etmeden kesesine uzanıyor. Sen seyrederken sayfayı yalağın başında kendi feneriyle yakıyor.
    ~ spoils = spoils + 1
* [Geçitteki üç şeyi kimin gördüğünü sor] # check:presence:13
    "Kim gördü onları?" diyorsun, arkadakiler duyacak kadar yüksek sesle. "Geçitteki üç taneyi. Kim oradaydı?"
    { roll_tag("presence", 13, "villagers_trust"):
        Başlar dönüyor. Herkes yanındakine bakıyor, yanındaki de bir başkasına. Sonunda ortaya çıkıyor ki kimse bir şey görmemiş. Kâtip demirciye söylemiş, demirci de herkese. Reis kâtibin dikkatli bir adam olduğunu söylüyor ve bu sefer kimse başını sallamıyor.
        Kalabalığın kıyısında Ilse tahtasına bir şey yazıyor, okuyor ve silmeden bırakıyor.
        ~ shift_village(1)
        ~ shift(ilse_trust, 1)
    - else:
        Soru ağzından istediğinden sert çıkıyor. "Bekçi yukarıda, kalede, kapısı kapalı oturuyordu," diyor reis, yumuşacık. "Biz aşağıdaydık." Birkaç kişi gülüyor. Sorunu cevaplayan çıkmıyor.
        ~ shift_village(-1)
    }
    Reis bilezikten iniyor. Kura ilk ışıkla çekilecek.
* (went_alone) [Sonra reisi tek başına bul]
    -> cornered
* [Hiçbir şey söyleme]
    Bir şey demiyorsun. Reis bilezikten iniyor. Kura ilk ışıkla çekilecek, o sırada sen kalede olacaksın.
- -> ilse_joins

= barred
Sokağın ucundaki reisin adamı önüne geçip yolunu kesiyor. "Sazlıklılar haberi sazlıktan dinlesin," diyor.
{ has_tag("sneak"):
    Sen de öyle yapıyorsun. Su kıyısından dolanıp reisin evinin arkasındaki sazlıktan çıkıyorsun; mutfak penceresi açık. Reisin kâtibi bir listeden isimler okuyor, reis de diyor ki: "O olmaz, ikizleri var. O da olmaz, karımın kuzeni."
    Kurayı o mutfakta, isim isim kendileri seçiyorlar.
    Arkadan dolanıp kuyuya vardığında o çoktan bileziğin üstüne çıkmış.
- else:
    Sokağın ucunda durup adamın omzunun üstünden dinliyorsun.
}
->->

= ilse_dream
Tahtaya bir şey yazıp yalnızca senin görebileceğin şekilde kaldırıyor. # dejavu
{ has_tag("ward_blind"):
    Koronun yazısını okuyamıyorsun. Ama sana gülümsüyor, hiç beklemediğin bir şey bu. Sonra boğazına dokunuyor. # dejavu
- else:
    RÜYAMDA TAŞIN İÇİNDE ŞARKI SÖYLEDİM. O KADAR KÖTÜ DEĞİLDİ. # dejavu
}
~ shift(ilse_trust, 1)
->->

= expose
{
- remembers("reeve_tithed"):
    "Sorun ona, taşın ağzı neye benziyor," diyorsun. "Gördü onu. Onları oraya o gönderiyor." # dejavu
    Reis ağzını açıyor ama sesi çıkmıyor, kimsenin de başka kanıta ihtiyacı kalmıyor. # dejavu
- market.page.read_page:
    "Yolculuk falan yok," diyorsun. "Bir liste var. Aldous tuttu, reisin kâtibi tamamladı. Her kış içinizden biri mühür taşına gönderildi ve geri getirilmedi. Kendi oğlu da listede."
- well_meeting.barred && has_tag("sneak"):
    "Kura falan yok," diyorsun. "Bir saat önce mutfak penceresinin önünde seçerken duydum onu. O olmaz, ikizleri var. O da olmaz, karımın kuzeni."
- has_tag("sense_lie"):
    "Yalan söylüyor," diyorsun. "Mühürlerin bakım istediği doğru. Gerisi yalan. Yolcuların nereye gittiğini sorun ona."
    Anlatıyor. Kötü anlatıyor; yalan her kelimesinden sızıyor ve nereye kulak vereceklerini sen gösterdiğin için artık hepsi duyabiliyor.
- else:
    "Kalenin beratında yolculardan tek söz yok," diyorsun. "Okudum. Ailem yazdı onu. Kimse aşağıya bir şeye bakmaya gönderilmedi. Nereye gittiklerini sorun ona."
}
{ village_trust <= -1:
    Bir an meydanda çıt çıkmıyor. Sonra onu bilezikten aşağı çekiyorlar. Paltoların arasında gözden kayboluyor; kalabalık yeniden açıldığında yalağın yanında yatıyor, insanlar da birbirlerinin yüzüne bakmadan yanından uzaklaşıyor.
    Bu gece kimse kura çekmiyor.
    ~ set_fate("reeve", "dead")
- else:
    Onu bilezikten aşağı çekiyorlar. Biri vuruyor, sonra bir başkası; sonunda onları reisin üstünden çekip alan demirci oluyor. Reis yalağın yanında çamura oturmuş, kırık feneri yanında, kalkmaya çalışmıyor.
    Bu gece kura çekilmeyecek. İnsanlar öfkeli ve korkmuş, evlerine dağılıyor; öfkenin bir kısmı da sana.
    ~ set_fate("reeve", "exposed")
}
~ shift_village(-1)
-> ilse_joins

= cornered
Kalabalık dağıldığında onu yalağın başında yalnız buluyorsun, ellerindeki fener isini yıkıyor.
"Bunun neye mal olduğunu bilmediğimi sanıyorsunuz," diyor, sen daha bir şey demeden. "Dokuz yıl önce kurayı çekmek bana düştü ve kendi oğlumun adını çektim. Edric. Geri koyabilirdim. Kimse bilmezdi." Ellerini iyi paltosuna siliyor. "Geri koymadım. O yüzden bana bedelden söz etmeyin, Bekçi."
{ has_tag("sense_lie"): Her kelimesi doğru. Bu hikâyeyi, dinleyende ne bıraktığını bilecek kadar çok anlatmış. }
* [Listeyi kimin tuttuğunu sor] # check:presence:17
    "Sen kurayı çekmeden önce biri onun adını yazmıştı," diyorsun. "Listeyi kim tutuyor, Odo?"
    { roll_tag("presence", 17, "sense_lie"):
        O kadar uzun susuyor ki dönüp gideceğini sanıyorsun. "Kâtip," diyor. "Aldous'unki gibi ciltlenmiş bir defterde. Ondan önce Aldous tutardı, Aldous'tan önce de ondan önceki Bekçi. Edric de orada, bakmak isterseniz. Sondan yedinci."
        ~ learn(tithe_ledger)
        ~ add_name(name_edric)
    - else:
        "Liste yok," diyor. "Bir kura var, bir de baharı görmek isteyen bir köy." Bunu, kapı önlerinde hâlâ bekleyenler duysun diye yüksek sesle söylüyor. Sabaha Hollowmere'in yarısı, Bekçi'nin yalağın başında reisin üstüne gittiğini bilecek.
        ~ shift_village(-1)
    }
* [Bırak gitsin]
- Evine gidiyor. Kura şafakta çekilecek.
-> ilse_joins

// ----------------------------------------------------------------------------

=== ilse_joins ===
Geçitten yukarı dönerken Rahibe Ilse yanına geliyor. # bg:causeway # portrait:ilse:calm
{ has_tag("ward_blind"):
    -> signs
}
Yürürken tahtasına yazıyor, kaldırıyor, yarısını yeniyle silip yeniden yazıyor. ESKİ İLAHİLERİ BİLEN BİRİNE İHTİYACIN OLACAK. BEN BİLİRİM.
-> choose

= signs
Bir şey yazıp kaldırıyor. Başını iki yana sallıyorsun; koronun yazısı yarı yarıya mühür işareti ve sen onları hiçbir zaman göremedin. Bir süre sana bakıyor. Sonra tahtayı indiriyor.
Sağ elini düz tutup iki kez aşağı bastırıyor: bekle. Sıkılı bir yumruk, sertçe çevriliyor: hayır. Sonra beş parmağını açıp kara suya doğru aşağı uzatıyor: onlar.
Her birini doğru yapana kadar sana tekrarlatıyor. Sonuncusu için dört kez denemen gerekiyor. Pek aldırmıyor gibi.
-> choose

= choose
* [Bitirmesini bekle]
    { has_tag("ward_blind"):
        Geçitte durup bekliyorsun. Bunu tahta olmadan nasıl söyleyeceğini bulması biraz sürüyor. Sonunda parmağıyla senin göğsüne dokunuyor, bekle işaretini yapıyor ve sana başını eğiyor. Onu bekleyenin pek çıkmadığını seziyorsun.
    - else:
        Geçitte durup bekliyorsun. Uzun süre yazıyor, sonra hepsini silip yalnızca şunu yazıyor: BEKLEDİĞİN İÇİN SAĞ OL. ÇOĞU KİŞİ BEKLEMEZ.
    }
    ~ shift(ilse_trust, 1)
    ~ set_fate("ilse", "with")
* {agathe.hymnbook} [Agathe'nin ilahi kitabını göster]
    Küçük siyah kitabı ona uzatıyorsun. İlk sayfadan açıyor ve rüzgârın ortasında durup Sabine Ure'nin adını okuyor, sonra kitabı büyük bir dikkatle sana geri veriyor.
    ~ shift(ilse_trust, 1)
    ~ set_fate("ilse", "with")
* [Gelebileceğini söyle, yürümeye devam et]
    "İstersen gel," deyip yürüyorsun. Biraz sonra arkandan ayak seslerini duyuyorsun.
    ~ set_fate("ilse", "with")
* [Evine dönmesini söyle]
    "Evine dön, Rahibe. Bu koro işi değil."
    Sen yürürken o geçitte kıpırdamadan kalıyor. Dönüp baktığında köye doğru iniyor, yavaş yavaş, tahtasını göğsüne bastırmış.
    ~ set_fate("ilse", "left")
- -> hub

// ----------------------------------------------------------------------------

=== nightfall ===
Karanlıktan önceki son çan. Güneş uzaktaki sazlıkların ardına iniyor ve göl bir anda griden karaya dönüyor. # bg:courtyard # sfx:bell
Mutfakta ne varsa ayakta yiyorsun.
{ fate_pip == "unmet":
    { market.meet:
        Odun yığınında bir şey hapşırıyor. Pip bu; saçında saman, kasketi bir gözünün üstüne kaymış. Geçitten seni takip etmiş, bir saattir odunların arasında saklanıyor. "Eve gitmiyorum," diyor, sen söylemeden. "Evde daha kötü."
    - else:
        Odun yığınında bir şey hapşırıyor. {market: Pazardaki kız bu; saçında saman, kasketi bir gözünün üstüne kaymış.|On bir yaşlarında bir kız bu; saçında saman, üç beden büyük kasketi bir gözünün üstüne kaymış.} Geçitten seni takip etmiş, bir saattir odunların arasında saklanıyor. Adını sorunca "Pip," diyor. "Eve gitmiyorum. Evde daha kötü."
    }
    { market.page.took_page: Yüzüne bakmıyor, bir elini de sayfanın eskiden durduğu çizmesinin üstünden ayırmıyor. }
    ~ set_fate("pip", "with")
}
{
- fate_corran == "with" && fate_pip == "with":
    Corran kimse istemeden ekmeğin ucunu kesip Pip'e veriyor. Pip teşekkür etmeden alıyor, Corran da bunu bekliyor gibi değil. Kızın yiyişini, sönmesin diye başında beklemesi söylenmiş bir ateşi izler gibi izliyor.
- fate_corran == "with":
    Corran kapı kulesinden bir kayık kancası getirmiş, basamakta oturup ucunun pasını sürtüyor.
- fate_pip == "with":
    Pip ekmeği bulmuş, iki eliyle yiyor; lokmaların arasında gözü kapıda.
}
{ fate_ilse == "with":
    Ilse avluyu dolaşıp lambaları yakıyor. Belli bir sırayla yakıyor: önce sol taraf, sonra kuyu, sonra sağ.{ not has_tag("ward_blind"): Sorduğunda yazıyor: KORONUN SIRASI. ALIŞKANLIK.}
}
{ fate_corran != "with" && fate_pip != "with" && fate_ilse != "with":
    Seninle yemek yiyen kimse yok. Aldous da son kışında böyle yerdi, mutfak masasının başında ayakta; onu istediğinden biraz daha iyi anlıyorsun.
}
{ fate_pip == "with" && remembers("pip_mere"):
    Pip su merdiveninin yanına yaklaşmıyor. Sorduğunda, "Rüyamda çok uzun süre üşüdüm," deyip gülüyor. # dejavu
}
{ fate_pip == "with" && remembers("pip_dead"):
    { fate_corran == "with":
        Corran basamaktan kalkıp Pip'le kapının arasına geçiyor. Daha hiçbir şey olmadı. Oraya nasıl geçtiğine kendisi de şaşırmış. # dejavu
    - else:
        Bir bakıyorsun, kalkıp Pip'le kapının arasına geçmişsin. Daha hiçbir şey olmadı. Neden yaptığını söyleyemezsin. # dejavu
    }
}
Sonra kapıdan bir mırıltı yükseliyor.
- (choices)
* {fate_pip == "with" && remembers("pip_mere")} ["Bu gece ne duyarsan duy, gölden uzak dur."]
    "Pip. Bu gece ne duyarsan duy, gölden uzak dur. Kimi duyarsan duy." # dejavu
    { pip_trust >= 1:
        -> mere_promise ->
    - else:
        Omuz silkiyor. # dejavu
    }
    -> choices
* (pip_inside) {fate_pip == "with" && remembers("pip_dead")} ["Pip. İçeri. Hemen."]
    "Pip. İçeri. Hemen." # dejavu
    İstediğinden sert çıkıyor. Tartışmadan gidiyor, bu da seni biraz korkutuyor; arkasından kule kapısının çarptığını duyuyorsun. # dejavu
    -> choices
+ [Kapıya in]
    -> door

= mere_promise
Suya bakıyor. "Peki," diyor. "Kim olursa." # dejavu
->->

// ----------------------------------------------------------------------------

=== door ===
Kale kapısının dışında bir şey durmuş, mırıldanıyor. # bg:gate # portrait:drowspawn:calm
{
- fate_corran == "unmet":
    Corran çoktan orada, elinde kayık kancası, onunla kapının arasında. Bir gözünün üstünde kesik var. "Gitmiyor," diyor, dönüp bakmadan. "İki kere vurdum. Gitmiyor." Ondan gelmesini hiç istemedin. Yine de geldi.
    ~ set_fate("corran", "with")
- fate_corran == "with":
    Corran omzunun dibinde, kancayı alçakta tutuyor.
}
Bir insan boyunda. Ağırlığını tek bacağına vermiş, hafifçe eğik duruyor. Üstünden su akıyor ve akması durmuyor. Ezgi ağır, her dizenin sonunda yükseliyor; çocuk uyutmak için söylenen türden.
Geçidin aşağısında başkaları da var, sığlıkta iskele kazıkları gibi dikilmişler. Susmuşlar, bunu dinliyorlar.
{ fate_pip == "with" && not nightfall.pip_inside: Pip yanında kıpırtısız kalıyor. }
{ has_tag("serpent_kin"): Bu ezgiyi biliyorsun. Her sazlık çocuğu bilir. Annen beşiğinin başında sana söylerdi. }
{ has_tag("hear_creatures"): Mırıltının altındaki sözleri duyabiliyorsun. Ninni, yılan balığım, ninni. Sazlık damın, çamur döşeğin. Ninni, geliyorum. }
* {remembers("nell_named")} ["Nell."]
    -> named
* {has_tag("heal") && has_tag("creature_kin")} [Ellerini üstüne koy]
    -> laid_hands
* {has_tag("creature_kin") && has_tag("sneak")} [Aralarına yürü]
    -> walked_out
* {has_tag("speak_creatures")} [Onunla konuş]
    -> spoke
* {not has_tag("no_combat")} [Öldür]
    -> kill
* {has_tag("no_combat") && fate_corran == "with"} [Corran'a işini bitirmesini söyle]
    -> corran_kills
* [Ateşle kovala]
    -> drive_off
* (listened) [Dinle]
    -> listen

= named
"Nell," diyorsun. İsmin nereden geldiğini bilmiyorsun. Ağzında öylece beliriveriyor. # dejavu
Mırıltı bir dizenin ortasında kesiliyor. Bir süre olduğu yerde kalıyor, üstünden su akmaya devam ediyor; sonra dönüp ses çıkarmadan su merdiveninden aşağı iniyor. # dejavu
{ fate_pip == "with" && not nightfall.pip_inside:
    "O benim annemin adı," diyor Pip. Sesi incecik kalmış. "Sen annemin adını nereden biliyorsun?" # dejavu
}
~ learn(creatures_were_people)
~ learn(nell_named)
~ add_name(name_nell)
-> after

= laid_hands
Kapıyı açıp ellerini üstüne koyuyorsun. İliklerine kadar soğuk, gölden de soğuk.
Bir nefeslik süre yosun da su da çekiliyor ve bir kadın yüzü beliriyor. İnce, sazlık esmeri; senin ardında birini arıyor. Adı kendi kafanın içinde bir yerden geliyor. Kendini tutamadan "Nell," diyorsun.
Sonra yeniden su oluyor ve merdivenden aşağı iniyor.
{ fate_pip == "with" && not nightfall.pip_inside: "Yüzü vardı," diyor Pip. Yenine yapışmış. Bunun farkında olduğunu sanmıyorsun. }
~ learn(creatures_were_people)
~ learn(nell_named)
~ add_name(name_nell)
-> after

= walked_out
Kapıyı açıp dışarı çıkıyorsun. Sana bakmıyor. Hiçbiri bakmıyor. Suda bir kazık daha olmuşçasına aralarından geçitten aşağı yürüyorsun; arkanda kimse nefes almıyor.
Geçidin dibinde içlerinden biri dönüp surun eteği boyunca ilerliyor; onu eski yolcu basamaklarının suya girdiği yere kadar izliyorsun. Oradaki demir korkuluğa biri bez parçaları bağlamış. Bir sürü bez, biri ötekinin üstünde, en eskileri ağarmış. En yenisi bir sazlık şalı, hâlâ mavi.
Basamaklardan suya iniyor ve bir daha çıkmıyor. Dönüşte bezleri sayıyorsun. Otuzda bırakıyorsun.
~ learn(last_renewal)
-> after

= spoke
Onunla alçak ve düz bir sesle, öylesine konuşuyorsun. Mırıldanmayı bırakıp başını yavaşça sana çeviriyor.
"Soğuk," diyor. Sesi, halkadan çekilen ıslak bir halat gibi.
Sonra su merdiveninden aşağı iniyor. Ötekiler de teker teker peşinden gidiyor, sığlık boşalana kadar.
~ learn(creatures_were_people)
-> after

= kill
{ roll_tag("might", 13, "fighter"):
    -> killed
- else:
    Üstüne atıldığında bileğini yakalıyor; sert değil, tencereye uzanan bir çocuğu durdurur gibi.
    { has_tag("stoneskin"):
        Eli tenin üstünden kayağa dökülen su gibi kayıyor. Bırakıyor, geri çekiliyor ve göle iniyor.
    - else:
        Göründüğünden güçlü. Bileğinde bir şey yerinden oynuyor, o göle geri inerken sen ıslak taşların üstünde dizlerinin üstüne çöküyorsun. # portrait:player:wounded
    }
    -> after
}

= killed
Karşı koymuyor. Geçidin taşlarına yığılıyor, suya ve yosuna dağılıyor; mırıltı bir dizenin ortasında kesiliyor. Aşağıda, sığlıktaki ötekiler hep birlikte dönüp suya gömülüyor.
~ creatures_slain = creatures_slain + 1
~ shift_ward(-1)
{ cls == "mender":
    ~ blood_spilled = true
}
{ has_tag("bloodoath"): Şifa veren o şeyin ellerinden çekilip gittiğini hissediyorsun. Eski Şifacıların kuralı açıktı: bir can alan, can geri verme hünerini yitirir. Artık kimseyi geri getiremeyeceksin. }
{ fate_corran == "with":
    Corran tuttuğu nefesi bırakıyor. "İyi," diyor. "İyi."
    ~ shift(corran_trust, 1)
}
{ fate_pip == "with" && not nightfall.pip_inside: Pip onun taşların arasına karıştığı yere bakıyor. }
-> after

= corran_kills
"Corran," diyorsun. Sen yapamazsın, o da yapamayacağını biliyor.
Kancayla, çabucak yapıyor. Şey taşların üstünde suya ve yosuna dağılıyor, mırıltı bir dizenin ortasında kesiliyor. Corran bir süre başında dikiliyor, soluk soluğa.
~ creatures_slain = creatures_slain + 1
~ shift_ward(-1)
~ shift(corran_trust, 1)
-> after

= drive_off
Kapının yanındaki demir halkadan meşaleyi alıyorsun.
{ has_tag("fire_weak"): Alevin bu kadar yakından gelen sıcağı gözlerini yaşartıyor, zift elinin üstüne damlayıp orada kalıyor. Bırakmıyorsun. # portrait:player:wounded }
{ has_tag("read_wards") || has_tag("mend_wards"): Yanan ucuyla havaya Aldous'un işaretini çiziyorsun ve bir anlığına eski mühür kapının üstünde beliriyor, camdaki kırağı kadar soluk. }
Alevden adım adım geri çekiliyor, hâlâ mırıldanarak, su merdiveninden göle iniyor. Bir süre ezgiyi suyun altından duyuyorsun. Sonra duymuyorsun.
{ roll("luck", 13):
    En üst basamakta, onun durduğu yerde, kura çömleğindekilere benzeyen bir midye kabuğu duruyor. İçine bir isim kazınmış: NELL. Cebine koyuyorsun. # luck:good
    ~ add_name(name_nell)
    ~ fortune += 1
- else:
    Dönerken bir rüzgâr meşaleyi yakalıyor ve yanan bir zift topağı duvarın üstünden aşıp geçidin dibindeki ağ barakasının saz çatısına düşüyor. Yalaktan kova kova su taşıyıp söndürüyorsun. O vakte kadar köydeki her pencereye bir yüz çıkmış, hepsi de Bekçi'nin geçidi ateşe verdiğini görmüş. # luck:bad
    ~ shift_village(-1)
}
Hep geri gelirler. Aldous'un defteri bunu bir düzine yerde söylüyor.
-> after

= listen
{ fate_corran == "with" || fate_ilse == "with" || (fate_pip == "with" && not nightfall.pip_inside): Herkese kıpırdamamasını söylüyorsun ve gelmesine izin veriyorsun.|Kıpırdamadan duruyorsun ve gelmesine izin veriyorsun.}
Son basamağı yavaşça çıkıyor. Yakından bakınca, yosunun altında elleri var. Birinde ucuz, teneke bir yüzük; panayırda çocuğa alınan türden.
~ learn(creatures_were_people)
{ fate_pip == "with" && not nightfall.pip_inside:
    -> grabs_pip
}
Sonra en yakınındakine saldırıyor, en yakınındaki de sensin.
{
- has_tag("frail") && fate_corran == "with" && corran_trust >= 0:
    Corran önüne geçiyor. Darbe onun omzuna iniyor, Corran küfrederek tek dizinin üstüne çöküyor, sonra yeniden kalkıyor. "Bir daha yapma bunu," diyor. "Bu yaşta bunu iki kere yapamam."
- has_tag("stoneskin"):
    Göğsüne vuruyor ve darbe kayağa dökülen su gibi üstünden kayıp gidiyor.
- has_tag("frail"):
    Göğsüne vuruyor ve içinde bir şeyin çatladığını duyuyorsun. Kalkabilmek için uzun süre taşların üstünde yatıp gökyüzüne bakıyorsun. # portrait:player:wounded
- else:
    Göğsüne vurup nefesini kesiyor. # portrait:player:wounded
}
Mırıldanarak göle geri iniyor.
-> after

= grabs_pip
Sonra yanından uzanıp Pip'i yakalıyor. Kolundan tutmuş, geri geri su merdiveninden iniyor.
{ fate_corran == "with" && corran_trust >= 0:
    Corran senden önce yetişiyor. İki kolunu Pip'e dolayıp çekiyor; şey onu bir anda bırakıyor ve Corran, Pip kucağında, basamaklara küt diye oturuyor.
    -> pip_safe
}
{ has_tag("force"):
    Kolunu yakalayıp Pip'i söküp alıyorsun. Hiç direnmeden bırakıyor, sanki onu yalnızca ödünç almış.
    -> pip_safe
}
{ has_tag("water_breath"):
    Peşlerinden suya dalıyorsun. Kara suyun altı sessiz. Nefesini, aşağıdakilerin hiç beklemediği kadar uzun tutabiliyorsun. Paltosunu bulup çekiyorsun, soğuk da onu bırakıyor.
    -> pip_safe
}
{ has_tag("heal"):
    Suya gömülüyor. Basamaklardan peşinden inip paltosundan yakalıyorsun; dışarı çektiğinde nefes almıyor.
    { has_tag("can_revive"):
        -> revived ->
    }
    -> pip_safe
}
{ roll("nerve", 13):
    Kendini basamaklardan aşağı atıp yakasını avuçluyorsun ve tutuyorsun, tutuyorsun, o bırakana kadar.
    -> pip_safe
}
Su ikisinin de üstüne kapanıyor. Her şey çok hızlı oluyor, sonra göl yine dümdüz.
~ set_fate("pip", "dead")
Bacakların uyuşana kadar basamaklarda kalıyorsun. { fate_corran == "with": Corran su merdiveninin başında duruyor ve çağırdığında gelmiyor. } { fate_ilse == "with": Ilse hiçbir şey yazmıyor. }
-> after

// Şifacı bunu bir oyunda bir kez kullanır. Üçüncü perde burada harcanıp harcanmadığına bakar.
= revived
Ellerini göğsüne koyup Şifacılara asla gelişigüzel yapılmasın diye öğretilen şeyi yapıyorsun; Pip öksürüp gölün yarısını çıkarıyor ve ağlamaya başlıyor. # revive
->->

= pip_safe
Sırılsıklam ve öfkeden deliye dönmüş. "Şarkı söylüyordu," diyor dişlerinin arasından. "Bana şarkı söylüyordu."
-> after

= after
Kapı arkanda sürgülü. Geçit bomboş. # bg:courtyard # portrait:none
{ fate_ilse == "with" && (Learned ? creatures_were_people):
    Ilse tahtasına bir şey yazmış. Okuyor, kimseye göstermiyor, yeniyle siliyor.
}
{ fate_pip == "with" && door_outcome() == "killed":
    Pip onun ne olduğunu soruyor. Cevap vermiyorsun, o da bir daha sormuyor.
}
-> anchors

// ----------------------------------------------------------------------------

=== anchors ===
Sonra kulede lambayı yakıp defteri yeniden açıyorsun. # bg:tower
{ remembers("corran_betrayer") && not gatehouse && fate_corran == "with":
    Corran kapı aralığında duruyor, içeri girmiyor. Gözlerine bakamıyor. "Biz seninle..." diyor. "Yok. Boş ver." # dejavu
}
Defterin başlarında, Aldous'unkinden çok daha eski bir elle yazılmış bir sayfa var; çocukken yazısı okunaksız olduğu için hep atlardın. Bu gece parmağını kelimelerin altında gezdirerek yavaş yavaş okuyorsun. Bir talimat bu.
Taş, kalenin altındaki üç çapayla tutturulmuş. Taş çatladığında, Çivi sökülmeden ya da çakılmadan önce çapalardan biri yeniden düğümlenmeli. Eski Boğulmuşlar Yolu: geçidin altındaki balıkçı tüneli, kurucuların zamanında su bastı. Kül Korosu: tepeye oyulmuş türbe, kale kurulduğundan beri orada bir alev yanıyor. Duvara Örülmüş Garnizon: bu zeminin altındaki mahzen, iki yüz yıl önce tuğlayla kapatıldı.
Aldous kenara kurşunkalemle not düşmüş: Biri yeter. Katlanabileceğini seç.
{ fate_pip == "with":
    "Annem o yoldan gitti," diyor Pip ve parmağını tünelin üstüne koyuyor. "Yolcular su merdiveninden iner. Herkes bilir."
}
{ fate_ilse == "with":
    { has_tag("ward_blind"):
        Ilse duvarın öte yanındaki tepeyi gösteriyor ve onlar işaretini yapıyor.
    - else:
        Ilse tahtasına tek bir kelime yazıp iki kez vuruyor. TÜRBE.
    }
}
{ fate_corran == "with":
    "Mahzen olmaz," diyor Corran, fazla çabuk. "Tuğlayla kapatmalarının bir sebebi var." Sebebin ne olduğunu söylemiyor.
}
{ has_tag("barrow_tongue"): Mahzenin adının altına biri, kapısının üstüne oyulmuş sözleri höyük yazısıyla kopyalamış. Okumak istemeden okuyorsun. YAPMAYIZ DEDİK. Ardından hiçbir şey yok. }
{ has_tag("serpent_kin"): Tünelin adına bakınca aklına geçidin altında kıpırtısız yatan uzun, solgun bir şey geliyor. Ondan korkmuyorsun. Buna aslında daha çok kaygılanman gerekirdi. }
Göl altındaki çan bir daha çalmadı. Şafağa kadar vaktin var.
* {remembers("corran_betrayer") && not gatehouse && fate_corran == "with"} ["Reisin sana ne teklif edeceğini biliyorum."]
    -> gatehouse.confession(false) ->
    -> act2_choice
* {fate_corran == "with"} [Corran'la kapı basamağında otur]
    -> quiet_corran
* {fate_ilse == "with"} [Lambalara bakarken Ilse'ye eşlik et]
    -> quiet_ilse
* {fate_pip == "with"} [Pip'in biraz uyumasını sağla]
    -> quiet_pip
* [Defteri kapat]
    -> act2_choice

= quiet_corran
Onu kapı basamağında buluyorsun, kanca dizlerinin üstünde, gözü geçitte. # bg:gate # portrait:corran:calm
{ gatehouse.asked_why:
    "Yemekler berbattı," diyor bir süre sonra. "O kısmı doğruydu."
- else:
    Uzun bir süre hiçbir şey söylemiyor, sen de söylemiyorsun.
}
{ fate_pip == "with":
    Başıyla arkadaki kuleyi, Pip'in olduğu yeri gösteriyor. "O kız. Kimi kimsesi var mı?"
    { market.meet:
        Pip'in sana anlattıklarını anlatıyorsun; yolculuğu, ne kadar uzun sürdüğünü. Geçide bakıyor ve başka bir şey sormuyor.
    - else:
        Bilmiyorum diyorsun. Pip bir şey anlatmadı, sen de sormadın. Geçide bakıyor ve başka bir şey sormuyor.
    }
- else:
    Bir zamanlar emrinde çalıştığı, kapı kulesinin çatısında arı besleyen bir çavuşu anlatıyor; oğul arıların kaçtığı yaz bütün garnizonun nasıl sokulduğunu. Bir kez gülüyor, sonra susuyor.
}
"Git yat, Bekçi," diyor sonunda. "Geri gelirse seni uyandırırım."
Gitmiyorsun. Kuledeki lamba sönene kadar onunla oturuyorsun.
-> act2_choice

= quiet_ilse
Ilse lambaları yine kırpıyor, gerek olmadığı halde. Merdiveni sen tutuyorsun. # bg:courtyard # portrait:ilse:calm
Aşağı inince tahtasını çeviriyor. Arkasında eski tebeşirle yazılmış tek bir kelime var; üstünden öyle çok geçilmiş ki tahtada bir oluk açmış.
{ has_tag("ward_blind"):
    Okuyamıyorsun. Elini alıp avucuna yavaşça çiziyor, beş harf; her birini hissediyorsun ama hangi harf olduklarını bilmiyorsun.
- else:
    MARIT.
}
Açıklamıyor, sen de sormuyorsun. Tahtayı yazılı yüzü içe dönük olacak şekilde yeniden boynuna asıyor ve sonraki lambaya geçiyor.
-> act2_choice

= quiet_pip
Pip yorgun olmadığını söylüyor. Kule merdivenini çıkarken iki kez daha söylüyor. # bg:tower # portrait:pip:calm
{ market.page.read_page && page_holder() == "pip":
    Sayfayı çizmesinden çıkarıp isimleri ona yeniden okumanı istiyor. Sadece isimleri. Hepsini okuyorsun, en alta kadar. Oraya varınca "Nell benim annemin adı," diyor ve sayfayı katlayıp çizmesine koyuyor. Listenin ne olduğunu sormuyor.
- else:
    Aldous'un nasıl biri olduğunu soruyor. Ona çizmeleri anlatıyorsun, bir de üç işi baştan savma yapmayı. Çizmelere gülüyor.
}
{ fate_corran == "with":
    Sonra ona bakmaya gittiğinde Aldous'un yatağında değil. Kapıya inmiş, Corran'ın koluna yaslanıp oturduğu yerde uyuyakalmış; Corran da onu uyandırmaktan korkup bir saattir kıpırdamıyor.
- else:
    Sen daha bitirmeden uyuyor, çizmeleri ayağında. Aldous da böyle uyurdu.
}
-> act2_choice

// ----------------------------------------------------------------------------

// Bu perdeden sonraki perdelerin okuduğu bilgiler.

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

// Pip'in defter sayfası şimdi kimde: "pip", "warden", "reeve" ya da "none".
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

// Kapıdaki şeye ne oldu: "killed", "driven", "listened", "spoken" ya da "named".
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

// Kuyu başında reisi ifşa etmeye yetecek kanıt.
=== function reeve_proof() ===
~ return market.page.read_page || has_tag("sense_lie") || has_tag("keep_lore") || (has_tag("outcast") && has_tag("sneak")) || remembers("reeve_tithed")

// Bekçiye oğlunu anlatmış bir reis, Corran'ı ona karşı kullanmaz.
=== function reeve_cornered() ===
~ return well_meeting.went_alone > 0
