/// Karakterin eşini temsil eden sınıf. Sadakat, zeka, hırs gibi istatistikleri ve genel karakter türünü tutar.
class Wife {
  String id;
  String isim;
  String kaynak; // kral_kizi, soylu, tuccar, koylu, dul, dusman_kizi
  String? babaIsmi;
  String? factionId; // Hangi lord/hanedana ait (engine için)
  int dogurganlik;
  int sadakat;
  int zeka;
  int hirs;
  String karakter; // sessiz, guclu, hesapci, duygusal, kibirli, sadik
  bool hayatta;
  int evlilikYili; // Evlenildiği oyun yılı

  Wife({
    required this.id,
    required this.isim,
    required this.kaynak,
    this.babaIsmi,
    this.factionId,
    this.dogurganlik = 50,
    this.sadakat = 50,
    this.zeka = 50,
    this.hirs = 50,
    this.karakter = 'sadik',
    this.hayatta = true,
    this.evlilikYili = 0,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'isim': isim,
        'kaynak': kaynak,
        'babaIsmi': babaIsmi,
        'factionId': factionId,
        'dogurganlik': dogurganlik,
        'sadakat': sadakat,
        'zeka': zeka,
        'hirs': hirs,
        'karakter': karakter,
        'hayatta': hayatta,
        'evlilikYili': evlilikYili,
      };

  factory Wife.fromJson(Map<String, dynamic> json) => Wife(
        id: json['id'],
        isim: json['isim'],
        kaynak: json['kaynak'],
        babaIsmi: json['babaIsmi'],
        factionId: json['factionId'],
        dogurganlik: json['dogurganlik'] ?? 50,
        sadakat: json['sadakat'] ?? 50,
        zeka: json['zeka'] ?? 50,
        hirs: json['hirs'] ?? 50,
        karakter: json['karakter'] ?? 'sadik',
        hayatta: json['hayatta'] ?? true,
        evlilikYili: json['evlilikYili'] ?? 0,
      );
}

/// Karakterin çocuğunu temsil eden sınıf. Çocuğun doğum yılı, yaşam durumu ve yeteneklerini barındırır.
class Child {
  String id;
  String isim;
  String anneId;
  int dogumYili;
  bool hayatta;
  bool gizli;
  bool isyanRiski; // Engine: mirasçı hırs > 60 ise true
  String? factionId; // Hangi lord/hanedana ait (engine için)
  Map<String, int> statlar;
  String karakter; // savasci, diplomat, tuccar, bilge, asi

  Child({
    required this.id,
    required this.isim,
    required this.anneId,
    required this.dogumYili,
    this.hayatta = true,
    this.gizli = false,
    this.isyanRiski = false,
    this.factionId,
    Map<String, int>? statlar,
    this.karakter = 'savasci',
  }) : statlar = statlar ?? {
          'guc': 0, 'yigitlik': 0, 'kurnazlik': 0,
          'dayaniklilik': 0, 'onur': 0, 'vahset': 0,
          'liderlik': 0, 'sadakat': 0, 'zalimlik': 0,
          'acimasizlik': 0, 'hirs': 0, 'politik': 0,
          'ikna': 0, 'kaos': 0,
        };

  Map<String, dynamic> toJson() => {
        'id': id,
        'isim': isim,
        'anneId': anneId,
        'dogumYili': dogumYili,
        'hayatta': hayatta,
        'gizli': gizli,
        'isyanRiski': isyanRiski,
        'factionId': factionId,
        'statlar': statlar,
        'karakter': karakter,
      };

  factory Child.fromJson(Map<String, dynamic> json) => Child(
        id: json['id'],
        isim: json['isim'],
        anneId: json['anneId'],
        dogumYili: json['dogumYili'],
        hayatta: json['hayatta'] ?? true,
        gizli: json['gizli'] ?? false,
        isyanRiski: json['isyanRiski'] ?? false,
        factionId: json['factionId'],
        statlar: Map<String, int>.from(json['statlar'] ?? {}),
        karakter: json['karakter'] ?? 'savasci',
      );
}
