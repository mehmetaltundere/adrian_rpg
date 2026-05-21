import 'dart:math';
import '../modeller/lord_hanedanligi.dart';
import 'zamanlanabilir.dart';
import 'temel_hanedanlik.dart';
import 'dunya_tetikleyicisi.dart';
import 'soy_yoneticisi.dart';
import 'hanedanliklar/savas_beyi_hanedanligi.dart';
import 'hanedanliklar/sadik_hanedanlik.dart';
import 'hanedanliklar/kararli_hanedanlik.dart';
import 'hanedanliklar/diplomatik_hanedanlik.dart';
import 'hanedanliklar/deli_hanedanlik.dart';
import 'hanedanliklar/sinsi_hanedanlik.dart';
import 'hanedanliklar/zalim_hanedanlik.dart';

class WorldEngine implements ITickable {
  int worldTension = 0; // 0–100
  int currentYear = 33; // GameManager ile senkron tutulur
  final List<BaseFaction> factions;
  final Random _rng = Random();
  final List<String> eventLog = [];
  final List<String> newsQueue = [];
  final List<WorldTrigger> triggers = [];
  final _lineageManager = LineageManager();
  final Set<LordFaction> _powerfulNotified = {}; // tracks threshold-80 trigger to avoid repeat-fire

  WorldEngine._({required this.factions});

  factory WorldEngine.create() {
    final factions = <BaseFaction>[
      WarlordFaction(),
      LoyalistFaction(),
      SteadfastFaction(),
      DiplomaticFaction(),
      MadFaction(),
      SinisterFaction(),
      TyrantFaction(),
    ];
    for (final a in factions) {
      for (final b in factions) {
        if (a.id != b.id) a.setRelation(b.id, 0);
      }
    }
    return WorldEngine._(factions: factions);
  }

  BaseFaction? getFaction(LordFaction id) {
    try {
      return factions.firstWhere((f) => f.id == id && f.isAlive);
    } catch (_) {
      return null;
    }
  }

  List<BaseFaction> get livingFactions => factions.where((f) => f.isAlive).toList();

  @override
  void advanceTick() {
    final living = livingFactions;
    eventLog.clear();
    
    // Her turun başında lordların eylem haklarını sıfırla
    for (final f in living) {
      f.hasActedThisTick = false;
    }

    // 1. Diplomatik kararlar — yönlü (A→B ≠ B→A)
    final warsThisTick = <String>{};
    for (final a in living) {
      for (final b in living) {
        if (a.id == b.id || !b.isAlive) continue;
        
        // Eğer bu tur zaten bir majör eylem yaptıysa diğer hedeflere bakma
        if (a.hasActedThisTick) break;

        final action = a.evaluateDiplomacy(b, _rng);
        if (action != DiplomaticAction.none) {
          _applyAction(a, b, action, warsThisTick);
        }
      }
    }

    // 1.5. İttifak savaşı: müttefikin düşmanına komşuysan katıl
    _allyWarJoining(living);

    // 2. Savaş çözümü (zar + güç hesabı)
    _resolveWars(living);

    // 3. Her faksiyonun kendi turu
    for (final f in living) {
      f.advanceTick();
    }

    // 4. Savaş kaynaklı ölüm tespiti
    _checkDeaths();

    // 5. Soy ağacı: büyüme, doğum, mirasçı geçişi
    _lineageManager.tick(living, currentYear, eventLog, _rng, newsQueue: newsQueue, triggers: triggers);

    // 6. Dünya gerginliği güncelleme
    _updateTension();

    // Trigger kuyruğunu sınırla (max 4 — spam önleme)
    if (triggers.length > 4) triggers.removeRange(0, triggers.length - 4);
  }

  void _applyAction(
    BaseFaction a,
    BaseFaction b,
    DiplomaticAction action,
    Set<String> warsThisTick,
  ) {
    final warKey = ([a.id.name, b.id.name]..sort()).join('|');
    switch (action) {
      case DiplomaticAction.declareWar:
        if (a.hasCommonAlly(b)) return;
        if (!a.neighbors.contains(b.id)) return; // sadece komşular savaşır

        if (!a.isAtWar(b.id) && !warsThisTick.contains(warKey)) {
          warsThisTick.add(warKey);
          a.startWarWith(b.id);
          b.startWarWith(a.id);

          // Savaş başladığında varsa ittifaklar bozulur
          a.removeAlly(b.id);
          b.removeAlly(a.id);

          a.modifyRelation(b.id, -20);
          b.modifyRelation(a.id, -20);
          worldTension = (worldTension + 10).clamp(0, 100);
          final msg = '⚔️ ${a.id.kingdomTitle} ansızın ${b.id.kingdomTitle}\'e savaş ilan etti!';
          eventLog.add(msg);
          newsQueue.add(msg);
          triggers.add(WorldTrigger(type: 'war_declared', primary: a.id, secondary: b.id));
          a.hasActedThisTick = true;
        }
      case DiplomaticAction.seekPeace:
        if (a.isAtWar(b.id)) {
          a.endWarWith(b.id);
          b.endWarWith(a.id);
          a.modifyRelation(b.id, 15);
          b.modifyRelation(a.id, 10);
          worldTension = (worldTension - 5).clamp(0, 100);
          final msg = '🕊️ ${a.id.kingdomTitle} ↔ ${b.id.kingdomTitle} arasında barış sağlandı.';
          eventLog.add(msg);
          newsQueue.add(msg);
          triggers.add(WorldTrigger(type: 'peace_achieved', primary: a.id, secondary: b.id));
          a.hasActedThisTick = true;
        }
      case DiplomaticAction.demandTribute:
        // Ortak dost haraç ilanını da engeller
        if (a.hasCommonAlly(b)) return;
        if (!a.neighbors.contains(b.id)) return;

        if (!a.isAtWar(b.id) && b.wealth >= 50) {
          b.wealth -= 50;
          a.wealth += 50;
          a.setTribute(b.id, 15);
          a.modifyRelation(b.id, -10);
          b.modifyRelation(a.id, -20);
          final msg = '💰 ${a.id.kingdomTitle}, ${b.id.kingdomTitle}\'ni haraca bağladı!';
          eventLog.add(msg);
          newsQueue.add(msg);
          triggers.add(WorldTrigger(type: 'tribute_demanded', primary: a.id, secondary: b.id));
          a.hasActedThisTick = true;
        }
      case DiplomaticAction.offerAlliance:
        // İttifak Sınırı (Alliance Cap: 2)
        if (a.allies.length >= 2 || b.allies.length >= 2) return;

        // Hedef de nötr/pozitifse kabul eder
        if (!a.isAtWar(b.id) && b.getRelation(a.id) >= 0) {
          a.addAlly(b.id);
          b.addAlly(a.id);
          a.modifyRelation(b.id, 10);
          b.modifyRelation(a.id, 10);
          final msg = '🤝 ${a.id.kingdomTitle} ↔ ${b.id.kingdomTitle} arasında yeni bir ittifak kuruldu!';
          eventLog.add(msg);
          newsQueue.add(msg);
          triggers.add(WorldTrigger(type: 'alliance_formed', primary: a.id, secondary: b.id));
          a.hasActedThisTick = true;
        }
      case DiplomaticAction.imposeSanction:
        if (!a.isAtWar(b.id)) {
          b.wealth -= 20;
          a.wealth += 10;
          a.modifyRelation(b.id, -5);
          eventLog.add('🚫 ${a.id.kingdomTitle} → ${b.id.kingdomTitle} ambargo');
          // Ambargo hafif bir eylem, hasActedThisTick yakmıyoruz
        }
      case DiplomaticAction.none:
        break;
    }
  }

  void _allyWarJoining(List<BaseFaction> living) {
    for (final a in living) {
      if (a.hasActedThisTick) continue;
      for (final allyId in a.allies.toList()) {
        final ally = factions.where((f) => f.id == allyId && f.isAlive).firstOrNull;
        if (ally == null) continue;
        for (final enemyId in ally.isAtWarWith.toList()) {
          if (a.isAtWar(enemyId) || !a.neighbors.contains(enemyId)) continue;
          final enemy = getFaction(enemyId);
          if (enemy == null) continue;
          if (_rng.nextInt(100) < 35) {
            a.startWarWith(enemyId);
            enemy.startWarWith(a.id);
            worldTension = (worldTension + 5).clamp(0, 100);
            final msg = '⚔️ ${a.id.kingdomTitle}, müttefiki ${allyId.kingdomTitle} için ${enemyId.kingdomTitle}\'e savaş açtı!';
            eventLog.add(msg);
            newsQueue.add(msg);
            triggers.add(WorldTrigger(type: 'war_declared', primary: a.id, secondary: enemyId));
            a.hasActedThisTick = true;
          }
          break;
        }
        if (a.hasActedThisTick) break;
      }
    }
  }

  void _resolveWars(List<BaseFaction> living) {
    final processed = <String>{};
    for (final a in living) {
      for (final bId in a.isAtWarWith.toList()) {
        final key = ([a.id.name, bId.name]..sort()).join('|');
        if (processed.contains(key)) continue;
        processed.add(key);

        final b = getFaction(bId);
        if (b == null) continue;

        final scoreA = a.calculatePower() + _rng.nextInt(20);
        final scoreB = b.calculatePower() + _rng.nextInt(20);

        if (scoreA >= scoreB) {
          a.militaryPower -= 3;
          b.militaryPower -= 8;
          eventLog.add('🏆 ${a.id.kingdomTitle} bu tur üstün geldi (vs ${b.id.kingdomTitle})');
          if (b.militaryPower < 25 && b.militaryPower + 8 >= 25) {
            triggers.add(WorldTrigger(type: 'lord_at_risk', primary: b.id, secondary: a.id));
          }
        } else {
          b.militaryPower -= 3;
          a.militaryPower -= 8;
          eventLog.add('🏆 ${b.id.kingdomTitle} bu tur üstün geldi (vs ${a.id.kingdomTitle})');
          if (a.militaryPower < 25 && a.militaryPower + 8 >= 25) {
            triggers.add(WorldTrigger(type: 'lord_at_risk', primary: a.id, secondary: b.id));
          }
        }
      }
    }
  }

  void _checkDeaths() {
    for (final f in factions) {
      if (f.isAlive && f.militaryPower <= 0) {
        f.isAlive = false;
        worldTension = (worldTension - 10).clamp(0, 100);
        final msg = '💀 ${f.id.kingdomTitle} yenildi ve hanedanı yıkıldı!';
        eventLog.add(msg);
        newsQueue.add(msg);
        triggers.add(WorldTrigger(type: 'lord_killed', primary: f.id));
      }
    }
  }

  void _updateTension() {
    final warCount = livingFactions.where((f) => f.isAtWarWith.isNotEmpty).length ~/ 2;
    worldTension = (worldTension + warCount * 2 - 1).clamp(0, 100);

    // Güçlü lord trigger: 80 eşiğini ilk kez geçince tetiklenir; düşünce sıfırlanır
    for (final f in livingFactions) {
      if (f.militaryPower >= 80) {
        if (_powerfulNotified.add(f.id)) {
          triggers.add(WorldTrigger(type: 'lord_powerful', primary: f.id));
          final msg = '💪 ${f.id.kingdomTitle} kıtanın en güçlü krallığı hâline geldi!';
          eventLog.add(msg);
          newsQueue.add(msg);
        }
      } else {
        _powerfulNotified.remove(f.id); // Eşiğin altına düşerse sıfırla (tekrar ateşlenebilir)
      }
    }
  }

  // --- Serialization ---

  Map<String, dynamic> toJson() => {
        'worldTension': worldTension,
        'currentYear': currentYear,
        'factions': factions.map((f) => f.toJson()).toList(),
        'newsQueue': newsQueue,
      };

  void loadFromJson(Map<String, dynamic> json) {
    worldTension = json['worldTension'] ?? 0;
    currentYear = json['currentYear'] ?? 33;
    
    newsQueue.clear(); // Eski haberler yükleme sonrasında gösterilmez

    if (json['factions'] != null) {
      final List factionDatas = json['factions'];
      for (var data in factionDatas) {
        final id = data['id'];
        final faction = factions.firstWhere((f) => f.id.name == id);
        faction.loadFromJson(data);
      }
    }
  }
}
