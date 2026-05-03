import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/game_flags.dart';
import '../../models/lord_faction.dart';

class KingdomDetailScreen extends StatelessWidget {
  final LordFaction faction;
  final GameFlags flags;

  const KingdomDetailScreen({
    super.key,
    required this.faction,
    required this.flags,
  });

  static const _gold = Color(0xFFD4A54A);
  static const _goldBr = Color(0xFFE8C36A);
  static const _goldDk = Color(0xFF8B7340);

  // Parşömen renkleri
  static const _parchment = Color(0xFFF5E6C8);
  static const _parchDark = Color(0xFFD4B896);
  static const _parchEdge = Color(0xFFC4A67A);
  static const _inkDark = Color(0xFF2C1810);
  static const _inkMed = Color(0xFF4A3728);
  static const _inkLight = Color(0xFF6B5744);

  @override
  Widget build(BuildContext context) {
    final isDead = flags.deadLords.contains(faction);
    final isMyLord = flags.chosenLord == faction;
    final tc = faction.themeColor;
    final tr = faction.toprakRengi;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0A04),
      body: SafeArea(
        child: Row(
          children: [
            // ─── SOL: Büyük Portre ───────────────────────────
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 12, 24),
                child: Column(
                  children: [
                    // Geri butonu
                    Align(
                      alignment: Alignment.topLeft,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: _gold),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    // Portre
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: tc, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: tc.withValues(alpha: 0.3),
                              blurRadius: 25, spreadRadius: 3,
                            ),
                            BoxShadow(
                              color: tr.withValues(alpha: 0.2),
                              blurRadius: 35, spreadRadius: 5,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(7),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Hero(
                                tag: 'lord_${faction.name}',
                                child: Image.asset(
                                  faction.imagePath,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    color: tc.withValues(alpha: 0.3),
                                    child: const Center(
                                      child: Icon(Icons.shield, color: _gold, size: 80),
                                    ),
                                  ),
                                ),
                              ),
                              // Alt gradient
                              Positioned(
                                bottom: 0, left: 0, right: 0, height: 80,
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        Color.lerp(tc, tr, 0.5)!.withValues(alpha: 0.6),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              if (isDead)
                                Container(
                                  color: Colors.black.withValues(alpha: 0.6),
                                  child: Center(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.close, color: Colors.red.shade900, size: 80),
                                        Text('ÖLÜ', style: GoogleFonts.cinzel(
                                          color: Colors.red.shade900,
                                          fontSize: 28, fontWeight: FontWeight.bold,
                                        )),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ─── SAĞ: Parşömen Bilgi Paneli ─────────────────
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 24, 24),
                child: Container(
                  decoration: BoxDecoration(
                    // Parşömen arka plan
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFF5E6C8),
                        Color(0xFFECD8B0),
                        Color(0xFFE8D0A4),
                        Color(0xFFF0DDB8),
                      ],
                      stops: [0.0, 0.3, 0.7, 1.0],
                    ),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: _parchEdge, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        blurRadius: 20, spreadRadius: 2,
                      ),
                      // İç kenar eskitme efekti
                      BoxShadow(
                        color: _parchEdge.withValues(alpha: 0.4),
                        blurRadius: 8, spreadRadius: -2,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Stack(
                      children: [
                        // Eskitme lekeleri
                        Positioned(
                          top: -20, right: -20,
                          child: Container(
                            width: 120, height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  _parchDark.withValues(alpha: 0.3),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -30, left: -30,
                          child: Container(
                            width: 150, height: 150,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  _parchDark.withValues(alpha: 0.25),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                        // Kenar eskitme
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  _parchEdge.withValues(alpha: 0.2),
                                  Colors.transparent,
                                  Colors.transparent,
                                  _parchEdge.withValues(alpha: 0.15),
                                ],
                                stops: const [0.0, 0.05, 0.95, 1.0],
                              ),
                            ),
                          ),
                        ),
                        // İçerik
                        Padding(
                          padding: const EdgeInsets.all(28),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Krallık İsmi
                              Text(
                                faction.displayName.toUpperCase(),
                                style: GoogleFonts.cinzel(
                                  color: _inkDark, fontSize: 26,
                                  fontWeight: FontWeight.bold, letterSpacing: 2,
                                ),
                              ),
                              const SizedBox(height: 2),

                              // Bölge Adı
                              Text(
                                faction.bolgeAdi,
                                style: GoogleFonts.cinzel(
                                  color: _inkLight, fontSize: 13,
                                  fontWeight: FontWeight.bold, letterSpacing: 1,
                                ),
                              ),
                              const SizedBox(height: 4),

                              // Hanedanlık
                              Row(
                                children: [
                                  Container(width: 20, height: 2, color: tc),
                                  const SizedBox(width: 8),
                                  Text(
                                    faction.hanedanlik,
                                    style: GoogleFonts.cinzel(
                                      color: Color.lerp(tc, _inkDark, 0.3),
                                      fontSize: 12, fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),

                              // Slogan/Motto
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                                decoration: BoxDecoration(
                                  color: _parchDark.withValues(alpha: 0.25),
                                  border: Border(left: BorderSide(color: tc, width: 3)),
                                ),
                                child: Text(
                                  faction.motto,
                                  style: GoogleFonts.crimsonText(
                                    color: _inkDark, fontSize: 15,
                                    fontStyle: FontStyle.italic, height: 1.4,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),

                              // Lord durumu
                              if (isMyLord)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF145A32).withValues(alpha: 0.15),
                                      border: Border.all(color: const Color(0xFF145A32)),
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                    child: Text(
                                      '★ SENİN LORDUN',
                                      style: GoogleFonts.cinzel(
                                        color: const Color(0xFF145A32),
                                        fontSize: 10, fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),

                              // Ayırıcı çizgi
                              _parchmentDivider('KİŞİSEL ÖZELLİKLER'),
                              const SizedBox(height: 10),

                              // Özellikler
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                children: faction.kisiselOzellikler.map((trait) =>
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: tc.withValues(alpha: 0.1),
                                      border: Border.all(color: tc.withValues(alpha: 0.4)),
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                    child: Text(
                                      trait,
                                      style: GoogleFonts.cinzel(
                                        color: _inkMed, fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ).toList(),
                              ),
                              const SizedBox(height: 14),

                              // Ayırıcı çizgi
                              _parchmentDivider('HAYAT ÖZETİ'),
                              const SizedBox(height: 10),

                              // Hayat özeti
                              Flexible(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: _parchDark.withValues(alpha: 0.15),
                                    border: Border.all(color: _parchEdge.withValues(alpha: 0.5)),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    faction.description,
                                    style: GoogleFonts.crimsonText(
                                      color: _inkMed, fontSize: 14, height: 1.6,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _parchmentDivider(String label) {
    return Row(
      children: [
        Text(label, style: GoogleFonts.cinzel(
          color: _inkLight, fontSize: 9,
          fontWeight: FontWeight.bold, letterSpacing: 2,
        )),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [_parchEdge, _parchEdge.withValues(alpha: 0.2)],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
