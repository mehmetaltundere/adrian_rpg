import 'dart:math';
import '../modeller/lord_hanedanligi.dart';

class NamePools {
  static const Map<String, List<String>> _kadin = {
    'musakkaan'            : ['Yıldız', 'Demirkız', 'Ayça'],
    'kizilSafakUgur'       : ['Şafak', 'Nurgül', 'Hafsa'],
    'demirYurekOsmaniye'   : ['Dağca', 'Kahriye', 'Çelik'],
    'gonulcelenAhmet'      : ['İnci', 'Bade', 'Reyhan'],
    'deliMehmet'           : ['Alevşen', 'Kıvılcım', 'Azer'],
    'yigitKralKatili'      : ['Gölge', 'Yasemin', 'Kara'],
    'kankusturanEmir'      : ['Demir', 'Kaya', 'Taşkın'],
    'generic'              : ['Mihrimah', 'Hatice', 'Zübeyde', 'Fatma'],
  };

  static const List<String> _erkek = [
    'Aldın', 'Demir', 'Yıldırım', 'Tunç', 'Kaya',
    'Mert', 'Alp', 'Bayram', 'Timur', 'Selim',
  ];

  static String randomKadinIsmi(LordFaction lord) {
    final liste = _kadin[lord.name] ?? _kadin['generic']!;
    return liste[Random().nextInt(liste.length)];
  }

  static String randomErkekIsmi() => _erkek[Random().nextInt(_erkek.length)];
}
