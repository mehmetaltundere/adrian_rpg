import '../modeller/olay.dart';
import '../modeller/secim.dart';
import '../modeller/oyun_bayraklari.dart';
import '../modeller/lord_hanedanligi.dart';
import '../modeller/dunya_kosulu.dart';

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
          failOutcomeText: 'Hamlen okundu. Rakip seni atından düşürdü.',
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
          failOutcomeText: 'Aldatmaca fark edildi. Sert bir darbeyle elendin.',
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
      chainGroup: 'marriage_royal',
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
          textVariations: ['Kargaşadan faydalanıp hazineyi ele geçir', 'Politikaya karışma, sessizce zenginleş'],
          statEffects: {'kurnazlik': 2, 'vahset': 1},
          statLabel: 'Fırsatçı',
          goldEffect: 5000,
          outcomeText: 'Kral can verirken sen altınları güvenli bir yere taşıdın. Artık çok zenginsin ama herkes arkandan konuşuyor.',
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

    // Taht Krizi Zinciri — Aşama 3: Son Hesaplaşma (Her İki Yol)
    GameEvent(
      id: 'p2_taht_kriz_sonu',
      title: 'Kargaşanın Bedeli',
      triggerAge: 39,
      baseAge: 39,
      chainGroup: 'throne_crisis',
      requiresFlag: 'chain_throne_crisis',
      priority: 100,
      questionVariations: [
        'Kral öldü. Duman dağıldı. Artık taht kimin, saray kimin, güç kimin — herkes biliyor. Sana ne kaldı bu fırtınadan?',
        'Cenaze töreni bitti. Yeni düzen kuruldu. Elde ettiğin ya da kaybettiğin her şeyle yüzleşme vakti.',
      ],
      choices: [
        Choice(
          textVariations: ['Kazandıklarını pekiştir, yeni düzende yerini sağlamlaştır', 'Taht krizinden güçlenerek çık'],
          statEffects: {'liderlik': 1, 'politik': 1},
          statLabel: 'Güç Pekiştirme',
          prestigeEffect: 15,
          clearsFlag: 'chain_throne_crisis',
          setsFlag2: 'taht_krizi_atlati',
          outcomeText: 'Bu kargaşadan daha güçlü çıktın. İsmini herkes biliyor.',
        ),
        Choice(
          textVariations: ['Kayıpları say, sessizce toparlan', 'Fırtınanın geçmesini bekle'],
          statEffects: {'onur': 1, 'dayaniklilik': 1},
          statLabel: 'Sakin Toparlanma',
          clearsFlag: 'chain_throne_crisis',
          setsFlag2: 'taht_krizi_atlati',
          outcomeText: 'Geri adım attın ama yıkılmadın. Sabır da bir silah.',
        ),
        Choice(
          textVariations: ['Kaybettiğin etkiyi gizli hamlelerle geri kazan', 'Karanlıkta çalış, fırsat bekle'],
          statEffects: {'kurnazlik': 2, 'hirs': 1},
          statLabel: 'Gölge Hamle',
          tensionEffect: 20,
          clearsFlag: 'chain_throne_crisis',
          setsFlag2: 'taht_krizi_atlati',
          outcomeText: 'Resmi olarak kaybettin. Ama sarayın gölgesinde tohumlar ekiyorsun.',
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
        'Kral değişti, saray değişti. Kan ve duman geride kaldı. Artık yeni bir düzen kuruluyor — senin bu düzendeki yerin ne?',
        'Taht krizi kapandı. Kazananlar kazandı, kaybedenler kaybetti. Bu fırtınadan ne öğrendin — bundan sonra ne yapacaksın?',
        'Kargaşa son buldu. Etrafına bak: bazıları yükselen gücünü görüyor, bazıları seni tehdit olarak değerlendiriyor. Adımın ne kadar büyüdüğünü şimdi anlıyorsun.',
        'Cenaze dumanı dağıldı. Yeni hükümdar tahta oturdu. Herkes sana bakıyor: "Bu adamın bu kargaşadaki rolü neydi?" Cevabını hareketlerinle ver.',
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
          failOutcomeText: 'Divan itiraz etti — iki erkek mirasçı öne çıktı. Miras elden gitti.',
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
        'Kral öldü. Saray karıştı. {wife_name} sana geldi, gözleri hem yasla hem hesapla doluydu: "Babam vasiyette oğlunu bıraktı. Ama o henüz on dört yaşında. Benim de taht hakkım var. Seninle birlikte talip olabiliriz."',
      ],
      choices: [
        Choice(
          textVariations: ['Veliahtı destekle — sadakat ve onur yolu'],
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
      forbiddenChosenLord: LordFaction.gonulcelenAhmet, // Kendi lordumuzu öldüremeyiz
      requiresAliveLords: [LordFaction.gonulcelenAhmet],
      questionVariations: [
        'Gönülçelen Ahmet sınırlarımızda zaafiyet yarattı. Onu ortadan kaldırmak için harika bir fırsat var.',
        '{lord_name} kulağına fısıldandı: Ahmet\'in koruyucuları bu gece uyuyor. Fırsatı kaçırma.',
      ],
      choices: [
        Choice(
          textVariations: ['Ahmet\'in çadırına sız ve onu uykusunda öldür!'],
          statEffects: {'kurnazlik': 3, 'vahset': 2},
          statLabel: 'Kurnaz/Vahşet',
          setsFlag: 'kill_lord_gonulcelenAhmet',
          outcomeText: 'Gece karanlığında çadıra girdin. Ahmet uyurken gözlerini açmadı bile. Sabah "kalp krizi" dediler. Batı Kıyıları Prensliği başsız kaldı.',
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
      triggerAge: 33,
      baseAge: 33,
      phaseOnly: GamePhase.phase2,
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
    // FAZ 3 (41 - 50 Yaş) - Varisler, Yaşlılık
    // =========================================================================

    // 1. Çocuk Doğumu
    GameEvent(
      id: 'p3_cocuk_dogumu',
      title: 'Yeni Bir Kan',
      triggerAge: 41,
      baseAge: 41,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'add_wife',
      excludesFlag: 'uc_cocuk_var',
      priority: 50,
      questionVariations: [
        'Eşin {wife_name} sana sağlıklı bir varis verdi. Ancak sarayda bebeğe yönelik tehditler seziyorsun.',
      ],
      choices: [
        Choice(
          textVariations: ['Çocuğun için özel korumalar tut'],
          statEffects: {'liderlik': 1},
          statLabel: 'Lider/Koruyucu',
          goldEffect: -200,
          setsFlag: 'add_child',
          outcomeText: 'Muhafızlar atandı, gece nöbetleri ikiye çıkarıldı. {wife_name} teşekkür etti — çocuk güvendeydi.',
        ),
        Choice(
          textVariations: ['Tehdit edenleri bul ve ibretlik şekilde infaz et'],
          statEffects: {'vahset': 2},
          statLabel: 'Vahşet',
          setsFlag: 'add_child',
          outcomeText: 'İki kişi bulundu, ibret olsun diye meydan ortasında cezalandırıldı. Çocuğuna dokunanın bedeli ağır.',
        ),
        Choice(
          textVariations: ['Kaderini tanrılara bırak'],
          statEffects: {},
          statLabel: 'Kaderci',
          setsFlag: 'add_child',
          outcomeText: 'Tanrı korusun dediler. Dua ettiler. Çocuk büyüdü — belki şans, belki kader, belki her ikisi.',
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
      requiresFlag: 'ikinci_cocuk_oldu',
      excludesFlag: 'cocuklar_kavgasi_bitti',
      priority: 20,
      questionVariations: [
        'Büyük oğlun {child_name} artık {child_age} yaşında. Güç sarhoşluğuyla senin otoriteni sorguluyor — ve kardeşiyle toprak meselesinde gerginlik dorukta.',
        '{child_name} ({child_age} yaşında) sarayda söz sahibi olmak için seni zorluyor. Kardeşiyle miras meselesinde kopma noktasına gelindi.',
      ],
      choices: [
        Choice(
          textVariations: ['Onu bir düelloya davet et ve gücünü göster'],
          statEffects: {'guc': 1, 'yigitlik': 1},
          statLabel: 'Güç/Yiğit',
          prestigeEffect: 20,
          setsFlag: 'cocuklar_kavgasi_bitti',
          outcomeText: 'Düello kabul edildi. {child_name} geri adım attı. Gücün hâlâ konuşuyor — miras meselesi ertelendi, çözülmedi.',
        ),
        Choice(
          textVariations: ['Saraydan sürgün et'],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Kurnaz',
          tensionEffect: -10,
          setsFlag: 'cocuklar_kavgasi_bitti',
          outcomeText: '{child_name} uzaklaştırıldı. Saray sakinleşti. Ama sürgün edilmiş bir mirasçı, gün gelir geri döner.',
        ),
        Choice(
          textVariations: ['Ona istediği rütbeyi ver'],
          statEffects: {},
          statLabel: 'Boyun Eğme',
          prestigeEffect: -30,
          setsFlag: 'cocuklar_kavgasi_bitti',
          outcomeText: 'Rütbe verildi. {child_name} sustu. Ama diğer çocukların gözünde otorite zedelendi.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 3 — EK OLAYLAR (Yaşlılık, Miras, Aile)
    // =========================================================================

    // Yaşlı Düşmanı Affetmek
    GameEvent(
      id: 'p3_yasli_dusman_af',
      title: 'Geçmişin Kapısı',
      triggerAge: 42,
      baseAge: 42,
      phaseOnly: GamePhase.phase3,
      priority: 35,
      questionVariations: [
        'Yıllar önce toprak kavgasında karşında duran o adamdan mektup geldi. Sesi titremiş gibi yazılmış: "Artık yeterince uzadı. Barış istiyorum." Saçları ağarmış, savaşamaz hâlde olduğunu söylüyorlar.',
        'Habercinin getirdiği mühür seni duraklattı — yıllar önce düşman olduğun adamın arması. Mektup kısa: "Geçmişi bitirmek istiyorum. Seninle konuşmak istiyorum." Ne diyorsun?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Kabul et — geçmiş geçmişte kalsın',
            'Barışı kabul et, mektubu yanıtla',
          ],
          statEffects: {'onur': 2},
          statLabel: 'Affeden',
          prestigeEffect: 15,
          setsFlag: 'eski_dusman_affoldu',
          outcomeText: 'Adam geldi, yaşlanmıştı. Oturdu, konuştu. Giderken elini uzattı. Sıktın. Mirasçıları bunu hatırlayacak — iyi ihtimalle.',
        ),
        Choice(
          textVariations: [
            'Reddet — bazı şeyler affa gelmiyor',
            'Uzlaşma yok',
          ],
          statEffects: {'acimasizlik': 1},
          statLabel: 'Affetmez',
          setsFlag: 'eski_dusman_reddedildi',
          outcomeText: 'Mektup yanıtsız kaldı. Adam ne düşündü bilinmez. Ama çocukları düşmanını öğrendi. Onlar genç — ve zamanlı.',
        ),
        Choice(
          textVariations: [
            '"Neden şimdi?" — araştır, arkasında ne var',
            'Mülk meselesi mi, gerçek barış mı anla',
          ],
          statEffects: {'kurnazlik': 2, 'politik': 1},
          statLabel: 'Temkinli',
          reqStats: {'kurnazlik': 4},
          goldEffect: 300,
          outcomeText: 'Arkasında mülk sorunu varmış. Konuştunuz, anlaştınız. Ne saf barış ne sahte barış — pragmatik bir anlaşma.',
        ),
      ],
    ),

    // Eşin Sadakatsizliği
    GameEvent(
      id: 'p3_es_sadakatsizligi',
      title: 'Gizli Kapı',
      triggerAge: 43,
      baseAge: 43,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'add_wife',
      priority: 45,
      questionVariations: [
        'Bir hizmetçi sana yanlışlıkla bir mektup verdi. Adresi: {wife_name}. Gönderen: tanımadığın bir isim. Ama yazı tarzı, sıcaklığı, o dil — bir askerlik mektubuna benzemiyor.',
        'Sarayın dili uzun süredir fısıldıyor. Bugün bizzat gördün: {wife_name} ayrı bir kapıdan çıktı, arkasından biri. Belki masumdur. Belki değil. Ne yapıyorsun?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Araştır — gerçeği öğren, sonra karar ver',
            'Hizmetçileri konuştur, izlet',
          ],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Araştıran',
          reqStats: {'kurnazlik': 3},
          successChance: 0.7,
          setsFlag: 'es_ihaneti_onaylandi',
          outcomeText: 'Doğruydu. İki yıl. Adam saraydaki bir sipahiydi. Şimdi karar senin.',
          failOutcomeText: 'Araştırdın ama net bir şey çıkmadı. Belki yanılıyorsun. Ya da adam çok dikkatli.',
        ),
        Choice(
          textVariations: [
            'Bilmezden gel — bu bilgi tehlikeli',
            'Gör ama sus, sonra zamanı gelince kullan',
          ],
          statEffects: {},
          statLabel: 'Sessiz',
          setsFlag: 'es_bilgisi_gizli',
          outcomeText: 'Yutkunup geçtin. Ama o mektup hâlâ aklında. İleride bir gün bu kartı açabilirsin — ya da asla açamazsın.',
        ),
        Choice(
          textVariations: [
            'Adamı bul ve yok et — sessizce',
            'Sorun kişiden kaldırılsın',
          ],
          statEffects: {'vahset': 2, 'acimasizlik': 1},
          statLabel: 'Sert Çözüm',
          reqStats: {'vahset': 3},
          tensionEffect: 20,
          outcomeText: 'Adam kayboldu. {wife_name} sordu, cevap vermedin. İkisi de biliyordu. Kimse konuşmadı.',
        ),
      ],
    ),

    // Halk İsyanı Yönetimi
    GameEvent(
      id: 'p3_halk_isyani',
      title: 'Meydandaki Öfke',
      triggerAge: 43,
      baseAge: 43,
      phaseOnly: GamePhase.phase3,
      priority: 30,
      questionVariations: [
        'Topraklarından haber: kasabada halk vergi arabasını yaktı, tahsildarı bağladı. Aylardır artan baskı patladı. Bu kıvılcım büyüyebilir — ne yapıyorsun?',
        'Ellerde meşaleler, seste öfke. Meydanda kalabalık: "Adalet!" diye bağırıyorlar. Yılların tecrübesiyle bakıyorsun — bu bir anın patlaması mı, köklü bir kriz mi?',
        'Habercinin yüzü solgundu: "Efendim, üç köyde aynı anda başladı. Vergi değil artık — bu toprakların yönetiminden şikâyet." Sadece para meselesi değil, bu siyasi.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Askerlerle git, dağıt ve liderleri tutuklat',
            'Güç göster — bu isyanın bedeli olacak',
          ],
          statEffects: {'acimasizlik': 2},
          statLabel: 'Güç',
          tensionEffect: 15,
          setsFlag: 'isyan_kani_var',
          outcomeText: 'İsyan bastırıldı. Liderler zindanda. Ama köyde alevler söndü — içeride değil. Kin toprağa işledi.',
        ),
        Choice(
          textVariations: [
            'Meydana in, halkı bizzat dinle',
            'Şikayetlerini anla, çözüm öner',
          ],
          statEffects: {'liderlik': 2, 'ikna': 2},
          statLabel: 'Dinleyen',
          prestigeEffect: 10,
          setsFlag: 'halk_dinlendi',
          outcomeText: 'İnsanlar şaşırdı — bir general onları dinliyordu. Vergi biraz düşürüldü. Meydanda alkış vardı. Uzun süre hatırlanacak.',
        ),
        Choice(
          textVariations: [
            'İsyan liderini yalnız bırak, gizlice müzakere et',
            'Lideriyle özel konuş, anlaş',
          ],
          statEffects: {'kurnazlik': 2, 'politik': 2},
          statLabel: 'Sessiz Çözüm',
          reqStats: {'kurnazlik': 4},
          outcomeText: 'Gece görüştünüz. Sabah kalabalık dağıldı. Ne oldu kimse bilmez. Ama çözüldü.',
        ),
      ],
    ),

    // Torun Beklentisi
    GameEvent(
      id: 'p3_torun_beklentisi',
      title: 'Dedenin Sabrı',
      triggerAge: 44,
      baseAge: 44,
      phaseOnly: GamePhase.phase3,
      priority: 25,
      requiresFlag: 'add_child',
      questionVariations: [
        'Oğlun evli iki yıl oldu. Henüz torun yok. Eşi genç ve sağlıklı görünüyor. Herkes bekliyor — sen de. Ama o beklentiyi dile getirmeli misin?',
        'Saray kulislerinde fısıltı: "Varis nerede?" Oğlunun evliliği devam ediyor ama bir gelişme yok. Bu bir sorun mu? Nasıl yaklaşacaksın?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Onların meselesi — karışma',
            '"Zaman onların" de, uzak dur',
          ],
          statEffects: {'onur': 1},
          statLabel: 'Saygılı',
          outcomeText: 'Sessiz kaldın. Oğlun bunu fark etti ve memnun oldu. Belki bir gün gelir, belki gelmez. Ama sen baskı yapmadın.',
        ),
        Choice(
          textVariations: [
            '"İkinci eş düşünebilirsiniz" de — nazikçe',
            'Seçeneği sun, zorla değil',
          ],
          statEffects: {'liderlik': 1, 'acimasizlik': 1},
          statLabel: 'Baskılı',
          tensionEffect: 10,
          outcomeText: 'Oğlun sinirlendi, gelini ağladı. İlişki gerildi. Torun meselesi büyük aile krizine döndü.',
        ),
        Choice(
          textVariations: [
            'Hekime danış, bekle — sabır en iyisi',
            'Saray hekimini yönlendir, doğal bırak',
          ],
          statEffects: {},
          statLabel: 'Sabırlı',
          outcomeText: 'Hekim "Zaman lazım" dedi. Beklemeye devam ettin. İki yıl sonra müjde geldi.',
        ),
      ],
    ),

    // Oğlun Sarayda Yükselişi
    GameEvent(
      id: 'p3_ogul_yukselis',
      title: 'Babanın Gölgesi',
      triggerAge: 46,
      baseAge: 46,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'add_child',
      excludesFlag: 'make_king',
      priority: 40,
      questionVariations: [
        'Sarayda fısıltı yayıldı: {lord_name} oğlundan söz etti, "Parlak biri — belki de babadan iyi." Oğlun artık kendi adıyla anılıyor ve bazıları seni değil, onu arıyor.',
        'Bir zafer sonrası — ama bu sefer bayrak oğlunundu. Alkışlar ona, bakışlar sana. Gurur mu hissediyorsun, kaygı mı?',
        'Saray gençleri artık {child_name}\'nin etrafında toplanıyor. "Gençlerin umududur" diyor bazıları. Bu seni hem gururlandırıyor hem de rahatsız ediyor.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Gurur duy, arkasında dur — bu senin mirasın',
            'Başarısı senin başarın, öne çıkmasına yardım et',
          ],
          statEffects: {'onur': 2, 'sadakat': 1},
          statLabel: 'Miras Bırakan',
          prestigeEffect: 15,
          setsFlag: 'ogul_desteklendi',
          outcomeText: 'Oğlun büyüdü. Senin ismini taşıyor ama kendi yolunu çiziyor. Bu tam da istediğin şeydi.',
        ),
        Choice(
          textVariations: [
            'Temkinli ol — henüz vakti değil',
            '"Ben hâlâ buradayım" mesajı ver',
          ],
          statEffects: {'liderlik': 1},
          statLabel: 'Otorite Koruma',
          outcomeText: 'Oğlun anladı — biraz geri çekildi. İlişkiniz gerildi ama hiyerarşi korundu. Fiyatı yüksek.',
        ),
        Choice(
          textVariations: [
            'Oğlunla konuş, ortak strateji belirle',
            'İkili bir güç — baba ve oğul',
          ],
          statEffects: {'liderlik': 2, 'politik': 2},
          statLabel: 'Ortaklık',
          reqStats: {'liderlik': 4},
          prestigeEffect: 20,
          outcomeText: 'Oturdu, konuştunuz. İki nesil, aynı hedef. Saray bu ittifakı fark etti ve hissetti.',
        ),
      ],
    ),

    // KRAL YOLU — OĞLUN YÜKSELİŞİ (make_king gerektirir)
    GameEvent(
      id: 'p3_ogul_yukselis_kral',
      title: 'Veliaht ve Taç',
      triggerAge: 46,
      baseAge: 46,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'make_king',
      excludesFlag: 'ogul_kral_olayi_bitti',
      priority: 42,
      questionVariations: [
        'Divan\'da bir ses yükseldi: "Kral\'ın oğlu artık topraklarında söz sahibi olmak istiyor." {child_name} güçleniyor — bu seni tehdit mi ediyor, yoksa tahtın güvencesi mi?',
        '{child_name} seni ziyarete geldi. "Babam ve Kral olarak bir şey sormak istiyorum" dedi. Gözleri saygılı ama içinde ateş var. "Ne zaman hazır olacağım?" Kral olarak nasıl yanıtlarsın?',
        'Saray danışmanı raporladı: "{child_name} ordu komutanlarıyla özel görüşmeler yapıyor. Taht hamlesi mi, sadakat testi mi? Kral olarak buna nasıl bakıyorsunuz?"',
      ],
      choices: [
        Choice(
          textVariations: ['"Taç zamanla senin olacak — sabret" de, net bir çerçeve sun'],
          statEffects: {'liderlik': 1},
          statLabel: 'Kral Babası',
          prestigeEffect: 20,
          tensionEffect: -5,
          setsFlag: 'ogul_kral_olayi_bitti',
          setsFlag2: 'ogul_desteklendi',
          outcomeText: '{child_name} başını eğdi. "Anlıyorum, efendim." Gözlerinde hem hayal kırıklığı hem de saygı vardı. Sabır öğretti ona — en kıymetli ders bu.',
        ),
        Choice(
          textVariations: ['Bir toprak ver, komutan ilan et — güç testine sok'],
          statEffects: {'liderlik': 2},
          statLabel: 'Fırsat Ver',
          reqStats: {'liderlik': 4},
          goldEffect: -300,
          prestigeEffect: 15,
          setsFlag: 'ogul_kral_olayi_bitti',
          setsFlag2: 'veliaht_toprak_verildi',
          outcomeText: 'Toprak verildi. {child_name} önce şaşırdı, sonra omuzlarını dikleştirdi. Kral adayı olarak ilk sınavı başlıyor.',
        ),
        Choice(
          textVariations: ['"Sen hazır olmadığında hazırlıyorum seni" — özel eğitim başlat'],
          statEffects: {'politik': 1, 'liderlik': 1},
          statLabel: 'Kral Eğitimi',
          goldEffect: -200,
          prestigeEffect: 25,
          tensionEffect: -10,
          setsFlag: 'ogul_kral_olayi_bitti',
          outcomeText: 'Haftalar boyunca divan kararlarını birlikte aldınız. {child_name} sordu, sen cevapladın. Bu süreç sizi yakınlaştırdı — ve onu tahtın gerçek ağırlığına hazırladı.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 3 — EKSİK SENARYOLAR (OLAY 26/27/29)
    // =========================================================================

    // OLAY 26: OĞLUN ASKERE KATILMAK İSTİYOR (Yaş 42–47)
    GameEvent(
      id: 'p3_ogul_askere',
      title: 'Oğlun Kılıç İstiyor',
      triggerAge: 43,
      baseAge: 43,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'add_child',
      excludesFlag: 'ogul_askere_karar_verildi',
      priority: 55,
      questionVariations: [
        '{child_name} kapıyı çalıp içeri girdi. Durumu net anlattı: "Orduya katılmak istiyorum. Savaşmak istiyorum." Gözleri parlıyordu — senin o yaştaki bakışlarına benziyordu.\n\nSavaş meydanının ne olduğunu sen biliyorsun. Karar sende.',
        '"Yeter kadar bekledim" dedi {child_name}. "Beni eğitten sen oldun. Şimdi beni tutuyorsun. Neden?" Cevabı yoktu gerçekten — sadece baba içgüdüsü vardı.',
      ],
      choices: [
        Choice(
          textVariations: ['İzin ver — kılıcını kuşansın, savaşsın'],
          statEffects: {},
          statLabel: 'Serbest Bırak',
          tensionEffect: 5,
          setsFlag: 'ogul_orduda',
          setsFlag2: 'ogul_askere_karar_verildi',
          outcomeText: '{child_name} orduya katıldı. İlk aylar zor geçti. Ama mektuplarında gurur vardı. Sahada öğreniyor.',
        ),
        Choice(
          textVariations: ['"Henüz değil — birkaç yıl daha bekle"'],
          statEffects: {},
          statLabel: 'Beklet',
          tensionEffect: 8,
          setsFlag: 'ogul_askere_karar_verildi',
          outcomeText: '{child_name} geri döndü. Gözlerinde hayal kırıklığı vardı ama itiraz etmedi — şimdilik. Bu karar ertelenmiş, bitmemiş.',
        ),
        Choice(
          textVariations: ['Ordu değil — saray eğitimi ver, diplomat olsun'],
          statEffects: {},
          statLabel: 'Diplomat Yolu',
          goldEffect: -200,
          prestigeEffect: 10,
          setsFlag: 'ogul_diplomat_yolu',
          setsFlag2: 'ogul_askere_karar_verildi',
          outcomeText: 'Saray öğretmenleri, dil dersleri, müzakere eğitimi. {child_name} başta direndi — sonra içindeki yeteneği fark etti. Belki sen haklıydın.',
        ),
      ],
    ),

    // OLAY 27: LORDUN SOYAĞACINI SORDU (Yaş 44–48)
    GameEvent(
      id: 'p3_lordun_soyagaci',
      title: 'Lord Soruyor',
      triggerAge: 45,
      baseAge: 45,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'add_child',
      excludesFlag: 'soyagaci_soru_bitti',
      priority: 50,
      questionVariations: [
        'Sarayda güçlü bir isim seni köşeye çekti: "Kaç çocuğun var? Kim güçlü, kim zayıf? Hizmetimde kim olabilir?" Soyağacını sormak istiyor — ve arkasında bir plan seziyorsun.',
        'Büyük bir şölen sonrası otoriter bir ses kulağına geldi: "Veliahtını gördüm bu gece. İyi biri. Yararlanabilirim ondan." Çocukların hakkında ne söyleyeceksin?',
        'Divan toplantısında {child_name}\'den söz edildi. "Bu çocuk kim olacak?" sorusu havada asılı kaldı. Cevabın senin — ama dikkatli ver.',
      ],
      choices: [
        Choice(
          textVariations: ['Dürüstçe anlat — güçlüsünü öne çıkar'],
          statEffects: {},
          statLabel: 'Açık Sözlü',
          prestigeEffect: 15,
          setsFlag: 'soyagaci_soru_bitti',
          setsFlag2: 'ogul_lorda_verildi',
          outcomeText: '{lord_name} dinledi. Notlar aldı. "Veliahtını sarayda görmek isterim" dedi. Bu bir onur — ve bir kontrol mekanizması.',
        ),
        Choice(
          textVariations: ['Olduğundan güçlü göster — etkilendirici giriş'],
          statEffects: {},
          statLabel: 'Abartı',
          reqStats: {'kurnazlik': 4},
          successChance: 0.65,
          prestigeEffect: 10,
          setsFlag: 'soyagaci_soru_bitti',
          outcomeText: '{lord_name} etkilendi. Ama bu şişirme zamanla sınanacak — çocukların beklentileri karşılayabilecek mi?',
          failOutcomeText: '{lord_name} biraz baktı. "Anladım" dedi kuru bir sesle. Abartmanı fark etti.',
          failSetsFlag: 'lord_guveni_sarsildi',
        ),
        Choice(
          textVariations: ['"Bu benim aile meselemdir" — sınırını koy'],
          statEffects: {},
          statLabel: 'Sınır',
          reqStats: {'onur': 4},
          tensionEffect: 10,
          prestigeEffect: -5,
          setsFlag: 'soyagaci_soru_bitti',
          outcomeText: '{lord_name} duraksadı. Alışılmamış bir cevap. "Anlıyorum" dedi ve geçti. Sınır çizildi — ilişki biraz soğudu ama bağımsızlığın korundu.',
        ),
      ],
    ),

    // OLAY 44 FILLER: SINIRDAKİ GERGİNLİK (Standalone, requiresFlag yok)
    GameEvent(
      id: 'p3_sinir_gerilimi',
      title: 'Sınırda Kıpırdanma',
      triggerAge: 44,
      baseAge: 44,
      phaseOnly: GamePhase.phase3,
      priority: 30,
      questionVariations: [
        'Sınır karakolundan haberci geldi. Karşı topraklardan küçük kuvvetler yaklaşıyor — saldırı değil, yoklama. Sizi test ediyorlar. Tepki vermeyersen cüretleri artar.',
        'Doğu sınırındaki köyden şikâyet: komşu lordun adamları vergi tahsil ediyor. "Senin toprakların" diyor başka, fiilen başka. Bu gerilim büyümeden ne yaparsın?',
      ],
      choices: [
        Choice(
          textVariations: ['Kuvvet gönder — sınırı kapat, mesajı net ver'],
          statEffects: {'guc': 1},
          statLabel: 'Güç Gösterisi',
          goldEffect: -150,
          tensionEffect: 10,
          prestigeEffect: 15,
          outcomeText: 'Kuvvetler konuşlandı. Karşı taraf çekildi. Mesaj aldılar — bu toprak savunulur.',
        ),
        Choice(
          textVariations: ['Elçi gönder — önce diplomatik yol'],
          statEffects: {'ikna': 1, 'politik': 1},
          statLabel: 'Diplomat',
          tensionEffect: -5,
          prestigeEffect: 10,
          outcomeText: 'Elçi döndü: anlaşma sağlandı, sınır hattı netleştirildi. Kan dökülmeden çözüldü.',
        ),
        Choice(
          textVariations: ['Şimdilik gözlemle — büyük hamleler erken'],
          statEffects: {},
          statLabel: 'Bekle',
          tensionEffect: 5,
          outcomeText: 'Bekledin. Karşı taraf bir adım daha attı. Erken müdahale daha ucuz olabilirdi.',
        ),
      ],
    ),

    // OLAY 29: GEÇMİŞTEKİ YALAN ORTAYA ÇIKTI (Yaş 43–49)
    GameEvent(
      id: 'p3_gecmisteki_yalan',
      title: 'Eski Bir Hesap',
      triggerAge: 44,
      baseAge: 44,
      phaseOnly: GamePhase.phase3,
      excludesFlag: 'gecmis_yalan_kapandi',
      priority: 65,
      questionVariations: [
        'Uzak bir şehirden tanımadın biri geldi. Elinde eski belgeler, eski yüzler. Yıllar öncesini biliyor — bir şeyi, bir ihmali, bir yalanı. Saray bunu duyarsa sorun çıkar.\n\nNe kadar süre geçmiş olursa olsun, geçmiş takip eder.',
        'Lord seni köşeye aldı. "Bana doğruyu söyle" dedi. Birisi geçmişten bir şeyi ortaya çıkardı — kervan mı, kadeh mi, bir gece mi? Hesap kapanmamış.',
      ],
      choices: [
        Choice(
          textVariations: ['İnkâr et — zaman aşımına uğramış olayı savun'],
          statEffects: {},
          statLabel: 'İnkâr',
          reqStats: {'kurnazlik': 5},
          successChance: 0.55,
          tensionEffect: 5,
          setsFlag: 'gecmis_yalan_kapandi',
          outcomeText: 'Söz sanatın işe yaradı. Sorular dağıldı. Eski hesap kapandı — ama bu dosya hâlâ bir yerde duruyor.',
          failOutcomeText: 'Yüzünden okundu. Tamamen inanmadılar. Kuşku kaldı — ve bu kuşku büyüyecek.',
          failSetsFlag: 'gecmis_suphe_devam',
        ),
        Choice(
          textVariations: ['"Evet yaptım — ama bakın o günden bu yana ne yaptım"'],
          statEffects: {},
          statLabel: 'Kabullen',
          reqStats: {'liderlik': 4},
          prestigeEffect: 15,
          tensionEffect: -10,
          setsFlag: 'gecmis_yalan_kapandi',
          outcomeText: 'Dürüstlük beklenmedikti. Bir an sessizlik. Sonra {lord_name}: "Bu cesaret ister." Geçmiş kabul edildi — ve geçildi.',
        ),
        Choice(
          textVariations: ['Susup bekle — soruşturma açılmasına izin ver'],
          statEffects: {},
          statLabel: 'Sus',
          tensionEffect: 20,
          setsFlag: 'gecmis_sorusturma',
          outcomeText: 'Sessizliğin yorum oldu. Soruşturma başladı. Saraya kötü hava girdi. Sonucu belirsiz ama gelmesi kesin.',
        ),
      ],
    ),

    // =========================================================================
    // FAZ 3 — SON GÖREV (lordOnly bazlı, 7 ayrı event, yaş 47)
    // =========================================================================

    GameEvent(
      id: 'p3_son_gorev_musakkaan',
      title: 'Kanın Son Emri',
      triggerAge: 47,
      baseAge: 47,
      phaseOnly: GamePhase.phase3,
      lordOnly: LordFaction.musakkaan,
      priority: 40,
      questionVariations: [
        'Yaşlı Musakkaan seni çadırına çağırdı. "Son bir sefer var. Kuzey dağlarındaki isyancı klan bitmeli. Bu işi sen bitirirsin." Gözlerinde yorgunluk değil, öfke var.',
        'Musakkaan\'ın elçisi: "Lord seni bekliyor. Kanlı Kaya Klanı bir yıldır haraç vermiyor, sınırı taciz ediyor. Görev senindir."',
      ],
      choices: [
        Choice(
          textVariations: ['Klanı tamamen yok et — kökünü kurutacaksın', 'Hiç sormadan hepsini süpür'],
          statEffects: {'vahset': 3, 'acimasizlik': 2},
          statLabel: 'Katliamcı',
          prestigeEffect: 30,
          tensionEffect: 20,
          outcomeText: 'Kan dağları kırmızıya boyadı. Musakkaan "İşte bu." dedi. Ama içinde bir şey söndü.',
        ),
        Choice(
          textVariations: ['Sadece liderleri al, geri kalanları sürgüne gönder', 'Başları kes, bedenleri bırak'],
          statEffects: {'liderlik': 2, 'guc': 1},
          statLabel: 'Hesaplı Güç',
          prestigeEffect: 15,
          outcomeText: 'Verimli bir çözüm. Musakkaan tatmin oldu. Hayatta kalanlar yıllarca senden korktular.',
        ),
        Choice(
          textVariations: ['Klana şans ver: haraç teklifi sun, reddederlerse savaş', 'Müzakere dene, olmadı ezcümle başlarsın'],
          statEffects: {'onur': 2, 'onur': 1},
          statLabel: 'Onurlu',
          prestigeEffect: -5,
          outcomeText: 'Klan kabul etti. Musakkaan "Zayıfsın" dedi ama savaş olmadan mesele kapandı.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_son_gorev_kizil',
      title: 'Sadakatin Son Sınavı',
      triggerAge: 47,
      baseAge: 47,
      phaseOnly: GamePhase.phase3,
      lordOnly: LordFaction.kizilSafakUgur,
      priority: 40,
      questionVariations: [
        '{lord_name} seni özel olarak çağırdı. "Seninle ilgili bir ihbar var. Bana karşı örgüt kurduğun söyleniyor. Konuş."',
        'Kızıl Şafak\'ın güvendiği bir muhbir seni suçladı: "Bu adam sadık değil." Lord seninle yüzleşiyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Doğrudan bak ve yemin et: "Benim bütün canım bu sancağa adanmış"', 'Sadakatini ölüme kadar savun'],
          statEffects: {'sadakat': 3, 'liderlik': 1},
          statLabel: 'Sadık Yiğit',
          prestigeEffect: 20,
          outcomeText: '{lord_name} gözlerini dikti, sonra öne eğildi: "Sana inanıyorum." Muhbir hapse atıldı.',
        ),
        Choice(
          textVariations: ['Muhbirin kim olduğunu bulmaya çalış, onu çökert', 'İhbarcıyı bul ve sustur'],
          statEffects: {'kurnazlik': 2, 'politik': 1},
          statLabel: 'Zekice Savunma',
          goldEffect: -300,
          outcomeText: 'Muhbirin bir rakibinin oyuncağı olduğunu kanıtladın. Lord sustu ama şüphe tamamen gitmedi.',
        ),
        Choice(
          textVariations: ['Her şeyi kabul et: "Evet, bazı bağımsız planlar yaptım"', 'Yarı itiraf, yarı özür'],
          statEffects: {'onur': -1, 'politik': 2},
          statLabel: 'Açık Sözlü',
          prestigeEffect: -10,
          outcomeText: 'Lord şaşırdı. Ama dürüstlüğün tuhaf bir saygı doğurdu. Cezalandırılmadın, sadece gözleniyorsun.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_son_gorev_osmaniye',
      title: 'Demir Kale',
      triggerAge: 47,
      baseAge: 47,
      phaseOnly: GamePhase.phase3,
      lordOnly: LordFaction.demirYurekOsmaniye,
      priority: 40,
      questionVariations: [
        'Osmaniye sana bir emir gönderdi: "Doğu Kalesi kuşatma altında. Sen komutansın — ya tutarsın ya altında kalırsın."',
        'Demir Yürek\'in habercisi üç sabah önce geldi. Doğu\'nun son kalesi yüzlerce düşmanla çevrili. Osmaniye seni seçti.',
      ],
      choices: [
        Choice(
          textVariations: ['Sona kadar tut — kaleyi teslim etmeyeceksin', 'Ölene kadar savun'],
          statEffects: {'dayaniklilik': 3, 'onur': 2},
          statLabel: 'Demir Savunucu',
          prestigeEffect: 35,
          successChance: 0.6,
          outcomeText: 'Kırk gün tuttu. Takviye geldi. Kale ayakta, sen de. Osmaniye "İşte demir yürek bu." dedi.',
          failOutcomeText: 'Kale düştü. Yaralı kaçtın. Osmaniye hayal kırıklığını sessizce yuttu.',
        ),
        Choice(
          textVariations: ['Stratejik geri çekil, kaleyi imha ederek terk et', 'Düşmana boş bir yıkıntı bırak'],
          statEffects: {'kurnazlik': 2, 'dayaniklilik': 1},
          statLabel: 'Stratejik',
          outcomeText: 'Kale gitmedi — ama düşmana fayda da sağlamadı. Osmaniye anlayışla karşıladı.',
        ),
        Choice(
          textVariations: ['Düşmanla müzakere et, şerefli teslim ol', 'Kan dökmeden çekil'],
          statEffects: {'onur': -2, 'onur': 1},
          statLabel: 'Teslim',
          prestigeEffect: -25,
          outcomeText: 'Askerler hayatta ama şeref yerde. Osmaniye seni uzun süre çağırmadı.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_son_gorev_ahmet',
      title: 'Miras Devri',
      triggerAge: 47,
      baseAge: 47,
      phaseOnly: GamePhase.phase3,
      lordOnly: LordFaction.gonulcelenAhmet,
      priority: 40,
      questionVariations: [
        'Gönülçelen Ahmet seni özel odasına çağırdı. "Yaşlandım. Güç devri zamanı. Ama rakiplerim çok. Beni bu geçişte koruyacak biri lazım — sen."',
        'Ahmet\'in planı hazır: emekli olacak, seni kilit bir konuma oturtacak. Ama iki rakip lord bu devri baltalamak için harekete geçmiş.',
      ],
      choices: [
        Choice(
          textVariations: ['Rakip lordların planlarını önceden öğren ve çökert', 'İstihbarat topla, planı boşa çıkar'],
          statEffects: {'kurnazlik': 3, 'politik': 2},
          statLabel: 'Gölge Usta',
          goldEffect: -500,
          outcomeText: 'Her hamleleri önceden biliyordun. Devir sorunsuz tamamlandı. Ahmet "Sen benden daha iyi bir Ahmet\'sin" dedi.',
        ),
        Choice(
          textVariations: ['Rakip lordlarla açıkça müzakere et, uzlaşma zemini bul', 'Masada çöz, silahla değil'],
          statEffects: {'ikna': 2, 'politik': 2},
          statLabel: 'Diplomat',
          prestigeEffect: 20,
          outcomeText: 'Güç devri kabul gördü. Rakipler razı edildi — biraz ödün verdin ama kan akmadı.',
        ),
        Choice(
          textVariations: ['Rakip lordları tehdit et: ya anlaşırsınız ya savaşırsınız', 'Güç dili konuş'],
          statEffects: {'liderlik': 2, 'vahset': 1},
          statLabel: 'Güç Dili',
          tensionEffect: 25,
          outcomeText: 'Rakipler çekildiler — ama kin beslediler. Devir tamamlandı, düşman sayın arttı.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_son_gorev_mehmet',
      title: 'Son Çılgın Sefer',
      triggerAge: 47,
      baseAge: 47,
      phaseOnly: GamePhase.phase3,
      lordOnly: LordFaction.deliMehmet,
      priority: 40,
      questionVariations: [
        'Deli Mehmet kontrolden çıktı. Krallığa karşı açık isyan ilan etti — seni de yanına çekmeye çalışıyor: "Benimle gel, tarih yapalım!"',
        'Mehmet\'in gözleri ateş, sesi delilik: "Bu saray çürüdü. Ben yıkıyorum. Yanımda mısın?"',
      ],
      choices: [
        Choice(
          textVariations: ['İsyana katıl — Mehmet haklı, saray çürük', 'Çılgına uyu, kaosa atla'],
          statEffects: {'yigitlik': 3, 'kaos': 2},
          statLabel: 'İsyancı',
          tensionEffect: 40,
          successChance: 0.5,
          outcomeText: 'İsyan başarılı oldu. Saray sarsıldı. Sen ve Mehmet efsane oldunuz.',
          failOutcomeText: 'İsyan ezildi. Mehmet kaçtı. Sen yaralı, kaçak ve sürgündesin.',
          failSetsFlag: 'isyan_basarisiz',
        ),
        Choice(
          textVariations: ['Mehmet\'i durdurmaya çalış, seni de götürmesin', 'Çılgınlığını fren yap'],
          statEffects: {'liderlik': 2, 'ikna': 1},
          statLabel: 'Frenleyici',
          prestigeEffect: 10,
          outcomeText: 'Mehmet\'i zor da olsa yavaşlattın. İsyan küçük çaplı kaldı. Seni hem Mehmet hem saray seviyor.',
        ),
        Choice(
          textVariations: ['Mehmet\'i terk et, saraya bildir', 'Hain mi olacaksın? Evet.'],
          statEffects: {'zalimlik': 1, 'kurnazlik': 2},
          statLabel: 'İhbarcı',
          goldEffect: 2000,
          prestigeEffect: -15,
          outcomeText: 'Mehmet yakalandı. Para ve terfi kazandın. Ama aynaya bakmak güçleşti.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_son_gorev_yigit',
      title: 'Zalimin Teklifi',
      triggerAge: 47,
      baseAge: 47,
      phaseOnly: GamePhase.phase3,
      lordOnly: LordFaction.yigitKralKatili,
      priority: 40,
      questionVariations: [
        'Yiğit Kral Katili sana beklenmedik bir teklif yaptı: "Güvendiğim biri var — ama artık engel. Onu sen kaldıracaksın."',
        'Lord seni gece çağırdı. Oda boş, kapılar kapalı. "Bir görev var. Kirli ama zorunlu. Yapabilir misin?"',
      ],
      choices: [
        Choice(
          textVariations: ['Görevi kabul et — bu dünyada ellerin temiz kalmaz', 'Kirli işi yap, lordun seni ödüllendirir'],
          statEffects: {'zalimlik': 3, 'acimasizlik': 1},
          statLabel: 'Zalim Alet',
          prestigeEffect: 25,
          goldEffect: 2000,
          outcomeText: 'İş bitti. Lord memnun. Sen de artık onun en derin sırrını taşıyorsun — bu seni hem değerli hem tehlikeli kılıyor.',
        ),
        Choice(
          textVariations: ['Reddet ama sırrı sakla', 'Hayır de ama konuşma'],
          statEffects: {'onur': 2, 'liderlik': 1},
          statLabel: 'Onurlu Red',
          prestigeEffect: -10,
          outcomeText: 'Lordun yüzü karardı. Ama sırrını tuttuğun için seni öldürmedi. Aranız soğudu ama devam etti.',
        ),
        Choice(
          textVariations: ['Görevi kabul et görün, ama hedefi uyar ve kaçmasını sağla', 'Sahte itaat — kurbanı kurtar'],
          statEffects: {'kurnazlik': 3, 'onur': 2},
          statLabel: 'İkiyüzlü Kahraman',
          tensionEffect: 30,
          successChance: 0.55,
          outcomeText: 'Hedef kaçtı. Lord asla anlamadı. Sen her iki tarafın da sırrını taşıyorsun.',
          failOutcomeText: 'Plan deşifre oldu. Lord önce öfkeyle baktı, sonra "Cesaretini takdir ediyorum" dedi. Ama artık gözünün üzerindessin.',
        ),
      ],
    ),

    GameEvent(
      id: 'p3_son_gorev_emir',
      title: 'Kandan Gelen Hesap',
      triggerAge: 47,
      baseAge: 47,
      phaseOnly: GamePhase.phase3,
      lordOnly: LordFaction.kankusturanEmir,
      priority: 40,
      questionVariations: [
        'Kankusturan Emir seni dinledi, sonra kalktı. "Yirmi yıldır bekleyen bir hesap var. Şimdi zamanı. Seninle mi gideyim?"',
        'Emir\'in gözü kanlı ama sesi buz gibi sakin: "Eski bir düşmanım var. Hâlâ nefes alıyor. Bu kabul edilemez. Yardım edecek misin?"',
      ],
      choices: [
        Choice(
          textVariations: ['Emirle birlikte git — bu hesabı kapatmak vicdanını rahatlatacak', 'Hep birlikte son hesap'],
          statEffects: {'acimasizlik': 2, 'hirs': 1, 'vahset': 1},
          statLabel: 'Sadık Cellat',
          prestigeEffect: 20,
          tensionEffect: 15,
          outcomeText: 'Hesap kapandı. Emir "İyi iş." dedi. Bu onun dilinde "Teşekkür ederim" demek.',
        ),
        Choice(
          textVariations: ['Emire destek ver ama kendin kirletme elini', 'Planla, ama uygulatma'],
          statEffects: {'kurnazlik': 2, 'hirs': 1},
          statLabel: 'Stratejist',
          outcomeText: 'Planlama senin, uygulama başkası. Emir kabul etti. Eller temiz, sonuç aynı.',
        ),
        Choice(
          textVariations: ['Bu hesabı gün yüzüne çıkar — resmi dava aç', 'Adalete teslim et, değil kana'],
          statEffects: {'onur': 3, 'politik': 1},
          statLabel: 'Onurlu Muhalif',
          prestigeEffect: 10,
          tensionEffect: -10,
          outcomeText: 'Emir şaşırdı. "Kanun mu?" dedi, sonra güldü. Ama saygı duydu. Hesap yasal yoldan kapandı — çok daha yavaş, çok daha temiz.',
        ),
      ],
    ),

    // =========================================================================
    // DÜNYA DURUMU REAKTİF EVENTLER (world_ flaglarına bağlı, generic — tekrar eder)
    // =========================================================================

    // Lord kazandı — oyuncuya yansıma
    GameEvent(
      id: 'generic_world_lord_won_war',
      title: 'Zafer Haberi',
      triggerAge: 22,
      baseAge: 22,
      requiresFlag: 'lord_won_war',
      priority: 200,
      questionVariations: [
        '{lord_name} büyük savaşı kazandı! Yeni topraklar ele geçirildi. Senden bu zaferden pay almanı bekliyor — nasıl değerlendiriyorsun?',
        'Haberler geldi: {lord_name} rakibini ezdi, toprakları genişledi. Zafer şöleni düzenleniyor — rolün ne olacak?',
      ],
      choices: [
        Choice(
          textVariations: ['Zaferin öncü kuvvetinde bulunduğunu ilan et, şöhreti al', 'Savaş kahramanı payesi iste'],
          statEffects: {'liderlik': 2, 'yigitlik': 1},
          statLabel: 'Şöhret',
          prestigeEffect: 25,
          outcomeText: '{lord_name} seni onurlandırdı. İsmini duymayanlar kalmadı.',
        ),
        Choice(
          textVariations: ['Fethedilen topraklardan yönetim görevi talep et', 'Yeni toprakta yetki iste'],
          statEffects: {'politik': 2, 'liderlik': 1},
          statLabel: 'Toprak Yönetimi',
          goldEffect: 1000,
          outcomeText: 'Yeni toprakların bir köşesine atandın. Gelir akıyor, sorumluluk da.',
        ),
        Choice(
          textVariations: ['Zaferden pay almak yerine bir sonraki savaş için hazırlan', 'Alçakgönüllü kal, güçlen'],
          statEffects: {'dayaniklilik': 1, 'onur': 2},
          statLabel: 'Mütevazı',
          outcomeText: 'Sessiz kaldın. Ama bu güçten mi, yoksa korkudan mı bilinmez.',
        ),
      ],
    ),

    // Lord kaybetti — kriz
    GameEvent(
      id: 'generic_world_lord_lost_war',
      title: 'Yenilgi Haberi',
      triggerAge: 22,
      baseAge: 22,
      requiresFlag: 'lord_lost_war',
      priority: 200,
      questionVariations: [
        '{lord_name} savaşı kaybetti. Toprak gitti, prestij düştü. Saray karamsarlık içinde. Sen ne yapıyorsun?',
        'Yenilgi haberi geldi. {lord_name} zayıfladı. Çevreden akrepler toplanmaya başladı. Sadık mı kalırsın?',
      ],
      choices: [
        Choice(
          textVariations: ['Lordun yanında dur, yeniden toparlanmasına yardım et', 'Sadakatini pekiştir'],
          statEffects: {'sadakat': 3, 'liderlik': 1},
          statLabel: 'Sadık',
          prestigeEffect: 15,
          outcomeText: '{lord_name} seni "son sadık adam" diye andı. Bu kriz sizi birbirinize bağladı.',
        ),
        Choice(
          textVariations: ['Yenilginin faturasını lordun rakiplerine kes, onları suçla', 'İç düşman ara, suçu dağıt'],
          statEffects: {'kurnazlik': 2, 'politik': 1},
          statLabel: 'Manipülatör',
          outcomeText: 'Birkaç isim karalandı. {lord_name} suçu başkasına yükledi. Sen fırsatçı birisin ama işe yarıyorsun.',
        ),
        Choice(
          textVariations: ['Durumu değerlendir — lord düşerse sıradaki hamle ne?', 'Planını yap, sadakatini sorgulamaya başla'],
          statEffects: {'kurnazlik': 1, 'hirs': 2},
          statLabel: 'Hesaplı',
          tensionEffect: 10,
          outcomeText: 'Gözlerin lordun arkasındaki fırsatlara kaydı. Henüz hareket yok ama düşünüyorsun.',
        ),
      ],
    ),

    // Lordun savaşta olması — katılım kararı
    GameEvent(
      id: 'generic_world_lord_at_war',
      title: 'Savaş Kapıda',
      triggerAge: 23,
      baseAge: 23,
      requiresFlag: 'world_lord_at_war',
      priority: 180,
      questionVariations: [
        '{lord_name} savaşa girdi. Cephe hattından haberler karışık. Senden aktif görev bekliyor mu?',
        'Savaş tamburları çalıyor. {lord_name} rakibiyle kapışıyor. Nerede duruyorsun?',
      ],
      choices: [
        Choice(
          textVariations: ['Ön cepheye git, savaşın içinde ol', 'Birinci hatta savaş'],
          statEffects: {'guc': 2, 'yigitlik': 2, 'dayaniklilik': 1},
          statLabel: 'Savaşçı',
          tensionEffect: 20,
          successChance: 0.7,
          outcomeText: 'Savaşa girdin. Kan aktı, ama ayaktasın. Şöhretin büyüdü.',
          failOutcomeText: 'Ağır yaralandın. Savaşın geri kalanını izleyerek geçirdin.',
          failSetsFlag: 'savas_yarali',
        ),
        Choice(
          textVariations: ['Lojistik ve ikmal hattını yönet, arka cephe güçlü olsun', 'İkmal ve strateji üstlen'],
          statEffects: {'liderlik': 2, 'politik': 1},
          statLabel: 'Stratejist',
          outcomeText: 'Ön cephede olmadın ama savaşı kazandıran senin ikmaliniydi. {lord_name} bunu biliyor.',
        ),
        Choice(
          textVariations: ['Savaşa girmeden izle, kaybederse hasar görmemiş olursun', 'Bekle ve gör'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Çekimser',
          prestigeEffect: -15,
          outcomeText: 'Kenarda kaldın. Kimse seni suçlamadı ama kimse de sormadı neredeydin diye.',
        ),
      ],
    ),

    // Kıta çöküyor — kaos senaryosu
    GameEvent(
      id: 'generic_world_kita_kaos',
      title: 'Kıta Yarılıyor',
      triggerAge: 45,
      baseAge: 45,
      requiresFlag: 'world_multiple_lords_dead',
      priority: 150,
      questionVariations: [
        'Üç lord artık yok. Haritalar yeniden çiziliyor. Eski düzen dağıldı. Bu kaostan ne çıkarıyorsun?',
        'Saray boşaldı, lordlar düştü. Kıta kaderine terk edildi. Sen hâlâ ayaktasın — bu avantajı nasıl kullanırsın?',
      ],
      choices: [
        Choice(
          textVariations: ['Boşluğu doldur — kendi topraklarını genişlet', 'Bağımsız güç ol'],
          statEffects: {'liderlik': 3, 'hirs': 2},
          statLabel: 'Fırsatçı Lider',
          prestigeEffect: 30,
          tensionEffect: 25,
          outcomeText: 'Düşen lordların topraklarından pay aldın. Artık küçük bir güçsün.',
        ),
        Choice(
          textVariations: ['Hayatta kalan lordları bir araya getir, düzeni yeniden kur', 'Eski düzeni restore et'],
          statEffects: {'politik': 3, 'ikna': 2},
          statLabel: 'Düzen Kurucu',
          prestigeEffect: 25,
          outcomeText: 'Lordları aynı masaya oturtmak mucize gibiydi. Ama yaptın. İstikrar senin eserindir.',
        ),
        Choice(
          textVariations: ['Kaosun derinleşmesini izle, en güçlü kazansın', 'Akrep gibi bekle'],
          statEffects: {'kurnazlik': 2, 'vahset': 1},
          statLabel: 'Kaostan Beslenen',
          outcomeText: 'Kan aktı, güçlüler güçlendi. Sen de aralarında sessizce büyüdün.',
        ),
      ],
    ),

    // Lord güçlenince — prestij kıskançlığı
    GameEvent(
      id: 'generic_world_lord_strong',
      title: 'Güçlü Lordun Gölgesi',
      triggerAge: 30,
      baseAge: 30,
      requiresFlag: 'world_lord_strong',
      priority: 80,
      questionVariations: [
        '{lord_name} bölgenin en güçlü ismi. Diğer lordlar kıskançlıkla bakıyor. Sen bu güce yakın duruyorsun — bu seni hedef yapabilir.',
        '{lord_name}\'in gücü dorukta. Rakip lordlar birleşebilir. Senden sadakat değil, sadakat kanıtı isteniyor.',
      ],
      choices: [
        Choice(
          textVariations: ['Lordunun gücünü alenen destekle, rakiplere meydan oku', 'Lordunun güç gösterisinde öne çık'],
          statEffects: {'sadakat': 2, 'yigitlik': 1},
          statLabel: 'Sadık Güç',
          tensionEffect: 15,
          outcomeText: 'Rakipler geri adım attı. {lord_name} sana borçlu.',
        ),
        Choice(
          textVariations: ['Sessiz kal — lordunun gücü zaten konuşuyor', 'Gerekli değilsin, izle'],
          statEffects: {'politik': 1},
          statLabel: 'Sessiz Destek',
          outcomeText: 'Hiçbir şey yapmadın. Ama lordun güçlüyken hiçbir şey yapmamak da bir tercihtir.',
        ),
        Choice(
          textVariations: ['Rakip lordlarla gizli temas kur — güç dengesini koru', 'Dengeleri kollayan ol'],
          statEffects: {'kurnazlik': 3, 'politik': 1},
          statLabel: 'Denge Ustası',
          tensionEffect: 10,
          outcomeText: 'Her iki tarafta da bağlantın var. Tehlikeli ama karlı bir konum.',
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
          textVariations: [
            'Köye gir, yakıp yıkarak herkesi sindirdir',
            'Acımasızca cezalandır — kimse ağzını açamasın',
          ],
          statEffects: {'vahset': 2, 'guc': 1},
          statLabel: 'Vahşet/Güç',
          prestigeEffect: 20,
          tensionEffect: 10,
          outcomeText: 'Köyün yarısı külü olduğunda Musakkaan haberi aldı. "İşte bu" dedi. Ama o köyün çocukları büyüyünce seni unutmayacak.',
        ),
        Choice(
          textVariations: [
            'Sadece köy reisini idam et, gerisine dokunma',
            'Lideri ortada öldür, kalanları bırak',
          ],
          statEffects: {'liderlik': 1, 'acimasizlik': 1},
          statLabel: 'Lider/Acımasız',
          prestigeEffect: 10,
          outcomeText: 'Reis meydanda asıldı. Köylüler haracı getirdi. Kanlı ama hesaplı. Musakkaan başını salladı.',
        ),
        Choice(
          textVariations: [
            'Köylüleri dinle, haracı azalt',
            'Çözüm bul, onları müttefik yap',
          ],
          statEffects: {'onur': 1, 'ikna': 1},
          statLabel: 'Merhamet/İkna',
          prestigeEffect: -10,
          outcomeText: 'Köylüler haracı kabul etti ama Musakkaan duyduğunda surat ekşitti. "Bana şefkat değil sonuç lazım" dedi.',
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
          textVariations: [
            'Sert bir konuşmayla disiplini yeniden tesis et',
            'Kışlaya gir, bağıra bağıra düzeni kur',
          ],
          statEffects: {'liderlik': 2, 'sadakat': 1},
          statLabel: 'Liderlik/Sadakat',
          prestigeEffect: 25,
          outcomeText: 'Sesini kırdın, duvarları titretti. Askerler sustu, sonra doğruldu. Uğur duyduğunda "İşte adam" dedi.',
        ),
        Choice(
          textVariations: [
            'Her askerle tek tek konuş, morallerini düzelt',
            'Onları dinle, sonra harekete geçir',
          ],
          statEffects: {'ikna': 2, 'sadakat': 1},
          statLabel: 'İkna/Sadakat',
          prestigeEffect: 15,
          outcomeText: 'Çadır çadır dolaştın. Her asker seninle konuştu. Sabaha karşı birliğin yeniden yürümeye hazırdı.',
        ),
        Choice(
          textVariations: [
            'Göstermelik bir konuşma yap, işi bitmiş say',
            'Kendi çıkarını gözet, görünürde toparla',
          ],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Kurnaz',
          goldEffect: 150,
          prestigeEffect: -5,
          outcomeText: 'Nutuk atıldı, askerler nazik alkışladı. Ama gözlerindeki moralsizlik geçmedi. Uğur sonucu görünce kaşlarını çattı.',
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
          textVariations: [
            'Geçidi sonuna kadar tut, bir adım geri atma',
            'Emrin gereği orada dikilip kal',
          ],
          statEffects: {'dayaniklilik': 3, 'onur': 2},
          statLabel: 'Dayanıklı/Onur',
          prestigeEffect: 30,
          outcomeText: 'Üç gün üç gece tuttu. Son saat takviye geldi. Osmaniye gelip seni gördüğünde tek kelime söyledi: "Demir."',
        ),
        Choice(
          textVariations: [
            'Savunmak yerine öncü baskın düzenle',
            'Düşmanı geçide gelmeden durdur',
          ],
          statEffects: {'yigitlik': 2, 'guc': 1},
          statLabel: 'Yiğit/Güç',
          prestigeEffect: 15,
          outcomeText: 'Geçitten önce ormanda yakaladın onları. Sürpriz baskın işe yaradı. Geçit hâlâ senin.',
        ),
        Choice(
          textVariations: [
            'Kısmen tut, yardım bekle',
            'Stratejik çekilme uygula',
          ],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Kurnaz',
          prestigeEffect: -15,
          outcomeText: 'Geçit yarısı elde kaldı. Yardım geldi ama Osmaniye hayal kırıklığını yüzünden gizleyemedi.',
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
          textVariations: [
            'Lonca içine casus yerleştir, içten parçala',
            'Yanlış bilgi yay, üyeler arasına nifak sok',
          ],
          statEffects: {'kurnazlik': 2, 'politik': 2},
          statLabel: 'Kurnaz/Politik',
          prestigeEffect: 20,
          outcomeText: 'İki ay içinde lonca başkanıyla yardımcısı birbirine düştü. Üçüncü ayda lonca dağıldı. Ahmet "Bunu nasıl yaptın?" diye sordu — sadece güldün.',
        ),
        Choice(
          textVariations: [
            'Lonca başkanını rüşvetle satın al',
            'Ona iyi bir teklif ver, gerisi kendiliğinden çözülür',
          ],
          statEffects: {'ikna': 1, 'kurnazlik': 1},
          statLabel: 'İkna/Kurnaz',
          goldEffect: -300,
          prestigeEffect: 15,
          outcomeText: 'Başkan teklifi aldı, gülümsedi ve ertesi gün loncayı kapattı. Ahmet gözlerini kıstı: "Pahalı ama temiz."',
        ),
        Choice(
          textVariations: [
            'Hileli oyunlar oynamam — açıkça rekabet et',
            'Görevi reddedip şeffaf davran',
          ],
          statEffects: {'onur': 1},
          statLabel: 'Onur',
          prestigeEffect: -15,
          outcomeText: 'Ahmet gülümsedi ama gözleri gülmüyordu. "Erdem güzel bir şey. Ama bana pahalıya mal oldu." dedi.',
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
          textVariations: [
            'Emre uy — gece gidip köyü ateşe ver',
            'Mehmet\'in dediğini yap, sonucu düşünme',
          ],
          statEffects: {'vahset': 2, 'kaos': 2},
          statLabel: 'Vahşet/Kaos',
          prestigeEffect: 25,
          tensionEffect: 20,
          outcomeText: 'Alevler geceyi aydınlattı. Mehmet uzaktan bakıp güldü. "İşte gerçek anarşi bu!" Sen o geceyi uzun süre unutamadın.',
        ),
        Choice(
          textVariations: [
            'Köye git ama ateş yakma, sadece gözle',
            'Görünürde itaat et ama zarar verme',
          ],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Kurnaz',
          prestigeEffect: 5,
          outcomeText: 'Köy yanmadı. Sabah Mehmet sordu: "Yaktın mı?" — "Evet" dedin. Yalanın tuttu. Şimdilik.',
        ),
        Choice(
          textVariations: [
            'Emri reddet — bu masumları yakmaktır',
            'Mehmet\'e karşı gel',
          ],
          statEffects: {'onur': 2, 'onur': 1},
          statLabel: 'Merhamet/Onur',
          prestigeEffect: -20,
          tensionEffect: 15,
          outcomeText: 'Mehmet önce kızdı, sonra güldü. "İlginçsin sen." dedi. Bir şey olmadı — ama Mehmet bunu unutmadı.',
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
          textVariations: [
            'Emri yerine getir — lordu ortadan kaldır',
            'Suikastı sessizce organize et',
          ],
          statEffects: {'zalimlik': 2, 'liderlik': 1},
          statLabel: 'Zalim/Lider',
          prestigeEffect: 30,
          tensionEffect: 10,
          setsFlag: 'lord_yigit_ozel_yapildi',
          outcomeText: 'İş bitti. Yiğit Kral Katili elini omzuna koydu: "Şimdi gerçekten benim adamımsın." İçinde bir kapı kapandı.',
        ),
        Choice(
          textVariations: [
            'Lordu öldürme, sürgüne gönder',
            'Toprağından uzaklaştır ama canına kıyma',
          ],
          statEffects: {'kurnazlik': 2},
          statLabel: 'Kurnaz',
          prestigeEffect: 10,
          tensionEffect: 15,
          outcomeText: 'Lord sürgüne gitti. Yiğit Kral Katili razı olmadı ama ses çıkarmadı. "Şimdilik" diye geçirdi aklından.',
        ),
        Choice(
          textVariations: [
            'Lordu uyar ve kaçmasına izin ver',
            'Emri reddet, lordun kaçışına göz yum',
          ],
          statEffects: {'onur': 1, 'onur': 1},
          statLabel: 'Onur/Merhamet',
          prestigeEffect: -20,
          outcomeText: 'Lord kaçtı. Yiğit Kral Katili duyduğunda yüzü dondu. Uzun süre sana bakmadı.',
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
          textVariations: [
            'Her şeyi al — direnenlerden zorla kopar',
            'Emri harfiyen uygula, fazlasını da al',
          ],
          statEffects: {'acimasizlik': 2, 'hirs': 2},
          statLabel: 'Acımasız/Hırs',
          goldEffect: 600,
          prestigeEffect: 20,
          tensionEffect: 20,
          outcomeText: 'Köyler titredi. Hazine doldu. Emir gelen rakamları gördü ve tek kelime söyledi: "Yeterli."',
        ),
        Choice(
          textVariations: [
            'Sadece hakkını al, fazlasına karışma',
            'Adil davran ve insanlara dokunma',
          ],
          statEffects: {'onur': 1, 'dayaniklilik': 1},
          statLabel: 'Onur/Dayanıklı',
          goldEffect: 250,
          prestigeEffect: 5,
          outcomeText: 'Az topladın ama kan dökmedin. Emir sayıları gördü, suratını astı — ama seni görevden almadı.',
        ),
        Choice(
          textVariations: [
            'Fazla al ama farkı cebe at',
            'Bir kısmını kendine sakla',
          ],
          statEffects: {'hirs': 2, 'kurnazlik': 1},
          statLabel: 'Hırs/Kurnaz',
          goldEffect: 800,
          prestigeEffect: -10,
          tensionEffect: 5,
          outcomeText: 'Emir\'e doğru rakam gitti, sana yanlış rakam kaldı. Fark sene sonunda anlaşılabilir. Şimdilik cebinde.',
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
      requiresFlag: 'world_lord_at_war',
      priority: 20,
      questionVariations: [
        'Ulak soluk soluğa geldi: "{lord_name} yaraldı, ağır." Muharebede kılıç yemiş — sağ bacağı, sol kolu. Adamları komuta için sana bakıyor. Sen ne yaparsın?',
        'Kamp ateşinin önünde oturuyordun. Atlı bir haberci durdu: "{lord_title} düştü. Cephede kaos var. Herkes ne olacağını soruyor." Karar senin.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Her şeyi bırak, lorduna koş',
            'Hemen at sırtına bin, yanına git',
          ],
          statEffects: {'sadakat': 2, 'onur': 1},
          statLabel: 'Sadakat/Merhamet',
          prestigeEffect: 15,
          outcomeText: '{lord_name} seni gördüğünde gözleri parladı. "Geleceğini biliyordum" dedi. Bu an ikisini de değiştirdi.',
        ),
        Choice(
          textVariations: [
            'Durumu fırsata çevir — zayıflıkken müzakere et',
            'Lordun zayıf anını kullan',
          ],
          statEffects: {'kurnazlik': 1, 'hirs': 1},
          statLabel: 'Kurnaz/Hırs',
          goldEffect: 100,
          outcomeText: 'Birkaç taviz kopardın. {lord_name} iyileştiğinde bunları hatırladı — ve seni farklı gözle izlemeye başladı.',
        ),
        Choice(
          textVariations: [
            'Bir hekim gönder ve bekle',
            'Tedaviyi uzaktan yönet',
          ],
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
      requiresFlag: 'world_lord_at_war',
      priority: 25,
      questionVariations: [
        '{lord_name} dört bir yandan sıkıştırıldı. Müttefikleri birer birer kaçıyor, hazinesi eriyor. Bu düşüşü durdurabilecek tek kişi sen misin?',
        'Haberciler peş peşe geliyor: {lord_title} karşı bir koalisyon oluştu. Lordun elde ne varsa kaybediyor. Sana bakıyorlar.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Hızla yardıma koş — lordun arkasında dur',
            'Sadakatini kanıtla, yanında ol',
          ],
          statEffects: {'sadakat': 3, 'liderlik': 1},
          statLabel: 'Sadakat/Lider',
          prestigeEffect: 25,
          outcomeText: '{lord_name} baskıyı atlattı. Savaş bitmedi ama seni gördüğünde omzuna vurdu: "Hâlâ buradasın." Bu sözler yeterliydi.',
        ),
        Choice(
          textVariations: [
            'İzle, lord düşerse sıradaki adıma bak',
            'Hareketsiz kal, rüzgarın yönüne bak',
          ],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Bekle/Gör',
          setsFlag: 'chain_lordsuz',
          setsFlag2: 'lordsuz_kaldı',
          outcomeText: '{lord_name} düştü. Ve sen oradaydın — ama yanında değildin. Bu farkı herkes gördü.',
        ),
        Choice(
          textVariations: [
            'Fırsatı kolla — lord düşünce üstüne at',
            'Lordun zayıflığından kazan',
          ],
          statEffects: {'hirs': 2, 'zalimlik': 1},
          statLabel: 'Fırsatçı',
          setsFlag: 'chain_lordsuz',
          setsFlag2: 'lordsuz_kaldı',
          outcomeText: 'Lord devrilirken sen topraklarının bir köşesini koparttın. İhanet mi? Evet. Ama işe yaradı.',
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
          textVariations: [
            'Başka bir lorda biat et — en güçlüsünü seç',
            'Hızla yeni bir efendi bul',
          ],
          statEffects: {'politik': 1, 'kurnazlik': 1},
          statLabel: 'Politik/Kurnaz',
          prestigeEffect: -5,
          clearsFlag: 'chain_lordsuz',
        ),
        Choice(
          textVariations: [
            'Bağımsız kal, kendi kaderine hükmet',
            'Kimseye boyun eğme',
          ],
          statEffects: {'yigitlik': 2, 'onur': 1},
          statLabel: 'Yiğit/Onur',
          tensionEffect: 20,
          clearsFlag: 'chain_lordsuz',
        ),
        Choice(
          textVariations: [
            'Düşmüş lordun mallarına el at',
            'Mirasını ve toprağını al',
          ],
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
      requiresFlag: 'world_lord_at_war',
      priority: 30,
      questionVariations: [
        '{lord_name} kış ortasında bir sefer emri verdi. Askerlerin donacak.',
        'Kar fırtınasında ilerleme emri. Askerler moralsiz — ne yapacaksın?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Emre uy, soğuğa rağmen ilerle',
            'Askerleri motive et ve yürüyüşe geç',
          ],
          statEffects: {'liderlik': 2, 'dayaniklilik': 1},
          statLabel: 'Lider/Dayanıklı',
          setsFlag: 'chain_kis',
          setsFlag2: 'kis_yola_cikti',
          tensionEffect: 10,
        ),
        Choice(
          textVariations: ['İlkbahara kadar bekle, bahane üret', 'Emri ertele'],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Kurnaz',
          prestigeEffect: -15,
        ),
        Choice(
          textVariations: [
            'Erzak ve kürk temin et, yavaş ilerle',
            'Hazırlıklı çık, seferi uzat',
          ],
          statEffects: {'onur': 1, 'liderlik': 1},
          statLabel: 'Onur/Lider',
          setsFlag: 'chain_kis',
          setsFlag2: 'kis_yola_cikti',
          goldEffect: -150,
        ),
      ],
    ),

    // Kış Seferi Zinciri — Aşama 2: Yolda Saldırı
    GameEvent(
      id: 'p1_kis_pusu',
      title: 'Kar Altında Pusu',
      triggerAge: 27,
      baseAge: 27,
      chainGroup: 'chain_kis',
      requiresFlag: 'kis_yola_cikti',
      priority: 100,
      questionVariations: [
        'Kar fırtınasında yolu yitirdiniz. Öncü kol birden geri koştu: "Pusu var! İleriden ok yağıyor!"',
        'Sarp geçitte birden her taraftan çığlık ve ok sesi. Düşman bu zamanlamayı iyi hesaplamış — kış ortasında mahsur kaldınız.',
      ],
      choices: [
        Choice(
          textVariations: ['Karşı taarruza geç, düşmanı ormandan kovала', 'Hızlı taarruzla pusuyu boz'],
          statEffects: {'guc': 2, 'liderlik': 1},
          statLabel: 'Saldırgan',
          tensionEffect: 20,
          setsFlag2: 'kis_carpismaya_girdi',
          successChance: 0.7,
          outcomeText: 'Düşman geri çekildi. Kayıplar var ama yolu açtın.',
          failOutcomeText: 'Taarruz bozguna uğradı. Geri çekilmek zorunda kaldın. Askerler isyan eşiğinde.',
          failSetsFlag: 'kis_carpismaya_girdi',
        ),
        Choice(
          textVariations: ['Savunma pozisyonu al, gece geçmesini bekle', 'Siperine çekil, sabahı bekle'],
          statEffects: {'dayaniklilik': 2, 'onur': 1},
          statLabel: 'Savunmacı',
          setsFlag2: 'kis_carpismaya_girdi',
          outcomeText: 'Kayaların arkasına sığındınız. Düşman gece çekildi. Sabah yola devam ettiniz.',
        ),
        Choice(
          textVariations: ['Öncü kolu feda et, ana kuvveti kurtar', 'Geri kuvvetleri çek, öncüyü geride bırak'],
          statEffects: {'vahset': 1, 'kurnazlik': 1},
          statLabel: 'Soğukkanlı',
          prestigeEffect: -10,
          setsFlag2: 'kis_carpismaya_girdi',
          outcomeText: 'Öncüler düştü ama ana kuvvet kurtuldu. Sağ kalanlar sana öfkeyle bakıyor.',
        ),
      ],
    ),

    GameEvent(
      id: 'p1_asker_isyani',
      title: 'Asker İsyanı',
      triggerAge: 27,
      baseAge: 27,
      chainGroup: 'chain_kis',
      requiresFlag: 'kis_carpismaya_girdi',
      priority: 50,
      questionVariations: [
        'Askerler donmuş çadırlarda isyana kalktı. Silahlarını sana doğrulttular.',
        'Öncü birlik bayrağı indirdi. "Dönmek istiyoruz" diye bağırıyorlar.',
      ],
      choices: [
        Choice(
          textVariations: [
            'İsyancıların liderini idam et, diğerlerine ibret olsun',
            'İleri gelenleri yakala, geri kalanları korkut',
          ],
          statEffects: {'vahset': 2, 'liderlik': 1},
          statLabel: 'Vahşet/Lider',
          prestigeEffect: 10,
          tensionEffect: 15,
          clearsFlag: 'chain_kis',
        ),
        Choice(
          textVariations: [
            'Şikayetleri dinle, söz ver ve devam et',
            'Onlara ek erzak ve söz ver',
          ],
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
      title: 'Kızıl Şafak Casusu',
      triggerAge: 25,
      baseAge: 25,
      phaseOnly: GamePhase.phase1,
      priority: 30,
      questionVariations: [
        'Gece nöbetindeki askerler sınır ormanında bir adamı yakaladı. Üstünü aradıklarında deri bir torbada Kızıl Şafak Uğur\'un mühürlü mektubu çıktı. Mektupta {lord_name}\'in kuzey garnizonunun zaafiyetleri tek tek listelenmiş. Adam ağzını sıkı tutuyor — gözlerinde korku değil, hesap var.',
        '{dost} seni sabaha karşı uyandırdı: "Adamlarımız birini yakaladı. Bahçıvan kılığında geziyormuş ama ellerindeki nasırlar bahçıvana değil, yaya okçuya ait." Üstünde Kızıl Şafak Uğur\'un şifreli yazıyla kaleme alınmış bir liste vardı — lordun karargahının zayıf noktaları, kale kapısının gece değişim saatleri, hatta senin ismin.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Casusu sorgula, belgelerle birlikte lorduna teslim et, idamını talep et',
            'Sorgu odasına al. Her şeyi anlat diyene kadar bekle — sonra {lord_name}\'e götür',
          ],
          statEffects: {'vahset': 1, 'sadakat': 2},
          statLabel: 'Vahşet/Sadakat',
          prestigeEffect: 15,
          tensionEffect: 10,
          setsFlag: 'kizil_safak_casus_oldu',
          setsFlag2: 'ic_kostebeği_var',
          outcomeText: 'Casus sorgu altında konuştu. Mektupta bahsedilen isim içeride biri — senin ordugahındaki bir ast. {lord_name} durumu öğrenince yüzü taş gibi oldu. "İyi iş," dedi yalnızca. Ama gözlerinden anlıyorsun: bu iş bitmedi. İçerdeki köstebek henüz tutuklanmadı.',
        ),
        Choice(
          textVariations: [
            'Casusu çevir — sahte bilgi taşımasını sağla, sonra serbest bırak',
            'Adama yeni bir kimlik ver. Kızıl Şafak\'a geri dönecek, ama artık senin için çalışacak',
          ],
          statEffects: {'kurnazlik': 3, 'politik': 1},
          statLabel: 'Kurnaz/Politik',
          setsFlag: 'kizil_safak_yaniltildi',
          outcomeText: 'Adam gözlerini kıstı, sonra yavaşça güldü. "Zeki birisiyle karşı karşıyayım," dedi. Anlaştınız. Birkaç hafta sonra Kızıl Şafak Uğur\'un ordusu {lord_name}\'in tamamen boş olan kuzey sahasına yığınak yaptı. Uğur\'un elçileri özür dileyerek geri çekildi. {lord_name} sebebini bilmeden savaştan kaçınıldığı için memnun, sen ise kendi oyununun keyfini sürüyorsun.',
        ),
        Choice(
          textVariations: [
            'Adamı gizlice serbest bırak — içindeki köstebeği bul önce',
            'Casusu tutma. Saldırın kim olduğunu bil, ama önce kendi içini temizle',
          ],
          statEffects: {'kurnazlik': 2, 'politik': 2},
          statLabel: 'Derin Oyun',
          reqStats: {'kurnazlik': 4},
          setsFlag: 'gizli_koz_1',
          outcomeText: 'Casusun bırakılmasına göz yumdun. Ama öncesinde gizlice takip ettirdin. Adam ordugahtan çıkarken bir çadıra kısa süreliğine girdi — {dost}\'ın çadırına. Sabah {dost} her zamanki gibi selamladı seni. Gülümsemen eksiksizdi. Ama artık biliyorsun.',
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
        'Üç gündür her sabah aynı manzara: çadırların önünde ateşli askerler. Önce beş kişiydi, şimdi otuz. Hekim {komutan}\'ın kulağına eğildi: "Bu hız devam ederse on gün içinde ordunun üçte biri yatağa düşer." Hastalığın kaynağı bilinmiyor — ama güney çayırındaki kuyu herkese garip geliyor.',
        'Gece ordugahta öksürük sesleri hiç kesilmiyor. Askerler birbirinden uzaklaşıyor, kimse kimseyle aynı kazandan yemiyor. {hayta} adlı çavuş geldi: "Komutanım, adamlar korkuyor. Dedikodu var — birisi kuyuya zehir attı diyor." İster inan ister inanma, ama her gün ölü sayısı artıyor.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Hastaları karantinaya al, hekimlere para harca, kuyuyu araştır',
            'Ordugahı böl: sağlıklılar doğuda, hastalar batıda. Kuyu kapatılsın, araştırılsın',
          ],
          statEffects: {'dayaniklilik': 1, 'liderlik': 2},
          statLabel: 'Dayanıklı/Lider',
          goldEffect: -300,
          prestigeEffect: 15,
          setsFlag: 'kuyu_zehirlendi',
          outcomeText: 'Hekim kuyunun dibinde bakır tortu buldu — doğal değil, elle atılmış. Köylülerden biri son haftada gece ordugaha girip çıktığını gördüklerini söyledi. Sabotajdı. Hastalık durdu ama soru kaldı: Bu işi kim yaptırdı?',
        ),
        Choice(
          textVariations: [
            'Hasta askerleri kamptan uzaklaştır, sefer önce gelir',
            'Geri kalanları köye bırak. Güçlü olanlar devam eder',
          ],
          statEffects: {'acimasizlik': 2, 'kurnazlik': 1},
          statLabel: 'Acımasız/Kurnaz',
          tensionEffect: 20,
          setsFlag: 'asker_hinci_var',
          outcomeText: 'Geride bırakılan kırk askerden on dördü hayatını kaybetti. Hayatta kalanların birinin ağabeyi senin altındaki mangadaydı — {hayta}. Baktı sana bir gün, hiçbir şey söylemedi. Ama o bakış yeter.',
        ),
        Choice(
          textVariations: [
            'Seferi ertele, orduyu geri çek — sağlık önce gelir',
            'Hemen dön. Bu koşullarda savaş kazanılmaz',
          ],
          statEffects: {'dayaniklilik': 1},
          statLabel: 'İhtiyatlı',
          prestigeEffect: -15,
          tensionEffect: -10,
          outcomeText: 'Geri dönüş kararı askerler arasında sessize alındı — ama {lord_name} duymadı mı sandın? "Neden döndün?" diye sorduğunda hazır cevabın olsun.',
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
        'Adam atından düşer gibi indi. Zırhı çamur içinde, sol kolu sarılı bezden kan sızıyor. Nefes nefese konuştu:\n\n"Demir Yürek Osmaniye... Kuzey geçidinde mahsur. Yüz kişi gitti, otuz kişi kaldı. Düşman geçidi kapattı — erzak yok, takviye yok. İki gün içinde yardım gelmezse..." Yutkundu. "Sizi istedi. Adınızı bizzat söyledi."\n\nNeden seni? Farklı bir lordu hizmetindesin. Osmaniye\'nin düşmanları senin düşmanın değil. Ama bu adam hayatını riske atarak bu haberi sana getirdi.\n\nGeçitte ne oluyor, neden Osmaniye tam bu anda bu kadar savunmasız — bilmiyorsun. Ama habercinin gözlerindeki çaresizlik gerçek.',
        'Gece yarısı kapı vuruldu. Kandil ışığında yüzü tanıyamadın — ama Demir Yürek\'in mühürlü mektubunu tanıdın.\n\nMektupta tek cümle vardı: "Kuzey geçidinde bitti bitmek üzere. Kankusturan Emir\'in paralı askerleri geçidi kapattı. Senden başka güvenim yok. — Osmaniye"\n\nKankusturan Emir. Bu beklenmedik bir hamle. Osmaniye ile Emir arasındaki toprak anlaşmazlığı aylardır sürüyordu — ama bu kadar açık bir saldırı...\n\nEğer Osmaniye ölürse, Kuzey geçidi Emir\'in eline geçer. Kıtanın güç dengesi değişir. {lord_name} ne düşünür? Bunu danışmadan hareket edersen ne olur?\n\nYardım et ya da etme — ikisi de bedeli olan bir seçim.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Kuvvet topla, geceyi beklemeden harekete geç',
            'Emri beklemeden yürü — bu karar senin',
          ],
          statEffects: {'sadakat': 1, 'liderlik': 2, 'yigitlik': 1},
          statLabel: 'Lider/Yiğit',
          goldEffect: -100,
          prestigeEffect: 20,
          tensionEffect: 5,
          outcomeText: 'Sabah ağarmadan geçide ulaştın. Osmaniye\'nin adamları duvarın son taşlarını tutuyordu. Geldiğini görünce biri "Allah\'a şükür" diye bağırdı.\n\nSavaş kısaydı ama sert. Paralı askerler hazırlıklı değildi — iki yönden sıkıştırılınca dağıldılar.\n\nOsmaniye yere diz çökmüş, yarasını sarıyordu. Seni gördüğünde ayağa kalkmaya çalıştı. "Durun" dedin. Çömeldin, pansumana yardım ettin. Uzun süre konuşmadınız.\n\nSonra Osmaniye dedi ki: "Sen farklı bir lordu hizmetindesin. Buna rağmen geldin." Başını kaldırdı. "Bu borç ödenmez."',
        ),
        Choice(
          textVariations: [
            '{lord_name}\'nin iznini al, sonra karar ver',
            'Lordu atlayamazsın — önce izin iste',
          ],
          statEffects: {'kurnazlik': 1, 'sadakat': 1},
          statLabel: 'Temkinli',
          prestigeEffect: -10,
          tensionEffect: -5,
          outcomeText: '{lord_name} haberi duyduğunda yüzü gerildi. "Osmaniye mi? O kendi işini bilir." Sesinde gizli bir soğukluk vardı.\n\nİzin vermedi. Ya vermedi ya geciktirdi — ikisi aynı anlama geliyordu.\n\nGün batımında geçitten ağır haber geldi: Osmaniye hayatta ama otuz adamından on dördü gitmişti. Geri çekilmişler.\n\nHabercinin çamurlu yüzünü hatırladın. O gözlerdeki çaresizliği.\n\nDoğru mu yaptın? Bilmiyorsun. Ama şunu biliyorsun: Osmaniye de biliyor.',
        ),
        Choice(
          textVariations: [
            'Yardım et — ama karşılığında yazılı söz iste',
            '"Giderim. Ama bu borcun karşılığı olacak" de',
          ],
          statEffects: {'kurnazlik': 2, 'politik': 2},
          statLabel: 'Kurnaz/Politik',
          goldEffect: 100,
          prestigeEffect: 5,
          outcomeText: 'Haberciye döndün: "Giderim. Ama Osmaniye şunu bilsin — bu iyilik bedavaya gelmez. Yazılı bir söz istiyorum. Kalemini çıkar."\n\nAdam duraksadı. Sonra yazdı. İmzaladı. Mühürsüz ama yeterliydi.\n\nGeçide ulaştığında Osmaniye zaten savaşı çevirmeye başlamıştı — az farkla. Yardımın işe yaramış mıydı, yoksa çok mu geç kalmıştın? Belli değildi.\n\nOsmaniye kağıdı eline aldığında gözleri daraldı. Sonra küçük bir gülümsemeyle katlayıp cebine koydu.\n\n"Hesaplısın" dedi. "İyi. Hesaplı adamları severim."',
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
        'Ziyafet masasında şarap kadehini tutarken yanına oturan zarif adam kibarca eğildi. "Efendim, Gönülçelen Ahmet\'in selamı var." Sesi tatlıydı. "Lordunuzun ticaret yolları haritasını getirirseniz, karşılığında size kalıcı bir toprak unvanı ve beş yüz altın." Gülümsedi. "Kimse bilmez."',
        '{lord_name}\'nin sarayındaki kutlamada tanımadığın biri seninle dans etti. Sonra kulağına fısıldadı: "Gönülçelen Ahmet merhaba diyor. Efendinizi devre dışı bırakmak kolay — sizin için de iyi olur. Detayları yarın akşam köy hamamında konuşuruz." Bıraktı seni. Kimse görmemişti.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Teklifi kabul et — gizli anlaşma imzala',
            'Yarın akşam git. Şartları müzakere et. Bu fırsatı kaçırma',
          ],
          statEffects: {'ikna': 1, 'politik': 3},
          statLabel: 'İkna/Politik',
          goldEffect: 500,
          setsFlag: 'ahmet_gizli_anlasma',
          outcomeText: 'Köy hamamında Ahmet\'in adamıyla buluştun. Harita karşılığında altın ve toprak senedi el değiştirdi. Elçi giderken döndü: "Efendim bir şey daha isteyebilir yakında. Umarız yine bu kadar anlayışlı olursunuz." İlk adımı attın — geriye dönemezsin artık.',
        ),
        Choice(
          textVariations: [
            'Teklifi reddet — sadakatini koru, elçiyi gönder',
            'Hayır. Ahmet\'in elçisine kapıyı göster',
          ],
          statEffects: {'onur': 2, 'sadakat': 2},
          statLabel: 'Onur/Sadakat',
          prestigeEffect: 15,
          outcomeText: 'Elçi sırtını dönerken neredeyse kayıtsızdı — sanki bu cevabı bekliyormuş gibi. Bu seni düşündürüyor. Reddettim ama Ahmet\'in gözündeyim artık. Bu iyi mi, kötü mü?',
        ),
        Choice(
          textVariations: [
            '{lord_name}\'e haber ver — ama önce Ahmet\'in oyununu anla',
            'İki tarafı da oyna. Ahmet\'e evet de, {lord_name}\'e de söyle — kontrollü ifşa',
          ],
          statEffects: {'kurnazlik': 4, 'politik': 2},
          statLabel: 'Çifte Ajan',
          reqStats: {'kurnazlik': 5},
          setsFlag: 'cift_ajan_denklemi',
          prestigeEffect: 10,
          outcomeText: 'Ahmet\'e sahte harita verdin. {lord_name}\'e gerçek planı anlattın. {lord_name} suikast için tuzak kurdu — ama Ahmet beklenen yerde değildi. Meğer Ahmet de seni sınıyordu. İkiniz de birbirini biliyordu. Ve şimdi ikisi de seni izliyor.',
        ),
      ],
    ),

    // =========================================================================
    // ZİNCİR: TİCARET YOLU KORUMASI (3 Aşama / 9 Dal)
    // Aşama 1 → 3 dal → Aşama 2 → kriz → Aşama 3A (gece baskını) veya 3B (lonca)
    // =========================================================================

    // AŞAMA 1: Görev Kabulü (Yaş 24)
    GameEvent(
      id: 'p1_ticaret_gorev',
      title: 'Lonca\'nın Teklifi',
      triggerAge: 24,
      baseAge: 24,
      phaseOnly: GamePhase.phase1,
      priority: 30,
      questionVariations: [
        '{tacir} seni köy meydanında bekliyordu. Deri önlüğünün üstünde lonca mührü parlıyordu. "Kırk araba ipek, baharat ve bakır — üç günlük yol. Ama yol haydut kaynadı efendim. Sizi tutarız, işimiz bu." Gözlerini kıstı: "Elli altın, teslim edilince." Kalabalığın içinde başka gözler de vardı — acaba başka teklifler de mi geliyor?',
        'Uzak diyarlardan gelen {tacir} sarayın koridorunda seni köşeye sıkıştırdı. Sesi alçaktı, telaşlıydı. "Efendi, kervana muhafız lazım. Kızıl Şafak yolu kesildi, bu güzergah tek seçenek. Ama o güzergahta da haydutlar var. Elli altın." Duraksadı. "Yoksa yüz, eğer fiyatınız o." Para değil güven lazım ona — ama bu senin kararın.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Kabul et — elli altın makul, yola çık',
            'Anlaştık. Sabah hazır ol',
          ],
          statEffects: {'liderlik': 1},
          statLabel: 'Doğrudan',
          goldEffect: 50,
          setsFlag: 'chain_ticaret_yolu',
          setsFlag2: 'ticaret_normal_ucret',
          outcomeText: 'Kervan sabah erkenden yola çıktı. Kırk araba, ellişer kişi. {tacir} başında yürüyor, ara sıra geriye dönüp bakıyor. Yol şimdilik sakin. Ama orman giderek kalınlaşıyor.',
        ),
        Choice(
          textVariations: [
            'Yüz altın iste — bu iş o kadar kolay değil',
            'Fiyatını söyle: yüz altın, yarısı peşin',
          ],
          statEffects: {'kurnazlik': 1, 'ikna': 1},
          statLabel: 'Kurnaz/Pazarlık',
          reqStats: {'kurnazlik': 3},
          goldEffect: 100,
          setsFlag: 'chain_ticaret_yolu',
          setsFlag2: 'ticaret_pahali',
          outcomeText: '{tacir} yüzünü ekşitti ama kabul etti. Elli altın peşin aldın. Ama giderken mırıldandığını duydun: "Pahalı muhafız, bakalım değer mi." Bu yolculuk artık prestij meselesi de oldu.',
        ),
        Choice(
          textVariations: [
            'Reddet — kervan işi lordun görevi değil',
            'İlgilenmiyorum. Başka birini bul',
          ],
          statEffects: {'onur': 1},
          statLabel: 'Reddeden',
          outcomeText: '{tacir} omuzlarını düşürdü. Hafta sonra haber geldi: kervan soyulmuş, iki muhafız ölmüş. Lonca seni artık "güvenilmez" olarak biliyor. Bazı kapılar kapandı.',
        ),
      ],
    ),

    // AŞAMA 2: Yolda Kriz — Tekerlek Kırıldı (requiresFlag: ticaret_normal_ucret/pahali → chainGroup yeterli)
    GameEvent(
      id: 'p1_ticaret_kriz',
      title: 'Kırık Tekerlek, Kızaran Gökyüzü',
      triggerAge: 24,
      baseAge: 24,
      phaseOnly: GamePhase.phase1,
      priority: 110,
      chainGroup: 'ticaret_yolu',
      requiresFlag: 'chain_ticaret_yolu',
      questionVariations: [
        'Üçüncü günün öğleden sonrası. Orman en kalın yerine girdiniz ki arka arabalardan çığlık: tekerlek kırılmış, araba yana yatmış. Mallar darmadağın. Gökyüzü pembeleşiyor — akşam olmadan bu yolda kalmak demek haydut bölgesinde geceleme demek. {tacir} soluğunu tuttu: "Ne yapıyoruz?"',
        'Orman içinde yol daraldı. İkinci araba çamura saplandı, tekerleği çatladı. Kırk arabalık kervanın ortasında sıkışıp kaldınız. Geri dönmek için çok geç, ileri gitmek için araba fazla ağır. {tacir} panikle yanına geldi. Uzaktan kurt uluması duyuldu — ya da öyle mi sandın?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Malları bırak, insanları güvenli bölgeye çıkar — araç önemli değil',
            'Arabayı terk et. Canlar önce gelir, mal sonra',
          ],
          statEffects: {'liderlik': 2, 'onur': 1},
          statLabel: 'İnsancıl Lider',
          setsFlag2: 'ticaret_araba_terk',
          outcomeText: 'İnsanlar güvenli bölgeye ulaştı. Ama sabah geri döndüğünüzde araba yerinde yoktu — mallarla birlikte. {tacir} yüzünü elleriyle kapattı. Lonca tazminat isteyecek. Soru şu: parayı kim öder?',
        ),
        Choice(
          textVariations: [
            'Burada gece kal, ateş yak, sabah onar',
            'Kimse ayrılmıyor. Gece nöbet tutuluyor, sabah bakılır',
          ],
          statEffects: {'dayaniklilik': 1, 'yigitlik': 1},
          statLabel: 'Dayanıklı',
          setsFlag2: 'ticaret_gece_bekle',
          outcomeText: 'Ateşler tutuştu. Nöbetçiler yerleşti. Saat gece yarısını geçerken ormandan çıt sesi geldi. Sonra bir tane daha. Askerler kılıçlarını sıyırdı. Bu gece uzun geçecek.',
        ),
        Choice(
          textVariations: [
            'Haydutlara adam gönder — geçiş parası öde, sakin geç',
            'Orman kenarındaki köye git. Onlarla konuş — bu topraklar onların',
          ],
          statEffects: {'kurnazlik': 2, 'ikna': 1},
          statLabel: 'Pazarlıkçı',
          reqStats: {'kurnazlik': 4},
          goldEffect: -200,
          setsFlag2: 'ticaret_haydut_anlasma',
          outcomeText: 'Temsilcin orman kenarına yürüdü. Yarım saat sonra döndü — anlaşma tamam. Haydutlar geçide izin verdi. Ama liderleri bir şey dedi: "Bizi hatırla. Bir gün yardıma ihtiyacın olur." Bu borç mu, yoksa tehdit mi?',
        ),
      ],
    ),

    // AŞAMA 3A: Gece Baskını (requiresFlag: ticaret_gece_bekle)
    GameEvent(
      id: 'p1_ticaret_gece_baskin',
      title: 'Gecenin İçinden',
      triggerAge: 24,
      baseAge: 24,
      phaseOnly: GamePhase.phase1,
      priority: 120,
      chainGroup: 'ticaret_yolu',
      requiresFlag: 'ticaret_gece_bekle',
      questionVariations: [
        'Gece yarısı otuz silahlı ormandan çıktı. Meşaleler tutuşturdular — arabaları yakmak istiyorlar. Liderleri öne çıktı, güldü: "Mallar bize, canlar size. Adaletli değil mi?" Askerlerin gözleri sende — emir bekliyorlar.',
        'Sabaha üç kala nöbetçi {hayta} çığlık attı. Oklar havada uçmadan önce aldın sesi. Otuz, belki kırk adam. Ormandan düzgün çıkıyorlar — bu rastgele bir soygun değil, planlı bir baskın. Lider arabanın önünde durdu: "Son şans."',
      ],
      choices: [
        Choice(
          textVariations: [
            'Saldır! Hepiniz üstlerine çullanın!',
            'Geri adım atmıyoruz. Herkes hücum!',
          ],
          statEffects: {'guc': 2, 'yigitlik': 2},
          statLabel: 'Savaşçı',
          successChance: 0.55,
          clearsFlag: 'chain_ticaret_yolu',
          outcomeText: 'Savaş kısa ama kanlı oldu. Üç asker yaralandı, biri ağır. Haydutların yarısı kaçtı, liderleri ise kılıç altında can verdi. Mallar kurtarıldı. {tacir} titreyen elleriyle altını saydı. "Sözümü tuttunuz," dedi. "Lonca bunu bilecek."',
          failSetsFlag: 'ticaret_savasta_yenildi',
          failOutcomeText: 'Sayıca ezildiniz. Mallar gitti, iki asker öldü. {tacir} seni suçlamıyor — ama gözlerindeki hayal kırıklığı bıçak gibi.',
          failDeathReason: null,
        ),
        Choice(
          textVariations: [
            'Haydut liderine gizlice yaklaş — onu öldür, grubu dağıt',
            '{hayta}\'ya işaret et. Lideri karanlıkta siz ikisi alırsınız',
          ],
          statEffects: {'kurnazlik': 2, 'vahset': 2},
          statLabel: 'Suikast',
          reqStats: {'kurnazlik': 4},
          successChance: 0.65,
          clearsFlag: 'chain_ticaret_yolu',
          outcomeText: 'Karanlıkta liderinin yanına sızdın. Tek hamle. Vücut yere düştüğünde haydutlar şaşkına döndü — kimse lider olmak istemedi. Dağıldılar. {tacir} sabah olduğunda yaşananları öğrendi. Seni farklı bir gözle baktı.',
          failSetsFlag: 'ticaret_savasta_yenildi',
          failOutcomeText: 'Lider seni fark etti. Silahını kaldırdı ve bağırdı. Haydutlar saldırdı. Mallar gitti — ama canlar kurtarıldı.',
        ),
        Choice(
          textVariations: [
            'Ateş yak — yardım için sinyal ver. Savunmaya geç',
            'Çevredeki köylere haber gönder. Sabaha kadar direnin',
          ],
          statEffects: {'liderlik': 2, 'dayaniklilik': 1},
          statLabel: 'Savunmacı Lider',
          clearsFlag: 'chain_ticaret_yolu',
          setsFlag: 'lonca_borc_kazandi',
          outcomeText: 'Sabaha karşı bölgeyi devriye gezen {komutan}\'ın adamları ateşi görüp yetişti. Haydutlar kaçtı. Hiç kayıp yok. Mallar sağlam. {tacir} sana sarıldı. "Borcum var size," dedi. Lonca bu iyiliği unutmayacak.',
        ),
      ],
    ),

    // AŞAMA 3B: Lonca Hesabı (requiresFlag: ticaret_araba_terk VEYA ticaret_haydut_anlasma)
    GameEvent(
      id: 'p1_ticaret_lonca_hesabi',
      title: 'Lonca\'nın Kararı',
      triggerAge: 25,
      baseAge: 25,
      phaseOnly: GamePhase.phase1,
      priority: 115,
      chainGroup: 'ticaret_yolu',
      requiresFlag: 'chain_ticaret_yolu',
      excludesFlag: 'ticaret_gece_bekle',
      questionVariations: [
        'Lonca temsilcisi seni konağında bekliyordu. Masanın üstünde hesap defteri açıktı. Gözlüklerin ardında sert bakışlar: "Malların bir kısmı kayıp ya da anlaşma dışı yollarla ilerlemek zorunda kaldı. Lonca zararı kimden almalı?" Arka odada fısıltılar vardı — karar henüz verilmemiş.',
        '{tacir} ticaret loncasına rapor yazdı. Bir hafta sonra lonca başkanı seni çağırdı. Kısa ve özdü: "Bu güzergah artık güvensiz sayılıyor. Şimdi ya tazminat ödersiniz, ya bir sonraki seferde bedelini karşılarsınız, ya da başka bir çözüm buluruz." Üç seçenek. Hangisi daha az zararlı?',
      ],
      choices: [
        Choice(
          textVariations: [
            'Tazminatı kabul et — prestijini koru, lonca ilişkisini devam ettir',
            'Kayıp benim sorumluluğumda. Zararı karşılarım',
          ],
          statEffects: {'onur': 2, 'liderlik': 1},
          statLabel: 'Onurlu',
          goldEffect: -400,
          prestigeEffect: 20,
          clearsFlag: 'chain_ticaret_yolu',
          setsFlag: 'lonca_saygi',
          outcomeText: 'Lonca başkanı defteri kapattı. "Bu şehirde dürüst adam az," dedi. Sıkı tokalaştınız. Lonca artık güvenilir isimler listesinde seni tanıyor. Bu değer paradan fazla.',
        ),
        Choice(
          textVariations: [
            'Reddettim — bu sefer başarısızlık güzergahın suçu, benim değil',
            'Savunma yap: yol koşulları öngörülemezdi',
          ],
          statEffects: {'kurnazlik': 1, 'ikna': 1},
          statLabel: 'Savunmacı',
          tensionEffect: 15,
          clearsFlag: 'chain_ticaret_yolu',
          setsFlag: 'lonca_soguk',
          outcomeText: 'Lonca başkanı sertleşti. "Hakkınızı saklı tutarız." dedi. Çıkarken kapı biraz sert kapandı. Para ödemedik ama bir kapı daha kapandı aramızda.',
        ),
        Choice(
          textVariations: [
            'Haydutları tanıyorum. Onları gelecekte lonca için çalıştırabilirim',
            'Bu ağı kullanabilirim — haydutlar artık benim kanalım',
          ],
          statEffects: {'kurnazlik': 3, 'ikna': 2},
          statLabel: 'Fırsatçı',
          reqStats: {'kurnazlik': 4},
          clearsFlag: 'chain_ticaret_yolu',
          setsFlag: 'haydut_ag',
          outcomeText: 'Lonca başkanının gözleri açıldı. "Yani siz onları... kullanabilirsiniz?" Evet. Bir ay içinde haydutların bir kısmı loncanın "gayri resmi güvenlik ağı"na dahil oldu. Para değil güç kazandın bu işten. {tacir} seni bir başka gözle bakıyor artık.',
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
          textVariations: [
            'Karşı koy — sınırı savun',
            'Birlikleri topla ve geri it',
          ],
          statEffects: {'guc': 2, 'yigitlik': 1},
          statLabel: 'Güç/Yiğit',
          prestigeEffect: 20,
          tensionEffect: 15,
          outcomeText: 'Akıncılar geri çekildi. Sınır tutuldu ama iki asker hayatını kaybetti. Köylüler seni selamlıyor. Musakkaan bu direnişi duyacak.',
        ),
        Choice(
          textVariations: [
            'Müzakere talep et — ateşkes sağla',
            'Elçi gönder, zaman kazan',
          ],
          statEffects: {'ikna': 1, 'politik': 1},
          statLabel: 'İkna/Politik',
          tensionEffect: 5,
          outcomeText: 'Elçin geri döndü: geçici ateşkes. Musakkaan\'ın gerçek hedefi başka bir yer — sen sadece yolu geçici kapattın. Kan dökülmedi. Şimdilik.',
        ),
        Choice(
          textVariations: [
            'Toprağı bırak, çekil ve güçlen',
            'Şimdilik geri çekil, toprak geri alınır',
          ],
          statEffects: {'kurnazlik': 1},
          statLabel: 'Çekilme',
          prestigeEffect: -20,
          goldEffect: -100,
          outcomeText: 'Köylüler yurtlarını bırakarak çekildi. Musakkaan\'ın akıncıları geçti. Bir gün geri alınacak — ama o gün bugün değil.',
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
        'Kankusturan Emir\'in ordusu lordunun topraklarından geçmek istiyor. Siyah sancaklar ufukta bir çizgi gibi uzanıyor — binlerce adam.',
        'Kapıda Emir\'in habercisi var. "Geçiş izni istiyoruz. Kısa." Ama kısa olmayacak — bunu ikisi de biliyor.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Geçişe izin ver — kanlı değer etmez',
            'Sessizce geç',
          ],
          statEffects: {'politik': 1},
          statLabel: 'Politik',
          tensionEffect: -5,
          outcomeText: 'Ordu geçti. Üç gün üç gece. Köylüler içeri kapandı. Emir bir daha gelmeyecek — en azından böyle diyor. {lord_name} bu karardan haberdar olduğunda kaşlarını çattı.',
        ),
        Choice(
          textVariations: [
            'Geçiş için ödeme talep et',
            'Para ödemeden geçemezsin',
          ],
          statEffects: {'hirs': 1, 'kurnazlik': 1},
          statLabel: 'Hırs/Kurnaz',
          goldEffect: 200,
          tensionEffect: 10,
          outcomeText: 'Haberci şaşırdı ama kabul etti. Altınlar geldi. Ordu geçti. Emir bu teklifi hatırlayacak — iyi mi kötü mü, henüz belli değil.',
        ),
        Choice(
          textVariations: [
            'Geçişi reddet — toprak ihlali',
            'Kapıyı kapat ve savun',
          ],
          statEffects: {'onur': 1, 'dayaniklilik': 1},
          statLabel: 'Onur/Dayanıklı',
          tensionEffect: 20,
          prestigeEffect: 10,
          outcomeText: 'Emir\'in habercisi döndü ve geri çekildiler. Bu cesaret mi yoksa delilik mi — Emir\'in kafasında cevap oluşuyor. {lord_name} duyduğunda memnun oldu.',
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
        'Yiğit Kral Katili\'nin gözlemcisi sarayında kalıyor. Üç gündür neden burada olduğunu söylemiyor. Ama her şeyi izliyor.',
        'Kral Katili\'nin adamı konağında misafir. Sormadın, o söylemedi. Ama gözleri her yerde.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Gözlemciyi misafirperverce karşıla',
            'Merhaba de, niyetini sonra anlarsın',
          ],
          statEffects: {'liderlik': 1, 'ikna': 1},
          statLabel: 'Lider/İkna',
          prestigeEffect: 5,
          outcomeText: 'İyi bir ev sahibi oldun. Adam gitmeden önce ağzından kaçırdı: "Kral Katili sizi beğeniyor." Bu değerlendirme nereye gidecek — bilinmez.',
        ),
        Choice(
          textVariations: [
            'Gözlemciyi takibe al — ne biliyor öğren',
            'Onun adamlarını izle',
          ],
          statEffects: {'kurnazlik': 2, 'politik': 1},
          statLabel: 'Kurnaz/Politik',
          setsFlag: 'kral_katili_izleniyor',
          outcomeText: 'İzleyen izlendi. Adamının topladıklarını öğrendin — Kral Katili\'nin gerçek niyeti henüz belirsiz ama elinde bilgi var artık.',
        ),
        Choice(
          textVariations: ['Gözlemciyi topraklarından çıkar', 'Adama "Git" de'],
          statEffects: {'onur': 1},
          statLabel: 'Onur',
          tensionEffect: 15,
          prestigeEffect: -5,
          outcomeText: 'Adam kapıdan çıkarken tek bir şey söyledi: "Hatırlarım." Kral Katili\'nin ne düşüneceği belli değil. Ama mesajın aldı.',
        ),
      ],
    ),

    // =========================================================================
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
        'Kral öldü, taht krizi kapandı. Kıta yeni bir hükümdar bekliyor — ve o sen olabilirsin. Artık bu gerçekliği resmen kabul edecek misin?',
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
