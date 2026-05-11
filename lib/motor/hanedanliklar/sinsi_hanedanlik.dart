import 'dart:math';
import '../../modeller/lord_hanedanligi.dart';
import '../temel_hanedanlik.dart';

// Yiğit Kral Katili — Stratejik ihanet. Zayıflara ittifak teklif eder, güçlenince sırtından vurur.
class SinisterFaction extends BaseFaction {
  SinisterFaction()
      : super(id: LordFaction.yigitKralKatili, militaryPower: 55, wealth: 100, reputation: 35);

  @override
  void applyPassiveGrowth() {
    wealth += 6;
    militaryPower += 2;
  }

  @override
  DiplomaticAction evaluateDiplomacy(BaseFaction target, Random rng) {
    if (!isAlive || !target.isAlive) return DiplomaticAction.none;
    
    DiplomaticAction action = DiplomaticAction.none;
    if (isAtWar(target.id)) {
      action = militaryPower > target.militaryPower + 20
          ? DiplomaticAction.none
          : DiplomaticAction.seekPeace;
    } else if (getRelation(target.id) > 25 &&
        id.neighbors.contains(target.id) &&
        target.militaryPower < militaryPower) {
      if (rng.nextInt(100) < 40) action = DiplomaticAction.declareWar;
    } else if (target.militaryPower < 30) {
      action = DiplomaticAction.imposeSanction;
    } else if (getRelation(target.id) < 10) {
      action = DiplomaticAction.offerAlliance;
    }
    
    if (action == DiplomaticAction.declareWar) {
      if (!neighbors.contains(target.id) || getRelation(target.id) >= 10) {
        action = DiplomaticAction.none;
      }
    }
    return action;
  }

  @override
  int calculatePower() => (militaryPower * 1.1 + reputation * 0.3).round();
}
