# Graphics assets

The [animation gallery](animations/README.md) has native-resolution GIFs backed by ares replays and the cartridge's portrait animation tables.

The [text catalog](../../../research/text/README.md) links the menus, controller help, magic confirmation, title prompt, and copyright warning to their original artwork and English translations.

## Scene graphics

Hover over the scene declarations in banks `$04–$09` for their previews. The captured scenes show the [boot intro](previews/scene-intro.png), [game-over screen](previews/scene-game-over.png), [magic menu](previews/scene-magic.png), [rules menu](previews/scene-rules.png), and [opponent selection](previews/scene-opponents.png). The [scene bank map](../../../research/branch-audit/scene-banks.md) links each packet to its pointer and transfer evidence.

## Matching backgrounds

Hover over any graphics `includeAsset` in the bank source to see its image. Each matching background combines the native BG1 map, 4bpp tiles and BGR555 palette into a 256 × 224 preview. The game draws the cards, cursor and attempt counter over that layer. [Capture and ROM evidence](../../../research/victory/matching-backgrounds.md)

| Portrait | Bank source | Image |
| --- | --- | --- |
| 1 | [Bank 00A](../../banks/bank-00a.asm) | ![Matching board 1 background](previews/matching-background-1.png) |
| 2 | [Bank 00B](../../banks/bank-00b.asm) | ![Matching board 2 background](previews/matching-background-2.png) |
| 3 | [Bank 00C](../../banks/bank-00c.asm) | ![Matching board 3 background](previews/matching-background-3.png) |
| 4 | [Bank 00D](../../banks/bank-00d.asm) | ![Matching portrait 4 background](previews/matching-background-4.png) |
| 5 | [Bank 00E](../../banks/bank-00e.asm) | ![Matching portrait 5 background](previews/matching-background-5.png) |
| 6 | [Bank 00F](../../banks/bank-00f.asm) | ![Matching portrait 6 background](previews/matching-background-6.png) |
| 7 | [Bank 010](../../banks/bank-010.asm) | ![Matching portrait 7 background](previews/matching-background-7.png) |
| 8 | [Bank 011](../../banks/bank-011.asm) | ![Matching portrait 8 background](previews/matching-background-8.png) |
| 9 | [Bank 012](../../banks/bank-012.asm) | ![Matching portrait 9 background](previews/matching-background-9.png) |
| 10 | [Bank 013](../../banks/bank-013.asm) | ![Matching portrait 10 background](previews/matching-background-10.png) |
| 11 | [Bank 014](../../banks/bank-014.asm) | ![Matching portrait 11 background](previews/matching-background-11.png) |
| 12 | [Bank 015](../../banks/bank-015.asm) | ![Matching portrait 12 background](previews/matching-background-12.png) |

## Title and card table

| Asset | Bank source | Preview |
| --- | --- | --- |
| Card-face tiles | [Bank 001](../../banks/bank-001.asm) | [Color atlas and played cards](previews/card-face-tiles.png) |
| Card-table UI tiles | [Bank 001](../../banks/bank-001.asm) | [Magic prompt and table trim atlas](previews/card-table-ui-tiles.png) |
| Card-table BG1 base map | [Bank 001](../../banks/bank-001.asm) | [Seat portrait layout](previews/card-table-base-bg1-map.png) |
| Card-table BG2 backdrops and tile overlays | [Bank 001](../../banks/bank-001.asm) | [Backdrop example](previews/card-table-backdrop-00.png) · [Tile sheet example](previews/card-table-overlay-00.png) |
| Card-table palettes | [Bank 001](../../banks/bank-001.asm) | [Base CGRAM colors](previews/card-table-base-palette.png) · [Eight table variants](previews/card-table-variant-palettes.png) |
| Card-table object tiles | [Bank 002](../../banks/bank-002.asm) | [OBJ atlas](previews/card-table-obj-tiles.png) · [Decoded variant 6](previews/card-table-obj-variant-6.png) |
| Title portrait map | [Bank 016](../../banks/bank-016.asm) | [Captured BG2 reconstruction](previews/title-portrait-map.png) |
| Title portrait map steps | [Bank 016](../../banks/bank-016.asm) | [Composited portrait frame](previews/title-portrait-map-step-05.png) |
| Title palette | [Bank 016](../../banks/bank-016.asm) | [BGR555 swatches](previews/title-palette.png) |
| Title portrait tiles | [Bank 016](../../banks/bank-016.asm) | [Tile sheet](previews/title-portrait-tiles.png) |

The native JSON files store the image path in `previewImage`, relative to the asset. The full atlas includes native tile IDs for cross-reference. Card-face colors come from BG1 map attributes and the captured CGRAM palette. The interface groups use the magic-prompt and hand-end save states, and the OBJ atlas uses OAM palette assignments. Unplaced tiles are shown with the palette identified on the sheet. The title tile sheet shows grayscale indexes. [Graphics evidence](../../../research/branch-audit/graphics-bank-mapping.json)

All seven BG2 variants have separate map and tile-sheet hovers using their stored table palettes. The compressed assets keep their original byte streams. [Bank $01 transfer evidence](../../../research/branch-audit/bank-001-transfers.md)

## Opponent portrait palettes

Hover over the palette declarations in [bank 017](../../banks/bank-017.asm) for swatches of portraits 1–12. The [transfer evidence](../../../research/branch-audit/opponent-palettes.json) connects the earlier recorded palettes to their CGRAM uploads. The frame pointers select 50 unique packets in the [bank 018](../../banks/bank-018.asm), [bank 019](../../banks/bank-019.asm), and [bank 01B](../../banks/bank-01b.asm) sources. Each frame has a six-column image hover using the portrait's palette. [Frame and palette index](../../../research/branch-audit/graphics-bank-mapping.json)

Bank `$17` also contains two stored player portraits beyond the indexed frames. Banks `$17–$1A` link duplicate byte slices to their original frame assets. [Player portrait example](previews/unindexed-player-frame-01.png) · [Portrait byte ranges](../../../research/branch-audit/bank-002-and-portrait-transfers.md#banks-171b)
