; Generated bank 01F.

; SpcSample14 in bank $1E emits the continuing BRR bytes through $9FA336.
org $9F8000
SpcSample14Continuation:

; Slots $21–$25 point inside sample $14. The bytes here have no valid upload header.
org $9F8072
SpcSample14PacketTableAlias:

org $9FA337

; BRR sample $15. Uploaded to ARAM $AEAF with directory loop $AEAF.
SpcSample15:
  assert snestopc(SpcSample15) - snestopc(SpcSample14) == $328E
  includeAsset("../assets/audio/spc-sample-15.json", "snes.brr")

; BRR sample $16. Uploaded to ARAM $B46A with directory loop $B46A.
SpcSample16:
  includeAsset("../assets/audio/spc-sample-16.json", "snes.brr")

; One uploaded byte follows the last BRR sample in the boot sample payload.
SpcSamplePayloadTail:
  db $FF
SpcSamplePayloadEnd:
dataStruct SpcDirectoryUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }
  db $FF ; Stored after the upload terminator.

; Length and ARAM destination precede the first uploaded block.
dataStruct OpponentMenuMusicUploadPacket: SpcUploadBlock, { payload_bytes = OpponentMenuMusicSequenceEnd - OpponentMenuMusicSequence, aram_destination = $0D20 }

; Packet $12 payload. Eight big-endian ARAM track pointers precede the sequence data loaded at
; $0D20.
OpponentMenuMusicSequence:

; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((OpponentMenuMusicVoice7 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice7 - OpponentMenuMusicSequence + $0D20) & $FF)
  db ((OpponentMenuMusicVoice6 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice6 - OpponentMenuMusicSequence + $0D20) & $FF)
  db ((OpponentMenuMusicVoice5 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice5 - OpponentMenuMusicSequence + $0D20) & $FF)
  db ((OpponentMenuMusicVoice4 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice4 - OpponentMenuMusicSequence + $0D20) & $FF)
  db ((OpponentMenuMusicVoice3 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice3 - OpponentMenuMusicSequence + $0D20) & $FF)
  db ((OpponentMenuMusicVoice2 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice2 - OpponentMenuMusicSequence + $0D20) & $FF)
  db ((OpponentMenuMusicVoice1 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice1 - OpponentMenuMusicSequence + $0D20) & $FF)
  db ((OpponentMenuMusicVoice0 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice0 - OpponentMenuMusicSequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
OpponentMenuMusicVoice7:
  db $05, $01, $B2 ; Clock rate (8.8 fixed point)
  db $1C, $01 ; Voice echo
  db $19, $73 ; Song volume
  db $0A, $02 ; Song transpose
  db $1B, $01 ; Echo preset
  db $50
  db $1D, $12 ; Key-on gain
  db $06, $C8 ; Gate ratio
  db $07, $40 ; Voice volume
  db $08, $09 ; Instrument preset
  db $09, $05 ; Octave
OpponentMenuMusicVoice7Loop:
  db $8D, $8B, $8A, $8B, $CD, $8F, $B1, $D2, $80, $91, $91, $8F
  db $8F, $AD, $80, $8B, $AA, $AB, $A8, $80, $81, $88, $88, $86
  db $CD, $86, $92, $91, $8F, $CD, $8D, $AD, $8F, $B1, $80, $B2
  db $B4, $92, $CD, $92, $92, $92, $94, $B6, $96, $97, $96, $94
  db $92, $91, $92, $B4, $80, $8D, $AD, $92, $B1, $80, $B2, $B4
  db $92, $D2, $8D, $AB, $8B, $86, $88, $8A, $AD, $AF, $AF, $AD
  db $80, $8D, $AD, $92, $B4, $80, $B2, $96, $B2, $92, $B4, $92
  db $8D, $AB, $8A, $86, $88, $8A, $AD, $AF, $AD, $AB, $80, $8D
  db $08, $12 ; Instrument preset
  db $07, $30 ; Voice volume
  db $0E, $01, ((OpponentMenuMusicVoice7Loop - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice7Loop - OpponentMenuMusicSequence + $0D20) & $FF) ; Counted loop 0
  db $16, ((OpponentMenuMusicVoice7 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice7 - OpponentMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0DB2. Start of the voice command stream.
OpponentMenuMusicVoice6:
  db $06, $C8 ; Gate ratio
  db $07, $4D ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
  db $A6, $80, $86, $A6, $8D, $86, $A6, $80, $86, $A6, $A6, $AD
  db $80, $8D, $AD, $88, $8D, $A8, $80, $88, $A8, $AD, $AD, $80
  db $8D, $AD, $88, $8D, $AD, $80, $8D, $AD, $8D, $8D, $AD, $80
  db $8D, $AD, $88, $8D, $A8, $80, $88, $A6, $A6, $A6, $80, $86
  db $A8, $A6, $A8, $80, $88, $AD, $A8, $A6, $80, $86, $AD, $A6
  db $AD, $80, $8D, $A6, $86, $86, $AB, $80, $8B, $CD, $A6, $80
  db $86, $CD, $A6, $80, $86, $A6, $8D, $86, $A6, $80, $86, $A6
  db $8D, $86, $AD, $80, $8D, $AD, $88, $8D, $AB, $80, $8B, $AB
  db $8D, $8D
  db $16, ((OpponentMenuMusicVoice6 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice6 - OpponentMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E20. Start of the voice command stream.
OpponentMenuMusicVoice5:
  db $18, $46 ; Stereo pan
  db $06, $F5 ; Gate ratio
  db $1D, $16 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $08, $12 ; Instrument preset
  db $09, $02 ; Octave
  db $04, $08 ; Voice flags
  db $1D, $16 ; Key-on gain
  db $06, $F5 ; Gate ratio
  db $07, $25 ; Voice volume
  db $8D, $8B, $8A, $8B, $CD, $8F, $B1, $D2, $80, $91, $91, $8F
  db $8F, $AD, $80, $8B, $AA, $AB, $A8, $80, $81, $88, $88, $86
  db $CD, $86, $92, $91, $8F, $CD, $8D, $AD, $8F, $B1, $80, $B2
  db $B4, $92, $CD, $92, $92, $92, $94, $B6, $96, $97, $96, $94
  db $92, $91, $92, $B4, $80, $8D, $AD, $92, $B1, $80, $B2, $B4
  db $92, $D2, $8D, $AB, $8B, $86, $88, $8A, $AD, $AF, $AF, $AD
  db $80, $8D, $AD, $92, $B4, $80, $B2, $96, $B2, $92, $B4, $92
  db $8D, $AB, $8A, $86, $88, $8A, $AD, $6F, $6F, $60, $6F, $8F
  db $8D, $AB, $AD
  db $16, ((OpponentMenuMusicVoice5 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice5 - OpponentMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E9B. Start of the voice command stream.
OpponentMenuMusicVoice4:
  db $18, $D3 ; Stereo pan
  db $06, $C8 ; Gate ratio
  db $1D, $16 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $07, $1C ; Voice volume
  db $08, $03 ; Instrument preset
  db $09, $02 ; Octave
  db $0B, $03 ; Voice transpose
  db $8A, $8A, $8A, $8A, $8A, $8A, $8A, $8A, $8A, $8A, $8A, $8A
  db $8A, $8A, $8A, $8A, $88, $88, $88, $88, $88, $88, $88, $88
  db $86, $86, $86, $86, $86, $86, $86, $86, $8D, $8D, $8D, $8D
  db $8D, $8D, $88, $88, $88, $88, $88, $88, $88, $88, $88, $88
  db $88, $88, $88, $88, $8D, $8D, $8A, $8A, $8D, $8D, $8D, $8D
  db $8D, $8D, $88, $88, $8A, $8A, $8A, $8A, $8B, $8B, $8D, $8D
  db $8D, $8D, $8D, $8D, $88, $88, $88, $88, $8A, $8A, $8A, $8A
  db $8B, $8B, $8D, $8D, $8F, $8F, $8D, $8D, $8B, $8B, $8B, $8B
  db $88, $88, $88, $88, $86, $86, $86, $86, $8D, $8D, $8D, $8D
  db $86, $86, $86, $86, $8A, $8A, $8A, $8A, $8A, $8A, $8A, $8A
  db $86, $86, $86, $86, $86, $86, $8A, $8A, $8D, $8D, $8D, $8D
  db $86, $86, $86, $86, $88, $88, $88, $88, $88, $88, $88, $88
  db $16, ((OpponentMenuMusicVoice4 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice4 - OpponentMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F3F. Start of the voice command stream.
OpponentMenuMusicVoice3:
  db $18, $D3 ; Stereo pan
  db $06, $C8 ; Gate ratio
  db $1D, $16 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $07, $1C ; Voice volume
  db $08, $03 ; Instrument preset
  db $09, $02 ; Octave
  db $0B, $03 ; Voice transpose
  db $60, $86, $86, $86, $86, $86, $86, $86, $86, $86, $86, $86
  db $86, $86, $86, $86, $86, $8D, $8D, $8D, $8D, $8D, $8D, $8B
  db $8B, $8D, $8D, $8D, $8D, $8D, $8D, $8D, $8D, $88, $88, $88
  db $88, $88, $88, $8D, $8D, $8D, $8D, $8D, $8D, $8D, $8D, $8D
  db $8D, $8D, $8D, $8D, $8D, $8A, $8A, $86, $86, $88, $88, $88
  db $88, $8A, $8A, $8D, $8D, $86, $86, $86, $86, $88, $88, $8A
  db $8A, $88, $88, $88, $88, $8D, $8D, $8D, $8D, $86, $86, $86
  db $86, $88, $88, $8A, $8A, $8B, $8B, $8A, $8A, $88, $88, $88
  db $88, $8B, $8B, $8B, $8B, $8A, $8A, $8A, $8A, $88, $88, $88
  db $88, $8A, $8A, $8A, $8A, $8D, $8D, $8D, $8D, $8D, $8D, $8D
  db $8D, $8A, $8A, $8A, $8A, $8A, $8A, $8D, $8D, $88, $88, $88
  db $88, $8A, $8A, $8A, $8A, $8B, $8B, $8B, $8B, $8D, $8D, $8D
  db $6D
  db $16, ((OpponentMenuMusicVoice3 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice3 - OpponentMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0FE4. Start of the voice command stream.
OpponentMenuMusicVoice2:
  db $0B, $FE ; Voice transpose
  db $1C, $01 ; Voice echo
  db $06, $C8 ; Gate ratio
  db $07, $46 ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
  db $04, $00 ; Voice flags
  db $07, $70 ; Voice volume
  db $94, $80, $9B, $94, $80, $94
  db $07, $2D ; Voice volume
  db $7B
  db $07, $14 ; Voice volume
  db $7B
  db $07, $0A ; Voice volume
  db $7B
  db $07, $05 ; Voice volume
  db $7B
  db $16, ((OpponentMenuMusicVoice2 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice2 - OpponentMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $100A. Start of the voice command stream.
OpponentMenuMusicVoice1:
  db $04, $00 ; Voice flags
  db $18, $F1 ; Stereo pan
  db $1D, $16 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $06, $C8 ; Gate ratio
  db $07, $25 ; Voice volume
  db $08, $05 ; Instrument preset
  db $09, $04 ; Octave
  db $1A, $00, $01 ; Voice effect parameter
  db $1A, $02, $1E ; Voice effect parameter
  db $86, $88, $8A, $8D, $86, $88, $8A, $8D, $86, $88, $8A, $8D
  db $86, $88, $8A, $8D, $88, $8A, $8B, $8F, $88, $8A, $8B, $88
  db $86, $88, $8A, $8D, $86, $85, $86, $88, $88, $8A, $8B, $8F
  db $88, $8A, $8B, $88, $88, $8A, $8B, $88, $8D, $8A, $8B, $88
  db $8B, $8D, $8F, $8B, $86, $88, $8B, $8F
  db $09, $05 ; Octave
  db $07, $1E ; Voice volume
  db $86, $88, $8A, $8D, $86, $88, $8A, $8D, $86, $88, $8A, $8D
  db $86, $8A, $92, $8D, $88, $8A, $8B, $88, $88, $8A, $8B, $8D
  db $86, $88, $8A, $8D, $86, $88, $8A, $8D, $88, $8A, $8B, $8F
  db $86, $88, $8A, $8D, $88, $8A, $8B, $8F, $88, $8A, $8B, $88
  db $88, $8A, $8B, $8F, $86, $88, $8D, $88, $86, $88, $8A, $8D
  db $86, $8A, $92, $8D, $86, $88, $8A, $8D, $86, $8A, $92, $8D
  db $88, $8A, $8B, $88, $86, $88, $8D, $8A, $8B, $8D, $8F, $8B
  db $8D, $88, $8A, $81
  db $16, ((OpponentMenuMusicVoice1 - OpponentMenuMusicSequence + $0D20) >> 8), ((OpponentMenuMusicVoice1 - OpponentMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $10B8. This voice begins at an end marker.
OpponentMenuMusicVoice0:
  db $17, $FF

; The uploaded sequence ends here. The next word belongs to the packet trailer.
OpponentMenuMusicSequenceEnd:
dataStruct OpponentMenuMusicUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcSequenceUploadPacket10: SpcUploadBlock, { payload_bytes = MusicPacket10SequenceEnd - MusicPacket10Sequence, aram_destination = $0D20 }

MusicPacket10Sequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MusicPacket10Voice7 - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice7 - MusicPacket10Sequence + $0D20) & $FF)
  db ((MusicPacket10Voice6 - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice6 - MusicPacket10Sequence + $0D20) & $FF)
  db ((MusicPacket10Voice5 - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice5 - MusicPacket10Sequence + $0D20) & $FF)
  db ((MusicPacket10Voice4 - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice4 - MusicPacket10Sequence + $0D20) & $FF)
  db ((MusicPacket10Voice3 - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice3 - MusicPacket10Sequence + $0D20) & $FF)
  db ((MusicPacket10Voice2 - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice2 - MusicPacket10Sequence + $0D20) & $FF)
  db ((MusicPacket10Voice1 - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice1 - MusicPacket10Sequence + $0D20) & $FF)
  db ((MusicPacket10Voice0 - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice0 - MusicPacket10Sequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MusicPacket10Voice7:
  db $1C, $01 ; Voice echo
  db $19, $73 ; Song volume
  db $0A, $02 ; Song transpose
  db $05, $03, $00 ; Clock rate (8.8 fixed point)
  db $1B, $01 ; Echo preset
  db $00
  db $1D, $12 ; Key-on gain
  db $06, $C8 ; Gate ratio
  db $07, $15 ; Voice volume
  db $08, $09 ; Instrument preset
  db $09, $03 ; Octave
  db $03 ; Toggle voice flag 3
  db $94, $96, $94, $96, $94, $96, $94, $96
  db $07, $20 ; Voice volume
  db $91, $92, $91, $92, $91, $92, $91, $92
  db $07, $2D ; Voice volume
  db $94, $96, $94, $96, $94, $96, $94, $96, $91, $92, $91, $92
  db $91, $92, $91, $92
MusicPacket10Voice7Loop:
  db $05, $01, $90 ; Clock rate (8.8 fixed point)
  db $1C, $01 ; Voice echo
  db $1D, $16 ; Key-on gain
  db $06, $F8 ; Gate ratio
  db $04, $08 ; Voice flags
  db $07, $45 ; Voice volume
  db $08, $12 ; Instrument preset
  db $09, $02 ; Octave
  db $92, $8D, $92, $94, $80, $92, $80, $99, $B7, $96, $B7, $A0
  db $80, $B6, $94, $B6, $97, $96, $92, $B1, $92, $D4, $80, $A0
  db $8D, $80, $96, $80, $92, $80, $94, $B6, $B7, $A0, $80, $B6
  db $92, $AD, $92, $99, $8D, $CF, $D1, $A0, $8D, $80, $92, $80
  db $99, $80, $B7, $96, $B7, $A0, $80, $B6, $94, $B6, $97, $96
  db $92, $B1, $92, $D4, $80, $A0, $8D, $80, $96, $80, $92, $80
  db $94, $B6, $B7, $A0, $80, $B6, $92, $AD, $92, $99, $8D, $CF
  db $D1, $80, $8F, $92, $97, $DB, $80, $8D, $92, $96, $D9, $80
  db $92, $97, $99, $BB, $80, $97, $B9, $9B, $DD, $99, $80, $97
  db $92, $97, $DB, $80, $9D, $96, $9D, $BE, $B9, $80, $97, $8F
  db $97, $B9, $80, $94, $AD, $6D, $6F, $71, $72, $74, $76, $77
  db $78, $B9
  db $16, ((MusicPacket10Voice7Loop - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice7Loop - MusicPacket10Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E06. Start of the voice command stream.
MusicPacket10Voice6:
  db $1C, $01 ; Voice echo
  db $1D, $10 ; Key-on gain
  db $06, $B4 ; Gate ratio
  db $07, $2D ; Voice volume
  db $08, $09 ; Instrument preset
  db $09, $03 ; Octave
  db $03 ; Toggle voice flag 3
  db $94, $92, $91, $8F, $8D, $8C, $91, $8F, $8D, $8C, $8A, $88
  db $94, $92, $91, $8F, $94, $92, $91, $8F, $8D, $8C, $91, $8F
  db $8D, $8C, $8A, $88, $94, $92, $91, $8F
MusicPacket10Voice6Loop:
  db $1C, $01 ; Voice echo
  db $1D, $16 ; Key-on gain
  db $06, $F8 ; Gate ratio
  db $04, $08 ; Voice flags
  db $07, $20 ; Voice volume
  db $08, $12 ; Instrument preset
  db $09, $02 ; Octave
  db $8D, $8A, $8D, $8D, $80, $96, $80, $92, $B2, $92, $B2, $A0
  db $80, $B9, $97, $B9, $9B, $99, $96, $B4, $96, $D7, $80, $A0
  db $8A, $80, $8D, $80, $8D, $80, $8B, $AD, $AF, $A0, $80, $AD
  db $8D, $AA, $8F, $91, $92, $CB, $CD
  db $07, $20 ; Voice volume
  db $09, $03 ; Octave
  db $A0, $8A, $80, $8D, $80, $92, $80, $B2, $92, $B2, $A0, $80
  db $B9, $97, $B9, $9B, $99, $96, $B4, $96, $D7, $80, $A0, $8A
  db $80, $8D, $80, $8D, $80, $8B, $AD, $AF, $A0, $80, $AD, $8D
  db $AA, $8F, $91, $92
  db $07, $50 ; Voice volume
  db $09, $01 ; Octave
  db $0C, $03 ; Voice fine pitch
  db $CB, $CD, $CB, $C0, $CD, $C0, $CF, $C0, $CD, $AF, $AD, $CB
  db $C0, $CA, $AF, $AD, $8B, $80, $CB, $A0, $AD, $6D, $6F, $71
  db $72, $74, $76, $77, $78, $B9
  db $16, ((MusicPacket10Voice6Loop - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice6Loop - MusicPacket10Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0EC0. Start of the voice command stream.
MusicPacket10Voice5:
  db $1C, $01 ; Voice echo
  db $1D, $10 ; Key-on gain
  db $06, $B4 ; Gate ratio
  db $07, $2D ; Voice volume
  db $08, $09 ; Instrument preset
  db $09, $03 ; Octave
  db $03 ; Toggle voice flag 3
  db $60, $94, $92, $91, $8F, $8D, $8C, $91, $8F, $8D, $8C, $8A
  db $88, $94, $92, $91, $8F, $94, $92, $91, $8F, $8D, $8C, $91
  db $8F, $8D, $8C, $8A, $88, $94, $92, $91, $6F
MusicPacket10Voice5Loop:
  db $1C, $01 ; Voice echo
  db $18, $9C ; Stereo pan
  db $06, $3C ; Gate ratio
  db $07, $2D ; Voice volume
  db $04, $00 ; Voice flags
  db $09, $04 ; Octave
  db $08, $06 ; Instrument preset
  db $1D, $12 ; Key-on gain
  db $A0, $AA, $80, $AA, $80, $A0, $AB, $80, $AB, $80, $A0, $AA
  db $80, $AA, $80, $A0, $AD, $80, $AD, $80, $A0, $AA, $80, $AA
  db $80, $A0, $AB, $80, $AB, $80, $A0, $AD, $80, $AD, $80, $A0
  db $AD, $80, $AD, $80
  db $07, $15 ; Voice volume
  db $09, $05 ; Octave
  db $A0, $AA, $80, $AA, $80, $A0, $AB, $80, $AB, $80, $A0, $AA
  db $80, $AA, $80, $A0, $AD, $80, $AD, $80, $A0, $AA, $80, $AA
  db $80, $A0, $AB, $80, $AB, $80, $A0, $AD, $80, $AD, $80, $A0
  db $AD, $80, $AD, $80
  db $07, $40 ; Voice volume
  db $09, $03 ; Octave
  db $08, $10 ; Instrument preset
  db $AB, $A0, $80, $8B, $8A, $88, $AA, $A0, $80, $8A, $88, $86
  db $A8, $A0, $80, $88, $86, $88, $AA, $A0, $AB, $AD, $AB, $A0
  db $80, $8B, $8A, $88, $AA, $A0, $AF, $AD, $AB, $A0, $80, $8B
  db $8A, $80, $C8, $C0
  db $16, ((MusicPacket10Voice5Loop - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice5Loop - MusicPacket10Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F84. Start of the voice command stream.
MusicPacket10Voice4:
  db $1C, $01 ; Voice echo
  db $18, $9C ; Stereo pan
  db $06, $3C ; Gate ratio
  db $07, $2D ; Voice volume
  db $04, $00 ; Voice flags
  db $09, $04 ; Octave
  db $08, $06 ; Instrument preset
  db $1D, $12 ; Key-on gain
  db $E0, $E0, $E0, $E0
MusicPacket10Voice4Loop:
  db $A0, $A6, $80, $A6, $80, $A0, $A6, $80, $A6, $80, $A0, $A6
  db $80, $A6, $80, $A0, $A8, $80, $A8, $80, $A0, $A6, $80, $A6
  db $80, $A0, $A8, $80, $A8, $80, $A0, $A6, $80, $B2, $80, $A0
  db $A8, $80, $AD, $80, $A0, $A6, $80, $A6, $80, $A0, $A6, $80
  db $A6, $80, $A0, $A6, $80, $A6, $80, $A0, $A8, $80, $A8, $80
  db $A0, $A6, $80, $A6, $80, $A0, $A8, $80, $A8, $80, $A0, $A6
  db $80, $B2, $80, $A0, $A8, $80, $AD, $80
  db $07, $40 ; Voice volume
  db $09, $03 ; Octave
  db $08, $10 ; Instrument preset
  db $AF, $A0, $80, $8F, $8D, $8B, $AD, $A0, $80, $8D, $8B, $8A
  db $AB, $A0, $80, $8B, $8A, $8B, $AD, $A0, $AF, $AD, $AF, $A0
  db $80, $8F, $8D, $8B, $AD, $A0, $CA, $AF, $A0, $80, $8F, $8B
  db $80, $CD, $C0
  db $16, ((MusicPacket10Voice4Loop - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice4Loop - MusicPacket10Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $1019. Start of the voice command stream.
MusicPacket10Voice3:
  db $1C, $01 ; Voice echo
  db $18, $F6 ; Stereo pan
  db $06, $DC ; Gate ratio
  db $07, $50 ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
  db $04, $00 ; Voice flags
  db $E0, $E0, $E0, $E0
MusicPacket10Voice3Loop:
  db $86, $60, $66, $86, $86, $80, $60, $66, $86, $86, $8B, $60
  db $6B, $86, $8B, $80, $60, $66, $8A, $86, $86, $60, $66, $8D
  db $86, $80, $60, $66, $8D, $86, $8D, $60, $6D, $88, $8D, $80
  db $60, $68, $AD, $86, $60, $66, $86, $86, $60, $86, $66, $86
  db $86, $88, $60, $68, $8B, $8B, $80, $60, $66, $8B, $86, $86
  db $60, $66, $86, $86, $80, $60, $66, $86, $86, $8B, $60, $66
  db $8B, $60, $66, $8D, $60, $68, $88, $8D, $86, $60, $66, $86
  db $86, $80, $60, $66, $86, $86, $8B, $60, $6B, $86, $8B, $80
  db $60, $66, $8A, $86, $86, $60, $66, $8D, $86, $80, $60, $66
  db $8D, $86, $8D, $60, $6D, $88, $8D, $80, $60, $68, $AD, $86
  db $60, $66, $86, $86, $60, $86, $66, $86, $86, $88, $60, $68
  db $8B, $8B, $80, $60, $66, $8B, $86, $86, $60, $66, $86, $86
  db $80, $60, $66, $86, $86, $8B, $60, $66, $8B, $60, $66, $8D
  db $60, $68, $88, $8D, $8B, $60, $66, $8B, $86, $80, $86, $8B
  db $86, $86, $60, $66, $86, $86, $80, $60, $66, $8D, $86, $86
  db $60, $66, $8B, $86, $80, $86, $8B, $86, $8D, $60, $6D, $88
  db $8D, $60, $8D, $6D, $88, $8D, $8B, $60, $66, $8B, $86, $80
  db $86, $8B, $86, $8A, $60, $6A, $8A, $8A, $8F, $8F, $8F, $8F
  db $8B, $60, $6B, $8B, $8B, $80, $8B, $8B, $8B, $8D, $60, $68
  db $8D, $88, $80, $60, $6D, $8D, $8D
  db $16, ((MusicPacket10Voice3Loop - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice3Loop - MusicPacket10Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $111A. Start of the voice command stream.
MusicPacket10Voice2:
  db $1C, $01 ; Voice echo
  db $19, $73 ; Song volume
  db $0A, $02 ; Song transpose
  db $05, $03, $00 ; Clock rate (8.8 fixed point)
  db $1B, $01 ; Echo preset
  db $00
  db $1D, $12 ; Key-on gain
  db $06, $C8 ; Gate ratio
  db $07, $15 ; Voice volume
  db $08, $09 ; Instrument preset
  db $09, $03 ; Octave
  db $03 ; Toggle voice flag 3
  db $94, $96, $94, $96, $94, $96, $88, $96, $94, $96, $94, $96
  db $94, $96, $88, $96
  db $07, $18 ; Voice volume
  db $91, $92, $91, $92, $91, $92, $91, $92, $91, $92, $91, $92
  db $91, $92, $A0
MusicPacket10Voice2Loop:
  db $92, $8D, $92, $94, $80, $92, $80, $99, $B7, $96, $B7, $A0
  db $80, $B6, $94, $B6, $97, $96, $92, $B1, $92, $D4, $80, $A0
  db $8D, $80, $96, $80, $92, $80, $94, $B6, $B7, $A0, $80, $B6
  db $92, $AD, $92, $99, $8D, $CF, $D1, $A0, $8D, $80, $92, $80
  db $99, $80, $B7, $96, $B7, $A0, $80, $B6, $94, $B6, $97, $96
  db $92, $B1, $92, $D4, $80, $A0, $8D, $80, $96, $80, $92, $80
  db $94, $B6, $B7, $A0, $80, $B6, $92, $AD, $92, $99, $8D, $CF
  db $D1, $80, $8F, $92, $97, $DB, $80, $8D, $92, $96, $D9, $80
  db $92, $97, $99, $BB, $80, $97, $B9, $9B, $DD, $99, $80, $97
  db $92, $97, $DB, $80, $9D, $96, $9D, $BE, $B9, $80, $97, $8F
  db $97, $B9, $80, $94, $AD, $6D, $6F, $71, $72, $74, $76, $77
  db $78, $B9
  db $16, ((MusicPacket10Voice2Loop - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice2Loop - MusicPacket10Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $11DC. Start of the voice command stream.
MusicPacket10Voice1:
  db $0B, $FE ; Voice transpose
  db $1C, $01 ; Voice echo
  db $06, $C8 ; Gate ratio
  db $07, $46 ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
  db $04, $00 ; Voice flags
  db $07, $70 ; Voice volume
  db $E0, $E0, $E0, $C0, $80, $74, $74, $9B, $94
MusicPacket10Voice1Loop:
  db $07, $78 ; Voice volume
  db $B4, $9B, $60, $74, $94, $94, $BB, $B4, $9B, $60, $74, $94
  db $94, $9B, $94
  db $16, ((MusicPacket10Voice1Loop - MusicPacket10Sequence + $0D20) >> 8), ((MusicPacket10Voice1Loop - MusicPacket10Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $120A. This voice begins at an end marker.
MusicPacket10Voice0:
  db $17, $FF
MusicPacket10SequenceEnd:
dataStruct MusicPacket10UploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcSequenceUploadPacket13: SpcUploadBlock, { payload_bytes = MusicPacket13SequenceEnd - MusicPacket13Sequence, aram_destination = $0D20 }

MusicPacket13Sequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MusicPacket13Voice7 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice7 - MusicPacket13Sequence + $0D20) & $FF)
  db ((MusicPacket13Voice6 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice6 - MusicPacket13Sequence + $0D20) & $FF)
  db ((MusicPacket13Voice5 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice5 - MusicPacket13Sequence + $0D20) & $FF)
  db ((MusicPacket13Voice4 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice4 - MusicPacket13Sequence + $0D20) & $FF)
  db ((MusicPacket13Voice3 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice3 - MusicPacket13Sequence + $0D20) & $FF)
  db ((MusicPacket13Voice2 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice2 - MusicPacket13Sequence + $0D20) & $FF)
  db ((MusicPacket13Voice1 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice1 - MusicPacket13Sequence + $0D20) & $FF)
  db ((MusicPacket13Voice0 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice0 - MusicPacket13Sequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MusicPacket13Voice7:
  db $05, $01, $BD ; Clock rate (8.8 fixed point)
  db $04, $00 ; Voice flags
  db $0A, $02 ; Song transpose
  db $0C, $05 ; Voice fine pitch
  db $06, $AA ; Gate ratio
  db $1B, $02 ; Echo preset
  db $00
  db $1C, $01 ; Voice echo
  db $08, $0C ; Instrument preset
  db $09, $04 ; Octave
  db $1A, $00, $00 ; Voice effect parameter
  db $1A, $02, $00 ; Voice effect parameter
  db $1D, $17 ; Key-on gain
  db $07, $50 ; Voice volume
  db $A0, $AA, $8A, $AD, $80, $92, $91, $94, $92, $80, $8D, $8D
  db $8D, $99, $60, $77, $96, $D2, $80, $C6, $AA, $A6, $A0, $AD
  db $8D, $B2, $80, $96, $95, $97, $96, $80, $94, $92, $94, $B6
  db $80, $B7, $80, $B9, $C6, $80, $86, $8D, $60, $6D, $A0, $AA
  db $8A, $AD, $80, $92, $91, $94, $92, $80, $8D, $8D, $8D, $99
  db $60, $77, $96, $D2, $80, $C6, $AA, $A6, $A0, $AD, $8D, $B2
  db $80, $96, $95, $97, $96, $80, $94, $92, $94, $B6, $80, $B7
  db $80, $B9, $C6, $80, $92, $AD
  db $09, $05 ; Octave
  db $07, $30 ; Voice volume
  db $8D, $60, $8B, $60, $8A, $AB, $80, $69, $6A, $8B, $60, $8A
  db $60, $89, $AA, $80, $66, $68, $8A, $60, $88, $60, $8F, $8A
  db $60, $88, $60, $83, $86, $60, $85, $60, $86, $A8, $81, $81
  db $86, $60, $8B, $60, $8A, $AB, $80, $66, $68, $8A, $60, $88
  db $60, $92, $AA, $80, $66, $68, $8A, $60, $8B, $60, $8D, $8B
  db $60, $8A, $60, $88, $6D, $6D, $80, $80, $8D, $AD, $80, $8D
  db $07, $35 ; Voice volume
  db $8D, $60, $8B, $60, $8A, $AB, $80, $69, $6A, $8B, $60, $8A
  db $60, $89, $AA, $80, $66, $68, $8A, $60, $88, $60, $8F, $8A
  db $60, $88, $60, $83, $86, $60, $85, $60, $86, $A8, $81, $81
  db $86, $60, $8B, $60, $8A, $AB, $80, $66, $68, $8A, $60, $88
  db $60, $92, $AA, $80, $66, $68, $8A, $60, $8B, $60, $8D, $8B
  db $60, $8A, $60, $88, $6D, $6D, $80, $80, $8D, $AD, $80, $80
  db $16, ((MusicPacket13Voice7 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice7 - MusicPacket13Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E42. Start of the voice command stream.
MusicPacket13Voice6:
  db $08, $0C ; Instrument preset
  db $09, $04 ; Octave
  db $07, $40 ; Voice volume
  db $A0, $A6, $86, $AA, $80, $8D, $8D, $8D, $8D, $80, $8A, $8A
  db $86, $92, $60, $71, $92, $AD, $80, $80, $79, $79, $99, $60
  db $77, $96, $D2, $80, $A0, $AA, $8A, $AD, $80, $92, $91, $94
  db $92, $80, $8D, $8A, $8D, $B2, $80, $B4, $80, $B6, $92, $92
  db $92, $92, $B4, $B6, $A0, $A6, $86, $AA, $80, $8D, $8D, $8D
  db $8D, $80, $8A, $8A, $86, $92, $60, $71, $92, $AD, $80, $80
  db $79, $79, $99, $60, $77, $96, $D2, $80, $A0, $AA, $8A, $AD
  db $80, $92, $91, $94, $92, $80, $8D, $8A, $8D, $B2, $80, $B4
  db $80, $B6, $92, $92, $92, $92, $B4, $B6
  db $09, $04 ; Octave
  db $8D, $60, $8B, $60, $8A, $AB, $80, $69, $6A, $8B, $60, $8A
  db $60, $89, $AA, $80, $66, $68, $8A, $60, $88, $60, $8F, $8A
  db $60, $88, $60, $83, $86, $60, $85, $60, $86, $A8, $81, $81
  db $86, $60, $8B, $60, $8A, $AB, $80, $66, $68, $8A, $60, $88
  db $60, $92, $AA, $80, $66, $68, $8A, $60, $8B, $60, $8D, $8B
  db $60, $8A, $60, $88, $6D, $6D, $80, $80, $8D, $AD, $80, $8D
  db $8D, $60, $8B, $60, $8A, $AB, $80, $69, $6A, $8B, $60, $8A
  db $60, $89, $AA, $80, $66, $68, $8A, $60, $88, $60, $8F, $8A
  db $60, $88, $60, $83, $86, $60, $85, $60, $86, $A8, $81, $81
  db $86, $60, $8B, $60, $8A, $AB, $80, $66, $68, $8A, $60, $88
  db $60, $92, $AA, $80, $66, $68, $8A, $60, $8B, $60, $8D, $8B
  db $60, $8A, $60, $88, $6D, $6D, $80, $80, $8D, $AD, $80, $80
  db $16, ((MusicPacket13Voice6 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice6 - MusicPacket13Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F46. Start of the voice command stream.
MusicPacket13Voice5:
  db $04, $00 ; Voice flags
  db $18, $E2 ; Stereo pan
  db $06, $BE ; Gate ratio
  db $1D, $18 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $07, $25 ; Voice volume
  db $08, $08 ; Instrument preset
  db $09, $04 ; Octave
  db $CA, $C0, $8D, $6D, $6D, $8D, $80, $8D, $80, $6D, $6D, $80
  db $8D, $6D, $6D, $8D, $80, $8D, $80, $6D, $6D, $80, $A0, $80
  db $6D, $6D, $6D, $60, $6D, $60, $6D, $60, $6D, $60
  db $09, $05 ; Octave
  db $8D, $6D, $6D, $8D, $80, $8D, $80, $6D, $6D, $80, $8D, $6D
  db $6D, $8D, $80, $8D, $80, $6D, $6D, $80, $8D, $6D, $6D, $8D
  db $80, $8D, $80, $6D, $6D, $80, $A0, $80, $6D, $6D, $6D, $60
  db $6D, $60, $6D, $60, $6D, $60
  db $09, $04 ; Octave
  db $CA, $C0, $8D, $6D, $6D, $8D, $80, $8D, $80, $6D, $6D, $80
  db $8D, $6D, $6D, $8D, $80, $8D, $80, $6D, $6D, $80, $A0, $80
  db $6D, $6D, $6D, $60, $6D, $60, $6D, $60, $6D, $60
  db $09, $05 ; Octave
  db $8D, $6D, $6D, $8D, $80, $8D, $80, $6D, $6D, $80, $8D, $6D
  db $6D, $8D, $80, $8D, $80, $6D, $6D, $80, $8D, $6D, $6D, $8D
  db $80, $8D, $80, $6D, $6D, $80, $A0, $80, $6D, $6D, $6D, $60
  db $6D, $60, $6D, $60, $6D, $60
  db $09, $04 ; Octave
  db $CD, $AB, $AA, $A8, $80, $89, $CA, $E8, $ED, $EB, $CA, $CD
  db $A6, $A0, $A8, $8A, $8B, $6D, $6D, $80, $80, $8D, $AD, $80
  db $8D, $CD, $AB, $AA, $A8, $80, $89, $CA, $E8, $CD, $CD, $CB
  db $C6, $CA, $CD, $C6, $A8, $8A, $8B, $6D, $6D, $80, $80, $8D
  db $AD, $80, $8D
  db $16, ((MusicPacket13Voice5 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice5 - MusicPacket13Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $102D. Start of the voice command stream.
MusicPacket13Voice4:
  db $04, $00 ; Voice flags
  db $18, $E2 ; Stereo pan
  db $06, $BE ; Gate ratio
  db $1D, $18 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $07, $25 ; Voice volume
  db $08, $08 ; Instrument preset
  db $09, $04 ; Octave
  db $CD, $C0, $86, $6A, $66, $86, $80, $8A, $80, $6A, $6A, $80
  db $88, $68, $68, $88, $80, $8A, $80, $6A, $6A, $80, $A0, $80
  db $6A, $6A, $6A, $60, $6A, $60, $6A, $60, $6A, $60, $8A, $60
  db $6A, $8A, $80, $8A, $80, $6A, $6A, $80, $86, $60, $66, $86
  db $80, $88, $80, $68, $68, $80, $8A, $66, $6A, $8A, $80, $88
  db $80, $6D, $6D, $80, $A0, $80, $68, $68, $68, $60, $68, $60
  db $68, $60, $68, $60
  db $09, $05 ; Octave
  db $CD, $C0, $86, $6A, $66, $86, $80, $8A, $80, $6A, $6A, $80
  db $88, $68, $68, $88, $80, $8A, $80, $6A, $6A, $80, $A0, $80
  db $6A, $6A, $6A, $60, $6A, $60, $6A, $60, $6A, $60, $8A, $60
  db $6A, $8A, $80, $8A, $80, $6A, $6A, $80, $86, $60, $66, $86
  db $80, $88, $80, $68, $68, $80, $8A, $66, $6A, $8A, $80, $88
  db $80, $6D, $6D, $80, $A0, $80, $68, $68, $68, $60, $68, $60
  db $68, $60, $68, $60
  db $09, $04 ; Octave
  db $CD, $AB, $AA, $A8, $80, $89, $CA, $E8, $ED, $EB, $CA, $CD
  db $A6, $A0, $A8, $8A, $8B, $68, $68, $80, $80, $88, $A8, $80
  db $88, $CD, $AB, $AA, $A8, $80, $89, $CA, $E8, $CD, $CD, $CB
  db $C6, $CA, $CD, $C6, $A8, $8A, $8B, $68, $68, $80, $80, $88
  db $A8, $80, $88
  db $16, ((MusicPacket13Voice4 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice4 - MusicPacket13Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $1110. Start of the voice command stream.
MusicPacket13Voice3:
  db $04, $00 ; Voice flags
  db $18, $F6 ; Stereo pan
  db $06, $D2 ; Gate ratio
  db $07, $30 ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
  db $80, $8D, $8D, $8D, $80, $8A, $AD, $A6, $80, $88, $8A, $8D
  db $8F, $8D, $A6, $80, $86, $80, $8D, $80, $8D, $8F, $AD, $8F
  db $CD, $A6, $80, $86, $8A, $8D, $80, $8D, $A6, $80, $86, $A0
  db $AD, $A6, $80, $86, $80, $8A, $8D, $8D, $A6, $80, $8D, $80
  db $86, $AD, $80, $8D, $8D, $8D, $80, $8A, $AD, $A6, $80, $88
  db $8A, $8D, $8F, $8D, $A6, $80, $86, $80, $8D, $80, $8D, $8F
  db $AD, $8F, $CD, $A6, $80, $86, $8A, $8D, $80, $8D, $A6, $80
  db $86, $A0, $AD, $A6, $80, $86, $80, $8A, $8D, $8D, $A6, $80
  db $8D, $80, $86, $AD, $86, $86, $86, $AB, $86, $AF, $86, $86
  db $86, $AA, $86, $AD, $80, $86, $86, $AB, $86, $AF, $80, $8D
  db $A8, $8D, $A8, $80, $86, $86, $86, $AB, $86, $8F, $86, $86
  db $86, $86, $AA, $86, $8D, $86, $88, $88, $88, $AB, $88, $AB
  db $6D, $6D, $80, $80, $8D, $AD, $80, $8D, $86, $86, $86, $AB
  db $86, $AF, $86, $86, $86, $AA, $86, $AD, $80, $86, $86, $AB
  db $86, $AF, $80, $8D, $A8, $8D, $A8, $80, $86, $86, $86, $AB
  db $86, $8F, $86, $86, $86, $86, $AA, $86, $8D, $86, $88, $88
  db $88, $AB, $88, $AB, $6D, $6D, $80, $80, $8D, $AD, $80, $8D
  db $16, ((MusicPacket13Voice3 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice3 - MusicPacket13Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $11EC. Start of the voice command stream.
MusicPacket13Voice2:
  db $04, $00 ; Voice flags
  db $06, $C8 ; Gate ratio
  db $07, $70 ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
  db $94, $94, $9B, $94, $80, $94, $BB
  db $16, ((MusicPacket13Voice2 - MusicPacket13Sequence + $0D20) >> 8), ((MusicPacket13Voice2 - MusicPacket13Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $1201. This voice begins at an end marker.
MusicPacket13Voice1:
  db $17

; ARAM $1202. This voice begins at an end marker.
MusicPacket13Voice0:
  db $17, $FF
MusicPacket13SequenceEnd:
dataStruct MusicPacket13UploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcSequenceUploadPacket11: SpcUploadBlock, { payload_bytes = MusicPacket11SequenceEnd - MusicPacket11Sequence, aram_destination = $0D20 }

MusicPacket11Sequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MusicPacket11Voice7 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice7 - MusicPacket11Sequence + $0D20) & $FF)
  db ((MusicPacket11Voice6 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice6 - MusicPacket11Sequence + $0D20) & $FF)
  db ((MusicPacket11Voice5 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice5 - MusicPacket11Sequence + $0D20) & $FF)
  db ((MusicPacket11Voice4 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice4 - MusicPacket11Sequence + $0D20) & $FF)
  db ((MusicPacket11Voice3 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice3 - MusicPacket11Sequence + $0D20) & $FF)
  db ((MusicPacket11Voice2 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice2 - MusicPacket11Sequence + $0D20) & $FF)
  db ((MusicPacket11Voice1 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice1 - MusicPacket11Sequence + $0D20) & $FF)
  db ((MusicPacket11Voice0 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice0 - MusicPacket11Sequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MusicPacket11Voice7:
  db $05, $01, $BF ; Clock rate (8.8 fixed point)
  db $04, $00 ; Voice flags
  db $18, $EC ; Stereo pan
  db $1D, $19 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $0A, $05 ; Song transpose
  db $07, $40 ; Voice volume
  db $08, $0E ; Instrument preset
  db $09, $05 ; Octave
  db $8A, $8B, $8A, $A6, $81, $8D, $8B, $8A, $8B, $8A, $C6, $80
  db $8A, $8B, $8A, $A6, $81, $8D, $8B, $ED, $8A, $8B, $8A, $A6
  db $81, $8D, $8B, $8A, $8B, $8A, $C6, $80, $8A, $8B, $8A, $A6
  db $81, $88, $86, $EA, $CF, $A8, $8A, $EB, $6A, $6B, $CD, $A8
  db $8A, $EA, $68, $6A, $AA, $8B, $AB, $8A, $88, $86, $C8, $A0
  db $AD, $CF, $A8, $8A, $EB, $6A, $6B, $CD, $A8, $8A, $EA, $68
  db $6A, $AA, $8B, $AB, $6A, $6A, $88, $86, $CD, $80, $8B, $8A
  db $88
  db $08, $0B ; Instrument preset
  db $8A, $8B, $8A, $A6, $81, $8D, $8B, $8A, $8B, $8A, $C6, $80
  db $8A, $8B, $8A, $A6, $81, $8D, $8B, $ED, $8A, $8B, $8A, $A6
  db $81, $8D, $8B, $8A, $8B, $8A, $C6, $80, $8A, $8B, $8A, $A6
  db $81, $88, $86, $EA
  db $08, $09 ; Instrument preset
  db $CF, $A8, $8A, $EB, $6A, $6B, $CD, $A8, $8A, $EA, $68, $6A
  db $AA, $8B, $AB, $8A, $88, $86, $C8, $A0, $AD, $CF, $A8, $8A
  db $EB, $6A, $6B, $CD, $A8, $8A, $EA, $68, $6A, $AA, $8B, $AB
  db $6A, $6A, $88, $86, $CD, $80, $8B, $8A, $88
  db $16, ((MusicPacket11Voice7 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice7 - MusicPacket11Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0DF5. Start of the voice command stream.
MusicPacket11Voice6:
  db $04, $00 ; Voice flags
  db $18, $EC ; Stereo pan
  db $1D, $19 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $07, $30 ; Voice volume
  db $08, $0E ; Instrument preset
  db $09, $05 ; Octave
  db $60, $8A, $8B, $8A, $A6, $81, $8D, $8B, $8A, $8B, $8A, $C6
  db $80, $8A, $8B, $8A, $A6, $81, $8D, $8B, $ED, $8A, $8B, $8A
  db $A6, $81, $8D, $8B, $8A, $8B, $8A, $C6, $80, $8A, $8B, $8A
  db $A6, $81, $88, $86, $EA, $CF, $A8, $8A, $EB, $6A, $6B, $CD
  db $A8, $8A, $EA, $68, $6A, $AA, $8B, $AB, $6A, $6A, $88, $86
  db $C8, $A0, $AD, $CF, $A8, $8A, $EB, $6A, $6B, $CD, $A8, $8A
  db $EA, $68, $6A, $AA, $8B, $AB, $6A, $6A, $88, $86, $CD, $80
  db $8B, $8A, $68
  db $08, $0B ; Instrument preset
  db $60, $8A, $8B, $8A, $A6, $81, $8D, $8B, $8A, $8B, $8A, $C6
  db $80, $8A, $8B, $8A, $A6, $81, $8D, $8B, $ED, $8A, $8B, $8A
  db $A6, $81, $8D, $8B, $8A, $8B, $8A, $C6, $80, $8A, $8B, $8A
  db $A6, $81, $88, $86, $EA
  db $08, $09 ; Instrument preset
  db $CF, $A8, $8A, $EB, $6A, $6B, $CD, $A8, $8A, $EA, $68, $6A
  db $AA, $8B, $AB, $6A, $6A, $88, $86, $C8, $A0, $AD, $CF, $A8
  db $8A, $EB, $6A, $6B, $CD, $A8, $8A, $EA, $68, $6A, $AA, $8B
  db $AB, $6A, $6A, $88, $66, $C6, $80, $8F, $8D, $8B
  db $16, ((MusicPacket11Voice6 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice6 - MusicPacket11Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0EB9. Start of the voice command stream.
MusicPacket11Voice5:
  db $04, $00 ; Voice flags
  db $06, $C8 ; Gate ratio
  db $18, $1E ; Stereo pan
  db $1C, $01 ; Voice echo
  db $1D, $16 ; Key-on gain
  db $07, $32 ; Voice volume
  db $08, $08 ; Instrument preset
  db $09, $04 ; Octave
  db $A0, $86, $86, $A0, $A6, $A0, $86, $86, $80, $86, $A6, $A0
  db $86, $86, $A0, $A8, $A0, $8A, $8A, $80, $8A, $AA, $A0, $86
  db $86, $A0, $A6, $A0, $86, $86, $80, $86, $A6, $A0, $86, $86
  db $A0, $A6, $A0, $86, $86, $80, $8A, $AA, $A8, $A8, $80, $88
  db $A8, $A8, $A8, $80, $88, $88, $88, $A6, $A6, $80, $86, $A6
  db $80, $86, $A6, $86, $86, $A6, $A8, $A8, $80, $86, $A6, $A1
  db $A1, $80, $88, $A8, $A8, $A8, $80, $88, $A8, $A8, $A8, $80
  db $88, $88, $88, $A6, $A6, $80, $86, $A6, $80, $86, $A6, $86
  db $86, $A6, $A8, $A8, $80, $86, $A6, $A1, $A1, $80, $88, $81
  db $88
  db $16, ((MusicPacket11Voice5 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice5 - MusicPacket11Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F3A. Start of the voice command stream.
MusicPacket11Voice4:
  db $04, $00 ; Voice flags
  db $18, $E2 ; Stereo pan
  db $06, $C8 ; Gate ratio
  db $1C, $01 ; Voice echo
  db $1D, $16 ; Key-on gain
  db $07, $3C ; Voice volume
  db $08, $08 ; Instrument preset
  db $09, $04 ; Octave
  db $A0, $8A, $8A, $A0, $AA, $A0, $8A, $8A, $80, $8A, $AA, $A0
  db $8A, $8A, $A0, $AB, $A0, $8D, $8D, $80, $8D, $AD, $A0, $8A
  db $8A, $A0, $AA, $A0, $8A, $8A, $80, $8A, $AA, $A0, $8A, $8A
  db $A0, $AA, $A0, $8A, $8A, $80, $8A, $AD, $AB, $AB, $80, $8B
  db $AB, $AB, $AB, $80, $8B, $8B, $8B, $AA, $AA, $80, $8A, $AA
  db $80, $8A, $AA, $8A, $8A, $AA, $AB, $AB, $80, $8A, $AA, $A8
  db $A8, $80, $8D, $AD, $AB, $AB, $80, $8B, $AB, $AB, $AB, $80
  db $8B, $8B, $8B, $AA, $AA, $80, $8A, $AA, $80, $8A, $AA, $8A
  db $8A, $AA, $AB, $AB, $80, $8A, $AA, $A8, $A8, $80, $8D, $8D
  db $8D
  db $16, ((MusicPacket11Voice4 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice4 - MusicPacket11Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0FBB. Start of the voice command stream.
MusicPacket11Voice3:
  db $06, $C8 ; Gate ratio
  db $07, $4D ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
  db $A6, $80, $86, $A6, $AD, $A6, $80, $86, $A6, $8D, $88, $A6
  db $80, $86, $A6, $AD, $A6, $80, $86, $C6, $A6, $80, $86, $A6
  db $AD, $A6, $80, $86, $A6, $AD, $A6, $80, $86, $A6, $AD, $AA
  db $80, $8A, $AA, $AA, $AB, $80, $8B, $AB, $80, $8B, $AB, $80
  db $86, $AB, $80, $86, $AD, $80, $8D, $AD, $80, $8D, $AA, $80
  db $86, $AA, $80, $86, $A8, $80, $8B, $A8, $80, $83, $A8, $80
  db $83, $A6, $80, $8B, $AB, $80, $8B, $AB, $80, $8B, $AB, $80
  db $86, $AB, $80, $86, $AD, $80, $8D, $AD, $80, $8D, $AA, $80
  db $86, $AA, $80, $86, $A8, $80, $8B, $A8, $80, $8F, $A8, $80
  db $88, $AD, $80, $8D
  db $16, ((MusicPacket11Voice3 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice3 - MusicPacket11Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $1037. Start of the voice command stream.
MusicPacket11Voice2:
  db $0B, $FE ; Voice transpose
  db $1C, $01 ; Voice echo
  db $06, $A2 ; Gate ratio
  db $07, $46 ; Voice volume
  db $08, $04 ; Instrument preset
  db $07, $70 ; Voice volume
  db $09, $02 ; Octave
  db $92, $94, $96, $92, $A0, $99, $92, $92, $94, $96, $92, $A0
  db $79
  db $07, $50 ; Voice volume
  db $78
  db $07, $40 ; Voice volume
  db $77
  db $07, $30 ; Voice volume
  db $76
  db $16, ((MusicPacket11Voice2 - MusicPacket11Sequence + $0D20) >> 8), ((MusicPacket11Voice2 - MusicPacket11Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $105F. This voice begins at an end marker.
MusicPacket11Voice1:
  db $17

; ARAM $1060. This voice begins at an end marker.
MusicPacket11Voice0:
  db $17, $FF
MusicPacket11SequenceEnd:
dataStruct MusicPacket11UploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcSequenceUploadPacket14: SpcUploadBlock, { payload_bytes = MusicPacket14SequenceEnd - MusicPacket14Sequence, aram_destination = $0D20 }

MusicPacket14Sequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MusicPacket14Voice7 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice7 - MusicPacket14Sequence + $0D20) & $FF)
  db ((MusicPacket14Voice6 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice6 - MusicPacket14Sequence + $0D20) & $FF)
  db ((MusicPacket14Voice5 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice5 - MusicPacket14Sequence + $0D20) & $FF)
  db ((MusicPacket14Voice4 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice4 - MusicPacket14Sequence + $0D20) & $FF)
  db ((MusicPacket14Voice3 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice3 - MusicPacket14Sequence + $0D20) & $FF)
  db ((MusicPacket14Voice2 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice2 - MusicPacket14Sequence + $0D20) & $FF)
  db ((MusicPacket14Voice1 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice1 - MusicPacket14Sequence + $0D20) & $FF)
  db ((MusicPacket14Voice0 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice0 - MusicPacket14Sequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MusicPacket14Voice7:
  db $05, $01, $BC ; Clock rate (8.8 fixed point)
  db $0A, $04 ; Song transpose
  db $04, $00 ; Voice flags
  db $06, $DC ; Gate ratio
  db $1C, $01 ; Voice echo
  db $1D, $1A ; Key-on gain
  db $07, $25 ; Voice volume
  db $08, $13 ; Instrument preset
  db $09, $05 ; Octave
  db $0C, $05 ; Voice fine pitch
  db $AA, $C0, $66, $68, $8A, $8A, $88, $AD, $C0, $A6, $C0, $63
  db $65, $86, $A6, $85, $C1, $80, $A3, $C0, $81, $83, $A1, $85
  db $A6, $80, $A1, $8B, $80, $8B, $80, $8B, $8A, $88, $86, $A6
  db $80, $68, $6A, $A8, $80, $81, $AA, $C0, $66, $68, $8A, $8A
  db $88, $AD, $C0, $A6, $C0, $63, $65, $86, $A6, $85, $C1, $80
  db $A3, $C0, $81, $83, $A1, $85, $A6, $80, $A1, $8B, $80, $8B
  db $80, $8B, $8A, $88, $86, $A6, $80, $68, $6A, $A8, $80
  db $08, $06 ; Instrument preset
  db $06, $E8 ; Gate ratio
  db $09, $05 ; Octave
  db $07, $35 ; Voice volume
  db $81, $E3, $A5, $A6, $88, $60, $8A, $60, $8B, $ED, $C0, $AB
  db $AA, $AB, $80, $C6, $80, $AD, $AB, $8A, $A8, $80, $AA, $80
  db $6B, $6A, $C8, $CD, $A0, $66, $68, $6A, $6D, $CB, $AA, $A8
  db $ED, $E8
  db $16, ((MusicPacket14Voice7 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice7 - MusicPacket14Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0DCA. Start of the voice command stream.
MusicPacket14Voice6:
  db $04, $00 ; Voice flags
  db $1C, $01 ; Voice echo
  db $1D, $1A ; Key-on gain
  db $06, $DC ; Gate ratio
  db $07, $20 ; Voice volume
  db $08, $13 ; Instrument preset
  db $09, $05 ; Octave
  db $CA, $A0, $66, $68, $8A, $8A, $88, $CD, $A0, $C6, $A0, $63
  db $65, $86, $A6, $85, $C1, $80, $C3, $A0, $81, $83, $A1, $85
  db $A6, $80, $A1, $AB, $AB, $8B, $8A, $88, $86, $A6, $80, $68
  db $6A, $A8, $80, $81
  db $07, $2A ; Voice volume
  db $CD, $A0, $6A, $6B, $8D, $8D, $8D, $C8, $A0, $AA, $C0, $66
  db $68, $8A, $AA, $8B, $AD, $A0, $80, $AB, $C0, $66, $68, $6A
  db $6B, $AA, $88, $AA, $A0, $80, $AF, $AF, $8F, $8D, $8B, $8A
  db $AD, $80, $6D, $6F, $AD, $80
  db $08, $12 ; Instrument preset
  db $07, $30 ; Voice volume
  db $0C, $04 ; Voice fine pitch
  db $06, $00 ; Gate ratio
  db $81, $E3, $A5, $A6, $88, $60, $8A, $60, $8B, $ED, $C0, $AB
  db $AA, $AB, $80, $C6, $80, $AD, $AB, $8A, $A8, $80, $AA, $80
  db $6B, $6A, $C8, $CD, $A0, $66, $68, $6A, $6D, $CB, $AA, $A8
  db $ED, $E8
  db $16, ((MusicPacket14Voice6 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice6 - MusicPacket14Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E5E. Start of the voice command stream.
MusicPacket14Voice5:
  db $1C, $01 ; Voice echo
  db $06, $64 ; Gate ratio
  db $1D, $12 ; Key-on gain
  db $07, $40 ; Voice volume
  db $09, $05 ; Octave
  db $18, $1E ; Stereo pan
  db $04, $00 ; Voice flags
  db $08, $09 ; Instrument preset
  db $AD, $A0, $AD, $A0, $AD, $A0, $AD, $A0, $AA, $A0, $AA, $A0
  db $C8, $C0, $AB, $C0, $A6, $AA, $C0, $AD, $AB, $C0, $AF, $AD
  db $C0, $A8, $AD, $A0, $AD, $A0, $AD, $A0, $AD, $A0, $AA, $A0
  db $AA, $A0, $C8, $C0, $AB, $C0, $A6, $AA, $C0, $AD, $AB, $C0
  db $AF, $AD, $C0, $A8, $A0, $C6, $A0, $A0, $A6, $B1, $80, $8F
  db $CD, $C0, $A0, $AA, $AB, $AD, $CF, $A0, $AB, $CA, $AB, $A1
  db $AD, $80, $6B, $6A, $C8, $AD, $AD, $A0, $A6, $CF, $AD, $AB
  db $CD, $C8, $C1, $A8, $8D, $99
  db $16, ((MusicPacket14Voice5 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice5 - MusicPacket14Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0ECC. Start of the voice command stream.
MusicPacket14Voice4:
  db $06, $C8 ; Gate ratio
  db $07, $5A ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
  db $A6, $80, $86, $C6, $A5, $80, $85, $A1, $80, $81, $A3, $80
  db $83, $A1, $80, $86, $A1, $80, $83, $A1, $80, $81, $AB, $80
  db $8B, $A6, $80, $8B, $AA, $80, $81, $A6, $80, $81, $AB, $80
  db $8B, $A6, $80, $8B, $AD, $80, $8D, $A8, $80, $81, $A6, $80
  db $86, $C6, $A5, $80, $85, $A1, $80, $81, $A3, $80, $83, $A1
  db $80, $86, $A1, $80, $83, $A1, $80, $81, $AB, $80, $8B, $A6
  db $80, $8B, $AA, $80, $81, $A6, $80, $81, $AB, $80, $8B, $A6
  db $80, $8B, $AD, $80, $8D, $A8, $80, $8D, $AB, $80, $8B, $AB
  db $80, $8B, $AD, $80, $8D, $AB, $80, $8B, $AA, $80, $8A, $AD
  db $80, $8D, $B0, $80, $90, $AF, $80, $8D, $AB, $80, $8B, $A6
  db $80, $8B, $AA, $80, $8A, $AA, $80, $8A, $AD, $80, $86, $AB
  db $AA, $A8, $80, $86, $B1, $8F, $8D, $AB, $80, $8B, $A6, $80
  db $8B, $AD, $80, $8D, $AD, $80, $8D, $A8, $80, $8D, $A8, $8D
  db $88
  db $16, ((MusicPacket14Voice4 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice4 - MusicPacket14Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F75. Start of the voice command stream.
MusicPacket14Voice3:
  db $1D, $16 ; Key-on gain
  db $06, $C8 ; Gate ratio
  db $07, $60 ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
  db $94, $74, $74, $9C, $94, $60, $94, $74, $9C, $94, $94, $74
  db $74, $9C, $94, $60, $94, $74, $9C, $74, $74
  db $16, ((MusicPacket14Voice3 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice3 - MusicPacket14Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F98. Start of the voice command stream.
MusicPacket14Voice2:
  db $1C, $01 ; Voice echo
  db $06, $64 ; Gate ratio
  db $1D, $12 ; Key-on gain
  db $07, $40 ; Voice volume
  db $09, $05 ; Octave
  db $18, $1E ; Stereo pan
  db $04, $00 ; Voice flags
  db $08, $09 ; Instrument preset
  db $AA, $A0, $AA, $A0, $A8, $A0, $A8, $A0, $A6, $A0, $A6, $A0
  db $C1, $C0, $AF, $C0, $AB, $AD, $C0, $AA, $AF, $C0, $B2, $D2
  db $A0, $B1, $AA, $A0, $AA, $A0, $A8, $A0, $A8, $A0, $A6, $A0
  db $A6, $A0, $C1, $C0, $AF, $C0, $AB, $AD, $C0, $AA, $AF, $C0
  db $B2, $D2, $A0, $B1
  db $09, $02 ; Octave
  db $EB, $CD, $A0, $AB, $EA, $CB, $CD, $C6, $A0, $A8, $CA, $A0
  db $A6, $CA, $A8, $A6, $C8, $A0, $AD, $C6, $A0, $AA, $C8, $A0
  db $AD, $C8, $80, $86, $88, $86
  db $16, ((MusicPacket14Voice2 - MusicPacket14Sequence + $0D20) >> 8), ((MusicPacket14Voice2 - MusicPacket14Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $1000. This voice begins at an end marker.
MusicPacket14Voice1:
  db $17

; ARAM $1001. This voice begins at an end marker.
MusicPacket14Voice0:
  db $17
MusicPacket14SequenceEnd:
dataStruct MusicPacket14UploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct CardTableMusicUploadPacket: SpcUploadBlock, { payload_bytes = CardTableMusicSequenceEnd - CardTableMusicSequence, aram_destination = $0D20 }

; Packet $16 payload. Eight big-endian ARAM track pointers precede the sequence data loaded at
; $0D20.
CardTableMusicSequence:
  ; Card-table sequence with five looping DSP voices.
  incsrc "../assets/native/card-table-music.asm"
  assert pc() - CardTableMusicSequence == $0002DA

; The uploaded sequence ends here. The next word belongs to the packet trailer.
CardTableMusicSequenceEnd:
dataStruct CardTableMusicUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct TitleMusicUploadPacket: SpcUploadBlock, { payload_bytes = TitleMusicSequenceEnd - TitleMusicSequence, aram_destination = $0D20 }

; Packet $15 payload. Eight big-endian ARAM track pointers precede the sequence data loaded at
; $0D20.
TitleMusicSequence:

; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((TitleMusicVoice7 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice7 - TitleMusicSequence + $0D20) & $FF)
  db ((TitleMusicVoice6 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice6 - TitleMusicSequence + $0D20) & $FF)
  db ((TitleMusicVoice5 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice5 - TitleMusicSequence + $0D20) & $FF)
  db ((TitleMusicVoice4 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice4 - TitleMusicSequence + $0D20) & $FF)
  db ((TitleMusicVoice3 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice3 - TitleMusicSequence + $0D20) & $FF)
  db ((TitleMusicVoice2 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice2 - TitleMusicSequence + $0D20) & $FF)
  db ((TitleMusicVoice1 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice1 - TitleMusicSequence + $0D20) & $FF)
  db ((TitleMusicVoice0 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice0 - TitleMusicSequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
TitleMusicVoice7:
  db $05, $01, $B5 ; Clock rate (8.8 fixed point)
  db $0A, $01 ; Song transpose
  db $0C, $04 ; Voice fine pitch
  db $19, $68 ; Song volume
  db $1B, $02 ; Echo preset
  db $00
  db $04, $08 ; Voice flags
  db $1C, $01 ; Voice echo
  db $1D, $1A ; Key-on gain
  db $06, $E1 ; Gate ratio
  db $07, $3C ; Voice volume
  db $08, $0E ; Instrument preset
  db $09, $03 ; Octave
  db $18, $F1 ; Stereo pan
  db $AA, $AA, $8B, $AD, $8B, $AA, $A6, $88, $A1, $80, $A0, $AA
  db $8B, $AD, $8B, $CA, $A0, $A6, $AB, $AB, $8D, $AF, $8D, $AB
  db $A6, $A8, $AB, $AA, $AA, $8A, $88, $86, $E8, $80, $AA, $AA
  db $8B, $AD, $8B, $AA, $A6, $88, $A1, $80, $A0, $AA, $8B, $AD
  db $8B, $CA, $A0, $A6, $AB, $AB, $8D, $AF, $8D, $AB, $A6, $A8
  db $AB, $AA, $AA, $8A, $88, $86, $E8, $80
  db $08, $09 ; Instrument preset
  db $07, $40 ; Voice volume
  db $A0, $AF, $91, $8F, $8D, $8B, $AD, $AA, $A6, $88, $8A, $AB
  db $AB, $8D, $8B, $8A, $88, $AA, $8A, $AB, $80, $AD, $A0, $8F
  db $8F, $8E, $8E, $8F, $91, $AF, $AD, $8A, $86, $88, $86, $A8
  db $A8, $80, $8A, $AB, $CA, $80, $88, $AD, $A0, $AF, $91, $8F
  db $8D, $8B, $AD, $AA, $A6, $88, $8A, $AB, $AB, $8D, $8B, $8A
  db $88, $AA, $8A, $AB, $80, $AD, $A0, $8F, $8F, $8E, $8E, $8F
  db $91, $AF, $AD, $8A, $86, $88, $86, $A8, $A8, $80, $8A, $AB
  db $CA, $80, $88, $86, $8D
  db $16, ((TitleMusicVoice7 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice7 - TitleMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0DF1. Start of the voice command stream.
TitleMusicVoice6:
  db $04, $00 ; Voice flags
  db $1D, $1A ; Key-on gain
  db $06, $DC ; Gate ratio
  db $07, $32 ; Voice volume
  db $08, $0E ; Instrument preset
  db $09, $05 ; Octave
  db $60, $AA, $AA, $8B, $AD, $8B, $AA, $A6, $88, $A1, $80, $A0
  db $AA, $8B, $AD, $8B, $CA, $A0, $A6, $AB, $AB, $8D, $AF, $8D
  db $AB, $A6, $A8, $AB, $AA, $AA, $8A, $88, $86, $68, $E8, $A6
  db $A6, $88, $AA, $88, $A6, $A1, $81, $AA, $80, $A0, $A6, $88
  db $AA, $88, $C6, $A0, $A1, $A8, $A8, $8A, $AB, $8A, $A8, $A6
  db $A3, $A6, $A6, $A6, $86, $81, $81, $81, $ED
  db $08, $12 ; Instrument preset
  db $06, $FD ; Gate ratio
  db $EB, $EA, $E8, $EA, $EB, $EA, $C8, $A3, $80, $88, $C6, $A5
  db $AD, $EB, $EA, $E8, $EA, $EB, $EA, $C8, $A3, $80, $88, $C6
  db $C5
  db $16, ((TitleMusicVoice6 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice6 - TitleMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E63. Start of the voice command stream.
TitleMusicVoice5:
  db $1C, $01 ; Voice echo
  db $06, $64 ; Gate ratio
  db $1D, $12 ; Key-on gain
  db $07, $28 ; Voice volume
  db $08, $05 ; Instrument preset
  db $09, $04 ; Octave
  db $18, $1E ; Stereo pan
  db $C6, $86, $A6, $80, $C6, $81, $A1, $80, $C6, $86, $A6, $80
  db $A1, $A6, $88, $8A, $88, $86, $AB, $80, $86, $8B, $8B, $8D
  db $8B, $AB, $80, $8B, $8B, $AB, $80, $A6, $80, $86, $86, $86
  db $88, $86, $A8, $80, $88, $C8, $C6, $86, $A6, $80, $C6, $81
  db $A1, $80, $C6, $86, $A6, $80, $A1, $A6, $88, $8A, $88, $86
  db $AB, $80, $86, $8B, $8B, $8D, $8B, $AB, $80, $8B, $8B, $AB
  db $80, $A6, $80, $86, $86, $86, $88, $86, $A8, $80, $88, $AD
  db $A8
  db $08, $09 ; Instrument preset
  db $07, $35 ; Voice volume
  db $60, $A0, $AF, $91, $8F, $8D, $8B, $AD, $AA, $A6, $88, $8A
  db $AB, $AB, $8D, $8B, $8A, $88, $AA, $8A, $AB, $80, $AD, $A0
  db $8F, $8F, $8E, $8E, $8F, $91, $AF, $AD, $8A, $86, $88, $86
  db $A8, $A8, $80, $8A, $AB, $CA, $80, $88, $86, $88, $A0, $AF
  db $91, $8F, $8D, $8B, $AD, $AA, $A6, $88, $8A, $AB, $AB, $8D
  db $8B, $8A, $88, $AA, $8A, $AB, $80, $AD, $A0, $8F, $8F, $8E
  db $8E, $8F, $91, $AF, $AD, $8A, $86, $88, $86, $A8, $A8, $80
  db $8A, $AB, $CA, $80, $88, $86, $6D
  db $16, ((TitleMusicVoice5 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice5 - TitleMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F29. Start of the voice command stream.
TitleMusicVoice4:
  db $06, $C8 ; Gate ratio
  db $07, $5A ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
  db $C6, $86, $A6, $80, $C6, $81, $A1, $80, $C6, $86, $A6, $80
  db $A1, $A6, $88, $8A, $88, $86, $AB, $80, $86, $8B, $8B, $8D
  db $8B, $AB, $80, $8B, $8B, $AB, $80, $A6, $80, $86, $86, $86
  db $88, $86, $A8, $80, $88, $C8, $C6, $86, $A6, $80, $C6, $81
  db $A1, $80, $C6, $86, $A6, $80, $A1, $A6, $88, $8A, $88, $86
  db $AB, $80, $86, $8B, $8B, $8D, $8B, $AB, $80, $8B, $8B, $AB
  db $80, $A6, $80, $86, $86, $86, $88, $86, $A8, $80, $88, $AD
  db $A8, $8B, $8B, $8B, $8B, $80, $8B, $AB, $8A, $8A, $8A, $8A
  db $80, $8A, $A6, $88, $88, $88, $88, $80, $8A, $A8, $8A, $8A
  db $86, $8A, $80, $86, $AA, $8B, $8B, $86, $8B, $80, $8A, $AB
  db $8A, $8A, $8A, $8A, $80, $86, $A1, $83, $83, $88, $83, $80
  db $86, $A8, $81, $81, $81, $81, $83, $85, $A1, $8B, $8B, $8B
  db $8B, $80, $8B, $AB, $8A, $8A, $8A, $8A, $80, $8A, $A6, $88
  db $88, $88, $88, $80, $8A, $A8, $8A, $8A, $86, $8A, $80, $86
  db $AA, $8B, $8B, $86, $8B, $80, $8A, $AB, $8A, $8A, $8A, $8A
  db $80, $86, $A1, $83, $83, $88, $83, $80, $86, $A8, $81, $81
  db $81, $81, $83, $85, $86, $88
  db $16, ((TitleMusicVoice4 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice4 - TitleMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0FFB. Start of the voice command stream.
TitleMusicVoice3:
  db $04, $00 ; Voice flags
  db $1D, $16 ; Key-on gain
  db $06, $30 ; Gate ratio
  db $07, $78 ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
  db $B5, $BB
  db $16, ((TitleMusicVoice3 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice3 - TitleMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $100D. Start of the voice command stream.
TitleMusicVoice2:
  db $04, $08 ; Voice flags
  db $1D, $16 ; Key-on gain
  db $06, $80 ; Gate ratio
  db $07, $30 ; Voice volume
  db $08, $03 ; Instrument preset
  db $09, $03 ; Octave
  db $80, $88, $80, $88, $80, $68, $68, $80, $88
  db $16, ((TitleMusicVoice2 - TitleMusicSequence + $0D20) >> 8), ((TitleMusicVoice2 - TitleMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $1026. This voice begins at an end marker.
TitleMusicVoice1:
  db $17

; ARAM $1027. This voice begins at an end marker.
TitleMusicVoice0:
  db $17

; The uploaded sequence ends here. The next word belongs to the packet trailer.
TitleMusicSequenceEnd:
dataStruct TitleMusicUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct RulesMenuMusicUploadPacket: SpcUploadBlock, { payload_bytes = RulesMenuMusicSequenceEnd - RulesMenuMusicSequence, aram_destination = $0D20 }

; Packet $17 payload. Eight big-endian ARAM track pointers precede the sequence data loaded at
; $0D20.
RulesMenuMusicSequence:

; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((RulesMenuMusicVoice7 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice7 - RulesMenuMusicSequence + $0D20) & $FF)
  db ((RulesMenuMusicVoice6 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice6 - RulesMenuMusicSequence + $0D20) & $FF)
  db ((RulesMenuMusicVoice5 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice5 - RulesMenuMusicSequence + $0D20) & $FF)
  db ((RulesMenuMusicVoice4 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice4 - RulesMenuMusicSequence + $0D20) & $FF)
  db ((RulesMenuMusicVoice3 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice3 - RulesMenuMusicSequence + $0D20) & $FF)
  db ((RulesMenuMusicVoice2 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice2 - RulesMenuMusicSequence + $0D20) & $FF)
  db ((RulesMenuMusicVoice1 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice1 - RulesMenuMusicSequence + $0D20) & $FF)
  db ((RulesMenuMusicVoice0 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice0 - RulesMenuMusicSequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
RulesMenuMusicVoice7:
  db $05, $01, $88 ; Clock rate (8.8 fixed point)
  db $19, $73 ; Song volume
  db $0A, $03 ; Song transpose
  db $1B, $01 ; Echo preset
  db $01
  db $1C, $01 ; Voice echo
  db $1D, $13 ; Key-on gain
  db $06, $DC ; Gate ratio
  db $07, $40 ; Voice volume
  db $08, $08 ; Instrument preset
  db $09, $05 ; Octave
  db $A6, $A0, $A0, $66, $68, $8A, $EB, $AD, $A0, $80, $8F, $8D
  db $86, $A8, $A0, $A1, $88, $81, $A6, $A0, $A0, $66, $68, $8A
  db $AB, $A0, $B2, $80, $71, $6F, $AD, $A0, $80, $8D, $92, $8D
  db $B2, $80, $6D, $72, $B4, $A0
  db $08, $09 ; Instrument preset
  db $D2, $80, $91, $92, $8D, $AD, $80, $6B, $6A, $AB, $AD, $D1
  db $80, $8F, $8D, $8B, $AD, $80, $6B, $6A, $AD, $B2, $D2, $80
  db $8F, $91, $92, $B2, $80, $74, $72, $AD, $80, $92, $D2, $80
  db $92, $94, $8D, $92, $74, $72, $B4, $80, $8D, $AD
  db $08, $10 ; Instrument preset
  db $86, $80, $A0, $80, $86, $88, $8A, $CB, $C0, $8D, $80, $A0
  db $80, $8F, $8D, $86, $88, $80, $A0, $80, $85, $83, $81, $86
  db $80, $C0, $66, $68, $8A, $8B, $80, $A0, $B2, $80, $71, $6F
  db $8D, $80, $A0, $80, $8D, $92, $8D, $92, $80, $80, $6D, $72
  db $B4, $80, $80
  db $08, $08 ; Instrument preset
  db $D2, $80, $91, $92, $8D, $AD, $80, $6B, $6A, $AB, $8D, $92
  db $D1, $80, $8F, $8D, $8B, $AD, $80, $6B, $6A, $AD, $B2, $D2
  db $80, $8F, $91, $92, $B2, $80, $74, $72, $AD, $80, $92, $D2
  db $80, $92, $94, $8D, $72, $8D, $72, $71, $8D, $71, $6F, $8B
  db $6F, $6D, $88, $6D
  db $16, ((RulesMenuMusicVoice7 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice7 - RulesMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E0F. Start of the voice command stream.
RulesMenuMusicVoice6:
  db $04, $00 ; Voice flags
  db $1C, $01 ; Voice echo
  db $1D, $11 ; Key-on gain
  db $06, $30 ; Gate ratio
  db $07, $25 ; Voice volume
  db $08, $09 ; Instrument preset
  db $09, $05 ; Octave
  db $80, $86, $86, $60, $66, $60, $86, $60, $86, $80, $80, $8B
  db $8B, $60, $6B, $60, $8B, $60, $8B, $80, $80, $8D, $8D, $60
  db $6D, $60, $8D, $60, $8D, $80, $80, $8D, $8D, $60, $6D, $60
  db $8D, $60, $8D, $80, $80, $86, $86, $60, $66, $60, $86, $60
  db $86, $80, $80, $8B, $8B, $60, $6B, $60, $8B, $60, $8B, $80
  db $80, $8D, $8D, $60, $6D, $60, $8D, $60, $8D, $80, $80, $88
  db $88, $60, $68, $60, $8D, $60, $8D, $80
  db $09, $04 ; Octave
  db $80, $92, $97, $92, $77, $80, $72, $97, $92, $80, $92, $96
  db $92, $76, $80, $72, $96, $92, $80, $94, $94, $94, $74, $80
  db $74, $97, $94, $80, $96, $92, $96, $80, $72, $72, $96, $92
  db $80, $92, $8B, $92, $72, $80, $6B, $92, $8B, $80, $96, $92
  db $96, $80, $72, $72, $96, $92, $80, $92, $97, $8F, $80, $6D
  db $6D, $8F, $8D, $81, $83, $85, $86, $68, $6A, $6B, $6D, $6F
  db $71, $72, $74
  db $16, ((RulesMenuMusicVoice6 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice6 - RulesMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0EBE. Start of the voice command stream.
RulesMenuMusicVoice5:
  db $1C, $01 ; Voice echo
  db $1D, $16 ; Key-on gain
  db $06, $F8 ; Gate ratio
  db $04, $08 ; Voice flags
  db $07, $20 ; Voice volume
  db $08, $12 ; Instrument preset
  db $09, $02 ; Octave
  db $A0, $C6, $A0, $A0, $A6, $CB, $A0, $A1, $C8, $A0, $A1, $AA
  db $A8, $A0, $A6, $CA, $A0, $A6, $CB, $A0, $A8, $AA, $AB, $CD
  db $A1, $A1, $EB, $EA, $E8, $CD, $C6, $EB, $CA, $AA, $AA, $CB
  db $AA, $A8, $CD, $A0, $A1
  db $16, ((RulesMenuMusicVoice5 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice5 - RulesMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0EF9. Start of the voice command stream.
RulesMenuMusicVoice4:
  db $04, $00 ; Voice flags
  db $06, $D2 ; Gate ratio
  db $1D, $1B ; Key-on gain
  db $07, $40 ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
  db $86, $86, $86, $66, $66, $60, $86, $66, $86, $86, $8B, $8B
  db $8B, $6B, $6B, $60, $8B, $6B, $8B, $8B, $8D, $8D, $8D, $6D
  db $6D, $60, $8D, $6D, $8D, $8D, $8D, $8D, $8D, $6D, $6D, $60
  db $8D, $6D, $8D, $8D, $86, $86, $86, $66, $66, $60, $86, $66
  db $86, $86, $8B, $8B, $8B, $6B, $6B, $60, $8B, $6B, $8B, $8B
  db $8D, $8D, $8D, $6D, $6D, $60, $8D, $6D, $88, $8D, $88, $88
  db $88, $68, $68, $60, $8D, $6D, $8D, $81, $8B, $8B, $8B, $66
  db $6B, $60, $86, $6B, $8B, $86, $86, $86, $86, $66, $66, $60
  db $8A, $6A, $8A, $86, $88, $88, $88, $68, $68, $60, $8D, $6D
  db $8D, $8D, $86, $86, $86, $66, $66, $60, $86, $66, $8D, $86
  db $8B, $8B, $8B, $6B, $66, $60, $86, $6B, $86, $8B, $8A, $8A
  db $8A, $6A, $6A, $60, $86, $6A, $86, $86, $8B, $8B, $8B, $66
  db $6B, $60, $8D, $6D, $88, $8D, $86, $86, $86, $66, $66, $60
  db $91, $71, $83, $61, $61
  db $16, ((RulesMenuMusicVoice4 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice4 - RulesMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0FAA. Start of the voice command stream.
RulesMenuMusicVoice3:
  db $04, $00 ; Voice flags
  db $0B, $02 ; Voice transpose
  db $06, $C8 ; Gate ratio
  db $1D, $18 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $07, $70 ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
  db $92, $60, $72, $98, $92, $80, $92, $98, $92, $92, $60, $72
  db $98, $72, $72, $80, $72, $72, $98, $92
  db $16, ((RulesMenuMusicVoice3 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice3 - RulesMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0FD2. Start of the voice command stream.
RulesMenuMusicVoice2:
  db $04, $00 ; Voice flags
  db $1C, $01 ; Voice echo
  db $1D, $11 ; Key-on gain
  db $06, $30 ; Gate ratio
  db $07, $25 ; Voice volume
  db $08, $09 ; Instrument preset
  db $09, $05 ; Octave
  db $80, $8A, $8A, $60, $6A, $60, $8A, $60, $8A, $80, $80, $86
  db $86, $60, $66, $60, $86, $60, $86, $80, $80, $88, $88, $60
  db $68, $60, $88, $60, $88, $80, $80, $81, $81, $60, $61, $60
  db $81, $60, $83, $80, $80, $8A, $8A, $60, $6A, $60, $8A, $60
  db $8A, $80, $80, $86, $86, $60, $66, $60, $86, $60, $86, $80
  db $80, $88, $88, $60, $68, $60, $88, $60, $88, $80, $80, $8D
  db $8D, $60, $6D, $60, $88, $60, $81, $80
  db $08, $08 ; Instrument preset
  db $09, $04 ; Octave
  db $EF, $ED, $CB, $AA, $A8, $CA, $AB, $AD, $EF, $CD, $CD, $CF
  db $AD, $AB, $CA, $A0, $A8
  db $16, ((RulesMenuMusicVoice2 - RulesMenuMusicSequence + $0D20) >> 8), ((RulesMenuMusicVoice2 - RulesMenuMusicSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $1049. This voice begins at an end marker.
RulesMenuMusicVoice1:
  db $17

; ARAM $104A. This voice begins at an end marker.
RulesMenuMusicVoice0:
  db $17, $FF

; The uploaded sequence ends here. The next word belongs to the packet trailer.
RulesMenuMusicSequenceEnd:
dataStruct RulesMenuMusicUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct MatchingBonusMusicUploadPacket: SpcUploadBlock, { payload_bytes = MatchingBonusMusicSequenceEnd - MatchingBonusMusicSequence, aram_destination = $0D20 }

MatchingBonusMusicSequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MatchingBonusMusicVoice7 - MatchingBonusMusicSequence + $0D20) >> 8), ((MatchingBonusMusicVoice7 - MatchingBonusMusicSequence + $0D20) & $FF)
  db ((MatchingBonusMusicVoice6 - MatchingBonusMusicSequence + $0D20) >> 8), ((MatchingBonusMusicVoice6 - MatchingBonusMusicSequence + $0D20) & $FF)
  db ((MatchingBonusMusicVoice5 - MatchingBonusMusicSequence + $0D20) >> 8), ((MatchingBonusMusicVoice5 - MatchingBonusMusicSequence + $0D20) & $FF)
  db ((MatchingBonusMusicVoice4 - MatchingBonusMusicSequence + $0D20) >> 8), ((MatchingBonusMusicVoice4 - MatchingBonusMusicSequence + $0D20) & $FF)
  db ((MatchingBonusMusicVoice3 - MatchingBonusMusicSequence + $0D20) >> 8), ((MatchingBonusMusicVoice3 - MatchingBonusMusicSequence + $0D20) & $FF)
  db ((MatchingBonusMusicVoice2 - MatchingBonusMusicSequence + $0D20) >> 8), ((MatchingBonusMusicVoice2 - MatchingBonusMusicSequence + $0D20) & $FF)
  db ((MatchingBonusMusicVoice1 - MatchingBonusMusicSequence + $0D20) >> 8), ((MatchingBonusMusicVoice1 - MatchingBonusMusicSequence + $0D20) & $FF)
  db ((MatchingBonusMusicVoice0 - MatchingBonusMusicSequence + $0D20) >> 8), ((MatchingBonusMusicVoice0 - MatchingBonusMusicSequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MatchingBonusMusicVoice7:
  db $05, $01, $70 ; Clock rate (8.8 fixed point)
  db $19, $73 ; Song volume
  db $0A, $03 ; Song transpose
  db $1B, $01 ; Echo preset
  db $01
  db $1C, $01 ; Voice echo
  db $1D, $13 ; Key-on gain
  db $06, $DC ; Gate ratio
  db $07, $40 ; Voice volume
  db $08, $08 ; Instrument preset
  db $09, $04 ; Octave
  db $86, $60, $67
  db $07, $45 ; Voice volume
  db $88, $60, $69
  db $07, $4A ; Voice volume
  db $8A, $60, $6D
  db $07, $50 ; Voice volume
  db $8F, $60, $72, $A0, $6E, $60, $CD, $A0
  db $17 ; End voice

; ARAM $0D5E. Start of the voice command stream.
MatchingBonusMusicVoice6:
  db $04, $00 ; Voice flags
  db $1C, $01 ; Voice echo
  db $1D, $11 ; Key-on gain
  db $06, $30 ; Gate ratio
  db $07, $25 ; Voice volume
  db $08, $09 ; Instrument preset
  db $09, $04 ; Octave
  db $86, $60, $67
  db $07, $2A ; Voice volume
  db $88, $60, $69
  db $07, $2F ; Voice volume
  db $8A, $60, $6D
  db $07, $33 ; Voice volume
  db $8F, $60, $72, $A0, $6E, $60, $CD, $A0
  db $17 ; End voice

; ARAM $0D84. Start of the voice command stream.
MatchingBonusMusicVoice5:
  db $1C, $01 ; Voice echo
  db $1D, $16 ; Key-on gain
  db $06, $F8 ; Gate ratio
  db $04, $08 ; Voice flags
  db $07, $20 ; Voice volume
  db $08, $12 ; Instrument preset
  db $09, $02 ; Octave
  db $8A, $60, $6B, $8C, $60, $6D, $8E, $60, $72, $92, $60, $6D
  db $A0, $66, $60, $C6, $A0
  db $17 ; End voice

; ARAM $0DA4. Start of the voice command stream.
MatchingBonusMusicVoice4:
  db $04, $00 ; Voice flags
  db $06, $D2 ; Gate ratio
  db $1D, $1B ; Key-on gain
  db $07, $40 ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
  db $86, $60, $66
  db $07, $45 ; Voice volume
  db $8D, $60, $6D
  db $07, $4A ; Voice volume
  db $86, $60, $66
  db $07, $4F ; Voice volume
  db $81, $60, $61, $A0, $66, $60, $C6, $A0
  db $17 ; End voice

; ARAM $0DC8. Start of the voice command stream.
MatchingBonusMusicVoice3:
  db $04, $00 ; Voice flags
  db $0B, $02 ; Voice transpose
  db $06, $C8 ; Gate ratio
  db $1D, $18 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $07, $70 ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
  db $A0
  db $17 ; End voice

; ARAM $0DDA. Start of the voice command stream.
MatchingBonusMusicVoice2:
  db $04, $00 ; Voice flags
  db $1C, $01 ; Voice echo
  db $1D, $11 ; Key-on gain
  db $06, $30 ; Gate ratio
  db $07, $25 ; Voice volume
  db $08, $09 ; Instrument preset
  db $09, $05 ; Octave
  db $86, $60, $67, $88, $60, $69, $8A, $60, $6D, $8F, $60, $72
  db $A0, $6B, $60, $CA, $A0
  db $17 ; End voice

; ARAM $0DFA. This voice begins at an end marker.
MatchingBonusMusicVoice1:
  db $17

; ARAM $0DFB. This voice begins at an end marker.
MatchingBonusMusicVoice0:
  db $17
MatchingBonusMusicSequenceEnd:
dataStruct MatchingBonusMusicUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcSequenceUploadPacket19: SpcUploadBlock, { payload_bytes = MusicPacket19SequenceEnd - MusicPacket19Sequence, aram_destination = $0D20 }

MusicPacket19Sequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MusicPacket19Voice7 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice7 - MusicPacket19Sequence + $0D20) & $FF)
  db ((MusicPacket19Voice6 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice6 - MusicPacket19Sequence + $0D20) & $FF)
  db ((MusicPacket19Voice5 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice5 - MusicPacket19Sequence + $0D20) & $FF)
  db ((MusicPacket19Voice4 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice4 - MusicPacket19Sequence + $0D20) & $FF)
  db ((MusicPacket19Voice3 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice3 - MusicPacket19Sequence + $0D20) & $FF)
  db ((MusicPacket19Voice2 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice2 - MusicPacket19Sequence + $0D20) & $FF)
  db ((MusicPacket19Voice1 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice1 - MusicPacket19Sequence + $0D20) & $FF)
  db ((MusicPacket19Voice0 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice0 - MusicPacket19Sequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MusicPacket19Voice7:
  db $05, $01, $70 ; Clock rate (8.8 fixed point)
  db $04, $00 ; Voice flags
  db $18, $EC ; Stereo pan
  db $1D, $19 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $0A, $01 ; Song transpose
  db $07, $40 ; Voice volume
  db $08, $0E ; Instrument preset
  db $09, $04 ; Octave
  db $8D, $6A, $6B, $8D, $92, $B1, $AD, $68, $6A, $6B, $6D, $6F
  db $71, $72, $74, $72, $60, $7B, $60, $B9, $8D, $6A, $6B, $8D
  db $92, $B1, $AD, $79, $77, $76, $72, $76, $74, $72, $71, $92
  db $99, $BE
  db $07, $30 ; Voice volume
  db $09, $05 ; Octave
  db $8D, $6A, $6B, $8D, $92, $B1, $AD, $68, $6A, $6B, $6D, $6F
  db $71, $72, $74, $72, $60, $7B, $60, $B9, $8D, $6A, $6B, $8D
  db $92, $B1, $AD, $79, $77, $76, $72, $76, $74, $72, $71, $92
  db $99, $BE
  db $16, ((MusicPacket19Voice7 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice7 - MusicPacket19Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0D97. Start of the voice command stream.
MusicPacket19Voice6:
  db $04, $00 ; Voice flags
  db $18, $EC ; Stereo pan
  db $1D, $19 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $07, $20 ; Voice volume
  db $08, $0E ; Instrument preset
  db $09, $04 ; Octave
  db $60, $8D, $6A, $6B, $8D, $92, $B1, $AD, $68, $6A, $6B, $6D
  db $6F, $71, $72, $74, $72, $60, $7B, $60, $B9, $8D, $6A, $6B
  db $8D, $92, $B1, $AD, $79, $77, $76, $72, $76, $74, $72, $92
  db $96, $B9
  db $09, $05 ; Octave
  db $60, $8D, $6A, $6B, $8D, $92, $B1, $AD, $68, $6A, $6B, $6D
  db $6F, $71, $72, $74, $72, $60, $7B, $60, $B9, $8D, $6A, $6B
  db $8D, $92, $B1, $AD, $79, $77, $76, $72, $76, $74, $72, $92
  db $96, $B9
  db $16, ((MusicPacket19Voice6 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice6 - MusicPacket19Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0DF7. Start of the voice command stream.
MusicPacket19Voice5:
  db $04, $00 ; Voice flags
  db $06, $C8 ; Gate ratio
  db $18, $1E ; Stereo pan
  db $1C, $01 ; Voice echo
  db $1D, $16 ; Key-on gain
  db $07, $32 ; Voice volume
  db $08, $08 ; Instrument preset
  db $09, $04 ; Octave
  db $AA, $AA, $88, $8A, $A8, $AB, $8D, $8B, $CD, $AA, $AA, $88
  db $8A, $A8, $AB, $8D, $8B, $AA, $AD
  db $16, ((MusicPacket19Voice5 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice5 - MusicPacket19Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E1E. Start of the voice command stream.
MusicPacket19Voice4:
  db $04, $00 ; Voice flags
  db $18, $E2 ; Stereo pan
  db $06, $C8 ; Gate ratio
  db $1C, $01 ; Voice echo
  db $1D, $16 ; Key-on gain
  db $07, $3C ; Voice volume
  db $08, $08 ; Instrument preset
  db $09, $04 ; Octave
  db $A6, $A6, $8D, $8D, $AD, $A8, $8A, $88, $CA, $A6, $A6, $8D
  db $86, $AD, $A8, $8A, $88, $A6, $AA
  db $16, ((MusicPacket19Voice4 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice4 - MusicPacket19Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E45. Start of the voice command stream.
MusicPacket19Voice3:
  db $04, $00 ; Voice flags
  db $06, $C8 ; Gate ratio
  db $07, $4D ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
  db $86, $66, $66, $86, $86, $AD, $A1, $81, $61, $61, $83, $85
  db $86, $81, $A1, $86, $66, $66, $86, $86, $AD, $A1, $81, $61
  db $61, $83, $85, $86, $81, $A6
  db $16, ((MusicPacket19Voice3 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice3 - MusicPacket19Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E71. Start of the voice command stream.
MusicPacket19Voice2:
  db $0B, $FE ; Voice transpose
  db $1C, $01 ; Voice echo
  db $06, $A2 ; Gate ratio
  db $07, $46 ; Voice volume
  db $08, $04 ; Instrument preset
  db $07, $70 ; Voice volume
  db $09, $02 ; Octave
  db $B4, $BB, $94, $94, $9B, $94, $B4, $9B, $94, $80, $94, $BB
  db $B4, $BB, $94, $94, $9B, $94, $B4, $9B, $94, $80, $74, $74
  db $BB
  db $16, ((MusicPacket19Voice2 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice2 - MusicPacket19Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E9C. Start of the voice command stream.
MusicPacket19Voice1:
  db $04, $08 ; Voice flags
  db $18, $EC ; Stereo pan
  db $1D, $19 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $07, $30 ; Voice volume
  db $08, $21 ; Instrument preset
  db $09, $03 ; Octave
  db $60, $8D, $6A, $6B, $8D, $92, $B1, $AD, $79, $77, $76, $72
  db $76, $74, $72, $71, $72, $60, $7B, $60, $B9, $8D, $6A, $6B
  db $8D, $92, $B1, $AD, $79, $77, $76, $72, $76, $74, $72, $92
  db $96, $B9
  db $16, ((MusicPacket19Voice1 - MusicPacket19Sequence + $0D20) >> 8), ((MusicPacket19Voice1 - MusicPacket19Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0ED4. This voice begins at an end marker.
MusicPacket19Voice0:
  db $17, $FF
MusicPacket19SequenceEnd:
dataStruct MusicPacket19UploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcSequenceUploadPacket1A: SpcUploadBlock, { payload_bytes = MusicPacket1ASequenceEnd - MusicPacket1ASequence, aram_destination = $0D20 }

MusicPacket1ASequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MusicPacket1AVoice7 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice7 - MusicPacket1ASequence + $0D20) & $FF)
  db ((MusicPacket1AVoice6 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice6 - MusicPacket1ASequence + $0D20) & $FF)
  db ((MusicPacket1AVoice5 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice5 - MusicPacket1ASequence + $0D20) & $FF)
  db ((MusicPacket1AVoice4 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4 - MusicPacket1ASequence + $0D20) & $FF)
  db ((MusicPacket1AVoice3 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice3 - MusicPacket1ASequence + $0D20) & $FF)
  db ((MusicPacket1AVoice2 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice2 - MusicPacket1ASequence + $0D20) & $FF)
  db ((MusicPacket1AVoice1 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice1 - MusicPacket1ASequence + $0D20) & $FF)
  db ((MusicPacket1AVoice0 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice0 - MusicPacket1ASequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MusicPacket1AVoice7:
  db $19, $78 ; Song volume
  db $1C, $01 ; Voice echo
  db $1B, $01 ; Echo preset
  db $01
  db $05, $01, $C7 ; Clock rate (8.8 fixed point)
  db $06, $DC ; Gate ratio
  db $07, $0F ; Voice volume
  db $08, $13 ; Instrument preset
  db $E0
  db $09, $04 ; Octave
MusicPacket1AVoice7Loop:
  db $04, $48 ; Voice flags
  db $6D
  db $01 ; Toggle gate mode
  db $70
  db $0E, $07, ((MusicPacket1AVoice7Loop - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice7Loop - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1AVoice7Loop2:
  db $04, $00 ; Voice flags
  db $07, $37 ; Voice volume
MusicPacket1AVoice7Loop3:
  db $04, $00 ; Voice flags
MusicPacket1AVoice7Loop4:
  db $04, $00 ; Voice flags
  db $9C, $9C, $5C, $5E, $7C, $9A, $9C
  db $03 ; Toggle voice flag 3
  db $89
  db $03 ; Toggle voice flag 3
  db $95, $99, $55, $57, $60, $77, $79, $7A, $79, $97
  db $12, $00, ((MusicPacket1AVoice7Loop5 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice7Loop5 - MusicPacket1ASequence + $0D20) & $FF) ; Exit loop 0 and set flags
  db $79, $60, $7A, $60, $BC
  db $0E, $01, ((MusicPacket1AVoice7Loop4 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice7Loop4 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1AVoice7Loop5:
  db $75, $60, $79, $60, $B5
  db $0F, $01, ((MusicPacket1AVoice7Loop3 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice7Loop3 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 1
MusicPacket1AVoice7Loop6:
  db $04, $00 ; Voice flags
  db $77, $60, $70, $60, $77, $79, $9A
  db $0E, $01, ((MusicPacket1AVoice7Loop6 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice7Loop6 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
  db $79, $60, $75, $60, $79, $7A, $79, $77, $79, $60, $7A, $60
MusicPacket1AVoice7Loop7:
  db $04, $40 ; Voice flags
  db $5C
  db $01 ; Toggle gate mode
  db $5E
  db $0E, $03, ((MusicPacket1AVoice7Loop7 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice7Loop7 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1AVoice7Loop8:
  db $04, $00 ; Voice flags
  db $7A, $60, $75, $60, $7A, $7C, $9E
  db $0E, $01, ((MusicPacket1AVoice7Loop8 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice7Loop8 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
  db $7C, $60, $7C, $60, $7C, $7E
  db $03 ; Toggle voice flag 3
  db $68, $69
  db $01 ; Toggle gate mode
  db $4A
  db $0D, $3C ; Voice effect byte
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $6B
  db $0D, $00 ; Voice effect byte
  db $64, $60, $A4
MusicPacket1AVoice7Loop9:
  db $04, $00 ; Voice flags
MusicPacket1AVoice7Loop10:
  db $04, $00 ; Voice flags
  db $77, $60, $70, $70, $8F, $90
  db $0E, $01, ((MusicPacket1AVoice7Loop10 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice7Loop10 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
  db $77, $60, $79, $60, $7A, $79, $97
  db $13, $00, ((MusicPacket1AVoice7Loop11 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice7Loop11 - MusicPacket1ASequence + $0D20) & $FF) ; Exit loop 1 and set flags
  db $75, $60, $79, $60, $B5
  db $0F, $01, ((MusicPacket1AVoice7Loop9 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice7Loop9 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 1
MusicPacket1AVoice7Loop11:
  db $01 ; Toggle gate mode
  db $53
  db $01 ; Toggle gate mode
  db $54
  db $01 ; Toggle gate mode
  db $B5
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $95
  db $16, ((MusicPacket1AVoice7Loop2 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice7Loop2 - MusicPacket1ASequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0DF1. Start of the voice command stream.
MusicPacket1AVoice6:
  db $18, $32 ; Stereo pan
  db $1C, $01 ; Voice echo
  db $07, $18 ; Voice volume
  db $08, $12 ; Instrument preset
  db $09, $04 ; Octave
  db $E0, $E0
MusicPacket1AVoice6Loop:
  db $04, $00 ; Voice flags
MusicPacket1AVoice6Loop2:
  db $04, $00 ; Voice flags
  db $06, $FA ; Gate ratio
  db $F9
  db $06, $BE ; Gate ratio
  db $74, $60, $74, $75, $97, $74, $60, $75, $60, $77, $60, $B9
  db $06, $FA ; Gate ratio
  db $F9
  db $06, $BE ; Gate ratio
  db $74, $60, $74, $74, $97, $74, $60, $70, $60, $75, $60, $B0
  db $0E, $01, ((MusicPacket1AVoice6Loop2 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice6Loop2 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
  db $06, $3C ; Gate ratio
  db $80, $B4, $B4, $B4, $94
MusicPacket1AVoice6Loop3:
  db $04, $00 ; Voice flags
  db $80, $B5, $B5, $B5, $95
  db $0E, $01, ((MusicPacket1AVoice6Loop3 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice6Loop3 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
  db $80, $BC, $BC, $9C
  db $06, $FA ; Gate ratio
  db $BC
MusicPacket1AVoice6Loop4:
  db $04, $00 ; Voice flags
  db $06, $3C ; Gate ratio
  db $80, $B4, $B4, $B4, $94, $80, $B4, $94, $80, $75, $60
  db $06, $B4 ; Gate ratio
  db $B5
  db $0E, $01, ((MusicPacket1AVoice6Loop4 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice6Loop4 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
  db $16, ((MusicPacket1AVoice6Loop - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice6Loop - MusicPacket1ASequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E5A. Start of the voice command stream.
MusicPacket1AVoice5:
  db $18, $CE ; Stereo pan
  db $1C, $01 ; Voice echo
  db $07, $3C ; Voice volume
  db $08, $12 ; Instrument preset
  db $09, $03 ; Octave
  db $E0, $E0
MusicPacket1AVoice5Loop:
  db $04, $00 ; Voice flags
MusicPacket1AVoice5Loop2:
  db $04, $00 ; Voice flags
  db $06, $FA ; Gate ratio
  db $FC
  db $06, $BE ; Gate ratio
  db $77, $60, $77, $79, $9A, $77, $60, $79, $60, $7A, $60, $BC
  db $06, $FA ; Gate ratio
  db $FC
  db $06, $BE ; Gate ratio
  db $77, $60, $77, $77, $9A, $77, $60, $75, $60, $79, $60, $B5
  db $0E, $01, ((MusicPacket1AVoice5Loop2 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice5Loop2 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
  db $06, $3C ; Gate ratio
  db $80, $B7, $B7, $B7, $97, $80, $B9, $B9, $B9, $99, $80, $BA
  db $BA, $BA, $9A, $80
  db $03 ; Toggle voice flag 3
  db $A8, $A8, $88
  db $06, $FA ; Gate ratio
  db $A8
MusicPacket1AVoice5Loop3:
  db $04, $00 ; Voice flags
  db $06, $3C ; Gate ratio
  db $80, $B7, $B7, $B7, $97, $80, $B7, $97, $80, $79, $60
  db $06, $B4 ; Gate ratio
  db $B9
  db $0E, $01, ((MusicPacket1AVoice5Loop3 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice5Loop3 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
  db $16, ((MusicPacket1AVoice5Loop - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice5Loop - MusicPacket1ASequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0EC3. Start of the voice command stream.
MusicPacket1AVoice4:
  db $1C, $01 ; Voice echo
  db $06, $C8 ; Gate ratio
  db $07, $50 ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
MusicPacket1AVoice4Loop:
  db $04, $00 ; Voice flags
  db $89, $84
  db $0E, $06, ((MusicPacket1AVoice4Loop - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4Loop - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
  db $69, $6B, $8D
MusicPacket1AVoice4Loop2:
  db $04, $00 ; Voice flags
MusicPacket1AVoice4Loop3:
  db $04, $00 ; Voice flags
MusicPacket1AVoice4Loop4:
  db $04, $00 ; Voice flags
  db $89, $84, $89, $84, $89, $8B, $6D, $6B, $89, $8B, $84, $8B
  db $84
  db $12, $00, ((MusicPacket1AVoice4Loop5 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4Loop5 - MusicPacket1ASequence + $0D20) & $FF) ; Exit loop 0 and set flags
  db $8B, $8D, $6E, $6D, $8B
  db $0E, $01, ((MusicPacket1AVoice4Loop4 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4Loop4 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1AVoice4Loop5:
  db $13, $00, ((MusicPacket1AVoice4Loop6 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4Loop6 - MusicPacket1ASequence + $0D20) & $FF) ; Exit loop 1 and set flags
  db $89, $89, $A9
  db $0F, $01, ((MusicPacket1AVoice4Loop3 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4Loop3 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 1
MusicPacket1AVoice4Loop6:
  db $89, $6D, $60, $A9
MusicPacket1AVoice4Loop7:
  db $04, $00 ; Voice flags
  db $8B, $84, $8E, $84
  db $0E, $01, ((MusicPacket1AVoice4Loop7 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4Loop7 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1AVoice4Loop8:
  db $04, $00 ; Voice flags
  db $8D, $89, $90, $89
  db $0E, $01, ((MusicPacket1AVoice4Loop8 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4Loop8 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1AVoice4Loop9:
  db $04, $00 ; Voice flags
  db $8E, $89, $92, $89
  db $0E, $01, ((MusicPacket1AVoice4Loop9 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4Loop9 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
  db $90, $8B, $90, $92, $74, $75, $74, $72, $B0
MusicPacket1AVoice4Loop10:
  db $04, $00 ; Voice flags
MusicPacket1AVoice4Loop11:
  db $04, $00 ; Voice flags
  db $6B, $60, $64, $64, $83, $84
  db $0E, $01, ((MusicPacket1AVoice4Loop11 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4Loop11 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
  db $8B, $84, $8E, $84
  db $13, $00, ((MusicPacket1AVoice4Loop12 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4Loop12 - MusicPacket1ASequence + $0D20) & $FF) ; Exit loop 1 and set flags
  db $69, $60, $6D, $60, $A9
  db $0F, $01, ((MusicPacket1AVoice4Loop10 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4Loop10 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 1
MusicPacket1AVoice4Loop12:
  db $80, $6D, $60, $AD
  db $16, ((MusicPacket1AVoice4Loop2 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice4Loop2 - MusicPacket1ASequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F55. Start of the voice command stream.
MusicPacket1AVoice3:
  db $06, $96 ; Gate ratio
  db $07, $0A ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
  db $03 ; Toggle voice flag 3
  db $68, $68, $68, $68
  db $07, $0F ; Voice volume
  db $68, $68, $68, $68
  db $07, $1E ; Voice volume
  db $68, $68, $68, $68
  db $07, $23 ; Voice volume
  db $68, $68, $68, $68
  db $07, $41 ; Voice volume
  db $68, $68, $68, $68
  db $07, $55 ; Voice volume
  db $68, $68, $68, $68, $68, $68, $68
  db $07, $5F ; Voice volume
  db $68, $48, $48, $60, $88
MusicPacket1AVoice3Loop:
  db $04, $08 ; Voice flags
  db $07, $55 ; Voice volume
MusicPacket1AVoice3Loop2:
  db $04, $08 ; Voice flags
  db $88, $88
  db $07, $32 ; Voice volume
  db $48, $48
  db $07, $55 ; Voice volume
  db $68, $68, $68, $88, $88
  db $07, $32 ; Voice volume
  db $48, $48
  db $07, $55 ; Voice volume
  db $68, $88
  db $12, $08, ((MusicPacket1AVoice3Loop3 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice3Loop3 - MusicPacket1ASequence + $0D20) & $FF) ; Exit loop 0 and set flags
  db $88, $88
  db $07, $32 ; Voice volume
  db $48, $48
  db $07, $55 ; Voice volume
  db $68, $68, $68, $88, $88, $88, $68, $68
  db $0E, $07, ((MusicPacket1AVoice3Loop2 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice3Loop2 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1AVoice3Loop3:
  db $88, $88
  db $07, $32 ; Voice volume
  db $48, $48
  db $07, $55 ; Voice volume
  db $68, $68, $68
MusicPacket1AVoice3Loop4:
  db $04, $08 ; Voice flags
  db $48
  db $0E, $07, ((MusicPacket1AVoice3Loop4 - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice3Loop4 - MusicPacket1ASequence + $0D20) & $FF) ; Counted loop 0
  db $88, $68, $68
  db $16, ((MusicPacket1AVoice3Loop - MusicPacket1ASequence + $0D20) >> 8), ((MusicPacket1AVoice3Loop - MusicPacket1ASequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0FD6. This voice begins at an end marker.
MusicPacket1AVoice2:
  db $17

; ARAM $0FD7. This voice begins at an end marker.
MusicPacket1AVoice1:
  db $17

; ARAM $0FD8. This voice begins at an end marker.
MusicPacket1AVoice0:
  db $17, $FF
MusicPacket1ASequenceEnd:
dataStruct MusicPacket1AUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcSequenceUploadPacket1B: SpcUploadBlock, { payload_bytes = MusicPacket1BSequenceEnd - MusicPacket1BSequence, aram_destination = $0D20 }

MusicPacket1BSequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MusicPacket1BVoice7 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice7 - MusicPacket1BSequence + $0D20) & $FF)
  db ((MusicPacket1BVoice6 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice6 - MusicPacket1BSequence + $0D20) & $FF)
  db ((MusicPacket1BVoice5 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice5 - MusicPacket1BSequence + $0D20) & $FF)
  db ((MusicPacket1BVoice4 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice4 - MusicPacket1BSequence + $0D20) & $FF)
  db ((MusicPacket1BVoice3 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice3 - MusicPacket1BSequence + $0D20) & $FF)
  db ((MusicPacket1BVoice2 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice2 - MusicPacket1BSequence + $0D20) & $FF)
  db ((MusicPacket1BVoice1 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice1 - MusicPacket1BSequence + $0D20) & $FF)
  db ((MusicPacket1BVoice0 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice0 - MusicPacket1BSequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MusicPacket1BVoice7:
  db $1C, $01 ; Voice echo
  db $19, $73 ; Song volume
  db $0A, $02 ; Song transpose
  db $05, $03, $00 ; Clock rate (8.8 fixed point)
  db $1B, $01 ; Echo preset
  db $00
  db $1D, $12 ; Key-on gain
  db $06, $C8 ; Gate ratio
  db $07, $23 ; Voice volume
  db $08, $09 ; Instrument preset
  db $09, $03 ; Octave
  db $03 ; Toggle voice flag 3
  db $94, $96, $94, $96, $94, $96
  db $07, $2D ; Voice volume
  db $91, $92, $91, $92, $91, $92
MusicPacket1BVoice7Loop:
  db $04, $48 ; Voice flags
  db $06, $B4 ; Gate ratio
  db $09, $02 ; Octave
  db $07, $50 ; Voice volume
  db $08, $10 ; Instrument preset
  db $02 ; One-shot length mode
  db $D1
  db $02 ; One-shot length mode
  db $D1
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D1
  db $00 ; Toggle alternate length
  db $94, $96, $94
  db $02 ; One-shot length mode
  db $00 ; Toggle alternate length
  db $B2, $91
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CF
  db $02 ; One-shot length mode
  db $CF
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CF, $B2, $B1, $AF
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CD
  db $02 ; One-shot length mode
  db $CD
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CD, $CD, $AF
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CD
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CD
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CC
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CC
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D4
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D4
  db $02 ; One-shot length mode
  db $D2, $B2, $B4, $B6
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D4
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D4
  db $02 ; One-shot length mode
  db $D1, $B1, $AF, $B1
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D2
  db $02 ; One-shot length mode
  db $D2
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D2, $B2, $B1, $AF
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CD
  db $01 ; Toggle gate mode
  db $CD, $8F, $8D
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CC
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CC
  db $02 ; One-shot length mode
  db $D2, $B2, $B1, $AF
  db $02 ; One-shot length mode
  db $CD, $AF, $AD, $AC
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CD
  db $02 ; One-shot length mode
  db $CD
  db $02 ; One-shot length mode
  db $CD
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CD
  db $16, ((MusicPacket1BVoice7Loop - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice7Loop - MusicPacket1BSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0DD5. Start of the voice command stream.
MusicPacket1BVoice6:
  db $1C, $01 ; Voice echo
  db $1D, $10 ; Key-on gain
  db $06, $B4 ; Gate ratio
  db $07, $2D ; Voice volume
  db $08, $09 ; Instrument preset
  db $09, $03 ; Octave
  db $03 ; Toggle voice flag 3
  db $94, $92, $91, $8F, $8D, $8C, $91, $8F, $8D, $8C, $8A, $88
MusicPacket1BVoice6Loop:
  db $04, $48 ; Voice flags
  db $07, $28 ; Voice volume
  db $08, $12 ; Instrument preset
  db $06, $DC ; Gate ratio
  db $1D, $12 ; Key-on gain
  db $02 ; One-shot length mode
  db $CD
  db $02 ; One-shot length mode
  db $CD
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CD
  db $00 ; Toggle alternate length
  db $8C, $8D, $8C
  db $02 ; One-shot length mode
  db $00 ; Toggle alternate length
  db $AA, $8D
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $C8
  db $02 ; One-shot length mode
  db $C8
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $C8, $AA, $A8, $A6
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $C5
  db $02 ; One-shot length mode
  db $C5
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $C5, $AA, $A8, $A6
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $C5
  db $01 ; Toggle gate mode
  db $C5, $86, $85
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $C3
  db $01 ; Toggle gate mode
  db $A3, $A1
  db $03 ; Toggle voice flag 3
  db $B8
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D9
  db $02 ; One-shot length mode
  db $D9
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D9, $B6, $B8, $B9
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D9
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D9
  db $02 ; One-shot length mode
  db $03 ; Toggle voice flag 3
  db $C8, $A8, $A6, $A5
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $C1
  db $02 ; One-shot length mode
  db $C1
  db $01 ; Toggle gate mode
  db $C1, $83, $85, $AA, $A8, $AA
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $C8
  db $01 ; Toggle gate mode
  db $C8, $8A, $88
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $C8
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $C8
  db $02 ; One-shot length mode
  db $CA, $AA, $AC, $AD
  db $02 ; One-shot length mode
  db $D1, $B2, $B1, $AF
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D1
  db $02 ; One-shot length mode
  db $D1
  db $02 ; One-shot length mode
  db $D1
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D1
  db $16, ((MusicPacket1BVoice6Loop - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice6Loop - MusicPacket1BSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E74. Start of the voice command stream.
MusicPacket1BVoice5:
  db $1C, $01 ; Voice echo
  db $18, $9C ; Stereo pan
  db $06, $3C ; Gate ratio
  db $07, $2D ; Voice volume
  db $02 ; One-shot length mode
  db $C0
  db $02 ; One-shot length mode
  db $C0
MusicPacket1BVoice5Loop:
  db $04, $00 ; Voice flags
  db $09, $02 ; Octave
  db $08, $06 ; Instrument preset
  db $1D, $12 ; Key-on gain
MusicPacket1BVoice5Loop2:
  db $04, $00 ; Voice flags
  db $A0
  db $03 ; Toggle voice flag 3
  db $AD, $AD
  db $0E, $03, ((MusicPacket1BVoice5Loop2 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice5Loop2 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1BVoice5Loop3:
  db $04, $00 ; Voice flags
  db $A0
  db $03 ; Toggle voice flag 3
  db $AC, $AC
  db $0E, $03, ((MusicPacket1BVoice5Loop3 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice5Loop3 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1BVoice5Loop4:
  db $04, $00 ; Voice flags
  db $A0
  db $03 ; Toggle voice flag 3
  db $AA, $AA
  db $0E, $03, ((MusicPacket1BVoice5Loop4 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice5Loop4 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1BVoice5Loop5:
  db $04, $00 ; Voice flags
  db $A0
  db $03 ; Toggle voice flag 3
  db $A8, $A8
  db $0E, $03, ((MusicPacket1BVoice5Loop5 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice5Loop5 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1BVoice5Loop6:
  db $04, $00 ; Voice flags
  db $A0, $BE, $BE
  db $0E, $03, ((MusicPacket1BVoice5Loop6 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice5Loop6 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1BVoice5Loop7:
  db $04, $00 ; Voice flags
  db $A0, $BD, $BD
  db $0E, $03, ((MusicPacket1BVoice5Loop7 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice5Loop7 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1BVoice5Loop8:
  db $04, $00 ; Voice flags
  db $A0, $BE, $BE
  db $0E, $03, ((MusicPacket1BVoice5Loop8 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice5Loop8 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1BVoice5Loop9:
  db $04, $00 ; Voice flags
  db $A0
  db $03 ; Toggle voice flag 3
  db $A8, $A8
  db $0E, $03, ((MusicPacket1BVoice5Loop9 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice5Loop9 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
  db $1D, $0F ; Key-on gain
  db $02 ; One-shot length mode
  db $AA, $8A, $AA
  db $02 ; One-shot length mode
  db $CA
  db $02 ; One-shot length mode
  db $A8, $88, $A8
  db $02 ; One-shot length mode
  db $C6
  db $02 ; One-shot length mode
  db $A8, $88, $A8
  db $02 ; One-shot length mode
  db $C8
  db $1D, $12 ; Key-on gain
  db $A0, $AF, $AF, $AF, $AD, $AD
  db $16, ((MusicPacket1BVoice5Loop - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice5Loop - MusicPacket1BSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0EF5. Start of the voice command stream.
MusicPacket1BVoice4:
  db $1C, $01 ; Voice echo
  db $18, $64 ; Stereo pan
  db $06, $3C ; Gate ratio
  db $07, $2D ; Voice volume
  db $02 ; One-shot length mode
  db $C0
  db $02 ; One-shot length mode
  db $C0
MusicPacket1BVoice4Loop:
  db $04, $00 ; Voice flags
  db $09, $02 ; Octave
  db $08, $06 ; Instrument preset
  db $1D, $12 ; Key-on gain
MusicPacket1BVoice4Loop2:
  db $04, $00 ; Voice flags
  db $A0
  db $03 ; Toggle voice flag 3
  db $B1, $B1
  db $0E, $02, ((MusicPacket1BVoice4Loop2 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice4Loop2 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
  db $A0, $B2, $B2
MusicPacket1BVoice4Loop3:
  db $04, $00 ; Voice flags
  db $A0
  db $03 ; Toggle voice flag 3
  db $AF, $AF
  db $0E, $03, ((MusicPacket1BVoice4Loop3 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice4Loop3 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1BVoice4Loop4:
  db $04, $00 ; Voice flags
  db $A0
  db $03 ; Toggle voice flag 3
  db $AD, $AD
  db $0E, $04, ((MusicPacket1BVoice4Loop4 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice4Loop4 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
  db $A0, $AD, $AD, $A0, $AC, $AC, $A0, $AC, $AC
MusicPacket1BVoice4Loop5:
  db $04, $00 ; Voice flags
  db $A0
  db $03 ; Toggle voice flag 3
  db $AA, $AA
  db $0E, $03, ((MusicPacket1BVoice4Loop5 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice4Loop5 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1BVoice4Loop6:
  db $04, $00 ; Voice flags
  db $A0
  db $03 ; Toggle voice flag 3
  db $A8, $A8
  db $0E, $03, ((MusicPacket1BVoice4Loop6 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice4Loop6 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1BVoice4Loop7:
  db $04, $00 ; Voice flags
  db $A0
  db $03 ; Toggle voice flag 3
  db $AA, $AA
  db $0E, $03, ((MusicPacket1BVoice4Loop7 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice4Loop7 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
  db $A0, $AD, $AD, $A0, $AD, $AD, $A0, $AC, $AC, $A0, $AC, $AC
  db $1D, $0E ; Key-on gain
  db $02 ; One-shot length mode
  db $AD, $8D, $AD
  db $02 ; One-shot length mode
  db $CD
  db $02 ; One-shot length mode
  db $B1, $91, $B1
  db $02 ; One-shot length mode
  db $CF
  db $02 ; One-shot length mode
  db $B1, $91, $B1
  db $02 ; One-shot length mode
  db $D1
  db $1D, $12 ; Key-on gain
  db $A0, $B2, $B2, $B2, $B1, $B1
  db $16, ((MusicPacket1BVoice4Loop - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice4Loop - MusicPacket1BSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F7D. Start of the voice command stream.
MusicPacket1BVoice3:
  db $18, $F6 ; Stereo pan
  db $07, $41 ; Voice volume
  db $06, $F0 ; Gate ratio
  db $08, $0B ; Instrument preset
  db $09, $03 ; Octave
  db $02 ; One-shot length mode
  db $D1, $AF, $B1, $B2
MusicPacket1BVoice3Loop:
  db $04, $00 ; Voice flags
  db $08, $0A ; Instrument preset
  db $06, $78 ; Gate ratio
  db $1D, $16 ; Key-on gain
  db $AD, $B4, $B4, $A8, $B4, $B4, $AD, $B4, $B4, $AD, $B6, $B6
  db $AC, $B4, $B4, $A8, $B4, $B4, $AC, $B4, $B4, $AC, $B4, $B4
  db $AA, $B1, $B1, $A5, $B1, $B1, $AA, $B1, $B1, $AA, $B1, $B1
  db $A8, $B1, $B1, $A8, $B1, $B1, $A8, $AF, $AF, $A8, $AF, $AF
MusicPacket1BVoice3Loop2:
  db $04, $00 ; Voice flags
  db $0D, $00 ; Voice effect byte
  db $A6, $AD, $AD, $A1, $AD, $AD, $A6, $AD, $AD, $A6, $AD, $AD
  db $12, $00, ((MusicPacket1BVoice3Loop3 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice3Loop3 - MusicPacket1BSequence + $0D20) & $FF) ; Exit loop 0 and set flags
  db $A5, $AD, $AD, $A1, $AD, $AD, $A5, $AD, $AD, $A5, $AD, $AD
  db $0E, $01, ((MusicPacket1BVoice3Loop2 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice3Loop2 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1BVoice3Loop3:
  db $A8, $AF, $AF, $A3, $AF, $AF, $A8, $AF, $AF, $A8, $AF, $AF
  db $A6, $AD, $AD, $A6, $AD, $AD, $A8, $AF, $AF, $A8, $AF, $AF
MusicPacket1BVoice3Loop4:
  db $04, $00 ; Voice flags
  db $AD, $B4, $B4, $A8, $B4, $B4
  db $1D, $12 ; Key-on gain
  db $0E, $01, ((MusicPacket1BVoice3Loop4 - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice3Loop4 - MusicPacket1BSequence + $0D20) & $FF) ; Counted loop 0
  db $16, ((MusicPacket1BVoice3Loop - MusicPacket1BSequence + $0D20) >> 8), ((MusicPacket1BVoice3Loop - MusicPacket1BSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $1012. This voice begins at an end marker.
MusicPacket1BVoice2:
  db $17

; ARAM $1013. This voice begins at an end marker.
MusicPacket1BVoice1:
  db $17

; ARAM $1014. This voice begins at an end marker.
MusicPacket1BVoice0:
  db $17, $FF
MusicPacket1BSequenceEnd:
dataStruct MusicPacket1BUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcSequenceUploadPacket1C: SpcUploadBlock, { payload_bytes = MusicPacket1CSequenceEnd - MusicPacket1CSequence, aram_destination = $0D20 }

MusicPacket1CSequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MusicPacket1CVoice7 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice7 - MusicPacket1CSequence + $0D20) & $FF)
  db ((MusicPacket1CVoice6 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice6 - MusicPacket1CSequence + $0D20) & $FF)
  db ((MusicPacket1CVoice5 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice5 - MusicPacket1CSequence + $0D20) & $FF)
  db ((MusicPacket1CVoice4 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice4 - MusicPacket1CSequence + $0D20) & $FF)
  db ((MusicPacket1CVoice3 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice3 - MusicPacket1CSequence + $0D20) & $FF)
  db ((MusicPacket1CVoice2 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice2 - MusicPacket1CSequence + $0D20) & $FF)
  db ((MusicPacket1CVoice1 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice1 - MusicPacket1CSequence + $0D20) & $FF)
  db ((MusicPacket1CVoice0 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice0 - MusicPacket1CSequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MusicPacket1CVoice7:
  db $05, $02, $00 ; Clock rate (8.8 fixed point)
  db $19, $76 ; Song volume
  db $0A, $08 ; Song transpose
  db $03 ; Toggle voice flag 3
  db $74, $74
MusicPacket1CVoice7Loop:
  db $04, $08 ; Voice flags
MusicPacket1CVoice7Loop2:
  db $04, $08 ; Voice flags
  db $1B, $00 ; Echo preset
  db $01
  db $1C, $01 ; Voice echo
  db $1D, $19 ; Key-on gain
  db $06, $50 ; Gate ratio
  db $07, $46 ; Voice volume
  db $08, $0C ; Instrument preset
  db $09, $02 ; Octave
  db $94, $94, $91, $94, $96, $94, $B1, $71, $60, $AF, $80, $71
  db $60, $AF, $74, $74, $94, $94, $91, $94, $96, $94, $B1, $AF
  db $91, $8F, $AD
  db $12, $08, ((MusicPacket1CVoice7Loop3 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice7Loop3 - MusicPacket1CSequence + $0D20) & $FF) ; Exit loop 0 and set flags
  db $80, $94
  db $0E, $01, ((MusicPacket1CVoice7Loop2 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice7Loop2 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1CVoice7Loop3:
  db $A0
  db $02 ; One-shot length mode
  db $8D, $6D, $91, $94
  db $09, $03 ; Octave
  db $AD
  db $18, $C4 ; Stereo pan
  db $07, $6E ; Voice volume
  db $08, $02 ; Instrument preset
  db $1D, $15 ; Key-on gain
  db $03 ; Toggle voice flag 3
  db $A1
  db $18, $00 ; Stereo pan
  db $1D, $1C ; Key-on gain
  db $07, $4B ; Voice volume
  db $08, $0C ; Instrument preset
  db $02 ; One-shot length mode
  db $03 ; Toggle voice flag 3
  db $8A, $6A, $8D, $8A, $A8
  db $18, $3C ; Stereo pan
  db $08, $02 ; Instrument preset
  db $1D, $15 ; Key-on gain
  db $07, $6E ; Voice volume
  db $97
  db $18, $00 ; Stereo pan
  db $1D, $1C ; Key-on gain
  db $07, $4B ; Voice volume
  db $08, $0C ; Instrument preset
  db $65, $66, $88, $88, $85, $88, $8A, $88, $A5, $83, $65, $66
  db $85, $83, $A1, $80, $88
  db $16, ((MusicPacket1CVoice7Loop - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice7Loop - MusicPacket1CSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0DBA. Start of the voice command stream.
MusicPacket1CVoice6:
  db $80
MusicPacket1CVoice6Loop:
  db $04, $00 ; Voice flags
MusicPacket1CVoice6Loop2:
  db $04, $00 ; Voice flags
  db $18, $DD ; Stereo pan
  db $06, $96 ; Gate ratio
  db $1C, $01 ; Voice echo
  db $1D, $16 ; Key-on gain
  db $07, $3C ; Voice volume
  db $08, $08 ; Instrument preset
  db $09, $02 ; Octave
  db $99, $9D, $94, $9D, $99, $9D, $94, $9D, $9B, $9E, $94, $9E
  db $9B, $9E, $94, $9E, $99, $9D, $94, $9D, $99, $9D, $94, $9D
  db $94, $9E, $98, $9E, $99
  db $03 ; Toggle voice flag 3
  db $88, $88, $68, $68
  db $0E, $01, ((MusicPacket1CVoice6Loop2 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice6Loop2 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
  db $81, $85
  db $03 ; Toggle voice flag 3
  db $98, $9D, $96, $9D
  db $18, $C4 ; Stereo pan
  db $08, $02 ; Instrument preset
  db $07, $64 ; Voice volume
  db $AD
  db $18, $00 ; Stereo pan
  db $07, $3C ; Voice volume
  db $08, $08 ; Instrument preset
  db $92, $9E, $92, $9E, $91, $9D
  db $07, $64 ; Voice volume
  db $08, $02 ; Instrument preset
  db $18, $3C ; Stereo pan
  db $91
  db $07, $3C ; Voice volume
  db $08, $08 ; Instrument preset
  db $18, $00 ; Stereo pan
  db $9B, $99, $9D, $94, $9D, $99, $9D, $94, $9D, $94, $9E, $98
  db $9E
  db $03 ; Toggle voice flag 3
  db $A8
  db $03 ; Toggle voice flag 3
  db $4D, $51, $54
  db $01 ; Toggle gate mode
  db $99
  db $01 ; Toggle gate mode
  db $59
  db $16, ((MusicPacket1CVoice6Loop - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice6Loop - MusicPacket1CSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E35. Start of the voice command stream.
MusicPacket1CVoice5:
  db $80
MusicPacket1CVoice5Loop:
  db $04, $00 ; Voice flags
  db $18, $2D ; Stereo pan
  db $1D, $16 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $06, $96 ; Gate ratio
  db $07, $2D ; Voice volume
  db $08, $08 ; Instrument preset
  db $09, $03 ; Octave
MusicPacket1CVoice5Loop2:
  db $04, $00 ; Voice flags
  db $7D, $79, $74, $79
  db $0E, $03, ((MusicPacket1CVoice5Loop2 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice5Loop2 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1CVoice5Loop3:
  db $04, $00 ; Voice flags
  db $7E, $7B, $78, $7B
  db $0E, $03, ((MusicPacket1CVoice5Loop3 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice5Loop3 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1CVoice5Loop4:
  db $04, $00 ; Voice flags
  db $7D, $79, $74, $79
  db $0E, $03, ((MusicPacket1CVoice5Loop4 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice5Loop4 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
  db $7E, $7B, $78, $7B, $7E, $7B, $78, $7B, $7D, $79, $74, $79
  db $03 ; Toggle voice flag 3
  db $68, $66, $65, $63
MusicPacket1CVoice5Loop5:
  db $04, $00 ; Voice flags
  db $7D, $79, $74, $79
  db $0E, $03, ((MusicPacket1CVoice5Loop5 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice5Loop5 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1CVoice5Loop6:
  db $04, $00 ; Voice flags
  db $7E, $7B, $78, $7B
  db $0E, $03, ((MusicPacket1CVoice5Loop6 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice5Loop6 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1CVoice5Loop7:
  db $04, $00 ; Voice flags
  db $7D, $79, $74, $79
  db $0E, $03, ((MusicPacket1CVoice5Loop7 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice5Loop7 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
  db $74, $76, $78, $79, $7B, $7D, $7E, $7F
  db $03 ; Toggle voice flag 3
  db $68, $65, $61, $65, $61
  db $03 ; Toggle voice flag 3
  db $74, $71, $74
  db $03 ; Toggle voice flag 3
  db $68, $65, $61, $65, $68, $63
  db $03 ; Toggle voice flag 3
  db $78, $7B, $7E, $79, $76, $79, $7D, $79, $74, $79, $7E, $79
  db $76, $79, $7E, $79, $76, $79
MusicPacket1CVoice5Loop8:
  db $04, $00 ; Voice flags
  db $7D, $79, $74, $79
  db $0E, $05, ((MusicPacket1CVoice5Loop8 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice5Loop8 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
  db $7E, $7B, $78, $7B
  db $03 ; Toggle voice flag 3
  db $68, $66, $65, $63, $61
  db $03 ; Toggle voice flag 3
  db $74, $6D, $6D, $AD
  db $16, ((MusicPacket1CVoice5Loop - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice5Loop - MusicPacket1CSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0EDC. Start of the voice command stream.
MusicPacket1CVoice4:
  db $80
MusicPacket1CVoice4Loop:
  db $04, $00 ; Voice flags
  db $18, $F6 ; Stereo pan
  db $06, $C8 ; Gate ratio
  db $07, $46 ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
MusicPacket1CVoice4Loop2:
  db $04, $00 ; Voice flags
  db $AD, $A8, $AD, $A8, $AF, $A8, $AF, $A8, $AD, $A8, $AD, $A8
  db $A8, $8A, $8C, $8D, $80, $A1
  db $0E, $01, ((MusicPacket1CVoice4Loop2 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice4Loop2 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
  db $AD, $AC, $AA, $A8, $A6, $A6, $A5, $A5, $AD, $A8, $AD, $A8
  db $A8, $8A, $8C, $8D, $80, $A1
  db $16, ((MusicPacket1CVoice4Loop - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice4Loop - MusicPacket1CSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F17. Start of the voice command stream.
MusicPacket1CVoice3:
  db $80
MusicPacket1CVoice3Loop:
  db $04, $00 ; Voice flags
  db $1D, $18 ; Key-on gain
  db $06, $C8 ; Gate ratio
  db $07, $55 ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
MusicPacket1CVoice3Loop2:
  db $04, $00 ; Voice flags
  db $99
  db $03 ; Toggle voice flag 3
  db $88
  db $0E, $0E, ((MusicPacket1CVoice3Loop2 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice3Loop2 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
  db $88, $81
MusicPacket1CVoice3Loop3:
  db $04, $00 ; Voice flags
  db $99
  db $03 ; Toggle voice flag 3
  db $88
  db $0E, $0D, ((MusicPacket1CVoice3Loop3 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice3Loop3 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
  db $A1
  db $03 ; Toggle voice flag 3
  db $AE
MusicPacket1CVoice3Loop4:
  db $04, $00 ; Voice flags
  db $99
  db $03 ; Toggle voice flag 3
  db $88
  db $0E, $0D, ((MusicPacket1CVoice3Loop4 - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice3Loop4 - MusicPacket1CSequence + $0D20) & $FF) ; Counted loop 0
  db $A8
  db $03 ; Toggle voice flag 3
  db $AE
  db $16, ((MusicPacket1CVoice3Loop - MusicPacket1CSequence + $0D20) >> 8), ((MusicPacket1CVoice3Loop - MusicPacket1CSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F4B. This voice begins at an end marker.
MusicPacket1CVoice2:
  db $17

; ARAM $0F4C. This voice begins at an end marker.
MusicPacket1CVoice1:
  db $17

; ARAM $0F4D. This voice begins at an end marker.
MusicPacket1CVoice0:
  db $17
MusicPacket1CSequenceEnd:
dataStruct MusicPacket1CUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcSequenceUploadPacket1D: SpcUploadBlock, { payload_bytes = MusicPacket1DSequenceEnd - MusicPacket1DSequence, aram_destination = $0D20 }

MusicPacket1DSequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MusicPacket1DVoice7 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice7 - MusicPacket1DSequence + $0D20) & $FF)
  db ((MusicPacket1DVoice6 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice6 - MusicPacket1DSequence + $0D20) & $FF)
  db ((MusicPacket1DVoice5 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice5 - MusicPacket1DSequence + $0D20) & $FF)
  db ((MusicPacket1DVoice4 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice4 - MusicPacket1DSequence + $0D20) & $FF)
  db ((MusicPacket1DVoice3 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice3 - MusicPacket1DSequence + $0D20) & $FF)
  db ((MusicPacket1DVoice2 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice2 - MusicPacket1DSequence + $0D20) & $FF)
  db ((MusicPacket1DVoice1 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice1 - MusicPacket1DSequence + $0D20) & $FF)
  db ((MusicPacket1DVoice0 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice0 - MusicPacket1DSequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MusicPacket1DVoice7:
  db $05, $01, $EB ; Clock rate (8.8 fixed point)
MusicPacket1DVoice7Loop:
  db $04, $00 ; Voice flags
  db $0A, $FC ; Song transpose
  db $0C, $05 ; Voice fine pitch
  db $06, $AA ; Gate ratio
  db $1B, $02 ; Echo preset
  db $00
  db $1C, $01 ; Voice echo
  db $08, $0C ; Instrument preset
  db $09, $03 ; Octave
  db $02 ; One-shot length mode
  db $C0
  db $1A, $00, $00 ; Voice effect parameter
  db $1A, $02, $00 ; Voice effect parameter
  db $1D, $17 ; Key-on gain
  db $07, $3C ; Voice volume
  db $02 ; One-shot length mode
  db $03 ; Toggle voice flag 3
  db $94, $72, $71, $70, $71
  db $02 ; One-shot length mode
  db $80, $71, $70, $71
  db $02 ; One-shot length mode
  db $80, $71, $70, $71, $60
  db $07, $2D ; Voice volume
  db $01 ; Toggle gate mode
  db $B1
  db $07, $37 ; Voice volume
  db $01 ; Toggle gate mode
  db $B1, $80, $50
  db $02 ; One-shot length mode
  db $71, $90, $91
  db $07, $2D ; Voice volume
  db $01 ; Toggle gate mode
  db $B1
  db $07, $37 ; Voice volume
  db $01 ; Toggle gate mode
  db $B1, $80, $91, $92, $94, $B4
  db $01 ; Toggle gate mode
  db $D2
  db $01 ; Toggle gate mode
  db $92, $80
  db $06, $D2 ; Gate ratio
  db $00 ; Toggle alternate length
  db $53, $74
  db $00 ; Toggle alternate length
  db $72, $74
  db $02 ; One-shot length mode
  db $80, $94, $92, $80, $6D, $60, $72, $60, $92, $71, $6F, $D1
  db $02 ; One-shot length mode
  db $8D, $71, $CF
  db $00 ; Toggle alternate length
  db $AA, $AC, $AD
  db $00 ; Toggle alternate length
  db $6C, $6A, $A8, $80
  db $00 ; Toggle alternate length
  db $B4, $B4, $B4
  db $00 ; Toggle alternate length
  db $50
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $B1
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $71
  db $00 ; Toggle alternate length
  db $B1, $B2, $B3
  db $00 ; Toggle alternate length
  db $D4
  db $00 ; Toggle alternate length
  db $B1, $B1, $B4, $B4, $B2, $B1, $B5, $B6, $B8
  db $06, $F0 ; Gate ratio
  db $00 ; Toggle alternate length
  db $01 ; Toggle gate mode
  db $D6
  db $1A, $00, $01 ; Voice effect parameter
  db $1A, $02, $14 ; Voice effect parameter
  db $07, $2D ; Voice volume
  db $01 ; Toggle gate mode
  db $D6
  db $1A, $00, $00 ; Voice effect parameter
  db $1A, $02, $00 ; Voice effect parameter
  db $07, $37 ; Voice volume
  db $06, $AA ; Gate ratio
  db $09, $04 ; Octave
  db $02 ; One-shot length mode
  db $AD
  db $02 ; One-shot length mode
  db $AC, $A8
  db $07, $2D ; Voice volume
  db $66, $65, $66, $C9, $80
  db $07, $37 ; Voice volume
  db $02 ; One-shot length mode
  db $03 ; Toggle voice flag 3
  db $98
  db $06, $F0 ; Gate ratio
  db $01 ; Toggle gate mode
  db $D9
  db $07, $32 ; Voice volume
  db $1A, $00, $01 ; Voice effect parameter
  db $1A, $02, $46 ; Voice effect parameter
  db $01 ; Toggle gate mode
  db $D9
  db $07, $0F ; Voice volume
  db $16, ((MusicPacket1DVoice7Loop - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice7Loop - MusicPacket1DSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E00. Start of the voice command stream.
MusicPacket1DVoice6:
  db $04, $00 ; Voice flags
  db $18, $1E ; Stereo pan
  db $06, $BE ; Gate ratio
  db $1D, $18 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $07, $2D ; Voice volume
  db $08, $08 ; Instrument preset
  db $09, $03 ; Octave
  db $99, $9D, $98, $9D, $96, $9D, $98, $9D, $99, $9D, $98, $9D
  db $96, $9D, $94, $9D
  db $07, $23 ; Voice volume
  db $98, $9D
  db $07, $2D ; Voice volume
  db $98, $9D, $96, $9D, $95, $9D
  db $07, $23 ; Voice volume
  db $97, $9D
  db $07, $2D ; Voice volume
  db $97, $9D, $96, $9D, $9A, $9D, $9B, $9E, $9A, $9E, $99, $9E
  db $9A, $9E, $9B, $9E, $9B, $9E, $9A, $9E, $9A, $9E, $99, $9D
  db $98, $9D, $96, $9D, $94, $9D, $93, $99, $93, $99, $8F, $98
  db $90, $9B, $91
  db $03 ; Toggle voice flag 3
  db $6C, $60, $72, $60, $66, $60, $88
  db $03 ; Toggle voice flag 3
  db $74, $99, $5C
  db $02 ; One-shot length mode
  db $7D, $7B, $99, $9D, $98, $9D, $96, $9D, $94, $9D, $97, $9D
  db $97, $9D, $96, $9D, $9A, $9D, $9B, $9E, $9B, $9E, $9A, $9E
  db $9A, $9E, $76, $60, $BB, $96, $76, $60, $BA, $96, $99, $9D
  db $98, $9D, $96, $9D, $98, $9D
  db $18, $D3 ; Stereo pan
  db $A0
  db $07, $2D ; Voice volume
  db $7E, $7D, $7E
  db $01 ; Toggle gate mode
  db $03 ; Toggle voice flag 3
  db $A9
  db $01 ; Toggle gate mode
  db $69, $60
  db $18, $00 ; Stereo pan
  db $02 ; One-shot length mode
  db $85
  db $18, $1E ; Stereo pan
  db $81, $85
  db $03 ; Toggle voice flag 3
  db $98, $9D, $96, $9D, $98, $9D
  db $16, ((MusicPacket1DVoice6 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice6 - MusicPacket1DSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0EB1. Start of the voice command stream.
MusicPacket1DVoice5:
  db $04, $00 ; Voice flags
  db $18, $E2 ; Stereo pan
  db $06, $BE ; Gate ratio
  db $1D, $18 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $07, $28 ; Voice volume
  db $08, $08 ; Instrument preset
  db $09, $03 ; Octave
  db $80
  db $03 ; Toggle voice flag 3
  db $A8, $A8, $A8, $88, $80, $A8, $A8, $A8, $88
  db $07, $1E ; Voice volume
  db $80, $A8
  db $07, $28 ; Voice volume
  db $A8, $A8, $88
  db $07, $1E ; Voice volume
  db $80, $A8
  db $07, $28 ; Voice volume
  db $A8, $A8, $88, $80, $AA, $AA, $AA, $8A, $80, $AA, $AA, $AA
  db $8A, $80, $A8, $A8, $A8, $88, $80, $A5, $A5, $A3, $85, $80
  db $8C, $8A, $88, $8C
  db $02 ; One-shot length mode
  db $A0, $80, $A8, $A8, $A8, $88, $80, $A8, $A8, $A8, $88, $80
  db $AA, $AA, $AA, $8A, $60, $66, $66, $60, $72, $60, $66, $60
  db $72, $72, $60, $66, $60, $72, $60, $66, $80, $A8, $A8, $A8
  db $88, $C0
  db $18, $2D ; Stereo pan
  db $07, $37 ; Voice volume
  db $66, $65, $66, $89
  db $07, $28 ; Voice volume
  db $18, $00 ; Stereo pan
  db $02 ; One-shot length mode
  db $88
  db $18, $E2 ; Stereo pan
  db $80, $A8, $A8, $A8, $88
  db $16, ((MusicPacket1DVoice5 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice5 - MusicPacket1DSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F37. Start of the voice command stream.
MusicPacket1DVoice4:
  db $04, $00 ; Voice flags
  db $18, $F6 ; Stereo pan
  db $06, $D2 ; Gate ratio
  db $07, $3C ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
  db $AD, $AC, $AA, $AC, $AD, $AC, $AA, $A8
  db $07, $32 ; Voice volume
  db $AC
  db $07, $3C ; Voice volume
  db $AC, $AA, $A9
  db $07, $32 ; Voice volume
  db $AB
  db $07, $3C ; Voice volume
  db $AB, $AA, $AE, $AF, $AE, $AD, $AE, $AF, $AF, $AE, $AE, $AD
  db $AC, $AA, $A8, $A7, $A7, $A3, $A4, $85, $78, $60, $7E, $60
  db $72, $60, $94, $68, $8D, $50
  db $02 ; One-shot length mode
  db $71, $6F, $AD, $AC, $AA, $A8, $AB, $AB, $AA, $AE, $AF, $AF
  db $AE, $AE, $6A, $60, $AF, $8A, $6A, $60, $AE, $8A, $AD, $AC
  db $AA, $AC, $A0, $72, $71, $72
  db $01 ; Toggle gate mode
  db $B5
  db $01 ; Toggle gate mode
  db $75, $60
  db $02 ; One-shot length mode
  db $91, $AD, $AC, $AA, $AC
  db $16, ((MusicPacket1DVoice4 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice4 - MusicPacket1DSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0FA4. Start of the voice command stream.
MusicPacket1DVoice3:
  db $04, $00 ; Voice flags
MusicPacket1DVoice3Loop:
  db $04, $00 ; Voice flags
  db $06, $C8 ; Gate ratio
  db $07, $50 ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
  db $99
  db $03 ; Toggle voice flag 3
  db $88
  db $0E, $1F, ((MusicPacket1DVoice3Loop - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice3Loop - MusicPacket1DSequence + $0D20) & $FF) ; Counted loop 0
  db $81, $88, $81, $88, $61, $60, $68, $68, $60, $68, $60, $68
MusicPacket1DVoice3Loop2:
  db $04, $00 ; Voice flags
  db $99
  db $03 ; Toggle voice flag 3
  db $88
  db $0E, $1B, ((MusicPacket1DVoice3Loop2 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice3Loop2 - MusicPacket1DSequence + $0D20) & $FF) ; Counted loop 0
  db $16, ((MusicPacket1DVoice3 - MusicPacket1DSequence + $0D20) >> 8), ((MusicPacket1DVoice3 - MusicPacket1DSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0FD0. This voice begins at an end marker.
MusicPacket1DVoice2:
  db $17

; ARAM $0FD1. This voice begins at an end marker.
MusicPacket1DVoice1:
  db $17

; ARAM $0FD2. This voice begins at an end marker.
MusicPacket1DVoice0:
  db $17, $FF
MusicPacket1DSequenceEnd:
dataStruct MusicPacket1DUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcSequenceUploadPacket1E: SpcUploadBlock, { payload_bytes = MusicPacket1ESequenceEnd - MusicPacket1ESequence, aram_destination = $0D20 }

MusicPacket1ESequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MusicPacket1EVoice7 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice7 - MusicPacket1ESequence + $0D20) & $FF)
  db ((MusicPacket1EVoice6 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice6 - MusicPacket1ESequence + $0D20) & $FF)
  db ((MusicPacket1EVoice5 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice5 - MusicPacket1ESequence + $0D20) & $FF)
  db ((MusicPacket1EVoice4 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice4 - MusicPacket1ESequence + $0D20) & $FF)
  db ((MusicPacket1EVoice3 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice3 - MusicPacket1ESequence + $0D20) & $FF)
  db ((MusicPacket1EVoice2 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice2 - MusicPacket1ESequence + $0D20) & $FF)
  db ((MusicPacket1EVoice1 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice1 - MusicPacket1ESequence + $0D20) & $FF)
  db ((MusicPacket1EVoice0 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice0 - MusicPacket1ESequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MusicPacket1EVoice7:
  db $05, $01, $D8 ; Clock rate (8.8 fixed point)
  db $19, $78 ; Song volume
MusicPacket1EVoice7Loop:
  db $04, $08 ; Voice flags
MusicPacket1EVoice7Loop2:
  db $04, $08 ; Voice flags
MusicPacket1EVoice7Loop3:
  db $04, $08 ; Voice flags
  db $18, $1E ; Stereo pan
  db $1D, $1C ; Key-on gain
  db $1B, $01 ; Echo preset
  db $01
  db $06, $C8 ; Gate ratio
  db $07, $3C ; Voice volume
  db $08, $0C ; Instrument preset
  db $09, $03 ; Octave
  db $6F, $6D, $6C, $68, $6C, $60, $74, $60, $76, $60, $74, $60
  db $73, $71, $6F, $6D
  db $12, $08, ((MusicPacket1EVoice7Loop4 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice7Loop4 - MusicPacket1ESequence + $0D20) & $FF) ; Exit loop 0 and set flags
  db $6F, $6D, $6C, $68, $6C, $60, $6F, $60, $6F, $60, $6A, $60
  db $AA
  db $0E, $01, ((MusicPacket1EVoice7Loop3 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice7Loop3 - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1EVoice7Loop4:
  db $6F, $60, $74, $60, $73, $60, $76, $60
  db $01 ; Toggle gate mode
  db $94
  db $1A, $00, $01 ; Voice effect parameter
  db $1A, $02, $3C ; Voice effect parameter
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $B4
  db $1A, $00, $00 ; Voice effect parameter
  db $1A, $02, $00 ; Voice effect parameter
  db $13, $08, ((MusicPacket1EVoice7Loop5 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice7Loop5 - MusicPacket1ESequence + $0D20) & $FF) ; Exit loop 1 and set flags
  db $71, $60, $6D, $60, $71, $73, $74, $76, $6F, $60, $6C, $60
  db $6F, $71, $73, $74, $6D, $60, $6A, $60, $6F, $71, $6F, $6D
  db $6C, $60, $6D, $60, $AF, $71, $60, $6D, $60, $71, $73, $74
  db $76, $6F, $60, $6C, $60, $6F, $71, $73, $74, $6D, $60, $6A
  db $60, $6F, $71, $73, $74, $76, $60, $74, $60, $B3
  db $0F, $01, ((MusicPacket1EVoice7Loop2 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice7Loop2 - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 1
MusicPacket1EVoice7Loop5:
  db $04, $08 ; Voice flags
  db $74, $60, $74, $60, $74, $76, $74, $73, $94, $71, $60, $91
  db $94, $73, $60, $73, $60, $73, $71, $6F, $6A, $6F, $60, $93
  db $12, $08, ((MusicPacket1EVoice7Loop6 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice7Loop6 - MusicPacket1ESequence + $0D20) & $FF) ; Exit loop 0 and set flags
  db $94, $96
  db $0E, $01, ((MusicPacket1EVoice7Loop5 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice7Loop5 - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1EVoice7Loop6:
  db $09, $04 ; Octave
  db $6D, $6C, $6A, $67
  db $16, ((MusicPacket1EVoice7Loop - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice7Loop - MusicPacket1ESequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0DF8. Start of the voice command stream.
MusicPacket1EVoice6:
  db $04, $08 ; Voice flags
MusicPacket1EVoice6Loop:
  db $04, $08 ; Voice flags
MusicPacket1EVoice6Loop2:
  db $04, $08 ; Voice flags
  db $18, $E2 ; Stereo pan
  db $1C, $00 ; Voice echo
  db $1D, $1C ; Key-on gain
  db $06, $C8 ; Gate ratio
  db $07, $3C ; Voice volume
  db $08, $0C ; Instrument preset
  db $09, $03 ; Octave
  db $6C, $6A, $68, $63, $63, $60, $6F, $60, $73, $60, $71, $60
  db $6F, $6D, $6C, $6A
  db $12, $08, ((MusicPacket1EVoice6Loop3 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice6Loop3 - MusicPacket1ESequence + $0D20) & $FF) ; Exit loop 0 and set flags
  db $6C, $6A, $68, $63, $63, $60, $6C, $60, $6C, $60, $66, $60
  db $A6
  db $0E, $01, ((MusicPacket1EVoice6Loop2 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice6Loop2 - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1EVoice6Loop3:
  db $6C, $60, $6F, $60, $6D, $60, $6D, $60
  db $01 ; Toggle gate mode
  db $8C
  db $1A, $00, $01 ; Voice effect parameter
  db $1A, $02, $3C ; Voice effect parameter
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $AC
  db $1A, $00, $00 ; Voice effect parameter
  db $1A, $02, $00 ; Voice effect parameter
  db $1C, $01 ; Voice echo
  db $07, $23 ; Voice volume
  db $06, $E6 ; Gate ratio
  db $08, $12 ; Instrument preset
  db $1D, $15 ; Key-on gain
  db $13, $08, ((MusicPacket1EVoice6Loop4 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice6Loop4 - MusicPacket1ESequence + $0D20) & $FF) ; Exit loop 1 and set flags
  db $02 ; One-shot length mode
  db $C8, $A3
  db $02 ; One-shot length mode
  db $A1, $63, $61
  db $03 ; Toggle voice flag 3
  db $98, $99, $9A, $9B
  db $02 ; One-shot length mode
  db $BD, $7F
  db $03 ; Toggle voice flag 3
  db $68, $AC, $A8, $8A, $88, $87, $85, $83, $6F, $60, $AF
  db $0F, $01, ((MusicPacket1EVoice6Loop - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice6Loop - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 1
MusicPacket1EVoice6Loop4:
  db $01 ; Toggle gate mode
  db $CD
  db $01 ; Toggle gate mode
  db $8D, $85, $87, $88, $AC, $AA, $A8, $A3
  db $01 ; Toggle gate mode
  db $C1
  db $01 ; Toggle gate mode
  db $81, $85, $87, $88, $AA, $A8, $87
  db $1D, $1D ; Key-on gain
  db $6F, $60, $AF
  db $16, ((MusicPacket1EVoice6 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice6 - MusicPacket1ESequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E95. Start of the voice command stream.
MusicPacket1EVoice5:
  db $04, $00 ; Voice flags
  db $18, $23 ; Stereo pan
  db $0B, $03 ; Voice transpose
  db $06, $50 ; Gate ratio
  db $1D, $15 ; Key-on gain
  db $07, $37 ; Voice volume
  db $08, $03 ; Instrument preset
  db $09, $02 ; Octave
  db $E0, $E0, $E0, $E0
MusicPacket1EVoice5Loop:
  db $04, $08 ; Voice flags
  db $68, $65, $61, $65, $68, $65, $61, $65, $68, $63
  db $03 ; Toggle voice flag 3
  db $78, $7B
  db $03 ; Toggle voice flag 3
  db $68, $63
  db $03 ; Toggle voice flag 3
  db $78, $7B
  db $12, $00, ((MusicPacket1EVoice5Loop2 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice5Loop2 - MusicPacket1ESequence + $0D20) & $FF) ; Exit loop 0 and set flags
  db $7F, $7B, $79, $7B, $7F, $7B, $79, $7B, $7B, $74, $76, $79
  db $78, $79, $7B
  db $03 ; Toggle voice flag 3
  db $68
  db $0E, $01, ((MusicPacket1EVoice5Loop - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice5Loop - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1EVoice5Loop2:
  db $7B, $7D, $7F
  db $03 ; Toggle voice flag 3
  db $68, $6A, $6C, $6D, $6F, $6F, $73, $73, $73, $B3, $E0, $E0
  db $E0, $E0
MusicPacket1EVoice5Loop3:
  db $04, $00 ; Voice flags
  db $79, $79, $7D
  db $03 ; Toggle voice flag 3
  db $68
  db $0E, $03, ((MusicPacket1EVoice5Loop3 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice5Loop3 - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1EVoice5Loop4:
  db $04, $00 ; Voice flags
  db $7B, $7B, $7F
  db $03 ; Toggle voice flag 3
  db $6A
  db $0E, $02, ((MusicPacket1EVoice5Loop4 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice5Loop4 - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 0
  db $6D, $6C, $6A, $67
MusicPacket1EVoice5Loop5:
  db $04, $00 ; Voice flags
  db $79, $79, $7D
  db $03 ; Toggle voice flag 3
  db $68
  db $0E, $03, ((MusicPacket1EVoice5Loop5 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice5Loop5 - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 0
  db $63, $65, $67, $68, $6A, $6C, $6D, $6F, $6F, $73, $73, $73
  db $B3
  db $16, ((MusicPacket1EVoice5 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice5 - MusicPacket1ESequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F1F. Start of the voice command stream.
MusicPacket1EVoice4:
  db $04, $00 ; Voice flags
  db $06, $D2 ; Gate ratio
  db $07, $4B ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
MusicPacket1EVoice4Loop:
  db $04, $00 ; Voice flags
MusicPacket1EVoice4Loop2:
  db $04, $00 ; Voice flags
MusicPacket1EVoice4Loop3:
  db $04, $00 ; Voice flags
  db $88, $8F
  db $0E, $05, ((MusicPacket1EVoice4Loop3 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice4Loop3 - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 0
  db $13, $00, ((MusicPacket1EVoice4Loop4 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice4Loop4 - MusicPacket1ESequence + $0D20) & $FF) ; Exit loop 1 and set flags
  db $88, $86, $A6
  db $0F, $01, ((MusicPacket1EVoice4Loop2 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice4Loop2 - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 1
MusicPacket1EVoice4Loop4:
  db $8C, $88, $A8
  db $14, $00, ((MusicPacket1EVoice4Loop7 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice4Loop7 - MusicPacket1ESequence + $0D20) & $FF) ; Exit loop 2 and set flags
MusicPacket1EVoice4Loop5:
  db $04, $00 ; Voice flags
  db $8D, $8D, $60
  db $02 ; One-shot length mode
  db $94, $8C, $8C, $60
  db $02 ; One-shot length mode
  db $94, $8A, $8A, $60
  db $02 ; One-shot length mode
  db $93
  db $12, $00, ((MusicPacket1EVoice4Loop6 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice4Loop6 - MusicPacket1ESequence + $0D20) & $FF) ; Exit loop 0 and set flags
  db $88, $8A, $8B, $8C
  db $0E, $01, ((MusicPacket1EVoice4Loop5 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice4Loop5 - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1EVoice4Loop6:
  db $8F, $8D, $8C, $8A
  db $10, $01, ((MusicPacket1EVoice4Loop - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice4Loop - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 2
MusicPacket1EVoice4Loop7:
  db $8D, $8D, $60
  db $02 ; One-shot length mode
  db $8D, $8D, $8D, $60
  db $02 ; One-shot length mode
  db $8D, $8F, $8F, $60
  db $02 ; One-shot length mode
  db $8F, $8F, $8F, $60
  db $02 ; One-shot length mode
  db $8F, $91, $91, $60
  db $02 ; One-shot length mode
  db $91, $91, $91, $60
  db $02 ; One-shot length mode
  db $91, $8F, $8F, $60
  db $02 ; One-shot length mode
  db $8F, $8F, $8F, $6F, $6F, $8F
  db $16, ((MusicPacket1EVoice4 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice4 - MusicPacket1ESequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F98. Start of the voice command stream.
MusicPacket1EVoice3:
  db $04, $00 ; Voice flags
  db $0B, $04 ; Voice transpose
  db $06, $C8 ; Gate ratio
  db $07, $5F ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
  db $1C, $01 ; Voice echo
MusicPacket1EVoice3Loop:
  db $04, $00 ; Voice flags
  db $94, $9B
  db $0E, $06, ((MusicPacket1EVoice3Loop - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice3Loop - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 0
  db $5B, $5B, $7B, $7B, $7B
MusicPacket1EVoice3Loop2:
  db $04, $00 ; Voice flags
  db $94, $9B
  db $0E, $06, ((MusicPacket1EVoice3Loop2 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice3Loop2 - MusicPacket1ESequence + $0D20) & $FF) ; Counted loop 0
  db $7B, $7B, $7B, $5B, $5B
  db $16, ((MusicPacket1EVoice3 - MusicPacket1ESequence + $0D20) >> 8), ((MusicPacket1EVoice3 - MusicPacket1ESequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0FC4. This voice begins at an end marker.
MusicPacket1EVoice2:
  db $17

; ARAM $0FC5. This voice begins at an end marker.
MusicPacket1EVoice1:
  db $17

; ARAM $0FC6. This voice begins at an end marker.
MusicPacket1EVoice0:
  db $17, $FF
MusicPacket1ESequenceEnd:
dataStruct MusicPacket1EUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcSequenceUploadPacket1F: SpcUploadBlock, { payload_bytes = MusicPacket1FSequenceEnd - MusicPacket1FSequence, aram_destination = $0D20 }

MusicPacket1FSequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MusicPacket1FVoice7 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice7 - MusicPacket1FSequence + $0D20) & $FF)
  db ((MusicPacket1FVoice6 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice6 - MusicPacket1FSequence + $0D20) & $FF)
  db ((MusicPacket1FVoice5 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice5 - MusicPacket1FSequence + $0D20) & $FF)
  db ((MusicPacket1FVoice4 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4 - MusicPacket1FSequence + $0D20) & $FF)
  db ((MusicPacket1FVoice3 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice3 - MusicPacket1FSequence + $0D20) & $FF)
  db ((MusicPacket1FVoice2 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice2 - MusicPacket1FSequence + $0D20) & $FF)
  db ((MusicPacket1FVoice1 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice1 - MusicPacket1FSequence + $0D20) & $FF)
  db ((MusicPacket1FVoice0 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice0 - MusicPacket1FSequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MusicPacket1FVoice7:
  db $05, $02, $2E ; Clock rate (8.8 fixed point)
  db $19, $68 ; Song volume
  db $1B, $02 ; Echo preset
  db $00
  db $0A, $04 ; Song transpose
  db $E0
MusicPacket1FVoice7Loop:
  db $04, $08 ; Voice flags
MusicPacket1FVoice7Loop2:
  db $04, $08 ; Voice flags
  db $1C, $01 ; Voice echo
  db $1D, $1A ; Key-on gain
  db $06, $E1 ; Gate ratio
  db $07, $3C ; Voice volume
  db $08, $0F ; Instrument preset
  db $09, $03 ; Octave
  db $02 ; One-shot length mode
  db $AB
  db $01 ; Toggle gate mode
  db $CA, $8A
  db $1A, $00, $01 ; Voice effect parameter
  db $1A, $02, $28 ; Voice effect parameter
  db $01 ; Toggle gate mode
  db $EA
  db $1A, $00, $00 ; Voice effect parameter
  db $1A, $02, $00 ; Voice effect parameter
  db $02 ; One-shot length mode
  db $AB
  db $02 ; One-shot length mode
  db $AA
  db $12, $08, ((MusicPacket1FVoice7Loop3 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice7Loop3 - MusicPacket1FSequence + $0D20) & $FF) ; Exit loop 0 and set flags
  db $88
  db $01 ; Toggle gate mode
  db $86
  db $01 ; Toggle gate mode
  db $E6
  db $0E, $01, ((MusicPacket1FVoice7Loop2 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice7Loop2 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1FVoice7Loop3:
  db $01 ; Toggle gate mode
  db $AD
  db $01 ; Toggle gate mode
  db $ED
  db $1D, $1B ; Key-on gain
  db $CA, $C8, $C6, $C5, $C3, $C1
  db $03 ; Toggle voice flag 3
  db $D7, $94, $94, $80, $96, $A0
  db $03 ; Toggle voice flag 3
  db $AA, $A8, $8D
  db $01 ; Toggle gate mode
  db $8A
  db $01 ; Toggle gate mode
  db $CA, $C6, $C8, $AA, $AB, $AD, $AF, $AE, $B6, $80
  db $18, $0F ; Stereo pan
  db $08, $09 ; Instrument preset
  db $86, $8A, $8F, $80, $86, $8A, $8F, $8C, $8A, $6C, $6B, $AA
  db $08, $0F ; Instrument preset
  db $88, $80, $8A
  db $08, $09 ; Instrument preset
  db $80, $8A, $8D, $96, $8A, $8D, $96, $96, $60, $76, $96
  db $09, $04 ; Octave
  db $8F, $8F
  db $18, $F1 ; Stereo pan
  db $08, $0F ; Instrument preset
  db $00 ; Toggle alternate length
  db $03 ; Toggle voice flag 3
  db $B4, $B6, $B7
  db $00 ; Toggle alternate length
  db $99
  db $07, $37 ; Voice volume
  db $18, $0F ; Stereo pan
  db $80, $B6, $A0, $B6, $A0, $B6, $A0, $B6, $CB, $CD, $CE, $D0
  db $01 ; Toggle gate mode
  db $F2
  db $07, $2D ; Voice volume
  db $B2
  db $07, $23 ; Voice volume
  db $B2
  db $07, $19 ; Voice volume
  db $B2
  db $07, $0F ; Voice volume
  db $01 ; Toggle gate mode
  db $B2
  db $16, ((MusicPacket1FVoice7Loop - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice7Loop - MusicPacket1FSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0DE7. Start of the voice command stream.
MusicPacket1FVoice6:
  db $E0
MusicPacket1FVoice6Loop:
  db $04, $00 ; Voice flags
MusicPacket1FVoice6Loop2:
  db $04, $00 ; Voice flags
  db $1D, $1A ; Key-on gain
  db $06, $DC ; Gate ratio
  db $07, $32 ; Voice volume
  db $08, $0F ; Instrument preset
  db $09, $03 ; Octave
  db $02 ; One-shot length mode
  db $BE
  db $01 ; Toggle gate mode
  db $DE, $9E
  db $1A, $00, $01 ; Voice effect parameter
  db $1A, $02, $28 ; Voice effect parameter
  db $01 ; Toggle gate mode
  db $FE
  db $1A, $00, $00 ; Voice effect parameter
  db $1A, $02, $00 ; Voice effect parameter
  db $02 ; One-shot length mode
  db $BE
  db $02 ; One-shot length mode
  db $BE
  db $12, $00, ((MusicPacket1FVoice6Loop3 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice6Loop3 - MusicPacket1FSequence + $0D20) & $FF) ; Exit loop 0 and set flags
  db $97
  db $01 ; Toggle gate mode
  db $96
  db $01 ; Toggle gate mode
  db $F6
  db $0E, $01, ((MusicPacket1FVoice6Loop2 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice6Loop2 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1FVoice6Loop3:
  db $01 ; Toggle gate mode
  db $03 ; Toggle voice flag 3
  db $AA
  db $01 ; Toggle gate mode
  db $EA
  db $1C, $01 ; Voice echo
  db $1D, $13 ; Key-on gain
  db $08, $12 ; Instrument preset
  db $03 ; Toggle voice flag 3
  db $D6, $D9, $DE
  db $03 ; Toggle voice flag 3
  db $C8, $8A, $80, $AA, $A8, $A6, $A8, $A6, $A4, $A2, $C1, $A8
  db $85
  db $01 ; Toggle gate mode
  db $86
  db $01 ; Toggle gate mode
  db $C6
  db $03 ; Toggle voice flag 3
  db $B6, $B9, $9B, $80, $B6, $B4, $B2, $B4, $B9, $BE, $BD
  db $01 ; Toggle gate mode
  db $DE
  db $01 ; Toggle gate mode
  db $9E, $80, $9E
  db $01 ; Toggle gate mode
  db $03 ; Toggle voice flag 3
  db $88
  db $01 ; Toggle gate mode
  db $E8
  db $02 ; One-shot length mode
  db $AA, $80, $8A, $8B, $8D
  db $01 ; Toggle gate mode
  db $8F
  db $01 ; Toggle gate mode
  db $EF
  db $07, $3C ; Voice volume
  db $A0, $AD, $B2, $B1, $B2, $AD, $AB, $AA, $CA, $C8, $C6, $C8
  db $01 ; Toggle gate mode
  db $EA
  db $07, $2D ; Voice volume
  db $AA
  db $07, $23 ; Voice volume
  db $AA
  db $07, $19 ; Voice volume
  db $AA
  db $07, $0F ; Voice volume
  db $01 ; Toggle gate mode
  db $AA
  db $16, ((MusicPacket1FVoice6Loop - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice6Loop - MusicPacket1FSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E7D. Start of the voice command stream.
MusicPacket1FVoice5:
  db $1C, $01 ; Voice echo
  db $06, $64 ; Gate ratio
  db $1D, $12 ; Key-on gain
  db $07, $28 ; Voice volume
  db $08, $0E ; Instrument preset
  db $09, $04 ; Octave
  db $18, $1E ; Stereo pan
  db $03 ; Toggle voice flag 3
  db $6A, $68, $66, $61
  db $18, $0A ; Stereo pan
  db $68, $66, $61
  db $03 ; Toggle voice flag 3
  db $76
  db $18, $F6 ; Stereo pan
  db $7E, $79, $76, $74
  db $18, $E2 ; Stereo pan
  db $76, $74, $72, $6D
MusicPacket1FVoice5Loop:
  db $04, $00 ; Voice flags
  db $08, $0E ; Instrument preset
MusicPacket1FVoice5Loop2:
  db $04, $00 ; Voice flags
  db $18, $F1 ; Stereo pan
  db $9E, $99
  db $18, $0F ; Stereo pan
  db $9E, $94
  db $18, $F1 ; Stereo pan
  db $99, $9E
  db $18, $0F ; Stereo pan
  db $03 ; Toggle voice flag 3
  db $88, $8D
  db $18, $F1 ; Stereo pan
  db $86, $88
  db $18, $0F ; Stereo pan
  db $8D, $86
  db $18, $F1 ; Stereo pan
  db $8B, $81
  db $18, $0F ; Stereo pan
  db $88, $8A
  db $0E, $03, ((MusicPacket1FVoice5Loop2 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice5Loop2 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
  db $E0, $A0
  db $18, $00 ; Stereo pan
  db $6A
  db $02 ; One-shot length mode
  db $8A, $6D
  db $02 ; One-shot length mode
  db $8D, $74, $74, $72
  db $01 ; Toggle gate mode
  db $72
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $D2, $6D
  db $02 ; One-shot length mode
  db $8D, $C0, $80
  db $18, $F1 ; Stereo pan
  db $08, $0F ; Instrument preset
  db $1D, $19 ; Key-on gain
  db $03 ; Toggle voice flag 3
  db $90, $80, $92
  db $1D, $11 ; Key-on gain
  db $08, $0E ; Instrument preset
  db $E0
  db $18, $00 ; Stereo pan
  db $A0, $76
  db $02 ; One-shot length mode
  db $96, $79
  db $02 ; One-shot length mode
  db $99
  db $03 ; Toggle voice flag 3
  db $68, $68, $6A
  db $01 ; Toggle gate mode
  db $6A
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $CA, $6D
  db $02 ; One-shot length mode
  db $8D, $E0, $80
  db $18, $F1 ; Stereo pan
  db $08, $09 ; Instrument preset
  db $03 ; Toggle voice flag 3
  db $8A, $8F, $92, $80, $8A, $8F, $92, $91, $8F, $71, $70, $AF
  db $1D, $19 ; Key-on gain
  db $18, $0F ; Stereo pan
  db $08, $0F ; Instrument preset
  db $91, $80, $92
  db $1D, $11 ; Key-on gain
  db $18, $F1 ; Stereo pan
  db $08, $09 ; Instrument preset
  db $80, $8D, $92, $99, $8D, $92, $99, $9B, $60, $7B, $9B, $9E
  db $9E
  db $06, $E1 ; Gate ratio
  db $08, $0F ; Instrument preset
  db $1D, $19 ; Key-on gain
  db $00 ; Toggle alternate length
  db $B1, $B2, $B4
  db $00 ; Toggle alternate length
  db $96, $80, $B2, $A0, $B1, $A0, $AF, $A0, $AA
  db $06, $64 ; Gate ratio
  db $1D, $11 ; Key-on gain
  db $08, $0E ; Instrument preset
  db $92, $97
  db $18, $0F ; Stereo pan
  db $9B, $9E
  db $18, $F1 ; Stereo pan
  db $9D, $99
  db $18, $0F ; Stereo pan
  db $03 ; Toggle voice flag 3
  db $8D, $8B
  db $18, $F1 ; Stereo pan
  db $89, $82
  db $18, $0F ; Stereo pan
  db $86, $89
  db $18, $F1 ; Stereo pan
  db $8B, $84
  db $18, $0F ; Stereo pan
  db $88, $8B
  db $18, $F1 ; Stereo pan
  db $66, $72, $92
  db $18, $0F ; Stereo pan
  db $8D, $92
  db $18, $F1 ; Stereo pan
  db $8B, $92
  db $18, $0F ; Stereo pan
  db $8A, $92
  db $18, $F1 ; Stereo pan
  db $88, $8D
  db $18, $0F ; Stereo pan
  db $86, $8D
  db $18, $F1 ; Stereo pan
  db $88, $8A
  db $18, $0F ; Stereo pan
  db $88, $86
  db $16, ((MusicPacket1FVoice5Loop - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice5Loop - MusicPacket1FSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F96. Start of the voice command stream.
MusicPacket1FVoice4:
  db $06, $C8 ; Gate ratio
  db $07, $5A ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
  db $02 ; One-shot length mode
  db $C0, $6D, $6D, $80
MusicPacket1FVoice4Loop:
  db $04, $00 ; Voice flags
MusicPacket1FVoice4Loop2:
  db $04, $00 ; Voice flags
  db $92
  db $0E, $0F, ((MusicPacket1FVoice4Loop2 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop2 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1FVoice4Loop3:
  db $04, $00 ; Voice flags
  db $8F
  db $0E, $0F, ((MusicPacket1FVoice4Loop3 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop3 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1FVoice4Loop4:
  db $04, $00 ; Voice flags
  db $8B
  db $0E, $0F, ((MusicPacket1FVoice4Loop4 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop4 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1FVoice4Loop5:
  db $04, $00 ; Voice flags
  db $8E
  db $0E, $0C, ((MusicPacket1FVoice4Loop5 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop5 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
  db $80, $B0
MusicPacket1FVoice4Loop6:
  db $04, $00 ; Voice flags
  db $92, $92, $92, $92, $91, $91, $91, $91, $8F, $8F, $8F, $8F
  db $8D, $8D, $8D, $8D
  db $13, $00, ((MusicPacket1FVoice4Loop9 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop9 - MusicPacket1FSequence + $0D20) & $FF) ; Exit loop 1 and set flags
MusicPacket1FVoice4Loop7:
  db $04, $00 ; Voice flags
  db $8B
  db $0E, $07, ((MusicPacket1FVoice4Loop7 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop7 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1FVoice4Loop8:
  db $04, $00 ; Voice flags
  db $90
  db $0E, $07, ((MusicPacket1FVoice4Loop8 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop8 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
  db $0F, $01, ((MusicPacket1FVoice4Loop6 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop6 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 1
MusicPacket1FVoice4Loop9:
  db $04, $00 ; Voice flags
  db $8C
  db $0E, $07, ((MusicPacket1FVoice4Loop9 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop9 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
  db $8B, $8B, $8B, $8B, $8A, $8A, $8D, $AF, $8F, $8D, $8D, $8C
  db $8C, $8A, $A8, $88, $8A, $8A, $8C, $8C, $88
  db $01 ; Toggle gate mode
  db $8D
MusicPacket1FVoice4Loop10:
  db $04, $00 ; Voice flags
  db $8D
  db $0E, $06, ((MusicPacket1FVoice4Loop10 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop10 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
  db $01 ; Toggle gate mode
  db $8C
MusicPacket1FVoice4Loop11:
  db $04, $00 ; Voice flags
  db $8C
  db $0E, $07, ((MusicPacket1FVoice4Loop11 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop11 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
  db $8D, $8D, $8D, $8D, $8E, $8E, $8E, $8E, $8F, $8F, $8F, $8F
  db $8D, $8D, $8D, $8D, $8B, $8B, $8B, $8B, $8D, $8D, $8D, $8D
  db $8E, $8E, $8E, $8E, $90, $90, $90, $90
MusicPacket1FVoice4Loop12:
  db $04, $00 ; Voice flags
  db $92
  db $0E, $0F, ((MusicPacket1FVoice4Loop12 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop12 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
  db $16, ((MusicPacket1FVoice4Loop - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice4Loop - MusicPacket1FSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $1044. Start of the voice command stream.
MusicPacket1FVoice3:
  db $1D, $16 ; Key-on gain
  db $06, $C8 ; Gate ratio
  db $07, $78 ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
  db $B2, $B2
  db $18, $3C ; Stereo pan
  db $72, $79, $92
  db $18, $00 ; Stereo pan
  db $00 ; Toggle alternate length
  db $59, $79
  db $00 ; Toggle alternate length
  db $60
  db $18, $C4 ; Stereo pan
  db $79, $79
MusicPacket1FVoice3Loop:
  db $04, $00 ; Voice flags
  db $18, $00 ; Stereo pan
  db $07, $6E ; Voice volume
MusicPacket1FVoice3Loop2:
  db $04, $00 ; Voice flags
MusicPacket1FVoice3Loop3:
  db $04, $00 ; Voice flags
MusicPacket1FVoice3Loop4:
  db $04, $00 ; Voice flags
  db $B2, $B9, $80, $92, $B9
  db $0E, $02, ((MusicPacket1FVoice3Loop4 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice3Loop4 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
  db $13, $00, ((MusicPacket1FVoice3Loop5 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice3Loop5 - MusicPacket1FSequence + $0D20) & $FF) ; Exit loop 1 and set flags
  db $B2, $B9, $80, $92, $79, $79, $99
  db $0F, $01, ((MusicPacket1FVoice3Loop3 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice3Loop3 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 1
MusicPacket1FVoice3Loop5:
  db $B2, $B9, $79, $79, $99, $79, $79, $79, $79
  db $10, $01, ((MusicPacket1FVoice3Loop2 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice3Loop2 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 2
  db $B2, $80, $92, $B9, $A0, $B2, $B2, $B9, $A0, $B2, $80, $92
  db $B9, $A0, $B2, $B2, $79, $99, $99, $79, $79, $79, $B2, $B9
  db $80, $92, $B9
MusicPacket1FVoice3Loop6:
  db $04, $00 ; Voice flags
  db $B2, $B9, $80, $92, $99, $79, $79
  db $0E, $01, ((MusicPacket1FVoice3Loop6 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice3Loop6 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
  db $B2, $B9, $72
MusicPacket1FVoice3Loop7:
  db $04, $00 ; Voice flags
  db $79
  db $0E, $06, ((MusicPacket1FVoice3Loop7 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice3Loop7 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
MusicPacket1FVoice3Loop8:
  db $04, $00 ; Voice flags
  db $B2
  db $0E, $05, ((MusicPacket1FVoice3Loop8 - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice3Loop8 - MusicPacket1FSequence + $0D20) & $FF) ; Counted loop 0
  db $72, $99, $79, $79, $79, $79, $79
  db $16, ((MusicPacket1FVoice3Loop - MusicPacket1FSequence + $0D20) >> 8), ((MusicPacket1FVoice3Loop - MusicPacket1FSequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $10D5. This voice begins at an end marker.
MusicPacket1FVoice2:
  db $17

; ARAM $10D6. This voice begins at an end marker.
MusicPacket1FVoice1:
  db $17

; ARAM $10D7. This voice begins at an end marker.
MusicPacket1FVoice0:
  db $17
MusicPacket1FSequenceEnd:
dataStruct MusicPacket1FUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcSequenceUploadPacket20: SpcUploadBlock, { payload_bytes = MusicPacket20SequenceEnd - MusicPacket20Sequence, aram_destination = $0D20 }

MusicPacket20Sequence:
; Eight big-endian sequence addresses in DSP voice order 7 through 0.
  db ((MusicPacket20Voice7 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice7 - MusicPacket20Sequence + $0D20) & $FF)
  db ((MusicPacket20Voice6 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice6 - MusicPacket20Sequence + $0D20) & $FF)
  db ((MusicPacket20Voice5 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice5 - MusicPacket20Sequence + $0D20) & $FF)
  db ((MusicPacket20Voice4 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4 - MusicPacket20Sequence + $0D20) & $FF)
  db ((MusicPacket20Voice3 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice3 - MusicPacket20Sequence + $0D20) & $FF)
  db ((MusicPacket20Voice2 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice2 - MusicPacket20Sequence + $0D20) & $FF)
  db ((MusicPacket20Voice1 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice1 - MusicPacket20Sequence + $0D20) & $FF)
  db ((MusicPacket20Voice0 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice0 - MusicPacket20Sequence + $0D20) & $FF)

; ARAM $0D30. Start of the voice command stream.
MusicPacket20Voice7:
  db $05, $02, $00 ; Clock rate (8.8 fixed point)
  db $19, $73 ; Song volume
  db $0A, $02 ; Song transpose
  db $1B, $01 ; Echo preset
  db $01
  db $1C, $01 ; Voice echo
  db $1D, $13 ; Key-on gain
  db $06, $DC ; Gate ratio
  db $07, $48 ; Voice volume
  db $08, $13 ; Instrument preset
  db $09, $03 ; Octave
  db $B9
MusicPacket20Voice7Loop:
  db $04, $08 ; Voice flags
  db $02 ; One-shot length mode
  db $A8
  db $01 ; Toggle gate mode
  db $CA
  db $01 ; Toggle gate mode
  db $8A, $80, $81, $88, $8A, $8B, $8A, $88, $8A
  db $02 ; One-shot length mode
  db $A8
  db $02 ; One-shot length mode
  db $A6, $85, $86, $A0, $A6, $A5, $A6
  db $02 ; One-shot length mode
  db $AD
  db $02 ; One-shot length mode
  db $AB, $8D
  db $01 ; Toggle gate mode
  db $8B
  db $02 ; One-shot length mode
  db $AB
  db $1A, $00, $01 ; Voice effect parameter
  db $1A, $02, $64 ; Voice effect parameter
  db $01 ; Toggle gate mode
  db $CB, $80
  db $1A, $00, $00 ; Voice effect parameter
  db $1A, $02, $00 ; Voice effect parameter
  db $02 ; One-shot length mode
  db $AD
  db $02 ; One-shot length mode
  db $AB, $8D, $8E, $80, $AE, $AD
  db $02 ; One-shot length mode
  db $AB, $A0, $AA, $A9, $8A
  db $01 ; Toggle gate mode
  db $91
  db $01 ; Toggle gate mode
  db $91, $91, $AE, $AF, $B1
  db $02 ; One-shot length mode
  db $B4
  db $02 ; One-shot length mode
  db $B2, $94
  db $01 ; Toggle gate mode
  db $96, $96
  db $07, $32 ; Voice volume
  db $1A, $00, $01 ; Voice effect parameter
  db $1A, $02, $50 ; Voice effect parameter
  db $01 ; Toggle gate mode
  db $D6, $80
  db $1A, $00, $00 ; Voice effect parameter
  db $1A, $02, $00 ; Voice effect parameter
  db $07, $4B ; Voice volume
  db $AF
  db $02 ; One-shot length mode
  db $B6
  db $02 ; One-shot length mode
  db $B4, $96
  db $01 ; Toggle gate mode
  db $94, $94
  db $07, $37 ; Voice volume
  db $1A, $00, $01 ; Voice effect parameter
  db $1A, $02, $50 ; Voice effect parameter
  db $01 ; Toggle gate mode
  db $D4, $80
  db $1A, $00, $00 ; Voice effect parameter
  db $1A, $02, $00 ; Voice effect parameter
  db $07, $4B ; Voice volume
  db $AF
  db $02 ; One-shot length mode
  db $B2, $91, $D1
  db $00 ; Toggle alternate length
  db $B2, $B1, $AF, $AD, $AB, $AA
  db $16, ((MusicPacket20Voice7Loop - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice7Loop - MusicPacket20Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0DD7. Start of the voice command stream.
MusicPacket20Voice6:
  db $1C, $01 ; Voice echo
  db $1D, $11 ; Key-on gain
  db $06, $46 ; Gate ratio
  db $07, $1E ; Voice volume
  db $08, $09 ; Instrument preset
  db $09, $03 ; Octave
  db $A0
MusicPacket20Voice6Loop:
  db $04, $00 ; Voice flags
  db $C0, $80
  db $18, $EC ; Stereo pan
  db $03 ; Toggle voice flag 3
  db $8D, $92, $94, $96
  db $18, $14 ; Stereo pan
  db $8D, $92, $94, $D6, $E0, $E0, $C0, $80
  db $18, $EC ; Stereo pan
  db $8F, $94, $96, $97
  db $18, $14 ; Stereo pan
  db $8F, $94, $96, $D7
  db $18, $00 ; Stereo pan
  db $A0, $B6, $B4, $96, $97, $80, $97, $80, $B6
  db $02 ; One-shot length mode
  db $B4, $E0, $A0, $B1, $B2, $B4, $E0
  db $18, $EC ; Stereo pan
  db $80, $8F, $92, $94, $96
  db $18, $14 ; Stereo pan
  db $8F, $92, $94, $D6, $C0, $80
  db $18, $EC ; Stereo pan
  db $8F, $92, $94, $96
  db $18, $14 ; Stereo pan
  db $8F, $92, $94, $F6, $E0
  db $16, ((MusicPacket20Voice6Loop - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice6Loop - MusicPacket20Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E38. Start of the voice command stream.
MusicPacket20Voice5:
  db $1C, $01 ; Voice echo
  db $1D, $15 ; Key-on gain
  db $06, $DC ; Gate ratio
  db $07, $32 ; Voice volume
  db $08, $12 ; Instrument preset
  db $09, $03 ; Octave
  db $BD
MusicPacket20Voice5Loop:
  db $04, $00 ; Voice flags
  db $02 ; One-shot length mode
  db $BD
  db $01 ; Toggle gate mode
  db $DE, $9E
  db $01 ; Toggle gate mode
  db $BE
  db $03 ; Toggle voice flag 3
  db $C8, $A5
  db $02 ; One-shot length mode
  db $A5
  db $02 ; One-shot length mode
  db $A3, $82
  db $01 ; Toggle gate mode
  db $83
  db $01 ; Toggle gate mode
  db $E3
  db $02 ; One-shot length mode
  db $AA
  db $02 ; One-shot length mode
  db $A8, $8A
  db $01 ; Toggle gate mode
  db $88
  db $02 ; One-shot length mode
  db $01 ; Toggle gate mode
  db $A8
  db $02 ; One-shot length mode
  db $A6, $A5
  db $02 ; One-shot length mode
  db $AA
  db $02 ; One-shot length mode
  db $A8, $8A
  db $01 ; Toggle gate mode
  db $8B
  db $01 ; Toggle gate mode
  db $CB, $CE, $ED, $AB, $AA, $A8, $A5
  db $02 ; One-shot length mode
  db $A5
  db $01 ; Toggle gate mode
  db $C6, $86
  db $01 ; Toggle gate mode
  db $A6, $A3, $A5, $A6
  db $01 ; Toggle gate mode
  db $C6, $86
  db $01 ; Toggle gate mode
  db $88, $8A
  db $01 ; Toggle gate mode
  db $8B
  db $01 ; Toggle gate mode
  db $EB
  db $02 ; One-shot length mode
  db $AA, $88, $C8
  db $00 ; Toggle alternate length
  db $AA, $A8, $A6, $A5, $A3, $A1
  db $16, ((MusicPacket20Voice5Loop - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice5Loop - MusicPacket20Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0E99. Start of the voice command stream.
MusicPacket20Voice4:
  db $06, $D2 ; Gate ratio
  db $1D, $1B ; Key-on gain
  db $07, $46 ; Voice volume
  db $08, $11 ; Instrument preset
  db $09, $02 ; Octave
  db $A0
MusicPacket20Voice4Loop:
  db $04, $00 ; Voice flags
MusicPacket20Voice4Loop2:
  db $04, $00 ; Voice flags
  db $92
  db $0E, $07, ((MusicPacket20Voice4Loop2 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4Loop2 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
MusicPacket20Voice4Loop3:
  db $04, $00 ; Voice flags
  db $91
  db $0E, $07, ((MusicPacket20Voice4Loop3 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4Loop3 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
MusicPacket20Voice4Loop4:
  db $04, $00 ; Voice flags
  db $8F
  db $0E, $07, ((MusicPacket20Voice4Loop4 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4Loop4 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
MusicPacket20Voice4Loop5:
  db $04, $00 ; Voice flags
  db $8D
  db $0E, $07, ((MusicPacket20Voice4Loop5 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4Loop5 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
MusicPacket20Voice4Loop6:
  db $04, $00 ; Voice flags
  db $8B
  db $0E, $0F, ((MusicPacket20Voice4Loop6 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4Loop6 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
MusicPacket20Voice4Loop7:
  db $04, $00 ; Voice flags
  db $88
  db $0E, $06, ((MusicPacket20Voice4Loop7 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4Loop7 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
  db $01 ; Toggle gate mode
  db $8B
MusicPacket20Voice4Loop8:
  db $04, $00 ; Voice flags
  db $8B
  db $0E, $07, ((MusicPacket20Voice4Loop8 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4Loop8 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
MusicPacket20Voice4Loop9:
  db $04, $00 ; Voice flags
  db $8A
  db $0E, $0F, ((MusicPacket20Voice4Loop9 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4Loop9 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
MusicPacket20Voice4Loop10:
  db $04, $00 ; Voice flags
  db $8F
  db $0E, $0F, ((MusicPacket20Voice4Loop10 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4Loop10 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
MusicPacket20Voice4Loop11:
  db $04, $00 ; Voice flags
  db $8B
  db $0E, $0F, ((MusicPacket20Voice4Loop11 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4Loop11 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
MusicPacket20Voice4Loop12:
  db $04, $00 ; Voice flags
  db $88
  db $0E, $07, ((MusicPacket20Voice4Loop12 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4Loop12 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
  db $00 ; Toggle alternate length
  db $A8, $AA, $AB, $AD, $AF, $B1
  db $16, ((MusicPacket20Voice4Loop - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice4Loop - MusicPacket20Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F00. Start of the voice command stream.
MusicPacket20Voice3:
  db $0B, $02 ; Voice transpose
  db $06, $C8 ; Gate ratio
  db $1D, $18 ; Key-on gain
  db $1C, $01 ; Voice echo
  db $07, $64 ; Voice volume
  db $08, $04 ; Instrument preset
  db $09, $02 ; Octave
  db $A0
MusicPacket20Voice3Loop:
  db $04, $00 ; Voice flags
MusicPacket20Voice3Loop2:
  db $04, $00 ; Voice flags
MusicPacket20Voice3Loop3:
  db $04, $00 ; Voice flags
  db $92, $92, $B8
  db $0E, $02, ((MusicPacket20Voice3Loop3 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice3Loop3 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
  db $92, $92, $78, $98, $78
MusicPacket20Voice3Loop4:
  db $04, $00 ; Voice flags
  db $92, $92, $B8
  db $0E, $06, ((MusicPacket20Voice3Loop4 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice3Loop4 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
  db $92, $92, $78, $98, $78
  db $13, $00, ((MusicPacket20Voice3Loop6 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice3Loop6 - MusicPacket20Sequence + $0D20) & $FF) ; Exit loop 1 and set flags
MusicPacket20Voice3Loop5:
  db $04, $00 ; Voice flags
  db $92, $92, $B8
  db $0E, $02, ((MusicPacket20Voice3Loop5 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice3Loop5 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
  db $78, $78, $98, $78, $78, $98
  db $0F, $01, ((MusicPacket20Voice3Loop2 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice3Loop2 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 1
MusicPacket20Voice3Loop6:
  db $92, $92, $B8, $92, $92, $B8
MusicPacket20Voice3Loop7:
  db $04, $20 ; Voice flags
  db $B8
  db $0E, $05, ((MusicPacket20Voice3Loop7 - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice3Loop7 - MusicPacket20Sequence + $0D20) & $FF) ; Counted loop 0
  db $16, ((MusicPacket20Voice3Loop - MusicPacket20Sequence + $0D20) >> 8), ((MusicPacket20Voice3Loop - MusicPacket20Sequence + $0D20) & $FF) ; Jump
  db $17

; ARAM $0F57. This voice begins at an end marker.
MusicPacket20Voice2:
  db $17

; ARAM $0F58. This voice begins at an end marker.
MusicPacket20Voice1:
  db $17

; ARAM $0F59. This voice begins at an end marker.
MusicPacket20Voice0:
  db $17
MusicPacket20SequenceEnd:
dataStruct MusicPacket20UploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }
  fill $1925 ; ROM $0FE6DB
