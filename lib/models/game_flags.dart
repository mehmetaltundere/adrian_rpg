import 'lord_faction.dart';
import 'family.dart';

enum GamePhase {
 prefinale, finale, phase1, phase2, phase3 }

class GameFlags {
  LordFaction? chosenLord;
  GamePhase phase = GamePhase.prefinale;
  int prestige = 0;
  int tension = 0;
  int gold = 0;
  bool isKing = false;
  int wivesCount = 0;

  String? activeChain;
  bool isDead = false;

  final List<Wife> wives = [];
  final List<Child> children = [];
  final Set<LordFaction> deadLords = {};

  final Map<LordFaction, int> lordGuc    = {for (final l in LordFaction.values) l: 50};
  final Map<LordFaction, int> lordSaglik = {for (final l in LordFaction.values) l: 100};

  int aktifZincirAsama = 0;
  String? sessionWifeName;

  final Set<String> _flags = {};

  void set(String flag) => _flags.add(flag);
  bool has(String flag) => _flags.contains(flag);
  void clear(String flag) => _flags.remove(flag);
  void clearAll() {
    _flags.clear();
    wives.clear();
    children.clear();
    deadLords.clear();
    lordGuc.updateAll((_, _) => 50);
    lordSaglik.updateAll((_, _) => 100);
    aktifZincirAsama = 0;
    sessionWifeName = null;
  }

  // Kullanışlı bayraklar — zincir görevler için
  // Baskın zinciri
  bool get baskinSavasti => has('baskin_savasti');
  bool get baskinKacti   => has('baskin_kacti');

  // Saraydaki kuzgun zinciri
  bool get basdanismanOldu   => has('basdanisman_oldu');
  bool get basdanismanKukla  => has('basdanisman_kukla');

  // İhanet zinciri
  bool get kralaIhanetBasladi => has('krala_ihanet_basladi');

  // Turnuva
  bool get turnuvaKazandi => has('turnuva_kazandi');
}
