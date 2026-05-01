import 'lord_faction.dart';

enum GamePhase { prefinale, finale, phase1, phase2, phase3 }

class GameFlags {
  LordFaction? chosenLord;
  GamePhase phase = GamePhase.prefinale;
  int prestige = 0;

  final Set<String> _flags = {};

  void set(String flag) => _flags.add(flag);
  bool has(String flag) => _flags.contains(flag);
  void clear(String flag) => _flags.remove(flag);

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
