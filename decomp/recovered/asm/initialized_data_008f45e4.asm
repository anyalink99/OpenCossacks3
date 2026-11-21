bits 32
; inflate_mask derived from decomp/experiments/data-section-20261122/codec_tables.py
    dd 0, 1, 3, 7, 15, 31, 63, 127, 255, 511, 1023, 2047 ; inflate_mask
    dd 4095, 8191, 16383, 32767, 65535 ; inflate_mask
bits 32
; invalid distance code derived from decomp/experiments/data-section-20261122/additional.py
    db 'invalid distance code'
    times 1 db 0 ; C string terminator
bits 32
; invalid literal/length code derived from decomp/experiments/data-section-20261122/additional.py
    db 'invalid literal/length code'
    times 1 db 0 ; C string terminator
