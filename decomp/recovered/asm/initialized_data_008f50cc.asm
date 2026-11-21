bits 32
; aanscales derived from decomp/experiments/data-section-20261122/codec_tables.py
    dw 16384, 22725, 21407, 19266, 16384, 12873, 8867, 4520, 22725, 31521, 29692, 26722 ; aanscales
    dw 22725, 17855, 12299, 6270, 21407, 29692, 27969, 25172, 21407, 16819, 11585, 5906 ; aanscales
    dw 19266, 26722, 25172, 22654, 19266, 15137, 10426, 5315, 16384, 22725, 21407, 19266 ; aanscales
    dw 16384, 12873, 8867, 4520, 12873, 17855, 16819, 15137, 12873, 10114, 6967, 3552 ; aanscales
    dw 8867, 12299, 11585, 10426, 8867, 6967, 4799, 2446, 4520, 6270, 5906, 5315 ; aanscales
    dw 4520, 3552, 2446, 1247 ; aanscales
bits 32
; aanscalefactor derived from decomp/experiments/data-section-20261122/codec_tables.py
    dq __float64__(1.0), __float64__(1.387039845), __float64__(1.306562965), __float64__(1.175875602), __float64__(1.0), __float64__(0.785694958), __float64__(0.5411961), __float64__(0.275899379) ; aanscalefactor
bits 32
; jpeg_natural_order derived from decomp/experiments/data-section-20261122/codec_tables.py
    dd 0, 1, 8, 16, 9, 2, 3, 10, 17, 24, 32, 25 ; jpeg_natural_order
    dd 18, 11, 4, 5, 12, 19, 26, 33, 40, 48, 41, 34 ; jpeg_natural_order
    dd 27, 20, 13, 6, 7, 14, 21, 28, 35, 42, 49, 56 ; jpeg_natural_order
    dd 57, 50, 43, 36, 29, 22, 15, 23, 30, 37, 44, 51 ; jpeg_natural_order
    dd 58, 59, 52, 45, 38, 31, 39, 46, 53, 60, 61, 54 ; jpeg_natural_order
    dd 47, 55, 62, 63, 63, 63, 63, 63, 63, 63, 63, 63 ; jpeg_natural_order
    dd 63, 63, 63, 63, 63, 63, 63, 63 ; jpeg_natural_order
bits 32
; quantizer luminance derived from decomp/recovered/source-initialized-data/jpeg-tables.json
    dd 16, 11, 10, 16, 24, 40, 51, 61, 12, 12, 14, 19 ; quantizer luminance
    dd 26, 58, 60, 55, 14, 13, 16, 24, 40, 57, 69, 56 ; quantizer luminance
    dd 14, 17, 22, 29, 51, 87, 80, 62, 18, 22, 37, 56 ; quantizer luminance
    dd 68, 109, 103, 77, 24, 35, 55, 64, 81, 104, 113, 92 ; quantizer luminance
    dd 49, 64, 78, 87, 103, 121, 120, 101, 72, 92, 95, 98 ; quantizer luminance
    dd 112, 100, 103, 99 ; quantizer luminance
bits 32
; quantizer chrominance derived from decomp/recovered/source-initialized-data/jpeg-tables.json
    dd 17, 18, 24, 47, 99, 99, 99, 99, 18, 21, 26, 66 ; quantizer chrominance
    dd 99, 99, 99, 99, 24, 26, 56, 99, 99, 99, 99, 99 ; quantizer chrominance
    dd 47, 66, 99, 99, 99, 99, 99, 99, 99, 99, 99, 99 ; quantizer chrominance
    dd 99, 99, 99, 99, 99, 99, 99, 99, 99, 99, 99, 99 ; quantizer chrominance
    dd 99, 99, 99, 99, 99, 99, 99, 99, 99, 99, 99, 99 ; quantizer chrominance
    dd 99, 99, 99, 99 ; quantizer chrominance
bits 32
; DC luminance code length counts derived from decomp/recovered/source-initialized-data/jpeg-tables.json
    db 0, 0, 1, 5, 1, 1, 1, 1, 1, 1, 0, 0 ; DC luminance code length counts
    db 0, 0, 0, 0, 0 ; DC luminance code length counts
bits 32
; DC luminance symbols derived from decomp/recovered/source-initialized-data/jpeg-tables.json
    db 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11 ; DC luminance symbols
bits 32
; DC chrominance code length counts derived from decomp/recovered/source-initialized-data/jpeg-tables.json
    db 0, 0, 3, 1, 1, 1, 1, 1, 1, 1, 1, 1 ; DC chrominance code length counts
    db 0, 0, 0, 0, 0 ; DC chrominance code length counts
bits 32
; DC chrominance symbols derived from decomp/recovered/source-initialized-data/jpeg-tables.json
    db 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11 ; DC chrominance symbols
bits 32
; AC luminance code length counts derived from decomp/recovered/source-initialized-data/jpeg-tables.json
    db 0, 0, 2, 1, 3, 3, 2, 4, 3, 5, 5, 4 ; AC luminance code length counts
    db 4, 0, 0, 1, 125 ; AC luminance code length counts
bits 32
; AC luminance symbols derived from decomp/recovered/source-initialized-data/jpeg-tables.json
    db 1, 2, 3, 0, 4, 17, 5, 18, 33, 49, 65, 6 ; AC luminance symbols
    db 19, 81, 97, 7, 34, 113, 20, 50, 129, 145, 161, 8 ; AC luminance symbols
    db 35, 66, 177, 193, 21, 82, 209, 240, 36, 51, 98, 114 ; AC luminance symbols
    db 130, 9, 10, 22, 23, 24, 25, 26, 37, 38, 39, 40 ; AC luminance symbols
    db 41, 42, 52, 53, 54, 55, 56, 57, 58, 67, 68, 69 ; AC luminance symbols
    db 70, 71, 72, 73, 74, 83, 84, 85, 86, 87, 88, 89 ; AC luminance symbols
    db 90, 99, 100, 101, 102, 103, 104, 105, 106, 115, 116, 117 ; AC luminance symbols
    db 118, 119, 120, 121, 122, 131, 132, 133, 134, 135, 136, 137 ; AC luminance symbols
    db 138, 146, 147, 148, 149, 150, 151, 152, 153, 154, 162, 163 ; AC luminance symbols
    db 164, 165, 166, 167, 168, 169, 170, 178, 179, 180, 181, 182 ; AC luminance symbols
    db 183, 184, 185, 186, 194, 195, 196, 197, 198, 199, 200, 201 ; AC luminance symbols
    db 202, 210, 211, 212, 213, 214, 215, 216, 217, 218, 225, 226 ; AC luminance symbols
    db 227, 228, 229, 230, 231, 232, 233, 234, 241, 242, 243, 244 ; AC luminance symbols
    db 245, 246, 247, 248, 249, 250 ; AC luminance symbols
bits 32
; AC chrominance code length counts derived from decomp/recovered/source-initialized-data/jpeg-tables.json
    db 0, 0, 2, 1, 2, 4, 4, 3, 4, 7, 5, 4 ; AC chrominance code length counts
    db 4, 0, 1, 2, 119 ; AC chrominance code length counts
bits 32
; AC chrominance symbols derived from decomp/recovered/source-initialized-data/jpeg-tables.json
    db 0, 1, 2, 3, 17, 4, 5, 33, 49, 6, 18, 65 ; AC chrominance symbols
    db 81, 7, 97, 113, 19, 34, 50, 129, 8, 20, 66, 145 ; AC chrominance symbols
    db 161, 177, 193, 9, 35, 51, 82, 240, 21, 98, 114, 209 ; AC chrominance symbols
    db 10, 22, 36, 52, 225, 37, 241, 23, 24, 25, 26, 38 ; AC chrominance symbols
    db 39, 40, 41, 42, 53, 54, 55, 56, 57, 58, 67, 68 ; AC chrominance symbols
    db 69, 70, 71, 72, 73, 74, 83, 84, 85, 86, 87, 88 ; AC chrominance symbols
    db 89, 90, 99, 100, 101, 102, 103, 104, 105, 106, 115, 116 ; AC chrominance symbols
    db 117, 118, 119, 120, 121, 122, 130, 131, 132, 133, 134, 135 ; AC chrominance symbols
    db 136, 137, 138, 146, 147, 148, 149, 150, 151, 152, 153, 154 ; AC chrominance symbols
    db 162, 163, 164, 165, 166, 167, 168, 169, 170, 178, 179, 180 ; AC chrominance symbols
    db 181, 182, 183, 184, 185, 186, 194, 195, 196, 197, 198, 199 ; AC chrominance symbols
    db 200, 201, 202, 210, 211, 212, 213, 214, 215, 216, 217, 218 ; AC chrominance symbols
    db 226, 227, 228, 229, 230, 231, 232, 233, 234, 242, 243, 244 ; AC chrominance symbols
    db 245, 246, 247, 248, 249, 250 ; AC chrominance symbols
bits 32
; aanscales derived from decomp/experiments/data-section-20261122/codec_tables.py
    dw 16384, 22725, 21407, 19266, 16384, 12873, 8867, 4520, 22725, 31521, 29692, 26722 ; aanscales
    dw 22725, 17855, 12299, 6270, 21407, 29692, 27969, 25172, 21407, 16819, 11585, 5906 ; aanscales
    dw 19266, 26722, 25172, 22654, 19266, 15137, 10426, 5315, 16384, 22725, 21407, 19266 ; aanscales
    dw 16384, 12873, 8867, 4520, 12873, 17855, 16819, 15137, 12873, 10114, 6967, 3552 ; aanscales
    dw 8867, 12299, 11585, 10426, 8867, 6967, 4799, 2446, 4520, 6270, 5906, 5315 ; aanscales
    dw 4520, 3552, 2446, 1247 ; aanscales
bits 32
; aanscalefactor derived from decomp/experiments/data-section-20261122/codec_tables.py
    dq __float64__(1.0), __float64__(1.387039845), __float64__(1.306562965), __float64__(1.175875602), __float64__(1.0), __float64__(0.785694958), __float64__(0.5411961), __float64__(0.275899379) ; aanscalefactor
