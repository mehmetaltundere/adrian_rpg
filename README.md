# Adrian: Kan ve Taht

Flutter ile geliştirilmiş, **Türkçe metin tabanlı hanedan/strateji RPG'si**. MS 33'te 7 yaşında
bir çocuk olarak başlanır; 20 yaşında bir lorda biat edilir ve verilen seçimlerle savaş alanlarında,
saray entrikalarında ve hanedan kavgalarında yükselinir. Her seçim karakteri, ilişkileri ve
dünyanın kaderini değiştirir.

---

## Oyun Hakkında

- **Yaşam döngüsü:** Karakter 7 yaşında doğar, her olayla yaşlanır (7 → 50+). Yaşlandıkça avatarı
  ve rütbesi değişir, ölüm riski artar.
- **~286 olay:** Faz tabanlı, zincirleme senaryolar. Aynı olay farklı lordlara biat etmiş
  oyunculara farklı sonuçlar verir.
- **Tek lorda biat:** 20 yaşında 7 lorddan birini seçersin (`chosenLord`). Geri kalan 6 lord
  dünyanın NPC'si olur: ölebilir, savaşabilir, ittifak kurabilir, yıkılabilir.
- **Yaşayan dünya:** Arka planda lordlar birbiriyle savaşır, ittifak kurar, haraç toplar. Dünya
  gerilimi (`worldTension`) yükselir; bazı olaylara müdahale edebilirsin.
- **Soy ağacı ve miras:** Evlenir, çocuk sahibi olursun. En yüksek statlı canlı çocuğun mirasçın olur.

---

## Özellikler

- **7 lord hanedanı**, her biri kendine özgü yapay zekâ davranışına sahip
- Faz tabanlı (Faz 1–3 + final öncesi/sonrası) zincirleme senaryolar
- Evlilik, çocuk, doğurganlık ve miras sistemi
- Otomatik kayıt / yükleme (`shared_preferences`)
- Arka plan müziği, ses efektleri ve ölüm sahnesi videosu
- Yaşa göre değişen avatarlar (genç / yetişkin / yaşlı)
- Soy ağacı, ilişkiler, dünya durumu ve krallık detay ekranları

---

## Lord Hanedanları

Her lord, dünya motorunda farklı bir OOP sınıfı tarafından temsil edilir. Sınıfların yapay zekâsı
(diplomasi, güç hesabı, pasif büyüme) birbirinden bağımsızdır; bu, **polimorfizmin** çekirdeğidir.

| Lord | Motto | Öne Çıkan Yön | OOP Sınıfı (dosya) |
|---|---|---|---|
| **Musakkaan** | *"Başarımız İştahımızdan."* | Güç & vahşet | `WarlordFaction` (`savas_beyi_hanedanligi.dart`) |
| **Kızıl Şafak Uğur** | *"Hep Beraber Tek Ruh."* | Liderlik & sadakat | `LoyalistFaction` (`sadik_hanedanlik.dart`) |
| **Demir Yürek Osmaniye** | *"Kanımızla ve Çeliğimizle Buradayız."* | Dayanıklılık & onur | `SteadfastFaction` (`kararli_hanedanlik.dart`) |
| **Gönülçelen Ahmet** | *"Kaleler kılıçla, gönüller bakışlarla düşer."* | Politika & ikna | `DiplomaticFaction` (`diplomatik_hanedanlik.dart`) |
| **Deli Mehmet** | *"Tek Deli, Bin Ölü."* | Kaos & yiğitlik | `MadFaction` (`deli_hanedanlik.dart`) |
| **Yiğit Kral Katili** | *"Güçlü Olan Hak Eder."* | Entrika & zalimlik | `SinisterFaction` (`sinsi_hanedanlik.dart`) |
| **Kankusturan Emir** | *"Merhamet, Zayıfların Bahanesidir."* | Acımasızlık & hırs | `TyrantFaction` (`zalim_hanedanlik.dart`) |

---

## Proje Yapısı

```
lib/
├── main.dart              # Uygulama girişi, tema (altın #C9A84C), açılış ekranı
├── modeller/              # Veri sınıfları
│   ├── oyuncu.dart        #   Player — statlar, yaş, rütbe, avatar
│   ├── olay.dart          #   GameEvent — olay tanımı ve tetikleme koşulları
│   ├── secim.dart         #   Choice — seçim ve etkileri
│   ├── lord_hanedanligi.dart  # LordFaction enum + isim/motto/komşuluk
│   ├── aile.dart          #   Wife / Child — soy ağacı
│   └── oyun_bayraklari.dart   # GameFlags — oyun durumu bayrakları
├── motor/                 # Dünya simülasyonu (OOP çekirdeği)
│   ├── temel_hanedanlik.dart  # BaseFaction (soyut taban sınıf)
│   ├── zamanlanabilir.dart    # ITickable (arayüz)
│   ├── hanedanliklar/         # 7 hanedan alt sınıfı
│   ├── dunya_motoru.dart      # WorldEngine — savaş/ittifak/haraç döngüsü
│   └── soy_yoneticisi.dart    # LineageManager — yaşlanma ve miras
├── oyun/
│   └── oyun_yoneticisi.dart   # GameManager — oyun akışı, olay seçimi, zaman
├── saglaticilar/          # Riverpod provider'ları (durum yönetimi)
├── servisler/             # Kayıt/yükleme, ses, YAML ayrıştırma
├── veriler/               # Faz bazlı olay tanımları (~286 GameEvent)
└── ekranlar/              # 11 ekran (giriş, karakter yaratma, oyun, soy ağacı…)
```

---

## OOP Kavramları

Proje, nesne yönelimli programlamanın temel ilkelerini somut olarak uygular:

### Soyutlama (Abstraction)
`BaseFaction`, tüm hanedanların ortak iskeletini tanımlayan **soyut bir sınıftır**. Alt sınıfların
doldurması zorunlu olan soyut metotlar içerir:

```dart
// lib/motor/temel_hanedanlik.dart
abstract class BaseFaction implements ITickable {
  // Polimorfik AI metotları — alt sınıflar override eder
  DiplomaticAction evaluateDiplomacy(BaseFaction target, Random rng);
  int calculatePower();
  void applyPassiveGrowth();
}
```

### Arayüz (Interface)
`ITickable` arayüzü (`lib/motor/zamanlanabilir.dart`), her tur otomatik çalışan `advanceTick()`
sözleşmesini tanımlar. Hem `BaseFaction` hem de `WorldEngine` bu arayüzü `implements` eder.

### Kalıtım (Inheritance)
7 hanedan sınıfının tamamı `BaseFaction`'ı genişletir:

```dart
class TyrantFaction extends BaseFaction { ... }   // zalim_hanedanlik.dart
```

### Polimorfizm (Polymorphism)
Her alt sınıf ortak metotları kendi karakterine göre farklı uygular. Örneğin Kankusturan Emir'in
haraç geliri askeri gücünü doğrudan besler:

```dart
// TyrantFaction
@override
int calculatePower() => militaryPower + tributeIncome * 2;
```

### Kapsülleme (Encapsulation)
Alanlar `private` tutulur; değerler setter'larda `clamp` ile sınırlanır, koleksiyonlar salt-okunur
getter'larla dışarı verilir:

```dart
int _militaryPower;
int get militaryPower => _militaryPower;
set militaryPower(int v) => _militaryPower = v.clamp(0, 100);
List<Child> get lineage => List.unmodifiable(_lineage);
```

---

## Kullanılan Teknolojiler

- **Flutter / Dart** (SDK `^3.11.0`)
- **flutter_riverpod** — durum yönetimi
- **audioplayers** — müzik ve ses efektleri
- **video_player** — ölüm sahnesi videosu
- **shared_preferences** — kayıt/yükleme
- **uuid** — benzersiz kimlikler (çocuklar, eşler)
- **yaml** — olay verisi ayrıştırma
- **google_fonts** — tipografi

---

## Kurulum ve Çalıştırma

```bash
# Bağımlılıkları indir
flutter pub get

# Uygulamayı çalıştır
flutter run
```

> Proje **Windows masaüstü** hedefi olarak geliştirildi; masaüstünde çalıştırmak için `windows/`
> klasörü gereklidir.

---

## Proje Bilgisi

Bu proje, **Nesne Yönelimli Programlama (OOP) dersi ödevi** kapsamında Flutter/Dart ile
geliştirilmiştir. Soyutlama, kalıtım, polimorfizm, kapsülleme ve arayüz kavramlarının bir oyun
mekaniği içinde uygulanmasını örneklemektedir.
