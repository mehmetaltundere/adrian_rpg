import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/game_flags.dart';
import '../../models/lord_faction.dart';
import 'kingdom_detail_screen.dart';

class WorldStateScreen extends StatefulWidget {
  final GameFlags flags;
  const WorldStateScreen({super.key, required this.flags});

  @override
  State<WorldStateScreen> createState() => _WorldStateScreenState();
}

class _WorldStateScreenState extends State<WorldStateScreen>
    with TickerProviderStateMixin {
  static const _gold = Color(0xFFD4A54A);
  static const _goldBr = Color(0xFFE8C36A);
  static const _goldDk = Color(0xFF8B7340);
  static const _border = Color(0xFF3A2E1A);

  late AnimationController _staggerCtrl;
  late List<Animation<double>> _cardAnims;

  @override
  void initState() {
    super.initState();
    _staggerCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _cardAnims = List.generate(7, (i) {
      final start = i * 0.08;
      final end = (start + 0.35).clamp(0.0, 1.0);
      return CurvedAnimation(
        parent: _staggerCtrl,
        curve: Interval(start, end, curve: Curves.easeOutBack),
      );
    });
    _staggerCtrl.forward();
  }

  @override
  void dispose() {
    _staggerCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lords = LordFaction.values;
    final topRow = lords.sublist(0, 3);
    final bottomRow = lords.sublist(3, 7);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0D0A04), Color(0xFF1A1208), Color(0xFF0D0A04)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: _gold),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Spacer(),
                    Text(
                      'DÜNYA DURUMU',
                      style: GoogleFonts.cinzel(
                        color: _goldBr, fontSize: 18,
                        fontWeight: FontWeight.bold, letterSpacing: 3,
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              // Subtitle
              Row(
                children: [
                  const SizedBox(width: 40),
                  Expanded(child: Container(height: 1, color: _border)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Text(
                      '⚔  KRALLIKLARIN KURUCULARI  ⚔',
                      style: GoogleFonts.cinzel(
                        color: _goldDk, fontSize: 10,
                        letterSpacing: 2, fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(child: Container(height: 1, color: _border)),
                  const SizedBox(width: 40),
                ],
              ),

              // Lord cards – fill remaining space
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Top row – 3 lords
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: topRow.asMap().entries.map((e) =>
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: _animCard(e.value, e.key),
                              ),
                            ),
                          ).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Bottom row – 4 lords
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: bottomRow.asMap().entries.map((e) =>
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 6),
                                child: _animCard(e.value, e.key + 3),
                              ),
                            ),
                          ).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _animCard(LordFaction faction, int idx) {
    return AnimatedBuilder(
      animation: _cardAnims[idx],
      builder: (_, child) => Transform.scale(
        scale: _cardAnims[idx].value,
        child: Opacity(
          opacity: _cardAnims[idx].value.clamp(0.0, 1.0),
          child: child,
        ),
      ),
      child: _HoverLordCard(
        faction: faction,
        flags: widget.flags,
      ),
    );
  }
}

/// Ayrı StatefulWidget — her kart kendi hover state'ini yönetir
class _HoverLordCard extends StatefulWidget {
  final LordFaction faction;
  final GameFlags flags;
  const _HoverLordCard({required this.faction, required this.flags});

  @override
  State<_HoverLordCard> createState() => _HoverLordCardState();
}

class _HoverLordCardState extends State<_HoverLordCard> {
  bool _hovered = false;

  static const _gold = Color(0xFFD4A54A);
  static const _goldBr = Color(0xFFE8C36A);

  @override
  Widget build(BuildContext context) {
    final faction = widget.faction;
    final isDead = widget.flags.deadLords.contains(faction);
    final isMyLord = widget.flags.chosenLord == faction;
    final tc = faction.themeColor;      // Ana renk (arma)
    final tr = faction.toprakRengi;     // Toprak rengi

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) =>
                KingdomDetailScreen(faction: faction, flags: widget.flags),
            transitionsBuilder: (_, a, __, c) =>
                FadeTransition(opacity: a, child: c),
            transitionDuration: const Duration(milliseconds: 400),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: AnimatedScale(
                scale: _hovered ? 1.15 : 1.0,
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _hovered
                          ? tc
                          : (isDead ? Colors.red.shade900 : _gold.withValues(alpha: 0.6)),
                      width: _hovered ? 3 : 2,
                    ),
                    boxShadow: [
                      if (_hovered) ...[
                        // Ana renk glow (üst)
                        BoxShadow(
                          color: tc.withValues(alpha: 0.5),
                          blurRadius: 20,
                          spreadRadius: 2,
                          offset: const Offset(0, -4),
                        ),
                        // Toprak rengi glow (alt)
                        BoxShadow(
                          color: tr.withValues(alpha: 0.5),
                          blurRadius: 20,
                          spreadRadius: 2,
                          offset: const Offset(0, 4),
                        ),
                        // İkisinin karışımı dış glow
                        BoxShadow(
                          color: Color.lerp(tc, tr, 0.5)!.withValues(alpha: 0.3),
                          blurRadius: 40,
                          spreadRadius: 6,
                        ),
                      ] else
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.4),
                          blurRadius: 8,
                        ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: AspectRatio(
                      aspectRatio: 0.75,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          // Portrait
                          Hero(
                            tag: 'lord_${faction.name}',
                            child: Image.asset(
                              faction.imagePath,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: tc.withValues(alpha: 0.3),
                                child: const Center(
                                  child: Icon(Icons.shield, color: _gold, size: 40),
                                ),
                              ),
                            ),
                          ),
                          // Hover gradient overlay: ana renk üstten, toprak rengi alttan
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: _hovered
                                    ? [
                                        tc.withValues(alpha: 0.2),
                                        Color.lerp(tc, tr, 0.5)!.withValues(alpha: 0.15),
                                        tr.withValues(alpha: 0.35),
                                      ]
                                    : [
                                        Colors.transparent,
                                        Colors.transparent,
                                        Colors.black.withValues(alpha: 0.5),
                                      ],
                              ),
                            ),
                          ),
                          // Death overlay
                          if (isDead)
                            Container(
                              color: Colors.black.withValues(alpha: 0.6),
                              child: Center(
                                child: Icon(Icons.close, color: Colors.red.shade900, size: 50),
                              ),
                            ),
                          // My lord badge
                          if (isMyLord)
                            Positioned(
                              top: 6, right: 6,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.green.withValues(alpha: 0.85),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.star, color: Colors.white, size: 14),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              faction.displayName,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.cinzel(
                color: _hovered
                    ? Color.lerp(tc, tr, 0.4)
                    : (isDead ? Colors.red.shade900 : _goldBr),
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
