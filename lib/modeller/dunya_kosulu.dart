/// [WorldConditions] sınıfı, bir olayın (event) oyuncunun karşısına çıkması için 
/// dünyada olması gereken şartları (örn: bir lordun savaşta olması) belirler.
class WorldConditions {
  final String? factionAtWar;     // Bu lord savaştaysa olay gelir
  final String? factionNotAtWar;  // Bu lord savaşta değilse olay gelir
  final String? factionAlive;     // Engine'de isAlive = true
  final String? factionDead;      // Engine'de isAlive = false
  final int? minWorldTension;     // worldTension >= bu değer
  final int? maxWorldTension;     // worldTension <= bu değer

  const WorldConditions({
    this.factionAtWar,
    this.factionNotAtWar,
    this.factionAlive,
    this.factionDead,
    this.minWorldTension,
    this.maxWorldTension,
  });

  factory WorldConditions.fromMap(Map map) => WorldConditions(
        factionAtWar:    map['factionAtWar']    as String?,
        factionNotAtWar: map['factionNotAtWar'] as String?,
        factionAlive:    map['factionAlive']    as String?,
        factionDead:     map['factionDead']     as String?,
        minWorldTension: map['minWorldTension'] as int?,
        maxWorldTension: map['maxWorldTension'] as int?,
      );
}

/// Oyuncu seçimi sonrası WorldEngine faksiyon statlarına yansıtılır.
class WorldEffect {
  final String? targetFaction;    // LordFaction.name; null = dünya çapında etki
  final int? militaryPowerDelta;
  final int? wealthDelta;
  final int? reputationDelta;
  final int? worldTensionDelta;

  const WorldEffect({
    this.targetFaction,
    this.militaryPowerDelta,
    this.wealthDelta,
    this.reputationDelta,
    this.worldTensionDelta,
  });

  factory WorldEffect.fromMap(Map map) => WorldEffect(
        targetFaction:      map['targetFaction']      as String?,
        militaryPowerDelta: map['militaryPowerDelta'] as int?,
        wealthDelta:        map['wealthDelta']        as int?,
        reputationDelta:    map['reputationDelta']    as int?,
        worldTensionDelta:  map['worldTensionDelta']  as int?,
      );
}
