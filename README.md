# TableLegExtender

[English](#english) | [Česky](#česky)

## English

3D-printed parts (OpenSCAD) for a telescopic shelf over the microwave: foot
cups that raise its square legs, and the jigs and spacers used to fix the
shelf at one width with four M5 bolts.

| Model | Part | Print file |
|---|---|---|
| `boticka.scad` | square foot cup for an 18 mm leg, raises the shelf | `boticka.stl`, Bambu Studio project `boticka.3mf` |
| `drill_jig.scad` | drilling jig for the M5 holes in the overlapping panel edges (front and rear piece) | `drill_jig.stl`, `drill_jig.3mf` |
| `slide_gauge.scad` | gauge that sets the same extension at the front and rear | `slide_gauge.stl` |
| `fold_spacer.scad` | spacer strip between the folded panel edges, 1.2 / 1.4 / 1.6 mm | `fold_spacer.stl`, `fold_spacer_1.4.stl`, `fold_spacer_1.6.stl` |

The whole shelf upgrade (hole layout, materials, procedure, measurements) is
described in [shelf_upgrade_EN.md](shelf_upgrade_EN.md).
[bambu_grouping_error.md](bambu_grouping_error.md) (Czech) notes a Bambu
Studio slicing error and its fix.

Regenerate a model with `.\render.ps1 -Model <name>` (STL and PNG preview);
parameters can be overridden with `-Param 'name=value'`.
`drill_jig.scad` needs the shared library
[OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib): clone it next
to this project and add their parent folder to `OPENSCADPATH`. The render
script then records the library version in `<output>.library_version.txt`.

## Česky

Díly pro 3D tisk (OpenSCAD) k teleskopické poličce nad mikrovlnku: botičky,
které zvednou její čtvercové nožky, a přípravky a vložky, se kterými se
polička čtyřmi šrouby M5 zafixovala na jedné šířce.

| Model | Díl | Soubor k tisku |
|---|---|---|
| `boticka.scad` | čtvercová botička na nožku 18 mm, zvedne poličku | `boticka.stl`, projekt Bambu Studia `boticka.3mf` |
| `drill_jig.scad` | přípravek na vrtání otvorů M5 v překryvu okrajů desek (přední a zadní kus) | `drill_jig.stl`, `drill_jig.3mf` |
| `slide_gauge.scad` | měrka, která nastaví stejné vysunutí vpředu i vzadu | `slide_gauge.stl` |
| `fold_spacer.scad` | vymezovací pásek mezi ohnuté okraje desek, 1,2 / 1,4 / 1,6 mm | `fold_spacer.stl`, `fold_spacer_1.4.stl`, `fold_spacer_1.6.stl` |

Celá úprava poličky (rozmístění otvorů, materiál, postup, měření) je popsaná
v [shelf_upgrade_CS.md](shelf_upgrade_CS.md).
[bambu_grouping_error.md](bambu_grouping_error.md) popisuje chybu při
slicování v Bambu Studiu a její řešení.

Model se znovu vygeneruje příkazem `.\render.ps1 -Model <název>` (STL a
náhled PNG); parametry jde přepsat přes `-Param 'název=hodnota'`.
`drill_jig.scad` potřebuje sdílenou knihovnu
[OpenscadPrintLib](https://github.com/sourekv/OpenscadPrintLib): naklonujte ji
vedle tohoto projektu a nadřazenou složku přidejte do `OPENSCADPATH`.
Renderovací skript pak zapíše verzi knihovny do
`<výstup>.library_version.txt`.

## License

CC BY-NC-SA 4.0 (Creative Commons Attribution-NonCommercial-ShareAlike), see
[LICENSE](LICENSE).

CC BY-NC-SA 4.0 (Creative Commons Uveďte původ-Neužívejte komerčně-Zachovejte
licenci), viz [LICENSE](LICENSE).

## AI Disclosure

Tento projekt vznikl s pomocí Claude Code (Anthropic).

This project was created with the help of Claude Code (Anthropic).
