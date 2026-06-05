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
    // 1. KISIM: DOĞAL FİZİK VE DÜŞME KONTROLLERİ (TAŞIMA VE MASAYA İZİN KORUMALI)
    // =========================================================================
    if (obj_game_controller.sol_el_tutuyor_mu == "ekmek") {
        // MÜKEMMEL EMNİYET: Eğer sol el ekmeği poşetten çıkardıysa ("IC") veya ekmeği masaya 
        // taşımak için "MASA" nesnesine uzanıyorsa, bu bir hata DEĞİLDİR, nizamî taşımadır!
        if (secilen_uzuv == "SOL_EL") {
            if (secilen_nesne != "EKMEK" && secilen_nesne != "MASA") {
                show_debug_message("FİZİK HATASI: Ekmek havada tutulurken el tamamen alakasız başka nesneye gitti! Ekmek yere düştü.");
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
        
        // --- KRİTİK KURAL: Elinde kapak varken bırakmadan brasska bir nesneyi KAVRAYAMAZ ---
        if (obj_game_controller.sag_el_tutuyor_mu == "kapak" && secilen_eylem == "KAVRA") {
            if (secilen_nesne != "KAVANOZ" || secilen_detay != "KAPAK") {
                show_debug_message("MANTIK HATASI: Elinizde şökölet kapağı var! Onu tezgahın sağına BIRAKMADAN brasska bir ssey kavrayamazsınız.");
                obj_game_controller.yanlis_deneme_sayisi += 1;
                return; 
            }
        }
        
        // --- KAVRAMAMA CEZASI: El genel olarak doluyken tekrar kavrayamaz ---
        if (obj_game_controller.sag_el_tutuyor_mu != "bos" && secilen_eylem == "KAVRA") {
            if (obj_game_controller.sag_el_tutuyor_mu != "kapak" && obj_game_controller.sag_el_tutuyor_mu != "bicak") {
                show_debug_message("HATA: Sağ el zaten dolu, brasska nesne kavrayamaz!");
                obj_game_controller.yanlis_deneme_sayisi += 1;
                return;
            }
        }

        // --- BIÇAK TUTMA DETAYI ---
        if (secilen_nesne == "BICAK" && secilen_eylem == "KAVRA") {
            if (secilen_detay == "AGIZ") {
                show_debug_message("MANTIK HATASI: Bıçağı keskin ağzından tuttun! El hasar aldı.");
                obj_game_controller.yanlis_deneme_sayisi += 2;
                return; 
            }
            if (secilen_detay == "SAP") {
                if (point_distance(obj_game_controller.sag_el_x, obj_game_controller.sag_el_y, obj_bicak.x, obj_bicak.y) < 100) {
                    obj_bicak.elde_mi = true;
                    obj_game_controller.sag_el_tutuyor_mu = "bicak";
                    show_debug_message("BAŞARI: Bıçak saptan nizamîce kavrandı.");
                }
            }
        }

        // --- ŞÖKÖLET SÜRME VE YÖN KONTROLÜ ---
        if (secilen_nesne == "EKMEK" && secilen_eylem == "SÜR") {
            if (obj_game_controller.sag_el_tutuyor_mu != "bicak") {
                show_debug_message("HATA: Elinde bıçak yokken Şökölet süremezsin!");
                obj_game_controller.yanlis_deneme_sayisi += 1;
                return;
            }
            if (secilen_detay == "AGIZ") {
                show_debug_message("MANTIK HATASI: Bıçağın keskin tarafıyla Şökölet sürülmez! Ekmek parçalandı.");
                obj_game_controller.yanlis_deneme_sayisi += 1;
                obj_game_controller.simulasyon_basladi = false; 
                return;
            }
            if (secilen_detay == "YAN") {
                show_debug_message("BAŞARI: Bıçağın yanıyla Şökölet ekmeğe nizamîce sürüldü.");
            }
        }

        // --- KAVANOZ KAPAK DÖNDÜRME / AÇMA ---
        if (secilen_nesne == "KAVANOZ" && secilen_detay == "KAPAK") {
            
            if (secilen_eylem == "KAVRA") {
                if (obj_game_controller.sol_el_tutuyor_mu != "kavanoz") {
                    show_debug_message("FİZİK HATASI: Sol el kavanoz gövdesini sabitlemediği için kavanoz fırladı!");
                    obj_game_controller.yanlis_deneme_sayisi += 1;
                    obj_game_controller.simulasyon_basladi = false; 
                    if (instance_exists(obj_sokolet)) obj_sokolet.x += irandom_range(-15, 15);
                    return;
                }
                obj_game_controller.sag_el_tutuyor_mu = "kapak";
                show_debug_message("BAŞARI: Sağ el kapağı kavradı.");
            }
            
            if (secilen_eylem == "DÖNDÜR" || secilen_eylem == "AÇ") {
                if (obj_game_controller.sol_el_tutuyor_mu != "kavanoz") {
                    show_debug_message("FİZİK HATASI: Sol el kavanoz gövdesini sabitlemediği için kavanoz fırladı!");
                    obj_game_controller.yanlis_deneme_sayisi += 1;
                    obj_game_controller.simulasyon_basladi = false;
                    return;
                }
                
                if (secilen_eylem == "DÖNDÜR") {
                    if (instance_exists(obj_sokolet)) obj_sokolet.kapak_tur_sayisi += 1;
                    show_debug_message("BAŞARI: Kapak 1 tur döndürüldü.");
                }
                
                if (secilen_eylem == "AÇ") {
                    if (instance_exists(obj_sokolet) && obj_sokolet.kapak_tur_sayisi >= 1) { 
                        obj_sokolet.kapak_acik_mi = true;
                        obj_game_controller.sag_el_tutuyor_mu = "kapak"; 
                        show_debug_message("BAŞARI: Şökölet kapağı tamamen açıldı ve ELİNİZDE KALDI. Bırakılması gerek!");
                    } else {
                        show_debug_message("HATA: Kapak yeterince döndürülmedi, açılamaz!");
                        obj_game_controller.yanlis_deneme_sayisi += 1;
                    }
                }
            }
        }

        // --- EKMEK POŞETİ VE KLİPS AÇMA (AÇIK FAZA GEÇİŞ SİSTEMİ) ---
        if (secilen_nesne == "EKMEK" && secilen_detay == "KLIPS" && secilen_eylem == "AÇ") {
            if (obj_game_controller.sol_el_tutuyor_mu != "ekmek") {
                show_debug_message("HATA: Sol el poşeti tutmadan sağ el tek başına klipsi çözemez!");
                obj_game_controller.yanlis_deneme_sayisi += 1;
                return;
            }
            if (instance_exists(obj_ekmek_beyaz)) obj_ekmek_beyaz.klips_acildi_mi = true;
            
            // MANTIK KİLİDİNİ ESNET: Klips söküldüğü an sol elin eski "poşet tutma" durumunu gevşetiyoruz 
            // ki bir sonraki frame'de ekmeğin "içine" dalarken fizik motoru düşürme cezası kesmesin!
            obj_game_controller.sol_el_tutuyor_mu = "bos"; 
            
            show_debug_message("BAŞARI: Ekmek poşetinin klips kilidi söküldü. Poşet ağzı artık AÇIK faza geçti!");
        }

        // --- SAĞ EL BIRAKMA EYLEMİ ---
        if (secilen_eylem == "BIRAK") {
            if (obj_game_controller.sag_el_tutuyor_mu == "kapak") {
                if (instance_exists(obj_sokolet)) {
                    obj_sokolet.kapak_x = obj_sokolet.x + 80; 
                    obj_sokolet.kapak_y = 415; 
                }
                obj_game_controller.sag_el_tutuyor_mu = "bos"; 
                show_debug_message("BAŞARI: Kapak kavanozun sağına nizamîce bırakıldı. Sağ el boşta!");
            }
            
            else if (obj_game_controller.sag_el_tutuyor_mu == "bicak") {
                obj_bicak.elde_mi = false;
                obj_bicak.y = 415; 
                obj_game_controller.sag_el_tutuyor_mu = "bos";
                show_debug_message("BAŞARI: Bıçak sağ el tarafından masaya bırakıldı.");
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
                obj_game_controller.yanlis_deneme_sayisi += 1;
                return;
            }
        }

        // Kavanoz Sabitleme
        if (secilen_nesne == "KAVANOZ" && secilen_detay == "GOVDE" && secilen_eylem == "KAVRA") {
            if (point_distance(obj_game_controller.sol_el_x, obj_game_controller.sol_el_y, obj_sokolet.x, obj_sokolet.y + 60) < 100) {
                obj_game_controller.sol_el_tutuyor_mu = "kavanoz";
                obj_sokolet.is_fixed = true;
                show_debug_message("BAŞARI: Kavanoz sol el tarafından sabitlendi.");
            }
        }

        // Ekmek Poşetini Tutma
        if (secilen_nesne == "EKMEK" && (secilen_detay == "POSET" || secilen_detay == "GOVDE") && secilen_eylem == "KAVRA") {
            if (point_distance(obj_game_controller.sol_el_x, obj_game_controller.sol_el_y, obj_ekmek_beyaz.x, obj_ekmek_beyaz.y) < 100) {
                obj_game_controller.sol_el_tutuyor_mu = "ekmek";
                show_debug_message("BAŞARI: Ekmek poşeti sol el ile kavrandı.");
            }
        }

        // Poşetin İçinden Canlı Canlı Ekmek Dilimi Doğurma Mekanizması (KATMAN GARANTİLİ!)
        if (secilen_nesne == "EKMEK" && secilen_detay == "IC" && secilen_eylem == "KAVRA") {
            if (obj_ekmek_beyaz.klips_acildi_mi == false) {
                show_debug_message("MANTIK HATASI: Poşetin plastik kilidi (klips) sökülmeden ekmeğin içine ulaşılamaz!");
                obj_game_controller.yanlis_deneme_sayisi += 1;
                return;
            }
            
            // Eğer ekranda henüz bir ekmek dilimi objesi doğmadıysa, tam poşetin üstünde yarat!
            if (!instance_exists(obj_ekmek_dilimi)) {
                // NİZAMÎ KATMAN AYARI: Dilimi doğrudan kontrolörün katmanına basıp derinliğini en öne alıyoruz
                var yeni_dilim = instance_create_layer(obj_ekmek_beyaz.x, obj_ekmek_beyaz.y, obj_game_controller.layer, obj_ekmek_dilimi);
                yeni_dilim.depth = obj_game_controller.depth - 10; // Masanın ve fayansların üstünde kabak gibi görünür
                yeni_dilim.elde_mi = true;
                yeni_dilim.yerde_mi = false;
            }
            
            obj_game_controller.sol_el_tutuyor_mu = "ekmek"; // Sol el artık dilimi nizamîce kavradı!
            show_debug_message("BAŞARI: Açık poşetin içinden yepyeni bir ekmek dilimi canlı olarak yaratılıp alındı.");
        }
        
        // Sol El Bırakma
        if (secilen_eylem == "BIRAK" && obj_game_controller.sol_el_tutuyor_mu != "bos") {
            if (obj_game_controller.sol_el_tutuyor_mu == "kavanoz") obj_sokolet.is_fixed = false;
            obj_game_controller.sol_el_tutuyor_mu = "bos";
            show_debug_message("BAŞARI: Sol el tuttuğu nesneyi serbest bıraktı.");
        }
    }

    // =========================================================================
    // 3. KISIM: LERP HAREKET HEDEFLERİNİ GÜNCELLEME (YÖNLENDİRME)
    // =========================================================================
    var temiz_hedef = string(secilen_nesne) + "_" + string(secilen_detay);
    
    if (secilen_eylem == "UZAT" || secilen_eylem == "KAVRA") {
        if (secilen_uzuv == "SAG_EL") obj_game_controller.sag_el_hedef = temiz_hedef;
        if (secilen_uzuv == "SOL_EL") obj_game_controller.sol_el_hedef = temiz_hedef;
    }
}