; Generated bank 007.

org $878000

; 256 stored BGR555 color words.
IntroPalette:
  includeAsset("../assets/graphics/intro-palette.json", "snes.palette.bgr555")

; Mode 3 packet for VRAM byte $C144, $0400 output bytes.
IntroCardMap08:
  includeAsset("../assets/graphics/intro-card-map-08.json", "uttori.data.raw")

; Mode 3 packet for VRAM byte $C144, $0400 output bytes.
IntroCardMap01:
  includeAsset("../assets/graphics/intro-card-map-01.json", "uttori.data.raw")

; Mode 3 packet for VRAM byte $C144, $0400 output bytes.
IntroCardMap02:
  includeAsset("../assets/graphics/intro-card-map-02.json", "uttori.data.raw")

; Mode 3 packet for VRAM byte $C144, $0400 output bytes.
IntroCardMap03:
  includeAsset("../assets/graphics/intro-card-map-03.json", "uttori.data.raw")

; Mode 3 packet for VRAM byte $C144, $0400 output bytes.
IntroCardMap04:
  includeAsset("../assets/graphics/intro-card-map-04.json", "uttori.data.raw")

; Mode 3 packet for VRAM byte $C144, $0400 output bytes.
IntroCardMap05:
  includeAsset("../assets/graphics/intro-card-map-05.json", "uttori.data.raw")

; Mode 3 packet for VRAM byte $C144, $0400 output bytes.
IntroCardMap06:
  includeAsset("../assets/graphics/intro-card-map-06.json", "uttori.data.raw")

; Mode 3 packet for VRAM byte $C144, $0400 output bytes.
IntroCardMap07:
  includeAsset("../assets/graphics/intro-card-map-07.json", "uttori.data.raw")

; Mode 0 transfer header for VRAM byte $E000.
dataStruct IntroBg2MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $7000, transfer_bytes = $0800 }

; Mode 0 packet for VRAM byte $E000, $0800 output bytes.
IntroBg2Map:
  includeAsset("../assets/graphics/intro-bg2-map.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C000.
dataStruct IntroBg1MapPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6000, transfer_bytes = $0800 }

; Mode 0 packet for VRAM byte $C000, $0800 output bytes. The following pointer owns the bytes shared
; by both reads.
IntroBg1Map:
  includeAsset("../assets/graphics/intro-bg1-map.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $C300.
dataStruct IntroBg1OverlayPacket: PpuTransferHeader, { mode = $00, vram_word_address = $6180, transfer_bytes = $0280 }

; Mode 0 packet for VRAM byte $C300, $0280 output bytes.
IntroBg1Overlay:
  includeAsset("../assets/graphics/intro-bg1-overlay.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $E300.
dataStruct IntroBg2OverlayPacket: PpuTransferHeader, { mode = $00, vram_word_address = $7180, transfer_bytes = $0180 }

; Mode 0 packet for VRAM byte $E300, $0180 output bytes.
IntroBg2Overlay:
  includeAsset("../assets/graphics/intro-bg2-overlay.json", "snes.tilemap.bg")

; Mode 0 transfer header for VRAM byte $A000.
dataStruct IntroExtraTilesAPacket: PpuTransferHeader, { mode = $00, vram_word_address = $5000, transfer_bytes = $1000 }

; Mode 0 packet for VRAM byte $A000, $1000 output bytes.
IntroExtraTilesA:
  includeAsset("../assets/graphics/intro-extra-tiles-a.json", "snes.tile.4bpp")

; Mode 0 transfer header for VRAM byte $B000.
dataStruct IntroExtraTilesBPacket: PpuTransferHeader, { mode = $00, vram_word_address = $5800, transfer_bytes = $1000 }

; Mode 0 packet for VRAM byte $B000, $1000 output bytes.
IntroExtraTilesB:
  includeAsset("../assets/graphics/intro-extra-tiles-b.json", "snes.tile.4bpp")
  fill $02E8 ; ROM $03BD18
  fill $1000 ; ROM $03C000
  fill $1000 ; ROM $03D000
  fill $1000 ; ROM $03E000
  fill $1000 ; ROM $03F000
