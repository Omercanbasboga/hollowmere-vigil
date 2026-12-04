// Nöbet hatırlar: Üçüncü perdenin déjà vu anları ve onları açan koşullar.
// Buradaki düğümlerin her satırı remembers() ya da echoes koşuluna bağlı ve # dejavu taşır.

// Üç nöbet hatırlanıyor, bu nöbette de Bekçinin kendi adı kazınmış görüldü.
=== function wake_open() ===
~ return echoes >= 3 && remembers("vigil_repeats") && (Learned ? vigil_repeats)

// Corran kendini önermeden önce Bekçiye ne kadar güvenmeli. Daha önce girdiyse daha az.
=== function corran_volunteer_trust() ===
{ remembers("corran_bound"):
    ~ return 1
}
~ return 2

// Yankı 2 ya da fazlaysa güveler Bekçiyi tanır ve yol verir.
=== moths_part ===
İçeri girdiğinde güveler havalanmıyor. Yüzlercesi girintilerden döşemeye yürüyerek iniyor ve sıra sıra diziliyor. # dejavu
Lambayı kaldırdığında döşeme taşlarının üstüne gri kanatlarla bir kelime yazmışlar. BEKÇİ. Sonra ortadan ikiye ayrılıp uzak kapıya kadar sana bir yol bırakıyorlar. Bu yolu daha önce yürümüşsün. # dejavu
->->

// Beşinci katman, adını şapelde göremeyen bir Bekçi için.
=== own_niche ===
Aldous'un ötesinde bir girinti daha var, süpürülmüş, bomboş. Üstündeki isim öyle yeni kazınmış ki harflerin içinde toz hâlâ duruyor. Senin adın. # dejavu
Güveler çevresindeki duvardan inip ellerine, bileklerine, sığabildikleri kadar konuyorlar. Yabancı değiller. Bu galeride daha önce durmuşsun, bu girintide yatmışsın da. # dejavu
~ learn(vigil_repeats)
->->

// Başka bir nöbette Aldous'un mektubunu okumuş bir Bekçinin önce emin olmasına gerek yok.
=== knows_the_stone ===
"Bu taşın ne olduğunu biliyorum," diyorsun. Soran olmadı. # dejavu
Aldous'un ellerini göğsünden usulca kaldırıyor, altında olacağını bildiğin mektubu çıkarıyorsun. # dejavu
->->

=== corran_dreamed ===
"Bu kısmı rüyamda görmüştüm," diyor Corran, kendi kendine. "Rüyada korkmuyormuşum." # dejavu
->->

=== pip_offers_again ===
Sen ona cevap veremeden mırıltı uzak merdivenden, havuzdan yukarı çıkıyor, ağır ağır, her dizenin sonunda yükselerek. Pip durup dinliyor. # dejavu
Ötekiler bu sefer senin bir şey demeni beklemiyor. # dejavu
->->

=== stood_inside ===
Çatlağı görür görmez tanıyorsun. Bir zamanlar içinde durmuşsun, orası sessizmiş. # dejavu
->->

// Başka nöbetlerden isimler. En çok iki tane, yalnızca bu nöbetin henüz vermedikleri.
=== known_names ===
~ temp said = 0
{ remembers("drowned_names") && not (NamesHeard ? name_ebba):
    Ağzına bir isim geliyor ve ne yaptığını anlamadan havuza söylüyorsun. "Ebba." Kıyıya yakın küçük biri başını çeviriyor. # dejavu
    ~ add_name(name_ebba)
    ~ said = said + 1
}
{ said < 2 && remembers("burned_choir") && not (NamesHeard ? name_wenna):
    "Wenna," diyorsun. Hiç Wenna diye birini tanımadın, yine de isim boğazına düğümleniyor. # dejavu
    ~ add_name(name_wenna)
    ~ said = said + 1
}
{ said < 2 && remembers("walled_garrison") && not (NamesHeard ? name_dunstan):
    "Dunstan," diyorsun. Merdivenin ta yukarısında bir yerde bir davul tokmağı taşa bir kez vuruyor. # dejavu
    ~ add_name(name_dunstan)
}
->->
