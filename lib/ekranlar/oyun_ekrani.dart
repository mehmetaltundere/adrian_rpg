import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../oyun/oyun_yoneticisi.dart';
import '../modeller/secim.dart';
import '../modeller/olay.dart';
import '../modeller/oyun_bayraklari.dart';
import '../modeller/lord_hanedanligi.dart';
import '../saglaticilar/olay_akisi_saglaticisi.dart';
import '../saglaticilar/oyun_yoneticisi_saglaticisi.dart';
import '../saglaticilar/oyun_arayuz_durumu_saglaticisi.dart';
import '../saglaticilar/oyuncu_saglaticisi.dart';
import '../saglaticilar/dunya_motoru_saglaticisi.dart';
import 'oyun_bitti_ekrani.dart';
import 'sonuc_ekrani.dart';
import 'soy_agaci_ekrani.dart';
import 'iliskiler_ekrani.dart';
import 'dunya_durumu_ekrani.dart';
import 'hanedanlar_ekrani.dart';
import '../servisler/ses_servisi.dart';

const _bg      = Color(0xFF0F0A05);
const _panel   = Color(0xFF18110A);
const _panel2  = Color(0xFF1E1610);
const _border  = Color(0xFF3D2800);
const _borderG = Color(0xFF5A3D00);
const _gold    = Color(0xFFC9A84C);
const _goldBr  = Color(0xFFFFE49A);
const _goldDk  = Color(0xFF2D1B00);
const _ink     = Color(0xFFD4C9B0);
const _inkDim  = Color(0xFF7A6F5A);

class GameScreen extends ConsumerStatefulWidget {
  final GameManager? game; // null ise yeni oyun başlatır
  const GameScreen({super.key, this.game});

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> with TickerProviderStateMixin {
  late final GameManager _game;

  String _typed = '';
  int _charIdx = 0;
  bool _typingDone = false;
  Timer? _typeTimer;

  int? _selectedChoice;

  // Outcome text gösterimi
  bool _showOutcome = false;
  String _outcomeTyped = '';
  int _outcomeCharIdx = 0;
  bool _outcomeTypingDone = false;
  Timer? _outcomeTimer;
  String _fullOutcome = '';

  // Dashboard state
  bool _isEventActive = true;
  bool _isTimeUserPaused = false;
  int _timeMultiplier = 1;
  bool _isFinaleParchmentActive = false;
  Timer? _gameTimeTimer;

  late AnimationController _fadeCtrl;
  late AnimationController _glowCtrl;
  late Animation<double> _fadeAnim;
  late Animation<double> _glowAnim;

  // Savaş geçiş animasyonu
  bool _showBattle = false;
  late AnimationController _battleCtrl;
  late Animation<double> _battleAnim;

  // AudioService instance will be used instead

  @override
  void initState() {
    super.initState();
    _game = widget.game ?? ref.read(gameManagerProvider);

    _fadeCtrl  = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _glowCtrl  = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat(reverse: true);
    _battleCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));

    _fadeAnim   = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn);
    _glowAnim   = CurvedAnimation(parent: _glowCtrl, curve: Curves.easeInOut);
    _battleAnim = CurvedAnimation(parent: _battleCtrl, curve: Curves.easeInOut);

    _isEventActive = false; // Zaman sayacı targetYear'a gelince event başlatır

    // Post-finale'ye geçişte eventFlowProvider'ı taze duruma getir
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(eventFlowProvider.notifier).reset();
    });

    // Oyun Zamanı Sayacı (Zaman akışı)
    _gameTimeTimer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (!_isEventActive && !_showOutcome && !_isTimeUserPaused && !_isFinaleParchmentActive) {
        setState(() {
          _game.currentDay += _timeMultiplier;
          while (_game.currentDay > 30) {
            _game.currentDay -= 30;
            _game.currentMonth++;
            if (_game.currentMonth > 12) {
              _game.currentMonth = 1;
              _game.currentYear++;
              _game.player.age = _game.currentYear - _game.birthYear;
            }
          }
          
          if (_game.isFinale && !_isFinaleParchmentActive) {
             _isFinaleParchmentActive = true;
             _startTypingFinale();
          } else if (!_game.isFinale && _game.totalEvents > 0 && _game.currentIndex < _game.totalEvents) {
            final event = _game.currentEvent;
            int targetYear = _game.birthYear + event.triggerAge;
            if (_game.currentYear >= targetYear) {
              _isEventActive = true;
              _fadeCtrl.reset();
              _fadeCtrl.forward();
              _startTyping();
            }
          } else if (!_game.isFinale && _game.totalEvents == 0 &&
              _game.flags.phase != GamePhase.prefinale) {
            // Post-finale pool boş (bu yaşta event yok) → fallback göster
            _isEventActive = true;
            _fadeCtrl.reset();
            _fadeCtrl.forward();
            _startTyping();
          }
        });
      }
    });

    _initAudio();
  }
  void _initAudio() {
    AudioService().playBGM('audio/bgm.mp3');
  }

  void _startTyping() {
    final eventFlow = ref.read(eventFlowProvider);
    final full = eventFlow.resolvedQuestion;
    _typed = ''; _charIdx = 0; _typingDone = false;
    _typeTimer?.cancel();
    _typeTimer = Timer.periodic(const Duration(milliseconds: 16), (t) {
      if (_charIdx >= full.length) {
        t.cancel();
        if (mounted) setState(() => _typingDone = true);
        return;
      }
      if (mounted) setState(() { _typed += full[_charIdx]; _charIdx++; });
    });
  }

  void _skipTyping() {
    if (_typingDone) return;
    _typeTimer?.cancel();
    final full = ref.read(eventFlowProvider).resolvedQuestion;
    setState(() { _typed = full; _charIdx = full.length; _typingDone = true; });
  }

  void _onChoice(int index) async {
    if (!_typingDone || _selectedChoice != null) return;
    final event = ref.read(eventFlowProvider).currentEvent;
    if (event == null || index >= event.choices.length) return;
    final choice = event.choices[index];
    if (_lockReason(choice) != null) return;

    setState(() { _selectedChoice = index; _showBattle = true; });

    // ① Kelebek etkisi zinciri: stat → flag → worldEffects → worldTick → playerRefresh
    await ref.read(eventFlowProvider.notifier).processChoice(index);

    // ② UI state machine → ref.listen _battleCtrl.forward()'u tetikler
    ref.read(gameUiStateProvider.notifier).set(GameUIState.battling);
  }

  void _startOutcomeTyping() {
    _outcomeTimer?.cancel();
    _outcomeTimer = Timer.periodic(const Duration(milliseconds: 16), (t) {
      if (_outcomeCharIdx >= _fullOutcome.length) {
        t.cancel();
        if (mounted) setState(() => _outcomeTypingDone = true);
        return;
      }
      if (mounted) setState(() { _outcomeTyped += _fullOutcome[_outcomeCharIdx]; _outcomeCharIdx++; });
    });
  }

  void _skipOutcomeTyping() {
    if (_outcomeTypingDone) return;
    _outcomeTimer?.cancel();
    setState(() { _outcomeTyped = _fullOutcome; _outcomeCharIdx = _fullOutcome.length; _outcomeTypingDone = true; });
  }

  void _continueAfterOutcome() {
    _outcomeTimer?.cancel();
    setState(() { _showOutcome = false; });

    // Yeni kral oldu ve henüz arma/isim seçilmedi → seçim ekranı
    if (_game.flags.isKing && !_game.flags.has('king_name_set')) {
      Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) =>
              HanedanlarScreen(flags: _game.flags, kingMode: true),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
          transitionDuration: const Duration(milliseconds: 700),
        ),
      ).then((_) => _postChoiceNavigation());
      return;
    }

    _postChoiceNavigation();
  }

  /// processChoice zaten çağrıldı — sadece navigasyon / UI geçişi yapar.
  void _postChoiceNavigation() {
    if (_game.flags.isDead) {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => GameOverScreen(game: _game),
          transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
          transitionDuration: const Duration(milliseconds: 1500),
        ),
      );
      return;
    }
    if (_game.isFinale) {
      setState(() {
        _isFinaleParchmentActive = true;
        _isEventActive = false;
        _showOutcome = false;
        _selectedChoice = null;
      });
      ref.read(gameUiStateProvider.notifier).set(GameUIState.finale);
      _startTypingFinale();
      return;
    }
    // Post-finale'de boş pool = oyun bitmedi, fallback ile yaş ilerlet
    if (_game.isFinished && _game.flags.phase == GamePhase.prefinale) {
      Navigator.pushReplacement(context,
          PageRouteBuilder(
            pageBuilder: (_, anim, __) => ResultScreen(game: _game),
            transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
            transitionDuration: const Duration(milliseconds: 800),
          ));
      return;
    }
    setState(() {
      _showBattle = false;
      _selectedChoice = null;
      _isEventActive = false;
    });
    
    // Yeni tura geçerken arka plandaki eventi sessizce güncelle
    ref.read(eventFlowProvider.notifier).fetchNextEvent();
    
    ref.read(gameUiStateProvider.notifier).set(GameUIState.eventActive);
  }

  @override
  void dispose() {
    _typeTimer?.cancel();
    _outcomeTimer?.cancel();
    _gameTimeTimer?.cancel();
    _fadeCtrl.dispose();
    _glowCtrl.dispose();
    _battleCtrl.dispose();
    // AudioService handles its own disposal or lives for the app duration
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Seçim sonrası stats paneli ve event paneli reaktif olarak yenilenir
    ref.watch(playerProvider);
    ref.watch(worldEngineProvider);

    // ── Animasyon State Machine ─────────────────────────────────────────────
    // AnimationController'lar sınıf seviyesinde kalır — Provider'a asla girmez.
    // Savaş dünyası loglarını ekrana bildirim olarak düş.
    ref.listen<WorldEngineState>(worldEngineProvider, (prev, next) {
      if (prev != null && next.lastEventLog.isNotEmpty) {
        // Logları teker teker göster
        for (int i = 0; i < next.lastEventLog.length; i++) {
          Future.delayed(Duration(milliseconds: i * 1500), () {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(next.lastEventLog[i], style: GoogleFonts.cinzel(color: _gold, fontSize: 13)),
                  backgroundColor: Colors.black.withValues(alpha: 0.8),
                  duration: const Duration(milliseconds: 2500),
                  behavior: SnackBarBehavior.floating,
                  margin: const EdgeInsets.only(top: 20, left: 20, right: 20),
                )
              );
            }
          });
        }
      }
    });

    ref.listen<GameUIState>(gameUiStateProvider, (prev, next) {
      if (next == GameUIState.battling) {
        _battleCtrl.reset();
        _battleCtrl.forward().then((_) async {
          if (!mounted) return;
          await Future.delayed(const Duration(milliseconds: 400));

          // Outcome metni provider'dan çekilir (processChoice sonrası zaten hazır)
          final outcome = ref.read(eventFlowProvider).lastOutcomeText;
          if (outcome != null && outcome.isNotEmpty) {
            _fullOutcome = outcome;
            setState(() {
              _showBattle = false;
              _showOutcome = true;
              _outcomeTyped = '';
              _outcomeCharIdx = 0;
              _outcomeTypingDone = false;
            });
            _startOutcomeTyping();
            ref.read(gameUiStateProvider.notifier).set(GameUIState.showOutcome);
          } else {
            _postChoiceNavigation();
          }
        });
      }
    });

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. Arka plan haritası
          Positioned.fill(
            child: Image.asset(
              'assets/images/arkaplan.png',
              fit: BoxFit.fill,
            ),
          ),
          
          // 2. Üst Orta (Saat/Tarih ve Duraklatma)
          Positioned(
            top: 20, left: 0, right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  if (!_isEventActive && !_showOutcome) {
                    setState(() => _isTimeUserPaused = !_isTimeUserPaused);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.8),
                    border: Border.all(color: _isTimeUserPaused ? const Color(0xFF8A2E2E) : _gold, width: 2),
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [BoxShadow(color: _gold.withValues(alpha: 0.2), blurRadius: 10)],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _isTimeUserPaused ? Icons.play_arrow : Icons.pause,
                        color: _isTimeUserPaused ? const Color(0xFFC04040) : _goldBr,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${_game.currentDay.toString().padLeft(2, '0')}.${_game.currentMonth.toString().padLeft(2, '0')}.${_game.currentYear}',
                        style: GoogleFonts.cinzel(
                          color: _isTimeUserPaused ? const Color(0xFFC04040) : _goldBr, 
                          fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 4
                        ),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            if (_timeMultiplier == 1) {
                              _timeMultiplier = 2;
                            } else if (_timeMultiplier == 2) {
                              _timeMultiplier = 5;
                            }else {
                              _timeMultiplier = 1;
                            }
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: _timeMultiplier > 1 ? const Color(0xFF4A1E1E) : Colors.transparent,
                            border: Border.all(color: _goldDk),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '${_timeMultiplier}x',
                            style: GoogleFonts.cinzel(color: _gold, fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 3. Sol Üst (Profil)
          Positioned(
            top: 20, left: 20,
            child: _buildProfileCard(),
          ),

          // 3.5 Sağ Üst (Stats Paneli)
          Positioned(
            top: 20, right: 20,
            child: _buildStatsPanel(),
          ),

          // 4. Sol Alt (Menüler)
          Positioned(
            bottom: 20, left: 20,
            child: _buildSidebarMenu(),
          ),

          // 5. Sağ Alt (Hanedanlık Logosu)
          Positioned(
            bottom: 20, right: 20,
            child: _buildFactionLogo(),
          ),

          // 6. Orta Katman (Parşömen - Olaylar veya Sonuçlar)
          if (_isEventActive || _showOutcome || _isFinaleParchmentActive)
            Positioned.fill(
              child: Container(
                 color: Colors.black.withValues(alpha: 0.6), // Arkaplanı hafif karart
                 child: Center(
                    child: FadeTransition(
                      opacity: _fadeAnim,
                      child: _isFinaleParchmentActive 
                         ? _buildFinaleParchment()
                         : (_showOutcome ? _buildOutcomeParchment() : _buildParchmentEvent()),
                    ),
                 ),
              ),
            ),

          // Savaş geçiş animasyonu
          if (_showBattle)
            AnimatedBuilder(
              animation: _battleAnim,
              builder: (_, __) => _BattleOverlay(progress: _battleAnim.value),
            ),
        ],
      ),
    );
  }

  // ── DASHBOARD BİLEŞENLERİ ───────────────────────────────────────────────

  Widget _buildStatsPanel() {
    final p = _game.player;
    final activeStats = p.statMap.entries.where((e) => e.value > 0).toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    if (activeStats.isEmpty) return const SizedBox.shrink();

    return Container(
      width: 220,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _panel.withValues(alpha: 0.8),
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Yetenekler', style: GoogleFonts.cinzel(color: _goldBr, fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...activeStats.map((e) {
            final ratio = (e.value / 10).clamp(0.0, 1.0);
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  SizedBox(
                    width: 70,
                    child: Text(e.key.toUpperCase(), style: TextStyle(color: _inkDim, fontSize: 9)),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(1),
                      child: LinearProgressIndicator(
                        value: ratio, minHeight: 4,
                        backgroundColor: Colors.black.withValues(alpha: 0.8),
                        valueColor: const AlwaysStoppedAnimation<Color>(_gold),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('${e.value}', style: const TextStyle(color: _gold, fontSize: 10, fontWeight: FontWeight.bold)),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _panel.withValues(alpha: 0.9),
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            width: 60, height: 60,
            decoration: BoxDecoration(
              color: const Color(0xFF201010),
              shape: BoxShape.circle,
              border: Border.all(color: _gold, width: 2),
              image: DecorationImage(
                image: AssetImage(_game.player.ageAdjustedAvatarPath),
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.6), // Kafaların kesilmemesi için yukarıya hizala
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Flexible(child: Text(_game.player.name, style: GoogleFonts.cinzel(color: _ink, fontSize: 16, fontWeight: FontWeight.bold))),
                  if (_game.flags.isKing) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700).withValues(alpha: 0.15),
                        border: Border.all(color: const Color(0xFFFFD700).withValues(alpha: 0.5)),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text('♛ KRAL', style: GoogleFonts.cinzel(color: const Color(0xFFFFD700), fontSize: 7, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ]),
                Text(_game.player.rutbe.toUpperCase(), style: GoogleFonts.cinzel(
                  color: _game.flags.isKing ? _goldBr : _gold,
                  fontSize: 11, fontWeight: FontWeight.bold,
                )),
                if (_game.flags.unvan != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    _game.flags.unvan!,
                    style: GoogleFonts.crimsonText(
                      color: _game.flags.chosenLord?.themeColor ?? _gold,
                      fontSize: 10, fontStyle: FontStyle.italic, fontWeight: FontWeight.bold,
                    ),
                  ),
                ] else ...[
                  const SizedBox(height: 4),
                  Text(
                    _game.flags.isKing ? '"Taç ağır, omuz dayanıklı"' : '"Başarımız İsteğimizden"',
                    style: GoogleFonts.crimsonText(color: _inkDim, fontSize: 11, fontStyle: FontStyle.italic),
                  ),
                ],
                const SizedBox(height: 2),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Yaş: ${_game.currentYear - _game.birthYear}', style: GoogleFonts.cinzel(color: _goldBr, fontSize: 10, fontWeight: FontWeight.bold)),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _game.flags.isDead = true;
                        });
                        Navigator.pushReplacement(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (_, __, ___) => GameOverScreen(game: _game),
                            transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
                            transitionDuration: const Duration(milliseconds: 1500),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF3A1212),
                          border: Border.all(color: const Color(0xFFCC4444), width: 1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.heart_broken, color: Color(0xFFCC4444), size: 10),
                            const SizedBox(width: 4),
                            Text('ÖLÜM HİLESİ', style: GoogleFonts.cinzel(color: const Color(0xFFCC4444), fontSize: 7, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                if (_game.flags.phase != GamePhase.prefinale) ...[
                  const SizedBox(height: 3),
                  Row(children: [
                    Text('👑 ', style: TextStyle(fontSize: 9)),
                    Text('${_game.flags.prestige}', style: const TextStyle(color: _goldBr, fontSize: 9, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    Text('💰 ', style: TextStyle(fontSize: 9)),
                    Text('${_game.flags.gold}', style: TextStyle(
                      color: _game.flags.gold < 0 ? const Color(0xFFCC4444) : _gold,
                      fontSize: 9, fontWeight: FontWeight.bold,
                    )),
                    const SizedBox(width: 8),
                    Text('⚡ ', style: TextStyle(fontSize: 9)),
                    Text('${_game.flags.tension}', style: TextStyle(
                      color: _game.flags.tension >= 70
                          ? const Color(0xFFCC2222)
                          : _game.flags.tension >= 40
                              ? const Color(0xFFCC8822)
                              : const Color(0xFF88CC44),
                      fontSize: 9, fontWeight: FontWeight.bold,
                    )),
                  ]),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarMenu() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildMenuBtn(Icons.family_restroom, 'Ailem', () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => FamilyTreeScreen(game: _game)));
        }),
        const SizedBox(height: 12),
        _buildMenuBtn(Icons.public, 'Krallar', () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => WorldStateScreen(flags: _game.flags)));
        }),
        const SizedBox(height: 12),
        _buildMenuBtn(Icons.handshake, 'İlişkiler', () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => RelationshipsScreen(flags: _game.flags)));
        }),
        const SizedBox(height: 12),
        _buildMenuBtn(Icons.castle, 'Krallık', () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => HanedanlarScreen(flags: _game.flags)));
        }),
      ],
    );
  }

  Widget _buildMenuBtn(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.8),
              shape: BoxShape.circle,
              border: Border.all(color: _gold),
            ),
            child: Icon(icon, color: _goldBr),
          ),
          const SizedBox(width: 12),
          Text(label.toUpperCase(), style: GoogleFonts.cinzel(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, shadows: [Shadow(color: Colors.black, blurRadius: 4)])),
        ],
      ),
    );
  }

  Widget _buildFactionLogo() {
    final faction = _game.flags.chosenLord;
    if (faction == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          width: 140, height: 140,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(faction.logoPath),
              fit: BoxFit.contain,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 15,
                spreadRadius: 2,
              )
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _game.flags.isKing
              ? (_game.flags.kingdomName ?? faction.kingdomTitle)
              : faction.kingdomTitle,
          textAlign: TextAlign.right,
          style: GoogleFonts.cinzel(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.bold,
            shadows: [const Shadow(color: Colors.black, blurRadius: 4)],
          ),
        ),
        Text(
          faction.hanedanlik,
          textAlign: TextAlign.right,
          style: GoogleFonts.cinzel(
            color: faction.themeColor.withValues(alpha: 0.8),
            fontSize: 8,
            shadows: [const Shadow(color: Colors.black, blurRadius: 4)],
          ),
        ),
      ],
    );
  }

  // ── PARŞÖMEN İÇERİĞİ (Olaylar) ───────────────────────────────────────────
  Widget _buildParchmentEvent() {
    final eventFlow = ref.watch(eventFlowProvider);
    final event = eventFlow.currentEvent;
    final choices = eventFlow.resolvedChoiceTexts;

    if (event == null) return const SizedBox.shrink();

    return Container(
      width: 600,
      constraints: const BoxConstraints(maxHeight: 700),
      decoration: BoxDecoration(
        color: _panel,
        border: Border.all(color: _borderG, width: 3),
        borderRadius: BorderRadius.circular(4),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.8), blurRadius: 30, spreadRadius: 10)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Yaş ve İlerleme
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('YAŞ ${event.triggerAge}', style: GoogleFonts.cinzel(color: _inkDim, fontSize: 12, fontWeight: FontWeight.bold)),
                Text('${_game.currentIndex + 1} / ${_game.totalEvents}', style: GoogleFonts.cinzel(color: _inkDim, fontSize: 12)),
              ],
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  if (event.chainTitle != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        event.chainTitle!,
                        style: GoogleFonts.cinzel(color: const Color(0xFF8A2E2E), fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  _buildEventTitle(event.title),
                  const SizedBox(height: 20),
                  _buildQuestionCard(),
                  const SizedBox(height: 24),
                  _buildChoicesDivider(),
                  const SizedBox(height: 16),
                  ...List.generate(3.clamp(0, event.choices.length), (i) =>
                      _buildChoiceCard(i, choices[i], event)),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }



  Widget _buildEventTitle(String title) {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: _border)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: AnimatedBuilder(
            animation: _glowAnim,
            builder: (_, __) => Text(
              title.toUpperCase(),
              style: GoogleFonts.cinzel(
                color: Color.lerp(_gold, _goldBr, _glowAnim.value * 0.5),
                fontSize: 11, letterSpacing: 3, fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        Expanded(child: Container(height: 1, color: _border)),
      ],
    );
  }

  Widget _buildQuestionCard() {
    return GestureDetector(
      onTap: _skipTyping,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _panel2,
          border: Border.all(color: _border, width: 1.5),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_typed,
                style: GoogleFonts.crimsonText(
                  color: _ink, fontSize: 16, height: 1.8,
                  fontStyle: FontStyle.italic,
                )),
            if (!_typingDone) ...[
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: Text('Dokunarak atla  →',
                    style: TextStyle(color: _inkDim, fontSize: 10)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildChoicesDivider() {
    return AnimatedOpacity(
      opacity: _typingDone ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 400),
      child: Row(
        children: [
          Expanded(child: Container(height: 1, color: _border)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text('⚔  NE YAPARSIN?  ⚔',
                style: GoogleFonts.cinzel(color: _inkDim, fontSize: 8, letterSpacing: 3)),
          ),
          Expanded(child: Container(height: 1, color: _border)),
        ],
      ),
    );
  }

  // ── Finale Parşömeni ──────────────────────────────────────────────────────
  String _finaleTyped = '';
  int _finaleCharIdx = 0;
  bool _finaleTypingDone = false;
  Timer? _finaleTypeTimer;
  static const _finaleNarrative = '''Arenadaki kanlı müsabaka sona erdi. Şampiyon sensin.
Artık bir ŞÖVALYESİN!

Kalabalığın tezahüratları hâlâ kulaklarında çınlarken, çadırının kapısı aralandı. İçeri girenler Adrian Kıtasının kaderini belirleyen Lordların özel elçileri.
Yıllarca verdiğin kararlar, sergilediğin yetenekler bu kapıya getirdi onları.

Sana yemin teklif ediyorlar. Kaderini sen seçeceksin.''';

  void _startTypingFinale() {
    _finaleTyped = ''; _finaleCharIdx = 0; _finaleTypingDone = false;
    _finaleTypeTimer?.cancel();
    _finaleTypeTimer = Timer.periodic(const Duration(milliseconds: 18), (t) {
      if (_finaleCharIdx >= _finaleNarrative.length) {
        t.cancel();
        if (mounted) setState(() => _finaleTypingDone = true);
        return;
      }
      if (mounted) setState(() { _finaleTyped += _finaleNarrative[_finaleCharIdx]; _finaleCharIdx++; });
    });
  }

  void _skipFinaleTyping() {
    if (_finaleTypingDone) return;
    _finaleTypeTimer?.cancel();
    setState(() { _finaleTyped = _finaleNarrative; _finaleCharIdx = _finaleNarrative.length; _finaleTypingDone = true; });
  }

  Widget _buildFinaleParchment() {
    final lords = _game.matchingLords;
    return Container(
      width: 600,
      constraints: const BoxConstraints(maxHeight: 700),
      decoration: BoxDecoration(
        color: _panel,
        border: Border.all(color: _borderG, width: 3),
        borderRadius: BorderRadius.circular(4),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.8), blurRadius: 30, spreadRadius: 10)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 24, bottom: 16),
            child: _buildEventTitle("ŞÖVALYELİK KUTSAMASI"),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
              child: GestureDetector(
                onTap: _skipFinaleTyping,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _panel2,
                    border: Border.all(color: _border, width: 1.5),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_finaleTyped,
                          style: GoogleFonts.crimsonText(
                            color: _ink, fontSize: 16, height: 1.8, fontStyle: FontStyle.italic
                          )),
                      if (!_finaleTypingDone) ...[
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text('Dokunarak atla  →',
                              style: TextStyle(color: _inkDim, fontSize: 10)),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (_finaleTypingDone) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
              child: Row(
                children: [
                  Expanded(child: Container(height: 1, color: _border)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text('👑  BİR KRALLIĞA YEMİN ET  👑',
                        style: GoogleFonts.cinzel(color: _inkDim, fontSize: 10, letterSpacing: 2)),
                  ),
                  Expanded(child: Container(height: 1, color: _border)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 32, right: 32, bottom: 24),
              child: Column(
                children: lords.map((lord) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    onTap: () {
                      _game.chooseLord(lord);
                      _game.beginPostFinale();
                      ref.read(eventFlowProvider.notifier).reset();
                      setState(() {
                        _isFinaleParchmentActive = false;
                        _selectedChoice = null;
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _bg,
                        border: Border.all(color: _borderG),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.shield, color: _gold, size: 24),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(lord.displayName.toUpperCase(),
                                    style: GoogleFonts.cinzel(color: _goldBr, fontSize: 14, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text(lord.motto,
                                    style: GoogleFonts.crimsonText(color: _inkDim, fontSize: 12, fontStyle: FontStyle.italic)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )).toList(),
              ),
            ),
          ] else const SizedBox(height: 180),
        ],
      ),
    );
  }

  // Kilitli şık için tematik Türkçe mesaj üret
  String? _lockReason(Choice choice) {
    // Prestij kontrolü
    if (choice.minPrestige > 0 && _game.flags.prestige < choice.minPrestige) {
      return '👑 Prestijin yeterli değil (gereken: ${choice.minPrestige})...';
    }
    // Altın kontrolü
    if (choice.minGold > 0 && _game.flags.gold < choice.minGold) {
      return '💰 Yeterli altının yok (gereken: ${choice.minGold})...';
    }
    // reqStats kontrolü
    if (choice.reqStats != null) {
      for (var entry in choice.reqStats!.entries) {
        final current = _game.player.rawStats[entry.key] ?? 0;
        if (current < entry.value) {
          switch (entry.key) {
            case 'guc':          return '⚔ Gücün yetmez...';
            case 'kurnazlik':    return '🐍 Bu kadar kurnaz değilsin...';
            case 'liderlik':     return '👑 Henüz lider değilsin...';
            case 'yigitlik':     return '🔥 Cesaretini kanıtlamamışsın...';
            case 'vahset':       return '🩸 Yeterince acımasız değilsin...';
            case 'dayaniklilik': return '🛡 Dayanacak gücün yok...';
            case 'onur':         return '⚜ Vicdanın yetmiyor...';
            case 'sadakat':      return '🤝 Sadakatin kanıtlanmamış...';
            case 'zalimlik':     return '💀 Yeterince zalim değilsin...';
            case 'acimasizlik':  return '🖤 İçindeki merhamet buna izin vermiyor...';
            case 'hirs':         return '🔱 Hırsın yeterli değil...';
            case 'politik':      return '🏛 Politik zekan yetmez...';
            case 'ikna':         return '🗣 İkna gücün zayıf...';
            case 'kaos':         return '🌀 İçindeki kaos henüz uyanmadı...';
            default:             return '✖ Yeterliliğin yok...';
          }
        }
      }
    }
    // maxStats kontrolü
    if (choice.maxStats != null) {
      for (var entry in choice.maxStats!.entries) {
        final current = _game.player.rawStats[entry.key] ?? 0;
        if (current >= entry.value) {
          switch (entry.key) {
            case 'onur':         return '⚜ Onurun buna izin vermiyor...';
            case 'sadakat':      return '🤝 Sadakatin buna engel...';
            case 'vahset':       return '🩸 Çok vahşi oldun, bu yol kapandı...';
            case 'zalimlik':     return '💀 Zalimliğin buna izin vermiyor...';
            default:             return '✖ Bu yol sana kapalı...';
          }
        }
      }
    }
    return null;
  }

  Widget _buildChoiceCard(int i, String text, GameEvent event) {
    const labels = ['I', 'II', 'III', 'IV'];
    final choice = event.choices[i];
    
    bool canSelect = true;
    if (choice.minPrestige > 0 && _game.flags.prestige < choice.minPrestige) {
      canSelect = false;
    }
    if (canSelect && choice.minGold > 0 && _game.flags.gold < choice.minGold) {
      canSelect = false;
    }
    if (canSelect && choice.reqStats != null) {
      for (var entry in choice.reqStats!.entries) {
        if ((_game.player.rawStats[entry.key] ?? 0) < entry.value) {
          canSelect = false; break;
        }
      }
    }
    if (canSelect && choice.maxStats != null) {
      for (var entry in choice.maxStats!.entries) {
        if ((_game.player.rawStats[entry.key] ?? 0) >= entry.value) {
          canSelect = false; break;
        }
      }
    }

    final isSelected = _selectedChoice == i;
    final isOther = _selectedChoice != null && _selectedChoice != i;
    final canTap = _typingDone && _selectedChoice == null && canSelect;
    final lockMsg = !canSelect ? _lockReason(choice) : null;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: _typingDone ? (isOther ? 0.2 : 1.0) : 0.0,
      child: GestureDetector(
        onTap: canTap ? () => _onChoice(i) : null,
        child: AnimatedBuilder(
          animation: _glowAnim,
          builder: (_, __) => AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF1E1200) : (canSelect ? _panel2 : const Color(0xFF1A0505)),
              border: Border.all(
                color: isSelected
                    ? Color.lerp(_gold, _goldBr, _glowAnim.value)!
                    : (canSelect ? _border : const Color(0xFF5A1515)),
                width: isSelected ? 1.5 : 1,
              ),
              borderRadius: BorderRadius.circular(2),
              boxShadow: isSelected ? [
                BoxShadow(
                  color: _gold.withValues(alpha: 0.12 + 0.08 * _glowAnim.value),
                  blurRadius: 16,
                ),
              ] : !canSelect ? [
                BoxShadow(
                  color: const Color(0xFF8A2020).withValues(alpha: 0.15),
                  blurRadius: 8,
                ),
              ] : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 28, height: 28,
                      alignment: Alignment.center,
                      margin: const EdgeInsets.only(right: 12, top: 1),
                      decoration: BoxDecoration(
                        color: isSelected ? _gold.withValues(alpha: 0.2) : (canSelect ? _goldDk.withValues(alpha: 0.5) : const Color(0xFF2A0808)),
                        border: Border.all(color: isSelected ? _gold : (canSelect ? _border : const Color(0xFF6A1515))),
                      ),
                      child: canSelect 
                        ? Text(labels[i],
                            style: GoogleFonts.cinzel(
                              color: isSelected ? _goldBr : _gold,
                              fontWeight: FontWeight.bold, fontSize: 11,
                            ))
                        : const Icon(Icons.lock_outline, color: Color(0xFFA03030), size: 14),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(text,
                              style: GoogleFonts.crimsonText(
                                color: isSelected ? const Color(0xFFFFEEB0) : (canSelect ? _ink : const Color(0xFF6A4040)),
                                fontSize: 15, height: 1.55,
                                decoration: canSelect ? TextDecoration.none : TextDecoration.lineThrough,
                                decorationColor: const Color(0xFF6A3030),
                              )),
                          Builder(builder: (_) {
                            final isPost = _game.flags.phase != GamePhase.prefinale;
                            final show = isPost
                                ? (choice.prestigeEffect != 0 || choice.tensionEffect != 0)
                                : (choice.statEffects.isNotEmpty || choice.prestigeEffect != 0 || choice.goldEffect != 0 || choice.tensionEffect != 0);
                            if (!show) return const SizedBox.shrink();
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Wrap(
                                spacing: 6, runSpacing: 4,
                                children: [
                                  if (!isPost) ...choice.statEffects.entries.map((e) => _buildEffectChip(e.key.toUpperCase(), e.value)),
                                  if (choice.prestigeEffect != 0) _buildEffectChip('PRESTİJ', choice.prestigeEffect),
                                  if (!isPost && choice.goldEffect != 0) _buildEffectChip('ALTIN', choice.goldEffect),
                                  if (choice.tensionEffect != 0) _buildEffectChip('TANSİYON', choice.tensionEffect),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
                // Kilitli şık mesajı
                if (!canSelect && lockMsg != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF200808).withValues(alpha: 0.7),
                      border: Border(left: BorderSide(color: const Color(0xFF8A2020), width: 2)),
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(2),
                        bottomRight: Radius.circular(2),
                      ),
                    ),
                    child: Text(lockMsg,
                        style: GoogleFonts.crimsonText(
                          color: const Color(0xFFC04040),
                          fontSize: 12, fontStyle: FontStyle.italic,
                        )),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Outcome Text Parşömeni ──────────────────────────────────────────────────
  Widget _buildOutcomeParchment() {
    return Container(
      width: 600,
      constraints: const BoxConstraints(maxHeight: 500),
      decoration: BoxDecoration(
        color: _panel,
        border: Border.all(color: _borderG, width: 3),
        borderRadius: BorderRadius.circular(4),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.8), blurRadius: 30, spreadRadius: 10)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Başlık
          Padding(
            padding: const EdgeInsets.only(top: 24, bottom: 16),
            child: Row(
              children: [
                Expanded(child: Container(height: 1, color: _border)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Text('KADERİN YAZILDI',
                      style: GoogleFonts.cinzel(color: _gold, fontSize: 14, letterSpacing: 4, fontWeight: FontWeight.bold)),
                ),
                Expanded(child: Container(height: 1, color: _border)),
              ],
            ),
          ),
          
          // Sonuç metni
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
              child: GestureDetector(
                onTap: _outcomeTypingDone ? null : _skipOutcomeTyping,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _panel2,
                    border: Border.all(color: _border, width: 1.5),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_outcomeTyped,
                          style: GoogleFonts.crimsonText(
                            color: _ink, fontSize: 16, height: 1.8, fontStyle: FontStyle.italic
                          )),
                      if (!_outcomeTypingDone) ...[
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text('Dokunarak atla  →',
                              style: TextStyle(color: _inkDim, fontSize: 10)),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Devam Butonu
          if (_outcomeTypingDone)
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: InkWell(
                onTap: _continueAfterOutcome,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    border: Border.all(color: _goldDk),
                    borderRadius: BorderRadius.circular(2),
                    color: Colors.black.withValues(alpha: 0.3),
                  ),
                  child: Center(
                    child: Text('DEVAM ET',
                        style: GoogleFonts.cinzel(color: _goldBr, fontSize: 12, letterSpacing: 4, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            )
          else
            const SizedBox(height: 80),
        ],
      ),
    );
  }
  Widget _buildEffectChip(String label, int value) {
    final isPos = value > 0;
    final color = isPos ? const Color(0xFF66BB6A) : const Color(0xFFEF5350);
    final sign = isPos ? '+' : '';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        '$label $sign$value',
        style: GoogleFonts.cinzel(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

// ── Savaş Geçiş Animasyonu ─────────────────────────────────────────────────
class _BattleOverlay extends StatelessWidget {
  final double progress;
  const _BattleOverlay({required this.progress});

  @override
  Widget build(BuildContext context) {
    // 0-0.4: kararmа, 0.4-0.7: clash + parıltı, 0.7-1.0: açılma
    final alpha = progress < 0.4
        ? progress / 0.4
        : progress < 0.7
            ? 1.0
            : 1.0 - (progress - 0.7) / 0.3;

    return Positioned.fill(
      child: IgnorePointer(
        child: Container(
          color: Colors.black.withValues(alpha: alpha.clamp(0.0, 1.0)),
          child: (progress > 0.35 && progress < 0.75)
              ? Center(
                  child: CustomPaint(
                    size: const Size(160, 160),
                    painter: _SwordClashPainter(
                      clashProgress: ((progress - 0.35) / 0.4).clamp(0.0, 1.0),
                    ),
                  ),
                )
              : null,
        ),
      ),
    );
  }
}

class _SwordClashPainter extends CustomPainter {
  final double clashProgress;
  _SwordClashPainter({required this.clashProgress});

  final _rng = Random(42); // sabit seed = aynı kıvılcımlar

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    // İki kılıç çizgisi
    final swordPaint = Paint()
      ..color = const Color(0xFFC9A84C).withValues(alpha: clashProgress)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Kılıç 1 (sol üstten sağ alta)
    final t = clashProgress;
    final x1s = cx - 60 * (1 - t) - 20;
    final y1s = cy - 60 * (1 - t) - 20;
    canvas.drawLine(Offset(x1s, y1s), Offset(cx + 20, cy + 20), swordPaint);

    // Kılıç 2 (sağ üstten sol alta)
    final x2s = cx + 60 * (1 - t) + 20;
    final y2s = cy - 60 * (1 - t) - 20;
    canvas.drawLine(Offset(x2s, y2s), Offset(cx - 20, cy + 20), swordPaint);

    // Kıvılcımlar
    if (clashProgress > 0.3) {
      final sparkPaint = Paint()
        ..color = const Color(0xFFFFE49A).withValues(alpha: (clashProgress - 0.3) * 1.4)
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke;

      for (int i = 0; i < 8; i++) {
        final angle = _rng.nextDouble() * 2 * 3.14159;
        final len = 10 + _rng.nextDouble() * 20;
        final dist = (clashProgress - 0.3) * 50;
        final sx = cx + cos(angle) * dist;
        final sy = cy + sin(angle) * dist;
        canvas.drawLine(
          Offset(sx, sy),
          Offset(sx + cos(angle) * len, sy + sin(angle) * len),
          sparkPaint,
        );
      }

      // Merkez parıltı
      final glowPaint = Paint()
        ..color = const Color(0xFFFFE49A).withValues(alpha: (clashProgress - 0.3) * 0.6)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 15);
      canvas.drawCircle(Offset(cx, cy), 20, glowPaint);
    }
  }

  @override
  bool shouldRepaint(_SwordClashPainter old) => old.clashProgress != clashProgress;
}

