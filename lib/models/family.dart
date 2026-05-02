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
}