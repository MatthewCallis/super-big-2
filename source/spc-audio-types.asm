; The S-CPU sends one or more blocks, then uses the same record with a zero
; length to finish the upload. The last destination is the IPL entry for packet $00.
dataType SpcUploadBlock
  .payload_bytes: dw
  .aram_destination: dw
endDataType

; The driver scales the DSP echo start to pages and uses the filter index to
; select one row of eight FIR coefficients from the resident driver.
dataType SpcEchoPreset
  .master_left: db
  .master_right: db
  .echo_left: db
  .echo_right: db
  .echo_start_page: db
  .echo_delay: db
  .echo_feedback: db
  .fir_index: db
endDataType

; The DSP indexes this table by SRCN. Both words are ARAM byte addresses.
struct SpcSourceDirectoryEntry $0
  .start: dw
  .loop: dw
endstruct

; The sample upload crosses a LoROM bank seam. Use physical ROM deltas to
; measure displacement within the single uninterrupted ARAM payload.
function SpcSampleAram(sample) = snestopc(sample) - snestopc(SpcSample00) + $32E6

; Presets load the source, envelope and gain registers. Pitch scaling is big-endian.
struct SpcInstrumentPreset $0
  .source_number: db
  .adsr1: db
  .adsr2: db
  .gain: db
  .pitch_scale_high: db
  .pitch_scale_low: db
endstruct
