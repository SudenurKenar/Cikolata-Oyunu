// Komutları sırayla saklayacağımız liste (Çizgili kağıttaki satırlar)
komut_listesi = ds_list_create();

// --- YENİ: DİNAMİK POST-IT HAFIZA MOTORU ---
postit_mesajlari = ds_list_create(); // Canlı terminal açıklamalarını tutacak

// Simülasyonun şu anki durumu
simulasyon_basladi = false;
su_anki_adim = 0;
adim_zamanlayici = 0;
adim_hizi = 60; // Her komut arası 1 saniye (60 frame) beklesin

// Yanlış deneme ve ipucu sistemi
yanlis_deneme_sayisi = 0;
post_it_goster = false;

// --- ELLERİN YAN YANA VE SAĞ TARAFTA BAŞLAMA KOORDİNATLARI ---
sol_el_x = 950;
sol_el_y = 380;  
sol_el_hedef = "bekleme_modu";
sol_el_tutuyor_mu = "bos";

sag_el_x = 1050; 
sag_el_y = 380;  
sag_el_hedef = "bekleme_modu";
sag_el_tutuyor_mu = "bos";

// Mikro seçimlerin parça parça tutulacağı geçici hafıza odaları
secilen_uzuv_hafizasi   = "SAG_EL";
secilen_eylem_hafizasi  = "UZAT";
secilen_nesne_hafizasi  = "KAVANOZ";
secilen_detay_hafizasi  = "KAPAK";

// --- NOT DEFTERİ SCROLLBAR DEĞİŞKENLERİ ---
kaydirma_offseti  = 0;
maks_gorunur_satir = 8;
satir_yuksekligi  = 24;