// Başlangıç konumları (Masanın üzeri, tam karşı bakış)
x = 300;
y = 300;

// Kavanozun mikro durumları
kapak_acik_mi = false;
kapak_tur_sayisi = 0; // Kapağın tamamen açılması için 3 tur dönmeli!
is_fixed = false;      // Başka bir el tarafından tutuluyor mu?
cikolata_seviyesi = 100; // Sürüldükçe azalacak

// Kapağın kendi koordinatları (Kapak açılınca havaya kalksın veya masaya düşsün diye)
kapak_x = x;
kapak_y = y - 15;

depth = -10; // Bu da tezgahın önünde, şököletle aynı hizada duracak.