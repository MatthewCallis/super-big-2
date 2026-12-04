; The marker loader advances eight bytes per seat. The last word is stored as zero.
dataType SeatMarkerPosition
  .x_pixels: dw
  .y_pixels: dw
  .tile_word: dw
  .reserved: dw
endDataType

; Positions in seat-index order.
dataType SeatMarkerTable
  .seats: SeatMarkerPosition[4]
endDataType

; The matching-board setup uses pixel coordinates and a face-down OBJ tile.
dataType MatchingCardPlacement
  .x_pixels: dw
  .y_pixels: dw
  .face_down_tile: dw
endDataType

; Placement rows follow matching-board slot order.
dataType MatchingCardPlacements
  .cards: MatchingCardPlacement[12]
endDataType

; The cursor update carries the action ID alongside the sprite coordinates.
dataType MagicMenuCursorPosition
  .x_pixels: dw
  .y_pixels: dw
  .tile_word: dw
  .action_id: dw
endDataType

; Entries in display and cursor order.
dataType MagicMenuCursorTable
  .options: MagicMenuCursorPosition[9]
endDataType

; The first three words supply display tiles. The last word stores the packed BCD cost.
dataType MagicMenuPrice
  .tiles: dw[3]
  .point_cost_bcd: dw
endDataType

; Rows share the cursor table index.
dataType MagicMenuPriceTable
  .options: MagicMenuPrice[9]
endDataType

; The rule selector uses a bit mask in the final word of each cursor row.
dataType RulesCursorPosition
  .x_pixels: dw
  .y_pixels: dw
  .tile_word: dw
  .rule_mask: dw
endDataType

; Rows follow rules-menu order.
dataType RulesCursorTable
  .options: RulesCursorPosition[6]
endDataType

; The scene loader copies the location and the value that selects a sprite layout.
dataType SceneSpriteLayoutEntry
  .x_pixels: dw
  .y_pixels: dw
  .layout_id: dw
endDataType

; A final X word of $FFFF terminates iteration.
dataType SceneSpriteLayoutTable
  .entries: SceneSpriteLayoutEntry[50]
  .end_marker: dw = $FFFF
endDataType

; The leading offset is relative to the tile-strip buffer at WRAM $1000.
dataType SelectedCardStrip
  .wram_byte_offset: dw
  .tile_words: dw[11]
endDataType

; The direct mode 2 HDMA control byte selects one BG1HOFS write.
dataType Bg1SingleLineScroll
  .line_control: db = $81
  .horizontal_offset: s16
endDataType

; The phase counter can start HDMA at any one of these single-line records.
dataType Bg1ScrollPhaseTable
  .phases: Bg1SingleLineScroll[16]
endDataType

; The repeated mode 2 transfer supplies one horizontal offset word per scanline.
dataType Bg1ScrollLines
  .line_control: db
  .horizontal_offsets: dw[] max 127
endDataType

; The candidate sorter selects a 64-entry weight table by play type.
dataType CardRankWeightTable
  .weights_by_card_id: dw[64]
endDataType

; The four-bit rank selects a bank-relative tilemap offset. Entries include null and aliases.
dataType CardFaceSuitOffsets
  .map_offsets: dw[16]
endDataType

; The upper card ID bits choose a suit group. The two variants store different suit orders.
dataType CardFaceMapOffsetTable
  .suits: CardFaceSuitOffsets[4]
endDataType

; Each bank-relative offset selects the ten animation frame pointers for that portrait.
dataType PortraitFrameDirectory
  .offsets_by_portrait: dw[13]
endDataType

; Deal order contains byte offsets into the WRAM hand lookup table at $1780.
dataType DeckDealOrder
  .hand_lookup_offsets: dw[52]
endDataType

; The loader stops on $FFFF after the last preset card ID.
dataType PresetHand
  .card_ids: dw[14]
  .end_marker: dw = $FFFF
endDataType

; Every 32 VBlanks the animation advances to the next frame slot.
dataType PortraitFrameSequence
  .frame_slots: dw[8]
endDataType

; The pose selects one of five sequences inside each portrait group.
dataType PortraitAnimationGroup
  .sequences: PortraitFrameSequence[5]
endDataType

dataType PortraitAnimationGroups
  .groups: PortraitAnimationGroup[3]
endDataType

; The title screen reads the duration from the low byte of each stored word.
dataType TitlePortraitStep
  .duration_ticks: db
  .transfer_table_byte_offset: db
endDataType

dataType TitlePortraitSteps
  .steps: TitlePortraitStep[] max 44
endDataType

; Each board has 12 face IDs. The loader rotates each board into its own WRAM row.
dataType MatchingBoardFaces
  .board_one: dw[12]
  .board_two: dw[12]
  .board_three: dw[12]
endDataType

; Bank-relative offsets indexed by sprite layout ID. The mode selects one of two tables.
dataType MetaspriteLayoutDirectory
  .offsets_by_layout: dw[160]
endDataType
