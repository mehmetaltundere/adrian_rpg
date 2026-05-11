import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../veriler/dinamik_olaylar.dart';
import '../oyun/oyun_yoneticisi.dart';
import '../modeller/secim.dart';
import '../modeller/olay.dart';
import '../servisler/kayit_yukleme_servisi.dart';
import 'oyun_yoneticisi_saglaticisi.dart';
import 'oyuncu_saglaticisi.dart';
import 'dunya_motoru_saglaticisi.dart';

/// Oyuncunun karşısındaki aktif event'in değiştirilemez snapshot'ı.
class EventFlowState {
  final GameEvent? currentEvent;
  final String resolvedQuestion;
  final List<String> resolvedChoiceTexts;
  final bool isLocked;
  final String? lastOutcomeText;

  const EventFlowState({
    this.currentEvent,
    this.resolvedQuestion = '',
    this.resolvedChoiceTexts = const [],
    this.isLocked = false,
    this.lastOutcomeText,
  });

  bool get hasEvent => currentEvent != null;

  EventFlowState copyWith({
    GameEvent? currentEvent,
    String? resolvedQuestion,
    List<String>? resolvedChoiceTexts,
    bool? isLocked,
    String? lastOutcomeText,
  }) {
    return EventFlowState(
      currentEvent:        currentEvent ?? this.currentEvent,
      resolvedQuestion:    resolvedQuestion ?? this.resolvedQuestion,
      resolvedChoiceTexts: resolvedChoiceTexts ?? this.resolvedChoiceTexts,
      isLocked:            isLocked ?? this.isLocked,
      lastOutcomeText:     lastOutcomeText ?? this.lastOutcomeText,
    );
  }
}

class EventFlowNotifier extends Notifier<EventFlowState> {
  GameManager get _gm => ref.read(gameManagerProvider);

  int _lastDynamicAge = -99; // trigger cooldown

  @override
  EventFlowState build() {
    ref.listen<WorldEngineState>(worldEngineProvider, (_, __) {
      // processChoice devam ederken (isLocked) veya outcome gösterilirken tetikleme
      if (!state.isLocked && state.lastOutcomeText == null) {
        state = _buildCurrentState();
      }
    });
    return _buildCurrentState();
  }

  /// Yeni event çekme işlemini tetikler.
  /// game_screen.dart'ta outcome ekranı geçildikten sonra çağrılmalıdır.
  void fetchNextEvent() {
    state = state.copyWith(isLocked: false);
    state = _buildCurrentState();
  }

  // ─────────────────────────────────────────────────────────
  // EVENT HAVUZU FİLTRELEME
  // GameManager'ın kendi filtresi + worldConditions engine filtresi
  // ─────────────────────────────────────────────────────────

  EventFlowState _buildCurrentState() {
    final gm = _gm;
    if (gm.flags.isDead) return const EventFlowState();

    final worldEngine = ref.read(worldEngineProvider.notifier).engine;

    // ADIM 1: Haber Kesici — kral olunca dünya haberleri interrupt etmez
    if (worldEngine.newsQueue.isNotEmpty && !gm.flags.isDead) {
      if (gm.flags.isKing) {
        worldEngine.newsQueue.clear();
      } else {
        final allNews = worldEngine.newsQueue.join('\n\n');
        return EventFlowState(
          currentEvent: GameEvent(
            id: 'news_interceptor',
            baseAge: gm.player.age,
            triggerAge: gm.player.age,
            title: 'DÜNYADAN HABERLER',
            questionVariations: [allNews],
            choices: [Choice(textVariations: ['Devam Et'], statEffects: {}, statLabel: '')],
          ),
          resolvedQuestion: allNews,
          resolvedChoiceTexts: ['Devam Et'],
        );
      }
    }

    // ADIM 1.5: WorldEngine Trigger → sadece post-finale, kral değilse, cooldown
    if (worldEngine.triggers.isNotEmpty) {
      if (gm.flags.isKing) {
        // Kral: lord-bağımlı "senin lordun ne yaparsın" soruları geçersiz
        worldEngine.triggers.clear();
      } else {
        final age = gm.player.age;
        if (age - _lastDynamicAge >= 2) {
          // İlk geçerli trigger'ı al, geri kalanı temizle
          GameEvent? dynamicEvent;
          while (worldEngine.triggers.isNotEmpty && dynamicEvent == null) {
            final trigger = worldEngine.triggers.removeAt(0);
            dynamicEvent = DynamicEventFactory.build(trigger, gm);
          }
          worldEngine.triggers.clear();
          if (dynamicEvent != null) {
            _lastDynamicAge = age;
            return EventFlowState(
              currentEvent: dynamicEvent,
              resolvedQuestion: gm.resolveText(dynamicEvent.randomQuestion(), event: dynamicEvent),
              resolvedChoiceTexts: dynamicEvent.choices
                  .map((c) => gm.resolveText(c.randomText(), event: dynamicEvent))
                  .toList(),
            );
          }
        } else {
          worldEngine.triggers.clear();
        }
      }
    }

    // ADIM 2: Mevcut event'i al ve WorldConditions'ı kontrol et
    final event = gm.currentEvent;
    final engineNotifier = ref.read(worldEngineProvider.notifier);

    if (gm.isFinished || !engineNotifier.checkConditions(event.worldConditions)) {
      return _buildFallbackState(gm);
    }

    // Metinleri ŞİMDİ çöz ve state'e zımbala
    final resolvedQ = gm.currentQuestion;
    final resolvedC = gm.currentChoiceTexts;

    return EventFlowState(
      currentEvent:        event,
      resolvedQuestion:    resolvedQ,
      resolvedChoiceTexts: resolvedC,
    );
  }

  EventFlowState _buildFallbackState(GameManager gm) {
    return EventFlowState(
      currentEvent: GameEvent(
        id: 'fallback_silent',
        baseAge: gm.player.age,
        triggerAge: gm.player.age,
        title: 'Sessiz Aylar',
        questionVariations: ['Kıtada geçici bir sükunet hakim. Günler sıradan işlerle geçiyor...'],
        choices: [
          Choice(
            textVariations: ['Beklemeye devam et'],
            statEffects: {},
            statLabel: '',
            outcomeText: 'Zaman yavaşça akıyor.',
          )
        ],
      ),
      resolvedQuestion: 'Kıtada geçici bir sükunet hakim. Günler sıradan işlerle geçiyor...',
      resolvedChoiceTexts: ['Beklemeye devam et'],
    );
  }

  // ─────────────────────────────────────────────────────────
  // KELEBEK ETKİSİ ZİNCİRİ — Seçim sonrası akış
  // ─────────────────────────────────────────────────────────

  Future<void> processChoice(int choiceIndex) async {
    final event = state.currentEvent;
    if (event == null || state.isLocked) return;

    // UI'ı kilitle (Metinlerin değişmesini engelle)
    state = state.copyWith(isLocked: true);

    // Haber kesici veya fallback işlemleri
    if (event.id == 'news_interceptor') {
      ref.read(worldEngineProvider.notifier).engine.newsQueue.clear();
      state = const EventFlowState(); // outcome yok, direkt devam
      return;
    }
    
    if (event.id == 'fallback_silent') {
      _gm.player.age++;
      _gm.currentYear++;
      _gm.refreshPoolAfterLoad();
      state = state.copyWith(isLocked: false, lastOutcomeText: 'Zaman yavaşça akıyor.');
      return;
    }

    if (event.id.startsWith('dynamic_')) {
      if (choiceIndex >= event.choices.length) { state = state.copyWith(isLocked: false); return; }
      final choice = event.choices[choiceIndex];
      _gm.player.applyStats(choice.statEffects);
      _gm.flags.prestige += choice.prestigeEffect;
      _gm.flags.gold = (_gm.flags.gold + choice.goldEffect).clamp(0, 99999);
      _gm.flags.tension = (_gm.flags.tension + choice.tensionEffect).clamp(0, 100);
      if (choice.worldEffects.isNotEmpty) {
        ref.read(worldEngineProvider.notifier).applyEffects(choice.worldEffects, enemyLord: event.enemyLordForEvent);
      }
      ref.read(worldEngineProvider.notifier).tick(currentYear: _gm.currentYear);
      ref.read(playerProvider.notifier).refresh();
      final outcome = _gm.resolveText(choice.outcomeText ?? 'Karar verildi.', event: event);
      state = state.copyWith(lastOutcomeText: outcome, isLocked: false);
      SaveLoadService.saveGame(_gm);
      return;
    }

    if (choiceIndex >= event.choices.length) return;

    final choice = event.choices[choiceIndex];

    // ADIM 1: Oyun mantığını güncelle (Flags, Stats, Player Age)
    _gm.processChoice(choiceIndex);

    // ADIM 2: World Engine Etkileri ve Tick
    if (choice.worldEffects.isNotEmpty) {
      ref.read(worldEngineProvider.notifier).applyEffects(
        choice.worldEffects,
        enemyLord: event.enemyLordForEvent,
      );
    }
    ref.read(worldEngineProvider.notifier).tick(currentYear: _gm.currentYear);

    // ADIM 3: Player Provider Yenile
    ref.read(playerProvider.notifier).refresh();

    // ADIM 4: Sadece Outcome ekle (currentEvent ve resolved metinler SABİT kalır)
    final outcome = _resolveOutcome(choice, event);
    state = state.copyWith(
      lastOutcomeText: outcome,
      isLocked: false, // İşlem bitti, kilidi aç (UI animasyonu sonrası fetchNextEvent de açacak)
    ); 
  }

  String? _resolveOutcome(Choice choice, GameEvent event) {
    final raw = _gm.lastChoiceFailed ? choice.failOutcomeText : choice.outcomeText;
    if (raw == null) return null;
    return _gm.resolveText(raw, event: event); // GameManager'ın resolver'ı
  }

  /// Oyun baştan başladığında veya kayıt yüklendiğinde state'i sıfırla.
  void reset() {
    _lastDynamicAge = -99;
    state = _buildCurrentState();
  }
}

final eventFlowProvider =
    NotifierProvider<EventFlowNotifier, EventFlowState>(EventFlowNotifier.new);
