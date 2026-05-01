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
}
