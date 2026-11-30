bits 32
; G008F4C78: array[0..3] of Cardinal = (1024, 1033, 1034, 1035)  (InitializedGlobals.pas)
    dd 1024
    dd 1033
    dd 1034
    dd 1035
; G008F4C88: Boolean = True  (InitializedGlobals.pas)
    db 1
    db 0x8d, 0x40, 0x00 ; dcc32 alignment fill
; G008F4C8C: Single = 1.0  (InitializedGlobals.pas)
    dd 0x3f800000 ; 1.0
