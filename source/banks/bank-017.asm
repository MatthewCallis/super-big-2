; Generated bank 017.

org $978000
; Portrait index selects 16 colors. Slot zero aliases the first opponent.
OpponentPortraitPalettePointers:
  dd (Opponent01PortraitPalette & $7FFFFF) | $17000000, (Opponent01PortraitPalette & $7FFFFF) | $17000000, (Opponent02PortraitPalette & $7FFFFF) | $17000000
  dd (Opponent03PortraitPalette & $7FFFFF) | $17000000, (Opponent04PortraitPalette & $7FFFFF) | $17000000, (Opponent05PortraitPalette & $7FFFFF) | $17000000
  dd (Opponent06PortraitPalette & $7FFFFF) | $17000000, (OpponentPortrait07Palette & $7FFFFF) | $17000000, (OpponentPortrait08Palette & $7FFFFF) | $17000000
  dd (OpponentPortrait09Palette & $7FFFFF) | $17000000, (OpponentPortrait10Palette & $7FFFFF) | $17000000, (OpponentPortrait11Palette & $7FFFFF) | $17000000
  dd (Opponent12PortraitPalette & $7FFFFF) | $17000000

; Sixteen BGR555 colors selected by opponent portrait 1.
Opponent01PortraitPalette:
  includeAsset("../assets/graphics/opponent-palette-01.json", "snes.palette.bgr555")

; Sixteen BGR555 colors selected by opponent portrait 2.
Opponent02PortraitPalette:
  includeAsset("../assets/graphics/opponent-palette-02.json", "snes.palette.bgr555")

; Sixteen BGR555 colors selected by opponent portrait 3.
Opponent03PortraitPalette:
  includeAsset("../assets/graphics/opponent-palette-03.json", "snes.palette.bgr555")

; Sixteen BGR555 colors selected by opponent portrait 4.
Opponent04PortraitPalette:
  includeAsset("../assets/graphics/opponent-palette-04.json", "snes.palette.bgr555")

; Sixteen BGR555 colors selected by opponent portrait 5.
Opponent05PortraitPalette:
  includeAsset("../assets/graphics/opponent-palette-05.json", "snes.palette.bgr555")

; Sixteen BGR555 colors selected by opponent portrait 6.
Opponent06PortraitPalette:
  includeAsset("../assets/graphics/opponent-palette-06.json", "snes.palette.bgr555")

; Sixteen BGR555 colors for this portrait. Copy the same colors to the palette slot of the occupied
; seat.
OpponentPortrait07Palette:
  includeAsset("../assets/graphics/opponent-palette-07.json", "snes.palette.bgr555")

; Sixteen BGR555 colors for this portrait. Copy the same colors to the palette slot of the occupied
; seat.
OpponentPortrait08Palette:
  includeAsset("../assets/graphics/opponent-palette-08.json", "snes.palette.bgr555")

; Sixteen BGR555 colors for this portrait. Copy the same colors to the palette slot of the occupied
; seat.
OpponentPortrait09Palette:
  includeAsset("../assets/graphics/opponent-palette-09.json", "snes.palette.bgr555")

; Sixteen BGR555 colors for this portrait. Copy the same colors to the palette slot of the occupied
; seat.
OpponentPortrait10Palette:
  includeAsset("../assets/graphics/opponent-palette-10.json", "snes.palette.bgr555")

; Sixteen BGR555 colors for this portrait. Copy the same colors to the palette slot of the occupied
; seat.
OpponentPortrait11Palette:
  includeAsset("../assets/graphics/opponent-palette-11.json", "snes.palette.bgr555")

; Sixteen BGR555 colors selected by opponent portrait 12.
Opponent12PortraitPalette:
  includeAsset("../assets/graphics/opponent-palette-12.json", "snes.palette.bgr555")
  fill $014C
; Bank-relative address of the ten frame pointers for each portrait index.
dataStruct PortraitFramePointerTable: PortraitFrameDirectory, {
  offsets_by_portrait = [
    PlayerPortraitFramePointers & $FFFF, Opponent01PortraitFramePointers & $FFFF, Opponent02PortraitFramePointers & $FFFF, Opponent03PortraitFramePointers & $FFFF,
    Opponent04PortraitFramePointers & $FFFF, Opponent05PortraitFramePointers & $FFFF, Opponent06PortraitFramePointers & $FFFF, Opponent07PortraitFramePointers & $FFFF,
    Opponent08PortraitFramePointers & $FFFF, Opponent09PortraitFramePointers & $FFFF, Opponent10PortraitFramePointers & $FFFF, Opponent11PortraitFramePointers & $FFFF,
    Opponent12PortraitFramePointers & $FFFF,
  ]
}

; Ten frame slots for portrait index 0; repeated slots share a packet.
PlayerPortraitFramePointers:
  dd (PlayerFrame00Packet & $7FFFFF) | $17000000, (PlayerFrame01Packet & $7FFFFF) | $17000000, (PlayerFrame02Packet & $7FFFFF) | $17000000
  dd (PlayerFrame03Packet & $7FFFFF) | $17000000, (PlayerFrame04Packet & $7FFFFF) | $17000000, (PlayerFrame04Packet & $7FFFFF) | $17000000
  dd (PlayerFrame06Packet & $7FFFFF) | $17000000, (PlayerFrame07Packet & $7FFFFF) | $17000000, (PlayerFrame08Packet & $7FFFFF) | $17000000
  dd (PlayerFrame09Packet & $7FFFFF) | $17000000

; Ten frame slots for portrait index 1; repeated slots share a packet.
Opponent01PortraitFramePointers:
  dd (Opponent01Frame00Packet & $7FFFFF) | $17000000, (Opponent01Frame01Packet & $7FFFFF) | $17000000, (Opponent01Frame02Packet & $7FFFFF) | $17000000
  dd (Opponent01Frame02Packet & $7FFFFF) | $17000000, (Opponent01Frame04Packet & $7FFFFF) | $17000000, (Opponent01Frame04Packet & $7FFFFF) | $17000000
  dd (Opponent01Frame06Packet & $7FFFFF) | $17000000, (Opponent01Frame06Packet & $7FFFFF) | $17000000, (Opponent01Frame08Packet & $7FFFFF) | $17000000
  dd (Opponent01Frame08Packet & $7FFFFF) | $17000000

; Ten frame slots for portrait index 2; repeated slots share a packet.
Opponent02PortraitFramePointers:
  dd (Opponent02Frame00Packet & $7FFFFF) | $17000000, (Opponent02Frame01Packet & $7FFFFF) | $17000000, (Opponent02Frame02Packet & $7FFFFF) | $18000000
  dd (Opponent02Frame02Packet & $7FFFFF) | $18000000, (Opponent02Frame04Packet & $7FFFFF) | $18000000, (Opponent02Frame04Packet & $7FFFFF) | $18000000
  dd (Opponent02Frame06Packet & $7FFFFF) | $18000000, (Opponent02Frame06Packet & $7FFFFF) | $18000000, (Opponent02Frame08Packet & $7FFFFF) | $18000000
  dd (Opponent02Frame08Packet & $7FFFFF) | $18000000

; Ten frame slots for portrait index 3; repeated slots share a packet.
Opponent03PortraitFramePointers:
  dd (Opponent03Frame00Packet & $7FFFFF) | $18000000, (Opponent03Frame01Packet & $7FFFFF) | $18000000, (Opponent03Frame02Packet & $7FFFFF) | $18000000
  dd (Opponent03Frame02Packet & $7FFFFF) | $18000000, (Opponent03Frame04Packet & $7FFFFF) | $18000000, (Opponent03Frame04Packet & $7FFFFF) | $18000000
  dd (Opponent03Frame06Packet & $7FFFFF) | $18000000, (Opponent03Frame06Packet & $7FFFFF) | $18000000, (Opponent03Frame08Packet & $7FFFFF) | $18000000
  dd (Opponent03Frame08Packet & $7FFFFF) | $18000000

; Ten frame slots for portrait index 4; repeated slots share a packet.
Opponent04PortraitFramePointers:
  dd (Opponent04Frame00Packet & $7FFFFF) | $18000000, (Opponent04Frame01Packet & $7FFFFF) | $18000000, (Opponent04Frame02Packet & $7FFFFF) | $18000000
  dd (Opponent04Frame02Packet & $7FFFFF) | $18000000, (Opponent04Frame04Packet & $7FFFFF) | $18000000, (Opponent04Frame04Packet & $7FFFFF) | $18000000
  dd (Opponent04Frame06Packet & $7FFFFF) | $18000000, (Opponent04Frame06Packet & $7FFFFF) | $18000000, (Opponent04Frame08Packet & $7FFFFF) | $18000000
  dd (Opponent04Frame09Packet & $7FFFFF) | $18000000

; Ten frame slots for portrait index 5; repeated slots share a packet.
Opponent05PortraitFramePointers:
  dd (Opponent05Frame00Packet & $7FFFFF) | $18000000, (Opponent05Frame01Packet & $7FFFFF) | $18000000, (Opponent05Frame02Packet & $7FFFFF) | $18000000
  dd (Opponent05Frame02Packet & $7FFFFF) | $18000000, (Opponent05Frame04Packet & $7FFFFF) | $19000000, (Opponent05Frame04Packet & $7FFFFF) | $19000000
  dd (Opponent05Frame06Packet & $7FFFFF) | $19000000, (Opponent05Frame06Packet & $7FFFFF) | $19000000, (Opponent05Frame08Packet & $7FFFFF) | $19000000
  dd (Opponent05Frame08Packet & $7FFFFF) | $19000000

; Ten frame slots for portrait index 6; repeated slots share a packet.
Opponent06PortraitFramePointers:
  dd (Opponent06Frame00Packet & $7FFFFF) | $19000000, (Opponent06Frame01Packet & $7FFFFF) | $19000000, (Opponent06Frame02Packet & $7FFFFF) | $19000000
  dd (Opponent06Frame02Packet & $7FFFFF) | $19000000, (Opponent06Frame04Packet & $7FFFFF) | $19000000, (Opponent06Frame04Packet & $7FFFFF) | $19000000
  dd (Opponent06Frame06Packet & $7FFFFF) | $19000000, (Opponent06Frame06Packet & $7FFFFF) | $19000000, (Opponent06Frame08Packet & $7FFFFF) | $19000000
  dd (Opponent06Frame09Packet & $7FFFFF) | $19000000

; Ten frame slots for portrait index 7; repeated slots share a packet.
Opponent07PortraitFramePointers:
  dd (Opponent07Frame00Packet & $7FFFFF) | $19000000, (Opponent07Frame01Packet & $7FFFFF) | $19000000, (Opponent07Frame02Packet & $7FFFFF) | $19000000
  dd (Opponent07Frame02Packet & $7FFFFF) | $19000000, (Opponent07Frame04Packet & $7FFFFF) | $19000000, (Opponent07Frame04Packet & $7FFFFF) | $19000000
  dd (Opponent07Frame06Packet & $7FFFFF) | $19000000, (Opponent07Frame06Packet & $7FFFFF) | $19000000, (Opponent07Frame08Packet & $7FFFFF) | $19000000
  dd (Opponent07Frame08Packet & $7FFFFF) | $19000000

; Ten frame slots for portrait index 8; repeated slots share a packet.
Opponent08PortraitFramePointers:
  dd (Opponent08Frame00Packet & $7FFFFF) | $19000000, (Opponent08Frame01Packet & $7FFFFF) | $19000000, (Opponent08Frame02Packet & $7FFFFF) | $19000000
  dd (Opponent08Frame02Packet & $7FFFFF) | $19000000, (Opponent08Frame04Packet & $7FFFFF) | $19000000, (Opponent08Frame04Packet & $7FFFFF) | $19000000
  dd (Opponent08Frame06Packet & $7FFFFF) | $1A000000, (Opponent08Frame06Packet & $7FFFFF) | $1A000000, (Opponent08Frame08Packet & $7FFFFF) | $1A000000
  dd (Opponent08Frame09Packet & $7FFFFF) | $1A000000

; Ten frame slots for portrait index 9; repeated slots share a packet.
Opponent09PortraitFramePointers:
  dd (Opponent09Frame00Packet & $7FFFFF) | $1A000000, (Opponent09Frame01Packet & $7FFFFF) | $1A000000, (Opponent09Frame02Packet & $7FFFFF) | $1A000000
  dd (Opponent09Frame02Packet & $7FFFFF) | $1A000000, (Opponent09Frame04Packet & $7FFFFF) | $1A000000, (Opponent09Frame04Packet & $7FFFFF) | $1A000000
  dd (Opponent09Frame06Packet & $7FFFFF) | $1A000000, (Opponent09Frame06Packet & $7FFFFF) | $1A000000, (Opponent09Frame08Packet & $7FFFFF) | $1A000000
  dd (Opponent09Frame08Packet & $7FFFFF) | $1A000000

; Ten frame slots for portrait index 10; repeated slots share a packet.
Opponent10PortraitFramePointers:
  dd (Opponent10Frame00Packet & $7FFFFF) | $1A000000, (Opponent10Frame01Packet & $7FFFFF) | $1A000000, (Opponent10Frame02Packet & $7FFFFF) | $1A000000
  dd (Opponent10Frame02Packet & $7FFFFF) | $1A000000, (Opponent10Frame04Packet & $7FFFFF) | $1A000000, (Opponent10Frame04Packet & $7FFFFF) | $1A000000
  dd (Opponent10Frame06Packet & $7FFFFF) | $1A000000, (Opponent10Frame06Packet & $7FFFFF) | $1A000000, (Opponent10Frame08Packet & $7FFFFF) | $1A000000
  dd (Opponent10Frame08Packet & $7FFFFF) | $1A000000

; Ten frame slots for portrait index 11; repeated slots share a packet.
Opponent11PortraitFramePointers:
  dd (Opponent11Frame00Packet & $7FFFFF) | $1A000000, (Opponent11Frame01Packet & $7FFFFF) | $1A000000, (Opponent11Frame02Packet & $7FFFFF) | $1A000000
  dd (Opponent11Frame02Packet & $7FFFFF) | $1A000000, (Opponent11Frame04Packet & $7FFFFF) | $1A000000, (Opponent11Frame04Packet & $7FFFFF) | $1A000000
  dd (Opponent11Frame06Packet & $7FFFFF) | $1B000000, (Opponent11Frame06Packet & $7FFFFF) | $1B000000, (Opponent11Frame08Packet & $7FFFFF) | $1B000000
  dd (Opponent11Frame08Packet & $7FFFFF) | $1B000000

; Ten frame slots for portrait index 12; repeated slots share a packet.
Opponent12PortraitFramePointers:
  dd (Opponent12Frame00Packet & $7FFFFF) | $1B000000, (Opponent12Frame01Packet & $7FFFFF) | $1B000000, (Opponent12Frame02Packet & $7FFFFF) | $1B000000
  dd (Opponent12Frame02Packet & $7FFFFF) | $1B000000, (Opponent12Frame04Packet & $7FFFFF) | $1B000000, (Opponent12Frame04Packet & $7FFFFF) | $1B000000
  dd (Opponent12Frame06Packet & $7FFFFF) | $1B000000, (Opponent12Frame07Packet & $7FFFFF) | $1B000000, (Opponent12Frame08Packet & $7FFFFF) | $1B000000
  dd (Opponent12Frame09Packet & $7FFFFF) | $1B000000

dataStruct PlayerFrame00Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
PlayerFrame00Tiles:
  includeAsset("../assets/graphics/player-frame00.json", "snes.tile.4bpp")

; Complete portrait packets stored between player frames 0 and 1. The frame table skips both.
dataStruct UnindexedPlayerPortraitFrame01Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
  includeAsset("../assets/graphics/unindexed-player-frame-01.json", "snes.tile.4bpp")

dataStruct UnindexedPlayerPortraitFrame02Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
  includeAsset("../assets/graphics/unindexed-player-frame-02.json", "snes.tile.4bpp")

dataStruct PlayerFrame01Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
PlayerFrame01Tiles:
  includeAsset("../assets/graphics/player-frame01.json", "snes.tile.4bpp")

dataStruct PlayerFrame02Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
PlayerFrame02Tiles:
  includeAsset("../assets/graphics/player-frame02.json", "snes.tile.4bpp")

dataStruct PlayerFrame03Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
PlayerFrame03Tiles:
  includeAsset("../assets/graphics/player-frame03.json", "snes.tile.4bpp")

dataStruct PlayerFrame04Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
PlayerFrame04Tiles:
  includeAsset("../assets/graphics/player-frame04.json", "snes.tile.4bpp")

dataStruct PlayerFrame06Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
PlayerFrame06Tiles:
  includeAsset("../assets/graphics/player-frame06.json", "snes.tile.4bpp")

dataStruct PlayerFrame07Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
PlayerFrame07Tiles:
  includeAsset("../assets/graphics/player-frame07.json", "snes.tile.4bpp")

dataStruct PlayerFrame08Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
PlayerFrame08Tiles:
  includeAsset("../assets/graphics/player-frame08.json", "snes.tile.4bpp")

dataStruct PlayerFrame09Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
PlayerFrame09Tiles:
  includeAsset("../assets/graphics/player-frame09.json", "snes.tile.4bpp")

dataStruct Opponent01Frame00Packet: PortraitFrameHeader, { transfer_bytes = $0700 }
Opponent01Frame00Tiles:
  includeAsset("../assets/graphics/opponent01-frame00.json", "snes.tile.4bpp")

dataStruct Opponent01Frame01Packet: PortraitFrameHeader, { transfer_bytes = $0700 }
Opponent01Frame01Tiles:
  includeAsset("../assets/graphics/opponent01-frame01.json", "snes.tile.4bpp")

dataStruct Opponent01Frame02Packet: PortraitFrameHeader, { transfer_bytes = $0700 }
Opponent01Frame02Tiles:
  includeAsset("../assets/graphics/opponent01-frame02.json", "snes.tile.4bpp")

dataStruct Opponent01Frame04Packet: PortraitFrameHeader, { transfer_bytes = $0700 }
Opponent01Frame04Tiles:
  includeAsset("../assets/graphics/opponent01-frame04.json", "snes.tile.4bpp")

dataStruct Opponent01Frame06Packet: PortraitFrameHeader, { transfer_bytes = $0700 }
Opponent01Frame06Tiles:
  includeAsset("../assets/graphics/opponent01-frame06.json", "snes.tile.4bpp")

dataStruct Opponent01Frame08Packet: PortraitFrameHeader, { transfer_bytes = $0700 }
Opponent01Frame08Tiles:
  includeAsset("../assets/graphics/opponent01-frame08.json", "snes.tile.4bpp")

dataStruct Opponent02Frame00Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
Opponent02Frame00Tiles:
  includeAsset("../assets/graphics/opponent02-frame00.json", "snes.tile.4bpp")

dataStruct Opponent02Frame01Packet: PortraitFrameHeader, { transfer_bytes = $0600 }
Opponent02Frame01Tiles:
  includeAsset("../assets/graphics/opponent02-frame01.json", "snes.tile.4bpp")

; Duplicate tile bytes from the referenced frame in the next physical bank.
Opponent02Frame02TailCopy:
  includeAsset("../assets/graphics/opponent-02-frame-02.json", "snes.tile.4bpp", startByte: $04FE, byteLength: $0102)
  fill $01B6
