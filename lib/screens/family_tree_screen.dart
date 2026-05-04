import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/game_flags.dart';
import '../../models/family.dart';

class FamilyTreeScreen extends StatelessWidget {
  final GameFlags flags;

  const FamilyTreeScreen({super.key, required this.flags});

  static const _parchment = Color(0xFF1E1A16);
  static const _gold = Color(0xFFC9A84C);
  static const _border = Color(0xFF3D2800);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: BoxDecoration(
          color: _parchment,
          image: DecorationImage(
            image: const AssetImage('assets/images/arkaplan.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.85), BlendMode.darken),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle('HANEDANIN REİSİ'),
                      const SizedBox(height: 16),
                      _buildMainLordSeal(),
                      const SizedBox(height: 40),
                      if (flags.wives.isNotEmpty) ...[
                        _buildSectionTitle('EŞLER'),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 20,
                          runSpacing: 20,
                          children: flags.wives.map((w) => _buildWifeSeal(w)).toList(),
                        ),
                        const SizedBox(height: 40),
                      ],
                      if (flags.children.isNotEmpty) ...[
                        _buildSectionTitle('VARİSLER VE NESİLLER'),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 20,
                          runSpacing: 20,
                          children: flags.children.map((c) => _buildChildSeal(c)).toList(),
                        ),
                      ],
                      if (flags.wives.isEmpty && flags.children.isEmpty)
                         Center(
                           child: Text(
                             'Soyun henüz filizlenmedi. Kılıcından başka yoldaşın yok.',
                             style: GoogleFonts.specialElite(color: Colors.white54, fontStyle: FontStyle.italic),
                             textAlign: TextAlign.center,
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
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: _gold),
            onPressed: () => Navigator.pop(context),
          ),
          const Spacer(),
          Text(
            'HANEDANLIK MÜHÜRLERİ',
            style: GoogleFonts.specialElite(
              color: _gold,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const Spacer(),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.specialElite(color: _gold, fontSize: 14, letterSpacing: 2),
        ),
        const SizedBox(height: 4),
        Container(height: 1, width: 100, color: _border),
      ],
    );
  }

  Widget _buildMainLordSeal() {
    return Row(
      children: [
        Container(
          width: 80, height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _gold, width: 2),
            boxShadow: [BoxShadow(color: _gold.withValues(alpha: 0.3), blurRadius: 10)],
            color: Colors.black,
          ),
          child: const Center(child: Icon(Icons.shield, color: _gold, size: 40)),
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SÖR ADRIAN', style: GoogleFonts.specialElite(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            Text('HÜKÜMDAR', style: GoogleFonts.specialElite(color: _gold, fontSize: 12)),
          ],
        ),
      ],
    );
  }

  Widget _buildWifeSeal(Wife wife) {
    return Column(
      children: [
        Container(
          width: 70, height: 70,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _gold.withValues(alpha: 0.6), width: 1.5),
            color: const Color(0xFF2A1010),
          ),
          child: const Center(child: Icon(Icons.favorite, color: Colors.pinkAccent, size: 30)),
        ),
        const SizedBox(height: 8),
        Text(wife.isim.toUpperCase(), style: GoogleFonts.specialElite(color: Colors.white, fontSize: 10)),
        Text(wife.kaynak, style: GoogleFonts.specialElite(color: Colors.grey, fontSize: 8)),
      ],
    );
  }

  Widget _buildChildSeal(Child child) {
    final bool isHeir = true; // Mantıksal olarak burada veliaht kontrolü yapılabilir

    return Column(
      children: [
        Container(
          width: 70, height: 70,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isHeir ? _gold : _border, 
              width: isHeir ? 2.5 : 1.5
            ),
            boxShadow: isHeir ? [BoxShadow(color: _gold.withValues(alpha: 0.5), blurRadius: 12)] : null,
            color: const Color(0xFF101A2A),
          ),
          child: Center(
            child: Icon(
              isHeir ? Icons.workspace_premium : Icons.person_outline, 
              color: isHeir ? _gold : Colors.blueAccent, 
              size: 30
            )
          ),
        ),
        const SizedBox(height: 8),
        Text(child.isim.toUpperCase(), style: GoogleFonts.specialElite(color: isHeir ? _gold : Colors.white, fontSize: 10, fontWeight: isHeir ? FontWeight.bold : FontWeight.normal)),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.flash_on, color: Colors.amber, size: 10),
            const SizedBox(width: 2),
            Text(child.statlar['guc']?.toString() ?? '0', style: GoogleFonts.specialElite(color: Colors.grey, fontSize: 8)),
          ],
        ),
      ],
    );
  }
}
