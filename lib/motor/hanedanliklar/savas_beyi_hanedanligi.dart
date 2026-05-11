import 'dart:math';
import '../../modeller/lord_hanedanligi.dart';
import '../temel_hanedanlik.dart';

// Musakkaan — Agresif, güçlü olduğunda savaş açar, zayıfta sulh ister
class WarlordFaction extends BaseFaction {
  WarlordFaction()
      : super(id: LordFaction.musakkaan, militaryPower: 70, wealth: 80, reputation: 40);

  @override
  void applyPassiveGrowth() {
    wealth += 2;
    militaryPower += 6;
  }

  @override
  DiplomaticAction evaluateDiplomacy(BaseFaction target, Random rng) {
    if (!isAlive || !target.isAlive) return DiplomaticAction.none;
    
    DiplomaticAction action = DiplomaticAction.none;
    if (isAtWar(target.id)) {
      action = militaryPower < 20 ? DiplomaticAction.seekPeace : DiplomaticAction.none;
    } else if (id.neighbors.contains(target.id) &&
        getRelation(target.id) < -10 &&
        militaryPower > target.militaryPower) {
      action = DiplomaticAction.declareWar;
    }
    
    if (action == DiplomaticAction.declareWar) {
      if (!neighbors.contains(target.id) || getRelation(target.id) >= 10) {
        action = DiplomaticAction.none;
      }
    }
    return action;
  }

  @override
  int calculatePower() => (militaryPower * 1.5).round();
}
