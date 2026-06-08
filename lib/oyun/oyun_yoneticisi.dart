import 'dart:math';
import '../veriler/final_oncesi_olaylar.dart';
import '../veriler/final_sonrasi_olaylar.dart';
import '../modeller/olay.dart';
import '../modeller/oyun_bayraklari.dart';
import '../modeller/lord_hanedanligi.dart';
import '../modeller/oyuncu.dart';
import '../modeller/aile.dart';
import '../modeller/secim.dart';
import 'package:uuid/uuid.dart';
import '../servisler/ses_servisi.dart';
import '../servisler/kayit_yukleme_servisi.dart';
import '../motor/dunya_motoru.dart';

/// Oyunun ana akışını, zamanını, olaylarını ve dünya durumunu yöneten temel oyun motoru sınıfı.
class GameManager {
  final Player player = Player();
  final GameFlags flags = GameFlags();
  final _rng = Random();
  WorldEngine? worldEngine;

  // Zaman Sistemi (MS 33 Başlangıcı)
  int currentYear = 32;
  int currentMonth = 10;
  int currentDay = 1;
  late int birthYear; // Karakterin doğduğu yıl (MS 33 - ilk event yaşı)

  // İsim havuzları
  static const _dostlar    = ['Elric', 'Torin', 'Aldric', 'Gareth', 'Doran'];
  static const _haytalar   = ['Caius', 'Varro', 'Aldus', 'Draven', 'Marro'];
  static const _tacirler   = ['Bolvir', 'Horath', 'Stennis', 'Fargus'];
  static const _komutanlar = ['Komutan Gregor', 'Komutan Davan', 'Komutan Uras'];
  static const _kadinIsimleriGeneric = ['Seraphina', 'Elara', 'Isolde', 'Lyra', 'Vespera', 'Elysia', 'Kaelia'];
  static const _cocukIsimleriGeneric = ['Valerian', 'Kael', 'Orion', 'Leo', 'Arthur', 'Gideon'];

  // Lord'a özel isim havuzları (marriage_system.md'den)
  static const Map<LordFaction, List<String>> _lordWifeNames = {
    LordFaction.musakkaan: ['Yıldız', 'Demirkız', 'Ayça', 'Tunç'],
    LordFaction.kizilSafakUgur: ['Şafak', 'Nurgül', 'Hafsa', 'Leyla'],
    LordFaction.demirYurekOsmaniye: ['Dağca', 'Kahriye', 'Çelik', 'Demra'],
    LordFaction.gonulcelenAhmet: ['İnci', 'Bade', 'Reyhan', 'Sema'],
    LordFaction.deliMehmet: ['Alevşen', 'Kıvılcım', 'Azer', 'Cehennem'],
    LordFaction.yigitKralKatili: ['Gölge', 'Melis', 'Mert', 'Hilal'],
    LordFaction.kankusturanEmir: ['Demir', 'Kaya', 'Taşkın', 'Zalime'],
  };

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
  final List<String> newsQueue = [];

  // Son olay geçmişi (son 5 event, UI için)
  final List<String> eventHistory = [];

  void addNews(String news) {
    newsQueue.add(news);
  }

  void clearWorldNews() => worldNews.clear();

  Set<String> getCompletedIds() => _completedIds;
  void setCompletedIds(List<String> ids) {
    _completedIds.clear();
    _completedIds.addAll(ids);
  }

  void refreshPoolAfterLoad() {
    _rebuildPostFinalePool();
  }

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

  /// Metinlerdeki {isim}, {kral_adi} gibi dinamik tagleri (etiketleri) 
  /// oyunun anlık durumuyla (GameFlags) değiştirir.
  String _resolve(String text, {GameEvent? event}) {
    String res = text
        .replaceAll('{dost}',    _dost)
        .replaceAll('{hayta}',   _hayta)
        .replaceAll('{tacir}',   _tacir)
        .replaceAll('{komutan}', _komutan);

    res = res.replaceAll('{wife_name}',
        flags.sessionWifeName ?? (flags.wives.isNotEmpty ? flags.wives.last.isim : 'Leydi Gizem'));

    // {child_name}/{child_age}: önce veliaht, yoksa en büyük (first) çocuk
    final refChild = flags.children.isNotEmpty
        ? (flags.heir ?? flags.children.first)
        : null;
    res = res.replaceAll('{child_name}', refChild?.isim ?? 'Küçük Varis');
    if (refChild != null) {
      final childAge = currentYear - refChild.dogumYili;
      res = res.replaceAll('{child_age}', childAge > 0 ? '$childAge' : '1');
    } else {
      res = res.replaceAll('{child_age}', '?');
    }

    // Eş yaşı: başlangıç tahmini (evlilik yılı + 25 = yaklaşık yaş)
    if (flags.wives.isNotEmpty) {
      final wifeAge = currentYear - flags.wives.last.evlilikYili + 25;
      res = res.replaceAll('{wife_age}', wifeAge > 0 ? '$wifeAge' : '25');
    } else {
      res = res.replaceAll('{wife_age}', '?');
    }

    // Kral olunca {lord_name} = kendi krallığı; ölüyse "Merhum X"; değilse hanedanlık adı
    if (flags.chosenLord != null) {
      final lordIsDead = flags.deadLords.contains(flags.chosenLord);
      final lordNameStr = flags.isKing
          ? (flags.kingdomName ?? flags.chosenLord!.kingdomTitle)
          : (lordIsDead
              ? 'Merhum ${flags.chosenLord!.hanedanlik}'
              : flags.chosenLord!.hanedanlik);
      res = res
          .replaceAll('{lord_name}',  lordNameStr)
          .replaceAll('{lord_title}', flags.isKing ? 'Krallığın' : '${flags.chosenLord!.hanedanlik}')
          .replaceAll('{lord_motto}', flags.chosenLord!.motto)
          .replaceAll('{death_flavor}', flags.chosenLord!.deathFlavor)
          .replaceAll('{personality_prefix}', flags.isKing ? '' : flags.chosenLord!.personalityPrefix);
    } else {
      res = res
          .replaceAll('{lord_name}', 'Hanedanlığın')
          .replaceAll('{lord_title}', 'Efendin')
          .replaceAll('{lord_motto}', '...')
          .replaceAll('{death_flavor}', 'Karanlık bir infazla hayatın son buldu.')
          .replaceAll('{personality_prefix}', '');
    }

    final enemy = event?.enemyLordForEvent;
    // Ölen lord düşman olarak gösterilmesin
    final enemyAlive = enemy != null && !flags.deadLords.contains(enemy);
    res = res
        .replaceAll('{enemy_lord_name}',  enemyAlive ? enemy.hanedanlik  : 'Düşman Hanedanlık')
        .replaceAll('{enemy_lord_motto}', enemyAlive ? enemy.motto        : '...');

    final ally = event?.allyLordForEvent;
    res = res.replaceAll('{ally_lord_name}', ally?.hanedanlik ?? 'Müttefik Hanedanlık');

    res = res.replaceAll('{dead_lord_name}',
        flags.deadLords.isNotEmpty ? flags.deadLords.last.hanedanlik : 'Ölen Hanedanlık');

    final livingEnemies = LordFaction.values
        .where((l) => l != flags.chosenLord && !flags.deadLords.contains(l))
        .toList();
    res = res.replaceAll('{random_enemy_lord}',
        livingEnemies.isNotEmpty
            ? livingEnemies[_rng.nextInt(livingEnemies.length)].hanedanlik
            : 'Düşman Hanedanlık');

    return res;
  }

  /// Metinlerdeki {dost}, {kral_ismi} gibi değişkenleri gerçek isimlerle değiştirir.
  /// outcomeText gibi dış metinleri çözümlemek için public API
  String resolveText(String text, {GameEvent? event}) => _resolve(text, event: event);

  // ── PRE-FİNALE: yaşları random ata ──────────────────────────────────────
  void _buildPreFinaleEvents() {
    flags.phase = GamePhase.prefinale;

    final rawEvents = buildPreFinaleEvents();

    // Arena eventlerini (mutlak nokta) sona sabitliyoruz
    final arenaEvents = rawEvents.where((e) => e.id.startsWith('pre_finale_arena')).toList();
    final pool = rawEvents.where((e) => !e.id.startsWith('pre_finale_arena')).toList();

    // Pool'u karıştır (farklı sıra)
    final shuffledPool = List<GameEvent>.from(pool)..shuffle(_rng);

    // Yaş slotlarını dinamik oluştur: temel set + boşluklar doldurulur (pool büyüklüğüne göre)
    final ageSlots = <int>[7, 9, 11, 12, 13, 15, 16, 17, 18, 19];
    if (shuffledPool.length > ageSlots.length) {
      final used = ageSlots.toSet();
      for (int a = 7; a <= 19 && ageSlots.length < shuffledPool.length; a++) {
        if (used.add(a)) ageSlots.add(a);
      }
    }
    ageSlots.shuffle(_rng);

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
  /// Lord seçimi yapıldıktan sonraki ilk aşamayı başlatır ve yeni olay havuzunu oluşturur.
  /// Hikayenin ilk bölümü (pre-finale) bittikten sonra,
  /// oyunu sonsuz döngü (post-finale) aşamasına geçirir.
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
            // Zincir aktifse sadece o zincirin parçalarını göster
            if (e.chainGroup != activeGroup) return false;
            // Zincir içinde de requiresFlag / excludesFlag geçerli (koşullu zincir adımları için)
            if (e.requiresFlag != null && !flags.has(e.requiresFlag!)) return false;
            if (e.excludesFlag != null && flags.has(e.excludesFlag!)) return false;
            return true;
          } else {
            // Aktif zincir yoksa, chainGroup olan HİÇBİR event gösterilmez
            if (e.chainGroup != null) return false;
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
          if (e.minGold > 0 && flags.gold < e.minGold) return false;
          if (e.maxTension > 0 && flags.tension > e.maxTension) return false;
          if (e.minAge > 0 && player.age < e.minAge) return false;
          if (e.maxAge > 0 && player.age > e.maxAge) return false;

          // Yaş ilerlemesi kontrolü: Sadece gelecekteki veya şu anki yaş olaylarını gör
          // (Eğer aktif bir zincir parçası değilse)
          if (activeGroup == null && e.triggerAge < player.age) return false;

          return true;
        })
        .toList()
      ..shuffle(_rng) // Priority'si aynı olanları karıştır
      ..sort((a, b) {
        final ageCmp = a.triggerAge.compareTo(b.triggerAge);
        if (ageCmp != 0) return ageCmp;
        return b.priority.compareTo(a.priority);
      });

    // Tansiyon bant filtresi: kritik gerilim (≥81) → sadece kriz eventleri
    if (flags.tension >= 81 && flags.phase != GamePhase.prefinale && activeGroup == null) {
      final crisisPool = _events.where((e) =>
        e.id.contains('kriz') ||
        e.requiresFlag == 'kritik_gerilim' ||
        e.requiresFlag == 'yuksek_gerilim' ||
        e.choices.any((c) => c.tensionEffect < -5)
      ).toList();
      if (crisisPool.isNotEmpty) _events = crisisPool;
    }

    // Aktif zincir varsa ama havuz boşsa, zinciri otomatik kapat ve yeniden filtrele
    if (activeGroup != null && _events.isEmpty) {
      flags.activeChain = null;
      _rebuildPostFinalePool();
      return;
    }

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
  bool get isFinished => _events.isEmpty || _currentIndex >= _events.length;
  bool get isFinale   => flags.phase == GamePhase.prefinale && _events.isNotEmpty && _currentIndex >= _events.length - 1;
  bool get isArena    => flags.phase == GamePhase.prefinale &&
                         _currentIndex == _events.length - 1 &&
                         currentEvent.id.startsWith('pre_finale_arena');

  GameEvent get currentEvent {
    if (newsQueue.isNotEmpty) {
      return GameEvent(
        id: 'news_event',
        baseAge: player.age,
        triggerAge: player.age,
        title: 'Kıtadan Haberler',
        questionVariations: [newsQueue.first],
        choices: [
          Choice(textVariations: ['Devam Et'], statEffects: {}, statLabel: '', outcomeText: 'Zaman durmuyor...')
        ],
      );
    }
    if (_events.isEmpty || _currentIndex >= _events.length) {
      return GameEvent(
        id: 'filler_event',
        baseAge: player.age,
        triggerAge: player.age,
        title: 'Sessiz Bir Dönem',
        questionVariations: ['Aylar sessizce akıp geçiyor. Ne bir savaş ne de bir fırtına... Sadece bekleyiş.'],
        choices: [
          Choice(textVariations: ['Zamanın geçmesini izle'], statEffects: {}, statLabel: '', outcomeText: 'Günler birbirini kovalıyor.')
        ],
      );
    }
    return _events[_currentIndex];
  }
  int get currentIndex          => _currentIndex;
  int get totalEvents           => _events.length;
  String get currentQuestion {
    if (newsQueue.isNotEmpty) return newsQueue.first;
    if (_events.isEmpty || _currentIndex >= _events.length) {
      return 'Aylar sessizce akıp geçiyor. Ne bir savaş ne de bir fırtına... Sadece bekleyiş.';
    }
    return _resolvedQuestions[_currentIndex];
  }
  
  List<String> get currentChoiceTexts {
    if (newsQueue.isNotEmpty) return ['Devam Et'];
    if (_events.isEmpty || _currentIndex >= _events.length) {
      return ['Zamanın geçmesini izle'];
    }
    return _resolvedChoicetexts[_currentIndex];
  }

  bool lastChoiceFailed = false;

  /// Oyuncunun yaptığı seçimi işler, yetenek veya altın güncellemelerini yapar ve sonraki olaya geçer.
  /// Oyuncunun seçtiği şıkkı (Choice) işler. Oyuncunun yeteneklerini (statlar) günceller,
  /// gerekli bayrakları (flags) açar ve Dünya Motorunun bir tur dönmesini (worldTick) sağlar.
  void processChoice(int choiceIndex) {
    if (newsQueue.isNotEmpty) {
      newsQueue.removeAt(0);
      SaveLoadService.saveGame(this);
      return;
    }

    final event  = currentEvent;
    final choice = event.choices[choiceIndex];
    lastChoiceFailed = false;

    // Başarı ihtimali kontrolü
    if (choice.successChance != null) {
      if (_rng.nextDouble() > choice.successChance!) {
        lastChoiceFailed = true;
      }
    }

    // Stat etkilerini uygula — sadece pre-finale aşamasında (20 yaş arası karakteri şekillendirir)
    if (!lastChoiceFailed) {
      if (flags.phase == GamePhase.prefinale) {
        player.applyStats(choice.statEffects); // Post-finale'de statlar sabit
      }
      flags.prestige += choice.prestigeEffect;
      flags.gold += choice.goldEffect;
      flags.tension += choice.tensionEffect;
    } else {
      // On failure: positive tensionEffect is doubled (penalty); negative is zeroed (no reward)
      flags.tension += choice.tensionEffect > 0 ? choice.tensionEffect * 2 : 0;
    }

    // Post-finale'de yaşı regrese etmemek için sadece pre-finale'de triggerAge'e kilitle
    if (flags.phase == GamePhase.prefinale) {
      player.age = event.triggerAge;
    }
    if (flags.tension < 0) flags.tension = 0;

    // Post-finale: her zincir dışı eventte gerilim 3 azalır (doğal yatışma)
    if (flags.phase != GamePhase.prefinale && flags.activeChain == null) {
      flags.tension = (flags.tension - 3).clamp(0, 200);
    }

    // Altın tabanı: -1000'in altına düşmez; borç flagı
    if (flags.gold < -1000) flags.gold = -1000;
    if (flags.gold < 0) {
      flags.set('altin_borclu');
    } else {
      flags.clear('altin_borclu');
    }

    // Gerilim eşikleri
    if (flags.tension >= 70) {
      flags.set('yuksek_gerilim');
    } else {
      flags.clear('yuksek_gerilim');
    }
    if (flags.tension >= 90) {
      flags.set('kritik_gerilim');
    } else {
      flags.clear('kritik_gerilim');
    }

    // SFX Oynat
    AudioService().playSFX('audio/click.mp3');

    // Flag'leri set/clear et (Başarı/Başarısızlık ayrımıyla)
    final flagToSet = lastChoiceFailed ? choice.failSetsFlag : choice.setsFlag;
    final dReason = lastChoiceFailed ? choice.failDeathReason : choice.deathReason;

    if (flagToSet != null) {
      flags.set(flagToSet);
      if (flagToSet == 'isDead') {
        flags.isDead = true;
        flags.deathReason = dReason != null ? _resolve(dReason, event: event) : null;
      } else if (flagToSet == 'add_wife') {
        _generateWife(event);
      } else if (flagToSet == 'add_child') {
        _generateChild();
        if (flags.children.length >= 3) flags.set('uc_cocuk_var');
      } else if (flagToSet == 'make_king') {
        flags.isKing = true;
        player.overrideRutbe = 'Kral';
        if (flags.wives.isNotEmpty) flags.set('es_kralic');
      } else if (flagToSet == 'veliaht_buyuk') {
        final living = flags.children.where((c) => c.hayatta && !c.gizli).toList();
        if (living.isNotEmpty) {
          flags.veliahtId = living.first.id;
        } else {
          flags.clear(flagToSet);
        }
      } else if (flagToSet == 'veliaht_yetenekli') {
        final living = flags.children.where((c) => c.hayatta && !c.gizli).toList();
        if (living.isNotEmpty) {
          flags.veliahtId = living.reduce((a, b) {
            final tA = a.statlar.values.fold(0, (s, v) => s + v);
            final tB = b.statlar.values.fold(0, (s, v) => s + v);
            return tA >= tB ? a : b;
          }).id;
        } else {
          flags.clear(flagToSet);
        }
      } else if (flagToSet == 'veliaht_kucuk') {
        final living = flags.children.where((c) => c.hayatta && !c.gizli).toList();
        if (living.length >= 2) {
          flags.veliahtId = living.last.id;
        } else {
          flags.clear(flagToSet);
        }
      } else if (flagToSet.startsWith('kill_lord_')) {
        final lordName = flagToSet.replaceFirst('kill_lord_', '');
        for (var lord in LordFaction.values) {
          if (lord.name == lordName) {
            flags.deadLords.add(lord);
          }
        }
      }
    }
    
    if (choice.clearsFlag != null) {
      if (!lastChoiceFailed || choice.clearsFlag!.startsWith('chain_')) {
        flags.clear(choice.clearsFlag!);
      }
    }

    // setsFlag2 — yardımcı flag (chain_ mantığı uygulanmaz)
    if (choice.setsFlag2 != null) {
      flags.set(choice.setsFlag2!);
      if (choice.setsFlag2 == 'add_wife') {
        _generateWife(event);
      } else if (choice.setsFlag2 == 'add_child') {
        _generateChild();
      } else if (choice.setsFlag2 == 'taht_savaşla_alindi' || choice.setsFlag2 == 'taht_satınla_alindi') {
        flags.set('taht_ele_gecirildi');
      }
    }

    // Taht Krizi: bağlı olunan lord öldü — state'e yansıt
    if (event.id == 'p2_taht_krizi_baslangic' && flags.chosenLord != null && flagToSet == 'chain_throne_crisis') {
      _killLord(flags.chosenLord!, 'taht krizi');
    }

    // Aktif zincir yönetimi
    if (choice.setsFlag != null && choice.setsFlag!.startsWith('chain_')) {
      flags.activeChain = choice.setsFlag!.replaceFirst('chain_', '');
    }
    if (choice.clearsFlag != null && choice.clearsFlag!.startsWith('chain_')) {
      final chainToClear = choice.clearsFlag!.replaceFirst('chain_', '');
      if (flags.activeChain == chainToClear) flags.activeChain = null;
    }

    // Generic eventler: yan etkisi (prestij/altın/gerilim) varsa tamamlandı say, saf anlatılar tekrarlanabilir
    final hasSideEffects = event.choices.any((c) =>
        c.statEffects.isNotEmpty || c.prestigeEffect != 0 || c.goldEffect != 0 || c.tensionEffect != 0);
    if (!event.id.startsWith('generic_') || hasSideEffects) {
      _completedIds.add(event.id);
    }

    if (flags.isDead) return;

    if (flags.phase == GamePhase.prefinale) {
      _currentIndex++;
    } else {
      // Post-finale: havuzu yeniden filtrele, 1 yaş ilerle
      if (flags.activeChain == null) {
        player.age++;
        currentYear = birthYear + player.age;
        currentMonth = 1;
        currentDay = 1;
      }
      _rebuildPostFinalePool();
      _postFinaleEventCount++;
    }

    // Şöhret unvanını güncelle
    _updateUnvan();

    // Event geçmişi: son 5 olay tutulur
    if (!event.id.startsWith('fallback') && !event.id.startsWith('news_')) {
      eventHistory.insert(0, event.title);
      if (eventHistory.length > 5) eventHistory.removeLast();
    }

    // Auto-save
    SaveLoadService.saveGame(this);
  }

  // Dominant statlara göre şöhret unvanını hesapla
  void _updateUnvan() {
    if (flags.phase == GamePhase.prefinale) return;
    final stats = player.rawStats;
    if (stats.values.every((v) => v == 0)) return;

    // Her lord'un stat grubundaki toplam puanı hesapla
    int best = -1;
    LordFaction? bestLord;
    for (final l in LordFaction.values) {
      final score = l.matchStats.fold(0, (s, k) => s + (stats[k] ?? 0));
      if (score > best) { best = score; bestLord = l; }
    }
    if (bestLord == null || best == 0) return;

    flags.unvan = switch (bestLord) {
      LordFaction.musakkaan          => 'Kuzey\'in Kasırgası',
      LordFaction.kizilSafakUgur     => 'Kızıl Sancak',
      LordFaction.demirYurekOsmaniye => 'Demir Yürek',
      LordFaction.gonulcelenAhmet    => 'Altın Dil',
      LordFaction.deliMehmet         => 'Deli Kurt',
      LordFaction.yigitKralKatili    => 'Kara Gölge',
      LordFaction.kankusturanEmir    => 'Kan Tüccarı',
    };
  }

  /// Oyuncuya rastgele istatistiklere (zeka, sadakat) sahip yeni bir eş (Wife) nesnesi üretir.
  void _generateWife(GameEvent event) {
    final faction = flags.chosenLord;
    final namePool = (faction != null && _lordWifeNames.containsKey(faction))
        ? _lordWifeNames[faction]!
        : _kadinIsimleriGeneric;
    
    final name = _pick(namePool);
    // Kaynak tespiti (event id'sinden veya varsayılan)
    String source = 'soylu';
    if (event.id.contains('tuccar')) source = 'tuccar';
    else if (event.id.contains('kral')) source = 'kral_kizi';
    else if (event.id.contains('koy')) source = 'koylu';

    final wife = Wife(
      id: const Uuid().v4(),
      isim: name,
      kaynak: source,
      evlilikYili: currentYear,
      dogurganlik: _rng.nextInt(101),
      sadakat: 50 + _rng.nextInt(51),
      zeka: _rng.nextInt(81),
      hirs: _rng.nextInt(71),
      karakter: _pick(['sessiz', 'guclu', 'hesapci', 'duygusal', 'kibirli', 'sadik']),
    );
    flags.wives.add(wife);
    flags.wivesCount = flags.wives.length;
    flags.sessionWifeName = wife.isim; // Template çözümü için
  }

  /// Anne ve babanın (oyuncunun) genetik özelliklerine (statlarına) bağlı olarak
  /// yeni bir çocuk (Child) nesnesi üretip aileye ekler.
  void _generateChild() {
    if (flags.wives.isEmpty) return;
    if (flags.children.length >= 10) return;
    final mother = flags.wives.last;
    
    final name = _pick(_cocukIsimleriGeneric);
    
    // Miras Stat Hesaplaması (Miras Sistemi)
    // child.stat = mother.stat * 0.4 + player.stat * 0.35 + random(25%)
    final childStats = <String, int>{};
    for (var entry in player.rawStats.entries) {
      final motherStat = _getMotherStat(mother, entry.key);
      final playerStat = entry.value;
      
      double base = (motherStat * 0.4) + (playerStat * 0.35);
      int randomBonus = _rng.nextInt(26); // %25'e kadar bonus
      childStats[entry.key] = (base + randomBonus).round();
    }

    final child = Child(
      id: const Uuid().v4(),
      isim: name,
      anneId: mother.id,
      dogumYili: currentYear,
      statlar: childStats,
      karakter: _pick(['savasci', 'diplomat', 'tuccar', 'bilge', 'asi']),
    );
    flags.children.add(child);
  }

  int _getMotherStat(Wife mother, String statKey) {
    switch (statKey) {
      case 'kurnazlik': case 'politik': case 'ikna':
        return mother.zeka;
      case 'hirs': case 'zalimlik': case 'acimasizlik':
        return mother.hirs;
      case 'onur': case 'sadakat': case 'liderlik':
        return mother.sadakat;
      default: // guc, yigitlik, vahset, dayaniklilik, kaos
        return (mother.zeka + mother.sadakat) ~/ 2;
    }
  }

  // ── DÜNYA DURUMU TURU ────────────────────────────────────────────────────

  String _warKey(LordFaction a, LordFaction b) {
    final sorted = [a.name, b.name]..sort();
    return '${sorted[0]}_vs_${sorted[1]}';
  }

  String _allyKey(LordFaction a, LordFaction b) {
    final sorted = [a.name, b.name]..sort();
    return '${sorted[0]}_ally_${sorted[1]}';
  }

  List<LordFaction> get _livingLords => LordFaction.values
      .where((l) => !flags.deadLords.contains(l))
      .toList();

  /// Bir lordu öldürür. O lordun katıldığı tüm aktif savaşları sonlandırır
  /// ve dünya haberlerine (worldNews) lordun ölümünü düşer.
  void _killLord(LordFaction lord, String sebep) {
    if (flags.deadLords.contains(lord)) return;
    flags.deadLords.add(lord);
    // WorldEngine'e senkronize et
    try {
      worldEngine?.factions.firstWhere((f) => f.id == lord).isAlive = false;
    } catch (_) {}
    flags.activeWars.removeWhere((k, _) => k.contains(lord.name));
    flags.alliances.removeWhere((k) => k.contains(lord.name));
    worldNews.add('💀 ${lord.hanedanlik} $sebep nedeniyle çöktü.');
    if (flags.chosenLord == lord) flags.set('lord_oldu');
  }

  void _resolveWar(String key, {required LordFaction winner, required LordFaction loser}) {
    flags.activeWars.remove(key);
    // Toprak transferi
    final loserToprak = flags.lordToprak[loser] ?? 0;
    if (loserToprak > 0) {
      flags.lordToprak[loser] = loserToprak - 1;
      flags.lordToprak[winner] = (flags.lordToprak[winner] ?? 3) + 1;
    }
    flags.lordGuc[winner] = ((flags.lordGuc[winner] ?? 50) + 10).clamp(0, 100);
    flags.lordGuc[loser]  = ((flags.lordGuc[loser]  ?? 50) - 15).clamp(0, 100);
    worldNews.add('⚔ ${winner.hanedanlik} savaşı kazandı! ${loser.hanedanlik} toprak kaybetti.');
    // Oyuncunun lorduna dair kalıcı flaglar
    if (flags.chosenLord == winner) flags.set('lord_won_war');
    if (flags.chosenLord == loser)  flags.set('lord_lost_war');
  }

  void _tickActiveWars() {
    for (final key in flags.activeWars.keys.toList()) {
      final parts = key.split('_vs_');
      if (parts.length != 2) { flags.activeWars.remove(key); continue; }

      LordFaction? aFac, bFac;
      try {
        aFac = LordFaction.values.firstWhere((l) => l.name == parts[0]);
        bFac = LordFaction.values.firstWhere((l) => l.name == parts[1]);
      } catch (_) { flags.activeWars.remove(key); continue; }

      if (flags.deadLords.contains(aFac) || flags.deadLords.contains(bFac)) {
        flags.activeWars.remove(key); continue;
      }

      // Her tur hasar
      final aDmg = _rng.nextInt(18) + 7;
      final bDmg = _rng.nextInt(18) + 7;
      flags.lordSaglik[aFac] = ((flags.lordSaglik[aFac] ?? 100) - bDmg).clamp(0, 100);
      flags.lordSaglik[bFac] = ((flags.lordSaglik[bFac] ?? 100) - aDmg).clamp(0, 100);

      if ((flags.lordSaglik[aFac] ?? 0) <= 0) {
        _killLord(aFac, 'savaş');
        _resolveWar(key, winner: bFac, loser: aFac);
        return;
      }
      if ((flags.lordSaglik[bFac] ?? 0) <= 0) {
        _killLord(bFac, 'savaş');
        _resolveWar(key, winner: aFac, loser: bFac);
        return;
      }

      flags.activeWars[key] = (flags.activeWars[key]! - 1);
      if (flags.activeWars[key]! <= 0) {
        // Tur bitti — güce göre kazan
        final aScore = (flags.lordGuc[aFac] ?? 50) + (flags.lordSaglik[aFac] ?? 50);
        final bScore = (flags.lordGuc[bFac] ?? 50) + (flags.lordSaglik[bFac] ?? 50);
        final winner = aScore >= bScore ? aFac : bFac;
        final loser  = aScore >= bScore ? bFac : aFac;
        _resolveWar(key, winner: winner, loser: loser);
      }
    }
  }

  void _tryDeclareWar() {
    final living = _livingLords..shuffle(_rng);
    // Sadece coğrafi komşular savaşabilir
    for (final attacker in living) {
      final targets = attacker.neighbors
          .where((n) => !flags.deadLords.contains(n))
          .where((n) => !flags.activeWars.containsKey(_warKey(attacker, n)))
          .where((n) => !flags.alliances.contains(_allyKey(attacker, n)))
          .toList()..shuffle(_rng);
      if (targets.isEmpty) continue;
      final defender = targets.first;
      final warKey = _warKey(attacker, defender);
      flags.activeWars[warKey] = _rng.nextInt(3) + 2;
      worldNews.add('⚔ ${attacker.hanedanlik}, ${defender.hanedanlik}\'na savaş ilan etti!');
      if (flags.chosenLord == attacker || flags.chosenLord == defender) {
        flags.set('world_lord_at_war');
      }
      return;
    }
  }

  void _tryFormAlliance() {
    final living = _livingLords..shuffle(_rng);
    // Sadece komşular ittifak kurar
    for (final a in living) {
      final candidates = a.neighbors
          .where((n) => !flags.deadLords.contains(n))
          .where((n) => !flags.alliances.contains(_allyKey(a, n)))
          .where((n) => !flags.activeWars.containsKey(_warKey(a, n)))
          .toList()..shuffle(_rng);
      if (candidates.isEmpty) continue;
      final b = candidates.first;
      final allyKey = _allyKey(a, b);
      flags.alliances.add(allyKey);
      worldNews.add('🤝 ${a.hanedanlik} ile ${b.hanedanlik} ittifak kurdu.');
      if (flags.chosenLord == a || flags.chosenLord == b) {
        flags.set('world_lord_new_alliance');
      }
    }
  }

  void _setTransientWorldFlags() {
    // Önceki geçici flagları temizle, sonra yeniden hesapla
    flags.allFlags.removeWhere((f) => f.startsWith('world_'));

    if (flags.activeWars.isNotEmpty) flags.set('world_war_active');
    if (flags.deadLords.length >= 3)  flags.set('world_multiple_lords_dead');
    if (flags.deadLords.length >= 5)  flags.set('world_kita_cokuyor');

    final myLord = flags.chosenLord;
    if (myLord != null) {
      if ((flags.lordGuc[myLord] ?? 50) >= 70) flags.set('world_lord_strong');
      if ((flags.lordGuc[myLord] ?? 50) <= 25) flags.set('world_lord_weak');
      if ((flags.lordToprak[myLord] ?? 3) >= 6) flags.set('world_lord_expanding');
      // Lordun aktif savaşta olup olmadığı
      final inWar = flags.activeWars.keys.any((k) => k.contains(myLord.name));
      if (inWar) flags.set('world_lord_at_war');
    }
  }

  /// Oyunun yapay zekasının çalıştığı yer. Her olaydan (event) sonra arka planda diğer lordların
  /// kendi aralarında savaş açmasını veya barış yapmasını hesaplar.
  void _worldTick() {
    // 1. Geçici dünya flaglarını sıfırla
    flags.allFlags.removeWhere((f) => f.startsWith('world_'));

    // 2. Doğal yıpranma (yavaş)
    for (final lord in LordFaction.values) {
      if (flags.deadLords.contains(lord)) continue;
      if (_rng.nextDouble() < 0.25) {
        flags.lordSaglik[lord] = ((flags.lordSaglik[lord] ?? 100) - 1).clamp(0, 100);
        if ((flags.lordSaglik[lord] ?? 0) <= 0) _killLord(lord, 'yaşlılık');
      }
    }

    // 3. Aktif savaşları ilerlet
    _tickActiveWars();

    // 4. %15 ihtimalle yeni savaş ilan (max 2 eş zamanlı)
    if (flags.activeWars.length < 2 && _rng.nextDouble() < 0.15) _tryDeclareWar();

    // 5. %8 ihtimalle ittifak
    if (_rng.nextDouble() < 0.08) _tryFormAlliance();

    // 6. Geçici dünya flaglarını güncelle
    _setTransientWorldFlags();
  }

  /// Oyuncu öldüğünde veya baştan başlamak istediğinde tüm verileri ve statları sıfırlar.
  void resetGame() {
    player.guc = 0; player.yigitlik = 0; player.kurnazlik = 0;
    player.dayaniklilik = 0; player.onur = 0; player.vahset = 0;
    player.liderlik = 0; player.sadakat = 0; player.zalimlik = 0;
    player.acimasizlik = 0; player.hirs = 0; player.politik = 0;
    player.ikna = 0; player.kaos = 0;
    player.age = 7;
    player.overrideRutbe = null;
    
    currentYear = 32;
    currentMonth = 10;
    currentDay = 1;

    flags.phase = GamePhase.prefinale;
    flags.chosenLord = null;
    flags.prestige = 0;
    flags.gold = 0;
    flags.tension = 0;
    flags.isKing = false;
    flags.wivesCount = 0;
    flags.veliahtId = null;
    flags.activeChain = null;
    flags.isDead = false;
    flags.clearAll();
    
    _completedIds.clear();
    _currentIndex = 0;
    _postFinaleEventCount = 0;
    worldNews.clear();
    newsQueue.clear();
    worldEngine?.newsQueue.clear();
    worldEngine?.triggers.clear();

    _buildPreFinaleEvents();
    
    // Doğum yılını yeniden hesapla
    if (_events.isNotEmpty) {
      birthYear = 33 - _events.first.triggerAge;
    }
    
    // Auto-save reset
    SaveLoadService.saveGame(this);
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
