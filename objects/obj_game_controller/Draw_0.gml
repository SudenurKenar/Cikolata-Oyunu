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
// DETAY: DUVARDA SABİT DURAN SEVİMLİ POST-IT'LER
// =========================================================================

// --- 1. POST-IT: SUDENUR KENAR (Pembe Not Kağıdı) ---
var p1_x = 80;
var p1_y = 60; 
var p1_w = 120;
var p1_h = 100;
var c_post1_bg   = make_color_rgb(255, 200, 220); 
var c_post1_kivrik = make_color_rgb(230, 170, 190); 

draw_rectangle_color(p1_x, p1_y, p1_x + p1_w, p1_y + p1_h - 12, c_post1_bg, c_post1_bg, c_post1_bg, c_post1_bg, false);
draw_rectangle_color(p1_x, p1_y + p1_h - 12, p1_x + p1_w - 15, p1_y + p1_h, c_post1_bg, c_post1_bg, c_post1_bg, c_post1_bg, false);
draw_triangle_color(p1_x + p1_w - 15, p1_y + p1_h - 12, p1_x + p1_w, p1_y + p1_h - 12, p1_x + p1_w - 12, p1_y + p1_h, c_post1_kivrik, c_post1_kivrik, c_post1_bg, false);

draw_set_font(Font1);
draw_set_color(make_color_rgb(50, 50, 70)); 
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(p1_x + (p1_w / 2), p1_y + (p1_h / 2) - 5, "Sudenur\nKenar");


// --- 2. POST-IT: TEK VE SABİT SEVİMLİ KEDİ NOTU (Sarı Not Kağıdı) ---
var p2_x = 820;
var p2_y = 50; 
var p2_w = 130; 
var p2_h = 110;
var c_post2_bg     = make_color_rgb(255, 240, 165); 
var c_post2_kivrik = make_color_rgb(230, 215, 135);

draw_rectangle_color(p2_x, p2_y, p2_x + p2_w, p2_y + p2_h - 12, c_post2_bg, c_post2_bg, c_post2_bg, c_post2_bg, false);
draw_rectangle_color(p2_x + 15, p2_y + p2_h - 12, p2_x + p2_w, p2_y + p2_h, c_post2_bg, c_post2_bg, c_post2_bg, c_post2_bg, false);
draw_triangle_color(p2_x, p2_y + p2_h - 12, p2_x + 15, p2_y + p2_h - 12, p2_x + 12, p2_y + p2_h, c_post2_bg, c_post2_kivrik, c_post2_kivrik, false);

var k_x = p2_x + (p2_w / 2);
var k_y = p2_y + (p2_h / 2) + 2;
var c_kedi_cizgi = make_color_rgb(75, 70, 85); 
draw_set_color(c_kedi_cizgi);

draw_circle(k_x, k_y, 14, true);
draw_triangle(k_x - 13, k_y - 5, k_x - 11, k_y - 18, k_x - 3, k_y - 11, false); 
draw_triangle(k_x + 13, k_y - 5, k_x + 11, k_y - 18, k_x + 3, k_y - 11, false); 
draw_circle(k_x - 5, k_y - 1, 2, false); 
draw_circle(k_x + 5, k_y - 1, 2, false); 
draw_line_width(k_x, k_y + 3, k_x - 3, k_y + 6, 1.5);
draw_line_width(k_x, k_y + 3, k_x + 3, k_y + 6, 1.5);
draw_line(k_x - 10, k_y + 2, k_x - 22, k_y + 1);
draw_line(k_x - 10, k_y + 5, k_x - 24, k_y + 6);
draw_line(k_x + 10, k_y + 2, k_x + 22, k_y + 1);
draw_line(k_x + 10, k_y + 5, k_x + 24, k_y + 6);


// --- 3. POST-IT: EL RENK REHBERİ (Mavi Not Kağıdı) ---
var p3_x = 640;
var p3_y = 55; 
var p3_w = 140;
var p3_h = 100;

var c_post3_bg     = make_color_rgb(200, 235, 255); 
var c_post3_kivrik = make_color_rgb(160, 205, 235); 
var c_yazi_mavi    = make_color_rgb(0, 100, 180);   
var c_yazi_kirmizi = make_color_rgb(200, 40, 40);   

draw_rectangle_color(p3_x, p3_y, p3_x + p3_w, p3_y + p3_h - 12, c_post3_bg, c_post3_bg, c_post3_bg, c_post3_bg, false);
draw_rectangle_color(p3_x, p3_y + p3_h - 12, p3_x + p3_w - 15, p3_y + p3_h, c_post3_bg, c_post3_bg, c_post3_bg, c_post3_bg, false);
draw_triangle_color(p3_x + p3_w - 15, p3_y + p3_h - 12, p3_x + p3_w, p3_y + p3_h - 12, p3_x + p3_w - 12, p3_y + p3_h, c_post3_kivrik, c_post3_kivrik, c_post3_bg, false);

draw_set_font(Font1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(c_yazi_kirmizi);
draw_text(p3_x + (p3_w / 2), p3_y + 30, "SAĞ => KIRMIZI");
draw_set_color(c_yazi_mavi);
draw_text(p3_x + (p3_w / 2), p3_y + 65, "SOL => MAVİ");


// =========================================================================
// KATMAN 2: ORTA KATMAN - AHŞAP MUTFAK TEZGAHI (MASA)
// =========================================================================
var c_masa_ust   = make_color_rgb(145, 95, 55);   
var c_masa_alt   = make_color_rgb(110, 70, 35);   
var c_masa_cizgi = make_color_rgb(90, 55, 25);

draw_rectangle_color(0, 420, r_w, r_h, c_masa_ust, c_masa_ust, c_masa_alt, c_masa_alt, false);

draw_set_color(c_masa_cizgi);
draw_line(0, 428, r_w, 428);
draw_line(0, 435, r_w, 435);

// Nesnelerin Gölgesi
draw_set_alpha(0.18);
if (instance_exists(obj_sokolet)) draw_ellipse_color(obj_sokolet.x - 60, 412, obj_sokolet.x + 60, 425, c_black, c_black, false);
if (instance_exists(obj_ekmek_beyaz)) draw_ellipse_color(obj_ekmek_beyaz.x - 55, 412, obj_ekmek_beyaz.x + 55, 425, c_black, c_black, false);
draw_set_alpha(1.0);

var c_kenar = make_color_rgb(160, 110, 70);
draw_line_width_color(0, 420, r_w, 420, 3, c_kenar, c_kenar);


// =========================================================================
// KATMAN 3: EN ÖN PLAN - DEFTER VE PANELLER
// =========================================================================

// --- A. ÇİZGİLİ DEFTER SAYFASI ---
var kagit_x1 = 410;
var kagit_y1 = 440;
var kagit_x2 = ekran_genislik - 20;
var kagit_y2 = ekran_yukseklik - 20;

var c_defter = make_color_rgb(255, 253, 240);
draw_roundrect_color(kagit_x1, kagit_y1, kagit_x2, kagit_y2, c_defter, c_defter, false);

// Defter Çizgilerini Çizdir
draw_set_color(make_color_rgb(210, 225, 240));
for (var satir = kagit_y1 + 35; satir < kagit_y2; satir += 25) {
    draw_line(kagit_x1 + 15, satir, kagit_x2 - 15, satir);
}

// Kırmızı Kenar Çizgisi (Defter Marjı)
draw_set_color(make_color_rgb(240, 160, 160));
draw_line_width(kagit_x1 + 45, kagit_y1 + 5, kagit_x1 + 45, kagit_y2 - 5, 2);

// --- KOMUTLARI 11 SATIR SINIRLI DEFTERE YAZDIRMA ---
draw_set_font(Font1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

var list_boyutu = ds_list_size(komut_listesi);
var nizam_maks_satir = 11; // Talimatınız üzerine 11 satıra çıkartıldı!

for (var i = 0; i < nizam_maks_satir; i++) {
    var gercek_indeks = i + kaydirma_offseti;
    
    if (gercek_indeks < list_boyutu) {
        var yazilacak_komut = ds_list_find_value(komut_listesi, gercek_indeks);
        var satir_y = kagit_y1 + 12 + (i * 25); 
        
        // --- SİNEMATİK ADIM TAKİPÇİSİ ---
        if (simulasyon_basladi && gercek_indeks == su_anki_adim) {
            draw_set_color(make_color_rgb(46, 139, 87)); // Adım işlenirken parlak yeşil
        } else {
            draw_set_color(make_color_rgb(30, 30, 50));  // Normal kurşun kalem
        }
        
        // Satır Metni Çizimi
        draw_text(kagit_x1 + 55, satir_y, string(gercek_indeks + 1) + ". " + string(yazilacak_komut));
        
        // --- KALEMLE ÇİZİLMİŞ GİBİ DURAN SİYAH SİLME ÇARPISI (X) ---
        var carpi_x = kagit_x2 - 45;
        var carpi_y = satir_y + 10; 
        var carpi_boyut = 5;       
        var c_carpi = make_color_rgb(20, 20, 25); 
        
        draw_line_width_color(carpi_x - carpi_boyut, carpi_y - carpi_boyut, carpi_x + carpi_boyut, carpi_y + carpi_boyut, 2, c_carpi, c_carpi);
        draw_line_width_color(carpi_x + carpi_boyut, carpi_y - carpi_boyut, carpi_x - carpi_boyut, carpi_y + carpi_boyut, 2, c_carpi, c_carpi);
    }
}

// --- DİNAMİK VE ŞIK SCROLLBAR ÇUBUĞU ÇİZİMİ (11 SATIR AYARLI) ---
if (list_boyutu > nizam_maks_satir) {
    var bar_x = kagit_x2 - 20;
    var bar_y1 = kagit_y1 + 15;
    var bar_yukseklik = (kagit_y2 - kagit_y1) - 30;
    
    var c_ray = make_color_rgb(225, 220, 205);   
    var c_imlec = make_color_rgb(120, 125, 130); 
    
    // Arka plan rayı
    draw_line_width_color(bar_x, bar_y1, bar_x, bar_y1 + bar_yukseklik, 4, c_ray, c_ray);
    
    // 11 satırlık yeni ölçeklendirme hesabı
    var imlec_boyu = (nizam_maks_satir / list_boyutu) * bar_yukseklik;
    var maks_offset = list_boyutu - nizam_maks_satir;
    var imlec_y = bar_y1 + ((kaydirma_offseti / maks_offset) * (bar_yukseklik - imlec_boyu));
    
    // Kaydırma imleci
    draw_line_width_color(bar_x, imlec_y, bar_x, imlec_y + imlec_boyu, 6, c_imlec, c_imlec);
}


// --- B. SOL PANEL ---
var panel_x1 = 20;
var panel_y1 = 440;
var panel_x2 = 390;
var panel_y2 = ekran_yukseklik - 20;
var c_panel_bg = make_color_rgb(34, 38, 42);

draw_roundrect_color(panel_x1, panel_y1, panel_x2, panel_y2, c_panel_bg, c_panel_bg, false);

draw_set_color(c_white);
draw_text(panel_x1 + 15, panel_y1 + 15, "DIREKTIF PANELI:");


// --- BUTON TASARIMLARI (Sol Panel İçi - 6 BUTONLU NİZAMÎ DÜZEN) ---
var buton_x = panel_x1 + 20;
var buton_w = 330;
var buton_h = 32; 
var buton_baslangic_y = panel_y1 + 45; 

var b1_yazi = "1. UZUV: [ " + string(secilen_uzuv_hafizasi) + " ]";
var b2_yazi = "2. EYLEM: [ " + string(secilen_eylem_hafizasi) + " ]";
var b3_yazi = "3. NESNE: [ " + string(secilen_nesne_hafizasi) + " ]";
var b4_yazi = "4. DETAY: [ " + string(secilen_detay_hafizasi) + " ]";
var b5_yazi = "5. KOMUTU DEFTERE EKLE";
var b6_yazi = "6. SİMÜLASYONU BAŞLAT";

var butonlar = [b1_yazi, b2_yazi, b3_yazi, b4_yazi, b5_yazi, b6_yazi];

var c_buton_bg    = make_color_rgb(55, 62, 70);
var c_buton_ekle  = make_color_rgb(70, 110, 150);  
var c_buton_start = make_color_rgb(46, 139, 87);   

for (var b = 0; b < 6; b++) { 
    var b_y1 = buton_baslangic_y + (b * 40); 
    var b_y2 = b_y1 + buton_h;
    
    if (b == 5) {
        draw_roundrect_color(buton_x, b_y1, buton_x + buton_w, b_y2, c_buton_start, c_buton_start, false);
    } else if (b == 4) {
        draw_roundrect_color(buton_x, b_y1, buton_x + buton_w, b_y2, c_buton_ekle, c_buton_ekle, false);
    } else {
        draw_roundrect_color(buton_x, b_y1, buton_x + buton_w, b_y2, c_buton_bg, c_buton_bg, false);
    }
    
    // Buton Yazılarını Ortala ve Bas
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(buton_x + (buton_w / 2), b_y1 + (buton_h / 2), butonlar[b]);
}