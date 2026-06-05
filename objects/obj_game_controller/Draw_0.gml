var ekran_genislik = room_width;
var ekran_yukseklik = room_height;
var r_w = room_width;
var r_h = room_height;

draw_set_alpha(1.0);
draw_set_color(c_white);

// =========================================================================
// KATMAN 1: EN ARKA PLAN - TEMİZ FAYANS DUVARI
// =========================================================================
var c_duvar = make_color_rgb(245, 242, 232);
draw_rectangle_color(0, 0, r_w, r_h, c_duvar, c_duvar, c_duvar, c_duvar, false);

var fayans_boyutu = 35;
draw_set_color(make_color_rgb(228, 222, 208));
for (var fx = 0; fx < r_w; fx += fayans_boyutu) { draw_line(fx, 0, fx, 420); }
for (var fy = 0; fy < 420; fy += fayans_boyutu) { draw_line(0, fy, r_w, fy); }


// =========================================================================
// DETAY: DUVARDAKİ SEVİMLİ POST-IT'LER & CANLI TERMİNAL POST-IT'LERİ
// =========================================================================

// --- 1. POST-IT: SUDENUR KENAR (Pembe Not Kağıdı - Sabit Yerinde) ---
var p1_x = 80; var p1_y = 60; var p1_w = 120; var p1_h = 100;
var c_post1_bg = make_color_rgb(255, 200, 220); var c_post1_kivrik = make_color_rgb(230, 170, 190); 
draw_rectangle_color(p1_x, p1_y, p1_x + p1_w, p1_y + p1_h - 12, c_post1_bg, c_post1_bg, c_post1_bg, c_post1_bg, false);
draw_rectangle_color(p1_x, p1_y + p1_h - 12, p1_x + p1_w - 15, p1_y + p1_h, c_post1_bg, c_post1_bg, c_post1_bg, c_post1_bg, false);
draw_triangle_color(p1_x + p1_w - 15, p1_y + p1_h - 12, p1_x + p1_w, p1_y + p1_h - 12, p1_x + p1_w - 12, p1_y + p1_h, c_post1_kivrik, c_post1_kivrik, c_post1_bg, false);
draw_set_font(Font1); draw_set_color(make_color_rgb(50, 50, 70)); draw_set_halign(fa_center); draw_set_valign(fa_middle);
draw_text(p1_x + (p1_w / 2), p1_y + (p1_h / 2) - 5, "Sudenur\nKenar");

// --- 2. POST-IT: SEVİMLİ KEDI NOTU (YENİ YER: SUDENUR'UN SAĞ ÇAPRAZINDA / ORTALARDA) ---
// x koordinatı 980'den 260'a çekilerek tam pembe notun sağına, ekranın orta-sol hizasına yerleştirildi!
var p2_x = 260; var p2_y = 100; var p2_w = 110; var p2_h = 90; 
var c_post2_bg = make_color_rgb(255, 240, 165); var c_post2_kivrik = make_color_rgb(230, 215, 135);
draw_rectangle_color(p2_x, p2_y, p2_x + p2_w, p2_y + p2_h - 12, c_post2_bg, c_post2_bg, c_post2_bg, c_post2_bg, false);
draw_rectangle_color(p2_x + 15, p2_y + p2_h - 12, p2_x + p2_w, p2_y + p2_h, c_post2_bg, c_post2_bg, c_post2_bg, c_post2_bg, false);
draw_triangle_color(p2_x, p2_y + p2_h - 12, p2_x + 15, p2_y + p2_h - 12, p2_x + 12, p2_y + p2_h, c_post2_bg, c_post2_kivrik, c_post2_kivrik, false);
var k_x = p2_x + (p2_w / 2); var k_y = p2_y + (p2_h / 2) + 2; draw_set_color(make_color_rgb(75, 70, 85));
draw_circle(k_x, k_y, 12, true); draw_triangle(k_x - 11, k_y - 4, k_x - 9, k_y - 15, k_x - 3, k_y - 9, false); draw_triangle(k_x + 11, k_y - 4, k_x + 9, k_y - 15, k_x + 3, k_y - 9, false);
draw_circle(k_x - 4, k_y - 1, 1.5, false); draw_circle(k_x + 4, k_y - 1, 1.5, false); draw_line(k_x - 8, k_y + 2, k_x - 18, k_y + 1); draw_line(k_x + 8, k_y + 2, k_x + 18, k_y + 1);

// --- 3. POST-IT: EL RENK REHBERİ (Mavi Not Kağıdı) ---
var p3_x = 810; var p3_y = 40; var p3_w = 140; var p3_h = 90;
var c_post3_bg = make_color_rgb(200, 235, 255); var c_post3_kivrik = make_color_rgb(160, 205, 235); 
draw_rectangle_color(p3_x, p3_y, p3_x + p3_w, p3_y + p3_h - 12, c_post3_bg, c_post3_bg, c_post3_bg, c_post3_bg, false);
draw_triangle_color(p3_x + p3_w - 15, p3_y + p3_h - 12, p3_x + p3_w, p3_y + p3_h - 12, p3_x + p3_w - 12, p3_y + p3_h, c_post3_kivrik, c_post3_kivrik, c_post3_bg, false);
draw_set_color(make_color_rgb(200, 40, 40)); draw_text(p3_x + (p3_w / 2), p3_y + 25, "SAĞ => KIRMIZI");
draw_set_color(make_color_rgb(0, 100, 180)); draw_text(p3_x + (p3_w / 2), p3_y + 55, "SOL => MAVİ");


// =========================================================================
// CANLI TERMİNAL POST-IT'LERİNİ DİZME (YENI ADIM NOTLARI)
// =========================================================================
var terminal_boyutu = ds_list_size(postit_mesajlari);
var terminal_x = 1130; 
var terminal_y_baslangic = 30;
var c_term_bg = make_color_rgb(180, 240, 180); 
var c_term_kivrik = make_color_rgb(140, 200, 140);

var baslangic_indeksi = max(0, terminal_boyutu - 4);
var sayac = 0;

for (var t = baslangic_indeksi; t < terminal_boyutu; t++) {
    var m_y = terminal_y_baslangic + (sayac * 95);
    var mesaj_metni = ds_list_find_value(postit_mesajlari, t);
    
    draw_rectangle_color(terminal_x, m_y, terminal_x + 210, m_y + 75, c_term_bg, c_term_bg, c_term_bg, c_term_bg, false);
    draw_triangle_color(terminal_x + 195, m_y + 75, terminal_x + 210, m_y + 75, terminal_x + 210, m_y + 63, c_term_kivrik, c_term_kivrik, c_term_bg, false);
    
    draw_set_font(Font1);
    draw_set_color(make_color_rgb(20, 60, 20)); 
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    
    draw_text_ext(terminal_x + 105, m_y + 37, mesaj_metni, 15, 190);
    sayac++;
}


// =========================================================================
// KATMAN 2: ORTA KATMAN - AHŞAP MUTFAK TEZGAHI (MASA)
// =========================================================================
var c_masa_ust = make_color_rgb(145, 95, 55); var c_masa_alt = make_color_rgb(110, 70, 35); var c_masa_cizgi = make_color_rgb(90, 55, 25);
draw_rectangle_color(0, 420, r_w, r_h, c_masa_ust, c_masa_ust, c_masa_alt, c_masa_alt, false);
draw_set_color(c_masa_cizgi); draw_line(0, 428, r_w, 428); draw_line(0, 435, r_w, 435);

draw_set_alpha(0.18);
if (instance_exists(obj_sokolet)) draw_ellipse_color(obj_sokolet.x - 60, 412, obj_sokolet.x + 60, 425, c_black, c_black, false);
if (instance_exists(obj_ekmek_beyaz)) draw_ellipse_color(obj_ekmek_beyaz.x - 55, 412, obj_ekmek_beyaz.x + 55, 425, c_black, c_black, false);
draw_set_alpha(1.0);
draw_line_width_color(0, 420, r_w, 420, 3, make_color_rgb(160, 110, 70), make_color_rgb(160, 110, 70));


// =========================================================================
// KATMAN 3: EN ÖN PLAN - DEFTER VE PANELLER
// =========================================================================
var kagit_x1 = 410; var kagit_y1 = 440; var kagit_x2 = ekran_genislik - 20; var kagit_y2 = ekran_yukseklik - 20;
draw_roundrect_color(kagit_x1, kagit_y1, kagit_x2, kagit_y2, make_color_rgb(255, 253, 240), make_color_rgb(255, 253, 240), false);

draw_set_color(make_color_rgb(210, 225, 240));
for (var satir = kagit_y1 + 35; satir < kagit_y2; satir += 25) { draw_line(kagit_x1 + 15, satir, kagit_x2 - 15, satir); }
draw_set_color(make_color_rgb(240, 160, 160)); draw_line_width(kagit_x1 + 45, kagit_y1 + 5, kagit_x1 + 45, kagit_y2 - 5, 2);

draw_set_font(Font1); draw_set_halign(fa_left); draw_set_valign(fa_top);
var list_boyutu = ds_list_size(komut_listesi);
var nizam_maks_satir = 11;

for (var i = 0; i < nizam_maks_satir; i++) {
    var gercek_indeks = i + kaydirma_offseti;
    if (gercek_indeks < list_boyutu) {
        var yazilacak_komut = ds_list_find_value(komut_listesi, gercek_indeks);
        var satir_y = kagit_y1 + 12 + (i * 25);
        if (simulasyon_basladi && gercek_indeks == su_anki_adim) { draw_set_color(make_color_rgb(46, 139, 87)); } 
        else { draw_set_color(make_color_rgb(30, 30, 50)); }
        
        draw_text(kagit_x1 + 55, satir_y, string(gercek_indeks + 1) + ". " + string(yazilacak_komut));
        var carpi_x = kagit_x2 - 45; var carpi_y = satir_y + 10; var carpi_boyut = 5;       
        draw_line_width_color(carpi_x - carpi_boyut, carpi_y - carpi_boyut, carpi_x + carpi_boyut, carpi_y + carpi_boyut, 2, make_color_rgb(20, 20, 25), make_color_rgb(20, 20, 25));
        draw_line_width_color(carpi_x + carpi_boyut, carpi_y - carpi_boyut, carpi_x - carpi_boyut, carpi_y + carpi_boyut, 2, make_color_rgb(20, 20, 25), make_color_rgb(20, 20, 25));
    }
}

if (list_boyutu > nizam_maks_satir) {
    var bar_x = kagit_x2 - 20; var bar_y1 = kagit_y1 + 15; var bar_yukseklik = (kagit_y2 - kagit_y1) - 30;
    draw_line_width_color(bar_x, bar_y1, bar_x, bar_y1 + bar_yukseklik, 4, make_color_rgb(225, 220, 205), make_color_rgb(225, 220, 205));
    var imlec_boyu = (nizam_maks_satir / list_boyutu) * bar_yukseklik; var maks_offset = list_boyutu - nizam_maks_satir;
    var imlec_y = bar_y1 + ((kaydirma_offseti / maks_offset) * (bar_yukseklik - imlec_boyu));
    draw_line_width_color(bar_x, imlec_y, bar_x, imlec_y + imlec_boyu, 6, make_color_rgb(120, 125, 130), make_color_rgb(120, 125, 130));
}

var panel_x1 = 20; var panel_y1 = 440; var panel_x2 = 390; var panel_y2 = ekran_yukseklik - 20;
draw_roundrect_color(panel_x1, panel_y1, panel_x2, panel_y2, make_color_rgb(34, 38, 42), make_color_rgb(34, 38, 42), false);
draw_set_color(c_white); draw_text(panel_x1 + 15, panel_y1 + 15, "DIREKTIF PANELI:");

var buton_x = panel_x1 + 20; var buton_w = 330; var buton_h = 32; var buton_baslangic_y = panel_y1 + 45;
var b1_yazi = "1. UZUV: [ " + string(secilen_uzuv_hafizasi) + " ]"; var b2_yazi = "2. EYLEM: [ " + string(secilen_eylem_hafizasi) + " ]";
var b3_yazi = "3. NESNE: [ " + string(secilen_nesne_hafizasi) + " ]"; var b4_yazi = "4. DETAY: [ " + string(secilen_detay_hafizasi) + " ]";
var b5_yazi = "5. KOMUTU DEFTERE EKLE"; var b6_yazi = "6. SİMÜLASYONU BAŞLAT";
var butonlar = [b1_yazi, b2_yazi, b3_yazi, b4_yazi, b5_yazi, b6_yazi];

for (var b = 0; b < 6; b++) { 
    var b_y1 = buton_baslangic_y + (b * 40); var b_y2 = b_y1 + buton_h;
    if (b == 5) draw_roundrect_color(buton_x, b_y1, buton_x + buton_w, b_y2, make_color_rgb(46, 139, 87), make_color_rgb(46, 139, 87), false);
    else if (b == 4) draw_roundrect_color(buton_x, b_y1, buton_x + buton_w, b_y2, make_color_rgb(70, 110, 150), make_color_rgb(70, 110, 150), false);
    else draw_roundrect_color(buton_x, b_y1, buton_x + buton_w, b_y2, make_color_rgb(55, 62, 70), make_color_rgb(55, 62, 70), false);
    draw_set_color(c_white); draw_set_halign(fa_center); draw_set_valign(fa_middle);
    draw_text(buton_x + (buton_w / 2), b_y1 + (buton_h / 2), butonlar[b]);
}