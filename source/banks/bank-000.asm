; Generated bank 000.

org $808000

; Four address-shaped words at the start of the boot block move's source window.
; The last matches an interior portrait-code address. A lookup that uses any of the words is unverified.
Bank00OpeningWords:
  dw ReservedNoOpEntry & $FFFF, CheckCandidateRecordLimit & $FFFF
  dw BeginVictoryBackdropMapUpload & $FFFF, (CacheSecondOpponentPortraitFrame + 2) & $FFFF

; Preserve processor status across the padded return stub.
ReservedNoOpEntry:
  PHP
  REP #$30
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  NOP
  PLP
  RTS

; On an X edge, move the seat markers through the staged position arrays.
ShiftSeatMarkersOnX:
  PHP
  REP #$20
  LDA.w Joypad1PressEdges & $FFFF
  AND.w #$0040
  BNE InitializeSeatMarkerShift
  JML.l (ReturnFromSeatMarkerShift & $FFFF)
InitializeSeatMarkerShift:
  LDX.w #$001C
  LDA.w #$0000
  STA.w $0250
  TAY
  LDA.w RenderSpriteYPositions & $FFFF,x
  CLC
  ADC.w $0250
  STA.w RenderSpriteYPositions & $FFFF,x
  LDA.w RenderSpriteXPositions & $FFFF,x
  CLC
  ADC.w $0250
  STA.w RenderSpriteXPositions & $FFFF,x
  LDA.w $1B02,x
  CLC
  ADC.w $0250
  STA.w $1B02,x
  LDA.w $1A02,x
  SEC
  SBC.w $0250
  STA.w $1A02,x
  LDA.w $1B04,x
  SEC
  SBC.w $0250
  STA.w $1B04,x
  LDA.w $1A04,x
  CLC
  ADC.w $0250
  STA.w $1A04,x
  LDA.w $1B06,x
  SEC
  SBC.w $0250
  STA.w $1B06,x
  LDA.w $1A06,x
  SEC
  SBC.w $0250
  STA.w $1A06,x
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  LDA.w #$0060
  STA.w $1A1C
  STA.w $1A1E
  STA.w $1A20
  STA.w $1A22
  LDA.w #$0040
  STA.w $1B1C
  STA.w $1B1E
  STA.w $1B20
  STA.w $1B22
  LDA.w $1C1C
  INC
  STA.w $1C1C
  STA.w $1C1E
  STA.w $1C20
  STA.w $1C22
ReturnFromSeatMarkerShift:
  PLP
  RTS

; Clear the candidate page and append qualifying five-slot runs before ranking them.
BuildFiveCardRunCandidates:
  PHP
  REP #$20
  LDA.w #$0000
  STA.l $7EF000
  LDX.w #$F000
  LDY.w #$F001
  LDA.w #$01FF
  MVN $7E,$7E
  LDA.w #$0001
  STA.w $02B2
  STZ.w $02A2
  LDY.w #$0002
TestNextFiveCardRun:
  PHY
  JSR.w (TestFiveConsecutiveCardSlots & $FFFF)
  LDA.w $02A0
  BEQ AdvanceFiveCardRunWindow
  JSR.w (AppendOccupiedFiveSlotRuns & $FFFF)
AdvanceFiveCardRunWindow:
  PLY
  INY
  INY
  CPY.w #$0016
  BCS AppendFiveCardRunTerminator
  JML.l (TestNextFiveCardRun & $FFFF)
; The ranker consumes $10-byte candidates until the last word of a record is $FFFF.
AppendFiveCardRunTerminator:
  LDX.w $02A2
  LDA.w #$FFFF
  STA.l $7EF00E,x
  JSR.w (RankCandidatePageByPlayType & $FFFF)
  PLP
  RTS

; Append a five-slot record when the five card-presence words intersect.
AppendOccupiedFiveSlotRuns:
  PHP
  PHY
  REP #$20
ReadFiveSlotPresenceWords:
  LDA.w $1500,y
  BEQ AdvanceFiveSlotSuitRow
  AND.w $1502,y
  AND.w $1504,y
  AND.w $1506,y
  AND.w $1508,y
  BEQ AdvanceFiveSlotSuitRow
  LDX.w $02A2
  TYA
  LSR
  STA.l $7EF00A,x
  INC
  STA.l $7EF008,x
  INC
  STA.l $7EF006,x
  INC
  STA.l $7EF004,x
  INC
  STA.l $7EF002,x
  LDA.w $02A2
  CLC
  ADC.w #$0010
  STA.w $02A2
AdvanceFiveSlotSuitRow:
  TYA
  CLC
  ADC.w #$0020
  CMP.w #$0076
  TAY
  BCC ReadFiveSlotPresenceWords
  PLY
  PLP
  RTS

; Set the validity word only when all five rank slots are present.
TestFiveConsecutiveCardSlots:
  PHP
  REP #$20
  STZ.w $02A0
  LDA.w $1580,y
  BEQ ReturnFromFiveSlotTest
  LDA.w $1582,y
  BEQ ReturnFromFiveSlotTest
  LDA.w $1584,y
  BEQ ReturnFromFiveSlotTest
  LDA.w $1586,y
  BEQ ReturnFromFiveSlotTest
  LDA.w $1588,y
  BEQ ReturnFromFiveSlotTest
  LDA.w #$0001
  STA.w $02A0
ReturnFromFiveSlotTest:
  PLP
  RTS

; Check five entries at $02B6 for the three special card IDs before drawing the selected cards.
CheckFiveCardSelection:
  PHP
  REP #$20
  LDX.w #$0000
CheckNextSelectedCardForSpecialId:
  LDA.w $02B6,x
  CMP.w #$0028
  BEQ CheckFiveCardTableWord
  CMP.w #$001A
  BEQ CheckFiveCardTableWord
  CMP.w #$0007
  BEQ CheckFiveCardTableWord
  INX
  INX
  CPX.w #$000A
  BCC CheckNextSelectedCardForSpecialId
  JML.l (QueueCardMapAfterFiveCardCheck & $FFFF)

; Compare the table word at $0CAA with $1009 before the conditional setup flag store.
CheckFiveCardTableWord:
  LDA.w FiveCardTableCheckWord & $FFFF
  CMP.w #$1009
  BEQ QueueCardMapAfterFiveCardCheck
  LDA.w #$0001

; Store 1 when the five-card table check word differs from $1009.
SetOptionalPpuSetupFlag:
  STA.w OptionalPpuSetupFlag & $FFFF
  JML.l (ReturnFromOptionalPpuFlagCheck & $FFFF)
QueueCardMapAfterFiveCardCheck:
  LDA.w $02C2
  ASL
  CLC
  ADC.w CardMapPositionOffset & $FFFF
  CMP.w #$0016
  BCC NormalizeMapBeforeDrawingFiveCards
  STZ.w CardMapPositionOffset & $FFFF
NormalizeMapBeforeDrawingFiveCards:
  JSR.w (NormalizeCardMapPalettes & $FFFF)
  LDX.w #$0000
DrawNextSelectedCardMap:
  LDA.w $02B6,x
  PHX
  JSR.w (QueueCardMapUsingAccumulator & $FFFF)
  PLX
  INX
  INX
  CPX.w #$000A
  BCC DrawNextSelectedCardMap
ReturnFromOptionalPpuFlagCheck:
  PLP
  RTS

; Preserve the candidate pages and scan their records before choosing the staged play.
RankAndChooseOpponentCandidate:
  PHP
  REP #$20
  LDA.w $029A
  BEQ CheckOpponentPassBeforeRanking
  PLP
  RTS
CheckOpponentPassBeforeRanking:
  LDA.w $02CA
  BEQ StartOpponentRankingTimer
  PLP
  RTS
; Pair the frame limit with the candidate limit so the search can return even if a page is crowded.
StartOpponentRankingTimer:
  STZ.w TurnFrameCounter & $FFFF
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (ClearCandidateSpriteTiles & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  LDA.w #$0000
  STA.w $0510
  STA.w $0500
  STA.w $0528
  LDX.w #$E400
  LDY.w #$7400
  LDA.w #$0B00
  MVN $7E,$7E
RestoreOpponentCandidatePages:
  LDX.w #$7400
  LDY.w #$E400
  LDA.w #$0B00
  MVN $7E,$7E
InitializeOpponentCandidatePage0400:
  LDA.w #$0400
  STA.w $0502
  LDA.w #$0600
  STA.w $0504
  LDA.w #$0800
  STA.w $0506
  LDA.w #$0A00
  STA.w $0508
  LDA.w #$0C00
  STA.w $050A
  LDA.w #$0E00
  STA.w $050C
  STZ.w $0530
  LDX.w $0500
  CPX.w #$0400
  BCS StopAtOpponentSingleCardPageLimit
  LDA.l $7EE00E,x
  STA.w $02C2
  CMP.w #$FFFF
  BNE CheckOpponentSingleCardRecordWeight
  JML.l (RestartOpponentCandidatePage0400 & $FFFF)
; The single-card page ends at $0400 even if its sentinel was absent.
StopAtOpponentSingleCardPageLimit:
  JML.l (ReturnFromOpponentCandidateSearch & $FFFF)
CheckOpponentSingleCardRecordWeight:
  LDA.l $7EE000,x
  BNE UseOpponentSingleCardRecord
  INC.w $0530
  JML.l (ReadCandidateEvaluationFrameCounter & $FFFF)
UseOpponentSingleCardRecord:
  LDA.w $0500
  STA.w $02C6
  JSR.w (ApplyChosenOpponentCandidate & $FFFF)
RestartOpponentCandidatePage0400:
  LDA.w #$0400
  STA.w $0502
  LDX.w #$E600
  LDY.w #$8600
  LDA.w #$0900
  MVN $7E,$7E
RestoreOpponentCandidatePage0600:
  LDX.w #$8600
  LDY.w #$E600
  LDA.w #$0900
  MVN $7E,$7E
InitializeOpponentCandidatePage0600:
  LDA.w #$0600
  STA.w $0504
  LDA.w #$0800
  STA.w $0506
  LDA.w #$0A00
  STA.w $0508
  LDA.w #$0C00
  STA.w $050A
  LDA.w #$0E00
  STA.w $050C
  STZ.w $0532
  LDX.w $0502
  CPX.w #$0600
  BCS EndOpponent0400PageScan
  LDA.l $7EE00E,x
  STA.w $02C2
  CMP.w #$FFFF
  BNE CheckOpponent0400RecordWeight
  JML.l (RestartOpponentCandidatePage0600 & $FFFF)
EndOpponent0400PageScan:
  JML.l (ReadCandidateEvaluationFrameCounter & $FFFF)
CheckOpponent0400RecordWeight:
  LDA.l $7EE000,x
  BNE UseOpponent0400PageRecord
  INC.w $0532
  JML.l (ScanOpponentCandidatePage0400 & $FFFF)
UseOpponent0400PageRecord:
  LDA.w $0502
  STA.w $02C6
  JSR.w (ApplyChosenOpponentCandidate & $FFFF)
RestartOpponentCandidatePage0600:
  LDA.w #$0600
  STA.w $0504
  LDX.w #$E800
  LDY.w #$9800
  LDA.w #$0700
  MVN $7E,$7E
RestoreOpponentCandidatePage0800:
  LDX.w #$9800
  LDY.w #$E800
  LDA.w #$0700
  MVN $7E,$7E
InitializeOpponentCandidatePage0800:
  LDA.w #$0800
  STA.w $0506
  LDA.w #$0A00
  STA.w $0508
  LDA.w #$0C00
  STA.w $050A
  LDA.w #$0E00
  STA.w $050C
  STZ.w $0534
  LDX.w $0504
  CPX.w #$0800
  BCS EndOpponent0600PageScan
  LDA.l $7EE00E,x
  STA.w $02C2
  CMP.w #$FFFF
  BNE CheckOpponent0600RecordWeight
  JML.l (RestartOpponentCandidatePage0800 & $FFFF)
EndOpponent0600PageScan:
  JML.l (ScanOpponentCandidatePage0400 & $FFFF)
CheckOpponent0600RecordWeight:
  LDA.l $7EE000,x
  BNE UseOpponent0600PageRecord
  INC.w $0534
  JML.l (ScanOpponentCandidatePage0600 & $FFFF)
UseOpponent0600PageRecord:
  LDA.w $0504
  STA.w $02C6
  JSR.w (ApplyChosenOpponentCandidate & $FFFF)
RestartOpponentCandidatePage0800:
  LDA.w #$0800
  STA.w $0506
  LDX.w #$EA00
  LDY.w #$AA00
  LDA.w #$0500
  MVN $7E,$7E
RestoreOpponentCandidatePage0A00:
  LDX.w #$AA00
  LDY.w #$EA00
  LDA.w #$0500
  MVN $7E,$7E
InitializeOpponentCandidatePage0A00:
  LDA.w #$0A00
  STA.w $0508
  LDA.w #$0C00
  STA.w $050A
  LDA.w #$0E00
  STA.w $050C
  STZ.w $0536
  LDX.w $0506
  CPX.w #$0A00
  BCS EndOpponent0800PageScan
  LDA.l $7EE00E,x
  STA.w $02C2
  CMP.w #$FFFF
  BNE CheckOpponent0800RecordWeight
  JML.l (CheckLargeRankGroupBeforeCandidatePage0C00 & $FFFF)
EndOpponent0800PageScan:
  JML.l (ScanOpponentCandidatePage0600 & $FFFF)
CheckOpponent0800RecordWeight:
  LDA.l $7EE000,x
  BNE UseOpponent0800PageRecord
  INC.w $0536
  JML.l (ScanOpponentCandidatePage0800 & $FFFF)
UseOpponent0800PageRecord:
  LDA.w $0506
  STA.w $02C6
  JSR.w (ApplyChosenOpponentCandidate & $FFFF)
CheckLargeRankGroupBeforeCandidatePage0C00:
  LDA.w $1580
  CMP.w #$000A
  BCC StartOpponent0A00PageIndex
  JSR.w (SumSelectedCandidateWeights & $FFFF)
  LDA.w $0526
  CMP.w #$0600
  BCS StartOpponent0A00PageIndex
  LDA.w $0528
  CMP.w #$0600
  BCC StartOpponent0A00PageIndex
  JML.l (ScanOpponentCandidatePage0800 & $FFFF)
StartOpponent0A00PageIndex:
  LDA.w #$0A00
  STA.w $0508
  LDX.w #$EC00
  LDY.w #$BC00
  LDA.w #$0300
  MVN $7E,$7E
RestoreOpponentCandidatePage0C00:
  LDX.w #$BC00
  LDY.w #$EC00
  LDA.w #$0300
  MVN $7E,$7E
InitializeOpponentCandidatePage0C00:
  LDA.w #$0C00
  STA.w $050A
  LDA.w #$0E00
  STA.w $050C
  STZ.w $0538
  LDX.w $0508
  CPX.w #$0C00
  BCS EndOpponent0A00PageScan
  LDA.l $7EE00E,x
  STA.w $02C2
  CMP.w #$FFFF
  BNE CheckOpponent0A00RecordWeight
  JML.l (RestartOpponentCandidatePage0C00 & $FFFF)
EndOpponent0A00PageScan:
  JML.l (ScanOpponentCandidatePage0800 & $FFFF)
CheckOpponent0A00RecordWeight:
  LDA.l $7EE000,x
  BNE UseOpponent0A00PageRecord
  INC.w $0538
  JML.l (ScanOpponentCandidatePage0A00 & $FFFF)
UseOpponent0A00PageRecord:
  LDA.w $0508
  STA.w $02C6
  JSR.w (ApplyChosenOpponentCandidate & $FFFF)
RestartOpponentCandidatePage0C00:
  LDA.w #$0C00
  STA.w $050A
  LDX.w #$EE00
  LDY.w #$CE00
  LDA.w #$0100
  MVN $7E,$7E
RestoreOpponentCandidatePage0E00:
  LDX.w #$CE00
  LDY.w #$EE00
  LDA.w #$0100
  MVN $7E,$7E
InitializeOpponentCandidatePage0E00:
  LDA.w #$0E00
  STA.w $050C
  STZ.w $053A
  LDX.w $050A
  CPX.w #$0E00
  BCS CompareAtOpponent0C00PageLimit
  LDA.l $7EE00E,x
  STA.w $02C2
  CMP.w #$FFFF
  BNE CheckOpponent0C00RecordWeight
  JML.l (ScanOpponentCandidatePage0C00 & $FFFF)
CompareAtOpponent0C00PageLimit:
  JML.l (CompareAndContinueOpponentCandidates & $FFFF)
CheckOpponent0C00RecordWeight:
  LDA.l $7EE000,x
  BNE UseOpponent0C00PageRecord
  INC.w $053A
  JML.l (ScanOpponentCandidatePage0C00 & $FFFF)
UseOpponent0C00PageRecord:
  LDA.w $050A
  STA.w $02C6
  JSR.w (ApplyChosenOpponentCandidate & $FFFF)
  JSR.w (CompareOpponentCandidateWeights & $FFFF)
ScanOpponentCandidatePage0C00:
  LDX.w $050A
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ CompareAndContinueOpponentCandidates
  LDA.w $050A
  CLC
  ADC.w #$0010
  STA.w $050A
  LDA.w $053A
  BNE RestartOpponent0E00PageScan
  JML.l (RestoreOpponentCandidatePage0E00 & $FFFF)
RestartOpponent0E00PageScan:
  JML.l (InitializeOpponentCandidatePage0E00 & $FFFF)
CompareAndContinueOpponentCandidates:
  JSR.w (CompareOpponentCandidateWeights & $FFFF)
ScanOpponentCandidatePage0A00:
  LDX.w $0508
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ScanOpponentCandidatePage0800
  LDA.w $0508
  CLC
  ADC.w #$0010
  STA.w $0508
  LDA.w $0538
  BNE RestartOpponent0C00PageScan
  JML.l (RestoreOpponentCandidatePage0C00 & $FFFF)
RestartOpponent0C00PageScan:
  JML.l (InitializeOpponentCandidatePage0C00 & $FFFF)
ScanOpponentCandidatePage0800:
  LDX.w $0506
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ScanOpponentCandidatePage0600
  LDA.w $0506
  CLC
  ADC.w #$0010
  STA.w $0506
  LDA.w $0536
  BNE RestartOpponent0A00PageScan
  JML.l (RestoreOpponentCandidatePage0A00 & $FFFF)
RestartOpponent0A00PageScan:
  JML.l (InitializeOpponentCandidatePage0A00 & $FFFF)
ScanOpponentCandidatePage0600:
  LDX.w $0504
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ScanOpponentCandidatePage0400
  LDA.w $0504
  CLC
  ADC.w #$0010
  STA.w $0504
  LDA.w $0534
  BNE RestartOpponent0800PageScan
  JML.l (RestoreOpponentCandidatePage0800 & $FFFF)
RestartOpponent0800PageScan:
  JML.l (InitializeOpponentCandidatePage0800 & $FFFF)
ScanOpponentCandidatePage0400:
  LDX.w $0502
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ReadCandidateEvaluationFrameCounter
  LDA.w $0502
  CLC
  ADC.w #$0010
  STA.w $0502
  LDA.w $0532
  BNE RestartOpponent0600PageScan
  JML.l (RestoreOpponentCandidatePage0600 & $FFFF)
RestartOpponent0600PageScan:
  JML.l (InitializeOpponentCandidatePage0600 & $FFFF)
ReadCandidateEvaluationFrameCounter:
  LDA.w TurnFrameCounter & $FFFF

; The opening word table also holds this instruction address.
CheckCandidateRecordLimit:
  CMP.w #$0070
  BCS ReturnFromOpponentCandidateSearch
  LDX.w $0500
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ReturnFromOpponentCandidateSearch
  LDA.w $0500
  CLC
  ADC.w #$0010
  STA.w $0500
  LDA.w $0530
  BNE CheckRecordLimitTableWord
  JML.l (RestoreOpponentCandidatePages & $FFFF)
CheckRecordLimitTableWord:
  LDA.w $0CAE
  CMP.w #$9063
  BNE RestoreCandidateSearchStatusStack
  JML.l (InitializeOpponentCandidatePage0400 & $FFFF)
; This path unwinds both the candidate-search status and the nested evaluation status.
RestoreCandidateSearchStatusStack:
  PLP
ReturnFromOpponentCandidateSearch:
  PLP
  RTS

; Service frame processing and the audio queues until B is the only held button.
WaitForBWithAudio:
  PHP
  REP #$20
  LDA.w $1770
  STA.w $0614
PollBWithAudio:
  WAI
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (StageCardRecordsInHighWorkRam & $FFFF)
  LDA.w Joypad1Held & $FFFF
  CMP.w #$8000
  BNE PollBWithAudio
  PLP
  RTS

; Enter the common fade timing path with the frame limit $0005.
FadeWithParameter0005:
  PHP
  REP #$20
  LDA.w #$0005
  JML.l (SetFadeFrameLimit & $7FFFFF)

; Enter the common fade timing path with the frame limit $0015.
FadeWithParameter0015:
  PHP
  REP #$20
  LDA.w #$0015
  JML.l (SetFadeFrameLimit & $7FFFFF)

; Enter the common fade timing path with the frame limit $0040.
FadeWithParameter0040:
  PHP
  REP #$20
  LDA.w #$0040
  JML.l (SetFadeFrameLimit & $7FFFFF)

; Enter the common fade timing path with the frame limit $0080.
FadeWithParameter0080:
  PHP
  REP #$20
  LDA.w #$0080
  JML.l (SetFadeFrameLimit & $7FFFFF)

; Enter the common fade timing path with the frame limit $00C0.
FadeWithParameter00C0:
  PHP
  REP #$20
  LDA.w #$00C0
  JML.l (SetFadeFrameLimit & $7FFFFF)

; Enter the common fade timing path with the frame limit $0100.
FadeWithParameter0100:
  PHP
  REP #$20
  LDA.w #$0100
  JML.l (SetFadeFrameLimit & $7FFFFF)

; Enter the common fade timing path with the frame limit $0200.
FadeWithParameter0200:
  PHP
  REP #$20
  LDA.w #$0200
  JML.l (SetFadeFrameLimit & $7FFFFF)

; Select fade parameter $0400 before entering the common fade routine.
FadeWithParameter0400:
  PHP
  REP #$20
  LDA.w #$0400
  JML.l (SetFadeFrameLimit & $7FFFFF)

; Enter the common fade timing path with the frame limit $0800.
FadeWithParameter0800:
  PHP
  REP #$20
  LDA.w #$0800
  JML.l (SetFadeFrameLimit & $7FFFFF)
; The callers enter with the frame limit in A and a saved status byte on the stack.
SetFadeFrameLimit:
  STA.w $0250
  STZ.w SceneFrameCounter & $FFFF
WaitNextFadeTimingFrame:
  WAI
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (CheckOptionalPpuSetup & $FFFF)
  LDA.w SceneFrameCounter & $FFFF
  CMP.w $0250
  BCS ReturnFromFadeTiming
  LDA.w Joypad1PressEdges & $FFFF
  BIT.w #$D0C0
  BEQ WaitNextFadeTimingFrame
ReturnFromFadeTiming:
  PLP
  RTS

; Accumulate the leading weight words from the selected candidate records.
SumSelectedCandidateWeights:
  PHP
  REP #$20
  STZ.w $0526
  LDX.w $0500
  LDA.l $7EE000,x
  CLC
  ADC.w $0526
  STA.w $0526
  LDX.w $0502
  LDA.l $7EE000,x
  CLC
  ADC.w $0526
  STA.w $0526
  LDX.w $0504
  LDA.l $7EE000,x
  CLC
  ADC.w $0526
  STA.w $0526
  LDX.w $0506
  LDA.l $7EE000,x
  CLC
  ADC.w $0526
  STA.w $0526
  LDA.w $0526
  CMP.w #$0600
  BCC ReturnSelectedCandidateWeight
  LDA.w #$0600
  STA.w $0528
ReturnSelectedCandidateWeight:
  PLP
  RTS

; Accumulate the weight for this candidate combination and update the current choice.
CompareOpponentCandidateWeights:
  PHP
  REP #$20
  INC.w $0516
  STZ.w $0512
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
  LDX.w $0508
  LDA.l $7EE000,x
  CLC
  ADC.w $0512
  STA.w $0512
  LDX.w $050A
  LDA.l $7EE000,x
  CLC
  ADC.w $0512
  STA.w $0512
  LDY.w #$0000
  LDX.w #$0E00
AccumulateNextOpponentRecordWeight:
  LDA.l $7EE000,x
  BEQ CheckOpponentWeightPageTerminator
  CLC
  ADC.w $0512
  STA.w $0512
  INY
CheckOpponentWeightPageTerminator:
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ CompareOpponentWeightGroupCount
  TXA
  CLC
  ADC.w #$0010
  TAX
  CPX.w #$0F00
  BCC AccumulateNextOpponentRecordWeight
CompareOpponentWeightGroupCount:
  CPY.w #$0003
  BCC UseLeadingOpponentWeightComparison
  LDA.w $1770
  CMP.w #$0005
  BCC UseLeadingOpponentWeightComparison
  LDA.w $02D4
  BEQ UseLeadingOpponentWeightComparison
  LDX.w $0500
  LDA.l $7EE002,x
  AND.w #$000F
  CMP.w #$0001
  BEQ CheckFirstOpponentTypeWeight
  CMP.w #$0002
  BEQ CheckSecondOpponentTypeWeight
UseLeadingOpponentWeightComparison:
  JML.l (CompareLeadingOpponentCandidateWeight & $FFFF)
CheckFirstOpponentTypeWeight:
  LDA.l $7EE00C,x
  CMP.w #$0007
  BEQ DeductFirstTypeWeight0080
  CMP.w #$0006
  BEQ DeductFirstTypeWeight0100
  JML.l (CompareLeadingOpponentCandidateWeight & $FFFF)
DeductFirstTypeWeight0080:
  LDA.w $0512
  SEC
  SBC.w #$0080
  STA.w $0512
  JML.l (CompareLeadingOpponentCandidateWeight & $FFFF)
DeductFirstTypeWeight0100:
  LDA.w $0512
  SEC
  SBC.w #$0100
  STA.w $0512
  JML.l (CompareLeadingOpponentCandidateWeight & $FFFF)
CheckSecondOpponentTypeWeight:
  LDA.l $7EE00C,x
  CMP.w #$0007
  BEQ DeductSecondTypeWeight0060
  CMP.w #$0006
  BEQ DeductSecondTypeWeight00C0
  JML.l (CompareLeadingOpponentCandidateWeight & $FFFF)
DeductSecondTypeWeight0060:
  LDA.w $0512
  SEC
  SBC.w #$0060
  STA.w $0512
  JML.l (CompareLeadingOpponentCandidateWeight & $FFFF)
DeductSecondTypeWeight00C0:
  LDA.w $0512
  SEC
  SBC.w #$00C0
  STA.w $0512
  JML.l (CompareLeadingOpponentCandidateWeight & $FFFF)
CompareLeadingOpponentCandidateWeight:
  LDX.w $0500
  LDA.l $7EE000,x
  BEQ CompareAgainstBestOpponentWeight
  LDA.w #$0010
  CLC
  ADC.w $0512
  STA.w $0512
CompareAgainstBestOpponentWeight:
  LDA.w $0510
  CMP.w $0512
  BCC RecordBestOpponentCandidateWeight
  JML.l (ReturnFromCandidateWeightComparison & $FFFF)
RecordBestOpponentCandidateWeight:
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
  LDA.w $050A
  STA.w $0522
  LDA.w $050C
  STA.w $0524
  JSL.l ((EvaluateStagedHandAgainstPlay & $FFFF) | $030000)
ReturnFromCandidateWeightComparison:
  PLP
  RTS

; Zero the candidate pages beginning at WRAM $7E:E000.
ClearOpponentCandidatePages:
  PHP
  REP #$20
  LDX.w #$0000
ZeroNextOpponentCandidateWords:
  LDA.w #$0000
  STA.l $7EE000,x
  STA.l $7EE002,x
  STA.l $7EE004,x
  STA.l $7EE006,x
  STA.l $7EE008,x
  STA.l $7EE00A,x
  STA.l $7EE00C,x
  TXA
  CLC
  ADC.w #$0010
  TAX
  CPX.w #$0080
  BCS ZeroNextOpponentCandidateWords
  PLP
  RTS

; Hide the temporary candidate sprite slots beginning at byte offset $28.
ClearCandidateSpriteTiles:
  PHP
  REP #$20
  LDY.w #$0000
ClearNextCandidateSpriteTile:
  LDA.w #$0000
  STA.w $1C28,y
  INY
  INY
  CPY.w #$003C
  BCC ClearNextCandidateSpriteTile
  LDA.w #$0000
  STA.w $0514
  STA.w $0516
  PLP
  RTS

; Copy the chosen record out of the candidate page and prepare its five card slots.
ApplyChosenOpponentCandidate:
  PHP
  REP #$20
  INC.w $0514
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
WriteChosenCandidateCardWords:
  LDX.w $02C4
  LDA.w $02C2
  CMP.w #$FFFF
  BEQ ContinueChosenCardScanAtNextRecord
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BNE InitializeChosenCardSlotScan
  LDA.w $02C4
  AND.w #$1E00
  CLC
  ADC.w #$0200
  CMP.w #$1000
  BCS ContinueChosenCardScanAtNextRecord
  STA.w $02C4
  JML.l (WriteChosenCandidateCardWords & $FFFF)
ContinueChosenCardScanAtNextRecord:
  JML.l (ReadNextChosenCandidateCard & $FFFF)
InitializeChosenCardSlotScan:
  LDA.w #$0000
  STA.w $0254
SearchForNextChosenCardId:
  LDY.w $0254
  LDA.w $02B6,y
  BEQ AdvanceChosenCardCandidateRecord
  LDA.w $02B6,y
  CMP.l $7EE002,x
  BEQ ZeroCandidateRecordContainingChosenCard
  CMP.l $7EE004,x
  BEQ ZeroCandidateRecordContainingChosenCard
  CMP.l $7EE006,x
  BEQ ZeroCandidateRecordContainingChosenCard
  CMP.l $7EE008,x
  BEQ ZeroCandidateRecordContainingChosenCard
  CMP.l $7EE00A,x
  BEQ ZeroCandidateRecordContainingChosenCard
  INC.w $0254
  INC.w $0254
  LDA.w $0254
  CMP.w #$000A
  BCC SearchForNextChosenCardId
  LDA.w $02C4
  CLC
  ADC.w #$0010
  STA.w $02C4
  JML.l (WriteChosenCandidateCardWords & $FFFF)
ZeroCandidateRecordContainingChosenCard:
  LDA.w #$0000
  STA.l $7EE000,x
  STA.l $7EE002,x
  STA.l $7EE004,x
  STA.l $7EE006,x
  STA.l $7EE008,x
  STA.l $7EE00A,x
  STA.l $7EE00C,x
  STA.l $7EE00E,x
AdvanceChosenCardCandidateRecord:
  LDA.w $02C4
  CLC
  ADC.w #$0010
  STA.w $02C4
  JML.l (WriteChosenCandidateCardWords & $FFFF)
ReadNextChosenCandidateCard:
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

; Reset current play fields and repopulate the staged card slots.
ClearPlayAndStageHandSlots:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $02D0
  STA.w $02D2
  STA.w ActiveSeatIndex & $FFFF
  STA.w $02DA
  STA.w $02DC
  LDX.w #$0000
ClearNextStagedHandFlag:
  LDA.w #$0000
  STA.w $0570,x
  INX
  INX
  CPX.w #$001A
  BCC ClearNextStagedHandFlag
  LDA.w #$0000
  STA.w $0564
  LDA.w #$0007
  STA.w $0566
  JSR.w (InitializeCardPresenceRows & $FFFF)
SaveHandStagingStartFrame:
  LDA.w NmiFrameCounter & $FFFF
  STA.w $056A
  ORA.w #$8000
  STA.b $18
  LDA.w NmiFrameCounter & $FFFF
  LSR
  LSR
  AND.w #$0037
  STA.w $0568
  LDA.w #$0004
  STA.b $1A
  LDA.w NmiFrameAccumulator & $FFFF
  AND.w #$0037
  STA.w $0560
AdvanceStagedHandPosition:
  LDA.w $0566
  CLC
  ADC.w NmiFrameAccumulator & $FFFF
  AND.w #$001F
  STA.w $056E
  LDA.w $0566
  AND.w #$003F
  STA.w $0566
  LDA.w NmiFrameCounter & $FFFF
  SEC
  SBC.w $056A
  CMP.w #$0010
  BCS SaveHandStagingStartFrame
  LDA.w $0560
  CLC
  ADC.w $0566
  ADC.w $0568
  ADC.w #$0003
  AND.w #$7FFF
  STA.w $0560
  LDY.w $0560
  LDA [$18],y
  STA.w $0566
  LDA.w $0566
  CLC
  ADC.w $056E
  AND.w #$003F
  ASL
  TAX
  LDA.w $1500,x
  BEQ MarkDealtCardPresent
  LDA.w $0566
  SEC
  SBC.w $056E
  AND.w #$003F
  ASL
  TAX
  LDA.w $1500,x
  BEQ MarkDealtCardPresent
  JML.l (AdvanceStagedHandPosition & $FFFF)
MarkDealtCardPresent:
  LDA.w #$0001
  STA.w $1500,x
  TXA
  LSR
  LDX.w $0564
  STA.w $0570,x
  INC.w $0564
  INC.w $0564
  LDA.w $0564
  CMP.w #$0068
  BCS CompareDealElapsedFrames
  JML.l (AdvanceStagedHandPosition & $FFFF)
CompareDealElapsedFrames:
  LDA.w NmiFrameCounter & $FFFF
  SEC
  SBC.w $056A
  STA.w $056C
  LDX.w #$0000
ClearNextSeatHandRecordWord:
  LDA.w #$0000
  STA.w SeatHandRecords & $FFFF,x
  INX
  INX
  CPX.w #$0080
  BCC ClearNextSeatHandRecordWord
  INC.w $0562
  LDA.w $0562
  AND.w #$0007
  ASL
  TAX
  LDA.l DeckOrderPointers & $FFFF,x
  STA.b $18
  LDA.w #$0000
  STA.b $1A
  LDY.w #$0000
ReadNextPackedDeckOrderCard:
  LDA [$18],y
  TAX
  LDA.w $0570,y
  STA.w SeatHandRecords & $FFFF,x
  INY
  INY
  CPY.w #$0068
  BCC ReadNextPackedDeckOrderCard
  LDA.w #$0000
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (ClearCardPresenceCandidateRows & $FFFF)
  JSR.w (ClearCardWorkspace16E0Row & $FFFF)
  JSR.w (LoadActiveSeatCardWorkspace & $FFFF)
  JSR.w (MarkStagedCardsPresent & $FFFF)
  JSR.w (StageCardDealPositions & $FFFF)
  JSR.w (SaveActiveSeatCardWorkspace & $FFFF)
  LDY.w #$0000
  LDA.w NmiFrameCounter & $FFFF
  ORA.w #$0048
  AND.w #$005F
  STA.b $2E
  AND.w #$FF00
  ORA.w #$0080
  CLC
  ADC.w #$0002
  AND.w #$00FF
  TAX
  LDA.w NmiFrameAccumulator & $FFFF
  AND.w #$0FF0
  ORA.w #$C002
  STA.b $2C
  LDA [$2C],y
  AND.w #$F73F

; Store the masked table entry into the indexed WRAM table at $0C28.
StoreMaskedTableWord:
  STA.w $0C28,x
  LDA.w #$0001
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (ClearCardPresenceCandidateRows & $FFFF)
  JSR.w (ClearCardWorkspace16E0Row & $FFFF)
  JSR.w (LoadActiveSeatCardWorkspace & $FFFF)
  JSR.w (MarkStagedCardsPresent & $FFFF)
  JSR.w (StageCardDealPositions & $FFFF)
  JSR.w (SaveActiveSeatCardWorkspace & $FFFF)
  LDA.w #$0002
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (ClearCardPresenceCandidateRows & $FFFF)
  JSR.w (ClearCardWorkspace16E0Row & $FFFF)
  JSR.w (LoadActiveSeatCardWorkspace & $FFFF)
  JSR.w (MarkStagedCardsPresent & $FFFF)
  JSR.w (StageCardDealPositions & $FFFF)
  JSR.w (SaveActiveSeatCardWorkspace & $FFFF)
  LDA.w #$0003
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (ClearCardPresenceCandidateRows & $FFFF)
  JSR.w (ClearCardWorkspace16E0Row & $FFFF)
  JSR.w (LoadActiveSeatCardWorkspace & $FFFF)
  JSR.w (MarkStagedCardsPresent & $FFFF)
  JSR.w (StageCardDealPositions & $FFFF)
  JSR.w (SaveActiveSeatCardWorkspace & $FFFF)
  LDX.w #$0000
CopyDealtPlayerCardToLayout:
  LDA.w SeatHandRecords & $FFFF,x
  STA.w $1402,x
  INX
  INX
  CPX.w #$001A
  BCC CopyDealtPlayerCardToLayout
  LDA.w #$0000
  STA.w ActiveSeatIndex & $FFFF
  TAY
  LDA.w NmiFrameCounter & $FFFF
  ORA.w #$0048
  AND.w #$005F
  STA.b $2E
  AND.w #$FF00
  ORA.w #$00A0
  CLC
  ADC.w #$0002
  AND.w #$00FF
  TAX
  LDA.w NmiFrameAccumulator & $FFFF
  AND.w #$FFF0
  ORA.w #$C003
  STA.b $2C
  LDA [$2C],y
  AND.w #$73FC
  STA.w $0C0A,x
  PLP
  RTS

; Clear the old pages before walking the candidate types for the current hand.
RebuildCandidatePagesFromHand:
  PHP
  REP #$20
  JSR.w (ClearOpponentCandidatePages & $FFFF)
  STZ.w $0510
  STZ.w $0512
  LDA.w #$0000
  STA.l $7ED000
  LDX.w #$D000
  LDY.w #$D001
  LDA.w #$1FFF
  MVN $7E,$7E
  JSR.w (ClearCardWorkspace1640Page & $FFFF)
  JSR.w (ClearCardPresenceShortRow & $FFFF)
  JSR.w (ClearPlayedCardStaging & $FFFF)
  JSR.w (LoadActiveSeatCardWorkspace & $FFFF)
  JSR.w (MarkStagedCardsPresent & $FFFF)
  JSR.w (CountRanksAndSuitsInPresenceRows & $FFFF)
  JSR.w (BackUpCardPresenceRows & $FFFF)
  JSR.w (BuildFiveCardRunCandidates & $FFFF)
  JSR.w (BuildCandidateScratchF200 & $FFFF)
  JSR.w (BuildCandidateScratchF400 & $FFFF)
  JSR.w (BuildCandidateScratchF600 & $FFFF)
  JSR.w (BuildCandidateScratchF800 & $FFFF)
  JSR.w (BuildCandidateScratchFA00 & $FFFF)
  JSR.w (BuildCandidateScratchFC00 & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  JSR.w (AppendSingleCardCandidates & $FFFF)
  PLP
  RTS

; Walk the card IDs and write individual candidate records to the first page.
AppendSingleCardCandidates:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $02C4
  LDA.w #$0000
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0200
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0200
  STA.w $02C4
  LDA.w #$0400
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  LDA.w #$0600
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  LDA.w #$0800
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  JSR.w (CompareCandidatePairsInPage0A00 & $FFFF)
  JSL.l ((SearchCandidateRecordsWithStagedHand & $FFFF) | $030000)
  PLP
  RTS

; Fifty-two words use the same card ID layout as CardIdBySlot. The consumer remains unknown.
CardIdList8BE7:
  dw $0011, $0012, $0013, $0014, $0015, $0016, $0017, $0018, $0019, $001A, $001B, $001C, $001D
  dw $0021, $0022, $0023, $0024, $0025, $0026, $0027, $0028, $0029, $002A, $002B, $002C, $002D
  dw $0001, $0002, $0003, $0004, $0035, $0036, $0037, $0038, $0039, $003A, $003B, $003C, $003D
  dw $0001, $0002, $0003, $0004, $0005, $0006, $0012, $0022, $0032, $0007, $0008, $0016, $0026

; Eight bank-relative deck ordering tables indexed by the deal counter.
DeckOrderPointers:
  dw DeckOrder0 & $FFFF, DeckOrder1 & $FFFF, DeckOrder2 & $FFFF, DeckOrder3 & $FFFF
  dw DeckOrder4 & $FFFF, DeckOrder5 & $FFFF, DeckOrder6 & $FFFF, DeckOrder7 & $FFFF

; Fifty-two word offsets into the hand lookup table at $1780.
dataStruct DeckOrder0: DeckDealOrder, {
  hand_lookup_offsets = [
    $0000, $0002, $0004, $0006, $0008, $000A, $000C, $000E, $0010, $0012, $0014, $0016, $0018,
    $0020, $0022, $0024, $0026, $0028, $002A, $002C, $002E, $0030, $0032, $0034, $0036, $0038,
    $0040, $0042, $0044, $0046, $0048, $004A, $004C, $004E, $0050, $0052, $0054, $0056, $0058,
    $0060, $0062, $0064, $0066, $0068, $006A, $006C, $006E, $0070, $0072, $0074, $0076, $0078,
  ]
}

; Fifty-two word offsets into the hand lookup table at $1780.
dataStruct DeckOrder1: DeckDealOrder, {
  hand_lookup_offsets = [
    $0000, $0020, $0040, $0060, $0002, $0022, $0042, $0062, $0004, $0024, $0044, $0064, $0006,
    $0026, $0046, $0066, $0008, $0028, $0048, $0068, $000A, $002A, $004A, $006A, $000C, $002C,
    $004C, $006C, $000E, $002E, $004E, $006E, $0010, $0030, $0050, $0070, $0012, $0032, $0052,
    $0072, $0014, $0034, $0054, $0074, $0016, $0036, $0056, $0076, $0018, $0038, $0058, $0078,
  ]
}

; Fifty-two word offsets into the hand lookup table at $1780.
dataStruct DeckOrder2: DeckDealOrder, {
  hand_lookup_offsets = [
    $0000, $0002, $0020, $0022, $0040, $0042, $0060, $0062, $0004, $0006, $0024, $0026, $0044,
    $0046, $0064, $0066, $0008, $000A, $0028, $002A, $0048, $004A, $0068, $006A, $000C, $000E,
    $002C, $002E, $004C, $004E, $006C, $006E, $0010, $0012, $0030, $0032, $0050, $0052, $0070,
    $0072, $0014, $0016, $0034, $0036, $0054, $0056, $0074, $0076, $0018, $0038, $0058, $0078,
  ]
}

; Fifty-two word offsets into the hand lookup table at $1780.
dataStruct DeckOrder3: DeckDealOrder, {
  hand_lookup_offsets = [
    $0000, $0002, $0004, $0020, $0022, $0024, $0040, $0042, $0044, $0060, $0062, $0064, $0006,
    $0008, $000A, $0026, $0028, $002A, $0046, $0048, $004A, $0066, $0068, $006A, $000C, $000E,
    $0010, $002C, $002E, $0030, $004C, $004E, $0050, $006C, $006E, $0070, $0012, $0014, $0016,
    $0032, $0034, $0036, $0052, $0054, $0056, $0072, $0074, $0076, $0018, $0038, $0058, $0078,
  ]
}

; Fifty-two word offsets into the hand lookup table at $1780.
dataStruct DeckOrder4: DeckDealOrder, {
  hand_lookup_offsets = [
    $0000, $0002, $0004, $0006, $0020, $0022, $0024, $0026, $0040, $0042, $0044, $0046, $0060,
    $0062, $0064, $0066, $0008, $000A, $000C, $000E, $0028, $002A, $002C, $002E, $0048, $004A,
    $004C, $004E, $0068, $006A, $006C, $006E, $0010, $0012, $0014, $0016, $0030, $0032, $0034,
    $0036, $0050, $0052, $0054, $0056, $0070, $0072, $0074, $0076, $0018, $0038, $0058, $0078,
  ]
}

; Fifty-two word offsets into the hand lookup table at $1780.
dataStruct DeckOrder5: DeckDealOrder, {
  hand_lookup_offsets = [
    $0000, $0002, $0004, $0006, $0020, $0022, $0024, $0026, $0040, $0042, $0044, $0046, $0060,
    $0062, $0064, $0066, $0048, $004A, $004C, $004E, $0068, $006A, $006C, $006E, $0008, $000A,
    $000C, $000E, $0028, $002A, $002C, $002E, $0050, $0052, $0054, $0056, $0070, $0072, $0074,
    $0076, $0010, $0012, $0014, $0016, $0030, $0032, $0034, $0036, $0018, $0038, $0058, $0078,
  ]
}

; Fifty-two word offsets into the hand lookup table at $1780.
dataStruct DeckOrder6: DeckDealOrder, {
  hand_lookup_offsets = [
    $0000, $0002, $0020, $0022, $0040, $0042, $0060, $0062, $0004, $0006, $0024, $0026, $0044,
    $0046, $0064, $0066, $0048, $004A, $0028, $002A, $0068, $006A, $0008, $000A, $004C, $004E,
    $002C, $002E, $006C, $006E, $000C, $000E, $0050, $0052, $0030, $0032, $0070, $0072, $0010,
    $0012, $0054, $0056, $0034, $0036, $0074, $0076, $0014, $0016, $0018, $0038, $0058, $0078,
  ]
}

; Fifty-two word offsets into the hand lookup table at $1780.
dataStruct DeckOrder7: DeckDealOrder, {
  hand_lookup_offsets = [
    $0040, $0042, $0044, $0000, $0002, $0004, $0060, $0062, $0064, $0020, $0022, $0024, $0046,
    $0048, $004A, $0006, $0008, $000A, $0066, $0068, $006A, $0026, $0028, $002A, $000C, $000E,
    $0010, $002C, $002E, $0030, $004C, $004E, $0050, $006C, $006E, $0070, $0012, $0014, $0016,
    $0032, $0034, $0036, $0052, $0054, $0056, $0072, $0074, $0076, $0018, $0038, $0058, $0078,
  ]
}

; Set the initial coordinates for the dealt-card sprite slots.
StageCardDealPositions:
  PHP
  REP #$20
  LDX.w #$0000
  LDA.w #$0062
  STA.w $0250
CheckDealPositionPresence:
  LDY.w $0250
  LDA.w $1500,y
  BEQ MoveDealScanToPreviousSuit
  LDA.w CardIdBySlot & $FFFF,y
  STA.w $16E0,x
  INX
  INX
MoveDealScanToPreviousSuit:
  LDA.w $0250
  SEC
  SBC.w #$0020
  STA.w $0250
  BPL CheckDealPositionPresence
  LDA.w $0250
  AND.w #$001F
  CLC
  ADC.w #$0062
  STA.w $0250
  CMP.w #$007B
  BCC CheckDealPositionPresence
  JSR.w (ClearPlayedCardStaging & $FFFF)
  LDX.w #$0000
  LDY.w #$0000
ReadNextDealStagingCard:
  LDA.w $16E0,x
  BEQ AdvanceDealStagingCardIndex
  STA.w $1720,y
  INY
  INY
AdvanceDealStagingCardIndex:
  INX
  INX
  CPX.w #$001A
  BCC ReadNextDealStagingCard
  PLP
  RTS

; Select the seat-marker update using the low two bits of the active seat.
DispatchActiveSeatMarkers:
  PHP
  REP #$20
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  BEQ SelectPlayerHandLayoutSource
  CMP.w #$0001
  BEQ SelectFirstOpponentHandLayoutSource
  CMP.w #$0002
  BEQ SelectSecondOpponentHandLayoutSource
  CMP.w #$0003
  BEQ SelectThirdOpponentHandLayoutSource
  JML.l (ReturnFromSeatMarkerButtons & $FFFF)

; Dispatch exact A, B, Y or X press edges to the seat-marker handlers.
DispatchSeatMarkerButtons:
  PHP
  REP #$20
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$0080
  BEQ SelectPlayerHandLayoutSource
  CMP.w #$8000
  BEQ SelectFirstOpponentHandLayoutSource
  CMP.w #$4000
  BEQ SelectSecondOpponentHandLayoutSource
  CMP.w #$0040
  BEQ SelectThirdOpponentHandLayoutSource
  JML.l (ReturnFromSeatMarkerButtons & $FFFF)
SelectPlayerHandLayoutSource:
  LDY.w #$0002
  LDX.w #$0000
CopyNextPlayerHandLayout:
  LDA.w SeatHandRecords & $FFFF,x
  STA.w StagedSpriteLayoutIds & $FFFF,y
  INY
  INY
  INX
  INX
  CPX.w #$001A
  BCC CopyNextPlayerHandLayout
  JML.l (ResetPlayerCardYPositions & $FFFF)
SelectFirstOpponentHandLayoutSource:
  LDY.w #$0002
  LDX.w #$0000
CopyNextFirstOpponentHandLayout:
  LDA.w $0570,x
  LDA.w $17A0,x
  STA.w StagedSpriteLayoutIds & $FFFF,y
  INY
  INY
  INX
  INX
  CPX.w #$001A
  BCC CopyNextFirstOpponentHandLayout
  JML.l (ResetPlayerCardYPositions & $FFFF)
SelectSecondOpponentHandLayoutSource:
  LDY.w #$0002
  LDX.w #$0000
CopyNextSecondOpponentHandLayout:
  LDA.w $0570,x
  LDA.w $17C0,x
  STA.w StagedSpriteLayoutIds & $FFFF,y
  INY
  INY
  INX
  INX
  CPX.w #$001A
  BCC CopyNextSecondOpponentHandLayout
  JML.l (ResetPlayerCardYPositions & $FFFF)
SelectThirdOpponentHandLayoutSource:
  LDY.w #$0002
  LDX.w #$0000
CopyNextThirdOpponentHandLayout:
  LDA.w $0570,x
  LDA.w $17E0,x
  STA.w StagedSpriteLayoutIds & $FFFF,y
  INY
  INY
  INX
  INX
  CPX.w #$001A
  BCC CopyNextThirdOpponentHandLayout
ResetPlayerCardYPositions:
  LDY.w #$0002
ResetNextPlayerCardYPosition:
  LDA.w #$00AF
  STA.w StagedSpriteYPositions & $FFFF,y
  INY
  INY
  CPY.w #$001A
  BCC ResetNextPlayerCardYPosition
  JSR.w (BuildSelectedCardStripMap & $FFFF)
ReturnFromSeatMarkerButtons:
  PLP
  RTS

; Clear four 16-word rows and seed their wraparound entries.
InitializeCardPresenceRows:
  PHP
  REP #$20
  LDX.w #$0000
ClearNextCardPresenceWord:
  LDA.w #$0000
  STA.w $1500,x
  INX
  INX
  CPX.w #$0080
  BCC ClearNextCardPresenceWord
  LDA.w #$0001
  STA.w $151C
  STA.w $151E
  STA.w $153C
  STA.w $153E
  STA.w $155C
  STA.w $155E
  STA.w $157C
  STA.w $157E
  STA.w $1500
  STA.w $1520
  STA.w $1540
  STA.w $1560
  STA.w $1580
  PLP
  RTS

; Advance the active seat, stage its hand and evaluate a play or pass.
RunOpponentTurn:
  PHP
  REP #$20
  JSR.w (AdvanceActiveSeat & $FFFF)
  JSR.w (ClearOpponentCandidatePages & $FFFF)
  STZ.w $029A
  STZ.w $02CA
  STZ.w $02C8
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0002
  BEQ InitializeOpponentTurnWorkPages
  JML.l (EnterSharedTurnPlayPath & $FFFF)
InitializeOpponentTurnWorkPages:
  LDA.w #$0000
  STA.l $7ED000
  LDX.w #$D000
  LDY.w #$D001
  LDA.w #$1FFF
  MVN $7E,$7E
  JSR.w (ClearCardWorkspace1640Page & $FFFF)
  JSR.w (ClearCardPresenceShortRow & $FFFF)
  JSR.w (ClearPlayedCardStaging & $FFFF)
  JSR.w (LoadActiveSeatCardWorkspace & $FFFF)
  JSR.w (MarkStagedCardsPresent & $FFFF)
  JSR.w (CountRanksAndSuitsInPresenceRows & $FFFF)
  JSR.w (BackUpCardPresenceRows & $FFFF)
  JSR.w (BuildFiveCardRunCandidates & $FFFF)
  JSR.w (BuildCandidateScratchF200 & $FFFF)
  JSR.w (BuildCandidateScratchF400 & $FFFF)
  JSR.w (BuildCandidateScratchF600 & $FFFF)
  JSR.w (BuildCandidateScratchF800 & $FFFF)
  JSR.w (BuildCandidateScratchFA00 & $FFFF)
  JSR.w (BuildCandidateScratchFC00 & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  LDA.w #$0400
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  LDA.w #$0600
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0200
  STA.w $02C4
  LDA.w #$0800
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  LDA.w #$0A00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0200
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0800
  STA.w $02C4
  LDA.w #$0C00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0A00
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0C00
  STA.w $02C4
  LDA.w #$0E00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  LDY.w #$0000
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0002
  BEQ BeginOpponentCandidateRecordScan
  JML.l (ClearSelectedOpponentCandidateFields & $FFFF)
BeginOpponentCandidateRecordScan:
  LDX.w #$0400
  LDY.w #$0000
ReadNextOpponentCandidateTerminator:
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ MoveToNextOpponentCandidatePage
  LDA.l $7EE000,x
  BEQ SkipOpponentCandidateRecord
  LDA.l $7EE00C,x
  CMP.w #$0001
  BEQ SkipOpponentCandidateRecord
  CMP.w #$0002
  BEQ SkipOpponentCandidateRecord
  LDA.l $7EE002,x
  CMP.w #$0033
  BEQ ReadAcceptedOpponentCandidate
  LDA.l $7EE004,x
  CMP.w #$0033
  BEQ ReadAcceptedOpponentCandidate
  LDA.l $7EE006,x
  CMP.w #$0033
  BEQ ReadAcceptedOpponentCandidate
  LDA.l $7EE008,x
  CMP.w #$0033
  BEQ ReadAcceptedOpponentCandidate
  LDA.l $7EE00A,x
  CMP.w #$0033
  BEQ ReadAcceptedOpponentCandidate
SkipOpponentCandidateRecord:
  JML.l (AdvanceOpponentCandidateRecord & $FFFF)
MoveToNextOpponentCandidatePage:
  JML.l (FindOpponentCandidatePage & $FFFF)
ReadAcceptedOpponentCandidate:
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
  PHX
  TYX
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
  TYA
  CLC
  ADC.w #$0010
  TAY
  PLX
AdvanceOpponentCandidateRecord:
  TXA
  CLC
  ADC.w #$0010
  TAX
  CPX.w #$0F00
  BCC ResumeOpponentCandidateRecordScan
  JML.l (ClearSelectedOpponentCandidateFields & $FFFF)
FindOpponentCandidatePage:
  TXA
  AND.w #$0E00
  CMP.w #$0E00
  BCS ClearSelectedOpponentCandidateFields
  CLC
  ADC.w #$0200
  TAX
  CPX.w #$0F00
  BCS ClearSelectedOpponentCandidateFields
ResumeOpponentCandidateRecordScan:
  JML.l (ReadNextOpponentCandidateTerminator & $FFFF)
ClearSelectedOpponentCandidateFields:
  TYX
  LDA.w #$0000
  STA.l $7EE000,x
  STA.l $7EE002,x
  STA.l $7EE004,x
  STA.l $7EE006,x
  STA.l $7EE008,x
  STA.l $7EE00A,x
  STA.l $7EE00C,x
  LDA.w #$FFFF
  STA.l $7EE00E,x
  JSR.w (CompareCandidatePairsInPage0A00 & $FFFF)
  JSR.w (ApplyPresetHandWeights & $FFFF)
  LDX.w #$0000
RestoreNextOpponentCandidateWord:
  LDA.l $7E6000,x
  STA.l $7EE000,x
  INX
  INX
  CPX.w #$0400
  BCC RestoreNextOpponentCandidateWord
  JSR.w (RankAndChooseOpponentCandidate & $FFFF)
  LDX.w #$0000
CheckOpponentDiscardRecord:
  LDA.w $0680,x
  BEQ AdvanceOpponentDiscardRecord
  JSR.w (LoadDiscardCandidateRecord & $FFFF)
  JML.l (FinishOpponentDiscard & $FFFF)
AdvanceOpponentDiscardRecord:
  TXA
  CLC
  ADC.w #$0010
  TAX
  CPX.w #$0070
  BCS FinishOpponentDiscard
  JML.l (CheckOpponentDiscardRecord & $FFFF)
FinishOpponentDiscard:
  JML.l (StageActiveSeatBeforeFinishingTurn & $FFFF)

; Advance modulo four and stage the corresponding seat marker.
AdvanceActiveSeat:
  PHP
  LDA.w ActiveSeatIndex & $FFFF
  CLC
  ADC.w #$0001
  AND.w #$0003
  ASL
  ASL
  ASL
  TAX
  JML.l (ReadActiveSeatMarkerCoordinates & $FFFF)

; Convert the seat two positions away into an eight-byte marker record offset.
UpdateOppositeSeatMarker:
  PHP
  LDA.w ActiveSeatIndex & $FFFF
  CLC
  ADC.w #$0002
  AND.w #$0003
  ASL
  ASL
  ASL
  TAX
  JML.l (ReadActiveSeatMarkerCoordinates & $FFFF)

; Copy the active seat's X, Y and layout words into the sprite staging area.
PositionActiveSeatMarker:
  PHP
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  ASL
  ASL
  ASL
  TAX
ReadActiveSeatMarkerCoordinates:
  LDA.l SeatMarkerPositions & $FFFF,x
  STA.w $1A1C
  LDA.l $00938E,x
  STA.w $1B1C
  LDA.l $009390,x
  STA.w $1C1C
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  PLP
  RTS
; Four eight-byte rows contain the marker X, Y and tile words for seats 0 through 3.
dataStruct SeatMarkerPositions: SeatMarkerTable, {
  seats = [
    { x_pixels = $00B9, y_pixels = $0000, tile_word = $003E, reserved = $0000 },
    { x_pixels = $0000, y_pixels = $0000, tile_word = $003E, reserved = $0000 },
    { x_pixels = $0040, y_pixels = $0000, tile_word = $003E, reserved = $0000 },
    { x_pixels = $0080, y_pixels = $0000, tile_word = $003E, reserved = $0000 },
  ]
}

; Enter the shared opponent marker update with a 16-bit accumulator.
EnterOpponentPlayMarkerUpdate:
  PHP
  REP #$20
  JML.l (InitializeOpponentPlayMarkerPositions & $FFFF)

; Display the current opponent marker and schedule its portrait on a repeated seat.
UpdateOpponentPlayMarkers:
  PHP
  REP #$20
  LDA.w ActiveSeatIndex & $FFFF
  BEQ PublishOpponentPlayMarkers
InitializeOpponentPlayMarkerPositions:
  LDA.w #$0040
  STA.w $1B1E
  STA.w $1B20
  STA.w $1B22
  STA.w $1B24
  LDA.w #$00C8
  STA.w $1A1E
  LDA.w #$000C
  STA.w $1A20
  LDA.w #$004C
  STA.w $1A22
  LDA.w #$008C
  STA.w $1A24
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  ASL
  STA.w $0250
  LDX.w $0250
  LDA.w #$0030
  STA.w $1C1E,x
  LDA.w ActiveSeatIndex & $FFFF
  CMP.w $02D4
  BNE QueueOpponentPlayMarkerSound
  LDA.w #$0000
  STA.w $1C1E
  STA.w $1C20
  STA.w $1C22
  STA.w $1C24
  LDA.w $02D6
  ASL
  TAX
  LDA.w #$0038
  STA.w PortraitScheduleOffsetsBySeat & $FFFF,x
  LDX.w $0250
  LDA.w #$0014
  STA.w PortraitScheduleOffsetsBySeat & $FFFF,x
  LDX.w #$0007
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  JML.l (PublishOpponentPlayMarkers & $FFFF)
QueueOpponentPlayMarkerSound:
  LDX.w #$001A
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
PublishOpponentPlayMarkers:
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  PLP
  RTS

; Clear candidate pages and reset the end-of-turn state words.
ResetCandidateStateAfterTurn:
  PHP
  REP #$20
  JSR.w (ClearOpponentCandidatePages & $FFFF)
  STZ.w $02CA
  LDA.w #$0088
  STA.w $0602
  STA.w $0604
  STA.w $0606
  INC.w ActiveSeatIndex & $FFFF
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  STA.w ActiveSeatIndex & $FFFF
  LDA.w $02DC
  BEQ CheckActiveSeatAgainstPreviousShooter

; Restore the caller’s processor flags and return when the hand-end word at $02DC is set.
ReturnFromTurnAfterHandEnd:
  PLP
  RTS
CheckActiveSeatAgainstPreviousShooter:
  LDA.w ActiveSeatIndex & $FFFF
  CMP.w $02D4
  BNE EnterSharedTurnPlayPath
  LDA.w #$0000
  STA.w $02D0
  STA.w $02D2
EnterSharedTurnPlayPath:
  LDA.w #$0000
  STA.l $7ED000
  LDX.w #$D000
  LDY.w #$D001
  LDA.w #$1FFF
  MVN $7E,$7E
  JSR.w (ClearCardWorkspace1640Page & $FFFF)
  JSR.w (ClearCardPresenceShortRow & $FFFF)
  JSR.w (ClearPlayedCardStaging & $FFFF)
  JSR.w (LoadActiveSeatCardWorkspace & $FFFF)
  JSR.w (MarkStagedCardsPresent & $FFFF)
  JSR.w (CountRanksAndSuitsInPresenceRows & $FFFF)
  JSR.w (BackUpCardPresenceRows & $FFFF)
  JSR.w (BuildFiveCardRunCandidates & $FFFF)
  JSR.w (BuildCandidateScratchF200 & $FFFF)
  JSR.w (BuildCandidateScratchF400 & $FFFF)
  JSR.w (BuildCandidateScratchF600 & $FFFF)
  JSR.w (BuildCandidateScratchF800 & $FFFF)
  JSR.w (BuildCandidateScratchFA00 & $FFFF)
  JSR.w (BuildCandidateScratchFC00 & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  LDA.w $02D2
  BEQ BuildCompositeCandidatesForTurn
  CMP.w #$0001
  BEQ BuildLowPageCandidatesForTurn
  CMP.w #$0002
  BEQ Build0200CandidatesForTurn
  CMP.w #$0003
  BEQ Build0400CandidatesForTurn
  CMP.w #$0004
  BEQ Build0600CandidatesForTurn
  CMP.w #$0005
  BEQ BuildRuleDependentCandidatesForTurn
  CMP.w #$0006
  BEQ Build0A00CandidatesForTurn
  CMP.w #$0007
  BEQ Build0C00CandidatesForTurn
  JML.l (StageActiveSeatBeforeFinishingTurn & $FFFF)
BuildCompositeCandidatesForTurn:
  JSR.w (MergeCandidateRecordsIntoPage0600 & $FFFF)
  JML.l (CheckTurnGuardAfterCandidate & $FFFF)
BuildLowPageCandidatesForTurn:
  JSR.w (EnterLowPageCandidateBuild & $FFFF)
  JML.l (CheckTurnGuardAfterCandidate & $FFFF)
Build0200CandidatesForTurn:
  JSR.w (BuildCandidatePage0200 & $FFFF)
  JML.l (CheckTurnGuardAfterCandidate & $FFFF)
Build0400CandidatesForTurn:
  JSR.w (BuildCandidatePage0400 & $FFFF)
  JML.l (CheckTurnGuardAfterCandidate & $FFFF)
Build0600CandidatesForTurn:
  JSR.w (BuildCandidatePage0600 & $FFFF)
  JML.l (CheckTurnGuardAfterCandidate & $FFFF)
BuildRuleDependentCandidatesForTurn:
  JSR.w (EnterRuleDependentCandidateBuild & $FFFF)
  JML.l (CheckTurnGuardAfterCandidate & $FFFF)
Build0A00CandidatesForTurn:
  JSR.w (BuildCandidatePage0A00 & $FFFF)
  JML.l (CheckTurnGuardAfterCandidate & $FFFF)
Build0C00CandidatesForTurn:
  JSR.w (BuildCandidatePage0C00 & $FFFF)
  JML.l (CheckTurnGuardAfterCandidate & $FFFF)
CheckTurnGuardAfterCandidate:
  LDA.w $029A
  BEQ CheckWhetherTurnHasCandidate
  JML.l (StageActiveSeatBeforeFinishingTurn & $FFFF)
CheckWhetherTurnHasCandidate:
  LDA.w $02CA
  BEQ BeginRestoringTurnCandidatePage
  JML.l (StageActiveSeatBeforeFinishingTurn & $FFFF)
BeginRestoringTurnCandidatePage:
  LDX.w #$0000
RestoreNextTurnCandidateWord:
  LDA.l $7E6000,x
  STA.l $7EE000,x
  INX
  INX
  CPX.w #$0400
  BCC RestoreNextTurnCandidateWord
  LDA.w $02D2
  BEQ BeginCopyingTurnCandidatePage0C00
  JML.l (StartTurnCandidateScan & $FFFF)
ScanTurnDiscardRecordIfPresent:
  JML.l (StartTurnDiscardRecordScan & $FFFF)
BeginCopyingTurnCandidatePage0C00:
  LDX.w #$0000
CopyNextTurnCandidateWord0C00:
  LDA.l $7E6C00,x
  STA.l $7EEC00,x
  INX
  INX
  CPX.w #$0400
  BCC CopyNextTurnCandidateWord0C00
  LDA.w $0680
  BNE ScanTurnDiscardRecordIfPresent
  LDA.w $0690
  BNE ScanTurnDiscardRecordIfPresent
  JSR.w (RebuildCardPresenceFromCandidates & $FFFF)
  LDA.w $0602
  CMP.w #$0001
  BEQ StartTurnCandidatePage0E00
  CMP.w #$0002
  BEQ StartTurnCandidatePage0C00
  JML.l (StartTurnDiscardRecordScan & $FFFF)
StartTurnCandidatePage0C00:
  LDX.w #$0C00
ScanNextTurnCandidateInPage0C00:
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ StageTurnFallbackCue0088
  LDA.l $7EE000,x
  BEQ AdvanceTurnCandidate0C00Record
  LDA.l $7EE002,x
  CMP.w $0604
  BEQ CommitQualifiedTurnCandidate
  LDA.l $7EE004,x
  CMP.w $0604
  BEQ CommitQualifiedTurnCandidate
CommitQualifiedTurnCandidate:
  JSR.w (CommitCandidateTablePlay & $FFFF)
  JML.l (StageActiveSeatBeforeFinishingTurn & $FFFF)
AdvanceTurnCandidate0C00Record:
  TXA
  CLC
  ADC.w #$0010
  TAX
  CPX.w #$0E00
  BCC ScanNextTurnCandidateInPage0C00
StageTurnFallbackCue0088:
  LDA.w #$0088
  STA.w $0606
  JML.l (StageActiveSeatBeforeFinishingTurn & $FFFF)
StartTurnCandidatePage0E00:
  LDX.w #$0E00
ScanNextTurnCandidateInPage0E00:
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ StageTurnFallbackCue00FF
  LDA.l $7EE000,x
  BEQ AdvanceTurnCandidate0E00Record
  LDA.l $7EE002,x
  CMP.w $0604
  BNE AdvanceTurnCandidate0E00Record
  JSR.w (CommitCandidateTablePlay & $FFFF)
  JML.l (StageActiveSeatBeforeFinishingTurn & $FFFF)
AdvanceTurnCandidate0E00Record:
  TXA
  CLC
  ADC.w #$0010
  TAX
  CPX.w #$0F00
  BCC ScanNextTurnCandidateInPage0E00
StageTurnFallbackCue00FF:
  LDA.w #$00FF
  STA.w $0606
  JML.l (StageActiveSeatBeforeFinishingTurn & $FFFF)
StartTurnDiscardRecordScan:
  LDX.w #$0000
ReadNextTurnDiscardRecord:
  LDA.w $0680,x
  BEQ AdvanceTurnDiscardRecord
  JSR.w (LoadDiscardCandidateRecord & $FFFF)
  JML.l (StageActiveSeatBeforeFinishingTurn & $FFFF)
AdvanceTurnDiscardRecord:
  TXA
  CLC
  ADC.w #$0010
  TAX
  CPX.w #$0070
  BCS FinishTurnDiscardRecordScan
  JML.l (ReadNextTurnDiscardRecord & $FFFF)
FinishTurnDiscardRecordScan:
  JML.l (StageActiveSeatBeforeFinishingTurn & $FFFF)
StartTurnCandidateScan:
  LDX.w $0518
ReadNextTurnCandidateTerminator:
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ StageActiveSeatBeforeFinishingTurn
  LDA.w $02D0
  CMP.l $7EE000,x
  BCC LoadCandidateAcceptedForTurn
  TXA
  CLC
  ADC.w #$0010
  TAX
  JML.l (ReadNextTurnCandidateTerminator & $FFFF)
LoadCandidateAcceptedForTurn:
  LDA.w $0518
  LDA.l $7EE000,x
  STA.w $02B4
  STA.w $02D0
  LDA.l $7EE002,x
  STA.w $02BE
  LDA.l $7EE004,x
  STA.w $02BC
  LDA.l $7EE006,x
  STA.w $02BA
  LDA.l $7EE008,x
  STA.w $02B8
  LDA.l $7EE00A,x
  STA.w $02B6
  LDA.l $7EE00C,x
  STA.w $02C0
  ASL
  TAX
  LDA.l PlayTypeCardCounts & $FFFF,x
  STA.w $02C2
  JSR.w (CheckFiveCardSelection & $FFFF)
  JSR.w (FindCandidateSlotsInCurrentPlay & $FFFF)
  LDA.w $02D4
  STA.w $02D6
  LDA.w ActiveSeatIndex & $FFFF
  STA.w $02D4
StageActiveSeatBeforeFinishingTurn:
  LDA.w ActiveSeatIndex & $FFFF
  STA.w $0608
  LDA.w $02D4
  STA.w $060A
  LDA.w $02D0
  STA.w $060C
  LDA.w $02D2
  STA.w $060E
  LDA.w $0514
  STA.w $0610
  LDA.w $0516
  STA.w $0612
  LDA.w $1770
  STA.w $0614
  LDA.w SceneFrameCounter & $FFFF
  STA.w $0616
  JSR.w (RefreshRemainingHandCountsAndSprites & $FFFF)
  JSR.w (UpdateOpponentPlayMarkers & $FFFF)
  PLP
  RTS

; Load card and comparison words from the selected record at WRAM $0680.
LoadDiscardCandidateRecord:
  LDA.w $0680,x
  STA.w $02B4
  STA.w $02D0
  LDA.w $0682,x
  STA.w $02BE
  LDA.w $0684,x
  STA.w $02BC
  LDA.w $0686,x
  STA.w $02BA
  LDA.w $0688,x
  STA.w $02B8
  LDA.w $068A,x
  STA.w $02B6
  LDA.w $068C,x
  STA.w $02C0
  STA.w $02D2
  ASL
  TAX
  LDA.l PlayTypeCardCounts & $FFFF,x
  STA.w $02C2
  JSR.w (CheckFiveCardSelection & $FFFF)
  JSR.w (FindCandidateSlotsInCurrentPlay & $FFFF)
  LDA.w $02D4
  STA.w $02D6
  LDA.w ActiveSeatIndex & $FFFF
  STA.w $02D4
  RTS

; Copy the seven-word candidate from the $7E:E000 work table into the current play, classify it and
; remove matching held cards.
CommitCandidateTablePlay:
  LDA.l $7EE000,x
  STA.w $02B4
  STA.w $02D0
  LDA.l $7EE002,x
  STA.w $02BE
  LDA.l $7EE004,x
  STA.w $02BC
  LDA.l $7EE006,x
  STA.w $02BA
  LDA.l $7EE008,x
  STA.w $02B8
  LDA.l $7EE00A,x
  STA.w $02B6
  LDA.l $7EE00C,x
  STA.w $02C0
  STA.w $02D2
  ASL
  TAX
  LDA.l PlayTypeCardCounts & $FFFF,x
  STA.w $02C2
  JSR.w (CheckFiveCardSelection & $FFFF)
  JSR.w (FindCandidateSlotsInCurrentPlay & $FFFF)
  LDA.w $02D4
  STA.w $02D6
  LDA.w ActiveSeatIndex & $FFFF
  STA.w $02D4
  RTS
; Card count indexed by the play type stored in the hand candidate.
PlayTypeCardCounts:
  dw $0000, $0005, $0005, $0005, $0005, $0003, $0002, $0001

; Compare staged card IDs against the candidate and record their matching slots.
FindCandidateSlotsInCurrentPlay:
  PHP
  LDX.w #$0000
CheckNextStagedPlayCard:
  LDA.w $1720,x
  BEQ RemoveCardFromStagedPlay
  CMP.w $02B6
  BEQ RemoveCardFromStagedPlay
  CMP.w $02B8
  BEQ RemoveCardFromStagedPlay
  CMP.w $02BA
  BEQ RemoveCardFromStagedPlay
  CMP.w $02BC
  BEQ RemoveCardFromStagedPlay
  CMP.w $02BE
  BEQ RemoveCardFromStagedPlay
  JML.l (AdvanceCurrentPlayCardSlot & $FFFF)
RemoveCardFromStagedPlay:
  LDA.w #$0000
  STA.w $1720,x
AdvanceCurrentPlayCardSlot:
  INX
  INX
  CPX.w #$0020
  BCC CheckNextStagedPlayCard
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  BEQ ClearUnmatchedPlayerHandSlots
  CMP.w #$0001
  BEQ ClearUnmatchedFirstOpponentHandSlots
  CMP.w #$0002
  BEQ ClearUnmatchedSecondOpponentHandSlots
  CMP.w #$0003
  BEQ ClearUnmatchedThirdOpponentHandSlots
  JML.l (ReturnFromCandidateSlotSearch & $FFFF)
; Each seat owns a $20-byte record. Clear first so leftover cards cannot survive compaction.
ClearUnmatchedPlayerHandSlots:
  LDX.w #$0000
  JML.l (ClearUnmatchedCandidateSlot & $FFFF)
ClearUnmatchedFirstOpponentHandSlots:
  LDX.w #$0020
  JML.l (ClearUnmatchedCandidateSlot & $FFFF)
ClearUnmatchedSecondOpponentHandSlots:
  LDX.w #$0040
  JML.l (ClearUnmatchedCandidateSlot & $FFFF)
ClearUnmatchedThirdOpponentHandSlots:
  LDX.w #$0060
  JML.l (ClearUnmatchedCandidateSlot & $FFFF)
ClearUnmatchedCandidateSlot:
  TXY
  LDA.w #$0000
  STA.w $0250
ClearNextSeatHandSlot:
  LDA.w #$0000
  STA.w SeatHandRecords & $FFFF,y
  INY
  INY
  INC.w $0250
  INC.w $0250
  LDA.w $0250
  CMP.w #$0020
  BCC ClearNextSeatHandSlot
  LDY.w #$0000
CopyRetainedCardBackToSeatHand:
  LDA.w $1720,y
  STA.w SeatHandRecords & $FFFF,x
  BEQ AdvanceRetainedCardScan
  INX
  INX
AdvanceRetainedCardScan:
  INY
  INY
  CPY.w #$0020
  BCC CopyRetainedCardBackToSeatHand
ReturnFromCandidateSlotSearch:
  PLP
  RTS

; Set 16-bit accumulator width before falling into the shared candidate builder.
EnterLowPageCandidateBuild:
  PHP
  REP #$20

; Visit the low candidate pages before combining the evaluated hands.
BuildLowPageHandCandidates:
  LDA.w #$0000
  STA.w $02C4
  LDA.w #$0000
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0200
  STA.w $02C4
  LDA.w #$0400
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  LDA.w #$0600
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  LDA.w #$0800
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0800
  STA.w $02C4
  LDA.w #$0A00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0A00
  STA.w $02C4
  LDA.w #$0C00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0C00
  STA.w $02C4
  LDA.w #$0E00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  JSR.w (CompareCandidatePairsInPage0A00 & $FFFF)
  JSR.w (ApplyPresetHandWeights & $FFFF)
  JSR.w (MarkEmptySingleCardCandidatePage & $FFFF)
  JSR.w (RankAndChooseOpponentCandidate & $FFFF)
  PLP
  RTS

; Mark the turn as having no candidate when the first record is the page terminator.
MarkEmptySingleCardCandidatePage:
  PHP
  LDA.l $7EE00E
  CMP.w #$FFFF
  BNE ReturnFromCandidatePageEmptyTest
  LDA.w #$0001
  STA.w $02CA
ReturnFromCandidatePageEmptyTest:
  PLP
  RTS

; Build 16-byte candidate records in the $0200 page, ending with a $FFFF sentinel.
BuildCandidatePage0200:
  PHP
  REP #$20
  LDA.w #$0200
  STA.w $02C4
  LDA.w #$0000
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0200
  STA.w $02C4
  LDA.w #$0400
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  LDA.w #$0600
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  LDA.w #$0800
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0800
  STA.w $02C4
  LDA.w #$0A00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0A00
  STA.w $02C4
  LDA.w #$0C00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0C00
  STA.w $02C4
  LDA.w #$0E00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  JSR.w (CompareCandidatePairsInPage0A00 & $FFFF)
  JSR.w (ApplyPresetHandWeights & $FFFF)
  JSR.w (MarkEmptySingleCardCandidatePage & $FFFF)
  JSR.w (RankAndChooseOpponentCandidate & $FFFF)
  PLP
  RTS

; Build candidate records in the $0400 page and append its end marker.
BuildCandidatePage0400:
  PHP
  REP #$20
  LDA.w #$0400
  STA.w $02C4
  LDA.w #$0000
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0200
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0200
  STA.w $02C4
  LDA.w #$0400
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  LDA.w #$0600
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  LDA.w #$0800
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0800
  STA.w $02C4
  LDA.w #$0A00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0A00
  STA.w $02C4
  LDA.w #$0C00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0C00
  STA.w $02C4
  LDA.w #$0E00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  JSR.w (CompareCandidatePairsInPage0A00 & $FFFF)
  JSR.w (ApplyPresetHandWeights & $FFFF)
  JSR.w (MarkEmptySingleCardCandidatePage & $FFFF)
  JSR.w (RankAndChooseOpponentCandidate & $FFFF)
  PLP
  RTS

; Build candidate records in the $0600 page and append its end marker.
BuildCandidatePage0600:
  PHP
  REP #$20
  LDA.w #$0600
  STA.w $02C4
  LDA.w #$0000
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0200
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0200
  STA.w $02C4
  LDA.w #$0400
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  LDA.w #$0600
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  LDA.w #$0800
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0800
  STA.w $02C4
  LDA.w #$0A00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0A00
  STA.w $02C4
  LDA.w #$0C00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0C00
  STA.w $02C4
  LDA.w #$0E00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  JSR.w (CompareCandidatePairsInPage0A00 & $FFFF)
  JSR.w (ApplyPresetHandWeights & $FFFF)
  JSR.w (MarkEmptySingleCardCandidatePage & $FFFF)
  JSR.w (RankAndChooseOpponentCandidate & $FFFF)
  PLP
  RTS

; Set 16-bit accumulator width before the rule-dependent candidate builder.
EnterRuleDependentCandidateBuild:
  PHP
  REP #$20

; Use the extra-rules bits at $0354 to choose which candidate pages to build.
BuildRuleDependentHandCandidates:
  LDA.w #$0800
  STA.w $02C4
  LDA.w #$0000
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0008
  BNE CheckHighRuleBitForSharedCandidateBuild
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
CheckHighRuleBitForSharedCandidateBuild:
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0010
  BNE CompareShared0200And0400Candidates
  LDA.w #$0200
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
CompareShared0200And0400Candidates:
  LDA.w #$0200
  STA.w $02C4
  LDA.w #$0400
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  LDA.w #$0600
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  LDA.w #$0800
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0800
  STA.w $02C4
  LDA.w #$0A00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0A00
  STA.w $02C4
  LDA.w #$0C00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0C00
  STA.w $02C4
  LDA.w #$0E00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  JSR.w (CompareCandidatePairsInPage0A00 & $FFFF)
  JSR.w (ApplyPresetHandWeights & $FFFF)
  JSR.w (MarkEmptySingleCardCandidatePage & $FFFF)
  JSR.w (RankAndChooseOpponentCandidate & $FFFF)
  PLP
  RTS

; Populate the $0A00 candidate page using the enabled rule bits.
BuildCandidatePage0A00:
  PHP
  REP #$20
  LDA.w #$0A00
  STA.w $02C4
  LDA.w #$0000
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0008
  BNE CheckHighRuleBitFor0A00Build
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
CheckHighRuleBitFor0A00Build:
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0010
  BNE Compare0200And0400For0A00Page
  LDA.w #$0200
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
Compare0200And0400For0A00Page:
  LDA.w #$0200
  STA.w $02C4
  LDA.w #$0400
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  LDA.w #$0600
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  LDA.w #$0800
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0800
  STA.w $02C4
  LDA.w #$0A00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0A00
  STA.w $02C4
  LDA.w #$0C00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0C00
  STA.w $02C4
  LDA.w #$0E00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  JSR.w (CompareCandidatePairsInPage0A00 & $FFFF)
  JSR.w (ApplyPresetHandWeights & $FFFF)
  JSR.w (MarkEmptySingleCardCandidatePage & $FFFF)
  JSR.w (RankAndChooseOpponentCandidate & $FFFF)
  PLP
  RTS

; Populate and mark the end of the $0C00 candidate page.
BuildCandidatePage0C00:
  PHP
  REP #$20
  LDA.w #$0C00
  STA.w $02C4
  LDA.w #$0000
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0008
  BNE CheckHighRuleBitFor0C00Build
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
CheckHighRuleBitFor0C00Build:
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0010
  BNE Compare0200And0400For0C00Page
  LDA.w #$0200
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
Compare0200And0400For0C00Page:
  LDA.w #$0200
  STA.w $02C4
  LDA.w #$0400
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w $1580
  CMP.w #$0010
  BCC Compare0400And0600For0C00Page
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
Compare0400And0600For0C00Page:
  LDA.w #$0400
  STA.w $02C4
  LDA.w #$0600
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w $1580
  CMP.w #$0010
  BCC Compare0600And0800For0C00Page
  LDA.w #$0600
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
Compare0600And0800For0C00Page:
  LDA.w #$0600
  STA.w $02C4
  LDA.w #$0800
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w $1580
  CMP.w #$0010
  BCC Compare0800And0A00For0C00Page
  LDA.w #$0400
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
Compare0800And0A00For0C00Page:
  LDA.w #$0800
  STA.w $02C4
  LDA.w #$0A00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0A00
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0A00
  STA.w $02C4
  LDA.w #$0C00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0C00
  STA.w $02C4
  LDA.w #$0E00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  JSR.w (CompareCandidatePairsInPage0A00 & $FFFF)
  JSR.w (ApplyPresetHandWeights & $FFFF)
  JSR.w (MarkEmptySingleCardCandidatePage & $FFFF)
  JSR.w (RankAndChooseOpponentCandidate & $FFFF)
  PLP
  RTS

; Build the composite candidate records beginning at the $0600 page.
MergeCandidateRecordsIntoPage0600:
  PHP
  REP #$20
  LDA.w #$0600
  STA.w $02C4
  LDA.w #$0000
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0400
  STA.w $02C4
  LDA.w #$0400
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0600
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  LDA.w #$0600
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0200
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0200
  STA.w $02C4
  LDA.w #$0800
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0000
  STA.w $02C4
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0800
  STA.w $02C4
  LDA.w #$0A00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0A00
  STA.w $02C4
  LDA.w #$0C00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  LDA.w #$0C00
  STA.w $02C4
  LDA.w #$0E00
  STA.w $02C6
  JSR.w (CompareAndAppendCandidateWords & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  JSR.w (CompareCandidatePairsInPage0A00 & $FFFF)
  JSR.w (ApplyPresetHandWeights & $FFFF)
  JSR.w (RankAndChooseOpponentCandidate & $FFFF)
  PLP
  RTS

; Walk pairs of records from the same candidate page and test their card fields.
CompareCandidatePairsInPage0A00:
  PHP
  REP #$20
  LDA.w #$0A00
  STA.w $02C4
  LDA.w #$0A10
  STA.w $02C6
CheckLeft0A00Candidate:
  LDX.w $02C4
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ Begin0C00CandidatePairScan
  LDX.w $02C6
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ AdvanceLeft0A00Candidate
  LDA.l $7EE000,x
  LDX.w $02C4
  CMP.l $7EE000,x
  BCS AdvanceRight0A00Candidate
  JSR.w (CompareCandidateCardSlots & $FFFF)
AdvanceRight0A00Candidate:
  LDA.w $02C6
  CLC
  ADC.w #$0010
  STA.w $02C6
  CMP.w #$0A00
  BCC CheckLeft0A00Candidate
AdvanceLeft0A00Candidate:
  LDA.w $02C4
  CLC
  ADC.w #$0010
  STA.w $02C4
  TAX
  CLC
  ADC.w #$0010
  STA.w $02C6
  CPX.w #$0BF0
  BCC CheckLeft0A00Candidate
Begin0C00CandidatePairScan:
  LDA.w #$0C00
  STA.w $02C4
  LDA.w #$0C10
  STA.w $02C6
CheckLeft0C00Candidate:
  LDX.w $02C4
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ Begin0E00CandidatePairScan
  LDX.w $02C6
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ AdvanceLeft0C00Candidate
  LDA.w $E000,y
  LDX.w $02C4
  CMP.l $7EE000,x
  BCS AdvanceRight0C00Candidate
  JSR.w (CompareCandidateCardSlots & $FFFF)
AdvanceRight0C00Candidate:
  LDA.w $02C6
  CLC
  ADC.w #$0010
  STA.w $02C6
  CMP.w #$0E00
  BCC CheckLeft0C00Candidate
AdvanceLeft0C00Candidate:
  LDA.w $02C4
  CLC
  ADC.w #$0010
  STA.w $02C4
  TAX
  CLC
  ADC.w #$0010
  STA.w $02C6
  CPX.w #$0DF0
  BCC CheckLeft0C00Candidate
Begin0E00CandidatePairScan:
  LDA.w #$0E00
  STA.w $02C4
  LDA.w #$0E10
  STA.w $02C6
CheckLeft0E00Candidate:
  LDX.w $02C4
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ BeginLeadingCandidateComparison
  LDX.w $02C6
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ AdvanceLeft0E00Candidate
  LDA.l $7EE000,x
  LDX.w $02C4
  CMP.l $7EE000,x
  BCS AdvanceRight0E00Candidate
  JSR.w (CompareCandidateCardSlots & $FFFF)
AdvanceRight0E00Candidate:
  LDA.w $02C6
  CLC
  ADC.w #$0010
  STA.w $02C6
  CMP.w #$0F00
  BCC CheckLeft0E00Candidate
AdvanceLeft0E00Candidate:
  LDA.w $02C4
  CLC
  ADC.w #$0010
  STA.w $02C4
  TAX
  CLC
  ADC.w #$0010
  STA.w $02C6
  CPX.w #$0F00
  BCC CheckLeft0E00Candidate
BeginLeadingCandidateComparison:
  LDX.w #$0000
CheckNextLeadingCandidateRecord:
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ CompareCandidateCardWordsAfterScan
  LDA.w $02D0
  CMP.l $7EE000,x
  BCC AdvanceLeadingCandidateRecord
  LDA.w #$0000
  STA.l $7EE000,x
  STA.l $7EE002,x
  STA.l $7EE004,x
  STA.l $7EE006,x
  STA.l $7EE008,x
  STA.l $7EE00A,x
  STA.l $7EE00C,x
AdvanceLeadingCandidateRecord:
  TXA
  CLC
  ADC.w #$0010
  TAX
  CPX.w #$0400
  BCC CheckNextLeadingCandidateRecord
CompareCandidateCardWordsAfterScan:
  JML.l (StartCandidateCardWordComparison & $FFFF)

; Stage five card words from one candidate before comparing against the other record.
CompareCandidateCardSlots:
  LDX.w $02C4
  LDA.l $7EE000,x
  STA.w $0540
  LDA.l $7EE002,x
  STA.w $0542
  LDA.l $7EE004,x
  STA.w $0544
  LDA.l $7EE006,x
  STA.w $0546
  LDA.l $7EE008,x
  STA.w $0548
  LDA.l $7EE00A,x
  STA.w $054A
  LDA.l $7EE00C,x
  STA.w $054C
  LDA.l $7EE00E,x
  STA.w $054E
  LDX.w $02C6
  LDA.l $7EE000,x
  STA.w $0550
  LDA.l $7EE002,x
  STA.w $0552
  LDA.l $7EE004,x
  STA.w $0554
  LDA.l $7EE006,x
  STA.w $0556
  LDA.l $7EE008,x
  STA.w $0558
  LDA.l $7EE00A,x
  STA.w $055A
  LDA.l $7EE00C,x
  STA.w $055C
  LDA.l $7EE00E,x
  STA.w $055E
  LDX.w $02C4
  LDA.w $0550
  STA.l $7EE000,x
  LDA.w $0552
  STA.l $7EE002,x
  LDA.w $0554
  STA.l $7EE004,x
  LDA.w $0556
  STA.l $7EE006,x
  LDA.w $0558
  STA.l $7EE008,x
  LDA.w $055A
  STA.l $7EE00A,x
  LDA.w $055C
  STA.l $7EE00C,x
  LDA.w $055E
  STA.l $7EE00E,x
  LDX.w $02C6
  LDA.w $0540
  STA.l $7EE000,x
  LDA.w $0542
  STA.l $7EE002,x
  LDA.w $0544
  STA.l $7EE004,x
  LDA.w $0546
  STA.l $7EE006,x
  LDA.w $0548
  STA.l $7EE008,x
  LDA.w $054A
  STA.l $7EE00A,x
  LDA.w $054C
  STA.l $7EE00C,x
  LDA.w $054E
  STA.l $7EE00E,x
  RTS
StartCandidateCardWordComparison:
  LDX.w #$0000
ClearNextCandidatePageTailWord:
  LDA.w #$0000
  STA.l $7EE3F0,x
  STA.l $7EE5F0,x
  STA.l $7EE7F0,x
  STA.l $7EE9F0,x
  STA.l $7EEBF0,x
  STA.l $7EEDF0,x
  STA.l $7EEEF0,x
  INX
  INX
  CPX.w #$000A
  BCC ClearNextCandidatePageTailWord
  LDA.w #$0000
  STA.l $7EE3F0
  STA.l $7EE5F0
  STA.l $7EE7F0
  STA.l $7EE9F0
  STA.l $7EEBF0
  STA.l $7EEDF0
  STA.l $7EEFF0
  LDA.w #$FFFF
  STA.l $7EE3FE
  STA.l $7EE5FE
  STA.l $7EE7FE
  STA.l $7EE9FE
  STA.l $7EEBFE
  STA.l $7EEDFE
  STA.l $7EEFFE
  PLP
  RTS

; Adjust candidate weighting according to the current hand counts and preset tables.
ApplyPresetHandWeights:
  PHP
  REP #$20
  LDA.w $1770
  CMP.w #$0003
  BCC InitializeAlternativePresetComparison
  LDA.w RemainingCardCountsBySeat & $FFFF
  CMP.w #$0005
  BCC InitializeAlternativePresetComparison
  LDA.w #$0000
  STA.w $02C4
  LDA.w #$0010
  STA.w $02C6
CheckPresetPairLeftRecord:
  LDX.w $02C4
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ BeginPresetWeightScan
  LDX.w $02C6
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ AdvancePresetPairLeftRecord
  LDX.w $02C4
  LDA.l $7EE000,x
  LDX.w $02C6
  CMP.l $7EE000,x
  BCC AdvancePresetPairRightRecord
  JSR.w (CompareCandidateCardSlots & $FFFF)
AdvancePresetPairRightRecord:
  LDA.w $02C6
  CLC
  ADC.w #$0010
  STA.w $02C6
  CMP.w #$0400
  BCC CheckPresetPairLeftRecord
AdvancePresetPairLeftRecord:
  LDA.w $02C4
  CLC
  ADC.w #$0010
  STA.w $02C4
  TAX
  CLC
  ADC.w #$0010
  STA.w $02C6
  CPX.w #$03F0
  BCC CheckPresetPairLeftRecord
BeginPresetWeightScan:
  JML.l (ScanLeadingPresetCandidateWeights & $FFFF)
; The preset-size guard selects this comparison before the shared record scan.
InitializeAlternativePresetComparison:
  LDA.w #$0000
  STA.w $02C4
  LDA.w #$0010
  STA.w $02C6
CheckAlternativePresetLeftRecord:
  LDX.w $02C4
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ScanLeadingPresetCandidateWeights
  LDX.w $02C6
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ AdvanceAlternativePresetLeftRecord
  LDX.w $02C4
  LDA.l $7EE000,x
  LDX.w $02C6
  CMP.l $7EE000,x
  BCS AdvanceAlternativePresetRightRecord
  JSR.w (CompareCandidateCardSlots & $FFFF)
AdvanceAlternativePresetRightRecord:
  LDA.w $02C6
  CLC
  ADC.w #$0010
  STA.w $02C6
  CMP.w #$0400
  BCC CheckAlternativePresetLeftRecord
AdvanceAlternativePresetLeftRecord:
  LDA.w $02C4
  CLC
  ADC.w #$0010
  STA.w $02C4
  TAX
  CLC
  ADC.w #$0010
  STA.w $02C6
  CPX.w #$03F0
  BCC CheckAlternativePresetLeftRecord
ScanLeadingPresetCandidateWeights:
  LDX.w #$0000
BackUpNextPresetCandidateWord:
  LDA.l $7EE000,x
  STA.l $7E6000,x
  INX
  INX
  CPX.w #$0400
  BCC BackUpNextPresetCandidateWord
  LDA.w $1770
  CMP.w #$0003
  BCC InitializePresetThreshold0064
  LDA.w $02D4
  BNE CheckActiveSeatRemainingCardThreshold
  LDA.w RemainingCardCountsBySeat & $FFFF
  CMP.w #$0005
  BCC InitializePresetThreshold0064
CheckActiveSeatRemainingCardThreshold:
  LDA.w ActiveSeatIndex & $FFFF
  ASL
  TAX
  LDA.w RemainingCardCountsBySeat & $FFFF,x
  CMP.w #$000A
  BCC FinishPresetWeightScan
  LDA.w #$0000
  STA.w $02C4
CheckNextPresetWeightRecord:
  LDX.w $02C4
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ FinishPresetWeightScan
  LDA.l $7EE00C,x
  CMP.w #$0001
  BEQ LowerPresetCandidateWeight
  CMP.w #$0002
  BEQ LowerPresetCandidateWeight
  JML.l (AdvancePresetCandidateRecord & $FFFF)
LowerPresetCandidateWeight:
  LDA.l $7EE000,x
  SEC
  SBC.w #$0200
  STA.l $7EE000,x
AdvancePresetCandidateRecord:
  LDA.w $02C4
  CLC
  ADC.w #$0010
  STA.w $02C4
  CMP.w #$03F0
  BCC CheckNextPresetWeightRecord
FinishPresetWeightScan:
  JML.l (ClearPresetPlayResult & $FFFF)
InitializePresetThreshold0064:
  LDA.w #$0064
  STA.w $0600
  LDX.w #$0000
ReadNextPresetThresholdRecord:
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ClearPresetResultAfterThresholdScan
  LDA.l $7EE000,x
  BEQ AdvancePresetThresholdRecord
  LDA.l $7EE00C,x
  CMP.w #$0001
  BEQ AdvancePresetThresholdRecord
  CMP.w #$0002
  BEQ AdvancePresetThresholdRecord
  LDA.w $0600
  CLC
  ADC.l $7EE000,x
  STA.l $7EE000,x
  DEC.w $0600
  DEC.w $0600
AdvancePresetThresholdRecord:
  TXA
  CLC
  ADC.w #$0010
  TAX
  CPX.w #$03F0
  BCC ReadNextPresetThresholdRecord
ClearPresetResultAfterThresholdScan:
  JML.l (ClearPresetPlayResult & $FFFF)
ClearPresetPlayResult:
  STZ.w $0600
  LDA.w $02D4
  BNE ScanCandidateWeightsForChosenPreset
  LDA.w RemainingCardCountsBySeat & $FFFF
  ASL
  TAX
  LDA.l PlayerPresetHandWeights & $FFFF,x
  STA.w $0600
  JML.l (ScanCandidateWeightsForChosenPreset & $FFFF)
; Initial weight for a player hand candidate, indexed by the word at $1760.
PlayerPresetHandWeights:
  dw $0000, $0800, $0600, $0400, $0200, $0100, $0000, $0000
  dw $0000, $0000, $0000, $0000, $0000, $0000
ScanCandidateWeightsForChosenPreset:
  LDX.w #$0000
ReadNextWeightedPresetRecord:
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ ReturnFromChosenPresetScan
  LDA.l $7EE000,x
  BEQ AdvanceWeightedPresetRecord
  LDA.l $7EE000,x
  CLC
  ADC.w $0600
  STA.l $7EE000,x
AdvanceWeightedPresetRecord:
  TXA
  CLC
  ADC.w #$0010
  TAX
  CLC
  ADC.w #$0010
  TAY
  CPX.w #$03F0
  BCC ReadNextWeightedPresetRecord
ReturnFromChosenPresetScan:
  PLP
  RTS

; Compare the selected candidate records and append eligible card words.
CompareAndAppendCandidateWords:
  PHP
  REP #$20
  PHY
  PHX
ReadCandidatePairOffsets:
  LDY.w $02C6
  LDX.w $02C4
  LDA.l $7EF00E,x
  CMP.w #$FFFF
  BNE ReadSelectedCandidateWordsFromF000
  JML.l (InitializeCandidateAppendSlot & $FFFF)
ReadSelectedCandidateWordsFromF000:
  LDX.w $02C4
  LDA.l $7EF000,x
  BEQ AdvanceCandidatePairLeftOffset
  STA.w $0540
  LDA.l $7EF002,x
  STA.w $0542
  LDA.l $7EF004,x
  STA.w $0544
  LDA.l $7EF006,x
  STA.w $0546
  LDA.l $7EF008,x
  STA.w $0548
  LDA.l $7EF00A,x
  STA.w $054A
  LDA.l $7EF00C,x
  STA.w $054C
  LDA.l $7EF00E,x
  STA.w $054E
  LDX.w $02C6
  LDA.w $0540
  STA.l $7EE000,x
  LDA.w $0542
  STA.l $7EE002,x
  LDA.w $0544
  STA.l $7EE004,x
  LDA.w $0546
  STA.l $7EE006,x
  LDA.w $0548
  STA.l $7EE008,x
  LDA.w $054A
  STA.l $7EE00A,x
  LDA.w $054C
  STA.l $7EE00C,x
  LDA.w $054E
  STA.l $7EE00E,x
  LDA.w $02C6
  CLC
  ADC.w #$0010
  STA.w $02C6
AdvanceCandidatePairLeftOffset:
  LDA.w $02C4
  CLC
  ADC.w #$0010
  STA.w $02C4
  JML.l (ReadCandidatePairOffsets & $FFFF)
InitializeCandidateAppendSlot:
  LDX.w $02C6
  LDA.w #$0000
  STA.l $7EE000,x
  STA.l $7EE002,x
  STA.l $7EE004,x
  STA.l $7EE006,x
  STA.l $7EE008,x
  STA.l $7EE00A,x
  STA.l $7EE00C,x
  LDA.w #$FFFF
  STA.l $7EE00E,x
  PLX
  PLY
  PLP
  RTS

; Rebuild the WRAM card-presence workspace from the staged candidate records.
RebuildCardPresenceFromCandidates:
  PHP
  JSR.w (ClearCardPresenceCandidateRows & $FFFF)
  LDA.w #$0000
  STA.w $02C4
ReadStagedCandidateTerminator:
  LDX.w $02C4
  LDA.l $7E6C0E,x
  CMP.w #$FFFF
  BNE MarkCardsFromNonemptyCandidate
  LDA.w $02C4
  AND.w #$0E00
  CLC
  ADC.w #$0200
  CMP.w #$0300
  BCS CountCardPresenceAfterCandidateScan
  STA.w $02C4
  JML.l (ReadStagedCandidateTerminator & $FFFF)
MarkCardsFromNonemptyCandidate:
  LDA.l $7E6C00,x
  BEQ AdvanceStagedPresenceCandidateRecord
  LDA.l $7E6C02,x
  JSR.w (MarkNonzeroCandidateCard & $FFFF)
  LDA.l $7E6C04,x
  JSR.w (MarkNonzeroCandidateCard & $FFFF)
  LDA.l $7E6C06,x
  JSR.w (MarkNonzeroCandidateCard & $FFFF)
  LDA.l $7E6C08,x
  JSR.w (MarkNonzeroCandidateCard & $FFFF)
  LDA.l $7E6C0A,x
  JSR.w (MarkNonzeroCandidateCard & $FFFF)
AdvanceStagedPresenceCandidateRecord:
  LDA.w $02C4
  CLC
  ADC.w #$0010
  STA.w $02C4
  JML.l (ReadStagedCandidateTerminator & $FFFF)
CountCardPresenceAfterCandidateScan:
  JSR.w (CountRanksAndSuitsInPresenceRows & $FFFF)
  LDA.w RemainingCardCountsBySeat & $FFFF
  CMP.w #$0001
  BEQ BeginDescendingPresenceCountScan
  CMP.w #$0002
  BEQ BeginDescendingSingleCardPresenceScan
  CMP.w #$0005
  BCC BeginDescendingPresenceCountScan
  LDX.w #$0006
CheckNextSingleCardPresenceCount:
  LDA.w $1580,x
  BEQ AdvanceSingleCardPresenceSlot
  CMP.w #$0001
  BEQ StageSingleCardPresenceResult
  LDA.w #$0002
  STA.w $0602
  JML.l (CheckExistingCardPresence & $FFFF)
AdvanceSingleCardPresenceSlot:
  INX
  INX
  CPX.w #$0020
  BCC CheckNextSingleCardPresenceCount
  JML.l (ReturnFromCardPresenceRebuild & $FFFF)
BeginDescendingPresenceCountScan:
  LDX.w #$0020
CheckDescendingPresenceForPair:
  LDA.w $1580,x
  BEQ RewindDescendingPairPresenceSlot
  CMP.w #$0001
  BEQ RewindDescendingPairPresenceSlot
  LDA.w #$0002
  STA.w $0602
  JML.l (CheckExistingCardPresence & $FFFF)
RewindDescendingPairPresenceSlot:
  DEX
  DEX
  CPX.w #$0006
  BCS CheckDescendingPresenceForPair
BeginDescendingSingleCardPresenceScan:
  LDX.w #$0020
CheckDescendingPresenceForSingleton:
  LDA.w $1580,x
  BEQ RewindDescendingSingleCardPresenceSlot
  CMP.w #$0001
  BEQ StageSingleCardPresenceResult
RewindDescendingSingleCardPresenceSlot:
  DEX
  DEX
  CPX.w #$0006
  BCS CheckDescendingPresenceForSingleton
  LDX.w #$0020
CheckDescendingFallbackPresenceCount:
  LDA.w $1580,x
  BEQ RewindDescendingFallbackPresenceSlot
  CMP.w #$0001
  BEQ StageSingleCardPresenceResult
  LDA.w #$0002
  STA.w $0602
  JML.l (CheckExistingCardPresence & $FFFF)
RewindDescendingFallbackPresenceSlot:
  DEX
  DEX
  CPX.w #$0006
  BCS CheckDescendingFallbackPresenceCount
  JML.l (ReturnFromCardPresenceRebuild & $FFFF)
StageSingleCardPresenceResult:
  LDA.w #$0001
  STA.w $0602
  JML.l (CheckExistingCardPresence & $FFFF)
CheckExistingCardPresence:
  LDA.w $1500,x
  BNE SetPresenceSuitOffset00
  LDA.w $1520,x
  BNE SetPresenceSuitOffset10
  LDA.w $1540,x
  BNE SetPresenceSuitOffset20
  LDA.w $1560,x
  BNE SetPresenceSuitOffset30
  LDA.w #$00FF
  STA.w $0602
  STA.w $0604
  STA.w $0606
  JML.l (ReturnFromCardPresenceRebuild & $FFFF)
SetPresenceSuitOffset00:
  LDA.w #$0000
  STA.w $0604
  JML.l (ConvertPresenceOffsetToCardIndex & $FFFF)
SetPresenceSuitOffset10:
  LDA.w #$0010
  STA.w $0604
  JML.l (ConvertPresenceOffsetToCardIndex & $FFFF)
SetPresenceSuitOffset20:
  LDA.w #$0020
  STA.w $0604
  JML.l (ConvertPresenceOffsetToCardIndex & $FFFF)
SetPresenceSuitOffset30:
  LDA.w #$0030
  STA.w $0604
  JML.l (ConvertPresenceOffsetToCardIndex & $FFFF)
ConvertPresenceOffsetToCardIndex:
  TXA
  LSR
  CLC
  ADC.w $0604
  STA.w $0604
  AND.w #$000F
  CMP.w #$000F
  BEQ RemapPresenceWraparoundToRankTwo
  CMP.w #$000E
  BEQ RemapPresenceWraparoundToAce
  JML.l (ReturnFromCardPresenceRebuild & $FFFF)
RemapPresenceWraparoundToRankTwo:
  LDA.w $0604
  AND.w #$00F0
  CLC
  ADC.w #$0002
  STA.w $0604
  JML.l (ReturnFromCardPresenceRebuild & $FFFF)
RemapPresenceWraparoundToAce:
  LDA.w $0604
  AND.w #$00F0
  CLC
  ADC.w #$0001
  STA.w $0604
ReturnFromCardPresenceRebuild:
  PLP
  RTS

; Record a nonzero candidate card ID in the word table at $1500 and preserve the caller’s X
; register.
MarkNonzeroCandidateCard:
  PHX
  BEQ RestoreIndexAfterMarkingPresence
  ASL
  TAX
  LDA.w #$0001
  STA.w $1500,x
RestoreIndexAfterMarkingPresence:
  PLX
  RTS

; Copy slot-to-card entries through $7E:6000 and stage the paired scratch tables.
CopyCardSlotsToScratch:
  LDX.w #$0000
  TXY
CopyNextCardSlotIdToScratch:
  LDA.l (CardIdBySlot & $7FFFFF),x
  STA.l $7E6000,x
  LDA.l $7E6000,x
  STA.w $0800,x
  STA.l $7E8000,x
  LDA.w $6000,y
  STA.w $0700,x
  STA.l $7E7000,x
  INX
  INX
  TXY
  CPY.w #$0080
  BCC CopyNextCardSlotIdToScratch
  RTS

; Use the play type to select the rank table before updating candidate records.
RankCandidatePageByPlayType:
  PHP
  REP #$20
  LDA.w $02B2
  CLC
  ASL
  TAX
  LDA.l PlayRankTablePointers & $FFFF,x
  STA.b $14
  LDA.w #$0000
  STA.b $16
  LDA.w $02B2
  DEC
  CLC
  ASL
  ASL
  ASL
  ASL
  ASL
  ASL
  ASL
  ASL
  ASL
  TAX
ReadRankedCandidateTerminator:
  LDA.l $7EF00E,x
  CMP.w #$FFFF
  BEQ ReturnFromCandidateRankPage
  LDA.w $02B2
  STA.l $7EF00C,x
  CMP.w #$0001
  BEQ RankF000RecordFromCardWords
  CMP.w #$0004
  BEQ RankF000RecordFromCardWords
  JML.l (ComputeRankIndexFromCandidateCard & $FFFF)
RankF000RecordFromCardWords:
  LDA.l $7EF002,x
  AND.w #$000F
  CMP.w #$0006
  BNE ComputeRankIndexFromCandidateCard
  LDA.l $7EF00A,x
  JML.l (ScaleCandidateRankTableIndex & $FFFF)
ComputeRankIndexFromCandidateCard:
  LDA.l $7EF002,x
ScaleCandidateRankTableIndex:
  CLC
  ASL
  TAY
  LDA [$14],y
  STA.l $7EF000,x
  TXA
  CLC
  ADC.w #$0010
  TAX
  JML.l (ReadRankedCandidateTerminator & $FFFF)
ReturnFromCandidateRankPage:
  PLP
  RTS

; Clear and populate the candidate buffer at WRAM $7E:F200.
BuildCandidateScratchF200:
  PHP
  REP #$20
  LDA.w #$0000
  STA.l $7EF200
  LDX.w #$F200
  LDY.w #$F201
  LDA.w #$01FF
  MVN $7E,$7E
  LDA.w #$0002
  STA.w $02B2
  STZ.w $02AA
  LDY.w #$0006
  LDX.w #$0000
CheckF200CandidateRankCount:
  LDA.w $1580,y
  CMP.w #$0004
  BCC AdvanceF200CandidateRank
  LDX.w $02AA
  TYA
  LSR
  CLC
  TAX
  CPX.w #$000E
  BNE CheckF200CandidateWraparoundRank
  LDA.w #$0001
  JML.l (StageF200CandidateFirstSlot & $FFFF)
ContinueF200CandidateRankScan:
  JML.l (CheckF200CandidateRankCount & $FFFF)
CheckF200CandidateWraparoundRank:
  CPX.w #$000F
  BNE StageF200CandidateFirstSlot
  LDA.w #$0002
StageF200CandidateFirstSlot:
  STA.w $02B4
  CLC
  ADC.w #$0010
  STA.w $02B6
  ADC.w #$0010
  STA.w $02B8
  ADC.w #$0010
  STA.w $02BA
  PHY
  LDY.w #$0000
TestF200CandidateAgainstNextPlayedCard:
  LDA.w $1720,y
  BEQ AdvanceF200PlayedCardSlot
  AND.w #$000F
  CMP.w $02B4
  BEQ AdvanceF200PlayedCardSlot
  LDX.w $02AA
  LDA.w $1720,y
  STA.l $7EF20A,x
  LDA.w $02B4
  STA.l $7EF202,x
  LDA.w $02B6
  STA.l $7EF204,x
  LDA.w $02B8
  STA.l $7EF206,x
  LDA.w $02BA
  STA.l $7EF208,x
  LDA.w $02AA
  CLC
  ADC.w #$0010
  STA.w $02AA
AdvanceF200PlayedCardSlot:
  INY
  INY
  CPY.w #$001A
  BCC TestF200CandidateAgainstNextPlayedCard
  PLY
AdvanceF200CandidateRank:
  INY
  INY
  CPY.w #$001F
  BCC ContinueF200CandidateRankScan
  LDX.w $02AA
  LDA.w #$FFFF
  STA.l $7EF20E,x
  JSR.w (RankCandidatePageByPlayType & $FFFF)
  PLP
  RTS

; Clear and populate the candidate buffer at WRAM $7E:F800.
BuildCandidateScratchF800:
  PHP
  REP #$20
  LDA.w #$0000
  STA.l $7EF800
  LDX.w #$F800
  LDY.w #$F801
  LDA.w #$01FF
  MVN $7E,$7E
  LDA.w #$0005
  STA.w $02B2
  STZ.w $02AC
  LDY.w #$0006
  LDX.w #$0000
ReadF800CandidateRankCount:
  LDA.w $1580,y
  STA.w $02BC
  CMP.w #$0003
  BCS CollectPresentSuitsForF800Candidate
  JML.l (AdvanceF800CandidateRank & $FFFF)
CollectPresentSuitsForF800Candidate:
  LDX.w #$0000
  LDA.w $1500,y
  BEQ CheckF800CandidateSecondSuit
  TYA
  LSR
  STA.w $02B4,x
  INX
  INX
CheckF800CandidateSecondSuit:
  LDA.w $1520,y
  BEQ CheckF800CandidateThirdSuit
  TYA
  LSR
  CLC
  ADC.w #$0010
  STA.w $02B4,x
  INX
  INX
CheckF800CandidateThirdSuit:
  LDA.w $1540,y
  BEQ CheckF800CandidateFourthSuit
  TYA
  LSR
  CLC
  ADC.w #$0020
  STA.w $02B4,x
  INX
  INX
CheckF800CandidateFourthSuit:
  LDA.w $1560,y
  BEQ SelectF800CandidateByRankCount
  TYA
  LSR
  CLC
  ADC.w #$0030
  STA.w $02B4,x
  INX
  INX
SelectF800CandidateByRankCount:
  LDA.w $02BC
  CMP.w #$0003
  BEQ StoreThreeSuitF800Candidate
  CMP.w #$0004
  BEQ StoreFourSuitF800Candidate
  JML.l (AdvanceF800CandidateRank & $FFFF)
StoreFourSuitF800Candidate:
  LDX.w $02AC
  LDA.w $02B4
  STA.l $7EF802,x
  LDA.w $02B6
  STA.l $7EF804,x
  LDA.w $02BA
  STA.l $7EF806,x
  LDA.w $02AC
  CLC
  ADC.w #$0010
  STA.w $02AC
  LDX.w $02AC
  LDA.w $02B4
  STA.l $7EF802,x
  LDA.w $02B8
  STA.l $7EF804,x
  LDA.w $02BA
  STA.l $7EF806,x
  LDA.w $02AC
  CLC
  ADC.w #$0010
  STA.w $02AC
  LDX.w $02AC
  LDA.w $02B6
  STA.l $7EF802,x
  LDA.w $02B8
  STA.l $7EF804,x
  LDA.w $02BA
  STA.l $7EF806,x
  LDA.w $02AC
  CLC
  ADC.w #$0010
  STA.w $02AC
StoreThreeSuitF800Candidate:
  LDX.w $02AC
  LDA.w $02B4
  STA.l $7EF802,x
  LDA.w $02B6
  STA.l $7EF804,x
  LDA.w $02B8
  STA.l $7EF806,x
  LDA.w $02AC
  CLC
  ADC.w #$0010
  STA.w $02AC
AdvanceF800CandidateRank:
  INY
  INY
  CPY.w #$001F
  BCS AppendF800CandidateTerminator
  JML.l (ReadF800CandidateRankCount & $FFFF)
AppendF800CandidateTerminator:
  LDX.w $02AC
  LDA.w #$FFFF
  STA.l $7EF80E,x
  JSR.w (RankCandidatePageByPlayType & $FFFF)
  PLP
  RTS

; Clear and populate the candidate buffer at WRAM $7E:FA00.
BuildCandidateScratchFA00:
  PHP
  REP #$20
  LDA.w #$0000
  STA.l $7EFA00
  LDX.w #$FA00
  LDY.w #$FA01
  LDA.w #$01FF
  MVN $7E,$7E
  LDA.w #$0006
  STA.w $02B2
  STZ.w $02AE
  LDY.w #$0006
  LDX.w #$0000
CheckFA00CandidateRankCount:
  LDA.w $1580,y
  CMP.w #$0004
  BEQ SkipFA00CandidateRank
  CMP.w #$0002
  BCS CollectPresentSuitsForFA00Candidate
SkipFA00CandidateRank:
  JML.l (AdvanceFA00CandidateRank & $FFFF)
CollectPresentSuitsForFA00Candidate:
  LDX.w #$0000
  LDA.w $1500,y
  BEQ CheckFA00CandidateSecondSuit
  TYA
  LSR
  STA.w $02B4,x
  INX
  INX
CheckFA00CandidateSecondSuit:
  LDA.w $1520,y
  BEQ CheckFA00CandidateThirdSuit
  TYA
  LSR
  CLC
  ADC.w #$0010
  STA.w $02B4,x
  INX
  INX
CheckFA00CandidateThirdSuit:
  LDA.w $1540,y
  BEQ CheckFA00CandidateFourthSuit
  TYA
  LSR
  CLC
  ADC.w #$0020
  STA.w $02B4,x
  INX
  INX
CheckFA00CandidateFourthSuit:
  LDA.w $1560,y
  BEQ SelectFA00CandidateByRankCount
  TYA
  LSR
  CLC
  ADC.w #$0030
  STA.w $02B4,x
  INX
  INX
SelectFA00CandidateByRankCount:
  LDA.w $1580,y
  CMP.w #$0002
  BEQ StageTwoSuitFA00CardOffsets
  CMP.w #$0003
  BEQ StoreThreeSuitFA00Candidate
  CMP.w #$0004
  BEQ StoreFourSuitFA00Candidate
  JML.l (AdvanceFA00CandidateRank & $FFFF)
StageTwoSuitFA00CardOffsets:
  JML.l (ReadFA00CandidateCardOffsets & $FFFF)
StoreFourSuitFA00Candidate:
  LDX.w $02AE
  LDA.w $02B4
  STA.l $7EFA02,x
  LDA.w $02BA
  STA.l $7EFA04,x
  LDX.w $02AE
  LDA.w $02AE
  CLC
  ADC.w #$0010
  STA.w $02AE
  LDX.w $02AE
  LDA.w $02B6
  STA.l $7EFA02,x
  LDA.w $02BA
  STA.l $7EFA04,x
  LDX.w $02AE
  LDA.w $02AE
  CLC
  ADC.w #$0010
  STA.w $02AE
  LDX.w $02AE
  LDA.w $02B8
  STA.l $7EFA02,x
  LDA.w $02BA
  STA.l $7EFA04,x
  LDX.w $02AE
  LDA.w $02AE
  CLC
  ADC.w #$0010
  STA.w $02AE
StoreThreeSuitFA00Candidate:
  LDX.w $02AE
  LDA.w $02B4
  STA.l $7EFA02,x
  LDA.w $02B8
  STA.l $7EFA04,x
  LDX.w $02AE
  LDA.w $02AE
  CLC
  ADC.w #$0010
  STA.w $02AE
  LDX.w $02AE
  LDA.w $02B6
  STA.l $7EFA02,x
  LDA.w $02B8
  STA.l $7EFA04,x
  LDX.w $02AE
  LDA.w $02AE
  CLC
  ADC.w #$0010
  STA.w $02AE
ReadFA00CandidateCardOffsets:
  LDX.w $02AE
  LDA.w $02B4
  STA.l $7EFA02,x
  LDA.w $02B6
  STA.l $7EFA04,x
  LDX.w $02AE
  LDA.w $02AE
  CLC
  ADC.w #$0010
  STA.w $02AE
AdvanceFA00CandidateRank:
  INY
  INY
  CPY.w #$001F
  BCS AppendFA00CandidateTerminator
  JML.l (CheckFA00CandidateRankCount & $FFFF)
AppendFA00CandidateTerminator:
  LDX.w $02AE
  LDA.w #$FFFF
  STA.l $7EFA0E,x
  JSR.w (RankCandidatePageByPlayType & $FFFF)
  PLP
  RTS

; Clear and populate the candidate buffer at WRAM $7E:FC00.
BuildCandidateScratchFC00:
  PHP
  REP #$20
  LDA.w #$0000
  STA.l $7EFC00
  LDX.w #$FC00
  LDY.w #$FC01
  LDA.w #$01FF
  MVN $7E,$7E
  LDA.w #$0007
  STA.w $02B2
  STZ.w $02B0
  LDY.w #$0000
ReadPlayedCardForFC00Candidate:
  LDA.w $1720,y
  BEQ AdvanceFC00PlayedCardSlot
  LDX.w $02B0
  STA.l $7EFC02,x
  LDA.w $02B0
  CLC
  ADC.w #$0010
  STA.w $02B0
AdvanceFC00PlayedCardSlot:
  INY
  INY
  CPY.w #$001A
  BCC ReadPlayedCardForFC00Candidate
  LDX.w $02B0
  LDA.w #$FFFF
  STA.l $7EFC0E,x
  JSR.w (RankCandidatePageByPlayType & $FFFF)
CheckOddBootChecksumAfterRanking:
  LDX.w BootOddSpanChecksum & $FFFF
  CPX.w #$1BC8
  ; This branch enters another routine's PHP prologue with FC00's saved status still stacked.
  ; Its RTS then reads that byte as part of the return address.
  BNE BuildCandidateScratchF600
  PLP
  RTS

; Clear and populate the candidate buffer at WRAM $7E:F600.
BuildCandidateScratchF600:
  PHP
  REP #$20
  LDA.w #$0000
  STA.l $7EF600
  LDX.w #$F600
  LDY.w #$F601
  LDA.w #$01FF
  MVN $7E,$7E
  LDA.w #$0004
  STA.w $02B2
  STZ.w $02A6
  LDY.w #$0002
CheckNextF600CandidateRun:
  PHY
  JSR.w (TestFiveConsecutiveCardSlots & $FFFF)
  LDA.w $02A0
  BEQ AdvanceF600CandidateRunWindow
  JSR.w (StageCandidateFromCardSlots & $FFFF)
AdvanceF600CandidateRunWindow:
  PLY
  INY
  INY
  CPY.w #$0016
  BCS AppendF600CandidateTerminator
  JML.l (CheckNextF600CandidateRun & $FFFF)
AppendF600CandidateTerminator:
  LDX.w $02A6
  LDA.w #$FFFF
  STA.l $7EF60E,x
  JSR.w (RankCandidatePageByPlayType & $FFFF)
  PLP
  RTS

; Use Y to select the start of the card-slot window for the new record.
StageCandidateFromCardSlots:
  PHP
  PHY
  REP #$20
  STY.w $0252
  STY.w $02B4
  INY
  INY
  STY.w $02B6
  INY
  INY
  STY.w $02B8
  INY
  INY
  STY.w $02BA
  INY
  INY
  STY.w $02BC
  TYA
  CLC
  ADC.w #$0070
  STA.w $02BE
CopyCandidateFirstCardSlot:
  LDY.w $02B4
  LDA.w $1500,y
  BNE CopyCandidateSecondCardSlot
  JML.l (MaskSecondCandidateCardToRank & $FFFF)
CopyCandidateSecondCardSlot:
  LDY.w $02B6
  LDA.w $1500,y
  BNE CopyCandidateThirdCardSlot
  JML.l (MaskThirdCandidateCardToRank & $FFFF)
CopyCandidateThirdCardSlot:
  LDY.w $02B8
  LDA.w $1500,y
  BNE CopyCandidateFourthCardSlot
  JML.l (MaskFourthCandidateCardToRank & $FFFF)
CopyCandidateFourthCardSlot:
  LDY.w $02BA
  LDA.w $1500,y
  BEQ RestoreFifthCandidateCardRank
CopyCandidateFifthCardSlot:
  LDY.w $02BC
  LDA.w $1500,y
  BEQ AdvanceFifthCandidateCardSuit
  LDX.w $02A6
  LDA.w $02B4
  LSR
  STA.l $7EF60A,x
  LDA.w $02B6
  LSR
  STA.l $7EF608,x
  LDA.w $02B8
  LSR
  STA.l $7EF606,x
  LDA.w $02BA
  LSR
  STA.l $7EF604,x
  LDA.w $02BC
  LSR
  STA.l $7EF602,x
  LDA.w $02A6
  CLC
  ADC.w #$0010
  STA.w $02A6
AdvanceFifthCandidateCardSuit:
  LDA.w $02BC
  CLC
  ADC.w #$0020
  STA.w $02BC
  CMP.w $02BE
  BCS RestoreFifthCandidateCardRank
  JML.l (CopyCandidateFifthCardSlot & $FFFF)
RestoreFifthCandidateCardRank:
  LDA.w #$FFE0
  TRB.w $02BC
  LDA.w $02BA
  CLC
  ADC.w #$0020
  STA.w $02BA
  CMP.w $02BE
  BCS MaskFourthCandidateCardToRank
  JML.l (CopyCandidateFourthCardSlot & $FFFF)
MaskFourthCandidateCardToRank:
  LDA.w #$FFE0
  TRB.w $02BA
  TRB.w $02BC
  LDA.w $02B8
  CLC
  ADC.w #$0020
  STA.w $02B8
  CMP.w $02BE
  BCS MaskThirdCandidateCardToRank
  JML.l (CopyCandidateThirdCardSlot & $FFFF)
MaskThirdCandidateCardToRank:
  LDA.w #$FFE0
  TRB.w $02B8
  TRB.w $02BA
  TRB.w $02BC
  LDA.w $02B6
  CLC
  ADC.w #$0020
  STA.w $02B6
  CMP.w $02BE
  BCS MaskSecondCandidateCardToRank
  JML.l (CopyCandidateSecondCardSlot & $FFFF)
MaskSecondCandidateCardToRank:
  LDA.w #$FFE0
  TRB.w $02B6
  TRB.w $02B8
  TRB.w $02BA
  TRB.w $02BC
  LDA.w $02B4
  CLC
  ADC.w #$0020
  STA.w $02B4
  CMP.w $02BE
  BCS RestoreRegistersAfterStagingCandidate
  JML.l (CopyCandidateFirstCardSlot & $FFFF)
RestoreRegistersAfterStagingCandidate:
  PLY
  PLP
  RTS

; Clear and populate the candidate buffer at WRAM $7E:F400.
BuildCandidateScratchF400:
  PHP
  REP #$20
  LDA.w #$0000
  STA.l $7EF400
  LDX.w #$F400
  LDY.w #$F401
  LDA.w #$01FF
  MVN $7E,$7E
  STZ.w $02A4
  JSR.w (BuildCandidateScratchF800 & $FFFF)
  JSR.w (BuildCandidateScratchFA00 & $FFFF)
  LDA.w #$0003
  STA.w $02B2
  STZ.w $02C0
  STZ.w $02C2
ScanF800RecordsForF400Buffer:
  LDX.w $02C0
  LDA.l $7EF80E,x
  CMP.w #$FFFF
  BNE ReadF800CardsForF400Candidate
  JML.l (EndF400CandidateRecords & $FFFF)
ReadF800CardsForF400Candidate:
  LDA.l $7EF802,x
  STA.w $02B4
  LDA.l $7EF804,x
  STA.w $02B6
  LDA.l $7EF806,x
  STA.w $02B8
ScanFA00RecordsForF400Buffer:
  LDX.w $02C2
  LDA.l $7EFA0E,x
  CMP.w #$FFFF
  BEQ AdvanceF800RecordAfterFA00Scan
  LDA.l $7EFA02,x
  STA.w $02BA
  CMP.w $02B4
  BEQ AdvanceFA00RecordForF400Buffer
  CMP.w $02B6
  BEQ AdvanceFA00RecordForF400Buffer
  CMP.w $02B8
  BEQ AdvanceFA00RecordForF400Buffer
  LDA.l $7EFA04,x
  STA.w $02BC
  CMP.w $02B4
  BEQ AdvanceFA00RecordForF400Buffer
  CMP.w $02B6
  BEQ AdvanceFA00RecordForF400Buffer
  CMP.w $02B8
  BEQ AdvanceFA00RecordForF400Buffer
  LDX.w $02A4
  LDA.w $02B4
  STA.l $7EF402,x
  LDA.w $02B6
  STA.l $7EF404,x
  LDA.w $02B8
  STA.l $7EF406,x
  LDA.w $02BA
  STA.l $7EF408,x
  LDA.w $02BC
  STA.l $7EF40A,x
  LDA.w $02A4
  CLC
  ADC.w #$0010
  STA.w $02A4
AdvanceFA00RecordForF400Buffer:
  LDA.w $02C2
  CLC
  ADC.w #$0010
  STA.w $02C2
  JML.l (ScanFA00RecordsForF400Buffer & $FFFF)
AdvanceF800RecordAfterFA00Scan:
  STZ.w $02C2
  LDA.w $02C0
  CLC
  ADC.w #$0010
  STA.w $02C0
  JML.l (ScanF800RecordsForF400Buffer & $FFFF)
EndF400CandidateRecords:
  LDX.w $02A4
  LDA.w #$FFFF
  STA.l $7EF40E,x
  JSR.w (RankCandidatePageByPlayType & $FFFF)
  PLP
  RTS
; Bank-relative pointers indexed by the candidate play type.
PlayRankTablePointers:
  dw PlayRankTable0 & $FFFF, PlayRankTable0 & $FFFF, PlayRankTable3 & $FFFF, PlayRankTable1 & $FFFF
  dw PlayRankTable2 & $FFFF, PlayRankTable4 & $FFFF, PlayRankTable5 & $FFFF, PlayRankTable6 & $FFFF

; Sixty-four words indexed by card ID. The candidate sorter compares the resulting rank weights.
dataStruct PlayRankTable0: CardRankWeightTable, {
  weights_by_card_id = [
    $0000, $0000, $10D3, $0000, $0000, $1033, $0000, $1053,
    $1063, $1073, $1083, $1093, $10A3, $10B3, $10C3, $10D3,
    $0000, $0000, $10D2, $0000, $0000, $1032, $0000, $1052,
    $1062, $1072, $1082, $1092, $10A2, $10B2, $10C2, $10D2,
    $0000, $0000, $10D1, $0000, $0000, $1031, $0000, $1051,
    $1061, $1071, $1081, $1091, $10A1, $10B1, $10C1, $10D1,
    $0000, $0000, $10D0, $0000, $0000, $1030, $0000, $1050,
    $1060, $1070, $1080, $1090, $10A0, $10B0, $10C0, $10D0,
  ]
}

; Sixty-four words indexed by card ID. The candidate sorter compares the resulting rank weights.
dataStruct PlayRankTable1: CardRankWeightTable, {
  weights_by_card_id = [
    $0000, $06A3, $06A7, $0623, $0627, $0633, $0637, $0643,
    $0647, $0653, $0657, $0663, $0673, $0683, $06A3, $06A7,
    $0000, $06A2, $06A6, $0622, $0626, $0632, $0636, $0642,
    $0646, $0652, $0656, $0662, $0672, $0682, $06A2, $06A6,
    $0000, $06A1, $06A5, $0621, $0625, $0631, $0635, $0641,
    $0645, $0651, $0655, $0661, $0671, $0681, $06A1, $06A5,
    $0000, $06A0, $06A4, $0620, $0624, $0630, $0634, $0640,
    $0644, $0650, $0654, $0660, $0670, $0680, $06A0, $06A4,
  ]
}

; Sixty-four words indexed by card ID. The candidate sorter compares the resulting rank weights.
dataStruct PlayRankTable2: CardRankWeightTable, {
  weights_by_card_id = [
    $0000, $0000, $0687, $0000, $0000, $05B3, $0000, $05C3,
    $05D3, $05E3, $05F3, $0603, $0613, $0623, $0633, $0643,
    $0000, $0000, $0686, $0000, $0000, $05B2, $0000, $05C2,
    $05D2, $05E2, $05F2, $0602, $0612, $0622, $0632, $0642,
    $0000, $0000, $0685, $0000, $0000, $05B1, $0000, $05C1,
    $05D1, $05E1, $05F1, $0601, $0611, $0621, $0631, $0641,
    $0000, $0000, $0684, $0000, $0000, $05B0, $0000, $05C0,
    $05D0, $05E0, $05F0, $0600, $0610, $0620, $0630, $0640,
  ]
}

; Sixty-four words indexed by card ID. The candidate sorter compares the resulting rank weights.
dataStruct PlayRankTable3: CardRankWeightTable, {
  weights_by_card_id = [
    $0000, $092F, $0933, $0903, $0907, $090B, $090F, $0913,
    $0917, $091B, $091F, $0923, $0927, $092B, $092F, $0933,
    $0000, $092E, $0932, $0902, $0906, $090A, $090E, $0912,
    $0916, $091A, $091E, $0922, $0926, $092A, $092E, $0932,
    $0000, $092D, $0931, $0901, $0905, $0909, $090D, $0911,
    $0915, $0919, $091D, $0921, $0925, $0929, $092D, $0931,
    $0000, $092C, $0930, $0900, $0904, $0908, $090C, $0910,
    $0914, $0918, $091C, $0920, $0924, $0928, $092C, $0930,
  ]
}

; Sixty-four words indexed by card ID. The candidate sorter compares the resulting rank weights.
dataStruct PlayRankTable4: CardRankWeightTable, {
  weights_by_card_id = [
    $0000, $0453, $0523, $0363, $0373, $037B, $0383, $038B,
    $0393, $039B, $03A3, $03B3, $03C3, $03D3, $0453, $0523,
    $0000, $0452, $0522, $0362, $0372, $037A, $0382, $038A,
    $0392, $039A, $03A2, $03B2, $03C2, $03D2, $0452, $0522,
    $0000, $0451, $0521, $0361, $0371, $0379, $0381, $0389,
    $0391, $0399, $03A1, $03B1, $03C1, $03D1, $0451, $0521,
    $0000, $0450, $0520, $0360, $0370, $0378, $0380, $0388,
    $0390, $0398, $03A0, $03B0, $03C0, $03D0, $0450, $0520,
  ]
}

; Sixty-four words indexed by card ID. The candidate sorter compares the resulting rank weights.
dataStruct PlayRankTable5: CardRankWeightTable, {
  weights_by_card_id = [
    $0000, $02C3, $0303, $0213, $0217, $0223, $0227, $0233,
    $0237, $0243, $0253, $0263, $0273, $0293, $02C3, $0303,
    $0000, $02C2, $0302, $0212, $0216, $0222, $0226, $0232,
    $0236, $0242, $0252, $0262, $0272, $0292, $02C2, $0302,
    $0000, $02C1, $0301, $0211, $0215, $0221, $0225, $0231,
    $0235, $0241, $0251, $0261, $0271, $0291, $02C1, $0301,
    $0000, $02C0, $0300, $0210, $0214, $0220, $0224, $0230,
    $0234, $0240, $0250, $0260, $0270, $0290, $02C0, $0300,
  ]
}

; Sixty-four words indexed by card ID. The candidate sorter compares the resulting rank weights.
dataStruct PlayRankTable6: CardRankWeightTable, {
  weights_by_card_id = [
    $0000, $0183, $0263, $0013, $0033, $0053, $0073, $0093,
    $00B3, $00D3, $00F3, $0113, $0123, $0133, $0163, $0263,
    $0000, $0182, $0262, $0012, $0032, $0052, $0072, $0092,
    $00B2, $00D2, $00F2, $0112, $0122, $0132, $0162, $0262,
    $0000, $0181, $0261, $0011, $0031, $0051, $0071, $0091,
    $00B1, $00D1, $00F1, $0111, $0121, $0131, $0161, $0261,
    $0000, $0180, $0260, $0010, $0030, $0050, $0070, $0090,
    $00B0, $00D0, $00F0, $0110, $0120, $0130, $0160, $0260,
  ]
}

; Copy preset words to both WRAM tables. The $FFFF terminator stays in ROM.
LoadPresetHandCards:
  PHP
  REP #$20
  LDY.w #$0000
ReadNextPresetHandWord:
  LDA.w PresetHandCardWords & $FFFF,y
  CMP.w #$FFFF
  BEQ ReturnFromPresetHandLoad
  STA.w StagedSpriteLayoutIds & $FFFF,y
  STA.w RenderSpriteLayoutIds & $FFFF,y
  INY
  INY
  CPY.w #$0100
  BCC ReadNextPresetHandWord
  LDY.w #$0000
CopyPresetLayoutToSeatHand:
  LDA.w $1402,y
  STA.w SeatHandRecords & $FFFF,y
  STA.w $1720,y
  INY
  INY
  CPY.w #$001A
  BCC CopyPresetLayoutToSeatHand
ReturnFromPresetHandLoad:
  PLP
  RTS

; Fourteen card IDs followed by the $FFFF terminator used by LoadPresetHandCards.
dataStruct PresetHandCardWords: PresetHand, {
  card_ids = [
    $000E, $0039, $0029, $0009, $0036, $0006, $0027, $0017, $003A, $000A, $0033, $0034, $0028, $003B,
  ]
}

; Walk the terminated candidate records and update the comparison word in each.
UpdateCandidateRankWords:
  PHP
  REP #$20
  STZ.w $02C4
ReadCandidateRankRecordTerminator:
  LDX.w $02C4
  LDA.l $7EF00E,x
  CMP.w #$FFFF
  BNE AdvanceCandidateRankRecord
  LDA.w $02C4
  AND.w #$0E00
  CLC
  ADC.w #$0200
  STA.w $02C4
  CMP.w #$0E00
  BCS CheckExtendedRankAdjustmentRule
  JML.l (ReadCandidateRankRecordTerminator & $FFFF)
AdvanceCandidateRankRecord:
  INC.w $02C4
  INC.w $02C4
  LDX.w $02C4
  LDA.w $02C4
  AND.w #$000F
  CMP.w #$000C
  BCS ResumeNextAlignedCandidateRecord
  LDA.l $7EF000,x
  AND.w #$000F
  CMP.w #$000F
  BEQ RemapCandidateRankToTwo
  CMP.w #$000E
  BEQ RemapCandidateRankToAce
  JML.l (AdvanceCandidateRankRecord & $FFFF)
RemapCandidateRankToTwo:
  LDA.l $7EF000,x
  AND.w #$0FF0
  CLC
  ADC.w #$0002
  STA.l $7EF000,x
  JML.l (AdvanceCandidateRankRecord & $FFFF)
RemapCandidateRankToAce:
  LDA.l $7EF000,x
  AND.w #$0FF0
  CLC
  ADC.w #$0001
  STA.l $7EF000,x
  JML.l (AdvanceCandidateRankRecord & $FFFF)
ResumeNextAlignedCandidateRecord:
  LDA.w $02C4
  AND.w #$FFF0
  CLC
  ADC.w #$0010
  STA.w $02C4
  JML.l (ReadCandidateRankRecordTerminator & $FFFF)
CheckExtendedRankAdjustmentRule:
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0020
  BNE BeginExtendedRankAdjustmentPage
  LDX.w #$0800
  LDA.w #$0000
  STA.l $7EF000,x
  STA.l $7EF002,x
  STA.l $7EF004,x
  STA.l $7EF006,x
  STA.l $7EF008,x
  STA.l $7EF00A,x
  STA.l $7EF00C,x
  LDA.w #$FFFF
  STA.l $7EF00E,x
BeginExtendedRankAdjustmentPage:
  LDX.w #$0600
ReadExtendedRankRecordTerminator:
  LDA.l $7EF00E,x
  CMP.w #$FFFF
  BEQ ReturnFromRankAdjustment
  LDA.l $7EF000,x
  BEQ AdvanceExtendedRankRecord
  LDA.l $7EF002,x
  AND.w #$0030
  STA.w $0250
  LDA.l $7EF004,x
  AND.w #$0030
  STA.w $0250
  BNE AdvanceExtendedRankRecord
  LDA.l $7EF006,x
  BEQ AdvanceExtendedRankRecord
  AND.w #$0030
  STA.w $0250
  BNE AdvanceExtendedRankRecord
  LDA.l $7EF008,x
  BEQ AdvanceExtendedRankRecord
  AND.w #$0030
  STA.w $0250
  BNE AdvanceExtendedRankRecord
  LDA.l $7EF00A,x
  BEQ AdvanceExtendedRankRecord
  AND.w #$0030
  STA.w $0250
  BNE AdvanceExtendedRankRecord
  LDA.w #$0000
  STA.l $7EF000,x
  STA.l $7EF002,x
  STA.l $7EF004,x
  STA.l $7EF006,x
  STA.l $7EF008,x
  STA.l $7EF00A,x
  STA.l $7EF00C,x
  STA.l $7EF00E,x
AdvanceExtendedRankRecord:
  TXA
  CLC
  ADC.w #$0010
  TAX
  CPX.w #$0800
  BCC ReadExtendedRankRecordTerminator
ReturnFromRankAdjustment:
  PLP
  RTS

; Enter 65816 native mode, initialize stack and WRAM, then run the boot and game sequence.
ResetEntry:
  SEI
  CLD
  CLC
  XCE
  REP #$10
  REP #$20
  LDA.w #$0000
  STA.w StagedHdmaEnableMask & $FFFF
  STA.w Bg1ScrollHdmaPhase & $FFFF
  STA.w $0262
  LDA.w #$01FF
  TCS
  STZ.w NMITIMEN
  STZ.w $0646
  STZ.w $0648
  STZ.w MDMAEN
  LDA.w #$0080
  STA.w INIDISP
  LDA.w #$0000
  TCD
  PHB
  LDA.w #$0000
  STA.l $000200
  LDX.w #$0201
  LDY.w #$0202
  LDA.w #$1DFF
  MVN $00,$00
  LDA.w #$0000
  STA.l $7E2000
  LDX.w #$2000
  LDY.w #$2001
  LDA.w #$DFFF
  MVN $7E,$7E
  LDA.w #$0000
  STA.l $7F0000
  LDX.w #$0000
  LDY.w #$0001
  LDA.w #$FFFF
  MVN $7F,$7F
  PLB
  LDA.w #$0000
  TCD
  SEP #$20
  LDA.b #$00
  PHA
  PLB
  LDX.w #$0011
  STX.w $0630
  JSR.w (InitializeBootAudio & $FFFF)
  LDA.b #$81
  STA.w NMITIMEN
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (InitializeBootPpu & $FFFF)
  LDA.b #$81
  STA.w NMITIMEN
; Both cold boot and the game-over return use this block move before the intro.
RunBootRomBlockMove:
  REP #$20
  LDX.w #Bank00OpeningWords & $FFFF
  LDY.w #$B000
  LDA.w #$1FFF
  ; The ROM window ignores the writes. Writable cartridge storage would replace this opcode
  ; with $1E on byte $00AB, before the move could reach the portrait code.
  MVN $00,$00
  LDX.w #$0001
  STX.w $032C
  LDX.w #$0002
  STX.w $032E
  LDX.w #$0003
  STX.w $0330
  LDX.w #$0010
  STX.w $0318
  JSR.w (RunBootIntro & $FFFF)
  JSR.w (ReservedNoOpEntry & $FFFF)
  JSR.w (RunTitleScreen & $FFFF)
  JSR.w (CheckOptionalPpuSetup & $FFFF)
BeginRulesAndOpponentSelection:
  JSR.w (RunRulesMenu & $FFFF)
  JSR.w (RunOpponentSelection & $FFFF)
WaitBeforeBeginningHand:
  REP #$20
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (InitializeCardTable & $FFFF)
  JSR.w (WaitForInterrupt & $FFFF)

; After the table setup returns, store 3 in $0270 and set $7E:FEF0 before the first-hand helpers.
BeginFirstHand:
  LDA.w #$0003
  STA.w $0270
  LDA.w #$0001
  STA.l $7EFEF0
  JSR.w (StagePlayerCardSpritePositions & $FFFF)
  JSR.w (WaitForEightInterrupts & $FFFF)
  JSR.w (StagePlayerCardSpritePositions & $FFFF)
  JSR.w (WaitForSevenInterrupts & $FFFF)
  JSR.w (StagePlayerCardSpritePositions & $FFFF)
  JSR.w (WaitForSixInterrupts & $FFFF)
  JSR.w (StagePlayerCardSpritePositions & $FFFF)
  JSR.w (WaitForSixInterrupts & $FFFF)
  JSR.w (RebuildPlayerCardSprites & $FFFF)
  JSR.w (ClearSpriteStagingForGameplay & $FFFF)
  LDA.w #$0000
  STA.w StagedSpriteLayoutIds & $FFFF
  JSR.w (DecreasePlayerCardSpacing & $FFFF)
  JSR.w (IncreasePlayerCardSpacing & $FFFF)
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  JSR.w (DecreasePlayerCardSpacing & $FFFF)
  JSR.w (ClearPlayAndStageHandSlots & $FFFF)
  JSR.w (AdvanceCardTableDisplayPhase & $FFFF)
  JSR.w (IncreasePlayerCardSpacing & $FFFF)
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  LDA.w #$0000
  STA.w $0298
  JSR.w (DecreasePlayerCardSpacing & $FFFF)
  JSR.w (IncreasePlayerCardSpacing & $FFFF)
  LDA.w PlayerScoresBcd & $FFFF
  CMP.w #$0010
  BCS OpenMagicPromptAfterSetup
  JML.l (RefreshHandAfterMagic & $FFFF)
OpenMagicPromptAfterSetup:
  LDA.w #$0001
  STA.w $0300
  LDX.w #$0101
  PHX
  PLB
  PLB
  LDY.w #$0000
  LDA.w #$0000
  LDX.w MagicPromptMapPointers & $FFFF,y
  STX.b $08
  LDX.w ((MagicPromptMapPointers + $2) & $FFFF),y
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDY.w #$0000
  LDA.w #$0000
  STA.w $0352
PollMagicPromptInput:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  LDA.w Joypad1PressEdges & $FFFF
  BIT.w #$0200
  BNE ChooseMagicYes
  BIT.w #$0100
  BNE SelectDefaultMagicPromptChoice
  JML.l (ReadMagicChoiceConfirmation & $FFFF)

; Select Yes for the magic prompt before confirmation.
ChooseMagicYes:
  LDA.w #$0001
  STA.w $0352
  JML.l (LoadMagicPromptPacketBank & $FFFF)
SelectDefaultMagicPromptChoice:
  LDA.w #$0000
  STA.w $0352
LoadMagicPromptPacketBank:
  LDX.w #$0101
  PHX
  PLB
  PLB
  LDY.w #$0000
  LDA.w $0352
  AND.w #$0001
  BEQ LoadMagicPromptForSelectedChoice
  LDY.w #$0004
LoadMagicPromptForSelectedChoice:
  LDX.w MagicPromptMapPointers & $FFFF,y
  STX.b $08
  LDX.w ((MagicPromptMapPointers + $2) & $FFFF),y
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
ReadMagicChoiceConfirmation:
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$0080
  BNE PollMagicPromptInput
  LDX.w #$0101
  PHX
  PLB
  PLB
  LDY.w #$0008
  LDX.w MagicPromptMapPointers & $FFFF,y
  STX.b $08
  LDX.w ((MagicPromptMapPointers + $2) & $FFFF),y
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w #$0000
  PHX
  PLB
  PLB
  LDA.w #$0000
  STA.w $0300
  LDA.w $0352
  AND.w #$0001
  BNE EnterMagicMenuAfterConfirm
  JML.l (RefreshHandAfterMagic & $FFFF)
EnterMagicMenuAfterConfirm:
  JSR.w (RunMagicMenu & $FFFF)
  LDA.w #$0014
  STA.w StagedSpriteXPositions & $FFFF
  LDA.w #$00D0
  STA.w StagedSpriteYPositions & $FFFF
  LDA.w #$001A
  STA.w $0274
  JSR.w (StageTableHandsAndPortraits & $FFFF)
  LDX.w #$0001
  STX.w $027A
  LDA.w MagicMenuChoice & $FFFF
  BEQ DispatchMagicExchangeSlot
  CMP.w #$0001
  BEQ DispatchSingleCardExchange
  CMP.w #$0002
  BEQ DispatchMultipleCardExchange
  CMP.w #$0003
  BEQ DispatchMagicHandSwap
  CMP.w #$0004
  BEQ DispatchMagicHandPreview
  JML.l (RefreshHandAfterMagic & $FFFF)
DispatchMagicExchangeSlot:
  JML.l (PollMagicExchangeSlot & $FFFF)
DispatchSingleCardExchange:
  JML.l (PollSingleCardExchangeSelection & $FFFF)
DispatchMultipleCardExchange:
  JML.l (PollMagicCardExchangeConfirmation & $FFFF)
DispatchMagicHandSwap:
  JML.l (PollMagicHandSwapConfirmation & $FFFF)
DispatchMagicHandPreview:
  JML.l (PollMagicPreviewClose & $FFFF)
; Initial slot flags copied to $0800 before exchanging selected cards.
MagicExchangeSlotFlags:
  dw $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  dw $0000, $0000, $0000, $0000, $0000, $0000, $0000, $0000
  dw $0001, $0001, $0001, $0001, $0001, $0001, $0001, $0001
  dw $0001, $0001, $0001, $0001, $0001, $0000, $0000, $0000
  dw $0001, $0001, $0001, $0001, $0001, $0001, $0001, $0001
  dw $0001, $0001, $0001, $0001, $0001, $0000, $0000, $0000
  dw $0001, $0001, $0001, $0001, $0001, $0001, $0001, $0001
  dw $0001, $0001, $0001, $0001, $0001, $0000, $0000, $0000
PollMagicExchangeSlot:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (HandleCardCursorInput & $FFFF)
  JSR.w (ToggleCardSelection & $FFFF)
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$1000
  BNE PollMagicExchangeSlot

; Collect selected word offsets after Start. Proceed only when exactly one card is selected.
ReadSingleCardExchangeSelection:
  LDY.w #$0000
  LDX.w #$0000
ReadNextSingleExchangeSelection:
  LDA.w $1302,x
  AND.w #$8000
  BEQ AdvanceSingleExchangeSelectionSlot
  TXA
  STA.w $1720,y
  INY
  INY
AdvanceSingleExchangeSelectionSlot:
  INX
  INX
  CPX.w #$001C
  BCC ReadNextSingleExchangeSelection
  TYA
  STA.w $0250
  CMP.w #$0002
  BNE PollMagicExchangeSlot
  JML.l ((ExchangeSelectedMagicCards & $FFFF) | $000000)
PollSingleCardExchangeSelection:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (HandleCardCursorInput & $FFFF)
  JSR.w (ToggleCardSelection & $FFFF)
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$1000
  BNE PollSingleCardExchangeSelection

; Collect selected word offsets after Start. An empty selection returns to the card cursor.
ReadMultipleCardExchangeSelections:
  LDY.w #$0000
  LDX.w #$0000
ReadNextMultipleExchangeSelection:
  LDA.w $1302,x
  AND.w #$8000
  BEQ AdvanceMultipleExchangeSelectionSlot
  TXA
  STA.w $1720,y
  INY
  INY
AdvanceMultipleExchangeSelectionSlot:
  INX
  INX
  CPX.w #$001C
  BCC ReadNextMultipleExchangeSelection
  TYA
  STA.w $0250
  BEQ PollSingleCardExchangeSelection

; Swap each selected card with an eligible card slot, using the frame counter to pick slots and
; marking each used slot.
ExchangeSelectedMagicCards:
  LDX.w #$0000
CopyNextMagicExchangeSlotFlag:
  LDA.l MagicExchangeSlotFlags & $FFFF,x
  STA.w $0800,x
  INX
  INX
  CPX.w #$0080
  BCC CopyNextMagicExchangeSlotFlag
  LDA.w #$0000
  STA.w $0254
  LDA.w NmiFrameCounter & $FFFF
  STA.w $0256
AdvanceMagicExchangeSlotCandidate:
  LDA.w $0256
  CLC
  ADC.w #$0003
  STA.w $0256
  AND.w #$003F
  ASL
  TAX
  LDA.w $0800,x
  BEQ AdvanceMagicExchangeSlotCandidate
  LDA.w #$0000
  STA.w $0800,x
  LDA.w SeatHandRecords & $FFFF,x
  STA.w $0252
  LDY.w $0254
  LDA.w $1720,y
  TAY
  LDA.w SeatHandRecords & $FFFF,y
  STA.w SeatHandRecords & $FFFF,x
  LDA.w $0252
  STA.w SeatHandRecords & $FFFF,y
  STA.w $1402,y
  INC.w $0254
  INC.w $0254
  LDA.w $0254
  CMP.w $0250
  BCC AdvanceMagicExchangeSlotCandidate
  LDA.w #$0000
  STA.w $0298
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  JSR.w (BuildSelectedCardStripMap & $FFFF)
  LDA.w #$0010
  STA.w Joypad1PressEdges & $FFFF
  JSR.w (HandleCardSortButton & $FFFF)
  JML.l (RefreshHandAfterMagic & $FFFF)
PollMagicCardExchangeConfirmation:
  WAI
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSL.l ((MoveMagicHandSeatSelection & $FFFF) | $030000)
  JSL.l ((PositionAlternateSeatMarker & $FFFF) | $030000)
  JSL.l ((DisplayMagicHandBacks & $FFFF) | $030000)
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$1000
  BNE PollMagicCardExchangeConfirmation

; Swap all thirteen cards with the current selection and restore the playfield.
ConfirmMagicHandSwap:
  JSL.l ((SwapPlayerHandWithSelectedSeat & $FFFF) | $030000)
  LDA.w #$0000
  STA.w $0298
  JSR.w (DecreasePlayerCardSpacing & $FFFF)
  JSR.w (IncreasePlayerCardSpacing & $FFFF)
  JML.l (RefreshHandAfterMagic & $FFFF)
PollMagicHandSwapConfirmation:
  WAI
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSL.l ((MoveMagicHandSeatSelection & $FFFF) | $030000)
  JSL.l ((PositionAlternateSeatMarker & $FFFF) | $030000)
  JSL.l ((StageSelectedSeatHandLayouts & $FFFF) | $030000)
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$1000
  BNE PollMagicHandSwapConfirmation

; Select seat zero and restore the player’s hand display after previewing other hands.
CloseMagicHandPreview:
  LDA.w #$0000
  STA.w ActiveSeatIndex & $FFFF
  JSL.l ((DisplayMagicHandBacks & $FFFF) | $030000)
  LDA.w #$0000
  STA.w $0298
  JSR.w (DecreasePlayerCardSpacing & $FFFF)
  JSR.w (IncreasePlayerCardSpacing & $FFFF)
  JML.l (RefreshHandAfterMagic & $FFFF)
PollMagicPreviewClose:
  WAI
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSL.l ((MoveMagicHandSeatSelection & $FFFF) | $030000)
  JSL.l ((PositionAlternateSeatMarker & $FFFF) | $030000)
  JSL.l ((StageSelectedSeatHandLayouts & $FFFF) | $030000)
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$1000
  BNE PollMagicPreviewClose

; Take the selected seat’s hand and restore the playfield. Selecting seat zero preserves the
; player’s cards.
ConfirmMagicHandChoice:
  JSL.l ((SwapPlayerHandWithSelectedSeat & $FFFF) | $030000)
  LDA.w #$0000
  STA.w $0298
  JSR.w (DecreasePlayerCardSpacing & $FFFF)
  JSR.w (IncreasePlayerCardSpacing & $FFFF)
  JML.l (RefreshHandAfterMagic & $FFFF)
RefreshHandAfterMagic:
  JSR.w (RefreshRemainingHandCountsAndSprites & $FFFF)
  LDA.w #$001A
  STA.w $0274
  STZ.w CardMapPositionOffset & $FFFF
  STZ.w $0272
  LDA.w #$003E
  STA.w $141C
  LDA.w #$0040
  STA.w $121C
  LDA.w #$0040
  STA.w $131C
  STA.w $027A
  LDA.w #$000E
  STA.w StagedSpriteLayoutIds & $FFFF
  LDA.w #$0014
  STA.w StagedSpriteXPositions & $FFFF
  LDA.w #$00D0
  STA.w StagedSpriteYPositions & $FFFF
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0002
  BEQ ClearRetainedOpeningSeatState

; Use the retained leading seat when the opening rule skips the lowest-three search.
UseRetainedOpeningSeat:
  LDY.w $02D4
  JML.l (CompareRetainedOpeningSeat & $FFFF)
ClearRetainedOpeningSeatState:
  LDA.w #$0000
  STA.w $02D4
  STA.w $02D6
  LDA.w #$0001
  STA.w $02C8
  LDX.w #$0000
ResumeOpeningCardSeatScan:
  LDY.w #$0000
  LDA.w SeatHandRecords & $FFFF,x
  CMP.w #$0033
  BEQ CompareRetainedOpeningSeat
  INY
  LDA.w $17A0,x
  CMP.w #$0033
  BEQ CompareRetainedOpeningSeat
  INY
  LDA.w $17C0,x
  CMP.w #$0033
  BEQ CompareRetainedOpeningSeat
  INY
  LDA.w $17E0,x
  CMP.w #$0033
  BEQ CompareRetainedOpeningSeat
  INX
  INX
  CPX.w #$001A
  BCC ResumeOpeningCardSeatScan
HoldRetainedSeatLoop:
  JML.l (HoldRetainedSeatLoop & $FFFF)
CompareRetainedOpeningSeat:
  CPY.w #$0001
  BEQ RunFirstOpponentOpeningTurn
  CPY.w #$0002
  BEQ RunSecondOpponentOpeningTurn
  CPY.w #$0003
  BEQ RunThirdOpponentOpeningTurn
  JML.l (SelectPlayerSeatForTurn & $FFFF)
RunFirstOpponentOpeningTurn:
  LDA.w #$0001
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
  JSR.w (RunOpponentTurn & $FFFF)
  JSR.w (FadeWithParameter0015 & $FFFF)
  LDA.w #$0002
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
  LDA.w #$0001
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (ResetCandidateStateAfterTurn & $FFFF)
  JSR.w (FadeWithParameter0015 & $FFFF)

; Stage seat three, animate seat two, then restore the player seat and resume the loop.
StageSeatSequenceFromThree:
  LDA.w #$0003
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
  LDA.w #$0002
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (ResetCandidateStateAfterTurn & $FFFF)
  LDA.w #$0000
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
  JML.l (ProcessPlayerTurnSelection & $FFFF)
RunSecondOpponentOpeningTurn:
  LDA.w #$0002
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
  JSR.w (RunOpponentTurn & $FFFF)
  JSR.w (FadeWithParameter0015 & $FFFF)
  LDA.w #$0003
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
  LDA.w #$0002
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (ResetCandidateStateAfterTurn & $FFFF)
  LDA.w #$0000
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
  JML.l (ProcessPlayerTurnSelection & $FFFF)
RunThirdOpponentOpeningTurn:
  LDA.w #$0003
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)

; Dispatch the button-driven marker update for seat three before restoring the player seat.
UpdateThirdSeatMarker:
  LDA.w #$0003
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (RunOpponentTurn & $FFFF)
  LDA.w #$0000
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
  JML.l (ProcessPlayerTurnSelection & $FFFF)
SelectPlayerSeatForTurn:
  LDA.w #$0000
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
ProcessPlayerTurnSelection:
  JSR.w (ResolvePlayerPlaySelection & $FFFF)
PollNextPlayerTurnInput:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (HandleCardCursorInput & $FFFF)
  JSR.w (ToggleCardSelection & $FFFF)
  JSR.w (HandlePlayOrPass & $FFFF)
  JSR.w (HandleCardSortButton & $FFFF)
  JSR.w (PauseCardTableOnStart & $FFFF)
  JSL.l ((ScheduleIdlePortraitAnimations & $FFFF) | $030000)
  JSR.w (CheckOptionalPpuSetup & $FFFF)
  LDA.w $02DC
  BNE StageHandResultPortraitSchedule
  JML.l (PollNextPlayerTurnInput & $FFFF)
StageHandResultPortraitSchedule:
  REP #$20
  LDA.w #$0040
  STA.w PortraitScheduleOffsetsBySeat & $FFFF
  STA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
  STA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
  STA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
  LDX.w #$0001
  STX.w $027E
  LDA.w $02D4
  ASL
  TAX
  LDA.w #$0020
  STA.w PortraitScheduleOffsetsBySeat & $FFFF,x
  LDX.w #$0000
  STX.w StagedSpriteLayoutIds & $FFFF
  JSR.w (RunVictoryMatchingBoards & $FFFF)
  JSR.w (RunHandVictoryBonus & $FFFF)
  LDX.w #$0000
  STX.w $027E

; Check whether an opponent or the player has exhausted their score.
CheckScoresAfterHand:
  LDA.w (PlayerScoresBcd + $02) & $FFFF
  BEQ StartFreshMatchAfterElimination
  LDA.w (PlayerScoresBcd + $04) & $FFFF
  BEQ StartFreshMatchAfterElimination

; Restart at the rules menu when the third opponent’s score reaches zero.
CheckThirdOpponentElimination:
  LDA.w (PlayerScoresBcd + $06) & $FFFF
  BEQ StartFreshMatchAfterElimination
  LDA.w PlayerScoresBcd & $FFFF
  BNE CheckBonusClearForMatchRestart
  LDX.w #$0000
  STX.w PortraitAnimationEnabled & $FFFF
  JSR.w (InitializeMatchingBoardDisplay & $FFFF)
  JML.l (RunBootRomBlockMove & $FFFF)

; A cleared matching board sends the game to the rules menu even when all scores remain positive.
CheckBonusClearForMatchRestart:
  LDA.w BonusBoardCleared & $FFFF
  BEQ BeginNextHandWithoutMatchReset
StartFreshMatchAfterElimination:
  JML.l (BeginRulesAndOpponentSelection & $FFFF)
BeginNextHandWithoutMatchReset:
  JML.l (WaitBeforeBeginningHand & $FFFF)

; Use the post-hand result to dispatch the matching bonus sequence.
RunVictoryMatchingBoards:
  PHP
  REP #$20
  JSR.w (RefreshRemainingHandCountsAndSprites & $FFFF)
  LDA.w $1770
  BEQ ClearVictoryBoardSpriteLayouts
  JML.l (ReturnFromVictoryBoardDispatch & $FFFF)
ClearVictoryBoardSpriteLayouts:
  LDA.w #$0000
  STA.w RenderSpriteLayoutIds & $FFFF
  STA.w $1C1C
  STA.w $1C1E
  STA.w $1C20
  STA.w $1C22
  STA.w $1C24
  STA.w $1C26
  STA.w $1C28
  STA.w $1C2A
  STA.w $1C2C
  STA.w $1C2E
  LDA.w $1772
  ASL
  ASL
  ASL
  TAX
  LDA.l VictoryBonusSeatMarkers & $FFFF,x
  STA.w $1A1E
  LDA.l $00B662,x
  STA.w $1B1E
  LDA.l $00B664,x
  STA.w $1C1E
  JSR.w (FadeWithParameter0040 & $FFFF)
  JSR.w (WaitForFiveInterrupts & $FFFF)
  JML.l (SetVictoryTransferDataBank & $FFFF)
; Four seat marker rows store X, Y, tile and one reserved word.
dataStruct VictoryBonusSeatMarkers: SeatMarkerTable, {
  seats = [
    { x_pixels = $00B9, y_pixels = $0038, tile_word = $003F, reserved = $0000 },
    { x_pixels = $0000, y_pixels = $0038, tile_word = $003F, reserved = $0000 },
    { x_pixels = $0040, y_pixels = $0038, tile_word = $003F, reserved = $0000 },
    { x_pixels = $0080, y_pixels = $0038, tile_word = $003F, reserved = $0000 },
  ]
}
SetVictoryTransferDataBank:
  LDA.w #$0101
  PHA
  PLB
  PLB
  LDY.w #$0000
CopyNextVictoryScorePanelWord:
  LDA.w ScorePanelMap & $FFFF,y
  STA.w $0800,y
  INY
  INY
  CPY.w #$0200
  BCC CopyNextVictoryScorePanelWord
  LDA.w #$0000
  PHA
  PLB
  PLB
  SEP #$20
  WAI
  LDX.w #$6160
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$BC10
  STX.w A1T0L
  LDA.b #$01
  STA.w A1B0
  LDX.w #$0200
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  WAI

; The opening word table also holds the start of this DMA setup.
BeginVictoryBackdropMapUpload:
  LDX.w #$7160
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0800
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0200
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  REP #$20
  JSL.l ((BuildScoreTilesForAllSeats & $FFFF) | $030000)
  LDA.w #$0001
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
  JSR.w (DispatchActiveSeatMarkers & $FFFF)
  JSR.w (UpdateScoreTilesForActiveSeat & $FFFF)
  JSR.w (FadeWithParameter0080 & $FFFF)
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDA.w #$0002
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
  JSR.w (DispatchActiveSeatMarkers & $FFFF)
  JSR.w (UpdateScoreTilesForActiveSeat & $FFFF)
  JSR.w (FadeWithParameter0080 & $FFFF)
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDA.w #$0003
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
  JSR.w (DispatchActiveSeatMarkers & $FFFF)
  JSR.w (UpdateScoreTilesForActiveSeat & $FFFF)
  JSR.w (FadeWithParameter0080 & $FFFF)
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDA.w #$0000
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (PositionActiveSeatMarker & $FFFF)
  JSR.w (DispatchActiveSeatMarkers & $FFFF)
  JSR.w (UpdateScoreTilesForActiveSeat & $FFFF)
  JSR.w (FadeWithParameter0080 & $FFFF)
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDA.w $0418
  PHA
  LDA.w $041A
  PHA
  LDA.w $041C
  PHA
  LDA.w $041E
  PHA
  LDA.w #$0000
  STA.w $1C1C
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  LDA.w $1772
  BEQ AdvanceTableVariantAfterScoreTransfer
SelectFirstScoreTransferSeat:
  LDA.w $1772
  ASL
  TAY
  LDX.w #$0000
  SED
  LDA.w PlayerScoresBcd & $FFFF,x
  BEQ FinishFirstScoreTransferPass
  LDA.w $0418,x
  BEQ FinishFirstScoreTransferPass
  SEC
  SBC.w #$0001
  STA.w $0418,x
  LDA.w PlayerScoresBcd & $FFFF,x
  SEC
  SBC.w #$0001
  STA.w PlayerScoresBcd & $FFFF,x
  LDA.w PlayerScoresBcd & $FFFF,y
  CLC
  ADC.w #$0001
  STA.w PlayerScoresBcd & $FFFF,y
  CLD
  JSR.w (UpdateScoreTilesForSeat & $FFFF)
  LDX.w #$0013
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  LDX.w #$0000
  LDA.w PlayerScoresBcd & $FFFF,x
  BEQ FinishFirstScoreTransferPass
  JSR.w (WaitForThreeInterrupts & $FFFF)
  JML.l (SelectFirstScoreTransferSeat & $FFFF)
FinishFirstScoreTransferPass:
  JML.l (RestoreStatusAfterScoreTransfer & $FFFF)
AdvanceTableVariantAfterScoreTransfer:
  LDA.w $021A
  CLC
  ADC.w #$0001
  AND.w #$0007
  STA.w $021A
  LDA.w $0318
  CLC
  ADC.w #$0004
  AND.w #$001F
  STA.w $0318
  LDA.w #$0000
  STA.w ActiveSeatIndex & $FFFF
SelectNextScoreTransferSeat:
  LDA.w $1772
  ASL
  TAY
  LDA.w ActiveSeatIndex & $FFFF
  ASL
  TAX
  SED
  LDA.w $0418,x
  BEQ AdvanceSeatDuringScoreTransfer
  SEC
  SBC.w #$0001
  STA.w $0418,x
  LDA.w PlayerScoresBcd & $FFFF,x
  SEC
  SBC.w #$0001
  STA.w PlayerScoresBcd & $FFFF,x
  LDA.w PlayerScoresBcd & $FFFF,y
  CLC
  ADC.w #$0001
  STA.w PlayerScoresBcd & $FFFF,y
  CLD
  JSR.w (UpdateScoreTilesForSeat & $FFFF)
  LDX.w #$0013
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  LDA.w ActiveSeatIndex & $FFFF
  ASL
  TAX
  LDA.w PlayerScoresBcd & $FFFF,x
  BEQ AdvanceSeatDuringScoreTransfer
  JSR.w (WaitForThreeInterrupts & $FFFF)
  JML.l (SelectNextScoreTransferSeat & $FFFF)
AdvanceSeatDuringScoreTransfer:
  INC.w ActiveSeatIndex & $FFFF
  LDA.w ActiveSeatIndex & $FFFF
  CMP.w #$0004
  BCC SelectNextScoreTransferSeat
RestoreStatusAfterScoreTransfer:
  CLD
  PLA
  STA.w $041E
  PLA
  STA.w $041C
  PLA
  STA.w $041A
  PLA
  STA.w $0418
  JSR.w (FadeWithParameter0100 & $FFFF)
  JSR.w (WaitForTenInterrupts & $FFFF)
ReturnFromVictoryBoardDispatch:
  PLP
  RTS

; Offer matching-card attempts based on the opponents’ penalties after the player empties their
; hand.
RunHandVictoryBonus:
  PHP
  REP #$20
  LDA.w RemainingCardCountsBySeat & $FFFF
  BEQ ReadFirstOpponentBonusScore
  JML.l (ReturnFromBonusBoardSelection & $FFFF)
ReadFirstOpponentBonusScore:
  LDA.w $041A
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  STA.w $036E
  LDA.w $041C
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  STA.w $0370
  LDA.w $041E
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  STA.w $0372
  LDA.w $041A
  AND.w #$0F00
  BEQ ReadSecondOpponentBonusAttempts

; A nonzero hundreds digit in the first opponent’s BCD penalty grants nine attempts.
SetFirstBoardMaximumAttempts:
  LDA.w #$0009
  STA.w $036E
ReadSecondOpponentBonusAttempts:
  LDA.w $041C
  AND.w #$0F00
  BEQ ReadThirdOpponentBonusAttempts

; A nonzero hundreds digit in the second opponent’s BCD penalty grants nine attempts.
SetSecondBoardMaximumAttempts:
  LDA.w #$0009
  STA.w $0370
ReadThirdOpponentBonusAttempts:
  LDA.w $041E
  AND.w #$0F00
  BEQ CheckFirstBonusBoardAttempts

; A nonzero hundreds digit in the third opponent’s BCD penalty grants nine attempts.
SetThirdBoardMaximumAttempts:
  LDA.w #$0009
  STA.w $0372
CheckFirstBonusBoardAttempts:
  LDA.w $036E
  BEQ CheckSecondBonusBoardAttempts
  STA.w $036C
  LDA.w $032C
  ASL
  ASL
  SEC
  SBC.w #$0004
  STA.w $034A
  LDA.w #$0004
  STA.w $0374
  JSR.w (LoadFirstBonusBoardProgress & $FFFF)
  JSR.w (RunVictoryMatchingBonus & $FFFF)
  JSR.w (SaveFirstBonusBoardProgress & $FFFF)
CheckSecondBonusBoardAttempts:
  LDA.w $0370
  BEQ CheckThirdBonusBoardAttempts
  STA.w $036C
  LDA.w $032E
  ASL
  ASL
  SEC
  SBC.w #$0004
  STA.w $034A
  LDA.w #$0010
  STA.w $0374
  JSR.w (LoadSecondBonusBoardProgress & $FFFF)
  JSR.w (RunVictoryMatchingBonus & $FFFF)
  JSR.w (SaveSecondBonusBoardProgress & $FFFF)
CheckThirdBonusBoardAttempts:
  LDA.w $0372
  BEQ ReturnFromBonusBoardSelection
  STA.w $036C
  LDA.w #$0014
  STA.w $0374
  LDA.w $0330
  ASL
  ASL
  SEC
  SBC.w #$0004
  STA.w $034A
  JSR.w (LoadThirdBonusBoardProgress & $FFFF)
  JSR.w (RunVictoryMatchingBonus & $FFFF)
  JSR.w (SaveThirdBonusBoardProgress & $FFFF)
ReturnFromBonusBoardSelection:
  PLP
  RTS
  REP #$20

; Restore sixteen words from the first saved matching board to the live board.
LoadFirstBonusBoardProgress:
  LDY.w #$0000
  JML.l (CopySavedMatchingBoardToLiveSlots & $FFFF)

; Restore the second board, one $20-byte slot past the first.
LoadSecondBonusBoardProgress:
  LDY.w #$0020
  JML.l (CopySavedMatchingBoardToLiveSlots & $FFFF)

; Restore the third board, two $20-byte slots past the first.
LoadThirdBonusBoardProgress:
  LDY.w #$0040
  JML.l (CopySavedMatchingBoardToLiveSlots & $FFFF)
; Y is the saved-board byte offset. Copy one $20-byte board to the common workspace.
CopySavedMatchingBoardToLiveSlots:
  LDX.w #$0000
RestoreNextMatchingBoardWord:
  LDA.w $03A0,y
  STA.w $0380,x
  INY
  INY
  INX
  INX
  CPX.w #$0018
  BCC RestoreNextMatchingBoardWord
  RTS

; Copy the live board to the first saved matching board slot.
SaveFirstBonusBoardProgress:
  LDY.w #$0000
  JML.l (CopyLiveMatchingBoardToSavedSlots & $FFFF)

; Copy the live board to the second saved matching board slot.
SaveSecondBonusBoardProgress:
  LDY.w #$0020
  JML.l (CopyLiveMatchingBoardToSavedSlots & $FFFF)

; Copy the live board to the third saved matching board slot.
SaveThirdBonusBoardProgress:
  LDY.w #$0040
  JML.l (CopyLiveMatchingBoardToSavedSlots & $FFFF)
; Y is the destination board offset. Saving preserves the original arrangement across bonus visits.
CopyLiveMatchingBoardToSavedSlots:
  LDX.w #$0000
SaveNextMatchingBoardWord:
  LDA.w $0380,x
  STA.w $03A0,y
  INY
  INY
  INX
  INX
  CPX.w #$0018
  BCC SaveNextMatchingBoardWord
  RTS

; Recount the hands, wait for NMI, then rebuild the shadow OAM.
RefreshRemainingHandCountsAndSprites:
  PHP
  REP #$20
  JSL.l ((CountRemainingCardsAndTwos & $FFFF) | $030000)
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  PLP
  RTS

; Test the newly pressed R bit. Other simultaneous edges do not mask R.
HandleCardSortButton:
  PHP
  REP #$20
  LDA.w Joypad1PressEdges & $FFFF
  AND.w #$0010
  BNE CycleCardSortOrder
  JML.l (ReturnFromSuitRankSort & $FFFF)

; Clear card selections and advance through the four display orders.
CycleCardSortOrder:
  LDX.w #$0014
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  LDX.w #$0000
ResetNextSortedCardYPosition:
  LDA.w #$00AF
  STA.w $1302,x
  INX
  INX
  CPX.w #$001A
  BCC ResetNextSortedCardYPosition
  JSR.w (BuildSelectedCardStripMap & $FFFF)
  JSR.w (DecreasePlayerCardSpacing & $FFFF)
  JSR.w (ClearCardWorkspace1640Page & $FFFF)
  JSR.w (ClearCardPresenceShortRow & $FFFF)
  JSR.w (ClearPlayedCardStaging & $FFFF)
  JSR.w (CopyPlayerSpritesToPlayedCards & $FFFF)
  JSR.w (MarkStagedCardsPresent & $FFFF)
  INC.w $0298
  LDA.w $0298
  CMP.w #$0001
  BEQ DispatchAlternateRankOrder
  CMP.w #$0002
  BEQ DispatchSortFromAlternateCard
  CMP.w #$0003
  BEQ DispatchRankGroupsFirstSort
  CMP.w #$0004
  BEQ DispatchSuitThenRankSort
  LDA.w #$0001
  STA.w $0298
  JML.l (DispatchAlternateRankOrder & $FFFF)
DispatchSuitThenRankSort:
  JML.l ((SortCardsBySuitThenRank & $FFFF) | $000000)
DispatchSortFromAlternateCard:
  JML.l (BeginSortFromAlternateCardId & $FFFF)
DispatchAlternateRankOrder:
  JML.l (BeginSortFromDefaultCardId & $FFFF)
DispatchRankGroupsFirstSort:
  JML.l ((SortCardsWithRankGroupsFirst & $FFFF) | $000000)

; Group the visible hand by suit and order ranks within each suit.
SortCardsBySuitThenRank:
  LDX.w #$0000
  LDA.w #$0002
  STA.w $0250
ReadNextCardForSuitRankSort:
  LDY.w $0250
  LDA.w $1500,y
  BEQ AdvanceSuitRankSortSlot
  LDA.w CardIdBySlot & $FFFF,y
  STA.w $16E0,x
  INX
  INX
AdvanceSuitRankSortSlot:
  LDA.w $0250
  CLC
  ADC.w #$0002
  STA.w $0250
  AND.w #$001F
  CMP.w #$001C
  BCC ReadNextCardForSuitRankSort
  LDA.w $0250
  AND.w #$00E0
  CLC
  ADC.w #$0022
  STA.w $0250
  CMP.w #$0080
  BCC ReadNextCardForSuitRankSort
  LDX.w #$0000
  LDY.w #$0002
CopyNextSuitRankSortedLayout:
  LDA.w $16E0,x
  BEQ AdvanceSuitRankSortedLayout
  STA.w StagedSpriteLayoutIds & $FFFF,y
  INY
  INY
AdvanceSuitRankSortedLayout:
  INX
  INX
  CPX.w #$001A
  BCC CopyNextSuitRankSortedLayout
  JSR.w (IncreasePlayerCardSpacing & $FFFF)
ReturnFromSuitRankSort:
  PLP
  RTS
BeginSortFromAlternateCardId:
  LDX.w #$0000
  LDA.w #$0066
  STA.w $0250
FindNextAlternateSortCard:
  LDY.w $0250
  LDA.w $1500,y
  BEQ RewindAlternateSortSuit
  LDA.w CardIdBySlot & $FFFF,y
  STA.w $16E0,x
  INX
  INX
RewindAlternateSortSuit:
  LDA.w $0250
  SEC
  SBC.w #$0020
  STA.w $0250
  BPL FindNextAlternateSortCard
  LDA.w $0250
  AND.w #$001F
  CLC
  ADC.w #$0062
  STA.w $0250
  CMP.w #$007F
  BCC FindNextAlternateSortCard
  LDY.w #$0000
CopyAlternateSortLayoutToStaging:
  LDA.w $16E0,y
  STA.w $1402,y
  INY
  INY
  CPY.w #$001A
  BCC CopyAlternateSortLayoutToStaging
  JSR.w (IncreasePlayerCardSpacing & $FFFF)
  PLP
  RTS
BeginSortFromDefaultCardId:
  LDX.w #$0000
  LDA.w #$0062
  STA.w $0250
FindNextDefaultSortCard:
  LDY.w $0250
  LDA.w $1500,y
  BEQ RewindDefaultSortSuit
  LDA.w CardIdBySlot & $FFFF,y
  STA.w $16E0,x
  INX
  INX
RewindDefaultSortSuit:
  LDA.w $0250
  SEC
  SBC.w #$0020
  STA.w $0250
  BPL FindNextDefaultSortCard
  LDA.w $0250
  AND.w #$001F
  CLC
  ADC.w #$0062
  STA.w $0250
  CMP.w #$007B
  BCC FindNextDefaultSortCard
  LDY.w #$0000
CopyDefaultSortLayoutToStaging:
  LDA.w $16E0,y
  STA.w $1402,y
  INY
  INY
  CPY.w #$001A
  BCC CopyDefaultSortLayoutToStaging
  JSR.w (IncreasePlayerCardSpacing & $FFFF)
  PLP
  RTS

; Emit repeated ranks ahead of singleton cards, then refresh the visible hand.
SortCardsWithRankGroupsFirst:
  JSR.w (CountRanksAndSuitsInPresenceRows & $FFFF)
  LDX.w #$0000
  LDA.w #$0002
  STA.w $0250
  LDA.w #$0004
  STA.w $0252
CheckRankGroupSizeForSort:
  LDY.w $0250
  LDA.w $1580,y
  CMP.w $0252
  BNE AdvanceRankGroupSortSlot
  LDA.w $1560,y
  BEQ CheckThirdSuitInRankGroup
  TYA
  CLC
  ADC.w #$0060
  TAY
  LDA.w CardIdBySlot & $FFFF,y
  STA.w $16E0,x
  INX
  INX
CheckThirdSuitInRankGroup:
  LDY.w $0250
  LDA.w $1540,y
  BEQ CheckSecondSuitInRankGroup
  TYA
  CLC
  ADC.w #$0040
  TAY
  LDA.w CardIdBySlot & $FFFF,y
  STA.w $16E0,x
  INX
  INX
CheckSecondSuitInRankGroup:
  LDY.w $0250
  LDA.w $1520,y
  BEQ CheckFirstSuitInRankGroup
  TYA
  CLC
  ADC.w #$0020
  TAY
  LDA.w CardIdBySlot & $FFFF,y
  STA.w $16E0,x
  INX
  INX
CheckFirstSuitInRankGroup:
  LDY.w $0250
  LDA.w $1500,y
  BEQ AdvanceRankGroupSortSlot
  LDA.w CardIdBySlot & $FFFF,y
  STA.w $16E0,x
  INX
  INX
AdvanceRankGroupSortSlot:
  LDA.w $0250
  CLC
  ADC.w #$0002
  STA.w $0250
  CMP.w #$001B
  BCC CheckRankGroupSizeForSort
  LDA.w #$0002
  STA.w $0250
  DEC.w $0252
  BNE CheckRankGroupSizeForSort
  LDY.w #$0000
CopyRankGroupSortLayoutToStaging:
  LDA.w $16E0,y
  STA.w $1402,y
  INY
  INY
  CPY.w #$001A
  BCC CopyRankGroupSortLayoutToStaging
  JSR.w (IncreasePlayerCardSpacing & $FFFF)
  PLP
  RTS
; Maps dealt slot indices to the stored suit and rank values.
CardIdBySlot:
  dw $0000, $0001, $0002, $0003, $0004, $0005, $0006, $0007
  dw $0008, $0009, $000A, $000B, $000C, $000D, $0001, $0002
  dw $0000, $0011, $0012, $0013, $0014, $0015, $0016, $0017
  dw $0018, $0019, $001A, $001B, $001C, $001D, $0011, $0012
  dw $0000, $0021, $0022, $0023, $0024, $0025, $0026, $0027
  dw $0028, $0029, $002A, $002B, $002C, $002D, $0021, $0022
  dw $0000, $0031, $0032, $0033, $0034, $0035, $0036, $0037
  dw $0038, $0039, $003A, $003B, $003C, $003D, $0031, $0032

; Initialize the staged coordinates for the player card display.
StagePlayerCardSpritePositions:
  PHP
  REP #$20
  LDY.w #$0002
InitializeNextPlayerCardPosition:
  LDA.w #$0058
  STA.w StagedSpriteXPositions & $FFFF,y
  LDA.w #$0060
  STA.w StagedSpriteYPositions & $FFFF,y
  LDA.w #$0010
  STA.w StagedSpriteLayoutIds & $FFFF,y
  INY
  INY
  CPY.w #$001D
  BCC InitializeNextPlayerCardPosition
  LDA.w #$0050
  STA.w $141C
  LDA.w #$0000
  STA.w $0250
ResetFirstExpansionOrigin:
  LDY.w #$0000
  LDA.w #$0058
  STA.w $120E
AdvanceFirstCardPositionRow:
  INY
  INY
  CPY.w #$000D
  BCS ResetFirstExpansionReverseOrigin
  LDA.w $120C,y
  CLC
  ADC.w $0250
  STA.w $120E,y
  JML.l (AdvanceFirstCardPositionRow & $FFFF)
ResetFirstExpansionReverseOrigin:
  LDY.w #$0000
  LDA.w #$0058
  STA.w $120E
RewindFirstCardPositionRow:
  DEY
  DEY
  CPY.w #$FFF3
  BCC PublishFirstCardPositionStep
  LDA.w $1210,y
  SEC
  SBC.w $0250
  STA.w $120E,y
  JML.l (RewindFirstCardPositionRow & $FFFF)
PublishFirstCardPositionStep:
  JSR.w (WaitForTwoInterrupts & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  INC.w $0250
  LDA.w $0250
  CMP.w #$000D
  BCC ResetFirstExpansionOrigin
  JSR.w (WaitForTwoInterrupts & $FFFF)
  LDA.w #$000C
  STA.w $0250
ResetSecondExpansionOrigin:
  LDY.w #$0000
  LDA.w #$0058
  STA.w $120E,y
AdvanceSecondCardPositionRow:
  INY
  INY
  CPY.w #$000D
  BCS ResetSecondExpansionReverseOrigin
  LDA.w $120C,y
  CLC
  ADC.w $0250
  SEC
  SBC.w #$0001
  STA.w $120E,y
  JML.l (AdvanceSecondCardPositionRow & $FFFF)
ResetSecondExpansionReverseOrigin:
  LDY.w #$0000
  LDA.w #$0058
  STA.w $120E,y
RewindSecondCardPositionRow:
  DEY
  DEY
  CPY.w #$FFF3
  BCC PublishSecondCardPositionStep
  LDA.w $1210,y
  SEC
  SBC.w $0250
  SBC.w #$0001
  STA.w $120E,y
  JML.l (RewindSecondCardPositionRow & $FFFF)
PublishSecondCardPositionStep:
  JSR.w (WaitForTwoInterrupts & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  DEC.w $0250
  LDA.w $0250
  BNE ResetSecondExpansionOrigin
  PLP
  RTS

; Reset staged sprite positions and repopulate the player card slots.
RebuildPlayerCardSprites:
  PHP
  REP #$20
  JSR.w (ClearSpriteStagingForGameplay & $FFFF)
  LDA.w #$0000
  STA.w StagedSpriteLayoutIds & $FFFF
  LDY.w #$0002
ClearNextPlayerCardLayoutSlot:
  LDA.w #$0000
  STA.w StagedSpriteLayoutIds & $FFFF,y
  INY
  INY
  CPY.w #$0028
  BCC ClearNextPlayerCardLayoutSlot
  LDY.w #$001C
InitializeNextRenderCardOrigin:
  LDA.w #$0058
  STA.w RenderSpriteXPositions & $FFFF,y
  LDA.w #$0060
  STA.w RenderSpriteYPositions & $FFFF,y
  LDA.w #$0050
  STA.w RenderSpriteLayoutIds & $FFFF,y
  INY
  INY
  CPY.w #$001F
  BCC InitializeNextRenderCardOrigin
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  LDA.w #$0000
  STA.w $0250
QueuePlayerCardLayoutSound:
  LDX.w #$0007
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  LDA.w #$0058
  STA.w $1A1C
  LDA.w #$0068
  STA.w $1B1C
  LDA.w #$0000
  STA.w $0252
  LDA.w $0250
  CMP.w #$0034
  BCS StartClearingRenderLayoutTail
  AND.w #$0003
  BEQ MovePlayerSeatSpritesFromOrigin
  CMP.w #$0001
  BEQ MoveFirstOpponentSeatSpritesFromOrigin
  CMP.w #$0002
  BEQ MoveSecondOpponentSeatSpritesFromOrigin
  JML.l (AdjustFirstSeatMarkerX & $FFFF)
StartClearingRenderLayoutTail:
  LDY.w #$001C
ClearNextRenderLayoutTailSlot:
  LDA.w #$0000
  STA.w RenderSpriteXPositions & $FFFF,y
  STA.w RenderSpriteYPositions & $FFFF,y
  STA.w RenderSpriteLayoutIds & $FFFF,y
  INY
  INY
  CPY.w #$001F
  BCC ClearNextRenderLayoutTailSlot
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  PLP
  RTS
MovePlayerSeatSpritesFromOrigin:
  LDA.w $1A1C
  CLC
  ADC.w $0252
  STA.w $1A1C
  LDA.w $1B1C
  CLC
  ADC.w $0252
  STA.w $1B1C
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  LDA.w $0252
  CLC
  ADC.w #$0007
  STA.w $0252
  CMP.w #$0028
  BCC MovePlayerSeatSpritesFromOrigin
  INC.w $0250
  JML.l (QueuePlayerCardLayoutSound & $FFFF)
MoveFirstOpponentSeatSpritesFromOrigin:
  LDA.w $1A1C
  CLC
  ADC.w $0252
  STA.w $1A1C
  LDA.w $1B1C
  SEC
  SBC.w $0252
  STA.w $1B1C
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  LDA.w $0252
  CLC
  ADC.w #$0007
  STA.w $0252
  CMP.w #$0028
  BCC MoveFirstOpponentSeatSpritesFromOrigin
  INC.w $0250
  JML.l (QueuePlayerCardLayoutSound & $FFFF)
MoveSecondOpponentSeatSpritesFromOrigin:
  LDA.w $1A1C
  SEC
  SBC.w $0252
  STA.w $1A1C
  LDA.w $1B1C
  SEC
  SBC.w $0252
  STA.w $1B1C
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  LDA.w $0252
  CLC
  ADC.w #$0007
  STA.w $0252
  CMP.w #$0028
  BCC MoveSecondOpponentSeatSpritesFromOrigin
  INC.w $0250
  JML.l (QueuePlayerCardLayoutSound & $FFFF)
AdjustFirstSeatMarkerX:
  LDA.w $1A1C
  SEC
  SBC.w $0252
  STA.w $1A1C
  LDA.w $1B1C
  CLC
  ADC.w $0252
  STA.w $1B1C
  LDA.w $0250
  LSR
  LSR
  ASL
  TAX
  LDA.w #$0010
  STA.w $1402,x
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  LDA.w $0252
  CLC
  ADC.w #$0007
  STA.w $0252
  CMP.w #$0028
  BCC AdjustFirstSeatMarkerX
  INC.w $0250
  JML.l (QueuePlayerCardLayoutSound & $FFFF)

; Increase the added spacing from zero to eleven pixels over successive OAM updates.
IncreasePlayerCardSpacing:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $0250
ResetExpandedCardRowOrigin:
  LDY.w #$0000
  LDA.w #$0010
  STA.w $1202,y
AdvanceExpandingCardSlot:
  INY
  INY
  CPY.w #$001A
  BCS PublishIncreasedCardSpacing
  LDA.w StagedSpriteXPositions & $FFFF,y
  CLC
  ADC.w $0250
  STA.w $1202,y
  JML.l (AdvanceExpandingCardSlot & $FFFF)
PublishIncreasedCardSpacing:
  LDA.w $0250
  PHP
  WAI
  WAI
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  PLP
  STA.w $0250
  INC.w $0250
  CMP.w #$000C
  BCC ResetExpandedCardRowOrigin
  WAI
  WAI
  PLP
  RTS

; Decrease the added spacing from twelve pixels to zero across successive OAM updates.
DecreasePlayerCardSpacing:
  PHP
  REP #$20
  LDA.w #$000C
  STA.w $0250
ResetContractedCardRowOrigin:
  LDY.w #$0000
  LDA.w #$0010
  STA.w $1202,y
AdvanceContractingCardSlot:
  INY
  INY
  CPY.w #$001A
  BCS PublishDecreasedCardSpacing
  LDA.w StagedSpriteXPositions & $FFFF,y
  CLC
  ADC.w $0250
  STA.w $1202,y
  JML.l (AdvanceContractingCardSlot & $FFFF)
PublishDecreasedCardSpacing:
  LDA.w $0250
  PHP
  WAI
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  PLP
  STA.w $0250
  DEC.w $0250
  BPL ResetContractedCardRowOrigin
  WAI
  WAI
  PLP
  RTS

; Clear the low two palette bits of each BG map word through $0800. A warning skips this transfer.
NormalizeCardMapPalettes:
  PHP
  REP #$20
  LDA.w OptionalPpuSetupFlag & $FFFF
  BNE ReturnFromCardMapPaletteNormalization
  LDA.w #$0000
  STA.l $000800
  LDX.w #$0800
  LDY.w #$0801
  LDA.w #$01FF
  MVN $00,$00
  LDX.w #$0001
  STX.w SuspendNmiDisplayServices & $FFFF
  WAI
  LDY.w #$0004
  LDA.w #$6162
  STA.w VMADDL
  LDA.w VMDATALREAD
ReadNextCardMapVramWord:
  LDA.w VMDATALREAD
  STA.w $0800,y
  INY
  INY
  CPY.w #$0200
  BCC ReadNextCardMapVramWord
  LDY.w #$0000
MaskNextCardMapPaletteWord:
  LDA.w $0800,y
  AND.w #$F3FF
  STA.w $0800,y
  INY
  INY
  CPY.w #$0200
  BCC MaskNextCardMapPaletteWord
  WAI
  SEP #$20
  LDX.w #$6160
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0800
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w #$01F4
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$0000
  STX.w SuspendNmiDisplayServices & $FFFF
ReturnFromCardMapPaletteNormalization:
  PLP
  RTS

; Enter the common tilemap queue with the selector already in A.
QueueCardMapUsingAccumulator:
  PHP
  REP #$20
  JML.l (SelectCardMapForNonzeroLayout & $7FFFFF)

; Load the map selector from the indexed work table before the shared branch.
SelectQueuedMapFromWorkWord:
  PHP
  REP #$20
  LDA.w StagedSpriteLayoutIds & $FFFF,x
; A zero layout suppresses the map write. The active rules choose between the two lookup tables.
SelectCardMapForNonzeroLayout:
  BEQ ReturnFromQueuedCardMapSelection
  ASL
  TAX
  LDA.l (CardFaceMapPointers & $7FFFFF),x
  STA.b $00
  LDA.w ExtraRuleFlags & $FFFF
  BIT.w #$0001
  BEQ PublishQueuedCardMap
  LDA.l (AlternateCardFaceMapPointers & $7FFFFF),x
  STA.b $00
; Publish the request after setting the far source pointer so NMI sees a complete entry.
PublishQueuedCardMap:
  LDA.w #$0002
  STA.b $02
  LDA.w #$0001
  STA.w CardMapUpdatePending & $FFFF
  WAI
  WAI
  INC.w CardMapPositionOffset & $FFFF
  INC.w CardMapPositionOffset & $FFFF
  LDA.w CardMapPositionOffset & $FFFF
  CMP.w #$0014
  BCC ReturnFromQueuedCardMapSelection
  STZ.w CardMapPositionOffset & $FFFF
ReturnFromQueuedCardMapSelection:
  PLP
  RTS

; Clear the temporary candidate page and evaluate the selected card slots.
BuildPlayerSelectionCandidates:
  PHP
  REP #$20
  STZ.w $0250
  LDA.w #$0000
  STA.l $7EF000
  LDX.w #$F000
  LDY.w #$F001
  LDA.w #$0CFF
  MVN $7E,$7E
  JSR.w (ClearCardWorkspace1640Page & $FFFF)
  JSR.w (ClearCardPresenceShortRow & $FFFF)
  JSR.w (ClearPlayedCardStaging & $FFFF)
  LDY.w #$0000
  LDX.w #$0002
CheckPlayerSlotSelectedForCandidate:
  LDA.w StagedSpriteYPositions & $FFFF,x
  AND.w #$8000
  BEQ AdvancePlayerSelectionCandidateSlot
  LDA.w StagedSpriteLayoutIds & $FFFF,x
  STA.w $1720,y
  INY
  INY
AdvancePlayerSelectionCandidateSlot:
  INX
  INX
  CPX.w #$001C
  BCC CheckPlayerSlotSelectedForCandidate
  JSR.w (MarkStagedCardsPresent & $FFFF)
  JSR.w (CountRanksAndSuitsInPresenceRows & $FFFF)
  JSR.w (BackUpCardPresenceRows & $FFFF)
  LDA.w $1580
  CMP.w #$0001
  BEQ BuildCandidatesForMultipleSelectedCards
  CMP.w #$0002
  BEQ BuildCandidatesForMultipleSelectedCards
  CMP.w #$0003
  BEQ BuildCandidatesForMultipleSelectedCards
  CMP.w #$0005
  BEQ BuildCandidatesForMultipleSelectedCards
  JML.l (ReturnFromPlayerCandidateBuild & $FFFF)
BuildCandidatesForMultipleSelectedCards:
  JSR.w (BuildFiveCardRunCandidates & $FFFF)
  JSR.w (BuildCandidateScratchF200 & $FFFF)
  JSR.w (BuildCandidateScratchF400 & $FFFF)
  JSR.w (BuildCandidateScratchF600 & $FFFF)
  JSR.w (BuildCandidateScratchF800 & $FFFF)
  JSR.w (BuildCandidateScratchFA00 & $FFFF)
  JSR.w (BuildCandidateScratchFC00 & $FFFF)
  JSR.w (UpdateCandidateRankWords & $FFFF)
  LDA.w $1580
  CMP.w #$0001
  BEQ CheckPlayerCandidatePage0C00
  CMP.w #$0002
  BEQ CheckPlayerCandidatePage0A00
  CMP.w #$0003
  BEQ CheckRuleForPlayerCandidatePage0800
  CMP.w #$0005
  BEQ FindFirstSingleCardCandidate
RejectEmptyPlayerCandidatePage:
  JML.l (ReturnFromPlayerCandidateBuild & $FFFF)
CheckPlayerCandidatePage0C00:
  LDX.w #$0C00
  LDA.l $7EF00E,x
  CMP.w #$FFFF
  BEQ RejectEmptyPlayerCandidatePage
  JML.l (ReadFirstPlayerCandidateCard & $FFFF)
CheckPlayerCandidatePage0A00:
  LDX.w #$0A00
  LDA.l $7EF00E,x
  CMP.w #$FFFF
  BEQ RejectEmptyPlayerCandidatePage
  JML.l (ReadFirstPlayerCandidateCard & $FFFF)
CheckRuleForPlayerCandidatePage0800:
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0020
  BEQ RejectEmptyPlayerCandidatePage
  LDX.w #$0800
  LDA.l $7EF00E,x
  CMP.w #$FFFF
  BEQ RejectEmptyPlayerCandidatePage
  JML.l (ReadFirstPlayerCandidateCard & $FFFF)
FindFirstSingleCardCandidate:
  LDX.w #$0000
  LDA.l $7EF00E,x
  CMP.w #$FFFF
  BNE ReadFirstPlayerCandidateCard
  LDX.w #$0200
  LDA.l $7EF00E,x
  CMP.w #$FFFF
  BNE ReadFirstPlayerCandidateCard
  LDX.w #$0400
  LDA.l $7EF00E,x
  CMP.w #$FFFF
  BNE ReadFirstPlayerCandidateCard
  LDX.w #$0600
  LDA.l $7EF00E,x
  CMP.w #$FFFF
  BNE ReadFirstPlayerCandidateCard
  JML.l (ReturnFromPlayerCandidateBuild & $FFFF)
ReadFirstPlayerCandidateCard:
  LDA.l $7EF000,x
  STA.w $02C0
  LDA.l $7EF00C,x
  STA.w $02BE
  LDA.l $7EF002,x
  STA.w $02BC
  LDA.l $7EF004,x
  STA.w $02BA
  LDA.l $7EF006,x
  STA.w $02B8
  LDA.l $7EF008,x
  STA.w $02B6
  LDA.l $7EF00A,x
  STA.w $02B4
  LDA.w #$0001
  STA.w $0250
  LDA.w $02C8
  BEQ ReturnFromPlayerCandidateBuild
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0002
  BNE ReturnFromPlayerCandidateBuild
  LDA.w $02B4
  CMP.w #$0033
  BEQ ReturnFromPlayerCandidateBuild
  LDA.w $02B6
  CMP.w #$0033
  BEQ ReturnFromPlayerCandidateBuild
  LDA.w $02B8
  CMP.w #$0033
  BEQ ReturnFromPlayerCandidateBuild
  LDA.w $02BA
  CMP.w #$0033
  BEQ ReturnFromPlayerCandidateBuild
  LDA.w $02BC
  CMP.w #$0033
  BEQ ReturnFromPlayerCandidateBuild
  STZ.w $0250
ReturnFromPlayerCandidateBuild:
  PLP
  RTS

; Read newly pressed B and Y to submit the selected cards or pass the turn.
HandlePlayOrPass:
  PHP
  REP #$20
  LDA.w Joypad1PressEdges & $FFFF
  AND.w #$8000
  BNE EvaluatePlayerSelectionForPlay
  LDA.w Joypad1PressEdges & $FFFF
  AND.w #$4000
  BNE CheckOutstandingPlayBeforePass
  JML.l (ReturnFromPlayOrPass & $FFFF)
QueuePlayOrPassSound:
  LDX.w #$001A
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  JML.l (ReturnFromPlayOrPass & $FFFF)
CheckOutstandingPlayBeforePass:
  LDA.w $02D4
  BEQ QueuePlayOrPassSound
  JML.l (QueuePlayerPlaySelectionSound & $FFFF)
EvaluatePlayerSelectionForPlay:
  JSR.w (BuildPlayerSelectionCandidates & $FFFF)
  LDA.w $0250
  BEQ QueuePlayOrPassSound
  LDA.w $02D4
  BEQ StoreAcceptedPlayerPlayRank
  LDA.w $02BE
  CMP.w $02D2
  BEQ ComparePlayerPlayRank
  LDA.w $02BE
  CMP.w #$0001
  BEQ CheckPairRuleForPlayerPlay
  CMP.w #$0002
  BEQ CheckThreeCardRuleForPlayerPlay
  JML.l (QueuePlayOrPassSound & $FFFF)
CheckPairRuleForPlayerPlay:
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0008
  BEQ ComparePlayerPlayRank
  LDA.w $02D2
  CMP.w #$0001
  BEQ ComparePlayerPlayRank
  CMP.w #$0002
  BEQ ComparePlayerPlayRank
  CMP.w #$0003
  BEQ ComparePlayerPlayRank
  CMP.w #$0004
  BEQ ComparePlayerPlayRank
  JML.l (QueuePlayOrPassSound & $FFFF)
CheckThreeCardRuleForPlayerPlay:
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0010
  BEQ ComparePlayerPlayRank
  LDA.w $02D2
  CMP.w #$0001
  BEQ ComparePlayerPlayRank
  CMP.w #$0002
  BEQ ComparePlayerPlayRank
  CMP.w #$0003
  BEQ ComparePlayerPlayRank
  CMP.w #$0004
  BEQ ComparePlayerPlayRank
  JML.l (QueuePlayOrPassSound & $FFFF)
ComparePlayerPlayRank:
  LDA.w $02C0
  CMP.w $02D0
  BCS StoreAcceptedPlayerPlayRank
  JML.l (QueuePlayOrPassSound & $FFFF)
StoreAcceptedPlayerPlayRank:
  LDA.w $02C0
  STA.w $02D0
  LDA.w $02BE
  STA.w $02D2
  LDA.w $1580
  ASL
  CLC
  ADC.w CardMapPositionOffset & $FFFF
  CMP.w #$0016
  BCC NormalizeMapForAcceptedPlay
  STZ.w CardMapPositionOffset & $FFFF
NormalizeMapForAcceptedPlay:
  JSR.w (NormalizeCardMapPalettes & $FFFF)
  LDX.w #$1400
  LDY.w #$16E0
  LDA.w #$001A
  MVN $00,$00
  LDX.w #$0002
CheckIfNextLayoutWasPlayed:
  LDA.w StagedSpriteYPositions & $FFFF,x
  AND.w #$8000
  BEQ AdvanceAcceptedPlayLayoutScan
  LDA.w #$0000
  STA.w $16E0,x
AdvanceAcceptedPlayLayoutScan:
  INX
  INX
  CPX.w #$001C
  BCC CheckIfNextLayoutWasPlayed
  LDX.w #$0002
  LDY.w #$0002
PackNextRetainedPlayerLayout:
  LDA.w $16E0,x
  BEQ AdvanceRetainedPlayerLayoutScan
  STA.w $1700,y
  INY
  INY
AdvanceRetainedPlayerLayoutScan:
  INX
  INX
  CPX.w #$001C
  BCC PackNextRetainedPlayerLayout
  LDX.w #$0002
RestoreNextRetainedCardToPlayerHand:
  LDA.w $1700,x
  STA.w StagedSpriteLayoutIds & $FFFF,x
  STA.w $177E,x
  LDA.w #$00AF
  STA.w StagedSpriteYPositions & $FFFF,x
  INX
  INX
  CPX.w #$001C
  BCC RestoreNextRetainedCardToPlayerHand
  DEY
  DEY
  STY.w $0274
  LDY.w #$0000
  STY.w $0272
  INY
  INY
  LDA.w CardCursorXPositions & $FFFF,y
  STA.w StagedSpriteXPositions & $FFFF
  LDA.w #$00D0
  STA.w StagedSpriteYPositions & $FFFF
  LDX.w #$0000
; The NMI renderer takes one card-map request at a time. Preserve the candidate offset across the wait.
DrawNextAcceptedPlayedCardMap:
  LDA.w $02B4,x
  PHX
  JSR.w (QueueCardMapUsingAccumulator & $FFFF)
  PLX
  INX
  INX
  CPX.w #$000A
  BCC DrawNextAcceptedPlayedCardMap
  LDA.w $02D4
  STA.w $02D6
  LDA.w #$0000
  STA.w ActiveSeatIndex & $FFFF
  STA.w $02D4
QueuePlayerPlaySelectionSound:
  LDX.w #$0007
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  JSR.w (BuildSelectedCardStripMap & $FFFF)
  STZ.w $1C26
  STZ.w $1C28
  STZ.w $1C2A
  STZ.w $1C2C
  STZ.w $1C2E
  STZ.w $02C8
  STZ.w ActiveSeatIndex & $FFFF
  JSR.w (AdvanceActiveSeat & $FFFF)
  LDX.w #$0000
  STX.w SceneFrameCounter & $FFFF
  JSR.w (RefreshRemainingHandCountsAndSprites & $FFFF)
  JSR.w (EnterOpponentPlayMarkerUpdate & $FFFF)
WaitShortPlayerResultDelay:
  LDA.w SceneFrameCounter & $FFFF
  CMP.w #$0003
  BCC WaitShortPlayerResultDelay
  LDA.w $02DC
  BNE ReturnFromPlayOrPass
  LDX.w #$0000
  STX.w SceneFrameCounter & $FFFF
  JSR.w (ResetCandidateStateAfterTurn & $FFFF)
WaitFirstPlayerResultDisplayDelay:
  LDA.w SceneFrameCounter & $FFFF
  CMP.w #$0030
  BCC WaitFirstPlayerResultDisplayDelay
  LDA.w $02DC
  BNE ReturnFromPlayOrPass
  JSR.w (AdvanceActiveSeat & $FFFF)
  LDX.w #$0000
  STX.w SceneFrameCounter & $FFFF
  JSR.w (ResetCandidateStateAfterTurn & $FFFF)
WaitSecondPlayerResultDisplayDelay:
  LDA.w SceneFrameCounter & $FFFF
  CMP.w #$0030
  BCC WaitSecondPlayerResultDisplayDelay
  LDA.w $02DC
  BNE ReturnFromPlayOrPass
  JSR.w (AdvanceActiveSeat & $FFFF)
  LDX.w #$0000
  STX.w SceneFrameCounter & $FFFF
  JSR.w (ResetCandidateStateAfterTurn & $FFFF)
WaitThirdPlayerResultDisplayDelay:
  LDA.w SceneFrameCounter & $FFFF
  CMP.w #$0030
  BCC WaitThirdPlayerResultDisplayDelay
  LDA.w $02DC
  BNE ReturnFromPlayOrPass
  JSR.w (AdvanceActiveSeat & $FFFF)
  LDA.w #$0000
  STA.w ActiveSeatIndex & $FFFF
  JSR.w (ResolvePlayerPlaySelection & $FFFF)
ReturnFromPlayOrPass:
  PLP
  RTS

; Set 16-bit accumulator width before jumping into the turn path.
EnterTurnFromPlayerSelection:
  PHP
  REP #$20
  JML.l (EnterSharedTurnPlayPath & $FFFF)

; Run the guarded turn path, then refresh the player's selection state.
ResolvePlayerPlaySelection:
  PHP
  REP #$20
  LDA.w #$0001
  STA.w $029A
  JSR.w (EnterTurnFromPlayerSelection & $FFFF)
  STZ.w $029A
  STZ.w $0400
  STZ.w $0402
  STZ.w $0404
  STZ.w $0406
  STZ.w $0408
  STZ.w $040A
  STZ.w $040C
  STZ.w $040E
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  CMP.w $02D4
  BEQ CheckOpeningRuleForPlayerCandidate
  LDX.w #$0000
ReadNextResolvedPlayerCandidate:
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ FinishResolvingPlayerCandidate
  LDA.l $7EE000,x
  BEQ AdvanceResolvedPlayerCandidateRecord
  LDA.l $7EE00C,x
  BEQ AdvanceResolvedPlayerCandidateRecord
  ASL
  TAY
  LDA.w #$0001
  STA.w $0400,y
AdvanceResolvedPlayerCandidateRecord:
  TXA
  CLC
  ADC.w #$0010
  TAX
  CPX.w #$0400
  BCC ReadNextResolvedPlayerCandidate
FinishResolvingPlayerCandidate:
  JML.l (PublishPlayerSelectionMarkers & $FFFF)
CheckOpeningRuleForPlayerCandidate:
  LDA.w ExtraRuleFlags & $FFFF
  AND.w #$0002
  BNE BeginSelectedPlayerCandidateScan
  LDA.w $02C8
  BEQ BeginSelectedPlayerCandidateScan
  LDX.w #$0000
ScanPlayerCandidateTerminator:
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ SelectNextOpeningCandidatePage
  LDA.l $7EE000,x
  BEQ AdvancePlayerCandidatePage
  LDA.l $7EE002,x
  CMP.w #$0033
  BEQ MarkQualifyingOpeningCandidateSlot
  LDA.l $7EE004,x
  CMP.w #$0033
  BEQ MarkQualifyingOpeningCandidateSlot
  LDA.l $7EE006,x
  CMP.w #$0033
  BEQ MarkQualifyingOpeningCandidateSlot
  LDA.l $7EE008,x
  CMP.w #$0033
  BEQ MarkQualifyingOpeningCandidateSlot
  LDA.l $7EE00A,x
  CMP.w #$0033
  BEQ MarkQualifyingOpeningCandidateSlot
  JML.l (AdvancePlayerCandidatePage & $FFFF)
MarkQualifyingOpeningCandidateSlot:
  LDA.l $7EE00C,x
  BEQ AdvancePlayerCandidatePage
  ASL
  TAY
  LDA.w #$0001
  STA.w $0400,y
AdvancePlayerCandidatePage:
  TXA
  CLC
  ADC.w #$0010
  TAX
  JML.l (ScanPlayerCandidateTerminator & $FFFF)
SelectNextOpeningCandidatePage:
  TXA
  AND.w #$0E00
  CLC
  ADC.w #$0200
  TAX
  CPX.w #$0F00
  BCC ScanPlayerCandidateTerminator
  JML.l (PublishPlayerSelectionMarkers & $FFFF)
BeginSelectedPlayerCandidateScan:
  LDX.w #$0000
ScanSelectedPlayerCandidate:
  LDA.l $7EE00E,x
  CMP.w #$FFFF
  BEQ SelectNextPlayerCandidatePage
  LDA.l $7EE000,x
  BEQ AdvanceSelectedPlayerCandidateRecord
  LDA.l $7EE00C,x
  BEQ AdvanceSelectedPlayerCandidateRecord
  ASL
  TAY
  LDA.w #$0001
  STA.w $0400,y
AdvanceSelectedPlayerCandidateRecord:
  TXA
  CLC
  ADC.w #$0010
  TAX
  JML.l (ScanSelectedPlayerCandidate & $FFFF)
SelectNextPlayerCandidatePage:
  TXA
  AND.w #$0E00
  CLC
  ADC.w #$0200
  TAX
  CPX.w #$0F00
  BCC ScanSelectedPlayerCandidate
  JML.l (PublishPlayerSelectionMarkers & $FFFF)
PublishPlayerSelectionMarkers:
  JSR.w (StagePlayerSelectionMarkers & $FFFF)
  PLP
  RTS

; Place and refresh the sprite markers associated with the selected cards.
StagePlayerSelectionMarkers:
  PHP
  REP #$20
  LDA.w #$0060
  STA.w $1B2E
  LDA.w #$006F
  STA.w $1B2C
  LDA.w #$007E
  STA.w $1B2A
  LDA.w #$008D
  STA.w $1B28
  LDA.w #$009C
  STA.w $1B26
  LDA.w #$00C9
  STA.w $1A28
  LDA.w #$00D1
  STA.w $1A26
  STA.w $1A2A
  STA.w $1A2C
  STA.w $1A2E
  LDA.w #$0030
  STA.w $1C26
  LDA.w #$0000
  STA.w $1C28
  STA.w $1C2A
  STA.w $1C2C
  STA.w $1C2E
  LDX.w #$0000
  LDA.w $0402
  ORA.w $0404
  ORA.w $0406
  ORA.w $0408
  BEQ StageFirstPlayerSelectionIcon
  LDA.w #$002F
  STA.w $1C28,x
  INX
  INX
StageFirstPlayerSelectionIcon:
  LDA.w #$00D1
  STA.w $1A28,x
  LDA.w $040A
  BEQ TestSecondPlayerSelectionIcon
  LDA.w #$002E
  STA.w $1C28,x
  INX
  INX
TestSecondPlayerSelectionIcon:
  LDA.w $040C
  BEQ TestThirdPlayerSelectionIcon
  LDA.w #$0020
  STA.w $1C28,x
  INX
  INX
TestThirdPlayerSelectionIcon:
  LDA.w $040E
  BEQ UploadPlayerSelectionIcons
  LDA.w #$001F
  STA.w $1C28,x
UploadPlayerSelectionIcons:
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  PLP
  RTS

; Fill the staged tilemap, then apply the strips for the selected slots.
BuildSelectedCardStripMap:
  PHP
  REP #$10
  REP #$20
  LDY.w #$0000
ClearNextSelectedCardStripWord:
  LDA.w #$3C00
  STA.w $1000,y
  INY
  INY
  CPY.w #$0080
  BCC ClearNextSelectedCardStripWord
  LDX.w #$0002
CheckSelectedCardStripSlot:
  LDA.w StagedSpriteYPositions & $FFFF,x
  AND.w #$8000
  BEQ AdvanceSelectedCardStripSlot
  LDA.w StagedSpriteLayoutIds & $FFFF,x
  BEQ AdvanceSelectedCardStripSlot
  PHX
  LDA.l SelectedCardStripPointers & $FFFF,x
  STA.b $10
  LDY.w #$0000
  LDA ($10),y
  TAX
  INY
  INY
  LDA ($10),y
  STA.w $1000,x
  INY
  INY
  INX
  INX
  LDA ($10),y
  STA.w $1000,x
  INY
  INY
  INX
  INX
  LDA ($10),y
  STA.w $1000,x
  INY
  INY
  INX
  INX
  LDA ($10),y
  STA.w $1000,x
  INY
  INY
  INX
  INX
  LDA ($10),y
  STA.w $1000,x
  INY
  INY
  INX
  INX
  LDA ($10),y
  STA.w $1000,x
  PLX
AdvanceSelectedCardStripSlot:
  INX
  INX
  CPX.w #$001C
  BCS QueueSelectedCardStripUpload
  JML.l (CheckSelectedCardStripSlot & $FFFF)
QueueSelectedCardStripUpload:
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  LDA.w #$0001
  STA.w $028A
  JSR.w (UploadQueuedCardTileStrip & $FFFF)
  ; Both masks leave Y at $006A regardless of the first span sum.
  LDA.w BootSpanChecksums & $FFFF
  AND.w #$FF00
  CLC
  ADC.w #$006A
  AND.w #$00FF
  TAY
CheckEvenBootChecksumAfterStripUpload:
  LDX.w BootEvenSpanChecksum & $FFFF
  CPX.w #$250F
  BEQ ReturnFromSelectedCardStripBuild
  LDA.w NmiFrameCounter & $FFFF
  STA.w (OptionalPpuSetupFlag - $006A) & $FFFF,y
ReturnFromSelectedCardStripBuild:
  PLP
  RTS
; Bank-relative tile-strip pointers indexed by the selected card slot.
SelectedCardStripPointers:
  dw $0000, SelectedCardSlot01Strip & $FFFF, SelectedCardSlot02Strip & $FFFF, SelectedCardSlot03Strip & $FFFF
  dw SelectedCardSlot04Strip & $FFFF, SelectedCardSlot05Strip & $FFFF, SelectedCardSlot06Strip & $FFFF, SelectedCardSlot07Strip & $FFFF
  dw SelectedCardSlot08Strip & $FFFF, SelectedCardSlot09Strip & $FFFF, SelectedCardSlot10Strip & $FFFF, SelectedCardSlot11Strip & $FFFF
  dw SelectedCardSlot12Strip & $FFFF, SelectedCardSlot13Strip & $FFFF, $0000

; Each strip starts with a byte offset into $1000 followed by BG tilemap words.
SelectedCardStrips:
dataStruct SelectedCardSlot01Strip: SelectedCardStrip, { wram_byte_offset = $0000, tile_words = [$04A3, $04A4, $04A4, $04A4, $04A4, $04A5, $0004, $0004, $0004, $0004, $0005] }
dataStruct SelectedCardSlot03Strip: SelectedCardStrip, { wram_byte_offset = $0006, tile_words = [$04A3, $04A4, $04A4, $04A4, $04A4, $04A5, $0004, $0004, $0004, $0004, $0005] }
dataStruct SelectedCardSlot05Strip: SelectedCardStrip, { wram_byte_offset = $000C, tile_words = [$04A3, $04A4, $04A4, $04A4, $04A4, $04A5, $0004, $0004, $0004, $0004, $0005] }
dataStruct SelectedCardSlot07Strip: SelectedCardStrip, { wram_byte_offset = $0012, tile_words = [$04A3, $04A4, $04A4, $04A4, $04A4, $04A5, $0004, $0004, $0004, $0004, $0005] }
dataStruct SelectedCardSlot09Strip: SelectedCardStrip, { wram_byte_offset = $0018, tile_words = [$04A3, $04A4, $04A4, $04A4, $04A4, $04A5, $0004, $0004, $0004, $0004, $0005] }
dataStruct SelectedCardSlot11Strip: SelectedCardStrip, { wram_byte_offset = $001E, tile_words = [$04A3, $04A4, $04A4, $04A4, $04A4, $04A5, $0004, $0004, $0004, $0004, $0005] }
dataStruct SelectedCardSlot13Strip: SelectedCardStrip, { wram_byte_offset = $0024, tile_words = [$04A3, $04A4, $04A4, $04A4, $04A4, $04A5, $0004, $0004, $0004, $0004, $0005] }
dataStruct SelectedCardSlot02Strip: SelectedCardStrip, { wram_byte_offset = $0004, tile_words = [$04A4, $04A4, $04A4, $04A4, $04A4, $04AD, $0004, $0004, $0004, $0004, $000E] }
dataStruct SelectedCardSlot04Strip: SelectedCardStrip, { wram_byte_offset = $000A, tile_words = [$04A4, $04A4, $04A4, $04A4, $04A4, $04AD, $0004, $0004, $0004, $0004, $000E] }
dataStruct SelectedCardSlot06Strip: SelectedCardStrip, { wram_byte_offset = $0010, tile_words = [$04A4, $04A4, $04A4, $04A4, $04A4, $04AD, $0004, $0004, $0004, $0004, $000E] }
dataStruct SelectedCardSlot08Strip: SelectedCardStrip, { wram_byte_offset = $0016, tile_words = [$04A4, $04A4, $04A4, $04A4, $04A4, $04AD, $0004, $0004, $0004, $0004, $000E] }
dataStruct SelectedCardSlot10Strip: SelectedCardStrip, { wram_byte_offset = $001C, tile_words = [$04A4, $04A4, $04A4, $04A4, $04A4, $04AD, $0004, $0004, $0004, $0004, $000E] }
dataStruct SelectedCardSlot12Strip: SelectedCardStrip, { wram_byte_offset = $0022, tile_words = [$04A4, $04A4, $04A4, $04A4, $04A4, $04AD, $0004, $0004, $0004, $0004, $000E] }

; Apply cursor directions to the staged scene-position words at $1200 and $1300.
AdjustStagedSceneOffsets:
  PHP
  REP #$20
  LDX.w #$0000
  LDY.w Joypad1Held & $FFFF
  BEQ ReturnFromSceneOffsetInput
  CPY.w #$0800
  BNE CheckSceneOffsetDown
  DEC.w StagedSpriteYPositions & $FFFF,x
CheckSceneOffsetDown:
  CPY.w #$0400
  BNE CheckSceneOffsetLeft
  INC.w StagedSpriteYPositions & $FFFF,x
CheckSceneOffsetLeft:
  CPY.w #$0200
  BNE CheckSceneOffsetRight
  DEC.w StagedSpriteXPositions & $FFFF,x
CheckSceneOffsetRight:
  CPY.w #$0100
  BNE ReturnFromSceneOffsetInput
  INC.w StagedSpriteXPositions & $FFFF,x
ReturnFromSceneOffsetInput:
  PLP
  RTS

; Use the held controller state and repeat delay to move the card cursor.
HandleCardCursorInput:
  PHP
  REP #$20
  LDA.w $0276
  BEQ CheckHeldCardCursorDirection
  DEC.w $0276
  LDA.w $0276
  CMP.w #$0001
  BCS SkipCardCursorWhileRepeating
CheckHeldCardCursorDirection:
  LDX.w Joypad1Held & $FFFF
  BEQ SkipCardCursorWhileRepeating
  CPX.w #$0100
  BNE CheckCardCursorLeft
  INC.w $0272
  INC.w $0272
  LDA.w $0272
  CMP.w $0274
  BCC ReadCardCursorRepeatState
  STZ.w $0272
  BRA ReadCardCursorRepeatState
SkipCardCursorWhileRepeating:
  JML.l (ReturnFromHeldCursorRepeat & $FFFF)
CheckCardCursorLeft:
  CPX.w #$0200
  BNE ReturnFromHeldCursorRepeat
  DEC.w $0272
  DEC.w $0272
  BPL ReadCardCursorRepeatState
  LDA.w $0274
  DEC
  DEC
  STA.w $0272
ReadCardCursorRepeatState:
  LDA.w $0276
  BEQ StartCardCursorRepeatDelay

; Use a four-tick repeat delay when the card cursor is already repeating.
ShortenHeldCardCursorRepeat:
  LDA.w #$0004
  STA.w $0276
  JML.l (QueuePlayerCardCursorSound & $FFFF)
StartCardCursorRepeatDelay:
  LDA.w #$0007
  STA.w $0276
QueuePlayerCardCursorSound:
  LDX.w #$001C
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  LDY.w $0272
  INY
  INY
  LDA.w CardCursorXPositions & $FFFF,y
  STA.w StagedSpriteXPositions & $FFFF
  LDA.w #$00D0
  STA.w StagedSpriteYPositions & $FFFF
  WAI
  WAI
ReturnFromHeldCursorRepeat:
  PLP
  RTS
; Horizontal pixel positions indexed by the card cursor word offset.
CardCursorXPositions:
  dw $0004, $0014, $0020, $002C, $0038, $0044, $0050, $005C
  dw $0068, $0074, $0080, $008C, $0098, $00A4

; On the A press edge, use the cursor to select or deselect that card.
ToggleCardSelection:
  PHP
  REP #$20
  LDA.w Joypad1PressEdges & $FFFF
  AND.w #$0080
  BEQ UpdateFramePhaseAfterSelectionCheck
  LDY.w $0272
  INY
  INY
  LDA.w StagedSpriteYPositions & $FFFF,y
  EOR.w #$8000
  STA.w StagedSpriteYPositions & $FFFF,y
  AND.w #$8000
  BEQ RestoreDeselectedCard
  ORA.w #$00A7
  STA.w StagedSpriteYPositions & $FFFF,y
  BRA QueueCardDeselectionSound

; Restore the unselected card attributes when A toggles the selection off.
RestoreDeselectedCard:
  ORA.w #$00AF
  STA.w StagedSpriteYPositions & $FFFF,y
QueueCardDeselectionSound:
  LDX.w #$0007
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  LDA.w #$000F
  STA.w StagedSpriteLayoutIds & $FFFF
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (BuildSelectedCardStripMap & $FFFF)
  LDA.w #$000E
  STA.w StagedSpriteLayoutIds & $FFFF
  WAI
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
UpdateFramePhaseAfterSelectionCheck:
  JSR.w (CheckFramePhaseIntegrityWord & $FFFF)
  PLP
  RTS

; Advance the mosaic size nibble by one on an R-only press edge.
CycleMosaicSizeOnR:
  PHP
  SEP #$20
  LDX.w Joypad1PressEdges & $FFFF
  CPX.w #$0010
  BNE ReturnFromMosaicSizeInput
  LDA.w $0270
  CLC
  ADC.b #$10
  STA.w MOSAIC
  STA.w $0270
ReturnFromMosaicSizeInput:
  PLP
  RTS

; Require the entire newly pressed word to equal $1000 before showing the pause overlay.
PauseCardTableOnStart:
  PHP
  REP #$20
  LDX.w Joypad1PressEdges & $FFFF
  CPX.w #$1000
  BNE ReturnFromPauseExitCheck
  SEP #$20
  WAI
  LDX.w #$6260
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #ControllerHelpMap & $FFFF
  STX.w A1T0L
  LDA.b #$01
  STA.w A1B0
  LDX.w #$0200
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  REP #$20
PollCardTablePauseInput:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)

; Wait for a second Start-only edge to restore the table.
CheckPauseExitPress:
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$1000
  BNE PollCardTablePauseInput
  SEP #$20
  WAI
  LDX.w #$6260
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$BC10
  STX.w A1T0L
  LDA.b #$01
  STA.w A1B0
  LDX.w #$0200
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  REP #$20
  JSR.w (BuildSelectedCardStripMap & $FFFF)
ReturnFromPauseExitCheck:
  PLP
  RTS

; Poll frame, audio and marker logic until a Select edge, then return within the bank.
WaitForSelectNear:
  PHP
  REP #$20
PollSelectForNearReturn:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSL.l (MoveInspectionWorkRamIndex & $7FFFFF)
  JSR.w (StageCardRecordsInHighWorkRam & $FFFF)
  JSR.w (DispatchSeatMarkerButtons & $FFFF)
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$2000
  BNE PollSelectForNearReturn
  PLP
  RTS

; Provide the same Select loop to a long caller.
WaitForSelectLong:
  PHP
  REP #$20
PollSelectForLongReturn:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSL.l (MoveInspectionWorkRamIndex & $7FFFFF)
  JSR.w (StageCardRecordsInHighWorkRam & $FFFF)
  JSR.w (DispatchSeatMarkerButtons & $FFFF)
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$2000
  BNE PollSelectForLongReturn
  PLP
  RTL

; Set $7E:FEF0 before entering the Select loop with a near return.
WaitForSelectWithModeFlag:
  PHP
  REP #$20
  LDA.w #$0001
  STA.l $7EFEF0
PollSelectWithInspectionMode:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSL.l (MoveInspectionWorkRamIndex & $7FFFFF)
  JSR.w (StageCardRecordsInHighWorkRam & $FFFF)
  JSR.w (DispatchSeatMarkerButtons & $FFFF)
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$2000
  BNE PollSelectWithInspectionMode
  PLP
  RTS

; Force blank before setting mode 1, background and sprite bases, windows, and color math.
InitializeBootPpu:
  PHP
  SEP #$20
  LDA.b #$80
  STA.w INIDISP
  LDA.b #$09
  STA.w BGMODE
  LDA.b #$00
  STA.w SETINI
  LDA.b #$60
  STA.w OBJSEL
  LDA.b #$22
  STA.w BG12NBA
  LDA.b #$22
  STA.w BG34NBA
  LDA.b #$60
  STA.w MOSAIC
  LDA.b #$60
  STA.w BG1SC
  LDA.b #$70
  STA.w BG2SC
  LDA.b #$78
  STA.w BG3SC
  LDA.b #$F3
  STA.w TM
  LDA.b #$37
  STA.w TS
  LDA.b #$07
  STA.w TMW
  LDA.b #$03
  STA.w TSW
  LDA.b #$00
  STA.w CGWSEL
  LDA.b #$00
  STA.w CGADSUB
  LDA.b #$00
  STA.w W12SEL
  LDA.b #$00
  STA.w W34SEL
  LDA.b #$F0
  STA.w WOBJSEL
  LDA.b #$FF
  STA.w WH0
  STZ.w WH1
  STA.w WH2
  STZ.w WH3
  LDA.b #$00
  STA.w WBGLOG
  LDA.b #$00
  STA.w WOBJLOG
  LDA.b #$13
  STA.w TS
  LDA.b #$02
  STA.w CGWSEL
  LDA.b #$44
  STA.w CGADSUB
  LDA.b #$E0
  STA.w COLDATA
  PLP
  RTS

; Suspend the CPU until an interrupt wakes it, then return to the caller.
WaitForInterrupt:
  WAI
  RTS

; Compute the newly pressed bits for both pads from the current and previous held states.
UpdateJoypadPressEdges:
  PHP
  REP #$20
  LDA.w Joypad1Sample & $FFFF
  STA.w $0258
  EOR.w Joypad1Held & $FFFF
  AND.w $0258
  STA.w Joypad1PressEdges & $FFFF
  LDA.w $0258
  STA.w Joypad1Held & $FFFF
  LDA.w Joypad2Sample & $FFFF
  STA.w $0258
  EOR.w Joypad2Held & $FFFF
  AND.w $0258
  STA.w Joypad2PressEdges & $FFFF
  LDA.w $0258
  STA.w Joypad2Held & $FFFF
  PLP
  RTS

; Wait for the hardware auto-read to finish before copying JOY1 and JOY2 to WRAM.
ReadAutoJoypads:
  PHP
  REP #$20
WaitForAutoJoypadRead:
  LDA.w $4212
  AND.w #$0001
  BNE WaitForAutoJoypadRead
  LDA.w $4218
  STA.w Joypad1Sample & $FFFF
  LDA.w $421A
  STA.w Joypad2Sample & $FFFF
  PLP
  RTS

; When bit 8 is set in both frame counters, check the ROM sample saved when entering the rules menu.
CheckFramePhaseIntegrityWord:
  LDA.w NmiFrameCounter & $FFFF
  AND.w NmiFrameAccumulator & $FFFF
  AND.w #$0100
  BEQ ReturnFromFramePhaseWorkUpdate
  CLC
  ADC.w #$006A
  AND.w #$00FF
  TAY
  LDA.w RulesEntryFrameCheckWord & $FFFF
  CMP.w #$4198
  BEQ ReturnFromFramePhaseWorkUpdate
  LDA.w NmiFrameCounter & $FFFF
  STA.w (OptionalPpuSetupFlag - $006A) & $FFFF,y
  ; This helper entered through JSR without PHP. PLP consumes part of its return address.
  PLP
ReturnFromFramePhaseWorkUpdate:
  RTS

; Preserve CPU state, update frame counters, and service display and controller work during NMI.
NmiHandler:
  PHP
  REP #$20
  PHA
  PHB
  PHD
  PHX
  PHY
  INC.w NmiFrameCounter & $FFFF
  INC.w SceneFrameCounter & $FFFF
  INC.w TurnFrameCounter & $FFFF
  LDA.w NmiFrameAccumulator & $FFFF
  CLC
  ADC.w #$0007
  STA.w NmiFrameAccumulator & $FFFF
  LDA.w SuspendNmiDisplayServices & $FFFF
  BNE RestoreCpuAfterNmi
  LDA.w StagedSceneTilesUploadPhase & $FFFF
  BEQ RunNmiDisplayServices
  JSR.w (UploadStagedSceneTilesInTwoPhases & $FFFF)
  JML.l (RestoreCpuAfterNmi & $FFFF)
RunNmiDisplayServices:
  JSR.w (UploadShadowOam & $FFFF)
  JSR.w (WriteQueuedCardMap & $FFFF)
  JSR.w (AdvanceMenuPaletteCycle & $FFFF)
  JSR.w (AdvanceVictoryPaletteCycle & $FFFF)
  JSR.w (UploadQueuedMapStrip & $FFFF)
  JSR.w (ServiceSingleCgramColorQueue & $FFFF)
  JSR.w (AdvanceMagicMenuPaletteCycle & $FFFF)
  JSR.w (WriteQueuedBgScroll & $FFFF)
  JSR.w (ServiceQueuedWorkRamTilemap & $FFFF)
  JSR.w (ReadAutoJoypads & $FFFF)
  JSR.w (AdvancePortraitAnimationFrames & $FFFF)
  JSR.w (UploadChangedPortraitFrames & $FFFF)
RestoreCpuAfterNmi:
  SEP #$20
  LDA.b #$81
  STA.w NMITIMEN
  REP #$20
  PLY
  PLX
  PLD
  PLB
  PLA
  PLP

; Return immediately from IRQ or BRK without servicing a device.
IrqHandler:
  RTI

; Step scheduled frame offsets and request uploads only when the frame slot changes.
AdvancePortraitAnimationFrames:
  PHP
  REP #$20
  LDA.w PortraitAnimationEnabled & $FFFF
  BEQ ReturnFromPortraitFrameAdvance
  LDA.w NmiFrameCounter & $FFFF
  AND.w #$001F
  BEQ AdvancePlayerPortraitSchedule
  CMP.w #$0002
  BEQ AdvanceFirstOpponentPortraitSchedule
  CMP.w #$0004
  BEQ DispatchSecondOpponentPortraitAdvance
  CMP.w #$0006
  BEQ DispatchThirdOpponentPortraitAdvance
ReturnFromPortraitFrameAdvance:
  PLP
  RTS
DispatchSecondOpponentPortraitAdvance:
  JML.l (AdvanceSecondOpponentPortrait & $FFFF)
DispatchThirdOpponentPortraitAdvance:
  JML.l (AdvanceThirdOpponentPortrait & $FFFF)
AdvancePlayerPortraitSchedule:
  LDA.w PortraitScheduleOffsetsBySeat & $FFFF
  BEQ CachePlayerPortraitFrame
  CLC
  ADC.w #$0002
  STA.w PortraitScheduleOffsetsBySeat & $FFFF
  AND.w #$000F
  BNE ReadPlayerPortraitScheduleSlot
  LDA.w #$0000
  STA.w PortraitScheduleOffsetsBySeat & $FFFF
ReadPlayerPortraitScheduleSlot:
  LDX.w PortraitScheduleOffsetsBySeat & $FFFF
  LDA.l PortraitAnimationFrameSlots & $FFFF,x
  STA.w PortraitFrameSlotsBySeat & $FFFF
  LDA.w PortraitFrameSlotsBySeat & $FFFF
  CMP.w LastPortraitFrameSlotsBySeat & $FFFF
  BEQ CachePlayerPortraitFrame
  LDA.w #$0001
  TSB.w PortraitFrameUploadMask & $FFFF
CachePlayerPortraitFrame:
  LDA.w PortraitFrameSlotsBySeat & $FFFF
  STA.w LastPortraitFrameSlotsBySeat & $FFFF
  PLP
  RTS
AdvanceFirstOpponentPortraitSchedule:
  LDA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
  BEQ CacheFirstOpponentPortraitFrame
  CLC
  ADC.w #$0002
  STA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
  AND.w #$000F
  BNE ReadFirstOpponentPortraitScheduleGroup
  LDA.w #$0000
  STA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
ReadFirstOpponentPortraitScheduleGroup:
  LDA.w $032C
  ASL
  TAX
  LDA.l PortraitAnimationGroupOffsets & $FFFF,x
  STA.w $025E
  LDA.w (PortraitScheduleOffsetsBySeat + $02) & $FFFF
  CLC
  ADC.w $025E
  TAX
  LDA.l PortraitAnimationFrameSlots & $FFFF,x
  STA.w (PortraitFrameSlotsBySeat + $02) & $FFFF
  LDA.w (PortraitFrameSlotsBySeat + $02) & $FFFF
  CMP.w (LastPortraitFrameSlotsBySeat + $02) & $FFFF
  BEQ CacheFirstOpponentPortraitFrame
  LDA.w #$0002
  TSB.w PortraitFrameUploadMask & $FFFF
CacheFirstOpponentPortraitFrame:
  LDA.w (PortraitFrameSlotsBySeat + $02) & $FFFF
  STA.w (LastPortraitFrameSlotsBySeat + $02) & $FFFF
  PLP
  RTS
AdvanceSecondOpponentPortrait:
  LDA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
  BEQ CacheSecondOpponentPortraitFrame
  CLC
  ADC.w #$0002
  STA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
  AND.w #$000F
  BNE ReadSecondOpponentPortraitScheduleGroup
  LDA.w #$0000
  STA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
ReadSecondOpponentPortraitScheduleGroup:
  LDA.w $032E
  ASL
  TAX
  LDA.l PortraitAnimationGroupOffsets & $FFFF,x
  STA.w $025E
  LDA.w (PortraitScheduleOffsetsBySeat + $04) & $FFFF
  CLC
  ADC.w $025E
  TAX
  LDA.l PortraitAnimationFrameSlots & $FFFF,x
  STA.w (PortraitFrameSlotsBySeat + $04) & $FFFF
  LDA.w (PortraitFrameSlotsBySeat + $04) & $FFFF
  CMP.w (LastPortraitFrameSlotsBySeat + $04) & $FFFF
  BEQ CacheSecondOpponentPortraitFrame
  LDA.w #$0004
  TSB.w PortraitFrameUploadMask & $FFFF

; Cache the selected slot even when an upload is already pending.
; The first-turn capture enters at $CA95 and reads $CA97 as the high byte of the load operand.
; Entering at +2 with a 16-bit accumulator decodes ORA $8D,S then LSR $03 before PLP.
; A redirected native trace verified the overlapping decode.
CacheSecondOpponentPortraitFrame:
  LDA.w (PortraitFrameSlotsBySeat + $04) & $FFFF
  STA.w (LastPortraitFrameSlotsBySeat + $04) & $FFFF
  PLP
  RTS
AdvanceThirdOpponentPortrait:
  LDA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
  BEQ CacheThirdOpponentPortraitFrame
  CLC
  ADC.w #$0002
  STA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
  AND.w #$000F
  BNE ReadThirdOpponentPortraitScheduleGroup
  LDA.w #$0000
  STA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
ReadThirdOpponentPortraitScheduleGroup:
  LDA.w $0330
  ASL
  TAX
  LDA.l PortraitAnimationGroupOffsets & $FFFF,x
  STA.w $025E
  LDA.w (PortraitScheduleOffsetsBySeat + $06) & $FFFF
  CLC
  ADC.w $025E
  TAX
  LDA.l PortraitAnimationFrameSlots & $FFFF,x
  STA.w (PortraitFrameSlotsBySeat + $06) & $FFFF
  LDA.w (PortraitFrameSlotsBySeat + $06) & $FFFF
  CMP.w (LastPortraitFrameSlotsBySeat + $06) & $FFFF
  BEQ CacheThirdOpponentPortraitFrame
  LDA.w #$0008
  TSB.w PortraitFrameUploadMask & $FFFF
CacheThirdOpponentPortraitFrame:
  LDA.w (PortraitFrameSlotsBySeat + $06) & $FFFF
  STA.w (LastPortraitFrameSlotsBySeat + $06) & $FFFF
  PLP
  RTS
; Byte offsets into PortraitAnimationFrameSlots, indexed by portrait ID.
PortraitAnimationGroupOffsets:
  dw $0000, $0050, $0050, $0050, $00A0, $0050, $00A0, $0050
  dw $00A0, $0050, $0050, $0050, $00A0

; Three groups of five sequences. Each row contains eight frame slots stepped every 32 VBlanks.
dataStruct PortraitAnimationFrameSlots: PortraitAnimationGroups, {
  groups = [
    { sequences = [
      { frame_slots = [$0000, $0001, $0000, $0001, $0000, $0001, $0000, $0001] },
      { frame_slots = [$0002, $0003, $0002, $0003, $0002, $0003, $0002, $0003] },
      { frame_slots = [$0000, $0005, $0000, $0005, $0000, $0005, $0000, $0005] },
      { frame_slots = [$0006, $0007, $0006, $0007, $0006, $0007, $0006, $0007] },
      { frame_slots = [$0008, $0009, $0008, $0009, $0008, $0009, $0008, $0009] },
    ] },
    { sequences = [
      { frame_slots = [$0000, $0001, $0000, $0001, $0000, $0001, $0000, $0001] },
      { frame_slots = [$0000, $0003, $0000, $0003, $0000, $0003, $0000, $0003] },
      { frame_slots = [$0000, $0005, $0000, $0005, $0000, $0005, $0000, $0005] },
      { frame_slots = [$0000, $0007, $0000, $0007, $0000, $0007, $0000, $0007] },
      { frame_slots = [$0000, $0009, $0000, $0009, $0000, $0009, $0000, $0009] },
    ] },
    { sequences = [
      { frame_slots = [$0000, $0001, $0000, $0001, $0000, $0001, $0000, $0001] },
      { frame_slots = [$0000, $0003, $0000, $0003, $0000, $0003, $0000, $0003] },
      { frame_slots = [$0000, $0005, $0000, $0005, $0000, $0005, $0000, $0005] },
      { frame_slots = [$0000, $0007, $0000, $0007, $0000, $0007, $0000, $0007] },
      { frame_slots = [$0008, $0009, $0008, $0009, $0008, $0009, $0008, $0009] },
    ] },
  ]
}

; Consume portrait update bits and transfer the selected frame data to the PPU.
UploadChangedPortraitFrames:
  PHP
  REP #$20
  LDA.w PortraitFrameUploadMask & $FFFF
  BEQ SkipEmptyPortraitUpload
  BIT.w #$0001
  BNE DispatchPlayerPortraitUpload
  BIT.w #$0002
  BNE DispatchFirstOpponentPortraitUpload
  BIT.w #$0004
  BNE DispatchSecondOpponentPortraitUpload
  BIT.w #$0008
  BNE DispatchThirdOpponentPortraitUpload
SkipEmptyPortraitUpload:
  JML.l (RestoreDataBankAfterPortraitUpload & $FFFF)
DispatchPlayerPortraitUpload:
  JML.l (SelectPlayerPortraitVram & $FFFF)
DispatchFirstOpponentPortraitUpload:
  JML.l (SelectFirstOpponentPortraitVram & $FFFF)
DispatchSecondOpponentPortraitUpload:
  JML.l (SelectSecondOpponentPortraitVram & $FFFF)
DispatchThirdOpponentPortraitUpload:
  JML.l (SelectThirdOpponentPortraitVram & $FFFF)
SelectPlayerPortraitVram:
  REP #$20
  LDA.w #$1717
  PHA
  PLB
  PLB
  LDX.w #$3000
  STX.w VMADDL
  LDA.w #$0001
  TRB.w PortraitFrameUploadMask & $FFFF
  LDX.w (PortraitFramePointerTable & $FFFF)
  STX.b $20
  LDX.w #$0017
  STX.b $22
  LDA.w PortraitFrameSlotsBySeat & $FFFF
  ASL
  ASL
  TAY
  JML.l (ResolveAndDmaPortraitFrame & $FFFF)
SelectFirstOpponentPortraitVram:
  REP #$20
  LDA.w #$1717
  PHA
  PLB
  PLB
  LDX.w #$3400
  STX.w VMADDL
  LDA.w #$0002
  TRB.w PortraitFrameUploadMask & $FFFF
  LDA.w $032C
  BEQ SkipUnselectedOpponentPortraitUpload
  ASL
  TAY
  LDA.w (PortraitFramePointerTable & $FFFF),y
  STA.b $20
  LDA.w #$0017
  STA.b $22
  LDA.w (PortraitFrameSlotsBySeat + $02) & $FFFF
  ASL
  ASL
  TAY
  JML.l (ResolveAndDmaPortraitFrame & $FFFF)
SelectSecondOpponentPortraitVram:
  REP #$20
  LDA.w #$1717
  PHA
  PLB
  PLB
  LDX.w #$3800
  STX.w VMADDL
  LDA.w #$0004
  TRB.w PortraitFrameUploadMask & $FFFF
  LDA.w $032E
  BEQ SkipUnselectedOpponentPortraitUpload
  ASL
  TAY
  LDA.w (PortraitFramePointerTable & $FFFF),y
  STA.b $20
  LDA.w #$0017
  STA.b $22
  LDA.w (PortraitFrameSlotsBySeat + $04) & $FFFF
  ASL
  ASL
  TAY
  JML.l (ResolveAndDmaPortraitFrame & $FFFF)
; The request bit was consumed before checking the portrait ID. ID zero has no opponent frame.
SkipUnselectedOpponentPortraitUpload:
  JML.l (RestoreDataBankAfterPortraitUpload & $FFFF)
SelectThirdOpponentPortraitVram:
  REP #$20
  LDA.w #$1717
  PHA
  PLB
  PLB
  LDX.w #$3C00
  STX.w VMADDL
  LDA.w #$0008
  TRB.w PortraitFrameUploadMask & $FFFF
  LDA.w $0330
  BEQ SkipUnselectedOpponentPortraitUpload
  ASL
  TAY
  LDA.w (PortraitFramePointerTable & $FFFF),y
  STA.b $20
  LDA.w #$0017
  STA.b $22
  LDA.w (PortraitFrameSlotsBySeat + $06) & $FFFF
  ASL
  ASL
  TAY
; Y indexes the four-byte frame slot. The packet length precedes its planar payload.
ResolveAndDmaPortraitFrame:
  LDA [$20],y
  STA.b $24
  INY
  INY
  LDA [$20],y
  STA.b $26
  LDA [$24]
  STA.w $0326
  INC.b $24
  INC.b $24
  SEP #$20
  LDX.w #$1801
  STX.w DMAP0
  LDX.b $24
  STX.w A1T0L
  LDA.b $26
  STA.w A1B0
  LDX.w $0326
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
RestoreDataBankAfterPortraitUpload:
  REP #$20
  LDA.w #$0000
  PHA
  PLB
  PLB
  PLP
  RTS

; Use the controller to change the rotation step, then restore the BG scroll registers.
AdjustBgScrollAndRotation:
  PHP
  SEP #$20
  LDX.w #$0020
  STX.w $0262
CheckRotationIncrementInput:
  JSR.w (WaitForInterrupt & $FFFF)
  LDX.w Joypad1PressEdges & $FFFF
  CPX.w #$2010
  BNE CheckRotationDecrementInput
  LDA.w $0262
  CMP.b #$3F
  BCS RefreshRotationOffsetsAfterInput
  INC.w $0262
  BRA RefreshRotationOffsetsAfterInput
CheckRotationDecrementInput:
  CPX.w #$2020
  BNE RefreshRotationOffsetsAfterInput
  LDA.w $0262
  CMP.b #$00
  BEQ RefreshRotationOffsetsAfterInput
  DEC.w $0262
RefreshRotationOffsetsAfterInput:
  JSR.w (StageRotatedBgScrollOffsets & $FFFF)
  REP #$20
  LDA.w Joypad1PressEdges & $FFFF
  AND.w #$2030
  SEP #$20
  BEQ StartRotationMapTransfer
  BRA CheckRotationIncrementInput
StartRotationMapTransfer:
  JSR.w (WaitForInterrupt & $FFFF)
  REP #$20
  PHB
  LDA.w #$0000
  STA.l $001040
  LDX.w #$1041
  LDY.w #$1042
  LDA.w #$107C
  MVN $00,$00
  PLB
  LDA.w $0232
  SEP #$20
  STA.w BG1VOFS
  XBA
  STA.w BG1VOFS
  XBA
  STA.w $2110
  XBA
  STA.w $2110
  PLP
  RTS

; Calculate the words at $1040 from the Mode 7 multiplication result.
StageRotatedBgScrollOffsets:
  PHP
  REP #$20
  LDA.w $0262
  SEP #$20
  STA.w BG1VOFS
  XBA
  STA.w BG1VOFS
  XBA
  STA.w $2110
  XBA
  STA.w $2110
  REP #$20
  LDA.w #$0020
  SEC
  SBC.w $0262
  ASL
  SEP #$20
  STA.w $211B
  XBA
  STA.w $211B
  LDX.w #$0000
  LDA.b #$01
  STA.w $0264
CalculateNextRotatedScrollPair:
  LDA.w $0264
  STA.w $211C
  REP #$20
  LDA.w $2134
  LSR
  LSR
  LSR
  LSR
  LSR
  CLC
  ADC.w $0262
  AND.w #$003F
  ORA.w #$6000
  STA.w $1040,x
  SEP #$20
  LDA.w $0264
  INC
  STA.w $0264
  INX
  INX
  CPX.w #$0040
  BCC CalculateNextRotatedScrollPair
  PLP
  RTS

; Configure channel 5 for two writes to BG1HOFS and stage its enable bit in $0268.
StageBg1HorizontalScrollHdma:
  PHP
  LDX.w #$0D02
  STX.w DMAP5
  REP #$20
  LDA.w Bg1ScrollHdmaPhase & $FFFF
  LSR
  LSR
  STA.w $0260
  ASL
  CLC
  ADC.w $0260
  CLC
  ADC.w #Bg1ScrollHdmaTable & $FFFF
  STA.w A1T5L
  SEP #$20
  LDA.b #$00
  STA.w A1B5
  LDA.b #$20
  ORA.w StagedHdmaEnableMask & $FFFF
  STA.w StagedHdmaEnableMask & $FFFF
  LDA.w Bg1ScrollHdmaPhase & $FFFF
  INC
  AND.b #$3F
  STA.w Bg1ScrollHdmaPhase & $FFFF
  PLP
  RTS

; Sixteen frame phases can start at any of these one-line BG1HOFS records.
dataStruct Bg1ScrollHdmaTable: Bg1ScrollPhaseTable, {
  phases = [
    { horizontal_offset = 0 },
    { horizontal_offset = 0 },
    { horizontal_offset = 1 },
    { horizontal_offset = 1 },
    { horizontal_offset = 1 },
    { horizontal_offset = 1 },
    { horizontal_offset = 1 },
    { horizontal_offset = 0 },
    { horizontal_offset = 0 },
    { horizontal_offset = 0 },
    { horizontal_offset = -1 },
    { horizontal_offset = -1 },
    { horizontal_offset = -1 },
    { horizontal_offset = -1 },
    { horizontal_offset = -1 },
    { horizontal_offset = 0 },
  ]
}

; The $E0 header carries 96 per-line words for direct mode 2.
dataStruct Bg1ScrollHdma96Lines: Bg1ScrollLines, {
  line_control = $E0,
  horizontal_offsets = [
    $0000, $0000, $0001, $0001, $0001, $0001, $0001, $0000,
    $0000, $0000, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $0000,
    $0000, $0000, $0001, $0001, $0001, $0001, $0001, $0000,
    $0000, $0000, $FFFF, $00FF, $0000, $0000, $FFFF, $FFFF,
    $FFFF, $FFFF, $FFFF, $0000, $0000, $0000, $0001, $0001,
    $0001, $0001, $0001, $0000, $0000, $0000, $FFFF, $FFFF,
    $FFFF, $FFFF, $FFFF, $0000, $0000, $0000, $0001, $0001,
    $0001, $0001, $0001, $0000, $0000, $0000, $FFFF, $FFFF,
    $FFFF, $FFFF, $FFFF, $0000, $0000, $0000, $0001, $0001,
    $0001, $0001, $0001, $0000, $0000, $0000, $FFFF, $FFFF,
    $FFFF, $FFFF, $FFFF, $0000, $0000, $0000, $0001, $0001,
    $0001, $0001, $0001, $0000, $0000, $0000, $FFFF, $FFFF,
  ]
}

; The $FF header carries the next 127 per-line words.
dataStruct Bg1ScrollHdma127Lines: Bg1ScrollLines, {
  line_control = $FF,
  horizontal_offsets = [
    $FFFF, $FFFF, $00FF, $FF00, $0000, $0000, $0001, $0001,
    $0001, $0001, $0001, $0000, $0000, $0000, $FFFF, $FFFF,
    $FFFF, $FFFF, $FFFF, $0000, $0000, $0000, $0001, $0001,
    $0001, $0001, $0001, $0000, $0000, $0000, $FFFF, $FFFF,
    $FFFF, $FFFF, $FFFF, $0000, $0000, $0000, $0001, $0001,
    $0001, $0001, $0001, $0000, $0000, $0000, $FFFF, $FFFF,
    $FFFF, $FFFF, $FFFF, $0000, $0000, $0000, $0001, $0001,
    $0001, $0001, $0001, $0000, $0000, $0000, $FFFF, $FFFF,
    $FFFF, $FFFF, $FFFF, $0000, $0000, $0000, $0001, $0001,
    $0001, $0001, $0001, $0000, $0000, $0000, $FFFF, $FFFF,
    $FFFF, $FFFF, $FFFF, $0000, $0000, $0000, $0001, $0001,
    $0001, $0001, $0001, $0000, $0000, $0000, $FFFF, $FFFF,
    $FFFF, $FFFF, $FFFF, $0000, $0000, $0000, $0001, $0001,
    $0001, $0001, $0001, $0000, $0000, $0000, $FFFF, $FFFF,
    $FFFF, $FFFF, $FFFF, $0000, $0000, $0000, $0001, $0001,
    $0001, $0001, $0001, $0000, $0000, $0000, $FFFF,
  ]
}

; The next header starts the next record. Its active-field consumer remains unverified.
Bg1ScrollHdmaTail:
  db $FF
  dw $FFFF, $FFFF, $FFFF, $00FF, $0000, $0000, $0000, $0000
  dw $0000, $0000

; Track IDs loaded by both card-table setup paths. The three choices repeat.
TableSetupTrackIds:
  db $16, $14, $13, $16, $14, $13, $16, $14, $13

; Set up the first card table's backgrounds and palettes after opponent selection.
InitializeCardTable:
  PHP
  REP #$20
  JSR.w (FadeOutAndForceBlank & $FFFF)
  SEP #$20
  LDA.b #$80
  STA.w VMAIN
  LDA.b #$22
  STA.w BG12NBA
  LDA.b #$60
  STA.w BG1SC
  LDA.b #$70
  STA.w BG2SC
  JSR.w (ClearSceneTransferWorkspace & $FFFF)
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (ResetScrollAndDisplayQueue & $FFFF)
  LDX.w $021A
  LDA.l TableSetupTrackIds & $FFFF,x
  STA.w $0630
  PHP
  JSR.w (ChangeSpcSequence & $FFFF)
  PLP
  LDA.b #$01
  PHA
  PLB
  LDX.w (CardTableScenePointers & $FFFF)
  STX.b $08
  LDA.l ((CardTableScenePointers + $2) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((CardTableScenePointers + $14) & $FFFF)
  STX.b $08
  LDA.l ((CardTableScenePointers + $16) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((CardTableScenePointers + $4) & $FFFF)
  STX.b $08
  LDA.l ((CardTableScenePointers + $6) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((CardTableScenePointers + $8) & $FFFF)
  STX.b $08
  LDA.l ((CardTableScenePointers + $A) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((CardTableScenePointers + $C) & $FFFF)
  STX.b $08
  LDA.l ((CardTableScenePointers + $E) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDY.w $0318
  LDX.w (CardTableOverlayPointers & $FFFF),y
  STX.b $08
  LDX.w ((CardTableOverlayPointers + $2) & $FFFF),y
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDY.w $0318
  LDX.w (CardTableBackdropPointers & $FFFF),y
  STX.b $08
  LDX.w ((CardTableBackdropPointers + $2) & $FFFF),y
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDY.w $0318
  LDX.w (CardTableObjVariantPointers & $FFFF),y
  STX.b $08
  LDX.w ((CardTableObjVariantPointers + $2) & $FFFF),y
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w #$000F
  STX.w PortraitFrameUploadMask & $FFFF
  LDX.w #$0000
  STX.w PortraitFrameSlotsBySeat & $FFFF
  STX.w (PortraitFrameSlotsBySeat + $02) & $FFFF
  STX.w (PortraitFrameSlotsBySeat + $04) & $FFFF
  STX.w (PortraitFrameSlotsBySeat + $06) & $FFFF
  JSR.w (UploadChangedPortraitFrames & $FFFF)
  JSR.w (UploadChangedPortraitFrames & $FFFF)
  JSR.w (UploadChangedPortraitFrames & $FFFF)
  JSR.w (UploadChangedPortraitFrames & $FFFF)
  LDX.w #$0101
  PHX
  PLB
  PLB
  REP #$20
  LDA.l ((CardTableScenePointers + $10) & $7FFFFF)
  STA.b $20
  LDA.l ((CardTableScenePointers + $12) & $7FFFFF)
  STA.b $22
  LDY.w #$0000
  LDX.w #$0000
CopyNextInitialTablePaletteColor:
  LDA [$20],y
  STA.l $7FE000,x
  INY
  INY
  INX
  INX
  CPY.w #$0200
  BCC CopyNextInitialTablePaletteColor
  LDY.w $0318
  LDA.w (CardTablePalettePointers & $FFFF),y
  STA.b $20
  LDA.w ((CardTablePalettePointers + $2) & $FFFF),y
  STA.b $22
  LDY.w #$0000
  LDX.w #$0000
CopyNextInitialTableVariantColor:
  LDA [$20],y
  STA.l $7FE0E0,x
  STA.l $7FE1E0,x
  INX
  INX
  INY
  INY
  CPY.w #$0020
  BCC CopyNextInitialTableVariantColor
  JSR.w (StageFirstOpponentPalette & $FFFF)
  JSR.w (StageSecondOpponentPalette & $FFFF)
  JSR.w (StageThirdOpponentPalette & $FFFF)
  JSR.w (UploadScenePalette & $FFFF)
  LDX.w #$0000
  PHA
  PLB
  PLB
  REP #$20
  LDA.w #$001A
  STA.w $0274
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (EnableNmiAndFadeIn & $FFFF)
  LDX.w #$0001
  STX.w PortraitAnimationEnabled & $FFFF
  PLP
  RTS

; Populate staged hands and portrait state after the display fades down.
StageTableHandsAndPortraits:
  PHP
  REP #$20
  JSR.w (FadeOutAndForceBlank & $FFFF)
  LDX.w #$0000
CopyNextHandCardToTableLayout:
  LDA.w SeatHandRecords & $FFFF,x
  STA.w $1402,x
  INX
  INX
  CPX.w #$001A
  BCC CopyNextHandCardToTableLayout
  SEP #$20
  LDA.b #$80
  STA.w VMAIN
  LDA.b #$22
  STA.w BG12NBA
  LDA.b #$60
  STA.w BG1SC
  LDA.b #$70
  STA.w BG2SC
  JSR.w (ClearSceneTransferWorkspace & $FFFF)
  JSR.w (ResetScrollAndDisplayQueue & $FFFF)
  LDX.w $021A
  LDA.l TableSetupTrackIds & $FFFF,x
  STA.w $0630
  PHP
  JSR.w (ChangeSpcSequence & $FFFF)
  PLP
  LDA.b #$01
  PHA
  PLB
  LDX.w (CardTableScenePointers & $FFFF)
  STX.b $08
  LDA.l ((CardTableScenePointers + $2) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((CardTableScenePointers + $14) & $FFFF)
  STX.b $08
  LDA.l ((CardTableScenePointers + $16) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((CardTableScenePointers + $4) & $FFFF)
  STX.b $08
  LDA.l ((CardTableScenePointers + $6) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((CardTableScenePointers + $8) & $FFFF)
  STX.b $08
  LDA.l ((CardTableScenePointers + $A) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((CardTableScenePointers + $C) & $FFFF)
  STX.b $08
  LDA.l ((CardTableScenePointers + $E) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDY.w $0318
  LDX.w (CardTableOverlayPointers & $FFFF),y
  STX.b $08
  LDX.w ((CardTableOverlayPointers + $2) & $FFFF),y
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDY.w $0318
  LDX.w (CardTableBackdropPointers & $FFFF),y
  STX.b $08
  LDX.w ((CardTableBackdropPointers + $2) & $FFFF),y
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDY.w $0318
  LDX.w (CardTableObjVariantPointers & $FFFF),y
  STX.b $08
  LDX.w ((CardTableObjVariantPointers + $2) & $FFFF),y
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w #$000F
  STX.w PortraitFrameUploadMask & $FFFF
  LDX.w #$0000
  STX.w PortraitFrameSlotsBySeat & $FFFF
  STX.w (PortraitFrameSlotsBySeat + $02) & $FFFF
  STX.w (PortraitFrameSlotsBySeat + $04) & $FFFF
  STX.w (PortraitFrameSlotsBySeat + $06) & $FFFF
  JSR.w (UploadChangedPortraitFrames & $FFFF)
  JSR.w (UploadChangedPortraitFrames & $FFFF)
  JSR.w (UploadChangedPortraitFrames & $FFFF)
  JSR.w (UploadChangedPortraitFrames & $FFFF)
  LDX.w #$0101
  PHX
  PLB
  PLB
  REP #$20
  LDA.l ((CardTableScenePointers + $10) & $7FFFFF)
  STA.b $20
  LDA.l ((CardTableScenePointers + $12) & $7FFFFF)
  STA.b $22
  LDY.w #$0000
  LDX.w #$0000
CopyNextStagedTablePaletteColor:
  LDA [$20],y
  STA.l $7FE000,x
  INY
  INY
  INX
  INX
  CPY.w #$0200
  BCC CopyNextStagedTablePaletteColor
  LDY.w $0318
  LDA.w (CardTablePalettePointers & $FFFF),y
  STA.b $20
  LDA.w ((CardTablePalettePointers + $2) & $FFFF),y
  STA.b $22
  LDY.w #$0000
  LDX.w #$0000
CopyNextStagedTableVariantColor:
  LDA [$20],y
  STA.l $7FE0E0,x
  STA.l $7FE1E0,x
  INX
  INX
  INY
  INY
  CPY.w #$0020
  BCC CopyNextStagedTableVariantColor
  JSR.w (StageFirstOpponentPalette & $FFFF)
  JSR.w (StageSecondOpponentPalette & $FFFF)
  JSR.w (StageThirdOpponentPalette & $FFFF)
  JSR.w (UploadScenePalette & $FFFF)
  LDX.w #$0000
  PHA
  PLB
  PLB
  REP #$20
  LDA.w #$001A
  STA.w $0274
  STA.w $027A
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (EnableNmiAndFadeIn & $FFFF)
  PLP
  RTS

; Clear the bank-$7F scene staging buffer.
ClearSceneTransferWorkspace:
  PHP
  REP #$20
  LDX.w #$0000
  LDA.w #$0000
ClearNextSceneTransferWord:
  STA.l $7F0000,x
  INX
  INX
  CPX.w #$F000
  BCC ClearNextSceneTransferWord
  LDX.w #$0000
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0000
  STX.w A1T0L
  LDA.w #$007F
  STA.w A1B0
  LDX.w #$FF00
  STX.w DAS0L
  LDA.w #$0001
  STA.w MDMAEN
  PLP
  RTS

; Copy the selected portrait’s 16 colors to the scene palette buffer at $7F:E060.
StageFirstOpponentPalette:
  PHP
  REP #$20
  LDA.w $032C
  ASL
  ASL
  TAX
  LDA.l (OpponentPortraitPalettePointers & $7FFFFF),x
  STA.b $20
  LDA.l ((OpponentPortraitPalettePointers + $2) & $7FFFFF),x
  STA.b $22
  LDY.w #$0000
  LDX.w #$0000
CopyNextFirstOpponentPaletteColor:
  LDA [$20],y
  STA.l $7FE060,x
  INX
  INX
  INY
  INY
  CPY.w #$0020
  BCC CopyNextFirstOpponentPaletteColor
  PLP
  RTS

; Copy the selected portrait’s 16 colors to the scene palette buffer at $7F:E080.
StageSecondOpponentPalette:
  PHP
  REP #$20
  LDA.w $032E
  ASL
  ASL
  TAX
  LDA.l (OpponentPortraitPalettePointers & $7FFFFF),x
  STA.b $20
  LDA.l ((OpponentPortraitPalettePointers + $2) & $7FFFFF),x
  STA.b $22
  LDY.w #$0000
  LDX.w #$0000
CopyNextSecondOpponentPaletteColor:
  LDA [$20],y
  STA.l $7FE080,x
  INX
  INX
  INY
  INY
  CPY.w #$0020
  BCC CopyNextSecondOpponentPaletteColor
  PLP
  RTS

; Copy the selected portrait’s 16 colors to the scene palette buffer at $7F:E0A0.
StageThirdOpponentPalette:
  PHP
  REP #$20
  LDA.w $0330
  ASL
  ASL
  TAX
  LDA.l (OpponentPortraitPalettePointers & $7FFFFF),x
  STA.b $20
  LDA.l ((OpponentPortraitPalettePointers + $2) & $7FFFFF),x
  STA.b $22
  LDY.w #$0000
  LDX.w #$0000
CopyNextThirdOpponentPaletteColor:
  LDA [$20],y
  STA.l $7FE0A0,x
  INX
  INX
  INY
  INY
  CPY.w #$0020
  BCC CopyNextThirdOpponentPaletteColor
  PLP
  RTS

; DMA the 512-byte scene palette buffer from $7F:E000 to CGRAM starting at color zero.
UploadScenePalette:
  PHP
  SEP #$20
  LDA.b #$00
  STA.w CGADD
  LDX.w #$2202
  STX.w DMAP0
  LDX.w #$E000
  STX.w A1T0L
  LDA.b #$7F
  STA.w A1B0
  LDX.w #$0200
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  PLP
  RTS

; Lay out twelve cards and run until the attempts or the unmatched cards are exhausted.
RunVictoryMatchingBonus:
  PHP
  REP #$20
  LDA.w #$0101
  PHA
  PLB
  PLB
  LDY.w $0374
  LDA.w (CardTablePalettePointers & $FFFF),y
  STA.b $20
  LDA.w ((CardTablePalettePointers + $2) & $FFFF),y
  STA.b $22
  LDY.w #$0000
  LDX.w #$0000
CopyNextVictoryBonusPaletteColor:
  LDA [$20],y
  STA.l $7FE1E0,x
  INX
  INX
  INY
  INY
  CPY.w #$0020
  BCC CopyNextVictoryBonusPaletteColor
  JSR.w (FadeOutAndForceBlank & $FFFF)
  SEP #$20
  LDA.b #$80
  STA.w VMAIN
  LDA.b #$22
  STA.w BG12NBA
  LDA.b #$60
  STA.w BG1SC
  LDA.b #$70
  STA.w BG2SC
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (ResetScrollAndDisplayQueue & $FFFF)
  LDA.b #$12
  STA.w $0630
  PHP
  JSR.w (ChangeSpcSequence & $FFFF)
  PLP
  LDA.b #$01
  PHA
  PLB

; Use the opponent portrait index to read the raw tile block pointer and upload it to BG1 VRAM.
LoadMatchingPortraitTiles:
  LDY.w $034A
  LDX.w (MatchingPortraitTilePointers & $FFFF),y
  STX.b $08
  LDA.w ((MatchingPortraitTilePointers + $2) & $FFFF),y
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)

; Load the map block for the selected matching portrait. Its DMA continues through the first half of
; the palette.
LoadMatchingPortraitMap:
  LDY.w $034A
  LDX.w (MatchingPortraitMapPointers & $FFFF),y
  STX.b $08
  LDA.w ((MatchingPortraitTilePointers + $2) & $FFFF),y
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDY.w $0374
  LDX.w (CardTableObjVariantPointers & $FFFF),y
  STX.b $08
  LDX.w ((CardTableObjVariantPointers + $2) & $FFFF),y
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)

; Upload all 256 BGR555 colors for the selected portrait before replacing the card palette.
LoadMatchingPortraitPalette:
  LDY.w $034A
  LDA.b #$00
  STA.w CGADD
  LDX.w #$2202
  STX.w DMAP0
  LDX.w (MatchingPortraitPalettePointers & $FFFF),y
  STX.w A1T0L
  LDA.w ((MatchingPortraitPalettePointers + $2) & $FFFF),y
  STA.w A1B0
  LDX.w #$0200
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN

; Replace the last 16 CGRAM colors with the card palette staged at $7F:E1E0.
LoadMatchingCardPalette:
  LDA.b #$F0
  STA.w CGADD
  LDX.w #$2202
  STX.w DMAP0
  LDX.w #$E1E0
  STX.w A1T0L
  LDA.b #$7F
  STA.w A1B0
  LDX.w #$0020
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDA.b #$00
  PHA
  PLB
  REP #$20
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (StageMatchingBoardSprites & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (EnableNmiAndFadeIn & $FFFF)
  PLP
  REP #$20
  LDA.w #$0001
  STA.w $027A
  LDX.w #$0000
  STX.w $0360
  STX.w $0362
  LDX.w #$FFFF
  STX.w $0366
  STX.w $0368
  LDA.w #$0008
  STA.w $1A36
  LDA.w #$0030
  STA.w $1B36
  LDA.w $036C
  CLC
  ADC.w #$0080
  STA.w $1C36
PollMatchingBonusExitButtons:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (MoveBonusCursorOnDirection & $FFFF)
  JSR.w (RevealBonusCardOnA & $FFFF)
  JSR.w (SumMatchingBoardCardWords & $FFFF)
  LDA.w $0364
  BEQ ClearMatchingBonusSeatMarker
  LDA.w $036C
  BEQ ClearMatchingBonusSeatMarker
  JML.l (PollMatchingBonusExitButtons & $7FFFFF)
ClearMatchingBonusSeatMarker:
  LDA.w #$0000
  STA.w $1A1C
  STA.w $1B1C
  STA.w $1C1C
  JSR.w (FadeWithParameter0200 & $FFFF)
  JSR.w (WaitForTenInterrupts & $FFFF)
  RTS

; Sum the live board words to detect a fully cleared board.
SumMatchingBoardCardWords:
  PHP
  REP #$20
  LDA.w $0380
  CLC
  ADC.w $0382
  ADC.w $0384
  ADC.w $0386
  ADC.w $0388
  ADC.w $038A
  ADC.w $038C
  ADC.w $038E
  ADC.w $0390
  ADC.w $0392
  ADC.w $0394
  ADC.w $0396
  STA.w $0364
  BNE ReturnFromMatchingBoardSum

; Set the bonus-cleared flag after all twelve card slots are empty.
MarkBonusBoardCleared:
  LDA.w #$0001
  STA.w BonusBoardCleared & $FFFF
ReturnFromMatchingBoardSum:
  PLP
  RTS

; Require an A-only press. Compare the two revealed card IDs and consume an attempt after each
; comparison.
RevealBonusCardOnA:
  PHP
  REP #$20
  LDX.w #$0000
  LDY.w Joypad1PressEdges & $FFFF
  CPY.w #$0080
  BNE ReturnFromMatchingSelection
  LDA.w $0366
  CMP.w #$FFFF
  BNE CheckSecondMatchingSelection
  LDX.w $0362
  LDA.w $0380,x
  BEQ ReturnFromMatchingSelection
  STX.w $0366
  LDA.w $0380,x
  STA.w $1C1E,x
  LDX.w #$0007
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
; The early exits share the same saved-status return as the comparison path.
ReturnFromMatchingSelection:
  JML.l (ReturnFromMatchingCardUpdate & $FFFF)
CheckSecondMatchingSelection:
  LDA.w $0368
  CMP.w #$FFFF
  BNE RevealSecondMatchingCard
  LDX.w $0362
  LDA.w $0380,x
  BEQ ReturnFromMatchingSelection
  LDX.w $0362
  CPX.w $0366
  BEQ ReturnFromMatchingSelection
  STX.w $0368
  LDA.w $0380,x
  STA.w $1C1E,x
  LDX.w #$0007
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  JML.l (RevealSecondMatchingCard & $FFFF)
RevealSecondMatchingCard:
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  LDX.w $0366
  LDA.w $0380,x
  STA.w $0250
  LDX.w $0368
  LDA.w $0380,x
  CMP.w $0250
  BNE PutMismatchedBonusCardsFaceDown
  LDX.w #$0012
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  LDX.w $0366
  LDA.w $1C1E,x
  STA.w $0252
  LDA.w #$0000
  STA.w $0380,x
  LDX.w $0368
  STA.w $1C1E,x
  LDA.w #$0000
  STA.w $0380,x
  LDA.w #$0004
  STA.w $0250
StageBothRevealedMatchingLayouts:
  LDX.w $0366
  LDA.w $0252
  STA.w $1C1E,x
  LDX.w $0368
  STA.w $1C1E,x
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (WaitForTwentyInterrupts & $FFFF)
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDX.w $0366
  LDA.w #$0000
  STA.w $1C1E,x
  LDX.w $0368
  STA.w $1C1E,x
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (WaitForFiveInterrupts & $FFFF)
  DEC.w $0250
  BNE StageBothRevealedMatchingLayouts
  JML.l (ResetMatchingCardSelections & $FFFF)

; Restore the two card backs before clearing the selections and charging an attempt.
PutMismatchedBonusCardsFaceDown:
  LDX.w #$001A
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  LDX.w $0366
  LDA.w #$0050
  STA.w $1C1E,x
  LDX.w $0368
  LDA.w #$0050
  STA.w $1C1E,x
ResetMatchingCardSelections:
  LDX.w #$FFFF
  STX.w $0366
  STX.w $0368
  DEC.w $036C
  LDA.w $036C
  CLC
  ADC.w #$0080
  STA.w $1C36
ReturnFromMatchingCardUpdate:
  PLP
  RTS
; Three 12-card layouts rotated into WRAM by frame-counter bits before matching play.
dataStruct BonusBoardCardLayouts: MatchingBoardFaces, {
  board_one = [$0041, $004B, $004C, $004D, $0051, $004C, $0061, $004B, $0061, $004D, $0041, $0051],
  board_two = [$0041, $005B, $005C, $0061, $005B, $0061, $005D, $0051, $005C, $005D, $0041, $0051],
  board_three = [$006D, $0041, $0051, $006D, $0051, $006C, $0061, $006B, $0061, $0041, $006B, $006C]
}

; Use the frame counter to choose the row of initial card layouts.
ChooseBonusBoardCardLayouts:
  PHP
  REP #$20
  LDA.w SceneFrameCounter & $FFFF
  AND.w #$000E
  TAX
  LDY.w #$0000
CopyNextChosenBonusBoardLayout:
  LDA.l BonusBoardCardLayouts & $FFFF,x
  STA.w $03A0,y
  INY
  INY
  INX
  INX
  CPX.w #$0018
  BCC CopyNextChosenBonusBoardLayout
  LDX.w #$0000
FillNextBonusBoardLayoutSlot:
  LDA.l BonusBoardCardLayouts & $FFFF,x
  STA.w $03A0,y
  INY
  INY
  INX
  INX
  CPY.w #$0018
  BCC FillNextBonusBoardLayoutSlot
  LDA.w NmiFrameAccumulator & $FFFF
  AND.w #$000E
  TAX
  LDY.w #$0000
CopyNextChosenBonusBoardAuxWord:
  LDA.l $00D648,x
  STA.w $03C0,y
  INY
  INY
  INX
  INX
  CPX.w #$0018
  BCC CopyNextChosenBonusBoardAuxWord
  LDX.w #$0000
FillNextBonusBoardAuxSlot:
  LDA.l $00D648,x
  STA.w $03C0,y
  INY
  INY
  INX
  INX
  CPY.w #$0018
  BCC FillNextBonusBoardAuxSlot
  LDA.w NmiFrameAccumulator & $FFFF
  AND.w #$000C
  TAX
  LDY.w #$0000
CopyNextChosenBonusBoardThirdRow:
  LDA.l $00D660,x
  STA.w $03E0,y
  INY
  INY
  INX
  INX
  CPX.w #$0018
  BCC CopyNextChosenBonusBoardThirdRow
  LDX.w #$0000
FillNextBonusBoardThirdRowSlot:
  LDA.l $00D660,x
  STA.w $03E0,y
  INY
  INY
  INX
  INX
  CPY.w #$0018
  BCC FillNextBonusBoardThirdRowSlot
  PLP
  RTS

; Read the matching board position records into the sprite staging arrays.
StageMatchingBoardSprites:
  PHP
  LDX.w #$0000
  LDY.w #$0000
StageNextMatchingBoardSprite:
  LDA.l BonusBoardCardPositions & $FFFF,x
  STA.w $1A1E,y
  LDA.l $00D834,x
  STA.w $1B1E,y
  LDA.w $0380,y
  BEQ AdvanceMatchingBoardSpriteRecord
  LDA.l $00D836,x
  STA.w $1C1E,y
AdvanceMatchingBoardSpriteRecord:
  INY
  INY
  INX
  INX
  INX
  INX
  INX
  INX
  CPY.w #$001A
  BCC StageNextMatchingBoardSprite
  LDA.w #$0010
  STA.w $1A1C
  LDA.w #$0000
  STA.w $1B1C
  LDA.w #$003E
  STA.w $1C1C
  STZ.w $02DC
  PLP
  RTS

; Move only on a single newly pressed direction and clamp the cursor to the four-by-three board.
MoveBonusCursorOnDirection:
  PHP
  REP #$20
  LDX.w #$0000
  LDY.w Joypad1PressEdges & $FFFF
  BEQ SkipMatchingCursorUpdate
  CPY.w #$0800
  BNE CheckMatchingCursorDown
  LDA.w $0360
  AND.w #$00F0
  BEQ SkipMatchingCursorUpdate
  LDA.w $0360
  SEC
  SBC.w #$0010
  STA.w $0360
  JML.l (QueueMatchingBoardCursorSound & $FFFF)
CheckMatchingCursorDown:
  CPY.w #$0400
  BNE CheckMatchingCursorLeft
  LDA.w $0360
  AND.w #$00F0
  CMP.w #$0020
  BCS SkipMatchingCursorUpdate
  LDA.w $0360
  CLC
  ADC.w #$0010
  STA.w $0360
  JML.l (QueueMatchingBoardCursorSound & $FFFF)
CheckMatchingCursorLeft:
  CPY.w #$0200
  BNE CheckMatchingCursorRight
  LDA.w $0360
  AND.w #$000F
  BEQ SkipMatchingCursorUpdate
  LDA.w $0360
  SEC
  SBC.w #$0001
  STA.w $0360
  JML.l (QueueMatchingBoardCursorSound & $FFFF)
CheckMatchingCursorRight:
  CPY.w #$0100
  BNE SkipMatchingCursorUpdate
  LDA.w $0360
  AND.w #$000F
  CMP.w #$0003
  BCS SkipMatchingCursorUpdate
  LDA.w $0360
  CLC
  ADC.w #$0001
  STA.w $0360
  JML.l (QueueMatchingBoardCursorSound & $FFFF)
SkipMatchingCursorUpdate:
  JML.l (ReturnFromMatchingCursorMove & $FFFF)
QueueMatchingBoardCursorSound:
  LDX.w #$0008
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  LDA.w $0360
  AND.w #$00F0
  LSR
  LSR
  LSR
  LSR
  AND.w #$0003
  STA.w $0250
  LDA.w $0360
  AND.w #$0003
  STA.w $0252
  LDA.w $0252
  CLC
  ADC.w $0252
  ADC.w $0252
  STA.w $0252
  CLC
  ADC.w $0250
  STA.w $0250
  ASL
  STA.w $0362
  LDA.w $0250
  ASL
  ASL
  CLC
  ADC.w $0250
  ADC.w $0250
  STA.w $0250
  TAX
  LDA.l BonusBoardCardPositions & $FFFF,x
  SEC
  SBC.w #$0008
  STA.w $1A1C
  LDA.l $00D834,x
  SEC
  SBC.w #$0008
  STA.w $1B1C
  LDA.w #$003E
  STA.w $1C1C
ReturnFromMatchingCursorMove:
  PLP
  RTS
; Twelve records contain each matching card’s X and Y pixels and its face-down tile.
dataStruct BonusBoardCardPositions: MatchingCardPlacements, {
  cards = [
    { x_pixels = $0018, y_pixels = $0008, face_down_tile = $0050 },
    { x_pixels = $0018, y_pixels = $0050, face_down_tile = $0050 },
    { x_pixels = $0018, y_pixels = $0098, face_down_tile = $0050 },
    { x_pixels = $004C, y_pixels = $0008, face_down_tile = $0050 },
    { x_pixels = $004C, y_pixels = $0050, face_down_tile = $0050 },
    { x_pixels = $004C, y_pixels = $0098, face_down_tile = $0050 },
    { x_pixels = $0080, y_pixels = $0008, face_down_tile = $0050 },
    { x_pixels = $0080, y_pixels = $0050, face_down_tile = $0050 },
    { x_pixels = $0080, y_pixels = $0098, face_down_tile = $0050 },
    { x_pixels = $00B4, y_pixels = $0008, face_down_tile = $0050 },
    { x_pixels = $00B4, y_pixels = $0050, face_down_tile = $0050 },
    { x_pixels = $00B4, y_pixels = $0098, face_down_tile = $0050 },
  ]
}

; Configure the PPU and transfer the graphics used by the matching game.
InitializeMatchingBoardDisplay:
  PHP
  REP #$20
  JSR.w (FadeOutAndForceBlank & $FFFF)
  SEP #$20
  LDA.b #$80
  STA.w VMAIN
  LDA.b #$22
  STA.w BG12NBA
  LDA.b #$60
  STA.w BG1SC
  LDA.b #$70
  STA.w BG2SC
  JSR.w (ClearSceneTransferWorkspace & $FFFF)
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (ResetScrollAndDisplayQueue & $FFFF)
  LDA.b #$18
  STA.w $0630
  PHP
  JSR.w (ChangeSpcSequence & $FFFF)
  PLP
  LDX.w #$0101
  PHX
  PLB
  PLB
  LDX.w (GameOverScenePointers & $FFFF)
  STX.b $08
  LDA.l ((GameOverScenePointers + $2) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((GameOverScenePointers + $4) & $FFFF)
  STX.b $08
  LDA.l ((GameOverScenePointers + $6) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((GameOverScenePointers + $8) & $FFFF)
  STX.b $08
  LDA.l ((GameOverScenePointers + $A) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.b #$00
  STA.w CGADD
  LDX.w #$2202
  STX.w DMAP0
  LDX.w ((GameOverScenePointers + $C) & $FFFF)
  STX.w A1T0L
  LDA.l ((GameOverScenePointers + $E) & $7FFFFF)
  STA.w A1B0
  LDX.w #$0200
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$0000
  PHX
  PLB
  PLB
  REP #$20
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (EnableNmiAndFadeIn & $FFFF)
  PLP
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  JSR.w (WaitForTenInterrupts & $FFFF)
  SEP #$20
  LDA.b #$01
  PHA
  PLB
  LDX.w (GameOverAnimationPointers & $FFFF)
  STX.b $08
  LDA.l ((GameOverAnimationPointers + $2) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.b #$01
  STA.w StagedSceneTilesUploadPhase & $FFFF
  JSR.w (WaitForFiveInterrupts & $FFFF)
  LDX.w ((GameOverAnimationPointers + $4) & $FFFF)
  STX.b $08
  LDA.l ((GameOverAnimationPointers + $6) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.b #$01
  STA.w StagedSceneTilesUploadPhase & $FFFF
  JSR.w (WaitForFiveInterrupts & $FFFF)
  LDX.w ((GameOverAnimationPointers + $8) & $FFFF)
  STX.b $08
  LDA.l ((GameOverAnimationPointers + $A) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.b #$01
  STA.w StagedSceneTilesUploadPhase & $FFFF
  JSR.w (WaitForFiveInterrupts & $FFFF)
  LDX.w ((GameOverAnimationPointers + $C) & $FFFF)
  STX.b $08
  LDA.l ((GameOverAnimationPointers + $E) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.b #$01
  STA.w StagedSceneTilesUploadPhase & $FFFF
  JSR.w (WaitForFiveInterrupts & $FFFF)
  LDX.w ((GameOverAnimationPointers + $10) & $FFFF)
  STX.b $08
  LDA.l ((GameOverAnimationPointers + $12) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.b #$01
  STA.w StagedSceneTilesUploadPhase & $FFFF
  JSR.w (WaitForFiveInterrupts & $FFFF)
  LDX.w ((GameOverAnimationPointers + $14) & $FFFF)
  STX.b $08
  LDA.l ((GameOverAnimationPointers + $16) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.b #$01
  STA.w StagedSceneTilesUploadPhase & $FFFF
  JSR.w (WaitForFiveInterrupts & $FFFF)
  LDX.w ((GameOverAnimationPointers + $18) & $FFFF)
  STX.b $08
  LDA.l ((GameOverAnimationPointers + $1A) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.b #$01
  STA.w StagedSceneTilesUploadPhase & $FFFF
  JSR.w (WaitForFiveInterrupts & $FFFF)
  LDX.w ((GameOverAnimationPointers + $1C) & $FFFF)
  STX.b $08
  LDA.l ((GameOverAnimationPointers + $1E) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.b #$01
  STA.w StagedSceneTilesUploadPhase & $FFFF
  JSR.w (WaitForFiveInterrupts & $FFFF)
  LDA.b #$00
  PHA
  PLB
  REP #$20
  JSR.w (FadeWithParameter0800 & $FFFF)
  JSR.w (WaitForTenInterrupts & $FFFF)
  RTS

; Enter the optional magic menu when the player confirms Yes.
RunMagicMenu:
  PHP
  REP #$20
  JSR.w (FadeOutAndForceBlank & $FFFF)
  LDX.w #$0000
  STX.w $027A
  LDX.w #$0001
  STX.w $030C
  SEP #$20
  LDA.b #$22
  STA.w BG12NBA
  LDA.b #$62
  STA.w BG1SC
  LDA.b #$70
  STA.w BG2SC
  LDA.b #$80
  STA.w VMAIN
  JSR.w (ResetScrollAndDisplayQueue & $FFFF)
  LDA.b #$01
  PHA
  PLB
  LDX.w (MagicMenuScenePointers & $FFFF)
  STX.b $08
  LDA.l ((MagicMenuScenePointers + $2) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((MagicMenuScenePointers + $4) & $FFFF)
  STX.b $08
  LDA.l ((MagicMenuScenePointers + $6) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((MagicMenuScenePointers + $8) & $FFFF)
  STX.b $08
  LDA.l ((MagicMenuScenePointers + $A) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.b #$00
  STA.w CGADD
  LDX.w #$2202
  STX.w DMAP0
  LDX.w ((MagicMenuScenePointers + $C) & $FFFF)
  STX.w A1T0L
  LDA.l ((MagicMenuScenePointers + $E) & $7FFFFF)
  STA.w A1B0
  LDX.w #$0200
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDA.b #$00
  PHA
  PLB
  REP #$20
  LDX.w #$0000
  STX.w $027A
  LDX.w #$0001
  STX.w $030C
  LDX.w #$0002
ClearNextMagicMenuSpriteSlot:
  LDA.w #$0000
  STA.w StagedSpriteLayoutIds & $FFFF,x
  INX
  INX
  CPX.w #$001C
  BCC ClearNextMagicMenuSpriteSlot
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (EnableNmiAndFadeIn & $FFFF)
  PLP
  REP #$20
PollMagicIntroRevealSkip:
  WAI
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  LDA.w Joypad1Held & $FFFF
  BEQ AdvanceMagicIntroScroll

; Raise the reveal counter to $EF so the next animation step reaches the end of the intro.
SkipMagicIntroOnHeldInput:
  LDA.w #$00EF
  STA.w $0232
AdvanceMagicIntroScroll:
  INC.w $0232
  INC.w $0232
  INC.w $0232
  INC.w $0232
  LDA.w #$0008
  STA.w $0238
  LDA.w #$0001
  STA.w $0220
  LDA.w $0232
  CMP.w #$00F0
  BCC PollMagicIntroRevealSkip
  LDA.w #$0000
  STA.w $0250
WaitBetweenMagicRevealPatches:
  WAI
  INC.w $0250
  LDA.w #$0101
  PHA
  PLB
  PLB
  LDX.w ((MagicMenuScenePointers + $14) & $FFFF)
  STX.b $08
  LDA.l ((MagicMenuScenePointers + $16) & $7FFFFF)
  STA.b $0A
  LDA.w #$0001
  STA.w MapStripUploadPending & $FFFF
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDX.w ((MagicMenuScenePointers + $18) & $FFFF)
  STX.b $08
  LDA.l ((MagicMenuScenePointers + $1A) & $7FFFFF)
  STA.b $0A
  LDA.w #$0001
  STA.w MapStripUploadPending & $FFFF
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDX.w ((MagicMenuScenePointers + $10) & $FFFF)
  STX.b $08
  LDA.l ((MagicMenuScenePointers + $12) & $7FFFFF)
  STA.b $0A
  LDA.w #$0001
  STA.w MapStripUploadPending & $FFFF
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDA.w #$0000
  PHA
  PLB
  PLB
  LDA.w $0250
  CMP.w #$0003
  BCC WaitBetweenMagicRevealPatches
  JSR.w (BuildMagicMenuPriceTilemap & $FFFF)
  JSR.w (FadeWithParameter0005 & $FFFF)
  LDA.l (MagicMenuCursorRecords & $7FFFFF)
  STA.w StagedSpriteXPositions & $FFFF
  CLC
  ADC.w #$000C
  STA.w $1A1E
  CLC
  ADC.w #$000C
  STA.w $1A20
  CLC
  ADC.w #$000C
  STA.w $1A22
  LDA.l $00DC42
  STA.w StagedSpriteYPositions & $FFFF
  STA.w $1B1E
  STA.w $1B20
  STA.w $1B22
  LDA.l $00DC44
  STA.w StagedSpriteLayoutIds & $FFFF
  LDA.l $00DC46
  STA.w MagicMenuChoice & $FFFF
  LDA.l (MagicMenuPriceRecords & $7FFFFF)
  STA.w $1C1E
  LDA.l $00DC8A
  STA.w $1C20
  LDA.l $00DC8C
  STA.w $1C22
  LDX.w #$0000
  STX.w $0254
  STX.w $023E
PollMagicMenuChoice:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (ReadMagicMenuVerticalPress & $FFFF)
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$0080
  BNE PollMagicMenuChoice
  REP #$20
  JSR.w (BuildMagicMenuBlankTilemap & $FFFF)
  JSR.w (FadeWithParameter0015 & $FFFF)
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDX.w #$0000
  STX.w $1C1E
  STX.w $1C20
  STX.w $1C22
  LDA.w $0254
  ASL
  ASL
  ASL
  TAY
  SED
  LDA.w PlayerScoresBcd & $FFFF
  SEC
  SBC.w $DC8E,y
  STA.w PlayerScoresBcd & $FFFF
  CLD
  RTS

; Test newly pressed Up and Down before dispatching menu movement.
ReadMagicMenuVerticalPress:
  PHP
  REP #$20
CheckMagicChoiceForVerticalPress:
  LDA.w Joypad1PressEdges & $FFFF
  BIT.w #$0800
  BNE ReadMagicChoiceBeforeMovingUp
  BIT.w #$0400
  BNE CheckMagicChoiceBeforeMovingDown
  JML.l (ReturnFromMagicMenuMove & $FFFF)
ReadMagicChoiceBeforeMovingUp:
  LDA.w $0254
  BNE MoveMagicChoiceUp

; Set the magic selection index to seven when moving up from zero.
WrapMagicSelectionToLast:
  LDA.w #$0007
  STA.w $0254
  JML.l (ApplyWrappedMagicChoice & $FFFF)
MoveMagicChoiceUp:
  DEC.w $0254
  JML.l (ApplyWrappedMagicChoice & $FFFF)
CheckMagicChoiceBeforeMovingDown:
  LDA.w $0254
  CMP.w #$0007
  BCC MoveMagicChoiceDown

; Set the magic selection index to zero when moving down from seven.
WrapMagicSelectionToFirst:
  LDA.w #$0000
  STA.w $0254
  JML.l (ApplyWrappedMagicChoice & $FFFF)
MoveMagicChoiceDown:
  INC.w $0254
  JML.l (ApplyWrappedMagicChoice & $FFFF)
ApplyWrappedMagicChoice:
  LDA.w $0254
  ASL
  ASL
  ASL
  TAY
  LDA.w PlayerScoresBcd & $FFFF
  CMP.w $DC8E,y
  BCC CheckMagicChoiceForVerticalPress
  LDA.w MagicMenuCursorRecords & $FFFF,y
  STA.w StagedSpriteXPositions & $FFFF
  CLC
  ADC.w #$000C
  STA.w $1A1E
  CLC
  ADC.w #$000C
  STA.w $1A20
  CLC
  ADC.w #$000C
  STA.w $1A22
  LDA.w $DC42,y
  STA.w StagedSpriteYPositions & $FFFF
  STA.w $1B1E
  STA.w $1B20
  STA.w $1B22
  LDA.w $DC44,y
  STA.w StagedSpriteLayoutIds & $FFFF
  LDA.w $DC46,y
  STA.w MagicMenuChoice & $FFFF
  LDA.w $DC88,y
  STA.w $1C1E
  LDA.w $DC8A,y
  STA.w $1C20
  LDA.w $DC8C,y
  STA.w $1C22
ReturnFromMagicMenuMove:
  PLP
  RTS
; Nine cursor slots in display order.
dataStruct MagicMenuCursorRecords: MagicMenuCursorTable, {
  options = [
    { x_pixels = $0068, y_pixels = $0024, tile_word = $000E, action_id = $0000 },
    { x_pixels = $0068, y_pixels = $0034, tile_word = $000E, action_id = $0001 },
    { x_pixels = $0068, y_pixels = $0044, tile_word = $000E, action_id = $0002 },
    { x_pixels = $0068, y_pixels = $0054, tile_word = $000E, action_id = $0003 },
    { x_pixels = $0068, y_pixels = $0064, tile_word = $000E, action_id = $0004 },
    { x_pixels = $0068, y_pixels = $0074, tile_word = $000E, action_id = $0005 },
    { x_pixels = $0068, y_pixels = $0084, tile_word = $000E, action_id = $0006 },
    { x_pixels = $0068, y_pixels = $0094, tile_word = $000E, action_id = $0007 },
    { x_pixels = $0068, y_pixels = $00A4, tile_word = $000E, action_id = $0008 },
  ]
}

; Each eight-byte row contains three price tiles and a packed BCD point cost.
dataStruct MagicMenuPriceRecords: MagicMenuPriceTable, {
  options = [
    { tiles = [$0081, $0080, $0080], point_cost_bcd = $0010 },
    { tiles = [$0082, $0085, $0080], point_cost_bcd = $0025 },
    { tiles = [$0082, $0080, $0080], point_cost_bcd = $0020 },
    { tiles = [$0082, $0085, $0080], point_cost_bcd = $0025 },
    { tiles = [$0083, $0085, $0080], point_cost_bcd = $0035 },
    { tiles = [$0083, $0080, $0080], point_cost_bcd = $0030 },
    { tiles = [$0083, $0085, $0080], point_cost_bcd = $0035 },
    { tiles = [$0000, $0000, $0000], point_cost_bcd = $0000 },
    { tiles = [$0000, $0000, $0000], point_cost_bcd = $0000 },
  ]
}

; Convert each magic price record and stage its tile words.
BuildMagicMenuPriceTilemap:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $0352
ReadNextMagicPriceRecord:
  LDA.w $0352
  ASL
  ASL
  STA.w $0252
  ASL
  STA.w $0250
  ASL
  CLC
  ADC.w $0250
  ADC.w $0252
  TAY
  LDA.w MagicMenuTilemapRows & $FFFF,y
  STA.w $0308
  CLC
  ADC.w #$0020
  STA.w $0250
  LDA.w $DE0E,y
  STA.w $030A
  TYA
  CLC
  ADC.w #MagicMenuTilemapRows & $FFFF
  ADC.w #$0004
  STA.b $08
  SEP #$20
  WAI
  LDX.w $0308
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.b $08
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w $030A
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w $0250
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$E024
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0018
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  REP #$20
  WAI
  INC.w $0352
  LDA.w $0352
  CMP.w #$0013
  BCS ReturnFromMagicPriceTilemapBuild
  JML.l (ReadNextMagicPriceRecord & $FFFF)
ReturnFromMagicPriceTilemapBuild:
  PLP
  RTS

; Fill the magic menu's staged tilemap with the blank table rows.
BuildMagicMenuBlankTilemap:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $0352
  LDA.w #$6664
  STA.w $0308
ComputeNextBlankMagicTile:
  LDA.w $0308
  SEC
  SBC.w #$0020
  STA.w $0308
  CLC
  ADC.w #$0020
  STA.w $0250
  LDA.w #$0018
  STA.w $030A
  SEP #$20
  WAI
  LDX.w $0308
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$E024
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w $030A
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w $0250
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #MagicMenuBlankTilemapRows & $FFFF
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w $030A
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  REP #$20
  WAI
  INC.w $0352
  LDA.w $0352
  CMP.w #$0012
  BCS DmaBlankMagicMenuTilemap
  JML.l (ComputeNextBlankMagicTile & $FFFF)
DmaBlankMagicMenuTilemap:
  WAI
  LDX.w #$6404
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #MagicMenuBlankTilemapRows & $FFFF
  STX.w A1T0L
  LDA.w #$0000
  STA.w A1B0
  LDX.w #$0060
  STX.w DAS0L
  LDA.w #$0001
  STA.w MDMAEN
  WAI
  PLP
  RTS
; Nineteen rows store VRAM word address, byte count and twelve tilemap words. The last row is reused by the close effect.
MagicMenuTilemapRows:
  includeAsset("../assets/graphics/magic-menu-tilemap-rows.json", "uttori.data.raw")
; Zero tilemap words used as the DMA source when closing the magic menu.
MagicMenuBlankTilemapRows:
  fill $0060

; Configure the opening PPU state and advance through the card overlays.
RunBootIntro:
  PHP
  REP #$20
  SEP #$20
  WAI
  LDA.b #$80
  STA.w INIDISP
  LDA.b #$00
  STA.w NMITIMEN
  LDA.b #$22
  STA.w BG12NBA
  LDA.b #$60
  STA.w BG1SC
  LDA.b #$70
  STA.w BG2SC
  LDA.b #$80
  STA.w VMAIN
  JSR.w (ClearSceneTransferWorkspace & $FFFF)
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (ResetScrollAndDisplayQueue & $FFFF)
  LDA.b #$01
  PHA
  PLB
  LDX.w (BootIntroScenePointers & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $2) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((BootIntroScenePointers + $4) & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $6) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((BootIntroScenePointers + $8) & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $A) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.b #$00
  STA.w CGADD
  LDX.w #$2202
  STX.w DMAP0
  LDX.w ((BootIntroScenePointers + $C) & $FFFF)
  STX.w A1T0L
  LDA.l ((BootIntroScenePointers + $E) & $7FFFFF)
  STA.w A1B0
  LDX.w #$0200
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDA.b #$00
  PHA
  PLB
  REP #$20
  LDA.w #$0001
  STA.w $0220
  STA.w $021E
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (EnableNmiAndFadeIn & $FFFF)
  PLP
  REP #$20
  LDX.w #$0027
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
  JSL.l ((ComputeBootRomChecksums & $FFFF) | $030000)
  JSL.l ((CombineBootSpanChecksums & $FFFF) | $030000)
  LDA.w #$0004
  STA.w $0350
  LDA.w #$0014
  STA.w $0250
  LDA.w #$0001
  STA.w $0300
RestoreBootIntroWorkRamBank:
  LDX.w #$0000
  PHX
  PLB
  PLB
  LDA.w $0250
  ASL
  TAY
  LDA.w IntroFrameHoldTicks & $FFFF,y
  STA.w $0350
  LDA.w #$0101
  PHA
  PLB
  PLB
  LDX.w ((BootIntroScenePointers + $20) & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $22) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  JSR.w (WaitForConfiguredInterruptCount & $FFFF)
  LDX.w ((BootIntroScenePointers + $24) & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $26) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  JSR.w (WaitForConfiguredInterruptCount & $FFFF)
  LDA.w $0250
  CMP.w #$0008
  BNE LoadLaterIntroCardOverlay
  LDX.w #$0023
  STX.w $0634
  JSR.w (FlushQueuedSpcPortCommand & $FFFF)
LoadLaterIntroCardOverlay:
  LDX.w ((BootIntroScenePointers + $28) & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $2A) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  JSR.w (WaitForConfiguredInterruptCount & $FFFF)
  LDX.w ((BootIntroScenePointers + $2C) & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $2E) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  JSR.w (WaitForConfiguredInterruptCount & $FFFF)
  LDX.w ((BootIntroScenePointers + $30) & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $32) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  JSR.w (WaitForConfiguredInterruptCount & $FFFF)
  LDX.w ((BootIntroScenePointers + $34) & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $36) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  JSR.w (WaitForConfiguredInterruptCount & $FFFF)
  LDX.w ((BootIntroScenePointers + $38) & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $3A) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  JSR.w (WaitForConfiguredInterruptCount & $FFFF)
  LDX.w ((BootIntroScenePointers + $3C) & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $3E) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  JSR.w (WaitForConfiguredInterruptCount & $FFFF)
  DEC.w $0250
  LDA.w $0250
  BEQ LoadEarlierIntroCardOverlay
  JML.l (RestoreBootIntroWorkRamBank & $FFFF)
LoadEarlierIntroCardOverlay:
  LDX.w ((BootIntroScenePointers + $18) & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $1A) & $7FFFFF)
  STA.b $0A
  LDY.w #$0000
  INY
  LDA [$08],y
  STA.w $0308
  INY
  INY
  LDA [$08],y
  STA.w $030A
  INY
  INY
  WAI
  LDA.b $08
  CLC
  ADC.w #$0005
  STA.b $08
  SEP #$20
  REP #$10
  LDX.w $0308
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.b $08
  STX.w A1T0L
  LDA.b $0A
  STA.w A1B0
  LDX.w $030A
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  REP #$20
  LDX.w ((BootIntroScenePointers + $1C) & $FFFF)
  STX.b $08
  LDA.l ((BootIntroScenePointers + $1E) & $7FFFFF)
  STA.b $0A
  LDY.w #$0000
  INY
  LDA [$08],y
  STA.w $0308
  INY
  INY
  LDA [$08],y
  STA.w $030A
  INY
  INY
  LDA.b $08
  CLC
  ADC.w #$0005
  STA.b $08
  SEP #$20
  REP #$10
  LDX.w $0308
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.b $08
  STX.w A1T0L
  LDA.b $0A
  STA.w A1B0
  LDX.w $030A
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDA.b #$62
  STA.w CGADD
  LDX.w #$2202
  STX.w DMAP0
  LDX.w #TitleFixedColors & $FFFF
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0006
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  REP #$20
  LDA.w #$0000
  STA.w $0300
  LDA.w #$0000
  PHA
  PLB
  PLB
  JSR.w (FadeWithParameter00C0 & $FFFF)
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDX.w #$0000
  STX.w $0300
  RTS
; The title reveal transfers the first three colors. The remaining 63 stored colors have no identified reader.
TitleFixedColors:
  includeAsset("../assets/graphics/title-fixed-colors.json", "snes.palette.bgr555")

; Hold times indexed before selecting the next boot title frame.
IntroFrameHoldTicks:
  dw $0008, $0007, $0006, $0005, $0004, $0004, $0003, $0003
  dw $0002, $0002, $0002, $0002, $0002, $0001, $0001, $0001
  dw $0001, $0001, $0001, $0001, $0001, $0001, $0001, $0001
  dw $0001, $0001, $0001, $0001, $0001, $0001, $0001, $0001
  dw $0002, $0002, $0002, $0002, $0002, $0003, $0004, $0006

; Show the rules settings after Start. Confirming with A advances to opponent selection.
RunRulesMenu:
  PHP
  REP #$20
  JSR.w (FadeOutAndForceBlank & $FFFF)
  SEP #$20
  LDA.b #$80
  STA.w VMAIN
  LDA.b #$22
  STA.w BG12NBA
  LDA.b #$60
  STA.w BG1SC
  LDA.b #$70
  STA.w BG2SC
  JSR.w (ClearSceneTransferWorkspace & $FFFF)
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (ResetScrollAndDisplayQueue & $FFFF)
  LDA.b #$17
  STA.w $0630
  PHP
  JSR.w (ChangeSpcSequence & $FFFF)
  PLP
  LDX.w #$0101
  PHX
  PLB
  PLB
  LDX.w (RulesMenuScenePointers & $FFFF)
  STX.b $08
  LDA.l ((RulesMenuScenePointers + $2) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((RulesMenuScenePointers + $4) & $FFFF)
  STX.b $08
  LDA.l ((RulesMenuScenePointers + $6) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((OpponentMenuScenePointers + $10) & $FFFF)
  STX.b $08
  LDX.w ((OpponentMenuScenePointers + $12) & $FFFF)
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((RulesMenuScenePointers + $8) & $FFFF)
  STX.b $08
  LDA.l ((RulesMenuScenePointers + $A) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((RulesMenuScenePointers + $C) & $FFFF)
  STX.b $08
  LDA.l ((RulesMenuScenePointers + $E) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((OpponentMenuScenePointers + $14) & $FFFF)
  STX.b $08
  LDX.w ((OpponentMenuScenePointers + $16) & $FFFF)
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  SEP #$20
  LDA.b #$00
  STA.w CGADD
  LDX.w #$2202
  STX.w DMAP0
  LDX.w ((RulesMenuScenePointers + $10) & $FFFF)
  STX.w A1T0L
  LDA.l ((RulesMenuScenePointers + $12) & $7FFFFF)
  STA.w A1B0
  LDX.w #$0200
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  REP #$20
  LDA.w #$001A
  STA.w $0274
  LDA.w #$0008
  STA.w StagedSpriteXPositions & $FFFF
  LDA.w #$0030
  STA.w StagedSpriteYPositions & $FFFF
  LDA.w #$004E
  STA.w StagedSpriteLayoutIds & $FFFF
  JSR.w (RebuildShadowOam & $FFFF)
  LDA.w #$0001
  STA.w $021E
  JSR.w (EnableNmiAndFadeIn & $FFFF)
  PLP
  LDX.w #$0000
  STX.w ExtraRuleFlags & $FFFF
  STX.w BonusBoardCleared & $FFFF
  LDX.w #$0001
  STX.w $0352
  LDX.w #$0000
  STX.w $0254
  LDA.w #$0001
  STA.w $0300
  LDY.w #$0005
  LDA.w NmiFrameCounter & $FFFF
  ORA.w #$0048
  AND.w #$005F
  STA.b $2E
  LDA.w OptionalPpuSetupFlag & $FFFF
  LDA.w #$0000
  CLC
  ADC.w #$0130
  TAX
  LDA.w NmiFrameAccumulator & $FFFF
  AND.w #$0FF0
  ORA.w #$8000
  STA.b $2C
  LDA [$2C],y
  AND.w #$77FF
  STA.w (RulesEntryFrameCheckWord - $0130) & $FFFF,x
  LDX.w #$0101
  PHX
  PLB
  PLB
PollRulesMenuInput:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  DEC.w $0234
  INC.w $023A
  LDX.w #$0001
  STX.w $0220
  LDA.w Joypad1PressEdges & $FFFF
  BIT.w #$0800
  BNE CheckRulesCursorBeforeMovingUp
  BIT.w #$0400
  BNE MoveRuleCursorDown
  BIT.w #$0200
  BNE ToggleSelectedRule
  BIT.w #$0100
  BNE ToggleSelectedRule
  JML.l (CheckRulesConfirmationPress & $FFFF)

; XOR the current row mask into the rules word. Either horizontal direction toggles the selected
; rule.
ToggleSelectedRule:
  LDA.w ExtraRuleFlags & $FFFF
  EOR.w $0352
  STA.w ExtraRuleFlags & $FFFF
  JML.l (SetRomBankForRulesMap & $FFFF)
CheckRulesCursorBeforeMovingUp:
  LDA.w $0254
  BNE MoveRulesCursorUp

; An Up edge on the first rule selects the last row.
WrapRulesCursorToLastRow:
  LDA.w #$0005
  STA.w $0254
  JML.l (SetWorkRamBankForRulesSettings & $FFFF)
MoveRulesCursorUp:
  DEC.w $0254
  JML.l (SetWorkRamBankForRulesSettings & $FFFF)

; Advance the rules cursor or follow the end-of-list path.
MoveRuleCursorDown:
  LDA.w $0254
  CMP.w #$0005
  BCC MoveRulesCursorDown

; A Down edge on the last rule returns the cursor to row zero.
WrapRulesCursorToFirstRow:
  LDA.w #$0000
  STA.w $0254
  JML.l (SetWorkRamBankForRulesSettings & $FFFF)
MoveRulesCursorDown:
  INC.w $0254
  JML.l (SetWorkRamBankForRulesSettings & $FFFF)
SetWorkRamBankForRulesSettings:
  LDX.w #$0000
  PHX
  PLB
  PLB
  LDA.w $0254
  ASL
  ASL
  ASL
  TAY
  LDA.w RulesCursorRecords & $FFFF,y
  STA.w StagedSpriteXPositions & $FFFF
  LDA.w $E5EF,y
  STA.w StagedSpriteYPositions & $FFFF
  LDA.w $E5F1,y
  STA.w StagedSpriteLayoutIds & $FFFF
  LDA.w $E5F3,y
  STA.w $0352
  JML.l (CheckRulesConfirmationPress & $FFFF)
SetRomBankForRulesMap:
  LDX.w #$0101
  PHX
  PLB
  PLB
  LDA.w $0254
  ASL
  ASL
  ASL
  TAY
  LDA.w ExtraRuleFlags & $FFFF
  AND.w $0352
  BEQ LoadSelectedRulesOptionMap
  INY
  INY
  INY
  INY
LoadSelectedRulesOptionMap:
  LDX.w (RulesOptionMapPointers & $FFFF),y
  STX.b $08
  LDX.w ((RulesOptionMapPointers + $2) & $FFFF),y
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.w #$004F
  STA.w StagedSpriteLayoutIds & $FFFF
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
  LDA.w #$004E
  STA.w StagedSpriteLayoutIds & $FFFF
  WAI
  WAI
  JSR.w (RebuildShadowOam & $FFFF)
CheckRulesConfirmationPress:
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$0080
  BEQ StashRulesExitSample
  JML.l (PollRulesMenuInput & $FFFF)
; Build the source pointer from both frame counters before restoring the data bank.
StashRulesExitSample:
  LDY.w #$0002
  LDA.w NmiFrameCounter & $FFFF
  ORA.w #$0048
  AND.w #$005F
  STA.b $2E
  LDA.w OptionalPpuSetupFlag & $FFFF
  LDA.w #$0000
  CLC
  ADC.w #$0420
  TAX
  LDA.w NmiFrameAccumulator & $FFFF
  AND.w #$FFF0
  ORA.w #$8002
  STA.b $2C
  LDA [$2C],y
  AND.w #$F7EF
  STA.w $088E,x
  LDX.w #$0000
  STX.w $0300
  LDX.w #$0000
  PHX
  PLB
  PLB
  RTS
; Six eight-byte rows contain cursor X, Y, tile and the rule bit mask.
dataStruct RulesCursorRecords: RulesCursorTable, {
  options = [
    { x_pixels = $0008, y_pixels = $0030, tile_word = $004E, rule_mask = $0001 },
    { x_pixels = $0008, y_pixels = $0048, tile_word = $004E, rule_mask = $0002 },
    { x_pixels = $0008, y_pixels = $0060, tile_word = $004E, rule_mask = $0004 },
    { x_pixels = $0008, y_pixels = $0078, tile_word = $004E, rule_mask = $0008 },
    { x_pixels = $0008, y_pixels = $0090, tile_word = $004E, rule_mask = $0010 },
    { x_pixels = $0008, y_pixels = $00A8, tile_word = $004E, rule_mask = $0020 },
  ]
}

; Load the title portrait, tilemap, and palette, then wait in the title sequence until Start.
RunTitleScreen:
  PHP
  REP #$20
  JSR.w (FadeOutAndForceBlank & $FFFF)
  SEP #$20
  LDA.b #$22
  STA.w BG12NBA
  LDA.b #$60
  STA.w BG1SC
  LDA.b #$70
  STA.w BG2SC
  LDA.b #$80
  STA.w VMAIN
  LDA.b #$15
  STA.w $0630
  PHP
  JSR.w (ChangeSpcSequence & $FFFF)
  PLP
  JSR.w (ClearSceneTransferWorkspace & $FFFF)
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (ResetScrollAndDisplayQueue & $FFFF)
  LDA.b #$01
  PHA
  PLB
  LDX.w (TitleScenePointers & $FFFF)
  STX.b $08
  LDA.l ((TitleScenePointers + $2) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((TitleScenePointers + $4) & $FFFF)
  STX.b $08
  LDA.l ((TitleScenePointers + $6) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDA.b #$00
  STA.w CGADD
  LDX.w #$2202
  STX.w DMAP0
  LDX.w ((TitleScenePointers + $8) & $FFFF)
  STX.w A1T0L
  LDA.l ((TitleScenePointers + $A) & $7FFFFF)
  STA.w A1B0
  LDX.w #$0200
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDA.b #$00
  PHA
  PLB
  REP #$20
  LDX.w #$00E8
  STX.w $023A
  LDA.w #$0001
  STA.w $0220
  STA.w $021E
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (EnableNmiAndFadeIn & $FFFF)
  PLP
  REP #$20
  JSR.w (UpdateJoypadPressEdges & $FFFF)
RestartTitlePortraitSequence:
  LDA.w #$0000
  STA.w $0252
  STA.w $0352
  LDA.w #$0001
  STA.w $0300
ReadTitlePortraitStep:
  LDX.w #$0000
  PHX
  PLB
  PLB
  LDY.w $0252
  LDA.w TitlePortraitAnimationSteps & $FFFF,y
  AND.w #$00FF
  STA.w $0350
  LDA.w TitlePortraitAnimationSteps & $FFFF,y
  XBA
  AND.w #$00FF
  TAY
  LDA.w #$0101
  PHA
  PLB
  PLB
  LDX.w (TitleScenePointers & $FFFF),y
  STX.b $08
  LDA.w ((TitleScenePointers + $2) & $FFFF),y
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  WAI
PollStartDuringTitlePortraitStep:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  INC.w $0352
  LDA.w $0352
  AND.w #$001F
  CMP.w #$001C
  BNE CheckTitleStartPress
  LDA.w $0352
  AND.w #$0020
  BNE LoadBlankTitleStartPrompt
  LDX.w (TitlePressStartPointers & $FFFF)
  STX.b $08
  LDA.l ((TitlePressStartPointers + $2) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  WAI
  JML.l ((CheckTitleStartPress & $FFFF) | $000000)
LoadBlankTitleStartPrompt:
  LDX.w ((TitlePressStartPointers + $4) & $FFFF)
  STX.b $08
  LDA.l ((TitlePressStartPointers + $6) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  WAI

; Accept Start when it is the only newly pressed bit before opening the rules menu.
CheckTitleStartPress:
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$1000
  BEQ ConfirmTitleStartAndRestoreMap
  DEC.w $0350
  BNE PollStartDuringTitlePortraitStep
  LDA.w $0252
  CLC
  ADC.w #$0002
  STA.w $0252
  CMP.w #$0058
  BCS RestartTitlePortraitAfterLastStep
  JML.l (ReadTitlePortraitStep & $FFFF)
RestartTitlePortraitAfterLastStep:
  JML.l (RestartTitlePortraitSequence & $FFFF)
; Restore the full portrait map before switching scenes, since the Start step may interrupt a partial update.
ConfirmTitleStartAndRestoreMap:
  LDA.w #$0101
  PHA
  PLB
  PLB
  LDY.w #$0010
  LDX.w (TitleScenePointers & $FFFF),y
  STX.b $08
  LDA.w ((TitleScenePointers + $2) & $FFFF),y
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  LDA.w #$0000
  PHA
  PLB
  PLB
  LDX.w #$0000
  STX.w $0300
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  RTS
; Each word packs frame duration in its low byte and transfer-table byte offset in its high byte.
dataStruct TitlePortraitAnimationSteps: TitlePortraitSteps, {
  steps = [
    { duration_ticks = $30, transfer_table_byte_offset = $10 },
    { duration_ticks = $20, transfer_table_byte_offset = $14 },
    { duration_ticks = $40, transfer_table_byte_offset = $10 },
    { duration_ticks = $10, transfer_table_byte_offset = $14 },
    { duration_ticks = $50, transfer_table_byte_offset = $10 },
    { duration_ticks = $50, transfer_table_byte_offset = $14 },
    { duration_ticks = $20, transfer_table_byte_offset = $18 },
    { duration_ticks = $30, transfer_table_byte_offset = $14 },
    { duration_ticks = $20, transfer_table_byte_offset = $18 },
    { duration_ticks = $40, transfer_table_byte_offset = $14 },
    { duration_ticks = $20, transfer_table_byte_offset = $18 },
    { duration_ticks = $30, transfer_table_byte_offset = $1C },
    { duration_ticks = $30, transfer_table_byte_offset = $14 },
    { duration_ticks = $20, transfer_table_byte_offset = $1C },
    { duration_ticks = $20, transfer_table_byte_offset = $10 },
    { duration_ticks = $30, transfer_table_byte_offset = $0C },
    { duration_ticks = $20, transfer_table_byte_offset = $10 },
    { duration_ticks = $40, transfer_table_byte_offset = $0C },
    { duration_ticks = $10, transfer_table_byte_offset = $10 },
    { duration_ticks = $50, transfer_table_byte_offset = $10 },
    { duration_ticks = $20, transfer_table_byte_offset = $14 },
    { duration_ticks = $60, transfer_table_byte_offset = $10 },
    { duration_ticks = $20, transfer_table_byte_offset = $14 },
    { duration_ticks = $50, transfer_table_byte_offset = $10 },
    { duration_ticks = $10, transfer_table_byte_offset = $14 },
    { duration_ticks = $20, transfer_table_byte_offset = $18 },
    { duration_ticks = $50, transfer_table_byte_offset = $14 },
    { duration_ticks = $30, transfer_table_byte_offset = $18 },
    { duration_ticks = $40, transfer_table_byte_offset = $14 },
    { duration_ticks = $10, transfer_table_byte_offset = $18 },
    { duration_ticks = $20, transfer_table_byte_offset = $1C },
    { duration_ticks = $30, transfer_table_byte_offset = $14 },
    { duration_ticks = $20, transfer_table_byte_offset = $1C },
    { duration_ticks = $40, transfer_table_byte_offset = $14 },
    { duration_ticks = $10, transfer_table_byte_offset = $1C },
    { duration_ticks = $10, transfer_table_byte_offset = $10 },
    { duration_ticks = $20, transfer_table_byte_offset = $0C },
    { duration_ticks = $20, transfer_table_byte_offset = $10 },
    { duration_ticks = $20, transfer_table_byte_offset = $0C },
    { duration_ticks = $20, transfer_table_byte_offset = $10 },
    { duration_ticks = $30, transfer_table_byte_offset = $18 },
    { duration_ticks = $40, transfer_table_byte_offset = $14 },
    { duration_ticks = $10, transfer_table_byte_offset = $18 },
    { duration_ticks = $20, transfer_table_byte_offset = $1C },
  ]
}

; Additional duration and transfer-offset pairs beyond the title loop limit of 44.
dataStruct TitlePortraitExtraSteps: TitlePortraitSteps, {
  steps = [
    { duration_ticks = $30, transfer_table_byte_offset = $14 },
    { duration_ticks = $20, transfer_table_byte_offset = $1C },
    { duration_ticks = $40, transfer_table_byte_offset = $14 },
  ]
}

; Load the opponent selection screen and process the seat confirmations before table setup.
RunOpponentSelection:
  PHP
  REP #$20
  JSR.w (FadeOutAndForceBlank & $FFFF)
  SEP #$20
  LDA.b #$80
  STA.w VMAIN
  LDA.b #$22
  STA.w BG12NBA
  LDA.b #$60
  STA.w BG1SC
  LDA.b #$70
  STA.w BG2SC
  JSR.w (ClearSceneTransferWorkspace & $FFFF)
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (ResetScrollAndDisplayQueue & $FFFF)
  LDA.b #$12
  STA.w $0630
  PHP
  JSR.w (ChangeSpcSequence & $FFFF)
  PLP
  LDA.b #$01
  PHA
  PLB
  LDX.w (CardTableScenePointers & $FFFF)
  STX.b $08
  LDA.l ((CardTableScenePointers + $2) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((CardTableScenePointers + $4) & $FFFF)
  STX.b $08
  LDA.l ((CardTableScenePointers + $6) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((OpponentMenuScenePointers + $10) & $FFFF)
  STX.b $08
  LDX.w ((OpponentMenuScenePointers + $12) & $FFFF)
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((OpponentMenuScenePointers + $C) & $FFFF)
  STX.b $08
  LDA.l ((OpponentMenuScenePointers + $E) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((OpponentMenuScenePointers + $4) & $FFFF)
  STX.b $08
  LDA.l ((OpponentMenuScenePointers + $6) & $7FFFFF)
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w ((OpponentMenuScenePointers + $14) & $FFFF)
  STX.b $08
  LDX.w ((OpponentMenuScenePointers + $16) & $FFFF)
  STX.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w #$000F
  STX.w PortraitFrameUploadMask & $FFFF
  LDX.w #$0000
  STX.w PortraitFrameSlotsBySeat & $FFFF
  STX.w (PortraitFrameSlotsBySeat + $02) & $FFFF
  STX.w (PortraitFrameSlotsBySeat + $04) & $FFFF
  STX.w (PortraitFrameSlotsBySeat + $06) & $FFFF
  JSR.w (UploadChangedPortraitFrames & $FFFF)
  JSR.w (UploadChangedPortraitFrames & $FFFF)
  JSR.w (UploadChangedPortraitFrames & $FFFF)
  JSR.w (UploadChangedPortraitFrames & $FFFF)
  LDX.w #$0101
  PHX
  PLB
  PLB
  REP #$20
  LDA.l ((OpponentMenuScenePointers + $18) & $7FFFFF)
  STA.b $20
  LDA.l ((OpponentMenuScenePointers + $1A) & $7FFFFF)
  STA.b $22
  LDY.w #$0000
  LDX.w #$0000
CopyNextOpponentMenuPaletteColor:
  LDA [$20],y
  STA.l $7FE000,x
  INY
  INY
  INX
  INX
  CPY.w #$0200
  BCC CopyNextOpponentMenuPaletteColor
  JSR.w (StageFirstOpponentPalette & $FFFF)
  JSR.w (StageSecondOpponentPalette & $FFFF)
  JSR.w (StageThirdOpponentPalette & $FFFF)
  JSR.w (UploadScenePalette & $FFFF)
  LDX.w #$0000
  PHA
  PLB
  PLB
  REP #$20
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (EnableNmiAndFadeIn & $FFFF)
  PLP
  LDA.w #$0010
  STA.w StagedSpriteXPositions & $FFFF
  LDA.w #$0058
  STA.w StagedSpriteYPositions & $FFFF
  LDA.w #$003E
  STA.w StagedSpriteLayoutIds & $FFFF
  STA.w $027A
  REP #$20
PollFirstOpponentSelection:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (CycleFirstOpponent & $FFFF)
  DEC.w $0234
  INC.w $023A
  LDX.w #$0001
  STX.w $0220
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$0080
  BNE PollFirstOpponentSelection
  LDA.w #$0000
  STA.w $027A
  LDA.w #$0004
  STA.w (PortraitFrameSlotsBySeat + $02) & $FFFF
  LDX.w #$0002
  STX.w PortraitFrameUploadMask & $FFFF
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDA.w #$0005
  STA.w (PortraitFrameSlotsBySeat + $02) & $FFFF
  LDX.w #$0002
  STX.w PortraitFrameUploadMask & $FFFF
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  LDA.w #$0000
  STA.w (PortraitFrameSlotsBySeat + $02) & $FFFF
  LDX.w #$0002
  STX.w PortraitFrameUploadMask & $FFFF
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDA.w #$0001
  STA.w $027A
  LDA.w #$0060
  STA.w StagedSpriteXPositions & $FFFF
  LDA.w #$0028
  STA.w StagedSpriteYPositions & $FFFF
  LDA.w #$003E
  STA.w StagedSpriteLayoutIds & $FFFF
  REP #$20
PollSecondOpponentSelection:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (CycleSecondOpponent & $FFFF)
  DEC.w $0234
  INC.w $023A
  LDX.w #$0001
  STX.w $0220
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$0080
  BNE PollSecondOpponentSelection
  LDA.w #$0000
  STA.w $027A
  LDX.w #$0004
  STX.w PortraitFrameUploadMask & $FFFF
  LDA.w #$0004
  STA.w (PortraitFrameSlotsBySeat + $04) & $FFFF
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDX.w #$0004
  STX.w PortraitFrameUploadMask & $FFFF
  LDA.w #$0005
  STA.w (PortraitFrameSlotsBySeat + $04) & $FFFF
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  LDX.w #$0004
  STX.w PortraitFrameUploadMask & $FFFF
  LDA.w #$0000
  STA.w (PortraitFrameSlotsBySeat + $04) & $FFFF
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDA.w #$0001
  STA.w $027A
  LDA.w #$00B0
  STA.w StagedSpriteXPositions & $FFFF
  LDA.w #$0058
  STA.w StagedSpriteYPositions & $FFFF
  LDA.w #$003E
  STA.w StagedSpriteLayoutIds & $FFFF
  REP #$20
  LDX.w #$0001
  STX.w PortraitAnimationEnabled & $FFFF
PollThirdOpponentSelection:
  JSR.w (WaitForInterrupt & $FFFF)
  JSR.w (UpdateJoypadPressEdges & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (CycleThirdOpponent & $FFFF)
  DEC.w $0234
  INC.w $023A
  LDX.w #$0001
  STX.w $0220
  LDA.w Joypad1PressEdges & $FFFF
  CMP.w #$0080
  BNE PollThirdOpponentSelection
  LDA.w #$0000
  STA.w $027A
  LDX.w #$0008
  STX.w PortraitFrameUploadMask & $FFFF
  LDA.w #$0004
  STA.w (PortraitFrameSlotsBySeat + $06) & $FFFF
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDX.w #$0008
  STX.w PortraitFrameUploadMask & $FFFF
  LDA.w #$0005
  STA.w (PortraitFrameSlotsBySeat + $06) & $FFFF
  JSR.w (WaitForFifteenInterrupts & $FFFF)
  LDX.w #$0008
  STX.w PortraitFrameUploadMask & $FFFF
  LDA.w #$0000
  STA.w (PortraitFrameSlotsBySeat + $06) & $FFFF
  JSR.w (WaitForTenInterrupts & $FFFF)
  LDA.w #$0000
  STA.w $027A
  JSR.w (ChooseBonusBoardCardLayouts & $FFFF)
  LDA.w #$0100
  STA.w PlayerScoresBcd & $FFFF
  LDA.w #$0200
  STA.w (PlayerScoresBcd + $02) & $FFFF
  LDA.w #$0200
  STA.w (PlayerScoresBcd + $04) & $FFFF
  LDA.w #$0200
  STA.w (PlayerScoresBcd + $06) & $FFFF
  LDX.w #$0000
  STX.w PortraitAnimationEnabled & $FFFF
  RTS

; Cycle the first seat with Left and Right, skipping the two portraits assigned to other seats.
CycleFirstOpponent:
  PHP
  REP #$20
  LDA.w Joypad1PressEdges & $FFFF
  BEQ ReturnFromFirstOpponentMove
  BIT.w #$0100
  BNE MoveFirstOpponentToPreviousPortrait
  BIT.w #$0200
  BNE MoveFirstOpponentToNextPortrait
  JML.l (ReturnFromFirstOpponentMove & $FFFF)
MoveFirstOpponentToPreviousPortrait:
  LDA.w $032C
  BEQ WrapFirstOpponentToLastPortrait
  CMP.w #$0001
  BEQ WrapFirstOpponentToLastPortrait
  DEC.w $032C
  JML.l (CheckPreviousFirstPortraitForDuplicate & $FFFF)

; Wrap the first seat from portrait 1 to portrait 12.
WrapFirstOpponentToLastPortrait:
  LDA.w #$000C
  STA.w $032C
CheckPreviousFirstPortraitForDuplicate:
  LDA.w $032C
  CMP.w $032E
  BEQ MoveFirstOpponentToPreviousPortrait
  CMP.w $0330
  BEQ MoveFirstOpponentToPreviousPortrait
  JML.l (RequestFirstOpponentFrame & $FFFF)
  JML.l (CheckNextFirstPortraitForDuplicate & $FFFF)
MoveFirstOpponentToNextPortrait:
  LDA.w $032C
  CMP.w #$000C
  BEQ WrapFirstOpponentToFirstPortrait
  INC.w $032C
  JML.l (CheckNextFirstPortraitForDuplicate & $FFFF)

; Wrap the first seat from portrait 12 to portrait 1.
WrapFirstOpponentToFirstPortrait:
  LDA.w #$0001
  STA.w $032C
CheckNextFirstPortraitForDuplicate:
  LDA.w $032C
  CMP.w $032E
  BEQ MoveFirstOpponentToNextPortrait
  CMP.w $0330
  BEQ MoveFirstOpponentToNextPortrait
RequestFirstOpponentFrame:
  LDX.w #$0002
  STX.w PortraitFrameUploadMask & $FFFF
  JSR.w (StageFirstOpponentPalette & $FFFF)
  WAI
  JSR.w (UploadScenePalette & $FFFF)
ReturnFromFirstOpponentMove:
  PLP
  RTS

; Cycle the second seat with Left and Right, skipping the two portraits assigned to other seats.
CycleSecondOpponent:
  PHP
  REP #$20
  LDA.w Joypad1PressEdges & $FFFF
  BEQ ReturnFromSecondOpponentMove
  BIT.w #$0100
  BNE MoveSecondOpponentToPreviousPortrait
  BIT.w #$0200
  BNE MoveSecondOpponentToNextPortrait
  JML.l (ReturnFromSecondOpponentMove & $FFFF)
MoveSecondOpponentToPreviousPortrait:
  LDA.w $032E
  BEQ WrapSecondOpponentToLastPortrait
  CMP.w #$0001
  BEQ WrapSecondOpponentToLastPortrait
  DEC.w $032E
  JML.l (CheckPreviousSecondPortraitForDuplicate & $FFFF)

; Wrap the second seat from portrait 1 to portrait 12.
WrapSecondOpponentToLastPortrait:
  LDA.w #$000C
  STA.w $032E
CheckPreviousSecondPortraitForDuplicate:
  LDA.w $032E
  CMP.w $032C
  BEQ MoveSecondOpponentToPreviousPortrait
  CMP.w $0330
  BEQ MoveSecondOpponentToPreviousPortrait
  JML.l (RequestSecondOpponentFrame & $FFFF)
MoveSecondOpponentToNextPortrait:
  LDA.w $032E
  CMP.w #$000C
  BEQ WrapSecondOpponentToFirstPortrait
  INC.w $032E
  JML.l (CheckNextSecondPortraitForDuplicate & $FFFF)

; Wrap the second seat from portrait 12 to portrait 1.
WrapSecondOpponentToFirstPortrait:
  LDA.w #$0001
  STA.w $032E
CheckNextSecondPortraitForDuplicate:
  LDA.w $032E
  CMP.w $032C
  BEQ MoveSecondOpponentToNextPortrait
  CMP.w $0330
  BEQ MoveSecondOpponentToNextPortrait
RequestSecondOpponentFrame:
  LDX.w #$0004
  STX.w PortraitFrameUploadMask & $FFFF
  JSR.w (StageSecondOpponentPalette & $FFFF)
  WAI
  JSR.w (UploadScenePalette & $FFFF)
ReturnFromSecondOpponentMove:
  PLP
  RTS

; Cycle the third seat with Left and Right, skipping the two portraits assigned to other seats.
CycleThirdOpponent:
  PHP
  REP #$20
  LDA.w Joypad1PressEdges & $FFFF
  BEQ ReturnFromThirdOpponentMove
  BIT.w #$0100
  BNE MoveThirdOpponentToPreviousPortrait
  BIT.w #$0200
  BNE MoveThirdOpponentToNextPortrait
  JML.l (ReturnFromThirdOpponentMove & $FFFF)
MoveThirdOpponentToPreviousPortrait:
  LDA.w $0330
  BEQ WrapThirdOpponentToLastPortrait
  CMP.w #$0001
  BEQ WrapThirdOpponentToLastPortrait
  DEC.w $0330
  JML.l (CheckPreviousThirdPortraitForDuplicate & $FFFF)

; Wrap the third seat from portrait 1 to portrait 12.
WrapThirdOpponentToLastPortrait:
  LDA.w #$000C
  STA.w $0330
CheckPreviousThirdPortraitForDuplicate:
  LDA.w $0330
  CMP.w $032C
  BEQ MoveThirdOpponentToPreviousPortrait
  CMP.w $032E
  BEQ MoveThirdOpponentToPreviousPortrait
  JML.l (RequestThirdOpponentFrame & $FFFF)
MoveThirdOpponentToNextPortrait:
  LDA.w $0330
  CMP.w #$000C
  BEQ WrapThirdOpponentToFirstPortrait
  INC.w $0330
  JML.l (CheckNextThirdPortraitForDuplicate & $FFFF)

; Wrap the third seat from portrait 12 to portrait 1.
WrapThirdOpponentToFirstPortrait:
  LDA.w #$0001
  STA.w $0330
CheckNextThirdPortraitForDuplicate:
  LDA.w $0330
  CMP.w $032C
  BEQ MoveThirdOpponentToNextPortrait
  CMP.w $032E
  BEQ MoveThirdOpponentToNextPortrait
RequestThirdOpponentFrame:
  LDX.w #$0008
  STX.w PortraitFrameUploadMask & $FFFF
  JSR.w (StageThirdOpponentPalette & $FFFF)
  WAI
  JSR.w (UploadScenePalette & $FFFF)
ReturnFromThirdOpponentMove:
  PLP
  RTS

; Decrement X from the configured delay on each interrupt.
WaitForConfiguredInterruptCount:
  REP #$20
  PHP
  LDX.w $0350
WaitEachConfiguredInterrupt:
  WAI
  DEX
  BNE WaitEachConfiguredInterrupt
  PLP
  RTS

; Enable NMI and increase display brightness between interrupt waits.
EnableNmiAndFadeIn:
  SEP #$20
  LDA.b #$81
  STA.w NMITIMEN
  CLI
  LDA.b #$00
BeginNextFadeInBrightnessStep:
  PHA
  LDX.w #$0002
WaitFadeInBrightnessInterrupt:
  JSR.w (WaitForInterrupt & $FFFF)
  DEX
  BNE WaitFadeInBrightnessInterrupt
  PLA
  INC
  STA.w INIDISP
  CMP.b #$0F
  BNE BeginNextFadeInBrightnessStep
  RTS

; Lower brightness in interrupt steps, then force the display blank.
FadeOutAndForceBlank:
  SEP #$20
  LDA.b #$0F
BeginNextFadeOutBrightnessStep:
  PHA
  LDX.w #$0002
WaitFadeOutBrightnessInterrupt:
  JSR.w (WaitForInterrupt & $FFFF)
  DEX
  BNE WaitFadeOutBrightnessInterrupt
  PLA
  DEC
  STA.w INIDISP
  CMP.b #$00
  BNE BeginNextFadeOutBrightnessStep
  JSR.w (WaitForInterrupt & $FFFF)
  LDA.b #$80
  STA.w INIDISP
  LDA.b #$00
  STA.w NMITIMEN
  RTS

; Enter the shared wait chain with twenty interrupt waits remaining.
WaitForTwentyInterrupts:
  WAI
  WAI
  WAI
  WAI
  WAI

; Enter the shared wait chain with fifteen interrupt waits remaining.
WaitForFifteenInterrupts:
  WAI
  WAI
  WAI
  WAI
  WAI

; Enter the shared wait chain with ten interrupt waits remaining.
WaitForTenInterrupts:
  WAI
  WAI

; Enter the shared wait chain with eight interrupt waits remaining.
WaitForEightInterrupts:
  WAI

; Enter the shared wait chain with seven interrupt waits remaining.
WaitForSevenInterrupts:
  WAI

; Enter the shared wait chain with six interrupt waits remaining.
WaitForSixInterrupts:
  WAI

; Enter the shared wait chain with five interrupt waits remaining.
WaitForFiveInterrupts:
  WAI
  WAI

; Enter the shared wait chain with three interrupt waits remaining.
WaitForThreeInterrupts:
  WAI

; Enter the shared wait chain with two interrupt waits remaining.
WaitForTwoInterrupts:
  WAI
  WAI
  RTS

; Adjust the staged BG scroll words for held directions and request a display update.
AdjustBgScrollFromDirectionalInput:
  PHP
  REP #$20
  LDA.w $021E
  BEQ SkipDirectionalScrollWhenDisabled
  LDA.w Joypad1Held & $FFFF
  AND.w #$0F00
  BEQ SkipDirectionalScrollWhenDisabled
  LDA.w Joypad1Held & $FFFF
  AND.w #$C0C0
  CMP.w #$0080
  BEQ BeginDirectionalScrollInput
  CMP.w #$8000
  BEQ BeginDirectionalScrollInput
  CMP.w #$0040
  BEQ BeginDirectionalScrollInput
  CMP.w #$4000
  BEQ BeginDirectionalScrollInput
SkipDirectionalScrollWhenDisabled:
  JML.l (ReturnFromBgScrollAdjustment & $FFFF)
BeginDirectionalScrollInput:
  LDX.w #$0000
  LDA.w Joypad1Held & $FFFF
  AND.w #$0080
  BEQ CheckBScrollModifier
  LDY.w Joypad1Held & $FFFF
  TYA
  AND.w #$0100
  CMP.w #$0100
  BNE CheckAScrollLeft
  DEC.w $0238,x
  LDA.w #$0001
  STA.w $0220
CheckAScrollLeft:
  TYA
  AND.w #$0200
  CMP.w #$0200
  BNE CheckAScrollDown
  INC.w $0238,x
  LDA.w #$0001
  STA.w $0220
CheckAScrollDown:
  TYA
  AND.w #$0400
  CMP.w #$0400
  BNE CheckAScrollUp
  DEC.w $0232,x
  LDA.w #$0001
  STA.w $0220
CheckAScrollUp:
  TYA
  AND.w #$0800
  CMP.w #$0800
  BNE CheckBScrollModifier
  INC.w $0232,x
  LDA.w #$0001
  STA.w $0220
CheckBScrollModifier:
  LDA.w Joypad1Held & $FFFF
  AND.w #$8000
  BEQ CheckYScrollModifier
  LDY.w Joypad1Held & $FFFF
  TYA
  AND.w #$0100
  CMP.w #$0100
  BNE CheckBScrollLeft
  DEC.w $023A,x
  LDA.w #$0001
  STA.w $0220
CheckBScrollLeft:
  TYA
  AND.w #$0200
  CMP.w #$0200
  BNE CheckBScrollDown
  INC.w $023A,x
  LDA.w #$0001
  STA.w $0220
CheckBScrollDown:
  TYA
  AND.w #$0400
  CMP.w #$0400
  BNE CheckBScrollUp
  DEC.w $0234,x
  LDA.w #$0001
  STA.w $0220
CheckBScrollUp:
  TYA
  AND.w #$0800
  CMP.w #$0800
  BNE CheckYScrollModifier
  INC.w $0234,x
  LDA.w #$0001
  STA.w $0220
CheckYScrollModifier:
  LDA.w Joypad1Held & $FFFF
  AND.w #$4000
  BEQ ReturnFromBgScrollAdjustment
  LDY.w Joypad1Held & $FFFF
  TYA
  AND.w #$0100
  CMP.w #$0100
  BNE CheckYScrollLeft
  DEC.w $023C,x
  LDA.w #$0001
  STA.w $0220
CheckYScrollLeft:
  TYA
  AND.w #$0200
  CMP.w #$0200
  BNE CheckYScrollDown
  INC.w $023C,x
  LDA.w #$0001
  STA.w $0220
CheckYScrollDown:
  TYA
  AND.w #$0400
  CMP.w #$0400
  BNE CheckYScrollUp
  DEC.w $0236,x
  LDA.w #$0001
  STA.w $0220
CheckYScrollUp:
  TYA
  AND.w #$0800
  CMP.w #$0800
  BNE ReturnFromBgScrollAdjustment
  INC.w $0236,x
  LDA.w #$0001
  STA.w $0220
ReturnFromBgScrollAdjustment:
  PLP
  RTS

; Consume the queued flag and write the staged scroll words to the PPU.
WriteQueuedBgScroll:
  PHP
  REP #$20
  LDA.w $0220
  BEQ ReturnFromQueuedScrollWrite
  STZ.w $0220
  SEP #$20
  LDA.w $0232
  STA.w BG1VOFS
  LDA.w $0233
  STA.w BG1VOFS
  LDA.w $0238
  STA.w BG1HOFS
  LDA.w $0239
  STA.w BG1HOFS
  LDA.w $0234
  STA.w BG2VOFS
  LDA.w $0235
  STA.w BG2VOFS
  LDA.w $023A
  STA.w BG2HOFS
  LDA.w $023B
  STA.w BG2HOFS
  LDA.w $0236
  STA.w BG3VOFS
  LDA.w $0237
  STA.w BG3VOFS
  LDA.w $023C
  STA.w BG3HOFS
  LDA.w $023D
  STA.w BG3HOFS
ReturnFromQueuedScrollWrite:
  PLP
  RTS

; Clear $0B00 bytes of scene workspace starting at the sprite X array.
ClearSceneSpriteWorkspace:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w StagedSpriteXPositions & $FFFF
  LDX.w #$1200
  LDY.w #$1201
  LDA.w #$0AFF
  MVN $00,$00
  PLP
  RTS

; Clear the three staging arrays, then seed the scene positions from the ROM records.
ClearSpriteStagingForGameplay:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w StagedSpriteXPositions & $FFFF
  LDX.w #$1200
  LDY.w #$1201
  LDA.w #$02FF
  MVN $00,$00
  LDX.w #$0000
  LDY.w #$0000
ReadNextSceneSpritePositionRecord:
  LDA.l SceneSpriteLayoutRecords & $FFFF,x
  CMP.w #$FFFF
  BEQ ReturnFromSceneSpriteStaging
  STA.w StagedSpriteXPositions & $FFFF,y
  STA.w RenderSpriteXPositions & $FFFF,y
  INX
  INX
  LDA.l SceneSpriteLayoutRecords & $FFFF,x
  STA.w StagedSpriteYPositions & $FFFF,y
  STA.w RenderSpriteYPositions & $FFFF,y
  INX
  INX
  LDA.w #$0010
  STA.w StagedSpriteLayoutIds & $FFFF,y
  INX
  INX
  INY
  INY
  CPY.w #$0100
  BCC ReadNextSceneSpritePositionRecord

; Clear the scene word at $1400 after the palette loop completes.
ClearPaletteSetupWord:
  LDA.w #$0000
  STA.w StagedSpriteLayoutIds & $FFFF
ReturnFromSceneSpriteStaging:
  PLP
  RTS
; Three-word rows contain X, Y and a layout value. A $FFFF X terminates the list.
dataStruct SceneSpriteLayoutRecords: SceneSpriteLayoutTable, {
  entries = [
    { x_pixels = $0010, y_pixels = $00E0, layout_id = $000E },
    { x_pixels = $0010, y_pixels = $00AF, layout_id = $0001 },
    { x_pixels = $001C, y_pixels = $00AF, layout_id = $0002 },
    { x_pixels = $0028, y_pixels = $00AF, layout_id = $0013 },
    { x_pixels = $0034, y_pixels = $00AF, layout_id = $0023 },
    { x_pixels = $0040, y_pixels = $00AF, layout_id = $0033 },
    { x_pixels = $004C, y_pixels = $00AF, layout_id = $0003 },
    { x_pixels = $0058, y_pixels = $00AF, layout_id = $0012 },
    { x_pixels = $0064, y_pixels = $00AF, layout_id = $003A },
    { x_pixels = $0070, y_pixels = $00AF, layout_id = $003B },
    { x_pixels = $007C, y_pixels = $00AF, layout_id = $003C },
    { x_pixels = $0088, y_pixels = $00AF, layout_id = $003D },
    { x_pixels = $0094, y_pixels = $00AF, layout_id = $0031 },
    { x_pixels = $00A0, y_pixels = $00AF, layout_id = $0027 },
    { x_pixels = $0000, y_pixels = $0000, layout_id = $0000 },
    { x_pixels = $00C0, y_pixels = $0038, layout_id = $0030 },
    { x_pixels = $0000, y_pixels = $0038, layout_id = $0030 },
    { x_pixels = $0040, y_pixels = $0038, layout_id = $0030 },
    { x_pixels = $0080, y_pixels = $0038, layout_id = $0030 },
    { x_pixels = $0000, y_pixels = $0000, layout_id = $0000 },
    { x_pixels = $0040, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $0034, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $0028, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $001C, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $0010, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $0090, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $0084, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $0078, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $006C, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $0060, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $00E0, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $00D4, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $00C8, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $00BC, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $00B0, y_pixels = $0028, layout_id = $0000 },
    { x_pixels = $0040, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $0034, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $0028, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $001C, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $0010, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $0090, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $0084, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $0078, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $006C, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $0060, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $00E0, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $00D4, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $00C8, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $00BC, y_pixels = $0068, layout_id = $0000 },
    { x_pixels = $00B0, y_pixels = $0068, layout_id = $0000 },
  ]
}

; Transfer $0280 bytes to VRAM word address $62C0 and clear the request flag.
UploadQueuedSceneTiles:
  PHP
  LDX.w $028C
  BEQ ReturnFromQueuedSceneTiles
  LDX.w #$62C0
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w $0274
  LDA.l (CardTableBackdrop00Packet & $7FFFFF),x
  TAX
  STX.w A1T0L
  LDX.w #$0280
  STX.w DAS0L
  REP #$20
  LDA.w #$0001
  STA.w A1B0
  LDA.w #$0001
  STA.w MDMAEN
  LDX.w #$0000
  STX.w $028C
ReturnFromQueuedSceneTiles:
  PLP
  RTS

; Copy a $30-byte strip from the staged tilemap after the next interrupt.
UploadQueuedCardTileStrip:
  PHP
  SEP #$20
  LDX.w $028A
  BEQ RestoreStatusAfterCardStripDma
  WAI
  LDX.w #$62A2
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$1000
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0030
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$0000
  STX.w $028A
RestoreStatusAfterCardStripDma:
  REP #$20
  PLP
  RTS

; During NMI, consume the queued source pointer and write a six-by-eight tile rectangle to BG1.
WriteQueuedCardMap:
  PHP
  REP #$20
  LDX.w CardMapUpdatePending & $FFFF
  BEQ ReturnFromQueuedCardMapWrite
  STZ.w CardMapUpdatePending & $FFFF
  LDX.w CardMapPositionOffset & $FFFF
  BNE LoadQueuedMapDestination
  REP #$20
LoadQueuedMapDestination:
  LDX.w CardMapPositionOffset & $FFFF
  LDA.l QueuedCardMapVramAddresses & $FFFF,x
  STA.w VMADDL
  STA.w $025A
  LDY.w #$0000
  LDX.w #$0006
  LDA.w #$0008
  STA.w $025C
WriteNextQueuedCardMapTile:
  LDA [$00],y
  STA.w VMDATAL
  INY
  INY
  DEX
  BNE WriteNextQueuedCardMapTile
  LDX.w #$0006
  LDA.w $025A
  CLC
  ADC.w #$0020
  STA.w $025A
  STA.w VMADDL
  DEC.w $025C
  BNE WriteNextQueuedCardMapTile
ReturnFromQueuedCardMapWrite:
  PLP
  RTS
; Destination VRAM word addresses indexed by the queued card map position.
QueuedCardMapVramAddresses:
  dw $6162, $6164, $6166, $6168, $616A, $616C, $616E, $6170
  dw $6172, $6174, $6242, $6244, $6246, $6248, $624A, $624C
  dw $624E, $6250, $6252, $6254

; Use the magic menu mode and frame phase to select a fixed-color change.
AdvanceMagicMenuPaletteCycle:
  REP #$20
  LDA.w $030C
  BEQ ReturnFromMagicPaletteCycle
  LDA.w $0278
  CLC
  ADC.w #$0100
  STA.w $0278
  LDA.w $0278
  CMP.w #$0600
  BCC ReturnFromMagicPaletteCycle
  LDA.w $0278
  AND.w #$0003
  STA.w $0278
  DEC.w $0278
  BPL SelectNextMagicPaletteCycleColor
  LDA.w #$0003
  STA.w $0278
SelectNextMagicPaletteCycleColor:
  REP #$20
  LDA.w $0278
  AND.w #$00FF
  ASL
  CLC
  ADC.w #MagicMenuCycleColors & $FFFF
  TAX
  STX.w A1T0L
  SEP #$20
  LDA.b #$76
  STA.w CGADD
  LDX.w #$2202
  STX.w DMAP0
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0006
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
ReturnFromMagicPaletteCycle:
  REP #$20
  RTS
; Three-color DMA windows use the first six words at CGRAM $76. Twelve stored colors follow.
MagicMenuCycleColors:
  includeAsset("../assets/graphics/magic-menu-cycle-colors.json", "snes.palette.bgr555")

; Send the low and high OAM tables in one $220-byte DMA after the renderer publishes them.
UploadShadowOam:
  PHP
  REP #$20
  LDA.w ShadowOamUploadPending & $FFFF
  BEQ ReturnFromShadowOamUpload
  STZ.w ShadowOamUploadPending & $FFFF
  SEP #$20
  LDX.w #$0000
  STX.w $2102
  LDX.w #$0400
  STX.w $4300
  LDX.w #$1D00
  STX.w $4302
  LDA.b #$00
  STA.w $4304
  LDX.w #$0220
  STX.w $4305
  LDA.b #$01
  STA.w $420B
ReturnFromShadowOamUpload:
  PLP
  RTS

; Preserve the status register across this empty near routine.
ReturnWithSavedStatus:
  PHP
  PLP
  RTS

; Test and clear the high-WRAM tilemap upload flag before the shared DMA path.
ServiceQueuedWorkRamTilemap:
  PHP
  REP #$20
  LDA.l $7EFEF2
  BEQ ReturnFromWorkRamTilemapService
  STZ.w $FEF2
  SEP #$20

; Transfer $0100 bytes from $7E:FF00 to VRAM word address $6021.
UploadWorkRamTilemapPage:
  LDX.w #$6021
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$FF00
  STX.w A1T0L
  LDA.b #$7E
  STA.w A1B0
  LDX.w #$0100
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
ReturnFromWorkRamTilemapService:
  PLP
  RTS

; Use the enabled menu-cycle flag to advance the fixed-color sequence.
AdvanceMenuPaletteCycle:
  REP #$20
  LDA.w $027A
  BEQ ReturnFromMenuPaletteCycle
  LDA.w $0278
  CLC
  ADC.w #$0100
  STA.w $0278
  LDA.w $0278
  CMP.w #$0600
  BCC ReturnFromMenuPaletteCycle
  LDA.w $0278
  AND.w #$0003
  STA.w $0278
  DEC.w $0278
  BPL SelectNextMenuPaletteCycleColor
  LDA.w #$0002
  STA.w $0278
SelectNextMenuPaletteCycleColor:
  REP #$20
  LDA.w $0278
  AND.w #$00FF
  ASL
  CLC
  ADC.w #MenuCycleColors & $FFFF
  TAX
  STX.w $4302
  SEP #$20
  LDA.b #$DD
  STA.w $2121
  LDX.w #$2202
  STX.w $4300
  LDA.b #$00
  STA.w $4304
  LDX.w #$0006
  STX.w $4305
  LDA.b #$01
  STA.w $420B
ReturnFromMenuPaletteCycle:
  REP #$20
  RTS
; Three-color DMA windows use the first five words at CGRAM $DD. Nine stored colors follow.
MenuCycleColors:
  includeAsset("../assets/graphics/menu-cycle-colors.json", "snes.palette.bgr555")

; Advance the victory fixed-color sequence while its enable flag is set.
AdvanceVictoryPaletteCycle:
  REP #$20
  LDA.w $027E
  BEQ ReturnFromVictoryPaletteCycle
  LDA.w $027C
  CLC
  ADC.w #$0100
  STA.w $027C
  LDA.w $027C
  CMP.w #$0600
  BCC ReturnFromVictoryPaletteCycle
  LDA.w $027C
  AND.w #$00FF
  STA.w $027C
  DEC.w $027C
  BPL SelectNextVictoryPaletteCycleColor
  LDA.w #$0003
  STA.w $027C
SelectNextVictoryPaletteCycleColor:
  REP #$20
  LDA.w $027C
  AND.w #$00FF
  ASL
  CLC
  ADC.w #VictoryCycleColors & $FFFF
  TAX
  STX.w A1T0L
  SEP #$20
  LDA.b #$E3
  STA.w CGADD
  LDX.w #$2202
  STX.w DMAP0
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0008
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
ReturnFromVictoryPaletteCycle:
  REP #$20
  RTS
; Four-color DMA windows use the first seven words at CGRAM $E3. One stored color follows.
VictoryCycleColors:
  includeAsset("../assets/graphics/victory-cycle-colors.json", "snes.palette.bgr555")

; Copy selected card records and column state into $7E:FE60.
StageCardRecordsInHighWorkRam:
  PHP
  REP #$20
  TSX
  TXA
  STA.l $7EFE76
  LDA.w WorkRamInspectionOffset & $FFFF
  STA.l $7EFE60
  TAX
  LDA.l $7E0000,x
  STA.l $7EFE68
  INX
  INX
  LDA.l $7E0000,x
  STA.l $7EFE70
  INX
  INX
  LDA.l $7E0000,x
  STA.l $7EFE78
  INX
  INX
  LDA.l $7E0000,x
  STA.l $7EFE62
  INX
  INX
  LDA.l $7E0000,x
  STA.l $7EFE6A
  INX
  INX
  LDA.l $7E0000,x
  STA.l $7EFE72
  INX
  INX
  LDA.l $7E0000,x
  STA.l $7EFE7A
  INX
  INX
  LDA.l $7E0000,x
  STA.l $7EFE64
  INX
  INX
  LDA.l $7E0000,x
  STA.l $7EFE6C
  INX
  INX
  LDA.l $7E0000,x
  STA.l $7EFE74
  INX
  INX
  LDA.l $7E0000,x
  STA.l $7EFE7C
  INX
  INX
  INX
  INX
  INX
  INX
  INX
  INX
  TSC
  STA.l $7EFE7E
  LDA.l $7EFEF0
  BEQ ReturnFromHighWorkRamCardStaging
  LDX.w #$0000
CompareNextHighWorkRamCardWord:
  LDA.l $7EFE60,x
  CMP.l $7EFED0,x
  BEQ AdvanceHighWorkRamCardRecord
  STA.l $7EFED0,x
  STA.l $7EFEF4
  TXY
  TXA
  ASL
  ASL
  ASL
  TAX
  INX
  INX
  LDA.l $7EFEF4
  XBA
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.l $7EFF00,x
  INX
  INX
  LDA.l $7EFEF4
  XBA
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.l $7EFF00,x
  INX
  INX
  LDA.l $7EFEF4
  LSR
  LSR
  LSR
  LSR
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.l $7EFF00,x
  INX
  INX
  LDA.l $7EFEF4
  AND.w #$000F
  CLC
  ADC.w #$24B0
  STA.l $7EFF00,x
  TYX
  LDA.w #$0001
  STA.l $7EFEF2
AdvanceHighWorkRamCardRecord:
  INX
  INX
  CPX.w #$0020
  BCC CompareNextHighWorkRamCardWord
ReturnFromHighWorkRamCardStaging:
  PLP
  RTS

; Select the active seat's hand and copy it into the play workspace.
LoadActiveSeatCardWorkspace:
  PHP
  REP #$20
  JSR.w (ClearPlayedCardStaging & $FFFF)
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  BEQ SelectPlayerHandForLoad
  CMP.w #$0001
  BEQ SelectFirstOpponentHandForLoad
  CMP.w #$0002
  BEQ SelectSecondOpponentHandForLoad
  CMP.w #$0003
  BEQ SelectThirdOpponentHandForLoad
  JML.l (ReturnFromHandWorkspaceLoad & $FFFF)
SelectPlayerHandForLoad:
  LDX.w #$0000
  JML.l (ReadActiveSeatHandRecord & $FFFF)
SelectFirstOpponentHandForLoad:
  LDX.w #$0020
  JML.l (ReadActiveSeatHandRecord & $FFFF)
SelectSecondOpponentHandForLoad:
  LDX.w #$0040
  JML.l (ReadActiveSeatHandRecord & $FFFF)
SelectThirdOpponentHandForLoad:
  LDX.w #$0060
  JML.l (ReadActiveSeatHandRecord & $FFFF)
ReadActiveSeatHandRecord:
  LDY.w #$0000
  LDA.w #$0000
  STA.w $0250
ReadNextActiveSeatHandWord:
  LDA.w SeatHandRecords & $FFFF,x
  STA.w $1720,y
  BEQ AdvanceActiveSeatHandRead
  INY
  INY
AdvanceActiveSeatHandRead:
  INC.w $0250
  INC.w $0250
  INX
  INX
  LDA.w $0250
  CMP.w #$0020
  BCC ReadNextActiveSeatHandWord
ReturnFromHandWorkspaceLoad:
  PLP
  RTS

; Select the active seat's hand record as the destination for the staged cards.
SaveActiveSeatCardWorkspace:
  PHP
  REP #$20
  LDA.w ActiveSeatIndex & $FFFF
  AND.w #$0003
  BEQ SelectPlayerHandForSave
  CMP.w #$0001
  BEQ SelectFirstOpponentHandForSave
  CMP.w #$0002
  BEQ SelectSecondOpponentHandForSave
  CMP.w #$0003
  BEQ SelectThirdOpponentHandForSave
  JML.l (ReturnFromHandWorkspaceSave & $FFFF)
SelectPlayerHandForSave:
  LDX.w #$0000
  JML.l (WriteActiveSeatHandRecord & $FFFF)
SelectFirstOpponentHandForSave:
  LDX.w #$0020
  JML.l (WriteActiveSeatHandRecord & $FFFF)
SelectSecondOpponentHandForSave:
  LDX.w #$0040
  JML.l (WriteActiveSeatHandRecord & $FFFF)
SelectThirdOpponentHandForSave:
  LDX.w #$0060
  JML.l (WriteActiveSeatHandRecord & $FFFF)
WriteActiveSeatHandRecord:
  LDY.w #$0000
  LDA.w #$0000
  STA.w $0250
WriteNextNonzeroActiveSeatCard:
  LDA.w $1720,y
  BEQ AdvanceActiveSeatHandWrite
  STA.w SeatHandRecords & $FFFF,x
  INX
  INX
AdvanceActiveSeatHandWrite:
  INY
  INY
  CPY.w #$0020
  BCC WriteNextNonzeroActiveSeatCard
ReturnFromHandWorkspaceSave:
  PLP
  RTS

; Propagate the zero at $1500 through an overlapping $0220-byte move.
ClearCardWorkRam1500:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $1500
  LDX.w #$1500
  LDY.w #$1501
  LDA.w #$021F
  MVN $00,$00
  PLP
  RTS

; Clear the short card-presence workspace before rebuilding it.
ClearCardPresenceShortRow:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $1500
  LDX.w #$1500
  LDY.w #$1501
  LDA.w #$013F
  MVN $00,$00
  PLP
  RTS

; Clear the candidate card-presence rows beginning at WRAM $1500.
ClearCardPresenceCandidateRows:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $1500
  LDX.w #$1500
  LDY.w #$1501
  LDA.w #$009F
  MVN $00,$00
  PLP
  RTS

; Propagate the zero at $15A0 through an overlapping $00A0-byte move.
ClearCardWorkRam15A0:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $15A0
  LDX.w #$15A0
  LDY.w #$15A1
  LDA.w #$009F
  MVN $00,$00
  PLP
  RTS

; Clear the card words beginning at WRAM $1720.
ClearPlayedCardStaging:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $1720
  LDX.w #$1720
  LDY.w #$1721
  LDA.w #$001F
  MVN $00,$00
  PLP
  RTS

; Clear the card workspace page beginning at WRAM $1640.
ClearCardWorkspace1640Page:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $1640
  LDX.w #$1640
  LDY.w #$1641
  LDA.w #$00FF
  MVN $00,$00
  PLP
  RTS

; Propagate the zero at $1640 through an overlapping $20-byte move.
ClearCardWorkRam1640:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $1640
  LDX.w #$1640
  LDY.w #$1641
  LDA.w #$001F
  MVN $00,$00
  PLP
  RTS

; Propagate the zero at $1660 through an overlapping $20-byte move.
ClearCardWorkRam1660:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $1660
  LDX.w #$1660
  LDY.w #$1661
  LDA.w #$001F
  MVN $00,$00
  PLP
  RTS

; Propagate the zero at $1680 through an overlapping $20-byte move.
ClearCardWorkRam1680:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $1680
  LDX.w #$1680
  LDY.w #$1681
  LDA.w #$001F
  MVN $00,$00
  PLP
  RTS

; Propagate the zero at $16A0 through an overlapping $20-byte move.
ClearCardWorkRam16A0:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $16A0
  LDX.w #$16A0
  LDY.w #$16A1
  LDA.w #$001F
  MVN $00,$00
  PLP
  RTS

; Propagate the zero at $16C0 through an overlapping $20-byte move.
ClearCardWorkRam16C0:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $16C0
  LDX.w #$16C0
  LDY.w #$16C1
  LDA.w #$001F
  MVN $00,$00
  PLP
  RTS

; Clear the card workspace row beginning at WRAM $16E0.
ClearCardWorkspace16E0Row:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $16E0
  LDX.w #$16E0
  LDY.w #$16E1
  LDA.w #$001F
  MVN $00,$00
  PLP
  RTS

; Propagate the zero at $1700 through an overlapping $20-byte move.
ClearCardWorkRam1700:
  PHP
  REP #$20
  LDA.w #$0000
  STA.w $1700
  LDX.w #$1700
  LDY.w #$1701
  LDA.w #$001F
  MVN $00,$00
  PLP
  RTS

; Copy $1B bytes from the working selection at $1720 to $1640.
CopyCardSelectionTo1640:
  PHP
  REP #$20
  LDX.w #$1720
  LDY.w #$1640
  LDA.w #$001A
  MVN $00,$00
  PLP
  RTS

; Copy $1B bytes from the working selection at $1720 to $1660.
CopyCardSelectionTo1660:
  PHP
  REP #$20
  LDX.w #$1720
  LDY.w #$1660
  LDA.w #$001A
  MVN $00,$00
  PLP
  RTS

; Copy $1B bytes from the working selection at $1720 to $1680.
CopyCardSelectionTo1680:
  PHP
  REP #$20
  LDX.w #$1720
  LDY.w #$1680
  LDA.w #$001A
  MVN $00,$00
  PLP
  RTS

; Copy $1B bytes from the working selection at $1720 to $16A0.
CopyCardSelectionTo16A0:
  PHP
  REP #$20
  LDX.w #$1720
  LDY.w #$16A0
  LDA.w #$001A
  MVN $00,$00
  PLP
  RTS

; Copy $1B bytes from the working selection at $1720 to $16C0.
CopyCardSelectionTo16C0:
  PHP
  REP #$20
  LDX.w #$1720
  LDY.w #$16C0
  LDA.w #$001A
  MVN $00,$00
  PLP
  RTS

; Copy $1B bytes from the working selection at $1720 to $16E0.
CopyCardSelectionTo16E0:
  PHP
  REP #$20
  LDX.w #$1720
  LDY.w #$16E0
  LDA.w #$001A
  MVN $00,$00
  PLP
  RTS

; Copy $1B bytes from the working selection at $1720 to $1700.
CopyCardSelectionTo1700:
  PHP
  REP #$20
  LDX.w #$1720
  LDY.w #$1700
  LDA.w #$001A
  MVN $00,$00
  PLP
  RTS

; Copy the staged player-card layout words into the played-card workspace.
CopyPlayerSpritesToPlayedCards:
  PHP
  REP #$20
  LDX.w #$1402
  LDY.w #$1720
  LDA.w #$001A
  MVN $00,$00
  PLP
  RTS

; Save the $A0-byte card-presence workspace for a later restore.
BackUpCardPresenceRows:
  PHP
  REP #$20
  LDX.w #$1500
  LDY.w #$15A0
  LDA.w #$009F
  MVN $00,$00
  PLP
  RTS

; Copy $00A0 bytes from the saved row at $15A0 back to $1500.
RestoreCardWorkRam1500:
  PHP
  REP #$20
  LDX.w #$15A0
  LDY.w #$1500
  LDA.w #$009F
  MVN $00,$00
  PLP
  RTS

; Mark each nonzero staged card ID in the presence table and duplicate wraparound ranks.
MarkStagedCardsPresent:
  PHP
  REP #$20
  LDY.w #$0000
ReadNextStagedPresenceCard:
  LDA.w $1720,y
  BEQ AdvanceStagedPresenceCardSlot
  ASL
  TAX
  LDA.w #$0001
  STA.w $1500,x
AdvanceStagedPresenceCardSlot:
  INY
  INY
  CPY.w #$001A
  BCC ReadNextStagedPresenceCard
  LDA.w $1502
  STA.w $151C
  LDA.w $1504
  STA.w $151E
  LDA.w $1522
  STA.w $153C
  LDA.w $1524
  STA.w $153E
  LDA.w $1542
  STA.w $155C
  LDA.w $1544
  STA.w $155E
  LDA.w $1562
  STA.w $157C
  LDA.w $1564
  STA.w $157E
  PLP
  RTS

; Sum rank and suit presence words into the derived card counters.
CountRanksAndSuitsInPresenceRows:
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

; Zero the staged scroll values, their update flags, and the matching PPU registers.
ResetScrollAndDisplayQueue:
  PHP
  REP #$20
  LDX.w #$0000
  STX.w $0232
  STX.w $0234
  STX.w $0236
  STX.w $0238
  STX.w $023A
  STX.w $023C
  STX.w $0220
  STX.w $021E
  STX.w SpriteSortEnabled & $FFFF
  STX.w SpriteSortFirstSlotOffset & $FFFF
  STX.w SpriteSortLastSlotOffset & $FFFF
  STX.w $030C
  SEP #$20
  LDA.b #$00
  STA.w BG1HOFS
  STA.w BG1HOFS
  STA.w BG1VOFS
  STA.w BG1VOFS
  STA.w BG2HOFS
  STA.w BG2HOFS
  STA.w BG2VOFS
  STA.w BG2VOFS
  STA.w BG3HOFS
  STA.w BG3HOFS
  STA.w BG3VOFS
  STA.w BG3VOFS
  STA.w BG4HOFS
  STA.w BG4HOFS
  STA.w BG4VOFS
  STA.w BG4VOFS
  STA.l $7EFEF0
  STA.l $7EFEF1
  STA.l $7EFEF2
  STA.l $7EFEF4
  PLP
  RTS

; Copy two portions of bank-$7F graphics on successive NMI updates.
UploadStagedSceneTilesInTwoPhases:
  PHP
  REP #$20
  LDA.w StagedSceneTilesUploadPhase & $FFFF
  CMP.w #$0001
  BEQ DmaFirstStagedSceneTileSegment
  CMP.w #$0002
  BEQ DmaSecondStagedSceneTileSegment
  JML.l (ReturnFromSceneTileUpload & $FFFF)
DmaFirstStagedSceneTileSegment:
  SEP #$20
  LDX.w #$2000
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0000
  STX.w A1T0L
  LDA.b #$7F
  STA.w A1B0
  LDX.w #$1000
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$0002
  STX.w StagedSceneTilesUploadPhase & $FFFF
  JML.l (ReturnFromSceneTileUpload & $FFFF)
DmaSecondStagedSceneTileSegment:
  SEP #$20
  LDX.w #$2800
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$1000
  STX.w A1T0L
  LDA.b #$7F
  STA.w A1B0
  LDX.w #$1400
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$0000
  STX.w StagedSceneTilesUploadPhase & $FFFF
ReturnFromSceneTileUpload:
  PLP
  RTS

; DMA one $100-byte tilemap strip from the staged 24-bit source.
UploadQueuedMapStrip:
  PHP
  REP #$20
  LDA.w MapStripUploadPending & $FFFF
  BEQ ReturnFromQueuedMapStripDma
  SEP #$20
  LDX.w #$65A3
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.b $08
  STX.w A1T0L
  LDA.b $0A
  STA.w A1B0
  LDX.w #$0100
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$0000
  STX.w MapStripUploadPending & $FFFF
ReturnFromQueuedMapStripDma:
  PLP
  RTS

; Select the requested CGRAM index and enter the two-byte palette upload.
ServiceSingleCgramColorQueue:
  PHP
  REP #$20
  LDA.w CgramColorUploadPending & $FFFF
  BEQ ReturnFromSingleColorDma
  SEP #$20
  LDA.w QueuedCgramColorIndex & $FFFF
  STA.w $2121

; Transfer two bytes from the bank $00 address in $0320, then clear the palette request.
UploadSingleCgramColor:
  LDX.w #$2202
  STX.w DMAP0
  LDX.w QueuedCgramSourceWordAddress & $FFFF
  STX.w A1T0L
  LDA.b #$00
  STA.w A1B0
  LDX.w #$0002
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  LDX.w #$0000
  STX.w CgramColorUploadPending & $FFFF
ReturnFromSingleColorDma:
  PLP
  RTS

; Read the five-byte mode, VRAM word address and byte count at [$08], then dispatch raw or
; compressed transfer.
LoadPpuTransferBlock:
  PHP
  SEP #$20
  REP #$10
  LDY.w #$0000
  LDA [$08],y
  STA.w $0306
  REP #$20
  INY
  LDA [$08],y
  STA.w $0308
  INY
  INY
  LDA [$08],y
  STA.w $030A
  INY
  INY
  LDX.w #$0000
  LDA.w #$0000
ClearNextPpuTransferBufferWord:
  STA.l $7F0000,x
  INX
  INX
  CPX.w $030A
  BCC ClearNextPpuTransferBufferWord
  SEP #$20
  LDA.w $0306
  BEQ DispatchUncompressedVramMode
  CMP.b #$01
  BEQ DispatchVramMode1
  CMP.b #$02
  BEQ DispatchVramMode2
  CMP.b #$03
  BEQ DispatchVramMode3

; Restore the caller’s flags and return when the packet’s mode byte is outside $00–$03.
RejectUnsupportedTransferMode:
  PLP
  RTS
DispatchUncompressedVramMode:
  JML.l (TransferUncompressedVramPacket & $FFFF)
DispatchVramMode1:
  JML.l (TransferMode1VramPacket & $FFFF)
DispatchVramMode2:
  JML.l (TransferMode2VramPacket & $FFFF)
DispatchVramMode3:
  JML.l (TransferMode3VramPacket & $FFFF)
TransferUncompressedVramPacket:
  REP #$20
  LDA.w $0300
  BEQ AdvanceToUncompressedVramPayload
  WAI
AdvanceToUncompressedVramPayload:
  LDA.b $08
  CLC
  ADC.w #$0005
  STA.b $08
  SEP #$20
  REP #$10
  LDX.w $0308
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.b $08
  STX.w A1T0L
  LDA.b $0A
  STA.w A1B0
  LDX.w $030A
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  PLP
  RTS
; The two mode-3 passes expand the packed runs into separate destinations.
TransferMode3VramPacket:
  SEP #$20
  REP #$10
  LDA [$08],y
  STA.w $0302
  LDX.w #$0000
  INY
ReadMode3FirstPassValue:
  LDA [$08],y
  CMP.w $0302
  BNE StoreNextMode3FirstPassValue
  INY
  LDA [$08],y
  BEQ BeginMode3SecondPass
  STA.w $0304
  INY
  LDA [$08],y
EmitMode3FirstPassRun:
  DEC.w $0304
  BEQ StoreNextMode3FirstPassValue
  STA.l $7F0000,x
  INX
  INX
  JML.l (EmitMode3FirstPassRun & $FFFF)
StoreNextMode3FirstPassValue:
  STA.l $7F0000,x
  INY
  INX
  INX
  JML.l (ReadMode3FirstPassValue & $FFFF)
BeginMode3SecondPass:
  INY
  LDA [$08],y
  STA.w $0302
  LDX.w #$0001
  INY
ReadMode3SecondPassValue:
  LDA [$08],y
  CMP.w $0302
  BNE StoreNextMode3SecondPassValue
  INY
  LDA [$08],y
  BEQ CheckMode3TransferPolicy
  STA.w $0304
  INY
  LDA [$08],y
EmitMode3SecondPassRun:
  DEC.w $0304
  BEQ StoreNextMode3SecondPassValue
  STA.l $7F0000,x
  INX
  INX
  JML.l (EmitMode3SecondPassRun & $FFFF)
StoreNextMode3SecondPassValue:
  STA.l $7F0000,x
  INY
  INX
  INX
  JML.l (ReadMode3SecondPassValue & $FFFF)
; The loader can leave the expanded bytes in WRAM for a later transfer.
CheckMode3TransferPolicy:
  LDA.w $0300
  BEQ DmaExpandedMode3Packet
  CMP.b #$02
  BEQ ReturnFromExpandedVramPacket
  WAI
DmaExpandedMode3Packet:
  SEP #$20
  REP #$10
  LDX.w $0308
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0000
  STX.w A1T0L
  LDA.b #$7F
  STA.w A1B0
  LDX.w $030A
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
ReturnFromExpandedVramPacket:
  PLP
  RTS
TransferMode1VramPacket:
  SEP #$20
  REP #$10
  LDA [$08],y
  STA.w $0302
  LDX.w #$0000
  INY
ReadNextMode1Value:
  LDA [$08],y
  CMP.w $0302
  BNE StoreNextMode1ExpandedByte
  INY
  LDA [$08],y
  BEQ CheckMode1TransferPolicy
  STA.w $0304
  INY
  LDA [$08],y
EmitMode1Run:
  DEC.w $0304
  BEQ StoreNextMode1ExpandedByte
  STA.l $7F0000,x
  INX
  JML.l (EmitMode1Run & $FFFF)
StoreNextMode1ExpandedByte:
  STA.l $7F0000,x
  INY
  INX
  JML.l (ReadNextMode1Value & $FFFF)
; A stage-only request returns with the expanded bytes in bank $7F.
CheckMode1TransferPolicy:
  LDA.w $0300
  BEQ DmaExpandedMode1Packet
  CMP.b #$02
  BEQ ReturnFromExpandedVramPacket
  WAI
DmaExpandedMode1Packet:
  SEP #$20
  REP #$10
  LDX.w $0308
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0000
  STX.w A1T0L
  LDA.b #$7F
  STA.w A1B0
  LDX.w $030A
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  PLP
  RTS
TransferMode2VramPacket:
  REP #$20
  REP #$10
  LDA [$08],y
  STA.w $0302
  INY
  INY
  LDX.w $0308
  STX.w VMADDL
  LDX.w #$0000
ReadNextMode2Value:
  LDA [$08],y
  CMP.w $0302
  BNE StoreNextMode2ExpandedWord
  INY
  INY
  LDA [$08],y
  BEQ CheckMode2TransferPolicy
  STA.w $0304
  INY
  INY
  LDA [$08],y
EmitMode2Run:
  DEC.w $0304
  BEQ StoreNextMode2ExpandedWord
  STA.l $7F0000,x
  INX
  INX
  JML.l (EmitMode2Run & $FFFF)
StoreNextMode2ExpandedWord:
  STA.l $7F0000,x
  INY
  INY
  INX
  INX
  JML.l (ReadNextMode2Value & $FFFF)
; A stage-only request skips the DMA after expanding the words.
CheckMode2TransferPolicy:
  LDA.w $0300
  BEQ DmaExpandedMode2Packet
  CMP.w #$0002
  BEQ ReturnFromMode2VramPacket
  WAI
DmaExpandedMode2Packet:
  SEP #$20
  REP #$10
  LDX.w $0308
  STX.w VMADDL
  LDX.w #$1801
  STX.w DMAP0
  LDX.w #$0000
  STX.w A1T0L
  LDA.b #$7F
  STA.w A1B0
  LDX.w $030A
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
ReturnFromMode2VramPacket:
  PLP
  RTS

; Upload the three initial SPC packets and initialize the APU command queue state.
InitializeBootAudio:
  PHP
  SEP #$30
  LDA.b #$00
  JSR.w (UploadSpcPacket & $FFFF)
  LDA.b #$01
  LDY.b #$F9
  JSR.w (UploadSpcPacket & $FFFF)
  LDA.b #$02
  LDY.b #$F9
  JSR.w (UploadSpcPacket & $FFFF)
  LDA.b #$FF
  STA.w $0632
  STA.w $062E
  JSR.w (SendSpcCommandF0 & $FFFF)
  PLP
  RTS

; Read a 24-bit packet pointer from $1E:8000 and send length-prefixed blocks to ARAM through the APU
; ports.
UploadSpcPacket:
  PHP
  STY.w $063A
  REP #$30
  AND.w #$00FF
  STA.w $0638
  ASL
  ADC.w $0638
  TAX
  LDA.l (SpcUploadPacketPointers & $7FFFFF),x
  AND.w #$7FFF
  TAY
  LDA.w #$8000
  STA.b $28
  SEP #$20
  LDA.l ((SpcUploadPacketPointers + $2) & $7FFFFF),x
  STA.b $2A
  TXA
  BEQ WaitForSpcIplReady
  LDA.w $0636
WaitForSpcCommandAcknowledgment:
  CMP.w APUIO2
  BNE WaitForSpcCommandAcknowledgment
RequestSpcUploadHandshake:
  LDA.w $063A
  STA.w APUIO0
; Packet zero enters here directly to wait for the boot handshake at both APU ports.
WaitForSpcIplReady:
  REP #$20
  LDA.w #$BBAA
  CMP.w APUIO0
  SEP #$20
  BNE RequestSpcUploadHandshake
  LDA.b #$CC
  BRA BeginSpcBlockHeader
BeginSpcBlockPayload:
  LDA [$28],y
  INY
  BPL PrepareSpcFirstPayloadByte
  LDY.w #$0000
  INC.b $2A
PrepareSpcFirstPayloadByte:
  XBA
  LDA.b #$00
  BRA WriteSpcPayloadAndSequence
ReadNextSpcPayloadByte:
  XBA
  LDA [$28],y
  INY
  BPL PresentSpcPayloadByte
  LDY.w #$0000
  INC.b $2A
PresentSpcPayloadByte:
  XBA
; The host advances its sequence byte only after the SPC acknowledges the current one.
WaitForSpcPayloadAcknowledgment:
  CMP.w APUIO0
  BNE WaitForSpcPayloadAcknowledgment
  INC
WriteSpcPayloadAndSequence:
  REP #$20
  STA.w APUIO0
  SEP #$20
  DEX
  BNE ReadNextSpcPayloadByte
WaitForSpcEndOfBlockAcknowledgment:
  CMP.w APUIO0
  BNE WaitForSpcEndOfBlockAcknowledgment
AdvanceSpcBlockSequence:
  ADC.b #$03
  BEQ AdvanceSpcBlockSequence
; Read the next length and destination across bank boundaries before selecting the upload action.
BeginSpcBlockHeader:
  PHA
  LDA [$28],y
  XBA
  INY
  BPL ReadSpcBlockLengthHigh
  LDY.w #$0000
  INC.b $2A
ReadSpcBlockLengthHigh:
  LDA [$28],y
  XBA
  TAX
  INY
  BPL ReadSpcBlockDestinationLow
  LDY.w #$0000
  INC.b $2A
ReadSpcBlockDestinationLow:
  LDA [$28],y
  XBA
  INY
  BPL WriteSpcBlockDestinationHigh
  LDY.w #$0000
  INC.b $2A
WriteSpcBlockDestinationHigh:
  LDA [$28],y
  STA.w APUIO3
  INY
  BPL WriteSpcBlockDestinationLow
  LDY.w #$0000
  INC.b $2A
WriteSpcBlockDestinationLow:
  XBA
  STA.w APUIO2
  CPX.w #$0001
  LDA.b #$00
  ROL
  STA.w APUIO1
  ADC.b #$7F
  PLA
  STA.w APUIO0
WaitForSpcBlockHeaderAcknowledgment:
  CMP.w APUIO0
  BNE WaitForSpcBlockHeaderAcknowledgment
  BVS BeginSpcBlockPayload
  SEP #$30
  LDA.b #$01
  STA.w $0636
  PLP
  RTS

; Send the next queued sound command once the previous APU port write is acknowledged.
FlushQueuedSpcPortCommand:
  PHP
  SEP #$30
  LDX.w $062E
  CPX.w $062C
  BEQ ReturnFromSpcPortQueueFlush
  LDA.w $2142
  CMP.w $0636
  BNE ReturnFromSpcPortQueueFlush
  INC
  STA.w $0636
  LDY.w $062C
  STY.w APUIO1
  LDA.w $0634
  CMP.b #$F0
  BCC PublishQueuedSpcCommandByte
  STZ.w APUIO2
  STY.w $2143
PublishQueuedSpcCommandByte:
  STA.w APUIO0
  INX
  INX
  TXA
  AND.b #$3F
  STA.w $062E
ReturnFromSpcPortQueueFlush:
  PLP
  RTS

; Compare requested and active sequence IDs before deciding whether to upload.
ChangeSpcSequence:
  SEP #$30
  LDA.w $0630
  CMP.w $0632
  BNE UploadChangedSpcSequence
  LDA.b #$FB
  JML.l (QueueSpcCommandWithoutParameters & $FFFF)
; Command $FA asks the driver to receive a payload and initialize its song header.
UploadChangedSpcSequence:
  STA.w $0632
  LDY.b #$FA
  JSR.w (UploadSpcPacket & $FFFF)
  REP #$30
  RTS

; Send audio command $F2 through the common port routine and return long.
SendSpcCommandF2:
  LDA.w #$00F2
  JSR.w (EnqueueSpcPortCommand & $FFFF)
  RTL

; Queue command $F0 with its index and parameter.
SendSpcCommandF0:
  SEP #$30
  LDA.b #$F0
  JSR.w (EnqueueSpcPortCommand & $FFFF)
  REP #$30
  RTS

; Send audio command $F6 through the common port routine and return long.
SendSpcCommandF6:
  LDA.w #$00F6
  JSR.w (EnqueueSpcPortCommand & $FFFF)
  RTL
QueueSpcCommandWithoutParameters:
  SEP #$30
  LDY.b #$00

; Stage the command and its parameters before advancing the audio queue.
EnqueueSpcPortCommand:
  SEP #$30
  STA.w $0642
  TYA
  STA.w $0644
  TXA
  INC
  INC
  AND.b #$3F
  STA.w $063E
  REP #$30
  RTS

; Store the next pair of queue offsets and wrap the cursor at $40 bytes.
AppendAudioQueueOffsets:
  LDX.w $063E
  STA.w $0642,x
  STZ.w $0644,x
  TXA
  INC
  INC
  AND.w #$003F
  STA.w $063E
  REP #$30
  RTS

; Enter the bank-$03 sprite renderer while preserving the caller's status.
RebuildShadowOam:
  PHP
  REP #$20
  JSL.l ((BuildShadowOamFromMetasprites & $FFFF) | $030000)
  PLP
  RTS

; Set DBR to bank $03 while updating the specified seat's score tiles.
UpdateScoreTilesForSeat:
  PHP
  REP #$20
  LDA.w #$0303
  PHA
  PLB
  PLB
  JSL.l ((BuildScoreTilesForSeat & $FFFF) | $030000)
  LDA.w #$0000
  PHA
  PLB
  PLB
  PLP
  RTS

; Set DBR to bank $03 while updating the active seat's score tiles.
UpdateScoreTilesForActiveSeat:
  PHP
  REP #$20
  LDA.w #$0303
  PHA
  PLB
  PLB
  JSL.l ((BuildScoreTilesForActiveSeat & $FFFF) | $030000)
  LDA.w #$0000
  PHA
  PLB
  PLB
  PLP
  RTS

; Gate display updates on the low bits of the frame divider.
AdvanceCardTableDisplayPhase:
  PHP
  REP #$20
  INC.w $021C
  LDA.w $021C
  AND.w #$000F
  CMP.w #$0001
  BEQ StartCardTablePhaseRefresh
  CMP.w #$0002
  BEQ StartCardTablePhaseRefresh
  CMP.w #$0003
  BEQ StartCardTablePhaseRefresh
  CMP.w #$0006
  BEQ StartCardTablePhaseRefresh
  CMP.w #$0007
  BEQ StartCardTablePhaseRefresh
  CMP.w #$0009
  BEQ StartCardTablePhaseRefresh
  CMP.w #$000A
  BEQ StartCardTablePhaseRefresh
  CMP.w #$000D
  BEQ StartCardTablePhaseRefresh
  JML.l (ReturnFromDisplayPhaseUpdate & $FFFF)
StartCardTablePhaseRefresh:
  LDA.w #$0000
  STA.w ActiveSeatIndex & $FFFF
  STA.w $04A0
  JSR.w (RebuildCandidatePagesFromHand & $FFFF)
  LDA.w $0510
  STA.w $1774
  LDA.w #$0001
  STA.w ActiveSeatIndex & $FFFF
  STA.w $04A2
  JSR.w (RebuildCandidatePagesFromHand & $FFFF)
  LDA.w $0510
  STA.w $1776
  LDA.w #$0002
  STA.w ActiveSeatIndex & $FFFF
  STA.w $04A4
  JSR.w (RebuildCandidatePagesFromHand & $FFFF)
  LDA.w $0510
  STA.w $1778
  LDA.w #$0003
  STA.w ActiveSeatIndex & $FFFF
  STA.w $04A6
  JSR.w (RebuildCandidatePagesFromHand & $FFFF)
  LDA.w $0510
  STA.w $177A
  LDX.w #$0000
  LDY.w #$0002
CompareNextCardTableSeatScore:
  LDA.w $1774,x
  CMP.w $1774,y
  BCS AdvanceSeatScoreComparison
  LDA.w $1774,x
  STA.w $0250
  LDA.w $1774,y
  STA.w $1774,x
  LDA.w $0250
  STA.w $1774,y
  LDA.w $04A0,x
  STA.w $0250
  LDA.w $04A0,y
  STA.w $04A0,x
  LDA.w $0250
  STA.w $04A0,y
AdvanceSeatScoreComparison:
  INY
  INY
  CPY.w #$0008
  BCC CompareNextCardTableSeatScore
  LDA.w $04A0
  ASL
  ASL
  ASL
  ASL
  ASL
  TAX
  LDY.w #$0000
SwapNextSeatHandCardWord:
  LDA.w SeatHandRecords & $FFFF,y
  STA.w $0250
  LDA.w SeatHandRecords & $FFFF,x
  STA.w SeatHandRecords & $FFFF,y
  STA.w $1402,y
  LDA.w $0250
  STA.w SeatHandRecords & $FFFF,x
  INX
  INX
  INY
  INY
  CPY.w #$0020
  BCC SwapNextSeatHandCardWord
ReturnFromDisplayPhaseUpdate:
  PLP
  RTS

; Skip the optional PPU setup when the WRAM word at $0CB4 is zero.
CheckOptionalPpuSetup:
  PHP
  REP #$20
  LDA.w OptionalPpuSetupFlag & $FFFF
  BEQ ReturnFromOptionalPpuPaletteUpload

; Render the copyright warning. If called during play, the scene reset clears all four hands.
BeginOptionalPpuSetup:
  LDA.w #$0000
  STA.w SuspendNmiDisplayServices & $FFFF
  JSR.w (FadeOutAndForceBlank & $FFFF)
  SEP #$20
  LDA.b #$80
  STA.w $2115
  LDA.b #$22
  STA.w $210B
  LDA.b #$60
  STA.w $2107
  LDA.b #$70
  STA.w $2108
  JSR.w (ClearSceneTransferWorkspace & $FFFF)
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (ResetScrollAndDisplayQueue & $FFFF)
  LDA.b #$03
  PHA
  PLB
  LDX.w #$BE58
  STX.b $08
  LDA.b #$03
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)
  LDX.w #OptionalPpuWarningMapTransfer & $FFFF
  STX.b $08
  LDA.b #$03
  STA.b $0A
  JSR.w (LoadPpuTransferBlock & $FFFF)

; After the alternate layout transfers, replace all 256 CGRAM colors from bank $03.
UploadOptionalPpuPalette:
  LDA.b #$00
  STA.w CGADD
  LDX.w #$2202
  STX.w DMAP0
  LDX.w #OptionalPpuWarningPalette & $FFFF
  STX.w A1T0L
  LDA.b #$03
  STA.w A1B0
  LDX.w #$0200
  STX.w DAS0L
  LDA.b #$01
  STA.w MDMAEN
  REP #$20
  JSR.w (ClearSceneSpriteWorkspace & $FFFF)
  JSR.w (RebuildShadowOam & $FFFF)
  JSR.w (EnableNmiAndFadeIn & $FFFF)
ReturnFromOptionalPpuPaletteUpload:
  PLP
  RTS

; The bytes encode REP #$30 in isolation. No entry has been identified before the zero padding.
Bank00TrailerWord:
  db $C2, $30

; Zero padding between the final code candidate and the cartridge header.
  fill $0215

; SNES internal cartridge header ($FFC0-$FFDF).
SNES_HEADER_TITLE:
  ; Cartridge title " FUCK ME".
  db $20, $20, $46, $55, $43, $4B, $20, $20, $4D, $45, $20, $20, $00, $00, $00, $00, $00, $00, $00, $00, $00

SNES_HEADER_MAP_MODE:
  db $00 ; SlowROM, LoROM map mode.

SNES_HEADER_CHIPSET:
  db $00 ; ROM only

SNES_HEADER_ROM_SIZE:
  db $00 ; Declared ROM size: 1 KiB.

SNES_HEADER_RAM_SIZE:
  db $00 ; Declared cartridge RAM size: none.

SNES_HEADER_REGION:
  db $00 ; Destination/region: Japan.

SNES_HEADER_DEVELOPER_ID:
  db $00 ; Legacy developer ID.

SNES_HEADER_VERSION:
  db $00 ; ROM revision 0.

SNES_HEADER_CHECKSUM_COMPLEMENT:
  dw $0000 ; Checksum complement (does not form a valid pair).

SNES_HEADER_CHECKSUM:
  dw $0000 ; ROM checksum (does not form a valid pair).

; SNES 65C816 interrupt vector table ($FFE0-$FFFF).
SNES_VECTOR_NATIVE_RESERVED_0:
  dw $0000 ; Native-mode reserved vector word.

SNES_VECTOR_NATIVE_RESERVED_1:
  dw $0000 ; Native-mode reserved vector word.

SNES_VECTOR_NATIVE_COP:
  dw $0000 ; Native-mode COP vector is unpopulated.

SNES_VECTOR_NATIVE_BRK:
  dw $0000 ; Native-mode BRK vector is unpopulated.

SNES_VECTOR_NATIVE_ABORT:
  dw $0000 ; Native-mode ABORT vector is unpopulated.

SNES_VECTOR_NATIVE_NMI:
  dw NmiHandler & $FFFF ; Native-mode NMI handler. Target bank is forced to $00 -> $00C94D.

SNES_VECTOR_NATIVE_RESERVED_2:
  dw $B013 ; Native-mode reserved vector word.

SNES_VECTOR_NATIVE_IRQ:
  dw IrqHandler & $FFFF ; Native-mode IRQ handler. Target bank is forced to $00 -> $00C9AC.

SNES_VECTOR_EMULATION_RESERVED_0:
  dw $0000 ; Emulation-mode reserved vector word.

SNES_VECTOR_EMULATION_RESERVED_1:
  dw $0000 ; Emulation-mode reserved vector word.

SNES_VECTOR_EMULATION_COP:
  dw $0000 ; Emulation-mode COP vector is unpopulated.

SNES_VECTOR_EMULATION_RESERVED_2:
  dw $0000 ; Emulation-mode reserved vector word.

SNES_VECTOR_EMULATION_ABORT:
  dw $0000 ; Emulation-mode ABORT vector is unpopulated.

SNES_VECTOR_EMULATION_NMI:
  dw NmiHandler & $FFFF ; Emulation-mode NMI handler. Target bank is forced to $00 -> $00C94D.

SNES_VECTOR_EMULATION_RESET:
  dw ResetEntry & $FFFF ; Emulation-mode RESET handler. Target bank is forced to $00 -> $00B013.

SNES_VECTOR_EMULATION_IRQ_BRK:
  dw IrqHandler & $FFFF ; Emulation-mode IRQ/BRK handler. Target bank is forced to $00 -> $00C9AC.
