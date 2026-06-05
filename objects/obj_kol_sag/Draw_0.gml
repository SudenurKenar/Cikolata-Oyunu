// --- SADECE VE ŞIK SAĞ ROBOT ELİ (KIRMIZI NEON - AŞAĞI BAKAN) ---
var c_metal_ana   = make_color_rgb(55, 65, 80);    
var c_metal_ust   = make_color_rgb(110, 125, 145); 
var c_neon_kirmizi = make_color_rgb(255, 69, 0);     
var c_eklem       = make_color_rgb(30, 35, 45);    

var ex = obj_game_controller.sag_el_x;
var ey = obj_game_controller.sag_el_y;

if (obj_game_controller.sag_el_hedef != "bos") {
    
    // 1. ANA GÖVDE
    draw_roundrect_color(ex - 20, ey - 18, ex + 20, ey + 18, c_metal_ana, c_metal_ana, false);
    draw_roundrect_color(ex - 14, ey - 12, ex + 14, ey + 12, c_metal_ust, c_metal_ust, false);
    draw_line_width_color(ex, ey - 10, ex, ey + 10, 3, c_neon_kirmizi, c_neon_kirmizi); 

    // 2. KISKAÇ PARMAKLARIN ÇİZİMİ
    if (obj_game_controller.sag_el_hedef == "sokolet_kapak" || obj_game_controller.sag_el_hedef == "bicak_tut" || obj_game_controller.sag_el_hedef == "ekmek_tut") {
        // --- KAVRAMA DURUMU ---
        // Sol Kıskaç
        draw_line_width_color(ex - 16, ey, ex - 24, ey + 14, 5, c_metal_ana, c_metal_ana);
        draw_line_width_color(ex - 24, ey + 14, ex - 12, ey + 24, 4, c_neon_kirmizi, c_neon_kirmizi);
        
        // Sağ Kıskaç
        draw_line_width_color(ex + 16, ey, ex + 24, ey + 14, 5, c_metal_ana, c_metal_ana);
        draw_line_width_color(ex + 24, ey + 14, ex + 12, ey + 24, 4, c_neon_kirmizi, c_neon_kirmizi);
    } 
    else {
        // --- BEKLEME MODU ---
        // Sol Kıskaç
        draw_line_width_color(ex - 16, ey - 5, ex - 26, ey + 10, 5, c_metal_ana, c_metal_ana);
        draw_line_width_color(ex - 26, ey + 10, ex - 28, ey + 24, 4, c_metal_ust, c_metal_ust);
        draw_circle_color(ex - 28, ey + 24, 2, c_neon_kirmizi, c_neon_kirmizi, false);
        
        // Sağ Kıskaç
        draw_line_width_color(ex + 16, ey - 5, ex + 26, ey + 10, 5, c_metal_ana, c_metal_ana);
        draw_line_width_color(ex + 26, ey + 10, ex + 28, ey + 24, 4, c_metal_ust, c_metal_ust);
        draw_circle_color(ex + 28, ey + 24, 2, c_neon_kirmizi, c_neon_kirmizi, false);
    }
    
    // Merkez Bağlantı Vidası
    draw_circle_color(ex, ey, 5, c_eklem, c_eklem, false);
}