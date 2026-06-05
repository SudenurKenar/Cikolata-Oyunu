// --- RENK PALETİ ---
var c_kabuk    = make_color_rgb(195, 125, 60);   
var c_ici      = make_color_rgb(255, 252, 235);  
var c_golge    = make_color_rgb(230, 220, 200);  
var c_plastik  = make_color_rgb(180, 220, 255);  
var c_p_govde  = make_color_rgb(235, 245, 255);  
var c_tel_koyu = make_color_rgb(60, 60, 60);     

// =========================================================================
// 1. KATMAN: BOYUTLARI KISALTILMIŞ POŞET ARKA PLANI
// =========================================================================
var p_x1 = x - 45; 
var p_x2 = x + 45;
var ekmek_taban = 420; 
var p_y2 = ekmek_taban; 
var dugum_y = ekmek_taban - 150; 

// Poşetin iç dolgusu
draw_set_alpha(0.12);
draw_roundrect_color(p_x1, dugum_y + 10, p_x2, p_y2, c_p_govde, c_p_govde, false);
draw_set_alpha(1.0);

// =========================================================================
// 2. KATMAN: ÜST ÜSTE DİZİLMİŞ RENKLİ EKMEK DİLİMLERİ (Aşağıdan Yukarı)
// =========================================================================
var taban_y = ekmek_taban - 15; 
var dilim_kalinligi = 14; 

for (var i = 0; i < dilim_sayisi; i++) {
    var d_y = taban_y - (i * dilim_kalinligi);
    
    // Dilimin Dış Kabuğu
    draw_roundrect_color(p_x1 + 6, d_y, p_x2 - 6, d_y + 12, c_kabuk, c_kabuk, false);
    
    // Dilimin İçi
    draw_roundrect_color(p_x1 + 9, d_y + 2, p_x2 - 9, d_y + 10, c_ici, c_ici, false);
    
    // Dilim ayrım çizgisi
    draw_line_color(p_x1 + 9, d_y, p_x2 - 9, d_y, c_golge, c_golge);
}

// =========================================================================
// 3. KATMAN: TEPE FIYONKLU POŞET DIŞ KONTURLARI
// =========================================================================
// DÜZELTİLDİ: poset_ac_mi hatası giderildi, Create event'indeki gibi poset_acik_mi yapıldı!
if (!poset_acik_mi) {
    draw_set_alpha(0.75); 
    
    // Yan plastik duvarlar
    draw_line_width_color(p_x1, dugum_y + 15, p_x1, p_y2 - 5, 2, c_plastik, c_plastik); 
    draw_line_width_color(p_x2, dugum_y + 15, p_x2, p_y2 - 5, 2, c_plastik, c_plastik); 
    
    // Taban oval kapanış çizgisi
    draw_roundrect_color(p_x1, p_y2 - 8, p_x2, p_y2, c_plastik, c_plastik, true);
    
    // Üst omuz daralması
    var dugum_x = x;
    
    draw_line_width_color(p_x1, dugum_y + 15, dugum_x - 4, dugum_y, 2, c_plastik, c_plastik);
    draw_line_width_color(p_x2, dugum_y + 15, dugum_x + 4, dugum_y, 2, c_plastik, c_plastik);
    
    // --- TEPEDEKİ POŞET KULAĞI / FIYONK ---
    // Sol kulak
    draw_line_width_color(dugum_x - 2, dugum_y, x - 25, dugum_y - 25, 2, c_plastik, c_plastik);
    draw_line_width_color(x - 25, dugum_y - 25, x - 20, dugum_y - 35, 2, c_plastik, c_plastik);
    draw_line_width_color(x - 20, dugum_y - 35, dugum_x, dugum_y - 15, 2, c_plastik, c_plastik);
    
    // Sağ kulak
    draw_line_width_color(dugum_x + 2, dugum_y, x + 25, dugum_y - 25, 2, c_plastik, c_plastik);
    draw_line_width_color(x + 25, dugum_y - 25, x + 20, dugum_y - 35, 2, c_plastik, c_plastik);
    draw_line_width_color(x + 20, dugum_y - 35, dugum_x, dugum_y - 15, 2, c_plastik, c_plastik);
    
    // İç kırışıklıklar
    draw_line_color(dugum_x, dugum_y, x - 8, dugum_y - 20, c_white, c_plastik);
    draw_line_color(dugum_x, dugum_y, x + 8, dugum_y - 20, c_white, c_plastik);
    
    draw_set_alpha(1.0);
}

// =========================================================================
// 4. KATMAN: BAĞLAMA TELİ
// =========================================================================
if (poset_bagli_mi) {
    var dugum_x = x;
    
    draw_roundrect_color(dugum_x - 10, dugum_y - 3, dugum_x + 10, dugum_y + 3, c_tel_koyu, c_tel_koyu, false);
    draw_line_width_color(dugum_x - 6, dugum_y, dugum_x + 6, dugum_y, 2, c_yellow, c_yellow);
}