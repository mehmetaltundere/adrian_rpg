import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../oyun/oyun_yoneticisi.dart';
import '../modeller/aile.dart';
import '../modeller/lord_hanedanligi.dart';
import 'oyun_yoneticisi_saglaticisi.dart';

/// GameManager.player + GameManager.flags'in immutable snapshot'ı.
/// UI bu sınıfı okur; GameManager.processChoice() çağrıldıktan sonra refresh() ile güncellenir.
class PlayerState {
  final int age;
  final int prestige;
  final int gold;
  final String rutbe;
  final Map<String, int> stats;     // rawStats — key: 'guc', 'kurnazlik', ...
  final String? activeChain;
  final LordFaction? chosenLord;
  final List<Wife> wives;
  final List<Child> children;
  final bool isDead;
  final String? deathReason;

  const PlayerState({
    required this.age,
    required this.prestige,
    required this.gold,
    required this.rutbe,
    required this.stats,
    required this.wives,
    required this.children,
    this.activeChain,
    this.chosenLord,
    this.isDead = false,
    this.deathReason,
  });

  factory PlayerState.from(GameManager gm) => PlayerState(
        age:         gm.player.age,
        prestige:    gm.flags.prestige,
        gold:        gm.flags.gold,
        rutbe:       gm.player.rutbe,
        stats:       Map.from(gm.player.rawStats),
        activeChain: gm.flags.activeChain,
        chosenLord:  gm.flags.chosenLord,
        wives:       List.from(gm.flags.wives),
        children:    List.from(gm.flags.children),
        isDead:      gm.flags.isDead,
        deathReason: gm.flags.deathReason,
      );
}

class PlayerNotifier extends Notifier<PlayerState> {
  GameManager get _gm => ref.read(gameManagerProvider);

  @override
  PlayerState build() => PlayerState.from(_gm);

  /// GameManager.processChoice() çalıştıktan sonra snapshot'ı güncelle.
  void refresh() => state = PlayerState.from(_gm);
}

final playerProvider = NotifierProvider<PlayerNotifier, PlayerState>(PlayerNotifier.new);
