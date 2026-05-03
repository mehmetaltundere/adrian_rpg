class Wife {
  String id;
  String isim;
  String kaynak; // kral_kizi, soylu, tuccar, koylu, dul, dusman_kizi vs.
  String? babaIsmi;
  int dogurganlik;
  int sadakat;
  int zeka;
  int hirs;
  String karakter; // sessiz, guclu, hesapci, duygusal, kibirli, sadik vb.
  bool hayatta;

  Wife({
    required this.id,
    required this.isim,
    required this.kaynak,
    this.babaIsmi,
    this.dogurganlik = 50,
    this.sadakat = 50,
    this.zeka = 50,
    this.hirs = 50,
    this.karakter = 'sadik',
    this.hayatta = true,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'isim': isim,
        'kaynak': kaynak,
        'babaIsmi': babaIsmi,
        'dogurganlik': dogurganlik,
        'sadakat': sadakat,
        'zeka': zeka,
        'hirs': hirs,
        'karakter': karakter,
        'hayatta': hayatta,
      };

  factory Wife.fromJson(Map<String, dynamic> json) => Wife(
        id: json['id'],
        isim: json['isim'],
        kaynak: json['kaynak'],
        babaIsmi: json['babaIsmi'],
        dogurganlik: json['dogurganlik'] ?? 50,
        sadakat: json['sadakat'] ?? 50,
        zeka: json['zeka'] ?? 50,
        hirs: json['hirs'] ?? 50,
        karakter: json['karakter'] ?? 'sadik',
        hayatta: json['hayatta'] ?? true,
      );
}

class Child {
  String id;
  String isim;
  String anneId; // Hangi eşten olduğu (Wife id'si)
  int dogumYili; // Doğduğu yıl (oyundaki currentYear)
  bool hayatta;
  bool gizli;    // Gözlerden uzak büyütülen evlat mı?
  Map<String, int> statlar;
  String karakter; // savasci, diplomat, tuccar, bilge, asi

  Child({
    required this.id,
    required this.isim,
    required this.anneId,
    required this.dogumYili,
    this.hayatta = true,
    this.gizli = false,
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
        statlar: Map<String, int>.from(json['statlar'] ?? {}),
        karakter: json['karakter'] ?? 'savasci',
      );
}