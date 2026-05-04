import 'package:flutter_riverpod/flutter_riverpod.dart';

enum GameUIState { eventActive, battling, showOutcome, finale }

class GameUIStateNotifier extends Notifier<GameUIState> {
  @override
  GameUIState build() => GameUIState.eventActive;

  void set(GameUIState newState) => state = newState;
}

final gameUiStateProvider =
    NotifierProvider<GameUIStateNotifier, GameUIState>(GameUIStateNotifier.new);
