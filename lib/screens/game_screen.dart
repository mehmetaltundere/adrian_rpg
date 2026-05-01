import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../game/game_manager.dart';
import '../models/event.dart';
import '../models/game_flags.dart';
import 'finale_screen.dart';
import 'result_screen.dart';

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

class GameScreen extends StatefulWidget {
  final GameManager? game; // null ise yeni oyun başlatır
  const GameScreen({super.key, this.game});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  late final GameManager _game;

  String _typed = '';
  int _charIdx = 0;
  bool _typingDone = false;
  Timer? _typeTimer;

  int? _selectedChoice;

  late AnimationController _fadeCtrl;
  late AnimationController _glowCtrl;
  late Animation<double> _fadeAnim;
  late Animation<double> _glowAnim;

  // Savaş geçiş animasyonu
  bool _showBattle = false;
  late AnimationController _battleCtrl;
  late Animation<double> _battleAnim;

  @override
  void initState() {
    super.initState();
    _game = widget.game ?? GameManager();

    _fadeCtrl  = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _glowCtrl  = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat(reverse: true);
    _battleCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));

    _fadeAnim   = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn);
    _glowAnim   = CurvedAnimation(parent: _glowCtrl, curve: Curves.easeInOut);
    _battleAnim = CurvedAnimation(parent: _battleCtrl, curve: Curves.easeInOut);

    _fadeCtrl.forward();
    _startTyping();
  }

  void _startTyping() {
    final full = _game.currentQuestion;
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
    setState(() { _typed = _game.currentQuestion; _charIdx = _typed.length; _typingDone = true; });
  }

  void _onChoice(int index) async {
    if (!_typingDone || _selectedChoice != null) return;
    setState(() { _selectedChoice = index; _showBattle = true; });

    // Savaş animasyonu
    _battleCtrl.reset();
    await _battleCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 200));

    _game.processChoice(index);

    if (!mounted) return;

    // Finale'ye geç?
    if (_game.isFinale) {
      Navigator.pushReplacement(context,
          PageRouteBuilder(
            pageBuilder: (_, anim, __) => FinaleScreen(game: _game),
            transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
            transitionDuration: const Duration(milliseconds: 800),
          ));
      return;
    }

    // Oyun bitti mi?
    if (_game.isFinished) {
      Navigator.pushReplacement(context,
          PageRouteBuilder(
            pageBuilder: (_, anim, __) => ResultScreen(game: _game),
            transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
            transitionDuration: const Duration(milliseconds: 800),
          ));
      return;
    }

    setState(() { _showBattle = false; _selectedChoice = null; });
    _fadeCtrl.reset();
    _fadeCtrl.forward();
    _startTyping();
  }

  @override
  void dispose() {
    _typeTimer?.cancel();
    _fadeCtrl.dispose();
    _glowCtrl.dispose();
    _battleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final event = _game.currentEvent;
    final choices = _game.currentChoiceTexts;
    final progress = (_game.currentIndex + 1) / _game.totalEvents;

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          // Arka plan glow
          AnimatedBuilder(
            animation: _glowAnim,
            builder: (_, __) => Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.4), radius: 1.2,
                  colors: [
                    Color.lerp(const Color(0xFF221408), _bg, _glowAnim.value)!,
                    _bg,
                  ],
                ),
              ),
            ),
          ),

          // Köşe süsleri
          const Positioned(top: 0, left: 0, child: _Corner()),
          const Positioned(top: 0, right: 0, child: _Corner(flipH: true)),
          const Positioned(bottom: 0, left: 0, child: _Corner(flipV: true)),
          const Positioned(bottom: 0, right: 0, child: _Corner(flipH: true, flipV: true)),

          // İçerik
          FadeTransition(
            opacity: _fadeAnim,
            child: SafeArea(
              child: Column(
                children: [
                  _buildHud(event, progress),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          children: [
                            const SizedBox(height: 14),
                            _buildEventTitle(event.title),
                            const SizedBox(height: 12),
                            _buildQuestionCard(),
                            const SizedBox(height: 18),
                            _buildChoicesDivider(),
                            const SizedBox(height: 10),
                            ...List.generate(3.clamp(0, event.choices.length), (i) =>
                                _buildChoiceCard(i, choices[i], event)),
                            const SizedBox(height: 28),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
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

  // ── HUD: Rütbe + Yaş + tek satır stat ──────────────────────────────────
  Widget _buildHud(GameEvent event, double progress) {
    final p = _game.player;
    final activeStats = p.statMap.entries.where((e) => e.value > 0).toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Container(
      decoration: BoxDecoration(
        color: _panel,
        border: Border(bottom: BorderSide(color: _borderG.withValues(alpha: 0.5), width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Üst satır: rütbe | yaş | ilerleme
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Row(
              children: [
                AnimatedBuilder(
                  animation: _glowAnim,
                  builder: (_, __) => Text(
                    '⚔  ${p.rutbe.toUpperCase()}',
                    style: GoogleFonts.cinzel(
                      color: Color.lerp(_gold, _goldBr, _glowAnim.value),
                      fontSize: 9, letterSpacing: 2, fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text('YAŞ ${event.triggerAge}',
                    style: GoogleFonts.cinzel(color: _inkDim, fontSize: 9, letterSpacing: 2)),
                const Spacer(),
                Text('${_game.currentIndex + 1}/${_game.totalEvents}',
                    style: TextStyle(color: _inkDim, fontSize: 9)),
                const SizedBox(width: 8),
                SizedBox(
                  width: 60,
                  child: AnimatedBuilder(
                    animation: _glowAnim,
                    builder: (_, __) => LinearProgressIndicator(
                      value: progress, minHeight: 3,
                      backgroundColor: _goldDk,
                      valueColor: AlwaysStoppedAnimation<Color>(
                          Color.lerp(_gold, _goldBr, _glowAnim.value)!),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Tek satır stat barı — yatay scroll
          if (activeStats.isNotEmpty)
            SizedBox(
              height: 32,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
                child: Row(
                  children: activeStats.map((e) => _statChip(e.key, e.value)).toList(),
                ),
              ),
            )
          else
            const SizedBox(height: 6),
        ],
      ),
    );
  }

  Widget _statChip(String name, int value) {
    final ratio = (value / 10).clamp(0.0, 1.0);
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(name, style: TextStyle(color: _inkDim, fontSize: 9)),
          const SizedBox(width: 4),
          SizedBox(
            width: 36,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(1),
              child: LinearProgressIndicator(
                value: ratio, minHeight: 5,
                backgroundColor: const Color(0xFF1A1208),
                valueColor: const AlwaysStoppedAnimation<Color>(_gold),
              ),
            ),
          ),
          const SizedBox(width: 2),
          Text('$value', style: TextStyle(color: _gold, fontSize: 9)),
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

  Widget _buildChoiceCard(int i, String text, GameEvent event) {
    const labels = ['I', 'II', 'III'];
    final choice = event.choices[i];
    final isSelected = _selectedChoice == i;
    final isOther = _selectedChoice != null && _selectedChoice != i;
    final canTap = _typingDone && _selectedChoice == null;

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
              color: isSelected ? const Color(0xFF1E1200) : _panel2,
              border: Border.all(
                color: isSelected
                    ? Color.lerp(_gold, _goldBr, _glowAnim.value)!
                    : _border,
                width: isSelected ? 1.5 : 1,
              ),
              borderRadius: BorderRadius.circular(2),
              boxShadow: isSelected ? [
                BoxShadow(
                  color: _gold.withValues(alpha: 0.12 + 0.08 * _glowAnim.value),
                  blurRadius: 16,
                ),
              ] : null,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 28, height: 28,
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(right: 12, top: 1),
                  decoration: BoxDecoration(
                    color: isSelected ? _gold.withValues(alpha: 0.2) : _goldDk.withValues(alpha: 0.5),
                    border: Border.all(color: isSelected ? _gold : _border),
                  ),
                  child: Text(labels[i],
                      style: GoogleFonts.cinzel(
                        color: isSelected ? _goldBr : _gold,
                        fontWeight: FontWeight.bold, fontSize: 11,
                      )),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(text,
                          style: GoogleFonts.crimsonText(
                            color: isSelected ? const Color(0xFFFFEEB0) : _ink,
                            fontSize: 15, height: 1.55,
                          )),
                      const SizedBox(height: 6),
                      Text(choice.statLabel,
                          style: TextStyle(color: _inkDim, fontSize: 9, letterSpacing: 1)),
                    ],
                  ),
                ),
              ],
            ),
          ),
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

// ── Köşe Süsü ──────────────────────────────────────────────────────────────
class _Corner extends StatelessWidget {
  final bool flipH;
  final bool flipV;
  const _Corner({this.flipH = false, this.flipV = false});
  @override
  Widget build(BuildContext context) => Transform.scale(
    scaleX: flipH ? -1 : 1, scaleY: flipV ? -1 : 1,
    child: SizedBox(width: 48, height: 48,
        child: CustomPaint(painter: _CornerPainter())),
  );
}

class _CornerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = const Color(0xFF3D2800)..strokeWidth = 1.5..style = PaintingStyle.stroke;
    canvas.drawPath(Path()..moveTo(0,36)..lineTo(0,10)..quadraticBezierTo(0,0,10,0)..lineTo(36,0), p);
  }
  @override bool shouldRepaint(_) => false;
}
