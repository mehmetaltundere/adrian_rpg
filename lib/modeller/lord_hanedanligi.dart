import 'dart:ui';

/// [LordFaction] enum'u oyundaki 7 ana lordu ve hanedanlığı temsil eder.
/// Extension (LordFactionX) sayesinde bu lordların mottoları, hikayeleri (lore), 
/// renkleri, komşuları ve ölümlerindeki özel metinler gibi tüm statik veriler 
/// nesne yönelimli programlama (OOP) mantığıyla tek bir merkezden yönetilir.
enum LordFaction {
  musakkaan,
  kizilSafakUgur,
  demirYurekOsmaniye,
  gonulcelenAhmet,
  deliMehmet,
  yigitKralKatili,
  kankusturanEmir,
}

extension LordFactionX on LordFaction {
  String get displayName {
    switch (this) {
      case LordFaction.musakkaan:            return 'Musakkaan';
      case LordFaction.kizilSafakUgur:       return 'Kızıl Şafak Uğur';
      case LordFaction.demirYurekOsmaniye:   return 'Demir Yürek Osmaniye';
      case LordFaction.gonulcelenAhmet:      return 'Gönülçelen Ahmet';
      case LordFaction.deliMehmet:           return 'Deli Mehmet';
      case LordFaction.yigitKralKatili:      return 'Yiğit Kral Katili';
      case LordFaction.kankusturanEmir:      return 'Kankusturan Emir';
    }
  }

  String get motto {
    switch (this) {
      case LordFaction.musakkaan:            return '"Başarımız İştahımızdan."';
      case LordFaction.kizilSafakUgur:       return '"Hep Beraber Tek Ruh."';
      case LordFaction.demirYurekOsmaniye:   return '"Kanımızla ve Çeliğimizle Buradayız."';
      case LordFaction.gonulcelenAhmet:      return '"Kaleler kılıçla, gönüller bakışlarla düşer."';
      case LordFaction.deliMehmet:           return '"Tek Deli, Bin Ölü."';
      case LordFaction.yigitKralKatili:      return '"Güçlü Olan Hak Eder."';
      case LordFaction.kankusturanEmir:      return '"Merhamet, Zayıfların Bahanesidir."';
    }
  }

  String get description {
    switch (this) {
      case LordFaction.musakkaan:
        return 'Kuzey\'in dondurucu rüzgarlarında şekillendin. Savaş tamtamları senin kalbine vurur, ganimet seni besler. Güç ve vahşet senin kutsal kitabın.';
      case LordFaction.kizilSafakUgur:
        return 'Binlerce asker tek bir nefes gibi seninle nefes alır. Hep beraber, tek ruh. Liderlik ve sadakat seni bu diyarın en korkulan komutanı yapacak.';
      case LordFaction.demirYurekOsmaniye:
        return 'Dağ geçitlerinde çelik gibi dikiliyorsun. Yağmur, ok, kılıç... hiçbiri seni yerinden edemez. Dayanıklılık ve onur senin en güçlü silahın.';
      case LordFaction.gonulcelenAhmet:
        return 'Kılıç değil kelime kullanırsın; kelimeler değil gülümseme. Savaşlar daha başlamadan biter. Politik zeka ve ikna seni tahta en çok yaklaştıran yoldur.';
      case LordFaction.deliMehmet:
        return 'Öngörülemezsin, hesaplanamassın. Kuralları yok sayarsın, kaosu yaratırsın. Yiğitliğin ve kargaşan düşman saflarını dağıtmaya yeter.';
      case LordFaction.yigitKralKatili:
        return 'Gölgede hareket edersin, ışıkta konuşursun. Entrika ve ihanet senin sanatın. Liderlik ve zalimlik seni zirveye götürecek olan iki kanattır.';
      case LordFaction.kankusturanEmir:
        return 'Siyah sancağın ufukta belirdiğinde düşman ordusunun içinde bir şey kırılır. Acımasızlık ve hırs senin kanında; merhamet bilmezsin, ihtiyaç da duymazsın.';
    }
  }

  // Coğrafi komşular (savaş sadece komşular arası)
  Set<LordFaction> get neighbors {
    switch (this) {
      case LordFaction.yigitKralKatili:    return {LordFaction.musakkaan, LordFaction.kankusturanEmir, LordFaction.deliMehmet};
      case LordFaction.musakkaan:          return {LordFaction.yigitKralKatili, LordFaction.kankusturanEmir, LordFaction.gonulcelenAhmet};
      case LordFaction.kankusturanEmir:    return {LordFaction.musakkaan, LordFaction.yigitKralKatili, LordFaction.deliMehmet, LordFaction.demirYurekOsmaniye, LordFaction.gonulcelenAhmet};
      case LordFaction.gonulcelenAhmet:    return {LordFaction.musakkaan, LordFaction.kankusturanEmir, LordFaction.demirYurekOsmaniye};
      case LordFaction.deliMehmet:         return {LordFaction.yigitKralKatili, LordFaction.kankusturanEmir, LordFaction.demirYurekOsmaniye, LordFaction.kizilSafakUgur};
      case LordFaction.kizilSafakUgur:     return {LordFaction.deliMehmet, LordFaction.demirYurekOsmaniye};
      case LordFaction.demirYurekOsmaniye: return {LordFaction.gonulcelenAhmet, LordFaction.kankusturanEmir, LordFaction.deliMehmet, LordFaction.kizilSafakUgur};
    }
  }

  // Hangi stat'larla eşleşiyor
  Set<String> get matchStats {
    switch (this) {
      case LordFaction.musakkaan:            return {'guc', 'vahset'};
      case LordFaction.kizilSafakUgur:       return {'liderlik', 'sadakat'};
      case LordFaction.demirYurekOsmaniye:   return {'dayaniklilik', 'onur'};
      case LordFaction.gonulcelenAhmet:      return {'politik', 'ikna', 'kurnazlik'};
      case LordFaction.deliMehmet:           return {'yigitlik', 'kaos'};
      case LordFaction.yigitKralKatili:      return {'liderlik', 'zalimlik'};
      case LordFaction.kankusturanEmir:      return {'acimasizlik', 'hirs'};
    }
  }

  // Finaldeki elçi konuşması — hangi stat sebebiyle geldiği söylenir
  String emissarySpeech(String reason) {
    switch (this) {
      case LordFaction.musakkaan:
        return 'Kuzey\'den bir haberci geldi, ağır adımlarla. "Musakkaan Lordu arenadaki o vahşi gücünü gördü. Bize kılıç lazım değil, kasırga lazım. Sen o kasırgasın. Gel, $reason\'ını Kuzey\'in hizmetine sun!"';
      case LordFaction.kizilSafakUgur:
        return 'Kızıl zırhlar içinde, dik duruşlu bir subay asker selamı verdi. "Uğur Lordumuz, arenadaki insanları nasıl peşinden sürüklediğini izledi. $reason\'ın seni burada bekliyordu. Doğunun sarsılmaz kılıcı ol!"';
      case LordFaction.demirYurekOsmaniye:
        return 'Dağ taşı gibi bir adam öne çıktı. "Osmaniye Lordu, $reason\'ına sahip erkekleri tanır. Savaşta çekilmeyeni, yıkılmayı reddedenι arar. Sen o adamsın. Dağlarımıza katıl."';
      case LordFaction.gonulcelenAhmet:
        return 'İpek cüppeli, gülen gözlü bir adam yaklaştı. "Gönülçelen Ahmet\'in kulağına senin $reason\'ın ulaştı. Kılıçtan değil kelimeden anlayan bir adam... bize tam da bu lazım. Gel, birlikte kıtayı kelimelerle fethedelim."';
      case LordFaction.deliMehmet:
        return 'Çadırın kapısı tekmeyle açıldı. Boyalı yüzlü adam güldü. "Hahahaha! $reason! Arenada senin gözlerindeki o ateşi gördüm! Disiplinmiş, darbeymiş hepsi palavralar! Deli Mehmet seni çağırıyor! Gel, kıtayı ateşe verelim!"';
      case LordFaction.yigitKralKatili:
        return 'Eski kraliyet arması kazınmış bir general yaklaştı. "Kızıl Şafak sana onurdan bahsediyor... zırvalık! $reason\'ın var, ama bunun ötesinde irade var sende. Yiğit Lordumuza katıl, bu kıtadan zayıfların kökünü kazıyalım."';
      case LordFaction.kankusturanEmir:
        return 'Siyah zırhlı bir adam sessizce öne çıktı. Konuşmadan baktı. Sonra tek kelime söyledi. "$reason. Emir bunu biliyor. Siyah sancak altında yer var sana. Gel."';
    }
  }

  String get deathFlavor {
    switch (this) {
      case LordFaction.musakkaan:            return 'Vahşi bir kış ayininde kurtlara yem edildin.';
      case LordFaction.kizilSafakUgur:       return 'Şafak vakti, güneşin ilk ışıkları altında çarmıha gerilerek ölüme terk edildin.';
      case LordFaction.demirYurekOsmaniye:   return 'Dağ geçidinde bir kayaya zincirlendin ve üzerine kızgın çelik dökülerek heykelin yapıldı.';
      case LordFaction.gonulcelenAhmet:      return 'Ziyafet masasında, tatlı şarabına karıştırılan ipek kadar pürüzsüz bir zehirle son nefesini verdin.';
      case LordFaction.deliMehmet:           return 'Dev bir sapanla kale surlarından boşluğa fırlatıldın. Kahkahası hâlâ kulaklarında...';
      case LordFaction.yigitKralKatili:      return 'Meydandaki giyotinde, halkın sessiz bakışları altında kellen gövden ayrıldı.';
      case LordFaction.kankusturanEmir:      return 'Şehrin en yüksek kulesinin önünde bir kazığa oturtuldun ve günlerce kan kusarak can verdin.';
    }
  }

  String get personalityPrefix {
    switch (this) {
      case LordFaction.musakkaan:            return 'Vahşi bir hırıltıyla;';
      case LordFaction.kizilSafakUgur:       return 'Kutsal bir ciddiyetle;';
      case LordFaction.demirYurekOsmaniye:   return 'Çelik gibi sert bir sesle;';
      case LordFaction.gonulcelenAhmet:      return 'Yüzünde sahte bir tebessümle;';
      case LordFaction.deliMehmet:           return 'Anlamsız bir kahkaha atarak;';
      case LordFaction.yigitKralKatili:      return 'Sinsi bir fısıltıyla;';
      case LordFaction.kankusturanEmir:      return 'Ölümcül bir sessizliğin ardından;';
    }
  }

  String get imagePath {
    switch (this) {
      case LordFaction.musakkaan:            return 'assets/images/lords/musakkaan.png';
      case LordFaction.kizilSafakUgur:       return 'assets/images/lords/kizil_safak_ugur.png';
      case LordFaction.demirYurekOsmaniye:   return 'assets/images/lords/demir_yurek_osmaniye.jpg';
      case LordFaction.gonulcelenAhmet:      return 'assets/images/lords/gonulcelen_ahmet.png';
      case LordFaction.deliMehmet:           return 'assets/images/lords/deli_mehmet.png';
      case LordFaction.yigitKralKatili:      return 'assets/images/lords/yigit_kral_katili.png';
      case LordFaction.kankusturanEmir:      return 'assets/images/lords/kankusturan_emir.jpg';
    }
  }

  String get logoPath {
    switch (this) {
      case LordFaction.musakkaan:            return 'assets/images/logos/musakkaan.png';
      case LordFaction.kizilSafakUgur:       return 'assets/images/logos/kizil_safak_ugur.png';
      case LordFaction.demirYurekOsmaniye:   return 'assets/images/logos/demir_yurek_osmaniye.png';
      case LordFaction.gonulcelenAhmet:      return 'assets/images/logos/gonulcelen_ahmet.png';
      case LordFaction.deliMehmet:           return 'assets/images/logos/deli_mehmet.png';
      case LordFaction.yigitKralKatili:      return 'assets/images/logos/yigit_kral_katili.png';
      case LordFaction.kankusturanEmir:      return 'assets/images/logos/kankusturan_emir.png';
    }
  }

  Color get themeColor {
    switch (this) {
      case LordFaction.musakkaan:            return const Color(0xFFBDC3C7); // Gümüş
      case LordFaction.kizilSafakUgur:       return const Color(0xFFD35400); // Şafak Turuncusu
      case LordFaction.demirYurekOsmaniye:   return const Color(0xFF515A5A); // Çelik Grisi
      case LordFaction.gonulcelenAhmet:      return const Color(0xFF1A5276); // Derin Deniz Mavisi
      case LordFaction.deliMehmet:           return const Color(0xFFE5E8E8); // Kemik Beyazı
      case LordFaction.yigitKralKatili:      return const Color(0xFF1B2631); // Obsidyen Siyahı
      case LordFaction.kankusturanEmir:      return const Color(0xFF922B21); // Balta Kırmızısı
    }
  }

  Color get toprakRengi {
    switch (this) {
      case LordFaction.musakkaan:            return const Color(0xFF145A32); // Ladin Yeşili
      case LordFaction.kizilSafakUgur:       return const Color(0xFFF4D03F); // Kumlu Toprak
      case LordFaction.demirYurekOsmaniye:   return const Color(0xFF7B241C); // Maden Kırmızısı
      case LordFaction.gonulcelenAhmet:      return const Color(0xFF229954); // Liman Yeşili
      case LordFaction.deliMehmet:           return const Color(0xFFD4AC0D); // Ekin Sarısı
      case LordFaction.yigitKralKatili:      return const Color(0xFF9A7D0A); // Antik Altın
      case LordFaction.kankusturanEmir:      return const Color(0xFF5D4037); // Yanık Kahve
    }
  }

  String get shortName {
    switch (this) {
      case LordFaction.musakkaan:            return 'Musakkaan';
      case LordFaction.kizilSafakUgur:       return 'Kızıl Şafak';
      case LordFaction.demirYurekOsmaniye:   return 'Osmaniye';
      case LordFaction.gonulcelenAhmet:      return 'Ahmet';
      case LordFaction.deliMehmet:           return 'Deli Mehmet';
      case LordFaction.yigitKralKatili:      return 'Yiğit';
      case LordFaction.kankusturanEmir:      return 'Emir';
    }
  }

  String get bolgeAdi {
    switch (this) {
      case LordFaction.musakkaan:            return 'Kuzey Kalesi';
      case LordFaction.kizilSafakUgur:       return 'Doğu Bozkırları';
      case LordFaction.demirYurekOsmaniye:   return 'Demir Yürek Geçitleri';
      case LordFaction.gonulcelenAhmet:      return 'Batı Limanları';
      case LordFaction.deliMehmet:           return 'Düz Ovalar';
      case LordFaction.yigitKralKatili:      return 'Eski İmparatorluk Harabeleri';
      case LordFaction.kankusturanEmir:      return 'Çorak Topraklar';
    }
  }

  // Krallık/Devlet adı (savaş haberlerinde, UI'da kullanılır)
  String get kingdomTitle {
    switch (this) {
      case LordFaction.musakkaan:            return 'Kuzey Yaban Krallığı';
      case LordFaction.kizilSafakUgur:       return 'Doğu Şafak Kağanlığı';
      case LordFaction.demirYurekOsmaniye:   return 'Güney Geçitler Lordluğu';
      case LordFaction.gonulcelenAhmet:      return 'Batı Kıyıları Prensliği';
      case LordFaction.deliMehmet:           return 'Düzova Bozkır Hanlığı';
      case LordFaction.yigitKralKatili:      return 'Adrian Yüksek Krallığı';
      case LordFaction.kankusturanEmir:      return 'Azap Toprakları Emirliği';
    }
  }

  String get hanedanlik {
    switch (this) {
      case LordFaction.musakkaan:            return 'Karakurt Hanedanlığı';
      case LordFaction.kizilSafakUgur:       return 'Şafak Hanedanlığı';
      case LordFaction.demirYurekOsmaniye:   return 'Akeren Hanedanlığı';
      case LordFaction.gonulcelenAhmet:      return 'Çakazade Hanedanlığı';
      case LordFaction.deliMehmet:           return 'Delilata Hanedanlığı';
      case LordFaction.yigitKralKatili:      return 'Karasancak Hanedanlığı';
      case LordFaction.kankusturanEmir:      return 'Özkıyım Hanedanlığı';
    }
  }

  // Her krallık için kısa lore hikayesi (Hanedanlar ekranı tap paneli)
  String get loreStory {
    switch (this) {
      case LordFaction.musakkaan:
        return 'Kuzey\'in buz gibi rüzgarları bu toprakları şekillendirdi. Karakurt Hanedanlığı, Adrian Kıtası\'nın hafızasına kılıçla kazınmıştır. Buradaki savaşçılar acıyı unutmayı değil, acıyı aşmayı öğrenir — güçlülerin yurdunda zayıflara yer yoktur.';
      case LordFaction.kizilSafakUgur:
        return 'Doğunun ilk ışığında binlerce asker tek nefes olur. Şafak Hanedanlığı\'nın sancağı yükseldiğinde, sadakat bir inanç hâline gelir. Bu kağanlıkta kimse yalnız savaşmaz — ya hepsi kazanır, ya hepsi düşer.';
      case LordFaction.demirYurekOsmaniye:
        return 'Dağ geçitlerini yüzyıllarca koruyan Akeren Hanedanlığı, esnekliği değil sertliği seçmiştir. Lordluğun her taşı bir savaşçının alın teriyle yoğrulmuştur. Buradan geçmek isteyenlerin önce bu geçitleri fethetmesi gerekir.';
      case LordFaction.gonulcelenAhmet:
        return 'Liman şehirlerinde kelimelerin kılıçlardan daha keskin olduğunu öğrenirsiniz. Çakazade Hanedanlığı, ticaret ve diplomasiyi savaş sanatının üstünde tutar. Burada en büyük zafer bir düşmanı öldürmek değil, onu dost yapmaktır.';
      case LordFaction.deliMehmet:
        return 'Düzova\'nın sonsuz bozkırında kurallara yer yoktur. Delilata Hanedanlığı\'nın savaşçıları öngörülemezliği en büyük silah olarak kullanır. Hesap kitap yapamazsınız — karşınızda sadece bir kasırga hissedersiniz.';
      case LordFaction.yigitKralKatili:
        return 'Bu topraklar bir zamanlar büyük bir imparatorluğun merkeziydi. Karasancak Hanedanlığı o mirası sahiplenerek zalimlikle gücü birleştirdi. Adrian Yüksek Krallığı\'nda taht hak edilmez — ele geçirilir.';
      case LordFaction.kankusturanEmir:
        return 'Çorak topraklarda hayatta kalmak zaten bir başarıdır. Özkıyım Hanedanlığı bu acımasızlığı bir kültüre dönüştürdü. Emirliğin siyah sancağı ufukta belirdiğinde düşman saflarında bir şey kırılır — umut.';
    }
  }

  List<String> get kisiselOzellikler {
    switch (this) {
      case LordFaction.musakkaan:            return ['Vahşi', 'Güçlü', 'Kuzey Savaşçısı'];
      case LordFaction.kizilSafakUgur:       return ['Lider', 'Sadık', 'Disiplinli'];
      case LordFaction.demirYurekOsmaniye:   return ['Dayanıklı', 'Onurlu', 'Çelik İradeli'];
      case LordFaction.gonulcelenAhmet:      return ['Politik', 'İkna Ustası', 'Kurnaz'];
      case LordFaction.deliMehmet:           return ['Öngörülemez', 'Yiğit', 'Kaotik'];
      case LordFaction.yigitKralKatili:      return ['Sinsi', 'Zalim', 'Entrikacı'];
      case LordFaction.kankusturanEmir:      return ['Acımasız', 'Hırslı', 'Karanlık'];
    }
  }
}
