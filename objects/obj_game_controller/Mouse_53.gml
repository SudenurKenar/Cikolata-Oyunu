// Eğer simülasyon zaten çalışıyorsa, oyuncu tıklama yapamasın
if (simulasyon_basladi) exit;

var panel_x1 = 20;
var panel_y1 = 440;
var buton_x = panel_x1 + 20;
var buton_w = 330;
var buton_h = 32; 
var buton_baslangic_y = panel_y1 + 45;

// =========================================================================
// 1. BÖLÜM: SOL PANELDEKİ 6 BUTONUN TIKLAMA MOTORU
// =========================================================================
if (mouse_x >= buton_x && mouse_x <= buton_x + buton_w) {
    for (var b = 0; b < 6; b++) { 
        var b_y1 = buton_baslangic_y + (b * 40); 
        var b_y2 = b_y1 + buton_h;
        
        if (mouse_y >= b_y1 && mouse_y <= b_y2) {
            
            switch(b) {
                // 1. BUTON: UZUV SEÇİMİ
                case 0: 
                    if (secilen_uzuv_hafizasi == "SAG_EL") secilen_uzuv_hafizasi = "SOL_EL";
                    else secilen_uzuv_hafizasi = "SAG_EL";
                    break;
                    
                // 2. BUTON: MİKRO EYLEM SEÇİMİ
                case 1: 
                    if (secilen_eylem_hafizasi == "UZAT")        secilen_eylem_hafizasi = "KAVRA";
                    else if (secilen_eylem_hafizasi == "KAVRA")   secilen_eylem_hafizasi = "AÇ";     
                    else if (secilen_eylem_hafizasi == "AÇ")      secilen_eylem_hafizasi = "DÖNDÜR";
                    else if (secilen_eylem_hafizasi == "DÖNDÜR")  secilen_eylem_hafizasi = "SÜR";    
                    else if (secilen_eylem_hafizasi == "SÜR")     secilen_eylem_hafizasi = "BIRAK";  
                    else secilen_eylem_hafizasi = "UZAT"; 
                    break;
                    
                // 3. BUTON: NESNE SEÇİMİ
                case 2: 
                    if (secilen_nesne_hafizasi == "KAVANOZ") secilen_nesne_hafizasi = "BICAK";
                    else if (secilen_nesne_hafizasi == "BICAK") secilen_nesne_hafizasi = "EKMEK";
                    else secilen_nesne_hafizasi = "KAVANOZ";
                    
                    if (secilen_nesne_hafizasi == "KAVANOZ") secilen_detay_hafizasi = "KAPAK";
                    if (secilen_nesne_hafizasi == "BICAK") secilen_detay_hafizasi = "SAP";
                    if (secilen_nesne_hafizasi == "EKMEK") secilen_detay_hafizasi = "POSET";
                    break;
                    
                // 4. BUTON: DETAY SEÇİCİ
                case 3: 
                    if (secilen_nesne_hafizasi == "BICAK") {
                        if (secilen_detay_hafizasi == "SAP") secilen_detay_hafizasi = "AGIZ";
                        else if (secilen_detay_hafizasi == "AGIZ") secilen_detay_hafizasi = "YAN"; 
                        else secilen_detay_hafizasi = "SAP";
                    }
                    else if (secilen_nesne_hafizasi == "KAVANOZ") {
                        if (secilen_detay_hafizasi == "KAPAK") secilen_detay_hafizasi = "GOVDE";
                        else secilen_detay_hafizasi = "KAPAK";
                    }
                    else if (secilen_nesne_hafizasi == "EKMEK") {
                        if (secilen_detay_hafizasi == "POSET") secilen_detay_hafizasi = "KLIPS";
                        else if (secilen_detay_hafizasi == "KLIPS") secilen_detay_hafizasi = "IC";
                        else if (secilen_detay_hafizasi == "IC") secilen_detay_hafizasi = "GOVDE";
                        else secilen_detay_hafizasi = "POSET";
                    }
                    break;
                    
                // 5. BUTON: KOMUTU DEFTERE EKLE
                case 4: 
                    var tam_mikro_komut = secilen_uzuv_hafizasi + "|" + secilen_eylem_hafizasi + "|" + secilen_nesne_hafizasi + "|" + secilen_detay_hafizasi;
                    ds_list_add(komut_listesi, tam_mikro_komut);
                    show_debug_message("Deftere İnce İşlem Eklendi: " + tam_mikro_komut);
                    break;
                    
                // 6. BUTON: SİMÜLASYONU BAŞLAT
                case 5: 
                    if (ds_list_size(komut_listesi) > 0) {
                        // --- TAM TEMİZLİK REÇETESİ ---
                        su_anki_adim = 0;
                        adim_zamanlayici = 0;
                        sag_el_tutuyor_mu = "bos";   // Eski denemeden kalan yükleri zorla sil!
                        sol_el_tutuyor_mu = "bos";   // Eski denemeden kalan yükleri zorla sil!
                        sag_el_hedef = "BEKLE";
                        sol_el_hedef = "BEKLE";
                        
                        simulasyon_basladi = true;
                        show_debug_message("=== SIMULASYON TERTEMİZ HAFIZAYLA BAŞLADI ===");
                    }
                    break;
            }
            exit; // Panel butonuna tıklandıysa defter kontrolüne girmeden event'ten çık
        }
    }
}

// =========================================================================
// 2. BÖLÜM: DEFTERDEKİ ÇARPIYA TIKLAMA VE SATIR SİLME MOTORU
// =========================================================================
var kagit_y1 = 440;
var kagit_x2 = room_width - 20;
var list_boyutu = ds_list_size(komut_listesi);

// Eğer fare nizamîce defterin sağ tarafındaki çarpı alanının koordinatlarındaysa
if (mouse_x >= kagit_x2 - 55 && mouse_x <= kagit_x2 - 15) {
    for (var i = 0; i < list_boyutu; i++) {
        var satir_y = kagit_y1 + 12 + (i * 25);
        
        // Farenin y ekseni, o satırdaki çarpının tam üstündeyse
        if (mouse_y >= satir_y && mouse_y <= satir_y + 20) {
            show_debug_message("Defterden Satır Silindi: " + string(ds_list_find_value(komut_listesi, i)));
            
            // O satırdaki komutu nizamîce yok et!
            ds_list_delete(komut_listesi, i);
            
            // Eğer simülasyon adımı patlamasın diye önlem alıyoruz
            if (su_anki_adim >= ds_list_size(komut_listesi)) {
                su_anki_adim = 0;
                simulasyon_basladi = false;
            }
            
            break; // Bir tıklamada sadece bir tek satır silinsin
        }
    }
}