import 'dart:math';
import 'choice.dart';
import 'lord_faction.dart';
import 'game_flags.dart';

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
  final int minAge;
  final int maxAge; // 0 = sınırsız

  final int priority;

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
    this.minAge      = 0,
    this.maxAge      = 0,
    this.priority = 0,
  });

  String randomQuestion() =>
      questionVariations[Random().nextInt(questionVariations.length)];
}
