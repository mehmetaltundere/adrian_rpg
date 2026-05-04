# ADRIAN RPG — TAM SENARYO KATALOĞU
Dosya Yolu: C:\Users\ROG\.claude\projects\C--Users-ROG-nyp-proje-adrian-rpg\memory\scenarios_full.md

---

# FLAG SİSTEMİ KURALLARI

Her olayda kontrol:
- requiresChosenLord → sadece bu lorda bağlıysa gelir
- forbiddenChosenLord → bu lorda bağlıysa GELMEZ
- requiresDeadLord → bu lord ölmüşse tetiklenir
- requiresAliveLord → bu lord hayattaysa tetiklenir
- requiresFlag / forbiddenFlag → flag kontrolü

Lord öldüğünde: deadLords.add(faction) → o lorda ait TÜM olaylar havuzdan SİLİNİR
Fethedilen lordun mirasçısı varsa: setsFlag: '[lord]_mirasci_var' → intikam zinciri açılır

---

# FAZ 1 (YAŞ 20–30) — SAVAŞ VE SEFER

---

## ZİNCİR 1: HARAÇ SEFERİ (Yaş 22, Mutlak Nokta)

Olay: Kral seni çağırdı. Komşu lord yıllardır haraç vermemeekte ısrar ediyor. "Git, haracı al ya da kaleyi yak."

SEÇENEK 1-A: Tam güçle yola çık (200 + kendi askerlerin)
- Yolda haydut baskını tetiklenmez
- setsFlag: 'guclu_kafile'

SEÇENEK 1-B: Hafif git, hızlı ol (sadece 200 asker)
- Yol olayı: haydut baskını aktif
- setsFlag: 'hafif_kafile'

SEÇENEK 1-C: Önce casus gönder (Kurnazlık > 50)
- Karşı lordun karakter tipini ve muhafız sayısını öğrenirsin
- setsFlag: 'istihbarat_var'

### OLAY 1 (requiresFlag: 'hafif_kafile'): DAĞDA PUSU

Dar geçitte 300 haydut önünüzü kesti.

SEÇENEK 2A-1: Savaş
- 200 vs 300, %35 kayıp riski
- Kazanılırsa: setsFlag: 'haydutsavar'
- Kaybedilirse: setsFlag: 'kotu_kayip'

SEÇENEK 2A-2: Teslim ol
- Erzak ve altın kaybı, setsFlag: 'haydutlara_teslim'
- Prestij -15, Kral_Güven -10

SEÇENEK 2A-3: Gece baskın (Kurnazlık > 40)
- Ağırlıklı kazanılır, setsFlag: 'gece_baskin_kazanildi'

### OLAY 2: KALE KAPISI

Muhafızın tavrı rütbeye ve prestije göre:
- Rütbe < 30 → küçümseyici, gerilim_puani +10
- Rütbe 30–60 → nötr
- Rütbe > 60 → saygılı, gerilim_puani -10

SEÇENEK 2B-1: Rütbeni söyle → gerilim_puani değişmez
SEÇENEK 2B-2: Tehditkâr gir (Güç > 60) → gerilim_puani +20
SEÇENEK 2B-3: Kibarca gir (Kurnazlık > 50) → gerilim_puani -10, salonda ekstra seçenek

### OLAY 3: LORDUN SALONUNDA

gerilim_puani < 10 → "Otur, konuş."
gerilim_puani 10–30 → "Haraç meselesini biliyorum."
gerilim_puani > 30 → Muhafızlar kılıçlarına dokundu.

SEÇENEK 3A: Diplomatik (Kurnazlık + Politik > 50)
- Başarılı → haraç anlaşması, Prestij +10
- Başarısız → lord kapıyı gösterir

SEÇENEK 3B: Ültimatom
- Onurlu lord → savaş tetiklenir
- Korkak lord → kabul eder
- Kurnaz lord → gece suikast gönderir
  - Fark edilirse: setsFlag: 'suikast_onlandi'

SEÇENEK 3C: Ani saldır (Acımasızlık > 60)
- Başarılı → setsFlag: 'lord_esir', Prestij +30
- Başarısız → setsFlag: 'yarali_kacis'

### SENARYO SONU — KRAL'A DÖNÜŞ
- harac_alindi = true → Prestij +20
- lord_esir = true → Prestij +35, toprak teklifi
- İkisi de yok → Prestij -20
- yarali_kacis = true → setsFlag: 'lord_intikam_pesinde'

---

## ZİNCİR 2: TİCARET YOLU KORUMASI (Yaş 24–26, random)

Olay: Lonca sınırından geçecek 40 araba, 3 günlük yol, haydut bölgesi.

SEÇENEK 1-A: Kabul et (50 altın) → setsFlag: 'ticaret_gorevi'
SEÇENEK 1-B: Fiyat yükselt (Kurnazlık > 40, 100 altın) → setsFlag: 'ticaret_pahali', lonca desteği yok ileride
SEÇENEK 1-C: Reddet → olay kapanır

### YOL OLAYI: TEKERLEK KIRIDI
3. günde araba bozuldu, hava karardı.

SEÇENEK 2A: İnsanları götür, arabayı bırak
- %50 haydutlar malları alır, lonca tazminat ister

SEÇENEK 2B: Bekle, gece burada kal
- Dayanıklılık testi → başarısız ise GECELİ BASKIN tetiklenir

SEÇENEK 2C: Haydutlara geçiş parası ver (Kurnazlık > 50)
- setsFlag: 'haydut_anlasma' → ileriki olaylarda casusluk/suikast için kullanılabilir

### GECELİ BASKIN (2B başarısızsa):
30 silahlı saldırdı.

SEÇENEK 3A: Savun (Güç + Dayanıklılık)
- Kazanırsa: Prestij +15
- Kaybederse: mallar gitti, lonca tazminat

SEÇENEK 3B: Haydut liderine suikast (Kurnazlık + Vahşet, %60–80 başarı)
- Başarılı → lider düştü, haydutlar dağıldı
- Başarısız → esir haydut senaryosu

---

## ZİNCİR 3: ATLICALAR TURNUVASI (Yaş 26–28, Prestij > 30)

Her katılımcıya 500 altın verilir.

At seçimi:
- Hafif at: Çeviklik +20
- Ağır savaş atı: Güç +15
- Orta at: dengeli

Mızrak seçimi:
- Ağır mızrak: hasar yüksek, kontrol zor
- Hafif mızrak: hız yüksek, hasar az

Rakipler:
- Rakip 1 (kolay): at+mızrak kombinasyonuna göre otomatik
- Rakip 2 (zor): beraberlikte "bir tur daha mı?" seçeneği
- Final (lord seviyesi): sadece optimal kombinasyon + iyi test

Kazanırsa: Altın +1000, Prestij +30, Şöhret +40, setsFlag: 'turnuva_kazanildi'
Kaybederse: Prestij -5 + katılım Prestij +5

---

## OLAY 4: KIZIL ŞAFAK CASUSUNU YAKALAMAK (Yaş 21–25, random)

Devriyede şüpheli adam yakalandı. Kızıl Şafak Uğur'un mühürlü belgesi var.

SEÇENEK A: Sorgula, idam et
- setsFlag: 'kizil_safak_casus_oldu'
- Belgedeki şifreli mesaj içeride birine yazılmış → setsFlag: 'ic_kostebeği_var'

SEÇENEK B: Sahte bilgi taşıt, serbest bırak
- Kurnazlık +2, setsFlag: 'kizil_safak_yanıltıldı'
- Uğur yanlış yerde ordu topladı, lordun ödüllendirdi

SEÇENEK C: Aslında Gönülçelen Ahmet'in adamı (requiresFlag: 'istihbarat_var')
- setsFlag: 'ahmet_uğur_anlasması_var'
- Lorduna söyle → büyük prestij, setsFlag: 'ittifak_ifşa'
- Kendin tut → Kurnazlık +2, setsFlag: 'gizli_koz_1'

---

## OLAY 5: ORDUDA HASTALLIK SALGINI (Yaş 22–27, random)

Her sabah birkaç asker daha yere düşüyor.

SEÇENEK A: Karantina, görevle devam et
- Ordu %30 azaldı ama devam
- Beklenmedik: Hastalığın kaynağı su kuyusu → setsFlag: 'kuyu_zehirlendi'

SEÇENEK B: Zorla yürüt, geridekileri bırak
- Vahşet +1, Acımasızlık +1
- setsFlag: 'asker_hinci_var' (geride bırakılanın ağabeyi üst rütbede)

SEÇENEK C: Geri çekil
- Prestij -10, salgın geçti, ordu sağlam

---

## OLAY 6: DEMİR YÜREK OSMANİYE'DEN YARDIM MESAJI (Yaş 23–28, random)

forbiddenChosenLord: [demirYurekOsmaniye]

SEÇENEK A: Yardıma git
- Sadakat (kendi lorduna) -5, Onur +2
- setsFlag: 'osmaniye_borclu'

SEÇENEK B: Reddet
- Sadakat +1, Osmaniye soğudu: setsFlag: 'osmaniye_soguk'

SEÇENEK C: Lorduna sor (Sadakat + Liderlik > 40)
- Lord "git ama temkinli" dedi → hem sadakat korunur hem Osmaniye borçlu

---

## OLAY 7: GÖNÜLÇELİN AHMET'İN TEKLİFİ (Yaş 24–29, Prestij > 20)

forbiddenChosenLord: [gonulcelenAhmet]

Ziyafette Ahmet'in temsilcisi fısıldadı: "Lorduna söylemeden bir iş."

SEÇENEK A: Dinle
- Teklif: lordunun ticaret yolları haritası karşılığında özel toprak unvanı
  - Kabul et: setsFlag: 'ahmet_ajan', altın +500, setsFlag: 'lord_ajan_riski'
  - Reddet: setsFlag: 'ahmet_reddedildi', Onur +2

SEÇENEK B: Reddet ve lorduna haber ver
- Sadakat +2, Prestij +15, setsFlag: 'ahmet_dusmanı_degil_ama_dikkatli'

SEÇENEK C: Çifte ajan oyna (Kurnazlık > 55)
- Kurnazlık +3, setsFlag: 'cift_ajan_denklemi'
- Beklenmedik: Ahmet seni sınadı, ikisi de fark etti

---

## ZİNCİR 4: KIŞ SEFERİ (Yaş 26–28, random)

Lordun kış ortasında garnizon kaleyi alma görevi verdi.

AŞAMA 1 — ERZAK BİTTİ:

SEÇENEK 1-A: Köylülerden zorla al
- Vahşet +1, setsFlag: 'koy_zorla_alinandi'

SEÇENEK 1-B: Kendi cebinden karşıla
- Altın -200, Liderlik +2

SEÇENEK 1-C: Geri dön
- Prestij -20, setsFlag: 'lord_beklentisi_yukseldi'

AŞAMA 2 — KALE KAPISI (1-A veya 1-B seçildiyse):

SEÇENEK 2-A: Uzun kuşatma
- Dayanıklılık testi
- Başarılı → setsFlag: 'kale_alindi'
- Başarısız → ASKER İSYANI OLAYINA atla

SEÇENEK 2-B: Gece baskını (Güç + Yiğitlik)
- Başarılı → setsFlag: 'kale_alindi', Yiğitlik +2
- Başarısız → geri çekilme

SEÇENEK 2-C: İçeriden biri var mı? Rüşvet (Kurnazlık > 50, Altın -300)
- %60 başarı → setsFlag: 'kale_alindi'
- Beklenmedik: O adam komutanın oğluydu, ileride intikam

### ASKER İSYANI (requiresFlag: 'asker_isyan'):

SEÇENEK A: Öndere bak, düello (Yiğitlik + Güç > 50)
- Kazanırsa: ordu itaat, Yiğitlik +2
- Kaybederse: esir → lord kurtarır

SEÇENEK B: Konuşarak ikna (Liderlik + İkna > 50)
- "Kale alınırsa ek pay" → başarılı olursa sakinleşir

SEÇENEK C: Önderi idam et (Acımasızlık > 60)
- setsFlag: 'isyan_kani_var' → ileriki FAZ 2'de o askerlerin yakınları şikayete gelebilir

---

## OLAY 8: MUSAKKAANİN SALDIRISI (Yaş 23–27, random)

forbiddenChosenLord: [musakkaan]

Musakkaan birliği komşu (ama senin değil) bir köyü yakıyor.

SEÇENEK A: Atla, köyü savun (Yiğitlik + Güç)
- Kazanırsa: köy kurtarıldı, setsFlag: 'musakkaan_dusmanı'
- Kaybederse: yaralandın, köy yandı

SEÇENEK B: İzle, karışma
- Acımasızlık +1, Beklenmedik: Muhtar lorduna şikayete gidecek

SEÇENEK C: Musakkaan birliğiyle konuş (Kurnazlık + Politik > 50)
- setsFlag: 'musakkaan_provokasyon_var' → FAZ 2'de büyük entrika zinciri

---

## OLAY 9: KANKUSTURAN EMİR TOPRAKLARINDAN GEÇİŞ (Yaş 24–28, random)

forbiddenChosenLord: [kankusturanEmir]

Muhafızlar yolu kesti: "İzin aldın mı?"

SEÇENEK A: Mühürlü belgen var (requiresFlag: 'izin_belgesi_var')
- Sorunsuz geçiş. Muhafız fısıldadı: "Emir sizi izletiyor."

SEÇENEK B: Rüşvet ver
- Altın -150, setsFlag: 'emir_topraginda_gecildi'
- Beklenmedik: Emir bunu saklıyor, ileride tuzakta kullanacak

SEÇENEK C: "Yolu aç, geçeriz" (Güç > 55)
- setsFlag: 'emir_topraginda_kaba_gecildi'
- Emir bunu unutmaz, ilerleyen olayda düşmanca eylem

---

## OLAY 10: YİĞİT KRAL KATİLİ'NİN GÖZLEMCİSİ (Yaş 25–29, random)

forbiddenChosenLord: [yigitKralKatili]

SEÇENEK A: Git, Kral Katili'nin kampını ziyaret et
- Test: "Neden seni öldürmeyeyim?"
  - "Çünkü daha değerliyim" (Zalimlik + Liderlik)
  - "Çünkü sana düşman olmanın bedeli ağır olur" (Güç + Yiğitlik)

SEÇENEK B: Reddet
- Onur +1, setsFlag: 'katili_dikkatini_cekti'

---

## ZİNCİR 5: LORDUN ÖZEL GÖREVİ (Yaş 22–26, 7 versiyon)

### chosenLord == musakkaan:
"Kuzey'de kimse alamayan kaleyi al."
- A: Güçle ez (Vahşet +2, kayıp yüksek)
- B: Açlıkla düşür (az kayıp, uzun)
- C: İçeriden satın al → Musakkaan "hile" dedi, Prestij -5 ama görev tamam

### chosenLord == kizilSafakUgur:
"Güney isyancı grubu saflarımıza çek."
- A: İkna et (İkna + Liderlik > 50) → Liderlik +2
- B: Zorla getir → Vahşet +1, grup ileride kaçabilir
- C: "Katılmak istemeyenleri bırak" → Uğur memnun değil, Prestij -10

### chosenLord == demirYurekOsmaniye:
"Dağ geçidinde mahsur birliği kurtar."
- A: Dar geçitte saldır (Dayanıklılık + Güç)
- B: Çevre yolundan dolan (zaman kaybı, birlik kayıp verdi)
- C: Düşmanla müzakere, fidye (Altın -300, setsFlag: 'osmaniye_kirginligi')

### chosenLord == gonulcelenAhmet:
"Rakip lordu diplomatik yoldan kazan."
- A: Diplomatik (Politik + İkna > 55) → büyük prestij
- B: Rüşvet teklif et → Ahmet "yetersiz" dedi
- C: Tehdit et → Ahmet "bu benim tarzım değil"

### chosenLord == deliMehmet:
"Karşı komutana teke tek meydan oku."
- A: Git, meydan oku (Yiğitlik + Güç)
- B: "Bu delilik" de → Prestij -20, Mehmet öfkeli
- C: Git ama suikastle bitir (Kurnazlık > 60) → Mehmet "hilekar" dedi

### chosenLord == yigitKralKatili:
"Sınırda güçlenen lordu kır."
- A: Savaşta ez (Zalimlik +1, Liderlik +1)
- B: Ailesiyle tehdit et (Zalimlik +2, Onur -2)
- C: Siyasi baskıyla uzaklaştır → Katili şaşırdı, Prestij +5

### chosenLord == kankusturanEmir:
"Haraç vermeyen batı kasabası. Git, öğret."
- A: Kasabayı yak (Acımasızlık +2)
- B: Halkı esir al, pazarda sat (Hırs +2)
- C: Konuşarak anlaşma → Emir izin vermez: Prestij -15

---

## ZİNCİR 6: LORDUN YARALANMASI (Yaş 24–28, %30 ihtimal)

SEÇENEK A: Ordunun başına geç
- setsFlag: 'lord_yaralı_geçici_komuta'
- Liderlik testi: başarılı → Prestij +15 / başarısız → ordu dağıldı

SEÇENEK B: Lord'un ailesini haber ver, bekle
- Sadakat +2, düşman ilerledi

SEÇENEK C: Fırsat gör (Hırs > 50)
- setsFlag: 'lord_yerini_almaya_calisti'
- Lord iyileşti, sana mesafeli bakıyor artık

---

## ZİNCİR 7: LORDUN DÜŞMANA DÜŞMESİ (Yaş 25–28, random)

SEÇENEK A: Fidyeyi öde (Altın > 500)
- Altın -500, setsFlag: 'lord_fidye_odendi'
- Lord borçlu: özel muamele, toprak teklifi

SEÇENEK B: Ordu topla, kurtarmaya git (Güç + Liderlik)
- Başarılı → Lord kurtuldu, efsane oldun
- Başarısız → Lord öldürüldü → deadLords.add(chosenLord) → setsFlag: 'lordsuz_kaldı'

SEÇENEK C: Bekle, müzakere
- %40 lord serbest / %60 lord idam → eğer idam: lordsuz kaldı

---

## ZİNCİR 8: LORDSUZ KALMA (requiresFlag: 'lordsuz_kaldı')

SEÇENEK 1-A: Başka bir lorda biat et
- Güç > 50 → Musakkaan kabul eder
- Politik + İkna > 50 → Ahmet kabul eder
- Prestij > 40 → Uğur değerlendirir
- Her koşulda Deli Mehmet "gel bakalım" der
- chosenLord güncellenir

SEÇENEK 1-B: Bağımsız kal
- setsFlag: 'bagimsiz_komutan'
- Altın hızla tükenir, FAZ 2'de biat etmek zorunda kalırsın

SEÇENEK 1-C: Ölen lordun veliahdını koru (Liderlik + Sadakat > 55)
- setsFlag: 'naip_komutan'
- Veliaht büyüdükçe güç paylaşımı sorunu

---

## ZİNCİR 9: LORD'LA BERABER SEFER (7 versiyon)

### MUSAKKAAN SEFERİ:
Kuzey'de kar fırtınasında, bir kale önünde. "Nasıl alırız?"
- A: Güçle yürüyüş → "Başarımız İştahımızdan. Doğru."
- B: Gece arka kapı (Kurnazlık) → "Hile mi?" (C1: strateji de → kabul / C2: sevmiyorum de → soğudu)
- C: Açlıkla düşür → uzun ama kayıpsız

Kale sonrası: "Garnizon komutanıyla ne yapayım?"
- A: İdam → Vahşet +1
- B: Fidye → Hırs +1
- C: Serbest bırak (Onur > 50) → Musakkaan "farklı birisin" dedi

### KIZIL ŞAFAK UĞUR SEFERİ:
Uğur: "Orduda çatlaklar var. Onları bul."
- A: Kim şüpheli sor → araştır (Politik + Kurnazlık)
- B: Doğal gözlem (Kurnazlık > 50) → mektup yazan subay, setsFlag: 'ugur_köstebek_bulundu'
- C: "Bunu yapacak değilim" → Uğur soğudu

Savaşta Uğur'la: "Hep Beraber Tek Ruh!"
- A: Bağır, katıl → Sadakat +2
- B: Sessiz kal ama savaş → sonrası Uğur sorar neden bağırmadın
- C: Açıkla "eylemle konuşurum" → Uğur kabul etti

### GÖNÜLÇELİN AHMET SEFERİ:
"Bugün savaşa değil görüşmeye gidiyoruz." Rakip lordu müttefik yap.
- A: Ahmet konuşurken araya gir (Kurnazlık + İkna > 55) → Ahmet şaşırdı ama kabul
- B: Ahmet konuşurken bekle, sonra konuş → Politik testi
- C: Tüm süre sessiz → Kurnazlık +1

Sefer sonu Ahmet'in sorusu: "Rakip neden kabul etti?"
- Doğru analiz (Politik > 55) → setsFlag: 'ahmet_politikal_güven'
- Yanlış → Ahmet düzeltti, Kurnazlık +1
- "Bilmiyorum" → Onur +1

### DELİ MEHMET SEFERİ:
"Tek Deli, Bin Ölü! Hadi!" Hedef yok, içgüdü var.

Karşılaşma 1: Bandit grubu → "Sen mi istersin yoksa ben mi?"
Karşılaşma 2: Tahsildar halkı eziyor.
- A: "Karışmayalım" → Mehmet öfkeli
- B: Dağıt → Mehmet güldü, halka şölen
- C: Öldür → Mehmet alkışladı

Sonuç: "Sen benim gibi değilsin ama bu kötü değil." → setsFlag: 'mehmet_özel_bağ'

---

# FAZ 2 (YAŞ 30–40) — ENTRİKA VE TAHT

---

## ZİNCİR 10: EVLENME (Yaş 30–35, Prestij > 40)

Her oyun başında lord faksiyonuna göre random isim:
- Musakkaan → [Yıldız, Demirkız, Ayça]
- Kizil_Safak → [Şafak, Nurgül, Hafsa]
- Demir_Yurek → [Dağca, Kahriye, Çelik]
- Gonulcelen → [İnci, Bade, Reyhan]
- Deli_Mehmet → [Alevşen, Kıvılcım, Azer]
- Kral_Katili → [Gölge, Yasemin, Kara]
- Kankusturan → [Demir, Kaya, Taşkın]

Tetiklenme yolakları:
- YOLAK A (turnuva_kazanildi): Kral törende yanındaki kızıyla → teklif
- YOLAK B (harac_gorevi_bitti): Haraç töreninde komşu lordun yeğeniyle
- YOLAK C (yaş 32, random): Saray balosu

SEÇENEK 1-A: Kabul et → evli = true, eş özellikleri random atandı
SEÇENEK 1-B: Reddet → Kral_İlişki -10, 2 yıl sonra farklı kadınla tekrar gelir
SEÇENEK 1-C: Şartla kabul (Kurnazlık > 50) → "Şu kaleyi çeyiz istiyorum"
- Cömert kral → kabul, altın + toprak
- Gururlu kral → reddeder
- Pragmatik kral → pazarlık

### ÇOCUK OLAYI (2 yıl sonra otomatik):
- dogurganlık > 60 → çocuk doğdu, soyağacı güncellenir
- dogurganlık 30–60 → 2 yıl daha bekle
- dogurganlık < 30 → ÇOCUK MESELESİ OLAYI

### ÇOCUK MESELESİ:
SEÇENEK 2A: 2. eş talep et
- kral_tipi == 'hosgoru' → izin
- kral_tipi == 'gururlu' → Prestij -20
- kral_tipi == 'soguk' → sessiz
- Eşin sadakat > 60 → kabul eder / sadakat < 40 → ayrılık talebi

SEÇENEK 2B: Sabret (3 yıl daha)
SEÇENEK 2C: Gizlice başka kadınla (Kurnazlık > 55)
- Başarılı → setsFlag: 'gizli_evlat'
- Başarısız → kral duydu, Prestij -30

---

## ZİNCİR 11: KRAL HASTA VE TAHT KRİZİ (Yaş 34–38)

SEÇENEK 1-A: Veliahtı destekle → Onur +20, setsFlag: 'vefalı_yol'
SEÇENEK 1-B: Nötr kal → 2 ay sonra başka lord sana gelir
SEÇENEK 1-C: Harekete geç (Prestij > 60, Liderlik > 50)

Alt seçenekler (1-C):
- C1: Oğlunu yanına çek (Liderlik testi)
- C2: Oğlunu devre dışı bırak (Acımasızlık > 60)
- C3: Ölüm yatağındaki kralla konuş

### ÖLÜM YATAĞI:
Kral: "Oğlum tahta çıkmalı."

SEÇENEK 3A: Teşekkür et, çık → Onur +15, setsFlag: 'vasiyet_biliniyor'
SEÇENEK 3B: İlacına zehir kat (Acımasızlık + Kurnazlık çift testi)
- Başarılı → deadLords.add(chosenLord), setsFlag: 'kral_zehirlendi'
- Başarısız → kral fark etti → idam → OYUN BİTİ

### HABER SAKLAMA (kral_zehirlendi aktifse):
SEÇENEK 4A: Haber gönder → normal taht, sen sadık general
SEÇENEK 4B: Sakla, orduyu topla
SEÇENEK 4C: Oğlunu yolda kaldır (Acımasızlık > 70, Kurnazlık > 60)
- Başarılı → setsFlag: 'taht_adayi_sen'
- Başarısız → tetikçi yakalandı, YARGILAMA açılır

---

## ZİNCİR 12: SARAYDAKİ ZEHİR (Yaş 33–37, requiresFlag: 'ic_kostebeği_var')

AŞAMA 1 — ZEHIRLEME OLDU:
SEÇENEK 1-A: Araştır (Kurnazlık > 50) → setsFlag: 'zehir_kaynagi_belli'
SEÇENEK 1-B: Lorduna bırak → Yanlış kişi idam: setsFlag: 'yanlis_suclamasi'
SEÇENEK 1-C: Umursama → setsFlag: 'kostebeği_aktif_devam'

AŞAMA 2 (zehir_kaynagi_belli — köstebek: Yaşlı Bedr):
SEÇENEK 2-A: Tut, lordun huzuruna çıkar → Bedr idam, Prestij +25, setsFlag: 'bedr_ailesi_düşman'
SEÇENEK 2-B: Gizlice tuzağa çek, itiraf ettir (Kurnazlık > 55)
- Başarılı → maksimum prestij
- Başarısız → Bedr kaçtı, setsFlag: 'bedr_kacti'
SEÇENEK 2-C: Bedr'le anlaşma yap (Kurnazlık > 65, düşük Onur)
- setsFlag: 'bedr_çift_ajan', altın +800 ama keşfedilirse OYUN BİTİ

---

## ZİNCİR 13: SARAYDAKİ İHANET (Yaş 32–38, Prestij > 60)

Baş Danışman mühürlü emir getirdi: "İsyancıyla silahsız görüş."

SEÇENEK 1-A: Silahsız git → PUSU: ağır yaralanma, setsFlag: 'pusudan_kacildi'
SEÇENEK 1-B: Zırhla git, 50 asker sakla (Kurnazlık > 55) → pusuyu tersine çevir, setsFlag: 'lider_esir'
SEÇENEK 1-C: Reddet (Liderlik > 60) → setsFlag: 'danisman_suphe_altinda'

TAHT SALONUNDA (pusudan_kacildi veya lider_esir):
SEÇENEK 3A: Orada öldür → lord tipine göre tepki (Mehmet → kahkaha / Osmaniye → zindan)
SEÇENEK 3B: Esiri ortaya çıkar → Danışman idam, Prestij +30, setsFlag: 'danisman_oldu'
SEÇENEK 3C: Gece odasına git, kuklan yap → setsFlag: 'danisman_kukla', yeni karanlık görevler açılır

---

## OLAY 14: GÖNÜLÇELİN AHMET'İN DÜĞÜNÜ (Yaş 30–34, Prestij > 35)

SEÇENEK A: Git, Ahmet'le özel konuşma
- "Seni benim adamım görüyorum" teklifi
  - A1: "Ne teklif ediyorsunuz?" → entrika kapısı
  - A2: "Lorduma sadığım" → Onur +2, Ahmet soğudu

SEÇENEK B: Git ama gözlemle (Kurnazlık + Politik > 50)
- setsFlag: 'dugün_istihbaratı' → gizli ittifak bilgisi

SEÇENEK C: Gitme → Prestij -5

---

## OLAY 15: KIZIL ŞAFAK SINIRDA (Yaş 32–37)

requiresAliveLord: [kizilSafakUgur], forbiddenChosenLord: [kizilSafakUgur]

SEÇENEK A: Lorduna acil haber gönder → setsFlag: 'ugur_sinirda_müzakere'
SEÇENEK B: Uğur'un elçisiyle doğrudan konuş (Liderlik + Politik > 55)
SEÇENEK C: Küçük provokasyon yapıp geri çekilmelerini sağla (Kurnazlık > 60)

---

## OLAY 16: LORD SENDEN KUŞKULANIYOR (requiresFlag: 'lord_seni_izliyor')

Danışman: "Lord bazı eylemlerinden haberdar."

SEÇENEK A: Dürüstçe açıkla → lord tipine göre tepki
SEÇENEK B: İnkâr (Kurnazlık testi) → başarısız: setsFlag: 'lord_aktif_gozetim'
SEÇENEK C: Danışmanı satın al (Altın -300) → Danışman sustu ama çift ajan oldu

---

## ZİNCİR 17: LORDUN RAKIPLE SAVAŞI (Yaş 33–38)

Görev seçimi:
- SEÇENEK 1-A: Öncü kol → setsFlag: 'savaş_öncü_kol'
- SEÇENEK 1-B: Sol kanat → setsFlag: 'savaş_sol_kanat'
- SEÇENEK 1-C: Lord koruma → setsFlag: 'savaş_lord_koruma'

savaş_öncü_kol: Atın yaralandı.
- A: Yaya devam (Dayanıklılık + Güç) → başarılı: savaş_kazanildi / başarısız: savaş_esir
- B: Geri çekil, yeni at → zaman kaybı, setsFlag: 'savaş_zor_gidiyor'

savaş_lord_koruma: Lord yaralandı.
- A: Savaş, koru (Dayanıklılık + Güç) → setsFlag: 'lord_hayatı_kurtarildi'
- B: Al, geri çekil → Lord kurtulur, savaş kaybedilir

### SAVAŞ SONRASI — ESİR DÜŞMAN LORD:

SEÇENEK A: İdam → deadLords.add(rakipLord), tüm o lord'a ait olaylar silinir
SEÇENEK B: Fidye → büyük altın, serbest kalınca setsFlag: '[rakipLord]_kın_yiyor'
SEÇENEK C: Serbest bırak (Politik > 60) → Onur +3, setsFlag: '[rakipLord]_borçlu'

### ESİR DÜŞTÜĞÜNDE (lord tipine göre):

Musakkaan: "Güreş teklif et özgürlüğün için" / "Fidye teklif et" / "Kaçış planı"
Gönülçelen Ahmet: "Lordundan vazgeç teklifi" / "Fidye müzakeresi" / "Kaçış"
Kankusturan Emir: Gece kaç (çift Dayanıklılık + Kurnazlık) / "Değerliyim, fidye" / Bekle (%80 idam OYUN BİTİ)

---

## ZİNCİR 18: İTTİFAK KURULMASI (Yaş 28–36)

AŞAMA 1 — LORDun TEKLİFİ:
- A: Doğrudan teklif et
- B: Önce karşı lordun zayıf noktasını öğren (Kurnazlık > 50) → setsFlag: 'ittifak_istihbarat_var'
- C: Kendi çıkarını da ekle → testi geçersen kabul

AŞAMA 2 — MÜZAKERE (karşı lord tipine göre):
Musakkaan: "Savaşta yanımda ol, ganimeti paylaşırız" → ittifak_musakkaan_aktif
Ahmet: "İstihbarat paylaşımı" → ittifak_ahmet_aktif (ama sırlarınızı biliyor artık)
Emir: "Bir düşmanımı ortadan kaldır, o zaman ittifak"

Beklenmedik: 2-3 olay sonra ittifak kırılabilir → setsFlag: 'ittifak_bozuldu'

---

## ZİNCİR 19: VELIAHT SAVAŞI (bir lord öldükten sonra)

Örnek: Kızıl Şafak Uğur öldü → iki oğul (A: büyük, meşru ama acemi / B: küçük, kurnaz ama tartışmalı)

SEÇENEK A: Büyük oğlunu destekle → setsFlag: 'ittifak_veliaht_a'
SEÇENEK B: Küçük oğlunu destekle → setsFlag: 'ittifak_veliaht_b'
SEÇENEK C: Kimseyi destekleme → kendi lorduna fırsat topla

Desteklenen kazandıysa: özel unvan, toprak, borç
Kaybettiyse: kazanan seni düşman sayıyor → aman dileme veya kaç

---

## ZİNCİR 20: KRAL KATİLİ PLANI (Yaş 34–40, Prestij > 65)

AŞAMA 0 — DÜŞÜNCE TOHUMU:
Danışman fısıldadı: "[LordAdı] sizi yetersiz buluyor. Ama halk sizi seviyor."
- A: "Saçmalık, sadakatim var" → zincir kapanır
- B: "Düşünebilirim" → setsFlag: 'taht_düşüncesi_başladı'
- C: "Bu kim söylüyor?" → test: danışman seni test etti

AŞAMA 1 — YÖNTEM SEÇİMİ:
- A: Zehir (Kurnazlık > 65) → temin: kendi hekim/Ahmet tüccarı/Emir'in zehircisi
- B: Savaşta kaza → setsFlag: 'kaza_planı', komutan ayarla
- C: Yasal yoldan tahttan indir (Liderlik + Politik + İkna > 60)

ZEHİR YOLU — Şölende uygula (Kurnazlık + Şans):
- Başarılı → deadLords.add(chosenLord), setsFlag: 'lord_zehirlendi_gizli'
- Başarısız → hastalandı ama kurtuldu, şüphe

KAZA PLANI — Savaşta:
- Başarılı → deadLords.add(chosenLord), setsFlag: 'lord_savas_kaza'
- Başarısız → komutan itiraf etti, SEÇENEK: öldür / komutan kaçtı (konuşacak)

AŞAMA 3 — TAHT SONRASI:
Sorunlar: başka aday / komşu lord "bu topraklar benim" / garson/komutan konuştu

İnkâr testi / "Evet yaptım" (Zalimlik +3) / suçu birine yıkıp idam

---

## OLAY 21: BÜYÜK DİVAN TEMSİLİ (Yaş 36–39, random)

Lord seni başkente gönderiyor.
- A: İyi temsil et (Liderlik + İkna) → başarılı: Prestij +20 / başarısız: -10
- B: Kendi çıkarını gözet (Kurnazlık + Politik) → setsFlag: 'gizli_divan_ittifaki'
- C: Gitme → Lord şüphelendi

---

## OLAY 22: DIVAN'DA YARGILANMA (Yaş 34–39, flag bazlı)

Suçlama flag'e göre: yanlis_suclamasi / lord_beklentisi_yukseldi / toprak_verildi_izinsiz

- A: Savun (Liderlik + Politik > 50)
- B: Özür dile → Prestij -15
- C: Birine suç at (Kurnazlık > 60) → Başarılı: kurtuldun / Başarısız: Onur -10

---

## ZİNCİR 23: KRALLIKlar ARASI BÜYÜK SAVAŞ
(Yaş 24–30, random arka plan olayı)

Yiğit Kral Katili → Kankusturan Emir topraklarına girdi.

chosenLord == kankusturanEmir: "Doğu hattını tut" → DOĞU HATTI ZİNCİRİNE
chosenLord == yigitKralKatili: "Öncü kola katıl" → FETİH ZİNCİRİNE
chosenLord == gonulcelenAhmet: "Arabulucu ol" → DİPLOMASİ ZİNCİRİNE
Diğerleri: "Bu savaşa karışacak mıyız?" → ittifak seçimi

### DOĞU HATTI ZİNCİRİ (Emir'e bağlı):
- 800 vs 1200, savunma / gece baskın / ültimatom
- Ana savaş: Kral Katili bizzat geldi → savun / Katili'ye doğrudan saldır (başarılı: setsFlag:'katili_yaralandi') / strateji değiştir

Kazanırsa: Emir sana saygı → setsFlag: 'emir_özel_güven'
Kaybederse: setsFlag: 'emir_savaşı_kaybetti', Emir hesap soruyor

### FETİH ZİNCİRİ (Kral Katili'ne bağlı):
Kral Katili: "Fethedilen topraklara vali lazım. Sen."
- A: Kabul et → setsFlag: 'vali_atandin'
- B: "Savaşçıyım, yönetici değilim" → özel savaş görevi
- C: "Emir'in halkına saygılı olacağım" (Onur > 50) → Katili biraz uzaklaştı

MİRASÇI ORTAYA ÇIKTI: setsFlag: 'emir_mirasci_var'
- A: Yakala, Kral Katili'ne teslim et → idam, setsFlag: 'fetih_toprak_gergin', gizli direniş oluştu
- B: Yakala, gizli tut → setsFlag: 'emir_mirasci_esir_gizli', koz olarak kullan
- C: Konuş (Onur > 50 veya Politik > 50)
  - C1: "Sus" → susar ama nefret eder
  - C2: Topraktan pay ver (Altın -200) → setsFlag: 'mirasci_gizli_anlasma'
  - C3: "Ortak ol, sen yerelde söz sahibi"

MİRASÇI ORDU TOPLADI (mirasci_ordu_topluyor, 3 yıl sonra):
- A: Orduyla ez (güç karşılaştırması)
- B: Müzakere (Politik + İkna > 60), Katili'nin haberi olmadan
- C: Düelloya çağır (Yiğitlik + Güç) → başarılı: ordu dağıldı / başarısız: esir

### DİPLOMASİ ZİNCİRİ (Gönülçelen Ahmet):
Önce kime git?
- A: Emir'e → İkna testi → şartı: "Katili geri çekilsin"
- B: Katili'ye → Politik testi → şartı: "3 doğu köyü bırakılsın"
- C: Her ikisine aynı anda elçi (Kurnazlık > 65) → setsFlag: 'diplomat_bilgi_avantajı'

Müzakere masası — şartlar uyuşmuyor:
- A: Emir'i ikna et (İkna + Politik > 60) → başarılı: barış / başarısız: Emir gitti
- B: Katili'yi ikna et (Liderlik + Yiğitlik > 60)
- C: Orta yol üret: 3 köy Ahmet gözetiminde tampon bölge (Kurnazlık + Politik çift test)
- D: Müzakereyi boz (Hırs > 60) → setsFlag: 'kasitli_muzakere_bozuldu'

---

## ZİNCİR 24: FETHEDİLEN TOPRAK YÖNETİMİ (requiresFlag: 'vali_atandin')

Her turda: Vergi geliri = toprak büyüklüğü × halk bağlılığı

HARAÇ TOPLAMA (her 2 turda):
- A: Adil topla → halk bağlılığı +5
- B: Fazla topla (Hırs > 50) → 3 üst üste: halk isyanı
- C: Az topla (Onur > 50) → Lord "neden az?" sorar

HALK İSYANI (halk_bağlılığı_düşük):
- A: Orduyla ez → Vahşet +1, setsFlag: 'fetih_kini_yüksek'
- B: Liderleri yakala, affet (Kurnazlık + Liderlik)
- C: Şikayetleri dinle, haracı düşür → halk bağlılığı +20

---

# FAZ 3 (YAŞ 40–50) — YAŞLILIK VE MİRAS

---

## ZİNCİR 25: ÇOCUKLAR ARASI REKABET (Yaş 42–46, cocuk_sayisi >= 2)

SEÇENEK 1-A: Büyüğü destekle → setsFlag: 'buyuk_desteklendi'
SEÇENEK 1-B: Küçüğü destekle → büyük rakip safına geçebilir
SEÇENEK 1-C: Eşit böl (Liderlik > 50) → başarısız: 2 yıl sonra daha büyük anlaşmazlık
SEÇENEK 1-D: Birini evlendir → evlilik zinciri (çocuk versiyonu)

ZEHİR ŞÜPHESİ (buyuk_desteklendi + 3 yıl):
Büyük oğlun hastalandı.
- A: Araştır (Kurnazlık > 50) → başarılı: küçüğün yaptığı belli → YARGI / başarısız: büyük öldü
- B: İkisini yüzleştir → kaos, iç savaş ihtimali
- C: Gör ama sus → ilerleyen yıllarda baskı aracı

YARGI OLAYI:
- A: İdam et → setsFlag: 'tek_evlat_kaldi'
- B: Sürgün → setsFlag: 'surgundeki_evlat'
- C: Af + gözetim (Liderlik testi)

---

## OLAY 26: OĞLUN ASKERE KATILMAK İSTİYOR (Yaş 42–47)

- A: İzin ver → setsFlag: 'ogul_orduda' (savaş olaylarında ek seçenek)
- B: "Henüz değil" → 3 yıl sonra tekrar, oğlun karakter += 'biraz_asi'
- C: "Diplomat olacaksın" → saray eğitimi, karakter = 'diplomat_yolu'

---

## OLAY 27: LORDUN SOYAĞACINI SORDU (Yaş 44–48)

"Kaç evladın var? Kim güçlü?"
- A: Dürüstçe anlat → güçlü oğul: "Hizmetimde olsun"
- B: Oğulları olduğundan güçlü göster (Kurnazlık) → başarısız: Prestij -10
- C: "Bu benim ailevi meselemdir" → lord tipine göre tepki

---

## ZİNCİR 28: SON GÖREV (Yaş 47–50, lord'a özel)

chosenLord tipine göre görev:
- Musakkaan → "Son kuzey isyancı birliğini ez"
- Kizil_Safak → "Son birlik senin komutanda"
- Demir_Yurek → "Dağ geçidini kapat"
- Gonulcelen → "Rakip lordla son görüşme"
- Deli_Mehmet → "Tek başına git, kaos yarat, dönmeyebilirsin"
- Kral_Katili → "Rakip olan o adamı bitir"
- Kankusturan → "Son infaz. Kendi ellerin."

- A: Kabul et (Dayanıklılık > 40) → Dayanıklılık < 40: ölüm ihtimali
  - Kazanırsa: efsanevi son / kaybederse: OYUN BİTİ şanlı
- B: "Bu bedenim kaldırmaz" → Onur +2
- C: "Oğlum gitsin" → oğlun stat'larına göre sonuç

---

## OLAY 29: GEÇMİŞTEKİ YALAN ORTAYA ÇIKTI (Yaş 43–49)

Flag'e göre içerik:
yalan_1_gizli: "O gün kaçtığını biri söyledi"
bedr_çift_ajan: "İki tarafla iletişim halindeydin"

- A: İnkâr et (Kurnazlık + Prestij testi)
- B: "Evet yaptım, ama bakın ne yaptım" (Liderlik + zaferler) → başarılı: Onur +5
- C: Sessiz → soruşturma açılır

---

## OLAY 30: TORUN BEKLENTİSİ (Yaş 44–49)

Oğlun evli ama henüz torun yok.
- A: "Onların meselesi" → Onur +1
- B: "İkinci eş al" (Liderlik + Acımasızlık) → aile içi kriz
- C: Hekime danış → bekle, doğurganlık hesabı

---

## OLAY 31: YAŞLI DÜŞMANI AFFETMEK (Yaş 42–48)

Yıllar önce çatıştığın biri mektup gönderdi. Barış istiyor.
- A: Kabul et → Onur +2, Merhamet +1, ileride güçlü müttefik
- B: Reddet → Acımasızlık +1, mirasçıları seni düşman bilecek
- C: "Neden şimdi?" (Kurnazlık > 50) → mülk meselesi, anlaşma

---

## OLAY 32: EŞİN SADAKATSİZLİĞİ (Yaş 33–42, sadakat < 35)

- A: Araştır (Kurnazlık > 45) → şüphen doğruysa:
  - A1: Sessizce boşan → Prestij -10
  - A2: Adamı öldür, eşi sustur → Vahşet +1
  - A3: Krala söyle (eş kral kızıysa) → diplomatik kriz
- B: Gözden çıkar, sak → setsFlag: 'es_bilgisi_gizli', ilerleyen baskı aracı
- C: Umursama → olay geçer

---

# DÜNYA OLAYLARI (ARKA PLAN)

Her 3 olayda bir dünya turu. Oyuncuya bildirim, bazısında müdahale (1 tur penceresi).

---

## DÜNYA OLAYI 1: KIZIL ŞAFAK UĞUR BATIDA SAVAŞIYOR

requiresFlag: 'kizil_safak_yanıltıldı' aktifse → Uğur yanlış yerde ordu topladı, zorlanıyor
Müdahale seçeneği: "Bu beni ilgilendirmez" / "Uğur zayıflarsa fırsatı değerlendir" → setsFlag: 'ugur_zayif_pencere'

---

## DÜNYA OLAYI 2: KANKUSTURAN EMİR TOPRAK ALDI

requiresFlag: 'emir_topraginda_kaba_gecildi' aktifse → Emir mesaj gönderdi: "Hesabım var" → setsFlag: 'emir_aktif_tehdidi'

---

## DÜNYA OLAYI 3: GÖNÜLÇELİN AHMET DİPLOMATİK ZAFER

requiresFlag: 'ahmet_dügünde_taniştı' → yeni entrika teklifi
requiresFlag: 'ahmet_ittifak_ifsa' → Ahmet bunu bilerek yaptı, seni gözden düşürmek için

---

## DÜNYA OLAYI 4: DEMİR YÜREK OSMANİYE DAĞLARDA MAHSUR

requiresFlag: 'osmaniye_borclu' → Osmaniye bizzat sana mesaj gönderdi
- Yardıma git → borç iki katına çıktı
- Gitme → borç silindi, ilişki soğuk

---

## DÜNYA OLAYI 5: MUSAKKAANİN BÜYÜK KUZEY SEFERİ

requiresFlag: 'musakkaan_dusmanı' → Musakkaan seni hedef listesine aldı → setsFlag: 'musakkaan_hedefte'
requiresFlag: 'musakkaan_provokasyon_var' → Bunu neden yaptıklarını sen biliyorsun, kullan

---

## DÜNYA OLAYI 6–12: LORD ÖLÜM BİLDİRİMLERİ

Her lord için farklı:

Gönülçelen Ahmet (yaşlılık): "Toprakları sahipsiz kaldı" → setsFlag: 'ahmet_topraklari_bos'
Deli Mehmet (savaşta): "Tek Deli, Bin Ölü. Gerçek oldu." → setsFlag: 'mehmet_efsane_oldu'
Kankusturan Emir (suikast): "Merhametsizliğin kurbanı." → setsFlag: 'emir_yerine_yeni_lord'
Musakkaan (hastalık): "Soğuk onu aldı." → setsFlag: 'kuzey_liderlik_bosluğu'

---

## DÜNYA OLAYI 13: İKİ LORD SAVAŞI

Güç hesabı: lordA.guc vs lordB.guc + random
Sonuç 2 tur sonra. Müdahale 1 tur içinde:
- Lordunun tarafına destek → Altın -200, kendi asker -50
- Karışma → kendi haline
- Yenik tarafa bilgi sat (Kurnazlık > 65) → Altın +300, keşfedilirse OYUN BİTİ

Sonuç: kazanan guc +10, kaybeden guc -15, saglik -5
saglik < 10: %40 ölüm → deadLords'a eklenebilir

---

## DÜNYA OLAYI 14: BÜYÜK KITLIK / VEBA SALGIN

Tüm krallıkları etkiler:
- Erzak olaylarında zorluk artar
- Ordu büyüklüğü azalır (veba)
- Halk isyanı ihtimali artar

---

# EVLİLİK SİSTEMİ DETAYLI

---

## EŞ VERİ MODELİ

```
dogurganlık: 0–100
sadakat: 0–100 (kararlarla dinamik değişir)
zeka: 0–80
hirs: 0–70
karakter: ['sessiz','güçlü','hesapçı','duygusal','kibirli','sadık']
kaynak: ['kral_kizi','soyli_kizi','komutan_kizi','tuccar_kizi','koy_kizi','dul','dusmanın_kizi']
```

---

## TÜR 1: KRAL KIZI İLE EVLİLİK

Eş özellikleri: zeka 50–80, hirs 40–70, sadakat 30–60, karakter genellikle 'kibirli' veya 'hesapçı'

AŞAMA 1 — TEKLİF:
- A: Kabul → setsFlag: 'kral_kizi_evliligi', Prestij +20, Kral_Güven +20
- B: "Önce tanımak isterim" (Onur > 50) → kral tipine göre (gururlu: baskı / anlayışlı: 1 ay)
- C: Reddet → setsFlag: 'kral_kizini_reddetti', Prestij -20

AŞAMA 2 — EŞİN DÜŞÜNCESI (bahçede baş başa):
hirs > 50: "Ne kadar işe yarayacaksın?"
hirs < 30: "Çok fazla karar veriliyor benim için."

- A: Dürüst sıcak → sadakat +10
- B: Güç/statü vurgula → hirs > 50: +5 / hirs < 30: -5
- C: "Babana bırakıyorum" → sadakat -15

### OLAY KK-1: KRAL YEMEĞİ (her 3 turda)
- A: Kraala katıl, eşi görmezden gel → Kral_Güven +5, sadakat -3
- B: Eşi savun → sadakat +5, kral şaşırdı
- C: İkisini dengele (Kurnazlık + Politik > 50) → herkesi memnun

### OLAY KK-2: KRAL ÖLDÜ — EŞİN TAHT HAKKI (herhangi sebeple kral öldüğünde)

hirs < 40: "Ben yas tutmak istiyorum, ne yapmak istersen yap."
- A: Veliahtı destekle → Sadakat +3
- B: Kendi adını tahta sok → eş şok

hirs > 60: "Babamın oğlu zayıf. Birlikte kazanabiliriz."
- A: Kabul → setsFlag: 'taht_es_ortakligi'
- B: "Bekleyelim" → eş hayal kırıklığı
- C: "Ben çıkacağım, sen yanımda" → Zalimlik + Liderlik testi

### OLAY KK-3: TAHT ORTAKLIĞI

Prestij > 70 ve eş zeka > 60: Divanın yarısı kabul
- A: Tek kral ol → eş kraliçe, hirs > 60 ise zamanla kendi gündemi
- B: Ortak yönetim → eş güçlü ama kontrol zor

### OLAY KK-4: KRALİÇE AĞIRLIĞI (hirs > 55, Yaş > 35)

Eş saray toplantılarına katılmaya başladı.
- A: "Birlikte yönetelim" → Beklenmedik: hirs > 70 ise ileride gölgede bırakmaya çalışır
- B: Sınırını çiz (Liderlik + Zalimlik) → sadakat -10 ama güç dengesi korundu
- C: Kullan, araç olarak → setsFlag: 'es_araç_kullaniliyor', ileride fark ederse büyük kriz

---

## TÜR 2: ASİL SOYLU KIZI

Eş özellikleri: zeka 30–65, hirs 20–50, sadakat 40–75, karakter 'sessiz' veya 'duygusal'

Tetiklenme yolakları:
- A: Eş babası hayattayken davet sofrası
- B: Ölen lordun kızı (requiresDeadLord: herhangi), vasisiyle geliyor
- C: Saray balosu, random

### OLAY SL-1: BABA İTİRAZI (baba hayattaysa)

Test türü baba karakterine göre:
- Savaşçı baba → düello testi
- Pragmatik baba → "Servetin ne kadar?"
- Onurlu baba → "Soy kütüğünü anlat"

Başarısız: baba reddetti
- Kızı kaçır (Kurnazlık + Yiğitlik)
- Baba ölene kadar bekle (%30/tur ölüm ihtimali)
- Lorduna sor, baskı yaptır

### OLAY SL-2: BABA ÖLDÜ (evlilik sonrası)

Miras meselesi:
- A: Toprakları eşin adına talep et → Prestij + Liderlik testi → setsFlag: 'soylu_miras_talep'
- B: "Benim işim değil"
- C: Gizlice al (Kurnazlık > 55)

---

## TÜR 3: TÜCCAR KIZI

Eş özellikleri: zeka 40–70, hirs 30–60, sadakat 50–80, karakter 'hesapçı'
Avantaj: Her turda +altın geliri

### OLAY TC-1: LONCA BAĞLANTISI
- A: Yardım et → Altın +300, lonca_baglantiisi aktif
- B: "Benim işim değil" → sadakat -5
- C: Komisyon iste → Altın +500, eş soğudu

### OLAY TC-2: LORDUN GÖZÜ (Emir veya Musakkaan'a bağlıysa)
- A: "Stratejik seçim, lonca değerli" → Kurnazlık testi
- B: "Özel hayatım" → Emir/Musakkaan: Prestij -15

---

## TÜR 4: KÖY/VASIF SİZ KIZI

Eş özellikleri: zeka 15–45, hirs 0–20, sadakat 70–100, karakter 'sadık'
Avantaj: Her zorlu olaydan sonra "dinlenme" kartı → Dayanıklılık +1

### OLAY KY-1: TANIŞMA (devriyede)
- A: Konuş → setsFlag: 'koy_kizi_tanidi'
- B: Geç git → olay kapanır

### OLAY KY-2: SARAYIN GÖZÜ (Prestij > 50)
"Bir köylüyle mi evlendi?"
- A: "Onları umursama" → Onur +2, sadakat +5
- B: Eşi saraya uyumlu yapmaya çalış → Kurnazlık testi
- C: "Haklılar, bu hataydı" → C1: Boşan / C2: Onu köyde sakla, başka eş al

---

## TÜR 5: DUL KRALİÇE — EVLENMEYİ DENE

requiresDeadLord: kral_kizi babası olan lord
requiresFlag: 'kral_kizi_evliligi' YOK

Dünya bildirimi: "[LordAdı] öldü. Dul kraliçe [RANDOM_İSİM] tahtta tek başına."

- A: Taziye bahanesiyle git → setsFlag: 'kraliçe_ziyaret_edildi'
- B: Karışma → olay geçer

### SARAYDA (kraliçe_ziyaret_edildi):

"Taziye için mi geldiniz?"
- A: "Hem taziye hem teklifim var" → İkna (Kurnazlık + İkna + Prestij > 70)
- B: Sadece taziye, bekle → 2 tur sonra tepki
- C: "Sizin korumanıza ihtiyacınız var" → Liderlik + Zalimlik testi

Kraliçenin şartları (karakter tipine göre):
- 'kibirli': "Ben kim olduğunuzu anlat" (Prestij > 65 gerekli, büyük ihtimal red)
- 'güçlü': "Tahtta söz hakkım olur" → ortak yönetim veya red
- 'hesapçı': "Siz ne kazandırırsınız?" → müzakere
- 'sessiz': Sessizce onay (nadir)

### KRALİÇEYLE EVLİLİK SONRASI (kraliçe_evliligi):

Her 2 turda kararlar kraliçeden geliyor.

"Bu karara katılmıyorum":
- Liderlik vs Kraliçe_Güç testi
- Kazanırsan: sen fiilen yönetiyorsun
- Kaybedersen: kraliçe karar verir

### OLAY KE-1: KRALİÇE HABERSIZ HAMLE YAPTI
Başka lordla ittifak imzaladı.
- A: Kabul et → Onur -5
- B: Boz, kendi karar → Liderlik + Zalimlik testi

---

## TÜR 6: DÜŞMAN LORD KIZI (Barış Aracı)

requiresFlag: 'savas_bitis_muzakere'
Yenilen lord: "Kızımı veriyorum, bu savaşı bitirelim."

- A: Kabul et → setsFlag: 'dusmanın_kizi_evliligi', savaş bitti, Onur +3
  - Ama baba hayattaysa: baba ileride intikam, eşe casusluk yaptırabilir
- B: Reddet, başka şart iste → müzakere devam

### OLAY DL-1: AİLE BASKISI (baba hayattaysa)

Eş: "Babam benden bir şey istiyor."

Baba ne istiyor (lord tipine göre):
- Musakkaan → harita
- Ahmet → müzakere bilgisi
- Emir → bir adamı içeri sok

Eşin sadakat > 70: "Yapamam. Baskı yapıyor."
Eşin sadakat < 40: Eş zaten yapmış olabilir.

- A: Babayla yüzleş → setsFlag: 'eski_dusmanla_yuzlesme'
- B: Eşi casusum olarak kullan (Kurnazlık > 60) → setsFlag: 'es_casusu_kullaniliyor'
- C: Eşi gönder, babana dön → evlilik bozuldu, savaş riski tekrar

---

## GENEL EVLİLİK OLAYLARI

### OLAY G-1: İKİNCİ EŞ TALEBİ (dogurganlık < 30 veya çocuk yok + 4 yıl)

Mevcut eşin tepkisi kaynağa göre:
- kral_kizi: "Babam bundan haberdar olmalı" → kral tepkisi açılır
- soyli 'güçlü': "Asla kabul etmem" → kriz
- soyli 'sessiz': Yas tutarak kabul
- soyli 'kibirli': "Ben yerine geçilemem" → ayrılık talebi
- koy_kizi: "Sen bilirsin" → kabul ama sadakat -5
- tuccar_kizi: "Anlaşabiliriz ama çeyiz istiyorum"

wivesCount += 1 (max 3)

### OLAY G-2: ÜÇÜNCÜ EŞ SINIRINDAN FAZLASI

"Üç eş yetmedi mi?"
- Lordun bazıları yasaklayabilir
- Onur -10, mevcut eşlerin hepsi birleşip baskı

### OLAY G-3: EŞLERİN ÇATIŞMASI (wivesCount >= 2)

1. eş ve 2. eş tartıştı. Konusu: odanın yeri.
- A: 1. eşi kayır → 2. eş sadakat -5
- B: 2. eşi kayır → 1. eş öfkeli, kral kızıysa kral tepkisi
- C: Arabuluculuk (Liderlik + İkna > 50)

### OLAY G-4: ÇOK ÇOCUK — MİRAS DAĞILIMI (cocuk_sayisi >= 3, Yaş > 40)

- A: Büyüğe hepsini ver → küçükler mutsuz, ileriki rekabet
- B: Eşit paylaştır → birlik zayıflar ama çatışma azalır
- C: Yetenekliye ver (Liderlik) → diğerleri kabul etmeyebilir

---

## SOY AĞACI VERİ MODELİ

```dart
class Wife {
  String id, isim, kaynak;
  String? babaIsmi;
  int dogurganlık, sadakat, zeka, hirs;
  String karakter;
  bool hayatta;
  int evlilikYili;
}

class Child {
  String id, isim, anneId;
  int dogumYili;
  bool hayatta, gizli;
  Map<String, int> statlar; // anne × 0.4 + baba × 0.35 + random %25
  String karakter;          // 'savascı','diplomat','tüccar','bilge','asi'
  Wife? esi;
  List<Child> cocuklari;
}

// Ekran:
// [OYUNCU] ──── [Şafak / kral_kizi / hayatta]
//     │              └── [Aldın / oğul / 18 / savaşçı]
//     │              └── [Yıldız / kız / 14 / diplomat]
//     └──── [Kaya / koy_kizi / hayatta]
//                └── [? / gizli / 6]
```

---

# TOPLAM SENARYO SAYISI

FAZ 1 (20–30): 22 olay grubu (9 zincirleme, 13 tekil)
FAZ 2 (30–40): 24 olay grubu (11 zincirleme, 13 tekil)
FAZ 3 (40–50): 12 olay grubu (3 zincirleme, 9 tekil)
Dünya Olayları: 14 arka plan olayı
Evlilik Sistemi: 6 tür × ortalama 3 alt olay = 18 olay grubu

TOPLAM: ~90 olay grubu
