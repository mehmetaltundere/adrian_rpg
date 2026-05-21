import '../modeller/olay.dart';
import '../modeller/secim.dart';
import '../modeller/oyun_bayraklari.dart';
import '../modeller/lord_hanedanligi.dart';

List<GameEvent> buildFaz3Events() {
  return [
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
          statEffects: {'onur': 1, 'dayaniklilik': 1},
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
          failOutcomeText: 'Otuzuncu günde surlar çöktü. Takviye gelmedi — ya geç kaldı, ya yol kesildi. Yaralı ve bozguna uğramış geri çekilirken arkana baktın: duman ve enkaz. Osmaniye haberi aldığında yüzü dondu. "Hayal kırıklığı" kelimesi hafif kalır — bu utanç, ve ikisi de bunu biliyorsunuz.',
        ),
        Choice(
          textVariations: ['Stratejik geri çekil, kaleyi imha ederek terk et', 'Düşmana boş bir yıkıntı bırak'],
          statEffects: {'kurnazlik': 2, 'dayaniklilik': 1},
          statLabel: 'Stratejik',
          outcomeText: 'Kale gitmedi — ama düşmana fayda da sağlamadı. Osmaniye anlayışla karşıladı.',
        ),
        Choice(
          textVariations: ['Düşmanla müzakere et, şerefli teslim ol', 'Kan dökmeden çekil'],
          statEffects: {'onur': -2},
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
          failOutcomeText: 'İsyan ezildi. Sarayın süvarileri düzensiz kalabalığı dağıtırken Mehmet karanlığa karıştı — nereye gittiğini kimse bilmiyor. Sen yaralı kaldın, yanındaki yarısı esir alındı. Artık kaçak sayılıyorsun; ismin saray defterlerine "tehlikeli unsur" diye yazıldı. Bu savaş bitmedi, sadece senin için pahalıya patladı.',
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
          setsFlag2: 'savas_bitis_muzakere',
          outcomeText: 'Yeni toprakların bir köşesine atandın. Barış müzakerelerinde aktif rol oynadın — yenilen lordun ailesi şartları kabul etti.',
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
          failOutcomeText: 'Bir kılıç sol yanını buldu, diğeri omzunu. Çadıra taşındın; hekim "tehlikeli değil ama haftalarca yatacak" dedi. Savaş gürültüsü dışarıdan geldi — kazanıldı mı, kaybedildi mi, bilmeden yattın. Vücudun iyileşecek. Ama o gün cephede olmamak içinde bir eksiklik bıraktı.',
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
          statEffects: {'onur': 2},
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
          statEffects: {'onur': 1},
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
      chainGroup: 'lordsuz',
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
          failOutcomeText: 'Taarruz dondu. Düşman mevzileri beklenenden güçlüydü — her adımda ok, her açıda tuzak. Geri çekilme emrini verdiğinde askerler önce duraksadı, sonra uydu. Ama gözlerinde bir şey vardı: yorgunluk değil, güvensizlik. Bu bozgun dağılmayı değil kırılmayı bıraktı geride.',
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
    // YENİ: GİZLİ EVLAT — YILLAR SONRA KAPIDA
    GameEvent(
      id: 'p3_gizli_evlat_kapisi',
      title: 'Kapıdaki Yabancı',
      triggerAge: 50,
      baseAge: 50,
      phaseOnly: GamePhase.phase3,
      requiresFlag: 'gizli_evlat',
      excludesFlag: 'gizli_evlat_kapandi',
      priority: 300,
      questionVariations: [
        'Saray kapısında genç bir adam duruyordu. Muhafız seni çağırdı. Adamı görünce için ürperdi — o bakışlar, o çene. Seninki. "Senden bir şey istemeye geldim" dedi. "Unvan. Ve tanınmak." Yıllar önce gizlediğin sır yürüyerek içeri girdi.',
        'Mektup sızıntıyla geldi. "Oğlunuzu görüşmeye davet ediyorum" yazıyordu. İmza: annesi. Gizli çocuk artık yetişkin — ve talepleri var. Ne bildiğini bilemiyorsun. Ne istediğini ise çok iyi anlıyorsun.',
      ],
      choices: [
        Choice(
          textVariations: [
            'Onu tanı — meşru sayılsın, unvan ver',
            'Evladım diyebilmek için yıllarca bekledim',
          ],
          statEffects: {'onur': 2, 'liderlik': 1},
          statLabel: 'Tanı',
          prestigeEffect: -15,
          tensionEffect: 20,
          setsFlag: 'gizli_evlat_kapandi',
          setsFlag2: 'gizli_evlat_taninidi',
          outcomeText: 'Onu yanına aldın. Meşru oğul ilan edildi. {wife_name} bunu duyunca üç gün odadan çıkmadı. Saray ikiye bölündü — ama en azından sır artık sır değildi. Bir yük kalktı. Yerine başkası geldi.',
        ),
        Choice(
          textVariations: [
            'İnkâr et — "Bu adam kimdir bilmiyorum"',
            'Baskı yap, onu sus ya da git',
          ],
          statEffects: {'zalimlik': 2, 'kurnazlik': 2},
          statLabel: 'İnkar',
          goldEffect: -1000,
          tensionEffect: 10,
          setsFlag: 'gizli_evlat_kapandi',
          outcomeText: 'Adam gitmedi. Ama para aldı — ve sustu. Geçici. Sırlar satılır, ama bir kez değil, defalarca. Bir dahaki istediğinde daha fazla isteyecek.',
        ),
        Choice(
          textVariations: [
            'Onu gizlice kabul et — unvan değil, güç ver',
            'Sırrını paylaş, onu silah yap',
          ],
          statEffects: {'kurnazlik': 3, 'hirs': 1},
          statLabel: 'Gizli Koz',
          tensionEffect: 5,
          setsFlag: 'gizli_evlat_kapandi',
          setsFlag2: 'gizli_evlat_silah',
          outcomeText: 'Gece buluştunuz. "Unvan istemiyorum" dedin. "Senden bir şey isteyeceğim zaman geldiğinde, burada olacaksın." O anladı. Kan çeker, bu böyledir. Yeni bir piyonun var — saçları bile sana benziyor.',
        ),
      ],
    ),

    // =========================================================================
  ];
}