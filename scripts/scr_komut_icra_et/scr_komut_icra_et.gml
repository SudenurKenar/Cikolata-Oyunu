function scr_komut_icra_et(komut_dizisi_string) {
    // Gelen veri parçalanıyor: Uzuv | Eylem | Nesne | Detay
    var parcalar = string_split(komut_dizisi_string, "|");
    if (array_length(parcalar) < 4) return;

    var secilen_uzuv   = parcalar[0]; 
    var secilen_eylem  = parcalar[1]; // UZAT, KAVRA, AÇ, DÖNDÜR, SÜR, BIRAK
    var secilen_nesne  = parcalar[2]; // KAVANOZ, BICAK, EKMEK, MASA
    var secilen_detay  = parcalar[3]; // KAPAK, GOVDE, SAP, AGIZ, YAN, POSET, KLIPS, IC, SOL

    // =========================================================================
    // SİNSİ HAFIZA TEMİZLİK YAMASI (ZAMANLAMA HATALARINI ÖNLER)
    // =========================================================================
    if (secilen_eylem == "UZAT") {
        if (secilen_uzuv == "SAG_EL" && obj_game_controller.sag_el_tutuyor_mu == "bos") {
            // El boşsa dokunma
        }
        if (secilen_uzuv == "SOL_EL" && obj_game_controller.sol_el_tutuyor_mu == "bos") {
            // Sol el temizliği
        }
    }

    // =========================================================================
    // 1. KISIM: DOĞAL FİZİK VE DÜŞME KONTROLLERİ (HATA POST-IT DESTEKLİ)
    // =========================================================================
    if (obj_game_controller.sol_el_tutuyor_mu == "ekmek") {
        if (secilen_uzuv == "SOL_EL") {
            if (secilen_nesne != "EKMEK" && secilen_nesne != "MASA") {
                var hata_fizik = "FİZİK HATASI: Ekmek havada tutulurken el alakasız nesneye gitti! Ekmek yere düştü.";
                show_debug_message(hata_fizik);
                
                // --- CANLI ALARM: Hatayı anında sağ taraftaki post-it'e fırlat! ---
                ds_list_add(obj_game_controller.postit_mesajlari, "HATA: Ekmek yere düştü!");
                
                if (instance_exists(obj_ekmek_dilimi)) {
                    obj_ekmek_dilimi.y = 600; 
                    obj_ekmek_dilimi.yerde_mi = true;
                }
                obj_game_controller.sol_el_tutuyor_mu = "bos";
                obj_game_controller.simulasyon_basladi = false; 
                return;
            }
        }
    }


    // =========================================================================
    // 2. KISIM: MİKRO EYLEM VE NESNE DENETİMLERİ
    // =========================================================================

    // -------------------------------------------------------------------------
    // A. SAĞ ELİN MİKRO ALGORİTMASI
    // -------------------------------------------------------------------------
    if (secilen_uzuv == "SAG_EL") {
        
        // --- KRİTİK KURAL: Elinde kapak varken bırakmadan başka bir nesneyi KAVRAYAMAZ ---
        if (obj_game_controller.sag_el_tutuyor_mu == "kapak" && secilen_eylem == "KAVRA") {
            if (secilen_nesne != "KAVANOZ" || secilen_detay != "KAPAK") {
                var hata_kapak = "MANTIK HATASI: Elinizde şökölet kapağı var! Onu bırakmadan başka bir şey kavrayamazsınız.";
                show_debug_message(hata_kapak);
                
                // --- ALARM POST-IT ---
                ds_list_add(obj_game_controller.postit_mesajlari, "HATA: Elinde kapak var!");
                
                obj_game_controller.yanlis_deneme_sayisi += 1;
                return; 
            }
        }
        
        // --- KAVRAMAMA CEZASI: El genel olarak doluyken tekrar kavrayamaz ---
        if (obj_game_controller.sag_el_tutuyor_mu != "bos" && secilen_eylem == "KAVRA") {
            if (obj_game_controller.sag_el_tutuyor_mu != "kapak" && obj_game_controller.sag_el_tutuyor_mu != "bicak") {
                var hata_dolu = "HATA: Sağ el zaten dolu, başka nesne kavrayamaz!";
                show_debug_message(hata_dolu);
                
                // --- ALARM POST-IT ---
                ds_list_add(obj_game_controller.postit_mesajlari, "HATA: Sağ el zaten dolu!");
                
                obj_game_controller.yanlis_deneme_sayisi += 1;
                return;
            }
        }

        // --- BIÇAK TUTMA DETAYI ---
        if (secilen_nesne == "BICAK" && secilen_eylem == "KAVRA") {
            if (secilen_detay == "AGIZ") {
                var hata_agiz = "MANTIK HATASI: Bıçağı keskin ağzından tuttun! El hasar aldı.";
                show_debug_message(hata_agiz);
                
                // --- ALARM POST-IT ---
                ds_list_add(obj_game_controller.postit_mesajlari, "HATA: Bıçağı keskin ağzından tuttun!");
                
                obj_game_controller.yanlis_deneme_sayisi += 2;
                return; 
            }
            if (secilen_detay == "SAP") {
                if (point_distance(obj_game_controller.sag_el_x, obj_game_controller.sag_el_y, obj_bicak.x, obj_bicak.y) < 100) {
                    obj_bicak.elde_mi = true;
                    obj_game_controller.sag_el_tutuyor_mu = "bicak";
                    
                    show_debug_message("BAŞARI: Bıçak saptan nizamîce kavrandı.");
                    ds_list_add(obj_game_controller.postit_mesajlari, "Bıçak saptan kavrandı.");
                }
            }
        }

        // --- ŞÖKÖLET SÜRME VE YÖN KONTROLÜ ---
        if (secilen_nesne == "EKMEK" && secilen_eylem == "SÜR") {
            if (obj_game_controller.sag_el_tutuyor_mu != "bicak") {
                var hata_nobu = "HATA: Elinde bıçak yokken Şökölet süremezsin!";
                show_debug_message(hata_nobu);
                
                // --- ALARM POST-IT ---
                ds_list_add(obj_game_controller.postit_mesajlari, "HATA: Elinizde bıçak yok!");
                
                obj_game_controller.yanlis_deneme_sayisi += 1;
                return;
            }
            if (secilen_detay == "AGIZ") {
                var hata_keskin = "MANTIK HATASI: Bıçağın keskin tarafıyla Şökölet sürülmez! Ekmek parçalandı.";
                show_debug_message(hata_keskin);
                
                // --- ALARM POST-IT ---
                ds_list_add(obj_game_controller.postit_mesajlari, "HATA: Keskin tarafla sürülmez!");
                
                obj_game_controller.yanlis_deneme_sayisi += 1;
                obj_game_controller.simulasyon_basladi = false; 
                return;
            }
            if (secilen_detay == "YAN") {
                if (instance_exists(obj_ekmek_dilimi)) {
                    obj_ekmek_dilimi.sokolet_suruldu_mu = true; 
                    if (instance_exists(obj_sokolet)) obj_sokolet.cikolata_seviyesi -= 10;
                }
                show_debug_message("BAŞARI: Bıçağın yanıyla Şökölet ekmeğe nizamîce sürüldü.");
                ds_list_add(obj_game_controller.postit_mesajlari, "Şökölet dilime sürüldü.");
            }
        }

        // --- KAVANOZ KAPAK DÖNDÜRME / AÇMA ---
        if (secilen_nesne == "KAVANOZ" && secilen_detay == "KAPAK") {
            
            if (secilen_eylem == "KAVRA") {
                if (obj_game_controller.sol_el_tutuyor_mu != "kavanoz") {
                    var hata_firlama = "FİZİK HATASI: Sol el kavanozu sabitlemediği için kavanoz fırladı!";
                    show_debug_message(hata_firlama);
                    
                    // --- ALARM POST-IT ---
                    ds_list_add(obj_game_controller.postit_mesajlari, "HATA: Kavanoz fırladı!");
                    
                    obj_game_controller.yanlis_deneme_sayisi += 1;
                    obj_game_controller.simulasyon_basladi = false; 
                    if (instance_exists(obj_sokolet)) obj_sokolet.x += irandom_range(-15, 15);
                    return;
                }
                obj_game_controller.sag_el_tutuyor_mu = "kapak";
                show_debug_message("BAŞARI: Sağ el kapağı kavradı.");
                ds_list_add(obj_game_controller.postit_mesajlari, "Sağ el kapağı kavradı.");
            }
            
            if (secilen_eylem == "DÖNDÜR" || secilen_eylem == "AÇ") {
                if (obj_game_controller.sol_el_tutuyor_mu != "kavanoz") {
                    var hata_firlama2 = "FİZİK HATASI: Sol el kavanozu sabitlemediği için kavanoz fırladı!";
                    show_debug_message(hata_firlama2);
                    
                    // --- ALARM POST-IT ---
                    ds_list_add(obj_game_controller.postit_mesajlari, "HATA: Kavanoz fırladı!");
                    
                    obj_game_controller.yanlis_deneme_sayisi += 1;
                    obj_game_controller.simulasyon_basladi = false;
                    return;
                }
                
                if (secilen_eylem == "DÖNDÜR") {
                    if (instance_exists(obj_sokolet)) obj_sokolet.kapak_tur_sayisi += 1;
                    show_debug_message("BAŞARI: Kapak 1 tur döndürüldü.");
                    ds_list_add(obj_game_controller.postit_mesajlari, "Kapak 1 tur döndürüldü.");
                }
                
                if (secilen_eylem == "AÇ") {
                    if (instance_exists(obj_sokolet) && obj_sokolet.kapak_tur_sayisi >= 1) { 
                        obj_sokolet.kapak_acik_mi = true;
                        obj_game_controller.sag_el_tutuyor_mu = "kapak"; 
                        show_debug_message("BAŞARI: Şökölet kapağı tamamen açıldı.");
                        ds_list_add(obj_game_controller.postit_mesajlari, "Kapak tamamen açıldı.");
                    } else {
                        var hata_tur = "HATA: Kapak yeterince döndürülmedi, açılamaz!";
                        show_debug_message(hata_tur);
                        
                        // --- ALARM POST-IT ---
                        ds_list_add(obj_game_controller.postit_mesajlari, "HATA: Kapak sökülmedi!");
                        
                        obj_game_controller.yanlis_deneme_sayisi += 1;
                    }
                }
            }
        }

        // --- EKMEK POŞETİ VE KLİPS AÇMA ---
        if (secilen_nesne == "EKMEK" && secilen_detay == "KLIPS" && secilen_eylem == "AÇ") {
            if (obj_game_controller.sol_el_tutuyor_mu != "ekmek") {
                var hata_klips = "HATA: Sol el poşeti tutmadan sağ el tek başına klipsi çözemez!";
                show_debug_message(hata_klips);
                
                // --- ALARM POST-IT ---
                ds_list_add(obj_game_controller.postit_mesajlari, "HATA: Poşeti tutmalısın!");
                
                obj_game_controller.yanlis_deneme_sayisi += 1;
                return;
            }
            if (instance_exists(obj_ekmek_beyaz)) obj_ekmek_beyaz.klips_acildi_mi = true;
            obj_game_controller.sol_el_tutuyor_mu = "bos"; 
            
            show_debug_message("BAŞARI: Ekmek poşetinin klips kilidi söküldü.");
            ds_list_add(obj_game_controller.postit_mesajlari, "Klips kilidi söküldü.");
        }

        // --- SAĞ EL BIRAKMA EYLEMİ ---
        if (secilen_eylem == "BIRAK") {
            if (obj_game_controller.sag_el_tutuyor_mu == "kapak") {
                if (instance_exists(obj_sokolet)) { obj_sokolet.kapak_x = obj_sokolet.x + 80; obj_sokolet.kapak_y = 415; }
                obj_game_controller.sag_el_tutuyor_mu = "bos"; 
                show_debug_message("BAŞARI: Kapak kavanozun sağına bırakıldı.");
                ds_list_add(obj_game_controller.postit_mesajlari, "Kapak sağa bırakıldı.");
            }
            else if (obj_game_controller.sag_el_tutuyor_mu == "bicak") {
                obj_bicak.elde_mi = false; obj_bicak.y = 415; 
                obj_game_controller.sag_el_tutuyor_mu = "bos";
                show_debug_message("BAŞARI: Bıçak masaya bırakıldı.");
                ds_list_add(obj_game_controller.postit_mesajlari, "Bıçak masaya bırakıldı.");
            }
        }
    }

    // -------------------------------------------------------------------------
    // B. SOL ELİN MİKRO ALGORİTMASI
    // -------------------------------------------------------------------------
    if (secilen_uzuv == "SOL_EL") {
        
        if (obj_game_controller.sol_el_tutuyor_mu != "bos" && secilen_eylem == "KAVRA") {
            if (obj_game_controller.sol_el_tutuyor_mu == "kavanoz" && secilen_nesne == "KAVANOZ") {
                // Tolerans payı
            } else {
                var hata_sol_dolu = "HATA: Sol el zaten nesne tutuyor!";
                show_debug_message(hata_sol_dolu);
                ds_list_add(obj_game_controller.postit_mesajlari, "HATA: Sol el zaten dolu!");
                obj_game_controller.yanlis_deneme_sayisi += 1;
                return;
            }
        }

        // Kavanoz Sabitleme
        if (secilen_nesne == "KAVANOZ" && secilen_detay == "GOVDE" && secilen_eylem == "KAVRA") {
            if (point_distance(obj_game_controller.sol_el_x, obj_game_controller.sol_el_y, obj_sokolet.x, obj_sokolet.y + 60) < 100) {
                obj_game_controller.sol_el_tutuyor_mu = "kavanoz"; obj_sokolet.is_fixed = true;
                show_debug_message("BAŞARI: Kavanoz sol el tarafından sabitlendi.");
                ds_list_add(obj_game_controller.postit_mesajlari, "Kavanoz gövdesi sabitlendi.");
            }
        }

        // Ekmek Poşetini Tutma
        if (secilen_nesne == "EKMEK" && (secilen_detay == "POSET" || secilen_detay == "GOVDE") && secilen_eylem == "KAVRA") {
            if (point_distance(obj_game_controller.sol_el_x, obj_game_controller.sol_el_y, obj_ekmek_beyaz.x, obj_ekmek_beyaz.y) < 100) {
                obj_game_controller.sol_el_tutuyor_mu = "ekmek";
                show_debug_message("BAŞARI: Ekmek poşeti sol el ile kavrandı.");
                ds_list_add(obj_game_controller.postit_mesajlari, "Ekmek poşeti kavrandı.");
            }
        }

        // Poşetin İçinden Ekmek Alma
        if (secilen_nesne == "EKMEK" && secilen_detay == "IC" && secilen_eylem == "KAVRA") {
            if (obj_ekmek_beyaz.klips_acildi_mi == false) {
                var hata_kilitli = "MANTIK HATASI: Poşet klipsi açılmadan ekmeğin içine ulaşılamaz!";
                show_debug_message(hata_kilitli);
                
                // --- ALARM POST-IT ---
                ds_list_add(obj_game_controller.postit_mesajlari, "HATA: Klips kilitli!");
                
                obj_game_controller.yanlis_deneme_sayisi += 1;
                return;
            }
            if (!instance_exists(obj_ekmek_dilimi)) {
                var yeni_dilim = instance_create_layer(obj_ekmek_beyaz.x, obj_ekmek_beyaz.y, obj_game_controller.layer, obj_ekmek_dilimi);
                yeni_dilim.depth = -100; yeni_dilim.elde_mi = true; yeni_dilim.yerde_mi = false;
            }
            obj_game_controller.sol_el_tutuyor_mu = "ekmek"; 
            show_debug_message("BAŞARI: Açık poşetin içinden ekmek dilimi alındı.");
            ds_list_add(obj_game_controller.postit_mesajlari, "Poşetten taze dilim alındı.");
        }
        
        // Sol El Bırakma
        if (secilen_eylem == "BIRAK" && obj_game_controller.sol_el_tutuyor_mu != "bos") {
            if (obj_game_controller.sol_el_tutuyor_mu == "kavanoz") obj_sokolet.is_fixed = false;
            obj_game_controller.sol_el_tutuyor_mu = "bos";
            show_debug_message("BAŞARI: Sol el nesneyi serbest bıraktı.");
            ds_list_add(obj_game_controller.postit_mesajlari, "Sol el nesneyi bıraktı.");
        }
    }

    var temiz_hedef = string(secilen_nesne) + "_" + string(secilen_detay);
    if (secilen_eylem == "UZAT" || secilen_eylem == "KAVRA") {
        if (secilen_uzuv == "SAG_EL") obj_game_controller.sag_el_hedef = temiz_hedef;
        if (secilen_uzuv == "SOL_EL") obj_game_controller.sol_el_hedef = temiz_hedef;
    }
}