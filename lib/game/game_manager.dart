import 'dart:math';
import '../data/pre_finale_events.dart';
import '../data/post_finale_events.dart';
import '../models/event.dart';
import '../models/game_flags.dart';
import '../models/lord_faction.dart';
import '../models/player.dart';

class GameManager {
  final Player player = Player();
  final GameFlags flags = GameFlags();
  final _rng = Random();

  // İsim havuzları
  static const _dostlar    = ['Elric', 'Torin', 'Aldric', 'Gareth', 'Doran'];
  static const _haytalar   = ['Caius', 'Varro', 'Aldus', 'Draven', 'Marro'];
  static const _tacirler   = ['Bolvir', 'Horath', 'Stennis', 'Fargus'];
  static const _komutanlar = ['Komutan Gregor', 'Komutan Davan', 'Komutan Uras'];

  late final String _dost, _hayta, _tacir, _komutan;

  // Olay listesi
  late List<GameEvent> _events;
  int _currentIndex = 0;

  // Çözümlenmiş metinler (her oyun başında hesaplanır)
  late List<String> _resolvedQuestions;
  late List<List<String>> _resolvedChoicetexts;

  // Tamamlanan event id'leri
  final Set<String> _completedIds = {};

  GameManager() {
    _dost    = _pick(_dostlar);
    _hayta   = _pick(_haytalar);
    _tacir   = _pick(_tacirler);
    _komutan = _pick(_komutanlar);

    _buildPreFinaleEvents();
  }

  String _pick(List<String> pool) => pool[_rng.nextInt(pool.length)];

  String _resolve(String text) => text
      .replaceAll('{dost}',    _dost)
      .replaceAll('{hayta}',   _hayta)
      .replaceAll('{tacir}',   _tacir)
      .replaceAll('{komutan}', _komutan);

  // ── PRE-FİNALE: yaşları random ata ──────────────────────────────────────
  void _buildPreFinaleEvents() {
    flags.phase = GamePhase.prefinale;

    final rawEvents = buildPreFinaleEvents();

    // Son event (yaş 20 finali) hep en sonda — sabit
    final finaleEvent = rawEvents.last;
    final pool = rawEvents.sublist(0, rawEvents.length - 1);

    // Yaş slotlarını karıştır: pool'daki her event farklı bir yaş alır
    // Slotlar: 7, 9, 11, 12, 13, 15, 16, 17, 18, 19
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

    // Yaşa göre sırala, finali sona ekle
    reassigned.sort((a, b) => a.triggerAge.compareTo(b.triggerAge));
    _events = [...reassigned, finaleEvent];

    _resolveAll();
  }

  // ── POST-FİNALE: lord seçildikten sonra havuz oluştur ───────────────────
  void beginPostFinale() {
    flags.phase = GamePhase.phase1;
    _completedIds.clear();
    _currentIndex = 0;
    _rebuildPostFinalePool();
  }

  void _rebuildPostFinalePool() {
    _updatePhase();

    _events = buildPostFinaleEvents()
        .where((e) {
          if (_completedIds.contains(e.id)) return false;
          if (e.lordOnly != null && e.lordOnly != flags.chosenLord) return false;
          if (e.phaseOnly != null && e.phaseOnly != flags.phase) return false;
          if (e.requiresFlag != null && !flags.has(e.requiresFlag!)) return false;
          if (e.excludesFlag != null && flags.has(e.excludesFlag!)) return false;
          return true;
        })
        .toList()
      ..sort((a, b) {
        final pCmp = b.priority.compareTo(a.priority);
        if (pCmp != 0) return pCmp;
        return a.triggerAge.compareTo(b.triggerAge);
      });

    _resolveAll();
    _currentIndex = 0;
  }

  void _updatePhase() {
    if (player.age < 25) {
      flags.phase = GamePhase.phase1;
    } else if (player.age < 33) {
      flags.phase = GamePhase.phase2;
    } else {
      flags.phase = GamePhase.phase3;
    }
  }

  void _resolveAll() {
    _resolvedQuestions  = [];
    _resolvedChoicetexts = [];
    for (final event in _events) {
      _resolvedQuestions.add(_resolve(event.randomQuestion()));
      _resolvedChoicetexts.add(
        event.choices.map((c) => _resolve(c.randomText())).toList(),
      );
    }
  }

  // ── GETTERS ─────────────────────────────────────────────────────────────
  bool get isFinished => _currentIndex >= _events.length;
  bool get isFinale   => flags.phase == GamePhase.prefinale &&
                         currentEvent.id == 'pre_finale_arena';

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

    // Prestige etkisi
    flags.prestige += choice.prestigeEffect;

    // Flag'leri set/clear et
    if (choice.setsFlag != null)   flags.set(choice.setsFlag!);
    if (choice.clearsFlag != null) flags.clear(choice.clearsFlag!);

    // Event tamamlandı
    _completedIds.add(event.id);

    if (flags.phase == GamePhase.prefinale) {
      _currentIndex++;
    } else {
      // Post-finale: havuzu yeniden filtrele, 1 yaş ilerle
      player.age++;
      _rebuildPostFinalePool();
    }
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
      // top 3 ile dene
      final rawSorted = player.rawStats.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      final top3 = rawSorted.take(3).map((e) => e.key).toSet();
      matches = LordFaction.values
          .where((l) => l.matchStats.intersection(top3).isNotEmpty)
          .toList();
    }

    // En fazla 3 lord göster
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
