import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../modeller/oyun_bayraklari.dart';
import '../../modeller/lord_hanedanligi.dart';
import '../../saglaticilar/dunya_motoru_saglaticisi.dart';

class RelationshipsScreen extends ConsumerWidget {
  final GameFlags flags;
  const RelationshipsScreen({super.key, required this.flags});

  static const _parchment = Color(0xFF1E1A16);
  static const _gold = Color(0xFFC9A84C);
  static const _blood = Color(0xFF8A2E2E);
  static const _ink = Color(0xFFD4C9B0);
  static const _border = Color(0xFF3D2800);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final engine = ref.watch(worldEngineProvider.notifier).engine;
    final livingFactions = engine.livingFactions;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: BoxDecoration(
          color: _parchment,
          image: DecorationImage(
            image: const AssetImage('assets/images/arkaplan.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.9), BlendMode.darken),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    // Oyuncunun İlişkileri
                    SliverToBoxAdapter(child: _buildSectionTitle('ŞAHSİ MÜNASEBETLER')),
                    SliverToBoxAdapter(child: _buildMyRelations(livingFactions)),
                    
                    // Kıta Savaşları
                    SliverToBoxAdapter(child: _buildSectionTitle('KITA SAVAŞLARI')),
                    SliverToBoxAdapter(child: _buildContinentalWars(livingFactions)),

                    // Diplomatik Kütük
                    SliverToBoxAdapter(child: _buildSectionTitle('DİPLOMATİK KÜTÜK')),
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) => _buildLedgerEntry(livingFactions[index]),
                        childCount: livingFactions.length,
                      ),
                    ),
                    const SliverToBoxAdapter(child: SizedBox(height: 40)),
                  ],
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
            'DİPLOMASİ DEFTERİ',
            style: GoogleFonts.cinzel(
              color: _gold,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
            ),
          ),
          const Spacer(),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 15),
      child: Row(
        children: [
          Container(width: 40, height: 1, color: _gold.withValues(alpha: 0.5)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              title,
              style: GoogleFonts.specialElite(color: _gold, fontSize: 14, letterSpacing: 2),
            ),
          ),
          Expanded(child: Container(height: 1, color: _gold.withValues(alpha: 0.5))),
        ],
      ),
    );
  }

  Widget _buildMyRelations(List<dynamic> factions) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.4),
        border: Border.all(color: _border),
      ),
      child: Column(
        children: factions.map((f) {
          final relation = flags.lordRelations[f.id] ?? 0;
          final color = relation > 20 ? Colors.green : (relation < -20 ? _blood : _ink);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                SizedBox(
                  width: 120,
                  child: Text(
                    (f.id as LordFaction).displayName.toUpperCase(),
                    style: GoogleFonts.specialElite(color: _ink, fontSize: 12),
                  ),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      Container(height: 4, color: Colors.white10),
                      FractionallySizedBox(
                        widthFactor: ((relation + 100) / 200).clamp(0.0, 1.0),
                        child: Container(height: 4, color: color),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 15),
                Text(
                  relation.toString(),
                  style: GoogleFonts.specialElite(color: color, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildContinentalWars(List<dynamic> factions) {
    final wars = factions.where((f) => f.isAtWarWith.isNotEmpty).toList();
    if (wars.isEmpty) {
      return Center(
        child: Text(
          'Kıtada geçici bir sükunet hakim.',
          style: GoogleFonts.specialElite(color: Colors.green.withValues(alpha: 0.6), fontSize: 13, fontStyle: FontStyle.italic),
        ),
      );
    }

    return Column(
      children: wars.map((f) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: _blood, width: 3)),
            color: _blood.withValues(alpha: 0.05),
          ),
          child: Row(
            children: [
              const Icon(Icons.sports_kabaddi, color: _blood, size: 20),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  '${(f.id as LordFaction).displayName} orduları, ${f.isAtWarWith.map((l) => (l as LordFaction).displayName).join(", ")} topraklarına yürüyor!',
                  style: GoogleFonts.specialElite(color: _ink, fontSize: 12),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildLedgerEntry(dynamic f) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.3),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                (f.id as LordFaction).displayName.toUpperCase(),
                style: GoogleFonts.cinzel(color: _gold, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                'GÜÇ: ${f.militaryPower} | SERVET: ${f.wealth}',
                style: GoogleFonts.specialElite(color: _gold.withValues(alpha: 0.7), fontSize: 10),
              ),
            ],
          ),
          const Divider(color: _border, height: 24),
          Text(
            'DİĞER LORTLARLA MÜNASEBETİ:',
            style: GoogleFonts.specialElite(color: Colors.grey, fontSize: 9, letterSpacing: 1),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: f.relations.entries.map<Widget>((e) {
              final val = e.value;
              final lord = e.key;
              final color = val > 15 ? Colors.green : (val < -15 ? _blood : _gold);
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: color.withValues(alpha: 0.3)),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Text(
                  '${(lord as LordFaction).displayName}: $val',
                  style: GoogleFonts.specialElite(color: color, fontSize: 10),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}