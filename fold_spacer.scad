// =======================================================
// Vymezovací vložka mezi ohnuté okraje desek poličky
// =======================================================
// Mezi ohnutým okrajem horní desky a okrajem spodní desky je mezera.
// Když se šrouby dotáhnou, mezera se stáhne a horní deska se prohne.
// Vložka mezeru vyplní: tenký pásek se zasune od spáry mezi okraje,
// otvory se srovnají se šrouby a šrouby se pak dají dotáhnout.
// Tisknou se dva stejné kusy (vpředu a vzadu), naplocho, bez podpěr.
// Vzadu se pásek otočí tak, aby konec "od spáry" byl zase u spáry.

// --- ZMĚŘENO ---
mezera         = 1.2;   // tloušťka vložky [mm]; mezeru vymezila podložka M5 DIN 125 (1,0 mm), 1,2 mm = 6 vrstev po 0,2 mm

// --- OTVORY (stejné jako přípravek na vrtání) ---
otvor1_od_spary = 31;   // první šroub od spáry [mm]
otvor2_od_spary = 131;  // druhý šroub od spáry [mm]
osa_pod_horni   = 10;   // osa šroubů pod horní plochou poličky [mm]
otvor_prumer    = 5.6;  // otvor pro šroub M5 (tisk otvor mírně zúží) [mm]
otvor_vule_x    = 0;    // protažení otvoru ve směru posuvu [mm]; 0 = kulatý, poloha je daná šrouby

// --- PÁSEK ---
zacatek_od_spary = 1;   // pásek začíná kousek za spárou, aby nepřečníval [mm]
presah          = 15;   // pásek za druhým šroubem [mm]
vyska           = 12;   // výška pásku (svisle na okraji) [mm]; vejde se mezi ohyby

// --- OZNAČENÍ TLOUŠŤKY ---
// Tloušťka je vyražená na horní straně pásku mezi otvory (např. "1,4"),
// aby se varianty 1,2 / 1,4 / 1,6 mm daly rozlišit.
velikost_pisma  = 7;    // výška číslic [mm]
hloubka_pisma   = 0.4;  // hloubka vyražení [mm], 2 vrstvy
$fn = 48;

// --- VÝPOČTY (neměnit) ---
desetiny = round((mezera - floor(mezera)) * 10);
popis    = str(floor(mezera), ",", desetiny);   // např. "1,4"
delka   = otvor2_od_spary + presah - zacatek_od_spary;
x1      = otvor1_od_spary - zacatek_od_spary;
x2      = otvor2_od_spary - zacatek_od_spary;
horni_y = osa_pod_horni - vyska / 2;   // horní hrana pásku pod horní plochou poličky

assert(mezera >= 0.4, "mezera je na tisk prilis tenka");
assert(mezera - hloubka_pisma >= 0.6, "pod pismem by zustalo prilis malo materialu");
assert(horni_y >= 3, "pasek by nahore narazil na ohyb");
assert(horni_y + vyska <= 17, "pasek by dole narazil na zahnuti");

// Poloha pro tisk: pásek naplocho, x = směr posuvu od spáry,
// y = výška pásku (y = 0 je horní hrana u horní plochy poličky), z = tloušťka.
module vlozka() {
    difference() {
        cube([delka, vyska, mezera]);
        for (x = [x1, x2])
            translate([x, vyska / 2, -1])
                hull()
                    for (dx = [-otvor_vule_x / 2, otvor_vule_x / 2])
                        translate([dx, 0, 0]) cylinder(h = mezera + 2, d = otvor_prumer);
        // vyražená tloušťka mezi otvory, na horní straně (při tisku nahoře)
        translate([(x1 + x2) / 2, vyska / 2, mezera - hloubka_pisma])
            linear_extrude(hloubka_pisma + 1)
                text(popis, size = velikost_pisma, font = "Liberation Sans:style=Bold",
                     halign = "center", valign = "center");
    }
}

// dva kusy vedle sebe
for (i = [0, 1])
    translate([0, i * (vyska + 8), 0]) vlozka();
