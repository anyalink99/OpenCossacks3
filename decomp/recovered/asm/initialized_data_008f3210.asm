bits 32
; Graphics.DefFontData derived from decomp/reference/delphi7/Source/Vcl/Graphics.pas
    dd 0, 0 ; Handle and height
    db 0, 0, 1, 13 ; pitch, style, charset and short name length
    db 'MS Sans Serif'
    times 19 db 0 ; name capacity and record alignment
