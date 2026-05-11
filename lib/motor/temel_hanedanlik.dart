import 'dart:math';
import '../modeller/lord_hanedanligi.dart';
import '../modeller/aile.dart';
import 'zamanlanabilir.dart';

enum DiplomaticAction { none, declareWar, seekPeace, demandTribute, offerAlliance, imposeSanction }

abstract class BaseFaction implements ITickable {
  final LordFaction id;
  bool isAlive = true;

  int _militaryPower;
  int _wealth;
  int _reputation;
  int _lordAge;
  int _lordHealth;
  final Map<LordFaction, int> _relations = {};
  final Set<LordFaction> _isAtWarWith = {};
  final Set<LordFaction> _allies = {};
  final Map<LordFaction, int> _tributeVassals = {}; // +: alınan haraç/tur, -: ödenen
  final List<Wife> _wives = [];
  final List<Child> _lineage = [];
  bool hasActedThisTick = false;

  BaseFaction({
    required this.id,
    int militaryPower = 35,
    int wealth = 100,
    int reputation = 50,
    int lordAge = 35,
    int lordHealth = 60,
  })  : _militaryPower = militaryPower,
        _wealth = wealth,
        _reputation = reputation,
        _lordAge = lordAge,
        _lordHealth = lordHealth;

  // --- Getters ---
  int get militaryPower => _militaryPower;
  int get wealth => _wealth;
  int get reputation => _reputation;
  int get lordAge => _lordAge;
  int get lordHealth => _lordHealth;
  Map<LordFaction, int> get relations => Map.unmodifiable(_relations);
  Set<LordFaction> get isAtWarWith => Set.unmodifiable(_isAtWarWith);
  Set<LordFaction> get allies => Set.unmodifiable(_allies);
  Map<LordFaction, int> get tributeVassals => Map.unmodifiable(_tributeVassals);
  List<Wife> get wives => List.unmodifiable(_wives);
  List<Child> get lineage => List.unmodifiable(_lineage);
  int get tributeIncome => _tributeVassals.values.fold(0, (s, v) => s + v);

  bool isAlly(LordFaction other) => _allies.contains(other);
  void addAlly(LordFaction other) => _allies.add(other);
  void removeAlly(LordFaction other) => _allies.remove(other);

  bool hasCommonAlly(BaseFaction other) {
    for (final ally in _allies) {
      if (other.isAlly(ally)) return true;
    }
    return false;
  }

  // --- Setters (sınır koruma) ---
  set militaryPower(int v) => _militaryPower = v.clamp(0, 100);
  set wealth(int v) => _wealth = v.clamp(0, 9999);
  set reputation(int v) => _reputation = v.clamp(0, 100);
  set lordHealth(int v) => _lordHealth = v.clamp(0, 100);

  // --- İlişki yönetimi ---
  int getRelation(LordFaction other) => _relations[other] ?? 0;
  void setRelation(LordFaction other, int value) => _relations[other] = value.clamp(-100, 100);
  void modifyRelation(LordFaction other, int delta) => setRelation(other, getRelation(other) + delta);

  // --- Savaş yönetimi ---
  Set<LordFaction> get neighbors => id.neighbors;
  void startWarWith(LordFaction other) => _isAtWarWith.add(other);
  void endWarWith(LordFaction other) => _isAtWarWith.remove(other);
  bool isAtWar(LordFaction other) => _isAtWarWith.contains(other);

  // --- Haraç yönetimi ---
  void setTribute(LordFaction payer, int amountPerTick) => _tributeVassals[payer] = amountPerTick;
  void clearTribute(LordFaction payer) => _tributeVassals.remove(payer);

  // --- Soy ağacı yönetimi ---
  void addWife(Wife w) => _wives.add(w);
  void addToLineage(Child c) => _lineage.add(c);
  void removeFromLineage(String childId) => _lineage.removeWhere((c) => c.id == childId);

  // En yüksek toplam statlı canlı çocuk mirasçıdır
  Child? get heir {
    final living = _lineage.where((c) => c.hayatta).toList();
    if (living.isEmpty) return null;
    return living.reduce((a, b) {
      final tA = a.statlar.values.fold(0, (s, v) => s + v);
      final tB = b.statlar.values.fold(0, (s, v) => s + v);
      return tA >= tB ? a : b;
    });
  }

  // Lord yaşlanması — LineageManager her tur çağırır
  void ageLord(Random rng) {
    _lordAge++;
    if (_isAtWarWith.isNotEmpty) {
      _lordHealth = (_lordHealth - 2).clamp(0, 100);
    }
    if (_lordAge > 55) {
      final riskThreshold = _lordAge - 55; // 56→1%, 80→25%
      if (rng.nextInt(100) < riskThreshold) {
        _lordHealth = (_lordHealth - rng.nextInt(10) - 1).clamp(0, 100);
      }
    }
  }

  // --- Polimorfik AI metotları (alt sınıflar override eder) ---
  DiplomaticAction evaluateDiplomacy(BaseFaction target, Random rng);
  int calculatePower();
  void applyPassiveGrowth();

  // --- ITickable: her tur otomatik çalışır ---
  @override
  void advanceTick() {
    applyPassiveGrowth();
    // Haraç geliri
    _wealth = (_wealth + tributeIncome).clamp(0, 9999);
    // Savaş yıpranması
    if (_isAtWarWith.isNotEmpty) {
      _militaryPower = (_militaryPower - 1).clamp(0, 100);
    }
  }

  // --- Serialization ---
  Map<String, dynamic> toJson() => {
        'id': id.name,
        'isAlive': isAlive,
        'militaryPower': _militaryPower,
        'wealth': _wealth,
        'reputation': _reputation,
        'lordAge': _lordAge,
        'lordHealth': _lordHealth,
        'relations': _relations.map((k, v) => MapEntry(k.name, v)),
        'isAtWarWith': _isAtWarWith.map((e) => e.name).toList(),
        'allies': _allies.map((e) => e.name).toList(),
        'tributeVassals': _tributeVassals.map((k, v) => MapEntry(k.name, v)),
        'wives': _wives.map((w) => w.toJson()).toList(),
        'lineage': _lineage.map((c) => c.toJson()).toList(),
      };

  void loadFromJson(Map<String, dynamic> json) {
    isAlive = json['isAlive'] ?? true;
    _militaryPower = json['militaryPower'] ?? 50;
    _wealth = json['wealth'] ?? 100;
    _reputation = json['reputation'] ?? 50;
    _lordAge = json['lordAge'] ?? 35;
    _lordHealth = json['lordHealth'] ?? 100;

    _relations.clear();
    if (json['relations'] != null) {
      (json['relations'] as Map).forEach((k, v) {
        _relations[LordFaction.values.byName(k)] = v;
      });
    }

    _isAtWarWith.clear();
    if (json['isAtWarWith'] != null) {
      for (var name in json['isAtWarWith']) {
        _isAtWarWith.add(LordFaction.values.byName(name));
      }
    }

    _allies.clear();
    if (json['allies'] != null) {
      for (var name in json['allies']) {
        _allies.add(LordFaction.values.byName(name));
      }
    }

    _tributeVassals.clear();
    if (json['tributeVassals'] != null) {
      (json['tributeVassals'] as Map).forEach((k, v) {
        _tributeVassals[LordFaction.values.byName(k)] = v;
      });
    }

    _wives.clear();
    if (json['wives'] != null) {
      for (var wJson in json['wives']) {
        _wives.add(Wife.fromJson(wJson));
      }
    }

    _lineage.clear();
    if (json['lineage'] != null) {
      for (var cJson in json['lineage']) {
        _lineage.add(Child.fromJson(cJson));
      }
    }
  }
}
