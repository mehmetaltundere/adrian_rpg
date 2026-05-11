import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../modeller/oyun_bayraklari.dart';
import '../modeller/lord_hanedanligi.dart';
import 'krallik_detay_ekrani.dart';

class WorldStateScreen extends StatefulWidget {
  final GameFlags flags;
  const WorldStateScreen({super.key, required this.flags});

  @override
  State<WorldStateScreen> createState() => _WorldStateScreenState();
}

class _WorldStateScreenState extends State<WorldStateScreen>
    with TickerProviderStateMixin {
  static const _gold   = Color(0xFFD4A54A);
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

  bool _lordAtWar(LordFaction f) {
    final n = f.name;
    return widget.flags.activeWars.keys.any((k) => k.contains(n));
  }

  bool _lordAllied(LordFaction f) {
    final n = f.name;
    return widget.flags.alliances.any((a) => a.contains(n));
  }

  String _factionDisplayName(String name) {
    try {
      return LordFaction.values.firstWhere((f) => f.name == name).kingdomTitle;
    } catch (_) {
      return name;
    }
  }

  @override
  Widget build(BuildContext context) {
    final lords   = LordFaction.values;
    final topRow  = lords.sublist(0, 3);
    final botRow  = lords.sublist(3, 7);

    final wars     = widget.flags.activeWars;
    final allies   = widget.flags.alliances;
    final hasWorld = wars.isNotEmpty || allies.isNotEmpty;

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
              // ── Header ──────────────────────────────────────────────────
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
                      'KRALLAR',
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

              // ── Divider ─────────────────────────────────────────────────
              Row(
                children: [
                  const SizedBox(width: 40),
                  Expanded(child: Container(height: 1, color: _border)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Text(
                      '⚔  KITANıN YEDİ LORDU  ⚔',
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

              // ── Lord kartları ────────────────────────────────────────────
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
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
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: botRow.asMap().entries.map((e) =>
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
                    const SizedBox(height: 8),
                  ],
                ),
              ),

              // ── Dünya Bilgi Paneli (savaşlar + ittifaklar) ───────────────
              if (hasWorld)
                Container(
                  margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D0A04),
                    border: Border.all(color: _border),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (wars.isNotEmpty) ...[
                        Text('⚔ AKTİF SAVAŞLAR',
                          style: GoogleFonts.cinzel(
                            color: Colors.red.shade700, fontSize: 10,
                            fontWeight: FontWeight.bold, letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ...wars.entries.map((e) {
                          final parts = e.key.split('_vs_');
                          final a = parts.isNotEmpty ? _factionDisplayName(parts[0]) : e.key;
                          final b = parts.length > 1 ? _factionDisplayName(parts[1]) : '';
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 2),
                            child: Text(
                              '$a  ⚔  $b   (${e.value} tur)',
                              style: const TextStyle(color: Color(0xFFBB8888), fontSize: 11),
                            ),
                          );
                        }),
                      ],
                      if (wars.isNotEmpty && allies.isNotEmpty)
                        const SizedBox(height: 6),
                      if (allies.isNotEmpty) ...[
                        Text('🤝 AKTİF İTTİFAKLAR',
                          style: GoogleFonts.cinzel(
                            color: Colors.green.shade600, fontSize: 10,
                            fontWeight: FontWeight.bold, letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ...allies.map((a) {
                          final parts = a.split('_ally_');
                          final x = parts.isNotEmpty ? _factionDisplayName(parts[0]) : a;
                          final y = parts.length > 1 ? _factionDisplayName(parts[1]) : '';
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 2),
                            child: Text(
                              '$x  🤝  $y',
                              style: const TextStyle(color: Color(0xFF88BB88), fontSize: 11),
                            ),
                          );
                        }),
                      ],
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
        child: Opacity(opacity: _cardAnims[idx].value.clamp(0.0, 1.0), child: child),
      ),
      child: _LordCard(
        faction: faction,
        flags: widget.flags,
        atWar: _lordAtWar(faction),
        hasAlliance: _lordAllied(faction),
      ),
    );
  }
}

// ── Lord Kartı ──────────────────────────────────────────────────────────────
class _LordCard extends StatefulWidget {
  final LordFaction faction;
  final GameFlags flags;
  final bool atWar;
  final bool hasAlliance;
  const _LordCard({
    required this.faction,
    required this.flags,
    required this.atWar,
    required this.hasAlliance,
  });

  @override
  State<_LordCard> createState() => _LordCardState();
}

class _LordCardState extends State<_LordCard> {
  bool _hovered = false;

  static const _gold   = Color(0xFFD4A54A);
  static const _goldBr = Color(0xFFE8C36A);

  @override
  Widget build(BuildContext context) {
    final f       = widget.faction;
    final flags   = widget.flags;
    final isDead  = flags.deadLords.contains(f);
    final isMyLord = flags.chosenLord == f;
    final tc = f.themeColor;
    final tr = f.toprakRengi;

    final guc     = (flags.lordGuc[f]    ?? 35).clamp(0, 200);
    final saglik  = (flags.lordSaglik[f] ?? 60).clamp(0, 100);
    final yas     = flags.lordYas[f]     ?? 35;
    final toprak  = flags.lordToprak[f]  ?? 3;

    final gucFrac    = (guc / 100.0).clamp(0.0, 1.0);
    final saglikFrac = (saglik / 60.0).clamp(0.0, 1.0);

    // Komşular — yaşayan olanlar
    final neighbors = f.neighbors.where((n) => !flags.deadLords.contains(n)).toList();

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) =>
                KingdomDetailScreen(faction: f, flags: flags),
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
                scale: _hovered ? 1.12 : 1.0,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _hovered
                          ? tc
                          : (isDead
                              ? Colors.red.shade900
                              : _gold.withValues(alpha: 0.6)),
                      width: _hovered ? 3 : 2,
                    ),
                    boxShadow: [
                      if (_hovered) ...[
                        BoxShadow(
                          color: tc.withValues(alpha: 0.5),
                          blurRadius: 20, spreadRadius: 2,
                          offset: const Offset(0, -4),
                        ),
                        BoxShadow(
                          color: tr.withValues(alpha: 0.5),
                          blurRadius: 20, spreadRadius: 2,
                          offset: const Offset(0, 4),
                        ),
                        BoxShadow(
                          color: Color.lerp(tc, tr, 0.5)!.withValues(alpha: 0.3),
                          blurRadius: 40, spreadRadius: 6,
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
                            tag: 'lord_${f.name}',
                            child: Image.asset(
                              f.imagePath,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: tc.withValues(alpha: 0.3),
                                child: const Center(
                                  child: Icon(Icons.shield, color: _gold, size: 40),
                                ),
                              ),
                            ),
                          ),
                          // Gradient overlay
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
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
                                        Colors.black.withValues(alpha: 0.7),
                                      ],
                              ),
                            ),
                          ),

                          // ── Alt Stats Bar (Güç + Sağlık + Toprak) ──────
                          if (!isDead)
                            Positioned(
                              left: 0, right: 0, bottom: 0,
                              child: Container(
                                padding: const EdgeInsets.fromLTRB(4, 4, 4, 4),
                                color: Colors.black.withValues(alpha: 0.75),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      children: [
                                        const Text('Y',
                                          style: TextStyle(color: Color(0xFF9999BB), fontSize: 8, fontWeight: FontWeight.bold)),
                                        const SizedBox(width: 3),
                                        Text('$yas',
                                          style: const TextStyle(color: Color(0xFFBBAA88), fontSize: 8)),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    _MiniBar(label: 'G', value: gucFrac, color: Colors.orange.shade700),
                                    const SizedBox(height: 2),
                                    _MiniBar(label: 'S', value: saglikFrac, color: Colors.green.shade600),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        const Text('T',
                                          style: TextStyle(color: Color(0xFF9999BB), fontSize: 8, fontWeight: FontWeight.bold)),
                                        const SizedBox(width: 3),
                                        ...List.generate(
                                          toprak.clamp(0, 9),
                                          (_) => Container(
                                            margin: const EdgeInsets.only(right: 2),
                                            width: 5, height: 5,
                                            decoration: BoxDecoration(
                                              color: tr.withValues(alpha: 0.85),
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        ),
                                        if (toprak > 9)
                                          Text('+${toprak - 9}',
                                            style: const TextStyle(color: Color(0xFF9999BB), fontSize: 7)),
                                      ],
                                    ),
                                    // ── Komşular ──────────────────────────
                                    if (neighbors.isNotEmpty && _hovered) ...[
                                      const SizedBox(height: 3),
                                      SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          children: neighbors.map((n) => Container(
                                            margin: const EdgeInsets.only(right: 2),
                                            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
                                            decoration: BoxDecoration(
                                              color: n.themeColor.withValues(alpha: 0.2),
                                              borderRadius: BorderRadius.circular(2),
                                            ),
                                            child: Text(n.shortName,
                                              style: TextStyle(color: n.themeColor, fontSize: 6)),
                                          )).toList(),
                                        ),
                                      ),
                                    ],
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

                          // My lord badge (top-right)
                          if (isMyLord)
                            Positioned(
                              top: 5, right: 5,
                              child: Container(
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: Colors.green.withValues(alpha: 0.85),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.star, color: Colors.white, size: 12),
                              ),
                            ),

                          // Status badges (top-left)
                          Positioned(
                            top: 5, left: 5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (widget.atWar)
                                  _StatusBadge(icon: '⚔', color: Colors.red.shade800),
                                if (widget.hasAlliance)
                                  _StatusBadge(icon: '🤝', color: Colors.green.shade800),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              f.hanedanlik.toUpperCase(),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.cinzel(
                color: _hovered ? tc : (isDead ? Colors.red.shade900 : _gold),
                fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              f.displayName,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.cinzel(
                color: _hovered
                    ? Color.lerp(tc, tr, 0.4)
                    : (isDead ? Colors.red.shade900 : _goldBr),
                fontSize: 9, fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniBar extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  const _MiniBar({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label, style: TextStyle(color: color, fontSize: 8, fontWeight: FontWeight.bold)),
        const SizedBox(width: 3),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 4,
              backgroundColor: Colors.white.withValues(alpha: 0.15),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String icon;
  final Color color;
  const _StatusBadge({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(icon, style: const TextStyle(fontSize: 8)),
    );
  }
}
