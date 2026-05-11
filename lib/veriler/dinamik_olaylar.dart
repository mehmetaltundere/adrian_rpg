import '../motor/dunya_tetikleyicisi.dart';
import '../oyun/oyun_yoneticisi.dart';
import '../modeller/secim.dart';
import '../modeller/olay.dart';
import '../modeller/oyun_bayraklari.dart';
import '../modeller/lord_hanedanligi.dart';

/// Arka plan dünya olaylarından (WorldTrigger) oyuncuya yansıyan reaktif eventler üretir.
class DynamicEventFactory {
  static GameEvent? build(WorldTrigger trigger, GameManager gm) {
    if (gm.flags.phase == GamePhase.prefinale) return null;
    final age = gm.player.age;
    final myLord = gm.flags.chosenLord;

    // Aktif zincir sırasında dinamik olaylar zinciri keser, bastır
    if (gm.flags.activeChain != null) return null;

    final involved = myLord != null &&
        (trigger.primary == myLord || trigger.secondary == myLord);

    switch (trigger.type) {
      case 'war_declared':
        if (!involved) return null;
        return _warDeclared(trigger, age, myLord);
      case 'peace_achieved':
        if (!involved) return null;
        return _peaceAchieved(trigger, age, myLord);
      case 'alliance_formed':
        if (!involved) return null;
        return _allianceFormed(trigger, age, myLord);
      case 'tribute_demanded':
        if (!involved) return null;
        return _tributeDemanded(trigger, age, myLord);
      case 'lord_killed':
        return _lordKilled(trigger, age, myLord);
      case 'lord_at_risk':
        return _lordAtRisk(trigger, age, myLord);
      case 'lord_powerful':
        return _lordPowerful(trigger, age, myLord);
      default:
        return null;
    }
  }

  // ── SAVAŞ İLANI ─────────────────────────────────────────────────────────

  static GameEvent _warDeclared(WorldTrigger t, int age, LordFaction? myLord) {
    final myInvolved = t.primary == myLord || t.secondary == myLord;
    final LordFaction? enemy = myInvolved
        ? (t.secondary == myLord ? t.primary : t.secondary)
        : t.primary;

    return GameEvent(
      id: 'dynamic_war_${t.primary?.name}_${t.secondary?.name}',
      triggerAge: age, baseAge: age,
      title: myInvolved ? 'SAVAŞ ÇAĞRISI' : 'SAVAŞ HABERİ',
      enemyLordForEvent: enemy,
      questionVariations: myInvolved ? [
        '{lord_name} davulları çaldırdı. {enemy_lord_name} ile savaş başladı — senin yerin nerede?',
        'Sancaklar rüzgarda açılıyor. {lord_name} ile {enemy_lord_name} karşı karşıya. Kılıcın bekleniyor.',
        '{enemy_lord_name} sınırları geçti. {lord_name} seni huzuruna çağırdı. Bekleyiş bitti.',
      ] : [
        'Uzaktan davul sesleri. {enemy_lord_name} savaş başlattı. Kıtanın dengesi değişiyor — sen nerede duracaksın?',
        'Kan ve demir kokusu geliyor. {enemy_lord_name} ordularını harekete geçirdi. Bu kargaşada fırsat mı, tehlike mi?',
        'Büyük lordlar çarpışıyor. {enemy_lord_name} sahaya indi. Bu savaşın sana yansıması an meselesi.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Öncü kuvvetlere katıl, savaşın içine dal',
            'Kılıcını kaldır, meydana çık',
            'Savaş alanına koş, kaderini yaz',
          ],
          statEffects: {'guc': 3, 'yigitlik': 2},
          statLabel: 'Güç +3, Yiğitlik +2',
          prestigeEffect: myInvolved ? 8 : 4,
          tensionEffect: 2,
          outcomeText: 'Savaş meydanı hem yıkar hem kurar. Gücün artıyor, ama izler derin kalıyor.',
        ),
        Choice(
          textVariations: [
            'Casuslarını düşman kampına sızdır',
            'İstihbarat topla, zayıf noktayı bul',
            'Perde arkasında oyunu yönet',
          ],
          statEffects: {'kurnazlik': 3, 'politik': 2},
          statLabel: 'Kurnazlık +3, Politik +2',
          prestigeEffect: 3,
          outcomeText: 'Gölgede oynanan satranç. Bilgi güç — ve sen bolca topladın.',
        ),
        Choice(
          textVariations: [
            'Savaşın seyrini izle, güçlü tarafa geç',
            'Tarafsız dur, fırsatı bekle',
            'Ölçüp biç, sonra hamle yap',
          ],
          statEffects: {'hirs': 2, 'kurnazlik': 1},
          statLabel: 'Hırs +2',
          goldEffect: 25,
          tensionEffect: -1,
          outcomeText: 'Savaşlar geçer, akıllılar kalır. Altın ve fırsat — ikisi de cebinde.',
        ),
      ],
    );
  }

  // ── LORD ÖLÜMÜ ───────────────────────────────────────────────────────────

  static GameEvent _lordKilled(WorldTrigger t, int age, LordFaction? myLord) {
    final isMyLord = t.primary == myLord;

    return GameEvent(
      id: 'dynamic_killed_${t.primary?.name}',
      triggerAge: age, baseAge: age,
      title: isMyLord ? 'LORDUN ÖLDÜ' : 'BİR ÇAĞIN SONU',
      enemyLordForEvent: t.primary,
      questionVariations: isMyLord ? [
        '{lord_name} öldü. Hayatın boyunca yemin ettiğin efendinin son nefesi geçip gitti. Ne yaparsın?',
        'Her şey dağıldı. {lord_name}\'nin ölümü bir çağın sonunu getirdi. Kaderine sahip çık.',
        'Yas mı, intikam mı, yeni bir başlangıç mı? {lord_name} artık yok.',
      ] : [
        '{dead_lord_name} düştü. Kıtanın taşları yeniden şekillenecek. Bu boşluğu kim dolduracak?',
        '{dead_lord_name}\'nin son nefesinin yankısı her yerde. Hayatta kalanlar için yeni bir oyun başlıyor.',
        'Büyük adamlar da düşer. {dead_lord_name}\'nin düşüşü sana ne kapıyı açıyor?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Boşluğu doldur — güç vakumuna dal',
            'Mirasın üzerine hak iddia et',
            'Çöken tahtın küllerinden yüksel',
          ],
          statEffects: {'hirs': 3, 'guc': 2},
          statLabel: 'Hırs +3, Güç +2',
          prestigeEffect: 10,
          tensionEffect: 3,
          outcomeText: 'Düşen lordun gölgesinde sen yükseliyorsun. Tehlikeli, ama değer.',
        ),
        Choice(
          textVariations: [
            'Geride kalanları koru, sadakatini kanıtla',
            'Onura ve adalete sahip çık',
            'Yemin ettiğin değerleri tut — yas tut ama ayakta kal',
          ],
          statEffects: {'sadakat': 3, 'onur': 2, 'liderlik': 1},
          statLabel: 'Sadakat +3, Onur +2',
          prestigeEffect: 5,
          outcomeText: 'Sadakat en karanlık günlerde parlar. Adın anılacak.',
        ),
        Choice(
          textVariations: [
            'Sessizce seyret, güçlü tarafı seç',
            'Kimin kazanacağını hesapla, o yana geç',
            'Pragmatik kal, fırsatçı olmaktan çekinme',
          ],
          statEffects: {'kurnazlik': 3, 'politik': 2},
          statLabel: 'Kurnazlık +3',
          goldEffect: 30,
          outcomeText: 'Pragmatizm dünyanın en eski silahı. Altın ve bilgi seninle.',
        ),
      ],
    );
  }

  // ── İTTİFAK KURULUMU ────────────────────────────────────────────────────

  static GameEvent _allianceFormed(WorldTrigger t, int age, LordFaction? myLord) {
    final isMyLordInvolved = t.primary == myLord || t.secondary == myLord;
    final LordFaction? ally    = isMyLordInvolved ? null : t.secondary;
    final LordFaction? enemy   = isMyLordInvolved ? null : t.primary;

    return GameEvent(
      id: 'dynamic_alliance_${t.primary?.name}_${t.secondary?.name}',
      triggerAge: age, baseAge: age,
      title: 'YENİ İTTİFAK',
      allyLordForEvent: ally,
      enemyLordForEvent: enemy,
      questionVariations: isMyLordInvolved ? [
        'Yeni bir ittifak kuruldu. Müttefik güçleniyor. Bu birlik seni nasıl etkiler?',
        'El sıkışmalar tamamlandı. İttifak resmi. Senin rolün ne olacak?',
        'Güç dengesi değişti. İttifak çağrısı kapıya geldi. Ne yaparsın?',
      ] : [
        '{ally_lord_name} ve {enemy_lord_name} el sıkıştı. Bu birlik güç dengesini değiştiriyor. Hamle zamanı.',
        'Beklenmedik ittifak: iki lord birleşti. Artık denge senin lehine mi, değil mi?',
        'İttifak haberi rüzgibi yayıldı. Yeni bir güç bloğu doğdu. Sen neredesin?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Bu ittifaka karşı kendi gücünü göster',
            'Karşı cepheyi örgütle',
            'Dengeyi koru, harekete geç',
          ],
          statEffects: {'liderlik': 3, 'politik': 2},
          statLabel: 'Liderlik +3, Politik +2',
          prestigeEffect: 6,
          outcomeText: 'Siyasi zeka güç gerektirir. Adımların dikkat çekti.',
        ),
        Choice(
          textVariations: [
            'İttifaka dahil olmak için mesaj gönder',
            'Kapıyı çal, bağlılık sun',
            'Ligin içinde ol — dışında değil',
          ],
          statEffects: {'ikna': 3, 'sadakat': 2},
          statLabel: 'İkna +3, Sadakat +2',
          goldEffect: -30,
          prestigeEffect: 5,
          outcomeText: 'Pahalıydı ama kapılar açıldı. İttifaka adım attın.',
        ),
        Choice(
          textVariations: [
            'İttifakın içine ajan yerleştir',
            'Sızarak zayıf noktaları öğren',
            'Dost gözük, casusla çalış',
          ],
          statEffects: {'kurnazlik': 4, 'kaos': 1},
          statLabel: 'Kurnazlık +4',
          outcomeText: 'İki lordun sırları artık senin elinde. Tehlikeli bir koz.',
        ),
      ],
    );
  }

  // ── LORD TEHLİKEDE ──────────────────────────────────────────────────────

  static GameEvent _lordAtRisk(WorldTrigger t, int age, LordFaction? myLord) {
    final isMyLordWeak = t.primary == myLord;

    return GameEvent(
      id: 'dynamic_risk_${t.primary?.name}',
      triggerAge: age, baseAge: age,
      title: isMyLordWeak ? 'LORDUN TEHLİKEDE' : 'SON ÇIRPINIŞ',
      enemyLordForEvent: isMyLordWeak ? t.secondary : t.primary,
      questionVariations: isMyLordWeak ? [
        '{lord_name} kıskaca girdi. Orduları eridi. Bu an belirleyici — sadakatin nerede?',
        'Kötü haberler art arda. {lord_name}\'in gücü tükeniyor. Sana ihtiyaç var.',
        'Duvarlar sarsılıyor. {lord_name} zor günler geçiriyor. Ne yaparsın?',
      ] : [
        '{enemy_lord_name} son nefesinde. Bu an dönüm noktası — ne kadar acımasızsın?',
        'Düşen bir lordun çırpınışını izliyorsun. Bu fırsatı değerlendirir misin?',
        'Güç boşluğu kapıda. {enemy_lord_name} artık tehdit değil. Hamle zamanı.',
      ],
      choices: [
        Choice(
          textVariations: isMyLordWeak
              ? ['Takviye kuvvet gönder, lordunu kurtar', 'Her şeyi bırak, savaşa koş', 'Canını riske at, yanında dur']
              : ['Üzerine sal, işini bitir', 'Düşen yıldızı tamamen erit', 'Nihai darbeyi vur'],
          statEffects: isMyLordWeak
              ? {'sadakat': 3, 'yigitlik': 2}
              : {'vahset': 3, 'guc': 2},
          statLabel: isMyLordWeak ? 'Sadakat +3, Yiğitlik +2' : 'Vahşet +3, Güç +2',
          prestigeEffect: 8,
          tensionEffect: isMyLordWeak ? 0 : 3,
          outcomeText: isMyLordWeak
              ? 'Sadakat kanla yazılır. Lordun seninle — ve sen onunla.'
              : 'Acımasızlığın bir efsaneye dönüştü. Düşmanlar titreyecek.',
        ),
        Choice(
          textVariations: [
            'Diplomatik çözüm bul, ateşkes ayarla',
            'Barış masasına getir, kan durdurul',
            'İnisiyatifi al, müzakere et',
          ],
          statEffects: {'liderlik': 2, 'ikna': 3},
          statLabel: 'Liderlik +2, İkna +3',
          prestigeEffect: 5,
          outcomeText: 'Savaşı bitmeden durdurma sanatı: bunu az kişi becerir. Sen becerdin.',
        ),
        Choice(
          textVariations: [
            'Seyirci kal, ikisini de yıprat',
            'Güçlü çık — ikisi de zayıflasın',
            'Sabret, sonra hasat yap',
          ],
          statEffects: {'kurnazlik': 3, 'hirs': 2},
          statLabel: 'Kurnazlık +3, Hırs +2',
          goldEffect: 20,
          outcomeText: 'Sabır altın. İkisi de yıprandı, sen dinç çıktın.',
        ),
      ],
    );
  }

  // ── BARIŞ SAĞLANDI ──────────────────────────────────────────────────────

  static GameEvent _peaceAchieved(WorldTrigger t, int age, LordFaction? myLord) {
    final myInvolved = t.primary == myLord || t.secondary == myLord;

    return GameEvent(
      id: 'dynamic_peace_${t.primary?.name}_${t.secondary?.name}',
      triggerAge: age, baseAge: age,
      title: myInvolved ? 'BARIŞIN BEDELI' : 'BARIŞIN YANKISI',
      questionVariations: myInvolved ? [
        'Savaş sona erdi. {lord_name} ile {enemy_lord_name} masaya oturdu. Barış anlaşması imzalanıyor — senin rolün ne olacak?',
        'Çarpışmalar durdu. Kan dökmek bitti. Ama barış bedelsiz gelmedi — {lord_name} bir şeyler vermek zorunda. Sen bu süreçte neredesin?',
      ] : [
        '{enemy_lord_name} ile {lord_name} arasında barış imzalandı. Denge yeniden kuruldu — bu sana ne ifade ediyor?',
        'Savaş tamburları sustu. İki rakip lord el sıkıştı. Kıtada yeni bir denge var. Sen bu dengede nerede duruyorsun?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Barış sürecine aktif kat — arabulucu ol',
            'Müzakerelerin içinde yer al, söz hakkı kazan',
          ],
          statEffects: {'politik': 2, 'ikna': 2},
          statLabel: 'Diplomat',
          prestigeEffect: 15,
          outcomeText: 'Barış masasında söz sahibi oldun. İki lord sana borçlu — bu nadir bir konum.',
        ),
        Choice(
          textVariations: [
            'Barış zamanını güçlenmek için kullan',
            'Savaş bitti, hazırlık başladı',
          ],
          statEffects: {'dayaniklilik': 2, 'liderlik': 1},
          statLabel: 'Stratejik Hazırlık',
          goldEffect: 300,
          outcomeText: 'Diğerleri kutlarken sen çalıştın. Bir sonraki fırtınaya hazırsın.',
        ),
        Choice(
          textVariations: [
            'Barış gerçek mi? Sahte barışın peşine düş',
            'Görünen barışın altındaki gerçeği araştır',
          ],
          statEffects: {'kurnazlik': 3},
          statLabel: 'Şüpheci',
          outcomeText: 'Haklıydın. Barış bir nefes alma oyunuydu. Bunu bilen az kişi var — sen onlardansın.',
        ),
      ],
    );
  }

  // ── HARAÇ TALEBİ ─────────────────────────────────────────────────────────

  static GameEvent _tributeDemanded(WorldTrigger t, int age, LordFaction? myLord) {
    final myLordIsVictim  = t.secondary == myLord;
    final myLordIsAggress = t.primary  == myLord;

    return GameEvent(
      id: 'dynamic_tribute_${t.primary?.name}_${t.secondary?.name}',
      triggerAge: age, baseAge: age,
      title: myLordIsVictim ? 'HARAÇ YÜKÜ'
           : myLordIsAggress ? 'HARAÇ ZAFERİ'
           : 'HARAÇ DEDİKODUSU',
      questionVariations: myLordIsVictim ? [
        '{enemy_lord_name} {lord_name}\'e haraç bağladı. Lordunun hazinesi boşalıyor. Bu yükü hafifletmek için ne yapabilirsin?',
        'Haraç haberi kasabaya ulaştı. {lord_name}\'nin onuru zedelendi. Sen ne yapıyorsun?',
      ] : myLordIsAggress ? [
        '{lord_name} rakibini haraca bağladı. Hazine doluyor. Bu gücü nasıl değerlendiriyorsun?',
        'Haraç talebi kabul edildi. {lord_name} daha güçlü, rakibi daha zayıf. Fırsat anı.',
      ] : [
        '{enemy_lord_name} başka bir lordu haraca bağladı. Kıtada güç dengesi değişiyor. Bu seni nasıl etkiler?',
        'Haraç haberi geliyor. Zayıf, güçlünün önünde diz çöktü. Bu tablo sana ne söylüyor?',
      ],
      choices: [
        Choice(
          textVariations: [
            myLordIsVictim ? 'Haracı karşılamak için kaynak bul' : 'Bu avantajı kullan',
            myLordIsVictim ? 'Yükü paylaş, çözüm üret' : 'Zaferi pekiştir',
          ],
          statEffects: myLordIsVictim
              ? {'liderlik': 2, 'sadakat': 1}
              : {'hirs': 2, 'liderlik': 1},
          statLabel: myLordIsVictim ? 'Sadık Çözüm' : 'Güç Kullanımı',
          prestigeEffect: myLordIsVictim ? 10 : 15,
          goldEffect: myLordIsVictim ? -200 : 400,
          outcomeText: myLordIsVictim
              ? 'Yükü omuzladın. {lord_name} bunu unutmayacak.'
              : 'Haraç altını doluyor. Güç gerçek — ve seninle.',
        ),
        Choice(
          textVariations: [
            'Durumu fırsata çevir — karşı tarafla iletişim kur',
            'Taraflar arasında aracı ol',
          ],
          statEffects: {'kurnazlik': 2, 'politik': 2},
          statLabel: 'Fırsatçı',
          goldEffect: 200,
          outcomeText: 'İki taraf arasında kayıkçı oldun. Her ikisinden de kazandın.',
        ),
        Choice(
          textVariations: [
            'Mesafeli dur, zamanı bekle',
            'Bu oyuna karışma',
          ],
          statEffects: {'dayaniklilik': 1},
          statLabel: 'Sabırlı',
          outcomeText: 'Gözlemledin. Notunu aldın. Zamanı gelince bu bilgi işe yarayacak.',
        ),
      ],
    );
  }

  // ── GÜÇLÜ LORD ───────────────────────────────────────────────────────────

  static GameEvent _lordPowerful(WorldTrigger t, int age, LordFaction? myLord) {
    final isMyLord = t.primary == myLord;

    return GameEvent(
      id: 'dynamic_powerful_${t.primary?.name}',
      triggerAge: age, baseAge: age,
      title: isMyLord ? 'ZİRVENİN GÖLGESİ' : 'YENİ BİR DEV',
      questionVariations: isMyLord ? [
        '{lord_name} kıtanın tartışmasız en güçlü lordu hâline geldi. Bu güç sana da yansıyor — ama tehlike de büyüdü. Ne yapıyorsun?',
        'Kıta {lord_name}\'nin yükselişine tanıklık ediyor. Sen bu güç dalgasında neredesin?',
      ] : [
        '{enemy_lord_name} kontrolden çıkıyor. Ordular büyüdü, topraklar genişledi. Kıtanın korkusu bu isim. Ne yapacaksın?',
        '{enemy_lord_name} artık tek başına kıtaya hükmediyor. Diğer lordlar tedirgin. Sen de mi?',
      ],
      choices: [
        Choice(
          textVariations: [
            isMyLord ? 'Bu gücü kullan — hak ettiğini al' : 'İttifak kur — güçlüyle yan yana dur',
            isMyLord ? 'Zirveye çık, fırsatı değerlendir' : 'Güçlünün yanında ol',
          ],
          statEffects: isMyLord
              ? {'hirs': 3, 'liderlik': 2}
              : {'sadakat': 2, 'liderlik': 1},
          statLabel: isMyLord ? 'Hırs +3' : 'İttifak',
          prestigeEffect: 20,
          outcomeText: isMyLord
              ? 'Güç dorukta. Adın her yerden duyuluyor.'
              : '{enemy_lord_name}\'in gölgesinde bir yer buldun. Güvenli ama bağımlı.',
        ),
        Choice(
          textVariations: [
            isMyLord ? 'Zaferi içselleştir, alçakgönüllü kal' : 'Koalisyon kur — birlikte durabilirsiniz',
            isMyLord ? 'Güç gösterisi değil, bilgelik zamanı' : 'Rakipler birleşsin',
          ],
          statEffects: isMyLord
              ? {'onur': 2, 'liderlik': 2}
              : {'politik': 2, 'ikna': 2},
          statLabel: isMyLord ? 'Bilge Lider' : 'Koalisyon',
          prestigeEffect: 10,
          outcomeText: isMyLord
              ? 'Zafer baş döndürmez seni. Bu olgunluk sana uzun vadede güç verir.'
              : 'Koalisyon toplandı. {enemy_lord_name} bile dikkatini sana çevirdi.',
        ),
        Choice(
          textVariations: [
            isMyLord ? 'Tetikte kal — bu güç hedef de çizer' : 'Uzak dur, kendi yolunda git',
            isMyLord ? 'Koruyucu önlemler al' : 'Bu savaş senin savaşın değil',
          ],
          statEffects: {'dayaniklilik': 1, 'kurnazlik': 1},
          statLabel: 'Temkinli',
          outcomeText: 'Temkinli kaldın. Fırtına geçince hâlâ ayaktasın.',
        ),
      ],
    );
  }
}
