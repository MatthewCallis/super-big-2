; Generated bank 018.

org $988000

dataStruct Opponent02Frame02Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent02Frame02Tiles:
  includeAsset("../assets/graphics/opponent-02-frame-02.json", "snes.tile.4bpp")

dataStruct Opponent02Frame04Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent02Frame04Tiles:
  includeAsset("../assets/graphics/opponent-02-frame-04.json", "snes.tile.4bpp")

dataStruct Opponent02Frame06Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent02Frame06Tiles:
  includeAsset("../assets/graphics/opponent-02-frame-06.json", "snes.tile.4bpp")

dataStruct Opponent02Frame08Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent02Frame08Tiles:
  includeAsset("../assets/graphics/opponent-02-frame-08.json", "snes.tile.4bpp")

dataStruct Opponent03Frame00Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent03Frame00Tiles:
  includeAsset("../assets/graphics/opponent-03-frame-00.json", "snes.tile.4bpp")

dataStruct Opponent03Frame01Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent03Frame01Tiles:
  includeAsset("../assets/graphics/opponent-03-frame-01.json", "snes.tile.4bpp")

dataStruct Opponent03Frame02Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent03Frame02Tiles:
  includeAsset("../assets/graphics/opponent-03-frame-02.json", "snes.tile.4bpp")

dataStruct Opponent03Frame04Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent03Frame04Tiles:
  includeAsset("../assets/graphics/opponent-03-frame-04.json", "snes.tile.4bpp")

dataStruct Opponent03Frame06Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent03Frame06Tiles:
  includeAsset("../assets/graphics/opponent-03-frame-06.json", "snes.tile.4bpp")

dataStruct Opponent03Frame08Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent03Frame08Tiles:
  includeAsset("../assets/graphics/opponent-03-frame-08.json", "snes.tile.4bpp")

dataStruct Opponent04Frame00Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent04Frame00Tiles:
  includeAsset("../assets/graphics/opponent-04-frame-00.json", "snes.tile.4bpp")

dataStruct Opponent04Frame01Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent04Frame01Tiles:
  includeAsset("../assets/graphics/opponent-04-frame-01.json", "snes.tile.4bpp")

dataStruct Opponent04Frame02Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent04Frame02Tiles:
  includeAsset("../assets/graphics/opponent-04-frame-02.json", "snes.tile.4bpp")

dataStruct Opponent04Frame04Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent04Frame04Tiles:
  includeAsset("../assets/graphics/opponent-04-frame-04.json", "snes.tile.4bpp")

dataStruct Opponent04Frame06Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent04Frame06Tiles:
  includeAsset("../assets/graphics/opponent-04-frame-06.json", "snes.tile.4bpp")

dataStruct Opponent04Frame08Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent04Frame08Tiles:
  includeAsset("../assets/graphics/opponent-04-frame-08.json", "snes.tile.4bpp")

dataStruct Opponent04Frame09Packet: PortraitFrameHeader, { transfer_bytes = $0600 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent04Frame09Tiles:
  includeAsset("../assets/graphics/opponent-04-frame-09.json", "snes.tile.4bpp")

dataStruct Opponent05Frame00Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent05Frame00Tiles:
  includeAsset("../assets/graphics/opponent-05-frame-00.json", "snes.tile.4bpp")

dataStruct Opponent05Frame01Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent05Frame01Tiles:
  includeAsset("../assets/graphics/opponent-05-frame-01.json", "snes.tile.4bpp")

dataStruct Opponent05Frame02Packet: PortraitFrameHeader, { transfer_bytes = $0700 }

; Portrait frame of 4bpp tiles in six columns. The selected seat determines VRAM placement and
; palette slot.
Opponent05Frame02Tiles:
  includeAsset("../assets/graphics/opponent-05-frame-02.json", "snes.tile.4bpp")

; Duplicate tile bytes from the referenced frame in the next physical bank.
Opponent05Frame06TailCopy:
  includeAsset("../assets/graphics/opponent-05-frame-06.json", "snes.tile.4bpp", startByte: $01FE, byteLength: $04D8)
