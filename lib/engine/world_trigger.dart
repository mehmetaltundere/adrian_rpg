import '../models/lord_faction.dart';

class WorldTrigger {
  final String type;
  final LordFaction? primary;
  final LordFaction? secondary;

  const WorldTrigger({required this.type, this.primary, this.secondary});
}
