import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../game/game_manager.dart';
import 'game_screen.dart';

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
    return Scaffold(
      backgroundColor: const Color(0xFF0A0505),
      body: FadeTransition(
        opacity: _fadeCtrl,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.water_drop, color: Color(0xFF8A2E2E), size: 64),
                const SizedBox(height: 24),
                Text(
                  'ÖLÜM SİZİ BULDU',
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
                  'Yanlış bir karar verdiniz. Kaderinizin iplikleri burada koptu. Ancak zaman, doğru kararları verenler için baştan akabilir.',
                  style: GoogleFonts.crimsonText(
                    color: const Color(0xFFD4C9B0).withValues(alpha: 0.7),
                    fontSize: 18,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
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
}
