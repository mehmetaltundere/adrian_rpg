import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'oyun_yoneticisi_saglaticisi.dart';
import '../motor/temel_hanedanlik.dart';
import '../motor/dunya_motoru.dart';
import '../modeller/lord_hanedanligi.dart';
import '../modeller/dunya_kosulu.dart';
import '../servisler/yaml_ayristirici_servisi.dart';

/// Tek bir faksiyonun o anki durumunun değiştirilemez snapshot'ı.
class FactionSnapshot {
  final LordFaction id;
  final int militaryPower;
  final int wealth;
  final int reputation;
  final int lordAge;
  final int lordHealth;
  final bool isAlive;
  final Set<LordFaction> isAtWarWith;

  const FactionSnapshot({
    required this.id,
    required this.militaryPower,
    required this.wealth,
    required this.reputation,
    required this.lordAge,
    required this.lordHealth,
    required this.isAlive,
    required this.isAtWarWith,
  });

  factory FactionSnapshot.from(BaseFaction f) => FactionSnapshot(
        id:            f.id,
        militaryPower: f.militaryPower,
        wealth:        f.wealth,
        reputation:    f.reputation,
        lordAge:       f.lordAge,
        lordHealth:    f.lordHealth,
        isAlive:       f.isAlive,
        isAtWarWith:   Set.from(f.isAtWarWith),
      );
}

/// WorldEngine'in tüm durumunun değiştirilemez snapshot'ı.
class WorldEngineState {
  final int worldTension;
  final List<FactionSnapshot> factions;
  final List<String> lastEventLog;

  const WorldEngineState({
    required this.worldTension,
    required this.factions,
    required this.lastEventLog,
  });

  factory WorldEngineState.from(WorldEngine engine) => WorldEngineState(
        worldTension: engine.worldTension,
        factions:     engine.factions.map(FactionSnapshot.from).toList(),
        lastEventLog: List.from(engine.eventLog),
      );

  FactionSnapshot? getFaction(LordFaction id) {
    try { return factions.firstWhere((f) => f.id == id); }
    catch (_) { return null; }
  }

  bool isFactionAlive(LordFaction id) => getFaction(id)?.isAlive ?? false;
  bool isFactionAtWar(LordFaction id) => getFaction(id)?.isAtWarWith.isNotEmpty ?? false;
}

class WorldEngineNotifier extends Notifier<WorldEngineState> {
  late WorldEngine _engine;
  int _tickCounter = 0;
  static const _advanceEvery = 3; // Her 3 seçimde bir dünya turu ilerler

  @override
  WorldEngineState build() {
    _engine = WorldEngine.create();
    ref.read(gameManagerProvider).worldEngine = _engine;
    return WorldEngineState.from(_engine);
  }

  WorldEngine get engine => _engine;

  /// Her oyuncu seçiminde çağrılır; dünya sadece her 3'te bir gerçekten ilerler.
  void tick({int? currentYear}) {
    if (currentYear != null) _engine.currentYear = currentYear;
    _tickCounter++;
    if (_tickCounter % _advanceEvery == 0) {
      _engine.advanceTick();
      _syncToGameManager();
      state = WorldEngineState.from(_engine);
    }
  }

  /// WorldEngine durumunu GameManager flags'e yazar (tek yönlü, otorite WorldEngine).
  void _syncToGameManager() {
    final gm = ref.read(gameManagerProvider);
    final flags = gm.flags;

    // 1. Ölümler
    for (final f in _engine.factions) {
      if (!f.isAlive && !flags.deadLords.contains(f.id)) {
        flags.deadLords.add(f.id);
        if (flags.chosenLord == f.id) flags.set('lord_oldu');
      }
    }

    // 2. Askeri güç, lord sağlığı ve yaş
    for (final f in _engine.factions) {
      flags.lordGuc[f.id]    = f.militaryPower;
      flags.lordSaglik[f.id] = f.lordHealth;
      flags.lordYas[f.id]    = f.lordAge;
    }

    // 3. Aktif savaşlar (A_vs_B formatı, tekilleştirilmiş)
    flags.activeWars.clear();
    final seenWars = <String>{};
    for (final f in _engine.factions) {
      for (final enemy in f.isAtWarWith) {
        final key = ([f.id.name, enemy.name]..sort()).join('_vs_');
        if (seenWars.add(key)) flags.activeWars.putIfAbsent(key, () => 3);
      }
    }

    // 4. İttifaklar (A_ally_B formatı, tekilleştirilmiş)
    final seenAlliances = <String>{};
    for (final f in _engine.factions) {
      for (final ally in f.allies) {
        seenAlliances.add(([f.id.name, ally.name]..sort()).join('_ally_'));
      }
    }
    flags.alliances
      ..clear()
      ..addAll(seenAlliances);

    // 5. world_* event flag'leri
    flags.allFlags.removeWhere((f) => f.startsWith('world_'));
    if (flags.activeWars.isNotEmpty) flags.set('world_war_active');
    if (flags.deadLords.length >= 3) flags.set('world_multiple_lords_dead');
    if (flags.deadLords.length >= 5) flags.set('world_kita_cokuyor');

    final myLord = flags.chosenLord;
    if (myLord != null) {
      BaseFaction? myF;
      try { myF = _engine.factions.firstWhere((f) => f.id == myLord); } catch (_) {}
      if (myF != null) {
        if (myF.militaryPower >= 70) flags.set('world_lord_strong');
        if (myF.militaryPower <= 25) flags.set('world_lord_weak');
        if (myF.isAtWarWith.isNotEmpty) flags.set('world_lord_at_war');

        // 6. Oyuncunun lord ilişkilerini WorldEngine savaş/ittifak verilerinden güncelle
        for (final f in _engine.factions) {
          final lid = f.id;
          if (lid == myLord) continue;
          var rel = flags.lordRelations[lid] ?? 0;
          // Lordumun düşmanı → negatif
          if (myF.isAtWar(lid)) {
            rel = (rel - 5).clamp(-100, 100);
          }
          // Lordumun müttefiki → pozitif
          if (myF.allies.contains(lid)) {
            rel = (rel + 3).clamp(-100, 100);
          }
          // Ölü → dondur (değiştirme)
          if (!f.isAlive) {
            flags.lordRelations[lid] = rel.clamp(-100, 0);
            continue;
          }
          flags.lordRelations[lid] = rel;
        }
      }
    }

    // 7. Kalıcı lord_won_war / lord_lost_war flagları
    for (final f in _engine.factions) {
      if (!f.isAlive) flags.set('lord_lost_war_${f.id.name}');
    }
  }

  /// Oyuncu seçiminin worldEffects listesini faksiyonlara uygular.
  void applyEffects(List<WorldEffect> effects, {LordFaction? enemyLord}) {
    YamlParserService.applyWorldEffects(effects, _engine, enemyLord: enemyLord);
    state = WorldEngineState.from(_engine);
  }

  /// WorldConditions'ı mevcut engine durumuna karşı kontrol eder.
  bool checkConditions(WorldConditions? cond) =>
      YamlParserService.checkWorldConditions(cond, _engine);
}

final worldEngineProvider =
    NotifierProvider<WorldEngineNotifier, WorldEngineState>(WorldEngineNotifier.new);
