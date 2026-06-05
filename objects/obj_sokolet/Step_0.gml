// Eğer kapak açıldıysa ve hâlâ sağ elin içindeyse, kapağın görseli elin x ve y koordinatını takip etsin
if (kapak_acik_mi == true && obj_game_controller.sag_el_tutuyor_mu == "kapak") {
    kapak_x = obj_game_controller.sag_el_x;
    kapak_y = obj_game_controller.sag_el_y + 5; // Elin tam altında nizamî dursun
}