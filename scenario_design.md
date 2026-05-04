---
name: Senaryo Tasarım Kuralları
description: Adrian RPG zincirleme senaryo sistemi, lord bağlılığı, NPC kalıcılığı, krallıklar arası savaş ve entrika kuralları
type: project
originSessionId: 4cda9ea1-5a29-4338-ba08-1fc41fceb188
---
## Temel Kural: Tek Lorda Bağlılık
Oyuncu 20 yaşında BİR lorda biat eder. chosenLord = oyuncunun sahibi.
Diğer 6 lord dünya NPC'sidir: ölebilir, savaşabilir, ittifak kurabilir, yıkılabilir.

## NPC & Lord Kalıcılığı
- Lord öldüğünde: deadLords.add(faction) → o lorda ait TÜM olaylar havuzdan SİLİNİR
- Lord'un toprakları fethedilirse: setsFlag: '[lord]_toprak_fethedildi'
- Fethedilen lordun OĞLu/mirasçısı varsa: setsFlag: '[lord]_mirasci_var' → intikam zinciri açılır
- NPC'ler: npcHayatta[isim] = false ile takip

## Flag İsimlendirme Standardı
- Zincir: 'chain_[ad]'
- Lord durumu: '[lord]_olu', '[lord]_esir', '[lord]_mirasci_var', '[lord]_toprak_fethedildi'
- İlişki: '[lord]_borclu', '[lord]_dusmanı', '[lord]_ittifak', '[lord]_soguk'
- Aile: 'evli', 'gizli_evlat', 'add_wife', 'add_child', 'ogul_orduda', 'ogul_lorda_verildi'
- Dünya: 'kuzey_liderlik_bosluğu', 'ic_savas_basladi', 'ittifak_[lordA]_[lordB]'
- Siyasi: 'lord_seni_izliyor', 'lord_aktif_gozetim', 'lordsuz_kaldı', 'naip_komutan'
- Strateji: 'gizli_koz_1', 'cift_ajan_denklemi', 'ic_kostebeği_var'

## Olay Kontrol Matrisi
Her olayda:
  requiresChosenLord   → sadece bu lorda bağlıysa gelir
  forbiddenChosenLord  → bu lorda bağlıysa GELMEZ
  requiresDeadLord     → bu lord ölmüşse tetiklenir
  requiresAliveLord    → bu lord hayattaysa tetiklenir
  requiresFlag / forbiddenFlag → flag kontrolü

## Yaşayan Dünya Mekaniği
- Her 3 olayda bir arka plan "dünya turu"
- Lordlar birbirleriyle savaşabilir, ittifak kurabilir
- Savaş sonucu: guc değerleri + random → yenilen lord saglik kaybeder → ölüm riski
- Oyuncuya bildirim gelir, bazısında müdahale seçeneği (1 tur penceresi)

## Yazılmış Senaryo Grupları (TÜMÜ)

### FAZ 1 (20-30):
- Haraç Seferi zinciri (kale kapısı, salon, kral dönüş)
- Ticaret Yolu Koruma + gece baskın
- Atlı Turnuva (at/mızrak seçimi, 3 raunt)
- Kızıl Şafak Casusunu Yakalamak (ic_kostebeği_var açar)
- Orduda Hastalık Salgını (kuyu_zehirlendi)
- Osmaniye'den Yardım Mesajı
- Gönülçelen Ahmet'in Teklifi (çifte ajan yolu)
- Kış Seferi + Asker İsyanı zinciri
- Musakkaan'ın Saldırısı (provokasyon_var açar)
- Kankusturan Emir'in Topraklarından Geçiş
- Yiğit Kral Katili'nin Gözlemcisi
- Lord'a Özel Görev (7 lord × farklı içerik)
- Lordun Yaralanması
- Lordun Düşmana Düşmesi + fidye/kurtarma
- Lordsuz Kalma Zinciri (yeni lord seç / bağımsız / naip)
- Savaş: Öncü Kol / Sol Kanat / Lord Koruma zinciri
- Esaret: Lord tipine göre (Musakkaan/Ahmet/Emir farklı)

### FAZ 2 (30-40):
- Evlenme (3 yolak: turnuva/haraç/random)
- Çocuk Doğumu ve Doğurganlık Sistemi
- Kral Hasta ve Taht Krizi zinciri (ölüm yatağı, haber saklama)
- Saraydaki Zehir zinciri (Bedr olayı)
- Büyük Divanda Temsil
- Divan'da Yargılanma
- Kızıl Şafak Sınırda
- Gönülçelen Ahmet'in Düğünü
- Demir Yürek Osmaniye'nin Kızı (evlilik teklifi)
- Lord Senden Kuşkulanıyor
- Lordun Töreni (7 lord × farklı içerik)
- Lordun Kızı / Eş Kaynağına Göre Kriz
- Oğlun Lorda Verilmesi
- Çocuğun Lordun Dikkatini Çekmesi
- Eşin Öldü olayı

### FAZ 3 (40-50):
- Çocuklar Arası Rekabet + Zehir Şüphesi
- Oğlun Askere Katılması
- Lordun Soyağacını Sorması
- Son Görev (lord'a özel 7 versiyon)
- Geçmişteki Yalan Ortaya Çıktı
- Torun Beklentisi
- Yaşlı Düşmanı Affetmek
- Eşin Sadakatsizliği

### Dünya Olayları (arka plan):
- Kızıl Şafak Uğur Batıda Savaşıyor
- Kankusturan Emir Toprak Aldı
- Gönülçelen Ahmet'in Diplomatik Zaferi
- Demir Yürek Osmaniye Dağlarda Mahsur
- Musakkaan'ın Büyük Seferi
- Lord Ölüm Bildirimleri (her lord için farklı)
- İki Lord Savaşı (güç hesabı sistemi)

### ENEKLENMESİ GEREKEN (sonraki oturum):
- Krallıklar arası tam savaş zincirleri (ittifak, yıkılış, mirasçı isyanı)
- Fethedilen toprak yönetimi
- Mirasçı intikam zincirleri
- Lord'la Beraber Sefere Gitme
- Lord'un Test Görevi zincirleri
- İttifak Müzakeresi Olayları
- Kıtanın Yeniden Şekillenmesi (kim kimi fethetti haritası)
