import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../oyun/oyun_yoneticisi.dart';
import '../modeller/aile.dart';
import '../servisler/kayit_yukleme_servisi.dart';

class FamilyTreeScreen extends StatefulWidget {
  final GameManager game;
  const FamilyTreeScreen({super.key, required this.game});

  @override
  State<FamilyTreeScreen> createState() => _FamilyTreeScreenState();
}

class _FamilyTreeScreenState extends State<FamilyTreeScreen> {
  static const _bg     = Color(0xFF0A0704);
  static const _panel  = Color(0xFF160F06);
  static const _gold   = Color(0xFFC9A84C);
  static const _goldBr = Color(0xFFFFE49A);
  static const _border = Color(0xFF3D2800);
  static const _ink    = Color(0xFFD4C9B0);
  static const _inkDim = Color(0xFF7A6F5A);
  static const _red    = Color(0xFFCC4444);
  static const _green  = Color(0xFF44AA44);

  // Layout
  static const double _playerW  = 158.0;
  static const double _playerH  = 96.0;
  static const double _nodeW    = 128.0;
  static const double _nodeH    = 84.0;
  static const double _playerY  = 28.0;
  static const double _gapV     = 72.0;
  static const double _padH     = 28.0;

  GameManager get gm => widget.game;

  void _setVeliaht(String childId) {
    setState(() => gm.flags.veliahtId = childId);
    SaveLoadService.saveGame(gm);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Veliaht belirlendi.', style: GoogleFonts.cinzel(color: _goldBr)),
      backgroundColor: Colors.black87,
      duration: const Duration(seconds: 2),
    ));
  }

  List<double> _spreadX(int n, double totalW, double nW) {
    if (n == 0) return [];
    if (n == 1) return [totalW / 2];
    final usable = totalW - _padH * 2 - nW;
    final step   = usable / (n - 1);
    return List.generate(n, (i) => _padH + nW / 2 + i * step);
  }

  @override
  Widget build(BuildContext context) {
    final wives    = gm.flags.wives;
    final children = gm.flags.children;
    final screenW  = MediaQuery.of(context).size.width;

    final maxN    = math.max(math.max(wives.length, children.length), 1);
    final minW    = _padH * 2 + maxN * (_nodeW + 20.0);
    final canvasW = math.max(screenW, minW);

    final pY  = _playerY;
    final wY  = pY + _playerH + _gapV;
    final cY  = wives.isNotEmpty
        ? wY + _nodeH + _gapV
        : pY + _playerH + _gapV;

    final canvasH = (children.isNotEmpty ? cY + _nodeH : wives.isNotEmpty ? wY + _nodeH : pY + _playerH) + 48.0;

    final pX      = canvasW / 2;
    final wifeXs  = _spreadX(wives.length,    canvasW, _nodeW);
    final childXs = _spreadX(children.length, canvasW, _nodeW);

    final pCenter = Offset(pX, pY + _playerH / 2);
    final wCenters = List.generate(wives.length,    (i) => Offset(wifeXs[i],  wY + _nodeH / 2));
    final cCenters = List.generate(children.length, (i) => Offset(childXs[i], cY + _nodeH / 2));

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/arkaplan.png',
              fit: BoxFit.cover,
              color: const Color(0xD0000000),
              colorBlendMode: BlendMode.darken,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                if (wives.isEmpty && children.isEmpty)
                  Expanded(child: _emptyState())
                else
                  Expanded(
                    child: SingleChildScrollView(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: SizedBox(
                          width: canvasW,
                          height: canvasH,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Positioned.fill(
                                child: CustomPaint(
                                  painter: _BranchPainter(
                                    pCenter: pCenter,
                                    pBottomY: pY + _playerH,
                                    wifeCenters: wCenters,
                                    wifeTopY: wY,
                                    childCenters: cCenters,
                                    childTopY: cY,
                                    hasWives: wives.isNotEmpty,
                                  ),
                                ),
                              ),
                              // Player
                              Positioned(
                                left: pX - _playerW / 2,
                                top: pY,
                                width: _playerW,
                                height: _playerH,
                                child: _playerNode(),
                              ),
                              // Wives
                              for (int i = 0; i < wives.length; i++)
                                Positioned(
                                  left: wifeXs[i] - _nodeW / 2,
                                  top: wY,
                                  width: _nodeW,
                                  height: _nodeH,
                                  child: _wifeNode(wives[i]),
                                ),
                              // Children
                              for (int i = 0; i < children.length; i++)
                                Positioned(
                                  left: childXs[i] - _nodeW / 2,
                                  top: cY,
                                  width: _nodeW,
                                  height: _nodeH,
                                  child: _childNode(children[i]),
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
        ],
      ),
    );
  }

  // ── Widgets ──────────────────────────────────────────────────────────────

  Widget _buildHeader(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
    child: Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: _gold),
          onPressed: () => Navigator.pop(context),
        ),
        const Spacer(),
        Column(
          children: [
            Text('HANEDAN', style: GoogleFonts.cinzel(color: _gold, fontSize: 17, letterSpacing: 4, fontWeight: FontWeight.bold)),
            Text('soy ağacı', style: GoogleFonts.crimsonText(color: _inkDim, fontSize: 11, fontStyle: FontStyle.italic)),
          ],
        ),
        const Spacer(),
        const SizedBox(width: 48),
      ],
    ),
  );

  Widget _emptyState() => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('🌱', style: TextStyle(fontSize: 40)),
        const SizedBox(height: 12),
        Text('Soyun henüz filizlenmedi.', style: GoogleFonts.crimsonText(color: _inkDim, fontSize: 16, fontStyle: FontStyle.italic)),
        const SizedBox(height: 4),
        Text('Kılıcından başka yoldaşın yok.', style: GoogleFonts.crimsonText(color: _inkDim, fontSize: 13, fontStyle: FontStyle.italic)),
      ],
    ),
  );

  Widget _playerNode() {
    final p      = gm.player;
    final isKing = gm.flags.isKing;
    final age    = gm.currentYear - gm.birthYear;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: _panel,
        border: Border.all(color: isKing ? const Color(0xFFFFD700) : _gold, width: isKing ? 2.5 : 1.5),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: (isKing ? const Color(0xFFFFD700) : _gold).withValues(alpha: 0.22),
            blurRadius: 14,
          ),
        ],
      ),
      child: Row(
        children: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage(p.avatarPath),
                backgroundColor: Colors.black38,
              ),
              if (isKing)
                Container(
                  width: 16, height: 16,
                  decoration: const BoxDecoration(color: Color(0xFFFFD700), shape: BoxShape.circle),
                  child: const Center(child: Text('♛', style: TextStyle(fontSize: 9, height: 1))),
                ),
            ],
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(p.name,
                  style: GoogleFonts.cinzel(
                    color: isKing ? const Color(0xFFFFD700) : _goldBr,
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(p.rutbe.toUpperCase(),
                  style: GoogleFonts.cinzel(color: isKing ? const Color(0xFFFFD700) : _gold, fontSize: 7.5, letterSpacing: 0.8)),
                const SizedBox(height: 2),
                Row(children: [
                  _chip('${age}y', _inkDim),
                  const SizedBox(width: 4),
                  _chip('👑${gm.flags.prestige}', _gold),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _wifeNode(Wife wife) {
    final src      = _sourceColor(wife.kaynak);
    final age      = wife.evlilikYili > 0 ? gm.currentYear - wife.evlilikYili + 25 : 25;
    final yrs      = wife.evlilikYili > 0 ? gm.currentYear - wife.evlilikYili : 0;
    final isKralic = gm.flags.has('es_kralic') && gm.flags.wives.isNotEmpty && gm.flags.wives.last.isim == wife.isim;
    final borderC  = isKralic ? const Color(0xFFFFD700) : (wife.hayatta ? src.withValues(alpha: 0.7) : _inkDim.withValues(alpha: 0.4));
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: _panel,
        border: Border.all(color: borderC, width: isKralic ? 1.5 : 1),
        borderRadius: BorderRadius.circular(8),
        boxShadow: isKralic ? [BoxShadow(color: const Color(0xFFFFD700).withValues(alpha: 0.14), blurRadius: 8)] : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(children: [
            Icon(Icons.favorite_rounded, color: wife.hayatta ? (isKralic ? const Color(0xFFFFD700) : src) : _inkDim, size: 11),
            const SizedBox(width: 4),
            Expanded(
              child: Text(wife.isim,
                style: GoogleFonts.cinzel(
                  color: isKralic ? const Color(0xFFFFE49A) : (wife.hayatta ? _ink : _inkDim),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (isKralic)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: const Text('♛ KRALİÇE', style: TextStyle(color: Color(0xFFFFD700), fontSize: 6, fontWeight: FontWeight.bold)),
              ),
            if (!wife.hayatta) const Text('✝', style: TextStyle(color: _inkDim, fontSize: 10)),
          ]),
          const SizedBox(height: 3),
          Text(_sourceLabel(wife.kaynak), style: TextStyle(color: isKralic ? const Color(0xFFFFD700) : src, fontSize: 7.5)),
          Text('$age yaş${yrs > 0 ? " · ${yrs}y evli" : ""}', style: const TextStyle(color: _inkDim, fontSize: 7.5)),
          Text(_karakterLabel(wife.karakter), style: TextStyle(color: _inkDim.withValues(alpha: 0.7), fontSize: 7, fontStyle: FontStyle.italic)),
          const SizedBox(height: 4),
          _miniBar(wife.sadakat, wife.hayatta ? src : _inkDim),
        ],
      ),
    );
  }

  Widget _childNode(Child child) {
    final flags  = gm.flags;
    final isHeir = flags.veliahtId == child.id || (flags.veliahtId == null && flags.heir?.id == child.id);
    final age    = gm.currentYear - child.dogumYili;
    final kColor = _karakterColor(child.karakter);

    // Top stat
    MapEntry<String, int>? topStat;
    if (child.statlar.isNotEmpty) {
      final sorted = child.statlar.entries.where((e) => e.value > 0).toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      if (sorted.isNotEmpty) topStat = sorted.first;
    }

    return GestureDetector(
      onTap: child.hayatta && !child.gizli ? () => _setVeliaht(child.id) : null,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _panel,
          border: Border.all(
            color: isHeir ? _gold : child.isyanRiski ? _red : kColor.withValues(alpha: 0.5),
            width: isHeir ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
          boxShadow: isHeir ? [BoxShadow(color: _gold.withValues(alpha: 0.22), blurRadius: 10)] : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(children: [
              if (isHeir) const Text('♛ ', style: TextStyle(color: _gold, fontSize: 9)),
              Expanded(
                child: Text(child.isim,
                  style: GoogleFonts.cinzel(
                    color: isHeir ? _goldBr : child.hayatta ? _ink : _inkDim,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (child.isyanRiski) const Text('⚡', style: TextStyle(fontSize: 9)),
              if (child.gizli) const Text(' 🕵', style: TextStyle(fontSize: 8)),
              if (!child.hayatta) const Text(' ✝', style: TextStyle(color: _inkDim, fontSize: 10)),
            ]),
            const SizedBox(height: 3),
            Text(_karakterLabel(child.karakter), style: TextStyle(color: kColor, fontSize: 7.5)),
            Text('$age yaş', style: const TextStyle(color: _inkDim, fontSize: 7.5)),
            if (topStat != null) ...[
              const SizedBox(height: 2),
              Text('${topStat.key.toUpperCase()} ${topStat.value}',
                style: TextStyle(color: kColor.withValues(alpha: 0.8), fontSize: 7, fontWeight: FontWeight.bold)),
            ],
            if (child.hayatta && !child.gizli)
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Text(
                  isHeir ? '— Veliaht —' : 'veliaht yap',
                  style: TextStyle(color: isHeir ? _gold : _inkDim, fontSize: 7, fontStyle: FontStyle.italic),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String text, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(3),
    ),
    child: Text(text, style: TextStyle(color: color, fontSize: 7.5)),
  );

  Widget _miniBar(int value, Color color) => ClipRRect(
    borderRadius: BorderRadius.circular(2),
    child: LinearProgressIndicator(
      value: (value / 100).clamp(0.0, 1.0),
      minHeight: 3,
      backgroundColor: _border,
      valueColor: AlwaysStoppedAnimation<Color>(
        value > 70 ? _green : value > 40 ? _gold : _red,
      ),
    ),
  );

  Color _sourceColor(String k) => switch (k) {
    'kral_kizi'   => const Color(0xFFFFD700),
    'soylu'       => const Color(0xFF9B8ED4),
    'tuccar'      => const Color(0xFF4CAF50),
    'koylu'       => const Color(0xFF8D6E63),
    'dusman_kizi' => const Color(0xFFEF5350),
    _             => _gold,
  };

  String _sourceLabel(String k) => switch (k) {
    'kral_kizi'   => 'Kral Kızı',
    'soylu'       => 'Soylu',
    'tuccar'      => 'Tüccar Kızı',
    'koylu'       => 'Köy Kızı',
    'dusman_kizi' => 'Düşman Kızı',
    _             => k,
  };

  Color _karakterColor(String k) => switch (k) {
    'savasci'  => const Color(0xFFEF5350),
    'diplomat' => const Color(0xFF42A5F5),
    'tuccar'   => const Color(0xFF4CAF50),
    'bilge'    => const Color(0xFF9B8ED4),
    'asi'      => const Color(0xFFFF7043),
    'guclu'    => const Color(0xFFEF9A9A),
    'hesapci'  => const Color(0xFF26A69A),
    'duygusal' => const Color(0xFFF48FB1),
    'kibirli'  => const Color(0xFFFFCA28),
    'sadik'    => const Color(0xFF80CBC4),
    _          => _gold,
  };

  String _karakterLabel(String k) => switch (k) {
    'savasci'  => 'Savaşçı',
    'diplomat' => 'Diplomat',
    'tuccar'   => 'Tüccar',
    'bilge'    => 'Bilge',
    'asi'      => 'Asi',
    'sessiz'   => 'Sessiz',
    'guclu'    => 'Güçlü',
    'hesapci'  => 'Hesapçı',
    'duygusal' => 'Duygusal',
    'kibirli'  => 'Kibirli',
    'sadik'    => 'Sadık',
    _          => k,
  };
}

// ── Tree branch painter ────────────────────────────────────────────────────

class _BranchPainter extends CustomPainter {
  final Offset pCenter;
  final double pBottomY;
  final List<Offset> wifeCenters;
  final double wifeTopY;
  final List<Offset> childCenters;
  final double childTopY;
  final bool hasWives;

  const _BranchPainter({
    required this.pCenter,
    required this.pBottomY,
    required this.wifeCenters,
    required this.wifeTopY,
    required this.childCenters,
    required this.childTopY,
    required this.hasWives,
  });

  static final _trunkPaint = Paint()
    ..color = const Color(0xFF7A4F28)
    ..strokeWidth = 3.0
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round;

  static final _branchPaint = Paint()
    ..color = const Color(0xFF5C3A1E)
    ..strokeWidth = 2.0
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round;

  static final _dotPaint = Paint()
    ..color = const Color(0xFF9B6E40)
    ..style = PaintingStyle.fill;

  @override
  void paint(Canvas canvas, Size size) {
    final pBottom = Offset(pCenter.dx, pBottomY);

    if (wifeCenters.isNotEmpty) {
      // Trunk: player bottom → fork point
      final forkY = wifeTopY - 12;
      final fork  = Offset(pCenter.dx, forkY);
      canvas.drawLine(pBottom, fork, _trunkPaint);

      // Branches to each wife
      for (final w in wifeCenters) {
        final wTop = Offset(w.dx, wifeTopY);
        _bezier(canvas, fork, Offset(fork.dx, fork.dy + 20), Offset(wTop.dx, wTop.dy - 20), wTop, _trunkPaint);
        canvas.drawCircle(wTop, 3.5, _dotPaint);
      }
    }

    if (childCenters.isNotEmpty) {
      // Branch origin: below wives if present, else below player
      final originY = hasWives ? wifeTopY + 40 : pBottomY;
      final origin  = Offset(pCenter.dx, originY);

      // Short trunk downward from origin
      final forkY2  = childTopY - 14;
      final fork2   = Offset(pCenter.dx, forkY2);
      canvas.drawLine(origin, fork2, _branchPaint);

      // Branches to each child
      for (final c in childCenters) {
        final cTop = Offset(c.dx, childTopY);
        _bezier(canvas, fork2, Offset(fork2.dx, fork2.dy + 18), Offset(cTop.dx, cTop.dy - 18), cTop, _branchPaint);
        canvas.drawCircle(cTop, 3.0, _dotPaint);
      }
    }
  }

  void _bezier(Canvas canvas, Offset a, Offset b, Offset c, Offset d, Paint p) {
    final path = Path()
      ..moveTo(a.dx, a.dy)
      ..cubicTo(b.dx, b.dy, c.dx, c.dy, d.dx, d.dy);
    canvas.drawPath(path, p);
  }

  @override
  bool shouldRepaint(covariant _BranchPainter o) =>
      o.pCenter != pCenter ||
      o.wifeCenters.length != wifeCenters.length ||
      o.childCenters.length != childCenters.length;
}
