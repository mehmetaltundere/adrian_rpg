import 'dart:math';
import '../../modeller/lord_hanedanligi.dart';
import '../temel_hanedanlik.dart';

// Gönülçelen Ahmet — Haraç + Ambargo tercih eder, savaştan kaçınır, zenginliği güç olarak kullanır
class DiplomaticFaction extends BaseFaction {
  DiplomaticFaction()
      : super(id: LordFaction.gonulcelenAhmet, militaryPower: 45, wealth: 150, reputation: 75);

  @override
  void applyPassiveGrowth() {
    wealth += 10;
    militaryPower += 1;
  }

  @override
  DiplomaticAction evaluateDiplomacy(BaseFaction target, Random rng) {
    if (!isAlive || !target.isAlive) return DiplomaticAction.none;
    DiplomaticAction action = DiplomaticAction.none;
    if (isAtWar(target.id) && rng.nextInt(100) < 25) action = DiplomaticAction.seekPeace;
    else if (militaryPower - target.militaryPower > 20) action = DiplomaticAction.demandTribute;
    else if (getRelation(target.id) > 15) action = DiplomaticAction.offerAlliance;
    else if (getRelation(target.id) < -30) action = DiplomaticAction.imposeSanction;
    
    if (action == DiplomaticAction.declareWar) {
      if (!neighbors.contains(target.id) || getRelation(target.id) >= 10) {
        action = DiplomaticAction.none;
      }
    }
    return action;
  }

  @override
  // Servet de askeri güce katkı sağlar
  int calculatePower() => militaryPower + (wealth ~/ 15);
}
