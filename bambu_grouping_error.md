# Bambu Studio: chyba seskupení filamentů

Hláška při slicování (snímek obrazovky: `bambu_grouping_error.png`):

    grouping result does not cover filament 6 (old=3 new=7 used=1)

Výskyt: Bambu Studio 2.9.2.62, prosinec 2026. Chyba je v Bambu Studiu, ne v modelu botičky.
Projekt měl původně 3 filamenty, po synchronizaci 7. Model používá filament 6, který v novém
seskupení chybí.

## Řešení (ověřeno)

1. V panelu filamentů synchronizovat filamenty z AMS s volbou **Přepsat** (Overwrite).
2. Zkusit desku nařezat. Chyba se ukáže.
3. Synchronizovat filamenty z AMS znovu, tentokrát s volbou **Namapovat** (Map).
4. Desku nařezat znovu. Projde.

## Zdroje

- [Bambu Studio 2.9.2.62 is broken. DO NOT UPDATE](https://forum.bambulab.com/t/bambu-studio-2-9-2-62-is-broken-do-not-update/263287)
- [Filament grouping issue](https://forum.bambulab.com/t/filament-grouping-issue/262928)
- [Dual nozzles slicing filament grouping (Bambu Lab Wiki)](https://wiki.bambulab.com/en/software/bambu-studio/manual/dual-nozzles-slicing-filament-grouping)
