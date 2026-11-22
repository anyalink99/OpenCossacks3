bits 32
; Variants.CText: Delphi AnsiString payload addresses
    dd 0x00420090 ; Empty
    dd 0x004200a0 ; Null
    dd 0x004200b0 ; Smallint
    dd 0x004200c4 ; Integer
    dd 0x004200d4 ; Single
    dd 0x004200e4 ; Double
    dd 0x004200f4 ; Currency
    dd 0x00420108 ; Date
    dd 0x00420118 ; OleStr
    dd 0x00420128 ; Dispatch
    dd 0x0042013c ; Error
    dd 0x0042014c ; Boolean
    dd 0x0042015c ; Variant
    dd 0x0042016c ; Unknown
    dd 0x0042017c ; Decimal
    dd 0x0042018c ; $0F
    dd 0x00420198 ; ShortInt
    dd 0x004201ac ; Byte
    dd 0x004201bc ; Word
    dd 0x004201cc ; LongWord
    dd 0x004201e0 ; Int64
