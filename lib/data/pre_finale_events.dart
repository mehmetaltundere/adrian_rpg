import '../models/choice.dart';
import '../models/event.dart';
import '../models/game_flags.dart';

// Pre-finale olay havuzu (yaş 7-20)
// GameManager bunları alır, yaş 20 finali hariç yaşlarını karıştırır.
List<GameEvent> buildPreFinaleEvents() => [

  GameEvent(
    id: 'pre_ilk_kivircim',
    triggerAge: 7, baseAge: 7,
    title: 'Çamurdaki İlk Kıvılcım',
    questionVariations: [
      'Güneş batıya kaçarken dar sokak çamurla bulanıktı. {dost} ile birlikte tahta kılıçlarınızı savuruyordunuz. Derken {hayta} gözüktü. Lordun oğlu. Sinsi bir sırıtışla {dost}\'un tahta kılıcını çekip aldı ve onu çamura devirdi.\n\n"Bir şey söyleyecek misin?" der gibi bakıyor.',
      'Pazar meydanı çocuklarla doluydu. {dost}, haftalar önce kıl parçalarından yaptığı mızrağı elinde tutuyordu. {hayta} tam ortadan geldi. Mızrağı kapıp yere fırlattı ve üstüne bastı.\n\n{hayta} seninle göz göze geldi ve bekledi.',
    ],
    choices: [
      Choice(textVariations: ['Öfke gözlerini bulanıklaştırdı. Düşünmeden fırladın ve {hayta}\'ya yumruğunu indirdin.', 'Küçük yumrukların sıkıldı. Bir adım öne çıkıp saldırdın.'], statEffects: {'guc': 1, 'yigitlik': 1}, statLabel: 'Güç +1 · Yiğitlik +1'),
      Choice(textVariations: ['Soğukkanlı kaldın. Yerden taşı aldın, fırlattın ve arka sokaklara daldın.', 'El çabukluğu. Taşı aldın, attın ve sisin içinde kayboldun.'], statEffects: {'ceviklik': 1, 'kurnazlik': 1}, statLabel: 'Çeviklik +1 · Kurnazlık +1'),
      Choice(textVariations: ['{dost}\'u yerden kaldırdın. Başını eğdin ve oradan uzaklaştın.', 'Bu savaşı kazanamazsın. {dost}\'un kolundan tutup sessizce çekildin.'], statEffects: {'dayaniklilik': 1, 'politik': 1}, statLabel: 'Dayanıklılık +1 · Politik +1'),
    ],
  ),

  GameEvent(
    id: 'pre_aclik',
    triggerAge: 9, baseAge: 9,
    title: 'Açlık Sınavı',
    questionVariations: [
      'Kış bu yıl erken geldi. Fırıncı {tacir} bugün taze somun çıkardı. Sıcak, mis kokulu, altın sarısı. Tam o anda içeri girdi {tacir}, çırağına bağırmaya başladı. Tezgah boş kaldı.\n\nKimse görmüyordu. Şimdi.',
      'Pazar günüydü. Tezgah sahibi birinin kavgasını ayırmaya gitti. Karnın üç gündür tam dolmamıştı.\n\nBakan yoktu. Ya şimdi?',
    ],
    choices: [
      Choice(textVariations: ['Tezgahı devirdin; ortalık karışınca ekmekleri kapıp koştun.', 'Hız ve güç. Tezgaha vurdun, düşenleri topladın.'], statEffects: {'guc': 1, 'vahset': 1}, statLabel: 'Güç +1 · Vahşet +1'),
      Choice(textVariations: ['Paltonun altına sıkıştırdın. El çabukluğu, göz çabukluğu.', 'Sanki geçiyormuş gibi yaptın. Parmakların ekmeke değdi.'], statEffects: {'kurnazlik': 2}, statLabel: 'Kurnazlık +2'),
      Choice(textVariations: ['Elini uzatmak istedin ama içinde bir şey duraksattı. Odun kırmayı teklif ettin.', 'Çalmak aklından geçmedi. Gidip iş karşılığı yiyecek istedin.'], statEffects: {'dayaniklilik': 2, 'onur': 1}, statLabel: 'Dayanıklılık +2 · Onur +1'),
    ],
  ),

  GameEvent(
    id: 'pre_dogal',
    triggerAge: 11, baseAge: 11,
    title: 'Vahşi Doğanın Sınavı',
    questionVariations: [
      'Orman sakin olduğunda daha tehlikeli hissettiriyor. Odun toplarken duyuldu; genç bir kurt, avcı kapanına sıkışmış. Gözleri seni bulduğunda bekledi; ne kaçmak ne saldırmak için, sadece bekledi.\n\nKarar senindi.',
      'Tepeden inerken kaya yarığından bir hışırtı duyuldu. Yaralı bir doğan. Kanadı kırılmış, gözleri yarı kapalı. Onu bırakırsan bugün ölürdü.',
    ],
    choices: [
      Choice(textVariations: ['Pratik düşündün: hayvan zaten mahvolmuş. Baltayı kaldırdın, bitirdin, postu aldın.', 'Merhamet bu; değil mi? Acısına son verdin.'], statEffects: {'guc': 1, 'vahset': 1}, statLabel: 'Güç +1 · Vahşet +1'),
      Choice(textVariations: ['Yavaşça kapanı açtın. Yarasını sardın. Ormana bıraktın.', 'Parmakların kanla karıştı ama kapanı söktün.'], statEffects: {'ikna': 1, 'merhamet': 2}, statLabel: 'Merhamet +2 · İkna +1'),
      Choice(textVariations: ['Doğanın kanunu bu. Sen karışmamalısın.', 'Elini uzatmadın. İçinde bir şey sızladı ama geçti.'], statEffects: {'dayaniklilik': 2}, statLabel: 'Dayanıklılık +2'),
    ],
  ),

  GameEvent(
    id: 'pre_servet',
    triggerAge: 13, baseAge: 13,
    title: 'Yabancı Servet',
    questionVariations: [
      'Zengin bir {tacir} önden yürüyor, hizmetçileri arkadan sürüklüyordu. Tam senin yanından geçerken duyuldu: takır. Ağır bir altın kese çamura düştü. {tacir} fark etmemişti.\n\nKimse bakmıyordu.',
      'Gece geç vakitti. Sarhoş bir soylu atından geçiyordu. Sallanıyordu. Mızrak boyunca uzanan kılıf açılmış, içindeki yüzük yere düşmüştü: büyük, ağır, altın.\n\nBir anda şehir sessizdi.',
    ],
    choices: [
      Choice(textVariations: ['Koştun, yakaladın, sahibine uzattın. Onur böyle korunur.', '"Düşürdünüz!" diye seslenerek uzandın ve geri verdin.'], statEffects: {'onur': 2, 'politik': 1}, statLabel: 'Onur +2 · Politik +1', prestigeEffect: 2),
      Choice(textVariations: ['Keseyi açtın. Birkaç altın çıkardın, kalanı kapattın ve geri verdin.', '"Yeterince zenginler zaten." Biraz aldın, gerisi sahibine.'], statEffects: {'kurnazlik': 1, 'ikna': 1}, statLabel: 'Kurnazlık +1 · İkna +1'),
      Choice(textVariations: ['Cebine koydun. Yürüdün. Arkana bakmadın.', '"Bu benim şansım." Keseyi sıkıştırdın ve sessizce uzaklaştın.'], statEffects: {'hirs': 2}, statLabel: 'Hırs +2'),
    ],
  ),

  GameEvent(
    id: 'pre_silah',
    triggerAge: 15, baseAge: 15,
    title: 'Silahın Yemini',
    questionVariations: [
      'Yıllardır biriktirdin. Demircinin körüğü alev alev yanıyordu. "Neye ihtiyacın var?" dedi adam. Bugün kaderine ismini verecek silahı seçecektin.',
      'Kasaba turnuvasında üçüncü olmuştun. Komutan seni kenara çekti: "Kışlanın silah deposundan bir silah seç, senin olsun." Depo kapısı açıldığında gözlerin kamaştı.',
    ],
    choices: [
      Choice(textVariations: ['Çift elli kılıç ya da savaş baltası. Ağır, yıkıcı, dürüst.', 'En büyük, en ağır silah. Güçle ezersin.'], statEffects: {'guc': 2, 'yigitlik': 1}, statLabel: 'Güç +2 · Yiğitlik +1'),
      Choice(textVariations: ['Hançer. Karanlıkta bile parlamamalı.', 'Kısa, tırtıklı, gizli. Gece silahı. Senin silahın.'], statEffects: {'ceviklik': 2, 'kurnazlik': 1}, statLabel: 'Çeviklik +2 · Kurnazlık +1'),
      Choice(textVariations: ['Porsuk ağacı yayı. Düşman seni görmeden sen onu görürsün.', 'Gergin kirişi, esnek sapı. Uzak hedef, kesin ölüm.'], statEffects: {'ceviklik': 1, 'yigitlik': 2}, statLabel: 'Çeviklik +1 · Yiğitlik +2'),
    ],
  ),

  GameEvent(
    id: 'pre_kavga',
    triggerAge: 16, baseAge: 16,
    title: 'Handa Çıkan Kavga',
    questionVariations: [
      'Gece hanı dumanlıydı. Garson kız yeni bir sürahi getirdi. Askerlerden biri kolunu tuttu, bırakmadı. Hancı köşede kaskatı kesildi.\n\nKimse müdahale etmiyordu.',
      'Pazar günü kalabalığında bir dul kadın kumaş satmaya çalışıyordu. {tacir} tartışmaya başladı. Kadın ağlamak üzereydi. Etraf bakıyordu ama yürüyüp geçiyordu.',
    ],
    choices: [
      Choice(textVariations: ['Duraksama olmadı; kalktın, bağırdın ve kavgaya girdin.', 'Masayı ittirdin, araya girdin.'], statEffects: {'yigitlik': 2, 'guc': 1}, statLabel: 'Yiğitlik +2 · Güç +1', prestigeEffect: 1),
      Choice(textVariations: ['Soğukkanlı kaldın. Adamlara birer içki ısmarlayıp konuşarak dışarı çıkardın.', '"Hadi dışarıya bakalım, dostum." Kelimelerle yönlendirdin.'], statEffects: {'politik': 1, 'ikna': 2}, statLabel: 'Politik +1 · İkna +2'),
      Choice(textVariations: ['Sen kavgaya girmedin. Ama adamların masada unuttukları parayı cebine attın.', 'Kargaşadan faydalandın; parayı aldın ve seyirci gibi oturman devam etti.'], statEffects: {'kurnazlik': 2}, statLabel: 'Kurnazlık +2'),
    ],
  ),

  GameEvent(
    id: 'pre_sadakat',
    triggerAge: 17, baseAge: 17,
    title: 'Sadakat Sınavı',
    questionVariations: [
      'Kışla yatakhanesi sessizdi. {dost} gecenin üçünde {komutan}\'ın odasına girdi. Sabah {komutan} herkesi dizdi. "Kim aldı?" {dost} hiç kıpırdamıyordu. Sen biliyordun.',
      '{dost} rakip kışladan bir ulakla konuşurken gördün onu. Gizli bilgi alışverişiydi bu. Sonra {komutan} topladı herkesi. "Bilgi sızıyor." {dost} gözlerinizi arıyor, yardım istiyordu.',
    ],
    choices: [
      Choice(textVariations: ['Öne çıktın: "Ben yaptım komutanım." Arkadaşını korudin.', '"Hata bendeydi." Suçu üstlendin.'], statEffects: {'sadakat': 2, 'dayaniklilik': 1}, statLabel: 'Sadakat +2 · Dayanıklılık +1'),
      Choice(textVariations: ['Yere baktın. Gözlerini kaldırmadın. Konuşmadın.', 'Susmak da bir cevaptır. İsmin çıkmadı.'], statEffects: {'dayaniklilik': 2}, statLabel: 'Dayanıklılık +2'),
      Choice(textVariations: ['Parmağını uzattın. Kurallar var, suç var, ceza olmalı.', '{dost}\'u işaret ettin. Sert, net.'], statEffects: {'liderlik': 1, 'zalimlik': 1}, statLabel: 'Liderlik +1 · Zalimlik +1'),
    ],
  ),

  GameEvent(
    id: 'pre_ilk_kan',
    triggerAge: 18, baseAge: 18,
    title: 'İlk Kan ve Pusu',
    questionVariations: [
      'Kanyon dar ve derindi. Birliğin sessizce ilerliyordu. Sonra ok geldi. {komutan} yere düştü. Yukarıdan bağırtı. Düşman iniyor. Askerler birbirine bakıyordu.\n\nKim komuta verecek?',
      'Gece kampı kurulmuştu. Baskın. {komutan} çadırında yaralanmıştı. Karanlık ve kaos. Hiç kimse nereye saldıracağını bilmiyordu.\n\nBir lider olmadan bu gece biter.',
    ],
    choices: [
      Choice(textVariations: ['"Kalkan duvarı! Etrafımı kapatın!" Sesi çıkan sendin.', 'Kükredın. "Toplan! Sıra sıra!" Herkes seni duydu.'], statEffects: {'liderlik': 2, 'yigitlik': 2}, statLabel: 'Liderlik +2 · Yiğitlik +2', prestigeEffect: 3),
      Choice(textVariations: ['Kargaşayı kullandın. Gölgelere daldın ve düşmanı arkadan vurdun.', 'Ön değil, yan. Hızlı, sessiz, gizli.'], statEffects: {'liderlik': 1, 'ceviklik': 2}, statLabel: 'Liderlik +1 · Çeviklik +2'),
      Choice(textVariations: ['Savaş kaybedilmişti. Zırhını bıraktın, ormana daldın.', 'Koştun. Arkana bakmadan. İçinde bir şey kırıldı ama koştun.'], statEffects: {'dayaniklilik': 2, 'onur': -2}, statLabel: 'Dayanıklılık +2 · Onur −2', prestigeEffect: -3),
    ],
  ),

  GameEvent(
    id: 'pre_casus',
    triggerAge: 18, baseAge: 18,
    title: 'Düşmüş Casus',
    questionVariations: [
      'Muharebe sonrasında orman sessizdi. Yaralıları toplarken bir inilti duyuldu. Düşman üniformalı biri yatıyordu. "Öldürme beni. Sana planları anlatırım; üs yerlerini, komuta zincirini, her şeyi."\n\n"Sadece yaşamak istiyorum."',
      'Nehir kıyısında bir figür gördün; elleri havada. Düşman ulağıydı. "Esir almak istersen al. Ama paketlerin içeriğini anlatırsam, beni serbest bırakır mısın?"',
    ],
    choices: [
      Choice(textVariations: ['Planları dinledin. Sonra işini soğukkanlılıkla bitirdin.', 'Konuşturttun. Öğrendin. Ve gözlerinin içine bakarak bitirdin.'], statEffects: {'zalimlik': 2, 'sadakat': 1}, statLabel: 'Zalimlik +2 · Sadakat +1'),
      Choice(textVariations: ['Planları dinledin. Sözünü tutup kaçmasına izin verdin.', 'Anlaşma yaptın ve dürüstçe yerine getirdin.'], statEffects: {'onur': 2, 'merhamet': 1}, statLabel: 'Onur +2 · Merhamet +1'),
      Choice(textVariations: ['Planları dinlemeden bağladın ve {komutan}\'a teslim ettin.', 'Canlı casus daha kıymetli. Bağla, teslim et.'], statEffects: {'liderlik': 2}, statLabel: 'Liderlik +2', prestigeEffect: 2),
    ],
  ),

  GameEvent(
    id: 'pre_ganimeт',
    triggerAge: 19, baseAge: 19,
    title: 'Ganimet ve Vicdan',
    questionVariations: [
      'Köy üç saatte alınmıştı. Bodrum kata baktın. Yaşlı bir adam köşeye sığınmış, ağzına kadar dolu gümüş sandık yanında. "Lütfen," dedi. Başka bir şey söylemedi.',
      'Ahırın dibinde iki çocuk samanın altına saklanmıştı. Küçük olanı şişkin bir bezden torba tutuyordu; altın sesleri çıkarıyordu. "Babamızın," dedi büyük olan.',
    ],
    choices: [
      Choice(textVariations: ['Adamı kenara ittirdin, gümüşleri aldın. Savaşın kuralı bu.', '"Savaşın ganimeti." Aldın ve çıktın.'], statEffects: {'hirs': 2}, statLabel: 'Hırs +2'),
      Choice(textVariations: ['Adama dokunmadın, gümüşe de dokunmadın. Kapıyı kapattın.', '"Burada kimse yok," dedin dışarıya.'], statEffects: {'merhamet': 2, 'onur': 1}, statLabel: 'Merhamet +2 · Onur +1', prestigeEffect: 2),
      Choice(textVariations: ['Kendin almadın. Ama diğer askerlere haber verip komisyon istedin.', '"Ben almam. Ama söylerim, bir payım olsun."'], statEffects: {'kurnazlik': 2, 'politik': 1}, statLabel: 'Kurnazlık +2 · Politik +1'),
    ],
  ),

  // ══════════ YAŞ 20 FİNALİ — ASLA DEĞİŞMEZ ══════════
  GameEvent(
    id: 'pre_finale_arena',
    triggerAge: 20, baseAge: 20,
    title: 'Kader Arenası',
    questionVariations: [
      '''Başkent arenası bu kadar dolduğunda duvarlar titrerdi.

Tüm kıtanın elçileri, generalleri, tüccarları sıralara dolmuştu. Kum üstünde yürürken her adımda hissediyordun; binlerce gözün ağırlığı. Bu gün adını kıtaya kazıyacak ya da unutulacakların arasına katılacaktın.

Turnuva başlamadan önce {komutan} yanına geldi: "Nasıl savaşacaksın?"

Yirmi yıl bu anı için. Nasıl bitecekti?''',
    ],
    choices: [
      Choice(textVariations: ['En ağır zırhı giyin, en büyük silahı aldın. Gücünle ez, hepsi bu.', 'Savunma yok, geri çekilme yok. Sadece güç ve ileri.'], statEffects: {'guc': 3, 'yigitlik': 2}, statLabel: 'Güç +3 · Yiğitlik +2', prestigeEffect: 5),
      Choice(textVariations: ['Deri zırh, hızlı ayaklar. Yorulsunlar, sonra vur.', 'Dans gibi savaştın; etraflarında döndün, yorulduktan sonra vurdun.'], statEffects: {'ceviklik': 3, 'yigitlik': 2}, statLabel: 'Çeviklik +3 · Yiğitlik +2', prestigeEffect: 5),
      Choice(textVariations: ['Zırhına zehir sürdün. Kazanmak için her yol mübahtı.', 'Gizli bitki özü; silaha, zırha. Kim sorgular kazananı?'], statEffects: {'kurnazlik': 3, 'ikna': 2}, statLabel: 'Kurnazlık +3 · İkna +2', prestigeEffect: 4),
    ],
    priority: 100, // her zaman en son pre-finale eventi olarak gösterilir
  ),
];
