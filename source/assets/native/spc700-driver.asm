; Cartridge boot packet 0. The following zero-length execute packet is stored in the bank source.
; Instruction boundaries come from matching SPC700 fetches in cold boot, earlier gameplay, and the ending and controller captures.
; Unfetched bytes stay literal except for the referenced duration and command tables.
spcblock $02C0

; Clear voice and driver state, initialize the DSP, then poll the S-CPU ports.
InitializeSoundDriver:
  CLRP
  MOV X,#$CF
  MOV SP,X
  MOV A,#$00
  MOV X,A

ClearDirectPageZero:
  MOV (X+),A
  CMP X,#$E0
  BNE ClearDirectPageZero
  SETP
  MOV X,A

ClearDirectPageOne:
  MOV (X+),A
  CMP X,#$B0
  BNE ClearDirectPageOne
  CLRP
  MOV X,A

ClearVoiceStatePage:
  MOV $0200+X,A
  INC X
  CMP X,#$C0
  BNE ClearVoiceStatePage
  CALL ConfigureInitialDspRegisters
  MOV A,#$40
  MOV $00FA,A
  MOV A,#$F1
  MOV $00F1,A
  MOV A,#$01
  MOV $B2,A
  MOV $00F6,A
  DEC A
  MOV $00F7,A

; Accumulate the timer counter and poll host commands while waiting for a driver tick.
PollHostAndWaitForDriverTick:
  CALL PollHostCommand
  MOV A,$00FD
  CLRC
  ADC A,$B1
  MOV $B1,A
  BEQ PollHostAndWaitForDriverTick
  DEC $B1
  MOV Y,#$02
  MOV A,#$F5
  PUSH Y
  PUSH A
  CLRC
  ADC $B0,#$80
  BPL CheckEchoDelayTransition
  JMP AdvanceMusicClock

CheckEchoDelayTransition:
  BBS7 $CD,AdvanceEchoDelayCounter
  MOV Y,#$6C
  MOV A,#$00
  CALL WriteDspRegister
  CMP $CC,$CD
  BEQ ApplyEchoMaskAndStereoLevels

AdvanceEchoDelayCounter:
  INC $CD
  BRA BeginPendingVoiceKeyOns

; Merge music and effect echo enables after the delay transition.
ApplyEchoMaskAndStereoLevels:
  MOV Y,#$4D
  MOV A,$B8
  EOR A,#$FF
  AND A,$BC
  OR A,$B7
  CALL WriteDspRegister
  MOV Y,#$2C
  MOV A,$CE
  CALL WriteDspRegister
  MOV Y,#$3C
  MOV A,$CF
  CALL WriteDspRegister

BeginPendingVoiceKeyOns:
  MOV X,#$07
  MOV Y,#$57
  MOV A,$BA
  OR A,$B5
  PUSH A

CheckEffectVoiceEnvelope:
  PUSH Y
  BBC7 $B5,RestoreDisplacedMusicVoice
  MOV A,$0238+Y
  MOV $A3,A
  MOV A,$0240+Y
  BRA WritePendingVoiceGainAndAdsr

; Restore the instrument, pitch and stereo registers after an effect releases the voice.
RestoreDisplacedMusicVoice:
  BBC7 $BD,CheckMusicVoiceEnvelope
  MOV A,$0250+X
  CALL RestoreStoredVoiceInstrument
  SETP
  CALL CalculateVoicePitch
  CALL UpdateVoiceStereoVolume

CheckMusicVoiceEnvelope:
  BBC7 $BA,AdvancePendingKeyOnMasks
  MOV A,$0238+X
  MOV $A3,A
  MOV A,$0240+X

WritePendingVoiceGainAndAdsr:
  MOV Y,#$07
  CALL WriteVoiceDspRegister
  MOV Y,#$05
  MOV A,$A3
  CALL WriteVoiceDspRegister

AdvancePendingKeyOnMasks:
  ASL $B5
  ASL $BD
  ASL $BA
  POP Y
  DEC Y
  DEC X
  BPL CheckEffectVoiceEnvelope
  MOV Y,#$5C
  MOV A,#$00
  CALL WriteDspRegister
  POP A
  MOV Y,#$4C
  JMP WriteDspRegister

AdvanceMusicClock:
  CLR7 $B0
  BBS6 $B0,BeginEffectVoiceTicks
  MOV $B3,#$80
  MOV $B9,$B8
  MOV X,#$07
  MOVW YA,$BE
  ADDW YA,$C0
  MOVW $A9,YA
  MOV Y,#$00
  MOV A,$C2
  ADDW YA,$A9
  MOV $A8,Y
  MOV $C2,A

ServiceMusicVoiceWithSequence:
  MOV A,$08+X
  OR A,$00+X
  BEQ AdvanceMusicVoiceAndVolumeRamp
  CALL TickVoiceNoteAndGate

AdvanceMusicVoiceAndVolumeRamp:
  DEC X
  ASL $B9
  LSR $B3
  BNE ServiceMusicVoiceWithSequence
  MOVW YA,$C7
  ADDW YA,$C9
  BCC StoreMusicVolumeRamp
  MOV $C7,#$00
  MOV $C8,#$00
  MOV Y,#$FF
  MOV A,Y

StoreMusicVolumeRamp:
  MOVW $C9,YA

BeginEffectVoiceTicks:
  SET7 $B0
  MOV $B3,#$80
  MOV $B9,#$00
  MOV X,#$57

AdvanceActiveEffectVoiceClock:
  MOV A,$B8
  AND A,$B3
  BEQ AdvanceEffectVoiceAndApplyKeyOffs
  MOV A,$0260+X
  MOV $AA,A
  MOV A,$0258+X
  MOV $A9,A
  MOV Y,#$00
  MOV A,$0268+X
  ADDW YA,$A9
  MOV $A8,Y
  MOV $0268+X,A
  CALL TickVoiceNoteAndGate

AdvanceEffectVoiceAndApplyKeyOffs:
  DEC X
  LSR $B3
  BNE AdvanceActiveEffectVoiceClock
  MOV A,#$4C
  MOV $00F2,A
  MOV A,$00F3
  MOV $A3,A
  MOV A,$B6
  OR A,$BB
  AND A,$A3
  MOV Y,#$5C
  MOV $B6,#$00
  MOV $BB,#$00
  JMP WriteDspRegister

SetVoiceReleaseGain:
  MOV Y,#$07
  MOV A,#$9E
  CALL WriteVoiceDspRegister

ClearVoiceAdsrEnable:
  MOV Y,#$05
  MOV A,$0238+X
  AND A,#$7F
  JMP WriteVoiceDspRegister

ConfigureInitialDspRegisters:
  MOV Y,#$03

WriteInitialDspRegisterLoop:
  MOV A,$0441+Y
  MOV $00F2,A
  MOV A,$0444+Y
  MOV $00F3,A
  DBNZ Y,WriteInitialDspRegisterLoop
  JMP ApplyEchoPreset
  db $2D,$3D,$5D,$00,$00,$32 ; $0442

; Read the S-CPU command ports and wait for the command latch to change.
PollHostCommand:
  MOV A,$00F4
  CMP A,$00F4
  BNE PollHostCommand
  MOV Y,A
  BEQ ReturnFromHostCommand
  PUSH A
  INC $B2
  CALL DispatchHostCommand
  MOV A,#$31
  MOV $00F1,A
  MOV A,$B2
  MOV $00F6,A
  POP A
  MOV $00F7,A

ReturnFromHostCommand:
  RET

DispatchHostCommand:
  CMP A,#$F0
  BCC WrapEffectIndexByCount
  JMP DispatchFClassHostCommand

WrapEffectIndexByCount:
  CMP A,$1600
  BCC ReadSelectedEffectHeader
  SETC
  SBC A,$1600
  BRA WrapEffectIndexByCount

; The $1600 upload starts with a count byte, one extra byte, then big-endian effect addresses.
ReadSelectedEffectHeader:
  ASL A
  MOV X,A
  MOV A,$1602+X
  MOV $A1,A
  MOV A,$1603+X
  MOV $A0,A
  OR A,$A1
  BEQ ReturnFromHostCommand
  MOV Y,#$00
  MOV A,($A0)+Y
  BNE StartEffectVoiceScan
  JMP ResetAndInitializeSong

; The header priority determines whether this effect can replace an active shadow voice.
StartEffectVoiceScan:
  MOV $A4,A
  MOV $B3,#$80
  MOV X,#$57

; Install effect cursors in the shadow channels for voices that pass the priority check.
ReadEffectVoicePointers:
  MOV Y,#$00
  INCW $A0
  MOV A,($A0)+Y
  MOV $A3,A
  INCW $A0
  MOV A,($A0)+Y
  MOV $A2,A
  MOV A,($A2)+Y
  CMP A,#$17
  BEQ FinishEffectVoiceScan
  MOV A,$A4
  CMP A,$0250+X
  BCC FinishEffectVoiceScan
  OR $B8,$B3
  CALL ClearVoiceStateFromNextField
  CALL SetVoiceReleaseGain
  MOV A,$A4
  MOV $0250+X,A
  MOVW YA,$A2
  MOV $08+X,Y
  MOV $00+X,A
  MOV A,#$10
  MOV $0100+X,A
  MOV A,#$B8
  MOV $0240+X,A
  MOV A,$00F5
  CLRC
  ADC A,#$80
  MOV $0248+X,A

FinishEffectVoiceScan:
  DEC X
  LSR $B3
  BNE ReadEffectVoicePointers
  MOV A,$B8
  EOR A,#$FF
  MOV $A4,A
  AND $B7,$A4
  AND $BA,$A4
  RET

ClearVoiceStateFromNextField:
  MOV A,X
  CLRC
  ADC A,#$08

ClearVoiceStateFields:
  MOV Y,A
  MOV A,#$00
  MOV $0200+Y,A
  MOV A,Y
  CLRC
  ADC A,#$08
  CMP A,#$C0
  BCC ClearVoiceStateFields
  SETP
  CALL PreserveVoiceIndexForClear
  CLRP

PreserveVoiceIndexForClear:
  PUSH X

ClearDirectPageVoiceFields:
  MOV A,#$00
  MOV (X),A
  MOV A,X
  CLRC
  ADC A,#$08
  MOV X,A
  CMP X,#$A0
  BCC ClearDirectPageVoiceFields
  POP X
  RET

DispatchFClassHostCommand:
  AND A,#$0F
  ASL A
  MOV X,A
  JMP (HostCommandHandlers+X)

; The low nibble of $F-class host commands indexes these little-endian ARAM destinations.
HostCommandHandlers:
  dw StopMusicAndEffects ; $F0
  dw BeginEffectStopScan ; $F1
  dw ResetMusicVoiceState ; $F2
  dw HostCommandF3Entry ; $F3
  dw HostCommandF4Entry ; $F4
  dw HostCommandF5Entry ; $F5
  dw HostCommandF6Entry ; $F6
  dw HostCommandF7Entry ; $F7
  dw HostCommandF8Entry ; $F8
  dw ReceiveUploadPacket ; $F9
  dw UploadAndStartMusicSequence ; $FA
  dw SelectUploadedSongHeader ; $FB
  dw HostCommandFCEntry ; $FC
  dw HostCommandFDEntry ; $FD

StopMusicAndEffects:
  CALL ResetMusicVoiceState

BeginEffectStopScan:
  MOV $B3,#$80
  MOV X,#$57

CheckEffectVoiceForStop:
  BBC7 $B8,AdvanceEffectVoiceStopMask
  CALL StopEffectVoiceAndQueueRestore

AdvanceEffectVoiceStopMask:
  DEC X
  ASL $B8
  LSR $B3
  BNE CheckEffectVoiceForStop
  MOV $B5,#$00
  MOV $B7,#$00
  RET

ResetMusicVoiceState:
  CALL StopMusicVoices
  MOV A,#$00
  MOV $BC,A
  MOV X,#$08

ClearMusicSequenceArrays:
  MOV $0200+X,A
  INC X
  CMP X,#$58
  BNE ClearMusicSequenceArrays
  SETP
  CALL StartMusicDirectPageClear
  CLRP

StartMusicDirectPageClear:
  MOV X,#$00

ClearMusicDirectPageLoop:
  MOV (X+),A
  CMP X,#$50
  BNE ClearMusicDirectPageLoop
  RET

; Host command $FA enters at $0571. Receive the payload before selecting the new song header.
UploadAndStartMusicSequence:
  CALL ReceiveUploadPacket

SelectUploadedSongHeader:
  MOV $A1,#$0D
  MOV $A0,#$1F

ResetAndInitializeSong:
  CALL ResetMusicVoiceState
  MOV Y,#$00
  MOV A,Y
  MOVW $C0,YA
  MOV $C4,A
  MOV $C5,A
  DEC A
  MOV $C3,A
  CALL ResetMusicVolumeRamp

; Load the eight big-endian channel pointers from the song header in ARAM.
InitializeMusicChannels:
  MOV X,#$07

; An initial end marker leaves that voice inactive.
ReadNextSongVoicePointer:
  MOV Y,#$00
  INCW $A0
  MOV A,($A0)+Y
  MOV $A3,A
  INCW $A0
  MOV A,($A0)+Y
  MOV $A2,A
  MOV A,($A2)+Y
  CMP A,#$17
  BEQ AdvanceSongVoicePointerIndex
  MOVW YA,$A2
  MOV $08+X,Y
  MOV $00+X,A
  MOV A,#$10
  MOV $0100+X,A
  MOV A,#$B8
  MOV $0240+X,A
  MOV A,#$80
  MOV $0248+X,A

AdvanceSongVoicePointerIndex:
  DEC X
  BPL ReadNextSongVoicePointer
  RET

; Entry address from the host dispatch table. Its body is still stored as bytes.
HostCommandFCEntry:
  db $E5,$F5,$00,$0D,$10,$03,$48,$FF,$BC,$2D,$8D,$69
  db $CF,$8F,$00,$A3,$CB,$A2,$AE,$8D,$03,$CF,$7A,$A2 ; $05C7
  db $8E,$10,$07,$DA,$A2,$8D,$00,$DD,$9A,$A2,$DA,$C0 ; $05D3
  db $6F

; Entry address from the host dispatch table. Its body is still stored as bytes.
HostCommandFDEntry:
  db $E5,$F5,$00,$C4,$C5,$6F

; Entry address from the host dispatch table. Its body is still stored as bytes.
HostCommandF3Entry:
  db $C2,$B0,$2F,$19

; Entry address from the host dispatch table. Its body is still stored as bytes.
HostCommandF4Entry:
  db $D2
  db $B0,$8F,$00,$BA,$8F,$80,$B3,$CD,$57,$E4,$B8,$24 ; $05EB
  db $B3,$D0,$03,$3F,$B1,$09,$1D,$4B,$B3,$D0,$F2,$6F ; $05F7

StopMusicVoices:
  MOV X,#$07
  MOV $B3,#$80

ReleaseMusicVoiceUnlessReassigned:
  MOV A,$B8
  AND A,$B3
  BNE AdvanceMusicVoiceStopMask
  CALL SetVoiceReleaseGain
  OR $BB,$B3

AdvanceMusicVoiceStopMask:
  DEC X
  LSR $B3
  BNE ReleaseMusicVoiceUnlessReassigned
  MOV $BA,#$00
  MOV $BD,#$00
  RET

; Entry address from the host dispatch table. Its body is still stored as bytes.
HostCommandF5Entry:
  db $CD,$FF,$2F,$02

; Entry address from the host dispatch table. Its body is still stored as bytes.
HostCommandF6Entry:
  db $CD,$01,$3E,$C6,$F0,$1C,$E5,$F6
  db $00,$05,$F7,$00,$F0,$1D,$E5,$F6,$00,$EC,$F7,$00 ; $062C
  db $0B,$C6,$F0,$0B,$3F,$55,$06,$8D,$FF,$DD,$9A,$C9 ; $0638
  db $DA,$C9,$6F,$8F,$00,$C9,$8F,$00,$CA,$2F,$06 ; $0644

ResetMusicVolumeRamp:
  MOV A,#$00
  MOV Y,A
  MOV X,A
  MOVW $C9,YA
  MOVW $C7,YA
  MOV $C6,X
  RET

; Entry address from the host dispatch table. Its body is still stored as bytes.
HostCommandF7Entry:
  db $B2,$B0,$6F

; Entry address from the host dispatch table. Its body is still stored as bytes.
HostCommandF8Entry:
  db $A2,$B0,$6F

; Accept a new S-CPU transfer with the IPL-style port handshake.
ReceiveUploadPacket:
  CALL StopMusicAndEffects
  MOV A,#$AA
  MOV $00F4,A
  MOV A,#$BB
  MOV $00F5,A

WaitForHostUploadMarker:
  MOV A,$00F4
  ; $0671 holds the literal marker byte for this compare.
  CMP A,#$CC
  BNE WaitForHostUploadMarker
  BRA ReadUploadDestinationAndLengthFlag

WaitForFirstUploadByte:
  MOV Y,$00F4
  BNE WaitForFirstUploadByte

CopyUploadByteAndAcknowledge:
  CMP Y,$00F4
  BNE CheckUploadCounterWrap
  MOV A,$00F5
  MOV $00F4,Y
  MOV ($A0)+Y,A
  INC Y
  BNE CopyUploadByteAndAcknowledge
  INC $A1
  BRA CopyUploadByteAndAcknowledge

CheckUploadCounterWrap:
  BPL CopyUploadByteAndAcknowledge
  CMP Y,$00F4
  BPL CopyUploadByteAndAcknowledge

; A nonzero transfer flag enters the data loop. A zero flag completes the handshake.
ReadUploadDestinationAndLengthFlag:
  MOV A,$00F6
  MOV Y,$00F7
  MOVW $A0,YA
  MOV Y,$00F4
  MOV A,$00F5
  BEQ PublishUploadCompleteHandshake
  MOV $00F4,Y
  BRA WaitForFirstUploadByte

PublishUploadCompleteHandshake:
  MOV $00F6,A
  INC A
  MOV $B2,A
  MOV A,$00FD
  MOV $B1,#$00
  MOV $00F4,Y
  RET

TickVoiceNoteAndGate:
  MOV $B4,$B3
  EOR $B4,#$FF
  MOV A,$18+X
  BEQ EnterSequenceReadWithReturnFrame
  MOV Y,$28+X
  MOV A,Y
  OR A,$20+X
  BEQ AdvanceVoiceSequence
  MOV A,$20+X
  SUBW YA,$A9
  BEQ ReleaseVoiceAfterGate
  BCS StoreRemainingGateTicks

ReleaseVoiceAfterGate:
  BBS7 $B9,SetExpiredGateToZero
  CALL ClearVoiceAdsrEnable

SetExpiredGateToZero:
  MOV Y,#$00
  MOV A,Y

StoreRemainingGateTicks:
  MOV $28+X,Y
  MOV $20+X,A

; Read more sequence bytes once the voice duration reaches zero.
AdvanceVoiceSequence:
  MOV A,$18+X
  SETC
  SBC A,$A8
  MOV $18+X,A
  BEQ EnterSequenceReadWithReturnFrame
  BCC EnterSequenceReadWithReturnFrame
  CMP A,#$C1
  BCS EnterSequenceReadWithReturnFrame
  JMP AdvanceVoicePitchModulator

EnterSequenceReadWithReturnFrame:
  MOV Y,#$06
  MOV A,#$FC
  PUSH Y
  PUSH A
  JMP ReadMusicCommand

; Use the upper bits to index the duration table and the low five bits as a note or rest.
DecodeNoteOrRest:
  PUSH A
  XCN A
  LSR A
  AND A,#$07
  DEC A
  MOV Y,A
  MOV A,$10+X
  AND A,#$30
  BNE SelectAlternateOrOneShotDuration
  MOV A,$07EF+Y
  BRA AddNoteDurationAndCheckForRest

SelectAlternateOrOneShotDuration:
  AND A,#$10
  BNE ReadAndClearOneShotDuration
  MOV A,$07E8+Y
  BRA AddNoteDurationAndCheckForRest

ReadAndClearOneShotDuration:
  MOV A,$10+X
  AND A,#$EF
  MOV $10+X,A
  MOV A,$07F6+Y

AddNoteDurationAndCheckForRest:
  CLRC
  ADC A,$18+X
  MOV $18+X,A
  POP A
  AND A,#$1F
  BNE ApplyOctaveAndSongTranspose
  RET

ApplyOctaveAndSongTranspose:
  PUSH A
  MOV A,$10+X
  AND A,#$0F
  MOV Y,A
  POP A
  CLRC
  ADC A,$07FD+Y
  BBS7 $B0,ApplyVoiceTransposeAndFinePitch
  CLRC
  ADC A,$C4

ApplyVoiceTransposeAndFinePitch:
  CLRC
  ADC A,$0210+X
  MOV $A1,A
  MOV $A0,#$00
  MOV Y,#$00
  MOV A,$0218+X
  BPL ClampNotePitch
  DEC Y

ClampNotePitch:
  ADDW YA,$A0
  CMP Y,#$61
  BCC PrepareNotePitchSlide
  MOV Y,#$60

; Reuse the current pitch only when the previous gate remains active.
PrepareNotePitchSlide:
  SETP
  MOVW $A2,YA
  MOV A,$00+X
  MOV $A4,A
  CLR0 $A4
  MOV A,$28+X
  BEQ StartAtNewPitch
  MOV A,$40+X
  BEQ StartAtNewPitch
  CMP A,$A3
  BNE SelectPitchSlideDirection

StartAtNewPitch:
  MOV A,$A2
  BRA StoreNotePitchAndVoiceFlags

SelectPitchSlideDirection:
  BCS SelectFallingPitchSlide
  SET1 $A4
  BRA StartSlideFromPreviousPitch

SelectFallingPitchSlide:
  CLR1 $A4

StartSlideFromPreviousPitch:
  INC $A4
  MOV Y,$40+X
  MOV A,$48+X

StoreNotePitchAndVoiceFlags:
  PUSH A
  MOV A,$A4
  MOV $00+X,A
  MOV A,$A3
  MOV $40+X,A
  MOV A,$A2
  MOV $48+X,A
  POP A
  MOV $30+X,Y
  MOV $38+X,A
  CLRP
  MOV A,$10+X
  BMI RefreshVoicePitchAndStereoVolume
  MOV A,$0100+X
  MOV Y,A
  AND A,#$10
  BEQ QueueEffectVoiceKeyOn
  MOV A,Y
  AND A,#$3F
  MOV $0100+X,A
  MOV A,#$00
  MOV $0120+X,A

QueueEffectVoiceKeyOn:
  BBC7 $B0,QueueMusicVoiceKeyOn
  OR $B5,$B3
  OR $B6,$B3
  BRA SetEarlyVoiceRelease

QueueMusicVoiceKeyOn:
  BBS7 $B9,UpdateVoiceArticulation
  OR $BA,$B3
  OR $BB,$B3

SetEarlyVoiceRelease:
  CALL SetVoiceReleaseGain

RefreshVoicePitchAndStereoVolume:
  BBS7 $B9,UpdateVoiceArticulation
  SETP
  CALL CalculateVoicePitch
  CALL UpdateVoiceStereoVolume

UpdateVoiceArticulation:
  MOV A,$10+X
  MOV Y,A
  AND A,#$7F
  MOV $A3,A
  MOV A,Y
  AND A,#$40
  ASL A
  OR A,$A3
  MOV $10+X,A
  BPL ScaleGateDuration
  MOV Y,#$00
  MOV A,Y
  BRA StoreNoteGateDuration

ScaleGateDuration:
  MOV Y,$18+X
  MOV A,$0208+X
  MUL YA

StoreNoteGateDuration:
  MOV $28+X,Y
  MOV $20+X,A
  RET

; Seven duration values indexed by bits 5–7 of a note or rest.
AlternateNoteDurations:
  db $02,$04,$08,$10,$20,$40,$80 ; $07E8

; Default duration values, in sequence ticks.
DefaultNoteDurations:
  db $03,$06,$0C,$18,$30,$60,$C0 ; $07EF

; The note decoder clears the one-shot mode flag after selecting this table.
OneShotNoteDurations:
  db $00,$09,$12,$24,$48,$90,$00 ; $07F6

; Base pitch indices selected by the low nibble of the voice flags.
OctavePitchOffsets:
  db $00,$0C,$18,$24,$30,$3C,$48,$54,$18,$24,$30,$3C
  db $48,$54,$60,$6C ; $0809

; Bytes below $20 index the command table. Bytes $20 and above return to the note decoder.
ReadMusicCommand:
  CALL ReadSequenceByte
  CMP A,#$20
  BCS ReturnSequenceByte
  MOV $A7,A
  MOV Y,#$08
  PUSH Y
  MOV Y,#$0D
  PUSH Y
  ASL A
  MOV Y,A
  MOV A,$083C+Y
  PUSH A
  MOV A,$083B+Y
  PUSH A
  CMP Y,#$08
  BCC ReturnSequenceByte

; Read and increment the channel’s little-endian cursor held in split direct-page arrays.
ReadSequenceByte:
  MOV Y,$08+X
  MOV A,$00+X
  MOVW $A0,YA
  MOV Y,#$00
  MOV A,($A0)+Y
  INC $00+X
  BNE ReturnSequenceByte
  INC $08+X

ReturnSequenceByte:
  RET

; Little-endian handler pointers. Opcodes $00–$03 take no operand. Others enter after a one-byte read.
SequenceCommandHandlers:
  dw ToggleAlternateLengthMode ; $00
  dw ToggleNoteGateFlag ; $01
  dw SetOneShotLengthMode ; $02
  dw ToggleVoiceFlag08 ; $03
  dw SetVoiceFlags ; $04
  dw SetTempoOrEffectRate ; $05
  dw SetVoiceGateRatio ; $06
  dw SetVoiceVolume ; $07
  dw SelectVoiceInstrument ; $08
  dw SetVoiceOctave ; $09
  dw SetSongTranspose ; $0A
  dw SetVoiceTranspose ; $0B
  dw SetVoiceFinePitch ; $0C
  dw StoreVoiceEffectByte0128 ; $0D
  dw SelectLoopCounter0 ; $0E
  dw SelectLoopCounter1 ; $0F
  dw SelectLoopCounter2 ; $10
  dw SelectLoopCounter3 ; $11
  dw SelectLoopCounter0 ; $12
  dw SelectLoopCounter1 ; $13
  dw SelectLoopCounter2 ; $14
  dw SelectLoopCounter3 ; $15
  dw JumpSequence ; $16
  dw EndVoiceSequence ; $17
  dw SetVoicePan ; $18
  dw SetSongVolume ; $19
  dw SetVoiceEffectParameter ; $1A
  dw SelectEchoPreset ; $1B
  dw SetVoiceEcho ; $1C
  dw SetVoiceKeyOnGain ; $1D
  dw ReturnSequenceByte ; $1E
  dw ReturnSequenceByte ; $1F

ToggleAlternateLengthMode:
  MOV A,#$20
  BRA ToggleVoiceFlagsByMask

ToggleNoteGateFlag:
  MOV A,#$40
  BRA ToggleVoiceFlagsByMask

SetOneShotLengthMode:
  MOV A,#$10
  OR A,$10+X
  BRA StoreVoiceFlags

ToggleVoiceFlag08:
  MOV A,#$08

ToggleVoiceFlagsByMask:
  EOR A,$10+X

StoreVoiceFlags:
  MOV $10+X,A
  RET

; The music path initializes the timing accumulator at $BE and clears $C2.
SetTempoOrEffectRate:
  PUSH A
  CALL ReadSequenceByte
  POP Y
  BBC7 $B0,StoreMusicClockRate
  MOV $0258+X,A
  MOV A,Y
  MOV $0260+X,A
  MOV A,#$00
  MOV $0268+X,A
  RET

StoreMusicClockRate:
  MOVW $BE,YA
  MOV $C2,#$00
  RET

; Save the note gate multiplier used by DecodeNoteOrRest.
SetVoiceGateRatio:
  MOV $0208+X,A
  RET

SetVoiceVolume:
  MOV Y,A
  CALL UseFullVolumeCurveInput
  BBS7 $B0,StoreVoiceVolume
  PUSH A
  MOV Y,$1601
  CALL UseFullVolumeCurveInput
  POP Y
  MUL YA
  MOV A,Y

StoreVoiceVolume:
  MOV $0230+X,A
  RET

; Read six bytes from $325C + instrument × 6. Copy the first four to SRCN, ADSR1, ADSR2 and GAIN.
SelectVoiceInstrument:
  BBS7 $B0,ApplyVoiceInstrumentPreset
  INC A
  MOV $0250+X,A
  BBS7 $B9,ReturnFromInstrumentPreset

RestoreStoredVoiceInstrument:
  DEC A

; Each instrument record is six bytes, including SRCN and the DSP envelope parameters.
ApplyVoiceInstrumentPreset:
  MOV Y,#$06
  MUL YA
  MOVW $A0,YA
  CLRC
  ADC $A0,#$5C
  ADC $A1,#$32
  MOV Y,#$01
  MOV A,($A0)+Y
  MOV $0238+X,A
  DEC Y
  PUSH X
  MOV A,X
  XCN A
  AND A,#$70
  OR A,#$04
  MOV X,A

WriteInstrumentDspRegisters:
  MOV A,($A0)+Y
  MOV $00F2,X
  MOV $00F3,A
  INC X
  INC Y
  CMP Y,#$04
  BNE WriteInstrumentDspRegisters
  POP X
  MOV A,($A0)+Y
  MOV $0220+X,A
  INC Y
  MOV A,($A0)+Y
  MOV $0228+X,A

ReturnFromInstrumentPreset:
  RET

; Replace the low three bits used to index the note pitch base.
SetVoiceOctave:
  MOV $A3,A
  MOV A,$10+X
  AND A,#$F8
  OR A,$A3
  MOV $10+X,A
  RET

SetSongTranspose:
  BBS7 $B0,ReturnFromSongTranspose
  MOV $C4,A

ReturnFromSongTranspose:
  RET

SetVoiceTranspose:
  MOV $0210+X,A
  RET

SetVoiceFinePitch:
  MOV $0218+X,A
  RET

StoreVoiceEffectByte0128:
  MOV $0128+X,A
  RET

SelectLoopCounter0:
  MOV Y,#$30
  BRA HandleCountedLoop

SelectLoopCounter1:
  MOV Y,#$38
  BRA HandleCountedLoop

SelectLoopCounter2:
  MOV Y,#$40
  BRA HandleCountedLoop

SelectLoopCounter3:
  MOV Y,#$48

; A live loop takes the big-endian target. An exhausted loop skips both target bytes.
HandleCountedLoop:
  MOV $A3,A
  MOV $A0,Y
  MOV A,X
  CLRC
  ADC A,$A0
  MOV Y,A
  MOV $A1,#$00
  MOV $A0,#$00
  CMP $A7,#$12
  BCS DecrementSequenceLoopCounter
  MOV A,($A0)+Y
  BEQ InitializeSequenceLoopCounter
  DEC A
  MOV ($A0)+Y,A
  BEQ SkipSequencePointerOperand
  BRA ReadCountedLoopTarget

InitializeSequenceLoopCounter:
  MOV A,$A3
  MOV ($A0)+Y,A
  BRA ReadCountedLoopTarget

; Only the final iteration consumes and skips the stored target operand.
DecrementSequenceLoopCounter:
  MOV A,($A0)+Y
  DEC A
  BNE SkipSequencePointerOperand
  MOV ($A0)+Y,A
  MOV A,$A3
  CALL SetVoiceFlags

; Read the high byte of a counted loop target.
ReadCountedLoopTarget:
  CALL ReadSequenceByte

; The high byte is in A. Read the low byte and replace the sequence cursor.
JumpSequence:
  PUSH A
  CALL ReadSequenceByte
  MOV $00+X,A
  POP A
  MOV $08+X,A
  RET

SkipSequencePointerOperand:
  MOV A,#$02
  CLRC
  ADC A,$00+X
  MOV $00+X,A
  BCC ReturnFromSequencePointerChange
  INC $08+X

ReturnFromSequencePointerChange:
  RET

; Preserve bits 7, 4 and 0–2 while updating flags 3, 5 and 6.
SetVoiceFlags:
  MOV $A3,A
  MOV A,$10+X
  AND A,#$97
  OR A,$A3
  MOV $10+X,A
  RET

; Leave the sequence decoder and clear the channel cursor or the effect voice allocation.
EndVoiceSequence:
  POP A
  POP A
  POP A
  POP A
  BBS7 $B0,ReleaseEffectVoiceOwnership
  MOV A,#$00
  MOV $08+X,A
  MOV $00+X,A
  MOV $0250+X,A
  BBS7 $B9,ReturnFromEndVoiceSequence
  CALL SetVoiceReleaseGain
  OR $BB,$B3

ReturnFromEndVoiceSequence:
  RET

ReleaseEffectVoiceOwnership:
  AND $B8,$B4
  AND $B7,$B4

StopEffectVoiceAndQueueRestore:
  MOV A,#$00
  MOV $0250+X,A
  CALL SetVoiceReleaseGain
  OR $B6,$B3
  PUSH X
  MOV A,X
  SETC
  SBC A,#$50
  MOV X,A
  MOV A,$0250+X
  BEQ RestoreVoiceIndexAfterStop
  OR $BD,$B3
  BBS6 $B0,RestoreVoiceIndexAfterStop
  MOV A,$10+X
  BPL RestoreVoiceIndexAfterStop
  OR $BA,$B3

RestoreVoiceIndexAfterStop:
  POP X
  RET

SetVoicePan:
  CLRC
  ADC A,#$80
  MOV $0248+X,A
  RET

SetSongVolume:
  BBS7 $B0,ReturnFromSongVolume
  MOV Y,A
  CALL UseFullVolumeCurveInput
  MOV $C3,A

ReturnFromSongVolume:
  RET

SetVoiceEffectParameter:
  PUSH A
  CALL ReadSequenceByte
  POP Y
  CMP Y,#$03
  BNE StoreIndexedVoiceEffectParameter
  XCN A
  MOV $A3,A
  MOV A,$0100+X
  AND A,#$EF
  OR A,$A3
  MOV $0100+X,A
  RET

StoreIndexedVoiceEffectParameter:
  PUSH A
  MOV A,#$08
  MUL YA
  MOV $A4,X
  CLRC
  ADC A,$A4
  MOV Y,A
  POP A
  MOV $0108+Y,A
  RET

SelectEchoPreset:
  CALL ReadSequenceByte
  MOV Y,#$08
  MUL YA
  CMP A,$CB
  BEQ ReturnFromEchoPreset
  MOV $CB,A

ApplyEchoPreset:
  PUSH X
  MOV X,A
  MOV Y,#$0C
  MOV A,$0D10+X
  CALL WriteDspRegister
  MOV Y,#$1C
  MOV A,$0D11+X
  CALL WriteDspRegister
  MOV A,$0D12+X
  MOV $CE,A
  MOV A,$0D13+X
  MOV $CF,A
  CALL DisableEchoWritesAndClearLevels
  MOV Y,#$6D
  MOV A,$0D14+X
  CALL WriteDspRegister
  MOV A,#$7D
  MOV $00F2,A
  MOV A,$00F3
  AND A,#$0F
  INC A
  EOR A,#$FF
  BBC7 $CD,SetEchoDelayAndLoadFilter
  CLRC
  ADC A,$CD

SetEchoDelayAndLoadFilter:
  MOV $CD,A
  MOV A,$0D15+X
  MOV $00F3,A
  INC A
  MOV $CC,A
  MOV Y,#$0D
  MOV A,$0D16+X
  CALL WriteDspRegister
  MOV A,$0D17+X
  CALL LoadEchoFilterCoefficients
  POP X

ReturnFromEchoPreset:
  RET

DisableEchoWritesAndClearLevels:
  MOV Y,#$6C
  MOV A,#$20
  CALL WriteDspRegister
  MOV Y,#$03

ClearEchoDspRegisterLoop:
  MOV A,$0A79+Y
  MOV $00F2,A
  MOV A,#$00
  MOV $00F3,A
  DBNZ Y,ClearEchoDspRegisterLoop
  RET
  db $4D,$2C,$3C ; $0A7A

LoadEchoFilterCoefficients:
  PUSH X
  MOV Y,#$08
  MUL YA
  MOV X,A
  MOV Y,#$0F

WriteEchoFilterCoefficientLoop:
  MOV A,$0A94+X
  CALL WriteDspRegister
  INC X
  MOV A,Y
  CLRC
  ADC A,#$10
  MOV Y,A
  BPL WriteEchoFilterCoefficientLoop
  POP X
  RET
  db $7F,$00,$00,$00,$00,$00,$00,$00,$58,$BF,$DB,$F0 ; $0A94
  db $FE,$07,$0C,$0C,$0C,$21,$2B,$2B,$13,$FE,$F3,$F9 ; $0AA0
  db $34,$33,$00,$D9,$E5,$01,$FC,$EB ; $0AAC

; Operand bit 0 selects whether to include the voice in the echo mask.
SetVoiceEcho:
  LSR A
  MOV $A3,$B4
  MOV A,$B3
  BCS UpdateMusicEchoMask
  MOV A,#$00

UpdateMusicEchoMask:
  BBS7 $B0,UpdateEffectEchoMask
  AND $BC,$A3
  OR A,$BC
  MOV $BC,A
  RET

; Effects and music maintain separate echo masks even when they use the same DSP voice.
UpdateEffectEchoMask:
  AND $B7,$A3
  OR A,$B7
  MOV $B7,A
  RET

; Set the GAIN value the driver writes during key-on, with bits 7 and 5 forced on.
SetVoiceKeyOnGain:
  OR A,#$A0
  MOV $0240+X,A
  RET

AdvanceVoicePitchModulator:
  SETP
  MOV A,$18+X
  CLRC
  ADC A,$20+X
  MOV $20+X,A
  BCC CheckActiveVoicePitchSlide
  MOV A,$00+X
  CLRC
  ADC A,#$40
  MOV $00+X,A

CheckActiveVoicePitchSlide:
  MOV A,$00+X
  MOV $A4,A
  BBC0 $A4,SkipPitchWriteForReassignedVoice
  MOV $A1,#$00
  MOV A,$28+X
  ASL A
  MOV $A0,A
  MOV A,$40+X
  MOV $A3,A
  MOV A,$48+X
  MOV $A2,A
  MOV Y,$30+X
  MOV A,$38+X
  BBS1 $A4,StepRisingVoicePitch
  SUBW YA,$A0
  BCC FinishVoicePitchSlide
  CMPW YA,$A2
  BCC FinishVoicePitchSlide
  BRA StoreSlidePitch

StepRisingVoicePitch:
  ADDW YA,$A0
  CMPW YA,$A2
  BCC StoreSlidePitch

FinishVoicePitchSlide:
  MOV A,$A4
  DEC A
  MOV $00+X,A
  MOVW YA,$A2

StoreSlidePitch:
  MOV $30+X,Y
  MOV $38+X,A

SkipPitchWriteForReassignedVoice:
  MOV A,$00B9
  BPL RefreshPitchBeforeVolume
  CLRP
  RET

RefreshPitchBeforeVolume:
  CALL UpdateVoicePitch

UpdateVoiceStereoVolume:
  MOV Y,$10+X
  MOV A,$00+X
  ASL A
  ASL A
  MOV A,$20+X
  BCS ScaleVoiceVolumeByEnvelope
  EOR A,#$FF

ScaleVoiceVolumeByEnvelope:
  MUL YA
  MOVW $A2,YA
  MOV Y,#$7E
  MOV A,#$81
  SUBW YA,$A2
  CALL ScaleVoiceLevelFromCurve
  MOV Y,A
  CLRP
  BBS7 $B0,ScaleByVoiceLevelAndSelectPan
  MOV A,$C3
  MUL YA
  PUSH Y
  MOVW YA,$C9
  BBS7 $C6,ApplyMusicVolumeRampScale
  MOV Y,#$FF
  MOV A,Y
  SUBW YA,$C9

ApplyMusicVolumeRampScale:
  CALL ScaleMusicRampLevelFromCurve
  POP Y
  MUL YA

ScaleByVoiceLevelAndSelectPan:
  MOV A,$0230+X
  MUL YA
  MOV $A3,Y
  BBC5 $B0,ReadStoredVoicePan
  ; The global pan override feeds the mixer $80, the stereo midpoint.
  MOV A,#$80
  BRA MixPannedVoice

ReadStoredVoicePan:
  MOV A,$0248+X

MixPannedVoice:
  MOV Y,#$14
  MUL YA
  MOVW $A0,YA
  MOV $A5,#$01

InterpolateStereoPanGain:
  MOV Y,$A1
  MOV A,$0BD5+Y
  SETC
  SBC A,$0BD4+Y
  MOV Y,$A0
  MUL YA
  MOV A,Y
  MOV Y,$A1
  CLRC
  ADC A,$0BD4+Y
  MOV Y,$A3
  MUL YA
  MOV A,Y
  MOV Y,$A5
  CALL WriteVoiceDspRegister
  MOV Y,#$14
  MOV A,#$00
  SUBW YA,$A0
  MOVW $A0,YA
  DEC $A5
  BPL InterpolateStereoPanGain
  RET

ScaleMusicRampLevelFromCurve:
  MOV $A1,Y
  MOV Y,#$04
  BRA InterpolateVolumeCurve

UseFullVolumeCurveInput:
  MOV A,#$FF

ScaleVoiceLevelFromCurve:
  MOV $A1,Y
  MOV Y,#$03

InterpolateVolumeCurve:
  LSR $A1
  ROR A
  DBNZ Y,InterpolateVolumeCurve
  MOV $A0,A
  MOV Y,$A1
  MOV A,$0BC4+Y
  SETC
  SBC A,$0BC3+Y
  MOV Y,$A0
  MUL YA
  MOV A,Y
  MOV Y,$A1
  CLRC
  ADC A,$0BC3+Y
  RET
  db $00,$0C,$19,$26,$33,$40,$4C,$59,$66,$73,$80,$8C ; $0BC3
  db $99,$B3,$CC,$E6,$FF,$00,$01,$03,$07,$0D,$15,$1E ; $0BCF
  db $29,$34,$42,$51,$5E,$67,$6E,$73,$77,$7A,$7C,$7D ; $0BDB
  db $7E,$7F,$7F ; $0BE7

UpdateVoicePitch:
  MOV A,$00+X
  AND A,#$01
  OR A,$08+X
  BNE CalculateVoicePitch
  MOV A,$00B0
  BMI ReturnWithoutPitchWrite
  MOV A,$00C5
  BNE ReadStoredVoicePitch

ReturnWithoutPitchWrite:
  RET

CalculateVoicePitch:
  MOV A,$08+X
  BNE CalculateInstrumentModulationOffset

ReadStoredVoicePitch:
  MOV Y,$30+X
  MOV A,$38+X
  BRA ApplyMusicFinePitch

CalculateInstrumentModulationOffset:
  ASL A
  MOV Y,#$0C
  MUL YA
  MOVW $A0,YA
  MOV A,$00+X
  PUSH P
  ASL A
  ASL A
  MOV A,$20+X
  BCC ApplyVoicePitchModulation
  EOR A,#$FF

ApplyVoicePitchModulation:
  PUSH A
  MOV Y,$A0
  MUL YA
  MOV $A0,Y
  POP A
  MOV Y,$A1
  MUL YA
  MOV $A1,#$00
  ADDW YA,$A0
  MOVW $A0,YA
  MOV Y,$30+X
  MOV A,$38+X
  POP P
  BMI SubtractVoicePitchModulation
  ADDW YA,$A0
  BRA ApplyMusicFinePitch

SubtractVoicePitchModulation:
  SUBW YA,$A0

ApplyMusicFinePitch:
  CLRP
  BBS7 $B0,NormalizePitchTableIndex
  MOV $A1,$C5
  MOV $A0,#$00
  ADDW YA,$A0

NormalizePitchTableIndex:
  SETP
  DEC Y
  MOV $A1,Y
  MOV $A0,A
  MOV A,Y
  MOV Y,#$00
  SETC
  SBC A,#$34
  BCS FoldPitchIntoSupportedOctave
  MOV A,$A1
  SETC
  SBC A,#$13
  BCS InterpolateVoicePitchTable
  DEC Y
  ASL A

FoldPitchIntoSupportedOctave:
  ADDW YA,$A0
  MOVW $A0,YA

InterpolateVoicePitchTable:
  PUSH X
  MOV A,$A1
  ASL A
  MOV Y,#$00
  MOV X,#$18
  DIV YA,X
  MOV X,A
  MOV A,$0CD7+Y
  MOV $A3,A
  MOV A,$0CD6+Y
  MOV $A2,A
  MOV A,$0CD9+Y
  PUSH A
  MOV A,$0CD8+Y
  POP Y
  SUBW YA,$A2
  MOV Y,$A0
  MUL YA
  MOV A,Y
  MOV Y,#$00
  ADDW YA,$A2
  MOV $A1,Y
  ASL A
  ROL $A1

ScalePitchForOctave:
  CMP X,#$08
  BEQ ApplyInstrumentPitchCoefficients
  LSR $A1
  ROR A
  INC X
  BRA ScalePitchForOctave

ApplyInstrumentPitchCoefficients:
  MOV $A0,A
  POP X
  MOV A,$0228+X
  MOV Y,$A1
  MUL YA
  MOVW $A2,YA
  MOV A,$0228+X
  MOV Y,$A0
  MUL YA
  PUSH Y
  MOV A,$0220+X
  MOV Y,$A0
  MUL YA
  ADDW YA,$A2
  MOVW $A2,YA
  MOV A,$0220+X
  MOV Y,$A1
  MUL YA
  MOV Y,A
  POP A
  ADDW YA,$A2
  AND A,#$F0
  PUSH Y
  MOV Y,#$02
  CALL WriteVoiceDspRegister
  POP A
  INC Y
  BRA WriteDspRegister

WriteVoiceDspRegister:
  PUSH A
  MOV $A6,Y
  MOV A,X
  XCN A
  AND A,#$70
  OR A,$A6
  MOV Y,A
  POP A

; Y is the DSP register and A is its value.
WriteDspRegister:
  MOV $00F2,Y

SpcDspDataPortStore:
  MOV $00F3,A
  RET

; Little-endian pitch values for semitone interpolation.
VoicePitchInterpolationTable:
  db $5F,$08,$DE,$08,$65,$09,$F4,$09,$8C,$0A,$2C,$0B
  db $D6,$0B,$8B,$0C,$4A,$0D,$14,$0E,$EA,$0E,$CD,$0F ; $0CE2
  db $BE,$10 ; $0CEE

endspcblock
; Restore the cartridge PC so enclosing extent assertions use LoROM addresses.
base off
