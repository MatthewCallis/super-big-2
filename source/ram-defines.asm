; RAM and SRAM addresses identify bytes; multi-byte values occupy consecutive addresses.

Joypad1Sample = $7E020A ; Latest auto-read result from JOY1. Size: 2 bytes.
Joypad2Sample = $7E020C ; Latest auto-read result from JOY2. Size: 2 bytes.
Joypad1Held = $7E0210 ; Cached controller 1 state from the most recent edge update. Size: 2 bytes.
; Controller 1 buttons newly pressed on the last edge update. Size: 2 bytes.
Joypad1PressEdges = $7E0212
Joypad2Held = $7E0216 ; Cached controller 2 state from the most recent edge update. Size: 2 bytes.
; Controller 2 buttons newly pressed on the last edge update. Size: 2 bytes.
Joypad2PressEdges = $7E0218
; Set when every slot in a matching bonus is cleared. The post-hand path checks this flag before
; restarting. Size: 2 bytes.
BonusBoardCleared = $7E02CC
; Zero-based magic menu selection. Input replays confirm all eight entries. Size: 2 bytes.
MagicMenuChoice = $7E0358
; ROM sample saved on rules-menu entry and checked against $4198 during the turn loop. Size: 2 bytes.
RulesEntryFrameCheckWord = $7E0CA8
; WRAM table entry compared with $1009 during five-card selection. Size: 2 bytes.
FiveCardTableCheckWord = $7E0CAA
OptionalPpuSetupFlag = $7E0CB4 ; Nonzero enables the copyright warning and skips card map palette normalization. Size: 2 bytes.
; Fifteen 16-bit ROM span sums, in checksum seed order. The two subtotals use the first fourteen.
BootSpanChecksums = $7E0CC0
; Even-index subtotal, compared with $250F after uploading the selected-card strip. Size: 2 bytes.
BootEvenSpanChecksum = $7E0CE0
; Odd-index subtotal, compared with $1BC8 after ranking the FC00 candidate page. Size: 2 bytes.
BootOddSpanChecksum = $7E0CE2
; Combined boot span subtotal, compared with $40D7 in the sprite-buffer routine. Size: 2 bytes.
TableSetupCheckWord = $7E0CE4
; Sum of 128 ROM words beginning at the bank $03 sprite-buffer check. Expected $1986. Size: 2 bytes.
BootCodeIntegritySum = $7E0CE6

; Advances once per NMI. Its low bits drive phase-dependent updates. Size: 2 bytes.
NmiFrameCounter = $7E0200
; Advances by seven per NMI. The guarded OAM path can copy it to the PPU setup flag. Size: 2
; bytes.
NmiFrameAccumulator = $7E0202
; Advances once per NMI. Scene code resets it before timed sequences. Size: 2 bytes.
SceneFrameCounter = $7E0204
; Advances once per NMI. Turn evaluation resets it before processing. Size: 2 bytes.
TurnFrameCounter = $7E0206
; Nonzero skips the NMI upload services when a caller is accessing VRAM. Size: 2 bytes.
SuspendNmiDisplayServices = $7E0208
; Low byte used to hold the channel enable bits before a display update. Size: 1 bytes.
StagedHdmaEnableMask = $7E0268
; Low six bits step through the BG1 horizontal scroll HDMA phases. Size: 1 bytes.
Bg1ScrollHdmaPhase = $7E026A
; Set by the card map producer and cleared when NMI consumes the request. Size: 2 bytes.
CardMapUpdatePending = $7E0290
; Even byte index into the queued card map's VRAM destination words. Size: 2 bytes.
CardMapPositionOffset = $7E0292
; Byte offset selected by the inspection button chords. Moves in two-byte steps or larger jumps.
; Size: 2 bytes.
WorkRamInspectionOffset = $7E0296
; Zero-based seat number. The magic hand viewer also cycles this slot through seats zero to
; three. Size: 2 bytes.
ActiveSeatIndex = $7E02D8
; One and two request the two staged VRAM transfers. Zero leaves the uploader idle. Size: 2
; bytes.
StagedSceneTilesUploadPhase = $7E030E
; Nonzero requests a $100-byte strip DMA to VRAM word $65A3. Size: 2 bytes.
MapStripUploadPending = $7E0310
; Bank-$00 byte address for the two-byte palette DMA source. Size: 2 bytes.
QueuedCgramSourceWordAddress = $7E0320
; Low byte selects the destination CGRAM color. Size: 2 bytes.
QueuedCgramColorIndex = $7E0322
; Nonzero requests the single-color DMA and is cleared after the transfer. Size: 2 bytes.
CgramColorUploadPending = $7E0324
; Nonzero allows the NMI portrait timer to advance. Size: 2 bytes.
PortraitAnimationEnabled = $7E0328
; Low four bits request a frame upload for the four seats. Size: 2 bytes.
PortraitFrameUploadMask = $7E032A
; Four words holding the next frame slot for each seat, in seat order. Size: 8 bytes.
PortraitFrameSlotsBySeat = $7E0332
; Four even offsets into the portrait frame schedule. Zero disables that seat. Size: 8 bytes.
PortraitScheduleOffsetsBySeat = $7E033A
; Four cached frame slots. A changed slot requests a portrait upload. Size: 8 bytes.
LastPortraitFrameSlotsBySeat = $7E0342
; Bit zero selects the alternate metasprite table. Other bits gate candidate play types. Size: 2
; bytes.
ExtraRuleFlags = $7E0354
; Frame countdown used by the WRAM inspection button-chord handler. Size: 2 bytes.
InspectionInputRepeatDelay = $7E0356
; Four packed-BCD score words in seat order, beginning with the player. Size: 8 bytes.
PlayerScoresBcd = $7E0410
; Sprite X words indexed by even slot offsets. The renderer copies the player slots before
; sorting. Size: 256 bytes.
StagedSpriteXPositions = $7E1200
; Sprite Y words indexed by even slot offsets. Coordinates can lie off screen. Size: 256 bytes.
StagedSpriteYPositions = $7E1300
; Metasprite IDs indexed by even slot offsets. ID zero suppresses the slot during rendering.
; Size: 256 bytes.
StagedSpriteLayoutIds = $7E1400
; Four word counters for nonzero cards remaining in each seat's hand. Size: 8 bytes.
RemainingCardCountsBySeat = $7E1760
; Four word counts of retained twos. Penalty calculation can increment the selected seat's
; count. Size: 8 bytes.
RetainedTwoCountsBySeat = $7E1768
; Four $20-byte hand records in seat order. Each starts with thirteen card words. Size: 128
; bytes.
SeatHandRecords = $7E1780
; 128 even offsets into the sprite staging arrays, rearranged by Y sort. Size: 256 bytes.
ShadowSpriteSlotOrder = $7E1800
; Words containing the low byte of anchor-adjusted Y for sprite sorting. Size: 256 bytes.
ShadowSpriteSortKeys = $7E1900
; X origins read while expanding the sorted metasprite slots. Size: 256 bytes.
RenderSpriteXPositions = $7E1A00
; Y origins read while expanding the sorted metasprite slots. Size: 256 bytes.
RenderSpriteYPositions = $7E1B00
; Layout IDs read while expanding the sorted metasprite slots. Zero skips an entry. Size: 256
; bytes.
RenderSpriteLayoutIds = $7E1C00
; Four bytes per hardware sprite, copied to OAM during the upload. Size: 512 bytes.
ShadowOamLowTable = $7E1D00
; Packed groups of two high bits per hardware sprite. The DMA sends 32 bytes. Size: 32 bytes.
ShadowOamHighTable = $7E1F00
; Even offset into the array of sorted sprite slots. Size: 2 bytes.
ShadowSpriteOrderOffset = $7E1F80
; Byte offset of the next eight-byte object record after the two-byte Y anchor. Size: 2 bytes.
MetaspriteObjectOffset = $7E1F82
; Byte cursor in the 512-byte low OAM table. Each object advances it by four. Size: 2 bytes.
ShadowOamWriteOffset = $7E1F84
; Staged bit mask for the object's ninth X coordinate bit. Size: 2 bytes.
PackedOamXBit = $7E1F86
; Staged bit mask for the object's size selection. Size: 2 bytes.
PackedOamSizeBit = $7E1F88
; Mask that preserves all other sprites in the packed high OAM word. Size: 2 bytes.
PackedOamClearMask = $7E1F8A
; Full X coordinate before its high bit is packed into OAM. Size: 2 bytes.
MetaspriteObjectX = $7E1F8C
; Bit zero selects the hardware sprite size. Size: 2 bytes.
MetaspriteObjectSizeWord = $7E1F8E
; Cached X origin added to each object record's signed relative X. Size: 2 bytes.
MetaspriteOriginX = $7E1F90
; Cached Y origin added to each object record's relative Y. Size: 2 bytes.
MetaspriteOriginY = $7E1F92
; Set after OAM has been rebuilt and cleared when the NMI DMA starts. Size: 2 bytes.
ShadowOamUploadPending = $7E1F94
; Even byte offset of the first sprite slot included in the anchor-Y sort. Size: 2 bytes.
SpriteSortFirstSlotOffset = $7E1F96
; Even byte offset of the last sprite slot included in the anchor-Y sort. Size: 2 bytes.
SpriteSortLastSlotOffset = $7E1F98
; Nonzero enables the anchor-Y sort. Size: 2 bytes.
SpriteSortEnabled = $7E1F9A

