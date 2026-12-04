; Generated bank 01B.

org $9B8000

dataStruct Opponent11Frame06Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent11Frame06Tiles:
  includeAsset("../assets/graphics/opponent-11-frame-06.json", "snes.tile.4bpp")

dataStruct Opponent11Frame08Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent11Frame08Tiles:
  includeAsset("../assets/graphics/opponent-11-frame-08.json", "snes.tile.4bpp")

dataStruct Opponent12Frame00Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent12Frame00Tiles:
  includeAsset("../assets/graphics/opponent-12-frame-00.json", "snes.tile.4bpp")

dataStruct Opponent12Frame01Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent12Frame01Tiles:
  includeAsset("../assets/graphics/opponent-12-frame-01.json", "snes.tile.4bpp")

dataStruct Opponent12Frame02Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent12Frame02Tiles:
  includeAsset("../assets/graphics/opponent-12-frame-02.json", "snes.tile.4bpp")

dataStruct Opponent12Frame04Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent12Frame04Tiles:
  includeAsset("../assets/graphics/opponent-12-frame-04.json", "snes.tile.4bpp")

dataStruct Opponent12Frame06Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent12Frame06Tiles:
  includeAsset("../assets/graphics/opponent-12-frame-06.json", "snes.tile.4bpp")

dataStruct Opponent12Frame07Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent12Frame07Tiles:
  includeAsset("../assets/graphics/opponent-12-frame-07.json", "snes.tile.4bpp")

dataStruct Opponent12Frame08Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent12Frame08Tiles:
  includeAsset("../assets/graphics/opponent-12-frame-08.json", "snes.tile.4bpp")
  fill $0100

dataStruct Opponent12Frame09Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent12Frame09Tiles:
  includeAsset("../assets/graphics/opponent-12-frame-09.json", "snes.tile.4bpp")
  fill $3AEC ; ROM $0DC514
