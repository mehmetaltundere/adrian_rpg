import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../oyun/oyun_yoneticisi.dart';
import '../modeller/lord_hanedanligi.dart';
import 'oyun_ekrani.dart';

// Renk paleti
const _bg     = Color(0xFF0F0A05);
const _panel  = Color(0xFF1A1208);
const _border = Color(0xFF3D2800);
const _gold   = Color(0xFFC9A84C);
const _goldBr = Color(0xFFFFE49A);
const _ink    = Color(0xFFD4C9B0);
const _inkDim = Color(0xFF7A6F5A);

class FinaleScreen extends StatefulWidget {
  final GameManager game;
  const FinaleScreen({super.key, required this.game});

  @override
  State<FinaleScreen> createState() => _FinaleScreenState();
}

class _FinaleScreenState extends State<FinaleScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowCtrl;
  late Animation<double> _glowAnim;

  // Hangi lord seçildi
  LordFaction? _selected;
  bool _confirmed = false;

  // Gelen lordlar (top 2 stat'a göre)
  late List<LordFaction> _arrivedLords;
  String _typedNarrative = '';
  int _charIdx = 0;
  bool _narrativeDone = false;
  Timer? _typeTimer;

  static const _narrative =
      '''Arenadaki kanlı müsabaka sona erdi. Şampiyon sensin.

Kalabalığın tezahüratları hâlâ kulaklarında çınlarken, dinlenmek için turnuva alanının altındaki loş çadırına çekildin. Zırhını yeni çıkarmıştın ki, çadırın kapısı aralandı.

İçeri girenler tebrike gelen sıradan insanlar değil.

Adrian Kıtasının kaderini belirleyen Lordların özel elçileri... Yıllarca verdiğin kararlar, sergilediğin yetenekler bu kapıya getirdi onları.

Sana yemin teklif ediyorlar.

Kaderini sen seçeceksin.''';

  @override
  void initState() {
    super.initState();
    _glowCtrl = AnimationController(
      vsync: this, duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _glowAnim = CurvedAnimation(parent: _glowCtrl, curve: Curves.easeInOut);

    _arrivedLords = widget.game.matchingLords;

    _typeTimer = Timer.periodic(const Duration(milliseconds: 18), (t) {
      if (_charIdx >= _narrative.length) {
        t.cancel();
        if (mounted) setState(() => _narrativeDone = true);
        return;
      }
      if (mounted) setState(() {
        _typedNarrative += _narrative[_charIdx];
        _charIdx++;
      });
    });
  }

  @override
  void dispose() {
    _typeTimer?.cancel();
    _glowCtrl.dispose();
    super.dispose();
  }

  void _skipNarrative() {
    if (_narrativeDone) return;
    _typeTimer?.cancel();
    setState(() {
      _typedNarrative = _narrative;
      _charIdx = _narrative.length;
      _narrativeDone = true;
    });
  }

  void _confirmChoice() {
    if (_selected == null) return;
    widget.game.chooseLord(_selected!);
    widget.game.beginPostFinale();
    setState(() => _confirmed = true);

    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, anim, __) => GameScreen(game: widget.game),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
          transitionDuration: const Duration(milliseconds: 1000),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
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
                  center: Alignment.topCenter, radius: 1.3,
                  colors: [
                    Color.lerp(const Color(0xFF2A1800), _bg, _glowAnim.value * 0.6 + 0.4)!,
                    _bg,
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: GestureDetector(
              onTap: _narrativeDone ? null : _skipNarrative,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
                child: Column(
                  children: [
                    // Başlık
                    _buildHeader(),
                    const SizedBox(height: 20),

                    // Typewriter anlatı
                    _buildNarrativeBox(),
                    const SizedBox(height: 24),

                    // Elçiler (anlatı bittikten sonra görünür)
                    if (_narrativeDone) ...[
                      _buildDivider('ELÇILER ÖNE ÇIKIYOR'),
                      const SizedBox(height: 16),
                      ..._arrivedLords.map((l) => _buildEmissaryCard(l)),
                      const SizedBox(height: 20),

                      // Onay butonu
                      if (_selected != null && !_confirmed)
                        _buildConfirmButton(),
                    ],

                    if (_confirmed)
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: AnimatedBuilder(
                          animation: _glowAnim,
                          builder: (_, __) => Text(
                            'Yemin edildi.\nYeni bir hayat başlıyor...',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.cinzel(
                              color: Color.lerp(_gold, _goldBr, _glowAnim.value),
                              fontSize: 16, letterSpacing: 2,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          // Köşe süsleri
          const Positioned(top: 0, left: 0, child: _Corner()),
          const Positioned(top: 0, right: 0, child: _Corner(flipH: true)),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return AnimatedBuilder(
      animation: _glowAnim,
      builder: (_, __) => Column(
        children: [
          Text('BÖLÜM II — KADER AYRIMI',
              style: GoogleFonts.cinzel(
                color: Color.lerp(_inkDim, _gold, _glowAnim.value * 0.4),
                fontSize: 10, letterSpacing: 5,
              )),
          const SizedBox(height: 6),
          Text('YAŞ 20',
              style: GoogleFonts.cinzel(
                color: Color.lerp(_gold, _goldBr, _glowAnim.value),
                fontSize: 28, letterSpacing: 4, fontWeight: FontWeight.bold,
              )),
        ],
      ),
    );
  }

  Widget _buildNarrativeBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _panel,
        border: Border.all(color: _border, width: 1.5),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_typedNarrative,
              style: GoogleFonts.crimsonText(
                color: _ink, fontSize: 16, height: 1.8,
                fontStyle: FontStyle.italic,
              )),
          if (!_narrativeDone) ...[
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: Text('Dokunarak atla  →',
                  style: TextStyle(color: _inkDim, fontSize: 10)),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDivider(String label) {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: _border)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(label,
              style: GoogleFonts.cinzel(
                  color: _inkDim, fontSize: 8, letterSpacing: 3)),
        ),
        Expanded(child: Container(height: 1, color: _border)),
      ],
    );
  }

  Widget _buildEmissaryCard(LordFaction lord) {
    final isSelected = _selected == lord;
    final top2 = widget.game.player.topTwoStatKeys;
    // Hangi stat sebebiyle geldi?
    final matchStat = lord.matchStats.intersection(top2.toSet()).firstOrNull
        ?? lord.matchStats.first;

    return AnimatedBuilder(
      animation: _glowAnim,
      builder: (_, __) => GestureDetector(
        onTap: _confirmed ? null : () => setState(() => _selected = lord),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF1E1200) : _panel,
            border: Border.all(
              color: isSelected
                  ? Color.lerp(_gold, _goldBr, _glowAnim.value)!
                  : _border,
              width: isSelected ? 1.5 : 1,
            ),
            borderRadius: BorderRadius.circular(4),
            boxShadow: isSelected ? [
              BoxShadow(
                color: _gold.withValues(alpha: 0.12 + 0.08 * _glowAnim.value),
                blurRadius: 20,
              ),
            ] : null,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gölge Elçi (Silüet)
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black,
                  border: Border.all(color: _border, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: _gold.withValues(alpha: isSelected ? 0.2 : 0.0),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: Icon(
                    Icons.person_outline,
                    color: _inkDim.withValues(alpha: 0.3),
                    size: 36,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Konuşma Balonu ve Detaylar
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(lord.displayName.toUpperCase(),
                            style: GoogleFonts.cinzel(
                              color: isSelected
                                  ? Color.lerp(_gold, _goldBr, _glowAnim.value)
                                  : _gold,
                              fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 2,
                            )),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            border: Border.all(color: _border),
                            color: const Color(0xFF2D1800).withValues(alpha: 0.7),
                          ),
                          child: Text(
                            matchStat.toUpperCase(),
                            style: TextStyle(color: _gold, fontSize: 9, letterSpacing: 2),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Konuşma Balonu
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F0A05).withValues(alpha: 0.5),
                        border: Border(left: BorderSide(color: _border, width: 3)),
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(4),
                          bottomRight: Radius.circular(4),
                          bottomLeft: Radius.circular(4),
                        ),
                      ),
                      child: Text(
                        lord.emissarySpeech(matchStat),
                        style: GoogleFonts.crimsonText(
                          color: isSelected ? _ink : _inkDim,
                          fontSize: 15, height: 1.6, fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(lord.motto,
                        style: GoogleFonts.cinzel(
                          color: _gold.withValues(alpha: 0.5),
                          fontSize: 9, letterSpacing: 1.5,
                        )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildConfirmButton() {
    return AnimatedBuilder(
      animation: _glowAnim,
      builder: (_, __) => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _confirmChoice,
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.lerp(const Color(0xFF2D1800), const Color(0xFF3A2200), _glowAnim.value),
            side: BorderSide(
              color: Color.lerp(_gold, _goldBr, _glowAnim.value)!,
              width: 1.5,
            ),
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
          ),
          child: Text(
            '${_selected!.displayName.toUpperCase()}\'A BİAT ET',
            style: GoogleFonts.cinzel(
              color: Color.lerp(_gold, _goldBr, _glowAnim.value),
              fontSize: 14, letterSpacing: 3, fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class _Corner extends StatelessWidget {
  final bool flipH;
  const _Corner({this.flipH = false});
  @override
  Widget build(BuildContext context) => Transform.scale(
    scaleX: flipH ? -1 : 1,
    child: SizedBox(
      width: 48, height: 48,
      child: CustomPaint(painter: _CornerPainter()),
    ),
  );
}

class _CornerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = const Color(0xFF3D2800)..strokeWidth = 1.5..style = PaintingStyle.stroke;
    canvas.drawPath(Path()..moveTo(0,36)..lineTo(0,10)..quadraticBezierTo(0,0,10,0)..lineTo(36,0), p);
    final p2 = Paint()..color = const Color(0xFFC9A84C).withValues(alpha: 0.5)..strokeWidth = 0.8..style = PaintingStyle.stroke;
    canvas.drawPath(Path()..moveTo(12,7)..lineTo(17,12)..lineTo(12,17)..lineTo(7,12)..close(), p2);
  }
  @override bool shouldRepaint(_) => false;
}
