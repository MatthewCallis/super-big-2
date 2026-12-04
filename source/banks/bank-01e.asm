; Generated bank 01E.

org $9E8000

; Packed three-byte LoROM pointers indexed by the APU packet uploader.
SpcUploadPacketPointers:
  dl SpcBootUploadStream & $7FFFFF ; $00
  dl SpcEffectUploadStream & $7FFFFF ; $01
  dl SpcDirectoryUploadStream & $7FFFFF ; $02
  dl $000000 ; $03
  dl $000000 ; $04
  dl $000000 ; $05
  dl $000000 ; $06
  dl $000000 ; $07
  dl $000000 ; $08
  dl $000000 ; $09
  dl $000000 ; $0A
  dl $000000 ; $0B
  dl $000000 ; $0C
  dl $000000 ; $0D
  dl $000000 ; $0E
  dl $000000 ; $0F
  dl SpcSequenceUploadPacket10 & $7FFFFF ; $10
  dl SpcSequenceUploadPacket11 & $7FFFFF ; $11
  dl OpponentMenuMusicUploadPacket & $7FFFFF ; $12
  dl SpcSequenceUploadPacket13 & $7FFFFF ; $13
  dl SpcSequenceUploadPacket14 & $7FFFFF ; $14
  dl TitleMusicUploadPacket & $7FFFFF ; $15
  dl CardTableMusicUploadPacket & $7FFFFF ; $16
  dl RulesMenuMusicUploadPacket & $7FFFFF ; $17
  dl MatchingBonusMusicUploadPacket & $7FFFFF ; $18
  dl SpcSequenceUploadPacket19 & $7FFFFF ; $19
  dl SpcSequenceUploadPacket1A & $7FFFFF ; $1A
  dl SpcSequenceUploadPacket1B & $7FFFFF ; $1B
  dl SpcSequenceUploadPacket1C & $7FFFFF ; $1C
  dl SpcSequenceUploadPacket1D & $7FFFFF ; $1D
  dl SpcSequenceUploadPacket1E & $7FFFFF ; $1E
  dl SpcSequenceUploadPacket1F & $7FFFFF ; $1F
  dl SpcSequenceUploadPacket20 & $7FFFFF ; $20
  dl SpcSample14PacketTableAlias & $7FFFFF ; $21
  dl SpcSample14PacketTableAlias & $7FFFFF ; $22
  dl SpcSample14PacketTableAlias & $7FFFFF ; $23
  dl SpcSample14PacketTableAlias & $7FFFFF ; $24
  dl SpcSample14PacketTableAlias & $7FFFFF ; $25

; The first block uploads 16 bytes to ARAM $0D10 before the driver payload.
dataStruct SpcBootUploadStream: SpcUploadBlock, { payload_bytes = SpcDriverUploadPacket - SpcEchoPreset0, aram_destination = $0D10 }
dataStruct SpcEchoPreset0: SpcEchoPreset, { master_left = $50, master_right = $50, echo_left = $2C, echo_right = $2C, echo_start_page = $C0, echo_delay = $08, echo_feedback = $28, fir_index = $03 }
dataStruct SpcEchoPreset1: SpcEchoPreset, { master_left = $50, master_right = $50, echo_left = $30, echo_right = $30, echo_start_page = $C0, echo_delay = $03, echo_feedback = $38, fir_index = $03 }

; Boot packet 0. The header supplies the SPC700 payload length and destination.
SpcDriverUploadPacket:
  ; Boot upload packet 0. The SPC700 driver runs at $02C0 in ARAM.
  incsrc "../assets/native/spc700-driver.asm"
SpcDriverUploadPacketEnd:
  assert pc() - SpcDriverUploadPacket == $000A34
dataStruct SpcBootUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $02C0 }
  db $FF ; Stored after the upload terminator.

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcEffectUploadStream: SpcUploadBlock, { payload_bytes = SpcEffectUploadEnd - SpcEffectDirectory, aram_destination = $1600 }

; Byte zero holds the effect count. Big-endian ARAM pointers begin at byte two.
SpcEffectDirectory:
  db $2E, $72 ; Entry count and the following driver-specific byte.
  dw $0000 ; $00
  db ((SpcEffect01Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect01Header - SpcEffectDirectory + $1600) & $FF) ; $01
  db ((SpcEffect02Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect02Header - SpcEffectDirectory + $1600) & $FF) ; $02
  db ((SpcEffect03Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect03Header - SpcEffectDirectory + $1600) & $FF) ; $03
  db ((SpcEffect04Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect04Header - SpcEffectDirectory + $1600) & $FF) ; $04
  db ((SpcEffect05Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect05Header - SpcEffectDirectory + $1600) & $FF) ; $05
  db ((SpcEffect06Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect06Header - SpcEffectDirectory + $1600) & $FF) ; $06
  db ((SpcEffect07Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect07Header - SpcEffectDirectory + $1600) & $FF) ; $07
  db ((SpcEffect08Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect08Header - SpcEffectDirectory + $1600) & $FF) ; $08
  db ((SpcEffect09Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect09Header - SpcEffectDirectory + $1600) & $FF) ; $09
  db ((SpcEffect0AHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0AHeader - SpcEffectDirectory + $1600) & $FF) ; $0A
  db ((SpcEffect0BHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0BHeader - SpcEffectDirectory + $1600) & $FF) ; $0B
  db ((SpcEffect0CHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0CHeader - SpcEffectDirectory + $1600) & $FF) ; $0C
  db ((SpcEffect0DHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0DHeader - SpcEffectDirectory + $1600) & $FF) ; $0D
  db ((SpcEffect0EHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0EHeader - SpcEffectDirectory + $1600) & $FF) ; $0E
  db ((SpcEffect0FHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0FHeader - SpcEffectDirectory + $1600) & $FF) ; $0F
  db ((SpcEffect10Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect10Header - SpcEffectDirectory + $1600) & $FF) ; $10
  db ((SpcEffect11Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect11Header - SpcEffectDirectory + $1600) & $FF) ; $11
  db ((SpcEffect12Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect12Header - SpcEffectDirectory + $1600) & $FF) ; $12
  db ((SpcEffect13Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect13Header - SpcEffectDirectory + $1600) & $FF) ; $13
  db ((SpcEffect14Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect14Header - SpcEffectDirectory + $1600) & $FF) ; $14
  db ((SpcEffect15Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect15Header - SpcEffectDirectory + $1600) & $FF) ; $15
  db ((SpcEffect16Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect16Header - SpcEffectDirectory + $1600) & $FF) ; $16
  db ((SpcEffect17Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect17Header - SpcEffectDirectory + $1600) & $FF) ; $17
  db ((SpcEffect18Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect18Header - SpcEffectDirectory + $1600) & $FF) ; $18
  db ((SpcEffect19Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect19Header - SpcEffectDirectory + $1600) & $FF) ; $19
  db ((SpcEffect1AHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1AHeader - SpcEffectDirectory + $1600) & $FF) ; $1A
  db ((SpcEffect1BHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1BHeader - SpcEffectDirectory + $1600) & $FF) ; $1B
  db ((SpcEffect1CHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1CHeader - SpcEffectDirectory + $1600) & $FF) ; $1C
  db ((SpcEffect1DHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1DHeader - SpcEffectDirectory + $1600) & $FF) ; $1D
  db ((SpcEffect1EHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1EHeader - SpcEffectDirectory + $1600) & $FF) ; $1E
  db ((SpcEffect1FHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1FHeader - SpcEffectDirectory + $1600) & $FF) ; $1F
  db ((SpcEffect20Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect20Header - SpcEffectDirectory + $1600) & $FF) ; $20
  db ((SpcEffect21Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect21Header - SpcEffectDirectory + $1600) & $FF) ; $21
  db ((SpcEffect22Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect22Header - SpcEffectDirectory + $1600) & $FF) ; $22
  db ((SpcEffect23Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect23Header - SpcEffectDirectory + $1600) & $FF) ; $23
  db ((SpcEffect24Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect24Header - SpcEffectDirectory + $1600) & $FF) ; $24
  db ((SpcEffect25Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect25Header - SpcEffectDirectory + $1600) & $FF) ; $25
  db ((SpcEffect26Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect26Header - SpcEffectDirectory + $1600) & $FF) ; $26
  db ((SpcEffect27Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect27Header - SpcEffectDirectory + $1600) & $FF) ; $27
  db ((SpcEffect28Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect28Header - SpcEffectDirectory + $1600) & $FF) ; $28
  db ((SpcEffect29Header - SpcEffectDirectory + $1600) >> 8), ((SpcEffect29Header - SpcEffectDirectory + $1600) & $FF) ; $29
  db ((SpcEffect2AHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2AHeader - SpcEffectDirectory + $1600) & $FF) ; $2A
  db ((SpcEffect2BHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2BHeader - SpcEffectDirectory + $1600) & $FF) ; $2B
  db ((SpcEffect2CHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2CHeader - SpcEffectDirectory + $1600) & $FF) ; $2C
  db ((SpcEffect2DHeader - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2DHeader - SpcEffectDirectory + $1600) & $FF) ; $2D

; Effect header uploaded to ARAM $165E.
SpcEffect01Header:
  db $02 ; Effect priority.
  db ((SpcEffect01Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect01Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect01Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect01Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect01Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect01Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect01Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect01Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect01Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect01Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect01Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect01Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect01Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect01Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect01Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect01Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect01Voice7:
  db $17 ; Inactive voice.
SpcEffect01Voice6:
  db $17 ; Inactive voice.
SpcEffect01Voice5:
  db $17 ; Inactive voice.
SpcEffect01Voice4:
  db $17 ; Inactive voice.
SpcEffect01Voice3:
  db $17 ; Inactive voice.
SpcEffect01Voice2:
  db $17 ; Inactive voice.
SpcEffect01Voice1:
  db $17 ; Inactive voice.
SpcEffect01Voice0:
  db $05, $00, $CC, $06, $FF, $07, $64, $08, $00, $09, $02, $03
  db $AC, $17

; Effect header uploaded to ARAM $1684.
SpcEffect02Header:
  db $02 ; Effect priority.
  db ((SpcEffect02Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect02Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect02Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect02Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect02Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect02Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect02Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect02Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect02Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect02Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect02Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect02Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect02Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect02Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect02Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect02Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect02Voice7:
  db $17 ; Inactive voice.
SpcEffect02Voice6:
  db $17 ; Inactive voice.
SpcEffect02Voice5:
  db $17 ; Inactive voice.
SpcEffect02Voice4:
  db $17 ; Inactive voice.
SpcEffect02Voice3:
  db $17 ; Inactive voice.
SpcEffect02Voice2:
  db $17 ; Inactive voice.
SpcEffect02Voice1:
  db $17 ; Inactive voice.
SpcEffect02Voice0:
  db $05, $00, $88, $06, $FF, $07, $7F, $08, $01, $03, $6C, $17

; Effect header uploaded to ARAM $16A8.
SpcEffect03Header:
  db $01 ; Effect priority.
  db ((SpcEffect03Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect03Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect03Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect03Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect03Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect03Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect03Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect03Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect03Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect03Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect03Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect03Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect03Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect03Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect03Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect03Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect03Voice7:
  db $17 ; Inactive voice.
SpcEffect03Voice6:
  db $17 ; Inactive voice.
SpcEffect03Voice5:
  db $17 ; Inactive voice.
SpcEffect03Voice4:
  db $17 ; Inactive voice.
SpcEffect03Voice3:
  db $17 ; Inactive voice.
SpcEffect03Voice2:
  db $05, $02, $AA, $06, $FF, $07, $5A, $08, $0E, $09, $05, $1A
  db $01, $28, $1A, $02, $7F, $01, $03, $F8, $01, $F8, $17
SpcEffect03Voice1:
  db $05, $02, $66, $06, $FF, $08, $02, $09, $02, $04, $08, $07
  db $28, $31, $07, $0A, $25, $0E, $08, $16, $DE, $05, $02, $AA
  db $07, $1E, $53, $53, $07, $14, $53, $53, $07, $0A, $F3, $17
SpcEffect03Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $16FA.
SpcEffect04Header:
  db $01 ; Effect priority.
  db ((SpcEffect04Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect04Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect04Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect04Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect04Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect04Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect04Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect04Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect04Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect04Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect04Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect04Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect04Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect04Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect04Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect04Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect04Voice7:
  db $17 ; Inactive voice.
SpcEffect04Voice6:
  db $17 ; Inactive voice.
SpcEffect04Voice5:
  db $17 ; Inactive voice.
SpcEffect04Voice4:
  db $17 ; Inactive voice.
SpcEffect04Voice3:
  db $17 ; Inactive voice.
SpcEffect04Voice2:
  db $09, $01, $18, $C4, $07, $73, $04, $00, $1C, $01, $05, $01
  db $55, $06, $FF, $08, $00, $5E, $D1, $17
SpcEffect04Voice1:
  db $09, $02, $18, $1E, $07, $5F, $16, $17, $16, $17
SpcEffect04Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $172F.
SpcEffect05Header:
  db $02 ; Effect priority.
  db ((SpcEffect05Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect05Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect05Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect05Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect05Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect05Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect05Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect05Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect05Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect05Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect05Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect05Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect05Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect05Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect05Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect05Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect05Voice7:
  db $17 ; Inactive voice.
SpcEffect05Voice6:
  db $17 ; Inactive voice.
SpcEffect05Voice5:
  db $17 ; Inactive voice.
SpcEffect05Voice4:
  db $17 ; Inactive voice.
SpcEffect05Voice3:
  db $17 ; Inactive voice.
SpcEffect05Voice2:
  db $17 ; Inactive voice.
SpcEffect05Voice1:
  db $17 ; Inactive voice.
SpcEffect05Voice0:
  db $07, $64, $05, $02, $AA, $06, $64, $08, $0B, $09, $05, $1D
  db $16, $1A, $00, $50, $1A, $02, $3C, $03, $2B, $C0, $17

; Effect header uploaded to ARAM $175E.
SpcEffect06Header:
  db $02 ; Effect priority.
  db ((SpcEffect06Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect06Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect06Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect06Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect06Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect06Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect06Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect06Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect06Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect06Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect06Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect06Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect06Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect06Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect06Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect06Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect06Voice7:
  db $17 ; Inactive voice.
SpcEffect06Voice6:
  db $17 ; Inactive voice.
SpcEffect06Voice5:
  db $17 ; Inactive voice.
SpcEffect06Voice4:
  db $17 ; Inactive voice.
SpcEffect06Voice3:
  db $17 ; Inactive voice.
SpcEffect06Voice2:
  db $17 ; Inactive voice.
SpcEffect06Voice1:
  db $04, $00, $1C, $01, $05, $02, $AA, $06, $FF, $08, $00, $07
  db $64, $09, $04, $8C, $09, $05, $06, $78, $08, $0F, $1D, $1F
  db $1A, $01, $50, $1A, $02, $64, $07, $78, $69, $6D, $70, $73
  db $77, $7A, $07, $64, $1A, $00, $64, $77, $7A, $73, $06, $50
  db $07, $3C, $77, $7A, $73, $07, $1E, $77, $7A, $73, $17
SpcEffect06Voice0:
  db $0C, $E2, $60, $16, $17, $75, $17

; Effect header uploaded to ARAM $17B7.
SpcEffect07Header:
  db $01 ; Effect priority.
  db ((SpcEffect07Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect07Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect07Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect07Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect07Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect07Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect07Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect07Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect07Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect07Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect07Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect07Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect07Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect07Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect07Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect07Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect07Voice7:
  db $17 ; Inactive voice.
SpcEffect07Voice6:
  db $17 ; Inactive voice.
SpcEffect07Voice5:
  db $17 ; Inactive voice.
SpcEffect07Voice4:
  db $17 ; Inactive voice.
SpcEffect07Voice3:
  db $17 ; Inactive voice.
SpcEffect07Voice2:
  db $1D, $1F, $05, $02, $AA, $06, $96, $07, $7F, $08, $00, $09
  db $01, $03, $69, $69, $17
SpcEffect07Voice1:
  db $17 ; Inactive voice.
SpcEffect07Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $17E0.
SpcEffect08Header:
  db $01 ; Effect priority.
  db ((SpcEffect08Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect08Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect08Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect08Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect08Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect08Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect08Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect08Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect08Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect08Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect08Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect08Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect08Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect08Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect08Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect08Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect08Voice7:
  db $17 ; Inactive voice.
SpcEffect08Voice6:
  db $17 ; Inactive voice.
SpcEffect08Voice5:
  db $17 ; Inactive voice.
SpcEffect08Voice4:
  db $17 ; Inactive voice.
SpcEffect08Voice3:
  db $17 ; Inactive voice.
SpcEffect08Voice2:
  db $07, $78, $1D, $14, $1A, $01, $1E, $1A, $02, $64, $05, $03
  db $6D, $06, $C8, $08, $09, $09, $05, $03, $2F, $E0, $17
SpcEffect08Voice1:
  db $17 ; Inactive voice.
SpcEffect08Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $180F.
SpcEffect09Header:
  db $01 ; Effect priority.
  db ((SpcEffect09Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect09Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect09Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect09Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect09Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect09Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect09Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect09Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect09Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect09Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect09Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect09Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect09Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect09Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect09Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect09Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect09Voice7:
  db $17 ; Inactive voice.
SpcEffect09Voice6:
  db $17 ; Inactive voice.
SpcEffect09Voice5:
  db $17 ; Inactive voice.
SpcEffect09Voice4:
  db $17 ; Inactive voice.
SpcEffect09Voice3:
  db $17 ; Inactive voice.
SpcEffect09Voice2:
  db $17 ; Inactive voice.
SpcEffect09Voice1:
  db $08, $05, $07, $55, $1A, $00, $01, $1A, $02, $7F, $09, $05
  db $05, $03, $00, $06, $78, $59, $5B, $5D, $5E, $03, $48, $01
  db $EA, $01, $8A, $17
SpcEffect09Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $1843.
SpcEffect0AHeader:
  db $02 ; Effect priority.
  db ((SpcEffect0AVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0AVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0AVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0AVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0AVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0AVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0AVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0AVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0AVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0AVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0AVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0AVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0AVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0AVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0AVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0AVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect0AVoice7:
  db $17 ; Inactive voice.
SpcEffect0AVoice6:
  db $17 ; Inactive voice.
SpcEffect0AVoice5:
  db $17 ; Inactive voice.
SpcEffect0AVoice4:
  db $17 ; Inactive voice.
SpcEffect0AVoice3:
  db $17 ; Inactive voice.
SpcEffect0AVoice2:
  db $17 ; Inactive voice.
SpcEffect0AVoice1:
  db $08, $03, $07, $64, $09, $03, $05, $02, $AA, $06, $FF, $7C
  db $7E, $03, $68, $49, $4A, $4B, $07, $46, $4B, $07, $3C, $4B
  db $07, $32, $4B, $4B, $4B, $17
SpcEffect0AVoice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $1879.
SpcEffect0BHeader:
  db $02 ; Effect priority.
  db ((SpcEffect0BVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0BVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0BVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0BVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0BVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0BVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0BVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0BVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0BVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0BVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0BVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0BVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0BVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0BVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0BVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0BVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect0BVoice7:
  db $17 ; Inactive voice.
SpcEffect0BVoice6:
  db $17 ; Inactive voice.
SpcEffect0BVoice5:
  db $17 ; Inactive voice.
SpcEffect0BVoice4:
  db $17 ; Inactive voice.
SpcEffect0BVoice3:
  db $17 ; Inactive voice.
SpcEffect0BVoice2:
  db $05, $02, $AA, $07, $7F, $18, $F6, $04, $40, $1C, $01, $08
  db $11, $05, $02, $AA, $06, $64, $09, $02, $1A, $01, $6E, $1A
  db $02, $50, $28, $0D, $50, $6D, $0D, $00, $1A, $01, $50, $8D
  db $1A, $01, $32, $8D, $1A, $01, $19, $8D, $1A, $01, $00, $01
  db $AD, $17
SpcEffect0BVoice1:
  db $05, $02, $AA, $0C, $C4, $07, $5A, $0B, $0C, $16, $18, $96
  db $17
SpcEffect0BVoice0:
  db $05, $02, $AA, $0C, $3C, $07, $7F, $18, $23, $20, $16, $18
  db $96, $17

; Effect header uploaded to ARAM $18DC.
SpcEffect0CHeader:
  db $02 ; Effect priority.
  db ((SpcEffect0CVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0CVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0CVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0CVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0CVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0CVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0CVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0CVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0CVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0CVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0CVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0CVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0CVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0CVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0CVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0CVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect0CVoice7:
  db $17 ; Inactive voice.
SpcEffect0CVoice6:
  db $17 ; Inactive voice.
SpcEffect0CVoice5:
  db $17 ; Inactive voice.
SpcEffect0CVoice4:
  db $17 ; Inactive voice.
SpcEffect0CVoice3:
  db $17 ; Inactive voice.
SpcEffect0CVoice2:
  db $17 ; Inactive voice.
SpcEffect0CVoice1:
  db $09, $04, $08, $0E, $07, $3C, $0B, $FD, $05, $03, $6D, $04
  db $08, $06, $FF, $4B, $4A, $49, $48, $47, $E6, $17
SpcEffect0CVoice0:
  db $1A, $01, $64, $1A, $02, $50, $07, $50, $09, $02, $08, $02
  db $05, $03, $6D, $16, $18, $FE, $17

; Effect header uploaded to ARAM $191C.
SpcEffect0DHeader:
  db $01 ; Effect priority.
  db ((SpcEffect0DVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0DVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0DVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0DVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0DVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0DVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0DVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0DVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0DVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0DVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0DVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0DVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0DVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0DVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0DVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0DVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect0DVoice7:
  db $17 ; Inactive voice.
SpcEffect0DVoice6:
  db $17 ; Inactive voice.
SpcEffect0DVoice5:
  db $17 ; Inactive voice.
SpcEffect0DVoice4:
  db $17 ; Inactive voice.
SpcEffect0DVoice3:
  db $17 ; Inactive voice.
SpcEffect0DVoice2:
  db $05, $02, $AA, $06, $FF, $07, $78, $08, $0A, $09, $02, $03
  db $2D, $2C, $2B, $2A, $25, $24, $23, $22, $61, $17
SpcEffect0DVoice1:
  db $05, $02, $AA, $06, $FF, $07, $64, $1A, $01, $1E, $1A, $02
  db $64, $08, $03, $09, $02, $03, $90, $08, $04, $07, $7F, $03
  db $6F, $17
SpcEffect0DVoice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $1963.
SpcEffect0EHeader:
  db $02 ; Effect priority.
  db ((SpcEffect0EVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0EVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0EVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0EVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0EVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0EVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0EVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0EVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0EVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0EVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0EVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0EVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0EVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0EVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0EVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0EVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect0EVoice7:
  db $17 ; Inactive voice.
SpcEffect0EVoice6:
  db $17 ; Inactive voice.
SpcEffect0EVoice5:
  db $17 ; Inactive voice.
SpcEffect0EVoice4:
  db $17 ; Inactive voice.
SpcEffect0EVoice3:
  db $17 ; Inactive voice.
SpcEffect0EVoice2:
  db $17 ; Inactive voice.
SpcEffect0EVoice1:
  db $08, $0E, $07, $32, $04, $00, $1A, $00, $02, $1A, $02, $5A
  db $09, $05, $05, $03, $00, $06, $78, $76, $01, $03, $EA, $01
  db $8A, $17
SpcEffect0EVoice0:
  db $08, $05, $07, $4B, $16, $19, $7E, $17

; Effect header uploaded to ARAM $199C.
SpcEffect0FHeader:
  db $02 ; Effect priority.
  db ((SpcEffect0FVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0FVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0FVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0FVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0FVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0FVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0FVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0FVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0FVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0FVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0FVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0FVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0FVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0FVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect0FVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect0FVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect0FVoice7:
  db $17 ; Inactive voice.
SpcEffect0FVoice6:
  db $17 ; Inactive voice.
SpcEffect0FVoice5:
  db $17 ; Inactive voice.
SpcEffect0FVoice4:
  db $17 ; Inactive voice.
SpcEffect0FVoice3:
  db $17 ; Inactive voice.
SpcEffect0FVoice2:
  db $17 ; Inactive voice.
SpcEffect0FVoice1:
  db $05, $03, $6D, $06, $78, $07, $78, $08, $00, $09, $01, $1A
  db $01, $28, $1A, $02, $64, $03, $6F, $07, $69, $71, $07, $5A
  db $8D, $17
SpcEffect0FVoice0:
  db $05, $03, $6D, $06, $FF, $07, $3C, $08, $0A, $09, $02, $01
  db $03, $49, $0D, $7F, $07, $64, $02, $03, $75, $07, $78, $01
  db $75, $17

; Effect header uploaded to ARAM $19E7.
SpcEffect10Header:
  db $02 ; Effect priority.
  db ((SpcEffect10Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect10Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect10Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect10Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect10Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect10Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect10Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect10Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect10Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect10Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect10Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect10Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect10Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect10Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect10Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect10Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect10Voice7:
  db $17 ; Inactive voice.
SpcEffect10Voice6:
  db $17 ; Inactive voice.
SpcEffect10Voice5:
  db $17 ; Inactive voice.
SpcEffect10Voice4:
  db $17 ; Inactive voice.
SpcEffect10Voice3:
  db $17 ; Inactive voice.
SpcEffect10Voice2:
  db $17 ; Inactive voice.
SpcEffect10Voice1:
  db $05, $03, $6D, $04, $40, $1C, $01, $08, $11, $06, $64, $09
  db $02, $1A, $01, $6E, $1A, $02, $50, $07, $7F, $0B, $05, $68
  db $03, $34, $0D, $50, $03, $6C, $0D, $00, $01, $AC, $17
SpcEffect10Voice0:
  db $05, $03, $6D, $0C, $3C, $16, $1A, $01, $17

; Effect header uploaded to ARAM $1A2A.
SpcEffect11Header:
  db $02 ; Effect priority.
  db ((SpcEffect11Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect11Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect11Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect11Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect11Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect11Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect11Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect11Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect11Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect11Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect11Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect11Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect11Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect11Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect11Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect11Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect11Voice7:
  db $17 ; Inactive voice.
SpcEffect11Voice6:
  db $17 ; Inactive voice.
SpcEffect11Voice5:
  db $17 ; Inactive voice.
SpcEffect11Voice4:
  db $17 ; Inactive voice.
SpcEffect11Voice3:
  db $17 ; Inactive voice.
SpcEffect11Voice2:
  db $05, $02, $AA, $06, $FF, $07, $7F, $08, $16, $09, $03, $D9
  db $17
SpcEffect11Voice1:
  db $07, $00, $17
SpcEffect11Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $1A51.
SpcEffect12Header:
  db $02 ; Effect priority.
  db ((SpcEffect12Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect12Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect12Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect12Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect12Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect12Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect12Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect12Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect12Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect12Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect12Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect12Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect12Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect12Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect12Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect12Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect12Voice7:
  db $17 ; Inactive voice.
SpcEffect12Voice6:
  db $17 ; Inactive voice.
SpcEffect12Voice5:
  db $17 ; Inactive voice.
SpcEffect12Voice4:
  db $17 ; Inactive voice.
SpcEffect12Voice3:
  db $17 ; Inactive voice.
SpcEffect12Voice2:
  db $17 ; Inactive voice.
SpcEffect12Voice1:
  db $06, $C8, $07, $41, $08, $0B, $05, $02, $49, $09, $04, $1D
  db $10, $1A, $00, $02, $1A, $02, $64, $79, $74, $71, $6D, $7D
  db $79, $74, $71, $74, $79, $7D, $03, $68, $2D, $E0, $17
SpcEffect12Voice0:
  db $06, $C8, $07, $41, $08, $07, $05, $02, $49, $09, $04, $1D
  db $10, $1A, $01, $64, $1A, $02, $64, $71, $6D, $68, $65, $74
  db $71, $6D, $68, $6D, $71, $74, $79, $3D, $E0, $17

; Effect header uploaded to ARAM $1AAD.
SpcEffect13Header:
  db $02 ; Effect priority.
  db ((SpcEffect13Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect13Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect13Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect13Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect13Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect13Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect13Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect13Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect13Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect13Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect13Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect13Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect13Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect13Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect13Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect13Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect13Voice7:
  db $17 ; Inactive voice.
SpcEffect13Voice6:
  db $17 ; Inactive voice.
SpcEffect13Voice5:
  db $17 ; Inactive voice.
SpcEffect13Voice4:
  db $17 ; Inactive voice.
SpcEffect13Voice3:
  db $17 ; Inactive voice.
SpcEffect13Voice2:
  db $07, $00, $17
SpcEffect13Voice1:
  db $07, $00, $17
SpcEffect13Voice0:
  db $05, $02, $66, $06, $FF, $07, $5A, $08, $0B, $09, $04, $01
  db $03, $6E, $6D, $6C, $6B, $6A, $69, $68, $67, $66, $65, $64
  db $63, $62, $06, $8C, $01, $A1, $17

; Effect header uploaded to ARAM $1AE8.
SpcEffect14Header:
  db $02 ; Effect priority.
  db ((SpcEffect14Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect14Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect14Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect14Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect14Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect14Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect14Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect14Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect14Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect14Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect14Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect14Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect14Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect14Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect14Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect14Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect14Voice7:
  db $17 ; Inactive voice.
SpcEffect14Voice6:
  db $17 ; Inactive voice.
SpcEffect14Voice5:
  db $17 ; Inactive voice.
SpcEffect14Voice4:
  db $17 ; Inactive voice.
SpcEffect14Voice3:
  db $17 ; Inactive voice.
SpcEffect14Voice2:
  db $17 ; Inactive voice.
SpcEffect14Voice1:
  db $08, $13, $05, $01, $99, $04, $00, $09, $05, $07, $23, $06
  db $8C, $1D, $1F, $18, $B0, $58, $18, $50, $5A, $18, $C4, $58
  db $18, $3C, $5C, $18, $D8, $58, $18, $28, $5D, $18, $EC, $58
  db $18, $14, $1D, $16, $5F, $C0, $17
SpcEffect14Voice0:
  db $08, $0E, $0B, $05, $05, $02, $00, $20, $16, $1B, $04, $17

; Effect header uploaded to ARAM $1B36.
SpcEffect15Header:
  db $02 ; Effect priority.
  db ((SpcEffect15Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect15Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect15Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect15Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect15Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect15Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect15Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect15Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect15Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect15Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect15Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect15Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect15Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect15Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect15Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect15Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect15Voice7:
  db $17 ; Inactive voice.
SpcEffect15Voice6:
  db $17 ; Inactive voice.
SpcEffect15Voice5:
  db $17 ; Inactive voice.
SpcEffect15Voice4:
  db $17 ; Inactive voice.
SpcEffect15Voice3:
  db $17 ; Inactive voice.
SpcEffect15Voice2:
  db $0B, $03, $04, $08, $05, $03, $6D, $06, $FF, $07, $55, $08
  db $03, $09, $02, $8D, $81, $8F, $83, $07, $32, $63, $07, $1E
  db $63, $07, $0F, $63, $07, $05, $63, $17
SpcEffect15Voice1:
  db $0B, $F6, $18, $C4, $16, $1B, $4E, $17
SpcEffect15Voice0:
  db $0B, $F9, $18, $3C, $16, $1B, $4E, $17

; Effect header uploaded to ARAM $1B7C.
SpcEffect16Header:
  db $01 ; Effect priority.
  db ((SpcEffect16Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect16Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect16Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect16Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect16Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect16Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect16Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect16Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect16Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect16Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect16Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect16Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect16Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect16Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect16Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect16Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect16Voice7:
  db $17 ; Inactive voice.
SpcEffect16Voice6:
  db $17 ; Inactive voice.
SpcEffect16Voice5:
  db $17 ; Inactive voice.
SpcEffect16Voice4:
  db $17 ; Inactive voice.
SpcEffect16Voice3:
  db $17 ; Inactive voice.
SpcEffect16Voice2:
  db $04, $00, $0B, $06, $05, $02, $AA, $06, $78, $07, $64, $08
  db $00, $09, $01, $1A, $01, $14, $1A, $02, $1E, $7C, $7E, $99
  db $17
SpcEffect16Voice1:
  db $0C, $C4, $16, $1B, $92, $17
SpcEffect16Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $1BB2.
SpcEffect17Header:
  db $01 ; Effect priority.
  db ((SpcEffect17Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect17Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect17Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect17Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect17Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect17Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect17Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect17Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect17Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect17Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect17Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect17Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect17Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect17Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect17Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect17Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect17Voice7:
  db $17 ; Inactive voice.
SpcEffect17Voice6:
  db $17 ; Inactive voice.
SpcEffect17Voice5:
  db $17 ; Inactive voice.
SpcEffect17Voice4:
  db $17 ; Inactive voice.
SpcEffect17Voice3:
  db $17 ; Inactive voice.
SpcEffect17Voice2:
  db $05, $02, $00, $06, $FF, $07, $7F, $08, $15, $09, $02, $03
  db $54, $07, $64, $54, $07, $50, $54, $07, $4B, $54, $07, $46
  db $54, $07, $41, $54, $07, $37, $54, $07, $2D, $54, $07, $23
  db $04, $08, $54, $0E, $05, $1B, $EC, $17
SpcEffect17Voice1:
  db $17 ; Inactive voice.
SpcEffect17Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $1BF6.
SpcEffect18Header:
  db $02 ; Effect priority.
  db ((SpcEffect18Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect18Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect18Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect18Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect18Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect18Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect18Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect18Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect18Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect18Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect18Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect18Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect18Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect18Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect18Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect18Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect18Voice7:
  db $17 ; Inactive voice.
SpcEffect18Voice6:
  db $17 ; Inactive voice.
SpcEffect18Voice5:
  db $17 ; Inactive voice.
SpcEffect18Voice4:
  db $17 ; Inactive voice.
SpcEffect18Voice3:
  db $17 ; Inactive voice.
SpcEffect18Voice2:
  db $07, $00, $17
SpcEffect18Voice1:
  db $07, $00, $17
SpcEffect18Voice0:
  db $05, $02, $66, $06, $FF, $08, $02, $07, $7F, $09, $03, $61
  db $E3, $17

; Effect header uploaded to ARAM $1C20.
SpcEffect19Header:
  db $02 ; Effect priority.
  db ((SpcEffect19Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect19Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect19Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect19Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect19Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect19Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect19Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect19Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect19Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect19Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect19Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect19Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect19Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect19Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect19Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect19Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect19Voice7:
  db $17 ; Inactive voice.
SpcEffect19Voice6:
  db $17 ; Inactive voice.
SpcEffect19Voice5:
  db $17 ; Inactive voice.
SpcEffect19Voice4:
  db $17 ; Inactive voice.
SpcEffect19Voice3:
  db $17 ; Inactive voice.
SpcEffect19Voice2:
  db $17 ; Inactive voice.
SpcEffect19Voice1:
  db $05, $03, $00, $08, $09, $09, $04, $06, $82, $1D, $14, $18
  db $EC, $07, $41, $03, $69, $71, $18, $14, $07, $37, $6B, $73
  db $18, $9C, $07, $2D, $6C, $74, $18, $64, $07, $28, $6D, $76
  db $18, $81, $07, $1E, $6E, $77, $18, $7F, $07, $19, $6E, $77
  db $18, $00, $6E, $77, $17
SpcEffect19Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $1C6D.
SpcEffect1AHeader:
  db $01 ; Effect priority.
  db ((SpcEffect1AVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1AVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1AVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1AVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1AVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1AVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1AVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1AVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1AVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1AVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1AVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1AVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1AVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1AVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1AVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1AVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect1AVoice7:
  db $17 ; Inactive voice.
SpcEffect1AVoice6:
  db $17 ; Inactive voice.
SpcEffect1AVoice5:
  db $17 ; Inactive voice.
SpcEffect1AVoice4:
  db $17 ; Inactive voice.
SpcEffect1AVoice3:
  db $17 ; Inactive voice.
SpcEffect1AVoice2:
  db $05, $02, $AA, $04, $08, $06, $C8, $07, $32, $08, $06, $09
  db $04, $1D, $14, $04, $08, $6A, $66, $0F, $02, $1C, $92, $C0
  db $17
SpcEffect1AVoice1:
  db $05, $02, $AA, $40, $16, $1C, $86, $17
SpcEffect1AVoice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $1CA5.
SpcEffect1BHeader:
  db $02 ; Effect priority.
  db ((SpcEffect1BVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1BVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1BVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1BVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1BVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1BVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1BVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1BVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1BVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1BVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1BVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1BVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1BVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1BVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1BVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1BVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect1BVoice7:
  db $17 ; Inactive voice.
SpcEffect1BVoice6:
  db $17 ; Inactive voice.
SpcEffect1BVoice5:
  db $17 ; Inactive voice.
SpcEffect1BVoice4:
  db $17 ; Inactive voice.
SpcEffect1BVoice3:
  db $17 ; Inactive voice.
SpcEffect1BVoice2:
  db $17 ; Inactive voice.
SpcEffect1BVoice1:
  db $05, $02, $AA, $06, $FF, $07, $78, $08, $14, $09, $02, $0B
  db $01, $01, $03, $EE, $01, $EE, $17
SpcEffect1BVoice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $1CD0.
SpcEffect1CHeader:
  db $02 ; Effect priority.
  db ((SpcEffect1CVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1CVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1CVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1CVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1CVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1CVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1CVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1CVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1CVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1CVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1CVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1CVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1CVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1CVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1CVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1CVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect1CVoice7:
  db $17 ; Inactive voice.
SpcEffect1CVoice6:
  db $17 ; Inactive voice.
SpcEffect1CVoice5:
  db $17 ; Inactive voice.
SpcEffect1CVoice4:
  db $17 ; Inactive voice.
SpcEffect1CVoice3:
  db $17 ; Inactive voice.
SpcEffect1CVoice2:
  db $17 ; Inactive voice.
SpcEffect1CVoice1:
  db $0C, $0A, $04, $08, $05, $03, $6D, $07, $5F, $1D, $18, $1A
  db $00, $03, $1A, $02, $3C, $06, $14, $08, $09, $09, $05, $2A
  db $C0, $E0, $17
SpcEffect1CVoice0:
  db $16, $1C, $E9, $17

; Effect header uploaded to ARAM $1D06.
SpcEffect1DHeader:
  db $00 ; Reset music from this header.
  db ((SpcEffect1DVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1DVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1DVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1DVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1DVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1DVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1DVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1DVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1DVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1DVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1DVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1DVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1DVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1DVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1DVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1DVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect1DVoice7:
  db $19, $73, $1B, $00, $00, $05, $01, $C7, $09, $02, $18, $FB
  db $04, $08, $06, $FF, $07, $41, $08, $03, $0B, $03, $71, $6D
  db $68, $8F, $6C, $68, $8D, $6A, $86, $80, $07, $64, $98, $99
  db $17
SpcEffect1DVoice6:
  db $09, $01, $18, $0A, $16, $1D, $23, $17
SpcEffect1DVoice5:
  db $06, $C8, $07, $6E, $08, $08, $09, $01, $18, $FB, $03, $AD
  db $02, $8D, $01, $AD, $01, $6D, $07, $7F, $80, $61, $60, $61
  db $60, $17
SpcEffect1DVoice4:
  db $1C, $01, $09, $03, $08, $0F, $1D, $1F, $06, $FF, $80, $18
  db $F1, $07, $3C, $03, $68, $80, $68, $02, $80, $02, $86, $80
  db $68, $60, $68, $60, $17
SpcEffect1DVoice3:
  db $1C, $01, $18, $14, $09, $03, $08, $0F, $1D, $1F, $06, $FF
  db $80, $07, $32, $03, $6D, $80, $6C, $02, $80, $02, $8A, $1C
  db $01, $80, $6C, $60, $6D, $60, $17
SpcEffect1DVoice2:
  db $1C, $01, $09, $03, $08, $0F, $1D, $1F, $06, $FF, $80, $18
  db $05, $07, $28, $03, $71, $80, $6F, $02, $80, $02, $8D, $80
  db $6F, $60, $71, $60, $17
SpcEffect1DVoice1:
  db $1C, $01, $09, $01, $06, $FF, $07, $7F, $08, $04, $18, $EC
  db $03, $94, $18, $19, $07, $64, $59, $59, $59, $59, $07, $7F
  db $18, $EC, $94, $07, $64, $18, $19, $59, $59, $18, $EC, $07
  db $7F, $94, $18, $19, $07, $64, $99, $59, $59, $59, $59, $59
  db $59, $18, $23, $07, $7F, $99, $99, $17
SpcEffect1DVoice0:
  db $A0, $A0, $A0, $07, $00, $06, $FF, $07, $28, $08, $02, $09
  db $01, $18, $E2, $80, $03, $92, $94, $17

; Effect header uploaded to ARAM $1E03.
SpcEffect1EHeader:
  db $02 ; Effect priority.
  db ((SpcEffect1EVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1EVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1EVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1EVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1EVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1EVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1EVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1EVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1EVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1EVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1EVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1EVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1EVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1EVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1EVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1EVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect1EVoice7:
  db $17 ; Inactive voice.
SpcEffect1EVoice6:
  db $17 ; Inactive voice.
SpcEffect1EVoice5:
  db $17 ; Inactive voice.
SpcEffect1EVoice4:
  db $17 ; Inactive voice.
SpcEffect1EVoice3:
  db $17 ; Inactive voice.
SpcEffect1EVoice2:
  db $1C, $01, $05, $01, $EB, $06, $C8, $07, $23, $08, $0B, $09
  db $04, $18, $F8, $7D, $03, $68, $1A, $00, $02, $1A, $02, $78
  db $AD, $17
SpcEffect1EVoice1:
  db $1C, $01, $05, $01, $EB, $06, $C8, $07, $32, $08, $0B, $09
  db $04, $18, $16, $79, $7D, $1A, $00, $02, $1A, $02, $78, $03
  db $A8, $17
SpcEffect1EVoice0:
  db $1C, $01, $05, $01, $EB, $06, $C8, $07, $3C, $08, $0B, $09
  db $04, $54, $74, $79, $1A, $00, $02, $1A, $02, $64, $BD, $17

; Effect header uploaded to ARAM $1E65.
SpcEffect1FHeader:
  db $00 ; Reset music from this header.
  db ((SpcEffect1FVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1FVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1FVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1FVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1FVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1FVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1FVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1FVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1FVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1FVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1FVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1FVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1FVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1FVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect1FVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect1FVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect1FVoice7:
  db $19, $6E, $1B, $00, $01, $05, $03, $00, $09, $03, $06, $FF
  db $07, $69, $08, $04, $B2, $BA, $02, $52, $02, $52, $02, $52
  db $02, $52, $02, $52, $40, $9A, $92, $80, $92, $9A, $92, $02
  db $52, $02, $52, $02, $52, $02, $52, $72, $9A, $92, $1B, $00
  db $00, $1C, $01, $B2, $02, $BA, $02, $5A, $02, $5A, $02, $5A
  db $02, $5A, $02, $5A, $02, $5A, $02, $5A, $02, $5A, $92, $17
SpcEffect1FVoice6:
  db $09, $05, $18, $B0, $07, $23, $06, $FF, $08, $0F, $1D, $1F
  db $1C, $01, $91, $80, $91, $80, $72, $60, $71, $60, $72, $60
  db $94, $80, $94, $80, $94, $93, $80, $92, $80, $07, $19, $A0
  db $99, $A0, $02, $B7, $99, $17
SpcEffect1FVoice5:
  db $06, $FF, $07, $28, $08, $0F, $09, $05, $18, $3C, $1D, $1F
  db $1C, $01, $60, $91, $80, $91, $80, $72, $60, $71, $60, $72
  db $60, $94, $80, $94, $80, $94, $93, $80, $92, $60, $A0, $07
  db $37, $94, $A0, $02, $B2, $94, $17
SpcEffect1FVoice4:
  db $06, $FF, $07, $2D, $08, $0F, $09, $05, $1D, $1F, $1C, $01
  db $8D, $80, $8D, $80, $6F, $60, $6D, $60, $6F, $60, $91, $80
  db $91, $80, $91, $90, $80, $8F, $80, $07, $3C, $A0, $91, $A0
  db $02, $AF, $91, $17
SpcEffect1FVoice3:
  db $09, $04, $07, $32, $06, $FF, $08, $0F, $1D, $1F, $1C, $01
  db $91, $80, $91, $80, $72, $60, $71, $60, $72, $60, $94, $80
  db $94, $80, $94, $93, $80, $92, $80, $A0, $99, $A0, $02, $B7
  db $99, $17
SpcEffect1FVoice2:
  db $06, $FF, $07, $69, $08, $11, $09, $03, $1D, $1F, $81, $80
  db $81, $A0, $02, $83, $02, $80, $80, $85, $80, $85, $84, $80
  db $83, $80, $A0, $81, $A0, $02, $A1, $81, $17
SpcEffect1FVoice1:
  db $06, $FF, $07, $5A, $08, $03, $09, $03, $18, $3C, $03, $B7
  db $B7, $18, $BA, $90, $90, $90, $18, $3C, $B7, $97, $97, $97
  db $18, $BA, $B0, $B0, $17
SpcEffect1FVoice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $1FA0.
SpcEffect20Header:
  db $00 ; Reset music from this header.
  db ((SpcEffect20Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect20Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect20Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect20Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect20Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect20Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect20Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect20Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect20Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect20Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect20Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect20Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect20Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect20Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect20Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect20Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect20Voice7:
  db $05, $02, $49, $0A, $FC, $1B, $01, $01, $1D, $1F, $1C, $01
  db $06, $A0, $07, $41, $08, $0C, $09, $04, $A0, $04, $00, $77
  db $60, $77, $72, $97, $92, $9D, $92, $9B, $92, $0E, $02, $1F
  db $C6, $7B, $79, $60, $78, $60, $77, $60, $76, $60, $75, $60
  db $74, $05, $02, $86, $95, $94, $04, $00, $7A, $60, $7A, $75
  db $9A, $95, $03, $88, $03, $95, $9E, $95, $0E, $02, $1F, $E7
  db $7E, $7C, $60, $7B, $60, $7A, $60, $79, $60, $78, $60, $77
  db $98, $97, $7D, $60, $7D, $60, $7D, $03, $69, $8B, $68, $60
  db $68, $60, $68, $6C, $8E, $6B, $60, $6B, $60, $6B, $6F, $91
  db $6E, $60, $6E, $60, $6E, $72, $94, $05, $02, $AA, $6B, $60
  db $6B, $60, $6B, $6F, $91, $6E, $60, $6E, $60, $6E, $72, $94
  db $71, $60, $71, $60, $71, $75, $97, $74, $60, $74, $60, $05
  db $02, $66, $74, $77, $09, $04, $8E, $68, $67, $66, $65, $64
  db $63, $62, $61, $02, $80, $03, $74, $77, $78, $7B, $60, $17
SpcEffect20Voice6:
  db $A0, $1C, $01, $18, $2D, $06, $50, $07, $28, $1D, $17, $08
  db $0E, $09, $03, $03, $8B, $86, $8F, $66, $8B, $6B, $86, $91
  db $86, $8B, $86, $8F, $66, $8B, $66, $6F, $70, $92, $86, $8B
  db $86, $8F, $66, $8B, $6B, $86, $91, $86, $6F, $6D, $60, $6C
  db $60, $6B, $60, $6A, $60, $69, $60, $68, $89, $88, $8E, $89
  db $92, $69, $8E, $6E, $89, $94, $89, $8E, $89, $92, $69, $8E
  db $69, $72, $73, $95, $89, $8E, $89, $92, $69, $8E, $6E, $89
  db $94, $89, $72, $70, $60, $6F, $60, $6E, $60, $6D, $60, $6C
  db $60, $6B, $8C, $8B, $A0, $65, $69, $8B, $A0, $68, $6C, $8E
  db $A0, $6B, $6F, $91, $A0, $6E, $72, $94, $A0, $6B, $6F, $91
  db $A0, $6E, $72, $94, $A0, $71, $75, $97, $A0, $74, $77, $09
  db $04, $8E, $65, $64, $63, $62, $61, $03, $78, $77, $76, $02
  db $80, $77, $7A, $7B, $7F, $60, $17
SpcEffect20Voice5:
  db $A0, $1C, $01, $18, $D3, $0C, $FF, $1D, $15, $0B, $03, $06
  db $78, $07, $2D, $08, $03, $09, $02, $03, $8B, $86, $8F, $66
  db $8B, $6B, $86, $91, $86, $8B, $86, $8F, $66, $8B, $66, $6F
  db $70, $92, $86, $8B, $86, $8F, $66, $8B, $6B, $86, $91, $86
  db $6F, $6D, $60, $6C, $60, $6B, $60, $6A, $60, $69, $60, $68
  db $89, $88, $8E, $89, $92, $69, $8E, $6E, $89, $94, $89, $8E
  db $89, $92, $69, $8E, $69, $72, $73, $95, $89, $8E, $89, $92
  db $69, $8E, $6E, $89, $94, $89, $72, $70, $60, $6F, $60, $6E
  db $60, $6D, $60, $6C, $60, $6B, $8C, $8B, $A0, $65, $69, $8B
  db $A0, $68, $6C, $8E, $A0, $6B, $6F, $91, $A0, $6E, $72, $94
  db $A0, $6B, $6F, $91, $A0, $6E, $72, $94, $A0, $71, $75, $97
  db $A0, $74, $77, $09, $03, $8E, $65, $64, $63, $62, $61, $03
  db $78, $77, $76, $02, $80, $77, $7A, $7B, $7F, $60, $17
SpcEffect20Voice4:
  db $A0, $04, $00, $06, $C8, $07, $4B, $08, $11, $09, $03, $8B
  db $86, $8B, $66, $6B, $60, $6B, $86, $8B, $86, $0E, $02, $21
  db $8C, $AF, $AE, $AD, $AC, $04, $00, $8E, $89, $8E, $69, $6E
  db $60, $6E, $89, $8E, $89, $0E, $02, $21, $A8, $B2, $B1, $B0
  db $AF, $85, $89, $65, $02, $8B, $88, $8C, $68, $02, $8E, $04
  db $00, $8B, $8F, $6B, $02, $91, $8E, $92, $6E, $02, $94, $0E
  db $02, $21, $C6, $74, $73, $72, $71, $70, $6F, $6E, $6D, $02
  db $80, $68, $6B, $6E, $6F, $60, $17
SpcEffect20Voice3:
  db $1D, $19, $06, $C8, $07, $7F, $08, $04, $09, $02, $7E, $7E
  db $7E, $7E, $04, $00, $07, $55, $04, $00, $97, $97, $BE, $0E
  db $05, $21, $F8, $18, $32, $03, $6C, $6C, $8C, $18, $19, $6A
  db $6A, $8A, $18, $E7, $68, $68, $88, $18, $CE, $66, $66, $86
  db $18, $00, $0F, $01, $21, $F4, $04, $00, $97, $97, $BE, $0E
  db $07, $22, $1C, $18, $32, $03, $6C, $6C, $18, $19, $6A, $6A
  db $18, $E7, $68, $68, $18, $CE, $66, $A6, $18, $00, $66, $66
  db $66, $86, $17
SpcEffect20Voice2:
  db $17 ; Inactive voice.
SpcEffect20Voice1:
  db $17 ; Inactive voice.
SpcEffect20Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $2240.
SpcEffect21Header:
  db $00 ; Reset music from this header.
  db ((SpcEffect21Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect21Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect21Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect21Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect21Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect21Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect21Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect21Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect21Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect21Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect21Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect21Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect21Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect21Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect21Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect21Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect21Voice7:
  db $0C, $DA, $05, $01, $74, $18, $32, $1B, $01, $00, $1C, $01
  db $06, $BE, $1D, $10, $07, $32, $08, $09, $09, $03, $0C, $E7
  db $9E, $0C, $C4, $03, $8D, $0C, $D8, $8C, $AA, $0C, $E7, $A8
  db $86, $0C, $D3, $8F, $8C, $0C, $F1, $88, $0C, $D3, $8F, $0C
  db $F1, $48, $0C, $DD, $4D, $0C, $E7, $01, $B1, $02, $01, $91
  db $17
SpcEffect21Voice6:
  db $06, $BE, $1C, $01, $18, $CE, $1D, $10, $07, $46, $08, $09
  db $09, $03, $02, $B2, $D1, $8D, $AF, $AF, $01, $51, $54, $0C
  db $D3, $B9, $02, $01, $99, $17
SpcEffect21Voice5:
  db $18, $E7, $06, $BE, $1C, $01, $1D, $10, $07, $41, $08, $09
  db $09, $03, $02, $B6, $D4, $92, $B2, $B4, $D4, $17
SpcEffect21Voice4:
  db $06, $BE, $18, $19, $1D, $10, $1C, $01, $07, $37, $08, $09
  db $09, $03, $02, $B9, $01, $D9, $01, $99, $B6, $B8, $0C, $D8
  db $D9, $17
SpcEffect21Voice3:
  db $06, $BE, $1D, $10, $1C, $01, $07, $3C, $08, $09, $09, $03
  db $02, $B2, $B9, $B4, $96, $BB, $BB, $CD, $17
SpcEffect21Voice2:
  db $17 ; Inactive voice.
SpcEffect21Voice1:
  db $17 ; Inactive voice.
SpcEffect21Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $22F4.
SpcEffect22Header:
  db $00 ; Reset music from this header.
  db ((SpcEffect22Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect22Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect22Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect22Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect22Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect22Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect22Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect22Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect22Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect22Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect22Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect22Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect22Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect22Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect22Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect22Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect22Voice7:
  db $19, $78, $0A, $FF, $1B, $00, $00, $1C, $01, $18, $DD, $1D
  db $1F, $05, $02, $00, $06, $FF, $07, $46, $08, $08, $09, $04
  db $02, $BB, $02, $BD, $18, $D3, $02, $9F, $07, $28, $7B, $7D
  db $7F, $03, $68, $60, $6A, $60, $EC, $17
SpcEffect22Voice6:
  db $1C, $01, $18, $F1, $1D, $1F, $06, $FF, $08, $08, $09, $04
  db $07, $41, $60, $01, $B8, $01, $78, $60, $01, $B9, $01, $79
  db $60, $18, $D3, $9B, $20, $18, $2D, $07, $28, $7B, $7D, $7F
  db $03, $68, $60, $6A, $60, $EC, $17
SpcEffect22Voice5:
  db $1C, $01, $18, $FC, $1D, $1F, $06, $FF, $08, $08, $09, $04
  db $07, $3C, $80, $B4, $80, $B4, $80, $18, $D3, $76, $18, $EC
  db $07, $32, $78, $79, $7B, $7D, $60, $7F, $60, $03, $E8, $17
SpcEffect22Voice4:
  db $1C, $01, $18, $0A, $1D, $1F, $06, $FF, $08, $08, $09, $04
  db $07, $3C, $02, $80, $02, $9B, $02, $80, $02, $9D, $18, $2D
  db $40, $80, $02, $56, $18, $14, $07, $32, $78, $79, $7B, $7D
  db $60, $7F, $60, $03, $E8, $17
SpcEffect22Voice3:
  db $1C, $01, $18, $14, $1D, $1F, $06, $FF, $08, $08, $09, $04
  db $07, $41, $A0, $03, $88, $A0, $88, $02, $60, $18, $2D, $02
  db $63, $09, $03, $18, $00, $63, $65, $67, $68, $60, $6A, $60
  db $EC, $17
SpcEffect22Voice2:
  db $1C, $01, $18, $28, $1D, $1F, $06, $FF, $08, $08, $09, $04
  db $07, $46, $A0, $60, $03, $6C, $A0, $60, $6D, $40, $18, $2D
  db $01, $87, $01, $47, $17
SpcEffect22Voice1:
  db $06, $FF, $08, $04, $09, $03, $1C, $01, $04, $00, $07, $7F
  db $91, $07, $64, $91, $71, $71, $0E, $01, $23, $F5, $07, $7F
  db $91, $71, $71, $71, $71, $1D, $1F, $08, $08, $07, $32, $7D
  db $60, $7F, $60, $03, $E8, $17
SpcEffect22Voice0:
  db $06, $FF, $07, $6E, $08, $08, $09, $03, $88, $8C, $8F, $88
  db $8D, $91, $0C, $3C, $02, $8A, $6C, $6D, $6F, $07, $5F, $0C
  db $00, $71, $60, $73, $60, $F4, $17

; Effect header uploaded to ARAM $2436.
SpcEffect23Header:
  db $00 ; Reset music from this header.
  db ((SpcEffect23Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect23Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect23Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect23Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect23Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect23Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect23Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect23Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect23Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect23Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect23Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect23Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect23Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect23Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect23Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect23Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect23Voice7:
  db $05, $01, $69, $1B, $00, $01, $18, $C4, $07, $1E, $09, $04
  db $04, $20, $06, $DC, $1D, $1F, $08, $0F, $04, $20, $1C, $01
  db $99, $79, $60, $77, $60, $0E, $01, $24, $5B, $04, $20, $9A
  db $7A, $60, $79, $60, $0F, $01, $24, $68, $05, $01, $4C, $9A
  db $60, $7A, $05, $01, $24, $99, $05, $01, $11, $9A, $60, $7A
  db $05, $00, $F0, $99, $05, $01, $11, $1B, $00, $00, $00, $DC
  db $17
SpcEffect23Voice6:
  db $0C, $F1, $18, $4B, $40, $07, $23, $09, $04, $16, $24, $53
  db $17
SpcEffect23Voice5:
  db $18, $28, $06, $DC, $1D, $1F, $07, $32, $08, $0F, $09, $04
  db $04, $20, $1C, $01, $95, $75, $60, $74, $60, $0E, $01, $24
  db $A9, $04, $20, $95, $75, $60, $75, $60, $0F, $01, $24, $B6
  db $04, $20, $97, $60, $77, $95, $10, $01, $24, $C1, $00, $D7
  db $17
SpcEffect23Voice4:
  db $18, $E2, $06, $DC, $1D, $1F, $07, $3C, $08, $0F, $09, $04
  db $04, $20, $1C, $01, $90, $70, $60, $70, $60, $0E, $01, $24
  db $DA, $04, $20, $92, $72, $60, $70, $60, $0F, $01, $24, $E7
  db $04, $20, $92, $60, $72, $90, $10, $01, $24, $F2, $00, $D4
  db $17
SpcEffect23Voice3:
  db $18, $FB, $06, $FF, $07, $69, $08, $11, $09, $02, $0D, $3C
  db $1A, $01, $14, $1A, $02, $64, $01, $47, $0D, $00, $A9, $49
  db $02, $01, $89, $0D, $3C, $01, $49, $0D, $00, $AB, $4B, $02
  db $01, $8B, $0D, $3C, $01, $4C, $0D, $00, $AE, $4E, $02, $01
  db $8E, $0D, $3C, $01, $4E, $0D, $00, $01, $F0, $17
SpcEffect23Voice2:
  db $1C, $01, $08, $04, $09, $03, $04, $20, $07, $7F, $91, $07
  db $6E, $71, $71, $91, $91, $07, $78, $91, $07, $7F, $91, $0E
  db $02, $25, $3F, $00, $51, $07, $50, $51, $07, $46, $51, $07
  db $3C, $51, $07, $32, $51, $07, $2D, $04, $00, $51, $0F, $07
  db $25, $64, $07, $32, $51, $07, $3C, $51, $07, $46, $51, $07
  db $50, $51, $07, $64, $51, $07, $7F, $91, $17
SpcEffect23Voice1:
  db $18, $0A, $09, $03, $07, $2D, $16, $24, $53, $17
SpcEffect23Voice0:
  db $1C, $01, $06, $FF, $07, $14, $08, $03, $09, $04, $04, $20
  db $18, $92, $73, $18, $C4, $75, $18, $F1, $77, $18, $0F, $78
  db $18, $3C, $7A, $18, $6E, $7C, $0E, $01, $25, $92, $04, $20
  db $18, $92, $73, $18, $C4, $77, $18, $F1, $78, $18, $0F, $7A
  db $18, $3C, $7C, $18, $6E, $7D, $0F, $01, $25, $AA, $04, $20
  db $18, $92, $75, $18, $C4, $77, $18, $F1, $78, $18, $0F, $7A
  db $18, $3C, $7C, $18, $6E, $7D, $10, $01, $25, $C2, $04, $00
  db $18, $CE, $5A, $18, $32, $5A, $11, $08, $25, $DA, $17

; Effect header uploaded to ARAM $25E7.
SpcEffect24Header:
  db $00 ; Reset music from this header.
  db ((SpcEffect24Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect24Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect24Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect24Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect24Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect24Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect24Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect24Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect24Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect24Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect24Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect24Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect24Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect24Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect24Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect24Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect24Voice7:
  db $1B, $00, $00, $05, $01, $55, $06, $FF, $08, $04, $09, $01
  db $07, $64, $04, $08, $8B, $92, $8B, $92, $8B, $92, $8B, $92
  db $8B, $92, $8B, $92, $8B, $92, $8B, $00, $92, $72, $00, $8B
  db $92, $8B, $92, $8B, $92, $8B, $92, $8B, $92, $8B, $00, $92
  db $07, $46, $72, $07, $64, $00, $8B, $00, $92, $07, $46, $72
  db $07, $64, $00, $8B, $92, $8B, $92, $8B, $92, $8B, $92, $8B
  db $00, $92, $07, $46, $72, $07, $64, $00, $8B, $92, $8B, $00
  db $92, $07, $46, $72, $07, $64, $00, $8B, $92, $8B, $92, $8B
  db $92, $8B, $92, $8B, $92, $8B, $92, $16, $26, $06, $17
SpcEffect24Voice6:
  db $1D, $1A, $06, $C8, $07, $5A, $18, $EC, $0C, $0A, $08, $08
  db $09, $02, $04, $00, $91, $89, $8A, $8C, $8A, $8E, $8F, $90
  db $91, $95, $96, $98, $96, $8E, $8F, $90, $16, $26, $71, $17
SpcEffect24Voice5:
  db $1C, $01, $06, $FF, $08, $04, $09, $03, $07, $41, $04, $00
  db $18, $BA, $9F, $18, $FB, $03, $AB, $18, $37, $00, $8F, $6F
  db $16, $26, $91, $17
SpcEffect24Voice4:
  db $0C, $0A, $1C, $01, $1D, $14, $08, $12, $09, $03, $07, $37
  db $04, $00, $04, $00, $06, $78, $80, $00, $03, $69, $60, $69
  db $80, $68, $00, $69, $60, $67, $80, $00, $40, $00, $67, $60
  db $00, $66, $00, $67, $60, $07, $50, $03, $78, $60, $07, $37
  db $03, $69, $60, $07, $50, $00, $03, $98, $07, $37, $00, $03
  db $6A, $60, $07, $50, $00, $03, $78, $07, $37, $00, $03, $6C
  db $60, $6A, $60, $69, $60, $67, $60, $80, $00, $69, $60, $69
  db $80, $68, $00, $69, $60, $67, $80, $00, $40, $00, $67, $60
  db $00, $66, $00, $67, $60, $02, $89, $02, $87, $06, $FF, $02
  db $A5, $A0, $0E, $01, $26, $B1, $E0, $16, $26, $AF, $17
SpcEffect24Voice3:
  db $1C, $01, $1D, $14, $08, $12, $09, $03, $18, $E7, $07, $2D
  db $04, $00, $04, $00, $06, $78, $80, $00, $03, $6C, $60, $6C
  db $80, $6B, $00, $6C, $60, $6A, $80, $00, $40, $00, $6A, $60
  db $00, $69, $00, $6A, $60, $07, $50, $03, $78, $60, $07, $2D
  db $03, $6C, $60, $18, $28, $07, $50, $00, $03, $98, $18, $E7
  db $07, $2D, $00, $03, $6E, $60, $18, $0F, $07, $50, $00, $03
  db $78, $18, $E7, $07, $2D, $00, $03, $70, $60, $6E, $60, $6C
  db $60, $6A, $60, $80, $00, $6C, $60, $6C, $80, $6B, $00, $6C
  db $60, $6A, $80, $00, $40, $00, $6A, $60, $00, $69, $00, $6A
  db $60, $02, $8C, $02, $8A, $06, $FF, $02, $A9, $A0, $0E, $01
  db $27, $28, $E0, $16, $27, $26, $17
SpcEffect24Voice2:
  db $1C, $01, $1D, $14, $08, $12, $09, $03, $18, $21, $07, $28
  db $04, $00, $04, $00, $E0, $E0, $06, $78, $80, $00, $03, $71
  db $60, $71, $80, $70, $00, $71, $60, $70, $80, $00, $40, $00
  db $70, $60, $00, $6E, $00, $70, $60, $02, $91, $02, $90, $06
  db $FF, $02, $AC, $A0, $0E, $01, $27, $A7, $E0, $16, $27, $A5
  db $17
SpcEffect24Voice1:
  db $0C, $FB, $1C, $01, $1D, $14, $08, $12, $09, $04, $07, $19
  db $04, $00, $04, $00, $18, $FB, $06, $78, $80, $00, $03, $69
  db $60, $69, $80, $68, $00, $69, $60, $67, $80, $00, $40, $00
  db $67, $60, $00, $66, $00, $67, $60, $18, $0A, $07, $64, $03
  db $78, $60, $07, $1E, $03, $69, $60, $07, $64, $18, $C4, $00
  db $03, $98, $07, $1E, $00, $03, $6A, $60, $07, $64, $18, $50
  db $00, $03, $78, $07, $1E, $18, $14, $00, $03, $6C, $60, $6A
  db $60, $69, $60, $67, $60, $07, $19, $80, $18, $FB, $00, $69
  db $60, $69, $80, $68, $00, $69, $60, $67, $80, $00, $40, $00
  db $67, $60, $00, $66, $00, $67, $60, $02, $89, $02, $87, $06
  db $FF, $02, $A5, $A0, $0E, $01, $27, $E4, $E0, $16, $27, $E2
  db $17
SpcEffect24Voice0:
  db $1D, $1A, $1A, $00, $02, $1A, $02, $78, $06, $C8, $07, $5A
  db $18, $14, $0C, $F6, $08, $08, $09, $02, $04, $00, $91, $89
  db $8A, $8C, $8A, $8E, $8F, $90, $91, $95, $96, $98, $96, $8E
  db $8F, $90, $16, $28, $6F, $17

; Effect header uploaded to ARAM $2885.
SpcEffect25Header:
  db $00 ; Reset music from this header.
  db ((SpcEffect25Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect25Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect25Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect25Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect25Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect25Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect25Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect25Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect25Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect25Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect25Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect25Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect25Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect25Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect25Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect25Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect25Voice7:
  db $05, $02, $49, $1B, $02, $01, $1C, $01, $06, $C8, $07, $37
  db $08, $0F, $09, $02, $03, $58, $56, $55, $53, $51, $4F, $4E
  db $4C, $04, $08, $04, $08, $04, $08, $18, $14, $6C, $60, $03
  db $78, $60, $03, $98, $6C, $03, $78, $60, $03, $6C, $60, $76
  db $75, $73, $6C, $75, $18, $EC, $6A, $60, $03, $76, $60, $03
  db $96, $6A, $03, $76, $60, $03, $6A, $60, $76, $71, $12, $08
  db $28, $E7, $6F, $6E, $6F, $0E, $01, $28, $B3, $73, $75, $76
  db $0F, $02, $28, $B1, $16, $28, $AF, $17
SpcEffect25Voice6:
  db $06, $78, $1C, $01, $18, $D3, $07, $46, $0B, $03, $1D, $14
  db $08, $03, $09, $02, $A0, $04, $08, $04, $08, $04, $08, $8C
  db $8C, $02, $87, $8C, $8C, $6C, $A7, $8A, $8A, $02, $85, $8A
  db $8A, $6A, $A5, $0E, $01, $29, $07, $0F, $02, $29, $05, $16
  db $29, $03, $17
SpcEffect25Voice5:
  db $06, $C8, $18, $F6, $07, $46, $08, $11, $09, $03, $A0, $04
  db $00, $04, $00, $04, $00, $8C, $8C, $93, $95, $96, $98, $8C
  db $01, $8A, $01, $8A, $8A, $8E, $8F, $91, $96, $80, $98, $0E
  db $01, $29, $34, $0F, $02, $29, $32, $16, $29, $30, $17
SpcEffect25Voice4:
  db $1D, $18, $06, $C8, $07, $55, $08, $04, $09, $02, $7E, $7E
  db $7E, $7E, $04, $00, $04, $00, $04, $00, $97, $77, $77, $7E
  db $77, $60, $77, $77, $60, $97, $7E, $97, $77, $97, $77, $77
  db $7E, $97, $77, $97, $97, $7E, $7E, $7E, $7E, $0E, $01, $29
  db $66, $0F, $02, $29, $64, $16, $29, $62, $17
SpcEffect25Voice3:
  db $06, $64, $1C, $01, $18, $23, $07, $19, $1D, $17, $08, $0E
  db $09, $05, $A0, $04, $00, $04, $00, $04, $00, $8C, $8C, $93
  db $95, $96, $98, $8C, $01, $8A, $01, $8A, $8A, $8E, $8F, $91
  db $96, $80, $98, $0E, $01, $29, $A0, $0F, $02, $29, $9E, $16
  db $29, $9C, $17
SpcEffect25Voice2:
  db $17 ; Inactive voice.
SpcEffect25Voice1:
  db $17 ; Inactive voice.
SpcEffect25Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $29C3.
SpcEffect26Header:
  db $00 ; Reset music from this header.
  db ((SpcEffect26Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect26Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect26Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect26Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect26Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect26Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect26Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect26Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect26Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect26Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect26Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect26Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect26Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect26Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect26Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect26Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect26Voice7:
  db $05, $02, $49, $0A, $FC, $04, $28, $1B, $00, $00, $1C, $01
  db $06, $A0, $07, $37, $08, $0C, $09, $03, $A8, $8A, $B2, $91
  db $B2, $91, $A0, $01, $92, $01, $B2, $92, $B3, $00, $94, $80
  db $09, $03, $00, $98, $09, $04, $8D, $A0, $09, $05, $03, $A8
  db $8A, $B2, $91, $B2, $91, $A0, $01, $92, $01, $B2, $92, $B1
  db $00, $8D, $80, $4E, $01, $8F, $02, $01, $6F, $00, $80, $A8
  db $8A, $B2, $91, $B2, $91, $A0, $01, $92, $01, $B2, $92, $B3
  db $00, $94, $07, $19, $80, $00, $03, $8C, $8D, $07, $37, $80
  db $01, $81, $01, $A1, $81, $03, $B6, $94, $B1, $8F, $AD, $8A
  db $A8, $8C, $A0, $8D, $A0, $00, $AE, $00, $8F, $16, $29, $D9
  db $17
SpcEffect26Voice6:
  db $04, $20, $18, $05, $1D, $18, $1C, $01, $06, $78, $07, $28
  db $08, $06, $09, $03, $04, $20, $BD, $9D, $00, $BD, $B8, $00
  db $BB, $9D, $00, $E0, $0E, $02, $2A, $5D, $00, $BD, $9D, $00
  db $BD, $BB, $BC, $00, $A0, $9D, $A0, $9E, $A0, $00, $BF, $00
  db $9F, $16, $2A, $4D, $17
SpcEffect26Voice5:
  db $04, $28, $18, $D3, $1D, $18, $1C, $01, $06, $78, $07, $23
  db $08, $06, $09, $03, $04, $28, $A8, $88, $00, $A8, $03, $B8
  db $00, $BE, $03, $88, $00, $E0, $0E, $02, $2A, $92, $00, $A8
  db $88, $00, $A8, $A6, $A7, $00, $A0, $89, $A0, $8A, $A0, $00
  db $AB, $00, $8C, $16, $2A, $82, $17
SpcEffect26Voice4:
  db $18, $2D, $1D, $18, $1C, $01, $06, $78, $07, $1E, $08, $06
  db $09, $03, $04, $28, $04, $28, $AD, $8D, $00, $AD, $AA, $00
  db $AC, $8D, $00, $E0, $0E, $02, $2A, $C9, $00, $AD, $8D, $00
  db $AD, $AA, $AB, $00, $A0, $8C, $A0, $8D, $A0, $00, $AE, $00
  db $8F, $16, $2A, $C7, $17
SpcEffect26Voice3:
  db $04, $00, $04, $00, $18, $FB, $06, $C8, $07, $4B, $08, $11
  db $09, $02, $A8, $A8, $AC, $00, $AC, $01, $8D, $01, $AD, $8D
  db $AF, $91, $A8, $88, $AA, $8C, $12, $20, $2B, $2C, $00, $A8
  db $A8, $AC, $00, $AC, $01, $8D, $01, $AD, $00, $50, $01, $91
  db $02, $01, $71, $00, $B2, $80, $00, $B3, $00, $94, $0E, $01
  db $2A, $F0, $AD, $8D, $00, $B1, $B2, $B3, $00, $B4, $94, $A0
  db $94, $A0, $00, $B4, $00, $94, $16
  db $2A, $EE, $17
SpcEffect26Voice2:
  db $0B, $04, $04, $00, $04, $00, $06, $FF, $08, $04, $07, $73
  db $09, $02, $B4, $00, $BB, $94, $00, $B4, $BB, $0E, $02, $2B
  db $44, $B4, $00, $BB, $94, $94, $9B, $94, $00, $BB, $04, $00
  db $B4, $00, $BB, $94, $00, $B4, $BB, $0E, $01, $2B, $62, $B4
  db $00, $BB, $94, $00, $B4, $00, $99, $96, $92, $BB, $B4, $9B
  db $B4, $9B, $00, $B4, $00, $9B, $16, $2B, $42, $17
SpcEffect26Voice1:
  db $17 ; Inactive voice.
SpcEffect26Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $2B88.
SpcEffect27Header:
  db $00 ; Reset music from this header.
  db ((SpcEffect27Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect27Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect27Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect27Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect27Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect27Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect27Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect27Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect27Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect27Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect27Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect27Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect27Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect27Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect27Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect27Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect27Voice7:
  db $05, $01, $74, $04, $00, $0B, $02, $08, $04, $09, $03, $07
  db $7F, $51, $51, $07, $50, $51, $07, $46, $51, $07, $3C, $51
  db $07, $32, $51, $07, $2D, $04, $00, $51, $0F, $07, $2B, $B6
  db $07, $32, $51, $07, $3C, $51, $07, $46, $51, $07, $50, $51
  db $07, $64, $51, $07, $7F, $51, $51, $51, $51, $16, $2B, $9C
  db $17
SpcEffect27Voice6:
  db $17 ; Inactive voice.
SpcEffect27Voice5:
  db $17 ; Inactive voice.
SpcEffect27Voice4:
  db $17 ; Inactive voice.
SpcEffect27Voice3:
  db $17 ; Inactive voice.
SpcEffect27Voice2:
  db $17 ; Inactive voice.
SpcEffect27Voice1:
  db $17 ; Inactive voice.
SpcEffect27Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $2BDD.
SpcEffect28Header:
  db $02 ; Effect priority.
  db ((SpcEffect28Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect28Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect28Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect28Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect28Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect28Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect28Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect28Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect28Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect28Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect28Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect28Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect28Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect28Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect28Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect28Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect28Voice7:
  db $17 ; Inactive voice.
SpcEffect28Voice6:
  db $17 ; Inactive voice.
SpcEffect28Voice5:
  db $17 ; Inactive voice.
SpcEffect28Voice4:
  db $17 ; Inactive voice.
SpcEffect28Voice3:
  db $17 ; Inactive voice.
SpcEffect28Voice2:
  db $17 ; Inactive voice.
SpcEffect28Voice1:
  db $05, $01, $11, $06, $FF, $07, $7F, $08, $15, $09, $01, $0B
  db $FD, $03, $6F, $72, $17
SpcEffect28Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $2C06.
SpcEffect29Header:
  db $02 ; Effect priority.
  db ((SpcEffect29Voice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect29Voice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect29Voice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect29Voice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect29Voice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect29Voice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect29Voice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect29Voice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect29Voice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect29Voice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect29Voice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect29Voice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect29Voice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect29Voice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect29Voice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect29Voice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect29Voice7:
  db $17 ; Inactive voice.
SpcEffect29Voice6:
  db $17 ; Inactive voice.
SpcEffect29Voice5:
  db $17 ; Inactive voice.
SpcEffect29Voice4:
  db $17 ; Inactive voice.
SpcEffect29Voice3:
  db $17 ; Inactive voice.
SpcEffect29Voice2:
  db $17 ; Inactive voice.
SpcEffect29Voice1:
  db $05, $01, $C7, $06, $FF, $07, $7F, $08, $15, $09, $01, $03
  db $74, $70, $6D, $17
SpcEffect29Voice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $2C2E.
SpcEffect2AHeader:
  db $02 ; Effect priority.
  db ((SpcEffect2AVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2AVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2AVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2AVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2AVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2AVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2AVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2AVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2AVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2AVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2AVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2AVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2AVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2AVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2AVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2AVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect2AVoice7:
  db $17 ; Inactive voice.
SpcEffect2AVoice6:
  db $17 ; Inactive voice.
SpcEffect2AVoice5:
  db $17 ; Inactive voice.
SpcEffect2AVoice4:
  db $17 ; Inactive voice.
SpcEffect2AVoice3:
  db $17 ; Inactive voice.
SpcEffect2AVoice2:
  db $17 ; Inactive voice.
SpcEffect2AVoice1:
  db $05, $02, $2E, $06, $FF, $07, $7F, $08, $15, $09, $01, $03
  db $78, $73, $70, $17
SpcEffect2AVoice0:
  db $17 ; Inactive voice.

; Effect header uploaded to ARAM $2C56.
SpcEffect2BHeader:
  db $00 ; Reset music from this header.
  db ((SpcEffect2BVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2BVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2BVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2BVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2BVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2BVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2BVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2BVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2BVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2BVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2BVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2BVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2BVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2BVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2BVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2BVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect2BVoice7:
  db $0A, $FF, $1B, $00, $00, $1C, $01, $18, $DD, $1D, $1F, $05
  db $02, $00, $06, $FF, $07, $37, $08, $12, $09, $04, $02, $BB
  db $02, $BD, $18, $D3, $02, $9F, $07, $28, $7B, $7D, $7F, $03
  db $68, $60, $6A, $60, $1D, $10, $06, $50, $2C, $E0, $17
SpcEffect2BVoice6:
  db $1C, $01, $18, $F1, $1D, $1F, $06, $FF, $08, $12, $09, $04
  db $07, $23, $60, $01, $B8, $01, $78, $60, $01, $B9, $01, $79
  db $60, $18, $D3, $9B, $20, $18, $2D, $07, $1E, $7B, $7D, $7F
  db $03, $68, $60, $6A, $60, $1D, $10, $06, $50, $28, $E0, $17
SpcEffect2BVoice5:
  db $1C, $01, $18, $FC, $1D, $1F, $06, $FF, $08, $12, $09, $04
  db $07, $1E, $80, $B4, $80, $B4, $80, $18, $D3, $76, $18, $EC
  db $07, $28, $78, $79, $7B, $7D, $60, $7F, $60, $1D, $10, $06
  db $50, $34, $E0, $17
SpcEffect2BVoice4:
  db $1C, $01, $18, $0A, $1D, $1F, $06, $FF, $08, $12, $09, $04
  db $07, $1E, $02, $80, $02, $9B, $02, $80, $02, $9D, $18, $2D
  db $40, $80, $02, $56, $18, $14, $07, $28, $78, $79, $7B, $7D
  db $60, $7F, $60, $1D, $10, $06, $50, $38, $E0, $17
SpcEffect2BVoice3:
  db $1C, $01, $18, $14, $1D, $1F, $06, $FF, $08, $12, $09, $04
  db $07, $23, $A0, $03, $88, $A0, $88, $02, $60, $18, $2D, $63
  db $09, $03, $18, $00, $07, $2D, $63, $65, $67, $68, $60, $6A
  db $60, $1D, $10, $06, $50, $07, $32, $03, $34, $E0, $17
SpcEffect2BVoice2:
  db $1C, $01, $18, $28, $1D, $1F, $06, $FF, $08, $12, $09, $04
  db $07, $28, $A0, $60, $03, $6C, $A0, $60, $6D, $40, $18, $2D
  db $01, $87, $01, $47, $17
SpcEffect2BVoice1:
  db $06, $FF, $08, $04, $09, $03, $1C, $01, $04, $00, $07, $7F
  db $91, $07, $64, $91, $71, $71, $0E, $01, $2D, $70, $07, $7F
  db $91, $71, $71, $71, $71, $1D, $1F, $08, $08, $07, $32, $7D
  db $60, $7F, $60, $03, $E8, $17
SpcEffect2BVoice0:
  db $06, $FF, $07, $78, $08, $08, $09, $03, $88, $8C, $8F, $88
  db $8D, $91, $02, $8A, $6C, $6D, $6F, $71, $60, $73, $60, $1D
  db $14, $06, $50, $34, $E0, $17

; Effect header uploaded to ARAM $2DB0.
SpcEffect2CHeader:
  db $00 ; Reset music from this header.
  db ((SpcEffect2CVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2CVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2CVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2CVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2CVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2CVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2CVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2CVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2CVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2CVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2CVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2CVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2CVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2CVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2CVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2CVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect2CVoice7:
  db $0A, $FF, $1B, $00, $00, $1C, $01, $18, $DD, $1D, $1F, $05
  db $02, $16, $06, $FF, $07, $2D, $08, $06, $09, $04, $02, $BB
  db $02, $BD, $18, $D3, $02, $9F, $07, $19, $7B, $7D, $7F, $03
  db $68, $60, $6A, $60, $EC, $17
SpcEffect2CVoice6:
  db $1C, $01, $18, $F1, $1D, $1F, $06, $FF, $08, $06, $09, $04
  db $07, $23, $60, $01, $B8, $01, $78, $60, $01, $B9, $01, $79
  db $60, $18, $D3, $9B, $20, $18, $2D, $07, $19, $7B, $7D, $7F
  db $03, $68, $60, $6A, $60, $EC, $17
SpcEffect2CVoice5:
  db $1C, $01, $18, $FC, $1D, $1F, $06, $FF, $08, $06, $09, $04
  db $07, $28, $80, $B4, $80, $B4, $80, $18, $D3, $76, $18, $EC
  db $07, $1E, $78, $79, $7B, $7D, $60, $7F, $60, $03, $E8, $17
SpcEffect2CVoice4:
  db $1C, $01, $18, $0A, $1D, $1F, $06, $FF, $08, $06, $09, $04
  db $07, $28, $02, $80, $02, $9B, $02, $80, $02, $9D, $18, $2D
  db $40, $80, $02, $56, $18, $14, $07, $1E, $78, $79, $7B, $7D
  db $60, $7F, $60, $03, $E8, $17
SpcEffect2CVoice3:
  db $1C, $01, $18, $14, $1D, $1F, $06, $FF, $08, $06, $09, $04
  db $07, $23, $A0, $03, $88, $A0, $88, $02, $60, $18, $2D, $02
  db $63, $09, $03, $18, $00, $63, $65, $67, $68, $60, $6A, $60
  db $EC, $17
SpcEffect2CVoice2:
  db $1C, $01, $18, $28, $1D, $1F, $06, $FF, $08, $06, $09, $04
  db $07, $19, $A0, $60, $03, $6C, $A0, $60, $6D, $40, $18, $2D
  db $01, $87, $01, $47, $17
SpcEffect2CVoice1:
  db $1D, $1F, $06, $FF, $09, $03, $1C, $01, $E0, $80, $08, $08
  db $07, $32, $7D, $60, $7F, $60, $03, $E8, $17
SpcEffect2CVoice0:
  db $06, $FF, $07, $78, $08, $08, $09, $03, $88, $8C, $8F, $88
  db $8D, $91, $02, $8A, $6C, $6D, $6F, $71, $60, $73, $60, $F4
  db $17

; Effect header uploaded to ARAM $2ED5.
SpcEffect2DHeader:
  db $00 ; Reset music from this header.
  db ((SpcEffect2DVoice7 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2DVoice7 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2DVoice6 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2DVoice6 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2DVoice5 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2DVoice5 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2DVoice4 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2DVoice4 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2DVoice3 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2DVoice3 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2DVoice2 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2DVoice2 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2DVoice1 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2DVoice1 - SpcEffectDirectory + $1600) & $FF)
  db ((SpcEffect2DVoice0 - SpcEffectDirectory + $1600) >> 8), ((SpcEffect2DVoice0 - SpcEffectDirectory + $1600) & $FF)
SpcEffect2DVoice7:
  db $05, $02, $2E, $0A, $FC, $1B, $01, $01, $1D, $1F, $1C, $01
  db $06, $A0, $07, $41, $08, $0C, $09, $04, $A0, $04, $00, $77
  db $60, $77, $72, $97, $92, $9D, $92, $9B, $92, $0E, $04, $2E
  db $FB, $7B, $79, $60, $78, $60, $77, $60, $76, $60, $75, $60
  db $74, $05, $02, $66, $95, $94, $04, $00, $7A, $60, $7A, $75
  db $9A, $95, $03, $88, $03, $95, $9E, $95, $0E, $02, $2F, $1C
  db $7E, $7C, $60, $7B, $60, $7A, $60, $79, $60, $78, $60, $77
  db $98, $97, $7D, $60, $7D, $60, $7D, $03, $69, $8B, $68, $60
  db $68, $60, $68, $6C, $8E, $6B, $60, $6B, $60, $6B, $6F, $91
  db $6E, $60, $6E, $60, $6E, $72, $94, $05, $02, $AA, $6B, $60
  db $6B, $60, $6B, $6F, $91, $6E, $60, $6E, $60, $6E, $72, $94
  db $71, $60, $71, $60, $71, $75, $97, $74, $60, $74, $60, $05
  db $02, $66, $74, $77, $09, $04, $8E, $68, $67, $66, $65, $64
  db $63, $62, $61, $02, $80, $03, $74, $77, $78, $7B, $60, $17
SpcEffect2DVoice6:
  db $A0, $1C, $01, $18, $2D, $06, $50, $07, $28, $1D, $17, $08
  db $0E, $09, $03, $04, $08, $8B, $86, $8F, $66, $8B, $6B, $86
  db $91, $86, $8B, $86, $8F, $66, $8B, $66, $6F, $70, $92, $86
  db $0E, $01, $2F, $9D, $8B, $86, $8F, $66, $8B, $6B, $86, $91
  db $86, $6F, $6D, $60, $6C, $60, $6B, $60, $6A, $60, $69, $60
  db $68, $89, $88, $8E, $89, $92, $69, $8E, $6E, $89, $94, $89
  db $8E, $89, $92, $69, $8E, $69, $72, $73, $95, $89, $8E, $89
  db $92, $69, $8E, $6E, $89, $94, $89, $72, $70, $60, $6F, $60
  db $6E, $60, $6D, $60, $6C, $60, $6B, $8C, $8B, $A0, $65, $69
  db $8B, $A0, $68, $6C, $8E, $A0, $6B, $6F, $91, $A0, $6E, $72
  db $94, $A0, $6B, $6F, $91, $A0, $6E, $72, $94, $A0, $71, $75
  db $97, $A0, $74, $77, $09, $04, $8E, $65, $64, $63, $62, $61
  db $03, $78, $77, $76, $02, $80, $77, $7A, $7B, $7F, $60, $17
SpcEffect2DVoice5:
  db $A0, $1C, $01, $18, $D3, $0C, $FF, $1D, $15, $0B, $03, $06
  db $78, $07, $2D, $08, $03, $09, $02, $04, $08, $8B, $86, $8F
  db $66, $8B, $6B, $86, $91, $86, $8B, $86, $8F, $66, $8B, $66
  db $6F, $70, $92, $86, $0E, $01, $30, $3D, $8B, $86, $8F, $66
  db $8B, $6B, $86, $91, $86, $6F, $6D, $60, $6C, $60, $6B, $60
  db $6A, $60, $69, $60, $68, $89, $88, $8E, $89, $92, $69, $8E
  db $6E, $89, $94, $89, $8E, $89, $92, $69, $8E, $69, $72, $73
  db $95, $89, $8E, $89, $92, $69, $8E, $6E, $89, $94, $89, $72
  db $70, $60, $6F, $60, $6E, $60, $6D, $60, $6C, $60, $6B, $8C
  db $8B, $A0, $65, $69, $8B, $A0, $68, $6C, $8E, $A0, $6B, $6F
  db $91, $A0, $6E, $72, $94, $A0, $6B, $6F, $91, $A0, $6E, $72
  db $94, $A0, $71, $75, $97, $A0, $74, $77, $09, $03, $8E, $65
  db $64, $63, $62, $61, $03, $78, $77, $76, $02, $80, $77, $7A
  db $7B, $7F, $60, $17
SpcEffect2DVoice4:
  db $A0, $04, $00, $06, $C8, $07, $4B, $08, $11, $09, $03, $8B
  db $86, $8B, $66, $6B, $60, $6B, $86, $8B, $86, $0F, $02, $30
  db $CB, $04, $00, $8B, $86, $8B, $66, $6B, $60, $6B, $86, $8B
  db $86, $0E, $01, $30, $E3, $AF, $AE, $AD, $AC, $04, $00, $8E
  db $89, $8E, $69, $6E, $60, $6E, $89, $8E, $89, $0E, $02, $30
  db $F7, $B2, $B1, $B0, $AF, $85, $89, $65, $02, $8B, $88, $8C
  db $68, $02, $8E, $04, $00, $8B, $8F, $6B, $02, $91, $8E, $92
  db $6E, $02, $94, $0E, $02, $31, $15, $74, $73, $72, $71, $70
  db $6F, $6E, $6D, $02, $80, $68, $6B, $6E, $6F, $60, $17
SpcEffect2DVoice3:
  db $1D, $19, $06, $C8, $07, $7F, $08, $04, $09, $02, $7E, $7E
  db $7E, $7E, $07, $55, $04, $00, $97, $97, $BE, $0E, $05, $31
  db $45, $04, $00, $97, $97, $BE, $0E, $03, $31, $4E, $18, $32
  db $03, $6C, $6C, $8C, $18, $19, $6A, $6A, $8A, $18, $E7, $68
  db $68, $88, $18, $CE, $66, $66, $86, $18, $00, $04, $00, $97
  db $97, $BE, $0E, $05, $31, $6E, $18, $32, $03, $6C, $6C, $8C
  db $18, $19, $6A, $6A, $8A, $18, $E7, $68, $68, $88, $18, $CE
  db $66, $66, $86, $18, $00, $04, $00, $97, $97, $BE, $0E, $07
  db $31, $8E, $18, $32, $03, $6C, $6C, $18, $19, $6A, $6A, $18
  db $E7, $68, $68, $18, $CE, $66, $A6, $18, $00, $66, $66, $66
  db $86, $17
SpcEffect2DVoice2:
  db $17 ; Inactive voice.
SpcEffect2DVoice1:
  db $17 ; Inactive voice.
SpcEffect2DVoice0:
  db $17 ; Inactive voice.
  db $FF, $FF
dataStruct SpcEffectUploadEnd: SpcUploadBlock, { payload_bytes = $0000, aram_destination = $0000 }
  db $FF ; Stored after the upload terminator.

; Length and ARAM destination precede the first uploaded block.
dataStruct SpcDirectoryUploadStream: SpcUploadBlock, { payload_bytes = SpcSampleDirectoryEnd - SpcSampleDirectory, aram_destination = $3200 }

; DSP directory page $32. Each little-endian entry gives the ARAM start and loop addresses.
SpcSampleDirectory:
  dataStructs SpcSourceEntries: SpcSourceDirectoryEntry count 23
    [$00] = { start = SpcSampleAram(SpcSample00), loop = SpcSampleAram(SpcSample00) }
    [$01] = { start = SpcSampleAram(SpcSample01), loop = SpcSampleAram(SpcSample01) }
    [$02] = { start = SpcSampleAram(SpcSample02), loop = SpcSampleAram(SpcSample02) }
    [$03] = { start = SpcSampleAram(SpcSample03), loop = SpcSampleAram(SpcSample03) }
    [$04] = { start = SpcSampleAram(SpcSample04), loop = SpcSampleAram(SpcSample04) }
    [$05] = { start = SpcSampleAram(SpcSample05), loop = SpcSampleAram(SpcSample05) + $001B }
    [$06] = { start = SpcSampleAram(SpcSample06), loop = SpcSampleAram(SpcSample06) + $0183 }
    [$07] = { start = SpcSampleAram(SpcSample07), loop = SpcSampleAram(SpcSample07) + $026D }
    [$08] = { start = SpcSampleAram(SpcSample08), loop = SpcSampleAram(SpcSample08) + $001B }
    [$09] = { start = SpcSampleAram(SpcSample09), loop = SpcSampleAram(SpcSample09) + $001B }
    [$0A] = { start = SpcSampleAram(SpcSample0A), loop = SpcSampleAram(SpcSample0A) + $001B }
    [$0B] = { start = SpcSampleAram(SpcSample0B), loop = SpcSampleAram(SpcSample0B) + $001B }
    [$0C] = { start = SpcSampleAram(SpcSample0C), loop = SpcSampleAram(SpcSample0C) + $001B }
    [$0D] = { start = SpcSampleAram(SpcSample0D), loop = SpcSampleAram(SpcSample0D) + $001B }
    [$0E] = { start = SpcSampleAram(SpcSample0E), loop = SpcSampleAram(SpcSample0E) + $001B }
    [$0F] = { start = SpcSampleAram(SpcSample0F), loop = SpcSampleAram(SpcSample0F) + $03F0 }
    [$10] = { start = SpcSampleAram(SpcSample10), loop = SpcSampleAram(SpcSample10) + $0561 }
    [$11] = { start = SpcSampleAram(SpcSample11), loop = SpcSampleAram(SpcSample11) + $04D1 }
    [$12] = { start = SpcSampleAram(SpcSample12), loop = SpcSampleAram(SpcSample12) + $0201 }
    [$13] = { start = SpcSampleAram(SpcSample13), loop = SpcSampleAram(SpcSample13) + $020A }
    [$14] = { start = SpcSampleAram(SpcSample14), loop = SpcSampleAram(SpcSample14) }
    [$15] = { start = SpcSampleAram(SpcSample15), loop = SpcSampleAram(SpcSample15) }
    [$16] = { start = SpcSampleAram(SpcSample16), loop = SpcSampleAram(SpcSample16) }
  endDataStructs

; The 23 directory entries end here. The next upload block has its own length and ARAM destination.
dataStruct SpcSampleDirectoryEnd: SpcUploadBlock, { payload_bytes = SpcInstrumentPresetsEnd - SpcInstrumentPresets, aram_destination = $325C }
  ; Instrument presets uploaded to ARAM $325C.
  incsrc "../assets/native/spc700-instruments.asm"
  assert pc() - SpcInstrumentPresets == $00008A
SpcInstrumentPresetsEnd:
dataStruct SpcSamplePayloadUploadBlock: SpcUploadBlock, { payload_bytes = snestopc(SpcSamplePayloadEnd) - snestopc(SpcSample00), aram_destination = $32E6 }

; BRR sample $00. Uploaded to ARAM $32E6 with directory loop $32E6.
SpcSample00:
  includeAsset("../assets/audio/spc-sample-00.json", "snes.brr")

; BRR sample $01. Uploaded to ARAM $4135 with directory loop $4135.
SpcSample01:
  includeAsset("../assets/audio/spc-sample-01.json", "snes.brr")

; BRR sample $02. Uploaded to ARAM $44C2 with directory loop $44C2.
SpcSample02:
  includeAsset("../assets/audio/spc-sample-02.json", "snes.brr")

; BRR sample $03. Uploaded to ARAM $4C75 with directory loop $4C75.
SpcSample03:
  includeAsset("../assets/audio/spc-sample-03.json", "snes.brr")

; BRR sample $04. Uploaded to ARAM $5311 with directory loop $5311.
SpcSample04:
  includeAsset("../assets/audio/spc-sample-04.json", "snes.brr")

; BRR sample $05. Uploaded to ARAM $565F with directory loop $567A.
SpcSample05:
  includeAsset("../assets/audio/spc-sample-05.json", "snes.brr")

; BRR sample $06. Uploaded to ARAM $569E with directory loop $5821.
SpcSample06:
  includeAsset("../assets/audio/spc-sample-06.json", "snes.brr")

; BRR sample $07. Uploaded to ARAM $583C with directory loop $5AA9.
SpcSample07:
  includeAsset("../assets/audio/spc-sample-07.json", "snes.brr")

; BRR sample $08. Uploaded to ARAM $5AFA with directory loop $5B15.
SpcSample08:
  includeAsset("../assets/audio/spc-sample-08.json", "snes.brr")

; BRR sample $09. Uploaded to ARAM $5B5D with directory loop $5B78.
SpcSample09:
  includeAsset("../assets/audio/spc-sample-09.json", "snes.brr")

; BRR sample $0A. Uploaded to ARAM $5B93 with directory loop $5BAE.
SpcSample0A:
  includeAsset("../assets/audio/spc-sample-0a.json", "snes.brr")

; BRR sample $0B. Uploaded to ARAM $5BD2 with directory loop $5BED.
SpcSample0B:
  includeAsset("../assets/audio/spc-sample-0b.json", "snes.brr")

; BRR sample $0C. Uploaded to ARAM $5BFF with directory loop $5C1A.
SpcSample0C:
  includeAsset("../assets/audio/spc-sample-0c.json", "snes.brr")

; BRR sample $0D. Uploaded to ARAM $5C3E with directory loop $5C59.
SpcSample0D:
  includeAsset("../assets/audio/spc-sample-0d.json", "snes.brr")

; BRR sample $0E. Uploaded to ARAM $5E1B with directory loop $5E36.
SpcSample0E:
  includeAsset("../assets/audio/spc-sample-0e.json", "snes.brr")

; BRR sample $0F. Uploaded to ARAM $5E48 with directory loop $6238.
SpcSample0F:
  includeAsset("../assets/audio/spc-sample-0f.json", "snes.brr")

; BRR sample $10. Uploaded to ARAM $624A with directory loop $67AB.
SpcSample10:
  includeAsset("../assets/audio/spc-sample-10.json", "snes.brr")

; BRR sample $11. Uploaded to ARAM $67CF with directory loop $6CA0.
SpcSample11:
  includeAsset("../assets/audio/spc-sample-11.json", "snes.brr")

; BRR sample $12. Uploaded to ARAM $6D78 with directory loop $6F79.
SpcSample12:
  includeAsset("../assets/audio/spc-sample-12.json", "snes.brr")

; BRR sample $13. Uploaded to ARAM $7A05 with directory loop $7C0F.
SpcSample13:
  includeAsset("../assets/audio/spc-sample-13.json", "snes.brr")

; BRR sample $14. Uploaded to ARAM $7C21 with directory loop $7C21.
SpcSample14:
  ; Emit the whole BRR stream, including the tail in bank $1F.
  check bankcross off
  includeAsset("../assets/audio/spc-sample-14.json", "snes.brr")
  check bankcross full
