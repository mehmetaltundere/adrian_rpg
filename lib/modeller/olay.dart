import 'dart:math';
import 'secim.dart';
import 'lord_hanedanligi.dart';
import 'oyun_bayraklari.dart';
import 'dunya_kosulu.dart';

/// Oyunda karşılaşılan hikaye ve kriz olaylarını temsil eden temel sınıf.
/// Olayların gerçekleşme şartlarını (yaş, hanedanlık, gerilim vb.) ve seçeneklerini içerir.
class GameEvent {
  final String id;
  final int triggerAge; 
  final int baseAge;    
  final String title;
  final String? chainTitle; 
  final String? chainGroup; 
  final List<String> questionVariations;
  final List<Choice> choices;

  final LordFaction? lordOnly;
  final LordFaction? forbiddenChosenLord;
  final GamePhase? phaseOnly;

  final String? requiresFlag;
  final String? excludesFlag;

  final List<LordFaction> requiresAliveLords;
  final List<LordFaction> requiresDeadLords;

  final LordFaction? enemyLordForEvent;
  final LordFaction? allyLordForEvent;

  final int minPrestige;
  final int minGold;     // Olayın görünmesi için gereken minimum altın
  final int maxTension;  // Olayın görünmesi için gereken maksimum gerilim (0 = sınırsız)
  final int minAge;
  final int maxAge; // 0 = sınırsız

  final int priority;
  final WorldConditions? worldConditions; // Engine katmanı filtreleme (null = her durumda gelir)

  const GameEvent({
    required this.id,
    required this.triggerAge,
    required this.baseAge,
    required this.title,
    this.chainTitle,
    this.chainGroup,
    required this.questionVariations,
    required this.choices,
    this.lordOnly,
    this.forbiddenChosenLord,
    this.phaseOnly,
    this.requiresFlag,
    this.excludesFlag,
    this.requiresAliveLords = const [],
    this.requiresDeadLords  = const [],
    this.enemyLordForEvent,
    this.allyLordForEvent,
    this.minPrestige = 0,
    this.minGold     = 0,
    this.maxTension  = 0,
    this.minAge      = 0,
    this.maxAge      = 0,
    this.priority = 0,
    this.worldConditions,
  });

  /// Eğer olayda birden fazla metin varyasyonu varsa, onlardan rastgele birisini seçip döndürür.
  String randomQuestion() {
    if (questionVariations.isEmpty) return 'Kader seni bir sınava sürüklüyor...';
    return questionVariations[Random().nextInt(questionVariations.length)];
  }
}
