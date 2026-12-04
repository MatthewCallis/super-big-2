; Generated bank 016.

org $968000
; Transfer packet selected by the title portrait animation schedule.
dataStruct TitlePortraitMapStep01Packet: PpuTransferHeader, { mode = $00, vram_word_address = $7120, transfer_bytes = $01C0 }
  includeAsset("../assets/graphics/title-portrait-map-step-01.json", "snes.tilemap.bg")
; Transfer packet selected by the title portrait animation schedule.
dataStruct TitlePortraitMapStep02Packet: PpuTransferHeader, { mode = $00, vram_word_address = $7120, transfer_bytes = $01C0 }
  includeAsset("../assets/graphics/title-portrait-map-step-02.json", "snes.tilemap.bg")
; Transfer packet selected by the title portrait animation schedule.
dataStruct TitlePortraitMapStep03Packet: PpuTransferHeader, { mode = $00, vram_word_address = $7120, transfer_bytes = $01C0 }
  includeAsset("../assets/graphics/title-portrait-map-step-03.json", "snes.tilemap.bg")
; Transfer packet selected by the title portrait animation schedule.
dataStruct TitlePortraitMapStep04Packet: PpuTransferHeader, { mode = $00, vram_word_address = $7120, transfer_bytes = $01C0 }
  includeAsset("../assets/graphics/title-portrait-map-step-04.json", "snes.tilemap.bg")
; Transfer packet selected by the title portrait animation schedule.
dataStruct TitlePortraitMapStep05Packet: PpuTransferHeader, { mode = $00, vram_word_address = $7120, transfer_bytes = $01C0 }
  includeAsset("../assets/graphics/title-portrait-map-step-05.json", "snes.tilemap.bg")
; Mode-0 transfer header for the title BG2 map.
dataStruct TitleBg2MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $7000, transfer_bytes = $0800 }

; The first 30 BG2 rows are portrait tiles. The $0800-byte upload also reads $80 bytes from
; TitlePressStartMapPacket into the two off-screen rows.
TitlePortraitMap:
  includeAsset("../assets/graphics/title-portrait-map.json", "snes.tilemap.bg")

; The flashing prompt writes two rows beginning at VRAM word address $6300.
dataStruct TitlePressStartMapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6300, transfer_bytes = $0080 }
TitlePressStartMap:
  includeAsset("../assets/graphics/title-press-start-map.json", "snes.tilemap.bg")

; The off phase writes blank tilemap words over the same two rows.
dataStruct TitlePressStartBlankPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6300, transfer_bytes = $0080 }
  fill $0080

; Full 256-color BGR555 palette uploaded to CGRAM with the title portrait.
TitlePalette:
  includeAsset("../assets/graphics/title-palette.json", "snes.palette.bgr555")
; Mode-0 transfer header for the title portrait character data.
dataStruct TitlePortraitTilesPacket: PpuTransferHeader, { mode = $00, vram_word_address = $2000, transfer_bytes = $4000 }

; Title portrait 4bpp character data. The initial upload writes 512 tiles from this ROM range to
; VRAM byte $4000.
TitlePortraitTiles:
  includeAsset("../assets/graphics/title-portrait-tiles.json", "snes.tile.4bpp")
  fill $2C93 ; ROM $0B536D
