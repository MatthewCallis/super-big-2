; Generated bank 002.

org $828000
; Each bank-relative address selects an eight-row, six-column tilemap for one card face.

AceOfSpadesTilemap = $8100
TwoOfSpadesTilemap = $8160
ThreeOfSpadesTilemap = $81C0
FourOfSpadesTilemap = $8220
FiveOfSpadesTilemap = $8280
SixOfSpadesTilemap = $82E0
SevenOfSpadesTilemap = $8340
EightOfSpadesTilemap = $83A0
NineOfSpadesTilemap = $8400
TenOfSpadesTilemap = $8460
JackOfSpadesTilemap = $84C0
QueenOfSpadesTilemap = $8520
KingOfSpadesTilemap = $8580

AceOfClubsTilemap = $85E0
TwoOfClubsTilemap = $8640
ThreeOfClubsTilemap = $86A0
FourOfClubsTilemap = $8700
FiveOfClubsTilemap = $8760
SixOfClubsTilemap = $87C0
SevenOfClubsTilemap = $8820
EightOfClubsTilemap = $8880
NineOfClubsTilemap = $88E0
TenOfClubsTilemap = $8940
JackOfClubsTilemap = $89A0
QueenOfClubsTilemap = $8A00
KingOfClubsTilemap = $8A60

AceOfHeartsTilemap = $8AC0
TwoOfHeartsTilemap = $8B20
ThreeOfHeartsTilemap = $8B80
FourOfHeartsTilemap = $8BE0
FiveOfHeartsTilemap = $8C40
SixOfHeartsTilemap = $8CA0
SevenOfHeartsTilemap = $8D00
EightOfHeartsTilemap = $8D60
NineOfHeartsTilemap = $8DC0
TenOfHeartsTilemap = $8E20
JackOfHeartsTilemap = $8E80
QueenOfHeartsTilemap = $8EE0
KingOfHeartsTilemap = $8F40

AceOfDiamondsTilemap = $8FA0
TwoOfDiamondsTilemap = $9000
ThreeOfDiamondsTilemap = $9060
FourOfDiamondsTilemap = $90C0
FiveOfDiamondsTilemap = $9120
SixOfDiamondsTilemap = $9180
SevenOfDiamondsTilemap = $91E0
EightOfDiamondsTilemap = $9240
NineOfDiamondsTilemap = $92A0
TenOfDiamondsTilemap = $9300
JackOfDiamondsTilemap = $9360
QueenOfDiamondsTilemap = $93C0
KingOfDiamondsTilemap = $9420

; One 16-entry group per suit. ID zero within a group has a null pointer.
dataStruct CardFaceMapPointers: CardFaceMapOffsetTable, {
  suits = [
    { map_offsets = [ ; Spades
      $0000, AceOfSpadesTilemap, TwoOfSpadesTilemap, ThreeOfSpadesTilemap,
      FourOfSpadesTilemap, FiveOfSpadesTilemap, SixOfSpadesTilemap, SevenOfSpadesTilemap,
      EightOfSpadesTilemap, NineOfSpadesTilemap, TenOfSpadesTilemap, JackOfSpadesTilemap,
      QueenOfSpadesTilemap, KingOfSpadesTilemap, AceOfSpadesTilemap, TwoOfSpadesTilemap,
    ] },
    { map_offsets = [ ; Hearts
      $0000, AceOfHeartsTilemap, TwoOfHeartsTilemap, ThreeOfHeartsTilemap,
      FourOfHeartsTilemap, FiveOfHeartsTilemap, SixOfHeartsTilemap, SevenOfHeartsTilemap,
      EightOfHeartsTilemap, NineOfHeartsTilemap, TenOfHeartsTilemap, JackOfHeartsTilemap,
      QueenOfHeartsTilemap, KingOfHeartsTilemap, AceOfHeartsTilemap, TwoOfHeartsTilemap,
    ] },
    { map_offsets = [ ; Diamonds
      $0000, AceOfDiamondsTilemap, TwoOfDiamondsTilemap, ThreeOfDiamondsTilemap,
      FourOfDiamondsTilemap, FiveOfDiamondsTilemap, SixOfDiamondsTilemap, SevenOfDiamondsTilemap,
      EightOfDiamondsTilemap, NineOfDiamondsTilemap, TenOfDiamondsTilemap, JackOfDiamondsTilemap,
      QueenOfDiamondsTilemap, KingOfDiamondsTilemap, AceOfDiamondsTilemap, TwoOfDiamondsTilemap,
    ] },
    { map_offsets = [ ; Clubs
      $0000, AceOfClubsTilemap, TwoOfClubsTilemap, ThreeOfClubsTilemap,
      FourOfClubsTilemap, FiveOfClubsTilemap, SixOfClubsTilemap, SevenOfClubsTilemap,
      EightOfClubsTilemap, NineOfClubsTilemap, TenOfClubsTilemap, JackOfClubsTilemap,
      QueenOfClubsTilemap, KingOfClubsTilemap, AceOfClubsTilemap, TwoOfClubsTilemap,
    ] },
  ]
}

; One 16-entry group per suit. ID zero within a group has a null pointer.
dataStruct AlternateCardFaceMapPointers: CardFaceMapOffsetTable, {
  suits = [
    { map_offsets = [ ; Spades
      $0000, AceOfSpadesTilemap, TwoOfSpadesTilemap, ThreeOfSpadesTilemap,
      FourOfSpadesTilemap, FiveOfSpadesTilemap, SixOfSpadesTilemap, SevenOfSpadesTilemap,
      EightOfSpadesTilemap, NineOfSpadesTilemap, TenOfSpadesTilemap, JackOfSpadesTilemap,
      QueenOfSpadesTilemap, KingOfSpadesTilemap, AceOfSpadesTilemap, TwoOfSpadesTilemap,
    ] },
    { map_offsets = [ ; Hearts
      $0000, AceOfHeartsTilemap, TwoOfHeartsTilemap, ThreeOfHeartsTilemap,
      FourOfHeartsTilemap, FiveOfHeartsTilemap, SixOfHeartsTilemap, SevenOfHeartsTilemap,
      EightOfHeartsTilemap, NineOfHeartsTilemap, TenOfHeartsTilemap, JackOfHeartsTilemap,
      QueenOfHeartsTilemap, KingOfHeartsTilemap, AceOfHeartsTilemap, TwoOfHeartsTilemap,
    ] },
    { map_offsets = [ ; Clubs
      $0000, AceOfClubsTilemap, TwoOfClubsTilemap, ThreeOfClubsTilemap,
      FourOfClubsTilemap, FiveOfClubsTilemap, SixOfClubsTilemap, SevenOfClubsTilemap,
      EightOfClubsTilemap, NineOfClubsTilemap, TenOfClubsTilemap, JackOfClubsTilemap,
      QueenOfClubsTilemap, KingOfClubsTilemap, AceOfClubsTilemap, TwoOfClubsTilemap,
    ] },
    { map_offsets = [ ; Diamonds
      $0000, AceOfDiamondsTilemap, TwoOfDiamondsTilemap, ThreeOfDiamondsTilemap,
      FourOfDiamondsTilemap, FiveOfDiamondsTilemap, SixOfDiamondsTilemap, SevenOfDiamondsTilemap,
      EightOfDiamondsTilemap, NineOfDiamondsTilemap, TenOfDiamondsTilemap, JackOfDiamondsTilemap,
      QueenOfDiamondsTilemap, KingOfDiamondsTilemap, AceOfDiamondsTilemap, TwoOfDiamondsTilemap,
    ] },
  ]
}

; Native tilemap words for all 52 card faces, in physical ROM order.
CardFaceMaps:
  includeAsset("../assets/graphics/bank02-card-face-maps.json", "snes.tilemap.bg")

; Base OBJ patterns start at VRAM word $0000 and are shared by the rules and card-table scenes.
dataStruct CardTableObjBaseTransfer: PpuTransferHeader, { mode = $00, vram_word_address = $0000, transfer_bytes = $4000 }

; Initial 512 4bpp OBJ patterns at VRAM byte $0000. The table variant may replace the final 64
; tiles.
CardTableObjTiles:
  includeAsset("../assets/graphics/card-table-obj-tiles.json", "snes.tile.4bpp")
; Transfer packet selected by the table variant.
dataStruct CardTableObjVariant03Packet: PpuTransferHeader, { mode = $01, vram_word_address = $1C00, transfer_bytes = $0800 }
  includeAsset("../assets/graphics/card-table-obj-variant-03.json", "uttori.data.raw")
; Transfer packet selected by the table variant.
dataStruct CardTableObjVariant04Packet: PpuTransferHeader, { mode = $01, vram_word_address = $1C00, transfer_bytes = $0800 }
  includeAsset("../assets/graphics/card-table-obj-variant-04.json", "uttori.data.raw")
; Transfer packet selected by the table variant.
dataStruct CardTableObjVariant05Packet: PpuTransferHeader, { mode = $01, vram_word_address = $1C00, transfer_bytes = $0800 }
  includeAsset("../assets/graphics/card-table-obj-variant-05.json", "uttori.data.raw")

; Mode-1 byte RLE packet. Expand to $0800 planar bytes at OBJ VRAM byte $3800.
CardTableObjVariant6Rle:
  includeAsset("../assets/graphics/card-table-obj-variant-6.json", "uttori.data.raw")
; Transfer packet selected by the table variant.
dataStruct CardTableObjVariant07Packet: PpuTransferHeader, { mode = $01, vram_word_address = $1C00, transfer_bytes = $0800 }
  includeAsset("../assets/graphics/card-table-obj-variant-07.json", "uttori.data.raw")

; Unindexed bytes between the variant 7 terminator and the variant 9 header.
CardTableObjUnindexedTail:
  db $1B, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF, $00
  db $FF, $FF, $0F, $CF, $3F, $4F, $BF, $4F, $8F, $CF, $0F, $3F, $CF, $2F, $DF, $EF
  db $1F, $09, $F6, $09, $F6, $09, $F6, $09, $F6, $09, $F6, $09, $F6, $09, $F6, $09
  db $F6, $FC, $03, $C3, $30, $42, $B1, $42, $8D, $C3, $0C, $FA, $06, $FF, $00, $FF
  db $00, $FF, $00, $FF, $00, $FF, $00, $FF, $FF, $00, $00, $FF, $FF, $00, $FC, $03
  db $C3, $30, $42, $B1, $42, $8D, $C3, $0C, $FA, $06, $FF, $00, $FF, $00, $FF, $00
  db $FF, $00, $FF, $00, $FF, $FF, $00, $00, $FF, $FF, $00, $FC, $03, $C3, $30, $42
  db $B1, $42, $8D, $C3, $0C, $FA, $06, $FF, $00, $FF, $00, $FF, $00, $FF, $00, $FF
  db $00, $FF, $FF, $00, $00, $FF, $FF, $00, $FF, $0F, $CF, $3F, $4F, $BF, $4F, $8F
  db $CF, $0F, $FF, $FF, $FE, $FE, $FC, $FC, $09, $F6, $09, $F6, $09, $F6, $09, $F6
  db $09, $F6, $F1, $0E, $02, $FC, $FC, $00, $FA, $00
; Transfer packet selected by the table variant.
dataStruct CardTableObjVariant09Packet: PpuTransferHeader, { mode = $01, vram_word_address = $1C00, transfer_bytes = $0800 }
  includeAsset("../assets/graphics/card-table-obj-variant-09.json", "uttori.data.raw")
  fill $01F2
