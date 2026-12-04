; Generated bank 01A.

org $9A8000

dataStruct Opponent08Frame06Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent08Frame06Tiles:
  includeAsset("../assets/graphics/opponent-08-frame-06.json", "snes.tile.4bpp")

dataStruct Opponent08Frame08Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent08Frame08Tiles:
  includeAsset("../assets/graphics/opponent-08-frame-08.json", "snes.tile.4bpp")

dataStruct Opponent08Frame09Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent08Frame09Tiles:
  includeAsset("../assets/graphics/opponent-08-frame-09.json", "snes.tile.4bpp")

dataStruct Opponent09Frame00Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent09Frame00Tiles:
  includeAsset("../assets/graphics/opponent-09-frame-00.json", "snes.tile.4bpp")

dataStruct Opponent09Frame01Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent09Frame01Tiles:
  includeAsset("../assets/graphics/opponent-09-frame-01.json", "snes.tile.4bpp")

dataStruct Opponent09Frame02Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent09Frame02Tiles:
  includeAsset("../assets/graphics/opponent-09-frame-02.json", "snes.tile.4bpp")

dataStruct Opponent09Frame04Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent09Frame04Tiles:
  includeAsset("../assets/graphics/opponent-09-frame-04.json", "snes.tile.4bpp")

dataStruct Opponent09Frame06Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent09Frame06Tiles:
  includeAsset("../assets/graphics/opponent-09-frame-06.json", "snes.tile.4bpp")

dataStruct Opponent09Frame08Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent09Frame08Tiles:
  includeAsset("../assets/graphics/opponent-09-frame-08.json", "snes.tile.4bpp")

dataStruct Opponent10Frame00Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent10Frame00Tiles:
  includeAsset("../assets/graphics/opponent-10-frame-00.json", "snes.tile.4bpp")
  fill $0100 ; ROM $0D3D14

dataStruct Opponent10Frame01Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent10Frame01Tiles:
  includeAsset("../assets/graphics/opponent-10-frame-01.json", "snes.tile.4bpp")

dataStruct Opponent10Frame02Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent10Frame02Tiles:
  includeAsset("../assets/graphics/opponent-10-frame-02.json", "snes.tile.4bpp")
  fill $0100 ; ROM $0D4C18

dataStruct Opponent10Frame04Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent10Frame04Tiles:
  includeAsset("../assets/graphics/opponent-10-frame-04.json", "snes.tile.4bpp")

dataStruct Opponent10Frame06Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent10Frame06Tiles:
  includeAsset("../assets/graphics/opponent-10-frame-06.json", "snes.tile.4bpp")

dataStruct Opponent10Frame08Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent10Frame08Tiles:
  includeAsset("../assets/graphics/opponent-10-frame-08.json", "snes.tile.4bpp")

dataStruct Opponent11Frame00Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent11Frame00Tiles:
  includeAsset("../assets/graphics/opponent-11-frame-00.json", "snes.tile.4bpp")

dataStruct Opponent11Frame01Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent11Frame01Tiles:
  includeAsset("../assets/graphics/opponent-11-frame-01.json", "snes.tile.4bpp")

dataStruct Opponent11Frame02Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent11Frame02Tiles:
  includeAsset("../assets/graphics/opponent-11-frame-02.json", "snes.tile.4bpp")

dataStruct Opponent11Frame04Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent11Frame04Tiles:
  includeAsset("../assets/graphics/opponent-11-frame-04.json", "snes.tile.4bpp")

; The next bank contains the full frame. Preserve the matching prefix and original count here.
dataStruct Opponent11Frame06PartialCopy: PortraitFrameHeader, { transfer_bytes = $0600 }
  includeAsset("../assets/graphics/opponent-11-frame-06.json", "snes.tile.4bpp", startByte: $0000, byteLength: $05D8)
