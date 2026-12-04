; ARAM $325C, immediately after the 23-entry DSP source directory.
; Six bytes per instrument. The driver copies SRCN, ADSR1, ADSR2 and GAIN to the DSP.
; The last two bytes are the high and low coefficients used in the pitch calculation.
SpcInstrumentPresets:
  dataStructs SpcPresets: SpcInstrumentPreset count 23
    [$00] = { source_number = $00, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $07, pitch_scale_low = $A8 }
    [$01] = { source_number = $01, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $07, pitch_scale_low = $A8 }
    [$02] = { source_number = $02, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $07, pitch_scale_low = $A8 }
    [$03] = { source_number = $03, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $07, pitch_scale_low = $A8 }
    [$04] = { source_number = $04, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $07, pitch_scale_low = $A8 }
    [$05] = { source_number = $05, adsr1 = $FF, adsr2 = $F0, gain = $B8, pitch_scale_high = $04, pitch_scale_low = $00 }
    [$06] = { source_number = $06, adsr1 = $FF, adsr2 = $F0, gain = $B8, pitch_scale_high = $03, pitch_scale_low = $00 }
    [$07] = { source_number = $07, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $09, pitch_scale_low = $00 }
    [$08] = { source_number = $08, adsr1 = $FF, adsr2 = $F2, gain = $B8, pitch_scale_high = $08, pitch_scale_low = $00 }
    [$09] = { source_number = $09, adsr1 = $FF, adsr2 = $EF, gain = $B8, pitch_scale_high = $03, pitch_scale_low = $00 }
    [$0A] = { source_number = $0A, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $04, pitch_scale_low = $00 }
    [$0B] = { source_number = $0B, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $02, pitch_scale_low = $00 }
    [$0C] = { source_number = $0C, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $04, pitch_scale_low = $00 }
    [$0D] = { source_number = $0D, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $02, pitch_scale_low = $80 }
    [$0E] = { source_number = $0E, adsr1 = $FF, adsr2 = $F1, gain = $B8, pitch_scale_high = $02, pitch_scale_low = $00 }
    [$0F] = { source_number = $0F, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $02, pitch_scale_low = $00 }
    [$10] = { source_number = $10, adsr1 = $FF, adsr2 = $E8, gain = $B8, pitch_scale_high = $04, pitch_scale_low = $00 }
    [$11] = { source_number = $11, adsr1 = $FF, adsr2 = $EF, gain = $B8, pitch_scale_high = $18, pitch_scale_low = $00 }
    [$12] = { source_number = $12, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $03, pitch_scale_low = $00 }
    [$13] = { source_number = $13, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $02, pitch_scale_low = $00 }
    [$14] = { source_number = $14, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $07, pitch_scale_low = $A8 }
    [$15] = { source_number = $15, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $07, pitch_scale_low = $A8 }
    [$16] = { source_number = $16, adsr1 = $FF, adsr2 = $E0, gain = $B8, pitch_scale_high = $07, pitch_scale_low = $A8 }
  endDataStructs
