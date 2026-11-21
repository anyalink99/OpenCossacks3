bits 32
; extra_lbits derived from decomp/experiments/data-section-20261122/codec_tables.py
    dd 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1 ; extra_lbits
    dd 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4 ; extra_lbits
    dd 5, 5, 5, 5, 0 ; extra_lbits
bits 32
; extra_dbits derived from decomp/experiments/data-section-20261122/codec_tables.py
    dd 0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4 ; extra_dbits
    dd 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10 ; extra_dbits
    dd 11, 11, 12, 12, 13, 13 ; extra_dbits
bits 32
; extra_blbits derived from decomp/experiments/data-section-20261122/codec_tables.py
    dd 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 ; extra_blbits
    dd 0, 0, 0, 0, 2, 3, 7 ; extra_blbits
bits 32
; bl_order derived from decomp/experiments/data-section-20261122/codec_tables.py
    db 16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4 ; bl_order
    db 12, 3, 13, 2, 14, 1, 15 ; bl_order
