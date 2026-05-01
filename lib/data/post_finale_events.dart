import '../models/choice.dart';
import '../models/event.dart';
import '../models/game_flags.dart';
import '../models/lord_faction.dart';

// Post-20 yaş soru havuzu
// GameManager chosenLord + activeFlags + phase'e göre filtreler.
// priority > 0 olan eventler zincir devamıdır, önce gösterilir.

List<GameEvent> buildPostFinaleEvents() => [

  // ══════════════════════════════════════════════════════
  // ZİNCİR 1: BASKIN (Tüm lordlar — Faz 1)
  // ══════════════════════════════════════════════════════
  GameEvent(
    id: 'post_baskin_ana',
    triggerAge: 21, baseAge: 21,
    title: 'Gece Baskını',
    phaseOnly: GamePhase.phase1,
    questionVariations: [
      '''Kamp sessizdi. Nöbetçiler daha yeni yer değiştirmişti. Aniden bağırtılar — at nalları, meşale ışıkları, ok sesleri. Baskın.

Atlar panikle şahlandı. Birini yakaladın ama kampta kimler kaldı, kimler düştü, bilmiyordun. Düşman üç koldan sıkıştırıyordu.

Bir at yanında duruyor. Karar ver.''',
    ],
    choices: [
      Choice(textVariations: ['Kılıcını çektin. "Yıkılmıyoruz!" Düşmanın kalbine daldın.', 'At üstünde, kampa doğru. Savaş geliyor, geri gidecek değilsin.'], statEffects: {'yigitlik': 2, 'guc': 1}, statLabel: 'Yiğitlik +2 · Güç +1', setsFlag: 'baskin_savasti', prestigeEffect: 2),
      Choice(textVariations: ['Atın üstüne atladın. Geride kalan karanlığa doğru sürdün.', 'Hayatta kalmak için önce kaçmak lazım. Dönüp yardım çağıracaksın.'], statEffects: {'ceviklik': 2}, statLabel: 'Çeviklik +2', setsFlag: 'baskin_kacti', prestigeEffect: -2),
    ],
  ),

  GameEvent(
    id: 'post_baskin_kacti_sonuc',
    triggerAge: 21, baseAge: 21,
    title: 'Kaçışın Bedeli',
    requiresFlag: 'baskin_kacti',
    priority: 10,
    questionVariations: [
      '''Sağ çıktın. Kamp yanıyordu, arkanda kalan sesleri duymaya çalıştın ama at devam etti. Sabah vakti ilk karakolun önündesin.

Şef seni tanıdı. Meraklı gözlerle baktı. "Diğerleri nerede?"\n\nNe diyeceksin?''',
    ],
    choices: [
      Choice(textVariations: ['"Baskın oldu. Hayatta kalanlar geri çekildi." Yalanı söyledin.', '"Kamp düştü. Ben haber getirdim." Gerçeği sakladın.'], statEffects: {'kurnazlik': 2, 'onur': -1}, statLabel: 'Kurnazlık +2 · Onur −1', setsFlag: 'baskin_yalan_soyledi'),
      Choice(textVariations: ['"Kaçtım. Yardım çağırmak için." Sessizlik... Sonra odun yakmaya başladılar.', 'Gerçeği anlattın. Yüzün kızardı ama en azından dürüsttün.'], statEffects: {'dayaniklilik': 2, 'onur': 1}, statLabel: 'Dayanıklılık +2 · Onur +1', prestigeEffect: -3),
    ],
  ),

  GameEvent(
    id: 'post_baskin_savasti_sonuc',
    triggerAge: 21, baseAge: 21,
    title: 'Kanlı Kargaşa',
    requiresFlag: 'baskin_savasti',
    priority: 10,
    questionVariations: [
      '''Savaştın. Düşman akın akın geliyordu ve sayınız azalıyordu. Komutan yaralı, yerde inliyor. Atın öldü, yayaydın.

Rakip komutan kılıcını kaldırdı. "Teslim ol. Yenildiniz."\n\nEsir düşersen en iyi ihtimal. En kötü ihtimal: hemen orada.''',
    ],
    choices: [
      Choice(textVariations: ['Kılıcını yere fırlattın. "Esir." Diz çöktün.', 'Teslim bayrağını kaldırdın. Yaşamak için bu kadarı yeterliydi.'], statEffects: {'dayaniklilik': 1, 'onur': -2}, statLabel: 'Dayanıklılık +1 · Onur −2', setsFlag: 'esir_dustu', prestigeEffect: -5),
      Choice(textVariations: ['Son bir kükrüyüşle düşman komutanına atladın. Kaybetsek de bu şekilde.', '"Teslim olmuyoruz!" Gözler kapandı ama kılıç inmedi.'], statEffects: {'yigitlik': 3, 'onur': 2}, statLabel: 'Yiğitlik +3 · Onur +2', prestigeEffect: 4),
    ],
  ),

  // ══════════════════════════════════════════════════════
  // ORTAK — MEYDAN MUHAREBESİ (Faz 1, tüm lordlar)
  // ══════════════════════════════════════════════════════
  GameEvent(
    id: 'post_komutan_yarali',
    triggerAge: 22, baseAge: 22,
    title: 'Komutan Yaralandı',
    phaseOnly: GamePhase.phase1,
    questionVariations: [
      '''Meydan muharebesi şiddetlendi. Tam merkez tutulurken sağdan bir ok geldi — komutana isabet etti. Ağır yaralı, atından düştü.

Ordunun sana baktığını hissediyorsun. Sen en deneyimlilerden birisin. Ama liderlik statın düşükse... daha az deneyimliler bile baş komutanlığı tartışabilir.

Nasıl davranacaksın?''',
    ],
    choices: [
      Choice(textVariations: ['"Ben alıyorum komutayı!" Sesi tüm cepheye yayıldı.', 'Öne çıktın. Sözler kısa, emir net. Ordu toparlandı.'], statEffects: {'liderlik': 3, 'yigitlik': 1}, statLabel: 'Liderlik +3 · Yiğitlik +1', setsFlag: 'komutayi_aldi', prestigeEffect: 5),
      Choice(textVariations: ['Geri çekildın. Daha az deneyimlinin öne çıkmasına izin verdin.', 'Bu senin savaşın değildi. Prestij düşer ama risk almadın.'], statEffects: {'dayaniklilik': 1}, statLabel: 'Dayanıklılık +1', prestigeEffect: -3),
      Choice(textVariations: ['Yedek birliği yönlendirip boşluğu kapattın. Liderlik değil taktik.', 'Komuta almadan sahayı yönettın. Kurnaz bir orta yol.'], statEffects: {'kurnazlik': 2, 'politik': 1}, statLabel: 'Kurnazlık +2 · Politik +1', prestigeEffect: 1),
    ],
  ),

  // ══════════════════════════════════════════════════════
  // KIZIL ŞAFAK UĞUR'a özel (Faz 1-2)
  // ══════════════════════════════════════════════════════
  GameEvent(
    id: 'post_ugur_disiplin',
    triggerAge: 22, baseAge: 22,
    title: 'Kızıl Ordu\'nun Yasası',
    lordOnly: LordFaction.kizilSafakUgur,
    phaseOnly: GamePhase.phase1,
    questionVariations: [
      '''Kızıl Şafak\'ın kışlasında disiplin demirin üzerinde işlenmiş gibiydi. Yeni gönderilen bir asker gece izinsiz kampa dönmemişti. Sabah bulundu; sarhoş, zırhlı nöbetçiyle kavgalı.

Ordu kuralına göre bu idam sebebi. Ama adam üç yıllık tecrübeli bir savaşçı. Uğur Lord\'un gözleri sende.''',
    ],
    choices: [
      Choice(textVariations: ['"Kural kural. İdam." Sert ve kararlı.', 'Gözlerin kırpmadı. Ceza kesildi. Ordu gördü.'], statEffects: {'liderlik': 2, 'zalimlik': 1}, statLabel: 'Liderlik +2 · Zalimlik +1', prestigeEffect: 3),
      Choice(textVariations: ['"Üç gün zindan, sonra en tehlikeli cephede görev." Bir orta yol.', 'İdamdan vazgeçtin ama cezasız da bırakmadın.'], statEffects: {'liderlik': 1, 'sadakat': 1}, statLabel: 'Liderlik +1 · Sadakat +1', prestigeEffect: 1),
      Choice(textVariations: ['"Bu sefer affedildi. Bir daha olmaz." Sözlerle geçiştirdin.', 'Adamı korudun. Ama ötekiler bunu gördü.'], statEffects: {'merhamet': 1}, statLabel: 'Merhamet +1', prestigeEffect: -2),
    ],
  ),

  // ══════════════════════════════════════════════════════
  // DELİ MEHMET'e özel
  // ══════════════════════════════════════════════════════
  GameEvent(
    id: 'post_mehmet_cılgın',
    triggerAge: 22, baseAge: 22,
    title: 'Deli Mehmet\'in Testi',
    lordOnly: LordFaction.deliMehmet,
    phaseOnly: GamePhase.phase1,
    questionVariations: [
      '''Deli Mehmet atını şahlandırarak geldi. Gözleri parlıyordu. "Seni seçtim çünkü o arenada kaosu sevdiğini gördüm." Sana bir görev verdi.\n\n"Düşmanın üs kapısına tek başına git. Kapıya ulaşmak zorunda değilsin. Sadece git ve göster ki biz deliyiz."\n\nKomşu askerler birbirine baktı. Bu intihar mıydı?''',
    ],
    choices: [
      Choice(textVariations: ['Güldün. At üstüne atladın. Gözlerin delice parlıyordu.', '"Uğurlu sayın beni!" diye bağırdın. Sürdün.'], statEffects: {'yigitlik': 3, 'kaos': 2}, statLabel: 'Yiğitlik +3 · Kaos +2', prestigeEffect: 6),
      Choice(textVariations: ['"Bir planım var Lord. Tek gitmek değil, zekice gitmek." Onu ikna etmeye çalıştın.', 'Delilik değil, hesaplı risk. Mehmet\'i inandırıyorsun.'], statEffects: {'kurnazlik': 2, 'ikna': 2}, statLabel: 'Kurnazlık +2 · İkna +2', prestigeEffect: 1),
      Choice(textVariations: ['Hayır dedin. İntihar değil bu, cinayet.', 'Ayağa kalktın. "Bu emri yerine getirmeyeceğim." Sessizlik.'], statEffects: {'onur': 2, 'dayaniklilik': 1}, statLabel: 'Onur +2 · Dayanıklılık +1', setsFlag: 'mehmet_emirreddi', prestigeEffect: -4),
    ],
  ),

  // ══════════════════════════════════════════════════════
  // KANKUSTURAN EMİR'e özel (Kullanıcının yazdığı senaryo)
  // ══════════════════════════════════════════════════════
  GameEvent(
    id: 'post_emir_merhamet',
    triggerAge: 23, baseAge: 23,
    title: 'Merhamet Bir Zayıflıktır',
    lordOnly: LordFaction.kankusturanEmir,
    phaseOnly: GamePhase.phase1,
    questionVariations: [
      '''Kankusturan Emir\'in karanlık otağındasın. Önünde diz çökmüş, titreyen bir kasaba muhtarı var.

"Lordum, savaşmıyoruz. Kasabamızın anahtarlarını size teslim ediyoruz, yeter ki canımızı bağışlayın."

Emir iğrenerek muhtara baktı ve sana döndü: "Teslimiyet affedilme sebebi değildir. Bu köpeklere Kankusturan\'a teslim olmanın kılıçla ölmekten daha acı verici olduğunu öğret."''',
    ],
    choices: [
      Choice(textVariations: ['Kasabaya gittin. Kimseyi bırakmadın.', '"Emir emirdir." Ellerin titredi ama titrediğini kimseye göstermedin.'], statEffects: {'acimasizlik': 3, 'vahset': 2}, statLabel: 'Acımasızlık +3 · Vahşet +2', prestigeEffect: 5),
      Choice(textVariations: ['Kimseyi öldürmedin. Herkesi zincire vurup köle pazarında sattın.', 'Kan değil altın. Emir\'in hazinesi dolacak, başkası ölecek.'], statEffects: {'hirs': 3, 'acimasizlik': 1}, statLabel: 'Hırs +3 · Acımasızlık +1', setsFlag: 'kole_isledi', prestigeEffect: 2),
      Choice(textVariations: ['Kasabaya gittin. İnsanlara ormana kaçmaları için bir gece verdin. Sabah boş kasabayı yaktın.', '"Hepsini yaktım" yalanını söyledin Emir\'e.'], statEffects: {'merhamet': 3, 'onur': 2}, statLabel: 'Merhamet +3 · Onur +2', setsFlag: 'emir_yalan_soyledi', prestigeEffect: -5),
    ],
  ),

  GameEvent(
    id: 'post_emir_golge_bicak',
    triggerAge: 24, baseAge: 24,
    title: 'Gölge Bıçağı',
    lordOnly: LordFaction.kankusturanEmir,
    requiresFlag: 'emir_yalan_soyledi',
    priority: 20,
    questionVariations: [
      '''Birkaç ay sonra. Emir\'in sadık suikastçısı "Gölge Bıçağı" doğrudan karargahına geldi.

"Yaktığın kasabanın kalıntılarında yanmış ceset bulamadım. İnsanlar kaçmış." Gülümsedi. "Emir\'e ihanet ettin. Ya o kellen bana gelir, ya da yüklü bir rüşvet ödersin."''',
    ],
    choices: [
      Choice(textVariations: ['Tüm biriktirdiğini sandığa koydun. "Al ve sus." Servetini kaybettin.', '"Altın istiyorsun. Al." Hazin bir gün.'], statEffects: {'hirs': -2, 'dayaniklilik': 2}, statLabel: 'Hırs −2 · Dayanıklılık +2', setsFlag: 'golge_ruzvet', prestigeEffect: -2),
      Choice(textVariations: ['"Tehditler benim karargahımda geçmez." Kılıcını çektin.', 'Ölüm kalım düellosu. Eğer kazanırsan cesedi yok edeceksin.'], statEffects: {'yigitlik': 3, 'acimasizlik': 2}, statLabel: 'Yiğitlik +3 · Acımasızlık +2', setsFlag: 'golge_olduruldu', prestigeEffect: 3),
    ],
  ),

  // ══════════════════════════════════════════════════════
  // MUSAKKAAN'a özel
  // ══════════════════════════════════════════════════════
  GameEvent(
    id: 'post_musakkaan_ganimetl',
    triggerAge: 22, baseAge: 22,
    title: 'Kuzey\'in Payı',
    lordOnly: LordFaction.musakkaan,
    phaseOnly: GamePhase.phase1,
    questionVariations: [
      '''Savaş bitti. Köy düştü. Askerler ganimet topluyor. Musakkaan\'ın kuralı basit: beş pay asker, bir pay komutan, bir pay lord.

Ama karşındaki erzak deposu lordun haberi olmadan çok daha zengin. Payından fazlasını alabilirsin. Kimse saymaz.''',
    ],
    choices: [
      Choice(textVariations: ['Payını aldın, fazlasına dokunmadın. Kuzey yasası bu.', 'Kural kuralı. Fazlasına el sürmek köpeklerin işi.'], statEffects: {'sadakat': 2, 'onur': 1}, statLabel: 'Sadakat +2 · Onur +1', prestigeEffect: 2),
      Choice(textVariations: ['Fazlasını aldın ve savaş sandığına gömdün. Kim bilecek?', '"Savaşın hakkı." Deponun anahtarını cebine koydun.'], statEffects: {'hirs': 2, 'guc': 1}, statLabel: 'Hırs +2 · Güç +1'),
      Choice(textVariations: ['Fazlasını aldın ama askerlere dağıttın. Sadakati böyle satın alırsın.', '"Bu gece herkes doyacak." Askerler seni sevdi.'], statEffects: {'liderlik': 2, 'sadakat': 1}, statLabel: 'Liderlik +2 · Sadakat +1', prestigeEffect: 3),
    ],
  ),

  // ══════════════════════════════════════════════════════
  // DEMİR YÜREK OSMANİYE'ye özel
  // ══════════════════════════════════════════════════════
  GameEvent(
    id: 'post_osmaniye_gecit',
    triggerAge: 22, baseAge: 22,
    title: 'Dağ Geçidinin Kanunu',
    lordOnly: LordFaction.demirYurekOsmaniye,
    phaseOnly: GamePhase.phase1,
    questionVariations: [
      '''Demir Yürek\'in komutasında dağ geçidini tutuyorsunuz. Kış erken geldi; erzak yarıya düştü, askerler dondu, moral sıfıra yaklaştı.

Bir kısım asker geri çekilmeyi önerdi. "Ölmek için burada beklemek zorunda değiliz."

Osmaniye\'nin kuralı basit: geçit tutulur ya da herkes ölür. Geri çekilme yoktur.''',
    ],
    choices: [
      Choice(textVariations: ['"Bu geçitten kimse geçmez. Bugün, yarın, asla." Donarak beklediniz.', 'Dişini sıktın. Herkes duydu.'], statEffects: {'dayaniklilik': 3, 'onur': 2}, statLabel: 'Dayanıklılık +3 · Onur +2', prestigeEffect: 5),
      Choice(textVariations: ['Geri çekilme önerisinı kabul ettin. Yaşamak için.', '"Akıllı geri çekilme de taktiktir." Ama Osmaniye\'nin gözünden düştün.'], statEffects: {'dayaniklilik': 1, 'onur': -2}, statLabel: 'Dayanıklılık +1 · Onur −2', prestigeEffect: -4),
      Choice(textVariations: ['Erzakı yeniden organize ettin. Herkese daha az ama daha uzun yeter.', 'Matematikle çözdün. Geçidi de tuttun, kimse de donmadı.'], statEffects: {'kurnazlik': 2, 'dayaniklilik': 2}, statLabel: 'Kurnazlık +2 · Dayanıklılık +2', prestigeEffect: 3),
    ],
  ),

  // ══════════════════════════════════════════════════════
  // GÖNÜLÇELEN AHMET'e özel
  // ══════════════════════════════════════════════════════
  GameEvent(
    id: 'post_ahmet_elci',
    triggerAge: 22, baseAge: 22,
    title: 'Düşman Elçisi',
    lordOnly: LordFaction.gonulcelenAhmet,
    phaseOnly: GamePhase.phase1,
    questionVariations: [
      '''Gönülçelen Ahmet seni komşu krallığa elçi olarak gönderdi. "Savaş olmadan kazanırsın" dedi. "Bunu bana göster."

Karşı lord salonunda seni küçük düşürmeye çalışıyor. "Ahmet\'in adamları artık saray jestercileri mi oluyor?" dedi ve güldü.

Büyükelçiler izliyor. Bu an kıtaya anlatılacak.''',
    ],
    choices: [
      Choice(textVariations: ['"Lord." Gülümsedın. "Jesterler herkesi güldürür. Elçiler herkesi susturur." Diplomatik puanın arttı.', 'Kelimelerle oynadın. Salonu güldürdün ama karşı lordun itirazını kökten kestın.'], statEffects: {'ikna': 3, 'politik': 2}, statLabel: 'İkna +3 · Politik +2', prestigeEffect: 5),
      Choice(textVariations: ['Kılıcına elini götürdün. "Tekrar söyleyin." Gerilim zirve yaptı.', '"Sözlerini geri alın." Savaşın eşiğine gelindi.'], statEffects: {'yigitlik': 2, 'guc': 1}, statLabel: 'Yiğitlik +2 · Güç +1', prestigeEffect: -3),
      Choice(textVariations: ['Ayrıntıları not ettın. Savunmaya geçmedin. Bilgiyi sakladın.', '"Bu konuyu Ahmet Lord ile konuşalım." Kaçtın ama zekice.'], statEffects: {'kurnazlik': 2, 'politik': 1}, statLabel: 'Kurnazlık +2 · Politik +1', prestigeEffect: -1),
    ],
  ),

  // ══════════════════════════════════════════════════════
  // YİĞİT KRAL KATİLİ'ye özel
  // ══════════════════════════════════════════════════════
  GameEvent(
    id: 'post_yigit_entrika',
    triggerAge: 22, baseAge: 22,
    title: 'Taht Oyunları',
    lordOnly: LordFaction.yigitKralKatili,
    phaseOnly: GamePhase.phase1,
    questionVariations: [
      '''Yiğit Lord\'un sarayında bir fısıltı dolaşıyor: bir general ihanet ediyor, başka bir krallıkla yazışıyor.

Lord seni çağırdı. "Bu haberi doğrula. Kanıt bul. Ama kimse bilmemeli." Gözleri buzdan yapılmış gibiydi.

Gizli görevi kabul ettin. Nasıl yapacaksın?''',
    ],
    choices: [
      Choice(textVariations: ['Generalin odasına gece girdin. Mektupları buldun, kopyaladın.', 'Gölgede hareket ettin. Gizli ama verimli.'], statEffects: {'kurnazlik': 3, 'ceviklik': 1}, statLabel: 'Kurnazlık +3 · Çeviklik +1', prestigeEffect: 4),
      Choice(textVariations: ['Generalin yakınındaki adamları satın aldın. Bilgiyi aldın.', 'Para konuşur. Ucuz yol ama etkili.'], statEffects: {'ikna': 2, 'hirs': 1}, statLabel: 'İkna +2 · Hırs +1', prestigeEffect: 2),
      Choice(textVariations: ['Generalin kendisiyle konuştun. Suçladın, köşeye sıkıştırdın.', 'Yüz yüze. İtiraf ya da inkâr. Sen karar verdin.'], statEffects: {'liderlik': 2, 'zalimlik': 1}, statLabel: 'Liderlik +2 · Zalimlik +1', prestigeEffect: 3),
    ],
  ),

  // ══════════════════════════════════════════════════════
  // FAZ 2 — BÜYÜK POLİTİK KRİZ (tüm lordlar)
  // ══════════════════════════════════════════════════════
  GameEvent(
    id: 'post_faz2_lord_suphe',
    triggerAge: 27, baseAge: 27,
    title: 'Lordun Şüphesi',
    phaseOnly: GamePhase.phase2,
    questionVariations: [
      '''Lordun seni özel odasına çağırdı. Sarayın koridorlarında ayak sesleri azalmıştı. Kapıyı kapattı.

"Prestijin tehlikeli seviyelere ulaştı. Askerler senin adını çok sık söylüyor." Gözlerinde soru var: "Sadık mısın?"

Bu soru bir sınav. Yanlış cevap vermek bile tehlikeli.''',
    ],
    choices: [
      Choice(textVariations: ['"Lorduma sonsuza dek bağlıyım." Yemin ettin. Samimi miydin, değil miydin...', '"Hayatım ve kılıcım sizin." Diz çöktün.'], statEffects: {'sadakat': 2, 'liderlik': 1}, statLabel: 'Sadakat +2 · Liderlik +1', prestigeEffect: 2),
      Choice(textVariations: ['Kelimelerle oynadın. Ne evet ne hayır. Sanatçı gibi.', '"Lordum, prestij güç değil, hizmettir." Şiirle geçiştirdin.'], statEffects: {'ikna': 2, 'kurnazlik': 1}, statLabel: 'İkna +2 · Kurnazlık +1', prestigeEffect: 1),
      Choice(textVariations: ['"Ve ben de bu gücü hakediyorum." Gözlerini kaçırmadın.', 'Tehdit mi bu? Yoksa bir teklif mi? İkisi de olabilir.'], statEffects: {'hirs': 2, 'liderlik': 2}, statLabel: 'Hırs +2 · Liderlik +2', setsFlag: 'lorda_meydan_okuma', prestigeEffect: -3),
    ],
  ),

];
