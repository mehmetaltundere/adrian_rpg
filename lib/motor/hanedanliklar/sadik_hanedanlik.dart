import 'dart:math';
import '../../modeller/lord_hanedanligi.dart';
import '../temel_hanedanlik.dart';

// Kızıl Şafak Uğur — İttifak arayan, onurlu, barışçıl çözüm tercih eder
class LoyalistFaction extends BaseFaction {
  LoyalistFaction()
      : super(id: LordFaction.kizilSafakUgur, militaryPower: 55, wealth: 90, reputation: 70);

  @override
  void applyPassiveGrowth() {
    wealth += 5;
    militaryPower += 4;
  }

  @override
  DiplomaticAction evaluateDiplomacy(BaseFaction target, Random rng) {
    if (!isAlive || !target.isAlive) return DiplomaticAction.none;
    
    DiplomaticAction action = DiplomaticAction.none;
    if (isAtWar(target.id)) {
      action = getRelation(target.id) > -30 ? DiplomaticAction.seekPeace : DiplomaticAction.none;
    } else if (getRelation(target.id) > 20) {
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
  // Müttefik sayısına göre grup sinerjisi
  int calculatePower() => militaryPower + (reputation ~/ 5);
}
