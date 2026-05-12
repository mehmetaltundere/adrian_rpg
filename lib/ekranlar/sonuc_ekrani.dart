import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../oyun/oyun_yoneticisi.dart';
import '../saglaticilar/oyun_yoneticisi_saglaticisi.dart';
import '../saglaticilar/olay_akisi_saglaticisi.dart';
import '../saglaticilar/oyuncu_saglaticisi.dart';
import '../saglaticilar/dunya_motoru_saglaticisi.dart';
import 'giris_ekrani.dart';

const _parchment  = Color(0xFF0F0A05);

const _panelBg2   = Color(0xFF1E1610);
const _borderColor= Color(0xFF3D2800);
const _borderGold = Color(0xFF5A3D00);
const _gold       = Color(0xFFC9A84C);
const _goldBright = Color(0xFFFFE49A);
const _goldDark   = Color(0xFF2D1B00);
const _ink        = Color(0xFFD4C9B0);
const _inkDim     = Color(0xFF7A6F5A);

class ResultScreen extends ConsumerStatefulWidget {
  final GameManager game;
  const ResultScreen({super.key, required this.game});

  @override
  ConsumerState<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends ConsumerState<ResultScreen>
    with TickerProviderStateMixin {
  late AnimationController _glowCtrl;
  late AnimationController _revealCtrl;
  late AnimationController _sealCtrl;

  late Animation<double> _glowAnim;
  late Animation<double> _revealAnim;

  bool _showDetails = false;
  bool _showStats = false;

  @override
  void initState() {
    super.initState();

    _glowCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _revealCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _sealCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _glowAnim   = CurvedAnimation(parent: _glowCtrl, curve: Curves.easeInOut);
    _revealAnim = CurvedAnimation(parent: _revealCtrl, curve: Curves.easeOut);
    CurvedAnimation(parent: _sealCtrl, curve: Curves.elasticOut);

    // Sıralı animasyon
    Timer(const Duration(milliseconds: 400), () {
      if (mounted) _revealCtrl.forward();
    });
    Timer(const Duration(milliseconds: 1400), () {
      if (mounted) {
        _sealCtrl.forward();
        setState(() => _showDetails = true);
      }
    });
    Timer(const Duration(milliseconds: 2200), () {
      if (mounted) setState(() => _showStats = true);
    });
  }

  @override
  void dispose() {
    _glowCtrl.dispose();
    _revealCtrl.dispose();
    _sealCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lord  = widget.game.assignedLord;
    final desc  = widget.game.lordDescriptions[lord] ?? '';
    final motto = widget.game.lordMottoes[lord] ?? '';
    final stats = widget.game.player.statMap;

    final topStats = stats.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final displayed = topStats.where((e) => e.value > 0).take(8).toList();

    return Scaffold(
      backgroundColor: _parchment,
      body: Stack(
        children: [
          // Arka plan radyal ışık
          AnimatedBuilder(
            animation: _glowAnim,
            builder: (_, __) => Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 1.4,
                  colors: [
                    Color.lerp(const Color(0xFF2A1800), _parchment, _glowAnim.value * 0.7 + 0.3)!,
                    _parchment,
                  ],
                ),
              ),
            ),
          ),

          // Köşe süsleri
          const Positioned(top: 0, left: 0, child: _CornerOrnament()),
          const Positioned(top: 0, right: 0, child: _CornerOrnament(flipH: true)),
          const Positioned(bottom: 0, left: 0, child: _CornerOrnament(flipV: true)),
          const Positioned(bottom: 0, right: 0, child: _CornerOrnament(flipH: true, flipV: true)),

          // Ana içerik
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                children: [
                  const SizedBox(height: 36),

                  // "YOLCULUK TAMAMLANDI" üst yazı
                  Text(
                    '— YOLCULUK TAMAMLANDI —',
                    style: GoogleFonts.cinzel(
                      color: _inkDim,
                      fontSize: 10,
                      letterSpacing: 4,
                    ),
                  ),

                  const SizedBox(height: 8),
                  _buildTopDivider(),
                  const SizedBox(height: 24),

                  // Mühür ve lord ismi
                  _buildLordSeal(lord),
                  const SizedBox(height: 20),

                  // Açıklama ve motto
                  if (_showDetails) ...[
                    AnimatedBuilder(
                      animation: _revealAnim,
                      builder: (_, child) => Opacity(
                        opacity: _revealAnim.value,
                        child: Transform.translate(
                          offset: Offset(0, 20 * (1 - _revealAnim.value)),
                          child: child,
                        ),
                      ),
                      child: Column(
                        children: [
                          _buildDescBox(desc),
                          const SizedBox(height: 16),
                          _buildMotto(motto),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                  ] else
                    const SizedBox(height: 120),

                  // Stat bölümü
                  if (_showStats && displayed.isNotEmpty) ...[
                    AnimatedOpacity(
                      opacity: 1,
                      duration: const Duration(milliseconds: 600),
                      child: Column(
                        children: [
                          _buildStatsDivider(),
                          const SizedBox(height: 16),
                          ...displayed.map((e) => _buildStatRow(e.key, e.value)),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ],

                  // Son yaşanan olaylar
                  if (_showStats && widget.game.eventHistory.isNotEmpty) ...[
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: _panelBg2,
                        border: Border.all(color: _borderColor),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'SON OLAYLAR',
                            style: GoogleFonts.cinzel(
                              color: _inkDim,
                              fontSize: 12, letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ...widget.game.eventHistory.asMap().entries.map((e) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              children: [
                                Text('${e.key + 1}.',
                                  style: const TextStyle(color: _borderGold, fontSize: 11)),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(e.value,
                                    style: GoogleFonts.cinzel(
                                      color: _ink.withValues(alpha: 0.7),
                                      fontSize: 11,
                                    )),
                                ),
                              ],
                            ),
                          )),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Yeniden başla
                  if (_showDetails) ...[
                    _buildPlayAgainButton(context),
                    const SizedBox(height: 48),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopDivider() {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: _borderColor)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('✦', style: TextStyle(color: _gold.withOpacity(0.6), fontSize: 12)),
        ),
        Expanded(child: Container(height: 1, color: _borderColor)),
      ],
    );
  }

  Widget _buildLordSeal(String lord) {
    return AnimatedBuilder(
      animation: _glowAnim,
      builder: (_, __) => Column(
        children: [
          // Mühür dairesi
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Color.lerp(_borderGold, _gold, _glowAnim.value)!,
                width: 2,
              ),
              color: _goldDark.withOpacity(0.5),
              boxShadow: [
                BoxShadow(
                  color: _gold.withOpacity(0.1 + 0.1 * _glowAnim.value),
                  blurRadius: 28,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: Center(
              child: Text(
                '⚔',
                style: TextStyle(
                  fontSize: 36,
                  color: Color.lerp(_gold, _goldBright, _glowAnim.value),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            lord.toUpperCase(),
            textAlign: TextAlign.center,
            style: GoogleFonts.cinzel(
              color: Color.lerp(_gold, _goldBright, _glowAnim.value),
              fontSize: 22,
              letterSpacing: 3,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Senin Lordu',
            style: GoogleFonts.crimsonText(
              color: _inkDim,
              fontSize: 13,
              letterSpacing: 2,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescBox(String desc) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _panelBg2,
        border: Border.all(color: _borderColor, width: 1.5),
        borderRadius: BorderRadius.circular(2),
        boxShadow: [
          BoxShadow(
            color: _gold.withOpacity(0.05),
            blurRadius: 20,
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: _borderColor.withOpacity(0.4), width: 0.5),
                ),
              ),
            ),
          ),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: GoogleFonts.crimsonText(
              color: _ink,
              fontSize: 16,
              height: 1.75,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMotto(String motto) {
    return AnimatedBuilder(
      animation: _glowAnim,
      builder: (_, __) => Text(
        motto,
        textAlign: TextAlign.center,
        style: GoogleFonts.cinzel(
          color: Color.lerp(_gold, _goldBright, _glowAnim.value),
          fontSize: 13,
          fontStyle: FontStyle.italic,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildStatsDivider() {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: _borderColor)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'KARAKTERİN',
            style: GoogleFonts.cinzel(color: _inkDim, fontSize: 9, letterSpacing: 4),
          ),
        ),
        Expanded(child: Container(height: 1, color: _borderColor)),
      ],
    );
  }

  Widget _buildStatRow(String name, int value) {
    final barWidth = (value / 10).clamp(0.0, 1.0);
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              name,
              style: TextStyle(color: _inkDim, fontSize: 12),
            ),
          ),
          Expanded(
            child: AnimatedBuilder(
              animation: _glowAnim,
              builder: (_, __) => ClipRRect(
                borderRadius: BorderRadius.circular(1),
                child: LinearProgressIndicator(
                  value: barWidth,
                  minHeight: 7,
                  backgroundColor: const Color(0xFF1A1208),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Color.lerp(_gold, _goldBright, _glowAnim.value * 0.4)!,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            '$value',
            style: GoogleFonts.cinzel(
              color: _gold,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayAgainButton(BuildContext context) {
    return AnimatedBuilder(
      animation: _glowAnim,
      builder: (_, __) => SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          onPressed: () {
            ref.invalidate(gameManagerProvider);
            ref.invalidate(playerProvider);
            ref.invalidate(eventFlowProvider);
            ref.invalidate(worldEngineProvider);
            Navigator.pushAndRemoveUntil(
              context,
              PageRouteBuilder(
                pageBuilder: (_, anim, __) => const IntroScreen(),
                transitionsBuilder: (_, anim, __, child) =>
                    FadeTransition(opacity: anim, child: child),
                transitionDuration: const Duration(milliseconds: 800),
              ),
              (_) => false,
            );
          },
          style: OutlinedButton.styleFrom(
            side: BorderSide(
              color: Color.lerp(_borderColor, _borderGold, _glowAnim.value)!,
              width: 1.5,
            ),
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
            backgroundColor: _goldDark.withOpacity(0.3),
          ),
          child: Text(
            'YENİDEN BAŞLA',
            style: GoogleFonts.cinzel(
              color: Color.lerp(_inkDim, _gold, _glowAnim.value * 0.5),
              fontSize: 12,
              letterSpacing: 4,
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Köşe Süsü ────────────────────────────────────────────────────────────
class _CornerOrnament extends StatelessWidget {
  final bool flipH;
  final bool flipV;
  const _CornerOrnament({this.flipH = false, this.flipV = false});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scaleX: flipH ? -1 : 1,
      scaleY: flipV ? -1 : 1,
      child: SizedBox(
        width: 52,
        height: 52,
        child: CustomPaint(painter: _CornerPainter()),
      ),
    );
  }
}

class _CornerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF3D2800)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    canvas.drawPath(
      Path()
        ..moveTo(0, 36)
        ..lineTo(0, 10)
        ..quadraticBezierTo(0, 0, 10, 0)
        ..lineTo(36, 0),
      paint,
    );

    final paint2 = Paint()
      ..color = const Color(0xFFC9A84C).withOpacity(0.5)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    final cx = 12.0, cy = 12.0, r = 5.0;
    canvas.drawPath(
      Path()
        ..moveTo(cx, cy - r)
        ..lineTo(cx + r, cy)
        ..lineTo(cx, cy + r)
        ..lineTo(cx - r, cy)
        ..close(),
      paint2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
