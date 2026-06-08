import 'lord_hanedanligi.dart';
import 'aile.dart';

enum GamePhase {
 prefinale, finale, phase1, phase2, phase3 }

/// Oyundaki genel durumu, aşamaları, hanedanlıkları, eşleri, çocukları ve siyasi olayları takip eden ana durum sınıfı.
class GameFlags {
  GameFlags();
  LordFaction? chosenLord;
  GamePhase phase = GamePhase.prefinale;
  int prestige = 0;
  int tension = 0;
  int gold = 0;
  bool isKing = false;
  int wivesCount = 0;
  String? veliahtId; // Designated heir child id

  String? activeChain;
  bool isDead = false;
  String? deathReason;

  final List<Wife> wives = [];
  final List<Child> children = [];
  final Set<LordFaction> deadLords = {};

  final Map<LordFaction, int> lordGuc    = {for (final l in LordFaction.values) l: 50};
  final Map<LordFaction, int> lordSaglik = {for (final l in LordFaction.values) l: 60};
  final Map<LordFaction, int> lordYas    = {for (final l in LordFaction.values) l: 35};
  final Map<LordFaction, int> lordRelations = {for (final l in LordFaction.values) l: 0};

  // Dünya simülasyonu — savaş state makinesi
  final Map<String, int> activeWars = {}; // 'A_vs_B' → kalan tur sayısı
  final Set<String> alliances = {};       // 'A_ally_B' sıralı çiftler
  final Map<LordFaction, int> lordToprak = {for (final l in LordFaction.values) l: 3};

  int aktifZincirAsama = 0;
  String? sessionWifeName;
  String? unvan; // Şöhret unvanı
  String? kingdomName;    // Kral olunca seçilen krallık adı
  LordFaction? kingdomArma; // Seçilen arma (hangi lord'un logosu)

  final Set<String> _flags = {};

  void set(String flag) => _flags.add(flag);
  bool has(String flag) => _flags.contains(flag);
  void clear(String flag) => _flags.remove(flag);
  Set<String> get allFlags => _flags;

  /// Tüm oyun verilerini, değişkenlerini ve ilişkileri tamamen sıfırlar. (Yeni oyun için kullanılır)
  void clearAll() {
    _flags.clear();
    wives.clear();
    children.clear();
    deadLords.clear();
    lordGuc.updateAll((_, _) => 50);
    lordSaglik.updateAll((_, _) => 60);
    lordYas.updateAll((_, _) => 35);
    lordRelations.updateAll((_, _) => 0);
    activeWars.clear();
    alliances.clear();
    lordToprak.updateAll((_, _) => 3);
    aktifZincirAsama = 0;
    sessionWifeName = null;
    veliahtId = null;
    unvan = null;
    kingdomName = null;
    kingdomArma = null;
  }

  /// Ailenin veya tahtın varisini döndürür. Varis belirtilmemişse en yetenekli çocuğu otomatik seçer.
  // Veliaht getter — veliahtId varsa o çocuk, yoksa en yüksek statlı canlı çocuk
  Child? get heir {
    final living = children.where((c) => c.hayatta && !c.gizli).toList();
    if (living.isEmpty) return null;
    if (veliahtId != null) {
      final designated = living.where((c) => c.id == veliahtId).firstOrNull;
      if (designated != null) return designated;
    }
    return living.reduce((a, b) {
      final tA = a.statlar.values.fold(0, (s, v) => s + v);
      final tB = b.statlar.values.fold(0, (s, v) => s + v);
      return tA >= tB ? a : b;
    });
  }

  // Kullanışlı bayraklar
  bool get baskinSavasti => has('baskin_savasti');
  bool get baskinKacti   => has('baskin_kacti');
  bool get basdanismanOldu   => has('basdanisman_oldu');
  bool get basdanismanKukla  => has('basdanisman_kukla');
  bool get kralaIhanetBasladi => has('krala_ihanet_basladi');
  bool get turnuvaKazandi => has('turnuva_kazandi');

  Map<String, dynamic> toJson() => {
        'chosenLord': chosenLord?.name,
        'phase': phase.name,
        'prestige': prestige,
        'tension': tension,
        'gold': gold,
        'isKing': isKing,
        'wivesCount': wivesCount,
        'veliahtId': veliahtId,
        'activeChain': activeChain,
        'isDead': isDead,
        'deathReason': deathReason,
        'wives': wives.map((w) => w.toJson()).toList(),
        'children': children.map((c) => c.toJson()).toList(),
        'deadLords': deadLords.map((l) => l.name).toList(),
        'lordGuc': lordGuc.map((key, value) => MapEntry(key.name, value)),
        'lordSaglik': lordSaglik.map((key, value) => MapEntry(key.name, value)),
        'lordYas': lordYas.map((key, value) => MapEntry(key.name, value)),
        'lordRelations': lordRelations.map((key, value) => MapEntry(key.name, value)),
        'lordToprak': lordToprak.map((key, value) => MapEntry(key.name, value)),
        'activeWars': activeWars,
        'alliances': alliances.toList(),
        'aktifZincirAsama': aktifZincirAsama,
        'sessionWifeName': sessionWifeName,
        'flags': _flags.toList(),
        'unvan': unvan,
        'kingdomName': kingdomName,
        'kingdomArma': kingdomArma?.name,
      };

  factory GameFlags.fromJson(Map<String, dynamic> json) {
    final gf = GameFlags();
    if (json['chosenLord'] != null) {
      gf.chosenLord = LordFaction.values.firstWhere((l) => l.name == json['chosenLord']);
    }
    gf.phase = GamePhase.values.firstWhere((p) => p.name == json['phase'], orElse: () => GamePhase.prefinale);
    gf.prestige = json['prestige'] ?? 0;
    gf.tension = json['tension'] ?? 0;
    gf.gold = json['gold'] ?? 0;
    gf.isKing = json['isKing'] ?? false;
    gf.wivesCount = json['wivesCount'] ?? 0;
    gf.veliahtId = json['veliahtId'];
    gf.activeChain = json['activeChain'];
    gf.isDead = json['isDead'] ?? false;
    gf.deathReason = json['deathReason'];
    if (json['wives'] != null) {
      gf.wives.addAll((json['wives'] as List).map((w) => Wife.fromJson(w)));
    }
    if (json['children'] != null) {
      gf.children.addAll((json['children'] as List).map((c) => Child.fromJson(c)));
    }
    if (json['deadLords'] != null) {
      gf.deadLords.addAll((json['deadLords'] as List).map((l) => LordFaction.values.firstWhere((f) => f.name == l)));
    }
    if (json['lordGuc'] != null) {
      (json['lordGuc'] as Map).forEach((k, v) {
        gf.lordGuc[LordFaction.values.firstWhere((f) => f.name == k)] = v;
      });
    }
    if (json['lordSaglik'] != null) {
      (json['lordSaglik'] as Map).forEach((k, v) {
        gf.lordSaglik[LordFaction.values.firstWhere((f) => f.name == k)] = v;
      });
    }
    if (json['lordYas'] != null) {
      (json['lordYas'] as Map).forEach((k, v) {
        gf.lordYas[LordFaction.values.firstWhere((f) => f.name == k)] = v;
      });
    }
    if (json['lordRelations'] != null) {
      (json['lordRelations'] as Map).forEach((k, v) {
        gf.lordRelations[LordFaction.values.firstWhere((f) => f.name == k)] = v;
      });
    }
    if (json['lordToprak'] != null) {
      (json['lordToprak'] as Map).forEach((k, v) {
        gf.lordToprak[LordFaction.values.firstWhere((f) => f.name == k)] = v;
      });
    }
    if (json['activeWars'] != null) {
      (json['activeWars'] as Map).forEach((k, v) => gf.activeWars[k as String] = v as int);
    }
    if (json['alliances'] != null) {
      gf.alliances.addAll((json['alliances'] as List).cast<String>());
    }
    gf.aktifZincirAsama = json['aktifZincirAsama'] ?? 0;
    gf.sessionWifeName = json['sessionWifeName'];
    gf.unvan = json['unvan'];
    gf.kingdomName = json['kingdomName'];
    if (json['kingdomArma'] != null) {
      try { gf.kingdomArma = LordFaction.values.firstWhere((f) => f.name == json['kingdomArma']); } catch (_) {}
    }
    if (json['flags'] != null) {
      gf._flags.addAll((json['flags'] as List).cast<String>());
    }
    return gf;
  }

  /// Kayıtlı bir oyun durumundan (başka bir GameFlags nesnesinden) tüm bilgileri kopyalar.
  void copyFrom(GameFlags source) {
    chosenLord = source.chosenLord;
    phase = source.phase;
    prestige = source.prestige;
    tension = source.tension;
    gold = source.gold;
    isKing = source.isKing;
    wivesCount = source.wivesCount;
    veliahtId = source.veliahtId;
    activeChain = source.activeChain;
    isDead = source.isDead;
    deathReason = source.deathReason;
    wives.clear(); wives.addAll(source.wives);
    children.clear(); children.addAll(source.children);
    deadLords.clear(); deadLords.addAll(source.deadLords);
    lordGuc.clear(); lordGuc.addAll(source.lordGuc);
    lordSaglik.clear(); lordSaglik.addAll(source.lordSaglik);
    lordYas.clear(); lordYas.addAll(source.lordYas);
    lordRelations.clear(); lordRelations.addAll(source.lordRelations);
    lordToprak.clear(); lordToprak.addAll(source.lordToprak);
    activeWars.clear(); activeWars.addAll(source.activeWars);
    alliances.clear(); alliances.addAll(source.alliances);
    aktifZincirAsama = source.aktifZincirAsama;
    sessionWifeName = source.sessionWifeName;
    unvan = source.unvan;
    kingdomName = source.kingdomName;
    kingdomArma = source.kingdomArma;
    _flags.clear(); _flags.addAll(source._flags);
  }
}
