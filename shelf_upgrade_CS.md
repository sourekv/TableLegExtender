# Úprava poličky nad mikrovlnku

7. 12. 2026 · English: [shelf_upgrade_EN.md](shelf_upgrade_EN.md)

**Stav: hotovo 12. 12. 2026.** Otvory navrtané podle přípravku a měrek, převrtané na 5,3 mm, polička sešroubovaná čtyřmi šrouby M5 × 10 s plochými maticemi. Původní stříbrné šrouby jsou vyměněné za černé, ve spoji i na rámu.

Výklopná teleskopická polička nad mikrovlnku se zafixuje v jedné šířce: dvě horní plechové desky se v místě překryvu spojí čtyřmi šrouby M5 s plochými maticemi, dvěma vpředu a dvěma vzadu. Spoj jde rozebrat.

## Polička

Horní plochu tvoří dvě plechové desky, které se při roztahování zasouvají přes sebe. Šířku dole drží dvě teleskopické trubkové příčky se spojkami. Nohy jsou čtvercové profily 18 mm a stojí v tištěných botičkách z tohoto projektu (`boticka.scad`).

![Polička s botičkami, uprostřed horní plochy spára mezi deskami](shelf_photo.jpg)

## Rozmístění otvorů

![Řez přední hranou, osa šroubu červeně](bolt_axis_sketch.png)

- Šrouby jdou vodorovně skrz svislý ohnutý okraj obou desek, ne svisle shora. Horní plocha tak zůstane hladká a hlavy šroubů nepřekáží tomu, co na poličce stojí nebo leží.
- Osa šroubu 10 mm pod horní plochou, zhruba v půlce ohnutého okraje (výška 20,1 mm). Uvnitř je nad zahnutím dole místo na plochou matici.
- Dva otvory vpředu a dva vzadu, 100 mm od sebe ve směru posuvu. Jeden šroub by fungoval jako čep.
- Otvory uprostřed překryvu desek (162 mm): od každého otvoru asi 31 mm k okraji překryvu.

## Materiál

| Položka | Parametr |
| --- | --- |
| Šrouby | M5 × 10 mm, nábytkový šroub s plochou širokou hlavou a imbusem (anglicky joint connector bolt), černý, 4 kusy. Stejný typ jako černé šrouby M6 × 30 na rámu, jen menší. S vymezovacím páskem 1,6 mm přečnívají za maticí asi 1,8 mm. M5 × 8 jsou s páskem krátké, nedosáhnou na konec závitu matice. |
| Matice | M5 ploché obdélníkové (destička 10 × 15 × 1,5 mm s nákružkem 2 mm, jako matice do hliníkových profilů), 4 kusy |
| Podložky | žádné: zvenku ji nahradí široká hlava šroubu, zevnitř destička ploché matice |
| Vrtáky | 2 mm na navrtání, 4,2 mm mezikrok, 5,3 mm na konečnou díru |
| Ostatní | přípravek na vrtání (drill_jig.stl), měrka vysunutí (slide_gauge.stl, 2 kusy), vymezovací vložka (fold_spacer.stl, 2 kusy), svěrka, svinovací metr, případně odjehlovač |

Plech je slabý, proto zvenku široká hlava šroubu a zevnitř destička ploché matice 10 × 15 mm. Rozloží tlak a šroub plech neprotrhne ani neprohne. Matice leží naležato (delší strana 15 mm ve směru posuvu), nahoře i dole zbude několik milimetrů místa. Úhlopříčka destičky (asi 18 mm) je větší než volná výška uvnitř (asi 15,5 mm), takže se matice nemůže protočit dokola: při utahování se pootočí, zapře se a dál nejde. Šikmo zapřená matice drží stejně, rovnat ji není potřeba.

## Postup

1. Roztáhnout poličku na požadovanou šířku a zajistit spojky na trubkových příčkách.
2. Vymezit posun měrkou: vpředu i vzadu položit měrku na odkrytou část spodní desky mezi spáru a boční rám a desky srazit k sobě, až obě měrky sedí bez vůle. Vysunutí je pak vpředu i vzadu stejné. Pro kontrolu změřit obě úhlopříčky horní plochy, mají být stejné. Spojky na příčkách dotáhnout a měrky nechat ležet až do konce vrtání.
3. Položit přípravek P patkou na horní plochu, stěnou k přední hraně, a posunout ho po horní desce ke spáře (konec horní desky), až se zub dorazu opře o konec horní desky. Pak ho přitáhnout svěrkou: horní čelist na patku, spodní pod obě desky až za zahnutím okraje. Ne na zahnutí, svěrka by desky proti sobě posunula. Otvory pak vyjdou 31 a 131 mm od spáry, uprostřed překryvu.
4. Vodicími otvory ve stěně navrtat vodorovně skrz oba ohnuté okraje vrtákem 2 mm. Do obou otvorů zasunout stopky vrtáků 2 mm (nebo hřebíky 2 mm). Ty drží přední část v poloze.
5. Zkontrolovat, že zadní měrka pořád sedí. Vzadu přiložit přípravek Z stejně dorazem ke spáře a navrtat 2 mm.
6. Sundat přípravek a převrtat všechny čtyři otvory postupně na 4,2 a 5,3 mm. Vždy jen jednu stranu, druhá zůstává držená kolíky nebo už prostrčenými šrouby.
7. Vyfoukat piliny, větší otřepy případně začistit. Nátěr hran děr v interiéru není potřeba.
8. Šrouby prostrčit zvenku a zevnitř našroubovat plochou matici: destička naplocho na plech, nákružek dovnitř poličky. Utahovat imbusem 3 mm zvenku, matice se pootočí a zapře; může zůstat šikmo. Utáhnout jen tak, aby se plech neprohnul.

## Přípravek na vrtání

Model: `drill_jig.scad`, k tisku `drill_jig.stl` (znovu vygenerovat: `.\render.ps1 -Model drill_jig`).

![Jak se přípravek přikládá: pohled zepředu a řez hranou u otvoru (postup kroky 3 až 6)](drill_jig_placement.svg)

- Patka 4 mm leží na horní ploše poličky a drží výšku otvorů.
- Stěna 8 mm silná a 16 mm vysoká přiléhá zvenku k ohnutému okraji. Jsou v ní dva vodorovné vodicí otvory pro vrták 2 mm, 100 mm od sebe, 10 mm pod horní plochou. Silná stěna vede vrták kolmo.
- Doraz: zub 1 mm pod patkou na konci přípravku se opře o konec horní desky ve spáře. Zub je 15 až 25 mm od ohybu, blíž k hraně leží konec měrky vysunutí (spodní deska je za spárou níž asi o 1,5 mm). Patka i stěna přípravku končí ve spáře, za spáru přesahuje jen zub, takže přípravek nenarazí na měrku. Střed mezi otvory je tak vždy 81 mm od spáry a vpředu i vzadu se vrtá na stejném místě bez měření.
- Vzadu je přípravek otočený o 180°, doraz musí být na druhém konci: tisknou se proto dva kusy, druhý zrcadlový. Na patce jsou vyražená písmena: P patří dopředu (při pohledu zepředu má doraz vpravo), Z dozadu. Délka 147 mm.
- Na 4,2 a 5,3 mm se převrtává bez přípravku.

Tisk: oba kusy najednou, jak je model otočený (patka na podložce), bez podpěr. Při vrtání přípravek přidržet svěrkou přes patku a obě desky za zahnutím okraje (ne na zahnutí, desky by se proti sobě posunuly).

Parametry v `drill_jig.scad`: `roztec` (nejvýš D − 20 = 142 mm), `osa_pod_horni`, `od_spary`, `vyska_dorazu`, `vodici_prumer`, `vyska_vrstvy` (výška vrstvy ve sliceru). Vodicí otvory mají nahoře můstek jedné vrstvy (`bridged_hole`, tvar podle gregsaun/vertical_hole) ze sdílené knihovny [OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib): pro přegenerování ji naklonuj vedle projektu a její nadřazenou složku přidej do proměnné `OPENSCADPATH`. Model hlídá rozteč proti překryvu a aby se otvor s maticí vešel mezi horní plochu a zahnutí.

## Měrka vysunutí

Model: `slide_gauge.scad`, k tisku 2 kusy (stejné, slouží vpředu i vzadu).

Na fotce zepředu je červeně vyznačený úsek přední hrany od spáry k pravému bočnímu rámu: tam je vidět spodní deska. Délka tohohle úseku se mění s posunem desek, a proto ho měrka vymezí.

- Patka 5 mm silná a 12 mm široká leží na odkryté části spodní desky u hrany. Jeden konec se opře o konec horní desky ve spáře, druhý o vnitřní stranu bočního rámu.
- Stěna 10 mm zvenku na ohnutém okraji drží měrku podél hrany. Na koncích je o 5 mm kratší, aby nenarazila na rám ani na horní desku.
- Délka měrky 170 mm = vzdálenost od spáry k rámu v poloze, kterou chceš zafixovat (změřeno 7. 12. 2026, `delka_merky` v `slide_gauge.scad`). K tisku `slide_gauge.stl`, oba kusy najednou, patkou na podložce, bez podpěr.

Vygenerovat: `.\render.ps1 -Model slide_gauge -Param 'delka_merky=170'`

![Úsek přední hrany, který vymezí měrka (červeně)](slide_gauge_photo.webp)

### Použití měrky

![Jak se měrka přikládá: pohled zepředu a řez hranou](slide_gauge_placement.svg)

1. Povolit spojky na trubkových příčkách, aby šly desky posouvat.
2. Vpředu položit měrku patkou na odkrytou spodní desku mezi spáru a pravý boční rám, stěnou ven, tak aby visela zvenku na ohnutém okraji.
3. Jeden konec měrky opřít o konec horní desky ve spáře, druhý o vnitřní stranu bočního rámu.
4. Stejně položit druhou měrku vzadu.
5. Desky srazit k sobě, až obě měrky sedí na obou koncích bez vůle a nejdou vytáhnout ani posunout. Když jedna sedí a druhá má vůli, je polička vzadu a vpředu vysunutá jinak: dotlačit tu stranu, kde je vůle.
6. Pro kontrolu změřit obě úhlopříčky horní plochy, mají být stejné.
7. Dotáhnout spojky na příčkách. Měrky nechat ležet, dokud nejsou navrtané všechny otvory a zasunuté kolíky nebo šrouby.
8. Po vrtání měrky vytáhnout. Zub dorazu přípravku na vrtání se o ně nezarazí: leží dál od ohybu než patka měrky.

## Vymezovací vložka

Mezi ohnutým okrajem horní desky a okrajem spodní desky je mezera asi 1 mm. Když se šrouby dotáhnou bez vložky, mezera se stáhne a horní deska se prohne (zjištěno 12. 12. 2026, dočasně vymezeno podložkou M5 DIN 125, 1,0 mm).

Model: `fold_spacer.scad`, k tisku `fold_spacer.stl` (2 stejné kusy, vpředu a vzadu).

- Pásek 1,2 mm silný, 12 mm vysoký a 145 mm dlouhý, se dvěma otvory pro šrouby M5, 31 a 131 mm od spáry, 10 mm pod horní plochou.
- Použití: šrouby na jedné straně vyndat, pásek zasunout od spáry mezi oba ohnuté okraje (ke spáře konec, který má k otvoru dál, 30 mm; na druhém konci je to 15 mm), srovnat otvory a šrouby vrátit. Pak je jde dotáhnout bez prohnutí desky.
- Tisk: naplocho, bez podpěr, převisy žádné. Kvůli teplu od mikrovlnky je vhodnější PETG než PLA.
- Parametry: `mezera` (tloušťka pásku), `otvor_prumer`, `otvor_vule_x`, `vyska`. Když pásek nejde zasunout, zmenšit `mezera`; když deska pořád pruží, zvětšit.

- Varianty tloušťky: `fold_spacer.stl` (1,2 mm), `fold_spacer_1.4.stl` (1,4 mm), `fold_spacer_1.6.stl` (1,6 mm). Na poličce jsou použité pásky 1,6 mm (13. 12. 2026 místo 1,4 mm). Nepatrné prohnutí horní desky po dotažení zůstalo i s nimi, mezera tedy není jediná příčina. Nevadí, desku přitlačí AMS, které na poličce stojí. Tloušťka je vyražená mezi otvory na pásku (např. „1,4“), varianty se tak nepletou.

Vygenerovat: `.\render.ps1 -Model fold_spacer`, další tloušťky `.\render.ps1 -Model fold_spacer -Param 'mezera=1.4' -Out fold_spacer_1.4`

## Rozměry

Nákres rozměrů: `shelf_plate_edge_measurements.png`

Změřeno 7. 12. 2026.

| Rozměr | Co měřit | Hodnota |
| --- | --- | --- |
| A | Tloušťka obou desek dohromady na přední hraně, kde horní deska leží na spodní [mm] | 3,06 |
| B | Výška ohnutého okraje od horní plochy po spodní konec ohybu [mm] | 20,1 (přibližně) |
| C | Jak daleko se okraj dole vrací zpět pod desku [mm], nebo bez zahnutí | 11,1 |
| D | Překryv desek pohledem shora ve zvolené šířce [mm] | 162 |

Pokud je zadní hrana zahnutá jinak než přední, změřit ji zvlášť.
