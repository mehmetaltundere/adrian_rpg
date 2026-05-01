import 'dart:math';

class Choice {
  final List<String> textVariations;
  final Map<String, int> statEffects;
  final String statLabel;
  final String? setsFlag;      // seçimden sonra bu flag aktif edilir
  final String? clearsFlag;    // seçimden sonra bu flag temizlenir
  final int prestigeEffect;    // prestige değişimi

  const Choice({
    required this.textVariations,
    required this.statEffects,
    required this.statLabel,
    this.setsFlag,
    this.clearsFlag,
    this.prestigeEffect = 0,
  });

  String randomText() =>
      textVariations[Random().nextInt(textVariations.length)];
}
