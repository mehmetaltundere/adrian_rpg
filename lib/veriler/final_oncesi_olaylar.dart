import '../modeller/secim.dart';
import '../modeller/olay.dart';

// Her seçim net bir lord yoluna işaret eder (7 lord × 14 stat, ceviklik/merhamet yok)
// Lord → stat eşleşmesi:
//   Musakkaan       → guc, vahset
//   Kızıl Şafak     → liderlik, sadakat
//   Osmaniye        → dayaniklilik, onur
//   Ahmet           → politik, ikna, kurnazlik
//   Deli Mehmet     → yigitlik, kaos
//   Yiğit Kral      → liderlik, zalimlik
//   Kankusturan     → acimasizlik, hirs

List<GameEvent> buildPreFinaleEvents() => [

  GameEvent(
    id: 'pre_tahta_kilic',
    triggerAge: 7, baseAge: 7,
    title: 'Tahta Kılıçlar ve Gerçek Çamur',
    questionVariations: [
      'Yaz sıcağının yeryüzünü kavurduğu o günlerden biriydi. Köyün dar, tozlu sokaklarında güneş ışığı altın bir örtü gibi seriliyordu.\n\nSen ve {dost}, ellerinizdeki tahta kılıçlarla kıyasıya bir düello yapıyordunuz. Her vuruş bir zafer çığlığı, her savuşturma bir kahkaha...\n\nDerken o belirdi. Lordun şımarık yeğeni {hayta}. Sinsi sırıtışını her zaman tanırdın. Hiç konuşmadan {dost}\'un tahta kılıcını kaptı ve onu tekmeleyerek çamura itti.\n\nÇevredeki çocuklar sustu. Rüzgar bile durmuş gibiydi. {hayta} gözlerini sana dikmiş, ne yapacağını bekliyordu.',
      'Akşamüstü güneşi köyün üzerine turuncu bir gölge düşürürken, sen ve {dost} her zamanki gibi sokak düellosundaydınız. Tahta kılıçlarınız birbirine çarptıkça toz bulutları yükseliyordu.\n\nAma o an {hayta} köşeden çıkıverdi. Lordun yeğeni, her zamanki o küçümseyici bakışıyla. Bir hamleyle {dost}\'un kılıcını kaptı ve onu yere devirdi.\n\nSessizlik çöktü. Herkes sana bakıyordu.',
    ],
    choices: [
      Choice(
        textVariations: ['Hiç düşünmeden yumruğunu sıktın ve üzerine atladın. Yumruklar konuşur!'],
        statEffects: {'guc': 2, 'vahset': 1},
        statLabel: 'Güç +2 · Vahşet +1',
        outcomeText: 'Yumruğun {hayta}\'nın çenesine çarptığında, çevredeki çocuklar şok olmuş gözlerle izledi. {hayta} yere serildi, tahta kılıç elinden fırladı.\n\n{dost} çamurdan doğrulurken gözlerinde minnettarlık vardı. O günden sonra köyde kimse sana bulaşmaya cesaret edemedi.\n\nAma {hayta}\'nın gözlerindeki kin... o asla sönmeyecekti.',
      ),
      Choice(
        textVariations: ['Zekice bir manevrayla arkasına dolandın, çelme takıp onu kendi çamuruna düşürdün.'],
        statEffects: {'kurnazlik': 2, 'ikna': 1},
        statLabel: 'Kurnazlık +2 · İkna +1',
        outcomeText: '{hayta} ne olduğunu anlamadan yüzüstü çamura yapıştı. Etraf kahkahadan çınlarken, o utancından kıpkırmızı oldu.\n\nDövüş bile etmedin. Zekice bir hamleyle onu rezil ettin. {dost} "Senin gibi bir dost bulunmaz!" dedi.\n\n{hayta} kalktığında seni kimseye şikayet edemedi. Çünkü herkes gülüyordu.',
      ),
      Choice(
        textVariations: ['Kavgaya girmek yerine çevredekileri örgütleyip {hayta}\'yı topluluk önünde mahcup ettin.'],
        statEffects: {'liderlik': 2, 'sadakat': 1},
        statLabel: 'Liderlik +2 · Sadakat +1',
        outcomeText: '"Hepimiz gördük ne yaptığını!" diye bağırdın. Çevredeki çocuklar birer birer yanına geldi. {hayta} bir anda kendini yalnız buldu.\n\nKalabalık onu yuhalayınca, lordun yeğeni olmasına rağmen utancından kaçtı. {dost} sana minnettar gözlerle baktı.\n\nO gün herkes anladı — sen sadece dövüşen değil, birleştiren birisin.',
      ),
    ],
  ),

  GameEvent(
    id: 'pre_hazine_avi',
    triggerAge: 9, baseAge: 9,
    title: 'Çalıntı Harita ve Eski Orman',
    questionVariations: [
      'Güneş tepedeyken {dost} nefes nefese yanına geldi. Elindeki sararmış kağıdı açtığında gözlerin parladı — kasabanın yaşlı {tacir}\'den aşırdığı eski bir hazine haritasıydı.\n\nHarita, ormanın derinliklerindeki unutulmuş bir mahzeni işaret ediyordu. Efsaneye göre orada eski bir lordun gömülü altınları vardı.\n\nAma orman... Orman tehlikeliydi. Kurtlar, uçurumlar, karanlık geçitler. Yetişkinler bile girmekten çekinirdi.\n\n"Ne yapacağız?" diye sordu {dost}, gözleri heyecanla parlayarak.',
      'Bir öğle vakti {dost} heyecanla koşarak geldi. Avucunda katlanmış, yırtık pırtık bir harita vardı. {tacir}\'in dükkânından çalmıştı.\n\nHarita, Karanlık Orman\'ın derinliklerindeki bir mahzene işaret ediyordu. "Altınlar orada" dedi {dost} fısıltıyla.\n\nOrman hakkında herkes aynı şeyi söylerdi: Giren çıkamaz. Ama macera kanınızda kaynar.',
    ],
    choices: [
      Choice(
        textVariations: ['"Hadi gidelim!" diyerek en öne geçtin. Karanlık mağaralara ilk giren sen oldun.'],
        statEffects: {'yigitlik': 2, 'kaos': 1},
        statLabel: 'Yiğitlik +2 · Kaos +1',
        outcomeText: 'Ormanın derinliklerinde, yosun kaplı kayaların arasında mahzeni buldun. İçeride çürümüş sandıklar, paslanmış kılıçlar ve bir avuç eski gümüş sikke vardı.\n\nBüyük hazine değildi. Ama karanlığa ilk adımı atan sen oldun. {dost} arkandan gelirken eli titriyordu.\n\nO gece köye döndüğünde, gözlerinde bir ateş vardı. Artık karanlıktan korkmuyordun.',
      ),
      Choice(
        textVariations: ['Ekibe görev dağılımı yaptın, ormanda düzenli bir keşif ekibi kurdun.'],
        statEffects: {'sadakat': 2, 'liderlik': 1},
        statLabel: 'Sadakat +2 · Liderlik +1',
        outcomeText: 'İşi organize ettin. Bir çocuk gözcü, biri yol işaretçisi, sen de öncü. {dost} haritayı okudu, sen yönlendirdin.\n\nMahzeni güvenle buldunuz. İçindeki sikkeleri eşit paylaştırdın. Kimse yaralanmadı, kimse kaybolmadı.\n\nÇocuklar sana "Komutan" demeye başladı o günden sonra.',
      ),
      Choice(
        textVariations: ['Haritayı yırttın. Geceleri tek başına gidip hazineyi kendine saklamayı planladın.'],
        statEffects: {'hirs': 2, 'acimasizlik': 1},
        statLabel: 'Hırs +2 · Acımasızlık +1',
        outcomeText: '{dost}\'un yüzü düştü ama umursamadın. Gece herkes uyurken tek başına ormana daldın.\n\nMahzeni buldun. İçinde az da olsa gümüş sikke vardı. Hepsini cebine attın.\n\nErtesi gün {dost} üzgün gözlerle sordu: "Harita nerede?" Omuz silktin. O gün bir arkadaşlık çatladı. Ama cebin doluydu.',
      ),
    ],
  ),

  GameEvent(
    id: 'pre_kirik_cam',
    triggerAge: 11, baseAge: 11,
    title: 'Kırılan Vitrin',
    questionVariations: [
      'Yağmurlu bir ikindi vakti. Meydanda arkadaşlarınla taş atıştırma oyunu oynuyordunuz. Islak taşlar elden kaydı, attığın taş havada süzülüp {tacir}\'in dükkânının vitrinini tuzla buz etti.\n\nCam kırılma sesi meydanda yankılandı. Bir an herkes dondu.\n\n{tacir} elinde kalın bir sopayla dışarı fırladı. Kıpkırmızı suratında öfke okunuyordu. Kimin yaptığını görmemişti ama hepiniz oradaydınız.\n\n"KİM YAPTI BUNU?!" diye gürledi.',
      'Islak bir öğleden sonra, meydanda taş atma yarışı yapıyordunuz. Hedefin ötesine geçen taş, {tacir}\'in dükkânına ulaştı. Cam paramparça oldu.\n\nDükkanın kapısı hışımla açıldı. {tacir} elinde sopayla çıktığında, yüzündeki ifade hiç iyi şeyler vaat etmiyordu.',
    ],
    choices: [
      Choice(
        textVariations: ['Öne çıktın ve "Ben yaptım" dedin. Günlerce dükkanı bedava temizleyip hatanı telafi ettin.'],
        statEffects: {'dayaniklilik': 2, 'onur': 1},
        statLabel: 'Dayanıklılık +2 · Onur +1',
        outcomeText: '{tacir} bir an şaşırdı. Böyle küçük bir çocuktan bu cesareti beklemiyordu.\n\nÜç gün boyunca dükkânı temizledin, rafları yerleştirdin, müşterilere yardım ettin. {tacir} ilk gün sert davrandı, ikinci gün yumuşadı, üçüncü gün sırtına vurarak "Helal olsun sana evlat" dedi.\n\nO günden sonra {tacir} seni gördüğünde gülümserdi.',
      ),
      Choice(
        textVariations: ['Olayı öyle anlattın ki {tacir}, vitrinin zaten çürük olduğuna ikna oldu.'],
        statEffects: {'politik': 2, 'ikna': 1},
        statLabel: 'Politik +2 · İkna +1',
        outcomeText: '"Amca, o cam çoktan çatlamıştı! Rüzgardan bile kırılırdı!" dedin. {tacir} bir an düşündü. Ardından diğer çocuklara döndü, onlar da başlarını salladı.\n\n{tacir} homurdanarak içeri girdi. Sen sırıtarak uzaklaştın.\n\nKimse ceza almadı. Ama sen bir şey öğrendin: Doğru kelimeler, doğru anda söylenirse her kapıyı açar.',
      ),
      Choice(
        textVariations: ['Suçu gülerek {hayta}\'nın üstüne attın. Sonucu umursamadın, kaos zaten güzeldi.'],
        statEffects: {'kaos': 2, 'yigitlik': 1},
        statLabel: 'Kaos +2 · Yiğitlik +1',
        outcomeText: '"O yaptı!" dedin, parmağınla {hayta}\'yı işaret ederek. {hayta}\'nın suratı bembeyaz oldu.\n\n{tacir} {hayta}\'nın yakasına yapıştı. Sen uzaklaşırken kahkaha atıyordun. Arkanda bıraktığın kaos, içinde garip bir haz uyandırıyordu.\n\nAdalet mi? Kimin umurunda. Hayat bir oyundu ve sen kuralları kendin yazıyordun.',
      ),
    ],
  ),

  GameEvent(
    id: 'pre_sokak_kopegi',
    triggerAge: 13, baseAge: 13,
    title: 'Yaralı Hayvan',
    questionVariations: [
      'Soğuk bir kış sabahı. Sokaklar buz tutmuş, nefesler buhar oluyordu. Arka sokaklardan acı bir ciyaklama yükseldi. Koşarak gittiğinde gördüğün manzara yüreğini burktu.\n\nBir sokak köpeği kasap tarafından sıkıştırılmış, fena halde dövülmüştü. Hayvan kanlar içinde, bacağı kırık, duvara sıkışmış titriyordu.\n\nKasap, gözleri kan çanağı, elindeki sopayla havaya savuruyordu: "O benim etimi çaldı! İşini bitireceğim!"\n\nKöpeğin gözleri sana kilitlendi. O bakışta yalvarış vardı.',
      'Kış ortasında arka sokaktan gelen çığlık seni durdurdu. Kasap, yaralı bir sokak köpeğini köşeye sıkıştırmış, sopayla dövüyordu.\n\n"Hırsız hayvan!" diye bağırıyordu. Köpek kanlar içinde inliyordu. Sana baktı.',
    ],
    choices: [
      Choice(
        textVariations: ['Kasabın üzerine yürüyüp baltasını elinden çekip aldın.'],
        statEffects: {'guc': 2, 'zalimlik': 1},
        statLabel: 'Güç +2 · Zalimlik +1',
        reqStats: {'guc': 2},
        outcomeText: 'Kasap seni görünce şaşırdı. Bu kadar küçük bir çocuktan bu kadar güç beklemiyordu. Baltayı elinden çektiğinde kolundan tutup seni itmek istedi ama sarsılmadın.\n\n"Bir daha bu hayvana dokunursan, sırada sen varsın" dedin. Gözlerindeki kararlılık onu dondurdu.\n\nKöpek topallayarak arkana sığındı. O gün bir can kurtardın, ama bunu merhametle değil güçle yaptın.',
      ),
      Choice(
        textVariations: ['Kasabın dikkatini dağıttın, o konuşurken köpeği gizlice kaçırdın.'],
        statEffects: {'kurnazlik': 2, 'politik': 1},
        statLabel: 'Kurnazlık +2 · Politik +1',
        outcomeText: '"Amca! Dükkanına biri girdi!" diye bağırdın. Kasap telaşla arkasını döndüğünde, köpeği kucaklayıp arka sokaktan kaçtın.\n\nKöpeği köyün dışındaki ahıra sakladın. Yarasını sardın, yemek getirdin. O gün küçük bir hile, bir canı kurtardı.\n\nKasap hiçbir zaman ne olduğunu anlamadı.',
      ),
      Choice(
        textVariations: ['Köy muhtarını bulup meseleyi resmi yoldan çözdün.'],
        statEffects: {'sadakat': 2, 'liderlik': 1},
        statLabel: 'Sadakat +2 · Liderlik +1',
        reqStats: {'liderlik': 1},
        outcomeText: 'Muhtarı buldun ve onu olay yerine getirdin. Muhtar kasabı azarladı: "Bir hayvanı bu kadar dövmek insanlık mı?"\n\nKöylüler toplanıp kasabı kınadı. Köpek bakıma alındı.\n\nSen adaleti kendi ellerin yerine toplulukla sağladın. İnsanlar seni dinliyordu.',
      ),
    ],
  ),

  GameEvent(
    id: 'pre_ilk_yemin',
    triggerAge: 15, baseAge: 15,
    title: 'Geleceğin Gölgesi',
    questionVariations: [
      'On beşinci kış geçti. Artık çocuk değilsin. Kollarında ilk kaslar beliriyor, sesin kalınlaşmaya başladı.\n\nKasabanın milis kuvvetlerine katılma yaşın geldi. Talim alanında {komutan} elinde üç farklı sembolik nişan tutuyor. Her biri farklı bir yolun kapısı.\n\n"Hangisini seçeceksin evlat?" diye sordu, gözleri senin üzerinde. "Bu seçim hayatını belirleyecek."',
      'Talim alanında {komutan} seni bekliyordu. Masanın üzerinde üç nişan dizilmişti. Ayı, Yılan ve Kurt.\n\n"Her biri bir yoldur" dedi. "Ayı dayanır, Yılan ikna eder, Kurt yırtar. Hangisi sensin?"',
    ],
    choices: [
      Choice(
        textVariations: ['Ayı Nişanı: Sarsılmaz, dayanıklı ve güçlü bir savaşçının yolu.'],
        statEffects: {'dayaniklilik': 2, 'guc': 1},
        statLabel: 'Dayanıklılık +2 · Güç +1',
        outcomeText: 'Ayı nişanını göğsüne taktığında {komutan} başını salladı. "Dağ gibi ol evlat. Rüzgar eser, fırtına kopar ama dağ yerinde durur."\n\nO günden sonra antrenmanların sertleşti. Ağır taşlar taşıdın, soğuk suya daldın, uykusuz nöbet tuttun.\n\nAma hiçbiri seni kıramadı.',
      ),
      Choice(
        textVariations: ['Yılan Nişanı: Diplomasi ve ikna ile her kapıyı açarsın.'],
        statEffects: {'ikna': 2, 'politik': 1},
        statLabel: 'İkna +2 · Politik +1',
        outcomeText: 'Yılan nişanını aldığında {komutan} gülümsedi. "Kılıç her kapıyı kırar. Ama anahtar sadece doğru kapıyı açar."\n\nMüzakere dersleri, retorik, beden dili... Savaşçılar kılıç kuşanırken sen kelime kuşandın.\n\nÇünkü doğru kelime, bin kılıçtan keskindir.',
      ),
      Choice(
        textVariations: ['Kurt Nişanı: Hırs ve yırtıcılığın yolu. Ne gerekiyorsa onu yapacaksın.'],
        statEffects: {'hirs': 2, 'acimasizlik': 1},
        statLabel: 'Hırs +2 · Acımasızlık +1',
        outcomeText: 'Kurt nişanını kaptığında {komutan}\'ın yüzünde endişeli bir gölge belirdi. "Kurt güçlüdür ama yalnızdır. Yalnızlık seni yiyebilir evlat."\n\nUmursamadın. Gece antrenmanlarına başladın. Acı çektin, kanattın, ama her seferinde daha güçlü kalktın.\n\nKurt yalnız avlanır. Ama avını asla kaçırmaz.',
      ),
    ],
  ),

  GameEvent(
    id: 'pre_buyuk_saka',
    triggerAge: 17, baseAge: 17,
    title: 'Kontrolden Çıkan Gece',
    questionVariations: [
      'Bahar festivalinin son gecesi. Şarap dolu fıçılar meydanda, ateşler gökyüzünü aydınlatıyor. Gençlik kanınız kaynarken büyük bir iddiaya girdiniz: Lordun heykelinin yüzünü kırmızıya boyayacaksınız.\n\nGece yarısı, ay ışığında heykelin başına tırmandın. Kırmızı boyayı sürerken bir fısıltı duydun. Sonra meşaleler belirdi. Muhafızlar!\n\n"DURUN! KİMSİNİZ?!" Üç muhafız hızla yaklaşıyordu.',
      'Festival gecesi sarhoş cesaretinle lordun heykelini boyamaya karar verdiniz. Tam boyayı sürerken muhafızların meşaleleri sokağın köşesinde belirdi.\n\nKaçacak zamanınız az. Ne yapacaksın?',
    ],
    choices: [
      Choice(
        textVariations: ['Muhafızların üzerine doğrudan koşup onları geçerek şanlı bir şekilde kaçtın.'],
        statEffects: {'yigitlik': 2, 'vahset': 1},
        statLabel: 'Yiğitlik +2 · Vahşet +1',
        reqStats: {'yigitlik': 2},
        outcomeText: 'Muhafızlar seni görünce şaşırdı. Kaçmak yerine onlara doğru koştun! İlkinin yanından geçerken omuzladın, ikincinin arasından süzüldün.\n\nArkanda bağırışlar yükselirken sen çoktan karanlığa karışmıştın. {dost} seni köşede bekliyordu, gözleri kocaman açılmış.\n\n"Sen deli misin?!" dedi. Güldün. "Belki de."',
      ),
      Choice(
        textVariations: ['"Bu eylem kasaba meclisini protesto etmek içindi!" diyerek ateşli bir nutuk çektin.'],
        statEffects: {'politik': 2, 'ikna': 1},
        statLabel: 'Politik +2 · İkna +1',
        reqStats: {'ikna': 2},
        outcomeText: 'Muhafızlar seni yakaladığında panik yerine duruş seriledin. "Bu heykel halkı temsil etmiyor! Bu kırmızı boya, halkın kanını simgeliyor!"\n\nMuhafızlar birbirlerine baktı. Ertesi gün kasaba meclisinde konu tartışıldı. Sen ceza almadın.\n\nÜstelik birçok genç senin sözlerini tekrar ediyordu.',
      ),
      Choice(
        textVariations: ['Arkadaşlarını öne sürdün. Sen karanlığa karışırken onları olta olarak kullandın.'],
        statEffects: {'zalimlik': 2, 'kurnazlik': 1},
        statLabel: 'Zalimlik +2 · Kurnazlık +1',
        outcomeText: '"Koşun!" diye bağırdın. Arkadaşların panikle kaçarken muhafızların dikkatini çekti. Sen sessizce ters yöne yürüdün.\n\nErtesi gün arkadaşların ceza alırken sen evinde oturuyordun. {dost} sana kızgın gözlerle baktı ama kanıtlayacak bir şey yoktu.\n\nBir arkadaşlık daha çatladı. Ama sen güvendeydin.',
      ),
    ],
  ),

  GameEvent(
    id: 'pre_son_test',
    triggerAge: 19, baseAge: 19,
    title: 'Turnuva Öncesi İhanet',
    questionVariations: [
      'Gelecek ay Başkentte Büyük Turnuva var. Kıtanın en yetenekli genç savaşçıları orada boy gösterecek. Yıllarca bunun için çalıştın.\n\nBir gece {dost} nefes nefese çadırına girdi. Yüzü solgundu.\n\n"Şarabına uyku otu katmışlar, içme!" dedi fısıltıyla. "Duydum ki rakiplerinden biri, yarınki antrenman maçında seni bayıltmak için ayarlamış."\n\nKumpası kimin kurduğunu biliyordun. {hayta}\'nın izleri her yerde.',
      'Turnuvaya sayılı günler kala {dost} uyarıyla geldi: Şarabına zehir katılmış. {hayta}\'nın işi. Ne yapacaksın?',
    ],
    choices: [
      Choice(
        textVariations: ['Bunu yapanın çadırını bastın. Yüzünde kalıcı bir yara izi bıraktın — asla unutmayacak.'],
        statEffects: {'zalimlik': 2, 'acimasizlik': 1},
        statLabel: 'Zalimlik +2 · Acımasızlık +1',
        reqStats: {'guc': 3},
        outcomeText: 'Gece yarısı {hayta}\'nın çadırına girdin. Uyandığında yüzündeki dehşet ifadesini hiç unutmayacaksın.\n\nBıçağın izini sol yanağına çizdiğinde çığlık attı. "Bir daha beni zehirlemeyi dene" dedin. Ses çıkaramadı.\n\nTurnuvada kimse sana bulaşmadı. Ama geceleri çığlık sesi kulaklarından gitmiyordu.',
      ),
      Choice(
        textVariations: ['Şarabı toprağa döküp ertesi sabah hiçbir şey olmamış gibi antrenmanlarına devam ettin.'],
        statEffects: {'onur': 2, 'dayaniklilik': 1},
        statLabel: 'Onur +2 · Dayanıklılık +1',
        outcomeText: 'Şarabı sessizce toprağa döktün. Ertesi sabah hiçbir şey olmamış gibi antrenman alanına çıktın.\n\n{hayta} seni görünce şaşkınlıktan dondu. Sen gülümsedin ve kılıcını çektin.\n\nO gün antrenman maçını kazandın. En büyük intikam, düşmanına senin yıkılmadığını göstermekti.',
      ),
      Choice(
        textVariations: ['Muhafızları organize ettin, kanıtları topladın ve onu adil mahkemede yargılattın.'],
        statEffects: {'liderlik': 2, 'sadakat': 1},
        statLabel: 'Liderlik +2 · Sadakat +1',
        reqStats: {'liderlik': 2},
        outcomeText: 'Kanıtları topladın: zehirli şarap, tanıklar, {hayta}\'nın adamıyla konuşan hizmetçi. Hepsini {komutan}\'a sunduğunda, {komutan} kaşlarını kaldırdı.\n\n"Genç yaşında iyi iş" dedi. {hayta} turnuvadan men edildi ve ordudan atıldı.\n\nSen adaleti kendi ellerinle değil, sistemle sağladın. Ve herkes bunu gördü.',
      ),
    ],
  ),

  // ══════════════════════════════════════════════════════
  // YAŞ 20 FİNALİ — ASLA DEĞİŞMEZ
  // ══════════════════════════════════════════════════════
  GameEvent(
    id: 'pre_finale_arena_1',
    triggerAge: 20, baseAge: 20,
    title: 'Kader Arenası — İlk Kan',
    questionVariations: [
      '''Başkent arenasının kapıları açıldığında güneş tam tepedeydi.

Tribünler tıklım tıklım doluydu. Kıtanın yedi lordu ayrı localarında oturmuş, gözlerini sana dikmişti. Bugün bu arenadan çıkan isim, bir sonraki ordunun çekirdeğini oluşturacaktı.

Kum sıcak, hava ağırdı. Karşı kapı gıcırdadı — zincirlerini yeni kırmış, gözleri kan çanağına dönmüş bir dağ kaplanı dışarı fırladı. Seyirciler tek nefeste ayağa kalktı.

Hayvan sana baktı. Sen de ona. Kaplan hücum etti.''',
    ],
    choices: [
      Choice(
        textVariations: [
          'Yere çöktün, son anda ayağa fırlayıp kaplanı havada karşıladın — ağırlığını ona yükleyerek yere çaldın.',
          'Adım atmadın. Hayvan yaklaşırken mızrağını tuttu, hamlesiyle kendi hızına yenik düştü.',
        ],
        statEffects: {'guc': 3, 'vahset': 2},
        statLabel: 'Güç/Vahşet',
        prestigeEffect: 5,
        outcomeText: 'Kaplan yere çakıldığında tribünler gürledi. Kanın tadını henüz almıştın. Lordların gözleri hâlâ sende.',
      ),
      Choice(
        textVariations: [
          'Yana kaydın, kaplanın pençesi seni sıyırdı — tam o an kılıcın karnına saplandı.',
          'Hız senin alanındı. Hayvan dönerken sen çoktan arkasındaydın.',
        ],
        statEffects: {'ikna': 3, 'kurnazlik': 2},
        statLabel: 'İkna/Kurnazlık',
        prestigeEffect: 5,
        outcomeText: 'Kaplan senin nerede olduğunu hiç anlayamadı. Seyirciler önce şaşırdı, sonra çılgına döndü.',
      ),
      Choice(
        textVariations: [
          'Geri çekilip mızrağı kuma saplanmış bıraktın. Kaplan kendi hızıyla mızrağa geçti.',
          'İki adım geri attın. Hayvana bir yol açtın — sonunu o seçti.',
        ],
        statEffects: {'politik': 3, 'dayaniklilik': 2},
        statLabel: 'Politik/Dayanıklılık',
        prestigeEffect: 5,
        outcomeText: 'Kan dökmeden kazandın. Ama bazı lordlar tribünde kaşlarını çattı. "Soğukkanlı mı, yoksa korkak mı?" diye soruyorlardı.',
      ),
    ],
    priority: 100,
  ),

  GameEvent(
    id: 'pre_finale_arena_2',
    triggerAge: 20, baseAge: 20,
    title: 'Kader Arenası — Demir Cellat',
    questionVariations: [
      '''Kaplanın kumu kızartacak vakti olmadı. İkinci kapı çoktan açılmıştı.

"Kafatası" — başka isim bilmiyordu kimse. Devasa baltasını kuma sürterek yürüyordu, her adımda zemin titriyordu. Üç yıl önce turnuvada sekiz şövalyeyi tek günde mahvetmişti.

Baltasını omzuna koydu. Sana baktı. Sonra güldü — tek dişiyle.

Seyirciler nefesini tuttu.''',
    ],
    choices: [
      Choice(
        textVariations: [
          '"Gel bakalım!" — doğrudan karşıladın. Kılıcın baltayla buluştu, ellerinden ateş çıktı.',
          'Geri adım atmadın. Darbesini kendi kılıcınla karşıladın, dirseklerine kadar uyuştu.',
        ],
        statEffects: {'guc': 2, 'yigitlik': 3},
        statLabel: 'Güç/Yiğitlik',
        prestigeEffect: 5,
        outcomeText: 'Balta senin kılıcını ikiye böldü — ama darbenin momentumuyla cellat ilerleyemedi. O an yüzüne yumruğu indirdin. Devrildi.',
      ),
      Choice(
        textVariations: [
          'Etrafında döndün. Yavaş yavaş. Her hamlede bir adım kenara. Yorulsun diye.',
          'Balta sallandıkça sen yoktun. Hava kesti, zemin kesti — sen yoktun.',
        ],
        statEffects: {'kaos': 2, 'kurnazlik': 3},
        statLabel: 'Kaos/Kurnazlık',
        prestigeEffect: 5,
        outcomeText: 'Cellat elleri titreyene kadar bekledi. Balta bir kez daha sallandığında sen altındaydın — ve baldırının arkasına bir darbeydi o. Diz çöktü.',
      ),
      Choice(
        textVariations: [
          'Eline bir avuç kum aldın. Hamlesi geldiğinde gözlerine savurdun.',
          'Kumu tekmeledi, toz kör etti onu — gözünü ovuştururken sen çoktan arkasındaydın.',
        ],
        statEffects: {'hirs': 2, 'acimasizlik': 3},
        statLabel: 'Hırs/Acımasızlık',
        prestigeEffect: 5,
        outcomeText: 'Cellat kör olmuştu. Arkasına geçip kolunu kıvırdın. Balta yere düştü. "Yeter" dedi tribünden gelen tek ses.',
      ),
    ],
    priority: 100,
  ),

  GameEvent(
    id: 'pre_finale_arena_3',
    triggerAge: 20, baseAge: 20,
    title: 'Kader Arenası — Son Yargı',
    questionVariations: [
      '''İkisini de geçtin.

Arenada sessizlik çöktü. Loca perdesi aralandı — siyah zırhlı bir adam indi. Elinde kalkan yoktu. Silahı yoktu. Sadece iki ince hançer. Yürümüyordu, süzülüyordu.

Gözleri seni tarıyordu. Bu adam daha önce yüzlerce kişiyi öldürmüştü — ve hepsinin gözlerine bu şekilde bakmıştı.

Yedi lord tribünlerde ayağa kalktı. Bunun sonucu onların kararını değiştirecekti.

Şimdi sen kim olduğunu göstereceksin.''',
    ],
    choices: [
      Choice(
        textVariations: [
          'Kükreyerek saldırdın. Hançerlerden ikisi de vücuduna değdi — ama onu yere mıhladın.',
          'Yorgunluk neydi bilmiyordun. Var gücünle üstüne atladın. Kanca gibi kavradın.',
        ],
        statEffects: {'yigitlik': 3, 'liderlik': 2},
        statLabel: 'Yiğitlik/Liderlik',
        prestigeEffect: 10,
        outcomeText: 'Kol kanadın kanadın. Ama adam yerde yatıyordu. Tribünler ayağa kalktı. Lordların bakışları değişmişti — artık sende bir şey görüyorlardı.',
      ),
      Choice(
        textVariations: [
          'Sakin kaldın. Bıçak salındıkça geriye çekildin. Tam anını bekledin — ve vurdun.',
          'Hançerlerinden birini blokladın, diğerine bileğiyle saptırdın. Tek hamlede kendi silahı ona döndü.',
        ],
        statEffects: {'sadakat': 3, 'onur': 2},
        statLabel: 'Sadakat/Onur',
        prestigeEffect: 10,
        outcomeText: 'Herkes nefesini tutmuştu. Adam yere düşünce arenada garip bir sessizlik oldu. Sonra tribünler gürledi. Onurlu bir zaferdi.',
      ),
      Choice(
        textVariations: [
          'Dövüşmedin. Maskesini çektin — yüzü tribünlere döndü. Rezil edildi, diz çöktü.',
          'Hançerinden birini yakaladın — onu değil, kolunu. Kıvırdın. Çığlık attı. Bıraktın.',
        ],
        statEffects: {'zalimlik': 3, 'hirs': 2},
        statLabel: 'Zalimlik/Hırs',
        prestigeEffect: 10,
        outcomeText: 'Adam yıkıldığında, bazı lordlar güldü. Bazıları suratını ekşitti. Ama hepsi aynı şeyi anlamıştı: Sen acımasızsın. Ve bu onlar için bir anlam taşıyor.',
      ),
    ],
    priority: 100,
  ),
];
