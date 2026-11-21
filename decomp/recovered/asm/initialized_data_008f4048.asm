bits 32
; 1.0.4 derived from decomp/experiments/data-section-20261122/additional.py
    db '1.0.4'
    times 1 db 0 ; C string terminator
bits 32
; unknown compression method derived from decomp/experiments/data-section-20261122/additional.py
    db 'unknown compression method'
    times 1 db 0 ; C string terminator
bits 32
; invalid window size derived from decomp/experiments/data-section-20261122/additional.py
    db 'invalid window size'
    times 1 db 0 ; C string terminator
bits 32
; incorrect header check derived from decomp/experiments/data-section-20261122/additional.py
    db 'incorrect header check'
    times 1 db 0 ; C string terminator
bits 32
; need dictionary derived from decomp/experiments/data-section-20261122/additional.py
    db 'need dictionary'
    times 1 db 0 ; C string terminator
bits 32
; incorrect data check derived from decomp/experiments/data-section-20261122/additional.py
    db 'incorrect data check'
    times 1 db 0 ; C string terminator
