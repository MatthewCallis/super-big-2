; Generated bank 006.

org $868000

; Mode 3 packet for VRAM byte $E000, $0800 output bytes.
MagicMenuBg2Map:
  includeAsset("../assets/graphics/magic-menu-bg2-map.json", "uttori.data.raw")

; Mode 0 transfer header for VRAM byte $C000.
dataStruct MagicMenuBg1MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6000, transfer_bytes = $1000 }

; Mode 0 packet for VRAM byte $C000, $1000 output bytes.
MagicMenuBg1Map:
  includeAsset("../assets/graphics/magic-menu-bg1-map.json", "snes.tilemap.bg")

; Headerless BG map words for VRAM byte $CB46.
MagicMenuRevealPatch1:
  includeAsset("../assets/graphics/magic-menu-reveal-1.json", "snes.tilemap.bg")

; Headerless BG map words for VRAM byte $CB46.
MagicMenuRevealPatch2:
  includeAsset("../assets/graphics/magic-menu-reveal-2.json", "snes.tilemap.bg")

; Headerless BG map words for VRAM byte $CB46.
MagicMenuRevealPatch3:
  includeAsset("../assets/graphics/magic-menu-reveal-3.json", "snes.tilemap.bg")

; Headerless 12 by 7 BG map fragment with no identified reader.
UnindexedMagicMenuBorder:
  includeAsset("../assets/graphics/unindexed-magic-menu-border.json", "snes.tilemap.bg")

; 256 stored BGR555 color words.
MagicMenuPalette:
  includeAsset("../assets/graphics/magic-menu-palette.json", "snes.palette.bgr555")

; Mode 1 packet for VRAM byte $4000, $8000 output bytes.
MagicMenuTiles:
  includeAsset("../assets/graphics/magic-menu-tiles.json", "uttori.data.raw")
  fill $0760 ; ROM $0378A0
