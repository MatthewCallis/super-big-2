; The transfer loader reads a five-byte header before the payload. Modes 1–3 expand to WRAM first.
; The destination is a VRAM word address. The count is the number of bytes DMA sends to VRAM.
dataType PpuTransferHeader
  .mode: db
  .vram_word_address: dw
  .transfer_bytes: dw
endDataType

; The portrait loader selects the VRAM address by seat and reads this count before the tiles.
dataType PortraitFrameHeader
  .transfer_bytes: dw
endDataType
