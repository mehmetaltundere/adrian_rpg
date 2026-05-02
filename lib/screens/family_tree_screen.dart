import 'package:flutter/material.dart';
import '../../models/game_flags.dart';
import '../../models/family.dart';

class FamilyTreeScreen extends StatelessWidget {
  final GameFlags flags;

  const FamilyTreeScreen({super.key, required this.flags});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Aile Ağacı', style: TextStyle(color: Colors.white, fontFamily: 'Cinzel')),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.amber),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'HANEDANLIK',
              style: TextStyle(color: Colors.amber, fontSize: 24, fontFamily: 'Cinzel', fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildWivesAndChildren(),
          ],
        ),
      ),
    );
  }

  Widget _buildWivesAndChildren() {
    if (flags.wives.isEmpty && flags.children.isEmpty) {
      return const Text(
        'Soyun henüz filizlenmedi. Kılıcından başka yoldaşın yok.',
        style: TextStyle(color: Colors.white54, fontStyle: FontStyle.italic),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (flags.wives.isNotEmpty) ...[
          const Text('EŞLER', style: TextStyle(color: Colors.amber, fontSize: 18, fontFamily: 'Cinzel')),
          const SizedBox(height: 8),
          ...flags.wives.map((w) => _buildWifeCard(w)),
        ],
        const SizedBox(height: 24),
        if (flags.children.isNotEmpty) ...[
          const Text('VARİSLER', style: TextStyle(color: Colors.amber, fontSize: 18, fontFamily: 'Cinzel')),
          const SizedBox(height: 8),
          ...flags.children.map((c) => _buildChildCard(c)),
        ]
      ],
    );
  }

  Widget _buildWifeCard(Wife wife) {
    return Card(
      color: Colors.grey.shade900,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.favorite, color: Colors.pink),
        title: Text(
          wife.isim,
          style: const TextStyle(color: Colors.white, fontFamily: 'Cinzel', fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Köken: ${wife.kaynak}',
          style: const TextStyle(color: Colors.white70),
        ),
      ),
    );
  }

  Widget _buildChildCard(Child child) {
    String motherName = 'Bilinmiyor';
    try {
      final mother = flags.wives.firstWhere((w) => w.id == child.anneId);
      motherName = mother.isim;
    } catch (_) {}

    return Card(
      color: Colors.grey.shade900,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.child_care, color: Colors.blueAccent),
        title: Text(
          child.isim,
          style: const TextStyle(color: Colors.white, fontFamily: 'Cinzel', fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Anne: $motherName\nDoğum Yılı: ${child.dogumYili}',
          style: const TextStyle(color: Colors.white70),
        ),
      ),
    );
  }
}
