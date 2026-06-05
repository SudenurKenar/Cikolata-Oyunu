var c_cam = make_color_rgb(105, 55, 30);       
var c_cikolata = make_color_rgb(60, 30, 15);    
var c_parlama = make_color_rgb(255, 255, 255);  
var altin_sarisi = make_color_rgb(218, 165, 32); 
var koyu_altin = make_color_rgb(140, 100, 15);

// SABİT TABAN AYARI: Kavanozun altını tam y = 420 çizgisine yaslıyoruz (y yükseklik koordinatını aşağı çektik)
var kavanoz_taban = 420;
var kavanoz_ust = kavanoz_taban - 130; // Toplam boyu 130 piksel yaptık, ideal ölçek.

// 1. ADIM: Kavanozun Cam Gövdesi
draw_roundrect_color(x - 50, kavanoz_ust, x + 50, kavanoz_taban, c_cam, c_cam, false);

// 2. ADIM: İçindeki Çikolata Dolgusu
var cikolata_yukseklik = (cikolata_seviyesi / 100) * 115;
draw_roundrect_color(x - 45, kavanoz_taban - 5 - cikolata_yukseklik, x + 45, kavanoz_taban - 5, c_cikolata, c_cikolata, false);

// 3. ADIM: Cam Parlama Efekti
draw_set_alpha(0.15);
draw_rectangle_color(x - 40, kavanoz_ust + 10, x - 30, kavanoz_taban - 10, c_parlama, c_parlama, c_parlama, c_parlama, false);
draw_set_alpha(1.0);

// 4. ADIM: Beyaz Etiket ve "ŞÖKÖLET" Yazısı
draw_roundrect_color(x - 38, kavanoz_ust + 40, x + 38, kavanoz_ust + 85, c_white, c_white, false);
draw_set_font(Font1); 
draw_set_color(make_color_rgb(40, 20, 10)); 
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(x, kavanoz_ust + 62, "ŞÖKÖLET"); 

// 5. ADIM: Metal Kapak (Tam kavanozun üst sınırına oturuyor)
if (!kapak_acik_mi) {
    draw_rectangle_color(x - 52, kavanoz_ust, x + 52, kavanoz_ust + 15, koyu_altin, koyu_altin, koyu_altin, koyu_altin, false);
    draw_rectangle_color(x - 52, kavanoz_ust, x + 52, kavanoz_ust + 10, altin_sarisi, altin_sarisi, altin_sarisi, altin_sarisi, false);
    
    for (var i = -48; i <= 48; i += 8) {
        draw_line_color(x + i, kavanoz_ust + 1, x + i, kavanoz_ust + 14, c_black, c_black);
    }
} else {
    draw_rectangle_color(kapak_x - 52, kapak_y, kapak_x + 52, kapak_y + 15, altin_sarisi, altin_sarisi, koyu_altin, koyu_altin, false);
}