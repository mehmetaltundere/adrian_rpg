import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../game/game_manager.dart';
import 'game_screen.dart';
import '../services/legacy_service.dart';

class GameOverScreen extends StatefulWidget {
  final GameManager game;

  const GameOverScreen({super.key, required this.game});

  @override
  State<GameOverScreen> createState() => _GameOverScreenState();
}

class _GameOverScreenState extends State<GameOverScreen> with SingleTickerProviderStateMixin {
  late AnimationController _fadeCtrl;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))..forward();
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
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
    final legacyScore = LegacyService.calculateLegacyScore(widget.game.player, widget.game.flags);
    final isNaturalDeath = widget.game.player.age >= 50;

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
                Icon(
                  isNaturalDeath ? Icons.hourglass_empty : Icons.water_drop,
                  color: const Color(0xFF8A2E2E),
                  size: 64,
                ),
                const SizedBox(height: 24),
                Text(
                  isNaturalDeath ? 'YOLUN SONU' : 'ÖLÜM SİZİ BULDU',
                  style: GoogleFonts.cinzel(
                    color: const Color(0xFF8A2E2E),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  isNaturalDeath
                      ? 'Yıllar geçti, kılıcınız paslandı ve gücünüz tükendi. Ancak adınız Adrian topraklarında yankılanmaya devam edecek.'
                      : (widget.game.flags.deathReason ?? 'Yanlış bir karar verdiniz. Kaderinizin iplikleri burada koptu. Ancak zaman, doğru kararları verenler için baştan akabilir.'),
                  style: GoogleFonts.crimsonText(
                    color: const Color(0xFFD4C9B0).withValues(alpha: 0.7),
                    fontSize: 18,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                // Hayat Özeti (Yeni)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  margin: const EdgeInsets.only(bottom: 24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF151010),
                    border: Border.all(color: const Color(0xFF3D2800)),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    children: [
                      Text('HAYAT ÖZETİ', style: GoogleFonts.cinzel(color: const Color(0xFFD4C9B0), fontSize: 14, letterSpacing: 2)),
                      const SizedBox(height: 16),
                      _buildSummaryRow('Son Yaş', '${widget.game.player.age}'),
                      _buildSummaryRow('Çocuklar', '${widget.game.flags.children.length}'),
                      _buildSummaryRow('Torunlar', '${_calculateGrandchildren()}'),
                      _buildSummaryRow('Prestij', '${widget.game.flags.prestige}'),
                      _buildSummaryRow('Altın', '${widget.game.flags.gold}'),
                    ],
                  ),
                ),

                // Legacy Card
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1515),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFD4C9B0).withValues(alpha: 0.3)),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'SÜLALE MİRASI',
                        style: GoogleFonts.cinzel(
                          color: const Color(0xFFD4C9B0),
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Divider(color: Color(0xFF8A2E2E), height: 32),
                      _buildLegacyRow('Sülale Puanı', legacyScore.toString()),
                      _buildLegacyRow('Yaşanan Yıl', widget.game.player.age.toString()),
                      _buildLegacyRow('Varis Sayısı', widget.game.flags.children.length.toString()),
                      _buildLegacyRow('Ünvan', widget.game.player.rutbe),
                      if (widget.game.flags.children.isNotEmpty) ...[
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
                          children: widget.game.flags.children.map((c) => 
                            Chip(
                              label: Text(c.isim, style: const TextStyle(fontSize: 12)),
                              backgroundColor: const Color(0xFF2A2020),
                              labelStyle: const TextStyle(color: Color(0xFFD4C9B0)),
                            )
                          ).toList(),
                        ),
                      ],
                    ],
                  ),
                ),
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
