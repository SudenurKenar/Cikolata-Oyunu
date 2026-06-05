// --- SADECE VE ŞIK SOL ROBOT ELİ (MAVI NEON - AŞAĞI BAKAN) ---
var c_metal_ana   = make_color_rgb(55, 65, 80);    
var c_metal_ust   = make_color_rgb(110, 125, 145); 
var c_neon_mavi   = make_color_rgb(0, 191, 255);   
var c_eklem       = make_color_rgb(30, 35, 45);    

var ex = obj_game_controller.sol_el_x;
var ey = obj_game_controller.sol_el_y;

if (obj_game_controller.sol_el_hedef != "bos") {
    
    // 1. ANA GÖVDE
    draw_roundrect_color(ex - 20, ey - 18, ex + 20, ey + 18, c_metal_ana, c_metal_ana, false);
    draw_roundrect_color(ex - 14, ey - 12, ex + 14, ey + 12, c_metal_ust, c_metal_ust, false);
    
    // Neon hattı dikey yaparak kırmızı ele benzettik
    draw_line_width_color(ex, ey - 10, ex, ey + 10, 3, c_neon_mavi, c_neon_mavi); 

    // 2. KISKAÇ PARMAKLARIN ÇİZİMİ (AŞAĞI DOĞRU YÖNLENDİRİLDİ)
    if (obj_game_controller.sol_el_hedef == "sokolet_govde" || obj_game_controller.sol_el_hedef == "ekmek_govde") {
        // --- KAVRAMA DURUMU: Kıskaçlar içe bükük (Aşağıya doğru) ---
        // Sol Kıskaç
        draw_line_width_color(ex - 16, ey, ex - 24, ey + 14, 5, c_metal_ana, c_metal_ana);
        draw_line_width_color(ex - 24, ey + 14, ex - 12, ey + 24, 4, c_neon_mavi, c_neon_mavi);
        
        // Sağ Kıskaç
        draw_line_width_color(ex + 16, ey, ex + 24, ey + 14, 5, c_metal_ana, c_metal_ana);
        draw_line_width_color(ex + 24, ey + 14, ex + 12, ey + 24, 4, c_neon_mavi, c_neon_mavi);
    } 
    else {
        // --- BEKLEME MODU: Kıskaçlar aşağıya doğru nizamî ve açık ---
        // Sol Kıskaç
        draw_line_width_color(ex - 16, ey - 5, ex - 26, ey + 10, 5, c_metal_ana, c_metal_ana);
        draw_line_width_color(ex - 26, ey + 10, ex - 28, ey + 24, 4, c_metal_ust, c_metal_ust);
        draw_circle_color(ex - 28, ey + 24, 2, c_neon_mavi, c_neon_mavi, false);
        
        // Sağ Kıskaç
        draw_line_width_color(ex + 16, ey - 5, ex + 26, ey + 10, 5, c_metal_ana, c_metal_ana);
        draw_line_width_color(ex + 26, ey + 10, ex + 28, ey + 24, 4, c_metal_ust, c_metal_ust);
        draw_circle_color(ex + 28, ey + 24, 2, c_neon_mavi, c_neon_mavi, false);
    }
    
    // Merkez Bağlantı Vidası
    draw_circle_color(ex, ey, 5, c_eklem, c_eklem, false);
}