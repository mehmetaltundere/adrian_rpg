import 'dart:math';
import 'choice.dart';
import 'lord_faction.dart';
import 'game_flags.dart';

class GameEvent {
  final String id;
  final int triggerAge;        // gerçek yaş (GameManager tarafından atanır)
  final int baseAge;           // orijinal yaş slotu (sıralama için)
  final String title;
  final List<String> questionVariations;
  final List<Choice> choices;

  // Filtreleme
  final LordFaction? lordOnly;    // null = tüm lordlar
  final GamePhase? phaseOnly;     // null = herhangi faz
  final String? requiresFlag;     // bu flag set edilmiş olmalı
  final String? excludesFlag;     // bu flag OLMAMALI
  final int priority;             // yüksek = önce gösterilir (zincir devamı için yüksek koy)

  const GameEvent({
    required this.id,
    required this.triggerAge,
    this.baseAge = 0,
    required this.title,
    required this.questionVariations,
    required this.choices,
    this.lordOnly,
    this.phaseOnly,
    this.requiresFlag,
    this.excludesFlag,
    this.priority = 0,
  });

  String randomQuestion() =>
      questionVariations[Random().nextInt(questionVariations.length)];
}
