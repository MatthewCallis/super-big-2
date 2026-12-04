; Generated bank 009.

org $898000

; 256 stored BGR555 color words.
OpponentBasePalette:
  includeAsset("../assets/graphics/opponent-base-palette.json", "snes.palette.bgr555")

; 256 stored BGR555 color words.
OpponentAlternatePalette:
  includeAsset("../assets/graphics/opponent-alternate-palette.json", "snes.palette.bgr555")

; Mode 0 transfer header for VRAM byte $A000.
dataStruct MenuSharedTilesPacket: PpuTransferHeader, { mode = $00, vram_word_address = $5000, transfer_bytes = $2000 }

; Mode 0 packet for VRAM byte $A000, $2000 output bytes. The following pointer owns the bytes shared
; by both reads.
MenuSharedTiles:
  includeAsset("../assets/graphics/menu-shared-tiles.json", "snes.tile.4bpp")

; Mode 0 transfer header for VRAM byte $C000.
dataStruct OpponentPromptBg1MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6000, transfer_bytes = $0800 }

; Mode 0 packet for VRAM byte $C000, $0800 output bytes.
OpponentPromptBg1Map:
  includeAsset("../assets/graphics/opponent-prompt-bg1-map.json", "snes.tilemap.bg")

; Bytes read by the shared menu tile DMA after the overlapping opponent map.
MenuSharedTransferSuffix:
  includeAsset("../assets/graphics/menu-shared-transfer-suffix.json", "uttori.data.raw")

; Mode 2 packet for VRAM byte $E000, $0800 output bytes.
OpponentBlankBg2Map:
  includeAsset("../assets/graphics/opponent-blank-bg2-map.json", "uttori.data.raw")

; Mode 0 transfer header for VRAM byte $E000.
dataStruct MenuSharedBg2MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $7000, transfer_bytes = $0800 }

; Mode 0 packet for VRAM byte $E000, $0800 output bytes.
MenuSharedBg2Map:
  includeAsset("../assets/graphics/menu-shared-bg2-map.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C000.
dataStruct OpponentSelectionBg1MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6000, transfer_bytes = $0800 }

; Mode 0 packet for VRAM byte $C000, $0800 output bytes.
OpponentSelectionBg1Map:
  includeAsset("../assets/graphics/opponent-selection-bg1-map.json", "snes.tilemap.bg")
  fill $0080 ; ROM $04B365

; Mode 0 transfer header for VRAM byte $C000.
dataStruct RulesBg1MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6000, transfer_bytes = $0800 }

; Mode 0 packet for VRAM byte $C000, $0800 output bytes.
RulesBg1Map:
  includeAsset("../assets/graphics/rules-bg1-map.json", "snes.tilemap.bg")

; Mode 2 packet for VRAM byte $E000, $0800 output bytes.
RulesBlankBg2Map:
  includeAsset("../assets/graphics/rules-blank-bg2-map.json", "uttori.data.raw")

; Mode 0 transfer header for VRAM byte $C180.
dataStruct RulesOption00MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $60C0, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C180, $0080 output bytes.
RulesOption00Map:
  includeAsset("../assets/graphics/rules-option-00.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C180.
dataStruct RulesOption01MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $60C0, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C180, $0080 output bytes.
RulesOption01Map:
  includeAsset("../assets/graphics/rules-option-01.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C240.
dataStruct RulesOption02MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6120, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C240, $0080 output bytes.
RulesOption02Map:
  includeAsset("../assets/graphics/rules-option-02.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C240.
dataStruct RulesOption03MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6120, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C240, $0080 output bytes.
RulesOption03Map:
  includeAsset("../assets/graphics/rules-option-03.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C300.
dataStruct RulesOption04MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6180, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C300, $0080 output bytes.
RulesOption04Map:
  includeAsset("../assets/graphics/rules-option-04.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C300.
dataStruct UnindexedRulesMapPacketPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6180, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C300, $0080 output bytes.
UnindexedRulesMapPacket:
  includeAsset("../assets/graphics/unindexed-rules-map.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C3C0.
dataStruct RulesOption06MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $61E0, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C3C0, $0080 output bytes.
RulesOption06Map:
  includeAsset("../assets/graphics/rules-option-06.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C3C0.
dataStruct RulesOption07MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $61E0, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C3C0, $0080 output bytes.
RulesOption07Map:
  includeAsset("../assets/graphics/rules-option-07.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C480.
dataStruct RulesOption08MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6240, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C480, $0080 output bytes.
RulesOption08Map:
  includeAsset("../assets/graphics/rules-option-08.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C480.
dataStruct RulesOption09MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6240, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C480, $0080 output bytes.
RulesOption09Map:
  includeAsset("../assets/graphics/rules-option-09.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C600.
dataStruct RulesOption12MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6300, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C600, $0080 output bytes.
RulesOption12Map:
  includeAsset("../assets/graphics/rules-option-12.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C600.
dataStruct RulesOption13MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6300, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C600, $0080 output bytes.
RulesOption13Map:
  includeAsset("../assets/graphics/rules-option-13.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C540.
dataStruct RulesOption10MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $62A0, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C540, $0080 output bytes.
RulesOption10Map:
  includeAsset("../assets/graphics/rules-option-10.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C540.
dataStruct RulesOption11MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $62A0, transfer_bytes = $0080 }

; Mode 0 packet for VRAM byte $C540, $0080 output bytes.
RulesOption11Map:
  includeAsset("../assets/graphics/rules-option-11.json", "snes.tilemap.bg")

; 256 stored BGR555 color words.
RulesPalette:
  includeAsset("../assets/graphics/rules-palette.json", "snes.palette.bgr555")

; Mode 0 transfer header for VRAM byte $4000.
dataStruct RulesForegroundTilesPacket: PpuTransferHeader, { mode = $00, vram_word_address = $2000, transfer_bytes = $2000 }

; Mode 0 packet for VRAM byte $4000, $2000 output bytes.
RulesForegroundTiles:
  includeAsset("../assets/graphics/rules-foreground-tiles.json", "snes.tile.4bpp")
  fill $0ABA ; ROM $04E546
  fill $1000 ; ROM $04F000
