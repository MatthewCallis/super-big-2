; Generated bank 004.

org $848000

; 128 stored BGR555 color words. The palette upload also reads the start of the following map
; packet.
GameOverCgramPalette:
  includeAsset("../assets/graphics/game-over-palette.json", "snes.palette.bgr555")

; Mode 0 transfer header for VRAM byte $E000.
dataStruct GameOverBg2MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $7000, transfer_bytes = $0800 }

; Mode 0 packet for VRAM byte $E000, $0800 output bytes. The following pointer owns the bytes shared
; by both reads.
GameOverBg2Map:
  includeAsset("../assets/graphics/game-over-bg2-map.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C000.
dataStruct GameOverBg1MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6000, transfer_bytes = $0800 }

; Mode 0 packet for VRAM byte $C000, $0800 output bytes. The following pointer owns the bytes shared
; by both reads.
GameOverBg1Map:
  includeAsset("../assets/graphics/game-over-bg1-map.json", "snes.tilemap.bg")

; Mode 1 packet for VRAM byte $4000, $6000 output bytes.
GameOverMainTiles:
  includeAsset("../assets/graphics/game-over-main-tiles.json", "uttori.data.raw")

; Mode 1 packet for VRAM byte $4000, $2400 output bytes.
GameOverAnimation01:
  includeAsset("../assets/graphics/game-over-animation-01.json", "uttori.data.raw")

; Mode 1 packet for VRAM byte $4000, $2400 output bytes.
GameOverAnimation02:
  includeAsset("../assets/graphics/game-over-animation-02.json", "uttori.data.raw")

; Mode 1 packet for VRAM byte $4000, $2400 output bytes.
GameOverAnimation03:
  includeAsset("../assets/graphics/game-over-animation-03.json", "uttori.data.raw")

; Mode 1 packet for VRAM byte $3800, $0800 output bytes.
UnindexedCardTableObjPacket:
  includeAsset("../assets/graphics/unindexed-card-table-obj.json", "uttori.data.raw")

; Mode 1 packet for VRAM byte $3800, $0800 output bytes.
CardTableObjVariant0Rle:
  includeAsset("../assets/graphics/card-table-obj-variant-0.json", "uttori.data.raw")

; Mode 1 packet for VRAM byte $3800, $0800 output bytes.
CardTableObjVariant1Rle:
  includeAsset("../assets/graphics/card-table-obj-variant-1.json", "uttori.data.raw")

; Mode 1 packet for VRAM byte $3800, $0800 output bytes.
CardTableObjVariant2Rle:
  includeAsset("../assets/graphics/card-table-obj-variant-2.json", "uttori.data.raw")
  fill $003C ; ROM $027FC4
