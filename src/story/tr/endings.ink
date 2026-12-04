// On iki son. Çözücü durumdan birini seçer, her metin de aynı durumu okur.
// Her sonun son satırı kendi kimliğini taşır; oyun koşunun bittiğini buradan anlar.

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
Hepsi birden geri geliyor, hiçbir sıra gözetmeden. # bg:wardstone # portrait:player:calm
Kaç kez çalındığını sayamadığın çan. Tam'ın tepesine kadar bağlanmış çizmeleri. Bileklerinde bir ip ve özür dileyen Corran. Kapıda suyun içinde Pip; bu havuzun kıyısında Pip; büyümüş, kuyu başında, kucağında bir çocukla Pip. Ilse'nin sesi. Ellerinde Çivi, arkanda sonuna kadar çakılan Çivi. Bu geçitte tuttuğun bütün nöbetler; taşın senden istediğini alıkoyup gerisini merdivenden geri yolladığı, senin de kulede bir mektupla, bir defterle, başka hiçbir şey olmadan uyandığın her sefer.
İsimleri söylemeye başlıyorsun. Önce havuzdakileri, hepsini, çünkü artık hepsini biliyorsun. Sonra balıkçı ailelerini, koroyu, kırk nöbetçiyi. Sonra Bekçileri, galerinin en uzak ucundan en yakınına: ilk Ure, en son Aldous. Sonra kendi adını, şapelin duvarına her oyuluşu için bir kez.
Taş hepsini duyuyor. Sustuğunda içinde geri vermediği hiçbir şey kalmamış oluyor.
Artık yalnızca bir taş. Çatlak boydan boya uzanıyor; içinden hiçbir şey çıkmıyor, içine hiçbir şey girmiyor.
Havuzdaki geri dönenler birer birer suya uzanıyor. Güveler merdivenden gri bir bulut hâlinde kalkıp yanından geçiyor, kalenin içinden yukarı, sabaha çıkıyor ve bir daha dönmüyor.
{ fate_corran == "with" || fate_ilse == "with" || fate_pip == "with":
    Merdivenden çıkıyorsun. {fate_corran == "with":Corran yukarıda, kayık kancasıyla seni bekliyor.} {fate_ilse == "with":Ilse tahtasını çıkarmış, bu sefer üstüne hiçbir şey yazmamış.} {fate_pip == "with":Pip ne olduğunu soruyor; sen de anladığında anlatacağını söylüyorsun.}
}
Sabah ellerin cebinde geçitten aşağı yürüyorsun. Göl dümdüz ve gri. Hiçbir şeyi beklemiyor.
Kuyu başında biri sana adınla sesleniyor, sen de dönüp bakıyorsun. # ending:ending_12
-> END

// ----------------------------------------------------------------------------

=== end_tithed ===
Seni merdivenden ağır adımlarla indiriyorlar; bir yanında Corran, öbür yanında reisin adamı. Kimse acele etmiyor. # bg:wardstone # portrait:none
Taşın başında reis eski sözleri defterden okuyor, parmağını her satırın altında gezdirerek. Sona varmadan Corran ellerini çözüyor. Bu ona önemli geliyor gibi. Çözerken yüzüne bakmıyor.
Mühür tutuyor. Aldous'un yazdığı gibi, bir Bekçi taş için bir ömre bedel. O kış geçitte kura çekilmiyor. Ertesi kış da çekilmiyor, ondan sonra da uzun zaman.
Corran affını yazılı olarak, reisin damgasıyla alıyor. Kâğıdı ceketinin iç cebinde taşıyor. Baharda biri onu sazlık yolunda kuzeye yürürken görüyor; geçitte onu bir daha gören olmuyor.
{ fate_pip == "with" || fate_pip == "village" || fate_pip == "ran":
    Pip eve dönmüyor. Kaleye çıkıyor, kimse onu durdurmuyor; isimler şapeline giriyor. Bekçiler sırasında, Aldous'un altında yeni oyulmuş bir isim var, harflerinde hâlâ taş tozu. Okuyamıyor. Agathe'yi geçitten yukarı çıkarıp ona iki kez okutuyor; o günden sonra her gece uyumadan önce o ismi söylüyor, biri söylemiş olsun diye.
}
{ fate_ilse == "with":
    Ilse köydeki koro evine dönüyor. Kışın ilk çan gecesinde elinde bir tebeşir parçasıyla şapele çıkıyor ve adının harflerinin üstünden bembeyaz olana dek geçiyor.
}
Kalenin defterini artık reis tutuyor. Haftada bir yazıyor: gölün derinliği, mühürlerin durumu.
Şapelin duvarında yeni bir güve kanatlarını kapamış, adının üstünde duruyor. Mühür yine inceldiğinde, bir kış, gölün altındaki çan çalacak ve biri kulede bir mektupla, bir defterle uyanacak; orada daha önce durduğunu da hatırlamayacak. # ending:ending_10
-> END

// ----------------------------------------------------------------------------

=== end_naming ===
İsimleri sade bir sesle, birbiri ardına, bu nöbette öğrendiğin sırayla söylüyorsun. # bg:wardstone # portrait:player:calm
{ NamesHeard ? name_oswy: Uzun buz yılında suya inen balıkçı Oswy Tarn. }{ NamesHeard ? name_jory: Agathe'nin kardeşi Jory. }{ NamesHeard ? name_annis: Annis Crane ve hanesi. }{ NamesHeard ? name_marit: Korodan Marit. }{ NamesHeard ? name_hesk: Göl Kapısı nöbetçilerinin yüzbaşısı Hesk. }
{ NamesHeard ? name_nell: Nell dediğinde teneke yüzüklü olanın mırıltısı kesiliyor. }
Her isim çatlağa girip orada kalıyor. Havuzdaki geri dönenlerin her biri kendi adını duyunca dönüyor, suya uzanıyor ve bir daha kalkmıyor.
Bildiğin isimler bitince taş sana yenilerini veriyor, onları da söylüyorsun. Bütün sabah sürüyor. Öğleye doğru havuz durulmuş, çatlak kendi sözlerinin üstüne kapanmış oluyor. Taşı artık canlar yerine isimler ayakta tutuyor.
Seninkini en son alıyor. Gittiğini hissediyorsun, sonra ne olduğunu söyleyemiyorsun.
Geri kalan herkesi hatırlıyorsun. Reisin sayfasındaki her yolcuyu, galerideki her Bekçiyi, levhadaki her balıkçıyı. Kuyu başında durup geçitteki her aileye kimi kaybettiğini, ne zaman kaybettiğini, o kişinin akşam yemeğinde neyi sevdiğini anlatabilirsin.
{
- fate_pip == "with":
    Pip her sabah adını sana söylüyor, akşam yemeğinde seni sınıyor, yanlış bilince de gülüyor. Her seferinde yanlış biliyorsun.
- fate_ilse == "with":
    Ilse her sabah adını tahtasına yazıp ekmeğe dayıyor. Okuyorsun. Bir kelime işte.
- fate_corran == "with":
    Corran sana Bekçi diyor, sen de o seslenince dönüyorsun. İdare ediyor.
- else:
    Köy sana Bekçi diyor, sen de o seslenince dönüyorsun.
}
Geçitte yabancılar adını sorduğunda biraz düşünmen gerekiyor, sonra onlara başka birinin adını veriyorsun. # ending:ending_08
-> END

// ----------------------------------------------------------------------------

=== end_homecoming ===
Çatlak artık tepeye kadar açık; geri dönenler havuzdan çıkıp yanından geçerek merdivenden yukarı tırmanıyor. Onlara yol veriyorsun. # bg:causeway # portrait:none
Acele etmiyorlar, sana da bakmıyorlar. Dışarıda, gölde de yükseliyorlar; şafağın ilk ışığında geçit boyunca sığlıklardan çıkıp taşlara basıyorlar. Aşağıda, köyde biri onları görüp bağırıyor ve sokak boyunca kapılar birbiri ardına çarpılarak kapanıyor.
Kapıları zorlamıyorlar. Nereye gittiklerini biliyorlar, adlarını da biliyorlar. Her biri bir kapıya yürüyüp önündeki basamağa oturuyor ve bekliyor.
{ NamesHeard ? name_jory:
    On iki yaşlarında bir oğlan, sazlıktan önceki son kulübenin basamağına oturuyor. Bir süre sonra Agathe bakmak için kapısını aralıyor. Dizleri çıtırdayarak yanına, basamağa oturuyor ve "Jory," diyor.
}
{ NamesHeard ? name_coll:
    Coll Marrow, Marrow'ların basamağında çizmelerini çıkarmış oturuyor. Kız kardeşi ona içemeyeceği bir maşrapa getiriyor, gene de yanına oturuyor.
}
{ NamesHeard ? name_annis:
    Sazlık iskelesinde Annis Crane, çevresinde balıkçı aileleri, iki yüz yıl gecikmeyle duvara oturmuş; kayıkların eskiden yanaştığı suya bakıyor.
}
{ NamesHeard ? name_edric && fate_reeve != "dead":
    Reisin basamağına genç bir adam oturuyor. Odo Harl iyi paltosuyla kapıyı açıp öylece duruyor. Sonra oğlunun yanına, basamağa oturuyor, ellerini dizlerinin arasına almış.
}
{ NamesHeard ? name_nell:
    Sazlık ucunda, boş bir evin basamağında, parmağında teneke bir yüzük olan ince bir kadın oturuyor. { fate_pip == "with" || fate_pip == "village" || fate_pip == "ran": Pip geçidi bir uçtan öbür uca koşarak geliyor ve yanına oturuyor; yakınına, ama dokunmadan. | O kapıya kimse gelmiyor. }
}
Öğleye kadar kapıların çoğu açılıyor. İnsanlar kendi basamaklarında, eve dönenlerin yanında oturuyor, kimse onlara dokunmuyor. Havadan, yılan balığının fiyatından, kimin kiminle evlendiğinden konuşuyorlar.
Hava kararınca geri dönenler, kimse bir şey demeden, birer birer göle iniyor. Bir daha çıkmıyorlar.
Köy bunu atlatamıyor, atlatmaya da çalışmıyor. Kalenin defterine, Aldous'un son kaydının altına biri özenli bir el yazısıyla bir isim listesi yazıyor; her ismin ardında aynı söz: eve döndü. # ending:ending_07
-> END

// ----------------------------------------------------------------------------

=== end_lullaby ===
Çatlak artık tepeye kadar açık; geri dönenler havuzdan çıkıp yanından geçerek merdivene yöneliyor. Adlarını bilmiyorsun. # bg:wardstone # portrait:none
Onlar da bilmiyor. Kalenin içinden geçip geçide çıkıyorlar, üşümüş, yollarını yitirmiş; köy geldiklerini görünce kapılarını sürgülüyor. Geçidin dibinde uzun, korku dolu bir gün geçiyor. Bittiğinde bir daha açılmayacak birkaç kapı, deftere yazılacak birkaç isim kalacak.
Taş odada Pip havuzun kıyısına gidiyor. O da hiçbirinin adını bilmiyor. Bir tek şarkı biliyor. # portrait:pip:calm
Söylüyor. Ninni, yılan balığım, ninni. Sazlık damın, çamur döşeğin. Ninni, geliyorum. Ortada şaşırıyor, geri dönüp bu sefer doğru söylüyor.
Merdivendekilerden biri duruyor.
Basamak basamak, üstünden su akarak geri iniyor; en alta vardığında ıslak elbiseli, parmağında teneke bir yüzük olan ince bir sazlık kadını oluyor, çevresine bakınıp birini arıyor. Sonra kim olduğunu görüyor ve aramayı bırakıyor.
Nell en alt basamağa oturuyor. Pip kucağına tırmanıyor; on bir yaşında, kucağa sığmayacak kadar büyük, ama ikisinin de umurunda değil.
{ fate_corran == "with": Corran merdivenden çıkıp sırtı onlara dönük, en üst basamağa oturuyor ve kapıyı bekliyor. }
{ fate_ilse == "with": Ilse havuzun öbür yanında oturuyor, tahtası kucağında; üstüne bir şey yazmıyor. }
Yukarı çıkıp onları baş başa bırakıyorsun.
Bütün gün, bütün gece orada oturuyorlar. Pip ona kış ortasından beri olan her şeyi anlatıyor; anlatacak şey kalmayınca Nell mırıldanıyor. Ertesi sabah güneş doğduğunda en alt basamakta su ve yosun var, yüzük de Pip'in elinde.
Pip o günden sonra yüzüğü bir ipe geçirip boynunda taşıyor ve hiç çıkarmıyor. # ending:ending_11
-> END

// ----------------------------------------------------------------------------

=== end_among_the_lost ===
Çatlak artık tepeye kadar açık; havuzdaki geri dönenler hep birlikte dönüp sana bakıyor. # bg:wardstone # portrait:none
Yanından geçmiyorlar. Bekliyorlar.
Buz kırılıp suya düştüğün kıştan beri onları duyuyorsun. Dün gece hepsi bir ağızdan konuşuyordu, kimseye seslenmeden. Şimdi susmuş, dinliyorlar; dinledikleri de sensin.
{ fate_corran == "with": Corran şapkasını çıkarıyor. "Hadi bakalım," diyor. "Biri yapacak bunu." }
{ fate_ilse == "with":
    { has_tag("ward_blind"):
        Ilse onların işaretini yapıyor, sonra seni gösterip başını sallıyor.
    - else:
        Ilse tahtasına bir şey yazıp boynuna asıyor. Aşağı inerken okuyorsun. SENİ TANIYACAKLAR.
    }
}
{ fate_pip == "with": Pip gelip gelemeyeceğini soruyor. Hayır diyorsun. O zaman ziyarete geleceğini söylüyor; ciddi olduğunu anlıyorsun. }
Havuza iniyorsun. Su, küçüklüğünden beri sana soğuk gelmedi. Dokunmadan çevreni sarıyorlar; taşın altındaki eski yarıktan göle yürüdüğünde de arkandan geliyorlar.
Mühür kalkıyor. O günden sonra çan gecelerinde geçitten yukarı hiçbir şey çıkmıyor. Geri dönenler gölün dibinde kalıyor, çünkü sen oradasın ve seni bırakmıyorlar.
{ fate_pip == "with": O yaz her akşam Pip sazlık iskelesine oturup suya bir midye kabuğu bırakıyor, geldiğini bilesin diye. }
Bazı geceler sazlık iskelesinden, gölün dibinde ilerleyen bir ışık görülür, ardında da bir sürü küçük ışık. Sazlık çocukları buna Bekçinin yürüyüşü der, ondan korkmazlar. # ending:ending_06
-> END

// ----------------------------------------------------------------------------

=== end_hymn ===
Ilse ağzını açıyor ve şarkı söylüyor. # bg:wardstone # portrait:ilse:calm
Son İlahi bu, bu sefer eksiksiz. Otuz bir yıldır paslanmış sesi ilk dizede çatlıyor, ikincide toparlanıyor. Koronun kurucuların ölülerini saydığı yerde o bildiği her adı söylüyor. Önce Aveline, koro hep öyle yapardı. Sonra Marit. Sonra duvarlardaki, levhalardaki, reisin sayfasındaki adlar, bir de aşağı inerken senin ona verdiklerin.
Havuzdaki geri dönenler dinlemek için dönüyor. Bir ikisi mırıldanarak eşlik ediyor.
Hâlâ söyleyerek çatlağa giriyor, sen de arkasından Çivi'yi sonuna kadar çakıyorsun. Şarkı bir süre taşın içinde sürüyor. Sonra taşın altından geliyor, daha derinden, sonunda ancak duyabiliyorsun.
Mühür tutuyor. Geri dönenler çan gecelerinde geçitten çıkmayı bırakıyor ve bir daha başlamıyorlar.
{ has_tag("ward_blind"):
    Tahtasını saklıyorsun. Üstünde ne yazdığını okuyamıyorsun. Yine de saklıyorsun ve silmiyorsun.
- else:
    Tahtasını saklıyorsun. Üstündeki son şey, onun tebeşiriyle, senin adın. Silmiyorsun.
}
{ fate_corran == "with": Corran köye inip koro evinin anahtarını istiyor ve orayı süpürüp temiz tutuyor. }
{ fate_pip == "with": Pip ilahinin adını öğrenmek istiyor. Söyleyince, o kadar güzel bir şeye aptalca bir ad koymuşlar diyor. }
Durgun gecelerde gölde kürek çeken balıkçılar suyun altından şarkı söyleyen bir kadın duyar ve o bitirene kadar kürekleri bırakırlar. # ending:ending_03
-> END

// ----------------------------------------------------------------------------

=== end_last_watch ===
Mühür tutuyor, hem de uzun süre. # bg:causeway # portrait:none
Gölün altındaki çan o kış çalmıyor, ertesi kış da. Kura çekilmiyor. Birkaç yıl sonra reisin kâtibi kura çömleğinde çamaşır mandalı saklamaya başlıyor.
{
- fate_pip == "with":
    Pip o öğleden sonra kayık kancasını merdivenden yukarı taşıyıp kapı kulesinde Corran'ın hep koyduğu yere dayıyor. Ceketini almak için geri dönüyor, sonra vazgeçip ceketi onun katladığı yerde bırakıyor.
- else:
    Pip haberi o öğleden sonra kuyu başında Agathe'den alıyor. Geçidi boydan boya koşuyor, merdivenden taş odaya iniyor ve Corran'ın ceketini en alt basamakta katlanmış buluyor. Yanına oturuyor ve ağlamıyor, çünkü Corran olsa ağlama derdi.
}
Pip büyüyor. Senden uzun oluyor, buna bayılıyor; Aldous'un defterinden okumayı öğreniyor, buna o kadar bayılmıyor.
Her yıl ilk ayazın ertesi sabahı merdivenden taşa iniyor ve en alt basamağa bir şey bırakıyor. İlk yıl bir şalgam, çünkü Corran'ın başka ne isteyeceğini kestirememişti. Bir somun ucu. Bir çift sağlam çorap. Kendi çocukları olunca onları da getiriyor ve taşın içinde nöbet tutan bir asker olduğunu, kendisi gitmesin diye onun girdiğini anlatıyor.
En alt basamaktaki ceket çoktan paçavraya döndü. Pip yine de her yıl onu katlıyor. # ending:ending_04
-> END

// ----------------------------------------------------------------------------

=== end_second_reeve ===
Mühür tutuyor. # bg:causeway # portrait:reeve:calm
{
- offering == "pip":
    Merdivenden tek başına çıkıyorsun. Hırsız kızı soranlara kaçıp gitti diyorsun, inanıyorlar, çünkü hep kaçardı.
- offering == "lost":
    Çatlağa yürüttüğün o kişi bir kış yine geçitten çıkıp gelecek. Hep gelirler. O zamana kadar kura yine çekilmiş olur, taş da aç kalmaz.
- (cart.agathe_kept || not pilgrim_is_tam()) && tam_alive():
    Büyükannesinin ağ iğnesini geçidin dibinde Tam'a veriyorsun. Teşekkür etmiyor. Bir daha kaleye çıkmıyor.
- cart.agathe_kept || not pilgrim_is_tam():
    Agathe'nin ağ iğnesini Aldous'un masasının çekmecesinde saklıyorsun. Evinde onu verebileceğin kimse kalmadı.
- else:
    Agathe bir daha kuyuya gelmiyor. Kapısının eşiğinde ağı kucağında oturuyor, tek ilmek atmıyor.
}
Odo Harl o akşam kaleye çıkıyor. Taş odanın kapısına, sonra sana bakıyor ve yırtık sayfası yerine iliştirilmiş kale defterini uzatıyor.
"Birinin tutması gerek," diyor. "Ben yaşlanıyorum."
Kış ortasında, kuyu başında, bütün köyün önünde seni varisi ilan ediyor; kimse itiraz etmiyor. Bazıları mühür tuttu diye minnettar. Bazıları da yeni çizmelerini fark etmiş.
{ fate_ilse == "with": Ilse köydeki koro evine dönüyor. Bir daha geçitten yukarı çıkmıyor; sokakta yanından geçtiğinde tahtasının yüzünü göğsüne çeviriyor. }
{ fate_corran == "with": Corran ilk kara kadar kalıyor. Sonra bir sabah kapı kulesi boş, döşeği yok, kayık kancası da kapının yanına, göreceğin yere dayanmış. }
{ corran_on_cart() && fate_corran == "left": Haraç arabasını Corran sürüyor. Her kış sürüyor ve bir kez olsun başını kaldırıp kapıya bakmıyor. }
Odo iki kış sonra yatağında ölüyor, başucundaki rafta kura çömleği. Çömlek de, iyi paltosu da, meclisteki koltuğu da sana kalıyor.
O günden sonra her kış kuyu başında midye kabuğu dolu çömleğe giren el senin elin, ismi okuyan ses senin sesin oluyor; köy de başını sallıyor. # ending:ending_02
-> END

// ----------------------------------------------------------------------------

=== end_vigil ===
Çivi arkanda yerine oturuyor. Girdiğini duyuyorsun, sonra uzun süre hiçbir şey duymuyorsun. # bg:chapel # portrait:grave-moth:calm
Mühür tutuyor. O kış da tutuyor, ertesi kış da. Geri dönenler çan gecelerinde geçitten çıkmayı bırakıyor, bir süre sonra insanlar da kapılarını sürgülemeyi bırakıyor.
{
- fate_corran == "with":
    Kapıyı Corran bekliyor. İlk ayazda döşeğini kapı kulesinden kuleye taşıyor; geceleri Aldous'un sandalyesinde, defter önünde açık oturuyor ve haftada bir satır yazıyor: gölün derinliği, mühürlerin durumu. Birinin yazması gerek.
}
{ fate_ilse == "with":
    Ilse her akşam avlu lambalarının fitilini koronun sırasıyla düzeltiyor: önce sol yan, sonra kuyu, sonra sağ yan.
}
{ fate_pip == "with":
    Pip Aldous'un defterinden okumayı öğreniyor; yavaş yavaş, parmağı kelimelerin altında, bir yandan da onun el yazısından yakınarak.
}
{ fate_corran != "with" && fate_ilse != "with" && fate_pip != "with":
    Kale boş duruyor. Köy ayda bir, çatı hâlâ yerinde mi diye geçitten yukarı bir oğlan yolluyor.
}
Baharda biri süpürmek için isimler şapeline giriyor ve Bekçiler sırasında, Aldous'unkinin altında öyle taze oyulmuş bir isim buluyor ki harflerinde hâlâ taş tozu var. Oyduğunu kimse üstlenmiyor.
{ fate_pip == "with": Onu sesli okuyan Pip oluyor. Emin olmak için iki kez okuyor. }
Senin adın. Güveler o gün üstüne konuyor ve bir daha ayrılmıyor. # ending:ending_05
-> END

// ----------------------------------------------------------------------------

=== end_exodus ===
Çanı çalıyorsun. # bg:tower # portrait:none # sfx:bell
Kolların tutmaz olana dek çalıyorsun, sonra {fate_corran == "with":Corran ipi elinden alıp o çalıyor|{fate_pip == "with":Pip bütün ağırlığıyla ipe asılıp çalıyor|güç toplayana dek duvara yaslanıp bir daha çalıyorsun}}. Geçidin dibinde kapılar açılıyor, insanlar sokağa çıkıp başlarını kaleye kaldırıyor.
Kapıya çıktıklarında onlara her şeyi anlatıyorsun: taşı, yolcuları, çan gecelerinde geçitten neyin çıktığını ve neden çıktığını. Sana inanıyorlar. Çan çaldığından beri onlara inanmak için sebep verdin, dinleyecek kadar da korkuyorlar.
{ serpent_fate() == "home": Uğruna kalınacak arpa kalmadı. Göl çoktan aldı onu. }
Öğleye doğru taşıyabildiklerini alıp yola düşüyorlar. Ağlar, yatak yorgan, yılan balığı tezgâhındaki tütsülenmiş balıklar; en küçük çocuklar babalarının omzunda. Agathe bastonuyla en önde yürüyor. { tam_fate() == "home" || tam_fate() == "saved": Sandalyesini Tam taşıyor. } Kura çömleği kuyu bileziğinin üstünde kalıyor, kimse onu almıyor.
Birkaç kişi kalıyor. Mumcu bu geçitte doğduğunu, kimsenin onu buradan aceleye getiremeyeceğini söylüyor. Kayığını kalenin, her şeyden yüksekte duran basamaklarına kadar kürekliyor; gerisine oradan bakacakmış.
{ fate_ilse == "with": Ilse seninle yürüyor. Sabahı şapelde geçirdi, duvardaki isimleri küçük küçük, son sayfaya kadar {agathe.hymnbook:Agathe'nin ilahi kitabına|Aldous'un defterinin arka sayfalarına} yazarak. }
Alacakaranlıkta hepsiyle birlikte sırt yolunda duruyorsun ve mührün gittiğini hissediyorsun. O gece geçitten yukarı hiçbir şey çıkmıyor. Yalnızca göl yükselmeye başlıyor, hiç acele etmeden. Bahar geldiğinde su sokaklarda, yaz ortasında damların üstünde. Bir haziran sabahı mumcu, kedisi pruvada, kayığıyla sırt yoluna geçiyor, bir çit direğine bağlıyor ve geri dönmüyor. En uzun kale dayanıyor. Sonra o da suya gömülüyor.
Hollowmere gölün altında. Halkı ise onsuz yoluna devam ediyor: pazar kasabalarına, sazlık köylerine, onları kim kabul ederse oraya gidiyorlar ve adlarını da yanlarında götürüyorlar.
Suyun altından, çok derinden, çan bir kez daha çalıyor, sonra bir daha hiç çalmıyor. # ending:ending_09
-> END

// ----------------------------------------------------------------------------

// Yedek son. Yenilgi ekranı yok; ne yapılmış olursa olsun güneş doğar.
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
Çivi yerine oturuyor, çatlak üstüne kapanıyor ve mühür eski usulle tutuyor. # bg:tower # portrait:none
Gölün altındaki çan o kış susuyor. Geri dönenler aşağıda kalıyor. Birkaç kış sonra taş yine acıkacak, defter de bunu yazacak.
{ offering == "lost":
    Çatlağa yürüttüğün o kişi bir çan gecesi yine geçitten çıkıp gelecek. Hep gelirler.
}
O akşam deftere satırı kendin yazıyorsun, reisin kâtibinin son satırının altına: {offering == "pilgrim":{pilgrim_is_tam():Tam|Agathe}, yolcu.|kaybolanlardan biri, geri verildi.}
Ertesi sabah güneş uzak sazlıkların üstünden doğuyor, hep doğduğu gibi. # ending:ending_01
-> END

= crowds_choice
Merdivenden çıktığında köy kapıda bekliyor. # bg:causeway # portrait:none
Başını sallıyorsun, bir sevinç bağrışı kopuyor. Biri sırtına vuruyor. Demirci, dokuz yıldır geçidin gördüğü ilk iyi gün bu diyor.
İkişer üçer evlerine dağılıyorlar, çan çaldığından beri ilk kez rahat rahat konuşarak. Taşı kimin hak ettiğinde anlaşmak sonunda hiç de zor olmadı onlar için.
Onlar gittikten sonra da uzun süre kapıda kalıyorsun.
Kura çömleği o kış kâtibin dolabında kalıyor. Kalabalık bir dahaki sefere birine ihtiyaç duyduğunda kimi seçecek, aklından çıkmıyor. # ending:ending_01
-> END

= kept_secret
Köy reisin nereye gittiğini hiç öğrenmiyor. # bg:causeway # portrait:none
Bir hafta boyunca sazlıklarda, sazlık yolu boyunca onu arıyorlar; karısı her gün hava kararana kadar kuyu başında oturuyor. Sonunda utancından kaçıp gittiğine karar veriyorlar, kâtip de kura çömleğini bir dolaba kaldırıyor.
Soğuk deponun anahtarını kuşağında, galeri anahtarının yanında taşıyorsun; neyi açtığını kimse sormuyor.
O kış kötü uyuyorsun, hep gün ağarmadan uyanıyorsun. # ending:ending_01
-> END

= smallest_offering
Mühür tutuyor. # bg:wardstone # portrait:none
{ fate_corran == "with": Corran o öğleden sonra gidiyor. Hiçbir şey söylemiyor. Kuleden onu döşeği sırtında sazlık yolunda giderken görüyorsun; kaleye bir kez olsun dönüp bakmıyor. }
{ fate_ilse == "with": Ilse taşın önünde diz çöküp bir tebeşir parçasıyla Pip'in adını yazıyor, küçük harflerle, bir çocuğun omzu hizasına. Sonra merdivenden çıkıp kapıdan gidiyor. }
Köyde bir ay boyunca hırsız kızı soran olmuyor. Sonunda soran çıkıp nereye gittiğini anladıklarında, geçitte kimse sana bir yılan balığı bile satmıyor.
Baharda kasketini odun yığınının arkasında buluyorsun, üç beden büyük. Kule kapısının yanındaki askıya asıp orada bırakıyorsun. # ending:ending_01
-> END

= soldier_alone
{ fate_pip == "dead" || fate_pip == "mere":
    Corran, bunu görmek için orada olmayan bir kız uğruna taşa giriyor. # bg:wardstone # portrait:none
    Mühür tutuyor. Geçitte onu bekleyen bir şey kalmamıştı zaten, ne o bahar ne sonra. Ceketini katlayıp en alt basamağa koyuyorsun; baharda hâlâ orada.
- else:
    Corran taşa giriyor. # bg:wardstone # portrait:none
    Mühür bir süre eski usulle tutuyor. Ceketini katlayıp en alt basamağa koyuyorsun. Başka kimsenin aklına gelmiyor.
}
Kapı başında kimse olmadan açık duruyor; kapatmaya elin varmıyor. # ending:ending_01
-> END

= silent_verse
{
- ilse_voice && ilse_trust >= 3:
    Ilse giderken söylüyor, ama elinde yeterince ad yok; ilahi o çatlağa varmadan bitiyor. Yolun kalanını sessizce yürüyor. # bg:wardstone # portrait:none
- ilse_voice:
    Ilse sırtı sana dönük, tek ses çıkarmadan taşa giriyor. Şarkı söylemiyor. Senin için hiçbir zaman söylemeyecekti zaten. # bg:wardstone # portrait:none
- else:
    Ilse tek ses çıkarmadan taşa giriyor. Tek kıtasını tepede, Marit için harcadı; bir yenisini denemiyor. # bg:wardstone # portrait:none
}
Mühür eski usulle tutuyor. Geri dönenler o kış geçitten uzak duruyor.
Tahtasını kule kapısının yanındaki çiviye asıyorsun. Boş kalıyor.
Bazı sabahlar ona cevap yazmak için tebeşire uzandığını fark ediyorsun. # ending:ending_01
-> END

= not_enough
Çivi arkanda yerine oturuyor. # bg:chapel # portrait:none
Taş seni alıyor ve bu yetmiyor. {truth < 2:Ne olduğunu bilmeden girdin, taş da bunu bildi.|Mühür tek bir canla tutamayacak kadar yıpranmıştı, taş da bunu hissetti.} Mühür bir kış tutuyor, en fazla iki.
Baharda şapelin duvarında, Aldous'unkinin altında yeni bir isim var. Güveler bir süre üstüne konuyor, sonra eskilere dönüyor.
Bir iki yıla kalmaz gölün altındaki çan yine çalacak, biri de ona cevap vermek için kulede uyanacak. # ending:ending_01
-> END

= night_of_returning
Çatlak artık tepeye kadar açık; geri dönenler havuzdan çıkıp yanından geçerek merdivenden yukarı tırmanıyor ve hiçbiri adını bilmiyor. # bg:causeway # portrait:none
{ kin:
    O gün boyunca, sonra bütün gece, geçit boyunca onları duyuyorsun: korkmuşlar, üşümüşler, nerede olduklarını soruyorlar. Karanlıkta aralarında bir aşağı bir yukarı yürüyüp dilin damağın kuruyana dek onlarla konuşuyorsun. Sabaha çoğu suyun altına dönmüş, senin de sesin kısılmış oluyor.
- else:
    Sabahın gri ışığında kalenin içinden geçip geçitten aşağı iniyorlar, üşümüş, kaybolmuş, kapıları yokluyorlar. Köy her kapıyı sürgülüyor; o gün de, gece de lambalar yanık, o kapıların ardında oturuyor.
}
Sabaha kadar ya gölün altına dönmüş ya da basamaklara oturup su ve yosuna dağılmış oluyorlar. Geçidin dibinde, sabah açılmayan birkaç kapı var. Onların adları deftere giriyor, senin elinle.
Uyumadan önce hepsini yazıyorsun ve her birini doğru yazdığından emin oluyorsun. # ending:ending_01
-> END

= names_ran_out
Bildiğin her ismi söylüyorsun; havuzdaki geri dönenler kendi adlarını duyunca dönüyor. # bg:wardstone # portrait:none
Sonra isimlerin bitiyor.
Taş durmuyor. Gerisini istiyor ve odada henüz almadığı tek bir isim kaldı. Onu alıyor. Gittiğini hissediyorsun, peşinden de senden geri kalanın; yavaş yavaş, ellerinden içeri doğru.
{ fate_corran == "with" || fate_ilse == "with" || fate_pip == "with": Biri seni ceketinden tutup taştan çekiyor. Kim olduğunu bilmiyorsun. Sonra sana söylüyorlar, onu da aklında tutamıyorsun. }
Mühür yarım bir listeyle biraz tutuyor. Sabah kule penceresinin önünde, Aldous'un sandalyesinde oturuyorsun; dışarıdaki hiçbir şey sana tanıdık gelmiyor. # ending:ending_01
-> END

= rang_alone
Kolların tutmaz olana dek çanı çalıyorsun. # bg:tower # portrait:none # sfx:bell
Bu gürültü ne diye birkaç kişi geçitten yukarı çıkıyor. Onlara anlatıyorsun; birbirlerine bakıp geri iniyorlar. { village_trust < 2: Sana inanmaları için bir sebepleri yok, sen de onlara hiç vermedin. | Sana inanıyorlar, ama mühür eşyaların toplanmasını bekleyemeyecek kadar zayıflamış. O gece çöküyor; geri dönenler karanlıkta geçitten çıkıp kapıları yokluyor. Köy kapıları sürgüleyip korku içinde, lambalar yanık, sabahı bekliyor. Sabah olduğunda köylüler hâlâ yerinde, ne yapacaklarına karar veremiyorlar. }
Şafakta, omzunda bir torbayla, açılmayan kapıların önünden geçerek geçitten tek başına iniyorsun.
Aşağıya varınca arkandan çanı duyuyorsun. Kule boş. Çan kendi kendine bir kez çalıyor, sen yürümeye devam ediyorsun. # ending:ending_01
-> END

= woke_too_soon
Hatırlamaya çalışıyorsun, az kalsın hatırlıyorsun da. # bg:tower # portrait:none
Bilmen gereken isimler var, ama yeterince bilmiyorsun. Anı yanından geçip uzaklaşıyor, sise açılan bir kayık gibi.
Kuledeki yatağında uyanıyorsun. Öğle yeni geçmiş. Defter Aldous'un masasında, bıraktığın yerde; yanında açtığını hatırlamadığın bir mektup var.
Gölün altında çan bir kez çalıyor. # ending:ending_01
-> END

= plain_dawn
Güneş uzak sazlıkların üstünden doğuyor, hep doğduğu gibi. # bg:causeway-dawn # portrait:none # ending:ending_01
-> END
