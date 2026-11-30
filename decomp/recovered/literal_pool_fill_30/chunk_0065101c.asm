C3AlignZero30 equ 0x0
; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x0065101c
; Explicit ModRM direction: NASM otherwise chooses a different, equivalent
; register-register opcode. Operands, not original encoded bytes, define ModRM.
%define c3_eax 0
%define c3_ecx 1
%define c3_edx 2
%define c3_ebx 3
%define c3_esp 4
%define c3_ebp 5
%define c3_esi 6
%define c3_edi 7
%define c3_al 0
%define c3_cl 1
%define c3_dl 2
%define c3_bl 3
%define c3_ah 4
%define c3_ch 5
%define c3_dh 6
%define c3_bh 7
%macro c3rr 3
    db %1, 0xc0 + ((c3_ %+ %2) << 3) + (c3_ %+ %3)
%endmacro
%macro c3_at 3+
    times %1 - ($-$$) db 0
    %3
    times (%1 + %2) - ($-$$) db 0
%endmacro
%macro opaque 3
    incbin "../opaque.bin", %2, %3
%endmacro
c3_at 0x0, 2, c3rr 0x84, al, al ; test al, al ; VA=0065101C
c3_at 0x2, 2, je short 0x651026 ; VA=0065101E
c3_at 0x4, 3, mov eax, dword [byte ebp + 0x10] ; VA=00651020
c3_at 0x7, 3, mov dword [byte ebx + 0x4c], eax ; VA=00651023
c3_at 0xa, 1, pop ebx ; VA=00651026
c3_at 0xb, 1, pop ebp ; VA=00651027
c3_at 0xc, 3, ret 0xc ; VA=00651028
opaque 0xf, 0x25042b, 0x1
c3_at 0x10, 1, push ebp ; VA=0065102C
c3_at 0x11, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065102D
c3_at 0x13, 1, push ebx ; VA=0065102F
c3_at 0x14, 5, call near 0x705944 ; VA=00651030
c3_at 0x19, 5, call near 0x705d48 ; VA=00651035
c3_at 0x1e, 2, c3rr 0x84, al, al ; test al, al ; VA=0065103A
c3_at 0x20, 2, je short 0x65104c ; VA=0065103C
c3_at 0x22, 5, call near 0x705944 ; VA=0065103E
c3_at 0x27, 5, call near 0x705d38 ; VA=00651043
c3_at 0x2c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00651048
c3_at 0x2e, 2, jmp short 0x65104e ; VA=0065104A
c3_at 0x30, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0065104C
c3_at 0x32, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065104E
c3_at 0x34, 2, je short 0x65108a ; VA=00651050
c3_at 0x36, 3, mov eax, dword [byte ebp + 0xc] ; VA=00651052
c3_at 0x39, 1, push eax ; VA=00651055
c3_at 0x3a, 5, call near 0x705944 ; VA=00651056
c3_at 0x3f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0065105B
c3_at 0x42, 3, mov eax, dword [byte eax + 0x50] ; VA=0065105E
c3_at 0x45, 6, mov eax, dword [dword eax + 0x88] ; VA=00651061
c3_at 0x4b, 3, mov ecx, dword [byte ebp + 8] ; VA=00651067
c3_at 0x4e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0065106A
c3_at 0x50, 5, call near 0x7609a4 ; VA=0065106C
c3_at 0x55, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00651071
c3_at 0x57, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651073
c3_at 0x59, 6, mov edx, dword [dword 0x887d14] ; VA=00651075
c3_at 0x5f, 5, call near 0x40470c ; VA=0065107B
c3_at 0x64, 2, c3rr 0x84, al, al ; test al, al ; VA=00651080
c3_at 0x66, 2, je short 0x65108a ; VA=00651082
c3_at 0x68, 3, mov eax, dword [byte ebp + 0x10] ; VA=00651084
c3_at 0x6b, 3, mov dword [byte ebx + 0x50], eax ; VA=00651087
c3_at 0x6e, 1, pop ebx ; VA=0065108A
c3_at 0x6f, 1, pop ebp ; VA=0065108B
c3_at 0x70, 3, ret 0xc ; VA=0065108C
opaque 0x73, 0x25048f, 0x1
c3_at 0x74, 1, push ebp ; VA=00651090
c3_at 0x75, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651091
c3_at 0x77, 1, push ebx ; VA=00651093
c3_at 0x78, 5, call near 0x705944 ; VA=00651094
c3_at 0x7d, 5, call near 0x705d48 ; VA=00651099
c3_at 0x82, 2, c3rr 0x84, al, al ; test al, al ; VA=0065109E
c3_at 0x84, 2, je short 0x6510b0 ; VA=006510A0
c3_at 0x86, 5, call near 0x705944 ; VA=006510A2
c3_at 0x8b, 5, call near 0x705d38 ; VA=006510A7
c3_at 0x90, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006510AC
c3_at 0x92, 2, jmp short 0x6510b2 ; VA=006510AE
c3_at 0x94, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006510B0
c3_at 0x96, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006510B2
c3_at 0x98, 2, je short 0x6510ee ; VA=006510B4
c3_at 0x9a, 3, mov eax, dword [byte ebp + 0xc] ; VA=006510B6
c3_at 0x9d, 1, push eax ; VA=006510B9
c3_at 0x9e, 5, call near 0x705944 ; VA=006510BA
c3_at 0xa3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006510BF
c3_at 0xa6, 3, mov eax, dword [byte eax + 0x50] ; VA=006510C2
c3_at 0xa9, 6, mov eax, dword [dword eax + 0x88] ; VA=006510C5
c3_at 0xaf, 3, mov ecx, dword [byte ebp + 8] ; VA=006510CB
c3_at 0xb2, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006510CE
c3_at 0xb4, 5, call near 0x7609a4 ; VA=006510D0
c3_at 0xb9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006510D5
c3_at 0xbb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006510D7
c3_at 0xbd, 6, mov edx, dword [dword 0x887d14] ; VA=006510D9
c3_at 0xc3, 5, call near 0x40470c ; VA=006510DF
c3_at 0xc8, 2, c3rr 0x84, al, al ; test al, al ; VA=006510E4
c3_at 0xca, 2, je short 0x6510ee ; VA=006510E6
c3_at 0xcc, 3, mov eax, dword [byte ebp + 0x10] ; VA=006510E8
c3_at 0xcf, 3, mov dword [byte ebx + 0x54], eax ; VA=006510EB
c3_at 0xd2, 1, pop ebx ; VA=006510EE
c3_at 0xd3, 1, pop ebp ; VA=006510EF
c3_at 0xd4, 3, ret 0xc ; VA=006510F0
opaque 0xd7, 0x2504f3, 0x1
c3_at 0xd8, 1, push ebp ; VA=006510F4
c3_at 0xd9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006510F5
c3_at 0xdb, 1, push ebx ; VA=006510F7
c3_at 0xdc, 5, call near 0x705944 ; VA=006510F8
c3_at 0xe1, 5, call near 0x705d48 ; VA=006510FD
c3_at 0xe6, 2, c3rr 0x84, al, al ; test al, al ; VA=00651102
c3_at 0xe8, 2, je short 0x651114 ; VA=00651104
c3_at 0xea, 5, call near 0x705944 ; VA=00651106
c3_at 0xef, 5, call near 0x705d38 ; VA=0065110B
c3_at 0xf4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00651110
c3_at 0xf6, 2, jmp short 0x651116 ; VA=00651112
c3_at 0xf8, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00651114
c3_at 0xfa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00651116
c3_at 0xfc, 2, je short 0x651152 ; VA=00651118
c3_at 0xfe, 3, mov eax, dword [byte ebp + 0xc] ; VA=0065111A
c3_at 0x101, 1, push eax ; VA=0065111D
c3_at 0x102, 5, call near 0x705944 ; VA=0065111E
c3_at 0x107, 3, mov eax, dword [byte eax + 0x4c] ; VA=00651123
c3_at 0x10a, 3, mov eax, dword [byte eax + 0x50] ; VA=00651126
c3_at 0x10d, 6, mov eax, dword [dword eax + 0x88] ; VA=00651129
c3_at 0x113, 3, mov ecx, dword [byte ebp + 8] ; VA=0065112F
c3_at 0x116, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00651132
c3_at 0x118, 5, call near 0x7609a4 ; VA=00651134
c3_at 0x11d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00651139
c3_at 0x11f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065113B
c3_at 0x121, 6, mov edx, dword [dword 0x887d14] ; VA=0065113D
c3_at 0x127, 5, call near 0x40470c ; VA=00651143
c3_at 0x12c, 2, c3rr 0x84, al, al ; test al, al ; VA=00651148
c3_at 0x12e, 2, je short 0x651152 ; VA=0065114A
c3_at 0x130, 3, mov eax, dword [byte ebp + 0x10] ; VA=0065114C
c3_at 0x133, 3, mov dword [byte ebx + 0x58], eax ; VA=0065114F
c3_at 0x136, 1, pop ebx ; VA=00651152
c3_at 0x137, 1, pop ebp ; VA=00651153
c3_at 0x138, 3, ret 0xc ; VA=00651154
opaque 0x13b, 0x250557, 0x1
c3_at 0x13c, 1, push ebp ; VA=00651158
c3_at 0x13d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651159
c3_at 0x13f, 1, push ecx ; VA=0065115B
c3_at 0x140, 1, push ebx ; VA=0065115C
c3_at 0x141, 5, call near 0x705944 ; VA=0065115D
c3_at 0x146, 3, mov edx, dword [byte ebp + 8] ; VA=00651162
c3_at 0x149, 5, call near 0x706090 ; VA=00651165
c3_at 0x14e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065116A
c3_at 0x150, 6, mov eax, dword [dword ebx + 0xcc] ; VA=0065116C
c3_at 0x156, 5, call near 0x7d1cf8 ; VA=00651172
c3_at 0x15b, 2, c3rr 0x84, al, al ; test al, al ; VA=00651177
c3_at 0x15d, 2, jne short 0x651182 ; VA=00651179
c3_at 0x15f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065117B
c3_at 0x161, 3, mov dword [byte ebp - 4], eax ; VA=0065117D
c3_at 0x164, 2, jmp short 0x651191 ; VA=00651180
c3_at 0x166, 6, mov eax, dword [dword ebx + 0xcc] ; VA=00651182
c3_at 0x16c, 6, mov eax, dword [dword eax + 0xf4] ; VA=00651188
c3_at 0x172, 3, mov dword [byte ebp - 4], eax ; VA=0065118E
c3_at 0x175, 3, fld dword [byte ebp - 4] ; VA=00651191
c3_at 0x178, 1, pop ebx ; VA=00651194
c3_at 0x179, 1, pop ecx ; VA=00651195
c3_at 0x17a, 1, pop ebp ; VA=00651196
c3_at 0x17b, 3, ret 4 ; VA=00651197
opaque 0x17e, 0x25059a, 0x2
c3_at 0x180, 1, push ebp ; VA=0065119C
c3_at 0x181, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065119D
c3_at 0x183, 1, push ecx ; VA=0065119F
c3_at 0x184, 1, push ebx ; VA=006511A0
c3_at 0x185, 5, call near 0x705944 ; VA=006511A1
c3_at 0x18a, 3, mov edx, dword [byte ebp + 8] ; VA=006511A6
c3_at 0x18d, 5, call near 0x706090 ; VA=006511A9
c3_at 0x192, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006511AE
c3_at 0x194, 6, mov eax, dword [dword ebx + 0xcc] ; VA=006511B0
c3_at 0x19a, 5, call near 0x7d1cf8 ; VA=006511B6
c3_at 0x19f, 2, c3rr 0x84, al, al ; test al, al ; VA=006511BB
c3_at 0x1a1, 2, jne short 0x6511c6 ; VA=006511BD
c3_at 0x1a3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006511BF
c3_at 0x1a5, 3, mov dword [byte ebp - 4], eax ; VA=006511C1
c3_at 0x1a8, 2, jmp short 0x6511d5 ; VA=006511C4
c3_at 0x1aa, 6, mov eax, dword [dword ebx + 0xcc] ; VA=006511C6
c3_at 0x1b0, 6, mov eax, dword [dword eax + 0xf8] ; VA=006511CC
c3_at 0x1b6, 3, mov dword [byte ebp - 4], eax ; VA=006511D2
c3_at 0x1b9, 3, fld dword [byte ebp - 4] ; VA=006511D5
c3_at 0x1bc, 1, pop ebx ; VA=006511D8
c3_at 0x1bd, 1, pop ecx ; VA=006511D9
c3_at 0x1be, 1, pop ebp ; VA=006511DA
c3_at 0x1bf, 3, ret 4 ; VA=006511DB
opaque 0x1c2, 0x2505de, 0x2
c3_at 0x1c4, 1, push ebp ; VA=006511E0
c3_at 0x1c5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006511E1
c3_at 0x1c7, 5, call near 0x705944 ; VA=006511E3
c3_at 0x1cc, 3, mov edx, dword [byte ebp + 8] ; VA=006511E8
c3_at 0x1cf, 5, call near 0x706090 ; VA=006511EB
c3_at 0x1d4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006511F0
c3_at 0x1d6, 2, je short 0x651203 ; VA=006511F2
c3_at 0x1d8, 6, mov eax, dword [dword eax + 0xcc] ; VA=006511F4
c3_at 0x1de, 3, mov dl, byte [byte ebp + 0xc] ; VA=006511FA
c3_at 0x1e1, 6, mov byte [dword eax + 0x114], dl ; VA=006511FD
c3_at 0x1e7, 1, pop ebp ; VA=00651203
c3_at 0x1e8, 3, ret 8 ; VA=00651204
opaque 0x1eb, 0x250607, 0x1
c3_at 0x1ec, 1, push ebp ; VA=00651208
c3_at 0x1ed, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651209
c3_at 0x1ef, 5, call near 0x705944 ; VA=0065120B
c3_at 0x1f4, 3, mov edx, dword [byte ebp + 8] ; VA=00651210
c3_at 0x1f7, 5, call near 0x706090 ; VA=00651213
c3_at 0x1fc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651218
c3_at 0x1fe, 2, je short 0x65122a ; VA=0065121A
c3_at 0x200, 6, mov eax, dword [dword eax + 0xcc] ; VA=0065121C
c3_at 0x206, 6, mov al, byte [dword eax + 0x114] ; VA=00651222
c3_at 0x20c, 2, jmp short 0x65122c ; VA=00651228
c3_at 0x20e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065122A
c3_at 0x210, 1, pop ebp ; VA=0065122C
c3_at 0x211, 3, ret 4 ; VA=0065122D
c3_at 0x214, 1, push ebp ; VA=00651230
c3_at 0x215, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651231
c3_at 0x217, 1, push ebx ; VA=00651233
c3_at 0x218, 1, push esi ; VA=00651234
c3_at 0x219, 1, push edi ; VA=00651235
c3_at 0x21a, 5, call near 0x705944 ; VA=00651236
c3_at 0x21f, 3, mov edx, dword [byte ebp + 8] ; VA=0065123B
c3_at 0x222, 5, call near 0x706090 ; VA=0065123E
c3_at 0x227, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00651243
c3_at 0x229, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00651245
c3_at 0x22b, 6, je near 0x651367 ; VA=00651247
c3_at 0x231, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065124D
c3_at 0x233, 5, call near 0x7ced58 ; VA=0065124F
c3_at 0x238, 3, mov eax, dword [byte ebx + 0x58] ; VA=00651254
c3_at 0x23b, 3, mov eax, dword [byte eax + 0x44] ; VA=00651257
c3_at 0x23e, 3, mov edx, dword [byte ebx + 0x44] ; VA=0065125A
c3_at 0x241, 3, lea esi, [byte eax + 0x1c] ; VA=0065125D
c3_at 0x244, 3, lea edi, [byte edx + 0x1c] ; VA=00651260
c3_at 0x247, 1, db 0xa5 ; VA=00651263 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x248, 1, db 0xa5 ; VA=00651264 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x249, 1, db 0xa5 ; VA=00651265 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x24a, 1, db 0xa5 ; VA=00651266 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x24b, 3, mov eax, dword [byte ebx + 0x58] ; VA=00651267
c3_at 0x24e, 3, mov eax, dword [byte eax + 0x48] ; VA=0065126A
c3_at 0x251, 3, mov edx, dword [byte ebx + 0x48] ; VA=0065126D
c3_at 0x254, 3, lea esi, [byte eax + 0x1c] ; VA=00651270
c3_at 0x257, 3, lea edi, [byte edx + 0x1c] ; VA=00651273
c3_at 0x25a, 1, db 0xa5 ; VA=00651276 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x25b, 1, db 0xa5 ; VA=00651277 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x25c, 1, db 0xa5 ; VA=00651278 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x25d, 1, db 0xa5 ; VA=00651279 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x25e, 3, mov eax, dword [byte ebx + 0x58] ; VA=0065127A
c3_at 0x261, 3, mov eax, dword [byte eax + 0x4c] ; VA=0065127D
c3_at 0x264, 3, mov edx, dword [byte ebx + 0x4c] ; VA=00651280
c3_at 0x267, 3, lea esi, [byte eax + 0x1c] ; VA=00651283
c3_at 0x26a, 3, lea edi, [byte edx + 0x1c] ; VA=00651286
c3_at 0x26d, 1, db 0xa5 ; VA=00651289 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x26e, 1, db 0xa5 ; VA=0065128A OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x26f, 1, db 0xa5 ; VA=0065128B OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x270, 1, db 0xa5 ; VA=0065128C OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x271, 3, mov eax, dword [byte ebx + 0x58] ; VA=0065128D
c3_at 0x274, 3, mov eax, dword [byte eax + 0x50] ; VA=00651290
c3_at 0x277, 3, mov edx, dword [byte ebx + 0x50] ; VA=00651293
c3_at 0x27a, 3, lea esi, [byte eax + 0x1c] ; VA=00651296
c3_at 0x27d, 3, lea edi, [byte edx + 0x1c] ; VA=00651299
c3_at 0x280, 1, db 0xa5 ; VA=0065129C OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x281, 1, db 0xa5 ; VA=0065129D OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x282, 1, db 0xa5 ; VA=0065129E OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x283, 1, db 0xa5 ; VA=0065129F OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x284, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006512A0
c3_at 0x286, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006512A2
c3_at 0x288, 5, call near 0x4c9df0 ; VA=006512A4
c3_at 0x28d, 5, call near 0x705944 ; VA=006512A9
c3_at 0x292, 3, mov eax, dword [byte eax + 0x4c] ; VA=006512AE
c3_at 0x295, 5, call near 0x7101ec ; VA=006512B1
c3_at 0x29a, 3, mov eax, dword [byte eax + 0x34] ; VA=006512B6
c3_at 0x29d, 6, mov edx, dword [dword eax + 0xb0] ; VA=006512B9
c3_at 0x2a3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006512BF
c3_at 0x2a5, 2, mov ecx, dword [eax] ; VA=006512C1
c3_at 0x2a7, 6, call dword [dword ecx + 0x84] ; VA=006512C3
c3_at 0x2ad, 7, mov byte [dword ebx + 0xa0], strict byte 1 ; VA=006512C9
c3_at 0x2b4, 7, mov byte [dword ebx + 0x10c], strict byte 1 ; VA=006512D0
c3_at 0x2bb, 3, mov edx, dword [byte ebx + 0x44] ; VA=006512D7
c3_at 0x2be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006512DA
c3_at 0x2c0, 2, mov ecx, dword [eax] ; VA=006512DC
c3_at 0x2c2, 6, call dword [dword ecx + 0xa4] ; VA=006512DE
c3_at 0x2c8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006512E4
c3_at 0x2ca, 5, call near 0x7c3328 ; VA=006512E6
c3_at 0x2cf, 2, c3rr 0x84, al, al ; test al, al ; VA=006512EB
c3_at 0x2d1, 2, je short 0x65132e ; VA=006512ED
c3_at 0x2d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006512EF
c3_at 0x2d5, 5, call near 0x7c32ec ; VA=006512F1
c3_at 0x2da, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006512F6
c3_at 0x2dc, 2, je short 0x651306 ; VA=006512F8
c3_at 0x2de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006512FA
c3_at 0x2e0, 5, call near 0x7c32ec ; VA=006512FC
c3_at 0x2e5, 5, call near 0x863a64 ; VA=00651301
c3_at 0x2ea, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00651306
c3_at 0x2f0, 3, mov eax, dword [byte eax + 0x28] ; VA=0065130C
c3_at 0x2f3, 3, mov eax, dword [byte eax + 0x14] ; VA=0065130F
c3_at 0x2f6, 5, call near 0x4056c0 ; VA=00651312
c3_at 0x2fb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651317
c3_at 0x2fd, 2, jle short 0x65132e ; VA=00651319
c3_at 0x2ff, 6, mov eax, dword [dword ebx + 0xc8] ; VA=0065131B
c3_at 0x305, 3, mov eax, dword [byte eax + 0x28] ; VA=00651321
c3_at 0x308, 3, mov edx, dword [byte eax + 0x14] ; VA=00651324
c3_at 0x30b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651327
c3_at 0x30d, 5, call near 0x7ca310 ; VA=00651329
c3_at 0x312, 6, mov eax, dword [dword ebx + 0xa8] ; VA=0065132E
c3_at 0x318, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651334
c3_at 0x31a, 2, je short 0x65133f ; VA=00651336
c3_at 0x31c, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00651338
c3_at 0x31e, 5, call near 0x78ec30 ; VA=0065133A
c3_at 0x323, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065133F
c3_at 0x325, 5, call near 0x7ced34 ; VA=00651341
c3_at 0x32a, 6, mov esi, dword [dword ebx + 0x98] ; VA=00651346
c3_at 0x330, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065134C
c3_at 0x332, 6, mov edx, dword [dword 0x81ec58] ; VA=0065134E
c3_at 0x338, 5, call near 0x40470c ; VA=00651354
c3_at 0x33d, 2, c3rr 0x84, al, al ; test al, al ; VA=00651359
c3_at 0x33f, 2, je short 0x651367 ; VA=0065135B
c3_at 0x341, 3, mov dword [byte esi + 0x6c], ebx ; VA=0065135D
c3_at 0x344, 7, mov dword [byte esi + 0x68], strict dword 0x7cef24 ; VA=00651360
c3_at 0x34b, 1, pop edi ; VA=00651367
c3_at 0x34c, 1, pop esi ; VA=00651368
c3_at 0x34d, 1, pop ebx ; VA=00651369
c3_at 0x34e, 1, pop ebp ; VA=0065136A
c3_at 0x34f, 3, ret 4 ; VA=0065136B
opaque 0x352, 0x25076e, 0x2
c3_at 0x354, 1, push ebx ; VA=00651370
c3_at 0x355, 1, push esi ; VA=00651371
c3_at 0x356, 1, push edi ; VA=00651372
c3_at 0x357, 5, call near 0x705944 ; VA=00651373
c3_at 0x35c, 5, call near 0x705d48 ; VA=00651378
c3_at 0x361, 2, c3rr 0x84, al, al ; test al, al ; VA=0065137D
c3_at 0x363, 6, je near 0x6514ab ; VA=0065137F
c3_at 0x369, 5, call near 0x705944 ; VA=00651385
c3_at 0x36e, 5, call near 0x705d38 ; VA=0065138A
c3_at 0x373, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065138F
c3_at 0x375, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651391
c3_at 0x377, 5, call near 0x7ced58 ; VA=00651393
c3_at 0x37c, 3, mov eax, dword [byte ebx + 0x58] ; VA=00651398
c3_at 0x37f, 3, mov eax, dword [byte eax + 0x44] ; VA=0065139B
c3_at 0x382, 3, mov edx, dword [byte ebx + 0x44] ; VA=0065139E
c3_at 0x385, 3, lea esi, [byte eax + 0x1c] ; VA=006513A1
c3_at 0x388, 3, lea edi, [byte edx + 0x1c] ; VA=006513A4
c3_at 0x38b, 1, db 0xa5 ; VA=006513A7 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x38c, 1, db 0xa5 ; VA=006513A8 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x38d, 1, db 0xa5 ; VA=006513A9 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x38e, 1, db 0xa5 ; VA=006513AA OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x38f, 3, mov eax, dword [byte ebx + 0x58] ; VA=006513AB
c3_at 0x392, 3, mov eax, dword [byte eax + 0x48] ; VA=006513AE
c3_at 0x395, 3, mov edx, dword [byte ebx + 0x48] ; VA=006513B1
c3_at 0x398, 3, lea esi, [byte eax + 0x1c] ; VA=006513B4
c3_at 0x39b, 3, lea edi, [byte edx + 0x1c] ; VA=006513B7
c3_at 0x39e, 1, db 0xa5 ; VA=006513BA OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x39f, 1, db 0xa5 ; VA=006513BB OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3a0, 1, db 0xa5 ; VA=006513BC OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3a1, 1, db 0xa5 ; VA=006513BD OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3a2, 3, mov eax, dword [byte ebx + 0x58] ; VA=006513BE
c3_at 0x3a5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006513C1
c3_at 0x3a8, 3, mov edx, dword [byte ebx + 0x4c] ; VA=006513C4
c3_at 0x3ab, 3, lea esi, [byte eax + 0x1c] ; VA=006513C7
c3_at 0x3ae, 3, lea edi, [byte edx + 0x1c] ; VA=006513CA
c3_at 0x3b1, 1, db 0xa5 ; VA=006513CD OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3b2, 1, db 0xa5 ; VA=006513CE OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3b3, 1, db 0xa5 ; VA=006513CF OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3b4, 1, db 0xa5 ; VA=006513D0 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3b5, 3, mov eax, dword [byte ebx + 0x58] ; VA=006513D1
c3_at 0x3b8, 3, mov eax, dword [byte eax + 0x50] ; VA=006513D4
c3_at 0x3bb, 3, mov edx, dword [byte ebx + 0x50] ; VA=006513D7
c3_at 0x3be, 3, lea esi, [byte eax + 0x1c] ; VA=006513DA
c3_at 0x3c1, 3, lea edi, [byte edx + 0x1c] ; VA=006513DD
c3_at 0x3c4, 1, db 0xa5 ; VA=006513E0 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3c5, 1, db 0xa5 ; VA=006513E1 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3c6, 1, db 0xa5 ; VA=006513E2 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3c7, 1, db 0xa5 ; VA=006513E3 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3c8, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006513E4
c3_at 0x3ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006513E6
c3_at 0x3cc, 5, call near 0x4c9df0 ; VA=006513E8
c3_at 0x3d1, 5, call near 0x705944 ; VA=006513ED
c3_at 0x3d6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006513F2
c3_at 0x3d9, 5, call near 0x7101ec ; VA=006513F5
c3_at 0x3de, 3, mov eax, dword [byte eax + 0x34] ; VA=006513FA
c3_at 0x3e1, 6, mov edx, dword [dword eax + 0xb0] ; VA=006513FD
c3_at 0x3e7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651403
c3_at 0x3e9, 2, mov ecx, dword [eax] ; VA=00651405
c3_at 0x3eb, 6, call dword [dword ecx + 0x84] ; VA=00651407
c3_at 0x3f1, 7, mov byte [dword ebx + 0xa0], strict byte 1 ; VA=0065140D
c3_at 0x3f8, 7, mov byte [dword ebx + 0x10c], strict byte 1 ; VA=00651414
c3_at 0x3ff, 3, mov edx, dword [byte ebx + 0x44] ; VA=0065141B
c3_at 0x402, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065141E
c3_at 0x404, 2, mov ecx, dword [eax] ; VA=00651420
c3_at 0x406, 6, call dword [dword ecx + 0xa4] ; VA=00651422
c3_at 0x40c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651428
c3_at 0x40e, 5, call near 0x7c3328 ; VA=0065142A
c3_at 0x413, 2, c3rr 0x84, al, al ; test al, al ; VA=0065142F
c3_at 0x415, 2, je short 0x651472 ; VA=00651431
c3_at 0x417, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651433
c3_at 0x419, 5, call near 0x7c32ec ; VA=00651435
c3_at 0x41e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065143A
c3_at 0x420, 2, je short 0x65144a ; VA=0065143C
c3_at 0x422, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065143E
c3_at 0x424, 5, call near 0x7c32ec ; VA=00651440
c3_at 0x429, 5, call near 0x863a64 ; VA=00651445
c3_at 0x42e, 6, mov eax, dword [dword ebx + 0xc8] ; VA=0065144A
c3_at 0x434, 3, mov eax, dword [byte eax + 0x28] ; VA=00651450
c3_at 0x437, 3, mov eax, dword [byte eax + 0x14] ; VA=00651453
c3_at 0x43a, 5, call near 0x4056c0 ; VA=00651456
c3_at 0x43f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065145B
c3_at 0x441, 2, jle short 0x651472 ; VA=0065145D
c3_at 0x443, 6, mov eax, dword [dword ebx + 0xc8] ; VA=0065145F
c3_at 0x449, 3, mov eax, dword [byte eax + 0x28] ; VA=00651465
c3_at 0x44c, 3, mov edx, dword [byte eax + 0x14] ; VA=00651468
c3_at 0x44f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065146B
c3_at 0x451, 5, call near 0x7ca310 ; VA=0065146D
c3_at 0x456, 6, mov eax, dword [dword ebx + 0xa8] ; VA=00651472
c3_at 0x45c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651478
c3_at 0x45e, 2, je short 0x651483 ; VA=0065147A
c3_at 0x460, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0065147C
c3_at 0x462, 5, call near 0x78ec30 ; VA=0065147E
c3_at 0x467, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651483
c3_at 0x469, 5, call near 0x7ced34 ; VA=00651485
c3_at 0x46e, 6, mov esi, dword [dword ebx + 0x98] ; VA=0065148A
c3_at 0x474, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00651490
c3_at 0x476, 6, mov edx, dword [dword 0x81ec58] ; VA=00651492
c3_at 0x47c, 5, call near 0x40470c ; VA=00651498
c3_at 0x481, 2, c3rr 0x84, al, al ; test al, al ; VA=0065149D
c3_at 0x483, 2, je short 0x6514ab ; VA=0065149F
c3_at 0x485, 3, mov dword [byte esi + 0x6c], ebx ; VA=006514A1
c3_at 0x488, 7, mov dword [byte esi + 0x68], strict dword 0x7cef24 ; VA=006514A4
c3_at 0x48f, 1, pop edi ; VA=006514AB
c3_at 0x490, 1, pop esi ; VA=006514AC
c3_at 0x491, 1, pop ebx ; VA=006514AD
c3_at 0x492, 1, ret ; VA=006514AE
opaque 0x493, 0x2508af, 0x1
c3_at 0x494, 1, push ebp ; VA=006514B0
c3_at 0x495, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006514B1
c3_at 0x497, 1, push ebx ; VA=006514B3
c3_at 0x498, 5, call near 0x705944 ; VA=006514B4
c3_at 0x49d, 3, mov edx, dword [byte ebp + 8] ; VA=006514B9
c3_at 0x4a0, 5, call near 0x706090 ; VA=006514BC
c3_at 0x4a5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006514C1
c3_at 0x4a7, 2, je short 0x6514ec ; VA=006514C3
c3_at 0x4a9, 5, call near 0x7c76a8 ; VA=006514C5
c3_at 0x4ae, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006514CA
c3_at 0x4b0, 7, cmp byte [dword ebx + 0xec], strict byte 3 ; VA=006514CC
c3_at 0x4b7, 2, jne short 0x6514e4 ; VA=006514D3
c3_at 0x4b9, 6, mov eax, dword [dword ebx + 0x144] ; VA=006514D5
c3_at 0x4bf, 5, call near 0x4f8010 ; VA=006514DB
c3_at 0x4c4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006514E0
c3_at 0x4c6, 2, jg short 0x6514e8 ; VA=006514E2
c3_at 0x4c8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006514E4
c3_at 0x4ca, 2, jmp short 0x6514ee ; VA=006514E6
c3_at 0x4cc, 2, mov al, strict byte 1 ; VA=006514E8
c3_at 0x4ce, 2, jmp short 0x6514ee ; VA=006514EA
c3_at 0x4d0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006514EC
c3_at 0x4d2, 1, pop ebx ; VA=006514EE
c3_at 0x4d3, 1, pop ebp ; VA=006514EF
c3_at 0x4d4, 3, ret 4 ; VA=006514F0
opaque 0x4d7, 0x2508f3, 0x1
c3_at 0x4d8, 1, push ebp ; VA=006514F4
c3_at 0x4d9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006514F5
c3_at 0x4db, 5, call near 0x705944 ; VA=006514F7
c3_at 0x4e0, 3, mov edx, dword [byte ebp + 8] ; VA=006514FC
c3_at 0x4e3, 5, call near 0x706090 ; VA=006514FF
c3_at 0x4e8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651504
c3_at 0x4ea, 2, je short 0x65150d ; VA=00651506
c3_at 0x4ec, 5, call near 0x7cf588 ; VA=00651508
c3_at 0x4f1, 1, pop ebp ; VA=0065150D
c3_at 0x4f2, 3, ret 4 ; VA=0065150E
opaque 0x4f5, 0x250911, 0x3
c3_at 0x4f8, 1, push ebp ; VA=00651514
c3_at 0x4f9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651515
c3_at 0x4fb, 5, call near 0x705944 ; VA=00651517
c3_at 0x500, 3, mov edx, dword [byte ebp + 8] ; VA=0065151C
c3_at 0x503, 5, call near 0x706090 ; VA=0065151F
c3_at 0x508, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651524
c3_at 0x50a, 2, je short 0x65152d ; VA=00651526
c3_at 0x50c, 5, call near 0x7cf808 ; VA=00651528
c3_at 0x511, 1, pop ebp ; VA=0065152D
c3_at 0x512, 3, ret 4 ; VA=0065152E
opaque 0x515, 0x250931, 0x3
c3_at 0x518, 1, push ebp ; VA=00651534
c3_at 0x519, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651535
c3_at 0x51b, 5, call near 0x705944 ; VA=00651537
c3_at 0x520, 3, mov edx, dword [byte ebp + 8] ; VA=0065153C
c3_at 0x523, 5, call near 0x706090 ; VA=0065153F
c3_at 0x528, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651544
c3_at 0x52a, 2, je short 0x65154d ; VA=00651546
c3_at 0x52c, 5, call near 0x7cf89c ; VA=00651548
c3_at 0x531, 1, pop ebp ; VA=0065154D
c3_at 0x532, 3, ret 4 ; VA=0065154E
opaque 0x535, 0x250951, 0x3
c3_at 0x538, 1, push ebp ; VA=00651554
c3_at 0x539, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651555
c3_at 0x53b, 3, add esp, strict byte -8 ; VA=00651557
c3_at 0x53e, 1, push ebx ; VA=0065155A
c3_at 0x53f, 1, push esi ; VA=0065155B
c3_at 0x540, 1, push edi ; VA=0065155C
c3_at 0x541, 3, mov esi, dword [byte ebp + 0xc] ; VA=0065155D
c3_at 0x544, 5, call near 0x705944 ; VA=00651560
c3_at 0x549, 3, mov edx, dword [byte ebp + 8] ; VA=00651565
c3_at 0x54c, 5, call near 0x706090 ; VA=00651568
c3_at 0x551, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065156D
c3_at 0x553, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065156F
c3_at 0x555, 6, je near 0x651606 ; VA=00651571
c3_at 0x55b, 6, mov edi, dword [dword ebx + 0x194] ; VA=00651577
c3_at 0x561, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=0065157D
c3_at 0x563, 2, je short 0x6515a5 ; VA=0065157F
c3_at 0x565, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00651581
c3_at 0x567, 2, jl short 0x6515a5 ; VA=00651583
c3_at 0x569, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00651585
c3_at 0x56b, 5, call near 0x859110 ; VA=00651587
c3_at 0x570, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=0065158C
c3_at 0x572, 2, jge short 0x6515a5 ; VA=0065158E
c3_at 0x574, 3, push dword [byte ebp + 0x10] ; VA=00651590
c3_at 0x577, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00651593
c3_at 0x579, 6, mov eax, dword [dword ebx + 0x194] ; VA=00651595
c3_at 0x57f, 5, call near 0x8590e0 ; VA=0065159B
c3_at 0x584, 5, call near 0x858db0 ; VA=006515A0
c3_at 0x589, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=006515A5
c3_at 0x58d, 2, je short 0x651606 ; VA=006515A9
c3_at 0x58f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006515AB
c3_at 0x591, 5, call near 0x4c9d90 ; VA=006515AD
c3_at 0x596, 1, dec eax ; VA=006515B2
c3_at 0x597, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006515B3
c3_at 0x599, 2, jle short 0x651606 ; VA=006515B5
c3_at 0x59b, 3, mov dword [byte ebp - 8], eax ; VA=006515B7
c3_at 0x59e, 7, mov dword [byte ebp - 4], strict dword 1 ; VA=006515BA
c3_at 0x5a5, 3, mov edx, dword [byte ebp - 4] ; VA=006515C1
c3_at 0x5a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006515C4
c3_at 0x5aa, 5, call near 0x4c9d70 ; VA=006515C6
c3_at 0x5af, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006515CB
c3_at 0x5b1, 7, cmp dword [dword edi + 0x194], strict byte 0 ; VA=006515CD
c3_at 0x5b8, 2, je short 0x6515fe ; VA=006515D4
c3_at 0x5ba, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006515D6
c3_at 0x5bc, 2, jl short 0x6515fe ; VA=006515D8
c3_at 0x5be, 6, mov eax, dword [dword edi + 0x194] ; VA=006515DA
c3_at 0x5c4, 5, call near 0x859110 ; VA=006515E0
c3_at 0x5c9, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=006515E5
c3_at 0x5cb, 2, jge short 0x6515fe ; VA=006515E7
c3_at 0x5cd, 3, push dword [byte ebp + 0x10] ; VA=006515E9
c3_at 0x5d0, 6, mov eax, dword [dword edi + 0x194] ; VA=006515EC
c3_at 0x5d6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006515F2
c3_at 0x5d8, 5, call near 0x8590e0 ; VA=006515F4
c3_at 0x5dd, 5, call near 0x858db0 ; VA=006515F9
c3_at 0x5e2, 3, inc dword [byte ebp - 4] ; VA=006515FE
c3_at 0x5e5, 3, dec dword [byte ebp - 8] ; VA=00651601
c3_at 0x5e8, 2, jne short 0x6515c1 ; VA=00651604
c3_at 0x5ea, 1, pop edi ; VA=00651606
c3_at 0x5eb, 1, pop esi ; VA=00651607
c3_at 0x5ec, 1, pop ebx ; VA=00651608
c3_at 0x5ed, 1, pop ecx ; VA=00651609
c3_at 0x5ee, 1, pop ecx ; VA=0065160A
c3_at 0x5ef, 1, pop ebp ; VA=0065160B
c3_at 0x5f0, 3, ret 0x10 ; VA=0065160C
opaque 0x5f3, 0x250a0f, 0x1
c3_at 0x5f4, 1, push ebp ; VA=00651610
c3_at 0x5f5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651611
c3_at 0x5f7, 3, add esp, strict byte -8 ; VA=00651613
c3_at 0x5fa, 1, push ebx ; VA=00651616
c3_at 0x5fb, 1, push esi ; VA=00651617
c3_at 0x5fc, 1, push edi ; VA=00651618
c3_at 0x5fd, 3, mov esi, dword [byte ebp + 8] ; VA=00651619
c3_at 0x600, 5, call near 0x705944 ; VA=0065161C
c3_at 0x605, 5, call near 0x705d48 ; VA=00651621
c3_at 0x60a, 2, c3rr 0x84, al, al ; test al, al ; VA=00651626
c3_at 0x60c, 6, je near 0x6516d1 ; VA=00651628
c3_at 0x612, 5, call near 0x705944 ; VA=0065162E
c3_at 0x617, 5, call near 0x705d38 ; VA=00651633
c3_at 0x61c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00651638
c3_at 0x61e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065163A
c3_at 0x620, 6, je near 0x6516d1 ; VA=0065163C
c3_at 0x626, 6, mov edi, dword [dword ebx + 0x194] ; VA=00651642
c3_at 0x62c, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00651648
c3_at 0x62e, 2, je short 0x651670 ; VA=0065164A
c3_at 0x630, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0065164C
c3_at 0x632, 2, jl short 0x651670 ; VA=0065164E
c3_at 0x634, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00651650
c3_at 0x636, 5, call near 0x859110 ; VA=00651652
c3_at 0x63b, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00651657
c3_at 0x63d, 2, jge short 0x651670 ; VA=00651659
c3_at 0x63f, 3, push dword [byte ebp + 0xc] ; VA=0065165B
c3_at 0x642, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0065165E
c3_at 0x644, 6, mov eax, dword [dword ebx + 0x194] ; VA=00651660
c3_at 0x64a, 5, call near 0x8590e0 ; VA=00651666
c3_at 0x64f, 5, call near 0x858db0 ; VA=0065166B
c3_at 0x654, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=00651670
c3_at 0x658, 2, je short 0x6516d1 ; VA=00651674
c3_at 0x65a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651676
c3_at 0x65c, 5, call near 0x4c9d90 ; VA=00651678
c3_at 0x661, 1, dec eax ; VA=0065167D
c3_at 0x662, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065167E
c3_at 0x664, 2, jle short 0x6516d1 ; VA=00651680
c3_at 0x666, 3, mov dword [byte ebp - 8], eax ; VA=00651682
c3_at 0x669, 7, mov dword [byte ebp - 4], strict dword 1 ; VA=00651685
c3_at 0x670, 3, mov edx, dword [byte ebp - 4] ; VA=0065168C
c3_at 0x673, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065168F
c3_at 0x675, 5, call near 0x4c9d70 ; VA=00651691
c3_at 0x67a, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00651696
c3_at 0x67c, 7, cmp dword [dword edi + 0x194], strict byte 0 ; VA=00651698
c3_at 0x683, 2, je short 0x6516c9 ; VA=0065169F
c3_at 0x685, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006516A1
c3_at 0x687, 2, jl short 0x6516c9 ; VA=006516A3
c3_at 0x689, 6, mov eax, dword [dword edi + 0x194] ; VA=006516A5
c3_at 0x68f, 5, call near 0x859110 ; VA=006516AB
c3_at 0x694, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=006516B0
c3_at 0x696, 2, jge short 0x6516c9 ; VA=006516B2
c3_at 0x698, 3, push dword [byte ebp + 0xc] ; VA=006516B4
c3_at 0x69b, 6, mov eax, dword [dword edi + 0x194] ; VA=006516B7
c3_at 0x6a1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006516BD
c3_at 0x6a3, 5, call near 0x8590e0 ; VA=006516BF
c3_at 0x6a8, 5, call near 0x858db0 ; VA=006516C4
c3_at 0x6ad, 3, inc dword [byte ebp - 4] ; VA=006516C9
c3_at 0x6b0, 3, dec dword [byte ebp - 8] ; VA=006516CC
c3_at 0x6b3, 2, jne short 0x65168c ; VA=006516CF
c3_at 0x6b5, 1, pop edi ; VA=006516D1
c3_at 0x6b6, 1, pop esi ; VA=006516D2
c3_at 0x6b7, 1, pop ebx ; VA=006516D3
c3_at 0x6b8, 1, pop ecx ; VA=006516D4
c3_at 0x6b9, 1, pop ecx ; VA=006516D5
c3_at 0x6ba, 1, pop ebp ; VA=006516D6
c3_at 0x6bb, 3, ret 0xc ; VA=006516D7
opaque 0x6be, 0x250ada, 0x2
c3_at 0x6c0, 1, push ebp ; VA=006516DC
c3_at 0x6c1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006516DD
c3_at 0x6c3, 3, add esp, strict byte -0x18 ; VA=006516DF
c3_at 0x6c6, 1, push ebx ; VA=006516E2
c3_at 0x6c7, 1, push esi ; VA=006516E3
c3_at 0x6c8, 1, push edi ; VA=006516E4
c3_at 0x6c9, 3, mov esi, dword [byte ebp + 0xc] ; VA=006516E5
c3_at 0x6cc, 5, call near 0x705944 ; VA=006516E8
c3_at 0x6d1, 3, mov edx, dword [byte ebp + 8] ; VA=006516ED
c3_at 0x6d4, 5, call near 0x706090 ; VA=006516F0
c3_at 0x6d9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006516F5
c3_at 0x6db, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006516F7
c3_at 0x6dd, 6, je near 0x6517a2 ; VA=006516F9
c3_at 0x6e3, 3, push dword [byte ebp + 0x10] ; VA=006516FF
c3_at 0x6e6, 3, push dword [byte ebp + 0x14] ; VA=00651702
c3_at 0x6e9, 3, push dword [byte ebp + 0x18] ; VA=00651705
c3_at 0x6ec, 3, push dword [byte ebp + 0x1c] ; VA=00651708
c3_at 0x6ef, 3, lea eax, [byte ebp - 0x18] ; VA=0065170B
c3_at 0x6f2, 5, call near 0x4a21e8 ; VA=0065170E
c3_at 0x6f7, 6, mov edi, dword [dword ebx + 0x194] ; VA=00651713
c3_at 0x6fd, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00651719
c3_at 0x6ff, 2, je short 0x651741 ; VA=0065171B
c3_at 0x701, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0065171D
c3_at 0x703, 2, jl short 0x651741 ; VA=0065171F
c3_at 0x705, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00651721
c3_at 0x707, 5, call near 0x859110 ; VA=00651723
c3_at 0x70c, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00651728
c3_at 0x70e, 2, jge short 0x651741 ; VA=0065172A
c3_at 0x710, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0065172C
c3_at 0x712, 6, mov eax, dword [dword ebx + 0x194] ; VA=0065172E
c3_at 0x718, 5, call near 0x8590e0 ; VA=00651734
c3_at 0x71d, 3, lea edx, [byte ebp - 0x18] ; VA=00651739
c3_at 0x720, 5, call near 0x858dd4 ; VA=0065173C
c3_at 0x725, 4, cmp byte [byte ebp + 0x20], strict byte 0 ; VA=00651741
c3_at 0x729, 2, je short 0x6517a2 ; VA=00651745
c3_at 0x72b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651747
c3_at 0x72d, 5, call near 0x4c9d90 ; VA=00651749
c3_at 0x732, 1, dec eax ; VA=0065174E
c3_at 0x733, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065174F
c3_at 0x735, 2, jle short 0x6517a2 ; VA=00651751
c3_at 0x737, 3, mov dword [byte ebp - 8], eax ; VA=00651753
c3_at 0x73a, 7, mov dword [byte ebp - 4], strict dword 1 ; VA=00651756
c3_at 0x741, 3, mov edx, dword [byte ebp - 4] ; VA=0065175D
c3_at 0x744, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651760
c3_at 0x746, 5, call near 0x4c9d70 ; VA=00651762
c3_at 0x74b, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00651767
c3_at 0x74d, 7, cmp dword [dword edi + 0x194], strict byte 0 ; VA=00651769
c3_at 0x754, 2, je short 0x65179a ; VA=00651770
c3_at 0x756, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00651772
c3_at 0x758, 2, jl short 0x65179a ; VA=00651774
c3_at 0x75a, 6, mov eax, dword [dword edi + 0x194] ; VA=00651776
c3_at 0x760, 5, call near 0x859110 ; VA=0065177C
c3_at 0x765, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00651781
c3_at 0x767, 2, jge short 0x65179a ; VA=00651783
c3_at 0x769, 6, mov eax, dword [dword edi + 0x194] ; VA=00651785
c3_at 0x76f, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0065178B
c3_at 0x771, 5, call near 0x8590e0 ; VA=0065178D
c3_at 0x776, 3, lea edx, [byte ebp - 0x18] ; VA=00651792
c3_at 0x779, 5, call near 0x858dd4 ; VA=00651795
c3_at 0x77e, 3, inc dword [byte ebp - 4] ; VA=0065179A
c3_at 0x781, 3, dec dword [byte ebp - 8] ; VA=0065179D
c3_at 0x784, 2, jne short 0x65175d ; VA=006517A0
c3_at 0x786, 1, pop edi ; VA=006517A2
c3_at 0x787, 1, pop esi ; VA=006517A3
c3_at 0x788, 1, pop ebx ; VA=006517A4
c3_at 0x789, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006517A5
c3_at 0x78b, 1, pop ebp ; VA=006517A7
c3_at 0x78c, 3, ret 0x1c ; VA=006517A8
opaque 0x78f, 0x250bab, 0x1
c3_at 0x790, 1, push ebp ; VA=006517AC
c3_at 0x791, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006517AD
c3_at 0x793, 3, add esp, strict byte -0x18 ; VA=006517AF
c3_at 0x796, 1, push ebx ; VA=006517B2
c3_at 0x797, 1, push esi ; VA=006517B3
c3_at 0x798, 1, push edi ; VA=006517B4
c3_at 0x799, 3, mov esi, dword [byte ebp + 8] ; VA=006517B5
c3_at 0x79c, 5, call near 0x705944 ; VA=006517B8
c3_at 0x7a1, 5, call near 0x705d48 ; VA=006517BD
c3_at 0x7a6, 2, c3rr 0x84, al, al ; test al, al ; VA=006517C2
c3_at 0x7a8, 6, je near 0x651881 ; VA=006517C4
c3_at 0x7ae, 5, call near 0x705944 ; VA=006517CA
c3_at 0x7b3, 5, call near 0x705d38 ; VA=006517CF
c3_at 0x7b8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006517D4
c3_at 0x7ba, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006517D6
c3_at 0x7bc, 6, je near 0x651881 ; VA=006517D8
c3_at 0x7c2, 3, push dword [byte ebp + 0xc] ; VA=006517DE
c3_at 0x7c5, 3, push dword [byte ebp + 0x10] ; VA=006517E1
c3_at 0x7c8, 3, push dword [byte ebp + 0x14] ; VA=006517E4
c3_at 0x7cb, 3, push dword [byte ebp + 0x18] ; VA=006517E7
c3_at 0x7ce, 3, lea eax, [byte ebp - 0x18] ; VA=006517EA
c3_at 0x7d1, 5, call near 0x4a21e8 ; VA=006517ED
c3_at 0x7d6, 6, mov edi, dword [dword ebx + 0x194] ; VA=006517F2
c3_at 0x7dc, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006517F8
c3_at 0x7de, 2, je short 0x651820 ; VA=006517FA
c3_at 0x7e0, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006517FC
c3_at 0x7e2, 2, jl short 0x651820 ; VA=006517FE
c3_at 0x7e4, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00651800
c3_at 0x7e6, 5, call near 0x859110 ; VA=00651802
c3_at 0x7eb, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00651807
c3_at 0x7ed, 2, jge short 0x651820 ; VA=00651809
c3_at 0x7ef, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0065180B
c3_at 0x7f1, 6, mov eax, dword [dword ebx + 0x194] ; VA=0065180D
c3_at 0x7f7, 5, call near 0x8590e0 ; VA=00651813
c3_at 0x7fc, 3, lea edx, [byte ebp - 0x18] ; VA=00651818
c3_at 0x7ff, 5, call near 0x858dd4 ; VA=0065181B
c3_at 0x804, 4, cmp byte [byte ebp + 0x1c], strict byte 0 ; VA=00651820
c3_at 0x808, 2, je short 0x651881 ; VA=00651824
c3_at 0x80a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651826
c3_at 0x80c, 5, call near 0x4c9d90 ; VA=00651828
c3_at 0x811, 1, dec eax ; VA=0065182D
c3_at 0x812, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065182E
c3_at 0x814, 2, jle short 0x651881 ; VA=00651830
c3_at 0x816, 3, mov dword [byte ebp - 8], eax ; VA=00651832
c3_at 0x819, 7, mov dword [byte ebp - 4], strict dword 1 ; VA=00651835
c3_at 0x820, 3, mov edx, dword [byte ebp - 4] ; VA=0065183C
c3_at 0x823, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065183F
c3_at 0x825, 5, call near 0x4c9d70 ; VA=00651841
c3_at 0x82a, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00651846
c3_at 0x82c, 7, cmp dword [dword edi + 0x194], strict byte 0 ; VA=00651848
c3_at 0x833, 2, je short 0x651879 ; VA=0065184F
c3_at 0x835, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00651851
c3_at 0x837, 2, jl short 0x651879 ; VA=00651853
c3_at 0x839, 6, mov eax, dword [dword edi + 0x194] ; VA=00651855
c3_at 0x83f, 5, call near 0x859110 ; VA=0065185B
c3_at 0x844, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00651860
c3_at 0x846, 2, jge short 0x651879 ; VA=00651862
c3_at 0x848, 6, mov eax, dword [dword edi + 0x194] ; VA=00651864
c3_at 0x84e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0065186A
c3_at 0x850, 5, call near 0x8590e0 ; VA=0065186C
c3_at 0x855, 3, lea edx, [byte ebp - 0x18] ; VA=00651871
c3_at 0x858, 5, call near 0x858dd4 ; VA=00651874
c3_at 0x85d, 3, inc dword [byte ebp - 4] ; VA=00651879
c3_at 0x860, 3, dec dword [byte ebp - 8] ; VA=0065187C
c3_at 0x863, 2, jne short 0x65183c ; VA=0065187F
c3_at 0x865, 1, pop edi ; VA=00651881
c3_at 0x866, 1, pop esi ; VA=00651882
c3_at 0x867, 1, pop ebx ; VA=00651883
c3_at 0x868, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00651884
c3_at 0x86a, 1, pop ebp ; VA=00651886
c3_at 0x86b, 3, ret 0x18 ; VA=00651887
opaque 0x86e, 0x250c8a, 0x2
c3_at 0x870, 1, push ebp ; VA=0065188C
c3_at 0x871, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065188D
c3_at 0x873, 3, add esp, strict byte -8 ; VA=0065188F
c3_at 0x876, 1, push ebx ; VA=00651892
c3_at 0x877, 1, push esi ; VA=00651893
c3_at 0x878, 1, push edi ; VA=00651894
c3_at 0x879, 3, mov esi, dword [byte ebp + 0xc] ; VA=00651895
c3_at 0x87c, 5, call near 0x705944 ; VA=00651898
c3_at 0x881, 3, mov edx, dword [byte ebp + 8] ; VA=0065189D
c3_at 0x884, 5, call near 0x706090 ; VA=006518A0
c3_at 0x889, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006518A5
c3_at 0x88b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006518A7
c3_at 0x88d, 6, je near 0x65193e ; VA=006518A9
c3_at 0x893, 6, mov edi, dword [dword ebx + 0x194] ; VA=006518AF
c3_at 0x899, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006518B5
c3_at 0x89b, 2, je short 0x6518dd ; VA=006518B7
c3_at 0x89d, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006518B9
c3_at 0x89f, 2, jl short 0x6518dd ; VA=006518BB
c3_at 0x8a1, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006518BD
c3_at 0x8a3, 5, call near 0x859110 ; VA=006518BF
c3_at 0x8a8, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=006518C4
c3_at 0x8aa, 2, jge short 0x6518dd ; VA=006518C6
c3_at 0x8ac, 3, push dword [byte ebp + 0x10] ; VA=006518C8
c3_at 0x8af, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006518CB
c3_at 0x8b1, 6, mov eax, dword [dword ebx + 0x194] ; VA=006518CD
c3_at 0x8b7, 5, call near 0x8590e0 ; VA=006518D3
c3_at 0x8bc, 5, call near 0x858db0 ; VA=006518D8
c3_at 0x8c1, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=006518DD
c3_at 0x8c5, 2, je short 0x65193e ; VA=006518E1
c3_at 0x8c7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006518E3
c3_at 0x8c9, 5, call near 0x4c9d90 ; VA=006518E5
c3_at 0x8ce, 1, dec eax ; VA=006518EA
c3_at 0x8cf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006518EB
c3_at 0x8d1, 2, jle short 0x65193e ; VA=006518ED
c3_at 0x8d3, 3, mov dword [byte ebp - 8], eax ; VA=006518EF
c3_at 0x8d6, 7, mov dword [byte ebp - 4], strict dword 1 ; VA=006518F2
c3_at 0x8dd, 3, mov edx, dword [byte ebp - 4] ; VA=006518F9
c3_at 0x8e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006518FC
c3_at 0x8e2, 5, call near 0x4c9d70 ; VA=006518FE
c3_at 0x8e7, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00651903
c3_at 0x8e9, 7, cmp dword [dword edi + 0x194], strict byte 0 ; VA=00651905
c3_at 0x8f0, 2, je short 0x651936 ; VA=0065190C
c3_at 0x8f2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0065190E
c3_at 0x8f4, 2, jl short 0x651936 ; VA=00651910
c3_at 0x8f6, 6, mov eax, dword [dword edi + 0x194] ; VA=00651912
c3_at 0x8fc, 5, call near 0x859110 ; VA=00651918
c3_at 0x901, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=0065191D
c3_at 0x903, 2, jge short 0x651936 ; VA=0065191F
c3_at 0x905, 3, push dword [byte ebp + 0x10] ; VA=00651921
c3_at 0x908, 6, mov eax, dword [dword edi + 0x194] ; VA=00651924
c3_at 0x90e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0065192A
c3_at 0x910, 5, call near 0x8590e0 ; VA=0065192C
c3_at 0x915, 5, call near 0x858db0 ; VA=00651931
c3_at 0x91a, 3, inc dword [byte ebp - 4] ; VA=00651936
c3_at 0x91d, 3, dec dword [byte ebp - 8] ; VA=00651939
c3_at 0x920, 2, jne short 0x6518f9 ; VA=0065193C
c3_at 0x922, 1, pop edi ; VA=0065193E
c3_at 0x923, 1, pop esi ; VA=0065193F
c3_at 0x924, 1, pop ebx ; VA=00651940
c3_at 0x925, 1, pop ecx ; VA=00651941
c3_at 0x926, 1, pop ecx ; VA=00651942
c3_at 0x927, 1, pop ebp ; VA=00651943
c3_at 0x928, 3, ret 0x10 ; VA=00651944
opaque 0x92b, 0x250d47, 0x1
c3_at 0x92c, 1, push ebp ; VA=00651948
c3_at 0x92d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651949
c3_at 0x92f, 1, push ecx ; VA=0065194B
c3_at 0x930, 1, push ebx ; VA=0065194C
c3_at 0x931, 1, push esi ; VA=0065194D
c3_at 0x932, 3, mov esi, dword [byte ebp + 0xc] ; VA=0065194E
c3_at 0x935, 5, call near 0x705944 ; VA=00651951
c3_at 0x93a, 3, mov edx, dword [byte ebp + 8] ; VA=00651956
c3_at 0x93d, 5, call near 0x706090 ; VA=00651959
c3_at 0x942, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065195E
c3_at 0x944, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00651960
c3_at 0x946, 2, je short 0x651998 ; VA=00651962
c3_at 0x948, 7, cmp dword [dword ebx + 0x194], strict byte 0 ; VA=00651964
c3_at 0x94f, 2, je short 0x651998 ; VA=0065196B
c3_at 0x951, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0065196D
c3_at 0x953, 2, jl short 0x651998 ; VA=0065196F
c3_at 0x955, 6, mov eax, dword [dword ebx + 0x194] ; VA=00651971
c3_at 0x95b, 5, call near 0x859110 ; VA=00651977
c3_at 0x960, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=0065197C
c3_at 0x962, 2, jge short 0x651998 ; VA=0065197E
c3_at 0x964, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00651980
c3_at 0x966, 6, mov eax, dword [dword ebx + 0x194] ; VA=00651982
c3_at 0x96c, 5, call near 0x8590e0 ; VA=00651988
c3_at 0x971, 5, call near 0x858de4 ; VA=0065198D
c3_at 0x976, 3, fstp dword [byte ebp - 4] ; VA=00651992
c3_at 0x979, 1, wait ; VA=00651995
c3_at 0x97a, 2, jmp short 0x65199d ; VA=00651996
c3_at 0x97c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00651998
c3_at 0x97e, 3, mov dword [byte ebp - 4], eax ; VA=0065199A
c3_at 0x981, 3, fld dword [byte ebp - 4] ; VA=0065199D
c3_at 0x984, 1, pop esi ; VA=006519A0
c3_at 0x985, 1, pop ebx ; VA=006519A1
c3_at 0x986, 1, pop ecx ; VA=006519A2
c3_at 0x987, 1, pop ebp ; VA=006519A3
c3_at 0x988, 3, ret 8 ; VA=006519A4
opaque 0x98b, 0x250da7, 0x1
c3_at 0x98c, 1, push ebp ; VA=006519A8
c3_at 0x98d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006519A9
c3_at 0x98f, 3, add esp, strict byte -0x14 ; VA=006519AB
c3_at 0x992, 1, push ebx ; VA=006519AE
c3_at 0x993, 1, push esi ; VA=006519AF
c3_at 0x994, 1, push edi ; VA=006519B0
c3_at 0x995, 3, mov esi, dword [byte ebp + 0xc] ; VA=006519B1
c3_at 0x998, 5, call near 0x705944 ; VA=006519B4
c3_at 0x99d, 3, mov edx, dword [byte ebp + 8] ; VA=006519B9
c3_at 0x9a0, 5, call near 0x706090 ; VA=006519BC
c3_at 0x9a5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006519C1
c3_at 0x9a7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006519C3
c3_at 0x9a9, 6, je near 0x651a80 ; VA=006519C5
c3_at 0x9af, 6, mov edi, dword [dword ebx + 0x194] ; VA=006519CB
c3_at 0x9b5, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006519D1
c3_at 0x9b7, 2, je short 0x651a0c ; VA=006519D3
c3_at 0x9b9, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006519D5
c3_at 0x9bb, 2, jl short 0x651a0c ; VA=006519D7
c3_at 0x9bd, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006519D9
c3_at 0x9bf, 5, call near 0x859110 ; VA=006519DB
c3_at 0x9c4, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=006519E0
c3_at 0x9c6, 2, jge short 0x651a0c ; VA=006519E2
c3_at 0x9c8, 3, push dword [byte ebp + 0x10] ; VA=006519E4
c3_at 0x9cb, 3, push dword [byte ebp + 0x14] ; VA=006519E7
c3_at 0x9ce, 3, push dword [byte ebp + 0x18] ; VA=006519EA
c3_at 0x9d1, 3, lea eax, [byte ebp - 0x14] ; VA=006519ED
c3_at 0x9d4, 5, call near 0x4a2144 ; VA=006519F0
c3_at 0x9d9, 3, lea eax, [byte ebp - 0x14] ; VA=006519F5
c3_at 0x9dc, 1, push eax ; VA=006519F8
c3_at 0x9dd, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006519F9
c3_at 0x9df, 6, mov eax, dword [dword ebx + 0x194] ; VA=006519FB
c3_at 0x9e5, 5, call near 0x8590e0 ; VA=00651A01
c3_at 0x9ea, 1, pop edx ; VA=00651A06
c3_at 0x9eb, 5, call near 0x858dc0 ; VA=00651A07
c3_at 0x9f0, 4, cmp byte [byte ebp + 0x1c], strict byte 0 ; VA=00651A0C
c3_at 0x9f4, 2, je short 0x651a80 ; VA=00651A10
c3_at 0x9f6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651A12
c3_at 0x9f8, 5, call near 0x4c9d90 ; VA=00651A14
c3_at 0x9fd, 1, dec eax ; VA=00651A19
c3_at 0x9fe, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651A1A
c3_at 0xa00, 2, jle short 0x651a80 ; VA=00651A1C
c3_at 0xa02, 3, mov dword [byte ebp - 8], eax ; VA=00651A1E
c3_at 0xa05, 7, mov dword [byte ebp - 4], strict dword 1 ; VA=00651A21
c3_at 0xa0c, 3, mov edx, dword [byte ebp - 4] ; VA=00651A28
c3_at 0xa0f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651A2B
c3_at 0xa11, 5, call near 0x4c9d70 ; VA=00651A2D
c3_at 0xa16, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00651A32
c3_at 0xa18, 7, cmp dword [dword edi + 0x194], strict byte 0 ; VA=00651A34
c3_at 0xa1f, 2, je short 0x651a78 ; VA=00651A3B
c3_at 0xa21, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00651A3D
c3_at 0xa23, 2, jl short 0x651a78 ; VA=00651A3F
c3_at 0xa25, 6, mov eax, dword [dword edi + 0x194] ; VA=00651A41
c3_at 0xa2b, 5, call near 0x859110 ; VA=00651A47
c3_at 0xa30, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00651A4C
c3_at 0xa32, 2, jge short 0x651a78 ; VA=00651A4E
c3_at 0xa34, 3, push dword [byte ebp + 0x10] ; VA=00651A50
c3_at 0xa37, 3, push dword [byte ebp + 0x14] ; VA=00651A53
c3_at 0xa3a, 3, push dword [byte ebp + 0x18] ; VA=00651A56
c3_at 0xa3d, 3, lea eax, [byte ebp - 0x14] ; VA=00651A59
c3_at 0xa40, 5, call near 0x4a2144 ; VA=00651A5C
c3_at 0xa45, 3, lea eax, [byte ebp - 0x14] ; VA=00651A61
c3_at 0xa48, 1, push eax ; VA=00651A64
c3_at 0xa49, 6, mov eax, dword [dword edi + 0x194] ; VA=00651A65
c3_at 0xa4f, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00651A6B
c3_at 0xa51, 5, call near 0x8590e0 ; VA=00651A6D
c3_at 0xa56, 1, pop edx ; VA=00651A72
c3_at 0xa57, 5, call near 0x858dc0 ; VA=00651A73
c3_at 0xa5c, 3, inc dword [byte ebp - 4] ; VA=00651A78
c3_at 0xa5f, 3, dec dword [byte ebp - 8] ; VA=00651A7B
c3_at 0xa62, 2, jne short 0x651a28 ; VA=00651A7E
c3_at 0xa64, 1, pop edi ; VA=00651A80
c3_at 0xa65, 1, pop esi ; VA=00651A81
c3_at 0xa66, 1, pop ebx ; VA=00651A82
c3_at 0xa67, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00651A83
c3_at 0xa69, 1, pop ebp ; VA=00651A85
c3_at 0xa6a, 3, ret 0x18 ; VA=00651A86
opaque 0xa6d, 0x250e89, 0x3
c3_at 0xa70, 1, push ebp ; VA=00651A8C
c3_at 0xa71, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651A8D
c3_at 0xa73, 3, add esp, strict byte -0xc ; VA=00651A8F
c3_at 0xa76, 1, push ebx ; VA=00651A92
c3_at 0xa77, 1, push esi ; VA=00651A93
c3_at 0xa78, 3, mov esi, dword [byte ebp + 0xc] ; VA=00651A94
c3_at 0xa7b, 5, call near 0x705944 ; VA=00651A97
c3_at 0xa80, 3, mov edx, dword [byte ebp + 8] ; VA=00651A9C
c3_at 0xa83, 5, call near 0x706090 ; VA=00651A9F
c3_at 0xa88, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00651AA4
c3_at 0xa8a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00651AA6
c3_at 0xa8c, 2, je short 0x651add ; VA=00651AA8
c3_at 0xa8e, 7, cmp dword [dword ebx + 0x194], strict byte 0 ; VA=00651AAA
c3_at 0xa95, 2, je short 0x651add ; VA=00651AB1
c3_at 0xa97, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00651AB3
c3_at 0xa99, 2, jl short 0x651add ; VA=00651AB5
c3_at 0xa9b, 6, mov eax, dword [dword ebx + 0x194] ; VA=00651AB7
c3_at 0xaa1, 5, call near 0x859110 ; VA=00651ABD
c3_at 0xaa6, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00651AC2
c3_at 0xaa8, 2, jge short 0x651add ; VA=00651AC4
c3_at 0xaaa, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00651AC6
c3_at 0xaac, 6, mov eax, dword [dword ebx + 0x194] ; VA=00651AC8
c3_at 0xab2, 5, call near 0x8590e0 ; VA=00651ACE
c3_at 0xab7, 3, lea edx, [byte ebp - 0xc] ; VA=00651AD3
c3_at 0xaba, 5, call near 0x858df0 ; VA=00651AD6
c3_at 0xabf, 2, jmp short 0x651af3 ; VA=00651ADB
c3_at 0xac1, 5, mov eax, dword [dword 0x8fc308] ; VA=00651ADD
c3_at 0xac6, 2, mov edx, dword [eax] ; VA=00651AE2
c3_at 0xac8, 3, mov dword [byte ebp - 0xc], edx ; VA=00651AE4
c3_at 0xacb, 3, mov edx, dword [byte eax + 4] ; VA=00651AE7
c3_at 0xace, 3, mov dword [byte ebp - 8], edx ; VA=00651AEA
c3_at 0xad1, 3, mov edx, dword [byte eax + 8] ; VA=00651AED
c3_at 0xad4, 3, mov dword [byte ebp - 4], edx ; VA=00651AF0
c3_at 0xad7, 3, mov eax, dword [byte ebp + 0x10] ; VA=00651AF3
c3_at 0xada, 3, mov edx, dword [byte ebp - 0xc] ; VA=00651AF6
c3_at 0xadd, 2, mov dword [eax], edx ; VA=00651AF9
c3_at 0xadf, 3, mov eax, dword [byte ebp + 0x14] ; VA=00651AFB
c3_at 0xae2, 3, mov edx, dword [byte ebp - 8] ; VA=00651AFE
c3_at 0xae5, 2, mov dword [eax], edx ; VA=00651B01
c3_at 0xae7, 3, mov eax, dword [byte ebp + 0x18] ; VA=00651B03
c3_at 0xaea, 3, mov edx, dword [byte ebp - 4] ; VA=00651B06
c3_at 0xaed, 2, mov dword [eax], edx ; VA=00651B09
c3_at 0xaef, 1, pop esi ; VA=00651B0B
c3_at 0xaf0, 1, pop ebx ; VA=00651B0C
c3_at 0xaf1, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00651B0D
c3_at 0xaf3, 1, pop ebp ; VA=00651B0F
c3_at 0xaf4, 3, ret 0x14 ; VA=00651B10
opaque 0xaf7, 0x250f13, 0x1
c3_at 0xaf8, 1, push ebp ; VA=00651B14
c3_at 0xaf9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651B15
c3_at 0xafb, 3, add esp, strict byte -0x18 ; VA=00651B17
c3_at 0xafe, 1, push ebx ; VA=00651B1A
c3_at 0xaff, 1, push esi ; VA=00651B1B
c3_at 0xb00, 1, push edi ; VA=00651B1C
c3_at 0xb01, 3, mov esi, dword [byte ebp + 0xc] ; VA=00651B1D
c3_at 0xb04, 5, call near 0x705944 ; VA=00651B20
c3_at 0xb09, 3, mov edx, dword [byte ebp + 8] ; VA=00651B25
c3_at 0xb0c, 5, call near 0x706090 ; VA=00651B28
c3_at 0xb11, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00651B2D
c3_at 0xb13, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00651B2F
c3_at 0xb15, 6, je near 0x651bf2 ; VA=00651B31
c3_at 0xb1b, 6, mov edi, dword [dword ebx + 0x194] ; VA=00651B37
c3_at 0xb21, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00651B3D
c3_at 0xb23, 2, je short 0x651b7b ; VA=00651B3F
c3_at 0xb25, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00651B41
c3_at 0xb27, 2, jl short 0x651b7b ; VA=00651B43
c3_at 0xb29, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00651B45
c3_at 0xb2b, 5, call near 0x859110 ; VA=00651B47
c3_at 0xb30, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00651B4C
c3_at 0xb32, 2, jge short 0x651b7b ; VA=00651B4E
c3_at 0xb34, 3, push dword [byte ebp + 0x10] ; VA=00651B50
c3_at 0xb37, 3, push dword [byte ebp + 0x14] ; VA=00651B53
c3_at 0xb3a, 3, push dword [byte ebp + 0x18] ; VA=00651B56
c3_at 0xb3d, 3, push dword [byte ebp + 0x1c] ; VA=00651B59
c3_at 0xb40, 3, lea eax, [byte ebp - 0x18] ; VA=00651B5C
c3_at 0xb43, 5, call near 0x4a21e8 ; VA=00651B5F
c3_at 0xb48, 3, lea eax, [byte ebp - 0x18] ; VA=00651B64
c3_at 0xb4b, 1, push eax ; VA=00651B67
c3_at 0xb4c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00651B68
c3_at 0xb4e, 6, mov eax, dword [dword ebx + 0x194] ; VA=00651B6A
c3_at 0xb54, 5, call near 0x8590e0 ; VA=00651B70
c3_at 0xb59, 1, pop edx ; VA=00651B75
c3_at 0xb5a, 5, call near 0x858dd4 ; VA=00651B76
c3_at 0xb5f, 4, cmp byte [byte ebp + 0x20], strict byte 0 ; VA=00651B7B
c3_at 0xb63, 2, je short 0x651bf2 ; VA=00651B7F
c3_at 0xb65, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651B81
c3_at 0xb67, 5, call near 0x4c9d90 ; VA=00651B83
c3_at 0xb6c, 1, dec eax ; VA=00651B88
c3_at 0xb6d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651B89
c3_at 0xb6f, 2, jle short 0x651bf2 ; VA=00651B8B
c3_at 0xb71, 3, mov dword [byte ebp - 8], eax ; VA=00651B8D
c3_at 0xb74, 7, mov dword [byte ebp - 4], strict dword 1 ; VA=00651B90
c3_at 0xb7b, 3, mov edx, dword [byte ebp - 4] ; VA=00651B97
c3_at 0xb7e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00651B9A
c3_at 0xb80, 5, call near 0x4c9d70 ; VA=00651B9C
c3_at 0xb85, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00651BA1
c3_at 0xb87, 7, cmp dword [dword edi + 0x194], strict byte 0 ; VA=00651BA3
c3_at 0xb8e, 2, je short 0x651bea ; VA=00651BAA
c3_at 0xb90, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00651BAC
c3_at 0xb92, 2, jl short 0x651bea ; VA=00651BAE
c3_at 0xb94, 6, mov eax, dword [dword edi + 0x194] ; VA=00651BB0
c3_at 0xb9a, 5, call near 0x859110 ; VA=00651BB6
c3_at 0xb9f, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00651BBB
c3_at 0xba1, 2, jge short 0x651bea ; VA=00651BBD
c3_at 0xba3, 3, push dword [byte ebp + 0x10] ; VA=00651BBF
c3_at 0xba6, 3, push dword [byte ebp + 0x14] ; VA=00651BC2
c3_at 0xba9, 3, push dword [byte ebp + 0x18] ; VA=00651BC5
c3_at 0xbac, 3, push dword [byte ebp + 0x1c] ; VA=00651BC8
c3_at 0xbaf, 3, lea eax, [byte ebp - 0x18] ; VA=00651BCB
c3_at 0xbb2, 5, call near 0x4a21e8 ; VA=00651BCE
c3_at 0xbb7, 3, lea eax, [byte ebp - 0x18] ; VA=00651BD3
c3_at 0xbba, 1, push eax ; VA=00651BD6
c3_at 0xbbb, 6, mov eax, dword [dword edi + 0x194] ; VA=00651BD7
c3_at 0xbc1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00651BDD
c3_at 0xbc3, 5, call near 0x8590e0 ; VA=00651BDF
c3_at 0xbc8, 1, pop edx ; VA=00651BE4
c3_at 0xbc9, 5, call near 0x858dd4 ; VA=00651BE5
c3_at 0xbce, 3, inc dword [byte ebp - 4] ; VA=00651BEA
c3_at 0xbd1, 3, dec dword [byte ebp - 8] ; VA=00651BED
c3_at 0xbd4, 2, jne short 0x651b97 ; VA=00651BF0
c3_at 0xbd6, 1, pop edi ; VA=00651BF2
c3_at 0xbd7, 1, pop esi ; VA=00651BF3
c3_at 0xbd8, 1, pop ebx ; VA=00651BF4
c3_at 0xbd9, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00651BF5
c3_at 0xbdb, 1, pop ebp ; VA=00651BF7
c3_at 0xbdc, 3, ret 0x1c ; VA=00651BF8
opaque 0xbdf, 0x250ffb, 0x1
c3_at 0xbe0, 1, push ebp ; VA=00651BFC
c3_at 0xbe1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651BFD
c3_at 0xbe3, 3, add esp, strict byte -0x10 ; VA=00651BFF
c3_at 0xbe6, 1, push ebx ; VA=00651C02
c3_at 0xbe7, 1, push esi ; VA=00651C03
c3_at 0xbe8, 1, push edi ; VA=00651C04
c3_at 0xbe9, 3, mov esi, dword [byte ebp + 0xc] ; VA=00651C05
c3_at 0xbec, 5, call near 0x705944 ; VA=00651C08
c3_at 0xbf1, 3, mov edx, dword [byte ebp + 8] ; VA=00651C0D
c3_at 0xbf4, 5, call near 0x706090 ; VA=00651C10
c3_at 0xbf9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00651C15
c3_at 0xbfb, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00651C17
c3_at 0xbfd, 2, je short 0x651c4e ; VA=00651C19
c3_at 0xbff, 7, cmp dword [dword ebx + 0x194], strict byte 0 ; VA=00651C1B
c3_at 0xc06, 2, je short 0x651c4e ; VA=00651C22
c3_at 0xc08, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00651C24
c3_at 0xc0a, 2, jl short 0x651c4e ; VA=00651C26
c3_at 0xc0c, 6, mov eax, dword [dword ebx + 0x194] ; VA=00651C28
c3_at 0xc12, 5, call near 0x859110 ; VA=00651C2E
c3_at 0xc17, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00651C33
c3_at 0xc19, 2, jge short 0x651c4e ; VA=00651C35
c3_at 0xc1b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00651C37
c3_at 0xc1d, 6, mov eax, dword [dword ebx + 0x194] ; VA=00651C39
c3_at 0xc23, 5, call near 0x8590e0 ; VA=00651C3F
c3_at 0xc28, 3, lea edx, [byte ebp - 0x10] ; VA=00651C44
c3_at 0xc2b, 5, call near 0x858e04 ; VA=00651C47
c3_at 0xc30, 2, jmp short 0x651c5c ; VA=00651C4C
c3_at 0xc32, 5, mov eax, dword [dword 0x8fbd00] ; VA=00651C4E
c3_at 0xc37, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00651C53
c3_at 0xc39, 3, lea edi, [byte ebp - 0x10] ; VA=00651C55
c3_at 0xc3c, 1, db 0xa5 ; VA=00651C58 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xc3d, 1, db 0xa5 ; VA=00651C59 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xc3e, 1, db 0xa5 ; VA=00651C5A OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xc3f, 1, db 0xa5 ; VA=00651C5B OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xc40, 3, mov eax, dword [byte ebp + 0x10] ; VA=00651C5C
c3_at 0xc43, 3, mov edx, dword [byte ebp - 0x10] ; VA=00651C5F
c3_at 0xc46, 2, mov dword [eax], edx ; VA=00651C62
c3_at 0xc48, 3, mov eax, dword [byte ebp + 0x14] ; VA=00651C64
c3_at 0xc4b, 3, mov edx, dword [byte ebp - 0xc] ; VA=00651C67
c3_at 0xc4e, 2, mov dword [eax], edx ; VA=00651C6A
c3_at 0xc50, 3, mov eax, dword [byte ebp + 0x18] ; VA=00651C6C
c3_at 0xc53, 3, mov edx, dword [byte ebp - 8] ; VA=00651C6F
c3_at 0xc56, 2, mov dword [eax], edx ; VA=00651C72
c3_at 0xc58, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00651C74
c3_at 0xc5b, 3, mov edx, dword [byte ebp - 4] ; VA=00651C77
c3_at 0xc5e, 2, mov dword [eax], edx ; VA=00651C7A
c3_at 0xc60, 1, pop edi ; VA=00651C7C
c3_at 0xc61, 1, pop esi ; VA=00651C7D
c3_at 0xc62, 1, pop ebx ; VA=00651C7E
c3_at 0xc63, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00651C7F
c3_at 0xc65, 1, pop ebp ; VA=00651C81
c3_at 0xc66, 3, ret 0x18 ; VA=00651C82
opaque 0xc69, 0x251085, 0x3
c3_at 0xc6c, 1, push ebp ; VA=00651C88
c3_at 0xc6d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651C89
c3_at 0xc6f, 1, push ecx ; VA=00651C8B
c3_at 0xc70, 5, call near 0x705944 ; VA=00651C8C
c3_at 0xc75, 3, mov edx, dword [byte ebp + 8] ; VA=00651C91
c3_at 0xc78, 5, call near 0x706090 ; VA=00651C94
c3_at 0xc7d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651C99
c3_at 0xc7f, 2, je short 0x651cb4 ; VA=00651C9B
c3_at 0xc81, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00651C9D
c3_at 0xc88, 2, je short 0x651cb4 ; VA=00651CA4
c3_at 0xc8a, 6, mov eax, dword [dword eax + 0x198] ; VA=00651CA6
c3_at 0xc90, 3, mov eax, dword [byte eax + 0x34] ; VA=00651CAC
c3_at 0xc93, 3, mov dword [byte ebp - 4], eax ; VA=00651CAF
c3_at 0xc96, 2, jmp short 0x651cbb ; VA=00651CB2
c3_at 0xc98, 7, mov dword [byte ebp - 4], strict dword 0x42340000 ; VA=00651CB4
c3_at 0xc9f, 3, fld dword [byte ebp - 4] ; VA=00651CBB
c3_at 0xca2, 1, pop ecx ; VA=00651CBE
c3_at 0xca3, 1, pop ebp ; VA=00651CBF
c3_at 0xca4, 3, ret 4 ; VA=00651CC0
opaque 0xca7, 0x2510c3, 0x1
c3_at 0xca8, 1, push ebp ; VA=00651CC4
c3_at 0xca9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651CC5
c3_at 0xcab, 5, call near 0x705944 ; VA=00651CC7
c3_at 0xcb0, 3, mov edx, dword [byte ebp + 8] ; VA=00651CCC
c3_at 0xcb3, 5, call near 0x706090 ; VA=00651CCF
c3_at 0xcb8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651CD4
c3_at 0xcba, 2, je short 0x651ced ; VA=00651CD6
c3_at 0xcbc, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00651CD8
c3_at 0xcc3, 2, je short 0x651ced ; VA=00651CDF
c3_at 0xcc5, 6, mov eax, dword [dword eax + 0x198] ; VA=00651CE1
c3_at 0xccb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00651CE7
c3_at 0xcce, 3, mov dword [byte eax + 0x34], edx ; VA=00651CEA
c3_at 0xcd1, 1, pop ebp ; VA=00651CED
c3_at 0xcd2, 3, ret 8 ; VA=00651CEE
opaque 0xcd5, 0x2510f1, 0x3
c3_at 0xcd8, 1, push ebp ; VA=00651CF4
c3_at 0xcd9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651CF5
c3_at 0xcdb, 1, push ecx ; VA=00651CF7
c3_at 0xcdc, 5, call near 0x705944 ; VA=00651CF8
c3_at 0xce1, 3, mov edx, dword [byte ebp + 8] ; VA=00651CFD
c3_at 0xce4, 5, call near 0x706090 ; VA=00651D00
c3_at 0xce9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651D05
c3_at 0xceb, 2, je short 0x651d20 ; VA=00651D07
c3_at 0xced, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00651D09
c3_at 0xcf4, 2, je short 0x651d20 ; VA=00651D10
c3_at 0xcf6, 6, mov eax, dword [dword eax + 0x198] ; VA=00651D12
c3_at 0xcfc, 3, mov eax, dword [byte eax + 0xc] ; VA=00651D18
c3_at 0xcff, 3, mov dword [byte ebp - 4], eax ; VA=00651D1B
c3_at 0xd02, 2, jmp short 0x651d25 ; VA=00651D1E
c3_at 0xd04, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00651D20
c3_at 0xd06, 3, mov dword [byte ebp - 4], eax ; VA=00651D22
c3_at 0xd09, 3, fld dword [byte ebp - 4] ; VA=00651D25
c3_at 0xd0c, 1, pop ecx ; VA=00651D28
c3_at 0xd0d, 1, pop ebp ; VA=00651D29
c3_at 0xd0e, 3, ret 4 ; VA=00651D2A
opaque 0xd11, 0x25112d, 0x3
c3_at 0xd14, 1, push ebp ; VA=00651D30
c3_at 0xd15, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651D31
c3_at 0xd17, 5, call near 0x705944 ; VA=00651D33
c3_at 0xd1c, 3, mov edx, dword [byte ebp + 8] ; VA=00651D38
c3_at 0xd1f, 5, call near 0x706090 ; VA=00651D3B
c3_at 0xd24, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651D40
c3_at 0xd26, 2, je short 0x651d59 ; VA=00651D42
c3_at 0xd28, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00651D44
c3_at 0xd2f, 2, je short 0x651d59 ; VA=00651D4B
c3_at 0xd31, 6, mov eax, dword [dword eax + 0x198] ; VA=00651D4D
c3_at 0xd37, 3, mov edx, dword [byte ebp + 0xc] ; VA=00651D53
c3_at 0xd3a, 3, mov dword [byte eax + 0xc], edx ; VA=00651D56
c3_at 0xd3d, 1, pop ebp ; VA=00651D59
c3_at 0xd3e, 3, ret 8 ; VA=00651D5A
opaque 0xd41, 0x25115d, 0x3
c3_at 0xd44, 1, push ebp ; VA=00651D60
c3_at 0xd45, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651D61
c3_at 0xd47, 1, push ecx ; VA=00651D63
c3_at 0xd48, 5, call near 0x705944 ; VA=00651D64
c3_at 0xd4d, 3, mov edx, dword [byte ebp + 8] ; VA=00651D69
c3_at 0xd50, 5, call near 0x706090 ; VA=00651D6C
c3_at 0xd55, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651D71
c3_at 0xd57, 2, je short 0x651d8c ; VA=00651D73
c3_at 0xd59, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00651D75
c3_at 0xd60, 2, je short 0x651d8c ; VA=00651D7C
c3_at 0xd62, 6, mov eax, dword [dword eax + 0x198] ; VA=00651D7E
c3_at 0xd68, 3, mov eax, dword [byte eax + 0x10] ; VA=00651D84
c3_at 0xd6b, 3, mov dword [byte ebp - 4], eax ; VA=00651D87
c3_at 0xd6e, 2, jmp short 0x651d91 ; VA=00651D8A
c3_at 0xd70, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00651D8C
c3_at 0xd72, 3, mov dword [byte ebp - 4], eax ; VA=00651D8E
c3_at 0xd75, 3, fld dword [byte ebp - 4] ; VA=00651D91
c3_at 0xd78, 1, pop ecx ; VA=00651D94
c3_at 0xd79, 1, pop ebp ; VA=00651D95
c3_at 0xd7a, 3, ret 4 ; VA=00651D96
opaque 0xd7d, 0x251199, 0x3
c3_at 0xd80, 1, push ebp ; VA=00651D9C
c3_at 0xd81, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651D9D
c3_at 0xd83, 5, call near 0x705944 ; VA=00651D9F
c3_at 0xd88, 3, mov edx, dword [byte ebp + 8] ; VA=00651DA4
c3_at 0xd8b, 5, call near 0x706090 ; VA=00651DA7
c3_at 0xd90, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651DAC
c3_at 0xd92, 2, je short 0x651dc5 ; VA=00651DAE
c3_at 0xd94, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00651DB0
c3_at 0xd9b, 2, je short 0x651dc5 ; VA=00651DB7
c3_at 0xd9d, 6, mov eax, dword [dword eax + 0x198] ; VA=00651DB9
c3_at 0xda3, 3, mov edx, dword [byte ebp + 0xc] ; VA=00651DBF
c3_at 0xda6, 3, mov dword [byte eax + 0x10], edx ; VA=00651DC2
c3_at 0xda9, 1, pop ebp ; VA=00651DC5
c3_at 0xdaa, 3, ret 8 ; VA=00651DC6
opaque 0xdad, 0x2511c9, 0x3
c3_at 0xdb0, 1, push ebp ; VA=00651DCC
c3_at 0xdb1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651DCD
c3_at 0xdb3, 5, call near 0x705944 ; VA=00651DCF
c3_at 0xdb8, 3, mov edx, dword [byte ebp + 8] ; VA=00651DD4
c3_at 0xdbb, 5, call near 0x706090 ; VA=00651DD7
c3_at 0xdc0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651DDC
c3_at 0xdc2, 2, je short 0x651df4 ; VA=00651DDE
c3_at 0xdc4, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00651DE0
c3_at 0xdcb, 2, je short 0x651df4 ; VA=00651DE7
c3_at 0xdcd, 6, mov eax, dword [dword eax + 0x198] ; VA=00651DE9
c3_at 0xdd3, 3, mov al, byte [byte eax + 8] ; VA=00651DEF
c3_at 0xdd6, 2, jmp short 0x651df6 ; VA=00651DF2
c3_at 0xdd8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00651DF4
c3_at 0xdda, 1, pop ebp ; VA=00651DF6
c3_at 0xddb, 3, ret 4 ; VA=00651DF7
opaque 0xdde, 0x2511fa, 0x2
c3_at 0xde0, 1, push ebp ; VA=00651DFC
c3_at 0xde1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651DFD
c3_at 0xde3, 5, call near 0x705944 ; VA=00651DFF
c3_at 0xde8, 3, mov edx, dword [byte ebp + 8] ; VA=00651E04
c3_at 0xdeb, 5, call near 0x706090 ; VA=00651E07
c3_at 0xdf0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651E0C
c3_at 0xdf2, 2, je short 0x651e25 ; VA=00651E0E
c3_at 0xdf4, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00651E10
c3_at 0xdfb, 2, je short 0x651e25 ; VA=00651E17
c3_at 0xdfd, 6, mov eax, dword [dword eax + 0x198] ; VA=00651E19
c3_at 0xe03, 3, mov dl, byte [byte ebp + 0xc] ; VA=00651E1F
c3_at 0xe06, 3, mov byte [byte eax + 8], dl ; VA=00651E22
c3_at 0xe09, 1, pop ebp ; VA=00651E25
c3_at 0xe0a, 3, ret 8 ; VA=00651E26
opaque 0xe0d, 0x251229, 0x3
c3_at 0xe10, 1, push ebp ; VA=00651E2C
c3_at 0xe11, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651E2D
c3_at 0xe13, 5, call near 0x705944 ; VA=00651E2F
c3_at 0xe18, 3, mov edx, dword [byte ebp + 8] ; VA=00651E34
c3_at 0xe1b, 5, call near 0x706090 ; VA=00651E37
c3_at 0xe20, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651E3C
c3_at 0xe22, 2, je short 0x651e54 ; VA=00651E3E
c3_at 0xe24, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00651E40
c3_at 0xe2b, 2, je short 0x651e54 ; VA=00651E47
c3_at 0xe2d, 6, mov eax, dword [dword eax + 0x198] ; VA=00651E49
c3_at 0xe33, 3, mov eax, dword [byte eax + 0x38] ; VA=00651E4F
c3_at 0xe36, 2, jmp short 0x651e56 ; VA=00651E52
c3_at 0xe38, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00651E54
c3_at 0xe3a, 1, pop ebp ; VA=00651E56
c3_at 0xe3b, 3, ret 4 ; VA=00651E57
opaque 0xe3e, 0x25125a, 0x2
c3_at 0xe40, 1, push ebp ; VA=00651E5C
c3_at 0xe41, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651E5D
c3_at 0xe43, 5, call near 0x705944 ; VA=00651E5F
c3_at 0xe48, 3, mov edx, dword [byte ebp + 8] ; VA=00651E64
c3_at 0xe4b, 5, call near 0x706090 ; VA=00651E67
c3_at 0xe50, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651E6C
c3_at 0xe52, 2, je short 0x651e85 ; VA=00651E6E
c3_at 0xe54, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00651E70
c3_at 0xe5b, 2, je short 0x651e85 ; VA=00651E77
c3_at 0xe5d, 6, mov eax, dword [dword eax + 0x198] ; VA=00651E79
c3_at 0xe63, 3, mov edx, dword [byte ebp + 0xc] ; VA=00651E7F
c3_at 0xe66, 3, mov dword [byte eax + 0x38], edx ; VA=00651E82
c3_at 0xe69, 1, pop ebp ; VA=00651E85
c3_at 0xe6a, 3, ret 8 ; VA=00651E86
opaque 0xe6d, 0x251289, 0x3
c3_at 0xe70, 1, push ebp ; VA=00651E8C
c3_at 0xe71, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651E8D
c3_at 0xe73, 5, call near 0x705944 ; VA=00651E8F
c3_at 0xe78, 3, mov edx, dword [byte ebp + 8] ; VA=00651E94
c3_at 0xe7b, 5, call near 0x706090 ; VA=00651E97
c3_at 0xe80, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651E9C
c3_at 0xe82, 2, je short 0x651eb4 ; VA=00651E9E
c3_at 0xe84, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00651EA0
c3_at 0xe8b, 2, je short 0x651eb4 ; VA=00651EA7
c3_at 0xe8d, 6, mov eax, dword [dword eax + 0x198] ; VA=00651EA9
c3_at 0xe93, 3, mov eax, dword [byte eax + 0x40] ; VA=00651EAF
c3_at 0xe96, 2, jmp short 0x651eb6 ; VA=00651EB2
c3_at 0xe98, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00651EB4
c3_at 0xe9a, 1, pop ebp ; VA=00651EB6
c3_at 0xe9b, 3, ret 4 ; VA=00651EB7
opaque 0xe9e, 0x2512ba, 0x2
c3_at 0xea0, 1, push ebp ; VA=00651EBC
c3_at 0xea1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651EBD
c3_at 0xea3, 5, call near 0x705944 ; VA=00651EBF
c3_at 0xea8, 3, mov edx, dword [byte ebp + 8] ; VA=00651EC4
c3_at 0xeab, 5, call near 0x706090 ; VA=00651EC7
c3_at 0xeb0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651ECC
c3_at 0xeb2, 2, je short 0x651ee5 ; VA=00651ECE
c3_at 0xeb4, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00651ED0
c3_at 0xebb, 2, je short 0x651ee5 ; VA=00651ED7
c3_at 0xebd, 6, mov eax, dword [dword eax + 0x198] ; VA=00651ED9
c3_at 0xec3, 3, mov edx, dword [byte ebp + 0xc] ; VA=00651EDF
c3_at 0xec6, 3, mov dword [byte eax + 0x40], edx ; VA=00651EE2
c3_at 0xec9, 1, pop ebp ; VA=00651EE5
c3_at 0xeca, 3, ret 8 ; VA=00651EE6
opaque 0xecd, 0x2512e9, 0x3
c3_at 0xed0, 1, push ebp ; VA=00651EEC
c3_at 0xed1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651EED
c3_at 0xed3, 5, call near 0x705944 ; VA=00651EEF
c3_at 0xed8, 3, mov edx, dword [byte ebp + 8] ; VA=00651EF4
c3_at 0xedb, 5, call near 0x706090 ; VA=00651EF7
c3_at 0xee0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651EFC
c3_at 0xee2, 2, je short 0x651f08 ; VA=00651EFE
c3_at 0xee4, 6, mov al, byte [dword eax + 0x19c] ; VA=00651F00
c3_at 0xeea, 2, jmp short 0x651f0a ; VA=00651F06
c3_at 0xeec, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00651F08
c3_at 0xeee, 1, pop ebp ; VA=00651F0A
c3_at 0xeef, 3, ret 4 ; VA=00651F0B
opaque 0xef2, 0x25130e, 0x2
c3_at 0xef4, 1, push ebp ; VA=00651F10
c3_at 0xef5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651F11
c3_at 0xef7, 5, call near 0x705944 ; VA=00651F13
c3_at 0xefc, 3, mov edx, dword [byte ebp + 8] ; VA=00651F18
c3_at 0xeff, 5, call near 0x706090 ; VA=00651F1B
c3_at 0xf04, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651F20
c3_at 0xf06, 2, je short 0x651f2c ; VA=00651F22
c3_at 0xf08, 3, mov dl, byte [byte ebp + 0xc] ; VA=00651F24
c3_at 0xf0b, 5, call near 0x7cfa24 ; VA=00651F27
c3_at 0xf10, 1, pop ebp ; VA=00651F2C
c3_at 0xf11, 3, ret 8 ; VA=00651F2D
c3_at 0xf14, 1, push ebp ; VA=00651F30
c3_at 0xf15, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651F31
c3_at 0xf17, 5, call near 0x705944 ; VA=00651F33
c3_at 0xf1c, 3, mov edx, dword [byte ebp + 8] ; VA=00651F38
c3_at 0xf1f, 5, call near 0x706090 ; VA=00651F3B
c3_at 0xf24, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00651F40
c3_at 0xf26, 2, je short 0x651f4b ; VA=00651F42
c3_at 0xf28, 5, call near 0x7ccff8 ; VA=00651F44
c3_at 0xf2d, 2, jmp short 0x651f4d ; VA=00651F49
c3_at 0xf2f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00651F4B
c3_at 0xf31, 1, pop ebp ; VA=00651F4D
c3_at 0xf32, 3, ret 4 ; VA=00651F4E
opaque 0xf35, 0x251351, 0x3
c3_at 0xf38, 1, push ebp ; VA=00651F54
c3_at 0xf39, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651F55
c3_at 0xf3b, 1, push ebx ; VA=00651F57
c3_at 0xf3c, 1, push esi ; VA=00651F58
c3_at 0xf3d, 5, call near 0x705944 ; VA=00651F59
c3_at 0xf42, 3, mov edx, dword [byte ebp + 8] ; VA=00651F5E
c3_at 0xf45, 5, call near 0x706090 ; VA=00651F61
c3_at 0xf4a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00651F66
c3_at 0xf4c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00651F68
c3_at 0xf4e, 2, je short 0x651f8f ; VA=00651F6A
c3_at 0xf50, 6, mov esi, dword [dword ebx + 0xc8] ; VA=00651F6C
c3_at 0xf56, 3, mov edx, dword [byte esi + 0x1c] ; VA=00651F72
c3_at 0xf59, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00651F75
c3_at 0xf5b, 5, call near 0x846754 ; VA=00651F77
c3_at 0xf60, 2, c3rr 0x84, al, al ; test al, al ; VA=00651F7C
c3_at 0xf62, 2, je short 0x651f8f ; VA=00651F7E
c3_at 0xf64, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00651F80
c3_at 0xf6a, 3, mov eax, dword [byte eax + 0x1c] ; VA=00651F86
c3_at 0xf6d, 3, mov dl, byte [byte ebp + 0xc] ; VA=00651F89
c3_at 0xf70, 3, mov byte [byte eax + 0xd], dl ; VA=00651F8C
c3_at 0xf73, 1, pop esi ; VA=00651F8F
c3_at 0xf74, 1, pop ebx ; VA=00651F90
c3_at 0xf75, 1, pop ebp ; VA=00651F91
c3_at 0xf76, 3, ret 8 ; VA=00651F92
opaque 0xf79, 0x251395, 0x3
c3_at 0xf7c, 1, push ebp ; VA=00651F98
c3_at 0xf7d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651F99
c3_at 0xf7f, 1, push ebx ; VA=00651F9B
c3_at 0xf80, 5, call near 0x705944 ; VA=00651F9C
c3_at 0xf85, 3, mov edx, dword [byte ebp + 8] ; VA=00651FA1
c3_at 0xf88, 5, call near 0x706090 ; VA=00651FA4
c3_at 0xf8d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00651FA9
c3_at 0xf8f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00651FAB
c3_at 0xf91, 2, je short 0x651fd0 ; VA=00651FAD
c3_at 0xf93, 6, mov eax, dword [dword ebx + 0x98] ; VA=00651FAF
c3_at 0xf99, 6, mov edx, dword [dword 0x81ec58] ; VA=00651FB5
c3_at 0xf9f, 5, call near 0x40470c ; VA=00651FBB
c3_at 0xfa4, 2, c3rr 0x84, al, al ; test al, al ; VA=00651FC0
c3_at 0xfa6, 2, je short 0x651fd0 ; VA=00651FC2
c3_at 0xfa8, 6, mov eax, dword [dword ebx + 0x98] ; VA=00651FC4
c3_at 0xfae, 4, movzx eax, byte [byte eax + 0x30] ; VA=00651FCA
c3_at 0xfb2, 2, jmp short 0x651fd2 ; VA=00651FCE
c3_at 0xfb4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00651FD0
c3_at 0xfb6, 1, pop ebx ; VA=00651FD2
c3_at 0xfb7, 1, pop ebp ; VA=00651FD3
c3_at 0xfb8, 3, ret 4 ; VA=00651FD4
opaque 0xfbb, 0x2513d7, 0x1
c3_at 0xfbc, 1, push ebp ; VA=00651FD8
c3_at 0xfbd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00651FD9
c3_at 0xfbf, 1, push ebx ; VA=00651FDB
c3_at 0xfc0, 5, call near 0x705944 ; VA=00651FDC
c3_at 0xfc5, 3, mov edx, dword [byte ebp + 8] ; VA=00651FE1
c3_at 0xfc8, 5, call near 0x706090 ; VA=00651FE4
c3_at 0xfcd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00651FE9
c3_at 0xfcf, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00651FEB
c3_at 0xfd1, 2, je short 0x65201d ; VA=00651FED
c3_at 0xfd3, 6, mov eax, dword [dword ebx + 0x98] ; VA=00651FEF
c3_at 0xfd9, 6, mov edx, dword [dword 0x81ec58] ; VA=00651FF5
c3_at 0xfdf, 5, call near 0x40470c ; VA=00651FFB
c3_at 0xfe4, 2, c3rr 0x84, al, al ; test al, al ; VA=00652000
c3_at 0xfe6, 2, je short 0x65201d ; VA=00652002
c3_at 0xfe8, 3, mov dl, byte [byte ebp + 0xc] ; VA=00652004
c3_at 0xfeb, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652007
c3_at 0xff1, 5, call near 0x81fe6c ; VA=0065200D
c3_at 0xff6, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652012
c3_at 0xffc, 5, call near 0x8202a0 ; VA=00652018
c3_at 0x1001, 1, pop ebx ; VA=0065201D
c3_at 0x1002, 1, pop ebp ; VA=0065201E
c3_at 0x1003, 3, ret 8 ; VA=0065201F
opaque 0x1006, 0x251422, 0x2
c3_at 0x1008, 1, push ebp ; VA=00652024
c3_at 0x1009, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652025
c3_at 0x100b, 1, push ebx ; VA=00652027
c3_at 0x100c, 5, call near 0x705944 ; VA=00652028
c3_at 0x1011, 3, mov edx, dword [byte ebp + 8] ; VA=0065202D
c3_at 0x1014, 5, call near 0x706090 ; VA=00652030
c3_at 0x1019, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652035
c3_at 0x101b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652037
c3_at 0x101d, 2, je short 0x65205c ; VA=00652039
c3_at 0x101f, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065203B
c3_at 0x1025, 6, mov edx, dword [dword 0x81ec58] ; VA=00652041
c3_at 0x102b, 5, call near 0x40470c ; VA=00652047
c3_at 0x1030, 2, c3rr 0x84, al, al ; test al, al ; VA=0065204C
c3_at 0x1032, 2, je short 0x65205c ; VA=0065204E
c3_at 0x1034, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652050
c3_at 0x103a, 4, movzx eax, byte [byte eax + 0x31] ; VA=00652056
c3_at 0x103e, 2, jmp short 0x65205e ; VA=0065205A
c3_at 0x1040, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065205C
c3_at 0x1042, 1, pop ebx ; VA=0065205E
c3_at 0x1043, 1, pop ebp ; VA=0065205F
c3_at 0x1044, 3, ret 4 ; VA=00652060
opaque 0x1047, 0x251463, 0x1
c3_at 0x1048, 1, push ebp ; VA=00652064
c3_at 0x1049, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652065
c3_at 0x104b, 1, push ebx ; VA=00652067
c3_at 0x104c, 5, call near 0x705944 ; VA=00652068
c3_at 0x1051, 3, mov edx, dword [byte ebp + 8] ; VA=0065206D
c3_at 0x1054, 5, call near 0x706090 ; VA=00652070
c3_at 0x1059, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652075
c3_at 0x105b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652077
c3_at 0x105d, 2, je short 0x6520a9 ; VA=00652079
c3_at 0x105f, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065207B
c3_at 0x1065, 6, mov edx, dword [dword 0x81ec58] ; VA=00652081
c3_at 0x106b, 5, call near 0x40470c ; VA=00652087
c3_at 0x1070, 2, c3rr 0x84, al, al ; test al, al ; VA=0065208C
c3_at 0x1072, 2, je short 0x6520a9 ; VA=0065208E
c3_at 0x1074, 3, mov dl, byte [byte ebp + 0xc] ; VA=00652090
c3_at 0x1077, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652093
c3_at 0x107d, 5, call near 0x81fe94 ; VA=00652099
c3_at 0x1082, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065209E
c3_at 0x1088, 5, call near 0x8202a0 ; VA=006520A4
c3_at 0x108d, 1, pop ebx ; VA=006520A9
c3_at 0x108e, 1, pop ebp ; VA=006520AA
c3_at 0x108f, 3, ret 8 ; VA=006520AB
opaque 0x1092, 0x2514ae, 0x2
c3_at 0x1094, 1, push ebp ; VA=006520B0
c3_at 0x1095, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006520B1
c3_at 0x1097, 1, push ebx ; VA=006520B3
c3_at 0x1098, 5, call near 0x705944 ; VA=006520B4
c3_at 0x109d, 3, mov edx, dword [byte ebp + 8] ; VA=006520B9
c3_at 0x10a0, 5, call near 0x706090 ; VA=006520BC
c3_at 0x10a5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006520C1
c3_at 0x10a7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006520C3
c3_at 0x10a9, 2, je short 0x6520e8 ; VA=006520C5
c3_at 0x10ab, 6, mov eax, dword [dword ebx + 0x98] ; VA=006520C7
c3_at 0x10b1, 6, mov edx, dword [dword 0x81ec58] ; VA=006520CD
c3_at 0x10b7, 5, call near 0x40470c ; VA=006520D3
c3_at 0x10bc, 2, c3rr 0x84, al, al ; test al, al ; VA=006520D8
c3_at 0x10be, 2, je short 0x6520e8 ; VA=006520DA
c3_at 0x10c0, 6, mov eax, dword [dword ebx + 0x98] ; VA=006520DC
c3_at 0x10c6, 4, movzx eax, byte [byte eax + 0x32] ; VA=006520E2
c3_at 0x10ca, 2, jmp short 0x6520ea ; VA=006520E6
c3_at 0x10cc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006520E8
c3_at 0x10ce, 1, pop ebx ; VA=006520EA
c3_at 0x10cf, 1, pop ebp ; VA=006520EB
c3_at 0x10d0, 3, ret 4 ; VA=006520EC
opaque 0x10d3, 0x2514ef, 0x1
c3_at 0x10d4, 1, push ebp ; VA=006520F0
c3_at 0x10d5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006520F1
c3_at 0x10d7, 1, push ebx ; VA=006520F3
c3_at 0x10d8, 5, call near 0x705944 ; VA=006520F4
c3_at 0x10dd, 3, mov edx, dword [byte ebp + 8] ; VA=006520F9
c3_at 0x10e0, 5, call near 0x706090 ; VA=006520FC
c3_at 0x10e5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652101
c3_at 0x10e7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652103
c3_at 0x10e9, 2, je short 0x652135 ; VA=00652105
c3_at 0x10eb, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652107
c3_at 0x10f1, 6, mov edx, dword [dword 0x81ec58] ; VA=0065210D
c3_at 0x10f7, 5, call near 0x40470c ; VA=00652113
c3_at 0x10fc, 2, c3rr 0x84, al, al ; test al, al ; VA=00652118
c3_at 0x10fe, 2, je short 0x652135 ; VA=0065211A
c3_at 0x1100, 3, mov dl, byte [byte ebp + 0xc] ; VA=0065211C
c3_at 0x1103, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065211F
c3_at 0x1109, 5, call near 0x81febc ; VA=00652125
c3_at 0x110e, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065212A
c3_at 0x1114, 5, call near 0x8202a0 ; VA=00652130
c3_at 0x1119, 1, pop ebx ; VA=00652135
c3_at 0x111a, 1, pop ebp ; VA=00652136
c3_at 0x111b, 3, ret 8 ; VA=00652137
opaque 0x111e, 0x25153a, 0x2
c3_at 0x1120, 1, push ebp ; VA=0065213C
c3_at 0x1121, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065213D
c3_at 0x1123, 1, push ebx ; VA=0065213F
c3_at 0x1124, 1, push esi ; VA=00652140
c3_at 0x1125, 3, mov esi, dword [byte ebp + 0xc] ; VA=00652141
c3_at 0x1128, 5, call near 0x705944 ; VA=00652144
c3_at 0x112d, 3, mov edx, dword [byte ebp + 8] ; VA=00652149
c3_at 0x1130, 5, call near 0x706090 ; VA=0065214C
c3_at 0x1135, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652151
c3_at 0x1137, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652153
c3_at 0x1139, 2, je short 0x6521a1 ; VA=00652155
c3_at 0x113b, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652157
c3_at 0x1141, 6, mov edx, dword [dword 0x81ec58] ; VA=0065215D
c3_at 0x1147, 5, call near 0x40470c ; VA=00652163
c3_at 0x114c, 2, c3rr 0x84, al, al ; test al, al ; VA=00652168
c3_at 0x114e, 2, je short 0x6521a1 ; VA=0065216A
c3_at 0x1150, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065216C
c3_at 0x1156, 3, mov edx, dword [byte eax + 0x34] ; VA=00652172
c3_at 0x1159, 2, mov dword [esi], edx ; VA=00652175
c3_at 0x115b, 3, mov edx, dword [byte eax + 0x38] ; VA=00652177
c3_at 0x115e, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0065217A
c3_at 0x1161, 2, mov dword [ecx], edx ; VA=0065217D
c3_at 0x1163, 3, mov edx, dword [byte eax + 0x3c] ; VA=0065217F
c3_at 0x1166, 3, mov ecx, dword [byte ebp + 0x14] ; VA=00652182
c3_at 0x1169, 2, mov dword [ecx], edx ; VA=00652185
c3_at 0x116b, 3, mov edx, dword [byte eax + 0x40] ; VA=00652187
c3_at 0x116e, 3, mov ecx, dword [byte ebp + 0x18] ; VA=0065218A
c3_at 0x1171, 2, mov dword [ecx], edx ; VA=0065218D
c3_at 0x1173, 3, mov edx, dword [byte eax + 0x44] ; VA=0065218F
c3_at 0x1176, 3, mov ecx, dword [byte ebp + 0x1c] ; VA=00652192
c3_at 0x1179, 2, mov dword [ecx], edx ; VA=00652195
c3_at 0x117b, 3, mov eax, dword [byte eax + 0x48] ; VA=00652197
c3_at 0x117e, 3, mov edx, dword [byte ebp + 0x20] ; VA=0065219A
c3_at 0x1181, 2, mov dword [edx], eax ; VA=0065219D
c3_at 0x1183, 2, jmp short 0x6521c8 ; VA=0065219F
c3_at 0x1185, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006521A1
c3_at 0x1187, 2, mov dword [esi], eax ; VA=006521A3
c3_at 0x1189, 3, mov eax, dword [byte ebp + 0x10] ; VA=006521A5
c3_at 0x118c, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006521A8
c3_at 0x118e, 2, mov dword [eax], edx ; VA=006521AA
c3_at 0x1190, 3, mov eax, dword [byte ebp + 0x14] ; VA=006521AC
c3_at 0x1193, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006521AF
c3_at 0x1195, 2, mov dword [eax], edx ; VA=006521B1
c3_at 0x1197, 3, mov eax, dword [byte ebp + 0x18] ; VA=006521B3
c3_at 0x119a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006521B6
c3_at 0x119c, 2, mov dword [eax], edx ; VA=006521B8
c3_at 0x119e, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006521BA
c3_at 0x11a1, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006521BD
c3_at 0x11a3, 2, mov dword [eax], edx ; VA=006521BF
c3_at 0x11a5, 3, mov eax, dword [byte ebp + 0x20] ; VA=006521C1
c3_at 0x11a8, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006521C4
c3_at 0x11aa, 2, mov dword [eax], edx ; VA=006521C6
c3_at 0x11ac, 1, pop esi ; VA=006521C8
c3_at 0x11ad, 1, pop ebx ; VA=006521C9
c3_at 0x11ae, 1, pop ebp ; VA=006521CA
c3_at 0x11af, 3, ret 0x1c ; VA=006521CB
opaque 0x11b2, 0x2515ce, 0x2
c3_at 0x11b4, 1, push ebp ; VA=006521D0
c3_at 0x11b5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006521D1
c3_at 0x11b7, 3, add esp, strict byte -0x18 ; VA=006521D3
c3_at 0x11ba, 1, push ebx ; VA=006521D6
c3_at 0x11bb, 5, call near 0x705944 ; VA=006521D7
c3_at 0x11c0, 3, mov edx, dword [byte ebp + 8] ; VA=006521DC
c3_at 0x11c3, 5, call near 0x706090 ; VA=006521DF
c3_at 0x11c8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006521E4
c3_at 0x11ca, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006521E6
c3_at 0x11cc, 2, je short 0x65223c ; VA=006521E8
c3_at 0x11ce, 6, mov eax, dword [dword ebx + 0x98] ; VA=006521EA
c3_at 0x11d4, 6, mov edx, dword [dword 0x81ec58] ; VA=006521F0
c3_at 0x11da, 5, call near 0x40470c ; VA=006521F6
c3_at 0x11df, 2, c3rr 0x84, al, al ; test al, al ; VA=006521FB
c3_at 0x11e1, 2, je short 0x65223c ; VA=006521FD
c3_at 0x11e3, 3, mov eax, dword [byte ebp + 0xc] ; VA=006521FF
c3_at 0x11e6, 3, mov dword [byte ebp - 0x18], eax ; VA=00652202
c3_at 0x11e9, 3, mov eax, dword [byte ebp + 0x10] ; VA=00652205
c3_at 0x11ec, 3, mov dword [byte ebp - 0x14], eax ; VA=00652208
c3_at 0x11ef, 3, mov eax, dword [byte ebp + 0x14] ; VA=0065220B
c3_at 0x11f2, 3, mov dword [byte ebp - 0x10], eax ; VA=0065220E
c3_at 0x11f5, 3, mov eax, dword [byte ebp + 0x18] ; VA=00652211
c3_at 0x11f8, 3, mov dword [byte ebp - 0xc], eax ; VA=00652214
c3_at 0x11fb, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00652217
c3_at 0x11fe, 3, mov dword [byte ebp - 8], eax ; VA=0065221A
c3_at 0x1201, 3, mov eax, dword [byte ebp + 0x20] ; VA=0065221D
c3_at 0x1204, 3, mov dword [byte ebp - 4], eax ; VA=00652220
c3_at 0x1207, 3, lea edx, [byte ebp - 0x18] ; VA=00652223
c3_at 0x120a, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652226
c3_at 0x1210, 5, call near 0x81fee4 ; VA=0065222C
c3_at 0x1215, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652231
c3_at 0x121b, 5, call near 0x8202a0 ; VA=00652237
c3_at 0x1220, 1, pop ebx ; VA=0065223C
c3_at 0x1221, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0065223D
c3_at 0x1223, 1, pop ebp ; VA=0065223F
c3_at 0x1224, 3, ret 0x1c ; VA=00652240
opaque 0x1227, 0x251643, 0x1
c3_at 0x1228, 1, push ebp ; VA=00652244
c3_at 0x1229, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652245
c3_at 0x122b, 6, add esp, strict dword 0xffffff10 ; VA=00652247
c3_at 0x1231, 1, push ebx ; VA=0065224D
c3_at 0x1232, 1, push esi ; VA=0065224E
c3_at 0x1233, 1, push edi ; VA=0065224F
c3_at 0x1234, 5, call near 0x705944 ; VA=00652250
c3_at 0x1239, 3, mov edx, dword [byte ebp + 8] ; VA=00652255
c3_at 0x123c, 5, call near 0x706090 ; VA=00652258
c3_at 0x1241, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0065225D
c3_at 0x1243, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=0065225F
c3_at 0x1245, 6, je near 0x652361 ; VA=00652261
c3_at 0x124b, 6, mov eax, dword [dword edi + 0x98] ; VA=00652267
c3_at 0x1251, 6, mov edx, dword [dword 0x81ec58] ; VA=0065226D
c3_at 0x1257, 5, call near 0x40470c ; VA=00652273
c3_at 0x125c, 2, c3rr 0x84, al, al ; test al, al ; VA=00652278
c3_at 0x125e, 6, je near 0x652361 ; VA=0065227A
c3_at 0x1264, 3, push dword [byte ebp + 0xc] ; VA=00652280
c3_at 0x1267, 3, push dword [byte ebp + 0x10] ; VA=00652283
c3_at 0x126a, 3, push dword [byte ebp + 0x14] ; VA=00652286
c3_at 0x126d, 3, lea eax, [byte ebp - 0xc] ; VA=00652289
c3_at 0x1270, 5, call near 0x4a2144 ; VA=0065228C
c3_at 0x1275, 3, push dword [byte ebp + 0x18] ; VA=00652291
c3_at 0x1278, 3, push dword [byte ebp + 0x1c] ; VA=00652294
c3_at 0x127b, 3, push dword [byte ebp + 0x20] ; VA=00652297
c3_at 0x127e, 3, lea eax, [byte ebp - 0x18] ; VA=0065229A
c3_at 0x1281, 5, call near 0x4a2144 ; VA=0065229D
c3_at 0x1286, 6, mov esi, dword [dword edi + 0x98] ; VA=006522A2
c3_at 0x128c, 4, cmp byte [byte esi + 0x31], strict byte 1 ; VA=006522A8
c3_at 0x1290, 2, jne short 0x6522c0 ; VA=006522AC
c3_at 0x1292, 6, lea edx, [dword ebp - 0xb0] ; VA=006522AE
c3_at 0x1298, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006522B4
c3_at 0x129a, 5, call near 0x81f95c ; VA=006522B6
c3_at 0x129f, 5, jmp near 0x65234e ; VA=006522BB
c3_at 0x12a4, 6, mov esi, dword [dword edi + 0xa4] ; VA=006522C0
c3_at 0x12aa, 6, mov eax, dword [dword esi + 0xa0] ; VA=006522C6
c3_at 0x12b0, 7, cmp byte [dword eax + 0xec], strict byte 2 ; VA=006522CC
c3_at 0x12b7, 2, je short 0x6522ee ; VA=006522D3
c3_at 0x12b9, 6, mov eax, dword [dword esi + 0xa0] ; VA=006522D5
c3_at 0x12bf, 7, cmp byte [dword eax + 0xec], strict byte 0 ; VA=006522DB
c3_at 0x12c6, 2, jne short 0x6522fa ; VA=006522E2
c3_at 0x12c8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006522E4
c3_at 0x12ca, 5, call near 0x56a530 ; VA=006522E6
c3_at 0x12cf, 1, dec eax ; VA=006522EB
c3_at 0x12d0, 2, jg short 0x6522fa ; VA=006522EC
c3_at 0x12d2, 3, lea edx, [byte ebp - 0x30] ; VA=006522EE
c3_at 0x12d5, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006522F1
c3_at 0x12d7, 2, mov ecx, dword [eax] ; VA=006522F3
c3_at 0x12d9, 3, call dword [byte ecx + 0x5c] ; VA=006522F5
c3_at 0x12dc, 2, jmp short 0x652322 ; VA=006522F8
c3_at 0x12de, 3, lea eax, [byte ebp - 0x24] ; VA=006522FA
c3_at 0x12e1, 1, push eax ; VA=006522FD
c3_at 0x12e2, 6, mov edx, dword [dword esi + 0xa4] ; VA=006522FE
c3_at 0x12e8, 6, mov eax, dword [dword esi + 0xa0] ; VA=00652304
c3_at 0x12ee, 5, call near 0x5658f4 ; VA=0065230A
c3_at 0x12f3, 1, push eax ; VA=0065230F
c3_at 0x12f4, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00652310
c3_at 0x12f6, 5, call near 0x7c772c ; VA=00652312
c3_at 0x12fb, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00652317
c3_at 0x12fd, 3, lea ecx, [byte ebp - 0x30] ; VA=00652319
c3_at 0x1300, 1, pop eax ; VA=0065231C
c3_at 0x1301, 5, call near 0x5624f4 ; VA=0065231D
c3_at 0x1306, 6, lea edx, [dword ebp - 0xb0] ; VA=00652322
c3_at 0x130c, 3, lea eax, [byte ebp - 0x30] ; VA=00652328
c3_at 0x130f, 5, call near 0x4c5390 ; VA=0065232B
c3_at 0x1314, 6, lea edx, [dword ebp - 0xf0] ; VA=00652330
c3_at 0x131a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00652336
c3_at 0x131c, 5, call near 0x4ca134 ; VA=00652338
c3_at 0x1321, 6, lea edx, [dword ebp - 0xf0] ; VA=0065233D
c3_at 0x1327, 6, lea eax, [dword ebp - 0xb0] ; VA=00652343
c3_at 0x132d, 5, call near 0x4c4f10 ; VA=00652349
c3_at 0x1332, 3, lea ecx, [byte ebp - 0x18] ; VA=0065234E
c3_at 0x1335, 3, lea edx, [byte ebp - 0xc] ; VA=00652351
c3_at 0x1338, 6, lea eax, [dword ebp - 0xb0] ; VA=00652354
c3_at 0x133e, 5, call near 0x4c5798 ; VA=0065235A
c3_at 0x1343, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065235F
c3_at 0x1345, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00652361
c3_at 0x1347, 1, pop edi ; VA=00652363
c3_at 0x1348, 1, pop esi ; VA=00652364
c3_at 0x1349, 1, pop ebx ; VA=00652365
c3_at 0x134a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00652366
c3_at 0x134c, 1, pop ebp ; VA=00652368
c3_at 0x134d, 3, ret 0x1c ; VA=00652369
c3_at 0x1350, 1, push ebp ; VA=0065236C
c3_at 0x1351, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065236D
c3_at 0x1353, 6, add esp, strict dword 0xffffff10 ; VA=0065236F
c3_at 0x1359, 1, push ebx ; VA=00652375
c3_at 0x135a, 5, call near 0x705944 ; VA=00652376
c3_at 0x135f, 3, mov edx, dword [byte ebp + 8] ; VA=0065237B
c3_at 0x1362, 5, call near 0x706090 ; VA=0065237E
c3_at 0x1367, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652383
c3_at 0x1369, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652385
c3_at 0x136b, 6, je near 0x652412 ; VA=00652387
c3_at 0x1371, 3, push dword [byte ebp + 0xc] ; VA=0065238D
c3_at 0x1374, 3, push dword [byte ebp + 0x10] ; VA=00652390
c3_at 0x1377, 3, push dword [byte ebp + 0x14] ; VA=00652393
c3_at 0x137a, 3, lea eax, [byte ebp - 0x24] ; VA=00652396
c3_at 0x137d, 5, call near 0x4a2144 ; VA=00652399
c3_at 0x1382, 3, push dword [byte ebp + 0x18] ; VA=0065239E
c3_at 0x1385, 3, push dword [byte ebp + 0x1c] ; VA=006523A1
c3_at 0x1388, 3, push dword [byte ebp + 0x20] ; VA=006523A4
c3_at 0x138b, 3, lea eax, [byte ebp - 0x30] ; VA=006523A7
c3_at 0x138e, 5, call near 0x4a2144 ; VA=006523AA
c3_at 0x1393, 3, mov eax, dword [byte ebp + 0x24] ; VA=006523AF
c3_at 0x1396, 3, mov dword [byte ebp - 0x18], eax ; VA=006523B2
c3_at 0x1399, 3, mov eax, dword [byte ebp + 0x28] ; VA=006523B5
c3_at 0x139c, 3, mov dword [byte ebp - 0x14], eax ; VA=006523B8
c3_at 0x139f, 3, mov eax, dword [byte ebp + 0x2c] ; VA=006523BB
c3_at 0x13a2, 3, mov dword [byte ebp - 0x10], eax ; VA=006523BE
c3_at 0x13a5, 3, mov eax, dword [byte ebp + 0x30] ; VA=006523C1
c3_at 0x13a8, 3, mov dword [byte ebp - 0xc], eax ; VA=006523C4
c3_at 0x13ab, 3, mov eax, dword [byte ebp + 0x34] ; VA=006523C7
c3_at 0x13ae, 3, mov dword [byte ebp - 8], eax ; VA=006523CA
c3_at 0x13b1, 3, mov eax, dword [byte ebp + 0x38] ; VA=006523CD
c3_at 0x13b4, 3, mov dword [byte ebp - 4], eax ; VA=006523D0
c3_at 0x13b7, 6, lea edx, [dword ebp - 0xb0] ; VA=006523D3
c3_at 0x13bd, 3, lea eax, [byte ebp - 0x18] ; VA=006523D9
c3_at 0x13c0, 5, call near 0x4c5390 ; VA=006523DC
c3_at 0x13c5, 6, lea edx, [dword ebp - 0xf0] ; VA=006523E1
c3_at 0x13cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006523E7
c3_at 0x13cd, 5, call near 0x4ca134 ; VA=006523E9
c3_at 0x13d2, 6, lea edx, [dword ebp - 0xf0] ; VA=006523EE
c3_at 0x13d8, 6, lea eax, [dword ebp - 0xb0] ; VA=006523F4
c3_at 0x13de, 5, call near 0x4c4f10 ; VA=006523FA
c3_at 0x13e3, 3, lea ecx, [byte ebp - 0x30] ; VA=006523FF
c3_at 0x13e6, 3, lea edx, [byte ebp - 0x24] ; VA=00652402
c3_at 0x13e9, 6, lea eax, [dword ebp - 0xb0] ; VA=00652405
c3_at 0x13ef, 5, call near 0x4c5798 ; VA=0065240B
c3_at 0x13f4, 2, jmp short 0x652414 ; VA=00652410
c3_at 0x13f6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652412
c3_at 0x13f8, 1, pop ebx ; VA=00652414
c3_at 0x13f9, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00652415
c3_at 0x13fb, 1, pop ebp ; VA=00652417
c3_at 0x13fc, 3, ret 0x34 ; VA=00652418
opaque 0x13ff, 0x25181b, 0x1
c3_at 0x1400, 1, push ebp ; VA=0065241C
c3_at 0x1401, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065241D
c3_at 0x1403, 1, push ecx ; VA=0065241F
c3_at 0x1404, 1, push ebx ; VA=00652420
c3_at 0x1405, 5, call near 0x705944 ; VA=00652421
c3_at 0x140a, 3, mov edx, dword [byte ebp + 8] ; VA=00652426
c3_at 0x140d, 5, call near 0x706090 ; VA=00652429
c3_at 0x1412, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065242E
c3_at 0x1414, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652430
c3_at 0x1416, 2, je short 0x652457 ; VA=00652432
c3_at 0x1418, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652434
c3_at 0x141e, 6, mov edx, dword [dword 0x81ec58] ; VA=0065243A
c3_at 0x1424, 5, call near 0x40470c ; VA=00652440
c3_at 0x1429, 2, c3rr 0x84, al, al ; test al, al ; VA=00652445
c3_at 0x142b, 2, je short 0x652457 ; VA=00652447
c3_at 0x142d, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652449
c3_at 0x1433, 3, mov eax, dword [byte eax + 0x4c] ; VA=0065244F
c3_at 0x1436, 3, mov dword [byte ebp - 4], eax ; VA=00652452
c3_at 0x1439, 2, jmp short 0x65245c ; VA=00652455
c3_at 0x143b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652457
c3_at 0x143d, 3, mov dword [byte ebp - 4], eax ; VA=00652459
c3_at 0x1440, 3, fld dword [byte ebp - 4] ; VA=0065245C
c3_at 0x1443, 1, pop ebx ; VA=0065245F
c3_at 0x1444, 1, pop ecx ; VA=00652460
c3_at 0x1445, 1, pop ebp ; VA=00652461
c3_at 0x1446, 3, ret 4 ; VA=00652462
opaque 0x1449, 0x251865, 0x3
c3_at 0x144c, 1, push ebp ; VA=00652468
c3_at 0x144d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652469
c3_at 0x144f, 1, push ebx ; VA=0065246B
c3_at 0x1450, 5, call near 0x705944 ; VA=0065246C
c3_at 0x1455, 3, mov edx, dword [byte ebp + 8] ; VA=00652471
c3_at 0x1458, 5, call near 0x706090 ; VA=00652474
c3_at 0x145d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652479
c3_at 0x145f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065247B
c3_at 0x1461, 2, je short 0x6524ad ; VA=0065247D
c3_at 0x1463, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065247F
c3_at 0x1469, 6, mov edx, dword [dword 0x81ec58] ; VA=00652485
c3_at 0x146f, 5, call near 0x40470c ; VA=0065248B
c3_at 0x1474, 2, c3rr 0x84, al, al ; test al, al ; VA=00652490
c3_at 0x1476, 2, je short 0x6524ad ; VA=00652492
c3_at 0x1478, 3, push dword [byte ebp + 0xc] ; VA=00652494
c3_at 0x147b, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652497
c3_at 0x1481, 5, call near 0x81ff38 ; VA=0065249D
c3_at 0x1486, 6, mov eax, dword [dword ebx + 0x98] ; VA=006524A2
c3_at 0x148c, 5, call near 0x8202a0 ; VA=006524A8
c3_at 0x1491, 1, pop ebx ; VA=006524AD
c3_at 0x1492, 1, pop ebp ; VA=006524AE
c3_at 0x1493, 3, ret 8 ; VA=006524AF
opaque 0x1496, 0x2518b2, 0x2
c3_at 0x1498, 1, push ebp ; VA=006524B4
c3_at 0x1499, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006524B5
c3_at 0x149b, 1, push ebx ; VA=006524B7
c3_at 0x149c, 5, call near 0x705944 ; VA=006524B8
c3_at 0x14a1, 3, mov edx, dword [byte ebp + 8] ; VA=006524BD
c3_at 0x14a4, 5, call near 0x706090 ; VA=006524C0
c3_at 0x14a9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006524C5
c3_at 0x14ab, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006524C7
c3_at 0x14ad, 2, je short 0x6524ed ; VA=006524C9
c3_at 0x14af, 6, mov eax, dword [dword ebx + 0x98] ; VA=006524CB
c3_at 0x14b5, 6, mov edx, dword [dword 0x81ec58] ; VA=006524D1
c3_at 0x14bb, 5, call near 0x40470c ; VA=006524D7
c3_at 0x14c0, 2, c3rr 0x84, al, al ; test al, al ; VA=006524DC
c3_at 0x14c2, 2, je short 0x6524ed ; VA=006524DE
c3_at 0x14c4, 6, mov eax, dword [dword ebx + 0x98] ; VA=006524E0
c3_at 0x14ca, 5, call near 0x81ffc4 ; VA=006524E6
c3_at 0x14cf, 2, jmp short 0x6524ef ; VA=006524EB
c3_at 0x14d1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006524ED
c3_at 0x14d3, 1, pop ebx ; VA=006524EF
c3_at 0x14d4, 1, pop ebp ; VA=006524F0
c3_at 0x14d5, 3, ret 4 ; VA=006524F1
c3_at 0x14d8, 1, push ebp ; VA=006524F4
c3_at 0x14d9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006524F5
c3_at 0x14db, 1, push ebx ; VA=006524F7
c3_at 0x14dc, 5, call near 0x705944 ; VA=006524F8
c3_at 0x14e1, 3, mov edx, dword [byte ebp + 8] ; VA=006524FD
c3_at 0x14e4, 5, call near 0x706090 ; VA=00652500
c3_at 0x14e9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652505
c3_at 0x14eb, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652507
c3_at 0x14ed, 2, je short 0x65252e ; VA=00652509
c3_at 0x14ef, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065250B
c3_at 0x14f5, 6, mov edx, dword [dword 0x81ec58] ; VA=00652511
c3_at 0x14fb, 5, call near 0x40470c ; VA=00652517
c3_at 0x1500, 2, c3rr 0x84, al, al ; test al, al ; VA=0065251C
c3_at 0x1502, 2, je short 0x65252e ; VA=0065251E
c3_at 0x1504, 3, mov dl, byte [byte ebp + 0xc] ; VA=00652520
c3_at 0x1507, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652523
c3_at 0x150d, 5, call near 0x81ff94 ; VA=00652529
c3_at 0x1512, 1, pop ebx ; VA=0065252E
c3_at 0x1513, 1, pop ebp ; VA=0065252F
c3_at 0x1514, 3, ret 8 ; VA=00652530
opaque 0x1517, 0x251933, 0x1
c3_at 0x1518, 1, push ebp ; VA=00652534
c3_at 0x1519, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652535
c3_at 0x151b, 1, push ebx ; VA=00652537
c3_at 0x151c, 5, call near 0x705944 ; VA=00652538
c3_at 0x1521, 3, mov edx, dword [byte ebp + 8] ; VA=0065253D
c3_at 0x1524, 5, call near 0x706090 ; VA=00652540
c3_at 0x1529, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652545
c3_at 0x152b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652547
c3_at 0x152d, 2, je short 0x65256d ; VA=00652549
c3_at 0x152f, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065254B
c3_at 0x1535, 6, mov edx, dword [dword 0x81ec58] ; VA=00652551
c3_at 0x153b, 5, call near 0x40470c ; VA=00652557
c3_at 0x1540, 2, c3rr 0x84, al, al ; test al, al ; VA=0065255C
c3_at 0x1542, 2, je short 0x65256d ; VA=0065255E
c3_at 0x1544, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652560
c3_at 0x154a, 5, call near 0x81ffe0 ; VA=00652566
c3_at 0x154f, 2, jmp short 0x65256f ; VA=0065256B
c3_at 0x1551, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065256D
c3_at 0x1553, 1, pop ebx ; VA=0065256F
c3_at 0x1554, 1, pop ebp ; VA=00652570
c3_at 0x1555, 3, ret 4 ; VA=00652571
c3_at 0x1558, 1, push ebp ; VA=00652574
c3_at 0x1559, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652575
c3_at 0x155b, 1, push ebx ; VA=00652577
c3_at 0x155c, 5, call near 0x705944 ; VA=00652578
c3_at 0x1561, 3, mov edx, dword [byte ebp + 8] ; VA=0065257D
c3_at 0x1564, 5, call near 0x706090 ; VA=00652580
c3_at 0x1569, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652585
c3_at 0x156b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652587
c3_at 0x156d, 2, je short 0x6525ae ; VA=00652589
c3_at 0x156f, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065258B
c3_at 0x1575, 6, mov edx, dword [dword 0x81ec58] ; VA=00652591
c3_at 0x157b, 5, call near 0x40470c ; VA=00652597
c3_at 0x1580, 2, c3rr 0x84, al, al ; test al, al ; VA=0065259C
c3_at 0x1582, 2, je short 0x6525ae ; VA=0065259E
c3_at 0x1584, 3, mov dl, byte [byte ebp + 0xc] ; VA=006525A0
c3_at 0x1587, 6, mov eax, dword [dword ebx + 0x98] ; VA=006525A3
c3_at 0x158d, 5, call near 0x81ffcc ; VA=006525A9
c3_at 0x1592, 1, pop ebx ; VA=006525AE
c3_at 0x1593, 1, pop ebp ; VA=006525AF
c3_at 0x1594, 3, ret 8 ; VA=006525B0
opaque 0x1597, 0x2519b3, 0x1
c3_at 0x1598, 1, push ebp ; VA=006525B4
c3_at 0x1599, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006525B5
c3_at 0x159b, 1, push ebx ; VA=006525B7
c3_at 0x159c, 5, call near 0x705944 ; VA=006525B8
c3_at 0x15a1, 3, mov edx, dword [byte ebp + 8] ; VA=006525BD
c3_at 0x15a4, 5, call near 0x706090 ; VA=006525C0
c3_at 0x15a9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006525C5
c3_at 0x15ab, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006525C7
c3_at 0x15ad, 2, je short 0x6525ed ; VA=006525C9
c3_at 0x15af, 6, mov eax, dword [dword ebx + 0x98] ; VA=006525CB
c3_at 0x15b5, 6, mov edx, dword [dword 0x81ec58] ; VA=006525D1
c3_at 0x15bb, 5, call near 0x40470c ; VA=006525D7
c3_at 0x15c0, 2, c3rr 0x84, al, al ; test al, al ; VA=006525DC
c3_at 0x15c2, 2, je short 0x6525ed ; VA=006525DE
c3_at 0x15c4, 6, mov eax, dword [dword ebx + 0x98] ; VA=006525E0
c3_at 0x15ca, 5, call near 0x820028 ; VA=006525E6
c3_at 0x15cf, 2, jmp short 0x6525ef ; VA=006525EB
c3_at 0x15d1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006525ED
c3_at 0x15d3, 1, pop ebx ; VA=006525EF
c3_at 0x15d4, 1, pop ebp ; VA=006525F0
c3_at 0x15d5, 3, ret 4 ; VA=006525F1
c3_at 0x15d8, 1, push ebp ; VA=006525F4
c3_at 0x15d9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006525F5
c3_at 0x15db, 1, push ebx ; VA=006525F7
c3_at 0x15dc, 5, call near 0x705944 ; VA=006525F8
c3_at 0x15e1, 3, mov edx, dword [byte ebp + 8] ; VA=006525FD
c3_at 0x15e4, 5, call near 0x706090 ; VA=00652600
c3_at 0x15e9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652605
c3_at 0x15eb, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652607
c3_at 0x15ed, 2, je short 0x65262e ; VA=00652609
c3_at 0x15ef, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065260B
c3_at 0x15f5, 6, mov edx, dword [dword 0x81ec58] ; VA=00652611
c3_at 0x15fb, 5, call near 0x40470c ; VA=00652617
c3_at 0x1600, 2, c3rr 0x84, al, al ; test al, al ; VA=0065261C
c3_at 0x1602, 2, je short 0x65262e ; VA=0065261E
c3_at 0x1604, 3, mov dl, byte [byte ebp + 0xc] ; VA=00652620
c3_at 0x1607, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652623
c3_at 0x160d, 5, call near 0x81ffe8 ; VA=00652629
c3_at 0x1612, 1, pop ebx ; VA=0065262E
c3_at 0x1613, 1, pop ebp ; VA=0065262F
c3_at 0x1614, 3, ret 8 ; VA=00652630
opaque 0x1617, 0x251a33, 0x1
c3_at 0x1618, 1, push ebp ; VA=00652634
c3_at 0x1619, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652635
c3_at 0x161b, 1, push ebx ; VA=00652637
c3_at 0x161c, 5, call near 0x705944 ; VA=00652638
c3_at 0x1621, 3, mov edx, dword [byte ebp + 8] ; VA=0065263D
c3_at 0x1624, 5, call near 0x706090 ; VA=00652640
c3_at 0x1629, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652645
c3_at 0x162b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652647
c3_at 0x162d, 2, je short 0x65266d ; VA=00652649
c3_at 0x162f, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065264B
c3_at 0x1635, 6, mov edx, dword [dword 0x81ec58] ; VA=00652651
c3_at 0x163b, 5, call near 0x40470c ; VA=00652657
c3_at 0x1640, 2, c3rr 0x84, al, al ; test al, al ; VA=0065265C
c3_at 0x1642, 2, je short 0x65266d ; VA=0065265E
c3_at 0x1644, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652660
c3_at 0x164a, 5, call near 0x820050 ; VA=00652666
c3_at 0x164f, 2, jmp short 0x65266f ; VA=0065266B
c3_at 0x1651, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065266D
c3_at 0x1653, 1, pop ebx ; VA=0065266F
c3_at 0x1654, 1, pop ebp ; VA=00652670
c3_at 0x1655, 3, ret 4 ; VA=00652671
c3_at 0x1658, 1, push ebp ; VA=00652674
c3_at 0x1659, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652675
c3_at 0x165b, 1, push ebx ; VA=00652677
c3_at 0x165c, 5, call near 0x705944 ; VA=00652678
c3_at 0x1661, 3, mov edx, dword [byte ebp + 8] ; VA=0065267D
c3_at 0x1664, 5, call near 0x706090 ; VA=00652680
c3_at 0x1669, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652685
c3_at 0x166b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652687
c3_at 0x166d, 2, je short 0x6526ae ; VA=00652689
c3_at 0x166f, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065268B
c3_at 0x1675, 6, mov edx, dword [dword 0x81ec58] ; VA=00652691
c3_at 0x167b, 5, call near 0x40470c ; VA=00652697
c3_at 0x1680, 2, c3rr 0x84, al, al ; test al, al ; VA=0065269C
c3_at 0x1682, 2, je short 0x6526ae ; VA=0065269E
c3_at 0x1684, 3, mov dl, byte [byte ebp + 0xc] ; VA=006526A0
c3_at 0x1687, 6, mov eax, dword [dword ebx + 0x98] ; VA=006526A3
c3_at 0x168d, 5, call near 0x820030 ; VA=006526A9
c3_at 0x1692, 1, pop ebx ; VA=006526AE
c3_at 0x1693, 1, pop ebp ; VA=006526AF
c3_at 0x1694, 3, ret 8 ; VA=006526B0
opaque 0x1697, 0x251ab3, 0x1
c3_at 0x1698, 1, push ebp ; VA=006526B4
c3_at 0x1699, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006526B5
c3_at 0x169b, 1, push ecx ; VA=006526B7
c3_at 0x169c, 1, push ebx ; VA=006526B8
c3_at 0x169d, 5, call near 0x705944 ; VA=006526B9
c3_at 0x16a2, 3, mov edx, dword [byte ebp + 8] ; VA=006526BE
c3_at 0x16a5, 5, call near 0x706090 ; VA=006526C1
c3_at 0x16aa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006526C6
c3_at 0x16ac, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006526C8
c3_at 0x16ae, 2, je short 0x6526ef ; VA=006526CA
c3_at 0x16b0, 6, mov eax, dword [dword ebx + 0x98] ; VA=006526CC
c3_at 0x16b6, 6, mov edx, dword [dword 0x81ec58] ; VA=006526D2
c3_at 0x16bc, 5, call near 0x40470c ; VA=006526D8
c3_at 0x16c1, 2, c3rr 0x84, al, al ; test al, al ; VA=006526DD
c3_at 0x16c3, 2, je short 0x6526ef ; VA=006526DF
c3_at 0x16c5, 6, mov eax, dword [dword ebx + 0x98] ; VA=006526E1
c3_at 0x16cb, 3, mov eax, dword [byte eax + 0x50] ; VA=006526E7
c3_at 0x16ce, 3, mov dword [byte ebp - 4], eax ; VA=006526EA
c3_at 0x16d1, 2, jmp short 0x6526f4 ; VA=006526ED
c3_at 0x16d3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006526EF
c3_at 0x16d5, 3, mov dword [byte ebp - 4], eax ; VA=006526F1
c3_at 0x16d8, 3, fld dword [byte ebp - 4] ; VA=006526F4
c3_at 0x16db, 1, pop ebx ; VA=006526F7
c3_at 0x16dc, 1, pop ecx ; VA=006526F8
c3_at 0x16dd, 1, pop ebp ; VA=006526F9
c3_at 0x16de, 3, ret 4 ; VA=006526FA
opaque 0x16e1, 0x251afd, 0x3
c3_at 0x16e4, 1, push ebp ; VA=00652700
c3_at 0x16e5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652701
c3_at 0x16e7, 1, push ebx ; VA=00652703
c3_at 0x16e8, 5, call near 0x705944 ; VA=00652704
c3_at 0x16ed, 3, mov edx, dword [byte ebp + 8] ; VA=00652709
c3_at 0x16f0, 5, call near 0x706090 ; VA=0065270C
c3_at 0x16f5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652711
c3_at 0x16f7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652713
c3_at 0x16f9, 2, je short 0x652738 ; VA=00652715
c3_at 0x16fb, 6, mov eax, dword [dword ebx + 0x98] ; VA=00652717
c3_at 0x1701, 6, mov edx, dword [dword 0x81ec58] ; VA=0065271D
c3_at 0x1707, 5, call near 0x40470c ; VA=00652723
c3_at 0x170c, 2, c3rr 0x84, al, al ; test al, al ; VA=00652728
c3_at 0x170e, 2, je short 0x652738 ; VA=0065272A
c3_at 0x1710, 6, mov eax, dword [dword ebx + 0x98] ; VA=0065272C
c3_at 0x1716, 3, mov edx, dword [byte ebp + 0xc] ; VA=00652732
c3_at 0x1719, 3, mov dword [byte eax + 0x50], edx ; VA=00652735
c3_at 0x171c, 1, pop ebx ; VA=00652738
c3_at 0x171d, 1, pop ebp ; VA=00652739
c3_at 0x171e, 3, ret 8 ; VA=0065273A
opaque 0x1721, 0x251b3d, 0x3
c3_at 0x1724, 1, push ebp ; VA=00652740
c3_at 0x1725, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652741
c3_at 0x1727, 1, push ebx ; VA=00652743
c3_at 0x1728, 1, push esi ; VA=00652744
c3_at 0x1729, 5, call near 0x705944 ; VA=00652745
c3_at 0x172e, 3, mov edx, dword [byte ebp + 8] ; VA=0065274A
c3_at 0x1731, 5, call near 0x706090 ; VA=0065274D
c3_at 0x1736, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652752
c3_at 0x1738, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652754
c3_at 0x173a, 2, je short 0x65277a ; VA=00652756
c3_at 0x173c, 6, mov esi, dword [dword ebx + 0xc8] ; VA=00652758
c3_at 0x1742, 3, mov edx, dword [byte esi + 0x1c] ; VA=0065275E
c3_at 0x1745, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00652761
c3_at 0x1747, 5, call near 0x846754 ; VA=00652763
c3_at 0x174c, 2, c3rr 0x84, al, al ; test al, al ; VA=00652768
c3_at 0x174e, 2, je short 0x65277a ; VA=0065276A
c3_at 0x1750, 6, mov eax, dword [dword ebx + 0xc8] ; VA=0065276C
c3_at 0x1756, 3, mov eax, dword [byte eax + 0x1c] ; VA=00652772
c3_at 0x1759, 3, mov al, byte [byte eax + 0x44] ; VA=00652775
c3_at 0x175c, 2, jmp short 0x65277c ; VA=00652778
c3_at 0x175e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065277A
c3_at 0x1760, 1, pop esi ; VA=0065277C
c3_at 0x1761, 1, pop ebx ; VA=0065277D
c3_at 0x1762, 1, pop ebp ; VA=0065277E
c3_at 0x1763, 3, ret 4 ; VA=0065277F
opaque 0x1766, 0x251b82, 0x2
c3_at 0x1768, 1, push ebp ; VA=00652784
c3_at 0x1769, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652785
c3_at 0x176b, 1, push ebx ; VA=00652787
c3_at 0x176c, 1, push esi ; VA=00652788
c3_at 0x176d, 5, call near 0x705944 ; VA=00652789
c3_at 0x1772, 3, mov edx, dword [byte ebp + 8] ; VA=0065278E
c3_at 0x1775, 5, call near 0x706090 ; VA=00652791
c3_at 0x177a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652796
c3_at 0x177c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652798
c3_at 0x177e, 2, je short 0x6527fa ; VA=0065279A
c3_at 0x1780, 6, mov esi, dword [dword ebx + 0xc8] ; VA=0065279C
c3_at 0x1786, 3, mov edx, dword [byte esi + 0x1c] ; VA=006527A2
c3_at 0x1789, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006527A5
c3_at 0x178b, 5, call near 0x846754 ; VA=006527A7
c3_at 0x1790, 2, c3rr 0x84, al, al ; test al, al ; VA=006527AC
c3_at 0x1792, 2, je short 0x6527fa ; VA=006527AE
c3_at 0x1794, 6, mov eax, dword [dword ebx + 0xc8] ; VA=006527B0
c3_at 0x179a, 3, mov eax, dword [byte eax + 0x1c] ; VA=006527B6
c3_at 0x179d, 3, mov dl, byte [byte ebp + 0xc] ; VA=006527B9
c3_at 0x17a0, 3, mov byte [byte eax + 0x44], dl ; VA=006527BC
c3_at 0x17a3, 6, mov eax, dword [dword ebx + 0xc8] ; VA=006527BF
c3_at 0x17a9, 3, mov eax, dword [byte eax + 0x1c] ; VA=006527C5
c3_at 0x17ac, 4, cmp byte [byte eax + 0xc], strict byte 0 ; VA=006527C8
c3_at 0x17b0, 2, je short 0x6527ec ; VA=006527CC
c3_at 0x17b2, 4, cmp byte [byte eax + 0xd], strict byte 0 ; VA=006527CE
c3_at 0x17b6, 2, je short 0x6527ec ; VA=006527D2
c3_at 0x17b8, 4, cmp byte [byte eax + 0x44], strict byte 0 ; VA=006527D4
c3_at 0x17bc, 2, je short 0x6527ec ; VA=006527D8
c3_at 0x17be, 6, mov dword [dword ebx + 0x114], ebx ; VA=006527DA
c3_at 0x17c4, 10, mov dword [dword ebx + 0x110], strict dword 0x7cf4f4 ; VA=006527E0
c3_at 0x17ce, 2, jmp short 0x6527fa ; VA=006527EA
c3_at 0x17d0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006527EC
c3_at 0x17d2, 6, mov dword [dword ebx + 0x110], eax ; VA=006527EE
c3_at 0x17d8, 6, mov dword [dword ebx + 0x114], eax ; VA=006527F4
c3_at 0x17de, 1, pop esi ; VA=006527FA
c3_at 0x17df, 1, pop ebx ; VA=006527FB
c3_at 0x17e0, 1, pop ebp ; VA=006527FC
c3_at 0x17e1, 3, ret 8 ; VA=006527FD
c3_at 0x17e4, 1, push ebp ; VA=00652800
c3_at 0x17e5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652801
c3_at 0x17e7, 1, push ebx ; VA=00652803
c3_at 0x17e8, 1, push esi ; VA=00652804
c3_at 0x17e9, 1, push edi ; VA=00652805
c3_at 0x17ea, 3, mov edi, dword [byte ebp + 8] ; VA=00652806
c3_at 0x17ed, 5, call near 0x705944 ; VA=00652809
c3_at 0x17f2, 3, mov edx, dword [byte ebp + 0xc] ; VA=0065280E
c3_at 0x17f5, 5, call near 0x706090 ; VA=00652811
c3_at 0x17fa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652816
c3_at 0x17fc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652818
c3_at 0x17fe, 2, je short 0x652845 ; VA=0065281A
c3_at 0x1800, 6, mov esi, dword [dword ebx + 0xc8] ; VA=0065281C
c3_at 0x1806, 3, mov edx, dword [byte esi + 0x1c] ; VA=00652822
c3_at 0x1809, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00652825
c3_at 0x180b, 5, call near 0x846754 ; VA=00652827
c3_at 0x1810, 2, c3rr 0x84, al, al ; test al, al ; VA=0065282C
c3_at 0x1812, 2, je short 0x652845 ; VA=0065282E
c3_at 0x1814, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00652830
c3_at 0x1816, 6, mov edx, dword [dword ebx + 0xc8] ; VA=00652832
c3_at 0x181c, 3, mov edx, dword [byte edx + 0x1c] ; VA=00652838
c3_at 0x181f, 3, mov edx, dword [byte edx + 0x48] ; VA=0065283B
c3_at 0x1822, 5, call near 0x405454 ; VA=0065283E
c3_at 0x1827, 2, jmp short 0x65284c ; VA=00652843
c3_at 0x1829, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00652845
c3_at 0x182b, 5, call near 0x405400 ; VA=00652847
c3_at 0x1830, 1, pop edi ; VA=0065284C
c3_at 0x1831, 1, pop esi ; VA=0065284D
c3_at 0x1832, 1, pop ebx ; VA=0065284E
c3_at 0x1833, 1, pop ebp ; VA=0065284F
c3_at 0x1834, 3, ret 8 ; VA=00652850
opaque 0x1837, 0x251c53, 0x1
c3_at 0x1838, 1, push ebp ; VA=00652854
c3_at 0x1839, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652855
c3_at 0x183b, 1, push ebx ; VA=00652857
c3_at 0x183c, 1, push esi ; VA=00652858
c3_at 0x183d, 3, mov eax, dword [byte ebp + 0xc] ; VA=00652859
c3_at 0x1840, 5, call near 0x4058b0 ; VA=0065285C
c3_at 0x1845, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652861
c3_at 0x1847, 1, push ebp ; VA=00652863
c3_at 0x1848, 5, push strict dword 0x6528c0 ; VA=00652864
c3_at 0x184d, 3, push dword fs:[eax] ; VA=00652869
c3_at 0x1850, 3, mov dword fs:[eax], esp ; VA=0065286C
c3_at 0x1853, 5, call near 0x705944 ; VA=0065286F
c3_at 0x1858, 3, mov edx, dword [byte ebp + 8] ; VA=00652874
c3_at 0x185b, 5, call near 0x706090 ; VA=00652877
c3_at 0x1860, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065287C
c3_at 0x1862, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065287E
c3_at 0x1864, 2, je short 0x6528aa ; VA=00652880
c3_at 0x1866, 6, mov esi, dword [dword ebx + 0xc8] ; VA=00652882
c3_at 0x186c, 3, mov edx, dword [byte esi + 0x1c] ; VA=00652888
c3_at 0x186f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065288B
c3_at 0x1871, 5, call near 0x846754 ; VA=0065288D
c3_at 0x1876, 2, c3rr 0x84, al, al ; test al, al ; VA=00652892
c3_at 0x1878, 2, je short 0x6528aa ; VA=00652894
c3_at 0x187a, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00652896
c3_at 0x1880, 3, mov eax, dword [byte eax + 0x1c] ; VA=0065289C
c3_at 0x1883, 3, add eax, strict byte 0x48 ; VA=0065289F
c3_at 0x1886, 3, mov edx, dword [byte ebp + 0xc] ; VA=006528A2
c3_at 0x1889, 5, call near 0x405454 ; VA=006528A5
c3_at 0x188e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006528AA
c3_at 0x1890, 1, pop edx ; VA=006528AC
c3_at 0x1891, 1, pop ecx ; VA=006528AD
c3_at 0x1892, 1, pop ecx ; VA=006528AE
c3_at 0x1893, 3, mov dword fs:[eax], edx ; VA=006528AF
c3_at 0x1896, 5, push strict dword 0x6528c7 ; VA=006528B2
c3_at 0x189b, 3, lea eax, [byte ebp + 0xc] ; VA=006528B7
c3_at 0x189e, 5, call near 0x405400 ; VA=006528BA
c3_at 0x18a3, 1, ret ; VA=006528BF
c3_at 0x18a4, 5, jmp near 0x404d1c ; VA=006528C0
c3_at 0x18a9, 2, jmp short 0x6528b7 ; VA=006528C5
c3_at 0x18ab, 1, pop esi ; VA=006528C7
c3_at 0x18ac, 1, pop ebx ; VA=006528C8
c3_at 0x18ad, 1, pop ebp ; VA=006528C9
c3_at 0x18ae, 3, ret 8 ; VA=006528CA
opaque 0x18b1, 0x251ccd, 0x3
c3_at 0x18b4, 1, push ebp ; VA=006528D0
c3_at 0x18b5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006528D1
c3_at 0x18b7, 1, push ecx ; VA=006528D3
c3_at 0x18b8, 5, call near 0x705944 ; VA=006528D4
c3_at 0x18bd, 3, mov edx, dword [byte ebp + 8] ; VA=006528D9
c3_at 0x18c0, 5, call near 0x706090 ; VA=006528DC
c3_at 0x18c5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006528E1
c3_at 0x18c7, 2, je short 0x6528fc ; VA=006528E3
c3_at 0x18c9, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=006528E5
c3_at 0x18d0, 2, je short 0x6528fc ; VA=006528EC
c3_at 0x18d2, 6, mov eax, dword [dword eax + 0x198] ; VA=006528EE
c3_at 0x18d8, 3, mov eax, dword [byte eax + 0x14] ; VA=006528F4
c3_at 0x18db, 3, mov dword [byte ebp - 4], eax ; VA=006528F7
c3_at 0x18de, 2, jmp short 0x652901 ; VA=006528FA
c3_at 0x18e0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006528FC
c3_at 0x18e2, 3, mov dword [byte ebp - 4], eax ; VA=006528FE
c3_at 0x18e5, 3, fld dword [byte ebp - 4] ; VA=00652901
c3_at 0x18e8, 1, pop ecx ; VA=00652904
c3_at 0x18e9, 1, pop ebp ; VA=00652905
c3_at 0x18ea, 3, ret 4 ; VA=00652906
opaque 0x18ed, 0x251d09, 0x3
c3_at 0x18f0, 1, push ebp ; VA=0065290C
c3_at 0x18f1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065290D
c3_at 0x18f3, 5, call near 0x705944 ; VA=0065290F
c3_at 0x18f8, 3, mov edx, dword [byte ebp + 8] ; VA=00652914
c3_at 0x18fb, 5, call near 0x706090 ; VA=00652917
c3_at 0x1900, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065291C
c3_at 0x1902, 2, je short 0x652935 ; VA=0065291E
c3_at 0x1904, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00652920
c3_at 0x190b, 2, je short 0x652935 ; VA=00652927
c3_at 0x190d, 6, mov eax, dword [dword eax + 0x198] ; VA=00652929
c3_at 0x1913, 3, mov edx, dword [byte ebp + 0xc] ; VA=0065292F
c3_at 0x1916, 3, mov dword [byte eax + 0x14], edx ; VA=00652932
c3_at 0x1919, 1, pop ebp ; VA=00652935
c3_at 0x191a, 3, ret 8 ; VA=00652936
opaque 0x191d, 0x251d39, 0x3
c3_at 0x1920, 1, push ebp ; VA=0065293C
c3_at 0x1921, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065293D
c3_at 0x1923, 1, push ecx ; VA=0065293F
c3_at 0x1924, 5, call near 0x705944 ; VA=00652940
c3_at 0x1929, 3, mov edx, dword [byte ebp + 8] ; VA=00652945
c3_at 0x192c, 5, call near 0x706090 ; VA=00652948
c3_at 0x1931, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065294D
c3_at 0x1933, 2, je short 0x652968 ; VA=0065294F
c3_at 0x1935, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00652951
c3_at 0x193c, 2, je short 0x652968 ; VA=00652958
c3_at 0x193e, 6, mov eax, dword [dword eax + 0x198] ; VA=0065295A
c3_at 0x1944, 3, mov eax, dword [byte eax + 0x18] ; VA=00652960
c3_at 0x1947, 3, mov dword [byte ebp - 4], eax ; VA=00652963
c3_at 0x194a, 2, jmp short 0x65296d ; VA=00652966
c3_at 0x194c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652968
c3_at 0x194e, 3, mov dword [byte ebp - 4], eax ; VA=0065296A
c3_at 0x1951, 3, fld dword [byte ebp - 4] ; VA=0065296D
c3_at 0x1954, 1, pop ecx ; VA=00652970
c3_at 0x1955, 1, pop ebp ; VA=00652971
c3_at 0x1956, 3, ret 4 ; VA=00652972
opaque 0x1959, 0x251d75, 0x3
c3_at 0x195c, 1, push ebp ; VA=00652978
c3_at 0x195d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652979
c3_at 0x195f, 5, call near 0x705944 ; VA=0065297B
c3_at 0x1964, 3, mov edx, dword [byte ebp + 8] ; VA=00652980
c3_at 0x1967, 5, call near 0x706090 ; VA=00652983
c3_at 0x196c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652988
c3_at 0x196e, 2, je short 0x6529a1 ; VA=0065298A
c3_at 0x1970, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=0065298C
c3_at 0x1977, 2, je short 0x6529a1 ; VA=00652993
c3_at 0x1979, 6, mov eax, dword [dword eax + 0x198] ; VA=00652995
c3_at 0x197f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0065299B
c3_at 0x1982, 3, mov dword [byte eax + 0x18], edx ; VA=0065299E
c3_at 0x1985, 1, pop ebp ; VA=006529A1
c3_at 0x1986, 3, ret 8 ; VA=006529A2
opaque 0x1989, 0x251da5, 0x3
c3_at 0x198c, 1, push ebp ; VA=006529A8
c3_at 0x198d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006529A9
c3_at 0x198f, 1, push ecx ; VA=006529AB
c3_at 0x1990, 5, call near 0x705944 ; VA=006529AC
c3_at 0x1995, 3, mov edx, dword [byte ebp + 8] ; VA=006529B1
c3_at 0x1998, 5, call near 0x706090 ; VA=006529B4
c3_at 0x199d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006529B9
c3_at 0x199f, 2, je short 0x6529d4 ; VA=006529BB
c3_at 0x19a1, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=006529BD
c3_at 0x19a8, 2, je short 0x6529d4 ; VA=006529C4
c3_at 0x19aa, 6, mov eax, dword [dword eax + 0x198] ; VA=006529C6
c3_at 0x19b0, 3, mov eax, dword [byte eax + 0x1c] ; VA=006529CC
c3_at 0x19b3, 3, mov dword [byte ebp - 4], eax ; VA=006529CF
c3_at 0x19b6, 2, jmp short 0x6529d9 ; VA=006529D2
c3_at 0x19b8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006529D4
c3_at 0x19ba, 3, mov dword [byte ebp - 4], eax ; VA=006529D6
c3_at 0x19bd, 3, fld dword [byte ebp - 4] ; VA=006529D9
c3_at 0x19c0, 1, pop ecx ; VA=006529DC
c3_at 0x19c1, 1, pop ebp ; VA=006529DD
c3_at 0x19c2, 3, ret 4 ; VA=006529DE
opaque 0x19c5, 0x251de1, 0x3
c3_at 0x19c8, 1, push ebp ; VA=006529E4
c3_at 0x19c9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006529E5
c3_at 0x19cb, 5, call near 0x705944 ; VA=006529E7
c3_at 0x19d0, 3, mov edx, dword [byte ebp + 8] ; VA=006529EC
c3_at 0x19d3, 5, call near 0x706090 ; VA=006529EF
c3_at 0x19d8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006529F4
c3_at 0x19da, 2, je short 0x652a0d ; VA=006529F6
c3_at 0x19dc, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=006529F8
c3_at 0x19e3, 2, je short 0x652a0d ; VA=006529FF
c3_at 0x19e5, 6, mov eax, dword [dword eax + 0x198] ; VA=00652A01
c3_at 0x19eb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00652A07
c3_at 0x19ee, 3, mov dword [byte eax + 0x1c], edx ; VA=00652A0A
c3_at 0x19f1, 1, pop ebp ; VA=00652A0D
c3_at 0x19f2, 3, ret 8 ; VA=00652A0E
opaque 0x19f5, 0x251e11, 0x3
c3_at 0x19f8, 1, push ebp ; VA=00652A14
c3_at 0x19f9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652A15
c3_at 0x19fb, 1, push ecx ; VA=00652A17
c3_at 0x19fc, 5, call near 0x705944 ; VA=00652A18
c3_at 0x1a01, 3, mov edx, dword [byte ebp + 8] ; VA=00652A1D
c3_at 0x1a04, 5, call near 0x706090 ; VA=00652A20
c3_at 0x1a09, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652A25
c3_at 0x1a0b, 2, je short 0x652a40 ; VA=00652A27
c3_at 0x1a0d, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00652A29
c3_at 0x1a14, 2, je short 0x652a40 ; VA=00652A30
c3_at 0x1a16, 6, mov eax, dword [dword eax + 0x198] ; VA=00652A32
c3_at 0x1a1c, 3, mov eax, dword [byte eax + 0x20] ; VA=00652A38
c3_at 0x1a1f, 3, mov dword [byte ebp - 4], eax ; VA=00652A3B
c3_at 0x1a22, 2, jmp short 0x652a45 ; VA=00652A3E
c3_at 0x1a24, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652A40
c3_at 0x1a26, 3, mov dword [byte ebp - 4], eax ; VA=00652A42
c3_at 0x1a29, 3, fld dword [byte ebp - 4] ; VA=00652A45
c3_at 0x1a2c, 1, pop ecx ; VA=00652A48
c3_at 0x1a2d, 1, pop ebp ; VA=00652A49
c3_at 0x1a2e, 3, ret 4 ; VA=00652A4A
opaque 0x1a31, 0x251e4d, 0x3
c3_at 0x1a34, 1, push ebp ; VA=00652A50
c3_at 0x1a35, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652A51
c3_at 0x1a37, 5, call near 0x705944 ; VA=00652A53
c3_at 0x1a3c, 3, mov edx, dword [byte ebp + 8] ; VA=00652A58
c3_at 0x1a3f, 5, call near 0x706090 ; VA=00652A5B
c3_at 0x1a44, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652A60
c3_at 0x1a46, 2, je short 0x652a79 ; VA=00652A62
c3_at 0x1a48, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00652A64
c3_at 0x1a4f, 2, je short 0x652a79 ; VA=00652A6B
c3_at 0x1a51, 6, mov eax, dword [dword eax + 0x198] ; VA=00652A6D
c3_at 0x1a57, 3, mov edx, dword [byte ebp + 0xc] ; VA=00652A73
c3_at 0x1a5a, 3, mov dword [byte eax + 0x20], edx ; VA=00652A76
c3_at 0x1a5d, 1, pop ebp ; VA=00652A79
c3_at 0x1a5e, 3, ret 8 ; VA=00652A7A
opaque 0x1a61, 0x251e7d, 0x3
c3_at 0x1a64, 1, push ebp ; VA=00652A80
c3_at 0x1a65, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652A81
c3_at 0x1a67, 1, push ecx ; VA=00652A83
c3_at 0x1a68, 5, call near 0x705944 ; VA=00652A84
c3_at 0x1a6d, 3, mov edx, dword [byte ebp + 8] ; VA=00652A89
c3_at 0x1a70, 5, call near 0x706090 ; VA=00652A8C
c3_at 0x1a75, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652A91
c3_at 0x1a77, 2, je short 0x652aac ; VA=00652A93
c3_at 0x1a79, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00652A95
c3_at 0x1a80, 2, je short 0x652aac ; VA=00652A9C
c3_at 0x1a82, 6, mov eax, dword [dword eax + 0x198] ; VA=00652A9E
c3_at 0x1a88, 3, mov eax, dword [byte eax + 0x24] ; VA=00652AA4
c3_at 0x1a8b, 3, mov dword [byte ebp - 4], eax ; VA=00652AA7
c3_at 0x1a8e, 2, jmp short 0x652ab1 ; VA=00652AAA
c3_at 0x1a90, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652AAC
c3_at 0x1a92, 3, mov dword [byte ebp - 4], eax ; VA=00652AAE
c3_at 0x1a95, 3, fld dword [byte ebp - 4] ; VA=00652AB1
c3_at 0x1a98, 1, pop ecx ; VA=00652AB4
c3_at 0x1a99, 1, pop ebp ; VA=00652AB5
c3_at 0x1a9a, 3, ret 4 ; VA=00652AB6
opaque 0x1a9d, 0x251eb9, 0x3
c3_at 0x1aa0, 1, push ebp ; VA=00652ABC
c3_at 0x1aa1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652ABD
c3_at 0x1aa3, 5, call near 0x705944 ; VA=00652ABF
c3_at 0x1aa8, 3, mov edx, dword [byte ebp + 8] ; VA=00652AC4
c3_at 0x1aab, 5, call near 0x706090 ; VA=00652AC7
c3_at 0x1ab0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652ACC
c3_at 0x1ab2, 2, je short 0x652ae5 ; VA=00652ACE
c3_at 0x1ab4, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00652AD0
c3_at 0x1abb, 2, je short 0x652ae5 ; VA=00652AD7
c3_at 0x1abd, 6, mov eax, dword [dword eax + 0x198] ; VA=00652AD9
c3_at 0x1ac3, 3, mov edx, dword [byte ebp + 0xc] ; VA=00652ADF
c3_at 0x1ac6, 3, mov dword [byte eax + 0x24], edx ; VA=00652AE2
c3_at 0x1ac9, 1, pop ebp ; VA=00652AE5
c3_at 0x1aca, 3, ret 8 ; VA=00652AE6
opaque 0x1acd, 0x251ee9, 0x3
c3_at 0x1ad0, 1, push ebp ; VA=00652AEC
c3_at 0x1ad1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652AED
c3_at 0x1ad3, 1, push ecx ; VA=00652AEF
c3_at 0x1ad4, 5, call near 0x705944 ; VA=00652AF0
c3_at 0x1ad9, 3, mov edx, dword [byte ebp + 8] ; VA=00652AF5
c3_at 0x1adc, 5, call near 0x706090 ; VA=00652AF8
c3_at 0x1ae1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652AFD
c3_at 0x1ae3, 2, je short 0x652b18 ; VA=00652AFF
c3_at 0x1ae5, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00652B01
c3_at 0x1aec, 2, je short 0x652b18 ; VA=00652B08
c3_at 0x1aee, 6, mov eax, dword [dword eax + 0x198] ; VA=00652B0A
c3_at 0x1af4, 3, mov eax, dword [byte eax + 0x28] ; VA=00652B10
c3_at 0x1af7, 3, mov dword [byte ebp - 4], eax ; VA=00652B13
c3_at 0x1afa, 2, jmp short 0x652b1d ; VA=00652B16
c3_at 0x1afc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652B18
c3_at 0x1afe, 3, mov dword [byte ebp - 4], eax ; VA=00652B1A
c3_at 0x1b01, 3, fld dword [byte ebp - 4] ; VA=00652B1D
c3_at 0x1b04, 1, pop ecx ; VA=00652B20
c3_at 0x1b05, 1, pop ebp ; VA=00652B21
c3_at 0x1b06, 3, ret 4 ; VA=00652B22
opaque 0x1b09, 0x251f25, 0x3
c3_at 0x1b0c, 1, push ebp ; VA=00652B28
c3_at 0x1b0d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652B29
c3_at 0x1b0f, 5, call near 0x705944 ; VA=00652B2B
c3_at 0x1b14, 3, mov edx, dword [byte ebp + 8] ; VA=00652B30
c3_at 0x1b17, 5, call near 0x706090 ; VA=00652B33
c3_at 0x1b1c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652B38
c3_at 0x1b1e, 2, je short 0x652b51 ; VA=00652B3A
c3_at 0x1b20, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00652B3C
c3_at 0x1b27, 2, je short 0x652b51 ; VA=00652B43
c3_at 0x1b29, 6, mov eax, dword [dword eax + 0x198] ; VA=00652B45
c3_at 0x1b2f, 3, mov edx, dword [byte ebp + 0xc] ; VA=00652B4B
c3_at 0x1b32, 3, mov dword [byte eax + 0x28], edx ; VA=00652B4E
c3_at 0x1b35, 1, pop ebp ; VA=00652B51
c3_at 0x1b36, 3, ret 8 ; VA=00652B52
opaque 0x1b39, 0x251f55, 0x3
c3_at 0x1b3c, 1, push ebp ; VA=00652B58
c3_at 0x1b3d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652B59
c3_at 0x1b3f, 1, push ecx ; VA=00652B5B
c3_at 0x1b40, 5, call near 0x705944 ; VA=00652B5C
c3_at 0x1b45, 3, mov edx, dword [byte ebp + 8] ; VA=00652B61
c3_at 0x1b48, 5, call near 0x706090 ; VA=00652B64
c3_at 0x1b4d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652B69
c3_at 0x1b4f, 2, je short 0x652b84 ; VA=00652B6B
c3_at 0x1b51, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00652B6D
c3_at 0x1b58, 2, je short 0x652b84 ; VA=00652B74
c3_at 0x1b5a, 6, mov eax, dword [dword eax + 0x198] ; VA=00652B76
c3_at 0x1b60, 3, mov eax, dword [byte eax + 0x2c] ; VA=00652B7C
c3_at 0x1b63, 3, mov dword [byte ebp - 4], eax ; VA=00652B7F
c3_at 0x1b66, 2, jmp short 0x652b89 ; VA=00652B82
c3_at 0x1b68, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652B84
c3_at 0x1b6a, 3, mov dword [byte ebp - 4], eax ; VA=00652B86
c3_at 0x1b6d, 3, fld dword [byte ebp - 4] ; VA=00652B89
c3_at 0x1b70, 1, pop ecx ; VA=00652B8C
c3_at 0x1b71, 1, pop ebp ; VA=00652B8D
c3_at 0x1b72, 3, ret 4 ; VA=00652B8E
opaque 0x1b75, 0x251f91, 0x3
c3_at 0x1b78, 1, push ebp ; VA=00652B94
c3_at 0x1b79, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652B95
c3_at 0x1b7b, 5, call near 0x705944 ; VA=00652B97
c3_at 0x1b80, 3, mov edx, dword [byte ebp + 8] ; VA=00652B9C
c3_at 0x1b83, 5, call near 0x706090 ; VA=00652B9F
c3_at 0x1b88, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652BA4
c3_at 0x1b8a, 2, je short 0x652bbd ; VA=00652BA6
c3_at 0x1b8c, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00652BA8
c3_at 0x1b93, 2, je short 0x652bbd ; VA=00652BAF
c3_at 0x1b95, 6, mov eax, dword [dword eax + 0x198] ; VA=00652BB1
c3_at 0x1b9b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00652BB7
c3_at 0x1b9e, 3, mov dword [byte eax + 0x2c], edx ; VA=00652BBA
c3_at 0x1ba1, 1, pop ebp ; VA=00652BBD
c3_at 0x1ba2, 3, ret 8 ; VA=00652BBE
opaque 0x1ba5, 0x251fc1, 0x3
c3_at 0x1ba8, 1, push ebp ; VA=00652BC4
c3_at 0x1ba9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652BC5
c3_at 0x1bab, 1, push ecx ; VA=00652BC7
c3_at 0x1bac, 5, call near 0x705944 ; VA=00652BC8
c3_at 0x1bb1, 3, mov edx, dword [byte ebp + 8] ; VA=00652BCD
c3_at 0x1bb4, 5, call near 0x706090 ; VA=00652BD0
c3_at 0x1bb9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652BD5
c3_at 0x1bbb, 2, je short 0x652bf0 ; VA=00652BD7
c3_at 0x1bbd, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00652BD9
c3_at 0x1bc4, 2, je short 0x652bf0 ; VA=00652BE0
c3_at 0x1bc6, 6, mov eax, dword [dword eax + 0x198] ; VA=00652BE2
c3_at 0x1bcc, 3, mov eax, dword [byte eax + 0x30] ; VA=00652BE8
c3_at 0x1bcf, 3, mov dword [byte ebp - 4], eax ; VA=00652BEB
c3_at 0x1bd2, 2, jmp short 0x652bf5 ; VA=00652BEE
c3_at 0x1bd4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652BF0
c3_at 0x1bd6, 3, mov dword [byte ebp - 4], eax ; VA=00652BF2
c3_at 0x1bd9, 3, fld dword [byte ebp - 4] ; VA=00652BF5
c3_at 0x1bdc, 1, pop ecx ; VA=00652BF8
c3_at 0x1bdd, 1, pop ebp ; VA=00652BF9
c3_at 0x1bde, 3, ret 4 ; VA=00652BFA
opaque 0x1be1, 0x251ffd, 0x3
c3_at 0x1be4, 1, push ebp ; VA=00652C00
c3_at 0x1be5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652C01
c3_at 0x1be7, 5, call near 0x705944 ; VA=00652C03
c3_at 0x1bec, 3, mov edx, dword [byte ebp + 8] ; VA=00652C08
c3_at 0x1bef, 5, call near 0x706090 ; VA=00652C0B
c3_at 0x1bf4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652C10
c3_at 0x1bf6, 2, je short 0x652c29 ; VA=00652C12
c3_at 0x1bf8, 7, cmp byte [dword eax + 0x19c], strict byte 0 ; VA=00652C14
c3_at 0x1bff, 2, je short 0x652c29 ; VA=00652C1B
c3_at 0x1c01, 6, mov eax, dword [dword eax + 0x198] ; VA=00652C1D
c3_at 0x1c07, 3, mov edx, dword [byte ebp + 0xc] ; VA=00652C23
c3_at 0x1c0a, 3, mov dword [byte eax + 0x30], edx ; VA=00652C26
c3_at 0x1c0d, 1, pop ebp ; VA=00652C29
c3_at 0x1c0e, 3, ret 8 ; VA=00652C2A
opaque 0x1c11, 0x25202d, 0x3
c3_at 0x1c14, 1, push ebp ; VA=00652C30
c3_at 0x1c15, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652C31
c3_at 0x1c17, 5, call near 0x705944 ; VA=00652C33
c3_at 0x1c1c, 3, mov edx, dword [byte ebp + 8] ; VA=00652C38
c3_at 0x1c1f, 5, call near 0x706090 ; VA=00652C3B
c3_at 0x1c24, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652C40
c3_at 0x1c26, 2, je short 0x652c4f ; VA=00652C42
c3_at 0x1c28, 6, mov eax, dword [dword eax + 0x198] ; VA=00652C44
c3_at 0x1c2e, 3, mov al, byte [byte eax + 0x3c] ; VA=00652C4A
c3_at 0x1c31, 2, jmp short 0x652c51 ; VA=00652C4D
c3_at 0x1c33, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652C4F
c3_at 0x1c35, 1, pop ebp ; VA=00652C51
c3_at 0x1c36, 3, ret 4 ; VA=00652C52
opaque 0x1c39, 0x252055, 0x3
c3_at 0x1c3c, 1, push ebp ; VA=00652C58
c3_at 0x1c3d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652C59
c3_at 0x1c3f, 5, call near 0x705944 ; VA=00652C5B
c3_at 0x1c44, 3, mov edx, dword [byte ebp + 8] ; VA=00652C60
c3_at 0x1c47, 5, call near 0x706090 ; VA=00652C63
c3_at 0x1c4c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652C68
c3_at 0x1c4e, 2, je short 0x652c78 ; VA=00652C6A
c3_at 0x1c50, 6, mov eax, dword [dword eax + 0x198] ; VA=00652C6C
c3_at 0x1c56, 3, mov dl, byte [byte ebp + 0xc] ; VA=00652C72
c3_at 0x1c59, 3, mov byte [byte eax + 0x3c], dl ; VA=00652C75
c3_at 0x1c5c, 1, pop ebp ; VA=00652C78
c3_at 0x1c5d, 3, ret 8 ; VA=00652C79
c3_at 0x1c60, 5, call near 0x705944 ; VA=00652C7C
c3_at 0x1c65, 5, call near 0x705d48 ; VA=00652C81
c3_at 0x1c6a, 2, c3rr 0x84, al, al ; test al, al ; VA=00652C86
c3_at 0x1c6c, 2, je short 0x652ca3 ; VA=00652C88
c3_at 0x1c6e, 5, call near 0x705944 ; VA=00652C8A
c3_at 0x1c73, 5, call near 0x705d38 ; VA=00652C8F
c3_at 0x1c78, 6, mov eax, dword [dword eax + 0xcc] ; VA=00652C94
c3_at 0x1c7e, 5, call near 0x7d5d0c ; VA=00652C9A
c3_at 0x1c83, 3, and eax, strict byte 0x7f ; VA=00652C9F
c3_at 0x1c86, 1, ret ; VA=00652CA2
c3_at 0x1c87, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652CA3
c3_at 0x1c89, 1, ret ; VA=00652CA5
opaque 0x1c8a, 0x2520a6, 0x2
c3_at 0x1c8c, 1, push ebp ; VA=00652CA8
c3_at 0x1c8d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652CA9
c3_at 0x1c8f, 1, push ebx ; VA=00652CAB
c3_at 0x1c90, 5, call near 0x705944 ; VA=00652CAC
c3_at 0x1c95, 3, mov edx, dword [byte ebp + 8] ; VA=00652CB1
c3_at 0x1c98, 5, call near 0x706090 ; VA=00652CB4
c3_at 0x1c9d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652CB9
c3_at 0x1c9f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652CBB
c3_at 0x1ca1, 2, je short 0x652ccf ; VA=00652CBD
c3_at 0x1ca3, 6, mov eax, dword [dword ebx + 0xcc] ; VA=00652CBF
c3_at 0x1ca9, 5, call near 0x7d5d0c ; VA=00652CC5
c3_at 0x1cae, 3, and eax, strict byte 0x7f ; VA=00652CCA
c3_at 0x1cb1, 2, jmp short 0x652cd1 ; VA=00652CCD
c3_at 0x1cb3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652CCF
c3_at 0x1cb5, 1, pop ebx ; VA=00652CD1
c3_at 0x1cb6, 1, pop ebp ; VA=00652CD2
c3_at 0x1cb7, 3, ret 4 ; VA=00652CD3
opaque 0x1cba, 0x2520d6, 0x2
c3_at 0x1cbc, 1, push ebx ; VA=00652CD8
c3_at 0x1cbd, 5, call near 0x705944 ; VA=00652CD9
c3_at 0x1cc2, 5, call near 0x705d48 ; VA=00652CDE
c3_at 0x1cc7, 2, c3rr 0x84, al, al ; test al, al ; VA=00652CE3
c3_at 0x1cc9, 2, je short 0x652d2a ; VA=00652CE5
c3_at 0x1ccb, 5, call near 0x705944 ; VA=00652CE7
c3_at 0x1cd0, 5, call near 0x705d38 ; VA=00652CEC
c3_at 0x1cd5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652CF1
c3_at 0x1cd7, 7, cmp byte [dword ebx + 0xa0], strict byte 0 ; VA=00652CF3
c3_at 0x1cde, 2, je short 0x652d26 ; VA=00652CFA
c3_at 0x1ce0, 5, call near 0x705944 ; VA=00652CFC
c3_at 0x1ce5, 3, mov eax, dword [byte eax + 0x4c] ; VA=00652D01
c3_at 0x1ce8, 5, call near 0x7101ec ; VA=00652D04
c3_at 0x1ced, 3, mov eax, dword [byte eax + 0x34] ; VA=00652D09
c3_at 0x1cf0, 6, mov eax, dword [dword eax + 0xb0] ; VA=00652D0C
c3_at 0x1cf6, 6, mov eax, dword [dword eax + 0x150] ; VA=00652D12
c3_at 0x1cfc, 6, mov edx, dword [dword ebx + 0x98] ; VA=00652D18
c3_at 0x1d02, 3, cmp eax, dword [byte edx + 0x10] ; VA=00652D1E
c3_at 0x1d05, 3, setle al ; VA=00652D21
c3_at 0x1d08, 2, jmp short 0x652d2c ; VA=00652D24
c3_at 0x1d0a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652D26
c3_at 0x1d0c, 1, pop ebx ; VA=00652D28
c3_at 0x1d0d, 1, ret ; VA=00652D29
c3_at 0x1d0e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652D2A
c3_at 0x1d10, 1, pop ebx ; VA=00652D2C
c3_at 0x1d11, 1, ret ; VA=00652D2D
opaque 0x1d12, 0x25212e, 0x2
c3_at 0x1d14, 1, push ebp ; VA=00652D30
c3_at 0x1d15, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652D31
c3_at 0x1d17, 1, push ebx ; VA=00652D33
c3_at 0x1d18, 5, call near 0x705944 ; VA=00652D34
c3_at 0x1d1d, 3, mov edx, dword [byte ebp + 8] ; VA=00652D39
c3_at 0x1d20, 5, call near 0x706090 ; VA=00652D3C
c3_at 0x1d25, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652D41
c3_at 0x1d27, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652D43
c3_at 0x1d29, 2, je short 0x652d7e ; VA=00652D45
c3_at 0x1d2b, 7, cmp byte [dword ebx + 0xa0], strict byte 0 ; VA=00652D47
c3_at 0x1d32, 2, je short 0x652d7a ; VA=00652D4E
c3_at 0x1d34, 5, call near 0x705944 ; VA=00652D50
c3_at 0x1d39, 3, mov eax, dword [byte eax + 0x4c] ; VA=00652D55
c3_at 0x1d3c, 5, call near 0x7101ec ; VA=00652D58
c3_at 0x1d41, 3, mov eax, dword [byte eax + 0x34] ; VA=00652D5D
c3_at 0x1d44, 6, mov eax, dword [dword eax + 0xb0] ; VA=00652D60
c3_at 0x1d4a, 6, mov eax, dword [dword eax + 0x150] ; VA=00652D66
c3_at 0x1d50, 6, mov edx, dword [dword ebx + 0x98] ; VA=00652D6C
c3_at 0x1d56, 3, cmp eax, dword [byte edx + 0x10] ; VA=00652D72
c3_at 0x1d59, 3, setle al ; VA=00652D75
c3_at 0x1d5c, 2, jmp short 0x652d80 ; VA=00652D78
c3_at 0x1d5e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652D7A
c3_at 0x1d60, 2, jmp short 0x652d80 ; VA=00652D7C
c3_at 0x1d62, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652D7E
c3_at 0x1d64, 1, pop ebx ; VA=00652D80
c3_at 0x1d65, 1, pop ebp ; VA=00652D81
c3_at 0x1d66, 3, ret 4 ; VA=00652D82
opaque 0x1d69, 0x252185, 0x3
c3_at 0x1d6c, 1, push ebp ; VA=00652D88
c3_at 0x1d6d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652D89
c3_at 0x1d6f, 1, push ebx ; VA=00652D8B
c3_at 0x1d70, 5, call near 0x705944 ; VA=00652D8C
c3_at 0x1d75, 3, mov edx, dword [byte ebp + 8] ; VA=00652D91
c3_at 0x1d78, 5, call near 0x706090 ; VA=00652D94
c3_at 0x1d7d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652D99
c3_at 0x1d7f, 5, call near 0x705944 ; VA=00652D9B
c3_at 0x1d84, 3, mov edx, dword [byte ebp + 0xc] ; VA=00652DA0
c3_at 0x1d87, 5, call near 0x706090 ; VA=00652DA3
c3_at 0x1d8c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652DA8
c3_at 0x1d8e, 2, je short 0x652dcb ; VA=00652DAA
c3_at 0x1d90, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652DAC
c3_at 0x1d92, 2, je short 0x652dcb ; VA=00652DAE
c3_at 0x1d94, 7, cmp byte [dword ebx + 0xa0], strict byte 0 ; VA=00652DB0
c3_at 0x1d9b, 2, je short 0x652dcb ; VA=00652DB7
c3_at 0x1d9d, 7, cmp byte [dword eax + 0xa0], strict byte 0 ; VA=00652DB9
c3_at 0x1da4, 2, je short 0x652dcb ; VA=00652DC0
c3_at 0x1da6, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00652DC2
c3_at 0x1da8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00652DC4
c3_at 0x1daa, 5, call near 0x7cfed0 ; VA=00652DC6
c3_at 0x1daf, 1, pop ebx ; VA=00652DCB
c3_at 0x1db0, 1, pop ebp ; VA=00652DCC
c3_at 0x1db1, 3, ret 8 ; VA=00652DCD
c3_at 0x1db4, 1, push ebp ; VA=00652DD0
c3_at 0x1db5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652DD1
c3_at 0x1db7, 1, push ecx ; VA=00652DD3
c3_at 0x1db8, 1, push ebx ; VA=00652DD4
c3_at 0x1db9, 1, push esi ; VA=00652DD5
c3_at 0x1dba, 1, push edi ; VA=00652DD6
c3_at 0x1dbb, 5, call near 0x705944 ; VA=00652DD7
c3_at 0x1dc0, 3, mov edx, dword [byte ebp + 8] ; VA=00652DDC
c3_at 0x1dc3, 5, call near 0x706090 ; VA=00652DDF
c3_at 0x1dc8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652DE4
c3_at 0x1dca, 5, call near 0x705944 ; VA=00652DE6
c3_at 0x1dcf, 3, mov edx, dword [byte ebp + 0xc] ; VA=00652DEB
c3_at 0x1dd2, 5, call near 0x706090 ; VA=00652DEE
c3_at 0x1dd7, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00652DF3
c3_at 0x1dd9, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652DF5
c3_at 0x1ddb, 6, je near 0x652ed2 ; VA=00652DF7
c3_at 0x1de1, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00652DFD
c3_at 0x1de3, 6, je near 0x652ed2 ; VA=00652DFF
c3_at 0x1de9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00652E05
c3_at 0x1deb, 5, call near 0x7ced58 ; VA=00652E07
c3_at 0x1df0, 6, mov edi, dword [dword ebx + 0x174] ; VA=00652E0C
c3_at 0x1df6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00652E12
c3_at 0x1df8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00652E14
c3_at 0x1dfa, 2, mov ecx, dword [eax] ; VA=00652E16
c3_at 0x1dfc, 6, call dword [dword ecx + 0x84] ; VA=00652E18
c3_at 0x1e02, 5, call near 0x705944 ; VA=00652E1E
c3_at 0x1e07, 3, mov eax, dword [byte eax + 0x4c] ; VA=00652E23
c3_at 0x1e0a, 5, call near 0x7101ec ; VA=00652E26
c3_at 0x1e0f, 3, mov eax, dword [byte eax + 0x34] ; VA=00652E2B
c3_at 0x1e12, 6, mov eax, dword [dword eax + 0xb0] ; VA=00652E2E
c3_at 0x1e18, 6, mov eax, dword [dword eax + 0x190] ; VA=00652E34
c3_at 0x1e1e, 3, mov dword [byte ebp - 4], eax ; VA=00652E3A
c3_at 0x1e21, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00652E3D
c3_at 0x1e23, 2, jle short 0x652e69 ; VA=00652E3F
c3_at 0x1e25, 3, mov eax, dword [byte ebp - 4] ; VA=00652E41
c3_at 0x1e28, 3, cmp edi, dword [byte eax + 0xc] ; VA=00652E44
c3_at 0x1e2b, 2, jge short 0x652e69 ; VA=00652E47
c3_at 0x1e2d, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00652E49
c3_at 0x1e2f, 3, mov eax, dword [byte ebp - 4] ; VA=00652E4B
c3_at 0x1e32, 5, call near 0x89df30 ; VA=00652E4E
c3_at 0x1e37, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652E53
c3_at 0x1e39, 2, jne short 0x652e69 ; VA=00652E55
c3_at 0x1e3b, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=00652E57
c3_at 0x1e3d, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00652E59
c3_at 0x1e3f, 3, mov eax, dword [byte ebp - 4] ; VA=00652E5B
c3_at 0x1e42, 5, call near 0x89e030 ; VA=00652E5E
c3_at 0x1e47, 6, mov dword [dword ebx + 0x174], edi ; VA=00652E63
c3_at 0x1e4d, 7, mov byte [dword ebx + 0xa0], strict byte 0 ; VA=00652E69
c3_at 0x1e54, 7, mov byte [dword ebx + 0x10c], strict byte 1 ; VA=00652E70
c3_at 0x1e5b, 6, mov eax, dword [dword ebx + 0xa8] ; VA=00652E77
c3_at 0x1e61, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652E7D
c3_at 0x1e63, 2, je short 0x652e88 ; VA=00652E7F
c3_at 0x1e65, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00652E81
c3_at 0x1e67, 5, call near 0x78ed30 ; VA=00652E83
c3_at 0x1e6c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652E88
c3_at 0x1e6e, 6, mov dword [dword ebx + 0x98], eax ; VA=00652E8A
c3_at 0x1e74, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00652E90
c3_at 0x1e76, 5, call near 0x7ced34 ; VA=00652E92
c3_at 0x1e7b, 6, mov edx, dword [dword esi + 0xa4] ; VA=00652E97
c3_at 0x1e81, 6, mov edx, dword [dword edx + 0xa0] ; VA=00652E9D
c3_at 0x1e87, 6, mov edx, dword [dword edx + 0x1b8] ; VA=00652EA3
c3_at 0x1e8d, 6, mov eax, dword [dword ebx + 0xa4] ; VA=00652EA9
c3_at 0x1e93, 6, mov ecx, dword [dword eax + 0xa0] ; VA=00652EAF
c3_at 0x1e99, 6, cmp edx, dword [dword ecx + 0x1b8] ; VA=00652EB5
c3_at 0x1e9f, 2, je short 0x652ec2 ; VA=00652EBB
c3_at 0x1ea1, 5, call near 0x56a364 ; VA=00652EBD
c3_at 0x1ea6, 2, mov dl, strict byte 1 ; VA=00652EC2
c3_at 0x1ea8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00652EC4
c3_at 0x1eaa, 5, call near 0x4c9df0 ; VA=00652EC6
c3_at 0x1eaf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00652ECB
c3_at 0x1eb1, 5, call near 0x7cfda0 ; VA=00652ECD
c3_at 0x1eb6, 1, pop edi ; VA=00652ED2
c3_at 0x1eb7, 1, pop esi ; VA=00652ED3
c3_at 0x1eb8, 1, pop ebx ; VA=00652ED4
c3_at 0x1eb9, 1, pop ecx ; VA=00652ED5
c3_at 0x1eba, 1, pop ebp ; VA=00652ED6
c3_at 0x1ebb, 3, ret 8 ; VA=00652ED7
opaque 0x1ebe, 0x2522da, 0x2
c3_at 0x1ec0, 1, push ebp ; VA=00652EDC
c3_at 0x1ec1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652EDD
c3_at 0x1ec3, 1, push ecx ; VA=00652EDF
c3_at 0x1ec4, 1, push ebx ; VA=00652EE0
c3_at 0x1ec5, 1, push esi ; VA=00652EE1
c3_at 0x1ec6, 1, push edi ; VA=00652EE2
c3_at 0x1ec7, 5, call near 0x705944 ; VA=00652EE3
c3_at 0x1ecc, 5, call near 0x705d48 ; VA=00652EE8
c3_at 0x1ed1, 2, c3rr 0x84, al, al ; test al, al ; VA=00652EED
c3_at 0x1ed3, 6, je near 0x652fed ; VA=00652EEF
c3_at 0x1ed9, 5, call near 0x705944 ; VA=00652EF5
c3_at 0x1ede, 5, call near 0x705d38 ; VA=00652EFA
c3_at 0x1ee3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00652EFF
c3_at 0x1ee5, 5, call near 0x705944 ; VA=00652F01
c3_at 0x1eea, 3, mov edx, dword [byte ebp + 8] ; VA=00652F06
c3_at 0x1eed, 5, call near 0x706090 ; VA=00652F09
c3_at 0x1ef2, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00652F0E
c3_at 0x1ef4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00652F10
c3_at 0x1ef6, 6, je near 0x652fed ; VA=00652F12
c3_at 0x1efc, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00652F18
c3_at 0x1efe, 6, je near 0x652fed ; VA=00652F1A
c3_at 0x1f04, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00652F20
c3_at 0x1f06, 5, call near 0x7ced58 ; VA=00652F22
c3_at 0x1f0b, 6, mov edi, dword [dword ebx + 0x174] ; VA=00652F27
c3_at 0x1f11, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00652F2D
c3_at 0x1f13, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00652F2F
c3_at 0x1f15, 2, mov ecx, dword [eax] ; VA=00652F31
c3_at 0x1f17, 6, call dword [dword ecx + 0x84] ; VA=00652F33
c3_at 0x1f1d, 5, call near 0x705944 ; VA=00652F39
c3_at 0x1f22, 3, mov eax, dword [byte eax + 0x4c] ; VA=00652F3E
c3_at 0x1f25, 5, call near 0x7101ec ; VA=00652F41
c3_at 0x1f2a, 3, mov eax, dword [byte eax + 0x34] ; VA=00652F46
c3_at 0x1f2d, 6, mov eax, dword [dword eax + 0xb0] ; VA=00652F49
c3_at 0x1f33, 6, mov eax, dword [dword eax + 0x190] ; VA=00652F4F
c3_at 0x1f39, 3, mov dword [byte ebp - 4], eax ; VA=00652F55
c3_at 0x1f3c, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00652F58
c3_at 0x1f3e, 2, jle short 0x652f84 ; VA=00652F5A
c3_at 0x1f40, 3, mov eax, dword [byte ebp - 4] ; VA=00652F5C
c3_at 0x1f43, 3, cmp edi, dword [byte eax + 0xc] ; VA=00652F5F
c3_at 0x1f46, 2, jge short 0x652f84 ; VA=00652F62
c3_at 0x1f48, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00652F64
c3_at 0x1f4a, 3, mov eax, dword [byte ebp - 4] ; VA=00652F66
c3_at 0x1f4d, 5, call near 0x89df30 ; VA=00652F69
c3_at 0x1f52, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652F6E
c3_at 0x1f54, 2, jne short 0x652f84 ; VA=00652F70
c3_at 0x1f56, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=00652F72
c3_at 0x1f58, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00652F74
c3_at 0x1f5a, 3, mov eax, dword [byte ebp - 4] ; VA=00652F76
c3_at 0x1f5d, 5, call near 0x89e030 ; VA=00652F79
c3_at 0x1f62, 6, mov dword [dword ebx + 0x174], edi ; VA=00652F7E
c3_at 0x1f68, 7, mov byte [dword ebx + 0xa0], strict byte 0 ; VA=00652F84
c3_at 0x1f6f, 7, mov byte [dword ebx + 0x10c], strict byte 1 ; VA=00652F8B
c3_at 0x1f76, 6, mov eax, dword [dword ebx + 0xa8] ; VA=00652F92
c3_at 0x1f7c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00652F98
c3_at 0x1f7e, 2, je short 0x652fa3 ; VA=00652F9A
c3_at 0x1f80, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00652F9C
c3_at 0x1f82, 5, call near 0x78ed30 ; VA=00652F9E
c3_at 0x1f87, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00652FA3
c3_at 0x1f89, 6, mov dword [dword ebx + 0x98], eax ; VA=00652FA5
c3_at 0x1f8f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00652FAB
c3_at 0x1f91, 5, call near 0x7ced34 ; VA=00652FAD
c3_at 0x1f96, 6, mov edx, dword [dword esi + 0xa4] ; VA=00652FB2
c3_at 0x1f9c, 6, mov edx, dword [dword edx + 0xa0] ; VA=00652FB8
c3_at 0x1fa2, 6, mov edx, dword [dword edx + 0x1b8] ; VA=00652FBE
c3_at 0x1fa8, 6, mov eax, dword [dword ebx + 0xa4] ; VA=00652FC4
c3_at 0x1fae, 6, mov ecx, dword [dword eax + 0xa0] ; VA=00652FCA
c3_at 0x1fb4, 6, cmp edx, dword [dword ecx + 0x1b8] ; VA=00652FD0
c3_at 0x1fba, 2, je short 0x652fdd ; VA=00652FD6
c3_at 0x1fbc, 5, call near 0x56a364 ; VA=00652FD8
c3_at 0x1fc1, 2, mov dl, strict byte 1 ; VA=00652FDD
c3_at 0x1fc3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00652FDF
c3_at 0x1fc5, 5, call near 0x4c9df0 ; VA=00652FE1
c3_at 0x1fca, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00652FE6
c3_at 0x1fcc, 5, call near 0x7cfda0 ; VA=00652FE8
c3_at 0x1fd1, 1, pop edi ; VA=00652FED
c3_at 0x1fd2, 1, pop esi ; VA=00652FEE
c3_at 0x1fd3, 1, pop ebx ; VA=00652FEF
c3_at 0x1fd4, 1, pop ecx ; VA=00652FF0
c3_at 0x1fd5, 1, pop ebp ; VA=00652FF1
c3_at 0x1fd6, 3, ret 4 ; VA=00652FF2
opaque 0x1fd9, 0x2523f5, 0x3
c3_at 0x1fdc, 1, push ebp ; VA=00652FF8
c3_at 0x1fdd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00652FF9
c3_at 0x1fdf, 1, push ebx ; VA=00652FFB
c3_at 0x1fe0, 5, call near 0x705944 ; VA=00652FFC
c3_at 0x1fe5, 3, mov edx, dword [byte ebp + 8] ; VA=00653001
c3_at 0x1fe8, 5, call near 0x706090 ; VA=00653004
c3_at 0x1fed, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00653009
c3_at 0x1fef, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065300B
c3_at 0x1ff1, 2, je short 0x653020 ; VA=0065300D
c3_at 0x1ff3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065300F
c3_at 0x1ff5, 5, call near 0x7c32ec ; VA=00653011
c3_at 0x1ffa, 3, mov edx, dword [byte ebp + 0xc] ; VA=00653016
c3_at 0x1ffd, 5, call near 0x864524 ; VA=00653019
c3_at 0x2002, 2, jmp short 0x653022 ; VA=0065301E
c3_at 0x2004, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653020
c3_at 0x2006, 1, pop ebx ; VA=00653022
c3_at 0x2007, 1, pop ebp ; VA=00653023
c3_at 0x2008, 3, ret 8 ; VA=00653024
opaque 0x200b, 0x252427, 0x1
c3_at 0x200c, 1, push ebp ; VA=00653028
c3_at 0x200d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653029
c3_at 0x200f, 5, call near 0x705944 ; VA=0065302B
c3_at 0x2014, 5, call near 0x705d48 ; VA=00653030
c3_at 0x2019, 2, c3rr 0x84, al, al ; test al, al ; VA=00653035
c3_at 0x201b, 2, je short 0x653052 ; VA=00653037
c3_at 0x201d, 5, call near 0x705944 ; VA=00653039
c3_at 0x2022, 5, call near 0x705d38 ; VA=0065303E
c3_at 0x2027, 5, call near 0x7c32ec ; VA=00653043
c3_at 0x202c, 3, mov edx, dword [byte ebp + 8] ; VA=00653048
c3_at 0x202f, 5, call near 0x864524 ; VA=0065304B
c3_at 0x2034, 2, jmp short 0x653054 ; VA=00653050
c3_at 0x2036, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653052
c3_at 0x2038, 1, pop ebp ; VA=00653054
c3_at 0x2039, 3, ret 4 ; VA=00653055
c3_at 0x203c, 1, push ebp ; VA=00653058
c3_at 0x203d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653059
c3_at 0x203f, 5, call near 0x705944 ; VA=0065305B
c3_at 0x2044, 3, mov edx, dword [byte ebp + 8] ; VA=00653060
c3_at 0x2047, 5, call near 0x706090 ; VA=00653063
c3_at 0x204c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00653068
c3_at 0x204e, 2, je short 0x653074 ; VA=0065306A
c3_at 0x2050, 6, mov al, byte [dword eax + 0xa0] ; VA=0065306C
c3_at 0x2056, 2, jmp short 0x653076 ; VA=00653072
c3_at 0x2058, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653074
c3_at 0x205a, 1, pop ebp ; VA=00653076
c3_at 0x205b, 3, ret 4 ; VA=00653077
opaque 0x205e, 0x25247a, 0x2
c3_at 0x2060, 1, push ebx ; VA=0065307C
c3_at 0x2061, 1, push esi ; VA=0065307D
c3_at 0x2062, 5, call near 0x705944 ; VA=0065307E
c3_at 0x2067, 5, call near 0x705d48 ; VA=00653083
c3_at 0x206c, 2, c3rr 0x84, al, al ; test al, al ; VA=00653088
c3_at 0x206e, 2, je short 0x6530d4 ; VA=0065308A
c3_at 0x2070, 5, call near 0x705944 ; VA=0065308C
c3_at 0x2075, 5, call near 0x705d38 ; VA=00653091
c3_at 0x207a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00653096
c3_at 0x207c, 6, mov esi, dword [dword ebx + 0xc8] ; VA=00653098
c3_at 0x2082, 3, mov edx, dword [byte esi + 0x44] ; VA=0065309E
c3_at 0x2085, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006530A1
c3_at 0x2087, 5, call near 0x846754 ; VA=006530A3
c3_at 0x208c, 2, c3rr 0x84, al, al ; test al, al ; VA=006530A8
c3_at 0x208e, 2, je short 0x6530d4 ; VA=006530AA
c3_at 0x2090, 6, mov eax, dword [dword ebx + 0xc8] ; VA=006530AC
c3_at 0x2096, 3, mov eax, dword [byte eax + 0x44] ; VA=006530B2
c3_at 0x2099, 3, lea edx, [byte eax + 0xc] ; VA=006530B5
c3_at 0x209c, 3, mov eax, dword [byte ebx + 0x48] ; VA=006530B8
c3_at 0x209f, 5, call near 0x890cd0 ; VA=006530BB
c3_at 0x20a4, 6, mov eax, dword [dword ebx + 0xc8] ; VA=006530C0
c3_at 0x20aa, 3, mov eax, dword [byte eax + 0x44] ; VA=006530C6
c3_at 0x20ad, 3, lea edx, [byte eax + 0x1c] ; VA=006530C9
c3_at 0x20b0, 3, mov eax, dword [byte ebx + 0x4c] ; VA=006530CC
c3_at 0x20b3, 5, call near 0x890cd0 ; VA=006530CF
c3_at 0x20b8, 1, pop esi ; VA=006530D4
c3_at 0x20b9, 1, pop ebx ; VA=006530D5
c3_at 0x20ba, 1, ret ; VA=006530D6
opaque 0x20bb, 0x2524d7, 0x1
c3_at 0x20bc, 1, push ebp ; VA=006530D8
c3_at 0x20bd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006530D9
c3_at 0x20bf, 1, push ebx ; VA=006530DB
c3_at 0x20c0, 1, push esi ; VA=006530DC
c3_at 0x20c1, 5, call near 0x705944 ; VA=006530DD
c3_at 0x20c6, 3, mov edx, dword [byte ebp + 8] ; VA=006530E2
c3_at 0x20c9, 5, call near 0x706090 ; VA=006530E5
c3_at 0x20ce, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006530EA
c3_at 0x20d0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006530EC
c3_at 0x20d2, 2, je short 0x65312c ; VA=006530EE
c3_at 0x20d4, 6, mov esi, dword [dword ebx + 0xc8] ; VA=006530F0
c3_at 0x20da, 3, mov edx, dword [byte esi + 0x44] ; VA=006530F6
c3_at 0x20dd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006530F9
c3_at 0x20df, 5, call near 0x846754 ; VA=006530FB
c3_at 0x20e4, 2, c3rr 0x84, al, al ; test al, al ; VA=00653100
c3_at 0x20e6, 2, je short 0x65312c ; VA=00653102
c3_at 0x20e8, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00653104
c3_at 0x20ee, 3, mov eax, dword [byte eax + 0x44] ; VA=0065310A
c3_at 0x20f1, 3, lea edx, [byte eax + 0xc] ; VA=0065310D
c3_at 0x20f4, 3, mov eax, dword [byte ebx + 0x48] ; VA=00653110
c3_at 0x20f7, 5, call near 0x890cd0 ; VA=00653113
c3_at 0x20fc, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00653118
c3_at 0x2102, 3, mov eax, dword [byte eax + 0x44] ; VA=0065311E
c3_at 0x2105, 3, lea edx, [byte eax + 0x1c] ; VA=00653121
c3_at 0x2108, 3, mov eax, dword [byte ebx + 0x4c] ; VA=00653124
c3_at 0x210b, 5, call near 0x890cd0 ; VA=00653127
c3_at 0x2110, 1, pop esi ; VA=0065312C
c3_at 0x2111, 1, pop ebx ; VA=0065312D
c3_at 0x2112, 1, pop ebp ; VA=0065312E
c3_at 0x2113, 3, ret 4 ; VA=0065312F
opaque 0x2116, 0x252532, 0x2
c3_at 0x2118, 1, push ebp ; VA=00653134
c3_at 0x2119, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653135
c3_at 0x211b, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00653137
c3_at 0x211d, 1, push ecx ; VA=00653139
c3_at 0x211e, 1, push ecx ; VA=0065313A
c3_at 0x211f, 1, push ecx ; VA=0065313B
c3_at 0x2120, 1, push ecx ; VA=0065313C
c3_at 0x2121, 1, push ebx ; VA=0065313D
c3_at 0x2122, 1, push esi ; VA=0065313E
c3_at 0x2123, 1, push edi ; VA=0065313F
c3_at 0x2124, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653140
c3_at 0x2126, 1, push ebp ; VA=00653142
c3_at 0x2127, 5, push strict dword 0x6531d7 ; VA=00653143
c3_at 0x212c, 3, push dword fs:[eax] ; VA=00653148
c3_at 0x212f, 3, mov dword fs:[eax], esp ; VA=0065314B
c3_at 0x2132, 5, call near 0x705944 ; VA=0065314E
c3_at 0x2137, 3, mov edx, dword [byte ebp + 8] ; VA=00653153
c3_at 0x213a, 5, call near 0x706090 ; VA=00653156
c3_at 0x213f, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0065315B
c3_at 0x2141, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065315D
c3_at 0x2143, 3, mov dword [byte ebp - 4], eax ; VA=0065315F
c3_at 0x2146, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00653162
c3_at 0x2148, 2, je short 0x6531bc ; VA=00653164
c3_at 0x214a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00653166
c3_at 0x214c, 5, call near 0x7ccc18 ; VA=00653168
c3_at 0x2151, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065316D
c3_at 0x2153, 1, dec ebx ; VA=0065316F
c3_at 0x2154, 3, cmp ebx, strict byte 0 ; VA=00653170
c3_at 0x2157, 2, jl short 0x6531bc ; VA=00653173
c3_at 0x2159, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00653175
c3_at 0x215b, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00653177
c3_at 0x215d, 5, call near 0x7cce00 ; VA=00653179
c3_at 0x2162, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0065317E
c3_at 0x2164, 3, lea edx, [byte ebp - 0xc] ; VA=00653180
c3_at 0x2167, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653183
c3_at 0x2169, 5, call near 0x7c7db8 ; VA=00653185
c3_at 0x216e, 3, mov eax, dword [byte ebp - 0xc] ; VA=0065318A
c3_at 0x2171, 3, lea edx, [byte ebp - 8] ; VA=0065318D
c3_at 0x2174, 5, call near 0x40bd3c ; VA=00653190
c3_at 0x2179, 3, mov eax, dword [byte ebp - 8] ; VA=00653195
c3_at 0x217c, 1, push eax ; VA=00653198
c3_at 0x217d, 3, lea edx, [byte ebp - 0x10] ; VA=00653199
c3_at 0x2180, 3, mov eax, dword [byte ebp + 0xc] ; VA=0065319C
c3_at 0x2183, 5, call near 0x40bd3c ; VA=0065319F
c3_at 0x2188, 3, mov eax, dword [byte ebp - 0x10] ; VA=006531A4
c3_at 0x218b, 1, pop edx ; VA=006531A7
c3_at 0x218c, 5, call near 0x405a04 ; VA=006531A8
c3_at 0x2191, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006531AD
c3_at 0x2193, 2, jle short 0x6531b6 ; VA=006531AF
c3_at 0x2195, 3, mov dword [byte ebp - 4], esi ; VA=006531B1
c3_at 0x2198, 2, jmp short 0x6531bc ; VA=006531B4
c3_at 0x219a, 1, dec ebx ; VA=006531B6
c3_at 0x219b, 3, cmp ebx, strict byte -1 ; VA=006531B7
c3_at 0x219e, 2, jne short 0x653175 ; VA=006531BA
c3_at 0x21a0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006531BC
c3_at 0x21a2, 1, pop edx ; VA=006531BE
c3_at 0x21a3, 1, pop ecx ; VA=006531BF
c3_at 0x21a4, 1, pop ecx ; VA=006531C0
c3_at 0x21a5, 3, mov dword fs:[eax], edx ; VA=006531C1
c3_at 0x21a8, 5, push strict dword 0x6531de ; VA=006531C4
c3_at 0x21ad, 3, lea eax, [byte ebp - 0x10] ; VA=006531C9
c3_at 0x21b0, 5, mov edx, strict dword 3 ; VA=006531CC
c3_at 0x21b5, 5, call near 0x405424 ; VA=006531D1
c3_at 0x21ba, 1, ret ; VA=006531D6
opaque 0x21bb, 0x2525d7, 0x15
c3_at 0x21d0, 1, push ebp ; VA=006531EC
c3_at 0x21d1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006531ED
c3_at 0x21d3, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006531EF
c3_at 0x21d5, 1, push ecx ; VA=006531F1
c3_at 0x21d6, 1, push ecx ; VA=006531F2
c3_at 0x21d7, 1, push ecx ; VA=006531F3
c3_at 0x21d8, 1, push ecx ; VA=006531F4
c3_at 0x21d9, 1, push ebx ; VA=006531F5
c3_at 0x21da, 1, push esi ; VA=006531F6
c3_at 0x21db, 1, push edi ; VA=006531F7
c3_at 0x21dc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006531F8
c3_at 0x21de, 1, push ebp ; VA=006531FA
c3_at 0x21df, 5, push strict dword 0x653296 ; VA=006531FB
c3_at 0x21e4, 3, push dword fs:[eax] ; VA=00653200
c3_at 0x21e7, 3, mov dword fs:[eax], esp ; VA=00653203
c3_at 0x21ea, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653206
c3_at 0x21ec, 3, mov dword [byte ebp - 4], eax ; VA=00653208
c3_at 0x21ef, 5, call near 0x705944 ; VA=0065320B
c3_at 0x21f4, 5, call near 0x705d48 ; VA=00653210
c3_at 0x21f9, 2, c3rr 0x84, al, al ; test al, al ; VA=00653215
c3_at 0x21fb, 2, je short 0x65327b ; VA=00653217
c3_at 0x21fd, 5, call near 0x705944 ; VA=00653219
c3_at 0x2202, 5, call near 0x705d38 ; VA=0065321E
c3_at 0x2207, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00653223
c3_at 0x2209, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00653225
c3_at 0x220b, 5, call near 0x7ccc18 ; VA=00653227
c3_at 0x2210, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065322C
c3_at 0x2212, 1, dec ebx ; VA=0065322E
c3_at 0x2213, 3, cmp ebx, strict byte 0 ; VA=0065322F
c3_at 0x2216, 2, jl short 0x65327b ; VA=00653232
c3_at 0x2218, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00653234
c3_at 0x221a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00653236
c3_at 0x221c, 5, call near 0x7cce00 ; VA=00653238
c3_at 0x2221, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0065323D
c3_at 0x2223, 3, lea edx, [byte ebp - 0xc] ; VA=0065323F
c3_at 0x2226, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653242
c3_at 0x2228, 5, call near 0x7c7db8 ; VA=00653244
c3_at 0x222d, 3, mov eax, dword [byte ebp - 0xc] ; VA=00653249
c3_at 0x2230, 3, lea edx, [byte ebp - 8] ; VA=0065324C
c3_at 0x2233, 5, call near 0x40bd3c ; VA=0065324F
c3_at 0x2238, 3, mov eax, dword [byte ebp - 8] ; VA=00653254
c3_at 0x223b, 1, push eax ; VA=00653257
c3_at 0x223c, 3, lea edx, [byte ebp - 0x10] ; VA=00653258
c3_at 0x223f, 3, mov eax, dword [byte ebp + 8] ; VA=0065325B
c3_at 0x2242, 5, call near 0x40bd3c ; VA=0065325E
c3_at 0x2247, 3, mov eax, dword [byte ebp - 0x10] ; VA=00653263
c3_at 0x224a, 1, pop edx ; VA=00653266
c3_at 0x224b, 5, call near 0x405a04 ; VA=00653267
c3_at 0x2250, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065326C
c3_at 0x2252, 2, jle short 0x653275 ; VA=0065326E
c3_at 0x2254, 3, mov dword [byte ebp - 4], esi ; VA=00653270
c3_at 0x2257, 2, jmp short 0x65327b ; VA=00653273
c3_at 0x2259, 1, dec ebx ; VA=00653275
c3_at 0x225a, 3, cmp ebx, strict byte -1 ; VA=00653276
c3_at 0x225d, 2, jne short 0x653234 ; VA=00653279
c3_at 0x225f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065327B
c3_at 0x2261, 1, pop edx ; VA=0065327D
c3_at 0x2262, 1, pop ecx ; VA=0065327E
c3_at 0x2263, 1, pop ecx ; VA=0065327F
c3_at 0x2264, 3, mov dword fs:[eax], edx ; VA=00653280
c3_at 0x2267, 5, push strict dword 0x65329d ; VA=00653283
c3_at 0x226c, 3, lea eax, [byte ebp - 0x10] ; VA=00653288
c3_at 0x226f, 5, mov edx, strict dword 3 ; VA=0065328B
c3_at 0x2274, 5, call near 0x405424 ; VA=00653290
c3_at 0x2279, 1, ret ; VA=00653295
opaque 0x227a, 0x252696, 0x16
c3_at 0x2290, 1, push ebp ; VA=006532AC
c3_at 0x2291, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006532AD
c3_at 0x2293, 1, push ecx ; VA=006532AF
c3_at 0x2294, 1, push ebx ; VA=006532B0
c3_at 0x2295, 1, push esi ; VA=006532B1
c3_at 0x2296, 1, push edi ; VA=006532B2
c3_at 0x2297, 5, call near 0x705944 ; VA=006532B3
c3_at 0x229c, 3, mov edx, dword [byte ebp + 8] ; VA=006532B8
c3_at 0x229f, 5, call near 0x706090 ; VA=006532BB
c3_at 0x22a4, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006532C0
c3_at 0x22a6, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006532C2
c3_at 0x22a8, 2, je short 0x6532f9 ; VA=006532C4
c3_at 0x22aa, 3, mov bl, byte [byte ebp + 0xc] ; VA=006532C6
c3_at 0x22ad, 6, mov edi, dword [dword esi + 0xd4] ; VA=006532C9
c3_at 0x22b3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006532CF
c3_at 0x22b5, 2, cmp al, strict byte 7 ; VA=006532D1
c3_at 0x22b7, 2, ja short 0x6532dc ; VA=006532D3
c3_at 0x22b9, 3, and eax, strict byte 0x7f ; VA=006532D5
c3_at 0x22bc, 4, bt dword [byte edi + 4], eax ; VA=006532D8
c3_at 0x22c0, 2, jb short 0x6532f9 ; VA=006532DC
c3_at 0x22c2, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006532DE
c3_at 0x22c4, 3, lea eax, [byte ebp - 4] ; VA=006532E0
c3_at 0x22c7, 2, mov cl, strict byte 1 ; VA=006532E3
c3_at 0x22c9, 5, call near 0x403eec ; VA=006532E5
c3_at 0x22ce, 3, mov al, byte [byte ebp - 4] ; VA=006532EA
c3_at 0x22d1, 6, mov edx, dword [dword esi + 0xd4] ; VA=006532ED
c3_at 0x22d7, 3, or al, byte [byte edx + 4] ; VA=006532F3
c3_at 0x22da, 3, mov byte [byte edi + 4], al ; VA=006532F6
c3_at 0x22dd, 1, pop edi ; VA=006532F9
c3_at 0x22de, 1, pop esi ; VA=006532FA
c3_at 0x22df, 1, pop ebx ; VA=006532FB
c3_at 0x22e0, 1, pop ecx ; VA=006532FC
c3_at 0x22e1, 1, pop ebp ; VA=006532FD
c3_at 0x22e2, 3, ret 8 ; VA=006532FE
opaque 0x22e5, 0x252701, 0x3
c3_at 0x22e8, 1, push ebp ; VA=00653304
c3_at 0x22e9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653305
c3_at 0x22eb, 1, push ecx ; VA=00653307
c3_at 0x22ec, 1, push ebx ; VA=00653308
c3_at 0x22ed, 1, push esi ; VA=00653309
c3_at 0x22ee, 1, push edi ; VA=0065330A
c3_at 0x22ef, 5, call near 0x705944 ; VA=0065330B
c3_at 0x22f4, 3, mov edx, dword [byte ebp + 8] ; VA=00653310
c3_at 0x22f7, 5, call near 0x706090 ; VA=00653313
c3_at 0x22fc, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00653318
c3_at 0x22fe, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0065331A
c3_at 0x2300, 2, je short 0x653353 ; VA=0065331C
c3_at 0x2302, 3, mov bl, byte [byte ebp + 0xc] ; VA=0065331E
c3_at 0x2305, 6, mov edi, dword [dword esi + 0xd4] ; VA=00653321
c3_at 0x230b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653327
c3_at 0x230d, 2, cmp al, strict byte 7 ; VA=00653329
c3_at 0x230f, 2, ja short 0x653334 ; VA=0065332B
c3_at 0x2311, 3, and eax, strict byte 0x7f ; VA=0065332D
c3_at 0x2314, 4, bt dword [byte edi + 4], eax ; VA=00653330
c3_at 0x2318, 2, jae short 0x653353 ; VA=00653334
c3_at 0x231a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00653336
c3_at 0x231c, 3, lea eax, [byte ebp - 4] ; VA=00653338
c3_at 0x231f, 2, mov cl, strict byte 1 ; VA=0065333B
c3_at 0x2321, 5, call near 0x403eec ; VA=0065333D
c3_at 0x2326, 3, mov al, byte [byte ebp - 4] ; VA=00653342
c3_at 0x2329, 6, mov edx, dword [dword esi + 0xd4] ; VA=00653345
c3_at 0x232f, 2, not eax ; VA=0065334B
c3_at 0x2331, 3, and al, byte [byte edx + 4] ; VA=0065334D
c3_at 0x2334, 3, mov byte [byte edi + 4], al ; VA=00653350
c3_at 0x2337, 1, pop edi ; VA=00653353
c3_at 0x2338, 1, pop esi ; VA=00653354
c3_at 0x2339, 1, pop ebx ; VA=00653355
c3_at 0x233a, 1, pop ecx ; VA=00653356
c3_at 0x233b, 1, pop ebp ; VA=00653357
c3_at 0x233c, 3, ret 8 ; VA=00653358
opaque 0x233f, 0x25275b, 0x1
c3_at 0x2340, 1, push ebp ; VA=0065335C
c3_at 0x2341, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065335D
c3_at 0x2343, 1, push ebx ; VA=0065335F
c3_at 0x2344, 5, call near 0x705944 ; VA=00653360
c3_at 0x2349, 3, mov edx, dword [byte ebp + 8] ; VA=00653365
c3_at 0x234c, 5, call near 0x706090 ; VA=00653368
c3_at 0x2351, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065336D
c3_at 0x2353, 2, je short 0x653386 ; VA=0065336F
c3_at 0x2355, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00653371
c3_at 0x2358, 3, mov edx, dword [byte ebp + 0x10] ; VA=00653374
c3_at 0x235b, 5, call near 0x7c52e4 ; VA=00653377
c3_at 0x2360, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065337C
c3_at 0x2362, 2, je short 0x653384 ; VA=0065337E
c3_at 0x2364, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00653380
c3_at 0x2366, 2, jmp short 0x653386 ; VA=00653382
c3_at 0x2368, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00653384
c3_at 0x236a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653386
c3_at 0x236c, 1, pop ebx ; VA=00653388
c3_at 0x236d, 1, pop ebp ; VA=00653389
c3_at 0x236e, 3, ret 0xc ; VA=0065338A
opaque 0x2371, 0x25278d, 0x3
c3_at 0x2374, 1, push ebp ; VA=00653390
c3_at 0x2375, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653391
c3_at 0x2377, 3, add esp, strict byte -0xc ; VA=00653393
c3_at 0x237a, 1, push ebx ; VA=00653396
c3_at 0x237b, 1, push esi ; VA=00653397
c3_at 0x237c, 1, push edi ; VA=00653398
c3_at 0x237d, 5, call near 0x705944 ; VA=00653399
c3_at 0x2382, 3, mov edx, dword [byte ebp + 8] ; VA=0065339E
c3_at 0x2385, 5, call near 0x706090 ; VA=006533A1
c3_at 0x238a, 3, mov dword [byte ebp - 4], eax ; VA=006533A6
c3_at 0x238d, 5, call near 0x705944 ; VA=006533A9
c3_at 0x2392, 3, mov edx, dword [byte ebp + 0xc] ; VA=006533AE
c3_at 0x2395, 5, call near 0x706090 ; VA=006533B1
c3_at 0x239a, 3, mov dword [byte ebp - 8], eax ; VA=006533B6
c3_at 0x239d, 5, call near 0x705944 ; VA=006533B9
c3_at 0x23a2, 3, mov edx, dword [byte ebp + 0x10] ; VA=006533BE
c3_at 0x23a5, 5, call near 0x706090 ; VA=006533C1
c3_at 0x23aa, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006533C6
c3_at 0x23ac, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=006533C8
c3_at 0x23b0, 6, je near 0x653469 ; VA=006533CC
c3_at 0x23b6, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=006533D2
c3_at 0x23ba, 6, je near 0x653469 ; VA=006533D6
c3_at 0x23c0, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006533DC
c3_at 0x23c2, 6, je near 0x653469 ; VA=006533DE
c3_at 0x23c8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006533E4
c3_at 0x23ca, 3, mov dword [byte ebp - 0xc], eax ; VA=006533E6
c3_at 0x23cd, 3, mov eax, dword [byte ebp - 4] ; VA=006533E9
c3_at 0x23d0, 5, call near 0x4cc3e4 ; VA=006533EC
c3_at 0x23d5, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006533F1
c3_at 0x23d7, 3, mov ebx, dword [byte esi + 0xc] ; VA=006533F3
c3_at 0x23da, 1, dec ebx ; VA=006533F6
c3_at 0x23db, 3, cmp ebx, strict byte 0 ; VA=006533F7
c3_at 0x23de, 2, jl short 0x653436 ; VA=006533FA
c3_at 0x23e0, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006533FC
c3_at 0x23e2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006533FE
c3_at 0x23e4, 5, call near 0x4c49a8 ; VA=00653400
c3_at 0x23e9, 6, mov edx, dword [dword 0x6130a0] ; VA=00653405
c3_at 0x23ef, 5, call near 0x40470c ; VA=0065340B
c3_at 0x23f4, 2, c3rr 0x84, al, al ; test al, al ; VA=00653410
c3_at 0x23f6, 2, je short 0x653430 ; VA=00653412
c3_at 0x23f8, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00653414
c3_at 0x23fa, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653416
c3_at 0x23fc, 5, call near 0x4c49a8 ; VA=00653418
c3_at 0x2401, 3, cmp edi, dword [byte eax + 0x14] ; VA=0065341D
c3_at 0x2404, 2, jne short 0x653430 ; VA=00653420
c3_at 0x2406, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00653422
c3_at 0x2408, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653424
c3_at 0x240a, 5, call near 0x4c49a8 ; VA=00653426
c3_at 0x240f, 3, mov dword [byte ebp - 0xc], eax ; VA=0065342B
c3_at 0x2412, 2, jmp short 0x653436 ; VA=0065342E
c3_at 0x2414, 1, dec ebx ; VA=00653430
c3_at 0x2415, 3, cmp ebx, strict byte -1 ; VA=00653431
c3_at 0x2418, 2, jne short 0x6533fc ; VA=00653434
c3_at 0x241a, 4, cmp dword [byte ebp - 0xc], strict byte 0 ; VA=00653436
c3_at 0x241e, 2, jne short 0x65345b ; VA=0065343A
c3_at 0x2420, 3, mov eax, dword [byte ebp - 4] ; VA=0065343C
c3_at 0x2423, 5, call near 0x4cc3e4 ; VA=0065343F
c3_at 0x2428, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=00653444
c3_at 0x242a, 2, mov dl, strict byte 1 ; VA=00653446
c3_at 0x242c, 5, mov eax, dword [dword 0x6130a0] ; VA=00653448
c3_at 0x2431, 5, call near 0x6251f0 ; VA=0065344D
c3_at 0x2436, 3, mov dword [byte ebp - 0xc], eax ; VA=00653452
c3_at 0x2439, 3, mov eax, dword [byte ebp - 0xc] ; VA=00653455
c3_at 0x243c, 3, mov dword [byte eax + 0x14], edi ; VA=00653458
c3_at 0x243f, 3, mov edx, dword [byte ebp - 8] ; VA=0065345B
c3_at 0x2442, 3, mov eax, dword [byte ebp - 0xc] ; VA=0065345E
c3_at 0x2445, 5, call near 0x62504c ; VA=00653461
c3_at 0x244a, 3, mov ebx, dword [byte ebp - 0xc] ; VA=00653466
c3_at 0x244d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653469
c3_at 0x244f, 1, pop edi ; VA=0065346B
c3_at 0x2450, 1, pop esi ; VA=0065346C
c3_at 0x2451, 1, pop ebx ; VA=0065346D
c3_at 0x2452, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0065346E
c3_at 0x2454, 1, pop ebp ; VA=00653470
c3_at 0x2455, 3, ret 0xc ; VA=00653471
c3_at 0x2458, 1, push ebp ; VA=00653474
c3_at 0x2459, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653475
c3_at 0x245b, 1, push ebx ; VA=00653477
c3_at 0x245c, 5, call near 0x705944 ; VA=00653478
c3_at 0x2461, 3, mov edx, dword [byte ebp + 8] ; VA=0065347D
c3_at 0x2464, 5, call near 0x706090 ; VA=00653480
c3_at 0x2469, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00653485
c3_at 0x246b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00653487
c3_at 0x246d, 2, je short 0x6534bb ; VA=00653489
c3_at 0x246f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065348B
c3_at 0x2471, 5, call near 0x4cc40c ; VA=0065348D
c3_at 0x2476, 2, c3rr 0x84, al, al ; test al, al ; VA=00653492
c3_at 0x2478, 2, je short 0x6534aa ; VA=00653494
c3_at 0x247a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653496
c3_at 0x247c, 5, call near 0x4cc3e4 ; VA=00653498
c3_at 0x2481, 6, mov edx, dword [dword 0x6130a0] ; VA=0065349D
c3_at 0x2487, 5, call near 0x4c4ba0 ; VA=006534A3
c3_at 0x248c, 2, jmp short 0x6534ac ; VA=006534A8
c3_at 0x248e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006534AA
c3_at 0x2490, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006534AC
c3_at 0x2492, 2, je short 0x6534b7 ; VA=006534AE
c3_at 0x2494, 5, call near 0x6256ec ; VA=006534B0
c3_at 0x2499, 2, jmp short 0x6534bd ; VA=006534B5
c3_at 0x249b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006534B7
c3_at 0x249d, 2, jmp short 0x6534bd ; VA=006534B9
c3_at 0x249f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006534BB
c3_at 0x24a1, 1, pop ebx ; VA=006534BD
c3_at 0x24a2, 1, pop ebp ; VA=006534BE
c3_at 0x24a3, 3, ret 4 ; VA=006534BF
opaque 0x24a6, 0x2528c2, 0x2
c3_at 0x24a8, 1, push ebp ; VA=006534C4
c3_at 0x24a9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006534C5
c3_at 0x24ab, 1, push ebx ; VA=006534C7
c3_at 0x24ac, 1, push esi ; VA=006534C8
c3_at 0x24ad, 5, call near 0x705944 ; VA=006534C9
c3_at 0x24b2, 3, mov edx, dword [byte ebp + 8] ; VA=006534CE
c3_at 0x24b5, 5, call near 0x706090 ; VA=006534D1
c3_at 0x24ba, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006534D6
c3_at 0x24bc, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006534D8
c3_at 0x24be, 2, je short 0x653542 ; VA=006534DA
c3_at 0x24c0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006534DC
c3_at 0x24c2, 5, call near 0x4cc40c ; VA=006534DE
c3_at 0x24c7, 2, c3rr 0x84, al, al ; test al, al ; VA=006534E3
c3_at 0x24c9, 2, je short 0x653542 ; VA=006534E5
c3_at 0x24cb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006534E7
c3_at 0x24cd, 5, call near 0x4cc3e4 ; VA=006534E9
c3_at 0x24d2, 3, mov ebx, dword [byte eax + 0xc] ; VA=006534EE
c3_at 0x24d5, 1, dec ebx ; VA=006534F1
c3_at 0x24d6, 3, cmp ebx, strict byte 0 ; VA=006534F2
c3_at 0x24d9, 2, jl short 0x653542 ; VA=006534F5
c3_at 0x24db, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006534F7
c3_at 0x24dd, 5, call near 0x4cc3e4 ; VA=006534F9
c3_at 0x24e2, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006534FE
c3_at 0x24e4, 5, call near 0x4c49a8 ; VA=00653500
c3_at 0x24e9, 6, mov edx, dword [dword 0x6130a0] ; VA=00653505
c3_at 0x24ef, 5, call near 0x40470c ; VA=0065350B
c3_at 0x24f4, 2, c3rr 0x84, al, al ; test al, al ; VA=00653510
c3_at 0x24f6, 2, je short 0x65353c ; VA=00653512
c3_at 0x24f8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653514
c3_at 0x24fa, 5, call near 0x4cc3e4 ; VA=00653516
c3_at 0x24ff, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0065351B
c3_at 0x2501, 5, call near 0x4c49a8 ; VA=0065351D
c3_at 0x2506, 5, call near 0x625188 ; VA=00653522
c3_at 0x250b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653527
c3_at 0x250d, 5, call near 0x4cc3e4 ; VA=00653529
c3_at 0x2512, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0065352E
c3_at 0x2514, 5, call near 0x4c49a8 ; VA=00653530
c3_at 0x2519, 2, mov dl, strict byte 1 ; VA=00653535
c3_at 0x251b, 2, mov ecx, dword [eax] ; VA=00653537
c3_at 0x251d, 3, call dword [byte ecx - 4] ; VA=00653539
c3_at 0x2520, 1, dec ebx ; VA=0065353C
c3_at 0x2521, 3, cmp ebx, strict byte -1 ; VA=0065353D
c3_at 0x2524, 2, jne short 0x6534f7 ; VA=00653540
c3_at 0x2526, 1, pop esi ; VA=00653542
c3_at 0x2527, 1, pop ebx ; VA=00653543
c3_at 0x2528, 1, pop ebp ; VA=00653544
c3_at 0x2529, 3, ret 4 ; VA=00653545
c3_at 0x252c, 1, push ebp ; VA=00653548
c3_at 0x252d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653549
c3_at 0x252f, 3, add esp, strict byte -0xc ; VA=0065354B
c3_at 0x2532, 1, push ebx ; VA=0065354E
c3_at 0x2533, 1, push esi ; VA=0065354F
c3_at 0x2534, 1, push edi ; VA=00653550
c3_at 0x2535, 5, call near 0x705944 ; VA=00653551
c3_at 0x253a, 3, mov edx, dword [byte ebp + 8] ; VA=00653556
c3_at 0x253d, 5, call near 0x706090 ; VA=00653559
c3_at 0x2542, 3, mov dword [byte ebp - 4], eax ; VA=0065355E
c3_at 0x2545, 5, call near 0x705944 ; VA=00653561
c3_at 0x254a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00653566
c3_at 0x254d, 5, call near 0x706090 ; VA=00653569
c3_at 0x2552, 3, mov dword [byte ebp - 8], eax ; VA=0065356E
c3_at 0x2555, 5, call near 0x705944 ; VA=00653571
c3_at 0x255a, 3, mov edx, dword [byte ebp + 0x10] ; VA=00653576
c3_at 0x255d, 5, call near 0x706090 ; VA=00653579
c3_at 0x2562, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0065357E
c3_at 0x2564, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=00653580
c3_at 0x2568, 6, je near 0x653621 ; VA=00653584
c3_at 0x256e, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=0065358A
c3_at 0x2572, 6, je near 0x653621 ; VA=0065358E
c3_at 0x2578, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00653594
c3_at 0x257a, 6, je near 0x653621 ; VA=00653596
c3_at 0x2580, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065359C
c3_at 0x2582, 3, mov dword [byte ebp - 0xc], eax ; VA=0065359E
c3_at 0x2585, 3, mov eax, dword [byte ebp - 4] ; VA=006535A1
c3_at 0x2588, 5, call near 0x4cc3e4 ; VA=006535A4
c3_at 0x258d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006535A9
c3_at 0x258f, 3, mov ebx, dword [byte esi + 0xc] ; VA=006535AB
c3_at 0x2592, 1, dec ebx ; VA=006535AE
c3_at 0x2593, 3, cmp ebx, strict byte 0 ; VA=006535AF
c3_at 0x2596, 2, jl short 0x6535ee ; VA=006535B2
c3_at 0x2598, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006535B4
c3_at 0x259a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006535B6
c3_at 0x259c, 5, call near 0x4c49a8 ; VA=006535B8
c3_at 0x25a1, 6, mov edx, dword [dword 0x612d48] ; VA=006535BD
c3_at 0x25a7, 5, call near 0x40470c ; VA=006535C3
c3_at 0x25ac, 2, c3rr 0x84, al, al ; test al, al ; VA=006535C8
c3_at 0x25ae, 2, je short 0x6535e8 ; VA=006535CA
c3_at 0x25b0, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006535CC
c3_at 0x25b2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006535CE
c3_at 0x25b4, 5, call near 0x4c49a8 ; VA=006535D0
c3_at 0x25b9, 3, cmp edi, dword [byte eax + 0x14] ; VA=006535D5
c3_at 0x25bc, 2, jne short 0x6535e8 ; VA=006535D8
c3_at 0x25be, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006535DA
c3_at 0x25c0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006535DC
c3_at 0x25c2, 5, call near 0x4c49a8 ; VA=006535DE
c3_at 0x25c7, 3, mov dword [byte ebp - 0xc], eax ; VA=006535E3
c3_at 0x25ca, 2, jmp short 0x6535ee ; VA=006535E6
c3_at 0x25cc, 1, dec ebx ; VA=006535E8
c3_at 0x25cd, 3, cmp ebx, strict byte -1 ; VA=006535E9
c3_at 0x25d0, 2, jne short 0x6535b4 ; VA=006535EC
c3_at 0x25d2, 4, cmp dword [byte ebp - 0xc], strict byte 0 ; VA=006535EE
c3_at 0x25d6, 2, jne short 0x653613 ; VA=006535F2
c3_at 0x25d8, 3, mov eax, dword [byte ebp - 4] ; VA=006535F4
c3_at 0x25db, 5, call near 0x4cc3e4 ; VA=006535F7
c3_at 0x25e0, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=006535FC
c3_at 0x25e2, 2, mov dl, strict byte 1 ; VA=006535FE
c3_at 0x25e4, 5, mov eax, dword [dword 0x612d48] ; VA=00653600
c3_at 0x25e9, 5, call near 0x622338 ; VA=00653605
c3_at 0x25ee, 3, mov dword [byte ebp - 0xc], eax ; VA=0065360A
c3_at 0x25f1, 3, mov eax, dword [byte ebp - 0xc] ; VA=0065360D
c3_at 0x25f4, 3, mov dword [byte eax + 0x14], edi ; VA=00653610
c3_at 0x25f7, 3, mov edx, dword [byte ebp - 8] ; VA=00653613
c3_at 0x25fa, 3, mov eax, dword [byte ebp - 0xc] ; VA=00653616
c3_at 0x25fd, 5, call near 0x622194 ; VA=00653619
c3_at 0x2602, 3, mov ebx, dword [byte ebp - 0xc] ; VA=0065361E
c3_at 0x2605, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653621
c3_at 0x2607, 1, pop edi ; VA=00653623
c3_at 0x2608, 1, pop esi ; VA=00653624
c3_at 0x2609, 1, pop ebx ; VA=00653625
c3_at 0x260a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00653626
c3_at 0x260c, 1, pop ebp ; VA=00653628
c3_at 0x260d, 3, ret 0xc ; VA=00653629
c3_at 0x2610, 1, push ebp ; VA=0065362C
c3_at 0x2611, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065362D
c3_at 0x2613, 3, add esp, strict byte -0xc ; VA=0065362F
c3_at 0x2616, 1, push ebx ; VA=00653632
c3_at 0x2617, 5, call near 0x705944 ; VA=00653633
c3_at 0x261c, 3, mov edx, dword [byte ebp + 8] ; VA=00653638
c3_at 0x261f, 5, call near 0x706090 ; VA=0065363B
c3_at 0x2624, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00653640
c3_at 0x2626, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00653642
c3_at 0x2628, 6, je near 0x65372c ; VA=00653644
c3_at 0x262e, 3, mov eax, dword [byte ebx + 0x44] ; VA=0065364A
c3_at 0x2631, 3, mov edx, dword [byte ebp + 0xc] ; VA=0065364D
c3_at 0x2634, 3, mov dword [byte eax + 0x1c], edx ; VA=00653650
c3_at 0x2637, 3, mov edx, dword [byte ebp + 0x10] ; VA=00653653
c3_at 0x263a, 3, mov dword [byte eax + 0x20], edx ; VA=00653656
c3_at 0x263d, 3, mov edx, dword [byte ebp + 0x14] ; VA=00653659
c3_at 0x2640, 3, mov dword [byte eax + 0x24], edx ; VA=0065365C
c3_at 0x2643, 3, mov eax, dword [byte ebx + 0x48] ; VA=0065365F
c3_at 0x2646, 3, mov edx, dword [byte ebp + 0x18] ; VA=00653662
c3_at 0x2649, 3, mov dword [byte eax + 0x1c], edx ; VA=00653665
c3_at 0x264c, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00653668
c3_at 0x264f, 3, mov dword [byte eax + 0x20], edx ; VA=0065366B
c3_at 0x2652, 3, mov edx, dword [byte ebp + 0x20] ; VA=0065366E
c3_at 0x2655, 3, mov dword [byte eax + 0x24], edx ; VA=00653671
c3_at 0x2658, 3, mov eax, dword [byte ebx + 0x4c] ; VA=00653674
c3_at 0x265b, 3, mov edx, dword [byte ebp + 0x24] ; VA=00653677
c3_at 0x265e, 3, mov dword [byte eax + 0x1c], edx ; VA=0065367A
c3_at 0x2661, 3, mov edx, dword [byte ebp + 0x28] ; VA=0065367D
c3_at 0x2664, 3, mov dword [byte eax + 0x20], edx ; VA=00653680
c3_at 0x2667, 3, mov edx, dword [byte ebp + 0x2c] ; VA=00653683
c3_at 0x266a, 3, mov dword [byte eax + 0x24], edx ; VA=00653686
c3_at 0x266d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653689
c3_at 0x266f, 5, call near 0x7cfd08 ; VA=0065368B
c3_at 0x2674, 3, lea edx, [byte ebp - 0xc] ; VA=00653690
c3_at 0x2677, 3, mov eax, dword [byte ebx + 0x44] ; VA=00653693
c3_at 0x267a, 5, call near 0x890c98 ; VA=00653696
c3_at 0x267f, 3, lea eax, [byte ebp - 0xc] ; VA=0065369B
c3_at 0x2682, 6, mov edx, dword [dword 0x8fc308] ; VA=0065369E
c3_at 0x2688, 5, call near 0x4a3858 ; VA=006536A4
c3_at 0x268d, 2, c3rr 0x84, al, al ; test al, al ; VA=006536A9
c3_at 0x268f, 2, je short 0x653704 ; VA=006536AB
c3_at 0x2691, 3, lea edx, [byte ebp - 0xc] ; VA=006536AD
c3_at 0x2694, 3, mov eax, dword [byte ebx + 0x48] ; VA=006536B0
c3_at 0x2697, 5, call near 0x890c98 ; VA=006536B3
c3_at 0x269c, 3, lea eax, [byte ebp - 0xc] ; VA=006536B8
c3_at 0x269f, 6, mov edx, dword [dword 0x8fc358] ; VA=006536BB
c3_at 0x26a5, 5, call near 0x4a3858 ; VA=006536C1
c3_at 0x26aa, 2, c3rr 0x84, al, al ; test al, al ; VA=006536C6
c3_at 0x26ac, 2, je short 0x653704 ; VA=006536C8
c3_at 0x26ae, 3, lea edx, [byte ebp - 0xc] ; VA=006536CA
c3_at 0x26b1, 3, mov eax, dword [byte ebx + 0x4c] ; VA=006536CD
c3_at 0x26b4, 5, call near 0x890c98 ; VA=006536D0
c3_at 0x26b9, 3, lea eax, [byte ebp - 0xc] ; VA=006536D5
c3_at 0x26bc, 6, mov edx, dword [dword 0x8fc6bc] ; VA=006536D8
c3_at 0x26c2, 5, call near 0x4a3858 ; VA=006536DE
c3_at 0x26c7, 2, c3rr 0x84, al, al ; test al, al ; VA=006536E3
c3_at 0x26c9, 2, je short 0x653704 ; VA=006536E5
c3_at 0x26cb, 3, lea edx, [byte ebp - 0xc] ; VA=006536E7
c3_at 0x26ce, 3, mov eax, dword [byte ebx + 0x50] ; VA=006536EA
c3_at 0x26d1, 5, call near 0x890c98 ; VA=006536ED
c3_at 0x26d6, 3, lea eax, [byte ebp - 0xc] ; VA=006536F2
c3_at 0x26d9, 6, mov edx, dword [dword 0x8fba84] ; VA=006536F5
c3_at 0x26df, 5, call near 0x4a3858 ; VA=006536FB
c3_at 0x26e4, 2, c3rr 0x84, al, al ; test al, al ; VA=00653700
c3_at 0x26e6, 2, jne short 0x65370f ; VA=00653702
c3_at 0x26e8, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00653704
c3_at 0x26ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653706
c3_at 0x26ec, 5, call near 0x4c9df0 ; VA=00653708
c3_at 0x26f1, 2, jmp short 0x65371f ; VA=0065370D
c3_at 0x26f3, 2, mov dl, strict byte 1 ; VA=0065370F
c3_at 0x26f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653711
c3_at 0x26f7, 5, call near 0x4c9df0 ; VA=00653713
c3_at 0x26fc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653718
c3_at 0x26fe, 5, call near 0x7cfda0 ; VA=0065371A
c3_at 0x2703, 3, mov edx, dword [byte ebx + 0x4c] ; VA=0065371F
c3_at 0x2706, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653722
c3_at 0x2708, 2, mov ecx, dword [eax] ; VA=00653724
c3_at 0x270a, 6, call dword [dword ecx + 0xa4] ; VA=00653726
c3_at 0x2710, 1, pop ebx ; VA=0065372C
c3_at 0x2711, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0065372D
c3_at 0x2713, 1, pop ebp ; VA=0065372F
c3_at 0x2714, 3, ret 0x28 ; VA=00653730
opaque 0x2717, 0x252b33, 0x1
c3_at 0x2718, 1, push ebp ; VA=00653734
c3_at 0x2719, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653735
c3_at 0x271b, 5, call near 0x705944 ; VA=00653737
c3_at 0x2720, 3, mov edx, dword [byte ebp + 8] ; VA=0065373C
c3_at 0x2723, 5, call near 0x706090 ; VA=0065373F
c3_at 0x2728, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00653744
c3_at 0x272a, 2, je short 0x653750 ; VA=00653746
c3_at 0x272c, 3, mov dl, byte [byte ebp + 0xc] ; VA=00653748
c3_at 0x272f, 5, call near 0x4c9df0 ; VA=0065374B
c3_at 0x2734, 1, pop ebp ; VA=00653750
c3_at 0x2735, 3, ret 8 ; VA=00653751
c3_at 0x2738, 1, push ebp ; VA=00653754
c3_at 0x2739, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653755
c3_at 0x273b, 5, call near 0x705944 ; VA=00653757
c3_at 0x2740, 3, mov edx, dword [byte ebp + 8] ; VA=0065375C
c3_at 0x2743, 5, call near 0x706090 ; VA=0065375F
c3_at 0x2748, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00653764
c3_at 0x274a, 2, je short 0x65376f ; VA=00653766
c3_at 0x274c, 5, call near 0x4c9de8 ; VA=00653768
c3_at 0x2751, 2, jmp short 0x653771 ; VA=0065376D
c3_at 0x2753, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065376F
c3_at 0x2755, 1, pop ebp ; VA=00653771
c3_at 0x2756, 3, ret 4 ; VA=00653772
opaque 0x2759, 0x252b75, 0x3
c3_at 0x275c, 1, push ebp ; VA=00653778
c3_at 0x275d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653779
c3_at 0x275f, 5, call near 0x705944 ; VA=0065377B
c3_at 0x2764, 3, mov edx, dword [byte ebp + 8] ; VA=00653780
c3_at 0x2767, 5, call near 0x706090 ; VA=00653783
c3_at 0x276c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00653788
c3_at 0x276e, 2, je short 0x653794 ; VA=0065378A
c3_at 0x2770, 3, mov dl, byte [byte ebp + 0xc] ; VA=0065378C
c3_at 0x2773, 5, call near 0x4c9e38 ; VA=0065378F
c3_at 0x2778, 1, pop ebp ; VA=00653794
c3_at 0x2779, 3, ret 8 ; VA=00653795
c3_at 0x277c, 1, push ebp ; VA=00653798
c3_at 0x277d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653799
c3_at 0x277f, 5, call near 0x705944 ; VA=0065379B
c3_at 0x2784, 3, mov edx, dword [byte ebp + 8] ; VA=006537A0
c3_at 0x2787, 5, call near 0x706090 ; VA=006537A3
c3_at 0x278c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006537A8
c3_at 0x278e, 2, je short 0x6537b3 ; VA=006537AA
c3_at 0x2790, 5, call near 0x4c9e30 ; VA=006537AC
c3_at 0x2795, 2, jmp short 0x6537b5 ; VA=006537B1
c3_at 0x2797, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006537B3
c3_at 0x2799, 1, pop ebp ; VA=006537B5
c3_at 0x279a, 3, ret 4 ; VA=006537B6
opaque 0x279d, 0x252bb9, 0x3
c3_at 0x27a0, 1, push ebp ; VA=006537BC
c3_at 0x27a1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006537BD
c3_at 0x27a3, 1, push ebx ; VA=006537BF
c3_at 0x27a4, 5, call near 0x705944 ; VA=006537C0
c3_at 0x27a9, 3, mov edx, dword [byte ebp + 8] ; VA=006537C5
c3_at 0x27ac, 5, call near 0x706090 ; VA=006537C8
c3_at 0x27b1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006537CD
c3_at 0x27b3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006537CF
c3_at 0x27b5, 2, je short 0x653803 ; VA=006537D1
c3_at 0x27b7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006537D3
c3_at 0x27b9, 5, call near 0x4cc40c ; VA=006537D5
c3_at 0x27be, 2, c3rr 0x84, al, al ; test al, al ; VA=006537DA
c3_at 0x27c0, 2, je short 0x6537f2 ; VA=006537DC
c3_at 0x27c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006537DE
c3_at 0x27c4, 5, call near 0x4cc3e4 ; VA=006537E0
c3_at 0x27c9, 6, mov edx, dword [dword 0x612d48] ; VA=006537E5
c3_at 0x27cf, 5, call near 0x4c4ba0 ; VA=006537EB
c3_at 0x27d4, 2, jmp short 0x6537f4 ; VA=006537F0
c3_at 0x27d6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006537F2
c3_at 0x27d8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006537F4
c3_at 0x27da, 2, je short 0x6537ff ; VA=006537F6
c3_at 0x27dc, 5, call near 0x622824 ; VA=006537F8
c3_at 0x27e1, 2, jmp short 0x653805 ; VA=006537FD
c3_at 0x27e3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006537FF
c3_at 0x27e5, 2, jmp short 0x653805 ; VA=00653801
c3_at 0x27e7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653803
c3_at 0x27e9, 1, pop ebx ; VA=00653805
c3_at 0x27ea, 1, pop ebp ; VA=00653806
c3_at 0x27eb, 3, ret 4 ; VA=00653807
opaque 0x27ee, 0x252c0a, 0x2
c3_at 0x27f0, 1, push ebp ; VA=0065380C
c3_at 0x27f1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065380D
c3_at 0x27f3, 1, push ebx ; VA=0065380F
c3_at 0x27f4, 1, push esi ; VA=00653810
c3_at 0x27f5, 5, call near 0x705944 ; VA=00653811
c3_at 0x27fa, 3, mov edx, dword [byte ebp + 8] ; VA=00653816
c3_at 0x27fd, 5, call near 0x706090 ; VA=00653819
c3_at 0x2802, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0065381E
c3_at 0x2804, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00653820
c3_at 0x2806, 2, je short 0x653891 ; VA=00653822
c3_at 0x2808, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653824
c3_at 0x280a, 5, call near 0x4cc40c ; VA=00653826
c3_at 0x280f, 2, c3rr 0x84, al, al ; test al, al ; VA=0065382B
c3_at 0x2811, 2, je short 0x653891 ; VA=0065382D
c3_at 0x2813, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065382F
c3_at 0x2815, 5, call near 0x4cc3e4 ; VA=00653831
c3_at 0x281a, 3, mov ebx, dword [byte eax + 0xc] ; VA=00653836
c3_at 0x281d, 1, dec ebx ; VA=00653839
c3_at 0x281e, 3, cmp ebx, strict byte 0 ; VA=0065383A
c3_at 0x2821, 2, jl short 0x65388a ; VA=0065383D
c3_at 0x2823, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065383F
c3_at 0x2825, 5, call near 0x4cc3e4 ; VA=00653841
c3_at 0x282a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00653846
c3_at 0x282c, 5, call near 0x4c49a8 ; VA=00653848
c3_at 0x2831, 6, mov edx, dword [dword 0x612d48] ; VA=0065384D
c3_at 0x2837, 5, call near 0x40470c ; VA=00653853
c3_at 0x283c, 2, c3rr 0x84, al, al ; test al, al ; VA=00653858
c3_at 0x283e, 2, je short 0x653884 ; VA=0065385A
c3_at 0x2840, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065385C
c3_at 0x2842, 5, call near 0x4cc3e4 ; VA=0065385E
c3_at 0x2847, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00653863
c3_at 0x2849, 5, call near 0x4c49a8 ; VA=00653865
c3_at 0x284e, 5, call near 0x6222d0 ; VA=0065386A
c3_at 0x2853, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065386F
c3_at 0x2855, 5, call near 0x4cc3e4 ; VA=00653871
c3_at 0x285a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00653876
c3_at 0x285c, 5, call near 0x4c49a8 ; VA=00653878
c3_at 0x2861, 2, mov dl, strict byte 1 ; VA=0065387D
c3_at 0x2863, 2, mov ecx, dword [eax] ; VA=0065387F
c3_at 0x2865, 3, call dword [byte ecx - 4] ; VA=00653881
c3_at 0x2868, 1, dec ebx ; VA=00653884
c3_at 0x2869, 3, cmp ebx, strict byte -1 ; VA=00653885
c3_at 0x286c, 2, jne short 0x65383f ; VA=00653888
c3_at 0x286e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065388A
c3_at 0x2870, 5, call near 0x7cfda0 ; VA=0065388C
c3_at 0x2875, 1, pop esi ; VA=00653891
c3_at 0x2876, 1, pop ebx ; VA=00653892
c3_at 0x2877, 1, pop ebp ; VA=00653893
c3_at 0x2878, 3, ret 4 ; VA=00653894
opaque 0x287b, 0x252c97, 0x1
c3_at 0x287c, 1, push ebp ; VA=00653898
c3_at 0x287d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653899
c3_at 0x287f, 5, call near 0x705944 ; VA=0065389B
c3_at 0x2884, 3, mov edx, dword [byte ebp + 8] ; VA=006538A0
c3_at 0x2887, 5, call near 0x706090 ; VA=006538A3
c3_at 0x288c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006538A8
c3_at 0x288e, 2, je short 0x6538b3 ; VA=006538AA
c3_at 0x2890, 2, mov dl, strict byte 1 ; VA=006538AC
c3_at 0x2892, 2, mov ecx, dword [eax] ; VA=006538AE
c3_at 0x2894, 3, call dword [byte ecx - 4] ; VA=006538B0
c3_at 0x2897, 1, pop ebp ; VA=006538B3
c3_at 0x2898, 3, ret 4 ; VA=006538B4
opaque 0x289b, 0x252cb7, 0x1
c3_at 0x289c, 1, push ebp ; VA=006538B8
c3_at 0x289d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006538B9
c3_at 0x289f, 1, push ebx ; VA=006538BB
c3_at 0x28a0, 5, call near 0x705944 ; VA=006538BC
c3_at 0x28a5, 3, mov edx, dword [byte ebp + 8] ; VA=006538C1
c3_at 0x28a8, 5, call near 0x706090 ; VA=006538C4
c3_at 0x28ad, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006538C9
c3_at 0x28af, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006538CB
c3_at 0x28b1, 2, je short 0x6538e1 ; VA=006538CD
c3_at 0x28b3, 5, call near 0x705944 ; VA=006538CF
c3_at 0x28b8, 3, mov eax, dword [byte eax + 0x4c] ; VA=006538D4
c3_at 0x28bb, 3, mov eax, dword [byte eax + 0x6c] ; VA=006538D7
c3_at 0x28be, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006538DA
c3_at 0x28c0, 5, call near 0x731e5c ; VA=006538DC
c3_at 0x28c5, 1, pop ebx ; VA=006538E1
c3_at 0x28c6, 1, pop ebp ; VA=006538E2
c3_at 0x28c7, 3, ret 4 ; VA=006538E3
opaque 0x28ca, 0x252ce6, 0x2
c3_at 0x28cc, 1, push ebp ; VA=006538E8
c3_at 0x28cd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006538E9
c3_at 0x28cf, 1, push ebx ; VA=006538EB
c3_at 0x28d0, 1, push esi ; VA=006538EC
c3_at 0x28d1, 1, push edi ; VA=006538ED
c3_at 0x28d2, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006538EE
c3_at 0x28d4, 5, call near 0x705944 ; VA=006538F0
c3_at 0x28d9, 3, mov edx, dword [byte ebp + 8] ; VA=006538F5
c3_at 0x28dc, 5, call near 0x706090 ; VA=006538F8
c3_at 0x28e1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006538FD
c3_at 0x28e3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006538FF
c3_at 0x28e5, 6, je near 0x653987 ; VA=00653901
c3_at 0x28eb, 6, mov edi, dword [dword ebx + 0xc8] ; VA=00653907
c3_at 0x28f1, 3, mov edx, dword [byte edi + 0x24] ; VA=0065390D
c3_at 0x28f4, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00653910
c3_at 0x28f6, 5, call near 0x846754 ; VA=00653912
c3_at 0x28fb, 2, c3rr 0x84, al, al ; test al, al ; VA=00653917
c3_at 0x28fd, 2, je short 0x653987 ; VA=00653919
c3_at 0x28ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065391B
c3_at 0x2901, 5, call near 0x7c7cd4 ; VA=0065391D
c3_at 0x2906, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00653922
c3_at 0x2908, 2, jl short 0x653987 ; VA=00653924
c3_at 0x290a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653926
c3_at 0x290c, 5, call near 0x7c749c ; VA=00653928
c3_at 0x2911, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0065392D
c3_at 0x2913, 6, mov eax, dword [dword ebx + 0xc8] ; VA=0065392F
c3_at 0x2919, 3, mov eax, dword [byte eax + 0x24] ; VA=00653935
c3_at 0x291c, 5, call near 0x83f060 ; VA=00653938
c3_at 0x2921, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065393D
c3_at 0x2923, 2, je short 0x653987 ; VA=0065393F
c3_at 0x2925, 4, cmp byte [byte eax + 0x18], strict byte 0 ; VA=00653941
c3_at 0x2929, 2, je short 0x653987 ; VA=00653945
c3_at 0x292b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00653947
c3_at 0x292e, 3, sub edx, strict byte 1 ; VA=0065394A
c3_at 0x2931, 2, jb short 0x653959 ; VA=0065394D
c3_at 0x2933, 2, je short 0x653965 ; VA=0065394F
c3_at 0x2935, 1, dec edx ; VA=00653951
c3_at 0x2936, 2, je short 0x653971 ; VA=00653952
c3_at 0x2938, 1, dec edx ; VA=00653954
c3_at 0x2939, 2, je short 0x65397d ; VA=00653955
c3_at 0x293b, 2, jmp short 0x653987 ; VA=00653957
c3_at 0x293d, 3, mov eax, dword [byte eax + 0x1c] ; VA=00653959
c3_at 0x2940, 2, mov edx, dword [eax] ; VA=0065395C
c3_at 0x2942, 3, call dword [byte edx + 0x14] ; VA=0065395E
c3_at 0x2945, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00653961
c3_at 0x2947, 2, jmp short 0x653987 ; VA=00653963
c3_at 0x2949, 3, mov eax, dword [byte eax + 0x20] ; VA=00653965
c3_at 0x294c, 2, mov edx, dword [eax] ; VA=00653968
c3_at 0x294e, 3, call dword [byte edx + 0x14] ; VA=0065396A
c3_at 0x2951, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0065396D
c3_at 0x2953, 2, jmp short 0x653987 ; VA=0065396F
c3_at 0x2955, 3, mov eax, dword [byte eax + 0x24] ; VA=00653971
c3_at 0x2958, 2, mov edx, dword [eax] ; VA=00653974
c3_at 0x295a, 3, call dword [byte edx + 0x14] ; VA=00653976
c3_at 0x295d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00653979
c3_at 0x295f, 2, jmp short 0x653987 ; VA=0065397B
c3_at 0x2961, 3, mov eax, dword [byte eax + 0x28] ; VA=0065397D
c3_at 0x2964, 2, mov edx, dword [eax] ; VA=00653980
c3_at 0x2966, 3, call dword [byte edx + 0x14] ; VA=00653982
c3_at 0x2969, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00653985
c3_at 0x296b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653987
c3_at 0x296d, 1, pop edi ; VA=00653989
c3_at 0x296e, 1, pop esi ; VA=0065398A
c3_at 0x296f, 1, pop ebx ; VA=0065398B
c3_at 0x2970, 1, pop ebp ; VA=0065398C
c3_at 0x2971, 3, ret 8 ; VA=0065398D
c3_at 0x2974, 1, push ebp ; VA=00653990
c3_at 0x2975, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653991
c3_at 0x2977, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00653993
c3_at 0x2979, 1, push ecx ; VA=00653995
c3_at 0x297a, 1, push ecx ; VA=00653996
c3_at 0x297b, 1, push ecx ; VA=00653997
c3_at 0x297c, 1, push ecx ; VA=00653998
c3_at 0x297d, 1, push ebx ; VA=00653999
c3_at 0x297e, 1, push esi ; VA=0065399A
c3_at 0x297f, 1, push edi ; VA=0065399B
c3_at 0x2980, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065399C
c3_at 0x2982, 1, push ebp ; VA=0065399E
c3_at 0x2983, 5, push strict dword 0x653aa8 ; VA=0065399F
c3_at 0x2988, 3, push dword fs:[eax] ; VA=006539A4
c3_at 0x298b, 3, mov dword fs:[eax], esp ; VA=006539A7
c3_at 0x298e, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006539AA
c3_at 0x2990, 5, call near 0x705944 ; VA=006539AC
c3_at 0x2995, 3, mov edx, dword [byte ebp + 8] ; VA=006539B1
c3_at 0x2998, 5, call near 0x706090 ; VA=006539B4
c3_at 0x299d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006539B9
c3_at 0x299f, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006539BB
c3_at 0x29a1, 6, je near 0x653a8d ; VA=006539BD
c3_at 0x29a7, 6, mov edi, dword [dword esi + 0xc8] ; VA=006539C3
c3_at 0x29ad, 3, mov edx, dword [byte edi + 0x24] ; VA=006539C9
c3_at 0x29b0, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006539CC
c3_at 0x29b2, 5, call near 0x846754 ; VA=006539CE
c3_at 0x29b7, 2, c3rr 0x84, al, al ; test al, al ; VA=006539D3
c3_at 0x29b9, 6, je near 0x653a8d ; VA=006539D5
c3_at 0x29bf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006539DB
c3_at 0x29c1, 5, call near 0x7c7cd4 ; VA=006539DD
c3_at 0x29c6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006539E2
c3_at 0x29c8, 6, jl near 0x653a8d ; VA=006539E4
c3_at 0x29ce, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006539EA
c3_at 0x29d0, 5, call near 0x7c749c ; VA=006539EC
c3_at 0x29d5, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006539F1
c3_at 0x29d7, 6, mov eax, dword [dword esi + 0xc8] ; VA=006539F3
c3_at 0x29dd, 3, mov eax, dword [byte eax + 0x24] ; VA=006539F9
c3_at 0x29e0, 5, call near 0x83f060 ; VA=006539FC
c3_at 0x29e5, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00653A01
c3_at 0x29e7, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00653A03
c3_at 0x29e9, 6, je near 0x653a8d ; VA=00653A05
c3_at 0x29ef, 4, cmp byte [byte edi + 0x18], strict byte 0 ; VA=00653A0B
c3_at 0x29f3, 2, je short 0x653a8d ; VA=00653A0F
c3_at 0x29f5, 3, mov eax, dword [byte ebp + 0xc] ; VA=00653A11
c3_at 0x29f8, 3, sub eax, strict byte 1 ; VA=00653A14
c3_at 0x29fb, 2, jb short 0x653a23 ; VA=00653A17
c3_at 0x29fd, 2, je short 0x653a3e ; VA=00653A19
c3_at 0x29ff, 1, dec eax ; VA=00653A1B
c3_at 0x2a00, 2, je short 0x653a59 ; VA=00653A1C
c3_at 0x2a02, 1, dec eax ; VA=00653A1E
c3_at 0x2a03, 2, je short 0x653a74 ; VA=00653A1F
c3_at 0x2a05, 2, jmp short 0x653a8d ; VA=00653A21
c3_at 0x2a07, 3, lea edx, [byte ebp - 4] ; VA=00653A23
c3_at 0x2a0a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653A26
c3_at 0x2a0c, 5, call near 0x7c7ca4 ; VA=00653A28
c3_at 0x2a11, 3, mov edx, dword [byte ebp - 4] ; VA=00653A2D
c3_at 0x2a14, 3, mov eax, dword [byte edi + 0x1c] ; VA=00653A30
c3_at 0x2a17, 2, mov ecx, dword [eax] ; VA=00653A33
c3_at 0x2a19, 3, call dword [byte ecx + 0x54] ; VA=00653A35
c3_at 0x2a1c, 1, inc eax ; VA=00653A38
c3_at 0x2a1d, 3, setg bl ; VA=00653A39
c3_at 0x2a20, 2, jmp short 0x653a8d ; VA=00653A3C
c3_at 0x2a22, 3, lea edx, [byte ebp - 8] ; VA=00653A3E
c3_at 0x2a25, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653A41
c3_at 0x2a27, 5, call near 0x7c7ca4 ; VA=00653A43
c3_at 0x2a2c, 3, mov edx, dword [byte ebp - 8] ; VA=00653A48
c3_at 0x2a2f, 3, mov eax, dword [byte edi + 0x20] ; VA=00653A4B
c3_at 0x2a32, 2, mov ecx, dword [eax] ; VA=00653A4E
c3_at 0x2a34, 3, call dword [byte ecx + 0x54] ; VA=00653A50
c3_at 0x2a37, 1, inc eax ; VA=00653A53
c3_at 0x2a38, 3, setg bl ; VA=00653A54
c3_at 0x2a3b, 2, jmp short 0x653a8d ; VA=00653A57
c3_at 0x2a3d, 3, lea edx, [byte ebp - 0xc] ; VA=00653A59
c3_at 0x2a40, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653A5C
c3_at 0x2a42, 5, call near 0x7c7ca4 ; VA=00653A5E
c3_at 0x2a47, 3, mov edx, dword [byte ebp - 0xc] ; VA=00653A63
c3_at 0x2a4a, 3, mov eax, dword [byte edi + 0x24] ; VA=00653A66
c3_at 0x2a4d, 2, mov ecx, dword [eax] ; VA=00653A69
c3_at 0x2a4f, 3, call dword [byte ecx + 0x54] ; VA=00653A6B
c3_at 0x2a52, 1, inc eax ; VA=00653A6E
c3_at 0x2a53, 3, setg bl ; VA=00653A6F
c3_at 0x2a56, 2, jmp short 0x653a8d ; VA=00653A72
c3_at 0x2a58, 3, lea edx, [byte ebp - 0x10] ; VA=00653A74
c3_at 0x2a5b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653A77
c3_at 0x2a5d, 5, call near 0x7c7ca4 ; VA=00653A79
c3_at 0x2a62, 3, mov edx, dword [byte ebp - 0x10] ; VA=00653A7E
c3_at 0x2a65, 3, mov eax, dword [byte edi + 0x28] ; VA=00653A81
c3_at 0x2a68, 2, mov ecx, dword [eax] ; VA=00653A84
c3_at 0x2a6a, 3, call dword [byte ecx + 0x54] ; VA=00653A86
c3_at 0x2a6d, 1, inc eax ; VA=00653A89
c3_at 0x2a6e, 3, setg bl ; VA=00653A8A
c3_at 0x2a71, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653A8D
c3_at 0x2a73, 1, pop edx ; VA=00653A8F
c3_at 0x2a74, 1, pop ecx ; VA=00653A90
c3_at 0x2a75, 1, pop ecx ; VA=00653A91
c3_at 0x2a76, 3, mov dword fs:[eax], edx ; VA=00653A92
c3_at 0x2a79, 5, push strict dword 0x653aaf ; VA=00653A95
c3_at 0x2a7e, 3, lea eax, [byte ebp - 0x10] ; VA=00653A9A
c3_at 0x2a81, 5, mov edx, strict dword 4 ; VA=00653A9D
c3_at 0x2a86, 5, call near 0x405424 ; VA=00653AA2
c3_at 0x2a8b, 1, ret ; VA=00653AA7
opaque 0x2a8c, 0x252ea8, 0x14
c3_at 0x2aa0, 1, push ebp ; VA=00653ABC
c3_at 0x2aa1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653ABD
c3_at 0x2aa3, 5, mov ecx, strict dword 4 ; VA=00653ABF
c3_at 0x2aa8, 2, push strict byte 0 ; VA=00653AC4
c3_at 0x2aaa, 2, push strict byte 0 ; VA=00653AC6
c3_at 0x2aac, 1, dec ecx ; VA=00653AC8
c3_at 0x2aad, 2, jne short 0x653ac4 ; VA=00653AC9
c3_at 0x2aaf, 1, push ecx ; VA=00653ACB
c3_at 0x2ab0, 1, push ebx ; VA=00653ACC
c3_at 0x2ab1, 1, push esi ; VA=00653ACD
c3_at 0x2ab2, 1, push edi ; VA=00653ACE
c3_at 0x2ab3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653ACF
c3_at 0x2ab5, 1, push ebp ; VA=00653AD1
c3_at 0x2ab6, 5, push strict dword 0x653c49 ; VA=00653AD2
c3_at 0x2abb, 3, push dword fs:[eax] ; VA=00653AD7
c3_at 0x2abe, 3, mov dword fs:[eax], esp ; VA=00653ADA
c3_at 0x2ac1, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=00653ADD
c3_at 0x2ac5, 5, call near 0x705944 ; VA=00653AE1
c3_at 0x2aca, 3, mov edx, dword [byte ebp + 8] ; VA=00653AE6
c3_at 0x2acd, 5, call near 0x706090 ; VA=00653AE9
c3_at 0x2ad2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00653AEE
c3_at 0x2ad4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00653AF0
c3_at 0x2ad6, 6, je near 0x653c2e ; VA=00653AF2
c3_at 0x2adc, 6, mov esi, dword [dword ebx + 0xc8] ; VA=00653AF8
c3_at 0x2ae2, 3, mov edx, dword [byte esi + 0x24] ; VA=00653AFE
c3_at 0x2ae5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653B01
c3_at 0x2ae7, 5, call near 0x846754 ; VA=00653B03
c3_at 0x2aec, 2, c3rr 0x84, al, al ; test al, al ; VA=00653B08
c3_at 0x2aee, 6, je near 0x653c2e ; VA=00653B0A
c3_at 0x2af4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653B10
c3_at 0x2af6, 5, call near 0x7c7cd4 ; VA=00653B12
c3_at 0x2afb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00653B17
c3_at 0x2afd, 6, jl near 0x653c2e ; VA=00653B19
c3_at 0x2b03, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653B1F
c3_at 0x2b05, 5, call near 0x7c749c ; VA=00653B21
c3_at 0x2b0a, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00653B26
c3_at 0x2b0c, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00653B28
c3_at 0x2b12, 3, mov eax, dword [byte eax + 0x24] ; VA=00653B2E
c3_at 0x2b15, 5, call near 0x83f060 ; VA=00653B31
c3_at 0x2b1a, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00653B36
c3_at 0x2b1c, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00653B38
c3_at 0x2b1e, 6, je near 0x653c2e ; VA=00653B3A
c3_at 0x2b24, 4, cmp byte [byte esi + 0x18], strict byte 0 ; VA=00653B40
c3_at 0x2b28, 6, je near 0x653c2e ; VA=00653B44
c3_at 0x2b2e, 3, mov eax, dword [byte esi + 0x1c] ; VA=00653B4A
c3_at 0x2b31, 2, mov edx, dword [eax] ; VA=00653B4D
c3_at 0x2b33, 3, call dword [byte edx + 0x14] ; VA=00653B4F
c3_at 0x2b36, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00653B52
c3_at 0x2b38, 6, jle near 0x653c2e ; VA=00653B54
c3_at 0x2b3e, 3, mov eax, dword [byte esi + 0x20] ; VA=00653B5A
c3_at 0x2b41, 2, mov edx, dword [eax] ; VA=00653B5D
c3_at 0x2b43, 3, call dword [byte edx + 0x14] ; VA=00653B5F
c3_at 0x2b46, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00653B62
c3_at 0x2b48, 6, jle near 0x653c2e ; VA=00653B64
c3_at 0x2b4e, 3, mov eax, dword [byte esi + 0x24] ; VA=00653B6A
c3_at 0x2b51, 2, mov edx, dword [eax] ; VA=00653B6D
c3_at 0x2b53, 3, call dword [byte edx + 0x14] ; VA=00653B6F
c3_at 0x2b56, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00653B72
c3_at 0x2b58, 6, jle near 0x653c2e ; VA=00653B74
c3_at 0x2b5e, 3, mov eax, dword [byte esi + 0x28] ; VA=00653B7A
c3_at 0x2b61, 2, mov edx, dword [eax] ; VA=00653B7D
c3_at 0x2b63, 3, call dword [byte edx + 0x14] ; VA=00653B7F
c3_at 0x2b66, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00653B82
c3_at 0x2b68, 6, jle near 0x653c2e ; VA=00653B84
c3_at 0x2b6e, 3, lea ecx, [byte ebp - 8] ; VA=00653B8A
c3_at 0x2b71, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00653B8D
c3_at 0x2b73, 3, mov eax, dword [byte esi + 0x1c] ; VA=00653B8F
c3_at 0x2b76, 2, mov edi, dword [eax] ; VA=00653B92
c3_at 0x2b78, 3, call dword [byte edi + 0xc] ; VA=00653B94
c3_at 0x2b7b, 3, mov eax, dword [byte ebp - 8] ; VA=00653B97
c3_at 0x2b7e, 1, push eax ; VA=00653B9A
c3_at 0x2b7f, 3, lea edx, [byte ebp - 0xc] ; VA=00653B9B
c3_at 0x2b82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653B9E
c3_at 0x2b84, 5, call near 0x7c7ca4 ; VA=00653BA0
c3_at 0x2b89, 3, mov edx, dword [byte ebp - 0xc] ; VA=00653BA5
c3_at 0x2b8c, 1, pop eax ; VA=00653BA8
c3_at 0x2b8d, 5, call near 0x40be30 ; VA=00653BA9
c3_at 0x2b92, 2, c3rr 0x84, al, al ; test al, al ; VA=00653BAE
c3_at 0x2b94, 2, je short 0x653c2e ; VA=00653BB0
c3_at 0x2b96, 3, lea ecx, [byte ebp - 0x10] ; VA=00653BB2
c3_at 0x2b99, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00653BB5
c3_at 0x2b9b, 3, mov eax, dword [byte esi + 0x20] ; VA=00653BB7
c3_at 0x2b9e, 2, mov edi, dword [eax] ; VA=00653BBA
c3_at 0x2ba0, 3, call dword [byte edi + 0xc] ; VA=00653BBC
c3_at 0x2ba3, 3, mov eax, dword [byte ebp - 0x10] ; VA=00653BBF
c3_at 0x2ba6, 1, push eax ; VA=00653BC2
c3_at 0x2ba7, 3, lea edx, [byte ebp - 0x14] ; VA=00653BC3
c3_at 0x2baa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653BC6
c3_at 0x2bac, 5, call near 0x7c7ca4 ; VA=00653BC8
c3_at 0x2bb1, 3, mov edx, dword [byte ebp - 0x14] ; VA=00653BCD
c3_at 0x2bb4, 1, pop eax ; VA=00653BD0
c3_at 0x2bb5, 5, call near 0x40be30 ; VA=00653BD1
c3_at 0x2bba, 2, c3rr 0x84, al, al ; test al, al ; VA=00653BD6
c3_at 0x2bbc, 2, je short 0x653c2e ; VA=00653BD8
c3_at 0x2bbe, 3, lea ecx, [byte ebp - 0x18] ; VA=00653BDA
c3_at 0x2bc1, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00653BDD
c3_at 0x2bc3, 3, mov eax, dword [byte esi + 0x24] ; VA=00653BDF
c3_at 0x2bc6, 2, mov edi, dword [eax] ; VA=00653BE2
c3_at 0x2bc8, 3, call dword [byte edi + 0xc] ; VA=00653BE4
c3_at 0x2bcb, 3, mov eax, dword [byte ebp - 0x18] ; VA=00653BE7
c3_at 0x2bce, 1, push eax ; VA=00653BEA
c3_at 0x2bcf, 3, lea edx, [byte ebp - 0x1c] ; VA=00653BEB
c3_at 0x2bd2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653BEE
c3_at 0x2bd4, 5, call near 0x7c7ca4 ; VA=00653BF0
c3_at 0x2bd9, 3, mov edx, dword [byte ebp - 0x1c] ; VA=00653BF5
c3_at 0x2bdc, 1, pop eax ; VA=00653BF8
c3_at 0x2bdd, 5, call near 0x40be30 ; VA=00653BF9
c3_at 0x2be2, 2, c3rr 0x84, al, al ; test al, al ; VA=00653BFE
c3_at 0x2be4, 2, je short 0x653c2e ; VA=00653C00
c3_at 0x2be6, 3, lea ecx, [byte ebp - 0x20] ; VA=00653C02
c3_at 0x2be9, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00653C05
c3_at 0x2beb, 3, mov eax, dword [byte esi + 0x28] ; VA=00653C07
c3_at 0x2bee, 2, mov esi, dword [eax] ; VA=00653C0A
c3_at 0x2bf0, 3, call dword [byte esi + 0xc] ; VA=00653C0C
c3_at 0x2bf3, 3, mov eax, dword [byte ebp - 0x20] ; VA=00653C0F
c3_at 0x2bf6, 1, push eax ; VA=00653C12
c3_at 0x2bf7, 3, lea edx, [byte ebp - 0x24] ; VA=00653C13
c3_at 0x2bfa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653C16
c3_at 0x2bfc, 5, call near 0x7c7ca4 ; VA=00653C18
c3_at 0x2c01, 3, mov edx, dword [byte ebp - 0x24] ; VA=00653C1D
c3_at 0x2c04, 1, pop eax ; VA=00653C20
c3_at 0x2c05, 5, call near 0x40be30 ; VA=00653C21
c3_at 0x2c0a, 2, c3rr 0x84, al, al ; test al, al ; VA=00653C26
c3_at 0x2c0c, 2, je short 0x653c2e ; VA=00653C28
c3_at 0x2c0e, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=00653C2A
c3_at 0x2c12, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653C2E
c3_at 0x2c14, 1, pop edx ; VA=00653C30
c3_at 0x2c15, 1, pop ecx ; VA=00653C31
c3_at 0x2c16, 1, pop ecx ; VA=00653C32
c3_at 0x2c17, 3, mov dword fs:[eax], edx ; VA=00653C33
c3_at 0x2c1a, 5, push strict dword 0x653c50 ; VA=00653C36
c3_at 0x2c1f, 3, lea eax, [byte ebp - 0x24] ; VA=00653C3B
c3_at 0x2c22, 5, mov edx, strict dword 8 ; VA=00653C3E
c3_at 0x2c27, 5, call near 0x405424 ; VA=00653C43
c3_at 0x2c2c, 1, ret ; VA=00653C48
opaque 0x2c2d, 0x253049, 0x13
c3_at 0x2c40, 1, push ebp ; VA=00653C5C
c3_at 0x2c41, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653C5D
c3_at 0x2c43, 1, push ebx ; VA=00653C5F
c3_at 0x2c44, 1, push esi ; VA=00653C60
c3_at 0x2c45, 5, call near 0x705944 ; VA=00653C61
c3_at 0x2c4a, 3, mov edx, dword [byte ebp + 8] ; VA=00653C66
c3_at 0x2c4d, 5, call near 0x706090 ; VA=00653C69
c3_at 0x2c52, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00653C6E
c3_at 0x2c54, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00653C70
c3_at 0x2c56, 2, je short 0x653c98 ; VA=00653C72
c3_at 0x2c58, 6, mov esi, dword [dword ebx + 0xc8] ; VA=00653C74
c3_at 0x2c5e, 3, mov edx, dword [byte esi + 0x50] ; VA=00653C7A
c3_at 0x2c61, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653C7D
c3_at 0x2c63, 5, call near 0x846754 ; VA=00653C7F
c3_at 0x2c68, 2, c3rr 0x84, al, al ; test al, al ; VA=00653C84
c3_at 0x2c6a, 2, je short 0x653c98 ; VA=00653C86
c3_at 0x2c6c, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00653C88
c3_at 0x2c72, 3, mov edx, dword [byte eax + 0x50] ; VA=00653C8E
c3_at 0x2c75, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653C91
c3_at 0x2c77, 5, call near 0x7c5958 ; VA=00653C93
c3_at 0x2c7c, 1, pop esi ; VA=00653C98
c3_at 0x2c7d, 1, pop ebx ; VA=00653C99
c3_at 0x2c7e, 1, pop ebp ; VA=00653C9A
c3_at 0x2c7f, 3, ret 4 ; VA=00653C9B
opaque 0x2c82, 0x25309e, 0x2
c3_at 0x2c84, 1, push ebp ; VA=00653CA0
c3_at 0x2c85, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653CA1
c3_at 0x2c87, 3, add esp, strict byte -0x1c ; VA=00653CA3
c3_at 0x2c8a, 1, push ebx ; VA=00653CA6
c3_at 0x2c8b, 1, push esi ; VA=00653CA7
c3_at 0x2c8c, 1, push edi ; VA=00653CA8
c3_at 0x2c8d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653CA9
c3_at 0x2c8f, 3, mov dword [byte ebp - 4], eax ; VA=00653CAB
c3_at 0x2c92, 5, call near 0x705944 ; VA=00653CAE
c3_at 0x2c97, 3, mov edx, dword [byte ebp + 8] ; VA=00653CB3
c3_at 0x2c9a, 5, call near 0x706090 ; VA=00653CB6
c3_at 0x2c9f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00653CBB
c3_at 0x2ca1, 5, call near 0x705944 ; VA=00653CBD
c3_at 0x2ca6, 3, mov edx, dword [byte ebp + 0xc] ; VA=00653CC2
c3_at 0x2ca9, 5, call near 0x706090 ; VA=00653CC5
c3_at 0x2cae, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00653CCA
c3_at 0x2cb0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00653CCC
c3_at 0x2cb2, 2, je short 0x653d0b ; VA=00653CCE
c3_at 0x2cb4, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00653CD0
c3_at 0x2cb6, 2, je short 0x653d0b ; VA=00653CD2
c3_at 0x2cb8, 6, mov edi, dword [dword ebx + 0xac] ; VA=00653CD4
c3_at 0x2cbe, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00653CDA
c3_at 0x2cc0, 2, je short 0x653d0b ; VA=00653CDC
c3_at 0x2cc2, 3, lea edx, [byte ebp - 0x10] ; VA=00653CDE
c3_at 0x2cc5, 3, mov eax, dword [byte esi + 0x44] ; VA=00653CE1
c3_at 0x2cc8, 5, call near 0x890d28 ; VA=00653CE4
c3_at 0x2ccd, 3, lea eax, [byte ebp - 0x10] ; VA=00653CE9
c3_at 0x2cd0, 1, push eax ; VA=00653CEC
c3_at 0x2cd1, 3, lea edx, [byte ebp - 0x1c] ; VA=00653CED
c3_at 0x2cd4, 3, mov eax, dword [byte ebx + 0x44] ; VA=00653CF0
c3_at 0x2cd7, 5, call near 0x890d28 ; VA=00653CF3
c3_at 0x2cdc, 3, lea edx, [byte ebp - 0x1c] ; VA=00653CF8
c3_at 0x2cdf, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00653CFB
c3_at 0x2ce1, 1, pop ecx ; VA=00653CFD
c3_at 0x2ce2, 5, call near 0x7b372c ; VA=00653CFE
c3_at 0x2ce7, 5, call near 0x7b03c0 ; VA=00653D03
c3_at 0x2cec, 3, mov dword [byte ebp - 4], eax ; VA=00653D08
c3_at 0x2cef, 3, mov eax, dword [byte ebp - 4] ; VA=00653D0B
c3_at 0x2cf2, 1, pop edi ; VA=00653D0E
c3_at 0x2cf3, 1, pop esi ; VA=00653D0F
c3_at 0x2cf4, 1, pop ebx ; VA=00653D10
c3_at 0x2cf5, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00653D11
c3_at 0x2cf7, 1, pop ebp ; VA=00653D13
c3_at 0x2cf8, 3, ret 8 ; VA=00653D14
opaque 0x2cfb, 0x253117, 0x1
c3_at 0x2cfc, 1, push ebp ; VA=00653D18
c3_at 0x2cfd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653D19
c3_at 0x2cff, 3, add esp, strict byte -0x24 ; VA=00653D1B
c3_at 0x2d02, 1, push ebx ; VA=00653D1E
c3_at 0x2d03, 5, call near 0x705944 ; VA=00653D1F
c3_at 0x2d08, 3, mov edx, dword [byte ebp + 8] ; VA=00653D24
c3_at 0x2d0b, 5, call near 0x706090 ; VA=00653D27
c3_at 0x2d10, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00653D2C
c3_at 0x2d12, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00653D2E
c3_at 0x2d14, 6, je near 0x653dc1 ; VA=00653D30
c3_at 0x2d1a, 3, lea edx, [byte ebp - 0x24] ; VA=00653D36
c3_at 0x2d1d, 3, mov eax, dword [byte ebx + 0x44] ; VA=00653D39
c3_at 0x2d20, 5, call near 0x890d28 ; VA=00653D3C
c3_at 0x2d25, 3, lea edx, [byte ebp - 0x24] ; VA=00653D41
c3_at 0x2d28, 3, lea eax, [byte ebp - 0xc] ; VA=00653D44
c3_at 0x2d2b, 5, call near 0x4a21b4 ; VA=00653D47
c3_at 0x2d30, 3, push dword [byte ebp + 0xc] ; VA=00653D4C
c3_at 0x2d33, 2, push strict byte 0 ; VA=00653D4F
c3_at 0x2d35, 3, push dword [byte ebp + 0x10] ; VA=00653D51
c3_at 0x2d38, 3, lea eax, [byte ebp - 0x18] ; VA=00653D54
c3_at 0x2d3b, 5, call near 0x4a2188 ; VA=00653D57
c3_at 0x2d40, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=00653D5C
c3_at 0x2d44, 2, je short 0x653da2 ; VA=00653D60
c3_at 0x2d46, 3, lea eax, [byte ebp - 0x18] ; VA=00653D62
c3_at 0x2d49, 1, push eax ; VA=00653D65
c3_at 0x2d4a, 3, mov al, byte [byte ebp + 0x18] ; VA=00653D66
c3_at 0x2d4d, 1, push eax ; VA=00653D69
c3_at 0x2d4e, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00653D6A
c3_at 0x2d51, 1, push eax ; VA=00653D6D
c3_at 0x2d52, 3, mov eax, dword [byte ebp + 0x20] ; VA=00653D6E
c3_at 0x2d55, 1, push eax ; VA=00653D71
c3_at 0x2d56, 3, mov eax, dword [byte ebp + 0x24] ; VA=00653D72
c3_at 0x2d59, 1, push eax ; VA=00653D75
c3_at 0x2d5a, 3, mov eax, dword [byte ebp + 0x28] ; VA=00653D76
c3_at 0x2d5d, 1, push eax ; VA=00653D79
c3_at 0x2d5e, 3, mov al, byte [byte ebp + 0x2c] ; VA=00653D7A
c3_at 0x2d61, 1, push eax ; VA=00653D7D
c3_at 0x2d62, 5, call near 0x705944 ; VA=00653D7E
c3_at 0x2d67, 3, mov eax, dword [byte eax + 0x4c] ; VA=00653D83
c3_at 0x2d6a, 3, mov eax, dword [byte eax + 0x5c] ; VA=00653D86
c3_at 0x2d6d, 3, mov eax, dword [byte eax + 4] ; VA=00653D89
c3_at 0x2d70, 3, lea ecx, [byte ebp - 0xc] ; VA=00653D8C
c3_at 0x2d73, 6, mov edx, dword [dword ebx + 0xd0] ; VA=00653D8F
c3_at 0x2d79, 5, call near 0x7d7524 ; VA=00653D95
c3_at 0x2d7e, 6, mov eax, dword [dword ebx + 0x1a4] ; VA=00653D9A
c3_at 0x2d84, 2, jmp short 0x653dc3 ; VA=00653DA0
c3_at 0x2d86, 3, mov al, byte [byte ebp + 0x18] ; VA=00653DA2
c3_at 0x2d89, 1, push eax ; VA=00653DA5
c3_at 0x2d8a, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00653DA6
c3_at 0x2d8d, 1, push eax ; VA=00653DA9
c3_at 0x2d8e, 3, mov eax, dword [byte ebp + 0x20] ; VA=00653DAA
c3_at 0x2d91, 1, push eax ; VA=00653DAD
c3_at 0x2d92, 3, mov eax, dword [byte ebp + 0x24] ; VA=00653DAE
c3_at 0x2d95, 1, push eax ; VA=00653DB1
c3_at 0x2d96, 3, lea ecx, [byte ebp - 0x18] ; VA=00653DB2
c3_at 0x2d99, 3, lea edx, [byte ebp - 0xc] ; VA=00653DB5
c3_at 0x2d9c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653DB8
c3_at 0x2d9e, 5, call near 0x7cfafc ; VA=00653DBA
c3_at 0x2da3, 2, jmp short 0x653dc3 ; VA=00653DBF
c3_at 0x2da5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653DC1
c3_at 0x2da7, 1, pop ebx ; VA=00653DC3
c3_at 0x2da8, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00653DC4
c3_at 0x2daa, 1, pop ebp ; VA=00653DC6
c3_at 0x2dab, 3, ret 0x28 ; VA=00653DC7
opaque 0x2dae, 0x2531ca, 0x2
c3_at 0x2db0, 1, push ebp ; VA=00653DCC
c3_at 0x2db1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653DCD
c3_at 0x2db3, 3, add esp, strict byte -0x24 ; VA=00653DCF
c3_at 0x2db6, 1, push ebx ; VA=00653DD2
c3_at 0x2db7, 5, call near 0x705944 ; VA=00653DD3
c3_at 0x2dbc, 3, mov edx, dword [byte ebp + 8] ; VA=00653DD8
c3_at 0x2dbf, 5, call near 0x706090 ; VA=00653DDB
c3_at 0x2dc4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00653DE0
c3_at 0x2dc6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00653DE2
c3_at 0x2dc8, 2, je short 0x653e5f ; VA=00653DE4
c3_at 0x2dca, 3, lea edx, [byte ebp - 0x24] ; VA=00653DE6
c3_at 0x2dcd, 3, mov eax, dword [byte ebx + 0x44] ; VA=00653DE9
c3_at 0x2dd0, 5, call near 0x890d28 ; VA=00653DEC
c3_at 0x2dd5, 3, lea edx, [byte ebp - 0x24] ; VA=00653DF1
c3_at 0x2dd8, 3, lea eax, [byte ebp - 0xc] ; VA=00653DF4
c3_at 0x2ddb, 5, call near 0x4a21b4 ; VA=00653DF7
c3_at 0x2de0, 3, push dword [byte ebp + 0xc] ; VA=00653DFC
c3_at 0x2de3, 2, push strict byte 0 ; VA=00653DFF
c3_at 0x2de5, 3, push dword [byte ebp + 0x10] ; VA=00653E01
c3_at 0x2de8, 3, lea eax, [byte ebp - 0x18] ; VA=00653E04
c3_at 0x2deb, 5, call near 0x4a2188 ; VA=00653E07
c3_at 0x2df0, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=00653E0C
c3_at 0x2df4, 2, je short 0x653e46 ; VA=00653E10
c3_at 0x2df6, 3, lea eax, [byte ebp - 0x18] ; VA=00653E12
c3_at 0x2df9, 1, push eax ; VA=00653E15
c3_at 0x2dfa, 2, push strict byte 1 ; VA=00653E16
c3_at 0x2dfc, 2, push strict byte 0 ; VA=00653E18
c3_at 0x2dfe, 2, push strict byte 0 ; VA=00653E1A
c3_at 0x2e00, 2, push strict byte 0x3c ; VA=00653E1C
c3_at 0x2e02, 2, push strict byte 0 ; VA=00653E1E
c3_at 0x2e04, 2, push strict byte 0 ; VA=00653E20
c3_at 0x2e06, 5, call near 0x705944 ; VA=00653E22
c3_at 0x2e0b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00653E27
c3_at 0x2e0e, 3, mov eax, dword [byte eax + 0x5c] ; VA=00653E2A
c3_at 0x2e11, 3, mov eax, dword [byte eax + 4] ; VA=00653E2D
c3_at 0x2e14, 3, lea ecx, [byte ebp - 0xc] ; VA=00653E30
c3_at 0x2e17, 6, mov edx, dword [dword ebx + 0xd0] ; VA=00653E33
c3_at 0x2e1d, 5, call near 0x7d7524 ; VA=00653E39
c3_at 0x2e22, 6, mov eax, dword [dword ebx + 0x1a4] ; VA=00653E3E
c3_at 0x2e28, 2, jmp short 0x653e61 ; VA=00653E44
c3_at 0x2e2a, 3, mov al, byte [byte ebp + 0x18] ; VA=00653E46
c3_at 0x2e2d, 1, push eax ; VA=00653E49
c3_at 0x2e2e, 2, push strict byte 0 ; VA=00653E4A
c3_at 0x2e30, 2, push strict byte 0 ; VA=00653E4C
c3_at 0x2e32, 2, push strict byte 0x3c ; VA=00653E4E
c3_at 0x2e34, 3, lea ecx, [byte ebp - 0x18] ; VA=00653E50
c3_at 0x2e37, 3, lea edx, [byte ebp - 0xc] ; VA=00653E53
c3_at 0x2e3a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653E56
c3_at 0x2e3c, 5, call near 0x7cfafc ; VA=00653E58
c3_at 0x2e41, 2, jmp short 0x653e61 ; VA=00653E5D
c3_at 0x2e43, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653E5F
c3_at 0x2e45, 1, pop ebx ; VA=00653E61
c3_at 0x2e46, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00653E62
c3_at 0x2e48, 1, pop ebp ; VA=00653E64
c3_at 0x2e49, 3, ret 0x14 ; VA=00653E65
c3_at 0x2e4c, 1, push ebp ; VA=00653E68
c3_at 0x2e4d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653E69
c3_at 0x2e4f, 3, add esp, strict byte -0x18 ; VA=00653E6B
c3_at 0x2e52, 1, push ebx ; VA=00653E6E
c3_at 0x2e53, 5, call near 0x705944 ; VA=00653E6F
c3_at 0x2e58, 3, mov edx, dword [byte ebp + 8] ; VA=00653E74
c3_at 0x2e5b, 5, call near 0x706090 ; VA=00653E77
c3_at 0x2e60, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00653E7C
c3_at 0x2e62, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00653E7E
c3_at 0x2e64, 2, je short 0x653ef5 ; VA=00653E80
c3_at 0x2e66, 3, push dword [byte ebp + 0xc] ; VA=00653E82
c3_at 0x2e69, 2, push strict byte 0 ; VA=00653E85
c3_at 0x2e6b, 3, push dword [byte ebp + 0x10] ; VA=00653E87
c3_at 0x2e6e, 3, lea eax, [byte ebp - 0xc] ; VA=00653E8A
c3_at 0x2e71, 5, call near 0x4a2188 ; VA=00653E8D
c3_at 0x2e76, 3, push dword [byte ebp + 0x14] ; VA=00653E92
c3_at 0x2e79, 2, push strict byte 0 ; VA=00653E95
c3_at 0x2e7b, 3, push dword [byte ebp + 0x18] ; VA=00653E97
c3_at 0x2e7e, 3, lea eax, [byte ebp - 0x18] ; VA=00653E9A
c3_at 0x2e81, 5, call near 0x4a2188 ; VA=00653E9D
c3_at 0x2e86, 4, cmp byte [byte ebp + 0x1c], strict byte 0 ; VA=00653EA2
c3_at 0x2e8a, 2, je short 0x653edc ; VA=00653EA6
c3_at 0x2e8c, 3, lea eax, [byte ebp - 0x18] ; VA=00653EA8
c3_at 0x2e8f, 1, push eax ; VA=00653EAB
c3_at 0x2e90, 2, push strict byte 1 ; VA=00653EAC
c3_at 0x2e92, 2, push strict byte 0 ; VA=00653EAE
c3_at 0x2e94, 2, push strict byte 0 ; VA=00653EB0
c3_at 0x2e96, 2, push strict byte 0x3c ; VA=00653EB2
c3_at 0x2e98, 2, push strict byte 0 ; VA=00653EB4
c3_at 0x2e9a, 2, push strict byte 0 ; VA=00653EB6
c3_at 0x2e9c, 5, call near 0x705944 ; VA=00653EB8
c3_at 0x2ea1, 3, mov eax, dword [byte eax + 0x4c] ; VA=00653EBD
c3_at 0x2ea4, 3, mov eax, dword [byte eax + 0x5c] ; VA=00653EC0
c3_at 0x2ea7, 3, mov eax, dword [byte eax + 4] ; VA=00653EC3
c3_at 0x2eaa, 3, lea ecx, [byte ebp - 0xc] ; VA=00653EC6
c3_at 0x2ead, 6, mov edx, dword [dword ebx + 0xd0] ; VA=00653EC9
c3_at 0x2eb3, 5, call near 0x7d7524 ; VA=00653ECF
c3_at 0x2eb8, 6, mov eax, dword [dword ebx + 0x1a4] ; VA=00653ED4
c3_at 0x2ebe, 2, jmp short 0x653ef7 ; VA=00653EDA
c3_at 0x2ec0, 3, mov al, byte [byte ebp + 0x20] ; VA=00653EDC
c3_at 0x2ec3, 1, push eax ; VA=00653EDF
c3_at 0x2ec4, 2, push strict byte 0 ; VA=00653EE0
c3_at 0x2ec6, 2, push strict byte 0 ; VA=00653EE2
c3_at 0x2ec8, 2, push strict byte 0x3c ; VA=00653EE4
c3_at 0x2eca, 3, lea ecx, [byte ebp - 0x18] ; VA=00653EE6
c3_at 0x2ecd, 3, lea edx, [byte ebp - 0xc] ; VA=00653EE9
c3_at 0x2ed0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653EEC
c3_at 0x2ed2, 5, call near 0x7cfafc ; VA=00653EEE
c3_at 0x2ed7, 2, jmp short 0x653ef7 ; VA=00653EF3
c3_at 0x2ed9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653EF5
c3_at 0x2edb, 1, pop ebx ; VA=00653EF7
c3_at 0x2edc, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00653EF8
c3_at 0x2ede, 1, pop ebp ; VA=00653EFA
c3_at 0x2edf, 3, ret 0x1c ; VA=00653EFB
opaque 0x2ee2, 0x2532fe, 0x2
c3_at 0x2ee4, 1, push ebp ; VA=00653F00
c3_at 0x2ee5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653F01
c3_at 0x2ee7, 5, call near 0x705944 ; VA=00653F03
c3_at 0x2eec, 3, mov edx, dword [byte ebp + 8] ; VA=00653F08
c3_at 0x2eef, 5, call near 0x706090 ; VA=00653F0B
c3_at 0x2ef4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00653F10
c3_at 0x2ef6, 2, je short 0x653f1d ; VA=00653F12
c3_at 0x2ef8, 3, mov edx, dword [byte ebp + 0xc] ; VA=00653F14
c3_at 0x2efb, 6, mov dword [dword eax + 0x1a4], edx ; VA=00653F17
c3_at 0x2f01, 1, pop ebp ; VA=00653F1D
c3_at 0x2f02, 3, ret 8 ; VA=00653F1E
opaque 0x2f05, 0x253321, 0x3
c3_at 0x2f08, 1, push ebp ; VA=00653F24
c3_at 0x2f09, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653F25
c3_at 0x2f0b, 5, call near 0x705944 ; VA=00653F27
c3_at 0x2f10, 3, mov edx, dword [byte ebp + 8] ; VA=00653F2C
c3_at 0x2f13, 5, call near 0x706090 ; VA=00653F2F
c3_at 0x2f18, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00653F34
c3_at 0x2f1a, 2, je short 0x653f40 ; VA=00653F36
c3_at 0x2f1c, 6, mov eax, dword [dword eax + 0x1a4] ; VA=00653F38
c3_at 0x2f22, 2, jmp short 0x653f42 ; VA=00653F3E
c3_at 0x2f24, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00653F40
c3_at 0x2f26, 1, pop ebp ; VA=00653F42
c3_at 0x2f27, 3, ret 4 ; VA=00653F43
opaque 0x2f2a, 0x253346, 0x2
c3_at 0x2f2c, 1, push ebp ; VA=00653F48
c3_at 0x2f2d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00653F49
c3_at 0x2f2f, 3, add esp, strict byte -0x14 ; VA=00653F4B
c3_at 0x2f32, 1, push ebx ; VA=00653F4E
c3_at 0x2f33, 1, push esi ; VA=00653F4F
c3_at 0x2f34, 1, push edi ; VA=00653F50
c3_at 0x2f35, 5, call near 0x705944 ; VA=00653F51
c3_at 0x2f3a, 3, mov edx, dword [byte ebp + 8] ; VA=00653F56
c3_at 0x2f3d, 5, call near 0x706090 ; VA=00653F59
c3_at 0x2f42, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00653F5E
c3_at 0x2f44, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=00653F60
c3_at 0x2f48, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00653F64
c3_at 0x2f4a, 6, je near 0x65404e ; VA=00653F66
c3_at 0x2f50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653F6C
c3_at 0x2f52, 5, call near 0x7ce3c0 ; VA=00653F6E
c3_at 0x2f57, 3, cmp eax, dword [byte ebp + 0x10] ; VA=00653F73
c3_at 0x2f5a, 6, jle near 0x65404e ; VA=00653F76
c3_at 0x2f60, 6, mov eax, dword [dword ebx + 0xa8] ; VA=00653F7C
c3_at 0x2f66, 3, mov dword [byte ebp - 8], eax ; VA=00653F82
c3_at 0x2f69, 6, mov eax, dword [dword ebx + 0xcc] ; VA=00653F85
c3_at 0x2f6f, 5, call near 0x7d5d0c ; VA=00653F8B
c3_at 0x2f74, 3, and eax, strict byte 0x7f ; VA=00653F90
c3_at 0x2f77, 3, mov dword [byte ebp - 0x10], eax ; VA=00653F93
c3_at 0x2f7a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653F96
c3_at 0x2f7c, 5, call near 0x7ce3c0 ; VA=00653F98
c3_at 0x2f81, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00653F9D
c3_at 0x2f83, 1, dec edi ; VA=00653F9F
c3_at 0x2f84, 3, cmp edi, strict byte 0 ; VA=00653FA0
c3_at 0x2f87, 6, jl near 0x65404e ; VA=00653FA3
c3_at 0x2f8d, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00653FA9
c3_at 0x2f8f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653FAB
c3_at 0x2f91, 5, call near 0x7ce3cc ; VA=00653FAD
c3_at 0x2f96, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00653FB2
c3_at 0x2f98, 6, mov eax, dword [dword esi + 0xa8] ; VA=00653FB4
c3_at 0x2f9e, 3, mov dword [byte ebp - 0xc], eax ; VA=00653FBA
c3_at 0x2fa1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00653FBD
c3_at 0x2fa3, 5, call near 0x7c7eac ; VA=00653FBF
c3_at 0x2fa8, 2, c3rr 0x84, al, al ; test al, al ; VA=00653FC4
c3_at 0x2faa, 2, je short 0x654044 ; VA=00653FC6
c3_at 0x2fac, 3, mov eax, dword [byte ebp - 0xc] ; VA=00653FC8
c3_at 0x2faf, 3, cmp eax, dword [byte ebp - 8] ; VA=00653FCB
c3_at 0x2fb2, 2, je short 0x653fdf ; VA=00653FCE
c3_at 0x2fb4, 3, mov edx, dword [byte ebp - 0xc] ; VA=00653FD0
c3_at 0x2fb7, 3, mov eax, dword [byte ebp - 8] ; VA=00653FD3
c3_at 0x2fba, 5, call near 0x78eb78 ; VA=00653FD6
c3_at 0x2fbf, 2, c3rr 0x84, al, al ; test al, al ; VA=00653FDB
c3_at 0x2fc1, 2, je short 0x654044 ; VA=00653FDD
c3_at 0x2fc3, 3, fild dword [byte ebp + 0xc] ; VA=00653FDF
c3_at 0x2fc6, 3, add esp, strict byte -4 ; VA=00653FE2
c3_at 0x2fc9, 3, fstp dword [esp] ; VA=00653FE5
c3_at 0x2fcc, 1, wait ; VA=00653FE8
c3_at 0x2fcd, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00653FE9
c3_at 0x2fcf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00653FEB
c3_at 0x2fd1, 5, call near 0x7cc808 ; VA=00653FED
c3_at 0x2fd6, 3, and eax, strict byte 0x7f ; VA=00653FF2
c3_at 0x2fd9, 3, cmp eax, dword [byte ebp - 0x10] ; VA=00653FF5
c3_at 0x2fdc, 2, jne short 0x654044 ; VA=00653FF8
c3_at 0x2fde, 6, mov eax, dword [dword esi + 0x170] ; VA=00653FFA
c3_at 0x2fe4, 3, mov dword [byte ebp - 0x14], eax ; VA=00654000
c3_at 0x2fe7, 3, mov eax, dword [byte ebp - 0x14] ; VA=00654003
c3_at 0x2fea, 3, cmp eax, dword [byte ebp + 0x14] ; VA=00654006
c3_at 0x2fed, 2, je short 0x654044 ; VA=00654009
c3_at 0x2fef, 3, mov eax, dword [byte ebp - 0x14] ; VA=0065400B
c3_at 0x2ff2, 3, cmp eax, dword [byte ebp + 0x18] ; VA=0065400E
c3_at 0x2ff5, 2, jge short 0x65403e ; VA=00654011
c3_at 0x2ff7, 6, mov eax, dword [dword esi + 0xcc] ; VA=00654013
c3_at 0x2ffd, 5, call near 0x7d1824 ; VA=00654019
c3_at 0x3002, 3, cmp al, byte [byte ebp + 0x1c] ; VA=0065401E
c3_at 0x3005, 2, jne short 0x654044 ; VA=00654021
c3_at 0x3007, 3, fild dword [byte ebp + 0xc] ; VA=00654023
c3_at 0x300a, 3, add esp, strict byte -4 ; VA=00654026
c3_at 0x300d, 3, fstp dword [esp] ; VA=00654029
c3_at 0x3010, 1, wait ; VA=0065402C
c3_at 0x3011, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0065402D
c3_at 0x3013, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065402F
c3_at 0x3015, 5, call near 0x7cc808 ; VA=00654031
c3_at 0x301a, 3, and eax, strict byte 0x7f ; VA=00654036
c3_at 0x301d, 3, cmp eax, dword [byte ebp + 0x20] ; VA=00654039
c3_at 0x3020, 2, je short 0x654044 ; VA=0065403C
c3_at 0x3022, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=0065403E
c3_at 0x3026, 2, jmp short 0x65404e ; VA=00654042
c3_at 0x3028, 1, dec edi ; VA=00654044
c3_at 0x3029, 3, cmp edi, strict byte -1 ; VA=00654045
c3_at 0x302c, 6, jne near 0x653fa9 ; VA=00654048
c3_at 0x3032, 3, mov al, byte [byte ebp - 1] ; VA=0065404E
c3_at 0x3035, 1, pop edi ; VA=00654051
c3_at 0x3036, 1, pop esi ; VA=00654052
c3_at 0x3037, 1, pop ebx ; VA=00654053
c3_at 0x3038, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00654054
c3_at 0x303a, 1, pop ebp ; VA=00654056
c3_at 0x303b, 3, ret 0x1c ; VA=00654057
opaque 0x303e, 0x25345a, 0x2
c3_at 0x3040, 1, push ebp ; VA=0065405C
c3_at 0x3041, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065405D
c3_at 0x3043, 3, add esp, strict byte -0x14 ; VA=0065405F
c3_at 0x3046, 1, push ebx ; VA=00654062
c3_at 0x3047, 1, push esi ; VA=00654063
c3_at 0x3048, 1, push edi ; VA=00654064
c3_at 0x3049, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00654065
c3_at 0x304b, 3, mov dword [byte ebp - 0x14], eax ; VA=00654067
c3_at 0x304e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065406A
c3_at 0x3050, 1, push ebp ; VA=0065406C
c3_at 0x3051, 5, push strict dword 0x6542b9 ; VA=0065406D
c3_at 0x3056, 3, push dword fs:[eax] ; VA=00654072
c3_at 0x3059, 3, mov dword fs:[eax], esp ; VA=00654075
c3_at 0x305c, 5, call near 0x705944 ; VA=00654078
c3_at 0x3061, 3, mov edx, dword [byte ebp + 8] ; VA=0065407D
c3_at 0x3064, 5, call near 0x706090 ; VA=00654080
c3_at 0x3069, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00654085
c3_at 0x306b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00654087
c3_at 0x306d, 6, je near 0x6542a3 ; VA=00654089
c3_at 0x3073, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065408F
c3_at 0x3075, 5, call near 0x7c7eac ; VA=00654091
c3_at 0x307a, 2, c3rr 0x84, al, al ; test al, al ; VA=00654096
c3_at 0x307c, 6, je near 0x6542a3 ; VA=00654098
c3_at 0x3082, 6, mov eax, dword [dword esi + 0x170] ; VA=0065409E
c3_at 0x3088, 3, cmp eax, dword [byte ebp + 0x10] ; VA=006540A4
c3_at 0x308b, 6, jne near 0x6542a3 ; VA=006540A7
c3_at 0x3091, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006540AD
c3_at 0x3093, 5, call near 0x7ce3c0 ; VA=006540AF
c3_at 0x3098, 3, cmp eax, dword [byte ebp + 0x14] ; VA=006540B4
c3_at 0x309b, 6, jle near 0x6542a3 ; VA=006540B7
c3_at 0x30a1, 6, mov ebx, dword [dword esi + 0xac] ; VA=006540BD
c3_at 0x30a7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006540C3
c3_at 0x30a9, 2, je short 0x6540e1 ; VA=006540C5
c3_at 0x30ab, 3, mov eax, dword [byte ebx + 0x18] ; VA=006540C7
c3_at 0x30ae, 3, mov edx, dword [byte ebp + 0x18] ; VA=006540CA
c3_at 0x30b1, 5, call near 0x8642f8 ; VA=006540CD
c3_at 0x30b6, 1, inc eax ; VA=006540D2
c3_at 0x30b7, 3, mov edx, dword [byte ebx + 0x18] ; VA=006540D3
c3_at 0x30ba, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=006540D6
c3_at 0x30bc, 3, mov eax, dword [byte ebp + 0x18] ; VA=006540D8
c3_at 0x30bf, 1, xchg edx, eax ; VA=006540DB
c3_at 0x30c0, 5, call near 0x864350 ; VA=006540DC
c3_at 0x30c5, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006540E1
c3_at 0x30c8, 6, mov dword [dword esi + 0x170], eax ; VA=006540E4
c3_at 0x30ce, 6, mov eax, dword [dword esi + 0xc8] ; VA=006540EA
c3_at 0x30d4, 3, mov eax, dword [byte eax + 0x28] ; VA=006540F0
c3_at 0x30d7, 3, mov eax, dword [byte eax + 0x10] ; VA=006540F3
c3_at 0x30da, 3, mov edx, dword [byte ebp + 0x20] ; VA=006540F6
c3_at 0x30dd, 5, call near 0x863c3c ; VA=006540F9
c3_at 0x30e2, 3, mov dword [byte ebp - 0x10], eax ; VA=006540FE
c3_at 0x30e5, 4, cmp dword [byte ebp - 0x10], strict byte -1 ; VA=00654101
c3_at 0x30e9, 2, je short 0x654116 ; VA=00654105
c3_at 0x30eb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654107
c3_at 0x30ed, 5, call near 0x7c32ec ; VA=00654109
c3_at 0x30f2, 3, mov edx, dword [byte ebp - 0x10] ; VA=0065410E
c3_at 0x30f5, 5, call near 0x863934 ; VA=00654111
c3_at 0x30fa, 5, call near 0x705944 ; VA=00654116
c3_at 0x30ff, 3, mov eax, dword [byte eax + 0x54] ; VA=0065411B
c3_at 0x3102, 2, mov edx, dword [eax] ; VA=0065411E
c3_at 0x3104, 3, call dword [byte edx + 0x48] ; VA=00654120
c3_at 0x3107, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00654123
c3_at 0x3109, 6, je near 0x6542a3 ; VA=00654125
c3_at 0x310f, 6, mov eax, dword [dword esi + 0xa8] ; VA=0065412B
c3_at 0x3115, 3, mov dword [byte ebp - 8], eax ; VA=00654131
c3_at 0x3118, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654134
c3_at 0x311a, 5, call near 0x7ce3c0 ; VA=00654136
c3_at 0x311f, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0065413B
c3_at 0x3121, 1, dec edi ; VA=0065413D
c3_at 0x3122, 3, cmp edi, strict byte 0 ; VA=0065413E
c3_at 0x3125, 6, jl near 0x65428c ; VA=00654141
c3_at 0x312b, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00654147
c3_at 0x312d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654149
c3_at 0x312f, 5, call near 0x7ce3cc ; VA=0065414B
c3_at 0x3134, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00654150
c3_at 0x3136, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654152
c3_at 0x3138, 5, call near 0x7c7eac ; VA=00654154
c3_at 0x313d, 2, c3rr 0x84, al, al ; test al, al ; VA=00654159
c3_at 0x313f, 6, je near 0x654282 ; VA=0065415B
c3_at 0x3145, 6, mov eax, dword [dword ebx + 0x170] ; VA=00654161
c3_at 0x314b, 3, cmp eax, dword [byte ebp + 0x10] ; VA=00654167
c3_at 0x314e, 6, jne near 0x654282 ; VA=0065416A
c3_at 0x3154, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654170
c3_at 0x3156, 5, call near 0x7ce3c0 ; VA=00654172
c3_at 0x315b, 3, cmp eax, dword [byte ebp + 0x14] ; VA=00654177
c3_at 0x315e, 6, jle near 0x654282 ; VA=0065417A
c3_at 0x3164, 6, mov eax, dword [dword ebx + 0xa8] ; VA=00654180
c3_at 0x316a, 3, mov dword [byte ebp - 0xc], eax ; VA=00654186
c3_at 0x316d, 3, mov eax, dword [byte ebp - 8] ; VA=00654189
c3_at 0x3170, 3, cmp eax, dword [byte ebp - 0xc] ; VA=0065418C
c3_at 0x3173, 2, je short 0x6541a4 ; VA=0065418F
c3_at 0x3175, 3, mov edx, dword [byte ebp - 0xc] ; VA=00654191
c3_at 0x3178, 3, mov eax, dword [byte ebp - 8] ; VA=00654194
c3_at 0x317b, 5, call near 0x78eb78 ; VA=00654197
c3_at 0x3180, 2, c3rr 0x84, al, al ; test al, al ; VA=0065419C
c3_at 0x3182, 6, je near 0x654282 ; VA=0065419E
c3_at 0x3188, 3, fild dword [byte ebp + 0xc] ; VA=006541A4
c3_at 0x318b, 3, add esp, strict byte -4 ; VA=006541A7
c3_at 0x318e, 3, fstp dword [esp] ; VA=006541AA
c3_at 0x3191, 1, wait ; VA=006541AD
c3_at 0x3192, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006541AE
c3_at 0x3194, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006541B0
c3_at 0x3196, 5, call near 0x7cc808 ; VA=006541B2
c3_at 0x319b, 3, and eax, strict byte 0x7f ; VA=006541B7
c3_at 0x319e, 3, cmp eax, dword [byte ebp + 0x24] ; VA=006541BA
c3_at 0x31a1, 6, jne near 0x654282 ; VA=006541BD
c3_at 0x31a7, 3, fild dword [byte ebp + 0xc] ; VA=006541C3
c3_at 0x31aa, 3, add esp, strict byte -4 ; VA=006541C6
c3_at 0x31ad, 3, fstp dword [esp] ; VA=006541C9
c3_at 0x31b0, 1, wait ; VA=006541CC
c3_at 0x31b1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006541CD
c3_at 0x31b3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006541CF
c3_at 0x31b5, 5, call near 0x7cc808 ; VA=006541D1
c3_at 0x31ba, 3, and eax, strict byte 0x7f ; VA=006541D6
c3_at 0x31bd, 3, cmp eax, dword [byte ebp + 0x28] ; VA=006541D9
c3_at 0x31c0, 6, jne near 0x654282 ; VA=006541DC
c3_at 0x31c6, 5, call near 0x705944 ; VA=006541E2
c3_at 0x31cb, 3, mov eax, dword [byte eax + 0x54] ; VA=006541E7
c3_at 0x31ce, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006541EA
c3_at 0x31d0, 5, call near 0x89e558 ; VA=006541EC
c3_at 0x31d5, 6, mov eax, dword [dword ebx + 0xac] ; VA=006541F1
c3_at 0x31db, 3, mov dword [byte ebp - 4], eax ; VA=006541F7
c3_at 0x31de, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=006541FA
c3_at 0x31e2, 2, je short 0x654220 ; VA=006541FE
c3_at 0x31e4, 3, mov eax, dword [byte ebp - 4] ; VA=00654200
c3_at 0x31e7, 3, mov eax, dword [byte eax + 0x18] ; VA=00654203
c3_at 0x31ea, 3, mov edx, dword [byte ebp + 0x18] ; VA=00654206
c3_at 0x31ed, 5, call near 0x8642f8 ; VA=00654209
c3_at 0x31f2, 1, inc eax ; VA=0065420E
c3_at 0x31f3, 3, mov edx, dword [byte ebp - 4] ; VA=0065420F
c3_at 0x31f6, 3, mov edx, dword [byte edx + 0x18] ; VA=00654212
c3_at 0x31f9, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=00654215
c3_at 0x31fb, 3, mov eax, dword [byte ebp + 0x18] ; VA=00654217
c3_at 0x31fe, 1, xchg edx, eax ; VA=0065421A
c3_at 0x31ff, 5, call near 0x864350 ; VA=0065421B
c3_at 0x3204, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00654220
c3_at 0x3207, 6, mov dword [dword ebx + 0x170], eax ; VA=00654223
c3_at 0x320d, 3, lea ecx, [byte ebp - 0x14] ; VA=00654229
c3_at 0x3210, 6, mov eax, dword [dword ebx + 0xc8] ; VA=0065422C
c3_at 0x3216, 3, mov eax, dword [byte eax + 0x28] ; VA=00654232
c3_at 0x3219, 3, mov eax, dword [byte eax + 0x10] ; VA=00654235
c3_at 0x321c, 3, mov edx, dword [byte ebp - 0x10] ; VA=00654238
c3_at 0x321f, 5, call near 0x863e74 ; VA=0065423B
c3_at 0x3224, 3, mov eax, dword [byte ebp - 0x14] ; VA=00654240
c3_at 0x3227, 3, mov edx, dword [byte ebp + 0x20] ; VA=00654243
c3_at 0x322a, 5, call near 0x40be30 ; VA=00654246
c3_at 0x322f, 2, c3rr 0x84, al, al ; test al, al ; VA=0065424B
c3_at 0x3231, 2, je short 0x65425b ; VA=0065424D
c3_at 0x3233, 3, mov edx, dword [byte ebp - 0x10] ; VA=0065424F
c3_at 0x3236, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654252
c3_at 0x3238, 5, call near 0x7ca4f8 ; VA=00654254
c3_at 0x323d, 2, jmp short 0x654282 ; VA=00654259
c3_at 0x323f, 6, mov eax, dword [dword ebx + 0xc8] ; VA=0065425B
c3_at 0x3245, 3, mov eax, dword [byte eax + 0x28] ; VA=00654261
c3_at 0x3248, 3, mov eax, dword [byte eax + 0x10] ; VA=00654264
c3_at 0x324b, 3, mov edx, dword [byte ebp + 0x20] ; VA=00654267
c3_at 0x324e, 5, call near 0x863c3c ; VA=0065426A
c3_at 0x3253, 3, mov dword [byte ebp - 0x10], eax ; VA=0065426F
c3_at 0x3256, 4, cmp dword [byte ebp - 0x10], strict byte -1 ; VA=00654272
c3_at 0x325a, 2, je short 0x654282 ; VA=00654276
c3_at 0x325c, 3, mov edx, dword [byte ebp - 0x10] ; VA=00654278
c3_at 0x325f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065427B
c3_at 0x3261, 5, call near 0x7ca4f8 ; VA=0065427D
c3_at 0x3266, 1, dec edi ; VA=00654282
c3_at 0x3267, 3, cmp edi, strict byte -1 ; VA=00654283
c3_at 0x326a, 6, jne near 0x654147 ; VA=00654286
c3_at 0x3270, 5, call near 0x705944 ; VA=0065428C
c3_at 0x3275, 3, mov eax, dword [byte eax + 0x54] ; VA=00654291
c3_at 0x3278, 5, call near 0x89e560 ; VA=00654294
c3_at 0x327d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00654299
c3_at 0x327f, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0065429B
c3_at 0x3281, 6, jne near 0x65412b ; VA=0065429D
c3_at 0x3287, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006542A3
c3_at 0x3289, 1, pop edx ; VA=006542A5
c3_at 0x328a, 1, pop ecx ; VA=006542A6
c3_at 0x328b, 1, pop ecx ; VA=006542A7
c3_at 0x328c, 3, mov dword fs:[eax], edx ; VA=006542A8
c3_at 0x328f, 5, push strict dword 0x6542c0 ; VA=006542AB
c3_at 0x3294, 3, lea eax, [byte ebp - 0x14] ; VA=006542B0
c3_at 0x3297, 5, call near 0x405400 ; VA=006542B3
c3_at 0x329c, 1, ret ; VA=006542B8
opaque 0x329d, 0x2536b9, 0x13
c3_at 0x32b0, 1, push ebp ; VA=006542CC
c3_at 0x32b1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006542CD
c3_at 0x32b3, 3, add esp, strict byte -0x14 ; VA=006542CF
c3_at 0x32b6, 1, push ebx ; VA=006542D2
c3_at 0x32b7, 1, push esi ; VA=006542D3
c3_at 0x32b8, 1, push edi ; VA=006542D4
c3_at 0x32b9, 3, mov dword [byte ebp - 8], ecx ; VA=006542D5
c3_at 0x32bc, 3, mov dword [byte ebp - 4], edx ; VA=006542D8
c3_at 0x32bf, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006542DB
c3_at 0x32c1, 4, mov byte [byte ebp - 9], strict byte 1 ; VA=006542DD
c3_at 0x32c5, 6, mov eax, dword [dword edi + 0xcc] ; VA=006542E1
c3_at 0x32cb, 5, call near 0x7d1824 ; VA=006542E7
c3_at 0x32d0, 3, mov edx, dword [byte ebp + 8] ; VA=006542EC
c3_at 0x32d3, 3, cmp al, byte [byte edx + 0x14] ; VA=006542EF
c3_at 0x32d6, 6, jne near 0x6543cc ; VA=006542F2
c3_at 0x32dc, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006542F8
c3_at 0x32de, 5, call near 0x7ce3c0 ; VA=006542FA
c3_at 0x32e3, 3, mov edx, dword [byte ebp + 8] ; VA=006542FF
c3_at 0x32e6, 3, cmp eax, dword [byte edx + 0x18] ; VA=00654302
c3_at 0x32e9, 6, jle near 0x6543cc ; VA=00654305
c3_at 0x32ef, 6, mov eax, dword [dword edi + 0xcc] ; VA=0065430B
c3_at 0x32f5, 5, call near 0x7d5d0c ; VA=00654311
c3_at 0x32fa, 3, and eax, strict byte 0x7f ; VA=00654316
c3_at 0x32fd, 3, mov dword [byte ebp - 0x10], eax ; VA=00654319
c3_at 0x3300, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0065431C
c3_at 0x3302, 5, call near 0x7ce3c0 ; VA=0065431E
c3_at 0x3307, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00654323
c3_at 0x3309, 1, dec esi ; VA=00654325
c3_at 0x330a, 3, cmp esi, strict byte 0 ; VA=00654326
c3_at 0x330d, 6, jl near 0x6543cc ; VA=00654329
c3_at 0x3313, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0065432F
c3_at 0x3315, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00654331
c3_at 0x3317, 5, call near 0x7ce3cc ; VA=00654333
c3_at 0x331c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00654338
c3_at 0x331e, 6, mov eax, dword [dword ebx + 0xa8] ; VA=0065433A
c3_at 0x3324, 3, mov dword [byte ebp - 0x14], eax ; VA=00654340
c3_at 0x3327, 3, cmp ebx, dword [byte ebp - 8] ; VA=00654343
c3_at 0x332a, 2, je short 0x6543c2 ; VA=00654346
c3_at 0x332c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654348
c3_at 0x332e, 5, call near 0x7c7eac ; VA=0065434A
c3_at 0x3333, 2, c3rr 0x84, al, al ; test al, al ; VA=0065434F
c3_at 0x3335, 2, je short 0x6543c2 ; VA=00654351
c3_at 0x3337, 3, mov eax, dword [byte ebp - 0x14] ; VA=00654353
c3_at 0x333a, 3, cmp eax, dword [byte ebp - 4] ; VA=00654356
c3_at 0x333d, 2, je short 0x65436a ; VA=00654359
c3_at 0x333f, 3, mov edx, dword [byte ebp - 0x14] ; VA=0065435B
c3_at 0x3342, 3, mov eax, dword [byte ebp - 4] ; VA=0065435E
c3_at 0x3345, 5, call near 0x78eb78 ; VA=00654361
c3_at 0x334a, 2, c3rr 0x84, al, al ; test al, al ; VA=00654366
c3_at 0x334c, 2, je short 0x6543c2 ; VA=00654368
c3_at 0x334e, 6, mov eax, dword [dword ebx + 0xcc] ; VA=0065436A
c3_at 0x3354, 5, call near 0x7d1824 ; VA=00654370
c3_at 0x3359, 3, mov edx, dword [byte ebp + 8] ; VA=00654375
c3_at 0x335c, 3, cmp al, byte [byte edx + 0x14] ; VA=00654378
c3_at 0x335f, 2, jne short 0x6543c2 ; VA=0065437B
c3_at 0x3361, 3, mov eax, dword [byte ebp + 8] ; VA=0065437D
c3_at 0x3364, 3, fild dword [byte eax + 0xc] ; VA=00654380
c3_at 0x3367, 3, add esp, strict byte -4 ; VA=00654383
c3_at 0x336a, 3, fstp dword [esp] ; VA=00654386
c3_at 0x336d, 1, wait ; VA=00654389
c3_at 0x336e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0065438A
c3_at 0x3370, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0065438C
c3_at 0x3372, 5, call near 0x7cc808 ; VA=0065438E
c3_at 0x3377, 3, and eax, strict byte 0x7f ; VA=00654393
c3_at 0x337a, 3, cmp eax, dword [byte ebp - 0x10] ; VA=00654396
c3_at 0x337d, 2, jne short 0x6543c2 ; VA=00654399
c3_at 0x337f, 3, mov eax, dword [byte ebp + 8] ; VA=0065439B
c3_at 0x3382, 3, fild dword [byte eax + 0xc] ; VA=0065439E
c3_at 0x3385, 3, add esp, strict byte -4 ; VA=006543A1
c3_at 0x3388, 3, fstp dword [esp] ; VA=006543A4
c3_at 0x338b, 1, wait ; VA=006543A7
c3_at 0x338c, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006543A8
c3_at 0x338e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006543AA
c3_at 0x3390, 5, call near 0x7cc808 ; VA=006543AC
c3_at 0x3395, 3, and eax, strict byte 0x7f ; VA=006543B1
c3_at 0x3398, 3, mov edx, dword [byte ebp + 8] ; VA=006543B4
c3_at 0x339b, 3, cmp eax, dword [byte edx + 0x1c] ; VA=006543B7
c3_at 0x339e, 2, je short 0x6543c2 ; VA=006543BA
c3_at 0x33a0, 4, mov byte [byte ebp - 9], strict byte 0 ; VA=006543BC
c3_at 0x33a4, 2, jmp short 0x6543cc ; VA=006543C0
c3_at 0x33a6, 1, dec esi ; VA=006543C2
c3_at 0x33a7, 3, cmp esi, strict byte -1 ; VA=006543C3
c3_at 0x33aa, 6, jne near 0x65432f ; VA=006543C6
c3_at 0x33b0, 3, mov al, byte [byte ebp - 9] ; VA=006543CC
c3_at 0x33b3, 1, pop edi ; VA=006543CF
c3_at 0x33b4, 1, pop esi ; VA=006543D0
c3_at 0x33b5, 1, pop ebx ; VA=006543D1
c3_at 0x33b6, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006543D2
c3_at 0x33b8, 1, pop ebp ; VA=006543D4
c3_at 0x33b9, 1, ret ; VA=006543D5
opaque 0x33ba, 0x2537d6, 0x2
c3_at 0x33bc, 1, push ebp ; VA=006543D8
c3_at 0x33bd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006543D9
c3_at 0x33bf, 3, add esp, strict byte -0x1c ; VA=006543DB
c3_at 0x33c2, 1, push ebx ; VA=006543DE
c3_at 0x33c3, 1, push esi ; VA=006543DF
c3_at 0x33c4, 1, push edi ; VA=006543E0
c3_at 0x33c5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006543E1
c3_at 0x33c7, 3, mov dword [byte ebp - 0x1c], eax ; VA=006543E3
c3_at 0x33ca, 3, mov dword [byte ebp - 0x18], eax ; VA=006543E6
c3_at 0x33cd, 3, mov eax, dword [byte ebp + 0x28] ; VA=006543E9
c3_at 0x33d0, 5, call near 0x4058b0 ; VA=006543EC
c3_at 0x33d5, 3, mov eax, dword [byte ebp + 0x2c] ; VA=006543F1
c3_at 0x33d8, 5, call near 0x4058b0 ; VA=006543F4
c3_at 0x33dd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006543F9
c3_at 0x33df, 1, push ebp ; VA=006543FB
c3_at 0x33e0, 5, push strict dword 0x65467d ; VA=006543FC
c3_at 0x33e5, 3, push dword fs:[eax] ; VA=00654401
c3_at 0x33e8, 3, mov dword fs:[eax], esp ; VA=00654404
c3_at 0x33eb, 5, call near 0x705944 ; VA=00654407
c3_at 0x33f0, 3, mov edx, dword [byte ebp + 8] ; VA=0065440C
c3_at 0x33f3, 5, call near 0x706090 ; VA=0065440F
c3_at 0x33f8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00654414
c3_at 0x33fa, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00654416
c3_at 0x33fc, 6, je near 0x654655 ; VA=00654418
c3_at 0x3402, 7, mov dword [byte ebp - 0x10], strict dword 0xffffffff ; VA=0065441E
c3_at 0x3409, 6, mov eax, dword [dword esi + 0xa8] ; VA=00654425
c3_at 0x340f, 3, mov dword [byte ebp - 4], eax ; VA=0065442B
c3_at 0x3412, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065442E
c3_at 0x3414, 5, call near 0x7c7eac ; VA=00654430
c3_at 0x3419, 2, c3rr 0x84, al, al ; test al, al ; VA=00654435
c3_at 0x341b, 2, je short 0x6544af ; VA=00654437
c3_at 0x341d, 6, mov eax, dword [dword esi + 0x170] ; VA=00654439
c3_at 0x3423, 3, cmp eax, dword [byte ebp + 0x10] ; VA=0065443F
c3_at 0x3426, 2, jne short 0x6544af ; VA=00654442
c3_at 0x3428, 1, push ebp ; VA=00654444
c3_at 0x3429, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00654445
c3_at 0x342b, 3, mov edx, dword [byte ebp - 4] ; VA=00654447
c3_at 0x342e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065444A
c3_at 0x3430, 5, call near 0x6542cc ; VA=0065444C
c3_at 0x3435, 1, pop ecx ; VA=00654451
c3_at 0x3436, 2, c3rr 0x84, al, al ; test al, al ; VA=00654452
c3_at 0x3438, 2, je short 0x6544af ; VA=00654454
c3_at 0x343a, 6, mov ebx, dword [dword esi + 0xac] ; VA=00654456
c3_at 0x3440, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065445C
c3_at 0x3442, 2, je short 0x65447a ; VA=0065445E
c3_at 0x3444, 3, mov eax, dword [byte ebx + 0x18] ; VA=00654460
c3_at 0x3447, 3, mov edx, dword [byte ebp + 0x20] ; VA=00654463
c3_at 0x344a, 5, call near 0x8642f8 ; VA=00654466
c3_at 0x344f, 1, dec eax ; VA=0065446B
c3_at 0x3450, 3, mov edx, dword [byte ebx + 0x18] ; VA=0065446C
c3_at 0x3453, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=0065446F
c3_at 0x3455, 3, mov eax, dword [byte ebp + 0x20] ; VA=00654471
c3_at 0x3458, 1, xchg edx, eax ; VA=00654474
c3_at 0x3459, 5, call near 0x864350 ; VA=00654475
c3_at 0x345e, 3, mov eax, dword [byte ebp + 0x24] ; VA=0065447A
c3_at 0x3461, 6, mov dword [dword esi + 0x170], eax ; VA=0065447D
c3_at 0x3467, 6, mov eax, dword [dword esi + 0xc8] ; VA=00654483
c3_at 0x346d, 3, mov eax, dword [byte eax + 0x28] ; VA=00654489
c3_at 0x3470, 3, mov eax, dword [byte eax + 0x10] ; VA=0065448C
c3_at 0x3473, 3, mov edx, dword [byte ebp + 0x2c] ; VA=0065448F
c3_at 0x3476, 5, call near 0x863c3c ; VA=00654492
c3_at 0x347b, 3, mov dword [byte ebp - 0xc], eax ; VA=00654497
c3_at 0x347e, 4, cmp dword [byte ebp - 0xc], strict byte -1 ; VA=0065449A
c3_at 0x3482, 2, je short 0x6544af ; VA=0065449E
c3_at 0x3484, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006544A0
c3_at 0x3486, 5, call near 0x7c32ec ; VA=006544A2
c3_at 0x348b, 3, mov edx, dword [byte ebp - 0xc] ; VA=006544A7
c3_at 0x348e, 5, call near 0x863934 ; VA=006544AA
c3_at 0x3493, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006544AF
c3_at 0x3495, 5, call near 0x7ce3c0 ; VA=006544B1
c3_at 0x349a, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006544B6
c3_at 0x349c, 1, dec edi ; VA=006544B8
c3_at 0x349d, 3, cmp edi, strict byte 0 ; VA=006544B9
c3_at 0x34a0, 6, jl near 0x654655 ; VA=006544BC
c3_at 0x34a6, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006544C2
c3_at 0x34a8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006544C4
c3_at 0x34aa, 5, call near 0x7ce3cc ; VA=006544C6
c3_at 0x34af, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006544CB
c3_at 0x34b1, 6, mov eax, dword [dword ebx + 0xa8] ; VA=006544CD
c3_at 0x34b7, 3, mov dword [byte ebp - 0x14], eax ; VA=006544D3
c3_at 0x34ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006544D6
c3_at 0x34bc, 5, call near 0x7c7eac ; VA=006544D8
c3_at 0x34c1, 2, c3rr 0x84, al, al ; test al, al ; VA=006544DD
c3_at 0x34c3, 6, je near 0x65464b ; VA=006544DF
c3_at 0x34c9, 6, mov eax, dword [dword ebx + 0x170] ; VA=006544E5
c3_at 0x34cf, 3, cmp eax, dword [byte ebp + 0x10] ; VA=006544EB
c3_at 0x34d2, 6, jne near 0x65464b ; VA=006544EE
c3_at 0x34d8, 3, mov eax, dword [byte ebp - 4] ; VA=006544F4
c3_at 0x34db, 3, cmp eax, dword [byte ebp - 0x14] ; VA=006544F7
c3_at 0x34de, 2, je short 0x65450f ; VA=006544FA
c3_at 0x34e0, 3, mov edx, dword [byte ebp - 0x14] ; VA=006544FC
c3_at 0x34e3, 3, mov eax, dword [byte ebp - 4] ; VA=006544FF
c3_at 0x34e6, 5, call near 0x78eb78 ; VA=00654502
c3_at 0x34eb, 2, c3rr 0x84, al, al ; test al, al ; VA=00654507
c3_at 0x34ed, 6, je near 0x65464b ; VA=00654509
c3_at 0x34f3, 3, fild dword [byte ebp + 0xc] ; VA=0065450F
c3_at 0x34f6, 3, add esp, strict byte -4 ; VA=00654512
c3_at 0x34f9, 3, fstp dword [esp] ; VA=00654515
c3_at 0x34fc, 1, wait ; VA=00654518
c3_at 0x34fd, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00654519
c3_at 0x34ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065451B
c3_at 0x3501, 5, call near 0x7cc808 ; VA=0065451D
c3_at 0x3506, 1, push eax ; VA=00654522
c3_at 0x3507, 6, mov eax, dword [dword ebx + 0xcc] ; VA=00654523
c3_at 0x350d, 5, call near 0x7d5d0c ; VA=00654529
c3_at 0x3512, 1, pop edx ; VA=0065452E
c3_at 0x3513, 2, db 0x3a,0xd0 ; VA=0065452F OPAQUE-INSTRUCTION: NASM selects another encoding; original bytes retained explicitly
c3_at 0x3515, 6, jne near 0x65464b ; VA=00654531
c3_at 0x351b, 1, push ebp ; VA=00654537
c3_at 0x351c, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=00654538
c3_at 0x351e, 3, mov edx, dword [byte ebp - 0x14] ; VA=0065453A
c3_at 0x3521, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065453D
c3_at 0x3523, 5, call near 0x6542cc ; VA=0065453F
c3_at 0x3528, 1, pop ecx ; VA=00654544
c3_at 0x3529, 2, c3rr 0x84, al, al ; test al, al ; VA=00654545
c3_at 0x352b, 6, je near 0x65464b ; VA=00654547
c3_at 0x3531, 6, mov eax, dword [dword ebx + 0xac] ; VA=0065454D
c3_at 0x3537, 3, mov dword [byte ebp - 8], eax ; VA=00654553
c3_at 0x353a, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=00654556
c3_at 0x353e, 2, je short 0x65457c ; VA=0065455A
c3_at 0x3540, 3, mov eax, dword [byte ebp - 8] ; VA=0065455C
c3_at 0x3543, 3, mov eax, dword [byte eax + 0x18] ; VA=0065455F
c3_at 0x3546, 3, mov edx, dword [byte ebp + 0x20] ; VA=00654562
c3_at 0x3549, 5, call near 0x8642f8 ; VA=00654565
c3_at 0x354e, 1, dec eax ; VA=0065456A
c3_at 0x354f, 3, mov edx, dword [byte ebp - 8] ; VA=0065456B
c3_at 0x3552, 3, mov edx, dword [byte edx + 0x18] ; VA=0065456E
c3_at 0x3555, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=00654571
c3_at 0x3557, 3, mov eax, dword [byte ebp + 0x20] ; VA=00654573
c3_at 0x355a, 1, xchg edx, eax ; VA=00654576
c3_at 0x355b, 5, call near 0x864350 ; VA=00654577
c3_at 0x3560, 3, mov eax, dword [byte ebp + 0x24] ; VA=0065457C
c3_at 0x3563, 6, mov dword [dword ebx + 0x170], eax ; VA=0065457F
c3_at 0x3569, 6, mov eax, dword [dword ebx + 0xcc] ; VA=00654585
c3_at 0x356f, 5, call near 0x7d1824 ; VA=0065458B
c3_at 0x3574, 2, c3rr 0x84, al, al ; test al, al ; VA=00654590
c3_at 0x3576, 2, je short 0x6545f2 ; VA=00654592
c3_at 0x3578, 3, lea ecx, [byte ebp - 0x18] ; VA=00654594
c3_at 0x357b, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00654597
c3_at 0x3581, 3, mov eax, dword [byte eax + 0x28] ; VA=0065459D
c3_at 0x3584, 3, mov eax, dword [byte eax + 0x10] ; VA=006545A0
c3_at 0x3587, 3, mov edx, dword [byte ebp - 0x10] ; VA=006545A3
c3_at 0x358a, 5, call near 0x863e74 ; VA=006545A6
c3_at 0x358f, 3, mov eax, dword [byte ebp - 0x18] ; VA=006545AB
c3_at 0x3592, 3, mov edx, dword [byte ebp + 0x28] ; VA=006545AE
c3_at 0x3595, 5, call near 0x40be30 ; VA=006545B1
c3_at 0x359a, 2, c3rr 0x84, al, al ; test al, al ; VA=006545B6
c3_at 0x359c, 2, je short 0x6545c9 ; VA=006545B8
c3_at 0x359e, 3, mov edx, dword [byte ebp - 0x10] ; VA=006545BA
c3_at 0x35a1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006545BD
c3_at 0x35a3, 5, call near 0x7ca4f8 ; VA=006545BF
c3_at 0x35a8, 5, jmp near 0x65464b ; VA=006545C4
c3_at 0x35ad, 6, mov eax, dword [dword ebx + 0xc8] ; VA=006545C9
c3_at 0x35b3, 3, mov eax, dword [byte eax + 0x28] ; VA=006545CF
c3_at 0x35b6, 3, mov eax, dword [byte eax + 0x10] ; VA=006545D2
c3_at 0x35b9, 3, mov edx, dword [byte ebp + 0x28] ; VA=006545D5
c3_at 0x35bc, 5, call near 0x863c3c ; VA=006545D8
c3_at 0x35c1, 3, mov dword [byte ebp - 0x10], eax ; VA=006545DD
c3_at 0x35c4, 4, cmp dword [byte ebp - 0x10], strict byte -1 ; VA=006545E0
c3_at 0x35c8, 2, je short 0x65464b ; VA=006545E4
c3_at 0x35ca, 3, mov edx, dword [byte ebp - 0x10] ; VA=006545E6
c3_at 0x35cd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006545E9
c3_at 0x35cf, 5, call near 0x7ca4f8 ; VA=006545EB
c3_at 0x35d4, 2, jmp short 0x65464b ; VA=006545F0
c3_at 0x35d6, 3, lea ecx, [byte ebp - 0x1c] ; VA=006545F2
c3_at 0x35d9, 6, mov eax, dword [dword ebx + 0xc8] ; VA=006545F5
c3_at 0x35df, 3, mov eax, dword [byte eax + 0x28] ; VA=006545FB
c3_at 0x35e2, 3, mov eax, dword [byte eax + 0x10] ; VA=006545FE
c3_at 0x35e5, 3, mov edx, dword [byte ebp - 0xc] ; VA=00654601
c3_at 0x35e8, 5, call near 0x863e74 ; VA=00654604
c3_at 0x35ed, 3, mov eax, dword [byte ebp - 0x1c] ; VA=00654609
c3_at 0x35f0, 3, mov edx, dword [byte ebp + 0x2c] ; VA=0065460C
c3_at 0x35f3, 5, call near 0x40be30 ; VA=0065460F
c3_at 0x35f8, 2, c3rr 0x84, al, al ; test al, al ; VA=00654614
c3_at 0x35fa, 2, je short 0x654624 ; VA=00654616
c3_at 0x35fc, 3, mov edx, dword [byte ebp - 0xc] ; VA=00654618
c3_at 0x35ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065461B
c3_at 0x3601, 5, call near 0x7ca4f8 ; VA=0065461D
c3_at 0x3606, 2, jmp short 0x65464b ; VA=00654622
c3_at 0x3608, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00654624
c3_at 0x360e, 3, mov eax, dword [byte eax + 0x28] ; VA=0065462A
c3_at 0x3611, 3, mov eax, dword [byte eax + 0x10] ; VA=0065462D
c3_at 0x3614, 3, mov edx, dword [byte ebp + 0x2c] ; VA=00654630
c3_at 0x3617, 5, call near 0x863c3c ; VA=00654633
c3_at 0x361c, 3, mov dword [byte ebp - 0xc], eax ; VA=00654638
c3_at 0x361f, 4, cmp dword [byte ebp - 0xc], strict byte -1 ; VA=0065463B
c3_at 0x3623, 2, je short 0x65464b ; VA=0065463F
c3_at 0x3625, 3, mov edx, dword [byte ebp - 0xc] ; VA=00654641
c3_at 0x3628, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654644
c3_at 0x362a, 5, call near 0x7ca4f8 ; VA=00654646
c3_at 0x362f, 1, dec edi ; VA=0065464B
c3_at 0x3630, 3, cmp edi, strict byte -1 ; VA=0065464C
c3_at 0x3633, 6, jne near 0x6544c2 ; VA=0065464F
c3_at 0x3639, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00654655
c3_at 0x363b, 1, pop edx ; VA=00654657
c3_at 0x363c, 1, pop ecx ; VA=00654658
c3_at 0x363d, 1, pop ecx ; VA=00654659
c3_at 0x363e, 3, mov dword fs:[eax], edx ; VA=0065465A
c3_at 0x3641, 5, push strict dword 0x654684 ; VA=0065465D
c3_at 0x3646, 3, lea eax, [byte ebp - 0x1c] ; VA=00654662
c3_at 0x3649, 5, mov edx, strict dword 2 ; VA=00654665
c3_at 0x364e, 5, call near 0x405424 ; VA=0065466A
c3_at 0x3653, 3, lea eax, [byte ebp + 0x28] ; VA=0065466F
c3_at 0x3656, 5, mov edx, strict dword 2 ; VA=00654672
c3_at 0x365b, 5, call near 0x405424 ; VA=00654677
c3_at 0x3660, 1, ret ; VA=0065467C
opaque 0x3661, 0x253a7d, 0x13
c3_at 0x3674, 1, push ebp ; VA=00654690
c3_at 0x3675, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00654691
c3_at 0x3677, 3, add esp, strict byte -0x14 ; VA=00654693
c3_at 0x367a, 1, push ebx ; VA=00654696
c3_at 0x367b, 1, push esi ; VA=00654697
c3_at 0x367c, 1, push edi ; VA=00654698
c3_at 0x367d, 5, call near 0x705944 ; VA=00654699
c3_at 0x3682, 3, mov edx, dword [byte ebp + 8] ; VA=0065469E
c3_at 0x3685, 5, call near 0x706090 ; VA=006546A1
c3_at 0x368a, 3, mov dword [byte ebp - 8], eax ; VA=006546A6
c3_at 0x368d, 5, call near 0x705944 ; VA=006546A9
c3_at 0x3692, 3, mov edx, dword [byte ebp + 0xc] ; VA=006546AE
c3_at 0x3695, 5, call near 0x706090 ; VA=006546B1
c3_at 0x369a, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006546B6
c3_at 0x369c, 7, mov dword [byte ebp - 4], strict dword 1 ; VA=006546B8
c3_at 0x36a3, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=006546BF
c3_at 0x36a7, 6, je near 0x6547a0 ; VA=006546C3
c3_at 0x36ad, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006546C9
c3_at 0x36af, 6, je near 0x6547a0 ; VA=006546CB
c3_at 0x36b5, 6, mov eax, dword [dword esi + 0xa8] ; VA=006546D1
c3_at 0x36bb, 3, mov dword [byte ebp - 0xc], eax ; VA=006546D7
c3_at 0x36be, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006546DA
c3_at 0x36c0, 5, call near 0x7ce3c0 ; VA=006546DC
c3_at 0x36c5, 3, cmp eax, dword [byte ebp + 0x14] ; VA=006546E1
c3_at 0x36c8, 6, jle near 0x6547a0 ; VA=006546E4
c3_at 0x36ce, 6, mov eax, dword [dword esi + 0xcc] ; VA=006546EA
c3_at 0x36d4, 5, call near 0x7d5d0c ; VA=006546F0
c3_at 0x36d9, 3, and eax, strict byte 0x7f ; VA=006546F5
c3_at 0x36dc, 3, mov dword [byte ebp - 0x10], eax ; VA=006546F8
c3_at 0x36df, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006546FB
c3_at 0x36e1, 5, call near 0x7ce3c0 ; VA=006546FD
c3_at 0x36e6, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00654702
c3_at 0x36e8, 1, dec edi ; VA=00654704
c3_at 0x36e9, 3, cmp edi, strict byte 0 ; VA=00654705
c3_at 0x36ec, 6, jl near 0x6547a0 ; VA=00654708
c3_at 0x36f2, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0065470E
c3_at 0x36f4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654710
c3_at 0x36f6, 5, call near 0x7ce3cc ; VA=00654712
c3_at 0x36fb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00654717
c3_at 0x36fd, 6, mov eax, dword [dword ebx + 0xa8] ; VA=00654719
c3_at 0x3703, 3, mov dword [byte ebp - 0x14], eax ; VA=0065471F
c3_at 0x3706, 3, cmp ebx, dword [byte ebp - 8] ; VA=00654722
c3_at 0x3709, 2, je short 0x654796 ; VA=00654725
c3_at 0x370b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654727
c3_at 0x370d, 5, call near 0x7c7eac ; VA=00654729
c3_at 0x3712, 2, c3rr 0x84, al, al ; test al, al ; VA=0065472E
c3_at 0x3714, 2, je short 0x654796 ; VA=00654730
c3_at 0x3716, 6, mov eax, dword [dword ebx + 0xcc] ; VA=00654732
c3_at 0x371c, 5, call near 0x7d1824 ; VA=00654738
c3_at 0x3721, 3, cmp al, byte [byte ebp + 0x18] ; VA=0065473D
c3_at 0x3724, 2, jne short 0x654796 ; VA=00654740
c3_at 0x3726, 3, mov eax, dword [byte ebp - 0x14] ; VA=00654742
c3_at 0x3729, 3, cmp eax, dword [byte ebp - 0xc] ; VA=00654745
c3_at 0x372c, 2, je short 0x654759 ; VA=00654748
c3_at 0x372e, 3, mov edx, dword [byte ebp - 0x14] ; VA=0065474A
c3_at 0x3731, 3, mov eax, dword [byte ebp - 0xc] ; VA=0065474D
c3_at 0x3734, 5, call near 0x78eb78 ; VA=00654750
c3_at 0x3739, 2, c3rr 0x84, al, al ; test al, al ; VA=00654755
c3_at 0x373b, 2, je short 0x654796 ; VA=00654757
c3_at 0x373d, 3, fild dword [byte ebp + 0x10] ; VA=00654759
c3_at 0x3740, 3, add esp, strict byte -4 ; VA=0065475C
c3_at 0x3743, 3, fstp dword [esp] ; VA=0065475F
c3_at 0x3746, 1, wait ; VA=00654762
c3_at 0x3747, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00654763
c3_at 0x3749, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654765
c3_at 0x374b, 5, call near 0x7cc808 ; VA=00654767
c3_at 0x3750, 3, and eax, strict byte 0x7f ; VA=0065476C
c3_at 0x3753, 3, cmp eax, dword [byte ebp - 0x10] ; VA=0065476F
c3_at 0x3756, 2, jne short 0x654796 ; VA=00654772
c3_at 0x3758, 3, fild dword [byte ebp + 0x10] ; VA=00654774
c3_at 0x375b, 3, add esp, strict byte -4 ; VA=00654777
c3_at 0x375e, 3, fstp dword [esp] ; VA=0065477A
c3_at 0x3761, 1, wait ; VA=0065477D
c3_at 0x3762, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0065477E
c3_at 0x3764, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654780
c3_at 0x3766, 5, call near 0x7cc808 ; VA=00654782
c3_at 0x376b, 3, and eax, strict byte 0x7f ; VA=00654787
c3_at 0x376e, 3, cmp eax, dword [byte ebp + 0x1c] ; VA=0065478A
c3_at 0x3771, 2, je short 0x654796 ; VA=0065478D
c3_at 0x3773, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065478F
c3_at 0x3775, 3, mov dword [byte ebp - 4], eax ; VA=00654791
c3_at 0x3778, 2, jmp short 0x6547a0 ; VA=00654794
c3_at 0x377a, 1, dec edi ; VA=00654796
c3_at 0x377b, 3, cmp edi, strict byte -1 ; VA=00654797
c3_at 0x377e, 6, jne near 0x65470e ; VA=0065479A
c3_at 0x3784, 3, mov eax, dword [byte ebp - 4] ; VA=006547A0
c3_at 0x3787, 1, pop edi ; VA=006547A3
c3_at 0x3788, 1, pop esi ; VA=006547A4
c3_at 0x3789, 1, pop ebx ; VA=006547A5
c3_at 0x378a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006547A6
c3_at 0x378c, 1, pop ebp ; VA=006547A8
c3_at 0x378d, 3, ret 0x18 ; VA=006547A9
c3_at 0x3790, 1, push ebp ; VA=006547AC
c3_at 0x3791, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006547AD
c3_at 0x3793, 3, add esp, strict byte -0xc ; VA=006547AF
c3_at 0x3796, 1, push ebx ; VA=006547B2
c3_at 0x3797, 1, push esi ; VA=006547B3
c3_at 0x3798, 1, push edi ; VA=006547B4
c3_at 0x3799, 5, call near 0x705944 ; VA=006547B5
c3_at 0x379e, 3, mov edx, dword [byte ebp + 8] ; VA=006547BA
c3_at 0x37a1, 5, call near 0x706090 ; VA=006547BD
c3_at 0x37a6, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006547C2
c3_at 0x37a8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006547C4
c3_at 0x37aa, 3, mov dword [byte ebp - 4], eax ; VA=006547C6
c3_at 0x37ad, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006547C9
c3_at 0x37af, 2, je short 0x654845 ; VA=006547CB
c3_at 0x37b1, 6, mov eax, dword [dword edi + 0xa8] ; VA=006547CD
c3_at 0x37b7, 3, mov dword [byte ebp - 0xc], eax ; VA=006547D3
c3_at 0x37ba, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006547D6
c3_at 0x37bc, 5, call near 0x7ce3c0 ; VA=006547D8
c3_at 0x37c1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006547DD
c3_at 0x37c3, 1, dec ebx ; VA=006547DF
c3_at 0x37c4, 3, cmp ebx, strict byte 0 ; VA=006547E0
c3_at 0x37c7, 2, jl short 0x654845 ; VA=006547E3
c3_at 0x37c9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006547E5
c3_at 0x37cb, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006547E7
c3_at 0x37cd, 5, call near 0x7ce3cc ; VA=006547E9
c3_at 0x37d2, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006547EE
c3_at 0x37d4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006547F0
c3_at 0x37d6, 5, call near 0x7c7eac ; VA=006547F2
c3_at 0x37db, 2, c3rr 0x84, al, al ; test al, al ; VA=006547F7
c3_at 0x37dd, 2, je short 0x65483f ; VA=006547F9
c3_at 0x37df, 6, mov eax, dword [dword esi + 0xa8] ; VA=006547FB
c3_at 0x37e5, 3, mov dword [byte ebp - 8], eax ; VA=00654801
c3_at 0x37e8, 3, mov edx, dword [byte ebp - 8] ; VA=00654804
c3_at 0x37eb, 3, mov eax, dword [byte ebp - 0xc] ; VA=00654807
c3_at 0x37ee, 5, call near 0x78ebd8 ; VA=0065480A
c3_at 0x37f3, 2, c3rr 0x84, al, al ; test al, al ; VA=0065480F
c3_at 0x37f5, 2, je short 0x65483f ; VA=00654811
c3_at 0x37f7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654813
c3_at 0x37f9, 5, call near 0x7c32ec ; VA=00654815
c3_at 0x37fe, 3, mov edx, dword [byte ebp + 0xc] ; VA=0065481A
c3_at 0x3801, 5, call near 0x8642f8 ; VA=0065481D
c3_at 0x3806, 3, cmp eax, dword [byte ebp + 0x10] ; VA=00654822
c3_at 0x3809, 2, jne short 0x65483a ; VA=00654825
c3_at 0x380b, 3, cmp eax, dword [byte ebp + 0x14] ; VA=00654827
c3_at 0x380e, 2, jne short 0x65483f ; VA=0065482A
c3_at 0x3810, 6, mov eax, dword [dword esi + 0x188] ; VA=0065482C
c3_at 0x3816, 3, and eax, dword [byte ebp + 0x18] ; VA=00654832
c3_at 0x3819, 3, cmp eax, dword [byte ebp + 0x1c] ; VA=00654835
c3_at 0x381c, 2, jg short 0x65483f ; VA=00654838
c3_at 0x381e, 3, mov dword [byte ebp - 4], esi ; VA=0065483A
c3_at 0x3821, 2, jmp short 0x654845 ; VA=0065483D
c3_at 0x3823, 1, dec ebx ; VA=0065483F
c3_at 0x3824, 3, cmp ebx, strict byte -1 ; VA=00654840
c3_at 0x3827, 2, jne short 0x6547e5 ; VA=00654843
c3_at 0x3829, 3, mov eax, dword [byte ebp - 4] ; VA=00654845
c3_at 0x382c, 1, pop edi ; VA=00654848
c3_at 0x382d, 1, pop esi ; VA=00654849
c3_at 0x382e, 1, pop ebx ; VA=0065484A
c3_at 0x382f, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0065484B
c3_at 0x3831, 1, pop ebp ; VA=0065484D
c3_at 0x3832, 3, ret 0x18 ; VA=0065484E
opaque 0x3835, 0x253c51, 0x3
c3_at 0x3838, 1, push ebp ; VA=00654854
c3_at 0x3839, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00654855
c3_at 0x383b, 1, push ebx ; VA=00654857
c3_at 0x383c, 1, push esi ; VA=00654858
c3_at 0x383d, 1, push edi ; VA=00654859
c3_at 0x383e, 5, call near 0x705944 ; VA=0065485A
c3_at 0x3843, 5, call near 0x705d48 ; VA=0065485F
c3_at 0x3848, 2, c3rr 0x84, al, al ; test al, al ; VA=00654864
c3_at 0x384a, 6, je near 0x65498a ; VA=00654866
c3_at 0x3850, 5, call near 0x705944 ; VA=0065486C
c3_at 0x3855, 5, call near 0x705d38 ; VA=00654871
c3_at 0x385a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00654876
c3_at 0x385c, 6, mov esi, dword [dword ebx + 0x188] ; VA=00654878
c3_at 0x3862, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065487E
c3_at 0x3864, 5, call near 0x7c7eac ; VA=00654880
c3_at 0x3869, 2, c3rr 0x84, al, al ; test al, al ; VA=00654885
c3_at 0x386b, 6, je near 0x654975 ; VA=00654887
c3_at 0x3871, 6, mov edi, dword [dword ebx + 0x170] ; VA=0065488D
c3_at 0x3877, 3, cmp edi, strict byte 1 ; VA=00654893
c3_at 0x387a, 6, jle near 0x65498a ; VA=00654896
c3_at 0x3880, 3, mov edx, dword [byte ebp + 8] ; VA=0065489C
c3_at 0x3883, 2, not edx ; VA=0065489F
c3_at 0x3885, 2, c3rr 0x23, edx, esi ; and edx, esi ; VA=006548A1
c3_at 0x3887, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006548A3
c3_at 0x3889, 5, call near 0x7cee7c ; VA=006548A5
c3_at 0x388e, 3, sub edi, strict byte 2 ; VA=006548AA
c3_at 0x3891, 2, je short 0x65491b ; VA=006548AD
c3_at 0x3893, 1, dec edi ; VA=006548AF
c3_at 0x3894, 2, je short 0x6548ba ; VA=006548B0
c3_at 0x3896, 1, dec edi ; VA=006548B2
c3_at 0x3897, 2, je short 0x6548cf ; VA=006548B3
c3_at 0x3899, 5, jmp near 0x654953 ; VA=006548B5
c3_at 0x389e, 5, call near 0x705944 ; VA=006548BA
c3_at 0x38a3, 3, mov eax, dword [byte eax + 0x50] ; VA=006548BF
c3_at 0x38a6, 3, mov edx, dword [byte ebp + 0x10] ; VA=006548C2
c3_at 0x38a9, 5, call near 0x8638e0 ; VA=006548C5
c3_at 0x38ae, 5, jmp near 0x654953 ; VA=006548CA
c3_at 0x38b3, 6, mov esi, dword [dword ebx + 0xb0] ; VA=006548CF
c3_at 0x38b9, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006548D5
c3_at 0x38bb, 6, mov edx, dword [dword 0x7c3160] ; VA=006548D7
c3_at 0x38c1, 5, call near 0x40470c ; VA=006548DD
c3_at 0x38c6, 2, c3rr 0x84, al, al ; test al, al ; VA=006548E2
c3_at 0x38c8, 2, jne short 0x6548e8 ; VA=006548E4
c3_at 0x38ca, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006548E6
c3_at 0x38cc, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006548E8
c3_at 0x38ce, 2, je short 0x654909 ; VA=006548EA
c3_at 0x38d0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006548EC
c3_at 0x38d2, 5, call near 0x7c7eac ; VA=006548EE
c3_at 0x38d7, 2, c3rr 0x84, al, al ; test al, al ; VA=006548F3
c3_at 0x38d9, 2, je short 0x654909 ; VA=006548F5
c3_at 0x38db, 5, call near 0x705944 ; VA=006548F7
c3_at 0x38e0, 3, mov eax, dword [byte eax + 0x50] ; VA=006548FC
c3_at 0x38e3, 3, mov edx, dword [byte ebp + 0x14] ; VA=006548FF
c3_at 0x38e6, 5, call near 0x8638e0 ; VA=00654902
c3_at 0x38eb, 2, jmp short 0x654953 ; VA=00654907
c3_at 0x38ed, 5, call near 0x705944 ; VA=00654909
c3_at 0x38f2, 3, mov eax, dword [byte eax + 0x50] ; VA=0065490E
c3_at 0x38f5, 3, mov edx, dword [byte ebp + 0x10] ; VA=00654911
c3_at 0x38f8, 5, call near 0x8638e0 ; VA=00654914
c3_at 0x38fd, 2, jmp short 0x654953 ; VA=00654919
c3_at 0x38ff, 6, mov esi, dword [dword ebx + 0xb0] ; VA=0065491B
c3_at 0x3905, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654921
c3_at 0x3907, 6, mov edx, dword [dword 0x7c3160] ; VA=00654923
c3_at 0x390d, 5, call near 0x40470c ; VA=00654929
c3_at 0x3912, 2, c3rr 0x84, al, al ; test al, al ; VA=0065492E
c3_at 0x3914, 2, jne short 0x654934 ; VA=00654930
c3_at 0x3916, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00654932
c3_at 0x3918, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00654934
c3_at 0x391a, 2, je short 0x654943 ; VA=00654936
c3_at 0x391c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654938
c3_at 0x391e, 5, call near 0x7c7eac ; VA=0065493A
c3_at 0x3923, 2, c3rr 0x84, al, al ; test al, al ; VA=0065493F
c3_at 0x3925, 2, jne short 0x654953 ; VA=00654941
c3_at 0x3927, 5, call near 0x705944 ; VA=00654943
c3_at 0x392c, 3, mov eax, dword [byte eax + 0x50] ; VA=00654948
c3_at 0x392f, 3, mov edx, dword [byte ebp + 0x10] ; VA=0065494B
c3_at 0x3932, 5, call near 0x8638e0 ; VA=0065494E
c3_at 0x3937, 6, mov esi, dword [dword ebx + 0xd4] ; VA=00654953
c3_at 0x393d, 4, test byte [byte esi + 4], strict byte 2 ; VA=00654959
c3_at 0x3941, 2, je short 0x65498a ; VA=0065495D
c3_at 0x3943, 6, mov eax, dword [dword ebx + 0xd4] ; VA=0065495F
c3_at 0x3949, 6, mov dl, byte [dword 0x654994] ; VA=00654965
c3_at 0x394f, 2, not edx ; VA=0065496B
c3_at 0x3951, 3, and dl, byte [byte eax + 4] ; VA=0065496D
c3_at 0x3954, 3, mov byte [byte esi + 4], dl ; VA=00654970
c3_at 0x3957, 2, jmp short 0x65498a ; VA=00654973
c3_at 0x3959, 3, test dword [byte ebp + 0xc], esi ; VA=00654975
c3_at 0x395c, 2, je short 0x65498a ; VA=00654978
c3_at 0x395e, 5, call near 0x705944 ; VA=0065497A
c3_at 0x3963, 3, mov eax, dword [byte eax + 0x50] ; VA=0065497F
c3_at 0x3966, 3, mov edx, dword [byte ebp + 0x18] ; VA=00654982
c3_at 0x3969, 5, call near 0x8638e0 ; VA=00654985
c3_at 0x396e, 1, pop edi ; VA=0065498A
c3_at 0x396f, 1, pop esi ; VA=0065498B
c3_at 0x3970, 1, pop ebx ; VA=0065498C
c3_at 0x3971, 1, pop ebp ; VA=0065498D
c3_at 0x3972, 3, ret 0x14 ; VA=0065498E
    dw C3AlignZero30 ; zero alignment before literal Bytes 02 read by Pascal 0x654854+275 (game-template-bodies-71-20261123)
    db C3AlignZero30 ; zero alignment before literal Bytes 02 read by Pascal 0x654854+275 (game-template-bodies-71-20261123)
opaque 0x3978, 0x253d94, 0x1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00654854 before sub_00654998
c3_at 0x397c, 1, push ebp ; VA=00654998
c3_at 0x397d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00654999
c3_at 0x397f, 1, push ebx ; VA=0065499B
c3_at 0x3980, 1, push esi ; VA=0065499C
c3_at 0x3981, 1, push edi ; VA=0065499D
c3_at 0x3982, 5, call near 0x705944 ; VA=0065499E
c3_at 0x3987, 5, call near 0x705d48 ; VA=006549A3
c3_at 0x398c, 2, c3rr 0x84, al, al ; test al, al ; VA=006549A8
c3_at 0x398e, 6, je near 0x654b14 ; VA=006549AA
c3_at 0x3994, 5, call near 0x705944 ; VA=006549B0
c3_at 0x3999, 5, call near 0x705d38 ; VA=006549B5
c3_at 0x399e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006549BA
c3_at 0x39a0, 6, mov esi, dword [dword ebx + 0x188] ; VA=006549BC
c3_at 0x39a6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006549C2
c3_at 0x39a8, 5, call near 0x7c7eac ; VA=006549C4
c3_at 0x39ad, 2, c3rr 0x84, al, al ; test al, al ; VA=006549C9
c3_at 0x39af, 6, je near 0x654aff ; VA=006549CB
c3_at 0x39b5, 6, mov edi, dword [dword ebx + 0x170] ; VA=006549D1
c3_at 0x39bb, 3, cmp edi, strict byte 1 ; VA=006549D7
c3_at 0x39be, 6, jle near 0x654ab9 ; VA=006549DA
c3_at 0x39c4, 3, mov edx, dword [byte ebp + 8] ; VA=006549E0
c3_at 0x39c7, 2, not edx ; VA=006549E3
c3_at 0x39c9, 2, c3rr 0x23, edx, esi ; and edx, esi ; VA=006549E5
c3_at 0x39cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006549E7
c3_at 0x39cd, 5, call near 0x7cee7c ; VA=006549E9
c3_at 0x39d2, 3, sub edi, strict byte 2 ; VA=006549EE
c3_at 0x39d5, 2, je short 0x654a5f ; VA=006549F1
c3_at 0x39d7, 1, dec edi ; VA=006549F3
c3_at 0x39d8, 2, je short 0x6549fe ; VA=006549F4
c3_at 0x39da, 1, dec edi ; VA=006549F6
c3_at 0x39db, 2, je short 0x654a13 ; VA=006549F7
c3_at 0x39dd, 5, jmp near 0x654a97 ; VA=006549F9
c3_at 0x39e2, 5, call near 0x705944 ; VA=006549FE
c3_at 0x39e7, 3, mov eax, dword [byte eax + 0x50] ; VA=00654A03
c3_at 0x39ea, 3, mov edx, dword [byte ebp + 0x14] ; VA=00654A06
c3_at 0x39ed, 5, call near 0x8638e0 ; VA=00654A09
c3_at 0x39f2, 5, jmp near 0x654a97 ; VA=00654A0E
c3_at 0x39f7, 6, mov esi, dword [dword ebx + 0xb0] ; VA=00654A13
c3_at 0x39fd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654A19
c3_at 0x39ff, 6, mov edx, dword [dword 0x7c3160] ; VA=00654A1B
c3_at 0x3a05, 5, call near 0x40470c ; VA=00654A21
c3_at 0x3a0a, 2, c3rr 0x84, al, al ; test al, al ; VA=00654A26
c3_at 0x3a0c, 2, jne short 0x654a2c ; VA=00654A28
c3_at 0x3a0e, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00654A2A
c3_at 0x3a10, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00654A2C
c3_at 0x3a12, 2, je short 0x654a4d ; VA=00654A2E
c3_at 0x3a14, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654A30
c3_at 0x3a16, 5, call near 0x7c7eac ; VA=00654A32
c3_at 0x3a1b, 2, c3rr 0x84, al, al ; test al, al ; VA=00654A37
c3_at 0x3a1d, 2, je short 0x654a4d ; VA=00654A39
c3_at 0x3a1f, 5, call near 0x705944 ; VA=00654A3B
c3_at 0x3a24, 3, mov eax, dword [byte eax + 0x50] ; VA=00654A40
c3_at 0x3a27, 3, mov edx, dword [byte ebp + 0x18] ; VA=00654A43
c3_at 0x3a2a, 5, call near 0x8638e0 ; VA=00654A46
c3_at 0x3a2f, 2, jmp short 0x654a97 ; VA=00654A4B
c3_at 0x3a31, 5, call near 0x705944 ; VA=00654A4D
c3_at 0x3a36, 3, mov eax, dword [byte eax + 0x50] ; VA=00654A52
c3_at 0x3a39, 3, mov edx, dword [byte ebp + 0x14] ; VA=00654A55
c3_at 0x3a3c, 5, call near 0x8638e0 ; VA=00654A58
c3_at 0x3a41, 2, jmp short 0x654a97 ; VA=00654A5D
c3_at 0x3a43, 6, mov esi, dword [dword ebx + 0xb0] ; VA=00654A5F
c3_at 0x3a49, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654A65
c3_at 0x3a4b, 6, mov edx, dword [dword 0x7c3160] ; VA=00654A67
c3_at 0x3a51, 5, call near 0x40470c ; VA=00654A6D
c3_at 0x3a56, 2, c3rr 0x84, al, al ; test al, al ; VA=00654A72
c3_at 0x3a58, 2, jne short 0x654a78 ; VA=00654A74
c3_at 0x3a5a, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00654A76
c3_at 0x3a5c, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00654A78
c3_at 0x3a5e, 2, je short 0x654a87 ; VA=00654A7A
c3_at 0x3a60, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654A7C
c3_at 0x3a62, 5, call near 0x7c7eac ; VA=00654A7E
c3_at 0x3a67, 2, c3rr 0x84, al, al ; test al, al ; VA=00654A83
c3_at 0x3a69, 2, jne short 0x654a97 ; VA=00654A85
c3_at 0x3a6b, 5, call near 0x705944 ; VA=00654A87
c3_at 0x3a70, 3, mov eax, dword [byte eax + 0x50] ; VA=00654A8C
c3_at 0x3a73, 3, mov edx, dword [byte ebp + 0x14] ; VA=00654A8F
c3_at 0x3a76, 5, call near 0x8638e0 ; VA=00654A92
c3_at 0x3a7b, 6, mov esi, dword [dword ebx + 0xd4] ; VA=00654A97
c3_at 0x3a81, 4, test byte [byte esi + 4], strict byte 2 ; VA=00654A9D
c3_at 0x3a85, 2, je short 0x654b14 ; VA=00654AA1
c3_at 0x3a87, 6, mov eax, dword [dword ebx + 0xd4] ; VA=00654AA3
c3_at 0x3a8d, 6, mov dl, byte [dword 0x654b1c] ; VA=00654AA9
c3_at 0x3a93, 2, not edx ; VA=00654AAF
c3_at 0x3a95, 3, and dl, byte [byte eax + 4] ; VA=00654AB1
c3_at 0x3a98, 3, mov byte [byte esi + 4], dl ; VA=00654AB4
c3_at 0x3a9b, 2, jmp short 0x654b14 ; VA=00654AB7
c3_at 0x3a9d, 5, call near 0x705944 ; VA=00654AB9
c3_at 0x3aa2, 3, mov eax, dword [byte eax + 0x50] ; VA=00654ABE
c3_at 0x3aa5, 3, mov edx, dword [byte ebp + 0x10] ; VA=00654AC1
c3_at 0x3aa8, 5, call near 0x8642f8 ; VA=00654AC4
c3_at 0x3aad, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00654AC9
c3_at 0x3aaf, 2, je short 0x654b14 ; VA=00654ACB
c3_at 0x3ab1, 5, call near 0x705944 ; VA=00654ACD
c3_at 0x3ab6, 3, mov eax, dword [byte eax + 0x50] ; VA=00654AD2
c3_at 0x3ab9, 3, mov edx, dword [byte ebp + 0x20] ; VA=00654AD5
c3_at 0x3abc, 5, call near 0x8638e0 ; VA=00654AD8
c3_at 0x3ac1, 6, mov esi, dword [dword ebx + 0xd4] ; VA=00654ADD
c3_at 0x3ac7, 4, test byte [byte esi + 4], strict byte 2 ; VA=00654AE3
c3_at 0x3acb, 2, je short 0x654b14 ; VA=00654AE7
c3_at 0x3acd, 6, mov eax, dword [dword ebx + 0xd4] ; VA=00654AE9
c3_at 0x3ad3, 6, mov dl, byte [dword 0x654b1c] ; VA=00654AEF
c3_at 0x3ad9, 2, not edx ; VA=00654AF5
c3_at 0x3adb, 3, and dl, byte [byte eax + 4] ; VA=00654AF7
c3_at 0x3ade, 3, mov byte [byte esi + 4], dl ; VA=00654AFA
c3_at 0x3ae1, 2, jmp short 0x654b14 ; VA=00654AFD
c3_at 0x3ae3, 3, test dword [byte ebp + 0xc], esi ; VA=00654AFF
c3_at 0x3ae6, 2, je short 0x654b14 ; VA=00654B02
c3_at 0x3ae8, 5, call near 0x705944 ; VA=00654B04
c3_at 0x3aed, 3, mov eax, dword [byte eax + 0x50] ; VA=00654B09
c3_at 0x3af0, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00654B0C
c3_at 0x3af3, 5, call near 0x8638e0 ; VA=00654B0F
c3_at 0x3af8, 1, pop edi ; VA=00654B14
c3_at 0x3af9, 1, pop esi ; VA=00654B15
c3_at 0x3afa, 1, pop ebx ; VA=00654B16
c3_at 0x3afb, 1, pop ebp ; VA=00654B17
c3_at 0x3afc, 3, ret 0x1c ; VA=00654B18
    db C3AlignZero30 ; zero alignment before literal Bytes 02 read by Pascal 0x654998+275 (game-template-bodies-76-20261123)
opaque 0x3b00, 0x253f1c, 0x1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00654998 before sub_00654B20
c3_at 0x3b04, 1, push ebp ; VA=00654B20
c3_at 0x3b05, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00654B21
c3_at 0x3b07, 1, push ebx ; VA=00654B23
c3_at 0x3b08, 1, push esi ; VA=00654B24
c3_at 0x3b09, 5, call near 0x705944 ; VA=00654B25
c3_at 0x3b0e, 5, call near 0x705d48 ; VA=00654B2A
c3_at 0x3b13, 2, c3rr 0x84, al, al ; test al, al ; VA=00654B2F
c3_at 0x3b15, 6, je near 0x654c78 ; VA=00654B31
c3_at 0x3b1b, 5, call near 0x705944 ; VA=00654B37
c3_at 0x3b20, 5, call near 0x705d38 ; VA=00654B3C
c3_at 0x3b25, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00654B41
c3_at 0x3b27, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654B43
c3_at 0x3b29, 5, call near 0x7c7eac ; VA=00654B45
c3_at 0x3b2e, 2, c3rr 0x84, al, al ; test al, al ; VA=00654B4A
c3_at 0x3b30, 6, je near 0x654c78 ; VA=00654B4C
c3_at 0x3b36, 6, mov eax, dword [dword ebx + 0x188] ; VA=00654B52
c3_at 0x3b3c, 6, mov esi, dword [dword ebx + 0x170] ; VA=00654B58
c3_at 0x3b42, 3, cmp esi, strict byte 1 ; VA=00654B5E
c3_at 0x3b45, 6, jle near 0x654c40 ; VA=00654B61
c3_at 0x3b4b, 3, mov edx, dword [byte ebp + 8] ; VA=00654B67
c3_at 0x3b4e, 2, not edx ; VA=00654B6A
c3_at 0x3b50, 2, c3rr 0x23, edx, eax ; and edx, eax ; VA=00654B6C
c3_at 0x3b52, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654B6E
c3_at 0x3b54, 5, call near 0x7cee7c ; VA=00654B70
c3_at 0x3b59, 3, sub esi, strict byte 2 ; VA=00654B75
c3_at 0x3b5c, 2, je short 0x654be6 ; VA=00654B78
c3_at 0x3b5e, 1, dec esi ; VA=00654B7A
c3_at 0x3b5f, 2, je short 0x654b85 ; VA=00654B7B
c3_at 0x3b61, 1, dec esi ; VA=00654B7D
c3_at 0x3b62, 2, je short 0x654b9a ; VA=00654B7E
c3_at 0x3b64, 5, jmp near 0x654c1e ; VA=00654B80
c3_at 0x3b69, 5, call near 0x705944 ; VA=00654B85
c3_at 0x3b6e, 3, mov eax, dword [byte eax + 0x50] ; VA=00654B8A
c3_at 0x3b71, 3, mov edx, dword [byte ebp + 0x18] ; VA=00654B8D
c3_at 0x3b74, 5, call near 0x8638e0 ; VA=00654B90
c3_at 0x3b79, 5, jmp near 0x654c1e ; VA=00654B95
c3_at 0x3b7e, 6, mov esi, dword [dword ebx + 0xb0] ; VA=00654B9A
c3_at 0x3b84, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654BA0
c3_at 0x3b86, 6, mov edx, dword [dword 0x7c3160] ; VA=00654BA2
c3_at 0x3b8c, 5, call near 0x40470c ; VA=00654BA8
c3_at 0x3b91, 2, c3rr 0x84, al, al ; test al, al ; VA=00654BAD
c3_at 0x3b93, 2, jne short 0x654bb3 ; VA=00654BAF
c3_at 0x3b95, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00654BB1
c3_at 0x3b97, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00654BB3
c3_at 0x3b99, 2, je short 0x654bd4 ; VA=00654BB5
c3_at 0x3b9b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654BB7
c3_at 0x3b9d, 5, call near 0x7c7eac ; VA=00654BB9
c3_at 0x3ba2, 2, c3rr 0x84, al, al ; test al, al ; VA=00654BBE
c3_at 0x3ba4, 2, je short 0x654bd4 ; VA=00654BC0
c3_at 0x3ba6, 5, call near 0x705944 ; VA=00654BC2
c3_at 0x3bab, 3, mov eax, dword [byte eax + 0x50] ; VA=00654BC7
c3_at 0x3bae, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00654BCA
c3_at 0x3bb1, 5, call near 0x8638e0 ; VA=00654BCD
c3_at 0x3bb6, 2, jmp short 0x654c1e ; VA=00654BD2
c3_at 0x3bb8, 5, call near 0x705944 ; VA=00654BD4
c3_at 0x3bbd, 3, mov eax, dword [byte eax + 0x50] ; VA=00654BD9
c3_at 0x3bc0, 3, mov edx, dword [byte ebp + 0x18] ; VA=00654BDC
c3_at 0x3bc3, 5, call near 0x8638e0 ; VA=00654BDF
c3_at 0x3bc8, 2, jmp short 0x654c1e ; VA=00654BE4
c3_at 0x3bca, 6, mov esi, dword [dword ebx + 0xb0] ; VA=00654BE6
c3_at 0x3bd0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654BEC
c3_at 0x3bd2, 6, mov edx, dword [dword 0x7c3160] ; VA=00654BEE
c3_at 0x3bd8, 5, call near 0x40470c ; VA=00654BF4
c3_at 0x3bdd, 2, c3rr 0x84, al, al ; test al, al ; VA=00654BF9
c3_at 0x3bdf, 2, jne short 0x654bff ; VA=00654BFB
c3_at 0x3be1, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00654BFD
c3_at 0x3be3, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00654BFF
c3_at 0x3be5, 2, je short 0x654c0e ; VA=00654C01
c3_at 0x3be7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654C03
c3_at 0x3be9, 5, call near 0x7c7eac ; VA=00654C05
c3_at 0x3bee, 2, c3rr 0x84, al, al ; test al, al ; VA=00654C0A
c3_at 0x3bf0, 2, jne short 0x654c1e ; VA=00654C0C
c3_at 0x3bf2, 5, call near 0x705944 ; VA=00654C0E
c3_at 0x3bf7, 3, mov eax, dword [byte eax + 0x50] ; VA=00654C13
c3_at 0x3bfa, 3, mov edx, dword [byte ebp + 0x18] ; VA=00654C16
c3_at 0x3bfd, 5, call near 0x8638e0 ; VA=00654C19
c3_at 0x3c02, 6, mov esi, dword [dword ebx + 0xd4] ; VA=00654C1E
c3_at 0x3c08, 4, test byte [byte esi + 4], strict byte 2 ; VA=00654C24
c3_at 0x3c0c, 2, je short 0x654c78 ; VA=00654C28
c3_at 0x3c0e, 6, mov eax, dword [dword ebx + 0xd4] ; VA=00654C2A
c3_at 0x3c14, 6, mov dl, byte [dword 0x654c80] ; VA=00654C30
c3_at 0x3c1a, 2, not edx ; VA=00654C36
c3_at 0x3c1c, 3, and dl, byte [byte eax + 4] ; VA=00654C38
c3_at 0x3c1f, 3, mov byte [byte esi + 4], dl ; VA=00654C3B
c3_at 0x3c22, 2, jmp short 0x654c78 ; VA=00654C3E
c3_at 0x3c24, 3, mov edx, dword [byte ebp + 8] ; VA=00654C40
c3_at 0x3c27, 2, not edx ; VA=00654C43
c3_at 0x3c29, 2, c3rr 0x23, edx, eax ; and edx, eax ; VA=00654C45
c3_at 0x3c2b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654C47
c3_at 0x3c2d, 5, call near 0x7cee7c ; VA=00654C49
c3_at 0x3c32, 5, call near 0x705944 ; VA=00654C4E
c3_at 0x3c37, 3, mov eax, dword [byte eax + 0x50] ; VA=00654C53
c3_at 0x3c3a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00654C56
c3_at 0x3c3d, 5, call near 0x8642f8 ; VA=00654C59
c3_at 0x3c42, 3, cmp eax, dword [byte ebp + 0x10] ; VA=00654C5E
c3_at 0x3c45, 2, jl short 0x654c78 ; VA=00654C61
c3_at 0x3c47, 3, cmp eax, dword [byte ebp + 0x14] ; VA=00654C63
c3_at 0x3c4a, 2, jg short 0x654c78 ; VA=00654C66
c3_at 0x3c4c, 5, call near 0x705944 ; VA=00654C68
c3_at 0x3c51, 3, mov eax, dword [byte eax + 0x50] ; VA=00654C6D
c3_at 0x3c54, 3, mov edx, dword [byte ebp + 0x20] ; VA=00654C70
c3_at 0x3c57, 5, call near 0x8638e0 ; VA=00654C73
c3_at 0x3c5c, 1, pop esi ; VA=00654C78
c3_at 0x3c5d, 1, pop ebx ; VA=00654C79
c3_at 0x3c5e, 1, pop ebp ; VA=00654C7A
c3_at 0x3c5f, 3, ret 0x1c ; VA=00654C7B
    dw C3AlignZero30 ; zero alignment before literal Bytes 02 read by Pascal 0x654b20+274 (game-template-bodies-91-20261123)
opaque 0x3c64, 0x254080, 0x1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00654B20 before sub_00654C84
c3_at 0x3c68, 1, push ebp ; VA=00654C84
c3_at 0x3c69, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00654C85
c3_at 0x3c6b, 1, push ebx ; VA=00654C87
c3_at 0x3c6c, 1, push esi ; VA=00654C88
c3_at 0x3c6d, 5, call near 0x705944 ; VA=00654C89
c3_at 0x3c72, 5, call near 0x705d48 ; VA=00654C8E
c3_at 0x3c77, 2, c3rr 0x84, al, al ; test al, al ; VA=00654C93
c3_at 0x3c79, 6, je near 0x654e00 ; VA=00654C95
c3_at 0x3c7f, 5, call near 0x705944 ; VA=00654C9B
c3_at 0x3c84, 5, call near 0x705d38 ; VA=00654CA0
c3_at 0x3c89, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00654CA5
c3_at 0x3c8b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654CA7
c3_at 0x3c8d, 5, call near 0x7c7eac ; VA=00654CA9
c3_at 0x3c92, 2, c3rr 0x84, al, al ; test al, al ; VA=00654CAE
c3_at 0x3c94, 6, je near 0x654e00 ; VA=00654CB0
c3_at 0x3c9a, 6, mov eax, dword [dword ebx + 0x188] ; VA=00654CB6
c3_at 0x3ca0, 6, mov esi, dword [dword ebx + 0x170] ; VA=00654CBC
c3_at 0x3ca6, 3, cmp esi, strict byte 1 ; VA=00654CC2
c3_at 0x3ca9, 6, jle near 0x654da4 ; VA=00654CC5
c3_at 0x3caf, 3, mov edx, dword [byte ebp + 8] ; VA=00654CCB
c3_at 0x3cb2, 2, not edx ; VA=00654CCE
c3_at 0x3cb4, 2, c3rr 0x23, edx, eax ; and edx, eax ; VA=00654CD0
c3_at 0x3cb6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654CD2
c3_at 0x3cb8, 5, call near 0x7cee7c ; VA=00654CD4
c3_at 0x3cbd, 3, sub esi, strict byte 2 ; VA=00654CD9
c3_at 0x3cc0, 2, je short 0x654d4a ; VA=00654CDC
c3_at 0x3cc2, 1, dec esi ; VA=00654CDE
c3_at 0x3cc3, 2, je short 0x654ce9 ; VA=00654CDF
c3_at 0x3cc5, 1, dec esi ; VA=00654CE1
c3_at 0x3cc6, 2, je short 0x654cfe ; VA=00654CE2
c3_at 0x3cc8, 5, jmp near 0x654d82 ; VA=00654CE4
c3_at 0x3ccd, 5, call near 0x705944 ; VA=00654CE9
c3_at 0x3cd2, 3, mov eax, dword [byte eax + 0x50] ; VA=00654CEE
c3_at 0x3cd5, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00654CF1
c3_at 0x3cd8, 5, call near 0x8638e0 ; VA=00654CF4
c3_at 0x3cdd, 5, jmp near 0x654d82 ; VA=00654CF9
c3_at 0x3ce2, 6, mov esi, dword [dword ebx + 0xb0] ; VA=00654CFE
c3_at 0x3ce8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654D04
c3_at 0x3cea, 6, mov edx, dword [dword 0x7c3160] ; VA=00654D06
c3_at 0x3cf0, 5, call near 0x40470c ; VA=00654D0C
c3_at 0x3cf5, 2, c3rr 0x84, al, al ; test al, al ; VA=00654D11
c3_at 0x3cf7, 2, jne short 0x654d17 ; VA=00654D13
c3_at 0x3cf9, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00654D15
c3_at 0x3cfb, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00654D17
c3_at 0x3cfd, 2, je short 0x654d38 ; VA=00654D19
c3_at 0x3cff, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654D1B
c3_at 0x3d01, 5, call near 0x7c7eac ; VA=00654D1D
c3_at 0x3d06, 2, c3rr 0x84, al, al ; test al, al ; VA=00654D22
c3_at 0x3d08, 2, je short 0x654d38 ; VA=00654D24
c3_at 0x3d0a, 5, call near 0x705944 ; VA=00654D26
c3_at 0x3d0f, 3, mov eax, dword [byte eax + 0x50] ; VA=00654D2B
c3_at 0x3d12, 3, mov edx, dword [byte ebp + 0x20] ; VA=00654D2E
c3_at 0x3d15, 5, call near 0x8638e0 ; VA=00654D31
c3_at 0x3d1a, 2, jmp short 0x654d82 ; VA=00654D36
c3_at 0x3d1c, 5, call near 0x705944 ; VA=00654D38
c3_at 0x3d21, 3, mov eax, dword [byte eax + 0x50] ; VA=00654D3D
c3_at 0x3d24, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00654D40
c3_at 0x3d27, 5, call near 0x8638e0 ; VA=00654D43
c3_at 0x3d2c, 2, jmp short 0x654d82 ; VA=00654D48
c3_at 0x3d2e, 6, mov esi, dword [dword ebx + 0xb0] ; VA=00654D4A
c3_at 0x3d34, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654D50
c3_at 0x3d36, 6, mov edx, dword [dword 0x7c3160] ; VA=00654D52
c3_at 0x3d3c, 5, call near 0x40470c ; VA=00654D58
c3_at 0x3d41, 2, c3rr 0x84, al, al ; test al, al ; VA=00654D5D
c3_at 0x3d43, 2, jne short 0x654d63 ; VA=00654D5F
c3_at 0x3d45, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00654D61
c3_at 0x3d47, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00654D63
c3_at 0x3d49, 2, je short 0x654d72 ; VA=00654D65
c3_at 0x3d4b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654D67
c3_at 0x3d4d, 5, call near 0x7c7eac ; VA=00654D69
c3_at 0x3d52, 2, c3rr 0x84, al, al ; test al, al ; VA=00654D6E
c3_at 0x3d54, 2, jne short 0x654d82 ; VA=00654D70
c3_at 0x3d56, 5, call near 0x705944 ; VA=00654D72
c3_at 0x3d5b, 3, mov eax, dword [byte eax + 0x50] ; VA=00654D77
c3_at 0x3d5e, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00654D7A
c3_at 0x3d61, 5, call near 0x8638e0 ; VA=00654D7D
c3_at 0x3d66, 6, mov esi, dword [dword ebx + 0xd4] ; VA=00654D82
c3_at 0x3d6c, 4, test byte [byte esi + 4], strict byte 2 ; VA=00654D88
c3_at 0x3d70, 2, je short 0x654e00 ; VA=00654D8C
c3_at 0x3d72, 6, mov eax, dword [dword ebx + 0xd4] ; VA=00654D8E
c3_at 0x3d78, 6, mov dl, byte [dword 0x654e08] ; VA=00654D94
c3_at 0x3d7e, 2, not edx ; VA=00654D9A
c3_at 0x3d80, 3, and dl, byte [byte eax + 4] ; VA=00654D9C
c3_at 0x3d83, 3, mov byte [byte esi + 4], dl ; VA=00654D9F
c3_at 0x3d86, 2, jmp short 0x654e00 ; VA=00654DA2
c3_at 0x3d88, 3, mov edx, dword [byte ebp + 8] ; VA=00654DA4
c3_at 0x3d8b, 2, not edx ; VA=00654DA7
c3_at 0x3d8d, 2, c3rr 0x23, edx, eax ; and edx, eax ; VA=00654DA9
c3_at 0x3d8f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654DAB
c3_at 0x3d91, 5, call near 0x7cee7c ; VA=00654DAD
c3_at 0x3d96, 5, call near 0x705944 ; VA=00654DB2
c3_at 0x3d9b, 3, mov eax, dword [byte eax + 0x50] ; VA=00654DB7
c3_at 0x3d9e, 3, mov edx, dword [byte ebp + 0xc] ; VA=00654DBA
c3_at 0x3da1, 5, call near 0x8642f8 ; VA=00654DBD
c3_at 0x3da6, 3, cmp eax, dword [byte ebp + 0x14] ; VA=00654DC2
c3_at 0x3da9, 2, jl short 0x654ddc ; VA=00654DC5
c3_at 0x3dab, 3, cmp eax, dword [byte ebp + 0x18] ; VA=00654DC7
c3_at 0x3dae, 2, jg short 0x654ddc ; VA=00654DCA
c3_at 0x3db0, 5, call near 0x705944 ; VA=00654DCC
c3_at 0x3db5, 3, mov eax, dword [byte eax + 0x50] ; VA=00654DD1
c3_at 0x3db8, 3, mov edx, dword [byte ebp + 0x24] ; VA=00654DD4
c3_at 0x3dbb, 5, call near 0x8638e0 ; VA=00654DD7
c3_at 0x3dc0, 5, call near 0x705944 ; VA=00654DDC
c3_at 0x3dc5, 3, mov eax, dword [byte eax + 0x50] ; VA=00654DE1
c3_at 0x3dc8, 3, mov edx, dword [byte ebp + 0x10] ; VA=00654DE4
c3_at 0x3dcb, 5, call near 0x8642f8 ; VA=00654DE7
c3_at 0x3dd0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00654DEC
c3_at 0x3dd2, 2, je short 0x654e00 ; VA=00654DEE
c3_at 0x3dd4, 5, call near 0x705944 ; VA=00654DF0
c3_at 0x3dd9, 3, mov eax, dword [byte eax + 0x50] ; VA=00654DF5
c3_at 0x3ddc, 3, mov edx, dword [byte ebp + 0x28] ; VA=00654DF8
c3_at 0x3ddf, 5, call near 0x8638e0 ; VA=00654DFB
c3_at 0x3de4, 1, pop esi ; VA=00654E00
c3_at 0x3de5, 1, pop ebx ; VA=00654E01
c3_at 0x3de6, 1, pop ebp ; VA=00654E02
c3_at 0x3de7, 3, ret 0x24 ; VA=00654E03
    dw C3AlignZero30 ; zero alignment before literal Bytes 02 read by Pascal 0x654c84+274 (game-template-bodies-72-20261123)
opaque 0x3dec, 0x254208, 0x1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00654C84 before CreatePoolGameObjectHandle
c3_at 0x3df0, 1, push ebp ; VA=00654E0C
c3_at 0x3df1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00654E0D
c3_at 0x3df3, 3, add esp, strict byte -0xc ; VA=00654E0F
c3_at 0x3df6, 1, push ebx ; VA=00654E12
c3_at 0x3df7, 1, push esi ; VA=00654E13
c3_at 0x3df8, 1, push edi ; VA=00654E14
c3_at 0x3df9, 3, mov edi, dword [byte ebp + 0xc] ; VA=00654E15
c3_at 0x3dfc, 5, call near 0x705944 ; VA=00654E18
c3_at 0x3e01, 5, call near 0x705dbc ; VA=00654E1D
c3_at 0x3e06, 5, mov edx, strict dword 0x654f0c ; VA=00654E22
c3_at 0x3e0b, 5, call near 0x78f90c ; VA=00654E27
c3_at 0x3e10, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00654E2C
c3_at 0x3e12, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00654E2E
c3_at 0x3e14, 2, jne short 0x654e82 ; VA=00654E30
c3_at 0x3e16, 5, call near 0x705944 ; VA=00654E32
c3_at 0x3e1b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00654E37
c3_at 0x3e1e, 3, mov eax, dword [byte eax + 0x60] ; VA=00654E3A
c3_at 0x3e21, 5, call near 0x78fe38 ; VA=00654E3D
c3_at 0x3e26, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00654E42
c3_at 0x3e28, 5, call near 0x705944 ; VA=00654E44
c3_at 0x3e2d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00654E49
c3_at 0x3e30, 5, call near 0x710068 ; VA=00654E4C
c3_at 0x3e35, 5, mov edx, strict dword 0x654f1c ; VA=00654E51
c3_at 0x3e3a, 5, call near 0x572df0 ; VA=00654E56
c3_at 0x3e3f, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00654E5B
c3_at 0x3e41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654E5D
c3_at 0x3e43, 5, call near 0x78e320 ; VA=00654E5F
c3_at 0x3e48, 3, lea eax, [byte ebx + 0xc] ; VA=00654E64
c3_at 0x3e4b, 5, mov edx, strict dword 0x654f0c ; VA=00654E67
c3_at 0x3e50, 5, call near 0x405454 ; VA=00654E6C
c3_at 0x3e55, 2, mov dl, strict byte 2 ; VA=00654E71
c3_at 0x3e57, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654E73
c3_at 0x3e59, 5, call near 0x78e444 ; VA=00654E75
c3_at 0x3e5e, 4, mov byte [byte ebx + 0x44], strict byte 1 ; VA=00654E7A
c3_at 0x3e62, 4, mov byte [byte ebx + 0x7c], strict byte 1 ; VA=00654E7E
c3_at 0x3e66, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00654E82
c3_at 0x3e68, 3, mov eax, dword [byte ebx + 0x30] ; VA=00654E84
c3_at 0x3e6b, 5, call near 0x7c0104 ; VA=00654E87
c3_at 0x3e70, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00654E8C
c3_at 0x3e72, 3, mov eax, dword [byte ebp + 0x10] ; VA=00654E8E
c3_at 0x3e75, 3, mov dword [byte ebp - 0xc], eax ; VA=00654E91
c3_at 0x3e78, 3, mov eax, dword [byte ebp + 0x14] ; VA=00654E94
c3_at 0x3e7b, 3, mov dword [byte ebp - 8], eax ; VA=00654E97
c3_at 0x3e7e, 3, mov eax, dword [byte ebp + 0x18] ; VA=00654E9A
c3_at 0x3e81, 3, mov dword [byte ebp - 4], eax ; VA=00654E9D
c3_at 0x3e84, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00654EA0
c3_at 0x3e86, 2, je short 0x654ed8 ; VA=00654EA2
c3_at 0x3e88, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654EA4
c3_at 0x3e8a, 5, call near 0x7b1f4c ; VA=00654EA6
c3_at 0x3e8f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00654EAB
c3_at 0x3e91, 2, jle short 0x654ed8 ; VA=00654EAD
c3_at 0x3e93, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654EAF
c3_at 0x3e95, 5, call near 0x7b1f4c ; VA=00654EB1
c3_at 0x3e9a, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00654EB6
c3_at 0x3e9c, 1, dec edx ; VA=00654EB8
c3_at 0x3e9d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654EB9
c3_at 0x3e9f, 5, call near 0x7b1d58 ; VA=00654EBB
c3_at 0x3ea4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00654EC0
c3_at 0x3ea6, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00654EC2
c3_at 0x3ea8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00654EC4
c3_at 0x3eaa, 5, call near 0x7b1dd0 ; VA=00654EC6
c3_at 0x3eaf, 3, lea edx, [byte ebp - 0xc] ; VA=00654ECB
c3_at 0x3eb2, 3, mov eax, dword [byte ebx + 0x44] ; VA=00654ECE
c3_at 0x3eb5, 5, call near 0x890d00 ; VA=00654ED1
c3_at 0x3eba, 2, jmp short 0x654ef8 ; VA=00654ED6
c3_at 0x3ebc, 3, lea eax, [byte ebp - 0xc] ; VA=00654ED8
c3_at 0x3ebf, 1, push eax ; VA=00654EDB
c3_at 0x3ec0, 2, push strict byte 0 ; VA=00654EDC
c3_at 0x3ec2, 2, push strict byte 0 ; VA=00654EDE
c3_at 0x3ec4, 2, push strict byte 0 ; VA=00654EE0
c3_at 0x3ec6, 2, push strict byte 0 ; VA=00654EE2
c3_at 0x3ec8, 2, push strict byte 0 ; VA=00654EE4
c3_at 0x3eca, 2, push strict byte 0 ; VA=00654EE6
c3_at 0x3ecc, 2, push strict byte 0 ; VA=00654EE8
c3_at 0x3ece, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=00654EEA
c3_at 0x3ed0, 3, mov edx, dword [byte ebp + 8] ; VA=00654EEC
c3_at 0x3ed3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654EEF
c3_at 0x3ed5, 5, call near 0x78ec3c ; VA=00654EF1
c3_at 0x3eda, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00654EF6
c3_at 0x3edc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654EF8
c3_at 0x3ede, 1, pop edi ; VA=00654EFA
c3_at 0x3edf, 1, pop esi ; VA=00654EFB
c3_at 0x3ee0, 1, pop ebx ; VA=00654EFC
c3_at 0x3ee1, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00654EFD
c3_at 0x3ee3, 1, pop ebp ; VA=00654EFF
c3_at 0x3ee4, 3, ret 0x14 ; VA=00654F00
opaque 0x3ee7, 0x254303, 0x1e
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00654E0C before sub_00654F24
c3_at 0x3f08, 1, push ebp ; VA=00654F24
c3_at 0x3f09, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00654F25
c3_at 0x3f0b, 2, push strict byte 0 ; VA=00654F27
c3_at 0x3f0d, 2, push strict byte 0 ; VA=00654F29
c3_at 0x3f0f, 1, push ebx ; VA=00654F2B
c3_at 0x3f10, 1, push esi ; VA=00654F2C
c3_at 0x3f11, 1, push edi ; VA=00654F2D
c3_at 0x3f12, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00654F2E
c3_at 0x3f14, 1, push ebp ; VA=00654F30
c3_at 0x3f15, 5, push strict dword 0x655025 ; VA=00654F31
c3_at 0x3f1a, 3, push dword fs:[eax] ; VA=00654F36
c3_at 0x3f1d, 3, mov dword fs:[eax], esp ; VA=00654F39
c3_at 0x3f20, 5, call near 0x705944 ; VA=00654F3C
c3_at 0x3f25, 3, mov edx, dword [byte ebp + 8] ; VA=00654F41
c3_at 0x3f28, 5, call near 0x706090 ; VA=00654F44
c3_at 0x3f2d, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00654F49
c3_at 0x3f2f, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00654F4B
c3_at 0x3f31, 6, je near 0x65500a ; VA=00654F4D
c3_at 0x3f37, 5, call near 0x705944 ; VA=00654F53
c3_at 0x3f3c, 5, call near 0x705dbc ; VA=00654F58
c3_at 0x3f41, 5, mov edx, strict dword 0x655040 ; VA=00654F5D
c3_at 0x3f46, 5, call near 0x78f90c ; VA=00654F62
c3_at 0x3f4b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00654F67
c3_at 0x3f4d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00654F69
c3_at 0x3f4f, 2, jne short 0x654fbd ; VA=00654F6B
c3_at 0x3f51, 5, call near 0x705944 ; VA=00654F6D
c3_at 0x3f56, 3, mov eax, dword [byte eax + 0x4c] ; VA=00654F72
c3_at 0x3f59, 3, mov eax, dword [byte eax + 0x60] ; VA=00654F75
c3_at 0x3f5c, 5, call near 0x78fe38 ; VA=00654F78
c3_at 0x3f61, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00654F7D
c3_at 0x3f63, 5, call near 0x705944 ; VA=00654F7F
c3_at 0x3f68, 3, mov eax, dword [byte eax + 0x4c] ; VA=00654F84
c3_at 0x3f6b, 5, call near 0x710068 ; VA=00654F87
c3_at 0x3f70, 5, mov edx, strict dword 0x655050 ; VA=00654F8C
c3_at 0x3f75, 5, call near 0x572df0 ; VA=00654F91
c3_at 0x3f7a, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00654F96
c3_at 0x3f7c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654F98
c3_at 0x3f7e, 5, call near 0x78e320 ; VA=00654F9A
c3_at 0x3f83, 3, lea eax, [byte ebx + 0xc] ; VA=00654F9F
c3_at 0x3f86, 5, mov edx, strict dword 0x655040 ; VA=00654FA2
c3_at 0x3f8b, 5, call near 0x405454 ; VA=00654FA7
c3_at 0x3f90, 2, mov dl, strict byte 2 ; VA=00654FAC
c3_at 0x3f92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654FAE
c3_at 0x3f94, 5, call near 0x78e444 ; VA=00654FB0
c3_at 0x3f99, 4, mov byte [byte ebx + 0x44], strict byte 1 ; VA=00654FB5
c3_at 0x3f9d, 4, mov byte [byte ebx + 0x7c], strict byte 1 ; VA=00654FB9
c3_at 0x3fa1, 3, lea edx, [byte ebp - 4] ; VA=00654FBD
c3_at 0x3fa4, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00654FC0
c3_at 0x3fa6, 5, call near 0x7c7db8 ; VA=00654FC2
c3_at 0x3fab, 3, mov edx, dword [byte ebp - 4] ; VA=00654FC7
c3_at 0x3fae, 3, mov eax, dword [byte ebx + 0x30] ; VA=00654FCA
c3_at 0x3fb1, 5, call near 0x7c0104 ; VA=00654FCD
c3_at 0x3fb6, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00654FD2
c3_at 0x3fb8, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00654FD4
c3_at 0x3fba, 2, jne short 0x655001 ; VA=00654FD6
c3_at 0x3fbc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00654FD8
c3_at 0x3fbe, 5, call near 0x78ee04 ; VA=00654FDA
c3_at 0x3fc3, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00654FDF
c3_at 0x3fc5, 3, lea edx, [byte ebp - 8] ; VA=00654FE1
c3_at 0x3fc8, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00654FE4
c3_at 0x3fca, 5, call near 0x7c7db8 ; VA=00654FE6
c3_at 0x3fcf, 3, mov edx, dword [byte ebp - 8] ; VA=00654FEB
c3_at 0x3fd2, 3, lea eax, [byte esi + 0xc] ; VA=00654FEE
c3_at 0x3fd5, 5, call near 0x405454 ; VA=00654FF1
c3_at 0x3fda, 4, mov byte [byte esi + 0x30], strict byte 0 ; VA=00654FF6
c3_at 0x3fde, 7, mov byte [dword esi + 0x1ac], strict byte 1 ; VA=00654FFA
c3_at 0x3fe5, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00655001
c3_at 0x3fe7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655003
c3_at 0x3fe9, 5, call near 0x7b1d74 ; VA=00655005
c3_at 0x3fee, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065500A
c3_at 0x3ff0, 1, pop edx ; VA=0065500C
c3_at 0x3ff1, 1, pop ecx ; VA=0065500D
c3_at 0x3ff2, 1, pop ecx ; VA=0065500E
c3_at 0x3ff3, 3, mov dword fs:[eax], edx ; VA=0065500F
c3_at 0x3ff6, 5, push strict dword 0x65502c ; VA=00655012
c3_at 0x3ffb, 3, lea eax, [byte ebp - 8] ; VA=00655017
c3_at 0x3ffe, 5, mov edx, strict dword 2 ; VA=0065501A
c3_at 0x4003, 5, call near 0x405424 ; VA=0065501F
c3_at 0x4008, 1, ret ; VA=00655024
c3_at 0x4009, 5, jmp near 0x404d1c ; VA=00655025
c3_at 0x400e, 2, jmp short 0x655017 ; VA=0065502A
c3_at 0x4010, 1, pop edi ; VA=0065502C
c3_at 0x4011, 1, pop esi ; VA=0065502D
c3_at 0x4012, 1, pop ebx ; VA=0065502E
c3_at 0x4013, 1, pop ecx ; VA=0065502F
c3_at 0x4014, 1, pop ecx ; VA=00655030
c3_at 0x4015, 1, pop ebp ; VA=00655031
c3_at 0x4016, 3, ret 4 ; VA=00655032
opaque 0x4019, 0x254435, 0x20
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00654F24 before FreeToPoolGameObjectTimeoutHandle
c3_at 0x403c, 1, push ebp ; VA=00655058
c3_at 0x403d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655059
c3_at 0x403f, 1, push ebx ; VA=0065505B
c3_at 0x4040, 5, call near 0x705944 ; VA=0065505C
c3_at 0x4045, 3, mov edx, dword [byte ebp + 8] ; VA=00655061
c3_at 0x4048, 5, call near 0x706090 ; VA=00655064
c3_at 0x404d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655069
c3_at 0x404f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065506B
c3_at 0x4051, 2, je short 0x655087 ; VA=0065506D
c3_at 0x4053, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065506F
c3_at 0x4055, 5, call near 0x4cc3e4 ; VA=00655071
c3_at 0x405a, 6, mov edx, dword [dword 0x611bb0] ; VA=00655076
c3_at 0x4060, 5, call near 0x4c4a80 ; VA=0065507C
c3_at 0x4065, 3, mov edx, dword [byte ebp + 0xc] ; VA=00655081
c3_at 0x4068, 3, mov dword [byte eax + 0xc], edx ; VA=00655084
c3_at 0x406b, 1, pop ebx ; VA=00655087
c3_at 0x406c, 1, pop ebp ; VA=00655088
c3_at 0x406d, 3, ret 8 ; VA=00655089
c3_at 0x4070, 1, push ebp ; VA=0065508C
c3_at 0x4071, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065508D
c3_at 0x4073, 1, push ebx ; VA=0065508F
c3_at 0x4074, 5, call near 0x705944 ; VA=00655090
c3_at 0x4079, 3, mov edx, dword [byte ebp + 8] ; VA=00655095
c3_at 0x407c, 5, call near 0x706090 ; VA=00655098
c3_at 0x4081, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065509D
c3_at 0x4083, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065509F
c3_at 0x4085, 2, je short 0x6550af ; VA=006550A1
c3_at 0x4087, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006550A3
c3_at 0x4089, 5, call near 0x7c73fc ; VA=006550A5
c3_at 0x408e, 3, mov eax, dword [byte eax + 0xc] ; VA=006550AA
c3_at 0x4091, 2, jmp short 0x6550b1 ; VA=006550AD
c3_at 0x4093, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006550AF
c3_at 0x4095, 1, pop ebx ; VA=006550B1
c3_at 0x4096, 1, pop ebp ; VA=006550B2
c3_at 0x4097, 3, ret 4 ; VA=006550B3
opaque 0x409a, 0x2544b6, 0x2
c3_at 0x409c, 1, push ebp ; VA=006550B8
c3_at 0x409d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006550B9
c3_at 0x409f, 3, add esp, strict byte -0x40 ; VA=006550BB
c3_at 0x40a2, 1, push ebx ; VA=006550BE
c3_at 0x40a3, 1, push esi ; VA=006550BF
c3_at 0x40a4, 5, call near 0x705944 ; VA=006550C0
c3_at 0x40a9, 3, mov edx, dword [byte ebp + 8] ; VA=006550C5
c3_at 0x40ac, 5, call near 0x706090 ; VA=006550C8
c3_at 0x40b1, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006550CD
c3_at 0x40b3, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006550CF
c3_at 0x40b5, 2, je short 0x655145 ; VA=006550D1
c3_at 0x40b7, 3, lea eax, [byte ebp - 0x10] ; VA=006550D3
c3_at 0x40ba, 1, push eax ; VA=006550D6
c3_at 0x40bb, 3, lea eax, [byte ebp - 0x20] ; VA=006550D7
c3_at 0x40be, 1, push eax ; VA=006550DA
c3_at 0x40bf, 3, push dword [byte ebp + 0x18] ; VA=006550DB
c3_at 0x40c2, 3, push dword [byte ebp + 0x1c] ; VA=006550DE
c3_at 0x40c5, 3, push dword [byte ebp + 0x20] ; VA=006550E1
c3_at 0x40c8, 2, push strict byte 0 ; VA=006550E4
c3_at 0x40ca, 3, lea eax, [byte ebp - 0x30] ; VA=006550E6
c3_at 0x40cd, 5, call near 0x4a21e8 ; VA=006550E9
c3_at 0x40d2, 3, lea eax, [byte ebp - 0x30] ; VA=006550EE
c3_at 0x40d5, 1, push eax ; VA=006550F1
c3_at 0x40d6, 3, push dword [byte ebp + 0xc] ; VA=006550F2
c3_at 0x40d9, 3, push dword [byte ebp + 0x10] ; VA=006550F5
c3_at 0x40dc, 3, push dword [byte ebp + 0x14] ; VA=006550F8
c3_at 0x40df, 5, push strict dword 0x3f800000 ; VA=006550FB
c3_at 0x40e4, 3, lea eax, [byte ebp - 0x40] ; VA=00655100
c3_at 0x40e7, 5, call near 0x4a21e8 ; VA=00655103
c3_at 0x40ec, 3, lea edx, [byte ebp - 0x40] ; VA=00655108
c3_at 0x40ef, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065510B
c3_at 0x40f1, 1, pop ecx ; VA=0065510D
c3_at 0x40f2, 5, call near 0x7cd1e0 ; VA=0065510E
c3_at 0x40f7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655113
c3_at 0x40f9, 3, mov eax, dword [byte ebp + 0x24] ; VA=00655115
c3_at 0x40fc, 3, mov edx, dword [byte ebp - 0x10] ; VA=00655118
c3_at 0x40ff, 2, mov dword [eax], edx ; VA=0065511B
c3_at 0x4101, 3, mov eax, dword [byte ebp + 0x28] ; VA=0065511D
c3_at 0x4104, 3, mov edx, dword [byte ebp - 0xc] ; VA=00655120
c3_at 0x4107, 2, mov dword [eax], edx ; VA=00655123
c3_at 0x4109, 3, mov eax, dword [byte ebp + 0x2c] ; VA=00655125
c3_at 0x410c, 3, mov edx, dword [byte ebp - 8] ; VA=00655128
c3_at 0x410f, 2, mov dword [eax], edx ; VA=0065512B
c3_at 0x4111, 3, mov eax, dword [byte ebp + 0x30] ; VA=0065512D
c3_at 0x4114, 3, mov edx, dword [byte ebp - 0x20] ; VA=00655130
c3_at 0x4117, 2, mov dword [eax], edx ; VA=00655133
c3_at 0x4119, 3, mov eax, dword [byte ebp + 0x34] ; VA=00655135
c3_at 0x411c, 3, mov edx, dword [byte ebp - 0x1c] ; VA=00655138
c3_at 0x411f, 2, mov dword [eax], edx ; VA=0065513B
c3_at 0x4121, 3, mov eax, dword [byte ebp + 0x38] ; VA=0065513D
c3_at 0x4124, 3, mov edx, dword [byte ebp - 0x18] ; VA=00655140
c3_at 0x4127, 2, mov dword [eax], edx ; VA=00655143
c3_at 0x4129, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655145
c3_at 0x412b, 1, pop esi ; VA=00655147
c3_at 0x412c, 1, pop ebx ; VA=00655148
c3_at 0x412d, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00655149
c3_at 0x412f, 1, pop ebp ; VA=0065514B
c3_at 0x4130, 3, ret 0x34 ; VA=0065514C
opaque 0x4133, 0x25454f, 0x1
c3_at 0x4134, 1, push ebp ; VA=00655150
c3_at 0x4135, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655151
c3_at 0x4137, 3, add esp, strict byte -0x40 ; VA=00655153
c3_at 0x413a, 1, push ebx ; VA=00655156
c3_at 0x413b, 1, push esi ; VA=00655157
c3_at 0x413c, 5, call near 0x705944 ; VA=00655158
c3_at 0x4141, 3, mov edx, dword [byte ebp + 8] ; VA=0065515D
c3_at 0x4144, 5, call near 0x706090 ; VA=00655160
c3_at 0x4149, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00655165
c3_at 0x414b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00655167
c3_at 0x414d, 2, je short 0x6551dd ; VA=00655169
c3_at 0x414f, 3, lea eax, [byte ebp - 0x10] ; VA=0065516B
c3_at 0x4152, 1, push eax ; VA=0065516E
c3_at 0x4153, 3, lea eax, [byte ebp - 0x20] ; VA=0065516F
c3_at 0x4156, 1, push eax ; VA=00655172
c3_at 0x4157, 3, push dword [byte ebp + 0x18] ; VA=00655173
c3_at 0x415a, 3, push dword [byte ebp + 0x1c] ; VA=00655176
c3_at 0x415d, 3, push dword [byte ebp + 0x20] ; VA=00655179
c3_at 0x4160, 2, push strict byte 0 ; VA=0065517C
c3_at 0x4162, 3, lea eax, [byte ebp - 0x30] ; VA=0065517E
c3_at 0x4165, 5, call near 0x4a21e8 ; VA=00655181
c3_at 0x416a, 3, lea eax, [byte ebp - 0x30] ; VA=00655186
c3_at 0x416d, 1, push eax ; VA=00655189
c3_at 0x416e, 3, push dword [byte ebp + 0xc] ; VA=0065518A
c3_at 0x4171, 3, push dword [byte ebp + 0x10] ; VA=0065518D
c3_at 0x4174, 3, push dword [byte ebp + 0x14] ; VA=00655190
c3_at 0x4177, 5, push strict dword 0x3f800000 ; VA=00655193
c3_at 0x417c, 3, lea eax, [byte ebp - 0x40] ; VA=00655198
c3_at 0x417f, 5, call near 0x4a21e8 ; VA=0065519B
c3_at 0x4184, 3, lea edx, [byte ebp - 0x40] ; VA=006551A0
c3_at 0x4187, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006551A3
c3_at 0x4189, 1, pop ecx ; VA=006551A5
c3_at 0x418a, 5, call near 0x7cd1fc ; VA=006551A6
c3_at 0x418f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006551AB
c3_at 0x4191, 3, mov eax, dword [byte ebp + 0x24] ; VA=006551AD
c3_at 0x4194, 3, mov edx, dword [byte ebp - 0x10] ; VA=006551B0
c3_at 0x4197, 2, mov dword [eax], edx ; VA=006551B3
c3_at 0x4199, 3, mov eax, dword [byte ebp + 0x28] ; VA=006551B5
c3_at 0x419c, 3, mov edx, dword [byte ebp - 0xc] ; VA=006551B8
c3_at 0x419f, 2, mov dword [eax], edx ; VA=006551BB
c3_at 0x41a1, 3, mov eax, dword [byte ebp + 0x2c] ; VA=006551BD
c3_at 0x41a4, 3, mov edx, dword [byte ebp - 8] ; VA=006551C0
c3_at 0x41a7, 2, mov dword [eax], edx ; VA=006551C3
c3_at 0x41a9, 3, mov eax, dword [byte ebp + 0x30] ; VA=006551C5
c3_at 0x41ac, 3, mov edx, dword [byte ebp - 0x20] ; VA=006551C8
c3_at 0x41af, 2, mov dword [eax], edx ; VA=006551CB
c3_at 0x41b1, 3, mov eax, dword [byte ebp + 0x34] ; VA=006551CD
c3_at 0x41b4, 3, mov edx, dword [byte ebp - 0x1c] ; VA=006551D0
c3_at 0x41b7, 2, mov dword [eax], edx ; VA=006551D3
c3_at 0x41b9, 3, mov eax, dword [byte ebp + 0x38] ; VA=006551D5
c3_at 0x41bc, 3, mov edx, dword [byte ebp - 0x18] ; VA=006551D8
c3_at 0x41bf, 2, mov dword [eax], edx ; VA=006551DB
c3_at 0x41c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006551DD
c3_at 0x41c3, 1, pop esi ; VA=006551DF
c3_at 0x41c4, 1, pop ebx ; VA=006551E0
c3_at 0x41c5, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006551E1
c3_at 0x41c7, 1, pop ebp ; VA=006551E3
c3_at 0x41c8, 3, ret 0x34 ; VA=006551E4
opaque 0x41cb, 0x2545e7, 0x1
c3_at 0x41cc, 1, push ebp ; VA=006551E8
c3_at 0x41cd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006551E9
c3_at 0x41cf, 5, call near 0x705944 ; VA=006551EB
c3_at 0x41d4, 3, mov edx, dword [byte ebp + 8] ; VA=006551F0
c3_at 0x41d7, 5, call near 0x706090 ; VA=006551F3
c3_at 0x41dc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006551F8
c3_at 0x41de, 2, je short 0x655201 ; VA=006551FA
c3_at 0x41e0, 5, call near 0x7c8170 ; VA=006551FC
c3_at 0x41e5, 1, pop ebp ; VA=00655201
c3_at 0x41e6, 3, ret 4 ; VA=00655202
opaque 0x41e9, 0x254605, 0x3
c3_at 0x41ec, 1, push ebp ; VA=00655208
c3_at 0x41ed, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655209
c3_at 0x41ef, 5, call near 0x705944 ; VA=0065520B
c3_at 0x41f4, 3, mov edx, dword [byte ebp + 8] ; VA=00655210
c3_at 0x41f7, 5, call near 0x706090 ; VA=00655213
c3_at 0x41fc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655218
c3_at 0x41fe, 2, je short 0x655242 ; VA=0065521A
c3_at 0x4200, 3, mov edx, dword [byte eax + 0x4c] ; VA=0065521C
c3_at 0x4203, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0065521F
c3_at 0x4206, 3, mov dword [byte edx + 0x1c], ecx ; VA=00655222
c3_at 0x4209, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00655225
c3_at 0x420c, 3, mov dword [byte edx + 0x20], ecx ; VA=00655228
c3_at 0x420f, 3, mov ecx, dword [byte ebp + 0x14] ; VA=0065522B
c3_at 0x4212, 3, mov dword [byte edx + 0x24], ecx ; VA=0065522E
c3_at 0x4215, 3, push dword [byte ebp + 0x18] ; VA=00655231
c3_at 0x4218, 3, push dword [byte ebp + 0x1c] ; VA=00655234
c3_at 0x421b, 3, push dword [byte ebp + 0x20] ; VA=00655237
c3_at 0x421e, 3, mov eax, dword [byte eax + 0x48] ; VA=0065523A
c3_at 0x4221, 5, call near 0x890c10 ; VA=0065523D
c3_at 0x4226, 1, pop ebp ; VA=00655242
c3_at 0x4227, 3, ret 0x1c ; VA=00655243
opaque 0x422a, 0x254646, 0x2
c3_at 0x422c, 1, push ebp ; VA=00655248
c3_at 0x422d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655249
c3_at 0x422f, 1, push ebx ; VA=0065524B
c3_at 0x4230, 1, push esi ; VA=0065524C
c3_at 0x4231, 3, mov ebx, dword [byte ebp + 0xc] ; VA=0065524D
c3_at 0x4234, 5, call near 0x705944 ; VA=00655250
c3_at 0x4239, 3, mov edx, dword [byte ebp + 8] ; VA=00655255
c3_at 0x423c, 5, call near 0x706090 ; VA=00655258
c3_at 0x4241, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065525D
c3_at 0x4243, 2, je short 0x655296 ; VA=0065525F
c3_at 0x4245, 3, mov edx, dword [byte eax + 0x48] ; VA=00655261
c3_at 0x4248, 3, mov ecx, dword [byte edx + 0x1c] ; VA=00655264
c3_at 0x424b, 3, mov esi, dword [byte ebp + 0x18] ; VA=00655267
c3_at 0x424e, 2, mov dword [esi], ecx ; VA=0065526A
c3_at 0x4250, 3, mov ecx, dword [byte edx + 0x20] ; VA=0065526C
c3_at 0x4253, 3, mov esi, dword [byte ebp + 0x1c] ; VA=0065526F
c3_at 0x4256, 2, mov dword [esi], ecx ; VA=00655272
c3_at 0x4258, 3, mov edx, dword [byte edx + 0x24] ; VA=00655274
c3_at 0x425b, 3, mov ecx, dword [byte ebp + 0x20] ; VA=00655277
c3_at 0x425e, 2, mov dword [ecx], edx ; VA=0065527A
c3_at 0x4260, 3, mov edx, dword [byte eax + 0x4c] ; VA=0065527C
c3_at 0x4263, 3, mov ecx, dword [byte edx + 0x1c] ; VA=0065527F
c3_at 0x4266, 2, mov dword [ebx], ecx ; VA=00655282
c3_at 0x4268, 3, mov ecx, dword [byte edx + 0x20] ; VA=00655284
c3_at 0x426b, 3, mov ebx, dword [byte ebp + 0x10] ; VA=00655287
c3_at 0x426e, 2, mov dword [ebx], ecx ; VA=0065528A
c3_at 0x4270, 3, mov eax, dword [byte edx + 0x24] ; VA=0065528C
c3_at 0x4273, 3, mov edx, dword [byte ebp + 0x14] ; VA=0065528F
c3_at 0x4276, 2, mov dword [edx], eax ; VA=00655292
c3_at 0x4278, 2, jmp short 0x6552c1 ; VA=00655294
c3_at 0x427a, 3, mov eax, dword [byte ebp + 0x18] ; VA=00655296
c3_at 0x427d, 6, mov dword [eax], strict dword 0x3f800000 ; VA=00655299
c3_at 0x4283, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0065529F
c3_at 0x4286, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006552A2
c3_at 0x4288, 2, mov dword [eax], edx ; VA=006552A4
c3_at 0x428a, 3, mov eax, dword [byte ebp + 0x20] ; VA=006552A6
c3_at 0x428d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006552A9
c3_at 0x428f, 2, mov dword [eax], edx ; VA=006552AB
c3_at 0x4291, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006552AD
c3_at 0x4293, 2, mov dword [ebx], eax ; VA=006552AF
c3_at 0x4295, 3, mov eax, dword [byte ebp + 0x10] ; VA=006552B1
c3_at 0x4298, 6, mov dword [eax], strict dword 0x3f800000 ; VA=006552B4
c3_at 0x429e, 3, mov eax, dword [byte ebp + 0x14] ; VA=006552BA
c3_at 0x42a1, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006552BD
c3_at 0x42a3, 2, mov dword [eax], edx ; VA=006552BF
c3_at 0x42a5, 1, pop esi ; VA=006552C1
c3_at 0x42a6, 1, pop ebx ; VA=006552C2
c3_at 0x42a7, 1, pop ebp ; VA=006552C3
c3_at 0x42a8, 3, ret 0x1c ; VA=006552C4
opaque 0x42ab, 0x2546c7, 0x1
c3_at 0x42ac, 1, push ebp ; VA=006552C8
c3_at 0x42ad, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006552C9
c3_at 0x42af, 5, call near 0x705944 ; VA=006552CB
c3_at 0x42b4, 3, mov edx, dword [byte ebp + 8] ; VA=006552D0
c3_at 0x42b7, 5, call near 0x706090 ; VA=006552D3
c3_at 0x42bc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006552D8
c3_at 0x42be, 2, je short 0x6552e1 ; VA=006552DA
c3_at 0x42c0, 3, mov eax, dword [byte eax + 0x58] ; VA=006552DC
c3_at 0x42c3, 2, jmp short 0x6552e3 ; VA=006552DF
c3_at 0x42c5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006552E1
c3_at 0x42c7, 1, pop ebp ; VA=006552E3
c3_at 0x42c8, 3, ret 4 ; VA=006552E4
opaque 0x42cb, 0x2546e7, 0x1
c3_at 0x42cc, 1, push ebp ; VA=006552E8
c3_at 0x42cd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006552E9
c3_at 0x42cf, 5, call near 0x705944 ; VA=006552EB
c3_at 0x42d4, 3, mov edx, dword [byte ebp + 8] ; VA=006552F0
c3_at 0x42d7, 5, call near 0x706090 ; VA=006552F3
c3_at 0x42dc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006552F8
c3_at 0x42de, 2, je short 0x655304 ; VA=006552FA
c3_at 0x42e0, 3, mov dl, byte [byte ebp + 0xc] ; VA=006552FC
c3_at 0x42e3, 5, call near 0x7cd140 ; VA=006552FF
c3_at 0x42e8, 1, pop ebp ; VA=00655304
c3_at 0x42e9, 3, ret 8 ; VA=00655305
c3_at 0x42ec, 1, push ebp ; VA=00655308
c3_at 0x42ed, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655309
c3_at 0x42ef, 5, call near 0x705944 ; VA=0065530B
c3_at 0x42f4, 3, mov edx, dword [byte ebp + 8] ; VA=00655310
c3_at 0x42f7, 5, call near 0x706090 ; VA=00655313
c3_at 0x42fc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655318
c3_at 0x42fe, 2, je short 0x655323 ; VA=0065531A
c3_at 0x4300, 5, call near 0x7cd0d0 ; VA=0065531C
c3_at 0x4305, 2, jmp short 0x655325 ; VA=00655321
c3_at 0x4307, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655323
c3_at 0x4309, 1, pop ebp ; VA=00655325
c3_at 0x430a, 3, ret 4 ; VA=00655326
opaque 0x430d, 0x254729, 0x3
c3_at 0x4310, 1, push ebp ; VA=0065532C
c3_at 0x4311, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065532D
c3_at 0x4313, 5, call near 0x705944 ; VA=0065532F
c3_at 0x4318, 3, mov edx, dword [byte ebp + 8] ; VA=00655334
c3_at 0x431b, 5, call near 0x706090 ; VA=00655337
c3_at 0x4320, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065533C
c3_at 0x4322, 2, je short 0x655348 ; VA=0065533E
c3_at 0x4324, 3, push dword [byte ebp + 0xc] ; VA=00655340
c3_at 0x4327, 5, call near 0x7cd170 ; VA=00655343
c3_at 0x432c, 1, pop ebp ; VA=00655348
c3_at 0x432d, 3, ret 8 ; VA=00655349
c3_at 0x4330, 1, push ebp ; VA=0065534C
c3_at 0x4331, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065534D
c3_at 0x4333, 1, push ecx ; VA=0065534F
c3_at 0x4334, 5, call near 0x705944 ; VA=00655350
c3_at 0x4339, 3, mov edx, dword [byte ebp + 8] ; VA=00655355
c3_at 0x433c, 5, call near 0x706090 ; VA=00655358
c3_at 0x4341, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065535D
c3_at 0x4343, 2, je short 0x65536c ; VA=0065535F
c3_at 0x4345, 5, call near 0x7cd104 ; VA=00655361
c3_at 0x434a, 3, fstp dword [byte ebp - 4] ; VA=00655366
c3_at 0x434d, 1, wait ; VA=00655369
c3_at 0x434e, 2, jmp short 0x655371 ; VA=0065536A
c3_at 0x4350, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065536C
c3_at 0x4352, 3, mov dword [byte ebp - 4], eax ; VA=0065536E
c3_at 0x4355, 3, fld dword [byte ebp - 4] ; VA=00655371
c3_at 0x4358, 1, pop ecx ; VA=00655374
c3_at 0x4359, 1, pop ebp ; VA=00655375
c3_at 0x435a, 3, ret 4 ; VA=00655376
opaque 0x435d, 0x254779, 0x3
c3_at 0x4360, 1, push ebp ; VA=0065537C
c3_at 0x4361, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065537D
c3_at 0x4363, 5, call near 0x705944 ; VA=0065537F
c3_at 0x4368, 3, mov edx, dword [byte ebp + 8] ; VA=00655384
c3_at 0x436b, 5, call near 0x706090 ; VA=00655387
c3_at 0x4370, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065538C
c3_at 0x4372, 2, je short 0x655398 ; VA=0065538E
c3_at 0x4374, 3, mov edx, dword [byte ebp + 0xc] ; VA=00655390
c3_at 0x4377, 5, call near 0x7cfebc ; VA=00655393
c3_at 0x437c, 1, pop ebp ; VA=00655398
c3_at 0x437d, 3, ret 8 ; VA=00655399
c3_at 0x4380, 1, push ebp ; VA=0065539C
c3_at 0x4381, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065539D
c3_at 0x4383, 5, call near 0x705944 ; VA=0065539F
c3_at 0x4388, 3, mov edx, dword [byte ebp + 8] ; VA=006553A4
c3_at 0x438b, 5, call near 0x706090 ; VA=006553A7
c3_at 0x4390, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006553AC
c3_at 0x4392, 2, je short 0x6553b7 ; VA=006553AE
c3_at 0x4394, 5, call near 0x7cfea4 ; VA=006553B0
c3_at 0x4399, 2, jmp short 0x6553b9 ; VA=006553B5
c3_at 0x439b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006553B7
c3_at 0x439d, 1, pop ebp ; VA=006553B9
c3_at 0x439e, 3, ret 4 ; VA=006553BA
opaque 0x43a1, 0x2547bd, 0x3
c3_at 0x43a4, 1, push ebp ; VA=006553C0
c3_at 0x43a5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006553C1
c3_at 0x43a7, 3, add esp, strict byte -0x24 ; VA=006553C3
c3_at 0x43aa, 1, push ebx ; VA=006553C6
c3_at 0x43ab, 5, mov eax, dword [dword 0x8fc308] ; VA=006553C7
c3_at 0x43b0, 2, mov edx, dword [eax] ; VA=006553CC
c3_at 0x43b2, 3, mov dword [byte ebp - 0xc], edx ; VA=006553CE
c3_at 0x43b5, 3, mov edx, dword [byte eax + 4] ; VA=006553D1
c3_at 0x43b8, 3, mov dword [byte ebp - 8], edx ; VA=006553D4
c3_at 0x43bb, 3, mov edx, dword [byte eax + 8] ; VA=006553D7
c3_at 0x43be, 3, mov dword [byte ebp - 4], edx ; VA=006553DA
c3_at 0x43c1, 5, call near 0x705944 ; VA=006553DD
c3_at 0x43c6, 3, mov edx, dword [byte ebp + 8] ; VA=006553E2
c3_at 0x43c9, 5, call near 0x706090 ; VA=006553E5
c3_at 0x43ce, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006553EA
c3_at 0x43d0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006553EC
c3_at 0x43d2, 2, je short 0x655435 ; VA=006553EE
c3_at 0x43d4, 7, cmp dword [dword ebx + 0xd0], strict byte 0 ; VA=006553F0
c3_at 0x43db, 2, je short 0x655435 ; VA=006553F7
c3_at 0x43dd, 3, lea eax, [byte ebp - 0xc] ; VA=006553F9
c3_at 0x43e0, 1, push eax ; VA=006553FC
c3_at 0x43e1, 3, push dword [byte ebp + 0x14] ; VA=006553FD
c3_at 0x43e4, 2, push strict byte 0 ; VA=00655400
c3_at 0x43e6, 3, push dword [byte ebp + 0x18] ; VA=00655402
c3_at 0x43e9, 3, lea eax, [byte ebp - 0x18] ; VA=00655405
c3_at 0x43ec, 5, call near 0x4a2144 ; VA=00655408
c3_at 0x43f1, 3, lea eax, [byte ebp - 0x18] ; VA=0065540D
c3_at 0x43f4, 1, push eax ; VA=00655410
c3_at 0x43f5, 3, push dword [byte ebp + 0xc] ; VA=00655411
c3_at 0x43f8, 2, push strict byte 0 ; VA=00655414
c3_at 0x43fa, 3, push dword [byte ebp + 0x10] ; VA=00655416
c3_at 0x43fd, 3, lea eax, [byte ebp - 0x24] ; VA=00655419
c3_at 0x4400, 5, call near 0x4a2144 ; VA=0065541C
c3_at 0x4405, 3, lea edx, [byte ebp - 0x24] ; VA=00655421
c3_at 0x4408, 6, mov eax, dword [dword ebx + 0xd0] ; VA=00655424
c3_at 0x440e, 1, pop ecx ; VA=0065542A
c3_at 0x440f, 5, call near 0x84bc8c ; VA=0065542B
c3_at 0x4414, 3, and eax, strict byte 0x7f ; VA=00655430
c3_at 0x4417, 2, jmp short 0x655437 ; VA=00655433
c3_at 0x4419, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655435
c3_at 0x441b, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00655437
c3_at 0x441e, 3, mov ecx, dword [byte ebp - 0xc] ; VA=0065543A
c3_at 0x4421, 2, mov dword [edx], ecx ; VA=0065543D
c3_at 0x4423, 3, mov edx, dword [byte ebp + 0x20] ; VA=0065543F
c3_at 0x4426, 3, mov ecx, dword [byte ebp - 4] ; VA=00655442
c3_at 0x4429, 2, mov dword [edx], ecx ; VA=00655445
c3_at 0x442b, 1, pop ebx ; VA=00655447
c3_at 0x442c, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00655448
c3_at 0x442e, 1, pop ebp ; VA=0065544A
c3_at 0x442f, 3, ret 0x1c ; VA=0065544B
opaque 0x4432, 0x25484e, 0x2
c3_at 0x4434, 1, push ebp ; VA=00655450
c3_at 0x4435, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655451
c3_at 0x4437, 2, push strict byte 0 ; VA=00655453
c3_at 0x4439, 1, push ebx ; VA=00655455
c3_at 0x443a, 1, push esi ; VA=00655456
c3_at 0x443b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655457
c3_at 0x443d, 1, push ebp ; VA=00655459
c3_at 0x443e, 5, push strict dword 0x6554d4 ; VA=0065545A
c3_at 0x4443, 3, push dword fs:[eax] ; VA=0065545F
c3_at 0x4446, 3, mov dword fs:[eax], esp ; VA=00655462
c3_at 0x4449, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00655465
c3_at 0x444b, 5, call near 0x705944 ; VA=00655467
c3_at 0x4450, 3, mov edx, dword [byte ebp + 8] ; VA=0065546C
c3_at 0x4453, 5, call near 0x706090 ; VA=0065546F
c3_at 0x4458, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655474
c3_at 0x445a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00655476
c3_at 0x445c, 2, je short 0x6554be ; VA=00655478
c3_at 0x445e, 3, lea edx, [byte ebp - 4] ; VA=0065547A
c3_at 0x4461, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065547D
c3_at 0x4463, 5, call near 0x7c7d48 ; VA=0065547F
c3_at 0x4468, 3, mov eax, dword [byte ebp - 4] ; VA=00655484
c3_at 0x446b, 1, push eax ; VA=00655487
c3_at 0x446c, 5, call near 0x705944 ; VA=00655488
c3_at 0x4471, 3, mov eax, dword [byte eax + 0x4c] ; VA=0065548D
c3_at 0x4474, 6, mov eax, dword [dword eax + 0x168] ; VA=00655490
c3_at 0x447a, 1, pop edx ; VA=00655496
c3_at 0x447b, 5, call near 0x747558 ; VA=00655497
c3_at 0x4480, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065549C
c3_at 0x4482, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065549E
c3_at 0x4484, 2, je short 0x6554be ; VA=006554A0
c3_at 0x4486, 5, call near 0x705944 ; VA=006554A2
c3_at 0x448b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006554A7
c3_at 0x448e, 6, mov eax, dword [dword eax + 0x168] ; VA=006554AA
c3_at 0x4494, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006554B0
c3_at 0x4496, 5, call near 0x7481e0 ; VA=006554B2
c3_at 0x449b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006554B7
c3_at 0x449d, 2, je short 0x6554be ; VA=006554B9
c3_at 0x449f, 3, mov esi, dword [byte eax + 0x2c] ; VA=006554BB
c3_at 0x44a2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006554BE
c3_at 0x44a4, 1, pop edx ; VA=006554C0
c3_at 0x44a5, 1, pop ecx ; VA=006554C1
c3_at 0x44a6, 1, pop ecx ; VA=006554C2
c3_at 0x44a7, 3, mov dword fs:[eax], edx ; VA=006554C3
c3_at 0x44aa, 5, push strict dword 0x6554db ; VA=006554C6
c3_at 0x44af, 3, lea eax, [byte ebp - 4] ; VA=006554CB
c3_at 0x44b2, 5, call near 0x405400 ; VA=006554CE
c3_at 0x44b7, 1, ret ; VA=006554D3
opaque 0x44b8, 0x2548d4, 0x10
c3_at 0x44c8, 1, push ebp ; VA=006554E4
c3_at 0x44c9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006554E5
c3_at 0x44cb, 2, push strict byte 0 ; VA=006554E7
c3_at 0x44cd, 1, push ebx ; VA=006554E9
c3_at 0x44ce, 1, push esi ; VA=006554EA
c3_at 0x44cf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006554EB
c3_at 0x44d1, 1, push ebp ; VA=006554ED
c3_at 0x44d2, 5, push strict dword 0x65557a ; VA=006554EE
c3_at 0x44d7, 3, push dword fs:[eax] ; VA=006554F3
c3_at 0x44da, 3, mov dword fs:[eax], esp ; VA=006554F6
c3_at 0x44dd, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006554F9
c3_at 0x44df, 5, call near 0x705944 ; VA=006554FB
c3_at 0x44e4, 3, mov edx, dword [byte ebp + 8] ; VA=00655500
c3_at 0x44e7, 5, call near 0x706090 ; VA=00655503
c3_at 0x44ec, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655508
c3_at 0x44ee, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065550A
c3_at 0x44f0, 2, je short 0x655564 ; VA=0065550C
c3_at 0x44f2, 3, lea edx, [byte ebp - 4] ; VA=0065550E
c3_at 0x44f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655511
c3_at 0x44f7, 5, call near 0x7c7d48 ; VA=00655513
c3_at 0x44fc, 3, mov eax, dword [byte ebp - 4] ; VA=00655518
c3_at 0x44ff, 1, push eax ; VA=0065551B
c3_at 0x4500, 5, call near 0x705944 ; VA=0065551C
c3_at 0x4505, 3, mov eax, dword [byte eax + 0x4c] ; VA=00655521
c3_at 0x4508, 6, mov eax, dword [dword eax + 0x168] ; VA=00655524
c3_at 0x450e, 1, pop edx ; VA=0065552A
c3_at 0x450f, 5, call near 0x747558 ; VA=0065552B
c3_at 0x4514, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655530
c3_at 0x4516, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00655532
c3_at 0x4518, 2, je short 0x655564 ; VA=00655534
c3_at 0x451a, 5, call near 0x705944 ; VA=00655536
c3_at 0x451f, 3, mov eax, dword [byte eax + 0x4c] ; VA=0065553B
c3_at 0x4522, 6, mov eax, dword [dword eax + 0x168] ; VA=0065553E
c3_at 0x4528, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00655544
c3_at 0x452a, 5, call near 0x7481e0 ; VA=00655546
c3_at 0x452f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065554B
c3_at 0x4531, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065554D
c3_at 0x4533, 2, je short 0x655564 ; VA=0065554F
c3_at 0x4535, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655551
c3_at 0x4537, 5, call near 0x74b068 ; VA=00655553
c3_at 0x453c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00655558
c3_at 0x453e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065555A
c3_at 0x4540, 5, call near 0x74b05c ; VA=0065555C
c3_at 0x4545, 3, imul esi, eax ; VA=00655561
c3_at 0x4548, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655564
c3_at 0x454a, 1, pop edx ; VA=00655566
c3_at 0x454b, 1, pop ecx ; VA=00655567
c3_at 0x454c, 1, pop ecx ; VA=00655568
c3_at 0x454d, 3, mov dword fs:[eax], edx ; VA=00655569
c3_at 0x4550, 5, push strict dword 0x655581 ; VA=0065556C
c3_at 0x4555, 3, lea eax, [byte ebp - 4] ; VA=00655571
c3_at 0x4558, 5, call near 0x405400 ; VA=00655574
c3_at 0x455d, 1, ret ; VA=00655579
opaque 0x455e, 0x25497a, 0x12
c3_at 0x4570, 1, push ebp ; VA=0065558C
c3_at 0x4571, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065558D
c3_at 0x4573, 1, push ebx ; VA=0065558F
c3_at 0x4574, 1, push esi ; VA=00655590
c3_at 0x4575, 5, call near 0x705944 ; VA=00655591
c3_at 0x457a, 3, mov edx, dword [byte ebp + 8] ; VA=00655596
c3_at 0x457d, 5, call near 0x706090 ; VA=00655599
c3_at 0x4582, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065559E
c3_at 0x4584, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006555A0
c3_at 0x4586, 2, je short 0x6555e9 ; VA=006555A2
c3_at 0x4588, 6, mov esi, dword [dword ebx + 0xd0] ; VA=006555A4
c3_at 0x458e, 5, mov al, byte [dword 0x6555f0] ; VA=006555AA
c3_at 0x4593, 3, mov byte [byte esi + 0x26], al ; VA=006555AF
c3_at 0x4596, 4, cmp byte [byte ebp + 0xc], strict byte 0 ; VA=006555B2
c3_at 0x459a, 2, je short 0x6555ca ; VA=006555B6
c3_at 0x459c, 6, mov eax, dword [dword ebx + 0xd0] ; VA=006555B8
c3_at 0x45a2, 3, mov al, byte [byte eax + 0x26] ; VA=006555BE
c3_at 0x45a5, 6, or al, byte [dword 0x6555f4] ; VA=006555C1
c3_at 0x45ab, 3, mov byte [byte esi + 0x26], al ; VA=006555C7
c3_at 0x45ae, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=006555CA
c3_at 0x45b2, 2, je short 0x6555e2 ; VA=006555CE
c3_at 0x45b4, 6, mov esi, dword [dword ebx + 0xd0] ; VA=006555D0
c3_at 0x45ba, 3, mov al, byte [byte esi + 0x26] ; VA=006555D6
c3_at 0x45bd, 6, or al, byte [dword 0x6555f8] ; VA=006555D9
c3_at 0x45c3, 3, mov byte [byte esi + 0x26], al ; VA=006555DF
c3_at 0x45c6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006555E2
c3_at 0x45c8, 5, call near 0x7cbd3c ; VA=006555E4
c3_at 0x45cd, 1, pop esi ; VA=006555E9
c3_at 0x45ce, 1, pop ebx ; VA=006555EA
c3_at 0x45cf, 1, pop ebp ; VA=006555EB
c3_at 0x45d0, 3, ret 0xc ; VA=006555EC
opaque 0x45d3, 0x2549ef, 0xa
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0065558C before SetGameObjectColIntMaskTestTypeOptionByHandle
c3_at 0x45e0, 1, push ebp ; VA=006555FC
c3_at 0x45e1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006555FD
c3_at 0x45e3, 1, push ebx ; VA=006555FF
c3_at 0x45e4, 5, call near 0x705944 ; VA=00655600
c3_at 0x45e9, 3, mov edx, dword [byte ebp + 8] ; VA=00655605
c3_at 0x45ec, 5, call near 0x706090 ; VA=00655608
c3_at 0x45f1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065560D
c3_at 0x45f3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065560F
c3_at 0x45f5, 2, je short 0x655640 ; VA=00655611
c3_at 0x45f7, 6, mov eax, dword [dword ebx + 0xd0] ; VA=00655613
c3_at 0x45fd, 4, movzx eax, byte [byte eax + 0x27] ; VA=00655619
c3_at 0x4601, 1, push eax ; VA=0065561D
c3_at 0x4602, 5, mov eax, dword [dword 0x8fca54] ; VA=0065561E
c3_at 0x4607, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00655623
c3_at 0x460a, 5, mov edx, strict dword 3 ; VA=00655626
c3_at 0x460f, 5, call near 0x895358 ; VA=0065562B
c3_at 0x4614, 6, mov edx, dword [dword ebx + 0xd0] ; VA=00655630
c3_at 0x461a, 3, mov byte [byte edx + 0x27], al ; VA=00655636
c3_at 0x461d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655639
c3_at 0x461f, 5, call near 0x7cbd3c ; VA=0065563B
c3_at 0x4624, 1, pop ebx ; VA=00655640
c3_at 0x4625, 1, pop ebp ; VA=00655641
c3_at 0x4626, 3, ret 8 ; VA=00655642
opaque 0x4629, 0x254a45, 0x3
c3_at 0x462c, 1, push ebp ; VA=00655648
c3_at 0x462d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655649
c3_at 0x462f, 1, push ebx ; VA=0065564B
c3_at 0x4630, 5, call near 0x705944 ; VA=0065564C
c3_at 0x4635, 3, mov edx, dword [byte ebp + 8] ; VA=00655651
c3_at 0x4638, 5, call near 0x706090 ; VA=00655654
c3_at 0x463d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655659
c3_at 0x463f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065565B
c3_at 0x4641, 2, je short 0x65568c ; VA=0065565D
c3_at 0x4643, 6, mov eax, dword [dword ebx + 0xd0] ; VA=0065565F
c3_at 0x4649, 4, movzx eax, byte [byte eax + 0x28] ; VA=00655665
c3_at 0x464d, 1, push eax ; VA=00655669
c3_at 0x464e, 5, mov eax, dword [dword 0x8fbde0] ; VA=0065566A
c3_at 0x4653, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0065566F
c3_at 0x4656, 5, mov edx, strict dword 7 ; VA=00655672
c3_at 0x465b, 5, call near 0x895358 ; VA=00655677
c3_at 0x4660, 6, mov edx, dword [dword ebx + 0xd0] ; VA=0065567C
c3_at 0x4666, 3, mov byte [byte edx + 0x28], al ; VA=00655682
c3_at 0x4669, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655685
c3_at 0x466b, 5, call near 0x7cbd3c ; VA=00655687
c3_at 0x4670, 1, pop ebx ; VA=0065568C
c3_at 0x4671, 1, pop ebp ; VA=0065568D
c3_at 0x4672, 3, ret 8 ; VA=0065568E
opaque 0x4675, 0x254a91, 0x3
c3_at 0x4678, 1, push ebp ; VA=00655694
c3_at 0x4679, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655695
c3_at 0x467b, 3, add esp, strict byte -0x28 ; VA=00655697
c3_at 0x467e, 1, push ebx ; VA=0065569A
c3_at 0x467f, 1, push esi ; VA=0065569B
c3_at 0x4680, 5, call near 0x705944 ; VA=0065569C
c3_at 0x4685, 3, mov edx, dword [byte ebp + 8] ; VA=006556A1
c3_at 0x4688, 5, call near 0x706090 ; VA=006556A4
c3_at 0x468d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006556A9
c3_at 0x468f, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006556AB
c3_at 0x4691, 6, je near 0x655879 ; VA=006556AD
c3_at 0x4697, 4, cmp dword [byte ebp + 0xc], strict byte 0 ; VA=006556B3
c3_at 0x469b, 2, jne short 0x6556c2 ; VA=006556B7
c3_at 0x469d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006556B9
c3_at 0x469f, 5, call near 0x7c73fc ; VA=006556BB
c3_at 0x46a4, 2, jmp short 0x6556d7 ; VA=006556C0
c3_at 0x46a6, 5, call near 0x705944 ; VA=006556C2
c3_at 0x46ab, 3, mov eax, dword [byte eax + 0x4c] ; VA=006556C7
c3_at 0x46ae, 5, call near 0x710068 ; VA=006556CA
c3_at 0x46b3, 3, mov edx, dword [byte ebp + 0xc] ; VA=006556CF
c3_at 0x46b6, 5, call near 0x572df0 ; VA=006556D2
c3_at 0x46bb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006556D7
c3_at 0x46bd, 2, je short 0x6556e0 ; VA=006556D9
c3_at 0x46bf, 3, mov eax, dword [byte eax + 0x34] ; VA=006556DB
c3_at 0x46c2, 2, jmp short 0x6556e2 ; VA=006556DE
c3_at 0x46c4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006556E0
c3_at 0x46c6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006556E2
c3_at 0x46c8, 2, je short 0x6556f2 ; VA=006556E4
c3_at 0x46ca, 3, mov edx, dword [byte ebp + 0x10] ; VA=006556E6
c3_at 0x46cd, 5, call near 0x573f58 ; VA=006556E9
c3_at 0x46d2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006556EE
c3_at 0x46d4, 2, jmp short 0x6556f4 ; VA=006556F0
c3_at 0x46d6, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006556F2
c3_at 0x46d8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006556F4
c3_at 0x46da, 6, je near 0x655879 ; VA=006556F6
c3_at 0x46e0, 3, lea edx, [byte ebp - 0xc] ; VA=006556FC
c3_at 0x46e3, 3, mov eax, dword [byte esi + 0x48] ; VA=006556FF
c3_at 0x46e6, 5, call near 0x890d28 ; VA=00655702
c3_at 0x46eb, 3, lea edx, [byte ebp - 0x18] ; VA=00655707
c3_at 0x46ee, 3, mov eax, dword [byte esi + 0x4c] ; VA=0065570A
c3_at 0x46f1, 5, call near 0x890d28 ; VA=0065570D
c3_at 0x46f6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655712
c3_at 0x46f8, 5, call near 0x4cc40c ; VA=00655714
c3_at 0x46fd, 2, c3rr 0x84, al, al ; test al, al ; VA=00655719
c3_at 0x46ff, 2, je short 0x655729 ; VA=0065571B
c3_at 0x4701, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065571D
c3_at 0x4703, 5, call near 0x4cc3e4 ; VA=0065571F
c3_at 0x4708, 5, call near 0x4c4b00 ; VA=00655724
c3_at 0x470d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655729
c3_at 0x470f, 5, call near 0x4cc458 ; VA=0065572B
c3_at 0x4714, 2, c3rr 0x84, al, al ; test al, al ; VA=00655730
c3_at 0x4716, 2, je short 0x655740 ; VA=00655732
c3_at 0x4718, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655734
c3_at 0x471a, 5, call near 0x4cc430 ; VA=00655736
c3_at 0x471f, 5, call near 0x4c4b00 ; VA=0065573B
c3_at 0x4724, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655740
c3_at 0x4726, 5, call near 0x7c39a0 ; VA=00655742
c3_at 0x472b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655747
c3_at 0x472d, 5, call near 0x7ced58 ; VA=00655749
c3_at 0x4732, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065574E
c3_at 0x4734, 5, call near 0x573a00 ; VA=00655750
c3_at 0x4739, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00655755
c3_at 0x473b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655757
c3_at 0x473d, 5, call near 0x7c76b8 ; VA=00655759
c3_at 0x4742, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065575E
c3_at 0x4744, 5, call near 0x573ad8 ; VA=00655760
c3_at 0x4749, 3, mov edx, dword [byte eax + 0x20] ; VA=00655765
c3_at 0x474c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655768
c3_at 0x474e, 5, call near 0x7c5368 ; VA=0065576A
c3_at 0x4753, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065576F
c3_at 0x4755, 5, call near 0x573ad8 ; VA=00655771
c3_at 0x475a, 3, mov edx, dword [byte eax + 0x24] ; VA=00655776
c3_at 0x475d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655779
c3_at 0x475f, 5, call near 0x7c5444 ; VA=0065577B
c3_at 0x4764, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655780
c3_at 0x4766, 5, call near 0x573ad8 ; VA=00655782
c3_at 0x476b, 3, mov edx, dword [byte eax + 0x50] ; VA=00655787
c3_at 0x476e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065578A
c3_at 0x4770, 5, call near 0x7c5958 ; VA=0065578C
c3_at 0x4775, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655791
c3_at 0x4777, 5, call near 0x573ad8 ; VA=00655793
c3_at 0x477c, 3, mov edx, dword [byte eax + 0x40] ; VA=00655798
c3_at 0x477f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065579B
c3_at 0x4781, 5, call near 0x7c5594 ; VA=0065579D
c3_at 0x4786, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006557A2
c3_at 0x4788, 5, call near 0x573ad8 ; VA=006557A4
c3_at 0x478d, 3, mov edx, dword [byte eax + 0x1c] ; VA=006557A9
c3_at 0x4790, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006557AC
c3_at 0x4792, 5, call near 0x7c6464 ; VA=006557AE
c3_at 0x4797, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006557B3
c3_at 0x4799, 5, call near 0x573ad8 ; VA=006557B5
c3_at 0x479e, 3, mov edx, dword [byte eax + 0x3c] ; VA=006557BA
c3_at 0x47a1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006557BD
c3_at 0x47a3, 5, call near 0x7c6368 ; VA=006557BF
c3_at 0x47a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006557C4
c3_at 0x47aa, 5, call near 0x573ad8 ; VA=006557C6
c3_at 0x47af, 3, mov edx, dword [byte eax + 0x44] ; VA=006557CB
c3_at 0x47b2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006557CE
c3_at 0x47b4, 5, call near 0x7c5640 ; VA=006557D0
c3_at 0x47b9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006557D5
c3_at 0x47bb, 5, call near 0x573ad8 ; VA=006557D7
c3_at 0x47c0, 3, mov edx, dword [byte eax + 0x2c] ; VA=006557DC
c3_at 0x47c3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006557DF
c3_at 0x47c5, 5, call near 0x7c5e44 ; VA=006557E1
c3_at 0x47ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006557E6
c3_at 0x47cc, 5, call near 0x573ad8 ; VA=006557E8
c3_at 0x47d1, 3, mov edx, dword [byte eax + 0x30] ; VA=006557ED
c3_at 0x47d4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006557F0
c3_at 0x47d6, 5, call near 0x7c5ec8 ; VA=006557F2
c3_at 0x47db, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006557F7
c3_at 0x47dd, 5, call near 0x573ad8 ; VA=006557F9
c3_at 0x47e2, 3, mov edx, dword [byte eax + 0x34] ; VA=006557FE
c3_at 0x47e5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655801
c3_at 0x47e7, 5, call near 0x7c5f54 ; VA=00655803
c3_at 0x47ec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655808
c3_at 0x47ee, 5, call near 0x573ad8 ; VA=0065580A
c3_at 0x47f3, 3, mov edx, dword [byte eax + 0x38] ; VA=0065580F
c3_at 0x47f6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655812
c3_at 0x47f8, 5, call near 0x7c5fe8 ; VA=00655814
c3_at 0x47fd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655819
c3_at 0x47ff, 5, call near 0x573ad8 ; VA=0065581B
c3_at 0x4804, 3, mov edx, dword [byte eax + 0x54] ; VA=00655820
c3_at 0x4807, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655823
c3_at 0x4809, 5, call near 0x7c63f0 ; VA=00655825
c3_at 0x480e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0065582A
c3_at 0x4810, 5, call near 0x7ced34 ; VA=0065582C
c3_at 0x4815, 3, lea edx, [byte ebp - 0xc] ; VA=00655831
c3_at 0x4818, 3, mov eax, dword [byte esi + 0x48] ; VA=00655834
c3_at 0x481b, 5, call near 0x890c7c ; VA=00655837
c3_at 0x4820, 3, lea edx, [byte ebp - 0x18] ; VA=0065583C
c3_at 0x4823, 3, mov eax, dword [byte esi + 0x4c] ; VA=0065583F
c3_at 0x4826, 5, call near 0x890d00 ; VA=00655842
c3_at 0x482b, 5, call near 0x705944 ; VA=00655847
c3_at 0x4830, 3, mov eax, dword [byte eax + 0x4c] ; VA=0065584C
c3_at 0x4833, 6, mov edx, dword [dword eax + 0xe0] ; VA=0065584F
c3_at 0x4839, 3, mov dword [byte ebp - 0x20], edx ; VA=00655855
c3_at 0x483c, 6, mov edx, dword [dword eax + 0xe4] ; VA=00655858
c3_at 0x4842, 3, mov dword [byte ebp - 0x1c], edx ; VA=0065585E
c3_at 0x4845, 7, mov dword [byte ebp - 0x28], strict dword 0xd2f1a9fc ; VA=00655861
c3_at 0x484c, 7, mov dword [byte ebp - 0x24], strict dword 0x3f50624d ; VA=00655868
c3_at 0x4853, 3, lea edx, [byte ebp - 0x28] ; VA=0065586F
c3_at 0x4856, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655872
c3_at 0x4858, 2, mov ecx, dword [eax] ; VA=00655874
c3_at 0x485a, 3, call dword [byte ecx + 0x30] ; VA=00655876
c3_at 0x485d, 1, pop esi ; VA=00655879
c3_at 0x485e, 1, pop ebx ; VA=0065587A
c3_at 0x485f, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0065587B
c3_at 0x4861, 1, pop ebp ; VA=0065587D
c3_at 0x4862, 3, ret 0xc ; VA=0065587E
opaque 0x4865, 0x254c81, 0x3
c3_at 0x4868, 1, push ebp ; VA=00655884
c3_at 0x4869, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655885
c3_at 0x486b, 3, add esp, strict byte -0x34 ; VA=00655887
c3_at 0x486e, 1, push ebx ; VA=0065588A
c3_at 0x486f, 1, push esi ; VA=0065588B
c3_at 0x4870, 1, push edi ; VA=0065588C
c3_at 0x4871, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065588D
c3_at 0x4873, 3, mov dword [byte ebp - 4], eax ; VA=0065588F
c3_at 0x4876, 5, call near 0x705944 ; VA=00655892
c3_at 0x487b, 3, mov edx, dword [byte ebp + 8] ; VA=00655897
c3_at 0x487e, 5, call near 0x706090 ; VA=0065589A
c3_at 0x4883, 3, mov dword [byte ebp - 0x14], eax ; VA=0065589F
c3_at 0x4886, 5, call near 0x705944 ; VA=006558A2
c3_at 0x488b, 3, mov edx, dword [byte ebp + 0xc] ; VA=006558A7
c3_at 0x488e, 5, call near 0x706180 ; VA=006558AA
c3_at 0x4893, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006558AF
c3_at 0x4895, 4, cmp dword [byte ebp - 0x14], strict byte 0 ; VA=006558B1
c3_at 0x4899, 2, je short 0x655924 ; VA=006558B5
c3_at 0x489b, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006558B7
c3_at 0x489d, 2, je short 0x655924 ; VA=006558B9
c3_at 0x489f, 7, mov dword [byte ebp - 0xc], strict dword 0x7f7fc99e ; VA=006558BB
c3_at 0x48a6, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006558C2
c3_at 0x48a8, 5, call near 0x78edec ; VA=006558C4
c3_at 0x48ad, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006558C9
c3_at 0x48af, 1, dec esi ; VA=006558CB
c3_at 0x48b0, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006558CC
c3_at 0x48b2, 2, jl short 0x655924 ; VA=006558CE
c3_at 0x48b4, 1, inc esi ; VA=006558D0
c3_at 0x48b5, 7, mov dword [byte ebp - 8], strict dword 0 ; VA=006558D1
c3_at 0x48bc, 3, mov edx, dword [byte ebp - 8] ; VA=006558D8
c3_at 0x48bf, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006558DB
c3_at 0x48c1, 5, call near 0x78e3e8 ; VA=006558DD
c3_at 0x48c6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006558E2
c3_at 0x48c8, 3, lea edx, [byte ebp - 0x24] ; VA=006558E4
c3_at 0x48cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006558E7
c3_at 0x48cd, 5, call near 0x4ca428 ; VA=006558E9
c3_at 0x48d2, 3, lea eax, [byte ebp - 0x24] ; VA=006558EE
c3_at 0x48d5, 1, push eax ; VA=006558F1
c3_at 0x48d6, 3, lea edx, [byte ebp - 0x34] ; VA=006558F2
c3_at 0x48d9, 3, mov eax, dword [byte ebp - 0x14] ; VA=006558F5
c3_at 0x48dc, 5, call near 0x4ca428 ; VA=006558F8
c3_at 0x48e1, 3, lea eax, [byte ebp - 0x34] ; VA=006558FD
c3_at 0x48e4, 1, pop edx ; VA=00655900
c3_at 0x48e5, 5, call near 0x4a396c ; VA=00655901
c3_at 0x48ea, 3, fstp dword [byte ebp - 0x10] ; VA=00655906
c3_at 0x48ed, 1, wait ; VA=00655909
c3_at 0x48ee, 3, fld dword [byte ebp - 0x10] ; VA=0065590A
c3_at 0x48f1, 3, fcomp dword [byte ebp - 0xc] ; VA=0065590D
c3_at 0x48f4, 2, fnstsw ax ; VA=00655910
c3_at 0x48f6, 1, sahf ; VA=00655912
c3_at 0x48f7, 2, jae short 0x65591e ; VA=00655913
c3_at 0x48f9, 3, mov eax, dword [byte ebp - 0x10] ; VA=00655915
c3_at 0x48fc, 3, mov dword [byte ebp - 0xc], eax ; VA=00655918
c3_at 0x48ff, 3, mov dword [byte ebp - 4], ebx ; VA=0065591B
c3_at 0x4902, 3, inc dword [byte ebp - 8] ; VA=0065591E
c3_at 0x4905, 1, dec esi ; VA=00655921
c3_at 0x4906, 2, jne short 0x6558d8 ; VA=00655922
c3_at 0x4908, 3, mov eax, dword [byte ebp - 4] ; VA=00655924
c3_at 0x490b, 1, pop edi ; VA=00655927
c3_at 0x490c, 1, pop esi ; VA=00655928
c3_at 0x490d, 1, pop ebx ; VA=00655929
c3_at 0x490e, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0065592A
c3_at 0x4910, 1, pop ebp ; VA=0065592C
c3_at 0x4911, 3, ret 8 ; VA=0065592D
c3_at 0x4914, 1, push ebp ; VA=00655930
c3_at 0x4915, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655931
c3_at 0x4917, 3, add esp, strict byte -0x34 ; VA=00655933
c3_at 0x491a, 1, push ebx ; VA=00655936
c3_at 0x491b, 1, push esi ; VA=00655937
c3_at 0x491c, 1, push edi ; VA=00655938
c3_at 0x491d, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=00655939
c3_at 0x4921, 5, call near 0x705944 ; VA=0065593D
c3_at 0x4926, 3, mov edx, dword [byte ebp + 8] ; VA=00655942
c3_at 0x4929, 5, call near 0x706090 ; VA=00655945
c3_at 0x492e, 3, mov dword [byte ebp - 8], eax ; VA=0065594A
c3_at 0x4931, 5, call near 0x705944 ; VA=0065594D
c3_at 0x4936, 3, mov edx, dword [byte ebp + 0xc] ; VA=00655952
c3_at 0x4939, 5, call near 0x706180 ; VA=00655955
c3_at 0x493e, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0065595A
c3_at 0x4940, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=0065595C
c3_at 0x4944, 2, je short 0x6559cf ; VA=00655960
c3_at 0x4946, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00655962
c3_at 0x4948, 2, je short 0x6559cf ; VA=00655964
c3_at 0x494a, 3, fld dword [byte ebp + 0x10] ; VA=00655966
c3_at 0x494d, 3, fmul dword [byte ebp + 0x10] ; VA=00655969
c3_at 0x4950, 3, fstp dword [byte ebp - 0xc] ; VA=0065596C
c3_at 0x4953, 1, wait ; VA=0065596F
c3_at 0x4954, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655970
c3_at 0x4956, 5, call near 0x78edec ; VA=00655972
c3_at 0x495b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655977
c3_at 0x495d, 1, dec ebx ; VA=00655979
c3_at 0x495e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065597A
c3_at 0x4960, 2, jl short 0x6559cf ; VA=0065597C
c3_at 0x4962, 1, inc ebx ; VA=0065597E
c3_at 0x4963, 7, mov dword [byte ebp - 0x14], strict dword 0 ; VA=0065597F
c3_at 0x496a, 3, mov edx, dword [byte ebp - 0x14] ; VA=00655986
c3_at 0x496d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655989
c3_at 0x496f, 5, call near 0x78e3e8 ; VA=0065598B
c3_at 0x4974, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00655990
c3_at 0x4976, 3, lea edx, [byte ebp - 0x24] ; VA=00655992
c3_at 0x4979, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00655995
c3_at 0x497b, 5, call near 0x4ca428 ; VA=00655997
c3_at 0x4980, 3, lea eax, [byte ebp - 0x24] ; VA=0065599C
c3_at 0x4983, 1, push eax ; VA=0065599F
c3_at 0x4984, 3, lea edx, [byte ebp - 0x34] ; VA=006559A0
c3_at 0x4987, 3, mov eax, dword [byte ebp - 8] ; VA=006559A3
c3_at 0x498a, 5, call near 0x4ca428 ; VA=006559A6
c3_at 0x498f, 3, lea eax, [byte ebp - 0x34] ; VA=006559AB
c3_at 0x4992, 1, pop edx ; VA=006559AE
c3_at 0x4993, 5, call near 0x4a396c ; VA=006559AF
c3_at 0x4998, 3, fstp dword [byte ebp - 0x10] ; VA=006559B4
c3_at 0x499b, 1, wait ; VA=006559B7
c3_at 0x499c, 3, fld dword [byte ebp - 0x10] ; VA=006559B8
c3_at 0x499f, 3, fcomp dword [byte ebp - 0xc] ; VA=006559BB
c3_at 0x49a2, 2, fnstsw ax ; VA=006559BE
c3_at 0x49a4, 1, sahf ; VA=006559C0
c3_at 0x49a5, 2, jae short 0x6559c9 ; VA=006559C1
c3_at 0x49a7, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=006559C3
c3_at 0x49ab, 2, jmp short 0x6559cf ; VA=006559C7
c3_at 0x49ad, 3, inc dword [byte ebp - 0x14] ; VA=006559C9
c3_at 0x49b0, 1, dec ebx ; VA=006559CC
c3_at 0x49b1, 2, jne short 0x655986 ; VA=006559CD
c3_at 0x49b3, 3, mov al, byte [byte ebp - 1] ; VA=006559CF
c3_at 0x49b6, 1, pop edi ; VA=006559D2
c3_at 0x49b7, 1, pop esi ; VA=006559D3
c3_at 0x49b8, 1, pop ebx ; VA=006559D4
c3_at 0x49b9, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006559D5
c3_at 0x49bb, 1, pop ebp ; VA=006559D7
c3_at 0x49bc, 3, ret 0xc ; VA=006559D8
opaque 0x49bf, 0x254ddb, 0x1
c3_at 0x49c0, 1, push ebp ; VA=006559DC
c3_at 0x49c1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006559DD
c3_at 0x49c3, 3, add esp, strict byte -0x10 ; VA=006559DF
c3_at 0x49c6, 1, push ebx ; VA=006559E2
c3_at 0x49c7, 1, push esi ; VA=006559E3
c3_at 0x49c8, 1, push edi ; VA=006559E4
c3_at 0x49c9, 3, mov edi, dword [byte ebp + 0x10] ; VA=006559E5
c3_at 0x49cc, 3, mov esi, dword [byte ebp + 0xc] ; VA=006559E8
c3_at 0x49cf, 5, call near 0x705944 ; VA=006559EB
c3_at 0x49d4, 3, mov edx, dword [byte ebp + 8] ; VA=006559F0
c3_at 0x49d7, 5, call near 0x706090 ; VA=006559F3
c3_at 0x49dc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006559F8
c3_at 0x49de, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006559FA
c3_at 0x49e0, 2, je short 0x655a1c ; VA=006559FC
c3_at 0x49e2, 3, lea edx, [byte ebp - 0x10] ; VA=006559FE
c3_at 0x49e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655A01
c3_at 0x49e7, 5, call near 0x4ca664 ; VA=00655A03
c3_at 0x49ec, 3, mov eax, dword [byte ebp - 0x10] ; VA=00655A08
c3_at 0x49ef, 2, mov dword [esi], eax ; VA=00655A0B
c3_at 0x49f1, 3, mov eax, dword [byte ebp - 0xc] ; VA=00655A0D
c3_at 0x49f4, 2, mov dword [edi], eax ; VA=00655A10
c3_at 0x49f6, 3, mov eax, dword [byte ebp + 0x14] ; VA=00655A12
c3_at 0x49f9, 3, mov edx, dword [byte ebp - 8] ; VA=00655A15
c3_at 0x49fc, 2, mov dword [eax], edx ; VA=00655A18
c3_at 0x49fe, 2, jmp short 0x655a2b ; VA=00655A1A
c3_at 0x4a00, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655A1C
c3_at 0x4a02, 2, mov dword [esi], eax ; VA=00655A1E
c3_at 0x4a04, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655A20
c3_at 0x4a06, 2, mov dword [edi], eax ; VA=00655A22
c3_at 0x4a08, 3, mov eax, dword [byte ebp + 0x14] ; VA=00655A24
c3_at 0x4a0b, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00655A27
c3_at 0x4a0d, 2, mov dword [eax], edx ; VA=00655A29
c3_at 0x4a0f, 1, pop edi ; VA=00655A2B
c3_at 0x4a10, 1, pop esi ; VA=00655A2C
c3_at 0x4a11, 1, pop ebx ; VA=00655A2D
c3_at 0x4a12, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00655A2E
c3_at 0x4a14, 1, pop ebp ; VA=00655A30
c3_at 0x4a15, 3, ret 0x10 ; VA=00655A31
c3_at 0x4a18, 1, push ebp ; VA=00655A34
c3_at 0x4a19, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655A35
c3_at 0x4a1b, 1, push ebx ; VA=00655A37
c3_at 0x4a1c, 1, push esi ; VA=00655A38
c3_at 0x4a1d, 3, mov esi, dword [byte ebp + 8] ; VA=00655A39
c3_at 0x4a20, 5, call near 0x705944 ; VA=00655A3C
c3_at 0x4a25, 3, mov edx, dword [byte ebp + 0xc] ; VA=00655A41
c3_at 0x4a28, 5, call near 0x706090 ; VA=00655A44
c3_at 0x4a2d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655A49
c3_at 0x4a2f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00655A4B
c3_at 0x4a31, 2, je short 0x655a6f ; VA=00655A4D
c3_at 0x4a33, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655A4F
c3_at 0x4a35, 5, call near 0x7c330c ; VA=00655A51
c3_at 0x4a3a, 2, c3rr 0x84, al, al ; test al, al ; VA=00655A56
c3_at 0x4a3c, 2, je short 0x655a6f ; VA=00655A58
c3_at 0x4a3e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655A5A
c3_at 0x4a40, 6, mov edx, dword [dword ebx + 0xc8] ; VA=00655A5C
c3_at 0x4a46, 3, mov edx, dword [byte edx + 0x28] ; VA=00655A62
c3_at 0x4a49, 3, mov edx, dword [byte edx + 0x18] ; VA=00655A65
c3_at 0x4a4c, 5, call near 0x405454 ; VA=00655A68
c3_at 0x4a51, 2, jmp short 0x655a76 ; VA=00655A6D
c3_at 0x4a53, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655A6F
c3_at 0x4a55, 5, call near 0x405400 ; VA=00655A71
c3_at 0x4a5a, 1, pop esi ; VA=00655A76
c3_at 0x4a5b, 1, pop ebx ; VA=00655A77
c3_at 0x4a5c, 1, pop ebp ; VA=00655A78
c3_at 0x4a5d, 3, ret 8 ; VA=00655A79
c3_at 0x4a60, 1, push ebp ; VA=00655A7C
c3_at 0x4a61, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655A7D
c3_at 0x4a63, 1, push ebx ; VA=00655A7F
c3_at 0x4a64, 5, call near 0x705944 ; VA=00655A80
c3_at 0x4a69, 3, mov edx, dword [byte ebp + 8] ; VA=00655A85
c3_at 0x4a6c, 5, call near 0x706090 ; VA=00655A88
c3_at 0x4a71, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655A8D
c3_at 0x4a73, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00655A8F
c3_at 0x4a75, 2, je short 0x655ab2 ; VA=00655A91
c3_at 0x4a77, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655A93
c3_at 0x4a79, 5, call near 0x7c330c ; VA=00655A95
c3_at 0x4a7e, 2, c3rr 0x84, al, al ; test al, al ; VA=00655A9A
c3_at 0x4a80, 2, je short 0x655ab2 ; VA=00655A9C
c3_at 0x4a82, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00655A9E
c3_at 0x4a88, 3, mov eax, dword [byte eax + 0x28] ; VA=00655AA4
c3_at 0x4a8b, 3, add eax, strict byte 0x18 ; VA=00655AA7
c3_at 0x4a8e, 3, mov edx, dword [byte ebp + 0xc] ; VA=00655AAA
c3_at 0x4a91, 5, call near 0x405454 ; VA=00655AAD
c3_at 0x4a96, 1, pop ebx ; VA=00655AB2
c3_at 0x4a97, 1, pop ebp ; VA=00655AB3
c3_at 0x4a98, 3, ret 8 ; VA=00655AB4
opaque 0x4a9b, 0x254eb7, 0x1
c3_at 0x4a9c, 1, push ebp ; VA=00655AB8
c3_at 0x4a9d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655AB9
c3_at 0x4a9f, 1, push ebx ; VA=00655ABB
c3_at 0x4aa0, 5, call near 0x705944 ; VA=00655ABC
c3_at 0x4aa5, 3, mov edx, dword [byte ebp + 8] ; VA=00655AC1
c3_at 0x4aa8, 5, call near 0x706090 ; VA=00655AC4
c3_at 0x4aad, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655AC9
c3_at 0x4aaf, 5, call near 0x705944 ; VA=00655ACB
c3_at 0x4ab4, 3, mov edx, dword [byte ebp + 0xc] ; VA=00655AD0
c3_at 0x4ab7, 5, call near 0x706180 ; VA=00655AD3
c3_at 0x4abc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00655AD8
c3_at 0x4abe, 2, je short 0x655af8 ; VA=00655ADA
c3_at 0x4ac0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655ADC
c3_at 0x4ac2, 2, je short 0x655af8 ; VA=00655ADE
c3_at 0x4ac4, 7, cmp dword [dword ebx + 0xa8], strict byte 0 ; VA=00655AE0
c3_at 0x4acb, 2, je short 0x655af8 ; VA=00655AE7
c3_at 0x4acd, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=00655AE9
c3_at 0x4acf, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00655AEB
c3_at 0x4ad1, 6, mov eax, dword [dword ebx + 0xa8] ; VA=00655AED
c3_at 0x4ad7, 5, call near 0x78ed10 ; VA=00655AF3
c3_at 0x4adc, 1, pop ebx ; VA=00655AF8
c3_at 0x4add, 1, pop ebp ; VA=00655AF9
c3_at 0x4ade, 3, ret 8 ; VA=00655AFA
opaque 0x4ae1, 0x254efd, 0x3
c3_at 0x4ae4, 1, push ebp ; VA=00655B00
c3_at 0x4ae5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655B01
c3_at 0x4ae7, 5, call near 0x705944 ; VA=00655B03
c3_at 0x4aec, 3, mov edx, dword [byte ebp + 8] ; VA=00655B08
c3_at 0x4aef, 5, call near 0x706090 ; VA=00655B0B
c3_at 0x4af4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655B10
c3_at 0x4af6, 2, je short 0x655b22 ; VA=00655B12
c3_at 0x4af8, 6, mov eax, dword [dword eax + 0xcc] ; VA=00655B14
c3_at 0x4afe, 6, mov eax, dword [dword eax + 0x160] ; VA=00655B1A
c3_at 0x4b04, 2, jmp short 0x655b24 ; VA=00655B20
c3_at 0x4b06, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655B22
c3_at 0x4b08, 1, pop ebp ; VA=00655B24
c3_at 0x4b09, 3, ret 4 ; VA=00655B25
c3_at 0x4b0c, 1, push ebp ; VA=00655B28
c3_at 0x4b0d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655B29
c3_at 0x4b0f, 5, call near 0x705944 ; VA=00655B2B
c3_at 0x4b14, 3, mov edx, dword [byte ebp + 8] ; VA=00655B30
c3_at 0x4b17, 5, call near 0x706090 ; VA=00655B33
c3_at 0x4b1c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655B38
c3_at 0x4b1e, 2, je short 0x655b55 ; VA=00655B3A
c3_at 0x4b20, 6, mov edx, dword [dword eax + 0xcc] ; VA=00655B3C
c3_at 0x4b26, 6, mov edx, dword [dword edx + 0x160] ; VA=00655B42
c3_at 0x4b2c, 2, c3rr 0x85, edx, edx ; test edx, edx ; VA=00655B48
c3_at 0x4b2e, 2, je short 0x655b51 ; VA=00655B4A
c3_at 0x4b30, 3, mov eax, dword [byte edx + 0x1c] ; VA=00655B4C
c3_at 0x4b33, 2, jmp short 0x655b57 ; VA=00655B4F
c3_at 0x4b35, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655B51
c3_at 0x4b37, 2, jmp short 0x655b57 ; VA=00655B53
c3_at 0x4b39, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655B55
c3_at 0x4b3b, 1, pop ebp ; VA=00655B57
c3_at 0x4b3c, 3, ret 4 ; VA=00655B58
opaque 0x4b3f, 0x254f5b, 0x1
c3_at 0x4b40, 1, push ebp ; VA=00655B5C
c3_at 0x4b41, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655B5D
c3_at 0x4b43, 2, push strict byte 0 ; VA=00655B5F
c3_at 0x4b45, 1, push ebx ; VA=00655B61
c3_at 0x4b46, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655B62
c3_at 0x4b48, 1, push ebp ; VA=00655B64
c3_at 0x4b49, 5, push strict dword 0x655bd8 ; VA=00655B65
c3_at 0x4b4e, 3, push dword fs:[eax] ; VA=00655B6A
c3_at 0x4b51, 3, mov dword fs:[eax], esp ; VA=00655B6D
c3_at 0x4b54, 5, call near 0x705944 ; VA=00655B70
c3_at 0x4b59, 3, mov edx, dword [byte ebp + 8] ; VA=00655B75
c3_at 0x4b5c, 5, call near 0x706090 ; VA=00655B78
c3_at 0x4b61, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655B7D
c3_at 0x4b63, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00655B7F
c3_at 0x4b65, 2, je short 0x655bc0 ; VA=00655B81
c3_at 0x4b67, 3, lea edx, [byte ebp - 4] ; VA=00655B83
c3_at 0x4b6a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655B86
c3_at 0x4b6c, 5, call near 0x7c7d48 ; VA=00655B88
c3_at 0x4b71, 3, mov eax, dword [byte ebp - 4] ; VA=00655B8D
c3_at 0x4b74, 1, push eax ; VA=00655B90
c3_at 0x4b75, 5, call near 0x705944 ; VA=00655B91
c3_at 0x4b7a, 3, mov eax, dword [byte eax + 0x4c] ; VA=00655B96
c3_at 0x4b7d, 6, mov eax, dword [dword eax + 0x168] ; VA=00655B99
c3_at 0x4b83, 1, pop edx ; VA=00655B9F
c3_at 0x4b84, 5, call near 0x747558 ; VA=00655BA0
c3_at 0x4b89, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655BA5
c3_at 0x4b8b, 5, call near 0x705944 ; VA=00655BA7
c3_at 0x4b90, 3, mov eax, dword [byte eax + 0x4c] ; VA=00655BAC
c3_at 0x4b93, 6, mov eax, dword [dword eax + 0x168] ; VA=00655BAF
c3_at 0x4b99, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00655BB5
c3_at 0x4b9b, 5, call near 0x7481e0 ; VA=00655BB7
c3_at 0x4ba0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655BBC
c3_at 0x4ba2, 2, jmp short 0x655bc2 ; VA=00655BBE
c3_at 0x4ba4, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00655BC0
c3_at 0x4ba6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655BC2
c3_at 0x4ba8, 1, pop edx ; VA=00655BC4
c3_at 0x4ba9, 1, pop ecx ; VA=00655BC5
c3_at 0x4baa, 1, pop ecx ; VA=00655BC6
c3_at 0x4bab, 3, mov dword fs:[eax], edx ; VA=00655BC7
c3_at 0x4bae, 5, push strict dword 0x655bdf ; VA=00655BCA
c3_at 0x4bb3, 3, lea eax, [byte ebp - 4] ; VA=00655BCF
c3_at 0x4bb6, 5, call near 0x405400 ; VA=00655BD2
c3_at 0x4bbb, 1, ret ; VA=00655BD7
opaque 0x4bbc, 0x254fd8, 0x10
c3_at 0x4bcc, 1, push ebp ; VA=00655BE8
c3_at 0x4bcd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655BE9
c3_at 0x4bcf, 5, call near 0x705944 ; VA=00655BEB
c3_at 0x4bd4, 3, mov edx, dword [byte ebp + 8] ; VA=00655BF0
c3_at 0x4bd7, 5, call near 0x706090 ; VA=00655BF3
c3_at 0x4bdc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655BF8
c3_at 0x4bde, 2, je short 0x655c0a ; VA=00655BFA
c3_at 0x4be0, 6, mov eax, dword [dword eax + 0xcc] ; VA=00655BFC
c3_at 0x4be6, 6, mov eax, dword [dword eax + 0x15c] ; VA=00655C02
c3_at 0x4bec, 2, jmp short 0x655c0c ; VA=00655C08
c3_at 0x4bee, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655C0A
c3_at 0x4bf0, 1, pop ebp ; VA=00655C0C
c3_at 0x4bf1, 3, ret 4 ; VA=00655C0D
c3_at 0x4bf4, 1, push ebp ; VA=00655C10
c3_at 0x4bf5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655C11
c3_at 0x4bf7, 5, call near 0x705944 ; VA=00655C13
c3_at 0x4bfc, 3, mov edx, dword [byte ebp + 8] ; VA=00655C18
c3_at 0x4bff, 5, call near 0x706090 ; VA=00655C1B
c3_at 0x4c04, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655C20
c3_at 0x4c06, 2, je short 0x655c31 ; VA=00655C22
c3_at 0x4c08, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00655C24
c3_at 0x4c0a, 6, mov eax, dword [dword eax + 0xcc] ; VA=00655C26
c3_at 0x4c10, 5, call near 0x7d6e70 ; VA=00655C2C
c3_at 0x4c15, 1, pop ebp ; VA=00655C31
c3_at 0x4c16, 3, ret 4 ; VA=00655C32
opaque 0x4c19, 0x255035, 0x3
c3_at 0x4c1c, 1, push ebp ; VA=00655C38
c3_at 0x4c1d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655C39
c3_at 0x4c1f, 1, push ecx ; VA=00655C3B
c3_at 0x4c20, 1, push ebx ; VA=00655C3C
c3_at 0x4c21, 1, push esi ; VA=00655C3D
c3_at 0x4c22, 1, push edi ; VA=00655C3E
c3_at 0x4c23, 5, call near 0x705944 ; VA=00655C3F
c3_at 0x4c28, 3, mov edx, dword [byte ebp + 8] ; VA=00655C44
c3_at 0x4c2b, 5, call near 0x706090 ; VA=00655C47
c3_at 0x4c30, 3, mov dword [byte ebp - 4], eax ; VA=00655C4C
c3_at 0x4c33, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=00655C4F
c3_at 0x4c37, 6, je near 0x655d13 ; VA=00655C53
c3_at 0x4c3d, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=00655C59
c3_at 0x4c3f, 3, mov eax, dword [byte ebp - 4] ; VA=00655C5B
c3_at 0x4c42, 5, call near 0x4cc3e4 ; VA=00655C5E
c3_at 0x4c47, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00655C63
c3_at 0x4c49, 3, mov ebx, dword [byte esi + 0xc] ; VA=00655C65
c3_at 0x4c4c, 1, dec ebx ; VA=00655C68
c3_at 0x4c4d, 3, cmp ebx, strict byte 0 ; VA=00655C69
c3_at 0x4c50, 2, jl short 0x655c99 ; VA=00655C6C
c3_at 0x4c52, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00655C6E
c3_at 0x4c54, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655C70
c3_at 0x4c56, 5, call near 0x4c49a8 ; VA=00655C72
c3_at 0x4c5b, 6, mov edx, dword [dword 0x6121c4] ; VA=00655C77
c3_at 0x4c61, 5, call near 0x40470c ; VA=00655C7D
c3_at 0x4c66, 2, c3rr 0x84, al, al ; test al, al ; VA=00655C82
c3_at 0x4c68, 2, je short 0x655c93 ; VA=00655C84
c3_at 0x4c6a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00655C86
c3_at 0x4c6c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655C88
c3_at 0x4c6e, 5, call near 0x4c49a8 ; VA=00655C8A
c3_at 0x4c73, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00655C8F
c3_at 0x4c75, 2, jmp short 0x655c99 ; VA=00655C91
c3_at 0x4c77, 1, dec ebx ; VA=00655C93
c3_at 0x4c78, 3, cmp ebx, strict byte -1 ; VA=00655C94
c3_at 0x4c7b, 2, jne short 0x655c6e ; VA=00655C97
c3_at 0x4c7d, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00655C99
c3_at 0x4c7f, 2, jne short 0x655d11 ; VA=00655C9B
c3_at 0x4c81, 3, mov eax, dword [byte ebp - 4] ; VA=00655C9D
c3_at 0x4c84, 5, call near 0x4cc3e4 ; VA=00655CA0
c3_at 0x4c89, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=00655CA5
c3_at 0x4c8b, 2, mov dl, strict byte 1 ; VA=00655CA7
c3_at 0x4c8d, 5, mov eax, dword [dword 0x6121c4] ; VA=00655CA9
c3_at 0x4c92, 5, call near 0x618d38 ; VA=00655CAE
c3_at 0x4c97, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00655CB3
c3_at 0x4c99, 4, cmp dword [byte ebp + 0xc], strict byte 0 ; VA=00655CB5
c3_at 0x4c9d, 2, jne short 0x655cd1 ; VA=00655CB9
c3_at 0x4c9f, 3, mov eax, dword [byte ebp - 4] ; VA=00655CBB
c3_at 0x4ca2, 5, call near 0x7c32ec ; VA=00655CBE
c3_at 0x4ca7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655CC3
c3_at 0x4ca9, 2, je short 0x655cd1 ; VA=00655CC5
c3_at 0x4cab, 3, mov eax, dword [byte ebp - 4] ; VA=00655CC7
c3_at 0x4cae, 5, call near 0x7c32ec ; VA=00655CCA
c3_at 0x4cb3, 2, jmp short 0x655ce1 ; VA=00655CCF
c3_at 0x4cb5, 3, mov eax, dword [byte ebp - 4] ; VA=00655CD1
c3_at 0x4cb8, 5, call near 0x7d0280 ; VA=00655CD4
c3_at 0x4cbd, 3, mov edx, dword [byte ebp + 0xc] ; VA=00655CD9
c3_at 0x4cc0, 5, call near 0x56a838 ; VA=00655CDC
c3_at 0x4cc5, 4, cmp byte [byte ebp + 0x14], strict byte 0 ; VA=00655CE1
c3_at 0x4cc9, 2, je short 0x655cf2 ; VA=00655CE5
c3_at 0x4ccb, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00655CE7
c3_at 0x4ccd, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00655CE9
c3_at 0x4ccf, 5, call near 0x618c1c ; VA=00655CEB
c3_at 0x4cd4, 2, jmp short 0x655cfb ; VA=00655CF0
c3_at 0x4cd6, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00655CF2
c3_at 0x4cd8, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00655CF4
c3_at 0x4cda, 5, call near 0x618c34 ; VA=00655CF6
c3_at 0x4cdf, 3, mov edx, dword [byte ebp + 0x10] ; VA=00655CFB
c3_at 0x4ce2, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00655CFE
c3_at 0x4ce4, 5, call near 0x618ca8 ; VA=00655D00
c3_at 0x4ce9, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00655D05
c3_at 0x4cec, 3, mov dword [byte edi + 0x14], eax ; VA=00655D08
c3_at 0x4cef, 3, mov al, byte [byte ebp + 0x18] ; VA=00655D0B
c3_at 0x4cf2, 3, mov byte [byte edi + 0x1d], al ; VA=00655D0E
c3_at 0x4cf5, 2, c3rr 0x8b, ebx, edi ; mov ebx, edi ; VA=00655D11
c3_at 0x4cf7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655D13
c3_at 0x4cf9, 1, pop edi ; VA=00655D15
c3_at 0x4cfa, 1, pop esi ; VA=00655D16
c3_at 0x4cfb, 1, pop ebx ; VA=00655D17
c3_at 0x4cfc, 1, pop ecx ; VA=00655D18
c3_at 0x4cfd, 1, pop ebp ; VA=00655D19
c3_at 0x4cfe, 3, ret 0x18 ; VA=00655D1A
opaque 0x4d01, 0x25511d, 0x3
c3_at 0x4d04, 1, push ebp ; VA=00655D20
c3_at 0x4d05, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655D21
c3_at 0x4d07, 1, push ebx ; VA=00655D23
c3_at 0x4d08, 1, push esi ; VA=00655D24
c3_at 0x4d09, 5, call near 0x705944 ; VA=00655D25
c3_at 0x4d0e, 3, mov edx, dword [byte ebp + 8] ; VA=00655D2A
c3_at 0x4d11, 5, call near 0x706090 ; VA=00655D2D
c3_at 0x4d16, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00655D32
c3_at 0x4d18, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00655D34
c3_at 0x4d1a, 2, je short 0x655d8b ; VA=00655D36
c3_at 0x4d1c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655D38
c3_at 0x4d1e, 5, call near 0x4cc40c ; VA=00655D3A
c3_at 0x4d23, 2, c3rr 0x84, al, al ; test al, al ; VA=00655D3F
c3_at 0x4d25, 2, je short 0x655d8b ; VA=00655D41
c3_at 0x4d27, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655D43
c3_at 0x4d29, 5, call near 0x4cc3e4 ; VA=00655D45
c3_at 0x4d2e, 3, mov ebx, dword [byte eax + 0xc] ; VA=00655D4A
c3_at 0x4d31, 1, dec ebx ; VA=00655D4D
c3_at 0x4d32, 3, cmp ebx, strict byte 0 ; VA=00655D4E
c3_at 0x4d35, 2, jl short 0x655d8b ; VA=00655D51
c3_at 0x4d37, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655D53
c3_at 0x4d39, 5, call near 0x4cc3e4 ; VA=00655D55
c3_at 0x4d3e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00655D5A
c3_at 0x4d40, 5, call near 0x4c49a8 ; VA=00655D5C
c3_at 0x4d45, 6, mov edx, dword [dword 0x6121c4] ; VA=00655D61
c3_at 0x4d4b, 5, call near 0x40470c ; VA=00655D67
c3_at 0x4d50, 2, c3rr 0x84, al, al ; test al, al ; VA=00655D6C
c3_at 0x4d52, 2, je short 0x655d85 ; VA=00655D6E
c3_at 0x4d54, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655D70
c3_at 0x4d56, 5, call near 0x4cc3e4 ; VA=00655D72
c3_at 0x4d5b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00655D77
c3_at 0x4d5d, 5, call near 0x4c49a8 ; VA=00655D79
c3_at 0x4d62, 2, mov dl, strict byte 1 ; VA=00655D7E
c3_at 0x4d64, 2, mov ecx, dword [eax] ; VA=00655D80
c3_at 0x4d66, 3, call dword [byte ecx - 4] ; VA=00655D82
c3_at 0x4d69, 1, dec ebx ; VA=00655D85
c3_at 0x4d6a, 3, cmp ebx, strict byte -1 ; VA=00655D86
c3_at 0x4d6d, 2, jne short 0x655d53 ; VA=00655D89
c3_at 0x4d6f, 1, pop esi ; VA=00655D8B
c3_at 0x4d70, 1, pop ebx ; VA=00655D8C
c3_at 0x4d71, 1, pop ebp ; VA=00655D8D
c3_at 0x4d72, 3, ret 4 ; VA=00655D8E
opaque 0x4d75, 0x255191, 0x3
c3_at 0x4d78, 1, push ebp ; VA=00655D94
c3_at 0x4d79, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655D95
c3_at 0x4d7b, 1, push ebx ; VA=00655D97
c3_at 0x4d7c, 5, call near 0x705944 ; VA=00655D98
c3_at 0x4d81, 3, mov edx, dword [byte ebp + 8] ; VA=00655D9D
c3_at 0x4d84, 5, call near 0x706090 ; VA=00655DA0
c3_at 0x4d89, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655DA5
c3_at 0x4d8b, 2, je short 0x655db0 ; VA=00655DA7
c3_at 0x4d8d, 5, call near 0x7cd02c ; VA=00655DA9
c3_at 0x4d92, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655DAE
c3_at 0x4d94, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655DB0
c3_at 0x4d96, 1, pop ebx ; VA=00655DB2
c3_at 0x4d97, 1, pop ebp ; VA=00655DB3
c3_at 0x4d98, 3, ret 4 ; VA=00655DB4
opaque 0x4d9b, 0x2551b7, 0x1
c3_at 0x4d9c, 1, push ebp ; VA=00655DB8
c3_at 0x4d9d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655DB9
c3_at 0x4d9f, 1, push ebx ; VA=00655DBB
c3_at 0x4da0, 1, push esi ; VA=00655DBC
c3_at 0x4da1, 5, call near 0x705944 ; VA=00655DBD
c3_at 0x4da6, 3, mov edx, dword [byte ebp + 8] ; VA=00655DC2
c3_at 0x4da9, 5, call near 0x706090 ; VA=00655DC5
c3_at 0x4dae, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655DCA
c3_at 0x4db0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00655DCC
c3_at 0x4db2, 2, je short 0x655df6 ; VA=00655DCE
c3_at 0x4db4, 6, mov esi, dword [dword ebx + 0xc8] ; VA=00655DD0
c3_at 0x4dba, 3, mov edx, dword [byte esi + 0x1c] ; VA=00655DD6
c3_at 0x4dbd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00655DD9
c3_at 0x4dbf, 5, call near 0x846754 ; VA=00655DDB
c3_at 0x4dc4, 2, c3rr 0x84, al, al ; test al, al ; VA=00655DE0
c3_at 0x4dc6, 2, je short 0x655df6 ; VA=00655DE2
c3_at 0x4dc8, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00655DE4
c3_at 0x4dce, 3, mov eax, dword [byte eax + 0x1c] ; VA=00655DEA
c3_at 0x4dd1, 3, mov dl, byte [byte ebp + 0xc] ; VA=00655DED
c3_at 0x4dd4, 6, mov byte [dword eax + 0x84], dl ; VA=00655DF0
c3_at 0x4dda, 1, pop esi ; VA=00655DF6
c3_at 0x4ddb, 1, pop ebx ; VA=00655DF7
c3_at 0x4ddc, 1, pop ebp ; VA=00655DF8
c3_at 0x4ddd, 3, ret 8 ; VA=00655DF9
c3_at 0x4de0, 1, push ebp ; VA=00655DFC
c3_at 0x4de1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655DFD
c3_at 0x4de3, 1, push ebx ; VA=00655DFF
c3_at 0x4de4, 5, call near 0x705944 ; VA=00655E00
c3_at 0x4de9, 3, mov edx, dword [byte ebp + 8] ; VA=00655E05
c3_at 0x4dec, 5, call near 0x706090 ; VA=00655E08
c3_at 0x4df1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655E0D
c3_at 0x4df3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00655E0F
c3_at 0x4df5, 2, je short 0x655e2f ; VA=00655E11
c3_at 0x4df7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655E13
c3_at 0x4df9, 5, call near 0x7cd02c ; VA=00655E15
c3_at 0x4dfe, 2, c3rr 0x84, al, al ; test al, al ; VA=00655E1A
c3_at 0x4e00, 2, je short 0x655e2f ; VA=00655E1C
c3_at 0x4e02, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00655E1E
c3_at 0x4e08, 3, mov eax, dword [byte eax + 0x1c] ; VA=00655E24
c3_at 0x4e0b, 6, mov al, byte [dword eax + 0x85] ; VA=00655E27
c3_at 0x4e11, 2, jmp short 0x655e31 ; VA=00655E2D
c3_at 0x4e13, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655E2F
c3_at 0x4e15, 1, pop ebx ; VA=00655E31
c3_at 0x4e16, 1, pop ebp ; VA=00655E32
c3_at 0x4e17, 3, ret 4 ; VA=00655E33
opaque 0x4e1a, 0x255236, 0x2
c3_at 0x4e1c, 1, push ebp ; VA=00655E38
c3_at 0x4e1d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655E39
c3_at 0x4e1f, 1, push ebx ; VA=00655E3B
c3_at 0x4e20, 5, call near 0x705944 ; VA=00655E3C
c3_at 0x4e25, 3, mov edx, dword [byte ebp + 8] ; VA=00655E41
c3_at 0x4e28, 5, call near 0x706090 ; VA=00655E44
c3_at 0x4e2d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655E49
c3_at 0x4e2f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00655E4B
c3_at 0x4e31, 2, je short 0x655e6c ; VA=00655E4D
c3_at 0x4e33, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655E4F
c3_at 0x4e35, 5, call near 0x7cd02c ; VA=00655E51
c3_at 0x4e3a, 2, c3rr 0x84, al, al ; test al, al ; VA=00655E56
c3_at 0x4e3c, 2, je short 0x655e6c ; VA=00655E58
c3_at 0x4e3e, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00655E5A
c3_at 0x4e44, 3, mov eax, dword [byte eax + 0x1c] ; VA=00655E60
c3_at 0x4e47, 3, mov dl, byte [byte ebp + 0xc] ; VA=00655E63
c3_at 0x4e4a, 6, mov byte [dword eax + 0x85], dl ; VA=00655E66
c3_at 0x4e50, 1, pop ebx ; VA=00655E6C
c3_at 0x4e51, 1, pop ebp ; VA=00655E6D
c3_at 0x4e52, 3, ret 8 ; VA=00655E6E
opaque 0x4e55, 0x255271, 0x3
c3_at 0x4e58, 1, push ebp ; VA=00655E74
c3_at 0x4e59, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655E75
c3_at 0x4e5b, 1, push ecx ; VA=00655E77
c3_at 0x4e5c, 5, call near 0x705944 ; VA=00655E78
c3_at 0x4e61, 3, mov edx, dword [byte ebp + 8] ; VA=00655E7D
c3_at 0x4e64, 5, call near 0x706090 ; VA=00655E80
c3_at 0x4e69, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655E85
c3_at 0x4e6b, 2, je short 0x655e9a ; VA=00655E87
c3_at 0x4e6d, 6, mov eax, dword [dword eax + 0xa4] ; VA=00655E89
c3_at 0x4e73, 6, mov eax, dword [dword eax + 0xf8] ; VA=00655E8F
c3_at 0x4e79, 3, mov dword [byte ebp - 4], eax ; VA=00655E95
c3_at 0x4e7c, 2, jmp short 0x655ea1 ; VA=00655E98
c3_at 0x4e7e, 7, mov dword [byte ebp - 4], strict dword 0x3f800000 ; VA=00655E9A
c3_at 0x4e85, 3, fld dword [byte ebp - 4] ; VA=00655EA1
c3_at 0x4e88, 1, pop ecx ; VA=00655EA4
c3_at 0x4e89, 1, pop ebp ; VA=00655EA5
c3_at 0x4e8a, 3, ret 4 ; VA=00655EA6
opaque 0x4e8d, 0x2552a9, 0x3
c3_at 0x4e90, 1, push ebp ; VA=00655EAC
c3_at 0x4e91, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655EAD
c3_at 0x4e93, 5, call near 0x705944 ; VA=00655EAF
c3_at 0x4e98, 3, mov edx, dword [byte ebp + 8] ; VA=00655EB4
c3_at 0x4e9b, 5, call near 0x706090 ; VA=00655EB7
c3_at 0x4ea0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655EBC
c3_at 0x4ea2, 2, je short 0x655ecf ; VA=00655EBE
c3_at 0x4ea4, 6, mov eax, dword [dword eax + 0xa4] ; VA=00655EC0
c3_at 0x4eaa, 3, mov edx, dword [byte ebp + 0xc] ; VA=00655EC6
c3_at 0x4ead, 6, mov dword [dword eax + 0xf8], edx ; VA=00655EC9
c3_at 0x4eb3, 1, pop ebp ; VA=00655ECF
c3_at 0x4eb4, 3, ret 8 ; VA=00655ED0
opaque 0x4eb7, 0x2552d3, 0x1
c3_at 0x4eb8, 1, push ebp ; VA=00655ED4
c3_at 0x4eb9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655ED5
c3_at 0x4ebb, 5, call near 0x705944 ; VA=00655ED7
c3_at 0x4ec0, 3, mov edx, dword [byte ebp + 8] ; VA=00655EDC
c3_at 0x4ec3, 5, call near 0x706090 ; VA=00655EDF
c3_at 0x4ec8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655EE4
c3_at 0x4eca, 2, je short 0x655ef6 ; VA=00655EE6
c3_at 0x4ecc, 6, mov eax, dword [dword eax + 0xcc] ; VA=00655EE8
c3_at 0x4ed2, 6, mov al, byte [dword eax + 0x108] ; VA=00655EEE
c3_at 0x4ed8, 2, jmp short 0x655ef8 ; VA=00655EF4
c3_at 0x4eda, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655EF6
c3_at 0x4edc, 1, pop ebp ; VA=00655EF8
c3_at 0x4edd, 3, ret 4 ; VA=00655EF9
c3_at 0x4ee0, 1, push ebp ; VA=00655EFC
c3_at 0x4ee1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655EFD
c3_at 0x4ee3, 5, call near 0x705944 ; VA=00655EFF
c3_at 0x4ee8, 3, mov edx, dword [byte ebp + 8] ; VA=00655F04
c3_at 0x4eeb, 5, call near 0x706090 ; VA=00655F07
c3_at 0x4ef0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655F0C
c3_at 0x4ef2, 2, je short 0x655f1f ; VA=00655F0E
c3_at 0x4ef4, 6, mov eax, dword [dword eax + 0xcc] ; VA=00655F10
c3_at 0x4efa, 3, mov dl, byte [byte ebp + 0xc] ; VA=00655F16
c3_at 0x4efd, 6, mov byte [dword eax + 0x108], dl ; VA=00655F19
c3_at 0x4f03, 1, pop ebp ; VA=00655F1F
c3_at 0x4f04, 3, ret 8 ; VA=00655F20
opaque 0x4f07, 0x255323, 0x1
c3_at 0x4f08, 1, push ebp ; VA=00655F24
c3_at 0x4f09, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655F25
c3_at 0x4f0b, 5, call near 0x705944 ; VA=00655F27
c3_at 0x4f10, 3, mov edx, dword [byte ebp + 8] ; VA=00655F2C
c3_at 0x4f13, 5, call near 0x706090 ; VA=00655F2F
c3_at 0x4f18, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655F34
c3_at 0x4f1a, 2, je short 0x655f3f ; VA=00655F36
c3_at 0x4f1c, 5, call near 0x7c76ec ; VA=00655F38
c3_at 0x4f21, 2, jmp short 0x655f41 ; VA=00655F3D
c3_at 0x4f23, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655F3F
c3_at 0x4f25, 1, pop ebp ; VA=00655F41
c3_at 0x4f26, 3, ret 4 ; VA=00655F42
opaque 0x4f29, 0x255345, 0x3
c3_at 0x4f2c, 1, push ebp ; VA=00655F48
c3_at 0x4f2d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655F49
c3_at 0x4f2f, 1, push ebx ; VA=00655F4B
c3_at 0x4f30, 5, call near 0x705944 ; VA=00655F4C
c3_at 0x4f35, 3, mov edx, dword [byte ebp + 8] ; VA=00655F51
c3_at 0x4f38, 5, call near 0x706090 ; VA=00655F54
c3_at 0x4f3d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655F59
c3_at 0x4f3f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00655F5B
c3_at 0x4f41, 2, je short 0x655f8e ; VA=00655F5D
c3_at 0x4f43, 3, mov edx, dword [byte ebp + 0xc] ; VA=00655F5F
c3_at 0x4f46, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655F62
c3_at 0x4f48, 5, call near 0x7c76fc ; VA=00655F64
c3_at 0x4f4d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655F69
c3_at 0x4f4f, 5, call near 0x7c76a8 ; VA=00655F6B
c3_at 0x4f54, 6, mov eax, dword [dword eax + 0x98] ; VA=00655F70
c3_at 0x4f5a, 6, cmp eax, dword [dword ebx + 0xa4] ; VA=00655F76
c3_at 0x4f60, 2, jne short 0x655f8e ; VA=00655F7C
c3_at 0x4f62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655F7E
c3_at 0x4f64, 5, call near 0x7c76a8 ; VA=00655F80
c3_at 0x4f69, 3, mov edx, dword [byte ebp + 0xc] ; VA=00655F85
c3_at 0x4f6c, 6, mov dword [dword eax + 0xe4], edx ; VA=00655F88
c3_at 0x4f72, 1, pop ebx ; VA=00655F8E
c3_at 0x4f73, 1, pop ebp ; VA=00655F8F
c3_at 0x4f74, 3, ret 8 ; VA=00655F90
opaque 0x4f77, 0x255393, 0x1
c3_at 0x4f78, 1, push ebp ; VA=00655F94
c3_at 0x4f79, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655F95
c3_at 0x4f7b, 5, call near 0x705944 ; VA=00655F97
c3_at 0x4f80, 3, mov edx, dword [byte ebp + 8] ; VA=00655F9C
c3_at 0x4f83, 5, call near 0x706090 ; VA=00655F9F
c3_at 0x4f88, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00655FA4
c3_at 0x4f8a, 2, je short 0x655faf ; VA=00655FA6
c3_at 0x4f8c, 5, call near 0x7c770c ; VA=00655FA8
c3_at 0x4f91, 2, jmp short 0x655fb1 ; VA=00655FAD
c3_at 0x4f93, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00655FAF
c3_at 0x4f95, 1, pop ebp ; VA=00655FB1
c3_at 0x4f96, 3, ret 4 ; VA=00655FB2
opaque 0x4f99, 0x2553b5, 0x3
c3_at 0x4f9c, 1, push ebp ; VA=00655FB8
c3_at 0x4f9d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00655FB9
c3_at 0x4f9f, 1, push ebx ; VA=00655FBB
c3_at 0x4fa0, 5, call near 0x705944 ; VA=00655FBC
c3_at 0x4fa5, 3, mov edx, dword [byte ebp + 8] ; VA=00655FC1
c3_at 0x4fa8, 5, call near 0x706090 ; VA=00655FC4
c3_at 0x4fad, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00655FC9
c3_at 0x4faf, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00655FCB
c3_at 0x4fb1, 2, je short 0x655ffe ; VA=00655FCD
c3_at 0x4fb3, 3, mov edx, dword [byte ebp + 0xc] ; VA=00655FCF
c3_at 0x4fb6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655FD2
c3_at 0x4fb8, 5, call near 0x7c771c ; VA=00655FD4
c3_at 0x4fbd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655FD9
c3_at 0x4fbf, 5, call near 0x7c76a8 ; VA=00655FDB
c3_at 0x4fc4, 6, mov eax, dword [dword eax + 0x98] ; VA=00655FE0
c3_at 0x4fca, 6, cmp eax, dword [dword ebx + 0xa4] ; VA=00655FE6
c3_at 0x4fd0, 2, jne short 0x655ffe ; VA=00655FEC
c3_at 0x4fd2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00655FEE
c3_at 0x4fd4, 5, call near 0x7c76a8 ; VA=00655FF0
c3_at 0x4fd9, 3, mov edx, dword [byte ebp + 0xc] ; VA=00655FF5
c3_at 0x4fdc, 6, mov dword [dword eax + 0xe8], edx ; VA=00655FF8
c3_at 0x4fe2, 1, pop ebx ; VA=00655FFE
c3_at 0x4fe3, 1, pop ebp ; VA=00655FFF
c3_at 0x4fe4, 3, ret 8 ; VA=00656000
opaque 0x4fe7, 0x255403, 0x1
c3_at 0x4fe8, 1, push ebp ; VA=00656004
c3_at 0x4fe9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656005
c3_at 0x4feb, 5, call near 0x705944 ; VA=00656007
c3_at 0x4ff0, 3, mov edx, dword [byte ebp + 8] ; VA=0065600C
c3_at 0x4ff3, 5, call near 0x706090 ; VA=0065600F
c3_at 0x4ff8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00656014
c3_at 0x4ffa, 2, je short 0x65601f ; VA=00656016
c3_at 0x4ffc, 5, call near 0x7c774c ; VA=00656018
c3_at 0x5001, 2, jmp short 0x656021 ; VA=0065601D
c3_at 0x5003, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065601F
c3_at 0x5005, 1, pop ebp ; VA=00656021
c3_at 0x5006, 3, ret 4 ; VA=00656022
opaque 0x5009, 0x255425, 0x3
c3_at 0x500c, 1, push ebp ; VA=00656028
c3_at 0x500d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656029
c3_at 0x500f, 1, push ebx ; VA=0065602B
c3_at 0x5010, 5, call near 0x705944 ; VA=0065602C
c3_at 0x5015, 3, mov edx, dword [byte ebp + 8] ; VA=00656031
c3_at 0x5018, 5, call near 0x706090 ; VA=00656034
c3_at 0x501d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656039
c3_at 0x501f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065603B
c3_at 0x5021, 2, je short 0x65606e ; VA=0065603D
c3_at 0x5023, 3, mov edx, dword [byte ebp + 0xc] ; VA=0065603F
c3_at 0x5026, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656042
c3_at 0x5028, 5, call near 0x7c775c ; VA=00656044
c3_at 0x502d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656049
c3_at 0x502f, 5, call near 0x7c76a8 ; VA=0065604B
c3_at 0x5034, 6, mov eax, dword [dword eax + 0x98] ; VA=00656050
c3_at 0x503a, 6, cmp eax, dword [dword ebx + 0xa4] ; VA=00656056
c3_at 0x5040, 2, jne short 0x65606e ; VA=0065605C
c3_at 0x5042, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065605E
c3_at 0x5044, 5, call near 0x7c76a8 ; VA=00656060
c3_at 0x5049, 3, mov edx, dword [byte ebp + 0xc] ; VA=00656065
c3_at 0x504c, 6, mov dword [dword eax + 0x124], edx ; VA=00656068
c3_at 0x5052, 1, pop ebx ; VA=0065606E
c3_at 0x5053, 1, pop ebp ; VA=0065606F
c3_at 0x5054, 3, ret 8 ; VA=00656070
opaque 0x5057, 0x255473, 0x1
c3_at 0x5058, 1, push ebp ; VA=00656074
c3_at 0x5059, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656075
c3_at 0x505b, 5, call near 0x705944 ; VA=00656077
c3_at 0x5060, 3, mov edx, dword [byte ebp + 8] ; VA=0065607C
c3_at 0x5063, 5, call near 0x706090 ; VA=0065607F
c3_at 0x5068, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00656084
c3_at 0x506a, 2, je short 0x656096 ; VA=00656086
c3_at 0x506c, 6, mov eax, dword [dword eax + 0xa4] ; VA=00656088
c3_at 0x5072, 6, mov eax, dword [dword eax + 0xc0] ; VA=0065608E
c3_at 0x5078, 2, jmp short 0x656098 ; VA=00656094
c3_at 0x507a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656096
c3_at 0x507c, 1, pop ebp ; VA=00656098
c3_at 0x507d, 3, ret 4 ; VA=00656099
c3_at 0x5080, 1, push ebp ; VA=0065609C
c3_at 0x5081, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065609D
c3_at 0x5083, 5, call near 0x705944 ; VA=0065609F
c3_at 0x5088, 3, mov edx, dword [byte ebp + 8] ; VA=006560A4
c3_at 0x508b, 5, call near 0x706090 ; VA=006560A7
c3_at 0x5090, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006560AC
c3_at 0x5092, 2, je short 0x6560bf ; VA=006560AE
c3_at 0x5094, 6, mov eax, dword [dword eax + 0xa4] ; VA=006560B0
c3_at 0x509a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006560B6
c3_at 0x509d, 6, mov dword [dword eax + 0xc0], edx ; VA=006560B9
c3_at 0x50a3, 1, pop ebp ; VA=006560BF
c3_at 0x50a4, 3, ret 8 ; VA=006560C0
opaque 0x50a7, 0x2554c3, 0x1
c3_at 0x50a8, 1, push ebp ; VA=006560C4
c3_at 0x50a9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006560C5
c3_at 0x50ab, 5, call near 0x705944 ; VA=006560C7
c3_at 0x50b0, 3, mov edx, dword [byte ebp + 8] ; VA=006560CC
c3_at 0x50b3, 5, call near 0x706090 ; VA=006560CF
c3_at 0x50b8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006560D4
c3_at 0x50ba, 2, je short 0x6560e6 ; VA=006560D6
c3_at 0x50bc, 6, mov eax, dword [dword eax + 0xa4] ; VA=006560D8
c3_at 0x50c2, 6, mov eax, dword [dword eax + 0xc4] ; VA=006560DE
c3_at 0x50c8, 2, jmp short 0x6560e8 ; VA=006560E4
c3_at 0x50ca, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006560E6
c3_at 0x50cc, 1, pop ebp ; VA=006560E8
c3_at 0x50cd, 3, ret 4 ; VA=006560E9
c3_at 0x50d0, 1, push ebp ; VA=006560EC
c3_at 0x50d1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006560ED
c3_at 0x50d3, 5, call near 0x705944 ; VA=006560EF
c3_at 0x50d8, 3, mov edx, dword [byte ebp + 8] ; VA=006560F4
c3_at 0x50db, 5, call near 0x706090 ; VA=006560F7
c3_at 0x50e0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006560FC
c3_at 0x50e2, 2, je short 0x65610f ; VA=006560FE
c3_at 0x50e4, 6, mov eax, dword [dword eax + 0xa4] ; VA=00656100
c3_at 0x50ea, 3, mov edx, dword [byte ebp + 0xc] ; VA=00656106
c3_at 0x50ed, 6, mov dword [dword eax + 0xc4], edx ; VA=00656109
c3_at 0x50f3, 1, pop ebp ; VA=0065610F
c3_at 0x50f4, 3, ret 8 ; VA=00656110
opaque 0x50f7, 0x255513, 0x1
c3_at 0x50f8, 1, push ebp ; VA=00656114
c3_at 0x50f9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656115
c3_at 0x50fb, 5, call near 0x705944 ; VA=00656117
c3_at 0x5100, 3, mov edx, dword [byte ebp + 8] ; VA=0065611C
c3_at 0x5103, 5, call near 0x706090 ; VA=0065611F
c3_at 0x5108, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00656124
c3_at 0x510a, 2, je short 0x656136 ; VA=00656126
c3_at 0x510c, 6, mov eax, dword [dword eax + 0xa4] ; VA=00656128
c3_at 0x5112, 6, mov eax, dword [dword eax + 0xc8] ; VA=0065612E
c3_at 0x5118, 2, jmp short 0x656138 ; VA=00656134
c3_at 0x511a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656136
c3_at 0x511c, 1, pop ebp ; VA=00656138
c3_at 0x511d, 3, ret 4 ; VA=00656139
c3_at 0x5120, 1, push ebp ; VA=0065613C
c3_at 0x5121, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065613D
c3_at 0x5123, 1, push ebx ; VA=0065613F
c3_at 0x5124, 5, call near 0x705944 ; VA=00656140
c3_at 0x5129, 3, mov edx, dword [byte ebp + 8] ; VA=00656145
c3_at 0x512c, 5, call near 0x706090 ; VA=00656148
c3_at 0x5131, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065614D
c3_at 0x5133, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065614F
c3_at 0x5135, 2, je short 0x656187 ; VA=00656151
c3_at 0x5137, 6, mov eax, dword [dword ebx + 0xa4] ; VA=00656153
c3_at 0x513d, 3, mov edx, dword [byte ebp + 0xc] ; VA=00656159
c3_at 0x5140, 6, mov dword [dword eax + 0xc8], edx ; VA=0065615C
c3_at 0x5146, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656162
c3_at 0x5148, 5, call near 0x7c76a8 ; VA=00656164
c3_at 0x514d, 6, mov eax, dword [dword eax + 0x98] ; VA=00656169
c3_at 0x5153, 6, cmp eax, dword [dword ebx + 0xa4] ; VA=0065616F
c3_at 0x5159, 2, jne short 0x656187 ; VA=00656175
c3_at 0x515b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656177
c3_at 0x515d, 5, call near 0x7c76a8 ; VA=00656179
c3_at 0x5162, 3, mov edx, dword [byte ebp + 0xc] ; VA=0065617E
c3_at 0x5165, 6, mov dword [dword eax + 0x128], edx ; VA=00656181
c3_at 0x516b, 1, pop ebx ; VA=00656187
c3_at 0x516c, 1, pop ebp ; VA=00656188
c3_at 0x516d, 3, ret 8 ; VA=00656189
c3_at 0x5170, 1, push ebp ; VA=0065618C
c3_at 0x5171, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065618D
c3_at 0x5173, 5, call near 0x705944 ; VA=0065618F
c3_at 0x5178, 3, mov edx, dword [byte ebp + 8] ; VA=00656194
c3_at 0x517b, 5, call near 0x706090 ; VA=00656197
c3_at 0x5180, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065619C
c3_at 0x5182, 2, je short 0x6561ae ; VA=0065619E
c3_at 0x5184, 6, mov eax, dword [dword eax + 0xa4] ; VA=006561A0
c3_at 0x518a, 6, mov eax, dword [dword eax + 0xcc] ; VA=006561A6
c3_at 0x5190, 2, jmp short 0x6561b0 ; VA=006561AC
c3_at 0x5192, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006561AE
c3_at 0x5194, 1, pop ebp ; VA=006561B0
c3_at 0x5195, 3, ret 4 ; VA=006561B1
c3_at 0x5198, 1, push ebp ; VA=006561B4
c3_at 0x5199, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006561B5
c3_at 0x519b, 1, push ebx ; VA=006561B7
c3_at 0x519c, 5, call near 0x705944 ; VA=006561B8
c3_at 0x51a1, 3, mov edx, dword [byte ebp + 8] ; VA=006561BD
c3_at 0x51a4, 5, call near 0x706090 ; VA=006561C0
c3_at 0x51a9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006561C5
c3_at 0x51ab, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006561C7
c3_at 0x51ad, 2, je short 0x6561ff ; VA=006561C9
c3_at 0x51af, 6, mov eax, dword [dword ebx + 0xa4] ; VA=006561CB
c3_at 0x51b5, 3, mov edx, dword [byte ebp + 0xc] ; VA=006561D1
c3_at 0x51b8, 6, mov dword [dword eax + 0xcc], edx ; VA=006561D4
c3_at 0x51be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006561DA
c3_at 0x51c0, 5, call near 0x7c76a8 ; VA=006561DC
c3_at 0x51c5, 6, mov eax, dword [dword eax + 0x98] ; VA=006561E1
c3_at 0x51cb, 6, cmp eax, dword [dword ebx + 0xa4] ; VA=006561E7
c3_at 0x51d1, 2, jne short 0x6561ff ; VA=006561ED
c3_at 0x51d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006561EF
c3_at 0x51d5, 5, call near 0x7c76a8 ; VA=006561F1
c3_at 0x51da, 3, mov edx, dword [byte ebp + 0xc] ; VA=006561F6
c3_at 0x51dd, 6, mov dword [dword eax + 0x12c], edx ; VA=006561F9
c3_at 0x51e3, 1, pop ebx ; VA=006561FF
c3_at 0x51e4, 1, pop ebp ; VA=00656200
c3_at 0x51e5, 3, ret 8 ; VA=00656201
c3_at 0x51e8, 1, push ebp ; VA=00656204
c3_at 0x51e9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656205
c3_at 0x51eb, 1, push ebx ; VA=00656207
c3_at 0x51ec, 5, call near 0x705944 ; VA=00656208
c3_at 0x51f1, 3, mov edx, dword [byte ebp + 8] ; VA=0065620D
c3_at 0x51f4, 5, call near 0x706090 ; VA=00656210
c3_at 0x51f9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656215
c3_at 0x51fb, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656217
c3_at 0x51fd, 2, je short 0x65622a ; VA=00656219
c3_at 0x51ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065621B
c3_at 0x5201, 5, call near 0x7c76a8 ; VA=0065621D
c3_at 0x5206, 6, mov eax, dword [dword eax + 0x100] ; VA=00656222
c3_at 0x520c, 2, jmp short 0x65622c ; VA=00656228
c3_at 0x520e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065622A
c3_at 0x5210, 1, pop ebx ; VA=0065622C
c3_at 0x5211, 1, pop ebp ; VA=0065622D
c3_at 0x5212, 3, ret 4 ; VA=0065622E
opaque 0x5215, 0x255631, 0x3
c3_at 0x5218, 1, push ebp ; VA=00656234
c3_at 0x5219, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656235
c3_at 0x521b, 1, push ebx ; VA=00656237
c3_at 0x521c, 5, call near 0x705944 ; VA=00656238
c3_at 0x5221, 3, mov edx, dword [byte ebp + 8] ; VA=0065623D
c3_at 0x5224, 5, call near 0x706090 ; VA=00656240
c3_at 0x5229, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656245
c3_at 0x522b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656247
c3_at 0x522d, 2, je short 0x65625b ; VA=00656249
c3_at 0x522f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065624B
c3_at 0x5231, 5, call near 0x7c76a8 ; VA=0065624D
c3_at 0x5236, 3, mov edx, dword [byte ebp + 0xc] ; VA=00656252
c3_at 0x5239, 6, mov dword [dword eax + 0x100], edx ; VA=00656255
c3_at 0x523f, 1, pop ebx ; VA=0065625B
c3_at 0x5240, 1, pop ebp ; VA=0065625C
c3_at 0x5241, 3, ret 8 ; VA=0065625D
c3_at 0x5244, 1, push ebp ; VA=00656260
c3_at 0x5245, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656261
c3_at 0x5247, 1, push ebx ; VA=00656263
c3_at 0x5248, 5, call near 0x705944 ; VA=00656264
c3_at 0x524d, 3, mov edx, dword [byte ebp + 8] ; VA=00656269
c3_at 0x5250, 5, call near 0x706090 ; VA=0065626C
c3_at 0x5255, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656271
c3_at 0x5257, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656273
c3_at 0x5259, 2, je short 0x6562ab ; VA=00656275
c3_at 0x525b, 6, mov eax, dword [dword ebx + 0xa4] ; VA=00656277
c3_at 0x5261, 3, mov edx, dword [byte ebp + 0xc] ; VA=0065627D
c3_at 0x5264, 6, mov dword [dword eax + 0xb8], edx ; VA=00656280
c3_at 0x526a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656286
c3_at 0x526c, 5, call near 0x7c76a8 ; VA=00656288
c3_at 0x5271, 6, mov eax, dword [dword eax + 0x98] ; VA=0065628D
c3_at 0x5277, 6, cmp eax, dword [dword ebx + 0xa4] ; VA=00656293
c3_at 0x527d, 2, jne short 0x6562ab ; VA=00656299
c3_at 0x527f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065629B
c3_at 0x5281, 5, call near 0x7c76a8 ; VA=0065629D
c3_at 0x5286, 3, mov edx, dword [byte ebp + 0xc] ; VA=006562A2
c3_at 0x5289, 6, mov dword [dword eax + 0xf4], edx ; VA=006562A5
c3_at 0x528f, 1, pop ebx ; VA=006562AB
c3_at 0x5290, 1, pop ebp ; VA=006562AC
c3_at 0x5291, 3, ret 8 ; VA=006562AD
c3_at 0x5294, 1, push ebp ; VA=006562B0
c3_at 0x5295, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006562B1
c3_at 0x5297, 1, push ebx ; VA=006562B3
c3_at 0x5298, 1, push esi ; VA=006562B4
c3_at 0x5299, 1, push edi ; VA=006562B5
c3_at 0x529a, 3, mov edi, dword [byte ebp + 0x14] ; VA=006562B6
c3_at 0x529d, 3, mov esi, dword [byte ebp + 0x10] ; VA=006562B9
c3_at 0x52a0, 5, call near 0x705944 ; VA=006562BC
c3_at 0x52a5, 3, mov edx, dword [byte ebp + 8] ; VA=006562C1
c3_at 0x52a8, 5, call near 0x706090 ; VA=006562C4
c3_at 0x52ad, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006562C9
c3_at 0x52af, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006562CB
c3_at 0x52b1, 2, je short 0x65631d ; VA=006562CD
c3_at 0x52b3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006562CF
c3_at 0x52b5, 5, call near 0x7c76a8 ; VA=006562D1
c3_at 0x52ba, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006562D6
c3_at 0x52bc, 2, je short 0x65631d ; VA=006562D8
c3_at 0x52be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006562DA
c3_at 0x52c0, 5, call near 0x7c76a8 ; VA=006562DC
c3_at 0x52c5, 7, cmp dword [dword eax + 0x120], strict byte 0 ; VA=006562E1
c3_at 0x52cc, 2, je short 0x65631d ; VA=006562E8
c3_at 0x52ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006562EA
c3_at 0x52d0, 5, call near 0x7c76a8 ; VA=006562EC
c3_at 0x52d5, 6, mov eax, dword [dword eax + 0x120] ; VA=006562F1
c3_at 0x52db, 3, mov edx, dword [byte ebp + 0xc] ; VA=006562F7
c3_at 0x52de, 5, call near 0x5515a8 ; VA=006562FA
c3_at 0x52e3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006562FF
c3_at 0x52e5, 2, je short 0x656311 ; VA=00656301
c3_at 0x52e7, 2, mov dl, strict byte 1 ; VA=00656303
c3_at 0x52e9, 3, mov ecx, dword [byte eax + 0x10] ; VA=00656305
c3_at 0x52ec, 2, mov dword [esi], ecx ; VA=00656308
c3_at 0x52ee, 3, mov eax, dword [byte eax + 0x14] ; VA=0065630A
c3_at 0x52f1, 2, mov dword [edi], eax ; VA=0065630D
c3_at 0x52f3, 2, jmp short 0x656327 ; VA=0065630F
c3_at 0x52f5, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00656311
c3_at 0x52f7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656313
c3_at 0x52f9, 2, mov dword [esi], eax ; VA=00656315
c3_at 0x52fb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656317
c3_at 0x52fd, 2, mov dword [edi], eax ; VA=00656319
c3_at 0x52ff, 2, jmp short 0x656327 ; VA=0065631B
c3_at 0x5301, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0065631D
c3_at 0x5303, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065631F
c3_at 0x5305, 2, mov dword [esi], eax ; VA=00656321
c3_at 0x5307, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656323
c3_at 0x5309, 2, mov dword [edi], eax ; VA=00656325
c3_at 0x530b, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=00656327
c3_at 0x530d, 1, pop edi ; VA=00656329
c3_at 0x530e, 1, pop esi ; VA=0065632A
c3_at 0x530f, 1, pop ebx ; VA=0065632B
c3_at 0x5310, 1, pop ebp ; VA=0065632C
c3_at 0x5311, 3, ret 0x10 ; VA=0065632D
c3_at 0x5314, 1, push ebp ; VA=00656330
c3_at 0x5315, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656331
c3_at 0x5317, 3, add esp, strict byte -0xc ; VA=00656333
c3_at 0x531a, 1, push ebx ; VA=00656336
c3_at 0x531b, 1, push esi ; VA=00656337
c3_at 0x531c, 1, push edi ; VA=00656338
c3_at 0x531d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656339
c3_at 0x531f, 3, mov dword [byte ebp - 4], eax ; VA=0065633B
c3_at 0x5322, 5, call near 0x705944 ; VA=0065633E
c3_at 0x5327, 3, mov edx, dword [byte ebp + 8] ; VA=00656343
c3_at 0x532a, 5, call near 0x706090 ; VA=00656346
c3_at 0x532f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065634B
c3_at 0x5331, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065634D
c3_at 0x5333, 6, je near 0x6563d9 ; VA=0065634F
c3_at 0x5339, 7, cmp dword [dword ebx + 0xd4], strict byte 0 ; VA=00656355
c3_at 0x5340, 2, je short 0x6563d9 ; VA=0065635C
c3_at 0x5342, 6, mov eax, dword [dword ebx + 0xd4] ; VA=0065635E
c3_at 0x5348, 3, mov eax, dword [byte eax + 0xc] ; VA=00656364
c3_at 0x534b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00656367
c3_at 0x534e, 5, call near 0x86eb38 ; VA=0065636A
c3_at 0x5353, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0065636F
c3_at 0x5355, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00656371
c3_at 0x5357, 2, je short 0x6563d9 ; VA=00656373
c3_at 0x5359, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00656375
c3_at 0x535b, 5, call near 0x86e5e4 ; VA=00656377
c3_at 0x5360, 1, dec eax ; VA=0065637C
c3_at 0x5361, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065637D
c3_at 0x5363, 2, jl short 0x6563d9 ; VA=0065637F
c3_at 0x5365, 1, inc eax ; VA=00656381
c3_at 0x5366, 3, mov dword [byte ebp - 0xc], eax ; VA=00656382
c3_at 0x5369, 7, mov dword [byte ebp - 8], strict dword 0 ; VA=00656385
c3_at 0x5370, 3, mov edx, dword [byte ebp - 8] ; VA=0065638C
c3_at 0x5373, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0065638F
c3_at 0x5375, 5, call near 0x86e560 ; VA=00656391
c3_at 0x537a, 3, mov eax, dword [byte eax + 8] ; VA=00656396
c3_at 0x537d, 1, push eax ; VA=00656399
c3_at 0x537e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065639A
c3_at 0x5380, 5, call near 0x7c76a8 ; VA=0065639C
c3_at 0x5385, 6, mov eax, dword [dword eax + 0x120] ; VA=006563A1
c3_at 0x538b, 1, pop edx ; VA=006563A7
c3_at 0x538c, 5, call near 0x5515a8 ; VA=006563A8
c3_at 0x5391, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006563AD
c3_at 0x5393, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006563AF
c3_at 0x5395, 2, je short 0x6563d1 ; VA=006563B1
c3_at 0x5397, 3, mov edx, dword [byte ebp - 8] ; VA=006563B3
c3_at 0x539a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006563B6
c3_at 0x539c, 5, call near 0x86e560 ; VA=006563B8
c3_at 0x53a1, 3, mov ecx, dword [byte eax + 0xc] ; VA=006563BD
c3_at 0x53a4, 3, mov eax, dword [byte esi + 0x14] ; VA=006563C0
c3_at 0x53a7, 3, sub eax, dword [byte esi + 0x10] ; VA=006563C3
c3_at 0x53aa, 1, cdq ; VA=006563C6
c3_at 0x53ab, 2, c3rr 0x33, eax, edx ; xor eax, edx ; VA=006563C7
c3_at 0x53ad, 2, c3rr 0x2b, eax, edx ; sub eax, edx ; VA=006563C9
c3_at 0x53af, 3, imul ecx, eax ; VA=006563CB
c3_at 0x53b2, 3, add dword [byte ebp - 4], ecx ; VA=006563CE
c3_at 0x53b5, 3, inc dword [byte ebp - 8] ; VA=006563D1
c3_at 0x53b8, 3, dec dword [byte ebp - 0xc] ; VA=006563D4
c3_at 0x53bb, 2, jne short 0x65638c ; VA=006563D7
c3_at 0x53bd, 3, mov eax, dword [byte ebp - 4] ; VA=006563D9
c3_at 0x53c0, 1, pop edi ; VA=006563DC
c3_at 0x53c1, 1, pop esi ; VA=006563DD
c3_at 0x53c2, 1, pop ebx ; VA=006563DE
c3_at 0x53c3, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006563DF
c3_at 0x53c5, 1, pop ebp ; VA=006563E1
c3_at 0x53c6, 3, ret 8 ; VA=006563E2
opaque 0x53c9, 0x2557e5, 0x3
c3_at 0x53cc, 1, push ebp ; VA=006563E8
c3_at 0x53cd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006563E9
c3_at 0x53cf, 3, add esp, strict byte -0xc ; VA=006563EB
c3_at 0x53d2, 1, push ebx ; VA=006563EE
c3_at 0x53d3, 1, push esi ; VA=006563EF
c3_at 0x53d4, 1, push edi ; VA=006563F0
c3_at 0x53d5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006563F1
c3_at 0x53d7, 3, mov dword [byte ebp - 4], eax ; VA=006563F3
c3_at 0x53da, 5, call near 0x705944 ; VA=006563F6
c3_at 0x53df, 3, mov edx, dword [byte ebp + 8] ; VA=006563FB
c3_at 0x53e2, 5, call near 0x706090 ; VA=006563FE
c3_at 0x53e7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656403
c3_at 0x53e9, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656405
c3_at 0x53eb, 6, je near 0x6564fe ; VA=00656407
c3_at 0x53f1, 7, cmp dword [dword ebx + 0xd4], strict byte 0 ; VA=0065640D
c3_at 0x53f8, 6, je near 0x6564fe ; VA=00656414
c3_at 0x53fe, 6, mov eax, dword [dword ebx + 0xd4] ; VA=0065641A
c3_at 0x5404, 5, call near 0x86f740 ; VA=00656420
c3_at 0x5409, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00656425
c3_at 0x540b, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00656427
c3_at 0x540d, 6, je near 0x6564fe ; VA=00656429
c3_at 0x5413, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065642F
c3_at 0x5415, 5, call near 0x7c770c ; VA=00656431
c3_at 0x541a, 1, push eax ; VA=00656436
c3_at 0x541b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656437
c3_at 0x541d, 5, call near 0x7c76ec ; VA=00656439
c3_at 0x5422, 1, pop edx ; VA=0065643E
c3_at 0x5423, 1, xchg edx, eax ; VA=0065643F
c3_at 0x5424, 2, c3rr 0x2b, eax, edx ; sub eax, edx ; VA=00656440
c3_at 0x5426, 1, cdq ; VA=00656442
c3_at 0x5427, 2, c3rr 0x33, eax, edx ; xor eax, edx ; VA=00656443
c3_at 0x5429, 2, c3rr 0x2b, eax, edx ; sub eax, edx ; VA=00656445
c3_at 0x542b, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00656447
c3_at 0x542d, 6, mov eax, dword [dword ebx + 0xd4] ; VA=00656449
c3_at 0x5433, 5, call near 0x86f750 ; VA=0065644F
c3_at 0x5438, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00656454
c3_at 0x543a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00656456
c3_at 0x543c, 5, call near 0x86e560 ; VA=00656458
c3_at 0x5441, 3, mov eax, dword [byte eax + 0xc] ; VA=0065645D
c3_at 0x5444, 1, push eax ; VA=00656460
c3_at 0x5445, 6, mov eax, dword [dword ebx + 0xd4] ; VA=00656461
c3_at 0x544b, 5, call near 0x86f760 ; VA=00656467
c3_at 0x5450, 1, pop edx ; VA=0065646C
c3_at 0x5451, 2, c3rr 0x2b, edx, eax ; sub edx, eax ; VA=0065646D
c3_at 0x5453, 1, inc edx ; VA=0065646F
c3_at 0x5454, 3, imul esi, edx ; VA=00656470
c3_at 0x5457, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656473
c3_at 0x5459, 5, call near 0x7c772c ; VA=00656475
c3_at 0x545e, 1, push eax ; VA=0065647A
c3_at 0x545f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065647B
c3_at 0x5461, 5, call near 0x7c76ec ; VA=0065647D
c3_at 0x5466, 1, pop edx ; VA=00656482
c3_at 0x5467, 1, xchg edx, eax ; VA=00656483
c3_at 0x5468, 2, c3rr 0x2b, eax, edx ; sub eax, edx ; VA=00656484
c3_at 0x546a, 1, cdq ; VA=00656486
c3_at 0x546b, 2, c3rr 0x33, eax, edx ; xor eax, edx ; VA=00656487
c3_at 0x546d, 2, c3rr 0x2b, eax, edx ; sub eax, edx ; VA=00656489
c3_at 0x546f, 2, c3rr 0x2b, esi, eax ; sub esi, eax ; VA=0065648B
c3_at 0x5471, 3, add dword [byte ebp - 4], esi ; VA=0065648D
c3_at 0x5474, 6, mov eax, dword [dword ebx + 0xd4] ; VA=00656490
c3_at 0x547a, 5, call near 0x86f750 ; VA=00656496
c3_at 0x547f, 1, inc eax ; VA=0065649B
c3_at 0x5480, 1, push eax ; VA=0065649C
c3_at 0x5481, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0065649D
c3_at 0x5483, 5, call near 0x86e5e4 ; VA=0065649F
c3_at 0x5488, 1, dec eax ; VA=006564A4
c3_at 0x5489, 1, pop edx ; VA=006564A5
c3_at 0x548a, 2, c3rr 0x2b, eax, edx ; sub eax, edx ; VA=006564A6
c3_at 0x548c, 2, jl short 0x6564fe ; VA=006564A8
c3_at 0x548e, 1, inc eax ; VA=006564AA
c3_at 0x548f, 3, mov dword [byte ebp - 0xc], eax ; VA=006564AB
c3_at 0x5492, 3, mov dword [byte ebp - 8], edx ; VA=006564AE
c3_at 0x5495, 3, mov edx, dword [byte ebp - 8] ; VA=006564B1
c3_at 0x5498, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006564B4
c3_at 0x549a, 5, call near 0x86e560 ; VA=006564B6
c3_at 0x549f, 3, mov eax, dword [byte eax + 8] ; VA=006564BB
c3_at 0x54a2, 1, push eax ; VA=006564BE
c3_at 0x54a3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006564BF
c3_at 0x54a5, 5, call near 0x7c76a8 ; VA=006564C1
c3_at 0x54aa, 6, mov eax, dword [dword eax + 0x120] ; VA=006564C6
c3_at 0x54b0, 1, pop edx ; VA=006564CC
c3_at 0x54b1, 5, call near 0x5515a8 ; VA=006564CD
c3_at 0x54b6, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006564D2
c3_at 0x54b8, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006564D4
c3_at 0x54ba, 2, je short 0x6564f6 ; VA=006564D6
c3_at 0x54bc, 3, mov edx, dword [byte ebp - 8] ; VA=006564D8
c3_at 0x54bf, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006564DB
c3_at 0x54c1, 5, call near 0x86e560 ; VA=006564DD
c3_at 0x54c6, 3, mov ecx, dword [byte eax + 0xc] ; VA=006564E2
c3_at 0x54c9, 3, mov eax, dword [byte esi + 0x14] ; VA=006564E5
c3_at 0x54cc, 3, sub eax, dword [byte esi + 0x10] ; VA=006564E8
c3_at 0x54cf, 1, cdq ; VA=006564EB
c3_at 0x54d0, 2, c3rr 0x33, eax, edx ; xor eax, edx ; VA=006564EC
c3_at 0x54d2, 2, c3rr 0x2b, eax, edx ; sub eax, edx ; VA=006564EE
c3_at 0x54d4, 3, imul ecx, eax ; VA=006564F0
c3_at 0x54d7, 3, add dword [byte ebp - 4], ecx ; VA=006564F3
c3_at 0x54da, 3, inc dword [byte ebp - 8] ; VA=006564F6
c3_at 0x54dd, 3, dec dword [byte ebp - 0xc] ; VA=006564F9
c3_at 0x54e0, 2, jne short 0x6564b1 ; VA=006564FC
c3_at 0x54e2, 3, mov eax, dword [byte ebp - 4] ; VA=006564FE
c3_at 0x54e5, 1, pop edi ; VA=00656501
c3_at 0x54e6, 1, pop esi ; VA=00656502
c3_at 0x54e7, 1, pop ebx ; VA=00656503
c3_at 0x54e8, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00656504
c3_at 0x54ea, 1, pop ebp ; VA=00656506
c3_at 0x54eb, 3, ret 4 ; VA=00656507
opaque 0x54ee, 0x25590a, 0x2
c3_at 0x54f0, 1, push ebp ; VA=0065650C
c3_at 0x54f1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065650D
c3_at 0x54f3, 5, call near 0x705944 ; VA=0065650F
c3_at 0x54f8, 3, mov edx, dword [byte ebp + 8] ; VA=00656514
c3_at 0x54fb, 5, call near 0x706090 ; VA=00656517
c3_at 0x5500, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065651C
c3_at 0x5502, 2, je short 0x65652e ; VA=0065651E
c3_at 0x5504, 6, mov eax, dword [dword eax + 0xa4] ; VA=00656520
c3_at 0x550a, 6, mov al, byte [dword eax + 0x128] ; VA=00656526
c3_at 0x5510, 2, jmp short 0x656530 ; VA=0065652C
c3_at 0x5512, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065652E
c3_at 0x5514, 1, pop ebp ; VA=00656530
c3_at 0x5515, 3, ret 4 ; VA=00656531
c3_at 0x5518, 1, push ebp ; VA=00656534
c3_at 0x5519, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656535
c3_at 0x551b, 5, call near 0x705944 ; VA=00656537
c3_at 0x5520, 3, mov edx, dword [byte ebp + 8] ; VA=0065653C
c3_at 0x5523, 5, call near 0x706090 ; VA=0065653F
c3_at 0x5528, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00656544
c3_at 0x552a, 2, je short 0x656557 ; VA=00656546
c3_at 0x552c, 6, mov eax, dword [dword eax + 0xa4] ; VA=00656548
c3_at 0x5532, 3, mov dl, byte [byte ebp + 0xc] ; VA=0065654E
c3_at 0x5535, 6, mov byte [dword eax + 0x128], dl ; VA=00656551
c3_at 0x553b, 1, pop ebp ; VA=00656557
c3_at 0x553c, 3, ret 8 ; VA=00656558
opaque 0x553f, 0x25595b, 0x1
c3_at 0x5540, 1, push ebp ; VA=0065655C
c3_at 0x5541, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065655D
c3_at 0x5543, 1, push ebx ; VA=0065655F
c3_at 0x5544, 1, push esi ; VA=00656560
c3_at 0x5545, 3, mov esi, dword [byte ebp + 0x10] ; VA=00656561
c3_at 0x5548, 3, mov ebx, dword [byte ebp + 0xc] ; VA=00656564
c3_at 0x554b, 5, call near 0x705944 ; VA=00656567
c3_at 0x5550, 3, mov edx, dword [byte ebp + 8] ; VA=0065656C
c3_at 0x5553, 5, call near 0x706090 ; VA=0065656F
c3_at 0x5558, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00656574
c3_at 0x555a, 2, je short 0x65659b ; VA=00656576
c3_at 0x555c, 6, mov edx, dword [dword eax + 0xa4] ; VA=00656578
c3_at 0x5562, 6, mov ecx, dword [dword edx + 0x12c] ; VA=0065657E
c3_at 0x5568, 2, mov dword [ebx], ecx ; VA=00656584
c3_at 0x556a, 6, mov ecx, dword [dword edx + 0x130] ; VA=00656586
c3_at 0x5570, 2, mov dword [esi], ecx ; VA=0065658C
c3_at 0x5572, 6, mov eax, dword [dword edx + 0x134] ; VA=0065658E
c3_at 0x5578, 3, mov edx, dword [byte ebp + 0x14] ; VA=00656594
c3_at 0x557b, 2, mov dword [edx], eax ; VA=00656597
c3_at 0x557d, 2, jmp short 0x6565b0 ; VA=00656599
c3_at 0x557f, 6, mov dword [ebx], strict dword 0xffffffff ; VA=0065659B
c3_at 0x5585, 6, mov dword [esi], strict dword 0xffffffff ; VA=006565A1
c3_at 0x558b, 3, mov eax, dword [byte ebp + 0x14] ; VA=006565A7
c3_at 0x558e, 6, mov dword [eax], strict dword 0xffffffff ; VA=006565AA
c3_at 0x5594, 1, pop esi ; VA=006565B0
c3_at 0x5595, 1, pop ebx ; VA=006565B1
c3_at 0x5596, 1, pop ebp ; VA=006565B2
c3_at 0x5597, 3, ret 0x10 ; VA=006565B3
opaque 0x559a, 0x2559b6, 0x2
c3_at 0x559c, 1, push ebp ; VA=006565B8
c3_at 0x559d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006565B9
c3_at 0x559f, 5, call near 0x705944 ; VA=006565BB
c3_at 0x55a4, 3, mov edx, dword [byte ebp + 8] ; VA=006565C0
c3_at 0x55a7, 5, call near 0x706090 ; VA=006565C3
c3_at 0x55ac, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006565C8
c3_at 0x55ae, 2, je short 0x6565ed ; VA=006565CA
c3_at 0x55b0, 6, mov edx, dword [dword eax + 0xa4] ; VA=006565CC
c3_at 0x55b6, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006565D2
c3_at 0x55b9, 6, mov dword [dword edx + 0x12c], ecx ; VA=006565D5
c3_at 0x55bf, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006565DB
c3_at 0x55c2, 6, mov dword [dword edx + 0x130], ecx ; VA=006565DE
c3_at 0x55c8, 3, mov eax, dword [byte ebp + 0x14] ; VA=006565E4
c3_at 0x55cb, 6, mov dword [dword edx + 0x134], eax ; VA=006565E7
c3_at 0x55d1, 1, pop ebp ; VA=006565ED
c3_at 0x55d2, 3, ret 0x10 ; VA=006565EE
opaque 0x55d5, 0x2559f1, 0x3
c3_at 0x55d8, 1, push ebp ; VA=006565F4
c3_at 0x55d9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006565F5
c3_at 0x55db, 1, push ebx ; VA=006565F7
c3_at 0x55dc, 5, call near 0x705944 ; VA=006565F8
c3_at 0x55e1, 3, mov edx, dword [byte ebp + 8] ; VA=006565FD
c3_at 0x55e4, 5, call near 0x706090 ; VA=00656600
c3_at 0x55e9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656605
c3_at 0x55eb, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656607
c3_at 0x55ed, 2, je short 0x65662c ; VA=00656609
c3_at 0x55ef, 3, mov eax, dword [byte ebp + 0x10] ; VA=0065660B
c3_at 0x55f2, 1, push eax ; VA=0065660E
c3_at 0x55f3, 5, call near 0x705944 ; VA=0065660F
c3_at 0x55f8, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656614
c3_at 0x55fb, 3, mov eax, dword [byte eax + 0x50] ; VA=00656617
c3_at 0x55fe, 6, mov eax, dword [dword eax + 0x90] ; VA=0065661A
c3_at 0x5604, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00656620
c3_at 0x5607, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00656623
c3_at 0x5609, 5, call near 0x761bf8 ; VA=00656625
c3_at 0x560e, 2, jmp short 0x65662e ; VA=0065662A
c3_at 0x5610, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065662C
c3_at 0x5612, 1, pop ebx ; VA=0065662E
c3_at 0x5613, 1, pop ebp ; VA=0065662F
c3_at 0x5614, 3, ret 0xc ; VA=00656630
opaque 0x5617, 0x255a33, 0x1
c3_at 0x5618, 1, push ebp ; VA=00656634
c3_at 0x5619, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656635
c3_at 0x561b, 1, push ebx ; VA=00656637
c3_at 0x561c, 5, call near 0x705944 ; VA=00656638
c3_at 0x5621, 3, mov edx, dword [byte ebp + 8] ; VA=0065663D
c3_at 0x5624, 5, call near 0x706090 ; VA=00656640
c3_at 0x5629, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656645
c3_at 0x562b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656647
c3_at 0x562d, 2, je short 0x65666c ; VA=00656649
c3_at 0x562f, 3, mov eax, dword [byte ebp + 0x10] ; VA=0065664B
c3_at 0x5632, 1, push eax ; VA=0065664E
c3_at 0x5633, 5, call near 0x705944 ; VA=0065664F
c3_at 0x5638, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656654
c3_at 0x563b, 3, mov eax, dword [byte eax + 0x50] ; VA=00656657
c3_at 0x563e, 6, mov eax, dword [dword eax + 0x88] ; VA=0065665A
c3_at 0x5644, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00656660
c3_at 0x5647, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00656663
c3_at 0x5649, 5, call near 0x7609a4 ; VA=00656665
c3_at 0x564e, 2, jmp short 0x65666e ; VA=0065666A
c3_at 0x5650, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065666C
c3_at 0x5652, 1, pop ebx ; VA=0065666E
c3_at 0x5653, 1, pop ebp ; VA=0065666F
c3_at 0x5654, 3, ret 0xc ; VA=00656670
opaque 0x5657, 0x255a73, 0x1
c3_at 0x5658, 1, push ebp ; VA=00656674
c3_at 0x5659, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656675
c3_at 0x565b, 1, push ebx ; VA=00656677
c3_at 0x565c, 1, push esi ; VA=00656678
c3_at 0x565d, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00656679
c3_at 0x565f, 5, call near 0x705944 ; VA=0065667B
c3_at 0x5664, 3, mov edx, dword [byte ebp + 8] ; VA=00656680
c3_at 0x5667, 5, call near 0x706090 ; VA=00656683
c3_at 0x566c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00656688
c3_at 0x566e, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0065668A
c3_at 0x5670, 2, je short 0x6566ef ; VA=0065668C
c3_at 0x5672, 3, mov eax, dword [byte ebp + 0x10] ; VA=0065668E
c3_at 0x5675, 1, push eax ; VA=00656691
c3_at 0x5676, 5, call near 0x705944 ; VA=00656692
c3_at 0x567b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656697
c3_at 0x567e, 3, mov eax, dword [byte eax + 0x50] ; VA=0065669A
c3_at 0x5681, 6, mov eax, dword [dword eax + 0x88] ; VA=0065669D
c3_at 0x5687, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006566A3
c3_at 0x568a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006566A6
c3_at 0x568c, 5, call near 0x7609a4 ; VA=006566A8
c3_at 0x5691, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006566AD
c3_at 0x5693, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006566AF
c3_at 0x5695, 6, mov edx, dword [dword 0x87df3c] ; VA=006566B1
c3_at 0x569b, 5, call near 0x40470c ; VA=006566B7
c3_at 0x56a0, 2, c3rr 0x84, al, al ; test al, al ; VA=006566BC
c3_at 0x56a2, 2, je short 0x6566ef ; VA=006566BE
c3_at 0x56a4, 3, push dword [byte ebp + 0x14] ; VA=006566C0
c3_at 0x56a7, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=006566C3
c3_at 0x56a9, 3, mov eax, dword [byte esi + 0x14] ; VA=006566C5
c3_at 0x56ac, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006566C8
c3_at 0x56ae, 5, call near 0x890d34 ; VA=006566CA
c3_at 0x56b3, 3, push dword [byte ebp + 0x18] ; VA=006566CF
c3_at 0x56b6, 3, mov eax, dword [byte esi + 0x14] ; VA=006566D2
c3_at 0x56b9, 5, mov edx, strict dword 1 ; VA=006566D5
c3_at 0x56be, 5, call near 0x890d34 ; VA=006566DA
c3_at 0x56c3, 3, push dword [byte ebp + 0x1c] ; VA=006566DF
c3_at 0x56c6, 3, mov eax, dword [byte esi + 0x14] ; VA=006566E2
c3_at 0x56c9, 5, mov edx, strict dword 2 ; VA=006566E5
c3_at 0x56ce, 5, call near 0x890d34 ; VA=006566EA
c3_at 0x56d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006566EF
c3_at 0x56d5, 1, pop esi ; VA=006566F1
c3_at 0x56d6, 1, pop ebx ; VA=006566F2
c3_at 0x56d7, 1, pop ebp ; VA=006566F3
c3_at 0x56d8, 3, ret 0x18 ; VA=006566F4
opaque 0x56db, 0x255af7, 0x1
c3_at 0x56dc, 1, push ebp ; VA=006566F8
c3_at 0x56dd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006566F9
c3_at 0x56df, 1, push ebx ; VA=006566FB
c3_at 0x56e0, 1, push esi ; VA=006566FC
c3_at 0x56e1, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006566FD
c3_at 0x56e3, 5, call near 0x705944 ; VA=006566FF
c3_at 0x56e8, 3, mov edx, dword [byte ebp + 8] ; VA=00656704
c3_at 0x56eb, 5, call near 0x706090 ; VA=00656707
c3_at 0x56f0, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0065670C
c3_at 0x56f2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0065670E
c3_at 0x56f4, 2, je short 0x65674a ; VA=00656710
c3_at 0x56f6, 3, mov eax, dword [byte ebp + 0x10] ; VA=00656712
c3_at 0x56f9, 1, push eax ; VA=00656715
c3_at 0x56fa, 5, call near 0x705944 ; VA=00656716
c3_at 0x56ff, 3, mov eax, dword [byte eax + 0x4c] ; VA=0065671B
c3_at 0x5702, 3, mov eax, dword [byte eax + 0x50] ; VA=0065671E
c3_at 0x5705, 6, mov eax, dword [dword eax + 0x88] ; VA=00656721
c3_at 0x570b, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00656727
c3_at 0x570e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0065672A
c3_at 0x5710, 5, call near 0x7609a4 ; VA=0065672C
c3_at 0x5715, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656731
c3_at 0x5717, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656733
c3_at 0x5719, 6, mov edx, dword [dword 0x87df3c] ; VA=00656735
c3_at 0x571f, 5, call near 0x40470c ; VA=0065673B
c3_at 0x5724, 2, c3rr 0x84, al, al ; test al, al ; VA=00656740
c3_at 0x5726, 2, je short 0x65674a ; VA=00656742
c3_at 0x5728, 3, mov eax, dword [byte ebp + 0x14] ; VA=00656744
c3_at 0x572b, 3, mov dword [byte ebx + 0x20], eax ; VA=00656747
c3_at 0x572e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065674A
c3_at 0x5730, 1, pop esi ; VA=0065674C
c3_at 0x5731, 1, pop ebx ; VA=0065674D
c3_at 0x5732, 1, pop ebp ; VA=0065674E
c3_at 0x5733, 3, ret 0x10 ; VA=0065674F
opaque 0x5736, 0x255b52, 0x2
c3_at 0x5738, 1, push ebp ; VA=00656754
c3_at 0x5739, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656755
c3_at 0x573b, 1, push ebx ; VA=00656757
c3_at 0x573c, 1, push esi ; VA=00656758
c3_at 0x573d, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00656759
c3_at 0x573f, 5, call near 0x705944 ; VA=0065675B
c3_at 0x5744, 3, mov edx, dword [byte ebp + 8] ; VA=00656760
c3_at 0x5747, 5, call near 0x706090 ; VA=00656763
c3_at 0x574c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00656768
c3_at 0x574e, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0065676A
c3_at 0x5750, 2, je short 0x6567a6 ; VA=0065676C
c3_at 0x5752, 3, mov eax, dword [byte ebp + 0x10] ; VA=0065676E
c3_at 0x5755, 1, push eax ; VA=00656771
c3_at 0x5756, 5, call near 0x705944 ; VA=00656772
c3_at 0x575b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656777
c3_at 0x575e, 3, mov eax, dword [byte eax + 0x50] ; VA=0065677A
c3_at 0x5761, 6, mov eax, dword [dword eax + 0x88] ; VA=0065677D
c3_at 0x5767, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00656783
c3_at 0x576a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00656786
c3_at 0x576c, 5, call near 0x7609a4 ; VA=00656788
c3_at 0x5771, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065678D
c3_at 0x5773, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065678F
c3_at 0x5775, 6, mov edx, dword [dword 0x87df3c] ; VA=00656791
c3_at 0x577b, 5, call near 0x40470c ; VA=00656797
c3_at 0x5780, 2, c3rr 0x84, al, al ; test al, al ; VA=0065679C
c3_at 0x5782, 2, je short 0x6567a6 ; VA=0065679E
c3_at 0x5784, 3, mov eax, dword [byte ebp + 0x14] ; VA=006567A0
c3_at 0x5787, 3, mov dword [byte ebx + 0x28], eax ; VA=006567A3
c3_at 0x578a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006567A6
c3_at 0x578c, 1, pop esi ; VA=006567A8
c3_at 0x578d, 1, pop ebx ; VA=006567A9
c3_at 0x578e, 1, pop ebp ; VA=006567AA
c3_at 0x578f, 3, ret 0x10 ; VA=006567AB
opaque 0x5792, 0x255bae, 0x2
c3_at 0x5794, 1, push ebp ; VA=006567B0
c3_at 0x5795, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006567B1
c3_at 0x5797, 1, push ebx ; VA=006567B3
c3_at 0x5798, 1, push esi ; VA=006567B4
c3_at 0x5799, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006567B5
c3_at 0x579b, 5, call near 0x705944 ; VA=006567B7
c3_at 0x57a0, 3, mov edx, dword [byte ebp + 8] ; VA=006567BC
c3_at 0x57a3, 5, call near 0x706090 ; VA=006567BF
c3_at 0x57a8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006567C4
c3_at 0x57aa, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006567C6
c3_at 0x57ac, 2, je short 0x65683b ; VA=006567C8
c3_at 0x57ae, 3, mov eax, dword [byte ebp + 0x10] ; VA=006567CA
c3_at 0x57b1, 1, push eax ; VA=006567CD
c3_at 0x57b2, 5, call near 0x705944 ; VA=006567CE
c3_at 0x57b7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006567D3
c3_at 0x57ba, 3, mov eax, dword [byte eax + 0x50] ; VA=006567D6
c3_at 0x57bd, 6, mov eax, dword [dword eax + 0x88] ; VA=006567D9
c3_at 0x57c3, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006567DF
c3_at 0x57c6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006567E2
c3_at 0x57c8, 5, call near 0x7609a4 ; VA=006567E4
c3_at 0x57cd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006567E9
c3_at 0x57cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006567EB
c3_at 0x57d1, 6, mov edx, dword [dword 0x87df3c] ; VA=006567ED
c3_at 0x57d7, 5, call near 0x40470c ; VA=006567F3
c3_at 0x57dc, 2, c3rr 0x84, al, al ; test al, al ; VA=006567F8
c3_at 0x57de, 2, je short 0x65683b ; VA=006567FA
c3_at 0x57e0, 3, push dword [byte ebp + 0x14] ; VA=006567FC
c3_at 0x57e3, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=006567FF
c3_at 0x57e5, 3, mov eax, dword [byte esi + 0x30] ; VA=00656801
c3_at 0x57e8, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00656804
c3_at 0x57ea, 5, call near 0x4e9a9c ; VA=00656806
c3_at 0x57ef, 3, push dword [byte ebp + 0x18] ; VA=0065680B
c3_at 0x57f2, 3, mov eax, dword [byte esi + 0x30] ; VA=0065680E
c3_at 0x57f5, 5, mov edx, strict dword 1 ; VA=00656811
c3_at 0x57fa, 5, call near 0x4e9a9c ; VA=00656816
c3_at 0x57ff, 3, push dword [byte ebp + 0x1c] ; VA=0065681B
c3_at 0x5802, 3, mov eax, dword [byte esi + 0x30] ; VA=0065681E
c3_at 0x5805, 5, mov edx, strict dword 2 ; VA=00656821
c3_at 0x580a, 5, call near 0x4e9a9c ; VA=00656826
c3_at 0x580f, 3, push dword [byte ebp + 0x20] ; VA=0065682B
c3_at 0x5812, 3, mov eax, dword [byte esi + 0x30] ; VA=0065682E
c3_at 0x5815, 5, mov edx, strict dword 3 ; VA=00656831
c3_at 0x581a, 5, call near 0x4e9a9c ; VA=00656836
c3_at 0x581f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065683B
c3_at 0x5821, 1, pop esi ; VA=0065683D
c3_at 0x5822, 1, pop ebx ; VA=0065683E
c3_at 0x5823, 1, pop ebp ; VA=0065683F
c3_at 0x5824, 3, ret 0x1c ; VA=00656840
opaque 0x5827, 0x255c43, 0x1
c3_at 0x5828, 1, push ebp ; VA=00656844
c3_at 0x5829, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656845
c3_at 0x582b, 1, push ebx ; VA=00656847
c3_at 0x582c, 1, push esi ; VA=00656848
c3_at 0x582d, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00656849
c3_at 0x582f, 5, call near 0x705944 ; VA=0065684B
c3_at 0x5834, 3, mov edx, dword [byte ebp + 8] ; VA=00656850
c3_at 0x5837, 5, call near 0x706090 ; VA=00656853
c3_at 0x583c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00656858
c3_at 0x583e, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0065685A
c3_at 0x5840, 2, je short 0x6568cf ; VA=0065685C
c3_at 0x5842, 3, mov eax, dword [byte ebp + 0x10] ; VA=0065685E
c3_at 0x5845, 1, push eax ; VA=00656861
c3_at 0x5846, 5, call near 0x705944 ; VA=00656862
c3_at 0x584b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656867
c3_at 0x584e, 3, mov eax, dword [byte eax + 0x50] ; VA=0065686A
c3_at 0x5851, 6, mov eax, dword [dword eax + 0x88] ; VA=0065686D
c3_at 0x5857, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00656873
c3_at 0x585a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00656876
c3_at 0x585c, 5, call near 0x7609a4 ; VA=00656878
c3_at 0x5861, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065687D
c3_at 0x5863, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065687F
c3_at 0x5865, 6, mov edx, dword [dword 0x87df3c] ; VA=00656881
c3_at 0x586b, 5, call near 0x40470c ; VA=00656887
c3_at 0x5870, 2, c3rr 0x84, al, al ; test al, al ; VA=0065688C
c3_at 0x5872, 2, je short 0x6568cf ; VA=0065688E
c3_at 0x5874, 3, push dword [byte ebp + 0x14] ; VA=00656890
c3_at 0x5877, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00656893
c3_at 0x5879, 3, mov eax, dword [byte esi + 0x34] ; VA=00656895
c3_at 0x587c, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00656898
c3_at 0x587e, 5, call near 0x4e9a9c ; VA=0065689A
c3_at 0x5883, 3, push dword [byte ebp + 0x18] ; VA=0065689F
c3_at 0x5886, 3, mov eax, dword [byte esi + 0x34] ; VA=006568A2
c3_at 0x5889, 5, mov edx, strict dword 1 ; VA=006568A5
c3_at 0x588e, 5, call near 0x4e9a9c ; VA=006568AA
c3_at 0x5893, 3, push dword [byte ebp + 0x1c] ; VA=006568AF
c3_at 0x5896, 3, mov eax, dword [byte esi + 0x34] ; VA=006568B2
c3_at 0x5899, 5, mov edx, strict dword 2 ; VA=006568B5
c3_at 0x589e, 5, call near 0x4e9a9c ; VA=006568BA
c3_at 0x58a3, 3, push dword [byte ebp + 0x20] ; VA=006568BF
c3_at 0x58a6, 3, mov eax, dword [byte esi + 0x34] ; VA=006568C2
c3_at 0x58a9, 5, mov edx, strict dword 3 ; VA=006568C5
c3_at 0x58ae, 5, call near 0x4e9a9c ; VA=006568CA
c3_at 0x58b3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006568CF
c3_at 0x58b5, 1, pop esi ; VA=006568D1
c3_at 0x58b6, 1, pop ebx ; VA=006568D2
c3_at 0x58b7, 1, pop ebp ; VA=006568D3
c3_at 0x58b8, 3, ret 0x1c ; VA=006568D4
opaque 0x58bb, 0x255cd7, 0x1
c3_at 0x58bc, 1, push ebp ; VA=006568D8
c3_at 0x58bd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006568D9
c3_at 0x58bf, 1, push ebx ; VA=006568DB
c3_at 0x58c0, 1, push esi ; VA=006568DC
c3_at 0x58c1, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006568DD
c3_at 0x58c3, 5, call near 0x705944 ; VA=006568DF
c3_at 0x58c8, 3, mov edx, dword [byte ebp + 8] ; VA=006568E4
c3_at 0x58cb, 5, call near 0x706090 ; VA=006568E7
c3_at 0x58d0, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006568EC
c3_at 0x58d2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006568EE
c3_at 0x58d4, 2, je short 0x656963 ; VA=006568F0
c3_at 0x58d6, 3, mov eax, dword [byte ebp + 0x10] ; VA=006568F2
c3_at 0x58d9, 1, push eax ; VA=006568F5
c3_at 0x58da, 5, call near 0x705944 ; VA=006568F6
c3_at 0x58df, 3, mov eax, dword [byte eax + 0x4c] ; VA=006568FB
c3_at 0x58e2, 3, mov eax, dword [byte eax + 0x50] ; VA=006568FE
c3_at 0x58e5, 6, mov eax, dword [dword eax + 0x88] ; VA=00656901
c3_at 0x58eb, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00656907
c3_at 0x58ee, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0065690A
c3_at 0x58f0, 5, call near 0x7609a4 ; VA=0065690C
c3_at 0x58f5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656911
c3_at 0x58f7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656913
c3_at 0x58f9, 6, mov edx, dword [dword 0x87df3c] ; VA=00656915
c3_at 0x58ff, 5, call near 0x40470c ; VA=0065691B
c3_at 0x5904, 2, c3rr 0x84, al, al ; test al, al ; VA=00656920
c3_at 0x5906, 2, je short 0x656963 ; VA=00656922
c3_at 0x5908, 3, push dword [byte ebp + 0x14] ; VA=00656924
c3_at 0x590b, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00656927
c3_at 0x590d, 3, mov eax, dword [byte esi + 0x38] ; VA=00656929
c3_at 0x5910, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0065692C
c3_at 0x5912, 5, call near 0x4e9a9c ; VA=0065692E
c3_at 0x5917, 3, push dword [byte ebp + 0x18] ; VA=00656933
c3_at 0x591a, 3, mov eax, dword [byte esi + 0x38] ; VA=00656936
c3_at 0x591d, 5, mov edx, strict dword 1 ; VA=00656939
c3_at 0x5922, 5, call near 0x4e9a9c ; VA=0065693E
c3_at 0x5927, 3, push dword [byte ebp + 0x1c] ; VA=00656943
c3_at 0x592a, 3, mov eax, dword [byte esi + 0x38] ; VA=00656946
c3_at 0x592d, 5, mov edx, strict dword 2 ; VA=00656949
c3_at 0x5932, 5, call near 0x4e9a9c ; VA=0065694E
c3_at 0x5937, 3, push dword [byte ebp + 0x20] ; VA=00656953
c3_at 0x593a, 3, mov eax, dword [byte esi + 0x38] ; VA=00656956
c3_at 0x593d, 5, mov edx, strict dword 3 ; VA=00656959
c3_at 0x5942, 5, call near 0x4e9a9c ; VA=0065695E
c3_at 0x5947, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656963
c3_at 0x5949, 1, pop esi ; VA=00656965
c3_at 0x594a, 1, pop ebx ; VA=00656966
c3_at 0x594b, 1, pop ebp ; VA=00656967
c3_at 0x594c, 3, ret 0x1c ; VA=00656968
opaque 0x594f, 0x255d6b, 0x1
c3_at 0x5950, 1, push ebp ; VA=0065696C
c3_at 0x5951, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065696D
c3_at 0x5953, 1, push ebx ; VA=0065696F
c3_at 0x5954, 1, push esi ; VA=00656970
c3_at 0x5955, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00656971
c3_at 0x5957, 5, call near 0x705944 ; VA=00656973
c3_at 0x595c, 3, mov edx, dword [byte ebp + 8] ; VA=00656978
c3_at 0x595f, 5, call near 0x706090 ; VA=0065697B
c3_at 0x5964, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00656980
c3_at 0x5966, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00656982
c3_at 0x5968, 2, je short 0x6569be ; VA=00656984
c3_at 0x596a, 3, mov eax, dword [byte ebp + 0x10] ; VA=00656986
c3_at 0x596d, 1, push eax ; VA=00656989
c3_at 0x596e, 5, call near 0x705944 ; VA=0065698A
c3_at 0x5973, 3, mov eax, dword [byte eax + 0x4c] ; VA=0065698F
c3_at 0x5976, 3, mov eax, dword [byte eax + 0x50] ; VA=00656992
c3_at 0x5979, 6, mov eax, dword [dword eax + 0x88] ; VA=00656995
c3_at 0x597f, 3, mov ecx, dword [byte ebp + 0xc] ; VA=0065699B
c3_at 0x5982, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0065699E
c3_at 0x5984, 5, call near 0x7609a4 ; VA=006569A0
c3_at 0x5989, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006569A5
c3_at 0x598b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006569A7
c3_at 0x598d, 6, mov edx, dword [dword 0x87df3c] ; VA=006569A9
c3_at 0x5993, 5, call near 0x40470c ; VA=006569AF
c3_at 0x5998, 2, c3rr 0x84, al, al ; test al, al ; VA=006569B4
c3_at 0x599a, 2, je short 0x6569be ; VA=006569B6
c3_at 0x599c, 3, mov al, byte [byte ebp + 0x14] ; VA=006569B8
c3_at 0x599f, 3, mov byte [byte ebx + 0x3c], al ; VA=006569BB
c3_at 0x59a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006569BE
c3_at 0x59a4, 1, pop esi ; VA=006569C0
c3_at 0x59a5, 1, pop ebx ; VA=006569C1
c3_at 0x59a6, 1, pop ebp ; VA=006569C2
c3_at 0x59a7, 3, ret 0x10 ; VA=006569C3
opaque 0x59aa, 0x255dc6, 0x2
c3_at 0x59ac, 1, push ebp ; VA=006569C8
c3_at 0x59ad, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006569C9
c3_at 0x59af, 1, push ebx ; VA=006569CB
c3_at 0x59b0, 1, push esi ; VA=006569CC
c3_at 0x59b1, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006569CD
c3_at 0x59b3, 5, call near 0x705944 ; VA=006569CF
c3_at 0x59b8, 3, mov edx, dword [byte ebp + 8] ; VA=006569D4
c3_at 0x59bb, 5, call near 0x706090 ; VA=006569D7
c3_at 0x59c0, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006569DC
c3_at 0x59c2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006569DE
c3_at 0x59c4, 2, je short 0x656a1a ; VA=006569E0
c3_at 0x59c6, 3, mov eax, dword [byte ebp + 0x10] ; VA=006569E2
c3_at 0x59c9, 1, push eax ; VA=006569E5
c3_at 0x59ca, 5, call near 0x705944 ; VA=006569E6
c3_at 0x59cf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006569EB
c3_at 0x59d2, 3, mov eax, dword [byte eax + 0x50] ; VA=006569EE
c3_at 0x59d5, 6, mov eax, dword [dword eax + 0x88] ; VA=006569F1
c3_at 0x59db, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006569F7
c3_at 0x59de, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006569FA
c3_at 0x59e0, 5, call near 0x7609a4 ; VA=006569FC
c3_at 0x59e5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656A01
c3_at 0x59e7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656A03
c3_at 0x59e9, 6, mov edx, dword [dword 0x87df3c] ; VA=00656A05
c3_at 0x59ef, 5, call near 0x40470c ; VA=00656A0B
c3_at 0x59f4, 2, c3rr 0x84, al, al ; test al, al ; VA=00656A10
c3_at 0x59f6, 2, je short 0x656a1a ; VA=00656A12
c3_at 0x59f8, 3, mov al, byte [byte ebp + 0x14] ; VA=00656A14
c3_at 0x59fb, 3, mov byte [byte ebx + 0x3d], al ; VA=00656A17
c3_at 0x59fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656A1A
c3_at 0x5a00, 1, pop esi ; VA=00656A1C
c3_at 0x5a01, 1, pop ebx ; VA=00656A1D
c3_at 0x5a02, 1, pop ebp ; VA=00656A1E
c3_at 0x5a03, 3, ret 0x10 ; VA=00656A1F
opaque 0x5a06, 0x255e22, 0x2
c3_at 0x5a08, 1, push ebp ; VA=00656A24
c3_at 0x5a09, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656A25
c3_at 0x5a0b, 1, push ebx ; VA=00656A27
c3_at 0x5a0c, 1, push esi ; VA=00656A28
c3_at 0x5a0d, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00656A29
c3_at 0x5a0f, 5, call near 0x705944 ; VA=00656A2B
c3_at 0x5a14, 3, mov edx, dword [byte ebp + 8] ; VA=00656A30
c3_at 0x5a17, 5, call near 0x706090 ; VA=00656A33
c3_at 0x5a1c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00656A38
c3_at 0x5a1e, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00656A3A
c3_at 0x5a20, 2, je short 0x656a76 ; VA=00656A3C
c3_at 0x5a22, 3, mov eax, dword [byte ebp + 0x10] ; VA=00656A3E
c3_at 0x5a25, 1, push eax ; VA=00656A41
c3_at 0x5a26, 5, call near 0x705944 ; VA=00656A42
c3_at 0x5a2b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656A47
c3_at 0x5a2e, 3, mov eax, dword [byte eax + 0x50] ; VA=00656A4A
c3_at 0x5a31, 6, mov eax, dword [dword eax + 0x88] ; VA=00656A4D
c3_at 0x5a37, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00656A53
c3_at 0x5a3a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00656A56
c3_at 0x5a3c, 5, call near 0x7609a4 ; VA=00656A58
c3_at 0x5a41, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656A5D
c3_at 0x5a43, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656A5F
c3_at 0x5a45, 6, mov edx, dword [dword 0x87df3c] ; VA=00656A61
c3_at 0x5a4b, 5, call near 0x40470c ; VA=00656A67
c3_at 0x5a50, 2, c3rr 0x84, al, al ; test al, al ; VA=00656A6C
c3_at 0x5a52, 2, je short 0x656a76 ; VA=00656A6E
c3_at 0x5a54, 3, mov eax, dword [byte ebp + 0x14] ; VA=00656A70
c3_at 0x5a57, 3, mov dword [byte ebx + 0x2c], eax ; VA=00656A73
c3_at 0x5a5a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656A76
c3_at 0x5a5c, 1, pop esi ; VA=00656A78
c3_at 0x5a5d, 1, pop ebx ; VA=00656A79
c3_at 0x5a5e, 1, pop ebp ; VA=00656A7A
c3_at 0x5a5f, 3, ret 0x10 ; VA=00656A7B
opaque 0x5a62, 0x255e7e, 0x2
c3_at 0x5a64, 1, push ebp ; VA=00656A80
c3_at 0x5a65, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656A81
c3_at 0x5a67, 1, push ebx ; VA=00656A83
c3_at 0x5a68, 1, push esi ; VA=00656A84
c3_at 0x5a69, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00656A85
c3_at 0x5a6b, 5, call near 0x705944 ; VA=00656A87
c3_at 0x5a70, 3, mov edx, dword [byte ebp + 8] ; VA=00656A8C
c3_at 0x5a73, 5, call near 0x706090 ; VA=00656A8F
c3_at 0x5a78, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00656A94
c3_at 0x5a7a, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00656A96
c3_at 0x5a7c, 2, je short 0x656ad2 ; VA=00656A98
c3_at 0x5a7e, 3, mov eax, dword [byte ebp + 0x10] ; VA=00656A9A
c3_at 0x5a81, 1, push eax ; VA=00656A9D
c3_at 0x5a82, 5, call near 0x705944 ; VA=00656A9E
c3_at 0x5a87, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656AA3
c3_at 0x5a8a, 3, mov eax, dword [byte eax + 0x50] ; VA=00656AA6
c3_at 0x5a8d, 6, mov eax, dword [dword eax + 0x88] ; VA=00656AA9
c3_at 0x5a93, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00656AAF
c3_at 0x5a96, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00656AB2
c3_at 0x5a98, 5, call near 0x7609a4 ; VA=00656AB4
c3_at 0x5a9d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656AB9
c3_at 0x5a9f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656ABB
c3_at 0x5aa1, 6, mov edx, dword [dword 0x87df3c] ; VA=00656ABD
c3_at 0x5aa7, 5, call near 0x40470c ; VA=00656AC3
c3_at 0x5aac, 2, c3rr 0x84, al, al ; test al, al ; VA=00656AC8
c3_at 0x5aae, 2, je short 0x656ad2 ; VA=00656ACA
c3_at 0x5ab0, 3, mov al, byte [byte ebp + 0x14] ; VA=00656ACC
c3_at 0x5ab3, 3, mov byte [byte ebx + 0x3e], al ; VA=00656ACF
c3_at 0x5ab6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656AD2
c3_at 0x5ab8, 1, pop esi ; VA=00656AD4
c3_at 0x5ab9, 1, pop ebx ; VA=00656AD5
c3_at 0x5aba, 1, pop ebp ; VA=00656AD6
c3_at 0x5abb, 3, ret 0x10 ; VA=00656AD7
opaque 0x5abe, 0x255eda, 0x2
c3_at 0x5ac0, 1, push ebp ; VA=00656ADC
c3_at 0x5ac1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656ADD
c3_at 0x5ac3, 1, push ebx ; VA=00656ADF
c3_at 0x5ac4, 1, push esi ; VA=00656AE0
c3_at 0x5ac5, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00656AE1
c3_at 0x5ac7, 5, call near 0x705944 ; VA=00656AE3
c3_at 0x5acc, 3, mov edx, dword [byte ebp + 8] ; VA=00656AE8
c3_at 0x5acf, 5, call near 0x706090 ; VA=00656AEB
c3_at 0x5ad4, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00656AF0
c3_at 0x5ad6, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00656AF2
c3_at 0x5ad8, 2, je short 0x656b2e ; VA=00656AF4
c3_at 0x5ada, 3, mov eax, dword [byte ebp + 0x10] ; VA=00656AF6
c3_at 0x5add, 1, push eax ; VA=00656AF9
c3_at 0x5ade, 5, call near 0x705944 ; VA=00656AFA
c3_at 0x5ae3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656AFF
c3_at 0x5ae6, 3, mov eax, dword [byte eax + 0x50] ; VA=00656B02
c3_at 0x5ae9, 6, mov eax, dword [dword eax + 0x88] ; VA=00656B05
c3_at 0x5aef, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00656B0B
c3_at 0x5af2, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00656B0E
c3_at 0x5af4, 5, call near 0x7609a4 ; VA=00656B10
c3_at 0x5af9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656B15
c3_at 0x5afb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656B17
c3_at 0x5afd, 6, mov edx, dword [dword 0x87df3c] ; VA=00656B19
c3_at 0x5b03, 5, call near 0x40470c ; VA=00656B1F
c3_at 0x5b08, 2, c3rr 0x84, al, al ; test al, al ; VA=00656B24
c3_at 0x5b0a, 2, je short 0x656b2e ; VA=00656B26
c3_at 0x5b0c, 3, mov al, byte [byte ebp + 0x14] ; VA=00656B28
c3_at 0x5b0f, 3, mov byte [byte ebx + 0x3f], al ; VA=00656B2B
c3_at 0x5b12, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656B2E
c3_at 0x5b14, 1, pop esi ; VA=00656B30
c3_at 0x5b15, 1, pop ebx ; VA=00656B31
c3_at 0x5b16, 1, pop ebp ; VA=00656B32
c3_at 0x5b17, 3, ret 0x10 ; VA=00656B33
opaque 0x5b1a, 0x255f36, 0x2
c3_at 0x5b1c, 1, push ebp ; VA=00656B38
c3_at 0x5b1d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656B39
c3_at 0x5b1f, 1, push ebx ; VA=00656B3B
c3_at 0x5b20, 1, push esi ; VA=00656B3C
c3_at 0x5b21, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00656B3D
c3_at 0x5b23, 5, call near 0x705944 ; VA=00656B3F
c3_at 0x5b28, 3, mov edx, dword [byte ebp + 8] ; VA=00656B44
c3_at 0x5b2b, 5, call near 0x706090 ; VA=00656B47
c3_at 0x5b30, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00656B4C
c3_at 0x5b32, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00656B4E
c3_at 0x5b34, 2, je short 0x656b8f ; VA=00656B50
c3_at 0x5b36, 3, mov eax, dword [byte ebp + 0x10] ; VA=00656B52
c3_at 0x5b39, 1, push eax ; VA=00656B55
c3_at 0x5b3a, 5, call near 0x705944 ; VA=00656B56
c3_at 0x5b3f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656B5B
c3_at 0x5b42, 3, mov eax, dword [byte eax + 0x50] ; VA=00656B5E
c3_at 0x5b45, 6, mov eax, dword [dword eax + 0x88] ; VA=00656B61
c3_at 0x5b4b, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00656B67
c3_at 0x5b4e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00656B6A
c3_at 0x5b50, 5, call near 0x7609a4 ; VA=00656B6C
c3_at 0x5b55, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656B71
c3_at 0x5b57, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656B73
c3_at 0x5b59, 6, mov edx, dword [dword 0x87df3c] ; VA=00656B75
c3_at 0x5b5f, 5, call near 0x40470c ; VA=00656B7B
c3_at 0x5b64, 2, c3rr 0x84, al, al ; test al, al ; VA=00656B80
c3_at 0x5b66, 2, je short 0x656b8f ; VA=00656B82
c3_at 0x5b68, 3, lea eax, [byte ebx + 0x4c] ; VA=00656B84
c3_at 0x5b6b, 3, mov edx, dword [byte ebp + 0x14] ; VA=00656B87
c3_at 0x5b6e, 5, call near 0x405454 ; VA=00656B8A
c3_at 0x5b73, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656B8F
c3_at 0x5b75, 1, pop esi ; VA=00656B91
c3_at 0x5b76, 1, pop ebx ; VA=00656B92
c3_at 0x5b77, 1, pop ebp ; VA=00656B93
c3_at 0x5b78, 3, ret 0x10 ; VA=00656B94
opaque 0x5b7b, 0x255f97, 0x1
c3_at 0x5b7c, 1, push ebp ; VA=00656B98
c3_at 0x5b7d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656B99
c3_at 0x5b7f, 1, push ebx ; VA=00656B9B
c3_at 0x5b80, 1, push esi ; VA=00656B9C
c3_at 0x5b81, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00656B9D
c3_at 0x5b83, 5, call near 0x705944 ; VA=00656B9F
c3_at 0x5b88, 3, mov edx, dword [byte ebp + 8] ; VA=00656BA4
c3_at 0x5b8b, 5, call near 0x706090 ; VA=00656BA7
c3_at 0x5b90, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00656BAC
c3_at 0x5b92, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00656BAE
c3_at 0x5b94, 2, je short 0x656c01 ; VA=00656BB0
c3_at 0x5b96, 3, mov eax, dword [byte ebp + 0x10] ; VA=00656BB2
c3_at 0x5b99, 1, push eax ; VA=00656BB5
c3_at 0x5b9a, 5, call near 0x705944 ; VA=00656BB6
c3_at 0x5b9f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656BBB
c3_at 0x5ba2, 3, mov eax, dword [byte eax + 0x50] ; VA=00656BBE
c3_at 0x5ba5, 6, mov eax, dword [dword eax + 0x88] ; VA=00656BC1
c3_at 0x5bab, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00656BC7
c3_at 0x5bae, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00656BCA
c3_at 0x5bb0, 5, call near 0x7609a4 ; VA=00656BCC
c3_at 0x5bb5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656BD1
c3_at 0x5bb7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656BD3
c3_at 0x5bb9, 6, mov edx, dword [dword 0x87df3c] ; VA=00656BD5
c3_at 0x5bbf, 5, call near 0x40470c ; VA=00656BDB
c3_at 0x5bc4, 2, c3rr 0x84, al, al ; test al, al ; VA=00656BE0
c3_at 0x5bc6, 2, je short 0x656c01 ; VA=00656BE2
c3_at 0x5bc8, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00656BE4
c3_at 0x5bca, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656BE6
c3_at 0x5bcc, 3, mov al, byte [byte esi + 0x48] ; VA=00656BE8
c3_at 0x5bcf, 1, push eax ; VA=00656BEB
c3_at 0x5bd0, 5, mov eax, dword [dword 0x8fc658] ; VA=00656BEC
c3_at 0x5bd5, 3, mov ecx, dword [byte ebp + 0x14] ; VA=00656BF1
c3_at 0x5bd8, 5, mov edx, strict dword 5 ; VA=00656BF4
c3_at 0x5bdd, 5, call near 0x895358 ; VA=00656BF9
c3_at 0x5be2, 3, mov byte [byte esi + 0x48], al ; VA=00656BFE
c3_at 0x5be5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656C01
c3_at 0x5be7, 1, pop esi ; VA=00656C03
c3_at 0x5be8, 1, pop ebx ; VA=00656C04
c3_at 0x5be9, 1, pop ebp ; VA=00656C05
c3_at 0x5bea, 3, ret 0x10 ; VA=00656C06
opaque 0x5bed, 0x256009, 0x3
c3_at 0x5bf0, 1, push ebp ; VA=00656C0C
c3_at 0x5bf1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656C0D
c3_at 0x5bf3, 1, push ebx ; VA=00656C0F
c3_at 0x5bf4, 1, push esi ; VA=00656C10
c3_at 0x5bf5, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00656C11
c3_at 0x5bf7, 5, call near 0x705944 ; VA=00656C13
c3_at 0x5bfc, 3, mov edx, dword [byte ebp + 8] ; VA=00656C18
c3_at 0x5bff, 5, call near 0x706090 ; VA=00656C1B
c3_at 0x5c04, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00656C20
c3_at 0x5c06, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00656C22
c3_at 0x5c08, 2, je short 0x656c75 ; VA=00656C24
c3_at 0x5c0a, 3, mov eax, dword [byte ebp + 0x10] ; VA=00656C26
c3_at 0x5c0d, 1, push eax ; VA=00656C29
c3_at 0x5c0e, 5, call near 0x705944 ; VA=00656C2A
c3_at 0x5c13, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656C2F
c3_at 0x5c16, 3, mov eax, dword [byte eax + 0x50] ; VA=00656C32
c3_at 0x5c19, 6, mov eax, dword [dword eax + 0x88] ; VA=00656C35
c3_at 0x5c1f, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00656C3B
c3_at 0x5c22, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00656C3E
c3_at 0x5c24, 5, call near 0x7609a4 ; VA=00656C40
c3_at 0x5c29, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656C45
c3_at 0x5c2b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656C47
c3_at 0x5c2d, 6, mov edx, dword [dword 0x87df3c] ; VA=00656C49
c3_at 0x5c33, 5, call near 0x40470c ; VA=00656C4F
c3_at 0x5c38, 2, c3rr 0x84, al, al ; test al, al ; VA=00656C54
c3_at 0x5c3a, 2, je short 0x656c75 ; VA=00656C56
c3_at 0x5c3c, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=00656C58
c3_at 0x5c3e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656C5A
c3_at 0x5c40, 3, mov al, byte [byte esi + 0x49] ; VA=00656C5C
c3_at 0x5c43, 1, push eax ; VA=00656C5F
c3_at 0x5c44, 5, mov eax, dword [dword 0x8fc658] ; VA=00656C60
c3_at 0x5c49, 3, mov ecx, dword [byte ebp + 0x14] ; VA=00656C65
c3_at 0x5c4c, 5, mov edx, strict dword 5 ; VA=00656C68
c3_at 0x5c51, 5, call near 0x895358 ; VA=00656C6D
c3_at 0x5c56, 3, mov byte [byte esi + 0x49], al ; VA=00656C72
c3_at 0x5c59, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656C75
c3_at 0x5c5b, 1, pop esi ; VA=00656C77
c3_at 0x5c5c, 1, pop ebx ; VA=00656C78
c3_at 0x5c5d, 1, pop ebp ; VA=00656C79
c3_at 0x5c5e, 3, ret 0x10 ; VA=00656C7A
opaque 0x5c61, 0x25607d, 0x3
c3_at 0x5c64, 1, push ebp ; VA=00656C80
c3_at 0x5c65, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656C81
c3_at 0x5c67, 1, push ebx ; VA=00656C83
c3_at 0x5c68, 1, push esi ; VA=00656C84
c3_at 0x5c69, 5, call near 0x705944 ; VA=00656C85
c3_at 0x5c6e, 3, mov edx, dword [byte ebp + 8] ; VA=00656C8A
c3_at 0x5c71, 5, call near 0x706090 ; VA=00656C8D
c3_at 0x5c76, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656C92
c3_at 0x5c78, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656C94
c3_at 0x5c7a, 2, je short 0x656ce6 ; VA=00656C96
c3_at 0x5c7c, 7, cmp dword [dword ebx + 0xd4], strict byte 0 ; VA=00656C98
c3_at 0x5c83, 2, je short 0x656ce6 ; VA=00656C9F
c3_at 0x5c85, 5, call near 0x705944 ; VA=00656CA1
c3_at 0x5c8a, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656CA6
c3_at 0x5c8d, 3, mov eax, dword [byte eax + 0x50] ; VA=00656CA9
c3_at 0x5c90, 6, mov eax, dword [dword eax + 0x154] ; VA=00656CAC
c3_at 0x5c96, 3, mov edx, dword [byte ebp + 0xc] ; VA=00656CB2
c3_at 0x5c99, 5, call near 0x870094 ; VA=00656CB5
c3_at 0x5c9e, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00656CBA
c3_at 0x5ca0, 6, mov eax, dword [dword ebx + 0xd4] ; VA=00656CBC
c3_at 0x5ca6, 3, mov dword [byte eax + 0xc], esi ; VA=00656CC2
c3_at 0x5ca9, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00656CC5
c3_at 0x5cab, 2, jne short 0x656ce6 ; VA=00656CC7
c3_at 0x5cad, 5, call near 0x705944 ; VA=00656CC9
c3_at 0x5cb2, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656CCE
c3_at 0x5cb5, 3, mov eax, dword [byte eax + 0x50] ; VA=00656CD1
c3_at 0x5cb8, 6, mov eax, dword [dword eax + 0x154] ; VA=00656CD4
c3_at 0x5cbe, 3, mov eax, dword [byte eax + 0xc] ; VA=00656CDA
c3_at 0x5cc1, 6, mov edx, dword [dword ebx + 0xd4] ; VA=00656CDD
c3_at 0x5cc7, 3, mov dword [byte edx + 0xc], eax ; VA=00656CE3
c3_at 0x5cca, 1, pop esi ; VA=00656CE6
c3_at 0x5ccb, 1, pop ebx ; VA=00656CE7
c3_at 0x5ccc, 1, pop ebp ; VA=00656CE8
c3_at 0x5ccd, 3, ret 8 ; VA=00656CE9
c3_at 0x5cd0, 1, push ebp ; VA=00656CEC
c3_at 0x5cd1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656CED
c3_at 0x5cd3, 1, push ebx ; VA=00656CEF
c3_at 0x5cd4, 1, push esi ; VA=00656CF0
c3_at 0x5cd5, 3, mov esi, dword [byte ebp + 8] ; VA=00656CF1
c3_at 0x5cd8, 5, call near 0x705944 ; VA=00656CF4
c3_at 0x5cdd, 3, mov edx, dword [byte ebp + 0xc] ; VA=00656CF9
c3_at 0x5ce0, 5, call near 0x706090 ; VA=00656CFC
c3_at 0x5ce5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656D01
c3_at 0x5ce7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656D03
c3_at 0x5ce9, 2, je short 0x656d31 ; VA=00656D05
c3_at 0x5ceb, 7, cmp dword [dword ebx + 0xd4], strict byte 0 ; VA=00656D07
c3_at 0x5cf2, 2, je short 0x656d31 ; VA=00656D0E
c3_at 0x5cf4, 6, mov eax, dword [dword ebx + 0xd4] ; VA=00656D10
c3_at 0x5cfa, 4, cmp dword [byte eax + 0xc], strict byte 0 ; VA=00656D16
c3_at 0x5cfe, 2, je short 0x656d31 ; VA=00656D1A
c3_at 0x5d00, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00656D1C
c3_at 0x5d02, 6, mov edx, dword [dword ebx + 0xd4] ; VA=00656D1E
c3_at 0x5d08, 3, mov edx, dword [byte edx + 0xc] ; VA=00656D24
c3_at 0x5d0b, 3, mov edx, dword [byte edx + 0x14] ; VA=00656D27
c3_at 0x5d0e, 5, call near 0x405454 ; VA=00656D2A
c3_at 0x5d13, 2, jmp short 0x656d38 ; VA=00656D2F
c3_at 0x5d15, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00656D31
c3_at 0x5d17, 5, call near 0x405400 ; VA=00656D33
c3_at 0x5d1c, 1, pop esi ; VA=00656D38
c3_at 0x5d1d, 1, pop ebx ; VA=00656D39
c3_at 0x5d1e, 1, pop ebp ; VA=00656D3A
c3_at 0x5d1f, 3, ret 8 ; VA=00656D3B
opaque 0x5d22, 0x25613e, 0x2
c3_at 0x5d24, 1, push ebp ; VA=00656D40
c3_at 0x5d25, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656D41
c3_at 0x5d27, 5, call near 0x705944 ; VA=00656D43
c3_at 0x5d2c, 3, mov edx, dword [byte ebp + 8] ; VA=00656D48
c3_at 0x5d2f, 5, call near 0x706090 ; VA=00656D4B
c3_at 0x5d34, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00656D50
c3_at 0x5d36, 2, je short 0x656d5c ; VA=00656D52
c3_at 0x5d38, 6, mov eax, dword [dword eax + 0xd8] ; VA=00656D54
c3_at 0x5d3e, 2, jmp short 0x656d5e ; VA=00656D5A
c3_at 0x5d40, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656D5C
c3_at 0x5d42, 1, pop ebp ; VA=00656D5E
c3_at 0x5d43, 3, ret 4 ; VA=00656D5F
opaque 0x5d46, 0x256162, 0x2
c3_at 0x5d48, 1, push ebp ; VA=00656D64
c3_at 0x5d49, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656D65
c3_at 0x5d4b, 1, push ebx ; VA=00656D67
c3_at 0x5d4c, 1, push esi ; VA=00656D68
c3_at 0x5d4d, 3, mov esi, dword [byte ebp + 0xc] ; VA=00656D69
c3_at 0x5d50, 5, call near 0x705944 ; VA=00656D6C
c3_at 0x5d55, 3, mov edx, dword [byte ebp + 8] ; VA=00656D71
c3_at 0x5d58, 5, call near 0x706090 ; VA=00656D74
c3_at 0x5d5d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656D79
c3_at 0x5d5f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656D7B
c3_at 0x5d61, 2, je short 0x656dd5 ; VA=00656D7D
c3_at 0x5d63, 7, cmp dword [dword ebx + 0xd8], strict byte 0 ; VA=00656D7F
c3_at 0x5d6a, 2, je short 0x656da8 ; VA=00656D86
c3_at 0x5d6c, 5, call near 0x705944 ; VA=00656D88
c3_at 0x5d71, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656D8D
c3_at 0x5d74, 5, call near 0x710220 ; VA=00656D90
c3_at 0x5d79, 6, mov edx, dword [dword ebx + 0xd8] ; VA=00656D95
c3_at 0x5d7f, 5, call near 0x80c7d0 ; VA=00656D9B
c3_at 0x5d84, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656DA0
c3_at 0x5d86, 6, mov dword [dword ebx + 0xd8], eax ; VA=00656DA2
c3_at 0x5d8c, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00656DA8
c3_at 0x5d8e, 2, je short 0x656dd5 ; VA=00656DAA
c3_at 0x5d90, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00656DAC
c3_at 0x5d92, 6, mov edx, dword [dword 0x80973c] ; VA=00656DAE
c3_at 0x5d98, 5, call near 0x40470c ; VA=00656DB4
c3_at 0x5d9d, 2, c3rr 0x84, al, al ; test al, al ; VA=00656DB9
c3_at 0x5d9f, 2, je short 0x656dd5 ; VA=00656DBB
c3_at 0x5da1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00656DBD
c3_at 0x5da3, 6, mov dword [dword ebx + 0xd8], eax ; VA=00656DBF
c3_at 0x5da9, 3, mov dword [byte eax + 0xc], ebx ; VA=00656DC5
c3_at 0x5dac, 3, mov edx, dword [byte ebx + 0x44] ; VA=00656DC8
c3_at 0x5daf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656DCB
c3_at 0x5db1, 2, mov ecx, dword [eax] ; VA=00656DCD
c3_at 0x5db3, 6, call dword [dword ecx + 0xa4] ; VA=00656DCF
c3_at 0x5db9, 1, pop esi ; VA=00656DD5
c3_at 0x5dba, 1, pop ebx ; VA=00656DD6
c3_at 0x5dbb, 1, pop ebp ; VA=00656DD7
c3_at 0x5dbc, 3, ret 8 ; VA=00656DD8
opaque 0x5dbf, 0x2561db, 0x1
c3_at 0x5dc0, 1, push ebp ; VA=00656DDC
c3_at 0x5dc1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656DDD
c3_at 0x5dc3, 1, push ebx ; VA=00656DDF
c3_at 0x5dc4, 5, call near 0x705944 ; VA=00656DE0
c3_at 0x5dc9, 3, mov edx, dword [byte ebp + 8] ; VA=00656DE5
c3_at 0x5dcc, 5, call near 0x706090 ; VA=00656DE8
c3_at 0x5dd1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656DED
c3_at 0x5dd3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656DEF
c3_at 0x5dd5, 2, je short 0x656e1c ; VA=00656DF1
c3_at 0x5dd7, 7, cmp dword [dword ebx + 0xd8], strict byte 0 ; VA=00656DF3
c3_at 0x5dde, 2, je short 0x656e1c ; VA=00656DFA
c3_at 0x5de0, 5, call near 0x705944 ; VA=00656DFC
c3_at 0x5de5, 3, mov eax, dword [byte eax + 0x4c] ; VA=00656E01
c3_at 0x5de8, 5, call near 0x710220 ; VA=00656E04
c3_at 0x5ded, 6, mov edx, dword [dword ebx + 0xd8] ; VA=00656E09
c3_at 0x5df3, 5, call near 0x80c7d0 ; VA=00656E0F
c3_at 0x5df8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656E14
c3_at 0x5dfa, 6, mov dword [dword ebx + 0xd8], eax ; VA=00656E16
c3_at 0x5e00, 1, pop ebx ; VA=00656E1C
c3_at 0x5e01, 1, pop ebp ; VA=00656E1D
c3_at 0x5e02, 3, ret 4 ; VA=00656E1E
opaque 0x5e05, 0x256221, 0x3
c3_at 0x5e08, 1, push ebp ; VA=00656E24
c3_at 0x5e09, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656E25
c3_at 0x5e0b, 5, call near 0x705944 ; VA=00656E27
c3_at 0x5e10, 3, mov edx, dword [byte ebp + 8] ; VA=00656E2C
c3_at 0x5e13, 5, call near 0x706090 ; VA=00656E2F
c3_at 0x5e18, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00656E34
c3_at 0x5e1a, 2, je short 0x656e54 ; VA=00656E36
c3_at 0x5e1c, 7, cmp dword [dword eax + 0xd8], strict byte 0 ; VA=00656E38
c3_at 0x5e23, 2, je short 0x656e54 ; VA=00656E3F
c3_at 0x5e25, 6, mov edx, dword [dword eax + 0xd8] ; VA=00656E41
c3_at 0x5e2b, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00656E47
c3_at 0x5e2d, 3, mov dword [byte edx + 0xc], ecx ; VA=00656E49
c3_at 0x5e30, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00656E4C
c3_at 0x5e32, 6, mov dword [dword eax + 0xd8], edx ; VA=00656E4E
c3_at 0x5e38, 1, pop ebp ; VA=00656E54
c3_at 0x5e39, 3, ret 4 ; VA=00656E55
c3_at 0x5e3c, 1, push ebp ; VA=00656E58
c3_at 0x5e3d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656E59
c3_at 0x5e3f, 3, add esp, strict byte -0x10 ; VA=00656E5B
c3_at 0x5e42, 1, push ebx ; VA=00656E5E
c3_at 0x5e43, 5, call near 0x705944 ; VA=00656E5F
c3_at 0x5e48, 3, mov edx, dword [byte ebp + 8] ; VA=00656E64
c3_at 0x5e4b, 5, call near 0x706090 ; VA=00656E67
c3_at 0x5e50, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656E6C
c3_at 0x5e52, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656E6E
c3_at 0x5e54, 2, je short 0x656ea8 ; VA=00656E70
c3_at 0x5e56, 3, lea edx, [byte ebp - 0x10] ; VA=00656E72
c3_at 0x5e59, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656E75
c3_at 0x5e5b, 5, call near 0x4ca428 ; VA=00656E77
c3_at 0x5e60, 3, mov eax, dword [byte ebp - 0x10] ; VA=00656E7C
c3_at 0x5e63, 3, mov edx, dword [byte ebp + 0xc] ; VA=00656E7F
c3_at 0x5e66, 2, mov dword [edx], eax ; VA=00656E82
c3_at 0x5e68, 3, lea edx, [byte ebp - 0x10] ; VA=00656E84
c3_at 0x5e6b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656E87
c3_at 0x5e6d, 5, call near 0x4ca428 ; VA=00656E89
c3_at 0x5e72, 3, mov eax, dword [byte ebp - 0xc] ; VA=00656E8E
c3_at 0x5e75, 3, mov edx, dword [byte ebp + 0x10] ; VA=00656E91
c3_at 0x5e78, 2, mov dword [edx], eax ; VA=00656E94
c3_at 0x5e7a, 3, lea edx, [byte ebp - 0x10] ; VA=00656E96
c3_at 0x5e7d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656E99
c3_at 0x5e7f, 5, call near 0x4ca428 ; VA=00656E9B
c3_at 0x5e84, 3, mov eax, dword [byte ebp - 8] ; VA=00656EA0
c3_at 0x5e87, 3, mov edx, dword [byte ebp + 0x14] ; VA=00656EA3
c3_at 0x5e8a, 2, mov dword [edx], eax ; VA=00656EA6
c3_at 0x5e8c, 1, pop ebx ; VA=00656EA8
c3_at 0x5e8d, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00656EA9
c3_at 0x5e8f, 1, pop ebp ; VA=00656EAB
c3_at 0x5e90, 3, ret 0x10 ; VA=00656EAC
opaque 0x5e93, 0x2562af, 0x1
c3_at 0x5e94, 1, push ebp ; VA=00656EB0
c3_at 0x5e95, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656EB1
c3_at 0x5e97, 3, add esp, strict byte -0x20 ; VA=00656EB3
c3_at 0x5e9a, 1, push ebx ; VA=00656EB6
c3_at 0x5e9b, 5, call near 0x705944 ; VA=00656EB7
c3_at 0x5ea0, 3, mov edx, dword [byte ebp + 8] ; VA=00656EBC
c3_at 0x5ea3, 5, call near 0x706090 ; VA=00656EBF
c3_at 0x5ea8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656EC4
c3_at 0x5eaa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656EC6
c3_at 0x5eac, 2, je short 0x656ef2 ; VA=00656EC8
c3_at 0x5eae, 3, push dword [byte ebp + 0xc] ; VA=00656ECA
c3_at 0x5eb1, 3, push dword [byte ebp + 0x10] ; VA=00656ECD
c3_at 0x5eb4, 3, push dword [byte ebp + 0x14] ; VA=00656ED0
c3_at 0x5eb7, 3, lea edx, [byte ebp - 0x20] ; VA=00656ED3
c3_at 0x5eba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656ED6
c3_at 0x5ebc, 5, call near 0x4ca428 ; VA=00656ED8
c3_at 0x5ec1, 3, push dword [byte ebp - 0x14] ; VA=00656EDD
c3_at 0x5ec4, 3, lea eax, [byte ebp - 0x10] ; VA=00656EE0
c3_at 0x5ec7, 5, call near 0x4a21e8 ; VA=00656EE3
c3_at 0x5ecc, 3, lea edx, [byte ebp - 0x10] ; VA=00656EE8
c3_at 0x5ecf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656EEB
c3_at 0x5ed1, 5, call near 0x4ca444 ; VA=00656EED
c3_at 0x5ed6, 1, pop ebx ; VA=00656EF2
c3_at 0x5ed7, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00656EF3
c3_at 0x5ed9, 1, pop ebp ; VA=00656EF5
c3_at 0x5eda, 3, ret 0x10 ; VA=00656EF6
opaque 0x5edd, 0x2562f9, 0x3
c3_at 0x5ee0, 1, push ebp ; VA=00656EFC
c3_at 0x5ee1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656EFD
c3_at 0x5ee3, 3, add esp, strict byte -0x10 ; VA=00656EFF
c3_at 0x5ee6, 1, push ebx ; VA=00656F02
c3_at 0x5ee7, 5, call near 0x705944 ; VA=00656F03
c3_at 0x5eec, 3, mov edx, dword [byte ebp + 8] ; VA=00656F08
c3_at 0x5eef, 5, call near 0x706090 ; VA=00656F0B
c3_at 0x5ef4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656F10
c3_at 0x5ef6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656F12
c3_at 0x5ef8, 2, je short 0x656f4c ; VA=00656F14
c3_at 0x5efa, 3, lea edx, [byte ebp - 0x10] ; VA=00656F16
c3_at 0x5efd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656F19
c3_at 0x5eff, 5, call near 0x4ca218 ; VA=00656F1B
c3_at 0x5f04, 3, mov eax, dword [byte ebp - 0x10] ; VA=00656F20
c3_at 0x5f07, 3, mov edx, dword [byte ebp + 0xc] ; VA=00656F23
c3_at 0x5f0a, 2, mov dword [edx], eax ; VA=00656F26
c3_at 0x5f0c, 3, lea edx, [byte ebp - 0x10] ; VA=00656F28
c3_at 0x5f0f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656F2B
c3_at 0x5f11, 5, call near 0x4ca218 ; VA=00656F2D
c3_at 0x5f16, 3, mov eax, dword [byte ebp - 0xc] ; VA=00656F32
c3_at 0x5f19, 3, mov edx, dword [byte ebp + 0x10] ; VA=00656F35
c3_at 0x5f1c, 2, mov dword [edx], eax ; VA=00656F38
c3_at 0x5f1e, 3, lea edx, [byte ebp - 0x10] ; VA=00656F3A
c3_at 0x5f21, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656F3D
c3_at 0x5f23, 5, call near 0x4ca218 ; VA=00656F3F
c3_at 0x5f28, 3, mov eax, dword [byte ebp - 8] ; VA=00656F44
c3_at 0x5f2b, 3, mov edx, dword [byte ebp + 0x14] ; VA=00656F47
c3_at 0x5f2e, 2, mov dword [edx], eax ; VA=00656F4A
c3_at 0x5f30, 1, pop ebx ; VA=00656F4C
c3_at 0x5f31, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00656F4D
c3_at 0x5f33, 1, pop ebp ; VA=00656F4F
c3_at 0x5f34, 3, ret 0x10 ; VA=00656F50
opaque 0x5f37, 0x256353, 0x1
c3_at 0x5f38, 1, push ebp ; VA=00656F54
c3_at 0x5f39, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656F55
c3_at 0x5f3b, 5, call near 0x705944 ; VA=00656F57
c3_at 0x5f40, 3, mov edx, dword [byte ebp + 8] ; VA=00656F5C
c3_at 0x5f43, 5, call near 0x706090 ; VA=00656F5F
c3_at 0x5f48, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00656F64
c3_at 0x5f4a, 2, je short 0x656f6d ; VA=00656F66
c3_at 0x5f4c, 5, call near 0x7cfda0 ; VA=00656F68
c3_at 0x5f51, 1, pop ebp ; VA=00656F6D
c3_at 0x5f52, 3, ret 4 ; VA=00656F6E
opaque 0x5f55, 0x256371, 0x3
c3_at 0x5f58, 1, push ebp ; VA=00656F74
c3_at 0x5f59, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656F75
c3_at 0x5f5b, 1, push ecx ; VA=00656F77
c3_at 0x5f5c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656F78
c3_at 0x5f5e, 3, mov dword [byte ebp - 4], eax ; VA=00656F7A
c3_at 0x5f61, 5, call near 0x705944 ; VA=00656F7D
c3_at 0x5f66, 3, mov edx, dword [byte ebp + 8] ; VA=00656F82
c3_at 0x5f69, 5, call near 0x706090 ; VA=00656F85
c3_at 0x5f6e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00656F8A
c3_at 0x5f70, 2, je short 0x656f96 ; VA=00656F8C
c3_at 0x5f72, 3, lea edx, [byte ebp - 4] ; VA=00656F8E
c3_at 0x5f75, 5, call near 0x7cfde0 ; VA=00656F91
c3_at 0x5f7a, 3, mov eax, dword [byte ebp - 4] ; VA=00656F96
c3_at 0x5f7d, 1, pop ecx ; VA=00656F99
c3_at 0x5f7e, 1, pop ebp ; VA=00656F9A
c3_at 0x5f7f, 3, ret 4 ; VA=00656F9B
opaque 0x5f82, 0x25639e, 0x2
c3_at 0x5f84, 1, push ebp ; VA=00656FA0
c3_at 0x5f85, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656FA1
c3_at 0x5f87, 1, push ecx ; VA=00656FA3
c3_at 0x5f88, 1, push ebx ; VA=00656FA4
c3_at 0x5f89, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00656FA5
c3_at 0x5f8b, 3, mov dword [byte ebp - 4], eax ; VA=00656FA7
c3_at 0x5f8e, 5, call near 0x705944 ; VA=00656FAA
c3_at 0x5f93, 3, mov edx, dword [byte ebp + 8] ; VA=00656FAF
c3_at 0x5f96, 5, call near 0x706090 ; VA=00656FB2
c3_at 0x5f9b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00656FB7
c3_at 0x5f9d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00656FB9
c3_at 0x5f9f, 2, je short 0x656fcc ; VA=00656FBB
c3_at 0x5fa1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00656FBD
c3_at 0x5fa3, 5, call near 0x7cfd08 ; VA=00656FBF
c3_at 0x5fa8, 3, lea edx, [byte ebp - 4] ; VA=00656FC4
c3_at 0x5fab, 5, call near 0x7cfde0 ; VA=00656FC7
c3_at 0x5fb0, 3, mov eax, dword [byte ebp - 4] ; VA=00656FCC
c3_at 0x5fb3, 1, pop ebx ; VA=00656FCF
c3_at 0x5fb4, 1, pop ecx ; VA=00656FD0
c3_at 0x5fb5, 1, pop ebp ; VA=00656FD1
c3_at 0x5fb6, 3, ret 4 ; VA=00656FD2
opaque 0x5fb9, 0x2563d5, 0x3
c3_at 0x5fbc, 1, push ebp ; VA=00656FD8
c3_at 0x5fbd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00656FD9
c3_at 0x5fbf, 1, push ecx ; VA=00656FDB
c3_at 0x5fc0, 5, call near 0x705944 ; VA=00656FDC
c3_at 0x5fc5, 3, mov edx, dword [byte ebp + 8] ; VA=00656FE1
c3_at 0x5fc8, 5, call near 0x706090 ; VA=00656FE4
c3_at 0x5fcd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00656FE9
c3_at 0x5fcf, 2, je short 0x657004 ; VA=00656FEB
c3_at 0x5fd1, 7, cmp byte [dword eax + 0xa0], strict byte 0 ; VA=00656FED
c3_at 0x5fd8, 2, je short 0x657004 ; VA=00656FF4
c3_at 0x5fda, 6, mov eax, dword [dword eax + 0x98] ; VA=00656FF6
c3_at 0x5fe0, 3, mov eax, dword [byte eax + 0x60] ; VA=00656FFC
c3_at 0x5fe3, 3, mov dword [byte ebp - 4], eax ; VA=00656FFF
c3_at 0x5fe6, 2, jmp short 0x657009 ; VA=00657002
c3_at 0x5fe8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00657004
c3_at 0x5fea, 3, mov dword [byte ebp - 4], eax ; VA=00657006
c3_at 0x5fed, 3, fld dword [byte ebp - 4] ; VA=00657009
c3_at 0x5ff0, 1, pop ecx ; VA=0065700C
c3_at 0x5ff1, 1, pop ebp ; VA=0065700D
c3_at 0x5ff2, 3, ret 4 ; VA=0065700E
opaque 0x5ff5, 0x256411, 0x3
c3_at 0x5ff8, 1, push ebp ; VA=00657014
c3_at 0x5ff9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657015
c3_at 0x5ffb, 1, push ecx ; VA=00657017
c3_at 0x5ffc, 5, call near 0x705944 ; VA=00657018
c3_at 0x6001, 3, mov edx, dword [byte ebp + 8] ; VA=0065701D
c3_at 0x6004, 5, call near 0x706090 ; VA=00657020
c3_at 0x6009, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00657025
c3_at 0x600b, 2, je short 0x657035 ; VA=00657027
c3_at 0x600d, 6, fld qword [dword eax + 0x148] ; VA=00657029
c3_at 0x6013, 3, fstp dword [byte ebp - 4] ; VA=0065702F
c3_at 0x6016, 1, wait ; VA=00657032
c3_at 0x6017, 2, jmp short 0x65703a ; VA=00657033
c3_at 0x6019, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00657035
c3_at 0x601b, 3, mov dword [byte ebp - 4], eax ; VA=00657037
c3_at 0x601e, 3, fld dword [byte ebp - 4] ; VA=0065703A
c3_at 0x6021, 1, pop ecx ; VA=0065703D
c3_at 0x6022, 1, pop ebp ; VA=0065703E
c3_at 0x6023, 3, ret 4 ; VA=0065703F
opaque 0x6026, 0x256442, 0x2
c3_at 0x6028, 1, push ebp ; VA=00657044
c3_at 0x6029, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657045
c3_at 0x602b, 1, push ebx ; VA=00657047
c3_at 0x602c, 5, call near 0x705944 ; VA=00657048
c3_at 0x6031, 3, mov edx, dword [byte ebp + 8] ; VA=0065704D
c3_at 0x6034, 5, call near 0x706090 ; VA=00657050
c3_at 0x6039, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00657055
c3_at 0x603b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00657057
c3_at 0x603d, 2, je short 0x657078 ; VA=00657059
c3_at 0x603f, 5, call near 0x705944 ; VA=0065705B
c3_at 0x6044, 3, mov eax, dword [byte eax + 0x4c] ; VA=00657060
c3_at 0x6047, 3, mov eax, dword [byte eax + 0x70] ; VA=00657063
c3_at 0x604a, 3, mov edx, dword [byte eax + 0x50] ; VA=00657066
c3_at 0x604d, 6, mov dword [dword ebx + 0x148], edx ; VA=00657069
c3_at 0x6053, 3, mov edx, dword [byte eax + 0x54] ; VA=0065706F
c3_at 0x6056, 6, mov dword [dword ebx + 0x14c], edx ; VA=00657072
c3_at 0x605c, 1, pop ebx ; VA=00657078
c3_at 0x605d, 1, pop ebp ; VA=00657079
c3_at 0x605e, 3, ret 4 ; VA=0065707A
opaque 0x6061, 0x25647d, 0x3
c3_at 0x6064, 1, push ebp ; VA=00657080
c3_at 0x6065, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657081
c3_at 0x6067, 3, add esp, strict byte -0x10 ; VA=00657083
c3_at 0x606a, 1, push esi ; VA=00657086
c3_at 0x606b, 5, call near 0x705944 ; VA=00657087
c3_at 0x6070, 3, mov edx, dword [byte ebp + 8] ; VA=0065708C
c3_at 0x6073, 5, call near 0x706090 ; VA=0065708F
c3_at 0x6078, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00657094
c3_at 0x607a, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00657096
c3_at 0x607c, 2, je short 0x6570b7 ; VA=00657098
c3_at 0x607e, 5, call near 0x705944 ; VA=0065709A
c3_at 0x6083, 3, mov eax, dword [byte eax + 0x4c] ; VA=0065709F
c3_at 0x6086, 3, mov eax, dword [byte eax + 0x70] ; VA=006570A2
c3_at 0x6089, 3, lea edx, [byte ebp - 0x10] ; VA=006570A5
c3_at 0x608c, 5, call near 0x50b6d4 ; VA=006570A8
c3_at 0x6091, 3, lea edx, [byte ebp - 0x10] ; VA=006570AD
c3_at 0x6094, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006570B0
c3_at 0x6096, 2, mov ecx, dword [eax] ; VA=006570B2
c3_at 0x6098, 3, call dword [byte ecx + 0x30] ; VA=006570B4
c3_at 0x609b, 1, pop esi ; VA=006570B7
c3_at 0x609c, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006570B8
c3_at 0x609e, 1, pop ebp ; VA=006570BA
c3_at 0x609f, 3, ret 4 ; VA=006570BB
opaque 0x60a2, 0x2564be, 0x2
c3_at 0x60a4, 1, push ebp ; VA=006570C0
c3_at 0x60a5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006570C1
c3_at 0x60a7, 3, add esp, strict byte -0x10 ; VA=006570C3
c3_at 0x60aa, 1, push esi ; VA=006570C6
c3_at 0x60ab, 5, call near 0x705944 ; VA=006570C7
c3_at 0x60b0, 3, mov edx, dword [byte ebp + 8] ; VA=006570CC
c3_at 0x60b3, 5, call near 0x706090 ; VA=006570CF
c3_at 0x60b8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006570D4
c3_at 0x60ba, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006570D6
c3_at 0x60bc, 2, je short 0x65710b ; VA=006570D8
c3_at 0x60be, 5, call near 0x705944 ; VA=006570DA
c3_at 0x60c3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006570DF
c3_at 0x60c6, 3, mov eax, dword [byte eax + 0x70] ; VA=006570E2
c3_at 0x60c9, 3, lea edx, [byte ebp - 0x10] ; VA=006570E5
c3_at 0x60cc, 5, call near 0x50b6d4 ; VA=006570E8
c3_at 0x60d1, 3, fld qword [byte ebp - 8] ; VA=006570ED
c3_at 0x60d4, 3, fsub dword [byte ebp + 0xc] ; VA=006570F0
c3_at 0x60d7, 6, fstp qword [dword esi + 0x148] ; VA=006570F3
c3_at 0x60dd, 1, wait ; VA=006570F9
c3_at 0x60de, 3, fld dword [byte ebp + 0xc] ; VA=006570FA
c3_at 0x60e1, 3, fstp qword [byte ebp - 0x10] ; VA=006570FD
c3_at 0x60e4, 1, wait ; VA=00657100
c3_at 0x60e5, 3, lea edx, [byte ebp - 0x10] ; VA=00657101
c3_at 0x60e8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00657104
c3_at 0x60ea, 2, mov ecx, dword [eax] ; VA=00657106
c3_at 0x60ec, 3, call dword [byte ecx + 0x30] ; VA=00657108
c3_at 0x60ef, 1, pop esi ; VA=0065710B
c3_at 0x60f0, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0065710C
c3_at 0x60f2, 1, pop ebp ; VA=0065710E
c3_at 0x60f3, 3, ret 8 ; VA=0065710F
opaque 0x60f6, 0x256512, 0x2
c3_at 0x60f8, 1, push ebp ; VA=00657114
c3_at 0x60f9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657115
c3_at 0x60fb, 1, push ebx ; VA=00657117
c3_at 0x60fc, 5, call near 0x705944 ; VA=00657118
c3_at 0x6101, 3, mov edx, dword [byte ebp + 8] ; VA=0065711D
c3_at 0x6104, 5, call near 0x706090 ; VA=00657120
c3_at 0x6109, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00657125
c3_at 0x610b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00657127
c3_at 0x610d, 2, je short 0x657142 ; VA=00657129
c3_at 0x610f, 5, call near 0x705944 ; VA=0065712B
c3_at 0x6114, 3, mov eax, dword [byte eax + 0x4c] ; VA=00657130
c3_at 0x6117, 5, call near 0x710238 ; VA=00657133
c3_at 0x611c, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00657138
c3_at 0x611f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0065713B
c3_at 0x6121, 5, call near 0x828694 ; VA=0065713D
c3_at 0x6126, 1, pop ebx ; VA=00657142
c3_at 0x6127, 1, pop ebp ; VA=00657143
c3_at 0x6128, 3, ret 8 ; VA=00657144
opaque 0x612b, 0x256547, 0x1
c3_at 0x612c, 1, push ebp ; VA=00657148
c3_at 0x612d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657149
c3_at 0x612f, 5, call near 0x705944 ; VA=0065714B
c3_at 0x6134, 3, mov edx, dword [byte ebp + 8] ; VA=00657150
c3_at 0x6137, 5, call near 0x706090 ; VA=00657153
c3_at 0x613c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00657158
c3_at 0x613e, 2, je short 0x65717f ; VA=0065715A
c3_at 0x6140, 7, cmp dword [dword eax + 0xd0], strict byte 0 ; VA=0065715C
c3_at 0x6147, 2, je short 0x65717f ; VA=00657163
c3_at 0x6149, 6, mov edx, dword [dword eax + 0xd0] ; VA=00657165
c3_at 0x614f, 4, cmp dword [byte edx + 8], strict byte 0 ; VA=0065716B
c3_at 0x6153, 2, je short 0x65717f ; VA=0065716F
c3_at 0x6155, 6, mov eax, dword [dword eax + 0xd0] ; VA=00657171
c3_at 0x615b, 3, mov eax, dword [byte eax + 8] ; VA=00657177
c3_at 0x615e, 3, mov eax, dword [byte eax + 8] ; VA=0065717A
c3_at 0x6161, 2, jmp short 0x657181 ; VA=0065717D
c3_at 0x6163, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065717F
c3_at 0x6165, 1, pop ebp ; VA=00657181
c3_at 0x6166, 3, ret 4 ; VA=00657182
opaque 0x6169, 0x256585, 0x3
c3_at 0x616c, 1, push ebp ; VA=00657188
c3_at 0x616d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657189
c3_at 0x616f, 5, call near 0x705944 ; VA=0065718B
c3_at 0x6174, 3, mov edx, dword [byte ebp + 8] ; VA=00657190
c3_at 0x6177, 5, call near 0x706090 ; VA=00657193
c3_at 0x617c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00657198
c3_at 0x617e, 2, je short 0x6571bf ; VA=0065719A
c3_at 0x6180, 7, cmp dword [dword eax + 0xd0], strict byte 0 ; VA=0065719C
c3_at 0x6187, 2, je short 0x6571bf ; VA=006571A3
c3_at 0x6189, 6, mov edx, dword [dword eax + 0xd0] ; VA=006571A5
c3_at 0x618f, 4, cmp dword [byte edx + 8], strict byte 0 ; VA=006571AB
c3_at 0x6193, 2, je short 0x6571bf ; VA=006571AF
c3_at 0x6195, 6, mov eax, dword [dword eax + 0xd0] ; VA=006571B1
c3_at 0x619b, 3, mov eax, dword [byte eax + 8] ; VA=006571B7
c3_at 0x619e, 3, mov eax, dword [byte eax + 0xc] ; VA=006571BA
c3_at 0x61a1, 2, jmp short 0x6571c1 ; VA=006571BD
c3_at 0x61a3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006571BF
c3_at 0x61a5, 1, pop ebp ; VA=006571C1
c3_at 0x61a6, 3, ret 4 ; VA=006571C2
opaque 0x61a9, 0x2565c5, 0x3
c3_at 0x61ac, 1, push ebp ; VA=006571C8
c3_at 0x61ad, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006571C9
c3_at 0x61af, 5, call near 0x705944 ; VA=006571CB
c3_at 0x61b4, 3, mov edx, dword [byte ebp + 8] ; VA=006571D0
c3_at 0x61b7, 5, call near 0x706090 ; VA=006571D3
c3_at 0x61bc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006571D8
c3_at 0x61be, 2, je short 0x65721d ; VA=006571DA
c3_at 0x61c0, 7, cmp dword [dword eax + 0xd0], strict byte 0 ; VA=006571DC
c3_at 0x61c7, 2, je short 0x65721d ; VA=006571E3
c3_at 0x61c9, 6, mov edx, dword [dword eax + 0xd0] ; VA=006571E5
c3_at 0x61cf, 4, cmp dword [byte edx + 8], strict byte 0 ; VA=006571EB
c3_at 0x61d3, 2, je short 0x65721d ; VA=006571EF
c3_at 0x61d5, 6, mov eax, dword [dword eax + 0xd0] ; VA=006571F1
c3_at 0x61db, 3, mov eax, dword [byte eax + 8] ; VA=006571F7
c3_at 0x61de, 4, cmp byte [byte eax + 0x10], strict byte 0 ; VA=006571FA
c3_at 0x61e2, 2, jne short 0x65720d ; VA=006571FE
c3_at 0x61e4, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00657200
c3_at 0x61e7, 3, mov edx, dword [byte ebp + 0xc] ; VA=00657203
c3_at 0x61ea, 5, call near 0x84a130 ; VA=00657206
c3_at 0x61ef, 2, jmp short 0x65721f ; VA=0065720B
c3_at 0x61f1, 3, mov ecx, dword [byte eax + 8] ; VA=0065720D
c3_at 0x61f4, 3, sub ecx, dword [byte ebp + 0x10] ; VA=00657210
c3_at 0x61f7, 3, mov edx, dword [byte ebp + 0xc] ; VA=00657213
c3_at 0x61fa, 5, call near 0x84a130 ; VA=00657216
c3_at 0x61ff, 2, jmp short 0x65721f ; VA=0065721B
c3_at 0x6201, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065721D
c3_at 0x6203, 1, pop ebp ; VA=0065721F
c3_at 0x6204, 3, ret 0xc ; VA=00657220
opaque 0x6207, 0x256623, 0x1
c3_at 0x6208, 1, push ebp ; VA=00657224
c3_at 0x6209, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657225
c3_at 0x620b, 5, call near 0x705944 ; VA=00657227
c3_at 0x6210, 3, mov edx, dword [byte ebp + 8] ; VA=0065722C
c3_at 0x6213, 5, call near 0x706090 ; VA=0065722F
c3_at 0x6218, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00657234
c3_at 0x621a, 2, je short 0x65725b ; VA=00657236
c3_at 0x621c, 7, cmp dword [dword eax + 0xd0], strict byte 0 ; VA=00657238
c3_at 0x6223, 2, je short 0x65725b ; VA=0065723F
c3_at 0x6225, 6, mov edx, dword [dword eax + 0xd0] ; VA=00657241
c3_at 0x622b, 4, cmp dword [byte edx + 8], strict byte 0 ; VA=00657247
c3_at 0x622f, 2, je short 0x65725b ; VA=0065724B
c3_at 0x6231, 6, mov eax, dword [dword eax + 0xd0] ; VA=0065724D
c3_at 0x6237, 3, mov eax, dword [byte eax + 8] ; VA=00657253
c3_at 0x623a, 3, mov al, byte [byte eax + 0x10] ; VA=00657256
c3_at 0x623d, 2, jmp short 0x65725d ; VA=00657259
c3_at 0x623f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065725B
c3_at 0x6241, 1, pop ebp ; VA=0065725D
c3_at 0x6242, 3, ret 4 ; VA=0065725E
opaque 0x6245, 0x256661, 0x3
c3_at 0x6248, 1, push ebp ; VA=00657264
c3_at 0x6249, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657265
c3_at 0x624b, 5, call near 0x705944 ; VA=00657267
c3_at 0x6250, 3, mov edx, dword [byte ebp + 8] ; VA=0065726C
c3_at 0x6253, 5, call near 0x706090 ; VA=0065726F
c3_at 0x6258, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00657274
c3_at 0x625a, 2, je short 0x65729c ; VA=00657276
c3_at 0x625c, 7, cmp dword [dword eax + 0xd0], strict byte 0 ; VA=00657278
c3_at 0x6263, 2, je short 0x65729c ; VA=0065727F
c3_at 0x6265, 6, mov edx, dword [dword eax + 0xd0] ; VA=00657281
c3_at 0x626b, 4, cmp dword [byte edx + 8], strict byte 0 ; VA=00657287
c3_at 0x626f, 2, je short 0x65729c ; VA=0065728B
c3_at 0x6271, 6, mov eax, dword [dword eax + 0xd0] ; VA=0065728D
c3_at 0x6277, 3, mov eax, dword [byte eax + 8] ; VA=00657293
c3_at 0x627a, 3, mov dl, byte [byte ebp + 0xc] ; VA=00657296
c3_at 0x627d, 3, mov byte [byte eax + 0x10], dl ; VA=00657299
c3_at 0x6280, 1, pop ebp ; VA=0065729C
c3_at 0x6281, 3, ret 8 ; VA=0065729D
c3_at 0x6284, 1, push ebp ; VA=006572A0
c3_at 0x6285, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006572A1
c3_at 0x6287, 5, call near 0x705944 ; VA=006572A3
c3_at 0x628c, 3, mov edx, dword [byte ebp + 8] ; VA=006572A8
c3_at 0x628f, 5, call near 0x706090 ; VA=006572AB
c3_at 0x6294, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006572B0
c3_at 0x6296, 2, je short 0x6572bf ; VA=006572B2
c3_at 0x6298, 6, mov eax, dword [dword eax + 0xcc] ; VA=006572B4
c3_at 0x629e, 3, mov al, byte [byte eax + 4] ; VA=006572BA
c3_at 0x62a1, 2, jmp short 0x6572c1 ; VA=006572BD
c3_at 0x62a3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006572BF
c3_at 0x62a5, 1, pop ebp ; VA=006572C1
c3_at 0x62a6, 3, ret 4 ; VA=006572C2
opaque 0x62a9, 0x2566c5, 0x3
c3_at 0x62ac, 1, push ebp ; VA=006572C8
c3_at 0x62ad, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006572C9
c3_at 0x62af, 5, call near 0x705944 ; VA=006572CB
c3_at 0x62b4, 3, mov edx, dword [byte ebp + 8] ; VA=006572D0
c3_at 0x62b7, 5, call near 0x706090 ; VA=006572D3
c3_at 0x62bc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006572D8
c3_at 0x62be, 2, je short 0x6572e8 ; VA=006572DA
c3_at 0x62c0, 6, mov eax, dword [dword eax + 0xcc] ; VA=006572DC
c3_at 0x62c6, 3, mov dl, byte [byte ebp + 0xc] ; VA=006572E2
c3_at 0x62c9, 3, mov byte [byte eax + 4], dl ; VA=006572E5
c3_at 0x62cc, 1, pop ebp ; VA=006572E8
c3_at 0x62cd, 3, ret 8 ; VA=006572E9
c3_at 0x62d0, 5, call near 0x705944 ; VA=006572EC
c3_at 0x62d5, 5, call near 0x705d48 ; VA=006572F1
c3_at 0x62da, 2, c3rr 0x84, al, al ; test al, al ; VA=006572F6
c3_at 0x62dc, 2, je short 0x657311 ; VA=006572F8
c3_at 0x62de, 5, call near 0x705944 ; VA=006572FA
c3_at 0x62e3, 5, call near 0x705d38 ; VA=006572FF
c3_at 0x62e8, 6, mov eax, dword [dword eax + 0xcc] ; VA=00657304
c3_at 0x62ee, 6, mov al, byte [dword eax + 0x168] ; VA=0065730A
c3_at 0x62f4, 1, ret ; VA=00657310
c3_at 0x62f5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00657311
c3_at 0x62f7, 1, ret ; VA=00657313
c3_at 0x62f8, 1, push ebp ; VA=00657314
c3_at 0x62f9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657315
c3_at 0x62fb, 5, call near 0x705944 ; VA=00657317
c3_at 0x6300, 5, call near 0x705d48 ; VA=0065731C
c3_at 0x6305, 2, c3rr 0x84, al, al ; test al, al ; VA=00657321
c3_at 0x6307, 2, je short 0x65733e ; VA=00657323
c3_at 0x6309, 5, call near 0x705944 ; VA=00657325
c3_at 0x630e, 5, call near 0x705d38 ; VA=0065732A
c3_at 0x6313, 6, mov eax, dword [dword eax + 0xcc] ; VA=0065732F
c3_at 0x6319, 3, mov dl, byte [byte ebp + 8] ; VA=00657335
c3_at 0x631c, 6, mov byte [dword eax + 0x168], dl ; VA=00657338
c3_at 0x6322, 1, pop ebp ; VA=0065733E
c3_at 0x6323, 3, ret 4 ; VA=0065733F
opaque 0x6326, 0x256742, 0x2
c3_at 0x6328, 1, push ebp ; VA=00657344
c3_at 0x6329, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657345
c3_at 0x632b, 5, call near 0x705944 ; VA=00657347
c3_at 0x6330, 3, mov edx, dword [byte ebp + 8] ; VA=0065734C
c3_at 0x6333, 5, call near 0x706090 ; VA=0065734F
c3_at 0x6338, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00657354
c3_at 0x633a, 2, je short 0x657366 ; VA=00657356
c3_at 0x633c, 6, mov eax, dword [dword eax + 0xcc] ; VA=00657358
c3_at 0x6342, 6, mov al, byte [dword eax + 0x168] ; VA=0065735E
c3_at 0x6348, 2, jmp short 0x657368 ; VA=00657364
c3_at 0x634a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00657366
c3_at 0x634c, 1, pop ebp ; VA=00657368
c3_at 0x634d, 3, ret 4 ; VA=00657369
c3_at 0x6350, 1, push ebp ; VA=0065736C
c3_at 0x6351, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065736D
c3_at 0x6353, 5, call near 0x705944 ; VA=0065736F
c3_at 0x6358, 3, mov edx, dword [byte ebp + 8] ; VA=00657374
c3_at 0x635b, 5, call near 0x706090 ; VA=00657377
c3_at 0x6360, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065737C
c3_at 0x6362, 2, je short 0x65738f ; VA=0065737E
c3_at 0x6364, 6, mov eax, dword [dword eax + 0xcc] ; VA=00657380
c3_at 0x636a, 3, mov dl, byte [byte ebp + 0xc] ; VA=00657386
c3_at 0x636d, 6, mov byte [dword eax + 0x168], dl ; VA=00657389
c3_at 0x6373, 1, pop ebp ; VA=0065738F
c3_at 0x6374, 3, ret 8 ; VA=00657390
opaque 0x6377, 0x256793, 0x1
c3_at 0x6378, 1, push ecx ; VA=00657394
c3_at 0x6379, 5, call near 0x705944 ; VA=00657395
c3_at 0x637e, 5, call near 0x705d48 ; VA=0065739A
c3_at 0x6383, 2, c3rr 0x84, al, al ; test al, al ; VA=0065739F
c3_at 0x6385, 2, je short 0x6573be ; VA=006573A1
c3_at 0x6387, 5, call near 0x705944 ; VA=006573A3
c3_at 0x638c, 5, call near 0x705d38 ; VA=006573A8
c3_at 0x6391, 6, mov eax, dword [dword eax + 0xcc] ; VA=006573AD
c3_at 0x6397, 6, mov eax, dword [dword eax + 0x16c] ; VA=006573B3
c3_at 0x639d, 3, mov dword [esp], eax ; VA=006573B9
c3_at 0x63a0, 2, jmp short 0x6573c3 ; VA=006573BC
c3_at 0x63a2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006573BE
c3_at 0x63a4, 3, mov dword [esp], eax ; VA=006573C0
c3_at 0x63a7, 3, fld dword [esp] ; VA=006573C3
c3_at 0x63aa, 1, pop edx ; VA=006573C6
c3_at 0x63ab, 1, ret ; VA=006573C7
c3_at 0x63ac, 1, push ebp ; VA=006573C8
c3_at 0x63ad, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006573C9
c3_at 0x63af, 5, call near 0x705944 ; VA=006573CB
c3_at 0x63b4, 5, call near 0x705d48 ; VA=006573D0
c3_at 0x63b9, 2, c3rr 0x84, al, al ; test al, al ; VA=006573D5
c3_at 0x63bb, 2, je short 0x6573f2 ; VA=006573D7
c3_at 0x63bd, 5, call near 0x705944 ; VA=006573D9
c3_at 0x63c2, 5, call near 0x705d38 ; VA=006573DE
c3_at 0x63c7, 6, mov eax, dword [dword eax + 0xcc] ; VA=006573E3
c3_at 0x63cd, 3, mov edx, dword [byte ebp + 8] ; VA=006573E9
c3_at 0x63d0, 6, mov dword [dword eax + 0x16c], edx ; VA=006573EC
c3_at 0x63d6, 1, pop ebp ; VA=006573F2
c3_at 0x63d7, 3, ret 4 ; VA=006573F3
opaque 0x63da, 0x2567f6, 0x2
c3_at 0x63dc, 1, push ebp ; VA=006573F8
c3_at 0x63dd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006573F9
c3_at 0x63df, 1, push ecx ; VA=006573FB
c3_at 0x63e0, 5, call near 0x705944 ; VA=006573FC
c3_at 0x63e5, 3, mov edx, dword [byte ebp + 8] ; VA=00657401
c3_at 0x63e8, 5, call near 0x706090 ; VA=00657404
c3_at 0x63ed, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00657409
c3_at 0x63ef, 2, je short 0x65741e ; VA=0065740B
c3_at 0x63f1, 6, mov eax, dword [dword eax + 0xcc] ; VA=0065740D
c3_at 0x63f7, 6, mov eax, dword [dword eax + 0x16c] ; VA=00657413
c3_at 0x63fd, 3, mov dword [byte ebp - 4], eax ; VA=00657419
c3_at 0x6400, 2, jmp short 0x657423 ; VA=0065741C
c3_at 0x6402, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065741E
c3_at 0x6404, 3, mov dword [byte ebp - 4], eax ; VA=00657420
c3_at 0x6407, 3, fld dword [byte ebp - 4] ; VA=00657423
c3_at 0x640a, 1, pop ecx ; VA=00657426
c3_at 0x640b, 1, pop ebp ; VA=00657427
c3_at 0x640c, 3, ret 4 ; VA=00657428
opaque 0x640f, 0x25682b, 0x1
c3_at 0x6410, 1, push ebp ; VA=0065742C
c3_at 0x6411, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065742D
c3_at 0x6413, 5, call near 0x705944 ; VA=0065742F
c3_at 0x6418, 3, mov edx, dword [byte ebp + 8] ; VA=00657434
c3_at 0x641b, 5, call near 0x706090 ; VA=00657437
c3_at 0x6420, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065743C
c3_at 0x6422, 2, je short 0x65744f ; VA=0065743E
c3_at 0x6424, 6, mov eax, dword [dword eax + 0xcc] ; VA=00657440
c3_at 0x642a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00657446
c3_at 0x642d, 6, mov dword [dword eax + 0x16c], edx ; VA=00657449
c3_at 0x6433, 1, pop ebp ; VA=0065744F
c3_at 0x6434, 3, ret 8 ; VA=00657450
opaque 0x6437, 0x256853, 0x1
c3_at 0x6438, 1, push ecx ; VA=00657454
c3_at 0x6439, 5, call near 0x705944 ; VA=00657455
c3_at 0x643e, 5, call near 0x705d48 ; VA=0065745A
c3_at 0x6443, 2, c3rr 0x84, al, al ; test al, al ; VA=0065745F
c3_at 0x6445, 2, je short 0x65747e ; VA=00657461
c3_at 0x6447, 5, call near 0x705944 ; VA=00657463
c3_at 0x644c, 5, call near 0x705d38 ; VA=00657468
c3_at 0x6451, 6, mov eax, dword [dword eax + 0xcc] ; VA=0065746D
c3_at 0x6457, 6, mov eax, dword [dword eax + 0x170] ; VA=00657473
c3_at 0x645d, 3, mov dword [esp], eax ; VA=00657479
c3_at 0x6460, 2, jmp short 0x657483 ; VA=0065747C
c3_at 0x6462, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065747E
c3_at 0x6464, 3, mov dword [esp], eax ; VA=00657480
c3_at 0x6467, 3, fld dword [esp] ; VA=00657483
c3_at 0x646a, 1, pop edx ; VA=00657486
c3_at 0x646b, 1, ret ; VA=00657487
c3_at 0x646c, 1, push ebp ; VA=00657488
c3_at 0x646d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657489
c3_at 0x646f, 5, call near 0x705944 ; VA=0065748B
c3_at 0x6474, 5, call near 0x705d48 ; VA=00657490
c3_at 0x6479, 2, c3rr 0x84, al, al ; test al, al ; VA=00657495
c3_at 0x647b, 2, je short 0x6574b2 ; VA=00657497
c3_at 0x647d, 5, call near 0x705944 ; VA=00657499
c3_at 0x6482, 5, call near 0x705d38 ; VA=0065749E
c3_at 0x6487, 6, mov eax, dword [dword eax + 0xcc] ; VA=006574A3
c3_at 0x648d, 3, mov edx, dword [byte ebp + 8] ; VA=006574A9
c3_at 0x6490, 6, mov dword [dword eax + 0x170], edx ; VA=006574AC
c3_at 0x6496, 1, pop ebp ; VA=006574B2
c3_at 0x6497, 3, ret 4 ; VA=006574B3
opaque 0x649a, 0x2568b6, 0x2
c3_at 0x649c, 1, push ebp ; VA=006574B8
c3_at 0x649d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006574B9
c3_at 0x649f, 1, push ecx ; VA=006574BB
c3_at 0x64a0, 5, call near 0x705944 ; VA=006574BC
c3_at 0x64a5, 3, mov edx, dword [byte ebp + 8] ; VA=006574C1
c3_at 0x64a8, 5, call near 0x706090 ; VA=006574C4
c3_at 0x64ad, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006574C9
c3_at 0x64af, 2, je short 0x6574de ; VA=006574CB
c3_at 0x64b1, 6, mov eax, dword [dword eax + 0xcc] ; VA=006574CD
c3_at 0x64b7, 6, mov eax, dword [dword eax + 0x170] ; VA=006574D3
c3_at 0x64bd, 3, mov dword [byte ebp - 4], eax ; VA=006574D9
c3_at 0x64c0, 2, jmp short 0x6574e3 ; VA=006574DC
c3_at 0x64c2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006574DE
c3_at 0x64c4, 3, mov dword [byte ebp - 4], eax ; VA=006574E0
c3_at 0x64c7, 3, fld dword [byte ebp - 4] ; VA=006574E3
c3_at 0x64ca, 1, pop ecx ; VA=006574E6
c3_at 0x64cb, 1, pop ebp ; VA=006574E7
c3_at 0x64cc, 3, ret 4 ; VA=006574E8
opaque 0x64cf, 0x2568eb, 0x1
c3_at 0x64d0, 1, push ebp ; VA=006574EC
c3_at 0x64d1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006574ED
c3_at 0x64d3, 5, call near 0x705944 ; VA=006574EF
c3_at 0x64d8, 3, mov edx, dword [byte ebp + 8] ; VA=006574F4
c3_at 0x64db, 5, call near 0x706090 ; VA=006574F7
c3_at 0x64e0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006574FC
c3_at 0x64e2, 2, je short 0x65750f ; VA=006574FE
c3_at 0x64e4, 6, mov eax, dword [dword eax + 0xcc] ; VA=00657500
c3_at 0x64ea, 3, mov edx, dword [byte ebp + 0xc] ; VA=00657506
c3_at 0x64ed, 6, mov dword [dword eax + 0x170], edx ; VA=00657509
c3_at 0x64f3, 1, pop ebp ; VA=0065750F
c3_at 0x64f4, 3, ret 8 ; VA=00657510
opaque 0x64f7, 0x256913, 0x1
c3_at 0x64f8, 5, call near 0x705944 ; VA=00657514
c3_at 0x64fd, 5, call near 0x705d48 ; VA=00657519
c3_at 0x6502, 2, c3rr 0x84, al, al ; test al, al ; VA=0065751E
c3_at 0x6504, 2, je short 0x657539 ; VA=00657520
c3_at 0x6506, 5, call near 0x705944 ; VA=00657522
c3_at 0x650b, 5, call near 0x705d38 ; VA=00657527
c3_at 0x6510, 6, mov eax, dword [dword eax + 0xcc] ; VA=0065752C
c3_at 0x6516, 6, mov eax, dword [dword eax + 0x174] ; VA=00657532
c3_at 0x651c, 1, ret ; VA=00657538
c3_at 0x651d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00657539
c3_at 0x651f, 1, ret ; VA=0065753B
c3_at 0x6520, 1, push ebp ; VA=0065753C
c3_at 0x6521, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065753D
c3_at 0x6523, 5, call near 0x705944 ; VA=0065753F
c3_at 0x6528, 5, call near 0x705d48 ; VA=00657544
c3_at 0x652d, 2, c3rr 0x84, al, al ; test al, al ; VA=00657549
c3_at 0x652f, 2, je short 0x657566 ; VA=0065754B
c3_at 0x6531, 5, call near 0x705944 ; VA=0065754D
c3_at 0x6536, 5, call near 0x705d38 ; VA=00657552
c3_at 0x653b, 6, mov eax, dword [dword eax + 0xcc] ; VA=00657557
c3_at 0x6541, 3, mov edx, dword [byte ebp + 8] ; VA=0065755D
c3_at 0x6544, 6, mov dword [dword eax + 0x174], edx ; VA=00657560
c3_at 0x654a, 1, pop ebp ; VA=00657566
c3_at 0x654b, 3, ret 4 ; VA=00657567
opaque 0x654e, 0x25696a, 0x2
c3_at 0x6550, 1, push ebp ; VA=0065756C
c3_at 0x6551, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065756D
c3_at 0x6553, 5, call near 0x705944 ; VA=0065756F
c3_at 0x6558, 3, mov edx, dword [byte ebp + 8] ; VA=00657574
c3_at 0x655b, 5, call near 0x706090 ; VA=00657577
c3_at 0x6560, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065757C
c3_at 0x6562, 2, je short 0x65758e ; VA=0065757E
c3_at 0x6564, 6, mov eax, dword [dword eax + 0xcc] ; VA=00657580
c3_at 0x656a, 6, mov eax, dword [dword eax + 0x174] ; VA=00657586
c3_at 0x6570, 2, jmp short 0x657590 ; VA=0065758C
c3_at 0x6572, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0065758E
c3_at 0x6574, 1, pop ebp ; VA=00657590
c3_at 0x6575, 3, ret 4 ; VA=00657591
c3_at 0x6578, 1, push ebp ; VA=00657594
c3_at 0x6579, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657595
c3_at 0x657b, 5, call near 0x705944 ; VA=00657597
c3_at 0x6580, 3, mov edx, dword [byte ebp + 8] ; VA=0065759C
c3_at 0x6583, 5, call near 0x706090 ; VA=0065759F
c3_at 0x6588, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006575A4
c3_at 0x658a, 2, je short 0x6575b7 ; VA=006575A6
c3_at 0x658c, 6, mov eax, dword [dword eax + 0xcc] ; VA=006575A8
c3_at 0x6592, 3, mov edx, dword [byte ebp + 0xc] ; VA=006575AE
c3_at 0x6595, 6, mov dword [dword eax + 0x174], edx ; VA=006575B1
c3_at 0x659b, 1, pop ebp ; VA=006575B7
c3_at 0x659c, 3, ret 8 ; VA=006575B8
opaque 0x659f, 0x2569bb, 0x1
c3_at 0x65a0, 1, push ebp ; VA=006575BC
c3_at 0x65a1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006575BD
c3_at 0x65a3, 1, push ebx ; VA=006575BF
c3_at 0x65a4, 1, push esi ; VA=006575C0
c3_at 0x65a5, 3, mov esi, dword [byte ebp + 0xc] ; VA=006575C1
c3_at 0x65a8, 5, call near 0x705944 ; VA=006575C4
c3_at 0x65ad, 3, mov edx, dword [byte ebp + 8] ; VA=006575C9
c3_at 0x65b0, 5, call near 0x706090 ; VA=006575CC
c3_at 0x65b5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006575D1
c3_at 0x65b7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006575D3
c3_at 0x65b9, 2, je short 0x6575fc ; VA=006575D5
c3_at 0x65bb, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006575D7
c3_at 0x65bd, 2, jl short 0x6575fc ; VA=006575D9
c3_at 0x65bf, 6, mov eax, dword [dword ebx + 0xcc] ; VA=006575DB
c3_at 0x65c5, 5, call near 0x7d1e20 ; VA=006575E1
c3_at 0x65ca, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=006575E6
c3_at 0x65cc, 2, jge short 0x6575fc ; VA=006575E8
c3_at 0x65ce, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006575EA
c3_at 0x65d0, 6, mov eax, dword [dword ebx + 0xcc] ; VA=006575EC
c3_at 0x65d6, 5, call near 0x7d5a2c ; VA=006575F2
c3_at 0x65db, 3, mov al, byte [byte eax + 0x14] ; VA=006575F7
c3_at 0x65de, 2, jmp short 0x6575fe ; VA=006575FA
c3_at 0x65e0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006575FC
c3_at 0x65e2, 1, pop esi ; VA=006575FE
c3_at 0x65e3, 1, pop ebx ; VA=006575FF
c3_at 0x65e4, 1, pop ebp ; VA=00657600
c3_at 0x65e5, 3, ret 8 ; VA=00657601
c3_at 0x65e8, 1, push ebp ; VA=00657604
c3_at 0x65e9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657605
c3_at 0x65eb, 1, push ebx ; VA=00657607
c3_at 0x65ec, 1, push esi ; VA=00657608
c3_at 0x65ed, 3, mov esi, dword [byte ebp + 0xc] ; VA=00657609
c3_at 0x65f0, 5, call near 0x705944 ; VA=0065760C
c3_at 0x65f5, 3, mov edx, dword [byte ebp + 8] ; VA=00657611
c3_at 0x65f8, 5, call near 0x706090 ; VA=00657614
c3_at 0x65fd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00657619
c3_at 0x65ff, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0065761B
c3_at 0x6601, 2, je short 0x657645 ; VA=0065761D
c3_at 0x6603, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0065761F
c3_at 0x6605, 2, jl short 0x657645 ; VA=00657621
c3_at 0x6607, 6, mov eax, dword [dword ebx + 0xcc] ; VA=00657623
c3_at 0x660d, 5, call near 0x7d1e20 ; VA=00657629
c3_at 0x6612, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=0065762E
c3_at 0x6614, 2, jge short 0x657645 ; VA=00657630
c3_at 0x6616, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00657632
c3_at 0x6618, 6, mov eax, dword [dword ebx + 0xcc] ; VA=00657634
c3_at 0x661e, 5, call near 0x7d5a2c ; VA=0065763A
c3_at 0x6623, 3, mov dl, byte [byte ebp + 0x10] ; VA=0065763F
c3_at 0x6626, 3, mov byte [byte eax + 0x14], dl ; VA=00657642
c3_at 0x6629, 1, pop esi ; VA=00657645
c3_at 0x662a, 1, pop ebx ; VA=00657646
c3_at 0x662b, 1, pop ebp ; VA=00657647
c3_at 0x662c, 3, ret 0xc ; VA=00657648
opaque 0x662f, 0x256a4b, 0x1
c3_at 0x6630, 1, push ecx ; VA=0065764C
c3_at 0x6631, 5, mov eax, dword [dword 0x8fcaf8] ; VA=0065764D
c3_at 0x6636, 2, mov eax, dword [eax] ; VA=00657652
c3_at 0x6638, 3, mov dword [esp], eax ; VA=00657654
c3_at 0x663b, 3, fld dword [esp] ; VA=00657657
c3_at 0x663e, 1, pop edx ; VA=0065765A
c3_at 0x663f, 1, ret ; VA=0065765B
c3_at 0x6640, 1, push ebp ; VA=0065765C
c3_at 0x6641, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065765D
c3_at 0x6643, 5, mov eax, dword [dword 0x8fcaf8] ; VA=0065765F
c3_at 0x6648, 3, mov edx, dword [byte ebp + 8] ; VA=00657664
c3_at 0x664b, 2, mov dword [eax], edx ; VA=00657667
c3_at 0x664d, 1, pop ebp ; VA=00657669
c3_at 0x664e, 3, ret 4 ; VA=0065766A
opaque 0x6651, 0x256a6d, 0x3
c3_at 0x6654, 1, push ebp ; VA=00657670
c3_at 0x6655, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657671
c3_at 0x6657, 5, call near 0x705944 ; VA=00657673
c3_at 0x665c, 3, mov edx, dword [byte ebp + 8] ; VA=00657678
c3_at 0x665f, 5, call near 0x706090 ; VA=0065767B
c3_at 0x6664, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00657680
c3_at 0x6666, 2, je short 0x65769a ; VA=00657682
c3_at 0x6668, 5, call near 0x5f1648 ; VA=00657684
c3_at 0x666d, 3, push dword [byte ebp + 0xc] ; VA=00657689
c3_at 0x6670, 3, push dword [byte ebp + 0x10] ; VA=0065768C
c3_at 0x6673, 3, push dword [byte ebp + 0x14] ; VA=0065768F
c3_at 0x6676, 3, mov eax, dword [byte eax + 0x24] ; VA=00657692
c3_at 0x6679, 5, call near 0x5f1868 ; VA=00657695
c3_at 0x667e, 1, pop ebp ; VA=0065769A
c3_at 0x667f, 3, ret 0x10 ; VA=0065769B
opaque 0x6682, 0x256a9e, 0x2
c3_at 0x6684, 1, push ebp ; VA=006576A0
c3_at 0x6685, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006576A1
c3_at 0x6687, 5, call near 0x705944 ; VA=006576A3
c3_at 0x668c, 3, mov edx, dword [byte ebp + 8] ; VA=006576A8
c3_at 0x668f, 5, call near 0x706090 ; VA=006576AB
c3_at 0x6694, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006576B0
c3_at 0x6696, 2, je short 0x6576ca ; VA=006576B2
c3_at 0x6698, 5, call near 0x5f1648 ; VA=006576B4
c3_at 0x669d, 3, push dword [byte ebp + 0xc] ; VA=006576B9
c3_at 0x66a0, 3, push dword [byte ebp + 0x10] ; VA=006576BC
c3_at 0x66a3, 3, push dword [byte ebp + 0x14] ; VA=006576BF
c3_at 0x66a6, 3, mov eax, dword [byte eax + 0x20] ; VA=006576C2
c3_at 0x66a9, 5, call near 0x5f1868 ; VA=006576C5
c3_at 0x66ae, 1, pop ebp ; VA=006576CA
c3_at 0x66af, 3, ret 0x10 ; VA=006576CB
opaque 0x66b2, 0x256ace, 0x2
c3_at 0x66b4, 1, push ebp ; VA=006576D0
c3_at 0x66b5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006576D1
c3_at 0x66b7, 5, call near 0x705944 ; VA=006576D3
c3_at 0x66bc, 3, mov edx, dword [byte ebp + 8] ; VA=006576D8
c3_at 0x66bf, 5, call near 0x706090 ; VA=006576DB
c3_at 0x66c4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006576E0
c3_at 0x66c6, 2, je short 0x6576ef ; VA=006576E2
c3_at 0x66c8, 5, call near 0x5f1648 ; VA=006576E4
c3_at 0x66cd, 3, mov edx, dword [byte ebp + 0xc] ; VA=006576E9
c3_at 0x66d0, 3, mov dword [byte eax + 0x14], edx ; VA=006576EC
c3_at 0x66d3, 1, pop ebp ; VA=006576EF
c3_at 0x66d4, 3, ret 8 ; VA=006576F0
opaque 0x66d7, 0x256af3, 0x1
c3_at 0x66d8, 1, push ebp ; VA=006576F4
c3_at 0x66d9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006576F5
c3_at 0x66db, 1, push ecx ; VA=006576F7
c3_at 0x66dc, 5, call near 0x705944 ; VA=006576F8
c3_at 0x66e1, 3, mov edx, dword [byte ebp + 8] ; VA=006576FD
c3_at 0x66e4, 5, call near 0x706090 ; VA=00657700
c3_at 0x66e9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00657705
c3_at 0x66eb, 2, je short 0x657712 ; VA=00657707
c3_at 0x66ed, 6, mov eax, dword [dword eax + 0x9c] ; VA=00657709
c3_at 0x66f3, 3, mov dword [byte ebp - 4], eax ; VA=0065770F
c3_at 0x66f6, 3, fld dword [byte ebp - 4] ; VA=00657712
c3_at 0x66f9, 1, pop ecx ; VA=00657715
c3_at 0x66fa, 1, pop ebp ; VA=00657716
c3_at 0x66fb, 3, ret 4 ; VA=00657717
opaque 0x66fe, 0x256b1a, 0x2
c3_at 0x6700, 1, push ebp ; VA=0065771C
c3_at 0x6701, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0065771D
c3_at 0x6703, 5, call near 0x705944 ; VA=0065771F
c3_at 0x6708, 3, mov edx, dword [byte ebp + 8] ; VA=00657724
c3_at 0x670b, 5, call near 0x706090 ; VA=00657727
c3_at 0x6710, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0065772C
c3_at 0x6712, 2, je short 0x657739 ; VA=0065772E
c3_at 0x6714, 3, mov edx, dword [byte ebp + 0xc] ; VA=00657730
c3_at 0x6717, 6, mov dword [dword eax + 0x9c], edx ; VA=00657733
c3_at 0x671d, 1, pop ebp ; VA=00657739
c3_at 0x671e, 3, ret 8 ; VA=0065773A
opaque 0x6721, 0x256b3d, 0x3
c3_at 0x6724, 1, push ebp ; VA=00657740
c3_at 0x6725, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657741
c3_at 0x6727, 3, add esp, strict byte -0x4c ; VA=00657743
c3_at 0x672a, 1, push ebx ; VA=00657746
c3_at 0x672b, 5, call near 0x705944 ; VA=00657747
c3_at 0x6730, 3, mov edx, dword [byte ebp + 8] ; VA=0065774C
c3_at 0x6733, 5, call near 0x706090 ; VA=0065774F
c3_at 0x6738, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00657754
c3_at 0x673a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00657756
c3_at 0x673c, 2, je short 0x6577a3 ; VA=00657758
c3_at 0x673e, 3, lea edx, [byte ebp - 0x40] ; VA=0065775A
c3_at 0x6741, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065775D
c3_at 0x6743, 5, call near 0x4ca134 ; VA=0065775F
c3_at 0x6748, 3, lea eax, [byte ebp - 0x40] ; VA=00657764
c3_at 0x674b, 5, call near 0x4a5048 ; VA=00657767
c3_at 0x6750, 3, lea edx, [byte ebp - 0x4c] ; VA=0065776C
c3_at 0x6753, 3, lea eax, [byte ebp - 0x40] ; VA=0065776F
c3_at 0x6756, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00657772
c3_at 0x6758, 5, call near 0x4a70fc ; VA=00657774
c3_at 0x675d, 3, push dword [byte ebp - 0x4c] ; VA=00657779
c3_at 0x6760, 5, call near 0x4a6520 ; VA=0065777C
c3_at 0x6765, 3, mov eax, dword [byte ebp + 0xc] ; VA=00657781
c3_at 0x6768, 2, fstp dword [eax] ; VA=00657784
c3_at 0x676a, 1, wait ; VA=00657786
c3_at 0x676b, 3, push dword [byte ebp - 0x48] ; VA=00657787
c3_at 0x676e, 5, call near 0x4a6520 ; VA=0065778A
c3_at 0x6773, 3, mov eax, dword [byte ebp + 0x10] ; VA=0065778F
c3_at 0x6776, 2, fstp dword [eax] ; VA=00657792
c3_at 0x6778, 1, wait ; VA=00657794
c3_at 0x6779, 3, push dword [byte ebp - 0x44] ; VA=00657795
c3_at 0x677c, 5, call near 0x4a6520 ; VA=00657798
c3_at 0x6781, 3, mov eax, dword [byte ebp + 0x14] ; VA=0065779D
c3_at 0x6784, 2, fstp dword [eax] ; VA=006577A0
c3_at 0x6786, 1, wait ; VA=006577A2
c3_at 0x6787, 1, pop ebx ; VA=006577A3
c3_at 0x6788, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006577A4
c3_at 0x678a, 1, pop ebp ; VA=006577A6
c3_at 0x678b, 3, ret 0x10 ; VA=006577A7
opaque 0x678e, 0x256baa, 0x2
c3_at 0x6790, 1, push ebp ; VA=006577AC
c3_at 0x6791, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006577AD
c3_at 0x6793, 1, push ebx ; VA=006577AF
c3_at 0x6794, 5, call near 0x705944 ; VA=006577B0
c3_at 0x6799, 3, mov edx, dword [byte ebp + 8] ; VA=006577B5
c3_at 0x679c, 5, call near 0x706090 ; VA=006577B8
c3_at 0x67a1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006577BD
c3_at 0x67a3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006577BF
c3_at 0x67a5, 2, je short 0x6577cc ; VA=006577C1
c3_at 0x67a7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006577C3
c3_at 0x67a9, 5, call near 0x7ccf9c ; VA=006577C5
c3_at 0x67ae, 2, jmp short 0x6577ce ; VA=006577CA
c3_at 0x67b0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006577CC
c3_at 0x67b2, 1, pop ebx ; VA=006577CE
c3_at 0x67b3, 1, pop ebp ; VA=006577CF
c3_at 0x67b4, 3, ret 4 ; VA=006577D0
opaque 0x67b7, 0x256bd3, 0x1
c3_at 0x67b8, 1, push ebp ; VA=006577D4
c3_at 0x67b9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006577D5
c3_at 0x67bb, 5, call near 0x705944 ; VA=006577D7
c3_at 0x67c0, 3, mov edx, dword [byte ebp + 8] ; VA=006577DC
c3_at 0x67c3, 5, call near 0x706484 ; VA=006577DF
c3_at 0x67c8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006577E4
c3_at 0x67ca, 2, je short 0x6577fe ; VA=006577E6
c3_at 0x67cc, 7, cmp dword [dword eax + 0x80], strict byte 0 ; VA=006577E8
c3_at 0x67d3, 2, je short 0x6577fe ; VA=006577EF
c3_at 0x67d5, 6, mov eax, dword [dword eax + 0x80] ; VA=006577F1
c3_at 0x67db, 5, call near 0x4eec64 ; VA=006577F7
c3_at 0x67e0, 2, jmp short 0x657800 ; VA=006577FC
c3_at 0x67e2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006577FE
c3_at 0x67e4, 1, pop ebp ; VA=00657800
c3_at 0x67e5, 3, ret 4 ; VA=00657801
c3_at 0x67e8, 1, push ebp ; VA=00657804
c3_at 0x67e9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657805
c3_at 0x67eb, 1, push ebx ; VA=00657807
c3_at 0x67ec, 5, call near 0x705944 ; VA=00657808
c3_at 0x67f1, 3, mov edx, dword [byte ebp + 8] ; VA=0065780D
c3_at 0x67f4, 5, call near 0x706484 ; VA=00657810
c3_at 0x67f9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00657815
c3_at 0x67fb, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00657817
c3_at 0x67fd, 2, je short 0x657829 ; VA=00657819
c3_at 0x67ff, 3, mov eax, dword [byte ebx + 0x18] ; VA=0065781B
c3_at 0x6802, 5, call near 0x4ef158 ; VA=0065781E
c3_at 0x6807, 4, movzx eax, byte [byte eax + 0x1f] ; VA=00657823
c3_at 0x680b, 2, jmp short 0x65782b ; VA=00657827
c3_at 0x680d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00657829
c3_at 0x680f, 1, pop ebx ; VA=0065782B
c3_at 0x6810, 1, pop ebp ; VA=0065782C
c3_at 0x6811, 3, ret 4 ; VA=0065782D
c3_at 0x6814, 1, push ebp ; VA=00657830
c3_at 0x6815, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00657831
c3_at 0x6817, 1, push ebx ; VA=00657833
c3_at 0x6818, 1, push esi ; VA=00657834
c3_at 0x6819, 5, call near 0x705944 ; VA=00657835
c3_at 0x681e, 3, mov edx, dword [byte ebp + 8] ; VA=0065783A
c3_at 0x6821, 5, call near 0x706090 ; VA=0065783D
c3_at 0x6826, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00657842
c3_at 0x6828, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00657844
c3_at 0x682a, 2, je short 0x65789f ; VA=00657846
c3_at 0x682c, 6, mov esi, dword [dword ebx + 0xc8] ; VA=00657848
c3_at 0x6832, 3, mov edx, dword [byte esi + 0x40] ; VA=0065784E
c3_at 0x6835, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00657851
c3_at 0x6837, 5, call near 0x846754 ; VA=00657853
c3_at 0x683c, 2, c3rr 0x84, al, al ; test al, al ; VA=00657858
c3_at 0x683e, 2, je short 0x65789f ; VA=0065785A
c3_at 0x6840, 6, mov eax, dword [dword ebx + 0xc8] ; VA=0065785C
c3_at 0x6846, 3, mov eax, dword [byte eax + 0x40] ; VA=00657862
c3_at 0x6849, 3, mov edx, dword [byte eax + 0xc] ; VA=00657865
c3_at 0x684c, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00657868
c3_at 0x684f, 2, mov dword [ecx], edx ; VA=0065786B
c3_at 0x6851, 3, mov edx, dword [byte eax + 0x10] ; VA=0065786D
c3_at 0x6854, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00657870
c3_at 0x6857, 2, mov dword [ecx], edx ; VA=00657873
c3_at 0x6859, 3, mov edx, dword [byte eax + 0x14] ; VA=00657875
c3_at 0x685c, 3, mov ecx, dword [byte ebp + 0x14] ; VA=00657878
c3_at 0x685f, 2, mov dword [ecx], edx ; VA=0065787B
c3_at 0x6861, 3, mov dl, byte [byte eax + 0x18] ; VA=0065787D
c3_at 0x6864, 3, mov ecx, dword [byte ebp + 0x18] ; VA=00657880
c3_at 0x6867, 2, mov byte [ecx], dl ; VA=00657883
c3_at 0x6869, 3, mov edx, dword [byte eax + 0x1c] ; VA=00657885
c3_at 0x686c, 3, mov ecx, dword [byte ebp + 0x1c] ; VA=00657888
c3_at 0x686f, 2, mov dword [ecx], edx ; VA=0065788B
c3_at 0x6871, 3, mov edx, dword [byte eax + 0x20] ; VA=0065788D
c3_at 0x6874, 3, mov ecx, dword [byte ebp + 0x20] ; VA=00657890
c3_at 0x6877, 2, mov dword [ecx], edx ; VA=00657893
c3_at 0x6879, 3, mov eax, dword [byte eax + 0x24] ; VA=00657895
c3_at 0x687c, 3, mov edx, dword [byte ebp + 0x24] ; VA=00657898
c3_at 0x687f, 2, mov dword [edx], eax ; VA=0065789B
c3_at 0x6881, 2, jmp short 0x6578db ; VA=0065789D
c3_at 0x6883, 3, mov eax, dword [byte ebx + 0x50] ; VA=0065789F
c3_at 0x6886, 3, mov edx, dword [byte eax + 0x1c] ; VA=006578A2
c3_at 0x6889, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006578A5
c3_at 0x688c, 2, mov dword [ecx], edx ; VA=006578A8
c3_at 0x688e, 3, mov edx, dword [byte eax + 0x20] ; VA=006578AA
c3_at 0x6891, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006578AD
c3_at 0x6894, 2, mov dword [ecx], edx ; VA=006578B0
c3_at 0x6896, 3, mov eax, dword [byte eax + 0x24] ; VA=006578B2
c3_at 0x6899, 3, mov edx, dword [byte ebp + 0x14] ; VA=006578B5
c3_at 0x689c, 2, mov dword [edx], eax ; VA=006578B8
c3_at 0x689e, 3, mov eax, dword [byte ebp + 0x18] ; VA=006578BA
c3_at 0x68a1, 3, mov byte [eax], strict byte 0 ; VA=006578BD
c3_at 0x68a4, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006578C0
c3_at 0x68a7, 6, mov dword [eax], strict dword 0x3f800000 ; VA=006578C3
c3_at 0x68ad, 3, mov eax, dword [byte ebp + 0x20] ; VA=006578C9
c3_at 0x68b0, 6, mov dword [eax], strict dword 0x3f800000 ; VA=006578CC
c3_at 0x68b6, 3, mov eax, dword [byte ebp + 0x24] ; VA=006578D2
c3_at 0x68b9, 6, mov dword [eax], strict dword 0x3f800000 ; VA=006578D5
c3_at 0x68bf, 1, pop esi ; VA=006578DB
c3_at 0x68c0, 1, pop ebx ; VA=006578DC
c3_at 0x68c1, 1, pop ebp ; VA=006578DD
c3_at 0x68c2, 3, ret 0x20 ; VA=006578DE
opaque 0x68c5, 0x256ce1, 0x3b
c3_at 0x6900, 1, push ebx ; VA=0065791C
c3_at 0x6901, 1, push esi ; VA=0065791D
c3_at 0x6902, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0065791E
c3_at 0x6904, 5, mov ecx, strict dword 0x660bf0 ; VA=00657920
c3_at 0x6909, 5, mov edx, strict dword 0x65906c ; VA=00657925
c3_at 0x690e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065792A
c3_at 0x6910, 2, mov esi, dword [eax] ; VA=0065792C
c3_at 0x6912, 3, call dword [byte esi + 0x30] ; VA=0065792E
c3_at 0x6915, 5, mov ecx, strict dword 0x660c10 ; VA=00657931
c3_at 0x691a, 5, mov edx, strict dword 0x6590b4 ; VA=00657936
c3_at 0x691f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065793B
c3_at 0x6921, 2, mov esi, dword [eax] ; VA=0065793D
c3_at 0x6923, 3, call dword [byte esi + 0x30] ; VA=0065793F
c3_at 0x6926, 5, mov ecx, strict dword 0x660c30 ; VA=00657942
c3_at 0x692b, 5, mov edx, strict dword 0x659104 ; VA=00657947
c3_at 0x6930, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065794C
c3_at 0x6932, 2, mov esi, dword [eax] ; VA=0065794E
c3_at 0x6934, 3, call dword [byte esi + 0x30] ; VA=00657950
c3_at 0x6937, 5, mov ecx, strict dword 0x660c64 ; VA=00657953
c3_at 0x693c, 5, mov edx, strict dword 0x659150 ; VA=00657958
c3_at 0x6941, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065795D
c3_at 0x6943, 2, mov esi, dword [eax] ; VA=0065795F
c3_at 0x6945, 3, call dword [byte esi + 0x30] ; VA=00657961
c3_at 0x6948, 5, mov ecx, strict dword 0x660c88 ; VA=00657964
c3_at 0x694d, 5, mov edx, strict dword 0x6591a0 ; VA=00657969
c3_at 0x6952, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065796E
c3_at 0x6954, 2, mov esi, dword [eax] ; VA=00657970
c3_at 0x6956, 3, call dword [byte esi + 0x30] ; VA=00657972
c3_at 0x6959, 5, mov ecx, strict dword 0x660cd8 ; VA=00657975
c3_at 0x695e, 5, mov edx, strict dword 0x6591fc ; VA=0065797A
c3_at 0x6963, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065797F
c3_at 0x6965, 2, mov esi, dword [eax] ; VA=00657981
c3_at 0x6967, 3, call dword [byte esi + 0x30] ; VA=00657983
c3_at 0x696a, 5, mov ecx, strict dword 0x660d14 ; VA=00657986
c3_at 0x696f, 5, mov edx, strict dword 0x659264 ; VA=0065798B
c3_at 0x6974, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657990
c3_at 0x6976, 2, mov esi, dword [eax] ; VA=00657992
c3_at 0x6978, 3, call dword [byte esi + 0x30] ; VA=00657994
c3_at 0x697b, 5, mov ecx, strict dword 0x660d4c ; VA=00657997
c3_at 0x6980, 5, mov edx, strict dword 0x6592b8 ; VA=0065799C
c3_at 0x6985, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006579A1
c3_at 0x6987, 2, mov esi, dword [eax] ; VA=006579A3
c3_at 0x6989, 3, call dword [byte esi + 0x30] ; VA=006579A5
c3_at 0x698c, 5, mov ecx, strict dword 0x660d84 ; VA=006579A8
c3_at 0x6991, 5, mov edx, strict dword 0x659310 ; VA=006579AD
c3_at 0x6996, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006579B2
c3_at 0x6998, 2, mov esi, dword [eax] ; VA=006579B4
c3_at 0x699a, 3, call dword [byte esi + 0x30] ; VA=006579B6
c3_at 0x699d, 5, mov ecx, strict dword 0x660da4 ; VA=006579B9
c3_at 0x69a2, 5, mov edx, strict dword 0x659354 ; VA=006579BE
c3_at 0x69a7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006579C3
c3_at 0x69a9, 2, mov esi, dword [eax] ; VA=006579C5
c3_at 0x69ab, 3, call dword [byte esi + 0x30] ; VA=006579C7
c3_at 0x69ae, 5, mov ecx, strict dword 0x660dc8 ; VA=006579CA
c3_at 0x69b3, 5, mov edx, strict dword 0x6593a4 ; VA=006579CF
c3_at 0x69b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006579D4
c3_at 0x69ba, 2, mov esi, dword [eax] ; VA=006579D6
c3_at 0x69bc, 3, call dword [byte esi + 0x30] ; VA=006579D8
c3_at 0x69bf, 5, mov ecx, strict dword 0x660df4 ; VA=006579DB
c3_at 0x69c4, 5, mov edx, strict dword 0x659410 ; VA=006579E0
c3_at 0x69c9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006579E5
c3_at 0x69cb, 2, mov esi, dword [eax] ; VA=006579E7
c3_at 0x69cd, 3, call dword [byte esi + 0x30] ; VA=006579E9
c3_at 0x69d0, 5, mov ecx, strict dword 0x660e14 ; VA=006579EC
c3_at 0x69d5, 5, mov edx, strict dword 0x65944c ; VA=006579F1
c3_at 0x69da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006579F6
c3_at 0x69dc, 2, mov esi, dword [eax] ; VA=006579F8
c3_at 0x69de, 3, call dword [byte esi + 0x30] ; VA=006579FA
c3_at 0x69e1, 5, mov ecx, strict dword 0x660e50 ; VA=006579FD
c3_at 0x69e6, 5, mov edx, strict dword 0x65948c ; VA=00657A02
c3_at 0x69eb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657A07
c3_at 0x69ed, 2, mov esi, dword [eax] ; VA=00657A09
c3_at 0x69ef, 3, call dword [byte esi + 0x30] ; VA=00657A0B
c3_at 0x69f2, 5, mov ecx, strict dword 0x660e88 ; VA=00657A0E
c3_at 0x69f7, 5, mov edx, strict dword 0x6594d4 ; VA=00657A13
c3_at 0x69fc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657A18
c3_at 0x69fe, 2, mov esi, dword [eax] ; VA=00657A1A
c3_at 0x6a00, 3, call dword [byte esi + 0x30] ; VA=00657A1C
c3_at 0x6a03, 5, mov ecx, strict dword 0x660ee8 ; VA=00657A1F
c3_at 0x6a08, 5, mov edx, strict dword 0x659534 ; VA=00657A24
c3_at 0x6a0d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657A29
c3_at 0x6a0f, 2, mov esi, dword [eax] ; VA=00657A2B
c3_at 0x6a11, 3, call dword [byte esi + 0x30] ; VA=00657A2D
c3_at 0x6a14, 5, mov ecx, strict dword 0x660f34 ; VA=00657A30
c3_at 0x6a19, 5, mov edx, strict dword 0x659594 ; VA=00657A35
c3_at 0x6a1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657A3A
c3_at 0x6a20, 2, mov esi, dword [eax] ; VA=00657A3C
c3_at 0x6a22, 3, call dword [byte esi + 0x30] ; VA=00657A3E
c3_at 0x6a25, 5, mov ecx, strict dword 0x660f7c ; VA=00657A41
c3_at 0x6a2a, 5, mov edx, strict dword 0x6595fc ; VA=00657A46
c3_at 0x6a2f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657A4B
c3_at 0x6a31, 2, mov esi, dword [eax] ; VA=00657A4D
c3_at 0x6a33, 3, call dword [byte esi + 0x30] ; VA=00657A4F
c3_at 0x6a36, 5, mov ecx, strict dword 0x660fac ; VA=00657A52
c3_at 0x6a3b, 5, mov edx, strict dword 0x65965c ; VA=00657A57
c3_at 0x6a40, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657A5C
c3_at 0x6a42, 2, mov esi, dword [eax] ; VA=00657A5E
c3_at 0x6a44, 3, call dword [byte esi + 0x30] ; VA=00657A60
c3_at 0x6a47, 5, mov ecx, strict dword 0x660fd4 ; VA=00657A63
c3_at 0x6a4c, 5, mov edx, strict dword 0x6596a0 ; VA=00657A68
c3_at 0x6a51, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657A6D
c3_at 0x6a53, 2, mov esi, dword [eax] ; VA=00657A6F
c3_at 0x6a55, 3, call dword [byte esi + 0x30] ; VA=00657A71
c3_at 0x6a58, 5, mov ecx, strict dword 0x660ffc ; VA=00657A74
c3_at 0x6a5d, 5, mov edx, strict dword 0x6596e4 ; VA=00657A79
c3_at 0x6a62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657A7E
c3_at 0x6a64, 2, mov esi, dword [eax] ; VA=00657A80
c3_at 0x6a66, 3, call dword [byte esi + 0x30] ; VA=00657A82
c3_at 0x6a69, 5, mov ecx, strict dword 0x661024 ; VA=00657A85
c3_at 0x6a6e, 5, mov edx, strict dword 0x659728 ; VA=00657A8A
c3_at 0x6a73, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657A8F
c3_at 0x6a75, 2, mov esi, dword [eax] ; VA=00657A91
c3_at 0x6a77, 3, call dword [byte esi + 0x30] ; VA=00657A93
c3_at 0x6a7a, 5, mov ecx, strict dword 0x66104c ; VA=00657A96
c3_at 0x6a7f, 5, mov edx, strict dword 0x65976c ; VA=00657A9B
c3_at 0x6a84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657AA0
c3_at 0x6a86, 2, mov esi, dword [eax] ; VA=00657AA2
c3_at 0x6a88, 3, call dword [byte esi + 0x30] ; VA=00657AA4
c3_at 0x6a8b, 5, mov ecx, strict dword 0x661078 ; VA=00657AA7
c3_at 0x6a90, 5, mov edx, strict dword 0x6597b8 ; VA=00657AAC
c3_at 0x6a95, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657AB1
c3_at 0x6a97, 2, mov esi, dword [eax] ; VA=00657AB3
c3_at 0x6a99, 3, call dword [byte esi + 0x30] ; VA=00657AB5
c3_at 0x6a9c, 5, mov ecx, strict dword 0x6610b4 ; VA=00657AB8
c3_at 0x6aa1, 5, mov edx, strict dword 0x6597f0 ; VA=00657ABD
c3_at 0x6aa6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657AC2
c3_at 0x6aa8, 2, mov esi, dword [eax] ; VA=00657AC4
c3_at 0x6aaa, 3, call dword [byte esi + 0x30] ; VA=00657AC6
c3_at 0x6aad, 5, mov ecx, strict dword 0x6610ec ; VA=00657AC9
c3_at 0x6ab2, 5, mov edx, strict dword 0x659828 ; VA=00657ACE
c3_at 0x6ab7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657AD3
c3_at 0x6ab9, 2, mov esi, dword [eax] ; VA=00657AD5
c3_at 0x6abb, 3, call dword [byte esi + 0x30] ; VA=00657AD7
c3_at 0x6abe, 5, mov ecx, strict dword 0x661110 ; VA=00657ADA
c3_at 0x6ac3, 5, mov edx, strict dword 0x659860 ; VA=00657ADF
c3_at 0x6ac8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657AE4
c3_at 0x6aca, 2, mov esi, dword [eax] ; VA=00657AE6
c3_at 0x6acc, 3, call dword [byte esi + 0x30] ; VA=00657AE8
c3_at 0x6acf, 5, mov ecx, strict dword 0x661138 ; VA=00657AEB
c3_at 0x6ad4, 5, mov edx, strict dword 0x6598b4 ; VA=00657AF0
c3_at 0x6ad9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657AF5
c3_at 0x6adb, 2, mov esi, dword [eax] ; VA=00657AF7
c3_at 0x6add, 3, call dword [byte esi + 0x30] ; VA=00657AF9
c3_at 0x6ae0, 5, mov ecx, strict dword 0x661160 ; VA=00657AFC
c3_at 0x6ae5, 5, mov edx, strict dword 0x659908 ; VA=00657B01
c3_at 0x6aea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657B06
c3_at 0x6aec, 2, mov esi, dword [eax] ; VA=00657B08
c3_at 0x6aee, 3, call dword [byte esi + 0x30] ; VA=00657B0A
c3_at 0x6af1, 5, mov ecx, strict dword 0x661188 ; VA=00657B0D
c3_at 0x6af6, 5, mov edx, strict dword 0x65995c ; VA=00657B12
c3_at 0x6afb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657B17
c3_at 0x6afd, 2, mov esi, dword [eax] ; VA=00657B19
c3_at 0x6aff, 3, call dword [byte esi + 0x30] ; VA=00657B1B
c3_at 0x6b02, 5, mov ecx, strict dword 0x6611b0 ; VA=00657B1E
c3_at 0x6b07, 5, mov edx, strict dword 0x6599c0 ; VA=00657B23
c3_at 0x6b0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657B28
c3_at 0x6b0e, 2, mov esi, dword [eax] ; VA=00657B2A
c3_at 0x6b10, 3, call dword [byte esi + 0x30] ; VA=00657B2C
c3_at 0x6b13, 5, mov ecx, strict dword 0x6611e8 ; VA=00657B2F
c3_at 0x6b18, 5, mov edx, strict dword 0x659a18 ; VA=00657B34
c3_at 0x6b1d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657B39
c3_at 0x6b1f, 2, mov esi, dword [eax] ; VA=00657B3B
c3_at 0x6b21, 3, call dword [byte esi + 0x30] ; VA=00657B3D
c3_at 0x6b24, 5, mov ecx, strict dword 0x66120c ; VA=00657B40
c3_at 0x6b29, 5, mov edx, strict dword 0x659a80 ; VA=00657B45
c3_at 0x6b2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657B4A
c3_at 0x6b30, 2, mov esi, dword [eax] ; VA=00657B4C
c3_at 0x6b32, 3, call dword [byte esi + 0x30] ; VA=00657B4E
c3_at 0x6b35, 5, mov ecx, strict dword 0x66124c ; VA=00657B51
c3_at 0x6b3a, 5, mov edx, strict dword 0x659ae8 ; VA=00657B56
c3_at 0x6b3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657B5B
c3_at 0x6b41, 2, mov esi, dword [eax] ; VA=00657B5D
c3_at 0x6b43, 3, call dword [byte esi + 0x30] ; VA=00657B5F
c3_at 0x6b46, 5, mov ecx, strict dword 0x6612ac ; VA=00657B62
c3_at 0x6b4b, 5, mov edx, strict dword 0x659b3c ; VA=00657B67
c3_at 0x6b50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657B6C
c3_at 0x6b52, 2, mov esi, dword [eax] ; VA=00657B6E
c3_at 0x6b54, 3, call dword [byte esi + 0x30] ; VA=00657B70
c3_at 0x6b57, 5, mov ecx, strict dword 0x6612cc ; VA=00657B73
c3_at 0x6b5c, 5, mov edx, strict dword 0x659b94 ; VA=00657B78
c3_at 0x6b61, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657B7D
c3_at 0x6b63, 2, mov esi, dword [eax] ; VA=00657B7F
c3_at 0x6b65, 3, call dword [byte esi + 0x30] ; VA=00657B81
c3_at 0x6b68, 5, mov ecx, strict dword 0x6612ec ; VA=00657B84
c3_at 0x6b6d, 5, mov edx, strict dword 0x659be0 ; VA=00657B89
c3_at 0x6b72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657B8E
c3_at 0x6b74, 2, mov esi, dword [eax] ; VA=00657B90
c3_at 0x6b76, 3, call dword [byte esi + 0x30] ; VA=00657B92
c3_at 0x6b79, 5, mov ecx, strict dword 0x661324 ; VA=00657B95
c3_at 0x6b7e, 5, mov edx, strict dword 0x659c3c ; VA=00657B9A
c3_at 0x6b83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657B9F
c3_at 0x6b85, 2, mov esi, dword [eax] ; VA=00657BA1
c3_at 0x6b87, 3, call dword [byte esi + 0x30] ; VA=00657BA3
c3_at 0x6b8a, 5, mov ecx, strict dword 0x66137c ; VA=00657BA6
c3_at 0x6b8f, 5, mov edx, strict dword 0x659ca4 ; VA=00657BAB
c3_at 0x6b94, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657BB0
c3_at 0x6b96, 2, mov esi, dword [eax] ; VA=00657BB2
c3_at 0x6b98, 3, call dword [byte esi + 0x30] ; VA=00657BB4
c3_at 0x6b9b, 5, mov ecx, strict dword 0x6613c0 ; VA=00657BB7
c3_at 0x6ba0, 5, mov edx, strict dword 0x659d04 ; VA=00657BBC
c3_at 0x6ba5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657BC1
c3_at 0x6ba7, 2, mov esi, dword [eax] ; VA=00657BC3
c3_at 0x6ba9, 3, call dword [byte esi + 0x30] ; VA=00657BC5
c3_at 0x6bac, 5, mov ecx, strict dword 0x661410 ; VA=00657BC8
c3_at 0x6bb1, 5, mov edx, strict dword 0x659d6c ; VA=00657BCD
c3_at 0x6bb6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657BD2
c3_at 0x6bb8, 2, mov esi, dword [eax] ; VA=00657BD4
c3_at 0x6bba, 3, call dword [byte esi + 0x30] ; VA=00657BD6
c3_at 0x6bbd, 5, mov ecx, strict dword 0x661448 ; VA=00657BD9
c3_at 0x6bc2, 5, mov edx, strict dword 0x659dd0 ; VA=00657BDE
c3_at 0x6bc7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657BE3
c3_at 0x6bc9, 2, mov esi, dword [eax] ; VA=00657BE5
c3_at 0x6bcb, 3, call dword [byte esi + 0x30] ; VA=00657BE7
c3_at 0x6bce, 5, mov ecx, strict dword 0x661468 ; VA=00657BEA
c3_at 0x6bd3, 5, mov edx, strict dword 0x659e18 ; VA=00657BEF
c3_at 0x6bd8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657BF4
c3_at 0x6bda, 2, mov esi, dword [eax] ; VA=00657BF6
c3_at 0x6bdc, 3, call dword [byte esi + 0x30] ; VA=00657BF8
c3_at 0x6bdf, 5, mov ecx, strict dword 0x661488 ; VA=00657BFB
c3_at 0x6be4, 5, mov edx, strict dword 0x659e60 ; VA=00657C00
c3_at 0x6be9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657C05
c3_at 0x6beb, 2, mov esi, dword [eax] ; VA=00657C07
c3_at 0x6bed, 3, call dword [byte esi + 0x30] ; VA=00657C09
c3_at 0x6bf0, 5, mov ecx, strict dword 0x6614ac ; VA=00657C0C
c3_at 0x6bf5, 5, mov edx, strict dword 0x659eb0 ; VA=00657C11
c3_at 0x6bfa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657C16
c3_at 0x6bfc, 2, mov esi, dword [eax] ; VA=00657C18
c3_at 0x6bfe, 3, call dword [byte esi + 0x30] ; VA=00657C1A
c3_at 0x6c01, 5, mov ecx, strict dword 0x6614d0 ; VA=00657C1D
c3_at 0x6c06, 5, mov edx, strict dword 0x659f00 ; VA=00657C22
c3_at 0x6c0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657C27
c3_at 0x6c0d, 2, mov esi, dword [eax] ; VA=00657C29
c3_at 0x6c0f, 3, call dword [byte esi + 0x30] ; VA=00657C2B
c3_at 0x6c12, 5, mov ecx, strict dword 0x6614f4 ; VA=00657C2E
c3_at 0x6c17, 5, mov edx, strict dword 0x659f50 ; VA=00657C33
c3_at 0x6c1c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657C38
c3_at 0x6c1e, 2, mov esi, dword [eax] ; VA=00657C3A
c3_at 0x6c20, 3, call dword [byte esi + 0x30] ; VA=00657C3C
c3_at 0x6c23, 5, mov ecx, strict dword 0x661514 ; VA=00657C3F
c3_at 0x6c28, 5, mov edx, strict dword 0x659fac ; VA=00657C44
c3_at 0x6c2d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657C49
c3_at 0x6c2f, 2, mov esi, dword [eax] ; VA=00657C4B
c3_at 0x6c31, 3, call dword [byte esi + 0x30] ; VA=00657C4D
c3_at 0x6c34, 5, mov ecx, strict dword 0x661538 ; VA=00657C50
c3_at 0x6c39, 5, mov edx, strict dword 0x659ff8 ; VA=00657C55
c3_at 0x6c3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657C5A
c3_at 0x6c40, 2, mov esi, dword [eax] ; VA=00657C5C
c3_at 0x6c42, 3, call dword [byte esi + 0x30] ; VA=00657C5E
c3_at 0x6c45, 5, mov ecx, strict dword 0x66155c ; VA=00657C61
c3_at 0x6c4a, 5, mov edx, strict dword 0x65a058 ; VA=00657C66
c3_at 0x6c4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657C6B
c3_at 0x6c51, 2, mov esi, dword [eax] ; VA=00657C6D
c3_at 0x6c53, 3, call dword [byte esi + 0x30] ; VA=00657C6F
c3_at 0x6c56, 5, mov ecx, strict dword 0x661584 ; VA=00657C72
c3_at 0x6c5b, 5, mov edx, strict dword 0x65a0b0 ; VA=00657C77
c3_at 0x6c60, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657C7C
c3_at 0x6c62, 2, mov esi, dword [eax] ; VA=00657C7E
c3_at 0x6c64, 3, call dword [byte esi + 0x30] ; VA=00657C80
c3_at 0x6c67, 5, mov ecx, strict dword 0x6615ac ; VA=00657C83
c3_at 0x6c6c, 5, mov edx, strict dword 0x65a104 ; VA=00657C88
c3_at 0x6c71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657C8D
c3_at 0x6c73, 2, mov esi, dword [eax] ; VA=00657C8F
c3_at 0x6c75, 3, call dword [byte esi + 0x30] ; VA=00657C91
c3_at 0x6c78, 5, mov ecx, strict dword 0x6615dc ; VA=00657C94
c3_at 0x6c7d, 5, mov edx, strict dword 0x65a170 ; VA=00657C99
c3_at 0x6c82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657C9E
c3_at 0x6c84, 2, mov esi, dword [eax] ; VA=00657CA0
c3_at 0x6c86, 3, call dword [byte esi + 0x30] ; VA=00657CA2
c3_at 0x6c89, 5, mov ecx, strict dword 0x661608 ; VA=00657CA5
c3_at 0x6c8e, 5, mov edx, strict dword 0x65a1c8 ; VA=00657CAA
c3_at 0x6c93, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657CAF
c3_at 0x6c95, 2, mov esi, dword [eax] ; VA=00657CB1
c3_at 0x6c97, 3, call dword [byte esi + 0x30] ; VA=00657CB3
c3_at 0x6c9a, 5, mov ecx, strict dword 0x661628 ; VA=00657CB6
c3_at 0x6c9f, 5, mov edx, strict dword 0x65a200 ; VA=00657CBB
c3_at 0x6ca4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657CC0
c3_at 0x6ca6, 2, mov esi, dword [eax] ; VA=00657CC2
c3_at 0x6ca8, 3, call dword [byte esi + 0x30] ; VA=00657CC4
c3_at 0x6cab, 5, mov ecx, strict dword 0x661648 ; VA=00657CC7
c3_at 0x6cb0, 5, mov edx, strict dword 0x65a24c ; VA=00657CCC
c3_at 0x6cb5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657CD1
c3_at 0x6cb7, 2, mov esi, dword [eax] ; VA=00657CD3
c3_at 0x6cb9, 3, call dword [byte esi + 0x30] ; VA=00657CD5
c3_at 0x6cbc, 5, mov ecx, strict dword 0x661674 ; VA=00657CD8
c3_at 0x6cc1, 5, mov edx, strict dword 0x65a2b4 ; VA=00657CDD
c3_at 0x6cc6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657CE2
c3_at 0x6cc8, 2, mov esi, dword [eax] ; VA=00657CE4
c3_at 0x6cca, 3, call dword [byte esi + 0x30] ; VA=00657CE6
c3_at 0x6ccd, 5, mov ecx, strict dword 0x66169c ; VA=00657CE9
c3_at 0x6cd2, 5, mov edx, strict dword 0x65a308 ; VA=00657CEE
c3_at 0x6cd7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657CF3
c3_at 0x6cd9, 2, mov esi, dword [eax] ; VA=00657CF5
c3_at 0x6cdb, 3, call dword [byte esi + 0x30] ; VA=00657CF7
c3_at 0x6cde, 5, mov ecx, strict dword 0x6616bc ; VA=00657CFA
c3_at 0x6ce3, 5, mov edx, strict dword 0x65a358 ; VA=00657CFF
c3_at 0x6ce8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657D04
c3_at 0x6cea, 2, mov esi, dword [eax] ; VA=00657D06
c3_at 0x6cec, 3, call dword [byte esi + 0x30] ; VA=00657D08
c3_at 0x6cef, 5, mov ecx, strict dword 0x6616dc ; VA=00657D0B
c3_at 0x6cf4, 5, mov edx, strict dword 0x65a3a8 ; VA=00657D10
c3_at 0x6cf9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657D15
c3_at 0x6cfb, 2, mov esi, dword [eax] ; VA=00657D17
c3_at 0x6cfd, 3, call dword [byte esi + 0x30] ; VA=00657D19
c3_at 0x6d00, 5, mov ecx, strict dword 0x6616fc ; VA=00657D1C
c3_at 0x6d05, 5, mov edx, strict dword 0x65a3f4 ; VA=00657D21
c3_at 0x6d0a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657D26
c3_at 0x6d0c, 2, mov esi, dword [eax] ; VA=00657D28
c3_at 0x6d0e, 3, call dword [byte esi + 0x30] ; VA=00657D2A
c3_at 0x6d11, 5, mov ecx, strict dword 0x661724 ; VA=00657D2D
c3_at 0x6d16, 5, mov edx, strict dword 0x65a438 ; VA=00657D32
c3_at 0x6d1b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657D37
c3_at 0x6d1d, 2, mov esi, dword [eax] ; VA=00657D39
c3_at 0x6d1f, 3, call dword [byte esi + 0x30] ; VA=00657D3B
c3_at 0x6d22, 5, mov ecx, strict dword 0x661744 ; VA=00657D3E
c3_at 0x6d27, 5, mov edx, strict dword 0x65a494 ; VA=00657D43
c3_at 0x6d2c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657D48
c3_at 0x6d2e, 2, mov esi, dword [eax] ; VA=00657D4A
c3_at 0x6d30, 3, call dword [byte esi + 0x30] ; VA=00657D4C
c3_at 0x6d33, 5, mov ecx, strict dword 0x661764 ; VA=00657D4F
c3_at 0x6d38, 5, mov edx, strict dword 0x65a4e0 ; VA=00657D54
c3_at 0x6d3d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657D59
c3_at 0x6d3f, 2, mov esi, dword [eax] ; VA=00657D5B
c3_at 0x6d41, 3, call dword [byte esi + 0x30] ; VA=00657D5D
c3_at 0x6d44, 5, mov ecx, strict dword 0x661788 ; VA=00657D60
c3_at 0x6d49, 5, mov edx, strict dword 0x65a528 ; VA=00657D65
c3_at 0x6d4e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657D6A
c3_at 0x6d50, 2, mov esi, dword [eax] ; VA=00657D6C
c3_at 0x6d52, 3, call dword [byte esi + 0x30] ; VA=00657D6E
c3_at 0x6d55, 5, mov ecx, strict dword 0x6617ac ; VA=00657D71
c3_at 0x6d5a, 5, mov edx, strict dword 0x65a570 ; VA=00657D76
c3_at 0x6d5f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657D7B
c3_at 0x6d61, 2, mov esi, dword [eax] ; VA=00657D7D
c3_at 0x6d63, 3, call dword [byte esi + 0x30] ; VA=00657D7F
c3_at 0x6d66, 5, mov ecx, strict dword 0x6617d0 ; VA=00657D82
c3_at 0x6d6b, 5, mov edx, strict dword 0x65a5b8 ; VA=00657D87
c3_at 0x6d70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657D8C
c3_at 0x6d72, 2, mov esi, dword [eax] ; VA=00657D8E
c3_at 0x6d74, 3, call dword [byte esi + 0x30] ; VA=00657D90
c3_at 0x6d77, 5, mov ecx, strict dword 0x6617f4 ; VA=00657D93
c3_at 0x6d7c, 5, mov edx, strict dword 0x65a60c ; VA=00657D98
c3_at 0x6d81, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657D9D
c3_at 0x6d83, 2, mov esi, dword [eax] ; VA=00657D9F
c3_at 0x6d85, 3, call dword [byte esi + 0x30] ; VA=00657DA1
c3_at 0x6d88, 5, mov ecx, strict dword 0x661818 ; VA=00657DA4
c3_at 0x6d8d, 5, mov edx, strict dword 0x65a664 ; VA=00657DA9
c3_at 0x6d92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657DAE
c3_at 0x6d94, 2, mov esi, dword [eax] ; VA=00657DB0
c3_at 0x6d96, 3, call dword [byte esi + 0x30] ; VA=00657DB2
c3_at 0x6d99, 5, mov ecx, strict dword 0x66183c ; VA=00657DB5
c3_at 0x6d9e, 5, mov edx, strict dword 0x65a6d0 ; VA=00657DBA
c3_at 0x6da3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657DBF
c3_at 0x6da5, 2, mov esi, dword [eax] ; VA=00657DC1
c3_at 0x6da7, 3, call dword [byte esi + 0x30] ; VA=00657DC3
c3_at 0x6daa, 5, mov ecx, strict dword 0x661860 ; VA=00657DC6
c3_at 0x6daf, 5, mov edx, strict dword 0x65a740 ; VA=00657DCB
c3_at 0x6db4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657DD0
c3_at 0x6db6, 2, mov esi, dword [eax] ; VA=00657DD2
c3_at 0x6db8, 3, call dword [byte esi + 0x30] ; VA=00657DD4
c3_at 0x6dbb, 5, mov ecx, strict dword 0x661884 ; VA=00657DD7
c3_at 0x6dc0, 5, mov edx, strict dword 0x65a788 ; VA=00657DDC
c3_at 0x6dc5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657DE1
c3_at 0x6dc7, 2, mov esi, dword [eax] ; VA=00657DE3
c3_at 0x6dc9, 3, call dword [byte esi + 0x30] ; VA=00657DE5
c3_at 0x6dcc, 5, mov ecx, strict dword 0x6618a8 ; VA=00657DE8
c3_at 0x6dd1, 5, mov edx, strict dword 0x65a7d4 ; VA=00657DED
c3_at 0x6dd6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657DF2
c3_at 0x6dd8, 2, mov esi, dword [eax] ; VA=00657DF4
c3_at 0x6dda, 3, call dword [byte esi + 0x30] ; VA=00657DF6
c3_at 0x6ddd, 5, mov ecx, strict dword 0x6618cc ; VA=00657DF9
c3_at 0x6de2, 5, mov edx, strict dword 0x65a824 ; VA=00657DFE
c3_at 0x6de7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657E03
c3_at 0x6de9, 2, mov esi, dword [eax] ; VA=00657E05
c3_at 0x6deb, 3, call dword [byte esi + 0x30] ; VA=00657E07
c3_at 0x6dee, 5, mov ecx, strict dword 0x6618f0 ; VA=00657E0A
c3_at 0x6df3, 5, mov edx, strict dword 0x65a890 ; VA=00657E0F
c3_at 0x6df8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657E14
c3_at 0x6dfa, 2, mov esi, dword [eax] ; VA=00657E16
c3_at 0x6dfc, 3, call dword [byte esi + 0x30] ; VA=00657E18
c3_at 0x6dff, 5, mov ecx, strict dword 0x661924 ; VA=00657E1B
c3_at 0x6e04, 5, mov edx, strict dword 0x65a8dc ; VA=00657E20
c3_at 0x6e09, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657E25
c3_at 0x6e0b, 2, mov esi, dword [eax] ; VA=00657E27
c3_at 0x6e0d, 3, call dword [byte esi + 0x30] ; VA=00657E29
c3_at 0x6e10, 5, mov ecx, strict dword 0x661958 ; VA=00657E2C
c3_at 0x6e15, 5, mov edx, strict dword 0x65a928 ; VA=00657E31
c3_at 0x6e1a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657E36
c3_at 0x6e1c, 2, mov esi, dword [eax] ; VA=00657E38
c3_at 0x6e1e, 3, call dword [byte esi + 0x30] ; VA=00657E3A
c3_at 0x6e21, 5, mov ecx, strict dword 0x66198c ; VA=00657E3D
c3_at 0x6e26, 5, mov edx, strict dword 0x65a974 ; VA=00657E42
c3_at 0x6e2b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657E47
c3_at 0x6e2d, 2, mov esi, dword [eax] ; VA=00657E49
c3_at 0x6e2f, 3, call dword [byte esi + 0x30] ; VA=00657E4B
c3_at 0x6e32, 5, mov ecx, strict dword 0x6619c0 ; VA=00657E4E
c3_at 0x6e37, 5, mov edx, strict dword 0x65a9c0 ; VA=00657E53
c3_at 0x6e3c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657E58
c3_at 0x6e3e, 2, mov esi, dword [eax] ; VA=00657E5A
c3_at 0x6e40, 3, call dword [byte esi + 0x30] ; VA=00657E5C
c3_at 0x6e43, 5, mov ecx, strict dword 0x6619f4 ; VA=00657E5F
c3_at 0x6e48, 5, mov edx, strict dword 0x65aa0c ; VA=00657E64
c3_at 0x6e4d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657E69
c3_at 0x6e4f, 2, mov esi, dword [eax] ; VA=00657E6B
c3_at 0x6e51, 3, call dword [byte esi + 0x30] ; VA=00657E6D
c3_at 0x6e54, 5, mov ecx, strict dword 0x661a28 ; VA=00657E70
c3_at 0x6e59, 5, mov edx, strict dword 0x65aa58 ; VA=00657E75
c3_at 0x6e5e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657E7A
c3_at 0x6e60, 2, mov esi, dword [eax] ; VA=00657E7C
c3_at 0x6e62, 3, call dword [byte esi + 0x30] ; VA=00657E7E
c3_at 0x6e65, 5, mov ecx, strict dword 0x661a5c ; VA=00657E81
c3_at 0x6e6a, 5, mov edx, strict dword 0x65aaa8 ; VA=00657E86
c3_at 0x6e6f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657E8B
c3_at 0x6e71, 2, mov esi, dword [eax] ; VA=00657E8D
c3_at 0x6e73, 3, call dword [byte esi + 0x30] ; VA=00657E8F
c3_at 0x6e76, 5, mov ecx, strict dword 0x661a90 ; VA=00657E92
c3_at 0x6e7b, 5, mov edx, strict dword 0x65aaf8 ; VA=00657E97
c3_at 0x6e80, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657E9C
c3_at 0x6e82, 2, mov esi, dword [eax] ; VA=00657E9E
c3_at 0x6e84, 3, call dword [byte esi + 0x30] ; VA=00657EA0
c3_at 0x6e87, 5, mov ecx, strict dword 0x661ac4 ; VA=00657EA3
c3_at 0x6e8c, 5, mov edx, strict dword 0x65ab48 ; VA=00657EA8
c3_at 0x6e91, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657EAD
c3_at 0x6e93, 2, mov esi, dword [eax] ; VA=00657EAF
c3_at 0x6e95, 3, call dword [byte esi + 0x30] ; VA=00657EB1
c3_at 0x6e98, 5, mov ecx, strict dword 0x661af8 ; VA=00657EB4
c3_at 0x6e9d, 5, mov edx, strict dword 0x65ab98 ; VA=00657EB9
c3_at 0x6ea2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657EBE
c3_at 0x6ea4, 2, mov esi, dword [eax] ; VA=00657EC0
c3_at 0x6ea6, 3, call dword [byte esi + 0x30] ; VA=00657EC2
c3_at 0x6ea9, 5, mov ecx, strict dword 0x661b2c ; VA=00657EC5
c3_at 0x6eae, 5, mov edx, strict dword 0x65abe8 ; VA=00657ECA
c3_at 0x6eb3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657ECF
c3_at 0x6eb5, 2, mov esi, dword [eax] ; VA=00657ED1
c3_at 0x6eb7, 3, call dword [byte esi + 0x30] ; VA=00657ED3
c3_at 0x6eba, 5, mov ecx, strict dword 0x661b60 ; VA=00657ED6
c3_at 0x6ebf, 5, mov edx, strict dword 0x65ac38 ; VA=00657EDB
c3_at 0x6ec4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657EE0
c3_at 0x6ec6, 2, mov esi, dword [eax] ; VA=00657EE2
c3_at 0x6ec8, 3, call dword [byte esi + 0x30] ; VA=00657EE4
c3_at 0x6ecb, 5, mov ecx, strict dword 0x661b88 ; VA=00657EE7
c3_at 0x6ed0, 5, mov edx, strict dword 0x65ac7c ; VA=00657EEC
c3_at 0x6ed5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657EF1
c3_at 0x6ed7, 2, mov esi, dword [eax] ; VA=00657EF3
c3_at 0x6ed9, 3, call dword [byte esi + 0x30] ; VA=00657EF5
c3_at 0x6edc, 5, mov ecx, strict dword 0x661bb4 ; VA=00657EF8
c3_at 0x6ee1, 5, mov edx, strict dword 0x65acc4 ; VA=00657EFD
c3_at 0x6ee6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657F02
c3_at 0x6ee8, 2, mov esi, dword [eax] ; VA=00657F04
c3_at 0x6eea, 3, call dword [byte esi + 0x30] ; VA=00657F06
c3_at 0x6eed, 5, mov ecx, strict dword 0x661be0 ; VA=00657F09
c3_at 0x6ef2, 5, mov edx, strict dword 0x65ad0c ; VA=00657F0E
c3_at 0x6ef7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657F13
c3_at 0x6ef9, 2, mov esi, dword [eax] ; VA=00657F15
c3_at 0x6efb, 3, call dword [byte esi + 0x30] ; VA=00657F17
c3_at 0x6efe, 5, mov ecx, strict dword 0x661c0c ; VA=00657F1A
c3_at 0x6f03, 5, mov edx, strict dword 0x65ad54 ; VA=00657F1F
c3_at 0x6f08, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657F24
c3_at 0x6f0a, 2, mov esi, dword [eax] ; VA=00657F26
c3_at 0x6f0c, 3, call dword [byte esi + 0x30] ; VA=00657F28
c3_at 0x6f0f, 5, mov ecx, strict dword 0x661c2c ; VA=00657F2B
c3_at 0x6f14, 5, mov edx, strict dword 0x65ad9c ; VA=00657F30
c3_at 0x6f19, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657F35
c3_at 0x6f1b, 2, mov esi, dword [eax] ; VA=00657F37
c3_at 0x6f1d, 3, call dword [byte esi + 0x30] ; VA=00657F39
c3_at 0x6f20, 5, mov ecx, strict dword 0x661c50 ; VA=00657F3C
c3_at 0x6f25, 5, mov edx, strict dword 0x65ae14 ; VA=00657F41
c3_at 0x6f2a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657F46
c3_at 0x6f2c, 2, mov esi, dword [eax] ; VA=00657F48
c3_at 0x6f2e, 3, call dword [byte esi + 0x30] ; VA=00657F4A
c3_at 0x6f31, 5, mov ecx, strict dword 0x661c74 ; VA=00657F4D
c3_at 0x6f36, 5, mov edx, strict dword 0x65ae78 ; VA=00657F52
c3_at 0x6f3b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657F57
c3_at 0x6f3d, 2, mov esi, dword [eax] ; VA=00657F59
c3_at 0x6f3f, 3, call dword [byte esi + 0x30] ; VA=00657F5B
c3_at 0x6f42, 5, mov ecx, strict dword 0x661c9c ; VA=00657F5E
c3_at 0x6f47, 5, mov edx, strict dword 0x65aec4 ; VA=00657F63
c3_at 0x6f4c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657F68
c3_at 0x6f4e, 2, mov esi, dword [eax] ; VA=00657F6A
c3_at 0x6f50, 3, call dword [byte esi + 0x30] ; VA=00657F6C
c3_at 0x6f53, 5, mov ecx, strict dword 0x661cc4 ; VA=00657F6F
c3_at 0x6f58, 5, mov edx, strict dword 0x65af10 ; VA=00657F74
c3_at 0x6f5d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657F79
c3_at 0x6f5f, 2, mov esi, dword [eax] ; VA=00657F7B
c3_at 0x6f61, 3, call dword [byte esi + 0x30] ; VA=00657F7D
c3_at 0x6f64, 5, mov ecx, strict dword 0x661d0c ; VA=00657F80
c3_at 0x6f69, 5, mov edx, strict dword 0x65af70 ; VA=00657F85
c3_at 0x6f6e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657F8A
c3_at 0x6f70, 2, mov esi, dword [eax] ; VA=00657F8C
c3_at 0x6f72, 3, call dword [byte esi + 0x30] ; VA=00657F8E
c3_at 0x6f75, 5, mov ecx, strict dword 0x661d40 ; VA=00657F91
c3_at 0x6f7a, 5, mov edx, strict dword 0x65afc8 ; VA=00657F96
c3_at 0x6f7f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657F9B
c3_at 0x6f81, 2, mov esi, dword [eax] ; VA=00657F9D
c3_at 0x6f83, 3, call dword [byte esi + 0x30] ; VA=00657F9F
c3_at 0x6f86, 5, mov ecx, strict dword 0x661db8 ; VA=00657FA2
c3_at 0x6f8b, 5, mov edx, strict dword 0x65b018 ; VA=00657FA7
c3_at 0x6f90, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657FAC
c3_at 0x6f92, 2, mov esi, dword [eax] ; VA=00657FAE
c3_at 0x6f94, 3, call dword [byte esi + 0x30] ; VA=00657FB0
c3_at 0x6f97, 5, mov ecx, strict dword 0x661ddc ; VA=00657FB3
c3_at 0x6f9c, 5, mov edx, strict dword 0x65b060 ; VA=00657FB8
c3_at 0x6fa1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657FBD
c3_at 0x6fa3, 2, mov esi, dword [eax] ; VA=00657FBF
c3_at 0x6fa5, 3, call dword [byte esi + 0x30] ; VA=00657FC1
c3_at 0x6fa8, 5, mov ecx, strict dword 0x661e1c ; VA=00657FC4
c3_at 0x6fad, 5, mov edx, strict dword 0x65b0e4 ; VA=00657FC9
c3_at 0x6fb2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657FCE
c3_at 0x6fb4, 2, mov esi, dword [eax] ; VA=00657FD0
c3_at 0x6fb6, 3, call dword [byte esi + 0x30] ; VA=00657FD2
c3_at 0x6fb9, 5, mov ecx, strict dword 0x661e5c ; VA=00657FD5
c3_at 0x6fbe, 5, mov edx, strict dword 0x65b168 ; VA=00657FDA
c3_at 0x6fc3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657FDF
c3_at 0x6fc5, 2, mov esi, dword [eax] ; VA=00657FE1
c3_at 0x6fc7, 3, call dword [byte esi + 0x30] ; VA=00657FE3
c3_at 0x6fca, 5, mov ecx, strict dword 0x661e8c ; VA=00657FE6
c3_at 0x6fcf, 5, mov edx, strict dword 0x65b1d8 ; VA=00657FEB
c3_at 0x6fd4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00657FF0
c3_at 0x6fd6, 2, mov esi, dword [eax] ; VA=00657FF2
c3_at 0x6fd8, 3, call dword [byte esi + 0x30] ; VA=00657FF4
c3_at 0x6fdb, 5, mov ecx, strict dword 0x661ec4 ; VA=00657FF7
c3_at 0x6fe0, 5, mov edx, strict dword 0x65b278 ; VA=00657FFC
c3_at 0x6fe5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658001
c3_at 0x6fe7, 2, mov esi, dword [eax] ; VA=00658003
c3_at 0x6fe9, 3, call dword [byte esi + 0x30] ; VA=00658005
c3_at 0x6fec, 5, mov ecx, strict dword 0x661ee4 ; VA=00658008
c3_at 0x6ff1, 5, mov edx, strict dword 0x65b2b4 ; VA=0065800D
c3_at 0x6ff6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658012
c3_at 0x6ff8, 2, mov esi, dword [eax] ; VA=00658014
c3_at 0x6ffa, 3, call dword [byte esi + 0x30] ; VA=00658016
c3_at 0x6ffd, 5, mov ecx, strict dword 0x661f08 ; VA=00658019
c3_at 0x7002, 5, mov edx, strict dword 0x65b31c ; VA=0065801E
c3_at 0x7007, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658023
c3_at 0x7009, 2, mov esi, dword [eax] ; VA=00658025
c3_at 0x700b, 3, call dword [byte esi + 0x30] ; VA=00658027
c3_at 0x700e, 5, mov ecx, strict dword 0x661f44 ; VA=0065802A
c3_at 0x7013, 5, mov edx, strict dword 0x65b368 ; VA=0065802F
c3_at 0x7018, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658034
c3_at 0x701a, 2, mov esi, dword [eax] ; VA=00658036
c3_at 0x701c, 3, call dword [byte esi + 0x30] ; VA=00658038
c3_at 0x701f, 5, mov ecx, strict dword 0x661f80 ; VA=0065803B
c3_at 0x7024, 5, mov edx, strict dword 0x65b3b4 ; VA=00658040
c3_at 0x7029, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658045
c3_at 0x702b, 2, mov esi, dword [eax] ; VA=00658047
c3_at 0x702d, 3, call dword [byte esi + 0x30] ; VA=00658049
c3_at 0x7030, 5, mov ecx, strict dword 0x661fbc ; VA=0065804C
c3_at 0x7035, 5, mov edx, strict dword 0x65b400 ; VA=00658051
c3_at 0x703a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658056
c3_at 0x703c, 2, mov esi, dword [eax] ; VA=00658058
c3_at 0x703e, 3, call dword [byte esi + 0x30] ; VA=0065805A
c3_at 0x7041, 5, mov ecx, strict dword 0x661ff8 ; VA=0065805D
c3_at 0x7046, 5, mov edx, strict dword 0x65b44c ; VA=00658062
c3_at 0x704b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658067
c3_at 0x704d, 2, mov esi, dword [eax] ; VA=00658069
c3_at 0x704f, 3, call dword [byte esi + 0x30] ; VA=0065806B
c3_at 0x7052, 5, mov ecx, strict dword 0x662018 ; VA=0065806E
c3_at 0x7057, 5, mov edx, strict dword 0x65b498 ; VA=00658073
c3_at 0x705c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658078
c3_at 0x705e, 2, mov esi, dword [eax] ; VA=0065807A
c3_at 0x7060, 3, call dword [byte esi + 0x30] ; VA=0065807C
c3_at 0x7063, 5, mov ecx, strict dword 0x662068 ; VA=0065807F
c3_at 0x7068, 5, mov edx, strict dword 0x65b4f8 ; VA=00658084
c3_at 0x706d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658089
c3_at 0x706f, 2, mov esi, dword [eax] ; VA=0065808B
c3_at 0x7071, 3, call dword [byte esi + 0x30] ; VA=0065808D
c3_at 0x7074, 5, mov ecx, strict dword 0x662090 ; VA=00658090
c3_at 0x7079, 5, mov edx, strict dword 0x65b554 ; VA=00658095
c3_at 0x707e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065809A
c3_at 0x7080, 2, mov esi, dword [eax] ; VA=0065809C
c3_at 0x7082, 3, call dword [byte esi + 0x30] ; VA=0065809E
c3_at 0x7085, 5, mov ecx, strict dword 0x6620b8 ; VA=006580A1
c3_at 0x708a, 5, mov edx, strict dword 0x65b5b8 ; VA=006580A6
c3_at 0x708f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006580AB
c3_at 0x7091, 2, mov esi, dword [eax] ; VA=006580AD
c3_at 0x7093, 3, call dword [byte esi + 0x30] ; VA=006580AF
c3_at 0x7096, 5, mov ecx, strict dword 0x662104 ; VA=006580B2
c3_at 0x709b, 5, mov edx, strict dword 0x65b620 ; VA=006580B7
c3_at 0x70a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006580BC
c3_at 0x70a2, 2, mov esi, dword [eax] ; VA=006580BE
c3_at 0x70a4, 3, call dword [byte esi + 0x30] ; VA=006580C0
c3_at 0x70a7, 5, mov ecx, strict dword 0x662138 ; VA=006580C3
c3_at 0x70ac, 5, mov edx, strict dword 0x65b67c ; VA=006580C8
c3_at 0x70b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006580CD
c3_at 0x70b3, 2, mov esi, dword [eax] ; VA=006580CF
c3_at 0x70b5, 3, call dword [byte esi + 0x30] ; VA=006580D1
c3_at 0x70b8, 5, mov ecx, strict dword 0x662160 ; VA=006580D4
c3_at 0x70bd, 5, mov edx, strict dword 0x65b6e0 ; VA=006580D9
c3_at 0x70c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006580DE
c3_at 0x70c4, 2, mov esi, dword [eax] ; VA=006580E0
c3_at 0x70c6, 3, call dword [byte esi + 0x30] ; VA=006580E2
c3_at 0x70c9, 5, mov ecx, strict dword 0x662184 ; VA=006580E5
c3_at 0x70ce, 5, mov edx, strict dword 0x65b734 ; VA=006580EA
c3_at 0x70d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006580EF
c3_at 0x70d5, 2, mov esi, dword [eax] ; VA=006580F1
c3_at 0x70d7, 3, call dword [byte esi + 0x30] ; VA=006580F3
c3_at 0x70da, 5, mov ecx, strict dword 0x6621a4 ; VA=006580F6
c3_at 0x70df, 5, mov edx, strict dword 0x65b77c ; VA=006580FB
c3_at 0x70e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658100
c3_at 0x70e6, 2, mov esi, dword [eax] ; VA=00658102
c3_at 0x70e8, 3, call dword [byte esi + 0x30] ; VA=00658104
c3_at 0x70eb, 5, mov ecx, strict dword 0x6621d0 ; VA=00658107
c3_at 0x70f0, 5, mov edx, strict dword 0x65b7f8 ; VA=0065810C
c3_at 0x70f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658111
c3_at 0x70f7, 2, mov esi, dword [eax] ; VA=00658113
c3_at 0x70f9, 3, call dword [byte esi + 0x30] ; VA=00658115
c3_at 0x70fc, 5, mov ecx, strict dword 0x6621fc ; VA=00658118
c3_at 0x7101, 5, mov edx, strict dword 0x65b858 ; VA=0065811D
c3_at 0x7106, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658122
c3_at 0x7108, 2, mov esi, dword [eax] ; VA=00658124
c3_at 0x710a, 3, call dword [byte esi + 0x30] ; VA=00658126
c3_at 0x710d, 5, mov ecx, strict dword 0x66223c ; VA=00658129
c3_at 0x7112, 5, mov edx, strict dword 0x65b8b0 ; VA=0065812E
c3_at 0x7117, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658133
c3_at 0x7119, 2, mov esi, dword [eax] ; VA=00658135
c3_at 0x711b, 3, call dword [byte esi + 0x30] ; VA=00658137
c3_at 0x711e, 5, mov ecx, strict dword 0x66226c ; VA=0065813A
c3_at 0x7123, 5, mov edx, strict dword 0x65b8fc ; VA=0065813F
c3_at 0x7128, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658144
c3_at 0x712a, 2, mov esi, dword [eax] ; VA=00658146
c3_at 0x712c, 3, call dword [byte esi + 0x30] ; VA=00658148
c3_at 0x712f, 5, mov ecx, strict dword 0x66229c ; VA=0065814B
c3_at 0x7134, 5, mov edx, strict dword 0x65b94c ; VA=00658150
c3_at 0x7139, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658155
c3_at 0x713b, 2, mov esi, dword [eax] ; VA=00658157
c3_at 0x713d, 3, call dword [byte esi + 0x30] ; VA=00658159
c3_at 0x7140, 5, mov ecx, strict dword 0x6622cc ; VA=0065815C
c3_at 0x7145, 5, mov edx, strict dword 0x65b9a8 ; VA=00658161
c3_at 0x714a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658166
c3_at 0x714c, 2, mov esi, dword [eax] ; VA=00658168
c3_at 0x714e, 3, call dword [byte esi + 0x30] ; VA=0065816A
c3_at 0x7151, 5, mov ecx, strict dword 0x662340 ; VA=0065816D
c3_at 0x7156, 5, mov edx, strict dword 0x65ba2c ; VA=00658172
c3_at 0x715b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658177
c3_at 0x715d, 2, mov esi, dword [eax] ; VA=00658179
c3_at 0x715f, 3, call dword [byte esi + 0x30] ; VA=0065817B
c3_at 0x7162, 5, mov ecx, strict dword 0x6623dc ; VA=0065817E
c3_at 0x7167, 5, mov edx, strict dword 0x65baac ; VA=00658183
c3_at 0x716c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658188
c3_at 0x716e, 2, mov esi, dword [eax] ; VA=0065818A
c3_at 0x7170, 3, call dword [byte esi + 0x30] ; VA=0065818C
c3_at 0x7173, 5, mov ecx, strict dword 0x6623fc ; VA=0065818F
c3_at 0x7178, 5, mov edx, strict dword 0x65bb00 ; VA=00658194
c3_at 0x717d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658199
c3_at 0x717f, 2, mov esi, dword [eax] ; VA=0065819B
c3_at 0x7181, 3, call dword [byte esi + 0x30] ; VA=0065819D
c3_at 0x7184, 5, mov ecx, strict dword 0x662420 ; VA=006581A0
c3_at 0x7189, 5, mov edx, strict dword 0x65bb68 ; VA=006581A5
c3_at 0x718e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006581AA
c3_at 0x7190, 2, mov esi, dword [eax] ; VA=006581AC
c3_at 0x7192, 3, call dword [byte esi + 0x30] ; VA=006581AE
c3_at 0x7195, 5, mov ecx, strict dword 0x662440 ; VA=006581B1
c3_at 0x719a, 5, mov edx, strict dword 0x65bbbc ; VA=006581B6
c3_at 0x719f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006581BB
c3_at 0x71a1, 2, mov esi, dword [eax] ; VA=006581BD
c3_at 0x71a3, 3, call dword [byte esi + 0x30] ; VA=006581BF
c3_at 0x71a6, 5, mov ecx, strict dword 0x662464 ; VA=006581C2
c3_at 0x71ab, 5, mov edx, strict dword 0x65bc28 ; VA=006581C7
c3_at 0x71b0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006581CC
c3_at 0x71b2, 2, mov esi, dword [eax] ; VA=006581CE
c3_at 0x71b4, 3, call dword [byte esi + 0x30] ; VA=006581D0
c3_at 0x71b7, 5, mov ecx, strict dword 0x662488 ; VA=006581D3
c3_at 0x71bc, 5, mov edx, strict dword 0x65bc7c ; VA=006581D8
c3_at 0x71c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006581DD
c3_at 0x71c3, 2, mov esi, dword [eax] ; VA=006581DF
c3_at 0x71c5, 3, call dword [byte esi + 0x30] ; VA=006581E1
c3_at 0x71c8, 5, mov ecx, strict dword 0x6624ac ; VA=006581E4
c3_at 0x71cd, 5, mov edx, strict dword 0x65bcdc ; VA=006581E9
c3_at 0x71d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006581EE
c3_at 0x71d4, 2, mov esi, dword [eax] ; VA=006581F0
c3_at 0x71d6, 3, call dword [byte esi + 0x30] ; VA=006581F2
c3_at 0x71d9, 5, mov ecx, strict dword 0x6624d4 ; VA=006581F5
c3_at 0x71de, 5, mov edx, strict dword 0x65bd34 ; VA=006581FA
c3_at 0x71e3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006581FF
c3_at 0x71e5, 2, mov esi, dword [eax] ; VA=00658201
c3_at 0x71e7, 3, call dword [byte esi + 0x30] ; VA=00658203
c3_at 0x71ea, 5, mov ecx, strict dword 0x6624f8 ; VA=00658206
c3_at 0x71ef, 5, mov edx, strict dword 0x65bd98 ; VA=0065820B
c3_at 0x71f4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658210
c3_at 0x71f6, 2, mov esi, dword [eax] ; VA=00658212
c3_at 0x71f8, 3, call dword [byte esi + 0x30] ; VA=00658214
c3_at 0x71fb, 5, mov ecx, strict dword 0x66251c ; VA=00658217
c3_at 0x7200, 5, mov edx, strict dword 0x65bde8 ; VA=0065821C
c3_at 0x7205, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658221
c3_at 0x7207, 2, mov esi, dword [eax] ; VA=00658223
c3_at 0x7209, 3, call dword [byte esi + 0x30] ; VA=00658225
c3_at 0x720c, 5, mov ecx, strict dword 0x662540 ; VA=00658228
c3_at 0x7211, 5, mov edx, strict dword 0x65be48 ; VA=0065822D
c3_at 0x7216, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658232
c3_at 0x7218, 2, mov esi, dword [eax] ; VA=00658234
c3_at 0x721a, 3, call dword [byte esi + 0x30] ; VA=00658236
c3_at 0x721d, 5, mov ecx, strict dword 0x662564 ; VA=00658239
c3_at 0x7222, 5, mov edx, strict dword 0x65be98 ; VA=0065823E
c3_at 0x7227, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658243
c3_at 0x7229, 2, mov esi, dword [eax] ; VA=00658245
c3_at 0x722b, 3, call dword [byte esi + 0x30] ; VA=00658247
c3_at 0x722e, 5, mov ecx, strict dword 0x662588 ; VA=0065824A
c3_at 0x7233, 5, mov edx, strict dword 0x65bef4 ; VA=0065824F
c3_at 0x7238, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658254
c3_at 0x723a, 2, mov esi, dword [eax] ; VA=00658256
c3_at 0x723c, 3, call dword [byte esi + 0x30] ; VA=00658258
c3_at 0x723f, 5, mov ecx, strict dword 0x6625ac ; VA=0065825B
c3_at 0x7244, 5, mov edx, strict dword 0x65bf40 ; VA=00658260
c3_at 0x7249, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658265
c3_at 0x724b, 2, mov esi, dword [eax] ; VA=00658267
c3_at 0x724d, 3, call dword [byte esi + 0x30] ; VA=00658269
c3_at 0x7250, 5, mov ecx, strict dword 0x6625d0 ; VA=0065826C
c3_at 0x7255, 5, mov edx, strict dword 0x65bf9c ; VA=00658271
c3_at 0x725a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658276
c3_at 0x725c, 2, mov esi, dword [eax] ; VA=00658278
c3_at 0x725e, 3, call dword [byte esi + 0x30] ; VA=0065827A
c3_at 0x7261, 5, mov ecx, strict dword 0x6625f8 ; VA=0065827D
c3_at 0x7266, 5, mov edx, strict dword 0x65bfe8 ; VA=00658282
c3_at 0x726b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658287
c3_at 0x726d, 2, mov esi, dword [eax] ; VA=00658289
c3_at 0x726f, 3, call dword [byte esi + 0x30] ; VA=0065828B
c3_at 0x7272, 5, mov ecx, strict dword 0x66261c ; VA=0065828E
c3_at 0x7277, 5, mov edx, strict dword 0x65c04c ; VA=00658293
c3_at 0x727c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658298
c3_at 0x727e, 2, mov esi, dword [eax] ; VA=0065829A
c3_at 0x7280, 3, call dword [byte esi + 0x30] ; VA=0065829C
c3_at 0x7283, 5, mov ecx, strict dword 0x662644 ; VA=0065829F
c3_at 0x7288, 5, mov edx, strict dword 0x65c09c ; VA=006582A4
c3_at 0x728d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006582A9
c3_at 0x728f, 2, mov esi, dword [eax] ; VA=006582AB
c3_at 0x7291, 3, call dword [byte esi + 0x30] ; VA=006582AD
c3_at 0x7294, 5, mov ecx, strict dword 0x6626bc ; VA=006582B0
c3_at 0x7299, 5, mov edx, strict dword 0x65c0f4 ; VA=006582B5
c3_at 0x729e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006582BA
c3_at 0x72a0, 2, mov esi, dword [eax] ; VA=006582BC
c3_at 0x72a2, 3, call dword [byte esi + 0x30] ; VA=006582BE
c3_at 0x72a5, 5, mov ecx, strict dword 0x662700 ; VA=006582C1
c3_at 0x72aa, 5, mov edx, strict dword 0x65c144 ; VA=006582C6
c3_at 0x72af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006582CB
c3_at 0x72b1, 2, mov esi, dword [eax] ; VA=006582CD
c3_at 0x72b3, 3, call dword [byte esi + 0x30] ; VA=006582CF
c3_at 0x72b6, 5, mov ecx, strict dword 0x662768 ; VA=006582D2
c3_at 0x72bb, 5, mov edx, strict dword 0x65c1dc ; VA=006582D7
c3_at 0x72c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006582DC
c3_at 0x72c2, 2, mov esi, dword [eax] ; VA=006582DE
c3_at 0x72c4, 3, call dword [byte esi + 0x30] ; VA=006582E0
c3_at 0x72c7, 5, mov ecx, strict dword 0x6627ac ; VA=006582E3
c3_at 0x72cc, 5, mov edx, strict dword 0x65c224 ; VA=006582E8
c3_at 0x72d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006582ED
c3_at 0x72d3, 2, mov esi, dword [eax] ; VA=006582EF
c3_at 0x72d5, 3, call dword [byte esi + 0x30] ; VA=006582F1
c3_at 0x72d8, 5, mov ecx, strict dword 0x66280c ; VA=006582F4
c3_at 0x72dd, 5, mov edx, strict dword 0x65c278 ; VA=006582F9
c3_at 0x72e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006582FE
c3_at 0x72e4, 2, mov esi, dword [eax] ; VA=00658300
c3_at 0x72e6, 3, call dword [byte esi + 0x30] ; VA=00658302
c3_at 0x72e9, 5, mov ecx, strict dword 0x662864 ; VA=00658305
c3_at 0x72ee, 5, mov edx, strict dword 0x65c2c0 ; VA=0065830A
c3_at 0x72f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065830F
c3_at 0x72f5, 2, mov esi, dword [eax] ; VA=00658311
c3_at 0x72f7, 3, call dword [byte esi + 0x30] ; VA=00658313
c3_at 0x72fa, 5, mov ecx, strict dword 0x662894 ; VA=00658316
c3_at 0x72ff, 5, mov edx, strict dword 0x65c30c ; VA=0065831B
c3_at 0x7304, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658320
c3_at 0x7306, 2, mov esi, dword [eax] ; VA=00658322
c3_at 0x7308, 3, call dword [byte esi + 0x30] ; VA=00658324
c3_at 0x730b, 5, mov ecx, strict dword 0x6628b4 ; VA=00658327
c3_at 0x7310, 5, mov edx, strict dword 0x65c35c ; VA=0065832C
c3_at 0x7315, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658331
c3_at 0x7317, 2, mov esi, dword [eax] ; VA=00658333
c3_at 0x7319, 3, call dword [byte esi + 0x30] ; VA=00658335
c3_at 0x731c, 5, mov ecx, strict dword 0x6628d8 ; VA=00658338
c3_at 0x7321, 5, mov edx, strict dword 0x65c3b4 ; VA=0065833D
c3_at 0x7326, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658342
c3_at 0x7328, 2, mov esi, dword [eax] ; VA=00658344
c3_at 0x732a, 3, call dword [byte esi + 0x30] ; VA=00658346
c3_at 0x732d, 5, mov ecx, strict dword 0x6628f8 ; VA=00658349
c3_at 0x7332, 5, mov edx, strict dword 0x65c408 ; VA=0065834E
c3_at 0x7337, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658353
c3_at 0x7339, 2, mov esi, dword [eax] ; VA=00658355
c3_at 0x733b, 3, call dword [byte esi + 0x30] ; VA=00658357
c3_at 0x733e, 5, mov ecx, strict dword 0x662918 ; VA=0065835A
c3_at 0x7343, 5, mov edx, strict dword 0x65c450 ; VA=0065835F
c3_at 0x7348, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658364
c3_at 0x734a, 2, mov esi, dword [eax] ; VA=00658366
c3_at 0x734c, 3, call dword [byte esi + 0x30] ; VA=00658368
c3_at 0x734f, 5, mov ecx, strict dword 0x66293c ; VA=0065836B
c3_at 0x7354, 5, mov edx, strict dword 0x65c4a4 ; VA=00658370
c3_at 0x7359, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658375
c3_at 0x735b, 2, mov esi, dword [eax] ; VA=00658377
c3_at 0x735d, 3, call dword [byte esi + 0x30] ; VA=00658379
c3_at 0x7360, 5, mov ecx, strict dword 0x662960 ; VA=0065837C
c3_at 0x7365, 5, mov edx, strict dword 0x65c4ec ; VA=00658381
c3_at 0x736a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658386
c3_at 0x736c, 2, mov esi, dword [eax] ; VA=00658388
c3_at 0x736e, 3, call dword [byte esi + 0x30] ; VA=0065838A
c3_at 0x7371, 5, mov ecx, strict dword 0x662984 ; VA=0065838D
c3_at 0x7376, 5, mov edx, strict dword 0x65c53c ; VA=00658392
c3_at 0x737b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658397
c3_at 0x737d, 2, mov esi, dword [eax] ; VA=00658399
c3_at 0x737f, 3, call dword [byte esi + 0x30] ; VA=0065839B
c3_at 0x7382, 5, mov ecx, strict dword 0x6629a8 ; VA=0065839E
c3_at 0x7387, 5, mov edx, strict dword 0x65c588 ; VA=006583A3
c3_at 0x738c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006583A8
c3_at 0x738e, 2, mov esi, dword [eax] ; VA=006583AA
c3_at 0x7390, 3, call dword [byte esi + 0x30] ; VA=006583AC
c3_at 0x7393, 5, mov ecx, strict dword 0x6629cc ; VA=006583AF
c3_at 0x7398, 5, mov edx, strict dword 0x65c5d8 ; VA=006583B4
c3_at 0x739d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006583B9
c3_at 0x739f, 2, mov esi, dword [eax] ; VA=006583BB
c3_at 0x73a1, 3, call dword [byte esi + 0x30] ; VA=006583BD
c3_at 0x73a4, 5, mov ecx, strict dword 0x6629f0 ; VA=006583C0
c3_at 0x73a9, 5, mov edx, strict dword 0x65c61c ; VA=006583C5
c3_at 0x73ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006583CA
c3_at 0x73b0, 2, mov esi, dword [eax] ; VA=006583CC
c3_at 0x73b2, 3, call dword [byte esi + 0x30] ; VA=006583CE
c3_at 0x73b5, 5, mov ecx, strict dword 0x662a14 ; VA=006583D1
c3_at 0x73ba, 5, mov edx, strict dword 0x65c664 ; VA=006583D6
c3_at 0x73bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006583DB
c3_at 0x73c1, 2, mov esi, dword [eax] ; VA=006583DD
c3_at 0x73c3, 3, call dword [byte esi + 0x30] ; VA=006583DF
c3_at 0x73c6, 5, mov ecx, strict dword 0x662a58 ; VA=006583E2
c3_at 0x73cb, 5, mov edx, strict dword 0x65c6d8 ; VA=006583E7
c3_at 0x73d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006583EC
c3_at 0x73d2, 2, mov esi, dword [eax] ; VA=006583EE
c3_at 0x73d4, 3, call dword [byte esi + 0x30] ; VA=006583F0
c3_at 0x73d7, 5, mov ecx, strict dword 0x662a8c ; VA=006583F3
c3_at 0x73dc, 5, mov edx, strict dword 0x65c750 ; VA=006583F8
c3_at 0x73e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006583FD
c3_at 0x73e3, 2, mov esi, dword [eax] ; VA=006583FF
c3_at 0x73e5, 3, call dword [byte esi + 0x30] ; VA=00658401
c3_at 0x73e8, 5, mov ecx, strict dword 0x662ab4 ; VA=00658404
c3_at 0x73ed, 5, mov edx, strict dword 0x65c79c ; VA=00658409
c3_at 0x73f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065840E
c3_at 0x73f4, 2, mov esi, dword [eax] ; VA=00658410
c3_at 0x73f6, 3, call dword [byte esi + 0x30] ; VA=00658412
c3_at 0x73f9, 5, mov ecx, strict dword 0x662adc ; VA=00658415
c3_at 0x73fe, 5, mov edx, strict dword 0x65c7f8 ; VA=0065841A
c3_at 0x7403, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065841F
c3_at 0x7405, 2, mov esi, dword [eax] ; VA=00658421
c3_at 0x7407, 3, call dword [byte esi + 0x30] ; VA=00658423
c3_at 0x740a, 5, mov ecx, strict dword 0x662b04 ; VA=00658426
c3_at 0x740f, 5, mov edx, strict dword 0x65c85c ; VA=0065842B
c3_at 0x7414, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658430
c3_at 0x7416, 2, mov esi, dword [eax] ; VA=00658432
c3_at 0x7418, 3, call dword [byte esi + 0x30] ; VA=00658434
c3_at 0x741b, 5, mov ecx, strict dword 0x662b2c ; VA=00658437
c3_at 0x7420, 5, mov edx, strict dword 0x65c8c0 ; VA=0065843C
c3_at 0x7425, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658441
c3_at 0x7427, 2, mov esi, dword [eax] ; VA=00658443
c3_at 0x7429, 3, call dword [byte esi + 0x30] ; VA=00658445
c3_at 0x742c, 5, mov ecx, strict dword 0x662b58 ; VA=00658448
c3_at 0x7431, 5, mov edx, strict dword 0x65c918 ; VA=0065844D
c3_at 0x7436, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658452
c3_at 0x7438, 2, mov esi, dword [eax] ; VA=00658454
c3_at 0x743a, 3, call dword [byte esi + 0x30] ; VA=00658456
c3_at 0x743d, 5, mov ecx, strict dword 0x662b80 ; VA=00658459
c3_at 0x7442, 5, mov edx, strict dword 0x65c974 ; VA=0065845E
c3_at 0x7447, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658463
c3_at 0x7449, 2, mov esi, dword [eax] ; VA=00658465
c3_at 0x744b, 3, call dword [byte esi + 0x30] ; VA=00658467
c3_at 0x744e, 5, mov ecx, strict dword 0x662ba8 ; VA=0065846A
c3_at 0x7453, 5, mov edx, strict dword 0x65c9d8 ; VA=0065846F
c3_at 0x7458, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658474
c3_at 0x745a, 2, mov esi, dword [eax] ; VA=00658476
c3_at 0x745c, 3, call dword [byte esi + 0x30] ; VA=00658478
c3_at 0x745f, 5, mov ecx, strict dword 0x662bd4 ; VA=0065847B
c3_at 0x7464, 5, mov edx, strict dword 0x65ca34 ; VA=00658480
c3_at 0x7469, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658485
c3_at 0x746b, 2, mov esi, dword [eax] ; VA=00658487
c3_at 0x746d, 3, call dword [byte esi + 0x30] ; VA=00658489
c3_at 0x7470, 5, mov ecx, strict dword 0x662bfc ; VA=0065848C
c3_at 0x7475, 5, mov edx, strict dword 0x65ca98 ; VA=00658491
c3_at 0x747a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658496
c3_at 0x747c, 2, mov esi, dword [eax] ; VA=00658498
c3_at 0x747e, 3, call dword [byte esi + 0x30] ; VA=0065849A
c3_at 0x7481, 5, mov ecx, strict dword 0x662c28 ; VA=0065849D
c3_at 0x7486, 5, mov edx, strict dword 0x65caf4 ; VA=006584A2
c3_at 0x748b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006584A7
c3_at 0x748d, 2, mov esi, dword [eax] ; VA=006584A9
c3_at 0x748f, 3, call dword [byte esi + 0x30] ; VA=006584AB
c3_at 0x7492, 5, mov ecx, strict dword 0x662c50 ; VA=006584AE
c3_at 0x7497, 5, mov edx, strict dword 0x65cb58 ; VA=006584B3
c3_at 0x749c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006584B8
c3_at 0x749e, 2, mov esi, dword [eax] ; VA=006584BA
c3_at 0x74a0, 3, call dword [byte esi + 0x30] ; VA=006584BC
c3_at 0x74a3, 5, mov ecx, strict dword 0x662c7c ; VA=006584BF
c3_at 0x74a8, 5, mov edx, strict dword 0x65cbb0 ; VA=006584C4
c3_at 0x74ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006584C9
c3_at 0x74af, 2, mov esi, dword [eax] ; VA=006584CB
c3_at 0x74b1, 3, call dword [byte esi + 0x30] ; VA=006584CD
c3_at 0x74b4, 5, mov ecx, strict dword 0x662ca4 ; VA=006584D0
c3_at 0x74b9, 5, mov edx, strict dword 0x65cc14 ; VA=006584D5
c3_at 0x74be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006584DA
c3_at 0x74c0, 2, mov esi, dword [eax] ; VA=006584DC
c3_at 0x74c2, 3, call dword [byte esi + 0x30] ; VA=006584DE
c3_at 0x74c5, 5, mov ecx, strict dword 0x662d24 ; VA=006584E1
c3_at 0x74ca, 5, mov edx, strict dword 0x65cc74 ; VA=006584E6
c3_at 0x74cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006584EB
c3_at 0x74d1, 2, mov esi, dword [eax] ; VA=006584ED
c3_at 0x74d3, 3, call dword [byte esi + 0x30] ; VA=006584EF
c3_at 0x74d6, 5, mov ecx, strict dword 0x662da4 ; VA=006584F2
c3_at 0x74db, 5, mov edx, strict dword 0x65ccd8 ; VA=006584F7
c3_at 0x74e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006584FC
c3_at 0x74e2, 2, mov esi, dword [eax] ; VA=006584FE
c3_at 0x74e4, 3, call dword [byte esi + 0x30] ; VA=00658500
c3_at 0x74e7, 5, mov ecx, strict dword 0x662e00 ; VA=00658503
c3_at 0x74ec, 5, mov edx, strict dword 0x65cd68 ; VA=00658508
c3_at 0x74f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065850D
c3_at 0x74f3, 2, mov esi, dword [eax] ; VA=0065850F
c3_at 0x74f5, 3, call dword [byte esi + 0x30] ; VA=00658511
c3_at 0x74f8, 5, mov ecx, strict dword 0x662e24 ; VA=00658514
c3_at 0x74fd, 5, mov edx, strict dword 0x65cdb0 ; VA=00658519
c3_at 0x7502, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065851E
c3_at 0x7504, 2, mov esi, dword [eax] ; VA=00658520
c3_at 0x7506, 3, call dword [byte esi + 0x30] ; VA=00658522
c3_at 0x7509, 5, mov ecx, strict dword 0x662e48 ; VA=00658525
c3_at 0x750e, 5, mov edx, strict dword 0x65ce00 ; VA=0065852A
c3_at 0x7513, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065852F
c3_at 0x7515, 2, mov esi, dword [eax] ; VA=00658531
c3_at 0x7517, 3, call dword [byte esi + 0x30] ; VA=00658533
c3_at 0x751a, 5, mov ecx, strict dword 0x662e98 ; VA=00658536
c3_at 0x751f, 5, mov edx, strict dword 0x65ce60 ; VA=0065853B
c3_at 0x7524, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658540
c3_at 0x7526, 2, mov esi, dword [eax] ; VA=00658542
c3_at 0x7528, 3, call dword [byte esi + 0x30] ; VA=00658544
c3_at 0x752b, 5, mov ecx, strict dword 0x662f74 ; VA=00658547
c3_at 0x7530, 5, mov edx, strict dword 0x65cec8 ; VA=0065854C
c3_at 0x7535, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658551
c3_at 0x7537, 2, mov esi, dword [eax] ; VA=00658553
c3_at 0x7539, 3, call dword [byte esi + 0x30] ; VA=00658555
c3_at 0x753c, 5, mov ecx, strict dword 0x66305c ; VA=00658558
c3_at 0x7541, 5, mov edx, strict dword 0x65cf4c ; VA=0065855D
c3_at 0x7546, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658562
c3_at 0x7548, 2, mov esi, dword [eax] ; VA=00658564
c3_at 0x754a, 3, call dword [byte esi + 0x30] ; VA=00658566
c3_at 0x754d, 5, mov ecx, strict dword 0x663368 ; VA=00658569
c3_at 0x7552, 5, mov edx, strict dword 0x65cfd8 ; VA=0065856E
c3_at 0x7557, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658573
c3_at 0x7559, 2, mov esi, dword [eax] ; VA=00658575
c3_at 0x755b, 3, call dword [byte esi + 0x30] ; VA=00658577
c3_at 0x755e, 5, mov ecx, strict dword 0x6633b0 ; VA=0065857A
c3_at 0x7563, 5, mov edx, strict dword 0x65d028 ; VA=0065857F
c3_at 0x7568, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658584
c3_at 0x756a, 2, mov esi, dword [eax] ; VA=00658586
c3_at 0x756c, 3, call dword [byte esi + 0x30] ; VA=00658588
c3_at 0x756f, 5, mov ecx, strict dword 0x663430 ; VA=0065858B
c3_at 0x7574, 5, mov edx, strict dword 0x65d090 ; VA=00658590
c3_at 0x7579, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658595
c3_at 0x757b, 2, mov esi, dword [eax] ; VA=00658597
c3_at 0x757d, 3, call dword [byte esi + 0x30] ; VA=00658599
c3_at 0x7580, 5, mov ecx, strict dword 0x663480 ; VA=0065859C
c3_at 0x7585, 5, mov edx, strict dword 0x65d0fc ; VA=006585A1
c3_at 0x758a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006585A6
c3_at 0x758c, 2, mov esi, dword [eax] ; VA=006585A8
c3_at 0x758e, 3, call dword [byte esi + 0x30] ; VA=006585AA
c3_at 0x7591, 5, mov ecx, strict dword 0x6634d0 ; VA=006585AD
c3_at 0x7596, 5, mov edx, strict dword 0x65d168 ; VA=006585B2
c3_at 0x759b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006585B7
c3_at 0x759d, 2, mov esi, dword [eax] ; VA=006585B9
c3_at 0x759f, 3, call dword [byte esi + 0x30] ; VA=006585BB
c3_at 0x75a2, 5, mov ecx, strict dword 0x663520 ; VA=006585BE
c3_at 0x75a7, 5, mov edx, strict dword 0x65d1d8 ; VA=006585C3
c3_at 0x75ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006585C8
c3_at 0x75ae, 2, mov esi, dword [eax] ; VA=006585CA
c3_at 0x75b0, 3, call dword [byte esi + 0x30] ; VA=006585CC
c3_at 0x75b3, 5, mov ecx, strict dword 0x663570 ; VA=006585CF
c3_at 0x75b8, 5, mov edx, strict dword 0x65d248 ; VA=006585D4
c3_at 0x75bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006585D9
c3_at 0x75bf, 2, mov esi, dword [eax] ; VA=006585DB
c3_at 0x75c1, 3, call dword [byte esi + 0x30] ; VA=006585DD
c3_at 0x75c4, 5, mov ecx, strict dword 0x6635c0 ; VA=006585E0
c3_at 0x75c9, 5, mov edx, strict dword 0x65d2b4 ; VA=006585E5
c3_at 0x75ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006585EA
c3_at 0x75d0, 2, mov esi, dword [eax] ; VA=006585EC
c3_at 0x75d2, 3, call dword [byte esi + 0x30] ; VA=006585EE
c3_at 0x75d5, 5, mov ecx, strict dword 0x663610 ; VA=006585F1
c3_at 0x75da, 5, mov edx, strict dword 0x65d320 ; VA=006585F6
c3_at 0x75df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006585FB
c3_at 0x75e1, 2, mov esi, dword [eax] ; VA=006585FD
c3_at 0x75e3, 3, call dword [byte esi + 0x30] ; VA=006585FF
c3_at 0x75e6, 5, mov ecx, strict dword 0x663660 ; VA=00658602
c3_at 0x75eb, 5, mov edx, strict dword 0x65d390 ; VA=00658607
c3_at 0x75f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065860C
c3_at 0x75f2, 2, mov esi, dword [eax] ; VA=0065860E
c3_at 0x75f4, 3, call dword [byte esi + 0x30] ; VA=00658610
c3_at 0x75f7, 5, mov ecx, strict dword 0x6636b0 ; VA=00658613
c3_at 0x75fc, 5, mov edx, strict dword 0x65d400 ; VA=00658618
c3_at 0x7601, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065861D
c3_at 0x7603, 2, mov esi, dword [eax] ; VA=0065861F
c3_at 0x7605, 3, call dword [byte esi + 0x30] ; VA=00658621
c3_at 0x7608, 5, mov ecx, strict dword 0x663724 ; VA=00658624
c3_at 0x760d, 5, mov edx, strict dword 0x65d478 ; VA=00658629
c3_at 0x7612, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065862E
c3_at 0x7614, 2, mov esi, dword [eax] ; VA=00658630
c3_at 0x7616, 3, call dword [byte esi + 0x30] ; VA=00658632
c3_at 0x7619, 5, mov ecx, strict dword 0x663758 ; VA=00658635
c3_at 0x761e, 5, mov edx, strict dword 0x65d4bc ; VA=0065863A
c3_at 0x7623, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065863F
c3_at 0x7625, 2, mov esi, dword [eax] ; VA=00658641
c3_at 0x7627, 3, call dword [byte esi + 0x30] ; VA=00658643
c3_at 0x762a, 5, mov ecx, strict dword 0x663790 ; VA=00658646
c3_at 0x762f, 5, mov edx, strict dword 0x65d504 ; VA=0065864B
c3_at 0x7634, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658650
c3_at 0x7636, 2, mov esi, dword [eax] ; VA=00658652
c3_at 0x7638, 3, call dword [byte esi + 0x30] ; VA=00658654
c3_at 0x763b, 5, mov ecx, strict dword 0x6637bc ; VA=00658657
c3_at 0x7640, 5, mov edx, strict dword 0x65d558 ; VA=0065865C
c3_at 0x7645, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658661
c3_at 0x7647, 2, mov esi, dword [eax] ; VA=00658663
c3_at 0x7649, 3, call dword [byte esi + 0x30] ; VA=00658665
c3_at 0x764c, 5, mov ecx, strict dword 0x6637e4 ; VA=00658668
c3_at 0x7651, 5, mov edx, strict dword 0x65d5b4 ; VA=0065866D
c3_at 0x7656, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658672
c3_at 0x7658, 2, mov esi, dword [eax] ; VA=00658674
c3_at 0x765a, 3, call dword [byte esi + 0x30] ; VA=00658676
c3_at 0x765d, 5, mov ecx, strict dword 0x663814 ; VA=00658679
c3_at 0x7662, 5, mov edx, strict dword 0x65d618 ; VA=0065867E
c3_at 0x7667, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658683
c3_at 0x7669, 2, mov esi, dword [eax] ; VA=00658685
c3_at 0x766b, 3, call dword [byte esi + 0x30] ; VA=00658687
c3_at 0x766e, 5, mov ecx, strict dword 0x66383c ; VA=0065868A
c3_at 0x7673, 5, mov edx, strict dword 0x65d668 ; VA=0065868F
c3_at 0x7678, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658694
c3_at 0x767a, 2, mov esi, dword [eax] ; VA=00658696
c3_at 0x767c, 3, call dword [byte esi + 0x30] ; VA=00658698
c3_at 0x767f, 5, mov ecx, strict dword 0x663860 ; VA=0065869B
c3_at 0x7684, 5, mov edx, strict dword 0x65d6ac ; VA=006586A0
c3_at 0x7689, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006586A5
c3_at 0x768b, 2, mov esi, dword [eax] ; VA=006586A7
c3_at 0x768d, 3, call dword [byte esi + 0x30] ; VA=006586A9
c3_at 0x7690, 5, mov ecx, strict dword 0x663934 ; VA=006586AC
c3_at 0x7695, 5, mov edx, strict dword 0x65d730 ; VA=006586B1
c3_at 0x769a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006586B6
c3_at 0x769c, 2, mov esi, dword [eax] ; VA=006586B8
c3_at 0x769e, 3, call dword [byte esi + 0x30] ; VA=006586BA
c3_at 0x76a1, 5, mov ecx, strict dword 0x663a14 ; VA=006586BD
c3_at 0x76a6, 5, mov edx, strict dword 0x65d7b4 ; VA=006586C2
c3_at 0x76ab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006586C7
c3_at 0x76ad, 2, mov esi, dword [eax] ; VA=006586C9
c3_at 0x76af, 3, call dword [byte esi + 0x30] ; VA=006586CB
c3_at 0x76b2, 5, mov ecx, strict dword 0x663a64 ; VA=006586CE
c3_at 0x76b7, 5, mov edx, strict dword 0x65d81c ; VA=006586D3
c3_at 0x76bc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006586D8
c3_at 0x76be, 2, mov esi, dword [eax] ; VA=006586DA
c3_at 0x76c0, 3, call dword [byte esi + 0x30] ; VA=006586DC
c3_at 0x76c3, 5, mov ecx, strict dword 0x663a94 ; VA=006586DF
c3_at 0x76c8, 5, mov edx, strict dword 0x65d874 ; VA=006586E4
c3_at 0x76cd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006586E9
c3_at 0x76cf, 2, mov esi, dword [eax] ; VA=006586EB
c3_at 0x76d1, 3, call dword [byte esi + 0x30] ; VA=006586ED
c3_at 0x76d4, 5, mov ecx, strict dword 0x663ac4 ; VA=006586F0
c3_at 0x76d9, 5, mov edx, strict dword 0x65d8d0 ; VA=006586F5
c3_at 0x76de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006586FA
c3_at 0x76e0, 2, mov esi, dword [eax] ; VA=006586FC
c3_at 0x76e2, 3, call dword [byte esi + 0x30] ; VA=006586FE
c3_at 0x76e5, 5, mov ecx, strict dword 0x663b0c ; VA=00658701
c3_at 0x76ea, 5, mov edx, strict dword 0x65d928 ; VA=00658706
c3_at 0x76ef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065870B
c3_at 0x76f1, 2, mov esi, dword [eax] ; VA=0065870D
c3_at 0x76f3, 3, call dword [byte esi + 0x30] ; VA=0065870F
c3_at 0x76f6, 5, mov ecx, strict dword 0x663b94 ; VA=00658712
c3_at 0x76fb, 5, mov edx, strict dword 0x65d9c8 ; VA=00658717
c3_at 0x7700, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065871C
c3_at 0x7702, 2, mov esi, dword [eax] ; VA=0065871E
c3_at 0x7704, 3, call dword [byte esi + 0x30] ; VA=00658720
c3_at 0x7707, 5, mov ecx, strict dword 0x663c10 ; VA=00658723
c3_at 0x770c, 5, mov edx, strict dword 0x65da60 ; VA=00658728
c3_at 0x7711, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065872D
c3_at 0x7713, 2, mov esi, dword [eax] ; VA=0065872F
c3_at 0x7715, 3, call dword [byte esi + 0x30] ; VA=00658731
c3_at 0x7718, 5, mov ecx, strict dword 0x663c30 ; VA=00658734
c3_at 0x771d, 5, mov edx, strict dword 0x65dab8 ; VA=00658739
c3_at 0x7722, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065873E
c3_at 0x7724, 2, mov esi, dword [eax] ; VA=00658740
c3_at 0x7726, 3, call dword [byte esi + 0x30] ; VA=00658742
c3_at 0x7729, 5, mov ecx, strict dword 0x663c54 ; VA=00658745
c3_at 0x772e, 5, mov edx, strict dword 0x65db08 ; VA=0065874A
c3_at 0x7733, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065874F
c3_at 0x7735, 2, mov esi, dword [eax] ; VA=00658751
c3_at 0x7737, 3, call dword [byte esi + 0x30] ; VA=00658753
c3_at 0x773a, 5, mov ecx, strict dword 0x663c84 ; VA=00658756
c3_at 0x773f, 5, mov edx, strict dword 0x65db6c ; VA=0065875B
c3_at 0x7744, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658760
c3_at 0x7746, 2, mov esi, dword [eax] ; VA=00658762
c3_at 0x7748, 3, call dword [byte esi + 0x30] ; VA=00658764
c3_at 0x774b, 5, mov ecx, strict dword 0x663cb4 ; VA=00658767
c3_at 0x7750, 5, mov edx, strict dword 0x65dbcc ; VA=0065876C
c3_at 0x7755, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658771
c3_at 0x7757, 2, mov esi, dword [eax] ; VA=00658773
c3_at 0x7759, 3, call dword [byte esi + 0x30] ; VA=00658775
c3_at 0x775c, 5, mov ecx, strict dword 0x663ce4 ; VA=00658778
c3_at 0x7761, 5, mov edx, strict dword 0x65dc30 ; VA=0065877D
c3_at 0x7766, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658782
c3_at 0x7768, 2, mov esi, dword [eax] ; VA=00658784
c3_at 0x776a, 3, call dword [byte esi + 0x30] ; VA=00658786
c3_at 0x776d, 5, mov ecx, strict dword 0x663d14 ; VA=00658789
c3_at 0x7772, 5, mov edx, strict dword 0x65dc94 ; VA=0065878E
c3_at 0x7777, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658793
c3_at 0x7779, 2, mov esi, dword [eax] ; VA=00658795
c3_at 0x777b, 3, call dword [byte esi + 0x30] ; VA=00658797
c3_at 0x777e, 5, mov ecx, strict dword 0x663d34 ; VA=0065879A
c3_at 0x7783, 5, mov edx, strict dword 0x65dcec ; VA=0065879F
c3_at 0x7788, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006587A4
c3_at 0x778a, 2, mov esi, dword [eax] ; VA=006587A6
c3_at 0x778c, 3, call dword [byte esi + 0x30] ; VA=006587A8
c3_at 0x778f, 5, mov ecx, strict dword 0x663d58 ; VA=006587AB
c3_at 0x7794, 5, mov edx, strict dword 0x65dd40 ; VA=006587B0
c3_at 0x7799, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006587B5
c3_at 0x779b, 2, mov esi, dword [eax] ; VA=006587B7
c3_at 0x779d, 3, call dword [byte esi + 0x30] ; VA=006587B9
c3_at 0x77a0, 5, mov ecx, strict dword 0x663d88 ; VA=006587BC
c3_at 0x77a5, 5, mov edx, strict dword 0x65dda4 ; VA=006587C1
c3_at 0x77aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006587C6
c3_at 0x77ac, 2, mov esi, dword [eax] ; VA=006587C8
c3_at 0x77ae, 3, call dword [byte esi + 0x30] ; VA=006587CA
c3_at 0x77b1, 5, mov ecx, strict dword 0x663db8 ; VA=006587CD
c3_at 0x77b6, 5, mov edx, strict dword 0x65de04 ; VA=006587D2
c3_at 0x77bb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006587D7
c3_at 0x77bd, 2, mov esi, dword [eax] ; VA=006587D9
c3_at 0x77bf, 3, call dword [byte esi + 0x30] ; VA=006587DB
c3_at 0x77c2, 5, mov ecx, strict dword 0x663de8 ; VA=006587DE
c3_at 0x77c7, 5, mov edx, strict dword 0x65de68 ; VA=006587E3
c3_at 0x77cc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006587E8
c3_at 0x77ce, 2, mov esi, dword [eax] ; VA=006587EA
c3_at 0x77d0, 3, call dword [byte esi + 0x30] ; VA=006587EC
c3_at 0x77d3, 5, mov ecx, strict dword 0x663e18 ; VA=006587EF
c3_at 0x77d8, 5, mov edx, strict dword 0x65decc ; VA=006587F4
c3_at 0x77dd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006587F9
c3_at 0x77df, 2, mov esi, dword [eax] ; VA=006587FB
c3_at 0x77e1, 3, call dword [byte esi + 0x30] ; VA=006587FD
c3_at 0x77e4, 5, mov ecx, strict dword 0x663e38 ; VA=00658800
c3_at 0x77e9, 5, mov edx, strict dword 0x65df1c ; VA=00658805
c3_at 0x77ee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065880A
c3_at 0x77f0, 2, mov esi, dword [eax] ; VA=0065880C
c3_at 0x77f2, 3, call dword [byte esi + 0x30] ; VA=0065880E
c3_at 0x77f5, 5, mov ecx, strict dword 0x663e5c ; VA=00658811
c3_at 0x77fa, 5, mov edx, strict dword 0x65df64 ; VA=00658816
c3_at 0x77ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065881B
c3_at 0x7801, 2, mov esi, dword [eax] ; VA=0065881D
c3_at 0x7803, 3, call dword [byte esi + 0x30] ; VA=0065881F
c3_at 0x7806, 5, mov ecx, strict dword 0x663e98 ; VA=00658822
c3_at 0x780b, 5, mov edx, strict dword 0x65dfc4 ; VA=00658827
c3_at 0x7810, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065882C
c3_at 0x7812, 2, mov esi, dword [eax] ; VA=0065882E
c3_at 0x7814, 3, call dword [byte esi + 0x30] ; VA=00658830
c3_at 0x7817, 5, mov ecx, strict dword 0x663ee0 ; VA=00658833
c3_at 0x781c, 5, mov edx, strict dword 0x65e02c ; VA=00658838
c3_at 0x7821, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065883D
c3_at 0x7823, 2, mov esi, dword [eax] ; VA=0065883F
c3_at 0x7825, 3, call dword [byte esi + 0x30] ; VA=00658841
c3_at 0x7828, 5, mov ecx, strict dword 0x663f28 ; VA=00658844
c3_at 0x782d, 5, mov edx, strict dword 0x65e098 ; VA=00658849
c3_at 0x7832, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065884E
c3_at 0x7834, 2, mov esi, dword [eax] ; VA=00658850
c3_at 0x7836, 3, call dword [byte esi + 0x30] ; VA=00658852
c3_at 0x7839, 5, mov ecx, strict dword 0x663f70 ; VA=00658855
c3_at 0x783e, 5, mov edx, strict dword 0x65e108 ; VA=0065885A
c3_at 0x7843, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065885F
c3_at 0x7845, 2, mov esi, dword [eax] ; VA=00658861
c3_at 0x7847, 3, call dword [byte esi + 0x30] ; VA=00658863
c3_at 0x784a, 5, mov ecx, strict dword 0x6640f4 ; VA=00658866
c3_at 0x784f, 5, mov edx, strict dword 0x65e188 ; VA=0065886B
c3_at 0x7854, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658870
c3_at 0x7856, 2, mov esi, dword [eax] ; VA=00658872
c3_at 0x7858, 3, call dword [byte esi + 0x30] ; VA=00658874
c3_at 0x785b, 5, mov ecx, strict dword 0x663fbc ; VA=00658877
c3_at 0x7860, 5, mov edx, strict dword 0x65e1e0 ; VA=0065887C
c3_at 0x7865, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658881
c3_at 0x7867, 2, mov esi, dword [eax] ; VA=00658883
c3_at 0x7869, 3, call dword [byte esi + 0x30] ; VA=00658885
c3_at 0x786c, 5, mov ecx, strict dword 0x664004 ; VA=00658888
c3_at 0x7871, 5, mov edx, strict dword 0x65e248 ; VA=0065888D
c3_at 0x7876, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658892
c3_at 0x7878, 2, mov esi, dword [eax] ; VA=00658894
c3_at 0x787a, 3, call dword [byte esi + 0x30] ; VA=00658896
c3_at 0x787d, 5, mov ecx, strict dword 0x66404c ; VA=00658899
c3_at 0x7882, 5, mov edx, strict dword 0x65e2b4 ; VA=0065889E
c3_at 0x7887, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006588A3
c3_at 0x7889, 2, mov esi, dword [eax] ; VA=006588A5
c3_at 0x788b, 3, call dword [byte esi + 0x30] ; VA=006588A7
c3_at 0x788e, 5, mov ecx, strict dword 0x664098 ; VA=006588AA
c3_at 0x7893, 5, mov edx, strict dword 0x65e330 ; VA=006588AF
c3_at 0x7898, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006588B4
c3_at 0x789a, 2, mov esi, dword [eax] ; VA=006588B6
c3_at 0x789c, 3, call dword [byte esi + 0x30] ; VA=006588B8
c3_at 0x789f, 5, mov ecx, strict dword 0x664118 ; VA=006588BB
c3_at 0x78a4, 5, mov edx, strict dword 0x65e3a0 ; VA=006588C0
c3_at 0x78a9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006588C5
c3_at 0x78ab, 2, mov esi, dword [eax] ; VA=006588C7
c3_at 0x78ad, 3, call dword [byte esi + 0x30] ; VA=006588C9
c3_at 0x78b0, 5, mov ecx, strict dword 0x664148 ; VA=006588CC
c3_at 0x78b5, 5, mov edx, strict dword 0x65e3f0 ; VA=006588D1
c3_at 0x78ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006588D6
c3_at 0x78bc, 2, mov esi, dword [eax] ; VA=006588D8
c3_at 0x78be, 3, call dword [byte esi + 0x30] ; VA=006588DA
c3_at 0x78c1, 5, mov ecx, strict dword 0x664174 ; VA=006588DD
c3_at 0x78c6, 5, mov edx, strict dword 0x65e448 ; VA=006588E2
c3_at 0x78cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006588E7
c3_at 0x78cd, 2, mov esi, dword [eax] ; VA=006588E9
c3_at 0x78cf, 3, call dword [byte esi + 0x30] ; VA=006588EB
c3_at 0x78d2, 5, mov ecx, strict dword 0x664198 ; VA=006588EE
c3_at 0x78d7, 5, mov edx, strict dword 0x65e4a0 ; VA=006588F3
c3_at 0x78dc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006588F8
c3_at 0x78de, 2, mov esi, dword [eax] ; VA=006588FA
c3_at 0x78e0, 3, call dword [byte esi + 0x30] ; VA=006588FC
c3_at 0x78e3, 5, mov ecx, strict dword 0x6641c8 ; VA=006588FF
c3_at 0x78e8, 5, mov edx, strict dword 0x65e4f4 ; VA=00658904
c3_at 0x78ed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658909
c3_at 0x78ef, 2, mov esi, dword [eax] ; VA=0065890B
c3_at 0x78f1, 3, call dword [byte esi + 0x30] ; VA=0065890D
c3_at 0x78f4, 5, mov ecx, strict dword 0x6641f4 ; VA=00658910
c3_at 0x78f9, 5, mov edx, strict dword 0x65e550 ; VA=00658915
c3_at 0x78fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065891A
c3_at 0x7900, 2, mov esi, dword [eax] ; VA=0065891C
c3_at 0x7902, 3, call dword [byte esi + 0x30] ; VA=0065891E
c3_at 0x7905, 5, mov ecx, strict dword 0x664218 ; VA=00658921
c3_at 0x790a, 5, mov edx, strict dword 0x65e59c ; VA=00658926
c3_at 0x790f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065892B
c3_at 0x7911, 2, mov esi, dword [eax] ; VA=0065892D
c3_at 0x7913, 3, call dword [byte esi + 0x30] ; VA=0065892F
c3_at 0x7916, 5, mov ecx, strict dword 0x664264 ; VA=00658932
c3_at 0x791b, 5, mov edx, strict dword 0x65e5fc ; VA=00658937
c3_at 0x7920, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065893C
c3_at 0x7922, 2, mov esi, dword [eax] ; VA=0065893E
c3_at 0x7924, 3, call dword [byte esi + 0x30] ; VA=00658940
c3_at 0x7927, 5, mov ecx, strict dword 0x6642b0 ; VA=00658943
c3_at 0x792c, 5, mov edx, strict dword 0x65e65c ; VA=00658948
c3_at 0x7931, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065894D
c3_at 0x7933, 2, mov esi, dword [eax] ; VA=0065894F
c3_at 0x7935, 3, call dword [byte esi + 0x30] ; VA=00658951
c3_at 0x7938, 5, mov ecx, strict dword 0x6642fc ; VA=00658954
c3_at 0x793d, 5, mov edx, strict dword 0x65e6bc ; VA=00658959
c3_at 0x7942, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065895E
c3_at 0x7944, 2, mov esi, dword [eax] ; VA=00658960
c3_at 0x7946, 3, call dword [byte esi + 0x30] ; VA=00658962
c3_at 0x7949, 5, mov ecx, strict dword 0x664348 ; VA=00658965
c3_at 0x794e, 5, mov edx, strict dword 0x65e71c ; VA=0065896A
c3_at 0x7953, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0065896F
c3_at 0x7955, 2, mov esi, dword [eax] ; VA=00658971
c3_at 0x7957, 3, call dword [byte esi + 0x30] ; VA=00658973
c3_at 0x795a, 5, mov ecx, strict dword 0x664384 ; VA=00658976
c3_at 0x795f, 5, mov edx, strict dword 0x65e780 ; VA=0065897B
c3_at 0x7964, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658980
c3_at 0x7966, 2, mov esi, dword [eax] ; VA=00658982
c3_at 0x7968, 3, call dword [byte esi + 0x30] ; VA=00658984
c3_at 0x796b, 5, mov ecx, strict dword 0x6643ac ; VA=00658987
c3_at 0x7970, 5, mov edx, strict dword 0x65e7f0 ; VA=0065898C
c3_at 0x7975, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658991
c3_at 0x7977, 2, mov esi, dword [eax] ; VA=00658993
c3_at 0x7979, 3, call dword [byte esi + 0x30] ; VA=00658995
c3_at 0x797c, 5, mov ecx, strict dword 0x6643d4 ; VA=00658998
c3_at 0x7981, 5, mov edx, strict dword 0x65e85c ; VA=0065899D
c3_at 0x7986, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006589A2
c3_at 0x7988, 2, mov esi, dword [eax] ; VA=006589A4
c3_at 0x798a, 3, call dword [byte esi + 0x30] ; VA=006589A6
c3_at 0x798d, 5, mov ecx, strict dword 0x6643fc ; VA=006589A9
c3_at 0x7992, 5, mov edx, strict dword 0x65e8d0 ; VA=006589AE
c3_at 0x7997, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006589B3
c3_at 0x7999, 2, mov esi, dword [eax] ; VA=006589B5
c3_at 0x799b, 3, call dword [byte esi + 0x30] ; VA=006589B7
c3_at 0x799e, 5, mov ecx, strict dword 0x664424 ; VA=006589BA
c3_at 0x79a3, 5, mov edx, strict dword 0x65e944 ; VA=006589BF
c3_at 0x79a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006589C4
c3_at 0x79aa, 2, mov esi, dword [eax] ; VA=006589C6
c3_at 0x79ac, 3, call dword [byte esi + 0x30] ; VA=006589C8
c3_at 0x79af, 5, mov ecx, strict dword 0x66444c ; VA=006589CB
c3_at 0x79b4, 5, mov edx, strict dword 0x65e9a8 ; VA=006589D0
c3_at 0x79b9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006589D5
c3_at 0x79bb, 2, mov esi, dword [eax] ; VA=006589D7
c3_at 0x79bd, 3, call dword [byte esi + 0x30] ; VA=006589D9
c3_at 0x79c0, 5, mov ecx, strict dword 0x664474 ; VA=006589DC
c3_at 0x79c5, 5, mov edx, strict dword 0x65ea0c ; VA=006589E1
c3_at 0x79ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006589E6
c3_at 0x79cc, 2, mov esi, dword [eax] ; VA=006589E8
c3_at 0x79ce, 3, call dword [byte esi + 0x30] ; VA=006589EA
c3_at 0x79d1, 5, mov ecx, strict dword 0x664498 ; VA=006589ED
c3_at 0x79d6, 5, mov edx, strict dword 0x65ea6c ; VA=006589F2
c3_at 0x79db, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006589F7
c3_at 0x79dd, 2, mov esi, dword [eax] ; VA=006589F9
c3_at 0x79df, 3, call dword [byte esi + 0x30] ; VA=006589FB
c3_at 0x79e2, 5, mov ecx, strict dword 0x6644bc ; VA=006589FE
c3_at 0x79e7, 5, mov edx, strict dword 0x65eac8 ; VA=00658A03
c3_at 0x79ec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658A08
c3_at 0x79ee, 2, mov esi, dword [eax] ; VA=00658A0A
c3_at 0x79f0, 3, call dword [byte esi + 0x30] ; VA=00658A0C
c3_at 0x79f3, 5, mov ecx, strict dword 0x6644e4 ; VA=00658A0F
c3_at 0x79f8, 5, mov edx, strict dword 0x65eb38 ; VA=00658A14
c3_at 0x79fd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658A19
c3_at 0x79ff, 2, mov esi, dword [eax] ; VA=00658A1B
c3_at 0x7a01, 3, call dword [byte esi + 0x30] ; VA=00658A1D
c3_at 0x7a04, 5, mov ecx, strict dword 0x66450c ; VA=00658A20
c3_at 0x7a09, 5, mov edx, strict dword 0x65eba4 ; VA=00658A25
c3_at 0x7a0e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658A2A
c3_at 0x7a10, 2, mov esi, dword [eax] ; VA=00658A2C
c3_at 0x7a12, 3, call dword [byte esi + 0x30] ; VA=00658A2E
c3_at 0x7a15, 5, mov ecx, strict dword 0x664534 ; VA=00658A31
c3_at 0x7a1a, 5, mov edx, strict dword 0x65ec08 ; VA=00658A36
c3_at 0x7a1f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658A3B
c3_at 0x7a21, 2, mov esi, dword [eax] ; VA=00658A3D
c3_at 0x7a23, 3, call dword [byte esi + 0x30] ; VA=00658A3F
c3_at 0x7a26, 5, mov ecx, strict dword 0x664580 ; VA=00658A42
c3_at 0x7a2b, 5, mov edx, strict dword 0x65ec54 ; VA=00658A47
c3_at 0x7a30, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658A4C
c3_at 0x7a32, 2, mov esi, dword [eax] ; VA=00658A4E
c3_at 0x7a34, 3, call dword [byte esi + 0x30] ; VA=00658A50
c3_at 0x7a37, 5, mov ecx, strict dword 0x6645cc ; VA=00658A53
c3_at 0x7a3c, 5, mov edx, strict dword 0x65eca0 ; VA=00658A58
c3_at 0x7a41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658A5D
c3_at 0x7a43, 2, mov esi, dword [eax] ; VA=00658A5F
c3_at 0x7a45, 3, call dword [byte esi + 0x30] ; VA=00658A61
c3_at 0x7a48, 5, mov ecx, strict dword 0x664618 ; VA=00658A64
c3_at 0x7a4d, 5, mov edx, strict dword 0x65ecf0 ; VA=00658A69
c3_at 0x7a52, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658A6E
c3_at 0x7a54, 2, mov esi, dword [eax] ; VA=00658A70
c3_at 0x7a56, 3, call dword [byte esi + 0x30] ; VA=00658A72
c3_at 0x7a59, 5, mov ecx, strict dword 0x664664 ; VA=00658A75
c3_at 0x7a5e, 5, mov edx, strict dword 0x65ed40 ; VA=00658A7A
c3_at 0x7a63, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658A7F
c3_at 0x7a65, 2, mov esi, dword [eax] ; VA=00658A81
c3_at 0x7a67, 3, call dword [byte esi + 0x30] ; VA=00658A83
c3_at 0x7a6a, 5, mov ecx, strict dword 0x6646a8 ; VA=00658A86
c3_at 0x7a6f, 5, mov edx, strict dword 0x65eda0 ; VA=00658A8B
c3_at 0x7a74, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658A90
c3_at 0x7a76, 2, mov esi, dword [eax] ; VA=00658A92
c3_at 0x7a78, 3, call dword [byte esi + 0x30] ; VA=00658A94
c3_at 0x7a7b, 5, mov ecx, strict dword 0x6646ec ; VA=00658A97
c3_at 0x7a80, 5, mov edx, strict dword 0x65ee00 ; VA=00658A9C
c3_at 0x7a85, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658AA1
c3_at 0x7a87, 2, mov esi, dword [eax] ; VA=00658AA3
c3_at 0x7a89, 3, call dword [byte esi + 0x30] ; VA=00658AA5
c3_at 0x7a8c, 5, mov ecx, strict dword 0x664710 ; VA=00658AA8
c3_at 0x7a91, 5, mov edx, strict dword 0x65ee48 ; VA=00658AAD
c3_at 0x7a96, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658AB2
c3_at 0x7a98, 2, mov esi, dword [eax] ; VA=00658AB4
c3_at 0x7a9a, 3, call dword [byte esi + 0x30] ; VA=00658AB6
c3_at 0x7a9d, 5, mov ecx, strict dword 0x664734 ; VA=00658AB9
c3_at 0x7aa2, 5, mov edx, strict dword 0x65ee90 ; VA=00658ABE
c3_at 0x7aa7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658AC3
c3_at 0x7aa9, 2, mov esi, dword [eax] ; VA=00658AC5
c3_at 0x7aab, 3, call dword [byte esi + 0x30] ; VA=00658AC7
c3_at 0x7aae, 5, mov ecx, strict dword 0x664758 ; VA=00658ACA
c3_at 0x7ab3, 5, mov edx, strict dword 0x65eee0 ; VA=00658ACF
c3_at 0x7ab8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658AD4
c3_at 0x7aba, 2, mov esi, dword [eax] ; VA=00658AD6
c3_at 0x7abc, 3, call dword [byte esi + 0x30] ; VA=00658AD8
c3_at 0x7abf, 5, mov ecx, strict dword 0x66477c ; VA=00658ADB
c3_at 0x7ac4, 5, mov edx, strict dword 0x65ef2c ; VA=00658AE0
c3_at 0x7ac9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658AE5
c3_at 0x7acb, 2, mov esi, dword [eax] ; VA=00658AE7
c3_at 0x7acd, 3, call dword [byte esi + 0x30] ; VA=00658AE9
c3_at 0x7ad0, 5, mov ecx, strict dword 0x6647e0 ; VA=00658AEC
c3_at 0x7ad5, 5, mov edx, strict dword 0x65efb8 ; VA=00658AF1
c3_at 0x7ada, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658AF6
c3_at 0x7adc, 2, mov esi, dword [eax] ; VA=00658AF8
c3_at 0x7ade, 3, call dword [byte esi + 0x30] ; VA=00658AFA
c3_at 0x7ae1, 5, mov ecx, strict dword 0x664804 ; VA=00658AFD
c3_at 0x7ae6, 5, mov edx, strict dword 0x65f004 ; VA=00658B02
c3_at 0x7aeb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658B07
c3_at 0x7aed, 2, mov esi, dword [eax] ; VA=00658B09
c3_at 0x7aef, 3, call dword [byte esi + 0x30] ; VA=00658B0B
c3_at 0x7af2, 5, mov ecx, strict dword 0x664828 ; VA=00658B0E
c3_at 0x7af7, 5, mov edx, strict dword 0x65f060 ; VA=00658B13
c3_at 0x7afc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658B18
c3_at 0x7afe, 2, mov esi, dword [eax] ; VA=00658B1A
c3_at 0x7b00, 3, call dword [byte esi + 0x30] ; VA=00658B1C
c3_at 0x7b03, 5, mov ecx, strict dword 0x664850 ; VA=00658B1F
c3_at 0x7b08, 5, mov edx, strict dword 0x65f0c8 ; VA=00658B24
c3_at 0x7b0d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658B29
c3_at 0x7b0f, 2, mov esi, dword [eax] ; VA=00658B2B
c3_at 0x7b11, 3, call dword [byte esi + 0x30] ; VA=00658B2D
c3_at 0x7b14, 5, mov ecx, strict dword 0x6648a8 ; VA=00658B30
c3_at 0x7b19, 5, mov edx, strict dword 0x65f150 ; VA=00658B35
c3_at 0x7b1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658B3A
c3_at 0x7b20, 2, mov esi, dword [eax] ; VA=00658B3C
c3_at 0x7b22, 3, call dword [byte esi + 0x30] ; VA=00658B3E
c3_at 0x7b25, 5, mov ecx, strict dword 0x664900 ; VA=00658B41
c3_at 0x7b2a, 5, mov edx, strict dword 0x65f1dc ; VA=00658B46
c3_at 0x7b2f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658B4B
c3_at 0x7b31, 2, mov esi, dword [eax] ; VA=00658B4D
c3_at 0x7b33, 3, call dword [byte esi + 0x30] ; VA=00658B4F
c3_at 0x7b36, 5, mov ecx, strict dword 0x664924 ; VA=00658B52
c3_at 0x7b3b, 5, mov edx, strict dword 0x65f228 ; VA=00658B57
c3_at 0x7b40, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658B5C
c3_at 0x7b42, 2, mov esi, dword [eax] ; VA=00658B5E
c3_at 0x7b44, 3, call dword [byte esi + 0x30] ; VA=00658B60
c3_at 0x7b47, 5, mov ecx, strict dword 0x664948 ; VA=00658B63
c3_at 0x7b4c, 5, mov edx, strict dword 0x65f280 ; VA=00658B68
c3_at 0x7b51, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658B6D
c3_at 0x7b53, 2, mov esi, dword [eax] ; VA=00658B6F
c3_at 0x7b55, 3, call dword [byte esi + 0x30] ; VA=00658B71
c3_at 0x7b58, 5, mov ecx, strict dword 0x66496c ; VA=00658B74
c3_at 0x7b5d, 5, mov edx, strict dword 0x65f2d8 ; VA=00658B79
c3_at 0x7b62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658B7E
c3_at 0x7b64, 2, mov esi, dword [eax] ; VA=00658B80
c3_at 0x7b66, 3, call dword [byte esi + 0x30] ; VA=00658B82
c3_at 0x7b69, 5, mov ecx, strict dword 0x664990 ; VA=00658B85
c3_at 0x7b6e, 5, mov edx, strict dword 0x65f328 ; VA=00658B8A
c3_at 0x7b73, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658B8F
c3_at 0x7b75, 2, mov esi, dword [eax] ; VA=00658B91
c3_at 0x7b77, 3, call dword [byte esi + 0x30] ; VA=00658B93
c3_at 0x7b7a, 5, mov ecx, strict dword 0x6649d8 ; VA=00658B96
c3_at 0x7b7f, 5, mov edx, strict dword 0x65f398 ; VA=00658B9B
c3_at 0x7b84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658BA0
c3_at 0x7b86, 2, mov esi, dword [eax] ; VA=00658BA2
c3_at 0x7b88, 3, call dword [byte esi + 0x30] ; VA=00658BA4
c3_at 0x7b8b, 5, mov ecx, strict dword 0x6649f8 ; VA=00658BA7
c3_at 0x7b90, 5, mov edx, strict dword 0x65f3f0 ; VA=00658BAC
c3_at 0x7b95, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658BB1
c3_at 0x7b97, 2, mov esi, dword [eax] ; VA=00658BB3
c3_at 0x7b99, 3, call dword [byte esi + 0x30] ; VA=00658BB5
c3_at 0x7b9c, 5, mov ecx, strict dword 0x664a18 ; VA=00658BB8
c3_at 0x7ba1, 5, mov edx, strict dword 0x65f43c ; VA=00658BBD
c3_at 0x7ba6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658BC2
c3_at 0x7ba8, 2, mov esi, dword [eax] ; VA=00658BC4
c3_at 0x7baa, 3, call dword [byte esi + 0x30] ; VA=00658BC6
c3_at 0x7bad, 5, mov ecx, strict dword 0x664a3c ; VA=00658BC9
c3_at 0x7bb2, 5, mov edx, strict dword 0x65f484 ; VA=00658BCE
c3_at 0x7bb7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658BD3
c3_at 0x7bb9, 2, mov esi, dword [eax] ; VA=00658BD5
c3_at 0x7bbb, 3, call dword [byte esi + 0x30] ; VA=00658BD7
c3_at 0x7bbe, 5, mov ecx, strict dword 0x664a5c ; VA=00658BDA
c3_at 0x7bc3, 5, mov edx, strict dword 0x65f4cc ; VA=00658BDF
c3_at 0x7bc8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658BE4
c3_at 0x7bca, 2, mov esi, dword [eax] ; VA=00658BE6
c3_at 0x7bcc, 3, call dword [byte esi + 0x30] ; VA=00658BE8
c3_at 0x7bcf, 5, mov ecx, strict dword 0x664a88 ; VA=00658BEB
c3_at 0x7bd4, 5, mov edx, strict dword 0x65f534 ; VA=00658BF0
c3_at 0x7bd9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658BF5
c3_at 0x7bdb, 2, mov esi, dword [eax] ; VA=00658BF7
c3_at 0x7bdd, 3, call dword [byte esi + 0x30] ; VA=00658BF9
c3_at 0x7be0, 5, mov ecx, strict dword 0x664af4 ; VA=00658BFC
c3_at 0x7be5, 5, mov edx, strict dword 0x65f58c ; VA=00658C01
c3_at 0x7bea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658C06
c3_at 0x7bec, 2, mov esi, dword [eax] ; VA=00658C08
c3_at 0x7bee, 3, call dword [byte esi + 0x30] ; VA=00658C0A
c3_at 0x7bf1, 5, mov ecx, strict dword 0x664b6c ; VA=00658C0D
c3_at 0x7bf6, 5, mov edx, strict dword 0x65f5d8 ; VA=00658C12
c3_at 0x7bfb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658C17
c3_at 0x7bfd, 2, mov esi, dword [eax] ; VA=00658C19
c3_at 0x7bff, 3, call dword [byte esi + 0x30] ; VA=00658C1B
c3_at 0x7c02, 5, mov ecx, strict dword 0x664bac ; VA=00658C1E
c3_at 0x7c07, 5, mov edx, strict dword 0x65f660 ; VA=00658C23
c3_at 0x7c0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658C28
c3_at 0x7c0e, 2, mov esi, dword [eax] ; VA=00658C2A
c3_at 0x7c10, 3, call dword [byte esi + 0x30] ; VA=00658C2C
c3_at 0x7c13, 5, mov ecx, strict dword 0x664bec ; VA=00658C2F
c3_at 0x7c18, 5, mov edx, strict dword 0x65f6d0 ; VA=00658C34
c3_at 0x7c1d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658C39
c3_at 0x7c1f, 2, mov esi, dword [eax] ; VA=00658C3B
c3_at 0x7c21, 3, call dword [byte esi + 0x30] ; VA=00658C3D
c3_at 0x7c24, 5, mov ecx, strict dword 0x664c20 ; VA=00658C40
c3_at 0x7c29, 5, mov edx, strict dword 0x65f728 ; VA=00658C45
c3_at 0x7c2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658C4A
c3_at 0x7c30, 2, mov esi, dword [eax] ; VA=00658C4C
c3_at 0x7c32, 3, call dword [byte esi + 0x30] ; VA=00658C4E
c3_at 0x7c35, 5, mov ecx, strict dword 0x664c44 ; VA=00658C51
c3_at 0x7c3a, 5, mov edx, strict dword 0x65f774 ; VA=00658C56
c3_at 0x7c3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658C5B
c3_at 0x7c41, 2, mov esi, dword [eax] ; VA=00658C5D
c3_at 0x7c43, 3, call dword [byte esi + 0x30] ; VA=00658C5F
c3_at 0x7c46, 5, mov ecx, strict dword 0x664cc8 ; VA=00658C62
c3_at 0x7c4b, 5, mov edx, strict dword 0x65f7cc ; VA=00658C67
c3_at 0x7c50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658C6C
c3_at 0x7c52, 2, mov esi, dword [eax] ; VA=00658C6E
c3_at 0x7c54, 3, call dword [byte esi + 0x30] ; VA=00658C70
c3_at 0x7c57, 5, mov ecx, strict dword 0x664cd4 ; VA=00658C73
c3_at 0x7c5c, 5, mov edx, strict dword 0x65f7fc ; VA=00658C78
c3_at 0x7c61, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658C7D
c3_at 0x7c63, 2, mov esi, dword [eax] ; VA=00658C7F
c3_at 0x7c65, 3, call dword [byte esi + 0x30] ; VA=00658C81
c3_at 0x7c68, 5, mov ecx, strict dword 0x664d0c ; VA=00658C84
c3_at 0x7c6d, 5, mov edx, strict dword 0x65f848 ; VA=00658C89
c3_at 0x7c72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658C8E
c3_at 0x7c74, 2, mov esi, dword [eax] ; VA=00658C90
c3_at 0x7c76, 3, call dword [byte esi + 0x30] ; VA=00658C92
c3_at 0x7c79, 5, mov ecx, strict dword 0x664d3c ; VA=00658C95
c3_at 0x7c7e, 5, mov edx, strict dword 0x65f898 ; VA=00658C9A
c3_at 0x7c83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658C9F
c3_at 0x7c85, 2, mov esi, dword [eax] ; VA=00658CA1
c3_at 0x7c87, 3, call dword [byte esi + 0x30] ; VA=00658CA3
c3_at 0x7c8a, 5, mov ecx, strict dword 0x664d60 ; VA=00658CA6
c3_at 0x7c8f, 5, mov edx, strict dword 0x65f8ec ; VA=00658CAB
c3_at 0x7c94, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658CB0
c3_at 0x7c96, 2, mov esi, dword [eax] ; VA=00658CB2
c3_at 0x7c98, 3, call dword [byte esi + 0x30] ; VA=00658CB4
c3_at 0x7c9b, 5, mov ecx, strict dword 0x664ea0 ; VA=00658CB7
c3_at 0x7ca0, 5, mov edx, strict dword 0x65f94c ; VA=00658CBC
c3_at 0x7ca5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658CC1
c3_at 0x7ca7, 2, mov esi, dword [eax] ; VA=00658CC3
c3_at 0x7ca9, 3, call dword [byte esi + 0x30] ; VA=00658CC5
c3_at 0x7cac, 5, mov ecx, strict dword 0x664ec4 ; VA=00658CC8
c3_at 0x7cb1, 5, mov edx, strict dword 0x65f99c ; VA=00658CCD
c3_at 0x7cb6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658CD2
c3_at 0x7cb8, 2, mov esi, dword [eax] ; VA=00658CD4
c3_at 0x7cba, 3, call dword [byte esi + 0x30] ; VA=00658CD6
c3_at 0x7cbd, 5, mov ecx, strict dword 0x664ee8 ; VA=00658CD9
c3_at 0x7cc2, 5, mov edx, strict dword 0x65f9ec ; VA=00658CDE
c3_at 0x7cc7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658CE3
c3_at 0x7cc9, 2, mov esi, dword [eax] ; VA=00658CE5
c3_at 0x7ccb, 3, call dword [byte esi + 0x30] ; VA=00658CE7
c3_at 0x7cce, 5, mov ecx, strict dword 0x664f0c ; VA=00658CEA
c3_at 0x7cd3, 5, mov edx, strict dword 0x65fa3c ; VA=00658CEF
c3_at 0x7cd8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658CF4
c3_at 0x7cda, 2, mov esi, dword [eax] ; VA=00658CF6
c3_at 0x7cdc, 3, call dword [byte esi + 0x30] ; VA=00658CF8
c3_at 0x7cdf, 5, mov ecx, strict dword 0x664f30 ; VA=00658CFB
c3_at 0x7ce4, 5, mov edx, strict dword 0x65fa88 ; VA=00658D00
c3_at 0x7ce9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658D05
c3_at 0x7ceb, 2, mov esi, dword [eax] ; VA=00658D07
c3_at 0x7ced, 3, call dword [byte esi + 0x30] ; VA=00658D09
c3_at 0x7cf0, 5, mov ecx, strict dword 0x664f54 ; VA=00658D0C
c3_at 0x7cf5, 5, mov edx, strict dword 0x65fad0 ; VA=00658D11
c3_at 0x7cfa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658D16
c3_at 0x7cfc, 2, mov esi, dword [eax] ; VA=00658D18
c3_at 0x7cfe, 3, call dword [byte esi + 0x30] ; VA=00658D1A
c3_at 0x7d01, 5, mov ecx, strict dword 0x664f84 ; VA=00658D1D
c3_at 0x7d06, 5, mov edx, strict dword 0x65fb18 ; VA=00658D22
c3_at 0x7d0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658D27
c3_at 0x7d0d, 2, mov esi, dword [eax] ; VA=00658D29
c3_at 0x7d0f, 3, call dword [byte esi + 0x30] ; VA=00658D2B
c3_at 0x7d12, 5, mov ecx, strict dword 0x664fb4 ; VA=00658D2E
c3_at 0x7d17, 5, mov edx, strict dword 0x65fb60 ; VA=00658D33
c3_at 0x7d1c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658D38
c3_at 0x7d1e, 2, mov esi, dword [eax] ; VA=00658D3A
c3_at 0x7d20, 3, call dword [byte esi + 0x30] ; VA=00658D3C
c3_at 0x7d23, 5, mov ecx, strict dword 0x664fe4 ; VA=00658D3F
c3_at 0x7d28, 5, mov edx, strict dword 0x65fba4 ; VA=00658D44
c3_at 0x7d2d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658D49
c3_at 0x7d2f, 2, mov esi, dword [eax] ; VA=00658D4B
c3_at 0x7d31, 3, call dword [byte esi + 0x30] ; VA=00658D4D
c3_at 0x7d34, 5, mov ecx, strict dword 0x665008 ; VA=00658D50
c3_at 0x7d39, 5, mov edx, strict dword 0x65fbf0 ; VA=00658D55
c3_at 0x7d3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658D5A
c3_at 0x7d40, 2, mov esi, dword [eax] ; VA=00658D5C
c3_at 0x7d42, 3, call dword [byte esi + 0x30] ; VA=00658D5E
c3_at 0x7d45, 5, mov ecx, strict dword 0x665028 ; VA=00658D61
c3_at 0x7d4a, 5, mov edx, strict dword 0x65fc2c ; VA=00658D66
c3_at 0x7d4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658D6B
c3_at 0x7d51, 2, mov esi, dword [eax] ; VA=00658D6D
c3_at 0x7d53, 3, call dword [byte esi + 0x30] ; VA=00658D6F
c3_at 0x7d56, 5, mov ecx, strict dword 0x665048 ; VA=00658D72
c3_at 0x7d5b, 5, mov edx, strict dword 0x65fc6c ; VA=00658D77
c3_at 0x7d60, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658D7C
c3_at 0x7d62, 2, mov esi, dword [eax] ; VA=00658D7E
c3_at 0x7d64, 3, call dword [byte esi + 0x30] ; VA=00658D80
c3_at 0x7d67, 5, mov ecx, strict dword 0x6650b0 ; VA=00658D83
c3_at 0x7d6c, 5, mov edx, strict dword 0x65fcdc ; VA=00658D88
c3_at 0x7d71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658D8D
c3_at 0x7d73, 2, mov esi, dword [eax] ; VA=00658D8F
c3_at 0x7d75, 3, call dword [byte esi + 0x30] ; VA=00658D91
c3_at 0x7d78, 5, mov ecx, strict dword 0x6650e8 ; VA=00658D94
c3_at 0x7d7d, 5, mov edx, strict dword 0x65fd48 ; VA=00658D99
c3_at 0x7d82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658D9E
c3_at 0x7d84, 2, mov esi, dword [eax] ; VA=00658DA0
c3_at 0x7d86, 3, call dword [byte esi + 0x30] ; VA=00658DA2
c3_at 0x7d89, 5, mov ecx, strict dword 0x665120 ; VA=00658DA5
c3_at 0x7d8e, 5, mov edx, strict dword 0x65fdb4 ; VA=00658DAA
c3_at 0x7d93, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658DAF
c3_at 0x7d95, 2, mov esi, dword [eax] ; VA=00658DB1
c3_at 0x7d97, 3, call dword [byte esi + 0x30] ; VA=00658DB3
c3_at 0x7d9a, 5, mov ecx, strict dword 0x665144 ; VA=00658DB6
c3_at 0x7d9f, 5, mov edx, strict dword 0x65fe00 ; VA=00658DBB
c3_at 0x7da4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658DC0
c3_at 0x7da6, 2, mov esi, dword [eax] ; VA=00658DC2
c3_at 0x7da8, 3, call dword [byte esi + 0x30] ; VA=00658DC4
c3_at 0x7dab, 5, mov ecx, strict dword 0x665164 ; VA=00658DC7
c3_at 0x7db0, 5, mov edx, strict dword 0x65fe50 ; VA=00658DCC
c3_at 0x7db5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658DD1
c3_at 0x7db7, 2, mov esi, dword [eax] ; VA=00658DD3
c3_at 0x7db9, 3, call dword [byte esi + 0x30] ; VA=00658DD5
c3_at 0x7dbc, 5, mov ecx, strict dword 0x665190 ; VA=00658DD8
c3_at 0x7dc1, 5, mov edx, strict dword 0x65fe94 ; VA=00658DDD
c3_at 0x7dc6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658DE2
c3_at 0x7dc8, 2, mov esi, dword [eax] ; VA=00658DE4
c3_at 0x7dca, 3, call dword [byte esi + 0x30] ; VA=00658DE6
c3_at 0x7dcd, 5, mov ecx, strict dword 0x665260 ; VA=00658DE9
c3_at 0x7dd2, 5, mov edx, strict dword 0x65ff0c ; VA=00658DEE
c3_at 0x7dd7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658DF3
c3_at 0x7dd9, 2, mov esi, dword [eax] ; VA=00658DF5
c3_at 0x7ddb, 3, call dword [byte esi + 0x30] ; VA=00658DF7
c3_at 0x7dde, 5, mov ecx, strict dword 0x6652c0 ; VA=00658DFA
c3_at 0x7de3, 5, mov edx, strict dword 0x65ff7c ; VA=00658DFF
c3_at 0x7de8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658E04
c3_at 0x7dea, 2, mov esi, dword [eax] ; VA=00658E06
c3_at 0x7dec, 3, call dword [byte esi + 0x30] ; VA=00658E08
c3_at 0x7def, 5, mov ecx, strict dword 0x6652e0 ; VA=00658E0B
c3_at 0x7df4, 5, mov edx, strict dword 0x65ffb4 ; VA=00658E10
c3_at 0x7df9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658E15
c3_at 0x7dfb, 2, mov esi, dword [eax] ; VA=00658E17
c3_at 0x7dfd, 3, call dword [byte esi + 0x30] ; VA=00658E19
c3_at 0x7e00, 5, mov ecx, strict dword 0x665304 ; VA=00658E1C
c3_at 0x7e05, 5, mov edx, strict dword 0x65fff8 ; VA=00658E21
c3_at 0x7e0a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658E26
c3_at 0x7e0c, 2, mov esi, dword [eax] ; VA=00658E28
c3_at 0x7e0e, 3, call dword [byte esi + 0x30] ; VA=00658E2A
c3_at 0x7e11, 5, mov ecx, strict dword 0x665324 ; VA=00658E2D
c3_at 0x7e16, 5, mov edx, strict dword 0x660048 ; VA=00658E32
c3_at 0x7e1b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658E37
c3_at 0x7e1d, 2, mov esi, dword [eax] ; VA=00658E39
c3_at 0x7e1f, 3, call dword [byte esi + 0x30] ; VA=00658E3B
c3_at 0x7e22, 5, mov ecx, strict dword 0x665344 ; VA=00658E3E
c3_at 0x7e27, 5, mov edx, strict dword 0x660080 ; VA=00658E43
c3_at 0x7e2c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658E48
c3_at 0x7e2e, 2, mov esi, dword [eax] ; VA=00658E4A
c3_at 0x7e30, 3, call dword [byte esi + 0x30] ; VA=00658E4C
c3_at 0x7e33, 5, mov ecx, strict dword 0x665390 ; VA=00658E4F
c3_at 0x7e38, 5, mov edx, strict dword 0x6600f0 ; VA=00658E54
c3_at 0x7e3d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658E59
c3_at 0x7e3f, 2, mov esi, dword [eax] ; VA=00658E5B
c3_at 0x7e41, 3, call dword [byte esi + 0x30] ; VA=00658E5D
c3_at 0x7e44, 5, mov ecx, strict dword 0x6653ec ; VA=00658E60
c3_at 0x7e49, 5, mov edx, strict dword 0x660164 ; VA=00658E65
c3_at 0x7e4e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658E6A
c3_at 0x7e50, 2, mov esi, dword [eax] ; VA=00658E6C
c3_at 0x7e52, 3, call dword [byte esi + 0x30] ; VA=00658E6E
c3_at 0x7e55, 5, mov ecx, strict dword 0x665448 ; VA=00658E71
c3_at 0x7e5a, 5, mov edx, strict dword 0x6601d8 ; VA=00658E76
c3_at 0x7e5f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658E7B
c3_at 0x7e61, 2, mov esi, dword [eax] ; VA=00658E7D
c3_at 0x7e63, 3, call dword [byte esi + 0x30] ; VA=00658E7F
c3_at 0x7e66, 5, mov ecx, strict dword 0x6654b0 ; VA=00658E82
c3_at 0x7e6b, 5, mov edx, strict dword 0x66024c ; VA=00658E87
c3_at 0x7e70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658E8C
c3_at 0x7e72, 2, mov esi, dword [eax] ; VA=00658E8E
c3_at 0x7e74, 3, call dword [byte esi + 0x30] ; VA=00658E90
c3_at 0x7e77, 5, mov ecx, strict dword 0x665514 ; VA=00658E93
c3_at 0x7e7c, 5, mov edx, strict dword 0x6602c4 ; VA=00658E98
c3_at 0x7e81, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658E9D
c3_at 0x7e83, 2, mov esi, dword [eax] ; VA=00658E9F
c3_at 0x7e85, 3, call dword [byte esi + 0x30] ; VA=00658EA1
c3_at 0x7e88, 5, mov ecx, strict dword 0x66556c ; VA=00658EA4
c3_at 0x7e8d, 5, mov edx, strict dword 0x660340 ; VA=00658EA9
c3_at 0x7e92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658EAE
c3_at 0x7e94, 2, mov esi, dword [eax] ; VA=00658EB0
c3_at 0x7e96, 3, call dword [byte esi + 0x30] ; VA=00658EB2
c3_at 0x7e99, 5, mov ecx, strict dword 0x6655c4 ; VA=00658EB5
c3_at 0x7e9e, 5, mov edx, strict dword 0x6603bc ; VA=00658EBA
c3_at 0x7ea3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658EBF
c3_at 0x7ea5, 2, mov esi, dword [eax] ; VA=00658EC1
c3_at 0x7ea7, 3, call dword [byte esi + 0x30] ; VA=00658EC3
c3_at 0x7eaa, 5, mov ecx, strict dword 0x665620 ; VA=00658EC6
c3_at 0x7eaf, 5, mov edx, strict dword 0x660438 ; VA=00658ECB
c3_at 0x7eb4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658ED0
c3_at 0x7eb6, 2, mov esi, dword [eax] ; VA=00658ED2
c3_at 0x7eb8, 3, call dword [byte esi + 0x30] ; VA=00658ED4
c3_at 0x7ebb, 5, mov ecx, strict dword 0x6656a0 ; VA=00658ED7
c3_at 0x7ec0, 5, mov edx, strict dword 0x660480 ; VA=00658EDC
c3_at 0x7ec5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658EE1
c3_at 0x7ec7, 2, mov esi, dword [eax] ; VA=00658EE3
c3_at 0x7ec9, 3, call dword [byte esi + 0x30] ; VA=00658EE5
c3_at 0x7ecc, 5, mov ecx, strict dword 0x6656c4 ; VA=00658EE8
c3_at 0x7ed1, 5, mov edx, strict dword 0x6604dc ; VA=00658EED
c3_at 0x7ed6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658EF2
c3_at 0x7ed8, 2, mov esi, dword [eax] ; VA=00658EF4
c3_at 0x7eda, 3, call dword [byte esi + 0x30] ; VA=00658EF6
c3_at 0x7edd, 5, mov ecx, strict dword 0x665730 ; VA=00658EF9
c3_at 0x7ee2, 5, mov edx, strict dword 0x660530 ; VA=00658EFE
c3_at 0x7ee7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658F03
c3_at 0x7ee9, 2, mov esi, dword [eax] ; VA=00658F05
c3_at 0x7eeb, 3, call dword [byte esi + 0x30] ; VA=00658F07
c3_at 0x7eee, 5, mov ecx, strict dword 0x6657a0 ; VA=00658F0A
c3_at 0x7ef3, 5, mov edx, strict dword 0x66059c ; VA=00658F0F
c3_at 0x7ef8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658F14
c3_at 0x7efa, 2, mov esi, dword [eax] ; VA=00658F16
c3_at 0x7efc, 3, call dword [byte esi + 0x30] ; VA=00658F18
c3_at 0x7eff, 5, mov ecx, strict dword 0x6656e8 ; VA=00658F1B
c3_at 0x7f04, 5, mov edx, strict dword 0x660600 ; VA=00658F20
c3_at 0x7f09, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658F25
c3_at 0x7f0b, 2, mov esi, dword [eax] ; VA=00658F27
c3_at 0x7f0d, 3, call dword [byte esi + 0x30] ; VA=00658F29
c3_at 0x7f10, 5, mov ecx, strict dword 0x665708 ; VA=00658F2C
c3_at 0x7f15, 5, mov edx, strict dword 0x660658 ; VA=00658F31
c3_at 0x7f1a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658F36
c3_at 0x7f1c, 2, mov esi, dword [eax] ; VA=00658F38
c3_at 0x7f1e, 3, call dword [byte esi + 0x30] ; VA=00658F3A
c3_at 0x7f21, 5, mov ecx, strict dword 0x6658a0 ; VA=00658F3D
c3_at 0x7f26, 5, mov edx, strict dword 0x6606a8 ; VA=00658F42
c3_at 0x7f2b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658F47
c3_at 0x7f2d, 2, mov esi, dword [eax] ; VA=00658F49
c3_at 0x7f2f, 3, call dword [byte esi + 0x30] ; VA=00658F4B
c3_at 0x7f32, 5, mov ecx, strict dword 0x6658c0 ; VA=00658F4E
c3_at 0x7f37, 5, mov edx, strict dword 0x6606f8 ; VA=00658F53
c3_at 0x7f3c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658F58
c3_at 0x7f3e, 2, mov esi, dword [eax] ; VA=00658F5A
c3_at 0x7f40, 3, call dword [byte esi + 0x30] ; VA=00658F5C
c3_at 0x7f43, 5, mov ecx, strict dword 0x6658e0 ; VA=00658F5F
c3_at 0x7f48, 5, mov edx, strict dword 0x660740 ; VA=00658F64
c3_at 0x7f4d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658F69
c3_at 0x7f4f, 2, mov esi, dword [eax] ; VA=00658F6B
c3_at 0x7f51, 3, call dword [byte esi + 0x30] ; VA=00658F6D
c3_at 0x7f54, 5, mov ecx, strict dword 0x665900 ; VA=00658F70
c3_at 0x7f59, 5, mov edx, strict dword 0x66078c ; VA=00658F75
c3_at 0x7f5e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658F7A
c3_at 0x7f60, 2, mov esi, dword [eax] ; VA=00658F7C
c3_at 0x7f62, 3, call dword [byte esi + 0x30] ; VA=00658F7E
c3_at 0x7f65, 5, mov ecx, strict dword 0x665a54 ; VA=00658F81
c3_at 0x7f6a, 5, mov edx, strict dword 0x6607dc ; VA=00658F86
c3_at 0x7f6f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658F8B
c3_at 0x7f71, 2, mov esi, dword [eax] ; VA=00658F8D
c3_at 0x7f73, 3, call dword [byte esi + 0x30] ; VA=00658F8F
c3_at 0x7f76, 5, mov ecx, strict dword 0x665a78 ; VA=00658F92
c3_at 0x7f7b, 5, mov edx, strict dword 0x660830 ; VA=00658F97
c3_at 0x7f80, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658F9C
c3_at 0x7f82, 2, mov esi, dword [eax] ; VA=00658F9E
c3_at 0x7f84, 3, call dword [byte esi + 0x30] ; VA=00658FA0
c3_at 0x7f87, 5, mov ecx, strict dword 0x665abc ; VA=00658FA3
c3_at 0x7f8c, 5, mov edx, strict dword 0x660884 ; VA=00658FA8
c3_at 0x7f91, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658FAD
c3_at 0x7f93, 2, mov esi, dword [eax] ; VA=00658FAF
c3_at 0x7f95, 3, call dword [byte esi + 0x30] ; VA=00658FB1
c3_at 0x7f98, 5, mov ecx, strict dword 0x665b58 ; VA=00658FB4
c3_at 0x7f9d, 5, mov edx, strict dword 0x6608ec ; VA=00658FB9
c3_at 0x7fa2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658FBE
c3_at 0x7fa4, 2, mov esi, dword [eax] ; VA=00658FC0
c3_at 0x7fa6, 3, call dword [byte esi + 0x30] ; VA=00658FC2
c3_at 0x7fa9, 5, mov ecx, strict dword 0x66592c ; VA=00658FC5
c3_at 0x7fae, 5, mov edx, strict dword 0x660938 ; VA=00658FCA
c3_at 0x7fb3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658FCF
c3_at 0x7fb5, 2, mov esi, dword [eax] ; VA=00658FD1
c3_at 0x7fb7, 3, call dword [byte esi + 0x30] ; VA=00658FD3
c3_at 0x7fba, 5, mov ecx, strict dword 0x665b78 ; VA=00658FD6
c3_at 0x7fbf, 5, mov edx, strict dword 0x660994 ; VA=00658FDB
c3_at 0x7fc4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658FE0
c3_at 0x7fc6, 2, mov esi, dword [eax] ; VA=00658FE2
c3_at 0x7fc8, 3, call dword [byte esi + 0x30] ; VA=00658FE4
c3_at 0x7fcb, 5, mov ecx, strict dword 0x665b9c ; VA=00658FE7
c3_at 0x7fd0, 5, mov edx, strict dword 0x6609ec ; VA=00658FEC
c3_at 0x7fd5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00658FF1
c3_at 0x7fd7, 2, mov esi, dword [eax] ; VA=00658FF3
c3_at 0x7fd9, 3, call dword [byte esi + 0x30] ; VA=00658FF5
c3_at 0x7fdc, 5, mov ecx, strict dword 0x665bc0 ; VA=00658FF8
c3_at 0x7fe1, 5, mov edx, strict dword 0x660a38 ; VA=00658FFD
c3_at 0x7fe6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00659002
c3_at 0x7fe8, 2, mov esi, dword [eax] ; VA=00659004
c3_at 0x7fea, 3, call dword [byte esi + 0x30] ; VA=00659006
c3_at 0x7fed, 5, mov ecx, strict dword 0x665be0 ; VA=00659009
c3_at 0x7ff2, 5, mov edx, strict dword 0x660a78 ; VA=0065900E
c3_at 0x7ff7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00659013
c3_at 0x7ff9, 2, mov esi, dword [eax] ; VA=00659015
c3_at 0x7ffb, 3, call dword [byte esi + 0x30] ; VA=00659017
c3_at 0x7ffe, 5, mov ecx, strict dword 0x665c00 ; VA=0065901A
c3_at 0x8003, 5, mov edx, strict dword 0x660ab8 ; VA=0065901F
c3_at 0x8008, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00659024
c3_at 0x800a, 2, mov esi, dword [eax] ; VA=00659026
c3_at 0x800c, 3, call dword [byte esi + 0x30] ; VA=00659028
c3_at 0x800f, 5, mov ecx, strict dword 0x665c20 ; VA=0065902B
c3_at 0x8014, 5, mov edx, strict dword 0x660afc ; VA=00659030
c3_at 0x8019, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00659035
c3_at 0x801b, 2, mov esi, dword [eax] ; VA=00659037
c3_at 0x801d, 3, call dword [byte esi + 0x30] ; VA=00659039
c3_at 0x8020, 5, mov ecx, strict dword 0x665c48 ; VA=0065903C
c3_at 0x8025, 5, mov edx, strict dword 0x660b58 ; VA=00659041
c3_at 0x802a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00659046
c3_at 0x802c, 2, mov esi, dword [eax] ; VA=00659048
c3_at 0x802e, 3, call dword [byte esi + 0x30] ; VA=0065904A
c3_at 0x8031, 5, mov ecx, strict dword 0x665c6c ; VA=0065904D
c3_at 0x8036, 5, mov edx, strict dword 0x660bac ; VA=00659052
c3_at 0x803b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00659057
c3_at 0x803d, 2, mov ebx, dword [eax] ; VA=00659059
c3_at 0x803f, 3, call dword [byte ebx + 0x30] ; VA=0065905B
c3_at 0x8042, 2, mov al, strict byte 1 ; VA=0065905E
c3_at 0x8044, 1, pop esi ; VA=00659060
c3_at 0x8045, 1, pop ebx ; VA=00659061
c3_at 0x8046, 1, ret ; VA=00659062
opaque 0x8047, 0x258463, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[0], VA 00659064..006590AA
    dd -1, 61
    db ` function GetGroupEnabledByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0x808e, 0x2584aa, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[1], VA 006590AC..006590FB
    dd -1, 70
    db `procedure SetGroupEnabledByHandle(grhandle: Integer; Enabled: Boolean)`
    db 0
opaque 0x80df, 0x2584fb, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[2], VA 006590FC..00659146
    dd -1, 65
    db ` function GetGroupCurrentStateByHandle(grhandle: Integer): String`
    db 0
opaque 0x812a, 0x258546, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[3], VA 00659148..00659198
    dd -1, 71
    db `procedure GroupSwitchToByHandle(grhandle: Integer; const state: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[4], VA 00659198..006591F2
    dd -1, 81
    db ` function CreateGroup(const playername: String; const groupname: String): Integer`
    db 0
opaque 0x81d6, 0x2585f2, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[5], VA 006591F4..0065925B
    dd -1, 94
    db ` function CreateGroupByPlHandle(const playerhandle: Integer; const groupname: String): Integer`
    db 0
opaque 0x823f, 0x25865b, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[6], VA 0065925C..006592AF
    dd -1, 74
    db `procedure GroupAddGameObjectByHandle(grhandle: Integer; gohandle: Integer)`
    db 0
opaque 0x8293, 0x2586af, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[7], VA 006592B0..00659306
    dd -1, 77
    db `procedure GroupRemoveGameObjectByHandle(grhandle: Integer; gohandle: Integer)`
    db 0
opaque 0x82ea, 0x258706, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[8], VA 00659308..0065934B
    dd -1, 58
    db `procedure GroupClearGameObjectsByHandle(grhandle: Integer)`
    db 0
opaque 0x832f, 0x25874b, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[9], VA 0065934C..0065939B
    dd -1, 70
    db ` function GetGroupCountGameObjectsByHandle(grhandle: Integer): Integer`
    db 0
opaque 0x837f, 0x25879b, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[10], VA 0065939C..00659406
    dd -1, 97
    db ` function GetGroupGOHandleByGOIndexByHandle(grhandle: Integer; gameobjectindex: Integer): Integer`
    db 0
opaque 0x83ea, 0x258806, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[11], VA 00659408..00659441
    dd -1, 48
    db `procedure RemoveGroupByHandle(grhandle: Integer)`
    db 0
opaque 0x8425, 0x258841, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[12], VA 00659444..00659484
    dd -1, 55
    db ` function CountGroup(const playername: String): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[13], VA 00659484..006594C9
    dd -1, 60
    db ` function CountGroupByHandle(playerhandle: Integer): Integer`
    db 0
opaque 0x84ad, 0x2588c9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[14], VA 006594CC..00659529
    dd -1, 84
    db ` function GetGroupNameByIndex(const playername: String; groupindex: Integer): String`
    db 0
opaque 0x850d, 0x258929, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[15], VA 0065952C..00659589
    dd -1, 84
    db ` function GetGRHandleByIndex(const playername: String; groupindex: Integer): Integer`
    db 0
opaque 0x856d, 0x258989, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[16], VA 0065958C..006595F4
    dd -1, 95
    db ` function GetGRHandleByPlayerHandleByIndex(playerhandle: Integer; groupindex: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[17], VA 006595F4..00659652
    dd -1, 85
    db `procedure GroupSetMovementModeByHandle(grhandle: Integer; const movementmode: String)`
    db 0
opaque 0x8636, 0x258a52, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[18], VA 00659654..00659695
    dd -1, 56
    db ` function GroupGetMinXByHandle(grhandle: Integer): Float`
    db 0
opaque 0x8679, 0x258a95, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[19], VA 00659698..006596D9
    dd -1, 56
    db ` function GroupGetMinYByHandle(grhandle: Integer): Float`
    db 0
opaque 0x86bd, 0x258ad9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[20], VA 006596DC..00659720
    dd -1, 59
    db ` function GroupGetOffsetXByHandle(grhandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[21], VA 00659720..00659764
    dd -1, 59
    db ` function GroupGetOffsetYByHandle(grhandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[22], VA 00659764..006597AE
    dd -1, 65
    db ` function GroupGetMovementModeByHandle(grhandle: Integer): String`
    db 0
opaque 0x8792, 0x258bae, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[23], VA 006597B0..006597E6
    dd -1, 45
    db ` function GetGroupCurrentPlayerName(): String`
    db 0
opaque 0x87ca, 0x258be6, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[24], VA 006597E8..0065981D
    dd -1, 44
    db ` function GetGroupCurrentGroupName(): String`
    db 0
opaque 0x8801, 0x258c1d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[25], VA 00659820..00659855
    dd -1, 44
    db ` function GetGroupCurrentGRHandle(): Integer`
    db 0
opaque 0x8839, 0x258c55, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[26], VA 00659858..006598A9
    dd -1, 72
    db ` function GetGroupStateTargetPositionXByHandle(grhandle: Integer): Float`
    db 0
opaque 0x888d, 0x258ca9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[27], VA 006598AC..006598FD
    dd -1, 72
    db ` function GetGroupStateTargetPositionYByHandle(grhandle: Integer): Float`
    db 0
opaque 0x88e1, 0x258cfd, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[28], VA 00659900..00659951
    dd -1, 72
    db ` function GetGroupStateTargetPositionZByHandle(grhandle: Integer): Float`
    db 0
opaque 0x8935, 0x258d51, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[29], VA 00659954..006599B7
    dd -1, 90
    db `procedure SetGroupValueByHandle(grhandle: Integer; const key: String; const value: String)`
    db 0
opaque 0x899b, 0x258db7, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[30], VA 006599B8..00659A0E
    dd -1, 77
    db ` function GetGroupValueByHandle(grhandle: Integer; const key: String): String`
    db 0
opaque 0x89f2, 0x258e0e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[31], VA 00659A10..00659A77
    dd -1, 94
    db ` function GetGroupGameObjectExistsByHandle(grhandle: Integer; const basename: String): Boolean`
    db 0
opaque 0x8a5b, 0x258e77, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[32], VA 00659A78..00659ADE
    dd -1, 93
    db ` function GetGroupNearestGameObjectByHandle(gohandle: Integer; resgrhandle: Integer): Integer`
    db 0
opaque 0x8ac2, 0x258ede, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[33], VA 00659AE0..00659B34
    dd -1, 75
    db `procedure GroupExecuteStateByHandle(grhandle: Integer; const state: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[34], VA 00659B34..00659B89
    dd -1, 76
    db `procedure GroupSetDesignTimeByHandle(grhandle: Integer; designtime: Boolean)`
    db 0
opaque 0x8b6d, 0x258f89, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[35], VA 00659B8C..00659BD5
    dd -1, 64
    db ` function GroupGetDesignTimeByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0x8bb9, 0x258fd5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[36], VA 00659BD8..00659C34
    dd -1, 83
    db `procedure GroupSetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[37], VA 00659C34..00659C9A
    dd -1, 93
    db `procedure GroupSetPositionTrackNodesByHandle(grhandle: Integer; x: Float; y: Float; z: Float)`
    db 0
opaque 0x8c7e, 0x25909a, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[38], VA 00659C9C..00659CF9
    dd -1, 84
    db `procedure GroupSetDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)`
    db 0
opaque 0x8cdd, 0x2590f9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[39], VA 00659CFC..00659D63
    dd -1, 94
    db `procedure GroupSetDirectPosAndDirByHandle(grhandle: Integer; x, y, z, dirx, diry, dirz: Float)`
    db 0
opaque 0x8d47, 0x259163, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[40], VA 00659D64..00659DC8
    dd -1, 91
    db `procedure GroupSetObjectsDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[41], VA 00659DC8..00659E0F
    dd -1, 62
    db `procedure GroupSetMinXByHandle(grhandle: Integer; minx: Float)`
    db 0
opaque 0x8df3, 0x25920f, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[42], VA 00659E10..00659E57
    dd -1, 62
    db `procedure GroupSetMinYByHandle(grhandle: Integer; miny: Float)`
    db 0
opaque 0x8e3b, 0x259257, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[43], VA 00659E58..00659EA5
    dd -1, 68
    db ` function GroupGetCentralPositionXByHandle(grhandle: Integer): Float`
    db 0
opaque 0x8e89, 0x2592a5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[44], VA 00659EA8..00659EF5
    dd -1, 68
    db ` function GroupGetCentralPositionYByHandle(grhandle: Integer): Float`
    db 0
opaque 0x8ed9, 0x2592f5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[45], VA 00659EF8..00659F45
    dd -1, 68
    db ` function GroupGetCentralPositionZByHandle(grhandle: Integer): Float`
    db 0
opaque 0x8f29, 0x259345, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[46], VA 00659F48..00659FA1
    dd -1, 80
    db `procedure GroupSetRandomOffsetByHandle(grhandle: Integer; randomoffset: Boolean)`
    db 0
opaque 0x8f85, 0x2593a1, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[47], VA 00659FA4..00659FEF
    dd -1, 66
    db ` function GroupGetRandomOffsetByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0x8fd3, 0x2593ef, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[48], VA 00659FF0..0065A04E
    dd -1, 85
    db `procedure GroupGameObjectsGridSetColumnsByHandle(grhandle: Integer; columns: Integer)`
    db 0
opaque 0x9032, 0x25944e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[49], VA 0065A050..0065A0A5
    dd -1, 76
    db ` function GroupGameObjectsGridGetColumnsByHandle(grhandle: Integer): Integer`
    db 0
opaque 0x9089, 0x2594a5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[50], VA 0065A0A8..0065A0FA
    dd -1, 73
    db ` function GroupGameObjectsGridGetRowsByHandle(grhandle: Integer): Integer`
    db 0
opaque 0x90de, 0x2594fa, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[51], VA 0065A0FC..0065A165
    dd -1, 96
    db `procedure GroupGameObjectsGridSetGridFormatByHandle(grhandle: Integer; const gridformat: String)`
    db 0
opaque 0x9149, 0x259565, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[52], VA 0065A168..0065A1BF
    dd -1, 78
    db ` function GroupGameObjectsGridGetGridFormatByHandle(grhandle: Integer): String`
    db 0
opaque 0x91a3, 0x2595bf, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[53], VA 0065A1C0..0065A1F8
    dd -1, 47
    db `procedure GroupApplyByHandle(grhandle: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[54], VA 0065A1F8..0065A241
    dd -1, 64
    db `procedure GroupGameObjectsGridRebuildByHandle(grhandle: Integer)`
    db 0
opaque 0x9225, 0x259641, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[55], VA 0065A244..0065A2A9
    dd -1, 92
    db `procedure GroupGameObjectsGridRebuildExtByHandle(grhandle: Integer; x, y, dirx, diry: Float)`
    db 0
opaque 0x928d, 0x2596a9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[56], VA 0065A2AC..0065A2FF
    dd -1, 74
    db `procedure GroupGameObjectsGridRebuildExtDefaultByHandle(grhandle: Integer)`
    db 0
opaque 0x92e3, 0x2596ff, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[57], VA 0065A300..0065A34D
    dd -1, 68
    db `procedure GroupSetOffsetXByHandle(grhandle: Integer; offsetx: Float)`
    db 0
opaque 0x9331, 0x25974d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[58], VA 0065A350..0065A39D
    dd -1, 68
    db `procedure GroupSetOffsetyByHandle(grhandle: Integer; offsety: Float)`
    db 0
opaque 0x9381, 0x25979d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[59], VA 0065A3A0..0065A3E9
    dd -1, 64
    db `procedure GroupSetAngleByHandle(grhandle: Integer; angle: Float)`
    db 0
opaque 0x93cd, 0x2597e9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[60], VA 0065A3EC..0065A42E
    dd -1, 57
    db ` function GroupGetAngleByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9412, 0x25982e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[61], VA 0065A430..0065A489
    dd -1, 80
    db `procedure GroupSetNearestPointByHandle(grhandle: Integer; nearestpoint: Boolean)`
    db 0
opaque 0x946d, 0x259889, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[62], VA 0065A48C..0065A4D7
    dd -1, 66
    db ` function GroupGetNearestPointByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0x94bb, 0x2598d7, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[63], VA 0065A4D8..0065A51F
    dd -1, 62
    db ` function GroupGetDirectionXByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9503, 0x25991f, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[64], VA 0065A520..0065A567
    dd -1, 62
    db ` function GroupGetDirectionYByHandle(grhandle: Integer): Float`
    db 0
opaque 0x954b, 0x259967, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[65], VA 0065A568..0065A5AF
    dd -1, 62
    db ` function GroupGetDirectionZByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9593, 0x2599af, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[66], VA 0065A5B0..0065A604
    dd -1, 75
    db ` function GroupGetPermitWidthReflectionByHandle(grhandle: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[67], VA 0065A604..0065A659
    dd -1, 76
    db ` function GroupGetPermitHeightReflectionByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0x963d, 0x259a59, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[68], VA 0065A65C..0065A6C7
    dd -1, 98
    db `procedure GroupSetPermitWidthReflectionByHandle(grhandle: Integer; permitwidthreflection: Boolean)`
    db 0
opaque 0x96ab, 0x259ac7, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[69], VA 0065A6C8..0065A735
    dd -1, 100
    db `procedure GroupSetPermitHeightReflectionByHandle(grhandle: Integer; permitheightreflection: Boolean)`
    db 0
opaque 0x9719, 0x259b35, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[70], VA 0065A738..0065A77F
    dd -1, 62
    db ` function GroupGetFindPathByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0x9763, 0x259b7f, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[71], VA 0065A780..0065A7C9
    dd -1, 64
    db ` function GroupGetDirectPathByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0x97ad, 0x259bc9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[72], VA 0065A7CC..0065A81B
    dd -1, 70
    db ` function GroupGetDirectPathColPointCancel(grhandle: Integer): Boolean`
    db 0
opaque 0x97ff, 0x259c1b, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[73], VA 0065A81C..0065A885
    dd -1, 96
    db `procedure GroupSetDirectPathColPointCancel(grhandle: Integer; directpathcolpointcancel: Boolean)`
    db 0
opaque 0x9869, 0x259c85, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[74], VA 0065A888..0065A8D2
    dd -1, 65
    db ` function GroupGetTopLeftCoordXByHandle(grhandle: Integer): Float`
    db 0
opaque 0x98b6, 0x259cd2, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[75], VA 0065A8D4..0065A91E
    dd -1, 65
    db ` function GroupGetTopLeftCoordYByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9902, 0x259d1e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[76], VA 0065A920..0065A96A
    dd -1, 65
    db ` function GroupGetTopLeftCoordZByHandle(grhandle: Integer): Float`
    db 0
opaque 0x994e, 0x259d6a, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[77], VA 0065A96C..0065A9B7
    dd -1, 66
    db ` function GroupGetTopRightCoordXByHandle(grhandle: Integer): Float`
    db 0
opaque 0x999b, 0x259db7, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[78], VA 0065A9B8..0065AA03
    dd -1, 66
    db ` function GroupGetTopRightCoordYByHandle(grhandle: Integer): Float`
    db 0
opaque 0x99e7, 0x259e03, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[79], VA 0065AA04..0065AA4F
    dd -1, 66
    db ` function GroupGetTopRightCoordZByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9a33, 0x259e4f, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[80], VA 0065AA50..0065AA9D
    dd -1, 68
    db ` function GroupGetBottomLeftCoordXByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9a81, 0x259e9d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[81], VA 0065AAA0..0065AAED
    dd -1, 68
    db ` function GroupGetBottomLeftCoordYByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9ad1, 0x259eed, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[82], VA 0065AAF0..0065AB3D
    dd -1, 68
    db ` function GroupGetBottomLeftCoordZByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9b21, 0x259f3d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[83], VA 0065AB40..0065AB8E
    dd -1, 69
    db ` function GroupGetBottomRightCoordXByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9b72, 0x259f8e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[84], VA 0065AB90..0065ABDE
    dd -1, 69
    db ` function GroupGetBottomRightCoordYByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9bc2, 0x259fde, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[85], VA 0065ABE0..0065AC2E
    dd -1, 69
    db ` function GroupGetBottomRightCoordZByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9c12, 0x25a02e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[86], VA 0065AC30..0065AC73
    dd -1, 58
    db ` function GroupGetRadiusByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9c57, 0x25a073, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[87], VA 0065AC74..0065ACBA
    dd -1, 61
    db ` function GroupGetPositionXByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9c9e, 0x25a0ba, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[88], VA 0065ACBC..0065AD02
    dd -1, 61
    db ` function GroupGetPositionYByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9ce6, 0x25a102, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[89], VA 0065AD04..0065AD4A
    dd -1, 61
    db ` function GroupGetPositionZByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9d2e, 0x25a14a, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[90], VA 0065AD4C..0065AD92
    dd -1, 61
    db `procedure GroupCalcCentralPositionByHandle(grhandle: Integer)`
    db 0
opaque 0x9d76, 0x25a192, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[91], VA 0065AD94..0065AE0A
    dd -1, 109
    db `procedure GroupGameObjectsGridSetNeedDefragmantationByHandle(grhandle: Integer; needdefragmentation: Boolean)`
    db 0
opaque 0x9dee, 0x25a20a, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[92], VA 0065AE0C..0065AE6D
    dd -1, 88
    db ` function GroupGameObjectsGridGetNeedDefragmantationByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0x9e51, 0x25a26d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[93], VA 0065AE70..0065AEBB
    dd -1, 66
    db ` function GroupGetAbsoluteHeightByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9e9f, 0x25a2bb, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[94], VA 0065AEBC..0065AF06
    dd -1, 65
    db ` function GroupGetAbsoluteWidthByHandle(grhandle: Integer): Float`
    db 0
opaque 0x9eea, 0x25a306, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[95], VA 0065AF08..0065AF66
    dd -1, 85
    db ` function GroupGetDistanceByHandle(grhandle: Integer; grhandletarget: Integer): Float`
    db 0
opaque 0x9f4a, 0x25a366, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[96], VA 0065AF68..0065AFBF
    dd -1, 78
    db `procedure GroupTurnToGroupByHandle(grhandle: Integer; grhandletarget: Integer)`
    db 0
opaque 0x9fa3, 0x25a3bf, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[97], VA 0065AFC0..0065B00D
    dd -1, 68
    db `procedure GroupSetPickedByHandle(grhandle: Integer; picked: Boolean)`
    db 0
opaque 0x9ff1, 0x25a40d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[98], VA 0065B010..0065B055
    dd -1, 60
    db ` function GroupGetPickedByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0xa039, 0x25a455, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[99], VA 0065B058..0065B0DA
    dd -1, 121
    db ` function GetGroupGameObjectsGridIsGameObjectInRowByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean`
    db 0
opaque 0xa0be, 0x25a4da, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[100], VA 0065B0DC..0065B15E
    dd -1, 121
    db ` function GetGroupGameObjectsGridIsGameObjectInColByHandle(grhandle: Integer; gohandle: Integer; index: Integer): Boolean`
    db 0
opaque 0xa142, 0x25a55e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[101], VA 0065B160..0065B1CF
    dd -1, 102
    db ` function GetGroupGameObjectHandleByGridColRow(grhandle: Integer; col: Integer; row: Integer): Integer`
    db 0
opaque 0xa1b3, 0x25a5cf, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[102], VA 0065B1D0..0065B270
    dd -1, 151
    db ` function GetGroupGameObjectHandleByGridColRowNearest(grhandle: Integer; col: Integer; row: Integer; colnearest: Boolean; rownearest: Boolean): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[103], VA 0065B270..0065B2AB
    dd -1, 50
    db `procedure GroupApplyExtByHandle(grhandle: Integer)`
    db 0
opaque 0xa28f, 0x25a6ab, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[104], VA 0065B2AC..0065B311
    dd -1, 92
    db ` function GroupGameObjectsGridGetIsDefragmentationNeededByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0xa2f5, 0x25a711, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[105], VA 0065B314..0065B360
    dd -1, 67
    db ` function GroupGetCenterFirstRowXByHandle(grhandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[106], VA 0065B360..0065B3AC
    dd -1, 67
    db ` function GroupGetCenterFirstRowZByHandle(grhandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[107], VA 0065B3AC..0065B3F7
    dd -1, 66
    db ` function GroupGetCenterLastRowXByHandle(grhandle: Integer): Float`
    db 0
opaque 0xa3db, 0x25a7f7, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[108], VA 0065B3F8..0065B443
    dd -1, 66
    db ` function GroupGetCenterLastRowZByHandle(grhandle: Integer): Float`
    db 0
opaque 0xa427, 0x25a843, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[109], VA 0065B444..0065B48E
    dd -1, 65
    db `procedure GroupFastCalcCentralPositionByHandle(grhandle: Integer)`
    db 0
opaque 0xa472, 0x25a88e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[110], VA 0065B490..0065B4EE
    dd -1, 85
    db ` function GroupGetIsEnemyByHandle(grhandle: Integer; enemygrhandle: Integer): Boolean`
    db 0
opaque 0xa4d2, 0x25a8ee, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[111], VA 0065B4F0..0065B54A
    dd -1, 81
    db ` function GetGroupIntValueByHandle(grhandle: Integer; const key: String): Integer`
    db 0
opaque 0xa52e, 0x25a94a, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[112], VA 0065B54C..0065B5AD
    dd -1, 88
    db `procedure SetGroupIntValueByHandle(grhandle: Integer; const key: String; value: Integer)`
    db 0
opaque 0xa591, 0x25a9ad, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[113], VA 0065B5B0..0065B617
    dd -1, 94
    db `procedure SetGroupStateTargetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)`
    db 0
opaque 0xa5fb, 0x25aa17, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[114], VA 0065B618..0065B672
    dd -1, 81
    db ` function GetGroupFloatValueByHandle(grhandle: Integer; const key: String): Float`
    db 0
opaque 0xa656, 0x25aa72, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[115], VA 0065B674..0065B6D5
    dd -1, 88
    db `procedure SetGroupFloatValueByHandle(grhandle: Integer; const key: String; value: Float)`
    db 0
opaque 0xa6b9, 0x25aad5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[116], VA 0065B6D8..0065B72A
    dd -1, 73
    db ` function GetGroupCountNearestObjectsByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xa70e, 0x25ab2a, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[117], VA 0065B72C..0065B772
    dd -1, 61
    db `procedure GroupClearNearestObjectsByHandle(grhandle: Integer)`
    db 0
opaque 0xa756, 0x25ab72, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[118], VA 0065B774..0065B7EF
    dd -1, 114
    db `procedure GroupGetNearestObjectsInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float)`
    db 0
opaque 0xa7d3, 0x25abef, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[119], VA 0065B7F0..0065B84D
    dd -1, 84
    db ` function GetGroupNearestObjectsByHandle(grhandle: Integer; index: Integer): Integer`
    db 0
opaque 0xa831, 0x25ac4d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[120], VA 0065B850..0065B8A5
    dd -1, 76
    db `procedure GroupSetDirectionViaAngleByHandle(grhandle: Integer; angle: Float)`
    db 0
opaque 0xa889, 0x25aca5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[121], VA 0065B8A8..0065B8F1
    dd -1, 64
    db ` function GetAngleViaDirectionByHandle(grhandle: Integer): Float`
    db 0
opaque 0xa8d5, 0x25acf1, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[122], VA 0065B8F4..0065B943
    dd -1, 70
    db ` function GetInvertAngleViaDirectionByHandle(grhandle: Integer): Float`
    db 0
opaque 0xa927, 0x25ad43, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[123], VA 0065B944..0065B99E
    dd -1, 81
    db ` function GroupGameObjectsGridGetCountNullCellsHandle(grhandle: Integer): Integer`
    db 0
opaque 0xa982, 0x25ad9e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[124], VA 0065B9A0..0065BA22
    dd -1, 121
    db ` function GroupGameObjectsGridGetGameObjectHandlePosition(gohandle: Integer; var col: Integer; var row: Integer): Boolean`
    db 0
opaque 0xaa06, 0x25ae22, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[125], VA 0065BA24..0065BAA1
    dd -1, 116
    db `procedure GroupGameObjectsGridSetGameObjectHandlePosition(gohandle: Integer; const col: Integer; const row: Integer)`
    db 0
opaque 0xaa85, 0x25aea1, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[126], VA 0065BAA4..0065BAF5
    dd -1, 72
    db `procedure GroupGameObjectsGridDefragmantationByHandle(grhandle: Integer)`
    db 0
opaque 0xaad9, 0x25aef5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[127], VA 0065BAF8..0065BB5E
    dd -1, 93
    db ` function GroupGameObjectsGridGetIsDefragmentationNeededHByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0xab42, 0x25af5e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[128], VA 0065BB60..0065BBB2
    dd -1, 73
    db `procedure GroupGameObjectsGridDefragmantationHByHandle(grhandle: Integer)`
    db 0
opaque 0xab96, 0x25afb2, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[129], VA 0065BBB4..0065BC1D
    dd -1, 96
    db `procedure SetGroupMakeCollectingPointsByHandle(grhandle: integer; makecollectingpoints: boolean)`
    db 0
opaque 0xac01, 0x25b01d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[130], VA 0065BC20..0065BC73
    dd -1, 74
    db ` function GetGroupMakeCollectingPointsByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0xac57, 0x25b073, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[131], VA 0065BC74..0065BCD4
    dd -1, 87
    db `procedure SetGroupCollectingPointsMinAngleByHandle(grhandle: integer; aminangle: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[132], VA 0065BCD4..0065BD29
    dd -1, 76
    db ` function GetGroupCollectingPointsMinAngleByHandle(grhandle: Integer): Float`
    db 0
opaque 0xad0d, 0x25b129, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[133], VA 0065BD2C..0065BD8F
    dd -1, 90
    db `procedure SetGroupSmoothPointsStartByHandle(grhandle: integer; smoothpointsstart: boolean)`
    db 0
opaque 0xad73, 0x25b18f, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[134], VA 0065BD90..0065BDE0
    dd -1, 71
    db ` function GetGroupSmoothPointsStartByHandle(grhandle: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[135], VA 0065BDE0..0065BE3F
    dd -1, 86
    db `procedure SetGroupSmoothPointsEndByHandle(grhandle: integer; smoothpointsend: boolean)`
    db 0
opaque 0xae23, 0x25b23f, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[136], VA 0065BE40..0065BE8E
    dd -1, 69
    db ` function GetGroupSmoothPointsEndByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0xae72, 0x25b28e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[137], VA 0065BE90..0065BEEB
    dd -1, 82
    db `procedure SetGroupUseArrowAngleByHandle(grhandle: integer; usearrowangle: boolean)`
    db 0
opaque 0xaecf, 0x25b2eb, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[138], VA 0065BEEC..0065BF38
    dd -1, 67
    db ` function GetGroupUseArrowAngleByHandle(grhandle: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[139], VA 0065BF38..0065BF91
    dd -1, 80
    db `procedure SetGroupStretchFactorByHandle(grhandle: integer; stretchfactor: Float)`
    db 0
opaque 0xaf75, 0x25b391, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[140], VA 0065BF94..0065BFDE
    dd -1, 65
    db ` function GetGroupStretchFactorByHandle(grhandle: Integer): Float`
    db 0
opaque 0xafc2, 0x25b3de, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[141], VA 0065BFE0..0065C043
    dd -1, 90
    db `procedure SetGroupCollisionPriorityByHandle(grhandle: integer; collisionpriority: Integer)`
    db 0
opaque 0xb027, 0x25b443, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[142], VA 0065C044..0065C094
    dd -1, 71
    db ` function GetGroupCollisionPriorityByHandle(grhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[143], VA 0065C094..0065C0E9
    dd -1, 76
    db `procedure SetGroupTestPriorityOptionByHandle(grhandle: integer; tpo: String)`
    db 0
opaque 0xb0cd, 0x25b4e9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[144], VA 0065C0EC..0065C13C
    dd -1, 71
    db ` function GetGroupTestPriorityOptionByHandle(grhandle: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[145], VA 0065C13C..0065C1D1
    dd -1, 140
    db ` function GetGroupUncollidedPositionByHandle(grhandle: Integer; x: Float; y: Float; rad: Integer; var resx: Float; var resy: Float): Boolean`
    db 0
opaque 0xb1b5, 0x25b5d1, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[146], VA 0065C1D4..0065C21C
    dd -1, 63
    db ` function GetGroupSTOHandleByHandle(grhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[147], VA 0065C21C..0065C26F
    dd -1, 74
    db `procedure SetGroupSTOHandleByHandle(grhandle: Integer; stohandle: Integer)`
    db 0
opaque 0xb253, 0x25b66f, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[148], VA 0065C270..0065C2B6
    dd -1, 61
    db ` function GetGroupSTOTypeByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xb29a, 0x25b6b6, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[149], VA 0065C2B8..0065C301
    dd -1, 64
    db ` function GetGroupSTArrowAngleByHandle(grhandle: Integer): Float`
    db 0
opaque 0xb2e5, 0x25b701, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[150], VA 0065C304..0065C354
    dd -1, 71
    db `procedure SetGroupSTArrowAngleByHandle(grhandle: Integer; angle: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[151], VA 0065C354..0065C3A9
    dd -1, 76
    db ` function GetGroupStateCollectingCounterByHandle(grhandle: integer): Integer`
    db 0
opaque 0xb38d, 0x25b7a9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[152], VA 0065C3AC..0065C3FD
    dd -1, 72
    db `procedure SetGroupPriorityByHandle(priority: Integer; grhandle: Integer)`
    db 0
opaque 0xb3e1, 0x25b7fd, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[153], VA 0065C400..0065C447
    dd -1, 62
    db ` function GetGroupPriorityByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xb42b, 0x25b847, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[154], VA 0065C448..0065C499
    dd -1, 72
    db `procedure SetGroupCircularByHandle(grhandle: integer; circular: Boolean)`
    db 0
opaque 0xb47d, 0x25b899, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[155], VA 0065C49C..0065C4E3
    dd -1, 62
    db ` function GetGroupCircularByHandle(grhandle: integer): Boolean`
    db 0
opaque 0xb4c7, 0x25b8e3, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[156], VA 0065C4E4..0065C532
    dd -1, 69
    db ` function GetGroupCircularBuildedByHandle(grhandle: integer): Boolean`
    db 0
opaque 0xb516, 0x25b932, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[157], VA 0065C534..0065C580
    dd -1, 67
    db ` function GetGroupBaseReflectedByHandle(grhandle: integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[158], VA 0065C580..0065C5CD
    dd -1, 68
    db ` function GetGroupFinalReflectedByHandle(grhandle: integer): Boolean`
    db 0
opaque 0xb5b1, 0x25b9cd, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[159], VA 0065C5D0..0065C612
    dd -1, 57
    db ` function GetGroupTagByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xb5f6, 0x25ba12, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[160], VA 0065C614..0065C65B
    dd -1, 62
    db `procedure SetGroupTagByHandle(grhandle: Integer; tag: Integer)`
    db 0
opaque 0xb63f, 0x25ba5b, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[161], VA 0065C65C..0065C6CE
    dd -1, 105
    db ` function GetGroupRelativeQuarterExtByHandle(grhandle1: integer; grhandle2: integer; fov: Float): integer`
    db 0
opaque 0xb6b2, 0x25bace, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[162], VA 0065C6D0..0065C746
    dd -1, 109
    db ` function GetGroupRelativeQuarterPointExtByHandle(grhandle: integer; x: Float; y: Float; fov: Float): integer`
    db 0
opaque 0xb72a, 0x25bb46, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[163], VA 0065C748..0065C793
    dd -1, 66
    db ` function GetGroupPlayerHandleByHandle(grhandle: integer): integer`
    db 0
opaque 0xb777, 0x25bb93, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[164], VA 0065C794..0065C7EF
    dd -1, 82
    db ` function GetGroupBoolValueByHandle(grhandle: Integer; const key: String): Boolean`
    db 0
opaque 0xb7d3, 0x25bbef, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[165], VA 0065C7F0..0065C852
    dd -1, 89
    db `procedure SetGroupBoolValueByHandle(grhandle: Integer; const key: String; value: Boolean)`
    db 0
opaque 0xb836, 0x25bc52, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[166], VA 0065C854..0065C8B7
    dd -1, 90
    db `procedure SetGroupValueIndByHandle(grhandle: Integer; index: Integer; const value: String)`
    db 0
opaque 0xb89b, 0x25bcb7, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[167], VA 0065C8B8..0065C90E
    dd -1, 77
    db ` function GetGroupValueIndByHandle(grhandle: Integer; index: Integer): String`
    db 0
opaque 0xb8f2, 0x25bd0e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[168], VA 0065C910..0065C96A
    dd -1, 81
    db ` function GetGroupIntValueIndByHandle(grhandle: Integer; index: Integer): Integer`
    db 0
opaque 0xb94e, 0x25bd6a, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[169], VA 0065C96C..0065C9CD
    dd -1, 88
    db `procedure SetGroupIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer)`
    db 0
opaque 0xb9b1, 0x25bdcd, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[170], VA 0065C9D0..0065CA2A
    dd -1, 81
    db ` function GetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer): Float`
    db 0
opaque 0xba0e, 0x25be2a, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[171], VA 0065CA2C..0065CA8D
    dd -1, 88
    db `procedure SetGroupFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Float)`
    db 0
opaque 0xba71, 0x25be8d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[172], VA 0065CA90..0065CAEB
    dd -1, 82
    db ` function GetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer): Boolean`
    db 0
opaque 0xbacf, 0x25beeb, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[173], VA 0065CAEC..0065CB4E
    dd -1, 89
    db `procedure SetGroupBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean)`
    db 0
opaque 0xbb32, 0x25bf4e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[174], VA 0065CB50..0065CBA8
    dd -1, 79
    db ` function GetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer): String`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[175], VA 0065CBA8..0065CC0C
    dd -1, 91
    db `procedure SetGroupKeyNameIndByHandle(grhandle: Integer; index: Integer; const name: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[176], VA 0065CC0C..0065CC6C
    dd -1, 87
    db `procedure SetGroupCollidedStateNameByHandle(grhandle: Integer; const statename: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[177], VA 0065CC6C..0065CCCE
    dd -1, 89
    db `procedure SetGroupUncollidedStateNameByHandle(grhandle: Integer; const statename: String)`
    db 0
opaque 0xbcb2, 0x25c0ce, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[178], VA 0065CCD0..0065CD5D
    dd -1, 132
    db `procedure SetGroupCollisionStateNamesByHandle(grhandle: Integer; const collidedstatename: String; const uncollidedstatename: String)`
    db 0
opaque 0xbd41, 0x25c15d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[179], VA 0065CD60..0065CDA8
    dd -1, 63
    db ` function GetGroupVarsCountByHandle(grhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[180], VA 0065CDA8..0065CDF7
    dd -1, 70
    db `procedure SetGroupVarsCountByHandle(grhandle: Integer; count: Integer)`
    db 0
opaque 0xbddb, 0x25c1f7, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[181], VA 0065CDF8..0065CE55
    dd -1, 84
    db `procedure SetGroupGameObjectsCurrentPointByHandle(grhandle: Integer; index: Integer)`
    db 0
opaque 0xbe39, 0x25c255, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[182], VA 0065CE58..0065CEBE
    dd -1, 93
    db `procedure SetGroupGameObjectsExecuteStateByHandle(grhandle: Integer; const statename: String)`
    db 0
opaque 0xbea2, 0x25c2be, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[183], VA 0065CEC0..0065CF41
    dd -1, 120
    db `procedure SetGroupGameObjectsExecuteStateByCollideTagByHandle(grhandle: Integer; atag: Integer; const statename: String)`
    db 0
opaque 0xbf25, 0x25c341, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[184], VA 0065CF44..0065CFCD
    dd -1, 128
    db `procedure SetGroupGameObjectsDelayExecuteStateByHandle(grhandle: Integer; const statename: String; aoffset, anoise, ainc: Float)`
    db 0
opaque 0xbfb1, 0x25c3cd, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[185], VA 0065CFD0..0065D020
    dd -1, 71
    db `procedure SetGroupGameObjectsTrackPointClearByHandle(grhandle: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[186], VA 0065D020..0065D087
    dd -1, 94
    db `procedure SetGroupGameObjectsSwitchToStateByHandle(grhandle: Integer; const statename: String)`
    db 0
opaque 0xc06b, 0x25c487, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[187], VA 0065D088..0065D0F4
    dd -1, 99
    db `procedure SetGroupGameObjectsIntValueByHandle(grhandle: Integer; const key: String; value: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[188], VA 0065D0F4..0065D160
    dd -1, 99
    db `procedure SetGroupGameObjectsFloatValueByHandle(grhandle: Integer; const key: String; value: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[189], VA 0065D160..0065D1CD
    dd -1, 100
    db `procedure SetGroupGameObjectsBoolValueByHandle(grhandle: Integer; const key: String; value: Boolean)`
    db 0
opaque 0xc1b1, 0x25c5cd, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[190], VA 0065D1D0..0065D23E
    dd -1, 101
    db `procedure SetGroupGameObjectsValueByHandle(grhandle: Integer; const key: String; const value: String)`
    db 0
opaque 0xc222, 0x25c63e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[191], VA 0065D240..0065D2AC
    dd -1, 99
    db `procedure SetGroupGameObjectsIntValueIndByHandle(grhandle: Integer; index: Integer; value: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[192], VA 0065D2AC..0065D318
    dd -1, 99
    db `procedure SetGroupGameObjectsFloatValueIndByHandle(grhandle: Integer; index: Integer; value: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[193], VA 0065D318..0065D386
    dd -1, 101
    db `procedure SetGroupGameObjectsValueIndByHandle(grhandle: Integer; index: Integer; const value: String)`
    db 0
opaque 0xc36a, 0x25c786, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[194], VA 0065D388..0065D3F5
    dd -1, 100
    db `procedure SetGroupGameObjectsBoolValueIndByHandle(grhandle: Integer; index: Integer; value: Boolean)`
    db 0
opaque 0xc3d9, 0x25c7f5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[195], VA 0065D3F8..0065D46D
    dd -1, 108
    db `procedure SetGroupGameObjectsExecuteStateResetTrackPointByHandle(grhandle: Integer; const statename: String)`
    db 0
opaque 0xc451, 0x25c86d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[196], VA 0065D470..0065D4B2
    dd -1, 57
    db ` function GetGroupNameByHandle(grhandle: Integer): String`
    db 0
opaque 0xc496, 0x25c8b2, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[197], VA 0065D4B4..0065D4FB
    dd -1, 62
    db ` function GetGroupStringTagByHandle(grhandle: Integer): String`
    db 0
opaque 0xc4df, 0x25c8fb, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[198], VA 0065D4FC..0065D54E
    dd -1, 73
    db `procedure SetGroupStringTagByHandle(grhandle: Integer; const tag: String)`
    db 0
opaque 0xc532, 0x25c94e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[199], VA 0065D550..0065D5A9
    dd -1, 80
    db `procedure SetMinMaxGridCols(grhandle: Integer; mincol: Integer; maxcol: Integer)`
    db 0
opaque 0xc58d, 0x25c9a9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[200], VA 0065D5AC..0065D60D
    dd -1, 88
    db `procedure GetMinMaxGridCols(grhandle: Integer; var mincol: Integer; var maxcol: Integer)`
    db 0
opaque 0xc5f1, 0x25ca0d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[201], VA 0065D610..0065D65E
    dd -1, 69
    db `procedure SetGroupNameByHandle(grhandle: Integer; const name: String)`
    db 0
opaque 0xc642, 0x25ca5e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[202], VA 0065D660..0065D6A4
    dd -1, 59
    db ` function GetGroupIndexByHandle(grhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[203], VA 0065D6A4..0065D727
    dd -1, 122
    db ` function GetGroupEnemyGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float): Integer`
    db 0
opaque 0xc70b, 0x25cb27, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[204], VA 0065D728..0065D7AC
    dd -1, 123
    db ` function GetGroupFriendGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[205], VA 0065D7AC..0065D811
    dd -1, 92
    db `procedure SetGroupCollisionDetectionByHandle(grhandle: Integer; collisiondetection: Boolean)`
    db 0
opaque 0xc7f5, 0x25cc11, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[206], VA 0065D814..0065D869
    dd -1, 76
    db ` function GroupGetAngleViaCentralDirectionByHandle(grhandle: Integer): Float`
    db 0
opaque 0xc84d, 0x25cc69, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[207], VA 0065D86C..0065D8C7
    dd -1, 82
    db ` function GroupGetInvertAngleViaCentralDirectionByHandle(grhandle: Integer): Float`
    db 0
opaque 0xc8ab, 0x25ccc7, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[208], VA 0065D8C8..0065D91E
    dd -1, 77
    db ` function GroupGetAngleToGroup(grhandle: Integer; togrhandle: Integer): Float`
    db 0
opaque 0xc902, 0x25cd1e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[209], VA 0065D920..0065D9BE
    dd -1, 149
    db `procedure GroupInvertTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Float; time: Float; var posx: Float; var posz: Float)`
    db 0
opaque 0xc9a2, 0x25cdbe, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[210], VA 0065D9C0..0065DA58
    dd -1, 143
    db `procedure GroupTurnPositionToGroupByHandle(grhandle: Integer; togrhandle: Integer; speed: Float; time: Float; var posx: Float; var posz: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[211], VA 0065DA58..0065DAAD
    dd -1, 76
    db `procedure GroupCalcEnemyGroupDataByHandle(grhandle: Integer; maxdist: Float)`
    db 0
opaque 0xca91, 0x25cead, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[212], VA 0065DAB0..0065DB00
    dd -1, 71
    db ` function GetGroupCountOfEnemyGroupByHandle(grhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[213], VA 0065DB00..0065DB63
    dd -1, 90
    db ` function GetGroupEnemyGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer`
    db 0
opaque 0xcb47, 0x25cf63, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[214], VA 0065DB64..0065DBC3
    dd -1, 86
    db ` function GetGroupEnemyGroupDataDistByHandle(grhandle: Integer; index: Integer): Float`
    db 0
opaque 0xcba7, 0x25cfc3, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[215], VA 0065DBC4..0065DC25
    dd -1, 88
    db ` function GetGroupEnemyGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer`
    db 0
opaque 0xcc09, 0x25d025, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[216], VA 0065DC28..0065DC8A
    dd -1, 89
    db ` function GetGroupEnemyGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer`
    db 0
opaque 0xcc6e, 0x25d08a, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[217], VA 0065DC8C..0065DCE2
    dd -1, 77
    db `procedure GroupCalcFriendGroupDataByHandle(grhandle: Integer; maxdist: Float)`
    db 0
opaque 0xccc6, 0x25d0e2, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[218], VA 0065DCE4..0065DD35
    dd -1, 72
    db ` function GetGroupCountOfFriendGroupByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xcd19, 0x25d135, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[219], VA 0065DD38..0065DD9C
    dd -1, 91
    db ` function GetGroupFriendGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[220], VA 0065DD9C..0065DDFC
    dd -1, 87
    db ` function GetGroupFriendGroupDataDistByHandle(grhandle: Integer; index: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[221], VA 0065DDFC..0065DE5E
    dd -1, 89
    db ` function GetGroupFriendGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer`
    db 0
opaque 0xce42, 0x25d25e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[222], VA 0065DE60..0065DEC3
    dd -1, 90
    db ` function GetGroupFriendGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer`
    db 0
opaque 0xcea7, 0x25d2c3, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[223], VA 0065DEC4..0065DF13
    dd -1, 70
    db `procedure SetGroupVisibleByHandle(grhandle: Integer; visible: Boolean)`
    db 0
opaque 0xcef7, 0x25d313, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[224], VA 0065DF14..0065DF5A
    dd -1, 61
    db ` function GetGroupVisibleByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0xcf3e, 0x25d35a, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[225], VA 0065DF5C..0065DFB9
    dd -1, 84
    db ` function GetGroupDirectPathToGroup(grhandle: Integer; togrhandle: Integer): Boolean`
    db 0
opaque 0xcf9d, 0x25d3b9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[226], VA 0065DFBC..0065E021
    dd -1, 92
    db ` function GetGroupFastDistanceToGroupByHandle(grhandle: Integer; togrhandle: Integer): Float`
    db 0
opaque 0xd005, 0x25d421, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[227], VA 0065E024..0065E08F
    dd -1, 98
    db ` function GetGroupFriendGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer`
    db 0
opaque 0xd073, 0x25d48f, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[228], VA 0065E090..0065E0FF
    dd -1, 102
    db ` function GetGroupFriendGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer`
    db 0
opaque 0xd0e3, 0x25d4ff, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[229], VA 0065E100..0065E17F
    dd -1, 118
    db ` function GetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; aFOV: Float): Integer`
    db 0
opaque 0xd163, 0x25d57f, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[230], VA 0065E180..0065E1D7
    dd -1, 78
    db ` function GetGroupMinDistIndexToEnemyGroupByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xd1bb, 0x25d5d7, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[231], VA 0065E1D8..0065E23D
    dd -1, 92
    db ` function GetEnemyGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer`
    db 0
opaque 0xd221, 0x25d63d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[232], VA 0065E240..0065E2A9
    dd -1, 96
    db ` function GetEnemyGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer`
    db 0
opaque 0xd28d, 0x25d6a9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[233], VA 0065E2AC..0065E325
    dd -1, 112
    db ` function GetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; afov: Float): Integer`
    db 0
opaque 0xd309, 0x25d725, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[234], VA 0065E328..0065E395
    dd -1, 100
    db ` function GetGroupBetweenCoordsHandle(grhandle: Integer; startx, startz, endx, endz: Float): Integer`
    db 0
opaque 0xd379, 0x25d795, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[235], VA 0065E398..0065E3E8
    dd -1, 71
    db ` function GetGroupMinDistToEnemyGroupByHandle(grhandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[236], VA 0065E3E8..0065E440
    dd -1, 79
    db ` function GetGroupMinDistHandleToEnemyGroupByHandle(grhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[237], VA 0065E440..0065E498
    dd -1, 79
    db ` function GetGroupMinDistIndexToFriendGroupByHandle(grhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[238], VA 0065E498..0065E4E9
    dd -1, 72
    db ` function GetGroupMinDistToFriendGroupByHandle(grhandle: Integer): Float`
    db 0
opaque 0xd4cd, 0x25d8e9, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[239], VA 0065E4EC..0065E545
    dd -1, 80
    db ` function GetGroupMinDistHandleToFriendGroupByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xd529, 0x25d945, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[240], VA 0065E548..0065E592
    dd -1, 65
    db ` function GetGroupGridChangedByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0xd576, 0x25d992, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[241], VA 0065E594..0065E5F4
    dd -1, 87
    db `procedure GroupGetCenterFirstRowByHandle(grhandle: Integer; var x: Float; var z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[242], VA 0065E5F4..0065E653
    dd -1, 86
    db `procedure GroupGetCenterLastRowByHandle(grhandle: Integer; var x: Float; var z: Float)`
    db 0
opaque 0xd637, 0x25da53, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[243], VA 0065E654..0065E6B4
    dd -1, 87
    db `procedure GroupGetCenterFirstColByHandle(grhandle: Integer; var x: Float; var z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[244], VA 0065E6B4..0065E713
    dd -1, 86
    db `procedure GroupGetCenterLastColByHandle(grhandle: Integer; var x: Float; var z: Float)`
    db 0
opaque 0xd6f7, 0x25db13, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[245], VA 0065E714..0065E776
    dd -1, 89
    db ` function GetGroupInFrontOfGroupByHandle(grhandle: Integer; togrhandle: Integer): Boolean`
    db 0
opaque 0xd75a, 0x25db76, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[246], VA 0065E778..0065E7E5
    dd -1, 100
    db ` function GetGroupFriendCountInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer`
    db 0
opaque 0xd7c9, 0x25dbe5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[247], VA 0065E7E8..0065E854
    dd -1, 99
    db ` function GetGroupEnemyCountInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[248], VA 0065E854..0065E8C8
    dd -1, 107
    db ` function GetGroupNearestFriendIndexInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[249], VA 0065E8C8..0065E93B
    dd -1, 106
    db ` function GetGroupNearestEnemyIndexInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer`
    db 0
opaque 0xd91f, 0x25dd3b, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[250], VA 0065E93C..0065E9A0
    dd -1, 91
    db ` function GetGroupNearestFriendIndexInDistByHandle(grhandle: Integer; dist: Float): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[251], VA 0065E9A0..0065EA03
    dd -1, 90
    db ` function GetGroupNearestEnemyIndexInDistByHandle(grhandle: Integer; dist: Float): Integer`
    db 0
opaque 0xd9e7, 0x25de03, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[252], VA 0065EA04..0065EA61
    dd -1, 84
    db ` function GetGroupExistFriendInDistByHandle(grhandle: Integer; dist: Float): Boolean`
    db 0
opaque 0xda45, 0x25de61, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[253], VA 0065EA64..0065EAC0
    dd -1, 83
    db ` function GetGroupExistEnemyInDistByHandle(grhandle: Integer; dist: Float): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[254], VA 0065EAC0..0065EB2D
    dd -1, 100
    db ` function GetGroupExistFriendInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Boolean`
    db 0
opaque 0xdb11, 0x25df2d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[255], VA 0065EB30..0065EB9C
    dd -1, 99
    db ` function GetGroupExistEnemyInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[256], VA 0065EB9C..0065EC00
    dd -1, 91
    db ` function GetGroupNearestEnemyIndexInFrontByHandle(grhandle: Integer; dist: Float): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[257], VA 0065EC00..0065EC4C
    dd -1, 67
    db `procedure SetGroupHDefragHoleMode(grhandle: Integer; mode: Boolean)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[258], VA 0065EC4C..0065EC98
    dd -1, 67
    db `procedure SetGroupVDefragHoleMode(grhandle: Integer; mode: Boolean)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[259], VA 0065EC98..0065ECE7
    dd -1, 70
    db `procedure SetGroupHDefragBalanceMode(grhandle: Integer; mode: Boolean)`
    db 0
opaque 0xdccb, 0x25e0e7, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[260], VA 0065ECE8..0065ED37
    dd -1, 70
    db `procedure SetGroupVDefragBalanceMode(grhandle: Integer; mode: Boolean)`
    db 0
opaque 0xdd1b, 0x25e137, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[261], VA 0065ED38..0065ED95
    dd -1, 84
    db `procedure GetGroupDefragHoleModes(grhandle: Integer; var h: Boolean; var v: Boolean)`
    db 0
opaque 0xdd79, 0x25e195, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[262], VA 0065ED98..0065EDF8
    dd -1, 87
    db `procedure GetGroupDefragBalanceModes(grhandle: Integer; var h: Boolean; var v: Boolean)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[263], VA 0065EDF8..0065EE40
    dd -1, 63
    db ` function GetGroupMaxHoleHorizontal(grhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[264], VA 0065EE40..0065EE86
    dd -1, 61
    db ` function GetGroupMaxHoleVertical(grhandle: Integer): Integer`
    db 0
opaque 0xde6a, 0x25e286, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[265], VA 0065EE88..0065EED5
    dd -1, 68
    db ` function GetGroupMaxUnbalanceHorizontal(grhandle: Integer): Integer`
    db 0
opaque 0xdeb9, 0x25e2d5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[266], VA 0065EED8..0065EF23
    dd -1, 66
    db ` function GetGroupMaxUnbalanceVertical(grhandle: Integer): Integer`
    db 0
opaque 0xdf07, 0x25e323, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[267], VA 0065EF24..0065EFB0
    dd -1, 131
    db `procedure GetGroupEvadeFromGroupByHandle(grhandle: Integer; fromgrhandle: Integer; maxevadedist: Float; var x: Float; var z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[268], VA 0065EFB0..0065EFFB
    dd -1, 66
    db ` function GetGroupAdditingModeByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0xdfdf, 0x25e3fb, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[269], VA 0065EFFC..0065F055
    dd -1, 80
    db `procedure SetGroupAdditingModeByHandle(grhandle: Integer; additingmode: Boolean)`
    db 0
opaque 0xe039, 0x25e455, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[270], VA 0065F058..0065F0BE
    dd -1, 93
    db ` function GetGroupNearestEnemyIndexInMyFrontByHandle(grhandle: Integer; dist: Float): Integer`
    db 0
opaque 0xe0a2, 0x25e4be, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[271], VA 0065F0C0..0065F146
    dd -1, 125
    db `procedure GetGroupComeToGroupByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Float; var x: Float; var z: Float)`
    db 0
opaque 0xe12a, 0x25e546, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[272], VA 0065F148..0065F1D4
    dd -1, 131
    db `procedure GetGroupComeToGroupNoTestByHandle(grhandle: Integer; togrhandle: Integer; maxcomedist: Float; var x: Float; var z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[273], VA 0065F1D4..0065F21D
    dd -1, 64
    db ` function GetGroupCCDirToPosByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0xe201, 0x25e61d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[274], VA 0065F220..0065F275
    dd -1, 76
    db `procedure SetGroupCCDirToPosByHandle(grhandle: Integer; ccdirtopos: Boolean)`
    db 0
opaque 0xe259, 0x25e675, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[275], VA 0065F278..0065F2CF
    dd -1, 78
    db ` function GetGroupMovementGameObjectsCountByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xe2b3, 0x25e6cf, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[276], VA 0065F2D0..0065F31E
    dd -1, 69
    db ` function GetGroupPositionChangedByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0xe302, 0x25e71e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[277], VA 0065F320..0065F38F
    dd -1, 102
    db `procedure GetGroupCenterDirectionByHandle(grhandle: Integer; var x: Float; var y: Float; var z: Float)`
    db 0
opaque 0xe373, 0x25e78f, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[278], VA 0065F390..0065F3E5
    dd -1, 76
    db `procedure SetGroupTagControlByHandle(grhandle: Integer; tagcontrol: Integer)`
    db 0
opaque 0xe3c9, 0x25e7e5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[279], VA 0065F3E8..0065F431
    dd -1, 64
    db ` function GetGroupTagControlByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xe415, 0x25e831, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[280], VA 0065F434..0065F47C
    dd -1, 63
    db ` function GetGroupArmyIndexByHandle(grhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[281], VA 0065F47C..0065F4C2
    dd -1, 61
    db `procedure SetGroupCancelCollectingByHandle(grhandle: Integer)`
    db 0
opaque 0xe4a6, 0x25e8c2, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[282], VA 0065F4C4..0065F52C
    dd -1, 95
    db `procedure SetGroupOnStateCollectingPointReachedByHandle(grhandle: Integer; const state: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[283], VA 0065F52C..0065F584
    dd -1, 79
    db `procedure SetGroupStretchBrushMatName(grhandle: Integer; const matname: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[284], VA 0065F584..0065F5CD
    dd -1, 64
    db ` function GetGroupStretchBrushMatName(grhandle: Integer): String`
    db 0
opaque 0xe5b1, 0x25e9cd, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[285], VA 0065F5D0..0065F658
    dd -1, 127
    db ` function GetGroupDirectVisibleGroupByHandle(grhandle1: Integer; grhandle2: Integer; offset: Float; priority: integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[286], VA 0065F658..0065F6C7
    dd -1, 102
    db ` function GetGroupCheckLineToGroup(grhandle1: Integer; grhandle2: Integer; priority: integer): Boolean`
    db 0
opaque 0xe6ab, 0x25eac7, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[287], VA 0065F6C8..0065F71E
    dd -1, 77
    db `procedure SetGroupFlagmanHandleByHandle(grhandle: Integer; gohandle: Integer)`
    db 0
opaque 0xe702, 0x25eb1e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[288], VA 0065F720..0065F76C
    dd -1, 67
    db ` function GetGroupFlagmanHandleByHandle(grhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[289], VA 0065F76C..0065F7C3
    dd -1, 78
    db `procedure GetGroupsListInArea(x: Float; y: Float; width: Float; height: Float)`
    db 0
opaque 0xe7a7, 0x25ebc3, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[290], VA 0065F7C4..0065F7F2
    dd -1, 37
    db ` function GetGroupsListCount: Integer`
    db 0
opaque 0xe7d6, 0x25ebf2, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[291], VA 0065F7F4..0065F840
    dd -1, 67
    db ` function GetGroupsListGroupHandleByIndex(aindex: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[292], VA 0065F840..0065F88D
    dd -1, 68
    db ` function GetGroupIntersectionKoefByHandle(grhandle: Integer): Float`
    db 0
opaque 0xe871, 0x25ec8d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[293], VA 0065F890..0065F8E4
    dd -1, 75
    db `procedure SetGroupIntersectionKoefByHandle(grhandle: Integer; akoef: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[294], VA 0065F8E4..0065F942
    dd -1, 85
    db `procedure GroupExecuteStateForCirclesByHandle(grhandle: Integer; const state: String)`
    db 0
opaque 0xe926, 0x25ed42, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[295], VA 0065F944..0065F991
    dd -1, 68
    db `procedure SetGroupExtPointsBuild(grhandle: Integer; avalue: Boolean)`
    db 0
opaque 0xe975, 0x25ed91, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[296], VA 0065F994..0065F9E1
    dd -1, 68
    db `procedure SetGroupExtPointsMinDist(grhandle: Integer; avalue: Float)`
    db 0
opaque 0xe9c5, 0x25ede1, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[297], VA 0065F9E4..0065FA31
    dd -1, 68
    db `procedure SetGroupExtPointsMaxDist(grhandle: Integer; avalue: Float)`
    db 0
opaque 0xea15, 0x25ee31, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[298], VA 0065FA34..0065FA7F
    dd -1, 66
    db `procedure SetGroupExtPointsAngle(grhandle: Integer; avalue: Float)`
    db 0
opaque 0xea63, 0x25ee7f, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[299], VA 0065FA80..0065FAC5
    dd -1, 60
    db `function GetGroupExtPointsBuild(grhandle: Integer): Boolean)`
    db 0
opaque 0xeaa9, 0x25eec5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[300], VA 0065FAC8..0065FB0D
    dd -1, 60
    db `function GetGroupExtPointsMinDist(grhandle: Integer): Float)`
    db 0
opaque 0xeaf1, 0x25ef0d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[301], VA 0065FB10..0065FB55
    dd -1, 60
    db `function GetGroupExtPointsMaxDist(grhandle: Integer): Float)`
    db 0
opaque 0xeb39, 0x25ef55, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[302], VA 0065FB58..0065FB9B
    dd -1, 58
    db `function GetGroupExtPointsAngle(grhandle: Integer): Float)`
    db 0
opaque 0xeb7f, 0x25ef9b, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[303], VA 0065FB9C..0065FBE8
    dd -1, 67
    db ` function GetGroupStretchBrushTrackMode(grhandle: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[304], VA 0065FBE8..0065FC23
    dd -1, 50
    db `procedure GroupAddTrackPosition(grhandle: Integer)`
    db 0
opaque 0xec07, 0x25f023, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[305], VA 0065FC24..0065FC61
    dd -1, 52
    db `procedure GroupClearTrackPosition(grhandle: Integer)`
    db 0
opaque 0xec45, 0x25f061, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[306], VA 0065FC64..0065FCD3
    dd -1, 102
    db ` function GroupGetTrackPositionByIndex(grhandle: Integer; aindex: Integer; var ax, az: Float): Boolean`
    db 0
opaque 0xecb7, 0x25f0d3, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[307], VA 0065FCD4..0065FD40
    dd -1, 99
    db ` function GroupGetTrackAngleByIndex(grhandle: Integer; aindex: Integer; var aangle: Float): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[308], VA 0065FD40..0065FDAC
    dd -1, 99
    db ` function GroupGetTrackColsByIndex(grhandle: Integer; aindex: Integer; var acols: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[309], VA 0065FDAC..0065FDF5
    dd -1, 64
    db ` function GroupGetTrackPositionCount(grhandle: Integer): Integer`
    db 0
opaque 0xedd9, 0x25f1f5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[310], VA 0065FDF8..0065FE46
    dd -1, 69
    db `procedure GroupDeleteTrackByIndex(grhandle: Integer; aindex: Integer)`
    db 0
opaque 0xee2a, 0x25f246, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[311], VA 0065FE48..0065FE8A
    dd -1, 57
    db ` function GetGroupIsTrackMode(grhandle: Integer): Boolean`
    db 0
opaque 0xee6e, 0x25f28a, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[312], VA 0065FE8C..0065FF03
    dd -1, 110
    db `procedure GetGroupTrackTargetProp(grhandle: Integer; var ax, az: Float; var aangle: Float; var acols: Integer)`
    db 0
opaque 0xeee7, 0x25f303, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[313], VA 0065FF04..0065FF71
    dd -1, 100
    db `procedure GetGroupRetreatVector(grhandle: Integer; radius, retreatdistance: Float; var x,y,z: Float)`
    db 0
opaque 0xef55, 0x25f371, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[314], VA 0065FF74..0065FFAA
    dd -1, 45
    db `procedure GroupRebuildCmds(grhandle: Integer)`
    db 0
opaque 0xef8e, 0x25f3aa, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[315], VA 0065FFAC..0065FFEE
    dd -1, 57
    db ` function GetGroupActionsCount(grhandle: Integer):Integer`
    db 0
opaque 0xefd2, 0x25f3ee, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[316], VA 0065FFF0..00660040
    dd -1, 71
    db `procedure GroupActionRemoveByIndex(grhandle: Integer; aaction: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[317], VA 00660040..00660077
    dd -1, 46
    db `procedure GroupActionsClear(grhandle: Integer)`
    db 0
opaque 0xf05b, 0x25f477, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[318], VA 00660078..006600E5
    dd -1, 100
    db ` function GetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: String):String`
    db 0
opaque 0xf0c9, 0x25f4e5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[319], VA 006600E8..00660159
    dd -1, 104
    db ` function GetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: String):Integer`
    db 0
opaque 0xf13d, 0x25f559, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[320], VA 0066015C..006601CE
    dd -1, 105
    db ` function GetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: String):Boolean`
    db 0
opaque 0xf1b2, 0x25f5ce, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[321], VA 006601D0..00660241
    dd -1, 104
    db ` function GetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: String):Float`
    db 0
opaque 0xf225, 0x25f641, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[322], VA 00660244..006602BA
    dd -1, 109
    db `procedure SetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :String)`
    db 0
opaque 0xf29e, 0x25f6ba, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[323], VA 006602BC..00660336
    dd -1, 113
    db `procedure SetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Integer)`
    db 0
opaque 0xf31a, 0x25f736, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[324], VA 00660338..006603B3
    dd -1, 114
    db `procedure SetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Boolean)`
    db 0
opaque 0xf397, 0x25f7b3, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[325], VA 006603B4..0066042E
    dd -1, 113
    db `procedure SetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Float)`
    db 0
opaque 0xf412, 0x25f82e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[326], VA 00660430..00660475
    dd -1, 60
    db ` function GetGroupEndPointsCount(grhandle: Integer): Integer`
    db 0
opaque 0xf459, 0x25f875, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[327], VA 00660478..006604D3
    dd -1, 82
    db `procedure SetGroupAlignmentToFlagmanByHandle(grhandle: Integer; aenabled: Boolean)`
    db 0
opaque 0xf4b7, 0x25f8d3, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[328], VA 006604D4..00660525
    dd -1, 72
    db ` function GetGroupAlignmentToFlagmanByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0xf509, 0x25f925, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[329], VA 00660528..00660591
    dd -1, 96
    db ` function GetGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Float): Boolean`
    db 0
opaque 0xf575, 0x25f991, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[330], VA 00660594..006605F5
    dd -1, 88
    db `procedure CalcGroupUnitsMinMaxDistanceByHandle(grhandle: Integer; var amin, amax: Float)`
    db 0
opaque 0xf5d9, 0x25f9f5, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[331], VA 006605F8..0066064E
    dd -1, 77
    db `procedure SetGroupCollectingIndexByHandle(grhandle: Integer; aindex: Integer)`
    db 0
opaque 0xf632, 0x25fa4e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[332], VA 00660650..0066069E
    dd -1, 69
    db ` function GetGroupCollectingIndexByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xf682, 0x25fa9e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[333], VA 006606A0..006606EF
    dd -1, 70
    db `procedure GroupResetLastTimeFastCalcCentralPosition(grhandle: Integer)`
    db 0
opaque 0xf6d3, 0x25faef, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[334], VA 006606F0..00660737
    dd -1, 62
    db `procedure GroupCalcCentralDirectionByHandle(grhandle: Integer)`
    db 0
opaque 0xf71b, 0x25fb37, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[335], VA 00660738..00660782
    dd -1, 65
    db `procedure GroupCalcCentralPositionAndDirection(grhandle: Integer)`
    db 0
opaque 0xf766, 0x25fb82, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[336], VA 00660784..006607D1
    dd -1, 68
    db ` function GetGroupControlModeIntByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xf7b5, 0x25fbd1, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[337], VA 006607D4..00660827
    dd -1, 74
    db ` function GetGroupBVRayCastIntersectedByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xf80b, 0x25fc27, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[338], VA 00660828..0066087B
    dd -1, 74
    db ` function GetGroupDelayExecuteStateNameByHandle(grhandle: Integer): String`
    db 0
opaque 0xf85f, 0x25fc7b, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[339], VA 0066087C..006608E3
    dd -1, 94
    db `procedure GroupDelayExecuteStateByHandle(grhandle: Integer; const state: String; ftime: Float)`
    db 0
opaque 0xf8c7, 0x25fce3, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[340], VA 006608E4..0066092E
    dd -1, 65
    db `procedure GroupCancelDelayExecuteStateByHandle(grhandle: Integer)`
    db 0
opaque 0xf912, 0x25fd2e, 0x2
; Script API declaration C3ScriptObjects.RegisterGroups[341], VA 00660930..0066098C
    dd -1, 83
    db `procedure DoGroupProcLogic0(grhandle, grattackhandle: Integer; const state: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[342], VA 0066098C..006609E1
    dd -1, 76
    db `procedure GroupSetStaticGridByHandle(grhandle: Integer; staticgrid: Boolean)`
    db 0
opaque 0xf9c5, 0x25fde1, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[343], VA 006609E4..00660A2D
    dd -1, 64
    db ` function GroupGetStaticGridByHandle(grhandle: Integer): Boolean`
    db 0
opaque 0xfa11, 0x25fe2d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[344], VA 00660A30..00660A6F
    dd -1, 54
    db `procedure GroupWidthReflectByHandle(grhandle: Integer)`
    db 0
opaque 0xfa53, 0x25fe6f, 0x1
; Script API declaration C3ScriptObjects.RegisterGroups[345], VA 00660A70..00660AB0
    dd -1, 55
    db `procedure GroupHeightReflectByHandle(grhandle: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterGroups[346], VA 00660AB0..00660AF1
    dd -1, 56
    db ` function GetGroupIDByHandle(grhandle: Integer): Integer`
    db 0
opaque 0xfad5, 0x25fef1, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[347], VA 00660AF4..00660B4D
    dd -1, 80
    db `procedure GroupGameObjectsGridInitialize(grhandle: Integer; rows, cols: Integer)`
    db 0
opaque 0xfb31, 0x25ff4d, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[348], VA 00660B50..00660BA1
    dd -1, 72
    db `procedure SetGroupNoRebuildCmdsByHandle(grhandle: Integer; val: Boolean)`
    db 0
opaque 0xfb85, 0x25ffa1, 0x3
; Script API declaration C3ScriptObjects.RegisterGroups[349], VA 00660BA4..00660BF0
    dd -1, 67
    db ` function GetGroupNoRebuildCmdsByHandle(grhandle: Integer): Boolean`
    db 0
c3_at 0xfbd4, 1, push ebp ; VA=00660BF0
c3_at 0xfbd5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660BF1
c3_at 0xfbd7, 5, call near 0x705944 ; VA=00660BF3
c3_at 0xfbdc, 3, mov edx, dword [byte ebp + 8] ; VA=00660BF8
c3_at 0xfbdf, 5, call near 0x7060d8 ; VA=00660BFB
c3_at 0xfbe4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660C00
c3_at 0xfbe6, 2, je short 0x660c09 ; VA=00660C02
c3_at 0xfbe8, 3, mov al, byte [byte eax + 0x30] ; VA=00660C04
c3_at 0xfbeb, 2, jmp short 0x660c0b ; VA=00660C07
c3_at 0xfbed, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660C09
c3_at 0xfbef, 1, pop ebp ; VA=00660C0B
c3_at 0xfbf0, 3, ret 4 ; VA=00660C0C
opaque 0xfbf3, 0x26000f, 0x1
c3_at 0xfbf4, 1, push ebp ; VA=00660C10
c3_at 0xfbf5, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660C11
c3_at 0xfbf7, 5, call near 0x705944 ; VA=00660C13
c3_at 0xfbfc, 3, mov edx, dword [byte ebp + 8] ; VA=00660C18
c3_at 0xfbff, 5, call near 0x7060d8 ; VA=00660C1B
c3_at 0xfc04, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660C20
c3_at 0xfc06, 2, je short 0x660c2a ; VA=00660C22
c3_at 0xfc08, 3, mov dl, byte [byte ebp + 0xc] ; VA=00660C24
c3_at 0xfc0b, 3, mov byte [byte eax + 0x30], dl ; VA=00660C27
c3_at 0xfc0e, 1, pop ebp ; VA=00660C2A
c3_at 0xfc0f, 3, ret 8 ; VA=00660C2B
opaque 0xfc12, 0x26002e, 0x2
c3_at 0xfc14, 1, push ebp ; VA=00660C30
c3_at 0xfc15, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660C31
c3_at 0xfc17, 1, push ebx ; VA=00660C33
c3_at 0xfc18, 1, push esi ; VA=00660C34
c3_at 0xfc19, 3, mov esi, dword [byte ebp + 8] ; VA=00660C35
c3_at 0xfc1c, 5, call near 0x705944 ; VA=00660C38
c3_at 0xfc21, 3, mov edx, dword [byte ebp + 0xc] ; VA=00660C3D
c3_at 0xfc24, 5, call near 0x7060d8 ; VA=00660C40
c3_at 0xfc29, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00660C45
c3_at 0xfc2b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00660C47
c3_at 0xfc2d, 2, je short 0x660c57 ; VA=00660C49
c3_at 0xfc2f, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00660C4B
c3_at 0xfc31, 3, mov eax, dword [byte ebx + 0x18] ; VA=00660C4D
c3_at 0xfc34, 5, call near 0x863b2c ; VA=00660C50
c3_at 0xfc39, 2, jmp short 0x660c5e ; VA=00660C55
c3_at 0xfc3b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00660C57
c3_at 0xfc3d, 5, call near 0x405400 ; VA=00660C59
c3_at 0xfc42, 1, pop esi ; VA=00660C5E
c3_at 0xfc43, 1, pop ebx ; VA=00660C5F
c3_at 0xfc44, 1, pop ebp ; VA=00660C60
c3_at 0xfc45, 3, ret 8 ; VA=00660C61
c3_at 0xfc48, 1, push ebp ; VA=00660C64
c3_at 0xfc49, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660C65
c3_at 0xfc4b, 5, call near 0x705944 ; VA=00660C67
c3_at 0xfc50, 3, mov edx, dword [byte ebp + 8] ; VA=00660C6C
c3_at 0xfc53, 5, call near 0x7060d8 ; VA=00660C6F
c3_at 0xfc58, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660C74
c3_at 0xfc5a, 2, je short 0x660c83 ; VA=00660C76
c3_at 0xfc5c, 3, mov edx, dword [byte ebp + 0xc] ; VA=00660C78
c3_at 0xfc5f, 3, mov eax, dword [byte eax + 0x18] ; VA=00660C7B
c3_at 0xfc62, 5, call near 0x863a38 ; VA=00660C7E
c3_at 0xfc67, 1, pop ebp ; VA=00660C83
c3_at 0xfc68, 3, ret 8 ; VA=00660C84
opaque 0xfc6b, 0x260087, 0x1
c3_at 0xfc6c, 1, push ebp ; VA=00660C88
c3_at 0xfc6d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660C89
c3_at 0xfc6f, 1, push ebx ; VA=00660C8B
c3_at 0xfc70, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00660C8C
c3_at 0xfc72, 5, call near 0x705944 ; VA=00660C8E
c3_at 0xfc77, 5, call near 0x705dbc ; VA=00660C93
c3_at 0xfc7c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660C98
c3_at 0xfc7e, 2, je short 0x660cb0 ; VA=00660C9A
c3_at 0xfc80, 5, call near 0x705944 ; VA=00660C9C
c3_at 0xfc85, 5, call near 0x705dbc ; VA=00660CA1
c3_at 0xfc8a, 3, mov edx, dword [byte ebp + 8] ; VA=00660CA6
c3_at 0xfc8d, 5, call near 0x78f90c ; VA=00660CA9
c3_at 0xfc92, 2, jmp short 0x660cb2 ; VA=00660CAE
c3_at 0xfc94, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660CB0
c3_at 0xfc96, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660CB2
c3_at 0xfc98, 2, je short 0x660cd1 ; VA=00660CB4
c3_at 0xfc9a, 5, call near 0x78ee04 ; VA=00660CB6
c3_at 0xfc9f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00660CBB
c3_at 0xfca1, 3, lea eax, [byte ebx + 0xc] ; VA=00660CBD
c3_at 0xfca4, 3, mov edx, dword [byte ebp + 0xc] ; VA=00660CC0
c3_at 0xfca7, 5, call near 0x405454 ; VA=00660CC3
c3_at 0xfcac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00660CC8
c3_at 0xfcae, 5, call near 0x7b03c0 ; VA=00660CCA
c3_at 0xfcb3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00660CCF
c3_at 0xfcb5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00660CD1
c3_at 0xfcb7, 1, pop ebx ; VA=00660CD3
c3_at 0xfcb8, 1, pop ebp ; VA=00660CD4
c3_at 0xfcb9, 3, ret 8 ; VA=00660CD5
c3_at 0xfcbc, 1, push ebp ; VA=00660CD8
c3_at 0xfcbd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660CD9
c3_at 0xfcbf, 1, push ebx ; VA=00660CDB
c3_at 0xfcc0, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00660CDC
c3_at 0xfcc2, 5, call near 0x705944 ; VA=00660CDE
c3_at 0xfcc7, 3, mov edx, dword [byte ebp + 8] ; VA=00660CE3
c3_at 0xfcca, 5, call near 0x706180 ; VA=00660CE6
c3_at 0xfccf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660CEB
c3_at 0xfcd1, 2, je short 0x660d0a ; VA=00660CED
c3_at 0xfcd3, 5, call near 0x78ee04 ; VA=00660CEF
c3_at 0xfcd8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00660CF4
c3_at 0xfcda, 3, lea eax, [byte ebx + 0xc] ; VA=00660CF6
c3_at 0xfcdd, 3, mov edx, dword [byte ebp + 0xc] ; VA=00660CF9
c3_at 0xfce0, 5, call near 0x405454 ; VA=00660CFC
c3_at 0xfce5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00660D01
c3_at 0xfce7, 5, call near 0x7b03c0 ; VA=00660D03
c3_at 0xfcec, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00660D08
c3_at 0xfcee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00660D0A
c3_at 0xfcf0, 1, pop ebx ; VA=00660D0C
c3_at 0xfcf1, 1, pop ebp ; VA=00660D0D
c3_at 0xfcf2, 3, ret 8 ; VA=00660D0E
opaque 0xfcf5, 0x260111, 0x3
c3_at 0xfcf8, 1, push ebp ; VA=00660D14
c3_at 0xfcf9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660D15
c3_at 0xfcfb, 1, push ebx ; VA=00660D17
c3_at 0xfcfc, 5, call near 0x705944 ; VA=00660D18
c3_at 0xfd01, 3, mov edx, dword [byte ebp + 8] ; VA=00660D1D
c3_at 0xfd04, 5, call near 0x7060d8 ; VA=00660D20
c3_at 0xfd09, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00660D25
c3_at 0xfd0b, 5, call near 0x705944 ; VA=00660D27
c3_at 0xfd10, 3, mov edx, dword [byte ebp + 0xc] ; VA=00660D2C
c3_at 0xfd13, 5, call near 0x706090 ; VA=00660D2F
c3_at 0xfd18, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00660D34
c3_at 0xfd1a, 2, je short 0x660d45 ; VA=00660D36
c3_at 0xfd1c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660D38
c3_at 0xfd1e, 2, je short 0x660d45 ; VA=00660D3A
c3_at 0xfd20, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00660D3C
c3_at 0xfd22, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00660D3E
c3_at 0xfd24, 5, call near 0x7b1d74 ; VA=00660D40
c3_at 0xfd29, 1, pop ebx ; VA=00660D45
c3_at 0xfd2a, 1, pop ebp ; VA=00660D46
c3_at 0xfd2b, 3, ret 8 ; VA=00660D47
opaque 0xfd2e, 0x26014a, 0x2
c3_at 0xfd30, 1, push ebp ; VA=00660D4C
c3_at 0xfd31, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660D4D
c3_at 0xfd33, 1, push ebx ; VA=00660D4F
c3_at 0xfd34, 5, call near 0x705944 ; VA=00660D50
c3_at 0xfd39, 3, mov edx, dword [byte ebp + 8] ; VA=00660D55
c3_at 0xfd3c, 5, call near 0x7060d8 ; VA=00660D58
c3_at 0xfd41, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00660D5D
c3_at 0xfd43, 5, call near 0x705944 ; VA=00660D5F
c3_at 0xfd48, 3, mov edx, dword [byte ebp + 0xc] ; VA=00660D64
c3_at 0xfd4b, 5, call near 0x706090 ; VA=00660D67
c3_at 0xfd50, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00660D6C
c3_at 0xfd52, 2, je short 0x660d7d ; VA=00660D6E
c3_at 0xfd54, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660D70
c3_at 0xfd56, 2, je short 0x660d7d ; VA=00660D72
c3_at 0xfd58, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00660D74
c3_at 0xfd5a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00660D76
c3_at 0xfd5c, 5, call near 0x7b1ed0 ; VA=00660D78
c3_at 0xfd61, 1, pop ebx ; VA=00660D7D
c3_at 0xfd62, 1, pop ebp ; VA=00660D7E
c3_at 0xfd63, 3, ret 8 ; VA=00660D7F
opaque 0xfd66, 0x260182, 0x2
c3_at 0xfd68, 1, push ebp ; VA=00660D84
c3_at 0xfd69, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660D85
c3_at 0xfd6b, 5, call near 0x705944 ; VA=00660D87
c3_at 0xfd70, 3, mov edx, dword [byte ebp + 8] ; VA=00660D8C
c3_at 0xfd73, 5, call near 0x7060d8 ; VA=00660D8F
c3_at 0xfd78, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660D94
c3_at 0xfd7a, 2, je short 0x660d9d ; VA=00660D96
c3_at 0xfd7c, 5, call near 0x7b1f20 ; VA=00660D98
c3_at 0xfd81, 1, pop ebp ; VA=00660D9D
c3_at 0xfd82, 3, ret 4 ; VA=00660D9E
opaque 0xfd85, 0x2601a1, 0x3
c3_at 0xfd88, 1, push ebp ; VA=00660DA4
c3_at 0xfd89, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660DA5
c3_at 0xfd8b, 5, call near 0x705944 ; VA=00660DA7
c3_at 0xfd90, 3, mov edx, dword [byte ebp + 8] ; VA=00660DAC
c3_at 0xfd93, 5, call near 0x7060d8 ; VA=00660DAF
c3_at 0xfd98, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660DB4
c3_at 0xfd9a, 2, je short 0x660dbf ; VA=00660DB6
c3_at 0xfd9c, 5, call near 0x7b1f4c ; VA=00660DB8
c3_at 0xfda1, 2, jmp short 0x660dc1 ; VA=00660DBD
c3_at 0xfda3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660DBF
c3_at 0xfda5, 1, pop ebp ; VA=00660DC1
c3_at 0xfda6, 3, ret 4 ; VA=00660DC2
opaque 0xfda9, 0x2601c5, 0x3
c3_at 0xfdac, 1, push ebp ; VA=00660DC8
c3_at 0xfdad, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660DC9
c3_at 0xfdaf, 5, call near 0x705944 ; VA=00660DCB
c3_at 0xfdb4, 3, mov edx, dword [byte ebp + 8] ; VA=00660DD0
c3_at 0xfdb7, 5, call near 0x7060d8 ; VA=00660DD3
c3_at 0xfdbc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660DD8
c3_at 0xfdbe, 2, je short 0x660de6 ; VA=00660DDA
c3_at 0xfdc0, 3, mov edx, dword [byte ebp + 0xc] ; VA=00660DDC
c3_at 0xfdc3, 5, call near 0x7b1d58 ; VA=00660DDF
c3_at 0xfdc8, 2, jmp short 0x660de8 ; VA=00660DE4
c3_at 0xfdca, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660DE6
c3_at 0xfdcc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660DE8
c3_at 0xfdce, 2, jne short 0x660dee ; VA=00660DEA
c3_at 0xfdd0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660DEC
c3_at 0xfdd2, 1, pop ebp ; VA=00660DEE
c3_at 0xfdd3, 3, ret 8 ; VA=00660DEF
opaque 0xfdd6, 0x2601f2, 0x2
c3_at 0xfdd8, 1, push ebp ; VA=00660DF4
c3_at 0xfdd9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660DF5
c3_at 0xfddb, 5, call near 0x705944 ; VA=00660DF7
c3_at 0xfde0, 3, mov edx, dword [byte ebp + 8] ; VA=00660DFC
c3_at 0xfde3, 5, call near 0x7060d8 ; VA=00660DFF
c3_at 0xfde8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660E04
c3_at 0xfdea, 2, je short 0x660e0f ; VA=00660E06
c3_at 0xfdec, 2, mov dl, strict byte 1 ; VA=00660E08
c3_at 0xfdee, 2, mov ecx, dword [eax] ; VA=00660E0A
c3_at 0xfdf0, 3, call dword [byte ecx - 4] ; VA=00660E0C
c3_at 0xfdf3, 1, pop ebp ; VA=00660E0F
c3_at 0xfdf4, 3, ret 4 ; VA=00660E10
opaque 0xfdf7, 0x260213, 0x1
c3_at 0xfdf8, 1, push ebp ; VA=00660E14
c3_at 0xfdf9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660E15
c3_at 0xfdfb, 5, call near 0x705944 ; VA=00660E17
c3_at 0xfe00, 5, call near 0x705dbc ; VA=00660E1C
c3_at 0xfe05, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660E21
c3_at 0xfe07, 2, je short 0x660e39 ; VA=00660E23
c3_at 0xfe09, 5, call near 0x705944 ; VA=00660E25
c3_at 0xfe0e, 5, call near 0x705dbc ; VA=00660E2A
c3_at 0xfe13, 3, mov edx, dword [byte ebp + 8] ; VA=00660E2F
c3_at 0xfe16, 5, call near 0x78f90c ; VA=00660E32
c3_at 0xfe1b, 2, jmp short 0x660e3b ; VA=00660E37
c3_at 0xfe1d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660E39
c3_at 0xfe1f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660E3B
c3_at 0xfe21, 2, je short 0x660e49 ; VA=00660E3D
c3_at 0xfe23, 3, mov eax, dword [byte eax + 0x30] ; VA=00660E3F
c3_at 0xfe26, 5, call near 0x425ddc ; VA=00660E42
c3_at 0xfe2b, 2, jmp short 0x660e4b ; VA=00660E47
c3_at 0xfe2d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660E49
c3_at 0xfe2f, 1, pop ebp ; VA=00660E4B
c3_at 0xfe30, 3, ret 4 ; VA=00660E4C
opaque 0xfe33, 0x26024f, 0x1
c3_at 0xfe34, 1, push ebp ; VA=00660E50
c3_at 0xfe35, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660E51
c3_at 0xfe37, 5, call near 0x705944 ; VA=00660E53
c3_at 0xfe3c, 5, call near 0x705dbc ; VA=00660E58
c3_at 0xfe41, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660E5D
c3_at 0xfe43, 2, je short 0x660e70 ; VA=00660E5F
c3_at 0xfe45, 5, call near 0x705944 ; VA=00660E61
c3_at 0xfe4a, 3, mov edx, dword [byte ebp + 8] ; VA=00660E66
c3_at 0xfe4d, 5, call near 0x706180 ; VA=00660E69
c3_at 0xfe52, 2, jmp short 0x660e72 ; VA=00660E6E
c3_at 0xfe54, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660E70
c3_at 0xfe56, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660E72
c3_at 0xfe58, 2, je short 0x660e80 ; VA=00660E74
c3_at 0xfe5a, 3, mov eax, dword [byte eax + 0x30] ; VA=00660E76
c3_at 0xfe5d, 5, call near 0x425ddc ; VA=00660E79
c3_at 0xfe62, 2, jmp short 0x660e82 ; VA=00660E7E
c3_at 0xfe64, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660E80
c3_at 0xfe66, 1, pop ebp ; VA=00660E82
c3_at 0xfe67, 3, ret 4 ; VA=00660E83
opaque 0xfe6a, 0x260286, 0x2
c3_at 0xfe6c, 1, push ebp ; VA=00660E88
c3_at 0xfe6d, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660E89
c3_at 0xfe6f, 1, push ebx ; VA=00660E8B
c3_at 0xfe70, 1, push esi ; VA=00660E8C
c3_at 0xfe71, 3, mov esi, dword [byte ebp + 8] ; VA=00660E8D
c3_at 0xfe74, 5, call near 0x705944 ; VA=00660E90
c3_at 0xfe79, 5, call near 0x705dbc ; VA=00660E95
c3_at 0xfe7e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660E9A
c3_at 0xfe80, 2, je short 0x660eb2 ; VA=00660E9C
c3_at 0xfe82, 5, call near 0x705944 ; VA=00660E9E
c3_at 0xfe87, 5, call near 0x705dbc ; VA=00660EA3
c3_at 0xfe8c, 3, mov edx, dword [byte ebp + 0xc] ; VA=00660EA8
c3_at 0xfe8f, 5, call near 0x78f90c ; VA=00660EAB
c3_at 0xfe94, 2, jmp short 0x660eb4 ; VA=00660EB0
c3_at 0xfe96, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660EB2
c3_at 0xfe98, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660EB4
c3_at 0xfe9a, 2, je short 0x660ec7 ; VA=00660EB6
c3_at 0xfe9c, 3, mov edx, dword [byte ebp + 0x10] ; VA=00660EB8
c3_at 0xfe9f, 3, mov eax, dword [byte eax + 0x30] ; VA=00660EBB
c3_at 0xfea2, 5, call near 0x7c00f0 ; VA=00660EBE
c3_at 0xfea7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00660EC3
c3_at 0xfea9, 2, jmp short 0x660ec9 ; VA=00660EC5
c3_at 0xfeab, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00660EC7
c3_at 0xfead, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00660EC9
c3_at 0xfeaf, 2, je short 0x660ed9 ; VA=00660ECB
c3_at 0xfeb1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00660ECD
c3_at 0xfeb3, 3, mov edx, dword [byte ebx + 0xc] ; VA=00660ECF
c3_at 0xfeb6, 5, call near 0x405454 ; VA=00660ED2
c3_at 0xfebb, 2, jmp short 0x660ee0 ; VA=00660ED7
c3_at 0xfebd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00660ED9
c3_at 0xfebf, 5, call near 0x405400 ; VA=00660EDB
c3_at 0xfec4, 1, pop esi ; VA=00660EE0
c3_at 0xfec5, 1, pop ebx ; VA=00660EE1
c3_at 0xfec6, 1, pop ebp ; VA=00660EE2
c3_at 0xfec7, 3, ret 0xc ; VA=00660EE3
opaque 0xfeca, 0x2602e6, 0x2
c3_at 0xfecc, 1, push ebp ; VA=00660EE8
c3_at 0xfecd, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660EE9
c3_at 0xfecf, 5, call near 0x705944 ; VA=00660EEB
c3_at 0xfed4, 5, call near 0x705dbc ; VA=00660EF0
c3_at 0xfed9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660EF5
c3_at 0xfedb, 2, je short 0x660f0d ; VA=00660EF7
c3_at 0xfedd, 5, call near 0x705944 ; VA=00660EF9
c3_at 0xfee2, 5, call near 0x705dbc ; VA=00660EFE
c3_at 0xfee7, 3, mov edx, dword [byte ebp + 8] ; VA=00660F03
c3_at 0xfeea, 5, call near 0x78f90c ; VA=00660F06
c3_at 0xfeef, 2, jmp short 0x660f0f ; VA=00660F0B
c3_at 0xfef1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660F0D
c3_at 0xfef3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660F0F
c3_at 0xfef5, 2, je short 0x660f20 ; VA=00660F11
c3_at 0xfef7, 3, mov edx, dword [byte ebp + 0xc] ; VA=00660F13
c3_at 0xfefa, 3, mov eax, dword [byte eax + 0x30] ; VA=00660F16
c3_at 0xfefd, 5, call near 0x7c00f0 ; VA=00660F19
c3_at 0xff02, 2, jmp short 0x660f22 ; VA=00660F1E
c3_at 0xff04, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660F20
c3_at 0xff06, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660F22
c3_at 0xff08, 2, je short 0x660f2d ; VA=00660F24
c3_at 0xff0a, 5, call near 0x7b03c0 ; VA=00660F26
c3_at 0xff0f, 2, jmp short 0x660f2f ; VA=00660F2B
c3_at 0xff11, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660F2D
c3_at 0xff13, 1, pop ebp ; VA=00660F2F
c3_at 0xff14, 3, ret 8 ; VA=00660F30
opaque 0xff17, 0x260333, 0x1
c3_at 0xff18, 1, push ebp ; VA=00660F34
c3_at 0xff19, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660F35
c3_at 0xff1b, 5, call near 0x705944 ; VA=00660F37
c3_at 0xff20, 5, call near 0x705dbc ; VA=00660F3C
c3_at 0xff25, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660F41
c3_at 0xff27, 2, je short 0x660f54 ; VA=00660F43
c3_at 0xff29, 5, call near 0x705944 ; VA=00660F45
c3_at 0xff2e, 3, mov edx, dword [byte ebp + 8] ; VA=00660F4A
c3_at 0xff31, 5, call near 0x706180 ; VA=00660F4D
c3_at 0xff36, 2, jmp short 0x660f56 ; VA=00660F52
c3_at 0xff38, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660F54
c3_at 0xff3a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660F56
c3_at 0xff3c, 2, je short 0x660f67 ; VA=00660F58
c3_at 0xff3e, 3, mov edx, dword [byte ebp + 0xc] ; VA=00660F5A
c3_at 0xff41, 3, mov eax, dword [byte eax + 0x30] ; VA=00660F5D
c3_at 0xff44, 5, call near 0x7c00f0 ; VA=00660F60
c3_at 0xff49, 2, jmp short 0x660f69 ; VA=00660F65
c3_at 0xff4b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660F67
c3_at 0xff4d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660F69
c3_at 0xff4f, 2, je short 0x660f74 ; VA=00660F6B
c3_at 0xff51, 5, call near 0x7b03c0 ; VA=00660F6D
c3_at 0xff56, 2, jmp short 0x660f76 ; VA=00660F72
c3_at 0xff58, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00660F74
c3_at 0xff5a, 1, pop ebp ; VA=00660F76
c3_at 0xff5b, 3, ret 8 ; VA=00660F77
opaque 0xff5e, 0x26037a, 0x2
c3_at 0xff60, 1, push ebp ; VA=00660F7C
c3_at 0xff61, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660F7D
c3_at 0xff63, 1, push ebx ; VA=00660F7F
c3_at 0xff64, 5, call near 0x705944 ; VA=00660F80
c3_at 0xff69, 3, mov edx, dword [byte ebp + 8] ; VA=00660F85
c3_at 0xff6c, 5, call near 0x7060d8 ; VA=00660F88
c3_at 0xff71, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00660F8D
c3_at 0xff73, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00660F8F
c3_at 0xff75, 2, je short 0x660fa4 ; VA=00660F91
c3_at 0xff77, 3, mov eax, dword [byte ebp + 0xc] ; VA=00660F93
c3_at 0xff7a, 5, call near 0x84709c ; VA=00660F96
c3_at 0xff7f, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00660F9B
c3_at 0xff81, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00660F9D
c3_at 0xff83, 5, call near 0x7bdf10 ; VA=00660F9F
c3_at 0xff88, 1, pop ebx ; VA=00660FA4
c3_at 0xff89, 1, pop ebp ; VA=00660FA5
c3_at 0xff8a, 3, ret 8 ; VA=00660FA6
opaque 0xff8d, 0x2603a9, 0x3
c3_at 0xff90, 1, push ebp ; VA=00660FAC
c3_at 0xff91, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660FAD
c3_at 0xff93, 1, push ecx ; VA=00660FAF
c3_at 0xff94, 5, call near 0x705944 ; VA=00660FB0
c3_at 0xff99, 3, mov edx, dword [byte ebp + 8] ; VA=00660FB5
c3_at 0xff9c, 5, call near 0x7060d8 ; VA=00660FB8
c3_at 0xffa1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660FBD
c3_at 0xffa3, 2, je short 0x660fca ; VA=00660FBF
c3_at 0xffa5, 6, mov eax, dword [dword eax + 0x88] ; VA=00660FC1
c3_at 0xffab, 3, mov dword [byte ebp - 4], eax ; VA=00660FC7
c3_at 0xffae, 3, fld dword [byte ebp - 4] ; VA=00660FCA
c3_at 0xffb1, 1, pop ecx ; VA=00660FCD
c3_at 0xffb2, 1, pop ebp ; VA=00660FCE
c3_at 0xffb3, 3, ret 4 ; VA=00660FCF
opaque 0xffb6, 0x2603d2, 0x2
c3_at 0xffb8, 1, push ebp ; VA=00660FD4
c3_at 0xffb9, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660FD5
c3_at 0xffbb, 1, push ecx ; VA=00660FD7
c3_at 0xffbc, 5, call near 0x705944 ; VA=00660FD8
c3_at 0xffc1, 3, mov edx, dword [byte ebp + 8] ; VA=00660FDD
c3_at 0xffc4, 5, call near 0x7060d8 ; VA=00660FE0
c3_at 0xffc9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00660FE5
c3_at 0xffcb, 2, je short 0x660ff2 ; VA=00660FE7
c3_at 0xffcd, 6, mov eax, dword [dword eax + 0x8c] ; VA=00660FE9
c3_at 0xffd3, 3, mov dword [byte ebp - 4], eax ; VA=00660FEF
c3_at 0xffd6, 3, fld dword [byte ebp - 4] ; VA=00660FF2
c3_at 0xffd9, 1, pop ecx ; VA=00660FF5
c3_at 0xffda, 1, pop ebp ; VA=00660FF6
c3_at 0xffdb, 3, ret 4 ; VA=00660FF7
opaque 0xffde, 0x2603fa, 0x2
c3_at 0xffe0, 1, push ebp ; VA=00660FFC
c3_at 0xffe1, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00660FFD
c3_at 0xffe3, 1, push ecx ; VA=00660FFF
c3_at 0xffe4, 5, call near 0x705944 ; VA=00661000
c3_at 0xffe9, 3, mov edx, dword [byte ebp + 8] ; VA=00661005
c3_at 0xffec, 5, call near 0x7060d8 ; VA=00661008
c3_at 0xfff1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066100D
c3_at 0xfff3, 2, je short 0x66101a ; VA=0066100F
c3_at 0xfff5, 6, mov eax, dword [dword eax + 0x90] ; VA=00661011
c3_at 0xfffb, 3, mov dword [byte ebp - 4], eax ; VA=00661017
c3_at 0xfffe, 3, fld dword [byte ebp - 4] ; VA=0066101A
