// =======================================================
// Přípravek na vrtání otvorů pro šrouby M5 v překryvu desek poličky
// =======================================================
// Šrouby jdou vodorovně skrz svislý ohnutý okraj obou desek (nákres
// bolt_axis_sketch.png). Přípravek leží patkou na horní ploše poličky,
// silná stěna se opře zvenku o ohnutý okraj a v ní jsou dva vodorovné
// vodicí otvory pro vrták 2 mm. Zub dorazu se opře o konec horní desky
// ve spáře, takže otvory vyjdou vpředu i vzadu na stejném místě.
// Tisknou se dva kusy, druhý zrcadlový (vzadu je přípravek otočený o 180°):
// P = přední, Z = zadní, písmeno je vyražené na horní straně patky.
// Model je otočený do polohy pro tisk: strana, která leží na poličce, nahoře.

// Vodicí otvory: bridged_hole ze sdílené knihovny OpenscadPrintLib
// (tvar "diamond" podle gregsaun/vertical_hole), složka knihovny musí být
// v OPENSCADPATH.
use <OpenscadPrintLib/holes/bridged_hole.scad>

// --- ZMĚŘENO NA POLIČCE 7. 12. 2026 ---
tloustka_desek = 3.06;  // A: obě desky dohromady [mm]
vyska_ohybu    = 20.1;  // B: výška ohnutého okraje [mm]
zahnuti_zpet   = 11.1;  // C: jak daleko se okraj dole vrací pod desku [mm]
prekryv        = 162;   // D: překryv desek ve zvolené šířce [mm]

// --- OTVORY ---
roztec         = 100;   // vzdálenost dvou otvorů ve směru posuvu [mm], nejvýš prekryv - 20
osa_pod_horni  = 10;    // osa šroubu pod horní plochou poličky [mm], asi polovina B
vodici_prumer  = 2.2;   // vodicí otvor pro vrták 2 mm (tisk otvor mírně zúží) [mm]
vyska_vrstvy   = 0.2;   // výška vrstvy ve sliceru, pro můstek nad vodicím otvorem [mm]

// --- KONSTRUKCE ---
tloustka_steny = 8.0;   // stěna s vodicími otvory, zároveň délka vedení vrtáku [mm]
vyska_steny    = 16;    // jak daleko stěna sahá dolů po ohybu [mm], méně než B
tloustka_patky = 4.0;   // patka na horní ploše poličky [mm]
sirka_patky    = 25;    // jak daleko patka sahá od ohybu dovnitř poličky [mm]
konec          = 12;    // přesah za krajní otvor na straně bez dorazu [mm]
vule_steny     = 0.2;   // vůle mezi stěnou a ohybem [mm]
uvolneni_rohu  = 1.0;   // výřez ve vnitřním rohu kvůli zaoblení ohybu a tisku [mm]
velikost_pisma = 12;    // písmeno P / Z na patce [mm]
hloubka_pisma  = 0.6;   // hloubka vyražení [mm]

// --- DORAZ NA SPÁRU ---
od_spary       = 81;    // střed mezi otvory od spáry [mm], polovina překryvu D
sirka_dorazu   = 4;     // tloušťka zubu ve směru posuvu [mm]
vyska_dorazu   = 1.0;   // jak hluboko zub sahá pod horní plochu [mm], méně než tloušťka horní desky
doraz_od       = 15;    // zub začíná až 15 mm od ohybu; u ohybu leží konec měrky vysunutí (patka 12 mm) [mm]

// --- VÝPOČTY (neměnit) ---
x1      = konec;
x2      = konec + roztec;
x_spara = konec + roztec / 2 + od_spary;   // poloha spáry (čela dorazu)
delka   = x_spara + sirka_dorazu;
y_ven   = -vule_steny - tloustka_steny;    // vnější plocha stěny
$fn = 32;

assert(roztec <= prekryv - 20, "roztec je vetsi nez dovoli prekryv desek");
assert(vyska_steny < vyska_ohybu, "stena je delsi nez ohyb");
assert(osa_pod_horni - vodici_prumer > tloustka_desek, "otvor by zasahl do horni plochy");
assert(osa_pod_horni + 6 < vyska_ohybu - tloustka_desek, "matice by narazila na zahnuti dole");
assert(osa_pod_horni + vodici_prumer < vyska_steny, "otvor je pod spodnim okrajem steny");
assert(od_spary - roztec / 2 >= 10, "otvor je prilis blizko spary");
assert(od_spary + roztec / 2 <= prekryv - 10, "otvor je prilis blizko konce spodni desky");
assert(vyska_dorazu < tloustka_desek / 2, "doraz by narazil na spodni desku");
assert(sirka_patky - doraz_od >= 8, "zub dorazu je prilis uzky");

// Poloha použití: horní plocha poličky z = 0, vnější plocha ohybu y = 0,
// polička pokračuje do +y, směr posuvu je x.
module telo() {
    difference() {
        union() {
            // patka na horní ploše poličky, končí ve spáře
            translate([0, y_ven, 0])
                cube([x_spara, sirka_patky - y_ven, tloustka_patky]);
            // stěna dolů po vnější ploše ohybu, končí ve spáře
            translate([0, y_ven, -vyska_steny])
                cube([x_spara, tloustka_steny, vyska_steny + tloustka_patky]);
            // doraz: za spárou je jen zub (15 až 25 mm od ohybu), opře se
            // o konec horní desky; u ohybu tam leží měrka vysunutí
            translate([x_spara - 0.01, doraz_od, -vyska_dorazu])
                cube([sirka_dorazu + 0.01, sirka_patky - doraz_od, vyska_dorazu + tloustka_patky]);
        }
        // výřez ve vnitřním rohu: čtverec otočený o 45°, v poloze pro tisk
        // má strop do špičky, takže se tiskne bez podpěr
        translate([-1, -vule_steny, 0])
            rotate([0, 90, 0])
                linear_extrude(delka + 2)
                    rotate(45) square(2 * uvolneni_rohu, center = true);
        // vodorovné vodicí otvory skrz stěnu; můstek míří k -z poličky,
        // tedy nahoru v poloze pro tisk
        for (x = [x1, x2])
            translate([x, y_ven + tloustka_steny / 2, -osa_pod_horni])
                rotate([0, 0, 90]) rotate([180, 0, 0])
                    bridged_hole(d = vodici_prumer, l = tloustka_steny + 2,
                                 layer_h = vyska_vrstvy, style = "diamond");
        // rysky na patce nad osou otvorů (kontrola polohy)
        for (x = [x1, x2])
            translate([x - 0.4, y_ven + 1, tloustka_patky - 0.6])
                cube([0.8, tloustka_steny + 4, 1]);
    }
}

// Kus s písmenem: P = přední (doraz vpravo při pohledu zepředu),
// Z = zadní (zrcadlový). Písmeno je vyražené na horní straně patky.
module pripravek(pismeno, zrcadlit) {
    xc = zrcadlit ? delka - (konec + roztec / 2) : konec + roztec / 2;
    difference() {
        if (zrcadlit) translate([delka, 0, 0]) mirror([1, 0, 0]) telo();
        else telo();
        translate([xc, 13, tloustka_patky - hloubka_pisma])
            linear_extrude(hloubka_pisma + 1)
                text(pismeno, size = velikost_pisma, font = "Liberation Sans:style=Bold",
                     halign = "center", valign = "center");
    }
}

// Poloha pro tisk: otočeno tak, že horní strana patky leží na podložce.
rotate([180, 0, 0])
    translate([0, 0, -tloustka_patky]) {
        pripravek("P", false);
        translate([0, -(sirka_patky - y_ven + 15), 0])
            pripravek("Z", true);
    }
