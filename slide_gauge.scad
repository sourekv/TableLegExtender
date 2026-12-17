// =======================================================
// Měrka vysunutí poličky
// =======================================================
// Vymezí posun desek: měrka se položí na odkrytou část spodní desky
// u přední (a zadní) hrany, mezi konec horní desky ve spáře a vnitřní
// stranu bočního rámu. Desky se srazí k sobě, až měrka sedí bez vůle
// na obou koncích. Vpředu i vzadu je pak vysunutí stejné.
// Měrka je souměrná, stejný kus slouží vpředu i vzadu; tisknou se dva.
// Model je otočený do polohy pro tisk: strana, která leží na poličce, nahoře.

// --- ZMĚŘIT NA POLIČCE ---
// Vzdálenost od spáry (konec horní desky) k vnitřní straně bočního rámu
// podél přední hrany, v poloze, kterou chceš zafixovat [mm].
delka_merky    = 170;   // změřeno 7. 12. 2026

// --- ZMĚŘENO 7. 12. 2026 ---
tloustka_desek = 3.06;  // A: obě desky dohromady [mm]
vyska_ohybu    = 20.1;  // B: výška ohnutého okraje [mm]

// --- KONSTRUKCE ---
tloustka_patky = 5.0;   // patka na horní ploše spodní desky [mm]
sirka_patky    = 12;    // jak daleko patka sahá od ohybu dovnitř poličky [mm]; dál od ohybu je místo pro zub dorazu přípravku na vrtání
tloustka_steny = 3.0;   // vodicí stěna zvenku na ohnutém okraji [mm]
vyska_steny    = 10;    // jak daleko stěna sahá dolů po ohybu [mm]
odsazeni_steny = 5;     // stěna je na koncích kratší, aby nenarazila na rám a horní desku [mm]
vule_steny     = 0.2;   // vůle mezi stěnou a ohybem [mm]
uvolneni_rohu  = 1.0;   // výřez ve vnitřním rohu kvůli zaoblení ohybu a tisku [mm]
okenko         = 0;     // odlehčovací okénko v patce (1 = ano, 0 = ne); bez okénka je měrka tužší

// --- VÝPOČTY (neměnit) ---
y_ven = -vule_steny - tloustka_steny;

assert(delka_merky > 0, "doplnte delka_merky podle mereni na policce");
assert(delka_merky > 2 * odsazeni_steny + 20, "merka je prilis kratka");
assert(vyska_steny < vyska_ohybu, "stena je delsi nez ohyb");

// Poloha použití: horní plocha spodní desky z = 0, vnější plocha ohybu
// spodní desky y = 0, polička pokračuje do +y, směr posuvu x.
// Konec x = 0 se opře o konec horní desky, konec x = delka_merky o rám.
module merka() {
    difference() {
        union() {
            translate([0, y_ven, 0])
                cube([delka_merky, sirka_patky - y_ven, tloustka_patky]);
            translate([odsazeni_steny, y_ven, -vyska_steny])
                cube([delka_merky - 2 * odsazeni_steny, tloustka_steny, vyska_steny + tloustka_patky]);
        }
        // výřez ve vnitřním rohu: čtverec otočený o 45°, v poloze pro tisk
        // má strop do špičky, takže se tiskne bez podpěr
        translate([-1, -vule_steny, 0])
            rotate([0, 90, 0])
                linear_extrude(delka_merky + 2)
                    rotate(45) square(2 * uvolneni_rohu, center = true);
        // okénko odlehčí patku a ukáže, že leží na plechu
        if (okenko == 1 && delka_merky > 60)
            translate([20, 5, -1])
                cube([delka_merky - 40, sirka_patky - 10, tloustka_patky + 2]);
    }
}

// Poloha pro tisk: patka na podložce, dva kusy vedle sebe.
rotate([180, 0, 0])
    translate([0, 0, -tloustka_patky])
        for (i = [0, 1])
            translate([0, -i * (sirka_patky - y_ven + 10), 0])
                merka();
