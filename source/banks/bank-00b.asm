; Generated bank 00B.

org $8B8000

; The full map DMA continues into the first $0100 bytes of the palette.
dataStruct MatchingBackground2MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6000, transfer_bytes = $0800 }

; Visible 32 by 28 BG1 map. The remaining DMA bytes belong to the palette.
MatchingBackground2Map:
  includeAsset("../assets/graphics/matching-background-2-map.json", "snes.tilemap.bg")

; CGRAM palette for matching background 2. The game replaces colors $F0 through $FF for the cards.
MatchingBackground2Palette:
  includeAsset("../assets/graphics/matching-background-2-palette.json", "snes.palette.bgr555")

; DMA starts at VRAM word $3000, the card backgrounds’ tile $100.
dataStruct MatchingBackground2TilePacket: PpuTransferHeader, { mode = $00, vram_word_address = $3000, transfer_bytes = $6000 }

; 4bpp BG1 tiles starting at tile $100.
MatchingBackground2Tiles:
  includeAsset("../assets/graphics/matching-background-2-tiles.json", "snes.tile.4bpp")
  fill $16F6 ; ROM $05E90A
