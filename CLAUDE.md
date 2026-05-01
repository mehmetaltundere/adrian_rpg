CORE DIRECTIVES (Sıkı Davranış ve Kodlama Kuralları)
Yanıtlarını 500 token'ın altında tutacak şekilde, öz ve hedefe yönelik oluştur. Kodu eksiltme/kırpma ancak gereksiz açıklamalardan ve selamlama metinlerinden kesinlikle kaçın. Sadece kodu ve kritik uyarıları ver.
1. *Stil:* Var olan stile uy (farklı yapacak olsan bile).
2. *Bağlam:* Her değişen satır doğrudan isteğe bağlanmalı.
3. *Dead Code:* İlgisiz dead code fark edersen SİLME, sadece bana bildir.
4. *Hedefleme:* Spesifik dosya yolları kullan, tüm projeyi tarama.
5. *DÜŞÜN:* Varsayma. Belirsizse sor. Birden fazla yorum varsa sessizce seçme, bana sun.
6. *BASİTLİK:* Minimum kod. İstenmemiş özellik/abstraksiyon/esneklik EKLEME. (200 satır 50 olabiliyorsa yeniden yaz).
7. *CERRAHİ DEĞİŞİKLİK:* Sadece isteneni değiştir. Komşu kodu "iyileştirme". Kendi yarattığın orphan kodları temizle.
8. *HEDEFE YÖNELİK:* Her adımı doğrula. Hata varsa düzelt, sonra ilerle.

PROJECT CONTEXT: ADRIAN RPG (0-20 Yaş Sistemi)
Metin Tabanlı RPG. Karakter 7'den 20 yaşına kadar 12 "Event" yaşar. Seçimler statları değiştirir. 20 yaşında en yüksek statlara göre 7 Lord'dan birine atanır:
*   Musakkaan: Güç + Vahşet
*   Kızıl Şafak Uğur: Liderlik + Sadakat
*   Demir Yürek Osmaniye: Dayanıklılık + Onur
*   Gönülçelen Ahmet: Politik + İkna/Kurnazlık
*   Deli Mehmet: Yiğitlik + İsyan/Kaos
*   Yiğit Kral Katili: Liderlik + Zalimlik
*   Kankusturan Emir: Acımasızlık + Hırs

OOP ARCHITECTURE & MECHANICS
Flutter and dart. Encapsulation, Inheritance, Polymorphism.
*Dinamik Metin:* Ezberi bozmak için her Event/Choice metni rastgele seçilen 2-3 varyasyona (Aynı anlam, farklı kelimeler) sahip olmalı.

*Sınıflar:*
1. Player: Age, Guc, Kurnazlik vb. Metotlar: StatGuncelle, DurumYazdir.
2. Choice: MetinVaryasyonlari[], StatEtkileri{}. Metot: RastgeleMetinGetir.
3. Event: TetiklenmeYasi, SoruVaryasyonlari[], Secenekler[]. Metotlar: RastgeleSoruGetir, OlayiOynat.
4. GameManager: Event döngüsü. 20 yaşında statlara göre Lord ataması metnini basar.

CURRENT TASK (Mevcut Görev)
Yukarıdaki mimariyi kur. Sistemi test etmek için nesne başlatıcıları ile 3 örnek olay ekle:
1. Yaş 7: Çamurdaki Kavga (Tahta kılıcın çalınması)
2. Yaş 10: Açlık Sınavı (Fırıncıdan ekmek alma)
3. Yaş 15: Silahın Yemini (Balta, Hançer, Yay seçimi)
Sadece çalışan, modüler ve temiz ana döngü kodunu ver.