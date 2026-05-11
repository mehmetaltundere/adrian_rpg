import 'dart:math';
import '../../modeller/lord_hanedanligi.dart';
import '../temel_hanedanlik.dart';

// Deli Mehmet — Tamamen öngörülemez. İlişkisi iyi olsa da %30 ihtimalle savaş ilan eder.
class MadFaction extends BaseFaction {
  int _chaosMod = 0; // Her turda rastgele değişen güç modifikatörü

  MadFaction()
      : super(id: LordFaction.deliMehmet, militaryPower: 60, wealth: 60, reputation: 30);

  @override
  void applyPassiveGrowth() {
    wealth += 3;
    militaryPower += 5;
  }

  @override
  DiplomaticAction evaluateDiplomacy(BaseFaction target, Random rng) {
    if (!isAlive || !target.isAlive) return DiplomaticAction.none;
    
    DiplomaticAction action = DiplomaticAction.none;
    if (isAtWar(target.id)) {
      if (rng.nextInt(100) < 20) action = DiplomaticAction.seekPeace; // Aniden barış
    } else if (id.neighbors.contains(target.id) && rng.nextInt(100) < 12) {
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
  // Kaos modifikatörü her turda değişir → güç belirsiz
  int calculatePower() => (militaryPower + _chaosMod).clamp(0, 120);

  @override
  void advanceTick() {
    super.advanceTick();
    _chaosMod = Random().nextInt(41) - 20; // -20 ile +20 arası
  }
}
