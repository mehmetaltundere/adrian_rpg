# ADRIAN RPG — PROJE DURUMU (Handoff Dosyası)
# Son güncelleme: 2026-05-01

---

## ✅ TAMAMLANAN (Çalışıyor)

- [x] Temel oyun motoru: GameManager, Player, Event, Choice modelleri
- [x] 11 pre-20 yaş sorusu (yaş 7,9,11,13,15,16,17,18,18,19,20)
- [x] Typewriter efekti, seçim animasyonu, fade geçiş
- [x] Orta çağ teması: Cinzel + Crimson Text fontları, parşömen renk paleti
- [x] Google Fonts paketi eklendi
- [x] Player importu düzeltildi (build hatası giderildi)
- [x] Köşe süsleri (CustomPainter), altın parıltı animasyonu
- [x] result_screen.dart: lord mühür animasyonu, reveal efekti

---

## 🔴 YAPILMADI — ÖNCELİK SIRASI

### P1 — CORE MİMARİ (Önce bunlar)

**1. Lord Faction Sistemi**
- Dosya: `lib/models/lord_faction.dart` [YENİ]
- LordFaction enum: musakkaan, kizilSafakUgur, demirYurekOsmaniye, gonulcelenAhmet, deliMehmet, yigitKralKatili, kankusturanEmir
- Her lordun eşleşen stat'ları:
  - Musakkaan: {guc, vahset}
  - Kızıl Şafak Uğur: {liderlik, sadakat}
  - Demir Yürek Osmaniye: {dayaniklilik, onur}
  - Gönülçelen Ahmet: {politik, ikna, kurnazlik}
  - Deli Mehmet: {yigitlik, kaos}
  - Yiğit Kral Katili: {liderlik, zalimlik}
  - Kankusturan Emir: {acimasizlik, hirs}

**2. Flag Sistemi**
- Dosya: `lib/models/game_flags.dart` [YENİ]
- `Set<String> activeFlags` — oyuncu seçimlerinden set edilen flag'ler
- `LordFaction? chosenLord` — 20 yaşında seçilen lord
- `GamePhase phase` — enum: prefinale, phase1(20-25), phase2(25-33), phase3(33-40)
- `int prestige` — itibar puanı
- Chainable quest flag'leri: basdanismanOldu, basdanismanKukla, kralaIhanetBasladi

**3. Event Modeli Güncelleme**
- Dosya: `lib/models/event.dart` [MODIFY]
- Eklenecek: `String id`, `LordFaction? lordOnly`, `String? requiresFlag`, `String? excludesFlag`, `int priority`

**4. Choice Modeli Güncelleme**
- Dosya: `lib/models/choice.dart` [MODIFY]  
- Eklenecek: `String? setsFlag` — seçimden sonra set edilecek flag

**5. GameManager Yeniden Yazımı**
- Dosya: `lib/game/game_manager.dart` [REWRITE]
- Pre-finale: 10 soruyu al, yaşları RANDOM ata (7-19 arası slot'lar karıştırılır)
  - Her oyun başladığında aynı sorular farklı yaşlarda gelir
- 20 yaşı: HEP AYNI — "Kader Arenası" finali + lord seçimi
- Post-finale: `chosenLord` + `activeFlags`'e göre havuzu filtrele
- Phase sistemi: playerAge'e göre otomatik phase değişimi
- Lord matching: player'ın top 2 stat'ı → eşleşen lordları döndür

**6. Pre-finale Veri Yeniden Yapılandırma**
- Dosya: `lib/data/pre_finale_events.dart` [YENİ - events_data.dart'ı replace eder]
- Her event'e `id` ekle, `priority` ekle
- `events_data.dart` → silinecek

**7. Post-finale Soru Havuzu**
- Dosya: `lib/data/post_finale_events.dart` [YENİ]
- Her lord için 10+ soru (70+ toplam)
- Chainable quest'ler: bayrak sistemi ile bağlı olaylar
- Faz filtrelemesi: phase1/phase2/phase3 gereksinimleri

---

### P2 — FİNALE EKRANI (Lord Seçimi)

**`lib/screens/finale_screen.dart` [YENİ]**
- Player top 2 stat hesaplanır → eşleşen 2-3 lord elçisi seçilir
- Her lord elçisi kendi karakterine uygun konuşur (kullanıcının yazdığı gibi)
- Oyuncu lord seçer → `flags.chosenLord = lord`
- Geçiş animasyonu → post-20 oyun başlar
- 20 yaş sahnesi: Arena müsabakası bitti, elçiler geldi — HİÇBİR OYUNDA DEĞİŞMEZ

Lord elçi konuşma örneği (kullanıcının yazdığı metinden):
```
Kızıl Şafak Uğur (Liderlik sebebiyle): 
"Uğur Lordumuz, arenadaki o amansız savaşta insanları nasıl 
peşinden sürüklediğini izledi. Doğunun sarsılmaz kılıcı ol!"

Deli Mehmet (Kaos sebebiyle):
"Hahahaha! Ben arenada senin gözlerindeki o saf kaosu gördüm! 
Gel ve bu kıtayı bizimle birlikte ateşe ver!"
```

---

### P3 — UI DEĞİŞİKLİKLERİ

**Stat Çubuğu → Tek Yatay Satır**
- Dosya: `lib/screens/game_screen.dart` [MODIFY]
- Expandable grid KALDIRILACAK
- Yerine: HUD'da daima görünen yatay scroll'lu tek satır
- Format: `Güç ▓▓▓░░3 · Yiğitlik ▓▓░░░2 · Liderlik ▓░░░░1 ...`
- SingleChildScrollView(Axis.horizontal) içinde Row

**Can Barı ve Karakter Silüeti Kaldırılacak**
- HUD'dan can göstergesi silinecek
- Sadece yaş + rütbe + stat satırı kalacak

**Savaş/Geçiş Animasyonu**
- Seçim yapıldığında: ekran kararır → ortada kılıç çarpışması → yeni sahne
- CustomPainter ile iki kılıç çizgisi + kıvılcım parçacıkları
- Toplam süre: ~1.2 saniye
- Implementasyon: `BattleFlashOverlay` widget, OverlayEntry ile fullscreen

**Parşömen Doku (Gerçek Hissiyat)**
- Arka plan: CustomPainter ile çizgiler/leke efekti
- Mevcut gradient renkleri yeterli ama doku yok

---

### P4 — ZİNCİRLEME QUEST SİSTEMİ (Öncelikli İçerikler)

**Örnek 1: Baskın Zinciri** (users yazdı)
```
event_baskin_ana (phase1, tüm lordlar):
  A: Savaş → flag: 'baskin_savasti'
  B: Kaç → flag: 'baskin_kacti'

event_baskin_kacti_sonuc (requiresFlag: 'baskin_kacti'):
  A: Krala yalan söyle → flag: 'krala_yalan_soyledi'
  B: Yardım çağır

event_baskin_savasti_sonuc (requiresFlag: 'baskin_savasti'):
  A: Savaşa devam
  B: İzin iste
  → Kaybedersen: esir düşme / idam sahnesi
```

**Örnek 2: Saraydaki Kuzgun** (users yazdı)
```
event_kuzgun_aşama1 (prestige > 60, requiresFlag: none):
  A: Silahsız git → flag: 'kuzgun_silahsiz'
  B: Asker gizle → flag: 'kuzgun_hazirlikli'

event_kuzgun_aşama2_A (requiresFlag: 'kuzgun_silahsiz')
event_kuzgun_aşama2_B (requiresFlag: 'kuzgun_hazirlikli')
event_kuzgun_aşama3 (requiresFlag: 'kuzgun_pusu_gecildi')

Seçim 1 → basdanismanOldu=true → bazı future eventler elenir
Seçim 3 → basdanismanKukla=true → yeni dark eventler havuza eklenir
```

**Örnek 3: Sahte Peygamber** (users yazdı)  
**Örnek 4: Kankusturan Özel: Korkunun Bedeli** (users yazdı)  
**Örnek 5: Turnuva Sistemi** (at, mızrak seçimi; kazanma = prestige+para)  
**Örnek 6: Haraç Görevi** (diplomatik görev, gerilim puanı, karşı lord sahnesi)

---

### P5 — FAZ SİSTEMİ

```
Faz 1 (20-25 Yaş):  Askeri görevler, basit sınır işleri, ilk savaşlar
Faz 2 (25-33 Yaş):  Politik krizler, büyük savaşlar, lord şüphesi, darbe ihtimali
Faz 3 (33-40 Yaş):  Kral olma veya yok olma
  - Kral olduysan: krallık yönetimi, işgal savunması
  - Olmadıysa: Büyük Kıta Savaşı final soruları
```

---

## 📁 MEVCUT DOSYA YAPISI

```
lib/
├── data/
│   └── events_data.dart          ← silinecek, pre_finale_events.dart ile replace
├── models/
│   ├── choice.dart               ← güncellenecek (setsFlag ekle)
│   ├── event.dart                ← güncellenecek (id, lordOnly, flags ekle)
│   └── player.dart               ← güncellenecek (prestige ekle)
├── game/
│   └── game_manager.dart         ← tamamen yeniden yazılacak
└── screens/
    ├── intro_screen.dart         ✅ orta çağ teması uygulandı
    ├── game_screen.dart          ← stat satırı + battle anim gerekiyor
    ├── result_screen.dart        ✅ lord mühür animasyonu var
    └── [finale_screen.dart]      ← YENİ OLUŞTURULACAK
```

## 📦 PAKETLER

```yaml
dependencies:
  flutter: sdk: flutter
  google_fonts: ^6.2.1      ← eklendi, çalışıyor
  cupertino_icons: ^1.0.8
```

---

## 🏛️ LORDLARIN TAM TANIMLAMASI

| Lord | Ana Stat 1 | Ana Stat 2 | Ek Stat |
|---|---|---|---|
| Musakkaan | guc | vahset | — |
| Kızıl Şafak Uğur | liderlik | sadakat | — |
| Demir Yürek Osmaniye | dayaniklilik | onur | — |
| Gönülçelen Ahmet | politik | ikna | kurnazlik |
| Deli Mehmet | yigitlik | kaos | — |
| Yiğit Kral Katili | liderlik | zalimlik | — |
| Kankusturan Emir | acimasizlik | hirs | — |

## 🔑 OYUN MENTİĞİ KURALLARI

1. Pre-20: Her oyunda aynı 10 soru ama triggerAge'leri karışık
2. Yaş 20 finali: HİÇBİR ZAMAN DEĞİŞMEZ — arena + elçi sahnesi
3. Lord seçimi: Player'ın TOP 2 stat'ına eşleşen lordlar gelir (en az 1 eşleşme)
4. Post-20: chosenLord + activeFlags → havuz filtrelenir
5. Eşleşen lord yok ise: top 3 stat kullanılır
6. Ölüm = oyun biter (result screen)
7. Prestige sistemi: bazı quest'lerin tetiklenmesi için gerekli eşik
