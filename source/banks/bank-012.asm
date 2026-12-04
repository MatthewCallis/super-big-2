; Generated bank 012.

org $928000

; The full map DMA continues into the first $0100 bytes of the palette.
dataStruct MatchingBackground9MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6000, transfer_bytes = $0800 }

; Visible 32 by 28 BG1 map. The remaining DMA bytes belong to the palette.
MatchingBackground9Map:
  includeAsset("../assets/graphics/matching-background-9-map.json", "snes.tilemap.bg")

; CGRAM colors for this matching portrait. The game replaces colors $F0 through $FF for the cards.
MatchingBackground9Palette:
  includeAsset("../assets/graphics/matching-background-9-palette.json", "snes.palette.bgr555")

; DMA starts at VRAM word $3000, the card backgrounds’ tile $100.
dataStruct MatchingBackground9TilePacket: PpuTransferHeader, { mode = $00, vram_word_address = $3000, transfer_bytes = $6000 }

; 4bpp BG1 artwork beginning at tile $100.
MatchingBackground9Tiles:
  includeAsset("../assets/graphics/matching-background-9-tiles.json", "snes.tile.4bpp")
  fill $16F6 ; ROM $09690A
