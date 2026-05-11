import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../modeller/oyun_bayraklari.dart';
import '../modeller/lord_hanedanligi.dart';
import 'krallik_detay_ekrani.dart';

// ─────────────────────────────────────────────────────────────────────────────
// ANA EKRAN
// ─────────────────────────────────────────────────────────────────────────────
class HanedanlarScreen extends StatefulWidget {
  final GameFlags flags;
  final bool kingMode;
  const HanedanlarScreen({super.key, required this.flags, this.kingMode = false});

  @override
  State<HanedanlarScreen> createState() => _HanedanlarScreenState();
}

class _HanedanlarScreenState extends State<HanedanlarScreen>
    with SingleTickerProviderStateMixin {

  static const _gold   = Color(0xFFC9A84C);
  static const _goldBr = Color(0xFFFFE49A);
  static const _inkDim = Color(0xFF7A6F5A);
  static const _border = Color(0xFF3A2E1A);

  late AnimationController _glowCtrl;
  late Animation<double> _glowAnim;

  LordFaction? _selectedArma; // king mode
  final TextEditingController _nameCtrl = TextEditingController();

  static const _order = [
    LordFaction.musakkaan,
    LordFaction.kizilSafakUgur,
    LordFaction.demirYurekOsmaniye,
    LordFaction.gonulcelenAhmet,
    LordFaction.deliMehmet,
    LordFaction.yigitKralKatili,
    LordFaction.kankusturanEmir,
  ];

  @override
  void initState() {
    super.initState();
    _glowCtrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
    _glowAnim = CurvedAnimation(parent: _glowCtrl, curve: Curves.easeInOut);
    if (widget.kingMode) {
      _selectedArma = widget.flags.kingdomArma ?? widget.flags.chosenLord;
      _nameCtrl.text = widget.flags.kingdomName ??
          widget.flags.chosenLord?.kingdomTitle ?? '';
    }
  }

  @override
  void dispose() {
    _glowCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  void _confirm() {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Krallık adı boş olamaz.',
            style: GoogleFonts.cinzel(color: _gold)),
        backgroundColor: const Color(0xFF100C06),
      ));
      return;
    }
    widget.flags.kingdomName = name;
    widget.flags.kingdomArma = _selectedArma;
    widget.flags.set('king_name_set');
    Navigator.pop(context);
  }

  void _openPanel(BuildContext ctx, LordFaction f) {
    if (widget.kingMode) {
      setState(() => _selectedArma = f);
      return;
    }
    showGeneralDialog(
      context: ctx,
      barrierDismissible: true,
      barrierLabel: '',
      barrierColor: Colors.black.withValues(alpha: 0.75),
      transitionDuration: const Duration(milliseconds: 350),
      transitionBuilder: (_, anim, __, child) {
        final slide = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
        return SlideTransition(
          position: Tween(begin: const Offset(0, 0.12), end: Offset.zero).animate(slide),
          child: FadeTransition(opacity: anim, child: child),
        );
      },
      pageBuilder: (_, __, ___) => _KingdomPanel(faction: f, flags: widget.flags),
    );
  }

  @override
  Widget build(BuildContext context) {
    final top = _order.sublist(0, 3);
    final bot = _order.sublist(3, 7);

    return Scaffold(
      resizeToAvoidBottomInset: true,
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
              // ── Başlık ──────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                child: Row(
                  children: [
                    if (!widget.kingMode)
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: _gold),
                        onPressed: () => Navigator.pop(context),
                      )
                    else
                      const SizedBox(width: 48),
                    const Spacer(),
                    AnimatedBuilder(
                      animation: _glowAnim,
                      builder: (_, __) => Column(
                        children: [
                          Text(
                            widget.kingMode ? 'TAHT KURULDU' : 'HANEDANLAR',
                            style: GoogleFonts.cinzel(
                              color: Color.lerp(_gold, _goldBr, _glowAnim.value),
                              fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 4,
                            ),
                          ),
                          Text(
                            widget.kingMode
                                ? 'Armayı seç · Krallık adı yaz'
                                : 'Bir bayrak seç, hikayeyi oku',
                            style: GoogleFonts.crimsonText(
                              color: _inkDim, fontSize: 12, fontStyle: FontStyle.italic),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              // ── Kral modu: isim girişi ────────────────────────────────
              if (widget.kingMode) ...[
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('KRALLıĞıNıN ADı',
                        style: GoogleFonts.cinzel(
                          color: _inkDim, fontSize: 9, letterSpacing: 3)),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _nameCtrl,
                        style: GoogleFonts.cinzel(
                          color: _goldBr, fontSize: 15, fontWeight: FontWeight.bold),
                        maxLength: 36,
                        decoration: InputDecoration(
                          counterText: '',
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: _gold.withValues(alpha: 0.4)),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: _gold, width: 1.5),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          filled: true,
                          fillColor: Colors.black.withValues(alpha: 0.5),
                          hintText: 'Krallık adını yaz...',
                          hintStyle: TextStyle(color: _inkDim, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // ── Ayırıcı ──────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  children: [
                    Expanded(child: Container(height: 1, color: _border)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text('⚔',
                        style: TextStyle(
                          color: _gold.withValues(alpha: 0.4), fontSize: 10)),
                    ),
                    Expanded(child: Container(height: 1, color: _border)),
                  ],
                ),
              ),

              // ── Bayrak Izgarası ──────────────────────────────────────
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Column(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Row(
                          children: top.map((f) => Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 7),
                              child: _FlagTile(
                                faction: f,
                                flags: widget.flags,
                                glowAnim: _glowAnim,
                                isKingSelected: widget.kingMode && _selectedArma == f,
                                onTap: () => _openPanel(context, f),
                              ),
                            ),
                          )).toList(),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Expanded(
                        flex: 3,
                        child: Row(
                          children: bot.map((f) => Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5),
                              child: _FlagTile(
                                faction: f,
                                flags: widget.flags,
                                glowAnim: _glowAnim,
                                isKingSelected: widget.kingMode && _selectedArma == f,
                                onTap: () => _openPanel(context, f),
                              ),
                            ),
                          )).toList(),
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
                  ),
                ),
              ),

              // ── Kral modu: onay butonu ────────────────────────────────
              if (widget.kingMode)
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 4, 24, 16),
                  child: AnimatedBuilder(
                    animation: _glowAnim,
                    builder: (_, __) => GestureDetector(
                      onTap: _confirm,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          border: Border.all(
                            color: Color.lerp(_gold, _goldBr, _glowAnim.value)!,
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(4),
                          boxShadow: [
                            BoxShadow(
                              color: _gold.withValues(
                                  alpha: 0.15 + 0.1 * _glowAnim.value),
                              blurRadius: 12,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            '♛  TAHTIMI KURUYORUM',
                            style: GoogleFonts.cinzel(
                              color: Color.lerp(_gold, _goldBr, _glowAnim.value),
                              fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 3,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// BAYRAK KUTUCUĞU
// ─────────────────────────────────────────────────────────────────────────────
class _FlagTile extends StatefulWidget {
  final LordFaction faction;
  final GameFlags flags;
  final Animation<double> glowAnim;
  final bool isKingSelected;
  final VoidCallback onTap;

  const _FlagTile({
    required this.faction,
    required this.flags,
    required this.glowAnim,
    required this.isKingSelected,
    required this.onTap,
  });

  @override
  State<_FlagTile> createState() => _FlagTileState();
}

class _FlagTileState extends State<_FlagTile> {
  bool _pressed = false;
  bool _hovered = false;

  static const _goldBr = Color(0xFFFFE49A);
  static const _inkDim = Color(0xFF7A6F5A);

  @override
  Widget build(BuildContext context) {
    final f        = widget.faction;
    final isDead   = widget.flags.deadLords.contains(f);
    final isMyLord = widget.flags.chosenLord == f;
    final tc       = f.themeColor;
    final raised   = widget.isKingSelected || _pressed || _hovered;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) { setState(() => _pressed = false); widget.onTap(); },
      onTapCancel: () => setState(() => _pressed = false),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: AnimatedBuilder(
              animation: widget.glowAnim,
              builder: (_, child) => AnimatedScale(
                scale: raised ? 1.10 : 1.0,
                duration: const Duration(milliseconds: 150),
                curve: Curves.easeOutCubic,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    boxShadow: raised
                        ? [
                            BoxShadow(
                              color: widget.isKingSelected
                                  ? Color.lerp(tc, _goldBr, widget.glowAnim.value)!
                                      .withValues(alpha: 0.75)
                                  : tc.withValues(alpha: 0.6),
                              blurRadius: 24, spreadRadius: 4,
                            ),
                          ]
                        : isDead
                            ? null
                            : [
                                BoxShadow(
                                  color: tc.withValues(alpha: 0.2),
                                  blurRadius: 8,
                                ),
                              ],
                  ),
                  child: child,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    isDead
                        ? ColorFiltered(
                            colorFilter: const ColorFilter.matrix([
                              0.2, 0.2, 0.2, 0, 0,
                              0.2, 0.2, 0.2, 0, 0,
                              0.2, 0.2, 0.2, 0, 0,
                              0,   0,   0,   1, 0,
                            ]),
                            child: Image.asset(f.logoPath, fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) =>
                                    _placeholder(tc, dim: true)),
                          )
                        : Image.asset(f.logoPath, fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => _placeholder(tc)),

                    // Color tint on press / king select
                    if (raised && !isDead)
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: tc.withValues(alpha: 0.12),
                          border: widget.isKingSelected
                              ? Border.all(
                                  color: _goldBr.withValues(alpha: 0.65), width: 1.5)
                              : null,
                        ),
                      ),

                    // Rozetler
                    if (isMyLord && !widget.flags.isKing)
                      Positioned(
                        top: 3, left: 3,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
                          decoration: BoxDecoration(
                            color: Colors.green.shade900.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: const Text('★',
                            style: TextStyle(color: Colors.white, fontSize: 7)),
                        ),
                      ),
                    if (widget.isKingSelected)
                      Positioned(
                        top: 3, right: 3,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.7),
                            shape: BoxShape.circle,
                          ),
                          child: const Text('♛',
                            style: TextStyle(fontSize: 9)),
                        ),
                      ),

                    if (isDead)
                      Container(
                        color: Colors.black.withValues(alpha: 0.5),
                        child: Center(
                          child: Text('✝',
                            style: TextStyle(
                              color: Colors.red.shade700, fontSize: 28)),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 6),
          Text(
            f.kingdomTitle,
            textAlign: TextAlign.center,
            maxLines: 2, overflow: TextOverflow.ellipsis,
            style: GoogleFonts.cinzel(
              color: widget.isKingSelected
                  ? _goldBr
                  : isDead
                      ? Colors.red.shade800
                      : tc,
              fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            f.hanedanlik,
            textAlign: TextAlign.center,
            maxLines: 1, overflow: TextOverflow.ellipsis,
            style: GoogleFonts.cinzel(
              color: isDead
                  ? Colors.red.shade900.withValues(alpha: 0.5)
                  : _inkDim,
              fontSize: 9,
            ),
          ),
        ],
      ),
    )); // GestureDetector + MouseRegion
  }

  Widget _placeholder(Color tc, {bool dim = false}) => Container(
    color: tc.withValues(alpha: dim ? 0.05 : 0.12),
    child: Center(child: Icon(Icons.shield, color: tc, size: 36)),
  );
}  // _FlagTileState

// ─────────────────────────────────────────────────────────────────────────────
// STEAM-STİL KRALLLIK PANELİ (Dialog)
// ─────────────────────────────────────────────────────────────────────────────
class _KingdomPanel extends StatelessWidget {
  final LordFaction faction;
  final GameFlags flags;

  static const _bg     = Color(0xFF0E0C08);
  static const _gold   = Color(0xFFC9A84C);
  static const _goldBr = Color(0xFFFFE49A);
  static const _ink    = Color(0xFFD4C9B0);
  static const _inkDim = Color(0xFF7A6F5A);

  // ── Font sabitleri ─────────────────────────────────────────────────
  static const _fsTitle      = 22.0; // Üst şerit krallık adı
  static const _fsDynasty    = 13.0; // Hanedan adı
  static const _fsLordName   = 17.0; // Lord kişisel adı
  static const _fsRegion     = 13.0; // Bölge adı
  static const _fsBadge      = 13.0; // Durum rozetleri
  static const _fsStatLabel  = 12.0; // Stat bar etiketi
  static const _fsStatValue  = 12.0; // Stat bar değeri
  static const _fsMotto      = 16.0; // Motto
  static const _fsSectionLbl = 11.0; // Bölüm başlığı
  static const _fsChip       = 12.0; // Özellik/komşu chip
  static const _fsLore       = 16.0; // Lore hikayesi
  static const _fsButton     = 14.0; // Alt buton

  const _KingdomPanel({required this.faction, required this.flags});

  @override
  Widget build(BuildContext context) {
    final f       = faction;
    final isDead  = flags.deadLords.contains(f);
    final isMyLord = flags.chosenLord == f;
    final tc      = f.themeColor;
    final tr      = f.toprakRengi;

    final guc    = (flags.lordGuc[f]    ?? 35).clamp(0, 200);
    final saglik = (flags.lordSaglik[f] ?? 60).clamp(0, 100);
    final toprak = flags.lordToprak[f]  ?? 3;
    final yas    = flags.lordYas[f]     ?? 35;
    final atWar  = flags.activeWars.keys.any((k) => k.contains(f.name));

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.92,
          maxHeight: MediaQuery.of(context).size.height * 0.88,
        ),
        child: Material(
          color: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              color: _bg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: tc.withValues(alpha: 0.45), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: tc.withValues(alpha: 0.28),
                  blurRadius: 40, spreadRadius: 4,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.85),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ── Üst şerit: kingdom başlık + kapat ─────────────────
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 14, 12, 14),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        tc.withValues(alpha: 0.22),
                        tc.withValues(alpha: 0.06),
                        Colors.transparent,
                      ],
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(11),
                      topRight: Radius.circular(11),
                    ),
                    border: Border(
                      bottom: BorderSide(color: tc.withValues(alpha: 0.3)),
                    ),
                  ),
                  child: Row(
                    children: [
                      // Logo küçük
                      Container(
                        width: 56, height: 56,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          boxShadow: [
                            BoxShadow(color: tc.withValues(alpha: 0.4), blurRadius: 10),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: isDead
                              ? ColorFiltered(
                                  colorFilter: const ColorFilter.matrix([
                                    0.2,0.2,0.2,0,0, 0.2,0.2,0.2,0,0,
                                    0.2,0.2,0.2,0,0, 0,0,0,1,0,
                                  ]),
                                  child: Image.asset(f.logoPath, fit: BoxFit.cover),
                                )
                              : Image.asset(f.logoPath, fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) =>
                                      Container(color: tc.withValues(alpha: 0.2))),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              f.kingdomTitle,
                              style: GoogleFonts.cinzel(
                                color: isDead ? Colors.red.shade400 : _goldBr,
                                fontSize: _fsTitle, fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                            Text(
                              f.hanedanlik,
                              style: GoogleFonts.cinzel(
                                color: tc.withValues(alpha: 0.8),
                                fontSize: _fsDynasty, letterSpacing: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Kapat
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 32, height: 32,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.12)),
                          ),
                          child: const Icon(Icons.close,
                            color: Color(0xFF7A6F5A), size: 20),
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Gövde ─────────────────────────────────────────────
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // İki sütun: görsel sol, bilgi sağ
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Sol: büyük logo
                            Container(
                              width: 130, height: 130,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: isDead
                                      ? Colors.red.shade900
                                      : tc.withValues(alpha: 0.55),
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: tc.withValues(alpha: 0.35),
                                    blurRadius: 16, spreadRadius: 1,
                                  ),
                                ],
                                color: tc.withValues(alpha: 0.05),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: isDead
                                    ? ColorFiltered(
                                        colorFilter: const ColorFilter.matrix([
                                          0.2,0.2,0.2,0,0, 0.2,0.2,0.2,0,0,
                                          0.2,0.2,0.2,0,0, 0,0,0,1,0,
                                        ]),
                                        child: Image.asset(f.logoPath, fit: BoxFit.contain),
                                      )
                                    : Image.asset(f.logoPath, fit: BoxFit.contain,
                                        errorBuilder: (_, __, ___) => Icon(
                                          Icons.shield, color: tc, size: 50)),
                              ),
                            ),

                            const SizedBox(width: 16),

                            // Sağ: lord adı, rozetler, stats
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Lord adı
                                  Text(
                                    f.displayName,
                                    style: GoogleFonts.cinzel(
                                      color: isDead ? Colors.red.shade400 : _ink,
                                      fontSize: _fsLordName, fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    f.bolgeAdi,
                                    style: TextStyle(color: _inkDim, fontSize: _fsRegion),
                                  ),
                                  const SizedBox(height: 8),

                                  // Durum rozetleri
                                  Wrap(
                                    spacing: 6, runSpacing: 4,
                                    children: [
                                      if (isDead)
                                        _badge('☠ Çöktü',
                                            Colors.red.shade900, Colors.red.shade400),
                                      if (isMyLord)
                                        _badge('★ Lordun',
                                            Colors.green.shade900, Colors.green.shade300),
                                      if (atWar && !isDead)
                                        _badge('⚔ Savaşta',
                                            Colors.red.shade900.withValues(alpha: 0.4),
                                            Colors.red.shade300),
                                    ],
                                  ),

                                  if (!isDead) ...[
                                    const SizedBox(height: 12),
                                    // Stat barları
                                    _statBar('GÜÇ', guc / 100.0,
                                        Colors.orange.shade600, '$guc'),
                                    const SizedBox(height: 5),
                                    _statBar('SAĞLIK', saglik / 100.0,
                                        Colors.green.shade600, '$saglik%'),
                                    const SizedBox(height: 5),
                                    _statBar('YAŞ', (yas / 80.0).clamp(0.0, 1.0),
                                        Colors.blueGrey.shade400, '$yas'),
                                    const SizedBox(height: 8),

                                    // Toprak
                                    Row(
                                      children: [
                                        Text('TOPRAK ',
                                          style: TextStyle(
                                            color: tr,
                                            fontSize: _fsStatLabel,
                                            fontWeight: FontWeight.bold,
                                          )),
                                        ...List.generate(
                                          toprak.clamp(0, 10),
                                          (_) => Container(
                                            margin: const EdgeInsets.only(right: 3),
                                            width: 9, height: 9,
                                            decoration: BoxDecoration(
                                              color: tr.withValues(alpha: 0.8),
                                              borderRadius: BorderRadius.circular(2),
                                            ),
                                          ),
                                        ),
                                        if (toprak > 10)
                                          Text('+${toprak - 10}',
                                            style: TextStyle(
                                              color: _inkDim, fontSize: _fsStatLabel)),
                                      ],
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // ── Motto ──────────────────────────────────────
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: tc.withValues(alpha: 0.06),
                            border: Border(
                              left: BorderSide(
                                color: tc.withValues(alpha: 0.7), width: 3),
                            ),
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(4),
                              bottomRight: Radius.circular(4),
                            ),
                          ),
                          child: Text(
                            f.motto,
                            style: GoogleFonts.crimsonText(
                              color: _ink, fontSize: _fsMotto,
                              fontStyle: FontStyle.italic, height: 1.5,
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        // ── Özellikler ─────────────────────────────────
                        _sectionLabel('KİŞİSEL ÖZELLİKLER', tc),
                        const SizedBox(height: 7),
                        Wrap(
                          spacing: 7, runSpacing: 5,
                          children: f.kisiselOzellikler.map((t) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 4),
                            decoration: BoxDecoration(
                              color: tc.withValues(alpha: 0.08),
                              border: Border.all(
                                color: tc.withValues(alpha: 0.35)),
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: Text(t,
                              style: GoogleFonts.cinzel(
                                color: tc, fontSize: _fsChip,
                                fontWeight: FontWeight.bold)),
                          )).toList(),
                        ),

                        const SizedBox(height: 14),

                        // ── Lore ────────────────────────────────────────
                        _sectionLabel('KRİTİK TARİH', tc),
                        const SizedBox(height: 7),
                        Text(
                          f.loreStory,
                          style: GoogleFonts.crimsonText(
                            color: _ink.withValues(alpha: 0.9),
                            fontSize: _fsLore, height: 1.65,
                          ),
                        ),

                        // ── Komşular ────────────────────────────────────
                        if (f.neighbors.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          _sectionLabel('COĞRAFYA — KOMŞULAR', tc),
                          const SizedBox(height: 7),
                          Wrap(
                            spacing: 6, runSpacing: 6,
                            children: f.neighbors.map((n) {
                              final nDead = flags.deadLords.contains(n);
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 9, vertical: 4),
                                decoration: BoxDecoration(
                                  color: nDead
                                      ? Colors.red.shade900
                                          .withValues(alpha: 0.1)
                                      : n.themeColor.withValues(alpha: 0.1),
                                  border: Border.all(
                                    color: nDead
                                        ? Colors.red.shade900
                                            .withValues(alpha: 0.4)
                                        : n.themeColor.withValues(alpha: 0.4),
                                  ),
                                  borderRadius: BorderRadius.circular(3),
                                ),
                                child: Text(
                                  nDead ? '☠ ${n.shortName}' : n.shortName,
                                  style: TextStyle(
                                    color: nDead
                                        ? Colors.red.shade400
                                        : n.themeColor,
                                    fontSize: _fsChip,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],

                        const SizedBox(height: 20),

                        // ── Tam Profil butonu ────────────────────────────
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (_, __, ___) =>
                                    KingdomDetailScreen(
                                        faction: f, flags: flags),
                                transitionsBuilder: (_, a, __, c) =>
                                    FadeTransition(opacity: a, child: c),
                                transitionDuration:
                                    const Duration(milliseconds: 350),
                              ),
                            );
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  tc.withValues(alpha: 0.22),
                                  tc.withValues(alpha: 0.08),
                                ],
                              ),
                              border: Border.all(
                                color: tc.withValues(alpha: 0.5), width: 1.5),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('TAMAMEN İNCELE',
                                  style: GoogleFonts.cinzel(
                                    color: _goldBr, fontSize: _fsButton,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 2,
                                  )),
                                const SizedBox(width: 8),
                                Icon(Icons.arrow_forward_ios,
                                  color: _gold, size: 14),
                              ],
                            ),
                          ),
                        ),
                      ],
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

  Widget _badge(String label, Color bg, Color fg) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(4),
      border: Border.all(color: fg.withValues(alpha: 0.5)),
    ),
    child: Text(label,
      style: TextStyle(
        color: fg, fontSize: _fsBadge, fontWeight: FontWeight.bold)),
  );

  Widget _statBar(String label, double val, Color color, String text) =>
    Row(children: [
      SizedBox(
        width: 60,
        child: Text(label,
          style: TextStyle(
            color: color, fontSize: _fsStatLabel, fontWeight: FontWeight.bold)),
      ),
      Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: LinearProgressIndicator(
            value: val.clamp(0.0, 1.0),
            minHeight: 7,
            backgroundColor: color.withValues(alpha: 0.12),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ),
      const SizedBox(width: 10),
      Text(text,
        style: TextStyle(
          color: color, fontSize: _fsStatValue, fontWeight: FontWeight.bold)),
    ]);

  Widget _sectionLabel(String text, Color tc) => Row(children: [
    Container(width: 18, height: 2, color: tc),
    const SizedBox(width: 8),
    Text(text,
      style: GoogleFonts.cinzel(
        color: _inkDim, fontSize: _fsSectionLbl,
        fontWeight: FontWeight.bold, letterSpacing: 2,
      )),
    const SizedBox(width: 8),
    Expanded(child: Container(height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          tc.withValues(alpha: 0.4), Colors.transparent]),
      ))),
  ]);
}
