; ROM bank 040.

org $C08000
  ; Repeated four-byte pattern in the last two physical ROM banks.
  filldword $18C99863
  fill $8000
  fillbyte $00
