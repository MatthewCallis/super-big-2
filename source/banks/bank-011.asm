; Generated bank 011.

org $918000

; The full map DMA continues into the first $0100 bytes of the palette.
dataStruct MatchingBackground8MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6000, transfer_bytes = $0800 }

; Visible 32 by 28 BG1 map. The remaining DMA bytes belong to the palette.
MatchingBackground8Map:
  includeAsset("../assets/graphics/matching-background-8-map.json", "snes.tilemap.bg")

; CGRAM colors for this matching portrait. The game replaces colors $F0 through $FF for the cards.
MatchingBackground8Palette:
  includeAsset("../assets/graphics/matching-background-8-palette.json", "snes.palette.bgr555")

; DMA starts at VRAM word $3000, the card backgrounds’ tile $100.
dataStruct MatchingBackground8TilePacket: PpuTransferHeader, { mode = $00, vram_word_address = $3000, transfer_bytes = $6000 }

; 4bpp BG1 artwork beginning at tile $100.
MatchingBackground8Tiles:
  includeAsset("../assets/graphics/matching-background-8-tiles.json", "snes.tile.4bpp")
  fill $16F6 ; ROM $08E90A
