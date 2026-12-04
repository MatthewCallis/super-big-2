; Generated bank 001.

org $818000
; Shared graphics, tilemaps and base palette for the card table.
CardTableScenePointers:
  dd (CardFaceTileTransfer & $7FFFFF) | $01000000, (CardTableObjBaseTransfer & $7FFFFF) | $02000000, (CardTableBlankBg2Transfer & $7FFFFF) | $01000000
  dd (CardTableBaseBg1Transfer & $7FFFFF) | $01000000, (CardTableBasePalette & $7FFFFF) | $01000000, (CardTableUiTileTransfer & $7FFFFF) | $01000000
  dd (ScorePanelMap & $7FFFFF) | $01000000, (ControllerHelpMap & $7FFFFF) | $01000000

; Four pointers to the game-over tiles, maps, and palette.
GameOverScenePointers:
  dd (GameOverMainTiles & $7FFFFF) | $04000000, (GameOverBg1MapPacket & $7FFFFF) | $04000000, (GameOverBg2MapPacket & $7FFFFF) | $04000000
  dd (GameOverCgramPalette & $7FFFFF) | $04000000
  fill $0010

; Eight mode-1 animation packets sent to VRAM in two DMA transfers apiece.
GameOverAnimationPointers:
  dd GameOverAnimation01 & $7FFFFF, GameOverAnimation02 & $7FFFFF, GameOverAnimation03 & $7FFFFF
  dd GameOverAnimation04 & $7FFFFF, GameOverAnimation05 & $7FFFFF, GameOverAnimation06 & $7FFFFF
  dd GameOverAnimation07 & $7FFFFF, GameOverAnimation08 & $7FFFFF

; Magic menu graphics and three headerless map updates.
MagicMenuScenePointers:
  dd (MagicMenuTiles & $7FFFFF) | $06000000, (MagicMenuBg1MapPacket & $7FFFFF) | $06000000, (MagicMenuBg2Map & $7FFFFF) | $06000000
  dd (MagicMenuPalette & $7FFFFF) | $06000000, (MagicMenuRevealPatch1 & $7FFFFF) | $06000000, (MagicMenuRevealPatch2 & $7FFFFF) | $06000000
  dd (MagicMenuRevealPatch3 & $7FFFFF) | $06000000
  fill $0004

; Boot-intro graphics and card overlay packets.
BootIntroScenePointers:
  dd (IntroMainTiles & $7FFFFF) | $08000000, (IntroBg1MapPacket & $7FFFFF) | $07000000, (IntroBg2MapPacket & $7FFFFF) | $07000000
  dd (IntroPalette & $7FFFFF) | $07000000, (IntroExtraTilesAPacket & $7FFFFF) | $07000000, (IntroExtraTilesBPacket & $7FFFFF) | $07000000
  dd (IntroBg1OverlayPacket & $7FFFFF) | $07000000, (IntroBg2OverlayPacket & $7FFFFF) | $07000000, (IntroCardMap01 & $7FFFFF) | $07000000
  dd (IntroCardMap02 & $7FFFFF) | $07000000, (IntroCardMap03 & $7FFFFF) | $07000000, (IntroCardMap04 & $7FFFFF) | $07000000
  dd (IntroCardMap05 & $7FFFFF) | $07000000, (IntroCardMap06 & $7FFFFF) | $07000000, (IntroCardMap07 & $7FFFFF) | $07000000
  dd (IntroCardMap08 & $7FFFFF) | $07000000
; BG2 transfer packets indexed by table variant. Later variants share artwork.
CardTableBackdropPointers:
  dd (CardTableBackdrop00Packet & $7FFFFF) | $01000000, (CardTableBackdrop01Packet & $7FFFFF) | $01000000, (CardTableBackdrop02Packet & $7FFFFF) | $01000000
  dd (CardTableBackdrop03Packet & $7FFFFF) | $01000000, (CardTableBackdrop04Packet & $7FFFFF) | $01000000, (CardTableBackdrop05Packet & $7FFFFF) | $01000000
  dd (CardTableBackdrop06Packet & $7FFFFF) | $01000000, (CardTableBackdrop06Packet & $7FFFFF) | $01000000, (CardTableBackdrop05Packet & $7FFFFF) | $01000000
  dd (CardTableBackdrop06Packet & $7FFFFF) | $01000000
  fill $0018
; Auxiliary transfer packets indexed by table variant.
CardTableOverlayPointers:
  dd (CardTableOverlay00Packet & $7FFFFF) | $01000000, (CardTableOverlay01Packet & $7FFFFF) | $01000000, (CardTableOverlay02Packet & $7FFFFF) | $01000000
  dd (CardTableOverlay03Packet & $7FFFFF) | $01000000, (CardTableOverlay04Packet & $7FFFFF) | $01000000, (CardTableOverlay05Packet & $7FFFFF) | $01000000
  dd (CardTableOverlay06Packet & $7FFFFF) | $01000000, (CardTableOverlay06Packet & $7FFFFF) | $01000000, (CardTableOverlay05Packet & $7FFFFF) | $01000000
  dd (CardTableOverlay06Packet & $7FFFFF) | $01000000
  fill $0018
; Pointers to the 16-color table palettes. The final slots reuse existing colors.
CardTablePalettePointers:
  dd (CardTableVariantPalettes & $7FFFFF) | $01000000, CardTableVariantPalette02 | $01010000, CardTableVariantPalette03 | $01010000
  dd CardTableVariantPalette04 | $01010000, CardTableVariantPalette05 | $01010000, CardTableVariantPalette06 | $01010000
  dd CardTableVariantPalette07 | $01010000, CardTableVariantPalette08 | $01010000, CardTableVariantPalette06 | $01010000
  dd CardTableVariantPalette07 | $01010000
  fill $0018

; OBJ pattern transfers indexed by table variant. Bank bytes differ across the assets.
CardTableObjVariantPointers:
  dd (CardTableObjVariant0Rle & $7FFFFF) | $04000000, (CardTableObjVariant1Rle & $7FFFFF) | $04000000, (CardTableObjVariant2Rle & $7FFFFF) | $04000000
  dd (CardTableObjVariant03Packet & $7FFFFF) | $02000000, (CardTableObjVariant04Packet & $7FFFFF) | $02000000, (CardTableObjVariant05Packet & $7FFFFF) | $02000000
  ; Slot 8 points nine bytes into variant 7, where $FF causes the loader to skip the upload.
  dd (CardTableObjVariant6Rle & $7FFFFF) | $02000000, (CardTableObjVariant07Packet & $7FFFFF) | $02000000
  dd ((CardTableObjVariant07Packet + $0009) & $7FFFFF) | $02000000
  dd (CardTableObjVariant09Packet & $7FFFFF) | $02000000
  fill $0018

; Opponent-menu artwork and graphics shared with the rules menu.
OpponentMenuScenePointers:
  dd (OpponentPromptBg1MapPacket & $7FFFFF) | $09000000, (OpponentBlankBg2Map & $7FFFFF) | $09000000, (OpponentAlternatePalette & $7FFFFF) | $09000000
  dd (OpponentSelectionBg1MapPacket & $7FFFFF) | $09000000, (MenuSharedTilesPacket & $7FFFFF) | $09000000, (MenuSharedBg2MapPacket & $7FFFFF) | $09000000
  dd (OpponentBasePalette & $7FFFFF) | $09000000
  fill $0004

; Each entry stores a 16-bit address and two identical bank bytes.
; The map loader reads the address here and the bank from the tile table.
MatchingPortraitMapPointers:
  dd (MatchingBackground1MapPacket & $7FFFFF) | $0A000000, (MatchingBackground2MapPacket & $7FFFFF) | $0B000000, (MatchingBackground3MapPacket & $7FFFFF) | $0C000000
  dd (MatchingBackground4MapPacket & $7FFFFF) | $0D000000, (MatchingBackground5MapPacket & $7FFFFF) | $0E000000, (MatchingBackground6MapPacket & $7FFFFF) | $0F000000
  dd (MatchingBackground7MapPacket & $7FFFFF) | $10000000, (MatchingBackground8MapPacket & $7FFFFF) | $11000000, (MatchingBackground9MapPacket & $7FFFFF) | $12000000
  dd (MatchingBackground10MapPacket & $7FFFFF) | $13000000, (MatchingBackground11MapPacket & $7FFFFF) | $14000000, (MatchingBackground12MapPacket & $7FFFFF) | $15000000
  fill $0010

; Twelve four-byte pointers to the matching portrait CGRAM blocks.
MatchingPortraitPalettePointers:
  dd (MatchingBackground1Palette & $7FFFFF) | $0A000000, (MatchingBackground2Palette & $7FFFFF) | $0B000000, (MatchingBackground3Palette & $7FFFFF) | $0C000000
  dd (MatchingBackground4Palette & $7FFFFF) | $0D000000, (MatchingBackground5Palette & $7FFFFF) | $0E000000, (MatchingBackground6Palette & $7FFFFF) | $0F000000
  dd (MatchingBackground7Palette & $7FFFFF) | $10000000, (MatchingBackground8Palette & $7FFFFF) | $11000000, (MatchingBackground9Palette & $7FFFFF) | $12000000
  dd (MatchingBackground10Palette & $7FFFFF) | $13000000, (MatchingBackground11Palette & $7FFFFF) | $14000000, (MatchingBackground12Palette & $7FFFFF) | $15000000
  fill $0010

; Twelve four-byte tile packet pointers. Both packet loaders read the bank at entry offset 2.
MatchingPortraitTilePointers:
  dd (MatchingBackground1TilePacket & $7FFFFF) | $0A000000, (MatchingBackground2TilePacket & $7FFFFF) | $0B000000, (MatchingBackground3TilePacket & $7FFFFF) | $0C000000
  dd (MatchingBackground4TilePacket & $7FFFFF) | $0D000000, (MatchingBackground5TilePacket & $7FFFFF) | $0E000000, (MatchingBackground6TilePacket & $7FFFFF) | $0F000000
  dd (MatchingBackground7TilePacket & $7FFFFF) | $10000000, (MatchingBackground8TilePacket & $7FFFFF) | $11000000, (MatchingBackground9TilePacket & $7FFFFF) | $12000000
  dd (MatchingBackground10TilePacket & $7FFFFF) | $13000000, (MatchingBackground11TilePacket & $7FFFFF) | $14000000, (MatchingBackground12TilePacket & $7FFFFF) | $15000000
  fill $0010
; Title base graphics followed by the five portrait map steps.
TitleScenePointers:
  dd (TitlePortraitTilesPacket & $7FFFFF) | $16000000, (TitleBg2MapPacket & $7FFFFF) | $16000000, (TitlePalette & $7FFFFF) | $16000000
  dd (TitlePortraitMapStep01Packet & $7FFFFF) | $16000000, (TitlePortraitMapStep02Packet & $7FFFFF) | $16000000, (TitlePortraitMapStep03Packet & $7FFFFF) | $16000000
  dd (TitlePortraitMapStep04Packet & $7FFFFF) | $16000000, (TitlePortraitMapStep05Packet & $7FFFFF) | $16000000
; Show and blank transfer packets for the blinking Start prompt.
TitlePressStartPointers:
  dd (TitlePressStartMapPacket & $7FFFFF) | $16000000, (TitlePressStartBlankPacket & $7FFFFF) | $16000000
  fill $0018

; Rules graphics, map packets, and CGRAM palette.
RulesMenuScenePointers:
  dd (RulesForegroundTilesPacket & $7FFFFF) | $09000000, (CardTableObjBaseTransfer & $7FFFFF) | $02000000, (RulesBg1MapPacket & $7FFFFF) | $09000000
  dd (RulesBlankBg2Map & $7FFFFF) | $09000000, (RulesPalette & $7FFFFF) | $09000000
  fill $000C

; Two map slots per row. The row 2 states share a packet.
RulesOptionMapPointers:
  dd (RulesOption00MapPacket & $7FFFFF) | $09000000, (RulesOption01MapPacket & $7FFFFF) | $09000000, (RulesOption02MapPacket & $7FFFFF) | $09000000
  dd (RulesOption03MapPacket & $7FFFFF) | $09000000, (RulesOption04MapPacket & $7FFFFF) | $09000000, (RulesOption04MapPacket & $7FFFFF) | $09000000
  dd (RulesOption06MapPacket & $7FFFFF) | $09000000, (RulesOption07MapPacket & $7FFFFF) | $09000000, (RulesOption08MapPacket & $7FFFFF) | $09000000
  dd (RulesOption09MapPacket & $7FFFFF) | $09000000, (RulesOption10MapPacket & $7FFFFF) | $09000000, (RulesOption11MapPacket & $7FFFFF) | $09000000
  dd (RulesOption12MapPacket & $7FFFFF) | $09000000, (RulesOption13MapPacket & $7FFFFF) | $09000000
  fill $0008

; Three transfer pointers for No, Yes and clearing the magic prompt.
MagicPromptMapPointers:
  dd (MagicPromptNoMapPacket & $7FFFFF) | $01000000, (MagicPromptYesMapPacket & $7FFFFF) | $01000000, (MagicPromptClearMapPacket & $7FFFFF) | $01000000
  fill $01B4

; Initial CGRAM image. Stage the current table and opponent colors over this block before uploading.
CardTableBasePalette:
  includeAsset("../assets/graphics/card-table-base-palette.json", "snes.palette.bgr555")
; Mode-0 upload descriptor for the card face tiles.
dataStruct CardFaceTileTransfer: PpuTransferHeader, { mode = $00, vram_word_address = $2000, transfer_bytes = $2000 }

; Shared 4bpp rank, suit, and face tiles at VRAM byte $4000. The DMA continues $0100 bytes into the
; following block.
CardFaceTiles:
  includeAsset("../assets/graphics/card-face-tiles.json", "snes.tile.4bpp")
; Mode-0 upload descriptor for the table UI tiles.
dataStruct CardTableUiTileTransfer: PpuTransferHeader, { mode = $00, vram_word_address = $4000, transfer_bytes = $1800 }

; Card-table UI 4bpp tiles beginning at BG1 tile 512. The raw DMA reads $1800 bytes, including $0200
; bytes at and after the next map header.
CardTableUiTiles:
  includeAsset("../assets/graphics/card-table-ui-tiles.json", "snes.tile.4bpp")
; Mode-0 transfer to BG2 tilemap word $7000.
dataStruct CardTableBlankBg2Transfer: PpuTransferHeader, { mode = $00, vram_word_address = $7000, transfer_bytes = $0800 }
  fill $0800

; The score routine copies this border to WRAM before adding the digits.
ScorePanelMap:
  includeAsset("../assets/graphics/score-panel-map.json", "snes.tilemap.bg")

; Eight 32-tile rows for the Start-button controller-help panel.
ControllerHelpMap:
  includeAsset("../assets/graphics/controller-help-map.json", "snes.tilemap.bg")

; Transfer four 32-tile rows to VRAM word address $6180.
dataStruct MagicPromptNoMapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6180, transfer_bytes = $0100 }
MagicPromptNoMap:
  includeAsset("../assets/graphics/magic-prompt-no-map.json", "snes.tilemap.bg")

; The second packet changes the highlighted answer to Yes.
dataStruct MagicPromptYesMapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6180, transfer_bytes = $0100 }
MagicPromptYesMap:
  includeAsset("../assets/graphics/magic-prompt-yes-map.json", "snes.tilemap.bg")

; Mode-0 packet that clears the same four rows as the Yes and No packets.
dataStruct MagicPromptClearMapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6180, transfer_bytes = $0100 }
  fill $0100
; Base BG1 layout with the four seat portrait areas and table markings.
dataStruct CardTableBaseBg1Transfer: PpuTransferHeader, { mode = $00, vram_word_address = $6000, transfer_bytes = $0800 }
CardTableBaseBg1Map:
  includeAsset("../assets/graphics/card-table-base-bg1-map.json", "snes.tilemap.bg")
; BG2 tilemap with separate RLE lanes for tile IDs and attributes.
dataStruct CardTableBackdrop00Packet: PpuTransferHeader, { mode = $03, vram_word_address = $7000, transfer_bytes = $0800 }
  includeAsset("../assets/graphics/card-table-backdrop-00.json", "uttori.data.raw")
dataStruct CardTableBackdrop01Packet: PpuTransferHeader, { mode = $03, vram_word_address = $7000, transfer_bytes = $0800 }
  includeAsset("../assets/graphics/card-table-backdrop-01.json", "uttori.data.raw")
dataStruct CardTableBackdrop02Packet: PpuTransferHeader, { mode = $03, vram_word_address = $7000, transfer_bytes = $0800 }
  includeAsset("../assets/graphics/card-table-backdrop-02.json", "uttori.data.raw")
dataStruct CardTableBackdrop03Packet: PpuTransferHeader, { mode = $03, vram_word_address = $7000, transfer_bytes = $0800 }
  includeAsset("../assets/graphics/card-table-backdrop-03.json", "uttori.data.raw")
dataStruct CardTableBackdrop04Packet: PpuTransferHeader, { mode = $03, vram_word_address = $7000, transfer_bytes = $0800 }
  includeAsset("../assets/graphics/card-table-backdrop-04.json", "uttori.data.raw")
dataStruct CardTableBackdrop05Packet: PpuTransferHeader, { mode = $03, vram_word_address = $7000, transfer_bytes = $0800 }
  includeAsset("../assets/graphics/card-table-backdrop-05.json", "uttori.data.raw")
; The high lane writes one extra WRAM byte past the DMA extent.
dataStruct CardTableBackdrop06Packet: PpuTransferHeader, { mode = $03, vram_word_address = $7000, transfer_bytes = $0800 }
  includeAsset("../assets/graphics/card-table-backdrop-06.json", "uttori.data.raw")
; Byte-RLE tile patterns used by this variant’s BG2 map. The loader clears the unused tail.
dataStruct CardTableOverlay00Packet: PpuTransferHeader, { mode = $01, vram_word_address = $2E60, transfer_bytes = $0320 }
  includeAsset("../assets/graphics/card-table-overlay-00.json", "uttori.data.raw")
dataStruct CardTableOverlay01Packet: PpuTransferHeader, { mode = $01, vram_word_address = $2E60, transfer_bytes = $0320 }
  includeAsset("../assets/graphics/card-table-overlay-01.json", "uttori.data.raw")
dataStruct CardTableOverlay02Packet: PpuTransferHeader, { mode = $01, vram_word_address = $2E60, transfer_bytes = $0320 }
  includeAsset("../assets/graphics/card-table-overlay-02.json", "uttori.data.raw")
dataStruct CardTableOverlay03Packet: PpuTransferHeader, { mode = $01, vram_word_address = $2E60, transfer_bytes = $0320 }
  includeAsset("../assets/graphics/card-table-overlay-03.json", "uttori.data.raw")
dataStruct CardTableOverlay04Packet: PpuTransferHeader, { mode = $01, vram_word_address = $2E60, transfer_bytes = $0320 }
  includeAsset("../assets/graphics/card-table-overlay-04.json", "uttori.data.raw")
dataStruct CardTableOverlay05Packet: PpuTransferHeader, { mode = $01, vram_word_address = $2E60, transfer_bytes = $0320 }
  includeAsset("../assets/graphics/card-table-overlay-05.json", "uttori.data.raw")
dataStruct CardTableOverlay06Packet: PpuTransferHeader, { mode = $01, vram_word_address = $2E60, transfer_bytes = $0320 }
  includeAsset("../assets/graphics/card-table-overlay-06.json", "uttori.data.raw")

; Eight 16-color table palettes. The selected variant replaces BG and OBJ palette 7.
CardTableVariantPalettes:
CardTableVariantPalette02 = $FB70
CardTableVariantPalette03 = $FB90
CardTableVariantPalette04 = $FBB0
CardTableVariantPalette05 = $FBD0
CardTableVariantPalette06 = $FBF0
CardTableVariantPalette07 = $FC10
CardTableVariantPalette08 = $FC30
  includeAsset("../assets/graphics/card-table-variant-palettes.json", "snes.palette.bgr555")
  fill $03B0
