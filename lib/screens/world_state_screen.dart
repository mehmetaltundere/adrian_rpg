import 'package:flutter/material.dart';
import '../../models/game_flags.dart';
import '../../models/lord_faction.dart';

class WorldStateScreen extends StatelessWidget {
  final GameFlags flags;

  const WorldStateScreen({super.key, required this.flags});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Dünya Durumu', style: TextStyle(color: Colors.white, fontFamily: 'Cinzel')),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.amber),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'GÜÇ DENGESİ',
              style: TextStyle(color: Colors.amber, fontSize: 24, fontFamily: 'Cinzel', fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildLordStatus(),
          ],
        ),
      ),
    );
  }

  Widget _buildLordStatus() {
    return Column(
      children: LordFaction.values.map((faction) {
        bool isDead = flags.deadLords.contains(faction);
        bool isMyLord = flags.chosenLord == faction;
        
        Color textColor = isDead ? Colors.red.shade900 : (isMyLord ? Colors.green : Colors.white70);
        String statusText = isDead ? 'ÖLÜ' : 'HAYATTA';
        if (isMyLord) statusText = 'SENİN LORDUN';

        return Card(
          color: Colors.grey.shade900,
          child: ListTile(
            leading: Icon(
              isDead ? Icons.dangerous : Icons.shield,
              color: isDead ? Colors.red : Colors.amber,
            ),
            title: Text(
              faction.displayName,
              style: TextStyle(color: textColor, fontFamily: 'Cinzel', fontWeight: FontWeight.bold),
            ),
            trailing: Text(
              statusText,
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
            ),
          ),
        );
      }).toList(),
    );
  }
}
