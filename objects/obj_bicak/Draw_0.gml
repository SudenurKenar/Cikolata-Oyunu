// --- DAHA BELİRGİN VE KALIN BIÇAK ÇİZİM KODU (HATASIZ) ---
var c_metal_ana   = make_color_rgb(220, 225, 235); // Parlak bıçak gövdesi
var c_metal_golge = make_color_rgb(170, 180, 195); // Metalin alt gölgesi (Ö harfi O yapıldı)
var c_sap_odun    = make_color_rgb(139, 69, 19);    // Kalın ahşap sap rengi
var c_kontur      = make_color_rgb(30, 30, 35);      // Belirginlik sağlayan dış çerçeve çizgisi

draw_set_alpha(1.0);

// 1. ADIM: BIÇAĞIN SAP KISMI (Kalınlaştırılmış ve Çerçeveli)
// Dış siyah çerçeve (Sap için)
draw_line_width_color(x, y, x - 28, y, 12, c_kontur, c_kontur); 
// İç ahşap dolgu
draw_line_width_color(x - 2, y, x - 26, y, 8, c_sap_odun, c_sap_odun); 
// Sap üzerindeki nizamî vida detayları
draw_circle_color(x - 8, y, 1.5, c_metal_ana, c_metal_ana, false);
draw_circle_color(x - 18, y, 1.5, c_metal_ana, c_metal_ana, false);


// 2. ADIM: METAL SÜRME KISMI (Genişletilmiş ve Konturlu)
// Dış siyah çerçeve (Metal gövde için)
draw_line_width_color(x, y, x + 45, y, 14, c_kontur, c_kontur);
draw_circle_color(x + 45, y, 7, c_kontur, c_kontur, false); // Küt ucun dışı

// İç metal dolgusu (Üst parlak taraf)
draw_line_width_color(x, y - 2, x + 44, y - 2, 5, c_metal_ana, c_metal_ana);
draw_circle_color(x + 44, y - 2, 2.5, c_metal_ana, c_metal_ana, false);

// İç metal dolgusu (Alt gölgeli taraf - Keskin ağız hissi)
draw_line_width_color(x, y + 2, x + 44, y + 2, 5, c_metal_golge, c_metal_golge);
draw_circle_color(x + 44, y + 2, 2.5, c_metal_golge, c_metal_golge, false);


// 3. ADIM: METAL İLE SAPIN BİRLEŞİM BİLEZİĞİ
draw_line_width_color(x - 2, y, x + 2, y, 10, c_metal_golge, c_metal_golge);