// =======================================================
// Parametrická čtvercová botička
// =======================================================

// Vyzkoušeno 6. 12. 2026 na výklopné teleskopické poličce nad mikrovlnku:
// noha 18,0 mm s vůlí 0,0 mm jde nasadit a drží pevně (tisk Bambu Lab).

// --- HLAVNÍ ROZMĚRY (upravte po změření nožky stojanu) ---
sirka_nohy     = 18.0;  // Šířka čtvercové nožky [mm] (bývá 15 nebo 20)
tolerance      = 0.0;   // Vůle pro snadné nasazení [mm]
vyska_zdvihu   = 100.0;  // O kolik se stojan zvedne [mm]

// --- KONSTRUKČNÍ PARAMETRY ---
tloustka_sten  = 3.2;   // Tloušťka stěn kolem nožky [mm]
hloubka_kapsy  = 30.0;  // Jak hluboko nožka zapadne do kelímku [mm]
rozsireni_dole = 4.0;   // Mírné rozšíření základny pro lepší stabilitu [mm]
zaobleni       = 2.5;   // Zaoblení vnějších rohů [mm]
zkoseni        = 1.0;   // Šikmé zkosení horní hrany kapsy 45° [mm] (0 = vypnuto)

// --- KAPSA NA PROTISKLUZ (volitelné) ---
protiskluz_prumer  = 20.0; // Průměr silikonové čočky / filcu [mm]
protiskluz_hloubka = 1.5;  // Hloubka vybrání zespodu [mm] (0 = vypnuto)

// --- VÝPOČTY (neměnit) ---
vnitrni_sirka  = sirka_nohy + tolerance;
horni_sirka    = vnitrni_sirka + 2 * tloustka_sten;
spodni_sirka   = horni_sirka + 2 * rozsireni_dole;
celkova_vyska  = vyska_zdvihu + hloubka_kapsy + protiskluz_hloubka;
$fn = 32;

module zaobleny_komoly_jehlan(dole, nahore, vyska, r) {
    hull() {
        for (dx = [-1, 1])
            for (dy = [-1, 1]) {
                translate([dx * (dole/2 - r), dy * (dole/2 - r), 0])
                    cylinder(h = 0.01, r = r);
                translate([dx * (nahore/2 - r), dy * (nahore/2 - r), vyska - 0.01])
                    cylinder(h = 0.01, r = r);
            }
    }
}

difference() {
    // 1. Mírně kónické tělo botičky pro perfektní stabilitu na stole
    zaobleny_komoly_jehlan(spodni_sirka, horni_sirka, celkova_vyska, zaobleni);

    // 2. Čtvercový otvor shora ze všech 4 stran
    translate([-vnitrni_sirka/2, -vnitrni_sirka/2, vyska_zdvihu])
        cube([vnitrni_sirka, vnitrni_sirka, celkova_vyska - vyska_zdvihu + 1]);

    // 3. Horní náběhové zkosení hrany pro snadné nasazení nohy
    //    šikmé zkosení 45° po celém obvodu kapsy
    if (zkoseni > 0) hull() {
        translate([0, 0, celkova_vyska - zkoseni])
            linear_extrude(height = 0.01)
                square(vnitrni_sirka, center = true);
        translate([0, 0, celkova_vyska + 0.1])
            linear_extrude(height = 0.01)
                square(vnitrni_sirka + 2 * (zkoseni + 0.1), center = true);
    }

    // 4. Středová kapsa zespodu na protiskluzovou podložku / filc
    if (protiskluz_hloubka > 0) {
        translate([0, 0, -0.1])
            cylinder(h = protiskluz_hloubka + 0.1, d = protiskluz_prumer);
    }
}
