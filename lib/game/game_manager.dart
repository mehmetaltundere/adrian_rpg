import 'dart:math';
import '../data/pre_finale_events.dart';
import '../data/post_finale_events.dart';
import '../models/event.dart';
import '../models/game_flags.dart';
import '../models/lord_faction.dart';
import '../models/player.dart';
import '../models/family.dart';
import 'package:uuid/uuid.dart';

class GameManager {
  final Player player = Player();
  final GameFlags flags = GameFlags();
  final _rng = Random();

  // Zaman Sistemi (MS 33 Başlangıcı)
  int currentYear = 33;
  int currentMonth = 1;
  int currentDay = 1;
  late int birthYear; // Karakterin doğduğu yıl (MS 33 - ilk event yaşı)

  // İsim havuzları
  static const _dostlar    = ['Elric', 'Torin', 'Aldric', 'Gareth', 'Doran'];
  static const _haytalar   = ['Caius', 'Varro', 'Aldus', 'Draven', 'Marro'];
  static const _tacirler   = ['Bolvir', 'Horath', 'Stennis', 'Fargus'];
  static const _komutanlar = ['Komutan Gregor', 'Komutan Davan', 'Komutan Uras'];
  static const _kadinIsimleri = ['Seraphina', 'Elara', 'Isolde', 'Lyra', 'Vespera', 'Elysia', 'Kaelia'];
  static const _cocukIsimleri = ['Valerian', 'Kael', 'Orion', 'Leo', 'Arthur', 'Gideon'];

  late final String _dost, _hayta, _tacir, _komutan;

  // Olay listesi
  late List<GameEvent> _events;
  int _currentIndex = 0;

  // Çözümlenmiş metinler (her oyun başında hesaplanır)
  late List<String> _resolvedQuestions;
  late List<List<String>> _resolvedChoicetexts;

  // Tamamlanan event id'leri
  final Set<String> _completedIds = {};

  // Dünya durumu
  int _postFinaleEventCount = 0;
  final List<String> worldNews = [];

  void clearWorldNews() => worldNews.clear();

  GameManager() {
    _dost    = _pick(_dostlar);
    _hayta   = _pick(_haytalar);
    _tacir   = _pick(_tacirler);
    _komutan = _pick(_komutanlar);

    _buildPreFinaleEvents();
    
    // Doğum yılını hesapla (oyun başladığında MS 33 ise ve ilk event yaşı X ise)
    if (_events.isNotEmpty) {
      birthYear = 33 - _events.first.triggerAge;
    } else {
      birthYear = 26; // Fallback (33 - 7)
    }
  }

  String _pick(List<String> pool) => pool[_rng.nextInt(pool.length)];

  String _resolve(String text, {GameEvent? event}) {
    String res = text
        .replaceAll('{dost}',    _dost)
        .replaceAll('{hayta}',   _hayta)
        .replaceAll('{tacir}',   _tacir)
        .replaceAll('{komutan}', _komutan);

    res = res.replaceAll('{wife_name}',
        flags.sessionWifeName ?? (flags.wives.isNotEmpty ? flags.wives.last.isim : 'Leydi Gizem'));

    res = res.replaceAll('{child_name}',
        flags.children.isNotEmpty ? flags.children.last.isim : 'Küçük Varis');

    if (flags.chosenLord != null) {
      res = res
          .replaceAll('{lord_name}',  flags.chosenLord!.displayName)
          .replaceAll('{lord_title}', '${flags.chosenLord!.displayName} Lord')
          .replaceAll('{lord_motto}', flags.chosenLord!.motto);
    }

    final enemy = event?.enemyLordForEvent;
    res = res
        .replaceAll('{enemy_lord_name}',  enemy?.displayName  ?? 'Düşman Lord')
        .replaceAll('{enemy_lord_motto}', enemy?.motto        ?? '...');

    final ally = event?.allyLordForEvent;
    res = res.replaceAll('{ally_lord_name}', ally?.displayName ?? 'Müttefik Lord');

    res = res.replaceAll('{dead_lord_name}',
        flags.deadLords.isNotEmpty ? flags.deadLords.last.displayName : 'Ölen Lord');

    final livingEnemies = LordFaction.values
        .where((l) => l != flags.chosenLord && !flags.deadLords.contains(l))
        .toList();
    res = res.replaceAll('{random_enemy_lord}',
        livingEnemies.isNotEmpty
            ? livingEnemies[_rng.nextInt(livingEnemies.length)].displayName
            : 'Düşman Lord');

    return res;
  }

  /// outcomeText gibi dış metinleri çözümlemek için public API
  String resolveText(String text, {GameEvent? event}) => _resolve(text, event: event);

  // ── PRE-FİNALE: yaşları random ata ──────────────────────────────────────
  void _buildPreFinaleEvents() {
    flags.phase = GamePhase.prefinale;

    final rawEvents = buildPreFinaleEvents();

    // Arena eventlerini (mutlak nokta) sona sabitliyoruz
    final arenaEvents = rawEvents.where((e) => e.id.startsWith('pre_finale_arena')).toList();
    final pool = rawEvents.where((e) => !e.id.startsWith('pre_finale_arena')).toList();

    // Yaş slotlarını karıştır: pool'daki her event farklı bir yaş alır
    final ageSlots = [7, 9, 11, 12, 13, 15, 16, 17, 18, 19];
    ageSlots.shuffle(_rng);

    // Pool'u karıştır (farklı sıra)
    final shuffledPool = List<GameEvent>.from(pool)..shuffle(_rng);

    // Her event'e yeni yaş ata (sadece temsil; gerçek yaş player.age'den okunur)
    final reassigned = <GameEvent>[];
    for (int i = 0; i < shuffledPool.length; i++) {
      final e = shuffledPool[i];
      final newAge = i < ageSlots.length ? ageSlots[i] : e.triggerAge;
      reassigned.add(GameEvent(
        id: e.id,
        triggerAge: newAge,
        baseAge: e.baseAge,
        title: e.title,
        questionVariations: e.questionVariations,
        choices: e.choices,
        priority: e.priority,
      ));
    }

    // Yaşa göre sırala, arena olaylarını (sırasıyla) sona ekle
    reassigned.sort((a, b) => a.triggerAge.compareTo(b.triggerAge));
    _events = [...reassigned, ...arenaEvents];

    _resolveAll();
  }

  // ── POST-FİNALE: lord seçildikten sonra havuz oluştur ───────────────────
  void beginPostFinale() {
    flags.phase = GamePhase.phase1;
    flags.gold += 500; // Şövalyelik altını
    flags.prestige += 10;
    player.overrideRutbe = 'Şövalye'; // Artık şövalye unvanını aldı
    _completedIds.clear();
    _currentIndex = 0;
    _rebuildPostFinalePool();
  }

  void _rebuildPostFinalePool() {
    _updatePhase();

    // Sıkı zincir varsa sadece o gruba ait olanları al
    final activeGroup = flags.activeChain;

    _events = buildPostFinaleEvents()
        .where((e) {
          if (_completedIds.contains(e.id)) return false;
          
          if (activeGroup != null) {
            if (e.chainGroup != activeGroup) return false;
            // Zincir içinde de requiresFlag / excludesFlag geçerli (koşullu zincir adımları için)
            if (e.requiresFlag != null && !flags.has(e.requiresFlag!)) return false;
            if (e.excludesFlag != null && flags.has(e.excludesFlag!)) return false;
            return true;
          } else {
            // Aktif zincir yoksa, zincire özel olan eventleri filtrele
            if (e.chainGroup != null && e.requiresFlag == null) return false; // Eğer bu bir zincir başlangıcı değilse dahil etme
          }

          if (e.lordOnly != null) {
            if (e.lordOnly != flags.chosenLord) return false;
            if (flags.deadLords.contains(e.lordOnly)) return false;
          }
          if (e.forbiddenChosenLord != null && e.forbiddenChosenLord == flags.chosenLord) return false;
          if (e.phaseOnly != null && e.phaseOnly != flags.phase) return false;
          if (e.requiresFlag != null && !flags.has(e.requiresFlag!)) return false;
          if (e.excludesFlag != null && flags.has(e.excludesFlag!)) return false;
          if (e.requiresAliveLords.any((l) => flags.deadLords.contains(l))) return false;
          if (e.requiresDeadLords.any((l) => !flags.deadLords.contains(l))) return false;
          if (e.minPrestige > 0 && flags.prestige < e.minPrestige) return false;
          if (e.minAge > 0 && player.age < e.minAge) return false;
          if (e.maxAge > 0 && player.age > e.maxAge) return false;
          return true;
        })
        .toList()
      ..shuffle(_rng) // Priority'si aynı olanları karıştır
      ..sort((a, b) {
        final pCmp = b.priority.compareTo(a.priority);
        if (pCmp != 0) return pCmp;
        return a.triggerAge.compareTo(b.triggerAge);
      });

    _resolveAll();
    _currentIndex = 0;
  }

  void _updatePhase() {
    if (player.age <= 30) {
      flags.phase = GamePhase.phase1;
    } else if (player.age <= 40) {
      flags.phase = GamePhase.phase2;
    } else {
      flags.phase = GamePhase.phase3;
    }
  }

  void _resolveAll() {
    _resolvedQuestions   = [];
    _resolvedChoicetexts = [];
    for (final event in _events) {
      _resolvedQuestions.add(_resolve(event.randomQuestion(), event: event));
      _resolvedChoicetexts.add(
        event.choices.map((c) => _resolve(c.randomText(), event: event)).toList(),
      );
    }
  }

  // ── GETTERS ─────────────────────────────────────────────────────────────
  bool get isFinished => _currentIndex >= _events.length;
  bool get isFinale   => flags.phase == GamePhase.prefinale &&
                         _currentIndex == _events.length - 1 &&
                         currentEvent.id.startsWith('pre_finale_arena');

  GameEvent get currentEvent    => _events[_currentIndex];
  int get currentIndex          => _currentIndex;
  int get totalEvents           => _events.length;
  String get currentQuestion    => _resolvedQuestions[_currentIndex];
  List<String> get currentChoiceTexts => _resolvedChoicetexts[_currentIndex];

  // ── SEÇİM İŞLE ──────────────────────────────────────────────────────────
  void processChoice(int choiceIndex) {
    final event  = currentEvent;
    final choice = event.choices[choiceIndex];

    // Stat etkilerini uygula
    player.applyStats(choice.statEffects);
    player.age = event.triggerAge;

    // Prestige, Gold, Tension etkisi
    flags.prestige += choice.prestigeEffect;
    flags.gold += choice.goldEffect;
    flags.tension += choice.tensionEffect;
    if (flags.tension < 0) flags.tension = 0; // Gerilim eksiye düşmesin

    // Flag'leri set/clear et
    if (choice.setsFlag != null) {
      flags.set(choice.setsFlag!);
      if (choice.setsFlag == 'isDead') {
        flags.isDead = true;
      } else if (choice.setsFlag == 'add_wife') {
        flags.wives.add(Wife(id: const Uuid().v4(), isim: _pick(_kadinIsimleri), kaynak: 'generic'));
      } else if (choice.setsFlag == 'add_child') {
        flags.children.add(Child(id: const Uuid().v4(), isim: _pick(_cocukIsimleri), anneId: flags.wives.isNotEmpty ? flags.wives.last.id : 'bilinmiyor', dogumYili: currentYear));
      } else if (choice.setsFlag!.startsWith('kill_lord_')) {
        // Örn: kill_lord_Ahmet
        final lordName = choice.setsFlag!.replaceFirst('kill_lord_', '');
        for (var lord in LordFaction.values) {
          if (lord.name == lordName) {
            flags.deadLords.add(lord);
          }
        }
      }
    }
    if (choice.clearsFlag != null) flags.clear(choice.clearsFlag!);

    // setsFlag2 — yardımcı flag (chain_ mantığı uygulanmaz)
    if (choice.setsFlag2 != null) {
      flags.set(choice.setsFlag2!);
      if (choice.setsFlag2 == 'add_wife') {
        flags.wives.add(Wife(id: const Uuid().v4(), isim: _pick(_kadinIsimleri), kaynak: 'generic'));
      } else if (choice.setsFlag2 == 'add_child') {
        flags.children.add(Child(id: const Uuid().v4(), isim: _pick(_cocukIsimleri), anneId: flags.wives.isNotEmpty ? flags.wives.last.id : 'bilinmiyor', dogumYili: currentYear));
      }
    }

    // Aktif zincir yönetimi
    if (choice.setsFlag != null && choice.setsFlag!.startsWith('chain_')) {
      flags.activeChain = choice.setsFlag;
    }
    if (choice.clearsFlag != null && choice.clearsFlag!.startsWith('chain_')) {
      if (flags.activeChain == choice.clearsFlag) flags.activeChain = null;
    }

    // Event tamamlandı (Eğer generic değilse)
    if (!event.id.startsWith('generic_')) {
      _completedIds.add(event.id);
    }

    if (flags.isDead) return;

    if (flags.phase == GamePhase.prefinale) {
      _currentIndex++;
    } else {
      // Post-finale: havuzu yeniden filtrele, 1 yaş ilerle
      if (flags.activeChain == null) player.age++;
      _rebuildPostFinalePool();
      _postFinaleEventCount++;
      if (_postFinaleEventCount % 3 == 0) _worldTick();
    }
  }

  // ── DÜNYA DURUMU TURU ────────────────────────────────────────────────────
  void _worldTick() {
    for (final lord in LordFaction.values) {
      if (flags.deadLords.contains(lord)) continue;

      final dmg = _rng.nextInt(3) + 1;
      final newHp = (flags.lordSaglik[lord]! - dmg).clamp(0, 100);
      flags.lordSaglik[lord] = newHp;

      if (newHp <= 0) {
        flags.deadLords.add(lord);
        worldNews.add('${lord.displayName} artık bu dünyada değil.');
      }
    }

    // %15 ihtimalle lord savaşı
    if (_rng.nextDouble() < 0.15) {
      final living = LordFaction.values
          .where((l) => !flags.deadLords.contains(l))
          .toList();
      if (living.length >= 2) {
        living.shuffle(_rng);
        final saldiran = living[0];
        final hedef    = living[1];

        flags.lordGuc[saldiran] =
            (flags.lordGuc[saldiran]! - _rng.nextInt(10) - 5).clamp(0, 100);
        final yeniHp =
            (flags.lordSaglik[hedef]! - _rng.nextInt(20) - 10).clamp(0, 100);
        flags.lordSaglik[hedef] = yeniHp;

        worldNews.add('${saldiran.displayName} ile ${hedef.displayName} arasında çatışma!');

        if (yeniHp <= 0) {
          flags.deadLords.add(hedef);
          worldNews.add('${hedef.displayName} savaşta hayatını kaybetti!');
        }
      }
    }
  }

  void resetGame() {
    player.statMap.updateAll((key, value) => 0);
    player.age = 0;
    
    flags.phase = GamePhase.prefinale;
    flags.chosenLord = null;
    flags.prestige = 0;
    flags.gold = 0;
    flags.tension = 0;
    flags.isKing = false;
    flags.wivesCount = 0;
    flags.activeChain = null;
    flags.isDead = false;
    flags.clearAll();
    
    _completedIds.clear();
    _currentIndex = 0;
    _postFinaleEventCount = 0;
    worldNews.clear();

    _buildPreFinaleEvents();
  }

  // ── LORD EŞLEŞTİRME (finale için) ───────────────────────────────────────
  /// Player'ın top 2 stat'ına göre eşleşen lordları döndürür.
  /// En az 1 eşleşme şartı. Yoksa top 3 kullanılır.
  List<LordFaction> get matchingLords {
    final top2 = player.topTwoStatKeys.toSet();
    var matches = LordFaction.values
        .where((l) => l.matchStats.intersection(top2).isNotEmpty)
        .toList();

    if (matches.isEmpty) {
      final rawSorted = player.rawStats.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      final top3 = rawSorted.take(3).map((e) => e.key).toSet();
      matches = LordFaction.values
          .where((l) => l.matchStats.intersection(top3).isNotEmpty)
          .toList();
    }

    // En çok eşleşen lord en üste — enum sırası yerine puan sırası
    matches.sort((a, b) {
      final aScore = a.matchStats.intersection(top2).length;
      final bScore = b.matchStats.intersection(top2).length;
      return bScore.compareTo(aScore);
    });

    if (matches.length > 3) matches = matches.sublist(0, 3);
    return matches;
  }

  /// Lord seç (FinaleScreen'den çağrılır)
  void chooseLord(LordFaction lord) {
    flags.chosenLord = lord;
  }

  // Result ekranı için
  Map<String, String> get lordDescriptions => {
    for (final l in LordFaction.values) l.displayName: l.description,
  };
  Map<String, String> get lordMottoes => {
    for (final l in LordFaction.values) l.displayName: l.motto,
  };
  String get assignedLord => flags.chosenLord?.displayName ?? 'Belirsiz';
}
