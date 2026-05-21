import '../modeller/olay.dart';
import '../modeller/secim.dart';
import '../modeller/oyun_bayraklari.dart';
import '../modeller/lord_hanedanligi.dart';

List<GameEvent> buildFaz2Events() {
  return [
    // =========================================================================
    // FAZ 2 (31 - 40 Yaş) - Entrika, Evlilik, Taht Krizi
    // =========================================================================

    // 1. KRAL KIZI TEKLİFİ (Eğer prestijliyse veya turnuva kazandıysa)
    GameEvent(
      id: 'p2_kral_kizi_teklif',
      title: 'Bir Hanedan Teklifi',
      triggerAge: 32,
      baseAge: 32,
      phaseOnly: GamePhase.phase2,
      priority: 200,
      questionVariations: [
        'Kral seni özel bir akşam yemeğine davet etti. Yanında kızı {wife_name} duruyor. "Cesaretini gördüm," dedi Kral ağır bir sesle. "Kızımı sana vermek istiyorum. Bu bir ödül değil, bir ittifak."',
      ],
      choices: [
        Choice(
          textVariations: ['"Bu büyük bir onur, kabul ediyorum"'],
          statEffects: {'liderlik': 2},
          statLabel: 'Hanedan Kurucu',
          prestigeEffect: 100,
          goldEffect: 2000,
          setsFlag: 'add_wife',
          setsFlag2: 'kral_kizi_evliligi',
          outcomeText: 'Tören bitti. {wife_name} yanında yürüyor — saraydaki her göz üzerinde. Kral damadısın artık. Krallıkta konumun değişti; sana bakan gözler farklı, sana yapılan selamlar farklı. Ama {wife_name}\'in bakışında bir şey gördün: beklenti. Senden ne beklediğini zamanla anlayacaksın.',
        ),
        Choice(
          textVariations: ['"Önce onu tanımak isterim"'],
          statEffects: {'onur': 1, 'ikna': 1},
          statLabel: 'Onurlu Şövalye',
          reqStats: {'onur': 3},
          outcomeText: 'Kral bu alışılmadık isteği saygıyla karşıladı. {wife_name} ile bahçede yürürken onun ne kadar hırslı olduğunu fark ettin.',
        ),
        Choice(
          textVariations: ['Nazikçe reddet, bağımsızlığını koru'],
          statEffects: {'yigitlik': 1},
          statLabel: 'Özgür Ruh',
          prestigeEffect: -30,
          outcomeText: 'Kralın gözlerindeki ışıltı söndü. Bu reddi asla unutmayacak.',
        ),
      ],
    ),

    // 2. ÇOCUK DOĞUMU (Evliyse tetiklenir)
    GameEvent(
      id: 'p2_cocuk_dogumu',
      title: 'Varis Geliyor',
      triggerAge: 34,
      baseAge: 34,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'add_wife',
      excludesFlag: 'add_child',
      priority: 150,
      questionVariations: [
        'Kalenin koridorlarında telaşlı adımlar. Hekimler koşuyor, odalıklar fısıldıyor. Sonra o ses — ince bir çığlık. {wife_name}\'den ilk çocuğun dünyaya geldi.\n\nOğlun mu, kızın mı? Gözlerin henüz kapalı ama yumrukları sıkı. Bu küçük varlık, seninle aynı kanı taşıyor.',
        'Gece yarısı haberci kapıyı döğdü: "{wife_name} doğuruyor!" Şafağa doğru bebek sesi yükseldi. Bir hayat sona erdi, bir hayat başladı — kıta bu haberi bilmiyor henüz, ama ailende devir değişiyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Görkemli bir şölen tertiple — halk bilsin, bilsin!'],
          statEffects: {'liderlik': 1},
          statLabel: 'Şölen',
          goldEffect: -500,
          prestigeEffect: 35,
          setsFlag: 'add_child',
          outcomeText: 'Tüm krallık yeni varisin şerefine kadeh kaldırdı. Adın, çocuğun adıyla birlikte anılıyor artık.',
        ),
        Choice(
          textVariations: ['Sessizce kutla — bu an yalnızca ailenize ait'],
          statEffects: {'onur': 1},
          statLabel: 'Huzurlu Baba',
          prestigeEffect: 10,
          setsFlag: 'add_child',
          outcomeText: 'Oğlunu kucağına aldığında, dışarıdaki savaşlar, entrikalar... hepsi bir an durdu. Onun için ne gerekiyorsa yapacaksın.',
        ),
        Choice(
          textVariations: ['Askeri ritüelle karşıla — savaşçı olsun'],
          statEffects: {},
          statLabel: 'Savaşçı Yol',
          tensionEffect: -5,
          setsFlag: 'add_child',
          outcomeText: 'Bebek kılıcın üzerinde tutuldu. Eski gelenek. Lord bu ritüelden memnun oldu. Çocuk bir gün bu kılıcı kaldıracak.',
        ),
      ],
    ),

    // İKİNCİ ÇOCUK DOĞUMU
    GameEvent(
      id: 'p2_ikinci_cocuk',
      title: 'Yeni Bir Hayat',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'add_child',
      excludesFlag: 'ikinci_cocuk_oldu',
      priority: 140,
      questionVariations: [
        'İkinci haber geldi: {wife_name} yeniden doğurdu. Evin büyüdü, ama iki çocukla veliaht meselesi de açıldı. Her biri senden farklı bir şey taşıyor.',
        'Bebek sesi yeniden saraya doldu. {wife_name}\'in ikinci çocuğu. İki kardeş. İki farklı kader. Büyük olanı nasıl davranacak?',
      ],
      choices: [
        Choice(
          textVariations: ['İki çocuğa da eşit ilgi göster'],
          statEffects: {},
          statLabel: 'Adil Baba',
          prestigeEffect: 10,
          setsFlag: 'add_child',
          setsFlag2: 'ikinci_cocuk_oldu',
          outcomeText: 'İki kardeş aynı sofrada büyüyecek. Şimdilik huzurlu — ama miras meselesi ilerleyen yıllarda kaçınılmaz.',
        ),
        Choice(
          textVariations: ['Büyüğünü şimdiden veliaht ilan et'],
          statEffects: {},
          statLabel: 'Büyük Veliaht',
          prestigeEffect: 15,
          setsFlag: 'add_child',
          setsFlag2: 'ikinci_cocuk_oldu',
          outcomeText: 'Büyük çocuk veliaht. Küçük... küçük büyüyüp bu kararı sorgulayabilir. Ama kural net.',
        ),
        Choice(
          textVariations: ['Yeteneklisi veliaht olacak — zamanla belli olur'],
          statEffects: {},
          statLabel: 'Yeteneğe Göre',
          setsFlag: 'add_child',
          setsFlag2: 'ikinci_cocuk_oldu',
          outcomeText: 'Adil ama belirsiz bir karar. Her ikisi de bu koltuk için uğraşacak — ileride bu rekabet kaçınılmaz.',
        ),
      ],
    ),

    // VELİAHT SEÇİMİ (2+ çocuk varsa)
    GameEvent(
      id: 'p2_veliaht_secim',
      title: 'Veliaht Kararı',
      triggerAge: 38,
      baseAge: 38,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'ikinci_cocuk_oldu',
      excludesFlag: 'veliaht_secildi',
      priority: 145,
      questionVariations: [
        'Divan seni köşeye sıkıştırdı: "Veliaht belli olmalı. Kim devralacak bu sancağı?" İki çocuğun. İkisi de var. Bu karar tarihе geçecek.',
        'Lord sana yazılı sordu: "Mirasçın kim? Kıtada çok şey değişiyor. Net bir cevap gerekiyor." Çocuklarına baktın — birbirinden farklı iki insan.',
      ],
      choices: [
        Choice(
          textVariations: ['Büyük çocuğu veliaht ilan et — gelenek böyle emreder'],
          statEffects: {},
          statLabel: 'Büyük Veliaht',
          prestigeEffect: 20,
          setsFlag: 'veliaht_buyuk',
          setsFlag2: 'veliaht_secildi',
          outcomeText: 'Büyük çocuğunun adı divanda duyuruldu. Küçük gözlerini kıstırdı ama ses çıkarmadı — şimdilik.',
        ),
        Choice(
          textVariations: ['Küçük çocuğu seç — daha zeki, daha hırslı'],
          statEffects: {},
          statLabel: 'Küçük Veliaht',
          reqStats: {'kurnazlik': 4},
          tensionEffect: 15,
          setsFlag: 'veliaht_kucuk',
          setsFlag2: 'veliaht_secildi',
          outcomeText: 'Alışılmadık karar. Büyük çocuğun öfkesi gözlerinden okunuyor. Saray çalkalandı ama sen kararlısın.',
        ),
        Choice(
          textVariations: ['Yetenekli olanı seç — statları belirleyecek'],
          statEffects: {},
          statLabel: 'Yetenekliye',
          prestigeEffect: 10,
          setsFlag: 'veliaht_yetenekli',
          setsFlag2: 'veliaht_secildi',
          outcomeText: 'En yetenekli çocuk veliaht olarak belirlendi. Mantıklı karar — ama diğerler bunu kabul edebilecek mi?',
        ),
      ],
    ),

    // ÇOCUK BÜYÜYOR — ASKERİ EĞİTİM (veliaht 16 yaşında)
    GameEvent(
      id: 'p2_cocuk_buyuyor',
      title: 'Veliaht Büyüdü',
      triggerAge: 40,
      baseAge: 40,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'veliaht_secildi',
      excludesFlag: 'veliaht_egitim_bitti',
      priority: 135,
      questionVariations: [
        'Veliahtın artık {child_age} yaşında. Kılıcı tutmaya başladı. Gözlerinde bir şeyler var — sana benzeyen, ama sana ait olmayan bir ateş. Eğitimini nasıl yönlendireceksin?',
        'Veliahtın büyüdü — {child_age} yaşına bastı. Sert sorular soruyor, kararlarını sorguluyor. "Neden o zaman böyle yaptın?" dedi. Cevabın ne?',
      ],
      choices: [
        Choice(
          textVariations: ['Onu savaş meydanına gönder — gerçekten öğrensin'],
          statEffects: {},
          statLabel: 'Savaş Eğitimi',
          tensionEffect: 5,
          prestigeEffect: 15,
          setsFlag: 'veliaht_egitim_bitti',
          setsFlag2: 'veliaht_savasci',
          outcomeText: 'Veliaht ilk savaşından yaralı döndü ama gözleri daha keskin. Deneyim kitaptan öğretmez.',
        ),
        Choice(
          textVariations: ['Saray eğitimi — politika, yönetim, hukuk'],
          statEffects: {},
          statLabel: 'Saray Eğitimi',
          goldEffect: -300,
          setsFlag: 'veliaht_egitim_bitti',
          setsFlag2: 'veliaht_diplomat',
          outcomeText: 'Veliaht divanı öğrendi. Konuşkanlığı arttı, zerafeti gelişti. Savaşçı olmayabilir ama yönetici olacak.',
        ),
        Choice(
          textVariations: ['Ona serbest alan ver — kendi yolunu bulsun'],
          statEffects: {},
          statLabel: 'Özgür Ruh',
          tensionEffect: 10,
          setsFlag: 'veliaht_egitim_bitti',
          outcomeText: 'Veliaht kendi yolunu çizdi. Tahmin edemediğin yerlere gitti. Kim olacağını henüz bilmiyorsun.',
        ),
      ],
    ),

    // 3. KRALIN ÖLÜMÜ VE TAHT KRİZİ (Zincir)
    GameEvent(
      id: 'p2_taht_krizi_baslangic',
      title: 'Tahtın Gölgesi',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      priority: 300,
      questionVariations: [
        '{lord_name} ölüm döşeğinde. Saray hekimi başını salladı: "Kurtaramayız." Veliaht henüz çok genç. Saray koridorlarında fısıltılar artıyor: "Gerçek güç kimin elinde olmalı?"',
        'Saray hekimi çıktı, tek kelime söyledi: "{lord_name} bu geceyi geçiremez." Veliaht on dört yaşında — bir çocuk. Lordlar sana bakıyor.',
        'Haberci çamurlu ve soluk soluğa kapıdan daldı: "{lord_name} savaş meydanında düştü. Düşman okları zırhını deldi." Tahtta boşluk açıldı — herkes sana bakıyor.',
        'Saray hekimi titreyen sesle duyurdu: "{lord_name} zehirlendi. Şarabında bulundu." Katil henüz bilinmiyor. Prens tek başına, güç boşluğu için saatler var.',
        'Gece yarısı çığlıklar saraya yayıldı. {lord_name} yatak odasında suikaste uğradı. Kim yaptığı belirsiz, herkes birbirinden şüpheli. Taht sahipsiz kaldı.',
        '{lord_name} bu sabah uyanmadı. Hekim saatlerce içeride kaldı, sonra çıktı ve tek kelime söyledi: "Gitti." Yıllarca kıtayı elinde tuttu — şimdi kimin devri?',
        'Av partisinden dönmeyen {lord_name}, akşamüstü yaralı bulundu. "Yaban domuzu saldırısı" dedi muhafızlar ama bakışlar birbirine kaçıyordu. Sabaha kadar yaşayamadı.',
      ],
      choices: [
        Choice(
          textVariations: ['Genç Prensi destekle ve naip ol', 'Prens tahta çıksın, sen arkasında dur'],
          statEffects: {'sadakat': 2, 'politik': 1},
          statLabel: 'Sadık Naip',
          setsFlag: 'chain_throne_crisis',
          setsFlag2: 'prensi_destekledi',
          outcomeText: 'Prensin yanında durarak krallığın istikrarını savundun. Ama bu seni diğer lordların hedefi yapacak.',
        ),
        Choice(
          textVariations: ['Kendi taht iddianı ortaya at!', 'Divanda ayağa kalk: "Bu taht güçlünün hakkıdır!"'],
          statEffects: {'liderlik': 3, 'hirs': 2},
          statLabel: 'Hırslı Fatih',
          reqStats: {'liderlik': 4},
          setsFlag: 'chain_throne_crisis',
          setsFlag2: 'taht_iddiasi',
          outcomeText: 'Divanda kılıcını masaya vurdun: "Zayıf bir çocuk krallığı yönetemez!" Artık ya kral olacaksın ya da bir ceset.',
        ),
        Choice(
          textVariations: [
            'Kargaşadan faydalan — hazineyi sessizce boşalt',
            'Taht savaşına girmek aptallık. Altın al, kaybol.',
          ],
          statEffects: {'kurnazlik': 2, 'vahset': 1},
          statLabel: 'Fırsatçı',
          goldEffect: 4000,
          tensionEffect: 35,
          prestigeEffect: -25,
          setsFlag: 'hazine_hirsizligi',
          outcomeText: '{lord_name} can verirken sen hazine odasının mühürünü kırdın. Sandıklar kart kart açıldı, altın çuvalara doldu. Sabaha kadar hiç kimse fark etmedi. Ama fark edecekler — bu şehirde sırlar uzun yaşamaz. Zenginsin; ama artık bir hırsızsın. Bu damga silinmez.',
        ),
      ],
    ),

    // Taht Krizi Zinciri — Aşama 2A: Naip Yolu
    GameEvent(
      id: 'p2_taht_naip_baskisi',
      title: 'Naibe Baskı',
      triggerAge: 38,
      baseAge: 38,
      chainGroup: 'throne_crisis',
      requiresFlag: 'prensi_destekledi',
      priority: 200,
      questionVariations: [
        'Üç lord, naipliğin kendilerinde olması gerektiğini öne süren bir ferman çıkardı. Seni köşeye sıkıştırdılar: ya prensi bırakırsın ya da savaşırsın.',
        '{enemy_lord_name} kapıda. "Prens çok küçük, divan benim kontrolümde olmalı." diyor. Arkasında kılıçlı adamları var.',
      ],
      choices: [
        Choice(
          textVariations: ['Divanda ayağa kalk, rakibi alenen tehdit et', 'Kılıcını çek: "Bu prense dokunan benimle hesaplaşır"'],
          statEffects: {'liderlik': 2, 'vahset': 1},
          statLabel: 'Güç Gösterisi',
          prestigeEffect: 20,
          tensionEffect: 25,
          setsFlag2: 'naip_gucu_gosterdi',
          outcomeText: 'Salon buz kesti. Rakip lord geri çekildi — ama gözlerindeki kin kaybolmadı.',
        ),
        Choice(
          textVariations: ['Gizli ittifak kur, rakibi izole et', 'İki küçük lordu yanına çek, dengeleri değiştir'],
          statEffects: {'kurnazlik': 2, 'politik': 2},
          statLabel: 'Gölge Politika',
          goldEffect: -500,
          setsFlag2: 'naip_ittifak_kurdu',
          outcomeText: 'Rakibin etrafı boşaldı. Farkında bile olmadan çembere alındı. Prens için nefes alma alanı açtın.',
        ),
        Choice(
          textVariations: ['Prense gizlice ülkeden kaçış yolu aç', 'Prensı güvenli bir kaleye gönder'],
          statEffects: {'onur': -1, 'kurnazlik': 1},
          statLabel: 'Koruyucu Kaçış',
          setsFlag2: 'prens_kacti',
          outcomeText: 'Prens kayboldu. Divan şaşkına döndü. Onu nerede sakladığını sadece sen biliyorsun.',
        ),
      ],
    ),

    // Taht Krizi Zinciri — Aşama 2B: Taht İddia Yolu
    GameEvent(
      id: 'p2_taht_iddia_savasi',
      title: 'Taht İçin Savaş',
      triggerAge: 38,
      baseAge: 38,
      chainGroup: 'throne_crisis',
      requiresFlag: 'taht_iddiasi',
      priority: 200,
      questionVariations: [
        'İddian duyuldu. İki lord güçlerini birleştirdi, sana karşı cephe aldı. Üç gün veriyorlar: ya pes edersin ya da ölürsün.',
        'Taht mücadelen sarayı ikiye böldü. Rakip lordlar kapıda, kendi ordun arkanda. Karar anı geldi.',
      ],
      choices: [
        Choice(
          textVariations: ['Savaş meydanına çık, düşmanı ez', 'Orduyu topla, rakibi bastır'],
          statEffects: {'guc': 2, 'liderlik': 2},
          statLabel: 'Savaşçı Fatih',
          tensionEffect: 30,
          setsFlag2: 'taht_savaşla_alindi',
          successChance: 0.65,
          outcomeText: 'Kan döküldü ama taht ayağının dibinde. Rakip lord esir, krallık senin.',
          failOutcomeText: 'İlk çarpışmada sağ kanatın çöktü. Ağır kayıplar verdin, komutanlarından biri öldü. Taht elden gitti — ama sen hâlâ hayattasın. Bu yenilgi seni bitirmiyor, ama çok geride bırakıyor.',
          failSetsFlag: 'taht_savasta_kaybetti',
        ),
        Choice(
          textVariations: ['İki lorddan birini altınla satın al, ittifakı kır', 'Rakip cephenin en zayıf halkasını kopar'],
          statEffects: {'kurnazlik': 2, 'politik': 1},
          statLabel: 'Akıllı Fatih',
          goldEffect: -3000,
          setsFlag2: 'taht_satınla_alindi',
          outcomeText: 'Paralar el değiştirdi, ittifak dağıldı. Rakibin yalnız kaldı — savaşmadan teslim oldu.',
        ),
        Choice(
          textVariations: ['Tahttan vazgeç, seni hayatta bırakacak tavizler kopor', 'Geri çekil, şimdilik kaybettiğini kabul et'],
          statEffects: {'kurnazlik': 1, 'hirs': -1},
          statLabel: 'Stratejik Çekilme',
          prestigeEffect: -30,
          setsFlag2: 'taht_pes_edildi',
          outcomeText: 'Kılıcını kınına soktun. Taht değil ama hayatın var. Hırsını ileride bir gün söndürürsün.',
        ),
      ],
    ),

    // Taht Krizi Zinciri — Aşama 3A: TAHT YOLU SONU
    GameEvent(
      id: 'p2_taht_kriz_sonu',
      title: 'Kargaşanın Bedeli',
      triggerAge: 39,
      baseAge: 39,
      chainGroup: 'throne_crisis',
      requiresFlag: 'taht_iddiasi',
      priority: 100,
      questionVariations: [
        '{lord_name} öldü. Duman dağıldı. Taht için mücadele ettin — ne kazandın, ne kaybettin? Bu hesabı görmek zorundaSın.',
        'Cenaze dumanı dağıldı. Savaştın, manevralar yaptın. Taht iddiası ya seni yükseltti ya da saray düşmanı yaptı. Bu kargaşanın bedeli şimdi netleşiyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Kazandıklarını pekiştir — bu düzende gücünü tescilletir'],
          statEffects: {'liderlik': 1, 'politik': 1},
          statLabel: 'Güç Pekiştirme',
          prestigeEffect: 15,
          clearsFlag: 'chain_throne_crisis',
          setsFlag2: 'taht_krizi_atlati',
          outcomeText: 'Taht mücadelesinden ayakta çıktın. İsmini artık lordlar duyuyor — saygıyla ya da endişeyle.',
        ),
        Choice(
          textVariations: ['Şimdilik geri çekil, sakin görün — ama planın var'],
          statEffects: {'kurnazlik': 2, 'hirs': 1},
          statLabel: 'Gölge Hamle',
          tensionEffect: 20,
          clearsFlag: 'chain_throne_crisis',
          setsFlag2: 'taht_krizi_atlati',
          outcomeText: 'Yenilgiyi kabul eder gibi göründün. Ama gözlerin her hareketi kaydetti. Fırsat yeniden gelecek.',
        ),
        Choice(
          textVariations: ['Kayıpları say, toparlan — savaş bitmedi'],
          statEffects: {'dayaniklilik': 2},
          statLabel: 'Toparlanma',
          clearsFlag: 'chain_throne_crisis',
          setsFlag2: 'taht_krizi_atlati',
          outcomeText: 'Kan aktı, altın harcandı. Ama ayaktaSın. Bu kıtada ayakta kalmak da bir zaferdir.',
        ),
      ],
    ),

    // Taht Krizi Zinciri — Aşama 3B: NAİP YOLU SONU
    GameEvent(
      id: 'p2_taht_kriz_sonu_naip',
      title: 'Naipliğin Ağırlığı',
      triggerAge: 39,
      baseAge: 39,
      chainGroup: 'throne_crisis',
      requiresFlag: 'prensi_destekledi',
      priority: 100,
      questionVariations: [
        '{lord_name} gitti. Prens tahtta — ama her karar senden geçiyor. Naiplik görünürde hizmet, özünde güç. Bu sorumluluğu nasıl taşıyacaksın?',
        'Saray Prensin adına işliyor, ama gerçek ipler sende. {lord_name}\'in ardından kalan boşluğu sen dolduruyorsun. Naip olarak bu dönemde ne yaparsın?',
      ],
      choices: [
        Choice(
          textVariations: ['Prensi gerçekten yetiştir — gücü ona devret, güvenilir danışman ol'],
          statEffects: {'sadakat': 2, 'onur': 2},
          statLabel: 'Gerçek Naip',
          prestigeEffect: 20,
          tensionEffect: -10,
          clearsFlag: 'chain_throne_crisis',
          setsFlag2: 'taht_krizi_atlati',
          outcomeText: 'Prensin aldığı her karar sende şekillendi. Yıllar geçince "Gerçek kral sendin" diyecekler — saygıyla. Bu en temiz zaferdir.',
        ),
        Choice(
          textVariations: ['Naip olarak sessizce gücü pekiştir — Prens büyüyene kadar her şey senin'],
          statEffects: {'liderlik': 2, 'kurnazlik': 1},
          statLabel: 'Gölge Hükümdar',
          prestigeEffect: 10,
          tensionEffect: 15,
          clearsFlag: 'chain_throne_crisis',
          setsFlag: 'naip_guc_pekistirdi',
          setsFlag2: 'taht_krizi_atlati',
          outcomeText: 'Resmi kral Prens. Gerçek kral sen. Saray bunu biliyor, kimse yüksek sesle söylemiyor. Bu denge kırılgandır — ama şimdilik işe yarıyor.',
        ),
        Choice(
          textVariations: ['Naipliği bırak — bu yük taşınmaz, daha az riskli konuma çekil'],
          statEffects: {'onur': -1},
          statLabel: 'Çekilme',
          prestigeEffect: -10,
          clearsFlag: 'chain_throne_crisis',
          setsFlag2: 'taht_krizi_atlati',
          outcomeText: 'Naipliği devretti. Sorumluluğu bırakmak kolaydı. Ama sarayda bıraktığın iz de silindi.',
        ),
      ],
    ),

    // Taht Krizi Sonrası — Oyun devam ediyor
    GameEvent(
      id: 'p2_taht_sonrasi',
      title: 'Kargaşadan Sonra',
      triggerAge: 39,
      baseAge: 39,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'taht_krizi_atlati',
      priority: 250,
      questionVariations: [
        '{lord_name} gitti, saray değişti. Kan ve duman geride kaldı. Artık yeni bir düzen kuruluyor — senin bu düzendeki yerin ne?',
        'Taht krizi kapandı. {lord_name}\'nin ardından kalan boşluk dolmaya başladı. Bu fırtınadan ne öğrendin — bundan sonra ne yapacaksın?',
        'Kargaşa son buldu. {lord_name}\'nin ölümünün yarattığı boşlukta güç yeniden dağılıyor. Etrafına bak: bazıları yükselen gücünü görüyor, bazıları seni tehdit olarak değerlendiriyor.',
        '{lord_name}\'nin cenazesi toprağa verildi. Yeni düzen kuruluyor. Herkes sana bakıyor: "Bu adamın kargaşadaki rolü neydi?" Cevabını hareketlerinle ver.',
      ],
      choices: [
        Choice(
          textVariations: ['Yeni lidere yemin et, sadakatle saraya dön', 'Yeni düzende yerini sağlamlaştır'],
          statEffects: {'sadakat': 2, 'liderlik': 1},
          statLabel: 'Sadık Komutan',
          prestigeEffect: 25,
          outcomeText: 'Yeni liderin yanında yer aldın. Güvenilir ve güçlü biri olarak anıldın. Saray sana kapılarını açtı.',
        ),
        Choice(
          textVariations: ['Kargaşayı fırsata çevir — toprak ve servet kazan', 'Kazandıklarını mülkle pekiştir'],
          statEffects: {'politik': 2, 'hirs': 1},
          statLabel: 'Pragmatik',
          goldEffect: 2000,
          prestigeEffect: 10,
          outcomeText: 'Kargaşadan karlı çıktın. Yeni topraklar ve altınlar elde ettin. İsminden çok sesin duyuluyor artık.',
        ),
        Choice(
          textVariations: ['Kimseye bağlanma — kendi gücünü kur', 'Saraya sırt çevir, bağımsız hareket et'],
          statEffects: {'liderlik': 2, 'kaos': 1},
          statLabel: 'Bağımsız Lord',
          tensionEffect: 20,
          outcomeText: 'Yeni liderle aranda mesafe girdi. Ama artık kimsenin kölesi değilsin. Kıtada kendi adını yazıyorsun.',
        ),
      ],
    ),

    // =========================================================================
    // NAİP YOLU — DEVAM OLAYLARI (prensi_destekledi path)
    // =========================================================================

    GameEvent(
      id: 'p2_naip_prens_buyuyor',
      title: 'Prensin Sesi',
      triggerAge: 40,
      baseAge: 40,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'prensi_destekledi',
      excludesFlag: 'naip_prens_olayi_bitti',
      priority: 170,
      questionVariations: [
        'Prens artık on sekiz yaşında. {lord_name}\'nin ardından geçen yıllar onu olgunlaştırdı — ya da olgunlaştırdığını sanıyorsun. Divan\'da ilk kez kendi kararını açıkladı: sana danışmadan. Naip olarak buna nasıl tepki verirsin?',
        'Prens divan toplantısından önce sana geldi: "Artık naibe değil, babama ihtiyacım var." demedi ama gözleri öyle dedi. {lord_name}\'nin gölgesi hâlâ orada, ama genç adam artık kendi gölgesini arıyor. Ne yaparsın?',
      ],
      choices: [
        Choice(
          textVariations: ['Destek ver — tahtı ona devretmeye hazır olduğunu göster'],
          statEffects: {'sadakat': 2, 'onur': 2},
          statLabel: 'Gerçek Naip',
          prestigeEffect: 25,
          tensionEffect: -10,
          setsFlag: 'naip_prens_olayi_bitti',
          setsFlag2: 'prens_yetistirdi',
          outcomeText: 'Prens divan\'da ilk bağımsız kararını aldı — küçük bir mesele, ama önemliydi. Sen geri adım attın. Herkes gördü. "İşte gerçek bir naip" dediler. Bu an tarihe geçecek.',
        ),
        Choice(
          textVariations: ['Fren yap — henüz hazır değil, daha erken'],
          statEffects: {'liderlik': 1, 'kurnazlik': 1},
          statLabel: 'Kontrol',
          tensionEffect: 15,
          setsFlag: 'naip_prens_olayi_bitti',
          outcomeText: 'Kararını divan öncesinde düzelttirdin. Prens boyun eğdi ama yüzü sertti. Araranızdaki çizgi biraz daha keskinleşti. Bu denge uzun sürmeyecek.',
        ),
        Choice(
          textVariations: ['Prensle ortak karar al — eşit zemin kur'],
          statEffects: {'politik': 2},
          statLabel: 'Ortaklık',
          tensionEffect: -5,
          prestigeEffect: 15,
          setsFlag: 'naip_prens_olayi_bitti',
          outcomeText: 'İkisi birden divan önüne çıktınız. "Naip ve Prens ortak karar." Saray bu tabloyu sevdi. Geçiş döneminin en sağlıklı görüntüsü bu.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_naip_tehdit',
      title: 'Naipliğe Rakip',
      triggerAge: 38,
      baseAge: 38,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'naip_guc_pekistirdi',
      excludesFlag: 'naip_tehdit_bitti',
      priority: 165,
      questionVariations: [
        'Bir lord doğrudan senin koltuğunu istiyor: "Naiplik seçilmiş değil, atanmış — divan bunu yeniden oylayabilir." Arkasında iki daha var. Prensin gözleri sende — nasıl hareket edeceksin?',
        'Sarayda fısıltılar: naipliğin meşruiyeti tartışılıyor. {lord_name}\'nin ardından gücü sen topladın, ama bazıları bunu hazmedemiyor. Bir muhalefet oluşuyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Prensle açıkça konuş — naipliğini onaylattır'],
          statEffects: {'liderlik': 1, 'sadakat': 1},
          statLabel: 'Meşruiyet',
          prestigeEffect: 20,
          tensionEffect: -10,
          setsFlag: 'naip_tehdit_bitti',
          outcomeText: 'Prens divan önünde ayağa kalktı: "Naibim — ve bu değişmez." Muhalefet sustu. Meşruiyetin tasdik edildi.',
        ),
        Choice(
          textVariations: ['Rakip lordu sustur — rüşvet ya da tehdit'],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Bastır',
          goldEffect: -400,
          tensionEffect: 10,
          setsFlag: 'naip_tehdit_bitti',
          outcomeText: 'Lord sessizleşti. Nasıl susturduğunu kimse bilmiyor — ve bilmek istemiyor. Naipliğin güvende, ama bu yöntem iz bırakır.',
        ),
        Choice(
          textVariations: ['Naiplikten vazgeç — gölgeden yönetmeye geç'],
          statEffects: {'kurnazlik': 2, 'hirs': 1},
          statLabel: 'Gölge Güç',
          prestigeEffect: -15,
          tensionEffect: -15,
          setsFlag: 'naip_tehdit_bitti',
          setsFlag2: 'naip_gizli_devam',
          outcomeText: 'Resmi olarak naipliği bıraktın. Ama Prensin her kararı hâlâ senden geçiyor — sadece artık kimse görmüyor.',
        ),
      ],
    ),

    // =========================================================================
    // EVLİLİK SİSTEMİ — TÜM TÜRLER
    // =========================================================================

    // ── TÜR 2: SOYLU KIZI İLE EVLİLİK ──────────────────────────────────────
    GameEvent(
      id: 'p2_soylu_kizi_teklif',
      title: 'Soylu Bir Tanışma',
      triggerAge: 30,
      baseAge: 30,
      phaseOnly: GamePhase.phase2,
      minPrestige: 30,
      excludesFlag: 'add_wife',
      priority: 160,
      questionVariations: [
        'Komşu bir lord onu sofrasında sana tanıştırdı: "{wife_name}." Gözleri sessizdi ama seni tartyordu. Baba sana döndü: "Bu kızım için iyi bir eş arıyorum. Adınızı çok duydum."\n\nBu bir davet mi yoksa bir test mi, henüz bilmiyorsun.',
        'Saray töreninde biri koluyla yaklaştı ve fısıldadı: "{wife_name} sizi beğendi. Babası onunla konuşmanızı istiyor." Kız uzakta duruyordu, ama bakışları ayrılmıyordu.',
      ],
      choices: [
        Choice(
          textVariations: ['Babasıyla görüş, teklifi ciddiye al'],
          statEffects: {},
          statLabel: 'Evlilik',
          prestigeEffect: 15,
          goldEffect: -200,
          setsFlag: 'add_wife',
          setsFlag2: 'soylu_kizi_evliligi',
          outcomeText: 'Niyet mektubu imzalandı, tören ertesi gün kıyıldı. {wife_name} saraya taşındı — fazla bagajı yoktu ama sessizce her odayı inceledi. Gözleri zekice. Söz söylemeden çok şey anlatıyor. Bu evlilik sana sadakat değil, denge getirecek.',
        ),
        Choice(
          textVariations: ['Babasını bul, soy kütüğünü ve servetini sorgula'],
          statEffects: {},
          statLabel: 'Araştır',
          reqStats: {'politik': 3},
          prestigeEffect: 5,
          setsFlag: 'soylu_baba_incelendi',
          outcomeText: 'Baba memnun kalmadı ama değerlendirmeye alındığını biliyorsun. Birkaç ay içinde tekrar gelecek.',
        ),
        Choice(
          textVariations: ['Nazikçe reddet, zaman değil'],
          statEffects: {},
          statLabel: 'Red',
          prestigeEffect: -5,
          outcomeText: 'Baba başını eğdi. {wife_name} bir an gözleriyle seni aradı, sonra döndü.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_soylu_baba_itiraz',
      title: 'Babanın Testi',
      triggerAge: 31,
      baseAge: 31,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'soylu_baba_incelendi',
      excludesFlag: 'add_wife',
      priority: 165,
      questionVariations: [
        'Baba seni özel görüşmeye çağırdı. "Kızım için iyi niyetliyim, ama önce sizi tanımam gerekiyor," dedi. Masa başında seni sınamaya başladı.',
      ],
      choices: [
        Choice(
          textVariations: ['Güç ve savaş geçmişini anlat — savaşçı babayı etkile'],
          statEffects: {},
          statLabel: 'Güç İspatı',
          reqStats: {'yigitlik': 4},
          prestigeEffect: 20,
          setsFlag: 'add_wife',
          setsFlag2: 'soylu_kizi_evliligi',
          outcomeText: 'Baba elini uzattı ve sıkıca sıktı. O gece tören yapıldı — mum ışığında, az konukla. {wife_name} sessizdi ama gözlerinde ne korku ne heyecan vardı, saf bir güven vardı. Bu bakış seni daha çok sarstı.',
        ),
        Choice(
          textVariations: ['Serveti, toprakları ve geleceğini anlat — pragmatik babayı ikna et'],
          statEffects: {},
          statLabel: 'Servet İspatı',
          minGold: 500,
          goldEffect: -200,
          prestigeEffect: 20,
          setsFlag: 'add_wife',
          setsFlag2: 'soylu_kizi_evliligi',
          outcomeText: 'Baba defteri kapattı: "Rakamlar uyuyor." Kısa bir anlaşma töreni, sade ama bağlayıcı. {wife_name} odana girdiğinde ilk söylediği şey iş konusuydu — bu evlilikte duygu sonra gelecek, belki hiç gelmeyecek. Ama güvenilir.',
        ),
        Choice(
          textVariations: ['Soy kütüğünü ve şerefini anlat — onurlu babayı razı et'],
          statEffects: {},
          statLabel: 'Onur İspatı',
          reqStats: {'onur': 4},
          prestigeEffect: 20,
          setsFlag: 'add_wife',
          setsFlag2: 'soylu_kizi_evliligi',
          outcomeText: '"Onurlu bir adam," dedi baba ve gözleri doldu. Tören sabahı yapıldı. {wife_name} sana bakarken bir şey fark ettin — bu evliliği o da istiyordu, ama bunu asla söylemeyecek. Şimdi bir çatı altındasınız.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_soylu_miras',
      title: 'Eşinin Babası Öldü',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'soylu_kizi_evliligi',
      priority: 120,
      questionVariations: [
        '{wife_name}\'in babası öldü. Yas haberi gelirken {wife_name} sana yaslanarak ağladı. Ama bir sonraki gün miras meselesi masaya düştü — babanın toprakları ve altınları ortada.',
      ],
      choices: [
        Choice(
          textVariations: ['Toprakları eşin adına talep et — divana çıkar'],
          statEffects: {},
          statLabel: 'Miras Talebi',
          reqStats: {'liderlik': 4},
          successChance: 0.65,
          goldEffect: 800,
          prestigeEffect: 20,
          setsFlag: 'soylu_miras_alindi',
          outcomeText: 'Divan kabul etti. Topraklar ve altın senin hanenin oldu. {wife_name}\'in gözleri minnet doluydu.',
          failOutcomeText: 'Divan itiraz etti. Masanın öte yanından iki erkek mirasçı öne çıktı, belgeleri uzattılar — hukuki dayanaklıydı. {wife_name} sesi çıkmadan oturdu. Miras elden gitti; topraklar, altın, o geleceği. Saraydan çıkarken hava donmuştu, hiç kimse yüzüne bakmadı.',
          failSetsFlag: 'soylu_miras_kacti',
        ),
        Choice(
          textVariations: ['Miras meselesine karışma, yas tutsun'],
          statEffects: {},
          statLabel: 'Saygılı',
          prestigeEffect: 5,
          outcomeText: '"Anlıyorum," dedi {wife_name}. Topraklar başka ellere geçti ama saygın biri olarak kaldın.',
        ),
        Choice(
          textVariations: ['Gizlice toprak belgelerini değiştir, mirası al'],
          statEffects: {},
          statLabel: 'Hilekâr',
          reqStats: {'kurnazlik': 5},
          successChance: 0.55,
          goldEffect: 1200,
          tensionEffect: 20,
          setsFlag: 'soylu_miras_alindi',
          outcomeText: 'Belgeler kayboldu, yenileri çıktı. Miras senin. Ama bu sırrı taşıyacaksın.',
          failOutcomeText: 'Sahte belgeler fark edildi. Divan salonu dondu. {wife_name} başını eğdi — utanç mı, üzüntü mü belli değil. Prestij büyük zarar gördü ve bu hikaye sarayda yıllarca anlatılacak.',
          failSetsFlag: 'miras_hilesifsa',
        ),
      ],
    ),

    // ── TÜR 3: TÜCCAR KIZI İLE EVLİLİK ─────────────────────────────────────
    GameEvent(
      id: 'p2_tuccar_kizi_teklif',
      title: 'Loncanın Kızı',
      triggerAge: 30,
      baseAge: 30,
      phaseOnly: GamePhase.phase2,
      excludesFlag: 'add_wife',
      priority: 140,
      questionVariations: [
        'Doğu loncasının başı seni ziyaret etti. Yanında kızı {wife_name}: "Şövalye efendi, kızım hem zeki hem de tüccar. Sizin koruma gücünüzle loncanın ticaret ağı — ikisi birleşirse herkes kazanır." Ticari bir teklif, ama aynı zamanda evlilik.',
        'Pazar günü bir tüccar kadın önüne geçti. Cesurca konuştu: "Sizinle ticaret yapmayı isterim. Kızım {wife_name} da bu teklifin bir parçası. Birlikte çok şey yapabiliriz."',
      ],
      choices: [
        Choice(
          textVariations: ['Kabul et — ticari ittifak ve evlilik bir arada'],
          statEffects: {},
          statLabel: 'Tüccar Eş',
          goldEffect: 500,
          setsFlag: 'add_wife',
          setsFlag2: 'tuccar_kizi_evliligi',
          outcomeText: 'El sıkışıldı, tören tutuldu — sade ve pratik, tıpkı {wife_name} gibi. Saraya taşındı, ilk haftada üç yeni ticaret anlaşması imzaladı. Yatakta bile rakamlardan konuştu. Bu evlilik romantik olmayacak ama kasana her ay altın akacak.',
        ),
        Choice(
          textVariations: ['Sadece ticaret anlaşması yap, evlilik olmadan'],
          statEffects: {},
          statLabel: 'Sadece Ticaret',
          goldEffect: 200,
          setsFlag: 'lonca_anlasma',
          outcomeText: 'Lonca memnun. Ticaret ağına dahil oldun ama evlilik olmadı.',
        ),
        Choice(
          textVariations: ['Reddet — bir tüccarın kızı senin konumuna uygun değil'],
          statEffects: {},
          statLabel: 'Red',
          prestigeEffect: 5,
          tensionEffect: 5,
          outcomeText: 'Tüccar soğuk bir bakış bıraktı. Lonca ile ilişkin gerildi.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_lonca_baglantisi',
      title: 'Loncanın Kapısı',
      triggerAge: 32,
      baseAge: 32,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'tuccar_kizi_evliligi',
      priority: 130,
      questionVariations: [
        '{wife_name}\'in babası geldi. "Doğu limanında gemi kargomuz var. Gümrük sorun çıkardı. Sizin adınız bu kapıyı açar." Lonca bağlantısı işe yarayacak ama bir bedeli var.',
      ],
      choices: [
        Choice(
          textVariations: ['Yardım et — lonca bağlantısını güçlendir'],
          statEffects: {},
          statLabel: 'Yardım',
          goldEffect: 400,
          setsFlag: 'lonca_baglantisi',
          outcomeText: 'Gümrük kapısı açıldı. Kargo geçti. Lonca artık sana borçlu. Bu borç ileride işe yarar.',
        ),
        Choice(
          textVariations: ['Komisyon iste — %20 kâr payı karşılığında'],
          statEffects: {},
          statLabel: 'Komisyon',
          reqStats: {'hirs': 4},
          goldEffect: 700,
          tensionEffect: 5,
          outcomeText: 'Tüccar iç çekti ama kabul etti. {wife_name} biraz soğudu ama para konuştu.',
        ),
        Choice(
          textVariations: ['Reddet — bu siyasi riske değmez'],
          statEffects: {},
          statLabel: 'Red',
          tensionEffect: -5,
          outcomeText: '{wife_name} başını eğdi. Baba ümitsizce ayrıldı. Lonca bağlantısı zayıfladı.',
        ),
      ],
    ),

    // ── TÜR 4: KÖY KIZI İLE EVLİLİK ────────────────────────────────────────
    GameEvent(
      id: 'p2_koy_kizi_teklif',
      title: 'Köyde Bir Yüz',
      triggerAge: 29,
      baseAge: 29,
      phaseOnly: GamePhase.phase2,
      excludesFlag: 'add_wife',
      maxTension: 40,
      priority: 120,
      questionVariations: [
        'Devriyedeydin. Bir köyde hastalananları tedavi eden genç bir kadın dikkatini çekti — {wife_name}. Elleri topraklı, gözleri temizdi. Seninle bakışınca gözlerini kaçırmadı. Köylüler onu çok seviyordu.',
        'Küçük bir köyde mola verdinde, biri getirdi ona — {wife_name}. "Hastalarımıza baktı aylarca," dedi ihtiyar. Sessiz ama güçlü bir kadın. Sana baktığında bir şey gördü.',
      ],
      choices: [
        Choice(
          textVariations: ['Duraksadın. Konuştun. Bir şeyler hissettin.'],
          statEffects: {},
          statLabel: 'Kalple Seçim',
          tensionEffect: -10,
          setsFlag: 'koy_kizi_tanidi',
          outcomeText: 'Onunla saatlerce konuştun. Saraydaki süslü dil yoktu ama gerçek vardı. Ayrılırken tekrar geleceğini söyledin.',
        ),
        Choice(
          textVariations: ['Geç git — bu seni nereye götürür?'],
          statEffects: {},
          statLabel: 'Geç Git',
          outcomeText: 'Onu geçtін. Köy geride kaldı. Ama gözlerindeki bakış aklından çıkmadı.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_koy_kizi_evlilik',
      title: 'Sade Bir Yemin',
      triggerAge: 31,
      baseAge: 31,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'koy_kizi_tanidi',
      excludesFlag: 'add_wife',
      priority: 125,
      questionVariations: [
        'Tekrar köye gittin. {wife_name} bekliyordu. Konuştunuz uzun uzun. Sonunda "Seninle olmak istiyorum" dedi sade bir sesle. Sarayda hiçbir zaman bu kadar rahat hissetmemiştin.',
      ],
      choices: [
        Choice(
          textVariations: ['Evleniyoruz — köyde sade bir tören yap'],
          statEffects: {},
          statLabel: 'Sade Mutluluk',
          tensionEffect: -15,
          setsFlag: 'add_wife',
          setsFlag2: 'koy_kizi_evliligi',
          outcomeText: 'Köyde, köylüler önünde tören yapıldı. Saray töreni değildi ama gerçekti. {wife_name} saraya geldiğinde etrafını sessizce inceledi. Soylular fısıldadı ama o umursamadı — ve sen de umursamadın. Bu, sarayda nadir bulunan bir şeydi: saf bir başlangıç.',
        ),
        Choice(
          textVariations: ['Daha fazla düşünmem lazım — bu karar büyük'],
          statEffects: {},
          statLabel: 'Tereddüt',
          outcomeText: '{wife_name} başını salladı. "Anladım. Ama uzun bekleme lüksün yok." Zaman daralıyor.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_koy_kizi_saray',
      title: 'Sarayın Baskısı',
      triggerAge: 33,
      baseAge: 33,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'koy_kizi_evliligi',
      priority: 115,
      questionVariations: [
        'Soylular fısıldıyor. "Bir köylüyle mi evlendi?" {wife_name} bunu duydu. Sana geldi, gözleri kırmızıydı: "Burada mutsuzum. Köyde değil de burada yabancı hissediyorum kendimi."',
      ],
      choices: [
        Choice(
          textVariations: ['"Onları umursama. Sen benim için yetersin."'],
          statEffects: {},
          statLabel: 'Sahip Çık',
          prestigeEffect: -5,
          tensionEffect: -8,
          outcomeText: '{wife_name}\'in gözleri ıslandı ama güldü. Saraya uyum sağlamaya çalıştı. Bazıları onu sonunda sevdi bile.',
        ),
        Choice(
          textVariations: ['Onu köyde bırak, sarayda farklı bir hayat kur'],
          statEffects: {},
          statLabel: 'Ayır',
          prestigeEffect: 5,
          tensionEffect: 5,
          setsFlag: 'koy_kizi_koyde',
          outcomeText: '{wife_name} köyüne döndü. Saray huzurlu. Ama bazen devriyede o köyden geçtiğinde, içinde bir şey sızlıyor.',
        ),
        Choice(
          textVariations: ['Onu saraya uyumlu hale getirmeye çalış'],
          statEffects: {},
          statLabel: 'Adapte Et',
          reqStats: {'ikna': 3},
          goldEffect: -200,
          successChance: 0.6,
          outcomeText: 'Dersler ve törenlerle {wife_name} saray adabını öğrendi. Soylular şaşırdı. Ama gözlerindeki o sadelik kayboldu.',
          failOutcomeText: '{wife_name} ağladı: "Bu ben değilim." Sarayın kalıbına girmeyi reddetti.',
        ),
      ],
    ),

    // ── TÜR 6: DÜŞMAN LORD KIZI ─────────────────────────────────────────────
    GameEvent(
      id: 'p2_dusman_lord_kizi',
      title: 'Barışın Bedeli',
      triggerAge: 32,
      baseAge: 32,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'savas_bitis_muzakere',
      excludesFlag: 'add_wife',
      priority: 170,
      questionVariations: [
        'Yenilen lord karşında diz çökmüş. Gözleri yorgun, sesi titriyor: "Savaşı bitirmek istiyorum. Başka şartım yok. Kızımı veriyorum." Yanında {wife_name} sessizce bekliyor — babasının kararına boyun eğmiş, ama gözleri direngen.',
      ],
      choices: [
        Choice(
          textVariations: ['Kabul et — savaş bitti, evlilik yapılır'],
          statEffects: {},
          statLabel: 'Barış Evliliği',
          prestigeEffect: 15,
          tensionEffect: -20,
          setsFlag: 'add_wife',
          setsFlag2: 'dusman_kizi_evliligi',
          outcomeText: 'Savaşın son mektubu imzalanırken {wife_name} da yanınıza getirildi. Gözleri yerde değildi — seni düpedüz süzdü. Saraya taşındığında ne dedi? Hiçbir şey. Ama her gün odasında oturur ve uzağa bakar. Babası hâlâ yaşıyor, ona yazdığını biliyorsun. Bu evlilik barış için — ama içinde ne taşıdığını henüz bilmiyorsun.',
        ),
        Choice(
          textVariations: ['Reddet — başka şartlar iste, toprak ver'],
          statEffects: {},
          statLabel: 'Toprak İste',
          goldEffect: 500,
          tensionEffect: -10,
          outcomeText: 'Lord toprak belgelerini imzaladı. Savaş bitti, sen zenginleştin. Ama gururunu incittín.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_dusman_kizi_aile',
      title: 'Eski Düşmanın Gölgesi',
      triggerAge: 35,
      baseAge: 35,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'dusman_kizi_evliligi',
      priority: 140,
      questionVariations: [
        '{wife_name} solgun bir yüzle odana girdi. Oturdu, elleri birbirini sıktı: "Babam... benden bir şey istiyor. Yapmak istemiyorum. Ama tehdit ediyor." Eski düşmanın el uzunluğu saraya kadar geldi.',
      ],
      choices: [
        Choice(
          textVariations: ['Eşini koru — babasıyla doğrudan yüzleş'],
          statEffects: {},
          statLabel: 'Koru',
          tensionEffect: 15,
          prestigeEffect: 10,
          setsFlag: 'eski_dusmanla_yuzlesme',
          outcomeText: 'Babaya mektup yazdın: "Kızın artık benimle. Sana değil, bana bağlı." Gerilim yükseldi ama {wife_name} rahatladı.',
        ),
        Choice(
          textVariations: ['Eşi çift ajan olarak kullan — babaya sahte bilgi taşıt'],
          statEffects: {},
          statLabel: 'Çift Ajan',
          reqStats: {'kurnazlik': 5},
          successChance: 0.6,
          goldEffect: 300,
          setsFlag: 'es_casusu',
          outcomeText: 'Sahte haberler baba tarafına geçti. Adam yanlış yerde ordu topladı. {wife_name} ne yaptığını biliyor ve bunu seni sevdiği için yapıyor.',
          failOutcomeText: 'Baba anladı. {wife_name}\'e güvenini kaybetti — evlilik çatladı.',
          failSetsFlag: 'es_ihaneti_ifsa',
        ),
        Choice(
          textVariations: ['Eşini gönder, babasına bırak — bu evlilik bitmeli'],
          statEffects: {},
          statLabel: 'Bitir',
          tensionEffect: 10,
          prestigeEffect: -10,
          outcomeText: '{wife_name} gözlerinde bir şey ölerek ayrıldı. Savaş riski tekrar kapıda.',
        ),
      ],
    ),

    // ── KRAL KIZI EVLİLİĞİ — ÖZEL OLAYLAR (KK-1/2/3/4) ───────────────────
    GameEvent(
      id: 'p2_kk1_yemek_daveti',
      title: 'Kral Sofrasında',
      triggerAge: 33,
      baseAge: 33,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'kral_kizi_evliligi',
      priority: 110,
      questionVariations: [
        'Kral seni ve {wife_name}\'i akşam yemeğine çağırdı. Sofra büyük, misafirler çok. Kral konuşuyor, {wife_name} sana bakıyor. İkisini aynı anda memnun etmek ince bir denge.',
        'Kral masada siyaseti tartışıyor. {wife_name} yanında, gözleri hem babası hem de sende. Her cümlen iki kişiyi etkiliyor — nasıl oynarsın bu dengeyi?',
      ],
      choices: [
        Choice(
          textVariations: ['Kraların sözlerine katıl, {wife_name}\'i görmezden gel'],
          statEffects: {},
          statLabel: 'Krala Yakın',
          prestigeEffect: 10,
          goldEffect: 200,
          outcomeText: 'Kral memnun. {wife_name} sessizce yemek yedi. Ama eve döndüğünde sadece gece iyi yolunu söyledi.',
        ),
        Choice(
          textVariations: ['{wife_name}\'i savun, kendi görüşünü söyle'],
          statEffects: {},
          statLabel: 'Eşine Sahip Çık',
          tensionEffect: 5,
          prestigeEffect: -5,
          outcomeText: 'Kral şaşırdı. "Alışılmadık bir koca" dedi yarı alay yarı saygıyla. {wife_name} eve dönerken sıkıca tuttu elini.',
        ),
        Choice(
          textVariations: ['İkisini de dengeli tut — nüanslı politika'],
          statEffects: {},
          statLabel: 'Denge',
          reqStats: {'politik': 3},
          prestigeEffect: 15,
          outcomeText: 'Hem kral hem {wife_name} memnun ayrıldı. Zor bir sanat — ama sen başardın.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_kk2_kral_oldu_taht',
      title: 'Babası Öldü — Taht Hakkı',
      triggerAge: 37,
      baseAge: 37,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'kral_kizi_evliligi',
      excludesFlag: 'kral_kizi_taht_olay_bitti',
      priority: 220,
      questionVariations: [
        '{lord_name} öldü. Saray karıştı. {wife_name} sana geldi, gözleri hem yasla hem hesapla doluydu: "Babam benim kardeşimi veliaht bıraktı. Ama o henüz on dört yaşında. Benim de taht üzerinde hakkım var — seninle birlikte talip olabiliriz."',
        'Kral öldü — eşinin babası, {lord_name}. Vasiyeti çakışıyor: tahta genç prens çıkacak, ama {wife_name} de iddia sahibi. "Kardeşim çok küçük. Sen ve ben bu tahtı birlikte tutabiliriz." dedi.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Genç prensi (tahta geçmesi gereken veliahtı) destekle — siyasi risk alma',
            '{wife_name}\'in kardeşi meşru veliaht, onu destekle — prensin büyümesini bekle',
          ],
          statEffects: {},
          statLabel: 'Sadakat',
          prestigeEffect: 20,
          tensionEffect: -10,
          setsFlag: 'kral_kizi_taht_olay_bitti',
          outcomeText: '{wife_name} hayal kırıklığıyla baktı. Ama saray seni saygıyla karşıladı. Veliaht büyüyene kadar naipsin.',
        ),
        Choice(
          textVariations: ['Kabul et — birlikte taht iddianı destekle'],
          statEffects: {},
          statLabel: 'Taht Ortaklığı',
          reqStats: {'liderlik': 5},
          tensionEffect: 25,
          prestigeEffect: 10,
          setsFlag: 'taht_es_ortakligi',
          setsFlag2: 'kral_kizi_taht_olay_bitti',
          outcomeText: '{wife_name} gözleri parladı. "Birlikte güçlüyüz." Taht mücadelesi başladı. Risk büyük — ama ödül de büyük.',
        ),
        Choice(
          textVariations: ['Kendi adını tahta sok — {wife_name}\'i araç olarak kullan'],
          statEffects: {},
          statLabel: 'Kendi Tahtın',
          reqStats: {'zalimlik': 4},
          tensionEffect: 30,
          setsFlag: 'taht_es_ortakligi',
          setsFlag2: 'kral_kizi_taht_olay_bitti',
          outcomeText: 'Plan net: {wife_name}\'in taht hakkını kullanarak sen çıkacaksın. O bunun farkında mı, belirsiz. Tehlikeli bir oyun.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_kk3_taht_ortakligi',
      title: 'Ortak Hükümdar',
      triggerAge: 38,
      baseAge: 38,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'taht_es_ortakligi',
      priority: 215,
      questionVariations: [
        'Divan toplandı. {wife_name} yanında ayakta duruyorsunuz. "Kral\'ın kızı ve kocası — birlikte talip." Divanın yarısı kabul, yarısı şüpheli bakıyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Tek başıma kral ol — {wife_name} kraliçe unvanı yeterli'],
          statEffects: {},
          statLabel: 'Tek Kral',
          minPrestige: 60,
          tensionEffect: 15,
          prestigeEffect: 50,
          setsFlag: 'make_king',
          outcomeText: 'Divan kabul etti. Sen kralsın. {wife_name} kraliçe. Ama gözlerinde bir şey bekliyor — zamanla ne istediğini anlarsın.',
        ),
        Choice(
          textVariations: ['Gerçek ortak yönetim — iki kafa, bir taht'],
          statEffects: {},
          statLabel: 'Ortak Yönetim',
          tensionEffect: 10,
          prestigeEffect: 35,
          setsFlag: 'make_king',
          setsFlag2: 'es_ortak_yonetici',
          outcomeText: 'Divan karmaşık durumu kabul etti. İkili yönetim başladı. Güçlü ama kontrol zor.',
        ),
        Choice(
          textVariations: ['Güç yetmez — geri çekil, başka strateji kur'],
          statEffects: {},
          statLabel: 'Geri Çekil',
          tensionEffect: -10,
          prestigeEffect: -15,
          outcomeText: 'Divan nefes aldı. Taht veliahtın. {wife_name} hayal kırıklığıyla döndü. Ama hayatın var.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_kk4_kraliçe_agirligi',
      title: 'Saraydaki Güç Kayması',
      triggerAge: 37,
      baseAge: 37,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'kral_kizi_evliligi',
      excludesFlag: 'taht_es_ortakligi',
      minAge: 36,
      priority: 105,
      questionVariations: [
        '{wife_name} son zamanlarda saray toplantılarına katılıyor. Danışmanlar ona da soruyor. Bazı kararlar ondan çıkıyor. Fark ettiler ama kabul ettiler — çünkü o kral kızı. Sen ise... "kocası".',
      ],
      choices: [
        Choice(
          textVariations: ['Birlikte yönetelim — bu gücü kabul et'],
          statEffects: {},
          statLabel: 'Kabul Et',
          tensionEffect: -5,
          setsFlag: 'es_ortak_yonetici',
          outcomeText: '{wife_name}\'in gücü sarayı stabilize etti. Ama sen onun gölgesinde kaldın. Bunu kabullenebilir misin?',
        ),
        Choice(
          textVariations: ['"Kararlar benden çıkar" — sınırını çiz'],
          statEffects: {},
          statLabel: 'Otorite',
          reqStats: {'liderlik': 4},
          prestigeEffect: 10,
          tensionEffect: 10,
          outcomeText: '{wife_name} sustu. Saray anladı: o kraliçe, ama sen kralsın. Güç dengesi yeniden ayarlandı.',
        ),
        Choice(
          textVariations: ['Sessizce yönlendiriyorsun — gücünü onun üzerinden kullan'],
          statEffects: {},
          statLabel: 'Gölge Güç',
          reqStats: {'kurnazlik': 5},
          setsFlag: 'es_araç_kullaniliyor',
          outcomeText: '{wife_name} öne çıkıyor ama senin düşüncelerini söylüyor. Mükemmel bir kukla — ama bu uzun süre dayanmaz.',
        ),
      ],
    ),

    // ── GENEL EVLİLİK OLAYLARI (G-1/G-3) ───────────────────────────────────
    GameEvent(
      id: 'p2_ikinci_es',
      title: 'İkinci Eş Meselesi',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'add_wife',
      excludesFlag: 'ikinci_es_mesele_bitti',
      priority: 95,
      questionVariations: [
        'Hekimden haber geldi: "{wife_name}\'den sağlıklı bir varis ihtimali az." Soy devamı tehlikede. Sarayda fısıltılar var: "İkinci eş almalı." {wife_name} duydu — gözleri sert.',
        'Dört yıl geçti. Henüz çocuk yok. Divan sessizce baskı yapıyor. Lord senin "miras sorununu" iki kez ima etti. {wife_name} farkında — ve üzülüyor.',
      ],
      choices: [
        Choice(
          textVariations: ['İkinci eş al — soy devam etmeli'],
          statEffects: {},
          statLabel: 'İkinci Eş',
          tensionEffect: 15,
          setsFlag: 'ikinci_es_mesele_bitti',
          setsFlag2: 'ikinci_es_oldu',
          outcomeText: 'İkinci eşin saraya girdi. {wife_name}\'in bakışları değişti. Sessiz bir savaş başladı.',
        ),
        Choice(
          textVariations: ['Sabır — {wife_name}\'e zaman ver'],
          statEffects: {},
          statLabel: 'Sadakat',
          prestigeEffect: 5,
          tensionEffect: -5,
          setsFlag: 'ikinci_es_mesele_bitti',
          outcomeText: '{wife_name}\'in gözleri minnetle doldu. Belki önümüzdeki yıl çocuk olur. Belki olmaz. Ama onun için kaldın.',
        ),
        Choice(
          textVariations: ['Gizlice başka kadınla çocuk — kimse bilmeyecek'],
          statEffects: {},
          statLabel: 'Gizli Çocuk',
          reqStats: {'kurnazlik': 5},
          successChance: 0.55,
          tensionEffect: 10,
          setsFlag: 'gizli_evlat',
          setsFlag2: 'ikinci_es_mesele_bitti',
          outcomeText: 'Çocuk doğdu. Gizli. Ama sırlar yaşar ve büyür — bu sır da öyle.',
          failOutcomeText: 'Haber {wife_name}\'e ulaştı. Gözleri dondu, ağlamadı — bu daha kötüydü. Odadan çıktı, kapıyı kapatmadan. Sarayda bir şey kırıldı, tamir olmayacak türden.',
          failSetsFlag: 'gizli_evlat_ifsa',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_esler_catismasi',
      title: 'Eşler Arasında Savaş',
      triggerAge: 37,
      baseAge: 37,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'ikinci_es_oldu',
      excludesFlag: 'esler_baris',
      priority: 90,
      questionVariations: [
        '{wife_name} ve saraydaki diğer eş ya da soylu kadın arasında gerilim had safhaya çıktı. Bugün açıkça tartıştılar — konu: oda dağılımı, ama gerçek mesele: güç.',
        'Saray ikiye bölündü. Biri "efendimizin eşi", diğeri "saraydaki soylu"... ve ikisi birbirinden nefret ediyor. Sen ortadasın.',
      ],
      choices: [
        Choice(
          textVariations: ['Eşini kayır — ona arka çık'],
          statEffects: {},
          statLabel: 'Eşe Destek',
          tensionEffect: 5,
          setsFlag: 'esler_baris',
          outcomeText: '{wife_name} rahatladı. Diğer taraf geri çekildi. Ama kin bitmedi.',
        ),
        Choice(
          textVariations: ['Arabuluculuk yap — ikisini de duyur'],
          statEffects: {},
          statLabel: 'Arabulucu',
          reqStats: {'ikna': 3},
          tensionEffect: -8,
          setsFlag: 'esler_baris',
          outcomeText: 'İkisi de seni dinledi. Bir çözüm bulundu. Saray sakinleşti.',
        ),
        Choice(
          textVariations: ['Karışma — kendileri çözsün'],
          statEffects: {},
          statLabel: 'Karışma',
          tensionEffect: 15,
          outcomeText: 'Gerilim büyüdü. Saray iki kampa ayrıldı. Bir sonraki hafta daha da kötü geçti.',
        ),
      ],
    ),

    // G-2: ÜÇÜNCÜ EŞ SINIRI
    GameEvent(
      id: 'p2_uc_es_siniri',
      title: 'Üç Eş Yetmez mi?',
      triggerAge: 38,
      baseAge: 38,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'ikinci_es_mesele_bitti',
      excludesFlag: 'uc_es_siniri_bitti',
      priority: 80,
      questionVariations: [
        'Saray dedikoduları sana kadar ulaştı: "Şövalye üçüncü eş almayı düşünüyormuş." Mevcut eşlerin bu haberi duydu. Birlikte odana geldiler — nadir bir ittifak. Bakışları tek anlam taşıyor: "Hayır."\n\nBunun üzerine lord da seni çağırdı. Kimi tercih ettiğin değil, ne yaptığın önemli şimdi.',
        'Üçüncü bir evlilik fikri zihninde geziniyordu. Diplomatik bir birleşme belki. Ama saray bu haberi öğrenmeden önce bile eşlerin anlamıştı — kadınlar bazı şeyleri konuşmadan fark eder.\n\nKapın önünde bekliyorlar. "Bizimle konuşacak mısın?" diye sordular.',
      ],
      choices: [
        Choice(
          textVariations: ['Dur — üç eş fazla. Bu fikri bırak.'],
          statEffects: {},
          statLabel: 'Dur',
          prestigeEffect: 10,
          tensionEffect: -10,
          setsFlag: 'uc_es_siniri_bitti',
          outcomeText: 'Eşlerin rahatladı. Lord da anladı. Bazı sınırlar vardır — onları çizmek de bir güçtür.',
        ),
        Choice(
          textVariations: ['Üçüncüyü al — hanedan güçlenecek'],
          statEffects: {},
          statLabel: 'Üçüncü Eş',
          reqStats: {'hirs': 4},
          tensionEffect: 20,
          prestigeEffect: -10,
          setsFlag: 'uc_es_siniri_bitti',
          setsFlag2: 'ucuncu_es_alindi',
          outcomeText: 'Eşlerin birleşik protestosu sürdü ama engel olamadılar. Saray çalkalandı. Lord sana yan gözle bakmaya başladı.',
        ),
        Choice(
          textVariations: ['Fikri askıya al — zamanı geldiğinde bakarsın'],
          statEffects: {},
          statLabel: 'Beklet',
          tensionEffect: 5,
          setsFlag: 'uc_es_siniri_bitti',
          outcomeText: 'Kesin bir cevap vermedin. Eşlerin tatmin olmadı ama şimdilik dağıldılar. Bu mesele kapanmadı.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 3 (41 - 50 Yaş) - Olgunluk ve Miras
    // =========================================================================

    // VELİAHT BAĞIMSIZLAŞIYOR
    GameEvent(
      id: 'p3_veliaht_guc_istiyor',
      title: 'Mirasçının Talebi',
      triggerAge: 42,
      baseAge: 42,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'veliaht_secildi',
      excludesFlag: 'veliaht_guc_olayı_bitti',
      priority: 160,
      questionVariations: [
        '{child_name} kapına geldi — {child_age} yaşında, artık olgun, gözleri hesaplı. "Toprakların bir kısmını yönetmek istiyorum. Bunu hak ettiğimi düşünüyorum." Haklı mı, yoksa çok mu erken?',
        'Veliahtın {child_name} sana mektup yazdı. {child_age} yaşında ama kısa ve net: "Batı topraklarının valisini ben seçeyim. Artık bunun için hazırım." Bu talep sınır mı, isyan mı?',
      ],
      choices: [
        Choice(
          textVariations: ['Bir toprak ver — bu gücü test et'],
          statEffects: {},
          statLabel: 'Devret',
          prestigeEffect: 10,
          tensionEffect: -5,
          setsFlag: 'veliaht_toprak_verildi',
          setsFlag2: 'veliaht_guc_olayı_bitti',
          outcomeText: 'Veliaht memnun. Toprak iyi yönetildi. Ama şimdi daha fazlasını isteyecek.',
        ),
        Choice(
          textVariations: ['"Henüz değil — benim yaşımda öğren"'],
          statEffects: {},
          statLabel: 'Beklet',
          tensionEffect: 10,
          setsFlag: 'veliaht_hayal_kirikligi',
          setsFlag2: 'veliaht_guc_olayı_bitti',
          outcomeText: 'Veliahtın geri döndü. Sessizdi. Bu sessizlik saygı mı, öfke mi — zamanla anlayacaksın.',
        ),
        Choice(
          textVariations: ['Birlikte yönetelim — seni yanımda taşıyacağım'],
          statEffects: {},
          statLabel: 'Ortak',
          goldEffect: -200,
          prestigeEffect: 15,
          tensionEffect: -8,
          setsFlag: 'veliaht_ortak_yonetici',
          setsFlag2: 'veliaht_guc_olayı_bitti',
          outcomeText: 'Divanı ikisi birlikte dinlediler. Veliaht öğrendi, sen de onun bakış açısını anladın.',
        ),
      ],
    ),

    // VELİAHT İSYAN RİSKİ
    GameEvent(
      id: 'p3_veliaht_isyani',
      title: 'Mirasçı Sınırı Aştı',
      triggerAge: 44,
      baseAge: 44,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'veliaht_hayal_kirikligi',
      priority: 165,
      questionVariations: [
        'İstihbarat geldi: veliahtın gizlice bazı lordlarla görüşüyor. "Baba çok ağır tutuyor beni" dediği kulağa ulaştı. Bu henüz konuşma — ama yarın başka bir şeye dönüşebilir.',
      ],
      choices: [
        Choice(
          textVariations: ['Karşısına çık, açıkça konuş'],
          statEffects: {},
          statLabel: 'Dürüst Yüzleşme',
          tensionEffect: -10,
          setsFlag: 'veliaht_baris',
          outcomeText: '"Sen henüz hazır değilsin. Ben de bir gün hazır olmadım — ama öğrendim." Veliaht sustu. Ve dinledi.',
        ),
        Choice(
          textVariations: ['Lordlarla olan görüşmelerini kes, baskı uygula'],
          statEffects: {},
          statLabel: 'Baskı',
          reqStats: {'liderlik': 5},
          tensionEffect: 15,
          setsFlag: 'veliaht_bastırıldı',
          outcomeText: 'Veliaht geri çekildi. Ama gözlerindeki ateş sönmedi. Bastırılmış ateş daha tehlikelidir.',
        ),
        Choice(
          textVariations: ['Veliahtı görmezden gel — gençlik bunalımı geçer'],
          statEffects: {},
          statLabel: 'Gözardı Et',
          tensionEffect: 20,
          setsFlag: 'veliaht_isyanRiski',
          outcomeText: 'Veliaht büyüdü. Ve gizli görüşmeleri büyüdü. Bir gün bu sorun kendiliğinden çözülmeyecek.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_cocuklar_arasi_rekabet',
      title: 'Kardeş Kavgası',
      triggerAge: 42,
      baseAge: 42,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'ikinci_cocuk_oldu',
      priority: 100,
      questionVariations: [
        'Büyük oğlun {child_name} ve küçük kardeşi toprak paylaşımı yüzünden birbirine düştü. Kalede gerginlik tırmanıyor.',
        '{child_name} sabahleyin yanına geldi, öfkeli: "Kardeşim benim payıma el atacak." İki çocuğun arasında kalmak zorundasın.',
      ],
      choices: [
        Choice(
          textVariations: ['Geleneklere uy, her şeyi büyüğe ver'],
          statEffects: {'onur': -1},
          statLabel: 'Gelenekçi',
          outcomeText: 'Büyük oğlun sevindi ama kardeşlerinin gözlerinde nefret ateşi yandı.',
        ),
        Choice(
          textVariations: ['Toprakları eşit paylaştır'],
          statEffects: {'onur': 1, 'politik': 1},
          statLabel: 'Adil Baba',
          outcomeText: 'Huzur sağlandı ama hanedanın gücü parçalandı. İleride dış düşmanlara karşı daha zayıf olacaklar.',
        ),
        Choice(
          textVariations: ['Dövüşmelerine izin ver, en güçlü kazansın'],
          statEffects: {'vahset': 2, 'zalimlik': 1},
          statLabel: 'Zalim/Pragmatik',
          reqStats: {'vahset': 3},
          outcomeText: 'Hanedanını bir kurt sürüsü gibi yönettin. Sadece en güçlü olan hayatta kaldı.',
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
      forbiddenChosenLord: LordFaction.gonulcelenAhmet,
      requiresAliveLords: [LordFaction.gonulcelenAhmet],
      enemyLordForEvent: LordFaction.gonulcelenAhmet,
      questionVariations: [
        '{enemy_lord_name} sınırlarımızda zaafiyet yarattı. Onu ortadan kaldırmak için harika bir fırsat var.',
        '{lord_name} kulağına fısıldandı: "{enemy_lord_name}\'nin koruyucuları bu gece uyuyor. Fırsatı kaçırma."',
      ],
      choices: [
        Choice(
          textVariations: ['{enemy_lord_name}\'nin çadırına sız ve onu uykusunda öldür!'],
          statEffects: {'kurnazlik': 3, 'vahset': 2},
          statLabel: 'Kurnaz/Vahşet',
          setsFlag: 'kill_lord_gonulcelenAhmet',
          outcomeText: 'Gece karanlığında çadıra girdin. {enemy_lord_name} uyurken gözlerini açmadı bile. Sabah "kalp krizi" dediler. {enemy_lord_name}\'nin toprakları başsız kaldı.',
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
          outcomeText: 'Uzak durdun. Başka biri işi bitirdi — ya da bitirmedi. Ama adın temiz.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 2 — EK OLAYLAR (31-40 yaş arası doldurucu, zenginleştirici)
    // =========================================================================

    GameEvent(
      id: 'p2_divan_temsili',
      title: 'Büyük Divanda Ses',
      triggerAge: 33,
      baseAge: 33,
      phaseOnly: GamePhase.phase2,
      priority: 80,
      questionVariations: [
        '{lord_name} seni ilk kez Büyük Divan\'a gönderdi. Kıtanın tüm lordları masada. Gündem: sınır vergisi. Söz sana geçti — bu fırsatı nasıl kullanırsın?',
        'Divan salonu ağır perdeler ve balmumu kokusuyla doluydu. Lordlar sıraya dizilmiş, müzakere başlamış. {lord_name} adına sen konuşacaksın. Herkes seni ölçüyor.',
      ],
      choices: [
        Choice(
          textVariations: [
            '{lord_name}\'in çıkarlarını güçlü bir sesle savun, geri adım atma',
            'Masaya yumruğunu vur, lordunun hakkını iste',
          ],
          statEffects: {},
          statLabel: 'Güçlü Savunucu',
          prestigeEffect: 20,
          tensionEffect: 10,
          outcomeText: 'Salon sustu. {lord_name} sonuçları duyduğunda "İyi iş" dedi. Ama bazı lordlar seni işaretledi.',
        ),
        Choice(
          textVariations: [
            'Diğer lordlarla uzlaşı zemini bul — herkese bir şey ver',
            'Diplomatik dengele, kazanımı ortaklaştır',
          ],
          statEffects: {},
          statLabel: 'Diplomat',
          prestigeEffect: 15,
          goldEffect: 500,
          outcomeText: 'Vergi konusu çözüme kavuştu. Herkes biraz kazandı. {lord_name} senin bu becerisini fark etti.',
        ),
        Choice(
          textVariations: [
            'Konuşmayı sadece dinle, söz verme',
            'Stratejik sessiz kal, bilgi topla',
          ],
          statEffects: {},
          statLabel: 'Gözlemci',
          outcomeText: 'Az konuştun ama çok öğrendin. Kimin kime ne dediğini not ettindin. Bu bilgiler ileride değer taşır.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_suikast_sehpesi',
      title: 'Gece Ziyaretçisi',
      triggerAge: 35,
      baseAge: 35,
      phaseOnly: GamePhase.phase2,
      priority: 120,
      questionVariations: [
        'Gece yarısı odanın kapısından giren siluet sizi uyandırdı. Kılıç sesleri. Nöbetçi çığlık attı. Sarayda size suikast girişimi var — pencereden bakan adam kaçıyor.',
        'Uyurken bir his seni uyandırdı. Karanlıkta biri vardı. Atladın, kapıya vurdun — koridorda ayak sesi. Dışarıda kanlanmış bir bıçak buldular. Senin için gelmişlerdi.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Suikastçıyı bizzat takip et, kim gönderdi bul',
            'Kapıyı çarpıp peşine düş — bu gece yanıtını alırsın',
          ],
          statEffects: {},
          statLabel: 'Doğrudan',
          tensionEffect: 20,
          successChance: 0.6,
          outcomeText: 'Adam yakalandı. Dilini çözdürdüğünde ismi öğrendin — rakip bir lord\'un adamıydı.',
          failOutcomeText: 'Gece karanlığında kaybettirdi kendini. Kim gönderdi bilmiyorsun. Ama biri seni istiyor.',
          setsFlag: 'suikast_arasti',
        ),
        Choice(
          textVariations: [
            'Sarayı kilitle, güvenlik güçlendirmesi yap',
            'Olayı gizli tut, kendi adamlarınla araştır',
          ],
          statEffects: {},
          statLabel: 'Temkinli',
          goldEffect: -300,
          setsFlag: 'suikast_arasti',
          outcomeText: 'Saray sıkılaştı. Ama kim gönderdi sorusu havada asılı kaldı. Korkuyla değil, dikkatle yaşamaya başladın.',
        ),
        Choice(
          textVariations: [
            '{lord_name}\'e bildir, onun koruması altına gir',
            'Lorduna dur anlat — bu seni hem koruyor hem bağlıyor',
          ],
          statEffects: {},
          statLabel: 'Sadık',
          prestigeEffect: 10,
          outcomeText: '{lord_name} olayı duyunca yüzü gerildi. "Bunu bana getirdiğin için iyi ettin" dedi. Ama aynı zamanda bir borç altına girdin.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_vergi_isyani',
      title: 'Halk Öfkesi',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      priority: 90,
      questionVariations: [
        'Topraklarındaki köylüler vergi arabasını yaktı. Aylardır artan baskı patladı. Ayaklanma küçük ama büyüyebilir. Ne yapıyorsun?',
        'Kasabadan haberci geldi: "Halk meydanda toplandı, vergi tahsildarını bağladılar." Bu kez sesler yüksek, ellerde taş var.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Askerlerle git, dağıt ve liderlerini tutuklat',
            'Güç göster — bu isyanın bedeli olacak',
          ],
          statEffects: {},
          statLabel: 'Bastır',
          tensionEffect: -15,
          prestigeEffect: 10,
          outcomeText: 'İsyan dağıtıldı. Ama o köyde artık kimse sana gülümsemiyor. Sessiz bir kin kaldı geride.',
        ),
        Choice(
          textVariations: [
            'Vergi temsilcisini çek, halkla bizzat konuş',
            'Meydana git, onları dinle — sonra kararı ver',
          ],
          statEffects: {},
          statLabel: 'Anlayışlı',
          tensionEffect: 10,
          goldEffect: -200,
          outcomeText: 'Şikayetlerini dinledin, bir kısmını çözdün. İsyan söndü. Bu köylüler seni bir yıl daha konuşacak.',
        ),
        Choice(
          textVariations: [
            'Bu meseleyi {lord_name}\'e aktar, karar onun',
            'Üst\'e bildir, sen karışma',
          ],
          statEffects: {},
          statLabel: 'Başkasına Bırak',
          prestigeEffect: -10,
          outcomeText: '{lord_name} kendi adamını gönderdi. Daha sert bastırdı. Sen temiz kaldın ama sorumluluğu kaçırdın.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_rakip_lord_teklif',
      title: 'Rakibin Fısıltısı',
      triggerAge: 34,
      baseAge: 34,
      phaseOnly: GamePhase.phase2,
      priority: 70,
      excludesFlag: 'kral_kizi_evliligi',
      questionVariations: [
        '{enemy_lord_name} seni gizli bir buluşmaya davet etti. "Seninle {lord_name}\'den bağımsız konuşmak istiyorum." dedi. Gidin mi?',
        'Sarayda tanımadığın biri yanına yaklaştı: "{enemy_lord_name} söylüyor — bir öneri var, kulağında kalsın." Mektup uzattı.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Git ve dinle — ne diyeceğini öğren',
            'Buluşmaya katıl, koz topla',
          ],
          statEffects: {},
          statLabel: 'Meraklı',
          setsFlag: 'rakip_lord_teklif_dinlendi',
          setsFlag2: 'lord_seni_izliyor',
          outcomeText: 'Teklif düşündürücüydü. {lord_name}\'i zayıflatmak karşılığında önemli bir ödül. Kabul ya da ret — ama artık biliyorsun.',
        ),
        Choice(
          textVariations: [
            'Reddet ve {lord_name}\'e bildir',
            'Sadakatini göster, lordunla paylaş',
          ],
          statEffects: {},
          statLabel: 'Sadık',
          prestigeEffect: 20,
          outcomeText: '{lord_name} "Beni koruduğun için iyi ettin" dedi. Güvenin pekişti. {enemy_lord_name} ise artık seni hedef olarak görüyor.',
        ),
        Choice(
          textVariations: [
            'Teklifi bir kozmuş gibi sakla — ikisini de izle',
            'Ne evet ne hayır — bekle',
          ],
          statEffects: {},
          statLabel: 'Çift Taraflı',
          tensionEffect: 15,
          setsFlag: 'lord_seni_izliyor',
          outcomeText: 'Her iki tarafa da mesafeli kaldın. Tehlikeli bir denge — ama bilgi güçtür.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_es_ailesi_krizi',
      title: 'Eşin Ailesi',
      triggerAge: 35,
      baseAge: 35,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'add_wife',
      priority: 60,
      questionVariations: [
        '{wife_name}\'in babası kapıda — öfkeli. "Kızıma layık olmadığını duyuyorum." diyor. Arkasında iki silahlı adam var.',
        '{wife_name}\'in ailesi topraklarına girdi. İzinsiz, davetiyle değil. Bir talep getiriyorlar: siyasi bir iyilik karşılığında susacaklar.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Eşinin ailesini kapıdan kovun, çekilin deyin',
            'Onlarla hesaplaşma vakti — git gözümden',
          ],
          statEffects: {},
          statLabel: 'Sert',
          tensionEffect: 20,
          outcomeText: 'Gittiler. Ama {wife_name} o gece ağladı. İki ailenin arasındaki kırık kolay onarılmaz.',
        ),
        Choice(
          textVariations: [
            '{wife_name}\'in bakış açısını dinle, aileyle köprü kur',
            'Onlara makul bir teklifte bulun, meseleyi çöz',
          ],
          statEffects: {},
          statLabel: 'Uzlaştırıcı',
          goldEffect: -400,
          outcomeText: 'Anlaşma sağlandı. {wife_name} rahladı. Ama bu aile artık senden bir şey bekliyor.',
        ),
        Choice(
          textVariations: [
            '{lord_name}\'in adını koz olarak kullan — çekilsinler',
            'Lordunun gücünü arkana alarak onları kork',
          ],
          statEffects: {},
          statLabel: 'Otorite',
          outcomeText: 'İsim iş gördü. Çekildiler. Ama bu kart bir kez kullanıldı.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_eski_dusman',
      title: 'Geçmişten Biri',
      triggerAge: 37,
      baseAge: 37,
      phaseOnly: GamePhase.phase2,
      priority: 55,
      questionVariations: [
        'Çarşıda birine takıldın — genç yaşından tanıdığın {hayta}. Yıllar geçmiş ama gözlerindeki o bakış değişmemiş. "Seninle konuşmam lazım" dedi.',
        'Bir garip tesadüf. Sarayın kuytu koridorunda geçmişinden biri belirdi. Eskiden düşmandın, şimdi ne olduğu belli değil.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Geçmişi kapat — onunla ilişki istemiyorsun',
            'Görmezden gel ve uzaklaş',
          ],
          statEffects: {},
          statLabel: 'Uzak Dur',
          outcomeText: 'Geçtiniz birbirinizden. Ama onun gözlerindeki ifadeyi aklın bir kenara koydu. Bir gün işe yarayabilir.',
        ),
        Choice(
          textVariations: [
            'Dinle ne söyleyeceğini — belki işe yarar',
            'Masaya otur, kahveni iç, dinle',
          ],
          statEffects: {},
          statLabel: 'Meraklı',
          outcomeText: 'Anlattıkları düşündürücüydü. Eski düşman şimdi bir bilgi kaynağı. Güvenmek zor ama tamamen görmezden gelmek aptallık.',
        ),
        Choice(
          textVariations: [
            'Bu karşılaşmayı fırsata çevir — onu bir işte kullan',
            'Eski hesapları bitirmek için bu an mükemmel',
          ],
          statEffects: {},
          statLabel: 'Hesaplı',
          tensionEffect: 10,
          outcomeText: 'Kartlarını açtın. O da açtı. İki eski düşman yeni bir anlaşmayla ayrıldı. Tehlikeli ama ilginç.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 2 — EK OLAYLAR 2 (Saray Entrikası, Sınır, Divan, Varis)
    // =========================================================================

    // Saray Zehir Zinciri — Aşama 1 (ic_kostebeği_var flagı gerekir)
    GameEvent(
      id: 'p2_saray_zehir_baslangic',
      title: 'Saraydaki Zehir',
      triggerAge: 43,
      baseAge: 43,
      phaseOnly: GamePhase.phase3,
      priority: 110,
      requiresFlag: 'ic_kostebeği_var',
      questionVariations: [
        'Saray tabibinden tuhaf bir haber: lordunun danışmanlarından biri geçen hafta hafif zehir belirtileri yaşadı. "Kaza olabilir" dedi hekim. Ama sen biliyorsun ki sarayda kaza olmaz.',
        'Özel bir sofrada iki adam hastalandı. Başka kimseler değil — sadece {lord_name}\'in iç çevresinden olanlar. Masanın altındaki bu köstebek susuyor. Ya sen sus, ya harekete geç.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Araştır — hekimle konuş, mutfağı tara, yemek kayıtlarını incele',
            'Gizlice izle, kaynağa ulaş',
          ],
          statEffects: {'kurnazlik': 2, 'politik': 1},
          statLabel: 'Araştırmacı',
          setsFlag: 'chain_saray_zehir',
          setsFlag2: 'zehir_kaynagi_belli',
          outcomeText: 'Günler sürdü. Mutfakta çalışan yaşlı bir adam, garip saatler ve şifreli notlar. Adı: Bedr. Yılların danışmanı. Ama o aslında başkası adına burada.',
        ),
        Choice(
          textVariations: [
            '{lord_name}\'e bırak — bu onun meselesi',
            'Haber gönder, sen karışma',
          ],
          statEffects: {'sadakat': 1},
          statLabel: 'Temkinli',
          setsFlag: 'yanlis_suclamasi',
          outcomeText: 'Lord araştırdı ama yanlış biri idam edildi. Gerçek köstebek serbest. Sarayda güvensizlik büyüdü.',
        ),
        Choice(
          textVariations: [
            'Umursama — bu sefer atlatıldı',
            'Herkes zehir yemiş gibi konuşuyor, abartıyorlar',
          ],
          statEffects: {},
          statLabel: 'Görmezden Gel',
          setsFlag: 'kostebeği_aktif_devam',
          outcomeText: 'Geçti. Ama geçmedi. Köstebek hâlâ sarayda, hâlâ aktif. Ama sen bilmiyorsun.',
        ),
      ],
    ),

    // Saray Zehir Zinciri — Aşama 2 (Bedr)
    GameEvent(
      id: 'p2_saray_zehir_bedr',
      title: 'Yaşlı Bedr',
      triggerAge: 34,
      baseAge: 34,
      phaseOnly: GamePhase.phase2,
      priority: 110,
      requiresFlag: 'zehir_kaynagi_belli',
      chainGroup: 'saray_zehir',
      questionVariations: [
        'Bedr. Yirmi yıldır saraya hizmet ediyor. Herkes ona saygı duyar. Ama sen şimdi onun mektuplarını tutuyorsun — başka bir lordun mühriyle. Elinde patlayıcı bir sır var.',
        'Yaşlı adam hizmetkâr görünümü arkasına saklanmış bir casus. Yıllarca içeride. Şimdi senin avucunda. Ne yapacaksın?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Bedr\'i tut, {lord_name}\'in huzuruna çıkar — açıkça ortaya koy',
            'Mektupları göster, idam ettir',
          ],
          statEffects: {'sadakat': 2, 'liderlik': 1},
          statLabel: 'Açık Sadakat',
          prestigeEffect: 25,
          clearsFlag: 'chain_saray_zehir',
          setsFlag: 'bedr_ailesi_dusman',
          outcomeText: 'Bedr itiraf etti, idam edildi. {lord_name} sana "Bugün borcum var" dedi. Ama Bedr\'in ailesi bunu unutmayacak.',
        ),
        Choice(
          textVariations: [
            'Gizlice tuzağa çek — itiraf ettir, sonra lorduna sun',
            'Baskı yap, her şeyi kabul ettir',
          ],
          statEffects: {'kurnazlik': 3},
          statLabel: 'Ustaca Tuzak',
          prestigeEffect: 30,
          successChance: 0.65,
          clearsFlag: 'chain_saray_zehir',
          setsFlag: 'bedr_ailesi_dusman',
          outcomeText: 'Bedr çöktü, her şeyi anlattı. Ağ büyüktü — beklenmedik isimler çıktı. {lord_name} şok oldu.',
          failSetsFlag: 'bedr_kacti',
          failOutcomeText: 'Bedr sezdi. Gece kayboldu. Şimdi düşman topraklarında ve her şeyi biliyor.',
        ),
        Choice(
          textVariations: [
            'Bedr\'le özel anlaş — beni koru, seni koruyayım',
            'Bilgiyi karşılıklı tutuyoruz, ikimiz de kazanıyoruz',
          ],
          statEffects: {'kurnazlik': 2, 'hirs': 2},
          statLabel: 'Çift Ajan',
          reqStats: {'kurnazlik': 5},
          goldEffect: 800,
          clearsFlag: 'chain_saray_zehir',
          setsFlag: 'bedr_cift_ajan',
          tensionEffect: 15,
          outcomeText: 'Bedr kabul etti. Artık sen de hem lorduna hem karşı tarafa bilgi sızıyorsun. Tehlikeli bir oyun — ama kazançlı.',
        ),
      ],
    ),

    // Kızıl Şafak Sınır Müzakeresi
    GameEvent(
      id: 'p2_kizil_sinir',
      title: 'Şafak Sınırında',
      triggerAge: 35,
      baseAge: 35,
      phaseOnly: GamePhase.phase2,
      priority: 70,
      forbiddenChosenLord: LordFaction.kizilSafakUgur,
      requiresAliveLords: [LordFaction.kizilSafakUgur],
      questionVariations: [
        'Sınırdan haberci geldi: Kızıl Şafak Uğur\'un birliği topraklarınıza 3 fersah girmiş. Resmi açıklama yok — "devriye" diyorlar. Ama devriyeler böyle taşınmaz.',
        'Uğur\'un kırmızı zırhlıları sınır taşlarını aştı. Kasıtlı mı? Hata mı? {lord_name} duyduğunda ne diyecek? Önce sen ne yapıyorsun?',
      ],
      choices: [
        Choice(
          textVariations: [
            '{lord_name}\'e acil haber gönder, karar onu versin',
            'Lorduna ilet — bu siyasi bir mesele',
          ],
          statEffects: {'sadakat': 2, 'liderlik': 1},
          statLabel: 'Sadık Haberci',
          prestigeEffect: 10,
          setsFlag: 'ugur_sinirda_muzakere',
          outcomeText: '{lord_name} diplomasi yolunu seçti. Uğur\'un birliği geri çekildi. Kriz atlatıldı ama neden geldikleri hâlâ bilinmiyor.',
        ),
        Choice(
          textVariations: [
            'Uğur\'un elçisiyle doğrudan konuş — lorduna bildirmeden',
            'Müzakere masasına geç, niyeti anla',
          ],
          statEffects: {'politik': 2, 'kurnazlik': 1},
          statLabel: 'Diplomat',
          reqStats: {'liderlik': 3},
          outcomeText: 'Elçi gergin ama nazikti. "Kaçak sığınmacı arıyorduk" dedi. Doğru mu? Muhtemelen değil. Ama anlaşma sağlandı.',
        ),
        Choice(
          textVariations: [
            'Küçük bir provokasyon yap — geri çekilmelerine neden ol',
            'Sınır noktasında güç göster, gitmelerini sağla',
          ],
          statEffects: {'yigitlik': 2},
          statLabel: 'Güç Gösterisi',
          reqStats: {'kurnazlik': 4},
          tensionEffect: 15,
          outcomeText: 'Uğur\'un birliği geri çekildi. Ama mesaj gönderildi: "Bu sınır korunuyor." Uğur bunu not etti.',
        ),
      ],
    ),

    // Divan'da Yargılanma
    GameEvent(
      id: 'p2_divanda_yargilama',
      title: 'Divanda Hesap',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      priority: 100,
      requiresFlag: 'yanlis_suclamasi',
      questionVariations: [
        'Divan salonuna çağrıldın. Suçlama açık: geçmişte verilen yanlış karar toprak kaybına yol açmış. Lordlar sıralanmış, sen ortada duruyorsun. Savunman ne?',
        'Kıtanın dört bir yanından lord temsilcileri toplandı. Gündem: senin bir hatanın hesabı. Belgeler masada. Nasıl çıkacaksın buradan?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Dürüstçe savun — hatayı kabul et, ama gerekçeni anlat',
            'Açık konuş, gerekçeyi ortaya koy',
          ],
          statEffects: {'liderlik': 2, 'onur': 1},
          statLabel: 'Dürüst Savunma',
          reqStats: {'liderlik': 3},
          prestigeEffect: 10,
          outcomeText: 'Salon sessiz kaldı. Hatayı kabul edip gerekçeni sunman birkaç loodu etkiledi. Kurtuldun — ama izleri kaldı.',
        ),
        Choice(
          textVariations: [
            'Özür dile, boyun eğ — kısa kesmek en iyisi',
            'Alçakgönüllü kal, öne eğil',
          ],
          statEffects: {},
          statLabel: 'Boyun Eğme',
          prestigeEffect: -15,
          outcomeText: 'Öfkeler yatıştı ama sen küçüldün. Bazı lordlar artık seni farklı görüyor. Ödediğin bedel prestij.',
        ),
        Choice(
          textVariations: [
            'Suçu başkasına at — isim ver, döndür',
            'Gerçek sorumlu o, sen değil',
          ],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Suç At',
          reqStats: {'kurnazlik': 5},
          successChance: 0.6,
          outcomeText: 'İsim verdin. Divan şüpheli bakışlarla o kişiye döndü. Sen geçtin — ama vicdanın değil.',
          failOutcomeText: 'Plan tutmadı. Suçladığın kişi inkâr etti, delil yok. Hem prestij kaybettin hem onuru.',
          prestigeEffect: -10,
        ),
      ],
    ),

    // Oğlun Lorda Verilmesi
    GameEvent(
      id: 'p2_ogul_lord',
      title: 'Varis Teklifi',
      triggerAge: 38,
      baseAge: 38,
      phaseOnly: GamePhase.phase2,
      priority: 45,
      requiresFlag: 'add_child',
      questionVariations: [
        '{lord_name} sana tuhaf ama onurlu bir teklif getirdi: "Büyük oğlunu sarayıma al. Ben yetiştireyim. Savaş görür, divan görür — gerçek bir general olur." Sen ne diyorsun?',
        'Lordun elçisi kapıya dayandı: "{lord_name} varisini saray eğitimine almak istiyor. Bu bir onur. Ama aynı zamanda oğlun artık lordun gözü altında olur — hem korunur hem denetlenir.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Kabul et — bu büyük bir fırsat',
            'Oğlun saraya gidiyor, geleceği parlak',
          ],
          statEffects: {'sadakat': 2, 'liderlik': 1},
          statLabel: 'Güvenen Baba',
          prestigeEffect: 20,
          setsFlag: 'ogul_saraya_gitti',
          outcomeText: 'Oğlun ağlamadan gitti — belki anlamadı, belki anladı da kabullendi. {lord_name} sana minnet borçlu. Ama oğlun artık burada değil.',
        ),
        Choice(
          textVariations: [
            'Kibarca reddet — aile meselesi',
            'Teşekkürler ama hayır',
          ],
          statEffects: {'onur': 2},
          statLabel: 'Koruyucu Baba',
          tensionEffect: 10,
          outcomeText: '{lord_name} kabul etti ama gözlerinde hayal kırıklığı okundu. Oğlun yanında kaldı. Güvenlik mi, kaçırılan fırsat mı — ikisi de olabilir.',
        ),
        Choice(
          textVariations: [
            'Şartlı kabul — karşılığında bir şey iste',
            'Tamam, ama önce anlaşalım',
          ],
          statEffects: {'kurnazlik': 2, 'politik': 1},
          statLabel: 'Pazarlıkçı',
          reqStats: {'kurnazlik': 4},
          goldEffect: 500,
          setsFlag: 'ogul_saraya_gitti',
          outcomeText: 'Lord güldü: "Beklenmedik bir hamle." Şartını kabul etti. Hem oğlun saraya gitti hem sen kazandın. Ama bu borç ileride hatırlatılacak.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 2 — SARAYDAKİ İHANET ZİNCİRİ (ZİNCİR 13)
    // =========================================================================

    GameEvent(
      id: 'p2_saraydaki_ihanet_baslangic',
      title: 'Hain Emir',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      priority: 95,
      questionVariations: [
        'Baş Danışman mühürlü emir getirdi: "{lord_name}\'in adına imzalanmış. İçerik: Sınır kasabasındaki isyancı liderle silahsız görüş — barış müzakeresi için." Mühür doğru ama saat gece. Bir yerde yanlışlık var.',
        'Saray koridorunda danışman seni durdurdu. Mühürlü zarf uzattı. "Acil. {lord_name} emri." Zarfı açtın: "Silahsız, yalnız, dağ yolundan geç." Gece karanlığında bu emir tuhaf geliyor.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Emre uy — silahsız git, lordu sorgulatma',
            'Zarf mühürlü, emir emirdir',
          ],
          statEffects: {'sadakat': 1},
          statLabel: 'Körü Körüne',
          setsFlag: 'chain_saraydaki_ihanet',
          setsFlag2: 'pusudan_kacildi',
          outcomeText: 'Dağ yoluna girdiğinde ok sesleri başladı. Attın, kaçtın, yaralandın. Kim gönderdi bu emri — ve kim istedi seni öldürmelerini?',
        ),
        Choice(
          textVariations: [
            'Gizlice 50 asker sakla, zırhla git — tuzağı tersine çevir',
            'Pusu varsa, pusu yiyen olur — sen değil',
          ],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Tuzak Kurucu',
          reqStats: {'kurnazlik': 4},
          setsFlag: 'chain_saraydaki_ihanet',
          setsFlag2: 'lider_esir',
          outcomeText: 'Pusu kuranlara baskın yaptın. Lider zincire vuruldu. Şimdi sorgulayacaksın.',
        ),
        Choice(
          textVariations: [
            'Emri reddet, danışmana soru yağdır',
            '"Bu imzayı {lord_name} bizzat mı attı?" diye sor',
          ],
          statEffects: {'liderlik': 1},
          statLabel: 'Şüpheci',
          reqStats: {'liderlik': 4},
          setsFlag: 'chain_saraydaki_ihanet',
          setsFlag2: 'danisman_suphe_altinda',
          outcomeText: 'Danışman titredi. Hataydı — imza gerçek değilmiş. Ya danışman bilmiyordu ya da oyunun içindeydi.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_ihanet_pusu_sonrasi',
      title: 'Gecenin Hesabı',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      priority: 95,
      requiresFlag: 'pusudan_kacildi',
      chainGroup: 'saraydaki_ihanet',
      questionVariations: [
        'Yaralı, yorgun — ama yaşıyorsun. Danışman seni görünce bembeyaz kesildi. Bu adam seni neden öldürtmek istedi? Sarayda hesap görme vakti.',
        'Omzundaki ok yarası sarıldı. {lord_name}\'nin taht salonuna girdiğinde herkes sustu. Danışman kaçmaya çalıştı. Kim güvenilir, kim değil — artık net.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Danışmanı lord\'un önünde çöker — belgelerle ispatla',
            'Herkesi topla, suç açık: danışman hain',
          ],
          statEffects: {'sadakat': 2, 'liderlik': 2},
          statLabel: 'Açık Adalet',
          prestigeEffect: 30,
          clearsFlag: 'chain_saraydaki_ihanet',
          setsFlag: 'danisman_idam_edildi',
          outcomeText: '{lord_name} önce şüpheyle baktı. Sonra danışmanın ağzından gerçek döküldü. İdam fermanı o gece imzalandı. Sen kurtuldun, danışman değil.',
        ),
        Choice(
          textVariations: [
            'Danışmana gizlice git — arkasında kim var, söyle',
            'Onu köşeye sıkıştır, ama sessizce',
          ],
          statEffects: {'kurnazlik': 3},
          statLabel: 'Derin Araştırma',
          clearsFlag: 'chain_saraydaki_ihanet',
          setsFlag: 'danisman_konustu',
          outcomeText: 'Danışman titreyerek konuştu. İsmini verdi — beklenmedik bir isim. Bunu bilmek tehlikeli ama güçlü.',
        ),
        Choice(
          textVariations: [
            'Danışmana teklif yap — benim adamım ol, lordunu sat',
            '"Sen kukla olacaksın, ben iplerini tutacağım"',
          ],
          statEffects: {'kurnazlik': 3, 'hirs': 2},
          statLabel: 'Kukla Oyunu',
          reqStats: {'kurnazlik': 5},
          tensionEffect: 20,
          clearsFlag: 'chain_saraydaki_ihanet',
          setsFlag: 'danisman_kukla',
          outcomeText: 'Kabul etti. Korktu. Artık sarayın en etkili adamı sensin — perde arkasında. Tehlikeli ama iktidar tatlı.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_ihanet_esir_sorgu',
      title: 'Esirin Dili',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      priority: 95,
      requiresFlag: 'lider_esir',
      chainGroup: 'saraydaki_ihanet',
      questionVariations: [
        'Pusu lideri zincirde. Başlarda konuşmadı. Ama gözlerinde bir şey var — korku değil, hesap. Arkasında büyük biri var ve bunu biliyor.',
        'Adam sessiz oturmuş, seni izliyor. "Öldürsen de konuşmam" diyor. Ama yanındaki belgeler farklı bir şey anlatıyor.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Sorgula — nazik ama ısrarlı, gerçeği al',
            'Konuşturmak için saatler harcıyorsun',
          ],
          statEffects: {'politik': 2, 'kurnazlik': 1},
          statLabel: 'Soruşturmacı',
          successChance: 0.7,
          clearsFlag: 'chain_saraydaki_ihanet',
          setsFlag: 'danisman_konustu',
          outcomeText: 'Belgeleri yüzüne vurdun. Çöktü. Danışmanın adını verdi. Ve üstünde saray mührü olan altın — nereden geldiğini de.',
          failOutcomeText: 'Sustururken öldü. Belki kaza, belki yoketme. İsim öğrenemeddin ama danışman hâlâ burada.',
        ),
        Choice(
          textVariations: [
            'Lorduna sun — hesabı o versin',
            'Bu davayı {lord_name}\'in divanına taşı',
          ],
          statEffects: {'sadakat': 2},
          statLabel: 'Lorduyla Çözüm',
          prestigeEffect: 20,
          clearsFlag: 'chain_saraydaki_ihanet',
          setsFlag: 'danisman_idam_edildi',
          outcomeText: '{lord_name} esiri bir gün sorguladı. İkinci gün danışman ortadan kaybolmuştu. Üçüncü gün idam fermanı. Sen hiçbir şey yapmadın — ama her şey oldu.',
        ),
        Choice(
          textVariations: [
            'Esiri gizlice serbest bırak — bir gün işe yarar',
            'Kaç, konuş, seni bul — anlayışımız olsun',
          ],
          statEffects: {'kurnazlik': 3},
          statLabel: 'Uzun Oyun',
          reqStats: {'kurnazlik': 5},
          clearsFlag: 'chain_saraydaki_ihanet',
          setsFlag: 'esir_serbest_gizli',
          outcomeText: 'Adam gitti. İzledi. Ağları takip etti. Üç ay sonra bir mektup geldi — isim, yer, kanıt. Sabırlı oynadın.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_ihanet_danisman_soru',
      title: 'Şüpheli Adam',
      triggerAge: 37,
      baseAge: 37,
      phaseOnly: GamePhase.phase2,
      priority: 95,
      requiresFlag: 'danisman_suphe_altinda',
      chainGroup: 'saraydaki_ihanet',
      questionVariations: [
        'Danışmanı izletiyorsun. Raporlar geliyor — gece buluşmaları, şifreli mektuplar. Ama somut kanıt yok. Şüphe var, delil yok.',
        'Danışman senden kaçınıyor. Bakışlarında rahatsızlık okunuyor. Ama o adam sarayda onlarca yıl. Yanılıyor olabilirsin. Ya da değil.',
      ],
      choices: [
        Choice(
          textVariations: [
            '{lord_name}\'e şüpheni söyle — doğrudan',
            'Lordunla konuş, kararı ona bırak',
          ],
          statEffects: {'sadakat': 2, 'onur': 1},
          statLabel: 'Dürüst',
          prestigeEffect: 15,
          successChance: 0.6,
          clearsFlag: 'chain_saraydaki_ihanet',
          setsFlag: 'danisman_idam_edildi',
          outcomeText: 'Lord araştırdı. Danışman sorgulandı. Sonunda itiraf etti. Sen doğru söylemiş, lord dinlemiş.',
          failOutcomeText: 'Lord dinledi ama inanmadı. "Danışmanım onlarca yıldır bana sadık." Şüphen kayıt altına alındı ama danışman kaldı.',
        ),
        Choice(
          textVariations: [
            'Danışmana tuzak kur — kendini ifşa ettirecek ortam yarat',
            'Sahte bilgi ilet, reaksiyonunu izle',
          ],
          statEffects: {'kurnazlik': 3},
          statLabel: 'Tuzak',
          reqStats: {'kurnazlik': 4},
          clearsFlag: 'chain_saraydaki_ihanet',
          setsFlag: 'danisman_kukla',
          tensionEffect: 15,
          outcomeText: 'Sahte "gizli plan"ı ona ilettin. Ertesi gün karşı taraf haber vermiş. Kanıtın var artık. Ve o senin elinde.',
        ),
        Choice(
          textVariations: [
            'Serbest izle — daha büyük balığa götürsün',
            'Küçük balığı değil, arkasındakini istiyorsun',
          ],
          statEffects: {'kurnazlik': 2, 'politik': 2},
          statLabel: 'Derin Ağ',
          clearsFlag: 'chain_saraydaki_ihanet',
          outcomeText: 'Danışman özgürce dolaştı. Altı ay içinde ağın tamamını gördün. Şimdi ya hepsini bir anda tutarsın ya da kullanırsın.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 2 — LORDUN TÖRENİ ORGANİZASYONU (7 lord versiyonu, yaş 33-37)
    // =========================================================================

    GameEvent(
      id: 'p2_toren_musakkaan',
      title: 'Kanın Töreni',
      triggerAge: 33,
      baseAge: 33,
      phaseOnly: GamePhase.phase2,
      lordOnly: LordFaction.musakkaan,
      priority: 65,
      questionVariations: [
        'Musakkaan sana baktı: "Kuzey Fetih Töreni var. Sen organize edeceksin. Ama bu tören zafer değil — korku töreni olmalı. Düşmanlar görmeli, korkmalı." İstediği ne?',
        'Öldürülen düşman komutanların kellelerinin sergileneceği Kuzey Töreni. Musakkaan emretti, sen planlayacaksın. Ne kadar acımasız, ne kadar gösterişli?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Maksimum yıldırı: kelleler kazıklarda, feryatlar çınlasın',
            'Barbarca törenle kuzey halkını korkut',
          ],
          statEffects: {'vahset': 2, 'acimasizlik': 1},
          statLabel: 'Barbarca',
          prestigeEffect: 20,
          setsFlag: 'toren_musakkaan_korkutucu',
          outcomeText: 'Tören kıtaya yayıldı. Rivayetler büyüdü. Musakkaan "İşte bu benim dilim" dedi. Sen şimdi onun halk yönetiminin mimarısın.',
        ),
        Choice(
          textVariations: [
            'Güç gösterisi evet, barbarlık değil — ordu geçit yapacak',
            'Askeri zafer töreni: disiplin ve şan',
          ],
          statEffects: {'liderlik': 2},
          statLabel: 'Düzenli',
          outcomeText: 'Musakkaan törenin sonunda "Eksik" dedi. Ama insanlar izlerken gözlerinde saygı vardı. İkiyi de kazandın, hiçbirini tam değil.',
        ),
        Choice(
          textVariations: [
            'Törenin içine sembolleri yerleştir — korkuyu aşkına çevir',
            'Düşmanı barbarca değil, destansı göster',
          ],
          statEffects: {'kurnazlik': 2, 'liderlik': 1},
          statLabel: 'Efsanevi',
          reqStats: {'kurnazlik': 4},
          setsFlag: 'toren_efsanevi',
          outcomeText: 'Musakkaan şaşırdı. Güldü. "Düşünmedim bunu." Tören kıtada yıllarca konuşuldu.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_toren_kizil',
      title: 'Şafağın Andı',
      triggerAge: 34,
      baseAge: 34,
      phaseOnly: GamePhase.phase2,
      lordOnly: LordFaction.kizilSafakUgur,
      priority: 65,
      questionVariations: [
        'Kızıl Şafak Uğur seni çağırdı: "Yıllık And Töreni yaklaşıyor. Tüm askerler yeniden yemin edecek. Sen bu yeminin anlamını onlara taşıyacaksın. Nasıl yapacaksın?"',
        '"Hep Beraber Tek Ruh" şiarının en anlamlı kutlanması sende. Uğur bekliyor: Bu and töreni sadece söz değil, kalplere işlemeli.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Kişisel konuş — her askere onların hikayesini anlat',
            'Birliği her birinin kalbine işle',
          ],
          statEffects: {'liderlik': 2, 'ikna': 2},
          statLabel: 'Kalpten',
          prestigeEffect: 25,
          setsFlag: 'toren_kizil_kalpten',
          outcomeText: 'Askerlerin gözleri doldu. Uğur sana döndü: "Sen insanları anladın. Ben yıllardır yapamıyordum bunu." Özel bir bağ kuruldu.',
        ),
        Choice(
          textVariations: [
            'Resmî törensel anlatım — saygın ve ciddi',
            'Hiyerarşiyi vurgula, göreve adanmışlığı işle',
          ],
          statEffects: {'sadakat': 2},
          statLabel: 'Resmi',
          prestigeEffect: 10,
          outcomeText: 'Tören saygın geçti. Herkes yemini etti. Uğur memnundu ama "sadece bir törendendi." Fırsat kaçtı.',
        ),
        Choice(
          textVariations: [
            'Ölenlerin isimlerini oku — geçmişten güç al',
            'Geçmişteki kahramanları tören merkezine al',
          ],
          statEffects: {'onur': 2, 'sadakat': 1},
          statLabel: 'Anma',
          outcomeText: 'Her isim okunurken sessizlik büyüdü. Uğur öne çıktı: "Bu tören artık farklı olacak — her yıl böyle." Sen tarihi değiştirdin.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_toren_osmaniye',
      title: 'Dağın Yemini',
      triggerAge: 34,
      baseAge: 34,
      phaseOnly: GamePhase.phase2,
      lordOnly: LordFaction.demirYurekOsmaniye,
      priority: 65,
      questionVariations: [
        'Demir Yürek Osmaniye "On Yıllık Dayanıklılık Töreni" için seni seçti. Dağ geçidinde yapılacak — sert, kısa, çelik gibi. Ne planladın?',
        '"Çelik olmayan bu törene katılmaz" dedi Osmaniye. Onurlu bir tören organizasyonu istedi. Programı sen yapacaksın.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Dayanıklılık sınavı ekle — tören boyunca koşu, ağırlık, soğuk',
            'Askerler törenin kendisinde sınanacak',
          ],
          statEffects: {'dayaniklilik': 2, 'onur': 1},
          statLabel: 'Çelik Tören',
          prestigeEffect: 20,
          setsFlag: 'toren_osmaniye_gurur',
          outcomeText: 'Askerler titredi ama geçti. Osmaniye taş gibi baktı: "Şimdi tören anlamlı." Sana saygısı arttı.',
        ),
        Choice(
          textVariations: [
            'Geleneksel dağ yemini — kısa, onurlu, temiz',
            'Sadelik gücü gösterir',
          ],
          statEffects: {'onur': 2},
          statLabel: 'Sade',
          outcomeText: 'Tören bitti. Osmaniye "Yeterliydi" dedi. Övgü değil ama eleştiri de değil. Onun dilinde bu iyidir.',
        ),
        Choice(
          textVariations: [
            'Şehit aileleri davet et — onlara saygı töreni',
            'Geçmişin acısını bugünün onuruyla bağla',
          ],
          statEffects: {'onur': 3, 'liderlik': 1},
          statLabel: 'Şehit Töreni',
          reqStats: {'onur': 4},
          prestigeEffect: 30,
          outcomeText: 'Aileler geldi, ağladı. Askerler dondu. Osmaniye\'nin çelik yüzü çatladı. "Bunu ben düşünmeliydim" dedi.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_toren_ahmet',
      title: 'Gönüllerin Şöleni',
      triggerAge: 35,
      baseAge: 35,
      phaseOnly: GamePhase.phase2,
      lordOnly: LordFaction.gonulcelenAhmet,
      priority: 65,
      questionVariations: [
        'Gönülçelen Ahmet: "Bu yıl kıtanın en büyük şölenini yapacağız. Düşmanlar, müttefikler, tüccarlar — hepsi masada. Ama asıl iş burada: masada kimi nereye oturtacaksın?" Senin görevin sofra planı değil, siyasi hamleler.',
        '"Şölen güç gösterisi değil, kalp kazanma törenidir" dedi Ahmet. Davetliler listesini ve oturma planını hazırlaman gerekiyor.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Rakip lordları sıralı ama zekice oturт — ittifak fısıltısı yarat',
            'Masa planlamasıyla gizli müzakere ortamı yarat',
          ],
          statEffects: {'politik': 3, 'kurnazlik': 2},
          statLabel: 'Politik Deha',
          reqStats: {'politik': 4},
          prestigeEffect: 25,
          setsFlag: 'toren_ahmet_basarili',
          outcomeText: 'Ahmet akşam sonunda sana döndü: "Fark ettim. İki ittifak gece içinde oluştu. Sen sahneyi kurdum." Gülümsedi. Artık onun gözünde farklısın.',
        ),
        Choice(
          textVariations: [
            'Her konuğa özel ilgi — kahraman hissettir',
            'Tüm davetlilere kişisel dokunuş',
          ],
          statEffects: {'ikna': 2, 'liderlik': 1},
          statLabel: 'Kişisel',
          outcomeText: 'Şölen güzeldi. Herkes ayrılırken "Ne harika organizatör" dedi. Ahmet memnun — siyasi kazanım sınırlı ama izlenim güçlü.',
        ),
        Choice(
          textVariations: [
            'Şölene gizli bir anlaşmazlık sahnesi yerleştir — sonra Ahmet çözsün',
            'Ahmet\'in arabuluculuğunu sahneye koy',
          ],
          statEffects: {'kurnazlik': 2, 'ikna': 1},
          statLabel: 'Sahne Kurucu',
          reqStats: {'kurnazlik': 5},
          tensionEffect: 10,
          outcomeText: 'Anlaşmazlık tam planladığın gibi çıktı. Ahmet ellerini kenetleyip çözdü. Sonra fısıldadı: "Sen bunu kurdun, değil mi?" Güldü.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_toren_mehmet',
      title: 'Kaosun Bayramı',
      triggerAge: 35,
      baseAge: 35,
      phaseOnly: GamePhase.phase2,
      lordOnly: LordFaction.deliMehmet,
      priority: 65,
      questionVariations: [
        '"Tören istiyorum ama sıkıcı değil — askerler sevinsin, düşmanlar titrsin, anlayanlar anlasın!" dedi Deli Mehmet. Bunun ne anlama geldiğini çözmek sana kalıyor.',
        'Mehmet yüzünde o bilindik sırıtışla: "Yıllık Kaos Şöleni. Kurallar yok, fikirlerin var mı?" diye sordu. Cevabını düşünüyorsun.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Kontrollü kaos — askerler arasında eğlenceli dövüş yarışması',
            'Kavga, içki, ateş — ama dizginlenmiş',
          ],
          statEffects: {'yigitlik': 2, 'kaos': 1},
          statLabel: 'Kontrollü Kaos',
          prestigeEffect: 15,
          setsFlag: 'toren_mehmet_memnun',
          outcomeText: 'Mehmet güldü, bağırdı, döktü. "Bu bir tören değil, gerçek!" dedi. Senin organizasyonunu onurlandırdı.',
        ),
        Choice(
          textVariations: [
            'Düzenli geçit töreni öner — askerlik ruhunu vurgula',
            'Ciddi bir tören; disiplin gösterisi',
          ],
          statEffects: {'liderlik': 1},
          statLabel: 'Ciddi',
          tensionEffect: 10,
          outcomeText: 'Mehmet törenin ortasında uyudu. Uyandığında "Berbat" dedi. Ama seni suçlamadı — sadece hayal kırıklığı ile baktı.',
        ),
        Choice(
          textVariations: [
            'Tamamen beklenmedik bir şey yap — saçmalık tören',
            'Mehmet ne bekliyorsa tersini yap',
          ],
          statEffects: {'kaos': 2, 'kurnazlik': 1},
          statLabel: 'Beklenmedik',
          reqStats: {'kurnazlik': 3},
          outcomeText: 'Mehmet törenin ortasında kahkahayı bastı. "Bu adamı seviyorum!" diye bağırdı. Tam anlaşılmayan ama aşılmaz bir bağ kuruldu.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_toren_yigit',
      title: 'Kan ve Taht',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      lordOnly: LordFaction.yigitKralKatili,
      priority: 65,
      questionVariations: [
        'Yiğit Kral Katili törenin hazırlığını sana bıraktı: "Zafer panayırı değil — güç gösterisi. Kim zayıf, kim güçlü belli olsun." Ama bu törende güç nasıl gösterilir?',
        '"Esirler sergilenecek. Ganimetler yayılacak. Ama organizasyonu hatalıysan beni utandırmış olursun." Kral Katili\'nin gözündeki tehdit gerçek.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Esir komutanlara törenin önünde diz çöktür — tam yenilgi gösterisi',
            'Güç maksimumda: egemenlik sahnesi',
          ],
          statEffects: {'zalimlik': 2, 'acimasizlik': 1},
          statLabel: 'Ezici Güç',
          prestigeEffect: 20,
          setsFlag: 'toren_yigit_basarili',
          outcomeText: 'Kral Katili göğsünü kabartarak izledi. "Anladın beni" dedi. Sana özel bir görev gelecek.',
        ),
        Choice(
          textVariations: [
            'Esirleri törenden uzak tut — saygın bir şölen',
            'Zafer var ama insanca',
          ],
          statEffects: {'onur': 2},
          statLabel: 'Onurlu',
          tensionEffect: 10,
          outcomeText: 'Kral Katili kaşlarını çattı. "Yumuşak" dedi. Töreni onayladı ama sana bakışı değişti.',
        ),
        Choice(
          textVariations: [
            'Törene siyasi mesaj göm — rakip lordlara dolaylı uyarı',
            'Semboller konuşsun, açık tehdit değil',
          ],
          statEffects: {'kurnazlik': 3, 'politik': 2},
          statLabel: 'Zekice Tehdit',
          reqStats: {'kurnazlik': 4},
          outcomeText: 'Kral Katili törenden sonra sana baktı: "Bunu gören anlamış olmalı." Mesaj iletildi. Sessiz ama keskin.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_toren_emir',
      title: 'Kafatasların Bayramı',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      lordOnly: LordFaction.kankusturanEmir,
      priority: 65,
      questionVariations: [
        'Kankusturan Emir siyah sancaklar altında büyük bir tören istiyor. "Halk ne olduğunu görmeli. Zayıfın kaderini." Törenin içeriğini sen belirleyeceksin.',
        '"Merhamet töreni değil" dedi Emir sana bakarak. Gözlerinde ölçüm var: "Zalimliği bir sanata dönüştürebilir misin?"',
      ],
      choices: [
        Choice(
          textVariations: [
            'Haraç vermeyen köyün temsilcilerini törenin merkezine al',
            'İtaatsizliğin bedeli gösterilecek',
          ],
          statEffects: {'acimasizlik': 2, 'hirs': 1},
          statLabel: 'Acımasız Mesaj',
          prestigeEffect: 20,
          setsFlag: 'toren_emir_basarili',
          outcomeText: 'Emir gözlerini kıstı ve başını salladı. "Bunu anlayan adam." Sana siyah sancak gönderdi — hizmetindeki en özel sembol.',
        ),
        Choice(
          textVariations: [
            'Askeri güç gösterisi — orduyu geçit yapacak',
            'Güç onlarda değil, silahta',
          ],
          statEffects: {'liderlik': 1},
          statLabel: 'Ordu Gösterisi',
          outcomeText: 'Emir sessizce izledi. "Yeterli" dedi. Fazlası yoktu. Bu onun dilinde "kabul" ama "hayal kırıklığı" arasında bir yer.',
        ),
        Choice(
          textVariations: [
            'Törenin gizli bölümünü yalnızca lordların göreceği şekilde planla',
            'Açık tören sade, kapalı kısım gerçek mesaj',
          ],
          statEffects: {'kurnazlik': 2, 'zalimlik': 1},
          statLabel: 'İkili Tören',
          reqStats: {'kurnazlik': 4},
          outcomeText: 'Emir bunu anladığında gülümsedi. "İkili dil. İlginç." Artık onun en değerli adamlarından birisin.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 2 — VELİAHT SAVAŞI (Lord ölünce tetiklenir)
    // =========================================================================

    GameEvent(
      id: 'p2_veliaht_ugur',
      title: 'Kızıl Taht Kavgası',
      triggerAge: 35,
      baseAge: 35,
      phaseOnly: GamePhase.phase2,
      priority: 85,
      forbiddenChosenLord: LordFaction.kizilSafakUgur,
      requiresDeadLords: [LordFaction.kizilSafakUgur],
      questionVariations: [
        'Kızıl Şafak Uğur öldü. Doğu Bozkırları sahipsiz. İki oğlu var: büyük oğul Sancak — meşru ama tecrübesiz. Küçük oğul Alev — kurnaz, güçlü ama tartışmalı anne soyundan. Lordlar seçim bekliyor.',
        'Uğur\'un tahtı boş. Elçiler senden destek bekliyor. Büyük oğul geleneği, küçük oğul gücü temsil ediyor. Kim daha iyi bir müttefik olur?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Büyük oğul Sancak\'ı destekle — meşruiyet ve düzen',
            'Geleneksel hattı destekle',
          ],
          statEffects: {'onur': 2, 'sadakat': 1},
          statLabel: 'Meşru Varis',
          setsFlag: 'ittifak_veliaht_a',
          outcomeText: 'Sancak tahta çıktı. Sana minnet duydu. Ama henüz genç — ve kıtada bunu fırsat görenler var.',
        ),
        Choice(
          textVariations: [
            'Küçük oğul Alev\'i destekle — güç pratikte taçlanır',
            'Güçlü olan kazanmayı hak eder',
          ],
          statEffects: {'kurnazlik': 2, 'hirs': 1},
          statLabel: 'Güçlü Varis',
          setsFlag: 'ittifak_veliaht_b',
          tensionEffect: 15,
          outcomeText: 'Alev tahta çıktı. Sana özel ittifak teklif etti. Meşru oğul şimdi düşman. Tehlikeli ama güçlü taraf seçildi.',
        ),
        Choice(
          textVariations: [
            'Kimseyi destekleme — bu kavgadan uzak dur',
            'Başkasının taht davası senin işin değil',
          ],
          statEffects: {},
          statLabel: 'Tarafsız',
          outcomeText: 'Hangi oğul kazandıysa, senin desteğin yoktu. Borçlu değil, düşman da değil. Ama fırsat penceresi kapandı.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_veliaht_ahmet',
      title: 'İpek Taht Kavgası',
      triggerAge: 37,
      baseAge: 37,
      phaseOnly: GamePhase.phase2,
      priority: 85,
      forbiddenChosenLord: LordFaction.gonulcelenAhmet,
      requiresDeadLords: [LordFaction.gonulcelenAhmet],
      questionVariations: [
        'Gönülçelen Ahmet öldü. Batı Limanları sahipsiz. İki mirasçı: kızı İnci — diplomat, zeki, babası gibi. Yeğeni Safran — kaba ama güçlü ordunun arkasında. Kim kazanır?',
        'Ahmet\'in vefatı kıtada denge değiştirdi. Mirasçılar arasındaki rekabette taraf seçmen gerekiyor — ya da seçmemek de bir seçim.',
      ],
      choices: [
        Choice(
          textVariations: [
            'İnci\'yi destekle — babasının yolundan gidiyor',
            'Diplomasiyi taçlandır',
          ],
          statEffects: {'politik': 2, 'ikna': 1},
          statLabel: 'Diplomat Varis',
          setsFlag: 'ittifak_veliaht_a',
          prestigeEffect: 15,
          outcomeText: 'İnci tahta çıktı. Babası gibi konuşuyor ama gözlerinde daha keskin bir ışık var. Bu ittifak değer taşıyor.',
        ),
        Choice(
          textVariations: [
            'Safran\'ı destekle — ordusu var, gücü gerçek',
            'Zor dönemde güçlü taraf kazanır',
          ],
          statEffects: {'liderlik': 1, 'hirs': 1},
          statLabel: 'Güçlü Varis',
          setsFlag: 'ittifak_veliaht_b',
          tensionEffect: 10,
          outcomeText: 'Safran kaba ama minnettar. Seni danışmanı saydı. İnci cephesi sana düşman oldu. Dengelerin değişti.',
        ),
        Choice(
          textVariations: [
            'Arabuluculuk teklif et — ikisini masaya oturtur',
            'Kavgayı önle, ortak kazanım sun',
          ],
          statEffects: {'politik': 2, 'liderlik': 1},
          statLabel: 'Arabulucu',
          reqStats: {'ikna': 3},
          prestigeEffect: 20,
          outcomeText: 'İkisi masaya oturdu. Anlaşma olmadı ama kavga ertelendi. Batı Limanları\'nda söz sahibi oldun.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_veliaht_mehmet',
      title: 'Kaosun Mirası',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      priority: 85,
      forbiddenChosenLord: LordFaction.deliMehmet,
      requiresDeadLords: [LordFaction.deliMehmet],
      questionVariations: [
        'Deli Mehmet öldü — savaşta, tabii ki. Düz Ovalar sahipsiz. Mirasçı belirsiz; Mehmet hiç resmi varis atamamıştı. Şimdi en güçlü komutan taht iddiasında. Ve o senden destek istiyor.',
        'Mehmet\'in ölümü kıtada farklı yankılandı. Düz Ovalar\'da güç boşluğu var. Kendini varis ilan eden komutan sana mesaj gönderdi: "Seninle olmak istiyorum."',
      ],
      choices: [
        Choice(
          textVariations: [
            'Komutanı destekle — güç boşluğunu doldur',
            'Bölgenin istikrarı için hızlı seç',
          ],
          statEffects: {'liderlik': 2, 'hirs': 1},
          statLabel: 'Destekçi',
          setsFlag: 'ittifak_veliaht_b',
          outcomeText: 'Komutan güçlendi, sana borçlu. Ama Mehmet\'in ruhu bu ovaları besledi — yeni lord asla onun karisması olmaacak.',
        ),
        Choice(
          textVariations: [
            'Mehmet\'in çocuğunu ara — gerçek varis için',
            'Meşruiyeti sağla: soya bak',
          ],
          statEffects: {'onur': 2, 'sadakat': 1},
          statLabel: 'Meşru Yol',
          reqStats: {'politik': 3},
          setsFlag: 'ittifak_veliaht_a',
          outcomeText: 'Mehmet\'in Düz Ovalar\'da bir çocuğu varmış. Buldun. Küçük, ama Mehmet\'in ateşiyle büyüyor. Gerçek varis belki de bu.',
        ),
        Choice(
          textVariations: [
            'Bu toprakları lorduya öner — fırsat an',
            'Güç boşluğu var, {lord_name} doldurabilir',
          ],
          statEffects: {'sadakat': 2, 'hirs': 2},
          statLabel: 'Lorduyla Fırsat',
          tensionEffect: 15,
          outcomeText: '{lord_name} bu fırsatı gördü. Harekete geçti. Sen kapıyı açtın — sonuç ne olur, ileride belli.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 2 — İTTİFAK KURULMASI (ZİNCİR 18)
    // =========================================================================

    GameEvent(
      id: 'p2_ittifak_baslangic',
      title: 'Büyük Anlaşma',
      triggerAge: 36,
      baseAge: 36,
      phaseOnly: GamePhase.phase2,
      priority: 60,
      questionVariations: [
        '{lord_name} seni çağırdı: "Komşu lordla ittifak kuracağız. Ama onun ne isteyeceğini önceden bilmek lazım. Sen araştır, ben konuşayım." Nasıl hazırlanıyorsun?',
        'Büyük bir ittifak fırsatı var. Ama karşı tarafın koşullarını bilmeden masaya oturursanız zayıf görünürsünüz. {lord_name} senden ön araştırma istiyor.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Casuslarla karşı lordun önceliklerini öğren',
            'İstihbarat topla, zayıf noktayı bul',
          ],
          statEffects: {'kurnazlik': 2, 'politik': 1},
          statLabel: 'İstihbarat',
          reqStats: {'kurnazlik': 4},
          setsFlag: 'chain_ittifak_kurulmasi',
          setsFlag2: 'ittifak_istihbarat_var',
          outcomeText: 'Raporlar geldi. Karşı lord toprak değil ticaret güvencesi istiyor. Bu bilgi masada güç.',
        ),
        Choice(
          textVariations: [
            'Doğrudan git, açık konuş — dürüst müzakere',
            'İstihbarat değil samimilik işe yarar',
          ],
          statEffects: {'onur': 2, 'liderlik': 1},
          statLabel: 'Dürüst',
          setsFlag: 'chain_ittifak_kurulmasi',
          setsFlag2: 'ittifak_muzakere_hazir',
          outcomeText: 'Hazırsın. Bilgin sınırlı ama tavrın güçlü. Masada ne çıkacak bilmiyorsun.',
        ),
        Choice(
          textVariations: [
            'Kendi çıkarını pakete kat — win-win teklif hazırla',
            'Ticaret yolu garantisi karşılığında ittifak öner',
          ],
          statEffects: {'kurnazlik': 1, 'hirs': 2},
          statLabel: 'Çıkar Dengesi',
          reqStats: {'politik': 4},
          goldEffect: -200,
          setsFlag: 'chain_ittifak_kurulmasi',
          setsFlag2: 'ittifak_muzakere_hazir',
          outcomeText: 'Teklifi hazırladın. Hem lordun hem senin çıkarın içinde. Masaya güçlü gidiyorsun.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_ittifak_muzakere',
      title: 'Müzakere Masası',
      triggerAge: 37,
      baseAge: 37,
      phaseOnly: GamePhase.phase2,
      priority: 60,
      requiresFlag: 'ittifak_muzakere_hazir',
      chainGroup: 'ittifak_kurulmasi',
      questionVariations: [
        'Karşı lord masaya oturdu. İlk sözleri ağır: "Topraklar için garantiniz ne?" Arkasında güçlü bir ordu var. Nasıl yürüteceksin müzakereyi?',
        'Müzakere başladı. İki lord, iki çıkar. Arada sen. Denge kurmak ya da birinin gücünü öne çıkarmak — bu an senin.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Ortak düşmanı ortaya koy — birleşmenin nedeni net olsun',
            'Tehdit üzerinden ittifakı pekiştir',
          ],
          statEffects: {'liderlik': 2, 'politik': 1},
          statLabel: 'Ortak Düşman',
          clearsFlag: 'chain_ittifak_kurulmasi',
          setsFlag: 'ittifak_aktif',
          prestigeEffect: 20,
          outcomeText: 'Ortak düşmanı masaya koydun. İki lord sustu, sonra el sıkıştı. İttifak kuruldu. Sen bunun mimarısın.',
        ),
        Choice(
          textVariations: [
            'Karşılıklı ticaret güvencesi sun — ekonomik ittifak',
            'Kılıç yerine altın bağlasın',
          ],
          statEffects: {'kurnazlik': 2, 'politik': 2},
          statLabel: 'Ekonomik Bağ',
          goldEffect: 500,
          clearsFlag: 'chain_ittifak_kurulmasi',
          setsFlag: 'ittifak_aktif',
          outcomeText: 'Ticaret güvencesi imzalandı. Siyasi ittifak değil ama ekonomik bağ güçlü — ve daha kalıcı.',
        ),
        Choice(
          textVariations: [
            'Müzakereyi çıkmazdan çıkarma başarısız — ara ver',
            'Bugün olmadı, yarın tekrar dene',
          ],
          statEffects: {},
          statLabel: 'Erteleme',
          clearsFlag: 'chain_ittifak_kurulmasi',
          tensionEffect: 5,
          outcomeText: 'Anlaşma sağlanamadı. {lord_name} hayal kırıklığıyla ayrıldı. Fırsat penceresi kapanmadı ama daralıyor.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_ittifak_muzakere_ist',
      title: 'Koz Masası',
      triggerAge: 37,
      baseAge: 37,
      phaseOnly: GamePhase.phase2,
      priority: 60,
      requiresFlag: 'ittifak_istihbarat_var',
      chainGroup: 'ittifak_kurulmasi',
      questionVariations: [
        'Karşı lord masaya oturdu. Sen onun önceliklerini biliyorsun — toprak değil ticaret yolu güvencesi istiyordu. Bu bilgiyi nasıl kullanacaksın?',
        'İstihbarat elinde. Karşı lord zayıf noktasını bilmiyor. Doğrudan vurmak mı, yoksa yavaşça yönlendirmek mi?',
      ],
      choices: [
        Choice(
          textVariations: [
            'İstihbaratla tam hedef: ticaret yolunu ver, karşılığını al',
            'Zayıf noktayı bil, teklifi kusursuz sun',
          ],
          statEffects: {'kurnazlik': 3, 'politik': 2},
          statLabel: 'Mükemmel Teklif',
          clearsFlag: 'chain_ittifak_kurulmasi',
          setsFlag: 'ittifak_aktif',
          prestigeEffect: 30,
          goldEffect: 800,
          outcomeText: 'Lord şaşırdı — tam istediği teklifti. Hemen kabul etti. {lord_name} sana döndü: "Bu nasıl oldu?" Gülümseyip geçtin.',
        ),
        Choice(
          textVariations: [
            'Bilgiyi saklı tut, genel müzakere sürdür',
            'Kozu şimdi değil, kritik anda kullan',
          ],
          statEffects: {'politik': 2},
          statLabel: 'Temkinli',
          clearsFlag: 'chain_ittifak_kurulmasi',
          setsFlag: 'ittifak_aktif',
          setsFlag2: 'gizli_koz_1',
          outcomeText: 'İttifak kuruldu. Bilgiyi harcamadın. Bir gün daha değerli olabilir.',
        ),
        Choice(
          textVariations: [
            'Hem lordu hem karşı tarafı memnun edecek orta yol',
            'Kazan-kazan senaryosu oluştur',
          ],
          statEffects: {'ikna': 2, 'liderlik': 1},
          statLabel: 'Diplomatik',
          clearsFlag: 'chain_ittifak_kurulmasi',
          setsFlag: 'ittifak_aktif',
          prestigeEffect: 15,
          outcomeText: 'Her iki taraf kazandı. Sen ortada kaldın. Ama ittifak kuruldu ve hem {lord_name} hem karşı lord sana borçlu.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 2 — KRAL KATİLİ PLANI (ZİNCİR 20)
    // =========================================================================

    GameEvent(
      id: 'p2_kral_katili_plani',
      title: 'Karanlık Düşünce',
      triggerAge: 38,
      baseAge: 38,
      phaseOnly: GamePhase.phase2,
      priority: 15,
      minPrestige: 60,
      questionVariations: [
        'Danışman gece yarısı geldi. Fısıldadı: "{lord_name} sizi yetersiz buluyor. Ama halk sizi seviyor. Bunu değerlendirmek... istemez misiniz?" Kapıyı kapattı.',
        'Saray koridorunda yalnızsın. Düşünce aklına geldi — zorla değil. Kendiliğinden. "Eğer ben lorda değil, lord bana bağlı olsaydı..." Tehlikeli bir kapı aralandı.',
      ],
      choices: [
        Choice(
          textVariations: [
            '"Saçmalık, sadakatim kayalık gibi" — düşünceyi reddet',
            'Bu yolun sonu idam',
          ],
          statEffects: {'onur': 2, 'sadakat': 2},
          statLabel: 'Sadık',
          outcomeText: 'Düşünceyi kapının dışında bıraktın. Danışman hüsrana uğramış yürüdü. Ama o düşünce bir kez aklına girdi.',
        ),
        Choice(
          textVariations: [
            '"Düşünebilirim" — kulağını ver',
            'Sadece dinle, kabul değil',
          ],
          statEffects: {'hirs': 2},
          statLabel: 'Düşünceli',
          tensionEffect: 10,
          setsFlag: 'chain_kral_katili_plani',
          setsFlag2: 'taht_dusuncesi_basladi',
          outcomeText: 'Danışman konuştu. Uzun, ayrıntılı. Ayrılırken "Zaman alır ama yolu var" dedi. Sen düşünüyorsun.',
        ),
        Choice(
          textVariations: [
            '"Kim söylüyor bunu?" — danışmanı tes et',
            'Bu bir tuzak olabilir',
          ],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Test',
          reqStats: {'kurnazlik': 5},
          outcomeText: 'Danışman titredi. Gerçekten sadık birinin tavsiyesiydi. Ya da test ediliyordun. İkisi de mümkün.',
        ),
      ],
    ),

    GameEvent(
      id: 'p2_kral_katili_yontem',
      title: 'Yöntemin Seçimi',
      triggerAge: 39,
      baseAge: 39,
      phaseOnly: GamePhase.phase2,
      priority: 15,
      requiresFlag: 'taht_dusuncesi_basladi',
      chainGroup: 'kral_katili_plani',
      questionVariations: [
        'Karar verdin: {lord_name} tahttan inecek. Soru bu değil artık. Soru nasıl yapacaksın. Acele karar hata getirir — yöntemi seç.',
        'Planı çevrendekilerle konuşmaya başladın. Üç yol var. Hepsi tehlikeli, ama biri diğerlerinden az riskli.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Zehir — şölende, kadehte, fark edilmez',
            'Kirli ama en güvenli yol',
          ],
          statEffects: {'kurnazlik': 3, 'zalimlik': 2},
          statLabel: 'Zehir Yolu',
          reqStats: {'kurnazlik': 5},
          successChance: 0.55,
          clearsFlag: 'chain_kral_katili_plani',
          setsFlag: 'lord_zehirlendi_gizli',
          outcomeText: 'Şölende kadeh geçti. {lord_name} geceyi ağır geçirdi — sabah odası boştu. Hekim sessizce kapıyı örttü. Kimse sormadı. Kimse sormayacak.',
          failOutcomeText: '{lord_name} hastalandı ama demir gibi ayağa kalktı. Hekim "Zehir izi var" dedi yüksek sesle. Saray dondu. Herkes birbirine baktı — ve birkaçı sana. Plan çöktü. Gerilim tırmanıyor, soru sadece ne zaman.',
          failSetsFlag: 'zehir_fark_edildi',
        ),
        Choice(
          textVariations: [
            'Savaşta kaza — güvendiğin komutanla senaryo yaz',
            'Savaş meydanında kaza her zaman olur',
          ],
          statEffects: {'kurnazlik': 2, 'zalimlik': 3},
          statLabel: 'Kaza Planı',
          reqStats: {'liderlik': 4},
          successChance: 0.5,
          clearsFlag: 'chain_kral_katili_plani',
          setsFlag: 'lord_savas_kaza',
          outcomeText: 'Savaşta {lord_name} "kaza eseri" düştü. Komutan gözyaşlarıyla anlattı hikayeyi — o kadar inandırıcıydı ki kendin de az kalsın inanıyordun.',
          failOutcomeText: 'Komutan okları göndermedi. Titredi, geri çekildi. {lord_name} sağ döndü — ve savaştan sonra seni çağırdı. "İyi savaştın" dedi. Gözleri ayrı bir şey söylüyordu. Komutan bu geceyi atlatamazsa konuşur. Konuşursa biter.',
          failSetsFlag: 'kaza_plani_bozuldu',
        ),
        Choice(
          textVariations: [
            'Yasal yol — Divan\'da suçla, tahttan indir',
            'Kılıç değil hukuk, ama uzun yol',
          ],
          statEffects: {'politik': 3, 'liderlik': 2},
          statLabel: 'Yasal Yol',
          reqStats: {'liderlik': 4},
          clearsFlag: 'chain_kral_katili_plani',
          setsFlag: 'divanda_suclama',
          outcomeText: 'Divan çağrıldı. Suçlamalar sıralandı. {lord_name} savundu. Karar belirsiz — ama yarın her şey değişebilir.',
        ),
      ],
    ),

    // KRAL KATİLİ — ZEHİR FARK EDİLDİ FOLLOW-UP
    GameEvent(
      id: 'p2_kral_katili_zehir_kriz',
      title: 'Zehir Şüphesi',
      triggerAge: 40,
      baseAge: 40,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'zehir_fark_edildi',
      excludesFlag: 'zehir_krizi_kapandi',
      priority: 450,
      questionVariations: [
        'Hekim raporunu {lord_name}\'e sundu. Saray müfettişleri kapılara yayıldı. Sorgulama başladı — herkes şüpheli, ama bakışlar sana daha uzun takılıyor. Nasıl savunacaksın kendini?',
        '{lord_name} seni özel odasına çağırdı. "Şarabımda zehir vardı" dedi sakin ama donuk bir sesle. "Bunu kim yaptı?" Gözleri sende. Cevabın ne?',
      ],
      choices: [
        Choice(
          textVariations: ['"Ben değilim" — tamamen inkâr, üstüne bas'],
          statEffects: {},
          statLabel: 'İnkâr',
          reqStats: {'kurnazlik': 5},
          successChance: 0.60,
          tensionEffect: -15,
          setsFlag: 'zehir_krizi_kapandi',
          outcomeText: 'Sakin durdun. Ses titremedi. {lord_name} uzun baktı. "Tamam" dedi — ama o göz teması hâlâ içinde.',
          failOutcomeText: 'Titremedin ama gözlerin titredi. {lord_name} fark etti. "Seninle bitmedi bu iş" dedi dönerken.',
          failSetsFlag: 'lord_seninle_bitmedi',
        ),
        Choice(
          textVariations: ['Başka birisini işaret et — şüpheyi kaydır'],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Yönlendir',
          reqStats: {'kurnazlik': 4},
          successChance: 0.50,
          tensionEffect: 10,
          setsFlag: 'zehir_krizi_kapandi',
          outcomeText: 'Parmağın döndü. Şüphe kaydı. Seçtiğin kişinin kaderi ne oldu — bunu bilmemek daha iyi.',
          failOutcomeText: 'Hedef çok güçlüydü — savundu kendini. Şüphe sana döndü. Artık açıkta kaldın.',
          failSetsFlag: 'lord_seninle_bitmedi',
        ),
        Choice(
          textVariations: ['Bir hediye sun, sadakatini göster — satın al affını'],
          statEffects: {},
          statLabel: 'Rüşvet/Vefa',
          goldEffect: -500,
          tensionEffect: -20,
          setsFlag: 'zehir_krizi_kapandi',
          outcomeText: 'Para ve sadakat gösterisi işe yaradı. {lord_name} şimdilik baktı geçti. Ama bedel ağırdı.',
        ),
      ],
    ),

    // KRAL KATİLİ — KAZA PLANI BOZULDU FOLLOW-UP
    GameEvent(
      id: 'p2_kral_katili_kaza_kriz',
      title: 'Komutan Konuşuyor',
      triggerAge: 40,
      baseAge: 40,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'kaza_plani_bozuldu',
      excludesFlag: 'kaza_krizi_kapandi',
      priority: 445,
      questionVariations: [
        'Komutan içki içince konuşuyor. Bugün yanlış kulağa söyledi — {lord_name}\'in muhbirine. Saat meselesi artık. Komutanı susturacak mısın, yoksa başka yol mu var?',
        'Mektup geldi: "Komutan tutuklandı. Sorgu başladı. İsim vereceği söyleniyor." Bu andan itibaren her adım sayılıyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Komutanı "kaza" ile yok et — ipuçlarını kopar'],
          statEffects: {'acimasizlik': 3, 'zalimlik': 2},
          statLabel: 'Sil Süpür',
          tensionEffect: 20,
          setsFlag: 'kaza_krizi_kapandi',
          outcomeText: 'Komutan bir daha konuşmadı. Dosya kapandı. Ama yaptığın her şey seni biraz daha derinlere çekiyor.',
        ),
        Choice(
          textVariations: ['Komutanı kaçır — sessizce uzaklaştır'],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Kaçış',
          reqStats: {'kurnazlik': 4},
          goldEffect: -300,
          tensionEffect: 5,
          setsFlag: 'kaza_krizi_kapandi',
          outcomeText: 'Komutan uzak bir şehre yerleşti. İsim vermedi. Şimdilik. Ne kadar sakin kalır — bilinmez.',
        ),
        Choice(
          textVariations: ['"Hepsini kabul ediyorum, ama lorduma anlatıyorum ben" — öne geç'],
          statEffects: {'onur': -1, 'sadakat': -2},
          statLabel: 'Teslim Ol',
          tensionEffect: -10,
          prestigeEffect: -30,
          setsFlag: 'kaza_krizi_kapandi',
          setsFlag2: 'taht_plani_ifsa',
          outcomeText: '{lord_name}\'e anlattın. Öfkesi donuk geldi. "Git" dedi. Şimdilik hayattasın — ama hizmetin bitti sayılır.',
        ),
      ],
    ),

    // =========================================================================
    // YENİ: KRAL KATİLİ — ZEHİR BAŞARISI SONU
    GameEvent(
      id: 'p2_kral_katili_zehir_sonu',
      title: 'Boş Taht',
      triggerAge: 40,
      baseAge: 40,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'lord_zehirlendi_gizli',
      excludesFlag: 'kral_katili_sonu_bitti',
      priority: 500,
      questionVariations: [
        '{lord_name} sabah vakti öldü. Saray "kalp durması" dedi. Sen biliyorsun. Herkes yas tutuyor — sen de tutuyorsun, içten değil ama görünürde. Şimdi boşluğu doldurmak için hareket vakti.',
        'Cenaze töreninde {lord_name}\'in tabutu omuzlandı. Herkes ağlıyor gibi görünüyordu. Sen sadece düşünüyordun: Bu güç boşluğu kimin? Hızlı davranan alır. Ve sen hazırsın.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Divana gir, lordun güvenilir adamı olarak yetkiyi öner al',
            'Cenaze öncesi divan toplantısı çağır — geçici otorite talep et',
          ],
          statEffects: {'liderlik': 3, 'politik': 2},
          statLabel: 'Otorite Ele Geçir',
          prestigeEffect: 50,
          goldEffect: 3000,
          tensionEffect: 25,
          setsFlag: 'kral_katili_sonu_bitti',
          setsFlag2: 'kral_katili_iktidarda',
          outcomeText: 'Divan salonuna girdiğinde omuzların geniş, sesin sakin. "Bir geçiş dönemi lazım. Ben buradayım." Kimse itiraz edemedi. Lordun koltuğu boş — ama senin gölgen onu örtüyor.',
        ),
        Choice(
          textVariations: [
            'Yeni lord adayını sen belirle — kuklayı seç',
            'Güvenilir bir aptalı tahta çıkar, gerçek güç sende kalsın',
          ],
          statEffects: {'kurnazlik': 4, 'zalimlik': 2},
          statLabel: 'Gölge Güç',
          prestigeEffect: 20,
          goldEffect: 5000,
          tensionEffect: 15,
          setsFlag: 'kral_katili_sonu_bitti',
          setsFlag2: 'kral_katili_golgede',
          outcomeText: 'Genç, deneyimsiz bir soylu isim belirlendi. Herkes onu kutladı. Sen arka odada gülümsüyordun — iplikler hâlâ senin elinde.',
        ),
        Choice(
          textVariations: [
            'Hiçbir şey yapma — izle, bekle, fırsatı koru',
            'Kalabalıkta kaybol — kimse seni şüphelenemesin',
          ],
          statEffects: {'dayaniklilik': 1, 'kurnazlik': 1},
          statLabel: 'Sessiz Kal',
          prestigeEffect: -10,
          tensionEffect: -10,
          setsFlag: 'kral_katili_sonu_bitti',
          outcomeText: 'Yas döneminde görünmez oldun. Doğru karar mıydı? Belki. Boşluk başkaları tarafından dolduruldu — ama senin elindeki sır hâlâ bir güç kaynağı.',
        ),
      ],
    ),

    // YENİ: KRAL KATİLİ — DİVAN SUÇLAMASI SONU
    GameEvent(
      id: 'p2_kral_katili_divan_sonu',
      title: 'Divan Kararı',
      triggerAge: 40,
      baseAge: 40,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'divanda_suclama',
      excludesFlag: 'kral_katili_sonu_bitti',
      priority: 500,
      questionVariations: [
        'Divan üç gün boyunca toplandı. Suçlamalar sıralandı, savunmalar yapıldı. Dördüncü gün sabahı karar açıklandı: "{lord_name} görevden uzaklaştırıldı." Taht boş. Ve sen ortadasın.',
        'Divanda hesap soruldu. {lord_name} suçlamaların ağırlığı altında çöktü — istifa etti, yoksa iktidarını kaybetti. Ama asıl mesele şimdi: yerine kim geçecek?',
      ],
      choices: [
        Choice(
          textVariations: [
            '"Bu geçiş sürecinde divana liderlik ederim" — öne çık',
            'Divan başkanlığına talip ol',
          ],
          statEffects: {'liderlik': 3, 'politik': 3},
          statLabel: 'Divan Lideri',
          prestigeEffect: 60,
          goldEffect: 2000,
          tensionEffect: 30,
          setsFlag: 'kral_katili_sonu_bitti',
          setsFlag2: 'kral_katili_iktidarda',
          outcomeText: '"Bu kriz döneminde güçlü eller lazım" dedin. Divan onayladı — çünkü sen zaten oradaydın, hazırdın ve ikna ediciydin. Tahtı değil, tahtın arkasındaki gücü aldın.',
        ),
        Choice(
          textVariations: [
            'Yeni lord seçimini yönlendir, tarafsız arabulucu rolü oyna',
            'Krize çözüm sun, güvenilir adam ol',
          ],
          statEffects: {'politik': 2, 'ikna': 3},
          statLabel: 'Arabulucu',
          prestigeEffect: 35,
          goldEffect: 3500,
          tensionEffect: 10,
          setsFlag: 'kral_katili_sonu_bitti',
          outcomeText: 'Tarafsız göründün ama sonucu sen belirledin. Yeni lord seçildi — senin önerdiğin. Herkes sana minnettar. Kimse ne kadar çok şey borçlu olduğunu hesaplamıyor henüz.',
        ),
        Choice(
          textVariations: [
            'Kargaşadan kaç — uzak bir kalede sakın',
            'Bu yangından uzak dur, köze değme',
          ],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Kaç',
          goldEffect: 1000,
          tensionEffect: -20,
          prestigeEffect: -20,
          setsFlag: 'kral_katili_sonu_bitti',
          outcomeText: 'Şehri terk ettin. Uzaktan şöleni izledin. Güvenli — ama fırsatı kaçırdın. Bir daha böyle bir boşluk açılmayabilir.',
        ),
      ],
    ),

    // YENİ: KAÇAN PRENS GERİ DÖNDÜ
    GameEvent(
      id: 'p2_kacak_prens_donusu',
      title: 'Sürgünden Gelen',
      triggerAge: 40,
      baseAge: 40,
      phaseOnly: GamePhase.phase2,
      requiresFlag: 'prens_kacti',
      excludesFlag: 'prens_meselesi_kapandi',
      priority: 350,
      questionVariations: [
        'Kaçırdığın prens iki yıl sessiz kaldı. Bugün elçi geldi — "Prens sınırda, iki yüz paralı askerle. Ya tahtı ya savaş." Gözlerinde vahşi bir azim var.',
        'Saray kapısında bir adam duruyordu. Kirli ama dik. Tanıdın — prens. Yanında az sayıda ama sert gözlü asker. "Bana yaptığın şeyi hatırlıyorum" dedi. "Ama aynı zamanda kurtardığını da."',
      ],
      choices: [
        Choice(
          textVariations: [
            'Onu destekle — eski borç ödensin, taht ona',
            'Naipliğini bitir, prensi tahta çıkar',
          ],
          statEffects: {'onur': 3, 'sadakat': 2},
          statLabel: 'Onurlu Dönüş',
          prestigeEffect: 40,
          tensionEffect: -20,
          setsFlag: 'prens_meselesi_kapandi',
          setsFlag2: 'prens_tahta_cikti',
          outcomeText: 'Törende onun yanında durdun. Taç giydiğinde sana döndü: "Sen olmasan bu taht yoktu." Lordlar bunu gördü. İsmini duymayanlar kalmadı.',
        ),
        Choice(
          textVariations: [
            'Reddet — taht boş değil, sen varsın',
            '"Bu taht için paralı asker yetmez"',
          ],
          statEffects: {'hirs': 3, 'liderlik': 2},
          statLabel: 'Karşı Dur',
          tensionEffect: 40,
          prestigeEffect: -15,
          setsFlag: 'prens_meselesi_kapandi',
          setsFlag2: 'prens_reddedildi',
          outcomeText: 'Prens iki gün bekledi. Geri döndü. Daha kötüsü: gitmedi. Sınırda kamp kurdu. Bu topraklar ikiye bölündü — sen mi kazanırsın, o mu?',
        ),
        Choice(
          textVariations: [
            'Gizlice müzakere et — paylaşım teklif et',
            '"İki taraf da kazanabilir" — masaya otur',
          ],
          statEffects: {'kurnazlik': 3, 'ikna': 2},
          statLabel: 'Gizli Anlaşma',
          goldEffect: -1500,
          tensionEffect: 10,
          setsFlag: 'prens_meselesi_kapandi',
          outcomeText: 'Gece karanlığında buluştunuz. Şartlar yazıldı — mühürlendi. Prens "nominal" bir unvan aldı. Sen gerçek gücü korudun. İkisi de sessiz kalmayı seçti.',
        ),
      ],
    ),

    // YENİ: NAİP GİZLİ DEVAM — GÖLGE YÖNETİM
    GameEvent(
      id: 'p2_gizli_naip_golgesi',
      title: 'Gölgenin Tahtı',
      triggerAge: 41,
      baseAge: 41,
      requiresFlag: 'naip_gizli_devam',
      excludesFlag: 'gizli_naip_kapandi',
      priority: 300,
      questionVariations: [
        'Prens tahtta, sen koridorda. Divan kararları senin ağzından çıkıyor, onun imzasıyla ilan ediliyor. Aylardır böyle. Ama bir danışman fark etti — gözleri çok keskin. Ne yapacaksın?',
        'Gölge naiplik kusursuz işliyor. Halk prensi seviyor, ama saraydaki gerçeği herkes biliyor: kararlar odanından çıkıyor. Bu denge ne kadar sürer?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Fark eden danışmanı sustur — kalıcı olarak',
            'Tehlikeyi bertaraf et',
          ],
          statEffects: {'zalimlik': 3, 'kurnazlik': 2},
          statLabel: 'Susturmak',
          tensionEffect: 15,
          setsFlag: 'gizli_naip_kapandi',
          setsFlag2: 'danisman_susturuldu',
          outcomeText: 'Danışman bir hafta sonra ata binerken düştü. "Kaza" dediler. Gölge yönetim devam etti — ama kalbinde bir ağırlık vardı. Kaçıncısıydı bu?',
        ),
        Choice(
          textVariations: [
            'Danışmanı satın al — sırrı paylaş, onu ortak yap',
            'Tehlikeyi dosta çevir',
          ],
          statEffects: {'kurnazlik': 3, 'politik': 2},
          statLabel: 'Ortak Et',
          goldEffect: -2000,
          tensionEffect: 5,
          setsFlag: 'gizli_naip_kapandi',
          setsFlag2: 'gizli_ag_genisledi',
          outcomeText: 'Danışman dinledi. Sessizce güldü. "Ben de zaten biliyordum" dedi. Gölge ağ büyüdü — artık bir ortağın var. Bu güç mü yoksa zayıflık mı, zamanla anlayacaksın.',
        ),
        Choice(
          textVariations: [
            'Gölgeden çık — açık liderliği üstlen',
            'Maskeni düşür, gerçek gücünü ilan et',
          ],
          statEffects: {'liderlik': 4, 'hirs': 2},
          statLabel: 'Gün Yüzüne Çık',
          prestigeEffect: 30,
          tensionEffect: 35,
          setsFlag: 'gizli_naip_kapandi',
          setsFlag2: 'naip_aciga_cikti',
          outcomeText: 'Divan salonuna girdin — bu sefer prens koltuğunun yanında değil, karşısında. "Bu toprakları ben yönetiyorum" dedin. Sessizlik. Sonra bir alkış. Prens solgunlaştı. Savaş başlamıştı.',
        ),
      ],
    ),

    // =========================================================================
  ];
}