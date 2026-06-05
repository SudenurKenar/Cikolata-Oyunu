// Eğer sağ el bıçağı aldıysa elin koordinatına kilitlenir
if (elde_mi == true) {
    if (instance_exists(obj_game_controller)) {
        x = obj_game_controller.sag_el_x;
        y = obj_game_controller.sag_el_y + 5; 
        image_angle = 0; // Eldeyken düz durur
        depth = -50;
    }
}