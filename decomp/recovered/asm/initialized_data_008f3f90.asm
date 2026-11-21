bits 32
; deflate 1.0.4 Copyright 1995-1996 Jean-loup Gailly derived from decomp/experiments/data-section-20261122/additional.py
    db ' deflate 1.0.4 Copyright 1995-1996 Jean-loup Gailly '
    times 1 db 0 ; C string terminator
bits 32
; configuration_table derived from decomp/experiments/data-section-20261122/additional.py
    dw 0, 0, 0, 0 ; good length, max lazy, nice length, max chain
    dd 4820864 ; deflate_stored
    dw 4, 4, 8, 4 ; good length, max lazy, nice length, max chain
    dd 4821252 ; deflate_fast
    dw 4, 5, 16, 8 ; good length, max lazy, nice length, max chain
    dd 4821252 ; deflate_fast
    dw 4, 6, 32, 32 ; good length, max lazy, nice length, max chain
    dd 4821252 ; deflate_fast
    dw 4, 4, 16, 16 ; good length, max lazy, nice length, max chain
    dd 4822108 ; deflate_slow
    dw 8, 16, 32, 32 ; good length, max lazy, nice length, max chain
    dd 4822108 ; deflate_slow
    dw 8, 16, 128, 128 ; good length, max lazy, nice length, max chain
    dd 4822108 ; deflate_slow
    dw 8, 32, 128, 256 ; good length, max lazy, nice length, max chain
    dd 4822108 ; deflate_slow
    dw 32, 128, 258, 1024 ; good length, max lazy, nice length, max chain
    dd 4822108 ; deflate_slow
    dw 32, 258, 258, 4096 ; good length, max lazy, nice length, max chain
    dd 4822108 ; deflate_slow
bits 32
; 1.0.4 derived from decomp/experiments/data-section-20261122/additional.py
    db '1.0.4'
    times 1 db 0 ; C string terminator
