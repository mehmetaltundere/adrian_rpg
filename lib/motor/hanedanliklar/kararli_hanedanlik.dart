import 'dart:math';
import '../../modeller/lord_hanedanligi.dart';
import '../temel_hanedanlik.dart';

// Demir Yürek Osmaniye — Savunma odaklı, ASLA ilk saldırmaz, yıpranmaya direnir
class SteadfastFaction extends BaseFaction {
  SteadfastFaction()
      : super(id: LordFaction.demirYurekOsmaniye, militaryPower: 60, wealth: 85, reputation: 65);

  @override
  void applyPassiveGrowth() {
    wealth += 4;
    militaryPower += 5;
  }

  @override
  DiplomaticAction evaluateDiplomacy(BaseFaction target, Random rng) {
    if (!isAlive || !target.isAlive) return DiplomaticAction.none;
    
    DiplomaticAction action = DiplomaticAction.none;
    if (isAtWar(target.id) && militaryPower < 15) action = DiplomaticAction.seekPeace;
    
    if (action == DiplomaticAction.declareWar) {
      if (!neighbors.contains(target.id) || getRelation(target.id) >= 10) {
        action = DiplomaticAction.none;
      }
    }
    return action;
  }

  @override
  // Savunma bonusu: saldırıya direniş daha yüksek
  int calculatePower() => (militaryPower * 1.25).round();
}
