// --- SİNEMATİK OTOMASYON HİLESİ (MANTIK DEVRİMİ SÜRÜMÜ) ---
if (simulasyon_basladi) exit;

show_debug_message("=== HİLE: Kusursuz Gerçekçi Algoritma Deftere Yazılıyor! ===");

// 1. Defteri temizle
ds_list_clear(komut_listesi);

// =========================================================================
// SİBER MUTFAĞIN KUSURSUZ VE GERÇEKÇİ ALGORİTMA ZİNCİRİ
// =========================================================================

// --- AŞAMA 1: KAVANOZ SABİTLEME VE KAPAK AÇMA SEKANSI ---
ds_list_add(komut_listesi, "SOL_EL|UZAT|KAVANOZ|GOVDE");   // 1. Sol el kavanoza gider
ds_list_add(komut_listesi, "SOL_EL|KAVRA|KAVANOZ|GOVDE");  // 2. Sol el kavanozu kilitler
ds_list_add(komut_listesi, "SAG_EL|UZAT|KAVANOZ|KAPAK");   // 3. Sağ el kapağa gider
ds_list_add(komut_listesi, "SAG_EL|KAVRA|KAVANOZ|KAPAK");  // 4. Sağ el kapağı tutar
ds_list_add(komut_listesi, "SAG_EL|DÖNDÜR|KAVANOZ|KAPAK"); // 5. Kapak döndürülür
ds_list_add(komut_listesi, "SAG_EL|AÇ|KAVANOZ|KAPAK");      // 6. Kapak sökülür
ds_list_add(komut_listesi, "SAG_EL|BIRAK|KAVANOZ|KAPAK");   // 7. Kapak kavanozun sağına, masaya bırakılır (Sağ el boşta)

// --- AŞAMA 2: KAVANOZ AÇILDIKTAN SONRA İŞİ BIRAKIP EKMEK HAZIRLAMA (MANTIKLI SIRALAMA) ---
ds_list_add(komut_listesi, "SOL_EL|BIRAK|KAVANOZ|GOVDE");  // 8. Sol el kavanozu bırakır
ds_list_add(komut_listesi, "SOL_EL|UZAT|EKMEK|POSET");     // 9. Sol el ekmek poşetini tutmaya gider
ds_list_add(komut_listesi, "SOL_EL|KAVRA|EKMEK|POSET");    // 10. Sol el poşeti masaya sıkıca sabitler
ds_list_add(komut_listesi, "SAG_EL|UZAT|EKMEK|KLIPS");     // 11. Boştaki sağ el (bıçaksız!) temizce klipse gider
ds_list_add(komut_listesi, "SAG_EL|AÇ|EKMEK|KLIPS");       // 12. Sağ el klipsi söker, poşet artık açık!
ds_list_add(komut_listesi, "SOL_EL|KAVRA|EKMEK|IC");       // 13. Sol el açık poşetin içinden ekmek dilimini nizamîce kavrar
ds_list_add(komut_listesi, "SOL_EL|UZAT|MASA|SOL");        // 14. Sol el ekmek dilimini masanın soluna taşır
ds_list_add(komut_listesi, "SOL_EL|BIRAK|MASA|SOL");       // 15. Ekmek dilimi masaya nizamîce konur, sol el boşa çıkar

// --- AŞAMA 3: HER ŞEY HAZIRSA EN SON BIÇAK KAVRANIR VE ŞÖKÖLET SÜRÜLÜR ---
ds_list_add(komut_listesi, "SAG_EL|UZAT|BICAK|SAP");       // 16. Sağ el artık nihayet bıçağın sapına gider
ds_list_add(komut_listesi, "SAG_EL|KAVRA|BICAK|SAP");      // 17. Bıçak saptan nizamîce kavranır
ds_list_add(komut_listesi, "SAG_EL|UZAT|KAVANOZ|GOVDE");   // 18. Bıçak açık kavanoza dalar, şököleti yükler
ds_list_add(komut_listesi, "SAG_EL|UZAT|EKMEK|GOVDE");     // 19. Şököletli bıçak masadaki ekmeğe uzanır
ds_list_add(komut_listesi, "SAG_EL|SÜR|EKMEK|YAN");        // 20. Bıçağın yan yüzeyiyle şökölet ekmeğe nizamîce sürülür!
ds_list_add(komut_listesi, "SAG_EL|BIRAK|BICAK|SAP");      // 21. Görev biter, bıçak masaya nizamîce bırakılır.

show_debug_message("=== BAŞARILI: Mantık Devrimli 21 Maddelik Zincir Deftere İşlendi! ===");