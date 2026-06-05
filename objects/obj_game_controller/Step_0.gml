// =========================================================================
// 1. KISIM: SİMÜLASYON ZAMANLAYICI MOTORU
// =========================================================================
if (simulasyon_basladi == true) {
    adim_zamanlayici++;
    
    if (adim_zamanlayici >= adim_hizi) {
        adim_zamanlayici = 0; 
        var toplam_komut_sayisi = ds_list_size(komut_listesi);
        
        if (su_anki_adim >= toplam_komut_sayisi) {
            show_debug_message("=== SIMULASYON BITTI ===");
            simulasyon_basladi = false;
            su_anki_adim = 0;
            sag_el_hedef = "BEKLE";
            sol_el_hedef = "BEKLE";
        } 
        else {
            var mevcut_komut = ds_list_find_value(komut_listesi, su_anki_adim);
            scr_komut_icra_et(mevcut_komut);
            su_anki_adim++;
        }
    }
}

// =========================================================================
// 2. KISIM: SİNEMATİK HAREKET MOTORU (LERP ANIMASYONLARI)
// =========================================================================

if (sag_el_hedef == "KAVANOZ_KAPAK") {
    if (instance_exists(obj_sokolet)) {
        sag_el_x = lerp(sag_el_x, obj_sokolet.x, 0.12);
        sag_el_y = lerp(sag_el_y, obj_sokolet.y - 15, 0.12);
    }
}
else if (sag_el_hedef == "KAVANOZ_GOVDE") {
    if (instance_exists(obj_sokolet)) {
        sag_el_x = lerp(sag_el_x, obj_sokolet.x, 0.12);
        sag_el_y = lerp(sag_el_y, obj_sokolet.y + 30, 0.12);
    }
}
else if (sag_el_hedef == "BICAK_SAP" || sag_el_hedef == "BICAK_AGIZ" || sag_el_hedef == "BICAK_YAN") {
    if (instance_exists(obj_bicak)) {
        sag_el_x = lerp(sag_el_x, obj_bicak.x, 0.12);
        sag_el_y = lerp(sag_el_y, obj_bicak.y, 0.12);
    }
}
else if (sag_el_hedef == "EKMEK_KLIPS") {
    if (instance_exists(obj_ekmek_beyaz)) {
        sag_el_x = lerp(sag_el_x, obj_ekmek_beyaz.x, 0.12);
        sag_el_y = lerp(sag_el_y, obj_ekmek_beyaz.y - 60, 0.12); 
    }
}
else if (sag_el_hedef == "EKMEK_GOVDE") {
    if (instance_exists(obj_ekmek_beyaz)) {
        sag_el_x = lerp(sag_el_x, obj_ekmek_beyaz.x + 20, 0.12);
        sag_el_y = lerp(sag_el_y, obj_ekmek_beyaz.y, 0.12);
    }
}
else if (sag_el_hedef == "BEKLE") {
    sag_el_x = lerp(sag_el_x, 700, 0.1);
    sag_el_y = lerp(sag_el_y, 350, 0.1);
}

if (sol_el_hedef == "KAVANOZ_GOVDE") {
    if (instance_exists(obj_sokolet)) {
        sol_el_x = lerp(sol_el_x, obj_sokolet.x, 0.12);
        sol_el_y = lerp(sol_el_y, obj_sokolet.y + 60, 0.12);
    }
}
else if (sol_el_hedef == "EKMEK_POSET") {
    if (instance_exists(obj_ekmek_beyaz)) {
        sol_el_x = lerp(sol_el_x, obj_ekmek_beyaz.x, 0.12);
        sol_el_y = lerp(sol_el_y, obj_ekmek_beyaz.y + 20, 0.12);
    }
}
else if (sol_el_hedef == "EKMEK_IC") {
    if (instance_exists(obj_ekmek_beyaz)) {
        sol_el_x = lerp(sol_el_x, obj_ekmek_beyaz.x, 0.12);
        sol_el_y = lerp(sol_el_y, obj_ekmek_beyaz.y, 0.12);
    }
}
else if (sol_el_hedef == "MASA_SOL") {
    sol_el_x = lerp(sol_el_x, 250, 0.12); 
    sol_el_y = lerp(sol_el_y, 410, 0.12);
}
else if (sol_el_hedef == "BEKLE") {
    sol_el_x = lerp(sol_el_x, 600, 0.1);
    sol_el_y = lerp(sol_el_y, 350, 0.1);
}

// =========================================================================
// 3. KISIM: YENİ DOĞAN EKMEK DİLİMİNİN SİNEMATİK TAŞINMA ANİMASYONU
// =========================================================================
if (instance_exists(obj_ekmek_dilimi)) {
    if (sol_el_tutuyor_mu == "ekmek") {
        obj_ekmek_dilimi.x = lerp(obj_ekmek_dilimi.x, sol_el_x, 0.15);
        obj_ekmek_dilimi.y = lerp(obj_ekmek_dilimi.y, sol_el_y, 0.15);
        obj_ekmek_dilimi.depth = -100;
    }
    // DURUM 2: Sol el ekmeği masaya bıraktı! (SOL_EL|BIRAK|MASA|SOL komutu geldiğinde - HATA DÜZELTİLDİ)
    else if (sol_el_tutuyor_mu == "bos" && sol_el_hedef == "MASA_SOL") {
        obj_ekmek_dilimi.x = 250; 
        obj_ekmek_dilimi.y = 410; 
        obj_ekmek_dilimi.depth = -100;
    }
}

if (sag_el_hedef == "EKMEK_GOVDE" && instance_exists(obj_ekmek_dilimi)) {
    sag_el_x = lerp(sag_el_x, obj_ekmek_dilimi.x, 0.12);
    sag_el_y = lerp(sag_el_y, obj_ekmek_dilimi.y, 0.12);
}

// =========================================================================
// 4. KISIM: NOT DEFTERİ KAYDIRMA (SCROLLBAR) MOTORU
// =========================================================================
var toplam_satir = ds_list_size(komut_listesi);
if (toplam_satir > maks_gorunur_satir) {
    if (mouse_wheel_down()) kaydirma_offseti += 1;
    if (mouse_wheel_up()) kaydirma_offseti -= 1;
    var maks_offset = toplam_satir - maks_gorunur_satir;
    kaydirma_offseti = clamp(kaydirma_offseti, 0, maks_offset);
} else {
    kaydirma_offseti = 0; 
}