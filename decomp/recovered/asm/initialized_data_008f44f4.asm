bits 32
; border derived from decomp/experiments/data-section-20261122/codec_tables.py
    dd 16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4 ; border
    dd 12, 3, 13, 2, 14, 1, 15 ; border
bits 32
; invalid block type derived from decomp/experiments/data-section-20261122/additional.py
    db 'invalid block type'
    times 1 db 0 ; C string terminator
bits 32
; invalid stored block lengths derived from decomp/experiments/data-section-20261122/additional.py
    db 'invalid stored block lengths'
    times 1 db 0 ; C string terminator
bits 32
; too many length or distance symbols derived from decomp/experiments/data-section-20261122/additional.py
    db 'too many length or distance symbols'
    times 1 db 0 ; C string terminator
bits 32
; invalid bit length repeat derived from decomp/experiments/data-section-20261122/additional.py
    db 'invalid bit length repeat'
    times 1 db 0 ; C string terminator
