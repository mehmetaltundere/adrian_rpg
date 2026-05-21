import 'dart:math';
import '../modeller/aile.dart';
import '../modeller/lord_hanedanligi.dart';
import 'temel_hanedanlik.dart';
import 'dunya_tetikleyicisi.dart';

class LineageManager {
  static const _erkekIsimleri = ['Aldın', 'Boran', 'Erhan', 'Kael', 'Leo', 'Gideon', 'Valerian'];
  static const _kizIsimleri   = ['Ayça', 'İnci', 'Kıvılcım', 'Leyla', 'Reyhan', 'Şafak'];
  static const _karakterler   = ['savasci', 'diplomat', 'tuccar', 'bilge', 'asi'];

  // Dünya motorunun her turunda tüm canlı faksiyonlar için çalışır
  void tick(List<BaseFaction> factions, int currentYear, List<String> log, Random rng,
      {List<String>? newsQueue, List<WorldTrigger>? triggers}) {
    for (final f in factions) {
      if (!f.isAlive) continue;
      _growChildren(f.lineage, currentYear);
      _attemptBirth(f, currentYear, log, rng);
      _checkSuccession(f, currentYear, log, rng, newsQueue: newsQueue, triggers: triggers);
    }
  }

  // Her canlı çocuğun statları karakterine göre büyür (0-18 yaş arası)
  void _growChildren(List<Child> lineage, int currentYear) {
    for (final c in lineage) {
      if (!c.hayatta) continue;
      final yas = currentYear - c.dogumYili;
      if (yas > 0 && yas <= 18) {
        final dominant = _dominantStatFor(c.karakter);
        c.statlar[dominant] = ((c.statlar[dominant] ?? 0) + 1).clamp(0, 100);
        // Her 3 yılda bir ikincil stat da büyür (daha doğal dağılım)
        if (yas % 3 == 0) {
          final secondary = _secondaryStatFor(c.karakter);
          c.statlar[secondary] = ((c.statlar[secondary] ?? 0) + 1).clamp(0, 100);
        }
      }
    }
  }

  String _dominantStatFor(String karakter) {
    switch (karakter) {
      case 'savasci':  return 'guc';
      case 'diplomat': return 'kurnazlik';
      case 'tuccar':   return 'hirs';
      case 'bilge':    return 'politik';
      case 'asi':      return 'kaos';
      default:         return 'dayaniklilik';
    }
  }

  String _secondaryStatFor(String karakter) {
    switch (karakter) {
      case 'savasci':  return 'dayaniklilik';
      case 'diplomat': return 'ikna';
      case 'tuccar':   return 'politik';
      case 'bilge':    return 'kurnazlik';
      case 'asi':      return 'yigitlik';
      default:         return 'onur';
    }
  }

  // Doğurganlık zarı — her eşe her tur bir şans
  void _attemptBirth(BaseFaction f, int currentYear, List<String> log, Random rng) {
    for (final wife in f.wives) {
      if (!wife.hayatta) continue;
      // dogurganlik/4 = %0–25 arası ihtimal
      if (rng.nextInt(100) < wife.dogurganlik ~/ 4) {
        final isErkek = rng.nextBool();
        final isimHavuzu = isErkek ? _erkekIsimleri : _kizIsimleri;
        final cocuk = Child(
          id: '${f.id.name}_${currentYear}_${rng.nextInt(9999)}',
          isim: isimHavuzu[rng.nextInt(isimHavuzu.length)],
          anneId: wife.id,
          dogumYili: currentYear,
          factionId: f.id.name,
          karakter: _karakterler[rng.nextInt(_karakterler.length)],
        );
        f.addToLineage(cocuk);
        log.add('👶 ${f.id.displayName}: ${cocuk.isim} doğdu (${wife.isim}\'den)');
        return; // Bir turda bir faksiyon en fazla 1 doğum
      }
    }
  }

  // Lord yaşlanır; sağlık sıfırlanırsa mirasçı devralır
  void _checkSuccession(BaseFaction f, int currentYear, List<String> log, Random rng,
      {List<String>? newsQueue, List<WorldTrigger>? triggers}) {
    f.ageLord(rng);

    if (f.lordHealth > 0) return;

    final heir = f.heir;
    if (heir != null) {
      // Mirasçı var — hanedanlık devam eder, geçiş sancısı var
      f.lordHealth = 80;
      f.militaryPower -= 20; // Geçiş kargaşası
      final isyanVar = (heir.statlar['hirs'] ?? 0) > 60;
      if (isyanVar) {
        heir.isyanRiski = true;
        log.add('⚡ ${f.id.displayName}: ${heir.isim} isyan riskiyle tahta geçti!');
      } else {
        log.add('👑 ${f.id.displayName}: ${heir.isim} yeni lord olarak göreve başladı.');
      }
    } else {
      // Mirasçı yok — hanedanlık çöküyor
      f.isAlive = false;
      final msg = '💀 ${f.id.displayName}: Mirasçısız kaldı, hanedan yıkıldı!';
      log.add(msg);
      newsQueue?.add(msg);
      triggers?.add(WorldTrigger(type: 'lord_killed', primary: f.id));
    }
  }
}
