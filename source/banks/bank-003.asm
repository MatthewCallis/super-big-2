; Generated bank 003.

org $838000

; Clear shadow OAM, sort the staged objects, and pack their metasprite records.
BuildShadowOamFromMetasprites:
  PHP
  REP #$10
  REP #$20
  PHA
  PHX
  PHY
  LDA.w #$8080
  STA.w ShadowOamLowTable & $FFFF
  LDX.w #$1D00
  LDY.w #$1D01
  LDA.w #$01FF
  MVN $00,$00
  LDA.w #$5555
  STA.w ShadowOamHighTable & $FFFF
  LDX.w #$1F00
  LDY.w #$1F01
  LDA.w #$002F
  MVN $00,$00
  LDX.w #$0303
  PHX
  PLB
  PLB
  LDX.w #$0000
InitializeShadowSpriteSortRows:
  STZ.w ShadowSpriteSortKeys & $FFFF,x
  TXA
  STA.w ShadowSpriteSlotOrder & $FFFF,x
  INX
  INX
  CPX.w #$0100
  BCC InitializeShadowSpriteSortRows
  LDX.w #$0002
  LDA.w #$001A
; Reverse the first group so overlapping hands keep a consistent draw order.
ReversePlayerSpriteSlotOrder:
  STA.w ShadowSpriteSlotOrder & $FFFF,x
  DEC
  DEC
  INX
  INX
  CPX.w #$001B
  BCC ReversePlayerSpriteSlotOrder
  LDX.w #$0000
CopyPlayerSpriteSlotsForRendering:
  LDA.w StagedSpriteXPositions & $FFFF,x
  STA.w RenderSpriteXPositions & $FFFF,x
  LDA.w StagedSpriteYPositions & $FFFF,x
  STA.w RenderSpriteYPositions & $FFFF,x
  LDA.w StagedSpriteLayoutIds & $FFFF,x
  STA.w RenderSpriteLayoutIds & $FFFF,x
  INX
  INX
  CPX.w #$001C
  BCC CopyPlayerSpriteSlotsForRendering
  LDX.w #$001A
; Only the last occupied slot needs the alternate full-card layout.
OffsetLastVisiblePlayerCardLayout:
  LDA.w StagedSpriteLayoutIds & $FFFF,x
  BEQ ScanEarlierPlayerCardSlot
  CLC
  ADC.w #$0040
  STA.w RenderSpriteLayoutIds & $FFFF,x
  JML.l (SortPreparedSpriteSlots & $7FFFFF)
ScanEarlierPlayerCardSlot:
  DEX
  DEX
  CPX.w #$0001
  BCS OffsetLastVisiblePlayerCardLayout
SortPreparedSpriteSlots:
  LDA.w #$0303
  STA.b $06
  JSR.w (SortShadowOamByAnchorY & $FFFF)

; A checksum mismatch pulls the low byte of the saved Y register as status.
; The restored M bit controls the warning store and the following sprite decoder's operand widths.
CheckTableSetupWord:
  LDX.w TableSetupCheckWord & $FFFF
  CPX.w #$40D7
  BEQ ClearMetaspriteRenderCursors
  PLP
  LDA.w NmiFrameAccumulator & $FFFF

; Copy the selected width of $0202 into the optional PPU setup flag after a failed table check.
StoreGuardedFrameValue:
  STA.w OptionalPpuSetupFlag & $FFFF
; A passing table check skips the optional PPU flag write and enters here.
ClearMetaspriteRenderCursors:
  STZ.w ShadowSpriteOrderOffset & $FFFF
  STZ.w MetaspriteObjectOffset & $FFFF
  STZ.w ShadowOamWriteOffset & $FFFF
  STZ.w PackedOamXBit & $FFFF
  STZ.w PackedOamSizeBit & $FFFF
  STZ.w PackedOamClearMask & $FFFF
  STZ.w MetaspriteObjectX & $FFFF
  STZ.w MetaspriteObjectSizeWord & $FFFF
; The slot list carries byte offsets into the X, Y and layout arrays.
LoadNextSortedSpriteSlot:
  LDY.w ShadowSpriteOrderOffset & $FFFF
  LDA.w ShadowSpriteSlotOrder & $FFFF,y
  TAY
  LDA.w RenderSpriteXPositions & $FFFF,y
  STA.w MetaspriteOriginX & $FFFF
  LDA.w RenderSpriteYPositions & $FFFF,y
  STA.w MetaspriteOriginY & $FFFF
  LDA.w RenderSpriteLayoutIds & $FFFF,y
  BNE ResolveMetaspriteLayoutPointer
  JML.l (AdvanceSortedSpriteSlot & $7FFFFF)
ResolveMetaspriteLayoutPointer:
  ASL
  ; The sprite-check failure can leave M set, exposing the high immediate byte as an opcode.
  AND.w #$01FE
  TAY
  LDA.w MetaspriteLayoutPointers & $FFFF,y
  STA.b $04
  LDA.w ExtraRuleFlags & $FFFF
  BIT.w #$0001
  BNE SelectAlternateMetaspriteLayout
  JML.l (SkipMetaspriteYAnchor & $7FFFFF)
SelectAlternateMetaspriteLayout:
  LDA.w AlternateMetaspriteLayoutPointers & $FFFF,y
  STA.b $04
; The sorter reads the first word. Rendering starts at the first object after it.
SkipMetaspriteYAnchor:
  LDA.w #$0002
  STA.w MetaspriteObjectOffset & $FFFF
LoadNextMetaspriteObject:
  LDY.w MetaspriteObjectOffset & $FFFF
  LDA ($04),y
  CMP.w #$FFFF
  BNE PackMetaspriteObject
  JML.l (AdvanceSortedSpriteSlot & $7FFFFF)
PackMetaspriteObject:
  LDX.w ShadowOamWriteOffset & $FFFF
  LDA ($04),y
  CLC
  ADC.w MetaspriteOriginX & $FFFF
  STA.w MetaspriteObjectX & $FFFF
  AND.w #$00FF
  STA.w ShadowOamLowTable & $FFFF,x
  INY
  INY
  LDA ($04),y
  CLC
  ADC.w MetaspriteOriginY & $FFFF
  XBA
  AND.w #$FF00
  ORA.w ShadowOamLowTable & $FFFF,x
  STA.w ShadowOamLowTable & $FFFF,x
  INY
  INY
  LDA ($04),y
  STA.w $1D02,x
  INY
  INY
  LDA ($04),y
  STA.w MetaspriteObjectSizeWord & $FFFF
  STZ.w PackedOamXBit & $FFFF
  STZ.w PackedOamSizeBit & $FFFF
  LDA.w ShadowOamWriteOffset & $FFFF
  LSR
  AND.w #$000E
  TAY
  LDA.w MetaspriteObjectX & $FFFF
  AND.w #$0100
  BEQ CheckMetaspriteObjectSizeBit
  LDA.w SpriteHighTableXBits & $FFFF,y
  STA.w PackedOamXBit & $FFFF
CheckMetaspriteObjectSizeBit:
  LDA.w MetaspriteObjectSizeWord & $FFFF
  AND.w #$0001
  BEQ MergePackedOamHighBits
  LDA.w SpriteHighTableSizeBits & $FFFF,y
  STA.w PackedOamSizeBit & $FFFF
; Mask just this sprite before inserting its ninth X and size bits into the packed word.
MergePackedOamHighBits:
  LDA.w SpriteHighTableClearMasks & $FFFF,y
  STA.w PackedOamClearMask & $FFFF
  LDA.w ShadowOamWriteOffset & $FFFF
  LSR
  LSR
  LSR
  LSR
  AND.w #$00FE
  TAY
  LDA.w ShadowOamHighTable & $FFFF,y
  AND.w PackedOamClearMask & $FFFF
  ORA.w PackedOamXBit & $FFFF
  ORA.w PackedOamSizeBit & $FFFF
  STA.w ShadowOamHighTable & $FFFF,y
  LDA.w MetaspriteObjectOffset & $FFFF
  CLC
  ADC.w #$0008
  STA.w MetaspriteObjectOffset & $FFFF
  LDA.w ShadowOamWriteOffset & $FFFF
  CLC
  ADC.w #$0004
  STA.w ShadowOamWriteOffset & $FFFF
  CMP.w #$0200
  BCS PublishShadowOam
  JML.l (LoadNextMetaspriteObject & $7FFFFF)
AdvanceSortedSpriteSlot:
  INC.w ShadowSpriteOrderOffset & $FFFF
  INC.w ShadowSpriteOrderOffset & $FFFF
  LDA.w ShadowSpriteOrderOffset & $FFFF
  CMP.w #$0100
  BCS PublishShadowOam
  JML.l (LoadNextSortedSpriteSlot & $7FFFFF)
; Publish the upload flag after all entries are packed or the low table reaches 512 bytes.
PublishShadowOam:
  LDA.w #$0001
  STA.w ShadowOamUploadPending & $FFFF
  LDX.w #$0000
  PHX
  PLB
  PLB
  PLY
  PLX
  PLA
  PLP
  RTL

; Order the selected sprite slots by the low byte of anchor-adjusted Y.
SortShadowOamByAnchorY:
  PHP
  REP #$20
  LDA.w SpriteSortEnabled & $FFFF
  BNE StartShadowSpriteAnchorScan
  JML.l (ReturnFromShadowSpriteSort & $7FFFFF)
StartShadowSpriteAnchorScan:
  LDX.w SpriteSortFirstSlotOffset & $FFFF
; The low byte of the layout anchor plus Y is the sort key.
MeasureShadowSpriteAnchorY:
  LDA.w RenderSpriteLayoutIds & $FFFF,x
  BEQ ClearInactiveShadowSpriteSortKey
  ASL
  AND.w #$01FF
  TAY
  LDA.w MetaspriteLayoutPointers & $FFFF,y
  STA.b $04
  LDY.w #$0000
  LDA ($04),y
  CLC
  ADC.w RenderSpriteYPositions & $FFFF,x
  AND.w #$00FF
  STA.w ShadowSpriteSortKeys & $FFFF,x
  BRA AdvanceShadowSpriteAnchorScan
ClearInactiveShadowSpriteSortKey:
  STZ.w ShadowSpriteSortKeys & $FFFF,x
AdvanceShadowSpriteAnchorScan:
  INX
  INX
  CPX.w SpriteSortLastSlotOffset & $FFFF
  BEQ MeasureShadowSpriteAnchorY
  BCC MeasureShadowSpriteAnchorY
  LDX.w SpriteSortLastSlotOffset & $FFFF
SortNextShadowSpriteByAnchor:
  LDA.w ShadowSpriteSortKeys & $FFFF,x
  BEQ AdvanceShadowSpriteInsertionSort
  TXY
  DEY
  DEY
CompareAdjacentShadowSpriteKeys:
  LDA.w ShadowSpriteSortKeys & $FFFF,y
  CMP.w ShadowSpriteSortKeys & $FFFF,x
  BCS ContinueShadowSpriteInsertion
  LDA.w ShadowSpriteSortKeys & $FFFF,x
  PHA
  LDA.w ShadowSpriteSortKeys & $FFFF,y
  STA.w ShadowSpriteSortKeys & $FFFF,x
  PLA
  STA.w ShadowSpriteSortKeys & $FFFF,y
  LDA.w ShadowSpriteSlotOrder & $FFFF,x
  PHA
  LDA.w ShadowSpriteSlotOrder & $FFFF,y
  STA.w ShadowSpriteSlotOrder & $FFFF,x
  PLA
  STA.w ShadowSpriteSlotOrder & $FFFF,y
ContinueShadowSpriteInsertion:
  CPY.w SpriteSortFirstSlotOffset & $FFFF
  BEQ AdvanceShadowSpriteInsertionSort
  DEY
  DEY
  BRA CompareAdjacentShadowSpriteKeys
AdvanceShadowSpriteInsertionSort:
  DEX
  DEX
  CPX.w SpriteSortFirstSlotOffset & $FFFF
  BEQ ReturnFromShadowSpriteSort
  BCS SortNextShadowSpriteByAnchor
ReturnFromShadowSpriteSort:
  PLP
  RTS

; Clear the two high OAM bits for the selected sprite within the packed word.
SpriteHighTableClearMasks:
  dw $FFFC, $FFF3, $FFCF, $FF3F, $FCFF, $F3FF, $CFFF, $3FFF

; Set the ninth X coordinate bit for one of the eight positions in the packed word.
SpriteHighTableXBits:
  dw $0001, $0004, $0010, $0040, $0100, $0400, $1000, $4000

; Set the sprite size bit for one of the eight positions in the packed word.
SpriteHighTableSizeBits:
  dw $0002, $0008, $0020, $0080, $0200, $0800, $2000, $8000

; Layout records share one asset so the atlas stays available in the include hover.

; Rank strips, in suit order.
AceOfSpadesRankStripLayout = $84EF
TwoOfSpadesRankStripLayout = $8513
ThreeOfSpadesRankStripLayout = $8537
FourOfSpadesRankStripLayout = $855B
FiveOfSpadesRankStripLayout = $857F
SixOfSpadesRankStripLayout = $85A3
SevenOfSpadesRankStripLayout = $85C7
EightOfSpadesRankStripLayout = $85EB
NineOfSpadesRankStripLayout = $860F
TenOfSpadesRankStripLayout = $8633
JackOfSpadesRankStripLayout = $8657
QueenOfSpadesRankStripLayout = $867B
KingOfSpadesRankStripLayout = $869F
AceOfHeartsRankStripLayout = $86C3
TwoOfHeartsRankStripLayout = $86E7
ThreeOfHeartsRankStripLayout = $870B
FourOfHeartsRankStripLayout = $872F
FiveOfHeartsRankStripLayout = $8753
SixOfHeartsRankStripLayout = $8777
SevenOfHeartsRankStripLayout = $879B
EightOfHeartsRankStripLayout = $87BF
NineOfHeartsRankStripLayout = $87E3
TenOfHeartsRankStripLayout = $8807
JackOfHeartsRankStripLayout = $882B
QueenOfHeartsRankStripLayout = $884F
KingOfHeartsRankStripLayout = $8873
AceOfDiamondsRankStripLayout = $8897
TwoOfDiamondsRankStripLayout = $88BB
ThreeOfDiamondsRankStripLayout = $88DF
FourOfDiamondsRankStripLayout = $8903
FiveOfDiamondsRankStripLayout = $8927
SixOfDiamondsRankStripLayout = $894B
SevenOfDiamondsRankStripLayout = $896F
EightOfDiamondsRankStripLayout = $8993
NineOfDiamondsRankStripLayout = $89B7
TenOfDiamondsRankStripLayout = $89DB
JackOfDiamondsRankStripLayout = $89FF
QueenOfDiamondsRankStripLayout = $8A23
KingOfDiamondsRankStripLayout = $8A47
AceOfClubsRankStripLayout = $8A6B
TwoOfClubsRankStripLayout = $8A8F
ThreeOfClubsRankStripLayout = $8AB3
FourOfClubsRankStripLayout = $8AD7
FiveOfClubsRankStripLayout = $8AFB
SixOfClubsRankStripLayout = $8B1F
SevenOfClubsRankStripLayout = $8B43
EightOfClubsRankStripLayout = $8B67
NineOfClubsRankStripLayout = $8B8B
TenOfClubsRankStripLayout = $8BAF
JackOfClubsRankStripLayout = $8BD3
QueenOfClubsRankStripLayout = $8BF7
KingOfClubsRankStripLayout = $8C1B

; Full card faces, in suit order.
AceOfSpadesFaceLayout = $8C3F
TwoOfSpadesFaceLayout = $8CA3
ThreeOfSpadesFaceLayout = $8D07
FourOfSpadesFaceLayout = $8D6B
FiveOfSpadesFaceLayout = $8DCF
SixOfSpadesFaceLayout = $8E33
SevenOfSpadesFaceLayout = $8E97
EightOfSpadesFaceLayout = $8EFB
NineOfSpadesFaceLayout = $8F5F
TenOfSpadesFaceLayout = $8FC3
JackOfSpadesFaceLayout = $9027
QueenOfSpadesFaceLayout = $907B
KingOfSpadesFaceLayout = $90CF
AceOfHeartsFaceLayout = $9123
TwoOfHeartsFaceLayout = $9187
ThreeOfHeartsFaceLayout = $91EB
FourOfHeartsFaceLayout = $924F
FiveOfHeartsFaceLayout = $92B3
SixOfHeartsFaceLayout = $9317
SevenOfHeartsFaceLayout = $937B
EightOfHeartsFaceLayout = $93DF
NineOfHeartsFaceLayout = $9443
TenOfHeartsFaceLayout = $94A7
JackOfHeartsFaceLayout = $950B
QueenOfHeartsFaceLayout = $955F
KingOfHeartsFaceLayout = $95B3
AceOfDiamondsFaceLayout = $9607
TwoOfDiamondsFaceLayout = $966B
ThreeOfDiamondsFaceLayout = $96CF
FourOfDiamondsFaceLayout = $9733
FiveOfDiamondsFaceLayout = $9797
SixOfDiamondsFaceLayout = $97FB
SevenOfDiamondsFaceLayout = $985F
EightOfDiamondsFaceLayout = $98C3
NineOfDiamondsFaceLayout = $9927
TenOfDiamondsFaceLayout = $998B
JackOfDiamondsFaceLayout = $99EF
QueenOfDiamondsFaceLayout = $9A43
KingOfDiamondsFaceLayout = $9A97
AceOfClubsFaceLayout = $9AEB
TwoOfClubsFaceLayout = $9B4F
ThreeOfClubsFaceLayout = $9BB3
FourOfClubsFaceLayout = $9C17
FiveOfClubsFaceLayout = $9C7B
SixOfClubsFaceLayout = $9CDF
SevenOfClubsFaceLayout = $9D43
EightOfClubsFaceLayout = $9DA7
NineOfClubsFaceLayout = $9E0B
TenOfClubsFaceLayout = $9E6F
JackOfClubsFaceLayout = $9ED3
QueenOfClubsFaceLayout = $9F27
KingOfClubsFaceLayout = $9F7B

; Table markers, card backs, badges, numbers and cursors.
DownRightHandLayout = $9FCF
DownLeftHandLayout = $9FDB
CardBackStripLayout = $9FE7
CardBackFaceLayout = $A00B
BluePassBadgeLayout = $A03F
Number0Layout = $A05B
Number1Layout = $A067
Number2Layout = $A073
Number3Layout = $A07F
Number4Layout = $A08B
Number5Layout = $A097
Number6Layout = $A0A3
Number7Layout = $A0AF
Number8Layout = $A0BB
Number9Layout = $A0C7
Number10Layout = $A0D3
Number11Layout = $A0DF
Number12Layout = $A0EB
Number13Layout = $A0F7
GoldTally1Layout = $A103
GoldTally2Layout = $A11F
GoldTally3Layout = $A13B
GoldTally4Layout = $A157
GoldPassBadgeLayout = $A173
GoldOutlineCursorLayout = $A18F
WinBadgeLayout = $A1C3
UpRightHandLayout = $A1D7
UpLeftHandLayout = $A1E3
WhiteSquareLayout = $A1EF

; Alternate bank-relative layout pointers selected by the low bit of $0354.
dataStruct AlternateMetaspriteLayoutPointers: MetaspriteLayoutDirectory, {
  offsets_by_layout = [
    GoldOutlineCursorLayout, AceOfSpadesRankStripLayout, TwoOfSpadesRankStripLayout, ThreeOfSpadesRankStripLayout,
    FourOfSpadesRankStripLayout, FiveOfSpadesRankStripLayout, SixOfSpadesRankStripLayout, SevenOfSpadesRankStripLayout,
    EightOfSpadesRankStripLayout, NineOfSpadesRankStripLayout, TenOfSpadesRankStripLayout, JackOfSpadesRankStripLayout,
    QueenOfSpadesRankStripLayout, KingOfSpadesRankStripLayout, DownRightHandLayout, DownLeftHandLayout,
    CardBackStripLayout, AceOfHeartsRankStripLayout, TwoOfHeartsRankStripLayout, ThreeOfHeartsRankStripLayout,
    FourOfHeartsRankStripLayout, FiveOfHeartsRankStripLayout, SixOfHeartsRankStripLayout, SevenOfHeartsRankStripLayout,
    EightOfHeartsRankStripLayout, NineOfHeartsRankStripLayout, TenOfHeartsRankStripLayout, JackOfHeartsRankStripLayout,
    QueenOfHeartsRankStripLayout, KingOfHeartsRankStripLayout, BluePassBadgeLayout, GoldTally1Layout,
    GoldTally2Layout, AceOfClubsRankStripLayout, TwoOfClubsRankStripLayout, ThreeOfClubsRankStripLayout,
    FourOfClubsRankStripLayout, FiveOfClubsRankStripLayout, SixOfClubsRankStripLayout, SevenOfClubsRankStripLayout,
    EightOfClubsRankStripLayout, NineOfClubsRankStripLayout, TenOfClubsRankStripLayout, JackOfClubsRankStripLayout,
    QueenOfClubsRankStripLayout, KingOfClubsRankStripLayout, GoldTally3Layout, GoldTally4Layout,
    GoldPassBadgeLayout, AceOfDiamondsRankStripLayout, TwoOfDiamondsRankStripLayout, ThreeOfDiamondsRankStripLayout,
    FourOfDiamondsRankStripLayout, FiveOfDiamondsRankStripLayout, SixOfDiamondsRankStripLayout, SevenOfDiamondsRankStripLayout,
    EightOfDiamondsRankStripLayout, NineOfDiamondsRankStripLayout, TenOfDiamondsRankStripLayout, JackOfDiamondsRankStripLayout,
    QueenOfDiamondsRankStripLayout, KingOfDiamondsRankStripLayout, GoldOutlineCursorLayout, WinBadgeLayout,
    UpRightHandLayout, AceOfSpadesFaceLayout, TwoOfSpadesFaceLayout, ThreeOfSpadesFaceLayout,
    FourOfSpadesFaceLayout, FiveOfSpadesFaceLayout, SixOfSpadesFaceLayout, SevenOfSpadesFaceLayout,
    EightOfSpadesFaceLayout, NineOfSpadesFaceLayout, TenOfSpadesFaceLayout, JackOfSpadesFaceLayout,
    QueenOfSpadesFaceLayout, KingOfSpadesFaceLayout, UpRightHandLayout, UpLeftHandLayout,
    CardBackFaceLayout, AceOfHeartsFaceLayout, TwoOfHeartsFaceLayout, ThreeOfHeartsFaceLayout,
    FourOfHeartsFaceLayout, FiveOfHeartsFaceLayout, SixOfHeartsFaceLayout, SevenOfHeartsFaceLayout,
    EightOfHeartsFaceLayout, NineOfHeartsFaceLayout, TenOfHeartsFaceLayout, JackOfHeartsFaceLayout,
    QueenOfHeartsFaceLayout, KingOfHeartsFaceLayout, WhiteSquareLayout, WhiteSquareLayout,
    WhiteSquareLayout, AceOfClubsFaceLayout, TwoOfClubsFaceLayout, ThreeOfClubsFaceLayout,
    FourOfClubsFaceLayout, FiveOfClubsFaceLayout, SixOfClubsFaceLayout, SevenOfClubsFaceLayout,
    EightOfClubsFaceLayout, NineOfClubsFaceLayout, TenOfClubsFaceLayout, JackOfClubsFaceLayout,
    QueenOfClubsFaceLayout, KingOfClubsFaceLayout, WhiteSquareLayout, WhiteSquareLayout,
    WhiteSquareLayout, AceOfDiamondsFaceLayout, TwoOfDiamondsFaceLayout, ThreeOfDiamondsFaceLayout,
    FourOfDiamondsFaceLayout, FiveOfDiamondsFaceLayout, SixOfDiamondsFaceLayout, SevenOfDiamondsFaceLayout,
    EightOfDiamondsFaceLayout, NineOfDiamondsFaceLayout, TenOfDiamondsFaceLayout, JackOfDiamondsFaceLayout,
    QueenOfDiamondsFaceLayout, KingOfDiamondsFaceLayout, WhiteSquareLayout, WhiteSquareLayout,
    Number0Layout, Number1Layout, Number2Layout, Number3Layout,
    Number4Layout, Number5Layout, Number6Layout, Number7Layout,
    Number8Layout, Number9Layout, Number10Layout, Number11Layout,
    Number12Layout, Number13Layout, WhiteSquareLayout, WhiteSquareLayout,
    WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout,
    WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout,
    WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout,
    WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout,
  ]
}

; Default bank-relative layout pointers. The sorter uses the first word as a Y anchor.
dataStruct MetaspriteLayoutPointers: MetaspriteLayoutDirectory, {
  offsets_by_layout = [
    GoldOutlineCursorLayout, AceOfSpadesRankStripLayout, TwoOfSpadesRankStripLayout, ThreeOfSpadesRankStripLayout,
    FourOfSpadesRankStripLayout, FiveOfSpadesRankStripLayout, SixOfSpadesRankStripLayout, SevenOfSpadesRankStripLayout,
    EightOfSpadesRankStripLayout, NineOfSpadesRankStripLayout, TenOfSpadesRankStripLayout, JackOfSpadesRankStripLayout,
    QueenOfSpadesRankStripLayout, KingOfSpadesRankStripLayout, DownRightHandLayout, DownLeftHandLayout,
    CardBackStripLayout, AceOfHeartsRankStripLayout, TwoOfHeartsRankStripLayout, ThreeOfHeartsRankStripLayout,
    FourOfHeartsRankStripLayout, FiveOfHeartsRankStripLayout, SixOfHeartsRankStripLayout, SevenOfHeartsRankStripLayout,
    EightOfHeartsRankStripLayout, NineOfHeartsRankStripLayout, TenOfHeartsRankStripLayout, JackOfHeartsRankStripLayout,
    QueenOfHeartsRankStripLayout, KingOfHeartsRankStripLayout, BluePassBadgeLayout, GoldTally1Layout,
    GoldTally2Layout, AceOfDiamondsRankStripLayout, TwoOfDiamondsRankStripLayout, ThreeOfDiamondsRankStripLayout,
    FourOfDiamondsRankStripLayout, FiveOfDiamondsRankStripLayout, SixOfDiamondsRankStripLayout, SevenOfDiamondsRankStripLayout,
    EightOfDiamondsRankStripLayout, NineOfDiamondsRankStripLayout, TenOfDiamondsRankStripLayout, JackOfDiamondsRankStripLayout,
    QueenOfDiamondsRankStripLayout, KingOfDiamondsRankStripLayout, GoldTally3Layout, GoldTally4Layout,
    GoldPassBadgeLayout, AceOfClubsRankStripLayout, TwoOfClubsRankStripLayout, ThreeOfClubsRankStripLayout,
    FourOfClubsRankStripLayout, FiveOfClubsRankStripLayout, SixOfClubsRankStripLayout, SevenOfClubsRankStripLayout,
    EightOfClubsRankStripLayout, NineOfClubsRankStripLayout, TenOfClubsRankStripLayout, JackOfClubsRankStripLayout,
    QueenOfClubsRankStripLayout, KingOfClubsRankStripLayout, GoldOutlineCursorLayout, WinBadgeLayout,
    UpRightHandLayout, AceOfSpadesFaceLayout, TwoOfSpadesFaceLayout, ThreeOfSpadesFaceLayout,
    FourOfSpadesFaceLayout, FiveOfSpadesFaceLayout, SixOfSpadesFaceLayout, SevenOfSpadesFaceLayout,
    EightOfSpadesFaceLayout, NineOfSpadesFaceLayout, TenOfSpadesFaceLayout, JackOfSpadesFaceLayout,
    QueenOfSpadesFaceLayout, KingOfSpadesFaceLayout, UpRightHandLayout, UpLeftHandLayout,
    CardBackFaceLayout, AceOfHeartsFaceLayout, TwoOfHeartsFaceLayout, ThreeOfHeartsFaceLayout,
    FourOfHeartsFaceLayout, FiveOfHeartsFaceLayout, SixOfHeartsFaceLayout, SevenOfHeartsFaceLayout,
    EightOfHeartsFaceLayout, NineOfHeartsFaceLayout, TenOfHeartsFaceLayout, JackOfHeartsFaceLayout,
    QueenOfHeartsFaceLayout, KingOfHeartsFaceLayout, WhiteSquareLayout, WhiteSquareLayout,
    WhiteSquareLayout, AceOfDiamondsFaceLayout, TwoOfDiamondsFaceLayout, ThreeOfDiamondsFaceLayout,
    FourOfDiamondsFaceLayout, FiveOfDiamondsFaceLayout, SixOfDiamondsFaceLayout, SevenOfDiamondsFaceLayout,
    EightOfDiamondsFaceLayout, NineOfDiamondsFaceLayout, TenOfDiamondsFaceLayout, JackOfDiamondsFaceLayout,
    QueenOfDiamondsFaceLayout, KingOfDiamondsFaceLayout, WhiteSquareLayout, WhiteSquareLayout,
    WhiteSquareLayout, AceOfClubsFaceLayout, TwoOfClubsFaceLayout, ThreeOfClubsFaceLayout,
    FourOfClubsFaceLayout, FiveOfClubsFaceLayout, SixOfClubsFaceLayout, SevenOfClubsFaceLayout,
    EightOfClubsFaceLayout, NineOfClubsFaceLayout, TenOfClubsFaceLayout, JackOfClubsFaceLayout,
    QueenOfClubsFaceLayout, KingOfClubsFaceLayout, WhiteSquareLayout, WhiteSquareLayout,
    Number0Layout, Number1Layout, Number2Layout, Number3Layout,
    Number4Layout, Number5Layout, Number6Layout, Number7Layout,
    Number8Layout, Number9Layout, Number10Layout, Number11Layout,
    Number12Layout, Number13Layout, WhiteSquareLayout, WhiteSquareLayout,
    WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout,
    WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout,
    WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout,
    WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout, WhiteSquareLayout,
  ]
}

; Each layout stores a Y anchor and eight-byte OBJ rows. X = $FFFF ends the layout.
MetaspriteLayouts:
  includeAsset("../assets/graphics/bank03-metasprite-layouts.json", "uttori.data.raw")

; Move the inspection offset at $0296 for the recognized held-button combinations.
MoveInspectionWorkRamIndex:
  PHP
  REP #$20
  LDA.w InspectionInputRepeatDelay & $FFFF
  BEQ CheckInspectionButtonChords
  DEC.w InspectionInputRepeatDelay & $FFFF
  LDA.w InspectionInputRepeatDelay & $FFFF
  CMP.w #$0002
  BCS SkipInspectionWhileRepeating
CheckInspectionButtonChords:
  LDX.w Joypad1Held & $FFFF
  CPX.w #$8800
  BEQ AdvanceInspectionOneRow
  CPX.w #$8400
  BEQ RewindInspectionOneRow
  CPX.w #$8200
  BEQ RewindInspectionOneWord
  CPX.w #$8100
  BEQ AdvanceInspectionOneWord
  CPX.w #$0840
  BEQ AdvanceInspectionOnePage
  CPX.w #$0440
  BEQ RewindInspectionOnePage
SkipInspectionWhileRepeating:
  JML.l (ReturnFromInspectionInput & $7FFFFF)
AdvanceInspectionOneRow:
  LDA.w WorkRamInspectionOffset & $FFFF
  CLC
  ADC.w #$0010
  STA.w WorkRamInspectionOffset & $FFFF
  JML.l (ReloadInspectionRepeatDelay & $7FFFFF)
RewindInspectionOneRow:
  LDA.w WorkRamInspectionOffset & $FFFF
  SEC
  SBC.w #$0010
  STA.w WorkRamInspectionOffset & $FFFF
  JML.l (ReloadInspectionRepeatDelay & $7FFFFF)
AdvanceInspectionOnePage:
  LDA.w WorkRamInspectionOffset & $FFFF
  CLC
  ADC.w #$0100
  STA.w WorkRamInspectionOffset & $FFFF
  JML.l (ReloadInspectionRepeatDelay & $7FFFFF)
RewindInspectionOnePage:
  LDA.w WorkRamInspectionOffset & $FFFF
  SEC
  SBC.w #$0100
  STA.w WorkRamInspectionOffset & $FFFF
  JML.l (ReloadInspectionRepeatDelay & $7FFFFF)
AdvanceInspectionOneWord:
  INC.w WorkRamInspectionOffset & $FFFF
  INC.w WorkRamInspectionOffset & $FFFF
  JML.l (ReloadInspectionRepeatDelay & $7FFFFF)
RewindInspectionOneWord:
  DEC.w WorkRamInspectionOffset & $FFFF
  DEC.w WorkRamInspectionOffset & $FFFF
  JML.l (ReloadInspectionRepeatDelay & $7FFFFF)
ReloadInspectionRepeatDelay:
  LDA.w InspectionInputRepeatDelay & $FFFF
  BEQ StartInspectionRepeatDelay
  LDA.w #$0004
  STA.w InspectionInputRepeatDelay & $FFFF
  JML.l (WaitForInspectionInputFrames & $7FFFFF)
; An initial press waits seven frames. A repeated move reloads four.
StartInspectionRepeatDelay:
  LDA.w #$0007
  STA.w InspectionInputRepeatDelay & $FFFF
WaitForInspectionInputFrames:
  WAI
  WAI
ReturnFromInspectionInput:
  PLP
  RTL

; Preserve the candidate page before rebuilding the comparison workspace.
EvaluateStagedHandAgainstPlay:
  PHP
  REP #$20
  LDX.w #$0000
BackUpNextStagedHandCandidateWord:
  LDA.l $7EEC00,x
  STA.l $7E6C00,x
  INX
  INX
  CPX.w #$0300
  BCC BackUpNextStagedHandCandidateWord
  LDY.w #$0000
ClearNextDiscardComparisonWord:
  LDA.w #$0000
  STA.w $0680,y
  INY
  INY
  CPY.w #$0070
  BCC ClearNextDiscardComparisonWord
  LDY.w #$0000
  LDX.w $0518
  LDA.l $7EE000,x
  BEQ StageSecondCandidateDiscardRecord
  LDA.l $7E6000,x
  STA.w $0680
  LDA.l $7EE002,x
  STA.w $0682
  LDA.l $7EE004,x
  STA.w $0684
  LDA.l $7EE006,x
  STA.w $0686
  LDA.l $7EE008,x
  STA.w $0688
  LDA.l $7EE00A,x
  STA.w $068A
  LDA.l $7EE00C,x
  STA.w $068C
StageSecondCandidateDiscardRecord:
  LDX.w $051A
  LDA.l $7EE000,x
  BEQ StageThirdCandidateDiscardRecord
  LDA.l $7EE000,x
  STA.w $0690
  LDA.l $7EE002,x
  STA.w $0692
  LDA.l $7EE004,x
  STA.w $0694
  LDA.l $7EE006,x
  STA.w $0696
  LDA.l $7EE008,x
  STA.w $0698
  LDA.l $7EE00A,x
  STA.w $069A
  LDA.l $7EE00C,x
  STA.w $069C
StageThirdCandidateDiscardRecord:
  LDX.w $051C
  LDA.l $7EE000,x
  BEQ StageFourthCandidateDiscardRecord
  LDA.l $7EE000,x
  STA.w $06A0
  LDA.l $7EE002,x
  STA.w $06A2
  LDA.l $7EE004,x
  STA.w $06A4
  LDA.l $7EE006,x
  STA.w $06A6
  LDA.l $7EE008,x
  STA.w $06A8
  LDA.l $7EE00A,x
  STA.w $06AA
  LDA.l $7EE00C,x
  STA.w $06AC
StageFourthCandidateDiscardRecord:
  LDX.w $051E
  LDA.l $7EE000,x
  BEQ StageFifthCandidateDiscardRecord
  LDA.l $7EE000,x
  STA.w $06B0
  LDA.l $7EE002,x
  STA.w $06B2
  LDA.l $7EE004,x
  STA.w $06B4
  LDA.l $7EE006,x
  STA.w $06B6
  LDA.l $7EE008,x
  STA.w $06B8
  LDA.l $7EE00A,x
  STA.w $06BA
  LDA.l $7EE00C,x
  STA.w $06BC
StageFifthCandidateDiscardRecord:
  LDX.w $0520
  LDA.l $7EE000,x
  BEQ StageSixthCandidateDiscardRecord
  LDA.l $7EE000,x
  STA.w $06C0
  LDA.l $7EE002,x
  STA.w $06C2
  LDA.l $7EE004,x
  STA.w $06C4
  LDA.l $7EE006,x
  STA.w $06C6
  LDA.l $7EE008,x
  STA.w $06C8
  LDA.l $7EE00A,x
  STA.w $06CA
  LDA.l $7EE00C,x
  STA.w $06CC
StageSixthCandidateDiscardRecord:
  LDX.w $0522
  LDA.l $7EE000,x
  BEQ BeginStagedHandPage0E00Scan
  LDA.l $7EE000,x
  STA.w $06D0
  LDA.l $7EE002,x
  STA.w $06D2
  LDA.l $7EE004,x
  STA.w $06D4
  LDA.l $7EE006,x
  STA.w $06D6
  LDA.l $7EE008,x
  STA.w $06D8
  LDA.l $7EE00A,x
  STA.w $06DA
  LDA.l $7EE00C,x
  STA.w $06DC
BeginStagedHandPage0E00Scan:
  LDX.w #$0E00
ScanComparedHandCandidate:
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ReturnFromStagedHandEvaluation
  LDA.l $7EE002,x
  BEQ AdvanceComparedHandCandidate
  LDA.l $7EE000,x
  STA.w $06E0
  LDA.l $7EE002,x
  STA.w $06E2
  LDA.l $7EE004,x
  STA.w $06E4
  LDA.l $7EE006,x
  STA.w $06E6
  LDA.l $7EE008,x
  STA.w $06E8
  LDA.l $7EE00A,x
  STA.w $06EA
  LDA.l $7EE00C,x
  STA.w $06EC
  JML.l (ReturnFromStagedHandEvaluation & $7FFFFF)
AdvanceComparedHandCandidate:
  TXA
  CLC
  ADC.w #$0010
  TAX
  CPX.w #$0F00
  BCS ReturnFromStagedHandEvaluation
  JML.l (ScanComparedHandCandidate & $7FFFFF)
ReturnFromStagedHandEvaluation:
  PLP
  RTL

; Convert the supplied seat's packed BCD score into the staged tilemap.
BuildScoreTilesForSeat:
  PHP
  REP #$20
  PHX
  PHY
  TYX
  LDA.l (ScoreSeatTileRowOffsets & $7FFFFF),x
  TAY
  LDA.w PlayerScoresBcd & $FFFF,x
  XBA
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0420,y
  LDA.w PlayerScoresBcd & $FFFF,x
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0422,y
  LDA.w PlayerScoresBcd & $FFFF,x
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0424,y
  LDA.w #$24B0
  STA.w $0426,y
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  ASL
  TAX
  LDA.l (ScoreSeatTileRowOffsets & $7FFFFF),x
  TAY
  LDA.w PlayerScoresBcd & $FFFF,x
  XBA
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0420,y
  LDA.w PlayerScoresBcd & $FFFF,x
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0422,y
  LDA.w PlayerScoresBcd & $FFFF,x
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0424,y
  LDA.w #$24B0
  STA.w $0426,y
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  ASL
  TAX
  LDA.l (ScoreSeatTileRowOffsets & $7FFFFF),x
  TAY
  LDA.w $0418,x
  XBA
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0460,y
  LDA.w $0418,x
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0462,y
  LDA.w $0418,x
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0464,y
  LDA.w #$24B0
  STA.w $0466,y
  SEP #$20
  WAI
  LDX.w #$61A2
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0424
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0038
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$6202
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0464
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0038
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  REP #$20
  PLY
  PLX
  PLP
  RTL

; Select the active seat, stage its digits, and calculate its score adjustment.
BuildScoreTilesForActiveSeat:
  PHP
  REP #$20
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  ASL
  TAX
  LDA.l (ScoreSeatTileRowOffsets & $7FFFFF),x
  TAY
  LDA.w PlayerScoresBcd & $FFFF,x
  XBA
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0420,y
  LDA.w PlayerScoresBcd & $FFFF,x
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0422,y
  LDA.w PlayerScoresBcd & $FFFF,x
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0424,y
  LDA.w #$24B0
  STA.w $0426,y
  LDA.w RemainingCardCountsBySeat & $FFFF,x
  STA.w $0250
  CMP.w #$000A
  BCC ScalePenaltyByRetainedTwos

; Count one extra doubling when the opponent retained ten or more cards.
AddLargeHandPenaltyDoubling:
  INC.w RetainedTwoCountsBySeat & $FFFF,x

; Double the base penalty for each retained two and for the extra large-hand penalty, then apply the
; magic multiplier.
ScalePenaltyByRetainedTwos:
  LDA.w RetainedTwoCountsBySeat & $FFFF,x
  TAY
  LDA.w $0250
CheckPenaltyDoublingCount:
  CPY.w #$0000
  BEQ CachePenaltyBeforeMagicMultiplier
  ASL
  DEY
  JML.l (CheckPenaltyDoublingCount & $7FFFFF)
CachePenaltyBeforeMagicMultiplier:
  STA.w $0250
  STA.w $0252
  LDA.w MagicMenuChoice & $FFFF
  CMP.w #$0005
  BEQ DoublePenaltyForMagicChoice
  CMP.w #$0006
  BEQ TripleMagicPenalty
  JML.l (ClearScoreAdjustmentBeforeBcd & $7FFFFF)
DoublePenaltyForMagicChoice:
  LDA.w $0250
  CLC
  ADC.w $0250
  STA.w $0250
  JML.l (ClearScoreAdjustmentBeforeBcd & $7FFFFF)

; Add the base penalty three times before converting it to BCD.
TripleMagicPenalty:
  LDA.w $0250
  CLC
  ADC.w $0250
  ADC.w $0250
  STA.w $0250
ClearScoreAdjustmentBeforeBcd:
  STZ.w $0418,x
  SED
SubtractPenaltyFromPackedScore:
  LDA.w $0250
  BEQ RestoreBinaryModeAfterPenalty
  LDA.w $0418,x
  CLC
  ADC.w #$0001
  STA.w $0418,x
  DEC.w $0250
  JML.l (SubtractPenaltyFromPackedScore & $7FFFFF)
RestoreBinaryModeAfterPenalty:
  CLD
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  ASL
  TAX
  LDA.l (ScoreSeatTileRowOffsets & $7FFFFF),x
  TAY
  LDA.w $0418,x
  XBA
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0460,y
  LDA.w $0418,x
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0462,y
  LDA.w $0418,x
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0464,y
  LDA.w #$24B0
  STA.w $0466,y
  SEP #$20
  WAI
  LDX.w #$61A2
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0424
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0038
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$6202
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0464
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0038
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  REP #$20
  PLP
  RTL

; Even seat indices select the destination byte offset in the staged score row.
ScoreSeatTileRowOffsets:
  dw $0034, $0004, $0014, $0024

; Convert all four BCD scores into their staged tilemap slots.
BuildScoreTilesForAllSeats:
  PHP
  REP #$20
  LDX.w #$0000
  LDA.l (ScoreSeatTileRowOffsets & $7FFFFF),x
  TAY
  LDA.w PlayerScoresBcd & $FFFF,x
  XBA
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0420,y
  LDA.w PlayerScoresBcd & $FFFF,x
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0422,y
  LDA.w PlayerScoresBcd & $FFFF,x
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0424,y
  LDA.w #$24B0
  STA.w $0426,y
  LDX.w #$0002
  LDA.l (ScoreSeatTileRowOffsets & $7FFFFF),x
  TAY
  LDA.w PlayerScoresBcd & $FFFF,x
  XBA
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0420,y
  LDA.w PlayerScoresBcd & $FFFF,x
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0422,y
  LDA.w PlayerScoresBcd & $FFFF,x
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0424,y
  LDA.w #$24B0
  STA.w $0426,y
  LDX.w #$0004
  LDA.l (ScoreSeatTileRowOffsets & $7FFFFF),x
  TAY
  LDA.w PlayerScoresBcd & $FFFF,x
  XBA
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0420,y
  LDA.w PlayerScoresBcd & $FFFF,x
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0422,y
  LDA.w PlayerScoresBcd & $FFFF,x
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0424,y
  LDA.w #$24B0
  STA.w $0426,y
  LDX.w #$0006
  LDA.l (ScoreSeatTileRowOffsets & $7FFFFF),x
  TAY
  LDA.w PlayerScoresBcd & $FFFF,x
  XBA
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0420,y
  LDA.w PlayerScoresBcd & $FFFF,x
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0422,y
  LDA.w PlayerScoresBcd & $FFFF,x
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.w $0424,y
  LDA.w #$24B0
  STA.w $0426,y
  LDY.w #$0000
ClearNextSecondaryScoreTile:
  LDA.w #$0000
  STA.w $0464,y
  INY
  INY
  CPY.w #$0038
  BCC ClearNextSecondaryScoreTile
  SEP #$20
  WAI
  LDX.w #$61A2
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0424
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0038
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$6202
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0464
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0038
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  REP #$20
  PLP
  RTL

; Scan the four 13-slot hand records. Store each seat’s card count at $1760 and its count of twos at
; $1768.
CountRemainingCardsAndTwos:
  PHP
  REP #$20
  STZ.w RemainingCardCountsBySeat & $FFFF
  STZ.w (RemainingCardCountsBySeat + $02) & $FFFF
  STZ.w (RemainingCardCountsBySeat + $04) & $FFFF
  STZ.w (RemainingCardCountsBySeat + $06) & $FFFF
  LDY.w #$0000
  LDX.w #$0000
CountNextPlayerHandCard:
  LDA.w SeatHandRecords & $FFFF,x
  BEQ AdvancePlayerHandCountSlot
  INC.w RemainingCardCountsBySeat & $FFFF
  AND.w #$000F
  CMP.w #$0002
  BNE AdvancePlayerHandCountSlot
  INY
AdvancePlayerHandCountSlot:
  INX
  INX
  CPX.w #$001A
  BCC CountNextPlayerHandCard
  STY.w RetainedTwoCountsBySeat & $FFFF
  STZ.w $0250
  LDY.w #$0000
  LDX.w #$0000
CountNextFirstOpponentHandCard:
  LDA.w $17A0,x
  BEQ AdvanceFirstOpponentHandCountSlot
  INC.w (RemainingCardCountsBySeat + $02) & $FFFF
  AND.w #$000F
  CMP.w #$0002
  BNE AdvanceFirstOpponentHandCountSlot
  INY
AdvanceFirstOpponentHandCountSlot:
  INX
  INX
  CPX.w #$001A
  BCC CountNextFirstOpponentHandCard
  STY.w (RetainedTwoCountsBySeat + $02) & $FFFF
  STZ.w $0250
  LDY.w #$0000
  LDX.w #$0000
CountNextSecondOpponentHandCard:
  LDA.w $17C0,x
  BEQ AdvanceSecondOpponentHandCountSlot
  INC.w (RemainingCardCountsBySeat + $04) & $FFFF
  AND.w #$000F
  CMP.w #$0002
  BNE AdvanceSecondOpponentHandCountSlot
  INY
AdvanceSecondOpponentHandCountSlot:
  INX
  INX
  CPX.w #$001A
  BCC CountNextSecondOpponentHandCard
  STY.w (RetainedTwoCountsBySeat + $04) & $FFFF
  LDY.w #$0000
  LDX.w #$0000
CountNextThirdOpponentHandCard:
  LDA.w $17E0,x
  BEQ AdvanceThirdOpponentHandCountSlot
  INC.w (RemainingCardCountsBySeat + $06) & $FFFF
  AND.w #$000F
  CMP.w #$0002
  BNE AdvanceThirdOpponentHandCountSlot
  INY
AdvanceThirdOpponentHandCountSlot:
  INX
  INX
  CPX.w #$001A
  BCC CountNextThirdOpponentHandCard
  STY.w (RetainedTwoCountsBySeat + $06) & $FFFF
  LDA.w #$0032
  STA.w $1B64
  STA.w $1B66
  STA.w $1B68
  STA.w $1B6A
  LDA.w #$0009
  STA.w $1A64
  LDA.w #$0049
  STA.w $1A66
  LDA.w #$0089
  STA.w $1A68
  LDA.w #$00C1
  STA.w $1A6A
  LDA.w (RemainingCardCountsBySeat + $02) & $FFFF
  CLC
  ADC.w #$0080
  STA.w $1C64
  LDA.w (RemainingCardCountsBySeat + $04) & $FFFF
  CLC
  ADC.w #$0080
  STA.w $1C66
  LDA.w (RemainingCardCountsBySeat + $06) & $FFFF
  CLC
  ADC.w #$0080
  STA.w $1C68
  LDA.w RemainingCardCountsBySeat & $FFFF
  CLC
  ADC.w #$0080
  STA.w $1C6A
  LDA.w #$0000
  STA.w $0250
; The display also needs the seat index for the selected hand count.
FindSeatMatchingSelectedCardCount:
  LDY.w #$0000
  LDA.w RemainingCardCountsBySeat & $FFFF
  CMP.w $0250
  BEQ StoreSelectedCardCountAndSeat
  INY
  LDA.w (RemainingCardCountsBySeat + $02) & $FFFF
  CMP.w $0250
  BEQ StoreSelectedCardCountAndSeat
  INY
  LDA.w (RemainingCardCountsBySeat + $04) & $FFFF
  CMP.w $0250
  BEQ StoreSelectedCardCountAndSeat
  INY
  LDA.w (RemainingCardCountsBySeat + $06) & $FFFF
  CMP.w $0250
  BEQ StoreSelectedCardCountAndSeat
  INC.w $0250
  LDA.w $0250
  CMP.w #$000C
  BCC FindSeatMatchingSelectedCardCount
StoreSelectedCardCountAndSeat:
  LDA.w $0250
  STA.w $1770
  TYA
  STA.w $1772
  LDA.w $1770
  BNE ReturnFromRemainingCardCount
  LDA.w #$0001
  STA.w $02DC
  LDA.w $1772
  STA.w $02DA
ReturnFromRemainingCardCount:
  PLP
  RTL

; Save the candidate workspace before searching the staged hand records.
SearchCandidateRecordsWithStagedHand:
  PHP
  REP #$20
  STZ.w TurnFrameCounter & $FFFF
  LDA.w #$0000
  STA.w $0510
  LDX.w #$E400
  LDY.w #$7400
  LDA.w #$0600
  MVN $7E,$7E
RestoreHandSearchCandidatePage:
  LDX.w #$7400
  LDY.w #$E400
  LDA.w #$0600
  MVN $7E,$7E
InitializeHandSearchPage0400:
  LDA.w #$0400
  STA.w $0502
  LDA.w #$0600
  STA.w $0504
  LDA.w #$0800
  STA.w $0506
  STZ.w $0530
  LDX.w $0500
  CPX.w #$0400
  BCS EndHandSearchPage0000Pass
  LDA.l $7EE00E,x
  STA.w $02C2
  CMP.w #$FFFF
  BNE CheckHandSearchPage0000Weight
  JML.l (RestartHandSearchPage0400 & $7FFFFF)
EndHandSearchPage0000Pass:
  JML.l (ReturnFromCandidateHandSearch & $7FFFFF)
CheckHandSearchPage0000Weight:
  LDA.l $7EE000,x
  BNE LoadHandSearchPage0000Candidate
  INC.w $0530
  JML.l (ScanHandSearchPage0000 & $7FFFFF)
LoadHandSearchPage0000Candidate:
  LDA.w $0500
  STA.w $02C6
  JSR.w (LoadSelectedCandidateCardWords & $FFFF)
RestartHandSearchPage0400:
  LDA.w #$0400
  STA.w $0502
  LDX.w #$E600
  LDY.w #$8600
  LDA.w #$0400
  MVN $7E,$7E
RestoreHandSearchPage0600:
  LDX.w #$8600
  LDY.w #$E600
  LDA.w #$0400
  MVN $7E,$7E
InitializeHandSearchPage0600:
  LDA.w #$0600
  STA.w $0504
  LDA.w #$0800
  STA.w $0506
  STZ.w $0532
  LDX.w $0502
  CPX.w #$0600
  BCS EndHandSearchPage0400Pass
  LDA.l $7EE00E,x
  STA.w $02C2
  CMP.w #$FFFF
  BNE CheckHandSearchPage0400Weight
  JML.l (RestartHandSearchPage0600 & $7FFFFF)
EndHandSearchPage0400Pass:
  JML.l (ScanHandSearchPage0000 & $7FFFFF)
CheckHandSearchPage0400Weight:
  LDA.l $7EE000,x
  BNE LoadHandSearchPage0400Candidate
  INC.w $0532
  JML.l (ScanHandSearchPage0400 & $7FFFFF)
LoadHandSearchPage0400Candidate:
  LDA.w $0502
  STA.w $02C6
  JSR.w (LoadSelectedCandidateCardWords & $FFFF)
RestartHandSearchPage0600:
  LDA.w #$0600
  STA.w $0504
  LDX.w #$E800
  LDY.w #$9800
  LDA.w #$0200
  MVN $7E,$7E
RestoreHandSearchPage0800:
  LDX.w #$9800
  LDY.w #$E800
  LDA.w #$0200
  MVN $7E,$7E
InitializeHandSearchPage0800:
  LDA.w #$0800
  STA.w $0506
  STZ.w $0534
  LDX.w $0504
  CPX.w #$0800
  BCS EndHandSearchPage0600Pass
  LDA.l $7EE00E,x
  STA.w $02C2
  CMP.w #$FFFF
  BNE CheckHandSearchPage0600Weight
  JML.l (RestartHandSearchPage0800 & $7FFFFF)
EndHandSearchPage0600Pass:
  JML.l (ScanHandSearchPage0400 & $7FFFFF)
CheckHandSearchPage0600Weight:
  LDA.l $7EE000,x
  BNE LoadHandSearchPage0600Candidate
  INC.w $0534
  JML.l (ScanHandSearchPage0600 & $7FFFFF)
LoadHandSearchPage0600Candidate:
  LDA.w $0504
  STA.w $02C6
  JSR.w (LoadSelectedCandidateCardWords & $FFFF)
RestartHandSearchPage0800:
  LDA.w #$0800
  STA.w $0506
CheckHandSearchPage0800Limit:
  LDX.w $0506
  CPX.w #$0A00
  BCS ScanHandSearchPage0600
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ScoreHandSearchPage0800Candidate
  LDA.l $7EE000,x
  BEQ CheckHandSearchPage0800Terminator
ScoreHandSearchPage0800Candidate:
  LDA.w $0506
  STA.w $02C6
  JSR.w (ScoreSelectedCandidateRecords & $FFFF)
CheckHandSearchPage0800Terminator:
  LDX.w $0506
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ScanHandSearchPage0600
  LDA.w $0506
  CLC
  ADC.w #$0010
  STA.w $0506
  JML.l (CheckHandSearchPage0800Limit & $7FFFFF)
ScanHandSearchPage0600:
  LDX.w $0504
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ScanHandSearchPage0400
  LDA.w $0504
  CLC
  ADC.w #$0010
  STA.w $0504
  LDA.w $0534
  BNE ResumeHandSearchPage0800
  JML.l (RestoreHandSearchPage0800 & $7FFFFF)
ResumeHandSearchPage0800:
  JML.l (InitializeHandSearchPage0800 & $7FFFFF)
ScanHandSearchPage0400:
  LDX.w $0502
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ScanHandSearchPage0000
  LDA.w $0502
  CLC
  ADC.w #$0010
  STA.w $0502
  LDA.w $0532
  BNE ResumeHandSearchPage0600
  JML.l (RestoreHandSearchPage0600 & $7FFFFF)
ResumeHandSearchPage0600:
  JML.l (InitializeHandSearchPage0600 & $7FFFFF)
ScanHandSearchPage0000:
  LDX.w $0500
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ReturnFromCandidateHandSearch
  LDA.w $0500
  CLC
  ADC.w #$0010
  STA.w $0500
  LDA.w $0530
  BNE ResumeHandSearchPage0400
  JML.l (RestoreHandSearchCandidatePage & $7FFFFF)
ResumeHandSearchPage0400:
  JML.l (InitializeHandSearchPage0400 & $7FFFFF)
ReturnFromCandidateHandSearch:
  PLP
  RTL

; Copy the chosen candidate's card and ranking words into the play workspace.
LoadSelectedCandidateCardWords:
  PHP
  REP #$20
  LDX.w $02C6
  LDA.l $7EE000,x
  STA.w $02B4
  LDA.l $7EE002,x
  STA.w $02B6
  LDA.l $7EE004,x
  STA.w $02B8
  LDA.l $7EE006,x
  STA.w $02BA
  LDA.l $7EE008,x
  STA.w $02BC
  LDA.l $7EE00A,x
  STA.w $02BE
  LDA.l $7EE00C,x
  STA.w $02C0
  LDA.l $7EE00E,x
  STA.w $02C2
  LDA.w $02C6
  AND.w #$0E00
  CLC
  ADC.w #$0200
  STA.w $02C4
WriteSelectedCandidateCardWords:
  LDX.w $02C4
  LDA.w $02C2
  CMP.w #$FFFF
  BEQ AdvanceSelectedCandidateToNextCard
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BNE ResetSelectedCandidateCardScan
  LDA.w $02C4
  AND.w #$0E00
  CLC
  ADC.w #$0200
  CMP.w #$0A00
  BCS AdvanceSelectedCandidateToNextCard
  STA.w $02C4
  JML.l (WriteSelectedCandidateCardWords & $7FFFFF)
AdvanceSelectedCandidateToNextCard:
  JML.l (ReadNextSelectedCandidateCard & $7FFFFF)
ResetSelectedCandidateCardScan:
  LDA.w #$0000
  STA.w $0254
ReadSelectedCandidateCardId:
  LDY.w $0254
  LDA.w $02B6,y
  BEQ AdvanceSelectedCandidatePresenceRecord
  LDA.w $02B6,y
  CMP.l $7EE002,x
  BEQ ZeroRecordContainingSelectedCandidateCard
  CMP.l $7EE004,x
  BEQ ZeroRecordContainingSelectedCandidateCard
  CMP.l $7EE006,x
  BEQ ZeroRecordContainingSelectedCandidateCard
  CMP.l $7EE008,x
  BEQ ZeroRecordContainingSelectedCandidateCard
  CMP.l $7EE00A,x
  BEQ ZeroRecordContainingSelectedCandidateCard
  INC.w $0254
  INC.w $0254
  LDA.w $0254
  CMP.w #$000A
  BCC ReadSelectedCandidateCardId
  LDA.w $02C4
  CLC
  ADC.w #$0010
  STA.w $02C4
  JML.l (WriteSelectedCandidateCardWords & $7FFFFF)
ZeroRecordContainingSelectedCandidateCard:
  LDA.w #$0000
  STA.l $7EE000,x
  STA.l $7EE002,x
  STA.l $7EE004,x
  STA.l $7EE006,x
  STA.l $7EE008,x
  STA.l $7EE00A,x
  STA.l $7EE00C,x
  STA.l $7EE00E,x
AdvanceSelectedCandidatePresenceRecord:
  LDA.w $02C4
  CLC
  ADC.w #$0010
  STA.w $02C4
  JML.l (WriteSelectedCandidateCardWords & $7FFFFF)
ReadNextSelectedCandidateCard:
  LDX.w $02C6
  LDA.w $02B4
  STA.l $7EE000,x
  LDA.w $02B6
  STA.l $7EE002,x
  LDA.w $02B8
  STA.l $7EE004,x
  LDA.w $02BA
  STA.l $7EE006,x
  LDA.w $02BC
  STA.l $7EE008,x
  LDA.w $02BE
  STA.l $7EE00A,x
  LDA.w $02C0
  STA.l $7EE00C,x
  LDA.w $02C2
  STA.l $7EE00E,x
  PLP
  RTS

; Start with the page weight and add the leading word of each selected candidate.
ScoreSelectedCandidateRecords:
  PHP
  REP #$20
  INC.w $0514
  LDX.w #$2000
  STX.w $0512
  LDX.w $0500
  LDA.l $7EE000,x
  CLC
  ADC.w $0512
  STA.w $0512
  LDX.w $0502
  LDA.l $7EE000,x
  CLC
  ADC.w $0512
  STA.w $0512
  LDX.w $0504
  LDA.l $7EE000,x
  CLC
  ADC.w $0512
  STA.w $0512
  LDX.w $0506
  LDA.l $7EE000,x
  CLC
  ADC.w $0512
  STA.w $0512
  JSR.w (RemoveSelectedCandidateCardsFromPresence & $FFFF)
  LDA.w $0510
  CMP.w $0512
  BCS ReturnFromSelectedCandidateScoring
  INC.w $0516
  LDA.w $0512
  STA.w $0510
  LDA.w $0500
  STA.w $0518
  LDA.w $0502
  STA.w $051A
  LDA.w $0504
  STA.w $051C
  LDA.w $0506
  STA.w $051E
  LDA.w $0508
  STA.w $0520
ReturnFromSelectedCandidateScoring:
  PLP
  RTS

; Restore the original presence rows, then clear the card IDs used by each candidate.
RemoveSelectedCandidateCardsFromPresence:
  PHP
  REP #$20
  JSR.w (RestoreCandidateCardPresenceRows & $FFFF)
  LDX.w $0500
  LDA.l $7EE002,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE004,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE006,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE008,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE00A,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDX.w $0502
  LDA.l $7EE002,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE004,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE006,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE008,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE00A,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDX.w $0504
  LDA.l $7EE002,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE004,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE006,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE008,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE00A,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDX.w $0506
  LDA.l $7EE002,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE004,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE006,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE008,x
  JSR.w (ClearCardPresenceById & $FFFF)
  LDA.l $7EE00A,x
  JSR.w (ClearCardPresenceById & $FFFF)
  JSR.w (CountCandidateRanksAndSuits & $FFFF)
  LDA.w $0512
  STA.w $0524
  LDX.w #$0002
CheckNextRemainingCandidateRank:
  LDA.w $1580,x
  BEQ AdvanceRemainingCandidateRank
  STA.w $0250
  STX.w $0252
  JSR.w (CompareCandidatePositionWeights & $FFFF)
AdvanceRemainingCandidateRank:
  INX
  INX
  CPX.w #$001C
  BCC CheckNextRemainingCandidateRank
  PLP
  RTS

; Convert the selected positions to byte offsets before comparing candidate records.
CompareCandidatePositionWeights:
  PHP
  REP #$20
  PHX
  LDA.w $0250
  ASL
  ASL
  ASL
  ASL
  ASL
  ASL
  ASL
  STA.w $0606
  LDX.w $0252
  LDA.w $1500,x
  BNE StartCandidateComparisonAtOffset00
  LDA.w $1520,x
  BNE StartCandidateComparisonAtOffset20
  LDA.w $1540,x
  BNE StartCandidateComparisonAtOffset40
  LDA.w $1560,x
  BNE StartCandidateComparisonAtOffset60
  JML.l (RestoreRegistersAfterCandidateComparison & $7FFFFF)
StartCandidateComparisonAtOffset00:
  LDA.w #$0000
  STA.w $0604
  JML.l (TransferScoredCandidateToBank03 & $7FFFFF)
StartCandidateComparisonAtOffset20:
  LDA.w #$0020
  STA.w $0604
  JML.l (TransferScoredCandidateToBank03 & $7FFFFF)
StartCandidateComparisonAtOffset40:
  LDA.w #$0040
  STA.w $0604
  JML.l (TransferScoredCandidateToBank03 & $7FFFFF)
StartCandidateComparisonAtOffset60:
  LDA.w #$0060
  STA.w $0604
  JML.l (TransferScoredCandidateToBank03 & $7FFFFF)
TransferScoredCandidateToBank03:
  LDA.w #$0303
  PHA
  PLB
  PLB
  TXA
  CLC
  ADC.w $0604
  ADC.w $0606
  STA.w $0604
  TAX
  LDA.l $03AE01,x
  CLC
  ADC.w $0512
  STA.w $0512
  LDA.w #$0000
  PHA
  PLB
  PLB
RestoreRegistersAfterCandidateComparison:
  PLX
  PLP
  RTS

; Ignore card ID zero; otherwise clear its two-byte presence word.
ClearCardPresenceById:
  REP #$20
  PHX
  BEQ ReturnFromCardPresenceClear
  ASL
  TAX
  LDA.w #$0000
  STA.w $1500,x
ReturnFromCardPresenceClear:
  PLX
  RTS

; Zero run before twelve 32-byte records.
  fill $0080

; Twelve word records with a fixed stride. Their consumer remains unknown.
UnreferencedWordRowsAE81:
  dw $0000, $0183, $0263, $FE00, $FED0, $FF00, $FF80, $FFA0, $FFD0, $FFF0, $00F3, $0113, $0123, $0133, $0000, $0000
  dw $0000, $0182, $0262, $FDFF, $FECF, $FEFF, $FF7F, $FF9F, $FFCF, $FFEF, $00F2, $0112, $0122, $0132, $0000, $0000
  dw $0000, $0181, $0261, $FDFE, $FECE, $FEFE, $FF7E, $FF9E, $FFCE, $FFEE, $00F1, $0111, $0121, $0131, $0000, $0000
  dw $0000, $0180, $0260, $0060, $FECD, $FEFD, $FF7D, $FF9D, $FFCD, $FFED, $00F0, $0110, $0120, $0130, $0000, $0000
  dw $0000, $02C3, $0303, $0213, $FF00, $FF80, $FFC0, $FFF0, $0117, $0143, $0253, $0263, $0273, $0293, $0000, $0000
  dw $0000, $02C2, $0302, $0212, $FEFF, $FF7F, $FFBF, $FFEF, $0116, $0142, $0252, $0262, $0272, $0292, $0000, $0000
  dw $0000, $02C1, $0301, $0211, $FEFE, $FF7E, $FFBE, $FFEE, $0115, $0141, $0251, $0261, $0271, $0291, $0000, $0000
  dw $0000, $02C0, $0300, $0210, $FEFD, $FF7D, $FFBD, $FFED, $0114, $0140, $0250, $0260, $0270, $0290, $0000, $0000
  dw $0000, $0443, $0563, $0223, $0143, $0173, $0193, $01C3, $01E3, $020B, $0343, $0373, $0393, $03C3, $0000, $0000
  dw $0000, $0442, $0562, $0222, $0142, $0172, $0192, $01C2, $01E2, $020A, $0342, $0372, $0392, $03C2, $0000, $0000
  dw $0000, $0441, $0561, $0221, $0141, $0171, $0191, $01C1, $01E1, $0209, $0341, $0371, $0391, $03C1, $0000, $0000
  dw $0000, $0440, $0560, $0220, $0140, $0170, $0190, $01C0, $01E0, $0208, $0340, $0370, $0390, $03C0, $0000, $0000

; Copy the saved $A0-byte presence workspace back before checking a candidate.
RestoreCandidateCardPresenceRows:
  PHP
  REP #$20
  LDX.w #$15A0
  LDY.w #$1500
  LDA.w #$009F
  MVN $00,$00
  PLP
  RTS

; Sum the rank and suit presence words to update the candidate counters.
CountCandidateRanksAndSuits:
  PHP
  REP #$20
  LDA.w $1502
  CLC
  ADC.w $1504
  ADC.w $1506
  ADC.w $1508
  ADC.w $150A
  ADC.w $150C
  ADC.w $150E
  ADC.w $1510
  ADC.w $1512
  ADC.w $1514
  ADC.w $1516
  ADC.w $1518
  ADC.w $151A
  STA.w $1500
  LDA.w $1522
  CLC
  ADC.w $1524
  ADC.w $1526
  ADC.w $1528
  ADC.w $152A
  ADC.w $152C
  ADC.w $152E
  ADC.w $1530
  ADC.w $1532
  ADC.w $1534
  ADC.w $1536
  ADC.w $1538
  ADC.w $153A
  STA.w $1520
  LDA.w $1542
  CLC
  ADC.w $1544
  ADC.w $1546
  ADC.w $1548
  ADC.w $154A
  ADC.w $154C
  ADC.w $154E
  ADC.w $1550
  ADC.w $1552
  ADC.w $1554
  ADC.w $1556
  ADC.w $1558
  ADC.w $155A
  STA.w $1540
  LDA.w $1562
  CLC
  ADC.w $1564
  ADC.w $1566
  ADC.w $1568
  ADC.w $156A
  ADC.w $156C
  ADC.w $156E
  ADC.w $1570
  ADC.w $1572
  ADC.w $1574
  ADC.w $1576
  ADC.w $1578
  ADC.w $157A
  STA.w $1560
  LDA.w $1500
  CLC
  ADC.w $1520
  ADC.w $1540
  ADC.w $1560
  STA.w $1580
  LDA.w $1502
  CLC
  ADC.w $1522
  ADC.w $1542
  ADC.w $1562
  STA.w $1582
  LDA.w $1504
  CLC
  ADC.w $1524
  ADC.w $1544
  ADC.w $1564
  STA.w $1584
  LDA.w $1506
  CLC
  ADC.w $1526
  ADC.w $1546
  ADC.w $1566
  STA.w $1586
  LDA.w $1508
  CLC
  ADC.w $1528
  ADC.w $1548
  ADC.w $1568
  STA.w $1588
  LDA.w $150A
  CLC
  ADC.w $152A
  ADC.w $154A
  ADC.w $156A
  STA.w $158A
  LDA.w $150C
  CLC
  ADC.w $152C
  ADC.w $154C
  ADC.w $156C
  STA.w $158C
  LDA.w $150E
  CLC
  ADC.w $152E
  ADC.w $154E
  ADC.w $156E
  STA.w $158E
  LDA.w $1510
  CLC
  ADC.w $1530
  ADC.w $1550
  ADC.w $1570
  STA.w $1590
  LDA.w $1512
  CLC
  ADC.w $1532
  ADC.w $1552
  ADC.w $1572
  STA.w $1592
  LDA.w $1514
  CLC
  ADC.w $1534
  ADC.w $1554
  ADC.w $1574
  STA.w $1594
  LDA.w $1516
  CLC
  ADC.w $1536
  ADC.w $1556
  ADC.w $1576
  STA.w $1596
  LDA.w $1518
  CLC
  ADC.w $1538
  ADC.w $1558
  ADC.w $1578
  STA.w $1598
  LDA.w $151A
  CLC
  ADC.w $153A
  ADC.w $155A
  ADC.w $157A
  STA.w $159A
  LDA.w $1582
  STA.w $159C
  LDA.w $1584
  STA.w $159E
  PLP
  RTS

; Use the selected seat's 32-byte hand record to populate the visible layout slots.
StageSelectedSeatHandLayouts:
  PHP
  REP #$20
  LDA.w ActiveSeatIndex & $FFFF
  ASL
  ASL
  ASL
  ASL
  ASL
  TAX
  LDY.w #$0002
CopyNextSelectedSeatHandLayout:
  LDA.w SeatHandRecords & $FFFF,x
  STA.w StagedSpriteLayoutIds & $FFFF,y
  INY
  INY
  INX
  INX
  CPY.w #$001C
  BCC CopyNextSelectedSeatHandLayout
  PLP
  RTL

; Display other hands face down. Seat zero reloads the player’s own cards.
DisplayMagicHandBacks:
  PHP
  REP #$20
  LDA.w ActiveSeatIndex & $FFFF
  BNE BeginHidingOpponentHandLayouts
  LDX.w #$0000
  LDY.w #$0002
RestoreNextPlayerCardLayoutForPreview:
  LDA.w SeatHandRecords & $FFFF,x
  STA.w StagedSpriteLayoutIds & $FFFF,y
  INY
  INY
  INX
  INX
  CPY.w #$001C
  BCC RestoreNextPlayerCardLayoutForPreview
  JML.l (ReturnFromMagicHandDisplay & $7FFFFF)
BeginHidingOpponentHandLayouts:
  LDY.w #$0002
WriteNextOpponentCardBackLayout:
  LDA.w #$0010
  STA.w StagedSpriteLayoutIds & $FFFF,y
  INY
  INY
  CPY.w #$001C
  BCC WriteNextOpponentCardBackLayout
ReturnFromMagicHandDisplay:
  PLP
  RTL

; Swap the thirteen cards in seat zero with the thirteen cards in the selected seat record.
SwapPlayerHandWithSelectedSeat:
  PHP
  REP #$20
  LDA.w ActiveSeatIndex & $FFFF
  ASL
  ASL
  ASL
  ASL
  ASL
  TAX
  LDY.w #$0000
SwapNextPlayerAndOpponentCard:
  LDA.w SeatHandRecords & $FFFF,y
  STA.w $0250
  LDA.w SeatHandRecords & $FFFF,x
  STA.w SeatHandRecords & $FFFF,y
  LDA.w $0250
  STA.w SeatHandRecords & $FFFF,x
  INY
  INY
  INX
  INX
  CPY.w #$001C
  BCC SwapNextPlayerAndOpponentCard
  LDX.w #$0000
RestoreNextSwappedPlayerLayout:
  LDA.w SeatHandRecords & $FFFF,x
  STA.w $1402,x
  INX
  INX
  CPX.w #$001A
  BCC RestoreNextSwappedPlayerLayout
  PLP
  RTL

; Copy X, Y and layout words from the alternate bank-$03 seat marker table.
PositionAlternateSeatMarker:
  PHP
  REP #$20
  LDA.w #$0303
  PHA
  PLB
  PLB
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  ASL
  ASL
  ASL
  TAX
  LDA.l (AlternateSeatMarkerRows & $7FFFFF),x
  STA.w $1A1C
  LDA.l $03B270,x
  STA.w $1B1C
  LDA.l $03B272,x
  STA.w $1C1C
  LDA.w #$0000
  PHA
  PLB
  PLB
  PLP
  RTL

; Duplicate of bank $00 SeatMarkerPositions. Each row stores X, Y, tile and a reserved word.
dataStruct AlternateSeatMarkerRows: SeatMarkerTable, {
  seats = [
    { x_pixels = $00B9, y_pixels = $0000, tile_word = $003E, reserved = $0000 },
    { x_pixels = $0000, y_pixels = $0000, tile_word = $003E, reserved = $0000 },
    { x_pixels = $0040, y_pixels = $0000, tile_word = $003E, reserved = $0000 },
    { x_pixels = $0080, y_pixels = $0000, tile_word = $003E, reserved = $0000 },
  ]
}

; Cycle the selected seat modulo four on a held Left or Right direction.
MoveMagicHandSeatSelection:
  PHP
  REP #$20
  LDX.w Joypad1Held & $FFFF
  CPX.w #$0100
  BEQ AdvanceMagicHandSeat
  CPX.w #$0200
  BEQ RewindMagicHandSeat
  JML.l (ReturnFromMagicHandMove & $7FFFFF)
AdvanceMagicHandSeat:
  INC.w ActiveSeatIndex & $FFFF
  JML.l (WrapMagicHandSeatIndex & $7FFFFF)
RewindMagicHandSeat:
  DEC.w ActiveSeatIndex & $FFFF
WrapMagicHandSeatIndex:
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  STA.w ActiveSeatIndex & $FFFF
  WAI
  WAI
  WAI
  WAI
  WAI
  WAI
  WAI
  WAI
  WAI
ReturnFromMagicHandMove:
  PLP
  RTL

; Test the frame counter every 512 frames. Selected phases seed the four portrait animation counters
; read during NMI.
ScheduleIdlePortraitAnimations:
  PHP
  REP #$20
  LDA.w SceneFrameCounter & $FFFF
  AND.w #$01FF
  BNE SkipIdlePortraitScheduleUpdate
  LDA.w #$0002
  STA.w PortraitScheduleOffsetsBySeat & $FFFF
  LDA.w SceneFrameCounter & $FFFF
  AND.w #$1E00
  CMP.w #$0200
  BEQ SeedIdlePortraitPhase0200
  CMP.w #$0400
  BEQ SetIdlePortraitPhasesAt0400
  CMP.w #$0800
  BEQ SetIdlePortraitPhasesAt0800
  CMP.w #$0C00
  BEQ SetIdlePortraitPhasesAt0C00
  CMP.w #$0E00
  BEQ SetIdlePortraitPhasesAt0E00
  CMP.w #$1000
  BEQ DispatchIdlePortraitPhase1000
  CMP.w #$1600
  BEQ DispatchIdlePortraitPhase1600
  CMP.w #$1A00
  BEQ DispatchIdlePortraitPhase1A00
SkipIdlePortraitScheduleUpdate:
  JML.l (ReturnFromPortraitScheduleStep & $7FFFFF)
DispatchIdlePortraitPhase1000:
  JML.l ((SetIdlePortraitPhasesAt1000 & $FFFF) | $030000)
DispatchIdlePortraitPhase1600:
  JML.l ((SetIdlePortraitPhasesAt1600 & $FFFF) | $030000)
DispatchIdlePortraitPhase1A00:
  JML.l ((SetIdlePortraitPhasesAt1A00 & $FFFF) | $030000)
SeedIdlePortraitPhase0200:
  LDA.w #$0008
  STA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
  LDA.w #$0004
  STA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
  LDA.w #$000C
  STA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
  JML.l (ReturnFromPortraitScheduleStep & $7FFFFF)

; Seed the three opponent animation counters for timer phase $0400.
SetIdlePortraitPhasesAt0400:
  LDA.w #$0024
  STA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
  LDA.w #$000C
  STA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
  LDA.w #$0018
  STA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
  JML.l (ReturnFromPortraitScheduleStep & $7FFFFF)

; Seed the three opponent animation counters for timer phase $0800.
SetIdlePortraitPhasesAt0800:
  LDA.w #$0014
  STA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
  LDA.w #$0028
  STA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
  LDA.w #$0006
  STA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
  JML.l (ReturnFromPortraitScheduleStep & $7FFFFF)

; Seed the three opponent animation counters for timer phase $0C00.
SetIdlePortraitPhasesAt0C00:
  LDA.w #$0026
  STA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
  LDA.w #$0008
  STA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
  LDA.w #$0024
  STA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
  JML.l (ReturnFromPortraitScheduleStep & $7FFFFF)

; Seed the three opponent animation counters for timer phase $0E00.
SetIdlePortraitPhasesAt0E00:
  LDA.w #$0002
  STA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
  LDA.w #$002C
  STA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
  LDA.w #$0008
  STA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
  JML.l (ReturnFromPortraitScheduleStep & $7FFFFF)

; Seed the three opponent animation counters for timer phase $1000.
SetIdlePortraitPhasesAt1000:
  LDA.w #$003C
  STA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
  LDA.w #$0022
  STA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
  LDA.w #$0034
  STA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
  JML.l (ReturnFromPortraitScheduleStep & $7FFFFF)

; Seed the three opponent animation counters for timer phase $1600.
SetIdlePortraitPhasesAt1600:
  LDA.w #$0006
  STA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
  LDA.w #$0032
  STA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
  LDA.w #$0008
  STA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
  JML.l (ReturnFromPortraitScheduleStep & $7FFFFF)

; Seed the three opponent animation counters for timer phase $1A00.
SetIdlePortraitPhasesAt1A00:
  LDA.w #$0044
  STA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
  LDA.w #$0042
  STA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
  LDA.w #$0046
  STA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
  JML.l (ReturnFromPortraitScheduleStep & $7FFFFF)
ReturnFromPortraitScheduleStep:
  PLP
  RTL

; This transfer descriptor selects mode 0, VRAM word address $6000 and $0800 bytes.
dataStruct OptionalPpuWarningMapTransfer: PpuTransferHeader, { mode = $00, vram_word_address = $6000, transfer_bytes = $0800 }

; The 32-by-32 tilemap contains the three lines of the warning.
OptionalPpuWarningMap:
  includeAsset("../assets/graphics/optional-ppu-warning-map.json", "snes.tilemap.bg")

; The checksum loop indexes the fifteen words after the $30-byte zero prefix.
StartupChecksumSeedTable:
  fill $0030
  dw $0E2C, $0E52, $55E3, $55FC, $60C2, $60C2, $7162, $7270
  dw $55FC, $11EC, $1219, $1727, $17B2, $41DD, $89EB

; Full 256-color palette uploaded by the bank $00 optional PPU setup.
OptionalPpuWarningPalette:
  includeAsset("../assets/graphics/optional-ppu-warning-palette.json", "snes.palette.bgr555")

; Fold the first fourteen span results into two interleaved subtotals. ADC carries between words
; in each column. The fifteenth result remains outside both columns.
CombineBootSpanChecksums:
  PHP
  REP #$30
  LDY.w #$0380
  LDX.w #$0200
  LDA.w $0940,y
  CLC
  ADC.w $0944,y
  ADC.w $0948,y
  ADC.w $094C,y
  ADC.w $0950,y
  ADC.w $0954,y
  ADC.w $0958,y
  STA.w (BootEvenSpanChecksum - $0200) & $FFFF,x
  LDA.w $0942,y
  CLC
  ADC.w $0946,y
  ADC.w $094A,y
  ADC.w $094E,y
  ADC.w $0952,y
  ADC.w $0956,y
  ADC.w $095A,y
  STA.w (BootOddSpanChecksum - $0200) & $FFFF,x
  CLC
  ADC.w (BootEvenSpanChecksum - $0200) & $FFFF,x
  STA.w (TableSetupCheckWord - $0200) & $FFFF,x
  PLP
  RTL

; Mode 0 transfers $2000 bytes from this bank to VRAM word address $2000.
dataStruct WarningGlyphTransfer: PpuTransferHeader, { mode = $00, vram_word_address = $2000, transfer_bytes = $2000 }

; The warning map addresses tiles 0–95 from this planar payload.
WarningGlyphTiles:
  includeAsset("../assets/graphics/optional-ppu-warning-glyphs.json", "snes.tile.4bpp")

; Sum the ROM spans selected by the seeds embedded in the warning transfer, then check code in
; this bank. A code checksum mismatch enables the copyright warning during later PPU setup.
ComputeBootRomChecksums:
  PHP
  LDX.w #$0000
InitializeNextWarningChecksumWord:
  LDA.w #$FFFF
  STA.w BootSpanChecksums & $FFFF,x
  INX
  INX
  CPX.w #$0050
  BCC InitializeNextWarningChecksumWord
  LDX.w #$0000
  PHX
  PLB
  PLB
  LDX.w #$0030
; The checked pointer comes from combining the current table word with the fixed offset.
ReadNextWarningChecksumSeed:
  LDA.l (StartupChecksumSeedTable & $7FFFFF),x
  CLC
  ADC.w #$7347
  STA.b $30
  LDY.w #$0000
  STY.b $32
  STY.w $0250
  LDY.w #$0000
AccumulateNextIndirectWarningWord:
  LDA [$30],y
  CLC
  ADC.w $0250
  STA.w $0250
  INY
  INY
  CPY.w #$0050
  BCC AccumulateNextIndirectWarningWord
  STA.w (BootSpanChecksums - $0030) & $FFFF,x
  INX
  INX
  CPX.w #$004E
  BCC ReadNextWarningChecksumSeed
  LDA.w #$FFFF
  STA.w (BootSpanChecksums - $0030) & $FFFF,x
  LDX.w #$0303
  PHX
  PLB
  PLB
  STZ.w $0250
  LDY.w #$0000
AccumulateNextBootCodeWord:
  LDA.w CheckTableSetupWord & $FFFF,y
  CLC
  ADC.w $0250
  STA.w $0250
  INY
  INY
  CPY.w #$0100
  BCC AccumulateNextBootCodeWord
  STA.w BootCodeIntegritySum & $FFFF
  LDX.w #$0000
  PHX
  PLB
  PLB
  LDA.w BootCodeIntegritySum & $FFFF
  CMP.w #$1986
  BEQ ReturnFromBootRomChecksums
  ; The checksum loop left Y at $0100. The indexed store sets the warning flag at $0CB4.
  LDA.w NmiFrameAccumulator & $FFFF
  STA.w (OptionalPpuSetupFlag - $0100) & $FFFF,y
ReturnFromBootRomChecksums:
  PLP
  RTL

; Finish the 32-byte tile shared with the checksum routine. The warning map uses neither this tile nor the following tail.
WarningTransferOverlapTail:
  db $00, $00, $00, $00, $00, $00, $18, $00, $18, $00, $08, $00, $10, $00, $00, $00
  db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00

; Additional planar tiles inside the warning upload outside the map’s tile range.
WarningTransferTailTiles:
  includeAsset("../assets/graphics/optional-ppu-warning-upload-tail.json", "snes.tile.4bpp")
  fill $2C43 ; ROM $01D3BD
