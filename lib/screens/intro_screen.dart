import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'character_creation_screen.dart';
import '../services/audio_service.dart';

const _introText =
    'Adrian Kıtası güneşe hasret. Toprak, yıllardır yağan yağmurdan değil, dökülen kandan çamurlaşmış durumda.\n\n'
    'Eski imparatorluk çökeli çok oldu. Taht boş. Koca kıta, tacı kendi başlarına geçirmek isteyen yedi kudretli savaş lordunun bitmek bilmeyen ihtiraslarına sahne oluyor.\n\n'
    'Kuzeyde Musakkaan, fethin ganimeti ve savaşın coşkusu için saldırıyor.\n'
    '"Başarımız İştahımızdan."\n\n'
    'Doğuda Kızıl Şafak Uğur, binlerce askeri tek bir zihin gibi yönetiyor.\n'
    '"Hep Beraber Tek Ruh."\n\n'
    'Dağ geçitlerinde Demir Yürek Osmaniye sarsılmaz duruyor.\n'
    '"Kanımızla ve Çeliğimizle Buradayız."\n\n'
    'Batı limanlarında Gönülçelen Ahmet, savaşları daha başlamadan bitiriyor.\n'
    '"Kaleler kılıçla, gönüller bakışlarla düşer."\n\n'
    'Merkezde Deli Mehmet, zırh bile giymeden düşman saflarının kalbine sürüyor atını.\n'
    '"Tek Deli, Bin Ölü."\n\n'
    'Gölgelerde Yiğit Kral Katili entrika ve ihaneti ustalıkla örüyor.\n'
    '"Güçlü Olan Hak Eder."\n\n'
    'Ve hepsinin rüyalarına giren karanlık silüet... Kankusturan Emir.\n'
    '"Merhamet, Zayıfların Bahanesidir."\n\n'
    'Yedi lider. Yedi ordu. Parçalanmış bir kıta.\n\n'
    'Sen... isimsiz bir yolcusun. Atının terkisinde bir eyer, belinde körelmeye yüz tutmuş bir kılıçla bir yol ayrımındasın.\n\n'
    'Hikayen başlıyor...';

// ─── Renkler ────────────────────────────────────────────────────────────────
const _parchment  = Color(0xFF1A130A);   // koyu parşömen zemin
const _parchmentL = Color(0xFF221A0F);   // hafif açık panel
const _gold       = Color(0xFFC9A84C);
const _goldBright = Color(0xFFFFE49A);
const _goldDark   = Color(0xFF3D2800);
const _ink        = Color(0xFFD4C9B0);
const _inkDim     = Color(0xFF7A6F5A);
const _rubyRed    = Color(0xFF8B1A1A);

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with TickerProviderStateMixin {
  String _displayed = '';
  int _charIndex = 0;
  bool _done = false;
  Timer? _timer;

  late AnimationController _glowCtrl;
  late AnimationController _candleCtrl;
  late Animation<double> _glowAnim;
  late Animation<double> _candleAnim;

  final _rng = Random();

  bool _hasStarted = false;

  @override
  void initState() {
    super.initState();

    _glowCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _candleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _glowAnim = CurvedAnimation(parent: _glowCtrl, curve: Curves.easeInOut);
    _candleAnim = CurvedAnimation(parent: _candleCtrl, curve: Curves.easeInOut);
  }

  void _beginIntro() {
    setState(() {
      _hasStarted = true;
    });
    _timer = Timer.periodic(const Duration(milliseconds: 45), _tick);

    // BGM ve Giriş Sesi Başlat
    AudioService().playBGM('audio/bgm.mp3');
    AudioService().playSFX('audio/giris_sesi.mp3');
  }

  void _tick(Timer t) {
    if (_charIndex >= _introText.length) {
      t.cancel();
      if (mounted) setState(() => _done = true);
      return;
    }
    if (mounted) {
      setState(() {
        _displayed += _introText[_charIndex];
        _charIndex++;
      });
    }
  }

  void _skipToEnd() {
    _timer?.cancel();
    if (mounted) {
      setState(() {
        _displayed = _introText;
        _charIndex = _introText.length;
        _done = true;
      });
    }
  }

  void _startGame() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, anim, __) => const CharacterCreationScreen(),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _glowCtrl.dispose();
    _candleCtrl.dispose();
    AudioService().stopSFX();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_hasStarted) {
      return Scaffold(
        backgroundColor: _parchment,
        body: Center(
          child: ElevatedButton(
            onPressed: _beginIntro,
            style: ElevatedButton.styleFrom(
              backgroundColor: _parchmentL,
              side: const BorderSide(color: _gold, width: 2),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            ),
            child: Text(
              'HİKAYEYE BAŞLA',
              style: GoogleFonts.cinzel(color: _gold, fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: _parchment,
      body: GestureDetector(
        onTap: _done ? null : _skipToEnd,
        child: Stack(
          children: [
            // ── Arka plan doku efekti ────────────────────────────────
            Positioned.fill(child: _buildBgTexture()),

            // ── Ana içerik ───────────────────────────────────────────
            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 16),

                  // Üst süslü başlık
                  _buildHeader(),

                  // Metin alanı
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(28, 12, 28, 4),
                      child: Column(
                        children: [
                          // Süslü bordür + metin
                          _buildScrollFrame(
                            child: Text(
                              _displayed,
                              style: GoogleFonts.crimsonText(
                                color: _ink,
                                fontSize: 16,
                                height: 1.8,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Alt buton alanı
                  _buildFooter(),
                  const SizedBox(height: 16),
                ],
              ),
            ),

            // ── Köşe süsleri ─────────────────────────────────────────
            const Positioned(top: 8, left: 8, child: _CornerOrnament()),
            const Positioned(top: 8, right: 8, child: _CornerOrnament(flipH: true)),
            const Positioned(bottom: 8, left: 8, child: _CornerOrnament(flipV: true)),
            const Positioned(bottom: 8, right: 8, child: _CornerOrnament(flipH: true, flipV: true)),
          ],
        ),
      ),
    );
  }

  Widget _buildBgTexture() {
    return AnimatedBuilder(
      animation: _glowAnim,
      builder: (_, __) => Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -0.3),
            radius: 1.4,
            colors: [
              Color.lerp(const Color(0xFF2A1C0A), const Color(0xFF1A130A), _glowAnim.value)!,
              const Color(0xFF0F0905),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        AnimatedBuilder(
          animation: _glowAnim,
          builder: (_, __) => Text(
            '- BÖLÜM I -',
            style: GoogleFonts.cinzel(
              color: Color.lerp(_gold, _goldBright, _glowAnim.value),
              fontSize: 11,
              letterSpacing: 6,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'KÖKLER VE KAN',
          style: GoogleFonts.cinzel(
            color: _gold,
            fontSize: 22,
            letterSpacing: 4,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        _buildOrnamentalDivider(),
      ],
    );
  }

  Widget _buildScrollFrame({required Widget child}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _parchmentL,
        border: Border.all(color: _goldDark, width: 1.5),
        borderRadius: BorderRadius.circular(2),
        boxShadow: [
          BoxShadow(
            color: _gold.withOpacity(0.06),
            blurRadius: 24,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Stack(
        children: [
          // İç bordür
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: _goldDark.withOpacity(0.5), width: 0.5),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _buildOrnamentalDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(child: Container(height: 1, color: _goldDark)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text('✦ ✦ ✦',
                style: TextStyle(color: _gold.withOpacity(0.7), fontSize: 9, letterSpacing: 4)),
          ),
          Expanded(child: Container(height: 1, color: _goldDark)),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    if (!_done) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: TextButton(
          onPressed: _skipToEnd,
          child: Text(
            '— Atla —',
            style: GoogleFonts.cinzel(color: _inkDim, fontSize: 12, letterSpacing: 2),
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 12, 28, 8),
      child: Column(
        children: [
          _buildOrnamentalDivider(),
          const SizedBox(height: 16),
          AnimatedBuilder(
            animation: _glowAnim,
            builder: (_, __) => SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _startGame,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.lerp(const Color(0xFF2D1800), const Color(0xFF3A2200), _glowAnim.value),
                  side: BorderSide(
                    color: Color.lerp(_gold, _goldBright, _glowAnim.value)!,
                    width: 1.5,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
                  elevation: 8,
                  shadowColor: _gold.withOpacity(0.3),
                ),
                child: Text(
                  'HİKAYEMİ BAŞLAT',
                  style: GoogleFonts.cinzel(
                    color: Color.lerp(_gold, _goldBright, _glowAnim.value),
                    fontSize: 15,
                    letterSpacing: 4,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Köşe Süsü ───────────────────────────────────────────────────────────────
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
        width: 48,
        height: 48,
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

    final path = Path()
      ..moveTo(0, 32)
      ..lineTo(0, 8)
      ..quadraticBezierTo(0, 0, 8, 0)
      ..lineTo(32, 0);

    canvas.drawPath(path, paint);

    // İç diamond
    final paint2 = Paint()
      ..color = const Color(0xFFC9A84C).withOpacity(0.6)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    final cx = 10.0, cy = 10.0;
    final diamondPath = Path()
      ..moveTo(cx, cy - 5)
      ..lineTo(cx + 5, cy)
      ..lineTo(cx, cy + 5)
      ..lineTo(cx - 5, cy)
      ..close();

    canvas.drawPath(diamondPath, paint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
