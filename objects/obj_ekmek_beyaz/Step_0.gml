// =========================================================================
// EKMEK POŞETİ GÖRSEL FAZ VE DURUM MOTORU
// =========================================================================

// Eğer sağ el klipsi söküp poşeti açtıysa (klips_acildi_mi kontrolü)
if (klips_acildi_mi == true) {
    
    // --- GÖRSEL ŞOV: POŞETİN AĞZINI AÇMA ANİMASYONU ---
    // Eğer elinizde açık poşet için ayrı bir sprite varsa burayı aktif edebilirsiniz:
    // if (sprite_index != spr_ekmek_poseti_acik) {
    //     sprite_index = spr_ekmek_poseti_acik;
    //     image_index = 0; // Animasyonu baştan başlat
    // }
    
    // Şimdilik test konsolunda pürüzsüz akışı izlemek için:
    // show_debug_message("Poşet şu an fiziksel olarak açık fazda duruyor.");
}

// --- FİZİKSEL CEZA KORUMASI ---
// Eğer ekmek bir hata sonucu yere düştüyse (yerde_mi kontrolü), masanın altına düşme efekti
if (yerde_mi == true) {
    // Ekmek poşeti masanın altına doğru pürüzsüzce düşer
    y = lerp(y, 620, 0.1);
}