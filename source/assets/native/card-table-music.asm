; Packet $16 data. The host uploads its 730 bytes at ARAM $0D20.
; Command handlers and the packed note duration tables live in spc700-driver.asm.
; Note/rest bytes $20–$FF pack duration in bits 7–5 and pitch in bits 4–0.
; Pitch zero is a rest. Mode bits select the duration table.

!CardVoiceFlags = $04
!CardRate = $05
!CardGate = $06
!CardVolume = $07
!CardInstrument = $08
!CardOctave = $09
!CardTranspose = $0A
!CardJump = $16
!CardEnd = $17
!CardPan = $18
!CardEcho = $1C
!CardKeyOnGain = $1D

; The driver assigns the eight big-endian pointers to DSP voices 7 through 0.
  db ((CardTableVoice7-CardTableMusicSequence+$0D20)>>8),((CardTableVoice7-CardTableMusicSequence+$0D20)&$FF)
  db ((CardTableVoice6-CardTableMusicSequence+$0D20)>>8),((CardTableVoice6-CardTableMusicSequence+$0D20)&$FF)
  db ((CardTableVoice5-CardTableMusicSequence+$0D20)>>8),((CardTableVoice5-CardTableMusicSequence+$0D20)&$FF)
  db ((CardTableVoice4-CardTableMusicSequence+$0D20)>>8),((CardTableVoice4-CardTableMusicSequence+$0D20)&$FF)
  db ((CardTableVoice3-CardTableMusicSequence+$0D20)>>8),((CardTableVoice3-CardTableMusicSequence+$0D20)&$FF)
  db ((CardTableVoice2-CardTableMusicSequence+$0D20)>>8),((CardTableVoice2-CardTableMusicSequence+$0D20)&$FF)
  db ((CardTableVoice1-CardTableMusicSequence+$0D20)>>8),((CardTableVoice1-CardTableMusicSequence+$0D20)&$FF)
  db ((CardTableVoice0-CardTableMusicSequence+$0D20)>>8),((CardTableVoice0-CardTableMusicSequence+$0D20)&$FF)

; ARAM $0D30
CardTableVoice7:
  db !CardRate,$01,$BB
  db !CardTranspose,$05
  db !CardVoiceFlags,$00
  db !CardEcho,$01
  db !CardGate,$D2
  db !CardKeyOnGain,$18
  db !CardVolume,$30
  db !CardInstrument,$0B ; SRCN $0B
  db !CardOctave,$05
  db $B2,$92,$60,$6D,$91,$B1,$8B,$AF,$8F,$60,$6B,$8D
  db $AD,$86,$A8,$68,$67,$88,$AA,$AB,$8D,$6D,$6D,$8F
  db $90,$B1,$80,$8D,$B2,$92,$60,$6D,$91,$B1,$92,$AF
  db $8F,$60,$6B,$8D,$AD,$92,$AB,$8B,$60,$68,$8A,$8A
  db $8D,$92,$88,$60,$6A,$8B,$60,$6D,$B2
  db !CardGate,$80
  db $AD,$B2,$92,$60,$6D,$91,$B1,$8B,$AF,$8F,$60,$6B
  db $8D,$AD,$86,$A8,$68,$67,$88,$AA,$AB,$8D,$6D,$6D
  db $8F,$90,$B1,$80,$8D,$B2,$92,$60,$6D,$91,$B1,$92
  db $AF,$8F,$60,$6B,$8D,$AD,$92,$AB,$8B,$60,$68,$8A
  db $8A,$8D,$92,$88,$60,$6A,$8B,$60,$6D,$B2
  db !CardGate,$A2
  db $AD,$AF,$8F,$60,$6B,$8D,$B2,$8B,$AA,$8A,$60,$66
  db $88,$8A,$A6,$A8,$88,$87,$A8,$AA,$AB,$AD,$AF,$B1
  db $AF,$8F,$60,$6B,$8D,$B2,$8D,$AA,$8A,$60,$66,$88
  db $8A,$B2,$AF,$6F,$6E,$8F,$B2,$AB,$AD,$AD,$8F,$8F
  db $B1
  db !CardJump,((CardTableVoice7-CardTableMusicSequence+$0D20)>>8),((CardTableVoice7-CardTableMusicSequence+$0D20)&$FF)
  db !CardEnd

; ARAM $0DEF
CardTableVoice6:
  db !CardVoiceFlags,$00
  db !CardEcho,$01
  db !CardGate,$50
  db !CardKeyOnGain,$15
  db !CardVolume,$25
  db !CardInstrument,$06 ; SRCN $06
  db !CardOctave,$04
  db $AA,$AA,$8A,$AA,$80,$AA,$AA,$8A,$AA,$80,$AB,$AB
  db $8B,$AB,$80,$AD,$AD,$8D,$AD,$80,$AA,$AA,$8A,$AA
  db $80,$AA,$AA,$8A,$AA,$80,$AB,$AB,$8A,$AA,$80,$A6
  db $A6,$86,$A6,$80,$AA,$AA,$8A,$AA,$80,$AA,$AA,$8A
  db $AA,$80,$AB,$AB,$8B,$AB,$80,$AD,$AD,$8D,$AD,$80
  db $AA,$AA,$8A,$AA,$80,$AA,$AA,$8A,$AA,$80,$AB,$AB
  db $8A,$AA,$80,$A6,$A6,$86,$A6,$80
  db !CardGate,$C2
  db $A8,$A8,$8B,$AB,$80,$AA,$AA,$8D,$AD,$80,$AB,$AB
  db $8B,$AB,$80,$AD,$AD,$AF,$B1,$AB,$AB,$8B,$AB,$80
  db $AA,$AA,$8A,$AA,$80,$A8,$A8,$88,$A8,$80,$A1,$A1
  db $A3,$A5
  db !CardJump,((CardTableVoice6-CardTableMusicSequence+$0D20)>>8),((CardTableVoice6-CardTableMusicSequence+$0D20)&$FF)
  db !CardEnd

; ARAM $0E79
CardTableVoice5:
  db !CardVoiceFlags,$00
  db !CardEcho,$01
  db !CardGate,$50
  db !CardKeyOnGain,$15
  db !CardVolume,$20
  db !CardInstrument,$06 ; SRCN $06
  db !CardOctave,$04
  db $A6,$A6,$86,$A6,$80,$A6,$A6,$86,$A6,$80,$A8,$A8
  db $88,$A8,$80,$A8,$A8,$88,$A8,$80,$A6,$A6,$86,$A6
  db $80,$A6,$A6,$86,$A6,$80,$A6,$A6,$86,$A6,$80,$AA
  db $AA,$8D,$AD,$80,$A6,$A6,$86,$A6,$80,$A6,$A6,$86
  db $A6,$80,$A8,$A8,$88,$A8,$80,$A8,$A8,$88,$A8,$80
  db $A6,$A6,$86,$A6,$80,$A6,$A6,$86,$A6,$80,$A6,$A6
  db $86,$A6,$80,$AA,$AA,$8D,$AD,$80
  db !CardGate,$C2
  db $AF,$AF,$88,$A8,$80,$A6,$A6,$8A,$AA,$80,$A8,$A8
  db $88,$A8,$80,$AA,$AA,$AB,$AD,$A8,$A8,$88,$A8,$80
  db $A6,$A6,$86,$A6,$80,$AB,$AB,$8B,$AB,$80,$AD,$AD
  db $AF,$B1
  db !CardJump,((CardTableVoice5-CardTableMusicSequence+$0D20)>>8),((CardTableVoice5-CardTableMusicSequence+$0D20)&$FF)
  db !CardEnd

; ARAM $0F03
CardTableVoice4:
  db !CardVoiceFlags,$00
  db !CardPan,$F6
  db !CardGate,$C8
  db !CardVolume,$50
  db !CardInstrument,$11 ; SRCN $11
  db !CardOctave,$02
  db $86,$80,$8D,$80,$86,$80,$8D,$80,$86,$80,$8D,$80
  db $86,$80,$8D,$80,$88,$80,$8F,$80,$88,$80,$8F,$80
  db $81,$80,$8D,$80,$81,$80,$8D,$80,$86,$80,$8D,$80
  db $86,$80,$8D,$80,$86,$80,$8D,$80,$86,$80,$8D,$80
  db $8B,$80,$8F,$80,$8A,$80,$8D,$80,$8A,$80,$8D,$80
  db $8A,$80,$8D,$80,$86,$80,$8D,$80,$86,$80,$8D,$80
  db $86,$80,$8D,$80,$86,$80,$8D,$80,$88,$80,$8F,$80
  db $88,$80,$8F,$80,$81,$80,$8D,$80,$81,$80,$8D,$80
  db $86,$80,$8D,$80,$86,$80,$8D,$80,$86,$80,$8D,$80
  db $86,$80,$8D,$80,$8B,$80,$8F,$80,$8A,$80,$8D,$80
  db $8A,$80,$8D,$80,$8A,$80,$8D,$80,$88,$80,$8B,$80
  db $88,$80,$8B,$80,$8A,$80,$8D,$80,$8A,$80,$8D,$80
  db $88,$80,$8B,$80,$88,$80,$8B,$80,$A8,$AA,$AB,$AD
  db $8B,$80,$8F,$80,$8B,$80,$8F,$80,$8A,$80,$8D,$80
  db $86,$80,$8D,$80,$88,$80,$8B,$80,$88,$80,$8B,$80
  db $8D,$81,$81,$81,$8D,$81,$83,$85
  db !CardJump,((CardTableVoice4-CardTableMusicSequence+$0D20)>>8),((CardTableVoice4-CardTableMusicSequence+$0D20)&$FF)
  db !CardEnd

; ARAM $0FCF
CardTableVoice3:
  db !CardVoiceFlags,$00
  db !CardKeyOnGain,$18
  db !CardGate,$C8
  db !CardVolume,$70
  db !CardInstrument,$04 ; SRCN $04
  db !CardOctave,$02
  db $B0,$97,$B0,$90,$97,$90,$B0,$97,$B0,$90,$97,$90
  db $B0,$97,$B0,$90,$97,$90,$B0,$97,$B0,$90,$97,$97
  db !CardJump,((CardTableVoice3-CardTableMusicSequence+$0D20)>>8),((CardTableVoice3-CardTableMusicSequence+$0D20)&$FF)
  db !CardEnd

; ARAM $0FF7
CardTableVoice2:
  db !CardEnd

; ARAM $0FF8
CardTableVoice1:
  db !CardEnd

; ARAM $0FF9
CardTableVoice0:
  db !CardEnd
