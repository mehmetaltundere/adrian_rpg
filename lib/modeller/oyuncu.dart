/// Oyuncunun (ana karakterin) bilgilerini, yeteneklerini ve durumunu tutan sınıf.
class Player {
  String name;
  String avatarPath;
  int age;
  int guc, yigitlik, kurnazlik;
  int dayaniklilik, onur, vahset, liderlik;
  int sadakat, zalimlik, acimasizlik, hirs;
  int politik, ikna, kaos;

  Player()
      : name = 'Sör Adrian',
        avatarPath = 'assets/images/avatars/avatar_1.jpg',
        age = 7,
        guc = 0, yigitlik = 0, kurnazlik = 0,
        dayaniklilik = 0, onur = 0, vahset = 0, liderlik = 0,
        sadakat = 0, zalimlik = 0, acimasizlik = 0, hirs = 0,
        politik = 0, ikna = 0, kaos = 0;

  /// Karakterin statlarına (yeteneklerine) gelen değişiklikleri uygular.
  /// Not: 20 yaşından sonra ana özellikler sabitlenir, sadece altın vb. değişebilir.
  void applyStats(Map<String, int> effects) {
    effects.forEach((stat, val) {
      if (age >= 20) {
        // 20 yaşından sonra sadece dinamik statlar eklenebilir. 
        // Karakteristik özellikler değişmez. (Şimdilik player.dart'ta sadece characteristics var,
        // gerilim vb flag'lerde tutuluyor. Eğer buraya gold vb eklenirse izin verilecek.)
        return;
      }
      
      switch (stat) {
        case 'guc':          guc += val;          break;
        case 'yigitlik':     yigitlik += val;     break;
        case 'kurnazlik':    kurnazlik += val;    break;
        case 'dayaniklilik': dayaniklilik += val; break;
        case 'onur':         onur += val;         break;
        case 'vahset':       vahset += val;       break;
        case 'liderlik':     liderlik += val;     break;
        case 'sadakat':      sadakat += val;      break;
        case 'zalimlik':     zalimlik += val;     break;
        case 'acimasizlik':  acimasizlik += val;  break;
        case 'hirs':         hirs += val;         break;
        case 'politik':      politik += val;      break;
        case 'ikna':         ikna += val;         break;
        case 'kaos':         kaos += val;         break;
      }
    });
  }

  String? overrideRutbe;

  /// Yaşa bağlı olarak karakterin genç, yetişkin veya yaşlı portresini (avatarını) verir.
  String get ageAdjustedAvatarPath {
    if (age < 20) return avatarPath;
    
    // assets/images/avatars/avatar_1.jpg -> avatar_1
    final pathParts = avatarPath.split('/');
    final filename = pathParts.last;
    final prefix = filename.split('.').first; // avatar_1
    
    final basePath = pathParts.sublist(0, pathParts.length - 1).join('/');
    
    if (age >= 40) {
      return '$basePath/${prefix}_elder.png';
    } else {
      return '$basePath/${prefix}_adult.png';
    }
  }

  /// Karakterin yetenek puanlarının toplamına göre rütbesini hesaplar ve döndürür.
  String get rutbe {
    if (overrideRutbe != null) return overrideRutbe!;
    final t = _total;
    if (t < 5)  return 'Serseri';
    if (t < 10) return 'Köylü';
    if (t < 16) return 'Asker Adayı';
    if (t < 22) return 'Asker';
    if (t < 30) return 'Onbaşı';
    if (t < 38) return 'Çavuş';
    if (t < 46) return 'Teğmen';
    if (t < 60) return 'Yüzbaşı';
    return 'Binbaşı';
  }

  int get _total =>
      guc + yigitlik + kurnazlik + dayaniklilik + onur +
      vahset + liderlik + sadakat + zalimlik + acimasizlik + hirs +
      politik + ikna + kaos;

  /// Tüm statları ekranda göstermek için Türkçe isimleriyle bir harita (map) olarak verir.
  Map<String, int> get statMap => {
    'Güç': guc, 'Yiğitlik': yigitlik, 'Kurnazlık': kurnazlik,
    'Dayanıklılık': dayaniklilik, 'Onur': onur, 'Vahşet': vahset,
    'Liderlik': liderlik, 'Sadakat': sadakat, 'Zalimlik': zalimlik,
    'Acımasızlık': acimasizlik, 'Hırs': hirs,
    'Politik': politik, 'İkna': ikna, 'Kaos': kaos,
  };

  Map<String, int> get rawStats => {
    'guc': guc, 'yigitlik': yigitlik, 'kurnazlik': kurnazlik,
    'dayaniklilik': dayaniklilik, 'onur': onur, 'vahset': vahset,
    'liderlik': liderlik, 'sadakat': sadakat, 'zalimlik': zalimlik,
    'acimasizlik': acimasizlik, 'hirs': hirs,
    'politik': politik, 'ikna': ikna, 'kaos': kaos,
  };

  /// En yüksek değere sahip 2 yeteneğin (stat) adını bulur.
  // En yüksek 2 stat key'ini döndürür
  List<String> get topTwoStatKeys {
    final sorted = rawStats.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.take(2).map((e) => e.key).toList();
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'avatarPath': avatarPath,
        'age': age,
        'guc': guc,
        'yigitlik': yigitlik,
        'kurnazlik': kurnazlik,
        'dayaniklilik': dayaniklilik,
        'onur': onur,
        'vahset': vahset,
        'liderlik': liderlik,
        'sadakat': sadakat,
        'zalimlik': zalimlik,
        'acimasizlik': acimasizlik,
        'hirs': hirs,
        'politik': politik,
        'ikna': ikna,
        'kaos': kaos,
        'overrideRutbe': overrideRutbe,
      };

  /// JSON verisinden Player (Oyuncu) nesnesi oluşturur (Oyunu yüklerken kullanılır).
  factory Player.fromJson(Map<String, dynamic> json) {
    final p = Player();
    p.name = json['name'] ?? 'Sör Adrian';
    p.avatarPath = json['avatarPath'] ?? 'assets/images/avatars/avatar_1.jpg';
    p.age = json['age'] ?? 7;
    p.guc = json['guc'] ?? 0;
    p.yigitlik = json['yigitlik'] ?? 0;
    p.kurnazlik = json['kurnazlik'] ?? 0;
    p.dayaniklilik = json['dayaniklilik'] ?? 0;
    p.onur = json['onur'] ?? 0;
    p.vahset = json['vahset'] ?? 0;
    p.liderlik = json['liderlik'] ?? 0;
    p.sadakat = json['sadakat'] ?? 0;
    p.zalimlik = json['zalimlik'] ?? 0;
    p.acimasizlik = json['acimasizlik'] ?? 0;
    p.hirs = json['hirs'] ?? 0;
    p.politik = json['politik'] ?? 0;
    p.ikna = json['ikna'] ?? 0;
    p.kaos = json['kaos'] ?? 0;
    p.overrideRutbe = json['overrideRutbe'];
    return p;
  }
}
