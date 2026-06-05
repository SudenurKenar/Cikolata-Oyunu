// =========================================================================
// GEOMETRİK VE ŞÖKÖLETLİ EKMEK DİLİMİ ÇİZİM ALGORİTMASI
// =========================================================================

var c_kabuk    = make_color_rgb(195, 125, 60);   // Ekmek kabuğu kahverengisi
var c_ici      = make_color_rgb(255, 252, 235);  // Taze ekmek içi beyazı
var c_kontur   = make_color_rgb(30, 30, 35);     // Dış çerçeve konturu
var c_sokolet  = make_color_rgb(60, 30, 15);     // Enfes Şökölet kahverengisi
var c_parlama  = make_color_rgb(95, 50, 25);     // Şökölet üzerindeki parlama katmanı

draw_set_alpha(1.0);

// --- 1. ADIM: DIŞ SİYAH KONTUR (Çerçeve) ---
draw_roundrect_color(x - 32, y - 24, x + 32, y + 24, c_kontur, c_kontur, false);

// --- 2. ADIM: DIŞ KABUK KATMANI ---
draw_roundrect_color(x - 30, y - 22, x + 30, y + 22, c_kabuk, c_kabuk, false);

// --- 3. ADIM: İÇ BEYAZ DOLGU (Ekmek İçi) ---
draw_roundrect_color(x - 24, y - 16, x + 24, y + 18, c_ici, c_ici, false);

// --- 4. ADIM: DİLİME EKMEK FORMU VEREN ÜST OVAL KULAKLAR ---
draw_circle_color(x - 12, y - 16, 12, c_kontur, c_kontur, false);
draw_circle_color(x + 12, y - 16, 12, c_kontur, c_kontur, false);

draw_circle_color(x - 12, y - 16, 10, c_kabuk, c_kabuk, false);
draw_circle_color(x + 12, y - 16, 10, c_kabuk, c_kabuk, false);

draw_circle_color(x - 12, y - 16, 7, c_ici, c_ici, false);
draw_circle_color(x + 12, y - 16, 7, c_ici, c_ici, false);

// Gövde ile kulakların içini pürüzsüzce birleştirme
draw_rectangle_color(x - 18, y - 16, x + 18, y + 10, c_ici, c_ici, c_ici, c_ici, false);


// =========================================================================
// SİNEMATİK DOKUNUŞ: EĞER ŞÖKÖLET SÜRÜLDÜYSE KAHVERENGİ KATMAN SER (YENİ!)
// =========================================================================
if (sokolet_suruldu_mu == true) {
    // Ekmek içinin sınırlarına nizamîce oturan çikolata katmanı
    draw_roundrect_color(x - 22, y - 12, x + 22, y + 15, c_sokolet, c_sokolet, false);
    
    // Üst kulakların içine de çikolata bulaştıralım
    draw_circle_color(x - 12, y - 12, 6, c_sokolet, c_sokolet, false);
    draw_circle_color(x + 12, y - 12, 6, c_sokolet, c_sokolet, false);
    
    // Katmanları pürüzsüzce kaynaştıralım
    draw_rectangle_color(x - 16, y - 14, x + 16, y + 5, c_sokolet, c_sokolet, c_sokolet, c_sokolet, false);
    
    // Parlak şökölet dokusu efekti (Krema parlaması)
    draw_set_alpha(0.25);
    draw_ellipse_color(x - 15, y - 5, x + 15, y + 5, c_parlama, c_parlama, false);
    draw_set_alpha(1.0);
}