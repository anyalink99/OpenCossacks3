bits 32
; extend_test derived from decomp/experiments/data-section-20261122/codec_tables.py
    dd 0, 1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024 ; extend_test
    dd 2048, 4096, 8192, 16384 ; extend_test
bits 32
; extend_offset derived from decomp/experiments/data-section-20261122/codec_tables.py
    dd 0, -1, -3, -7, -15, -31, -63, -127, -255, -511, -1023, -2047 ; extend_offset
    dd -4095, -8191, -16383, -32767 ; extend_offset
bits 32
; extend_test derived from decomp/experiments/data-section-20261122/codec_tables.py
    dd 0, 1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024 ; extend_test
    dd 2048, 4096, 8192, 16384 ; extend_test
bits 32
; extend_offset derived from decomp/experiments/data-section-20261122/codec_tables.py
    dd 0, -1, -3, -7, -15, -31, -63, -127, -255, -511, -1023, -2047 ; extend_offset
    dd -4095, -8191, -16383, -32767 ; extend_offset
bits 32
; ordered_dither_16x16 derived from decomp/experiments/data-section-20261122/codec_tables.py
    db 0, 192, 48, 240, 12, 204, 60, 252, 3, 195, 51, 243 ; ordered_dither_16x16
    db 15, 207, 63, 255, 128, 64, 176, 112, 140, 76, 188, 124 ; ordered_dither_16x16
    db 131, 67, 179, 115, 143, 79, 191, 127, 32, 224, 16, 208 ; ordered_dither_16x16
    db 44, 236, 28, 220, 35, 227, 19, 211, 47, 239, 31, 223 ; ordered_dither_16x16
    db 160, 96, 144, 80, 172, 108, 156, 92, 163, 99, 147, 83 ; ordered_dither_16x16
    db 175, 111, 159, 95, 8, 200, 56, 248, 4, 196, 52, 244 ; ordered_dither_16x16
    db 11, 203, 59, 251, 7, 199, 55, 247, 136, 72, 184, 120 ; ordered_dither_16x16
    db 132, 68, 180, 116, 139, 75, 187, 123, 135, 71, 183, 119 ; ordered_dither_16x16
    db 40, 232, 24, 216, 36, 228, 20, 212, 43, 235, 27, 219 ; ordered_dither_16x16
    db 39, 231, 23, 215, 168, 104, 152, 88, 164, 100, 148, 84 ; ordered_dither_16x16
    db 171, 107, 155, 91, 167, 103, 151, 87, 2, 194, 50, 242 ; ordered_dither_16x16
    db 14, 206, 62, 254, 1, 193, 49, 241, 13, 205, 61, 253 ; ordered_dither_16x16
    db 130, 66, 178, 114, 142, 78, 190, 126, 129, 65, 177, 113 ; ordered_dither_16x16
    db 141, 77, 189, 125, 34, 226, 18, 210, 46, 238, 30, 222 ; ordered_dither_16x16
    db 33, 225, 17, 209, 45, 237, 29, 221, 162, 98, 146, 82 ; ordered_dither_16x16
    db 174, 110, 158, 94, 161, 97, 145, 81, 173, 109, 157, 93 ; ordered_dither_16x16
    db 10, 202, 58, 250, 6, 198, 54, 246, 9, 201, 57, 249 ; ordered_dither_16x16
    db 5, 197, 53, 245, 138, 74, 186, 122, 134, 70, 182, 118 ; ordered_dither_16x16
    db 137, 73, 185, 121, 133, 69, 181, 117, 42, 234, 26, 218 ; ordered_dither_16x16
    db 38, 230, 22, 214, 41, 233, 25, 217, 37, 229, 21, 213 ; ordered_dither_16x16
    db 170, 106, 154, 90, 166, 102, 150, 86, 169, 105, 153, 89 ; ordered_dither_16x16
    db 165, 101, 149, 85 ; ordered_dither_16x16
