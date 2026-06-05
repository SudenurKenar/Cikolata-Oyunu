// Komutları sırayla saklayacağımız liste (Çizgili kağıttaki satırlar)
komut_listesi = ds_list_create();

// Simülasyonun şu anki durumu
simulasyon_basladi = false;
su_anki_adim = 0;
adim_zamanlayici = 0;
adim_hizi = 60; // Her komut arası 1 saniye (60 frame) beklesin

// Yanlış deneme ve ipucu sistemi
yanlis_deneme_sayisi = 0;
post_it_goster = false;

// --- ELLERİN YAN YANA VE SAĞ TARAFTA BAŞLAMA KOORDİNATLARI ---
// Ekranın sağ tarafındaki ahşap tezgahın üzeri (Örn: 950 ve 1050 piksel civarı)

sol_el_x = 950;  // Mavi el sağ tarafta ama ikilinin solunda duruyor
sol_el_y = 380;  // Tezgah hizası
sol_el_hedef = "bekleme_modu";
sol_el_tutuyor_mu = false;

sag_el_x = 1050; // Kırmızı el onun hemen sağında, yan yana duruyorlar
sag_el_y = 380;  // Aynı tezgah hizası
sag_el_hedef = "bekleme_modu";
sag_el_tutuyor_mu = false;

// Mikro seçimlerin parça parça tutulacağı geçici hafıza odaları
secilen_uzuv_hafizasi   = "SAG_EL";
secilen_eylem_hafizasi  = "UZAT";
secilen_nesne_hafizasi  = "KAVANOZ";
secilen_detay_hafizasi  = "KAPAK";

// --- NOT DEFTERİ SCROLLBAR DEĞİŞKENLERİ ---
kaydirma_offseti  = 0;  // Şu an kaç satır aşağı kaydırdık?
maks_gorunur_satir = 8;  // Defterin boyutuna göre ekranda tek seferde görünecek satır sayısı
satir_yuksekligi  = 24; // Her bir satırın arasındaki piksel boşluğu