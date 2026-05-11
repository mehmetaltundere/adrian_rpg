import 'dart:math';
import '../../modeller/lord_hanedanligi.dart';
import '../temel_hanedanlik.dart';

// Kankusturan Emir — Haraç avcısı. Sadece komşulardan haraç talep eder; reddederlerse savaş.
class TyrantFaction extends BaseFaction {
  TyrantFaction()
      : super(id: LordFaction.kankusturanEmir, militaryPower: 65, wealth: 110, reputation: 25);

  @override
  void applyPassiveGrowth() {
    wealth += 7;
    militaryPower += 3;
  }

  @override
  DiplomaticAction evaluateDiplomacy(BaseFaction target, Random rng) {
    if (!isAlive || !target.isAlive) return DiplomaticAction.none;
    
    DiplomaticAction action = DiplomaticAction.none;
    if (isAtWar(target.id)) {
      action = militaryPower < 20 ? DiplomaticAction.seekPeace : DiplomaticAction.none;
    } else if (id.neighbors.contains(target.id) && militaryPower > target.militaryPower + 10) {
      // Haraç zaten alınıyorsa tekrar talep etme
      action = tributeVassals.containsKey(target.id)
          ? DiplomaticAction.none
          : DiplomaticAction.demandTribute;
    }
    
    if (action == DiplomaticAction.declareWar) {
      if (!neighbors.contains(target.id) || getRelation(target.id) >= 10) {
        action = DiplomaticAction.none;
      }
    }
    return action;
  }

  @override
  // Haraç gelirleri askeri kapasiteyi doğrudan besler
  int calculatePower() => militaryPower + tributeIncome * 2;
}
