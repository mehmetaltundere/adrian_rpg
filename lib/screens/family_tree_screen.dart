import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../game/game_manager.dart';
import '../models/family.dart';
import '../services/save_load_service.dart';

class FamilyTreeScreen extends StatefulWidget {
  final GameManager game;
  const FamilyTreeScreen({super.key, required this.game});

  @override
  State<FamilyTreeScreen> createState() => _FamilyTreeScreenState();
}

class _FamilyTreeScreenState extends State<FamilyTreeScreen> {
  static const _bg     = Color(0xFF0F0A05);
  static const _panel  = Color(0xFF1A1208);
  static const _gold   = Color(0xFFC9A84C);
  static const _goldBr = Color(0xFFFFE49A);
  static const _border = Color(0xFF3D2800);
  static const _ink    = Color(0xFFD4C9B0);
  static const _inkDim = Color(0xFF7A6F5A);
  static const _red    = Color(0xFFCC4444);
  static const _green  = Color(0xFF44AA44);

  GameManager get gm => widget.game;

  int get _currentAge => gm.currentYear - gm.birthYear;

  void _setVeliaht(String childId) {
    setState(() => gm.flags.veliahtId = childId);
    SaveLoadService.saveGame(gm);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Veliaht belirlendi.', style: GoogleFonts.cinzel(color: _goldBr)),
      backgroundColor: Colors.black87,
      duration: const Duration(seconds: 2),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final flags = gm.flags;
    return Scaffold(
      backgroundColor: _bg,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/arkaplan.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Color(0xCC000000), BlendMode.darken),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLordCard(),
                      const SizedBox(height: 28),
                      if (flags.wives.isNotEmpty) ...[
                        _sectionTitle('EŞLER'),
                        const SizedBox(height: 12),
                        ...flags.wives.map(_buildWifeCard),
                        const SizedBox(height: 28),
                      ],
                      if (flags.children.isNotEmpty) ...[
                        _sectionTitle('VARİSLER'),
                        const SizedBox(height: 4),
                        _buildVeliahtHint(),
                        const SizedBox(height: 12),
                        ...flags.children.map(_buildChildCard),
                      ],
                      if (flags.wives.isEmpty && flags.children.isEmpty)
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 60),
                            child: Text(
                              'Soyun henüz filizlenmedi.\nKılıcından başka yoldaşın yok.',
                              style: GoogleFonts.crimsonText(color: _inkDim, fontSize: 16, fontStyle: FontStyle.italic),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: _gold),
            onPressed: () => Navigator.pop(context),
          ),
          const Spacer(),
          Text('HANEDAN', style: GoogleFonts.cinzel(color: _gold, fontSize: 18, letterSpacing: 3, fontWeight: FontWeight.bold)),
          const Spacer(),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _sectionTitle(String t) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(t, style: GoogleFonts.cinzel(color: _gold, fontSize: 11, letterSpacing: 2)),
      const SizedBox(height: 4),
      Container(height: 1, width: 80, color: _border),
    ],
  );

  Widget _buildLordCard() {
    final p = gm.player;
    final f = gm.flags;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _panel,
        border: Border.all(color: _gold, width: 1.5),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Container(
            width: 64, height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: _gold, width: 2),
              color: Colors.black,
            ),
            child: const Icon(Icons.shield, color: _gold, size: 36),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('SÖR ADRIAN', style: GoogleFonts.cinzel(color: _goldBr, fontSize: 16, fontWeight: FontWeight.bold)),
                Text(p.rutbe.toUpperCase(), style: GoogleFonts.cinzel(color: _gold, fontSize: 10, letterSpacing: 1)),
                const SizedBox(height: 4),
                Row(children: [
                  _miniStat('Yaş', '$_currentAge'),
                  const SizedBox(width: 12),
                  _miniStat('👑', '${f.prestige}'),
                  const SizedBox(width: 12),
                  _miniStat('💰', '${f.gold}'),
                ]),
                if (f.heir != null) ...[
                  const SizedBox(height: 4),
                  Row(children: [
                    const Icon(Icons.workspace_premium, color: _gold, size: 12),
                    const SizedBox(width: 4),
                    Text('Veliaht: ${f.heir!.isim}', style: GoogleFonts.cinzel(color: _gold, fontSize: 10)),
                  ]),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniStat(String label, String value) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text('$label ', style: TextStyle(color: _inkDim, fontSize: 9)),
      Text(value, style: const TextStyle(color: _goldBr, fontSize: 9, fontWeight: FontWeight.bold)),
    ],
  );

  Widget _buildWifeCard(Wife wife) {
    final sourceLabel = _sourceLabel(wife.kaynak);
    final sourceColor = _sourceColor(wife.kaynak);
    final yillarEvli = wife.evlilikYili > 0 ? gm.currentYear - wife.evlilikYili : 0;
    final wifeAge    = wife.evlilikYili > 0 ? gm.currentYear - wife.evlilikYili + 25 : 25;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _panel,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: sourceColor, width: 1.5),
              color: Colors.black26,
            ),
            child: Icon(Icons.favorite, color: sourceColor, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Text(wife.isim.toUpperCase(), style: GoogleFonts.cinzel(color: _ink, fontSize: 13, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: sourceColor.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(3)),
                    child: Text(sourceLabel, style: TextStyle(color: sourceColor, fontSize: 8)),
                  ),
                  if (!wife.hayatta) ...[
                    const SizedBox(width: 6),
                    const Text('✝', style: TextStyle(color: _inkDim, fontSize: 12)),
                  ],
                ]),
                const SizedBox(height: 4),
                Row(children: [
                  _badge('$wifeAge yaş', _inkDim),
                  const SizedBox(width: 6),
                  if (yillarEvli > 0) _badge('$yillarEvli yıldır evli', _inkDim),
                ]),
                const SizedBox(height: 6),
                _labeledBar('Sadakat', wife.sadakat),
                const SizedBox(height: 4),
                _labeledBar('Doğurganlık', wife.dogurganlik),
                const SizedBox(height: 4),
                Row(children: [
                  _badge(_karakterLabel(wife.karakter), _gold),
                  const SizedBox(width: 6),
                  _badge('Zeka ${wife.zeka}', _inkDim),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChildCard(Child child) {
    final flags = gm.flags;
    final isHeir = flags.veliahtId == child.id ||
        (flags.veliahtId == null && flags.heir?.id == child.id);
    final age = gm.currentYear - child.dogumYili;
    final topStat = _topStat(child.statlar);
    final totalStat = child.statlar.values.fold(0, (s, v) => s + v);

    return GestureDetector(
      onTap: child.hayatta && !child.gizli ? () => _setVeliaht(child.id) : null,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: _panel,
          border: Border.all(
            color: isHeir ? _gold : (child.isyanRiski ? _red : _border),
            width: isHeir ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(6),
          boxShadow: isHeir ? [BoxShadow(color: _gold.withValues(alpha: 0.2), blurRadius: 8)] : null,
        ),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: isHeir ? _gold : _border, width: isHeir ? 2 : 1.5),
                    color: const Color(0xFF0A1020),
                  ),
                  child: Icon(
                    isHeir ? Icons.workspace_premium : Icons.person_outline,
                    color: isHeir ? _gold : Colors.blueAccent,
                    size: 26,
                  ),
                ),
                if (child.isyanRiski)
                  const Positioned(top: 0, right: 0, child: Text('⚡', style: TextStyle(fontSize: 12))),
                if (child.gizli)
                  const Positioned(bottom: 0, right: 0, child: Text('🕵', style: TextStyle(fontSize: 10))),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Text(child.isim.toUpperCase(),
                        style: GoogleFonts.cinzel(color: isHeir ? _goldBr : _ink, fontSize: 13, fontWeight: FontWeight.bold)),
                    if (isHeir) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                        decoration: BoxDecoration(color: _gold.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(3)),
                        child: Text('VELİAHT', style: GoogleFonts.cinzel(color: _gold, fontSize: 7, fontWeight: FontWeight.bold)),
                      ),
                    ],
                    if (!child.hayatta) ...[
                      const SizedBox(width: 6),
                      const Text('✝', style: TextStyle(color: _inkDim, fontSize: 12)),
                    ],
                  ]),
                  const SizedBox(height: 4),
                  Row(children: [
                    _badge('$age yaş', _inkDim),
                    const SizedBox(width: 6),
                    _badge(_karakterLabel(child.karakter), _gold),
                    if (child.isyanRiski) ...[
                      const SizedBox(width: 6),
                      _badge('İsyan Riski', _red),
                    ],
                  ]),
                  const SizedBox(height: 6),
                  // Top stat bar
                  Row(children: [
                    SizedBox(width: 56, child: Text(topStat.$1.toUpperCase(), style: const TextStyle(color: _inkDim, fontSize: 8))),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: (topStat.$2 / 20).clamp(0.0, 1.0),
                          minHeight: 4,
                          backgroundColor: const Color(0xFF1A1208),
                          valueColor: AlwaysStoppedAnimation<Color>(isHeir ? _gold : Colors.blueAccent),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text('${topStat.$2}', style: const TextStyle(color: _gold, fontSize: 9)),
                  ]),
                  const SizedBox(height: 4),
                  Text('Toplam güç: $totalStat', style: const TextStyle(color: _inkDim, fontSize: 8)),
                  if (child.hayatta && !child.gizli)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        isHeir ? 'Veliaht olarak belirlenmiş' : 'Veliaht yapmak için dokunun',
                        style: TextStyle(color: isHeir ? _gold : _inkDim, fontSize: 8, fontStyle: FontStyle.italic),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVeliahtHint() {
    final flags = gm.flags;
    final living = flags.children.where((c) => c.hayatta && !c.gizli).toList();
    if (living.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        flags.veliahtId == null
            ? 'Bir varis üzerine dokunarak veliaht belirleyebilirsiniz.'
            : 'Farklı bir varise dokunarak veliahtı değiştirebilirsiniz.',
        style: GoogleFonts.crimsonText(color: _inkDim, fontSize: 12, fontStyle: FontStyle.italic),
      ),
    );
  }

  Widget _labeledBar(String label, int value) => Row(
    children: [
      SizedBox(width: 70, child: Text(label, style: const TextStyle(color: _inkDim, fontSize: 9))),
      Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: (value / 100).clamp(0.0, 1.0),
            minHeight: 4,
            backgroundColor: const Color(0xFF1A1208),
            valueColor: AlwaysStoppedAnimation<Color>(
              value > 70 ? _green : value > 40 ? _gold : _red,
            ),
          ),
        ),
      ),
      const SizedBox(width: 6),
      Text('$value', style: const TextStyle(color: _goldBr, fontSize: 9)),
    ],
  );

  Widget _badge(String text, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      border: Border.all(color: color.withValues(alpha: 0.3)),
      borderRadius: BorderRadius.circular(3),
    ),
    child: Text(text, style: TextStyle(color: color, fontSize: 8)),
  );

  (String, int) _topStat(Map<String, int> statlar) {
    if (statlar.isEmpty) return ('güç', 0);
    final entry = statlar.entries.reduce((a, b) => a.value >= b.value ? a : b);
    return (entry.key, entry.value);
  }

  String _sourceLabel(String kaynak) => switch (kaynak) {
    'kral_kizi'    => 'Kral Kızı',
    'soylu'        => 'Soylu',
    'tuccar'       => 'Tüccar Kızı',
    'koylu'        => 'Köy Kızı',
    'dul'          => 'Dul',
    'dusman_kizi'  => 'Düşman Kızı',
    _              => kaynak,
  };

  Color _sourceColor(String kaynak) => switch (kaynak) {
    'kral_kizi'   => const Color(0xFFFFD700),
    'soylu'       => const Color(0xFF9B8ED4),
    'tuccar'      => const Color(0xFF4CAF50),
    'koylu'       => const Color(0xFF8D6E63),
    'dusman_kizi' => const Color(0xFFEF5350),
    _             => _gold,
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
