class Player {
  int age;
  int guc, yigitlik, ceviklik, kurnazlik;
  int dayaniklilik, onur, vahset, liderlik;
  int sadakat, zalimlik, acimasizlik, hirs;
  int politik, ikna, kaos, merhamet;
  int prestige;

  Player()
      : age = 7,
        guc = 0, yigitlik = 0, ceviklik = 0, kurnazlik = 0,
        dayaniklilik = 0, onur = 0, vahset = 0, liderlik = 0,
        sadakat = 0, zalimlik = 0, acimasizlik = 0, hirs = 0,
        politik = 0, ikna = 0, kaos = 0, merhamet = 0,
        prestige = 0;

  void applyStats(Map<String, int> effects) {
    effects.forEach((stat, val) {
      switch (stat) {
        case 'guc':          guc += val;          break;
        case 'yigitlik':     yigitlik += val;     break;
        case 'ceviklik':     ceviklik += val;     break;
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
        case 'merhamet':     merhamet += val;     break;
      }
    });
  }

  String get rutbe {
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
      guc + yigitlik + ceviklik + kurnazlik + dayaniklilik + onur +
      vahset + liderlik + sadakat + zalimlik + acimasizlik + hirs +
      politik + ikna + kaos + merhamet;

  // Stat map — sadece pozitif olanlar
  Map<String, int> get statMap => {
    'Güç': guc, 'Yiğitlik': yigitlik, 'Çeviklik': ceviklik,
    'Kurnazlık': kurnazlik, 'Dayanıklılık': dayaniklilik, 'Onur': onur,
    'Vahşet': vahset, 'Liderlik': liderlik, 'Sadakat': sadakat,
    'Zalimlik': zalimlik, 'Acımasızlık': acimasizlik, 'Hırs': hirs,
    'Politik': politik, 'İkna': ikna, 'Kaos': kaos, 'Merhamet': merhamet,
  };

  // İç stat adı → Map<String,int> için key
  Map<String, int> get rawStats => {
    'guc': guc, 'yigitlik': yigitlik, 'ceviklik': ceviklik,
    'kurnazlik': kurnazlik, 'dayaniklilik': dayaniklilik, 'onur': onur,
    'vahset': vahset, 'liderlik': liderlik, 'sadakat': sadakat,
    'zalimlik': zalimlik, 'acimasizlik': acimasizlik, 'hirs': hirs,
    'politik': politik, 'ikna': ikna, 'kaos': kaos, 'merhamet': merhamet,
  };

  // En yüksek 2 stat key'ini döndürür
  List<String> get topTwoStatKeys {
    final sorted = rawStats.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.take(2).map((e) => e.key).toList();
  }
}
