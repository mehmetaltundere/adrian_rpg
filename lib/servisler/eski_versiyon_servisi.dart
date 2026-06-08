import '../modeller/oyuncu.dart';
import '../modeller/oyun_bayraklari.dart';
import '../modeller/aile.dart';

/// [LegacyService] (Miras/Kalıtım Servisi) sınıfı, oyundaki kalıtım hesaplamalarını yapar.
/// Oyuncunun bıraktığı miras puanını (Score) ve çocukların genetik statlarını hesaplar.
class LegacyService {
  /// Bir çocuğun statlarını hesaplar (Miras Sistemi)
  /// child.stat = mother.stat * 0.4 + player.stat * 0.35 + random(25%)
  static Map<String, int> calculateChildStats({
    required Player player,
    required Wife mother,
    required double randomFactor, // 0.0 - 0.25
  }) {
    final stats = <String, int>{};
    
    for (var key in player.statMap.keys) {
      final playerStat = player.statMap[key] ?? 0;
      final motherStat = _getMotherStat(mother, key);
      
      double base = (motherStat * 0.4) + (playerStat * 0.35);
      int bonus = (randomFactor * 100).round();
      
      stats[key] = (base + bonus).round();
    }
    
    return stats;
  }

  static int _getMotherStat(Wife mother, String statKey) {
    if (statKey == 'kurnazlik' || statKey == 'politik' || statKey == 'ikna') return mother.zeka;
    if (statKey == 'hirs' || statKey == 'zalimlik') return mother.hirs;
    return 40; // Ortalama
  }

  /// Toplam Sülale Puanını hesaplar
  static int calculateLegacyScore(Player player, GameFlags flags) {
    int score = 0;
    
    // Prestij ve Altın etkisi
    score += (flags.prestige * 2);
    score += (flags.gold ~/ 100);
    
    // Yaş etkisi
    score += (player.age * 5);
    
    // Aile etkisi
    score += (flags.wives.length * 50);
    score += (flags.children.length * 100);
    
    // Lord durumu
    if (flags.isKing) score += 500;
    
    return score;
  }
}
