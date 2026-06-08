import 'dart:math';
import 'dunya_kosulu.dart';

/// [Choice] sınıfı, oyuncunun olaylarda (event) karşılaştığı bir seçeneği (şıkkı) temsil eder.
/// Bu sınıf sayesinde her seçeneğin stat gereksinimleri, vereceği ödül/cezalar,
/// dünya motoruna (WorldEngine) olan etkileri ve ölüm sebepleri nesneleştirilir (OOP).
class Choice {
  final List<String> textVariations;
  final Map<String, int> statEffects;
  final String statLabel;
  final String? setsFlag;       // seçimden sonra bu flag aktif edilir (chain_ ile başlarsa aktif zincir de değişir)
  final String? setsFlag2;      // ikinci yardımcı flag (chain_ mantığı uygulanmaz)
  final String? clearsFlag;     // seçimden sonra bu flag temizlenir
  final int prestigeEffect;    // prestige değişimi
  final int goldEffect;
  final int tensionEffect;

  final Map<String, int>? reqStats; // Minimum stat gereksinimleri (örn: {'kurnazlik': 4})
  final Map<String, int>? maxStats; // Maksimum stat sınırı (örn: {'yigitlik': 6} -> yiğitlik 7 ise seçemez)
  final int minPrestige; // Şıkkı seçmek için gereken minimum prestij
  final int minGold;     // Şıkkı seçmek için gereken minimum altın
  final String? outcomeText; // Seçim sonrası gösterilecek hikaye/sonuç metni
  final String? deathReason; // Ölüm sebebi (infaz, giyotin vb.)
  
  final double? successChance;
  final String? failOutcomeText;
  final String? failDeathReason;
  final String? failSetsFlag;
  final List<WorldEffect> worldEffects; // Engine faksiyon statlarına doğrudan etki

  const Choice({
    required this.textVariations,
    required this.statEffects,
    required this.statLabel,
    this.setsFlag,
    this.setsFlag2,
    this.clearsFlag,
    this.prestigeEffect = 0,
    this.goldEffect = 0,
    this.tensionEffect = 0,
    this.reqStats,
    this.maxStats,
    this.minPrestige = 0,
    this.minGold     = 0,
    this.outcomeText,
    this.deathReason,
    this.successChance,
    this.failOutcomeText,
    this.failDeathReason,
    this.failSetsFlag,
    this.worldEffects = const [],
  });

  String randomText() =>
      textVariations[Random().nextInt(textVariations.length)];
}
