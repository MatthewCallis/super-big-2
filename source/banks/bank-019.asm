; Generated bank 019.

org $998000

dataStruct Opponent05Frame04Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent05Frame04Tiles:
  includeAsset("../assets/graphics/opponent-05-frame-04.json", "snes.tile.4bpp")
  fill $0100

dataStruct Opponent05Frame06Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent05Frame06Tiles:
  includeAsset("../assets/graphics/opponent-05-frame-06.json", "snes.tile.4bpp")

dataStruct Opponent05Frame08Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent05Frame08Tiles:
  includeAsset("../assets/graphics/opponent-05-frame-08.json", "snes.tile.4bpp")

dataStruct Opponent06Frame00Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent06Frame00Tiles:
  includeAsset("../assets/graphics/opponent-06-frame-00.json", "snes.tile.4bpp")

dataStruct Opponent06Frame01Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent06Frame01Tiles:
  includeAsset("../assets/graphics/opponent-06-frame-01.json", "snes.tile.4bpp")

dataStruct Opponent06Frame02Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent06Frame02Tiles:
  includeAsset("../assets/graphics/opponent-06-frame-02.json", "snes.tile.4bpp")

dataStruct Opponent06Frame04Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent06Frame04Tiles:
  includeAsset("../assets/graphics/opponent-06-frame-04.json", "snes.tile.4bpp")

dataStruct Opponent06Frame06Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent06Frame06Tiles:
  includeAsset("../assets/graphics/opponent-06-frame-06.json", "snes.tile.4bpp")

dataStruct Opponent06Frame08Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent06Frame08Tiles:
  includeAsset("../assets/graphics/opponent-06-frame-08.json", "snes.tile.4bpp")

dataStruct Opponent06Frame09Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent06Frame09Tiles:
  includeAsset("../assets/graphics/opponent-06-frame-09.json", "snes.tile.4bpp")

dataStruct Opponent07Frame00Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent07Frame00Tiles:
  includeAsset("../assets/graphics/opponent-07-frame-00.json", "snes.tile.4bpp")

dataStruct Opponent07Frame01Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent07Frame01Tiles:
  includeAsset("../assets/graphics/opponent-07-frame-01.json", "snes.tile.4bpp")

dataStruct Opponent07Frame02Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent07Frame02Tiles:
  includeAsset("../assets/graphics/opponent-07-frame-02.json", "snes.tile.4bpp")

dataStruct Opponent07Frame04Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent07Frame04Tiles:
  includeAsset("../assets/graphics/opponent-07-frame-04.json", "snes.tile.4bpp")

dataStruct Opponent07Frame06Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent07Frame06Tiles:
  includeAsset("../assets/graphics/opponent-07-frame-06.json", "snes.tile.4bpp")

dataStruct Opponent07Frame08Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent07Frame08Tiles:
  includeAsset("../assets/graphics/opponent-07-frame-08.json", "snes.tile.4bpp")

dataStruct Opponent08Frame00Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent08Frame00Tiles:
  includeAsset("../assets/graphics/opponent-08-frame-00.json", "snes.tile.4bpp")

dataStruct Opponent08Frame01Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent08Frame01Tiles:
  includeAsset("../assets/graphics/opponent-08-frame-01.json", "snes.tile.4bpp")

dataStruct Opponent08Frame02Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent08Frame02Tiles:
  includeAsset("../assets/graphics/opponent-08-frame-02.json", "snes.tile.4bpp")

dataStruct Opponent08Frame04Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent08Frame04Tiles:
  includeAsset("../assets/graphics/opponent-08-frame-04.json", "snes.tile.4bpp")

; The next bank contains the full frame. Preserve the matching prefix and original count here.
dataStruct Opponent08Frame06PartialCopy: PortraitFrameHeader, { transfer_bytes = $0600 }
  includeAsset("../assets/graphics/opponent-08-frame-06.json", "snes.tile.4bpp", startByte: $0000, byteLength: $03D6)
