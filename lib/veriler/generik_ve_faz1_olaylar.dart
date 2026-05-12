import '../modeller/olay.dart';
import '../modeller/secim.dart';
import '../modeller/oyun_bayraklari.dart';


List<GameEvent> buildGenericVeFaz1Events() {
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
      priority: 1,
      questionVariations: [
        'Sınır boylarında gün sayıyorsunuz. Atlar yorgun, askerler bıkkın. Haftalardır tek bir düşman kılıcı görmeden çamurlu patikalarda yürüyorsunuz. Ufukta yalnızca gri bulutlar var.\n\nBirliğin gözleri sana dönmüş. Bir karar gerekiyor — bu sıkıntıyı nasıl yöneteceksin?',
        'Çamurlu bir sabah. Devriyenin on üçüncü haftası. Askerlerden biri "Ne kadar daha?" diye homurdandı. Sessizlik bu soruyu yanıtsız bıraktı.\n\nSınırda herhangi bir tehdit yok. Ama hareketsizlik kendi tehlikesini taşıyor — moralsiz bir ordu ağır bedellerle öğretir dersini.',
      ],
      choices: [
        Choice(
          textVariations: ['Askerleri zorla yürüt — disiplin her şeyden önce gelir'],
          statEffects: {'liderlik': 1},
          statLabel: 'Liderlik',
          tensionEffect: 8,
          outcomeText: 'Gıkını çıkarmaları yasak. Teker teker yürüdüler. Disiplin sağlandı ama gözlerindeki kıpırtıyı gördün — hayır değil, korku. İkisi farklı şeydir.',
        ),
        Choice(
          textVariations: ['Mola ver, askerlerle ateş başında otur'],
          statEffects: {},
          statLabel: 'Moral',
          tensionEffect: -8,
          prestigeEffect: 5,
          outcomeText: 'Şarap fıçısı açıldı. Eski savaş hikâyeleri anlatıldı, kahkahalar yükseldi. Sabah herkesi dinlenmiş, gözleri parlak buldum. Bir komutan bazen savaşmaz, bazen yalnızca insan kalır.',
        ),
        Choice(
          textVariations: ['Yakın köylerden karşılığını öderek erzak satın al'],
          statEffects: {},
          statLabel: 'Erzak',
          goldEffect: -80,
          tensionEffect: -5,
          outcomeText: 'Köylüler memnuniyetle sattı, askerler doydu. Altın harcandı ama birlik sağlam kaldı.',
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
        'Saraydaki bir uşak kulağına fısıldadı: "Efendim, soylular arasında adınız geçiyor. İyi şekilde değil." Araştırdın — iki alt rütbeli lord, geçmiş kararlarını çarpıtarak kuyunu kazıyor.\n\nBu itibar savaşı sinsi bir biçimde ilerliyor. Açıkça suçlanmıyorsun, yalnızca yavaşça lekeleniyorsun. Ne yaparsın?',
        'Bir ziyafette sohbet ortasında fark ettin — seninle konuşan bazı yüzler soğumuş. Biri "Şövalye... evet, tabii" dedi, ama sesi içi boş çıktı.\n\nSarayda üçüncü bir taraf seni sessizce karalıyor. Adın çamura bulanmadan önce hamle yapman gerekiyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Kulak asma, işine bak — dedikodu kendiliğinden solar'],
          statEffects: {},
          statLabel: 'Umursamazlık',
          prestigeEffect: -15,
          tensionEffect: 5,
          outcomeText: 'Hata yaptın. Kendi haline bırakılan ateş söner, ama saraydaki dedikodu büyür. Üç ay sonra adın bazı kapılarda duyulmaz oldu.',
        ),
        Choice(
          textVariations: ['Dedikoduyu yayanları bul, altınla ağızlarını kapat'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Rüşvet',
          goldEffect: -250,
          prestigeEffect: 20,
          minGold: 250,
          outcomeText: 'Altın her dili keser. Saray suskunluğa büründü. İtibarın kurtarıldı — bedeliyle.',
        ),
        Choice(
          textVariations: ['En büyük dedikoducucuyu herkese ibret olsun diye aşağıla'],
          statEffects: {'vahset': 1},
          statLabel: 'Yıldırma',
          tensionEffect: 15,
          prestigeEffect: 5,
          outcomeText: 'Mesajı aldılar. Sarayda şimdi seni severek değil, korkarak susuyorlar. Prestijin korundu ama gerilim arttı.',
        ),
      ],
    ),

    // ── ALTIN ZENGİNLİK (gold > 500) ─────────────────────────────────────────
    GameEvent(
      id: 'generic_zengin_goster',
      title: 'Hazinenin Gücü',
      triggerAge: 26,
      baseAge: 26,
      phaseOnly: GamePhase.phase1,
      priority: 15,
      minGold: 500,
      maxTension: 60,
      questionVariations: [
        'Saymacın raporu sağlam: hazine dolup taşıyor. {lord_name} bunu duymuştur — sarayda zenginlik gizlenmez. Bu altınla ne yapacaksın?',
        'İki yıldır savaş olmadı, ticaret yolu açık. Kasa kabarıyor. Saraydaki gözler sana çevrilmiş: bu serveti nasıl kullanacaksın?',
      ],
      choices: [
        Choice(
          textVariations: ['Büyük bir şölen tertiple — halk ve ordu beraber eğlensin'],
          statEffects: {},
          statLabel: 'Şölen',
          goldEffect: -300,
          prestigeEffect: 25,
          tensionEffect: -10,
          outcomeText: 'Saray kapıları üç gün açık kaldı. Halk yedi, içti, şarkı söyledi. Adın cömertlik simgesi oldu. Lord bile sürpriz ziyaret etti.',
        ),
        Choice(
          textVariations: ['Kaleyi güçlendir — surları yenile, kuyuları derin kaz'],
          statEffects: {},
          statLabel: 'İnşaat',
          goldEffect: -400,
          prestigeEffect: 15,
          outcomeText: 'Yeni surlar yükseldi. Düşman lordlar bunu öğrenince sınır baskısı azaldı. Altın taş oldu — taş yüzyıllarca kalır.',
        ),
        Choice(
          textVariations: ['Altını sakla — yarın savaş olabilir'],
          statEffects: {'hirs': 1},
          statLabel: 'Biriktir',
          goldEffect: 100,
          prestigeEffect: -5,
          outcomeText: 'Parayı saydın, sakladın. Saraydakiler seni cimri buluyor. Ama hazinenin ağırlığı seni güçlü tutuyor.',
        ),
      ],
    ),

    // ── LORD SERVET TEHDİDİ (gold > 1000) ────────────────────────────────────
    GameEvent(
      id: 'generic_lord_servet_tehdidi',
      title: 'Servetin Bedeli',
      triggerAge: 33,
      baseAge: 33,
      phaseOnly: GamePhase.phase2,
      priority: 20,
      minGold: 1000,
      questionVariations: [
        '{lord_name} seni özel görüşmeye çağırdı. Sesi kasıtlı sakin: "Hazinen bu kadar büyüdü diye duyuyorum. Kıtada vergi dengeleri... yeniden düşünülmeli." Tehdit mi, uyarı mı belli değil.',
        'Saray muhbirleri bildir: {lord_name}\'in danışmanları seninle ilgili "haraç yükümlülüğü" tartışmış. Zenginliğin dikkat çekiyor — çok dikkat.',
      ],
      choices: [
        Choice(
          textVariations: ['Vergi ödemeyi kabul et — çatışma istemiyorsun'],
          statEffects: {},
          statLabel: 'Boyun Eğ',
          goldEffect: -400,
          prestigeEffect: -10,
          tensionEffect: -15,
          outcomeText: 'Para geçti, mesele kapandı. Lord memnun, sen zayıf görünüyorsun. Ama en azından bu kışı sakin geçireceksin.',
        ),
        Choice(
          textVariations: ['Reddet ve gücünü göster'],
          statEffects: {'yigitlik': 1},
          statLabel: 'Direniş',
          prestigeEffect: 20,
          tensionEffect: 25,
          outcomeText: '"Hazinem benim emeğimdir. Kimseye vergi borçlu değilim." Lord geri çekildi — ama gözleri beklemeye aldı.',
        ),
        Choice(
          textVariations: ['Altınla ittifak satın al, başka bir lordu yanına çek'],
          statEffects: {'kurnazlik': 1, 'politik': 1},
          statLabel: 'Siyasi Hamle',
          goldEffect: -300,
          prestigeEffect: 15,
          tensionEffect: -5,
          outcomeText: 'Komşu lord\'un temsilcisine hediyeler gönderdin. Denge kuruldu. {lord_name} şimdi tek başına değil.',
        ),
      ],
    ),

    // ── HUZUR DÖNEMİ DİPLOMATİK FIRSAT (tension < 30) ────────────────────────
    GameEvent(
      id: 'generic_huzur_diplomatik',
      title: 'Barışın Hediyesi',
      triggerAge: 28,
      baseAge: 28,
      phaseOnly: GamePhase.phase1,
      maxTension: 30,
      priority: 12,
      questionVariations: [
        'Kıta sessiz. Savaş yok, iç çatışma yok. Bu barışın içinde uzun süredir beklenen bir fırsat belirdi: komşu lord ittifak teklif ediyor.',
        'Uzun süredir kılıç sesi duymadın. Bu sükûnette bir elçi geldi — başka bir krallıktan diplomatik ziyaret teklifi.',
      ],
      choices: [
        Choice(
          textVariations: ['İttifakı kabul et — karşılıklı güvence'],
          statEffects: {'sadakat': 1, 'liderlik': 1},
          statLabel: 'İttifak',
          prestigeEffect: 20,
          tensionEffect: -5,
          outcomeText: 'El sıkışıldı. İttifak belgelendi. Bu barış döneminde örülen bağ, ileride en değerli silahın olabilir.',
        ),
        Choice(
          textVariations: ['Ret et, bağımsızlığını koru'],
          statEffects: {'yigitlik': 1},
          statLabel: 'Bağımsız',
          prestigeEffect: 10,
          outcomeText: 'Kibarca reddettın. Elçi anladı. Bağımsızlığın korundu — ama potansiyel bir müttefik kaybedildi.',
        ),
        Choice(
          textVariations: ['Önce bilgi al, sonra karar ver'],
          statEffects: {'kurnazlik': 1, 'politik': 1},
          statLabel: 'Ölçüp Biç',
          outcomeText: 'İstihbarat topladın. Teklifin arkasında ne olduğunu anladın. Şimdi daha bilinçli bir karar verebilirsin.',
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
        'Saçlarındaki aklar artıyor. Kış sabahlarında eski yaraların sızıları seni yataktan kaldırıyor. Aynaya baktığında gençliğin uzak bir kıtada kalmış gibi hissediyorsun.\n\nAma geçmiş kapanmadı — kararların hâlâ etrafında yankılanıyor. Bu sessiz dönemde kendine ne bırakacaksın?',
        'Saray bahçesinde tek başına oturuyorsun. Yapraklar dökülüyor, kuşlar göç ediyor. Yılların ağırlığı omuzlarında. Çevren sessiz ama beynin hâlâ gürültülü.\n\nBir yaşlı savaşçının önünde iki yol var: geçmişle barışmak ya da onu taşımaya devam etmek.',
      ],
      choices: [
        Choice(
          textVariations: ['Kitaplara gömül, bilge bir yaşlılığa hazırlan'],
          statEffects: {'politik': 1},
          statLabel: 'Bilgelik',
          tensionEffect: -12,
          outcomeText: 'Okudukça eskiden dar gördüğün kapılar genişledi. Geçmişin bazı kararları nihayet anlam kazandı.',
        ),
        Choice(
          textVariations: ['Eski silah arkadaşlarını sofrana çağır'],
          statEffects: {},
          statLabel: 'Birlik',
          goldEffect: -150,
          prestigeEffect: 15,
          outcomeText: 'Masada eski yüzler. Hikayelerde abartma vardı ama neşe gerçekti. Sabah daha hafif kalktın.',
        ),
        Choice(
          textVariations: ['Gençlere danışmanlık yap, mirasını şimdi bırak'],
          statEffects: {'liderlik': 1},
          statLabel: 'Miras',
          prestigeEffect: 20,
          tensionEffect: -5,
          outcomeText: 'Genç subayların gözlerinde o ateşi gördün — kendi gençliğindeki alevden bir parıltı. Mirasın onlarda yaşayacak.',
        ),
      ],
    ),

    // =========================================================================
    // KRİZ OLAYLARI — Yüksek Gerilim / Altın Borcu
    // =========================================================================

    GameEvent(
      id: 'generic_kriz_yuksek_gerilim',
      title: 'Tehlikeli Sular',
      triggerAge: 22,
      baseAge: 22,
      requiresFlag: 'yuksek_gerilim',
      priority: 50,
      questionVariations: [
        'Saray dedikoduları büyüdü, komşu lordların bakışları sertleşti. Ortam geriliyor. Bir danışman fısıldadı: "Efendim, birkaç düşman size karşı ittifak kuruyor olabilir." Gerilim dorukta — bir adım yanlış at, her şey yerle bir olur.',
        'Hareketlerin izleniyor. Birden fazla cepheden baskı geliyor. Sınırda küçük çaplı provokasyonlar arttı. Bir karar anı bu — gerilimi nasıl düşüreceksin?',
      ],
      choices: [
        Choice(
          textVariations: ['Büyük bir ziyafet ver, tüm düşmanları sofranda otur'],
          statEffects: {},
          statLabel: 'Diplomasi',
          goldEffect: -300,
          tensionEffect: -25,
          prestigeEffect: 15,
          minGold: 300,
          outcomeText: 'Sofra büyüktü, şarap boldu. Düşmanlar konuştukça gerilim eriди. Paranı harcadın ama nefes alma alanı açtın.',
        ),
        Choice(
          textVariations: ['Sessizce güç gösterisi yap — orduyu sınıra kaydır'],
          statEffects: {},
          statLabel: 'Güç Gösterisi',
          tensionEffect: -15,
          prestigeEffect: 10,
          outcomeText: 'Ordunun hareketi mesajı verdi. Küçük provokasyonlar durdu. Ama bu barış değil, ertelenmiş savaş.',
        ),
        Choice(
          textVariations: ['Suikastçı gönder — en tehlikeli figürü sessizce ortadan kaldır'],
          statEffects: {},
          statLabel: 'Suikast',
          reqStats: {'kurnazlik': 5},
          successChance: 0.55,
          tensionEffect: -20,
          prestigeEffect: -10,
          outcomeText: 'Sessizlik içinde tehdit bertaraf edildi. Kimse ne olduğunu bilmiyor. Gerilim düştü ama ellerin temiz değil.',
          failOutcomeText: 'Suikastçı yakalandı! Şimdi her şey açığa çıktı. Gerilim iki katına çıktı.',
          failSetsFlag: 'suikast_ifsa',
        ),
      ],
    ),

    GameEvent(
      id: 'generic_kriz_altin_borclu',
      title: 'Hazine Boşaldı',
      triggerAge: 22,
      baseAge: 22,
      requiresFlag: 'altin_borclu',
      priority: 50,
      questionVariations: [
        'Hazine kâtibi solgun bir yüzle geldi: "Efendim... kasalar boş. Borçlar birikmiş. Askerlerin maaşını üç aydır ödeyemedik." Disiplinli askerler bile açken isyan eder. Acil çözüm lazım.',
        'Alacaklılar kapında. Tüccarlar mal vermez oldu. Saray mutfağı bile kısıntıya giriyor. Borç derinleşiyor — bir çıkış yolu bulman gerekiyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Yakın topraklardan acil vergi topla'],
          statEffects: {},
          statLabel: 'Vergi',
          goldEffect: 400,
          tensionEffect: 15,
          outcomeText: 'Vergi toplayıcılar çıktı. Altın geldi ama halk şikâyeti de geldi. Geçici bir çözüm.',
        ),
        Choice(
          textVariations: ['Bir tüccar loncasından yüksek faizle borç al'],
          statEffects: {},
          statLabel: 'Borç',
          goldEffect: 600,
          prestigeEffect: -10,
          setsFlag: 'lonca_borcu',
          outcomeText: 'Altın geldi. Ama şimdi loncanın insafına kalmışsın. Bu borç seni baskı altında tutacak.',
        ),
        Choice(
          textVariations: ['{lord_name}\'den yardım iste, borcunu lorduna aç'],
          statEffects: {},
          statLabel: 'Sadakat',
          goldEffect: 500,
          tensionEffect: -5,
          prestigeEffect: -15,
          outcomeText: 'Lord yardım etti. Ama artık ona borçlusun — hem mali hem onur olarak. Bu denklemi asla unutmayacak.',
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
        'Puslu bir sabah. Sınır kapısında kırk arabadan oluşan zengin bir kervan durmuş seni bekliyor. Başçavuş öne çıktı: "Şövalye Efendi, lonca adına güvenli geçiş talep ediyoruz. Yol haydutlarla dolu. Sizi temsil eden bu mühür, kervanın geçişini garanti eder."\n\nÜç yol var önünde. Hangisi hem cebini hem onurunu korur?',
        'Bir tüccar grubu ıssız yolda karşıma çıktı. Elleri titriyordu — demek haydutlar yakındaydı. "Koruma istiyoruz, efendim. Sizi temsil eden o kılıç burada güvencedir." Dedikodular görevini bu bölgeye kesiyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Kervanı koru ve ödülünü al'],
          statEffects: {'guc': 1, 'liderlik': 1},
          statLabel: 'Güç/Lider',
          goldEffect: 100,
          prestigeEffect: 5,
          outcomeText: 'Kervan menziline sağ salim ulaştı. Tüccar minnetle altın kesesini uzatırken, halk senin adaletini konuşuyor.',
        ),
        Choice(
          textVariations: ['Tüccarı yağmala ve mallarına el koy'],
          statEffects: {'vahset': 2, 'kurnazlik': 1},
          statLabel: 'Yağma',
          goldEffect: 350,
          prestigeEffect: -20,
          tensionEffect: 20,
          setsFlag: 'kervan_yaglandi',
          outcomeText: 'Kervandaki muhafızları kılıçtan geçirdin. Tüccarın malları artık senin hazinende, ama bu ihanetin yankıları olacak...',
        ),
        Choice(
          textVariations: ['Görmezden gel, yoluna devam et'],
          statEffects: {},
          statLabel: 'Tarafsız',
          tensionEffect: -3,
          outcomeText: 'Uzaklaşırken arkandan gelen çığlıkları rüzgar bastırdı. Bazı savaşlar senin savaşın değildir.',
        ),
      ],
    ),

    // 2. Takip Olayı (Kervan yağmalandıysa)
    GameEvent(
      id: 'p1_kervan_intikami',
      title: 'İntikam Ateşi',
      triggerAge: 24,
      baseAge: 24,
      phaseOnly: GamePhase.phase1,
      requiresFlag: 'kervan_yaglandi',
      priority: 15,
      questionVariations: [
        'Yıllar önce yağmaladığın tüccarın kardeşi, bir paralı asker grubuyla topraklarına saldırıyor!',
      ],
      choices: [
        Choice(
          textVariations: ['Kılıcınla cevap ver, hepsini yok et'],
          statEffects: {'guc': 2, 'vahset': 1},
          statLabel: 'Savaşçı',
          outcomeText: 'İntikam arayanları çamura gömdün. Toprakların kanla yıkandı ama tehdit bitti.',
        ),
        Choice(
          textVariations: ['Tazminat ödeyerek barış sağla'],
          statEffects: {'politika': 1},
          statLabel: 'Diplomat',
          goldEffect: -500,
          outcomeText: 'Altın her kapıyı açar. Eski defterleri ağır bir bedelle kapattın.',
        ),
      ],
    ),

    // ── PRESTİJ YÜKSELİŞİ (prestige >= 71) — Kıtanın Korkusu ────────────────
    GameEvent(
      id: 'p1_kita_korkusu',
      title: 'Kıtanın Korkusu',
      triggerAge: 27,
      baseAge: 27,
      phaseOnly: GamePhase.phase1,
      minPrestige: 71,
      excludesFlag: 'kita_korkusu_bitti',
      priority: 350,
      questionVariations: [
        'Adın artık her sofrada konuşuluyor. {lord_name}\'in en parlak kılıcısın. Ama bugün sürpriz bir ziyaret: başka bir lordun temsilcisi saray kapısında. "Lord senin için buradayız. Seni hizmetimize davet ediyoruz. Şartların senin şartların."',
        'Kıta senin adını fısıldıyor. Zaferler, turnuvalar, sadakat — hepsi birikti. Bu sabah elçi geldi: rakip bir lord seni kendi safına çekmek istiyor. Para teklif ediyor, unvan teklif ediyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Reddet — {lord_name}\'e sadakatim sarsılmaz'],
          statEffects: {'sadakat': 2, 'onur': 1},
          statLabel: 'Sadık Yiğit',
          prestigeEffect: 30,
          tensionEffect: -5,
          setsFlag: 'kita_korkusu_bitti',
          outcomeText: 'Elçiyi kapıdan gönderdin. Haber {lord_name}\'e ulaştı. Seni yanına çağırdı. Sözler az ama bakışındaki güven her şeyi anlattı.',
        ),
        Choice(
          textVariations: ['Dinle ama söz verme — ne istediğini öğren'],
          statEffects: {'kurnazlik': 2, 'politik': 1},
          statLabel: 'Hesapçı',
          prestigeEffect: 10,
          setsFlag: 'kita_korkusu_bitti',
          outcomeText: 'Elçiyi dinledin, not aldın. Teklif beklenenden büyüktü. Bilgiyi tuttun — bir gün işe yarayabilir. {lord_name} henüz bilmiyor.',
        ),
        Choice(
          textVariations: ['Kabul et — daha büyük bir sahneye geç'],
          statEffects: {'hirs': 2, 'liderlik': 1},
          statLabel: 'Büyük Hamle',
          prestigeEffect: 25,
          tensionEffect: 30,
          setsFlag: 'kita_korkusu_bitti',
          setsFlag2: 'lord_degistirdi',
          outcomeText: 'Büyük bir kumar oynadın. {lord_name}\'in yanından ayrıldın. Kıta şaşkın. Bu hamlenin bedeli var — ama kazanırsan tarihe geçersin.',
        ),
      ],
    ),

    // ── LORD DEĞİŞTİRDİ FOLLOW-UP ────────────────────────────────────────────
    GameEvent(
      id: 'p1_lord_degistirdi_sonuc',
      title: 'Yeni Yemin',
      triggerAge: 28,
      baseAge: 28,
      phaseOnly: GamePhase.phase1,
      requiresFlag: 'lord_degistirdi',
      excludesFlag: 'lord_degistirdi_sonuc_bitti',
      priority: 400,
      questionVariations: [
        'Eski lordu terk ettin. Kıta konuşuyor — bazıları "cesur" diyor, bazıları "hain". Yeni lord seni kabul etti ama gözlerinde sınama var. İlk gerçek sınav bu.',
        'Yeni bayrak altındaki ilk haftalar geride. Eski lord haber gönderdi: "Dönersen seni affederim." Yeni lord bu haberi duydu — bakışları soğudu. Ne yaparsın?',
      ],
      choices: [
        Choice(
          textVariations: ['Yeni lorda sadakatini ispat et — ilk göreve gönüllü ol'],
          statEffects: {'sadakat': 2, 'liderlik': 1},
          statLabel: 'Yeni Bağ',
          prestigeEffect: 15,
          tensionEffect: -5,
          setsFlag: 'lord_degistirdi_sonuc_bitti',
          outcomeText: 'Öncü kuvvetlere katıldın. Dönüş yoktu zaten — ama artık geriye bakmıyorsun da. Yeni lordu seni fark etti.',
        ),
        Choice(
          textVariations: ['Eski lordun teklifini değerlendir'],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Fırsatçı',
          tensionEffect: 10,
          setsFlag: 'lord_degistirdi_sonuc_bitti',
          outcomeText: 'İki lord arasında oyun oynuyorsun. Tehlikeli — ama şimdilik ikisi de seni istiyor. Bu fırsat çabuk kapanır.',
        ),
        Choice(
          textVariations: ['Sessiz kal, zamanın kanıtlamasını bekle'],
          statEffects: {'dayaniklilik': 1},
          statLabel: 'Sabır',
          setsFlag: 'lord_degistirdi_sonuc_bitti',
          outcomeText: 'Söylemeden yaptın. Aylarca sessiz, güvenilir, sağlam. Bir gün yeni lord yanına çağırdı ve "Seni anladım" dedi.',
        ),
      ],
    ),

    // 3. Lordun Emri (Kritik Seçim)
    GameEvent(
      id: 'p1_lord_emri_itaatsizlik',
      title: 'Lordun Gazabı',
      triggerAge: 26,
      baseAge: 26,
      phaseOnly: GamePhase.phase1,
      priority: 20,
      questionVariations: [
        '{personality_prefix} "{lord_name} kadehini sertçe masaya vurdu. Batıdaki köy... Vergileri geciktirdiler. Yarın orayı yakın. Tek bir saman çöpü bile kalmasın!" Gözlerinde delice bir parıltı var.',
        '{personality_prefix} "Kuzey sınırındaki isyancılar çok oldu. Oraya git ve her üç kişiden birini ibret olsun diye as. Emir bu!"',
      ],
      choices: [
        Choice(
          textVariations: ['"Emredersiniz efendim," de ve meşaleleri hazırla', 'Emri sorgulamadan uygula'],
          statEffects: {'vahset': 3, 'onur': -5},
          statLabel: 'Sadık Zalim',
          prestigeEffect: 15,
          tensionEffect: 20,
          setsFlag: 'itaatkar_siddeti',
          outcomeText: 'Gece gökyüzü turuncuya boyandı. Köylülerin feryatları arasında {lord_name}\'in takdirini kazandın ama aynaya baktığında artık farklı bir adam görüyorsun.',
        ),
        Choice(
          textVariations: ['"Masumların kanı elimize bulaşmamalı," diyerek reddet', 'Bu zulmün bir parçası olmayacağım!'],
          statEffects: {'onur': 10, 'yigitlik': 5},
          statLabel: 'Onurlu Asi',
          setsFlag: 'isDead',
          deathReason: 'İtaatsizliğin bedeli ağır oldu. {lord_name}\'in muhafızları seni yatağında bastırdı. {death_flavor}',
          outcomeText: 'Onurun seni mezara götürdü...',
        ),
        Choice(
          textVariations: ['Sessizce Lordun şarabına zehir karıştırmayı dene'],
          statEffects: {'kurnazlik': 3, 'vahset': 1},
          statLabel: 'Riskli Suikast',
          reqStats: {'kurnazlik': 3},
          successChance: 0.45, 
          outcomeText: 'Lord kadehini bitirdikten dakikalar sonra boğazını tutarak yere yığıldı. Karmaşa içinde kimse senden şüphelenmedi. Artık topraklar sahipsiz ve sen en güçlü adaysın.',
          failSetsFlag: 'isDead',
          failOutcomeText: 'Titreyen ellerin seni ele verdi. {lord_name} kadehteki kokuyu fark etti ve muhafızlarına haykırdı.',
          failDeathReason: 'Suikast girişimi başarısız oldu. {death_flavor}',
        ),
      ],
    ),

    // =========================================================================
    // ZİNCİR 1: HARAÇ SEFERİ (Yaş 22 - Mutlak Nokta)
    // =========================================================================
    GameEvent(
      id: 'p1_harac_seferi_baslangic',
      title: 'Kralın Çağrısı: Haraç Seferi',
      triggerAge: 22,
      baseAge: 22,
      phaseOnly: GamePhase.phase1,
      priority: 100,
      chainGroup: 'harac_seferi',
      questionVariations: [
        '{personality_prefix} {lord_name} seni huzuruna çağırdı. Taht odasında yalnız karşılaştınız. Bakışı sert, sesi alçak ama kesin: "Komşu toprakların lordu üç yıldır haraç göndermedi. Üç yıl! Bu bir küstahlık değil, meydan okumadır. Git, o altınları al. Sözle almak istersen al. Yoksa kaleyi yak ve küllerini gönder."\n\nElini kapı koluna götürürken ekledi: "Nasıl yaptığın önemli değil. Sonuç önemli."',
        '{personality_prefix} {lord_name}\'in gözleri sarayın karanlık köşelerinde sana kilitliydi. "Batı sınırında o açgözlü lord haracı yine geciktirdi," dedi, sesi tehditkâr bir fısıltıya dönüşerek. "Bu sefer not tutma, git. Gerekirse topraklarında bir şimşek gibi çak. Haraç ya da yangın — seçim onun."',
      ],
      choices: [
        Choice(
          textVariations: ['Tam güçle, görkemli bir orduyla yola çık'],
          statEffects: {'liderlik': 1, 'guc': 1},
          statLabel: 'Görkemli Ordu',
          goldEffect: -300,
          setsFlag: 'chain_harac_seferi',
          setsFlag2: 'guclu_kafile',
          outcomeText: 'Yüzlerce mızrak güneş altında parlarken yola çıktınız. Bu güç karşısında kimse pusu kurmaya cesaret edemez.',
        ),
        Choice(
          textVariations: ['Hafif ve hızlı bir birlikle gizlice ilerle'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Hızlı Müfreze',
          setsFlag: 'chain_harac_seferi',
          setsFlag2: 'hafif_kafile',
          outcomeText: 'Az sayıda ama seçkin askerle orman yollarından süzülüyorsunuz. Hız avantajınız var ama korunmasızsınız.',
        ),
        Choice(
          textVariations: ['Önce casuslar gönderip istihbarat topla'],
          statEffects: {'politik': 1, 'kurnazlik': 1},
          statLabel: 'İstihbarat Odaklı',
          reqStats: {'kurnazlik': 3},
          setsFlag: 'chain_harac_seferi',
          setsFlag2: 'istihbarat_var',
          outcomeText: 'Adamların kale muhafızlarının sayısını ve lordun zayıf noktalarını öğrendi. Artık neyle karşılaşacağınızı biliyorsun.',
        ),
      ],
    ),

    GameEvent(
      id: 'p1_harac_yol_pusu',
      title: 'Geçitte Pusu',
      triggerAge: 22,
      baseAge: 22,
      minAge: 22, maxAge: 23,
      requiresFlag: 'hafif_kafile',
      priority: 110,
      chainGroup: 'harac_seferi',
      questionVariations: [
        'Dar bir geçitten geçerken tepelerden çığlıklar yükseldi! Yüzlerce haydut müfrezenin etrafını sardı. Sayıca çok üstünler.',
      ],
      choices: [
        Choice(
          textVariations: ['Kılıcını çek ve yarıp geçmeye çalış!'],
          statEffects: {'yigitlik': 2, 'guc': 1},
          statLabel: 'Yiğitlik',
          successChance: 0.4,
          outcomeText: 'Bir fırtına gibi düşmanın arasına daldın! Birkoç yara aldın ama çemberi kırmayı başardınız.',
          failSetsFlag: 'isDead',
          failDeathReason: 'Sayıca üstünlük karşısında kılıcın kırıldı. Çamura düştüğünde haydutların baltaları tepene indi.',
        ),
        Choice(
          textVariations: ['Teslim ol ve geçiş bedeli öde'],
          statEffects: {'onur': -5},
          statLabel: 'Diplomasi/Korkaklık',
          goldEffect: -400,
          outcomeText: 'Kılıcını kınına soktun. Haydutlar altınlarını alıp gülerek yolu açtılar. Prestijin ağır yara aldı.',
        ),
        Choice(
          textVariations: ['Gece baskınıyla liderlerini avla'],
          statEffects: {'kurnazlik': 2, 'vahset': 1},
          statLabel: 'Gece Baskını',
          reqStats: {'kurnazlik': 4},
          successChance: 0.7,
          outcomeText: 'Gece karanlığında çadırlarına sızıp liderlerini boğazladın. Sabah olduğunda haydutlar panik içinde dağılmıştı.',
          failOutcomeText: 'Pusuda fark edildiniz! Kaçarken ağır yaralandın.',
        ),
      ],
    ),

    // Haraç Seferi - Kale Kapısı
    GameEvent(
      id: 'p1_harac_kale_kapisi',
      title: 'Kale Kapısında',
      triggerAge: 22,
      baseAge: 22,
      chainGroup: 'harac_seferi',
      priority: 90,
      questionVariations: [
        'Kalenin dev kapısı önündesin. Muhafız başı kollarını kavuşturdu: "Kim olduğunuzu ve ne istediğinizi söyleyin."',
        'Kale surlarından aşağı bakan muhafızlar mızraklarını tutmuş sizi süzüyor. Kapı kapalı.',
      ],
      choices: [
        Choice(
          textVariations: ['Rütbeni ve gelişinin amacını açıkla'],
          statEffects: {'liderlik': 1},
          statLabel: 'Resmi Giriş',
          outcomeText: 'Muhafız başı sizi içeri aldı. Salon sizi bekliyor.',
        ),
        Choice(
          textVariations: ['Tehditkâr gir, {lord_name}\'in adını söyle'],
          statEffects: {'vahset': 1},
          statLabel: 'Tehdit',
          reqStats: {'guc': 4},
          setsFlag: 'kapida_gergin',
          outcomeText: 'Muhafız irkildi. Kapı açıldı ama içeride herkes gergin.',
        ),
        Choice(
          textVariations: ['Kibarca yaklaş, hediye sun'],
          statEffects: {'ikna': 1, 'kurnazlik': 1},
          statLabel: 'Diplomatik',
          reqStats: {'kurnazlik': 3},
          goldEffect: -100,
          setsFlag: 'kapida_dost',
          outcomeText: 'Altın ve nezaket kapıları açtı. Salondan önce faydalı dedikodular duyuyorsun.',
        ),
      ],
    ),

    // Haraç Seferi - Lordun Salonu (ZİNCİR SONU)
    GameEvent(
      id: 'p1_harac_lordun_salonu',
      title: 'Lordun Taht Odası',
      triggerAge: 22,
      baseAge: 22,
      chainGroup: 'harac_seferi',
      priority: 80,
      questionVariations: [
        'Komşu lord tahtında oturuyor. Bakışları soğuk: "Haraç dediğiniz şey, benim topraklarımın vergisi." Ne yapacaksın?',
        'Lord kollarını masaya yaslamış sizi süzüyor. "{lord_name} bana emir verecek kadar güçlü mü artık?"',
      ],
      choices: [
        Choice(
          textVariations: ['Diplomatik yol: anlaşma teklif et'],
          statEffects: {'ikna': 2, 'politik': 2},
          statLabel: 'Diplomat',
          reqStats: {'kurnazlik': 4},
          prestigeEffect: 10,
          goldEffect: 300,
          clearsFlag: 'chain_harac_seferi',
          setsFlag: 'harac_anlaşma',
          outcomeText: 'Uzun müzakereler sonunda lord ödeme takvimini kabul etti. {lord_name} bu sonuçtan memnun.',
        ),
        Choice(
          textVariations: ['Ültimatom ver: öde ya da savaş'],
          statEffects: {'liderlik': 2, 'vahset': 1},
          statLabel: 'Ültimatom',
          prestigeEffect: 15,
          goldEffect: 500,
          clearsFlag: 'chain_harac_seferi',
          setsFlag: 'harac_zorla_alindi',
          outcomeText: 'Lord tereddüt etti, sonra eğildi. Altınlar kasadan çıktı. {lord_name} seni tebrik etti.',
        ),
        Choice(
          textVariations: ['Ani saldır, lordu esir al'],
          statEffects: {'guc': 2, 'acimasizlik': 2},
          statLabel: 'Saldır',
          reqStats: {'guc': 5},
          prestigeEffect: 30,
          goldEffect: 1000,
          clearsFlag: 'chain_harac_seferi',
          setsFlag: 'harac_lord_esir',
          outcomeText: 'Muhafızlar donup kalırken lordu tahtından çektip yere vurdun. {lord_name} seni efsane ilan etti.',
        ),
      ],
    ),

    // Haraç Seferi — kapida_gergin bonus event
    GameEvent(
      id: 'p1_harac_gergin_bonus',
      title: 'Baskıyı Yükselt',
      triggerAge: 22,
      baseAge: 22,
      chainGroup: 'harac_seferi',
      requiresFlag: 'kapida_gergin',
      priority: 86,
      questionVariations: [
        'Kapıdaki gerginlik salona taşındı. Lord seni öfkeyle karşıladı ama korku da var gözlerinde. Bu psikolojik üstünlüğü nasıl kullanırsın?',
      ],
      choices: [
        Choice(
          textVariations: ['Baskıyı katlayarak devam et — onu köşeye sıkıştır'],
          statEffects: {},
          statLabel: 'Baskı',
          prestigeEffect: 20,
          goldEffect: 700,
          tensionEffect: 15,
          clearsFlag: 'chain_harac_seferi',
          outcomeText: 'Lord çöktü. "Haraç... ödenecek" dedi. Kapıdaki korku salona taşındı ve işe yaradı.',
        ),
        Choice(
          textVariations: ['Sertliği bırak, şimdi diplomat ol — kapıyı açtın, içeriyi kapat'],
          statEffects: {},
          statLabel: 'Çift Yönlü',
          prestigeEffect: 15,
          goldEffect: 450,
          clearsFlag: 'chain_harac_seferi',
          outcomeText: 'Sertlikten yumuşağa geçiş lordu dengesizleştirdi. Müzakere kazanıldı.',
        ),
      ],
    ),

    // Haraç Seferi — kapida_dost bonus event
    GameEvent(
      id: 'p1_harac_dost_bonus',
      title: 'Bilgi Kozunu Oyna',
      triggerAge: 22,
      baseAge: 22,
      chainGroup: 'harac_seferi',
      requiresFlag: 'kapida_dost',
      priority: 85,
      questionVariations: [
        'Kapıdaki muhafızdan öğrendiklerin var. Lordun bu bilgiden haberi yok. Masada bir kozun var — ne zaman oynuyorsun?',
      ],
      choices: [
        Choice(
          textVariations: ['Sırrı masaya vur, lordu şoka sokar'],
          statEffects: {},
          statLabel: 'Koz Oyna',
          prestigeEffect: 25,
          goldEffect: 600,
          clearsFlag: 'chain_harac_seferi',
          outcomeText: 'Lord donakaldı. Bilginin nereden geldiğini anlayamadı. Haraç tartışmasız imzalandı.',
        ),
        Choice(
          textVariations: ['Sırrı sakla, gelecekte daha büyük işe yarar'],
          statEffects: {},
          statLabel: 'Sabırlı',
          prestigeEffect: 10,
          goldEffect: 300,
          clearsFlag: 'chain_harac_seferi',
          outcomeText: 'Normal müzakere yaptın. Ama o sır hâlâ cebinde. İleride daha büyük bir kapı açabilir.',
        ),
      ],
    ),

    // =========================================================================
    // ZİNCİR 2: TURNUVA (Yaş 26 - 28)
    // =========================================================================
    GameEvent(
      id: 'p1_turnuva_hazirlik',
      title: 'Büyük Atlı Turnuva',
      triggerAge: 27,
      baseAge: 27,
      phaseOnly: GamePhase.phase1,
      minPrestige: 15,
      priority: 150,
      chainGroup: 'turnuva',
      questionVariations: [
        'Trompetler kıtanın dört bir yanına sesi taşıdı — {lord_name}\'in sarayında yıllık büyük turnuva başlıyor. Kalabalık arenaların zemini dövülen testereyle düzlenmiş. Şövalyeler meydanı doldurmuş.\n\n{lord_name} seni yanına çekti: "Sancağımı onurlandır. Bu arenada itibarımı taşıyacak birisi senden daha iyi kim olabilir?"\n\nAt ve silah seçimin bu mücadelenin kaderini belirleyecek.',
        'Büyük turnuva haberi geldiğinde saray hareketlendi. Kıtanın en iyi şövalyeleri toplanıyor. {lord_name}\'in gözleri parlıyor: "Sen de katılacaksın. Hem sancağım hem kılıcın meydanda olsun."\n\nTribünler dolup taşacak. Herkes seni izleyecek. Seçim: nasıl savaşacaksın?',
      ],
      choices: [
        Choice(
          textVariations: ['Ağır bir savaş atı ve çelik mızrak seç'],
          statEffects: {'guc': 1, 'dayaniklilik': 1},
          statLabel: 'Güç Odaklı',
          setsFlag: 'chain_turnuva',
          setsFlag2: 'agir_donanim',
          outcomeText: 'Devasa bir savaş atının sırtında, yıkılmaz bir kule gibi görünüyorsun. Darbelerin çok sert olacak.',
        ),
        Choice(
          textVariations: ['Hafif bir at ve esnek mızrak seç'],
          statEffects: {'yigitlik': 1, 'kurnazlik': 1},
          statLabel: 'Hız Odaklı',
          setsFlag: 'chain_turnuva',
          setsFlag2: 'hafif_donanim',
          outcomeText: 'Çevikliğin en büyük silahın. Rakiplerinin darbelerinden kaçmak senin için çocuk oyuncağı.',
        ),
        Choice(
          textVariations: ['Turnuvaya katılmayı reddet, sadece izle'],
          statEffects: {'onur': -2},
          statLabel: 'Pasif',
          prestigeEffect: -10,
          outcomeText: 'Meydanın kenarında oturup başkalarının şan kazanmasını izledin. Lordun bu kararından hiç memnun kalmadı.',
        ),
      ],
    ),

    // Turnuva - Rakip 1 (agir/hafif donanim successChance'ı etkiler)
    GameEvent(
      id: 'p1_turnuva_rakip1',
      title: 'İlk Müsabaka',
      triggerAge: 27,
      baseAge: 27,
      chainGroup: 'turnuva',
      priority: 200,
      questionVariations: [
        'İlk rakibin karşında: kaba saba ama güçlü bir şövalye. Kalabalık nefesini tutuyor.',
        'Atları karşılıklı durdu. Hakem işaret verdi. İlk müsabaka başlıyor.',
      ],
      choices: [
        // Ağır donanım → güç hamlesi avantajlı (%85), hız hamlesi dezavantajlı (%55)
        Choice(
          textVariations: ['Ağırlığını kullan, rakibi ezmeye çalış'],
          statEffects: {},
          statLabel: 'Güç Hamlesi',
          successChance: 0.85, // agir_donanim varsa avantaj
          setsFlag: 'rakip1_gecti',
          outcomeText: 'Ağır zırhın avantajı işe yaradı. Rakip setten düştü.',
          failOutcomeText: 'Rakip çevikliğiyle bir adım önündeydi. Darbeni gördü, kaçındı, karşılık verdi. Kalabalık "oh!" dedi. Eleme oldun — ama bu bilgi bir sonraki savaşta işe yarar.',
          failSetsFlag: 'turnuva_elimine',
          reqStats: {'guc': 2},
        ),
        Choice(
          textVariations: ['Hızla geç, boşluk yakala'],
          statEffects: {},
          statLabel: 'Hız Hamlesi',
          successChance: 0.70,
          setsFlag: 'rakip1_gecti',
          outcomeText: 'Rakibin hamlesi boşa gitti. Çevikliğin fark yarattı.',
          failOutcomeText: 'Denge gitti. Kalabalık bir an nefesini tuttu — sonra alkışladı. Rakibin için. Eleme oldun, ama ayağa kalktın. Bu da bir şey.',
          failSetsFlag: 'turnuva_elimine',
        ),
      ],
    ),

    // Turnuva - Rakip 1 (hafif donanim) — hafif donanımlılar için daha avantajlı hız
    GameEvent(
      id: 'p1_turnuva_rakip1_hafif',
      title: 'İlk Müsabaka',
      triggerAge: 27,
      baseAge: 27,
      chainGroup: 'turnuva',
      requiresFlag: 'hafif_donanim',
      priority: 210,
      questionVariations: [
        'İlk rakibin karşında: kaba saba ama güçlü bir şövalye. Sen hafifsin — hız avantajın var.',
      ],
      choices: [
        Choice(
          textVariations: ['Hızla çevrel, rakibi yorgunlukla yenilgiye sür'],
          statEffects: {},
          statLabel: 'Hız Avantajı',
          successChance: 0.85,
          setsFlag: 'rakip1_gecti',
          outcomeText: 'Rakip seni yakalayamadı. Çevikliğin turnuvayı şekillendiriyor.',
          failOutcomeText: 'Sert bir darbe — kalkanı yarattı, seni geri attı. Rakip üstün geldi. Eleme oldun. Ama {lord_name} seyirciler arasından seni izledi.',
          failSetsFlag: 'turnuva_elimine',
        ),
        Choice(
          textVariations: ['Riske gir, güç hamlesiyle anında bitir'],
          statEffects: {},
          statLabel: 'Risk',
          successChance: 0.50,
          setsFlag: 'rakip1_gecti',
          outcomeText: 'Cesur hamle işe yaradı — ama papaz oldu!',
          failOutcomeText: 'Hafif zırh çeviklik kazandırdı ama rakibin ham gücü geçti. Omzun acıdı, diz çöktün. Eleme oldun — ama bu ders ağırlıklı turnuvalar için hazırladı seni.',
          failSetsFlag: 'turnuva_elimine',
        ),
      ],
    ),

    // Turnuva - Rakip 2
    GameEvent(
      id: 'p1_turnuva_rakip2',
      title: 'Yarı Final',
      triggerAge: 27,
      baseAge: 27,
      requiresFlag: 'rakip1_gecti',
      chainGroup: 'turnuva',
      priority: 190,
      questionVariations: [
        'Yarı final. Rakibin deneyimli ve seri. "İlk turda şansın varmış, genç." diye alay ediyor.',
        'İkinci rakip. Zırhı eskimiş ama gözleri keskin. Bu savaş kolay olmayacak.',
      ],
      choices: [
        Choice(
          textVariations: ['Klasik hamleyi uygula'],
          statEffects: {'liderlik': 1},
          statLabel: 'Taktik',
          reqStats: {'guc': 3},
          successChance: 0.60,
          setsFlag: 'rakip2_gecti',
          outcomeText: 'Rakibin klasik savunmasını buldun, mızrağın tam isabet!',
          failOutcomeText: 'Hamlen okundu. Rakip bir adım öne çıktı, kalkanını yana itti ve tam isabetli vurdu. Atından düştüğünde kalabalık bir an sessizleşti — sonra karşı tribün coştu. Yarı finali geride bıraktın, ama bu yenilgi kafanda uzun süre kalacak.',
          failSetsFlag: 'turnuva_elimine',
        ),
        Choice(
          textVariations: ['Sahte hamle yap, gerçek atağa hazırlan'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Aldatmaca',
          reqStats: {'kurnazlik': 3},
          successChance: 0.70,
          setsFlag: 'rakip2_gecti',
          outcomeText: 'Sahte hamle işe yaradı! Rakibin dengesini kaybetti, sen kazandın.',
          failOutcomeText: 'Aldatmaca fark edildi — deneyimli gözler için sahte hamle okumak kolaydır. Rakip bekledi, tam zamanında karşılık verdi. Sahadan çıkarken kalabalık rakibini alkışladı. Kurnazlık tek başına yetmez; bir dahaki seferinde beden de yanında olmalı.',
          failSetsFlag: 'turnuva_elimine',
        ),
      ],
    ),

    // Turnuva - Final
    GameEvent(
      id: 'p1_turnuva_final',
      title: 'Büyük Final',
      triggerAge: 27,
      baseAge: 27,
      requiresFlag: 'rakip2_gecti',
      chainGroup: 'turnuva',
      priority: 180,
      questionVariations: [
        'Final! Karşındaki kıtanın en iyi şövalyelerinden biri. {lord_name} tribünden izliyor.',
        'Büyük final. Kalabalık çıldırdı. Rakibin bugüne kadar hiç yenilmemiş.',
      ],
      choices: [
        Choice(
          textVariations: ['Her şeyini ortaya koy, ölümüne dövüş'],
          statEffects: {'yigitlik': 3, 'guc': 2},
          statLabel: 'Tam Güç',
          successChance: 0.55,
          prestigeEffect: 30,
          goldEffect: 1000,
          clearsFlag: 'chain_turnuva',
          setsFlag: 'turnuva_kazandi',
          outcomeText: 'TURNUVA ŞAMPİYONU! {lord_name} tribünden alkışlıyor. Kıta senin adını biliyor artık.',
          failOutcomeText: 'Kılıç kırıldı, at titredi. İkinci oldun ama bu finale gelmek bile başarı.',
          failSetsFlag: 'turnuva_ikinci',
        ),
        Choice(
          textVariations: ['Güvenli oyna, puan toplamaya bak'],
          statEffects: {'dayaniklilik': 2},
          statLabel: 'Temkinli',
          successChance: 0.40,
          prestigeEffect: 20,
          goldEffect: 700,
          clearsFlag: 'chain_turnuva',
          setsFlag: 'turnuva_kazandi',
          outcomeText: 'Temkinli ama etkili. Final senindir! Prestij zirveye çıktı.',
          failOutcomeText: 'Temkinlilik bu sefer yetmedi. Finalist oldun, şampiyon değil.',
          failSetsFlag: 'turnuva_ikinci',
        ),
      ],
    ),

    // Turnuva - Eleme Sonu
    GameEvent(
      id: 'p1_turnuva_elimine_sonu',
      title: 'Turnuvadan Elendim',
      triggerAge: 27,
      baseAge: 27,
      requiresFlag: 'turnuva_elimine',
      chainGroup: 'turnuva',
      priority: 170,
      questionVariations: [
        'Elendikten sonra {lord_name} yanına geldi. Üzüntüden çok merak var gözlerinde.',
      ],
      choices: [
        Choice(
          textVariations: ['Başarısızlığı kabullen ve öğren'],
          statEffects: {'dayaniklilik': 2},
          statLabel: 'Olgunluk',
          prestigeEffect: 5,
          clearsFlag: 'chain_turnuva',
          outcomeText: 'Yenilgi acı ama öğretici. Bir dahaki turnuvada daha güçlü olacaksın.',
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
        'Vadi sisli ve ıslak. Düşman ordusu karşı tepeden iniyor — sayıca en az iki katınız. Merkezdeki ağır zırhlılar kama gibi yürüyor. Askerlerinin gözlerinde soru var: "Komutan, ne yapıyoruz?"',
        'Sabah erken geldi. Keşifçiler haber getirdi: düşman gece boyunca mevzi almış. Solda okçular, sağda süvari, merkezde demir gibi piyade. Ordun sana bakıyor.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Bütün gücü merkeze yığ ve düşmanı yararak geç — risk büyük ama zafer tam olur',
            '"İleri!" — tüm hızla merkeze daldın. Ya kazanırsın ya da her şeyi kaybedersin',
          ],
          statEffects: {'yigitlik': 2, 'guc': 2},
          statLabel: 'Tam Taarruz',
          prestigeEffect: 50,
          setsFlag: 'war_won',
          outcomeText: 'Merkez yarıldı. Düşman şoka uğradı, kanatlar tutunamamaya başladı. Güneş batmadan zafer senindir.',
        ),
        Choice(
          textVariations: [
            'Geri çekilerek düşmanı ovaya çek, ardından baskın yap — sabır gerektirir',
            'Savunma hattı kur, yorulsunlar — sonra vurursun',
          ],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Stratejik Savunma',
          prestigeEffect: -20,
          setsFlag: 'war_lost',
          outcomeText: 'Plan iyi başladı ama düşmanın baskısı beklenenden hızlı geldi. Hattın yarıldı — esir düştün.',
        ),
        Choice(
          textVariations: [
            'Flagları bırak, askerlerini kendi kaderine terk et ve kaybol',
            'Geri çekil ve askerlerini bırak — kaç',
          ],
          statEffects: {'sadakat': -3},
          statLabel: 'İhanet',
          setsFlag: 'isDead',
          deathReason: 'Orduyu bırakıp kaçan komutan olarak anıldın. Düşman süvarisi sizi sınırda yakaladı. {death_flavor}',
          outcomeText: 'Kaçmayı başardın — ama ordun seni asla affetmedi.',
        ),
      ],
    ),

    // Savaş Zinciri - Kazanma Yolu: Gece Baskını
    GameEvent(
      id: 'p1_savas_zafer_gecesi',
      title: 'Zaferin Gecesi',
      triggerAge: 25,
      baseAge: 25,
      requiresFlag: 'war_won',
      chainGroup: 'war_campaign',
      priority: 100,
      questionVariations: [
        'Zafer şenliği sürerken bir çığlık koptu. Düşmanın seçkin suikastçileri gece kampına sızmış — doğrudan sana geliyorlar. Meşaleler devrildi, kan kokusu havada.',
        'Kamp ateşleri henüz sönmemişti. Nöbetçi düşüp gözden kayboldu. Gölgelerden çıkan adamlar kılıç tutuyordu — gözleri sende.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Yanındaki kılıcı yakala ve suikastçilerin üstüne yürü — kaçma, saldır',
            'Bağır ve kılıcını çek — onları ortalıkta tut, askerler duysun',
          ],
          statEffects: {'vahset': 2, 'guc': 1},
          statLabel: 'Yüzleş',
          prestigeEffect: 30,
          clearsFlag: 'chain_war_campaign',
          outcomeText: 'İki suikastçi yere serildi, üçüncüsü kaçtı. Sabah olduğunda kamp seni efsane gibi anlatıyordu.',
        ),
        Choice(
          textVariations: [
            'Nöbetçileri çağır ve güvenli bölgeye geç — komutan canlı kalmalı',
            'Çekilirsin, düzenli savunma hattı oluşturursun',
          ],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Geri Çekil',
          clearsFlag: 'chain_war_campaign',
          outcomeText: 'Suikastçiler askerlerinizce etkisiz hale getirildi. Zaferin gölgelendi ama hayattasın.',
        ),
        Choice(
          textVariations: [
            'Kalabalığın içinde kaybol — bu senin savaşın değil artık',
            'Ormana kaç, sabah ne olursa olsun sen güvendesin',
          ],
          statEffects: {},
          statLabel: 'Kaçış',
          setsFlag: 'isDead',
          deathReason: 'Karanlıkta yalnız kaçanı ormanda bekleyen olur. {death_flavor}',
        ),
      ],
    ),

    // Savaş Zinciri - Kaybetme Yolu: Zindan
    GameEvent(
      id: 'p1_savas_esaret',
      title: 'Zindanın Derinliği',
      triggerAge: 25,
      baseAge: 25,
      requiresFlag: 'war_lost',
      chainGroup: 'war_campaign',
      priority: 100,
      questionVariations: [
        'Soğuk taş. Sıçan sesi. Ellerindeki zincirler paslanmış. Düşman gardiyanı dışarıda uyukluyor. İnfaz sabah gün doğarken — bu geceyi nasıl geçireceksin?',
        'Esir düştün. Zindandaki diğer askerler umutlarını yitirmiş. Ama kapı aralık, gardiyan dikkatli değil. Tek şansın bu gece.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Gardiyanı konuşturarak içeriye çek, yere serdikten sonra anahtarları al',
            'Sessizce gardiyanı kandır — yemek ya da su diyerek yaklaştır',
          ],
          statEffects: {'kurnazlik': 3},
          statLabel: 'Zekâyla Kaçış',
          clearsFlag: 'chain_war_campaign',
          outcomeText: 'Gardiyan yere düştüğünde neredeyse sevinç çığlığı attın. Gece boyunca kaçtın. Şafakta kendi topraklarındaydın.',
        ),
        Choice(
          textVariations: [
            'Zincir halkalarını taşa sür, yavaş yavaş aşındır — sabırsın',
            'Duvarın çatlak yerine keri yaz, hafifçe kaz — bir yol olmalı',
          ],
          statEffects: {'dayaniklilik': 2, 'guc': 1},
          statLabel: 'Güçle Kaçış',
          clearsFlag: 'chain_war_campaign',
          outcomeText: 'Eller kanadı, tırnaklar kırıldı. Ama sabaha karşı delik yeterliydi. Özgürsün.',
        ),
        Choice(
          textVariations: [
            'Gardiyana mesajını ilet: fidye önersin, kaçma değil pazarlık',
            'Esirliği kabul et — {lord_name} seni kurtarmaya gelecek',
          ],
          statEffects: {'onur': -1, 'kurnazlik': 1},
          statLabel: 'Sabır/Fidye',
          clearsFlag: 'chain_war_campaign',
          goldEffect: -1000,
          outcomeText: 'Fidye müzakeresi uzun sürdü. Ama {lord_name} altını gönderdi. Zindandan çıktığında dünya aynıydı — ama sen değildin.',
        ),
      ],
    ),

    // ── FAZ 2 HUZUR FIRSATI (tension < 30) ───────────────────────────────────
    GameEvent(
      id: 'generic_p2_huzur_barisi',
      title: 'Barışın Armağanı',
      triggerAge: 34,
      baseAge: 34,
      phaseOnly: GamePhase.phase2,
      maxTension: 30,
      priority: 12,
      questionVariations: [
        'Saray kapısı açık, kılıçlar kınında. Yıllar içinde ilk defa gerçek bir sükûnet var — lordlar susuyor, sınırlar sessiz. Bu sessizlik bir fırsat. Ne yaparsın?',
        'İki yıldır savaş olmadı. {lord_name} memnun, komşular sessiz. Bu huzurda bir şeyleri inşa etmek mümkün. Hangi yolu seçersin?',
      ],
      choices: [
        Choice(
          textVariations: ['Komşu lordla diplomatik bağ kur — elçi gönder'],
          statEffects: {'liderlik': 1, 'politik': 1},
          statLabel: 'Diplomasi',
          prestigeEffect: 20,
          outcomeText: 'Elçi gitti, üç ay sonra döndü: ilişki kuruldu. {lord_name} memnuniyetle karşıladı. Sarayda artık bir müttefikin var.',
        ),
        Choice(
          textVariations: ['Topraklarındaki köyleri onar, insanlar seni sevsin'],
          statEffects: {'onur': 1},
          statLabel: 'Halk Sevgisi',
          goldEffect: -200,
          prestigeEffect: 15,
          tensionEffect: -5,
          outcomeText: 'Köprüler yapıldı, kuyular açıldı. Halk seni "iyi bey" diye andı. Bu sessiz dostluk ileride işe yarayacak.',
        ),
        Choice(
          textVariations: ['Ordunu eğit — huzurdan yararlan'],
          statEffects: {'guc': 1, 'dayaniklilik': 1},
          statLabel: 'Askeri Hazırlık',
          outcomeText: 'Tarlalar yeşil, askerler talim meydanında. Huzur, savaşa hazırlık için en iyi zamandır.',
        ),
      ],
    ),

    // ── FAZ 3 ZENGİNLİK GÖSTERİSİ (gold > 500) ──────────────────────────────
    GameEvent(
      id: 'generic_p3_zengin_goster',
      title: 'Yaşlılığın Serveti',
      triggerAge: 45,
      baseAge: 45,
      phaseOnly: GamePhase.phase3,
      priority: 15,
      minGold: 500,
      maxTension: 55,
      questionVariations: [
        'Ömrün boyunca biriken servet şimdi hazinenin köşesinde duruyor. Veliahtın bunu bir gün miras alacak. Ama şimdi bu altınla yapabileceğin şeyler var.',
        'Hazinen bu yaşa kadar sağlam kaldı. Komşu lordlar bunu biliyor, bazıları imreniyor. Bu serveti nasıl kullanırsın?',
      ],
      choices: [
        Choice(
          textVariations: ['Büyük bir vakıf kur — adın tarihe geçsin'],
          statEffects: {'onur': 2},
          statLabel: 'Miras',
          goldEffect: -350,
          prestigeEffect: 30,
          outcomeText: 'Kitaplık ve hastane inşa edildi. Halk senin adını taşıyan bir mekânla büyüyecek. Para geçicidir; taş kalıcı, ad daha da kalıcı.',
        ),
        Choice(
          textVariations: ['Veliahta şimdiden hazırlık yap, ona fon ver'],
          statEffects: {},
          statLabel: 'Veliaht Hazırlığı',
          goldEffect: -200,
          setsFlag: 'veliaht_fonu_var',
          outcomeText: 'Veliahdın için ayrı bir hazine oluşturdun. Bu düşünceli hamle çocuğunun gözlerinde bir şeyi değiştirdi.',
        ),
        Choice(
          textVariations: ['Altını sakla — ileride ne lazım olur bilinmez'],
          statEffects: {'hirs': 1},
          statLabel: 'Biriktir',
          goldEffect: 80,
          outcomeText: 'Saydın, sıraladın, sakladın. Hırs yaşla azalmıyor.',
        ),
      ],
    ),

    // ── FAZ 2 PRESTİJ EŞIĞI (prestige > 40) ─────────────────────────────────
    GameEvent(
      id: 'generic_p2_prestij_yuksek',
      title: 'Adı Duyulan Savaşçı',
      triggerAge: 35,
      baseAge: 35,
      phaseOnly: GamePhase.phase2,
      minPrestige: 40,
      priority: 18,
      questionVariations: [
        'Adın kıtada yayılmış. Başka lordlardan elçiler geldi — seni ya yanlarına çekmek istiyorlar, ya rakip saflara karşı kullanmak. Bu şöhret tehlikeli bir silah.',
        '{lord_name} seni özel divana çağırdı: "Bir şövalyenin bu kadar ün kazanması... ilgi çekiyor." Prestijin seni hem fırsat hem hedef haline getirdi.',
      ],
      choices: [
        Choice(
          textVariations: ['Rakip lordun teklifini kabul et — yeni bağlantı kur'],
          statEffects: {'politik': 2},
          statLabel: 'İttifak',
          prestigeEffect: 15,
          tensionEffect: 20,
          setsFlag: 'rakip_lord_baglantisi',
          outcomeText: 'Gizlice görüştün. Yeni bir köprü kuruldu. {lord_name} bundan şüpheleniyor olabilir — ama henüz bilmiyor.',
        ),
        Choice(
          textVariations: ['{lord_name}\'e sadakat yemini et — şöhretini lorduna adı bir kazan'],
          statEffects: {'sadakat': 2, 'liderlik': 1},
          statLabel: 'Sadakat',
          prestigeEffect: 20,
          tensionEffect: -10,
          outcomeText: 'Divan önünde and içtin. {lord_name} seni halkın önünde "en güvenilir kılıcım" diye andı. Şöhretin artık lord hanedanına bağlı.',
        ),
        Choice(
          textVariations: ['Bağımsız kal — kimseye borçlu olmak istemiyorsun'],
          statEffects: {'yigitlik': 1},
          statLabel: 'Bağımsızlık',
          tensionEffect: 10,
          outcomeText: 'Elçileri nazikçe geri çevirdin. Şöhretin kendi başına bir kalkan — ama müttefik olmadan bu kalkan tek tarafa koruyor.',
        ),
      ],
    ),

    // ── FAZ 3 PRESTİJ EFSANESİ (prestige > 60) ───────────────────────────────
    GameEvent(
      id: 'generic_p3_prestij_efsane',
      title: 'Yaşayan Efsane',
      triggerAge: 48,
      baseAge: 48,
      phaseOnly: GamePhase.phase3,
      minPrestige: 60,
      priority: 18,
      questionVariations: [
        'Yaşın ve şöhretin seni başka bir konuma taşıdı. Genç lordlar seni "üstad" diye çağırıyor. Düşmanlar bile sana saygıyla hitap ediyor. Bu konumu nasıl kullanırsın?',
        'Kıtanın dört bir yanından mektuplar geliyor — danışmanlık talepleri, barış arabuluculuğu, miras anlaşmazlıkları. Adın bu yaşta bir güç odağına dönüştü.',
      ],
      choices: [
        Choice(
          textVariations: ['Arabulucu ol — iki lord arasındaki savaşı durdur'],
          statEffects: {'liderlik': 2, 'politik': 2},
          statLabel: 'Arabulucu',
          prestigeEffect: 35,
          tensionEffect: -15,
          outcomeText: 'İki lord masaya oturdu — senin masana. Anlaşma imzalandı. Barışın mimarı olarak tarihe geçtin. Bu prestij ölümünden sonra da sürecek.',
        ),
        Choice(
          textVariations: ['Gençleri eğit — bir okul kur, bilgini aktar'],
          statEffects: {'onur': 2},
          statLabel: 'Eğitim',
          goldEffect: -150,
          setsFlag: 'ogul_ustadan_egitim',
          outcomeText: 'Avluda her sabah genç savaşçılar seni bekler oldu. Veliahtın da bu eğitimden geçti. Bilgi aktarımı bir mirasa dönüştü.',
        ),
        Choice(
          textVariations: ['Bu şöhreti korumaya al — düşük profil tut'],
          statEffects: {'dayaniklilik': 1},
          statLabel: 'Temkinli',
          tensionEffect: -10,
          outcomeText: 'Teklifleri kibarca reddettim. Büyük güç büyük hedef demek. Biraz sessizlik, biraz ömür katar.',
        ),
      ],
    ),

  ];
}