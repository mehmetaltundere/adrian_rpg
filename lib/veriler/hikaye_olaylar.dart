import '../modeller/olay.dart';
import '../modeller/secim.dart';
import '../modeller/oyun_bayraklari.dart';
import '../modeller/lord_hanedanligi.dart';
import '../modeller/dunya_kosulu.dart';

List<GameEvent> buildHikayeEvents() {
  return [
    // FAZ 4 (50+ Yaş) - Efsanenin Sonu (GAME OVER EVENTLERİ)
    // =========================================================================
    // =========================================================================
    // FAZ 4 (50+ Yaş) - EFSANE HİKAYELERİ (scenarios_50plus.md)
    // =========================================================================

    // --- HİKAYE 2: SON KIŞ (Kıtlık ve İsyan) ---
    GameEvent(
      id: 'p4_h2_baslangic',
      title: 'Son Kış',
      minAge: 55,
      triggerAge: 58,
      baseAge: 55,
      phaseOnly: GamePhase.phase3,
      priority: 500,
      chainGroup: 'h2_son_kis',
      questionVariations: [
        'Hayatının en sert kışı. Göğsündeki yara sızlıyor, öksürünce mendile kan bulaşıyor. Birkaç aylık ömrün kaldı. Tam bu sırada "Yeni Nesil" lordlar kaleyi kuşattı. "İhtiyarın devri bitti!"',
        'Kar yağıyor, ateş sönüyor. Hekim "Bu kışı atlatmak zor" dedi dün gece. Bu sabah kale duvarlarında genç lordların bayrakları belirdi. Ölüm mi önce gelecek, yoksa onlar mı?',
      ],
      choices: [
        Choice(
          textVariations: ['Zırhını kuşan ve son kez sefere çık!'],
          statEffects: {},
          statLabel: 'Son Sefer',
          setsFlag: 'chain_h2_son_kis',
          setsFlag2: 'son_sefer',
          outcomeText: 'Kemiklerin sızlıyor, nefes güç geliyor. Ama zırhı kuşandığında askerler donup kaldı. Sonra bağırdılar. "Komutan çıktı!" Belki son sefer. Ama o sese değdi.',
        ),
        Choice(
          textVariations: ['Varisini çağır ve tahtı devret'],
          statEffects: {},
          statLabel: 'Taht Devri',
          setsFlag: 'chain_h2_son_kis',
          setsFlag2: 'tahti_devret',
          outcomeText: 'Varis odaya girdiğinde yüzünde hem korku hem heyecan vardı. Tacı uzattın. "Artık senin" dedin. Eller titredi ama tuttu. Bu seçim her şeyi değiştirecek.',
        ),
        Choice(
          textVariations: ['Kan büyücülerine danış, ölümü reddet'],
          statEffects: {},
          statLabel: 'Kara Büyü',
          setsFlag: 'chain_h2_son_kis',
          setsFlag2: 'kara_buyu',
          outcomeText: 'Büyücü gözlerini kıstı. "Ölümü erteleyebilirim. Ama bedeli var." dedi. Ne gibi bir bedel — henüz bilmiyorsun. Ama kabul ettin.',
        ),
      ],
    ),

    // --- HİKAYE 3: SON VASİYET (Aile ve Miras) ---
    GameEvent(
      id: 'p4_h3_baslangic',
      title: 'Son Vasiyet',
      minAge: 58,
      triggerAge: 60,
      baseAge: 58,
      phaseOnly: GamePhase.phase3,
      priority: 500,
      chainGroup: 'h3_son_vasiyet',
      questionVariations: [
        'Kışın ortası. Büyük Konsey salonundasın. Yaşlandın ve hastasın. Önündeki masada mühürlü vasiyetnamen duruyor. Bu mirası kime bırakacaksın?',
        'Uyuyamazsın. Gözlerini kapatınca bıraktıklarını sayıyorsun: topraklar, altınlar, kanın. Hepsini bırakmak zorundasın. Sabah noterin kapısında. Bu kararı vermeden gidemezsin.',
      ],
      choices: [
        Choice(
          textVariations: ['En güçlü ve acımasız çocuğunu seç'],
          statEffects: {},
          statLabel: 'Güç Varisi',
          setsFlag: 'chain_h3_son_vasiyet',
          setsFlag2: 'guc_varisi',
          outcomeText: 'Mühürü bastın. Diğer çocukların gözleri dondu. Seçtiğin varis masadan kalktı, seninle göz göze geldi. Anlaştınız — kelime gerekmedi.',
        ),
        Choice(
          textVariations: ['Krallığı üçe böl ve paylaştır'],
          statEffects: {},
          statLabel: 'Bölünmüş Krallık',
          setsFlag: 'chain_h3_son_vasiyet',
          setsFlag2: 'bolunmus_krallik',
          outcomeText: 'Haritayı üçe çizdin. Çocuklar baktı. Kimse itiraz etmedi — ama bakışlarında yarın başlayacak savaşı gördün.',
        ),
        Choice(
          textVariations: ["Kuzeydeki sürgün piçine bırak"],
          statEffects: {},
          statLabel: 'Sürgün Varis',
          setsFlag: 'chain_h3_son_vasiyet',
          setsFlag2: 'surgun_varis',
          outcomeText: 'Salon buz kesti. Kimse konuşamadı. Habercini kuzeye yolladın. O çocuk ne zaman gelir, ne yapar — bilmiyorsun. Ama bu kararı verdin.',
        ),
      ],
    ),

    // --- HİKAYE 4: ZEHİRLİ JÜBİLE (Suikast) ---
    GameEvent(
      id: 'p4_h4_baslangic',
      title: 'Zehirli Jübile',
      minAge: 62,
      triggerAge: 65,
      baseAge: 62,
      phaseOnly: GamePhase.phase3,
      priority: 500,
      chainGroup: 'h4_jubile',
      questionVariations: [
        '40 yıllık zaferlerinin şöleni. Kral, lordlar, tüccarlar masada. Kadehin kalktığında midene alev gibi acı saplanıyor. Zehir! Salon kapıları dışarıdan kilitleniyor: "Devrin bitti ihtiyar."',
        'Şölen masasında gülüşler var, ama yanlış bir şey var. Kadehi içtiğinde gırtlağın yandı. Çevrendeki yüzlere baktın — bazıları bekliyordu. Kapılar kapandı. Bu bir kutlama değil.',
      ],
      choices: [
        Choice(
          textVariations: ['Masayı devir ve katliam başlat'],
          statEffects: {},
          statLabel: 'Kanlı Çıkış',
          setsFlag: 'chain_h4_jubile',
          setsFlag2: 'kilitli_odada_katliam',
          outcomeText: 'Masa devrildi. Kadehler kırıldı. Elli yıllık ellerin hâlâ kılıç tutuyor. Salon kana bulandı. Yaşıyorsun — ama bunun adı ne?',
        ),
        Choice(
          textVariations: ['Kadehi sonuna kadar iç ve lanet oku'],
          statEffects: {},
          statLabel: 'Onurlu Lanet',
          setsFlag: 'chain_h4_jubile',
          setsFlag2: 'onurlu_ve_lanetli',
          outcomeText: 'Kadehi bitirdin. Herkes izledi. Ayağa kalktın, lanetini okudun — tek tek. Zehir yavaş. Belki yetişirsin, belki yetişemezsin. Ama onurla duruyorsun.',
        ),
        Choice(
          textVariations: ["Kendi zehrini çıkar ve 'Biliyordum' de"],
          statEffects: {},
          statLabel: 'Karşı Tuzak',
          setsFlag: 'chain_h4_jubile',
          setsFlag2: 'karsi_tuzak',
          reqStats: {'kurnazlik': 5},
          outcomeText: 'Cebinden şişeyi çıkardın. Antidot. Önce içtin, sonra baktın. "Biliyordum." Salon dondu. Kim düşündü bunu? Kimse. Sadece sen.',
        ),
      ],
    ),

    // --- HİKAYE 5: AKBABALARIN DANSI (Siyasi Çöküş) ---
    GameEvent(
      id: 'p4_h5_baslangic',
      title: 'Akbabaların Dansı',
      minAge: 52,
      triggerAge: 55,
      baseAge: 52,
      phaseOnly: GamePhase.phase3,
      priority: 500,
      chainGroup: 'h5_akbabalar',
      questionVariations: [
        'Yaşın 55, saçların beyaz. Yetiştirdiğin 3 efsanevi general var. İstihbarat şefin titreyerek haber getirdi: Üç generalin ormandaki köşkte toplandı, sen ölmeden önce krallığı kendi aralarında bölmek için anlaştılar.',
        'İstihbarat şefin soluk soluğa girdi. "Efendim, generalleriniz... toplantı yapmış." Onları sen yetiştirdin. Onlara bu ülkeyi sen öğrettin. Şimdi seni gömmeden paylaşıyorlar.',
      ],
      choices: [
        Choice(
          textVariations: ['Köşkü bizzat bas!'],
          statEffects: {},
          statLabel: 'Köşk Baskını',
          setsFlag: 'chain_h5_akbabalar',
          setsFlag2: 'kosk_baskini',
          outcomeText: 'Kapıyı tekmeyle açtın. Üç general masada dondu. Senin yetiştirdiklerindin bunlar. Gözlerindeki pişmanlık mı, yoksa hayranlık mıydı — karışıktı.',
        ),
        Choice(
          textVariations: ['Onları saraya çağır ve birbirine düşür'],
          statEffects: {},
          statLabel: 'Entrika',
          setsFlag: 'chain_h5_akbabalar',
          setsFlag2: 'entrika_agi',
          outcomeText: 'Üçünü ayrı ayrı çağırdın. Üçüne de farklı bilgi verdin. Bir hafta içinde birbirlerine düşmeye başladılar. Hepsini sen yetiştirdin. Hepsini sen çözdün.',
        ),
        Choice(
          textVariations: ['Ölüm döşeği numarası yap'],
          statEffects: {},
          statLabel: 'Tuzak',
          setsFlag: 'chain_h5_akbabalar',
          setsFlag2: 'sahte_kom_tuzagi',
          outcomeText: 'Yatağa girdin. Hekim dışarı çıktı: "Birkaç günü var." Haberci generalllere koştu. Köşkten ayrılıp saraya geldiklerinde seni ayakta buldular. "Hoş geldiniz" dedin.',
        ),
      ],
    ),

    // =========================================================================
    // FLAG FOLLOW-UP EVENT'LERİ — Motor bağlantı kapakları
    // =========================================================================

    // OĞUL ORDUDA — Savaşta haber geldi
    GameEvent(
      id: 'p3_ogul_savastan_haber',
      title: 'Oğlundan Haber',
      triggerAge: 45,
      baseAge: 45,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'ogul_orduda',
      excludesFlag: 'ogul_haber_bitti',
      priority: 60,
      questionVariations: [
        'Savaş meydanından haberci geldi. {child_name} savaşta yaralanmış — ağır değil, ama yatakta. Habercinin sesinde belirsizlik var. Ne hissediyorsun?',
        'Ordunun en son raporunda {child_name}\'in adı geçiyor: öncü kolda başarılı bir çıkış yapmış. Ama bir sonraki muharebede öne çıkmış, riskli bir hamle. Saraydan nasıl müdahale edersin?',
      ],
      choices: [
        Choice(
          textVariations: ['Yanına koş — babalık görevi'],
          statEffects: {},
          statLabel: 'Baba Kalbi',
          goldEffect: -150,
          tensionEffect: -5,
          setsFlag: 'ogul_haber_bitti',
          outcomeText: '{child_name} seni görünce "Gelmeni beklemiyordum" dedi. Gözleri inat ve minnettarlık arasında. Bir şeyler onarıldı bu ziyarette.',
        ),
        Choice(
          textVariations: ['Mektup yaz, güçlü kal mesajı ver'],
          statEffects: {},
          statLabel: 'Uzaktan Destek',
          setsFlag: 'ogul_haber_bitti',
          outcomeText: 'Mektup gönderdin. Kısa, net, destekleyici. {child_name} cevap yazdı: "Anlıyorum, baba." Bazen mesafe bir koruma biçimidir.',
        ),
        Choice(
          textVariations: ['Ordu komutanına haber yollat — gözaltında tutsunlar'],
          statEffects: {},
          statLabel: 'Kontrol',
          tensionEffect: 10,
          setsFlag: 'ogul_haber_bitti',
          outcomeText: '{child_name} kısıtlandığını duyunca sert tepki gösterdi. "Ben bir asker değil miyim?" Aranızdaki gerilim tırmandı.',
        ),
      ],
    ),

    // SUİKAST İFŞA — sonuçları
    GameEvent(
      id: 'p3_suikast_ifsa_sonucu',
      title: 'Suikast Deşifre',
      triggerAge: 38,
      baseAge: 38,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'suikast_ifsa',
      excludesFlag: 'suikast_ifsa_kapandi',
      priority: 200,
      questionVariations: [
        'Suikast planın ifşa oldu. Saray bunu konuşuyor. {lord_name}\'in haberi var — ya da yakında olacak. Bu kriz nasıl yönetilecek?',
        'Bir muhbir konuştu. Planın açığa çıktı. Şu an herkes bekliyor — sen ne diyeceksin, ne yapacaksın?',
      ],
      choices: [
        Choice(
          textVariations: ['Her şeyi inkâr et, muhbiri suçla'],
          statEffects: {},
          statLabel: 'İnkâr',
          reqStats: {'kurnazlik': 5},
          successChance: 0.55,
          tensionEffect: 15,
          setsFlag: 'suikast_ifsa_kapandi',
          outcomeText: 'Muhbir güvenilmez diye saf dışı edildi. Kuşkular dağılmadı ama somut kanıt yok. Tehlike ertelendi.',
          failOutcomeText: '{lord_name} baktı: "Yalan söylüyorsun." Durum daha da ağırlaştı.',
          failSetsFlag: 'lord_aktif_gozetim',
        ),
        Choice(
          textVariations: ['Büyük bir zaferle dikkati çek — gündemin önüne geç'],
          statEffects: {},
          statLabel: 'Zafer Manevra',
          reqStats: {'guc': 4},
          prestigeEffect: 25,
          tensionEffect: 10,
          setsFlag: 'suikast_ifsa_kapandi',
          outcomeText: 'Sahadaki zafer haberi her şeyin üstüne bastı. Saray başka şeyle meşgul. Ama bu duman geçici.',
        ),
        Choice(
          textVariations: ['Lorduna git, dürüstçe kabul et — affı dile'],
          statEffects: {},
          statLabel: 'İtiraf',
          reqStats: {'onur': 4},
          successChance: 0.60,
          tensionEffect: -10,
          setsFlag: 'suikast_ifsa_kapandi',
          outcomeText: '{lord_name} seni saatlerce dinledi. Ceza var — küçük, ama var. Ama ilişki kırılmadı. Dürüstlük ucuz kurtardı.',
          failOutcomeText: '{lord_name} affetmedi. "Sadakatin test edildi ve kaybettin." Durum kritik.',
          failSetsFlag: 'lord_aktif_gozetim',
        ),
      ],
    ),

    // GEÇMİŞ SORUŞTURMA — devam
    GameEvent(
      id: 'p3_gecmis_sorusturma_sonucu',
      title: 'Soruşturma Sonucu',
      triggerAge: 46,
      baseAge: 46,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'gecmis_sorusturma',
      excludesFlag: 'gecmis_yalan_kapandi',
      priority: 180,
      questionVariations: [
        'Soruşturma bir ay sürdü. Sonuç geldi: bulgular belirsiz ama şüphe hâlâ orada. {lord_name} son kararı sana bıraktı: "Kendini savun."',
      ],
      choices: [
        Choice(
          textVariations: ['Güçlü savunma — tüm kanıtları topla'],
          statEffects: {},
          statLabel: 'Savunma',
          reqStats: {'liderlik': 3},
          successChance: 0.65,
          prestigeEffect: 15,
          tensionEffect: -15,
          setsFlag: 'gecmis_yalan_kapandi',
          outcomeText: 'Divan dinledi, tartıştı. Sonunda "yeterli kanıt yok" kararı. Beraat. Prestijin geri döndü.',
          failOutcomeText: 'Savunma yetmedi. Divan "ihtimali var" dedi. Gözetim devam ediyor.',
          failSetsFlag: 'lord_aktif_gozetim',
        ),
        Choice(
          textVariations: ['Hatayı kabul et, siyasi ödün ver'],
          statEffects: {},
          statLabel: 'Uzlaşma',
          goldEffect: -500,
          minGold: 500,
          prestigeEffect: -10,
          tensionEffect: -20,
          setsFlag: 'gecmis_yalan_kapandi',
          outcomeText: 'Para ve toprak tavizi soruşturmayı kapattı. Pahalı ama temiz bir sayfa.',
        ),
        Choice(
          textVariations: ['Sessiz kal — soruşturmayı zaman bitirsin'],
          statEffects: {},
          statLabel: 'Sabır',
          tensionEffect: 10,
          setsFlag: 'gecmis_yalan_kapandi',
          outcomeText: 'Aylar geçti. Gündem değişti. Soruşturma kapandı — kimse resmi karar almadan. Ama bu dosya hâlâ bir yerde duruyor.',
        ),
      ],
    ),

    // =========================================================================
    // YAŞ 49: SONBAHAR (Standalone filler)
    GameEvent(
      id: 'p3_sonbahar_hesabi',
      title: 'Sonbahar Hesabı',
      triggerAge: 49,
      baseAge: 49,
      phaseOnly: GamePhase.phase3,
      priority: 22,
      questionVariations: [
        'Kırk dokuz yaşındasın. Yılın son toplantısında {lord_name} sana baktı: "Uzun yol yürüdün." Geçmişe bakıyorsun — yaptıklarını, bıraktıklarını. Bu noktada neyi öne çıkarmak istiyorsun?',
        'Saray arşivlerini karıştırıyorsun. Otuz yıl önce sen genç bir yiğitken ne düşünüyordun? Şimdi o genç adama ne söylerdin?',
      ],
      choices: [
        Choice(
          textVariations: ['Olanları kayıt altına al — mirasını bizzat yaz'],
          statEffects: {'ikna': 1},
          statLabel: 'Miras Yazarı',
          goldEffect: -100,
          prestigeEffect: 20,
          outcomeText: 'Yazıldı. Kendi ellerinle. Tarih başkalarının kaleminden değil, seninkinden geçti.',
        ),
        Choice(
          textVariations: ['Hataları kabul et — içini boşalt'],
          statEffects: {'onur': 2},
          statLabel: 'Dürüstlük',
          tensionEffect: -10,
          outcomeText: 'Bir öğleden sonra sakin oturdum. Hataların ağırlığı biraz azaldı. Kabul etmek affetmek değil — ama bir başlangıç.',
        ),
        Choice(
          textVariations: ['Geleceğe bak — geçmişi geçmişe bırak'],
          statEffects: {'liderlik': 1},
          statLabel: 'İleriye Bak',
          prestigeEffect: 10,
          outcomeText: 'Geçmişi kapat, devam et. Bu tercih de bir cesaret türü.',
        ),
      ],
    ),

    // YAŞ 51: HESAPLAŞMA (Standalone filler)
    GameEvent(
      id: 'p3_yasli_dost',
      title: 'Eski Bir Dost',
      triggerAge: 51,
      baseAge: 51,
      phaseOnly: GamePhase.phase3,
      priority: 18,
      questionVariations: [
        'Çok eski bir yüz kapıda belirdi. Yıllar önce birlikte savaştığın, sonra yollarınızın ayrıldığı biri. Ne ister? Belki hiçbir şey — belki her şey.',
        'Mektup geldi — eski bir silah arkadaşından. "Artık fazla yaşlandım, bir kere daha görmek istedim" yazıyor. Yanına gidecek misin?',
      ],
      choices: [
        Choice(
          textVariations: ['Kabul et — geçmişin borcu var, karşıla'],
          statEffects: {'sadakat': 1},
          statLabel: 'Vefa',
          prestigeEffect: 10,
          tensionEffect: -5,
          outcomeText: 'Yüzyüze geldiniz. Uzun süre konuştunuz. Bazı şeyler söylendi, bazıları söylenmedi. Yeterliydi.',
        ),
        Choice(
          textVariations: ['Reddet — o kapı kapandı'],
          statEffects: {},
          statLabel: 'Geçmişi Kapat',
          tensionEffect: -8,
          outcomeText: 'Kapı kapatıldı. Haber ulaştırıldı. İçinde hafif bir şey kırıldı — ya da belki zaten kırıktı.',
        ),
        Choice(
          textVariations: ['Elçi gönder — mesafeden yaklaş'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Temkinli',
          outcomeText: 'Elçi gitti, döndü. Mesaj iletildi — iyi niyet gösterildi, riskler minimize edildi.',
        ),
      ],
    ),

    // JENERİK FİNAL OLAYI (Eğer hiçbir hikaye bitirmezse)
    // FAZ 3 — Ölümün Gelişi (48 yaş, FAZ 3 kapanışı)
    GameEvent(
      id: 'p3_olumun_gelisi',
      title: 'Ölümün Gelişi',
      triggerAge: 48,
      baseAge: 48,
      phaseOnly: GamePhase.phase3,
      priority: 5,
      questionVariations: [
        'Kış gecesi. Yalnızsın. Mum titredi, söndü. Karanlıkta bir ses duyuldu — ya rüzgâr, ya başka bir şey. Ömrünün büyük bölümü geride. Kalanı nasıl geçireceksin?',
        'Ayna. Saçların tamamen ağarmış. Ellerin eski hızıyla kılıç tutmuyor. Dışarıda hayat devam ediyor — ama içeride bir saat tıkırdıyor. Geriye kalanları ne yapacaksın?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Hâlâ yapılacak işler var. Yorulana kadar devam et.',
            'Dinlenmek yok — bu kıta beni daha çok bekliyor.',
          ],
          statEffects: {},
          statLabel: 'Mücadeleci',
          prestigeEffect: 20,
          outcomeText: 'Sabah olduğunda yeniden işine başladın. Ölüm bekleyebilir. Henüz değil.',
        ),
        Choice(
          textVariations: [
            'Varisleri topla, bildiklerini aktar — miras bilgide.',
            'Oğlunu çağır. Öğreteceklerin var.',
          ],
          statEffects: {},
          statLabel: 'Miras Bırakan',
          prestigeEffect: 15,
          outcomeText: 'Günler haftalar oldu. Oğlun dinledi — bazen anlamadı, ama dinledi. Bir gün anlayacak.',
        ),
        Choice(
          textVariations: [
            'Gözlerini kapat. Bırak gitsin.',
            'Artık yeter. Huzurla dur.',
          ],
          statEffects: {},
          statLabel: 'Huzur',
          setsFlag: 'isDead',
          deathReason: 'Yorgun bir yürek, huzurlu bir son. Krallık seni hatırlayacak — iyi ya da kötü. [OYUN BİTTİ]',
          outcomeText: 'Gözlerin kapandı. Dışarıda rüzgâr hâlâ esiyordu.',
        ),
      ],
    ),

    // =========================================================================
    // DOLGU — BOŞ YAŞ ARALIKLARI (50, 54, 57, 62-64, 67-71)
    // =========================================================================
    GameEvent(
      id: 'p3_elli_yasinda',
      title: 'Yarım Yüzyıl',
      triggerAge: 50,
      baseAge: 50,
      phaseOnly: GamePhase.phase3,
      priority: 5,
      questionVariations: [
        'Elli. Dün gibiydi o ilk kılıç darbesi — ama eller farklı tutuyor artık. Saray koridorunda genç bir şövalye sana saygıyla eğildi. Gözlerinde o parlak ateş vardı. Senin ateşin.',
        'Elli yıl. Kıtanın yarısını gördün, diğer yarısını hissettirdin. Bu sabah aynaya baktın ve tanıdık biri sana baktı — ama daha derin gözlerle.',
      ],
      choices: [
        Choice(
          textVariations: ['Genç şövalyeyi yanına çağır, bilgeliğini paylaş'],
          statEffects: {'liderlik': 1},
          statLabel: 'Usta',
          prestigeEffect: 15,
          outcomeText: 'Saatler boyunca anlattın. O dinledi — gerçekten. Giderken döndü ve "Sizi efsane sanırdım" dedi. "Değilim" dedin. "O yüzden güveniyorum size" dedi.',
        ),
        Choice(
          textVariations: ['Kendi kendinle bir gece: hesapları yap'],
          statEffects: {'onur': 1, 'politik': 1},
          statLabel: 'Muhasebe',
          outcomeText: 'Bir mum yanında listeler yaptın: kazanılanlar, kaybetilenler, pişmanlıklar, zaferler. Sabaha kadar sürdü. Uyumadan kalktın ama için daha hafifti.',
        ),
        Choice(
          textVariations: ['Şölen ver — elli yıl kutlanır'],
          statEffects: {},
          statLabel: 'Kutlama',
          goldEffect: -250,
          prestigeEffect: 20,
          tensionEffect: -8,
          outcomeText: 'Saray bir gece güldü. Yaşlı düşmanlar bile kadeh kaldırdı. Belki bu yüzyılın son büyük şöleniydi.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_ellidort_yasinda',
      title: 'Savaşın Yorgunluğu',
      triggerAge: 54,
      baseAge: 54,
      phaseOnly: GamePhase.phase3,
      priority: 5,
      questionVariations: [
        'Diz acısı kötüleşti. Hekim "kış seferlerini bırakın" dedi. Ordunun gözleri sende — komutan zayıflıyor mu, yoksa olgunlaşıyor mu?',
        'Elli dört yıl. Beyin hızlı ama beden yavaş. Bu dengesizlik bir gün seni öldürecek ya da kurtaracak. Önümüzdeki sefer için karar zamanı.',
      ],
      choices: [
        Choice(
          textVariations: ['Sahaya çık — son kez değil, ama bu sefer de'],
          statEffects: {'yigitlik': 1, 'dayaniklilik': 1},
          statLabel: 'Direniş',
          tensionEffect: -10,
          outcomeText: 'Ağrıya rağmen zırh giydin. Askerler bağırdı. Düşman geri çekildi — seni görünce. İtibar bedensiz de savaşır.',
        ),
        Choice(
          textVariations: ['Genç komutana yetki devret, arkadan yönet'],
          statEffects: {'liderlik': 2, 'politik': 1},
          statLabel: 'Stratejist',
          prestigeEffect: 10,
          outcomeText: 'Genç komutan zafer kazandı. Halk onu övdü — ama strateji senindi. Bu fark önemli mi? Şimdilik hayır.',
        ),
        Choice(
          textVariations: ['Hekimi dinle — bedenine kulak ver'],
          statEffects: {'dayaniklilik': 2},
          statLabel: 'Sabır',
          outcomeText: 'İki ay dinlendin. Sonra kalktın. Herkes şaşırdı. "Ölmeyeceksin demek" dedi biri. "Henüz değil" dedin.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_elliyedi_yasinda',
      title: 'Eski Yollar',
      triggerAge: 57,
      baseAge: 57,
      phaseOnly: GamePhase.phase3,
      priority: 5,
      questionVariations: [
        'Çocukluğunun köyünden haberci geldi. Köy yanmış — savaşın art arda gelen dalgaları. İlk öğrendiğin kılıç darbelerini orada öğrenmiştin. Şimdi o topraklar kül.',
        'Elli yedi yaşında bir mektup: "Seni hâlâ hatırlıyoruz." İmza yok ama yazı tanıdık — o köyden, o çocukluk arkadaşından.',
      ],
      choices: [
        Choice(
          textVariations: ['Köyü yeniden inşa et — kaynak gönder'],
          statEffects: {'sadakat': 1, 'onur': 1},
          statLabel: 'Köklere Dönüş',
          goldEffect: -300,
          prestigeEffect: 15,
          outcomeText: 'Para gitti, köy kalktı. Köylüler adını taşa kazıdı. Bu anıt savaş kazanmış olanlardan farklı.',
        ),
        Choice(
          textVariations: ['Git, bizzat gör'],
          statEffects: {'dayaniklilik': 1},
          statLabel: 'Yolculuk',
          tensionEffect: -5,
          outcomeText: 'Atlara bindin, eski yola döndün. Köy küçüktü — hatırladığından. Ama insanlar büyük bakıyordu. Bu yeterdi.',
        ),
        Choice(
          textVariations: ['Cevap yaz — mektupla bağ kur'],
          statEffects: {'onur': 1},
          statLabel: 'Bağ',
          outcomeText: 'Mektup gönderdin. Cevap geldi. Sonra başka bir mektup, başka bir cevap. Bir zincir başlamıştı — ince ama kırılmaz.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_altmisiki_yasinda',
      title: 'Divanda Son Söz',
      triggerAge: 62,
      baseAge: 62,
      phaseOnly: GamePhase.phase3,
      priority: 5,
      questionVariations: [
        'Divan toplantısında genç soylu sözünü kesti: "Yaşlıların kararları artık kıtaya yetmiyor." Salon dondu. Herkes sana baktı. Cevap verecek misin?',
        'Altmış iki yaşında hâlâ en uzun oturan sensin divanda. Bugün bir karar tartışıldı — ve hiç kimse sana sormadı. Bu kasıtlı mıydı?',
      ],
      choices: [
        Choice(
          textVariations: ['Ayağa kalk ve sustur — otoriteyi hatırlat'],
          statEffects: {'liderlik': 1},
          statLabel: 'Güç Gösterisi',
          prestigeEffect: 20,
          tensionEffect: 10,
          outcomeText: '"Siz konuşmayı öğrenirken ben savaşıyordum." Salon sustu. Genç soylu oturdu. Saygı mı, korku mu — ikisi de işe yarar.',
        ),
        Choice(
          textVariations: ['Gülümse ve doğru cevabı ver — bilgelikle ezip geç'],
          statEffects: {'politik': 2, 'ikna': 1},
          statLabel: 'Bilge',
          prestigeEffect: 25,
          outcomeText: 'Üç cümleyle gencin argümanını çözdün. Herkes güldü — ama nazikçe. "İşte bu yüzden hâlâ buradasın" dedi biri fısıldayarak.',
        ),
        Choice(
          textVariations: ['Sessiz kal — gençlerin söz hakkı doğal'],
          statEffects: {'onur': 1},
          statLabel: 'Çekilme',
          tensionEffect: -10,
          outcomeText: 'Sustin. Sonra toplantı bitti. Genç soylu yanına geldi: "Konuşmadınız." "Söyleyeceklerimi zaten biliyorlardı" dedin.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_altmisuc_yasinda',
      title: 'Eski Silah Arkadaşı',
      triggerAge: 63,
      baseAge: 63,
      phaseOnly: GamePhase.phase3,
      priority: 5,
      questionVariations: [
        'Onlarca yıl omuz omuza savaştın onunla. Bugün haberi geldi: hasta, yatakta, belki son ayları. Yanına gidecek misin?',
        'En eski silah arkadaşın mektup yazdı: "Bir daha görmeden gitmek istemiyorum." Yıllar önce aramızda bir şey kırılmıştı. Şimdi mi tamir edersin?',
      ],
      choices: [
        Choice(
          textVariations: ['Git, yanında ol'],
          statEffects: {'sadakat': 2, 'onur': 1},
          statLabel: 'Vefa',
          prestigeEffect: 10,
          outcomeText: 'Elini tuttun. "Korkmuyorum" dedi. "Biliyorum" dedin. Sabaha kadar konuştunuz — eski savaşlar, eski şakalar. Son ayları böyle geçti.',
        ),
        Choice(
          textVariations: ['Mektupla karşılık ver — yüz yüze güç değil'],
          statEffects: {'onur': 1},
          statLabel: 'Mesafe',
          outcomeText: 'Mektup yazdın. Uzun, içten. Cevap geldi: "Yeterliydi." Bir hafta sonra haberi geldi.',
        ),
        Choice(
          textVariations: ['Geçmiş geride kalsın — git'],
          statEffects: {'hirs': 1},
          statLabel: 'Devam',
          outcomeText: 'Gitmedin. Sonra hayatını kaybetti. Bazen düşünürsün — ama düşünceler geçer.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_altmisalti_yasinda',
      title: 'Halk Belleği',
      triggerAge: 64,
      baseAge: 64,
      phaseOnly: GamePhase.phase3,
      priority: 5,
      questionVariations: [
        'Pazaryerinde çocuklar senin hikayeni anlatıyordu — ama yanlış. Yanlış isim, yanlış savaş, yanlış son. Ama gözleri parlıyordu. Ne yaparsın?',
        'Bir ozanın şiiri kıtayı dolaştı: senin adınla başlıyor, ama anlattığı kişi sen değilsin. Daha büyük, daha cesur, daha efsanevi biri.',
      ],
      choices: [
        Choice(
          textVariations: ['Gerçeği anlat — efsanevi değil, insani olan'],
          statEffects: {'onur': 2},
          statLabel: 'Gerçek',
          prestigeEffect: 10,
          outcomeText: '"O hikaye yanlış" dedin. Çocuklar şaşırdı. Sonra gerçeği anlattın. Daha az parlak ama daha derin. Biri şiir yazdı bunun için de.',
        ),
        Choice(
          textVariations: ['Efsanene sahip çık — halk bir kahraman istiyor'],
          statEffects: {'liderlik': 1},
          statLabel: 'Efsane',
          prestigeEffect: 30,
          tensionEffect: 5,
          outcomeText: 'Düzelttirmedin. Zamanla efsane daha da büyüdü. Adın bir sembole dönüştü — artık sen bile o sembolün gölgesinde kaldın.',
        ),
        Choice(
          textVariations: ['Umursamadan geç — tarih nasıl yazılırsa'],
          statEffects: {},
          statLabel: 'Tarafsız',
          outcomeText: 'Geçtin. Ama o çocukların gözlerini hatırladın — onlarca yıl sonra da.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_altmisyedi_yasinda',
      title: 'Sarayın Yeni Rengi',
      triggerAge: 67,
      baseAge: 67,
      phaseOnly: GamePhase.phase3,
      priority: 5,
      questionVariations: [
        'Saray değişti. Tanımadığın yüzler, bilmediğin ittifaklar. Yaşlı danışmanlar teker teker gitti — emekli ya da mezara. Artık yalnızsın bu koridorlarda.',
        'Yeni nesil saray erkânı senin metodlarını "eski" buluyor. "Artık böyle yapılmıyor" diyorlar. Peki nasıl yapılıyor?',
      ],
      choices: [
        Choice(
          textVariations: ['Yeni isimleri öğren, entegre ol'],
          statEffects: {'politik': 2},
          statLabel: 'Uyum',
          prestigeEffect: 15,
          outcomeText: 'Üç ay içinde isimleri, ilişkileri, çıkarları öğrendin. Gençler şaşırdı: "Çabuk öğreniyorsunuz." "Hayatta kalmak için" dedin.',
        ),
        Choice(
          textVariations: ['Deneyimini koz olarak kullan — sen hâlâ gereklisin'],
          statEffects: {'liderlik': 1, 'kurnazlik': 1},
          statLabel: 'Vazgeçilmez',
          prestigeEffect: 20,
          outcomeText: 'Bir kriz anında tek sen çözümü bildin. Saray sessizleşti. Yaşlılık yük değil — arşiv.',
        ),
        Choice(
          textVariations: ['Çekil — saraydan uzaklaş, topraklarında kal'],
          statEffects: {'dayaniklilik': 1, 'onur': 1},
          statLabel: 'Çekilme',
          tensionEffect: -15,
          outcomeText: 'Saraydan ayrıldın. Topraklarında huzur var, gürültü yok. Belki bu da bir zaferdir.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_altmissekiz_yasinda',
      title: 'Torun Bakışı',
      triggerAge: 68,
      baseAge: 68,
      phaseOnly: GamePhase.phase3,
      priority: 5,
      questionVariations: [
        'Torununun gözleri sana benziyor — o kararlı, meraklı bakış. Elini tuttu ve sordu: "Dedeciğim, sen korkuyor muydun hiç?" Ne cevap verirsin?',
        'Torunun izin istedi: savaşa gitmek istiyor. Yaşı uygun, ruhu hazır. Ama sen bu yolu biliyorsun — güzelliğini de vahşetini de.',
      ],
      choices: [
        Choice(
          textVariations: ['"Evet, korkuyordum. Ve bu beni daha iyi yaptı."'],
          statEffects: {'onur': 2, 'liderlik': 1},
          statLabel: 'Dürüstlük',
          outcomeText: 'Gözleri açıldı. "Gerçekten mi?" dedi. "Gerçekten" dedin. Uzun süre sessiz kaldı. Sonra "Teşekkürler" dedi. En değerli ders buydu.',
        ),
        Choice(
          textVariations: ['"Korku bilmezdim" — efsaneni koru'],
          statEffects: {'liderlik': 1},
          statLabel: 'Efsane',
          prestigeEffect: 10,
          outcomeText: 'Gözleri parladı. Efsane devam etti. Ama bir gün gerçeği anlayacak — ve belki daha çok sevecek seni o zaman.',
        ),
        Choice(
          textVariations: ['Torunun savaşa izin ver, öğüt ver'],
          statEffects: {'sadakat': 1},
          statLabel: 'Devir',
          outcomeText: 'İzin verdin. Yola çıkarken arkasından baktın. Aynı yaş, aynı bakış — ama dünya farklı. Şans onunla olsun.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_altmisdokuz_yasinda',
      title: 'Son Kış Hazırlığı',
      triggerAge: 69,
      baseAge: 69,
      phaseOnly: GamePhase.phase3,
      priority: 5,
      questionVariations: [
        'Hekim bu kış için tedirgin. "Soğuk bu yıl erken geliyor" dedi. Altmış dokuz yıl. Gidilecek işler var mı henüz?',
        'Altmış dokuz. Bir yıl sonra yetmiş. Saray fısıldıyor: "Ne zaman çekileceğini merak ediyoruz." Ne zaman?',
      ],
      choices: [
        Choice(
          textVariations: ['Yazılmamış işleri bir bir tamamla'],
          statEffects: {'onur': 1, 'politik': 1},
          statLabel: 'Tamamlama',
          outcomeText: 'Liste yaptın. Birini sildikçe hafifledin. Kış geldi — ama bitirmemiş hiçbir şey yoktu.',
        ),
        Choice(
          textVariations: ['Son büyük bir hareket yap — adını tarihe yaz'],
          statEffects: {'hirs': 2, 'liderlik': 1},
          statLabel: 'Son Hamle',
          prestigeEffect: 30,
          tensionEffect: 15,
          outcomeText: 'Büyük bir karar aldın. Kıta sallandı. Bazıları öfkeli, bazıları hayranlıkla baktı. İsmin yazıldı.',
        ),
        Choice(
          textVariations: ['Bırak, huzur yeter'],
          statEffects: {'dayaniklilik': 2},
          statLabel: 'Huzur',
          tensionEffect: -20,
          outcomeText: 'Hiçbir şey yapmadın. Ateş başında oturdun. Kar yağdı. Bu da bir seçimdi.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_yetmisbirde_son',
      title: 'Kıtanın Şahidi',
      triggerAge: 71,
      baseAge: 71,
      phaseOnly: GamePhase.phase3,
      priority: 5,
      questionVariations: [
        'Yetmiş bir. Başlangıçta 7 yaşındaydın — tahta kılıç, çamurlu diz. O çocuk bu adama baksaydı ne düşünürdü?',
        'Kıta değişti — savaşlar, ittifaklar, hanedanlar. Sen hepsini gördün. Bu hafızayı kim taşıyacak senden sonra?',
      ],
      choices: [
        Choice(
          textVariations: ['Anılarını yaz — hafızayı bırak'],
          statEffects: {'onur': 2, 'politik': 1},
          statLabel: 'Miras',
          prestigeEffect: 20,
          outcomeText: 'Sayfalar doldu. Gerçekler, hatalar, zaferler. Yıllar sonra bu kitap kıtanın en güvenilir tarihi olacak.',
        ),
        Choice(
          textVariations: ['Bir öğrenci seç ve her şeyi öğret'],
          statEffects: {'liderlik': 2, 'sadakat': 1},
          statLabel: 'Halef',
          outcomeText: 'Seçtiğin genç her şeyi emdi. Bir gün seni aştı. Bu en büyük zaferindi.',
        ),
        Choice(
          textVariations: ['Sessizce var ol — tanıklık yeter'],
          statEffects: {'dayaniklilik': 1, 'onur': 1},
          statLabel: 'Şahitlik',
          outcomeText: 'Söylemediler. Dinlemedin. Sadece oldun — ve bu yeterliydi.',
        ),
      ],
    ),

    // Mutlak Son (70 yaş — tüm hikayeleri atlayan için)
    GameEvent(
      id: 'p4_mutlak_son',
      title: 'Yolun Sonu',
      minAge: 70,
      triggerAge: 70,
      baseAge: 70,
      priority: 1000,
      questionVariations: [
        '70 yaşına geldin. Gözlerin artık dünyayı gri görüyor. Arkanda bıraktığın her şey senin adını fısıldıyor. Tek bir soru kaldı: nasıl hatırlanmak istiyorsun?',
      ],
      choices: [
        Choice(
          textVariations: ['Savaşçı olarak — kılıçla, kanla, zaferle.'],
          statEffects: {},
          statLabel: 'Savaşçı Miras',
          setsFlag: 'isDead',
          deathReason: 'Kılıcın yatağının yanında. Gözlerin açık kapandı. Savaşçılar böyle gider. [OYUN BİTTİ]',
          outcomeText: 'Son nefes. Sonra sessizlik.',
        ),
        Choice(
          textVariations: ['Bilge olarak — kararlarla, mirasla, adımla.'],
          statEffects: {},
          statLabel: 'Bilge Miras',
          setsFlag: 'isDead',
          deathReason: 'Kitapların arasında, varisinin elinde huzurla gittin. Krallık seni konuşmaya devam edecek. [OYUN BİTTİ]',
          outcomeText: 'Son nefes. Sonra sessizlik.',
        ),
        Choice(
          textVariations: ['Yalnız olarak — kimseye açıklamadan, kendi bildiğin gibi.'],
          statEffects: {},
          statLabel: 'Kendi Yolun',
          setsFlag: 'isDead',
          deathReason: 'Kimse yoktu. Sadece sen ve yaptıkların. Bu sana yeterliydi. [OYUN BİTTİ]',
          outcomeText: 'Son nefes. Sonra sessizlik.',
        ),
      ],
    ),
    // =========================================================================
    // EFSANEVİ OYUN SONU (50+ Yaş) - Kader Anları
    // =========================================================================

    // HİKAYE 1: PARÇALANAN KITA (Yaş 52)
    // FAZ 1 - ANA AYRIM
    GameEvent(
      id: 'p4_ic_savas_baslangic',
      title: 'Parçalanan Kıta',
      triggerAge: 52,
      baseAge: 52,
      phaseOnly: GamePhase.phase3,
      priority: 500,
      chainGroup: 'shattered_continent',
      questionVariations: [
        'Kışın en soğuk günü. Yüce Kral varissiz öldü. Kıta iç savaşa sürüklendi. Sen 52 yaşında, kıtanın en tecrübeli generalisin. Karargahına 3 elçi geldi.',
      ],
      choices: [
        Choice(
          textVariations: ["Kaos İttifakı'nı Destekle (Deli Mehmet & Katil)"],
          statEffects: {'kaos': 3, 'vahset': 2},
          statLabel: 'Kaos Yolu',
          setsFlag: 'chain_shattered_continent',
          setsFlag2: 'ittifak_kaos',
          outcomeText: 'Eski dünyanın küllerinden yenisini kurmak için en karanlık lordlarla el sıkıştın.',
        ),
        Choice(
          textVariations: ["Düzen İttifakı'nı Destekle (Ahmet & Uğur)"],
          statEffects: {'politik': 3, 'ikna': 2},
          statLabel: 'Düzen Yolu',
          reqStats: {'politik': 4},
          setsFlag: 'chain_shattered_continent',
          setsFlag2: 'ittifak_duzen',
          outcomeText: 'Diplomasi ve nizamı seçtin. Kıtayı bir arada tutacak olan çelik değil, akıldır.',
        ),
        Choice(
          textVariations: ['Herkesi Reddet, Kendi Tahtını İlan Et!'],
          statEffects: {'liderlik': 5},
          statLabel: 'İmparator Yolu',
          reqStats: {'liderlik': 6},
          setsFlag: 'chain_shattered_continent',
          setsFlag2: 'kendi_tahtin',
          outcomeText: 'Hiçbir lorda boyun eğmedin. Adrian topraklarının tek hakimi sensin!',
        ),
      ],
    ),

    // FAZ 2 - Kaos Yolu: Başkent Kuşatması
    GameEvent(
      id: 'p4_kaos_baskent',
      title: 'Yanan Başkent',
      triggerAge: 52,
      baseAge: 52,
      requiresFlag: 'ittifak_kaos',
      chainGroup: 'shattered_continent',
      priority: 510,
      questionVariations: [
        'Başkenti kuşattınız ve kazandınız. Deli Mehmet şehri yakıp sivillerle beraber yok etmek istiyor. "Eski dünyanın külleri olmadan yenisi kurulamaz!"',
      ],
      choices: [
        Choice(
          textVariations: ['Şehri yakmalarına izin ver'],
          statEffects: {'vahset': 5, 'kaos': 3},
          statLabel: 'Kıyamet Getiren',
          setsFlag: 'baskent_kul_oldu',
          outcomeText: 'Gece boyunca masumların feryatları gökyüzüne yükseldi. Başkent artık bir mezarlık.',
        ),
        Choice(
          textVariations: ['Onları durdur ve şehri koru'],
          statEffects: {'liderlik': 2, 'guc': 2},
          statLabel: 'Otorite',
          reqStats: {'guc': 5},
          setsFlag: 'kaosu_durdur',
          outcomeText: 'Kılıcını Deli Mehmet\'in boğazına dayadın: "Bu katliam burada biter!" Şehir kurtuldu ama müttefiklerin artık senden nefret ediyor.',
        ),
        Choice(
          textVariations: ['Müttefiklerini orada katlet (Büyük İhanet)'],
          statEffects: {'kurnazlik': 5, 'zalimlik': 3},
          statLabel: 'Kanlı İhanet',
          reqStats: {'kurnazlik': 5},
          setsFlag: 'son_dakika_ihaneti',
          outcomeText: 'Gardlarını düşürdükleri an "Hepsini vurun!" emri verdin. Artık tüm ordu sana ait.',
        ),
      ],
    ),

    // FAZ 3 - Finaller (Kaos)
    GameEvent(
      id: 'p4_final_kaos_kul',
      title: 'Kül Çağı',
      triggerAge: 53,
      baseAge: 53,
      requiresFlag: 'baskent_kul_oldu',
      chainGroup: 'shattered_continent',
      priority: 600,
      questionVariations: [
        'Başkent günlerce yandı. Milyonlarca masum öldü. Kıta medeniyeti yüz yıl geriye gitti. Yıkıntıların üzerine kemiklerden bir taht kurdun.',
      ],
      choices: [
        Choice(
          textVariations: ['Karanlık saltanatını başlat'],
          statEffects: {},
          statLabel: 'Oyun Sonu',
          setsFlag: 'isDead',
          deathReason: 'Tarih seni "Kıyamet Getiren" olarak anacak. Kemiklerden tahtında, sessiz ve karanlık bir çağın kapısını araladın. [OYUN BİTTİ]',
          outcomeText: 'Kıta harabeye döndü. Sen tahtta oturuyorsun. Sessizlik içinde galip — ama galibiyetin bedeli neydi?',
        ),
      ],
    ),
    
    GameEvent(
      id: 'p4_final_kaos_durdu',
      title: 'Deliyi Bağlamak',
      triggerAge: 53,
      baseAge: 53,
      requiresFlag: 'kaosu_durdur',
      chainGroup: 'shattered_continent',
      priority: 600,
      questionVariations: [
        'Şehir kurtuldu. Deli Mehmet bunu asla unutmayacak. Başkentin hakimi oldun ama her an patlamaya hazır iki müttefik ile yaşıyorsun.',
      ],
      choices: [
        Choice(
          textVariations: ['Huzurlu bir emeklilik dile'],
          statEffects: {},
          statLabel: 'Oyun Sonu',
          setsFlag: 'isDead',
          deathReason: 'Kıtayı yıkımdan kurtardın ama ömrün bu gerginliğe yetmedi. Yatağında huzurla can verdin. [OYUN BİTTİ]',
          outcomeText: 'Şehir ayakta. İnsanlar seni "Kurtarıcı" diye andı. Yeterliydi.',
        ),
      ],
    ),

    GameEvent(
      id: 'p4_final_kaos_ihanet',
      title: 'Kanlı İhanet',
      triggerAge: 53,
      baseAge: 53,
      requiresFlag: 'son_dakika_ihaneti',
      chainGroup: 'shattered_continent',
      priority: 600,
      questionVariations: [
        'Müttefiklerin kılıçtan geçirildi, tüm ordu sana kaldı. Kıtayı ihanetle ele geçirdin. Tahtın tamamen kan üzerine kurulu.',
      ],
      choices: [
        Choice(
          textVariations: ['İhanetin meyvelerini topla'],
          statEffects: {},
          statLabel: 'Oyun Sonu',
          setsFlag: 'isDead',
          deathReason: 'Adrian topraklarını tek bir sancak altında topladın ama etrafında hiç dost kalmadı. İhanetin gölgesinde bir efsanesin. [OYUN BİTTİ]',
          outcomeText: 'Taht sana kaldı. Yalnızsın. Ama taht senin.',
        ),
      ],
    ),

    // =========================================================================
    // H1 EKSİK YOLLAR: DÜZEN ve KENDİ TAHT
    // =========================================================================
    GameEvent(
      id: 'p4_duzen_baris',
      title: 'Soğuk Barış',
      triggerAge: 52,
      baseAge: 52,
      requiresFlag: 'ittifak_duzen',
      chainGroup: 'shattered_continent',
      priority: 510,
      questionVariations: [
        'Savaşı taktikle kazandınız. Gönülçelen Ahmet rakip tüm soylu ailelerin aynı gece öldürülmesi fermanını imzalatmak istiyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Fermanı imzala'],
          statEffects: {'zalimlik': 5, 'politik': 3},
          statLabel: 'Kanlı Barış',
          setsFlag: 'soylu_katliami',
          outcomeText: 'Saray katipleri geceye yayıldı. Şafak sökerken yüzlerce soylu ailesinden tek kişi kalmamıştı.',
        ),
        Choice(
          textVariations: ['Masumları gizlice kaçır'],
          statEffects: {'onur': 5, 'kurnazlik': 5},
          statLabel: 'Gizli Merhamet',
          setsFlag: 'masumlari_kacir',
          outcomeText: 'Fermanı imzaladın ama güvendiğin adamlar geceye yayılarak çocukları gizli kapıdan çıkardı.',
        ),
        Choice(
          textVariations: ["Ahmet'i tutuklat"],
          statEffects: {'onur': 10, 'liderlik': 5},
          statLabel: 'Onurlu Karşı Çıkış',
          reqStats: {'onur': 5},
          setsFlag: 'ahmeti_tutukla',
          outcomeText: '"Ben bir askerim, bebek katili değil!" İttifak o an parçalandı.',
        ),
      ],
    ),
    GameEvent(
      id: 'p4_kendi_taht_savasi',
      title: 'Dünyaya Karşı Tek Başına',
      triggerAge: 52,
      baseAge: 52,
      requiresFlag: 'kendi_tahtin',
      chainGroup: 'shattered_continent',
      priority: 510,
      questionVariations: [
        'Kendi krallığını ilan ettin. Tüm lordlar birleşti. Ana kalen kuşatıldı, erzak bitti, surlar yıkılmak üzere.',
      ],
      choices: [
        Choice(
          textVariations: ['Yasaklı silahları kullan'],
          statEffects: {'acimasizlik': 5, 'kurnazlik': 5},
          statLabel: 'Yeşil Cehennem',
          setsFlag: 'yasak_silah',
          outcomeText: 'İnsan etini eriten yeşil alevler kuşatmayı dağıttı.',
        ),
        Choice(
          textVariations: ['7 şampiyona tek başına meydan oku'],
          statEffects: {'yigitlik': 15},
          statLabel: 'Efsanevi Düello',
          setsFlag: 'efsanevi_duello',
          outcomeText: 'Kılıcını yukarı kaldırdın: "Lordlarınızın en iyisini gönderin!"',
        ),
        Choice(
          textVariations: ['Kankusturan Emir ile karanlık pakt kur'],
          statEffects: {'hirs': 10, 'zalimlik': 5},
          statLabel: 'Karanlık Pakt',
          reqStats: {'hirs': 4},
          setsFlag: 'karanlik_pakt',
          outcomeText: "Emir'in siyah sancaklı ordusu ufukta belirdi. Bedelini sonra ödeyeceksin.",
        ),
      ],
    ),
    // H1 FAZ 3 — Düzen Yolu
    GameEvent(
      id: 'p4_final_duzen_katl',
      title: 'Kanlı Barış',
      triggerAge: 53,
      baseAge: 53,
      requiresFlag: 'soylu_katliami',
      chainGroup: 'shattered_continent',
      priority: 600,
      questionVariations: ['O gece yüzlerce masum öldü. Kıta korkuya dayalı barışa girdi. Demir yumrukla sarsılmaz hükümet kuruldu.'],
      choices: [Choice(textVariations: ['Karanlık mirasını kabul et'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: '"Gaddar Kral ama Kusursuz Kurucu" olarak yazdın tarihe. 50 yıl süren korkuya dayalı barış mirası. [OYUN BİTTİ]')],
    ),
    GameEvent(
      id: 'p4_final_duzen_kacir',
      title: "Geleceğin Umudu",
      triggerAge: 53,
      baseAge: 53,
      requiresFlag: 'masumlari_kacir',
      chainGroup: 'shattered_continent',
      priority: 600,
      questionVariations: ["Ahmet fark etmedi. Yıllar sonra kurtardığın çocuklar seni 'Gizli Kurtarıcı' olarak buldu."],
      choices: [Choice(textVariations: ['Mirasını sessizce bırak'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Günahları üstlendin, masumları kurtardın. Tarih yüzünü bilmedi ama kurtardıkların adını fısıldadı. [OYUN BİTTİ]')],
    ),
    GameEvent(
      id: 'p4_final_duzen_tutukla',
      title: 'Parçalanan İttifak',
      triggerAge: 53,
      baseAge: 53,
      requiresFlag: 'ahmeti_tutukla',
      chainGroup: 'shattered_continent',
      priority: 600,
      questionVariations: ["İttifak dağıldı, yeni iç savaş başladı. Onurun lekesiz ama barış şansını kendi ellerinle yok ettin."],
      choices: [Choice(textVariations: ['Son ana kadar savaş'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Onur için her şeyi göze aldın. Kıta kan içinde kaldı ama adın temiz geçti tarihe. [OYUN BİTTİ]')],
    ),
    // H1 FAZ 3 — Kendi Taht Yolu
    GameEvent(
      id: 'p4_final_kendi_yasak',
      title: 'Yeşil Cehennem',
      triggerAge: 53,
      baseAge: 53,
      requiresFlag: 'yasak_silah',
      chainGroup: 'shattered_continent',
      priority: 600,
      questionVariations: ['Düşman eridi, kuşatma bitti. Ama toprak yüzlerce yıl zehirlendi. "Deli Büyücü-Kral" olarak lanetlendin.'],
      choices: [Choice(textVariations: ['Lanetli tahtında yalnız otur'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Kazandın ama zehirli topraklarda yalnız bir kral oldun. Halk korkuyla boyun eğdi. [OYUN BİTTİ]')],
    ),
    GameEvent(
      id: 'p4_final_kendi_duello',
      title: "Efsanenin Doğuşu",
      triggerAge: 53,
      baseAge: 53,
      requiresFlag: 'efsanevi_duello',
      chainGroup: 'shattered_continent',
      priority: 600,
      questionVariations: ['5 şampiyonu öldürdün. 6. kılıcı göğsüne sapladı. Ölürken düşman lordlar bile saygıyla eğildi. Adın bin yıl şarkılarda yaşayacak.'],
      choices: [Choice(textVariations: ['Son nefesini zaferle ver'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Asla yenilmemiş gibi ölüm meydanında yıkıldın. Bin yıl boyunca ozanlar destanını söyledi. [OYUN BİTTİ]')],
    ),
    GameEvent(
      id: 'p4_final_kendi_pakt',
      title: 'Gölgelerin Efendisi',
      triggerAge: 53,
      baseAge: 53,
      requiresFlag: 'karanlik_pakt',
      chainGroup: 'shattered_continent',
      priority: 600,
      questionVariations: ["Emir'in ordusu kurtardı. Tahtında kaldın ama her köşede siyah sancaklar var. Görünürde Kral, gerçekte Emir'in kuklası."],
      choices: [Choice(textVariations: ['Gölgede yaşamayı kabul et'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'İktidarını ruhunun bedeli ile korudun. Taht senindir ama zincirlerin görünmez. [OYUN BİTTİ]')],
    ),

    // =========================================================================
    // H2: SON KIŞ — FAZ 2 ve FAZ 3
    // =========================================================================
    GameEvent(
      id: 'p4_h2_kirilan_kilic',
      title: 'Kırılan Kılıç',
      triggerAge: 58,
      baseAge: 58,
      requiresFlag: 'son_sefer',
      chainGroup: 'h2_son_kis',
      priority: 510,
      questionVariations: [
        'Karlı savaş meydanında öne çıktın. Sesi askerlerine ulaştırmak için haykırdın. Bir an her şey durdu — kalbine balta saplanmış gibi bir ağrı. Kılıç elinden düştü. Dizlerinin üzerine çöküyorsun. Genç düşman komutanı önünde durdu, aşağıdan baktı:\n\n"Efsane buraya kadarmış ihtiyar."\n\nEtrafta karlı toprak. Arkanda askerlerinin gözleri. Hâlâ bir nefes kaldı.',
        'On binlerce karlı kış geçirmiştin ama bu soğuk içindeydi. Savaş meydanında öne atılırken göğsün sıkıştı — beklenmedik, acımasız. Kılıç yere düştü. Çöktün.\n\nGenç bir komutan yaklaştı. Yirmi yaşında bile değildir. Hançerini tuttu: "İhtiyar, hâlâ kalkacak mecalin var mı?"\n\nSon bir karar.',
      ],
      choices: [
        Choice(textVariations: ['Son gücünle ayağa kalk ve kafa tut'], statEffects: {'yigitlik': 10}, statLabel: 'Ayakta Ölüm', setsFlag: 'ayakta_olum', outcomeText: 'Yerden hançer kaptın. Titreyen bacaklarınla doğruldun. Genç komutan bir adım geri attı — gözlerinde korku belirdi. Efsaneler ölmez, sadece diz çöker. Sen diz çökmedin.'),
        Choice(textVariations: ['Orduna geri çekilme emri ver'], statEffects: {'liderlik': 10, 'onur': 5}, statLabel: 'Fedakarlık', setsFlag: 'fedakarlik_olumu', outcomeText: 'Son nefesinle "Geri çekilin!" diye bağırdın. Sesinde hiç çatlama yoktu. Ordun güvene çekilirken sen tek başına kaldın. Bir komutan böyle ölür.'),
        Choice(textVariations: ['Komutanı uçuruma çek'], statEffects: {'vahset': 10, 'kaos': 5}, statLabel: 'Körlük', setsFlag: 'beraber_olum', outcomeText: 'Zırhından yakaladın. Çığlıklarınız birbirine karıştı. İkiniz birlikte uçurumun kenarından aştınız. İki ordu donup baktı — komutansız kaldı her ikisi de.'),
      ],
    ),
    GameEvent(
      id: 'p4_h2_sessiz_oda',
      title: 'Sessiz Oda',
      triggerAge: 58,
      baseAge: 58,
      requiresFlag: 'tahti_devret',
      chainGroup: 'h2_son_kis',
      priority: 510,
      questionVariations: [
        'Öksürük mendili kırmızıya boyuyor. Hekimler konuşmaktan kaçınıyor. Yatakta yatıyorsun — gözlerin yarı açık, nefes ağır. Varisin içeri girdi, kapıyı kilitledi. Döndü, yüzündeki saygı yerini başka bir şeye bırakmıştı.\n\n"Yıllarca senin kurallarınla boğuldum. Fırsatların hepsini sen aldın. Sen ölür ölmez her şeyi yıkacağım. Müttefiklerini de."\n\nGözlerin henüz kapanmamış.',
        'Son birkaç gündür ziyaretçi sayısı azaldı. Sadece varisin her gün geliyor — giderek daha uzun kalan, daha az konuşan ziyaretler. Bu gece kapıyı kilitledi.\n\n"Beni küçük gördüğünü düşündüm mü? Her gün. Şimdi sıra bende."\n\nElleri titriyor ama gözleri kararlı. Hâlâ bir hamle yapabilirsin.',
      ],
      choices: [
        Choice(textVariations: ['Son gücünle yataktan fırla, boğazına yapış'], statEffects: {'guc': 5, 'vahset': 5}, statLabel: 'Kanlı Döşek', setsFlag: 'varisi_oldur', outcomeText: 'Yataktan fırladın — hasta değildin artık, sadece öfkeliydin. Parmaklarınla boğazına yapıştın. Haykırdı. Ama sesini duyan olmadı. İkisi de sabah bulundu.'),
        Choice(textVariations: ['Gülümse ve kaderi kabul et'], statEffects: {'onur': 10}, statLabel: 'Huzurlu Çöküş', setsFlag: 'kaderi_kabul', outcomeText: 'Gülümseyerek gözlerini kapattın. Bu dünya artık senin sorunun değil. Dışarıdaki fırtınaları duyamıyorsun. Huzur — bunu hak ediyordun.'),
        Choice(textVariations: ['Sadık muhafızına gizli işaret ver'], statEffects: {'kurnazlik': 10}, statLabel: 'Stratejik Ölüm', setsFlag: 'gizli_vasiyet', outcomeText: 'Konuşamazdın ama köşedeki dilsiz muhafızın gözleri anladı. On yıldır seninle yürüdü. Bu işareti yıllar önce öğretti ona. Varisini bir sonraki sabah bulamadılar.'),
      ],
    ),
    GameEvent(
      id: 'p4_h2_sonsuzluk',
      title: 'Sonsuzluğun Bedeli',
      triggerAge: 58,
      baseAge: 58,
      requiresFlag: 'kara_buyu',
      chainGroup: 'h2_son_kis',
      priority: 510,
      questionVariations: [
        'Yeraltı zindanında meşaleler titriyor. Kan kokusu duvarlardan geliyor. Büyücü başı öne eğildi:\n\n"Ölmek istemiyorsun. Sana 20 yıl daha gençlik vereceğiz. Ama karşılığında seni en çok seven kişinin ruhunu bu kuyuya atmalısın."\n\nKapı açıldı. En eski dostun zincirlerle içeri getirildi. Gözlerinde korku değil — güven var. Sana güveniyor.',
        'Kara büyü için bedel netti. Büyücü sözleşmeyi uzattı: gençlik ve yaşam, karşılığında en değerli ruh.\n\nDostun köşede diz çökmüş. "Ne yapılacağını bilmiyorum ama senin istediğin her şeyi yaparım" dedi. Yıllar önce savaşta seni sırtında taşımıştı.\n\nKuyu bekliyor. Karar senin.',
      ],
      choices: [
        Choice(textVariations: ['Dostunu kuyuya it — yaşam her şeyin önünde'], statEffects: {'acimasizlik': 15, 'zalimlik': 10}, statLabel: 'Karanlık Diriliş', setsFlag: 'rituel_tamamlandi', outcomeText: 'Yaşama arzun her şeyin önüne geçti. Dostunun çığlığı kesilirken sen havuzdan yeniden doğdun.'),
        Choice(textVariations: ['Büyücüleri kuyuya at'], statEffects: {'yigitlik': 10, 'kaos': 5}, statLabel: 'Son Savaş', setsFlag: 'buyuculeri_oldur', outcomeText: '"Bu kadarı fazla!" Büyücü başını kan havuzuna fırlattın. Mağara çökmeye başladı.'),
        Choice(textVariations: ['İksiri reddet, insan gibi öl'], statEffects: {'onur': 20}, statLabel: 'Onurlu Ölüm', setsFlag: 'insan_gibi_ol', outcomeText: "Dostunun zincirlerini çözdün. Oracıkta yere yığıldın. Gözlerinde huzur vardı."),
      ],
    ),
    // H2 FAZ 3
    GameEvent(id: 'p4_h2_f_ayakta', title: 'Efsanenin Vedası', triggerAge: 59, baseAge: 59, requiresFlag: 'ayakta_olum', chainGroup: 'h2_son_kis', priority: 600, questionVariations: ['Hançeri düşmanın zırhına saplarsın ama onun kılıcı kalbini deler. Asla diz çökmezsin. Savaş meydanında dimdik son nefes.'], choices: [Choice(textVariations: ['Destansı ölüme razı gel'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Ayakta öldün. Asla diz çökmedin. Yiğitlik efsanesi olarak tarihe geçtin. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h2_f_fedakar', title: 'Kanlı Siper', triggerAge: 59, baseAge: 59, requiresFlag: 'fedakarlik_olumu', chainGroup: 'h2_son_kis', priority: 600, questionVariations: ['Ordun güvenle geri çekilirken sen yüzlerce askerin ortasında kaldın. Onlarca mızrak saplandı. Hepsine kalkan oldun.'], choices: [Choice(textVariations: ['Fedakarlığını tamamla'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Ordunun önüne kalkan oldun. Fedakar ölümünle askerlerini kurtardın. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h2_f_beraber', title: 'Kör Düğüm', triggerAge: 59, baseAge: 59, requiresFlag: 'beraber_olum', chainGroup: 'h2_son_kis', priority: 600, questionVariations: ['İkiniz birlikte dipsiz uçuruma düştünüz. Her iki ordu lidersiz kaldı. Yıllarca sürecek kaotik kavga başladı.'], choices: [Choice(textVariations: ['Düşmanı cehennemle beraber götür'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Düşman komutanı seninle yok oldu. Kıta kanlı kaosa sürüklendi. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h2_f_varisi', title: 'Kanlı Döşek', triggerAge: 59, baseAge: 59, requiresFlag: 'varisi_oldur', chainGroup: 'h2_son_kis', priority: 600, questionVariations: ['Sabah muhafızlar seni ve boğduğun varisi yatakta cansız buldu. Taht kavgaları başladı. Ama son nefesinde ihaneti boğmuşsun.'], choices: [Choice(textVariations: ['İhanetle son bul'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'İhaneti boğdun ama kendin de döşekte can verdin. Son kararlılığın mirasdır. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h2_f_kaderi', title: 'Huzurlu Çöküş', triggerAge: 59, baseAge: 59, requiresFlag: 'kaderi_kabul', chainGroup: 'h2_son_kis', priority: 600, questionVariations: ['Gözlerini kapattın. Yüzünde huzur var. Varisin karanlığa sürüklüyor ama sen acılarından kurtulmuş sükunete ermişsin.'], choices: [Choice(textVariations: ['Huzurla git'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Dünya artık senin omuzlarında değil. Bu son kışın huzurlu sonu. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h2_f_gizli', title: "Gölgeden Yöneten", triggerAge: 59, baseAge: 59, requiresFlag: 'gizli_vasiyet', chainGroup: 'h2_son_kis', priority: 600, questionVariations: ['Sen son nefesi verirken muhafız varisi sessizce öldürdü. Gizli konsey kıtayı yönetmeye devam etti. Kurnazlık dehan ölümü bile yenmiştir.'], choices: [Choice(textVariations: ['Stratejik mirasını kabul et'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Ölümünden bile strateji çıkardın. Gizli vasiyetin kıtayı korudu. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h2_f_rituel', title: 'Karanlık Diriliş', triggerAge: 59, baseAge: 59, requiresFlag: 'rituel_tamamlandi', chainGroup: 'h2_son_kis', priority: 600, questionVariations: ["Dostunun çığlıkları kesilirken 20 yaşında güçlü bedenle havuzdan çıktın. Ama gözlerin simsiyah. Ruhun ölmüş, bedenin lanetlenmiş."], choices: [Choice(textVariations: ['Canavarın yoluna gir'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'İnsanlığını kaybettin, canavarın doğdu. Yüzyıl boyunca kıtayı kanlı yönetecek ölümsüz efsane. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h2_f_buyucu', title: 'Son Savaş', triggerAge: 59, baseAge: 59, requiresFlag: 'buyuculeri_oldur', chainGroup: 'h2_son_kis', priority: 600, questionVariations: ['Büyücü liderini öldürünce mağara çöktü. Son demlerini karanlık zindanda mahlukatlarla savaşarak geçirdin. Cesedin asla bulunamadı.'], choices: [Choice(textVariations: ['Karanlığa dal'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Sadece mitler anlatıldı. Cesedin asla bulunmadı. Yeraltından çıkan efsanevi korku hikayesi oldun. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h2_f_insan', title: 'Tozdan Toza', triggerAge: 59, baseAge: 59, requiresFlag: 'insan_gibi_ol', chainGroup: 'h2_son_kis', priority: 600, questionVariations: ['Dostuna gülümseyerek yere yığıldın. Hastalığın seni aldı. Ama onurun, ruhun ve insanlığın lekesizdir. Koca kıta aylarca yas tuttu.'], choices: [Choice(textVariations: ['İnsan olarak son bul'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Tozdan geldin, onurla toza döndün. Halk seni asıl Kral olarak andı. [OYUN BİTTİ]')]),

    // =========================================================================
    // H3: SON VASİYET — FAZ 2 ve FAZ 3
    // =========================================================================
    GameEvent(
      id: 'p4_h3_kanli_tac',
      title: 'Kanlı Taç Giyme',
      triggerAge: 60,
      baseAge: 60,
      requiresFlag: 'guc_varisi',
      chainGroup: 'h3_son_vasiyet',
      priority: 510,
      questionVariations: [
        'Vasiyetini noterin sesi titrerek okudu. Büyük oğlun ayağa kalktı. Tacı elinden aldı — kimse izin vermemişti. Başına koydu. Döndü muhafızlara:\n\n"Kardeşlerimin hepsini avluda idam edin."\n\nDiğer çocukların olduğu yerde dondu. Sana baktılar. Hâlâ konuşabilirsin. Hâlâ müdahale edebilirsin. Ama bu karar tahtın rengi.',
        'Büyük oğlun beklemiyordu. Vasiyet okunmadan önce adımını attı. Taçı aldı, başına koydu. Sesi soğuktu:\n\n"Ben artık kral olduğuma göre, rakip varis kabul etmiyorum. Kardeşlerim avluda toplanacak."\n\nKüçükler ağlamıyor, sadece sana bakıyor. Bu senin kurduğun hanedan.',
      ],
      choices: [
        Choice(textVariations: ['Sessiz kal ve infaza izin ver'], statEffects: {'zalimlik': 5}, statLabel: 'Demir Miras', setsFlag: 'kardes_katliami', outcomeText: 'Ellerini masanın üstünde kavuşturdun. Avludan sesler yükseldi. Sonra kesildi. Büyük oğlun seni inceledi — gözlerinde kabul vardı. Taht sarsılmazdı. Ama hiçbir zaman tamir edilemeyecek bir şey kırılmıştı.'),
        Choice(textVariations: ['Araya gir ve küçükleri koru'], statEffects: {'onur': 10, 'liderlik': 5}, statLabel: 'Babaya Karşı Oğul', setsFlag: 'babaya_karsi_ogul', outcomeText: '"Ben daha ölmedim!" Kılıcını çekip kardeşlerinin önüne geçtin. Büyük oğlun dondu. Sonra gülümsedi, ama gülüşü soğuktu. "Tamam baba. Bu sefer." dedi. Bu sefer.'),
        Choice(textVariations: ["Oğlunun sana da suikast planladığını anla"], statEffects: {'kurnazlik': 10}, statLabel: 'Zehirli Taht', setsFlag: 'krala_suikast', outcomeText: "Oğlunun gözlerinde sana yönelik sinsi bakışı fark ettin — kardeşler infaz edilmeden önce sıra sana gelecekti. Önce davranmalısın. Bu oyunu sen de oynayabilirsin."),
      ],
    ),
    GameEvent(
      id: 'p4_h3_parcalanmis',
      title: 'Parçalanmış Harita',
      triggerAge: 60,
      baseAge: 60,
      requiresFlag: 'bolunmus_krallik',
      chainGroup: 'h3_son_vasiyet',
      priority: 510,
      questionVariations: [
        'Noterın sesi kesilmişti ki ortanca oğlun ayağa fırladı. Haritada parmağını limanın üzerine bastırdı: "Bu şehir benim hakkım!"\n\nAbisi dönmeden hançeri çekti. Konsey salonunda kılıçlar çekildi. Kapılar kapandı.\n\nSen masanın başında oturuyorsun. Bu senin kurallarınla kurulmuş salon. Ne yaparsın?',
        'Üçe böldün. Hepsini memnun etmeye çalıştın. Ama harita üzerindeki sınırlar henüz kurumadan iç çatışma başladı.\n\nLiman şehri meselesinde ortanca oğlun hançerini çekti. Abisi kılıcını. Salon dondu.\n\nBu evlatları sen yetiştirdin. Şimdi birbirlerine bakıyorlar ama sana bekliyorlar.',
      ],
      choices: [
        Choice(textVariations: ['Bırak savaşsınlar'], statEffects: {'vahset': 5}, statLabel: 'Vahşi Güç', setsFlag: 'salonda_savas', outcomeText: '"Güçlü olan hak ettiğini alsın!" Kollarını kavuşturup izledin.'),
        Choice(textVariations: ['İsyan edeni oracıkta infaz et'], statEffects: {'acimasizlik': 10, 'kurnazlik': 5}, statLabel: 'Demir Otorite', setsFlag: 'isyanci_evlat_olumu', outcomeText: 'Gizli muhafızlara işaret verdin. Ok yağmuru. Bir evladın yerde yatıyordu.'),
        Choice(textVariations: ['Haritayı yak ve konsey kur'], statEffects: {'onur': 15, 'politik': 10}, statLabel: 'Cumhuriyet', setsFlag: 'cumhuriyet_ilani', outcomeText: '"Krallık artık soylu meclisine aittir!" Haritayı alevlere attın.'),
      ],
    ),
    GameEvent(
      id: 'p4_h3_kuzeyin_pici',
      title: "Kuzeyin Piçi",
      triggerAge: 60,
      baseAge: 60,
      requiresFlag: 'surgun_varis',
      chainGroup: 'h3_son_vasiyet',
      priority: 510,
      questionVariations: [
        'Saray kapıları gıcırdayarak açıldı. İçeri giren adam, yıllar önce sürgüne gönderdiğin oğlundu. Üzerinde kurt postları — kuzeyden gelmiş, sert geçmiş. Yüzünde izler, gözlerinde mesafe.\n\nMeşru evlatların kılıçlarını çekti. "Bir vahşiye diz çökmeyiz!"\n\nSürgün oğlun sana baktı. Yıllar var aramızda, tek kelime yok.',
        'Haberi gönderen sendin. O da geldi.\n\nKurt postu giymiş, yara bere içinde, ama ayakta. Saray soylularının gözlerinde küçümseme, kılıçlar belinde. "Bu piç buraya ait değil."\n\nSürgün oğlun konuşmadı. Sadece sana baktı. Sen ne dersen o olacak.',
      ],
      choices: [
        Choice(textVariations: ['Kılıcını çekip onun yanında dur'], statEffects: {'yigitlik': 10, 'sadakat': 5}, statLabel: 'Kurtların Zaferi', setsFlag: 'surgunle_omuz_omuza', outcomeText: '"Ona boyun eğmeyen benim çeliğimle tanışır!" Baba ve oğul omuz omuza.'),
        Choice(textVariations: ['Onu kendi kaderine bırak'], statEffects: {'acimasizlik': 10}, statLabel: 'Kurtların Sofrası', setsFlag: 'kurtlar_sofrasi', outcomeText: '"Eğer tahtı istiyorsan bu salonu kendi kanınla temizle." Geri çekildin.'),
        Choice(textVariations: ['Sarayı havaya uçurmakla tehdit et'], statEffects: {'kaos': 10, 'kurnazlik': 5}, statLabel: "Delinin Tahtı", setsFlag: 'deliligin_tehdidi', outcomeText: "Üzerindeki simyacı patlayıcıları gösterdin: \"Diz çökün yoksa küllere hükmeder!\""),
      ],
    ),
    // H3 FAZ 3
    GameEvent(id: 'p4_h3_f_katliami', title: 'Demir Miras', triggerAge: 61, baseAge: 61, requiresFlag: 'kardes_katliami', chainGroup: 'h3_son_vasiyet', priority: 600, questionVariations: ['Avludan çocuklarının çığlıklarını dinledin. Krallık parçalanmadı. "Gaddar bir Baba ama mükemmel Kurucu" olarak tarihe geçtin.'], choices: [Choice(textVariations: ['Mirasını kabul et'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Kanlı mirası korudun. Tarihin en tartışmalı ama en kalıcı kurucularından biri oldun. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h3_f_babaogl', title: 'Baba ve Oğulun Kanı', triggerAge: 61, baseAge: 61, requiresFlag: 'babaya_karsi_ogul', chainGroup: 'h3_son_vasiyet', priority: 600, questionVariations: ["Kendi varinle kılıç kılıca geldin. Oğlunun kılıcı göğsünü deldi. Yere yığılırken küçük çocuklarının kaçtığını gördün. Yıllar sonra intikam için dönerler."], choices: [Choice(textVariations: ['Son nefesini ver'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Evladının kılıcıyla öldün ama geri kalanlarını kurtardın. Sülale devam eder. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h3_f_suikast', title: 'Zehirli Taht', triggerAge: 61, baseAge: 61, requiresFlag: 'krala_suikast', chainGroup: 'h3_son_vasiyet', priority: 600, questionVariations: ["Oğlun tahtta kan kusarak öldü. Sen hayatta ama güvenecek kimsen yok. Lanetli bir kral. Taht sana kaldı ama yalnızsın."], choices: [Choice(textVariations: ['Lanetli tahtını sürdür'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Evladın öldü, sen lanetli tahtında yalnız yaşlandın. Kimse sana güvenmedi. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h3_f_salon', title: 'Kül Olan Aile', triggerAge: 61, baseAge: 61, requiresFlag: 'salonda_savas', chainGroup: 'h3_son_vasiyet', priority: 600, questionVariations: ['Salon kan gölüne döndü. Üç çocuğun birbirini yaraladı, can verdiler. Sülalen o salonda yok oldu.'], choices: [Choice(textVariations: ['Yıkımı izle'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Kendi elinle kurduğun hanedanı parçaladın. Lordlar krallığı paylaştı. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h3_f_isyanci', title: 'Gözyaşı ve Çelik', triggerAge: 61, baseAge: 61, requiresFlag: 'isyanci_evlat_olumu', chainGroup: 'h3_son_vasiyet', priority: 600, questionVariations: ['Ortanca oğlunun cesedi yerde. Diğerleri korkuyla diz çöktü. Evlat acısı kalbini deldi ama krallık barışa girdi.'], choices: [Choice(textVariations: ['Acıyla son bul'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Evlat acısıyla yatağa düştün. Kısa süre sonra ardından gittin. Ama krallığın huzur içindeydi. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h3_f_cumhuriyet', title: "Cumhuriyetin Doğuşu", triggerAge: 61, baseAge: 61, requiresFlag: 'cumhuriyet_ilani', chainGroup: 'h3_son_vasiyet', priority: 600, questionVariations: ['Haritayı yakarak krallığı konseye devretti. Çocukların tüm unvanlarını kaybetti. Kıtada ilk meclis kuruldu.'], choices: [Choice(textVariations: ['Devrimci mirasını bırak'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Taçsız öldün ama en büyük mirasını bıraktın: özgür bir meclis. Adın yüzyıllarca anıldı. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h3_f_surgun', title: 'Kurtların Zaferi', triggerAge: 61, baseAge: 61, requiresFlag: 'surgunle_omuz_omuza', chainGroup: 'h3_son_vasiyet', priority: 600, questionVariations: ['Baba ve oğul omuz omuza salonla savaştınız. Sen yaralandın ama sürgün oğlun tahtı aldı. Soyun çok daha güçlü devam etti.'], choices: [Choice(textVariations: ["Oğlunun zaferini gör"], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Oğlunun tacı taktığını görünce gözlerini kapattın. Mücadelen meyve verdi. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h3_f_kurt', title: "Piçin Düşüşü", triggerAge: 61, baseAge: 61, requiresFlag: 'kurtlar_sofrasi', chainGroup: 'h3_son_vasiyet', priority: 600, questionVariations: ['Sürgün oğlun destansı savaştı ama yığıldı. Kendi kanından birini ölüme terk ettin. Krallık yozlaşmış soyluların eline geçti.'], choices: [Choice(textVariations: ['Pişmanlıkla son bul'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Oğlunu ölüme terk ettin. Bu vicdan azabıyla gözlerini kapattın. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h3_f_deli', title: "Delinin Tahtı", triggerAge: 61, baseAge: 61, requiresFlag: 'deliligin_tehdidi', chainGroup: 'h3_son_vasiyet', priority: 600, questionVariations: ["Patlayıcıları gören soylular diz çöktü. Oğlun tahta geçti. Sen kucağında patlayıcılarla tahtın yanında. Hiç kimse isyan etmeye cesaret edemedi."], choices: [Choice(textVariations: ['Kaos üzerine taht kur'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Terörle korunan efsane oldun. Kimsenin dokunamadığı deli kral. [OYUN BİTTİ]')]),

    // =========================================================================
    // H4: ZEHİRLİ JÜBİLE — FAZ 2 ve FAZ 3
    // =========================================================================
    GameEvent(
      id: 'p4_h4_kilitli_kapi',
      title: 'Kilitli Kapılar',
      triggerAge: 65,
      baseAge: 65,
      requiresFlag: 'kilitli_odada_katliam',
      chainGroup: 'h4_jubile',
      priority: 510,
      questionVariations: [
        'Şarap kadehini indirdiğinde midenin içine kor düştü. Zehir — bunu biliyorsun. Görüşün bulanıklaşıyor ama öfke, korkudan daha güçlü. Salon kapıları dışarıdan kilitlendi. Silahsızsın.\n\nParalı muhafızlar içeri girdi, kılıçlar çekik. Onlar bir cesede bakıyor — sen hâlâ burada yayaksın.\n\nSon hamlen ne?',
        'Zehirin etkisi hızlı oldu ama ölümcül değil — henüz. Görüşün kararıyor, ayakların titremeye başladı. Etrafına bak: tüm kapılar kilitli, silahlar sende değil, şamdanlar yanıyor.\n\nBu insanlar seni öldürmek için para aldı. Ne kadar vaktin var bilmiyorsun. Ama vaktin var.',
      ],
      choices: [
        Choice(textVariations: ['Kırık şişeyle başdanışmanı hedef al'], statEffects: {'yigitlik': 10, 'dayaniklilik': 5}, statLabel: 'Kuduz Kurt', setsFlag: 'haini_oldur', outcomeText: 'Kırık şarap şişesini kaptın. Kılıç darbelerini umursamadan haine atıldın — tek ağlamak istediğin şey sahte gülüşüydü. Yaralandın. Ama onu götürdün.'),
        Choice(textVariations: ['Şömineye koş ve salonu ateşe ver'], statEffects: {'kaos': 10, 'acimasizlik': 5}, statLabel: 'Ateşin Kralı', setsFlag: 'salonu_yak', outcomeText: '"Benimle birlikte siz de yanacaksınız!" Yanan kütükleri halıların üzerine tekmedin. Alevler çabuk büyüdü. Kapılar kilitliydi — içeriden de, dışarıdan da.'),
        Choice(textVariations: ['Kendi kalbine kırık cam sapla'], statEffects: {'onur': 15}, statLabel: 'Bükülmez İrade', setsFlag: 'kendi_olumunu_sec', outcomeText: '"Benim canımı siz alamazsınız!" Cam parçasını kalbine dayadın. Salon dondu. Paralı askerler ne yapacağını bilemedi. Ölümünü kendin seçmiştin — bu da son emrindir.'),
      ],
    ),
    GameEvent(
      id: 'p4_h4_krallar_vedasi',
      title: 'Kralların Vedası',
      triggerAge: 65,
      baseAge: 65,
      requiresFlag: 'onurlu_ve_lanetli',
      chainGroup: 'h4_jubile',
      priority: 510,
      questionVariations: [
        'Kadehi sonuna kadar içtin. Kendiliğinden. Yavaşça. Gözleri içeri dönük oturanlar ne yapacağını bilemedi. Tahtına yürüdün, oturdun. Nefes düzgün ama zaman daralıyor.\n\n"Ne yapmak istiyorsunuz?" diye sordun sakin bir sesle. Susmaya devam ettiler.\n\nBu son dakikalarda hangi kelimelerle hatırlanmak istiyorsun?',
        'Konsey bekliyordu ki yere yıkılasın. Ama sen kadehe bakıp içtin — sona kadar. Sonra masayı aşıp tahta gittin. Oturdun.\n\n"Konuşacaklarınız varsa şimdi konuşun" dedin. Sesten soğukluğu çıkartmak için yıllarca çalışmıştın. Bu son test.\n\nSon sözlerin hangi ağırlığı taşıyacak?',
      ],
      choices: [
        Choice(textVariations: ['Kıtaya yaklaşan gerçek düşmanı ifşa et'], statEffects: {'politik': 10, 'sadakat': 5}, statLabel: "Bilgeliğin Gölgesi", setsFlag: 'gizli_tehdit_ifsa', outcomeText: '"Siz benimle uğraşırken {enemy_lord_name}\'in varislerinin doğudan 50 bin kişiyle geldiğini görmediniz bile..." Suratları bembeyaz oldu.'),
        Choice(textVariations: ['Hazine dairesinin boş olduğunu söyle'], statEffects: {'kurnazlik': 10}, statLabel: 'Son Gülüş', setsFlag: 'hazine_bos', outcomeText: '"Uğruna beni öldürdüğünüz hazineyi dün gece denize döktürdüm. Sadece borçlar kaldı." Gözlerindeki çaresizliği izleyerek kahkaha attın.'),
        Choice(textVariations: ['İçlerindeki ihaneti haykır'], statEffects: {'kaos': 10, 'ikna': 5}, statLabel: 'Kaosun Mimarı', setsFlag: 'kisisel_yikim', outcomeText: 'Konsey başkanının eşi hakkındaki sırrı haykırdın. Konseyde kılıçlar çekildi.'),
      ],
    ),
    GameEvent(
      id: 'p4_h4_kurt_tuzagi',
      title: 'İhtiyar Kurdun Tuzağı',
      triggerAge: 65,
      baseAge: 65,
      requiresFlag: 'karsi_tuzak',
      chainGroup: 'h4_jubile',
      priority: 510,
      questionVariations: [
        'Plan haftalar öncesinden hazırdı. Panzehiri sabah içtin. Kadehe baktın, içtin — gülümseyerek. Şimdi beklediler.\n\nParmağını şıklattın. Vitray camlar kırıldı. Okçular tırmandı. Dışarıda {ally_lord_name}\'in gazileri sarayı sardı. Lordlar masadan fırlayıp diz çöktü.\n\nEllerinde silah, sende üstünlük. Şimdi nasıl kullanıyorsun bunu?',
        'Tuzak kurulmuştu. Sen sadece yemi koydun. Kadehe dudak değdirdin — içmedin ama izlettirdin. Sonra işaret verdin.\n\nOkçular, {ally_lord_name}\'in birliği, kilitli kapılar — hepsi aynı anda devreye girdi. Salon dondurulmuş gibiydi.\n\nYıllarca seni küçümseyen insanlar şimdi yerde diz çökmüş. Ne yapacaksın?',
      ],
      choices: [
        Choice(textVariations: ['Hepsini ok yağmurunda öldürt'], statEffects: {'zalimlik': 10, 'vahset': 5}, statLabel: 'Mutlak Diktatör', setsFlag: 'tum_konsey_oldu', outcomeText: '"Barış mı? Savaş daha yeni başlıyor!" El indirdin.'),
        Choice(textVariations: ['Sadece elebaşını öldür, diğerlerine boyun eğdir'], statEffects: {'liderlik': 10, 'acimasizlik': 5}, statLabel: 'Korku İmparatorluğu', setsFlag: 'korku_imparatorlugu', outcomeText: 'Tüccarın kafasını bizzat kestin. Kanı diğerlerin yüzüne fırlattın.'),
        Choice(textVariations: ['Hepsini zindana attır'], statEffects: {'onur': 10, 'politik': 5}, statLabel: 'Adaletin Kılıcı', setsFlag: 'zindan_hayati', outcomeText: '"Siz korkaksınız, ben ise kanunum." Hepsini ömür boyu zindana gönderdin.'),
      ],
    ),
    // H4 FAZ 3
    GameEvent(id: 'p4_h4_f_haini', title: 'Kuduz Kurt', triggerAge: 66, baseAge: 66, requiresFlag: 'haini_oldur', chainGroup: 'h4_jubile', priority: 600, questionVariations: ['Kırık şişeyi başdanışmanın boğazına saplarsın ama onlarca kılıç seni deler. Son nefesini kanlı zafer çığlığıyla verirsin.'], choices: [Choice(textVariations: ['Kanlı vedanı tamamla'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: '"Kuduz Kurt" olarak tarihe geçtin. Düşmanını götürdün ama kendin de onlarla gitti. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h4_f_yakin', title: 'Ateşin Kralı', triggerAge: 66, baseAge: 66, requiresFlag: 'salonu_yak', chainGroup: 'h4_jubile', priority: 600, questionVariations: ['Alevler hızla sardı. Zehirden değil alevlerde öldün. Sana tuzak kuran lordlar da seninle yandı.'], choices: [Choice(textVariations: ['Alev içinde son bul'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Kendinle birlikte düşmanlarını cehenneme götürdün. Alev ve zafer aynı anda. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h4_f_irade', title: 'Bükülmez İrade', triggerAge: 66, baseAge: 66, requiresFlag: 'kendi_olumunu_sec', chainGroup: 'h4_jubile', priority: 600, questionVariations: ['Kendi canını almak onları şoka soktu. İraden, ölümü ve düşmanların zaferini bile hiçe etti.'], choices: [Choice(textVariations: ['Onurlu vedanı tamamla'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: '"Asla düşman kılıcıyla ölmemiş" komutanın lekesiz efsanesi. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h4_f_tehdit', title: "Bilgeliğin Gölgesi", triggerAge: 66, baseAge: 66, requiresFlag: 'gizli_tehdit_ifsa', chainGroup: 'h4_jubile', priority: 600, questionVariations: ['Gerçek düşmanı duyunca suratları bembeyaz oldu. Sen tahtta son nefesini verirken onlar panik içinde bağırışıyordu.'], choices: [Choice(textVariations: ['Son sözünü söyle'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Bilgeliğin ölümü bile yendi. Son sözün kıtayı kurtardı. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h4_f_hazine', title: 'Son Gülüş', triggerAge: 66, baseAge: 66, requiresFlag: 'hazine_bos', chainGroup: 'h4_jubile', priority: 600, questionVariations: ['Hazineyi denize döktüğünü duyunca gözlerindeki çaresizliği izleyerek kahkaha attın. Zehir kalbini durdururken yüzünde alaycı gülüş kaldı.'], choices: [Choice(textVariations: ['Son gülerek git'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Son gülerek gittin. Son gülüş senindi. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h4_f_kaos', title: 'Kaosun Mimarı', triggerAge: 66, baseAge: 66, requiresFlag: 'kisisel_yikim', chainGroup: 'h4_jubile', priority: 600, questionVariations: ['Şahsi sırlar açığa çıkınca konseyde kılıçlar çekildi. Sen oturduğun yerden kendi kendini parçalamalarını keyifle izleyerek karanlığa karıştın.'], choices: [Choice(textVariations: ['Kaosun içinde son bul'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Son nefesini verirken konsey birbirini doğruyordu. Son eserindir: kusursuz kaos. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h4_f_diktat', title: 'Mutlak Diktatör', triggerAge: 66, baseAge: 66, requiresFlag: 'tum_konsey_oldu', chainGroup: 'h4_jubile', priority: 600, questionVariations: ['Tüm konsey öldü. Kıtanın yönetimi rakipsiz sana kaldı. Ama yetmişe dayanmışsın. Kanlı tahtında yapayalnız, herkesin nefret ettiği tiran.'], choices: [Choice(textVariations: ['Yalnız tahtında son bul'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Yatağında eceliyle öldün. Seni gömmek için bile adam bulmak zor oldu. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h4_f_korku', title: 'Korku İmparatorluğu', triggerAge: 66, baseAge: 66, requiresFlag: 'korku_imparatorlugu', chainGroup: 'h4_jubile', priority: 600, questionVariations: ['Kalan lordlar kanlar içinde ayaklarına kapandı. Kırbaca dayalı mükemmel nizam kuruldu.'], choices: [Choice(textVariations: ['Mükemmel mirasını bırak'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Korkudan titreyen ama mükemmel bir devlet bıraktın. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h4_f_zindan', title: 'Adaletin Kılıcı', triggerAge: 66, baseAge: 66, requiresFlag: 'zindan_hayati', chainGroup: 'h4_jubile', priority: 600, questionVariations: ['Kan dökmek yerine hukuku uyguladın. Adalet ve sarsılmaz ilkelerin sembolü oldun.'], choices: [Choice(textVariations: ['Adaletle son bul'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Halkının duaları eşliğinde gözlerini huzur içinde kapattın. Adaletin en büyük efsanesi. [OYUN BİTTİ]')]),

    // =========================================================================
    // H5: AKBABALARIN DANSI — FAZ 2 ve FAZ 3
    // =========================================================================
    GameEvent(
      id: 'p4_h5_kanli_kosk',
      title: 'Kanlı Köşk',
      triggerAge: 55,
      baseAge: 55,
      requiresFlag: 'kosk_baskini',
      chainGroup: 'h5_akbabalar',
      priority: 510,
      questionVariations: [
        'Kapıyı tekmeyle kırdın. Ahşap parçalandı. Generaller harita başında durdu — şarap kaseleri hâlâ ellerinde. Seni görünce yüzleri bembeyaz oldu. Ama kılıçları bellerinde.\n\nBunları sen yetiştirdin. Her birinin ilk savaşını sen ördün. Şimdi karşında duruyorlar.\n\nBirileri hamle yapacak. İlk hamle kimin olacak?',
        'Köşk bekliyordu ki gece gelirsin. Ama sen gündüzün tam ortasında geldin. Kapı çöktü. Içeri daldın.\n\nTaş gibi duruyorlar. Üç yüzü tanıyorsun — her birini kendi elinle komutan yaptın. Şimdi seni öldürmek için buluşmuşlar.\n\nEski bir üstat bunu nasıl çözer?',
      ],
      choices: [
        Choice(textVariations: ['Üçüne birden meydan oku'], statEffects: {'yigitlik': 15, 'dayaniklilik': 5}, statLabel: 'İhtiyar Aslan', setsFlag: 'tek_basina_savas', outcomeText: '"Dışarı çıkın, bu benim meselem!" Kendi yetiştirdiğin üç canavarla ölümüne karşı karşıya geldin. Ellerindeki kılıçlar aynı anda yükseldi. Ama tereddüt ettiler — yetiştiren bir adamın gözleri bunlardı.'),
        Choice(textVariations: ['Açgözlülüklerini kullan'], statEffects: {'kurnazlik': 10, 'hirs': 5}, statLabel: "Köpeklerin Savaşı", setsFlag: 'hirs_tuzagi', outcomeText: '"İkinizi öldüren kişiye krallığımın yarısını vereceğim." Açgözlülükleri tetiklendi. İkisi birbirine baktı — ve kılıçlar yana döndü. Yetiştirdiğin canavarları birbirine kırdırdın.'),
        Choice(textVariations: ['Köşkü üzerlerine yıktır'], statEffects: {'acimasizlik': 10, 'kaos': 5}, statLabel: 'Külden İhanet', setsFlag: 'kosku_yak', outcomeText: 'Kapıları zincirlettin, köşkü içindekilerle beraber ateşe verdin. Pencereden baktın. Hiçbiri çıkamadı. Yıllarca emek verdiğin insanlar küle döndü — ve sen döndün.'),
      ],
    ),
    GameEvent(
      id: 'p4_h5_zehirli_sozler',
      title: 'Zehirli Sözler',
      triggerAge: 55,
      baseAge: 55,
      requiresFlag: 'entrika_agi',
      chainGroup: 'h5_akbabalar',
      priority: 510,
      questionVariations: [
        'Üçünü de ayrı ayrı çağırdın. Kapıları kapattın. Her birine farklı bir yalan söyledin:\n\n"İkincisi seni zehirleyecek."\n"Üçüncüsü eşinle yatıyor."\n"Diğer ikisi suikast kuruyor."\n\nŞimdi odanda oturuyorsun. Saray koridorlarında adımlar duyuldu. Generaller hareket etti. Paranoya tavan yaptı — ve sen sadece bekliyorsun.',
        'Entrika basitti: gerçeği olmayan bir gerçek gibi anlat. Her birine başkasının planını söyledin. Hiçbiri diğerine güvenemez artık.\n\nOnlar birbirini izlerken sen ne yapıyorsun? Doğru hamle beklemeyi bilmek.',
      ],
      choices: [
        Choice(textVariations: ['Geceyi bekle ve izle'], statEffects: {'kurnazlik': 10, 'politik': 5}, statLabel: 'Akrep Yuvası', setsFlag: 'sessizce_izle', outcomeText: 'Odana çekildin. Nifak tohumlarının kanlı filizlenmesini bekledin.'),
        Choice(textVariations: ['Ordularını sınır uçlarına gönder'], statEffects: {'liderlik': 10}, statLabel: 'Parçalanmış Güç', setsFlag: 'ordulari_bol', outcomeText: 'Şüphelerinden faydalanıp ordularını uç sınırlara çektin. Güçleri bölündü.'),
        Choice(textVariations: ['Suçu danışmanına at'], statEffects: {'zalimlik': 10, 'kurnazlik': 5}, statLabel: "Zalimin Gölgesi", setsFlag: 'gunah_kecisi', outcomeText: 'Generaller yalanı fark etmek üzereydi. Başdanışmanı suçladın, kafasını kestirdin.'),
      ],
    ),
    GameEvent(
      id: 'p4_h5_yataktaki_kurt',
      title: 'Yataktaki Kurt',
      triggerAge: 55,
      baseAge: 55,
      requiresFlag: 'sahte_kom_tuzagi',
      chainGroup: 'h5_akbabalar',
      priority: 510,
      questionVariations: [
        'Gözlerini kapalı tutuyordun. Nefesini ölüm gibi ağır aldın. Kapı yavaşça açıldı. Kimdi, biliyordun — ayak sesinden tanıdın. Elinde zehirli kadeh.\n\nDışarıdan silah sesi yükseldi. Diğer iki general şehre girmiş.\n\nAma o içeride, seni ölü sanıyor. Bu bir saniye, tek fırsat.',
        'Aylardır bu anı bekliyordun. Gözlerin kapalı, nefes yavaş, hareketsiz. İçeri giren general fısıldadı: "Hızlı ve sessiz biter."\n\nKadeh elindeydi. Ama sen hâlâ hayattasın. Ve dışarıda savaş başladı — tuzağın bir parçası mı, planın dışında mı?\n\nŞimdi ne yaparsın?',
      ],
      choices: [
        Choice(textVariations: ['Yataktan fırlayıp boğazına yapış'], statEffects: {'guc': 10, 'vahset': 5}, statLabel: 'Zehirli Boğaz', setsFlag: 'zehri_icir', outcomeText: 'Battaniyeyi attın. Parmaklarını gırtlağına yapıştırdın. Kendi zehrini zorla yutturdun.'),
        Choice(textVariations: ['Gizli birliklerinle şehri temizle'], statEffects: {'kurnazlik': 10, 'liderlik': 5}, statLabel: 'Yeraltının Dişleri', setsFlag: 'gizli_ordu_saldirisi', outcomeText: 'Odadaki generali muhafızlara boğdurtun. Günlerdir beklettiğin sadık orduyu şehre saldın.'),
        Choice(textVariations: ['Kalk ve balkondan halka seslen'], statEffects: {'liderlik': 10, 'ikna': 5}, statLabel: 'Efsanenin Sesi', setsFlag: 'balkon_konusmasi', outcomeText: 'Generali etkisiz aldın. Kanlı cübbenle balkona çıktın: "Ben yaşıyorum!"'),
      ],
    ),
    // H5 FAZ 3
    GameEvent(id: 'p4_h5_f_aslan', title: 'İhtiyar Aslan', triggerAge: 56, baseAge: 56, requiresFlag: 'tek_basina_savas', chainGroup: 'h5_akbabalar', priority: 600, questionVariations: ['Kendi yetiştirdiğin üç canavarı kendi ellerinle biçtin. Bedeninde sayısız yara ama ayakta kalan sensin. "Asla yenilmeyen efsane" oldun.'], choices: [Choice(textVariations: ['Efsaneni tamamla'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Yaraların üzerindeyken kılıcını kınına soktun. Tarihin en büyük savaş tanrısı. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h5_f_kopek', title: "Köpeklerin Savaşı", triggerAge: 56, baseAge: 56, requiresFlag: 'hirs_tuzagi', chainGroup: 'h5_akbabalar', priority: 600, questionVariations: ['Generaller bir saniye düşünmeden kılıçlarını birbirlerine çevirdi. Son sağ kalan kan içinde diz çöküp krallığı istedi. Onun da boynunu sen vurdun.'], choices: [Choice(textVariations: ['Şeytani zekanı tamamla'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Kan dökmeden tüm hainleri temizledin. Şeytani zekan efsane stratejist olarak tarihe geçti. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h5_f_kul', title: 'Külden İhanet', triggerAge: 56, baseAge: 56, requiresFlag: 'kosku_yak', chainGroup: 'h5_akbabalar', priority: 600, questionVariations: ['En güvendiğin adamların çığlıkları ormanda yankılandı. Ordun zayıfladı ama acımasızlığın dillere destan oldu.'], choices: [Choice(textVariations: ['Korku imparatorluğunu kur'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Acımasızlığın krallığı korudu. Korku ile inşa edilen saltanat. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h5_f_akrep', title: 'Akrep Yuvası', triggerAge: 56, baseAge: 56, requiresFlag: 'sessizce_izle', chainGroup: 'h5_akbabalar', priority: 600, questionVariations: ['Gece yarısı saray koridorlarında suikastçılar çarpıştı. Üç general de birbirlerinin adamları tarafından öldürüldü. Ellerini kirletmeden krallığını korudun.'], choices: [Choice(textVariations: ['Entrika ustasının galibiyetini kutla'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Hiç kılıç çekmeden tüm hainleri temizledin. Tarihin en büyük entrika ustası olarak anıldın. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h5_f_bolen', title: 'Parçalanmış Güç', triggerAge: 56, baseAge: 56, requiresFlag: 'ordulari_bol', chainGroup: 'h5_akbabalar', priority: 600, questionVariations: ['Ordular sınır uçlarına dağıldı. Generaller isyan etmeyi unuttular. Ama askeri güç bölününce dış düşmanlara karşı zayıf düştün.'], choices: [Choice(textVariations: ['Acı taviziyle devam et'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'İç tehdidi giderdin ama dış tehdidin kapısını açtın. Acı tavizinle iç düzeni korudun. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h5_f_gunah', title: "Zalimin Gölgesi", triggerAge: 56, baseAge: 56, requiresFlag: 'gunah_kecisi', chainGroup: 'h5_akbabalar', priority: 600, questionVariations: ['Başdanışmanın masum başı avluya düştü. Generaller sadakatlerini yeniledi. Suçsuzu feda ederek büyük isyanı engelledin.'], choices: [Choice(textVariations: ['Makyavelist mirası kabul et'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Vicdanın sonsuza dek simsiyah kaldı ama krallık ayakta durdu. Makyavelist Prens. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h5_f_zehir', title: 'Zehirli Boğaz', triggerAge: 56, baseAge: 56, requiresFlag: 'zehri_icir', chainGroup: 'h5_akbabalar', priority: 600, questionVariations: ['Kendi ellerinle zehri ona yutturursun. Çırpınarak ölürken zırhını giyip isyana müdahale ettin. Kanlı ama mutlak galip.'], choices: [Choice(textVariations: ['Acımasız kurtuluşunu tamamla'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Kanlı ellerin ama mutlak galip. Hainlerin hepsini kendi ellerin ve zekanla temizledin. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h5_f_gizli', title: 'Yeraltının Dişleri', triggerAge: 56, baseAge: 56, requiresFlag: 'gizli_ordu_saldirisi', chainGroup: 'h5_akbabalar', priority: 600, questionVariations: ['Birbirleriyle savaşan asi askerler, yeraltından çıkan ağır zırhlı birliklere darmadağın oldu. Yatağından bile çıkmadan savaşı kazandın.'], choices: [Choice(textVariations: ['Stratejik zaferini kabul et'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Tarihin en kusursuz stratejik zaferi. Yatağından bile çıkmadan isyanı bastırdın. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h5_f_balkon', title: 'Efsanenin Sesi', triggerAge: 56, baseAge: 56, requiresFlag: 'balkon_konusmasi', chainGroup: 'h5_akbabalar', priority: 600, questionVariations: ['Balkona çıkıp kükreyince binlerce asker kılıçlarını düşürdü. Hain generaller kendi askerleri tarafından zincirlenip getirildi.'], choices: [Choice(textVariations: ['Mutlak hakimiyetini tamamla'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Sesin tek başına isyanı bitirdi. Efsane kral olarak yaşadın ve öldün. Adın nesillerce yankılandı. [OYUN BİTTİ]')]),

    // =========================================================================
    // ZİNCİR 9: LORD İLE BERABER SEFER (4 lord versiyonu, FAZ 1)
    // =========================================================================

    // --- Musakkaan Seferi ---
    GameEvent(
      id: 'p1_sefer_musakkaan',
      title: 'Kar Fırtınasında Kale',
      triggerAge: 24,
      baseAge: 24,
      phaseOnly: GamePhase.phase1,
      lordOnly: LordFaction.musakkaan,
      worldConditions: WorldConditions(factionAtWar: 'musakkaan'),
      priority: 50,
      questionVariations: [
        'Musakkaan karların önünde durdu. Düşman kalesi sisin içinde. "Bu kaleyi almalıyız. Nasıl?" Gözleri sana döndü.',
        'Tipi uluyor, kale surları buzla kaplı. Musakkaan\'ın sesi duyuldu: "Sabah olsun istemiyorum. Bugün giriyor muyuz, girmiyor muyuz?"',
        'Kar fırtınasında düşman kalesi büyük ve sessiz. {lord_name} omzuna vurdu: "Seninle strateji konuşmak istiyorum. Söyle."',
      ],
      choices: [
        Choice(
          textVariations: [
            'Kapılara yığıl, güçle kır',
            'Doğrudan taarruz — hız ve güç',
          ],
          statEffects: {'guc': 2, 'yigitlik': 1},
          statLabel: 'Doğrudan Taarruz',
          outcomeText: 'Kapılar kırıldı. Kan ve demir sesi birleşti. Kale düştü, ama düşmanlar pahalıya sattı kendini. {lord_name} omzunu sıktı: "Asker gibi savaştın."',
        ),
        Choice(
          textVariations: [
            'Gece arka kapıyı bul, sessiz sız',
            'Karanlıkta küçük bir müfreze göndereceğim',
          ],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Gece Baskını',
          reqStats: {'kurnazlik': 4},
          setsFlag: 'chain_sefer_musakkaan',
          setsFlag2: 'gece_baskini',
          outcomeText: 'Gece üç kişiyle çıktın. Arka kapı harabesinden içeri sızdın. Sabah olduğunda garnizon uykuda kalenin içindeydi. {lord_name} şaşkınlıkla baktı.',
        ),
        Choice(
          textVariations: [
            'İkmal yollarını kes, açlıkla düşür',
            'Kuşatma kur, zamanı çalıştır',
          ],
          statEffects: {'dayaniklilik': 2},
          statLabel: 'Kuşatma',
          outcomeText: 'Haftalar sürdü. Soğuk ve açlık onları daha hızlı dize getirdi. {lord_name} sabırsızlandı ama sonunda kapılar içeriden açıldı.',
        ),
      ],
    ),

    GameEvent(
      id: 'p1_sefer_musakkaan_esir',
      title: 'Garnizon Komutanı',
      triggerAge: 24,
      baseAge: 24,
      chainGroup: 'sefer_musakkaan',
      requiresFlag: 'gece_baskini',
      priority: 50,
      questionVariations: [
        'Garnizon komutanı zincirli önünde. Yaşlı bir asker. "Seninle ne yapayım?" diye düşünüyorsun.',
        'Kale düştü. Komutan diz çökmüş, başını eğmiş. {lord_name} yanında bekliyor. Karar senin.',
        'Esir komutan gözlerini sana dikmiş. Yaşlı ve yorgun bir yüz. Ne yapacaksın?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Hemen idam et, ibret olsun',
            'Başını vur, mesaj gönder',
          ],
          statEffects: {'vahset': 2},
          statLabel: 'İdam',
          clearsFlag: 'chain_sefer_musakkaan',
          outcomeText: '{lord_name} onayladı. Bölgede dehşet yayıldı. Diğer kaleler teslim olmakta acele etti.',
        ),
        Choice(
          textVariations: [
            'Fidye iste, serbest bırak',
            'Para karşılığı ailesiyle buluşsun',
          ],
          statEffects: {},
          statLabel: 'Fidye',
          goldEffect: 500,
          clearsFlag: 'chain_sefer_musakkaan',
          outcomeText: 'Komutanın ailesi altın gönderdi. {lord_name} kaşını çattı ama parayı aldı.',
        ),
        Choice(
          textVariations: [
            'Serbest bırak — savaşan askere saygı',
            'Onurlu düşmanı serbest bırak',
          ],
          statEffects: {'onur': 2},
          statLabel: 'Onurlu Bırakış',
          reqStats: {'onur': 4},
          clearsFlag: 'chain_sefer_musakkaan',
          outcomeText: 'Komutan başını eğdi. "Teşekkür ederim." Bölgede adın onurlu geçer oldu. {lord_name} anlamadı ama söylemedi.',
        ),
      ],
    ),

    // --- Kızıl Şafak Uğur Seferi ---
    GameEvent(
      id: 'p1_sefer_kizil',
      title: 'Ordudaki Çatlak',
      triggerAge: 25,
      baseAge: 25,
      phaseOnly: GamePhase.phase1,
      lordOnly: LordFaction.kizilSafakUgur,
      worldConditions: WorldConditions(factionAtWar: 'kizilSafakUgur'),
      priority: 50,
      questionVariations: [
        '{lord_name} seni çadırına çağırdı: "Orduda köstebek var. Düşman hareketlerimizi biliyor. Bul onu."',
        'Uğur\'un gözleri kısıldı: "Üç haftadır her stratejimiz düşmana sızdı. Aramızda hain var. Seni bulacak kişi olarak seçtim."',
        '"Ordu bozulmuşsa savaş da bozulur." Uğur masaya vurdu. "İçimizdeki çatlağı bul ve kapat."',
      ],
      choices: [
        Choice(
          textVariations: [
            'Askerleri gözlemle, davranışları araştır',
            'Sorgulama başlat, tek tek konuş',
          ],
          statEffects: {'politik': 2, 'kurnazlik': 1},
          statLabel: 'Araştırma',
          setsFlag: 'kostebeği_bulundu',
          outcomeText: 'Günler içinde kalıpları fark ettin. İki subayın davranışı tuhafdı. İpuçları birleşince köstebek ortaya çıktı.',
        ),
        Choice(
          textVariations: [
            'Yanlış bilgi yay, köstebek kendini ele versin',
            'Tuzak kur — her gruba farklı bilgi ver',
          ],
          statEffects: {'kurnazlik': 3},
          statLabel: 'Dezenformasyon',
          reqStats: {'kurnazlik': 4},
          setsFlag: 'kostebeği_bulundu',
          outcomeText: 'Her subay grubuna farklı bir sahte hareket planı verdin. Bir tanesi düşmana sızdı. Köstebek maskesi düştü.',
        ),
        Choice(
          textVariations: [
            'Reddet — herkesi suçlamak orduyu çürütür',
            'Katılmıyorum, bu dedikodu savaşı bozar',
          ],
          statEffects: {},
          statLabel: 'Red',
          tensionEffect: 10,
          outcomeText: '{lord_name}\'in yüzü gerildi. "Güvenmediğim tek insan sensin artık." Aranda soğukluk oluştu.',
        ),
      ],
    ),

    // --- Gönülçelen Ahmet Seferi ---
    GameEvent(
      id: 'p1_sefer_ahmet',
      title: 'Savaşsız Zafer',
      triggerAge: 25,
      baseAge: 25,
      phaseOnly: GamePhase.phase1,
      lordOnly: LordFaction.gonulcelenAhmet,
      priority: 50,
      questionVariations: [
        '{lord_name} zırhını giymedi bugün. "Bugün savaş değil görüşme. Rakip lordu müttefik yapacağız. Sen de yanımdasın." Masada nasıl davranacaksın?',
        '"Kılıçla kazanacağımız şeyi daha az kayıpla kelimelerle kazanabiliriz." {lord_name} sana döndü: "Görüşmede nasıl davranmamı istersin?"',
        'Ahmet görüşme çadırını kurdu. Rakip lord içeride bekliyor. "Seninle beraber giriyor ve biraz konuşmamı istiyorum."',
      ],
      choices: [
        Choice(
          textVariations: [
            '{lord_name} konuşurken uygun anda araya gir',
            'Kritik anda doğru kelimeyle müdahale et',
          ],
          statEffects: {'ikna': 2, 'politik': 1},
          statLabel: 'Diplomatik Müdahale',
          reqStats: {'kurnazlik': 4},
          outcomeText: 'Tam duraksamada devreye girdin. Rakip lord yüzünü sana döndü. Sonunda kılıç çekilmeden ittifak kuruldu.',
        ),
        Choice(
          textVariations: [
            'Bekle, konuşma bittikten sonra fikrini söyle',
            'Ahmet bitirsin, sonra ekleme yap',
          ],
          statEffects: {'politik': 2},
          statLabel: 'Stratejik Bekleme',
          outcomeText: 'Ahmet bitirdi. Rakip lord düşünür haldeydi. Sen o sessizlikte doğru soruyu sordun. Anlaşma imzalandı.',
        ),
        Choice(
          textVariations: [
            'Tüm süre sessiz kal, sadece gözlemle',
            'Tek kelime söyleme — dinle',
          ],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Gölge',
          outcomeText: 'Konuşmadın. Ama gözlemlediğin her şeyi not ettin. Ahmet sonra sana döndü: "Rakibin zayıf noktasını gördün mü?"',
        ),
      ],
    ),

    // --- Deli Mehmet Seferi ---
    GameEvent(
      id: 'p1_sefer_mehmet',
      title: 'Tek Deli, Bin Ölü',
      triggerAge: 26,
      baseAge: 26,
      phaseOnly: GamePhase.phase1,
      lordOnly: LordFaction.deliMehmet,
      priority: 50,
      questionVariations: [
        '{lord_name} köye daldı: "Tek Deli, Bin Ölü! Hadi!" Köylülerden vergi toplayan tahsildar gruplarına saldırdı. Sen ne yapacaksın?',
        'Mehmet\'in gözleri parladı. Yol kenarında köylülere zulm eden tahsildarlar. "Bunları dağıtalım mı?" sesi titriyordu. Karar ver.',
        '"Bunu ben görmeden edemem." Mehmet kılıcını çekti. Tahsildarlar fark etmeden önce ne yapacaksın?',
      ],
      choices: [
        Choice(
          textVariations: [
            '"Karışmayalım, bu bizim işimiz değil"',
            '"Dur {lord_name}, bu kargaşa işe yaramaz"',
          ],
          statEffects: {},
          statLabel: 'Soğuk Kanlı',
          tensionEffect: 15,
          outcomeText: '{lord_name}\'in yüzü kızardı. "Sen de mi bunlar gibisin?" Aranda uzun sürecek bir soğukluk başladı.',
        ),
        Choice(
          textVariations: [
            'Liderlik al, tahsildarları düzenli dağıt',
            'Mehmet\'in önüne geç, kontrolü sağla',
          ],
          statEffects: {'liderlik': 2, 'yigitlik': 1},
          statLabel: 'Kontrollü Müdahale',
          outcomeText: 'Tahsildarlar dağıtıldı, köylüler kurtarıldı. Mehmet hem seni hem kendini izledi: "Benden iyi yaptın." Saygısı arttı.',
        ),
        Choice(
          textVariations: [
            'Mehmet\'in yanına geç, hepsini öldür',
            'Acımasızca bitir, izi kalmasın',
          ],
          statEffects: {'vahset': 2, 'acimasizlik': 1},
          statLabel: 'Kanlı Dağıtma',
          outcomeText: 'Tahsildarlar yerde kaldı. Mehmet kahkaha attı: "Seninle çok iyi anlaşacağız!" Ama köylüler korkuyla baktı.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 2 STANDALONE: GÖNÜLÇELEN AHMET'İN DÜĞÜNÜ
    // =========================================================================

    GameEvent(
      id: 'p2_ahmet_dugunu',
      title: 'Ahmet\'in Düğünü',
      triggerAge: 32,
      baseAge: 32,
      phaseOnly: GamePhase.phase2,
      forbiddenChosenLord: LordFaction.gonulcelenAhmet,
      priority: 55,
      questionVariations: [
        'Gönülçelen Ahmet\'in düğün daveti geldi. Kıtanın en büyük siyasi buluşmalarından biri. Gidecek misin? Nasıl davranacaksın?',
        'Ahmet evleniyor. Düğüne davet ettiği isimler listesi kıtanın güç haritasının ta kendisi. Sana da davetiye yolladı.',
        'Bir ulak: "Gönülçelen Ahmet, sizi düğününe bekliyor." Düğün hem şenlik hem siyasi arena.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Git ve Ahmet\'le özel konuş',
            'Düğüne katıl, Ahmet ile baş başa zaman bul',
          ],
          statEffects: {'politik': 2, 'ikna': 1},
          statLabel: 'Özel Bağ',
          setsFlag: 'ahmet_ozel_baglanti',
          outcomeText: 'Gürültüden uzak bir köşede Ahmet\'le konuştun. Kişisel sırlar paylaştı. Aramızdaki bağ güçlendi — ileride işe yarar.',
        ),
        Choice(
          textVariations: [
            'Git ama gözlemle — kimin kiminle konuştuğuna bak',
            'Düğünde gizlice istihbarat topla',
          ],
          statEffects: {'kurnazlik': 3},
          statLabel: 'İstihbarat',
          reqStats: {'kurnazlik': 4},
          setsFlag: 'dugunde_istihbarat',
          outcomeText: 'Kimin kimi sıkıştırdığını, hangi lordun hangi tüccarla fısıldaştığını not ettin. Bu bilgiler ileride paha biçilmez olacak.',
        ),
        Choice(
          textVariations: [
            'Gitme — vaktin yok',
            'Daveti reddet',
          ],
          statEffects: {},
          statLabel: 'Red',
          tensionEffect: 5,
          prestigeEffect: -5,
          outcomeText: 'Ahmet daveti reddedildiğini duyunca yüzü gerildi. Birkaç hafta sonra sana soğuk davrandığını fark ettin.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 1 STANDALONE: DEMİR YÜREK OSMANİYE SEFERİ
    // =========================================================================

    GameEvent(
      id: 'p1_sefer_osmaniye',
      title: 'Dağ Geçidinin Kanı',
      triggerAge: 24,
      baseAge: 24,
      phaseOnly: GamePhase.phase1,
      lordOnly: LordFaction.demirYurekOsmaniye,
      worldConditions: WorldConditions(factionAtWar: 'demirYurekOsmaniye'),
      priority: 50,
      questionVariations: [
        '{lord_name} seni çağırdı: "Kuzey geçidinde bir birliğimiz mahsur kaldı. Düşman kuşatma kurmuş. Git ve kurtarmasını bil." Ne yapacaksın?',
        'Harita masaya serildi. {lord_name} parmağını dağ geçidine bastırdı: "Adamlarımız orada ölüyor. Seni buradan sonra kurtarıcı diye anacaklar ya da anacak kimse kalmayacak." Plan nedir?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Dar geçitten direkt saldır — şok dalgasıyla düşmanı dağıt',
            'Hiç vakit kaybetme, geçide doğrudan gir',
          ],
          statEffects: {'guc': 2, 'dayaniklilik': 1},
          statLabel: 'Doğrudan Hamle',
          successChance: 0.65,
          outcomeText: 'Kılıçlar çakıştı, geçit kan kokusuna büründü. Düşman savunması kırıldı, birlik kurtarıldı. {lord_name} omzuna vurdu: "İşte savaşçı bu olur."',
          failOutcomeText: 'Dar geçit tuzak gibiydi. Düşman yaylım atışı açtı, ilerleme durdu. Birkaç adamını kaybettin; geri çekilmek zorunda kaldın. {lord_name}\'in yüzü taştı.',
        ),
        Choice(
          textVariations: [
            'Çevre yolundan dolan, geç de olsa sağlam gel',
            'Uzun yolu seç — kayıp verme, zaman harca',
          ],
          statEffects: {'onur': 2},
          statLabel: 'Temkinli Yürüyüş',
          outcomeText: 'Günler sürdü ama birliğe ulaştın. Düşman beklediği saldırıyı göremeyince dağıldı. {lord_name} "Yavaş ama sağlam" dedi, sesinde ince bir takdir vardı.',
        ),
        Choice(
          textVariations: [
            'Düşman komutanıyla fidye üzerine müzakere başlat',
            'Savaşmak yerine altınla çöz — diplomatik fidye teklif et',
          ],
          statEffects: {'ikna': 2},
          statLabel: 'Fidye Müzakeresi',
          goldEffect: -300,
          reqStats: {'ikna': 3},
          setsFlag: 'osmaniye_kirginligi',
          outcomeText: 'Düşman komutanı altını görünce gözleri parladı. Birlik serbest bırakıldı. Ama {lord_name} kasasından çıkan altını duyunca surat astı: "Demiri altınla satın almak... onursuzluk."',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 1 STANDALONE: YİĞİT KRAL KATİLİ SEFERİ
    // =========================================================================

    GameEvent(
      id: 'p1_sefer_yigit',
      title: 'Sınırın Kırık Tacı',
      triggerAge: 26,
      baseAge: 26,
      phaseOnly: GamePhase.phase1,
      lordOnly: LordFaction.yigitKralKatili,
      worldConditions: WorldConditions(factionAtWar: 'yigitKralKatili'),
      priority: 50,
      questionVariations: [
        '{lord_name} masaya yumruk vurdu: "Sınırda bir lord güçleniyor. Onu bu topraklarda görmek istemiyorum. Git, kes." Nasıl yaklaşacaksın?',
        'Rakip lord sınır köylerini tahkim etmeye başlamış. {lord_name}\'in sesi buzdan soğuktu: "Onu ya ezer ya da sürersin. İkisi de kabul. Üçüncüsü yok." Seçim senin.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Savaşta ez — ordusuyla karşılaş, sahada yıkılsın',
            'Açık çarpışmada mahvet, ordusunu dağıt',
          ],
          statEffects: {'zalimlik': 2, 'liderlik': 1},
          statLabel: 'Savaş Ezme',
          successChance: 0.60,
          outcomeText: '{lord_name} zafer haberini duyunca tebessüm etti — ki o nadiren güler. "İyi iş." Rakip lordun kırık sancağı sana armağan edildi.',
          failOutcomeText: 'Rakip lord beklediğinden dirençliydi. Ordun geri çekilmek zorunda kaldı. {lord_name} sessizce baktı; o sessizlik her azardan ağırdı.',
        ),
        Choice(
          textVariations: [
            'Ailesini baskı altına al — itaat ettir',
            'Çocuklarını rehin al, direnişi kır',
          ],
          statEffects: {'zalimlik': 2},
          statLabel: 'Zalim Baskı',
          tensionEffect: -5,
          prestigeEffect: -10,
          reqStats: {'zalimlik': 3},
          outcomeText: 'Rakip lord ailesinin tehlikede olduğunu duyunca teslim bayrağı çekti. {lord_name} seni soğuk bir onaylamayla karşıladı. Ama topraklarında seni "canavar" diye anacaklar.',
        ),
        Choice(
          textVariations: [
            'Siyasi baskı kur — müttefiklerini kopar, onu yalnız bırak',
            'Diplomatik kuşatma: çevresindeki ittifakları dağıt',
          ],
          statEffects: {'politik': 2, 'kurnazlik': 1},
          statLabel: 'Siyasi Kuşatma',
          reqStats: {'politik': 3},
          setsFlag: 'katili_siyasi_zafer',
          outcomeText: 'Bir ay içinde rakip lordun üç müttefiki sırt çevirdi. Yalnız kalan lord topraklarını bırakıp çekildi. {lord_name} "Kılıçtan keskin bir silah" dedi, sana nadir bir saygıyla baktı.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 1 STANDALONE: KANKUSTURAN EMİR SEFERİ
    // =========================================================================

    GameEvent(
      id: 'p1_sefer_emir',
      title: 'Haraç Günü',
      triggerAge: 25,
      baseAge: 25,
      phaseOnly: GamePhase.phase1,
      lordOnly: LordFaction.kankusturanEmir,
      priority: 50,
      questionVariations: [
        '{lord_name} seni öne çekti: "Batıda bir kasaba haraç vermiyor. Üç aydır. Git ve öğret onlara neden vermeleri gerektiğini." Nasıl öğreteceksin?',
        'Harita üzerinde küçük bir kasaba işaretliydi. {lord_name}\'in sesi tatlı ama gözleri buz gibiydi: "Bu kasaba bize borçlu. Sen bu borcu tahsil edeceksin. Usulünü kendin belirle."',
      ],
      choices: [
        Choice(
          textVariations: [
            'Kasabayı talan et — yakıp yıkarak göster gücünü',
            'Askerlerini serbest bırak, kasaba dersini öğrensin',
          ],
          statEffects: {'acimasizlik': 2, 'hirs': 1},
          statLabel: 'Yağma',
          outcomeText: 'Kasaba üç saatte yıkıldı. Haraç toplandı, fazlasıyla. {lord_name} rapora bakıp başını salladı: "Hızlı öğreniyorsun." Bölgede adın korku salan bir fısıltıya dönüştü.',
        ),
        Choice(
          textVariations: [
            'Halkı esir al ve köle pazarında sat',
            'Eli kolu tutanları zincire vur, pazara götür',
          ],
          statEffects: {'hirs': 2},
          statLabel: 'Esir Pazarı',
          reqStats: {'hirs': 3},
          outcomeText: 'Köle kafilesi yola çıktı. {lord_name} geliri görünce gülümsedi: "Haraçtan iyi para kazandın." Kasaba haritadan silindi; geride sadece boş evler kaldı.',
        ),
        Choice(
          textVariations: [
            'Kasaba temsilcisiyle masaya otur — anlaşma yolunu dene',
            'Kılıç yerine kelam kullan, ikna et',
          ],
          statEffects: {},
          statLabel: 'Müzakere',
          tensionEffect: 15,
          prestigeEffect: -15,
          outcomeText: '{lord_name} haberi duyunca seni çağırdı. "Sen müzakere etmek için mi gönderildim diyorsun? Ben sana öğretmeni söyledim." Prestijin sarayda düştü; Emir\'in gözünde zayıf göründün.',
        ),
      ],
    ),

    // =========================================================================
    // TAHT ELE GEÇİRİLDİ — KRAL İLANI (FAZ 2, requiresFlag: taht_ele_gecirildi)
    // =========================================================================
    GameEvent(
      id: 'p2_kral_ilan',
      title: 'Taht Senin',
      triggerAge: 40,
      baseAge: 40,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'taht_ele_gecirildi',
      priority: 400,
      questionVariations: [
        '{lord_name} öldü, taht krizi kapandı. Kıta yeni bir hükümdar bekliyor — ve o sen olabilirsin. Artık bu gerçekliği resmen kabul edecek misin?',
        'Savaş bitti. Taht boş. Ordun arkanda, saray sana bakıyor. Kral olmaya karar verdin; bu an söz saatiydi.',
        'Divan salonunda herkes susuyor. Taht senin için bırakıldı. Son adımı atacak mısın?',
      ],
      choices: [
        Choice(
          textVariations: ['Tahta otur, Kral olduğunu ilan et', '"Bu kıtanın Kralı benim!" — Taca uzanırsın'],
          statEffects: {},
          statLabel: 'Kral İlanı',
          setsFlag: 'make_king',
          prestigeEffect: 100,
          outcomeText: 'Taç başına kondu. Divan "Yaşasın Kral!" diye haykırdı. Artık {lord_name} değil — Sen kralsın.',
        ),
        Choice(
          textVariations: ['Bir süre daha bekle, taht güvenceye alınsın', 'Gölgeden yönet, resmileştirme'],
          statEffects: {'kurnazlik': 2, 'politik': 1},
          statLabel: 'Gölge Güç',
          prestigeEffect: 30,
          outcomeText: 'Tahtı resmileştirmedin. Ama kim gerçek güç sahibi — herkes biliyor.',
        ),
        Choice(
          textVariations: ['Prensi tahta çıkar, sen naip ol', 'Güç elde et ama altta kal'],
          statEffects: {'sadakat': 2, 'liderlik': 1},
          statLabel: 'Naip Olarak Kal',
          prestigeEffect: 20,
          outcomeText: 'Prens tahta çıktı. Ama her karar senden geçiyor. Naiplik ayrı bir güç.',
        ),
      ],
    ),

    // =========================================================================
    // EKSİK FAZ 2 OLAYLARI
    // =========================================================================

    // LORD KUŞKULANIYOR (requiresFlag: lord_seni_izliyor)
    GameEvent(
      id: 'p2_lord_kuskulaniyor',
      title: 'Lordun Bakışı Değişti',
      triggerAge: 35,
      baseAge: 35,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'lord_seni_izliyor',
      excludesFlag: 'lord_kuskulanma_bitti',
      priority: 180,
      questionVariations: [
        '{lord_name}\'in gözleri artık farklı bakıyor. Sana her zamankinden biraz daha uzun baktı toplantıda. Danışmanın seni köşeye çekti: "Efendim... bazı eylemleriniz dikkat çekiyor. {lord_name} sizi izletiyor."\n\nBir şeyler hissediyordun zaten. Şimdi net: Lord kuşkulanıyor. Ne yaparsın?',
        'Sarayda bir mektup yanlış ele geçti. Senin hareket planların, gizli görüşmelerin. İçerik tam değil ama yeterli — {lord_name} birinin seni takip ettirdiğini artık biliyorsun.\n\nBu kriz nasıl yönetilir?',
        'Birden iki muhafız sana atandı. "Koruma için" dediler. Ama sen biliyorsun — koruma değil, gözetim. {lord_name} sana güvenmemeye başladı.',
      ],
      choices: [
        Choice(
          textVariations: ['Lordunla yüzleş — dürüstçe açıkla, hepsini masaya dök'],
          statEffects: {},
          statLabel: 'Dürüst',
          prestigeEffect: 10,
          tensionEffect: -15,
          setsFlag: 'lord_kuskulanma_bitti',
          outcomeText: '{lord_name} seni dinledi. Yüzündeki gerilim azaldı. "Dürüstlüğün seni korudu" dedi. Güven kısmen geri döndü.',
        ),
        Choice(
          textVariations: ['İnkâr et — üzerine gidilince yanlış anlaşıldığını söyle'],
          statEffects: {},
          statLabel: 'İnkâr',
          reqStats: {'kurnazlik': 5},
          successChance: 0.60,
          tensionEffect: 5,
          setsFlag: 'lord_kuskulanma_bitti',
          outcomeText: '{lord_name}\'i ikna ettin. Şüphe dağıldı. Ama bu yalan uzun süre taşıyabileceğin bir yük.',
          failOutcomeText: '{lord_name} gözlerine bakıp "Sen yalan söylüyorsun" dedi. Durum ağırlaştı.',
          failSetsFlag: 'lord_aktif_gozetim',
        ),
        Choice(
          textVariations: ['Danışmanı satın al — kaynağı kapat'],
          statEffects: {},
          statLabel: 'Rüşvet',
          goldEffect: -400,
          minGold: 400,
          tensionEffect: -10,
          setsFlag: 'lord_kuskulanma_bitti',
          outcomeText: 'Danışman susttu. Bilgi akışı kesildi. {lord_name} hâlâ sezgiyle şüphelenebilir — ama kanıtsız.',
        ),
      ],
    ),

    // LORD AKTİF GÖZETİM (Başarısız inkâr sonrası)
    GameEvent(
      id: 'p2_lord_aktif_gozetim',
      title: 'Gözetim Altında',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'lord_aktif_gozetim',
      priority: 190,
      questionVariations: [
        '{lord_name} muhafızları sürekli yanına koydu. Her adımın kayıt altında. Sarayda bir davranış yapamazsın. Bu baskıyı nasıl kırarsın?',
      ],
      choices: [
        Choice(
          textVariations: ['Bir zafer kazan — lordunu borçlu bırak'],
          statEffects: {},
          statLabel: 'Zafer Yolu',
          reqStats: {'guc': 5},
          prestigeEffect: 30,
          tensionEffect: -20,
          clearsFlag: 'lord_aktif_gozetim',
          setsFlag: 'lord_kuskulanma_bitti',
          outcomeText: 'Savaşta öne çıktın. {lord_name} zaferden etkilendi — kuşkular bir süreliğine rafa kalktı.',
        ),
        Choice(
          textVariations: ['Gözetimi kabul et, sakin hareket et — zamanı bitir'],
          statEffects: {},
          statLabel: 'Sabır',
          tensionEffect: -5,
          prestigeEffect: 5,
          clearsFlag: 'lord_aktif_gozetim',
          setsFlag: 'lord_kuskulanma_bitti',
          outcomeText: 'Aylarca dikkatli davrandın. {lord_name} artık ikna oldu. Gözetim kalktı. Sabır bazen en keskin silahtır.',
        ),
        Choice(
          textVariations: ['Kaç — bağımsız kuvvet kur'],
          statEffects: {},
          statLabel: 'Kaçış',
          tensionEffect: 30,
          setsFlag: 'lord_oldu',
          outcomeText: 'Saraya sırt çevirdin. {lord_name} bunu ihanet saydı. Artık hedeftesin.',
        ),
      ],
    ),

    // EŞİN ÖLDÜ VE YAS
    GameEvent(
      id: 'p2_es_olumu',
      title: 'Yas',
      triggerAge: 37,
      baseAge: 37,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'add_wife',
      excludesFlag: 'es_oldu',
      priority: 85,
      questionVariations: [
        '{wife_name} ({wife_age} yaşında) geçen ay hastalandı. Hekimler bir şey söyleyemedi. Bu sabah oda sessizdi. Kapıyı ittiğinde anladın — gözleri kapanmış, elleri soğumuş.\n\nGitti. Sana, çocuklarına ve boş saraya bıraktı kendini.',
        'Haberi getiren hekim titrerek konuştu: "{wife_name}\'i kaybettik — {wife_age} yaşındaydı." Saray dondurulmuş gibi durdu. Bir çığlık yükselmedi — hepsi öyle şok olmuştu ki ses çıkaramadılar.\n\nNe yaparsın bu yası?',
      ],
      choices: [
        Choice(
          textVariations: ['Görkemli cenaze töreni düzenle — tüm kıta bilsin'],
          statEffects: {},
          statLabel: 'Anma',
          goldEffect: -600,
          prestigeEffect: 20,
          setsFlag: 'es_oldu',
          outcomeText: 'Kıtanın en büyük cenaze törenlerinden biri. {wife_name}\'in adı taş kitabelere işlendi. Gözyaşın törenin en dürüst parçasıydı.',
        ),
        Choice(
          textVariations: ['Sessizce yas tut — bu acı sana ait'],
          statEffects: {},
          statLabel: 'İçe Kapan',
          tensionEffect: -10,
          setsFlag: 'es_oldu',
          outcomeText: 'Kapıyı kapattın. Herkesi uzak tuttun. Üç gün geçti. Çocukların sessizce bekledi. Sonunda dışarı çıktın — yük biraz daha ağırdı omuzlarda.',
        ),
        Choice(
          textVariations: ['Acıyı kapat, göreve dön — yası yoktur güçlünün'],
          statEffects: {},
          statLabel: 'Kaçış',
          tensionEffect: 10,
          setsFlag: 'es_oldu',
          outcomeText: 'Ertesi gün davullar çalındı, sancaklar açıldı. Herkes şaşırdı. Sen de şaşırdın aslında — içeride kopan fırtınayı dışarıya ne zaman yansıtacaksın?',
        ),
      ],
    ),

    // =========================================================================
    // EKSİK FAZ 3 OLAYLARI
    // =========================================================================

    // MİRASÇININ KARŞI ATAĞI (mirasci_ordu_topluyor)
    GameEvent(
      id: 'p3_mirasci_karsiatagi',
      title: 'Varis Silahlandı',
      triggerAge: 45,
      baseAge: 45,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'mirasci_ordu_topluyor',
      priority: 200,
      questionVariations: [
        'İstihbarat kesin: fethedilen toprakların eski mirasçısı bin kişilik bir ordu topladı. Doğudan geliyor. "Babamın topraklarını geri alacağım" diyor. Halk kısmen ona sempatiyle bakıyor.',
        'Haberciler art arda geldi. Mirasçı liman kentini almış, şimdi iç topraklara yürüyor. Ordusu küçük ama halkı arkasında. Bu sorun küçük değil.',
      ],
      choices: [
        Choice(
          textVariations: ['Orduyla üzerine yürü — bastır, bitir'],
          statEffects: {},
          statLabel: 'Ordu',
          reqStats: {'guc': 6},
          successChance: 0.70,
          tensionEffect: 15,
          prestigeEffect: 20,
          setsFlag: 'mirasci_ezildi',
          outcomeText: 'Ordu üstünlüğüyle çatışmayı kazandın. Mirasçı kaçtı. Topraklar güvende. Ama o tohumlar toprakta kaldı.',
          failOutcomeText: 'İlk çatışmada kayıplar beklenenden fazlaydı. Mirasçı geri çekildi ama güçlü.',
          failSetsFlag: 'mirasci_geri_cekildi',
        ),
        Choice(
          textVariations: ['Müzakere et — topraktan pay ver, savaşı bitir'],
          statEffects: {},
          statLabel: 'Müzakere',
          reqStats: {'politik': 5},
          goldEffect: -500,
          tensionEffect: -10,
          setsFlag: 'mirasci_anlasma',
          outcomeText: 'Masaya oturdunuz. Küçük bir toprak ve altın karşılığında mirasçı geri çekildi. Barış maliyeti ama ülke kanlı savaştan kurtuldu.',
        ),
        Choice(
          textVariations: ['Düelloya çağır — tek başa tek'],
          statEffects: {},
          statLabel: 'Düello',
          reqStats: {'yigitlik': 6, 'guc': 5},
          successChance: 0.65,
          tensionEffect: 5,
          setsFlag: 'mirasci_ezildi',
          outcomeText: 'Mirasçı düelloyu kabul etti. Efsanevi bir dövüş. Kazandın. Ordusu dağıldı. Bu zafer şiire dönüştü.',
          failOutcomeText: 'Mirasçı genç ve hızlıydı. Yaralandın — ama düello bitmedi. Şimdi savaş zorunlu.',
          failSetsFlag: 'mirasci_geri_cekildi',
        ),
      ],
    ),

    // MİRASÇI GERİ ÇEKİLDİ AMA BİTMEDİ
    GameEvent(
      id: 'p3_mirasci_geri_cekildi',
      title: 'Geri Çekildi, Bitmedi',
      triggerAge: 47,
      baseAge: 47,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'mirasci_geri_cekildi',
      priority: 195,
      questionVariations: [
        'Mirasçı geri çekildi ama yok olmadı. Yeni müttefikler arıyor. İki yıl içinde daha güçlü döner. Şimdi ne yaparsın?',
      ],
      choices: [
        Choice(
          textVariations: ['Suikast gönder — kalıcı çözüm'],
          statEffects: {},
          statLabel: 'Suikast',
          reqStats: {'kurnazlik': 5},
          successChance: 0.55,
          setsFlag: 'mirasci_ezildi',
          tensionEffect: 20,
          outcomeText: 'Sessizce bitti. Mirasçı "kazayla" öldü. Herkes biliyor, kimse söylemiyor.',
          failOutcomeText: 'Suikast ifşa oldu. Mirasçı hayatta, şimdi şehit gibi görünüyor. Halk öfkeli.',
          failSetsFlag: 'suikast_ifsa',
        ),
        Choice(
          textVariations: ['Topraktan pay teklif et — er ya da geç anlaşma şart'],
          statEffects: {},
          statLabel: 'Uzlaşma',
          goldEffect: -600,
          tensionEffect: -15,
          setsFlag: 'mirasci_anlasma',
          outcomeText: 'Anlaşma yapıldı. Mirasçı küçük bir toprak aldı, savaştan vazgeçti. Mükemmel değil ama kalıcı.',
        ),
      ],
    ),

    // ÇOK ÇOCUK — MİRAS DAĞILIMI (G-4)
    GameEvent(
      id: 'p3_cok_cocuk_miras',
      title: 'Üç Evlat, Bir Taht',
      triggerAge: 43,
      baseAge: 43,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'uc_cocuk_var',
      excludesFlag: 'miras_dagilim_bitti',
      priority: 155,
      questionVariations: [
        'Üç çocuğun var. Üçü de büyüdü, üçü de güçlendi. Ama topraklar, unvanlar, ordu — bunlar bölünmez. Divanda fısıltılar başladı: "Miras nasıl dağıtılacak?" Bir karar zorunlu.',
        'Lord sana doğrudan sordu: "Üç evladın var. Hangisi senin yerine benim hizmetimde olacak? Kalanlar nerede?" Artık netlik zamanı.',
      ],
      choices: [
        Choice(
          textVariations: ['Büyüğe her şeyi ver — tek güçlü hanedan'],
          statEffects: {},
          statLabel: 'Tek Mirasçı',
          prestigeEffect: 15,
          tensionEffect: 10,
          setsFlag: 'veliaht_buyuk',
          setsFlag2: 'miras_dagilim_bitti',
          outcomeText: 'Büyük evladın her şeyi aldı. Küçükler gözlerindeki umutla döndüler. Bu kırgınlık ilerleyen yıllarda meyve verebilir.',
        ),
        Choice(
          textVariations: ['Eşit böl — üçü de pay alsın'],
          statEffects: {},
          statLabel: 'Eşit Paylaşım',
          tensionEffect: -10,
          setsFlag: 'miras_dagilim_bitti',
          outcomeText: 'Topraklar üçe bölündü. Her biri memnun — ama hanedan gücü de üçe bölündü. Bu zayıflık bir gün fatura olarak gelecek.',
        ),
        Choice(
          textVariations: ['Yetenekliye ver — en güçlü olan hak eder'],
          statEffects: {},
          statLabel: 'Yeteneğe Göre',
          reqStats: {'liderlik': 5},
          prestigeEffect: 20,
          setsFlag: 'veliaht_yetenekli',
          setsFlag2: 'miras_dagilim_bitti',
          outcomeText: 'En güçlü evlat seçildi. Diğerleri şikâyetsiz değil — ama divan kararı mantıklı buldu.',
        ),
      ],
    ),

    // =========================================================================
    // KRAL OLDUKTAN SONRA — DERIN HİKAYELER (requiresFlag: make_king / isKing)
    // =========================================================================

    GameEvent(
      id: 'p2_kral_ilk_karar',
      title: 'İlk Kral Kararı',
      triggerAge: 40,
      baseAge: 40,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'make_king',
      excludesFlag: 'kral_ilk_karar_bitti',
      priority: 380,
      questionVariations: [
        'Taç başında. Divan toplandı — ilk kral kararını bekliyorlar. Saray sükutu içinde. Sen ne söylersen kıta öyle şekillenecek. İlk kararda ne olsun?',
        'Kral oldunun ertesi günü. Sabah divana girdiğinde herkes ayağa kalktı. Bu saygı mı, korku mu — belirsiz. "Ne emredersiniz?" diye sordular. İlk emrin ne?',
      ],
      choices: [
        Choice(
          textVariations: ['Vergi indirimi ilan et — halk seni sevsin'],
          statEffects: {},
          statLabel: 'Halkçı',
          goldEffect: -800,
          prestigeEffect: 30,
          tensionEffect: -15,
          setsFlag: 'kral_ilk_karar_bitti',
          outcomeText: 'Haber şehirlere yayıldı. "Yeni Kral halkı düşünüyor!" Sokaklarda sevinç. Hazine eksildi ama kalpler kazanıldı.',
        ),
        Choice(
          textVariations: ['Orduyu güçlendir — güç tahtı korur'],
          statEffects: {},
          statLabel: 'Askeri',
          goldEffect: -500,
          prestigeEffect: 15,
          tensionEffect: 5,
          setsFlag: 'kral_ilk_karar_bitti',
          setsFlag2: 'kral_ordu_guclu',
          outcomeText: 'Asker sayısı artırıldı, teçhizat yenilendi. Rakipler haberi duydu — bu kral ciddiye alınacak.',
        ),
        Choice(
          textVariations: ['Rakip lordlara elçi gönder — diplomatik güç aç'],
          statEffects: {},
          statLabel: 'Diplomat',
          goldEffect: -200,
          prestigeEffect: 20,
          tensionEffect: -20,
          setsFlag: 'kral_ilk_karar_bitti',
          setsFlag2: 'kral_diplomasi_actı',
          outcomeText: 'Elçiler dağıldı. Bazı lordlar karşılık verdi, bazıları bekledi. Ama mesaj açık: "Bu kral konuşmak istiyor."',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_kral_rakip_tehdit',
      title: 'Tahta Meydan Okuma',
      triggerAge: 41,
      baseAge: 41,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'make_king',
      excludesFlag: 'rakip_tehdit_bitti',
      priority: 375,
      questionVariations: [
        '{enemy_lord_name} mektup gönderdi. Netti: "Taht senin hakkın değil. Kıtanın gerçek hâkimi olacağım." Arkasında güçlü bir ordu var. Bu meydan okuma cevapsız kalmaz.',
        'Bir lord Divan\'da ayağa kalktı: "Bu tahta oturanın meşruiyetini tanımıyorum!" Salon dondurulmuş gibi durdu. Herkes sana baktı. Kral nasıl yanıtlar?',
      ],
      choices: [
        Choice(
          textVariations: ['Savaşla cevap ver — meydan okumayı ezdirt'],
          statEffects: {},
          statLabel: 'Savaş',
          reqStats: {'guc': 5, 'liderlik': 5},
          successChance: 0.65,
          tensionEffect: 25,
          prestigeEffect: 35,
          setsFlag: 'rakip_tehdit_bitti',
          outcomeText: 'Ordu harekete geçti. Rakip bozguna uğradı. Tahta karşı çıkanlar sustı. Güç gösterildi.',
          failOutcomeText: 'Savaş beklenenden zor. Kayıplar yüksek. Taht güvende ama güçten düştün.',
          failSetsFlag: 'kral_gucten_dustu',
        ),
        Choice(
          textVariations: ['Müzakere et — onu kazanmak ezdirmekten iyi'],
          statEffects: {},
          statLabel: 'Uzlaşma',
          reqStats: {'politik': 5, 'ikna': 4},
          goldEffect: -600,
          tensionEffect: -15,
          prestigeEffect: 20,
          setsFlag: 'rakip_tehdit_bitti',
          outcomeText: 'Mektup yerine masa seçtin. Rakibine bir toprak ve unvan verdin. Düşman müttefike döndü.',
        ),
        Choice(
          textVariations: ['Suikast — ses çıkarmadan problem yok et'],
          statEffects: {},
          statLabel: 'Suikast',
          reqStats: {'kurnazlik': 5},
          successChance: 0.55,
          tensionEffect: 15,
          prestigeEffect: -10,
          setsFlag: 'rakip_tehdit_bitti',
          outcomeText: 'Rakip "kazayla" hayatını kaybetti. Divan sustu. Kimse soru sormadı. Krallık korundu.',
          failOutcomeText: 'Suikast ifşa oldu. Kıta ayağa kalktı: "Kral katil!" Prestij büyük yara aldı.',
          failSetsFlag: 'kral_suikast_ifsa',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_kral_halk_isyani',
      title: 'Halkın Sesi',
      triggerAge: 42,
      baseAge: 42,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'make_king',
      maxTension: 30,
      priority: 355,
      questionVariations: [
        'Şehrin yoksul mahallesinden yürüyüş başladı. "Kral duymuyor bizi!" Sesler giderek büyüyor. Bu kral olmadan önceki Adrian\'ı hatırlıyorlar — onunla konuşmak istiyorlar.',
        'Köylüler saray kapısına dayandı. Liderlerinden biri konuştu: "Selginiz aldı çocuklarımızı, vergi yedi topraklarımızı. Bu böyle devam edemez." Kral olarak ne yaparsın?',
      ],
      choices: [
        Choice(
          textVariations: ['Halkın liderini kabul et — dinle, söz ver'],
          statEffects: {},
          statLabel: 'Halkçı Kral',
          goldEffect: -400,
          prestigeEffect: 25,
          tensionEffect: -20,
          outcomeText: 'Lideri huzuruna aldın. Dertlerini dinledin. Bazı düzenlemeler yapıldı. Halk dağıldı — "Kral bizdendir" dedi biri.',
        ),
        Choice(
          textVariations: ['Orduyu çıkar — kalabalığı dağıt'],
          statEffects: {},
          statLabel: 'Baskı',
          tensionEffect: 25,
          prestigeEffect: -15,
          outcomeText: 'Askerler geldi, kalabalık dağıldı. Ama nefret tohumları atıldı. Bir sonraki isyan daha büyük olacak.',
        ),
        Choice(
          textVariations: ['Vergiyi geçici olarak indir — sembolik ama etkili'],
          statEffects: {},
          statLabel: 'Uzlaşma',
          goldEffect: -300,
          prestigeEffect: 15,
          tensionEffect: -15,
          outcomeText: 'Sembolik bir jest büyük etki yarattı. Halk saygıyla dağıldı. En ucuz diplomatik zafer bu oldu.',
        ),
      ],
    ),

    // KRAL CONTINUITY — YAŞ 43-44
    GameEvent(
      id: 'p2_kral_saray_duzeni',
      title: 'Kral\'ın Nizam Damgası',
      triggerAge: 43,
      baseAge: 43,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'make_king',
      excludesFlag: 'kral_saray_duzeni_bitti',
      priority: 340,
      questionVariations: [
        'Tahta üç yıl geçti. Saray hâlâ eski düzeni taşıyor — eski danışmanlar, eski alışkanlıklar. Kral olarak kendi damgаnı ne zaman vuracaksın?',
        'Divan toplantısında farklı bir ses yükseldi: "Efendim, eski usul devam etsin mi, yoksa yeni bir nizam mı kuralım?" Bunun cevabını artık verme zamanı.',
      ],
      choices: [
        Choice(
          textVariations: ['Eski danışmanları değiştir — yeni kan, yeni nizam'],
          statEffects: {},
          statLabel: 'Kral Nizamı',
          goldEffect: -400,
          prestigeEffect: 20,
          tensionEffect: 10,
          setsFlag: 'kral_saray_duzeni_bitti',
          setsFlag2: 'saray_yenilendi',
          outcomeText: 'Eski yüzler gitti. Yeni danışmanlar geldi. Saray artık gerçekten senindir — hem taçta hem zihinlerde.',
        ),
        Choice(
          textVariations: ['Eski düzeni koru — köklü düşmanlık istemiyorsun'],
          statEffects: {},
          statLabel: 'Dengeci',
          prestigeEffect: 10,
          tensionEffect: -10,
          setsFlag: 'kral_saray_duzeni_bitti',
          outcomeText: 'Eski düzen devam etti. Sürekliliği tercih ettin. Saray sakinleşti — ama kral mühürün henüz vurulmadı.',
        ),
        Choice(
          textVariations: ['Hem eskiyi hem yeniyi birleştir — denge kur'],
          statEffects: {'politik': 1, 'liderlik': 1},
          statLabel: 'Dengeli Kral',
          goldEffect: -200,
          prestigeEffect: 25,
          tensionEffect: -5,
          setsFlag: 'kral_saray_duzeni_bitti',
          outcomeText: 'Tecrübe ve tazelik yan yana. Divan dengelendi. "Bu kral sadece savaşmıyor, düşünüyor" dedi bir danışman.',
        ),
      ],
    ),

    // KRAL YOL — YAŞ 44-45
    GameEvent(
      id: 'p3_kral_dis_bask',
      title: 'Komşunun Gölgesi',
      triggerAge: 44,
      baseAge: 44,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'make_king',
      excludesFlag: 'kral_dis_bask_bitti',
      priority: 330,
      questionVariations: [
        'Bir elçi saray kapısına dayandı — komşu topraklardaki lord kendi adına vergi istiyor. "Kral ya da değil, sınır benim kurallarımla çizilir" diyor. Cevabını bekliyor.',
        'Sınır bölgesinden haber geldi: komşu lord kalesini genişletti, köylerin bir kısmı artık onun koruyuculuğunu talep ediyor. Ses çıkarmazsan zaaf olarak okuyacak.',
      ],
      choices: [
        Choice(
          textVariations: ['Elçiyi geri gönder — sınır hattını askeri güçle çiz'],
          statEffects: {},
          statLabel: 'Kral Tepkisi',
          goldEffect: -300,
          prestigeEffect: 20,
          tensionEffect: 25,
          setsFlag: 'kral_dis_bask_bitti',
          outcomeText: 'Ordu sınıra hareket etti. Lord geri çekildi. Kıta "bu kral zayıf değil" dedi — ama kaynayan kazan soğumadı.',
        ),
        Choice(
          textVariations: ['Diplomat gönder — müzakere masası kur'],
          statEffects: {},
          statLabel: 'Diplomatik Kral',
          goldEffect: -150,
          prestigeEffect: 15,
          tensionEffect: -5,
          setsFlag: 'kral_dis_bask_bitti',
          outcomeText: 'Masa kuruldu, anlaşmazlık ertelendi. Savaştan kaçındın ama lord avantajını hatırladı. Barış kısa ömürlü olabilir.',
        ),
        Choice(
          textVariations: ['Vergiyi öde — şimdilik boyun eğ, zamanı gelince çıkarırsın hesabı'],
          statEffects: {},
          statLabel: 'Sabırlı Kral',
          goldEffect: -500,
          prestigeEffect: -15,
          tensionEffect: -15,
          setsFlag: 'kral_dis_bask_bitti',
          outcomeText: 'Para verildi. Sessizlik sağlandı. Sarayda fısıltılar arttı: "Kral geri adım attı." Prestij zedelendi ama hazine ve ordu korundu.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_kral_soylu_fitne',
      title: 'Büyük Ailelerin Fısıltısı',
      triggerAge: 45,
      baseAge: 45,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'make_king',
      excludesFlag: 'kral_soylu_fitne_bitti',
      priority: 325,
      questionVariations: [
        'Bir güvenilir kaynak haber getirdi: üç büyük soylunun toplanıp seni konu ettiğini duydu. Tam ne konuştukları belirsiz — ama atmosfer ağır. Ne yapacaksın?',
        'Saray divani sırasında farklı bir hava vardı. Soylu aileler arasında bakışlar alındı, kısa gülüşler. Tehdit mi, şaka mı, yoksa gerçek bir örgütlenme mi?',
      ],
      choices: [
        Choice(
          textVariations: ['Casuslarınla tüm toplantıları izlet — kanıt topla'],
          statEffects: {},
          statLabel: 'İzleyen Kral',
          goldEffect: -200,
          prestigeEffect: 10,
          tensionEffect: 5,
          setsFlag: 'kral_soylu_fitne_bitti',
          setsFlag2: 'soylu_gozetim_altinda',
          outcomeText: 'Hafiyeler sarayı sardı. Bir ay içinde küçük bir yazışma ağı ortaya çıktı. Henüz tehlike değil — ama not edildi.',
        ),
        Choice(
          textVariations: ['Soylu aileleri topluca ziyafete çağır — gücünü göster'],
          statEffects: {},
          statLabel: 'Güç Gösterisi',
          goldEffect: -400,
          prestigeEffect: 25,
          tensionEffect: -10,
          setsFlag: 'kral_soylu_fitne_bitti',
          outcomeText: 'Saray sofrasında kral en parlak oldu. Ziyafet boyunca hiç kimse yüzleşme gözü atmadı. Sessiz bir mesaj verildi: "Kral hâlâ burada."',
        ),
        Choice(
          textVariations: ['Görmezden gel — belirsiz dedikodular için kaynak harcama'],
          statEffects: {},
          statLabel: 'Soğukkanlı Kral',
          prestigeEffect: -5,
          tensionEffect: 15,
          setsFlag: 'kral_soylu_fitne_bitti',
          outcomeText: 'Sessiz kaldın. Dedikodular şimdilik söndü. Ama fısıltıların duman olmadan çıkmadığını biliyorsun.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_kral_miras_plani',
      title: 'Kral\'ın Son Planı',
      triggerAge: 46,
      baseAge: 46,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'make_king',
      excludesFlag: 'kral_miras_bitti',
      priority: 300,
      questionVariations: [
        'Saçların tamamen beyazladı. Lord artık sen değil — sen kralsın. Ve her kral bir gün gider. Mirasını nasıl şekillendireceksin? Bu karar kıtanın sonraki yüz yılını belirler.',
        'Divan toplantısında biri sordu: "Kral hazretleri, varisi kim olacak?" Salon sessizleşti. Bu soru yıllar önce düşündüğün bir soruydu — cevabın ne?',
      ],
      choices: [
        Choice(
          textVariations: ['Veliahtına krallığı devret — güçlü bir geçiş'],
          statEffects: {},
          statLabel: 'Sağlam Devir',
          reqStats: {'liderlik': 4},
          prestigeEffect: 30,
          setsFlag: 'kral_miras_bitti',
          setsFlag2: 'kral_miras_devredildi',
          outcomeText: 'Veliahtın yanına çektin. "Taç bir gün senindir" dedin. Divan onayladı. Güçlü bir geçiş planı yapıldı.',
        ),
        Choice(
          textVariations: ['Konseye devret — tek adam yönetimi bitmeli'],
          statEffects: {},
          statLabel: 'Meclis',
          prestigeEffect: 40,
          tensionEffect: -20,
          setsFlag: 'kral_miras_bitti',
          outcomeText: 'Büyük karar. Konsey kuruldu. Tek adam dönemi sona erdi. Tarih bunu devrim olarak yazdı.',
        ),
        Choice(
          textVariations: ['Savaşla belirlensin — güçlü olan hak eder'],
          statEffects: {},
          statLabel: 'Güç Testi',
          tensionEffect: 30,
          setsFlag: 'kral_miras_bitti',
          outcomeText: 'Karar verilmedi, ertelendi. Varis savaşı an meselesi. Ama hayatın boyunca tahtı gücünle korudun — ölümünden sonra da böyle olacak.',
        ),
      ],
    ),

    // =========================================================================
    // HİKAYE 1 (Yaş 52): PARÇALANAN KITA
    // =========================================================================
    GameEvent(
      id: 'p4_h1_baslangic',
      title: 'Parçalanan Kıta',
      triggerAge: 52,
      baseAge: 52,
      phaseOnly: GamePhase.phase3,
      priority: 500,
      questionVariations: [
        'Kışın en soğuk günü. Yüce Kral varissiz öldü. Kıta iç savaşa sürüklendi. Sen 52 yaşında, kıtanın en tecrübeli generalisin. Karargahına üç elçi geldi — her biri farklı bir geleceği temsil ediyor.',
        'Buz gibi bir sabah. Yüce Kral son nefesini verdi, varis bırakmadan. Her lord kılıç çekiyor. Sen 52 yıllık tecrübeyle ortada duruyorsun — kime yeminini vereceksin?',
        'Kral öldü. Varis yok. Kıta ateş topuna döndü. Kaos, düzen ve kendi taht iddian arasında seçim vakti.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Kaos İttifakı\'nı destekle — Deli Mehmet ve Yiğit Kral Katili ile birleş',
            'Kan ve ateş ile yeni dünya kur',
          ],
          statEffects: {},
          statLabel: 'Kaos Yolu',
          setsFlag: 'chain_h1',
          setsFlag2: 'ittifak_kaos',
          outcomeText: 'Mehmet\'in davulları çaldı. Kıta titredi. İttifakın kan üzerine kuruldu.',
        ),
        Choice(
          textVariations: [
            'Düzen İttifakı\'nı destekle — Gönülçelen Ahmet ve Kızıl Şafak Uğur ile birleş',
            'Siyaset ve stratejiyle kıtayı toparla',
          ],
          statEffects: {},
          statLabel: 'Düzen Yolu',
          setsFlag: 'chain_h1',
          setsFlag2: 'ittifak_duzen',
          outcomeText: 'Ahmet mesajı mühürledi. Düzen ittifakı kuruldu — bedeli pahalı olacak.',
        ),
        Choice(
          textVariations: [
            'Herkesi reddet — Kendi tahtını ilan et!',
            '"Bu kıtanın Kralı Ben olacağım!"',
          ],
          statEffects: {},
          statLabel: 'Tek Başına',
          setsFlag: 'chain_h1',
          setsFlag2: 'kendi_tahtin',
          outcomeText: 'Üç elçiyi geri gönderdhin. Tek başına bu kıtanın kaderini yazacaksın.',
        ),
      ],
    ),

    // H1 FAZ 2 — KAOS İTTİFAKI YOLU
    GameEvent(
      id: 'p4_h1_yanan_baskent',
      title: 'Yanan Başkent',
      triggerAge: 52,
      baseAge: 52,
      chainGroup: 'h1',
      requiresFlag: 'ittifak_kaos',
      priority: 400,
      questionVariations: [
        'Başkenti kuşattınız ve kazandınız. Deli Mehmet kılıcını havaya kaldırdı: "Eski dünyanın külleri olmadan yenisi kurulamaz!" Şehri yak emrini bekliyor. İçeride binlerce masum var.',
        '"Yakalım!" Mehmet\'in gözleri parlıyor. Zafer senin, şehir senin — ama bu kararı sen vereceksin.',
      ],
      choices: [
        Choice(
          textVariations: ['Şehri yakmaları için emir ver — eski dünya yıkılmalı', '"Mehmet haklı. Kül üzerine inşa ederiz."'],
          statEffects: {},
          statLabel: 'Kül Çağı',
          setsFlag2: 'baskent_kul_oldu',
          clearsFlag: 'chain_h1',
          outcomeText: 'Alev alev yanan binalar altında binlerce can gitti. Kıtanın medeniyeti yüz yıl geriye döndü.',
        ),
        Choice(
          textVariations: ['Mehmet\'i durdur — kılıcını boğazına daya', '"Bu şehir benim, kimse yakamaz!"'],
          statEffects: {},
          statLabel: 'Deliyi Bağlamak',
          setsFlag2: 'kaosu_durdur',
          clearsFlag: 'chain_h1',
          outcomeText: 'Mehmet geri çekildi. Şehir kurtuldu. Ama müttefik olarak seni asla affetmeyecek.',
        ),
        Choice(
          textVariations: ['Gardları düşmüşken müttefiklerini orada katlet — tüm güç sana kalsın', '"Şimdi! Hepsini vurun!"'],
          statEffects: {},
          statLabel: 'Kanlı İhanet',
          setsFlag2: 'son_dakika_ihaneti',
          clearsFlag: 'chain_h1',
          outcomeText: 'Müttefiklerin kanı ellerine bulaştı. Ama tüm ordu artık senindir.',
        ),
      ],
    ),

    // H1 FAZ 2 — DÜZEN İTTİFAKI YOLU
    GameEvent(
      id: 'p4_h1_soguk_baris',
      title: 'Soğuk Barış',
      triggerAge: 52,
      baseAge: 52,
      chainGroup: 'h1',
      requiresFlag: 'ittifak_duzen',
      priority: 400,
      questionVariations: [
        'Savaşı taktikle kazandınız. Gönülçelen Ahmet masaya kanlı fermanı koydu: rakip tüm soylu aileler — çocuklar dahil — aynı gece öldürülecek. İmzayı sen atacaksın.',
        '"Kökü kazınmadan barış olmaz." Ahmet\'in sesi soğuk. Ferman önünde. Kıtanın geleceği bu kararda.',
      ],
      choices: [
        Choice(
          textVariations: ['Fermanı imzala — kökten temizlensin', '"Siyasi zorunluluk." Kalemi al.'],
          statEffects: {},
          statLabel: 'Kanlı Barış',
          setsFlag2: 'soylu_katliami',
          clearsFlag: 'chain_h1',
          outcomeText: 'O gece yüzlerce çocuk dahil soylu ailesi yok edildi. Kıta titredi — ama isyan kalmadı.',
        ),
        Choice(
          textVariations: ['Fermanı imzala ama gece masumları gizlice kaçır', '"İmzalıyorum." — gece yarısı adamlarına gizli emir.'],
          statEffects: {},
          statLabel: "Geleceğin Umudu",
          setsFlag2: 'masumlari_kacir',
          clearsFlag: 'chain_h1',
          outcomeText: 'Ahmet sabah temizlik raporunu aldı. Ama kaçan çocuklar güvende — yıllar sonra seni arayacaklar.',
        ),
        Choice(
          textVariations: ['Ahmet\'i tutuklat — "Ben bebek katili değilim!"', '"Bu fermanı imzalamıyorum." Kılıcını çek.'],
          statEffects: {},
          statLabel: 'Parçalanan İttifak',
          setsFlag2: 'ahmeti_tutukla',
          clearsFlag: 'chain_h1',
          outcomeText: 'İttifak anında çöktü. Yeni bir savaş kapıda. Ama vicdanın temiz.',
        ),
      ],
    ),

    // H1 FAZ 2 — TEK BAŞINA YOLU
    GameEvent(
      id: 'p4_h1_dunyaya_karsi',
      title: 'Dünyaya Karşı Tek Başına',
      triggerAge: 52,
      baseAge: 52,
      chainGroup: 'h1',
      requiresFlag: 'kendi_tahtin',
      priority: 400,
      questionVariations: [
        'Kendi krallığını ilan ettin. Yedi lord birleşti. Ana kalen kuşatıldı, erzak bitti, surlar çatlıyor. Bu son an.',
        'Tahtını ilan ettin. Tüm kıta üzerine geldi. Kalenin surları yıkılmak üzere — son kozunu oyna.',
      ],
      choices: [
        Choice(
          textVariations: ['Yasaklı yeşil alev silahlarını kullan — orduları yak', '"Simyager! Fıçıları getir!"'],
          statEffects: {},
          statLabel: 'Yeşil Cehennem',
          setsFlag2: 'yasak_silah',
          clearsFlag: 'chain_h1',
          outcomeText: 'Ordular yandı. Kuşatma bozuldu. Ama toprak yüzyıllarca zehirlendi.',
        ),
        Choice(
          textVariations: ['Yedi lordun yedi şampiyonuna tek başına meydan oku', '"Hepsini tek tek vuracağım!" — Kapıyı aç.'],
          statEffects: {},
          statLabel: 'Efsanevi Düello',
          setsFlag2: 'efsanevi_duello',
          clearsFlag: 'chain_h1',
          outcomeText: 'Kapıyı açtın. Kıta seyrediyor. Bu an senindir.',
        ),
        Choice(
          textVariations: ['Kankusturan Emir ile karanlık pakt kur — ruhunu ve krallığının yarısını sat', '"Emir, seninle konuşmak istiyorum."'],
          statEffects: {},
          statLabel: "Gölgelerin Efendisi",
          setsFlag2: 'karanlik_pakt',
          clearsFlag: 'chain_h1',
          outcomeText: 'Emir\'in siyah atlıları gece kuşatmayı dağıttı. Tahtın korundu. Ama Emir\'in kuklasısın artık.',
        ),
      ],
    ),

    // H1 FAZ 3 — 9 FİNAL
    GameEvent(id: 'p4_h1_f_kul', title: 'Kül Çağı', triggerAge: 53, baseAge: 53, requiresFlag: 'baskent_kul_oldu', priority: 600, questionVariations: ['Başkent günlerce yandı. Milyonlarca masum hayatını kaybetti. Kıtanın medeniyeti yüz yıl geriye gitti. Kemiklerden bir taht kuruldu. Tarih seni ne diye anacak?'], choices: [Choice(textVariations: ['Kıyamet Getiren olarak tarihe geç'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Külden tahta oturdun. Tarih seni "Kıyamet Getiren" diye andı. Kan ve kül üzerine kurulu saltanat — sarsılmaz ama lanetli. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h1_f_deli', title: 'Deliyi Bağlamak', triggerAge: 53, baseAge: 53, requiresFlag: 'kaosu_durdur', priority: 600, questionVariations: ['Şehir kurtuldu. Deli Mehmet bunu asla unutmaz. Başkentin hakimi oldun ama yanında patlamaya hazır iki müttefik ile yaşıyorsun.'], choices: [Choice(textVariations: ['Bu gergin dengeyi yönet'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Şehri kurtardın. Müttefikler seni sevmiyor ama sana muhtaç. Baskı altında saltanat — zorlu ama onurlu. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h1_f_ihanet', title: 'Kanlı İhanet', triggerAge: 53, baseAge: 53, requiresFlag: 'son_dakika_ihaneti', priority: 600, questionVariations: ['Müttefikler kılıçtan geçirildi, tüm ordu sende. Kıtayı ihanet ve kan üzerine kazandın.'], choices: [Choice(textVariations: ['Kanla yazılan tarihi kabul et'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Tahtın ihanetten güçlü. Ama gölgen her zaman yanındaydı — kendi ordunun da bileceği bir sır. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h1_f_kanli_baris', title: 'Kanlı Barış', triggerAge: 53, baseAge: 53, requiresFlag: 'soylu_katliami', priority: 600, questionVariations: ['O gece yüzlerce masum can gitti. Elli yıl süren korkuya dayalı bir barış geldi. Demir yumrukla sarsılmaz hükümet.'], choices: [Choice(textVariations: ['Demirden barışı sürdür'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Masumların kanı üzerinde kurulu bir düzen. Sarsılmaz ama lekeli. Tarihin seni "Gaddar ama Kusursuz Kurucu" olarak yazdı. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h1_f_umut', title: "Geleceğin Umudu", triggerAge: 53, baseAge: 53, requiresFlag: 'masumlari_kacir', priority: 600, questionVariations: ['Çocuklar kurtuldu, Ahmet fark etmedi. Görünürde kanlı bir barışın mimarısın. Ama gerçekte umut tohumları ekttin.'], choices: [Choice(textVariations: ['Gizli mirasını koru'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Yıllar sonra kurtardığın çocuklar seni "Gizli Kurtarıcı" olarak buldu. Gerçek ortaya çıktı. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h1_f_parcalanan', title: 'Parçalanan İttifak', triggerAge: 53, baseAge: 53, requiresFlag: 'ahmeti_tutukla', priority: 600, questionVariations: ['İttifak bozuldu, yeni iç savaş başladı. Onurun lekesiz ama barış şansını kendi ellerinle yok ettin.'], choices: [Choice(textVariations: ['Onurunu taşıyarak savaş'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Ahmeti tutuklamak doğruydu. Bedeli yeni bir savaş oldu. Onurla başladı, onurla bitti. [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h1_f_yesil', title: 'Yeşil Cehennem', triggerAge: 53, baseAge: 53, requiresFlag: 'yasak_silah', priority: 600, questionVariations: ['Düşman eridi, kuşatma bitti. Ama toprak yüzyıllarca zehirlendi. "Deli Büyücü-Kral" olarak lanetlenirsin.'], choices: [Choice(textVariations: ['Lanetli zaferini kabul et'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Taht senin. Ama toprak çürüyor, halk seni lanetle anacak. Kazandın mı, kaybettin mi? [OYUN BİTTİ]')]),
    GameEvent(id: 'p4_h1_f_duello', title: 'Efsanenin Doğuşu', triggerAge: 53, baseAge: 53, requiresFlag: 'efsanevi_duello', priority: 600, questionVariations: ['Beş şampiyonu öldürdün. Altıncı kılıcı göğsüne sapladı. Yere düşmedin — yedincinin üzerine yürüdün.'], choices: [Choice(textVariations: ['Son adımı at'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Yedinci kılıç kalp atışını durdurduğunda kıta derin bir sessizliğe büründü. Düşman lordlar heykel dikti, adın bin yıl şarkılarda yaşadı. [OYUN BİTTİ - Destansı Ölüm]')]),
    GameEvent(id: 'p4_h1_f_golge', title: "Gölgelerin Efendisi", triggerAge: 53, baseAge: 53, requiresFlag: 'karanlik_pakt', priority: 600, questionVariations: ['Emir\'in ordusu seni kurtardı. Tahtında kalıyorsun ama her köşede siyah sancaklar var. Görünürde Kral, gerçekte Emir\'in kuklasısın.'], choices: [Choice(textVariations: ['Kuklalığı kabullen — ya da reddet'], statEffects: {}, statLabel: 'Oyun Sonu', setsFlag: 'isDead', deathReason: 'Altın kafes içinde kral. Emir gölgende seni yönetiyor. Tahtı korudun ama ruhunu sattın. [OYUN BİTTİ]')]),

  ];
}