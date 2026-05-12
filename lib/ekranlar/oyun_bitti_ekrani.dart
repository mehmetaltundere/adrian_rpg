import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';
import '../oyun/oyun_yoneticisi.dart';
import 'oyun_ekrani.dart';
import '../servisler/eski_versiyon_servisi.dart';
import '../servisler/ses_servisi.dart';

class GameOverScreen extends StatefulWidget {
  final GameManager game;

  const GameOverScreen({super.key, required this.game});

  @override
  State<GameOverScreen> createState() => _GameOverScreenState();
}

class _GameOverScreenState extends State<GameOverScreen> with SingleTickerProviderStateMixin {
  late AnimationController _fadeCtrl;
  late VideoPlayerController _videoCtrl;
  bool _videoReady = false;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))..forward();
    AudioService().stopBGM();

    _videoCtrl = VideoPlayerController.asset('assets/videolar/olum_sahnesi.mp4')
      ..initialize().then((_) {
        if (mounted) setState(() => _videoReady = true);
        _videoCtrl.setVolume(1.0);
        _videoCtrl.play();
      });
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    _videoCtrl.dispose();
    super.dispose();
  }

  void _restartGame() {
    widget.game.resetGame();
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => GameScreen(game: widget.game),
        transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 1000),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final legacyScore    = LegacyService.calculateLegacyScore(widget.game.player, widget.game.flags);
    final isNaturalDeath = widget.game.player.age >= 50;
    final isKing         = widget.game.flags.isKing;
    final wives          = widget.game.flags.wives;
    final children       = widget.game.flags.children;

    // Renk teması: kral → altın, normal → kırmızı
    const heroColor  = Color(0xFF8A2E2E);
    const kingColor  = Color(0xFFBFA030);
    final accentColor = isKing ? kingColor : heroColor;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0505),
      body: FadeTransition(
        opacity: _fadeCtrl,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 64),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ── ÖLDÜNÜZ YAZISI ──────────────────────────────────────────────────
                Text(
                  'Ö L D Ü N Ü Z',
                  style: GoogleFonts.cinzel(
                    color: const Color(0xFFD4C9B0),
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 6,
                  ),
                ),
                const SizedBox(height: 20),

                // ── Ölüm Sahnesi (Video) ────────────────────────────────────────────
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: accentColor.withValues(alpha: 0.6), width: 2),
                    boxShadow: [
                      BoxShadow(color: accentColor.withValues(alpha: 0.25), blurRadius: 24, spreadRadius: 2),
                    ],
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: _videoReady
                      ? AspectRatio(
                          aspectRatio: _videoCtrl.value.aspectRatio,
                          child: VideoPlayer(_videoCtrl),
                        )
                      : const SizedBox(
                          width: double.infinity,
                          height: 200,
                          child: Center(child: CircularProgressIndicator(color: Color(0xFF8A2E2E))),
                        ),
                ),
                const SizedBox(height: 24),

                // ── Başlık ─────────────────────────────────────────────────
                Text(
                  isKing && isNaturalDeath
                      ? 'KRAL\'IN SON GÜNÜ'
                      : (isNaturalDeath ? 'YOLUN SONU' : 'ÖLÜM SİZİ BULDU'),
                  style: GoogleFonts.cinzel(
                    color: accentColor,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  isNaturalDeath
                      ? (isKing
                          ? 'Taç ağırdı, omuz dayanıklıydı. Bir ömür boyunca kıtayı yönettiniz. Adınız tarihe geçti — iyi ya da kötü, sonsuza kadar orada.'
                          : 'Yıllar geçti, kılıcınız paslandı ve gücünüz tükendi. Ancak adınız Adrian topraklarında yankılanmaya devam edecek.')
                      : (widget.game.flags.deathReason ?? 'Yanlış bir karar verdiniz. Kaderinizin iplikleri burada koptu. Ancak zaman, doğru kararları verenler için baştan akabilir.'),
                  style: GoogleFonts.crimsonText(
                    color: const Color(0xFFD4C9B0).withValues(alpha: 0.7),
                    fontSize: 18,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // ── Hayat Özeti ────────────────────────────────────────────
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  margin: const EdgeInsets.only(bottom: 24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF151010),
                    border: Border.all(color: accentColor.withValues(alpha: 0.4)),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Column(
                    children: [
                      Text('HAYAT ÖZETİ', style: GoogleFonts.cinzel(color: const Color(0xFFD4C9B0), fontSize: 14, letterSpacing: 2)),
                      const SizedBox(height: 16),
                      _buildSummaryRow('Son Yaş', '${widget.game.player.age}'),
                      if (wives.isNotEmpty) _buildSummaryRow('Eş', wives.map((w) => w.isim).join(', ')),
                      _buildSummaryRow('Çocuklar', '${children.length}'),
                      _buildSummaryRow('Torunlar', '${_calculateGrandchildren()}'),
                      _buildSummaryRow('Prestij', '${widget.game.flags.prestige}'),
                      _buildSummaryRow('Altın', '${widget.game.flags.gold}'),
                    ],
                  ),
                ),

                // ── Sülale Mirası ──────────────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: isKing ? const Color(0xFF1A1800) : const Color(0xFF1A1515),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: accentColor.withValues(alpha: 0.35)),
                    boxShadow: isKing
                        ? [BoxShadow(color: kingColor.withValues(alpha: 0.08), blurRadius: 20)]
                        : null,
                  ),
                  child: Column(
                    children: [
                      if (isKing) ...[
                        Text('♛', style: TextStyle(color: kingColor, fontSize: 28)),
                        const SizedBox(height: 4),
                      ],
                      Text(
                        'SÜLALE MİRASI',
                        style: GoogleFonts.cinzel(
                          color: isKing ? kingColor : const Color(0xFFD4C9B0),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Divider(color: accentColor.withValues(alpha: 0.5), height: 32),
                      _buildLegacyRow('Sülale Puanı', legacyScore.toString()),
                      _buildLegacyRow('Yaşanan Yıl', widget.game.player.age.toString()),
                      _buildLegacyRow('Ünvan', widget.game.player.rutbe),
                      if (wives.isNotEmpty)
                        _buildLegacyRow('Eşler', wives.map((w) => w.isim).join(' · ')),
                      _buildLegacyRow('Varis Sayısı', children.length.toString()),
                      if (children.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        Text(
                          'VARİSLERİNİZ',
                          style: GoogleFonts.cinzel(
                            color: const Color(0xFFD4C9B0).withValues(alpha: 0.5),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: children.map((c) {
                            final isHeir = widget.game.flags.heir?.id == c.id;
                            return Chip(
                              label: Text(
                                isHeir ? '♛ ${c.isim}' : c.isim,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isHeir ? kingColor : const Color(0xFFD4C9B0),
                                ),
                              ),
                              backgroundColor: isHeir
                                  ? kingColor.withValues(alpha: 0.12)
                                  : const Color(0xFF2A2020),
                              side: BorderSide(
                                color: isHeir ? kingColor.withValues(alpha: 0.4) : Colors.transparent,
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ],
                  ),
                ),

                // ── Son Olaylar ───────────────────────────────────────
                if (widget.game.eventHistory.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1008).withValues(alpha: 0.8),
                      border: Border.all(color: const Color(0xFF3D2800)),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SON OLAYLAR',
                          style: GoogleFonts.cinzel(
                            color: const Color(0xFFD4C9B0).withValues(alpha: 0.5),
                            fontSize: 12, letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ...widget.game.eventHistory.asMap().entries.map((e) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            children: [
                              Text('${e.key + 1}.',
                                style: const TextStyle(
                                  color: Color(0xFF5A3D00), fontSize: 11)),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(e.value,
                                  style: GoogleFonts.cinzel(
                                    color: const Color(0xFFD4C9B0).withValues(alpha: 0.7),
                                    fontSize: 11,
                                  )),
                              ),
                            ],
                          ),
                        )),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 48),
                ElevatedButton(
                  onPressed: _restartGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8A2E2E).withValues(alpha: 0.2),
                    side: const BorderSide(color: Color(0xFF8A2E2E), width: 1.5),
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                  child: Text(
                    'KADERİ YENİDEN YAZ',
                    style: GoogleFonts.cinzel(
                      color: const Color(0xFFD4C9B0),
                      fontSize: 16,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) => _buildLegacyRow(label, value);

  int _calculateGrandchildren() {
    int total = 0;
    if (widget.game.player.age > 40) {
      for (var _ in widget.game.flags.children) {
        total += widget.game.player.age > 45 ? 2 : 1;
      }
    }
    return total;
  }

  Widget _buildLegacyRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.crimsonText(color: const Color(0xFFD4C9B0).withValues(alpha: 0.6), fontSize: 16),
          ),
          Text(
            value,
            style: GoogleFonts.cinzel(color: const Color(0xFFD4C9B0), fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
