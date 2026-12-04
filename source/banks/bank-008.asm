; Generated bank 008.

org $888000

; Mode 0 packet for VRAM byte $4000, $8000 output bytes. The following pointer owns the bytes shared
; by both reads.
IntroMainTiles:
  includeAsset("../assets/graphics/intro-main-tiles.json", "uttori.data.raw")
