import 'package:flutter/services.dart';
import 'package:yaml/yaml.dart';
import '../modeller/secim.dart';
import '../modeller/olay.dart';
import '../modeller/oyun_bayraklari.dart';
import '../modeller/lord_hanedanligi.dart';
import '../modeller/dunya_kosulu.dart';
import '../motor/dunya_motoru.dart';

/// [YamlParserService] sınıfı, oyunun senaryosunu içeren metin (YAML) dosyalarını okuyarak
/// bunları oyun içinde kullanılabilir [GameEvent] (Olay) ve [Choice] (Seçenek) nesnelerine
/// dönüştürür (Deserialization). Böylece kod ile senaryo birbirinden ayrılmış olur.
class YamlParserService {
  // ─────────────────────────────────────────────
  // YAML YÜKLEME & PARSE
  // ─────────────────────────────────────────────

  static Future<List<GameEvent>> loadEvents(String assetPath) async {
    final raw = await rootBundle.loadString(assetPath);
    final doc = loadYaml(raw) as YamlMap;
    final list = doc['events'] as YamlList;
    return list.map((e) => _parseEvent(e as YamlMap)).toList();
  }

  static GameEvent _parseEvent(YamlMap e) {
    final choices = (e['choices'] as YamlList)
        .map((c) => _parseChoice(c as YamlMap))
        .toList();

    LordFaction? parseLord(String? name) {
      if (name == null) return null;
      try {
        return LordFaction.values.firstWhere((l) => l.name == name);
      } catch (_) {
        return null;
      }
    }

    return GameEvent(
      id:                 e['id'] as String,
      triggerAge:         e['triggerAge'] as int? ?? 20,
      baseAge:            e['baseAge'] as int? ?? (e['triggerAge'] as int? ?? 20),
      title:              e['title'] as String? ?? '',
      chainGroup:         e['chainGroup'] as String?,
      questionVariations: List<String>.from(e['questionVariations'] ?? []),
      choices:            choices,
      lordOnly:           parseLord(e['lordOnly'] as String?),
      forbiddenChosenLord: parseLord(e['forbiddenChosenLord'] as String?),
      requiresFlag:       e['requiresFlag']  as String?,
      excludesFlag:       e['excludesFlag']  as String?,
      enemyLordForEvent:  parseLord(e['enemyLordForEvent'] as String?),
      allyLordForEvent:   parseLord(e['allyLordForEvent']  as String?),
      minPrestige:        e['minPrestige'] as int? ?? 0,
      priority:           e['priority']   as int? ?? 0,
      worldConditions: e['worldConditions'] != null
          ? WorldConditions.fromMap(e['worldConditions'] as YamlMap)
          : null,
    );
  }

  static Choice _parseChoice(YamlMap c) {
    final effects = c['worldEffects'] != null
        ? (c['worldEffects'] as YamlList)
            .map((e) => WorldEffect.fromMap(e as YamlMap))
            .toList()
        : <WorldEffect>[];

    return Choice(
      textVariations:  List<String>.from(c['textVariations'] ?? []),
      statEffects:     c['statEffects'] != null
                         ? Map<String, int>.from(c['statEffects'])
                         : {},
      statLabel:       c['statLabel'] as String? ?? '',
      setsFlag:        c['setsFlag']   as String?,
      setsFlag2:       c['setsFlag2']  as String?,
      clearsFlag:      c['clearsFlag'] as String?,
      prestigeEffect:  c['prestigeEffect']  as int? ?? 0,
      goldEffect:      c['goldEffect']      as int? ?? 0,
      tensionEffect:   c['tensionEffect']   as int? ?? 0,
      outcomeText:     c['outcomeText']     as String?,
      worldEffects:    effects,
    );
  }

  // ─────────────────────────────────────────────
  // RUNTIME TEMPLATE RESOLVER
  // dynamic_naming.md kuralı: olaylarda hardcode isim YASAK
  // ─────────────────────────────────────────────

  static String resolveText(
    String text,
    GameFlags flags,
    WorldEngine engine, {
    LordFaction? enemyLord,
    LordFaction? allyLord,
    LordFaction? deadLord,
  }) {
    var t = text;

    // Oyuncunun lordu
    final chosen = flags.chosenLord;
    if (chosen != null) {
      t = t
          .replaceAll('{lord_name}',  chosen.displayName)
          .replaceAll('{lord_title}', flags.isKing ? 'Kral' : 'Lordumuz')
          .replaceAll('{lord_motto}', chosen.motto);
    }

    // Düşman lord — engine'deki aktif durumdan çözülür
    final enemy = enemyLord ?? _resolveEnemyLord(flags, engine);
    if (enemy != null) {
      t = t
          .replaceAll('{enemy_lord_name}',  enemy.displayName)
          .replaceAll('{enemy_lord_motto}', enemy.motto);
    } else {
      t = t
          .replaceAll('{enemy_lord_name}', 'Bilinmeyen Düşman')
          .replaceAll('{enemy_lord_motto}', 'Kan ve demir');
    }

    // Müttefik lord
    if (allyLord != null) {
      t = t
          .replaceAll('{ally_lord_name}',  allyLord.displayName)
          .replaceAll('{ally_lord_motto}', allyLord.motto);
    } else {
      t = t
          .replaceAll('{ally_lord_name}', 'Gizli Müttefik')
          .replaceAll('{ally_lord_motto}', 'Sessiz yeminler');
    }

    // Ölü lord (anma / haber sahneleri)
    if (deadLord != null) {
      t = t
          .replaceAll('{dead_lord_name}',  deadLord.displayName)
          .replaceAll('{dead_lord_motto}', deadLord.motto);
    } else {
      t = t
          .replaceAll('{dead_lord_name}', 'Ölü Lord')
          .replaceAll('{dead_lord_motto}', 'Sonsuz sessizlik');
    }

    // Aile şablonları
    if (flags.wives.isNotEmpty) {
      t = t.replaceAll('{wife_name}', flags.wives.first.isim);
      if (flags.wives.length > 1) {
        t = t.replaceAll('{wife_name_2}', flags.wives[1].isim);
      } else {
		t = t.replaceAll('{wife_name_2}', 'Bir gölge');
	  }
    } else {
      t = t.replaceAll('{wife_name}', 'Bilinmeyen biri');
      t = t.replaceAll('{wife_name_2}', 'Bir gölge');
    }
    
    if (flags.children.isNotEmpty) {
      t = t.replaceAll('{child_name}', flags.children.first.isim);
    } else {
      t = t.replaceAll('{child_name}', 'Gölgelerden biri');
    }

    return t;
  }

  // Oyuncunun lorduyla düşman olan, hayatta, en güçlü faksiyonu döndürür
  static LordFaction? _resolveEnemyLord(GameFlags flags, WorldEngine engine) {
    final chosen = flags.chosenLord;
    if (chosen == null) return null;
    final playerFaction = engine.getFaction(chosen);
    if (playerFaction == null) return null;
    // Savaştaki düşmanlardan en güçlüsü
    if (playerFaction.isAtWarWith.isNotEmpty) {
      return playerFaction.isAtWarWith.reduce((a, b) {
        final pa = engine.getFaction(a)?.militaryPower ?? 0;
        final pb = engine.getFaction(b)?.militaryPower ?? 0;
        return pa >= pb ? a : b;
      });
    }
    // Savaş yoksa ilişkisi en kötü olan komşu
    final sorted = chosen.neighbors
        .where((n) => n != chosen && engine.getFaction(n) != null)
        .toList()
      ..sort((a, b) => playerFaction.getRelation(a).compareTo(playerFaction.getRelation(b)));
    return sorted.isNotEmpty ? sorted.first : null;
  }

  // ─────────────────────────────────────────────
  // WORLD CONDITIONS KONTROLÜ
  // ─────────────────────────────────────────────

  static bool checkWorldConditions(
    WorldConditions? cond,
    WorldEngine engine,
  ) {
    if (cond == null) return true;

    if (cond.minWorldTension != null &&
        engine.worldTension < cond.minWorldTension!) return false;
    if (cond.maxWorldTension != null &&
        engine.worldTension > cond.maxWorldTension!) return false;

    if (cond.factionAtWar != null) {
      final f = engine.factions
          .where((f) => f.id.name == cond.factionAtWar)
          .firstOrNull;
      if (f == null || f.isAtWarWith.isEmpty) return false;
    }
    if (cond.factionNotAtWar != null) {
      final f = engine.factions
          .where((f) => f.id.name == cond.factionNotAtWar)
          .firstOrNull;
      if (f != null && f.isAtWarWith.isNotEmpty) return false;
    }
    if (cond.factionAlive != null) {
      final f = engine.factions
          .where((f) => f.id.name == cond.factionAlive)
          .firstOrNull;
      if (f == null || !f.isAlive) return false;
    }
    if (cond.factionDead != null) {
      final f = engine.factions
          .where((f) => f.id.name == cond.factionDead)
          .firstOrNull;
      if (f != null && f.isAlive) return false;
    }

    return true;
  }

  // ─────────────────────────────────────────────
  // WORLD EFFECTS UYGULAMA
  // Oyuncu seçim yaptıktan sonra GameManager çağırır
  // ─────────────────────────────────────────────

  static void applyWorldEffects(
    List<WorldEffect> effects,
    WorldEngine engine, {
    LordFaction? enemyLord,
  }) {
    for (final effect in effects) {
      // Dünya gerginliği — faksiyon bağımsız
      if (effect.worldTensionDelta != null) {
        engine.worldTension =
            (engine.worldTension + effect.worldTensionDelta!).clamp(0, 100);
      }

      if (effect.targetFaction == null) continue;

      // "enemyLord" sentinel → runtime'da çözülür
      final targetId = effect.targetFaction == 'enemyLord' && enemyLord != null
          ? enemyLord.name
          : effect.targetFaction!;

      final faction = engine.factions
          .where((f) => f.id.name == targetId && f.isAlive)
          .firstOrNull;
      if (faction == null) continue;

      if (effect.militaryPowerDelta != null) {
        faction.militaryPower += effect.militaryPowerDelta!;
      }
      if (effect.wealthDelta != null) {
        faction.wealth += effect.wealthDelta!;
      }
      if (effect.reputationDelta != null) {
        faction.reputation += effect.reputationDelta!;
      }
    }
  }
}
