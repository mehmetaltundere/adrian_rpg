import '../models/event.dart';
import '../models/choice.dart';
import '../models/game_flags.dart';
import '../models/lord_faction.dart';

List<GameEvent> buildPostFinaleEvents() {
  return [
    // =========================================================================
    // GENEL DOLDURUCU (FILLER) OLAYLAR (generic_ prefix'i olanlar silinmez, tekrar edebilir)
    // =========================================================================
    GameEvent(
      id: 'generic_p1_devriye',
      title: 'Rutin Devriye',
      triggerAge: 21,
      baseAge: 21,
      phaseOnly: GamePhase.phase1,
      priority: 1, // En düşük öncelik, diğerleri bitince çıkar
      questionVariations: [
        'Sınır boylarında sıradan ve sıkıcı bir devriye görevindesin.',
        'Haftalarca at sırtında gezmekten yoruldun. Birliğin dinlenmek istiyor.'
      ],
      choices: [
        Choice(
          textVariations: ['Askerleri zorla yürüt, disiplini sağla'],
          statEffects: {'liderlik': 1},
          statLabel: 'Liderlik',
          tensionEffect: 5,
        ),
        Choice(
          textVariations: ['Mola ver ve askerlerle şarap iç'],
          statEffects: {},
          statLabel: 'Dinlenme',
          tensionEffect: -5,
        ),
        Choice(
          textVariations: ['Köylülerden zorla erzak topla'],
          statEffects: {'vahset': 1},
          statLabel: 'Vahşet',
          goldEffect: 50,
        ),
      ],
    ),

    GameEvent(
      id: 'generic_p2_saray_dedikodusu',
      title: 'Saray Entrikası',
      triggerAge: 31,
      baseAge: 31,
      phaseOnly: GamePhase.phase2,
      priority: 1,
      questionVariations: [
        'Sarayda soylular arasında senin hakkında yersiz dedikodular dolaşıyor.',
        'Birkaç alt rütbeli lord, arkandan kuyunu kazmaya çalışıyor.'
      ],
      choices: [
        Choice(
          textVariations: ['Kulak asma, işine bak'],
          statEffects: {},
          statLabel: 'Umursamazlık',
          prestigeEffect: -10,
        ),
        Choice(
          textVariations: ['Dedikoduyu yayanları bul ve rüşvetle sustur'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Kurnaz',
          goldEffect: -200,
          prestigeEffect: 20,
        ),
        Choice(
          textVariations: ['İçlerinden birini ibretlik döv'],
          statEffects: {'vahset': 1},
          statLabel: 'Vahşet',
          tensionEffect: 10,
        ),
      ],
    ),

    GameEvent(
      id: 'generic_p3_yillarin_yorgunlugu',
      title: 'Geçip Giden Yıllar',
      triggerAge: 41,
      baseAge: 41,
      phaseOnly: GamePhase.phase3,
      priority: 1,
      questionVariations: [
        'Saçlarındaki aklar artıyor. Eski savaş yaraların soğuk havalarda sızlıyor.',
        'Saray bahçesinde otururken gençlik yıllarındaki hatalarını düşünüyorsun.'
      ],
      choices: [
        Choice(
          textVariations: ['Kitaplara gömülüp bilgeliği ara'],
          statEffects: {'politika': 1},
          statLabel: 'Bilgelik',
          tensionEffect: -10,
        ),
        Choice(
          textVariations: ['Eski silah arkadaşlarını yemeğe çağır'],
          statEffects: {},
          statLabel: 'Nostalji',
          goldEffect: -100,
          prestigeEffect: 10,
        ),
        Choice(
          textVariations: ['Beni rahat bırakın diye herkese bağır'],
          statEffects: {'vahset': 1},
          statLabel: 'Huysuzluk',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 1 (21 - 30 Yaş) - Savaş, Kervan, Yağma (Gençlik Yılları)
    // =========================================================================

    // 1. Sıradan Kervan Koruma
    GameEvent(
      id: 'p1_kervan_koruma',
      title: 'Tüccar Kervanı',
      triggerAge: 22,
      baseAge: 22,
      phaseOnly: GamePhase.phase1,
      priority: 10,
      questionVariations: [
        'Zengin bir tüccar kervanı sınırından geçerken koruma talep ediyor.',
        'Sınır boylarında bir kervan pusuda kalmış, yardım istiyorlar.'
      ],
      choices: [
        Choice(
          textVariations: ['Kervanı koru ve ödülünü al'],
          statEffects: {'guc': 1, 'liderlik': 1},
          statLabel: 'Güç/Lider',
          goldEffect: 100,
          prestigeEffect: 5,
        ),
        Choice(
          textVariations: ['Tüccarı yağmala ve mallarına el koy'],
          statEffects: {'vahset': 2, 'kurnazlik': 1},
          statLabel: 'Vahşet/Kurnaz',
          goldEffect: 300,
          prestigeEffect: -10,
          tensionEffect: 10,
        ),
        Choice(
          textVariations: ['Görmezden gel, beni ilgilendirmez'],
          statEffects: {},
          statLabel: 'Tarafsız',
        ),
      ],
    ),

    // 2. Büyük Savaş Zinciri (Chain: war_campaign)
    GameEvent(
      id: 'p1_savas_baslangic',
      title: 'Savaş Çanları',
      triggerAge: 25,
      baseAge: 25,
      phaseOnly: GamePhase.phase1,
      priority: 50, // Yüksek öncelikli
      chainGroup: 'war_campaign',
      questionVariations: [
        '{lord_name} ansızın batı krallığına savaş ilan etti. Orduyu senin komuta etmeni istiyor.',
        'Sınırda büyük bir ihlal oldu. {lord_title} ordunun başına geçmeni emretti.'
      ],
      choices: [
        Choice(
          textVariations: ['Ordunun başına geç ve düşmanın üstüne yürü'],
          statEffects: {'liderlik': 2, 'yigitlik': 1},
          statLabel: 'Lider/Yiğit',
          setsFlag: 'chain_war_campaign', // Zinciri başlatır
        ),
        Choice(
          textVariations: ['Emre karşı gel ve orduyu reddet'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Kurnaz/Korkak',
          prestigeEffect: -50,
          setsFlag: 'isDead', // Korkaklığın bedeli
        ),
        Choice(
          textVariations: ['Sadece bir bölük askerle destek ver'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Kurnaz',
          setsFlag: 'chain_war_campaign',
        ),
      ],
    ),

    // Savaş Zinciri - Aşama 1: Savaş Meydanı
    GameEvent(
      id: 'p1_savas_meydani',
      title: 'Kanlı Meydan',
      triggerAge: 25,
      baseAge: 25,
      requiresFlag: 'chain_war_campaign',
      chainGroup: 'war_campaign',
      priority: 100,
      questionVariations: [
        'Düşman ordusu vadide karşına çıktı. Sayıca üstünler ve merkezden ağır zırhlılarla yükleniyorlar.'
      ],
      choices: [
        Choice(
          textVariations: ['Merkeze karşı taarruz emri ver! (Kazanma Yolu)'],
          statEffects: {'yigitlik': 2, 'guc': 2},
          statLabel: 'Yiğit/Güç',
          prestigeEffect: 50,
          setsFlag: 'war_won', // Kazanma yoluna sap
        ),
        Choice(
          textVariations: ['Ordunun kanatlarına çekil ve savunmada kal (Esaret Yolu)'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Kurnaz',
          prestigeEffect: -20,
          setsFlag: 'war_lost', // Kaybetme yoluna sap
        ),
        Choice(
          textVariations: ['Ordunu bırakıp atınla kaç'],
          statEffects: {},
          statLabel: 'Kaçış',
          setsFlag: 'isDead', // İhanetin sonu
        ),
      ],
    ),

    // Savaş Zinciri - Kazanma Yolu: Gece Baskını
    GameEvent(
      id: 'p1_savas_zafer_gecesi',
      title: 'Gece Baskını',
      triggerAge: 25,
      baseAge: 25,
      requiresFlag: 'war_won',
      chainGroup: 'war_campaign',
      priority: 100,
      questionVariations: [
        'Zaferi kutlarken düşmanın elit suikastçileri gece kampta belirdi. Kılıçlar çekildi!'
      ],
      choices: [
        Choice(
          textVariations: ['Suikastçilerle bizzat dövüş!'],
          statEffects: {'vahset': 2, 'guc': 1},
          statLabel: 'Vahşet/Güç',
          prestigeEffect: 30,
          clearsFlag: 'chain_war_campaign', // Zincir burada zaferle biter
        ),
        Choice(
          textVariations: ['Nöbetçileri kalkan yapıp güvenliğe kaç'],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Kurnaz',
          clearsFlag: 'chain_war_campaign', // Zincir biter
        ),
        Choice(
          textVariations: ['Çadırdan fırlayıp ormana doğru koş'],
          statEffects: {},
          statLabel: 'Kaçış',
          setsFlag: 'isDead', // Ormanda avlanırsın
        ),
      ],
    ),

    // Savaş Zinciri - Kaybetme Yolu: Zindan ve İşkence
    GameEvent(
      id: 'p1_savas_esaret',
      title: 'Karanlık Zindan',
      triggerAge: 25,
      baseAge: 25,
      requiresFlag: 'war_lost',
      chainGroup: 'war_campaign',
      priority: 100,
      questionVariations: [
        'Düşman hattı yarıldı, esir düştün. Soğuk bir zindanda infazını bekliyorsun.'
      ],
      choices: [
        Choice(
          textVariations: ['Gardiyanı kandırıp anahtarları çal (Kaçış)'],
          statEffects: {'kurnazlik': 3},
          statLabel: 'Kurnaz',
          clearsFlag: 'chain_war_campaign', // Kurtulursun
        ),
        Choice(
          textVariations: ['Zincirlerini kırmaya çalış'],
          statEffects: {'guc': 3},
          statLabel: 'Güç',
          clearsFlag: 'chain_war_campaign', // Kurtulursun
        ),
        Choice(
          textVariations: ['Kaderine boyun eğ ve merhamet dilen'],
          statEffects: {},
          statLabel: 'Boyun Eğme',
          setsFlag: 'isDead', // İdam edilirsin
        ),
      ],
    ),


    // =========================================================================
    // FAZ 2 (31 - 40 Yaş) - Entrika, Evlilik, İhanet
    // =========================================================================

    // 1. Evlilik Senaryosu (Generic Phase 2)
    GameEvent(
      id: 'p2_evlilik',
      title: 'İttifak ve Kan',
      triggerAge: 32,
      baseAge: 32,
      phaseOnly: GamePhase.phase2,
      priority: 40,
      questionVariations: [
        '{lord_title}, gücünü pekiştirmen için krallığın soylu kadınlarından biriyle evlenmeni emretti.'
      ],
      choices: [
        Choice(
          textVariations: ['Zengin bir tüccarın kızıyla evlen (Altın getirir)'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Politika/Kurnaz',
          goldEffect: 1500,
          setsFlag: 'add_wife', // Karı ismini listeye ekler
        ),
        Choice(
          textVariations: ['Saygın bir soylunun kızıyla evlen (Prestij getirir)'],
          statEffects: {'liderlik': 1},
          statLabel: 'Lider/Saygınlık',
          prestigeEffect: 50,
          setsFlag: 'add_wife',
        ),
        Choice(
          textVariations: ['Evliliği reddet ve bağımsızlığını seç'],
          statEffects: {'yigitlik': 1},
          statLabel: 'Yiğit/İnatçı',
          tensionEffect: 20,
        ),
      ],
    ),

    // 2. Hasta Kral Zinciri (Chain: kings_illness)
    GameEvent(
      id: 'p2_hasta_kral_baslangic',
      title: 'Hasta Yatak',
      triggerAge: 35,
      baseAge: 35,
      phaseOnly: GamePhase.phase2,
      priority: 60,
      chainGroup: 'kings_illness',
      questionVariations: [
        '{lord_name} amansız bir hastalığa yakalandı. Krallık başsız kaldı ve gözler senin üzerinde.'
      ],
      choices: [
        Choice(
          textVariations: ['Geçici olarak naip ol ve konseyi yönet'],
          statEffects: {'liderlik': 2},
          statLabel: 'Liderlik',
          setsFlag: 'chain_kings_illness', // Zincir başlar
        ),
        Choice(
          textVariations: ['Kralı zehirleyerek acısına son ver ve tahtı al!'],
          statEffects: {'kurnazlik': 3, 'vahset': 1},
          statLabel: 'Kurnaz/Vahşet',
          setsFlag: 'chain_kings_illness', // Yine aynı zincirde suikast
        ),
        Choice(
          textVariations: ['Sessiz kalıp bir köşede izle'],
          statEffects: {},
          statLabel: 'Tarafsız',
          tensionEffect: 10,
        ),
      ],
    ),

    // Hasta Kral Zinciri - Aşama 1: Taht Kavgaları
    GameEvent(
      id: 'p2_hasta_kral_taht',
      title: 'Kanlı Taht',
      triggerAge: 35,
      baseAge: 35,
      requiresFlag: 'chain_kings_illness',
      chainGroup: 'kings_illness',
      priority: 100,
      questionVariations: [
        'Konsey seni devirmek için kiralık katiller tuttu. Gece odana gizlice girdiler!'
      ],
      choices: [
        Choice(
          textVariations: ['Kılıcını çekip hepsini kendi ellerinle doğra'],
          statEffects: {'guc': 2, 'vahset': 2},
          statLabel: 'Güç/Vahşet',
          prestigeEffect: 40,
          clearsFlag: 'chain_kings_illness', // Tahta çıkarsın
        ),
        Choice(
          textVariations: ['Önceden haber aldın, tuzak kurup onları odaya hapset'],
          statEffects: {'kurnazlik': 3},
          statLabel: 'Kurnaz',
          prestigeEffect: 20,
          clearsFlag: 'chain_kings_illness',
        ),
        Choice(
          textVariations: ['Pencereden atla ve şehri terk et'],
          statEffects: {},
          statLabel: 'Kaçış',
          setsFlag: 'isDead', // Düştün ve öldün
        ),
      ],
    ),

    // 3. Lord Suikastı (Dünya Durumunu Değiştirme)
    GameEvent(
      id: 'p2_lord_suikasti',
      title: 'Rakip Lordun Düşüşü',
      triggerAge: 38,
      baseAge: 38,
      phaseOnly: GamePhase.phase2,
      priority: 30,
      questionVariations: [
        'Gönülçelen Ahmet sınırlarımızda zaafiyet yarattı. Onu ortadan kaldırmak için harika bir fırsat var.'
      ],
      choices: [
        Choice(
          textVariations: ['Ahmet\'in çadırına sız ve onu uykusunda öldür!'],
          statEffects: {'kurnazlik': 3, 'vahset': 2},
          statLabel: 'Kurnaz/Vahşet',
          setsFlag: 'kill_lord_gonulcelenAhmet', // Lord ölür, bir daha gelmez
        ),
        Choice(
          textVariations: ['Onunla bir anlaşma yap ve gizlice rüşvet al'],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Kurnaz',
          goldEffect: 2000,
        ),
        Choice(
          textVariations: ['Böyle işlere bulaşmam'],
          statEffects: {},
          statLabel: 'Tarafsız',
        ),
      ],
    ),


    // =========================================================================
    // FAZ 3 (41 - 50 Yaş) - Varisler, Yaşlılık
    // =========================================================================

    // 1. Çocuk Doğumu
    GameEvent(
      id: 'p3_cocuk_dogumu',
      title: 'Yeni Bir Kan',
      triggerAge: 41,
      baseAge: 41,
      phaseOnly: GamePhase.phase3,
      priority: 50,
      questionVariations: [
        'Eşin {wife_name} sana sağlıklı bir varis verdi. Ancak sarayda bebeğe yönelik tehditler seziyorsun.'
      ],
      choices: [
        Choice(
          textVariations: ['Çocuğun için özel korumalar tut'],
          statEffects: {'liderlik': 1},
          statLabel: 'Lider/Koruyucu',
          goldEffect: -200,
          setsFlag: 'add_child', // Çocuğu kaydet
        ),
        Choice(
          textVariations: ['Tehdit edenleri bul ve ibretlik şekilde infaz et'],
          statEffects: {'vahset': 2},
          statLabel: 'Vahşet',
          setsFlag: 'add_child',
        ),
        Choice(
          textVariations: ['Kaderini tanrılara bırak'],
          statEffects: {},
          statLabel: 'Kaderci',
          setsFlag: 'add_child',
        ),
      ],
    ),

    // 2. Çocukların Rekabeti
    GameEvent(
      id: 'p3_cocuklarin_kavgasi',
      title: 'Miras Kavgası',
      triggerAge: 45,
      baseAge: 45,
      phaseOnly: GamePhase.phase3,
      priority: 20,
      questionVariations: [
        'Büyük oğlun {child_name}, güç sarhoşluğuyla senin otoriteni sorgulamaya başladı.'
      ],
      choices: [
        Choice(
          textVariations: ['Onu bir düelloya davet et ve gücünü göster'],
          statEffects: {'guc': 1, 'yigitlik': 1},
          statLabel: 'Güç/Yiğit',
          prestigeEffect: 20,
        ),
        Choice(
          textVariations: ['Saraydan sürgün et'],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Kurnaz',
          tensionEffect: -10,
        ),
        Choice(
          textVariations: ['Ona istediği rütbeyi ver'],
          statEffects: {},
          statLabel: 'Boyun Eğme',
          prestigeEffect: -30,
        ),
      ],
    ),


    // =========================================================================
    // FAZ 1 — HARAÇ SEFERİ ZİNCİRİ (chain: chain_harac_seferi)
    // =========================================================================

    GameEvent(
      id: 'p1_harac_seferi_baslangic',
      title: 'Haraç Seferi',
      triggerAge: 22,
      baseAge: 22,
      phaseOnly: GamePhase.phase1,
      priority: 50,
      questionVariations: [
        '{lord_name} seni komşu beyin topraklarına haraç toplamak için görevlendirdi. Kafile hazırlığın nasıl olacak?',
        'Bir haber geldi: {lord_title} haraç seferine seni seçti. Hangi kafileyle yola çıkacaksın?',
      ],
      choices: [
        Choice(
          textVariations: ['Hafif silahlı, hızlı bir kafileyle yola çık', 'Az asker, çok sürat — hafif kafileyle ilerle'],
          statEffects: {'kurnazlik': 1, 'ikna': 1},
          statLabel: 'Kurnaz/İkna',
          setsFlag: 'chain_harac_seferi',
          setsFlag2: 'hafif_kafile',
        ),
        Choice(
          textVariations: ['Ağır silahlı, güçlü bir kafileyle yola çık', 'Çok asker, tam teçhizat — güç gösterisiyle git'],
          statEffects: {'guc': 1, 'liderlik': 1},
          statLabel: 'Güç/Lider',
          setsFlag: 'chain_harac_seferi',
          setsFlag2: 'agir_kafile',
        ),
        Choice(
          textVariations: ['Sahte bir bahanesiyle görevi erteyle', 'Bu sefere katılamam — özür dile'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Kaçınma',
          prestigeEffect: -30,
          tensionEffect: 10,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_harac_yol_pusu',
      title: 'Yolda Pusu',
      triggerAge: 22,
      baseAge: 22,
      chainGroup: 'chain_harac_seferi',
      requiresFlag: 'hafif_kafile',
      priority: 100,
      questionVariations: [
        'Hafif kafileni pusuya düşürdüler! Ormandan ok yağmuru başladı.',
        'Dar bir geçitte eşkıyalar yolunuzu kesti — az askerinle ne yapacaksın?',
      ],
      choices: [
        Choice(
          textVariations: ['Kılıcını çek ve savaş!', 'Adamlarına "İleri!" diye bağır ve öne atıl'],
          statEffects: {'guc': 2, 'yigitlik': 1},
          statLabel: 'Güç/Yiğit',
          prestigeEffect: 10,
        ),
        Choice(
          textVariations: ['Atını sürerek oradan uzaklaş', 'Geri çekil ve en yakın köye sığın'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Geri çekilme',
          goldEffect: -50,
        ),
        Choice(
          textVariations: ['Eşkıya reisiyle müzakere et', 'Başlarını bul ve geçiş parası teklif et'],
          statEffects: {'ikna': 1, 'politik': 1},
          statLabel: 'İkna',
          goldEffect: -100,
          prestigeEffect: 5,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_harac_kale_kapisi',
      title: 'Kale Kapısında',
      triggerAge: 23,
      baseAge: 23,
      chainGroup: 'chain_harac_seferi',
      priority: 100,
      questionVariations: [
        'Nihayet bey\'in kalesine ulaştınız. Kapı muhafızları sizi soğuk karşıladı.',
        'Kalenin önüne geldiniz. Bey\'in adamları bekliyordu — güleryüzle değil.',
      ],
      choices: [
        Choice(
          textVariations: ['Kendini tanıt ve {lord_name}\'in adına giriş iste', 'Kimliğini bildir, itinalı şekilde geç'],
          statEffects: {'onur': 1, 'sadakat': 1},
          statLabel: 'Onur/Sadakat',
        ),
        Choice(
          textVariations: ['Muhafızları tehdit et: "Kapıyı aç yoksa..."', 'Bizi bekletme diye bağır'],
          statEffects: {'vahset': 1, 'liderlik': 1},
          statLabel: 'Vahşet/Lider',
          tensionEffect: 10,
        ),
        Choice(
          textVariations: ['Başmuhafıza gizlice rüşvet teklif et', 'Bir avuç altın uzat ve göz kırp'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Kurnaz',
          goldEffect: -100,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_harac_salon',
      title: 'Haraç Sahnesi',
      triggerAge: 24,
      baseAge: 24,
      chainGroup: 'chain_harac_seferi',
      priority: 100,
      questionVariations: [
        'Bey taht salonunda seni karşıladı. {lord_name}\'nin haraç talebi masaya yatırıldı.',
        'Bey direnç gösteriyor. Pazarlık saati geldi.',
      ],
      choices: [
        Choice(
          textVariations: ['Tam miktarı talep et, reddederse tehdit et', 'Pazarlık kabul etmiyorum — ya ödersin ya...'],
          statEffects: {'liderlik': 2, 'vahset': 1},
          statLabel: 'Lider/Vahşet',
          goldEffect: 500,
          prestigeEffect: 20,
          tensionEffect: 15,
          clearsFlag: 'chain_harac_seferi',
        ),
        Choice(
          textVariations: ['İndirim kabul et ve dostane çözüm bul', 'Azını alıp güler yüzle dön'],
          statEffects: {'ikna': 1, 'onur': 1},
          statLabel: 'İkna/Onur',
          goldEffect: 200,
          prestigeEffect: 10,
          clearsFlag: 'chain_harac_seferi',
        ),
        Choice(
          textVariations: ['Haracı sil, onu resmi müttefik yap', 'Para yerine sadakat andı al'],
          statEffects: {'politik': 2, 'ikna': 1},
          statLabel: 'Politik/İkna',
          goldEffect: -100,
          prestigeEffect: 35,
          setsFlag: 'harac_ittifak_kuruldu',
          clearsFlag: 'chain_harac_seferi',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 1 — TURNUVA ZİNCİRİ (chain: chain_turnuva)
    // =========================================================================

    GameEvent(
      id: 'p1_turnuva_hazirlik',
      title: 'Turnuva Hazırlığı',
      triggerAge: 23,
      baseAge: 23,
      phaseOnly: GamePhase.phase1,
      priority: 40,
      questionVariations: [
        '{lord_name} bir şövalye turnuvası düzenledi. Silahını ve taktiklerini seç.',
        'Büyük bir turnuva başlıyor. Sahaya nasıl çıkacaksın?',
      ],
      choices: [
        Choice(
          textVariations: ['At sırtında mızrakla katıl', 'Süvari düellosu — at ve mızrak'],
          statEffects: {'guc': 1, 'yigitlik': 1},
          statLabel: 'Güç/Yiğit',
          setsFlag: 'chain_turnuva',
        ),
        Choice(
          textVariations: ['Kılıç ve kalkanla yaya düello', 'Zemin savaşçısı olarak katıl'],
          statEffects: {'dayaniklilik': 1, 'onur': 1},
          statLabel: 'Dayanıklı/Onur',
          setsFlag: 'chain_turnuva',
        ),
        Choice(
          textVariations: ['Bu sefer pas geç, kenardan izle', 'Turnuvaya katılma'],
          statEffects: {},
          statLabel: 'Seyirci',
          prestigeEffect: -5,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_turnuva_rakip1',
      title: 'İlk Rakip',
      triggerAge: 23,
      baseAge: 23,
      chainGroup: 'chain_turnuva',
      priority: 100,
      questionVariations: [
        'İlk rakibin yaşlı ama deneyimli bir şövalye. Hareketleri yavaş, savunması sağlam.',
        'Karşında tecrübeli biri var — her numarayı biliyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Agresif taarruzla boşluk aç', 'Hızlı saldırıyla onu geride bırak'],
          statEffects: {'yigitlik': 2, 'guc': 1},
          statLabel: 'Yiğit/Güç',
          prestigeEffect: 15,
          setsFlag: 'turnuva_r1_kazandi',
        ),
        Choice(
          textVariations: ['Sabırla bekle, yorulmasını izle', 'Savunmada kal ve hatasını bekle'],
          statEffects: {'dayaniklilik': 1, 'kurnazlik': 1},
          statLabel: 'Dayanıklı/Kurnaz',
          prestigeEffect: 10,
          setsFlag: 'turnuva_r1_kazandi',
        ),
        Choice(
          textVariations: ['Kuralların sınırında hile yap', 'Gözleri kamaştır ve beklenmedik hamle yap'],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Kurnaz',
          tensionEffect: 5,
          setsFlag: 'turnuva_r1_kazandi',
        ),
      ],
    ),

    GameEvent(
      id: 'p1_turnuva_rakip2',
      title: 'Zorlu Rakip',
      triggerAge: 23,
      baseAge: 23,
      chainGroup: 'chain_turnuva',
      priority: 100,
      questionVariations: [
        'İkinci rakibin genç ve vahşi. Tahmin edilemez hareketlerle geliyor.',
        'Karşındaki savaşçı deliyle deli arasında. Saf kaos.',
      ],
      choices: [
        Choice(
          textVariations: ['Gücüne güç kat, sahayı doldur', 'Ona karşı daha sert vur'],
          statEffects: {'guc': 2, 'vahset': 1},
          statLabel: 'Güç/Vahşet',
          prestigeEffect: 20,
        ),
        Choice(
          textVariations: ['Hareketini oku ve akıllıca döv', 'Kaosu kurnazlıkla gönder'],
          statEffects: {'kurnazlik': 2, 'yigitlik': 1},
          statLabel: 'Kurnaz/Yiğit',
          prestigeEffect: 15,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_turnuva_final',
      title: 'Turnuva Finali',
      triggerAge: 24,
      baseAge: 24,
      chainGroup: 'chain_turnuva',
      priority: 100,
      questionVariations: [
        'Final! Kalabalık nefesini tutuyor. Rakibin son derece güçlü ve dinlenmiş.',
        'Büyük an geldi. Şampiyon olmak için son bir engel kaldı önünde.',
      ],
      choices: [
        Choice(
          textVariations: ['Tüm gücünü son saldırıya ver', 'Göğüs göğüse, son hamleyle yıkıl üstüne!'],
          statEffects: {'guc': 2, 'yigitlik': 2},
          statLabel: 'Güç/Yiğit',
          prestigeEffect: 50,
          goldEffect: 200,
          setsFlag: 'turnuva_kazandi',
          clearsFlag: 'chain_turnuva',
        ),
        Choice(
          textVariations: ['Geri çekil, yorulmasını sağla, bitir', 'Zekice manevralarla avantaj kur ve kazan'],
          statEffects: {'kurnazlik': 2, 'dayaniklilik': 1},
          statLabel: 'Kurnaz/Dayanıklı',
          prestigeEffect: 35,
          goldEffect: 100,
          setsFlag: 'turnuva_kazandi',
          clearsFlag: 'chain_turnuva',
        ),
        Choice(
          textVariations: ['Yenilgiyi kabul et, şereflice çekil', 'Teslim ol'],
          statEffects: {'onur': 1},
          statLabel: 'Onur',
          prestigeEffect: -20,
          clearsFlag: 'chain_turnuva',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 1 — LORD ÖZEL GÖREV (lordOnly bazlı, 7 ayrı event)
    // =========================================================================

    GameEvent(
      id: 'p1_lord_ozel_musakkaan',
      title: 'Kuzeyin Kanı',
      triggerAge: 24,
      baseAge: 24,
      lordOnly: LordFaction.musakkaan,
      phaseOnly: GamePhase.phase1,
      priority: 35,
      questionVariations: [
        'Musakkaan seni çağırdı: "Kuzey sınırındaki köy haracı reddetti. Git ve Kuzey\'in ne demek olduğunu öğret."',
        'Emirler geldi — direnen bir köy var kuzeyde. Musakkaan "İbret olsun" diyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Köye gir, yakıp yıkarak herkesi sindirdir', 'Acımasızca cezalandır — kimse ağzını açamasın'],
          statEffects: {'vahset': 2, 'guc': 1},
          statLabel: 'Vahşet/Güç',
          prestigeEffect: 20,
          tensionEffect: 10,
        ),
        Choice(
          textVariations: ['Sadece köy reisini idam et, gerisine dokunma', 'Lideri ortada öldür, kalanları bırak'],
          statEffects: {'liderlik': 1, 'acimasizlik': 1},
          statLabel: 'Lider/Acımasız',
          prestigeEffect: 10,
        ),
        Choice(
          textVariations: ['Köylüleri dinle, haracı azalt', 'Çözüm bul, onları müttefik yap'],
          statEffects: {'merhamet': 1, 'ikna': 1},
          statLabel: 'Merhamet/İkna',
          prestigeEffect: -10,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_lord_ozel_kizil',
      title: 'Tek Ruh, Bin Kılıç',
      triggerAge: 24,
      baseAge: 24,
      lordOnly: LordFaction.kizilSafakUgur,
      phaseOnly: GamePhase.phase1,
      priority: 35,
      questionVariations: [
        'Uğur seni yanına çağırdı: "Doğu birlikleri dağınık. Git ve onları tek yürek yap."',
        'Kızıl Şafak\'ın müttefik birlikleri moral kaybında. Onları toparlamak sana düştü.',
      ],
      choices: [
        Choice(
          textVariations: ['Sert bir konuşmayla disiplini yeniden tesis et', 'Kışlaya gir, bağıra bağıra düzeni kur'],
          statEffects: {'liderlik': 2, 'sadakat': 1},
          statLabel: 'Liderlik/Sadakat',
          prestigeEffect: 25,
        ),
        Choice(
          textVariations: ['Her askerle tek tek konuş, morallerini düzelt', 'Onları dinle, sonra harekete geçir'],
          statEffects: {'ikna': 2, 'sadakat': 1},
          statLabel: 'İkna/Sadakat',
          prestigeEffect: 15,
        ),
        Choice(
          textVariations: ['Göstermelik bir konuşma yap, işi bitmiş say', 'Kendi çıkarını gözet, görünürde toparla'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Kurnaz',
          goldEffect: 150,
          prestigeEffect: -5,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_lord_ozel_osmaniye',
      title: 'Dağ Geçidinin Bekçisi',
      triggerAge: 24,
      baseAge: 24,
      lordOnly: LordFaction.demirYurekOsmaniye,
      phaseOnly: GamePhase.phase1,
      priority: 35,
      questionVariations: [
        'Osmaniye emretti: "Kuzey geçidini üç gün tut. Kim gelirse gelsin — çekilmeyeceksin."',
        '"Dağ geçidi düşerse, biz düşeriz." Osmaniye bunu sana söyledi ve gözlerini kısmadı.',
      ],
      choices: [
        Choice(
          textVariations: ['Geçidi sonuna kadar tut, bir adım geri atma', 'Emrin gereği orada dikilip kal'],
          statEffects: {'dayaniklilik': 3, 'onur': 2},
          statLabel: 'Dayanıklı/Onur',
          prestigeEffect: 30,
        ),
        Choice(
          textVariations: ['Savunmak yerine öncü baskın düzenle', 'Düşmanı geçide gelmeden durdur'],
          statEffects: {'yigitlik': 2, 'guc': 1},
          statLabel: 'Yiğit/Güç',
          prestigeEffect: 15,
        ),
        Choice(
          textVariations: ['Kısmen tut, yardım bekle', 'Stratejik çekilme uygula'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Kurnaz',
          prestigeEffect: -15,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_lord_ozel_ahmet',
      title: 'Söz ve Gölge',
      triggerAge: 24,
      baseAge: 24,
      lordOnly: LordFaction.gonulcelenAhmet,
      phaseOnly: GamePhase.phase1,
      priority: 35,
      questionVariations: [
        'Ahmet fısıldadı: "O tüccar loncası bize rakip. Kılıçla değil, kelimeyle yıkacaksın onu."',
        '"Silah değil zeka ister bu iş." Ahmet sana bir lonca çökertme görevi verdi.',
      ],
      choices: [
        Choice(
          textVariations: ['Lonca içine casus yerleştir, içten parçala', 'Yanlış bilgi yay, üyeler arasına nifak sok'],
          statEffects: {'kurnazlik': 2, 'politik': 2},
          statLabel: 'Kurnaz/Politik',
          prestigeEffect: 20,
        ),
        Choice(
          textVariations: ['Lonca başkanını rüşvetle satın al', 'Ona iyi bir teklif ver, gerisi kendiliğinden çözülür'],
          statEffects: {'ikna': 1, 'kurnazlik': 1},
          statLabel: 'İkna/Kurnaz',
          goldEffect: -300,
          prestigeEffect: 15,
        ),
        Choice(
          textVariations: ['Hileli oyunlar oynamam — açıkça rekabet et', 'Görevi reddedip şeffaf davran'],
          statEffects: {'onur': 1},
          statLabel: 'Onur',
          prestigeEffect: -15,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_lord_ozel_mehmet',
      title: 'Gecenin Ateşi',
      triggerAge: 24,
      baseAge: 24,
      lordOnly: LordFaction.deliMehmet,
      phaseOnly: GamePhase.phase1,
      priority: 35,
      questionVariations: [
        'Deli Mehmet gece yarısı kapına vurdu. "Git, o köyü yak. Kimse bilmeyecek."',
        '"Korkma, kaos güzeldir." Mehmet sana bir yangın emri verdi. Ne yapacaksın?',
      ],
      choices: [
        Choice(
          textVariations: ['Emre uy — gece gidip köyü ateşe ver', 'Mehmet\'in dediğini yap, sonucu düşünme'],
          statEffects: {'vahset': 2, 'kaos': 2},
          statLabel: 'Vahşet/Kaos',
          prestigeEffect: 25,
          tensionEffect: 20,
        ),
        Choice(
          textVariations: ['Köye git ama ateş yakma, sadece gözle', 'Görünürde itaat et ama zarar verme'],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Kurnaz',
          prestigeEffect: 5,
        ),
        Choice(
          textVariations: ['Emri reddet — bu masumları yakmaktır', 'Mehmet\'e karşı gel'],
          statEffects: {'merhamet': 2, 'onur': 1},
          statLabel: 'Merhamet/Onur',
          prestigeEffect: -20,
          tensionEffect: 15,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_lord_ozel_yigit',
      title: 'Zayıfın Sonu',
      triggerAge: 24,
      baseAge: 24,
      lordOnly: LordFaction.yigitKralKatili,
      phaseOnly: GamePhase.phase1,
      priority: 35,
      questionVariations: [
        'Yiğit Kral Katili bir lordun üstünü çizdi. "Bu adama susturmayı söyle. Kalıcı olarak."',
        '"Güçlü olan hak eder." — bu lord güçlü değil. Senden bunu düzeltmeni istedi.',
      ],
      choices: [
        Choice(
          textVariations: ['Emri yerine getir — lordu ortadan kaldır', 'Suikastı sessizce organize et'],
          statEffects: {'zalimlik': 2, 'liderlik': 1},
          statLabel: 'Zalim/Lider',
          prestigeEffect: 30,
          tensionEffect: 10,
          setsFlag: 'lord_yigit_ozel_yapildi',
        ),
        Choice(
          textVariations: ['Lordu öldürme, sürgüne gönder', 'Toprağından uzaklaştır ama canına kıyma'],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Kurnaz',
          prestigeEffect: 10,
          tensionEffect: 15,
        ),
        Choice(
          textVariations: ['Lordu uyar ve kaçmasına izin ver', 'Emri reddet, lordun kaçışına göz yum'],
          statEffects: {'onur': 1, 'merhamet': 1},
          statLabel: 'Onur/Merhamet',
          prestigeEffect: -20,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_lord_ozel_emir',
      title: 'Kılıç ve Altın',
      triggerAge: 24,
      baseAge: 24,
      lordOnly: LordFaction.kankusturanEmir,
      phaseOnly: GamePhase.phase1,
      priority: 35,
      questionVariations: [
        'Kankusturan Emir yeni fethedilen topraklardan vergi toplamayı sana verdi. "Acımasız ol."',
        '"Merhamet göstermek zayıflıktır." Emir bunu söyledikten sonra vergi görevi sana düştü.',
      ],
      choices: [
        Choice(
          textVariations: ['Her şeyi al — direnenlerden zorla kopar', 'Emri harfiyen uygula, fazlasını da al'],
          statEffects: {'acimasizlik': 2, 'hirs': 2},
          statLabel: 'Acımasız/Hırs',
          goldEffect: 600,
          prestigeEffect: 20,
          tensionEffect: 20,
        ),
        Choice(
          textVariations: ['Sadece hakkını al, fazlasına karışma', 'Adil davran ve insanlara dokunma'],
          statEffects: {'onur': 1, 'dayaniklilik': 1},
          statLabel: 'Onur/Dayanıklı',
          goldEffect: 250,
          prestigeEffect: 5,
        ),
        Choice(
          textVariations: ['Fazla al ama farkı cebe at', 'Bir kısmını kendine sakla'],
          statEffects: {'hirs': 2, 'kurnazlik': 1},
          statLabel: 'Hırs/Kurnaz',
          goldEffect: 800,
          prestigeEffect: -10,
          tensionEffect: 5,
        ),
      ],
    ),

    // =========================================================================
    // FAZ 1 — KALAN OLAYLAR (Rastgele havuz)
    // =========================================================================

    GameEvent(
      id: 'p1_lordun_yaralanmasi',
      title: 'Lord Yaralandı',
      triggerAge: 25,
      baseAge: 25,
      phaseOnly: GamePhase.phase1,
      priority: 20,
      questionVariations: [
        '{lord_name} bir savaşta ağır yaralandı. Adamları yardım bekliyor.',
        'Haber geldi: {lord_title} muharebe meydanında kılıç yedi. Nerede duruyorsun?',
      ],
      choices: [
        Choice(
          textVariations: ['Her şeyi bırak, lorduna koş', 'Hemen at sırtına bin, yanına git'],
          statEffects: {'sadakat': 2, 'merhamet': 1},
          statLabel: 'Sadakat/Merhamet',
          prestigeEffect: 15,
        ),
        Choice(
          textVariations: ['Durumu fırsata çevir — zayıflıkken müzakere et', 'Lordun zayıf anını kullan'],
          statEffects: {'kurnazlik': 1, 'hirs': 1},
          statLabel: 'Kurnaz/Hırs',
          goldEffect: 100,
        ),
        Choice(
          textVariations: ['Bir hekim gönder ve bekle', 'Tedaviyi uzaktan yönet'],
          statEffects: {'politik': 1},
          statLabel: 'Mesafeli',
          goldEffect: -50,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_lordun_dusere_dusmesi',
      title: 'Lord Çöküyor',
      triggerAge: 26,
      baseAge: 26,
      phaseOnly: GamePhase.phase1,
      priority: 25,
      questionVariations: [
        '{lord_name} rakipleri tarafından köşeye sıkıştırıldı. Saflarını kaybediyor.',
        'Haber: {lord_title} siyasi darbe tehlikesiyle karşı karşıya. Yanında mı olacaksın?',
      ],
      choices: [
        Choice(
          textVariations: ['Hızla yardıma koş — lordun arkasında dur', 'Sadakatini kanıtla'],
          statEffects: {'sadakat': 3, 'liderlik': 1},
          statLabel: 'Sadakat/Lider',
          prestigeEffect: 25,
        ),
        Choice(
          textVariations: ['İzle, lord düşerse sıradaki adıma bak', 'Hareketsiz kal, rüzgarın yönüne bak'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Bekle/Gör',
          setsFlag: 'chain_lordsuz',
          setsFlag2: 'lordsuz_kaldı',
        ),
        Choice(
          textVariations: ['Fırsatı kolla — lord düşünce üstüne at', 'Lordun zayıflığından kazan'],
          statEffects: {'hirs': 2, 'zalimlik': 1},
          statLabel: 'Fırsatçı',
          setsFlag: 'chain_lordsuz',
          setsFlag2: 'lordsuz_kaldı',
        ),
      ],
    ),

    GameEvent(
      id: 'p1_lordsuz_kalma',
      title: 'Lordsuz Gün',
      triggerAge: 26,
      baseAge: 26,
      chainGroup: 'chain_lordsuz',
      requiresFlag: 'lordsuz_kaldı',
      priority: 100,
      questionVariations: [
        'Lord düştü. Ordusuz, bayraksız, borçlu kaldın. Sıradaki adım ne?',
        'Eski lordun çöktü. Saf tutanlar dağıldı. Hangi yolu seçeceksin?',
      ],
      choices: [
        Choice(
          textVariations: ['Başka bir lorda biat et — en güçlüsünü seç', 'Hızla yeni bir efendi bul'],
          statEffects: {'politik': 1, 'kurnazlik': 1},
          statLabel: 'Politik/Kurnaz',
          prestigeEffect: -5,
          clearsFlag: 'chain_lordsuz',
        ),
        Choice(
          textVariations: ['Bağımsız kal, kendi kaderine hükmet', 'Kimseye boyun eğme'],
          statEffects: {'yigitlik': 2, 'onur': 1},
          statLabel: 'Yiğit/Onur',
          tensionEffect: 20,
          clearsFlag: 'chain_lordsuz',
        ),
        Choice(
          textVariations: ['Düşmüş lordun mallarına el at', 'Mirasını ve toprağını al'],
          statEffects: {'hirs': 2, 'acimasizlik': 1},
          statLabel: 'Hırs/Acımasız',
          goldEffect: 400,
          prestigeEffect: -15,
          clearsFlag: 'chain_lordsuz',
        ),
      ],
    ),

    GameEvent(
      id: 'p1_kis_seferi',
      title: 'Kış Seferi',
      triggerAge: 27,
      baseAge: 27,
      phaseOnly: GamePhase.phase1,
      priority: 30,
      questionVariations: [
        '{lord_name} kış ortasında bir sefer emri verdi. Askerlerin donacak.',
        'Kar fırtınasında ilerleme emri. Askerler moralsiz — ne yapacaksın?',
      ],
      choices: [
        Choice(
          textVariations: ['Emre uy, soğuğa rağmen ilerle', 'Askerleri motive et ve yürüyüşe geç'],
          statEffects: {'liderlik': 2, 'dayaniklilik': 1},
          statLabel: 'Lider/Dayanıklı',
          setsFlag: 'chain_kis',
          tensionEffect: 10,
        ),
        Choice(
          textVariations: ['İlkbahara kadar bekle, bahane üret', 'Emri ertele'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Kurnaz',
          prestigeEffect: -15,
        ),
        Choice(
          textVariations: ['Erzak ve kürk temin et, yavaş ilerle', 'Hazırlıklı çık, seferi uzat'],
          statEffects: {'onur': 1, 'liderlik': 1},
          statLabel: 'Onur/Lider',
          setsFlag: 'chain_kis',
          goldEffect: -150,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_asker_isyani',
      title: 'Asker İsyanı',
      triggerAge: 27,
      baseAge: 27,
      chainGroup: 'chain_kis',
      priority: 100,
      questionVariations: [
        'Askerler donmuş çadırlarda isyana kalktı. Silahlarını sana doğrulttular.',
        'Öncü birlik bayrağı indirdi. "Dönmek istiyoruz" diye bağırıyorlar.',
      ],
      choices: [
        Choice(
          textVariations: ['İsyancıların liderini idam et, diğerlerine ibret olsun', 'İleri gelenleri yakala, geri kalanları korkut'],
          statEffects: {'vahset': 2, 'liderlik': 1},
          statLabel: 'Vahşet/Lider',
          prestigeEffect: 10,
          tensionEffect: 15,
          clearsFlag: 'chain_kis',
        ),
        Choice(
          textVariations: ['Şikayetleri dinle, söz ver ve devam et', 'Onlara ek erzak ve söz ver'],
          statEffects: {'ikna': 2, 'liderlik': 1},
          statLabel: 'İkna/Lider',
          goldEffect: -100,
          clearsFlag: 'chain_kis',
        ),
        Choice(
          textVariations: ['Seferi iptal et, geri dön', 'İsyana boyun eğ'],
          statEffects: {},
          statLabel: 'Çekilme',
          prestigeEffect: -25,
          clearsFlag: 'chain_kis',
        ),
      ],
    ),

    GameEvent(
      id: 'p1_kizilsafak_casusu',
      title: 'Düşman Casusu',
      triggerAge: 25,
      baseAge: 25,
      phaseOnly: GamePhase.phase1,
      priority: 20,
      questionVariations: [
        '{random_enemy_lord}\'un bir casusu ordugahında yakalandı. Elinde belgeler var.',
        'Adamların bir yabancıyı tutukladı. Üstündeki iz {random_enemy_lord}\'a işaret ediyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Casusu öldür ve lorduna bildir', 'Başını al, belgelerle git'],
          statEffects: {'vahset': 1, 'sadakat': 1},
          statLabel: 'Vahşet/Sadakat',
          prestigeEffect: 10,
          tensionEffect: 10,
        ),
        Choice(
          textVariations: ['Casusu çevir — gizli ajan olarak kullan', 'Ona iyi teklif yap, kendi adına çalıştır'],
          statEffects: {'kurnazlik': 2, 'politik': 1},
          statLabel: 'Kurnaz/Politik',
          setsFlag: 'casusu_dondurdu',
        ),
        Choice(
          textVariations: ['Casusu lorduna teslim et, karar ona ait', 'Meseleyi üst makama ilet'],
          statEffects: {'sadakat': 2},
          statLabel: 'Sadakat',
          prestigeEffect: 15,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_ordu_hastaligi',
      title: 'Orduda Veba',
      triggerAge: 26,
      baseAge: 26,
      phaseOnly: GamePhase.phase1,
      priority: 20,
      questionVariations: [
        'Ordugahta gizemli bir hastalık yayılıyor. Her gün yeni asker yatağa düşüyor.',
        'Veba mı, zehir mi? Bilinmiyor. Ama askerler ölüyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Hastaları karantinaya al, hekim getirt', 'Bölgeyi izole et, tedavi başlat'],
          statEffects: {'dayaniklilik': 1, 'liderlik': 1},
          statLabel: 'Dayanıklı/Lider',
          goldEffect: -200,
          prestigeEffect: 10,
        ),
        Choice(
          textVariations: ['Hastaları kamptan uzaklaştır — kimse bilmesin', 'Sessizce çıkar, salgını örtbas et'],
          statEffects: {'acimasizlik': 1, 'kurnazlik': 1},
          statLabel: 'Acımasız/Kurnaz',
          tensionEffect: 15,
        ),
        Choice(
          textVariations: ['Sefer devam etsin, hastalar geride kalsın', 'Zayıflar elensin, güçlü olan ilerler'],
          statEffects: {'guc': 1, 'acimasizlik': 2},
          statLabel: 'Güç/Acımasız',
          tensionEffect: 20,
          prestigeEffect: -10,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_osmaniye_yardim_mesaji',
      title: 'Dağlardan Çığlık',
      triggerAge: 27,
      baseAge: 27,
      phaseOnly: GamePhase.phase1,
      forbiddenChosenLord: LordFaction.demirYurekOsmaniye,
      priority: 20,
      questionVariations: [
        'Demir Yürek Osmaniye dağ geçitlerinde kuşatıldı. Yardım istedi.',
        'Osmaniye\'nin habercisi yetişti: "İki gün içinde yardım gelmezse kalıyoruz."',
      ],
      choices: [
        Choice(
          textVariations: ['Kuvvet gönder, Osmaniye\'yi kurtar', 'Birlikleri yolla — bir müttefik değerlidir'],
          statEffects: {'sadakat': 1, 'liderlik': 1},
          statLabel: 'Sadakat/Lider',
          goldEffect: -100,
          prestigeEffect: 15,
        ),
        Choice(
          textVariations: ['Kibarca reddet, kendi lordunun iznini bekle', 'Bu sefere karışamam'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Tarafsız',
          prestigeEffect: -5,
        ),
        Choice(
          textVariations: ['Yardım karşılığında ileride bir iyilik iste', 'Borç kartı olarak oyna'],
          statEffects: {'kurnazlik': 1, 'politik': 1},
          statLabel: 'Kurnaz/Politik',
          goldEffect: 50,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_ahmet_teklifi',
      title: 'İpekten Tuzak',
      triggerAge: 28,
      baseAge: 28,
      phaseOnly: GamePhase.phase1,
      forbiddenChosenLord: LordFaction.gonulcelenAhmet,
      priority: 20,
      questionVariations: [
        'Gönülçelen Ahmet\'in elçisi geldi: "{lord_name}\'i devre dışı bırakırsak her ikiniz de kazanır."',
        'Ahmet sana gizli bir teklif gönderdi. Cazip ama tehlikeli görünüyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Teklifi kabul et — gizli anlaşma yap', 'El sıkış'],
          statEffects: {'ikna': 1, 'politik': 2},
          statLabel: 'İkna/Politik',
          goldEffect: 300,
          setsFlag: 'ahmet_gizli_anlasma',
        ),
        Choice(
          textVariations: ['Teklifi reddet — sadakatini koru', 'Ahmet\'in elçisini geri çevir'],
          statEffects: {'onur': 1, 'sadakat': 1},
          statLabel: 'Onur/Sadakat',
          prestigeEffect: 10,
        ),
        Choice(
          textVariations: ['Lorduna bildir, sadakatini ispat et', 'Teklifi {lord_name}\'e götür'],
          statEffects: {'sadakat': 2, 'liderlik': 1},
          statLabel: 'Sadakat/Lider',
          prestigeEffect: 20,
          setsFlag: 'ahmet_teklif_ifsa',
        ),
      ],
    ),

    GameEvent(
      id: 'p1_musakkaan_saldirisi',
      title: 'Kuzey Fırtınası',
      triggerAge: 25,
      baseAge: 25,
      phaseOnly: GamePhase.phase1,
      forbiddenChosenLord: LordFaction.musakkaan,
      priority: 25,
      questionVariations: [
        'Musakkaan\'ın akıncıları sınırı geçti. Köyleri yakıyorlar.',
        'Kuzeyden çığlık var: Musakkaan\'ın ordusu sınırda. Ne yapıyorsun?',
      ],
      choices: [
        Choice(
          textVariations: ['Karşı koy — sınırı savun', 'Birlikleri topla ve geri it'],
          statEffects: {'guc': 2, 'yigitlik': 1},
          statLabel: 'Güç/Yiğit',
          prestigeEffect: 20,
          tensionEffect: 15,
        ),
        Choice(
          textVariations: ['Müzakere talep et — ateşkes sağla', 'Elçi gönder, zaman kazan'],
          statEffects: {'ikna': 1, 'politik': 1},
          statLabel: 'İkna/Politik',
          tensionEffect: 5,
        ),
        Choice(
          textVariations: ['Toprağı bırak, çekil ve güçlen', 'Şimdilik geri çekil, toprak geri alınır'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Çekilme',
          prestigeEffect: -20,
          goldEffect: -100,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_emir_toprak_gecis',
      title: 'Siyah Sancak Geçiyor',
      triggerAge: 29,
      baseAge: 29,
      phaseOnly: GamePhase.phase1,
      priority: 20,
      questionVariations: [
        'Kankusturan Emir\'in ordusu lordunun topraklarından geçmek istiyor.',
        'Siyah sancaklı bir ordu kapıda. Emir senden yol istiyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Geçişe izin ver — kanlı değer etmez', 'Sessizce geç'],
          statEffects: {'politik': 1},
          statLabel: 'Politik',
          tensionEffect: -5,
        ),
        Choice(
          textVariations: ['Geçiş için ödeme talep et', 'Para ödemeden geçemezsin'],
          statEffects: {'hirs': 1, 'kurnazlik': 1},
          statLabel: 'Hırs/Kurnaz',
          goldEffect: 200,
          tensionEffect: 10,
        ),
        Choice(
          textVariations: ['Geçişi reddet — toprak ihlali', 'Kapıyı kapat ve savun'],
          statEffects: {'onur': 1, 'dayaniklilik': 1},
          statLabel: 'Onur/Dayanıklı',
          tensionEffect: 20,
          prestigeEffect: 10,
        ),
      ],
    ),

    GameEvent(
      id: 'p1_kral_katili_gozlemci',
      title: 'Gölgeden Göz',
      triggerAge: 28,
      baseAge: 28,
      phaseOnly: GamePhase.phase1,
      priority: 20,
      questionVariations: [
        'Yiğit Kral Katili\'nin gözlemcisi her adımını takip ediyor.',
        'Kral Katili\'nin adamı sarayında misafir. Neden burada olduğunu söylemiyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Gözlemciyi misafirperverce karşıla', 'Merhaba de, niyetini sonra anlarsın'],
          statEffects: {'liderlik': 1, 'ikna': 1},
          statLabel: 'Lider/İkna',
          prestigeEffect: 5,
        ),
        Choice(
          textVariations: ['Gözlemciyi takibe al — ne biliyor öğren', 'Onun adamlarını izle'],
          statEffects: {'kurnazlik': 2, 'politik': 1},
          statLabel: 'Kurnaz/Politik',
          setsFlag: 'kral_katili_izleniyor',
        ),
        Choice(
          textVariations: ['Gözlemciyi topraklarından çıkar', 'Adama "Git" de'],
          statEffects: {'onur': 1},
          statLabel: 'Onur',
          tensionEffect: 15,
          prestigeEffect: -5,
        ),
      ],
    ),

    // =========================================================================
    // FAZ 4 (50+ Yaş) - Efsanenin Sonu (GAME OVER EVENTLERİ)
    // =========================================================================
    GameEvent(
      id: 'p4_efsanenin_sonu',
      title: 'Bir Efsanenin Sonu',
      triggerAge: 51,
      baseAge: 51,
      phaseOnly: GamePhase.phase3, // 50'yi geçince tetiklenecek, çünkü phase3 sonsuz olacak
      priority: 999, // En yüksek öncelik, yaş 50'yi bulduğunda ilk sıraya çıksın
      questionVariations: [
        'Yıllar geçti. Vücudun sayısız yara iziyle kaplı. 50 yaşını devirdin. Artık kılıç tutacak halin kalmadı. Ölüm meleği kapında.'
      ],
      choices: [
        Choice(
          textVariations: ['Huzur içinde, yatağımda ölmeyi kabul ediyorum'],
          statEffects: {},
          statLabel: 'Huzur',
          setsFlag: 'isDead',
        ),
        Choice(
          textVariations: ['Son bir kez zırhımı giyip savaşarak öleceğim!'],
          statEffects: {'yigitlik': 5},
          statLabel: 'Efsanevi Ölüm',
          prestigeEffect: 100,
          setsFlag: 'isDead',
        ),
        Choice(
          textVariations: ['Zehir içip kendi sonumu kendim yazacağım'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Karanlık Son',
          setsFlag: 'isDead',
        ),
      ],
    ),
  ];
}
