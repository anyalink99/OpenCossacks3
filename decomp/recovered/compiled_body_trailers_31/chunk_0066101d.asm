C3AlignZero27 equ 0x0
; Delphi linker layout generated from accepted bounds and ordered import declarations.
%macro D7_linker_align 1
%if %1 == 1
 nop
%elif %1 == 2
 db 0x8b, 0xc0 ; mov eax, eax
%elif %1 == 3
 lea eax, [byte eax+0]
%else
 %error invalid Delphi alignment
%endif
%endmacro
; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x0066101d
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
c3_at 0x0, 1, pop ecx ; VA=0066101D
c3_at 0x1, 1, pop ebp ; VA=0066101E
c3_at 0x2, 3, ret 4 ; VA=0066101F
    D7_linker_align 2
c3_at 0x7, 1, push ebp ; VA=00661024
c3_at 0x8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661025
c3_at 0xa, 1, push ecx ; VA=00661027
c3_at 0xb, 5, call near 0x705944 ; VA=00661028
c3_at 0x10, 3, mov edx, dword [byte ebp + 8] ; VA=0066102D
c3_at 0x13, 5, call near 0x7060d8 ; VA=00661030
c3_at 0x18, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661035
c3_at 0x1a, 2, je short 0x661042 ; VA=00661037
c3_at 0x1c, 6, mov eax, dword [dword eax + 0x94] ; VA=00661039
c3_at 0x22, 3, mov dword [byte ebp - 4], eax ; VA=0066103F
c3_at 0x25, 3, fld dword [byte ebp - 4] ; VA=00661042
c3_at 0x28, 1, pop ecx ; VA=00661045
c3_at 0x29, 1, pop ebp ; VA=00661046
c3_at 0x2a, 3, ret 4 ; VA=00661047
    D7_linker_align 2
c3_at 0x2f, 1, push ebp ; VA=0066104C
c3_at 0x30, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066104D
c3_at 0x32, 1, push ebx ; VA=0066104F
c3_at 0x33, 5, call near 0x705944 ; VA=00661050
c3_at 0x38, 3, mov edx, dword [byte ebp + 0xc] ; VA=00661055
c3_at 0x3b, 5, call near 0x7060d8 ; VA=00661058
c3_at 0x40, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066105D
c3_at 0x42, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066105F
c3_at 0x44, 2, je short 0x661071 ; VA=00661061
c3_at 0x46, 3, mov edx, dword [byte ebp + 8] ; VA=00661063
c3_at 0x49, 6, mov al, byte [dword ebx + 0x99] ; VA=00661066
c3_at 0x4f, 5, call near 0x84707c ; VA=0066106C
c3_at 0x54, 1, pop ebx ; VA=00661071
c3_at 0x55, 1, pop ebp ; VA=00661072
c3_at 0x56, 3, ret 8 ; VA=00661073
    D7_linker_align 2
c3_at 0x5b, 1, push ebp ; VA=00661078
c3_at 0x5c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661079
c3_at 0x5e, 1, push ebx ; VA=0066107B
c3_at 0x5f, 3, mov ebx, dword [byte ebp + 8] ; VA=0066107C
c3_at 0x62, 5, call near 0x705944 ; VA=0066107F
c3_at 0x67, 5, call near 0x705d6c ; VA=00661084
c3_at 0x6c, 2, c3rr 0x84, al, al ; test al, al ; VA=00661089
c3_at 0x6e, 2, je short 0x6610a8 ; VA=0066108B
c3_at 0x70, 5, call near 0x705944 ; VA=0066108D
c3_at 0x75, 5, call near 0x705d38 ; VA=00661092
c3_at 0x7a, 5, call near 0x7b049c ; VA=00661097
c3_at 0x7f, 3, mov edx, dword [byte eax + 0xc] ; VA=0066109C
c3_at 0x82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066109F
c3_at 0x84, 5, call near 0x405454 ; VA=006610A1
c3_at 0x89, 2, jmp short 0x6610af ; VA=006610A6
c3_at 0x8b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006610A8
c3_at 0x8d, 5, call near 0x405400 ; VA=006610AA
c3_at 0x92, 1, pop ebx ; VA=006610AF
c3_at 0x93, 1, pop ebp ; VA=006610B0
c3_at 0x94, 3, ret 4 ; VA=006610B1
c3_at 0x97, 1, push ebp ; VA=006610B4
c3_at 0x98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006610B5
c3_at 0x9a, 1, push ebx ; VA=006610B7
c3_at 0x9b, 3, mov ebx, dword [byte ebp + 8] ; VA=006610B8
c3_at 0x9e, 5, call near 0x705944 ; VA=006610BB
c3_at 0xa3, 5, call near 0x705d6c ; VA=006610C0
c3_at 0xa8, 2, c3rr 0x84, al, al ; test al, al ; VA=006610C5
c3_at 0xaa, 2, je short 0x6610df ; VA=006610C7
c3_at 0xac, 5, call near 0x705944 ; VA=006610C9
c3_at 0xb1, 5, call near 0x705d38 ; VA=006610CE
c3_at 0xb6, 3, mov edx, dword [byte eax + 0xc] ; VA=006610D3
c3_at 0xb9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006610D6
c3_at 0xbb, 5, call near 0x405454 ; VA=006610D8
c3_at 0xc0, 2, jmp short 0x6610e6 ; VA=006610DD
c3_at 0xc2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006610DF
c3_at 0xc4, 5, call near 0x405400 ; VA=006610E1
c3_at 0xc9, 1, pop ebx ; VA=006610E6
c3_at 0xca, 1, pop ebp ; VA=006610E7
c3_at 0xcb, 3, ret 4 ; VA=006610E8
    D7_linker_align 1
c3_at 0xcf, 5, call near 0x705944 ; VA=006610EC
c3_at 0xd4, 5, call near 0x705d6c ; VA=006610F1
c3_at 0xd9, 2, c3rr 0x84, al, al ; test al, al ; VA=006610F6
c3_at 0xdb, 2, je short 0x66110a ; VA=006610F8
c3_at 0xdd, 5, call near 0x705944 ; VA=006610FA
c3_at 0xe2, 5, call near 0x705d38 ; VA=006610FF
c3_at 0xe7, 5, call near 0x7b03c0 ; VA=00661104
c3_at 0xec, 1, ret ; VA=00661109
c3_at 0xed, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066110A
c3_at 0xef, 1, ret ; VA=0066110C
    D7_linker_align 3
c3_at 0xf3, 1, push ebp ; VA=00661110
c3_at 0xf4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661111
c3_at 0xf6, 1, push ecx ; VA=00661113
c3_at 0xf7, 5, call near 0x705944 ; VA=00661114
c3_at 0xfc, 3, mov edx, dword [byte ebp + 8] ; VA=00661119
c3_at 0xff, 5, call near 0x7060d8 ; VA=0066111C
c3_at 0x104, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661121
c3_at 0x106, 2, je short 0x66112e ; VA=00661123
c3_at 0x108, 3, mov eax, dword [byte eax + 0x38] ; VA=00661125
c3_at 0x10b, 3, mov eax, dword [byte eax + 0x1c] ; VA=00661128
c3_at 0x10e, 3, mov dword [byte ebp - 4], eax ; VA=0066112B
c3_at 0x111, 3, fld dword [byte ebp - 4] ; VA=0066112E
c3_at 0x114, 1, pop ecx ; VA=00661131
c3_at 0x115, 1, pop ebp ; VA=00661132
c3_at 0x116, 3, ret 4 ; VA=00661133
    D7_linker_align 2
c3_at 0x11b, 1, push ebp ; VA=00661138
c3_at 0x11c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661139
c3_at 0x11e, 1, push ecx ; VA=0066113B
c3_at 0x11f, 5, call near 0x705944 ; VA=0066113C
c3_at 0x124, 3, mov edx, dword [byte ebp + 8] ; VA=00661141
c3_at 0x127, 5, call near 0x7060d8 ; VA=00661144
c3_at 0x12c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661149
c3_at 0x12e, 2, je short 0x661156 ; VA=0066114B
c3_at 0x130, 3, mov eax, dword [byte eax + 0x38] ; VA=0066114D
c3_at 0x133, 3, mov eax, dword [byte eax + 0x20] ; VA=00661150
c3_at 0x136, 3, mov dword [byte ebp - 4], eax ; VA=00661153
c3_at 0x139, 3, fld dword [byte ebp - 4] ; VA=00661156
c3_at 0x13c, 1, pop ecx ; VA=00661159
c3_at 0x13d, 1, pop ebp ; VA=0066115A
c3_at 0x13e, 3, ret 4 ; VA=0066115B
    D7_linker_align 2
c3_at 0x143, 1, push ebp ; VA=00661160
c3_at 0x144, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661161
c3_at 0x146, 1, push ecx ; VA=00661163
c3_at 0x147, 5, call near 0x705944 ; VA=00661164
c3_at 0x14c, 3, mov edx, dword [byte ebp + 8] ; VA=00661169
c3_at 0x14f, 5, call near 0x7060d8 ; VA=0066116C
c3_at 0x154, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661171
c3_at 0x156, 2, je short 0x66117e ; VA=00661173
c3_at 0x158, 3, mov eax, dword [byte eax + 0x38] ; VA=00661175
c3_at 0x15b, 3, mov eax, dword [byte eax + 0x24] ; VA=00661178
c3_at 0x15e, 3, mov dword [byte ebp - 4], eax ; VA=0066117B
c3_at 0x161, 3, fld dword [byte ebp - 4] ; VA=0066117E
c3_at 0x164, 1, pop ecx ; VA=00661181
c3_at 0x165, 1, pop ebp ; VA=00661182
c3_at 0x166, 3, ret 4 ; VA=00661183
    D7_linker_align 2
c3_at 0x16b, 1, push ebp ; VA=00661188
c3_at 0x16c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661189
c3_at 0x16e, 5, call near 0x705944 ; VA=0066118B
c3_at 0x173, 3, mov edx, dword [byte ebp + 8] ; VA=00661190
c3_at 0x176, 5, call near 0x7060d8 ; VA=00661193
c3_at 0x17b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661198
c3_at 0x17d, 2, je short 0x6611aa ; VA=0066119A
c3_at 0x17f, 3, mov ecx, dword [byte ebp + 0x10] ; VA=0066119C
c3_at 0x182, 3, mov edx, dword [byte ebp + 0xc] ; VA=0066119F
c3_at 0x185, 3, mov eax, dword [byte eax + 0x18] ; VA=006611A2
c3_at 0x188, 5, call near 0x863fd0 ; VA=006611A5
c3_at 0x18d, 1, pop ebp ; VA=006611AA
c3_at 0x18e, 3, ret 0xc ; VA=006611AB
    D7_linker_align 2
c3_at 0x193, 1, push ebp ; VA=006611B0
c3_at 0x194, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006611B1
c3_at 0x196, 1, push ebx ; VA=006611B3
c3_at 0x197, 1, push esi ; VA=006611B4
c3_at 0x198, 3, mov esi, dword [byte ebp + 8] ; VA=006611B5
c3_at 0x19b, 5, call near 0x705944 ; VA=006611B8
c3_at 0x1a0, 3, mov edx, dword [byte ebp + 0xc] ; VA=006611BD
c3_at 0x1a3, 5, call near 0x7060d8 ; VA=006611C0
c3_at 0x1a8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006611C5
c3_at 0x1aa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006611C7
c3_at 0x1ac, 2, je short 0x6611da ; VA=006611C9
c3_at 0x1ae, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=006611CB
c3_at 0x1b0, 3, mov edx, dword [byte ebp + 0x10] ; VA=006611CD
c3_at 0x1b3, 3, mov eax, dword [byte ebx + 0x18] ; VA=006611D0
c3_at 0x1b6, 5, call near 0x863fb4 ; VA=006611D3
c3_at 0x1bb, 2, jmp short 0x6611e1 ; VA=006611D8
c3_at 0x1bd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006611DA
c3_at 0x1bf, 5, call near 0x405400 ; VA=006611DC
c3_at 0x1c4, 1, pop esi ; VA=006611E1
c3_at 0x1c5, 1, pop ebx ; VA=006611E2
c3_at 0x1c6, 1, pop ebp ; VA=006611E3
c3_at 0x1c7, 3, ret 0xc ; VA=006611E4
    D7_linker_align 1
c3_at 0x1cb, 1, push ebp ; VA=006611E8
c3_at 0x1cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006611E9
c3_at 0x1ce, 5, call near 0x705944 ; VA=006611EB
c3_at 0x1d3, 3, mov edx, dword [byte ebp + 8] ; VA=006611F0
c3_at 0x1d6, 5, call near 0x7060d8 ; VA=006611F3
c3_at 0x1db, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006611F8
c3_at 0x1dd, 2, je short 0x661206 ; VA=006611FA
c3_at 0x1df, 3, mov edx, dword [byte ebp + 0xc] ; VA=006611FC
c3_at 0x1e2, 5, call near 0x7be0b4 ; VA=006611FF
c3_at 0x1e7, 2, jmp short 0x661208 ; VA=00661204
c3_at 0x1e9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661206
c3_at 0x1eb, 1, pop ebp ; VA=00661208
c3_at 0x1ec, 3, ret 8 ; VA=00661209
c3_at 0x1ef, 1, push ebp ; VA=0066120C
c3_at 0x1f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066120D
c3_at 0x1f2, 1, push ebx ; VA=0066120F
c3_at 0x1f3, 5, call near 0x705944 ; VA=00661210
c3_at 0x1f8, 3, mov edx, dword [byte ebp + 8] ; VA=00661215
c3_at 0x1fb, 5, call near 0x706090 ; VA=00661218
c3_at 0x200, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066121D
c3_at 0x202, 5, call near 0x705944 ; VA=0066121F
c3_at 0x207, 3, mov edx, dword [byte ebp + 0xc] ; VA=00661224
c3_at 0x20a, 5, call near 0x7060d8 ; VA=00661227
c3_at 0x20f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066122C
c3_at 0x211, 2, je short 0x66123d ; VA=0066122E
c3_at 0x213, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661230
c3_at 0x215, 2, je short 0x66123d ; VA=00661232
c3_at 0x217, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00661234
c3_at 0x219, 5, call near 0x7be14c ; VA=00661236
c3_at 0x21e, 2, jmp short 0x66123f ; VA=0066123B
c3_at 0x220, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066123D
c3_at 0x222, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066123F
c3_at 0x224, 2, jne short 0x661245 ; VA=00661241
c3_at 0x226, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661243
c3_at 0x228, 1, pop ebx ; VA=00661245
c3_at 0x229, 1, pop ebp ; VA=00661246
c3_at 0x22a, 3, ret 8 ; VA=00661247
    D7_linker_align 2
c3_at 0x22f, 1, push ebp ; VA=0066124C
c3_at 0x230, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066124D
c3_at 0x232, 2, push strict byte 0 ; VA=0066124F
c3_at 0x234, 1, push ebx ; VA=00661251
c3_at 0x235, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661252
c3_at 0x237, 1, push ebp ; VA=00661254
c3_at 0x238, 5, push strict dword 0x66129e ; VA=00661255
c3_at 0x23d, 3, push dword fs:[eax] ; VA=0066125A
c3_at 0x240, 3, mov dword fs:[eax], esp ; VA=0066125D
c3_at 0x243, 5, call near 0x705944 ; VA=00661260
c3_at 0x248, 3, mov edx, dword [byte ebp + 8] ; VA=00661265
c3_at 0x24b, 5, call near 0x7060d8 ; VA=00661268
c3_at 0x250, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066126D
c3_at 0x252, 3, lea eax, [byte ebp - 4] ; VA=0066126F
c3_at 0x255, 3, mov edx, dword [byte ebp + 0xc] ; VA=00661272
c3_at 0x258, 5, call near 0x405498 ; VA=00661275
c3_at 0x25d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066127A
c3_at 0x25f, 2, je short 0x661288 ; VA=0066127C
c3_at 0x261, 3, mov edx, dword [byte ebp - 4] ; VA=0066127E
c3_at 0x264, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661281
c3_at 0x266, 5, call near 0x7b1fb0 ; VA=00661283
c3_at 0x26b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661288
c3_at 0x26d, 1, pop edx ; VA=0066128A
c3_at 0x26e, 1, pop ecx ; VA=0066128B
c3_at 0x26f, 1, pop ecx ; VA=0066128C
c3_at 0x270, 3, mov dword fs:[eax], edx ; VA=0066128D
c3_at 0x273, 5, push strict dword 0x6612a5 ; VA=00661290
c3_at 0x278, 3, lea eax, [byte ebp - 4] ; VA=00661295
c3_at 0x27b, 5, call near 0x405400 ; VA=00661298
c3_at 0x280, 1, ret ; VA=0066129D
c3_at 0x281, 5, jmp near 0x404d1c ; VA=0066129E
c3_at 0x286, 2, jmp short 0x661295 ; VA=006612A3
c3_at 0x288, 1, pop ebx ; VA=006612A5
c3_at 0x289, 1, pop ecx ; VA=006612A6
c3_at 0x28a, 1, pop ebp ; VA=006612A7
c3_at 0x28b, 3, ret 8 ; VA=006612A8
    D7_linker_align 1
c3_at 0x28f, 1, push ebp ; VA=006612AC
c3_at 0x290, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006612AD
c3_at 0x292, 5, call near 0x705944 ; VA=006612AF
c3_at 0x297, 3, mov edx, dword [byte ebp + 8] ; VA=006612B4
c3_at 0x29a, 5, call near 0x7060d8 ; VA=006612B7
c3_at 0x29f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006612BC
c3_at 0x2a1, 2, je short 0x6612c8 ; VA=006612BE
c3_at 0x2a3, 3, mov dl, byte [byte ebp + 0xc] ; VA=006612C0
c3_at 0x2a6, 5, call near 0x7b5430 ; VA=006612C3
c3_at 0x2ab, 1, pop ebp ; VA=006612C8
c3_at 0x2ac, 3, ret 8 ; VA=006612C9
c3_at 0x2af, 1, push ebp ; VA=006612CC
c3_at 0x2b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006612CD
c3_at 0x2b2, 1, push ebx ; VA=006612CF
c3_at 0x2b3, 5, call near 0x705944 ; VA=006612D0
c3_at 0x2b8, 3, mov edx, dword [byte ebp + 8] ; VA=006612D5
c3_at 0x2bb, 5, call near 0x7060d8 ; VA=006612D8
c3_at 0x2c0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006612DD
c3_at 0x2c2, 2, je short 0x6612e4 ; VA=006612DF
c3_at 0x2c4, 3, mov bl, byte [byte eax + 0x61] ; VA=006612E1
c3_at 0x2c7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006612E4
c3_at 0x2c9, 1, pop ebx ; VA=006612E6
c3_at 0x2ca, 1, pop ebp ; VA=006612E7
c3_at 0x2cb, 3, ret 4 ; VA=006612E8
    D7_linker_align 1
c3_at 0x2cf, 1, push ebp ; VA=006612EC
c3_at 0x2d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006612ED
c3_at 0x2d2, 3, add esp, strict byte -0xc ; VA=006612EF
c3_at 0x2d5, 5, call near 0x705944 ; VA=006612F2
c3_at 0x2da, 3, mov edx, dword [byte ebp + 8] ; VA=006612F7
c3_at 0x2dd, 5, call near 0x7060d8 ; VA=006612FA
c3_at 0x2e2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006612FF
c3_at 0x2e4, 2, je short 0x66131d ; VA=00661301
c3_at 0x2e6, 3, mov edx, dword [byte ebp + 0xc] ; VA=00661303
c3_at 0x2e9, 3, mov dword [byte ebp - 0xc], edx ; VA=00661306
c3_at 0x2ec, 3, mov edx, dword [byte ebp + 0x10] ; VA=00661309
c3_at 0x2ef, 3, mov dword [byte ebp - 8], edx ; VA=0066130C
c3_at 0x2f2, 3, mov edx, dword [byte ebp + 0x14] ; VA=0066130F
c3_at 0x2f5, 3, mov dword [byte ebp - 4], edx ; VA=00661312
c3_at 0x2f8, 3, lea edx, [byte ebp - 0xc] ; VA=00661315
c3_at 0x2fb, 5, call near 0x7b7d4c ; VA=00661318
c3_at 0x300, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0066131D
c3_at 0x302, 1, pop ebp ; VA=0066131F
c3_at 0x303, 3, ret 0x10 ; VA=00661320
    D7_linker_align 1
c3_at 0x307, 1, push ebp ; VA=00661324
c3_at 0x308, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661325
c3_at 0x30a, 3, add esp, strict byte -0xc ; VA=00661327
c3_at 0x30d, 1, push ebx ; VA=0066132A
c3_at 0x30e, 5, call near 0x705944 ; VA=0066132B
c3_at 0x313, 3, mov edx, dword [byte ebp + 8] ; VA=00661330
c3_at 0x316, 5, call near 0x7060d8 ; VA=00661333
c3_at 0x31b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661338
c3_at 0x31d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066133A
c3_at 0x31f, 2, je short 0x661372 ; VA=0066133C
c3_at 0x321, 3, mov eax, dword [byte ebp + 0xc] ; VA=0066133E
c3_at 0x324, 3, mov dword [byte ebp - 0xc], eax ; VA=00661341
c3_at 0x327, 3, mov eax, dword [byte ebp + 0x10] ; VA=00661344
c3_at 0x32a, 3, mov dword [byte ebp - 8], eax ; VA=00661347
c3_at 0x32d, 3, mov eax, dword [byte ebp + 0x14] ; VA=0066134A
c3_at 0x330, 3, mov dword [byte ebp - 4], eax ; VA=0066134D
c3_at 0x333, 5, call near 0x705944 ; VA=00661350
c3_at 0x338, 3, mov eax, dword [byte eax + 0x4c] ; VA=00661355
c3_at 0x33b, 3, mov eax, dword [byte eax + 0x5c] ; VA=00661358
c3_at 0x33e, 3, mov eax, dword [byte eax + 4] ; VA=0066135B
c3_at 0x341, 3, mov eax, dword [byte eax + 0x5c] ; VA=0066135E
c3_at 0x344, 5, call near 0x7e5fa8 ; VA=00661361
c3_at 0x349, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=00661366
c3_at 0x34b, 3, lea edx, [byte ebp - 0xc] ; VA=00661368
c3_at 0x34e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066136B
c3_at 0x350, 5, call near 0x7bff98 ; VA=0066136D
c3_at 0x355, 1, pop ebx ; VA=00661372
c3_at 0x356, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661373
c3_at 0x358, 1, pop ebp ; VA=00661375
c3_at 0x359, 3, ret 0x10 ; VA=00661376
    D7_linker_align 3
c3_at 0x35f, 1, push ebp ; VA=0066137C
c3_at 0x360, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066137D
c3_at 0x362, 3, add esp, strict byte -0xc ; VA=0066137F
c3_at 0x365, 5, call near 0x705944 ; VA=00661382
c3_at 0x36a, 3, mov edx, dword [byte ebp + 8] ; VA=00661387
c3_at 0x36d, 5, call near 0x7060d8 ; VA=0066138A
c3_at 0x372, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066138F
c3_at 0x374, 2, je short 0x6613b7 ; VA=00661391
c3_at 0x376, 3, mov edx, dword [byte ebp + 0xc] ; VA=00661393
c3_at 0x379, 3, mov dword [byte ebp - 0xc], edx ; VA=00661396
c3_at 0x37c, 3, mov edx, dword [byte ebp + 0x10] ; VA=00661399
c3_at 0x37f, 3, mov dword [byte ebp - 8], edx ; VA=0066139C
c3_at 0x382, 3, mov edx, dword [byte ebp + 0x14] ; VA=0066139F
c3_at 0x385, 3, mov dword [byte ebp - 4], edx ; VA=006613A2
c3_at 0x388, 3, mov edx, dword [byte ebp - 0xc] ; VA=006613A5
c3_at 0x38b, 3, mov dword [byte eax + 0x70], edx ; VA=006613A8
c3_at 0x38e, 3, mov edx, dword [byte ebp - 8] ; VA=006613AB
c3_at 0x391, 3, mov dword [byte eax + 0x74], edx ; VA=006613AE
c3_at 0x394, 3, mov edx, dword [byte ebp - 4] ; VA=006613B1
c3_at 0x397, 3, mov dword [byte eax + 0x78], edx ; VA=006613B4
c3_at 0x39a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006613B7
c3_at 0x39c, 1, pop ebp ; VA=006613B9
c3_at 0x39d, 3, ret 0x10 ; VA=006613BA
    D7_linker_align 3
c3_at 0x3a3, 1, push ebp ; VA=006613C0
c3_at 0x3a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006613C1
c3_at 0x3a6, 3, add esp, strict byte -0x18 ; VA=006613C3
c3_at 0x3a9, 1, push ebx ; VA=006613C6
c3_at 0x3aa, 5, call near 0x705944 ; VA=006613C7
c3_at 0x3af, 3, mov edx, dword [byte ebp + 8] ; VA=006613CC
c3_at 0x3b2, 5, call near 0x7060d8 ; VA=006613CF
c3_at 0x3b7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006613D4
c3_at 0x3b9, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006613D6
c3_at 0x3bb, 2, je short 0x661409 ; VA=006613D8
c3_at 0x3bd, 3, push dword [byte ebp + 0xc] ; VA=006613DA
c3_at 0x3c0, 3, push dword [byte ebp + 0x10] ; VA=006613DD
c3_at 0x3c3, 3, push dword [byte ebp + 0x14] ; VA=006613E0
c3_at 0x3c6, 3, lea eax, [byte ebp - 0xc] ; VA=006613E3
c3_at 0x3c9, 5, call near 0x4a2144 ; VA=006613E6
c3_at 0x3ce, 3, push dword [byte ebp + 0x18] ; VA=006613EB
c3_at 0x3d1, 3, push dword [byte ebp + 0x1c] ; VA=006613EE
c3_at 0x3d4, 3, push dword [byte ebp + 0x20] ; VA=006613F1
c3_at 0x3d7, 3, lea eax, [byte ebp - 0x18] ; VA=006613F4
c3_at 0x3da, 5, call near 0x4a2144 ; VA=006613F7
c3_at 0x3df, 3, lea ecx, [byte ebp - 0x18] ; VA=006613FC
c3_at 0x3e2, 3, lea edx, [byte ebp - 0xc] ; VA=006613FF
c3_at 0x3e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661402
c3_at 0x3e7, 5, call near 0x7bfed8 ; VA=00661404
c3_at 0x3ec, 1, pop ebx ; VA=00661409
c3_at 0x3ed, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0066140A
c3_at 0x3ef, 1, pop ebp ; VA=0066140C
c3_at 0x3f0, 3, ret 0x1c ; VA=0066140D
c3_at 0x3f3, 1, push ebp ; VA=00661410
c3_at 0x3f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661411
c3_at 0x3f6, 3, add esp, strict byte -0xc ; VA=00661413
c3_at 0x3f9, 5, call near 0x705944 ; VA=00661416
c3_at 0x3fe, 3, mov edx, dword [byte ebp + 8] ; VA=0066141B
c3_at 0x401, 5, call near 0x7060d8 ; VA=0066141E
c3_at 0x406, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661423
c3_at 0x408, 2, je short 0x661441 ; VA=00661425
c3_at 0x40a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00661427
c3_at 0x40d, 3, mov dword [byte ebp - 0xc], edx ; VA=0066142A
c3_at 0x410, 3, mov edx, dword [byte ebp + 0x10] ; VA=0066142D
c3_at 0x413, 3, mov dword [byte ebp - 8], edx ; VA=00661430
c3_at 0x416, 3, mov edx, dword [byte ebp + 0x14] ; VA=00661433
c3_at 0x419, 3, mov dword [byte ebp - 4], edx ; VA=00661436
c3_at 0x41c, 3, lea edx, [byte ebp - 0xc] ; VA=00661439
c3_at 0x41f, 5, call near 0x7bdcfc ; VA=0066143C
c3_at 0x424, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661441
c3_at 0x426, 1, pop ebp ; VA=00661443
c3_at 0x427, 3, ret 0x10 ; VA=00661444
    D7_linker_align 1
c3_at 0x42b, 1, push ebp ; VA=00661448
c3_at 0x42c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661449
c3_at 0x42e, 5, call near 0x705944 ; VA=0066144B
c3_at 0x433, 3, mov edx, dword [byte ebp + 8] ; VA=00661450
c3_at 0x436, 5, call near 0x7060d8 ; VA=00661453
c3_at 0x43b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661458
c3_at 0x43d, 2, je short 0x661464 ; VA=0066145A
c3_at 0x43f, 3, push dword [byte ebp + 0xc] ; VA=0066145C
c3_at 0x442, 5, call near 0x7bde58 ; VA=0066145F
c3_at 0x447, 1, pop ebp ; VA=00661464
c3_at 0x448, 3, ret 8 ; VA=00661465
c3_at 0x44b, 1, push ebp ; VA=00661468
c3_at 0x44c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661469
c3_at 0x44e, 5, call near 0x705944 ; VA=0066146B
c3_at 0x453, 3, mov edx, dword [byte ebp + 8] ; VA=00661470
c3_at 0x456, 5, call near 0x7060d8 ; VA=00661473
c3_at 0x45b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661478
c3_at 0x45d, 2, je short 0x661484 ; VA=0066147A
c3_at 0x45f, 3, push dword [byte ebp + 0xc] ; VA=0066147C
c3_at 0x462, 5, call near 0x7bde80 ; VA=0066147F
c3_at 0x467, 1, pop ebp ; VA=00661484
c3_at 0x468, 3, ret 8 ; VA=00661485
c3_at 0x46b, 1, push ebp ; VA=00661488
c3_at 0x46c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661489
c3_at 0x46e, 1, push ecx ; VA=0066148B
c3_at 0x46f, 5, call near 0x705944 ; VA=0066148C
c3_at 0x474, 3, mov edx, dword [byte ebp + 8] ; VA=00661491
c3_at 0x477, 5, call near 0x7060d8 ; VA=00661494
c3_at 0x47c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661499
c3_at 0x47e, 2, je short 0x6614a3 ; VA=0066149B
c3_at 0x480, 3, mov eax, dword [byte eax + 0x48] ; VA=0066149D
c3_at 0x483, 3, mov dword [byte ebp - 4], eax ; VA=006614A0
c3_at 0x486, 3, fld dword [byte ebp - 4] ; VA=006614A3
c3_at 0x489, 1, pop ecx ; VA=006614A6
c3_at 0x48a, 1, pop ebp ; VA=006614A7
c3_at 0x48b, 3, ret 4 ; VA=006614A8
    D7_linker_align 1
c3_at 0x48f, 1, push ebp ; VA=006614AC
c3_at 0x490, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006614AD
c3_at 0x492, 1, push ecx ; VA=006614AF
c3_at 0x493, 5, call near 0x705944 ; VA=006614B0
c3_at 0x498, 3, mov edx, dword [byte ebp + 8] ; VA=006614B5
c3_at 0x49b, 5, call near 0x7060d8 ; VA=006614B8
c3_at 0x4a0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006614BD
c3_at 0x4a2, 2, je short 0x6614c7 ; VA=006614BF
c3_at 0x4a4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006614C1
c3_at 0x4a7, 3, mov dword [byte ebp - 4], eax ; VA=006614C4
c3_at 0x4aa, 3, fld dword [byte ebp - 4] ; VA=006614C7
c3_at 0x4ad, 1, pop ecx ; VA=006614CA
c3_at 0x4ae, 1, pop ebp ; VA=006614CB
c3_at 0x4af, 3, ret 4 ; VA=006614CC
    D7_linker_align 1
c3_at 0x4b3, 1, push ebp ; VA=006614D0
c3_at 0x4b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006614D1
c3_at 0x4b6, 1, push ecx ; VA=006614D3
c3_at 0x4b7, 5, call near 0x705944 ; VA=006614D4
c3_at 0x4bc, 3, mov edx, dword [byte ebp + 8] ; VA=006614D9
c3_at 0x4bf, 5, call near 0x7060d8 ; VA=006614DC
c3_at 0x4c4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006614E1
c3_at 0x4c6, 2, je short 0x6614eb ; VA=006614E3
c3_at 0x4c8, 3, mov eax, dword [byte eax + 0x50] ; VA=006614E5
c3_at 0x4cb, 3, mov dword [byte ebp - 4], eax ; VA=006614E8
c3_at 0x4ce, 3, fld dword [byte ebp - 4] ; VA=006614EB
c3_at 0x4d1, 1, pop ecx ; VA=006614EE
c3_at 0x4d2, 1, pop ebp ; VA=006614EF
c3_at 0x4d3, 3, ret 4 ; VA=006614F0
    D7_linker_align 1
c3_at 0x4d7, 1, push ebp ; VA=006614F4
c3_at 0x4d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006614F5
c3_at 0x4da, 5, call near 0x705944 ; VA=006614F7
c3_at 0x4df, 3, mov edx, dword [byte ebp + 8] ; VA=006614FC
c3_at 0x4e2, 5, call near 0x7060d8 ; VA=006614FF
c3_at 0x4e7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661504
c3_at 0x4e9, 2, je short 0x661510 ; VA=00661506
c3_at 0x4eb, 3, mov dl, byte [byte ebp + 0xc] ; VA=00661508
c3_at 0x4ee, 5, call near 0x7bdef8 ; VA=0066150B
c3_at 0x4f3, 1, pop ebp ; VA=00661510
c3_at 0x4f4, 3, ret 8 ; VA=00661511
c3_at 0x4f7, 1, push ebp ; VA=00661514
c3_at 0x4f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661515
c3_at 0x4fa, 1, push ebx ; VA=00661517
c3_at 0x4fb, 5, call near 0x705944 ; VA=00661518
c3_at 0x500, 3, mov edx, dword [byte ebp + 8] ; VA=0066151D
c3_at 0x503, 5, call near 0x7060d8 ; VA=00661520
c3_at 0x508, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661525
c3_at 0x50a, 2, je short 0x66152f ; VA=00661527
c3_at 0x50c, 6, mov bl, byte [dword eax + 0x98] ; VA=00661529
c3_at 0x512, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066152F
c3_at 0x514, 1, pop ebx ; VA=00661531
c3_at 0x515, 1, pop ebp ; VA=00661532
c3_at 0x516, 3, ret 4 ; VA=00661533
    D7_linker_align 2
c3_at 0x51b, 1, push ebp ; VA=00661538
c3_at 0x51c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661539
c3_at 0x51e, 5, call near 0x705944 ; VA=0066153B
c3_at 0x523, 3, mov edx, dword [byte ebp + 8] ; VA=00661540
c3_at 0x526, 5, call near 0x7060d8 ; VA=00661543
c3_at 0x52b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661548
c3_at 0x52d, 2, je short 0x661557 ; VA=0066154A
c3_at 0x52f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0066154C
c3_at 0x532, 3, mov eax, dword [byte eax + 0x14] ; VA=0066154F
c3_at 0x535, 5, call near 0x7c2544 ; VA=00661552
c3_at 0x53a, 1, pop ebp ; VA=00661557
c3_at 0x53b, 3, ret 8 ; VA=00661558
    D7_linker_align 1
c3_at 0x53f, 1, push ebp ; VA=0066155C
c3_at 0x540, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066155D
c3_at 0x542, 5, call near 0x705944 ; VA=0066155F
c3_at 0x547, 3, mov edx, dword [byte ebp + 8] ; VA=00661564
c3_at 0x54a, 5, call near 0x7060d8 ; VA=00661567
c3_at 0x54f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066156C
c3_at 0x551, 2, je short 0x661578 ; VA=0066156E
c3_at 0x553, 3, mov eax, dword [byte eax + 0x14] ; VA=00661570
c3_at 0x556, 3, mov eax, dword [byte eax + 0x10] ; VA=00661573
c3_at 0x559, 2, jmp short 0x66157d ; VA=00661576
c3_at 0x55b, 5, mov eax, strict dword 1 ; VA=00661578
c3_at 0x560, 1, pop ebp ; VA=0066157D
c3_at 0x561, 3, ret 4 ; VA=0066157E
    D7_linker_align 3
c3_at 0x567, 1, push ebp ; VA=00661584
c3_at 0x568, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661585
c3_at 0x56a, 5, call near 0x705944 ; VA=00661587
c3_at 0x56f, 3, mov edx, dword [byte ebp + 8] ; VA=0066158C
c3_at 0x572, 5, call near 0x7060d8 ; VA=0066158F
c3_at 0x577, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661594
c3_at 0x579, 2, je short 0x6615a0 ; VA=00661596
c3_at 0x57b, 3, mov eax, dword [byte eax + 0x14] ; VA=00661598
c3_at 0x57e, 3, mov eax, dword [byte eax + 0x18] ; VA=0066159B
c3_at 0x581, 2, jmp short 0x6615a5 ; VA=0066159E
c3_at 0x583, 5, mov eax, strict dword 1 ; VA=006615A0
c3_at 0x588, 1, pop ebp ; VA=006615A5
c3_at 0x589, 3, ret 4 ; VA=006615A6
    D7_linker_align 3
c3_at 0x58f, 1, push ebp ; VA=006615AC
c3_at 0x590, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006615AD
c3_at 0x592, 1, push ebx ; VA=006615AF
c3_at 0x593, 5, call near 0x705944 ; VA=006615B0
c3_at 0x598, 3, mov edx, dword [byte ebp + 8] ; VA=006615B5
c3_at 0x59b, 5, call near 0x7060d8 ; VA=006615B8
c3_at 0x5a0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006615BD
c3_at 0x5a2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006615BF
c3_at 0x5a4, 2, je short 0x6615d5 ; VA=006615C1
c3_at 0x5a6, 3, mov eax, dword [byte ebp + 0xc] ; VA=006615C3
c3_at 0x5a9, 5, call near 0x84710c ; VA=006615C6
c3_at 0x5ae, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006615CB
c3_at 0x5b0, 3, mov eax, dword [byte ebx + 0x14] ; VA=006615CD
c3_at 0x5b3, 5, call near 0x7c255c ; VA=006615D0
c3_at 0x5b8, 1, pop ebx ; VA=006615D5
c3_at 0x5b9, 1, pop ebp ; VA=006615D6
c3_at 0x5ba, 3, ret 8 ; VA=006615D7
    D7_linker_align 2
c3_at 0x5bf, 1, push ebp ; VA=006615DC
c3_at 0x5c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006615DD
c3_at 0x5c2, 1, push ebx ; VA=006615DF
c3_at 0x5c3, 5, call near 0x705944 ; VA=006615E0
c3_at 0x5c8, 3, mov edx, dword [byte ebp + 0xc] ; VA=006615E5
c3_at 0x5cb, 5, call near 0x7060d8 ; VA=006615E8
c3_at 0x5d0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006615ED
c3_at 0x5d2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006615EF
c3_at 0x5d4, 2, je short 0x661601 ; VA=006615F1
c3_at 0x5d6, 3, mov edx, dword [byte ebp + 8] ; VA=006615F3
c3_at 0x5d9, 3, mov eax, dword [byte ebx + 0x14] ; VA=006615F6
c3_at 0x5dc, 3, mov al, byte [byte eax + 0x1c] ; VA=006615F9
c3_at 0x5df, 5, call near 0x847144 ; VA=006615FC
c3_at 0x5e4, 1, pop ebx ; VA=00661601
c3_at 0x5e5, 1, pop ebp ; VA=00661602
c3_at 0x5e6, 3, ret 8 ; VA=00661603
    D7_linker_align 2
c3_at 0x5eb, 1, push ebp ; VA=00661608
c3_at 0x5ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661609
c3_at 0x5ee, 5, call near 0x705944 ; VA=0066160B
c3_at 0x5f3, 3, mov edx, dword [byte ebp + 8] ; VA=00661610
c3_at 0x5f6, 5, call near 0x7060d8 ; VA=00661613
c3_at 0x5fb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661618
c3_at 0x5fd, 2, je short 0x661621 ; VA=0066161A
c3_at 0x5ff, 5, call near 0x7b65fc ; VA=0066161C
c3_at 0x604, 1, pop ebp ; VA=00661621
c3_at 0x605, 3, ret 4 ; VA=00661622
    D7_linker_align 3
c3_at 0x60b, 1, push ebp ; VA=00661628
c3_at 0x60c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661629
c3_at 0x60e, 5, call near 0x705944 ; VA=0066162B
c3_at 0x613, 3, mov edx, dword [byte ebp + 8] ; VA=00661630
c3_at 0x616, 5, call near 0x7060d8 ; VA=00661633
c3_at 0x61b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661638
c3_at 0x61d, 2, je short 0x661644 ; VA=0066163A
c3_at 0x61f, 3, mov eax, dword [byte eax + 0x14] ; VA=0066163C
c3_at 0x622, 5, call near 0x7c0540 ; VA=0066163F
c3_at 0x627, 1, pop ebp ; VA=00661644
c3_at 0x628, 3, ret 4 ; VA=00661645
c3_at 0x62b, 1, push ebp ; VA=00661648
c3_at 0x62c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661649
c3_at 0x62e, 5, call near 0x705944 ; VA=0066164B
c3_at 0x633, 3, mov edx, dword [byte ebp + 8] ; VA=00661650
c3_at 0x636, 5, call near 0x7060d8 ; VA=00661653
c3_at 0x63b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661658
c3_at 0x63d, 2, je short 0x661670 ; VA=0066165A
c3_at 0x63f, 3, push dword [byte ebp + 0xc] ; VA=0066165C
c3_at 0x642, 3, push dword [byte ebp + 0x10] ; VA=0066165F
c3_at 0x645, 3, push dword [byte ebp + 0x14] ; VA=00661662
c3_at 0x648, 3, push dword [byte ebp + 0x18] ; VA=00661665
c3_at 0x64b, 3, mov eax, dword [byte eax + 0x14] ; VA=00661668
c3_at 0x64e, 5, call near 0x7c0ff8 ; VA=0066166B
c3_at 0x653, 1, pop ebp ; VA=00661670
c3_at 0x654, 3, ret 0x14 ; VA=00661671
c3_at 0x657, 1, push ebp ; VA=00661674
c3_at 0x658, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661675
c3_at 0x65a, 5, call near 0x705944 ; VA=00661677
c3_at 0x65f, 3, mov edx, dword [byte ebp + 8] ; VA=0066167C
c3_at 0x662, 5, call near 0x7060d8 ; VA=0066167F
c3_at 0x667, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661684
c3_at 0x669, 2, je short 0x661698 ; VA=00661686
c3_at 0x66b, 2, push strict byte 0 ; VA=00661688
c3_at 0x66d, 2, push strict byte 0 ; VA=0066168A
c3_at 0x66f, 2, push strict byte 0 ; VA=0066168C
c3_at 0x671, 2, push strict byte 0 ; VA=0066168E
c3_at 0x673, 3, mov eax, dword [byte eax + 0x14] ; VA=00661690
c3_at 0x676, 5, call near 0x7c0ff8 ; VA=00661693
c3_at 0x67b, 1, pop ebp ; VA=00661698
c3_at 0x67c, 3, ret 4 ; VA=00661699
c3_at 0x67f, 1, push ebp ; VA=0066169C
c3_at 0x680, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066169D
c3_at 0x682, 5, call near 0x705944 ; VA=0066169F
c3_at 0x687, 3, mov edx, dword [byte ebp + 8] ; VA=006616A4
c3_at 0x68a, 5, call near 0x7060d8 ; VA=006616A7
c3_at 0x68f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006616AC
c3_at 0x691, 2, je short 0x6616b8 ; VA=006616AE
c3_at 0x693, 3, push dword [byte ebp + 0xc] ; VA=006616B0
c3_at 0x696, 5, call near 0x7bdea8 ; VA=006616B3
c3_at 0x69b, 1, pop ebp ; VA=006616B8
c3_at 0x69c, 3, ret 8 ; VA=006616B9
c3_at 0x69f, 1, push ebp ; VA=006616BC
c3_at 0x6a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006616BD
c3_at 0x6a2, 5, call near 0x705944 ; VA=006616BF
c3_at 0x6a7, 3, mov edx, dword [byte ebp + 8] ; VA=006616C4
c3_at 0x6aa, 5, call near 0x7060d8 ; VA=006616C7
c3_at 0x6af, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006616CC
c3_at 0x6b1, 2, je short 0x6616d8 ; VA=006616CE
c3_at 0x6b3, 3, push dword [byte ebp + 0xc] ; VA=006616D0
c3_at 0x6b6, 5, call near 0x7bded0 ; VA=006616D3
c3_at 0x6bb, 1, pop ebp ; VA=006616D8
c3_at 0x6bc, 3, ret 8 ; VA=006616D9
c3_at 0x6bf, 1, push ebp ; VA=006616DC
c3_at 0x6c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006616DD
c3_at 0x6c2, 5, call near 0x705944 ; VA=006616DF
c3_at 0x6c7, 3, mov edx, dword [byte ebp + 8] ; VA=006616E4
c3_at 0x6ca, 5, call near 0x7060d8 ; VA=006616E7
c3_at 0x6cf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006616EC
c3_at 0x6d1, 2, je short 0x6616f8 ; VA=006616EE
c3_at 0x6d3, 3, push dword [byte ebp + 0xc] ; VA=006616F0
c3_at 0x6d6, 5, call near 0x7bdf18 ; VA=006616F3
c3_at 0x6db, 1, pop ebp ; VA=006616F8
c3_at 0x6dc, 3, ret 8 ; VA=006616F9
c3_at 0x6df, 1, push ebp ; VA=006616FC
c3_at 0x6e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006616FD
c3_at 0x6e2, 1, push ecx ; VA=006616FF
c3_at 0x6e3, 5, call near 0x705944 ; VA=00661700
c3_at 0x6e8, 3, mov edx, dword [byte ebp + 8] ; VA=00661705
c3_at 0x6eb, 5, call near 0x7060d8 ; VA=00661708
c3_at 0x6f0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066170D
c3_at 0x6f2, 2, je short 0x66171a ; VA=0066170F
c3_at 0x6f4, 6, mov eax, dword [dword eax + 0x9c] ; VA=00661711
c3_at 0x6fa, 3, mov dword [byte ebp - 4], eax ; VA=00661717
c3_at 0x6fd, 3, fld dword [byte ebp - 4] ; VA=0066171A
c3_at 0x700, 1, pop ecx ; VA=0066171D
c3_at 0x701, 1, pop ebp ; VA=0066171E
c3_at 0x702, 3, ret 4 ; VA=0066171F
    D7_linker_align 2
c3_at 0x707, 1, push ebp ; VA=00661724
c3_at 0x708, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661725
c3_at 0x70a, 5, call near 0x705944 ; VA=00661727
c3_at 0x70f, 3, mov edx, dword [byte ebp + 8] ; VA=0066172C
c3_at 0x712, 5, call near 0x7060d8 ; VA=0066172F
c3_at 0x717, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661734
c3_at 0x719, 2, je short 0x66173e ; VA=00661736
c3_at 0x71b, 3, mov dl, byte [byte ebp + 0xc] ; VA=00661738
c3_at 0x71e, 3, mov byte [byte eax + 0x60], dl ; VA=0066173B
c3_at 0x721, 1, pop ebp ; VA=0066173E
c3_at 0x722, 3, ret 8 ; VA=0066173F
    D7_linker_align 2
c3_at 0x727, 1, push ebp ; VA=00661744
c3_at 0x728, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661745
c3_at 0x72a, 1, push ebx ; VA=00661747
c3_at 0x72b, 5, call near 0x705944 ; VA=00661748
c3_at 0x730, 3, mov edx, dword [byte ebp + 8] ; VA=0066174D
c3_at 0x733, 5, call near 0x7060d8 ; VA=00661750
c3_at 0x738, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661755
c3_at 0x73a, 2, je short 0x66175c ; VA=00661757
c3_at 0x73c, 3, mov bl, byte [byte eax + 0x60] ; VA=00661759
c3_at 0x73f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066175C
c3_at 0x741, 1, pop ebx ; VA=0066175E
c3_at 0x742, 1, pop ebp ; VA=0066175F
c3_at 0x743, 3, ret 4 ; VA=00661760
    D7_linker_align 1
c3_at 0x747, 1, push ebp ; VA=00661764
c3_at 0x748, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661765
c3_at 0x74a, 1, push ecx ; VA=00661767
c3_at 0x74b, 5, call near 0x705944 ; VA=00661768
c3_at 0x750, 3, mov edx, dword [byte ebp + 8] ; VA=0066176D
c3_at 0x753, 5, call near 0x7060d8 ; VA=00661770
c3_at 0x758, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661775
c3_at 0x75a, 2, je short 0x66177f ; VA=00661777
c3_at 0x75c, 3, mov eax, dword [byte eax + 0x70] ; VA=00661779
c3_at 0x75f, 3, mov dword [byte ebp - 4], eax ; VA=0066177C
c3_at 0x762, 3, fld dword [byte ebp - 4] ; VA=0066177F
c3_at 0x765, 1, pop ecx ; VA=00661782
c3_at 0x766, 1, pop ebp ; VA=00661783
c3_at 0x767, 3, ret 4 ; VA=00661784
    D7_linker_align 1
c3_at 0x76b, 1, push ebp ; VA=00661788
c3_at 0x76c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661789
c3_at 0x76e, 1, push ecx ; VA=0066178B
c3_at 0x76f, 5, call near 0x705944 ; VA=0066178C
c3_at 0x774, 3, mov edx, dword [byte ebp + 8] ; VA=00661791
c3_at 0x777, 5, call near 0x7060d8 ; VA=00661794
c3_at 0x77c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661799
c3_at 0x77e, 2, je short 0x6617a3 ; VA=0066179B
c3_at 0x780, 3, mov eax, dword [byte eax + 0x74] ; VA=0066179D
c3_at 0x783, 3, mov dword [byte ebp - 4], eax ; VA=006617A0
c3_at 0x786, 3, fld dword [byte ebp - 4] ; VA=006617A3
c3_at 0x789, 1, pop ecx ; VA=006617A6
c3_at 0x78a, 1, pop ebp ; VA=006617A7
c3_at 0x78b, 3, ret 4 ; VA=006617A8
    D7_linker_align 1
c3_at 0x78f, 1, push ebp ; VA=006617AC
c3_at 0x790, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006617AD
c3_at 0x792, 1, push ecx ; VA=006617AF
c3_at 0x793, 5, call near 0x705944 ; VA=006617B0
c3_at 0x798, 3, mov edx, dword [byte ebp + 8] ; VA=006617B5
c3_at 0x79b, 5, call near 0x7060d8 ; VA=006617B8
c3_at 0x7a0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006617BD
c3_at 0x7a2, 2, je short 0x6617c7 ; VA=006617BF
c3_at 0x7a4, 3, mov eax, dword [byte eax + 0x78] ; VA=006617C1
c3_at 0x7a7, 3, mov dword [byte ebp - 4], eax ; VA=006617C4
c3_at 0x7aa, 3, fld dword [byte ebp - 4] ; VA=006617C7
c3_at 0x7ad, 1, pop ecx ; VA=006617CA
c3_at 0x7ae, 1, pop ebp ; VA=006617CB
c3_at 0x7af, 3, ret 4 ; VA=006617CC
    D7_linker_align 1
c3_at 0x7b3, 1, push ebp ; VA=006617D0
c3_at 0x7b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006617D1
c3_at 0x7b6, 1, push ebx ; VA=006617D3
c3_at 0x7b7, 5, call near 0x705944 ; VA=006617D4
c3_at 0x7bc, 3, mov edx, dword [byte ebp + 8] ; VA=006617D9
c3_at 0x7bf, 5, call near 0x7060d8 ; VA=006617DC
c3_at 0x7c4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006617E1
c3_at 0x7c6, 2, je short 0x6617eb ; VA=006617E3
c3_at 0x7c8, 6, mov bl, byte [dword eax + 0xb8] ; VA=006617E5
c3_at 0x7ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006617EB
c3_at 0x7d0, 1, pop ebx ; VA=006617ED
c3_at 0x7d1, 1, pop ebp ; VA=006617EE
c3_at 0x7d2, 3, ret 4 ; VA=006617EF
    D7_linker_align 2
c3_at 0x7d7, 1, push ebp ; VA=006617F4
c3_at 0x7d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006617F5
c3_at 0x7da, 1, push ebx ; VA=006617F7
c3_at 0x7db, 5, call near 0x705944 ; VA=006617F8
c3_at 0x7e0, 3, mov edx, dword [byte ebp + 8] ; VA=006617FD
c3_at 0x7e3, 5, call near 0x7060d8 ; VA=00661800
c3_at 0x7e8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661805
c3_at 0x7ea, 2, je short 0x66180f ; VA=00661807
c3_at 0x7ec, 6, mov bl, byte [dword eax + 0xb9] ; VA=00661809
c3_at 0x7f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066180F
c3_at 0x7f4, 1, pop ebx ; VA=00661811
c3_at 0x7f5, 1, pop ebp ; VA=00661812
c3_at 0x7f6, 3, ret 4 ; VA=00661813
    D7_linker_align 2
c3_at 0x7fb, 1, push ebp ; VA=00661818
c3_at 0x7fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661819
c3_at 0x7fe, 5, call near 0x705944 ; VA=0066181B
c3_at 0x803, 3, mov edx, dword [byte ebp + 8] ; VA=00661820
c3_at 0x806, 5, call near 0x7060d8 ; VA=00661823
c3_at 0x80b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661828
c3_at 0x80d, 2, je short 0x661835 ; VA=0066182A
c3_at 0x80f, 3, mov dl, byte [byte ebp + 0xc] ; VA=0066182C
c3_at 0x812, 6, mov byte [dword eax + 0xb8], dl ; VA=0066182F
c3_at 0x818, 1, pop ebp ; VA=00661835
c3_at 0x819, 3, ret 8 ; VA=00661836
    D7_linker_align 3
c3_at 0x81f, 1, push ebp ; VA=0066183C
c3_at 0x820, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066183D
c3_at 0x822, 5, call near 0x705944 ; VA=0066183F
c3_at 0x827, 3, mov edx, dword [byte ebp + 8] ; VA=00661844
c3_at 0x82a, 5, call near 0x7060d8 ; VA=00661847
c3_at 0x82f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066184C
c3_at 0x831, 2, je short 0x661859 ; VA=0066184E
c3_at 0x833, 3, mov dl, byte [byte ebp + 0xc] ; VA=00661850
c3_at 0x836, 6, mov byte [dword eax + 0xb9], dl ; VA=00661853
c3_at 0x83c, 1, pop ebp ; VA=00661859
c3_at 0x83d, 3, ret 8 ; VA=0066185A
    D7_linker_align 3
c3_at 0x843, 1, push ebp ; VA=00661860
c3_at 0x844, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661861
c3_at 0x846, 5, call near 0x705944 ; VA=00661863
c3_at 0x84b, 3, mov edx, dword [byte ebp + 8] ; VA=00661868
c3_at 0x84e, 5, call near 0x7060d8 ; VA=0066186B
c3_at 0x853, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661870
c3_at 0x855, 2, je short 0x66187c ; VA=00661872
c3_at 0x857, 6, mov al, byte [dword eax + 0xa0] ; VA=00661874
c3_at 0x85d, 2, jmp short 0x66187e ; VA=0066187A
c3_at 0x85f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066187C
c3_at 0x861, 1, pop ebp ; VA=0066187E
c3_at 0x862, 3, ret 4 ; VA=0066187F
    D7_linker_align 2
c3_at 0x867, 1, push ebp ; VA=00661884
c3_at 0x868, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661885
c3_at 0x86a, 5, call near 0x705944 ; VA=00661887
c3_at 0x86f, 3, mov edx, dword [byte ebp + 8] ; VA=0066188C
c3_at 0x872, 5, call near 0x7060d8 ; VA=0066188F
c3_at 0x877, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661894
c3_at 0x879, 2, je short 0x6618a0 ; VA=00661896
c3_at 0x87b, 6, mov al, byte [dword eax + 0xa1] ; VA=00661898
c3_at 0x881, 2, jmp short 0x6618a2 ; VA=0066189E
c3_at 0x883, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006618A0
c3_at 0x885, 1, pop ebp ; VA=006618A2
c3_at 0x886, 3, ret 4 ; VA=006618A3
    D7_linker_align 2
c3_at 0x88b, 1, push ebp ; VA=006618A8
c3_at 0x88c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006618A9
c3_at 0x88e, 5, call near 0x705944 ; VA=006618AB
c3_at 0x893, 3, mov edx, dword [byte ebp + 8] ; VA=006618B0
c3_at 0x896, 5, call near 0x7060d8 ; VA=006618B3
c3_at 0x89b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006618B8
c3_at 0x89d, 2, je short 0x6618c4 ; VA=006618BA
c3_at 0x89f, 6, mov al, byte [dword eax + 0xa2] ; VA=006618BC
c3_at 0x8a5, 2, jmp short 0x6618c6 ; VA=006618C2
c3_at 0x8a7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006618C4
c3_at 0x8a9, 1, pop ebp ; VA=006618C6
c3_at 0x8aa, 3, ret 4 ; VA=006618C7
    D7_linker_align 2
c3_at 0x8af, 1, push ebp ; VA=006618CC
c3_at 0x8b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006618CD
c3_at 0x8b2, 5, call near 0x705944 ; VA=006618CF
c3_at 0x8b7, 3, mov edx, dword [byte ebp + 8] ; VA=006618D4
c3_at 0x8ba, 5, call near 0x7060d8 ; VA=006618D7
c3_at 0x8bf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006618DC
c3_at 0x8c1, 2, je short 0x6618e9 ; VA=006618DE
c3_at 0x8c3, 3, mov dl, byte [byte ebp + 0xc] ; VA=006618E0
c3_at 0x8c6, 6, mov byte [dword eax + 0xa2], dl ; VA=006618E3
c3_at 0x8cc, 1, pop ebp ; VA=006618E9
c3_at 0x8cd, 3, ret 8 ; VA=006618EA
    D7_linker_align 3
c3_at 0x8d3, 1, push ebp ; VA=006618F0
c3_at 0x8d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006618F1
c3_at 0x8d6, 3, add esp, strict byte -0x10 ; VA=006618F3
c3_at 0x8d9, 1, push ebx ; VA=006618F6
c3_at 0x8da, 5, call near 0x705944 ; VA=006618F7
c3_at 0x8df, 3, mov edx, dword [byte ebp + 8] ; VA=006618FC
c3_at 0x8e2, 5, call near 0x7060d8 ; VA=006618FF
c3_at 0x8e7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661904
c3_at 0x8e9, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661906
c3_at 0x8eb, 2, je short 0x66191a ; VA=00661908
c3_at 0x8ed, 3, lea edx, [byte ebp - 0x10] ; VA=0066190A
c3_at 0x8f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066190D
c3_at 0x8f2, 5, call near 0x7be1c0 ; VA=0066190F
c3_at 0x8f7, 3, mov eax, dword [byte ebp - 0x10] ; VA=00661914
c3_at 0x8fa, 3, mov dword [byte ebp - 4], eax ; VA=00661917
c3_at 0x8fd, 3, fld dword [byte ebp - 4] ; VA=0066191A
c3_at 0x900, 1, pop ebx ; VA=0066191D
c3_at 0x901, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0066191E
c3_at 0x903, 1, pop ebp ; VA=00661920
c3_at 0x904, 3, ret 4 ; VA=00661921
c3_at 0x907, 1, push ebp ; VA=00661924
c3_at 0x908, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661925
c3_at 0x90a, 3, add esp, strict byte -0x10 ; VA=00661927
c3_at 0x90d, 1, push ebx ; VA=0066192A
c3_at 0x90e, 5, call near 0x705944 ; VA=0066192B
c3_at 0x913, 3, mov edx, dword [byte ebp + 8] ; VA=00661930
c3_at 0x916, 5, call near 0x7060d8 ; VA=00661933
c3_at 0x91b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661938
c3_at 0x91d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066193A
c3_at 0x91f, 2, je short 0x66194e ; VA=0066193C
c3_at 0x921, 3, lea edx, [byte ebp - 0x10] ; VA=0066193E
c3_at 0x924, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661941
c3_at 0x926, 5, call near 0x7be1c0 ; VA=00661943
c3_at 0x92b, 3, mov eax, dword [byte ebp - 0xc] ; VA=00661948
c3_at 0x92e, 3, mov dword [byte ebp - 4], eax ; VA=0066194B
c3_at 0x931, 3, fld dword [byte ebp - 4] ; VA=0066194E
c3_at 0x934, 1, pop ebx ; VA=00661951
c3_at 0x935, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661952
c3_at 0x937, 1, pop ebp ; VA=00661954
c3_at 0x938, 3, ret 4 ; VA=00661955
c3_at 0x93b, 1, push ebp ; VA=00661958
c3_at 0x93c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661959
c3_at 0x93e, 3, add esp, strict byte -0x10 ; VA=0066195B
c3_at 0x941, 1, push ebx ; VA=0066195E
c3_at 0x942, 5, call near 0x705944 ; VA=0066195F
c3_at 0x947, 3, mov edx, dword [byte ebp + 8] ; VA=00661964
c3_at 0x94a, 5, call near 0x7060d8 ; VA=00661967
c3_at 0x94f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066196C
c3_at 0x951, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066196E
c3_at 0x953, 2, je short 0x661982 ; VA=00661970
c3_at 0x955, 3, lea edx, [byte ebp - 0x10] ; VA=00661972
c3_at 0x958, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661975
c3_at 0x95a, 5, call near 0x7be1c0 ; VA=00661977
c3_at 0x95f, 3, mov eax, dword [byte ebp - 8] ; VA=0066197C
c3_at 0x962, 3, mov dword [byte ebp - 4], eax ; VA=0066197F
c3_at 0x965, 3, fld dword [byte ebp - 4] ; VA=00661982
c3_at 0x968, 1, pop ebx ; VA=00661985
c3_at 0x969, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661986
c3_at 0x96b, 1, pop ebp ; VA=00661988
c3_at 0x96c, 3, ret 4 ; VA=00661989
c3_at 0x96f, 1, push ebp ; VA=0066198C
c3_at 0x970, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066198D
c3_at 0x972, 3, add esp, strict byte -0x10 ; VA=0066198F
c3_at 0x975, 1, push ebx ; VA=00661992
c3_at 0x976, 5, call near 0x705944 ; VA=00661993
c3_at 0x97b, 3, mov edx, dword [byte ebp + 8] ; VA=00661998
c3_at 0x97e, 5, call near 0x7060d8 ; VA=0066199B
c3_at 0x983, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006619A0
c3_at 0x985, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006619A2
c3_at 0x987, 2, je short 0x6619b6 ; VA=006619A4
c3_at 0x989, 3, lea edx, [byte ebp - 0x10] ; VA=006619A6
c3_at 0x98c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006619A9
c3_at 0x98e, 5, call near 0x7be2ac ; VA=006619AB
c3_at 0x993, 3, mov eax, dword [byte ebp - 0x10] ; VA=006619B0
c3_at 0x996, 3, mov dword [byte ebp - 4], eax ; VA=006619B3
c3_at 0x999, 3, fld dword [byte ebp - 4] ; VA=006619B6
c3_at 0x99c, 1, pop ebx ; VA=006619B9
c3_at 0x99d, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006619BA
c3_at 0x99f, 1, pop ebp ; VA=006619BC
c3_at 0x9a0, 3, ret 4 ; VA=006619BD
c3_at 0x9a3, 1, push ebp ; VA=006619C0
c3_at 0x9a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006619C1
c3_at 0x9a6, 3, add esp, strict byte -0x10 ; VA=006619C3
c3_at 0x9a9, 1, push ebx ; VA=006619C6
c3_at 0x9aa, 5, call near 0x705944 ; VA=006619C7
c3_at 0x9af, 3, mov edx, dword [byte ebp + 8] ; VA=006619CC
c3_at 0x9b2, 5, call near 0x7060d8 ; VA=006619CF
c3_at 0x9b7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006619D4
c3_at 0x9b9, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006619D6
c3_at 0x9bb, 2, je short 0x6619ea ; VA=006619D8
c3_at 0x9bd, 3, lea edx, [byte ebp - 0x10] ; VA=006619DA
c3_at 0x9c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006619DD
c3_at 0x9c2, 5, call near 0x7be2ac ; VA=006619DF
c3_at 0x9c7, 3, mov eax, dword [byte ebp - 0xc] ; VA=006619E4
c3_at 0x9ca, 3, mov dword [byte ebp - 4], eax ; VA=006619E7
c3_at 0x9cd, 3, fld dword [byte ebp - 4] ; VA=006619EA
c3_at 0x9d0, 1, pop ebx ; VA=006619ED
c3_at 0x9d1, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006619EE
c3_at 0x9d3, 1, pop ebp ; VA=006619F0
c3_at 0x9d4, 3, ret 4 ; VA=006619F1
c3_at 0x9d7, 1, push ebp ; VA=006619F4
c3_at 0x9d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006619F5
c3_at 0x9da, 3, add esp, strict byte -0x10 ; VA=006619F7
c3_at 0x9dd, 1, push ebx ; VA=006619FA
c3_at 0x9de, 5, call near 0x705944 ; VA=006619FB
c3_at 0x9e3, 3, mov edx, dword [byte ebp + 8] ; VA=00661A00
c3_at 0x9e6, 5, call near 0x7060d8 ; VA=00661A03
c3_at 0x9eb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661A08
c3_at 0x9ed, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661A0A
c3_at 0x9ef, 2, je short 0x661a1e ; VA=00661A0C
c3_at 0x9f1, 3, lea edx, [byte ebp - 0x10] ; VA=00661A0E
c3_at 0x9f4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661A11
c3_at 0x9f6, 5, call near 0x7be2ac ; VA=00661A13
c3_at 0x9fb, 3, mov eax, dword [byte ebp - 8] ; VA=00661A18
c3_at 0x9fe, 3, mov dword [byte ebp - 4], eax ; VA=00661A1B
c3_at 0xa01, 3, fld dword [byte ebp - 4] ; VA=00661A1E
c3_at 0xa04, 1, pop ebx ; VA=00661A21
c3_at 0xa05, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661A22
c3_at 0xa07, 1, pop ebp ; VA=00661A24
c3_at 0xa08, 3, ret 4 ; VA=00661A25
c3_at 0xa0b, 1, push ebp ; VA=00661A28
c3_at 0xa0c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661A29
c3_at 0xa0e, 3, add esp, strict byte -0x10 ; VA=00661A2B
c3_at 0xa11, 1, push ebx ; VA=00661A2E
c3_at 0xa12, 5, call near 0x705944 ; VA=00661A2F
c3_at 0xa17, 3, mov edx, dword [byte ebp + 8] ; VA=00661A34
c3_at 0xa1a, 5, call near 0x7060d8 ; VA=00661A37
c3_at 0xa1f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661A3C
c3_at 0xa21, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661A3E
c3_at 0xa23, 2, je short 0x661a52 ; VA=00661A40
c3_at 0xa25, 3, lea edx, [byte ebp - 0x10] ; VA=00661A42
c3_at 0xa28, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661A45
c3_at 0xa2a, 5, call near 0x7be398 ; VA=00661A47
c3_at 0xa2f, 3, mov eax, dword [byte ebp - 0x10] ; VA=00661A4C
c3_at 0xa32, 3, mov dword [byte ebp - 4], eax ; VA=00661A4F
c3_at 0xa35, 3, fld dword [byte ebp - 4] ; VA=00661A52
c3_at 0xa38, 1, pop ebx ; VA=00661A55
c3_at 0xa39, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661A56
c3_at 0xa3b, 1, pop ebp ; VA=00661A58
c3_at 0xa3c, 3, ret 4 ; VA=00661A59
c3_at 0xa3f, 1, push ebp ; VA=00661A5C
c3_at 0xa40, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661A5D
c3_at 0xa42, 3, add esp, strict byte -0x10 ; VA=00661A5F
c3_at 0xa45, 1, push ebx ; VA=00661A62
c3_at 0xa46, 5, call near 0x705944 ; VA=00661A63
c3_at 0xa4b, 3, mov edx, dword [byte ebp + 8] ; VA=00661A68
c3_at 0xa4e, 5, call near 0x7060d8 ; VA=00661A6B
c3_at 0xa53, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661A70
c3_at 0xa55, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661A72
c3_at 0xa57, 2, je short 0x661a86 ; VA=00661A74
c3_at 0xa59, 3, lea edx, [byte ebp - 0x10] ; VA=00661A76
c3_at 0xa5c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661A79
c3_at 0xa5e, 5, call near 0x7be398 ; VA=00661A7B
c3_at 0xa63, 3, mov eax, dword [byte ebp - 0xc] ; VA=00661A80
c3_at 0xa66, 3, mov dword [byte ebp - 4], eax ; VA=00661A83
c3_at 0xa69, 3, fld dword [byte ebp - 4] ; VA=00661A86
c3_at 0xa6c, 1, pop ebx ; VA=00661A89
c3_at 0xa6d, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661A8A
c3_at 0xa6f, 1, pop ebp ; VA=00661A8C
c3_at 0xa70, 3, ret 4 ; VA=00661A8D
c3_at 0xa73, 1, push ebp ; VA=00661A90
c3_at 0xa74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661A91
c3_at 0xa76, 3, add esp, strict byte -0x10 ; VA=00661A93
c3_at 0xa79, 1, push ebx ; VA=00661A96
c3_at 0xa7a, 5, call near 0x705944 ; VA=00661A97
c3_at 0xa7f, 3, mov edx, dword [byte ebp + 8] ; VA=00661A9C
c3_at 0xa82, 5, call near 0x7060d8 ; VA=00661A9F
c3_at 0xa87, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661AA4
c3_at 0xa89, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661AA6
c3_at 0xa8b, 2, je short 0x661aba ; VA=00661AA8
c3_at 0xa8d, 3, lea edx, [byte ebp - 0x10] ; VA=00661AAA
c3_at 0xa90, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661AAD
c3_at 0xa92, 5, call near 0x7be398 ; VA=00661AAF
c3_at 0xa97, 3, mov eax, dword [byte ebp - 8] ; VA=00661AB4
c3_at 0xa9a, 3, mov dword [byte ebp - 4], eax ; VA=00661AB7
c3_at 0xa9d, 3, fld dword [byte ebp - 4] ; VA=00661ABA
c3_at 0xaa0, 1, pop ebx ; VA=00661ABD
c3_at 0xaa1, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661ABE
c3_at 0xaa3, 1, pop ebp ; VA=00661AC0
c3_at 0xaa4, 3, ret 4 ; VA=00661AC1
c3_at 0xaa7, 1, push ebp ; VA=00661AC4
c3_at 0xaa8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661AC5
c3_at 0xaaa, 3, add esp, strict byte -0x10 ; VA=00661AC7
c3_at 0xaad, 1, push ebx ; VA=00661ACA
c3_at 0xaae, 5, call near 0x705944 ; VA=00661ACB
c3_at 0xab3, 3, mov edx, dword [byte ebp + 8] ; VA=00661AD0
c3_at 0xab6, 5, call near 0x7060d8 ; VA=00661AD3
c3_at 0xabb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661AD8
c3_at 0xabd, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661ADA
c3_at 0xabf, 2, je short 0x661aee ; VA=00661ADC
c3_at 0xac1, 3, lea edx, [byte ebp - 0x10] ; VA=00661ADE
c3_at 0xac4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661AE1
c3_at 0xac6, 5, call near 0x7be484 ; VA=00661AE3
c3_at 0xacb, 3, mov eax, dword [byte ebp - 0x10] ; VA=00661AE8
c3_at 0xace, 3, mov dword [byte ebp - 4], eax ; VA=00661AEB
c3_at 0xad1, 3, fld dword [byte ebp - 4] ; VA=00661AEE
c3_at 0xad4, 1, pop ebx ; VA=00661AF1
c3_at 0xad5, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661AF2
c3_at 0xad7, 1, pop ebp ; VA=00661AF4
c3_at 0xad8, 3, ret 4 ; VA=00661AF5
c3_at 0xadb, 1, push ebp ; VA=00661AF8
c3_at 0xadc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661AF9
c3_at 0xade, 3, add esp, strict byte -0x10 ; VA=00661AFB
c3_at 0xae1, 1, push ebx ; VA=00661AFE
c3_at 0xae2, 5, call near 0x705944 ; VA=00661AFF
c3_at 0xae7, 3, mov edx, dword [byte ebp + 8] ; VA=00661B04
c3_at 0xaea, 5, call near 0x7060d8 ; VA=00661B07
c3_at 0xaef, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661B0C
c3_at 0xaf1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661B0E
c3_at 0xaf3, 2, je short 0x661b22 ; VA=00661B10
c3_at 0xaf5, 3, lea edx, [byte ebp - 0x10] ; VA=00661B12
c3_at 0xaf8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661B15
c3_at 0xafa, 5, call near 0x7be484 ; VA=00661B17
c3_at 0xaff, 3, mov eax, dword [byte ebp - 0xc] ; VA=00661B1C
c3_at 0xb02, 3, mov dword [byte ebp - 4], eax ; VA=00661B1F
c3_at 0xb05, 3, fld dword [byte ebp - 4] ; VA=00661B22
c3_at 0xb08, 1, pop ebx ; VA=00661B25
c3_at 0xb09, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661B26
c3_at 0xb0b, 1, pop ebp ; VA=00661B28
c3_at 0xb0c, 3, ret 4 ; VA=00661B29
c3_at 0xb0f, 1, push ebp ; VA=00661B2C
c3_at 0xb10, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661B2D
c3_at 0xb12, 3, add esp, strict byte -0x10 ; VA=00661B2F
c3_at 0xb15, 1, push ebx ; VA=00661B32
c3_at 0xb16, 5, call near 0x705944 ; VA=00661B33
c3_at 0xb1b, 3, mov edx, dword [byte ebp + 8] ; VA=00661B38
c3_at 0xb1e, 5, call near 0x7060d8 ; VA=00661B3B
c3_at 0xb23, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661B40
c3_at 0xb25, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661B42
c3_at 0xb27, 2, je short 0x661b56 ; VA=00661B44
c3_at 0xb29, 3, lea edx, [byte ebp - 0x10] ; VA=00661B46
c3_at 0xb2c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661B49
c3_at 0xb2e, 5, call near 0x7be484 ; VA=00661B4B
c3_at 0xb33, 3, mov eax, dword [byte ebp - 8] ; VA=00661B50
c3_at 0xb36, 3, mov dword [byte ebp - 4], eax ; VA=00661B53
c3_at 0xb39, 3, fld dword [byte ebp - 4] ; VA=00661B56
c3_at 0xb3c, 1, pop ebx ; VA=00661B59
c3_at 0xb3d, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661B5A
c3_at 0xb3f, 1, pop ebp ; VA=00661B5C
c3_at 0xb40, 3, ret 4 ; VA=00661B5D
c3_at 0xb43, 1, push ebp ; VA=00661B60
c3_at 0xb44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661B61
c3_at 0xb46, 1, push ecx ; VA=00661B63
c3_at 0xb47, 5, call near 0x705944 ; VA=00661B64
c3_at 0xb4c, 3, mov edx, dword [byte ebp + 8] ; VA=00661B69
c3_at 0xb4f, 5, call near 0x7060d8 ; VA=00661B6C
c3_at 0xb54, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661B71
c3_at 0xb56, 2, je short 0x661b7e ; VA=00661B73
c3_at 0xb58, 5, call near 0x7bfc9c ; VA=00661B75
c3_at 0xb5d, 3, fstp dword [byte ebp - 4] ; VA=00661B7A
c3_at 0xb60, 1, wait ; VA=00661B7D
c3_at 0xb61, 3, fld dword [byte ebp - 4] ; VA=00661B7E
c3_at 0xb64, 1, pop ecx ; VA=00661B81
c3_at 0xb65, 1, pop ebp ; VA=00661B82
c3_at 0xb66, 3, ret 4 ; VA=00661B83
    D7_linker_align 2
c3_at 0xb6b, 1, push ebp ; VA=00661B88
c3_at 0xb6c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661B89
c3_at 0xb6e, 1, push ecx ; VA=00661B8B
c3_at 0xb6f, 5, call near 0x705944 ; VA=00661B8C
c3_at 0xb74, 3, mov edx, dword [byte ebp + 8] ; VA=00661B91
c3_at 0xb77, 5, call near 0x7060d8 ; VA=00661B94
c3_at 0xb7c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661B99
c3_at 0xb7e, 2, je short 0x661ba5 ; VA=00661B9B
c3_at 0xb80, 3, mov eax, dword [byte eax + 0x64] ; VA=00661B9D
c3_at 0xb83, 3, mov dword [byte ebp - 4], eax ; VA=00661BA0
c3_at 0xb86, 2, jmp short 0x661baa ; VA=00661BA3
c3_at 0xb88, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661BA5
c3_at 0xb8a, 3, mov dword [byte ebp - 4], eax ; VA=00661BA7
c3_at 0xb8d, 3, fld dword [byte ebp - 4] ; VA=00661BAA
c3_at 0xb90, 1, pop ecx ; VA=00661BAD
c3_at 0xb91, 1, pop ebp ; VA=00661BAE
c3_at 0xb92, 3, ret 4 ; VA=00661BAF
    D7_linker_align 2
c3_at 0xb97, 1, push ebp ; VA=00661BB4
c3_at 0xb98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661BB5
c3_at 0xb9a, 1, push ecx ; VA=00661BB7
c3_at 0xb9b, 5, call near 0x705944 ; VA=00661BB8
c3_at 0xba0, 3, mov edx, dword [byte ebp + 8] ; VA=00661BBD
c3_at 0xba3, 5, call near 0x7060d8 ; VA=00661BC0
c3_at 0xba8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661BC5
c3_at 0xbaa, 2, je short 0x661bd1 ; VA=00661BC7
c3_at 0xbac, 3, mov eax, dword [byte eax + 0x68] ; VA=00661BC9
c3_at 0xbaf, 3, mov dword [byte ebp - 4], eax ; VA=00661BCC
c3_at 0xbb2, 2, jmp short 0x661bd6 ; VA=00661BCF
c3_at 0xbb4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661BD1
c3_at 0xbb6, 3, mov dword [byte ebp - 4], eax ; VA=00661BD3
c3_at 0xbb9, 3, fld dword [byte ebp - 4] ; VA=00661BD6
c3_at 0xbbc, 1, pop ecx ; VA=00661BD9
c3_at 0xbbd, 1, pop ebp ; VA=00661BDA
c3_at 0xbbe, 3, ret 4 ; VA=00661BDB
    D7_linker_align 2
c3_at 0xbc3, 1, push ebp ; VA=00661BE0
c3_at 0xbc4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661BE1
c3_at 0xbc6, 1, push ecx ; VA=00661BE3
c3_at 0xbc7, 5, call near 0x705944 ; VA=00661BE4
c3_at 0xbcc, 3, mov edx, dword [byte ebp + 8] ; VA=00661BE9
c3_at 0xbcf, 5, call near 0x7060d8 ; VA=00661BEC
c3_at 0xbd4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661BF1
c3_at 0xbd6, 2, je short 0x661bfd ; VA=00661BF3
c3_at 0xbd8, 3, mov eax, dword [byte eax + 0x6c] ; VA=00661BF5
c3_at 0xbdb, 3, mov dword [byte ebp - 4], eax ; VA=00661BF8
c3_at 0xbde, 2, jmp short 0x661c02 ; VA=00661BFB
c3_at 0xbe0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661BFD
c3_at 0xbe2, 3, mov dword [byte ebp - 4], eax ; VA=00661BFF
c3_at 0xbe5, 3, fld dword [byte ebp - 4] ; VA=00661C02
c3_at 0xbe8, 1, pop ecx ; VA=00661C05
c3_at 0xbe9, 1, pop ebp ; VA=00661C06
c3_at 0xbea, 3, ret 4 ; VA=00661C07
    D7_linker_align 2
c3_at 0xbef, 1, push ebp ; VA=00661C0C
c3_at 0xbf0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661C0D
c3_at 0xbf2, 5, call near 0x705944 ; VA=00661C0F
c3_at 0xbf7, 3, mov edx, dword [byte ebp + 8] ; VA=00661C14
c3_at 0xbfa, 5, call near 0x7060d8 ; VA=00661C17
c3_at 0xbff, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661C1C
c3_at 0xc01, 2, je short 0x661c25 ; VA=00661C1E
c3_at 0xc03, 5, call near 0x7b39f0 ; VA=00661C20
c3_at 0xc08, 1, pop ebp ; VA=00661C25
c3_at 0xc09, 3, ret 4 ; VA=00661C26
    D7_linker_align 3
c3_at 0xc0f, 1, push ebp ; VA=00661C2C
c3_at 0xc10, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661C2D
c3_at 0xc12, 5, call near 0x705944 ; VA=00661C2F
c3_at 0xc17, 3, mov edx, dword [byte ebp + 8] ; VA=00661C34
c3_at 0xc1a, 5, call near 0x7060d8 ; VA=00661C37
c3_at 0xc1f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661C3C
c3_at 0xc21, 2, je short 0x661c49 ; VA=00661C3E
c3_at 0xc23, 3, mov eax, dword [byte eax + 0x14] ; VA=00661C40
c3_at 0xc26, 3, mov dl, byte [byte ebp + 0xc] ; VA=00661C43
c3_at 0xc29, 3, mov byte [byte eax + 0x38], dl ; VA=00661C46
c3_at 0xc2c, 1, pop ebp ; VA=00661C49
c3_at 0xc2d, 3, ret 8 ; VA=00661C4A
    D7_linker_align 3
c3_at 0xc33, 1, push ebp ; VA=00661C50
c3_at 0xc34, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661C51
c3_at 0xc36, 1, push ebx ; VA=00661C53
c3_at 0xc37, 5, call near 0x705944 ; VA=00661C54
c3_at 0xc3c, 3, mov edx, dword [byte ebp + 8] ; VA=00661C59
c3_at 0xc3f, 5, call near 0x7060d8 ; VA=00661C5C
c3_at 0xc44, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661C61
c3_at 0xc46, 2, je short 0x661c6b ; VA=00661C63
c3_at 0xc48, 3, mov eax, dword [byte eax + 0x14] ; VA=00661C65
c3_at 0xc4b, 3, mov bl, byte [byte eax + 0x38] ; VA=00661C68
c3_at 0xc4e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661C6B
c3_at 0xc50, 1, pop ebx ; VA=00661C6D
c3_at 0xc51, 1, pop ebp ; VA=00661C6E
c3_at 0xc52, 3, ret 4 ; VA=00661C6F
    D7_linker_align 2
c3_at 0xc57, 1, push ebp ; VA=00661C74
c3_at 0xc58, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661C75
c3_at 0xc5a, 1, push ecx ; VA=00661C77
c3_at 0xc5b, 5, call near 0x705944 ; VA=00661C78
c3_at 0xc60, 3, mov edx, dword [byte ebp + 8] ; VA=00661C7D
c3_at 0xc63, 5, call near 0x7060d8 ; VA=00661C80
c3_at 0xc68, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661C85
c3_at 0xc6a, 2, je short 0x661c92 ; VA=00661C87
c3_at 0xc6c, 5, call near 0x7beac4 ; VA=00661C89
c3_at 0xc71, 3, fstp dword [byte ebp - 4] ; VA=00661C8E
c3_at 0xc74, 1, wait ; VA=00661C91
c3_at 0xc75, 3, fld dword [byte ebp - 4] ; VA=00661C92
c3_at 0xc78, 1, pop ecx ; VA=00661C95
c3_at 0xc79, 1, pop ebp ; VA=00661C96
c3_at 0xc7a, 3, ret 4 ; VA=00661C97
    D7_linker_align 2
c3_at 0xc7f, 1, push ebp ; VA=00661C9C
c3_at 0xc80, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661C9D
c3_at 0xc82, 1, push ecx ; VA=00661C9F
c3_at 0xc83, 5, call near 0x705944 ; VA=00661CA0
c3_at 0xc88, 3, mov edx, dword [byte ebp + 8] ; VA=00661CA5
c3_at 0xc8b, 5, call near 0x7060d8 ; VA=00661CA8
c3_at 0xc90, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661CAD
c3_at 0xc92, 2, je short 0x661cba ; VA=00661CAF
c3_at 0xc94, 5, call near 0x7beaec ; VA=00661CB1
c3_at 0xc99, 3, fstp dword [byte ebp - 4] ; VA=00661CB6
c3_at 0xc9c, 1, wait ; VA=00661CB9
c3_at 0xc9d, 3, fld dword [byte ebp - 4] ; VA=00661CBA
c3_at 0xca0, 1, pop ecx ; VA=00661CBD
c3_at 0xca1, 1, pop ebp ; VA=00661CBE
c3_at 0xca2, 3, ret 4 ; VA=00661CBF
    D7_linker_align 2
c3_at 0xca7, 1, push ebp ; VA=00661CC4
c3_at 0xca8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661CC5
c3_at 0xcaa, 1, push ecx ; VA=00661CC7
c3_at 0xcab, 1, push ebx ; VA=00661CC8
c3_at 0xcac, 5, call near 0x705944 ; VA=00661CC9
c3_at 0xcb1, 3, mov edx, dword [byte ebp + 8] ; VA=00661CCE
c3_at 0xcb4, 5, call near 0x7060d8 ; VA=00661CD1
c3_at 0xcb9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661CD6
c3_at 0xcbb, 5, call near 0x705944 ; VA=00661CD8
c3_at 0xcc0, 3, mov edx, dword [byte ebp + 0xc] ; VA=00661CDD
c3_at 0xcc3, 5, call near 0x7060d8 ; VA=00661CE0
c3_at 0xcc8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661CE5
c3_at 0xcca, 2, je short 0x661cfc ; VA=00661CE7
c3_at 0xccc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661CE9
c3_at 0xcce, 2, je short 0x661cfc ; VA=00661CEB
c3_at 0xcd0, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00661CED
c3_at 0xcd2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661CEF
c3_at 0xcd4, 5, call near 0x7beb40 ; VA=00661CF1
c3_at 0xcd9, 3, fstp dword [byte ebp - 4] ; VA=00661CF6
c3_at 0xcdc, 1, wait ; VA=00661CF9
c3_at 0xcdd, 2, jmp short 0x661d01 ; VA=00661CFA
c3_at 0xcdf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661CFC
c3_at 0xce1, 3, mov dword [byte ebp - 4], eax ; VA=00661CFE
c3_at 0xce4, 3, fld dword [byte ebp - 4] ; VA=00661D01
c3_at 0xce7, 1, pop ebx ; VA=00661D04
c3_at 0xce8, 1, pop ecx ; VA=00661D05
c3_at 0xce9, 1, pop ebp ; VA=00661D06
c3_at 0xcea, 3, ret 8 ; VA=00661D07
    D7_linker_align 2
c3_at 0xcef, 1, push ebp ; VA=00661D0C
c3_at 0xcf0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661D0D
c3_at 0xcf2, 1, push ebx ; VA=00661D0F
c3_at 0xcf3, 5, call near 0x705944 ; VA=00661D10
c3_at 0xcf8, 3, mov edx, dword [byte ebp + 8] ; VA=00661D15
c3_at 0xcfb, 5, call near 0x7060d8 ; VA=00661D18
c3_at 0xd00, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661D1D
c3_at 0xd02, 5, call near 0x705944 ; VA=00661D1F
c3_at 0xd07, 3, mov edx, dword [byte ebp + 0xc] ; VA=00661D24
c3_at 0xd0a, 5, call near 0x7060d8 ; VA=00661D27
c3_at 0xd0f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661D2C
c3_at 0xd11, 2, je short 0x661d39 ; VA=00661D2E
c3_at 0xd13, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00661D30
c3_at 0xd15, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661D32
c3_at 0xd17, 5, call near 0x7b4578 ; VA=00661D34
c3_at 0xd1c, 1, pop ebx ; VA=00661D39
c3_at 0xd1d, 1, pop ebp ; VA=00661D3A
c3_at 0xd1e, 3, ret 8 ; VA=00661D3B
    D7_linker_align 2
c3_at 0xd23, 1, push ebp ; VA=00661D40
c3_at 0xd24, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661D41
c3_at 0xd26, 1, push ebx ; VA=00661D43
c3_at 0xd27, 1, push esi ; VA=00661D44
c3_at 0xd28, 5, call near 0x705944 ; VA=00661D45
c3_at 0xd2d, 3, mov edx, dword [byte ebp + 8] ; VA=00661D4A
c3_at 0xd30, 5, call near 0x7060d8 ; VA=00661D4D
c3_at 0xd35, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00661D52
c3_at 0xd37, 3, mov bl, byte [byte ebp + 0xc] ; VA=00661D54
c3_at 0xd3a, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00661D57
c3_at 0xd3c, 2, je short 0x661db0 ; VA=00661D59
c3_at 0xd3e, 6, cmp bl, byte [dword esi + 0xc9] ; VA=00661D5B
c3_at 0xd44, 2, je short 0x661db0 ; VA=00661D61
c3_at 0xd46, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00661D63
c3_at 0xd48, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00661D65
c3_at 0xd4a, 5, call near 0x7be014 ; VA=00661D67
c3_at 0xd4f, 5, call near 0x705944 ; VA=00661D6C
c3_at 0xd54, 3, mov eax, dword [byte eax + 0x4c] ; VA=00661D71
c3_at 0xd57, 4, cmp byte [byte eax + 0x74], strict byte 2 ; VA=00661D74
c3_at 0xd5b, 2, jne short 0x661db0 ; VA=00661D78
c3_at 0xd5d, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=00661D7A
c3_at 0xd5f, 2, je short 0x661d98 ; VA=00661D7C
c3_at 0xd61, 5, call near 0x705944 ; VA=00661D7E
c3_at 0xd66, 3, mov eax, dword [byte eax + 0x4c] ; VA=00661D83
c3_at 0xd69, 3, mov eax, dword [byte eax + 0x68] ; VA=00661D86
c3_at 0xd6c, 6, mov eax, dword [dword eax + 0xf0] ; VA=00661D89
c3_at 0xd72, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00661D8F
c3_at 0xd74, 2, mov ecx, dword [eax] ; VA=00661D91
c3_at 0xd76, 3, call dword [byte ecx + 4] ; VA=00661D93
c3_at 0xd79, 2, jmp short 0x661db0 ; VA=00661D96
c3_at 0xd7b, 5, call near 0x705944 ; VA=00661D98
c3_at 0xd80, 3, mov eax, dword [byte eax + 0x4c] ; VA=00661D9D
c3_at 0xd83, 3, mov eax, dword [byte eax + 0x68] ; VA=00661DA0
c3_at 0xd86, 6, mov eax, dword [dword eax + 0xf0] ; VA=00661DA3
c3_at 0xd8c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00661DA9
c3_at 0xd8e, 2, mov ecx, dword [eax] ; VA=00661DAB
c3_at 0xd90, 3, call dword [byte ecx + 8] ; VA=00661DAD
c3_at 0xd93, 1, pop esi ; VA=00661DB0
c3_at 0xd94, 1, pop ebx ; VA=00661DB1
c3_at 0xd95, 1, pop ebp ; VA=00661DB2
c3_at 0xd96, 3, ret 8 ; VA=00661DB3
    D7_linker_align 2
c3_at 0xd9b, 1, push ebp ; VA=00661DB8
c3_at 0xd9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661DB9
c3_at 0xd9e, 5, call near 0x705944 ; VA=00661DBB
c3_at 0xda3, 3, mov edx, dword [byte ebp + 8] ; VA=00661DC0
c3_at 0xda6, 5, call near 0x7060d8 ; VA=00661DC3
c3_at 0xdab, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661DC8
c3_at 0xdad, 2, je short 0x661dd4 ; VA=00661DCA
c3_at 0xdaf, 6, mov al, byte [dword eax + 0xc9] ; VA=00661DCC
c3_at 0xdb5, 2, jmp short 0x661dd6 ; VA=00661DD2
c3_at 0xdb7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661DD4
c3_at 0xdb9, 1, pop ebp ; VA=00661DD6
c3_at 0xdba, 3, ret 4 ; VA=00661DD7
    D7_linker_align 2
c3_at 0xdbf, 1, push ebp ; VA=00661DDC
c3_at 0xdc0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661DDD
c3_at 0xdc2, 1, push ebx ; VA=00661DDF
c3_at 0xdc3, 5, call near 0x705944 ; VA=00661DE0
c3_at 0xdc8, 3, mov edx, dword [byte ebp + 8] ; VA=00661DE5
c3_at 0xdcb, 5, call near 0x7060d8 ; VA=00661DE8
c3_at 0xdd0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661DED
c3_at 0xdd2, 5, call near 0x705944 ; VA=00661DEF
c3_at 0xdd7, 3, mov edx, dword [byte ebp + 0xc] ; VA=00661DF4
c3_at 0xdda, 5, call near 0x706090 ; VA=00661DF7
c3_at 0xddf, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00661DFC
c3_at 0xde1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661DFE
c3_at 0xde3, 2, je short 0x661e15 ; VA=00661E00
c3_at 0xde5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661E02
c3_at 0xde7, 2, je short 0x661e15 ; VA=00661E04
c3_at 0xde9, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00661E06
c3_at 0xdec, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00661E09
c3_at 0xdee, 3, mov eax, dword [byte ebx + 0x14] ; VA=00661E0B
c3_at 0xdf1, 5, call near 0x7c2050 ; VA=00661E0E
c3_at 0xdf6, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00661E13
c3_at 0xdf8, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=00661E15
c3_at 0xdfa, 1, pop ebx ; VA=00661E17
c3_at 0xdfb, 1, pop ebp ; VA=00661E18
c3_at 0xdfc, 3, ret 0xc ; VA=00661E19
c3_at 0xdff, 1, push ebp ; VA=00661E1C
c3_at 0xe00, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661E1D
c3_at 0xe02, 1, push ebx ; VA=00661E1F
c3_at 0xe03, 5, call near 0x705944 ; VA=00661E20
c3_at 0xe08, 3, mov edx, dword [byte ebp + 8] ; VA=00661E25
c3_at 0xe0b, 5, call near 0x7060d8 ; VA=00661E28
c3_at 0xe10, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661E2D
c3_at 0xe12, 5, call near 0x705944 ; VA=00661E2F
c3_at 0xe17, 3, mov edx, dword [byte ebp + 0xc] ; VA=00661E34
c3_at 0xe1a, 5, call near 0x706090 ; VA=00661E37
c3_at 0xe1f, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00661E3C
c3_at 0xe21, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661E3E
c3_at 0xe23, 2, je short 0x661e55 ; VA=00661E40
c3_at 0xe25, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661E42
c3_at 0xe27, 2, je short 0x661e55 ; VA=00661E44
c3_at 0xe29, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00661E46
c3_at 0xe2c, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00661E49
c3_at 0xe2e, 3, mov eax, dword [byte ebx + 0x14] ; VA=00661E4B
c3_at 0xe31, 5, call near 0x7c20f0 ; VA=00661E4E
c3_at 0xe36, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00661E53
c3_at 0xe38, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=00661E55
c3_at 0xe3a, 1, pop ebx ; VA=00661E57
c3_at 0xe3b, 1, pop ebp ; VA=00661E58
c3_at 0xe3c, 3, ret 0xc ; VA=00661E59
c3_at 0xe3f, 1, push ebp ; VA=00661E5C
c3_at 0xe40, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661E5D
c3_at 0xe42, 1, push ebx ; VA=00661E5F
c3_at 0xe43, 5, call near 0x705944 ; VA=00661E60
c3_at 0xe48, 3, mov edx, dword [byte ebp + 8] ; VA=00661E65
c3_at 0xe4b, 5, call near 0x7060d8 ; VA=00661E68
c3_at 0xe50, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661E6D
c3_at 0xe52, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661E6F
c3_at 0xe54, 2, je short 0x661e83 ; VA=00661E71
c3_at 0xe56, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00661E73
c3_at 0xe59, 3, mov edx, dword [byte ebp + 0x10] ; VA=00661E76
c3_at 0xe5c, 3, mov eax, dword [byte ebx + 0x14] ; VA=00661E79
c3_at 0xe5f, 5, call near 0x7c126c ; VA=00661E7C
c3_at 0xe64, 2, jmp short 0x661e85 ; VA=00661E81
c3_at 0xe66, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661E83
c3_at 0xe68, 1, pop ebx ; VA=00661E85
c3_at 0xe69, 1, pop ebp ; VA=00661E86
c3_at 0xe6a, 3, ret 0xc ; VA=00661E87
    D7_linker_align 2
c3_at 0xe6f, 1, push ebp ; VA=00661E8C
c3_at 0xe70, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661E8D
c3_at 0xe72, 1, push ebx ; VA=00661E8F
c3_at 0xe73, 5, call near 0x705944 ; VA=00661E90
c3_at 0xe78, 3, mov edx, dword [byte ebp + 8] ; VA=00661E95
c3_at 0xe7b, 5, call near 0x7060d8 ; VA=00661E98
c3_at 0xe80, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661E9D
c3_at 0xe82, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661E9F
c3_at 0xe84, 2, je short 0x661ebb ; VA=00661EA1
c3_at 0xe86, 3, mov al, byte [byte ebp + 0x18] ; VA=00661EA3
c3_at 0xe89, 1, push eax ; VA=00661EA6
c3_at 0xe8a, 3, mov al, byte [byte ebp + 0x14] ; VA=00661EA7
c3_at 0xe8d, 1, push eax ; VA=00661EAA
c3_at 0xe8e, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00661EAB
c3_at 0xe91, 3, mov edx, dword [byte ebp + 0x10] ; VA=00661EAE
c3_at 0xe94, 3, mov eax, dword [byte ebx + 0x14] ; VA=00661EB1
c3_at 0xe97, 5, call near 0x7c1290 ; VA=00661EB4
c3_at 0xe9c, 2, jmp short 0x661ebd ; VA=00661EB9
c3_at 0xe9e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661EBB
c3_at 0xea0, 1, pop ebx ; VA=00661EBD
c3_at 0xea1, 1, pop ebp ; VA=00661EBE
c3_at 0xea2, 3, ret 0x14 ; VA=00661EBF
    D7_linker_align 2
c3_at 0xea7, 1, push ebp ; VA=00661EC4
c3_at 0xea8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661EC5
c3_at 0xeaa, 5, call near 0x705944 ; VA=00661EC7
c3_at 0xeaf, 3, mov edx, dword [byte ebp + 8] ; VA=00661ECC
c3_at 0xeb2, 5, call near 0x7060d8 ; VA=00661ECF
c3_at 0xeb7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661ED4
c3_at 0xeb9, 2, je short 0x661edd ; VA=00661ED6
c3_at 0xebb, 5, call near 0x7b7264 ; VA=00661ED8
c3_at 0xec0, 1, pop ebp ; VA=00661EDD
c3_at 0xec1, 3, ret 4 ; VA=00661EDE
    D7_linker_align 3
c3_at 0xec7, 1, push ebp ; VA=00661EE4
c3_at 0xec8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661EE5
c3_at 0xeca, 5, call near 0x705944 ; VA=00661EE7
c3_at 0xecf, 3, mov edx, dword [byte ebp + 8] ; VA=00661EEC
c3_at 0xed2, 5, call near 0x7060d8 ; VA=00661EEF
c3_at 0xed7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00661EF4
c3_at 0xed9, 2, je short 0x661f02 ; VA=00661EF6
c3_at 0xedb, 3, mov eax, dword [byte eax + 0x14] ; VA=00661EF8
c3_at 0xede, 5, call near 0x7c16dc ; VA=00661EFB
c3_at 0xee3, 2, jmp short 0x661f04 ; VA=00661F00
c3_at 0xee5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661F02
c3_at 0xee7, 1, pop ebp ; VA=00661F04
c3_at 0xee8, 3, ret 4 ; VA=00661F05
c3_at 0xeeb, 1, push ebp ; VA=00661F08
c3_at 0xeec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661F09
c3_at 0xeee, 3, add esp, strict byte -0x10 ; VA=00661F0B
c3_at 0xef1, 1, push ebx ; VA=00661F0E
c3_at 0xef2, 5, call near 0x705944 ; VA=00661F0F
c3_at 0xef7, 3, mov edx, dword [byte ebp + 8] ; VA=00661F14
c3_at 0xefa, 5, call near 0x7060d8 ; VA=00661F17
c3_at 0xeff, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661F1C
c3_at 0xf01, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661F1E
c3_at 0xf03, 2, je short 0x661f34 ; VA=00661F20
c3_at 0xf05, 3, lea edx, [byte ebp - 0x10] ; VA=00661F22
c3_at 0xf08, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661F25
c3_at 0xf0a, 5, call near 0x7b40c4 ; VA=00661F27
c3_at 0xf0f, 3, mov eax, dword [byte ebp - 0x10] ; VA=00661F2C
c3_at 0xf12, 3, mov dword [byte ebp - 4], eax ; VA=00661F2F
c3_at 0xf15, 2, jmp short 0x661f39 ; VA=00661F32
c3_at 0xf17, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661F34
c3_at 0xf19, 3, mov dword [byte ebp - 4], eax ; VA=00661F36
c3_at 0xf1c, 3, fld dword [byte ebp - 4] ; VA=00661F39
c3_at 0xf1f, 1, pop ebx ; VA=00661F3C
c3_at 0xf20, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661F3D
c3_at 0xf22, 1, pop ebp ; VA=00661F3F
c3_at 0xf23, 3, ret 4 ; VA=00661F40
    D7_linker_align 1
c3_at 0xf27, 1, push ebp ; VA=00661F44
c3_at 0xf28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661F45
c3_at 0xf2a, 3, add esp, strict byte -0x10 ; VA=00661F47
c3_at 0xf2d, 1, push ebx ; VA=00661F4A
c3_at 0xf2e, 5, call near 0x705944 ; VA=00661F4B
c3_at 0xf33, 3, mov edx, dword [byte ebp + 8] ; VA=00661F50
c3_at 0xf36, 5, call near 0x7060d8 ; VA=00661F53
c3_at 0xf3b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661F58
c3_at 0xf3d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661F5A
c3_at 0xf3f, 2, je short 0x661f70 ; VA=00661F5C
c3_at 0xf41, 3, lea edx, [byte ebp - 0x10] ; VA=00661F5E
c3_at 0xf44, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661F61
c3_at 0xf46, 5, call near 0x7b40c4 ; VA=00661F63
c3_at 0xf4b, 3, mov eax, dword [byte ebp - 8] ; VA=00661F68
c3_at 0xf4e, 3, mov dword [byte ebp - 4], eax ; VA=00661F6B
c3_at 0xf51, 2, jmp short 0x661f75 ; VA=00661F6E
c3_at 0xf53, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661F70
c3_at 0xf55, 3, mov dword [byte ebp - 4], eax ; VA=00661F72
c3_at 0xf58, 3, fld dword [byte ebp - 4] ; VA=00661F75
c3_at 0xf5b, 1, pop ebx ; VA=00661F78
c3_at 0xf5c, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661F79
c3_at 0xf5e, 1, pop ebp ; VA=00661F7B
c3_at 0xf5f, 3, ret 4 ; VA=00661F7C
    D7_linker_align 1
c3_at 0xf63, 1, push ebp ; VA=00661F80
c3_at 0xf64, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661F81
c3_at 0xf66, 3, add esp, strict byte -0x10 ; VA=00661F83
c3_at 0xf69, 1, push ebx ; VA=00661F86
c3_at 0xf6a, 5, call near 0x705944 ; VA=00661F87
c3_at 0xf6f, 3, mov edx, dword [byte ebp + 8] ; VA=00661F8C
c3_at 0xf72, 5, call near 0x7060d8 ; VA=00661F8F
c3_at 0xf77, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661F94
c3_at 0xf79, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661F96
c3_at 0xf7b, 2, je short 0x661fac ; VA=00661F98
c3_at 0xf7d, 3, lea edx, [byte ebp - 0x10] ; VA=00661F9A
c3_at 0xf80, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661F9D
c3_at 0xf82, 5, call near 0x7b4218 ; VA=00661F9F
c3_at 0xf87, 3, mov eax, dword [byte ebp - 0x10] ; VA=00661FA4
c3_at 0xf8a, 3, mov dword [byte ebp - 4], eax ; VA=00661FA7
c3_at 0xf8d, 2, jmp short 0x661fb1 ; VA=00661FAA
c3_at 0xf8f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661FAC
c3_at 0xf91, 3, mov dword [byte ebp - 4], eax ; VA=00661FAE
c3_at 0xf94, 3, fld dword [byte ebp - 4] ; VA=00661FB1
c3_at 0xf97, 1, pop ebx ; VA=00661FB4
c3_at 0xf98, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661FB5
c3_at 0xf9a, 1, pop ebp ; VA=00661FB7
c3_at 0xf9b, 3, ret 4 ; VA=00661FB8
    D7_linker_align 1
c3_at 0xf9f, 1, push ebp ; VA=00661FBC
c3_at 0xfa0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661FBD
c3_at 0xfa2, 3, add esp, strict byte -0x10 ; VA=00661FBF
c3_at 0xfa5, 1, push ebx ; VA=00661FC2
c3_at 0xfa6, 5, call near 0x705944 ; VA=00661FC3
c3_at 0xfab, 3, mov edx, dword [byte ebp + 8] ; VA=00661FC8
c3_at 0xfae, 5, call near 0x7060d8 ; VA=00661FCB
c3_at 0xfb3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00661FD0
c3_at 0xfb5, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00661FD2
c3_at 0xfb7, 2, je short 0x661fe8 ; VA=00661FD4
c3_at 0xfb9, 3, lea edx, [byte ebp - 0x10] ; VA=00661FD6
c3_at 0xfbc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00661FD9
c3_at 0xfbe, 5, call near 0x7b4218 ; VA=00661FDB
c3_at 0xfc3, 3, mov eax, dword [byte ebp - 8] ; VA=00661FE0
c3_at 0xfc6, 3, mov dword [byte ebp - 4], eax ; VA=00661FE3
c3_at 0xfc9, 2, jmp short 0x661fed ; VA=00661FE6
c3_at 0xfcb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00661FE8
c3_at 0xfcd, 3, mov dword [byte ebp - 4], eax ; VA=00661FEA
c3_at 0xfd0, 3, fld dword [byte ebp - 4] ; VA=00661FED
c3_at 0xfd3, 1, pop ebx ; VA=00661FF0
c3_at 0xfd4, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00661FF1
c3_at 0xfd6, 1, pop ebp ; VA=00661FF3
c3_at 0xfd7, 3, ret 4 ; VA=00661FF4
    D7_linker_align 1
c3_at 0xfdb, 1, push ebp ; VA=00661FF8
c3_at 0xfdc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00661FF9
c3_at 0xfde, 5, call near 0x705944 ; VA=00661FFB
c3_at 0xfe3, 3, mov edx, dword [byte ebp + 8] ; VA=00662000
c3_at 0xfe6, 5, call near 0x7060d8 ; VA=00662003
c3_at 0xfeb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662008
c3_at 0xfed, 2, je short 0x662011 ; VA=0066200A
c3_at 0xfef, 5, call near 0x7b3c28 ; VA=0066200C
c3_at 0xff4, 1, pop ebp ; VA=00662011
c3_at 0xff5, 3, ret 4 ; VA=00662012
    D7_linker_align 3
c3_at 0xffb, 1, push ebp ; VA=00662018
c3_at 0xffc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662019
c3_at 0xffe, 1, push ebx ; VA=0066201B
c3_at 0xfff, 1, push esi ; VA=0066201C
c3_at 0x1000, 1, push edi ; VA=0066201D
c3_at 0x1001, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0066201E
c3_at 0x1003, 5, call near 0x705944 ; VA=00662020
c3_at 0x1008, 3, mov edx, dword [byte ebp + 8] ; VA=00662025
c3_at 0x100b, 5, call near 0x7060d8 ; VA=00662028
c3_at 0x1010, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0066202D
c3_at 0x1012, 5, call near 0x705944 ; VA=0066202F
c3_at 0x1017, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662034
c3_at 0x101a, 5, call near 0x7060d8 ; VA=00662037
c3_at 0x101f, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0066203C
c3_at 0x1021, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=0066203E
c3_at 0x1023, 2, je short 0x66205d ; VA=00662040
c3_at 0x1025, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00662042
c3_at 0x1027, 2, je short 0x66205d ; VA=00662044
c3_at 0x1029, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662046
c3_at 0x102b, 5, call near 0x7b049c ; VA=00662048
c3_at 0x1030, 1, push eax ; VA=0066204D
c3_at 0x1031, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0066204E
c3_at 0x1033, 5, call near 0x7b049c ; VA=00662050
c3_at 0x1038, 1, pop edx ; VA=00662055
c3_at 0x1039, 5, call near 0x78ebd8 ; VA=00662056
c3_at 0x103e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066205B
c3_at 0x1040, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066205D
c3_at 0x1042, 1, pop edi ; VA=0066205F
c3_at 0x1043, 1, pop esi ; VA=00662060
c3_at 0x1044, 1, pop ebx ; VA=00662061
c3_at 0x1045, 1, pop ebp ; VA=00662062
c3_at 0x1046, 3, ret 8 ; VA=00662063
    D7_linker_align 2
c3_at 0x104b, 1, push ebp ; VA=00662068
c3_at 0x104c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662069
c3_at 0x104e, 5, call near 0x705944 ; VA=0066206B
c3_at 0x1053, 3, mov edx, dword [byte ebp + 8] ; VA=00662070
c3_at 0x1056, 5, call near 0x7060d8 ; VA=00662073
c3_at 0x105b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662078
c3_at 0x105d, 2, je short 0x662089 ; VA=0066207A
c3_at 0x105f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0066207C
c3_at 0x1062, 3, mov eax, dword [byte eax + 0x18] ; VA=0066207F
c3_at 0x1065, 5, call near 0x86409c ; VA=00662082
c3_at 0x106a, 2, jmp short 0x66208b ; VA=00662087
c3_at 0x106c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662089
c3_at 0x106e, 1, pop ebp ; VA=0066208B
c3_at 0x106f, 3, ret 8 ; VA=0066208C
    D7_linker_align 1
c3_at 0x1073, 1, push ebp ; VA=00662090
c3_at 0x1074, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662091
c3_at 0x1076, 5, call near 0x705944 ; VA=00662093
c3_at 0x107b, 3, mov edx, dword [byte ebp + 8] ; VA=00662098
c3_at 0x107e, 5, call near 0x7060d8 ; VA=0066209B
c3_at 0x1083, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006620A0
c3_at 0x1085, 2, je short 0x6620b2 ; VA=006620A2
c3_at 0x1087, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006620A4
c3_at 0x108a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006620A7
c3_at 0x108d, 3, mov eax, dword [byte eax + 0x18] ; VA=006620AA
c3_at 0x1090, 5, call near 0x8640f4 ; VA=006620AD
c3_at 0x1095, 1, pop ebp ; VA=006620B2
c3_at 0x1096, 3, ret 0xc ; VA=006620B3
    D7_linker_align 2
c3_at 0x109b, 1, push ebp ; VA=006620B8
c3_at 0x109c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006620B9
c3_at 0x109e, 1, push ebx ; VA=006620BB
c3_at 0x109f, 5, call near 0x705944 ; VA=006620BC
c3_at 0x10a4, 3, mov edx, dword [byte ebp + 8] ; VA=006620C1
c3_at 0x10a7, 5, call near 0x7060d8 ; VA=006620C4
c3_at 0x10ac, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006620C9
c3_at 0x10ae, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006620CB
c3_at 0x10b0, 2, je short 0x6620fc ; VA=006620CD
c3_at 0x10b2, 3, push dword [byte ebp + 0xc] ; VA=006620CF
c3_at 0x10b5, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006620D2
c3_at 0x10b7, 3, mov eax, dword [byte ebx + 0x38] ; VA=006620D4
c3_at 0x10ba, 5, call near 0x890d34 ; VA=006620D7
c3_at 0x10bf, 3, push dword [byte ebp + 0x10] ; VA=006620DC
c3_at 0x10c2, 5, mov edx, strict dword 1 ; VA=006620DF
c3_at 0x10c7, 3, mov eax, dword [byte ebx + 0x38] ; VA=006620E4
c3_at 0x10ca, 5, call near 0x890d34 ; VA=006620E7
c3_at 0x10cf, 3, push dword [byte ebp + 0x14] ; VA=006620EC
c3_at 0x10d2, 5, mov edx, strict dword 2 ; VA=006620EF
c3_at 0x10d7, 3, mov eax, dword [byte ebx + 0x38] ; VA=006620F4
c3_at 0x10da, 5, call near 0x890d34 ; VA=006620F7
c3_at 0x10df, 1, pop ebx ; VA=006620FC
c3_at 0x10e0, 1, pop ebp ; VA=006620FD
c3_at 0x10e1, 3, ret 0x10 ; VA=006620FE
    D7_linker_align 3
c3_at 0x10e7, 1, push ebp ; VA=00662104
c3_at 0x10e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662105
c3_at 0x10ea, 1, push ecx ; VA=00662107
c3_at 0x10eb, 5, call near 0x705944 ; VA=00662108
c3_at 0x10f0, 3, mov edx, dword [byte ebp + 8] ; VA=0066210D
c3_at 0x10f3, 5, call near 0x7060d8 ; VA=00662110
c3_at 0x10f8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662115
c3_at 0x10fa, 2, je short 0x66212a ; VA=00662117
c3_at 0x10fc, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662119
c3_at 0x10ff, 3, mov eax, dword [byte eax + 0x18] ; VA=0066211C
c3_at 0x1102, 5, call near 0x863fdc ; VA=0066211F
c3_at 0x1107, 3, fstp dword [byte ebp - 4] ; VA=00662124
c3_at 0x110a, 1, wait ; VA=00662127
c3_at 0x110b, 2, jmp short 0x66212f ; VA=00662128
c3_at 0x110d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066212A
c3_at 0x110f, 3, mov dword [byte ebp - 4], eax ; VA=0066212C
c3_at 0x1112, 3, fld dword [byte ebp - 4] ; VA=0066212F
c3_at 0x1115, 1, pop ecx ; VA=00662132
c3_at 0x1116, 1, pop ebp ; VA=00662133
c3_at 0x1117, 3, ret 8 ; VA=00662134
    D7_linker_align 1
c3_at 0x111b, 1, push ebp ; VA=00662138
c3_at 0x111c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662139
c3_at 0x111e, 5, call near 0x705944 ; VA=0066213B
c3_at 0x1123, 3, mov edx, dword [byte ebp + 8] ; VA=00662140
c3_at 0x1126, 5, call near 0x7060d8 ; VA=00662143
c3_at 0x112b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662148
c3_at 0x112d, 2, je short 0x66215a ; VA=0066214A
c3_at 0x112f, 3, push dword [byte ebp + 0x10] ; VA=0066214C
c3_at 0x1132, 3, mov edx, dword [byte ebp + 0xc] ; VA=0066214F
c3_at 0x1135, 3, mov eax, dword [byte eax + 0x18] ; VA=00662152
c3_at 0x1138, 5, call near 0x864040 ; VA=00662155
c3_at 0x113d, 1, pop ebp ; VA=0066215A
c3_at 0x113e, 3, ret 0xc ; VA=0066215B
    D7_linker_align 2
c3_at 0x1143, 1, push ebp ; VA=00662160
c3_at 0x1144, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662161
c3_at 0x1146, 5, call near 0x705944 ; VA=00662163
c3_at 0x114b, 3, mov edx, dword [byte ebp + 8] ; VA=00662168
c3_at 0x114e, 5, call near 0x7060d8 ; VA=0066216B
c3_at 0x1153, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662170
c3_at 0x1155, 2, je short 0x66217b ; VA=00662172
c3_at 0x1157, 5, call near 0x7bdf54 ; VA=00662174
c3_at 0x115c, 2, jmp short 0x66217d ; VA=00662179
c3_at 0x115e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066217B
c3_at 0x1160, 1, pop ebp ; VA=0066217D
c3_at 0x1161, 3, ret 4 ; VA=0066217E
    D7_linker_align 3
c3_at 0x1167, 1, push ebp ; VA=00662184
c3_at 0x1168, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662185
c3_at 0x116a, 5, call near 0x705944 ; VA=00662187
c3_at 0x116f, 3, mov edx, dword [byte ebp + 8] ; VA=0066218C
c3_at 0x1172, 5, call near 0x7060d8 ; VA=0066218F
c3_at 0x1177, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662194
c3_at 0x1179, 2, je short 0x66219d ; VA=00662196
c3_at 0x117b, 5, call near 0x7bdf60 ; VA=00662198
c3_at 0x1180, 1, pop ebp ; VA=0066219D
c3_at 0x1181, 3, ret 4 ; VA=0066219E
    D7_linker_align 3
c3_at 0x1187, 1, push ebp ; VA=006621A4
c3_at 0x1188, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006621A5
c3_at 0x118a, 5, call near 0x705944 ; VA=006621A7
c3_at 0x118f, 3, mov edx, dword [byte ebp + 8] ; VA=006621AC
c3_at 0x1192, 5, call near 0x7060d8 ; VA=006621AF
c3_at 0x1197, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006621B4
c3_at 0x1199, 2, je short 0x6621c9 ; VA=006621B6
c3_at 0x119b, 3, push dword [byte ebp + 0xc] ; VA=006621B8
c3_at 0x119e, 3, push dword [byte ebp + 0x10] ; VA=006621BB
c3_at 0x11a1, 3, push dword [byte ebp + 0x14] ; VA=006621BE
c3_at 0x11a4, 3, push dword [byte ebp + 0x18] ; VA=006621C1
c3_at 0x11a7, 5, call near 0x7bdf6c ; VA=006621C4
c3_at 0x11ac, 1, pop ebp ; VA=006621C9
c3_at 0x11ad, 3, ret 0x14 ; VA=006621CA
    D7_linker_align 3
c3_at 0x11b3, 1, push ebp ; VA=006621D0
c3_at 0x11b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006621D1
c3_at 0x11b6, 1, push ebx ; VA=006621D3
c3_at 0x11b7, 5, call near 0x705944 ; VA=006621D4
c3_at 0x11bc, 3, mov edx, dword [byte ebp + 8] ; VA=006621D9
c3_at 0x11bf, 5, call near 0x7060d8 ; VA=006621DC
c3_at 0x11c4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006621E1
c3_at 0x11c6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006621E3
c3_at 0x11c8, 2, je short 0x6621f3 ; VA=006621E5
c3_at 0x11ca, 3, mov edx, dword [byte ebp + 0xc] ; VA=006621E7
c3_at 0x11cd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006621EA
c3_at 0x11cf, 5, call near 0x7bdf28 ; VA=006621EC
c3_at 0x11d4, 2, jmp short 0x6621f5 ; VA=006621F1
c3_at 0x11d6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006621F3
c3_at 0x11d8, 1, pop ebx ; VA=006621F5
c3_at 0x11d9, 1, pop ebp ; VA=006621F6
c3_at 0x11da, 3, ret 8 ; VA=006621F7
    D7_linker_align 2
c3_at 0x11df, 1, push ebp ; VA=006621FC
c3_at 0x11e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006621FD
c3_at 0x11e2, 3, add esp, strict byte -0xc ; VA=006621FF
c3_at 0x11e5, 1, push ebx ; VA=00662202
c3_at 0x11e6, 5, call near 0x705944 ; VA=00662203
c3_at 0x11eb, 3, mov edx, dword [byte ebp + 8] ; VA=00662208
c3_at 0x11ee, 5, call near 0x7060d8 ; VA=0066220B
c3_at 0x11f3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662210
c3_at 0x11f5, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00662212
c3_at 0x11f7, 2, je short 0x662233 ; VA=00662214
c3_at 0x11f9, 3, push dword [byte ebp + 0xc] ; VA=00662216
c3_at 0x11fc, 3, lea eax, [byte ebp - 0xc] ; VA=00662219
c3_at 0x11ff, 5, call near 0x510464 ; VA=0066221C
c3_at 0x1204, 3, mov eax, dword [byte ebp - 0xc] ; VA=00662221
c3_at 0x1207, 3, mov dword [byte ebx + 0x70], eax ; VA=00662224
c3_at 0x120a, 3, mov eax, dword [byte ebp - 8] ; VA=00662227
c3_at 0x120d, 3, mov dword [byte ebx + 0x74], eax ; VA=0066222A
c3_at 0x1210, 3, mov eax, dword [byte ebp - 4] ; VA=0066222D
c3_at 0x1213, 3, mov dword [byte ebx + 0x78], eax ; VA=00662230
c3_at 0x1216, 1, pop ebx ; VA=00662233
c3_at 0x1217, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00662234
c3_at 0x1219, 1, pop ebp ; VA=00662236
c3_at 0x121a, 3, ret 8 ; VA=00662237
    D7_linker_align 2
c3_at 0x121f, 1, push ebp ; VA=0066223C
c3_at 0x1220, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066223D
c3_at 0x1222, 1, push ecx ; VA=0066223F
c3_at 0x1223, 5, call near 0x705944 ; VA=00662240
c3_at 0x1228, 3, mov edx, dword [byte ebp + 8] ; VA=00662245
c3_at 0x122b, 5, call near 0x7060d8 ; VA=00662248
c3_at 0x1230, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066224D
c3_at 0x1232, 2, je short 0x66225c ; VA=0066224F
c3_at 0x1234, 5, call near 0x7b45d0 ; VA=00662251
c3_at 0x1239, 3, fstp dword [byte ebp - 4] ; VA=00662256
c3_at 0x123c, 1, wait ; VA=00662259
c3_at 0x123d, 2, jmp short 0x662261 ; VA=0066225A
c3_at 0x123f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066225C
c3_at 0x1241, 3, mov dword [byte ebp - 4], eax ; VA=0066225E
c3_at 0x1244, 3, fld dword [byte ebp - 4] ; VA=00662261
c3_at 0x1247, 1, pop ecx ; VA=00662264
c3_at 0x1248, 1, pop ebp ; VA=00662265
c3_at 0x1249, 3, ret 4 ; VA=00662266
    D7_linker_align 3
c3_at 0x124f, 1, push ebp ; VA=0066226C
c3_at 0x1250, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066226D
c3_at 0x1252, 1, push ecx ; VA=0066226F
c3_at 0x1253, 5, call near 0x705944 ; VA=00662270
c3_at 0x1258, 3, mov edx, dword [byte ebp + 8] ; VA=00662275
c3_at 0x125b, 5, call near 0x7060d8 ; VA=00662278
c3_at 0x1260, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066227D
c3_at 0x1262, 2, je short 0x66228c ; VA=0066227F
c3_at 0x1264, 5, call near 0x7b4644 ; VA=00662281
c3_at 0x1269, 3, fstp dword [byte ebp - 4] ; VA=00662286
c3_at 0x126c, 1, wait ; VA=00662289
c3_at 0x126d, 2, jmp short 0x662293 ; VA=0066228A
c3_at 0x126f, 7, mov dword [byte ebp - 4], strict dword 0x43340000 ; VA=0066228C
c3_at 0x1276, 3, fld dword [byte ebp - 4] ; VA=00662293
c3_at 0x1279, 1, pop ecx ; VA=00662296
c3_at 0x127a, 1, pop ebp ; VA=00662297
c3_at 0x127b, 3, ret 4 ; VA=00662298
    D7_linker_align 1
c3_at 0x127f, 1, push ebp ; VA=0066229C
c3_at 0x1280, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066229D
c3_at 0x1282, 1, push ebx ; VA=0066229F
c3_at 0x1283, 5, call near 0x705944 ; VA=006622A0
c3_at 0x1288, 3, mov edx, dword [byte ebp + 8] ; VA=006622A5
c3_at 0x128b, 5, call near 0x7060d8 ; VA=006622A8
c3_at 0x1290, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006622AD
c3_at 0x1292, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006622AF
c3_at 0x1294, 2, je short 0x6622c2 ; VA=006622B1
c3_at 0x1296, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006622B3
c3_at 0x1298, 5, call near 0x7b1f4c ; VA=006622B5
c3_at 0x129d, 3, mov edx, dword [byte ebx + 0x14] ; VA=006622BA
c3_at 0x12a0, 3, sub eax, dword [byte edx + 0xc] ; VA=006622BD
c3_at 0x12a3, 2, jmp short 0x6622c4 ; VA=006622C0
c3_at 0x12a5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006622C2
c3_at 0x12a7, 1, pop ebx ; VA=006622C4
c3_at 0x12a8, 1, pop ebp ; VA=006622C5
c3_at 0x12a9, 3, ret 4 ; VA=006622C6
    D7_linker_align 3
c3_at 0x12af, 1, push ebp ; VA=006622CC
c3_at 0x12b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006622CD
c3_at 0x12b2, 1, push ecx ; VA=006622CF
c3_at 0x12b3, 1, push ebx ; VA=006622D0
c3_at 0x12b4, 1, push esi ; VA=006622D1
c3_at 0x12b5, 1, push edi ; VA=006622D2
c3_at 0x12b6, 3, mov edi, dword [byte ebp + 0x10] ; VA=006622D3
c3_at 0x12b9, 3, mov esi, dword [byte ebp + 0xc] ; VA=006622D6
c3_at 0x12bc, 5, call near 0x705944 ; VA=006622D9
c3_at 0x12c1, 3, mov edx, dword [byte ebp + 8] ; VA=006622DE
c3_at 0x12c4, 5, call near 0x706090 ; VA=006622E1
c3_at 0x12c9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006622E6
c3_at 0x12cb, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006622E8
c3_at 0x12cd, 2, je short 0x66232a ; VA=006622EA
c3_at 0x12cf, 7, cmp dword [dword ebx + 0xac], strict byte 0 ; VA=006622EC
c3_at 0x12d6, 2, je short 0x66232a ; VA=006622F3
c3_at 0x12d8, 6, mov eax, dword [dword ebx + 0xac] ; VA=006622F5
c3_at 0x12de, 3, mov eax, dword [byte eax + 0x14] ; VA=006622FB
c3_at 0x12e1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006622FE
c3_at 0x12e3, 5, call near 0x7c2190 ; VA=00662300
c3_at 0x12e8, 3, mov dword [byte ebp - 4], eax ; VA=00662305
c3_at 0x12eb, 4, movsx eax, word [byte ebp - 4] ; VA=00662308
c3_at 0x12ef, 2, mov dword [esi], eax ; VA=0066230C
c3_at 0x12f1, 4, movsx eax, word [byte ebp - 2] ; VA=0066230E
c3_at 0x12f5, 2, mov dword [edi], eax ; VA=00662312
c3_at 0x12f7, 5, cmp word [byte ebp - 4], strict byte 0 ; VA=00662314
c3_at 0x12fc, 2, jl short 0x662322 ; VA=00662319
c3_at 0x12fe, 5, cmp word [byte ebp - 2], strict byte 0 ; VA=0066231B
c3_at 0x1303, 2, jge short 0x662326 ; VA=00662320
c3_at 0x1305, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662322
c3_at 0x1307, 2, jmp short 0x662338 ; VA=00662324
c3_at 0x1309, 2, mov al, strict byte 1 ; VA=00662326
c3_at 0x130b, 2, jmp short 0x662338 ; VA=00662328
c3_at 0x130d, 6, mov dword [esi], strict dword 0xffffffff ; VA=0066232A
c3_at 0x1313, 6, mov dword [edi], strict dword 0xffffffff ; VA=00662330
c3_at 0x1319, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662336
c3_at 0x131b, 1, pop edi ; VA=00662338
c3_at 0x131c, 1, pop esi ; VA=00662339
c3_at 0x131d, 1, pop ebx ; VA=0066233A
c3_at 0x131e, 1, pop ecx ; VA=0066233B
c3_at 0x131f, 1, pop ebp ; VA=0066233C
c3_at 0x1320, 3, ret 0xc ; VA=0066233D
c3_at 0x1323, 1, push ebp ; VA=00662340
c3_at 0x1324, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662341
c3_at 0x1326, 1, push ecx ; VA=00662343
c3_at 0x1327, 1, push ebx ; VA=00662344
c3_at 0x1328, 1, push esi ; VA=00662345
c3_at 0x1329, 5, call near 0x705944 ; VA=00662346
c3_at 0x132e, 3, mov edx, dword [byte ebp + 8] ; VA=0066234B
c3_at 0x1331, 5, call near 0x706090 ; VA=0066234E
c3_at 0x1336, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662353
c3_at 0x1338, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00662355
c3_at 0x133a, 2, je short 0x6623d2 ; VA=00662357
c3_at 0x133c, 7, cmp dword [dword ebx + 0xac], strict byte 0 ; VA=00662359
c3_at 0x1343, 2, je short 0x6623d2 ; VA=00662360
c3_at 0x1345, 6, mov esi, dword [dword ebx + 0xac] ; VA=00662362
c3_at 0x134b, 3, fild dword [byte ebp + 0xc] ; VA=00662368
c3_at 0x134e, 3, add esp, strict byte -4 ; VA=0066236B
c3_at 0x1351, 3, fstp dword [esp] ; VA=0066236E
c3_at 0x1354, 1, wait ; VA=00662371
c3_at 0x1355, 2, push strict byte 0 ; VA=00662372
c3_at 0x1357, 3, mov eax, dword [byte esi + 0x14] ; VA=00662374
c3_at 0x135a, 3, mov eax, dword [byte eax + 0x10] ; VA=00662377
c3_at 0x135d, 1, dec eax ; VA=0066237A
c3_at 0x135e, 3, mov dword [byte ebp - 4], eax ; VA=0066237B
c3_at 0x1361, 3, fild dword [byte ebp - 4] ; VA=0066237E
c3_at 0x1364, 3, add esp, strict byte -4 ; VA=00662381
c3_at 0x1367, 3, fstp dword [esp] ; VA=00662384
c3_at 0x136a, 1, wait ; VA=00662387
c3_at 0x136b, 5, call near 0x4a6b30 ; VA=00662388
c3_at 0x1370, 2, c3rr 0x84, al, al ; test al, al ; VA=0066238D
c3_at 0x1372, 2, je short 0x6623d2 ; VA=0066238F
c3_at 0x1374, 3, fild dword [byte ebp + 0x10] ; VA=00662391
c3_at 0x1377, 3, add esp, strict byte -4 ; VA=00662394
c3_at 0x137a, 3, fstp dword [esp] ; VA=00662397
c3_at 0x137d, 1, wait ; VA=0066239A
c3_at 0x137e, 2, push strict byte 0 ; VA=0066239B
c3_at 0x1380, 3, mov eax, dword [byte esi + 0x14] ; VA=0066239D
c3_at 0x1383, 3, mov eax, dword [byte eax + 0x18] ; VA=006623A0
c3_at 0x1386, 1, dec eax ; VA=006623A3
c3_at 0x1387, 3, mov dword [byte ebp - 4], eax ; VA=006623A4
c3_at 0x138a, 3, fild dword [byte ebp - 4] ; VA=006623A7
c3_at 0x138d, 3, add esp, strict byte -4 ; VA=006623AA
c3_at 0x1390, 3, fstp dword [esp] ; VA=006623AD
c3_at 0x1393, 1, wait ; VA=006623B0
c3_at 0x1394, 5, call near 0x4a6b30 ; VA=006623B1
c3_at 0x1399, 2, c3rr 0x84, al, al ; test al, al ; VA=006623B6
c3_at 0x139b, 2, je short 0x6623d2 ; VA=006623B8
c3_at 0x139d, 6, mov eax, dword [dword ebx + 0xac] ; VA=006623BA
c3_at 0x13a3, 3, mov eax, dword [byte eax + 0x14] ; VA=006623C0
c3_at 0x13a6, 3, mov eax, dword [byte eax + 4] ; VA=006623C3
c3_at 0x13a9, 3, mov edx, dword [byte ebp + 0x10] ; VA=006623C6
c3_at 0x13ac, 3, mov eax, dword [eax + edx*4] ; VA=006623C9
c3_at 0x13af, 3, mov edx, dword [byte ebp + 0xc] ; VA=006623CC
c3_at 0x13b2, 3, mov dword [eax + edx*4], ebx ; VA=006623CF
c3_at 0x13b5, 1, pop esi ; VA=006623D2
c3_at 0x13b6, 1, pop ebx ; VA=006623D3
c3_at 0x13b7, 1, pop ecx ; VA=006623D4
c3_at 0x13b8, 1, pop ebp ; VA=006623D5
c3_at 0x13b9, 3, ret 0xc ; VA=006623D6
    D7_linker_align 3
c3_at 0x13bf, 1, push ebp ; VA=006623DC
c3_at 0x13c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006623DD
c3_at 0x13c2, 5, call near 0x705944 ; VA=006623DF
c3_at 0x13c7, 3, mov edx, dword [byte ebp + 8] ; VA=006623E4
c3_at 0x13ca, 5, call near 0x7060d8 ; VA=006623E7
c3_at 0x13cf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006623EC
c3_at 0x13d1, 2, je short 0x6623f8 ; VA=006623EE
c3_at 0x13d3, 3, mov eax, dword [byte eax + 0x14] ; VA=006623F0
c3_at 0x13d6, 5, call near 0x7c1998 ; VA=006623F3
c3_at 0x13db, 1, pop ebp ; VA=006623F8
c3_at 0x13dc, 3, ret 4 ; VA=006623F9
c3_at 0x13df, 1, push ebp ; VA=006623FC
c3_at 0x13e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006623FD
c3_at 0x13e2, 5, call near 0x705944 ; VA=006623FF
c3_at 0x13e7, 3, mov edx, dword [byte ebp + 8] ; VA=00662404
c3_at 0x13ea, 5, call near 0x7060d8 ; VA=00662407
c3_at 0x13ef, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066240C
c3_at 0x13f1, 2, je short 0x66241a ; VA=0066240E
c3_at 0x13f3, 3, mov eax, dword [byte eax + 0x14] ; VA=00662410
c3_at 0x13f6, 5, call near 0x7c17b4 ; VA=00662413
c3_at 0x13fb, 2, jmp short 0x66241c ; VA=00662418
c3_at 0x13fd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066241A
c3_at 0x13ff, 1, pop ebp ; VA=0066241C
c3_at 0x1400, 3, ret 4 ; VA=0066241D
c3_at 0x1403, 1, push ebp ; VA=00662420
c3_at 0x1404, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662421
c3_at 0x1406, 5, call near 0x705944 ; VA=00662423
c3_at 0x140b, 3, mov edx, dword [byte ebp + 8] ; VA=00662428
c3_at 0x140e, 5, call near 0x7060d8 ; VA=0066242B
c3_at 0x1413, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662430
c3_at 0x1415, 2, je short 0x66243c ; VA=00662432
c3_at 0x1417, 3, mov eax, dword [byte eax + 0x14] ; VA=00662434
c3_at 0x141a, 5, call near 0x7c1bd8 ; VA=00662437
c3_at 0x141f, 1, pop ebp ; VA=0066243C
c3_at 0x1420, 3, ret 4 ; VA=0066243D
c3_at 0x1423, 1, push ebp ; VA=00662440
c3_at 0x1424, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662441
c3_at 0x1426, 5, call near 0x705944 ; VA=00662443
c3_at 0x142b, 3, mov edx, dword [byte ebp + 8] ; VA=00662448
c3_at 0x142e, 5, call near 0x7060d8 ; VA=0066244B
c3_at 0x1433, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662450
c3_at 0x1435, 2, je short 0x66245d ; VA=00662452
c3_at 0x1437, 3, mov dl, byte [byte ebp + 0xc] ; VA=00662454
c3_at 0x143a, 6, mov byte [dword eax + 0xba], dl ; VA=00662457
c3_at 0x1440, 1, pop ebp ; VA=0066245D
c3_at 0x1441, 3, ret 8 ; VA=0066245E
    D7_linker_align 3
c3_at 0x1447, 1, push ebp ; VA=00662464
c3_at 0x1448, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662465
c3_at 0x144a, 1, push ebx ; VA=00662467
c3_at 0x144b, 5, call near 0x705944 ; VA=00662468
c3_at 0x1450, 3, mov edx, dword [byte ebp + 8] ; VA=0066246D
c3_at 0x1453, 5, call near 0x7060d8 ; VA=00662470
c3_at 0x1458, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662475
c3_at 0x145a, 2, je short 0x66247f ; VA=00662477
c3_at 0x145c, 6, mov bl, byte [dword eax + 0xba] ; VA=00662479
c3_at 0x1462, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066247F
c3_at 0x1464, 1, pop ebx ; VA=00662481
c3_at 0x1465, 1, pop ebp ; VA=00662482
c3_at 0x1466, 3, ret 4 ; VA=00662483
    D7_linker_align 2
c3_at 0x146b, 1, push ebp ; VA=00662488
c3_at 0x146c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662489
c3_at 0x146e, 5, call near 0x705944 ; VA=0066248B
c3_at 0x1473, 3, mov edx, dword [byte ebp + 8] ; VA=00662490
c3_at 0x1476, 5, call near 0x7060d8 ; VA=00662493
c3_at 0x147b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662498
c3_at 0x147d, 2, je short 0x6624a5 ; VA=0066249A
c3_at 0x147f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0066249C
c3_at 0x1482, 6, mov dword [dword eax + 0xc4], edx ; VA=0066249F
c3_at 0x1488, 1, pop ebp ; VA=006624A5
c3_at 0x1489, 3, ret 8 ; VA=006624A6
    D7_linker_align 3
c3_at 0x148f, 1, push ebp ; VA=006624AC
c3_at 0x1490, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006624AD
c3_at 0x1492, 1, push ecx ; VA=006624AF
c3_at 0x1493, 5, call near 0x705944 ; VA=006624B0
c3_at 0x1498, 3, mov edx, dword [byte ebp + 8] ; VA=006624B5
c3_at 0x149b, 5, call near 0x7060d8 ; VA=006624B8
c3_at 0x14a0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006624BD
c3_at 0x14a2, 2, je short 0x6624ca ; VA=006624BF
c3_at 0x14a4, 6, mov eax, dword [dword eax + 0xc4] ; VA=006624C1
c3_at 0x14aa, 3, mov dword [byte ebp - 4], eax ; VA=006624C7
c3_at 0x14ad, 3, fld dword [byte ebp - 4] ; VA=006624CA
c3_at 0x14b0, 1, pop ecx ; VA=006624CD
c3_at 0x14b1, 1, pop ebp ; VA=006624CE
c3_at 0x14b2, 3, ret 4 ; VA=006624CF
    D7_linker_align 2
c3_at 0x14b7, 1, push ebp ; VA=006624D4
c3_at 0x14b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006624D5
c3_at 0x14ba, 5, call near 0x705944 ; VA=006624D7
c3_at 0x14bf, 3, mov edx, dword [byte ebp + 8] ; VA=006624DC
c3_at 0x14c2, 5, call near 0x7060d8 ; VA=006624DF
c3_at 0x14c7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006624E4
c3_at 0x14c9, 2, je short 0x6624f1 ; VA=006624E6
c3_at 0x14cb, 3, mov dl, byte [byte ebp + 0xc] ; VA=006624E8
c3_at 0x14ce, 6, mov byte [dword eax + 0xbb], dl ; VA=006624EB
c3_at 0x14d4, 1, pop ebp ; VA=006624F1
c3_at 0x14d5, 3, ret 8 ; VA=006624F2
    D7_linker_align 3
c3_at 0x14db, 1, push ebp ; VA=006624F8
c3_at 0x14dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006624F9
c3_at 0x14de, 1, push ebx ; VA=006624FB
c3_at 0x14df, 5, call near 0x705944 ; VA=006624FC
c3_at 0x14e4, 3, mov edx, dword [byte ebp + 8] ; VA=00662501
c3_at 0x14e7, 5, call near 0x7060d8 ; VA=00662504
c3_at 0x14ec, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662509
c3_at 0x14ee, 2, je short 0x662513 ; VA=0066250B
c3_at 0x14f0, 6, mov bl, byte [dword eax + 0xbb] ; VA=0066250D
c3_at 0x14f6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00662513
c3_at 0x14f8, 1, pop ebx ; VA=00662515
c3_at 0x14f9, 1, pop ebp ; VA=00662516
c3_at 0x14fa, 3, ret 4 ; VA=00662517
    D7_linker_align 2
c3_at 0x14ff, 1, push ebp ; VA=0066251C
c3_at 0x1500, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066251D
c3_at 0x1502, 5, call near 0x705944 ; VA=0066251F
c3_at 0x1507, 3, mov edx, dword [byte ebp + 8] ; VA=00662524
c3_at 0x150a, 5, call near 0x7060d8 ; VA=00662527
c3_at 0x150f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066252C
c3_at 0x1511, 2, je short 0x662539 ; VA=0066252E
c3_at 0x1513, 3, mov dl, byte [byte ebp + 0xc] ; VA=00662530
c3_at 0x1516, 6, mov byte [dword eax + 0xbc], dl ; VA=00662533
c3_at 0x151c, 1, pop ebp ; VA=00662539
c3_at 0x151d, 3, ret 8 ; VA=0066253A
    D7_linker_align 3
c3_at 0x1523, 1, push ebp ; VA=00662540
c3_at 0x1524, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662541
c3_at 0x1526, 1, push ebx ; VA=00662543
c3_at 0x1527, 5, call near 0x705944 ; VA=00662544
c3_at 0x152c, 3, mov edx, dword [byte ebp + 8] ; VA=00662549
c3_at 0x152f, 5, call near 0x7060d8 ; VA=0066254C
c3_at 0x1534, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662551
c3_at 0x1536, 2, je short 0x66255b ; VA=00662553
c3_at 0x1538, 6, mov bl, byte [dword eax + 0xbc] ; VA=00662555
c3_at 0x153e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066255B
c3_at 0x1540, 1, pop ebx ; VA=0066255D
c3_at 0x1541, 1, pop ebp ; VA=0066255E
c3_at 0x1542, 3, ret 4 ; VA=0066255F
    D7_linker_align 2
c3_at 0x1547, 1, push ebp ; VA=00662564
c3_at 0x1548, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662565
c3_at 0x154a, 5, call near 0x705944 ; VA=00662567
c3_at 0x154f, 3, mov edx, dword [byte ebp + 8] ; VA=0066256C
c3_at 0x1552, 5, call near 0x7060d8 ; VA=0066256F
c3_at 0x1557, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662574
c3_at 0x1559, 2, je short 0x662581 ; VA=00662576
c3_at 0x155b, 3, mov dl, byte [byte ebp + 0xc] ; VA=00662578
c3_at 0x155e, 6, mov byte [dword eax + 0xbd], dl ; VA=0066257B
c3_at 0x1564, 1, pop ebp ; VA=00662581
c3_at 0x1565, 3, ret 8 ; VA=00662582
    D7_linker_align 3
c3_at 0x156b, 1, push ebp ; VA=00662588
c3_at 0x156c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662589
c3_at 0x156e, 1, push ebx ; VA=0066258B
c3_at 0x156f, 5, call near 0x705944 ; VA=0066258C
c3_at 0x1574, 3, mov edx, dword [byte ebp + 8] ; VA=00662591
c3_at 0x1577, 5, call near 0x7060d8 ; VA=00662594
c3_at 0x157c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662599
c3_at 0x157e, 2, je short 0x6625a3 ; VA=0066259B
c3_at 0x1580, 6, mov bl, byte [dword eax + 0xbd] ; VA=0066259D
c3_at 0x1586, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006625A3
c3_at 0x1588, 1, pop ebx ; VA=006625A5
c3_at 0x1589, 1, pop ebp ; VA=006625A6
c3_at 0x158a, 3, ret 4 ; VA=006625A7
    D7_linker_align 2
c3_at 0x158f, 1, push ebp ; VA=006625AC
c3_at 0x1590, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006625AD
c3_at 0x1592, 5, call near 0x705944 ; VA=006625AF
c3_at 0x1597, 3, mov edx, dword [byte ebp + 8] ; VA=006625B4
c3_at 0x159a, 5, call near 0x7060d8 ; VA=006625B7
c3_at 0x159f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006625BC
c3_at 0x15a1, 2, je short 0x6625c9 ; VA=006625BE
c3_at 0x15a3, 3, mov edx, dword [byte ebp + 0xc] ; VA=006625C0
c3_at 0x15a6, 6, mov dword [dword eax + 0xc0], edx ; VA=006625C3
c3_at 0x15ac, 1, pop ebp ; VA=006625C9
c3_at 0x15ad, 3, ret 8 ; VA=006625CA
    D7_linker_align 3
c3_at 0x15b3, 1, push ebp ; VA=006625D0
c3_at 0x15b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006625D1
c3_at 0x15b6, 1, push ecx ; VA=006625D3
c3_at 0x15b7, 5, call near 0x705944 ; VA=006625D4
c3_at 0x15bc, 3, mov edx, dword [byte ebp + 8] ; VA=006625D9
c3_at 0x15bf, 5, call near 0x7060d8 ; VA=006625DC
c3_at 0x15c4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006625E1
c3_at 0x15c6, 2, je short 0x6625ee ; VA=006625E3
c3_at 0x15c8, 6, mov eax, dword [dword eax + 0xc0] ; VA=006625E5
c3_at 0x15ce, 3, mov dword [byte ebp - 4], eax ; VA=006625EB
c3_at 0x15d1, 3, fld dword [byte ebp - 4] ; VA=006625EE
c3_at 0x15d4, 1, pop ecx ; VA=006625F1
c3_at 0x15d5, 1, pop ebp ; VA=006625F2
c3_at 0x15d6, 3, ret 4 ; VA=006625F3
    D7_linker_align 2
c3_at 0x15db, 1, push ebp ; VA=006625F8
c3_at 0x15dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006625F9
c3_at 0x15de, 5, call near 0x705944 ; VA=006625FB
c3_at 0x15e3, 3, mov edx, dword [byte ebp + 8] ; VA=00662600
c3_at 0x15e6, 5, call near 0x7060d8 ; VA=00662603
c3_at 0x15eb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662608
c3_at 0x15ed, 2, je short 0x662618 ; VA=0066260A
c3_at 0x15ef, 6, mov eax, dword [dword eax + 0x10c] ; VA=0066260C
c3_at 0x15f5, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662612
c3_at 0x15f8, 3, mov dword [byte eax + 0x14], edx ; VA=00662615
c3_at 0x15fb, 1, pop ebp ; VA=00662618
c3_at 0x15fc, 3, ret 8 ; VA=00662619
c3_at 0x15ff, 1, push ebp ; VA=0066261C
c3_at 0x1600, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066261D
c3_at 0x1602, 1, push ebx ; VA=0066261F
c3_at 0x1603, 5, call near 0x705944 ; VA=00662620
c3_at 0x1608, 3, mov edx, dword [byte ebp + 8] ; VA=00662625
c3_at 0x160b, 5, call near 0x7060d8 ; VA=00662628
c3_at 0x1610, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066262D
c3_at 0x1612, 2, je short 0x66263a ; VA=0066262F
c3_at 0x1614, 6, mov eax, dword [dword eax + 0x10c] ; VA=00662631
c3_at 0x161a, 3, mov ebx, dword [byte eax + 0x14] ; VA=00662637
c3_at 0x161d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066263A
c3_at 0x161f, 1, pop ebx ; VA=0066263C
c3_at 0x1620, 1, pop ebp ; VA=0066263D
c3_at 0x1621, 3, ret 4 ; VA=0066263E
    D7_linker_align 3
c3_at 0x1627, 1, push ebp ; VA=00662644
c3_at 0x1628, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662645
c3_at 0x162a, 1, push ebx ; VA=00662647
c3_at 0x162b, 3, mov eax, dword [byte ebp + 0xc] ; VA=00662648
c3_at 0x162e, 5, call near 0x4058b0 ; VA=0066264B
c3_at 0x1633, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662650
c3_at 0x1635, 1, push ebp ; VA=00662652
c3_at 0x1636, 5, push strict dword 0x6626ad ; VA=00662653
c3_at 0x163b, 3, push dword fs:[eax] ; VA=00662658
c3_at 0x163e, 3, mov dword fs:[eax], esp ; VA=0066265B
c3_at 0x1641, 5, call near 0x705944 ; VA=0066265E
c3_at 0x1646, 3, mov edx, dword [byte ebp + 8] ; VA=00662663
c3_at 0x1649, 5, call near 0x7060d8 ; VA=00662666
c3_at 0x164e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066266B
c3_at 0x1650, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066266D
c3_at 0x1652, 2, je short 0x662697 ; VA=0066266F
c3_at 0x1654, 6, mov eax, dword [dword ebx + 0x10c] ; VA=00662671
c3_at 0x165a, 4, movzx eax, byte [byte eax + 0x28] ; VA=00662677
c3_at 0x165e, 1, push eax ; VA=0066267B
c3_at 0x165f, 5, mov eax, dword [dword 0x8fbde0] ; VA=0066267C
c3_at 0x1664, 3, mov ecx, dword [byte ebp + 0xc] ; VA=00662681
c3_at 0x1667, 5, mov edx, strict dword 7 ; VA=00662684
c3_at 0x166c, 5, call near 0x895358 ; VA=00662689
c3_at 0x1671, 6, mov edx, dword [dword ebx + 0x10c] ; VA=0066268E
c3_at 0x1677, 3, mov byte [byte edx + 0x28], al ; VA=00662694
c3_at 0x167a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662697
c3_at 0x167c, 1, pop edx ; VA=00662699
c3_at 0x167d, 1, pop ecx ; VA=0066269A
c3_at 0x167e, 1, pop ecx ; VA=0066269B
c3_at 0x167f, 3, mov dword fs:[eax], edx ; VA=0066269C
c3_at 0x1682, 5, push strict dword 0x6626b4 ; VA=0066269F
c3_at 0x1687, 3, lea eax, [byte ebp + 0xc] ; VA=006626A4
c3_at 0x168a, 5, call near 0x405400 ; VA=006626A7
c3_at 0x168f, 1, ret ; VA=006626AC
c3_at 0x1690, 5, jmp near 0x404d1c ; VA=006626AD
c3_at 0x1695, 2, jmp short 0x6626a4 ; VA=006626B2
c3_at 0x1697, 1, pop ebx ; VA=006626B4
c3_at 0x1698, 1, pop ebp ; VA=006626B5
c3_at 0x1699, 3, ret 8 ; VA=006626B6
    D7_linker_align 3
c3_at 0x169f, 1, push ebp ; VA=006626BC
c3_at 0x16a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006626BD
c3_at 0x16a2, 1, push ebx ; VA=006626BF
c3_at 0x16a3, 1, push esi ; VA=006626C0
c3_at 0x16a4, 3, mov esi, dword [byte ebp + 8] ; VA=006626C1
c3_at 0x16a7, 5, call near 0x705944 ; VA=006626C4
c3_at 0x16ac, 3, mov edx, dword [byte ebp + 0xc] ; VA=006626C9
c3_at 0x16af, 5, call near 0x7060d8 ; VA=006626CC
c3_at 0x16b4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006626D1
c3_at 0x16b6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006626D3
c3_at 0x16b8, 2, je short 0x6626f3 ; VA=006626D5
c3_at 0x16ba, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006626D7
c3_at 0x16bc, 6, mov edx, dword [dword ebx + 0x10c] ; VA=006626D9
c3_at 0x16c2, 4, movzx edx, byte [byte edx + 0x28] ; VA=006626DF
c3_at 0x16c6, 6, mov ecx, dword [dword 0x8fbde0] ; VA=006626E3
c3_at 0x16cc, 3, mov edx, dword [ecx + edx*4] ; VA=006626E9
c3_at 0x16cf, 5, call near 0x405454 ; VA=006626EC
c3_at 0x16d4, 2, jmp short 0x6626fa ; VA=006626F1
c3_at 0x16d6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006626F3
c3_at 0x16d8, 5, call near 0x405400 ; VA=006626F5
c3_at 0x16dd, 1, pop esi ; VA=006626FA
c3_at 0x16de, 1, pop ebx ; VA=006626FB
c3_at 0x16df, 1, pop ebp ; VA=006626FC
c3_at 0x16e0, 3, ret 8 ; VA=006626FD
c3_at 0x16e3, 1, push ebp ; VA=00662700
c3_at 0x16e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662701
c3_at 0x16e6, 3, add esp, strict byte -0x18 ; VA=00662703
c3_at 0x16e9, 1, push ebx ; VA=00662706
c3_at 0x16ea, 1, push esi ; VA=00662707
c3_at 0x16eb, 1, push edi ; VA=00662708
c3_at 0x16ec, 3, mov edi, dword [byte ebp + 0x1c] ; VA=00662709
c3_at 0x16ef, 3, mov esi, dword [byte ebp + 0x18] ; VA=0066270C
c3_at 0x16f2, 5, call near 0x705944 ; VA=0066270F
c3_at 0x16f7, 3, mov edx, dword [byte ebp + 8] ; VA=00662714
c3_at 0x16fa, 5, call near 0x7060d8 ; VA=00662717
c3_at 0x16ff, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066271C
c3_at 0x1701, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066271E
c3_at 0x1703, 2, je short 0x662753 ; VA=00662720
c3_at 0x1705, 3, push dword [byte ebp + 0xc] ; VA=00662722
c3_at 0x1708, 2, push strict byte 0 ; VA=00662725
c3_at 0x170a, 3, push dword [byte ebp + 0x10] ; VA=00662727
c3_at 0x170d, 3, lea eax, [byte ebp - 0xc] ; VA=0066272A
c3_at 0x1710, 5, call near 0x4a2144 ; VA=0066272D
c3_at 0x1715, 3, mov eax, dword [byte ebp + 0x14] ; VA=00662732
c3_at 0x1718, 1, push eax ; VA=00662735
c3_at 0x1719, 3, lea ecx, [byte ebp - 0x18] ; VA=00662736
c3_at 0x171c, 3, lea edx, [byte ebp - 0xc] ; VA=00662739
c3_at 0x171f, 6, mov eax, dword [dword ebx + 0x10c] ; VA=0066273C
c3_at 0x1725, 5, call near 0x84a5a4 ; VA=00662742
c3_at 0x172a, 3, mov edx, dword [byte ebp - 0x18] ; VA=00662747
c3_at 0x172d, 2, mov dword [esi], edx ; VA=0066274A
c3_at 0x172f, 3, mov edx, dword [byte ebp - 0x10] ; VA=0066274C
c3_at 0x1732, 2, mov dword [edi], edx ; VA=0066274F
c3_at 0x1734, 2, jmp short 0x66275f ; VA=00662751
c3_at 0x1736, 3, mov eax, dword [byte ebp + 0xc] ; VA=00662753
c3_at 0x1739, 2, mov dword [esi], eax ; VA=00662756
c3_at 0x173b, 3, mov eax, dword [byte ebp + 0x10] ; VA=00662758
c3_at 0x173e, 2, mov dword [edi], eax ; VA=0066275B
c3_at 0x1740, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066275D
c3_at 0x1742, 1, pop edi ; VA=0066275F
c3_at 0x1743, 1, pop esi ; VA=00662760
c3_at 0x1744, 1, pop ebx ; VA=00662761
c3_at 0x1745, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00662762
c3_at 0x1747, 1, pop ebp ; VA=00662764
c3_at 0x1748, 3, ret 0x18 ; VA=00662765
c3_at 0x174b, 1, push ebp ; VA=00662768
c3_at 0x174c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662769
c3_at 0x174e, 1, push ebx ; VA=0066276B
c3_at 0x174f, 1, push esi ; VA=0066276C
c3_at 0x1750, 5, call near 0x705944 ; VA=0066276D
c3_at 0x1755, 3, mov edx, dword [byte ebp + 8] ; VA=00662772
c3_at 0x1758, 5, call near 0x7060d8 ; VA=00662775
c3_at 0x175d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066277A
c3_at 0x175f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066277C
c3_at 0x1761, 2, je short 0x6627a2 ; VA=0066277E
c3_at 0x1763, 3, mov esi, dword [byte ebx + 0x34] ; VA=00662780
c3_at 0x1766, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662783
c3_at 0x1768, 6, mov edx, dword [dword 0x7af5e8] ; VA=00662785
c3_at 0x176e, 5, call near 0x40470c ; VA=0066278B
c3_at 0x1773, 2, c3rr 0x84, al, al ; test al, al ; VA=00662790
c3_at 0x1775, 2, je short 0x66279d ; VA=00662792
c3_at 0x1777, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662794
c3_at 0x1779, 5, call near 0x7b03c0 ; VA=00662796
c3_at 0x177e, 2, jmp short 0x6627a4 ; VA=0066279B
c3_at 0x1780, 3, mov eax, dword [byte ebx + 0x34] ; VA=0066279D
c3_at 0x1783, 2, jmp short 0x6627a4 ; VA=006627A0
c3_at 0x1785, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006627A2
c3_at 0x1787, 1, pop esi ; VA=006627A4
c3_at 0x1788, 1, pop ebx ; VA=006627A5
c3_at 0x1789, 1, pop ebp ; VA=006627A6
c3_at 0x178a, 3, ret 4 ; VA=006627A7
    D7_linker_align 2
c3_at 0x178f, 1, push ebp ; VA=006627AC
c3_at 0x1790, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006627AD
c3_at 0x1792, 1, push ebx ; VA=006627AF
c3_at 0x1793, 1, push esi ; VA=006627B0
c3_at 0x1794, 5, call near 0x705944 ; VA=006627B1
c3_at 0x1799, 3, mov edx, dword [byte ebp + 8] ; VA=006627B6
c3_at 0x179c, 5, call near 0x7060d8 ; VA=006627B9
c3_at 0x17a1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006627BE
c3_at 0x17a3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006627C0
c3_at 0x17a5, 2, je short 0x662806 ; VA=006627C2
c3_at 0x17a7, 3, mov esi, dword [byte ebp + 0xc] ; VA=006627C4
c3_at 0x17aa, 5, call near 0x705944 ; VA=006627C7
c3_at 0x17af, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006627CC
c3_at 0x17b1, 5, call near 0x7060d8 ; VA=006627CE
c3_at 0x17b6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006627D3
c3_at 0x17b8, 2, je short 0x6627e2 ; VA=006627D5
c3_at 0x17ba, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006627D7
c3_at 0x17bc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006627D9
c3_at 0x17be, 5, call near 0x7b1f54 ; VA=006627DB
c3_at 0x17c3, 2, jmp short 0x662806 ; VA=006627E0
c3_at 0x17c5, 5, call near 0x705944 ; VA=006627E2
c3_at 0x17ca, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006627E7
c3_at 0x17cc, 5, call near 0x706090 ; VA=006627E9
c3_at 0x17d1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006627EE
c3_at 0x17d3, 2, je short 0x6627fd ; VA=006627F0
c3_at 0x17d5, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006627F2
c3_at 0x17d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006627F4
c3_at 0x17d9, 5, call near 0x7b1f54 ; VA=006627F6
c3_at 0x17de, 2, jmp short 0x662806 ; VA=006627FB
c3_at 0x17e0, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006627FD
c3_at 0x17e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006627FF
c3_at 0x17e4, 5, call near 0x7b1f54 ; VA=00662801
c3_at 0x17e9, 1, pop esi ; VA=00662806
c3_at 0x17ea, 1, pop ebx ; VA=00662807
c3_at 0x17eb, 1, pop ebp ; VA=00662808
c3_at 0x17ec, 3, ret 8 ; VA=00662809
c3_at 0x17ef, 1, push ebp ; VA=0066280C
c3_at 0x17f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066280D
c3_at 0x17f2, 1, push ebx ; VA=0066280F
c3_at 0x17f3, 1, push esi ; VA=00662810
c3_at 0x17f4, 5, call near 0x705944 ; VA=00662811
c3_at 0x17f9, 3, mov edx, dword [byte ebp + 8] ; VA=00662816
c3_at 0x17fc, 5, call near 0x7060d8 ; VA=00662819
c3_at 0x1801, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066281E
c3_at 0x1803, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00662820
c3_at 0x1805, 2, je short 0x66285b ; VA=00662822
c3_at 0x1807, 3, mov esi, dword [byte ebx + 0x34] ; VA=00662824
c3_at 0x180a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662827
c3_at 0x180c, 6, mov edx, dword [dword 0x7af5e8] ; VA=00662829
c3_at 0x1812, 5, call near 0x40470c ; VA=0066282F
c3_at 0x1817, 2, c3rr 0x84, al, al ; test al, al ; VA=00662834
c3_at 0x1819, 2, je short 0x66283f ; VA=00662836
c3_at 0x181b, 5, mov eax, strict dword 1 ; VA=00662838
c3_at 0x1820, 2, jmp short 0x66285d ; VA=0066283D
c3_at 0x1822, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066283F
c3_at 0x1824, 6, mov edx, dword [dword 0x7c3160] ; VA=00662841
c3_at 0x182a, 5, call near 0x40470c ; VA=00662847
c3_at 0x182f, 2, c3rr 0x84, al, al ; test al, al ; VA=0066284C
c3_at 0x1831, 2, je short 0x662857 ; VA=0066284E
c3_at 0x1833, 5, mov eax, strict dword 2 ; VA=00662850
c3_at 0x1838, 2, jmp short 0x66285d ; VA=00662855
c3_at 0x183a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662857
c3_at 0x183c, 2, jmp short 0x66285d ; VA=00662859
c3_at 0x183e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066285B
c3_at 0x1840, 1, pop esi ; VA=0066285D
c3_at 0x1841, 1, pop ebx ; VA=0066285E
c3_at 0x1842, 1, pop ebp ; VA=0066285F
c3_at 0x1843, 3, ret 4 ; VA=00662860
    D7_linker_align 1
c3_at 0x1847, 1, push ebp ; VA=00662864
c3_at 0x1848, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662865
c3_at 0x184a, 1, push ecx ; VA=00662867
c3_at 0x184b, 5, call near 0x705944 ; VA=00662868
c3_at 0x1850, 3, mov edx, dword [byte ebp + 8] ; VA=0066286D
c3_at 0x1853, 5, call near 0x7060d8 ; VA=00662870
c3_at 0x1858, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662875
c3_at 0x185a, 2, je short 0x662884 ; VA=00662877
c3_at 0x185c, 6, mov eax, dword [dword eax + 0xd4] ; VA=00662879
c3_at 0x1862, 3, mov dword [byte ebp - 4], eax ; VA=0066287F
c3_at 0x1865, 2, jmp short 0x662889 ; VA=00662882
c3_at 0x1867, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662884
c3_at 0x1869, 3, mov dword [byte ebp - 4], eax ; VA=00662886
c3_at 0x186c, 3, fld dword [byte ebp - 4] ; VA=00662889
c3_at 0x186f, 1, pop ecx ; VA=0066288C
c3_at 0x1870, 1, pop ebp ; VA=0066288D
c3_at 0x1871, 3, ret 4 ; VA=0066288E
    D7_linker_align 3
c3_at 0x1877, 1, push ebp ; VA=00662894
c3_at 0x1878, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662895
c3_at 0x187a, 5, call near 0x705944 ; VA=00662897
c3_at 0x187f, 3, mov edx, dword [byte ebp + 8] ; VA=0066289C
c3_at 0x1882, 5, call near 0x7060d8 ; VA=0066289F
c3_at 0x1887, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006628A4
c3_at 0x1889, 2, je short 0x6628b0 ; VA=006628A6
c3_at 0x188b, 3, push dword [byte ebp + 0xc] ; VA=006628A8
c3_at 0x188e, 5, call near 0x7bfd1c ; VA=006628AB
c3_at 0x1893, 1, pop ebp ; VA=006628B0
c3_at 0x1894, 3, ret 8 ; VA=006628B1
c3_at 0x1897, 1, push ebp ; VA=006628B4
c3_at 0x1898, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006628B5
c3_at 0x189a, 5, call near 0x705944 ; VA=006628B7
c3_at 0x189f, 3, mov edx, dword [byte ebp + 8] ; VA=006628BC
c3_at 0x18a2, 5, call near 0x7060d8 ; VA=006628BF
c3_at 0x18a7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006628C4
c3_at 0x18a9, 2, je short 0x6628d0 ; VA=006628C6
c3_at 0x18ab, 6, mov eax, dword [dword eax + 0xa8] ; VA=006628C8
c3_at 0x18b1, 2, jmp short 0x6628d3 ; VA=006628CE
c3_at 0x18b3, 3, or eax, strict byte 0xffffffff ; VA=006628D0
c3_at 0x18b6, 1, pop ebp ; VA=006628D3
c3_at 0x18b7, 3, ret 4 ; VA=006628D4
    D7_linker_align 1
c3_at 0x18bb, 1, push ebp ; VA=006628D8
c3_at 0x18bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006628D9
c3_at 0x18be, 5, call near 0x705944 ; VA=006628DB
c3_at 0x18c3, 3, mov edx, dword [byte ebp + 0xc] ; VA=006628E0
c3_at 0x18c6, 5, call near 0x7060d8 ; VA=006628E3
c3_at 0x18cb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006628E8
c3_at 0x18cd, 2, je short 0x6628f2 ; VA=006628EA
c3_at 0x18cf, 3, mov edx, dword [byte ebp + 8] ; VA=006628EC
c3_at 0x18d2, 3, mov dword [byte eax + 0x1c], edx ; VA=006628EF
c3_at 0x18d5, 1, pop ebp ; VA=006628F2
c3_at 0x18d6, 3, ret 8 ; VA=006628F3
    D7_linker_align 2
c3_at 0x18db, 1, push ebp ; VA=006628F8
c3_at 0x18dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006628F9
c3_at 0x18de, 5, call near 0x705944 ; VA=006628FB
c3_at 0x18e3, 3, mov edx, dword [byte ebp + 8] ; VA=00662900
c3_at 0x18e6, 5, call near 0x7060d8 ; VA=00662903
c3_at 0x18eb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662908
c3_at 0x18ed, 2, je short 0x662911 ; VA=0066290A
c3_at 0x18ef, 3, mov eax, dword [byte eax + 0x1c] ; VA=0066290C
c3_at 0x18f2, 2, jmp short 0x662913 ; VA=0066290F
c3_at 0x18f4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662911
c3_at 0x18f6, 1, pop ebp ; VA=00662913
c3_at 0x18f7, 3, ret 4 ; VA=00662914
    D7_linker_align 1
c3_at 0x18fb, 1, push ebp ; VA=00662918
c3_at 0x18fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662919
c3_at 0x18fe, 5, call near 0x705944 ; VA=0066291B
c3_at 0x1903, 3, mov edx, dword [byte ebp + 8] ; VA=00662920
c3_at 0x1906, 5, call near 0x7060d8 ; VA=00662923
c3_at 0x190b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662928
c3_at 0x190d, 2, je short 0x662935 ; VA=0066292A
c3_at 0x190f, 3, mov dl, byte [byte ebp + 0xc] ; VA=0066292C
c3_at 0x1912, 6, mov byte [dword eax + 0xa3], dl ; VA=0066292F
c3_at 0x1918, 1, pop ebp ; VA=00662935
c3_at 0x1919, 3, ret 8 ; VA=00662936
    D7_linker_align 3
c3_at 0x191f, 1, push ebp ; VA=0066293C
c3_at 0x1920, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066293D
c3_at 0x1922, 5, call near 0x705944 ; VA=0066293F
c3_at 0x1927, 3, mov edx, dword [byte ebp + 8] ; VA=00662944
c3_at 0x192a, 5, call near 0x7060d8 ; VA=00662947
c3_at 0x192f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066294C
c3_at 0x1931, 2, je short 0x662958 ; VA=0066294E
c3_at 0x1933, 6, mov al, byte [dword eax + 0xa3] ; VA=00662950
c3_at 0x1939, 2, jmp short 0x66295a ; VA=00662956
c3_at 0x193b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662958
c3_at 0x193d, 1, pop ebp ; VA=0066295A
c3_at 0x193e, 3, ret 4 ; VA=0066295B
    D7_linker_align 2
c3_at 0x1943, 1, push ebp ; VA=00662960
c3_at 0x1944, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662961
c3_at 0x1946, 5, call near 0x705944 ; VA=00662963
c3_at 0x194b, 3, mov edx, dword [byte ebp + 8] ; VA=00662968
c3_at 0x194e, 5, call near 0x7060d8 ; VA=0066296B
c3_at 0x1953, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662970
c3_at 0x1955, 2, je short 0x66297c ; VA=00662972
c3_at 0x1957, 6, mov al, byte [dword eax + 0xa4] ; VA=00662974
c3_at 0x195d, 2, jmp short 0x66297e ; VA=0066297A
c3_at 0x195f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066297C
c3_at 0x1961, 1, pop ebp ; VA=0066297E
c3_at 0x1962, 3, ret 4 ; VA=0066297F
    D7_linker_align 2
c3_at 0x1967, 1, push ebp ; VA=00662984
c3_at 0x1968, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662985
c3_at 0x196a, 5, call near 0x705944 ; VA=00662987
c3_at 0x196f, 3, mov edx, dword [byte ebp + 8] ; VA=0066298C
c3_at 0x1972, 5, call near 0x7060d8 ; VA=0066298F
c3_at 0x1977, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662994
c3_at 0x1979, 2, je short 0x6629a0 ; VA=00662996
c3_at 0x197b, 6, mov al, byte [dword eax + 0xa5] ; VA=00662998
c3_at 0x1981, 2, jmp short 0x6629a2 ; VA=0066299E
c3_at 0x1983, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006629A0
c3_at 0x1985, 1, pop ebp ; VA=006629A2
c3_at 0x1986, 3, ret 4 ; VA=006629A3
    D7_linker_align 2
c3_at 0x198b, 1, push ebp ; VA=006629A8
c3_at 0x198c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006629A9
c3_at 0x198e, 5, call near 0x705944 ; VA=006629AB
c3_at 0x1993, 3, mov edx, dword [byte ebp + 8] ; VA=006629B0
c3_at 0x1996, 5, call near 0x7060d8 ; VA=006629B3
c3_at 0x199b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006629B8
c3_at 0x199d, 2, je short 0x6629c4 ; VA=006629BA
c3_at 0x199f, 6, mov al, byte [dword eax + 0xa6] ; VA=006629BC
c3_at 0x19a5, 2, jmp short 0x6629c6 ; VA=006629C2
c3_at 0x19a7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006629C4
c3_at 0x19a9, 1, pop ebp ; VA=006629C6
c3_at 0x19aa, 3, ret 4 ; VA=006629C7
    D7_linker_align 2
c3_at 0x19af, 1, push ebp ; VA=006629CC
c3_at 0x19b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006629CD
c3_at 0x19b2, 5, call near 0x705944 ; VA=006629CF
c3_at 0x19b7, 3, mov edx, dword [byte ebp + 8] ; VA=006629D4
c3_at 0x19ba, 5, call near 0x7060d8 ; VA=006629D7
c3_at 0x19bf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006629DC
c3_at 0x19c1, 2, je short 0x6629e8 ; VA=006629DE
c3_at 0x19c3, 6, mov eax, dword [dword eax + 0xd8] ; VA=006629E0
c3_at 0x19c9, 2, jmp short 0x6629eb ; VA=006629E6
c3_at 0x19cb, 3, or eax, strict byte 0xffffffff ; VA=006629E8
c3_at 0x19ce, 1, pop ebp ; VA=006629EB
c3_at 0x19cf, 3, ret 4 ; VA=006629EC
    D7_linker_align 1
c3_at 0x19d3, 1, push ebp ; VA=006629F0
c3_at 0x19d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006629F1
c3_at 0x19d6, 5, call near 0x705944 ; VA=006629F3
c3_at 0x19db, 3, mov edx, dword [byte ebp + 8] ; VA=006629F8
c3_at 0x19de, 5, call near 0x7060d8 ; VA=006629FB
c3_at 0x19e3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662A00
c3_at 0x19e5, 2, je short 0x662a0d ; VA=00662A02
c3_at 0x19e7, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662A04
c3_at 0x19ea, 6, mov dword [dword eax + 0xd8], edx ; VA=00662A07
c3_at 0x19f0, 1, pop ebp ; VA=00662A0D
c3_at 0x19f1, 3, ret 8 ; VA=00662A0E
    D7_linker_align 3
c3_at 0x19f7, 1, push ebp ; VA=00662A14
c3_at 0x19f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662A15
c3_at 0x19fa, 1, push ebx ; VA=00662A17
c3_at 0x19fb, 1, push esi ; VA=00662A18
c3_at 0x19fc, 5, call near 0x705944 ; VA=00662A19
c3_at 0x1a01, 3, mov edx, dword [byte ebp + 8] ; VA=00662A1E
c3_at 0x1a04, 5, call near 0x7060d8 ; VA=00662A21
c3_at 0x1a09, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662A26
c3_at 0x1a0b, 5, call near 0x705944 ; VA=00662A28
c3_at 0x1a10, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662A2D
c3_at 0x1a13, 5, call near 0x7060d8 ; VA=00662A30
c3_at 0x1a18, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00662A35
c3_at 0x1a1a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00662A37
c3_at 0x1a1c, 2, je short 0x662a50 ; VA=00662A39
c3_at 0x1a1e, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00662A3B
c3_at 0x1a20, 2, je short 0x662a50 ; VA=00662A3D
c3_at 0x1a22, 3, push dword [byte ebp + 0x10] ; VA=00662A3F
c3_at 0x1a25, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00662A42
c3_at 0x1a27, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00662A44
c3_at 0x1a29, 5, call near 0x7bf904 ; VA=00662A46
c3_at 0x1a2e, 3, and eax, strict byte 0x7f ; VA=00662A4B
c3_at 0x1a31, 2, jmp short 0x662a52 ; VA=00662A4E
c3_at 0x1a33, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662A50
c3_at 0x1a35, 1, pop esi ; VA=00662A52
c3_at 0x1a36, 1, pop ebx ; VA=00662A53
c3_at 0x1a37, 1, pop ebp ; VA=00662A54
c3_at 0x1a38, 3, ret 0xc ; VA=00662A55
c3_at 0x1a3b, 1, push ebp ; VA=00662A58
c3_at 0x1a3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662A59
c3_at 0x1a3e, 1, push ebx ; VA=00662A5B
c3_at 0x1a3f, 5, call near 0x705944 ; VA=00662A5C
c3_at 0x1a44, 3, mov edx, dword [byte ebp + 8] ; VA=00662A61
c3_at 0x1a47, 5, call near 0x7060d8 ; VA=00662A64
c3_at 0x1a4c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662A69
c3_at 0x1a4e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00662A6B
c3_at 0x1a50, 2, je short 0x662a84 ; VA=00662A6D
c3_at 0x1a52, 3, push dword [byte ebp + 0xc] ; VA=00662A6F
c3_at 0x1a55, 3, push dword [byte ebp + 0x10] ; VA=00662A72
c3_at 0x1a58, 3, push dword [byte ebp + 0x14] ; VA=00662A75
c3_at 0x1a5b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00662A78
c3_at 0x1a5d, 5, call near 0x7bf7f0 ; VA=00662A7A
c3_at 0x1a62, 3, and eax, strict byte 0x7f ; VA=00662A7F
c3_at 0x1a65, 2, jmp short 0x662a86 ; VA=00662A82
c3_at 0x1a67, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662A84
c3_at 0x1a69, 1, pop ebx ; VA=00662A86
c3_at 0x1a6a, 1, pop ebp ; VA=00662A87
c3_at 0x1a6b, 3, ret 0x10 ; VA=00662A88
    D7_linker_align 1
c3_at 0x1a6f, 1, push ebp ; VA=00662A8C
c3_at 0x1a70, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662A8D
c3_at 0x1a72, 1, push ebx ; VA=00662A8F
c3_at 0x1a73, 5, call near 0x705944 ; VA=00662A90
c3_at 0x1a78, 3, mov edx, dword [byte ebp + 8] ; VA=00662A95
c3_at 0x1a7b, 5, call near 0x7060d8 ; VA=00662A98
c3_at 0x1a80, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662A9D
c3_at 0x1a82, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00662A9F
c3_at 0x1a84, 2, je short 0x662aac ; VA=00662AA1
c3_at 0x1a86, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00662AA3
c3_at 0x1a88, 5, call near 0x7b049c ; VA=00662AA5
c3_at 0x1a8d, 2, jmp short 0x662aae ; VA=00662AAA
c3_at 0x1a8f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662AAC
c3_at 0x1a91, 1, pop ebx ; VA=00662AAE
c3_at 0x1a92, 1, pop ebp ; VA=00662AAF
c3_at 0x1a93, 3, ret 4 ; VA=00662AB0
    D7_linker_align 1
c3_at 0x1a97, 1, push ebp ; VA=00662AB4
c3_at 0x1a98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662AB5
c3_at 0x1a9a, 5, call near 0x705944 ; VA=00662AB7
c3_at 0x1a9f, 3, mov edx, dword [byte ebp + 8] ; VA=00662ABC
c3_at 0x1aa2, 5, call near 0x7060d8 ; VA=00662ABF
c3_at 0x1aa7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662AC4
c3_at 0x1aa9, 2, je short 0x662ad5 ; VA=00662AC6
c3_at 0x1aab, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662AC8
c3_at 0x1aae, 3, mov eax, dword [byte eax + 0x18] ; VA=00662ACB
c3_at 0x1ab1, 5, call near 0x86414c ; VA=00662ACE
c3_at 0x1ab6, 2, jmp short 0x662ad7 ; VA=00662AD3
c3_at 0x1ab8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662AD5
c3_at 0x1aba, 1, pop ebp ; VA=00662AD7
c3_at 0x1abb, 3, ret 8 ; VA=00662AD8
    D7_linker_align 1
c3_at 0x1abf, 1, push ebp ; VA=00662ADC
c3_at 0x1ac0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662ADD
c3_at 0x1ac2, 5, call near 0x705944 ; VA=00662ADF
c3_at 0x1ac7, 3, mov edx, dword [byte ebp + 8] ; VA=00662AE4
c3_at 0x1aca, 5, call near 0x7060d8 ; VA=00662AE7
c3_at 0x1acf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662AEC
c3_at 0x1ad1, 2, je short 0x662afe ; VA=00662AEE
c3_at 0x1ad3, 3, mov cl, byte [byte ebp + 0x10] ; VA=00662AF0
c3_at 0x1ad6, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662AF3
c3_at 0x1ad9, 3, mov eax, dword [byte eax + 0x18] ; VA=00662AF6
c3_at 0x1adc, 5, call near 0x8641d8 ; VA=00662AF9
c3_at 0x1ae1, 1, pop ebp ; VA=00662AFE
c3_at 0x1ae2, 3, ret 0xc ; VA=00662AFF
    D7_linker_align 2
c3_at 0x1ae7, 1, push ebp ; VA=00662B04
c3_at 0x1ae8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662B05
c3_at 0x1aea, 5, call near 0x705944 ; VA=00662B07
c3_at 0x1aef, 3, mov edx, dword [byte ebp + 8] ; VA=00662B0C
c3_at 0x1af2, 5, call near 0x7060d8 ; VA=00662B0F
c3_at 0x1af7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662B14
c3_at 0x1af9, 2, je short 0x662b26 ; VA=00662B16
c3_at 0x1afb, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00662B18
c3_at 0x1afe, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662B1B
c3_at 0x1b01, 3, mov eax, dword [byte eax + 0x18] ; VA=00662B1E
c3_at 0x1b04, 5, call near 0x86422c ; VA=00662B21
c3_at 0x1b09, 1, pop ebp ; VA=00662B26
c3_at 0x1b0a, 3, ret 0xc ; VA=00662B27
    D7_linker_align 2
c3_at 0x1b0f, 1, push ebp ; VA=00662B2C
c3_at 0x1b10, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662B2D
c3_at 0x1b12, 1, push ebx ; VA=00662B2F
c3_at 0x1b13, 5, call near 0x705944 ; VA=00662B30
c3_at 0x1b18, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662B35
c3_at 0x1b1b, 5, call near 0x7060d8 ; VA=00662B38
c3_at 0x1b20, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662B3D
c3_at 0x1b22, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00662B3F
c3_at 0x1b24, 2, je short 0x662b51 ; VA=00662B41
c3_at 0x1b26, 3, mov ecx, dword [byte ebp + 8] ; VA=00662B43
c3_at 0x1b29, 3, mov edx, dword [byte ebp + 0x10] ; VA=00662B46
c3_at 0x1b2c, 3, mov eax, dword [byte ebx + 0x18] ; VA=00662B49
c3_at 0x1b2f, 5, call near 0x864210 ; VA=00662B4C
c3_at 0x1b34, 1, pop ebx ; VA=00662B51
c3_at 0x1b35, 1, pop ebp ; VA=00662B52
c3_at 0x1b36, 3, ret 0xc ; VA=00662B53
    D7_linker_align 2
c3_at 0x1b3b, 1, push ebp ; VA=00662B58
c3_at 0x1b3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662B59
c3_at 0x1b3e, 5, call near 0x705944 ; VA=00662B5B
c3_at 0x1b43, 3, mov edx, dword [byte ebp + 8] ; VA=00662B60
c3_at 0x1b46, 5, call near 0x7060d8 ; VA=00662B63
c3_at 0x1b4b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662B68
c3_at 0x1b4d, 2, je short 0x662b79 ; VA=00662B6A
c3_at 0x1b4f, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662B6C
c3_at 0x1b52, 3, mov eax, dword [byte eax + 0x18] ; VA=00662B6F
c3_at 0x1b55, 5, call near 0x8642f8 ; VA=00662B72
c3_at 0x1b5a, 2, jmp short 0x662b7b ; VA=00662B77
c3_at 0x1b5c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662B79
c3_at 0x1b5e, 1, pop ebp ; VA=00662B7B
c3_at 0x1b5f, 3, ret 8 ; VA=00662B7C
    D7_linker_align 1
c3_at 0x1b63, 1, push ebp ; VA=00662B80
c3_at 0x1b64, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662B81
c3_at 0x1b66, 5, call near 0x705944 ; VA=00662B83
c3_at 0x1b6b, 3, mov edx, dword [byte ebp + 8] ; VA=00662B88
c3_at 0x1b6e, 5, call near 0x7060d8 ; VA=00662B8B
c3_at 0x1b73, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662B90
c3_at 0x1b75, 2, je short 0x662ba2 ; VA=00662B92
c3_at 0x1b77, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00662B94
c3_at 0x1b7a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662B97
c3_at 0x1b7d, 3, mov eax, dword [byte eax + 0x18] ; VA=00662B9A
c3_at 0x1b80, 5, call near 0x864350 ; VA=00662B9D
c3_at 0x1b85, 1, pop ebp ; VA=00662BA2
c3_at 0x1b86, 3, ret 0xc ; VA=00662BA3
    D7_linker_align 2
c3_at 0x1b8b, 1, push ebp ; VA=00662BA8
c3_at 0x1b8c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662BA9
c3_at 0x1b8e, 1, push ecx ; VA=00662BAB
c3_at 0x1b8f, 5, call near 0x705944 ; VA=00662BAC
c3_at 0x1b94, 3, mov edx, dword [byte ebp + 8] ; VA=00662BB1
c3_at 0x1b97, 5, call near 0x7060d8 ; VA=00662BB4
c3_at 0x1b9c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662BB9
c3_at 0x1b9e, 2, je short 0x662bcc ; VA=00662BBB
c3_at 0x1ba0, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662BBD
c3_at 0x1ba3, 3, mov eax, dword [byte eax + 0x18] ; VA=00662BC0
c3_at 0x1ba6, 5, call near 0x864238 ; VA=00662BC3
c3_at 0x1bab, 3, fstp dword [byte ebp - 4] ; VA=00662BC8
c3_at 0x1bae, 1, wait ; VA=00662BCB
c3_at 0x1baf, 3, fld dword [byte ebp - 4] ; VA=00662BCC
c3_at 0x1bb2, 1, pop ecx ; VA=00662BCF
c3_at 0x1bb3, 1, pop ebp ; VA=00662BD0
c3_at 0x1bb4, 3, ret 8 ; VA=00662BD1
c3_at 0x1bb7, 1, push ebp ; VA=00662BD4
c3_at 0x1bb8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662BD5
c3_at 0x1bba, 5, call near 0x705944 ; VA=00662BD7
c3_at 0x1bbf, 3, mov edx, dword [byte ebp + 8] ; VA=00662BDC
c3_at 0x1bc2, 5, call near 0x7060d8 ; VA=00662BDF
c3_at 0x1bc7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662BE4
c3_at 0x1bc9, 2, je short 0x662bf6 ; VA=00662BE6
c3_at 0x1bcb, 3, push dword [byte ebp + 0x10] ; VA=00662BE8
c3_at 0x1bce, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662BEB
c3_at 0x1bd1, 3, mov eax, dword [byte eax + 0x18] ; VA=00662BEE
c3_at 0x1bd4, 5, call near 0x86429c ; VA=00662BF1
c3_at 0x1bd9, 1, pop ebp ; VA=00662BF6
c3_at 0x1bda, 3, ret 0xc ; VA=00662BF7
    D7_linker_align 2
c3_at 0x1bdf, 1, push ebp ; VA=00662BFC
c3_at 0x1be0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662BFD
c3_at 0x1be2, 1, push ebx ; VA=00662BFF
c3_at 0x1be3, 5, call near 0x705944 ; VA=00662C00
c3_at 0x1be8, 3, mov edx, dword [byte ebp + 8] ; VA=00662C05
c3_at 0x1beb, 5, call near 0x7060d8 ; VA=00662C08
c3_at 0x1bf0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662C0D
c3_at 0x1bf2, 2, je short 0x662c1e ; VA=00662C0F
c3_at 0x1bf4, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662C11
c3_at 0x1bf7, 3, mov eax, dword [byte eax + 0x18] ; VA=00662C14
c3_at 0x1bfa, 5, call near 0x8643a8 ; VA=00662C17
c3_at 0x1bff, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662C1C
c3_at 0x1c01, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00662C1E
c3_at 0x1c03, 1, pop ebx ; VA=00662C20
c3_at 0x1c04, 1, pop ebp ; VA=00662C21
c3_at 0x1c05, 3, ret 8 ; VA=00662C22
    D7_linker_align 3
c3_at 0x1c0b, 1, push ebp ; VA=00662C28
c3_at 0x1c0c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662C29
c3_at 0x1c0e, 5, call near 0x705944 ; VA=00662C2B
c3_at 0x1c13, 3, mov edx, dword [byte ebp + 8] ; VA=00662C30
c3_at 0x1c16, 5, call near 0x7060d8 ; VA=00662C33
c3_at 0x1c1b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662C38
c3_at 0x1c1d, 2, je short 0x662c4a ; VA=00662C3A
c3_at 0x1c1f, 3, mov cl, byte [byte ebp + 0x10] ; VA=00662C3C
c3_at 0x1c22, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662C3F
c3_at 0x1c25, 3, mov eax, dword [byte eax + 0x18] ; VA=00662C42
c3_at 0x1c28, 5, call near 0x86444c ; VA=00662C45
c3_at 0x1c2d, 1, pop ebp ; VA=00662C4A
c3_at 0x1c2e, 3, ret 0xc ; VA=00662C4B
    D7_linker_align 2
c3_at 0x1c33, 1, push ebp ; VA=00662C50
c3_at 0x1c34, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662C51
c3_at 0x1c36, 1, push ebx ; VA=00662C53
c3_at 0x1c37, 5, call near 0x705944 ; VA=00662C54
c3_at 0x1c3c, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662C59
c3_at 0x1c3f, 5, call near 0x7060d8 ; VA=00662C5C
c3_at 0x1c44, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662C61
c3_at 0x1c46, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00662C63
c3_at 0x1c48, 2, je short 0x662c75 ; VA=00662C65
c3_at 0x1c4a, 3, mov ecx, dword [byte ebp + 8] ; VA=00662C67
c3_at 0x1c4d, 3, mov edx, dword [byte ebp + 0x10] ; VA=00662C6A
c3_at 0x1c50, 3, mov eax, dword [byte ebx + 0x18] ; VA=00662C6D
c3_at 0x1c53, 5, call near 0x864484 ; VA=00662C70
c3_at 0x1c58, 1, pop ebx ; VA=00662C75
c3_at 0x1c59, 1, pop ebp ; VA=00662C76
c3_at 0x1c5a, 3, ret 0xc ; VA=00662C77
    D7_linker_align 2
c3_at 0x1c5f, 1, push ebp ; VA=00662C7C
c3_at 0x1c60, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662C7D
c3_at 0x1c62, 5, call near 0x705944 ; VA=00662C7F
c3_at 0x1c67, 3, mov edx, dword [byte ebp + 8] ; VA=00662C84
c3_at 0x1c6a, 5, call near 0x7060d8 ; VA=00662C87
c3_at 0x1c6f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662C8C
c3_at 0x1c71, 2, je short 0x662c9e ; VA=00662C8E
c3_at 0x1c73, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00662C90
c3_at 0x1c76, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662C93
c3_at 0x1c79, 3, mov eax, dword [byte eax + 0x18] ; VA=00662C96
c3_at 0x1c7c, 5, call near 0x8644a0 ; VA=00662C99
c3_at 0x1c81, 1, pop ebp ; VA=00662C9E
c3_at 0x1c82, 3, ret 0xc ; VA=00662C9F
    D7_linker_align 2
c3_at 0x1c87, 1, push ebp ; VA=00662CA4
c3_at 0x1c88, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662CA5
c3_at 0x1c8a, 2, push strict byte 0 ; VA=00662CA7
c3_at 0x1c8c, 1, push ebx ; VA=00662CA9
c3_at 0x1c8d, 1, push esi ; VA=00662CAA
c3_at 0x1c8e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662CAB
c3_at 0x1c90, 1, push ebp ; VA=00662CAD
c3_at 0x1c91, 5, push strict dword 0x662d13 ; VA=00662CAE
c3_at 0x1c96, 3, push dword fs:[eax] ; VA=00662CB3
c3_at 0x1c99, 3, mov dword fs:[eax], esp ; VA=00662CB6
c3_at 0x1c9c, 3, lea eax, [byte ebp - 4] ; VA=00662CB9
c3_at 0x1c9f, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662CBC
c3_at 0x1ca2, 5, call near 0x405498 ; VA=00662CBF
c3_at 0x1ca7, 5, call near 0x705944 ; VA=00662CC4
c3_at 0x1cac, 3, mov edx, dword [byte ebp + 8] ; VA=00662CC9
c3_at 0x1caf, 5, call near 0x7060d8 ; VA=00662CCC
c3_at 0x1cb4, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00662CD1
c3_at 0x1cb6, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00662CD3
c3_at 0x1cb8, 2, je short 0x662cfd ; VA=00662CD5
c3_at 0x1cba, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662CD7
c3_at 0x1cbc, 5, call near 0x7b1f4c ; VA=00662CD9
c3_at 0x1cc1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662CDE
c3_at 0x1cc3, 1, dec ebx ; VA=00662CE0
c3_at 0x1cc4, 3, cmp ebx, strict byte 0 ; VA=00662CE1
c3_at 0x1cc7, 2, jl short 0x662cfd ; VA=00662CE4
c3_at 0x1cc9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00662CE6
c3_at 0x1ccb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662CE8
c3_at 0x1ccd, 5, call near 0x7b1d58 ; VA=00662CEA
c3_at 0x1cd2, 3, mov edx, dword [byte ebp - 4] ; VA=00662CEF
c3_at 0x1cd5, 5, call near 0x7ce44c ; VA=00662CF2
c3_at 0x1cda, 1, dec ebx ; VA=00662CF7
c3_at 0x1cdb, 3, cmp ebx, strict byte -1 ; VA=00662CF8
c3_at 0x1cde, 2, jne short 0x662ce6 ; VA=00662CFB
c3_at 0x1ce0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662CFD
c3_at 0x1ce2, 1, pop edx ; VA=00662CFF
c3_at 0x1ce3, 1, pop ecx ; VA=00662D00
c3_at 0x1ce4, 1, pop ecx ; VA=00662D01
c3_at 0x1ce5, 3, mov dword fs:[eax], edx ; VA=00662D02
c3_at 0x1ce8, 5, push strict dword 0x662d1a ; VA=00662D05
c3_at 0x1ced, 3, lea eax, [byte ebp - 4] ; VA=00662D0A
c3_at 0x1cf0, 5, call near 0x405400 ; VA=00662D0D
c3_at 0x1cf5, 1, ret ; VA=00662D12
c3_at 0x1cf6, 5, jmp near 0x404d1c ; VA=00662D13
c3_at 0x1cfb, 2, jmp short 0x662d0a ; VA=00662D18
c3_at 0x1cfd, 1, pop esi ; VA=00662D1A
c3_at 0x1cfe, 1, pop ebx ; VA=00662D1B
c3_at 0x1cff, 1, pop ecx ; VA=00662D1C
c3_at 0x1d00, 1, pop ebp ; VA=00662D1D
c3_at 0x1d01, 3, ret 8 ; VA=00662D1E
    D7_linker_align 3
c3_at 0x1d07, 1, push ebp ; VA=00662D24
c3_at 0x1d08, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662D25
c3_at 0x1d0a, 2, push strict byte 0 ; VA=00662D27
c3_at 0x1d0c, 1, push ebx ; VA=00662D29
c3_at 0x1d0d, 1, push esi ; VA=00662D2A
c3_at 0x1d0e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662D2B
c3_at 0x1d10, 1, push ebp ; VA=00662D2D
c3_at 0x1d11, 5, push strict dword 0x662d93 ; VA=00662D2E
c3_at 0x1d16, 3, push dword fs:[eax] ; VA=00662D33
c3_at 0x1d19, 3, mov dword fs:[eax], esp ; VA=00662D36
c3_at 0x1d1c, 3, lea eax, [byte ebp - 4] ; VA=00662D39
c3_at 0x1d1f, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662D3C
c3_at 0x1d22, 5, call near 0x405498 ; VA=00662D3F
c3_at 0x1d27, 5, call near 0x705944 ; VA=00662D44
c3_at 0x1d2c, 3, mov edx, dword [byte ebp + 8] ; VA=00662D49
c3_at 0x1d2f, 5, call near 0x7060d8 ; VA=00662D4C
c3_at 0x1d34, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00662D51
c3_at 0x1d36, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00662D53
c3_at 0x1d38, 2, je short 0x662d7d ; VA=00662D55
c3_at 0x1d3a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662D57
c3_at 0x1d3c, 5, call near 0x7b1f4c ; VA=00662D59
c3_at 0x1d41, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662D5E
c3_at 0x1d43, 1, dec ebx ; VA=00662D60
c3_at 0x1d44, 3, cmp ebx, strict byte 0 ; VA=00662D61
c3_at 0x1d47, 2, jl short 0x662d7d ; VA=00662D64
c3_at 0x1d49, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00662D66
c3_at 0x1d4b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662D68
c3_at 0x1d4d, 5, call near 0x7b1d58 ; VA=00662D6A
c3_at 0x1d52, 3, mov edx, dword [byte ebp - 4] ; VA=00662D6F
c3_at 0x1d55, 5, call near 0x7ce4cc ; VA=00662D72
c3_at 0x1d5a, 1, dec ebx ; VA=00662D77
c3_at 0x1d5b, 3, cmp ebx, strict byte -1 ; VA=00662D78
c3_at 0x1d5e, 2, jne short 0x662d66 ; VA=00662D7B
c3_at 0x1d60, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662D7D
c3_at 0x1d62, 1, pop edx ; VA=00662D7F
c3_at 0x1d63, 1, pop ecx ; VA=00662D80
c3_at 0x1d64, 1, pop ecx ; VA=00662D81
c3_at 0x1d65, 3, mov dword fs:[eax], edx ; VA=00662D82
c3_at 0x1d68, 5, push strict dword 0x662d9a ; VA=00662D85
c3_at 0x1d6d, 3, lea eax, [byte ebp - 4] ; VA=00662D8A
c3_at 0x1d70, 5, call near 0x405400 ; VA=00662D8D
c3_at 0x1d75, 1, ret ; VA=00662D92
c3_at 0x1d76, 5, jmp near 0x404d1c ; VA=00662D93
c3_at 0x1d7b, 2, jmp short 0x662d8a ; VA=00662D98
c3_at 0x1d7d, 1, pop esi ; VA=00662D9A
c3_at 0x1d7e, 1, pop ebx ; VA=00662D9B
c3_at 0x1d7f, 1, pop ecx ; VA=00662D9C
c3_at 0x1d80, 1, pop ebp ; VA=00662D9D
c3_at 0x1d81, 3, ret 8 ; VA=00662D9E
    D7_linker_align 3
c3_at 0x1d87, 1, push ebp ; VA=00662DA4
c3_at 0x1d88, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662DA5
c3_at 0x1d8a, 1, push ebx ; VA=00662DA7
c3_at 0x1d8b, 1, push esi ; VA=00662DA8
c3_at 0x1d8c, 1, push edi ; VA=00662DA9
c3_at 0x1d8d, 3, mov edi, dword [byte ebp + 0xc] ; VA=00662DAA
c3_at 0x1d90, 5, call near 0x705944 ; VA=00662DAD
c3_at 0x1d95, 3, mov edx, dword [byte ebp + 8] ; VA=00662DB2
c3_at 0x1d98, 5, call near 0x7060d8 ; VA=00662DB5
c3_at 0x1d9d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00662DBA
c3_at 0x1d9f, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00662DBC
c3_at 0x1da1, 2, je short 0x662df6 ; VA=00662DBE
c3_at 0x1da3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662DC0
c3_at 0x1da5, 5, call near 0x7b1f4c ; VA=00662DC2
c3_at 0x1daa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662DC7
c3_at 0x1dac, 1, dec ebx ; VA=00662DC9
c3_at 0x1dad, 3, cmp ebx, strict byte 0 ; VA=00662DCA
c3_at 0x1db0, 2, jl short 0x662df6 ; VA=00662DCD
c3_at 0x1db2, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00662DCF
c3_at 0x1db4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662DD1
c3_at 0x1db6, 5, call near 0x7b1d58 ; VA=00662DD3
c3_at 0x1dbb, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00662DD8
c3_at 0x1dbd, 5, call near 0x7ce44c ; VA=00662DDA
c3_at 0x1dc2, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00662DDF
c3_at 0x1dc4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662DE1
c3_at 0x1dc6, 5, call near 0x7b1d58 ; VA=00662DE3
c3_at 0x1dcb, 3, mov edx, dword [byte ebp + 0x10] ; VA=00662DE8
c3_at 0x1dce, 5, call near 0x7ce4cc ; VA=00662DEB
c3_at 0x1dd3, 1, dec ebx ; VA=00662DF0
c3_at 0x1dd4, 3, cmp ebx, strict byte -1 ; VA=00662DF1
c3_at 0x1dd7, 2, jne short 0x662dcf ; VA=00662DF4
c3_at 0x1dd9, 1, pop edi ; VA=00662DF6
c3_at 0x1dda, 1, pop esi ; VA=00662DF7
c3_at 0x1ddb, 1, pop ebx ; VA=00662DF8
c3_at 0x1ddc, 1, pop ebp ; VA=00662DF9
c3_at 0x1ddd, 3, ret 0xc ; VA=00662DFA
    D7_linker_align 3
c3_at 0x1de3, 1, push ebp ; VA=00662E00
c3_at 0x1de4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662E01
c3_at 0x1de6, 5, call near 0x705944 ; VA=00662E03
c3_at 0x1deb, 3, mov edx, dword [byte ebp + 8] ; VA=00662E08
c3_at 0x1dee, 5, call near 0x7060d8 ; VA=00662E0B
c3_at 0x1df3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662E10
c3_at 0x1df5, 2, je short 0x662e1e ; VA=00662E12
c3_at 0x1df7, 3, mov eax, dword [byte eax + 0x18] ; VA=00662E14
c3_at 0x1dfa, 5, call near 0x8644ac ; VA=00662E17
c3_at 0x1dff, 2, jmp short 0x662e20 ; VA=00662E1C
c3_at 0x1e01, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662E1E
c3_at 0x1e03, 1, pop ebp ; VA=00662E20
c3_at 0x1e04, 3, ret 4 ; VA=00662E21
c3_at 0x1e07, 1, push ebp ; VA=00662E24
c3_at 0x1e08, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662E25
c3_at 0x1e0a, 5, call near 0x705944 ; VA=00662E27
c3_at 0x1e0f, 3, mov edx, dword [byte ebp + 8] ; VA=00662E2C
c3_at 0x1e12, 5, call near 0x7060d8 ; VA=00662E2F
c3_at 0x1e17, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00662E34
c3_at 0x1e19, 2, je short 0x662e43 ; VA=00662E36
c3_at 0x1e1b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662E38
c3_at 0x1e1e, 3, mov eax, dword [byte eax + 0x18] ; VA=00662E3B
c3_at 0x1e21, 5, call near 0x8644b8 ; VA=00662E3E
c3_at 0x1e26, 1, pop ebp ; VA=00662E43
c3_at 0x1e27, 3, ret 8 ; VA=00662E44
    D7_linker_align 1
c3_at 0x1e2b, 1, push ebp ; VA=00662E48
c3_at 0x1e2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662E49
c3_at 0x1e2e, 1, push ebx ; VA=00662E4B
c3_at 0x1e2f, 1, push esi ; VA=00662E4C
c3_at 0x1e30, 1, push edi ; VA=00662E4D
c3_at 0x1e31, 3, mov edi, dword [byte ebp + 0xc] ; VA=00662E4E
c3_at 0x1e34, 5, call near 0x705944 ; VA=00662E51
c3_at 0x1e39, 3, mov edx, dword [byte ebp + 8] ; VA=00662E56
c3_at 0x1e3c, 5, call near 0x7060d8 ; VA=00662E59
c3_at 0x1e41, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00662E5E
c3_at 0x1e43, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00662E60
c3_at 0x1e45, 2, je short 0x662e8f ; VA=00662E62
c3_at 0x1e47, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662E64
c3_at 0x1e49, 5, call near 0x7b1f4c ; VA=00662E66
c3_at 0x1e4e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662E6B
c3_at 0x1e50, 1, dec ebx ; VA=00662E6D
c3_at 0x1e51, 3, cmp ebx, strict byte 0 ; VA=00662E6E
c3_at 0x1e54, 2, jl short 0x662e8f ; VA=00662E71
c3_at 0x1e56, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00662E73
c3_at 0x1e58, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00662E75
c3_at 0x1e5a, 5, call near 0x7b1d58 ; VA=00662E77
c3_at 0x1e5f, 6, mov eax, dword [dword eax + 0xcc] ; VA=00662E7C
c3_at 0x1e65, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00662E82
c3_at 0x1e67, 5, call near 0x7d1d34 ; VA=00662E84
c3_at 0x1e6c, 1, dec ebx ; VA=00662E89
c3_at 0x1e6d, 3, cmp ebx, strict byte -1 ; VA=00662E8A
c3_at 0x1e70, 2, jne short 0x662e73 ; VA=00662E8D
c3_at 0x1e72, 1, pop edi ; VA=00662E8F
c3_at 0x1e73, 1, pop esi ; VA=00662E90
c3_at 0x1e74, 1, pop ebx ; VA=00662E91
c3_at 0x1e75, 1, pop ebp ; VA=00662E92
c3_at 0x1e76, 3, ret 8 ; VA=00662E93
    D7_linker_align 2
c3_at 0x1e7b, 1, push ebp ; VA=00662E98
c3_at 0x1e7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662E99
c3_at 0x1e7e, 2, push strict byte 0 ; VA=00662E9B
c3_at 0x1e80, 2, push strict byte 0 ; VA=00662E9D
c3_at 0x1e82, 2, push strict byte 0 ; VA=00662E9F
c3_at 0x1e84, 1, push ebx ; VA=00662EA1
c3_at 0x1e85, 1, push esi ; VA=00662EA2
c3_at 0x1e86, 1, push edi ; VA=00662EA3
c3_at 0x1e87, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662EA4
c3_at 0x1e89, 1, push ebp ; VA=00662EA6
c3_at 0x1e8a, 5, push strict dword 0x662f62 ; VA=00662EA7
c3_at 0x1e8f, 3, push dword fs:[eax] ; VA=00662EAC
c3_at 0x1e92, 3, mov dword fs:[eax], esp ; VA=00662EAF
c3_at 0x1e95, 3, lea eax, [byte ebp - 8] ; VA=00662EB2
c3_at 0x1e98, 3, mov edx, dword [byte ebp + 0xc] ; VA=00662EB5
c3_at 0x1e9b, 5, call near 0x405498 ; VA=00662EB8
c3_at 0x1ea0, 3, or edi, strict byte 0xffffffff ; VA=00662EBD
c3_at 0x1ea3, 5, call near 0x705944 ; VA=00662EC0
c3_at 0x1ea8, 3, mov edx, dword [byte ebp + 8] ; VA=00662EC5
c3_at 0x1eab, 5, call near 0x7060d8 ; VA=00662EC8
c3_at 0x1eb0, 3, mov dword [byte ebp - 4], eax ; VA=00662ECD
c3_at 0x1eb3, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=00662ED0
c3_at 0x1eb7, 2, je short 0x662f47 ; VA=00662ED4
c3_at 0x1eb9, 3, mov eax, dword [byte ebp - 4] ; VA=00662ED6
c3_at 0x1ebc, 5, call near 0x7b1f4c ; VA=00662ED9
c3_at 0x1ec1, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00662EDE
c3_at 0x1ec3, 1, dec esi ; VA=00662EE0
c3_at 0x1ec4, 3, cmp esi, strict byte 0 ; VA=00662EE1
c3_at 0x1ec7, 2, jl short 0x662f47 ; VA=00662EE4
c3_at 0x1ec9, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00662EE6
c3_at 0x1ecb, 3, mov eax, dword [byte ebp - 4] ; VA=00662EE8
c3_at 0x1ece, 5, call near 0x7b1d58 ; VA=00662EEB
c3_at 0x1ed3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662EF0
c3_at 0x1ed5, 3, lea ecx, [byte ebp - 0xc] ; VA=00662EF2
c3_at 0x1ed8, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00662EF5
c3_at 0x1ede, 3, mov eax, dword [byte eax + 0x28] ; VA=00662EFB
c3_at 0x1ee1, 3, mov eax, dword [byte eax + 0x10] ; VA=00662EFE
c3_at 0x1ee4, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00662F01
c3_at 0x1ee6, 5, call near 0x863e74 ; VA=00662F03
c3_at 0x1eeb, 3, mov eax, dword [byte ebp - 0xc] ; VA=00662F08
c3_at 0x1eee, 3, mov edx, dword [byte ebp - 8] ; VA=00662F0B
c3_at 0x1ef1, 5, call near 0x40be30 ; VA=00662F0E
c3_at 0x1ef6, 2, c3rr 0x84, al, al ; test al, al ; VA=00662F13
c3_at 0x1ef8, 2, je short 0x662f22 ; VA=00662F15
c3_at 0x1efa, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00662F17
c3_at 0x1efc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00662F19
c3_at 0x1efe, 5, call near 0x7ca4f8 ; VA=00662F1B
c3_at 0x1f03, 2, jmp short 0x662f41 ; VA=00662F20
c3_at 0x1f05, 6, mov eax, dword [dword ebx + 0xc8] ; VA=00662F22
c3_at 0x1f0b, 3, mov eax, dword [byte eax + 0x28] ; VA=00662F28
c3_at 0x1f0e, 3, mov eax, dword [byte eax + 0x10] ; VA=00662F2B
c3_at 0x1f11, 3, mov edx, dword [byte ebp - 8] ; VA=00662F2E
c3_at 0x1f14, 5, call near 0x863c3c ; VA=00662F31
c3_at 0x1f19, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00662F36
c3_at 0x1f1b, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00662F38
c3_at 0x1f1d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00662F3A
c3_at 0x1f1f, 5, call near 0x7ca4f8 ; VA=00662F3C
c3_at 0x1f24, 1, dec esi ; VA=00662F41
c3_at 0x1f25, 3, cmp esi, strict byte -1 ; VA=00662F42
c3_at 0x1f28, 2, jne short 0x662ee6 ; VA=00662F45
c3_at 0x1f2a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662F47
c3_at 0x1f2c, 1, pop edx ; VA=00662F49
c3_at 0x1f2d, 1, pop ecx ; VA=00662F4A
c3_at 0x1f2e, 1, pop ecx ; VA=00662F4B
c3_at 0x1f2f, 3, mov dword fs:[eax], edx ; VA=00662F4C
c3_at 0x1f32, 5, push strict dword 0x662f69 ; VA=00662F4F
c3_at 0x1f37, 3, lea eax, [byte ebp - 0xc] ; VA=00662F54
c3_at 0x1f3a, 5, mov edx, strict dword 2 ; VA=00662F57
c3_at 0x1f3f, 5, call near 0x405424 ; VA=00662F5C
c3_at 0x1f44, 1, ret ; VA=00662F61
opaque 0x1f45, 0x262362, 0x10
    D7_linker_align 2
c3_at 0x1f57, 1, push ebp ; VA=00662F74
c3_at 0x1f58, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00662F75
c3_at 0x1f5a, 2, push strict byte 0 ; VA=00662F77
c3_at 0x1f5c, 2, push strict byte 0 ; VA=00662F79
c3_at 0x1f5e, 2, push strict byte 0 ; VA=00662F7B
c3_at 0x1f60, 1, push ebx ; VA=00662F7D
c3_at 0x1f61, 1, push esi ; VA=00662F7E
c3_at 0x1f62, 1, push edi ; VA=00662F7F
c3_at 0x1f63, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00662F80
c3_at 0x1f65, 1, push ebp ; VA=00662F82
c3_at 0x1f66, 5, push strict dword 0x66304c ; VA=00662F83
c3_at 0x1f6b, 3, push dword fs:[eax] ; VA=00662F88
c3_at 0x1f6e, 3, mov dword fs:[eax], esp ; VA=00662F8B
c3_at 0x1f71, 3, lea eax, [byte ebp - 8] ; VA=00662F8E
c3_at 0x1f74, 3, mov edx, dword [byte ebp + 0x10] ; VA=00662F91
c3_at 0x1f77, 5, call near 0x405498 ; VA=00662F94
c3_at 0x1f7c, 7, mov dword [byte ebp - 4], strict dword 0xffffffff ; VA=00662F99
c3_at 0x1f83, 5, call near 0x705944 ; VA=00662FA0
c3_at 0x1f88, 3, mov edx, dword [byte ebp + 8] ; VA=00662FA5
c3_at 0x1f8b, 5, call near 0x7060d8 ; VA=00662FA8
c3_at 0x1f90, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00662FAD
c3_at 0x1f92, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00662FAF
c3_at 0x1f94, 2, je short 0x663031 ; VA=00662FB1
c3_at 0x1f96, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00662FB3
c3_at 0x1f98, 5, call near 0x7b1f4c ; VA=00662FB5
c3_at 0x1f9d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00662FBA
c3_at 0x1f9f, 1, dec ebx ; VA=00662FBC
c3_at 0x1fa0, 3, cmp ebx, strict byte 0 ; VA=00662FBD
c3_at 0x1fa3, 2, jl short 0x663031 ; VA=00662FC0
c3_at 0x1fa5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00662FC2
c3_at 0x1fa7, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00662FC4
c3_at 0x1fa9, 5, call near 0x7b1d58 ; VA=00662FC6
c3_at 0x1fae, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00662FCB
c3_at 0x1fb0, 6, mov eax, dword [dword esi + 0x170] ; VA=00662FCD
c3_at 0x1fb6, 3, cmp eax, dword [byte ebp + 0xc] ; VA=00662FD3
c3_at 0x1fb9, 2, jne short 0x66302b ; VA=00662FD6
c3_at 0x1fbb, 3, lea ecx, [byte ebp - 0xc] ; VA=00662FD8
c3_at 0x1fbe, 6, mov eax, dword [dword esi + 0xc8] ; VA=00662FDB
c3_at 0x1fc4, 3, mov eax, dword [byte eax + 0x28] ; VA=00662FE1
c3_at 0x1fc7, 3, mov eax, dword [byte eax + 0x10] ; VA=00662FE4
c3_at 0x1fca, 3, mov edx, dword [byte ebp - 4] ; VA=00662FE7
c3_at 0x1fcd, 5, call near 0x863e74 ; VA=00662FEA
c3_at 0x1fd2, 3, mov eax, dword [byte ebp - 0xc] ; VA=00662FEF
c3_at 0x1fd5, 3, mov edx, dword [byte ebp - 8] ; VA=00662FF2
c3_at 0x1fd8, 5, call near 0x40be30 ; VA=00662FF5
c3_at 0x1fdd, 2, c3rr 0x84, al, al ; test al, al ; VA=00662FFA
c3_at 0x1fdf, 2, je short 0x66300a ; VA=00662FFC
c3_at 0x1fe1, 3, mov edx, dword [byte ebp - 4] ; VA=00662FFE
c3_at 0x1fe4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00663001
c3_at 0x1fe6, 5, call near 0x7ca4f8 ; VA=00663003
c3_at 0x1feb, 2, jmp short 0x66302b ; VA=00663008
c3_at 0x1fed, 6, mov eax, dword [dword esi + 0xc8] ; VA=0066300A
c3_at 0x1ff3, 3, mov eax, dword [byte eax + 0x28] ; VA=00663010
c3_at 0x1ff6, 3, mov eax, dword [byte eax + 0x10] ; VA=00663013
c3_at 0x1ff9, 3, mov edx, dword [byte ebp - 8] ; VA=00663016
c3_at 0x1ffc, 5, call near 0x863c3c ; VA=00663019
c3_at 0x2001, 3, mov dword [byte ebp - 4], eax ; VA=0066301E
c3_at 0x2004, 3, mov edx, dword [byte ebp - 4] ; VA=00663021
c3_at 0x2007, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00663024
c3_at 0x2009, 5, call near 0x7ca4f8 ; VA=00663026
c3_at 0x200e, 1, dec ebx ; VA=0066302B
c3_at 0x200f, 3, cmp ebx, strict byte -1 ; VA=0066302C
c3_at 0x2012, 2, jne short 0x662fc2 ; VA=0066302F
c3_at 0x2014, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663031
c3_at 0x2016, 1, pop edx ; VA=00663033
c3_at 0x2017, 1, pop ecx ; VA=00663034
c3_at 0x2018, 1, pop ecx ; VA=00663035
c3_at 0x2019, 3, mov dword fs:[eax], edx ; VA=00663036
c3_at 0x201c, 5, push strict dword 0x663053 ; VA=00663039
c3_at 0x2021, 3, lea eax, [byte ebp - 0xc] ; VA=0066303E
c3_at 0x2024, 5, mov edx, strict dword 2 ; VA=00663041
c3_at 0x2029, 5, call near 0x405424 ; VA=00663046
c3_at 0x202e, 1, ret ; VA=0066304B
opaque 0x202f, 0x26244c, 0x10
c3_at 0x203f, 1, push ebp ; VA=0066305C
c3_at 0x2040, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066305D
c3_at 0x2042, 3, add esp, strict byte -0x2c ; VA=0066305F
c3_at 0x2045, 1, push ebx ; VA=00663062
c3_at 0x2046, 1, push esi ; VA=00663063
c3_at 0x2047, 1, push edi ; VA=00663064
c3_at 0x2048, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663065
c3_at 0x204a, 3, mov dword [byte ebp - 0x2c], eax ; VA=00663067
c3_at 0x204d, 3, mov dword [byte ebp - 0x28], eax ; VA=0066306A
c3_at 0x2050, 3, mov dword [byte ebp - 0x24], eax ; VA=0066306D
c3_at 0x2053, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663070
c3_at 0x2055, 1, push ebp ; VA=00663072
c3_at 0x2056, 5, push strict dword 0x663353 ; VA=00663073
c3_at 0x205b, 3, push dword fs:[eax] ; VA=00663078
c3_at 0x205e, 3, mov dword fs:[eax], esp ; VA=0066307B
c3_at 0x2061, 5, call near 0x705944 ; VA=0066307E
c3_at 0x2066, 3, mov edx, dword [byte ebp + 8] ; VA=00663083
c3_at 0x2069, 5, call near 0x7060d8 ; VA=00663086
c3_at 0x206e, 3, mov dword [byte ebp - 4], eax ; VA=0066308B
c3_at 0x2071, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=0066308E
c3_at 0x2075, 6, je near 0x663338 ; VA=00663092
c3_at 0x207b, 3, or esi, strict byte 0xffffffff ; VA=00663098
c3_at 0x207e, 3, mov eax, dword [byte ebp - 4] ; VA=0066309B
c3_at 0x2081, 3, mov eax, dword [byte eax + 0x14] ; VA=0066309E
c3_at 0x2084, 3, mov eax, dword [byte eax + 0x18] ; VA=006630A1
c3_at 0x2087, 1, dec eax ; VA=006630A4
c3_at 0x2088, 3, mov dword [byte ebp - 0x20], eax ; VA=006630A5
c3_at 0x208b, 3, fild dword [byte ebp - 0x20] ; VA=006630A8
c3_at 0x208e, 3, fmul dword [byte ebp + 0x18] ; VA=006630AB
c3_at 0x2091, 3, fadd dword [byte ebp + 0x10] ; VA=006630AE
c3_at 0x2094, 3, fstp dword [byte ebp - 0x10] ; VA=006630B1
c3_at 0x2097, 1, wait ; VA=006630B4
c3_at 0x2098, 3, mov eax, dword [byte ebp - 4] ; VA=006630B5
c3_at 0x209b, 5, call near 0x7b049c ; VA=006630B8
c3_at 0x20a0, 3, mov dword [byte ebp - 8], eax ; VA=006630BD
c3_at 0x20a3, 3, mov eax, dword [byte ebp - 4] ; VA=006630C0
c3_at 0x20a6, 7, cmp byte [dword eax + 0xa4], strict byte 0 ; VA=006630C3
c3_at 0x20ad, 6, je near 0x663166 ; VA=006630CA
c3_at 0x20b3, 3, mov eax, dword [byte ebp - 4] ; VA=006630D0
c3_at 0x20b6, 5, call near 0x7b1f4c ; VA=006630D3
c3_at 0x20bb, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006630D8
c3_at 0x20bd, 1, dec edi ; VA=006630DA
c3_at 0x20be, 3, cmp edi, strict byte 0 ; VA=006630DB
c3_at 0x20c1, 6, jl near 0x663338 ; VA=006630DE
c3_at 0x20c7, 3, mov eax, dword [byte ebp - 8] ; VA=006630E4
c3_at 0x20ca, 5, call near 0x78ee24 ; VA=006630E7
c3_at 0x20cf, 2, fstp st0 ; VA=006630EC
c3_at 0x20d1, 3, mov eax, dword [byte ebp - 8] ; VA=006630EE
c3_at 0x20d4, 5, call near 0x78e2bc ; VA=006630F1
c3_at 0x20d9, 3, fmul dword [byte ebp + 0x14] ; VA=006630F6
c3_at 0x20dc, 3, fstp dword [byte ebp - 0x14] ; VA=006630F9
c3_at 0x20df, 1, wait ; VA=006630FC
c3_at 0x20e0, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006630FD
c3_at 0x20e2, 3, mov eax, dword [byte ebp - 4] ; VA=006630FF
c3_at 0x20e5, 5, call near 0x7b1d58 ; VA=00663102
c3_at 0x20ea, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663107
c3_at 0x20ec, 3, lea ecx, [byte ebp - 0x24] ; VA=00663109
c3_at 0x20ef, 6, mov eax, dword [dword ebx + 0xc8] ; VA=0066310C
c3_at 0x20f5, 3, mov eax, dword [byte eax + 0x28] ; VA=00663112
c3_at 0x20f8, 3, mov eax, dword [byte eax + 0x10] ; VA=00663115
c3_at 0x20fb, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00663118
c3_at 0x20fd, 5, call near 0x863e74 ; VA=0066311A
c3_at 0x2102, 3, mov eax, dword [byte ebp - 0x24] ; VA=0066311F
c3_at 0x2105, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663122
c3_at 0x2108, 5, call near 0x40be30 ; VA=00663125
c3_at 0x210d, 2, c3rr 0x84, al, al ; test al, al ; VA=0066312A
c3_at 0x210f, 2, jne short 0x663144 ; VA=0066312C
c3_at 0x2111, 6, mov eax, dword [dword ebx + 0xc8] ; VA=0066312E
c3_at 0x2117, 3, mov eax, dword [byte eax + 0x28] ; VA=00663134
c3_at 0x211a, 3, mov eax, dword [byte eax + 0x10] ; VA=00663137
c3_at 0x211d, 3, mov edx, dword [byte ebp + 0xc] ; VA=0066313A
c3_at 0x2120, 5, call near 0x863c3c ; VA=0066313D
c3_at 0x2125, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00663142
c3_at 0x2127, 6, mov eax, dword [dword ebx + 0x17c] ; VA=00663144
c3_at 0x212d, 1, dec eax ; VA=0066314A
c3_at 0x212e, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=0066314B
c3_at 0x2130, 2, je short 0x66315b ; VA=0066314D
c3_at 0x2132, 3, push dword [byte ebp - 0x14] ; VA=0066314F
c3_at 0x2135, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00663152
c3_at 0x2137, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663154
c3_at 0x2139, 5, call near 0x7ca388 ; VA=00663156
c3_at 0x213e, 1, dec edi ; VA=0066315B
c3_at 0x213f, 3, cmp edi, strict byte -1 ; VA=0066315C
c3_at 0x2142, 2, jne short 0x6630e4 ; VA=0066315F
c3_at 0x2144, 5, jmp near 0x663338 ; VA=00663161
c3_at 0x2149, 3, mov eax, dword [byte ebp - 4] ; VA=00663166
c3_at 0x214c, 7, cmp byte [dword eax + 0xa6], strict byte 0 ; VA=00663169
c3_at 0x2153, 6, je near 0x66325f ; VA=00663170
c3_at 0x2159, 3, mov eax, dword [byte ebp - 4] ; VA=00663176
c3_at 0x215c, 3, mov eax, dword [byte eax + 0x14] ; VA=00663179
c3_at 0x215f, 3, mov eax, dword [byte eax + 0x18] ; VA=0066317C
c3_at 0x2162, 1, dec eax ; VA=0066317F
c3_at 0x2163, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663180
c3_at 0x2165, 6, jl near 0x663338 ; VA=00663182
c3_at 0x216b, 1, inc eax ; VA=00663188
c3_at 0x216c, 3, mov dword [byte ebp - 0x18], eax ; VA=00663189
c3_at 0x216f, 7, mov dword [byte ebp - 0xc], strict dword 0 ; VA=0066318C
c3_at 0x2176, 3, mov eax, dword [byte ebp - 4] ; VA=00663193
c3_at 0x2179, 3, mov eax, dword [byte eax + 0x14] ; VA=00663196
c3_at 0x217c, 3, mov eax, dword [byte eax + 0x10] ; VA=00663199
c3_at 0x217f, 1, dec eax ; VA=0066319C
c3_at 0x2180, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066319D
c3_at 0x2182, 6, jl near 0x663244 ; VA=0066319F
c3_at 0x2188, 1, inc eax ; VA=006631A5
c3_at 0x2189, 3, mov dword [byte ebp - 0x1c], eax ; VA=006631A6
c3_at 0x218c, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=006631A9
c3_at 0x218e, 3, mov eax, dword [byte ebp - 4] ; VA=006631AB
c3_at 0x2191, 3, mov eax, dword [byte eax + 0x14] ; VA=006631AE
c3_at 0x2194, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=006631B1
c3_at 0x2196, 3, mov edx, dword [byte ebp - 0xc] ; VA=006631B3
c3_at 0x2199, 5, call near 0x7c126c ; VA=006631B6
c3_at 0x219e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006631BB
c3_at 0x21a0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006631BD
c3_at 0x21a2, 2, je short 0x66323a ; VA=006631BF
c3_at 0x21a4, 3, mov eax, dword [byte ebp - 8] ; VA=006631C1
c3_at 0x21a7, 5, call near 0x78ee24 ; VA=006631C4
c3_at 0x21ac, 2, fstp st0 ; VA=006631C9
c3_at 0x21ae, 3, mov eax, dword [byte ebp - 8] ; VA=006631CB
c3_at 0x21b1, 5, call near 0x78e2bc ; VA=006631CE
c3_at 0x21b6, 3, fmul dword [byte ebp + 0x14] ; VA=006631D3
c3_at 0x21b9, 3, fld dword [byte ebp + 0x14] ; VA=006631D6
c3_at 0x21bc, 6, fdiv dword [dword 0x663364] ; VA=006631D9
c3_at 0x21c2, 2, fsubp st1 ; VA=006631DF
c3_at 0x21c4, 3, fadd dword [byte ebp - 0x10] ; VA=006631E1
c3_at 0x21c7, 3, fstp dword [byte ebp - 0x14] ; VA=006631E4
c3_at 0x21ca, 1, wait ; VA=006631E7
c3_at 0x21cb, 3, lea ecx, [byte ebp - 0x28] ; VA=006631E8
c3_at 0x21ce, 6, mov eax, dword [dword ebx + 0xc8] ; VA=006631EB
c3_at 0x21d4, 3, mov eax, dword [byte eax + 0x28] ; VA=006631F1
c3_at 0x21d7, 3, mov eax, dword [byte eax + 0x10] ; VA=006631F4
c3_at 0x21da, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006631F7
c3_at 0x21dc, 5, call near 0x863e74 ; VA=006631F9
c3_at 0x21e1, 3, mov eax, dword [byte ebp - 0x28] ; VA=006631FE
c3_at 0x21e4, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663201
c3_at 0x21e7, 5, call near 0x40be30 ; VA=00663204
c3_at 0x21ec, 2, c3rr 0x84, al, al ; test al, al ; VA=00663209
c3_at 0x21ee, 2, jne short 0x663223 ; VA=0066320B
c3_at 0x21f0, 6, mov eax, dword [dword ebx + 0xc8] ; VA=0066320D
c3_at 0x21f6, 3, mov eax, dword [byte eax + 0x28] ; VA=00663213
c3_at 0x21f9, 3, mov eax, dword [byte eax + 0x10] ; VA=00663216
c3_at 0x21fc, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663219
c3_at 0x21ff, 5, call near 0x863c3c ; VA=0066321C
c3_at 0x2204, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00663221
c3_at 0x2206, 6, mov eax, dword [dword ebx + 0x17c] ; VA=00663223
c3_at 0x220c, 1, dec eax ; VA=00663229
c3_at 0x220d, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=0066322A
c3_at 0x220f, 2, je short 0x66323a ; VA=0066322C
c3_at 0x2211, 3, push dword [byte ebp - 0x14] ; VA=0066322E
c3_at 0x2214, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00663231
c3_at 0x2216, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663233
c3_at 0x2218, 5, call near 0x7ca388 ; VA=00663235
c3_at 0x221d, 1, inc edi ; VA=0066323A
c3_at 0x221e, 3, dec dword [byte ebp - 0x1c] ; VA=0066323B
c3_at 0x2221, 6, jne near 0x6631ab ; VA=0066323E
c3_at 0x2227, 3, fld dword [byte ebp - 0x10] ; VA=00663244
c3_at 0x222a, 3, fsub dword [byte ebp + 0x18] ; VA=00663247
c3_at 0x222d, 3, fstp dword [byte ebp - 0x10] ; VA=0066324A
c3_at 0x2230, 1, wait ; VA=0066324D
c3_at 0x2231, 3, inc dword [byte ebp - 0xc] ; VA=0066324E
c3_at 0x2234, 3, dec dword [byte ebp - 0x18] ; VA=00663251
c3_at 0x2237, 6, jne near 0x663193 ; VA=00663254
c3_at 0x223d, 5, jmp near 0x663338 ; VA=0066325A
c3_at 0x2242, 3, mov eax, dword [byte ebp - 4] ; VA=0066325F
c3_at 0x2245, 3, mov eax, dword [byte eax + 0x14] ; VA=00663262
c3_at 0x2248, 3, mov eax, dword [byte eax + 0x18] ; VA=00663265
c3_at 0x224b, 1, dec eax ; VA=00663268
c3_at 0x224c, 3, cmp eax, strict byte 0 ; VA=00663269
c3_at 0x224f, 6, jl near 0x663338 ; VA=0066326C
c3_at 0x2255, 3, mov dword [byte ebp - 0xc], eax ; VA=00663272
c3_at 0x2258, 3, mov eax, dword [byte ebp - 4] ; VA=00663275
c3_at 0x225b, 3, mov eax, dword [byte eax + 0x14] ; VA=00663278
c3_at 0x225e, 3, mov edi, dword [byte eax + 0x10] ; VA=0066327B
c3_at 0x2261, 1, dec edi ; VA=0066327E
c3_at 0x2262, 3, cmp edi, strict byte 0 ; VA=0066327F
c3_at 0x2265, 6, jl near 0x663321 ; VA=00663282
c3_at 0x226b, 3, mov eax, dword [byte ebp - 4] ; VA=00663288
c3_at 0x226e, 3, mov eax, dword [byte eax + 0x14] ; VA=0066328B
c3_at 0x2271, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=0066328E
c3_at 0x2273, 3, mov edx, dword [byte ebp - 0xc] ; VA=00663290
c3_at 0x2276, 5, call near 0x7c126c ; VA=00663293
c3_at 0x227b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663298
c3_at 0x227d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066329A
c3_at 0x227f, 2, je short 0x663317 ; VA=0066329C
c3_at 0x2281, 3, mov eax, dword [byte ebp - 8] ; VA=0066329E
c3_at 0x2284, 5, call near 0x78ee24 ; VA=006632A1
c3_at 0x2289, 2, fstp st0 ; VA=006632A6
c3_at 0x228b, 3, mov eax, dword [byte ebp - 8] ; VA=006632A8
c3_at 0x228e, 5, call near 0x78e2bc ; VA=006632AB
c3_at 0x2293, 3, fmul dword [byte ebp + 0x14] ; VA=006632B0
c3_at 0x2296, 3, fld dword [byte ebp + 0x14] ; VA=006632B3
c3_at 0x2299, 6, fdiv dword [dword 0x663364] ; VA=006632B6
c3_at 0x229f, 2, fsubp st1 ; VA=006632BC
c3_at 0x22a1, 3, fadd dword [byte ebp - 0x10] ; VA=006632BE
c3_at 0x22a4, 3, fstp dword [byte ebp - 0x14] ; VA=006632C1
c3_at 0x22a7, 1, wait ; VA=006632C4
c3_at 0x22a8, 3, lea ecx, [byte ebp - 0x2c] ; VA=006632C5
c3_at 0x22ab, 6, mov eax, dword [dword ebx + 0xc8] ; VA=006632C8
c3_at 0x22b1, 3, mov eax, dword [byte eax + 0x28] ; VA=006632CE
c3_at 0x22b4, 3, mov eax, dword [byte eax + 0x10] ; VA=006632D1
c3_at 0x22b7, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006632D4
c3_at 0x22b9, 5, call near 0x863e74 ; VA=006632D6
c3_at 0x22be, 3, mov eax, dword [byte ebp - 0x2c] ; VA=006632DB
c3_at 0x22c1, 3, mov edx, dword [byte ebp + 0xc] ; VA=006632DE
c3_at 0x22c4, 5, call near 0x40be30 ; VA=006632E1
c3_at 0x22c9, 2, c3rr 0x84, al, al ; test al, al ; VA=006632E6
c3_at 0x22cb, 2, jne short 0x663300 ; VA=006632E8
c3_at 0x22cd, 6, mov eax, dword [dword ebx + 0xc8] ; VA=006632EA
c3_at 0x22d3, 3, mov eax, dword [byte eax + 0x28] ; VA=006632F0
c3_at 0x22d6, 3, mov eax, dword [byte eax + 0x10] ; VA=006632F3
c3_at 0x22d9, 3, mov edx, dword [byte ebp + 0xc] ; VA=006632F6
c3_at 0x22dc, 5, call near 0x863c3c ; VA=006632F9
c3_at 0x22e1, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006632FE
c3_at 0x22e3, 6, mov eax, dword [dword ebx + 0x17c] ; VA=00663300
c3_at 0x22e9, 1, dec eax ; VA=00663306
c3_at 0x22ea, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00663307
c3_at 0x22ec, 2, je short 0x663317 ; VA=00663309
c3_at 0x22ee, 3, push dword [byte ebp - 0x14] ; VA=0066330B
c3_at 0x22f1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0066330E
c3_at 0x22f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663310
c3_at 0x22f5, 5, call near 0x7ca388 ; VA=00663312
c3_at 0x22fa, 1, dec edi ; VA=00663317
c3_at 0x22fb, 3, cmp edi, strict byte -1 ; VA=00663318
c3_at 0x22fe, 6, jne near 0x663288 ; VA=0066331B
c3_at 0x2304, 3, fld dword [byte ebp - 0x10] ; VA=00663321
c3_at 0x2307, 3, fsub dword [byte ebp + 0x18] ; VA=00663324
c3_at 0x230a, 3, fstp dword [byte ebp - 0x10] ; VA=00663327
c3_at 0x230d, 1, wait ; VA=0066332A
c3_at 0x230e, 3, dec dword [byte ebp - 0xc] ; VA=0066332B
c3_at 0x2311, 4, cmp dword [byte ebp - 0xc], strict byte -1 ; VA=0066332E
c3_at 0x2315, 6, jne near 0x663275 ; VA=00663332
c3_at 0x231b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663338
c3_at 0x231d, 1, pop edx ; VA=0066333A
c3_at 0x231e, 1, pop ecx ; VA=0066333B
c3_at 0x231f, 1, pop ecx ; VA=0066333C
c3_at 0x2320, 3, mov dword fs:[eax], edx ; VA=0066333D
c3_at 0x2323, 5, push strict dword 0x66335a ; VA=00663340
c3_at 0x2328, 3, lea eax, [byte ebp - 0x2c] ; VA=00663345
c3_at 0x232b, 5, mov edx, strict dword 3 ; VA=00663348
c3_at 0x2330, 5, call near 0x405424 ; VA=0066334D
c3_at 0x2335, 1, ret ; VA=00663352
opaque 0x2336, 0x262753, 0x10
    db 0x0 ; trailer@00663363.sub_0066305C
    db 0x0, 0x0, 0x0, 0x40 ; literal@00663364.sub_0066305C
c3_at 0x234b, 1, push ebp ; VA=00663368
c3_at 0x234c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663369
c3_at 0x234e, 1, push ebx ; VA=0066336B
c3_at 0x234f, 1, push esi ; VA=0066336C
c3_at 0x2350, 5, call near 0x705944 ; VA=0066336D
c3_at 0x2355, 3, mov edx, dword [byte ebp + 8] ; VA=00663372
c3_at 0x2358, 5, call near 0x7060d8 ; VA=00663375
c3_at 0x235d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0066337A
c3_at 0x235f, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0066337C
c3_at 0x2361, 2, je short 0x6633a9 ; VA=0066337E
c3_at 0x2363, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00663380
c3_at 0x2365, 5, call near 0x7b1f4c ; VA=00663382
c3_at 0x236a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663387
c3_at 0x236c, 1, dec ebx ; VA=00663389
c3_at 0x236d, 3, cmp ebx, strict byte 0 ; VA=0066338A
c3_at 0x2370, 2, jl short 0x6633a9 ; VA=0066338D
c3_at 0x2372, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0066338F
c3_at 0x2374, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00663391
c3_at 0x2376, 5, call near 0x7b1d58 ; VA=00663393
c3_at 0x237b, 6, mov eax, dword [dword eax + 0xcc] ; VA=00663398
c3_at 0x2381, 5, call near 0x7d5ac0 ; VA=0066339E
c3_at 0x2386, 1, dec ebx ; VA=006633A3
c3_at 0x2387, 3, cmp ebx, strict byte -1 ; VA=006633A4
c3_at 0x238a, 2, jne short 0x66338f ; VA=006633A7
c3_at 0x238c, 1, pop esi ; VA=006633A9
c3_at 0x238d, 1, pop ebx ; VA=006633AA
c3_at 0x238e, 1, pop ebp ; VA=006633AB
c3_at 0x238f, 3, ret 4 ; VA=006633AC
    D7_linker_align 1
c3_at 0x2393, 1, push ebp ; VA=006633B0
c3_at 0x2394, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006633B1
c3_at 0x2396, 2, push strict byte 0 ; VA=006633B3
c3_at 0x2398, 1, push ebx ; VA=006633B5
c3_at 0x2399, 1, push esi ; VA=006633B6
c3_at 0x239a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006633B7
c3_at 0x239c, 1, push ebp ; VA=006633B9
c3_at 0x239d, 5, push strict dword 0x66341f ; VA=006633BA
c3_at 0x23a2, 3, push dword fs:[eax] ; VA=006633BF
c3_at 0x23a5, 3, mov dword fs:[eax], esp ; VA=006633C2
c3_at 0x23a8, 3, lea eax, [byte ebp - 4] ; VA=006633C5
c3_at 0x23ab, 3, mov edx, dword [byte ebp + 0xc] ; VA=006633C8
c3_at 0x23ae, 5, call near 0x405498 ; VA=006633CB
c3_at 0x23b3, 5, call near 0x705944 ; VA=006633D0
c3_at 0x23b8, 3, mov edx, dword [byte ebp + 8] ; VA=006633D5
c3_at 0x23bb, 5, call near 0x7060d8 ; VA=006633D8
c3_at 0x23c0, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006633DD
c3_at 0x23c2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006633DF
c3_at 0x23c4, 2, je short 0x663409 ; VA=006633E1
c3_at 0x23c6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006633E3
c3_at 0x23c8, 5, call near 0x7b1f4c ; VA=006633E5
c3_at 0x23cd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006633EA
c3_at 0x23cf, 1, dec ebx ; VA=006633EC
c3_at 0x23d0, 3, cmp ebx, strict byte 0 ; VA=006633ED
c3_at 0x23d3, 2, jl short 0x663409 ; VA=006633F0
c3_at 0x23d5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006633F2
c3_at 0x23d7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006633F4
c3_at 0x23d9, 5, call near 0x7b1d58 ; VA=006633F6
c3_at 0x23de, 3, mov edx, dword [byte ebp - 4] ; VA=006633FB
c3_at 0x23e1, 5, call near 0x7ca2fc ; VA=006633FE
c3_at 0x23e6, 1, dec ebx ; VA=00663403
c3_at 0x23e7, 3, cmp ebx, strict byte -1 ; VA=00663404
c3_at 0x23ea, 2, jne short 0x6633f2 ; VA=00663407
c3_at 0x23ec, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663409
c3_at 0x23ee, 1, pop edx ; VA=0066340B
c3_at 0x23ef, 1, pop ecx ; VA=0066340C
c3_at 0x23f0, 1, pop ecx ; VA=0066340D
c3_at 0x23f1, 3, mov dword fs:[eax], edx ; VA=0066340E
c3_at 0x23f4, 5, push strict dword 0x663426 ; VA=00663411
c3_at 0x23f9, 3, lea eax, [byte ebp - 4] ; VA=00663416
c3_at 0x23fc, 5, call near 0x405400 ; VA=00663419
c3_at 0x2401, 1, ret ; VA=0066341E
c3_at 0x2402, 5, jmp near 0x404d1c ; VA=0066341F
c3_at 0x2407, 2, jmp short 0x663416 ; VA=00663424
c3_at 0x2409, 1, pop esi ; VA=00663426
c3_at 0x240a, 1, pop ebx ; VA=00663427
c3_at 0x240b, 1, pop ecx ; VA=00663428
c3_at 0x240c, 1, pop ebp ; VA=00663429
c3_at 0x240d, 3, ret 8 ; VA=0066342A
    D7_linker_align 3
c3_at 0x2413, 1, push ebp ; VA=00663430
c3_at 0x2414, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663431
c3_at 0x2416, 1, push ebx ; VA=00663433
c3_at 0x2417, 1, push esi ; VA=00663434
c3_at 0x2418, 1, push edi ; VA=00663435
c3_at 0x2419, 3, mov edi, dword [byte ebp + 0xc] ; VA=00663436
c3_at 0x241c, 5, call near 0x705944 ; VA=00663439
c3_at 0x2421, 3, mov edx, dword [byte ebp + 8] ; VA=0066343E
c3_at 0x2424, 5, call near 0x7060d8 ; VA=00663441
c3_at 0x2429, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00663446
c3_at 0x242b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00663448
c3_at 0x242d, 2, je short 0x663479 ; VA=0066344A
c3_at 0x242f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066344C
c3_at 0x2431, 5, call near 0x7b1f4c ; VA=0066344E
c3_at 0x2436, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663453
c3_at 0x2438, 1, dec ebx ; VA=00663455
c3_at 0x2439, 3, cmp ebx, strict byte 0 ; VA=00663456
c3_at 0x243c, 2, jl short 0x663479 ; VA=00663459
c3_at 0x243e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0066345B
c3_at 0x2440, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066345D
c3_at 0x2442, 5, call near 0x7b1d58 ; VA=0066345F
c3_at 0x2447, 5, call near 0x7c32ec ; VA=00663464
c3_at 0x244c, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00663469
c3_at 0x244f, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0066346C
c3_at 0x2451, 5, call near 0x8640f4 ; VA=0066346E
c3_at 0x2456, 1, dec ebx ; VA=00663473
c3_at 0x2457, 3, cmp ebx, strict byte -1 ; VA=00663474
c3_at 0x245a, 2, jne short 0x66345b ; VA=00663477
c3_at 0x245c, 1, pop edi ; VA=00663479
c3_at 0x245d, 1, pop esi ; VA=0066347A
c3_at 0x245e, 1, pop ebx ; VA=0066347B
c3_at 0x245f, 1, pop ebp ; VA=0066347C
c3_at 0x2460, 3, ret 0xc ; VA=0066347D
c3_at 0x2463, 1, push ebp ; VA=00663480
c3_at 0x2464, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663481
c3_at 0x2466, 1, push ebx ; VA=00663483
c3_at 0x2467, 1, push esi ; VA=00663484
c3_at 0x2468, 1, push edi ; VA=00663485
c3_at 0x2469, 3, mov edi, dword [byte ebp + 0xc] ; VA=00663486
c3_at 0x246c, 5, call near 0x705944 ; VA=00663489
c3_at 0x2471, 3, mov edx, dword [byte ebp + 8] ; VA=0066348E
c3_at 0x2474, 5, call near 0x7060d8 ; VA=00663491
c3_at 0x2479, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00663496
c3_at 0x247b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00663498
c3_at 0x247d, 2, je short 0x6634c9 ; VA=0066349A
c3_at 0x247f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066349C
c3_at 0x2481, 5, call near 0x7b1f4c ; VA=0066349E
c3_at 0x2486, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006634A3
c3_at 0x2488, 1, dec ebx ; VA=006634A5
c3_at 0x2489, 3, cmp ebx, strict byte 0 ; VA=006634A6
c3_at 0x248c, 2, jl short 0x6634c9 ; VA=006634A9
c3_at 0x248e, 3, push dword [byte ebp + 0x10] ; VA=006634AB
c3_at 0x2491, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006634AE
c3_at 0x2493, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006634B0
c3_at 0x2495, 5, call near 0x7b1d58 ; VA=006634B2
c3_at 0x249a, 5, call near 0x7c32ec ; VA=006634B7
c3_at 0x249f, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006634BC
c3_at 0x24a1, 5, call near 0x864040 ; VA=006634BE
c3_at 0x24a6, 1, dec ebx ; VA=006634C3
c3_at 0x24a7, 3, cmp ebx, strict byte -1 ; VA=006634C4
c3_at 0x24aa, 2, jne short 0x6634ab ; VA=006634C7
c3_at 0x24ac, 1, pop edi ; VA=006634C9
c3_at 0x24ad, 1, pop esi ; VA=006634CA
c3_at 0x24ae, 1, pop ebx ; VA=006634CB
c3_at 0x24af, 1, pop ebp ; VA=006634CC
c3_at 0x24b0, 3, ret 0xc ; VA=006634CD
c3_at 0x24b3, 1, push ebp ; VA=006634D0
c3_at 0x24b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006634D1
c3_at 0x24b6, 1, push ebx ; VA=006634D3
c3_at 0x24b7, 1, push esi ; VA=006634D4
c3_at 0x24b8, 1, push edi ; VA=006634D5
c3_at 0x24b9, 3, mov edi, dword [byte ebp + 0xc] ; VA=006634D6
c3_at 0x24bc, 5, call near 0x705944 ; VA=006634D9
c3_at 0x24c1, 3, mov edx, dword [byte ebp + 8] ; VA=006634DE
c3_at 0x24c4, 5, call near 0x7060d8 ; VA=006634E1
c3_at 0x24c9, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006634E6
c3_at 0x24cb, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006634E8
c3_at 0x24cd, 2, je short 0x663519 ; VA=006634EA
c3_at 0x24cf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006634EC
c3_at 0x24d1, 5, call near 0x7b1f4c ; VA=006634EE
c3_at 0x24d6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006634F3
c3_at 0x24d8, 1, dec ebx ; VA=006634F5
c3_at 0x24d9, 3, cmp ebx, strict byte 0 ; VA=006634F6
c3_at 0x24dc, 2, jl short 0x663519 ; VA=006634F9
c3_at 0x24de, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006634FB
c3_at 0x24e0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006634FD
c3_at 0x24e2, 5, call near 0x7b1d58 ; VA=006634FF
c3_at 0x24e7, 5, call near 0x7c32ec ; VA=00663504
c3_at 0x24ec, 3, mov cl, byte [byte ebp + 0x10] ; VA=00663509
c3_at 0x24ef, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0066350C
c3_at 0x24f1, 5, call near 0x8641d8 ; VA=0066350E
c3_at 0x24f6, 1, dec ebx ; VA=00663513
c3_at 0x24f7, 3, cmp ebx, strict byte -1 ; VA=00663514
c3_at 0x24fa, 2, jne short 0x6634fb ; VA=00663517
c3_at 0x24fc, 1, pop edi ; VA=00663519
c3_at 0x24fd, 1, pop esi ; VA=0066351A
c3_at 0x24fe, 1, pop ebx ; VA=0066351B
c3_at 0x24ff, 1, pop ebp ; VA=0066351C
c3_at 0x2500, 3, ret 0xc ; VA=0066351D
c3_at 0x2503, 1, push ebp ; VA=00663520
c3_at 0x2504, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663521
c3_at 0x2506, 1, push ebx ; VA=00663523
c3_at 0x2507, 1, push esi ; VA=00663524
c3_at 0x2508, 1, push edi ; VA=00663525
c3_at 0x2509, 3, mov edi, dword [byte ebp + 0xc] ; VA=00663526
c3_at 0x250c, 5, call near 0x705944 ; VA=00663529
c3_at 0x2511, 3, mov edx, dword [byte ebp + 8] ; VA=0066352E
c3_at 0x2514, 5, call near 0x7060d8 ; VA=00663531
c3_at 0x2519, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00663536
c3_at 0x251b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00663538
c3_at 0x251d, 2, je short 0x663569 ; VA=0066353A
c3_at 0x251f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066353C
c3_at 0x2521, 5, call near 0x7b1f4c ; VA=0066353E
c3_at 0x2526, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663543
c3_at 0x2528, 1, dec ebx ; VA=00663545
c3_at 0x2529, 3, cmp ebx, strict byte 0 ; VA=00663546
c3_at 0x252c, 2, jl short 0x663569 ; VA=00663549
c3_at 0x252e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0066354B
c3_at 0x2530, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066354D
c3_at 0x2532, 5, call near 0x7b1d58 ; VA=0066354F
c3_at 0x2537, 5, call near 0x7c32ec ; VA=00663554
c3_at 0x253c, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00663559
c3_at 0x253f, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0066355C
c3_at 0x2541, 5, call near 0x863fd0 ; VA=0066355E
c3_at 0x2546, 1, dec ebx ; VA=00663563
c3_at 0x2547, 3, cmp ebx, strict byte -1 ; VA=00663564
c3_at 0x254a, 2, jne short 0x66354b ; VA=00663567
c3_at 0x254c, 1, pop edi ; VA=00663569
c3_at 0x254d, 1, pop esi ; VA=0066356A
c3_at 0x254e, 1, pop ebx ; VA=0066356B
c3_at 0x254f, 1, pop ebp ; VA=0066356C
c3_at 0x2550, 3, ret 0xc ; VA=0066356D
c3_at 0x2553, 1, push ebp ; VA=00663570
c3_at 0x2554, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663571
c3_at 0x2556, 1, push ebx ; VA=00663573
c3_at 0x2557, 1, push esi ; VA=00663574
c3_at 0x2558, 1, push edi ; VA=00663575
c3_at 0x2559, 3, mov edi, dword [byte ebp + 0xc] ; VA=00663576
c3_at 0x255c, 5, call near 0x705944 ; VA=00663579
c3_at 0x2561, 3, mov edx, dword [byte ebp + 8] ; VA=0066357E
c3_at 0x2564, 5, call near 0x7060d8 ; VA=00663581
c3_at 0x2569, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00663586
c3_at 0x256b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00663588
c3_at 0x256d, 2, je short 0x6635b9 ; VA=0066358A
c3_at 0x256f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066358C
c3_at 0x2571, 5, call near 0x7b1f4c ; VA=0066358E
c3_at 0x2576, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663593
c3_at 0x2578, 1, dec ebx ; VA=00663595
c3_at 0x2579, 3, cmp ebx, strict byte 0 ; VA=00663596
c3_at 0x257c, 2, jl short 0x6635b9 ; VA=00663599
c3_at 0x257e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0066359B
c3_at 0x2580, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066359D
c3_at 0x2582, 5, call near 0x7b1d58 ; VA=0066359F
c3_at 0x2587, 5, call near 0x7c32ec ; VA=006635A4
c3_at 0x258c, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006635A9
c3_at 0x258f, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006635AC
c3_at 0x2591, 5, call near 0x864350 ; VA=006635AE
c3_at 0x2596, 1, dec ebx ; VA=006635B3
c3_at 0x2597, 3, cmp ebx, strict byte -1 ; VA=006635B4
c3_at 0x259a, 2, jne short 0x66359b ; VA=006635B7
c3_at 0x259c, 1, pop edi ; VA=006635B9
c3_at 0x259d, 1, pop esi ; VA=006635BA
c3_at 0x259e, 1, pop ebx ; VA=006635BB
c3_at 0x259f, 1, pop ebp ; VA=006635BC
c3_at 0x25a0, 3, ret 0xc ; VA=006635BD
c3_at 0x25a3, 1, push ebp ; VA=006635C0
c3_at 0x25a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006635C1
c3_at 0x25a6, 1, push ebx ; VA=006635C3
c3_at 0x25a7, 1, push esi ; VA=006635C4
c3_at 0x25a8, 1, push edi ; VA=006635C5
c3_at 0x25a9, 3, mov edi, dword [byte ebp + 0xc] ; VA=006635C6
c3_at 0x25ac, 5, call near 0x705944 ; VA=006635C9
c3_at 0x25b1, 3, mov edx, dword [byte ebp + 8] ; VA=006635CE
c3_at 0x25b4, 5, call near 0x7060d8 ; VA=006635D1
c3_at 0x25b9, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006635D6
c3_at 0x25bb, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006635D8
c3_at 0x25bd, 2, je short 0x663609 ; VA=006635DA
c3_at 0x25bf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006635DC
c3_at 0x25c1, 5, call near 0x7b1f4c ; VA=006635DE
c3_at 0x25c6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006635E3
c3_at 0x25c8, 1, dec ebx ; VA=006635E5
c3_at 0x25c9, 3, cmp ebx, strict byte 0 ; VA=006635E6
c3_at 0x25cc, 2, jl short 0x663609 ; VA=006635E9
c3_at 0x25ce, 3, push dword [byte ebp + 0x10] ; VA=006635EB
c3_at 0x25d1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006635EE
c3_at 0x25d3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006635F0
c3_at 0x25d5, 5, call near 0x7b1d58 ; VA=006635F2
c3_at 0x25da, 5, call near 0x7c32ec ; VA=006635F7
c3_at 0x25df, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006635FC
c3_at 0x25e1, 5, call near 0x86429c ; VA=006635FE
c3_at 0x25e6, 1, dec ebx ; VA=00663603
c3_at 0x25e7, 3, cmp ebx, strict byte -1 ; VA=00663604
c3_at 0x25ea, 2, jne short 0x6635eb ; VA=00663607
c3_at 0x25ec, 1, pop edi ; VA=00663609
c3_at 0x25ed, 1, pop esi ; VA=0066360A
c3_at 0x25ee, 1, pop ebx ; VA=0066360B
c3_at 0x25ef, 1, pop ebp ; VA=0066360C
c3_at 0x25f0, 3, ret 0xc ; VA=0066360D
c3_at 0x25f3, 1, push ebp ; VA=00663610
c3_at 0x25f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663611
c3_at 0x25f6, 1, push ebx ; VA=00663613
c3_at 0x25f7, 1, push esi ; VA=00663614
c3_at 0x25f8, 1, push edi ; VA=00663615
c3_at 0x25f9, 3, mov edi, dword [byte ebp + 0xc] ; VA=00663616
c3_at 0x25fc, 5, call near 0x705944 ; VA=00663619
c3_at 0x2601, 3, mov edx, dword [byte ebp + 8] ; VA=0066361E
c3_at 0x2604, 5, call near 0x7060d8 ; VA=00663621
c3_at 0x2609, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00663626
c3_at 0x260b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00663628
c3_at 0x260d, 2, je short 0x663659 ; VA=0066362A
c3_at 0x260f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066362C
c3_at 0x2611, 5, call near 0x7b1f4c ; VA=0066362E
c3_at 0x2616, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663633
c3_at 0x2618, 1, dec ebx ; VA=00663635
c3_at 0x2619, 3, cmp ebx, strict byte 0 ; VA=00663636
c3_at 0x261c, 2, jl short 0x663659 ; VA=00663639
c3_at 0x261e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0066363B
c3_at 0x2620, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066363D
c3_at 0x2622, 5, call near 0x7b1d58 ; VA=0066363F
c3_at 0x2627, 5, call near 0x7c32ec ; VA=00663644
c3_at 0x262c, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00663649
c3_at 0x262f, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0066364C
c3_at 0x2631, 5, call near 0x86422c ; VA=0066364E
c3_at 0x2636, 1, dec ebx ; VA=00663653
c3_at 0x2637, 3, cmp ebx, strict byte -1 ; VA=00663654
c3_at 0x263a, 2, jne short 0x66363b ; VA=00663657
c3_at 0x263c, 1, pop edi ; VA=00663659
c3_at 0x263d, 1, pop esi ; VA=0066365A
c3_at 0x263e, 1, pop ebx ; VA=0066365B
c3_at 0x263f, 1, pop ebp ; VA=0066365C
c3_at 0x2640, 3, ret 0xc ; VA=0066365D
c3_at 0x2643, 1, push ebp ; VA=00663660
c3_at 0x2644, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663661
c3_at 0x2646, 1, push ebx ; VA=00663663
c3_at 0x2647, 1, push esi ; VA=00663664
c3_at 0x2648, 1, push edi ; VA=00663665
c3_at 0x2649, 3, mov edi, dword [byte ebp + 0xc] ; VA=00663666
c3_at 0x264c, 5, call near 0x705944 ; VA=00663669
c3_at 0x2651, 3, mov edx, dword [byte ebp + 8] ; VA=0066366E
c3_at 0x2654, 5, call near 0x7060d8 ; VA=00663671
c3_at 0x2659, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00663676
c3_at 0x265b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00663678
c3_at 0x265d, 2, je short 0x6636a9 ; VA=0066367A
c3_at 0x265f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066367C
c3_at 0x2661, 5, call near 0x7b1f4c ; VA=0066367E
c3_at 0x2666, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663683
c3_at 0x2668, 1, dec ebx ; VA=00663685
c3_at 0x2669, 3, cmp ebx, strict byte 0 ; VA=00663686
c3_at 0x266c, 2, jl short 0x6636a9 ; VA=00663689
c3_at 0x266e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0066368B
c3_at 0x2670, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066368D
c3_at 0x2672, 5, call near 0x7b1d58 ; VA=0066368F
c3_at 0x2677, 5, call near 0x7c32ec ; VA=00663694
c3_at 0x267c, 3, mov cl, byte [byte ebp + 0x10] ; VA=00663699
c3_at 0x267f, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0066369C
c3_at 0x2681, 5, call near 0x86444c ; VA=0066369E
c3_at 0x2686, 1, dec ebx ; VA=006636A3
c3_at 0x2687, 3, cmp ebx, strict byte -1 ; VA=006636A4
c3_at 0x268a, 2, jne short 0x66368b ; VA=006636A7
c3_at 0x268c, 1, pop edi ; VA=006636A9
c3_at 0x268d, 1, pop esi ; VA=006636AA
c3_at 0x268e, 1, pop ebx ; VA=006636AB
c3_at 0x268f, 1, pop ebp ; VA=006636AC
c3_at 0x2690, 3, ret 0xc ; VA=006636AD
c3_at 0x2693, 1, push ebp ; VA=006636B0
c3_at 0x2694, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006636B1
c3_at 0x2696, 1, push ebx ; VA=006636B3
c3_at 0x2697, 1, push esi ; VA=006636B4
c3_at 0x2698, 1, push edi ; VA=006636B5
c3_at 0x2699, 3, mov edi, dword [byte ebp + 0xc] ; VA=006636B6
c3_at 0x269c, 5, call near 0x705944 ; VA=006636B9
c3_at 0x26a1, 3, mov edx, dword [byte ebp + 8] ; VA=006636BE
c3_at 0x26a4, 5, call near 0x7060d8 ; VA=006636C1
c3_at 0x26a9, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006636C6
c3_at 0x26ab, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006636C8
c3_at 0x26ad, 2, je short 0x66371b ; VA=006636CA
c3_at 0x26af, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006636CC
c3_at 0x26b1, 5, call near 0x7b1f4c ; VA=006636CE
c3_at 0x26b6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006636D3
c3_at 0x26b8, 1, dec ebx ; VA=006636D5
c3_at 0x26b9, 3, cmp ebx, strict byte 0 ; VA=006636D6
c3_at 0x26bc, 2, jl short 0x66371b ; VA=006636D9
c3_at 0x26be, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006636DB
c3_at 0x26c0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006636DD
c3_at 0x26c2, 5, call near 0x7b1d58 ; VA=006636DF
c3_at 0x26c7, 6, mov eax, dword [dword eax + 0xcc] ; VA=006636E4
c3_at 0x26cd, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006636EA
c3_at 0x26cf, 5, call near 0x7d1d34 ; VA=006636EC
c3_at 0x26d4, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006636F1
c3_at 0x26d6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006636F3
c3_at 0x26d8, 5, call near 0x7b1d58 ; VA=006636F5
c3_at 0x26dd, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006636FA
c3_at 0x26df, 5, call near 0x7ca310 ; VA=006636FC
c3_at 0x26e4, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00663701
c3_at 0x26e6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00663703
c3_at 0x26e8, 5, call near 0x7b1d58 ; VA=00663705
c3_at 0x26ed, 6, mov eax, dword [dword eax + 0xcc] ; VA=0066370A
c3_at 0x26f3, 5, call near 0x7d5ac0 ; VA=00663710
c3_at 0x26f8, 1, dec ebx ; VA=00663715
c3_at 0x26f9, 3, cmp ebx, strict byte -1 ; VA=00663716
c3_at 0x26fc, 2, jne short 0x6636db ; VA=00663719
c3_at 0x26fe, 1, pop edi ; VA=0066371B
c3_at 0x26ff, 1, pop esi ; VA=0066371C
c3_at 0x2700, 1, pop ebx ; VA=0066371D
c3_at 0x2701, 1, pop ebp ; VA=0066371E
c3_at 0x2702, 3, ret 8 ; VA=0066371F
    D7_linker_align 2
c3_at 0x2707, 1, push ebp ; VA=00663724
c3_at 0x2708, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663725
c3_at 0x270a, 1, push ebx ; VA=00663727
c3_at 0x270b, 1, push esi ; VA=00663728
c3_at 0x270c, 3, mov esi, dword [byte ebp + 8] ; VA=00663729
c3_at 0x270f, 5, call near 0x705944 ; VA=0066372C
c3_at 0x2714, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663731
c3_at 0x2717, 5, call near 0x7060d8 ; VA=00663734
c3_at 0x271c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663739
c3_at 0x271e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066373B
c3_at 0x2720, 2, je short 0x66374b ; VA=0066373D
c3_at 0x2722, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066373F
c3_at 0x2724, 3, mov edx, dword [byte ebx + 0xc] ; VA=00663741
c3_at 0x2727, 5, call near 0x405454 ; VA=00663744
c3_at 0x272c, 2, jmp short 0x663752 ; VA=00663749
c3_at 0x272e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0066374B
c3_at 0x2730, 5, call near 0x405400 ; VA=0066374D
c3_at 0x2735, 1, pop esi ; VA=00663752
c3_at 0x2736, 1, pop ebx ; VA=00663753
c3_at 0x2737, 1, pop ebp ; VA=00663754
c3_at 0x2738, 3, ret 8 ; VA=00663755
c3_at 0x273b, 1, push ebp ; VA=00663758
c3_at 0x273c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663759
c3_at 0x273e, 1, push ebx ; VA=0066375B
c3_at 0x273f, 1, push esi ; VA=0066375C
c3_at 0x2740, 3, mov esi, dword [byte ebp + 8] ; VA=0066375D
c3_at 0x2743, 5, call near 0x705944 ; VA=00663760
c3_at 0x2748, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663765
c3_at 0x274b, 5, call near 0x7060d8 ; VA=00663768
c3_at 0x2750, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066376D
c3_at 0x2752, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066376F
c3_at 0x2754, 2, je short 0x663782 ; VA=00663771
c3_at 0x2756, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00663773
c3_at 0x2758, 6, mov edx, dword [dword ebx + 0xe0] ; VA=00663775
c3_at 0x275e, 5, call near 0x405454 ; VA=0066377B
c3_at 0x2763, 2, jmp short 0x663789 ; VA=00663780
c3_at 0x2765, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00663782
c3_at 0x2767, 5, call near 0x405400 ; VA=00663784
c3_at 0x276c, 1, pop esi ; VA=00663789
c3_at 0x276d, 1, pop ebx ; VA=0066378A
c3_at 0x276e, 1, pop ebp ; VA=0066378B
c3_at 0x276f, 3, ret 8 ; VA=0066378C
    D7_linker_align 1
c3_at 0x2773, 1, push ebp ; VA=00663790
c3_at 0x2774, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663791
c3_at 0x2776, 1, push ebx ; VA=00663793
c3_at 0x2777, 5, call near 0x705944 ; VA=00663794
c3_at 0x277c, 3, mov edx, dword [byte ebp + 8] ; VA=00663799
c3_at 0x277f, 5, call near 0x7060d8 ; VA=0066379C
c3_at 0x2784, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006637A1
c3_at 0x2786, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006637A3
c3_at 0x2788, 2, je short 0x6637b5 ; VA=006637A5
c3_at 0x278a, 6, lea eax, [dword ebx + 0xe0] ; VA=006637A7
c3_at 0x2790, 3, mov edx, dword [byte ebp + 0xc] ; VA=006637AD
c3_at 0x2793, 5, call near 0x405454 ; VA=006637B0
c3_at 0x2798, 1, pop ebx ; VA=006637B5
c3_at 0x2799, 1, pop ebp ; VA=006637B6
c3_at 0x279a, 3, ret 8 ; VA=006637B7
    D7_linker_align 2
c3_at 0x279f, 1, push ebp ; VA=006637BC
c3_at 0x27a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006637BD
c3_at 0x27a2, 5, call near 0x705944 ; VA=006637BF
c3_at 0x27a7, 3, mov edx, dword [byte ebp + 8] ; VA=006637C4
c3_at 0x27aa, 5, call near 0x7060d8 ; VA=006637C7
c3_at 0x27af, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006637CC
c3_at 0x27b1, 2, je short 0x6637df ; VA=006637CE
c3_at 0x27b3, 3, mov edx, dword [byte eax + 0x14] ; VA=006637D0
c3_at 0x27b6, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006637D3
c3_at 0x27b9, 3, mov dword [byte edx + 0x30], ecx ; VA=006637D6
c3_at 0x27bc, 3, mov eax, dword [byte ebp + 0x10] ; VA=006637D9
c3_at 0x27bf, 3, mov dword [byte edx + 0x34], eax ; VA=006637DC
c3_at 0x27c2, 1, pop ebp ; VA=006637DF
c3_at 0x27c3, 3, ret 0xc ; VA=006637E0
    D7_linker_align 1
c3_at 0x27c7, 1, push ebp ; VA=006637E4
c3_at 0x27c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006637E5
c3_at 0x27ca, 1, push ebx ; VA=006637E7
c3_at 0x27cb, 5, call near 0x705944 ; VA=006637E8
c3_at 0x27d0, 3, mov edx, dword [byte ebp + 8] ; VA=006637ED
c3_at 0x27d3, 5, call near 0x7060d8 ; VA=006637F0
c3_at 0x27d8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006637F5
c3_at 0x27da, 2, je short 0x66380c ; VA=006637F7
c3_at 0x27dc, 3, mov edx, dword [byte eax + 0x14] ; VA=006637F9
c3_at 0x27df, 3, mov ecx, dword [byte edx + 0x30] ; VA=006637FC
c3_at 0x27e2, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006637FF
c3_at 0x27e5, 2, mov dword [ebx], ecx ; VA=00663802
c3_at 0x27e7, 3, mov eax, dword [byte edx + 0x34] ; VA=00663804
c3_at 0x27ea, 3, mov edx, dword [byte ebp + 0x10] ; VA=00663807
c3_at 0x27ed, 2, mov dword [edx], eax ; VA=0066380A
c3_at 0x27ef, 1, pop ebx ; VA=0066380C
c3_at 0x27f0, 1, pop ebp ; VA=0066380D
c3_at 0x27f1, 3, ret 0xc ; VA=0066380E
    D7_linker_align 3
c3_at 0x27f7, 1, push ebp ; VA=00663814
c3_at 0x27f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663815
c3_at 0x27fa, 1, push ebx ; VA=00663817
c3_at 0x27fb, 5, call near 0x705944 ; VA=00663818
c3_at 0x2800, 3, mov edx, dword [byte ebp + 8] ; VA=0066381D
c3_at 0x2803, 5, call near 0x7060d8 ; VA=00663820
c3_at 0x2808, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663825
c3_at 0x280a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663827
c3_at 0x280c, 2, je short 0x663836 ; VA=00663829
c3_at 0x280e, 3, lea eax, [byte ebx + 0xc] ; VA=0066382B
c3_at 0x2811, 3, mov edx, dword [byte ebp + 0xc] ; VA=0066382E
c3_at 0x2814, 5, call near 0x405454 ; VA=00663831
c3_at 0x2819, 1, pop ebx ; VA=00663836
c3_at 0x281a, 1, pop ebp ; VA=00663837
c3_at 0x281b, 3, ret 8 ; VA=00663838
    D7_linker_align 1
c3_at 0x281f, 1, push ebp ; VA=0066383C
c3_at 0x2820, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066383D
c3_at 0x2822, 5, call near 0x705944 ; VA=0066383F
c3_at 0x2827, 3, mov edx, dword [byte ebp + 8] ; VA=00663844
c3_at 0x282a, 5, call near 0x7060d8 ; VA=00663847
c3_at 0x282f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066384C
c3_at 0x2831, 2, je short 0x663857 ; VA=0066384E
c3_at 0x2833, 5, call near 0x425a7c ; VA=00663850
c3_at 0x2838, 2, jmp short 0x663859 ; VA=00663855
c3_at 0x283a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663857
c3_at 0x283c, 1, pop ebp ; VA=00663859
c3_at 0x283d, 3, ret 4 ; VA=0066385A
    D7_linker_align 3
c3_at 0x2843, 1, push ebp ; VA=00663860
c3_at 0x2844, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663861
c3_at 0x2846, 1, push ecx ; VA=00663863
c3_at 0x2847, 1, push ebx ; VA=00663864
c3_at 0x2848, 1, push esi ; VA=00663865
c3_at 0x2849, 1, push edi ; VA=00663866
c3_at 0x284a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663867
c3_at 0x284c, 3, mov dword [byte ebp - 4], eax ; VA=00663869
c3_at 0x284f, 5, call near 0x705944 ; VA=0066386C
c3_at 0x2854, 3, mov edx, dword [byte ebp + 8] ; VA=00663871
c3_at 0x2857, 5, call near 0x7060d8 ; VA=00663874
c3_at 0x285c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663879
c3_at 0x285e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066387B
c3_at 0x2860, 6, je near 0x663928 ; VA=0066387D
c3_at 0x2866, 3, push dword [byte ebp + 0xc] ; VA=00663883
c3_at 0x2869, 3, push dword [byte ebp + 0x10] ; VA=00663886
c3_at 0x286c, 3, push dword [byte ebp + 0x14] ; VA=00663889
c3_at 0x286f, 3, push dword [byte ebp + 0x18] ; VA=0066388C
c3_at 0x2872, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066388F
c3_at 0x2874, 5, call near 0x7bdf6c ; VA=00663891
c3_at 0x2879, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663896
c3_at 0x287b, 5, call near 0x7bdf54 ; VA=00663898
c3_at 0x2880, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0066389D
c3_at 0x2882, 1, dec edi ; VA=0066389F
c3_at 0x2883, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006638A0
c3_at 0x2885, 6, jl near 0x663928 ; VA=006638A2
c3_at 0x288b, 1, inc edi ; VA=006638A8
c3_at 0x288c, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006638A9
c3_at 0x288e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006638AB
c3_at 0x2890, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006638AD
c3_at 0x2892, 5, call near 0x7bdf28 ; VA=006638AF
c3_at 0x2897, 6, mov edx, dword [dword 0x7c3160] ; VA=006638B4
c3_at 0x289d, 5, call near 0x40470c ; VA=006638BA
c3_at 0x28a2, 2, c3rr 0x84, al, al ; test al, al ; VA=006638BF
c3_at 0x28a4, 2, je short 0x663924 ; VA=006638C1
c3_at 0x28a6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006638C3
c3_at 0x28a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006638C5
c3_at 0x28aa, 5, call near 0x7bdf28 ; VA=006638C7
c3_at 0x28af, 7, cmp dword [dword eax + 0xac], strict byte 0 ; VA=006638CC
c3_at 0x28b6, 2, je short 0x663924 ; VA=006638D3
c3_at 0x28b8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006638D5
c3_at 0x28ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006638D7
c3_at 0x28bc, 5, call near 0x7bdf28 ; VA=006638D9
c3_at 0x28c1, 6, mov eax, dword [dword eax + 0xac] ; VA=006638DE
c3_at 0x28c7, 4, cmp byte [byte eax + 0x30], strict byte 0 ; VA=006638E4
c3_at 0x28cb, 2, je short 0x663924 ; VA=006638E8
c3_at 0x28cd, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006638EA
c3_at 0x28cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006638EC
c3_at 0x28d1, 5, call near 0x7bdf28 ; VA=006638EE
c3_at 0x28d6, 6, mov eax, dword [dword eax + 0xa8] ; VA=006638F3
c3_at 0x28dc, 1, push eax ; VA=006638F9
c3_at 0x28dd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006638FA
c3_at 0x28df, 5, call near 0x7b049c ; VA=006638FC
c3_at 0x28e4, 1, pop edx ; VA=00663901
c3_at 0x28e5, 5, call near 0x78ebd8 ; VA=00663902
c3_at 0x28ea, 2, c3rr 0x84, al, al ; test al, al ; VA=00663907
c3_at 0x28ec, 2, je short 0x663924 ; VA=00663909
c3_at 0x28ee, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0066390B
c3_at 0x28f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066390D
c3_at 0x28f2, 5, call near 0x7bdf28 ; VA=0066390F
c3_at 0x28f7, 6, mov eax, dword [dword eax + 0xac] ; VA=00663914
c3_at 0x28fd, 5, call near 0x7b03c0 ; VA=0066391A
c3_at 0x2902, 3, mov dword [byte ebp - 4], eax ; VA=0066391F
c3_at 0x2905, 2, jmp short 0x663928 ; VA=00663922
c3_at 0x2907, 1, inc esi ; VA=00663924
c3_at 0x2908, 1, dec edi ; VA=00663925
c3_at 0x2909, 2, jne short 0x6638ab ; VA=00663926
c3_at 0x290b, 3, mov eax, dword [byte ebp - 4] ; VA=00663928
c3_at 0x290e, 1, pop edi ; VA=0066392B
c3_at 0x290f, 1, pop esi ; VA=0066392C
c3_at 0x2910, 1, pop ebx ; VA=0066392D
c3_at 0x2911, 1, pop ecx ; VA=0066392E
c3_at 0x2912, 1, pop ebp ; VA=0066392F
c3_at 0x2913, 3, ret 0x14 ; VA=00663930
    db 0x90 ; Delphi code fill between installed routines before sub_00663934
c3_at 0x2917, 1, push ebp ; VA=00663934
c3_at 0x2918, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663935
c3_at 0x291a, 1, push ecx ; VA=00663937
c3_at 0x291b, 1, push ebx ; VA=00663938
c3_at 0x291c, 1, push esi ; VA=00663939
c3_at 0x291d, 1, push edi ; VA=0066393A
c3_at 0x291e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066393B
c3_at 0x2920, 3, mov dword [byte ebp - 4], eax ; VA=0066393D
c3_at 0x2923, 5, call near 0x705944 ; VA=00663940
c3_at 0x2928, 3, mov edx, dword [byte ebp + 8] ; VA=00663945
c3_at 0x292b, 5, call near 0x7060d8 ; VA=00663948
c3_at 0x2930, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066394D
c3_at 0x2932, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066394F
c3_at 0x2934, 6, je near 0x663a07 ; VA=00663951
c3_at 0x293a, 3, push dword [byte ebp + 0xc] ; VA=00663957
c3_at 0x293d, 3, push dword [byte ebp + 0x10] ; VA=0066395A
c3_at 0x2940, 3, push dword [byte ebp + 0x14] ; VA=0066395D
c3_at 0x2943, 3, push dword [byte ebp + 0x18] ; VA=00663960
c3_at 0x2946, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663963
c3_at 0x2948, 5, call near 0x7bdf6c ; VA=00663965
c3_at 0x294d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066396A
c3_at 0x294f, 5, call near 0x7bdf54 ; VA=0066396C
c3_at 0x2954, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00663971
c3_at 0x2956, 1, dec edi ; VA=00663973
c3_at 0x2957, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00663974
c3_at 0x2959, 6, jl near 0x663a07 ; VA=00663976
c3_at 0x295f, 1, inc edi ; VA=0066397C
c3_at 0x2960, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=0066397D
c3_at 0x2962, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0066397F
c3_at 0x2964, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663981
c3_at 0x2966, 5, call near 0x7bdf28 ; VA=00663983
c3_at 0x296b, 6, mov edx, dword [dword 0x7c3160] ; VA=00663988
c3_at 0x2971, 5, call near 0x40470c ; VA=0066398E
c3_at 0x2976, 2, c3rr 0x84, al, al ; test al, al ; VA=00663993
c3_at 0x2978, 2, je short 0x6639ff ; VA=00663995
c3_at 0x297a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00663997
c3_at 0x297c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663999
c3_at 0x297e, 5, call near 0x7bdf28 ; VA=0066399B
c3_at 0x2983, 7, cmp dword [dword eax + 0xac], strict byte 0 ; VA=006639A0
c3_at 0x298a, 2, je short 0x6639ff ; VA=006639A7
c3_at 0x298c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006639A9
c3_at 0x298e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006639AB
c3_at 0x2990, 5, call near 0x7bdf28 ; VA=006639AD
c3_at 0x2995, 6, mov eax, dword [dword eax + 0xa8] ; VA=006639B2
c3_at 0x299b, 1, push eax ; VA=006639B8
c3_at 0x299c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006639B9
c3_at 0x299e, 5, call near 0x7b049c ; VA=006639BB
c3_at 0x29a3, 1, pop edx ; VA=006639C0
c3_at 0x29a4, 2, c3rr 0x3b, edx, eax ; cmp edx, eax ; VA=006639C1
c3_at 0x29a6, 2, je short 0x6639e6 ; VA=006639C3
c3_at 0x29a8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006639C5
c3_at 0x29aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006639C7
c3_at 0x29ac, 5, call near 0x7bdf28 ; VA=006639C9
c3_at 0x29b1, 6, mov eax, dword [dword eax + 0xa8] ; VA=006639CE
c3_at 0x29b7, 1, push eax ; VA=006639D4
c3_at 0x29b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006639D5
c3_at 0x29ba, 5, call near 0x7b049c ; VA=006639D7
c3_at 0x29bf, 1, pop edx ; VA=006639DC
c3_at 0x29c0, 5, call near 0x78eb78 ; VA=006639DD
c3_at 0x29c5, 2, c3rr 0x84, al, al ; test al, al ; VA=006639E2
c3_at 0x29c7, 2, je short 0x6639ff ; VA=006639E4
c3_at 0x29c9, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006639E6
c3_at 0x29cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006639E8
c3_at 0x29cd, 5, call near 0x7bdf28 ; VA=006639EA
c3_at 0x29d2, 6, mov eax, dword [dword eax + 0xac] ; VA=006639EF
c3_at 0x29d8, 5, call near 0x7b03c0 ; VA=006639F5
c3_at 0x29dd, 3, mov dword [byte ebp - 4], eax ; VA=006639FA
c3_at 0x29e0, 2, jmp short 0x663a07 ; VA=006639FD
c3_at 0x29e2, 1, inc esi ; VA=006639FF
c3_at 0x29e3, 1, dec edi ; VA=00663A00
c3_at 0x29e4, 6, jne near 0x66397f ; VA=00663A01
c3_at 0x29ea, 3, mov eax, dword [byte ebp - 4] ; VA=00663A07
c3_at 0x29ed, 1, pop edi ; VA=00663A0A
c3_at 0x29ee, 1, pop esi ; VA=00663A0B
c3_at 0x29ef, 1, pop ebx ; VA=00663A0C
c3_at 0x29f0, 1, pop ecx ; VA=00663A0D
c3_at 0x29f1, 1, pop ebp ; VA=00663A0E
c3_at 0x29f2, 3, ret 0x14 ; VA=00663A0F
    db 0x8b, 0xc0 ; Delphi code fill between installed routines before SetGroupCollisionDetectionByHandle
c3_at 0x29f7, 1, push ebp ; VA=00663A14
c3_at 0x29f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663A15
c3_at 0x29fa, 1, push ebx ; VA=00663A17
c3_at 0x29fb, 1, push esi ; VA=00663A18
c3_at 0x29fc, 1, push edi ; VA=00663A19
c3_at 0x29fd, 3, mov ebx, dword [byte ebp + 0xc] ; VA=00663A1A
c3_at 0x2a00, 5, call near 0x705944 ; VA=00663A1D
c3_at 0x2a05, 3, mov edx, dword [byte ebp + 8] ; VA=00663A22
c3_at 0x2a08, 5, call near 0x7060d8 ; VA=00663A25
c3_at 0x2a0d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00663A2A
c3_at 0x2a0f, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00663A2C
c3_at 0x2a11, 2, je short 0x663a5b ; VA=00663A2E
c3_at 0x2a13, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00663A30
c3_at 0x2a15, 5, call near 0x7b1f4c ; VA=00663A32
c3_at 0x2a1a, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00663A37
c3_at 0x2a1c, 1, dec edi ; VA=00663A39
c3_at 0x2a1d, 3, cmp edi, strict byte 0 ; VA=00663A3A
c3_at 0x2a20, 2, jl short 0x663a5b ; VA=00663A3D
c3_at 0x2a22, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00663A3F
c3_at 0x2a24, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00663A41
c3_at 0x2a26, 5, call near 0x7b1d58 ; VA=00663A43
c3_at 0x2a2b, 6, mov eax, dword [dword eax + 0x98] ; VA=00663A48
c3_at 0x2a31, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00663A4E
c3_at 0x2a33, 5, call near 0x81fe20 ; VA=00663A50
c3_at 0x2a38, 1, dec edi ; VA=00663A55
c3_at 0x2a39, 3, cmp edi, strict byte -1 ; VA=00663A56
c3_at 0x2a3c, 2, jne short 0x663a3f ; VA=00663A59
c3_at 0x2a3e, 1, pop edi ; VA=00663A5B
c3_at 0x2a3f, 1, pop esi ; VA=00663A5C
c3_at 0x2a40, 1, pop ebx ; VA=00663A5D
c3_at 0x2a41, 1, pop ebp ; VA=00663A5E
c3_at 0x2a42, 3, ret 8 ; VA=00663A5F
    D7_linker_align 2
c3_at 0x2a47, 1, push ebp ; VA=00663A64
c3_at 0x2a48, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663A65
c3_at 0x2a4a, 1, push ecx ; VA=00663A67
c3_at 0x2a4b, 5, call near 0x705944 ; VA=00663A68
c3_at 0x2a50, 3, mov edx, dword [byte ebp + 8] ; VA=00663A6D
c3_at 0x2a53, 5, call near 0x7060d8 ; VA=00663A70
c3_at 0x2a58, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663A75
c3_at 0x2a5a, 2, je short 0x663a84 ; VA=00663A77
c3_at 0x2a5c, 5, call near 0x7b48c8 ; VA=00663A79
c3_at 0x2a61, 3, fstp dword [byte ebp - 4] ; VA=00663A7E
c3_at 0x2a64, 1, wait ; VA=00663A81
c3_at 0x2a65, 2, jmp short 0x663a89 ; VA=00663A82
c3_at 0x2a67, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663A84
c3_at 0x2a69, 3, mov dword [byte ebp - 4], eax ; VA=00663A86
c3_at 0x2a6c, 3, fld dword [byte ebp - 4] ; VA=00663A89
c3_at 0x2a6f, 1, pop ecx ; VA=00663A8C
c3_at 0x2a70, 1, pop ebp ; VA=00663A8D
c3_at 0x2a71, 3, ret 4 ; VA=00663A8E
    D7_linker_align 3
c3_at 0x2a77, 1, push ebp ; VA=00663A94
c3_at 0x2a78, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663A95
c3_at 0x2a7a, 1, push ecx ; VA=00663A97
c3_at 0x2a7b, 5, call near 0x705944 ; VA=00663A98
c3_at 0x2a80, 3, mov edx, dword [byte ebp + 8] ; VA=00663A9D
c3_at 0x2a83, 5, call near 0x7060d8 ; VA=00663AA0
c3_at 0x2a88, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663AA5
c3_at 0x2a8a, 2, je short 0x663ab4 ; VA=00663AA7
c3_at 0x2a8c, 5, call near 0x7b4644 ; VA=00663AA9
c3_at 0x2a91, 3, fstp dword [byte ebp - 4] ; VA=00663AAE
c3_at 0x2a94, 1, wait ; VA=00663AB1
c3_at 0x2a95, 2, jmp short 0x663abb ; VA=00663AB2
c3_at 0x2a97, 7, mov dword [byte ebp - 4], strict dword 0x43340000 ; VA=00663AB4
c3_at 0x2a9e, 3, fld dword [byte ebp - 4] ; VA=00663ABB
c3_at 0x2aa1, 1, pop ecx ; VA=00663ABE
c3_at 0x2aa2, 1, pop ebp ; VA=00663ABF
c3_at 0x2aa3, 3, ret 4 ; VA=00663AC0
    D7_linker_align 1
c3_at 0x2aa7, 1, push ebp ; VA=00663AC4
c3_at 0x2aa8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663AC5
c3_at 0x2aaa, 1, push ecx ; VA=00663AC7
c3_at 0x2aab, 1, push ebx ; VA=00663AC8
c3_at 0x2aac, 5, call near 0x705944 ; VA=00663AC9
c3_at 0x2ab1, 3, mov edx, dword [byte ebp + 8] ; VA=00663ACE
c3_at 0x2ab4, 5, call near 0x7060d8 ; VA=00663AD1
c3_at 0x2ab9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663AD6
c3_at 0x2abb, 5, call near 0x705944 ; VA=00663AD8
c3_at 0x2ac0, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663ADD
c3_at 0x2ac3, 5, call near 0x7060d8 ; VA=00663AE0
c3_at 0x2ac8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663AE5
c3_at 0x2aca, 2, je short 0x663afc ; VA=00663AE7
c3_at 0x2acc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663AE9
c3_at 0x2ace, 2, je short 0x663afc ; VA=00663AEB
c3_at 0x2ad0, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00663AED
c3_at 0x2ad2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663AEF
c3_at 0x2ad4, 5, call near 0x7b480c ; VA=00663AF1
c3_at 0x2ad9, 3, fstp dword [byte ebp - 4] ; VA=00663AF6
c3_at 0x2adc, 1, wait ; VA=00663AF9
c3_at 0x2add, 2, jmp short 0x663b01 ; VA=00663AFA
c3_at 0x2adf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663AFC
c3_at 0x2ae1, 3, mov dword [byte ebp - 4], eax ; VA=00663AFE
c3_at 0x2ae4, 3, fld dword [byte ebp - 4] ; VA=00663B01
c3_at 0x2ae7, 1, pop ebx ; VA=00663B04
c3_at 0x2ae8, 1, pop ecx ; VA=00663B05
c3_at 0x2ae9, 1, pop ebp ; VA=00663B06
c3_at 0x2aea, 3, ret 8 ; VA=00663B07
    db 0x8b, 0xc0 ; Delphi code fill between installed routines before sub_00663B0C
c3_at 0x2aef, 1, push ebp ; VA=00663B0C
c3_at 0x2af0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663B0D
c3_at 0x2af2, 3, add esp, strict byte -0x24 ; VA=00663B0F
c3_at 0x2af5, 1, push ebx ; VA=00663B12
c3_at 0x2af6, 1, push esi ; VA=00663B13
c3_at 0x2af7, 1, push edi ; VA=00663B14
c3_at 0x2af8, 3, mov edi, dword [byte ebp + 0x18] ; VA=00663B15
c3_at 0x2afb, 5, call near 0x705944 ; VA=00663B18
c3_at 0x2b00, 3, mov edx, dword [byte ebp + 8] ; VA=00663B1D
c3_at 0x2b03, 5, call near 0x7060d8 ; VA=00663B20
c3_at 0x2b08, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00663B25
c3_at 0x2b0a, 5, call near 0x705944 ; VA=00663B27
c3_at 0x2b0f, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663B2C
c3_at 0x2b12, 5, call near 0x7060d8 ; VA=00663B2F
c3_at 0x2b17, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663B34
c3_at 0x2b19, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00663B36
c3_at 0x2b1b, 2, je short 0x663b7d ; VA=00663B38
c3_at 0x2b1d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663B3A
c3_at 0x2b1f, 2, je short 0x663b7d ; VA=00663B3C
c3_at 0x2b21, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663B3E
c3_at 0x2b23, 5, call near 0x7b3c28 ; VA=00663B40
c3_at 0x2b28, 3, lea edx, [byte ebp - 0x24] ; VA=00663B45
c3_at 0x2b2b, 3, lea eax, [byte ebx + 0x54] ; VA=00663B48
c3_at 0x2b2e, 5, call near 0x4a3308 ; VA=00663B4B
c3_at 0x2b33, 3, lea eax, [byte ebp - 0x24] ; VA=00663B50
c3_at 0x2b36, 3, lea edx, [byte ebp - 0x18] ; VA=00663B53
c3_at 0x2b39, 5, call near 0x4a3564 ; VA=00663B56
c3_at 0x2b3e, 3, push dword [byte ebp + 0x10] ; VA=00663B5B
c3_at 0x2b41, 3, push dword [byte ebp + 0x14] ; VA=00663B5E
c3_at 0x2b44, 3, lea ecx, [byte ebp - 0xc] ; VA=00663B61
c3_at 0x2b47, 3, lea edx, [byte ebp - 0x18] ; VA=00663B64
c3_at 0x2b4a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00663B67
c3_at 0x2b4c, 5, call near 0x7b4520 ; VA=00663B69
c3_at 0x2b51, 3, mov eax, dword [byte ebp - 0xc] ; VA=00663B6E
c3_at 0x2b54, 2, mov dword [edi], eax ; VA=00663B71
c3_at 0x2b56, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00663B73
c3_at 0x2b59, 3, mov edx, dword [byte ebp - 4] ; VA=00663B76
c3_at 0x2b5c, 2, mov dword [eax], edx ; VA=00663B79
c3_at 0x2b5e, 2, jmp short 0x663b88 ; VA=00663B7B
c3_at 0x2b60, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663B7D
c3_at 0x2b62, 2, mov dword [edi], eax ; VA=00663B7F
c3_at 0x2b64, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00663B81
c3_at 0x2b67, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00663B84
c3_at 0x2b69, 2, mov dword [eax], edx ; VA=00663B86
c3_at 0x2b6b, 1, pop edi ; VA=00663B88
c3_at 0x2b6c, 1, pop esi ; VA=00663B89
c3_at 0x2b6d, 1, pop ebx ; VA=00663B8A
c3_at 0x2b6e, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00663B8B
c3_at 0x2b70, 1, pop ebp ; VA=00663B8D
c3_at 0x2b71, 3, ret 0x18 ; VA=00663B8E
    db 0x8d, 0x40, 0x00 ; Delphi code fill between installed routines before sub_00663B94
c3_at 0x2b77, 1, push ebp ; VA=00663B94
c3_at 0x2b78, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663B95
c3_at 0x2b7a, 3, add esp, strict byte -0x18 ; VA=00663B97
c3_at 0x2b7d, 1, push ebx ; VA=00663B9A
c3_at 0x2b7e, 1, push esi ; VA=00663B9B
c3_at 0x2b7f, 1, push edi ; VA=00663B9C
c3_at 0x2b80, 3, mov edi, dword [byte ebp + 0x18] ; VA=00663B9D
c3_at 0x2b83, 5, call near 0x705944 ; VA=00663BA0
c3_at 0x2b88, 3, mov edx, dword [byte ebp + 8] ; VA=00663BA5
c3_at 0x2b8b, 5, call near 0x7060d8 ; VA=00663BA8
c3_at 0x2b90, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00663BAD
c3_at 0x2b92, 5, call near 0x705944 ; VA=00663BAF
c3_at 0x2b97, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663BB4
c3_at 0x2b9a, 5, call near 0x7060d8 ; VA=00663BB7
c3_at 0x2b9f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663BBC
c3_at 0x2ba1, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00663BBE
c3_at 0x2ba3, 2, je short 0x663bfa ; VA=00663BC0
c3_at 0x2ba5, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663BC2
c3_at 0x2ba7, 2, je short 0x663bfa ; VA=00663BC4
c3_at 0x2ba9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663BC6
c3_at 0x2bab, 5, call near 0x7b3c28 ; VA=00663BC8
c3_at 0x2bb0, 3, lea edx, [byte ebp - 0x18] ; VA=00663BCD
c3_at 0x2bb3, 3, lea eax, [byte ebx + 0x54] ; VA=00663BD0
c3_at 0x2bb6, 5, call near 0x4a3308 ; VA=00663BD3
c3_at 0x2bbb, 3, push dword [byte ebp + 0x10] ; VA=00663BD8
c3_at 0x2bbe, 3, push dword [byte ebp + 0x14] ; VA=00663BDB
c3_at 0x2bc1, 3, lea ecx, [byte ebp - 0xc] ; VA=00663BDE
c3_at 0x2bc4, 3, lea edx, [byte ebp - 0x18] ; VA=00663BE1
c3_at 0x2bc7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00663BE4
c3_at 0x2bc9, 5, call near 0x7b4520 ; VA=00663BE6
c3_at 0x2bce, 3, mov eax, dword [byte ebp - 0xc] ; VA=00663BEB
c3_at 0x2bd1, 2, mov dword [edi], eax ; VA=00663BEE
c3_at 0x2bd3, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00663BF0
c3_at 0x2bd6, 3, mov edx, dword [byte ebp - 4] ; VA=00663BF3
c3_at 0x2bd9, 2, mov dword [eax], edx ; VA=00663BF6
c3_at 0x2bdb, 2, jmp short 0x663c05 ; VA=00663BF8
c3_at 0x2bdd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663BFA
c3_at 0x2bdf, 2, mov dword [edi], eax ; VA=00663BFC
c3_at 0x2be1, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00663BFE
c3_at 0x2be4, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00663C01
c3_at 0x2be6, 2, mov dword [eax], edx ; VA=00663C03
c3_at 0x2be8, 1, pop edi ; VA=00663C05
c3_at 0x2be9, 1, pop esi ; VA=00663C06
c3_at 0x2bea, 1, pop ebx ; VA=00663C07
c3_at 0x2beb, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00663C08
c3_at 0x2bed, 1, pop ebp ; VA=00663C0A
c3_at 0x2bee, 3, ret 0x18 ; VA=00663C0B
    db 0x8b, 0xc0 ; Delphi code fill between installed routines before GroupCalcEnemyGroupDataByHandle
c3_at 0x2bf3, 1, push ebp ; VA=00663C10
c3_at 0x2bf4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663C11
c3_at 0x2bf6, 5, call near 0x705944 ; VA=00663C13
c3_at 0x2bfb, 3, mov edx, dword [byte ebp + 8] ; VA=00663C18
c3_at 0x2bfe, 5, call near 0x7060d8 ; VA=00663C1B
c3_at 0x2c03, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663C20
c3_at 0x2c05, 2, je short 0x663c2c ; VA=00663C22
c3_at 0x2c07, 3, push dword [byte ebp + 0xc] ; VA=00663C24
c3_at 0x2c0a, 5, call near 0x7b2100 ; VA=00663C27
c3_at 0x2c0f, 1, pop ebp ; VA=00663C2C
c3_at 0x2c10, 3, ret 8 ; VA=00663C2D
c3_at 0x2c13, 1, push ebp ; VA=00663C30
c3_at 0x2c14, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663C31
c3_at 0x2c16, 5, call near 0x705944 ; VA=00663C33
c3_at 0x2c1b, 3, mov edx, dword [byte ebp + 8] ; VA=00663C38
c3_at 0x2c1e, 5, call near 0x7060d8 ; VA=00663C3B
c3_at 0x2c23, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663C40
c3_at 0x2c25, 2, je short 0x663c4b ; VA=00663C42
c3_at 0x2c27, 5, call near 0x7b2288 ; VA=00663C44
c3_at 0x2c2c, 2, jmp short 0x663c4d ; VA=00663C49
c3_at 0x2c2e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663C4B
c3_at 0x2c30, 1, pop ebp ; VA=00663C4D
c3_at 0x2c31, 3, ret 4 ; VA=00663C4E
    D7_linker_align 3
c3_at 0x2c37, 1, push ebp ; VA=00663C54
c3_at 0x2c38, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663C55
c3_at 0x2c3a, 1, push ebx ; VA=00663C57
c3_at 0x2c3b, 5, call near 0x705944 ; VA=00663C58
c3_at 0x2c40, 3, mov edx, dword [byte ebp + 8] ; VA=00663C5D
c3_at 0x2c43, 5, call near 0x7060d8 ; VA=00663C60
c3_at 0x2c48, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663C65
c3_at 0x2c4a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663C67
c3_at 0x2c4c, 2, je short 0x663c7c ; VA=00663C69
c3_at 0x2c4e, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663C6B
c3_at 0x2c51, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663C6E
c3_at 0x2c53, 5, call near 0x7b229c ; VA=00663C70
c3_at 0x2c58, 5, call near 0x7b03c0 ; VA=00663C75
c3_at 0x2c5d, 2, jmp short 0x663c7e ; VA=00663C7A
c3_at 0x2c5f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663C7C
c3_at 0x2c61, 1, pop ebx ; VA=00663C7E
c3_at 0x2c62, 1, pop ebp ; VA=00663C7F
c3_at 0x2c63, 3, ret 8 ; VA=00663C80
    D7_linker_align 1
c3_at 0x2c67, 1, push ebp ; VA=00663C84
c3_at 0x2c68, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663C85
c3_at 0x2c6a, 1, push ecx ; VA=00663C87
c3_at 0x2c6b, 5, call near 0x705944 ; VA=00663C88
c3_at 0x2c70, 3, mov edx, dword [byte ebp + 8] ; VA=00663C8D
c3_at 0x2c73, 5, call near 0x7060d8 ; VA=00663C90
c3_at 0x2c78, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663C95
c3_at 0x2c7a, 2, je short 0x663ca7 ; VA=00663C97
c3_at 0x2c7c, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663C99
c3_at 0x2c7f, 5, call near 0x7b22c4 ; VA=00663C9C
c3_at 0x2c84, 3, fstp dword [byte ebp - 4] ; VA=00663CA1
c3_at 0x2c87, 1, wait ; VA=00663CA4
c3_at 0x2c88, 2, jmp short 0x663cac ; VA=00663CA5
c3_at 0x2c8a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663CA7
c3_at 0x2c8c, 3, mov dword [byte ebp - 4], eax ; VA=00663CA9
c3_at 0x2c8f, 3, fld dword [byte ebp - 4] ; VA=00663CAC
c3_at 0x2c92, 1, pop ecx ; VA=00663CAF
c3_at 0x2c93, 1, pop ebp ; VA=00663CB0
c3_at 0x2c94, 3, ret 8 ; VA=00663CB1
c3_at 0x2c97, 1, push ebp ; VA=00663CB4
c3_at 0x2c98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663CB5
c3_at 0x2c9a, 1, push ebx ; VA=00663CB7
c3_at 0x2c9b, 5, call near 0x705944 ; VA=00663CB8
c3_at 0x2ca0, 3, mov edx, dword [byte ebp + 8] ; VA=00663CBD
c3_at 0x2ca3, 5, call near 0x7060d8 ; VA=00663CC0
c3_at 0x2ca8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663CC5
c3_at 0x2caa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663CC7
c3_at 0x2cac, 2, je short 0x663cda ; VA=00663CC9
c3_at 0x2cae, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663CCB
c3_at 0x2cb1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663CCE
c3_at 0x2cb3, 5, call near 0x7b22fc ; VA=00663CD0
c3_at 0x2cb8, 3, and eax, strict byte 0x7f ; VA=00663CD5
c3_at 0x2cbb, 2, jmp short 0x663cdc ; VA=00663CD8
c3_at 0x2cbd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663CDA
c3_at 0x2cbf, 1, pop ebx ; VA=00663CDC
c3_at 0x2cc0, 1, pop ebp ; VA=00663CDD
c3_at 0x2cc1, 3, ret 8 ; VA=00663CDE
    D7_linker_align 3
c3_at 0x2cc7, 1, push ebp ; VA=00663CE4
c3_at 0x2cc8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663CE5
c3_at 0x2cca, 1, push ebx ; VA=00663CE7
c3_at 0x2ccb, 5, call near 0x705944 ; VA=00663CE8
c3_at 0x2cd0, 3, mov edx, dword [byte ebp + 8] ; VA=00663CED
c3_at 0x2cd3, 5, call near 0x7060d8 ; VA=00663CF0
c3_at 0x2cd8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663CF5
c3_at 0x2cda, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663CF7
c3_at 0x2cdc, 2, je short 0x663d0a ; VA=00663CF9
c3_at 0x2cde, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663CFB
c3_at 0x2ce1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663CFE
c3_at 0x2ce3, 5, call near 0x7b2328 ; VA=00663D00
c3_at 0x2ce8, 3, and eax, strict byte 0x7f ; VA=00663D05
c3_at 0x2ceb, 2, jmp short 0x663d0c ; VA=00663D08
c3_at 0x2ced, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663D0A
c3_at 0x2cef, 1, pop ebx ; VA=00663D0C
c3_at 0x2cf0, 1, pop ebp ; VA=00663D0D
c3_at 0x2cf1, 3, ret 8 ; VA=00663D0E
    D7_linker_align 3
c3_at 0x2cf7, 1, push ebp ; VA=00663D14
c3_at 0x2cf8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663D15
c3_at 0x2cfa, 5, call near 0x705944 ; VA=00663D17
c3_at 0x2cff, 3, mov edx, dword [byte ebp + 8] ; VA=00663D1C
c3_at 0x2d02, 5, call near 0x7060d8 ; VA=00663D1F
c3_at 0x2d07, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663D24
c3_at 0x2d09, 2, je short 0x663d30 ; VA=00663D26
c3_at 0x2d0b, 3, push dword [byte ebp + 0xc] ; VA=00663D28
c3_at 0x2d0e, 5, call near 0x7b24bc ; VA=00663D2B
c3_at 0x2d13, 1, pop ebp ; VA=00663D30
c3_at 0x2d14, 3, ret 8 ; VA=00663D31
c3_at 0x2d17, 1, push ebp ; VA=00663D34
c3_at 0x2d18, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663D35
c3_at 0x2d1a, 5, call near 0x705944 ; VA=00663D37
c3_at 0x2d1f, 3, mov edx, dword [byte ebp + 8] ; VA=00663D3C
c3_at 0x2d22, 5, call near 0x7060d8 ; VA=00663D3F
c3_at 0x2d27, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663D44
c3_at 0x2d29, 2, je short 0x663d4f ; VA=00663D46
c3_at 0x2d2b, 5, call near 0x7b2568 ; VA=00663D48
c3_at 0x2d30, 2, jmp short 0x663d51 ; VA=00663D4D
c3_at 0x2d32, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663D4F
c3_at 0x2d34, 1, pop ebp ; VA=00663D51
c3_at 0x2d35, 3, ret 4 ; VA=00663D52
    D7_linker_align 3
c3_at 0x2d3b, 1, push ebp ; VA=00663D58
c3_at 0x2d3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663D59
c3_at 0x2d3e, 1, push ebx ; VA=00663D5B
c3_at 0x2d3f, 5, call near 0x705944 ; VA=00663D5C
c3_at 0x2d44, 3, mov edx, dword [byte ebp + 8] ; VA=00663D61
c3_at 0x2d47, 5, call near 0x7060d8 ; VA=00663D64
c3_at 0x2d4c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663D69
c3_at 0x2d4e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663D6B
c3_at 0x2d50, 2, je short 0x663d80 ; VA=00663D6D
c3_at 0x2d52, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663D6F
c3_at 0x2d55, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663D72
c3_at 0x2d57, 5, call near 0x7b257c ; VA=00663D74
c3_at 0x2d5c, 5, call near 0x7b03c0 ; VA=00663D79
c3_at 0x2d61, 2, jmp short 0x663d82 ; VA=00663D7E
c3_at 0x2d63, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663D80
c3_at 0x2d65, 1, pop ebx ; VA=00663D82
c3_at 0x2d66, 1, pop ebp ; VA=00663D83
c3_at 0x2d67, 3, ret 8 ; VA=00663D84
    D7_linker_align 1
c3_at 0x2d6b, 1, push ebp ; VA=00663D88
c3_at 0x2d6c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663D89
c3_at 0x2d6e, 1, push ecx ; VA=00663D8B
c3_at 0x2d6f, 5, call near 0x705944 ; VA=00663D8C
c3_at 0x2d74, 3, mov edx, dword [byte ebp + 8] ; VA=00663D91
c3_at 0x2d77, 5, call near 0x7060d8 ; VA=00663D94
c3_at 0x2d7c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663D99
c3_at 0x2d7e, 2, je short 0x663dab ; VA=00663D9B
c3_at 0x2d80, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663D9D
c3_at 0x2d83, 5, call near 0x7b25ac ; VA=00663DA0
c3_at 0x2d88, 3, fstp dword [byte ebp - 4] ; VA=00663DA5
c3_at 0x2d8b, 1, wait ; VA=00663DA8
c3_at 0x2d8c, 2, jmp short 0x663db0 ; VA=00663DA9
c3_at 0x2d8e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663DAB
c3_at 0x2d90, 3, mov dword [byte ebp - 4], eax ; VA=00663DAD
c3_at 0x2d93, 3, fld dword [byte ebp - 4] ; VA=00663DB0
c3_at 0x2d96, 1, pop ecx ; VA=00663DB3
c3_at 0x2d97, 1, pop ebp ; VA=00663DB4
c3_at 0x2d98, 3, ret 8 ; VA=00663DB5
c3_at 0x2d9b, 1, push ebp ; VA=00663DB8
c3_at 0x2d9c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663DB9
c3_at 0x2d9e, 1, push ebx ; VA=00663DBB
c3_at 0x2d9f, 5, call near 0x705944 ; VA=00663DBC
c3_at 0x2da4, 3, mov edx, dword [byte ebp + 8] ; VA=00663DC1
c3_at 0x2da7, 5, call near 0x7060d8 ; VA=00663DC4
c3_at 0x2dac, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663DC9
c3_at 0x2dae, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663DCB
c3_at 0x2db0, 2, je short 0x663dde ; VA=00663DCD
c3_at 0x2db2, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663DCF
c3_at 0x2db5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663DD2
c3_at 0x2db7, 5, call near 0x7b25e4 ; VA=00663DD4
c3_at 0x2dbc, 3, and eax, strict byte 0x7f ; VA=00663DD9
c3_at 0x2dbf, 2, jmp short 0x663de0 ; VA=00663DDC
c3_at 0x2dc1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663DDE
c3_at 0x2dc3, 1, pop ebx ; VA=00663DE0
c3_at 0x2dc4, 1, pop ebp ; VA=00663DE1
c3_at 0x2dc5, 3, ret 8 ; VA=00663DE2
    D7_linker_align 3
c3_at 0x2dcb, 1, push ebp ; VA=00663DE8
c3_at 0x2dcc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663DE9
c3_at 0x2dce, 1, push ebx ; VA=00663DEB
c3_at 0x2dcf, 5, call near 0x705944 ; VA=00663DEC
c3_at 0x2dd4, 3, mov edx, dword [byte ebp + 8] ; VA=00663DF1
c3_at 0x2dd7, 5, call near 0x7060d8 ; VA=00663DF4
c3_at 0x2ddc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663DF9
c3_at 0x2dde, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663DFB
c3_at 0x2de0, 2, je short 0x663e0e ; VA=00663DFD
c3_at 0x2de2, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663DFF
c3_at 0x2de5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663E02
c3_at 0x2de7, 5, call near 0x7b2610 ; VA=00663E04
c3_at 0x2dec, 3, and eax, strict byte 0x7f ; VA=00663E09
c3_at 0x2def, 2, jmp short 0x663e10 ; VA=00663E0C
c3_at 0x2df1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663E0E
c3_at 0x2df3, 1, pop ebx ; VA=00663E10
c3_at 0x2df4, 1, pop ebp ; VA=00663E11
c3_at 0x2df5, 3, ret 8 ; VA=00663E12
    D7_linker_align 3
c3_at 0x2dfb, 1, push ebp ; VA=00663E18
c3_at 0x2dfc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663E19
c3_at 0x2dfe, 5, call near 0x705944 ; VA=00663E1B
c3_at 0x2e03, 3, mov edx, dword [byte ebp + 8] ; VA=00663E20
c3_at 0x2e06, 5, call near 0x7060d8 ; VA=00663E23
c3_at 0x2e0b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663E28
c3_at 0x2e0d, 2, je short 0x663e34 ; VA=00663E2A
c3_at 0x2e0f, 3, mov dl, byte [byte ebp + 0xc] ; VA=00663E2C
c3_at 0x2e12, 5, call near 0x7bff48 ; VA=00663E2F
c3_at 0x2e17, 1, pop ebp ; VA=00663E34
c3_at 0x2e18, 3, ret 8 ; VA=00663E35
c3_at 0x2e1b, 1, push ebp ; VA=00663E38
c3_at 0x2e1c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663E39
c3_at 0x2e1e, 5, call near 0x705944 ; VA=00663E3B
c3_at 0x2e23, 3, mov edx, dword [byte ebp + 8] ; VA=00663E40
c3_at 0x2e26, 5, call near 0x7060d8 ; VA=00663E43
c3_at 0x2e2b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663E48
c3_at 0x2e2d, 2, je short 0x663e54 ; VA=00663E4A
c3_at 0x2e2f, 6, mov al, byte [dword eax + 0x194] ; VA=00663E4C
c3_at 0x2e35, 2, jmp short 0x663e56 ; VA=00663E52
c3_at 0x2e37, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663E54
c3_at 0x2e39, 1, pop ebp ; VA=00663E56
c3_at 0x2e3a, 3, ret 4 ; VA=00663E57
    D7_linker_align 2
c3_at 0x2e3f, 1, push ebp ; VA=00663E5C
c3_at 0x2e40, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663E5D
c3_at 0x2e42, 1, push ebx ; VA=00663E5F
c3_at 0x2e43, 5, call near 0x705944 ; VA=00663E60
c3_at 0x2e48, 3, mov edx, dword [byte ebp + 8] ; VA=00663E65
c3_at 0x2e4b, 5, call near 0x7060d8 ; VA=00663E68
c3_at 0x2e50, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663E6D
c3_at 0x2e52, 5, call near 0x705944 ; VA=00663E6F
c3_at 0x2e57, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663E74
c3_at 0x2e5a, 5, call near 0x7060d8 ; VA=00663E77
c3_at 0x2e5f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663E7C
c3_at 0x2e61, 2, je short 0x663e8f ; VA=00663E7E
c3_at 0x2e63, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663E80
c3_at 0x2e65, 2, je short 0x663e8f ; VA=00663E82
c3_at 0x2e67, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00663E84
c3_at 0x2e69, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663E86
c3_at 0x2e6b, 5, call near 0x7b44bc ; VA=00663E88
c3_at 0x2e70, 2, jmp short 0x663e91 ; VA=00663E8D
c3_at 0x2e72, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663E8F
c3_at 0x2e74, 1, pop ebx ; VA=00663E91
c3_at 0x2e75, 1, pop ebp ; VA=00663E92
c3_at 0x2e76, 3, ret 8 ; VA=00663E93
    D7_linker_align 2
c3_at 0x2e7b, 1, push ebp ; VA=00663E98
c3_at 0x2e7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663E99
c3_at 0x2e7e, 1, push ecx ; VA=00663E9B
c3_at 0x2e7f, 1, push ebx ; VA=00663E9C
c3_at 0x2e80, 5, call near 0x705944 ; VA=00663E9D
c3_at 0x2e85, 3, mov edx, dword [byte ebp + 8] ; VA=00663EA2
c3_at 0x2e88, 5, call near 0x7060d8 ; VA=00663EA5
c3_at 0x2e8d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663EAA
c3_at 0x2e8f, 5, call near 0x705944 ; VA=00663EAC
c3_at 0x2e94, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663EB1
c3_at 0x2e97, 5, call near 0x7060d8 ; VA=00663EB4
c3_at 0x2e9c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663EB9
c3_at 0x2e9e, 2, je short 0x663ed0 ; VA=00663EBB
c3_at 0x2ea0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663EBD
c3_at 0x2ea2, 2, je short 0x663ed0 ; VA=00663EBF
c3_at 0x2ea4, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00663EC1
c3_at 0x2ea6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663EC3
c3_at 0x2ea8, 5, call near 0x7beb14 ; VA=00663EC5
c3_at 0x2ead, 3, fstp dword [byte ebp - 4] ; VA=00663ECA
c3_at 0x2eb0, 1, wait ; VA=00663ECD
c3_at 0x2eb1, 2, jmp short 0x663ed7 ; VA=00663ECE
c3_at 0x2eb3, 7, mov dword [byte ebp - 4], strict dword 0x7f7fc99e ; VA=00663ED0
c3_at 0x2eba, 3, fld dword [byte ebp - 4] ; VA=00663ED7
c3_at 0x2ebd, 1, pop ebx ; VA=00663EDA
c3_at 0x2ebe, 1, pop ecx ; VA=00663EDB
c3_at 0x2ebf, 1, pop ebp ; VA=00663EDC
c3_at 0x2ec0, 3, ret 8 ; VA=00663EDD
c3_at 0x2ec3, 1, push ebp ; VA=00663EE0
c3_at 0x2ec4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663EE1
c3_at 0x2ec6, 1, push ebx ; VA=00663EE3
c3_at 0x2ec7, 5, call near 0x705944 ; VA=00663EE4
c3_at 0x2ecc, 3, mov edx, dword [byte ebp + 8] ; VA=00663EE9
c3_at 0x2ecf, 5, call near 0x7060d8 ; VA=00663EEC
c3_at 0x2ed4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663EF1
c3_at 0x2ed6, 5, call near 0x705944 ; VA=00663EF3
c3_at 0x2edb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663EF8
c3_at 0x2ede, 5, call near 0x7060d8 ; VA=00663EFB
c3_at 0x2ee3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663F00
c3_at 0x2ee5, 2, je short 0x663f20 ; VA=00663F02
c3_at 0x2ee7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663F04
c3_at 0x2ee9, 2, je short 0x663f20 ; VA=00663F06
c3_at 0x2eeb, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00663F08
c3_at 0x2eed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663F0A
c3_at 0x2eef, 5, call near 0x7b2bb8 ; VA=00663F0C
c3_at 0x2ef4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663F11
c3_at 0x2ef6, 2, je short 0x663f1c ; VA=00663F13
c3_at 0x2ef8, 5, call near 0x7b03c0 ; VA=00663F15
c3_at 0x2efd, 2, jmp short 0x663f22 ; VA=00663F1A
c3_at 0x2eff, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663F1C
c3_at 0x2f01, 2, jmp short 0x663f22 ; VA=00663F1E
c3_at 0x2f03, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663F20
c3_at 0x2f05, 1, pop ebx ; VA=00663F22
c3_at 0x2f06, 1, pop ebp ; VA=00663F23
c3_at 0x2f07, 3, ret 8 ; VA=00663F24
    D7_linker_align 1
c3_at 0x2f0b, 1, push ebp ; VA=00663F28
c3_at 0x2f0c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663F29
c3_at 0x2f0e, 1, push ebx ; VA=00663F2B
c3_at 0x2f0f, 5, call near 0x705944 ; VA=00663F2C
c3_at 0x2f14, 3, mov edx, dword [byte ebp + 8] ; VA=00663F31
c3_at 0x2f17, 5, call near 0x7060d8 ; VA=00663F34
c3_at 0x2f1c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663F39
c3_at 0x2f1e, 5, call near 0x705944 ; VA=00663F3B
c3_at 0x2f23, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663F40
c3_at 0x2f26, 5, call near 0x7060d8 ; VA=00663F43
c3_at 0x2f2b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663F48
c3_at 0x2f2d, 2, je short 0x663f68 ; VA=00663F4A
c3_at 0x2f2f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663F4C
c3_at 0x2f31, 2, je short 0x663f68 ; VA=00663F4E
c3_at 0x2f33, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00663F50
c3_at 0x2f35, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663F52
c3_at 0x2f37, 5, call near 0x7b2eb4 ; VA=00663F54
c3_at 0x2f3c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663F59
c3_at 0x2f3e, 2, je short 0x663f64 ; VA=00663F5B
c3_at 0x2f40, 5, call near 0x7b03c0 ; VA=00663F5D
c3_at 0x2f45, 2, jmp short 0x663f6a ; VA=00663F62
c3_at 0x2f47, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663F64
c3_at 0x2f49, 2, jmp short 0x663f6a ; VA=00663F66
c3_at 0x2f4b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663F68
c3_at 0x2f4d, 1, pop ebx ; VA=00663F6A
c3_at 0x2f4e, 1, pop ebp ; VA=00663F6B
c3_at 0x2f4f, 3, ret 8 ; VA=00663F6C
    D7_linker_align 1
c3_at 0x2f53, 1, push ebp ; VA=00663F70
c3_at 0x2f54, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663F71
c3_at 0x2f56, 1, push ebx ; VA=00663F73
c3_at 0x2f57, 5, call near 0x705944 ; VA=00663F74
c3_at 0x2f5c, 3, mov edx, dword [byte ebp + 8] ; VA=00663F79
c3_at 0x2f5f, 5, call near 0x7060d8 ; VA=00663F7C
c3_at 0x2f64, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663F81
c3_at 0x2f66, 5, call near 0x705944 ; VA=00663F83
c3_at 0x2f6b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663F88
c3_at 0x2f6e, 5, call near 0x7060d8 ; VA=00663F8B
c3_at 0x2f73, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663F90
c3_at 0x2f75, 2, je short 0x663fb3 ; VA=00663F92
c3_at 0x2f77, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663F94
c3_at 0x2f79, 2, je short 0x663fb3 ; VA=00663F96
c3_at 0x2f7b, 3, push dword [byte ebp + 0x10] ; VA=00663F98
c3_at 0x2f7e, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00663F9B
c3_at 0x2f80, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663F9D
c3_at 0x2f82, 5, call near 0x7b3010 ; VA=00663F9F
c3_at 0x2f87, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663FA4
c3_at 0x2f89, 2, je short 0x663faf ; VA=00663FA6
c3_at 0x2f8b, 5, call near 0x7b03c0 ; VA=00663FA8
c3_at 0x2f90, 2, jmp short 0x663fb5 ; VA=00663FAD
c3_at 0x2f92, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663FAF
c3_at 0x2f94, 2, jmp short 0x663fb5 ; VA=00663FB1
c3_at 0x2f96, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663FB3
c3_at 0x2f98, 1, pop ebx ; VA=00663FB5
c3_at 0x2f99, 1, pop ebp ; VA=00663FB6
c3_at 0x2f9a, 3, ret 0xc ; VA=00663FB7
    D7_linker_align 2
c3_at 0x2f9f, 1, push ebp ; VA=00663FBC
c3_at 0x2fa0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00663FBD
c3_at 0x2fa2, 1, push ebx ; VA=00663FBF
c3_at 0x2fa3, 5, call near 0x705944 ; VA=00663FC0
c3_at 0x2fa8, 3, mov edx, dword [byte ebp + 8] ; VA=00663FC5
c3_at 0x2fab, 5, call near 0x7060d8 ; VA=00663FC8
c3_at 0x2fb0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00663FCD
c3_at 0x2fb2, 5, call near 0x705944 ; VA=00663FCF
c3_at 0x2fb7, 3, mov edx, dword [byte ebp + 0xc] ; VA=00663FD4
c3_at 0x2fba, 5, call near 0x7060d8 ; VA=00663FD7
c3_at 0x2fbf, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00663FDC
c3_at 0x2fc1, 2, je short 0x663ffc ; VA=00663FDE
c3_at 0x2fc3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663FE0
c3_at 0x2fc5, 2, je short 0x663ffc ; VA=00663FE2
c3_at 0x2fc7, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00663FE4
c3_at 0x2fc9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00663FE6
c3_at 0x2fcb, 5, call near 0x7b32ac ; VA=00663FE8
c3_at 0x2fd0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00663FED
c3_at 0x2fd2, 2, je short 0x663ff8 ; VA=00663FEF
c3_at 0x2fd4, 5, call near 0x7b03c0 ; VA=00663FF1
c3_at 0x2fd9, 2, jmp short 0x663ffe ; VA=00663FF6
c3_at 0x2fdb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663FF8
c3_at 0x2fdd, 2, jmp short 0x663ffe ; VA=00663FFA
c3_at 0x2fdf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00663FFC
c3_at 0x2fe1, 1, pop ebx ; VA=00663FFE
c3_at 0x2fe2, 1, pop ebp ; VA=00663FFF
c3_at 0x2fe3, 3, ret 8 ; VA=00664000
    D7_linker_align 1
c3_at 0x2fe7, 1, push ebp ; VA=00664004
c3_at 0x2fe8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664005
c3_at 0x2fea, 1, push ebx ; VA=00664007
c3_at 0x2feb, 5, call near 0x705944 ; VA=00664008
c3_at 0x2ff0, 3, mov edx, dword [byte ebp + 8] ; VA=0066400D
c3_at 0x2ff3, 5, call near 0x7060d8 ; VA=00664010
c3_at 0x2ff8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664015
c3_at 0x2ffa, 5, call near 0x705944 ; VA=00664017
c3_at 0x2fff, 3, mov edx, dword [byte ebp + 0xc] ; VA=0066401C
c3_at 0x3002, 5, call near 0x7060d8 ; VA=0066401F
c3_at 0x3007, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664024
c3_at 0x3009, 2, je short 0x664044 ; VA=00664026
c3_at 0x300b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664028
c3_at 0x300d, 2, je short 0x664044 ; VA=0066402A
c3_at 0x300f, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0066402C
c3_at 0x3011, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066402E
c3_at 0x3013, 5, call near 0x7b3334 ; VA=00664030
c3_at 0x3018, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664035
c3_at 0x301a, 2, je short 0x664040 ; VA=00664037
c3_at 0x301c, 5, call near 0x7b03c0 ; VA=00664039
c3_at 0x3021, 2, jmp short 0x664046 ; VA=0066403E
c3_at 0x3023, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664040
c3_at 0x3025, 2, jmp short 0x664046 ; VA=00664042
c3_at 0x3027, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664044
c3_at 0x3029, 1, pop ebx ; VA=00664046
c3_at 0x302a, 1, pop ebp ; VA=00664047
c3_at 0x302b, 3, ret 8 ; VA=00664048
    D7_linker_align 1
c3_at 0x302f, 1, push ebp ; VA=0066404C
c3_at 0x3030, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066404D
c3_at 0x3032, 1, push ebx ; VA=0066404F
c3_at 0x3033, 5, call near 0x705944 ; VA=00664050
c3_at 0x3038, 3, mov edx, dword [byte ebp + 8] ; VA=00664055
c3_at 0x303b, 5, call near 0x7060d8 ; VA=00664058
c3_at 0x3040, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066405D
c3_at 0x3042, 5, call near 0x705944 ; VA=0066405F
c3_at 0x3047, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664064
c3_at 0x304a, 5, call near 0x7060d8 ; VA=00664067
c3_at 0x304f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066406C
c3_at 0x3051, 2, je short 0x66408f ; VA=0066406E
c3_at 0x3053, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664070
c3_at 0x3055, 2, je short 0x66408f ; VA=00664072
c3_at 0x3057, 3, push dword [byte ebp + 0x10] ; VA=00664074
c3_at 0x305a, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00664077
c3_at 0x305c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00664079
c3_at 0x305e, 5, call near 0x7b3490 ; VA=0066407B
c3_at 0x3063, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664080
c3_at 0x3065, 2, je short 0x66408b ; VA=00664082
c3_at 0x3067, 5, call near 0x7b03c0 ; VA=00664084
c3_at 0x306c, 2, jmp short 0x664091 ; VA=00664089
c3_at 0x306e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066408B
c3_at 0x3070, 2, jmp short 0x664091 ; VA=0066408D
c3_at 0x3072, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066408F
c3_at 0x3074, 1, pop ebx ; VA=00664091
c3_at 0x3075, 1, pop ebp ; VA=00664092
c3_at 0x3076, 3, ret 0xc ; VA=00664093
    D7_linker_align 2
c3_at 0x307b, 1, push ebp ; VA=00664098
c3_at 0x307c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664099
c3_at 0x307e, 3, add esp, strict byte -0x18 ; VA=0066409B
c3_at 0x3081, 1, push ebx ; VA=0066409E
c3_at 0x3082, 5, call near 0x705944 ; VA=0066409F
c3_at 0x3087, 3, mov edx, dword [byte ebp + 8] ; VA=006640A4
c3_at 0x308a, 5, call near 0x7060d8 ; VA=006640A7
c3_at 0x308f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006640AC
c3_at 0x3091, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006640AE
c3_at 0x3093, 2, je short 0x6640e8 ; VA=006640B0
c3_at 0x3095, 3, push dword [byte ebp + 0x14] ; VA=006640B2
c3_at 0x3098, 2, push strict byte 0 ; VA=006640B5
c3_at 0x309a, 3, push dword [byte ebp + 0x18] ; VA=006640B7
c3_at 0x309d, 3, lea eax, [byte ebp - 0xc] ; VA=006640BA
c3_at 0x30a0, 5, call near 0x4a2144 ; VA=006640BD
c3_at 0x30a5, 3, lea eax, [byte ebp - 0xc] ; VA=006640C2
c3_at 0x30a8, 1, push eax ; VA=006640C5
c3_at 0x30a9, 3, push dword [byte ebp + 0xc] ; VA=006640C6
c3_at 0x30ac, 2, push strict byte 0 ; VA=006640C9
c3_at 0x30ae, 3, push dword [byte ebp + 0x10] ; VA=006640CB
c3_at 0x30b1, 3, lea eax, [byte ebp - 0x18] ; VA=006640CE
c3_at 0x30b4, 5, call near 0x4a2144 ; VA=006640D1
c3_at 0x30b9, 3, lea edx, [byte ebp - 0x18] ; VA=006640D6
c3_at 0x30bc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006640D9
c3_at 0x30be, 1, pop ecx ; VA=006640DB
c3_at 0x30bf, 5, call near 0x7b372c ; VA=006640DC
c3_at 0x30c4, 5, call near 0x7b03c0 ; VA=006640E1
c3_at 0x30c9, 2, jmp short 0x6640ea ; VA=006640E6
c3_at 0x30cb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006640E8
c3_at 0x30cd, 1, pop ebx ; VA=006640EA
c3_at 0x30ce, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006640EB
c3_at 0x30d0, 1, pop ebp ; VA=006640ED
c3_at 0x30d1, 3, ret 0x14 ; VA=006640EE
    D7_linker_align 3
c3_at 0x30d7, 1, push ebp ; VA=006640F4
c3_at 0x30d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006640F5
c3_at 0x30da, 5, call near 0x705944 ; VA=006640F7
c3_at 0x30df, 3, mov edx, dword [byte ebp + 8] ; VA=006640FC
c3_at 0x30e2, 5, call near 0x7060d8 ; VA=006640FF
c3_at 0x30e7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664104
c3_at 0x30e9, 2, je short 0x664110 ; VA=00664106
c3_at 0x30eb, 6, mov eax, dword [dword eax + 0x120] ; VA=00664108
c3_at 0x30f1, 2, jmp short 0x664112 ; VA=0066410E
c3_at 0x30f3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664110
c3_at 0x30f5, 1, pop ebp ; VA=00664112
c3_at 0x30f6, 3, ret 4 ; VA=00664113
    D7_linker_align 2
c3_at 0x30fb, 1, push ebp ; VA=00664118
c3_at 0x30fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664119
c3_at 0x30fe, 1, push ecx ; VA=0066411B
c3_at 0x30ff, 5, call near 0x705944 ; VA=0066411C
c3_at 0x3104, 3, mov edx, dword [byte ebp + 8] ; VA=00664121
c3_at 0x3107, 5, call near 0x7060d8 ; VA=00664124
c3_at 0x310c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664129
c3_at 0x310e, 2, je short 0x664138 ; VA=0066412B
c3_at 0x3110, 5, call near 0x7b263c ; VA=0066412D
c3_at 0x3115, 3, fstp dword [byte ebp - 4] ; VA=00664132
c3_at 0x3118, 1, wait ; VA=00664135
c3_at 0x3119, 2, jmp short 0x66413d ; VA=00664136
c3_at 0x311b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664138
c3_at 0x311d, 3, mov dword [byte ebp - 4], eax ; VA=0066413A
c3_at 0x3120, 3, fld dword [byte ebp - 4] ; VA=0066413D
c3_at 0x3123, 1, pop ecx ; VA=00664140
c3_at 0x3124, 1, pop ebp ; VA=00664141
c3_at 0x3125, 3, ret 4 ; VA=00664142
    D7_linker_align 3
c3_at 0x312b, 1, push ebp ; VA=00664148
c3_at 0x312c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664149
c3_at 0x312e, 1, push ebx ; VA=0066414B
c3_at 0x312f, 5, call near 0x705944 ; VA=0066414C
c3_at 0x3134, 3, mov edx, dword [byte ebp + 8] ; VA=00664151
c3_at 0x3137, 5, call near 0x7060d8 ; VA=00664154
c3_at 0x313c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664159
c3_at 0x313e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066415B
c3_at 0x3140, 2, je short 0x66416d ; VA=0066415D
c3_at 0x3142, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066415F
c3_at 0x3144, 5, call near 0x7b26a4 ; VA=00664161
c3_at 0x3149, 5, call near 0x7b03c0 ; VA=00664166
c3_at 0x314e, 2, jmp short 0x66416f ; VA=0066416B
c3_at 0x3150, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066416D
c3_at 0x3152, 1, pop ebx ; VA=0066416F
c3_at 0x3153, 1, pop ebp ; VA=00664170
c3_at 0x3154, 3, ret 4 ; VA=00664171
c3_at 0x3157, 1, push ebp ; VA=00664174
c3_at 0x3158, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664175
c3_at 0x315a, 5, call near 0x705944 ; VA=00664177
c3_at 0x315f, 3, mov edx, dword [byte ebp + 8] ; VA=0066417C
c3_at 0x3162, 5, call near 0x7060d8 ; VA=0066417F
c3_at 0x3167, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664184
c3_at 0x3169, 2, je short 0x664190 ; VA=00664186
c3_at 0x316b, 6, mov eax, dword [dword eax + 0x124] ; VA=00664188
c3_at 0x3171, 2, jmp short 0x664192 ; VA=0066418E
c3_at 0x3173, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664190
c3_at 0x3175, 1, pop ebp ; VA=00664192
c3_at 0x3176, 3, ret 4 ; VA=00664193
    D7_linker_align 2
c3_at 0x317b, 1, push ebp ; VA=00664198
c3_at 0x317c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664199
c3_at 0x317e, 1, push ecx ; VA=0066419B
c3_at 0x317f, 5, call near 0x705944 ; VA=0066419C
c3_at 0x3184, 3, mov edx, dword [byte ebp + 8] ; VA=006641A1
c3_at 0x3187, 5, call near 0x7060d8 ; VA=006641A4
c3_at 0x318c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006641A9
c3_at 0x318e, 2, je short 0x6641b8 ; VA=006641AB
c3_at 0x3190, 5, call near 0x7b2670 ; VA=006641AD
c3_at 0x3195, 3, fstp dword [byte ebp - 4] ; VA=006641B2
c3_at 0x3198, 1, wait ; VA=006641B5
c3_at 0x3199, 2, jmp short 0x6641bd ; VA=006641B6
c3_at 0x319b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006641B8
c3_at 0x319d, 3, mov dword [byte ebp - 4], eax ; VA=006641BA
c3_at 0x31a0, 3, fld dword [byte ebp - 4] ; VA=006641BD
c3_at 0x31a3, 1, pop ecx ; VA=006641C0
c3_at 0x31a4, 1, pop ebp ; VA=006641C1
c3_at 0x31a5, 3, ret 4 ; VA=006641C2
    D7_linker_align 3
c3_at 0x31ab, 1, push ebp ; VA=006641C8
c3_at 0x31ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006641C9
c3_at 0x31ae, 1, push ebx ; VA=006641CB
c3_at 0x31af, 5, call near 0x705944 ; VA=006641CC
c3_at 0x31b4, 3, mov edx, dword [byte ebp + 8] ; VA=006641D1
c3_at 0x31b7, 5, call near 0x7060d8 ; VA=006641D4
c3_at 0x31bc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006641D9
c3_at 0x31be, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006641DB
c3_at 0x31c0, 2, je short 0x6641ed ; VA=006641DD
c3_at 0x31c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006641DF
c3_at 0x31c4, 5, call near 0x7b26cc ; VA=006641E1
c3_at 0x31c9, 5, call near 0x7b03c0 ; VA=006641E6
c3_at 0x31ce, 2, jmp short 0x6641ef ; VA=006641EB
c3_at 0x31d0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006641ED
c3_at 0x31d2, 1, pop ebx ; VA=006641EF
c3_at 0x31d3, 1, pop ebp ; VA=006641F0
c3_at 0x31d4, 3, ret 4 ; VA=006641F1
c3_at 0x31d7, 1, push ebp ; VA=006641F4
c3_at 0x31d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006641F5
c3_at 0x31da, 5, call near 0x705944 ; VA=006641F7
c3_at 0x31df, 3, mov edx, dword [byte ebp + 8] ; VA=006641FC
c3_at 0x31e2, 5, call near 0x7060d8 ; VA=006641FF
c3_at 0x31e7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664204
c3_at 0x31e9, 2, je short 0x664212 ; VA=00664206
c3_at 0x31eb, 3, mov eax, dword [byte eax + 0x14] ; VA=00664208
c3_at 0x31ee, 5, call near 0x7c256c ; VA=0066420B
c3_at 0x31f3, 2, jmp short 0x664214 ; VA=00664210
c3_at 0x31f5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664212
c3_at 0x31f7, 1, pop ebp ; VA=00664214
c3_at 0x31f8, 3, ret 4 ; VA=00664215
c3_at 0x31fb, 1, push ebp ; VA=00664218
c3_at 0x31fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664219
c3_at 0x31fe, 3, add esp, strict byte -0xc ; VA=0066421B
c3_at 0x3201, 1, push ebx ; VA=0066421E
c3_at 0x3202, 1, push esi ; VA=0066421F
c3_at 0x3203, 1, push edi ; VA=00664220
c3_at 0x3204, 3, mov edi, dword [byte ebp + 0x10] ; VA=00664221
c3_at 0x3207, 3, mov esi, dword [byte ebp + 0xc] ; VA=00664224
c3_at 0x320a, 5, call near 0x705944 ; VA=00664227
c3_at 0x320f, 3, mov edx, dword [byte ebp + 8] ; VA=0066422C
c3_at 0x3212, 5, call near 0x7060d8 ; VA=0066422F
c3_at 0x3217, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664234
c3_at 0x3219, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664236
c3_at 0x321b, 2, je short 0x664250 ; VA=00664238
c3_at 0x321d, 3, lea edx, [byte ebp - 0xc] ; VA=0066423A
c3_at 0x3220, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066423D
c3_at 0x3222, 5, call near 0x7b40c4 ; VA=0066423F
c3_at 0x3227, 3, mov eax, dword [byte ebp - 0xc] ; VA=00664244
c3_at 0x322a, 2, mov dword [esi], eax ; VA=00664247
c3_at 0x322c, 3, mov eax, dword [byte ebp - 4] ; VA=00664249
c3_at 0x322f, 2, mov dword [edi], eax ; VA=0066424C
c3_at 0x3231, 2, jmp short 0x664258 ; VA=0066424E
c3_at 0x3233, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664250
c3_at 0x3235, 2, mov dword [esi], eax ; VA=00664252
c3_at 0x3237, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664254
c3_at 0x3239, 2, mov dword [edi], eax ; VA=00664256
c3_at 0x323b, 1, pop edi ; VA=00664258
c3_at 0x323c, 1, pop esi ; VA=00664259
c3_at 0x323d, 1, pop ebx ; VA=0066425A
c3_at 0x323e, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0066425B
c3_at 0x3240, 1, pop ebp ; VA=0066425D
c3_at 0x3241, 3, ret 0xc ; VA=0066425E
    D7_linker_align 3
c3_at 0x3247, 1, push ebp ; VA=00664264
c3_at 0x3248, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664265
c3_at 0x324a, 3, add esp, strict byte -0xc ; VA=00664267
c3_at 0x324d, 1, push ebx ; VA=0066426A
c3_at 0x324e, 1, push esi ; VA=0066426B
c3_at 0x324f, 1, push edi ; VA=0066426C
c3_at 0x3250, 3, mov edi, dword [byte ebp + 0x10] ; VA=0066426D
c3_at 0x3253, 3, mov esi, dword [byte ebp + 0xc] ; VA=00664270
c3_at 0x3256, 5, call near 0x705944 ; VA=00664273
c3_at 0x325b, 3, mov edx, dword [byte ebp + 8] ; VA=00664278
c3_at 0x325e, 5, call near 0x7060d8 ; VA=0066427B
c3_at 0x3263, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664280
c3_at 0x3265, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664282
c3_at 0x3267, 2, je short 0x66429c ; VA=00664284
c3_at 0x3269, 3, lea edx, [byte ebp - 0xc] ; VA=00664286
c3_at 0x326c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00664289
c3_at 0x326e, 5, call near 0x7b4218 ; VA=0066428B
c3_at 0x3273, 3, mov eax, dword [byte ebp - 0xc] ; VA=00664290
c3_at 0x3276, 2, mov dword [esi], eax ; VA=00664293
c3_at 0x3278, 3, mov eax, dword [byte ebp - 4] ; VA=00664295
c3_at 0x327b, 2, mov dword [edi], eax ; VA=00664298
c3_at 0x327d, 2, jmp short 0x6642a4 ; VA=0066429A
c3_at 0x327f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066429C
c3_at 0x3281, 2, mov dword [esi], eax ; VA=0066429E
c3_at 0x3283, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006642A0
c3_at 0x3285, 2, mov dword [edi], eax ; VA=006642A2
c3_at 0x3287, 1, pop edi ; VA=006642A4
c3_at 0x3288, 1, pop esi ; VA=006642A5
c3_at 0x3289, 1, pop ebx ; VA=006642A6
c3_at 0x328a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006642A7
c3_at 0x328c, 1, pop ebp ; VA=006642A9
c3_at 0x328d, 3, ret 0xc ; VA=006642AA
    D7_linker_align 3
c3_at 0x3293, 1, push ebp ; VA=006642B0
c3_at 0x3294, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006642B1
c3_at 0x3296, 3, add esp, strict byte -0xc ; VA=006642B3
c3_at 0x3299, 1, push ebx ; VA=006642B6
c3_at 0x329a, 1, push esi ; VA=006642B7
c3_at 0x329b, 1, push edi ; VA=006642B8
c3_at 0x329c, 3, mov edi, dword [byte ebp + 0x10] ; VA=006642B9
c3_at 0x329f, 3, mov esi, dword [byte ebp + 0xc] ; VA=006642BC
c3_at 0x32a2, 5, call near 0x705944 ; VA=006642BF
c3_at 0x32a7, 3, mov edx, dword [byte ebp + 8] ; VA=006642C4
c3_at 0x32aa, 5, call near 0x7060d8 ; VA=006642C7
c3_at 0x32af, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006642CC
c3_at 0x32b1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006642CE
c3_at 0x32b3, 2, je short 0x6642e8 ; VA=006642D0
c3_at 0x32b5, 3, lea edx, [byte ebp - 0xc] ; VA=006642D2
c3_at 0x32b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006642D5
c3_at 0x32ba, 5, call near 0x7b436c ; VA=006642D7
c3_at 0x32bf, 3, mov eax, dword [byte ebp - 0xc] ; VA=006642DC
c3_at 0x32c2, 2, mov dword [esi], eax ; VA=006642DF
c3_at 0x32c4, 3, mov eax, dword [byte ebp - 4] ; VA=006642E1
c3_at 0x32c7, 2, mov dword [edi], eax ; VA=006642E4
c3_at 0x32c9, 2, jmp short 0x6642f0 ; VA=006642E6
c3_at 0x32cb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006642E8
c3_at 0x32cd, 2, mov dword [esi], eax ; VA=006642EA
c3_at 0x32cf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006642EC
c3_at 0x32d1, 2, mov dword [edi], eax ; VA=006642EE
c3_at 0x32d3, 1, pop edi ; VA=006642F0
c3_at 0x32d4, 1, pop esi ; VA=006642F1
c3_at 0x32d5, 1, pop ebx ; VA=006642F2
c3_at 0x32d6, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006642F3
c3_at 0x32d8, 1, pop ebp ; VA=006642F5
c3_at 0x32d9, 3, ret 0xc ; VA=006642F6
    D7_linker_align 3
c3_at 0x32df, 1, push ebp ; VA=006642FC
c3_at 0x32e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006642FD
c3_at 0x32e2, 3, add esp, strict byte -0xc ; VA=006642FF
c3_at 0x32e5, 1, push ebx ; VA=00664302
c3_at 0x32e6, 1, push esi ; VA=00664303
c3_at 0x32e7, 1, push edi ; VA=00664304
c3_at 0x32e8, 3, mov edi, dword [byte ebp + 0x10] ; VA=00664305
c3_at 0x32eb, 3, mov esi, dword [byte ebp + 0xc] ; VA=00664308
c3_at 0x32ee, 5, call near 0x705944 ; VA=0066430B
c3_at 0x32f3, 3, mov edx, dword [byte ebp + 8] ; VA=00664310
c3_at 0x32f6, 5, call near 0x7060d8 ; VA=00664313
c3_at 0x32fb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664318
c3_at 0x32fd, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066431A
c3_at 0x32ff, 2, je short 0x664334 ; VA=0066431C
c3_at 0x3301, 3, lea edx, [byte ebp - 0xc] ; VA=0066431E
c3_at 0x3304, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00664321
c3_at 0x3306, 5, call near 0x7b4414 ; VA=00664323
c3_at 0x330b, 3, mov eax, dword [byte ebp - 0xc] ; VA=00664328
c3_at 0x330e, 2, mov dword [esi], eax ; VA=0066432B
c3_at 0x3310, 3, mov eax, dword [byte ebp - 4] ; VA=0066432D
c3_at 0x3313, 2, mov dword [edi], eax ; VA=00664330
c3_at 0x3315, 2, jmp short 0x66433c ; VA=00664332
c3_at 0x3317, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664334
c3_at 0x3319, 2, mov dword [esi], eax ; VA=00664336
c3_at 0x331b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664338
c3_at 0x331d, 2, mov dword [edi], eax ; VA=0066433A
c3_at 0x331f, 1, pop edi ; VA=0066433C
c3_at 0x3320, 1, pop esi ; VA=0066433D
c3_at 0x3321, 1, pop ebx ; VA=0066433E
c3_at 0x3322, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0066433F
c3_at 0x3324, 1, pop ebp ; VA=00664341
c3_at 0x3325, 3, ret 0xc ; VA=00664342
    D7_linker_align 3
c3_at 0x332b, 1, push ebp ; VA=00664348
c3_at 0x332c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664349
c3_at 0x332e, 1, push ebx ; VA=0066434B
c3_at 0x332f, 5, call near 0x705944 ; VA=0066434C
c3_at 0x3334, 3, mov edx, dword [byte ebp + 8] ; VA=00664351
c3_at 0x3337, 5, call near 0x7060d8 ; VA=00664354
c3_at 0x333c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664359
c3_at 0x333e, 5, call near 0x705944 ; VA=0066435B
c3_at 0x3343, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664360
c3_at 0x3346, 5, call near 0x7060d8 ; VA=00664363
c3_at 0x334b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664368
c3_at 0x334d, 2, je short 0x66437b ; VA=0066436A
c3_at 0x334f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066436C
c3_at 0x3351, 2, je short 0x66437b ; VA=0066436E
c3_at 0x3353, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00664370
c3_at 0x3355, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00664372
c3_at 0x3357, 5, call near 0x7b493c ; VA=00664374
c3_at 0x335c, 2, jmp short 0x66437d ; VA=00664379
c3_at 0x335e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066437B
c3_at 0x3360, 1, pop ebx ; VA=0066437D
c3_at 0x3361, 1, pop ebp ; VA=0066437E
c3_at 0x3362, 3, ret 8 ; VA=0066437F
    D7_linker_align 2
c3_at 0x3367, 1, push ebp ; VA=00664384
c3_at 0x3368, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664385
c3_at 0x336a, 5, call near 0x705944 ; VA=00664387
c3_at 0x336f, 3, mov edx, dword [byte ebp + 8] ; VA=0066438C
c3_at 0x3372, 5, call near 0x7060d8 ; VA=0066438F
c3_at 0x3377, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664394
c3_at 0x3379, 2, je short 0x6643a5 ; VA=00664396
c3_at 0x337b, 3, push dword [byte ebp + 0xc] ; VA=00664398
c3_at 0x337e, 3, mov dl, byte [byte ebp + 0x10] ; VA=0066439B
c3_at 0x3381, 5, call near 0x7b26f4 ; VA=0066439E
c3_at 0x3386, 2, jmp short 0x6643a7 ; VA=006643A3
c3_at 0x3388, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006643A5
c3_at 0x338a, 1, pop ebp ; VA=006643A7
c3_at 0x338b, 3, ret 0xc ; VA=006643A8
    D7_linker_align 1
c3_at 0x338f, 1, push ebp ; VA=006643AC
c3_at 0x3390, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006643AD
c3_at 0x3392, 5, call near 0x705944 ; VA=006643AF
c3_at 0x3397, 3, mov edx, dword [byte ebp + 8] ; VA=006643B4
c3_at 0x339a, 5, call near 0x7060d8 ; VA=006643B7
c3_at 0x339f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006643BC
c3_at 0x33a1, 2, je short 0x6643cd ; VA=006643BE
c3_at 0x33a3, 3, push dword [byte ebp + 0xc] ; VA=006643C0
c3_at 0x33a6, 3, mov dl, byte [byte ebp + 0x10] ; VA=006643C3
c3_at 0x33a9, 5, call near 0x7b274c ; VA=006643C6
c3_at 0x33ae, 2, jmp short 0x6643cf ; VA=006643CB
c3_at 0x33b0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006643CD
c3_at 0x33b2, 1, pop ebp ; VA=006643CF
c3_at 0x33b3, 3, ret 0xc ; VA=006643D0
    D7_linker_align 1
c3_at 0x33b7, 1, push ebp ; VA=006643D4
c3_at 0x33b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006643D5
c3_at 0x33ba, 5, call near 0x705944 ; VA=006643D7
c3_at 0x33bf, 3, mov edx, dword [byte ebp + 8] ; VA=006643DC
c3_at 0x33c2, 5, call near 0x7060d8 ; VA=006643DF
c3_at 0x33c7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006643E4
c3_at 0x33c9, 2, je short 0x6643f5 ; VA=006643E6
c3_at 0x33cb, 3, push dword [byte ebp + 0xc] ; VA=006643E8
c3_at 0x33ce, 3, mov dl, byte [byte ebp + 0x10] ; VA=006643EB
c3_at 0x33d1, 5, call near 0x7b27a4 ; VA=006643EE
c3_at 0x33d6, 2, jmp short 0x6643f8 ; VA=006643F3
c3_at 0x33d8, 3, or eax, strict byte 0xffffffff ; VA=006643F5
c3_at 0x33db, 1, pop ebp ; VA=006643F8
c3_at 0x33dc, 3, ret 0xc ; VA=006643F9
c3_at 0x33df, 1, push ebp ; VA=006643FC
c3_at 0x33e0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006643FD
c3_at 0x33e2, 5, call near 0x705944 ; VA=006643FF
c3_at 0x33e7, 3, mov edx, dword [byte ebp + 8] ; VA=00664404
c3_at 0x33ea, 5, call near 0x7060d8 ; VA=00664407
c3_at 0x33ef, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066440C
c3_at 0x33f1, 2, je short 0x66441d ; VA=0066440E
c3_at 0x33f3, 3, push dword [byte ebp + 0xc] ; VA=00664410
c3_at 0x33f6, 3, mov dl, byte [byte ebp + 0x10] ; VA=00664413
c3_at 0x33f9, 5, call near 0x7b2824 ; VA=00664416
c3_at 0x33fe, 2, jmp short 0x664420 ; VA=0066441B
c3_at 0x3400, 3, or eax, strict byte 0xffffffff ; VA=0066441D
c3_at 0x3403, 1, pop ebp ; VA=00664420
c3_at 0x3404, 3, ret 0xc ; VA=00664421
c3_at 0x3407, 1, push ebp ; VA=00664424
c3_at 0x3408, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664425
c3_at 0x340a, 5, call near 0x705944 ; VA=00664427
c3_at 0x340f, 3, mov edx, dword [byte ebp + 8] ; VA=0066442C
c3_at 0x3412, 5, call near 0x7060d8 ; VA=0066442F
c3_at 0x3417, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664434
c3_at 0x3419, 2, je short 0x664442 ; VA=00664436
c3_at 0x341b, 3, push dword [byte ebp + 0xc] ; VA=00664438
c3_at 0x341e, 5, call near 0x7b28a4 ; VA=0066443B
c3_at 0x3423, 2, jmp short 0x664445 ; VA=00664440
c3_at 0x3425, 3, or eax, strict byte 0xffffffff ; VA=00664442
c3_at 0x3428, 1, pop ebp ; VA=00664445
c3_at 0x3429, 3, ret 8 ; VA=00664446
    D7_linker_align 3
c3_at 0x342f, 1, push ebp ; VA=0066444C
c3_at 0x3430, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066444D
c3_at 0x3432, 5, call near 0x705944 ; VA=0066444F
c3_at 0x3437, 3, mov edx, dword [byte ebp + 8] ; VA=00664454
c3_at 0x343a, 5, call near 0x7060d8 ; VA=00664457
c3_at 0x343f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066445C
c3_at 0x3441, 2, je short 0x66446a ; VA=0066445E
c3_at 0x3443, 3, push dword [byte ebp + 0xc] ; VA=00664460
c3_at 0x3446, 5, call near 0x7b2910 ; VA=00664463
c3_at 0x344b, 2, jmp short 0x66446d ; VA=00664468
c3_at 0x344d, 3, or eax, strict byte 0xffffffff ; VA=0066446A
c3_at 0x3450, 1, pop ebp ; VA=0066446D
c3_at 0x3451, 3, ret 8 ; VA=0066446E
    D7_linker_align 3
c3_at 0x3457, 1, push ebp ; VA=00664474
c3_at 0x3458, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664475
c3_at 0x345a, 5, call near 0x705944 ; VA=00664477
c3_at 0x345f, 3, mov edx, dword [byte ebp + 8] ; VA=0066447C
c3_at 0x3462, 5, call near 0x7060d8 ; VA=0066447F
c3_at 0x3467, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664484
c3_at 0x3469, 2, je short 0x664492 ; VA=00664486
c3_at 0x346b, 3, push dword [byte ebp + 0xc] ; VA=00664488
c3_at 0x346e, 5, call near 0x7b297c ; VA=0066448B
c3_at 0x3473, 2, jmp short 0x664494 ; VA=00664490
c3_at 0x3475, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664492
c3_at 0x3477, 1, pop ebp ; VA=00664494
c3_at 0x3478, 3, ret 8 ; VA=00664495
c3_at 0x347b, 1, push ebp ; VA=00664498
c3_at 0x347c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664499
c3_at 0x347e, 5, call near 0x705944 ; VA=0066449B
c3_at 0x3483, 3, mov edx, dword [byte ebp + 8] ; VA=006644A0
c3_at 0x3486, 5, call near 0x7060d8 ; VA=006644A3
c3_at 0x348b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006644A8
c3_at 0x348d, 2, je short 0x6644b6 ; VA=006644AA
c3_at 0x348f, 3, push dword [byte ebp + 0xc] ; VA=006644AC
c3_at 0x3492, 5, call near 0x7b29c0 ; VA=006644AF
c3_at 0x3497, 2, jmp short 0x6644b8 ; VA=006644B4
c3_at 0x3499, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006644B6
c3_at 0x349b, 1, pop ebp ; VA=006644B8
c3_at 0x349c, 3, ret 8 ; VA=006644B9
c3_at 0x349f, 1, push ebp ; VA=006644BC
c3_at 0x34a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006644BD
c3_at 0x34a2, 5, call near 0x705944 ; VA=006644BF
c3_at 0x34a7, 3, mov edx, dword [byte ebp + 8] ; VA=006644C4
c3_at 0x34aa, 5, call near 0x7060d8 ; VA=006644C7
c3_at 0x34af, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006644CC
c3_at 0x34b1, 2, je short 0x6644dd ; VA=006644CE
c3_at 0x34b3, 3, push dword [byte ebp + 0xc] ; VA=006644D0
c3_at 0x34b6, 3, mov dl, byte [byte ebp + 0x10] ; VA=006644D3
c3_at 0x34b9, 5, call near 0x7b2a04 ; VA=006644D6
c3_at 0x34be, 2, jmp short 0x6644df ; VA=006644DB
c3_at 0x34c0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006644DD
c3_at 0x34c2, 1, pop ebp ; VA=006644DF
c3_at 0x34c3, 3, ret 0xc ; VA=006644E0
    D7_linker_align 1
c3_at 0x34c7, 1, push ebp ; VA=006644E4
c3_at 0x34c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006644E5
c3_at 0x34ca, 5, call near 0x705944 ; VA=006644E7
c3_at 0x34cf, 3, mov edx, dword [byte ebp + 8] ; VA=006644EC
c3_at 0x34d2, 5, call near 0x7060d8 ; VA=006644EF
c3_at 0x34d7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006644F4
c3_at 0x34d9, 2, je short 0x664505 ; VA=006644F6
c3_at 0x34db, 3, push dword [byte ebp + 0xc] ; VA=006644F8
c3_at 0x34de, 3, mov dl, byte [byte ebp + 0x10] ; VA=006644FB
c3_at 0x34e1, 5, call near 0x7b2a5c ; VA=006644FE
c3_at 0x34e6, 2, jmp short 0x664507 ; VA=00664503
c3_at 0x34e8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664505
c3_at 0x34ea, 1, pop ebp ; VA=00664507
c3_at 0x34eb, 3, ret 0xc ; VA=00664508
    D7_linker_align 1
c3_at 0x34ef, 1, push ebp ; VA=0066450C
c3_at 0x34f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066450D
c3_at 0x34f2, 5, call near 0x705944 ; VA=0066450F
c3_at 0x34f7, 3, mov edx, dword [byte ebp + 8] ; VA=00664514
c3_at 0x34fa, 5, call near 0x7060d8 ; VA=00664517
c3_at 0x34ff, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066451C
c3_at 0x3501, 2, je short 0x66452a ; VA=0066451E
c3_at 0x3503, 3, push dword [byte ebp + 0xc] ; VA=00664520
c3_at 0x3506, 5, call near 0x7b2ab4 ; VA=00664523
c3_at 0x350b, 2, jmp short 0x66452d ; VA=00664528
c3_at 0x350d, 3, or eax, strict byte 0xffffffff ; VA=0066452A
c3_at 0x3510, 1, pop ebp ; VA=0066452D
c3_at 0x3511, 3, ret 8 ; VA=0066452E
    D7_linker_align 3
c3_at 0x3517, 1, push ebp ; VA=00664534
c3_at 0x3518, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664535
c3_at 0x351a, 1, push ebx ; VA=00664537
c3_at 0x351b, 1, push esi ; VA=00664538
c3_at 0x351c, 5, call near 0x705944 ; VA=00664539
c3_at 0x3521, 3, mov edx, dword [byte ebp + 8] ; VA=0066453E
c3_at 0x3524, 5, call near 0x7060d8 ; VA=00664541
c3_at 0x3529, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664546
c3_at 0x352b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664548
c3_at 0x352d, 2, je short 0x664573 ; VA=0066454A
c3_at 0x352f, 4, cmp byte [byte ebp + 0xc], strict byte 1 ; VA=0066454C
c3_at 0x3533, 2, jne short 0x664563 ; VA=00664550
c3_at 0x3535, 3, mov esi, dword [byte ebx + 0x14] ; VA=00664552
c3_at 0x3538, 3, mov al, byte [byte esi + 0x3a] ; VA=00664555
c3_at 0x353b, 6, or al, byte [dword 0x66457c] ; VA=00664558
c3_at 0x3541, 3, mov byte [byte esi + 0x3a], al ; VA=0066455E
c3_at 0x3544, 2, jmp short 0x664573 ; VA=00664561
c3_at 0x3546, 3, mov esi, dword [byte ebx + 0x14] ; VA=00664563
c3_at 0x3549, 5, mov al, byte [dword 0x66457c] ; VA=00664566
c3_at 0x354e, 2, not eax ; VA=0066456B
c3_at 0x3550, 3, and al, byte [byte esi + 0x3a] ; VA=0066456D
c3_at 0x3553, 3, mov byte [byte esi + 0x3a], al ; VA=00664570
c3_at 0x3556, 1, pop esi ; VA=00664573
c3_at 0x3557, 1, pop ebx ; VA=00664574
c3_at 0x3558, 1, pop ebp ; VA=00664575
c3_at 0x3559, 3, ret 8 ; VA=00664576
    db 0x0, 0x0, 0x0 ; trailer@00664579.SetGroupHDefragHoleMode
    db 0x4 ; literal@0066457c.SetGroupHDefragHoleMode
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00664534 before SetGroupVDefragHoleMode
c3_at 0x3563, 1, push ebp ; VA=00664580
c3_at 0x3564, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664581
c3_at 0x3566, 1, push ebx ; VA=00664583
c3_at 0x3567, 1, push esi ; VA=00664584
c3_at 0x3568, 5, call near 0x705944 ; VA=00664585
c3_at 0x356d, 3, mov edx, dword [byte ebp + 8] ; VA=0066458A
c3_at 0x3570, 5, call near 0x7060d8 ; VA=0066458D
c3_at 0x3575, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664592
c3_at 0x3577, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664594
c3_at 0x3579, 2, je short 0x6645bf ; VA=00664596
c3_at 0x357b, 4, cmp byte [byte ebp + 0xc], strict byte 1 ; VA=00664598
c3_at 0x357f, 2, jne short 0x6645af ; VA=0066459C
c3_at 0x3581, 3, mov esi, dword [byte ebx + 0x14] ; VA=0066459E
c3_at 0x3584, 3, mov al, byte [byte esi + 0x3a] ; VA=006645A1
c3_at 0x3587, 6, or al, byte [dword 0x6645c8] ; VA=006645A4
c3_at 0x358d, 3, mov byte [byte esi + 0x3a], al ; VA=006645AA
c3_at 0x3590, 2, jmp short 0x6645bf ; VA=006645AD
c3_at 0x3592, 3, mov esi, dword [byte ebx + 0x14] ; VA=006645AF
c3_at 0x3595, 5, mov al, byte [dword 0x6645c8] ; VA=006645B2
c3_at 0x359a, 2, not eax ; VA=006645B7
c3_at 0x359c, 3, and al, byte [byte esi + 0x3a] ; VA=006645B9
c3_at 0x359f, 3, mov byte [byte esi + 0x3a], al ; VA=006645BC
c3_at 0x35a2, 1, pop esi ; VA=006645BF
c3_at 0x35a3, 1, pop ebx ; VA=006645C0
c3_at 0x35a4, 1, pop ebp ; VA=006645C1
c3_at 0x35a5, 3, ret 8 ; VA=006645C2
    db 0x0, 0x0, 0x0 ; trailer@006645c5.SetGroupVDefragHoleMode
    db 0x1 ; literal@006645c8.SetGroupVDefragHoleMode
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00664580 before SetGroupHDefragBalanceMode
c3_at 0x35af, 1, push ebp ; VA=006645CC
c3_at 0x35b0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006645CD
c3_at 0x35b2, 1, push ebx ; VA=006645CF
c3_at 0x35b3, 1, push esi ; VA=006645D0
c3_at 0x35b4, 5, call near 0x705944 ; VA=006645D1
c3_at 0x35b9, 3, mov edx, dword [byte ebp + 8] ; VA=006645D6
c3_at 0x35bc, 5, call near 0x7060d8 ; VA=006645D9
c3_at 0x35c1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006645DE
c3_at 0x35c3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006645E0
c3_at 0x35c5, 2, je short 0x66460b ; VA=006645E2
c3_at 0x35c7, 4, cmp byte [byte ebp + 0xc], strict byte 1 ; VA=006645E4
c3_at 0x35cb, 2, jne short 0x6645fb ; VA=006645E8
c3_at 0x35cd, 3, mov esi, dword [byte ebx + 0x14] ; VA=006645EA
c3_at 0x35d0, 3, mov al, byte [byte esi + 0x3a] ; VA=006645ED
c3_at 0x35d3, 6, or al, byte [dword 0x664614] ; VA=006645F0
c3_at 0x35d9, 3, mov byte [byte esi + 0x3a], al ; VA=006645F6
c3_at 0x35dc, 2, jmp short 0x66460b ; VA=006645F9
c3_at 0x35de, 3, mov esi, dword [byte ebx + 0x14] ; VA=006645FB
c3_at 0x35e1, 5, mov al, byte [dword 0x664614] ; VA=006645FE
c3_at 0x35e6, 2, not eax ; VA=00664603
c3_at 0x35e8, 3, and al, byte [byte esi + 0x3a] ; VA=00664605
c3_at 0x35eb, 3, mov byte [byte esi + 0x3a], al ; VA=00664608
c3_at 0x35ee, 1, pop esi ; VA=0066460B
c3_at 0x35ef, 1, pop ebx ; VA=0066460C
c3_at 0x35f0, 1, pop ebp ; VA=0066460D
c3_at 0x35f1, 3, ret 8 ; VA=0066460E
    db 0x0, 0x0, 0x0 ; trailer@00664611.SetGroupHDefragBalanceMode
    db 0x8 ; literal@00664614.SetGroupHDefragBalanceMode
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006645CC before SetGroupVDefragBalanceMode
c3_at 0x35fb, 1, push ebp ; VA=00664618
c3_at 0x35fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664619
c3_at 0x35fe, 1, push ebx ; VA=0066461B
c3_at 0x35ff, 1, push esi ; VA=0066461C
c3_at 0x3600, 5, call near 0x705944 ; VA=0066461D
c3_at 0x3605, 3, mov edx, dword [byte ebp + 8] ; VA=00664622
c3_at 0x3608, 5, call near 0x7060d8 ; VA=00664625
c3_at 0x360d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066462A
c3_at 0x360f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066462C
c3_at 0x3611, 2, je short 0x664657 ; VA=0066462E
c3_at 0x3613, 4, cmp byte [byte ebp + 0xc], strict byte 1 ; VA=00664630
c3_at 0x3617, 2, jne short 0x664647 ; VA=00664634
c3_at 0x3619, 3, mov esi, dword [byte ebx + 0x14] ; VA=00664636
c3_at 0x361c, 3, mov al, byte [byte esi + 0x3a] ; VA=00664639
c3_at 0x361f, 6, or al, byte [dword 0x664660] ; VA=0066463C
c3_at 0x3625, 3, mov byte [byte esi + 0x3a], al ; VA=00664642
c3_at 0x3628, 2, jmp short 0x664657 ; VA=00664645
c3_at 0x362a, 3, mov esi, dword [byte ebx + 0x14] ; VA=00664647
c3_at 0x362d, 5, mov al, byte [dword 0x664660] ; VA=0066464A
c3_at 0x3632, 2, not eax ; VA=0066464F
c3_at 0x3634, 3, and al, byte [byte esi + 0x3a] ; VA=00664651
c3_at 0x3637, 3, mov byte [byte esi + 0x3a], al ; VA=00664654
c3_at 0x363a, 1, pop esi ; VA=00664657
c3_at 0x363b, 1, pop ebx ; VA=00664658
c3_at 0x363c, 1, pop ebp ; VA=00664659
c3_at 0x363d, 3, ret 8 ; VA=0066465A
    db 0x0, 0x0, 0x0 ; trailer@0066465d.SetGroupVDefragBalanceMode
    db 0x2 ; literal@00664660.SetGroupVDefragBalanceMode
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00664618 before GetGroupDefragHoleModes
c3_at 0x3647, 1, push ebp ; VA=00664664
c3_at 0x3648, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664665
c3_at 0x364a, 1, push ebx ; VA=00664667
c3_at 0x364b, 1, push esi ; VA=00664668
c3_at 0x364c, 3, mov esi, dword [byte ebp + 0x10] ; VA=00664669
c3_at 0x364f, 3, mov ebx, dword [byte ebp + 0xc] ; VA=0066466C
c3_at 0x3652, 5, call near 0x705944 ; VA=0066466F
c3_at 0x3657, 3, mov edx, dword [byte ebp + 8] ; VA=00664674
c3_at 0x365a, 5, call near 0x7060d8 ; VA=00664677
c3_at 0x365f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066467C
c3_at 0x3661, 2, je short 0x66469a ; VA=0066467E
c3_at 0x3663, 3, mov edx, dword [byte eax + 0x14] ; VA=00664680
c3_at 0x3666, 4, test byte [byte edx + 0x3a], strict byte 4 ; VA=00664683
c3_at 0x366a, 3, setne dl ; VA=00664687
c3_at 0x366d, 2, mov byte [ebx], dl ; VA=0066468A
c3_at 0x366f, 3, mov eax, dword [byte eax + 0x14] ; VA=0066468C
c3_at 0x3672, 4, test byte [byte eax + 0x3a], strict byte 1 ; VA=0066468F
c3_at 0x3676, 3, setne al ; VA=00664693
c3_at 0x3679, 2, mov byte [esi], al ; VA=00664696
c3_at 0x367b, 2, jmp short 0x6646a0 ; VA=00664698
c3_at 0x367d, 3, mov byte [ebx], strict byte 0 ; VA=0066469A
c3_at 0x3680, 3, mov byte [esi], strict byte 0 ; VA=0066469D
c3_at 0x3683, 1, pop esi ; VA=006646A0
c3_at 0x3684, 1, pop ebx ; VA=006646A1
c3_at 0x3685, 1, pop ebp ; VA=006646A2
c3_at 0x3686, 3, ret 0xc ; VA=006646A3
    D7_linker_align 2
c3_at 0x368b, 1, push ebp ; VA=006646A8
c3_at 0x368c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006646A9
c3_at 0x368e, 1, push ebx ; VA=006646AB
c3_at 0x368f, 1, push esi ; VA=006646AC
c3_at 0x3690, 3, mov esi, dword [byte ebp + 0x10] ; VA=006646AD
c3_at 0x3693, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006646B0
c3_at 0x3696, 5, call near 0x705944 ; VA=006646B3
c3_at 0x369b, 3, mov edx, dword [byte ebp + 8] ; VA=006646B8
c3_at 0x369e, 5, call near 0x7060d8 ; VA=006646BB
c3_at 0x36a3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006646C0
c3_at 0x36a5, 2, je short 0x6646de ; VA=006646C2
c3_at 0x36a7, 3, mov edx, dword [byte eax + 0x14] ; VA=006646C4
c3_at 0x36aa, 4, test byte [byte edx + 0x3a], strict byte 8 ; VA=006646C7
c3_at 0x36ae, 3, setne dl ; VA=006646CB
c3_at 0x36b1, 2, mov byte [ebx], dl ; VA=006646CE
c3_at 0x36b3, 3, mov eax, dword [byte eax + 0x14] ; VA=006646D0
c3_at 0x36b6, 4, test byte [byte eax + 0x3a], strict byte 2 ; VA=006646D3
c3_at 0x36ba, 3, setne al ; VA=006646D7
c3_at 0x36bd, 2, mov byte [esi], al ; VA=006646DA
c3_at 0x36bf, 2, jmp short 0x6646e4 ; VA=006646DC
c3_at 0x36c1, 3, mov byte [ebx], strict byte 0 ; VA=006646DE
c3_at 0x36c4, 3, mov byte [esi], strict byte 0 ; VA=006646E1
c3_at 0x36c7, 1, pop esi ; VA=006646E4
c3_at 0x36c8, 1, pop ebx ; VA=006646E5
c3_at 0x36c9, 1, pop ebp ; VA=006646E6
c3_at 0x36ca, 3, ret 0xc ; VA=006646E7
    D7_linker_align 2
c3_at 0x36cf, 1, push ebp ; VA=006646EC
c3_at 0x36d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006646ED
c3_at 0x36d2, 5, call near 0x705944 ; VA=006646EF
c3_at 0x36d7, 3, mov edx, dword [byte ebp + 8] ; VA=006646F4
c3_at 0x36da, 5, call near 0x7060d8 ; VA=006646F7
c3_at 0x36df, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006646FC
c3_at 0x36e1, 2, je short 0x66470a ; VA=006646FE
c3_at 0x36e3, 3, mov eax, dword [byte eax + 0x14] ; VA=00664700
c3_at 0x36e6, 5, call near 0x7c2dbc ; VA=00664703
c3_at 0x36eb, 2, jmp short 0x66470c ; VA=00664708
c3_at 0x36ed, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066470A
c3_at 0x36ef, 1, pop ebp ; VA=0066470C
c3_at 0x36f0, 3, ret 4 ; VA=0066470D
c3_at 0x36f3, 1, push ebp ; VA=00664710
c3_at 0x36f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664711
c3_at 0x36f6, 5, call near 0x705944 ; VA=00664713
c3_at 0x36fb, 3, mov edx, dword [byte ebp + 8] ; VA=00664718
c3_at 0x36fe, 5, call near 0x7060d8 ; VA=0066471B
c3_at 0x3703, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664720
c3_at 0x3705, 2, je short 0x66472e ; VA=00664722
c3_at 0x3707, 3, mov eax, dword [byte eax + 0x14] ; VA=00664724
c3_at 0x370a, 5, call near 0x7c2ebc ; VA=00664727
c3_at 0x370f, 2, jmp short 0x664730 ; VA=0066472C
c3_at 0x3711, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066472E
c3_at 0x3713, 1, pop ebp ; VA=00664730
c3_at 0x3714, 3, ret 4 ; VA=00664731
c3_at 0x3717, 1, push ebp ; VA=00664734
c3_at 0x3718, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664735
c3_at 0x371a, 5, call near 0x705944 ; VA=00664737
c3_at 0x371f, 3, mov edx, dword [byte ebp + 8] ; VA=0066473C
c3_at 0x3722, 5, call near 0x7060d8 ; VA=0066473F
c3_at 0x3727, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664744
c3_at 0x3729, 2, je short 0x664752 ; VA=00664746
c3_at 0x372b, 3, mov eax, dword [byte eax + 0x14] ; VA=00664748
c3_at 0x372e, 5, call near 0x7c2fbc ; VA=0066474B
c3_at 0x3733, 2, jmp short 0x664754 ; VA=00664750
c3_at 0x3735, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664752
c3_at 0x3737, 1, pop ebp ; VA=00664754
c3_at 0x3738, 3, ret 4 ; VA=00664755
c3_at 0x373b, 1, push ebp ; VA=00664758
c3_at 0x373c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664759
c3_at 0x373e, 5, call near 0x705944 ; VA=0066475B
c3_at 0x3743, 3, mov edx, dword [byte ebp + 8] ; VA=00664760
c3_at 0x3746, 5, call near 0x7060d8 ; VA=00664763
c3_at 0x374b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664768
c3_at 0x374d, 2, je short 0x664776 ; VA=0066476A
c3_at 0x374f, 3, mov eax, dword [byte eax + 0x14] ; VA=0066476C
c3_at 0x3752, 5, call near 0x7c2fe0 ; VA=0066476F
c3_at 0x3757, 2, jmp short 0x664778 ; VA=00664774
c3_at 0x3759, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664776
c3_at 0x375b, 1, pop ebp ; VA=00664778
c3_at 0x375c, 3, ret 4 ; VA=00664779
c3_at 0x375f, 1, push ebp ; VA=0066477C
c3_at 0x3760, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066477D
c3_at 0x3762, 3, add esp, strict byte -0xc ; VA=0066477F
c3_at 0x3765, 1, push ebx ; VA=00664782
c3_at 0x3766, 1, push esi ; VA=00664783
c3_at 0x3767, 1, push edi ; VA=00664784
c3_at 0x3768, 3, mov edi, dword [byte ebp + 0x14] ; VA=00664785
c3_at 0x376b, 5, call near 0x705944 ; VA=00664788
c3_at 0x3770, 3, mov edx, dword [byte ebp + 8] ; VA=0066478D
c3_at 0x3773, 5, call near 0x7060d8 ; VA=00664790
c3_at 0x3778, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664795
c3_at 0x377a, 5, call near 0x705944 ; VA=00664797
c3_at 0x377f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0066479C
c3_at 0x3782, 5, call near 0x7060d8 ; VA=0066479F
c3_at 0x3787, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006647A4
c3_at 0x3789, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006647A6
c3_at 0x378b, 2, je short 0x6647cc ; VA=006647A8
c3_at 0x378d, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006647AA
c3_at 0x378f, 2, je short 0x6647cc ; VA=006647AC
c3_at 0x3791, 3, push dword [byte ebp + 0x10] ; VA=006647AE
c3_at 0x3794, 3, lea ecx, [byte ebp - 0xc] ; VA=006647B1
c3_at 0x3797, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006647B4
c3_at 0x3799, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006647B6
c3_at 0x379b, 5, call near 0x7b4788 ; VA=006647B8
c3_at 0x37a0, 3, mov eax, dword [byte ebp - 0xc] ; VA=006647BD
c3_at 0x37a3, 2, mov dword [edi], eax ; VA=006647C0
c3_at 0x37a5, 3, mov eax, dword [byte ebp + 0x18] ; VA=006647C2
c3_at 0x37a8, 3, mov edx, dword [byte ebp - 4] ; VA=006647C5
c3_at 0x37ab, 2, mov dword [eax], edx ; VA=006647C8
c3_at 0x37ad, 2, jmp short 0x6647d7 ; VA=006647CA
c3_at 0x37af, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006647CC
c3_at 0x37b1, 2, mov dword [edi], eax ; VA=006647CE
c3_at 0x37b3, 3, mov eax, dword [byte ebp + 0x18] ; VA=006647D0
c3_at 0x37b6, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006647D3
c3_at 0x37b8, 2, mov dword [eax], edx ; VA=006647D5
c3_at 0x37ba, 1, pop edi ; VA=006647D7
c3_at 0x37bb, 1, pop esi ; VA=006647D8
c3_at 0x37bc, 1, pop ebx ; VA=006647D9
c3_at 0x37bd, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006647DA
c3_at 0x37bf, 1, pop ebp ; VA=006647DC
c3_at 0x37c0, 3, ret 0x14 ; VA=006647DD
c3_at 0x37c3, 1, push ebp ; VA=006647E0
c3_at 0x37c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006647E1
c3_at 0x37c6, 1, push ebx ; VA=006647E3
c3_at 0x37c7, 5, call near 0x705944 ; VA=006647E4
c3_at 0x37cc, 3, mov edx, dword [byte ebp + 8] ; VA=006647E9
c3_at 0x37cf, 5, call near 0x7060d8 ; VA=006647EC
c3_at 0x37d4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006647F1
c3_at 0x37d6, 2, je short 0x6647fb ; VA=006647F3
c3_at 0x37d8, 6, mov bl, byte [dword eax + 0x144] ; VA=006647F5
c3_at 0x37de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006647FB
c3_at 0x37e0, 1, pop ebx ; VA=006647FD
c3_at 0x37e1, 1, pop ebp ; VA=006647FE
c3_at 0x37e2, 3, ret 4 ; VA=006647FF
    D7_linker_align 2
c3_at 0x37e7, 1, push ebp ; VA=00664804
c3_at 0x37e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664805
c3_at 0x37ea, 5, call near 0x705944 ; VA=00664807
c3_at 0x37ef, 3, mov edx, dword [byte ebp + 8] ; VA=0066480C
c3_at 0x37f2, 5, call near 0x7060d8 ; VA=0066480F
c3_at 0x37f7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664814
c3_at 0x37f9, 2, je short 0x664821 ; VA=00664816
c3_at 0x37fb, 3, mov dl, byte [byte ebp + 0xc] ; VA=00664818
c3_at 0x37fe, 6, mov byte [dword eax + 0x144], dl ; VA=0066481B
c3_at 0x3804, 1, pop ebp ; VA=00664821
c3_at 0x3805, 3, ret 8 ; VA=00664822
    D7_linker_align 3
c3_at 0x380b, 1, push ebp ; VA=00664828
c3_at 0x380c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664829
c3_at 0x380e, 5, call near 0x705944 ; VA=0066482B
c3_at 0x3813, 3, mov edx, dword [byte ebp + 8] ; VA=00664830
c3_at 0x3816, 5, call near 0x7060d8 ; VA=00664833
c3_at 0x381b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664838
c3_at 0x381d, 2, je short 0x664846 ; VA=0066483A
c3_at 0x381f, 3, push dword [byte ebp + 0xc] ; VA=0066483C
c3_at 0x3822, 5, call near 0x7b2b38 ; VA=0066483F
c3_at 0x3827, 2, jmp short 0x664849 ; VA=00664844
c3_at 0x3829, 3, or eax, strict byte 0xffffffff ; VA=00664846
c3_at 0x382c, 1, pop ebp ; VA=00664849
c3_at 0x382d, 3, ret 8 ; VA=0066484A
    D7_linker_align 3
c3_at 0x3833, 1, push ebp ; VA=00664850
c3_at 0x3834, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664851
c3_at 0x3836, 3, add esp, strict byte -0xc ; VA=00664853
c3_at 0x3839, 1, push ebx ; VA=00664856
c3_at 0x383a, 1, push esi ; VA=00664857
c3_at 0x383b, 5, call near 0x705944 ; VA=00664858
c3_at 0x3840, 3, mov edx, dword [byte ebp + 8] ; VA=0066485D
c3_at 0x3843, 5, call near 0x7060d8 ; VA=00664860
c3_at 0x3848, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664865
c3_at 0x384a, 5, call near 0x705944 ; VA=00664867
c3_at 0x384f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0066486C
c3_at 0x3852, 5, call near 0x7060d8 ; VA=0066486F
c3_at 0x3857, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00664874
c3_at 0x3859, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664876
c3_at 0x385b, 2, je short 0x66489d ; VA=00664878
c3_at 0x385d, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0066487A
c3_at 0x385f, 2, je short 0x66489d ; VA=0066487C
c3_at 0x3861, 3, push dword [byte ebp + 0x10] ; VA=0066487E
c3_at 0x3864, 3, lea ecx, [byte ebp - 0xc] ; VA=00664881
c3_at 0x3867, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00664884
c3_at 0x3869, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00664886
c3_at 0x386b, 5, call near 0x7b472c ; VA=00664888
c3_at 0x3870, 3, mov eax, dword [byte ebp + 0x14] ; VA=0066488D
c3_at 0x3873, 3, mov edx, dword [byte ebp - 0xc] ; VA=00664890
c3_at 0x3876, 2, mov dword [eax], edx ; VA=00664893
c3_at 0x3878, 3, mov eax, dword [byte ebp + 0x18] ; VA=00664895
c3_at 0x387b, 3, mov edx, dword [byte ebp - 4] ; VA=00664898
c3_at 0x387e, 2, mov dword [eax], edx ; VA=0066489B
c3_at 0x3880, 1, pop esi ; VA=0066489D
c3_at 0x3881, 1, pop ebx ; VA=0066489E
c3_at 0x3882, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0066489F
c3_at 0x3884, 1, pop ebp ; VA=006648A1
c3_at 0x3885, 3, ret 0x14 ; VA=006648A2
    D7_linker_align 3
c3_at 0x388b, 1, push ebp ; VA=006648A8
c3_at 0x388c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006648A9
c3_at 0x388e, 3, add esp, strict byte -0xc ; VA=006648AB
c3_at 0x3891, 1, push ebx ; VA=006648AE
c3_at 0x3892, 1, push esi ; VA=006648AF
c3_at 0x3893, 5, call near 0x705944 ; VA=006648B0
c3_at 0x3898, 3, mov edx, dword [byte ebp + 8] ; VA=006648B5
c3_at 0x389b, 5, call near 0x7060d8 ; VA=006648B8
c3_at 0x38a0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006648BD
c3_at 0x38a2, 5, call near 0x705944 ; VA=006648BF
c3_at 0x38a7, 3, mov edx, dword [byte ebp + 0xc] ; VA=006648C4
c3_at 0x38aa, 5, call near 0x7060d8 ; VA=006648C7
c3_at 0x38af, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006648CC
c3_at 0x38b1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006648CE
c3_at 0x38b3, 2, je short 0x6648f5 ; VA=006648D0
c3_at 0x38b5, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006648D2
c3_at 0x38b7, 2, je short 0x6648f5 ; VA=006648D4
c3_at 0x38b9, 3, push dword [byte ebp + 0x10] ; VA=006648D6
c3_at 0x38bc, 3, lea ecx, [byte ebp - 0xc] ; VA=006648D9
c3_at 0x38bf, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006648DC
c3_at 0x38c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006648DE
c3_at 0x38c3, 5, call near 0x7b46c8 ; VA=006648E0
c3_at 0x38c8, 3, mov eax, dword [byte ebp + 0x14] ; VA=006648E5
c3_at 0x38cb, 3, mov edx, dword [byte ebp - 0xc] ; VA=006648E8
c3_at 0x38ce, 2, mov dword [eax], edx ; VA=006648EB
c3_at 0x38d0, 3, mov eax, dword [byte ebp + 0x18] ; VA=006648ED
c3_at 0x38d3, 3, mov edx, dword [byte ebp - 4] ; VA=006648F0
c3_at 0x38d6, 2, mov dword [eax], edx ; VA=006648F3
c3_at 0x38d8, 1, pop esi ; VA=006648F5
c3_at 0x38d9, 1, pop ebx ; VA=006648F6
c3_at 0x38da, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006648F7
c3_at 0x38dc, 1, pop ebp ; VA=006648F9
c3_at 0x38dd, 3, ret 0x14 ; VA=006648FA
    D7_linker_align 3
c3_at 0x38e3, 1, push ebp ; VA=00664900
c3_at 0x38e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664901
c3_at 0x38e6, 5, call near 0x705944 ; VA=00664903
c3_at 0x38eb, 3, mov edx, dword [byte ebp + 8] ; VA=00664908
c3_at 0x38ee, 5, call near 0x7060d8 ; VA=0066490B
c3_at 0x38f3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664910
c3_at 0x38f5, 2, je short 0x66491c ; VA=00664912
c3_at 0x38f7, 6, mov al, byte [dword eax + 0x145] ; VA=00664914
c3_at 0x38fd, 2, jmp short 0x66491e ; VA=0066491A
c3_at 0x38ff, 2, mov al, strict byte 1 ; VA=0066491C
c3_at 0x3901, 1, pop ebp ; VA=0066491E
c3_at 0x3902, 3, ret 4 ; VA=0066491F
    D7_linker_align 2
c3_at 0x3907, 1, push ebp ; VA=00664924
c3_at 0x3908, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664925
c3_at 0x390a, 5, call near 0x705944 ; VA=00664927
c3_at 0x390f, 3, mov edx, dword [byte ebp + 8] ; VA=0066492C
c3_at 0x3912, 5, call near 0x7060d8 ; VA=0066492F
c3_at 0x3917, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664934
c3_at 0x3919, 2, je short 0x664941 ; VA=00664936
c3_at 0x391b, 3, mov dl, byte [byte ebp + 0xc] ; VA=00664938
c3_at 0x391e, 6, mov byte [dword eax + 0x145], dl ; VA=0066493B
c3_at 0x3924, 1, pop ebp ; VA=00664941
c3_at 0x3925, 3, ret 8 ; VA=00664942
    D7_linker_align 3
c3_at 0x392b, 1, push ebp ; VA=00664948
c3_at 0x392c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664949
c3_at 0x392e, 5, call near 0x705944 ; VA=0066494B
c3_at 0x3933, 3, mov edx, dword [byte ebp + 8] ; VA=00664950
c3_at 0x3936, 5, call near 0x7060d8 ; VA=00664953
c3_at 0x393b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664958
c3_at 0x393d, 2, je short 0x664964 ; VA=0066495A
c3_at 0x393f, 6, mov eax, dword [dword eax + 0x148] ; VA=0066495C
c3_at 0x3945, 2, jmp short 0x664966 ; VA=00664962
c3_at 0x3947, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664964
c3_at 0x3949, 1, pop ebp ; VA=00664966
c3_at 0x394a, 3, ret 4 ; VA=00664967
    D7_linker_align 2
c3_at 0x394f, 1, push ebp ; VA=0066496C
c3_at 0x3950, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066496D
c3_at 0x3952, 5, call near 0x705944 ; VA=0066496F
c3_at 0x3957, 3, mov edx, dword [byte ebp + 8] ; VA=00664974
c3_at 0x395a, 5, call near 0x7060d8 ; VA=00664977
c3_at 0x395f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066497C
c3_at 0x3961, 2, je short 0x664988 ; VA=0066497E
c3_at 0x3963, 6, mov al, byte [dword eax + 0x150] ; VA=00664980
c3_at 0x3969, 2, jmp short 0x66498a ; VA=00664986
c3_at 0x396b, 2, mov al, strict byte 1 ; VA=00664988
c3_at 0x396d, 1, pop ebp ; VA=0066498A
c3_at 0x396e, 3, ret 4 ; VA=0066498B
    D7_linker_align 2
c3_at 0x3973, 1, push ebp ; VA=00664990
c3_at 0x3974, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664991
c3_at 0x3976, 1, push ebx ; VA=00664993
c3_at 0x3977, 1, push esi ; VA=00664994
c3_at 0x3978, 1, push edi ; VA=00664995
c3_at 0x3979, 3, mov edi, dword [byte ebp + 0x14] ; VA=00664996
c3_at 0x397c, 3, mov esi, dword [byte ebp + 0x10] ; VA=00664999
c3_at 0x397f, 3, mov ebx, dword [byte ebp + 0xc] ; VA=0066499C
c3_at 0x3982, 5, call near 0x705944 ; VA=0066499F
c3_at 0x3987, 3, mov edx, dword [byte ebp + 8] ; VA=006649A4
c3_at 0x398a, 5, call near 0x7060d8 ; VA=006649A7
c3_at 0x398f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006649AC
c3_at 0x3991, 2, je short 0x6649c1 ; VA=006649AE
c3_at 0x3993, 3, mov edx, dword [byte eax + 0x54] ; VA=006649B0
c3_at 0x3996, 2, mov dword [ebx], edx ; VA=006649B3
c3_at 0x3998, 3, mov edx, dword [byte eax + 0x58] ; VA=006649B5
c3_at 0x399b, 2, mov dword [esi], edx ; VA=006649B8
c3_at 0x399d, 3, mov eax, dword [byte eax + 0x5c] ; VA=006649BA
c3_at 0x39a0, 2, mov dword [edi], eax ; VA=006649BD
c3_at 0x39a2, 2, jmp short 0x6649cf ; VA=006649BF
c3_at 0x39a4, 6, mov dword [ebx], strict dword 0x3f800000 ; VA=006649C1
c3_at 0x39aa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006649C7
c3_at 0x39ac, 2, mov dword [esi], eax ; VA=006649C9
c3_at 0x39ae, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006649CB
c3_at 0x39b0, 2, mov dword [edi], eax ; VA=006649CD
c3_at 0x39b2, 1, pop edi ; VA=006649CF
c3_at 0x39b3, 1, pop esi ; VA=006649D0
c3_at 0x39b4, 1, pop ebx ; VA=006649D1
c3_at 0x39b5, 1, pop ebp ; VA=006649D2
c3_at 0x39b6, 3, ret 0x10 ; VA=006649D3
    D7_linker_align 2
c3_at 0x39bb, 1, push ebp ; VA=006649D8
c3_at 0x39bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006649D9
c3_at 0x39be, 5, call near 0x705944 ; VA=006649DB
c3_at 0x39c3, 3, mov edx, dword [byte ebp + 8] ; VA=006649E0
c3_at 0x39c6, 5, call near 0x7060d8 ; VA=006649E3
c3_at 0x39cb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006649E8
c3_at 0x39cd, 2, je short 0x6649f2 ; VA=006649EA
c3_at 0x39cf, 3, mov edx, dword [byte ebp + 0xc] ; VA=006649EC
c3_at 0x39d2, 3, mov dword [byte eax + 0x3c], edx ; VA=006649EF
c3_at 0x39d5, 1, pop ebp ; VA=006649F2
c3_at 0x39d6, 3, ret 8 ; VA=006649F3
    D7_linker_align 2
c3_at 0x39db, 1, push ebp ; VA=006649F8
c3_at 0x39dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006649F9
c3_at 0x39de, 1, push ebx ; VA=006649FB
c3_at 0x39df, 5, call near 0x705944 ; VA=006649FC
c3_at 0x39e4, 3, mov edx, dword [byte ebp + 8] ; VA=00664A01
c3_at 0x39e7, 5, call near 0x7060d8 ; VA=00664A04
c3_at 0x39ec, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664A09
c3_at 0x39ee, 2, je short 0x664a10 ; VA=00664A0B
c3_at 0x39f0, 3, mov ebx, dword [byte eax + 0x3c] ; VA=00664A0D
c3_at 0x39f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00664A10
c3_at 0x39f5, 1, pop ebx ; VA=00664A12
c3_at 0x39f6, 1, pop ebp ; VA=00664A13
c3_at 0x39f7, 3, ret 4 ; VA=00664A14
    D7_linker_align 1
c3_at 0x39fb, 1, push ebp ; VA=00664A18
c3_at 0x39fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664A19
c3_at 0x39fe, 5, call near 0x705944 ; VA=00664A1B
c3_at 0x3a03, 3, mov edx, dword [byte ebp + 8] ; VA=00664A20
c3_at 0x3a06, 5, call near 0x7060d8 ; VA=00664A23
c3_at 0x3a0b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664A28
c3_at 0x3a0d, 2, je short 0x664a34 ; VA=00664A2A
c3_at 0x3a0f, 6, mov eax, dword [dword eax + 0x154] ; VA=00664A2C
c3_at 0x3a15, 2, jmp short 0x664a37 ; VA=00664A32
c3_at 0x3a17, 3, or eax, strict byte 0xffffffff ; VA=00664A34
c3_at 0x3a1a, 1, pop ebp ; VA=00664A37
c3_at 0x3a1b, 3, ret 4 ; VA=00664A38
    D7_linker_align 1
c3_at 0x3a1f, 1, push ebp ; VA=00664A3C
c3_at 0x3a20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664A3D
c3_at 0x3a22, 5, call near 0x705944 ; VA=00664A3F
c3_at 0x3a27, 3, mov edx, dword [byte ebp + 8] ; VA=00664A44
c3_at 0x3a2a, 5, call near 0x7060d8 ; VA=00664A47
c3_at 0x3a2f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664A4C
c3_at 0x3a31, 2, je short 0x664a55 ; VA=00664A4E
c3_at 0x3a33, 5, call near 0x7b04d4 ; VA=00664A50
c3_at 0x3a38, 1, pop ebp ; VA=00664A55
c3_at 0x3a39, 3, ret 4 ; VA=00664A56
    D7_linker_align 3
c3_at 0x3a3f, 1, push ebp ; VA=00664A5C
c3_at 0x3a40, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664A5D
c3_at 0x3a42, 1, push ebx ; VA=00664A5F
c3_at 0x3a43, 5, call near 0x705944 ; VA=00664A60
c3_at 0x3a48, 3, mov edx, dword [byte ebp + 8] ; VA=00664A65
c3_at 0x3a4b, 5, call near 0x7060d8 ; VA=00664A68
c3_at 0x3a50, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664A6D
c3_at 0x3a52, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664A6F
c3_at 0x3a54, 2, je short 0x664a81 ; VA=00664A71
c3_at 0x3a56, 6, lea eax, [dword ebx + 0x158] ; VA=00664A73
c3_at 0x3a5c, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664A79
c3_at 0x3a5f, 5, call near 0x405454 ; VA=00664A7C
c3_at 0x3a64, 1, pop ebx ; VA=00664A81
c3_at 0x3a65, 1, pop ebp ; VA=00664A82
c3_at 0x3a66, 3, ret 8 ; VA=00664A83
    D7_linker_align 2
c3_at 0x3a6b, 1, push ebp ; VA=00664A88
c3_at 0x3a6c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664A89
c3_at 0x3a6e, 1, push ebx ; VA=00664A8B
c3_at 0x3a6f, 5, call near 0x705944 ; VA=00664A8C
c3_at 0x3a74, 3, mov edx, dword [byte ebp + 8] ; VA=00664A91
c3_at 0x3a77, 5, call near 0x7060d8 ; VA=00664A94
c3_at 0x3a7c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664A99
c3_at 0x3a7e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664A9B
c3_at 0x3a80, 2, je short 0x664aee ; VA=00664A9D
c3_at 0x3a82, 5, call near 0x705944 ; VA=00664A9F
c3_at 0x3a87, 3, mov eax, dword [byte eax + 0x4c] ; VA=00664AA4
c3_at 0x3a8a, 5, call near 0x7101f0 ; VA=00664AA7
c3_at 0x3a8f, 6, mov eax, dword [dword eax + 0x138] ; VA=00664AAC
c3_at 0x3a95, 7, cmp dword [dword eax + 0xac], strict byte 0 ; VA=00664AB2
c3_at 0x3a9c, 2, jne short 0x664ac7 ; VA=00664AB9
c3_at 0x3a9e, 10, mov dword [dword ebx + 0x160], strict dword 0xffffffff ; VA=00664ABB
c3_at 0x3aa8, 2, jmp short 0x664aee ; VA=00664AC5
c3_at 0x3aaa, 5, call near 0x705944 ; VA=00664AC7
c3_at 0x3aaf, 3, mov eax, dword [byte eax + 0x4c] ; VA=00664ACC
c3_at 0x3ab2, 5, call near 0x7101f0 ; VA=00664ACF
c3_at 0x3ab7, 6, mov eax, dword [dword eax + 0x138] ; VA=00664AD4
c3_at 0x3abd, 6, mov eax, dword [dword eax + 0xac] ; VA=00664ADA
c3_at 0x3ac3, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664AE0
c3_at 0x3ac6, 5, call near 0x870ae0 ; VA=00664AE3
c3_at 0x3acb, 6, mov dword [dword ebx + 0x160], eax ; VA=00664AE8
c3_at 0x3ad1, 1, pop ebx ; VA=00664AEE
c3_at 0x3ad2, 1, pop ebp ; VA=00664AEF
c3_at 0x3ad3, 3, ret 8 ; VA=00664AF0
    D7_linker_align 1
c3_at 0x3ad7, 1, push ebp ; VA=00664AF4
c3_at 0x3ad8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664AF5
c3_at 0x3ada, 1, push ebx ; VA=00664AF7
c3_at 0x3adb, 1, push esi ; VA=00664AF8
c3_at 0x3adc, 3, mov esi, dword [byte ebp + 8] ; VA=00664AF9
c3_at 0x3adf, 5, call near 0x705944 ; VA=00664AFC
c3_at 0x3ae4, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664B01
c3_at 0x3ae7, 5, call near 0x7060d8 ; VA=00664B04
c3_at 0x3aec, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664B09
c3_at 0x3aee, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664B0B
c3_at 0x3af0, 2, je short 0x664b5c ; VA=00664B0D
c3_at 0x3af2, 5, call near 0x705944 ; VA=00664B0F
c3_at 0x3af7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00664B14
c3_at 0x3afa, 5, call near 0x7101f0 ; VA=00664B17
c3_at 0x3aff, 6, mov eax, dword [dword eax + 0x138] ; VA=00664B1C
c3_at 0x3b05, 7, cmp dword [dword eax + 0xac], strict byte 0 ; VA=00664B22
c3_at 0x3b0c, 2, jne short 0x664b34 ; VA=00664B29
c3_at 0x3b0e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00664B2B
c3_at 0x3b10, 5, call near 0x405400 ; VA=00664B2D
c3_at 0x3b15, 2, jmp short 0x664b63 ; VA=00664B32
c3_at 0x3b17, 5, call near 0x705944 ; VA=00664B34
c3_at 0x3b1c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00664B39
c3_at 0x3b1f, 5, call near 0x7101f0 ; VA=00664B3C
c3_at 0x3b24, 6, mov eax, dword [dword eax + 0x138] ; VA=00664B41
c3_at 0x3b2a, 6, mov eax, dword [dword eax + 0xac] ; VA=00664B47
c3_at 0x3b30, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=00664B4D
c3_at 0x3b32, 6, mov edx, dword [dword ebx + 0x160] ; VA=00664B4F
c3_at 0x3b38, 5, call near 0x870ab8 ; VA=00664B55
c3_at 0x3b3d, 2, jmp short 0x664b63 ; VA=00664B5A
c3_at 0x3b3f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00664B5C
c3_at 0x3b41, 5, call near 0x405400 ; VA=00664B5E
c3_at 0x3b46, 1, pop esi ; VA=00664B63
c3_at 0x3b47, 1, pop ebx ; VA=00664B64
c3_at 0x3b48, 1, pop ebp ; VA=00664B65
c3_at 0x3b49, 3, ret 8 ; VA=00664B66
    D7_linker_align 3
c3_at 0x3b4f, 1, push ebp ; VA=00664B6C
c3_at 0x3b50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664B6D
c3_at 0x3b52, 1, push ebx ; VA=00664B6F
c3_at 0x3b53, 5, call near 0x705944 ; VA=00664B70
c3_at 0x3b58, 3, mov edx, dword [byte ebp + 8] ; VA=00664B75
c3_at 0x3b5b, 5, call near 0x7060d8 ; VA=00664B78
c3_at 0x3b60, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664B7D
c3_at 0x3b62, 5, call near 0x705944 ; VA=00664B7F
c3_at 0x3b67, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664B84
c3_at 0x3b6a, 5, call near 0x7060d8 ; VA=00664B87
c3_at 0x3b6f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664B8C
c3_at 0x3b71, 2, je short 0x664ba5 ; VA=00664B8E
c3_at 0x3b73, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664B90
c3_at 0x3b75, 2, je short 0x664ba5 ; VA=00664B92
c3_at 0x3b77, 3, push dword [byte ebp + 0x10] ; VA=00664B94
c3_at 0x3b7a, 3, mov ecx, dword [byte ebp + 0x14] ; VA=00664B97
c3_at 0x3b7d, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00664B9A
c3_at 0x3b7f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00664B9C
c3_at 0x3b81, 5, call near 0x7b63e4 ; VA=00664B9E
c3_at 0x3b86, 2, jmp short 0x664ba7 ; VA=00664BA3
c3_at 0x3b88, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664BA5
c3_at 0x3b8a, 1, pop ebx ; VA=00664BA7
c3_at 0x3b8b, 1, pop ebp ; VA=00664BA8
c3_at 0x3b8c, 3, ret 0x10 ; VA=00664BA9
c3_at 0x3b8f, 1, push ebp ; VA=00664BAC
c3_at 0x3b90, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664BAD
c3_at 0x3b92, 1, push ebx ; VA=00664BAF
c3_at 0x3b93, 5, call near 0x705944 ; VA=00664BB0
c3_at 0x3b98, 3, mov edx, dword [byte ebp + 8] ; VA=00664BB5
c3_at 0x3b9b, 5, call near 0x7060d8 ; VA=00664BB8
c3_at 0x3ba0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664BBD
c3_at 0x3ba2, 5, call near 0x705944 ; VA=00664BBF
c3_at 0x3ba7, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664BC4
c3_at 0x3baa, 5, call near 0x7060d8 ; VA=00664BC7
c3_at 0x3baf, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664BCC
c3_at 0x3bb1, 2, je short 0x664be2 ; VA=00664BCE
c3_at 0x3bb3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664BD0
c3_at 0x3bb5, 2, je short 0x664be2 ; VA=00664BD2
c3_at 0x3bb7, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00664BD4
c3_at 0x3bba, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00664BD7
c3_at 0x3bbc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00664BD9
c3_at 0x3bbe, 5, call near 0x7b658c ; VA=00664BDB
c3_at 0x3bc3, 2, jmp short 0x664be4 ; VA=00664BE0
c3_at 0x3bc5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664BE2
c3_at 0x3bc7, 1, pop ebx ; VA=00664BE4
c3_at 0x3bc8, 1, pop ebp ; VA=00664BE5
c3_at 0x3bc9, 3, ret 0xc ; VA=00664BE6
    D7_linker_align 3
c3_at 0x3bcf, 1, push ebp ; VA=00664BEC
c3_at 0x3bd0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664BED
c3_at 0x3bd2, 1, push ebx ; VA=00664BEF
c3_at 0x3bd3, 5, call near 0x705944 ; VA=00664BF0
c3_at 0x3bd8, 3, mov edx, dword [byte ebp + 8] ; VA=00664BF5
c3_at 0x3bdb, 5, call near 0x7060d8 ; VA=00664BF8
c3_at 0x3be0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664BFD
c3_at 0x3be2, 5, call near 0x705944 ; VA=00664BFF
c3_at 0x3be7, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664C04
c3_at 0x3bea, 5, call near 0x706090 ; VA=00664C07
c3_at 0x3bef, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664C0C
c3_at 0x3bf1, 2, je short 0x664c19 ; VA=00664C0E
c3_at 0x3bf3, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00664C10
c3_at 0x3bf5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00664C12
c3_at 0x3bf7, 5, call near 0x7b1eec ; VA=00664C14
c3_at 0x3bfc, 1, pop ebx ; VA=00664C19
c3_at 0x3bfd, 1, pop ebp ; VA=00664C1A
c3_at 0x3bfe, 3, ret 8 ; VA=00664C1B
    D7_linker_align 2
c3_at 0x3c03, 1, push ebp ; VA=00664C20
c3_at 0x3c04, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664C21
c3_at 0x3c06, 5, call near 0x705944 ; VA=00664C23
c3_at 0x3c0b, 3, mov edx, dword [byte ebp + 8] ; VA=00664C28
c3_at 0x3c0e, 5, call near 0x7060d8 ; VA=00664C2B
c3_at 0x3c13, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664C30
c3_at 0x3c15, 2, je short 0x664c3c ; VA=00664C32
c3_at 0x3c17, 6, mov eax, dword [dword eax + 0x164] ; VA=00664C34
c3_at 0x3c1d, 2, jmp short 0x664c3e ; VA=00664C3A
c3_at 0x3c1f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664C3C
c3_at 0x3c21, 1, pop ebp ; VA=00664C3E
c3_at 0x3c22, 3, ret 4 ; VA=00664C3F
    D7_linker_align 2
c3_at 0x3c27, 1, push ebp ; VA=00664C44
c3_at 0x3c28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664C45
c3_at 0x3c2a, 5, call near 0x705944 ; VA=00664C47
c3_at 0x3c2f, 3, mov eax, dword [byte eax + 0x60] ; VA=00664C4C
c3_at 0x3c32, 2, mov edx, dword [eax] ; VA=00664C4F
c3_at 0x3c34, 3, call dword [byte edx + 0x48] ; VA=00664C51
c3_at 0x3c37, 3, fld dword [byte ebp + 0x10] ; VA=00664C54
c3_at 0x3c3a, 6, fdiv dword [dword 0x664cc4] ; VA=00664C57
c3_at 0x3c40, 3, fsubr dword [byte ebp + 8] ; VA=00664C5D
c3_at 0x3c43, 3, add esp, strict byte -4 ; VA=00664C60
c3_at 0x3c46, 3, fstp dword [esp] ; VA=00664C63
c3_at 0x3c49, 1, wait ; VA=00664C66
c3_at 0x3c4a, 3, fld dword [byte ebp + 0x14] ; VA=00664C67
c3_at 0x3c4d, 6, fdiv dword [dword 0x664cc4] ; VA=00664C6A
c3_at 0x3c53, 3, fsubr dword [byte ebp + 0xc] ; VA=00664C70
c3_at 0x3c56, 3, add esp, strict byte -4 ; VA=00664C73
c3_at 0x3c59, 3, fstp dword [esp] ; VA=00664C76
c3_at 0x3c5c, 1, wait ; VA=00664C79
c3_at 0x3c5d, 3, fld dword [byte ebp + 0x10] ; VA=00664C7A
c3_at 0x3c60, 6, fdiv dword [dword 0x664cc4] ; VA=00664C7D
c3_at 0x3c66, 3, fadd dword [byte ebp + 8] ; VA=00664C83
c3_at 0x3c69, 3, add esp, strict byte -4 ; VA=00664C86
c3_at 0x3c6c, 3, fstp dword [esp] ; VA=00664C89
c3_at 0x3c6f, 1, wait ; VA=00664C8C
c3_at 0x3c70, 3, fld dword [byte ebp + 0x14] ; VA=00664C8D
c3_at 0x3c73, 6, fdiv dword [dword 0x664cc4] ; VA=00664C90
c3_at 0x3c79, 3, fadd dword [byte ebp + 0xc] ; VA=00664C96
c3_at 0x3c7c, 3, add esp, strict byte -4 ; VA=00664C99
c3_at 0x3c7f, 3, fstp dword [esp] ; VA=00664C9C
c3_at 0x3c82, 1, wait ; VA=00664C9F
c3_at 0x3c83, 5, call near 0x705944 ; VA=00664CA0
c3_at 0x3c88, 3, mov eax, dword [byte eax + 0x4c] ; VA=00664CA5
c3_at 0x3c8b, 5, call near 0x710238 ; VA=00664CA8
c3_at 0x3c90, 1, push eax ; VA=00664CAD
c3_at 0x3c91, 5, call near 0x705944 ; VA=00664CAE
c3_at 0x3c96, 3, mov edx, dword [byte eax + 0x60] ; VA=00664CB3
c3_at 0x3c99, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00664CB6
c3_at 0x3c9b, 1, pop eax ; VA=00664CB8
c3_at 0x3c9c, 5, call near 0x823ca4 ; VA=00664CB9
c3_at 0x3ca1, 1, pop ebp ; VA=00664CBE
c3_at 0x3ca2, 3, ret 0x10 ; VA=00664CBF
    db 0x0, 0x0 ; trailer@00664cc2.GetGroupsListInArea
    db 0x0, 0x0, 0x0, 0x40 ; literal@00664cc4.GetGroupsListInArea
c3_at 0x3cab, 5, call near 0x705944 ; VA=00664CC8
c3_at 0x3cb0, 3, mov eax, dword [byte eax + 0x60] ; VA=00664CCD
c3_at 0x3cb3, 3, mov eax, dword [byte eax + 0xc] ; VA=00664CD0
c3_at 0x3cb6, 1, ret ; VA=00664CD3
c3_at 0x3cb7, 1, push ebp ; VA=00664CD4
c3_at 0x3cb8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664CD5
c3_at 0x3cba, 1, push ebx ; VA=00664CD7
c3_at 0x3cbb, 3, mov ebx, dword [byte ebp + 8] ; VA=00664CD8
c3_at 0x3cbe, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664CDB
c3_at 0x3cc0, 2, jl short 0x664d02 ; VA=00664CDD
c3_at 0x3cc2, 5, call near 0x705944 ; VA=00664CDF
c3_at 0x3cc7, 3, mov eax, dword [byte eax + 0x60] ; VA=00664CE4
c3_at 0x3cca, 3, cmp ebx, dword [byte eax + 0xc] ; VA=00664CE7
c3_at 0x3ccd, 2, jge short 0x664d02 ; VA=00664CEA
c3_at 0x3ccf, 5, call near 0x705944 ; VA=00664CEC
c3_at 0x3cd4, 3, mov eax, dword [byte eax + 0x60] ; VA=00664CF1
c3_at 0x3cd7, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00664CF4
c3_at 0x3cd9, 5, call near 0x89df30 ; VA=00664CF6
c3_at 0x3cde, 5, call near 0x7b03c0 ; VA=00664CFB
c3_at 0x3ce3, 2, jmp short 0x664d04 ; VA=00664D00
c3_at 0x3ce5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664D02
c3_at 0x3ce7, 1, pop ebx ; VA=00664D04
c3_at 0x3ce8, 1, pop ebp ; VA=00664D05
c3_at 0x3ce9, 3, ret 4 ; VA=00664D06
    D7_linker_align 3
c3_at 0x3cef, 1, push ebp ; VA=00664D0C
c3_at 0x3cf0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664D0D
c3_at 0x3cf2, 1, push ecx ; VA=00664D0F
c3_at 0x3cf3, 5, call near 0x705944 ; VA=00664D10
c3_at 0x3cf8, 3, mov edx, dword [byte ebp + 8] ; VA=00664D15
c3_at 0x3cfb, 5, call near 0x7060d8 ; VA=00664D18
c3_at 0x3d00, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664D1D
c3_at 0x3d02, 2, je short 0x664d2c ; VA=00664D1F
c3_at 0x3d04, 6, mov eax, dword [dword eax + 0x168] ; VA=00664D21
c3_at 0x3d0a, 3, mov dword [byte ebp - 4], eax ; VA=00664D27
c3_at 0x3d0d, 2, jmp short 0x664d31 ; VA=00664D2A
c3_at 0x3d0f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664D2C
c3_at 0x3d11, 3, mov dword [byte ebp - 4], eax ; VA=00664D2E
c3_at 0x3d14, 3, fld dword [byte ebp - 4] ; VA=00664D31
c3_at 0x3d17, 1, pop ecx ; VA=00664D34
c3_at 0x3d18, 1, pop ebp ; VA=00664D35
c3_at 0x3d19, 3, ret 4 ; VA=00664D36
    D7_linker_align 3
c3_at 0x3d1f, 1, push ebp ; VA=00664D3C
c3_at 0x3d20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664D3D
c3_at 0x3d22, 5, call near 0x705944 ; VA=00664D3F
c3_at 0x3d27, 3, mov edx, dword [byte ebp + 8] ; VA=00664D44
c3_at 0x3d2a, 5, call near 0x7060d8 ; VA=00664D47
c3_at 0x3d2f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664D4C
c3_at 0x3d31, 2, je short 0x664d59 ; VA=00664D4E
c3_at 0x3d33, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664D50
c3_at 0x3d36, 6, mov dword [dword eax + 0x168], edx ; VA=00664D53
c3_at 0x3d3c, 1, pop ebp ; VA=00664D59
c3_at 0x3d3d, 3, ret 8 ; VA=00664D5A
    db 0x8d, 0x40, 0x00 ; Delphi code fill between installed routines before sub_00664D60
c3_at 0x3d43, 1, push ebp ; VA=00664D60
c3_at 0x3d44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664D61
c3_at 0x3d46, 3, add esp, strict byte -0x20 ; VA=00664D63
c3_at 0x3d49, 1, push ebx ; VA=00664D66
c3_at 0x3d4a, 1, push esi ; VA=00664D67
c3_at 0x3d4b, 1, push edi ; VA=00664D68
c3_at 0x3d4c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664D69
c3_at 0x3d4e, 3, mov dword [byte ebp - 0x20], eax ; VA=00664D6B
c3_at 0x3d51, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664D6E
c3_at 0x3d53, 1, push ebp ; VA=00664D70
c3_at 0x3d54, 5, push strict dword 0x664e90 ; VA=00664D71
c3_at 0x3d59, 3, push dword fs:[eax] ; VA=00664D76
c3_at 0x3d5c, 3, mov dword fs:[eax], esp ; VA=00664D79
c3_at 0x3d5f, 7, mov dword [byte ebp - 8], strict dword 0xffffffff ; VA=00664D7C
c3_at 0x3d66, 5, call near 0x705944 ; VA=00664D83
c3_at 0x3d6b, 3, mov edx, dword [byte ebp + 8] ; VA=00664D88
c3_at 0x3d6e, 5, call near 0x7060d8 ; VA=00664D8B
c3_at 0x3d73, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00664D90
c3_at 0x3d75, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00664D92
c3_at 0x3d77, 6, je near 0x664e7a ; VA=00664D94
c3_at 0x3d7d, 7, cmp byte [dword ebx + 0xa4], strict byte 0 ; VA=00664D9A
c3_at 0x3d84, 6, je near 0x664e7a ; VA=00664DA1
c3_at 0x3d8a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00664DA7
c3_at 0x3d8c, 5, call near 0x7bed44 ; VA=00664DA9
c3_at 0x3d91, 3, fstp dword [byte ebp - 0xc] ; VA=00664DAE
c3_at 0x3d94, 1, wait ; VA=00664DB1
c3_at 0x3d95, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00664DB2
c3_at 0x3d97, 5, call near 0x7b1f4c ; VA=00664DB4
c3_at 0x3d9c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00664DB9
c3_at 0x3d9e, 1, dec esi ; VA=00664DBB
c3_at 0x3d9f, 3, cmp esi, strict byte 0 ; VA=00664DBC
c3_at 0x3da2, 6, jl near 0x664e7a ; VA=00664DBF
c3_at 0x3da8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00664DC5
c3_at 0x3daa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00664DC7
c3_at 0x3dac, 5, call near 0x7b1d58 ; VA=00664DC9
c3_at 0x3db1, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00664DCE
c3_at 0x3db3, 3, lea edx, [byte ebp - 0x1c] ; VA=00664DD0
c3_at 0x3db6, 3, mov eax, dword [byte edi + 0x44] ; VA=00664DD3
c3_at 0x3db9, 5, call near 0x890d28 ; VA=00664DD6
c3_at 0x3dbe, 3, lea eax, [byte ebp - 0x1c] ; VA=00664DDB
c3_at 0x3dc1, 3, lea edx, [byte ebx + 0x64] ; VA=00664DDE
c3_at 0x3dc4, 5, call near 0x5103e0 ; VA=00664DE1
c3_at 0x3dc9, 3, fstp dword [byte ebp - 0x10] ; VA=00664DE6
c3_at 0x3dcc, 1, wait ; VA=00664DE9
c3_at 0x3dcd, 3, fld dword [byte ebp - 0x10] ; VA=00664DEA
c3_at 0x3dd0, 6, fdiv dword [dword ebx + 0x8c] ; VA=00664DED
c3_at 0x3dd6, 3, fstp dword [byte ebp - 0x10] ; VA=00664DF3
c3_at 0x3dd9, 1, wait ; VA=00664DF6
c3_at 0x3dda, 3, push dword [byte ebp - 0x10] ; VA=00664DF7
c3_at 0x3ddd, 5, call near 0x4a6a5c ; VA=00664DFA
c3_at 0x3de2, 3, mov dword [byte ebp - 4], eax ; VA=00664DFF
c3_at 0x3de5, 3, fld dword [byte ebp - 0xc] ; VA=00664E02
c3_at 0x3de8, 6, fdiv dword [dword ebx + 0x8c] ; VA=00664E05
c3_at 0x3dee, 3, add esp, strict byte -4 ; VA=00664E0B
c3_at 0x3df1, 3, fstp dword [esp] ; VA=00664E0E
c3_at 0x3df4, 1, wait ; VA=00664E11
c3_at 0x3df5, 5, call near 0x4a6a5c ; VA=00664E12
c3_at 0x3dfa, 1, dec eax ; VA=00664E17
c3_at 0x3dfb, 3, cmp eax, dword [byte ebp - 4] ; VA=00664E18
c3_at 0x3dfe, 2, jg short 0x664e70 ; VA=00664E1B
c3_at 0x3e00, 3, lea ecx, [byte ebp - 0x20] ; VA=00664E1D
c3_at 0x3e03, 6, mov eax, dword [dword edi + 0xc8] ; VA=00664E20
c3_at 0x3e09, 3, mov eax, dword [byte eax + 0x28] ; VA=00664E26
c3_at 0x3e0c, 3, mov eax, dword [byte eax + 0x10] ; VA=00664E29
c3_at 0x3e0f, 3, mov edx, dword [byte ebp - 8] ; VA=00664E2C
c3_at 0x3e12, 5, call near 0x863e74 ; VA=00664E2F
c3_at 0x3e17, 3, mov eax, dword [byte ebp - 0x20] ; VA=00664E34
c3_at 0x3e1a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664E37
c3_at 0x3e1d, 5, call near 0x40be30 ; VA=00664E3A
c3_at 0x3e22, 2, c3rr 0x84, al, al ; test al, al ; VA=00664E3F
c3_at 0x3e24, 2, je short 0x664e4f ; VA=00664E41
c3_at 0x3e26, 3, mov edx, dword [byte ebp - 8] ; VA=00664E43
c3_at 0x3e29, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00664E46
c3_at 0x3e2b, 5, call near 0x7ca4f8 ; VA=00664E48
c3_at 0x3e30, 2, jmp short 0x664e70 ; VA=00664E4D
c3_at 0x3e32, 6, mov eax, dword [dword edi + 0xc8] ; VA=00664E4F
c3_at 0x3e38, 3, mov eax, dword [byte eax + 0x28] ; VA=00664E55
c3_at 0x3e3b, 3, mov eax, dword [byte eax + 0x10] ; VA=00664E58
c3_at 0x3e3e, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664E5B
c3_at 0x3e41, 5, call near 0x863c3c ; VA=00664E5E
c3_at 0x3e46, 3, mov dword [byte ebp - 8], eax ; VA=00664E63
c3_at 0x3e49, 3, mov edx, dword [byte ebp - 8] ; VA=00664E66
c3_at 0x3e4c, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00664E69
c3_at 0x3e4e, 5, call near 0x7ca4f8 ; VA=00664E6B
c3_at 0x3e53, 1, dec esi ; VA=00664E70
c3_at 0x3e54, 3, cmp esi, strict byte -1 ; VA=00664E71
c3_at 0x3e57, 6, jne near 0x664dc5 ; VA=00664E74
c3_at 0x3e5d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664E7A
c3_at 0x3e5f, 1, pop edx ; VA=00664E7C
c3_at 0x3e60, 1, pop ecx ; VA=00664E7D
c3_at 0x3e61, 1, pop ecx ; VA=00664E7E
c3_at 0x3e62, 3, mov dword fs:[eax], edx ; VA=00664E7F
c3_at 0x3e65, 5, push strict dword 0x664e97 ; VA=00664E82
c3_at 0x3e6a, 3, lea eax, [byte ebp - 0x20] ; VA=00664E87
c3_at 0x3e6d, 5, call near 0x405400 ; VA=00664E8A
c3_at 0x3e72, 1, ret ; VA=00664E8F
opaque 0x3e73, 0x264290, 0x10
c3_at 0x3e83, 1, push ebp ; VA=00664EA0
c3_at 0x3e84, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664EA1
c3_at 0x3e86, 5, call near 0x705944 ; VA=00664EA3
c3_at 0x3e8b, 3, mov edx, dword [byte ebp + 8] ; VA=00664EA8
c3_at 0x3e8e, 5, call near 0x7060d8 ; VA=00664EAB
c3_at 0x3e93, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664EB0
c3_at 0x3e95, 2, je short 0x664ebd ; VA=00664EB2
c3_at 0x3e97, 3, mov dl, byte [byte ebp + 0xc] ; VA=00664EB4
c3_at 0x3e9a, 6, mov byte [dword eax + 0x16c], dl ; VA=00664EB7
c3_at 0x3ea0, 1, pop ebp ; VA=00664EBD
c3_at 0x3ea1, 3, ret 8 ; VA=00664EBE
    D7_linker_align 3
c3_at 0x3ea7, 1, push ebp ; VA=00664EC4
c3_at 0x3ea8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664EC5
c3_at 0x3eaa, 5, call near 0x705944 ; VA=00664EC7
c3_at 0x3eaf, 3, mov edx, dword [byte ebp + 8] ; VA=00664ECC
c3_at 0x3eb2, 5, call near 0x7060d8 ; VA=00664ECF
c3_at 0x3eb7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664ED4
c3_at 0x3eb9, 2, je short 0x664ee1 ; VA=00664ED6
c3_at 0x3ebb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664ED8
c3_at 0x3ebe, 6, mov dword [dword eax + 0x170], edx ; VA=00664EDB
c3_at 0x3ec4, 1, pop ebp ; VA=00664EE1
c3_at 0x3ec5, 3, ret 8 ; VA=00664EE2
    D7_linker_align 3
c3_at 0x3ecb, 1, push ebp ; VA=00664EE8
c3_at 0x3ecc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664EE9
c3_at 0x3ece, 5, call near 0x705944 ; VA=00664EEB
c3_at 0x3ed3, 3, mov edx, dword [byte ebp + 8] ; VA=00664EF0
c3_at 0x3ed6, 5, call near 0x7060d8 ; VA=00664EF3
c3_at 0x3edb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664EF8
c3_at 0x3edd, 2, je short 0x664f05 ; VA=00664EFA
c3_at 0x3edf, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664EFC
c3_at 0x3ee2, 6, mov dword [dword eax + 0x174], edx ; VA=00664EFF
c3_at 0x3ee8, 1, pop ebp ; VA=00664F05
c3_at 0x3ee9, 3, ret 8 ; VA=00664F06
    D7_linker_align 3
c3_at 0x3eef, 1, push ebp ; VA=00664F0C
c3_at 0x3ef0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664F0D
c3_at 0x3ef2, 5, call near 0x705944 ; VA=00664F0F
c3_at 0x3ef7, 3, mov edx, dword [byte ebp + 8] ; VA=00664F14
c3_at 0x3efa, 5, call near 0x7060d8 ; VA=00664F17
c3_at 0x3eff, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664F1C
c3_at 0x3f01, 2, je short 0x664f29 ; VA=00664F1E
c3_at 0x3f03, 3, mov edx, dword [byte ebp + 0xc] ; VA=00664F20
c3_at 0x3f06, 6, mov dword [dword eax + 0x178], edx ; VA=00664F23
c3_at 0x3f0c, 1, pop ebp ; VA=00664F29
c3_at 0x3f0d, 3, ret 8 ; VA=00664F2A
    D7_linker_align 3
c3_at 0x3f13, 1, push ebp ; VA=00664F30
c3_at 0x3f14, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664F31
c3_at 0x3f16, 5, call near 0x705944 ; VA=00664F33
c3_at 0x3f1b, 3, mov edx, dword [byte ebp + 8] ; VA=00664F38
c3_at 0x3f1e, 5, call near 0x7060d8 ; VA=00664F3B
c3_at 0x3f23, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664F40
c3_at 0x3f25, 2, je short 0x664f4c ; VA=00664F42
c3_at 0x3f27, 6, mov al, byte [dword eax + 0x16c] ; VA=00664F44
c3_at 0x3f2d, 2, jmp short 0x664f4e ; VA=00664F4A
c3_at 0x3f2f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664F4C
c3_at 0x3f31, 1, pop ebp ; VA=00664F4E
c3_at 0x3f32, 3, ret 4 ; VA=00664F4F
    D7_linker_align 2
c3_at 0x3f37, 1, push ebp ; VA=00664F54
c3_at 0x3f38, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664F55
c3_at 0x3f3a, 1, push ecx ; VA=00664F57
c3_at 0x3f3b, 5, call near 0x705944 ; VA=00664F58
c3_at 0x3f40, 3, mov edx, dword [byte ebp + 8] ; VA=00664F5D
c3_at 0x3f43, 5, call near 0x7060d8 ; VA=00664F60
c3_at 0x3f48, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664F65
c3_at 0x3f4a, 2, je short 0x664f74 ; VA=00664F67
c3_at 0x3f4c, 6, mov eax, dword [dword eax + 0x170] ; VA=00664F69
c3_at 0x3f52, 3, mov dword [byte ebp - 4], eax ; VA=00664F6F
c3_at 0x3f55, 2, jmp short 0x664f79 ; VA=00664F72
c3_at 0x3f57, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664F74
c3_at 0x3f59, 3, mov dword [byte ebp - 4], eax ; VA=00664F76
c3_at 0x3f5c, 3, fld dword [byte ebp - 4] ; VA=00664F79
c3_at 0x3f5f, 1, pop ecx ; VA=00664F7C
c3_at 0x3f60, 1, pop ebp ; VA=00664F7D
c3_at 0x3f61, 3, ret 4 ; VA=00664F7E
    D7_linker_align 3
c3_at 0x3f67, 1, push ebp ; VA=00664F84
c3_at 0x3f68, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664F85
c3_at 0x3f6a, 1, push ecx ; VA=00664F87
c3_at 0x3f6b, 5, call near 0x705944 ; VA=00664F88
c3_at 0x3f70, 3, mov edx, dword [byte ebp + 8] ; VA=00664F8D
c3_at 0x3f73, 5, call near 0x7060d8 ; VA=00664F90
c3_at 0x3f78, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664F95
c3_at 0x3f7a, 2, je short 0x664fa4 ; VA=00664F97
c3_at 0x3f7c, 6, mov eax, dword [dword eax + 0x174] ; VA=00664F99
c3_at 0x3f82, 3, mov dword [byte ebp - 4], eax ; VA=00664F9F
c3_at 0x3f85, 2, jmp short 0x664fa9 ; VA=00664FA2
c3_at 0x3f87, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664FA4
c3_at 0x3f89, 3, mov dword [byte ebp - 4], eax ; VA=00664FA6
c3_at 0x3f8c, 3, fld dword [byte ebp - 4] ; VA=00664FA9
c3_at 0x3f8f, 1, pop ecx ; VA=00664FAC
c3_at 0x3f90, 1, pop ebp ; VA=00664FAD
c3_at 0x3f91, 3, ret 4 ; VA=00664FAE
    D7_linker_align 3
c3_at 0x3f97, 1, push ebp ; VA=00664FB4
c3_at 0x3f98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664FB5
c3_at 0x3f9a, 1, push ecx ; VA=00664FB7
c3_at 0x3f9b, 5, call near 0x705944 ; VA=00664FB8
c3_at 0x3fa0, 3, mov edx, dword [byte ebp + 8] ; VA=00664FBD
c3_at 0x3fa3, 5, call near 0x7060d8 ; VA=00664FC0
c3_at 0x3fa8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664FC5
c3_at 0x3faa, 2, je short 0x664fd4 ; VA=00664FC7
c3_at 0x3fac, 6, mov eax, dword [dword eax + 0x178] ; VA=00664FC9
c3_at 0x3fb2, 3, mov dword [byte ebp - 4], eax ; VA=00664FCF
c3_at 0x3fb5, 2, jmp short 0x664fd9 ; VA=00664FD2
c3_at 0x3fb7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00664FD4
c3_at 0x3fb9, 3, mov dword [byte ebp - 4], eax ; VA=00664FD6
c3_at 0x3fbc, 3, fld dword [byte ebp - 4] ; VA=00664FD9
c3_at 0x3fbf, 1, pop ecx ; VA=00664FDC
c3_at 0x3fc0, 1, pop ebp ; VA=00664FDD
c3_at 0x3fc1, 3, ret 4 ; VA=00664FDE
    D7_linker_align 3
c3_at 0x3fc7, 1, push ebp ; VA=00664FE4
c3_at 0x3fc8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00664FE5
c3_at 0x3fca, 5, call near 0x705944 ; VA=00664FE7
c3_at 0x3fcf, 3, mov edx, dword [byte ebp + 8] ; VA=00664FEC
c3_at 0x3fd2, 5, call near 0x7060d8 ; VA=00664FEF
c3_at 0x3fd7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00664FF4
c3_at 0x3fd9, 2, je short 0x665000 ; VA=00664FF6
c3_at 0x3fdb, 6, mov al, byte [dword eax + 0x104] ; VA=00664FF8
c3_at 0x3fe1, 2, jmp short 0x665002 ; VA=00664FFE
c3_at 0x3fe3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665000
c3_at 0x3fe5, 1, pop ebp ; VA=00665002
c3_at 0x3fe6, 3, ret 4 ; VA=00665003
    D7_linker_align 2
c3_at 0x3feb, 1, push ebp ; VA=00665008
c3_at 0x3fec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665009
c3_at 0x3fee, 5, call near 0x705944 ; VA=0066500B
c3_at 0x3ff3, 3, mov edx, dword [byte ebp + 8] ; VA=00665010
c3_at 0x3ff6, 5, call near 0x7060d8 ; VA=00665013
c3_at 0x3ffb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665018
c3_at 0x3ffd, 2, je short 0x665021 ; VA=0066501A
c3_at 0x3fff, 5, call near 0x7b521c ; VA=0066501C
c3_at 0x4004, 1, pop ebp ; VA=00665021
c3_at 0x4005, 3, ret 4 ; VA=00665022
    D7_linker_align 3
c3_at 0x400b, 1, push ebp ; VA=00665028
c3_at 0x400c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665029
c3_at 0x400e, 5, call near 0x705944 ; VA=0066502B
c3_at 0x4013, 3, mov edx, dword [byte ebp + 8] ; VA=00665030
c3_at 0x4016, 5, call near 0x7060d8 ; VA=00665033
c3_at 0x401b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665038
c3_at 0x401d, 2, je short 0x665041 ; VA=0066503A
c3_at 0x401f, 5, call near 0x7b5274 ; VA=0066503C
c3_at 0x4024, 1, pop ebp ; VA=00665041
c3_at 0x4025, 3, ret 4 ; VA=00665042
    D7_linker_align 3
c3_at 0x402b, 1, push ebp ; VA=00665048
c3_at 0x402c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665049
c3_at 0x402e, 3, add esp, strict byte -0x10 ; VA=0066504B
c3_at 0x4031, 1, push ebx ; VA=0066504E
c3_at 0x4032, 1, push esi ; VA=0066504F
c3_at 0x4033, 3, mov esi, dword [byte ebp + 0x14] ; VA=00665050
c3_at 0x4036, 3, mov ebx, dword [byte ebp + 0x10] ; VA=00665053
c3_at 0x4039, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665056
c3_at 0x403b, 2, mov dword [ebx], eax ; VA=00665058
c3_at 0x403d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066505A
c3_at 0x403f, 2, mov dword [esi], eax ; VA=0066505C
c3_at 0x4041, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=0066505E
c3_at 0x4045, 5, call near 0x705944 ; VA=00665062
c3_at 0x404a, 3, mov edx, dword [byte ebp + 8] ; VA=00665067
c3_at 0x404d, 5, call near 0x7060d8 ; VA=0066506A
c3_at 0x4052, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066506F
c3_at 0x4054, 2, je short 0x6650a2 ; VA=00665071
c3_at 0x4056, 6, mov edx, dword [dword 0x8fc308] ; VA=00665073
c3_at 0x405c, 2, mov ecx, dword [edx] ; VA=00665079
c3_at 0x405e, 3, mov dword [byte ebp - 0x10], ecx ; VA=0066507B
c3_at 0x4061, 3, mov ecx, dword [byte edx + 4] ; VA=0066507E
c3_at 0x4064, 3, mov dword [byte ebp - 0xc], ecx ; VA=00665081
c3_at 0x4067, 3, mov ecx, dword [byte edx + 8] ; VA=00665084
c3_at 0x406a, 3, mov dword [byte ebp - 8], ecx ; VA=00665087
c3_at 0x406d, 3, lea ecx, [byte ebp - 0x10] ; VA=0066508A
c3_at 0x4070, 3, mov edx, dword [byte ebp + 0xc] ; VA=0066508D
c3_at 0x4073, 5, call near 0x7b52ec ; VA=00665090
c3_at 0x4078, 3, mov byte [byte ebp - 1], al ; VA=00665095
c3_at 0x407b, 3, mov eax, dword [byte ebp - 0x10] ; VA=00665098
c3_at 0x407e, 2, mov dword [ebx], eax ; VA=0066509B
c3_at 0x4080, 3, mov eax, dword [byte ebp - 8] ; VA=0066509D
c3_at 0x4083, 2, mov dword [esi], eax ; VA=006650A0
c3_at 0x4085, 3, mov al, byte [byte ebp - 1] ; VA=006650A2
c3_at 0x4088, 1, pop esi ; VA=006650A5
c3_at 0x4089, 1, pop ebx ; VA=006650A6
c3_at 0x408a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006650A7
c3_at 0x408c, 1, pop ebp ; VA=006650A9
c3_at 0x408d, 3, ret 0x10 ; VA=006650AA
    D7_linker_align 3
c3_at 0x4093, 1, push ebp ; VA=006650B0
c3_at 0x4094, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006650B1
c3_at 0x4096, 1, push ebx ; VA=006650B3
c3_at 0x4097, 1, push esi ; VA=006650B4
c3_at 0x4098, 3, mov esi, dword [byte ebp + 0x10] ; VA=006650B5
c3_at 0x409b, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006650B8
c3_at 0x409d, 5, call near 0x705944 ; VA=006650BA
c3_at 0x40a2, 3, mov edx, dword [byte ebp + 8] ; VA=006650BF
c3_at 0x40a5, 5, call near 0x7060d8 ; VA=006650C2
c3_at 0x40aa, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006650C7
c3_at 0x40ac, 2, je short 0x6650d9 ; VA=006650C9
c3_at 0x40ae, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=006650CB
c3_at 0x40b0, 3, mov edx, dword [byte ebp + 0xc] ; VA=006650CD
c3_at 0x40b3, 5, call near 0x7b5364 ; VA=006650D0
c3_at 0x40b8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006650D5
c3_at 0x40ba, 2, jmp short 0x6650dd ; VA=006650D7
c3_at 0x40bc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006650D9
c3_at 0x40be, 2, mov dword [esi], eax ; VA=006650DB
c3_at 0x40c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006650DD
c3_at 0x40c2, 1, pop esi ; VA=006650DF
c3_at 0x40c3, 1, pop ebx ; VA=006650E0
c3_at 0x40c4, 1, pop ebp ; VA=006650E1
c3_at 0x40c5, 3, ret 0xc ; VA=006650E2
    D7_linker_align 3
c3_at 0x40cb, 1, push ebp ; VA=006650E8
c3_at 0x40cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006650E9
c3_at 0x40ce, 1, push ebx ; VA=006650EB
c3_at 0x40cf, 1, push esi ; VA=006650EC
c3_at 0x40d0, 3, mov esi, dword [byte ebp + 0x10] ; VA=006650ED
c3_at 0x40d3, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006650F0
c3_at 0x40d5, 5, call near 0x705944 ; VA=006650F2
c3_at 0x40da, 3, mov edx, dword [byte ebp + 8] ; VA=006650F7
c3_at 0x40dd, 5, call near 0x7060d8 ; VA=006650FA
c3_at 0x40e2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006650FF
c3_at 0x40e4, 2, je short 0x665111 ; VA=00665101
c3_at 0x40e6, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=00665103
c3_at 0x40e8, 3, mov edx, dword [byte ebp + 0xc] ; VA=00665105
c3_at 0x40eb, 5, call near 0x7b53c0 ; VA=00665108
c3_at 0x40f0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066510D
c3_at 0x40f2, 2, jmp short 0x665115 ; VA=0066510F
c3_at 0x40f4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665111
c3_at 0x40f6, 2, mov dword [esi], eax ; VA=00665113
c3_at 0x40f8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665115
c3_at 0x40fa, 1, pop esi ; VA=00665117
c3_at 0x40fb, 1, pop ebx ; VA=00665118
c3_at 0x40fc, 1, pop ebp ; VA=00665119
c3_at 0x40fd, 3, ret 0xc ; VA=0066511A
    D7_linker_align 3
c3_at 0x4103, 1, push ebp ; VA=00665120
c3_at 0x4104, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665121
c3_at 0x4106, 5, call near 0x705944 ; VA=00665123
c3_at 0x410b, 3, mov edx, dword [byte ebp + 8] ; VA=00665128
c3_at 0x410e, 5, call near 0x7060d8 ; VA=0066512B
c3_at 0x4113, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665130
c3_at 0x4115, 2, je short 0x66513b ; VA=00665132
c3_at 0x4117, 5, call near 0x7b5424 ; VA=00665134
c3_at 0x411c, 2, jmp short 0x66513d ; VA=00665139
c3_at 0x411e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066513B
c3_at 0x4120, 1, pop ebp ; VA=0066513D
c3_at 0x4121, 3, ret 4 ; VA=0066513E
    D7_linker_align 3
c3_at 0x4127, 1, push ebp ; VA=00665144
c3_at 0x4128, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665145
c3_at 0x412a, 5, call near 0x705944 ; VA=00665147
c3_at 0x412f, 3, mov edx, dword [byte ebp + 8] ; VA=0066514C
c3_at 0x4132, 5, call near 0x7060d8 ; VA=0066514F
c3_at 0x4137, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665154
c3_at 0x4139, 2, je short 0x665160 ; VA=00665156
c3_at 0x413b, 3, mov edx, dword [byte ebp + 0xc] ; VA=00665158
c3_at 0x413e, 5, call near 0x7b529c ; VA=0066515B
c3_at 0x4143, 1, pop ebp ; VA=00665160
c3_at 0x4144, 3, ret 8 ; VA=00665161
c3_at 0x4147, 1, push ebp ; VA=00665164
c3_at 0x4148, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665165
c3_at 0x414a, 1, push ebx ; VA=00665167
c3_at 0x414b, 5, call near 0x705944 ; VA=00665168
c3_at 0x4150, 3, mov edx, dword [byte ebp + 8] ; VA=0066516D
c3_at 0x4153, 5, call near 0x7060d8 ; VA=00665170
c3_at 0x4158, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00665175
c3_at 0x415a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00665177
c3_at 0x415c, 2, je short 0x665189 ; VA=00665179
c3_at 0x415e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066517B
c3_at 0x4160, 5, call near 0x7b5424 ; VA=0066517D
c3_at 0x4165, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665182
c3_at 0x4167, 3, setg al ; VA=00665184
c3_at 0x416a, 2, jmp short 0x66518b ; VA=00665187
c3_at 0x416c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665189
c3_at 0x416e, 1, pop ebx ; VA=0066518B
c3_at 0x416f, 1, pop ebp ; VA=0066518C
c3_at 0x4170, 3, ret 4 ; VA=0066518D
c3_at 0x4173, 1, push ebp ; VA=00665190
c3_at 0x4174, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665191
c3_at 0x4176, 3, add esp, strict byte -0x18 ; VA=00665193
c3_at 0x4179, 1, push ebx ; VA=00665196
c3_at 0x417a, 1, push esi ; VA=00665197
c3_at 0x417b, 1, push edi ; VA=00665198
c3_at 0x417c, 3, mov edi, dword [byte ebp + 0x10] ; VA=00665199
c3_at 0x417f, 3, mov esi, dword [byte ebp + 0xc] ; VA=0066519C
c3_at 0x4182, 5, call near 0x705944 ; VA=0066519F
c3_at 0x4187, 3, mov edx, dword [byte ebp + 8] ; VA=006651A4
c3_at 0x418a, 5, call near 0x7060d8 ; VA=006651A7
c3_at 0x418f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006651AC
c3_at 0x4191, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006651AE
c3_at 0x4193, 6, je near 0x665240 ; VA=006651B0
c3_at 0x4199, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006651B6
c3_at 0x419b, 5, call near 0x7b5424 ; VA=006651B8
c3_at 0x41a0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006651BD
c3_at 0x41a2, 2, jle short 0x665209 ; VA=006651BF
c3_at 0x41a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006651C1
c3_at 0x41a6, 5, call near 0x7b5424 ; VA=006651C3
c3_at 0x41ab, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006651C8
c3_at 0x41ad, 1, dec edx ; VA=006651CA
c3_at 0x41ae, 3, lea ecx, [byte ebp - 0xc] ; VA=006651CB
c3_at 0x41b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006651CE
c3_at 0x41b3, 5, call near 0x7b52ec ; VA=006651D0
c3_at 0x41b8, 3, mov eax, dword [byte ebp - 0xc] ; VA=006651D5
c3_at 0x41bb, 2, mov dword [esi], eax ; VA=006651D8
c3_at 0x41bd, 3, mov eax, dword [byte ebp - 4] ; VA=006651DA
c3_at 0x41c0, 2, mov dword [edi], eax ; VA=006651DD
c3_at 0x41c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006651DF
c3_at 0x41c4, 5, call near 0x7b5424 ; VA=006651E1
c3_at 0x41c9, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006651E6
c3_at 0x41cb, 1, dec edx ; VA=006651E8
c3_at 0x41cc, 3, mov ecx, dword [byte ebp + 0x14] ; VA=006651E9
c3_at 0x41cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006651EC
c3_at 0x41d1, 5, call near 0x7b5364 ; VA=006651EE
c3_at 0x41d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006651F3
c3_at 0x41d8, 5, call near 0x7b5424 ; VA=006651F5
c3_at 0x41dd, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006651FA
c3_at 0x41df, 1, dec edx ; VA=006651FC
c3_at 0x41e0, 3, mov ecx, dword [byte ebp + 0x18] ; VA=006651FD
c3_at 0x41e3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665200
c3_at 0x41e5, 5, call near 0x7b53c0 ; VA=00665202
c3_at 0x41ea, 2, jmp short 0x665256 ; VA=00665207
c3_at 0x41ec, 3, mov eax, dword [byte ebx + 0x64] ; VA=00665209
c3_at 0x41ef, 2, mov dword [esi], eax ; VA=0066520C
c3_at 0x41f1, 3, mov eax, dword [byte ebx + 0x6c] ; VA=0066520E
c3_at 0x41f4, 2, mov dword [edi], eax ; VA=00665211
c3_at 0x41f6, 3, lea edx, [byte ebp - 0x18] ; VA=00665213
c3_at 0x41f9, 5, mov eax, dword [dword 0x8fc358] ; VA=00665216
c3_at 0x41fe, 5, call near 0x4a3564 ; VA=0066521B
c3_at 0x4203, 3, lea eax, [byte ebp - 0x18] ; VA=00665220
c3_at 0x4206, 3, lea edx, [byte ebx + 0x70] ; VA=00665223
c3_at 0x4209, 5, call near 0x510bbc ; VA=00665226
c3_at 0x420e, 2, fchs ; VA=0066522B
c3_at 0x4210, 3, mov eax, dword [byte ebp + 0x14] ; VA=0066522D
c3_at 0x4213, 2, fstp dword [eax] ; VA=00665230
c3_at 0x4215, 1, wait ; VA=00665232
c3_at 0x4216, 3, mov eax, dword [byte ebx + 0x14] ; VA=00665233
c3_at 0x4219, 3, mov eax, dword [byte eax + 0x10] ; VA=00665236
c3_at 0x421c, 3, mov edx, dword [byte ebp + 0x18] ; VA=00665239
c3_at 0x421f, 2, mov dword [edx], eax ; VA=0066523C
c3_at 0x4221, 2, jmp short 0x665256 ; VA=0066523E
c3_at 0x4223, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665240
c3_at 0x4225, 2, mov dword [esi], eax ; VA=00665242
c3_at 0x4227, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665244
c3_at 0x4229, 2, mov dword [edi], eax ; VA=00665246
c3_at 0x422b, 3, mov eax, dword [byte ebp + 0x14] ; VA=00665248
c3_at 0x422e, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0066524B
c3_at 0x4230, 2, mov dword [eax], edx ; VA=0066524D
c3_at 0x4232, 3, mov eax, dword [byte ebp + 0x18] ; VA=0066524F
c3_at 0x4235, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00665252
c3_at 0x4237, 2, mov dword [eax], edx ; VA=00665254
c3_at 0x4239, 1, pop edi ; VA=00665256
c3_at 0x423a, 1, pop esi ; VA=00665257
c3_at 0x423b, 1, pop ebx ; VA=00665258
c3_at 0x423c, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00665259
c3_at 0x423e, 1, pop ebp ; VA=0066525B
c3_at 0x423f, 3, ret 0x14 ; VA=0066525C
    D7_linker_align 1
c3_at 0x4243, 1, push ebp ; VA=00665260
c3_at 0x4244, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665261
c3_at 0x4246, 3, add esp, strict byte -0xc ; VA=00665263
c3_at 0x4249, 1, push ebx ; VA=00665266
c3_at 0x424a, 1, push esi ; VA=00665267
c3_at 0x424b, 1, push edi ; VA=00665268
c3_at 0x424c, 3, mov edi, dword [byte ebp + 0x18] ; VA=00665269
c3_at 0x424f, 3, mov esi, dword [byte ebp + 0x14] ; VA=0066526C
c3_at 0x4252, 5, call near 0x705944 ; VA=0066526F
c3_at 0x4257, 3, mov edx, dword [byte ebp + 8] ; VA=00665274
c3_at 0x425a, 5, call near 0x7060d8 ; VA=00665277
c3_at 0x425f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066527C
c3_at 0x4261, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=0066527E
c3_at 0x4263, 2, je short 0x6652a6 ; VA=00665280
c3_at 0x4265, 3, push dword [byte ebp + 0xc] ; VA=00665282
c3_at 0x4268, 3, push dword [byte ebp + 0x10] ; VA=00665285
c3_at 0x426b, 3, lea edx, [byte ebp - 0xc] ; VA=00665288
c3_at 0x426e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066528B
c3_at 0x4270, 5, call near 0x7bfa38 ; VA=0066528D
c3_at 0x4275, 3, mov eax, dword [byte ebp - 0xc] ; VA=00665292
c3_at 0x4278, 2, mov dword [esi], eax ; VA=00665295
c3_at 0x427a, 3, mov eax, dword [byte ebp - 8] ; VA=00665297
c3_at 0x427d, 2, mov dword [edi], eax ; VA=0066529A
c3_at 0x427f, 3, mov eax, dword [byte ebp + 0x1c] ; VA=0066529C
c3_at 0x4282, 3, mov edx, dword [byte ebp - 4] ; VA=0066529F
c3_at 0x4285, 2, mov dword [eax], edx ; VA=006652A2
c3_at 0x4287, 2, jmp short 0x6652b5 ; VA=006652A4
c3_at 0x4289, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006652A6
c3_at 0x428b, 2, mov dword [esi], eax ; VA=006652A8
c3_at 0x428d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006652AA
c3_at 0x428f, 2, mov dword [edi], eax ; VA=006652AC
c3_at 0x4291, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006652AE
c3_at 0x4294, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006652B1
c3_at 0x4296, 2, mov dword [eax], edx ; VA=006652B3
c3_at 0x4298, 1, pop edi ; VA=006652B5
c3_at 0x4299, 1, pop esi ; VA=006652B6
c3_at 0x429a, 1, pop ebx ; VA=006652B7
c3_at 0x429b, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006652B8
c3_at 0x429d, 1, pop ebp ; VA=006652BA
c3_at 0x429e, 3, ret 0x18 ; VA=006652BB
    D7_linker_align 2
c3_at 0x42a3, 1, push ebp ; VA=006652C0
c3_at 0x42a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006652C1
c3_at 0x42a6, 5, call near 0x705944 ; VA=006652C3
c3_at 0x42ab, 3, mov edx, dword [byte ebp + 8] ; VA=006652C8
c3_at 0x42ae, 5, call near 0x7060d8 ; VA=006652CB
c3_at 0x42b3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006652D0
c3_at 0x42b5, 2, je short 0x6652d9 ; VA=006652D2
c3_at 0x42b7, 5, call near 0x7be054 ; VA=006652D4
c3_at 0x42bc, 1, pop ebp ; VA=006652D9
c3_at 0x42bd, 3, ret 4 ; VA=006652DA
    D7_linker_align 3
c3_at 0x42c3, 1, push ebp ; VA=006652E0
c3_at 0x42c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006652E1
c3_at 0x42c6, 5, call near 0x705944 ; VA=006652E3
c3_at 0x42cb, 3, mov edx, dword [byte ebp + 8] ; VA=006652E8
c3_at 0x42ce, 5, call near 0x7060d8 ; VA=006652EB
c3_at 0x42d3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006652F0
c3_at 0x42d5, 2, je short 0x6652fb ; VA=006652F2
c3_at 0x42d7, 5, call near 0x7b5190 ; VA=006652F4
c3_at 0x42dc, 2, jmp short 0x6652fd ; VA=006652F9
c3_at 0x42de, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006652FB
c3_at 0x42e0, 1, pop ebp ; VA=006652FD
c3_at 0x42e1, 3, ret 4 ; VA=006652FE
    D7_linker_align 3
c3_at 0x42e7, 1, push ebp ; VA=00665304
c3_at 0x42e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665305
c3_at 0x42ea, 5, call near 0x705944 ; VA=00665307
c3_at 0x42ef, 3, mov edx, dword [byte ebp + 8] ; VA=0066530C
c3_at 0x42f2, 5, call near 0x7060d8 ; VA=0066530F
c3_at 0x42f7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665314
c3_at 0x42f9, 2, je short 0x665320 ; VA=00665316
c3_at 0x42fb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00665318
c3_at 0x42fe, 5, call near 0x7b51d8 ; VA=0066531B
c3_at 0x4303, 1, pop ebp ; VA=00665320
c3_at 0x4304, 3, ret 8 ; VA=00665321
c3_at 0x4307, 1, push ebp ; VA=00665324
c3_at 0x4308, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665325
c3_at 0x430a, 5, call near 0x705944 ; VA=00665327
c3_at 0x430f, 3, mov edx, dword [byte ebp + 8] ; VA=0066532C
c3_at 0x4312, 5, call near 0x7060d8 ; VA=0066532F
c3_at 0x4317, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665334
c3_at 0x4319, 2, je short 0x66533d ; VA=00665336
c3_at 0x431b, 5, call near 0x7b5210 ; VA=00665338
c3_at 0x4320, 1, pop ebp ; VA=0066533D
c3_at 0x4321, 3, ret 4 ; VA=0066533E
    D7_linker_align 3
c3_at 0x4327, 1, push ebp ; VA=00665344
c3_at 0x4328, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665345
c3_at 0x432a, 1, push ebx ; VA=00665347
c3_at 0x432b, 1, push esi ; VA=00665348
c3_at 0x432c, 3, mov esi, dword [byte ebp + 8] ; VA=00665349
c3_at 0x432f, 5, call near 0x705944 ; VA=0066534C
c3_at 0x4334, 3, mov edx, dword [byte ebp + 0xc] ; VA=00665351
c3_at 0x4337, 5, call near 0x7060d8 ; VA=00665354
c3_at 0x433c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665359
c3_at 0x433e, 2, je short 0x665382 ; VA=0066535B
c3_at 0x4340, 3, mov edx, dword [byte ebp + 0x10] ; VA=0066535D
c3_at 0x4343, 5, call near 0x7b519c ; VA=00665360
c3_at 0x4348, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00665365
c3_at 0x434a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00665367
c3_at 0x434c, 2, je short 0x665379 ; VA=00665369
c3_at 0x434e, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=0066536B
c3_at 0x4350, 3, mov edx, dword [byte ebp + 0x14] ; VA=0066536D
c3_at 0x4353, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665370
c3_at 0x4355, 5, call near 0x8653e4 ; VA=00665372
c3_at 0x435a, 2, jmp short 0x665389 ; VA=00665377
c3_at 0x435c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00665379
c3_at 0x435e, 5, call near 0x405400 ; VA=0066537B
c3_at 0x4363, 2, jmp short 0x665389 ; VA=00665380
c3_at 0x4365, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00665382
c3_at 0x4367, 5, call near 0x405400 ; VA=00665384
c3_at 0x436c, 1, pop esi ; VA=00665389
c3_at 0x436d, 1, pop ebx ; VA=0066538A
c3_at 0x436e, 1, pop ebp ; VA=0066538B
c3_at 0x436f, 3, ret 0x10 ; VA=0066538C
    D7_linker_align 1
c3_at 0x4373, 1, push ebp ; VA=00665390
c3_at 0x4374, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665391
c3_at 0x4376, 2, push strict byte 0 ; VA=00665393
c3_at 0x4378, 1, push ebx ; VA=00665395
c3_at 0x4379, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665396
c3_at 0x437b, 1, push ebp ; VA=00665398
c3_at 0x437c, 5, push strict dword 0x6653db ; VA=00665399
c3_at 0x4381, 3, push dword fs:[eax] ; VA=0066539E
c3_at 0x4384, 3, mov dword fs:[eax], esp ; VA=006653A1
c3_at 0x4387, 3, mov eax, dword [byte ebp + 0x10] ; VA=006653A4
c3_at 0x438a, 1, push eax ; VA=006653A7
c3_at 0x438b, 3, mov eax, dword [byte ebp + 0xc] ; VA=006653A8
c3_at 0x438e, 1, push eax ; VA=006653AB
c3_at 0x438f, 3, mov eax, dword [byte ebp + 8] ; VA=006653AC
c3_at 0x4392, 1, push eax ; VA=006653AF
c3_at 0x4393, 3, lea eax, [byte ebp - 4] ; VA=006653B0
c3_at 0x4396, 1, push eax ; VA=006653B3
c3_at 0x4397, 5, call near 0x665344 ; VA=006653B4
c3_at 0x439c, 3, mov eax, dword [byte ebp - 4] ; VA=006653B9
c3_at 0x439f, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006653BC
c3_at 0x43a1, 5, call near 0x40c9b4 ; VA=006653BE
c3_at 0x43a6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006653C3
c3_at 0x43a8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006653C5
c3_at 0x43aa, 1, pop edx ; VA=006653C7
c3_at 0x43ab, 1, pop ecx ; VA=006653C8
c3_at 0x43ac, 1, pop ecx ; VA=006653C9
c3_at 0x43ad, 3, mov dword fs:[eax], edx ; VA=006653CA
c3_at 0x43b0, 5, push strict dword 0x6653e2 ; VA=006653CD
c3_at 0x43b5, 3, lea eax, [byte ebp - 4] ; VA=006653D2
c3_at 0x43b8, 5, call near 0x405400 ; VA=006653D5
c3_at 0x43bd, 1, ret ; VA=006653DA
opaque 0x43be, 0x2647db, 0xf
    D7_linker_align 2
c3_at 0x43cf, 1, push ebp ; VA=006653EC
c3_at 0x43d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006653ED
c3_at 0x43d2, 2, push strict byte 0 ; VA=006653EF
c3_at 0x43d4, 1, push ebx ; VA=006653F1
c3_at 0x43d5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006653F2
c3_at 0x43d7, 1, push ebp ; VA=006653F4
c3_at 0x43d8, 5, push strict dword 0x665437 ; VA=006653F5
c3_at 0x43dd, 3, push dword fs:[eax] ; VA=006653FA
c3_at 0x43e0, 3, mov dword fs:[eax], esp ; VA=006653FD
c3_at 0x43e3, 3, mov eax, dword [byte ebp + 0x10] ; VA=00665400
c3_at 0x43e6, 1, push eax ; VA=00665403
c3_at 0x43e7, 3, mov eax, dword [byte ebp + 0xc] ; VA=00665404
c3_at 0x43ea, 1, push eax ; VA=00665407
c3_at 0x43eb, 3, mov eax, dword [byte ebp + 8] ; VA=00665408
c3_at 0x43ee, 1, push eax ; VA=0066540B
c3_at 0x43ef, 3, lea eax, [byte ebp - 4] ; VA=0066540C
c3_at 0x43f2, 1, push eax ; VA=0066540F
c3_at 0x43f3, 5, call near 0x665344 ; VA=00665410
c3_at 0x43f8, 3, mov eax, dword [byte ebp - 4] ; VA=00665415
c3_at 0x43fb, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00665418
c3_at 0x43fd, 5, call near 0x40cb04 ; VA=0066541A
c3_at 0x4402, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0066541F
c3_at 0x4404, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665421
c3_at 0x4406, 1, pop edx ; VA=00665423
c3_at 0x4407, 1, pop ecx ; VA=00665424
c3_at 0x4408, 1, pop ecx ; VA=00665425
c3_at 0x4409, 3, mov dword fs:[eax], edx ; VA=00665426
c3_at 0x440c, 5, push strict dword 0x66543e ; VA=00665429
c3_at 0x4411, 3, lea eax, [byte ebp - 4] ; VA=0066542E
c3_at 0x4414, 5, call near 0x405400 ; VA=00665431
c3_at 0x4419, 1, ret ; VA=00665436
opaque 0x441a, 0x264837, 0xf
    D7_linker_align 2
c3_at 0x442b, 1, push ebp ; VA=00665448
c3_at 0x442c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665449
c3_at 0x442e, 3, add esp, strict byte -8 ; VA=0066544B
c3_at 0x4431, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066544E
c3_at 0x4433, 3, mov dword [byte ebp - 8], eax ; VA=00665450
c3_at 0x4436, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665453
c3_at 0x4438, 1, push ebp ; VA=00665455
c3_at 0x4439, 5, push strict dword 0x66549e ; VA=00665456
c3_at 0x443e, 3, push dword fs:[eax] ; VA=0066545B
c3_at 0x4441, 3, mov dword fs:[eax], esp ; VA=0066545E
c3_at 0x4444, 2, push strict byte 0 ; VA=00665461
c3_at 0x4446, 2, push strict byte 0 ; VA=00665463
c3_at 0x4448, 2, push strict byte 0 ; VA=00665465
c3_at 0x444a, 3, mov eax, dword [byte ebp + 0x10] ; VA=00665467
c3_at 0x444d, 1, push eax ; VA=0066546A
c3_at 0x444e, 3, mov eax, dword [byte ebp + 0xc] ; VA=0066546B
c3_at 0x4451, 1, push eax ; VA=0066546E
c3_at 0x4452, 3, mov eax, dword [byte ebp + 8] ; VA=0066546F
c3_at 0x4455, 1, push eax ; VA=00665472
c3_at 0x4456, 3, lea eax, [byte ebp - 8] ; VA=00665473
c3_at 0x4459, 1, push eax ; VA=00665476
c3_at 0x445a, 5, call near 0x665344 ; VA=00665477
c3_at 0x445f, 3, mov eax, dword [byte ebp - 8] ; VA=0066547C
c3_at 0x4462, 5, call near 0x89a5d4 ; VA=0066547F
c3_at 0x4467, 3, fstp dword [byte ebp - 4] ; VA=00665484
c3_at 0x446a, 1, wait ; VA=00665487
c3_at 0x446b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665488
c3_at 0x446d, 1, pop edx ; VA=0066548A
c3_at 0x446e, 1, pop ecx ; VA=0066548B
c3_at 0x446f, 1, pop ecx ; VA=0066548C
c3_at 0x4470, 3, mov dword fs:[eax], edx ; VA=0066548D
c3_at 0x4473, 5, push strict dword 0x6654a5 ; VA=00665490
c3_at 0x4478, 3, lea eax, [byte ebp - 8] ; VA=00665495
c3_at 0x447b, 5, call near 0x405400 ; VA=00665498
c3_at 0x4480, 1, ret ; VA=0066549D
opaque 0x4481, 0x26489e, 0x10
    D7_linker_align 2
c3_at 0x4493, 1, push ebp ; VA=006654B0
c3_at 0x4494, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006654B1
c3_at 0x4496, 3, mov eax, dword [byte ebp + 0x14] ; VA=006654B3
c3_at 0x4499, 5, call near 0x4058b0 ; VA=006654B6
c3_at 0x449e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006654BB
c3_at 0x44a0, 1, push ebp ; VA=006654BD
c3_at 0x44a1, 5, push strict dword 0x665507 ; VA=006654BE
c3_at 0x44a6, 3, push dword fs:[eax] ; VA=006654C3
c3_at 0x44a9, 3, mov dword fs:[eax], esp ; VA=006654C6
c3_at 0x44ac, 5, call near 0x705944 ; VA=006654C9
c3_at 0x44b1, 3, mov edx, dword [byte ebp + 8] ; VA=006654CE
c3_at 0x44b4, 5, call near 0x7060d8 ; VA=006654D1
c3_at 0x44b9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006654D6
c3_at 0x44bb, 2, je short 0x6654f1 ; VA=006654D8
c3_at 0x44bd, 3, mov edx, dword [byte ebp + 0xc] ; VA=006654DA
c3_at 0x44c0, 5, call near 0x7b519c ; VA=006654DD
c3_at 0x44c5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006654E2
c3_at 0x44c7, 2, je short 0x6654f1 ; VA=006654E4
c3_at 0x44c9, 3, mov ecx, dword [byte ebp + 0x14] ; VA=006654E6
c3_at 0x44cc, 3, mov edx, dword [byte ebp + 0x10] ; VA=006654E9
c3_at 0x44cf, 5, call near 0x865458 ; VA=006654EC
c3_at 0x44d4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006654F1
c3_at 0x44d6, 1, pop edx ; VA=006654F3
c3_at 0x44d7, 1, pop ecx ; VA=006654F4
c3_at 0x44d8, 1, pop ecx ; VA=006654F5
c3_at 0x44d9, 3, mov dword fs:[eax], edx ; VA=006654F6
c3_at 0x44dc, 5, push strict dword 0x66550e ; VA=006654F9
c3_at 0x44e1, 3, lea eax, [byte ebp + 0x14] ; VA=006654FE
c3_at 0x44e4, 5, call near 0x405400 ; VA=00665501
c3_at 0x44e9, 1, ret ; VA=00665506
c3_at 0x44ea, 5, jmp near 0x404d1c ; VA=00665507
c3_at 0x44ef, 2, jmp short 0x6654fe ; VA=0066550C
c3_at 0x44f1, 1, pop ebp ; VA=0066550E
c3_at 0x44f2, 3, ret 0x10 ; VA=0066550F
    D7_linker_align 2
c3_at 0x44f7, 1, push ebp ; VA=00665514
c3_at 0x44f8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665515
c3_at 0x44fa, 2, push strict byte 0 ; VA=00665517
c3_at 0x44fc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665519
c3_at 0x44fe, 1, push ebp ; VA=0066551B
c3_at 0x44ff, 5, push strict dword 0x66555d ; VA=0066551C
c3_at 0x4504, 3, push dword fs:[eax] ; VA=00665521
c3_at 0x4507, 3, mov dword fs:[eax], esp ; VA=00665524
c3_at 0x450a, 3, lea edx, [byte ebp - 4] ; VA=00665527
c3_at 0x450d, 3, mov eax, dword [byte ebp + 0x14] ; VA=0066552A
c3_at 0x4510, 5, call near 0x40c758 ; VA=0066552D
c3_at 0x4515, 3, mov eax, dword [byte ebp - 4] ; VA=00665532
c3_at 0x4518, 1, push eax ; VA=00665535
c3_at 0x4519, 3, mov eax, dword [byte ebp + 0x10] ; VA=00665536
c3_at 0x451c, 1, push eax ; VA=00665539
c3_at 0x451d, 3, mov eax, dword [byte ebp + 0xc] ; VA=0066553A
c3_at 0x4520, 1, push eax ; VA=0066553D
c3_at 0x4521, 3, mov eax, dword [byte ebp + 8] ; VA=0066553E
c3_at 0x4524, 1, push eax ; VA=00665541
c3_at 0x4525, 5, call near 0x6654b0 ; VA=00665542
c3_at 0x452a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665547
c3_at 0x452c, 1, pop edx ; VA=00665549
c3_at 0x452d, 1, pop ecx ; VA=0066554A
c3_at 0x452e, 1, pop ecx ; VA=0066554B
c3_at 0x452f, 3, mov dword fs:[eax], edx ; VA=0066554C
c3_at 0x4532, 5, push strict dword 0x665564 ; VA=0066554F
c3_at 0x4537, 3, lea eax, [byte ebp - 4] ; VA=00665554
c3_at 0x453a, 5, call near 0x405400 ; VA=00665557
c3_at 0x453f, 1, ret ; VA=0066555C
c3_at 0x4540, 5, jmp near 0x404d1c ; VA=0066555D
c3_at 0x4545, 2, jmp short 0x665554 ; VA=00665562
c3_at 0x4547, 1, pop ecx ; VA=00665564
c3_at 0x4548, 1, pop ebp ; VA=00665565
c3_at 0x4549, 3, ret 0x10 ; VA=00665566
    D7_linker_align 3
c3_at 0x454f, 1, push ebp ; VA=0066556C
c3_at 0x4550, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066556D
c3_at 0x4552, 2, push strict byte 0 ; VA=0066556F
c3_at 0x4554, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665571
c3_at 0x4556, 1, push ebp ; VA=00665573
c3_at 0x4557, 5, push strict dword 0x6655b7 ; VA=00665574
c3_at 0x455c, 3, push dword fs:[eax] ; VA=00665579
c3_at 0x455f, 3, mov dword fs:[eax], esp ; VA=0066557C
c3_at 0x4562, 3, lea ecx, [byte ebp - 4] ; VA=0066557F
c3_at 0x4565, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00665582
c3_at 0x4567, 3, mov al, byte [byte ebp + 0x14] ; VA=00665584
c3_at 0x456a, 5, call near 0x40cbfc ; VA=00665587
c3_at 0x456f, 3, mov eax, dword [byte ebp - 4] ; VA=0066558C
c3_at 0x4572, 1, push eax ; VA=0066558F
c3_at 0x4573, 3, mov eax, dword [byte ebp + 0x10] ; VA=00665590
c3_at 0x4576, 1, push eax ; VA=00665593
c3_at 0x4577, 3, mov eax, dword [byte ebp + 0xc] ; VA=00665594
c3_at 0x457a, 1, push eax ; VA=00665597
c3_at 0x457b, 3, mov eax, dword [byte ebp + 8] ; VA=00665598
c3_at 0x457e, 1, push eax ; VA=0066559B
c3_at 0x457f, 5, call near 0x6654b0 ; VA=0066559C
c3_at 0x4584, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006655A1
c3_at 0x4586, 1, pop edx ; VA=006655A3
c3_at 0x4587, 1, pop ecx ; VA=006655A4
c3_at 0x4588, 1, pop ecx ; VA=006655A5
c3_at 0x4589, 3, mov dword fs:[eax], edx ; VA=006655A6
c3_at 0x458c, 5, push strict dword 0x6655be ; VA=006655A9
c3_at 0x4591, 3, lea eax, [byte ebp - 4] ; VA=006655AE
c3_at 0x4594, 5, call near 0x405400 ; VA=006655B1
c3_at 0x4599, 1, ret ; VA=006655B6
c3_at 0x459a, 5, jmp near 0x404d1c ; VA=006655B7
c3_at 0x459f, 2, jmp short 0x6655ae ; VA=006655BC
c3_at 0x45a1, 1, pop ecx ; VA=006655BE
c3_at 0x45a2, 1, pop ebp ; VA=006655BF
c3_at 0x45a3, 3, ret 0x10 ; VA=006655C0
    D7_linker_align 1
c3_at 0x45a7, 1, push ebp ; VA=006655C4
c3_at 0x45a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006655C5
c3_at 0x45aa, 2, push strict byte 0 ; VA=006655C7
c3_at 0x45ac, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006655C9
c3_at 0x45ae, 1, push ebp ; VA=006655CB
c3_at 0x45af, 5, push strict dword 0x665614 ; VA=006655CC
c3_at 0x45b4, 3, push dword fs:[eax] ; VA=006655D1
c3_at 0x45b7, 3, mov dword fs:[eax], esp ; VA=006655D4
c3_at 0x45ba, 3, fld dword [byte ebp + 0x14] ; VA=006655D7
c3_at 0x45bd, 3, add esp, strict byte -0xc ; VA=006655DA
c3_at 0x45c0, 3, db 0xdb,0x3c,0x24 ; VA=006655DD OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x45c3, 1, wait ; VA=006655E0
c3_at 0x45c4, 3, lea eax, [byte ebp - 4] ; VA=006655E1
c3_at 0x45c7, 5, call near 0x89a60c ; VA=006655E4
c3_at 0x45cc, 3, mov eax, dword [byte ebp - 4] ; VA=006655E9
c3_at 0x45cf, 1, push eax ; VA=006655EC
c3_at 0x45d0, 3, mov eax, dword [byte ebp + 0x10] ; VA=006655ED
c3_at 0x45d3, 1, push eax ; VA=006655F0
c3_at 0x45d4, 3, mov eax, dword [byte ebp + 0xc] ; VA=006655F1
c3_at 0x45d7, 1, push eax ; VA=006655F4
c3_at 0x45d8, 3, mov eax, dword [byte ebp + 8] ; VA=006655F5
c3_at 0x45db, 1, push eax ; VA=006655F8
c3_at 0x45dc, 5, call near 0x6654b0 ; VA=006655F9
c3_at 0x45e1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006655FE
c3_at 0x45e3, 1, pop edx ; VA=00665600
c3_at 0x45e4, 1, pop ecx ; VA=00665601
c3_at 0x45e5, 1, pop ecx ; VA=00665602
c3_at 0x45e6, 3, mov dword fs:[eax], edx ; VA=00665603
c3_at 0x45e9, 5, push strict dword 0x66561b ; VA=00665606
c3_at 0x45ee, 3, lea eax, [byte ebp - 4] ; VA=0066560B
c3_at 0x45f1, 5, call near 0x405400 ; VA=0066560E
c3_at 0x45f6, 1, ret ; VA=00665613
c3_at 0x45f7, 5, jmp near 0x404d1c ; VA=00665614
c3_at 0x45fc, 2, jmp short 0x66560b ; VA=00665619
c3_at 0x45fe, 1, pop ecx ; VA=0066561B
c3_at 0x45ff, 1, pop ebp ; VA=0066561C
c3_at 0x4600, 3, ret 0x10 ; VA=0066561D
c3_at 0x4603, 1, push ebp ; VA=00665620
c3_at 0x4604, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665621
c3_at 0x4606, 3, add esp, strict byte -8 ; VA=00665623
c3_at 0x4609, 1, push ebx ; VA=00665626
c3_at 0x460a, 1, push esi ; VA=00665627
c3_at 0x460b, 1, push edi ; VA=00665628
c3_at 0x460c, 5, call near 0x705944 ; VA=00665629
c3_at 0x4611, 3, mov edx, dword [byte ebp + 8] ; VA=0066562E
c3_at 0x4614, 5, call near 0x7060d8 ; VA=00665631
c3_at 0x4619, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00665636
c3_at 0x461b, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00665638
c3_at 0x461d, 2, je short 0x66568c ; VA=0066563A
c3_at 0x461f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066563C
c3_at 0x4621, 3, mov dword [byte ebp - 4], eax ; VA=0066563E
c3_at 0x4624, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00665641
c3_at 0x4626, 5, call near 0x7b1f4c ; VA=00665643
c3_at 0x462b, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00665648
c3_at 0x462d, 1, dec esi ; VA=0066564A
c3_at 0x462e, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0066564B
c3_at 0x4630, 2, jl short 0x665691 ; VA=0066564D
c3_at 0x4632, 1, inc esi ; VA=0066564F
c3_at 0x4633, 7, mov dword [byte ebp - 8], strict dword 0 ; VA=00665650
c3_at 0x463a, 3, mov edx, dword [byte ebp - 8] ; VA=00665657
c3_at 0x463d, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0066565A
c3_at 0x463f, 5, call near 0x7b1d58 ; VA=0066565C
c3_at 0x4644, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00665661
c3_at 0x4646, 6, mov eax, dword [dword ebx + 0xcc] ; VA=00665663
c3_at 0x464c, 5, call near 0x7d1cf8 ; VA=00665669
c3_at 0x4651, 2, c3rr 0x84, al, al ; test al, al ; VA=0066566E
c3_at 0x4653, 2, jne short 0x665684 ; VA=00665670
c3_at 0x4655, 6, mov eax, dword [dword ebx + 0xcc] ; VA=00665672
c3_at 0x465b, 5, call near 0x7d1824 ; VA=00665678
c3_at 0x4660, 2, c3rr 0x84, al, al ; test al, al ; VA=0066567D
c3_at 0x4662, 2, je short 0x665684 ; VA=0066567F
c3_at 0x4664, 3, inc dword [byte ebp - 4] ; VA=00665681
c3_at 0x4667, 3, inc dword [byte ebp - 8] ; VA=00665684
c3_at 0x466a, 1, dec esi ; VA=00665687
c3_at 0x466b, 2, jne short 0x665657 ; VA=00665688
c3_at 0x466d, 2, jmp short 0x665691 ; VA=0066568A
c3_at 0x466f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066568C
c3_at 0x4671, 3, mov dword [byte ebp - 4], eax ; VA=0066568E
c3_at 0x4674, 3, mov eax, dword [byte ebp - 4] ; VA=00665691
c3_at 0x4677, 1, pop edi ; VA=00665694
c3_at 0x4678, 1, pop esi ; VA=00665695
c3_at 0x4679, 1, pop ebx ; VA=00665696
c3_at 0x467a, 1, pop ecx ; VA=00665697
c3_at 0x467b, 1, pop ecx ; VA=00665698
c3_at 0x467c, 1, pop ebp ; VA=00665699
c3_at 0x467d, 3, ret 4 ; VA=0066569A
    D7_linker_align 3
c3_at 0x4683, 1, push ebp ; VA=006656A0
c3_at 0x4684, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006656A1
c3_at 0x4686, 5, call near 0x705944 ; VA=006656A3
c3_at 0x468b, 3, mov edx, dword [byte ebp + 8] ; VA=006656A8
c3_at 0x468e, 5, call near 0x7060d8 ; VA=006656AB
c3_at 0x4693, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006656B0
c3_at 0x4695, 2, je short 0x6656bd ; VA=006656B2
c3_at 0x4697, 3, mov dl, byte [byte ebp + 0xc] ; VA=006656B4
c3_at 0x469a, 6, mov byte [dword eax + 0x184], dl ; VA=006656B7
c3_at 0x46a0, 1, pop ebp ; VA=006656BD
c3_at 0x46a1, 3, ret 8 ; VA=006656BE
    D7_linker_align 3
c3_at 0x46a7, 1, push ebp ; VA=006656C4
c3_at 0x46a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006656C5
c3_at 0x46aa, 5, call near 0x705944 ; VA=006656C7
c3_at 0x46af, 3, mov edx, dword [byte ebp + 8] ; VA=006656CC
c3_at 0x46b2, 5, call near 0x7060d8 ; VA=006656CF
c3_at 0x46b7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006656D4
c3_at 0x46b9, 2, je short 0x6656e0 ; VA=006656D6
c3_at 0x46bb, 6, mov al, byte [dword eax + 0x184] ; VA=006656D8
c3_at 0x46c1, 2, jmp short 0x6656e2 ; VA=006656DE
c3_at 0x46c3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006656E0
c3_at 0x46c5, 1, pop ebp ; VA=006656E2
c3_at 0x46c6, 3, ret 4 ; VA=006656E3
    D7_linker_align 2
c3_at 0x46cb, 1, push ebp ; VA=006656E8
c3_at 0x46cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006656E9
c3_at 0x46ce, 5, call near 0x705944 ; VA=006656EB
c3_at 0x46d3, 3, mov edx, dword [byte ebp + 8] ; VA=006656F0
c3_at 0x46d6, 5, call near 0x7060d8 ; VA=006656F3
c3_at 0x46db, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006656F8
c3_at 0x46dd, 2, je short 0x665704 ; VA=006656FA
c3_at 0x46df, 3, mov edx, dword [byte ebp + 0xc] ; VA=006656FC
c3_at 0x46e2, 5, call near 0x7c02d8 ; VA=006656FF
c3_at 0x46e7, 1, pop ebp ; VA=00665704
c3_at 0x46e8, 3, ret 8 ; VA=00665705
c3_at 0x46eb, 1, push ebp ; VA=00665708
c3_at 0x46ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665709
c3_at 0x46ee, 5, call near 0x705944 ; VA=0066570B
c3_at 0x46f3, 3, mov edx, dword [byte ebp + 8] ; VA=00665710
c3_at 0x46f6, 5, call near 0x7060d8 ; VA=00665713
c3_at 0x46fb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665718
c3_at 0x46fd, 2, je short 0x665724 ; VA=0066571A
c3_at 0x46ff, 6, mov eax, dword [dword eax + 0xac] ; VA=0066571C
c3_at 0x4705, 2, jmp short 0x665729 ; VA=00665722
c3_at 0x4707, 5, mov eax, strict dword 1 ; VA=00665724
c3_at 0x470c, 1, pop ebp ; VA=00665729
c3_at 0x470d, 3, ret 4 ; VA=0066572A
    D7_linker_align 3
c3_at 0x4713, 1, push ebp ; VA=00665730
c3_at 0x4714, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665731
c3_at 0x4716, 1, push ebx ; VA=00665733
c3_at 0x4717, 1, push esi ; VA=00665734
c3_at 0x4718, 3, mov esi, dword [byte ebp + 0xc] ; VA=00665735
c3_at 0x471b, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00665738
c3_at 0x471d, 5, call near 0x705944 ; VA=0066573A
c3_at 0x4722, 3, mov edx, dword [byte ebp + 8] ; VA=0066573F
c3_at 0x4725, 5, call near 0x7060d8 ; VA=00665742
c3_at 0x472a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665747
c3_at 0x472c, 2, je short 0x66578c ; VA=00665749
c3_at 0x472e, 7, cmp dword [dword eax + 0x188], strict byte 0 ; VA=0066574B
c3_at 0x4735, 2, je short 0x66578c ; VA=00665752
c3_at 0x4737, 7, cmp dword [dword eax + 0x18c], strict byte 0 ; VA=00665754
c3_at 0x473e, 2, je short 0x66578c ; VA=0066575B
c3_at 0x4740, 6, mov edx, dword [dword eax + 0x188] ; VA=0066575D
c3_at 0x4746, 6, mov edx, dword [dword edx + 0xcc] ; VA=00665763
c3_at 0x474c, 6, mov edx, dword [dword edx + 0xf8] ; VA=00665769
c3_at 0x4752, 2, mov dword [esi], edx ; VA=0066576F
c3_at 0x4754, 6, mov eax, dword [dword eax + 0x18c] ; VA=00665771
c3_at 0x475a, 6, mov eax, dword [dword eax + 0xcc] ; VA=00665777
c3_at 0x4760, 6, mov eax, dword [dword eax + 0xf8] ; VA=0066577D
c3_at 0x4766, 3, mov edx, dword [byte ebp + 0x10] ; VA=00665783
c3_at 0x4769, 2, mov dword [edx], eax ; VA=00665786
c3_at 0x476b, 2, mov bl, strict byte 1 ; VA=00665788
c3_at 0x476d, 2, jmp short 0x665797 ; VA=0066578A
c3_at 0x476f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0066578C
c3_at 0x4771, 2, mov dword [esi], eax ; VA=0066578E
c3_at 0x4773, 3, mov eax, dword [byte ebp + 0x10] ; VA=00665790
c3_at 0x4776, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00665793
c3_at 0x4778, 2, mov dword [eax], edx ; VA=00665795
c3_at 0x477a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665797
c3_at 0x477c, 1, pop esi ; VA=00665799
c3_at 0x477d, 1, pop ebx ; VA=0066579A
c3_at 0x477e, 1, pop ebp ; VA=0066579B
c3_at 0x477f, 3, ret 0xc ; VA=0066579C
    D7_linker_align 1
c3_at 0x4783, 1, push ebp ; VA=006657A0
c3_at 0x4784, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006657A1
c3_at 0x4786, 1, push ebx ; VA=006657A3
c3_at 0x4787, 1, push esi ; VA=006657A4
c3_at 0x4788, 1, push edi ; VA=006657A5
c3_at 0x4789, 5, call near 0x705944 ; VA=006657A6
c3_at 0x478e, 3, mov edx, dword [byte ebp + 8] ; VA=006657AB
c3_at 0x4791, 5, call near 0x7060d8 ; VA=006657AE
c3_at 0x4796, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006657B3
c3_at 0x4798, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006657B5
c3_at 0x479a, 6, je near 0x66588b ; VA=006657B7
c3_at 0x47a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006657BD
c3_at 0x47a2, 5, call near 0x7b1f4c ; VA=006657BF
c3_at 0x47a7, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006657C4
c3_at 0x47a9, 1, dec esi ; VA=006657C6
c3_at 0x47aa, 3, cmp esi, strict byte 0 ; VA=006657C7
c3_at 0x47ad, 2, jl short 0x665841 ; VA=006657CA
c3_at 0x47af, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006657CC
c3_at 0x47b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006657CE
c3_at 0x47b3, 5, call near 0x7b1d58 ; VA=006657D0
c3_at 0x47b8, 6, mov edi, dword [dword eax + 0xcc] ; VA=006657D5
c3_at 0x47be, 6, mov edx, dword [dword ebx + 0x188] ; VA=006657DB
c3_at 0x47c4, 2, c3rr 0x85, edx, edx ; test edx, edx ; VA=006657E1
c3_at 0x47c6, 2, je short 0x6657fc ; VA=006657E3
c3_at 0x47c8, 6, mov eax, dword [dword edx + 0xcc] ; VA=006657E5
c3_at 0x47ce, 6, fld dword [dword eax + 0xf8] ; VA=006657EB
c3_at 0x47d4, 6, fcomp dword [dword edi + 0xf8] ; VA=006657F1
c3_at 0x47da, 2, fnstsw ax ; VA=006657F7
c3_at 0x47dc, 1, sahf ; VA=006657F9
c3_at 0x47dd, 2, jbe short 0x66580b ; VA=006657FA
c3_at 0x47df, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006657FC
c3_at 0x47e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006657FE
c3_at 0x47e3, 5, call near 0x7b1d58 ; VA=00665800
c3_at 0x47e8, 6, mov dword [dword ebx + 0x188], eax ; VA=00665805
c3_at 0x47ee, 6, mov edx, dword [dword ebx + 0x18c] ; VA=0066580B
c3_at 0x47f4, 2, c3rr 0x85, edx, edx ; test edx, edx ; VA=00665811
c3_at 0x47f6, 2, je short 0x66582c ; VA=00665813
c3_at 0x47f8, 6, mov eax, dword [dword edx + 0xcc] ; VA=00665815
c3_at 0x47fe, 6, fld dword [dword eax + 0xf8] ; VA=0066581B
c3_at 0x4804, 6, fcomp dword [dword edi + 0xf8] ; VA=00665821
c3_at 0x480a, 2, fnstsw ax ; VA=00665827
c3_at 0x480c, 1, sahf ; VA=00665829
c3_at 0x480d, 2, jae short 0x66583b ; VA=0066582A
c3_at 0x480f, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0066582C
c3_at 0x4811, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066582E
c3_at 0x4813, 5, call near 0x7b1d58 ; VA=00665830
c3_at 0x4818, 6, mov dword [dword ebx + 0x18c], eax ; VA=00665835
c3_at 0x481e, 1, dec esi ; VA=0066583B
c3_at 0x481f, 3, cmp esi, strict byte -1 ; VA=0066583C
c3_at 0x4822, 2, jne short 0x6657cc ; VA=0066583F
c3_at 0x4824, 6, mov eax, dword [dword ebx + 0x188] ; VA=00665841
c3_at 0x482a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665847
c3_at 0x482c, 2, jne short 0x665854 ; VA=00665849
c3_at 0x482e, 3, mov eax, dword [byte ebp + 0xc] ; VA=0066584B
c3_at 0x4831, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0066584E
c3_at 0x4833, 2, mov dword [eax], edx ; VA=00665850
c3_at 0x4835, 2, jmp short 0x665865 ; VA=00665852
c3_at 0x4837, 6, mov eax, dword [dword eax + 0xcc] ; VA=00665854
c3_at 0x483d, 6, mov eax, dword [dword eax + 0xf8] ; VA=0066585A
c3_at 0x4843, 3, mov edx, dword [byte ebp + 0xc] ; VA=00665860
c3_at 0x4846, 2, mov dword [edx], eax ; VA=00665863
c3_at 0x4848, 6, mov eax, dword [dword ebx + 0x18c] ; VA=00665865
c3_at 0x484e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0066586B
c3_at 0x4850, 2, jne short 0x665878 ; VA=0066586D
c3_at 0x4852, 3, mov eax, dword [byte ebp + 0x10] ; VA=0066586F
c3_at 0x4855, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00665872
c3_at 0x4857, 2, mov dword [eax], edx ; VA=00665874
c3_at 0x4859, 2, jmp short 0x665899 ; VA=00665876
c3_at 0x485b, 6, mov eax, dword [dword eax + 0xcc] ; VA=00665878
c3_at 0x4861, 6, mov eax, dword [dword eax + 0xf8] ; VA=0066587E
c3_at 0x4867, 3, mov edx, dword [byte ebp + 0x10] ; VA=00665884
c3_at 0x486a, 2, mov dword [edx], eax ; VA=00665887
c3_at 0x486c, 2, jmp short 0x665899 ; VA=00665889
c3_at 0x486e, 3, mov eax, dword [byte ebp + 0xc] ; VA=0066588B
c3_at 0x4871, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0066588E
c3_at 0x4873, 2, mov dword [eax], edx ; VA=00665890
c3_at 0x4875, 3, mov eax, dword [byte ebp + 0x10] ; VA=00665892
c3_at 0x4878, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00665895
c3_at 0x487a, 2, mov dword [eax], edx ; VA=00665897
c3_at 0x487c, 1, pop edi ; VA=00665899
c3_at 0x487d, 1, pop esi ; VA=0066589A
c3_at 0x487e, 1, pop ebx ; VA=0066589B
c3_at 0x487f, 1, pop ebp ; VA=0066589C
c3_at 0x4880, 3, ret 0xc ; VA=0066589D
c3_at 0x4883, 1, push ebp ; VA=006658A0
c3_at 0x4884, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006658A1
c3_at 0x4886, 5, call near 0x705944 ; VA=006658A3
c3_at 0x488b, 3, mov edx, dword [byte ebp + 8] ; VA=006658A8
c3_at 0x488e, 5, call near 0x7060d8 ; VA=006658AB
c3_at 0x4893, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006658B0
c3_at 0x4895, 2, je short 0x6658b9 ; VA=006658B2
c3_at 0x4897, 5, call near 0x7bff88 ; VA=006658B4
c3_at 0x489c, 1, pop ebp ; VA=006658B9
c3_at 0x489d, 3, ret 4 ; VA=006658BA
    D7_linker_align 3
c3_at 0x48a3, 1, push ebp ; VA=006658C0
c3_at 0x48a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006658C1
c3_at 0x48a6, 5, call near 0x705944 ; VA=006658C3
c3_at 0x48ab, 3, mov edx, dword [byte ebp + 8] ; VA=006658C8
c3_at 0x48ae, 5, call near 0x7060d8 ; VA=006658CB
c3_at 0x48b3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006658D0
c3_at 0x48b5, 2, je short 0x6658d9 ; VA=006658D2
c3_at 0x48b7, 5, call near 0x7b3958 ; VA=006658D4
c3_at 0x48bc, 1, pop ebp ; VA=006658D9
c3_at 0x48bd, 3, ret 4 ; VA=006658DA
    D7_linker_align 3
c3_at 0x48c3, 1, push ebp ; VA=006658E0
c3_at 0x48c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006658E1
c3_at 0x48c6, 5, call near 0x705944 ; VA=006658E3
c3_at 0x48cb, 3, mov edx, dword [byte ebp + 8] ; VA=006658E8
c3_at 0x48ce, 5, call near 0x7060d8 ; VA=006658EB
c3_at 0x48d3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006658F0
c3_at 0x48d5, 2, je short 0x6658f9 ; VA=006658F2
c3_at 0x48d7, 5, call near 0x7b3a80 ; VA=006658F4
c3_at 0x48dc, 1, pop ebp ; VA=006658F9
c3_at 0x48dd, 3, ret 4 ; VA=006658FA
    D7_linker_align 3
c3_at 0x48e3, 1, push ebp ; VA=00665900
c3_at 0x48e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665901
c3_at 0x48e6, 1, push ebx ; VA=00665903
c3_at 0x48e7, 5, call near 0x705944 ; VA=00665904
c3_at 0x48ec, 3, mov edx, dword [byte ebp + 8] ; VA=00665909
c3_at 0x48ef, 5, call near 0x7060d8 ; VA=0066590C
c3_at 0x48f4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00665911
c3_at 0x48f6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00665913
c3_at 0x48f8, 2, je short 0x665924 ; VA=00665915
c3_at 0x48fa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665917
c3_at 0x48fc, 5, call near 0x7b049c ; VA=00665919
c3_at 0x4901, 4, movzx eax, byte [byte eax + 0x1c] ; VA=0066591E
c3_at 0x4905, 2, jmp short 0x665926 ; VA=00665922
c3_at 0x4907, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665924
c3_at 0x4909, 1, pop ebx ; VA=00665926
c3_at 0x490a, 1, pop ebp ; VA=00665927
c3_at 0x490b, 3, ret 4 ; VA=00665928
    db 0x90 ; Delphi code fill between installed routines before sub_0066592C
c3_at 0x490f, 1, push ebp ; VA=0066592C
c3_at 0x4910, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0066592D
c3_at 0x4912, 3, add esp, strict byte -0x18 ; VA=0066592F
c3_at 0x4915, 1, push ebx ; VA=00665932
c3_at 0x4916, 1, push esi ; VA=00665933
c3_at 0x4917, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665934
c3_at 0x4919, 3, mov dword [byte ebp - 0x18], eax ; VA=00665936
c3_at 0x491c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665939
c3_at 0x491e, 1, push ebp ; VA=0066593B
c3_at 0x491f, 5, push strict dword 0x665a43 ; VA=0066593C
c3_at 0x4924, 3, push dword fs:[eax] ; VA=00665941
c3_at 0x4927, 3, mov dword fs:[eax], esp ; VA=00665944
c3_at 0x492a, 5, call near 0x705944 ; VA=00665947
c3_at 0x492f, 3, mov edx, dword [byte ebp + 8] ; VA=0066594C
c3_at 0x4932, 5, call near 0x7060d8 ; VA=0066594F
c3_at 0x4937, 3, mov dword [byte ebp - 4], eax ; VA=00665954
c3_at 0x493a, 5, call near 0x705944 ; VA=00665957
c3_at 0x493f, 3, mov edx, dword [byte ebp + 0xc] ; VA=0066595C
c3_at 0x4942, 5, call near 0x7060d8 ; VA=0066595F
c3_at 0x4947, 3, mov dword [byte ebp - 8], eax ; VA=00665964
c3_at 0x494a, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=00665967
c3_at 0x494e, 6, je near 0x665a2d ; VA=0066596B
c3_at 0x4954, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=00665971
c3_at 0x4958, 6, je near 0x665a2d ; VA=00665975
c3_at 0x495e, 3, mov eax, dword [byte ebp - 8] ; VA=0066597B
c3_at 0x4961, 5, call near 0x7b1f4c ; VA=0066597E
c3_at 0x4966, 3, mov dword [byte ebp - 0x14], eax ; VA=00665983
c3_at 0x4969, 7, mov dword [byte ebp - 0x10], strict dword 0xffffffff ; VA=00665986
c3_at 0x4970, 3, mov eax, dword [byte ebp - 4] ; VA=0066598D
c3_at 0x4973, 5, call near 0x7b1f4c ; VA=00665990
c3_at 0x4978, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00665995
c3_at 0x497a, 1, dec esi ; VA=00665997
c3_at 0x497b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00665998
c3_at 0x497d, 6, jl near 0x665a2d ; VA=0066599A
c3_at 0x4983, 1, inc esi ; VA=006659A0
c3_at 0x4984, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006659A1
c3_at 0x4986, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006659A3
c3_at 0x4988, 3, mov eax, dword [byte ebp - 4] ; VA=006659A5
c3_at 0x498b, 5, call near 0x7b1d58 ; VA=006659A8
c3_at 0x4990, 3, mov dword [byte ebp - 0xc], eax ; VA=006659AD
c3_at 0x4993, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006659B0
c3_at 0x4995, 1, cdq ; VA=006659B2
c3_at 0x4996, 3, idiv dword [byte ebp - 0x14] ; VA=006659B3
c3_at 0x4999, 3, mov eax, dword [byte ebp - 8] ; VA=006659B6
c3_at 0x499c, 5, call near 0x7b1d58 ; VA=006659B9
c3_at 0x49a1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006659BE
c3_at 0x49a3, 2, je short 0x665a25 ; VA=006659C0
c3_at 0x49a5, 6, mov edx, dword [dword 0x8fcb10] ; VA=006659C2
c3_at 0x49ab, 2, mov dword [edx], eax ; VA=006659C8
c3_at 0x49ad, 3, lea ecx, [byte ebp - 0x18] ; VA=006659CA
c3_at 0x49b0, 3, mov eax, dword [byte ebp - 0xc] ; VA=006659CD
c3_at 0x49b3, 6, mov eax, dword [dword eax + 0xc8] ; VA=006659D0
c3_at 0x49b9, 3, mov eax, dword [byte eax + 0x28] ; VA=006659D6
c3_at 0x49bc, 3, mov eax, dword [byte eax + 0x10] ; VA=006659D9
c3_at 0x49bf, 3, mov edx, dword [byte ebp - 0x10] ; VA=006659DC
c3_at 0x49c2, 5, call near 0x863e74 ; VA=006659DF
c3_at 0x49c7, 3, mov eax, dword [byte ebp - 0x18] ; VA=006659E4
c3_at 0x49ca, 3, mov edx, dword [byte ebp + 0x10] ; VA=006659E7
c3_at 0x49cd, 5, call near 0x40be30 ; VA=006659EA
c3_at 0x49d2, 2, c3rr 0x84, al, al ; test al, al ; VA=006659EF
c3_at 0x49d4, 2, je short 0x665a00 ; VA=006659F1
c3_at 0x49d6, 3, mov edx, dword [byte ebp - 0x10] ; VA=006659F3
c3_at 0x49d9, 3, mov eax, dword [byte ebp - 0xc] ; VA=006659F6
c3_at 0x49dc, 5, call near 0x7ca4f8 ; VA=006659F9
c3_at 0x49e1, 2, jmp short 0x665a25 ; VA=006659FE
c3_at 0x49e3, 3, mov eax, dword [byte ebp - 0xc] ; VA=00665A00
c3_at 0x49e6, 6, mov eax, dword [dword eax + 0xc8] ; VA=00665A03
c3_at 0x49ec, 3, mov eax, dword [byte eax + 0x28] ; VA=00665A09
c3_at 0x49ef, 3, mov eax, dword [byte eax + 0x10] ; VA=00665A0C
c3_at 0x49f2, 3, mov edx, dword [byte ebp + 0x10] ; VA=00665A0F
c3_at 0x49f5, 5, call near 0x863c3c ; VA=00665A12
c3_at 0x49fa, 3, mov dword [byte ebp - 0x10], eax ; VA=00665A17
c3_at 0x49fd, 3, mov edx, dword [byte ebp - 0x10] ; VA=00665A1A
c3_at 0x4a00, 3, mov eax, dword [byte ebp - 0xc] ; VA=00665A1D
c3_at 0x4a03, 5, call near 0x7ca4f8 ; VA=00665A20
c3_at 0x4a08, 1, inc ebx ; VA=00665A25
c3_at 0x4a09, 1, dec esi ; VA=00665A26
c3_at 0x4a0a, 6, jne near 0x6659a3 ; VA=00665A27
c3_at 0x4a10, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665A2D
c3_at 0x4a12, 1, pop edx ; VA=00665A2F
c3_at 0x4a13, 1, pop ecx ; VA=00665A30
c3_at 0x4a14, 1, pop ecx ; VA=00665A31
c3_at 0x4a15, 3, mov dword fs:[eax], edx ; VA=00665A32
c3_at 0x4a18, 5, push strict dword 0x665a4a ; VA=00665A35
c3_at 0x4a1d, 3, lea eax, [byte ebp - 0x18] ; VA=00665A3A
c3_at 0x4a20, 5, call near 0x405400 ; VA=00665A3D
c3_at 0x4a25, 1, ret ; VA=00665A42
opaque 0x4a26, 0x264e43, 0xf
    db 0x8b, 0xc0 ; Delphi code fill between installed routines before GetGroupBVRayCastIntersectedByHandle
c3_at 0x4a37, 1, push ebp ; VA=00665A54
c3_at 0x4a38, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665A55
c3_at 0x4a3a, 5, call near 0x705944 ; VA=00665A57
c3_at 0x4a3f, 3, mov edx, dword [byte ebp + 8] ; VA=00665A5C
c3_at 0x4a42, 5, call near 0x7060d8 ; VA=00665A5F
c3_at 0x4a47, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665A64
c3_at 0x4a49, 2, je short 0x665a70 ; VA=00665A66
c3_at 0x4a4b, 6, mov eax, dword [dword eax + 0x19c] ; VA=00665A68
c3_at 0x4a51, 2, jmp short 0x665a72 ; VA=00665A6E
c3_at 0x4a53, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665A70
c3_at 0x4a55, 1, pop ebp ; VA=00665A72
c3_at 0x4a56, 3, ret 4 ; VA=00665A73
    D7_linker_align 2
c3_at 0x4a5b, 1, push ebp ; VA=00665A78
c3_at 0x4a5c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665A79
c3_at 0x4a5e, 1, push ebx ; VA=00665A7B
c3_at 0x4a5f, 1, push esi ; VA=00665A7C
c3_at 0x4a60, 3, mov esi, dword [byte ebp + 8] ; VA=00665A7D
c3_at 0x4a63, 5, call near 0x705944 ; VA=00665A80
c3_at 0x4a68, 3, mov edx, dword [byte ebp + 0xc] ; VA=00665A85
c3_at 0x4a6b, 5, call near 0x7060d8 ; VA=00665A88
c3_at 0x4a70, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00665A8D
c3_at 0x4a72, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00665A8F
c3_at 0x4a74, 2, je short 0x665aae ; VA=00665A91
c3_at 0x4a76, 7, cmp dword [dword ebx + 0x1a8], strict byte 0 ; VA=00665A93
c3_at 0x4a7d, 2, jl short 0x665aae ; VA=00665A9A
c3_at 0x4a7f, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=00665A9C
c3_at 0x4a81, 6, mov edx, dword [dword ebx + 0x1a8] ; VA=00665A9E
c3_at 0x4a87, 3, mov eax, dword [byte ebx + 0x18] ; VA=00665AA4
c3_at 0x4a8a, 5, call near 0x863e74 ; VA=00665AA7
c3_at 0x4a8f, 2, jmp short 0x665ab5 ; VA=00665AAC
c3_at 0x4a91, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00665AAE
c3_at 0x4a93, 5, call near 0x405400 ; VA=00665AB0
c3_at 0x4a98, 1, pop esi ; VA=00665AB5
c3_at 0x4a99, 1, pop ebx ; VA=00665AB6
c3_at 0x4a9a, 1, pop ebp ; VA=00665AB7
c3_at 0x4a9b, 3, ret 8 ; VA=00665AB8
    D7_linker_align 1
c3_at 0x4a9f, 1, push ebp ; VA=00665ABC
c3_at 0x4aa0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665ABD
c3_at 0x4aa2, 2, push strict byte 0 ; VA=00665ABF
c3_at 0x4aa4, 1, push ebx ; VA=00665AC1
c3_at 0x4aa5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665AC2
c3_at 0x4aa7, 1, push ebp ; VA=00665AC4
c3_at 0x4aa8, 5, push strict dword 0x665b46 ; VA=00665AC5
c3_at 0x4aad, 3, push dword fs:[eax] ; VA=00665ACA
c3_at 0x4ab0, 3, mov dword fs:[eax], esp ; VA=00665ACD
c3_at 0x4ab3, 5, call near 0x705944 ; VA=00665AD0
c3_at 0x4ab8, 3, mov edx, dword [byte ebp + 8] ; VA=00665AD5
c3_at 0x4abb, 5, call near 0x7060d8 ; VA=00665AD8
c3_at 0x4ac0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00665ADD
c3_at 0x4ac2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00665ADF
c3_at 0x4ac4, 2, je short 0x665b30 ; VA=00665AE1
c3_at 0x4ac6, 6, fld dword [dword ebx + 0x1a4] ; VA=00665AE3
c3_at 0x4acc, 6, fcomp dword [dword 0x665b54] ; VA=00665AE9
c3_at 0x4ad2, 2, fnstsw ax ; VA=00665AEF
c3_at 0x4ad4, 1, sahf ; VA=00665AF1
c3_at 0x4ad5, 2, jb short 0x665b23 ; VA=00665AF2
c3_at 0x4ad7, 3, lea ecx, [byte ebp - 4] ; VA=00665AF4
c3_at 0x4ada, 6, mov edx, dword [dword ebx + 0x1a8] ; VA=00665AF7
c3_at 0x4ae0, 3, mov eax, dword [byte ebx + 0x18] ; VA=00665AFD
c3_at 0x4ae3, 5, call near 0x863e74 ; VA=00665B00
c3_at 0x4ae8, 3, mov eax, dword [byte ebp - 4] ; VA=00665B05
c3_at 0x4aeb, 3, mov edx, dword [byte ebp + 0xc] ; VA=00665B08
c3_at 0x4aee, 5, call near 0x40be30 ; VA=00665B0B
c3_at 0x4af3, 2, c3rr 0x84, al, al ; test al, al ; VA=00665B10
c3_at 0x4af5, 2, jne short 0x665b30 ; VA=00665B12
c3_at 0x4af7, 3, push dword [byte ebp + 0x10] ; VA=00665B14
c3_at 0x4afa, 3, mov edx, dword [byte ebp + 0xc] ; VA=00665B17
c3_at 0x4afd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665B1A
c3_at 0x4aff, 5, call near 0x7b2058 ; VA=00665B1C
c3_at 0x4b04, 2, jmp short 0x665b30 ; VA=00665B21
c3_at 0x4b06, 3, push dword [byte ebp + 0x10] ; VA=00665B23
c3_at 0x4b09, 3, mov edx, dword [byte ebp + 0xc] ; VA=00665B26
c3_at 0x4b0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665B29
c3_at 0x4b0e, 5, call near 0x7b2058 ; VA=00665B2B
c3_at 0x4b13, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665B30
c3_at 0x4b15, 1, pop edx ; VA=00665B32
c3_at 0x4b16, 1, pop ecx ; VA=00665B33
c3_at 0x4b17, 1, pop ecx ; VA=00665B34
c3_at 0x4b18, 3, mov dword fs:[eax], edx ; VA=00665B35
c3_at 0x4b1b, 5, push strict dword 0x665b4d ; VA=00665B38
c3_at 0x4b20, 3, lea eax, [byte ebp - 4] ; VA=00665B3D
c3_at 0x4b23, 5, call near 0x405400 ; VA=00665B40
c3_at 0x4b28, 1, ret ; VA=00665B45
c3_at 0x4b29, 5, jmp near 0x404d1c ; VA=00665B46
c3_at 0x4b2e, 2, jmp short 0x665b3d ; VA=00665B4B
c3_at 0x4b30, 1, pop ebx ; VA=00665B4D
c3_at 0x4b31, 1, pop ecx ; VA=00665B4E
c3_at 0x4b32, 1, pop ebp ; VA=00665B4F
c3_at 0x4b33, 3, ret 0xc ; VA=00665B50
    db 0x0 ; trailer@00665b53.GroupDelayExecuteStateByHandle
    db 0x0, 0x0, 0x0, 0x0 ; literal@00665b54.GroupDelayExecuteStateByHandle
c3_at 0x4b3b, 1, push ebp ; VA=00665B58
c3_at 0x4b3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665B59
c3_at 0x4b3e, 5, call near 0x705944 ; VA=00665B5B
c3_at 0x4b43, 3, mov edx, dword [byte ebp + 8] ; VA=00665B60
c3_at 0x4b46, 5, call near 0x7060d8 ; VA=00665B63
c3_at 0x4b4b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665B68
c3_at 0x4b4d, 2, je short 0x665b71 ; VA=00665B6A
c3_at 0x4b4f, 5, call near 0x7b20d8 ; VA=00665B6C
c3_at 0x4b54, 1, pop ebp ; VA=00665B71
c3_at 0x4b55, 3, ret 4 ; VA=00665B72
    D7_linker_align 3
c3_at 0x4b5b, 1, push ebp ; VA=00665B78
c3_at 0x4b5c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665B79
c3_at 0x4b5e, 5, call near 0x705944 ; VA=00665B7B
c3_at 0x4b63, 3, mov edx, dword [byte ebp + 8] ; VA=00665B80
c3_at 0x4b66, 5, call near 0x7060d8 ; VA=00665B83
c3_at 0x4b6b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665B88
c3_at 0x4b6d, 2, je short 0x665b95 ; VA=00665B8A
c3_at 0x4b6f, 3, mov eax, dword [byte eax + 0x14] ; VA=00665B8C
c3_at 0x4b72, 3, mov dl, byte [byte ebp + 0xc] ; VA=00665B8F
c3_at 0x4b75, 3, mov byte [byte eax + 0x60], dl ; VA=00665B92
c3_at 0x4b78, 1, pop ebp ; VA=00665B95
c3_at 0x4b79, 3, ret 8 ; VA=00665B96
    D7_linker_align 3
c3_at 0x4b7f, 1, push ebp ; VA=00665B9C
c3_at 0x4b80, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665B9D
c3_at 0x4b82, 5, call near 0x705944 ; VA=00665B9F
c3_at 0x4b87, 3, mov edx, dword [byte ebp + 8] ; VA=00665BA4
c3_at 0x4b8a, 5, call near 0x7060d8 ; VA=00665BA7
c3_at 0x4b8f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665BAC
c3_at 0x4b91, 2, je short 0x665bb8 ; VA=00665BAE
c3_at 0x4b93, 3, mov eax, dword [byte eax + 0x14] ; VA=00665BB0
c3_at 0x4b96, 3, mov al, byte [byte eax + 0x60] ; VA=00665BB3
c3_at 0x4b99, 2, jmp short 0x665bba ; VA=00665BB6
c3_at 0x4b9b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665BB8
c3_at 0x4b9d, 1, pop ebp ; VA=00665BBA
c3_at 0x4b9e, 3, ret 4 ; VA=00665BBB
    D7_linker_align 2
c3_at 0x4ba3, 1, push ebp ; VA=00665BC0
c3_at 0x4ba4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665BC1
c3_at 0x4ba6, 5, call near 0x705944 ; VA=00665BC3
c3_at 0x4bab, 3, mov edx, dword [byte ebp + 8] ; VA=00665BC8
c3_at 0x4bae, 5, call near 0x7060d8 ; VA=00665BCB
c3_at 0x4bb3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665BD0
c3_at 0x4bb5, 2, je short 0x665bdc ; VA=00665BD2
c3_at 0x4bb7, 3, mov eax, dword [byte eax + 0x14] ; VA=00665BD4
c3_at 0x4bba, 5, call near 0x7c1edc ; VA=00665BD7
c3_at 0x4bbf, 1, pop ebp ; VA=00665BDC
c3_at 0x4bc0, 3, ret 4 ; VA=00665BDD
c3_at 0x4bc3, 1, push ebp ; VA=00665BE0
c3_at 0x4bc4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665BE1
c3_at 0x4bc6, 5, call near 0x705944 ; VA=00665BE3
c3_at 0x4bcb, 3, mov edx, dword [byte ebp + 8] ; VA=00665BE8
c3_at 0x4bce, 5, call near 0x7060d8 ; VA=00665BEB
c3_at 0x4bd3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665BF0
c3_at 0x4bd5, 2, je short 0x665bfc ; VA=00665BF2
c3_at 0x4bd7, 3, mov eax, dword [byte eax + 0x14] ; VA=00665BF4
c3_at 0x4bda, 5, call near 0x7c1f90 ; VA=00665BF7
c3_at 0x4bdf, 1, pop ebp ; VA=00665BFC
c3_at 0x4be0, 3, ret 4 ; VA=00665BFD
c3_at 0x4be3, 1, push ebp ; VA=00665C00
c3_at 0x4be4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665C01
c3_at 0x4be6, 5, call near 0x705944 ; VA=00665C03
c3_at 0x4beb, 3, mov edx, dword [byte ebp + 8] ; VA=00665C08
c3_at 0x4bee, 5, call near 0x7060d8 ; VA=00665C0B
c3_at 0x4bf3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665C10
c3_at 0x4bf5, 2, je short 0x665c19 ; VA=00665C12
c3_at 0x4bf7, 3, mov eax, dword [byte eax + 8] ; VA=00665C14
c3_at 0x4bfa, 2, jmp short 0x665c1b ; VA=00665C17
c3_at 0x4bfc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665C19
c3_at 0x4bfe, 1, pop ebp ; VA=00665C1B
c3_at 0x4bff, 3, ret 4 ; VA=00665C1C
    D7_linker_align 1
c3_at 0x4c03, 1, push ebp ; VA=00665C20
c3_at 0x4c04, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665C21
c3_at 0x4c06, 5, call near 0x705944 ; VA=00665C23
c3_at 0x4c0b, 3, mov edx, dword [byte ebp + 8] ; VA=00665C28
c3_at 0x4c0e, 5, call near 0x7060d8 ; VA=00665C2B
c3_at 0x4c13, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665C30
c3_at 0x4c15, 2, je short 0x665c42 ; VA=00665C32
c3_at 0x4c17, 3, mov ecx, dword [byte ebp + 0x10] ; VA=00665C34
c3_at 0x4c1a, 3, mov edx, dword [byte ebp + 0xc] ; VA=00665C37
c3_at 0x4c1d, 3, mov eax, dword [byte eax + 0x14] ; VA=00665C3A
c3_at 0x4c20, 5, call near 0x7c1578 ; VA=00665C3D
c3_at 0x4c25, 1, pop ebp ; VA=00665C42
c3_at 0x4c26, 3, ret 0xc ; VA=00665C43
    D7_linker_align 2
c3_at 0x4c2b, 1, push ebp ; VA=00665C48
c3_at 0x4c2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665C49
c3_at 0x4c2e, 5, call near 0x705944 ; VA=00665C4B
c3_at 0x4c33, 3, mov edx, dword [byte ebp + 8] ; VA=00665C50
c3_at 0x4c36, 5, call near 0x7060d8 ; VA=00665C53
c3_at 0x4c3b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665C58
c3_at 0x4c3d, 2, je short 0x665c65 ; VA=00665C5A
c3_at 0x4c3f, 3, mov dl, byte [byte ebp + 0xc] ; VA=00665C5C
c3_at 0x4c42, 6, mov byte [dword eax + 0x1ac], dl ; VA=00665C5F
c3_at 0x4c48, 1, pop ebp ; VA=00665C65
c3_at 0x4c49, 3, ret 8 ; VA=00665C66
    D7_linker_align 3
c3_at 0x4c4f, 1, push ebp ; VA=00665C6C
c3_at 0x4c50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00665C6D
c3_at 0x4c52, 5, call near 0x705944 ; VA=00665C6F
c3_at 0x4c57, 3, mov edx, dword [byte ebp + 8] ; VA=00665C74
c3_at 0x4c5a, 5, call near 0x7060d8 ; VA=00665C77
c3_at 0x4c5f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00665C7C
c3_at 0x4c61, 2, je short 0x665c88 ; VA=00665C7E
c3_at 0x4c63, 6, mov al, byte [dword eax + 0x1ac] ; VA=00665C80
c3_at 0x4c69, 2, jmp short 0x665c8a ; VA=00665C86
c3_at 0x4c6b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00665C88
c3_at 0x4c6d, 1, pop ebp ; VA=00665C8A
c3_at 0x4c6e, 3, ret 4 ; VA=00665C8B
    D7_linker_align 2
opaque 0x4c73, 0x265090, 0x2e
    D7_linker_align 2
opaque 0x4ca3, 0x2650c0, 0x8
c3_at 0x4cab, 1, push ebx ; VA=00665CC8
c3_at 0x4cac, 1, push esi ; VA=00665CC9
c3_at 0x4cad, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00665CCA
c3_at 0x4caf, 5, mov ecx, strict dword 0x673ea0 ; VA=00665CCC
c3_at 0x4cb4, 5, mov edx, strict dword 0x668718 ; VA=00665CD1
c3_at 0x4cb9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665CD6
c3_at 0x4cbb, 2, mov esi, dword [eax] ; VA=00665CD8
c3_at 0x4cbd, 3, call dword [byte esi + 0x30] ; VA=00665CDA
c3_at 0x4cc0, 5, mov ecx, strict dword 0x673ec8 ; VA=00665CDD
c3_at 0x4cc5, 5, mov edx, strict dword 0x668760 ; VA=00665CE2
c3_at 0x4cca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665CE7
c3_at 0x4ccc, 2, mov esi, dword [eax] ; VA=00665CE9
c3_at 0x4cce, 3, call dword [byte esi + 0x30] ; VA=00665CEB
c3_at 0x4cd1, 5, mov ecx, strict dword 0x673ef0 ; VA=00665CEE
c3_at 0x4cd6, 5, mov edx, strict dword 0x66879c ; VA=00665CF3
c3_at 0x4cdb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665CF8
c3_at 0x4cdd, 2, mov esi, dword [eax] ; VA=00665CFA
c3_at 0x4cdf, 3, call dword [byte esi + 0x30] ; VA=00665CFC
c3_at 0x4ce2, 5, mov ecx, strict dword 0x673f18 ; VA=00665CFF
c3_at 0x4ce7, 5, mov edx, strict dword 0x6687e0 ; VA=00665D04
c3_at 0x4cec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665D09
c3_at 0x4cee, 2, mov esi, dword [eax] ; VA=00665D0B
c3_at 0x4cf0, 3, call dword [byte esi + 0x30] ; VA=00665D0D
c3_at 0x4cf3, 5, mov ecx, strict dword 0x673f3c ; VA=00665D10
c3_at 0x4cf8, 5, mov edx, strict dword 0x668820 ; VA=00665D15
c3_at 0x4cfd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665D1A
c3_at 0x4cff, 2, mov esi, dword [eax] ; VA=00665D1C
c3_at 0x4d01, 3, call dword [byte esi + 0x30] ; VA=00665D1E
c3_at 0x4d04, 5, mov ecx, strict dword 0x673f64 ; VA=00665D21
c3_at 0x4d09, 5, mov edx, strict dword 0x668864 ; VA=00665D26
c3_at 0x4d0e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665D2B
c3_at 0x4d10, 2, mov esi, dword [eax] ; VA=00665D2D
c3_at 0x4d12, 3, call dword [byte esi + 0x30] ; VA=00665D2F
c3_at 0x4d15, 5, mov ecx, strict dword 0x673f90 ; VA=00665D32
c3_at 0x4d1a, 5, mov edx, strict dword 0x6688a4 ; VA=00665D37
c3_at 0x4d1f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665D3C
c3_at 0x4d21, 2, mov esi, dword [eax] ; VA=00665D3E
c3_at 0x4d23, 3, call dword [byte esi + 0x30] ; VA=00665D40
c3_at 0x4d26, 5, mov ecx, strict dword 0x673fb4 ; VA=00665D43
c3_at 0x4d2b, 5, mov edx, strict dword 0x6688e4 ; VA=00665D48
c3_at 0x4d30, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665D4D
c3_at 0x4d32, 2, mov esi, dword [eax] ; VA=00665D4F
c3_at 0x4d34, 3, call dword [byte esi + 0x30] ; VA=00665D51
c3_at 0x4d37, 5, mov ecx, strict dword 0x673fdc ; VA=00665D54
c3_at 0x4d3c, 5, mov edx, strict dword 0x66892c ; VA=00665D59
c3_at 0x4d41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665D5E
c3_at 0x4d43, 2, mov esi, dword [eax] ; VA=00665D60
c3_at 0x4d45, 3, call dword [byte esi + 0x30] ; VA=00665D62
c3_at 0x4d48, 5, mov ecx, strict dword 0x674004 ; VA=00665D65
c3_at 0x4d4d, 5, mov edx, strict dword 0x668974 ; VA=00665D6A
c3_at 0x4d52, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665D6F
c3_at 0x4d54, 2, mov esi, dword [eax] ; VA=00665D71
c3_at 0x4d56, 3, call dword [byte esi + 0x30] ; VA=00665D73
c3_at 0x4d59, 5, mov ecx, strict dword 0x67402c ; VA=00665D76
c3_at 0x4d5e, 5, mov edx, strict dword 0x6689b0 ; VA=00665D7B
c3_at 0x4d63, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665D80
c3_at 0x4d65, 2, mov esi, dword [eax] ; VA=00665D82
c3_at 0x4d67, 3, call dword [byte esi + 0x30] ; VA=00665D84
c3_at 0x4d6a, 5, mov ecx, strict dword 0x674050 ; VA=00665D87
c3_at 0x4d6f, 5, mov edx, strict dword 0x6689f0 ; VA=00665D8C
c3_at 0x4d74, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665D91
c3_at 0x4d76, 2, mov esi, dword [eax] ; VA=00665D93
c3_at 0x4d78, 3, call dword [byte esi + 0x30] ; VA=00665D95
c3_at 0x4d7b, 5, mov ecx, strict dword 0x674078 ; VA=00665D98
c3_at 0x4d80, 5, mov edx, strict dword 0x668a34 ; VA=00665D9D
c3_at 0x4d85, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665DA2
c3_at 0x4d87, 2, mov esi, dword [eax] ; VA=00665DA4
c3_at 0x4d89, 3, call dword [byte esi + 0x30] ; VA=00665DA6
c3_at 0x4d8c, 5, mov ecx, strict dword 0x6740a4 ; VA=00665DA9
c3_at 0x4d91, 5, mov edx, strict dword 0x668a74 ; VA=00665DAE
c3_at 0x4d96, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665DB3
c3_at 0x4d98, 2, mov esi, dword [eax] ; VA=00665DB5
c3_at 0x4d9a, 3, call dword [byte esi + 0x30] ; VA=00665DB7
c3_at 0x4d9d, 5, mov ecx, strict dword 0x6740cc ; VA=00665DBA
c3_at 0x4da2, 5, mov edx, strict dword 0x668ab8 ; VA=00665DBF
c3_at 0x4da7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665DC4
c3_at 0x4da9, 2, mov esi, dword [eax] ; VA=00665DC6
c3_at 0x4dab, 3, call dword [byte esi + 0x30] ; VA=00665DC8
c3_at 0x4dae, 5, mov ecx, strict dword 0x6740f0 ; VA=00665DCB
c3_at 0x4db3, 5, mov edx, strict dword 0x668af8 ; VA=00665DD0
c3_at 0x4db8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665DD5
c3_at 0x4dba, 2, mov esi, dword [eax] ; VA=00665DD7
c3_at 0x4dbc, 3, call dword [byte esi + 0x30] ; VA=00665DD9
c3_at 0x4dbf, 5, mov ecx, strict dword 0x674118 ; VA=00665DDC
c3_at 0x4dc4, 5, mov edx, strict dword 0x668b40 ; VA=00665DE1
c3_at 0x4dc9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665DE6
c3_at 0x4dcb, 2, mov esi, dword [eax] ; VA=00665DE8
c3_at 0x4dcd, 3, call dword [byte esi + 0x30] ; VA=00665DEA
c3_at 0x4dd0, 5, mov ecx, strict dword 0x67413c ; VA=00665DED
c3_at 0x4dd5, 5, mov edx, strict dword 0x668b78 ; VA=00665DF2
c3_at 0x4dda, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665DF7
c3_at 0x4ddc, 2, mov esi, dword [eax] ; VA=00665DF9
c3_at 0x4dde, 3, call dword [byte esi + 0x30] ; VA=00665DFB
c3_at 0x4de1, 5, mov ecx, strict dword 0x674150 ; VA=00665DFE
c3_at 0x4de6, 5, mov edx, strict dword 0x668bb0 ; VA=00665E03
c3_at 0x4deb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665E08
c3_at 0x4ded, 2, mov esi, dword [eax] ; VA=00665E0A
c3_at 0x4def, 3, call dword [byte esi + 0x30] ; VA=00665E0C
c3_at 0x4df2, 5, mov ecx, strict dword 0x67416c ; VA=00665E0F
c3_at 0x4df7, 5, mov edx, strict dword 0x668bf0 ; VA=00665E14
c3_at 0x4dfc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665E19
c3_at 0x4dfe, 2, mov esi, dword [eax] ; VA=00665E1B
c3_at 0x4e00, 3, call dword [byte esi + 0x30] ; VA=00665E1D
c3_at 0x4e03, 5, mov ecx, strict dword 0x674194 ; VA=00665E20
c3_at 0x4e08, 5, mov edx, strict dword 0x668c18 ; VA=00665E25
c3_at 0x4e0d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665E2A
c3_at 0x4e0f, 2, mov esi, dword [eax] ; VA=00665E2C
c3_at 0x4e11, 3, call dword [byte esi + 0x30] ; VA=00665E2E
c3_at 0x4e14, 5, mov ecx, strict dword 0x6741a8 ; VA=00665E31
c3_at 0x4e19, 5, mov edx, strict dword 0x668c40 ; VA=00665E36
c3_at 0x4e1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665E3B
c3_at 0x4e20, 2, mov esi, dword [eax] ; VA=00665E3D
c3_at 0x4e22, 3, call dword [byte esi + 0x30] ; VA=00665E3F
c3_at 0x4e25, 5, mov ecx, strict dword 0x6741bc ; VA=00665E42
c3_at 0x4e2a, 5, mov edx, strict dword 0x668c6c ; VA=00665E47
c3_at 0x4e2f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665E4C
c3_at 0x4e31, 2, mov esi, dword [eax] ; VA=00665E4E
c3_at 0x4e33, 3, call dword [byte esi + 0x30] ; VA=00665E50
c3_at 0x4e36, 5, mov ecx, strict dword 0x674200 ; VA=00665E53
c3_at 0x4e3b, 5, mov edx, strict dword 0x668cb4 ; VA=00665E58
c3_at 0x4e40, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665E5D
c3_at 0x4e42, 2, mov esi, dword [eax] ; VA=00665E5F
c3_at 0x4e44, 3, call dword [byte esi + 0x30] ; VA=00665E61
c3_at 0x4e47, 5, mov ecx, strict dword 0x6741dc ; VA=00665E64
c3_at 0x4e4c, 5, mov edx, strict dword 0x668d10 ; VA=00665E69
c3_at 0x4e51, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665E6E
c3_at 0x4e53, 2, mov esi, dword [eax] ; VA=00665E70
c3_at 0x4e55, 3, call dword [byte esi + 0x30] ; VA=00665E72
c3_at 0x4e58, 5, mov ecx, strict dword 0x674250 ; VA=00665E75
c3_at 0x4e5d, 5, mov edx, strict dword 0x668d58 ; VA=00665E7A
c3_at 0x4e62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665E7F
c3_at 0x4e64, 2, mov esi, dword [eax] ; VA=00665E81
c3_at 0x4e66, 3, call dword [byte esi + 0x30] ; VA=00665E83
c3_at 0x4e69, 5, mov ecx, strict dword 0x674274 ; VA=00665E86
c3_at 0x4e6e, 5, mov edx, strict dword 0x668dc8 ; VA=00665E8B
c3_at 0x4e73, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665E90
c3_at 0x4e75, 2, mov esi, dword [eax] ; VA=00665E92
c3_at 0x4e77, 3, call dword [byte esi + 0x30] ; VA=00665E94
c3_at 0x4e7a, 5, mov ecx, strict dword 0x6742b4 ; VA=00665E97
c3_at 0x4e7f, 5, mov edx, strict dword 0x668e4c ; VA=00665E9C
c3_at 0x4e84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665EA1
c3_at 0x4e86, 2, mov esi, dword [eax] ; VA=00665EA3
c3_at 0x4e88, 3, call dword [byte esi + 0x30] ; VA=00665EA5
c3_at 0x4e8b, 5, mov ecx, strict dword 0x6742f4 ; VA=00665EA8
c3_at 0x4e90, 5, mov edx, strict dword 0x668eac ; VA=00665EAD
c3_at 0x4e95, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665EB2
c3_at 0x4e97, 2, mov esi, dword [eax] ; VA=00665EB4
c3_at 0x4e99, 3, call dword [byte esi + 0x30] ; VA=00665EB6
c3_at 0x4e9c, 5, mov ecx, strict dword 0x674318 ; VA=00665EB9
c3_at 0x4ea1, 5, mov edx, strict dword 0x668f28 ; VA=00665EBE
c3_at 0x4ea6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665EC3
c3_at 0x4ea8, 2, mov esi, dword [eax] ; VA=00665EC5
c3_at 0x4eaa, 3, call dword [byte esi + 0x30] ; VA=00665EC7
c3_at 0x4ead, 5, mov ecx, strict dword 0x674358 ; VA=00665ECA
c3_at 0x4eb2, 5, mov edx, strict dword 0x668fb8 ; VA=00665ECF
c3_at 0x4eb7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665ED4
c3_at 0x4eb9, 2, mov esi, dword [eax] ; VA=00665ED6
c3_at 0x4ebb, 3, call dword [byte esi + 0x30] ; VA=00665ED8
c3_at 0x4ebe, 5, mov ecx, strict dword 0x6743ac ; VA=00665EDB
c3_at 0x4ec3, 5, mov edx, strict dword 0x669010 ; VA=00665EE0
c3_at 0x4ec8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665EE5
c3_at 0x4eca, 2, mov esi, dword [eax] ; VA=00665EE7
c3_at 0x4ecc, 3, call dword [byte esi + 0x30] ; VA=00665EE9
c3_at 0x4ecf, 5, mov ecx, strict dword 0x6743d8 ; VA=00665EEC
c3_at 0x4ed4, 5, mov edx, strict dword 0x669078 ; VA=00665EF1
c3_at 0x4ed9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665EF6
c3_at 0x4edb, 2, mov esi, dword [eax] ; VA=00665EF8
c3_at 0x4edd, 3, call dword [byte esi + 0x30] ; VA=00665EFA
c3_at 0x4ee0, 5, mov ecx, strict dword 0x674400 ; VA=00665EFD
c3_at 0x4ee5, 5, mov edx, strict dword 0x6690cc ; VA=00665F02
c3_at 0x4eea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665F07
c3_at 0x4eec, 2, mov esi, dword [eax] ; VA=00665F09
c3_at 0x4eee, 3, call dword [byte esi + 0x30] ; VA=00665F0B
c3_at 0x4ef1, 5, mov ecx, strict dword 0x674440 ; VA=00665F0E
c3_at 0x4ef6, 5, mov edx, strict dword 0x669110 ; VA=00665F13
c3_at 0x4efb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665F18
c3_at 0x4efd, 2, mov esi, dword [eax] ; VA=00665F1A
c3_at 0x4eff, 3, call dword [byte esi + 0x30] ; VA=00665F1C
c3_at 0x4f02, 5, mov ecx, strict dword 0x674464 ; VA=00665F1F
c3_at 0x4f07, 5, mov edx, strict dword 0x669154 ; VA=00665F24
c3_at 0x4f0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665F29
c3_at 0x4f0e, 2, mov esi, dword [eax] ; VA=00665F2B
c3_at 0x4f10, 3, call dword [byte esi + 0x30] ; VA=00665F2D
c3_at 0x4f13, 5, mov ecx, strict dword 0x674488 ; VA=00665F30
c3_at 0x4f18, 5, mov edx, strict dword 0x669198 ; VA=00665F35
c3_at 0x4f1d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665F3A
c3_at 0x4f1f, 2, mov esi, dword [eax] ; VA=00665F3C
c3_at 0x4f21, 3, call dword [byte esi + 0x30] ; VA=00665F3E
c3_at 0x4f24, 5, mov ecx, strict dword 0x6744ac ; VA=00665F41
c3_at 0x4f29, 5, mov edx, strict dword 0x6691e0 ; VA=00665F46
c3_at 0x4f2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665F4B
c3_at 0x4f30, 2, mov esi, dword [eax] ; VA=00665F4D
c3_at 0x4f32, 3, call dword [byte esi + 0x30] ; VA=00665F4F
c3_at 0x4f35, 5, mov ecx, strict dword 0x6744d0 ; VA=00665F52
c3_at 0x4f3a, 5, mov edx, strict dword 0x669228 ; VA=00665F57
c3_at 0x4f3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665F5C
c3_at 0x4f41, 2, mov esi, dword [eax] ; VA=00665F5E
c3_at 0x4f43, 3, call dword [byte esi + 0x30] ; VA=00665F60
c3_at 0x4f46, 5, mov ecx, strict dword 0x6744fc ; VA=00665F63
c3_at 0x4f4b, 5, mov edx, strict dword 0x669278 ; VA=00665F68
c3_at 0x4f50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665F6D
c3_at 0x4f52, 2, mov esi, dword [eax] ; VA=00665F6F
c3_at 0x4f54, 3, call dword [byte esi + 0x30] ; VA=00665F71
c3_at 0x4f57, 5, mov ecx, strict dword 0x67452c ; VA=00665F74
c3_at 0x4f5c, 5, mov edx, strict dword 0x6692c4 ; VA=00665F79
c3_at 0x4f61, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665F7E
c3_at 0x4f63, 2, mov esi, dword [eax] ; VA=00665F80
c3_at 0x4f65, 3, call dword [byte esi + 0x30] ; VA=00665F82
c3_at 0x4f68, 5, mov ecx, strict dword 0x67456c ; VA=00665F85
c3_at 0x4f6d, 5, mov edx, strict dword 0x669318 ; VA=00665F8A
c3_at 0x4f72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665F8F
c3_at 0x4f74, 2, mov esi, dword [eax] ; VA=00665F91
c3_at 0x4f76, 3, call dword [byte esi + 0x30] ; VA=00665F93
c3_at 0x4f79, 5, mov ecx, strict dword 0x67459c ; VA=00665F96
c3_at 0x4f7e, 5, mov edx, strict dword 0x669358 ; VA=00665F9B
c3_at 0x4f83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665FA0
c3_at 0x4f85, 2, mov esi, dword [eax] ; VA=00665FA2
c3_at 0x4f87, 3, call dword [byte esi + 0x30] ; VA=00665FA4
c3_at 0x4f8a, 5, mov ecx, strict dword 0x6745cc ; VA=00665FA7
c3_at 0x4f8f, 5, mov edx, strict dword 0x669398 ; VA=00665FAC
c3_at 0x4f94, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665FB1
c3_at 0x4f96, 2, mov esi, dword [eax] ; VA=00665FB3
c3_at 0x4f98, 3, call dword [byte esi + 0x30] ; VA=00665FB5
c3_at 0x4f9b, 5, mov ecx, strict dword 0x6745f4 ; VA=00665FB8
c3_at 0x4fa0, 5, mov edx, strict dword 0x6693d8 ; VA=00665FBD
c3_at 0x4fa5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665FC2
c3_at 0x4fa7, 2, mov esi, dword [eax] ; VA=00665FC4
c3_at 0x4fa9, 3, call dword [byte esi + 0x30] ; VA=00665FC6
c3_at 0x4fac, 5, mov ecx, strict dword 0x67461c ; VA=00665FC9
c3_at 0x4fb1, 5, mov edx, strict dword 0x669418 ; VA=00665FCE
c3_at 0x4fb6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665FD3
c3_at 0x4fb8, 2, mov esi, dword [eax] ; VA=00665FD5
c3_at 0x4fba, 3, call dword [byte esi + 0x30] ; VA=00665FD7
c3_at 0x4fbd, 5, mov ecx, strict dword 0x67465c ; VA=00665FDA
c3_at 0x4fc2, 5, mov edx, strict dword 0x669458 ; VA=00665FDF
c3_at 0x4fc7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665FE4
c3_at 0x4fc9, 2, mov esi, dword [eax] ; VA=00665FE6
c3_at 0x4fcb, 3, call dword [byte esi + 0x30] ; VA=00665FE8
c3_at 0x4fce, 5, mov ecx, strict dword 0x67469c ; VA=00665FEB
c3_at 0x4fd3, 5, mov edx, strict dword 0x669498 ; VA=00665FF0
c3_at 0x4fd8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00665FF5
c3_at 0x4fda, 2, mov esi, dword [eax] ; VA=00665FF7
c3_at 0x4fdc, 3, call dword [byte esi + 0x30] ; VA=00665FF9
c3_at 0x4fdf, 5, mov ecx, strict dword 0x6746c8 ; VA=00665FFC
c3_at 0x4fe4, 5, mov edx, strict dword 0x6694e4 ; VA=00666001
c3_at 0x4fe9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666006
c3_at 0x4feb, 2, mov esi, dword [eax] ; VA=00666008
c3_at 0x4fed, 3, call dword [byte esi + 0x30] ; VA=0066600A
c3_at 0x4ff0, 5, mov ecx, strict dword 0x6746f4 ; VA=0066600D
c3_at 0x4ff5, 5, mov edx, strict dword 0x669530 ; VA=00666012
c3_at 0x4ffa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666017
c3_at 0x4ffc, 2, mov esi, dword [eax] ; VA=00666019
c3_at 0x4ffe, 3, call dword [byte esi + 0x30] ; VA=0066601B
c3_at 0x5001, 5, mov ecx, strict dword 0x67472c ; VA=0066601E
c3_at 0x5006, 5, mov edx, strict dword 0x669594 ; VA=00666023
c3_at 0x500b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666028
c3_at 0x500d, 2, mov esi, dword [eax] ; VA=0066602A
c3_at 0x500f, 3, call dword [byte esi + 0x30] ; VA=0066602C
c3_at 0x5012, 5, mov ecx, strict dword 0x67478c ; VA=0066602F
c3_at 0x5017, 5, mov edx, strict dword 0x669620 ; VA=00666034
c3_at 0x501c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666039
c3_at 0x501e, 2, mov esi, dword [eax] ; VA=0066603B
c3_at 0x5020, 3, call dword [byte esi + 0x30] ; VA=0066603D
c3_at 0x5023, 5, mov ecx, strict dword 0x674870 ; VA=00666040
c3_at 0x5028, 5, mov edx, strict dword 0x6696b0 ; VA=00666045
c3_at 0x502d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066604A
c3_at 0x502f, 2, mov esi, dword [eax] ; VA=0066604C
c3_at 0x5031, 3, call dword [byte esi + 0x30] ; VA=0066604E
c3_at 0x5034, 5, mov ecx, strict dword 0x6748a4 ; VA=00666051
c3_at 0x5039, 5, mov edx, strict dword 0x669710 ; VA=00666056
c3_at 0x503e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066605B
c3_at 0x5040, 2, mov esi, dword [eax] ; VA=0066605D
c3_at 0x5042, 3, call dword [byte esi + 0x30] ; VA=0066605F
c3_at 0x5045, 5, mov ecx, strict dword 0x6748e4 ; VA=00666062
c3_at 0x504a, 5, mov edx, strict dword 0x669744 ; VA=00666067
c3_at 0x504f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066606C
c3_at 0x5051, 2, mov esi, dword [eax] ; VA=0066606E
c3_at 0x5053, 3, call dword [byte esi + 0x30] ; VA=00666070
c3_at 0x5056, 5, mov ecx, strict dword 0x67495c ; VA=00666073
c3_at 0x505b, 5, mov edx, strict dword 0x669778 ; VA=00666078
c3_at 0x5060, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066607D
c3_at 0x5062, 2, mov esi, dword [eax] ; VA=0066607F
c3_at 0x5064, 3, call dword [byte esi + 0x30] ; VA=00666081
c3_at 0x5067, 5, mov ecx, strict dword 0x67498c ; VA=00666084
c3_at 0x506c, 5, mov edx, strict dword 0x6697ac ; VA=00666089
c3_at 0x5071, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066608E
c3_at 0x5073, 2, mov esi, dword [eax] ; VA=00666090
c3_at 0x5075, 3, call dword [byte esi + 0x30] ; VA=00666092
c3_at 0x5078, 5, mov ecx, strict dword 0x6749f8 ; VA=00666095
c3_at 0x507d, 5, mov edx, strict dword 0x6697e4 ; VA=0066609A
c3_at 0x5082, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066609F
c3_at 0x5084, 2, mov esi, dword [eax] ; VA=006660A1
c3_at 0x5086, 3, call dword [byte esi + 0x30] ; VA=006660A3
c3_at 0x5089, 5, mov ecx, strict dword 0x674a38 ; VA=006660A6
c3_at 0x508e, 5, mov edx, strict dword 0x669838 ; VA=006660AB
c3_at 0x5093, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006660B0
c3_at 0x5095, 2, mov esi, dword [eax] ; VA=006660B2
c3_at 0x5097, 3, call dword [byte esi + 0x30] ; VA=006660B4
c3_at 0x509a, 5, mov ecx, strict dword 0x674a50 ; VA=006660B7
c3_at 0x509f, 5, mov edx, strict dword 0x66986c ; VA=006660BC
c3_at 0x50a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006660C1
c3_at 0x50a6, 2, mov esi, dword [eax] ; VA=006660C3
c3_at 0x50a8, 3, call dword [byte esi + 0x30] ; VA=006660C5
c3_at 0x50ab, 5, mov ecx, strict dword 0x674a74 ; VA=006660C8
c3_at 0x50b0, 5, mov edx, strict dword 0x6698a8 ; VA=006660CD
c3_at 0x50b5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006660D2
c3_at 0x50b7, 2, mov esi, dword [eax] ; VA=006660D4
c3_at 0x50b9, 3, call dword [byte esi + 0x30] ; VA=006660D6
c3_at 0x50bc, 5, mov ecx, strict dword 0x674a94 ; VA=006660D9
c3_at 0x50c1, 5, mov edx, strict dword 0x6698e8 ; VA=006660DE
c3_at 0x50c6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006660E3
c3_at 0x50c8, 2, mov esi, dword [eax] ; VA=006660E5
c3_at 0x50ca, 3, call dword [byte esi + 0x30] ; VA=006660E7
c3_at 0x50cd, 5, mov ecx, strict dword 0x674ab4 ; VA=006660EA
c3_at 0x50d2, 5, mov edx, strict dword 0x669934 ; VA=006660EF
c3_at 0x50d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006660F4
c3_at 0x50d9, 2, mov esi, dword [eax] ; VA=006660F6
c3_at 0x50db, 3, call dword [byte esi + 0x30] ; VA=006660F8
c3_at 0x50de, 5, mov ecx, strict dword 0x674ad8 ; VA=006660FB
c3_at 0x50e3, 5, mov edx, strict dword 0x669978 ; VA=00666100
c3_at 0x50e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666105
c3_at 0x50ea, 2, mov esi, dword [eax] ; VA=00666107
c3_at 0x50ec, 3, call dword [byte esi + 0x30] ; VA=00666109
c3_at 0x50ef, 5, mov ecx, strict dword 0x674afc ; VA=0066610C
c3_at 0x50f4, 5, mov edx, strict dword 0x6699c8 ; VA=00666111
c3_at 0x50f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666116
c3_at 0x50fb, 2, mov esi, dword [eax] ; VA=00666118
c3_at 0x50fd, 3, call dword [byte esi + 0x30] ; VA=0066611A
c3_at 0x5100, 5, mov ecx, strict dword 0x674b20 ; VA=0066611D
c3_at 0x5105, 5, mov edx, strict dword 0x669a0c ; VA=00666122
c3_at 0x510a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666127
c3_at 0x510c, 2, mov esi, dword [eax] ; VA=00666129
c3_at 0x510e, 3, call dword [byte esi + 0x30] ; VA=0066612B
c3_at 0x5111, 5, mov ecx, strict dword 0x674b44 ; VA=0066612E
c3_at 0x5116, 5, mov edx, strict dword 0x669a5c ; VA=00666133
c3_at 0x511b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666138
c3_at 0x511d, 2, mov esi, dword [eax] ; VA=0066613A
c3_at 0x511f, 3, call dword [byte esi + 0x30] ; VA=0066613C
c3_at 0x5122, 5, mov ecx, strict dword 0x674b74 ; VA=0066613F
c3_at 0x5127, 5, mov edx, strict dword 0x669ab4 ; VA=00666144
c3_at 0x512c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666149
c3_at 0x512e, 2, mov esi, dword [eax] ; VA=0066614B
c3_at 0x5130, 3, call dword [byte esi + 0x30] ; VA=0066614D
c3_at 0x5133, 5, mov ecx, strict dword 0x674b98 ; VA=00666150
c3_at 0x5138, 5, mov edx, strict dword 0x669af4 ; VA=00666155
c3_at 0x513d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066615A
c3_at 0x513f, 2, mov esi, dword [eax] ; VA=0066615C
c3_at 0x5141, 3, call dword [byte esi + 0x30] ; VA=0066615E
c3_at 0x5144, 5, mov ecx, strict dword 0x674bb8 ; VA=00666161
c3_at 0x5149, 5, mov edx, strict dword 0x669b3c ; VA=00666166
c3_at 0x514e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066616B
c3_at 0x5150, 2, mov esi, dword [eax] ; VA=0066616D
c3_at 0x5152, 3, call dword [byte esi + 0x30] ; VA=0066616F
c3_at 0x5155, 5, mov ecx, strict dword 0x674be4 ; VA=00666172
c3_at 0x515a, 5, mov edx, strict dword 0x669b80 ; VA=00666177
c3_at 0x515f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066617C
c3_at 0x5161, 2, mov esi, dword [eax] ; VA=0066617E
c3_at 0x5163, 3, call dword [byte esi + 0x30] ; VA=00666180
c3_at 0x5166, 5, mov ecx, strict dword 0x674c00 ; VA=00666183
c3_at 0x516b, 5, mov edx, strict dword 0x669ba8 ; VA=00666188
c3_at 0x5170, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066618D
c3_at 0x5172, 2, mov esi, dword [eax] ; VA=0066618F
c3_at 0x5174, 3, call dword [byte esi + 0x30] ; VA=00666191
c3_at 0x5177, 5, mov ecx, strict dword 0x674c24 ; VA=00666194
c3_at 0x517c, 5, mov edx, strict dword 0x669bd8 ; VA=00666199
c3_at 0x5181, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066619E
c3_at 0x5183, 2, mov esi, dword [eax] ; VA=006661A0
c3_at 0x5185, 3, call dword [byte esi + 0x30] ; VA=006661A2
c3_at 0x5188, 5, mov ecx, strict dword 0x674c48 ; VA=006661A5
c3_at 0x518d, 5, mov edx, strict dword 0x669c08 ; VA=006661AA
c3_at 0x5192, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006661AF
c3_at 0x5194, 2, mov esi, dword [eax] ; VA=006661B1
c3_at 0x5196, 3, call dword [byte esi + 0x30] ; VA=006661B3
c3_at 0x5199, 5, mov ecx, strict dword 0x674c6c ; VA=006661B6
c3_at 0x519e, 5, mov edx, strict dword 0x669c3c ; VA=006661BB
c3_at 0x51a3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006661C0
c3_at 0x51a5, 2, mov esi, dword [eax] ; VA=006661C2
c3_at 0x51a7, 3, call dword [byte esi + 0x30] ; VA=006661C4
c3_at 0x51aa, 5, mov ecx, strict dword 0x674c90 ; VA=006661C7
c3_at 0x51af, 5, mov edx, strict dword 0x669c74 ; VA=006661CC
c3_at 0x51b4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006661D1
c3_at 0x51b6, 2, mov esi, dword [eax] ; VA=006661D3
c3_at 0x51b8, 3, call dword [byte esi + 0x30] ; VA=006661D5
c3_at 0x51bb, 5, mov ecx, strict dword 0x674cd0 ; VA=006661D8
c3_at 0x51c0, 5, mov edx, strict dword 0x669cb8 ; VA=006661DD
c3_at 0x51c5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006661E2
c3_at 0x51c7, 2, mov esi, dword [eax] ; VA=006661E4
c3_at 0x51c9, 3, call dword [byte esi + 0x30] ; VA=006661E6
c3_at 0x51cc, 5, mov ecx, strict dword 0x674cec ; VA=006661E9
c3_at 0x51d1, 5, mov edx, strict dword 0x669cf0 ; VA=006661EE
c3_at 0x51d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006661F3
c3_at 0x51d8, 2, mov esi, dword [eax] ; VA=006661F5
c3_at 0x51da, 3, call dword [byte esi + 0x30] ; VA=006661F7
c3_at 0x51dd, 5, mov ecx, strict dword 0x674d08 ; VA=006661FA
c3_at 0x51e2, 5, mov edx, strict dword 0x669d28 ; VA=006661FF
c3_at 0x51e7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666204
c3_at 0x51e9, 2, mov esi, dword [eax] ; VA=00666206
c3_at 0x51eb, 3, call dword [byte esi + 0x30] ; VA=00666208
c3_at 0x51ee, 5, mov ecx, strict dword 0x674d2c ; VA=0066620B
c3_at 0x51f3, 5, mov edx, strict dword 0x669d6c ; VA=00666210
c3_at 0x51f8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666215
c3_at 0x51fa, 2, mov esi, dword [eax] ; VA=00666217
c3_at 0x51fc, 3, call dword [byte esi + 0x30] ; VA=00666219
c3_at 0x51ff, 5, mov ecx, strict dword 0x674d48 ; VA=0066621C
c3_at 0x5204, 5, mov edx, strict dword 0x669da8 ; VA=00666221
c3_at 0x5209, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666226
c3_at 0x520b, 2, mov esi, dword [eax] ; VA=00666228
c3_at 0x520d, 3, call dword [byte esi + 0x30] ; VA=0066622A
c3_at 0x5210, 5, mov ecx, strict dword 0x674d6c ; VA=0066622D
c3_at 0x5215, 5, mov edx, strict dword 0x669df0 ; VA=00666232
c3_at 0x521a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666237
c3_at 0x521c, 2, mov esi, dword [eax] ; VA=00666239
c3_at 0x521e, 3, call dword [byte esi + 0x30] ; VA=0066623B
c3_at 0x5221, 5, mov ecx, strict dword 0x674d90 ; VA=0066623E
c3_at 0x5226, 5, mov edx, strict dword 0x669e44 ; VA=00666243
c3_at 0x522b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666248
c3_at 0x522d, 2, mov esi, dword [eax] ; VA=0066624A
c3_at 0x522f, 3, call dword [byte esi + 0x30] ; VA=0066624C
c3_at 0x5232, 5, mov ecx, strict dword 0x674db4 ; VA=0066624F
c3_at 0x5237, 5, mov edx, strict dword 0x669e98 ; VA=00666254
c3_at 0x523c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666259
c3_at 0x523e, 2, mov esi, dword [eax] ; VA=0066625B
c3_at 0x5240, 3, call dword [byte esi + 0x30] ; VA=0066625D
c3_at 0x5243, 5, mov ecx, strict dword 0x674ddc ; VA=00666260
c3_at 0x5248, 5, mov edx, strict dword 0x669ec8 ; VA=00666265
c3_at 0x524d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066626A
c3_at 0x524f, 2, mov esi, dword [eax] ; VA=0066626C
c3_at 0x5251, 3, call dword [byte esi + 0x30] ; VA=0066626E
c3_at 0x5254, 5, mov ecx, strict dword 0x674e04 ; VA=00666271
c3_at 0x5259, 5, mov edx, strict dword 0x669ef8 ; VA=00666276
c3_at 0x525e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066627B
c3_at 0x5260, 2, mov esi, dword [eax] ; VA=0066627D
c3_at 0x5262, 3, call dword [byte esi + 0x30] ; VA=0066627F
c3_at 0x5265, 5, mov ecx, strict dword 0x674e30 ; VA=00666282
c3_at 0x526a, 5, mov edx, strict dword 0x669f34 ; VA=00666287
c3_at 0x526f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066628C
c3_at 0x5271, 2, mov esi, dword [eax] ; VA=0066628E
c3_at 0x5273, 3, call dword [byte esi + 0x30] ; VA=00666290
c3_at 0x5276, 5, mov ecx, strict dword 0x674e5c ; VA=00666293
c3_at 0x527b, 5, mov edx, strict dword 0x669f70 ; VA=00666298
c3_at 0x5280, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066629D
c3_at 0x5282, 2, mov esi, dword [eax] ; VA=0066629F
c3_at 0x5284, 3, call dword [byte esi + 0x30] ; VA=006662A1
c3_at 0x5287, 5, mov ecx, strict dword 0x674e80 ; VA=006662A4
c3_at 0x528c, 5, mov edx, strict dword 0x669fa4 ; VA=006662A9
c3_at 0x5291, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006662AE
c3_at 0x5293, 2, mov esi, dword [eax] ; VA=006662B0
c3_at 0x5295, 3, call dword [byte esi + 0x30] ; VA=006662B2
c3_at 0x5298, 5, mov ecx, strict dword 0x674ea4 ; VA=006662B5
c3_at 0x529d, 5, mov edx, strict dword 0x669fd8 ; VA=006662BA
c3_at 0x52a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006662BF
c3_at 0x52a4, 2, mov esi, dword [eax] ; VA=006662C1
c3_at 0x52a6, 3, call dword [byte esi + 0x30] ; VA=006662C3
c3_at 0x52a9, 5, mov ecx, strict dword 0x674ec8 ; VA=006662C6
c3_at 0x52ae, 5, mov edx, strict dword 0x66a00c ; VA=006662CB
c3_at 0x52b3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006662D0
c3_at 0x52b5, 2, mov esi, dword [eax] ; VA=006662D2
c3_at 0x52b7, 3, call dword [byte esi + 0x30] ; VA=006662D4
c3_at 0x52ba, 5, mov ecx, strict dword 0x674f38 ; VA=006662D7
c3_at 0x52bf, 5, mov edx, strict dword 0x66a054 ; VA=006662DC
c3_at 0x52c4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006662E1
c3_at 0x52c6, 2, mov esi, dword [eax] ; VA=006662E3
c3_at 0x52c8, 3, call dword [byte esi + 0x30] ; VA=006662E5
c3_at 0x52cb, 5, mov ecx, strict dword 0x674f54 ; VA=006662E8
c3_at 0x52d0, 5, mov edx, strict dword 0x66a08c ; VA=006662ED
c3_at 0x52d5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006662F2
c3_at 0x52d7, 2, mov esi, dword [eax] ; VA=006662F4
c3_at 0x52d9, 3, call dword [byte esi + 0x30] ; VA=006662F6
c3_at 0x52dc, 5, mov ecx, strict dword 0x674f78 ; VA=006662F9
c3_at 0x52e1, 5, mov edx, strict dword 0x66a0d0 ; VA=006662FE
c3_at 0x52e6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666303
c3_at 0x52e8, 2, mov esi, dword [eax] ; VA=00666305
c3_at 0x52ea, 3, call dword [byte esi + 0x30] ; VA=00666307
c3_at 0x52ed, 5, mov ecx, strict dword 0x674f9c ; VA=0066630A
c3_at 0x52f2, 5, mov edx, strict dword 0x66a110 ; VA=0066630F
c3_at 0x52f7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666314
c3_at 0x52f9, 2, mov esi, dword [eax] ; VA=00666316
c3_at 0x52fb, 3, call dword [byte esi + 0x30] ; VA=00666318
c3_at 0x52fe, 5, mov ecx, strict dword 0x674fc0 ; VA=0066631B
c3_at 0x5303, 5, mov edx, strict dword 0x66a150 ; VA=00666320
c3_at 0x5308, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666325
c3_at 0x530a, 2, mov esi, dword [eax] ; VA=00666327
c3_at 0x530c, 3, call dword [byte esi + 0x30] ; VA=00666329
c3_at 0x530f, 5, mov ecx, strict dword 0x674fe4 ; VA=0066632C
c3_at 0x5314, 5, mov edx, strict dword 0x66a198 ; VA=00666331
c3_at 0x5319, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666336
c3_at 0x531b, 2, mov esi, dword [eax] ; VA=00666338
c3_at 0x531d, 3, call dword [byte esi + 0x30] ; VA=0066633A
c3_at 0x5320, 5, mov ecx, strict dword 0x675008 ; VA=0066633D
c3_at 0x5325, 5, mov edx, strict dword 0x66a1e0 ; VA=00666342
c3_at 0x532a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666347
c3_at 0x532c, 2, mov esi, dword [eax] ; VA=00666349
c3_at 0x532e, 3, call dword [byte esi + 0x30] ; VA=0066634B
c3_at 0x5331, 5, mov ecx, strict dword 0x67502c ; VA=0066634E
c3_at 0x5336, 5, mov edx, strict dword 0x66a224 ; VA=00666353
c3_at 0x533b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666358
c3_at 0x533d, 2, mov esi, dword [eax] ; VA=0066635A
c3_at 0x533f, 3, call dword [byte esi + 0x30] ; VA=0066635C
c3_at 0x5342, 5, mov ecx, strict dword 0x675050 ; VA=0066635F
c3_at 0x5347, 5, mov edx, strict dword 0x66a268 ; VA=00666364
c3_at 0x534c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666369
c3_at 0x534e, 2, mov esi, dword [eax] ; VA=0066636B
c3_at 0x5350, 3, call dword [byte esi + 0x30] ; VA=0066636D
c3_at 0x5353, 5, mov ecx, strict dword 0x675074 ; VA=00666370
c3_at 0x5358, 5, mov edx, strict dword 0x66a2b4 ; VA=00666375
c3_at 0x535d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066637A
c3_at 0x535f, 2, mov esi, dword [eax] ; VA=0066637C
c3_at 0x5361, 3, call dword [byte esi + 0x30] ; VA=0066637E
c3_at 0x5364, 5, mov ecx, strict dword 0x675098 ; VA=00666381
c3_at 0x5369, 5, mov edx, strict dword 0x66a300 ; VA=00666386
c3_at 0x536e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066638B
c3_at 0x5370, 2, mov esi, dword [eax] ; VA=0066638D
c3_at 0x5372, 3, call dword [byte esi + 0x30] ; VA=0066638F
c3_at 0x5375, 5, mov ecx, strict dword 0x6750c4 ; VA=00666392
c3_at 0x537a, 5, mov edx, strict dword 0x66a358 ; VA=00666397
c3_at 0x537f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066639C
c3_at 0x5381, 2, mov esi, dword [eax] ; VA=0066639E
c3_at 0x5383, 3, call dword [byte esi + 0x30] ; VA=006663A0
c3_at 0x5386, 5, mov ecx, strict dword 0x6750fc ; VA=006663A3
c3_at 0x538b, 5, mov edx, strict dword 0x66a3b4 ; VA=006663A8
c3_at 0x5390, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006663AD
c3_at 0x5392, 2, mov esi, dword [eax] ; VA=006663AF
c3_at 0x5394, 3, call dword [byte esi + 0x30] ; VA=006663B1
c3_at 0x5397, 5, mov ecx, strict dword 0x67514c ; VA=006663B4
c3_at 0x539c, 5, mov edx, strict dword 0x66a40c ; VA=006663B9
c3_at 0x53a1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006663BE
c3_at 0x53a3, 2, mov esi, dword [eax] ; VA=006663C0
c3_at 0x53a5, 3, call dword [byte esi + 0x30] ; VA=006663C2
c3_at 0x53a8, 5, mov ecx, strict dword 0x675188 ; VA=006663C5
c3_at 0x53ad, 5, mov edx, strict dword 0x66a484 ; VA=006663CA
c3_at 0x53b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006663CF
c3_at 0x53b4, 2, mov esi, dword [eax] ; VA=006663D1
c3_at 0x53b6, 3, call dword [byte esi + 0x30] ; VA=006663D3
c3_at 0x53b9, 5, mov ecx, strict dword 0x6751d0 ; VA=006663D6
c3_at 0x53be, 5, mov edx, strict dword 0x66a500 ; VA=006663DB
c3_at 0x53c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006663E0
c3_at 0x53c5, 2, mov esi, dword [eax] ; VA=006663E2
c3_at 0x53c7, 3, call dword [byte esi + 0x30] ; VA=006663E4
c3_at 0x53ca, 5, mov ecx, strict dword 0x675230 ; VA=006663E7
c3_at 0x53cf, 5, mov edx, strict dword 0x66a578 ; VA=006663EC
c3_at 0x53d4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006663F1
c3_at 0x53d6, 2, mov esi, dword [eax] ; VA=006663F3
c3_at 0x53d8, 3, call dword [byte esi + 0x30] ; VA=006663F5
c3_at 0x53db, 5, mov ecx, strict dword 0x67528c ; VA=006663F8
c3_at 0x53e0, 5, mov edx, strict dword 0x66a5fc ; VA=006663FD
c3_at 0x53e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666402
c3_at 0x53e7, 2, mov esi, dword [eax] ; VA=00666404
c3_at 0x53e9, 3, call dword [byte esi + 0x30] ; VA=00666406
c3_at 0x53ec, 5, mov ecx, strict dword 0x6752e8 ; VA=00666409
c3_at 0x53f1, 5, mov edx, strict dword 0x66a688 ; VA=0066640E
c3_at 0x53f6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666413
c3_at 0x53f8, 2, mov esi, dword [eax] ; VA=00666415
c3_at 0x53fa, 3, call dword [byte esi + 0x30] ; VA=00666417
c3_at 0x53fd, 5, mov ecx, strict dword 0x67532c ; VA=0066641A
c3_at 0x5402, 5, mov edx, strict dword 0x66a6d8 ; VA=0066641F
c3_at 0x5407, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666424
c3_at 0x5409, 2, mov esi, dword [eax] ; VA=00666426
c3_at 0x540b, 3, call dword [byte esi + 0x30] ; VA=00666428
c3_at 0x540e, 5, mov ecx, strict dword 0x675374 ; VA=0066642B
c3_at 0x5413, 5, mov edx, strict dword 0x66a730 ; VA=00666430
c3_at 0x5418, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666435
c3_at 0x541a, 2, mov esi, dword [eax] ; VA=00666437
c3_at 0x541c, 3, call dword [byte esi + 0x30] ; VA=00666439
c3_at 0x541f, 5, mov ecx, strict dword 0x675390 ; VA=0066643C
c3_at 0x5424, 5, mov edx, strict dword 0x66a764 ; VA=00666441
c3_at 0x5429, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666446
c3_at 0x542b, 2, mov esi, dword [eax] ; VA=00666448
c3_at 0x542d, 3, call dword [byte esi + 0x30] ; VA=0066644A
c3_at 0x5430, 5, mov ecx, strict dword 0x6753ac ; VA=0066644D
c3_at 0x5435, 5, mov edx, strict dword 0x66a798 ; VA=00666452
c3_at 0x543a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666457
c3_at 0x543c, 2, mov esi, dword [eax] ; VA=00666459
c3_at 0x543e, 3, call dword [byte esi + 0x30] ; VA=0066645B
c3_at 0x5441, 5, mov ecx, strict dword 0x6753c8 ; VA=0066645E
c3_at 0x5446, 5, mov edx, strict dword 0x66a7cc ; VA=00666463
c3_at 0x544b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666468
c3_at 0x544d, 2, mov esi, dword [eax] ; VA=0066646A
c3_at 0x544f, 3, call dword [byte esi + 0x30] ; VA=0066646C
c3_at 0x5452, 5, mov ecx, strict dword 0x6753e4 ; VA=0066646F
c3_at 0x5457, 5, mov edx, strict dword 0x66a800 ; VA=00666474
c3_at 0x545c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666479
c3_at 0x545e, 2, mov esi, dword [eax] ; VA=0066647B
c3_at 0x5460, 3, call dword [byte esi + 0x30] ; VA=0066647D
c3_at 0x5463, 5, mov ecx, strict dword 0x675400 ; VA=00666480
c3_at 0x5468, 5, mov edx, strict dword 0x66a834 ; VA=00666485
c3_at 0x546d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066648A
c3_at 0x546f, 2, mov esi, dword [eax] ; VA=0066648C
c3_at 0x5471, 3, call dword [byte esi + 0x30] ; VA=0066648E
c3_at 0x5474, 5, mov ecx, strict dword 0x67541c ; VA=00666491
c3_at 0x5479, 5, mov edx, strict dword 0x66a868 ; VA=00666496
c3_at 0x547e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066649B
c3_at 0x5480, 2, mov esi, dword [eax] ; VA=0066649D
c3_at 0x5482, 3, call dword [byte esi + 0x30] ; VA=0066649F
c3_at 0x5485, 5, mov ecx, strict dword 0x675438 ; VA=006664A2
c3_at 0x548a, 5, mov edx, strict dword 0x66a89c ; VA=006664A7
c3_at 0x548f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006664AC
c3_at 0x5491, 2, mov esi, dword [eax] ; VA=006664AE
c3_at 0x5493, 3, call dword [byte esi + 0x30] ; VA=006664B0
c3_at 0x5496, 5, mov ecx, strict dword 0x675450 ; VA=006664B3
c3_at 0x549b, 5, mov edx, strict dword 0x66a8d0 ; VA=006664B8
c3_at 0x54a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006664BD
c3_at 0x54a2, 2, mov esi, dword [eax] ; VA=006664BF
c3_at 0x54a4, 3, call dword [byte esi + 0x30] ; VA=006664C1
c3_at 0x54a7, 5, mov ecx, strict dword 0x675468 ; VA=006664C4
c3_at 0x54ac, 5, mov edx, strict dword 0x66a90c ; VA=006664C9
c3_at 0x54b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006664CE
c3_at 0x54b3, 2, mov esi, dword [eax] ; VA=006664D0
c3_at 0x54b5, 3, call dword [byte esi + 0x30] ; VA=006664D2
c3_at 0x54b8, 5, mov ecx, strict dword 0x675484 ; VA=006664D5
c3_at 0x54bd, 5, mov edx, strict dword 0x66a94c ; VA=006664DA
c3_at 0x54c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006664DF
c3_at 0x54c4, 2, mov esi, dword [eax] ; VA=006664E1
c3_at 0x54c6, 3, call dword [byte esi + 0x30] ; VA=006664E3
c3_at 0x54c9, 5, mov ecx, strict dword 0x67549c ; VA=006664E6
c3_at 0x54ce, 5, mov edx, strict dword 0x66a990 ; VA=006664EB
c3_at 0x54d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006664F0
c3_at 0x54d5, 2, mov esi, dword [eax] ; VA=006664F2
c3_at 0x54d7, 3, call dword [byte esi + 0x30] ; VA=006664F4
c3_at 0x54da, 5, mov ecx, strict dword 0x6754b4 ; VA=006664F7
c3_at 0x54df, 5, mov edx, strict dword 0x66a9cc ; VA=006664FC
c3_at 0x54e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666501
c3_at 0x54e6, 2, mov esi, dword [eax] ; VA=00666503
c3_at 0x54e8, 3, call dword [byte esi + 0x30] ; VA=00666505
c3_at 0x54eb, 5, mov ecx, strict dword 0x6754c0 ; VA=00666508
c3_at 0x54f0, 5, mov edx, strict dword 0x66a9ec ; VA=0066650D
c3_at 0x54f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666512
c3_at 0x54f7, 2, mov esi, dword [eax] ; VA=00666514
c3_at 0x54f9, 3, call dword [byte esi + 0x30] ; VA=00666516
c3_at 0x54fc, 5, mov ecx, strict dword 0x6754cc ; VA=00666519
c3_at 0x5501, 5, mov edx, strict dword 0x66aa1c ; VA=0066651E
c3_at 0x5506, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666523
c3_at 0x5508, 2, mov esi, dword [eax] ; VA=00666525
c3_at 0x550a, 3, call dword [byte esi + 0x30] ; VA=00666527
c3_at 0x550d, 5, mov ecx, strict dword 0x6754e0 ; VA=0066652A
c3_at 0x5512, 5, mov edx, strict dword 0x66aa44 ; VA=0066652F
c3_at 0x5517, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666534
c3_at 0x5519, 2, mov esi, dword [eax] ; VA=00666536
c3_at 0x551b, 3, call dword [byte esi + 0x30] ; VA=00666538
c3_at 0x551e, 5, mov ecx, strict dword 0x675544 ; VA=0066653B
c3_at 0x5523, 5, mov edx, strict dword 0x66aa98 ; VA=00666540
c3_at 0x5528, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666545
c3_at 0x552a, 2, mov esi, dword [eax] ; VA=00666547
c3_at 0x552c, 3, call dword [byte esi + 0x30] ; VA=00666549
c3_at 0x552f, 5, mov ecx, strict dword 0x675568 ; VA=0066654C
c3_at 0x5534, 5, mov edx, strict dword 0x66aae8 ; VA=00666551
c3_at 0x5539, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666556
c3_at 0x553b, 2, mov esi, dword [eax] ; VA=00666558
c3_at 0x553d, 3, call dword [byte esi + 0x30] ; VA=0066655A
c3_at 0x5540, 5, mov ecx, strict dword 0x6755e8 ; VA=0066655D
c3_at 0x5545, 5, mov edx, strict dword 0x66ab2c ; VA=00666562
c3_at 0x554a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666567
c3_at 0x554c, 2, mov esi, dword [eax] ; VA=00666569
c3_at 0x554e, 3, call dword [byte esi + 0x30] ; VA=0066656B
c3_at 0x5551, 5, mov ecx, strict dword 0x67560c ; VA=0066656E
c3_at 0x5556, 5, mov edx, strict dword 0x66ab74 ; VA=00666573
c3_at 0x555b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666578
c3_at 0x555d, 2, mov esi, dword [eax] ; VA=0066657A
c3_at 0x555f, 3, call dword [byte esi + 0x30] ; VA=0066657C
c3_at 0x5562, 5, mov ecx, strict dword 0x675664 ; VA=0066657F
c3_at 0x5567, 5, mov edx, strict dword 0x66abb0 ; VA=00666584
c3_at 0x556c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666589
c3_at 0x556e, 2, mov esi, dword [eax] ; VA=0066658B
c3_at 0x5570, 3, call dword [byte esi + 0x30] ; VA=0066658D
c3_at 0x5573, 5, mov ecx, strict dword 0x675684 ; VA=00666590
c3_at 0x5578, 5, mov edx, strict dword 0x66abe8 ; VA=00666595
c3_at 0x557d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066659A
c3_at 0x557f, 2, mov esi, dword [eax] ; VA=0066659C
c3_at 0x5581, 3, call dword [byte esi + 0x30] ; VA=0066659E
c3_at 0x5584, 5, mov ecx, strict dword 0x6756f0 ; VA=006665A1
c3_at 0x5589, 5, mov edx, strict dword 0x66ac18 ; VA=006665A6
c3_at 0x558e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006665AB
c3_at 0x5590, 2, mov esi, dword [eax] ; VA=006665AD
c3_at 0x5592, 3, call dword [byte esi + 0x30] ; VA=006665AF
c3_at 0x5595, 5, mov ecx, strict dword 0x675704 ; VA=006665B2
c3_at 0x559a, 5, mov edx, strict dword 0x66ac4c ; VA=006665B7
c3_at 0x559f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006665BC
c3_at 0x55a1, 2, mov esi, dword [eax] ; VA=006665BE
c3_at 0x55a3, 3, call dword [byte esi + 0x30] ; VA=006665C0
c3_at 0x55a6, 5, mov ecx, strict dword 0x675780 ; VA=006665C3
c3_at 0x55ab, 5, mov edx, strict dword 0x66ac8c ; VA=006665C8
c3_at 0x55b0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006665CD
c3_at 0x55b2, 2, mov esi, dword [eax] ; VA=006665CF
c3_at 0x55b4, 3, call dword [byte esi + 0x30] ; VA=006665D1
c3_at 0x55b7, 5, mov ecx, strict dword 0x6757b4 ; VA=006665D4
c3_at 0x55bc, 5, mov edx, strict dword 0x66acc8 ; VA=006665D9
c3_at 0x55c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006665DE
c3_at 0x55c3, 2, mov esi, dword [eax] ; VA=006665E0
c3_at 0x55c5, 3, call dword [byte esi + 0x30] ; VA=006665E2
c3_at 0x55c8, 5, mov ecx, strict dword 0x675820 ; VA=006665E5
c3_at 0x55cd, 5, mov edx, strict dword 0x66ad00 ; VA=006665EA
c3_at 0x55d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006665EF
c3_at 0x55d4, 2, mov esi, dword [eax] ; VA=006665F1
c3_at 0x55d6, 3, call dword [byte esi + 0x30] ; VA=006665F3
c3_at 0x55d9, 5, mov ecx, strict dword 0x675834 ; VA=006665F6
c3_at 0x55de, 5, mov edx, strict dword 0x66ad38 ; VA=006665FB
c3_at 0x55e3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666600
c3_at 0x55e5, 2, mov esi, dword [eax] ; VA=00666602
c3_at 0x55e7, 3, call dword [byte esi + 0x30] ; VA=00666604
c3_at 0x55ea, 5, mov ecx, strict dword 0x675848 ; VA=00666607
c3_at 0x55ef, 5, mov edx, strict dword 0x66ad60 ; VA=0066660C
c3_at 0x55f4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666611
c3_at 0x55f6, 2, mov esi, dword [eax] ; VA=00666613
c3_at 0x55f8, 3, call dword [byte esi + 0x30] ; VA=00666615
c3_at 0x55fb, 5, mov ecx, strict dword 0x675850 ; VA=00666618
c3_at 0x5600, 5, mov edx, strict dword 0x66ad9c ; VA=0066661D
c3_at 0x5605, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666622
c3_at 0x5607, 2, mov esi, dword [eax] ; VA=00666624
c3_at 0x5609, 3, call dword [byte esi + 0x30] ; VA=00666626
c3_at 0x560c, 5, mov ecx, strict dword 0x675854 ; VA=00666629
c3_at 0x5611, 5, mov edx, strict dword 0x66add0 ; VA=0066662E
c3_at 0x5616, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666633
c3_at 0x5618, 2, mov esi, dword [eax] ; VA=00666635
c3_at 0x561a, 3, call dword [byte esi + 0x30] ; VA=00666637
c3_at 0x561d, 5, mov ecx, strict dword 0x675880 ; VA=0066663A
c3_at 0x5622, 5, mov edx, strict dword 0x66ae24 ; VA=0066663F
c3_at 0x5627, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666644
c3_at 0x5629, 2, mov esi, dword [eax] ; VA=00666646
c3_at 0x562b, 3, call dword [byte esi + 0x30] ; VA=00666648
c3_at 0x562e, 5, mov ecx, strict dword 0x6758ac ; VA=0066664B
c3_at 0x5633, 5, mov edx, strict dword 0x66ae68 ; VA=00666650
c3_at 0x5638, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666655
c3_at 0x563a, 2, mov esi, dword [eax] ; VA=00666657
c3_at 0x563c, 3, call dword [byte esi + 0x30] ; VA=00666659
c3_at 0x563f, 5, mov ecx, strict dword 0x6758dc ; VA=0066665C
c3_at 0x5644, 5, mov edx, strict dword 0x66aea4 ; VA=00666661
c3_at 0x5649, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666666
c3_at 0x564b, 2, mov esi, dword [eax] ; VA=00666668
c3_at 0x564d, 3, call dword [byte esi + 0x30] ; VA=0066666A
c3_at 0x5650, 5, mov ecx, strict dword 0x67592c ; VA=0066666D
c3_at 0x5655, 5, mov edx, strict dword 0x66aee0 ; VA=00666672
c3_at 0x565a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666677
c3_at 0x565c, 2, mov esi, dword [eax] ; VA=00666679
c3_at 0x565e, 3, call dword [byte esi + 0x30] ; VA=0066667B
c3_at 0x5661, 5, mov ecx, strict dword 0x6759f0 ; VA=0066667E
c3_at 0x5666, 5, mov edx, strict dword 0x66af28 ; VA=00666683
c3_at 0x566b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666688
c3_at 0x566d, 2, mov esi, dword [eax] ; VA=0066668A
c3_at 0x566f, 3, call dword [byte esi + 0x30] ; VA=0066668C
c3_at 0x5672, 5, mov ecx, strict dword 0x675a18 ; VA=0066668F
c3_at 0x5677, 5, mov edx, strict dword 0x66af70 ; VA=00666694
c3_at 0x567c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666699
c3_at 0x567e, 2, mov esi, dword [eax] ; VA=0066669B
c3_at 0x5680, 3, call dword [byte esi + 0x30] ; VA=0066669D
c3_at 0x5683, 5, mov ecx, strict dword 0x675a5c ; VA=006666A0
c3_at 0x5688, 5, mov edx, strict dword 0x66afac ; VA=006666A5
c3_at 0x568d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006666AA
c3_at 0x568f, 2, mov esi, dword [eax] ; VA=006666AC
c3_at 0x5691, 3, call dword [byte esi + 0x30] ; VA=006666AE
c3_at 0x5694, 5, mov ecx, strict dword 0x675aa0 ; VA=006666B1
c3_at 0x5699, 5, mov edx, strict dword 0x66affc ; VA=006666B6
c3_at 0x569e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006666BB
c3_at 0x56a0, 2, mov esi, dword [eax] ; VA=006666BD
c3_at 0x56a2, 3, call dword [byte esi + 0x30] ; VA=006666BF
c3_at 0x56a5, 5, mov ecx, strict dword 0x675b00 ; VA=006666C2
c3_at 0x56aa, 5, mov edx, strict dword 0x66b04c ; VA=006666C7
c3_at 0x56af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006666CC
c3_at 0x56b1, 2, mov esi, dword [eax] ; VA=006666CE
c3_at 0x56b3, 3, call dword [byte esi + 0x30] ; VA=006666D0
c3_at 0x56b6, 5, mov ecx, strict dword 0x675b44 ; VA=006666D3
c3_at 0x56bb, 5, mov edx, strict dword 0x66b0cc ; VA=006666D8
c3_at 0x56c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006666DD
c3_at 0x56c2, 2, mov esi, dword [eax] ; VA=006666DF
c3_at 0x56c4, 3, call dword [byte esi + 0x30] ; VA=006666E1
c3_at 0x56c7, 5, mov ecx, strict dword 0x675be4 ; VA=006666E4
c3_at 0x56cc, 5, mov edx, strict dword 0x66b148 ; VA=006666E9
c3_at 0x56d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006666EE
c3_at 0x56d3, 2, mov esi, dword [eax] ; VA=006666F0
c3_at 0x56d5, 3, call dword [byte esi + 0x30] ; VA=006666F2
c3_at 0x56d8, 5, mov ecx, strict dword 0x675c3c ; VA=006666F5
c3_at 0x56dd, 5, mov edx, strict dword 0x66b1a8 ; VA=006666FA
c3_at 0x56e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006666FF
c3_at 0x56e4, 2, mov esi, dword [eax] ; VA=00666701
c3_at 0x56e6, 3, call dword [byte esi + 0x30] ; VA=00666703
c3_at 0x56e9, 5, mov ecx, strict dword 0x675c94 ; VA=00666706
c3_at 0x56ee, 5, mov edx, strict dword 0x66b20c ; VA=0066670B
c3_at 0x56f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666710
c3_at 0x56f5, 2, mov esi, dword [eax] ; VA=00666712
c3_at 0x56f7, 3, call dword [byte esi + 0x30] ; VA=00666714
c3_at 0x56fa, 5, mov ecx, strict dword 0x675cb8 ; VA=00666717
c3_at 0x56ff, 5, mov edx, strict dword 0x66b254 ; VA=0066671C
c3_at 0x5704, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666721
c3_at 0x5706, 2, mov esi, dword [eax] ; VA=00666723
c3_at 0x5708, 3, call dword [byte esi + 0x30] ; VA=00666725
c3_at 0x570b, 5, mov ecx, strict dword 0x675cec ; VA=00666728
c3_at 0x5710, 5, mov edx, strict dword 0x66b294 ; VA=0066672D
c3_at 0x5715, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666732
c3_at 0x5717, 2, mov esi, dword [eax] ; VA=00666734
c3_at 0x5719, 3, call dword [byte esi + 0x30] ; VA=00666736
c3_at 0x571c, 5, mov ecx, strict dword 0x675d24 ; VA=00666739
c3_at 0x5721, 5, mov edx, strict dword 0x66b2f4 ; VA=0066673E
c3_at 0x5726, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666743
c3_at 0x5728, 2, mov esi, dword [eax] ; VA=00666745
c3_at 0x572a, 3, call dword [byte esi + 0x30] ; VA=00666747
c3_at 0x572d, 5, mov ecx, strict dword 0x675d5c ; VA=0066674A
c3_at 0x5732, 5, mov edx, strict dword 0x66b340 ; VA=0066674F
c3_at 0x5737, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666754
c3_at 0x5739, 2, mov esi, dword [eax] ; VA=00666756
c3_at 0x573b, 3, call dword [byte esi + 0x30] ; VA=00666758
c3_at 0x573e, 5, mov ecx, strict dword 0x675db4 ; VA=0066675B
c3_at 0x5743, 5, mov edx, strict dword 0x66b398 ; VA=00666760
c3_at 0x5748, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666765
c3_at 0x574a, 2, mov esi, dword [eax] ; VA=00666767
c3_at 0x574c, 3, call dword [byte esi + 0x30] ; VA=00666769
c3_at 0x574f, 5, mov ecx, strict dword 0x675e10 ; VA=0066676C
c3_at 0x5754, 5, mov edx, strict dword 0x66b3f0 ; VA=00666771
c3_at 0x5759, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666776
c3_at 0x575b, 2, mov esi, dword [eax] ; VA=00666778
c3_at 0x575d, 3, call dword [byte esi + 0x30] ; VA=0066677A
c3_at 0x5760, 5, mov ecx, strict dword 0x675e80 ; VA=0066677D
c3_at 0x5765, 5, mov edx, strict dword 0x66b450 ; VA=00666782
c3_at 0x576a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666787
c3_at 0x576c, 2, mov esi, dword [eax] ; VA=00666789
c3_at 0x576e, 3, call dword [byte esi + 0x30] ; VA=0066678B
c3_at 0x5771, 5, mov ecx, strict dword 0x675ee4 ; VA=0066678E
c3_at 0x5776, 5, mov edx, strict dword 0x66b4a0 ; VA=00666793
c3_at 0x577b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666798
c3_at 0x577d, 2, mov esi, dword [eax] ; VA=0066679A
c3_at 0x577f, 3, call dword [byte esi + 0x30] ; VA=0066679C
c3_at 0x5782, 5, mov ecx, strict dword 0x675f48 ; VA=0066679F
c3_at 0x5787, 5, mov edx, strict dword 0x66b4f0 ; VA=006667A4
c3_at 0x578c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006667A9
c3_at 0x578e, 2, mov esi, dword [eax] ; VA=006667AB
c3_at 0x5790, 3, call dword [byte esi + 0x30] ; VA=006667AD
c3_at 0x5793, 5, mov ecx, strict dword 0x675f94 ; VA=006667B0
c3_at 0x5798, 5, mov edx, strict dword 0x66b548 ; VA=006667B5
c3_at 0x579d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006667BA
c3_at 0x579f, 2, mov esi, dword [eax] ; VA=006667BC
c3_at 0x57a1, 3, call dword [byte esi + 0x30] ; VA=006667BE
c3_at 0x57a4, 5, mov ecx, strict dword 0x675fcc ; VA=006667C1
c3_at 0x57a9, 5, mov edx, strict dword 0x66b594 ; VA=006667C6
c3_at 0x57ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006667CB
c3_at 0x57b0, 2, mov esi, dword [eax] ; VA=006667CD
c3_at 0x57b2, 3, call dword [byte esi + 0x30] ; VA=006667CF
c3_at 0x57b5, 5, mov ecx, strict dword 0x676030 ; VA=006667D2
c3_at 0x57ba, 5, mov edx, strict dword 0x66b5e4 ; VA=006667D7
c3_at 0x57bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006667DC
c3_at 0x57c1, 2, mov esi, dword [eax] ; VA=006667DE
c3_at 0x57c3, 3, call dword [byte esi + 0x30] ; VA=006667E0
c3_at 0x57c6, 5, mov ecx, strict dword 0x676068 ; VA=006667E3
c3_at 0x57cb, 5, mov edx, strict dword 0x66b638 ; VA=006667E8
c3_at 0x57d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006667ED
c3_at 0x57d2, 2, mov esi, dword [eax] ; VA=006667EF
c3_at 0x57d4, 3, call dword [byte esi + 0x30] ; VA=006667F1
c3_at 0x57d7, 5, mov ecx, strict dword 0x6760a0 ; VA=006667F4
c3_at 0x57dc, 5, mov edx, strict dword 0x66b684 ; VA=006667F9
c3_at 0x57e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006667FE
c3_at 0x57e3, 2, mov esi, dword [eax] ; VA=00666800
c3_at 0x57e5, 3, call dword [byte esi + 0x30] ; VA=00666802
c3_at 0x57e8, 5, mov ecx, strict dword 0x6760d0 ; VA=00666805
c3_at 0x57ed, 5, mov edx, strict dword 0x66b6d0 ; VA=0066680A
c3_at 0x57f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066680F
c3_at 0x57f4, 2, mov esi, dword [eax] ; VA=00666811
c3_at 0x57f6, 3, call dword [byte esi + 0x30] ; VA=00666813
c3_at 0x57f9, 5, mov ecx, strict dword 0x676104 ; VA=00666816
c3_at 0x57fe, 5, mov edx, strict dword 0x66b728 ; VA=0066681B
c3_at 0x5803, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666820
c3_at 0x5805, 2, mov esi, dword [eax] ; VA=00666822
c3_at 0x5807, 3, call dword [byte esi + 0x30] ; VA=00666824
c3_at 0x580a, 5, mov ecx, strict dword 0x676138 ; VA=00666827
c3_at 0x580f, 5, mov edx, strict dword 0x66b780 ; VA=0066682C
c3_at 0x5814, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666831
c3_at 0x5816, 2, mov esi, dword [eax] ; VA=00666833
c3_at 0x5818, 3, call dword [byte esi + 0x30] ; VA=00666835
c3_at 0x581b, 5, mov ecx, strict dword 0x676164 ; VA=00666838
c3_at 0x5820, 5, mov edx, strict dword 0x66b7cc ; VA=0066683D
c3_at 0x5825, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666842
c3_at 0x5827, 2, mov esi, dword [eax] ; VA=00666844
c3_at 0x5829, 3, call dword [byte esi + 0x30] ; VA=00666846
c3_at 0x582c, 5, mov ecx, strict dword 0x6761c4 ; VA=00666849
c3_at 0x5831, 5, mov edx, strict dword 0x66b820 ; VA=0066684E
c3_at 0x5836, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666853
c3_at 0x5838, 2, mov esi, dword [eax] ; VA=00666855
c3_at 0x583a, 3, call dword [byte esi + 0x30] ; VA=00666857
c3_at 0x583d, 5, mov ecx, strict dword 0x67621c ; VA=0066685A
c3_at 0x5842, 5, mov edx, strict dword 0x66b884 ; VA=0066685F
c3_at 0x5847, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666864
c3_at 0x5849, 2, mov esi, dword [eax] ; VA=00666866
c3_at 0x584b, 3, call dword [byte esi + 0x30] ; VA=00666868
c3_at 0x584e, 5, mov ecx, strict dword 0x676248 ; VA=0066686B
c3_at 0x5853, 5, mov edx, strict dword 0x66b8d4 ; VA=00666870
c3_at 0x5858, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666875
c3_at 0x585a, 2, mov esi, dword [eax] ; VA=00666877
c3_at 0x585c, 3, call dword [byte esi + 0x30] ; VA=00666879
c3_at 0x585f, 5, mov ecx, strict dword 0x676264 ; VA=0066687C
c3_at 0x5864, 5, mov edx, strict dword 0x66b904 ; VA=00666881
c3_at 0x5869, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666886
c3_at 0x586b, 2, mov esi, dword [eax] ; VA=00666888
c3_at 0x586d, 3, call dword [byte esi + 0x30] ; VA=0066688A
c3_at 0x5870, 5, mov ecx, strict dword 0x6762a0 ; VA=0066688D
c3_at 0x5875, 5, mov edx, strict dword 0x66b940 ; VA=00666892
c3_at 0x587a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666897
c3_at 0x587c, 2, mov esi, dword [eax] ; VA=00666899
c3_at 0x587e, 3, call dword [byte esi + 0x30] ; VA=0066689B
c3_at 0x5881, 5, mov ecx, strict dword 0x6762d0 ; VA=0066689E
c3_at 0x5886, 5, mov edx, strict dword 0x66b988 ; VA=006668A3
c3_at 0x588b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006668A8
c3_at 0x588d, 2, mov esi, dword [eax] ; VA=006668AA
c3_at 0x588f, 3, call dword [byte esi + 0x30] ; VA=006668AC
c3_at 0x5892, 5, mov ecx, strict dword 0x676300 ; VA=006668AF
c3_at 0x5897, 5, mov edx, strict dword 0x66b9d4 ; VA=006668B4
c3_at 0x589c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006668B9
c3_at 0x589e, 2, mov esi, dword [eax] ; VA=006668BB
c3_at 0x58a0, 3, call dword [byte esi + 0x30] ; VA=006668BD
c3_at 0x58a3, 5, mov ecx, strict dword 0x67631c ; VA=006668C0
c3_at 0x58a8, 5, mov edx, strict dword 0x66ba10 ; VA=006668C5
c3_at 0x58ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006668CA
c3_at 0x58af, 2, mov esi, dword [eax] ; VA=006668CC
c3_at 0x58b1, 3, call dword [byte esi + 0x30] ; VA=006668CE
c3_at 0x58b4, 5, mov ecx, strict dword 0x676378 ; VA=006668D1
c3_at 0x58b9, 5, mov edx, strict dword 0x66ba5c ; VA=006668D6
c3_at 0x58be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006668DB
c3_at 0x58c0, 2, mov esi, dword [eax] ; VA=006668DD
c3_at 0x58c2, 3, call dword [byte esi + 0x30] ; VA=006668DF
c3_at 0x58c5, 5, mov ecx, strict dword 0x67639c ; VA=006668E2
c3_at 0x58ca, 5, mov edx, strict dword 0x66ba90 ; VA=006668E7
c3_at 0x58cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006668EC
c3_at 0x58d1, 2, mov esi, dword [eax] ; VA=006668EE
c3_at 0x58d3, 3, call dword [byte esi + 0x30] ; VA=006668F0
c3_at 0x58d6, 5, mov ecx, strict dword 0x6763c0 ; VA=006668F3
c3_at 0x58db, 5, mov edx, strict dword 0x66bac0 ; VA=006668F8
c3_at 0x58e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006668FD
c3_at 0x58e2, 2, mov esi, dword [eax] ; VA=006668FF
c3_at 0x58e4, 3, call dword [byte esi + 0x30] ; VA=00666901
c3_at 0x58e7, 5, mov ecx, strict dword 0x6763d8 ; VA=00666904
c3_at 0x58ec, 5, mov edx, strict dword 0x66bb04 ; VA=00666909
c3_at 0x58f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066690E
c3_at 0x58f3, 2, mov esi, dword [eax] ; VA=00666910
c3_at 0x58f5, 3, call dword [byte esi + 0x30] ; VA=00666912
c3_at 0x58f8, 5, mov ecx, strict dword 0x67640c ; VA=00666915
c3_at 0x58fd, 5, mov edx, strict dword 0x66bb4c ; VA=0066691A
c3_at 0x5902, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066691F
c3_at 0x5904, 2, mov esi, dword [eax] ; VA=00666921
c3_at 0x5906, 3, call dword [byte esi + 0x30] ; VA=00666923
c3_at 0x5909, 5, mov ecx, strict dword 0x676424 ; VA=00666926
c3_at 0x590e, 5, mov edx, strict dword 0x66bb90 ; VA=0066692B
c3_at 0x5913, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666930
c3_at 0x5915, 2, mov esi, dword [eax] ; VA=00666932
c3_at 0x5917, 3, call dword [byte esi + 0x30] ; VA=00666934
c3_at 0x591a, 5, mov ecx, strict dword 0x676458 ; VA=00666937
c3_at 0x591f, 5, mov edx, strict dword 0x66bbd8 ; VA=0066693C
c3_at 0x5924, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666941
c3_at 0x5926, 2, mov esi, dword [eax] ; VA=00666943
c3_at 0x5928, 3, call dword [byte esi + 0x30] ; VA=00666945
c3_at 0x592b, 5, mov ecx, strict dword 0x676468 ; VA=00666948
c3_at 0x5930, 5, mov edx, strict dword 0x66bc18 ; VA=0066694D
c3_at 0x5935, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666952
c3_at 0x5937, 2, mov esi, dword [eax] ; VA=00666954
c3_at 0x5939, 3, call dword [byte esi + 0x30] ; VA=00666956
c3_at 0x593c, 5, mov ecx, strict dword 0x676498 ; VA=00666959
c3_at 0x5941, 5, mov edx, strict dword 0x66bc54 ; VA=0066695E
c3_at 0x5946, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666963
c3_at 0x5948, 2, mov esi, dword [eax] ; VA=00666965
c3_at 0x594a, 3, call dword [byte esi + 0x30] ; VA=00666967
c3_at 0x594d, 5, mov ecx, strict dword 0x6764a8 ; VA=0066696A
c3_at 0x5952, 5, mov edx, strict dword 0x66bc94 ; VA=0066696F
c3_at 0x5957, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666974
c3_at 0x5959, 2, mov esi, dword [eax] ; VA=00666976
c3_at 0x595b, 3, call dword [byte esi + 0x30] ; VA=00666978
c3_at 0x595e, 5, mov ecx, strict dword 0x6764d8 ; VA=0066697B
c3_at 0x5963, 5, mov edx, strict dword 0x66bcd0 ; VA=00666980
c3_at 0x5968, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666985
c3_at 0x596a, 2, mov esi, dword [eax] ; VA=00666987
c3_at 0x596c, 3, call dword [byte esi + 0x30] ; VA=00666989
c3_at 0x596f, 5, mov ecx, strict dword 0x6764ec ; VA=0066698C
c3_at 0x5974, 5, mov edx, strict dword 0x66bd0c ; VA=00666991
c3_at 0x5979, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666996
c3_at 0x597b, 2, mov esi, dword [eax] ; VA=00666998
c3_at 0x597d, 3, call dword [byte esi + 0x30] ; VA=0066699A
c3_at 0x5980, 5, mov ecx, strict dword 0x676510 ; VA=0066699D
c3_at 0x5985, 5, mov edx, strict dword 0x66bd4c ; VA=006669A2
c3_at 0x598a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006669A7
c3_at 0x598c, 2, mov esi, dword [eax] ; VA=006669A9
c3_at 0x598e, 3, call dword [byte esi + 0x30] ; VA=006669AB
c3_at 0x5991, 5, mov ecx, strict dword 0x67652c ; VA=006669AE
c3_at 0x5996, 5, mov edx, strict dword 0x66bd88 ; VA=006669B3
c3_at 0x599b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006669B8
c3_at 0x599d, 2, mov esi, dword [eax] ; VA=006669BA
c3_at 0x599f, 3, call dword [byte esi + 0x30] ; VA=006669BC
c3_at 0x59a2, 5, mov ecx, strict dword 0x6765a8 ; VA=006669BF
c3_at 0x59a7, 5, mov edx, strict dword 0x66bdb8 ; VA=006669C4
c3_at 0x59ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006669C9
c3_at 0x59ae, 2, mov esi, dword [eax] ; VA=006669CB
c3_at 0x59b0, 3, call dword [byte esi + 0x30] ; VA=006669CD
c3_at 0x59b3, 5, mov ecx, strict dword 0x676624 ; VA=006669D0
c3_at 0x59b8, 5, mov edx, strict dword 0x66bde8 ; VA=006669D5
c3_at 0x59bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006669DA
c3_at 0x59bf, 2, mov esi, dword [eax] ; VA=006669DC
c3_at 0x59c1, 3, call dword [byte esi + 0x30] ; VA=006669DE
c3_at 0x59c4, 5, mov ecx, strict dword 0x67665c ; VA=006669E1
c3_at 0x59c9, 5, mov edx, strict dword 0x66be34 ; VA=006669E6
c3_at 0x59ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006669EB
c3_at 0x59d0, 2, mov esi, dword [eax] ; VA=006669ED
c3_at 0x59d2, 3, call dword [byte esi + 0x30] ; VA=006669EF
c3_at 0x59d5, 5, mov ecx, strict dword 0x6766dc ; VA=006669F2
c3_at 0x59da, 5, mov edx, strict dword 0x66be84 ; VA=006669F7
c3_at 0x59df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006669FC
c3_at 0x59e1, 2, mov esi, dword [eax] ; VA=006669FE
c3_at 0x59e3, 3, call dword [byte esi + 0x30] ; VA=00666A00
c3_at 0x59e6, 5, mov ecx, strict dword 0x676718 ; VA=00666A03
c3_at 0x59eb, 5, mov edx, strict dword 0x66bed8 ; VA=00666A08
c3_at 0x59f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666A0D
c3_at 0x59f2, 2, mov esi, dword [eax] ; VA=00666A0F
c3_at 0x59f4, 3, call dword [byte esi + 0x30] ; VA=00666A11
c3_at 0x59f7, 5, mov ecx, strict dword 0x676750 ; VA=00666A14
c3_at 0x59fc, 5, mov edx, strict dword 0x66bf2c ; VA=00666A19
c3_at 0x5a01, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666A1E
c3_at 0x5a03, 2, mov esi, dword [eax] ; VA=00666A20
c3_at 0x5a05, 3, call dword [byte esi + 0x30] ; VA=00666A22
c3_at 0x5a08, 5, mov ecx, strict dword 0x676788 ; VA=00666A25
c3_at 0x5a0d, 5, mov edx, strict dword 0x66bf78 ; VA=00666A2A
c3_at 0x5a12, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666A2F
c3_at 0x5a14, 2, mov esi, dword [eax] ; VA=00666A31
c3_at 0x5a16, 3, call dword [byte esi + 0x30] ; VA=00666A33
c3_at 0x5a19, 5, mov ecx, strict dword 0x6767c0 ; VA=00666A36
c3_at 0x5a1e, 5, mov edx, strict dword 0x66bfc8 ; VA=00666A3B
c3_at 0x5a23, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666A40
c3_at 0x5a25, 2, mov esi, dword [eax] ; VA=00666A42
c3_at 0x5a27, 3, call dword [byte esi + 0x30] ; VA=00666A44
c3_at 0x5a2a, 5, mov ecx, strict dword 0x67682c ; VA=00666A47
c3_at 0x5a2f, 5, mov edx, strict dword 0x66c074 ; VA=00666A4C
c3_at 0x5a34, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666A51
c3_at 0x5a36, 2, mov esi, dword [eax] ; VA=00666A53
c3_at 0x5a38, 3, call dword [byte esi + 0x30] ; VA=00666A55
c3_at 0x5a3b, 5, mov ecx, strict dword 0x676870 ; VA=00666A58
c3_at 0x5a40, 5, mov edx, strict dword 0x66c0bc ; VA=00666A5D
c3_at 0x5a45, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666A62
c3_at 0x5a47, 2, mov esi, dword [eax] ; VA=00666A64
c3_at 0x5a49, 3, call dword [byte esi + 0x30] ; VA=00666A66
c3_at 0x5a4c, 5, mov ecx, strict dword 0x67689c ; VA=00666A69
c3_at 0x5a51, 5, mov edx, strict dword 0x66c100 ; VA=00666A6E
c3_at 0x5a56, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666A73
c3_at 0x5a58, 2, mov esi, dword [eax] ; VA=00666A75
c3_at 0x5a5a, 3, call dword [byte esi + 0x30] ; VA=00666A77
c3_at 0x5a5d, 5, mov ecx, strict dword 0x6768d4 ; VA=00666A7A
c3_at 0x5a62, 5, mov edx, strict dword 0x66c1d4 ; VA=00666A7F
c3_at 0x5a67, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666A84
c3_at 0x5a69, 2, mov esi, dword [eax] ; VA=00666A86
c3_at 0x5a6b, 3, call dword [byte esi + 0x30] ; VA=00666A88
c3_at 0x5a6e, 5, mov ecx, strict dword 0x6768f0 ; VA=00666A8B
c3_at 0x5a73, 5, mov edx, strict dword 0x66c210 ; VA=00666A90
c3_at 0x5a78, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666A95
c3_at 0x5a7a, 2, mov esi, dword [eax] ; VA=00666A97
c3_at 0x5a7c, 3, call dword [byte esi + 0x30] ; VA=00666A99
c3_at 0x5a7f, 5, mov ecx, strict dword 0x676904 ; VA=00666A9C
c3_at 0x5a84, 5, mov edx, strict dword 0x66c240 ; VA=00666AA1
c3_at 0x5a89, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666AA6
c3_at 0x5a8b, 2, mov esi, dword [eax] ; VA=00666AA8
c3_at 0x5a8d, 3, call dword [byte esi + 0x30] ; VA=00666AAA
c3_at 0x5a90, 5, mov ecx, strict dword 0x676920 ; VA=00666AAD
c3_at 0x5a95, 5, mov edx, strict dword 0x66c27c ; VA=00666AB2
c3_at 0x5a9a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666AB7
c3_at 0x5a9c, 2, mov esi, dword [eax] ; VA=00666AB9
c3_at 0x5a9e, 3, call dword [byte esi + 0x30] ; VA=00666ABB
c3_at 0x5aa1, 5, mov ecx, strict dword 0x676958 ; VA=00666ABE
c3_at 0x5aa6, 5, mov edx, strict dword 0x66c2cc ; VA=00666AC3
c3_at 0x5aab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666AC8
c3_at 0x5aad, 2, mov esi, dword [eax] ; VA=00666ACA
c3_at 0x5aaf, 3, call dword [byte esi + 0x30] ; VA=00666ACC
c3_at 0x5ab2, 5, mov ecx, strict dword 0x676990 ; VA=00666ACF
c3_at 0x5ab7, 5, mov edx, strict dword 0x66c320 ; VA=00666AD4
c3_at 0x5abc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666AD9
c3_at 0x5abe, 2, mov esi, dword [eax] ; VA=00666ADB
c3_at 0x5ac0, 3, call dword [byte esi + 0x30] ; VA=00666ADD
c3_at 0x5ac3, 5, mov ecx, strict dword 0x6769d0 ; VA=00666AE0
c3_at 0x5ac8, 5, mov edx, strict dword 0x66c378 ; VA=00666AE5
c3_at 0x5acd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666AEA
c3_at 0x5acf, 2, mov esi, dword [eax] ; VA=00666AEC
c3_at 0x5ad1, 3, call dword [byte esi + 0x30] ; VA=00666AEE
c3_at 0x5ad4, 5, mov ecx, strict dword 0x676a60 ; VA=00666AF1
c3_at 0x5ad9, 5, mov edx, strict dword 0x66c3d8 ; VA=00666AF6
c3_at 0x5ade, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666AFB
c3_at 0x5ae0, 2, mov esi, dword [eax] ; VA=00666AFD
c3_at 0x5ae2, 3, call dword [byte esi + 0x30] ; VA=00666AFF
c3_at 0x5ae5, 5, mov ecx, strict dword 0x676a74 ; VA=00666B02
c3_at 0x5aea, 5, mov edx, strict dword 0x66c41c ; VA=00666B07
c3_at 0x5aef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666B0C
c3_at 0x5af1, 2, mov esi, dword [eax] ; VA=00666B0E
c3_at 0x5af3, 3, call dword [byte esi + 0x30] ; VA=00666B10
c3_at 0x5af6, 5, mov ecx, strict dword 0x676a90 ; VA=00666B13
c3_at 0x5afb, 5, mov edx, strict dword 0x66c460 ; VA=00666B18
c3_at 0x5b00, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666B1D
c3_at 0x5b02, 2, mov esi, dword [eax] ; VA=00666B1F
c3_at 0x5b04, 3, call dword [byte esi + 0x30] ; VA=00666B21
c3_at 0x5b07, 5, mov ecx, strict dword 0x676ab0 ; VA=00666B24
c3_at 0x5b0c, 5, mov edx, strict dword 0x66c4a4 ; VA=00666B29
c3_at 0x5b11, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666B2E
c3_at 0x5b13, 2, mov esi, dword [eax] ; VA=00666B30
c3_at 0x5b15, 3, call dword [byte esi + 0x30] ; VA=00666B32
c3_at 0x5b18, 5, mov ecx, strict dword 0x676ad0 ; VA=00666B35
c3_at 0x5b1d, 5, mov edx, strict dword 0x66c4e8 ; VA=00666B3A
c3_at 0x5b22, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666B3F
c3_at 0x5b24, 2, mov esi, dword [eax] ; VA=00666B41
c3_at 0x5b26, 3, call dword [byte esi + 0x30] ; VA=00666B43
c3_at 0x5b29, 5, mov ecx, strict dword 0x676af0 ; VA=00666B46
c3_at 0x5b2e, 5, mov edx, strict dword 0x66c524 ; VA=00666B4B
c3_at 0x5b33, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666B50
c3_at 0x5b35, 2, mov esi, dword [eax] ; VA=00666B52
c3_at 0x5b37, 3, call dword [byte esi + 0x30] ; VA=00666B54
c3_at 0x5b3a, 5, mov ecx, strict dword 0x676b1c ; VA=00666B57
c3_at 0x5b3f, 5, mov edx, strict dword 0x66c570 ; VA=00666B5C
c3_at 0x5b44, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666B61
c3_at 0x5b46, 2, mov esi, dword [eax] ; VA=00666B63
c3_at 0x5b48, 3, call dword [byte esi + 0x30] ; VA=00666B65
c3_at 0x5b4b, 5, mov ecx, strict dword 0x676b5c ; VA=00666B68
c3_at 0x5b50, 5, mov edx, strict dword 0x66c5b4 ; VA=00666B6D
c3_at 0x5b55, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666B72
c3_at 0x5b57, 2, mov esi, dword [eax] ; VA=00666B74
c3_at 0x5b59, 3, call dword [byte esi + 0x30] ; VA=00666B76
c3_at 0x5b5c, 5, mov ecx, strict dword 0x676bc0 ; VA=00666B79
c3_at 0x5b61, 5, mov edx, strict dword 0x66c5f0 ; VA=00666B7E
c3_at 0x5b66, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666B83
c3_at 0x5b68, 2, mov esi, dword [eax] ; VA=00666B85
c3_at 0x5b6a, 3, call dword [byte esi + 0x30] ; VA=00666B87
c3_at 0x5b6d, 5, mov ecx, strict dword 0x676bec ; VA=00666B8A
c3_at 0x5b72, 5, mov edx, strict dword 0x66c638 ; VA=00666B8F
c3_at 0x5b77, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666B94
c3_at 0x5b79, 2, mov esi, dword [eax] ; VA=00666B96
c3_at 0x5b7b, 3, call dword [byte esi + 0x30] ; VA=00666B98
c3_at 0x5b7e, 5, mov ecx, strict dword 0x676dd8 ; VA=00666B9B
c3_at 0x5b83, 5, mov edx, strict dword 0x66c680 ; VA=00666BA0
c3_at 0x5b88, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666BA5
c3_at 0x5b8a, 2, mov esi, dword [eax] ; VA=00666BA7
c3_at 0x5b8c, 3, call dword [byte esi + 0x30] ; VA=00666BA9
c3_at 0x5b8f, 5, mov ecx, strict dword 0x676f78 ; VA=00666BAC
c3_at 0x5b94, 5, mov edx, strict dword 0x66c6bc ; VA=00666BB1
c3_at 0x5b99, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666BB6
c3_at 0x5b9b, 2, mov esi, dword [eax] ; VA=00666BB8
c3_at 0x5b9d, 3, call dword [byte esi + 0x30] ; VA=00666BBA
c3_at 0x5ba0, 5, mov ecx, strict dword 0x676f2c ; VA=00666BBD
c3_at 0x5ba5, 5, mov edx, strict dword 0x66c724 ; VA=00666BC2
c3_at 0x5baa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666BC7
c3_at 0x5bac, 2, mov esi, dword [eax] ; VA=00666BC9
c3_at 0x5bae, 3, call dword [byte esi + 0x30] ; VA=00666BCB
c3_at 0x5bb1, 5, mov ecx, strict dword 0x677028 ; VA=00666BCE
c3_at 0x5bb6, 5, mov edx, strict dword 0x66c768 ; VA=00666BD3
c3_at 0x5bbb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666BD8
c3_at 0x5bbd, 2, mov esi, dword [eax] ; VA=00666BDA
c3_at 0x5bbf, 3, call dword [byte esi + 0x30] ; VA=00666BDC
c3_at 0x5bc2, 5, mov ecx, strict dword 0x677080 ; VA=00666BDF
c3_at 0x5bc7, 5, mov edx, strict dword 0x66c7dc ; VA=00666BE4
c3_at 0x5bcc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666BE9
c3_at 0x5bce, 2, mov esi, dword [eax] ; VA=00666BEB
c3_at 0x5bd0, 3, call dword [byte esi + 0x30] ; VA=00666BED
c3_at 0x5bd3, 5, mov ecx, strict dword 0x6770fc ; VA=00666BF0
c3_at 0x5bd8, 5, mov edx, strict dword 0x66c840 ; VA=00666BF5
c3_at 0x5bdd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666BFA
c3_at 0x5bdf, 2, mov esi, dword [eax] ; VA=00666BFC
c3_at 0x5be1, 3, call dword [byte esi + 0x30] ; VA=00666BFE
c3_at 0x5be4, 5, mov ecx, strict dword 0x677138 ; VA=00666C01
c3_at 0x5be9, 5, mov edx, strict dword 0x66c890 ; VA=00666C06
c3_at 0x5bee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666C0B
c3_at 0x5bf0, 2, mov esi, dword [eax] ; VA=00666C0D
c3_at 0x5bf2, 3, call dword [byte esi + 0x30] ; VA=00666C0F
c3_at 0x5bf5, 5, mov ecx, strict dword 0x677184 ; VA=00666C12
c3_at 0x5bfa, 5, mov edx, strict dword 0x66c8d0 ; VA=00666C17
c3_at 0x5bff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666C1C
c3_at 0x5c01, 2, mov esi, dword [eax] ; VA=00666C1E
c3_at 0x5c03, 3, call dword [byte esi + 0x30] ; VA=00666C20
c3_at 0x5c06, 5, mov ecx, strict dword 0x6771cc ; VA=00666C23
c3_at 0x5c0b, 5, mov edx, strict dword 0x66c934 ; VA=00666C28
c3_at 0x5c10, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666C2D
c3_at 0x5c12, 2, mov esi, dword [eax] ; VA=00666C2F
c3_at 0x5c14, 3, call dword [byte esi + 0x30] ; VA=00666C31
c3_at 0x5c17, 5, mov ecx, strict dword 0x67721c ; VA=00666C34
c3_at 0x5c1c, 5, mov edx, strict dword 0x66c980 ; VA=00666C39
c3_at 0x5c21, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666C3E
c3_at 0x5c23, 2, mov esi, dword [eax] ; VA=00666C40
c3_at 0x5c25, 3, call dword [byte esi + 0x30] ; VA=00666C42
c3_at 0x5c28, 5, mov ecx, strict dword 0x67726c ; VA=00666C45
c3_at 0x5c2d, 5, mov edx, strict dword 0x66c9cc ; VA=00666C4A
c3_at 0x5c32, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666C4F
c3_at 0x5c34, 2, mov esi, dword [eax] ; VA=00666C51
c3_at 0x5c36, 3, call dword [byte esi + 0x30] ; VA=00666C53
c3_at 0x5c39, 5, mov ecx, strict dword 0x6772b0 ; VA=00666C56
c3_at 0x5c3e, 5, mov edx, strict dword 0x66ca24 ; VA=00666C5B
c3_at 0x5c43, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666C60
c3_at 0x5c45, 2, mov esi, dword [eax] ; VA=00666C62
c3_at 0x5c47, 3, call dword [byte esi + 0x30] ; VA=00666C64
c3_at 0x5c4a, 5, mov ecx, strict dword 0x6772c8 ; VA=00666C67
c3_at 0x5c4f, 5, mov edx, strict dword 0x66ca50 ; VA=00666C6C
c3_at 0x5c54, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666C71
c3_at 0x5c56, 2, mov esi, dword [eax] ; VA=00666C73
c3_at 0x5c58, 3, call dword [byte esi + 0x30] ; VA=00666C75
c3_at 0x5c5b, 5, mov ecx, strict dword 0x67732c ; VA=00666C78
c3_at 0x5c60, 5, mov edx, strict dword 0x66caa0 ; VA=00666C7D
c3_at 0x5c65, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666C82
c3_at 0x5c67, 2, mov esi, dword [eax] ; VA=00666C84
c3_at 0x5c69, 3, call dword [byte esi + 0x30] ; VA=00666C86
c3_at 0x5c6c, 5, mov ecx, strict dword 0x67734c ; VA=00666C89
c3_at 0x5c71, 5, mov edx, strict dword 0x66caec ; VA=00666C8E
c3_at 0x5c76, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666C93
c3_at 0x5c78, 2, mov esi, dword [eax] ; VA=00666C95
c3_at 0x5c7a, 3, call dword [byte esi + 0x30] ; VA=00666C97
c3_at 0x5c7d, 5, mov ecx, strict dword 0x6773b0 ; VA=00666C9A
c3_at 0x5c82, 5, mov edx, strict dword 0x66cb34 ; VA=00666C9F
c3_at 0x5c87, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666CA4
c3_at 0x5c89, 2, mov esi, dword [eax] ; VA=00666CA6
c3_at 0x5c8b, 3, call dword [byte esi + 0x30] ; VA=00666CA8
c3_at 0x5c8e, 5, mov ecx, strict dword 0x677414 ; VA=00666CAB
c3_at 0x5c93, 5, mov edx, strict dword 0x66cb80 ; VA=00666CB0
c3_at 0x5c98, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666CB5
c3_at 0x5c9a, 2, mov esi, dword [eax] ; VA=00666CB7
c3_at 0x5c9c, 3, call dword [byte esi + 0x30] ; VA=00666CB9
c3_at 0x5c9f, 5, mov ecx, strict dword 0x677460 ; VA=00666CBC
c3_at 0x5ca4, 5, mov edx, strict dword 0x66cbcc ; VA=00666CC1
c3_at 0x5ca9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666CC6
c3_at 0x5cab, 2, mov esi, dword [eax] ; VA=00666CC8
c3_at 0x5cad, 3, call dword [byte esi + 0x30] ; VA=00666CCA
c3_at 0x5cb0, 5, mov ecx, strict dword 0x6774ac ; VA=00666CCD
c3_at 0x5cb5, 5, mov edx, strict dword 0x66cc18 ; VA=00666CD2
c3_at 0x5cba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666CD7
c3_at 0x5cbc, 2, mov esi, dword [eax] ; VA=00666CD9
c3_at 0x5cbe, 3, call dword [byte esi + 0x30] ; VA=00666CDB
c3_at 0x5cc1, 5, mov ecx, strict dword 0x677510 ; VA=00666CDE
c3_at 0x5cc6, 5, mov edx, strict dword 0x66cc64 ; VA=00666CE3
c3_at 0x5ccb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666CE8
c3_at 0x5ccd, 2, mov esi, dword [eax] ; VA=00666CEA
c3_at 0x5ccf, 3, call dword [byte esi + 0x30] ; VA=00666CEC
c3_at 0x5cd2, 5, mov ecx, strict dword 0x67755c ; VA=00666CEF
c3_at 0x5cd7, 5, mov edx, strict dword 0x66ccb0 ; VA=00666CF4
c3_at 0x5cdc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666CF9
c3_at 0x5cde, 2, mov esi, dword [eax] ; VA=00666CFB
c3_at 0x5ce0, 3, call dword [byte esi + 0x30] ; VA=00666CFD
c3_at 0x5ce3, 5, mov ecx, strict dword 0x6775ac ; VA=00666D00
c3_at 0x5ce8, 5, mov edx, strict dword 0x66cd08 ; VA=00666D05
c3_at 0x5ced, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666D0A
c3_at 0x5cef, 2, mov esi, dword [eax] ; VA=00666D0C
c3_at 0x5cf1, 3, call dword [byte esi + 0x30] ; VA=00666D0E
c3_at 0x5cf4, 5, mov ecx, strict dword 0x6775f4 ; VA=00666D11
c3_at 0x5cf9, 5, mov edx, strict dword 0x66cd50 ; VA=00666D16
c3_at 0x5cfe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666D1B
c3_at 0x5d00, 2, mov esi, dword [eax] ; VA=00666D1D
c3_at 0x5d02, 3, call dword [byte esi + 0x30] ; VA=00666D1F
c3_at 0x5d05, 5, mov ecx, strict dword 0x677638 ; VA=00666D22
c3_at 0x5d0a, 5, mov edx, strict dword 0x66cd90 ; VA=00666D27
c3_at 0x5d0f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666D2C
c3_at 0x5d11, 2, mov esi, dword [eax] ; VA=00666D2E
c3_at 0x5d13, 3, call dword [byte esi + 0x30] ; VA=00666D30
c3_at 0x5d16, 5, mov ecx, strict dword 0x6776dc ; VA=00666D33
c3_at 0x5d1b, 5, mov edx, strict dword 0x66ce14 ; VA=00666D38
c3_at 0x5d20, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666D3D
c3_at 0x5d22, 2, mov esi, dword [eax] ; VA=00666D3F
c3_at 0x5d24, 3, call dword [byte esi + 0x30] ; VA=00666D41
c3_at 0x5d27, 5, mov ecx, strict dword 0x6777e0 ; VA=00666D44
c3_at 0x5d2c, 5, mov edx, strict dword 0x66ce94 ; VA=00666D49
c3_at 0x5d31, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666D4E
c3_at 0x5d33, 2, mov esi, dword [eax] ; VA=00666D50
c3_at 0x5d35, 3, call dword [byte esi + 0x30] ; VA=00666D52
c3_at 0x5d38, 5, mov ecx, strict dword 0x67784c ; VA=00666D55
c3_at 0x5d3d, 5, mov edx, strict dword 0x66cee0 ; VA=00666D5A
c3_at 0x5d42, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666D5F
c3_at 0x5d44, 2, mov esi, dword [eax] ; VA=00666D61
c3_at 0x5d46, 3, call dword [byte esi + 0x30] ; VA=00666D63
c3_at 0x5d49, 5, mov ecx, strict dword 0x6778b8 ; VA=00666D66
c3_at 0x5d4e, 5, mov edx, strict dword 0x66cf38 ; VA=00666D6B
c3_at 0x5d53, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666D70
c3_at 0x5d55, 2, mov esi, dword [eax] ; VA=00666D72
c3_at 0x5d57, 3, call dword [byte esi + 0x30] ; VA=00666D74
c3_at 0x5d5a, 5, mov ecx, strict dword 0x677928 ; VA=00666D77
c3_at 0x5d5f, 5, mov edx, strict dword 0x66cf94 ; VA=00666D7C
c3_at 0x5d64, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666D81
c3_at 0x5d66, 2, mov esi, dword [eax] ; VA=00666D83
c3_at 0x5d68, 3, call dword [byte esi + 0x30] ; VA=00666D85
c3_at 0x5d6b, 5, mov ecx, strict dword 0x677994 ; VA=00666D88
c3_at 0x5d70, 5, mov edx, strict dword 0x66cfec ; VA=00666D8D
c3_at 0x5d75, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666D92
c3_at 0x5d77, 2, mov esi, dword [eax] ; VA=00666D94
c3_at 0x5d79, 3, call dword [byte esi + 0x30] ; VA=00666D96
c3_at 0x5d7c, 5, mov ecx, strict dword 0x677a0c ; VA=00666D99
c3_at 0x5d81, 5, mov edx, strict dword 0x66d048 ; VA=00666D9E
c3_at 0x5d86, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666DA3
c3_at 0x5d88, 2, mov esi, dword [eax] ; VA=00666DA5
c3_at 0x5d8a, 3, call dword [byte esi + 0x30] ; VA=00666DA7
c3_at 0x5d8d, 5, mov ecx, strict dword 0x677a40 ; VA=00666DAA
c3_at 0x5d92, 5, mov edx, strict dword 0x66d0a0 ; VA=00666DAF
c3_at 0x5d97, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666DB4
c3_at 0x5d99, 2, mov esi, dword [eax] ; VA=00666DB6
c3_at 0x5d9b, 3, call dword [byte esi + 0x30] ; VA=00666DB8
c3_at 0x5d9e, 5, mov ecx, strict dword 0x677ae0 ; VA=00666DBB
c3_at 0x5da3, 5, mov edx, strict dword 0x66d110 ; VA=00666DC0
c3_at 0x5da8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666DC5
c3_at 0x5daa, 2, mov esi, dword [eax] ; VA=00666DC7
c3_at 0x5dac, 3, call dword [byte esi + 0x30] ; VA=00666DC9
c3_at 0x5daf, 5, mov ecx, strict dword 0x677bfc ; VA=00666DCC
c3_at 0x5db4, 5, mov edx, strict dword 0x66d174 ; VA=00666DD1
c3_at 0x5db9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666DD6
c3_at 0x5dbb, 2, mov esi, dword [eax] ; VA=00666DD8
c3_at 0x5dbd, 3, call dword [byte esi + 0x30] ; VA=00666DDA
c3_at 0x5dc0, 5, mov ecx, strict dword 0x677e64 ; VA=00666DDD
c3_at 0x5dc5, 5, mov edx, strict dword 0x66d1c0 ; VA=00666DE2
c3_at 0x5dca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666DE7
c3_at 0x5dcc, 2, mov esi, dword [eax] ; VA=00666DE9
c3_at 0x5dce, 3, call dword [byte esi + 0x30] ; VA=00666DEB
c3_at 0x5dd1, 5, mov ecx, strict dword 0x677e9c ; VA=00666DEE
c3_at 0x5dd6, 5, mov edx, strict dword 0x66d208 ; VA=00666DF3
c3_at 0x5ddb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666DF8
c3_at 0x5ddd, 2, mov esi, dword [eax] ; VA=00666DFA
c3_at 0x5ddf, 3, call dword [byte esi + 0x30] ; VA=00666DFC
c3_at 0x5de2, 5, mov ecx, strict dword 0x677ed8 ; VA=00666DFF
c3_at 0x5de7, 5, mov edx, strict dword 0x66d25c ; VA=00666E04
c3_at 0x5dec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666E09
c3_at 0x5dee, 2, mov esi, dword [eax] ; VA=00666E0B
c3_at 0x5df0, 3, call dword [byte esi + 0x30] ; VA=00666E0D
c3_at 0x5df3, 5, mov ecx, strict dword 0x677f28 ; VA=00666E10
c3_at 0x5df8, 5, mov edx, strict dword 0x66d2a0 ; VA=00666E15
c3_at 0x5dfd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666E1A
c3_at 0x5dff, 2, mov esi, dword [eax] ; VA=00666E1C
c3_at 0x5e01, 3, call dword [byte esi + 0x30] ; VA=00666E1E
c3_at 0x5e04, 5, mov ecx, strict dword 0x677f60 ; VA=00666E21
c3_at 0x5e09, 5, mov edx, strict dword 0x66d2f0 ; VA=00666E26
c3_at 0x5e0e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666E2B
c3_at 0x5e10, 2, mov esi, dword [eax] ; VA=00666E2D
c3_at 0x5e12, 3, call dword [byte esi + 0x30] ; VA=00666E2F
c3_at 0x5e15, 5, mov ecx, strict dword 0x677c34 ; VA=00666E32
c3_at 0x5e1a, 5, mov edx, strict dword 0x66d330 ; VA=00666E37
c3_at 0x5e1f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666E3C
c3_at 0x5e21, 2, mov esi, dword [eax] ; VA=00666E3E
c3_at 0x5e23, 3, call dword [byte esi + 0x30] ; VA=00666E40
c3_at 0x5e26, 5, mov ecx, strict dword 0x677d14 ; VA=00666E43
c3_at 0x5e2b, 5, mov edx, strict dword 0x66d384 ; VA=00666E48
c3_at 0x5e30, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666E4D
c3_at 0x5e32, 2, mov esi, dword [eax] ; VA=00666E4F
c3_at 0x5e34, 3, call dword [byte esi + 0x30] ; VA=00666E51
c3_at 0x5e37, 5, mov ecx, strict dword 0x677f98 ; VA=00666E54
c3_at 0x5e3c, 5, mov edx, strict dword 0x66d468 ; VA=00666E59
c3_at 0x5e41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666E5E
c3_at 0x5e43, 2, mov esi, dword [eax] ; VA=00666E60
c3_at 0x5e45, 3, call dword [byte esi + 0x30] ; VA=00666E62
c3_at 0x5e48, 5, mov ecx, strict dword 0x6782a0 ; VA=00666E65
c3_at 0x5e4d, 5, mov edx, strict dword 0x66d4e0 ; VA=00666E6A
c3_at 0x5e52, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666E6F
c3_at 0x5e54, 2, mov esi, dword [eax] ; VA=00666E71
c3_at 0x5e56, 3, call dword [byte esi + 0x30] ; VA=00666E73
c3_at 0x5e59, 5, mov ecx, strict dword 0x6782d8 ; VA=00666E76
c3_at 0x5e5e, 5, mov edx, strict dword 0x66d528 ; VA=00666E7B
c3_at 0x5e63, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666E80
c3_at 0x5e65, 2, mov esi, dword [eax] ; VA=00666E82
c3_at 0x5e67, 3, call dword [byte esi + 0x30] ; VA=00666E84
c3_at 0x5e6a, 5, mov ecx, strict dword 0x67831c ; VA=00666E87
c3_at 0x5e6f, 5, mov edx, strict dword 0x66d56c ; VA=00666E8C
c3_at 0x5e74, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666E91
c3_at 0x5e76, 2, mov esi, dword [eax] ; VA=00666E93
c3_at 0x5e78, 3, call dword [byte esi + 0x30] ; VA=00666E95
c3_at 0x5e7b, 5, mov ecx, strict dword 0x678354 ; VA=00666E98
c3_at 0x5e80, 5, mov edx, strict dword 0x66d5bc ; VA=00666E9D
c3_at 0x5e85, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666EA2
c3_at 0x5e87, 2, mov esi, dword [eax] ; VA=00666EA4
c3_at 0x5e89, 3, call dword [byte esi + 0x30] ; VA=00666EA6
c3_at 0x5e8c, 5, mov ecx, strict dword 0x678398 ; VA=00666EA9
c3_at 0x5e91, 5, mov edx, strict dword 0x66d604 ; VA=00666EAE
c3_at 0x5e96, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666EB3
c3_at 0x5e98, 2, mov esi, dword [eax] ; VA=00666EB5
c3_at 0x5e9a, 3, call dword [byte esi + 0x30] ; VA=00666EB7
c3_at 0x5e9d, 5, mov ecx, strict dword 0x6783d0 ; VA=00666EBA
c3_at 0x5ea2, 5, mov edx, strict dword 0x66d644 ; VA=00666EBF
c3_at 0x5ea7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666EC4
c3_at 0x5ea9, 2, mov esi, dword [eax] ; VA=00666EC6
c3_at 0x5eab, 3, call dword [byte esi + 0x30] ; VA=00666EC8
c3_at 0x5eae, 5, mov ecx, strict dword 0x678408 ; VA=00666ECB
c3_at 0x5eb3, 5, mov edx, strict dword 0x66d684 ; VA=00666ED0
c3_at 0x5eb8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666ED5
c3_at 0x5eba, 2, mov esi, dword [eax] ; VA=00666ED7
c3_at 0x5ebc, 3, call dword [byte esi + 0x30] ; VA=00666ED9
c3_at 0x5ebf, 5, mov ecx, strict dword 0x678430 ; VA=00666EDC
c3_at 0x5ec4, 5, mov edx, strict dword 0x66d6d0 ; VA=00666EE1
c3_at 0x5ec9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666EE6
c3_at 0x5ecb, 2, mov esi, dword [eax] ; VA=00666EE8
c3_at 0x5ecd, 3, call dword [byte esi + 0x30] ; VA=00666EEA
c3_at 0x5ed0, 5, mov ecx, strict dword 0x678458 ; VA=00666EED
c3_at 0x5ed5, 5, mov edx, strict dword 0x66d714 ; VA=00666EF2
c3_at 0x5eda, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666EF7
c3_at 0x5edc, 2, mov esi, dword [eax] ; VA=00666EF9
c3_at 0x5ede, 3, call dword [byte esi + 0x30] ; VA=00666EFB
c3_at 0x5ee1, 5, mov ecx, strict dword 0x678490 ; VA=00666EFE
c3_at 0x5ee6, 5, mov edx, strict dword 0x66d75c ; VA=00666F03
c3_at 0x5eeb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666F08
c3_at 0x5eed, 2, mov esi, dword [eax] ; VA=00666F0A
c3_at 0x5eef, 3, call dword [byte esi + 0x30] ; VA=00666F0C
c3_at 0x5ef2, 5, mov ecx, strict dword 0x6784c8 ; VA=00666F0F
c3_at 0x5ef7, 5, mov edx, strict dword 0x66d79c ; VA=00666F14
c3_at 0x5efc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666F19
c3_at 0x5efe, 2, mov esi, dword [eax] ; VA=00666F1B
c3_at 0x5f00, 3, call dword [byte esi + 0x30] ; VA=00666F1D
c3_at 0x5f03, 5, mov ecx, strict dword 0x6784f4 ; VA=00666F20
c3_at 0x5f08, 5, mov edx, strict dword 0x66d7e4 ; VA=00666F25
c3_at 0x5f0d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666F2A
c3_at 0x5f0f, 2, mov esi, dword [eax] ; VA=00666F2C
c3_at 0x5f11, 3, call dword [byte esi + 0x30] ; VA=00666F2E
c3_at 0x5f14, 5, mov ecx, strict dword 0x678544 ; VA=00666F31
c3_at 0x5f19, 5, mov edx, strict dword 0x66d828 ; VA=00666F36
c3_at 0x5f1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666F3B
c3_at 0x5f20, 2, mov esi, dword [eax] ; VA=00666F3D
c3_at 0x5f22, 3, call dword [byte esi + 0x30] ; VA=00666F3F
c3_at 0x5f25, 5, mov ecx, strict dword 0x67856c ; VA=00666F42
c3_at 0x5f2a, 5, mov edx, strict dword 0x66d868 ; VA=00666F47
c3_at 0x5f2f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666F4C
c3_at 0x5f31, 2, mov esi, dword [eax] ; VA=00666F4E
c3_at 0x5f33, 3, call dword [byte esi + 0x30] ; VA=00666F50
c3_at 0x5f36, 5, mov ecx, strict dword 0x678670 ; VA=00666F53
c3_at 0x5f3b, 5, mov edx, strict dword 0x66d8c8 ; VA=00666F58
c3_at 0x5f40, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666F5D
c3_at 0x5f42, 2, mov esi, dword [eax] ; VA=00666F5F
c3_at 0x5f44, 3, call dword [byte esi + 0x30] ; VA=00666F61
c3_at 0x5f47, 5, mov ecx, strict dword 0x678690 ; VA=00666F64
c3_at 0x5f4c, 5, mov edx, strict dword 0x66d904 ; VA=00666F69
c3_at 0x5f51, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666F6E
c3_at 0x5f53, 2, mov esi, dword [eax] ; VA=00666F70
c3_at 0x5f55, 3, call dword [byte esi + 0x30] ; VA=00666F72
c3_at 0x5f58, 5, mov ecx, strict dword 0x6786b0 ; VA=00666F75
c3_at 0x5f5d, 5, mov edx, strict dword 0x66d93c ; VA=00666F7A
c3_at 0x5f62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666F7F
c3_at 0x5f64, 2, mov esi, dword [eax] ; VA=00666F81
c3_at 0x5f66, 3, call dword [byte esi + 0x30] ; VA=00666F83
c3_at 0x5f69, 5, mov ecx, strict dword 0x678728 ; VA=00666F86
c3_at 0x5f6e, 5, mov edx, strict dword 0x66d99c ; VA=00666F8B
c3_at 0x5f73, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666F90
c3_at 0x5f75, 2, mov esi, dword [eax] ; VA=00666F92
c3_at 0x5f77, 3, call dword [byte esi + 0x30] ; VA=00666F94
c3_at 0x5f7a, 5, mov ecx, strict dword 0x678760 ; VA=00666F97
c3_at 0x5f7f, 5, mov edx, strict dword 0x66d9e0 ; VA=00666F9C
c3_at 0x5f84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666FA1
c3_at 0x5f86, 2, mov esi, dword [eax] ; VA=00666FA3
c3_at 0x5f88, 3, call dword [byte esi + 0x30] ; VA=00666FA5
c3_at 0x5f8b, 5, mov ecx, strict dword 0x67878c ; VA=00666FA8
c3_at 0x5f90, 5, mov edx, strict dword 0x66da18 ; VA=00666FAD
c3_at 0x5f95, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666FB2
c3_at 0x5f97, 2, mov esi, dword [eax] ; VA=00666FB4
c3_at 0x5f99, 3, call dword [byte esi + 0x30] ; VA=00666FB6
c3_at 0x5f9c, 5, mov ecx, strict dword 0x6787b8 ; VA=00666FB9
c3_at 0x5fa1, 5, mov edx, strict dword 0x66da58 ; VA=00666FBE
c3_at 0x5fa6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666FC3
c3_at 0x5fa8, 2, mov esi, dword [eax] ; VA=00666FC5
c3_at 0x5faa, 3, call dword [byte esi + 0x30] ; VA=00666FC7
c3_at 0x5fad, 5, mov ecx, strict dword 0x6787e4 ; VA=00666FCA
c3_at 0x5fb2, 5, mov edx, strict dword 0x66da98 ; VA=00666FCF
c3_at 0x5fb7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666FD4
c3_at 0x5fb9, 2, mov esi, dword [eax] ; VA=00666FD6
c3_at 0x5fbb, 3, call dword [byte esi + 0x30] ; VA=00666FD8
c3_at 0x5fbe, 5, mov ecx, strict dword 0x678828 ; VA=00666FDB
c3_at 0x5fc3, 5, mov edx, strict dword 0x66dae4 ; VA=00666FE0
c3_at 0x5fc8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666FE5
c3_at 0x5fca, 2, mov esi, dword [eax] ; VA=00666FE7
c3_at 0x5fcc, 3, call dword [byte esi + 0x30] ; VA=00666FE9
c3_at 0x5fcf, 5, mov ecx, strict dword 0x67883c ; VA=00666FEC
c3_at 0x5fd4, 5, mov edx, strict dword 0x66db18 ; VA=00666FF1
c3_at 0x5fd9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00666FF6
c3_at 0x5fdb, 2, mov esi, dword [eax] ; VA=00666FF8
c3_at 0x5fdd, 3, call dword [byte esi + 0x30] ; VA=00666FFA
c3_at 0x5fe0, 5, mov ecx, strict dword 0x67885c ; VA=00666FFD
c3_at 0x5fe5, 5, mov edx, strict dword 0x66db4c ; VA=00667002
c3_at 0x5fea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667007
c3_at 0x5fec, 2, mov esi, dword [eax] ; VA=00667009
c3_at 0x5fee, 3, call dword [byte esi + 0x30] ; VA=0066700B
c3_at 0x5ff1, 5, mov ecx, strict dword 0x67889c ; VA=0066700E
c3_at 0x5ff6, 5, mov edx, strict dword 0x66db8c ; VA=00667013
c3_at 0x5ffb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667018
c3_at 0x5ffd, 2, mov esi, dword [eax] ; VA=0066701A
c3_at 0x5fff, 3, call dword [byte esi + 0x30] ; VA=0066701C
c3_at 0x6002, 5, mov ecx, strict dword 0x678894 ; VA=0066701F
c3_at 0x6007, 5, mov edx, strict dword 0x66dbd8 ; VA=00667024
c3_at 0x600c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667029
c3_at 0x600e, 2, mov esi, dword [eax] ; VA=0066702B
c3_at 0x6010, 3, call dword [byte esi + 0x30] ; VA=0066702D
c3_at 0x6013, 5, mov ecx, strict dword 0x6788c0 ; VA=00667030
c3_at 0x6018, 5, mov edx, strict dword 0x66dc10 ; VA=00667035
c3_at 0x601d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066703A
c3_at 0x601f, 2, mov esi, dword [eax] ; VA=0066703C
c3_at 0x6021, 3, call dword [byte esi + 0x30] ; VA=0066703E
c3_at 0x6024, 5, mov ecx, strict dword 0x6788f4 ; VA=00667041
c3_at 0x6029, 5, mov edx, strict dword 0x66dc54 ; VA=00667046
c3_at 0x602e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066704B
c3_at 0x6030, 2, mov esi, dword [eax] ; VA=0066704D
c3_at 0x6032, 3, call dword [byte esi + 0x30] ; VA=0066704F
c3_at 0x6035, 5, mov ecx, strict dword 0x678914 ; VA=00667052
c3_at 0x603a, 5, mov edx, strict dword 0x66dc94 ; VA=00667057
c3_at 0x603f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066705C
c3_at 0x6041, 2, mov esi, dword [eax] ; VA=0066705E
c3_at 0x6043, 3, call dword [byte esi + 0x30] ; VA=00667060
c3_at 0x6046, 5, mov ecx, strict dword 0x6789f0 ; VA=00667063
c3_at 0x604b, 5, mov edx, strict dword 0x66dd00 ; VA=00667068
c3_at 0x6050, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066706D
c3_at 0x6052, 2, mov esi, dword [eax] ; VA=0066706F
c3_at 0x6054, 3, call dword [byte esi + 0x30] ; VA=00667071
c3_at 0x6057, 5, mov ecx, strict dword 0x678a28 ; VA=00667074
c3_at 0x605c, 5, mov edx, strict dword 0x66dd58 ; VA=00667079
c3_at 0x6061, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066707E
c3_at 0x6063, 2, mov esi, dword [eax] ; VA=00667080
c3_at 0x6065, 3, call dword [byte esi + 0x30] ; VA=00667082
c3_at 0x6068, 5, mov ecx, strict dword 0x678a60 ; VA=00667085
c3_at 0x606d, 5, mov edx, strict dword 0x66ddb0 ; VA=0066708A
c3_at 0x6072, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066708F
c3_at 0x6074, 2, mov esi, dword [eax] ; VA=00667091
c3_at 0x6076, 3, call dword [byte esi + 0x30] ; VA=00667093
c3_at 0x6079, 5, mov ecx, strict dword 0x678adc ; VA=00667096
c3_at 0x607e, 5, mov edx, strict dword 0x66de28 ; VA=0066709B
c3_at 0x6083, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006670A0
c3_at 0x6085, 2, mov esi, dword [eax] ; VA=006670A2
c3_at 0x6087, 3, call dword [byte esi + 0x30] ; VA=006670A4
c3_at 0x608a, 5, mov ecx, strict dword 0x678b50 ; VA=006670A7
c3_at 0x608f, 5, mov edx, strict dword 0x66dea4 ; VA=006670AC
c3_at 0x6094, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006670B1
c3_at 0x6096, 2, mov esi, dword [eax] ; VA=006670B3
c3_at 0x6098, 3, call dword [byte esi + 0x30] ; VA=006670B5
c3_at 0x609b, 5, mov ecx, strict dword 0x678b98 ; VA=006670B8
c3_at 0x60a0, 5, mov edx, strict dword 0x66deec ; VA=006670BD
c3_at 0x60a5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006670C2
c3_at 0x60a7, 2, mov esi, dword [eax] ; VA=006670C4
c3_at 0x60a9, 3, call dword [byte esi + 0x30] ; VA=006670C6
c3_at 0x60ac, 5, mov ecx, strict dword 0x678bbc ; VA=006670C9
c3_at 0x60b1, 5, mov edx, strict dword 0x66df2c ; VA=006670CE
c3_at 0x60b6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006670D3
c3_at 0x60b8, 2, mov esi, dword [eax] ; VA=006670D5
c3_at 0x60ba, 3, call dword [byte esi + 0x30] ; VA=006670D7
c3_at 0x60bd, 5, mov ecx, strict dword 0x678be0 ; VA=006670DA
c3_at 0x60c2, 5, mov edx, strict dword 0x66df74 ; VA=006670DF
c3_at 0x60c7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006670E4
c3_at 0x60c9, 2, mov esi, dword [eax] ; VA=006670E6
c3_at 0x60cb, 3, call dword [byte esi + 0x30] ; VA=006670E8
c3_at 0x60ce, 5, mov ecx, strict dword 0x678c04 ; VA=006670EB
c3_at 0x60d3, 5, mov edx, strict dword 0x66dfb8 ; VA=006670F0
c3_at 0x60d8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006670F5
c3_at 0x60da, 2, mov esi, dword [eax] ; VA=006670F7
c3_at 0x60dc, 3, call dword [byte esi + 0x30] ; VA=006670F9
c3_at 0x60df, 5, mov ecx, strict dword 0x678c28 ; VA=006670FC
c3_at 0x60e4, 5, mov edx, strict dword 0x66dff4 ; VA=00667101
c3_at 0x60e9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667106
c3_at 0x60eb, 2, mov esi, dword [eax] ; VA=00667108
c3_at 0x60ed, 3, call dword [byte esi + 0x30] ; VA=0066710A
c3_at 0x60f0, 5, mov ecx, strict dword 0x678c4c ; VA=0066710D
c3_at 0x60f5, 5, mov edx, strict dword 0x66e038 ; VA=00667112
c3_at 0x60fa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667117
c3_at 0x60fc, 2, mov esi, dword [eax] ; VA=00667119
c3_at 0x60fe, 3, call dword [byte esi + 0x30] ; VA=0066711B
c3_at 0x6101, 5, mov ecx, strict dword 0x678c70 ; VA=0066711E
c3_at 0x6106, 5, mov edx, strict dword 0x66e078 ; VA=00667123
c3_at 0x610b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667128
c3_at 0x610d, 2, mov esi, dword [eax] ; VA=0066712A
c3_at 0x610f, 3, call dword [byte esi + 0x30] ; VA=0066712C
c3_at 0x6112, 5, mov ecx, strict dword 0x678c94 ; VA=0066712F
c3_at 0x6117, 5, mov edx, strict dword 0x66e0b4 ; VA=00667134
c3_at 0x611c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667139
c3_at 0x611e, 2, mov esi, dword [eax] ; VA=0066713B
c3_at 0x6120, 3, call dword [byte esi + 0x30] ; VA=0066713D
c3_at 0x6123, 5, mov ecx, strict dword 0x678cb8 ; VA=00667140
c3_at 0x6128, 5, mov edx, strict dword 0x66e0f8 ; VA=00667145
c3_at 0x612d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066714A
c3_at 0x612f, 2, mov esi, dword [eax] ; VA=0066714C
c3_at 0x6131, 3, call dword [byte esi + 0x30] ; VA=0066714E
c3_at 0x6134, 5, mov ecx, strict dword 0x678cdc ; VA=00667151
c3_at 0x6139, 5, mov edx, strict dword 0x66e13c ; VA=00667156
c3_at 0x613e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066715B
c3_at 0x6140, 2, mov esi, dword [eax] ; VA=0066715D
c3_at 0x6142, 3, call dword [byte esi + 0x30] ; VA=0066715F
c3_at 0x6145, 5, mov ecx, strict dword 0x678d00 ; VA=00667162
c3_at 0x614a, 5, mov edx, strict dword 0x66e180 ; VA=00667167
c3_at 0x614f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066716C
c3_at 0x6151, 2, mov esi, dword [eax] ; VA=0066716E
c3_at 0x6153, 3, call dword [byte esi + 0x30] ; VA=00667170
c3_at 0x6156, 5, mov ecx, strict dword 0x678d24 ; VA=00667173
c3_at 0x615b, 5, mov edx, strict dword 0x66e1c4 ; VA=00667178
c3_at 0x6160, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066717D
c3_at 0x6162, 2, mov esi, dword [eax] ; VA=0066717F
c3_at 0x6164, 3, call dword [byte esi + 0x30] ; VA=00667181
c3_at 0x6167, 5, mov ecx, strict dword 0x678d64 ; VA=00667184
c3_at 0x616c, 5, mov edx, strict dword 0x66e200 ; VA=00667189
c3_at 0x6171, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066718E
c3_at 0x6173, 2, mov esi, dword [eax] ; VA=00667190
c3_at 0x6175, 3, call dword [byte esi + 0x30] ; VA=00667192
c3_at 0x6178, 5, mov ecx, strict dword 0x678da0 ; VA=00667195
c3_at 0x617d, 5, mov edx, strict dword 0x66e240 ; VA=0066719A
c3_at 0x6182, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066719F
c3_at 0x6184, 2, mov esi, dword [eax] ; VA=006671A1
c3_at 0x6186, 3, call dword [byte esi + 0x30] ; VA=006671A3
c3_at 0x6189, 5, mov ecx, strict dword 0x678ef4 ; VA=006671A6
c3_at 0x618e, 5, mov edx, strict dword 0x66e288 ; VA=006671AB
c3_at 0x6193, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006671B0
c3_at 0x6195, 2, mov esi, dword [eax] ; VA=006671B2
c3_at 0x6197, 3, call dword [byte esi + 0x30] ; VA=006671B4
c3_at 0x619a, 5, mov ecx, strict dword 0x678f14 ; VA=006671B7
c3_at 0x619f, 5, mov edx, strict dword 0x66e2b4 ; VA=006671BC
c3_at 0x61a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006671C1
c3_at 0x61a6, 2, mov esi, dword [eax] ; VA=006671C3
c3_at 0x61a8, 3, call dword [byte esi + 0x30] ; VA=006671C5
c3_at 0x61ab, 5, mov ecx, strict dword 0x678de8 ; VA=006671C8
c3_at 0x61b0, 5, mov edx, strict dword 0x66e2e4 ; VA=006671CD
c3_at 0x61b5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006671D2
c3_at 0x61b7, 2, mov esi, dword [eax] ; VA=006671D4
c3_at 0x61b9, 3, call dword [byte esi + 0x30] ; VA=006671D6
c3_at 0x61bc, 5, mov ecx, strict dword 0x678e28 ; VA=006671D9
c3_at 0x61c1, 5, mov edx, strict dword 0x66e324 ; VA=006671DE
c3_at 0x61c6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006671E3
c3_at 0x61c8, 2, mov esi, dword [eax] ; VA=006671E5
c3_at 0x61ca, 3, call dword [byte esi + 0x30] ; VA=006671E7
c3_at 0x61cd, 5, mov ecx, strict dword 0x678e8c ; VA=006671EA
c3_at 0x61d2, 5, mov edx, strict dword 0x66e368 ; VA=006671EF
c3_at 0x61d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006671F4
c3_at 0x61d9, 2, mov esi, dword [eax] ; VA=006671F6
c3_at 0x61db, 3, call dword [byte esi + 0x30] ; VA=006671F8
c3_at 0x61de, 5, mov ecx, strict dword 0x678ed4 ; VA=006671FB
c3_at 0x61e3, 5, mov edx, strict dword 0x66e3b8 ; VA=00667200
c3_at 0x61e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667205
c3_at 0x61ea, 2, mov esi, dword [eax] ; VA=00667207
c3_at 0x61ec, 3, call dword [byte esi + 0x30] ; VA=00667209
c3_at 0x61ef, 5, mov ecx, strict dword 0x678f30 ; VA=0066720C
c3_at 0x61f4, 5, mov edx, strict dword 0x66e3e8 ; VA=00667211
c3_at 0x61f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667216
c3_at 0x61fb, 2, mov esi, dword [eax] ; VA=00667218
c3_at 0x61fd, 3, call dword [byte esi + 0x30] ; VA=0066721A
c3_at 0x6200, 5, mov ecx, strict dword 0x678f6c ; VA=0066721D
c3_at 0x6205, 5, mov edx, strict dword 0x66e428 ; VA=00667222
c3_at 0x620a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667227
c3_at 0x620c, 2, mov esi, dword [eax] ; VA=00667229
c3_at 0x620e, 3, call dword [byte esi + 0x30] ; VA=0066722B
c3_at 0x6211, 5, mov ecx, strict dword 0x678fb0 ; VA=0066722E
c3_at 0x6216, 5, mov edx, strict dword 0x66e46c ; VA=00667233
c3_at 0x621b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667238
c3_at 0x621d, 2, mov esi, dword [eax] ; VA=0066723A
c3_at 0x621f, 3, call dword [byte esi + 0x30] ; VA=0066723C
c3_at 0x6222, 5, mov ecx, strict dword 0x678ff8 ; VA=0066723F
c3_at 0x6227, 5, mov edx, strict dword 0x66e4b8 ; VA=00667244
c3_at 0x622c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667249
c3_at 0x622e, 2, mov esi, dword [eax] ; VA=0066724B
c3_at 0x6230, 3, call dword [byte esi + 0x30] ; VA=0066724D
c3_at 0x6233, 5, mov ecx, strict dword 0x679018 ; VA=00667250
c3_at 0x6238, 5, mov edx, strict dword 0x66e4e8 ; VA=00667255
c3_at 0x623d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066725A
c3_at 0x623f, 2, mov esi, dword [eax] ; VA=0066725C
c3_at 0x6241, 3, call dword [byte esi + 0x30] ; VA=0066725E
c3_at 0x6244, 5, mov ecx, strict dword 0x67904c ; VA=00667261
c3_at 0x6249, 5, mov edx, strict dword 0x66e544 ; VA=00667266
c3_at 0x624e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066726B
c3_at 0x6250, 2, mov esi, dword [eax] ; VA=0066726D
c3_at 0x6252, 3, call dword [byte esi + 0x30] ; VA=0066726F
c3_at 0x6255, 5, mov ecx, strict dword 0x679068 ; VA=00667272
c3_at 0x625a, 5, mov edx, strict dword 0x66e584 ; VA=00667277
c3_at 0x625f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066727C
c3_at 0x6261, 2, mov esi, dword [eax] ; VA=0066727E
c3_at 0x6263, 3, call dword [byte esi + 0x30] ; VA=00667280
c3_at 0x6266, 5, mov ecx, strict dword 0x6790a4 ; VA=00667283
c3_at 0x626b, 5, mov edx, strict dword 0x66e5c0 ; VA=00667288
c3_at 0x6270, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066728D
c3_at 0x6272, 2, mov esi, dword [eax] ; VA=0066728F
c3_at 0x6274, 3, call dword [byte esi + 0x30] ; VA=00667291
c3_at 0x6277, 5, mov ecx, strict dword 0x6790f8 ; VA=00667294
c3_at 0x627c, 5, mov edx, strict dword 0x66e60c ; VA=00667299
c3_at 0x6281, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066729E
c3_at 0x6283, 2, mov esi, dword [eax] ; VA=006672A0
c3_at 0x6285, 3, call dword [byte esi + 0x30] ; VA=006672A2
c3_at 0x6288, 5, mov ecx, strict dword 0x67914c ; VA=006672A5
c3_at 0x628d, 5, mov edx, strict dword 0x66e65c ; VA=006672AA
c3_at 0x6292, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006672AF
c3_at 0x6294, 2, mov esi, dword [eax] ; VA=006672B1
c3_at 0x6296, 3, call dword [byte esi + 0x30] ; VA=006672B3
c3_at 0x6299, 5, mov ecx, strict dword 0x6791ac ; VA=006672B6
c3_at 0x629e, 5, mov edx, strict dword 0x66e6b4 ; VA=006672BB
c3_at 0x62a3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006672C0
c3_at 0x62a5, 2, mov esi, dword [eax] ; VA=006672C2
c3_at 0x62a7, 3, call dword [byte esi + 0x30] ; VA=006672C4
c3_at 0x62aa, 5, mov ecx, strict dword 0x6791e8 ; VA=006672C7
c3_at 0x62af, 5, mov edx, strict dword 0x66e6f8 ; VA=006672CC
c3_at 0x62b4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006672D1
c3_at 0x62b6, 2, mov esi, dword [eax] ; VA=006672D3
c3_at 0x62b8, 3, call dword [byte esi + 0x30] ; VA=006672D5
c3_at 0x62bb, 5, mov ecx, strict dword 0x67922c ; VA=006672D8
c3_at 0x62c0, 5, mov edx, strict dword 0x66e748 ; VA=006672DD
c3_at 0x62c5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006672E2
c3_at 0x62c7, 2, mov esi, dword [eax] ; VA=006672E4
c3_at 0x62c9, 3, call dword [byte esi + 0x30] ; VA=006672E6
c3_at 0x62cc, 5, mov ecx, strict dword 0x679270 ; VA=006672E9
c3_at 0x62d1, 5, mov edx, strict dword 0x66e7ac ; VA=006672EE
c3_at 0x62d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006672F3
c3_at 0x62d8, 2, mov esi, dword [eax] ; VA=006672F5
c3_at 0x62da, 3, call dword [byte esi + 0x30] ; VA=006672F7
c3_at 0x62dd, 5, mov ecx, strict dword 0x6792d4 ; VA=006672FA
c3_at 0x62e2, 5, mov edx, strict dword 0x66e81c ; VA=006672FF
c3_at 0x62e7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667304
c3_at 0x62e9, 2, mov esi, dword [eax] ; VA=00667306
c3_at 0x62eb, 3, call dword [byte esi + 0x30] ; VA=00667308
c3_at 0x62ee, 5, mov ecx, strict dword 0x679338 ; VA=0066730B
c3_at 0x62f3, 5, mov edx, strict dword 0x66e88c ; VA=00667310
c3_at 0x62f8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667315
c3_at 0x62fa, 2, mov esi, dword [eax] ; VA=00667317
c3_at 0x62fc, 3, call dword [byte esi + 0x30] ; VA=00667319
c3_at 0x62ff, 5, mov ecx, strict dword 0x67937c ; VA=0066731C
c3_at 0x6304, 5, mov edx, strict dword 0x66e8dc ; VA=00667321
c3_at 0x6309, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667326
c3_at 0x630b, 2, mov esi, dword [eax] ; VA=00667328
c3_at 0x630d, 3, call dword [byte esi + 0x30] ; VA=0066732A
c3_at 0x6310, 5, mov ecx, strict dword 0x679404 ; VA=0066732D
c3_at 0x6315, 5, mov edx, strict dword 0x66e930 ; VA=00667332
c3_at 0x631a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667337
c3_at 0x631c, 2, mov esi, dword [eax] ; VA=00667339
c3_at 0x631e, 3, call dword [byte esi + 0x30] ; VA=0066733B
c3_at 0x6321, 5, mov ecx, strict dword 0x679448 ; VA=0066733E
c3_at 0x6326, 5, mov edx, strict dword 0x66e98c ; VA=00667343
c3_at 0x632b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667348
c3_at 0x632d, 2, mov esi, dword [eax] ; VA=0066734A
c3_at 0x632f, 3, call dword [byte esi + 0x30] ; VA=0066734C
c3_at 0x6332, 5, mov ecx, strict dword 0x67948c ; VA=0066734F
c3_at 0x6337, 5, mov edx, strict dword 0x66e9f4 ; VA=00667354
c3_at 0x633c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667359
c3_at 0x633e, 2, mov esi, dword [eax] ; VA=0066735B
c3_at 0x6340, 3, call dword [byte esi + 0x30] ; VA=0066735D
c3_at 0x6343, 5, mov ecx, strict dword 0x6793c0 ; VA=00667360
c3_at 0x6348, 5, mov edx, strict dword 0x66ea54 ; VA=00667365
c3_at 0x634d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066736A
c3_at 0x634f, 2, mov esi, dword [eax] ; VA=0066736C
c3_at 0x6351, 3, call dword [byte esi + 0x30] ; VA=0066736E
c3_at 0x6354, 5, mov ecx, strict dword 0x6794d0 ; VA=00667371
c3_at 0x6359, 5, mov edx, strict dword 0x66eaac ; VA=00667376
c3_at 0x635e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066737B
c3_at 0x6360, 2, mov esi, dword [eax] ; VA=0066737D
c3_at 0x6362, 3, call dword [byte esi + 0x30] ; VA=0066737F
c3_at 0x6365, 5, mov ecx, strict dword 0x679524 ; VA=00667382
c3_at 0x636a, 5, mov edx, strict dword 0x66eaf4 ; VA=00667387
c3_at 0x636f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066738C
c3_at 0x6371, 2, mov esi, dword [eax] ; VA=0066738E
c3_at 0x6373, 3, call dword [byte esi + 0x30] ; VA=00667390
c3_at 0x6376, 5, mov ecx, strict dword 0x679578 ; VA=00667393
c3_at 0x637b, 5, mov edx, strict dword 0x66eb38 ; VA=00667398
c3_at 0x6380, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066739D
c3_at 0x6382, 2, mov esi, dword [eax] ; VA=0066739F
c3_at 0x6384, 3, call dword [byte esi + 0x30] ; VA=006673A1
c3_at 0x6387, 5, mov ecx, strict dword 0x6795d0 ; VA=006673A4
c3_at 0x638c, 5, mov edx, strict dword 0x66eb98 ; VA=006673A9
c3_at 0x6391, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006673AE
c3_at 0x6393, 2, mov esi, dword [eax] ; VA=006673B0
c3_at 0x6395, 3, call dword [byte esi + 0x30] ; VA=006673B2
c3_at 0x6398, 5, mov ecx, strict dword 0x67962c ; VA=006673B5
c3_at 0x639d, 5, mov edx, strict dword 0x66ebf8 ; VA=006673BA
c3_at 0x63a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006673BF
c3_at 0x63a4, 2, mov esi, dword [eax] ; VA=006673C1
c3_at 0x63a6, 3, call dword [byte esi + 0x30] ; VA=006673C3
c3_at 0x63a9, 5, mov ecx, strict dword 0x679684 ; VA=006673C6
c3_at 0x63ae, 5, mov edx, strict dword 0x66ec58 ; VA=006673CB
c3_at 0x63b3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006673D0
c3_at 0x63b5, 2, mov esi, dword [eax] ; VA=006673D2
c3_at 0x63b7, 3, call dword [byte esi + 0x30] ; VA=006673D4
c3_at 0x63ba, 5, mov ecx, strict dword 0x6796f8 ; VA=006673D7
c3_at 0x63bf, 5, mov edx, strict dword 0x66ecc4 ; VA=006673DC
c3_at 0x63c4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006673E1
c3_at 0x63c6, 2, mov esi, dword [eax] ; VA=006673E3
c3_at 0x63c8, 3, call dword [byte esi + 0x30] ; VA=006673E5
c3_at 0x63cb, 5, mov ecx, strict dword 0x67974c ; VA=006673E8
c3_at 0x63d0, 5, mov edx, strict dword 0x66ed08 ; VA=006673ED
c3_at 0x63d5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006673F2
c3_at 0x63d7, 2, mov esi, dword [eax] ; VA=006673F4
c3_at 0x63d9, 3, call dword [byte esi + 0x30] ; VA=006673F6
c3_at 0x63dc, 5, mov ecx, strict dword 0x67979c ; VA=006673F9
c3_at 0x63e1, 5, mov edx, strict dword 0x66ed3c ; VA=006673FE
c3_at 0x63e6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667403
c3_at 0x63e8, 2, mov esi, dword [eax] ; VA=00667405
c3_at 0x63ea, 3, call dword [byte esi + 0x30] ; VA=00667407
c3_at 0x63ed, 5, mov ecx, strict dword 0x679828 ; VA=0066740A
c3_at 0x63f2, 5, mov edx, strict dword 0x66ed74 ; VA=0066740F
c3_at 0x63f7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667414
c3_at 0x63f9, 2, mov esi, dword [eax] ; VA=00667416
c3_at 0x63fb, 3, call dword [byte esi + 0x30] ; VA=00667418
c3_at 0x63fe, 5, mov ecx, strict dword 0x679880 ; VA=0066741B
c3_at 0x6403, 5, mov edx, strict dword 0x66edd0 ; VA=00667420
c3_at 0x6408, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667425
c3_at 0x640a, 2, mov esi, dword [eax] ; VA=00667427
c3_at 0x640c, 3, call dword [byte esi + 0x30] ; VA=00667429
c3_at 0x640f, 5, mov ecx, strict dword 0x6798f0 ; VA=0066742C
c3_at 0x6414, 5, mov edx, strict dword 0x66ee28 ; VA=00667431
c3_at 0x6419, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667436
c3_at 0x641b, 2, mov esi, dword [eax] ; VA=00667438
c3_at 0x641d, 3, call dword [byte esi + 0x30] ; VA=0066743A
c3_at 0x6420, 5, mov ecx, strict dword 0x67994c ; VA=0066743D
c3_at 0x6425, 5, mov edx, strict dword 0x66ee9c ; VA=00667442
c3_at 0x642a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667447
c3_at 0x642c, 2, mov esi, dword [eax] ; VA=00667449
c3_at 0x642e, 3, call dword [byte esi + 0x30] ; VA=0066744B
c3_at 0x6431, 5, mov ecx, strict dword 0x6799c0 ; VA=0066744E
c3_at 0x6436, 5, mov edx, strict dword 0x66ef0c ; VA=00667453
c3_at 0x643b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667458
c3_at 0x643d, 2, mov esi, dword [eax] ; VA=0066745A
c3_at 0x643f, 3, call dword [byte esi + 0x30] ; VA=0066745C
c3_at 0x6442, 5, mov ecx, strict dword 0x679a14 ; VA=0066745F
c3_at 0x6447, 5, mov edx, strict dword 0x66ef58 ; VA=00667464
c3_at 0x644c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667469
c3_at 0x644e, 2, mov esi, dword [eax] ; VA=0066746B
c3_at 0x6450, 3, call dword [byte esi + 0x30] ; VA=0066746D
c3_at 0x6453, 5, mov ecx, strict dword 0x679aa4 ; VA=00667470
c3_at 0x6458, 5, mov edx, strict dword 0x66efac ; VA=00667475
c3_at 0x645d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066747A
c3_at 0x645f, 2, mov esi, dword [eax] ; VA=0066747C
c3_at 0x6461, 3, call dword [byte esi + 0x30] ; VA=0066747E
c3_at 0x6464, 5, mov ecx, strict dword 0x679afc ; VA=00667481
c3_at 0x6469, 5, mov edx, strict dword 0x66f014 ; VA=00667486
c3_at 0x646e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066748B
c3_at 0x6470, 2, mov esi, dword [eax] ; VA=0066748D
c3_at 0x6472, 3, call dword [byte esi + 0x30] ; VA=0066748F
c3_at 0x6475, 5, mov ecx, strict dword 0x679b6c ; VA=00667492
c3_at 0x647a, 5, mov edx, strict dword 0x66f074 ; VA=00667497
c3_at 0x647f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066749C
c3_at 0x6481, 2, mov esi, dword [eax] ; VA=0066749E
c3_at 0x6483, 3, call dword [byte esi + 0x30] ; VA=006674A0
c3_at 0x6486, 5, mov ecx, strict dword 0x679bd8 ; VA=006674A3
c3_at 0x648b, 5, mov edx, strict dword 0x66f0cc ; VA=006674A8
c3_at 0x6490, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006674AD
c3_at 0x6492, 2, mov esi, dword [eax] ; VA=006674AF
c3_at 0x6494, 3, call dword [byte esi + 0x30] ; VA=006674B1
c3_at 0x6497, 5, mov ecx, strict dword 0x679c98 ; VA=006674B4
c3_at 0x649c, 5, mov edx, strict dword 0x66f12c ; VA=006674B9
c3_at 0x64a1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006674BE
c3_at 0x64a3, 2, mov esi, dword [eax] ; VA=006674C0
c3_at 0x64a5, 3, call dword [byte esi + 0x30] ; VA=006674C2
c3_at 0x64a8, 5, mov ecx, strict dword 0x679cf0 ; VA=006674C5
c3_at 0x64ad, 5, mov edx, strict dword 0x66f18c ; VA=006674CA
c3_at 0x64b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006674CF
c3_at 0x64b4, 2, mov esi, dword [eax] ; VA=006674D1
c3_at 0x64b6, 3, call dword [byte esi + 0x30] ; VA=006674D3
c3_at 0x64b9, 5, mov ecx, strict dword 0x679d48 ; VA=006674D6
c3_at 0x64be, 5, mov edx, strict dword 0x66f1e4 ; VA=006674DB
c3_at 0x64c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006674E0
c3_at 0x64c5, 2, mov esi, dword [eax] ; VA=006674E2
c3_at 0x64c7, 3, call dword [byte esi + 0x30] ; VA=006674E4
c3_at 0x64ca, 5, mov ecx, strict dword 0x679d9c ; VA=006674E7
c3_at 0x64cf, 5, mov edx, strict dword 0x66f234 ; VA=006674EC
c3_at 0x64d4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006674F1
c3_at 0x64d6, 2, mov esi, dword [eax] ; VA=006674F3
c3_at 0x64d8, 3, call dword [byte esi + 0x30] ; VA=006674F5
c3_at 0x64db, 5, mov ecx, strict dword 0x679df0 ; VA=006674F8
c3_at 0x64e0, 5, mov edx, strict dword 0x66f278 ; VA=006674FD
c3_at 0x64e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667502
c3_at 0x64e7, 2, mov esi, dword [eax] ; VA=00667504
c3_at 0x64e9, 3, call dword [byte esi + 0x30] ; VA=00667506
c3_at 0x64ec, 5, mov ecx, strict dword 0x679e60 ; VA=00667509
c3_at 0x64f1, 5, mov edx, strict dword 0x66f2c8 ; VA=0066750E
c3_at 0x64f6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667513
c3_at 0x64f8, 2, mov esi, dword [eax] ; VA=00667515
c3_at 0x64fa, 3, call dword [byte esi + 0x30] ; VA=00667517
c3_at 0x64fd, 5, mov ecx, strict dword 0x679ef0 ; VA=0066751A
c3_at 0x6502, 5, mov edx, strict dword 0x66f31c ; VA=0066751F
c3_at 0x6507, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667524
c3_at 0x6509, 2, mov esi, dword [eax] ; VA=00667526
c3_at 0x650b, 3, call dword [byte esi + 0x30] ; VA=00667528
c3_at 0x650e, 5, mov ecx, strict dword 0x679f44 ; VA=0066752B
c3_at 0x6513, 5, mov edx, strict dword 0x66f360 ; VA=00667530
c3_at 0x6518, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667535
c3_at 0x651a, 2, mov esi, dword [eax] ; VA=00667537
c3_at 0x651c, 3, call dword [byte esi + 0x30] ; VA=00667539
c3_at 0x651f, 5, mov ecx, strict dword 0x679f9c ; VA=0066753C
c3_at 0x6524, 5, mov edx, strict dword 0x66f3c0 ; VA=00667541
c3_at 0x6529, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667546
c3_at 0x652b, 2, mov esi, dword [eax] ; VA=00667548
c3_at 0x652d, 3, call dword [byte esi + 0x30] ; VA=0066754A
c3_at 0x6530, 5, mov ecx, strict dword 0x67a010 ; VA=0066754D
c3_at 0x6535, 5, mov edx, strict dword 0x66f41c ; VA=00667552
c3_at 0x653a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667557
c3_at 0x653c, 2, mov esi, dword [eax] ; VA=00667559
c3_at 0x653e, 3, call dword [byte esi + 0x30] ; VA=0066755B
c3_at 0x6541, 5, mov ecx, strict dword 0x67a0e4 ; VA=0066755E
c3_at 0x6546, 5, mov edx, strict dword 0x66f474 ; VA=00667563
c3_at 0x654b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667568
c3_at 0x654d, 2, mov esi, dword [eax] ; VA=0066756A
c3_at 0x654f, 3, call dword [byte esi + 0x30] ; VA=0066756C
c3_at 0x6552, 5, mov ecx, strict dword 0x67a138 ; VA=0066756F
c3_at 0x6557, 5, mov edx, strict dword 0x66f4c4 ; VA=00667574
c3_at 0x655c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667579
c3_at 0x655e, 2, mov esi, dword [eax] ; VA=0066757B
c3_at 0x6560, 3, call dword [byte esi + 0x30] ; VA=0066757D
c3_at 0x6563, 5, mov ecx, strict dword 0x67a190 ; VA=00667580
c3_at 0x6568, 5, mov edx, strict dword 0x66f508 ; VA=00667585
c3_at 0x656d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066758A
c3_at 0x656f, 2, mov esi, dword [eax] ; VA=0066758C
c3_at 0x6571, 3, call dword [byte esi + 0x30] ; VA=0066758E
c3_at 0x6574, 5, mov ecx, strict dword 0x67a1e4 ; VA=00667591
c3_at 0x6579, 5, mov edx, strict dword 0x66f55c ; VA=00667596
c3_at 0x657e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066759B
c3_at 0x6580, 2, mov esi, dword [eax] ; VA=0066759D
c3_at 0x6582, 3, call dword [byte esi + 0x30] ; VA=0066759F
c3_at 0x6585, 5, mov ecx, strict dword 0x67a330 ; VA=006675A2
c3_at 0x658a, 5, mov edx, strict dword 0x66f5a0 ; VA=006675A7
c3_at 0x658f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006675AC
c3_at 0x6591, 2, mov esi, dword [eax] ; VA=006675AE
c3_at 0x6593, 3, call dword [byte esi + 0x30] ; VA=006675B0
c3_at 0x6596, 5, mov ecx, strict dword 0x67a23c ; VA=006675B3
c3_at 0x659b, 5, mov edx, strict dword 0x66f5ec ; VA=006675B8
c3_at 0x65a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006675BD
c3_at 0x65a2, 2, mov esi, dword [eax] ; VA=006675BF
c3_at 0x65a4, 3, call dword [byte esi + 0x30] ; VA=006675C1
c3_at 0x65a7, 5, mov ecx, strict dword 0x67a28c ; VA=006675C4
c3_at 0x65ac, 5, mov edx, strict dword 0x66f634 ; VA=006675C9
c3_at 0x65b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006675CE
c3_at 0x65b3, 2, mov esi, dword [eax] ; VA=006675D0
c3_at 0x65b5, 3, call dword [byte esi + 0x30] ; VA=006675D2
c3_at 0x65b8, 5, mov ecx, strict dword 0x67a2dc ; VA=006675D5
c3_at 0x65bd, 5, mov edx, strict dword 0x66f67c ; VA=006675DA
c3_at 0x65c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006675DF
c3_at 0x65c4, 2, mov esi, dword [eax] ; VA=006675E1
c3_at 0x65c6, 3, call dword [byte esi + 0x30] ; VA=006675E3
c3_at 0x65c9, 5, mov ecx, strict dword 0x67a068 ; VA=006675E6
c3_at 0x65ce, 5, mov edx, strict dword 0x66f6c4 ; VA=006675EB
c3_at 0x65d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006675F0
c3_at 0x65d5, 2, mov esi, dword [eax] ; VA=006675F2
c3_at 0x65d7, 3, call dword [byte esi + 0x30] ; VA=006675F4
c3_at 0x65da, 5, mov ecx, strict dword 0x67a0ac ; VA=006675F7
c3_at 0x65df, 5, mov edx, strict dword 0x66f714 ; VA=006675FC
c3_at 0x65e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667601
c3_at 0x65e6, 2, mov esi, dword [eax] ; VA=00667603
c3_at 0x65e8, 3, call dword [byte esi + 0x30] ; VA=00667605
c3_at 0x65eb, 5, mov ecx, strict dword 0x67a384 ; VA=00667608
c3_at 0x65f0, 5, mov edx, strict dword 0x66f758 ; VA=0066760D
c3_at 0x65f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667612
c3_at 0x65f7, 2, mov esi, dword [eax] ; VA=00667614
c3_at 0x65f9, 3, call dword [byte esi + 0x30] ; VA=00667616
c3_at 0x65fc, 5, mov ecx, strict dword 0x67a38c ; VA=00667619
c3_at 0x6601, 5, mov edx, strict dword 0x66f78c ; VA=0066761E
c3_at 0x6606, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667623
c3_at 0x6608, 2, mov esi, dword [eax] ; VA=00667625
c3_at 0x660a, 3, call dword [byte esi + 0x30] ; VA=00667627
c3_at 0x660d, 5, mov ecx, strict dword 0x67a448 ; VA=0066762A
c3_at 0x6612, 5, mov edx, strict dword 0x66f7d4 ; VA=0066762F
c3_at 0x6617, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667634
c3_at 0x6619, 2, mov esi, dword [eax] ; VA=00667636
c3_at 0x661b, 3, call dword [byte esi + 0x30] ; VA=00667638
c3_at 0x661e, 5, mov ecx, strict dword 0x67a558 ; VA=0066763B
c3_at 0x6623, 5, mov edx, strict dword 0x66f818 ; VA=00667640
c3_at 0x6628, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667645
c3_at 0x662a, 2, mov esi, dword [eax] ; VA=00667647
c3_at 0x662c, 3, call dword [byte esi + 0x30] ; VA=00667649
c3_at 0x662f, 5, mov ecx, strict dword 0x67a5ac ; VA=0066764C
c3_at 0x6634, 5, mov edx, strict dword 0x66f85c ; VA=00667651
c3_at 0x6639, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667656
c3_at 0x663b, 2, mov esi, dword [eax] ; VA=00667658
c3_at 0x663d, 3, call dword [byte esi + 0x30] ; VA=0066765A
c3_at 0x6640, 5, mov ecx, strict dword 0x67a65c ; VA=0066765D
c3_at 0x6645, 5, mov edx, strict dword 0x66f8dc ; VA=00667662
c3_at 0x664a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667667
c3_at 0x664c, 2, mov esi, dword [eax] ; VA=00667669
c3_at 0x664e, 3, call dword [byte esi + 0x30] ; VA=0066766B
c3_at 0x6651, 5, mov ecx, strict dword 0x67a6e4 ; VA=0066766E
c3_at 0x6656, 5, mov edx, strict dword 0x66f958 ; VA=00667673
c3_at 0x665b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667678
c3_at 0x665d, 2, mov esi, dword [eax] ; VA=0066767A
c3_at 0x665f, 3, call dword [byte esi + 0x30] ; VA=0066767C
c3_at 0x6662, 5, mov ecx, strict dword 0x67a738 ; VA=0066767F
c3_at 0x6667, 5, mov edx, strict dword 0x66f9a4 ; VA=00667684
c3_at 0x666c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667689
c3_at 0x666e, 2, mov esi, dword [eax] ; VA=0066768B
c3_at 0x6670, 3, call dword [byte esi + 0x30] ; VA=0066768D
c3_at 0x6673, 5, mov ecx, strict dword 0x67a780 ; VA=00667690
c3_at 0x6678, 5, mov edx, strict dword 0x66fa10 ; VA=00667695
c3_at 0x667d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066769A
c3_at 0x667f, 2, mov esi, dword [eax] ; VA=0066769C
c3_at 0x6681, 3, call dword [byte esi + 0x30] ; VA=0066769E
c3_at 0x6684, 5, mov ecx, strict dword 0x67a7b8 ; VA=006676A1
c3_at 0x6689, 5, mov edx, strict dword 0x66fa64 ; VA=006676A6
c3_at 0x668e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006676AB
c3_at 0x6690, 2, mov esi, dword [eax] ; VA=006676AD
c3_at 0x6692, 3, call dword [byte esi + 0x30] ; VA=006676AF
c3_at 0x6695, 5, mov ecx, strict dword 0x67a7f0 ; VA=006676B2
c3_at 0x669a, 5, mov edx, strict dword 0x66faac ; VA=006676B7
c3_at 0x669f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006676BC
c3_at 0x66a1, 2, mov esi, dword [eax] ; VA=006676BE
c3_at 0x66a3, 3, call dword [byte esi + 0x30] ; VA=006676C0
c3_at 0x66a6, 5, mov ecx, strict dword 0x67a828 ; VA=006676C3
c3_at 0x66ab, 5, mov edx, strict dword 0x66fb0c ; VA=006676C8
c3_at 0x66b0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006676CD
c3_at 0x66b2, 2, mov esi, dword [eax] ; VA=006676CF
c3_at 0x66b4, 3, call dword [byte esi + 0x30] ; VA=006676D1
c3_at 0x66b7, 5, mov ecx, strict dword 0x67a884 ; VA=006676D4
c3_at 0x66bc, 5, mov edx, strict dword 0x66fb60 ; VA=006676D9
c3_at 0x66c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006676DE
c3_at 0x66c3, 2, mov esi, dword [eax] ; VA=006676E0
c3_at 0x66c5, 3, call dword [byte esi + 0x30] ; VA=006676E2
c3_at 0x66c8, 5, mov ecx, strict dword 0x67a8d8 ; VA=006676E5
c3_at 0x66cd, 5, mov edx, strict dword 0x66fb98 ; VA=006676EA
c3_at 0x66d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006676EF
c3_at 0x66d4, 2, mov esi, dword [eax] ; VA=006676F1
c3_at 0x66d6, 3, call dword [byte esi + 0x30] ; VA=006676F3
c3_at 0x66d9, 5, mov ecx, strict dword 0x67a930 ; VA=006676F6
c3_at 0x66de, 5, mov edx, strict dword 0x66fbe8 ; VA=006676FB
c3_at 0x66e3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667700
c3_at 0x66e5, 2, mov esi, dword [eax] ; VA=00667702
c3_at 0x66e7, 3, call dword [byte esi + 0x30] ; VA=00667704
c3_at 0x66ea, 5, mov ecx, strict dword 0x67a988 ; VA=00667707
c3_at 0x66ef, 5, mov edx, strict dword 0x66fc34 ; VA=0066770C
c3_at 0x66f4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667711
c3_at 0x66f6, 2, mov esi, dword [eax] ; VA=00667713
c3_at 0x66f8, 3, call dword [byte esi + 0x30] ; VA=00667715
c3_at 0x66fb, 5, mov ecx, strict dword 0x67a9e0 ; VA=00667718
c3_at 0x6700, 5, mov edx, strict dword 0x66fc80 ; VA=0066771D
c3_at 0x6705, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667722
c3_at 0x6707, 2, mov esi, dword [eax] ; VA=00667724
c3_at 0x6709, 3, call dword [byte esi + 0x30] ; VA=00667726
c3_at 0x670c, 5, mov ecx, strict dword 0x67aa38 ; VA=00667729
c3_at 0x6711, 5, mov edx, strict dword 0x66fccc ; VA=0066772E
c3_at 0x6716, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667733
c3_at 0x6718, 2, mov esi, dword [eax] ; VA=00667735
c3_at 0x671a, 3, call dword [byte esi + 0x30] ; VA=00667737
c3_at 0x671d, 5, mov ecx, strict dword 0x67aa90 ; VA=0066773A
c3_at 0x6722, 5, mov edx, strict dword 0x66fd20 ; VA=0066773F
c3_at 0x6727, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667744
c3_at 0x6729, 2, mov esi, dword [eax] ; VA=00667746
c3_at 0x672b, 3, call dword [byte esi + 0x30] ; VA=00667748
c3_at 0x672e, 5, mov ecx, strict dword 0x67aae8 ; VA=0066774B
c3_at 0x6733, 5, mov edx, strict dword 0x66fd74 ; VA=00667750
c3_at 0x6738, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667755
c3_at 0x673a, 2, mov esi, dword [eax] ; VA=00667757
c3_at 0x673c, 3, call dword [byte esi + 0x30] ; VA=00667759
c3_at 0x673f, 5, mov ecx, strict dword 0x67ab40 ; VA=0066775C
c3_at 0x6744, 5, mov edx, strict dword 0x66fdc0 ; VA=00667761
c3_at 0x6749, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667766
c3_at 0x674b, 2, mov esi, dword [eax] ; VA=00667768
c3_at 0x674d, 3, call dword [byte esi + 0x30] ; VA=0066776A
c3_at 0x6750, 5, mov ecx, strict dword 0x67ab98 ; VA=0066776D
c3_at 0x6755, 5, mov edx, strict dword 0x66fe0c ; VA=00667772
c3_at 0x675a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667777
c3_at 0x675c, 2, mov esi, dword [eax] ; VA=00667779
c3_at 0x675e, 3, call dword [byte esi + 0x30] ; VA=0066777B
c3_at 0x6761, 5, mov ecx, strict dword 0x67abf0 ; VA=0066777E
c3_at 0x6766, 5, mov edx, strict dword 0x66fe5c ; VA=00667783
c3_at 0x676b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667788
c3_at 0x676d, 2, mov esi, dword [eax] ; VA=0066778A
c3_at 0x676f, 3, call dword [byte esi + 0x30] ; VA=0066778C
c3_at 0x6772, 5, mov ecx, strict dword 0x67ac48 ; VA=0066778F
c3_at 0x6777, 5, mov edx, strict dword 0x66feac ; VA=00667794
c3_at 0x677c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667799
c3_at 0x677e, 2, mov esi, dword [eax] ; VA=0066779B
c3_at 0x6780, 3, call dword [byte esi + 0x30] ; VA=0066779D
c3_at 0x6783, 5, mov ecx, strict dword 0x67ac90 ; VA=006677A0
c3_at 0x6788, 5, mov edx, strict dword 0x66ff0c ; VA=006677A5
c3_at 0x678d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006677AA
c3_at 0x678f, 2, mov esi, dword [eax] ; VA=006677AC
c3_at 0x6791, 3, call dword [byte esi + 0x30] ; VA=006677AE
c3_at 0x6794, 5, mov ecx, strict dword 0x67acd8 ; VA=006677B1
c3_at 0x6799, 5, mov edx, strict dword 0x66ff68 ; VA=006677B6
c3_at 0x679e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006677BB
c3_at 0x67a0, 2, mov esi, dword [eax] ; VA=006677BD
c3_at 0x67a2, 3, call dword [byte esi + 0x30] ; VA=006677BF
c3_at 0x67a5, 5, mov ecx, strict dword 0x67ad1c ; VA=006677C2
c3_at 0x67aa, 5, mov edx, strict dword 0x66ffc0 ; VA=006677C7
c3_at 0x67af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006677CC
c3_at 0x67b1, 2, mov esi, dword [eax] ; VA=006677CE
c3_at 0x67b3, 3, call dword [byte esi + 0x30] ; VA=006677D0
c3_at 0x67b6, 5, mov ecx, strict dword 0x67ad60 ; VA=006677D3
c3_at 0x67bb, 5, mov edx, strict dword 0x670018 ; VA=006677D8
c3_at 0x67c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006677DD
c3_at 0x67c2, 2, mov esi, dword [eax] ; VA=006677DF
c3_at 0x67c4, 3, call dword [byte esi + 0x30] ; VA=006677E1
c3_at 0x67c7, 5, mov ecx, strict dword 0x67ad94 ; VA=006677E4
c3_at 0x67cc, 5, mov edx, strict dword 0x670058 ; VA=006677E9
c3_at 0x67d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006677EE
c3_at 0x67d3, 2, mov esi, dword [eax] ; VA=006677F0
c3_at 0x67d5, 3, call dword [byte esi + 0x30] ; VA=006677F2
c3_at 0x67d8, 5, mov ecx, strict dword 0x67add0 ; VA=006677F5
c3_at 0x67dd, 5, mov edx, strict dword 0x6700c4 ; VA=006677FA
c3_at 0x67e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006677FF
c3_at 0x67e4, 2, mov esi, dword [eax] ; VA=00667801
c3_at 0x67e6, 3, call dword [byte esi + 0x30] ; VA=00667803
c3_at 0x67e9, 5, mov ecx, strict dword 0x67ae10 ; VA=00667806
c3_at 0x67ee, 5, mov edx, strict dword 0x670128 ; VA=0066780B
c3_at 0x67f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667810
c3_at 0x67f5, 2, mov esi, dword [eax] ; VA=00667812
c3_at 0x67f7, 3, call dword [byte esi + 0x30] ; VA=00667814
c3_at 0x67fa, 5, mov ecx, strict dword 0x67ae48 ; VA=00667817
c3_at 0x67ff, 5, mov edx, strict dword 0x670188 ; VA=0066781C
c3_at 0x6804, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667821
c3_at 0x6806, 2, mov esi, dword [eax] ; VA=00667823
c3_at 0x6808, 3, call dword [byte esi + 0x30] ; VA=00667825
c3_at 0x680b, 5, mov ecx, strict dword 0x67ae80 ; VA=00667828
c3_at 0x6810, 5, mov edx, strict dword 0x6701d4 ; VA=0066782D
c3_at 0x6815, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667832
c3_at 0x6817, 2, mov esi, dword [eax] ; VA=00667834
c3_at 0x6819, 3, call dword [byte esi + 0x30] ; VA=00667836
c3_at 0x681c, 5, mov ecx, strict dword 0x67aeb4 ; VA=00667839
c3_at 0x6821, 5, mov edx, strict dword 0x670218 ; VA=0066783E
c3_at 0x6826, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667843
c3_at 0x6828, 2, mov esi, dword [eax] ; VA=00667845
c3_at 0x682a, 3, call dword [byte esi + 0x30] ; VA=00667847
c3_at 0x682d, 5, mov ecx, strict dword 0x67aef4 ; VA=0066784A
c3_at 0x6832, 5, mov edx, strict dword 0x670274 ; VA=0066784F
c3_at 0x6837, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667854
c3_at 0x6839, 2, mov esi, dword [eax] ; VA=00667856
c3_at 0x683b, 3, call dword [byte esi + 0x30] ; VA=00667858
c3_at 0x683e, 5, mov ecx, strict dword 0x67af34 ; VA=0066785B
c3_at 0x6843, 5, mov edx, strict dword 0x6702d0 ; VA=00667860
c3_at 0x6848, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667865
c3_at 0x684a, 2, mov esi, dword [eax] ; VA=00667867
c3_at 0x684c, 3, call dword [byte esi + 0x30] ; VA=00667869
c3_at 0x684f, 5, mov ecx, strict dword 0x67af74 ; VA=0066786C
c3_at 0x6854, 5, mov edx, strict dword 0x67032c ; VA=00667871
c3_at 0x6859, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667876
c3_at 0x685b, 2, mov esi, dword [eax] ; VA=00667878
c3_at 0x685d, 3, call dword [byte esi + 0x30] ; VA=0066787A
c3_at 0x6860, 5, mov ecx, strict dword 0x67afb4 ; VA=0066787D
c3_at 0x6865, 5, mov edx, strict dword 0x670388 ; VA=00667882
c3_at 0x686a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667887
c3_at 0x686c, 2, mov esi, dword [eax] ; VA=00667889
c3_at 0x686e, 3, call dword [byte esi + 0x30] ; VA=0066788B
c3_at 0x6871, 5, mov ecx, strict dword 0x67afcc ; VA=0066788E
c3_at 0x6876, 5, mov edx, strict dword 0x6703b0 ; VA=00667893
c3_at 0x687b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667898
c3_at 0x687d, 2, mov esi, dword [eax] ; VA=0066789A
c3_at 0x687f, 3, call dword [byte esi + 0x30] ; VA=0066789C
c3_at 0x6882, 5, mov ecx, strict dword 0x67b298 ; VA=0066789F
c3_at 0x6887, 5, mov edx, strict dword 0x6703e4 ; VA=006678A4
c3_at 0x688c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006678A9
c3_at 0x688e, 2, mov esi, dword [eax] ; VA=006678AB
c3_at 0x6890, 3, call dword [byte esi + 0x30] ; VA=006678AD
c3_at 0x6893, 5, mov ecx, strict dword 0x67b5a0 ; VA=006678B0
c3_at 0x6898, 5, mov edx, strict dword 0x670450 ; VA=006678B5
c3_at 0x689d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006678BA
c3_at 0x689f, 2, mov esi, dword [eax] ; VA=006678BC
c3_at 0x68a1, 3, call dword [byte esi + 0x30] ; VA=006678BE
c3_at 0x68a4, 5, mov ecx, strict dword 0x67b5b8 ; VA=006678C1
c3_at 0x68a9, 5, mov edx, strict dword 0x670488 ; VA=006678C6
c3_at 0x68ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006678CB
c3_at 0x68b0, 2, mov esi, dword [eax] ; VA=006678CD
c3_at 0x68b2, 3, call dword [byte esi + 0x30] ; VA=006678CF
c3_at 0x68b5, 5, mov ecx, strict dword 0x67b66c ; VA=006678D2
c3_at 0x68ba, 5, mov edx, strict dword 0x6704f0 ; VA=006678D7
c3_at 0x68bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006678DC
c3_at 0x68c1, 2, mov esi, dword [eax] ; VA=006678DE
c3_at 0x68c3, 3, call dword [byte esi + 0x30] ; VA=006678E0
c3_at 0x68c6, 5, mov ecx, strict dword 0x67b6f4 ; VA=006678E3
c3_at 0x68cb, 5, mov edx, strict dword 0x670554 ; VA=006678E8
c3_at 0x68d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006678ED
c3_at 0x68d2, 2, mov esi, dword [eax] ; VA=006678EF
c3_at 0x68d4, 3, call dword [byte esi + 0x30] ; VA=006678F1
c3_at 0x68d7, 5, mov ecx, strict dword 0x67b714 ; VA=006678F4
c3_at 0x68dc, 5, mov edx, strict dword 0x6705a4 ; VA=006678F9
c3_at 0x68e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006678FE
c3_at 0x68e3, 2, mov esi, dword [eax] ; VA=00667900
c3_at 0x68e5, 3, call dword [byte esi + 0x30] ; VA=00667902
c3_at 0x68e8, 5, mov ecx, strict dword 0x67b730 ; VA=00667905
c3_at 0x68ed, 5, mov edx, strict dword 0x6705e0 ; VA=0066790A
c3_at 0x68f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066790F
c3_at 0x68f4, 2, mov esi, dword [eax] ; VA=00667911
c3_at 0x68f6, 3, call dword [byte esi + 0x30] ; VA=00667913
c3_at 0x68f9, 5, mov ecx, strict dword 0x67b744 ; VA=00667916
c3_at 0x68fe, 5, mov edx, strict dword 0x670604 ; VA=0066791B
c3_at 0x6903, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667920
c3_at 0x6905, 2, mov esi, dword [eax] ; VA=00667922
c3_at 0x6907, 3, call dword [byte esi + 0x30] ; VA=00667924
c3_at 0x690a, 5, mov ecx, strict dword 0x67b768 ; VA=00667927
c3_at 0x690f, 5, mov edx, strict dword 0x670644 ; VA=0066792C
c3_at 0x6914, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667931
c3_at 0x6916, 2, mov esi, dword [eax] ; VA=00667933
c3_at 0x6918, 3, call dword [byte esi + 0x30] ; VA=00667935
c3_at 0x691b, 5, mov ecx, strict dword 0x67b78c ; VA=00667938
c3_at 0x6920, 5, mov edx, strict dword 0x670684 ; VA=0066793D
c3_at 0x6925, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667942
c3_at 0x6927, 2, mov esi, dword [eax] ; VA=00667944
c3_at 0x6929, 3, call dword [byte esi + 0x30] ; VA=00667946
c3_at 0x692c, 5, mov ecx, strict dword 0x67b7c8 ; VA=00667949
c3_at 0x6931, 5, mov edx, strict dword 0x6706c8 ; VA=0066794E
c3_at 0x6936, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667953
c3_at 0x6938, 2, mov esi, dword [eax] ; VA=00667955
c3_at 0x693a, 3, call dword [byte esi + 0x30] ; VA=00667957
c3_at 0x693d, 5, mov ecx, strict dword 0x67b84c ; VA=0066795A
c3_at 0x6942, 5, mov edx, strict dword 0x670750 ; VA=0066795F
c3_at 0x6947, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667964
c3_at 0x6949, 2, mov esi, dword [eax] ; VA=00667966
c3_at 0x694b, 3, call dword [byte esi + 0x30] ; VA=00667968
c3_at 0x694e, 5, mov ecx, strict dword 0x67b8b4 ; VA=0066796B
c3_at 0x6953, 5, mov edx, strict dword 0x670794 ; VA=00667970
c3_at 0x6958, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667975
c3_at 0x695a, 2, mov esi, dword [eax] ; VA=00667977
c3_at 0x695c, 3, call dword [byte esi + 0x30] ; VA=00667979
c3_at 0x695f, 5, mov ecx, strict dword 0x67b8fc ; VA=0066797C
c3_at 0x6964, 5, mov edx, strict dword 0x6707e4 ; VA=00667981
c3_at 0x6969, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667986
c3_at 0x696b, 2, mov esi, dword [eax] ; VA=00667988
c3_at 0x696d, 3, call dword [byte esi + 0x30] ; VA=0066798A
c3_at 0x6970, 5, mov ecx, strict dword 0x67b91c ; VA=0066798D
c3_at 0x6975, 5, mov edx, strict dword 0x670814 ; VA=00667992
c3_at 0x697a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667997
c3_at 0x697c, 2, mov esi, dword [eax] ; VA=00667999
c3_at 0x697e, 3, call dword [byte esi + 0x30] ; VA=0066799B
c3_at 0x6981, 5, mov ecx, strict dword 0x67b93c ; VA=0066799E
c3_at 0x6986, 5, mov edx, strict dword 0x67084c ; VA=006679A3
c3_at 0x698b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006679A8
c3_at 0x698d, 2, mov esi, dword [eax] ; VA=006679AA
c3_at 0x698f, 3, call dword [byte esi + 0x30] ; VA=006679AC
c3_at 0x6992, 5, mov ecx, strict dword 0x67b960 ; VA=006679AF
c3_at 0x6997, 5, mov edx, strict dword 0x67087c ; VA=006679B4
c3_at 0x699c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006679B9
c3_at 0x699e, 2, mov esi, dword [eax] ; VA=006679BB
c3_at 0x69a0, 3, call dword [byte esi + 0x30] ; VA=006679BD
c3_at 0x69a3, 5, mov ecx, strict dword 0x67b9d8 ; VA=006679C0
c3_at 0x69a8, 5, mov edx, strict dword 0x6708ec ; VA=006679C5
c3_at 0x69ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006679CA
c3_at 0x69af, 2, mov esi, dword [eax] ; VA=006679CC
c3_at 0x69b1, 3, call dword [byte esi + 0x30] ; VA=006679CE
c3_at 0x69b4, 5, mov ecx, strict dword 0x67ba50 ; VA=006679D1
c3_at 0x69b9, 5, mov edx, strict dword 0x670964 ; VA=006679D6
c3_at 0x69be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006679DB
c3_at 0x69c0, 2, mov esi, dword [eax] ; VA=006679DD
c3_at 0x69c2, 3, call dword [byte esi + 0x30] ; VA=006679DF
c3_at 0x69c5, 5, mov ecx, strict dword 0x67bacc ; VA=006679E2
c3_at 0x69ca, 5, mov edx, strict dword 0x6709e4 ; VA=006679E7
c3_at 0x69cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006679EC
c3_at 0x69d1, 2, mov esi, dword [eax] ; VA=006679EE
c3_at 0x69d3, 3, call dword [byte esi + 0x30] ; VA=006679F0
c3_at 0x69d6, 5, mov ecx, strict dword 0x67bb48 ; VA=006679F3
c3_at 0x69db, 5, mov edx, strict dword 0x670a6c ; VA=006679F8
c3_at 0x69e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006679FD
c3_at 0x69e2, 2, mov esi, dword [eax] ; VA=006679FF
c3_at 0x69e4, 3, call dword [byte esi + 0x30] ; VA=00667A01
c3_at 0x69e7, 5, mov ecx, strict dword 0x67bb7c ; VA=00667A04
c3_at 0x69ec, 5, mov edx, strict dword 0x670aa8 ; VA=00667A09
c3_at 0x69f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667A0E
c3_at 0x69f3, 2, mov esi, dword [eax] ; VA=00667A10
c3_at 0x69f5, 3, call dword [byte esi + 0x30] ; VA=00667A12
c3_at 0x69f8, 5, mov ecx, strict dword 0x67bb9c ; VA=00667A15
c3_at 0x69fd, 5, mov edx, strict dword 0x670ae0 ; VA=00667A1A
c3_at 0x6a02, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667A1F
c3_at 0x6a04, 2, mov esi, dword [eax] ; VA=00667A21
c3_at 0x6a06, 3, call dword [byte esi + 0x30] ; VA=00667A23
c3_at 0x6a09, 5, mov ecx, strict dword 0x67bbbc ; VA=00667A26
c3_at 0x6a0e, 5, mov edx, strict dword 0x670b0c ; VA=00667A2B
c3_at 0x6a13, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667A30
c3_at 0x6a15, 2, mov esi, dword [eax] ; VA=00667A32
c3_at 0x6a17, 3, call dword [byte esi + 0x30] ; VA=00667A34
c3_at 0x6a1a, 5, mov ecx, strict dword 0x67bbf0 ; VA=00667A37
c3_at 0x6a1f, 5, mov edx, strict dword 0x670b50 ; VA=00667A3C
c3_at 0x6a24, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667A41
c3_at 0x6a26, 2, mov esi, dword [eax] ; VA=00667A43
c3_at 0x6a28, 3, call dword [byte esi + 0x30] ; VA=00667A45
c3_at 0x6a2b, 5, mov ecx, strict dword 0x67bc30 ; VA=00667A48
c3_at 0x6a30, 5, mov edx, strict dword 0x670ba4 ; VA=00667A4D
c3_at 0x6a35, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667A52
c3_at 0x6a37, 2, mov esi, dword [eax] ; VA=00667A54
c3_at 0x6a39, 3, call dword [byte esi + 0x30] ; VA=00667A56
c3_at 0x6a3c, 5, mov ecx, strict dword 0x67bcb4 ; VA=00667A59
c3_at 0x6a41, 5, mov edx, strict dword 0x670c04 ; VA=00667A5E
c3_at 0x6a46, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667A63
c3_at 0x6a48, 2, mov esi, dword [eax] ; VA=00667A65
c3_at 0x6a4a, 3, call dword [byte esi + 0x30] ; VA=00667A67
c3_at 0x6a4d, 5, mov ecx, strict dword 0x67bcd8 ; VA=00667A6A
c3_at 0x6a52, 5, mov edx, strict dword 0x670c3c ; VA=00667A6F
c3_at 0x6a57, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667A74
c3_at 0x6a59, 2, mov esi, dword [eax] ; VA=00667A76
c3_at 0x6a5b, 3, call dword [byte esi + 0x30] ; VA=00667A78
c3_at 0x6a5e, 5, mov ecx, strict dword 0x67bcfc ; VA=00667A7B
c3_at 0x6a63, 5, mov edx, strict dword 0x670c74 ; VA=00667A80
c3_at 0x6a68, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667A85
c3_at 0x6a6a, 2, mov esi, dword [eax] ; VA=00667A87
c3_at 0x6a6c, 3, call dword [byte esi + 0x30] ; VA=00667A89
c3_at 0x6a6f, 5, mov ecx, strict dword 0x67bd20 ; VA=00667A8C
c3_at 0x6a74, 5, mov edx, strict dword 0x670cac ; VA=00667A91
c3_at 0x6a79, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667A96
c3_at 0x6a7b, 2, mov esi, dword [eax] ; VA=00667A98
c3_at 0x6a7d, 3, call dword [byte esi + 0x30] ; VA=00667A9A
c3_at 0x6a80, 5, mov ecx, strict dword 0x67bd44 ; VA=00667A9D
c3_at 0x6a85, 5, mov edx, strict dword 0x670ce4 ; VA=00667AA2
c3_at 0x6a8a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667AA7
c3_at 0x6a8c, 2, mov esi, dword [eax] ; VA=00667AA9
c3_at 0x6a8e, 3, call dword [byte esi + 0x30] ; VA=00667AAB
c3_at 0x6a91, 5, mov ecx, strict dword 0x67bd68 ; VA=00667AAE
c3_at 0x6a96, 5, mov edx, strict dword 0x670d1c ; VA=00667AB3
c3_at 0x6a9b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667AB8
c3_at 0x6a9d, 2, mov esi, dword [eax] ; VA=00667ABA
c3_at 0x6a9f, 3, call dword [byte esi + 0x30] ; VA=00667ABC
c3_at 0x6aa2, 5, mov ecx, strict dword 0x67bd8c ; VA=00667ABF
c3_at 0x6aa7, 5, mov edx, strict dword 0x670d54 ; VA=00667AC4
c3_at 0x6aac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667AC9
c3_at 0x6aae, 2, mov esi, dword [eax] ; VA=00667ACB
c3_at 0x6ab0, 3, call dword [byte esi + 0x30] ; VA=00667ACD
c3_at 0x6ab3, 5, mov ecx, strict dword 0x67bdb0 ; VA=00667AD0
c3_at 0x6ab8, 5, mov edx, strict dword 0x670d90 ; VA=00667AD5
c3_at 0x6abd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667ADA
c3_at 0x6abf, 2, mov esi, dword [eax] ; VA=00667ADC
c3_at 0x6ac1, 3, call dword [byte esi + 0x30] ; VA=00667ADE
c3_at 0x6ac4, 5, mov ecx, strict dword 0x67bdd4 ; VA=00667AE1
c3_at 0x6ac9, 5, mov edx, strict dword 0x670dcc ; VA=00667AE6
c3_at 0x6ace, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667AEB
c3_at 0x6ad0, 2, mov esi, dword [eax] ; VA=00667AED
c3_at 0x6ad2, 3, call dword [byte esi + 0x30] ; VA=00667AEF
c3_at 0x6ad5, 5, mov ecx, strict dword 0x67bdf8 ; VA=00667AF2
c3_at 0x6ada, 5, mov edx, strict dword 0x670e04 ; VA=00667AF7
c3_at 0x6adf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667AFC
c3_at 0x6ae1, 2, mov esi, dword [eax] ; VA=00667AFE
c3_at 0x6ae3, 3, call dword [byte esi + 0x30] ; VA=00667B00
c3_at 0x6ae6, 5, mov ecx, strict dword 0x67be1c ; VA=00667B03
c3_at 0x6aeb, 5, mov edx, strict dword 0x670e3c ; VA=00667B08
c3_at 0x6af0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667B0D
c3_at 0x6af2, 2, mov esi, dword [eax] ; VA=00667B0F
c3_at 0x6af4, 3, call dword [byte esi + 0x30] ; VA=00667B11
c3_at 0x6af7, 5, mov ecx, strict dword 0x67be40 ; VA=00667B14
c3_at 0x6afc, 5, mov edx, strict dword 0x670e70 ; VA=00667B19
c3_at 0x6b01, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667B1E
c3_at 0x6b03, 2, mov esi, dword [eax] ; VA=00667B20
c3_at 0x6b05, 3, call dword [byte esi + 0x30] ; VA=00667B22
c3_at 0x6b08, 5, mov ecx, strict dword 0x67be64 ; VA=00667B25
c3_at 0x6b0d, 5, mov edx, strict dword 0x670ea4 ; VA=00667B2A
c3_at 0x6b12, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667B2F
c3_at 0x6b14, 2, mov esi, dword [eax] ; VA=00667B31
c3_at 0x6b16, 3, call dword [byte esi + 0x30] ; VA=00667B33
c3_at 0x6b19, 5, mov ecx, strict dword 0x67be88 ; VA=00667B36
c3_at 0x6b1e, 5, mov edx, strict dword 0x670ee4 ; VA=00667B3B
c3_at 0x6b23, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667B40
c3_at 0x6b25, 2, mov esi, dword [eax] ; VA=00667B42
c3_at 0x6b27, 3, call dword [byte esi + 0x30] ; VA=00667B44
c3_at 0x6b2a, 5, mov ecx, strict dword 0x67beac ; VA=00667B47
c3_at 0x6b2f, 5, mov edx, strict dword 0x670f20 ; VA=00667B4C
c3_at 0x6b34, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667B51
c3_at 0x6b36, 2, mov esi, dword [eax] ; VA=00667B53
c3_at 0x6b38, 3, call dword [byte esi + 0x30] ; VA=00667B55
c3_at 0x6b3b, 5, mov ecx, strict dword 0x67bed0 ; VA=00667B58
c3_at 0x6b40, 5, mov edx, strict dword 0x670f5c ; VA=00667B5D
c3_at 0x6b45, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667B62
c3_at 0x6b47, 2, mov esi, dword [eax] ; VA=00667B64
c3_at 0x6b49, 3, call dword [byte esi + 0x30] ; VA=00667B66
c3_at 0x6b4c, 5, mov ecx, strict dword 0x67bef4 ; VA=00667B69
c3_at 0x6b51, 5, mov edx, strict dword 0x670f98 ; VA=00667B6E
c3_at 0x6b56, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667B73
c3_at 0x6b58, 2, mov esi, dword [eax] ; VA=00667B75
c3_at 0x6b5a, 3, call dword [byte esi + 0x30] ; VA=00667B77
c3_at 0x6b5d, 5, mov ecx, strict dword 0x67bf18 ; VA=00667B7A
c3_at 0x6b62, 5, mov edx, strict dword 0x670fd4 ; VA=00667B7F
c3_at 0x6b67, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667B84
c3_at 0x6b69, 2, mov esi, dword [eax] ; VA=00667B86
c3_at 0x6b6b, 3, call dword [byte esi + 0x30] ; VA=00667B88
c3_at 0x6b6e, 5, mov ecx, strict dword 0x67bf3c ; VA=00667B8B
c3_at 0x6b73, 5, mov edx, strict dword 0x67100c ; VA=00667B90
c3_at 0x6b78, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667B95
c3_at 0x6b7a, 2, mov esi, dword [eax] ; VA=00667B97
c3_at 0x6b7c, 3, call dword [byte esi + 0x30] ; VA=00667B99
c3_at 0x6b7f, 5, mov ecx, strict dword 0x67bf60 ; VA=00667B9C
c3_at 0x6b84, 5, mov edx, strict dword 0x67104c ; VA=00667BA1
c3_at 0x6b89, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667BA6
c3_at 0x6b8b, 2, mov esi, dword [eax] ; VA=00667BA8
c3_at 0x6b8d, 3, call dword [byte esi + 0x30] ; VA=00667BAA
c3_at 0x6b90, 5, mov ecx, strict dword 0x67bf84 ; VA=00667BAD
c3_at 0x6b95, 5, mov edx, strict dword 0x671084 ; VA=00667BB2
c3_at 0x6b9a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667BB7
c3_at 0x6b9c, 2, mov esi, dword [eax] ; VA=00667BB9
c3_at 0x6b9e, 3, call dword [byte esi + 0x30] ; VA=00667BBB
c3_at 0x6ba1, 5, mov ecx, strict dword 0x67bfa8 ; VA=00667BBE
c3_at 0x6ba6, 5, mov edx, strict dword 0x6710c0 ; VA=00667BC3
c3_at 0x6bab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667BC8
c3_at 0x6bad, 2, mov esi, dword [eax] ; VA=00667BCA
c3_at 0x6baf, 3, call dword [byte esi + 0x30] ; VA=00667BCC
c3_at 0x6bb2, 5, mov ecx, strict dword 0x67bfcc ; VA=00667BCF
c3_at 0x6bb7, 5, mov edx, strict dword 0x6710f8 ; VA=00667BD4
c3_at 0x6bbc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667BD9
c3_at 0x6bbe, 2, mov esi, dword [eax] ; VA=00667BDB
c3_at 0x6bc0, 3, call dword [byte esi + 0x30] ; VA=00667BDD
c3_at 0x6bc3, 5, mov ecx, strict dword 0x67bff0 ; VA=00667BE0
c3_at 0x6bc8, 5, mov edx, strict dword 0x67112c ; VA=00667BE5
c3_at 0x6bcd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667BEA
c3_at 0x6bcf, 2, mov esi, dword [eax] ; VA=00667BEC
c3_at 0x6bd1, 3, call dword [byte esi + 0x30] ; VA=00667BEE
c3_at 0x6bd4, 5, mov ecx, strict dword 0x67c014 ; VA=00667BF1
c3_at 0x6bd9, 5, mov edx, strict dword 0x671160 ; VA=00667BF6
c3_at 0x6bde, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667BFB
c3_at 0x6be0, 2, mov esi, dword [eax] ; VA=00667BFD
c3_at 0x6be2, 3, call dword [byte esi + 0x30] ; VA=00667BFF
c3_at 0x6be5, 5, mov ecx, strict dword 0x67c038 ; VA=00667C02
c3_at 0x6bea, 5, mov edx, strict dword 0x671198 ; VA=00667C07
c3_at 0x6bef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667C0C
c3_at 0x6bf1, 2, mov esi, dword [eax] ; VA=00667C0E
c3_at 0x6bf3, 3, call dword [byte esi + 0x30] ; VA=00667C10
c3_at 0x6bf6, 5, mov ecx, strict dword 0x67c05c ; VA=00667C13
c3_at 0x6bfb, 5, mov edx, strict dword 0x6711d4 ; VA=00667C18
c3_at 0x6c00, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667C1D
c3_at 0x6c02, 2, mov esi, dword [eax] ; VA=00667C1F
c3_at 0x6c04, 3, call dword [byte esi + 0x30] ; VA=00667C21
c3_at 0x6c07, 5, mov ecx, strict dword 0x67c080 ; VA=00667C24
c3_at 0x6c0c, 5, mov edx, strict dword 0x671210 ; VA=00667C29
c3_at 0x6c11, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667C2E
c3_at 0x6c13, 2, mov esi, dword [eax] ; VA=00667C30
c3_at 0x6c15, 3, call dword [byte esi + 0x30] ; VA=00667C32
c3_at 0x6c18, 5, mov ecx, strict dword 0x67c0a4 ; VA=00667C35
c3_at 0x6c1d, 5, mov edx, strict dword 0x67124c ; VA=00667C3A
c3_at 0x6c22, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667C3F
c3_at 0x6c24, 2, mov esi, dword [eax] ; VA=00667C41
c3_at 0x6c26, 3, call dword [byte esi + 0x30] ; VA=00667C43
c3_at 0x6c29, 5, mov ecx, strict dword 0x67c0c8 ; VA=00667C46
c3_at 0x6c2e, 5, mov edx, strict dword 0x67128c ; VA=00667C4B
c3_at 0x6c33, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667C50
c3_at 0x6c35, 2, mov esi, dword [eax] ; VA=00667C52
c3_at 0x6c37, 3, call dword [byte esi + 0x30] ; VA=00667C54
c3_at 0x6c3a, 5, mov ecx, strict dword 0x67c0ec ; VA=00667C57
c3_at 0x6c3f, 5, mov edx, strict dword 0x6712c8 ; VA=00667C5C
c3_at 0x6c44, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667C61
c3_at 0x6c46, 2, mov esi, dword [eax] ; VA=00667C63
c3_at 0x6c48, 3, call dword [byte esi + 0x30] ; VA=00667C65
c3_at 0x6c4b, 5, mov ecx, strict dword 0x67c110 ; VA=00667C68
c3_at 0x6c50, 5, mov edx, strict dword 0x671304 ; VA=00667C6D
c3_at 0x6c55, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667C72
c3_at 0x6c57, 2, mov esi, dword [eax] ; VA=00667C74
c3_at 0x6c59, 3, call dword [byte esi + 0x30] ; VA=00667C76
c3_at 0x6c5c, 5, mov ecx, strict dword 0x67c134 ; VA=00667C79
c3_at 0x6c61, 5, mov edx, strict dword 0x671348 ; VA=00667C7E
c3_at 0x6c66, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667C83
c3_at 0x6c68, 2, mov esi, dword [eax] ; VA=00667C85
c3_at 0x6c6a, 3, call dword [byte esi + 0x30] ; VA=00667C87
c3_at 0x6c6d, 5, mov ecx, strict dword 0x67c158 ; VA=00667C8A
c3_at 0x6c72, 5, mov edx, strict dword 0x67138c ; VA=00667C8F
c3_at 0x6c77, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667C94
c3_at 0x6c79, 2, mov esi, dword [eax] ; VA=00667C96
c3_at 0x6c7b, 3, call dword [byte esi + 0x30] ; VA=00667C98
c3_at 0x6c7e, 5, mov ecx, strict dword 0x67c17c ; VA=00667C9B
c3_at 0x6c83, 5, mov edx, strict dword 0x6713d0 ; VA=00667CA0
c3_at 0x6c88, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667CA5
c3_at 0x6c8a, 2, mov esi, dword [eax] ; VA=00667CA7
c3_at 0x6c8c, 3, call dword [byte esi + 0x30] ; VA=00667CA9
c3_at 0x6c8f, 5, mov ecx, strict dword 0x67c1a0 ; VA=00667CAC
c3_at 0x6c94, 5, mov edx, strict dword 0x671414 ; VA=00667CB1
c3_at 0x6c99, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667CB6
c3_at 0x6c9b, 2, mov esi, dword [eax] ; VA=00667CB8
c3_at 0x6c9d, 3, call dword [byte esi + 0x30] ; VA=00667CBA
c3_at 0x6ca0, 5, mov ecx, strict dword 0x67c1c4 ; VA=00667CBD
c3_at 0x6ca5, 5, mov edx, strict dword 0x671458 ; VA=00667CC2
c3_at 0x6caa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667CC7
c3_at 0x6cac, 2, mov esi, dword [eax] ; VA=00667CC9
c3_at 0x6cae, 3, call dword [byte esi + 0x30] ; VA=00667CCB
c3_at 0x6cb1, 5, mov ecx, strict dword 0x67c1e8 ; VA=00667CCE
c3_at 0x6cb6, 5, mov edx, strict dword 0x67149c ; VA=00667CD3
c3_at 0x6cbb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667CD8
c3_at 0x6cbd, 2, mov esi, dword [eax] ; VA=00667CDA
c3_at 0x6cbf, 3, call dword [byte esi + 0x30] ; VA=00667CDC
c3_at 0x6cc2, 5, mov ecx, strict dword 0x67c20c ; VA=00667CDF
c3_at 0x6cc7, 5, mov edx, strict dword 0x6714e4 ; VA=00667CE4
c3_at 0x6ccc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667CE9
c3_at 0x6cce, 2, mov esi, dword [eax] ; VA=00667CEB
c3_at 0x6cd0, 3, call dword [byte esi + 0x30] ; VA=00667CED
c3_at 0x6cd3, 5, mov ecx, strict dword 0x67c230 ; VA=00667CF0
c3_at 0x6cd8, 5, mov edx, strict dword 0x67152c ; VA=00667CF5
c3_at 0x6cdd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667CFA
c3_at 0x6cdf, 2, mov esi, dword [eax] ; VA=00667CFC
c3_at 0x6ce1, 3, call dword [byte esi + 0x30] ; VA=00667CFE
c3_at 0x6ce4, 5, mov ecx, strict dword 0x67c254 ; VA=00667D01
c3_at 0x6ce9, 5, mov edx, strict dword 0x671570 ; VA=00667D06
c3_at 0x6cee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667D0B
c3_at 0x6cf0, 2, mov esi, dword [eax] ; VA=00667D0D
c3_at 0x6cf2, 3, call dword [byte esi + 0x30] ; VA=00667D0F
c3_at 0x6cf5, 5, mov ecx, strict dword 0x67c278 ; VA=00667D12
c3_at 0x6cfa, 5, mov edx, strict dword 0x6715b4 ; VA=00667D17
c3_at 0x6cff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667D1C
c3_at 0x6d01, 2, mov esi, dword [eax] ; VA=00667D1E
c3_at 0x6d03, 3, call dword [byte esi + 0x30] ; VA=00667D20
c3_at 0x6d06, 5, mov ecx, strict dword 0x67c29c ; VA=00667D23
c3_at 0x6d0b, 5, mov edx, strict dword 0x6715f8 ; VA=00667D28
c3_at 0x6d10, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667D2D
c3_at 0x6d12, 2, mov esi, dword [eax] ; VA=00667D2F
c3_at 0x6d14, 3, call dword [byte esi + 0x30] ; VA=00667D31
c3_at 0x6d17, 5, mov ecx, strict dword 0x67c2c0 ; VA=00667D34
c3_at 0x6d1c, 5, mov edx, strict dword 0x67163c ; VA=00667D39
c3_at 0x6d21, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667D3E
c3_at 0x6d23, 2, mov esi, dword [eax] ; VA=00667D40
c3_at 0x6d25, 3, call dword [byte esi + 0x30] ; VA=00667D42
c3_at 0x6d28, 5, mov ecx, strict dword 0x67c2e4 ; VA=00667D45
c3_at 0x6d2d, 5, mov edx, strict dword 0x671688 ; VA=00667D4A
c3_at 0x6d32, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667D4F
c3_at 0x6d34, 2, mov esi, dword [eax] ; VA=00667D51
c3_at 0x6d36, 3, call dword [byte esi + 0x30] ; VA=00667D53
c3_at 0x6d39, 5, mov ecx, strict dword 0x67c308 ; VA=00667D56
c3_at 0x6d3e, 5, mov edx, strict dword 0x6716d0 ; VA=00667D5B
c3_at 0x6d43, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667D60
c3_at 0x6d45, 2, mov esi, dword [eax] ; VA=00667D62
c3_at 0x6d47, 3, call dword [byte esi + 0x30] ; VA=00667D64
c3_at 0x6d4a, 5, mov ecx, strict dword 0x67c32c ; VA=00667D67
c3_at 0x6d4f, 5, mov edx, strict dword 0x671718 ; VA=00667D6C
c3_at 0x6d54, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667D71
c3_at 0x6d56, 2, mov esi, dword [eax] ; VA=00667D73
c3_at 0x6d58, 3, call dword [byte esi + 0x30] ; VA=00667D75
c3_at 0x6d5b, 5, mov ecx, strict dword 0x67c350 ; VA=00667D78
c3_at 0x6d60, 5, mov edx, strict dword 0x671760 ; VA=00667D7D
c3_at 0x6d65, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667D82
c3_at 0x6d67, 2, mov esi, dword [eax] ; VA=00667D84
c3_at 0x6d69, 3, call dword [byte esi + 0x30] ; VA=00667D86
c3_at 0x6d6c, 5, mov ecx, strict dword 0x67c374 ; VA=00667D89
c3_at 0x6d71, 5, mov edx, strict dword 0x6717a8 ; VA=00667D8E
c3_at 0x6d76, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667D93
c3_at 0x6d78, 2, mov esi, dword [eax] ; VA=00667D95
c3_at 0x6d7a, 3, call dword [byte esi + 0x30] ; VA=00667D97
c3_at 0x6d7d, 5, mov ecx, strict dword 0x67c398 ; VA=00667D9A
c3_at 0x6d82, 5, mov edx, strict dword 0x6717ec ; VA=00667D9F
c3_at 0x6d87, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667DA4
c3_at 0x6d89, 2, mov esi, dword [eax] ; VA=00667DA6
c3_at 0x6d8b, 3, call dword [byte esi + 0x30] ; VA=00667DA8
c3_at 0x6d8e, 5, mov ecx, strict dword 0x67c3bc ; VA=00667DAB
c3_at 0x6d93, 5, mov edx, strict dword 0x671838 ; VA=00667DB0
c3_at 0x6d98, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667DB5
c3_at 0x6d9a, 2, mov esi, dword [eax] ; VA=00667DB7
c3_at 0x6d9c, 3, call dword [byte esi + 0x30] ; VA=00667DB9
c3_at 0x6d9f, 5, mov ecx, strict dword 0x67c3e0 ; VA=00667DBC
c3_at 0x6da4, 5, mov edx, strict dword 0x671880 ; VA=00667DC1
c3_at 0x6da9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667DC6
c3_at 0x6dab, 2, mov esi, dword [eax] ; VA=00667DC8
c3_at 0x6dad, 3, call dword [byte esi + 0x30] ; VA=00667DCA
c3_at 0x6db0, 5, mov ecx, strict dword 0x67c404 ; VA=00667DCD
c3_at 0x6db5, 5, mov edx, strict dword 0x6718c8 ; VA=00667DD2
c3_at 0x6dba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667DD7
c3_at 0x6dbc, 2, mov esi, dword [eax] ; VA=00667DD9
c3_at 0x6dbe, 3, call dword [byte esi + 0x30] ; VA=00667DDB
c3_at 0x6dc1, 5, mov ecx, strict dword 0x67c428 ; VA=00667DDE
c3_at 0x6dc6, 5, mov edx, strict dword 0x67190c ; VA=00667DE3
c3_at 0x6dcb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667DE8
c3_at 0x6dcd, 2, mov esi, dword [eax] ; VA=00667DEA
c3_at 0x6dcf, 3, call dword [byte esi + 0x30] ; VA=00667DEC
c3_at 0x6dd2, 5, mov ecx, strict dword 0x67c44c ; VA=00667DEF
c3_at 0x6dd7, 5, mov edx, strict dword 0x671950 ; VA=00667DF4
c3_at 0x6ddc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667DF9
c3_at 0x6dde, 2, mov esi, dword [eax] ; VA=00667DFB
c3_at 0x6de0, 3, call dword [byte esi + 0x30] ; VA=00667DFD
c3_at 0x6de3, 5, mov ecx, strict dword 0x67c470 ; VA=00667E00
c3_at 0x6de8, 5, mov edx, strict dword 0x671990 ; VA=00667E05
c3_at 0x6ded, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667E0A
c3_at 0x6def, 2, mov esi, dword [eax] ; VA=00667E0C
c3_at 0x6df1, 3, call dword [byte esi + 0x30] ; VA=00667E0E
c3_at 0x6df4, 5, mov ecx, strict dword 0x67c494 ; VA=00667E11
c3_at 0x6df9, 5, mov edx, strict dword 0x6719d4 ; VA=00667E16
c3_at 0x6dfe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667E1B
c3_at 0x6e00, 2, mov esi, dword [eax] ; VA=00667E1D
c3_at 0x6e02, 3, call dword [byte esi + 0x30] ; VA=00667E1F
c3_at 0x6e05, 5, mov ecx, strict dword 0x67c4b8 ; VA=00667E22
c3_at 0x6e0a, 5, mov edx, strict dword 0x671a1c ; VA=00667E27
c3_at 0x6e0f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667E2C
c3_at 0x6e11, 2, mov esi, dword [eax] ; VA=00667E2E
c3_at 0x6e13, 3, call dword [byte esi + 0x30] ; VA=00667E30
c3_at 0x6e16, 5, mov ecx, strict dword 0x67c4dc ; VA=00667E33
c3_at 0x6e1b, 5, mov edx, strict dword 0x671a64 ; VA=00667E38
c3_at 0x6e20, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667E3D
c3_at 0x6e22, 2, mov esi, dword [eax] ; VA=00667E3F
c3_at 0x6e24, 3, call dword [byte esi + 0x30] ; VA=00667E41
c3_at 0x6e27, 5, mov ecx, strict dword 0x67c500 ; VA=00667E44
c3_at 0x6e2c, 5, mov edx, strict dword 0x671aac ; VA=00667E49
c3_at 0x6e31, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667E4E
c3_at 0x6e33, 2, mov esi, dword [eax] ; VA=00667E50
c3_at 0x6e35, 3, call dword [byte esi + 0x30] ; VA=00667E52
c3_at 0x6e38, 5, mov ecx, strict dword 0x67c524 ; VA=00667E55
c3_at 0x6e3d, 5, mov edx, strict dword 0x671af8 ; VA=00667E5A
c3_at 0x6e42, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667E5F
c3_at 0x6e44, 2, mov esi, dword [eax] ; VA=00667E61
c3_at 0x6e46, 3, call dword [byte esi + 0x30] ; VA=00667E63
c3_at 0x6e49, 5, mov ecx, strict dword 0x67c548 ; VA=00667E66
c3_at 0x6e4e, 5, mov edx, strict dword 0x671b40 ; VA=00667E6B
c3_at 0x6e53, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667E70
c3_at 0x6e55, 2, mov esi, dword [eax] ; VA=00667E72
c3_at 0x6e57, 3, call dword [byte esi + 0x30] ; VA=00667E74
c3_at 0x6e5a, 5, mov ecx, strict dword 0x67c56c ; VA=00667E77
c3_at 0x6e5f, 5, mov edx, strict dword 0x671b88 ; VA=00667E7C
c3_at 0x6e64, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667E81
c3_at 0x6e66, 2, mov esi, dword [eax] ; VA=00667E83
c3_at 0x6e68, 3, call dword [byte esi + 0x30] ; VA=00667E85
c3_at 0x6e6b, 5, mov ecx, strict dword 0x67c58c ; VA=00667E88
c3_at 0x6e70, 5, mov edx, strict dword 0x671bac ; VA=00667E8D
c3_at 0x6e75, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667E92
c3_at 0x6e77, 2, mov esi, dword [eax] ; VA=00667E94
c3_at 0x6e79, 3, call dword [byte esi + 0x30] ; VA=00667E96
c3_at 0x6e7c, 5, mov ecx, strict dword 0x67c5b8 ; VA=00667E99
c3_at 0x6e81, 5, mov edx, strict dword 0x671bf8 ; VA=00667E9E
c3_at 0x6e86, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667EA3
c3_at 0x6e88, 2, mov esi, dword [eax] ; VA=00667EA5
c3_at 0x6e8a, 3, call dword [byte esi + 0x30] ; VA=00667EA7
c3_at 0x6e8d, 5, mov ecx, strict dword 0x67c5d8 ; VA=00667EAA
c3_at 0x6e92, 5, mov edx, strict dword 0x671c34 ; VA=00667EAF
c3_at 0x6e97, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667EB4
c3_at 0x6e99, 2, mov esi, dword [eax] ; VA=00667EB6
c3_at 0x6e9b, 3, call dword [byte esi + 0x30] ; VA=00667EB8
c3_at 0x6e9e, 5, mov ecx, strict dword 0x67c5f4 ; VA=00667EBB
c3_at 0x6ea3, 5, mov edx, strict dword 0x671c64 ; VA=00667EC0
c3_at 0x6ea8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667EC5
c3_at 0x6eaa, 2, mov esi, dword [eax] ; VA=00667EC7
c3_at 0x6eac, 3, call dword [byte esi + 0x30] ; VA=00667EC9
c3_at 0x6eaf, 5, mov ecx, strict dword 0x67c614 ; VA=00667ECC
c3_at 0x6eb4, 5, mov edx, strict dword 0x671ca0 ; VA=00667ED1
c3_at 0x6eb9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667ED6
c3_at 0x6ebb, 2, mov esi, dword [eax] ; VA=00667ED8
c3_at 0x6ebd, 3, call dword [byte esi + 0x30] ; VA=00667EDA
c3_at 0x6ec0, 5, mov ecx, strict dword 0x67c630 ; VA=00667EDD
c3_at 0x6ec5, 5, mov edx, strict dword 0x671cd0 ; VA=00667EE2
c3_at 0x6eca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667EE7
c3_at 0x6ecc, 2, mov esi, dword [eax] ; VA=00667EE9
c3_at 0x6ece, 3, call dword [byte esi + 0x30] ; VA=00667EEB
c3_at 0x6ed1, 5, mov ecx, strict dword 0x67c650 ; VA=00667EEE
c3_at 0x6ed6, 5, mov edx, strict dword 0x671d08 ; VA=00667EF3
c3_at 0x6edb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667EF8
c3_at 0x6edd, 2, mov esi, dword [eax] ; VA=00667EFA
c3_at 0x6edf, 3, call dword [byte esi + 0x30] ; VA=00667EFC
c3_at 0x6ee2, 5, mov ecx, strict dword 0x67c66c ; VA=00667EFF
c3_at 0x6ee7, 5, mov edx, strict dword 0x671d38 ; VA=00667F04
c3_at 0x6eec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667F09
c3_at 0x6eee, 2, mov esi, dword [eax] ; VA=00667F0B
c3_at 0x6ef0, 3, call dword [byte esi + 0x30] ; VA=00667F0D
c3_at 0x6ef3, 5, mov ecx, strict dword 0x67c680 ; VA=00667F10
c3_at 0x6ef8, 5, mov edx, strict dword 0x671d6c ; VA=00667F15
c3_at 0x6efd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667F1A
c3_at 0x6eff, 2, mov esi, dword [eax] ; VA=00667F1C
c3_at 0x6f01, 3, call dword [byte esi + 0x30] ; VA=00667F1E
c3_at 0x6f04, 5, mov ecx, strict dword 0x67c6a0 ; VA=00667F21
c3_at 0x6f09, 5, mov edx, strict dword 0x671dac ; VA=00667F26
c3_at 0x6f0e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667F2B
c3_at 0x6f10, 2, mov esi, dword [eax] ; VA=00667F2D
c3_at 0x6f12, 3, call dword [byte esi + 0x30] ; VA=00667F2F
c3_at 0x6f15, 5, mov ecx, strict dword 0x67c6b8 ; VA=00667F32
c3_at 0x6f1a, 5, mov edx, strict dword 0x671dd0 ; VA=00667F37
c3_at 0x6f1f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667F3C
c3_at 0x6f21, 2, mov esi, dword [eax] ; VA=00667F3E
c3_at 0x6f23, 3, call dword [byte esi + 0x30] ; VA=00667F40
c3_at 0x6f26, 5, mov ecx, strict dword 0x67c6d0 ; VA=00667F43
c3_at 0x6f2b, 5, mov edx, strict dword 0x671df4 ; VA=00667F48
c3_at 0x6f30, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667F4D
c3_at 0x6f32, 2, mov esi, dword [eax] ; VA=00667F4F
c3_at 0x6f34, 3, call dword [byte esi + 0x30] ; VA=00667F51
c3_at 0x6f37, 5, mov ecx, strict dword 0x67c6ec ; VA=00667F54
c3_at 0x6f3c, 5, mov edx, strict dword 0x671e18 ; VA=00667F59
c3_at 0x6f41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667F5E
c3_at 0x6f43, 2, mov esi, dword [eax] ; VA=00667F60
c3_at 0x6f45, 3, call dword [byte esi + 0x30] ; VA=00667F62
c3_at 0x6f48, 5, mov ecx, strict dword 0x67c6fc ; VA=00667F65
c3_at 0x6f4d, 5, mov edx, strict dword 0x671e40 ; VA=00667F6A
c3_at 0x6f52, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667F6F
c3_at 0x6f54, 2, mov esi, dword [eax] ; VA=00667F71
c3_at 0x6f56, 3, call dword [byte esi + 0x30] ; VA=00667F73
c3_at 0x6f59, 5, mov ecx, strict dword 0x67c7d8 ; VA=00667F76
c3_at 0x6f5e, 5, mov edx, strict dword 0x671e70 ; VA=00667F7B
c3_at 0x6f63, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667F80
c3_at 0x6f65, 2, mov esi, dword [eax] ; VA=00667F82
c3_at 0x6f67, 3, call dword [byte esi + 0x30] ; VA=00667F84
c3_at 0x6f6a, 5, mov ecx, strict dword 0x67c894 ; VA=00667F87
c3_at 0x6f6f, 5, mov edx, strict dword 0x671ec0 ; VA=00667F8C
c3_at 0x6f74, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667F91
c3_at 0x6f76, 2, mov esi, dword [eax] ; VA=00667F93
c3_at 0x6f78, 3, call dword [byte esi + 0x30] ; VA=00667F95
c3_at 0x6f7b, 5, mov ecx, strict dword 0x67c950 ; VA=00667F98
c3_at 0x6f80, 5, mov edx, strict dword 0x671f10 ; VA=00667F9D
c3_at 0x6f85, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667FA2
c3_at 0x6f87, 2, mov esi, dword [eax] ; VA=00667FA4
c3_at 0x6f89, 3, call dword [byte esi + 0x30] ; VA=00667FA6
c3_at 0x6f8c, 5, mov ecx, strict dword 0x67c974 ; VA=00667FA9
c3_at 0x6f91, 5, mov edx, strict dword 0x671f60 ; VA=00667FAE
c3_at 0x6f96, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667FB3
c3_at 0x6f98, 2, mov esi, dword [eax] ; VA=00667FB5
c3_at 0x6f9a, 3, call dword [byte esi + 0x30] ; VA=00667FB7
c3_at 0x6f9d, 5, mov ecx, strict dword 0x67c990 ; VA=00667FBA
c3_at 0x6fa2, 5, mov edx, strict dword 0x671f94 ; VA=00667FBF
c3_at 0x6fa7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667FC4
c3_at 0x6fa9, 2, mov esi, dword [eax] ; VA=00667FC6
c3_at 0x6fab, 3, call dword [byte esi + 0x30] ; VA=00667FC8
c3_at 0x6fae, 5, mov ecx, strict dword 0x67c9ac ; VA=00667FCB
c3_at 0x6fb3, 5, mov edx, strict dword 0x671fc4 ; VA=00667FD0
c3_at 0x6fb8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667FD5
c3_at 0x6fba, 2, mov esi, dword [eax] ; VA=00667FD7
c3_at 0x6fbc, 3, call dword [byte esi + 0x30] ; VA=00667FD9
c3_at 0x6fbf, 5, mov ecx, strict dword 0x67c9d0 ; VA=00667FDC
c3_at 0x6fc4, 5, mov edx, strict dword 0x672014 ; VA=00667FE1
c3_at 0x6fc9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667FE6
c3_at 0x6fcb, 2, mov esi, dword [eax] ; VA=00667FE8
c3_at 0x6fcd, 3, call dword [byte esi + 0x30] ; VA=00667FEA
c3_at 0x6fd0, 5, mov ecx, strict dword 0x67c9ec ; VA=00667FED
c3_at 0x6fd5, 5, mov edx, strict dword 0x672050 ; VA=00667FF2
c3_at 0x6fda, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00667FF7
c3_at 0x6fdc, 2, mov esi, dword [eax] ; VA=00667FF9
c3_at 0x6fde, 3, call dword [byte esi + 0x30] ; VA=00667FFB
c3_at 0x6fe1, 5, mov ecx, strict dword 0x67ca00 ; VA=00667FFE
c3_at 0x6fe6, 5, mov edx, strict dword 0x672078 ; VA=00668003
c3_at 0x6feb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668008
c3_at 0x6fed, 2, mov esi, dword [eax] ; VA=0066800A
c3_at 0x6fef, 3, call dword [byte esi + 0x30] ; VA=0066800C
c3_at 0x6ff2, 5, mov ecx, strict dword 0x67ca14 ; VA=0066800F
c3_at 0x6ff7, 5, mov edx, strict dword 0x6720a8 ; VA=00668014
c3_at 0x6ffc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668019
c3_at 0x6ffe, 2, mov esi, dword [eax] ; VA=0066801B
c3_at 0x7000, 3, call dword [byte esi + 0x30] ; VA=0066801D
c3_at 0x7003, 5, mov ecx, strict dword 0x67ca30 ; VA=00668020
c3_at 0x7008, 5, mov edx, strict dword 0x6720ec ; VA=00668025
c3_at 0x700d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066802A
c3_at 0x700f, 2, mov esi, dword [eax] ; VA=0066802C
c3_at 0x7011, 3, call dword [byte esi + 0x30] ; VA=0066802E
c3_at 0x7014, 5, mov ecx, strict dword 0x67ca44 ; VA=00668031
c3_at 0x7019, 5, mov edx, strict dword 0x672118 ; VA=00668036
c3_at 0x701e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066803B
c3_at 0x7020, 2, mov esi, dword [eax] ; VA=0066803D
c3_at 0x7022, 3, call dword [byte esi + 0x30] ; VA=0066803F
c3_at 0x7025, 5, mov ecx, strict dword 0x67caa4 ; VA=00668042
c3_at 0x702a, 5, mov edx, strict dword 0x672158 ; VA=00668047
c3_at 0x702f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066804C
c3_at 0x7031, 2, mov esi, dword [eax] ; VA=0066804E
c3_at 0x7033, 3, call dword [byte esi + 0x30] ; VA=00668050
c3_at 0x7036, 5, mov ecx, strict dword 0x67caf8 ; VA=00668053
c3_at 0x703b, 5, mov edx, strict dword 0x672190 ; VA=00668058
c3_at 0x7040, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066805D
c3_at 0x7042, 2, mov esi, dword [eax] ; VA=0066805F
c3_at 0x7044, 3, call dword [byte esi + 0x30] ; VA=00668061
c3_at 0x7047, 5, mov ecx, strict dword 0x67cb0c ; VA=00668064
c3_at 0x704c, 5, mov edx, strict dword 0x6721c4 ; VA=00668069
c3_at 0x7051, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066806E
c3_at 0x7053, 2, mov esi, dword [eax] ; VA=00668070
c3_at 0x7055, 3, call dword [byte esi + 0x30] ; VA=00668072
c3_at 0x7058, 5, mov ecx, strict dword 0x67cb20 ; VA=00668075
c3_at 0x705d, 5, mov edx, strict dword 0x6721fc ; VA=0066807A
c3_at 0x7062, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066807F
c3_at 0x7064, 2, mov esi, dword [eax] ; VA=00668081
c3_at 0x7066, 3, call dword [byte esi + 0x30] ; VA=00668083
c3_at 0x7069, 5, mov ecx, strict dword 0x67cbc4 ; VA=00668086
c3_at 0x706e, 5, mov edx, strict dword 0x672278 ; VA=0066808B
c3_at 0x7073, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668090
c3_at 0x7075, 2, mov esi, dword [eax] ; VA=00668092
c3_at 0x7077, 3, call dword [byte esi + 0x30] ; VA=00668094
c3_at 0x707a, 5, mov ecx, strict dword 0x67ccc8 ; VA=00668097
c3_at 0x707f, 5, mov edx, strict dword 0x672300 ; VA=0066809C
c3_at 0x7084, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006680A1
c3_at 0x7086, 2, mov esi, dword [eax] ; VA=006680A3
c3_at 0x7088, 3, call dword [byte esi + 0x30] ; VA=006680A5
c3_at 0x708b, 5, mov ecx, strict dword 0x67cd68 ; VA=006680A8
c3_at 0x7090, 5, mov edx, strict dword 0x672368 ; VA=006680AD
c3_at 0x7095, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006680B2
c3_at 0x7097, 2, mov esi, dword [eax] ; VA=006680B4
c3_at 0x7099, 3, call dword [byte esi + 0x30] ; VA=006680B6
c3_at 0x709c, 5, mov ecx, strict dword 0x67ce84 ; VA=006680B9
c3_at 0x70a1, 5, mov edx, strict dword 0x6723cc ; VA=006680BE
c3_at 0x70a6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006680C3
c3_at 0x70a8, 2, mov esi, dword [eax] ; VA=006680C5
c3_at 0x70aa, 3, call dword [byte esi + 0x30] ; VA=006680C7
c3_at 0x70ad, 5, mov ecx, strict dword 0x67cedc ; VA=006680CA
c3_at 0x70b2, 5, mov edx, strict dword 0x672420 ; VA=006680CF
c3_at 0x70b7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006680D4
c3_at 0x70b9, 2, mov esi, dword [eax] ; VA=006680D6
c3_at 0x70bb, 3, call dword [byte esi + 0x30] ; VA=006680D8
c3_at 0x70be, 5, mov ecx, strict dword 0x67cf34 ; VA=006680DB
c3_at 0x70c3, 5, mov edx, strict dword 0x67246c ; VA=006680E0
c3_at 0x70c8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006680E5
c3_at 0x70ca, 2, mov esi, dword [eax] ; VA=006680E7
c3_at 0x70cc, 3, call dword [byte esi + 0x30] ; VA=006680E9
c3_at 0x70cf, 5, mov ecx, strict dword 0x67cf8c ; VA=006680EC
c3_at 0x70d4, 5, mov edx, strict dword 0x6724c0 ; VA=006680F1
c3_at 0x70d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006680F6
c3_at 0x70db, 2, mov esi, dword [eax] ; VA=006680F8
c3_at 0x70dd, 3, call dword [byte esi + 0x30] ; VA=006680FA
c3_at 0x70e0, 5, mov ecx, strict dword 0x67cfe4 ; VA=006680FD
c3_at 0x70e5, 5, mov edx, strict dword 0x672510 ; VA=00668102
c3_at 0x70ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668107
c3_at 0x70ec, 2, mov esi, dword [eax] ; VA=00668109
c3_at 0x70ee, 3, call dword [byte esi + 0x30] ; VA=0066810B
c3_at 0x70f1, 5, mov ecx, strict dword 0x67d040 ; VA=0066810E
c3_at 0x70f6, 5, mov edx, strict dword 0x672568 ; VA=00668113
c3_at 0x70fb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668118
c3_at 0x70fd, 2, mov esi, dword [eax] ; VA=0066811A
c3_at 0x70ff, 3, call dword [byte esi + 0x30] ; VA=0066811C
c3_at 0x7102, 5, mov ecx, strict dword 0x67d09c ; VA=0066811F
c3_at 0x7107, 5, mov edx, strict dword 0x6725b8 ; VA=00668124
c3_at 0x710c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668129
c3_at 0x710e, 2, mov esi, dword [eax] ; VA=0066812B
c3_at 0x7110, 3, call dword [byte esi + 0x30] ; VA=0066812D
c3_at 0x7113, 5, mov ecx, strict dword 0x67d0f8 ; VA=00668130
c3_at 0x7118, 5, mov edx, strict dword 0x672610 ; VA=00668135
c3_at 0x711d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066813A
c3_at 0x711f, 2, mov esi, dword [eax] ; VA=0066813C
c3_at 0x7121, 3, call dword [byte esi + 0x30] ; VA=0066813E
c3_at 0x7124, 5, mov ecx, strict dword 0x67d154 ; VA=00668141
c3_at 0x7129, 5, mov edx, strict dword 0x672664 ; VA=00668146
c3_at 0x712e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066814B
c3_at 0x7130, 2, mov esi, dword [eax] ; VA=0066814D
c3_at 0x7132, 3, call dword [byte esi + 0x30] ; VA=0066814F
c3_at 0x7135, 5, mov ecx, strict dword 0x67d1b0 ; VA=00668152
c3_at 0x713a, 5, mov edx, strict dword 0x6726b0 ; VA=00668157
c3_at 0x713f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066815C
c3_at 0x7141, 2, mov esi, dword [eax] ; VA=0066815E
c3_at 0x7143, 3, call dword [byte esi + 0x30] ; VA=00668160
c3_at 0x7146, 5, mov ecx, strict dword 0x67d1e8 ; VA=00668163
c3_at 0x714b, 5, mov edx, strict dword 0x672704 ; VA=00668168
c3_at 0x7150, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066816D
c3_at 0x7152, 2, mov esi, dword [eax] ; VA=0066816F
c3_at 0x7154, 3, call dword [byte esi + 0x30] ; VA=00668171
c3_at 0x7157, 5, mov ecx, strict dword 0x67d220 ; VA=00668174
c3_at 0x715c, 5, mov edx, strict dword 0x67274c ; VA=00668179
c3_at 0x7161, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066817E
c3_at 0x7163, 2, mov esi, dword [eax] ; VA=00668180
c3_at 0x7165, 3, call dword [byte esi + 0x30] ; VA=00668182
c3_at 0x7168, 5, mov ecx, strict dword 0x67d258 ; VA=00668185
c3_at 0x716d, 5, mov edx, strict dword 0x672798 ; VA=0066818A
c3_at 0x7172, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066818F
c3_at 0x7174, 2, mov esi, dword [eax] ; VA=00668191
c3_at 0x7176, 3, call dword [byte esi + 0x30] ; VA=00668193
c3_at 0x7179, 5, mov ecx, strict dword 0x67d2a0 ; VA=00668196
c3_at 0x717e, 5, mov edx, strict dword 0x672800 ; VA=0066819B
c3_at 0x7183, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006681A0
c3_at 0x7185, 2, mov esi, dword [eax] ; VA=006681A2
c3_at 0x7187, 3, call dword [byte esi + 0x30] ; VA=006681A4
c3_at 0x718a, 5, mov ecx, strict dword 0x67d2e8 ; VA=006681A7
c3_at 0x718f, 5, mov edx, strict dword 0x672868 ; VA=006681AC
c3_at 0x7194, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006681B1
c3_at 0x7196, 2, mov esi, dword [eax] ; VA=006681B3
c3_at 0x7198, 3, call dword [byte esi + 0x30] ; VA=006681B5
c3_at 0x719b, 5, mov ecx, strict dword 0x67d320 ; VA=006681B8
c3_at 0x71a0, 5, mov edx, strict dword 0x6728d0 ; VA=006681BD
c3_at 0x71a5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006681C2
c3_at 0x71a7, 2, mov esi, dword [eax] ; VA=006681C4
c3_at 0x71a9, 3, call dword [byte esi + 0x30] ; VA=006681C6
c3_at 0x71ac, 5, mov ecx, strict dword 0x67d368 ; VA=006681C9
c3_at 0x71b1, 5, mov edx, strict dword 0x672938 ; VA=006681CE
c3_at 0x71b6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006681D3
c3_at 0x71b8, 2, mov esi, dword [eax] ; VA=006681D5
c3_at 0x71ba, 3, call dword [byte esi + 0x30] ; VA=006681D7
c3_at 0x71bd, 5, mov ecx, strict dword 0x67d378 ; VA=006681DA
c3_at 0x71c2, 5, mov edx, strict dword 0x67296c ; VA=006681DF
c3_at 0x71c7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006681E4
c3_at 0x71c9, 2, mov esi, dword [eax] ; VA=006681E6
c3_at 0x71cb, 3, call dword [byte esi + 0x30] ; VA=006681E8
c3_at 0x71ce, 5, mov ecx, strict dword 0x67d388 ; VA=006681EB
c3_at 0x71d3, 5, mov edx, strict dword 0x6729ac ; VA=006681F0
c3_at 0x71d8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006681F5
c3_at 0x71da, 2, mov esi, dword [eax] ; VA=006681F7
c3_at 0x71dc, 3, call dword [byte esi + 0x30] ; VA=006681F9
c3_at 0x71df, 5, mov ecx, strict dword 0x67d398 ; VA=006681FC
c3_at 0x71e4, 5, mov edx, strict dword 0x6729e0 ; VA=00668201
c3_at 0x71e9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668206
c3_at 0x71eb, 2, mov esi, dword [eax] ; VA=00668208
c3_at 0x71ed, 3, call dword [byte esi + 0x30] ; VA=0066820A
c3_at 0x71f0, 5, mov ecx, strict dword 0x67d3a8 ; VA=0066820D
c3_at 0x71f5, 5, mov edx, strict dword 0x672a20 ; VA=00668212
c3_at 0x71fa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668217
c3_at 0x71fc, 2, mov esi, dword [eax] ; VA=00668219
c3_at 0x71fe, 3, call dword [byte esi + 0x30] ; VA=0066821B
c3_at 0x7201, 5, mov ecx, strict dword 0x67d3b8 ; VA=0066821E
c3_at 0x7206, 5, mov edx, strict dword 0x672a54 ; VA=00668223
c3_at 0x720b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668228
c3_at 0x720d, 2, mov esi, dword [eax] ; VA=0066822A
c3_at 0x720f, 3, call dword [byte esi + 0x30] ; VA=0066822C
c3_at 0x7212, 5, mov ecx, strict dword 0x67d3c8 ; VA=0066822F
c3_at 0x7217, 5, mov edx, strict dword 0x672a94 ; VA=00668234
c3_at 0x721c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668239
c3_at 0x721e, 2, mov esi, dword [eax] ; VA=0066823B
c3_at 0x7220, 3, call dword [byte esi + 0x30] ; VA=0066823D
c3_at 0x7223, 5, mov ecx, strict dword 0x67d3d8 ; VA=00668240
c3_at 0x7228, 5, mov edx, strict dword 0x672acc ; VA=00668245
c3_at 0x722d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066824A
c3_at 0x722f, 2, mov esi, dword [eax] ; VA=0066824C
c3_at 0x7231, 3, call dword [byte esi + 0x30] ; VA=0066824E
c3_at 0x7234, 5, mov ecx, strict dword 0x67d3e8 ; VA=00668251
c3_at 0x7239, 5, mov edx, strict dword 0x672b0c ; VA=00668256
c3_at 0x723e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066825B
c3_at 0x7240, 2, mov esi, dword [eax] ; VA=0066825D
c3_at 0x7242, 3, call dword [byte esi + 0x30] ; VA=0066825F
c3_at 0x7245, 5, mov ecx, strict dword 0x67d3f8 ; VA=00668262
c3_at 0x724a, 5, mov edx, strict dword 0x672b44 ; VA=00668267
c3_at 0x724f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066826C
c3_at 0x7251, 2, mov esi, dword [eax] ; VA=0066826E
c3_at 0x7253, 3, call dword [byte esi + 0x30] ; VA=00668270
c3_at 0x7256, 5, mov ecx, strict dword 0x67d408 ; VA=00668273
c3_at 0x725b, 5, mov edx, strict dword 0x672b88 ; VA=00668278
c3_at 0x7260, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066827D
c3_at 0x7262, 2, mov esi, dword [eax] ; VA=0066827F
c3_at 0x7264, 3, call dword [byte esi + 0x30] ; VA=00668281
c3_at 0x7267, 5, mov ecx, strict dword 0x67d418 ; VA=00668284
c3_at 0x726c, 5, mov edx, strict dword 0x672bbc ; VA=00668289
c3_at 0x7271, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066828E
c3_at 0x7273, 2, mov esi, dword [eax] ; VA=00668290
c3_at 0x7275, 3, call dword [byte esi + 0x30] ; VA=00668292
c3_at 0x7278, 5, mov ecx, strict dword 0x67d428 ; VA=00668295
c3_at 0x727d, 5, mov edx, strict dword 0x672bf8 ; VA=0066829A
c3_at 0x7282, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066829F
c3_at 0x7284, 2, mov esi, dword [eax] ; VA=006682A1
c3_at 0x7286, 3, call dword [byte esi + 0x30] ; VA=006682A3
c3_at 0x7289, 5, mov ecx, strict dword 0x67d438 ; VA=006682A6
c3_at 0x728e, 5, mov edx, strict dword 0x672c30 ; VA=006682AB
c3_at 0x7293, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006682B0
c3_at 0x7295, 2, mov esi, dword [eax] ; VA=006682B2
c3_at 0x7297, 3, call dword [byte esi + 0x30] ; VA=006682B4
c3_at 0x729a, 5, mov ecx, strict dword 0x67d448 ; VA=006682B7
c3_at 0x729f, 5, mov edx, strict dword 0x672c74 ; VA=006682BC
c3_at 0x72a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006682C1
c3_at 0x72a6, 2, mov esi, dword [eax] ; VA=006682C3
c3_at 0x72a8, 3, call dword [byte esi + 0x30] ; VA=006682C5
c3_at 0x72ab, 5, mov ecx, strict dword 0x67d458 ; VA=006682C8
c3_at 0x72b0, 5, mov edx, strict dword 0x672ca8 ; VA=006682CD
c3_at 0x72b5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006682D2
c3_at 0x72b7, 2, mov esi, dword [eax] ; VA=006682D4
c3_at 0x72b9, 3, call dword [byte esi + 0x30] ; VA=006682D6
c3_at 0x72bc, 5, mov ecx, strict dword 0x67d468 ; VA=006682D9
c3_at 0x72c1, 5, mov edx, strict dword 0x672ce8 ; VA=006682DE
c3_at 0x72c6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006682E3
c3_at 0x72c8, 2, mov esi, dword [eax] ; VA=006682E5
c3_at 0x72ca, 3, call dword [byte esi + 0x30] ; VA=006682E7
c3_at 0x72cd, 5, mov ecx, strict dword 0x67d478 ; VA=006682EA
c3_at 0x72d2, 5, mov edx, strict dword 0x672d1c ; VA=006682EF
c3_at 0x72d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006682F4
c3_at 0x72d9, 2, mov esi, dword [eax] ; VA=006682F6
c3_at 0x72db, 3, call dword [byte esi + 0x30] ; VA=006682F8
c3_at 0x72de, 5, mov ecx, strict dword 0x67d488 ; VA=006682FB
c3_at 0x72e3, 5, mov edx, strict dword 0x672d5c ; VA=00668300
c3_at 0x72e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668305
c3_at 0x72ea, 2, mov esi, dword [eax] ; VA=00668307
c3_at 0x72ec, 3, call dword [byte esi + 0x30] ; VA=00668309
c3_at 0x72ef, 5, mov ecx, strict dword 0x67d498 ; VA=0066830C
c3_at 0x72f4, 5, mov edx, strict dword 0x672d90 ; VA=00668311
c3_at 0x72f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668316
c3_at 0x72fb, 2, mov esi, dword [eax] ; VA=00668318
c3_at 0x72fd, 3, call dword [byte esi + 0x30] ; VA=0066831A
c3_at 0x7300, 5, mov ecx, strict dword 0x67d4a8 ; VA=0066831D
c3_at 0x7305, 5, mov edx, strict dword 0x672dd0 ; VA=00668322
c3_at 0x730a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668327
c3_at 0x730c, 2, mov esi, dword [eax] ; VA=00668329
c3_at 0x730e, 3, call dword [byte esi + 0x30] ; VA=0066832B
c3_at 0x7311, 5, mov ecx, strict dword 0x67d4b8 ; VA=0066832E
c3_at 0x7316, 5, mov edx, strict dword 0x672e04 ; VA=00668333
c3_at 0x731b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668338
c3_at 0x731d, 2, mov esi, dword [eax] ; VA=0066833A
c3_at 0x731f, 3, call dword [byte esi + 0x30] ; VA=0066833C
c3_at 0x7322, 5, mov ecx, strict dword 0x67d4c8 ; VA=0066833F
c3_at 0x7327, 5, mov edx, strict dword 0x672e44 ; VA=00668344
c3_at 0x732c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668349
c3_at 0x732e, 2, mov esi, dword [eax] ; VA=0066834B
c3_at 0x7330, 3, call dword [byte esi + 0x30] ; VA=0066834D
c3_at 0x7333, 5, mov ecx, strict dword 0x67d4dc ; VA=00668350
c3_at 0x7338, 5, mov edx, strict dword 0x672e9c ; VA=00668355
c3_at 0x733d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066835A
c3_at 0x733f, 2, mov esi, dword [eax] ; VA=0066835C
c3_at 0x7341, 3, call dword [byte esi + 0x30] ; VA=0066835E
c3_at 0x7344, 5, mov ecx, strict dword 0x67d5ec ; VA=00668361
c3_at 0x7349, 5, mov edx, strict dword 0x672f20 ; VA=00668366
c3_at 0x734e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066836B
c3_at 0x7350, 2, mov esi, dword [eax] ; VA=0066836D
c3_at 0x7352, 3, call dword [byte esi + 0x30] ; VA=0066836F
c3_at 0x7355, 5, mov ecx, strict dword 0x67d5fc ; VA=00668372
c3_at 0x735a, 5, mov edx, strict dword 0x672f60 ; VA=00668377
c3_at 0x735f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066837C
c3_at 0x7361, 2, mov esi, dword [eax] ; VA=0066837E
c3_at 0x7363, 3, call dword [byte esi + 0x30] ; VA=00668380
c3_at 0x7366, 5, mov ecx, strict dword 0x67d61c ; VA=00668383
c3_at 0x736b, 5, mov edx, strict dword 0x672fe4 ; VA=00668388
c3_at 0x7370, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066838D
c3_at 0x7372, 2, mov esi, dword [eax] ; VA=0066838F
c3_at 0x7374, 3, call dword [byte esi + 0x30] ; VA=00668391
c3_at 0x7377, 5, mov ecx, strict dword 0x67d740 ; VA=00668394
c3_at 0x737c, 5, mov edx, strict dword 0x6730a4 ; VA=00668399
c3_at 0x7381, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066839E
c3_at 0x7383, 2, mov esi, dword [eax] ; VA=006683A0
c3_at 0x7385, 3, call dword [byte esi + 0x30] ; VA=006683A2
c3_at 0x7388, 5, mov ecx, strict dword 0x67d764 ; VA=006683A5
c3_at 0x738d, 5, mov edx, strict dword 0x67313c ; VA=006683AA
c3_at 0x7392, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006683AF
c3_at 0x7394, 2, mov esi, dword [eax] ; VA=006683B1
c3_at 0x7396, 3, call dword [byte esi + 0x30] ; VA=006683B3
c3_at 0x7399, 5, mov ecx, strict dword 0x67d88c ; VA=006683B6
c3_at 0x739e, 5, mov edx, strict dword 0x673210 ; VA=006683BB
c3_at 0x73a3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006683C0
c3_at 0x73a5, 2, mov esi, dword [eax] ; VA=006683C2
c3_at 0x73a7, 3, call dword [byte esi + 0x30] ; VA=006683C4
c3_at 0x73aa, 5, mov ecx, strict dword 0x67d8d8 ; VA=006683C7
c3_at 0x73af, 5, mov edx, strict dword 0x67325c ; VA=006683CC
c3_at 0x73b4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006683D1
c3_at 0x73b6, 2, mov esi, dword [eax] ; VA=006683D3
c3_at 0x73b8, 3, call dword [byte esi + 0x30] ; VA=006683D5
c3_at 0x73bb, 5, mov ecx, strict dword 0x67d8f8 ; VA=006683D8
c3_at 0x73c0, 5, mov edx, strict dword 0x6732d8 ; VA=006683DD
c3_at 0x73c5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006683E2
c3_at 0x73c7, 2, mov esi, dword [eax] ; VA=006683E4
c3_at 0x73c9, 3, call dword [byte esi + 0x30] ; VA=006683E6
c3_at 0x73cc, 5, mov ecx, strict dword 0x67d908 ; VA=006683E9
c3_at 0x73d1, 5, mov edx, strict dword 0x67331c ; VA=006683EE
c3_at 0x73d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006683F3
c3_at 0x73d8, 2, mov esi, dword [eax] ; VA=006683F5
c3_at 0x73da, 3, call dword [byte esi + 0x30] ; VA=006683F7
c3_at 0x73dd, 5, mov ecx, strict dword 0x67d918 ; VA=006683FA
c3_at 0x73e2, 5, mov edx, strict dword 0x673360 ; VA=006683FF
c3_at 0x73e7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668404
c3_at 0x73e9, 2, mov esi, dword [eax] ; VA=00668406
c3_at 0x73eb, 3, call dword [byte esi + 0x30] ; VA=00668408
c3_at 0x73ee, 5, mov ecx, strict dword 0x67d960 ; VA=0066840B
c3_at 0x73f3, 5, mov edx, strict dword 0x6733b8 ; VA=00668410
c3_at 0x73f8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668415
c3_at 0x73fa, 2, mov esi, dword [eax] ; VA=00668417
c3_at 0x73fc, 3, call dword [byte esi + 0x30] ; VA=00668419
c3_at 0x73ff, 5, mov ecx, strict dword 0x67d9a8 ; VA=0066841C
c3_at 0x7404, 5, mov edx, strict dword 0x6733f4 ; VA=00668421
c3_at 0x7409, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668426
c3_at 0x740b, 2, mov esi, dword [eax] ; VA=00668428
c3_at 0x740d, 3, call dword [byte esi + 0x30] ; VA=0066842A
c3_at 0x7410, 5, mov ecx, strict dword 0x67d9d4 ; VA=0066842D
c3_at 0x7415, 5, mov edx, strict dword 0x673434 ; VA=00668432
c3_at 0x741a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668437
c3_at 0x741c, 2, mov esi, dword [eax] ; VA=00668439
c3_at 0x741e, 3, call dword [byte esi + 0x30] ; VA=0066843B
c3_at 0x7421, 5, mov ecx, strict dword 0x67da00 ; VA=0066843E
c3_at 0x7426, 5, mov edx, strict dword 0x673478 ; VA=00668443
c3_at 0x742b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668448
c3_at 0x742d, 2, mov esi, dword [eax] ; VA=0066844A
c3_at 0x742f, 3, call dword [byte esi + 0x30] ; VA=0066844C
c3_at 0x7432, 5, mov ecx, strict dword 0x67da7c ; VA=0066844F
c3_at 0x7437, 5, mov edx, strict dword 0x6734c0 ; VA=00668454
c3_at 0x743c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668459
c3_at 0x743e, 2, mov esi, dword [eax] ; VA=0066845B
c3_at 0x7440, 3, call dword [byte esi + 0x30] ; VA=0066845D
c3_at 0x7443, 5, mov ecx, strict dword 0x67db04 ; VA=00668460
c3_at 0x7448, 5, mov edx, strict dword 0x67350c ; VA=00668465
c3_at 0x744d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066846A
c3_at 0x744f, 2, mov esi, dword [eax] ; VA=0066846C
c3_at 0x7451, 3, call dword [byte esi + 0x30] ; VA=0066846E
c3_at 0x7454, 5, mov ecx, strict dword 0x67db38 ; VA=00668471
c3_at 0x7459, 5, mov edx, strict dword 0x673558 ; VA=00668476
c3_at 0x745e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066847B
c3_at 0x7460, 2, mov esi, dword [eax] ; VA=0066847D
c3_at 0x7462, 3, call dword [byte esi + 0x30] ; VA=0066847F
c3_at 0x7465, 5, mov ecx, strict dword 0x67db70 ; VA=00668482
c3_at 0x746a, 5, mov edx, strict dword 0x6735a0 ; VA=00668487
c3_at 0x746f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066848C
c3_at 0x7471, 2, mov esi, dword [eax] ; VA=0066848E
c3_at 0x7473, 3, call dword [byte esi + 0x30] ; VA=00668490
c3_at 0x7476, 5, mov ecx, strict dword 0x67dba0 ; VA=00668493
c3_at 0x747b, 5, mov edx, strict dword 0x6735e0 ; VA=00668498
c3_at 0x7480, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066849D
c3_at 0x7482, 2, mov esi, dword [eax] ; VA=0066849F
c3_at 0x7484, 3, call dword [byte esi + 0x30] ; VA=006684A1
c3_at 0x7487, 5, mov ecx, strict dword 0x67dbd4 ; VA=006684A4
c3_at 0x748c, 5, mov edx, strict dword 0x67361c ; VA=006684A9
c3_at 0x7491, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006684AE
c3_at 0x7493, 2, mov esi, dword [eax] ; VA=006684B0
c3_at 0x7495, 3, call dword [byte esi + 0x30] ; VA=006684B2
c3_at 0x7498, 5, mov ecx, strict dword 0x67dc08 ; VA=006684B5
c3_at 0x749d, 5, mov edx, strict dword 0x67365c ; VA=006684BA
c3_at 0x74a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006684BF
c3_at 0x74a4, 2, mov esi, dword [eax] ; VA=006684C1
c3_at 0x74a6, 3, call dword [byte esi + 0x30] ; VA=006684C3
c3_at 0x74a9, 5, mov ecx, strict dword 0x67dc38 ; VA=006684C6
c3_at 0x74ae, 5, mov edx, strict dword 0x673690 ; VA=006684CB
c3_at 0x74b3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006684D0
c3_at 0x74b5, 2, mov esi, dword [eax] ; VA=006684D2
c3_at 0x74b7, 3, call dword [byte esi + 0x30] ; VA=006684D4
c3_at 0x74ba, 5, mov ecx, strict dword 0x67dc6c ; VA=006684D7
c3_at 0x74bf, 5, mov edx, strict dword 0x6736d0 ; VA=006684DC
c3_at 0x74c4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006684E1
c3_at 0x74c6, 2, mov esi, dword [eax] ; VA=006684E3
c3_at 0x74c8, 3, call dword [byte esi + 0x30] ; VA=006684E5
c3_at 0x74cb, 5, mov ecx, strict dword 0x67dc98 ; VA=006684E8
c3_at 0x74d0, 5, mov edx, strict dword 0x6736f8 ; VA=006684ED
c3_at 0x74d5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006684F2
c3_at 0x74d7, 2, mov esi, dword [eax] ; VA=006684F4
c3_at 0x74d9, 3, call dword [byte esi + 0x30] ; VA=006684F6
c3_at 0x74dc, 5, mov ecx, strict dword 0x67dcac ; VA=006684F9
c3_at 0x74e1, 5, mov edx, strict dword 0x673724 ; VA=006684FE
c3_at 0x74e6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668503
c3_at 0x74e8, 2, mov esi, dword [eax] ; VA=00668505
c3_at 0x74ea, 3, call dword [byte esi + 0x30] ; VA=00668507
c3_at 0x74ed, 5, mov ecx, strict dword 0x67dcd0 ; VA=0066850A
c3_at 0x74f2, 5, mov edx, strict dword 0x673790 ; VA=0066850F
c3_at 0x74f7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668514
c3_at 0x74f9, 2, mov esi, dword [eax] ; VA=00668516
c3_at 0x74fb, 3, call dword [byte esi + 0x30] ; VA=00668518
c3_at 0x74fe, 5, mov ecx, strict dword 0x67dcf0 ; VA=0066851B
c3_at 0x7503, 5, mov edx, strict dword 0x6737e8 ; VA=00668520
c3_at 0x7508, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668525
c3_at 0x750a, 2, mov esi, dword [eax] ; VA=00668527
c3_at 0x750c, 3, call dword [byte esi + 0x30] ; VA=00668529
c3_at 0x750f, 5, mov ecx, strict dword 0x67dd0c ; VA=0066852C
c3_at 0x7514, 5, mov edx, strict dword 0x67382c ; VA=00668531
c3_at 0x7519, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668536
c3_at 0x751b, 2, mov esi, dword [eax] ; VA=00668538
c3_at 0x751d, 3, call dword [byte esi + 0x30] ; VA=0066853A
c3_at 0x7520, 5, mov ecx, strict dword 0x67dd20 ; VA=0066853D
c3_at 0x7525, 5, mov edx, strict dword 0x673860 ; VA=00668542
c3_at 0x752a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668547
c3_at 0x752c, 2, mov esi, dword [eax] ; VA=00668549
c3_at 0x752e, 3, call dword [byte esi + 0x30] ; VA=0066854B
c3_at 0x7531, 5, mov ecx, strict dword 0x67dd3c ; VA=0066854E
c3_at 0x7536, 5, mov edx, strict dword 0x6738a8 ; VA=00668553
c3_at 0x753b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668558
c3_at 0x753d, 2, mov esi, dword [eax] ; VA=0066855A
c3_at 0x753f, 3, call dword [byte esi + 0x30] ; VA=0066855C
c3_at 0x7542, 5, mov ecx, strict dword 0x67dd58 ; VA=0066855F
c3_at 0x7547, 5, mov edx, strict dword 0x6738e8 ; VA=00668564
c3_at 0x754c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668569
c3_at 0x754e, 2, mov esi, dword [eax] ; VA=0066856B
c3_at 0x7550, 3, call dword [byte esi + 0x30] ; VA=0066856D
c3_at 0x7553, 5, mov ecx, strict dword 0x67dd6c ; VA=00668570
c3_at 0x7558, 5, mov edx, strict dword 0x673920 ; VA=00668575
c3_at 0x755d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066857A
c3_at 0x755f, 2, mov esi, dword [eax] ; VA=0066857C
c3_at 0x7561, 3, call dword [byte esi + 0x30] ; VA=0066857E
c3_at 0x7564, 5, mov ecx, strict dword 0x67ddb8 ; VA=00668581
c3_at 0x7569, 5, mov edx, strict dword 0x673980 ; VA=00668586
c3_at 0x756e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066858B
c3_at 0x7570, 2, mov esi, dword [eax] ; VA=0066858D
c3_at 0x7572, 3, call dword [byte esi + 0x30] ; VA=0066858F
c3_at 0x7575, 5, mov ecx, strict dword 0x67dddc ; VA=00668592
c3_at 0x757a, 5, mov edx, strict dword 0x6739b8 ; VA=00668597
c3_at 0x757f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066859C
c3_at 0x7581, 2, mov esi, dword [eax] ; VA=0066859E
c3_at 0x7583, 3, call dword [byte esi + 0x30] ; VA=006685A0
c3_at 0x7586, 5, mov ecx, strict dword 0x67de00 ; VA=006685A3
c3_at 0x758b, 5, mov edx, strict dword 0x6739fc ; VA=006685A8
c3_at 0x7590, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006685AD
c3_at 0x7592, 2, mov esi, dword [eax] ; VA=006685AF
c3_at 0x7594, 3, call dword [byte esi + 0x30] ; VA=006685B1
c3_at 0x7597, 5, mov ecx, strict dword 0x67de14 ; VA=006685B4
c3_at 0x759c, 5, mov edx, strict dword 0x673a34 ; VA=006685B9
c3_at 0x75a1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006685BE
c3_at 0x75a3, 2, mov esi, dword [eax] ; VA=006685C0
c3_at 0x75a5, 3, call dword [byte esi + 0x30] ; VA=006685C2
c3_at 0x75a8, 5, mov ecx, strict dword 0x67de34 ; VA=006685C5
c3_at 0x75ad, 5, mov edx, strict dword 0x673a6c ; VA=006685CA
c3_at 0x75b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006685CF
c3_at 0x75b4, 2, mov esi, dword [eax] ; VA=006685D1
c3_at 0x75b6, 3, call dword [byte esi + 0x30] ; VA=006685D3
c3_at 0x75b9, 5, mov ecx, strict dword 0x67de50 ; VA=006685D6
c3_at 0x75be, 5, mov edx, strict dword 0x673ab0 ; VA=006685DB
c3_at 0x75c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006685E0
c3_at 0x75c5, 2, mov esi, dword [eax] ; VA=006685E2
c3_at 0x75c7, 3, call dword [byte esi + 0x30] ; VA=006685E4
c3_at 0x75ca, 5, mov ecx, strict dword 0x67de68 ; VA=006685E7
c3_at 0x75cf, 5, mov edx, strict dword 0x673ad0 ; VA=006685EC
c3_at 0x75d4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006685F1
c3_at 0x75d6, 2, mov esi, dword [eax] ; VA=006685F3
c3_at 0x75d8, 3, call dword [byte esi + 0x30] ; VA=006685F5
c3_at 0x75db, 5, mov ecx, strict dword 0x67de78 ; VA=006685F8
c3_at 0x75e0, 5, mov edx, strict dword 0x673b00 ; VA=006685FD
c3_at 0x75e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668602
c3_at 0x75e7, 2, mov esi, dword [eax] ; VA=00668604
c3_at 0x75e9, 3, call dword [byte esi + 0x30] ; VA=00668606
c3_at 0x75ec, 5, mov ecx, strict dword 0x67de8c ; VA=00668609
c3_at 0x75f1, 5, mov edx, strict dword 0x673b40 ; VA=0066860E
c3_at 0x75f6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668613
c3_at 0x75f8, 2, mov esi, dword [eax] ; VA=00668615
c3_at 0x75fa, 3, call dword [byte esi + 0x30] ; VA=00668617
c3_at 0x75fd, 5, mov ecx, strict dword 0x67deb0 ; VA=0066861A
c3_at 0x7602, 5, mov edx, strict dword 0x673b90 ; VA=0066861F
c3_at 0x7607, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668624
c3_at 0x7609, 2, mov esi, dword [eax] ; VA=00668626
c3_at 0x760b, 3, call dword [byte esi + 0x30] ; VA=00668628
c3_at 0x760e, 5, mov ecx, strict dword 0x67deb8 ; VA=0066862B
c3_at 0x7613, 5, mov edx, strict dword 0x673bc0 ; VA=00668630
c3_at 0x7618, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668635
c3_at 0x761a, 2, mov esi, dword [eax] ; VA=00668637
c3_at 0x761c, 3, call dword [byte esi + 0x30] ; VA=00668639
c3_at 0x761f, 5, mov ecx, strict dword 0x67dec0 ; VA=0066863C
c3_at 0x7624, 5, mov edx, strict dword 0x673bf0 ; VA=00668641
c3_at 0x7629, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668646
c3_at 0x762b, 2, mov esi, dword [eax] ; VA=00668648
c3_at 0x762d, 3, call dword [byte esi + 0x30] ; VA=0066864A
c3_at 0x7630, 5, mov ecx, strict dword 0x67dee0 ; VA=0066864D
c3_at 0x7635, 5, mov edx, strict dword 0x673c20 ; VA=00668652
c3_at 0x763a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668657
c3_at 0x763c, 2, mov esi, dword [eax] ; VA=00668659
c3_at 0x763e, 3, call dword [byte esi + 0x30] ; VA=0066865B
c3_at 0x7641, 5, mov ecx, strict dword 0x67df98 ; VA=0066865E
c3_at 0x7646, 5, mov edx, strict dword 0x673c68 ; VA=00668663
c3_at 0x764b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668668
c3_at 0x764d, 2, mov esi, dword [eax] ; VA=0066866A
c3_at 0x764f, 3, call dword [byte esi + 0x30] ; VA=0066866C
c3_at 0x7652, 5, mov ecx, strict dword 0x67dfb8 ; VA=0066866F
c3_at 0x7657, 5, mov edx, strict dword 0x673c98 ; VA=00668674
c3_at 0x765c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668679
c3_at 0x765e, 2, mov esi, dword [eax] ; VA=0066867B
c3_at 0x7660, 3, call dword [byte esi + 0x30] ; VA=0066867D
c3_at 0x7663, 5, mov ecx, strict dword 0x67e070 ; VA=00668680
c3_at 0x7668, 5, mov edx, strict dword 0x673ce0 ; VA=00668685
c3_at 0x766d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066868A
c3_at 0x766f, 2, mov esi, dword [eax] ; VA=0066868C
c3_at 0x7671, 3, call dword [byte esi + 0x30] ; VA=0066868E
c3_at 0x7674, 5, mov ecx, strict dword 0x67e08c ; VA=00668691
c3_at 0x7679, 5, mov edx, strict dword 0x673d10 ; VA=00668696
c3_at 0x767e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0066869B
c3_at 0x7680, 2, mov esi, dword [eax] ; VA=0066869D
c3_at 0x7682, 3, call dword [byte esi + 0x30] ; VA=0066869F
c3_at 0x7685, 5, mov ecx, strict dword 0x67e0b0 ; VA=006686A2
c3_at 0x768a, 5, mov edx, strict dword 0x673d44 ; VA=006686A7
c3_at 0x768f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006686AC
c3_at 0x7691, 2, mov esi, dword [eax] ; VA=006686AE
c3_at 0x7693, 3, call dword [byte esi + 0x30] ; VA=006686B0
c3_at 0x7696, 5, mov ecx, strict dword 0x67e0c4 ; VA=006686B3
c3_at 0x769b, 5, mov edx, strict dword 0x673d74 ; VA=006686B8
c3_at 0x76a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006686BD
c3_at 0x76a2, 2, mov esi, dword [eax] ; VA=006686BF
c3_at 0x76a4, 3, call dword [byte esi + 0x30] ; VA=006686C1
c3_at 0x76a7, 5, mov ecx, strict dword 0x67e0d8 ; VA=006686C4
c3_at 0x76ac, 5, mov edx, strict dword 0x673db0 ; VA=006686C9
c3_at 0x76b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006686CE
c3_at 0x76b3, 2, mov esi, dword [eax] ; VA=006686D0
c3_at 0x76b5, 3, call dword [byte esi + 0x30] ; VA=006686D2
c3_at 0x76b8, 5, mov ecx, strict dword 0x67e0ec ; VA=006686D5
c3_at 0x76bd, 5, mov edx, strict dword 0x673de8 ; VA=006686DA
c3_at 0x76c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006686DF
c3_at 0x76c4, 2, mov esi, dword [eax] ; VA=006686E1
c3_at 0x76c6, 3, call dword [byte esi + 0x30] ; VA=006686E3
c3_at 0x76c9, 5, mov ecx, strict dword 0x67e108 ; VA=006686E6
c3_at 0x76ce, 5, mov edx, strict dword 0x673e28 ; VA=006686EB
c3_at 0x76d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006686F0
c3_at 0x76d5, 2, mov esi, dword [eax] ; VA=006686F2
c3_at 0x76d7, 3, call dword [byte esi + 0x30] ; VA=006686F4
c3_at 0x76da, 5, mov ecx, strict dword 0x67e120 ; VA=006686F7
c3_at 0x76df, 5, mov edx, strict dword 0x673e64 ; VA=006686FC
c3_at 0x76e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00668701
c3_at 0x76e6, 2, mov ebx, dword [eax] ; VA=00668703
c3_at 0x76e8, 3, call dword [byte ebx + 0x30] ; VA=00668705
c3_at 0x76eb, 2, mov al, strict byte 1 ; VA=00668708
c3_at 0x76ed, 1, pop esi ; VA=0066870A
c3_at 0x76ee, 1, pop ebx ; VA=0066870B
c3_at 0x76ef, 1, ret ; VA=0066870C
    dw C3AlignZero27 ; zero alignment before procedure SetGUIValue(const key: String; const value: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIValue(const key: String; const value: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[0], VA 00668710..00668756
    dd -1, 61
    db `procedure SetGUIValue(const key: String; const value: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIValue(const key: String): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[1], VA 00668758..00668791
    dd -1, 48
    db ` function GetGUIValue(const key: String): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIIntValue(const key: String; value: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIIntValue(const key: String; value: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[2], VA 00668794..006687D8
    dd -1, 59
    db `procedure SetGUIIntValue(const key: String; value: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[3], VA 006687D8..00668815
    dd -1, 52
    db ` function GetGUIIntValue(const key: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIFloatValue(const key: String; value: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIFloatValue(const key: String; value: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[4], VA 00668818..0066885C
    dd -1, 59
    db `procedure SetGUIFloatValue(const key: String; value: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[5], VA 0066885C..00668899
    dd -1, 52
    db ` function GetGUIFloatValue(const key: String): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIBoolValue(const key: String): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIBoolValue(const key: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[6], VA 0066889C..006688DA
    dd -1, 53
    db ` function GetGUIBoolValue(const key: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIBoolValue(const key: String; value: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[7], VA 006688DC..00668921
    dd -1, 60
    db `procedure SetGUIBoolValue(const key: String; value: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIValueInd(index: Integer; const value: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIValueInd(index: Integer; const value: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[8], VA 00668924..0066896A
    dd -1, 61
    db `procedure SetGUIValueInd(index: Integer; const value: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIValueInd(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[9], VA 0066896C..006689A5
    dd -1, 48
    db ` function GetGUIValueInd(index: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIIntValueInd(index: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIIntValueInd(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[10], VA 006689A8..006689E5
    dd -1, 52
    db ` function GetGUIIntValueInd(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIIntValueInd(index: Integer; value: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIIntValueInd(index: Integer; value: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[11], VA 006689E8..00668A2C
    dd -1, 59
    db `procedure SetGUIIntValueInd(index: Integer; value: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[12], VA 00668A2C..00668A69
    dd -1, 52
    db ` function GetGUIFloatValueInd(index: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIFloatValueInd(index: Integer; value: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIFloatValueInd(index: Integer; value: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[13], VA 00668A6C..00668AB0
    dd -1, 59
    db `procedure SetGUIFloatValueInd(index: Integer; value: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[14], VA 00668AB0..00668AEE
    dd -1, 53
    db ` function GetGUIBoolValueInd(index: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIBoolValueInd(index: Integer; value: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[15], VA 00668AF0..00668B35
    dd -1, 60
    db `procedure SetGUIBoolValueInd(index: Integer; value: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIExecuteState(const state: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIExecuteState(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[16], VA 00668B38..00668B6F
    dd -1, 46
    db `procedure GUIExecuteState(const state: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIBaseControlVisible(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[17], VA 00668B70..00668BA6
    dd -1, 45
    db ` function GetGUIBaseControlVisible(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIBaseControlVisible(visible: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[18], VA 00668BA8..00668BE5
    dd -1, 52
    db `procedure SetGUIBaseControlVisible(visible: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIBaseControlClear() (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIBaseControlClear() (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[19], VA 00668BE8..00668C10
    dd -1, 31
    db `procedure GUIBaseControlClear()`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[20], VA 00668C10..00668C35
    dd -1, 28
    db `procedure GUIClearElements()`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIDelayClearElements() (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIDelayClearElements() (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[21], VA 00668C38..00668C62
    dd -1, 33
    db `procedure GUIDelayClearElements()`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementParentByIndex(aindex: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[22], VA 00668C64..00668CAB
    dd -1, 62
    db ` function GetGUIElementParentByIndex(aindex: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementChildrenByIndex(ahandle: Integer; aindex: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[23], VA 00668CAC..00668D07
    dd -1, 82
    db ` function GetGUIElementChildrenByIndex(ahandle: Integer; aindex: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementChildrenCount(ahandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[24], VA 00668D08..00668D50
    dd -1, 63
    db ` function GetGUIElementChildrenCount(ahandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[25], VA 00668D50..00668DBF
    dd -1, 102
    db ` function AddNewElementTop(const buttonname: String; const elementname: String; tag: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function AddNewElementParent(const buttonname: String; const elementname: String; tag: Integer; parent: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[26], VA 00668DC0..00668E43
    dd -1, 122
    db ` function AddNewElementParent(const buttonname: String; const elementname: String; tag: Integer; parent: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function AddNewElementContainer(const elementname: String; parent: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[27], VA 00668E44..00668EA2
    dd -1, 85
    db ` function AddNewElementContainer(const elementname: String; parent: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function AddNewElementTopByClassName(const elementname: String; const classname: String; tag: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[28], VA 00668EA4..00668F1D
    dd -1, 112
    db ` function AddNewElementTopByClassName(const elementname: String; const classname: String; tag: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function AddNewElementByClassNameParent(const elementname: String; const classname: String; tag: Integer; parent: Integer): Integer (script-declaration-storage-
    db C3AlignZero27 ; zero alignment before function AddNewElementByClassNameParent(const elementname: String; const classname: String; tag: Integer; parent: Integer): Integer (script-declaration-storage-
; Script API declaration C3ScriptRuntime.RegisterGUI[29], VA 00668F20..00668FAD
    dd -1, 132
    db ` function AddNewElementByClassNameParent(const elementname: String; const classname: String; tag: Integer; parent: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function AddNewElementLayer(index: Integer; const buttonname: String): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function AddNewElementLayer(index: Integer; const buttonname: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[30], VA 00668FB0..00669008
    dd -1, 79
    db ` function AddNewElementLayer(index: Integer; const buttonname: String): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[31], VA 00669008..0066906E
    dd -1, 93
    db ` function GetGUIElementIndexByNameParent(const elementname: String; parent: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementTopIndexByName(const elementname: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[32], VA 00669070..006690C2
    dd -1, 73
    db ` function GetGUIElementTopIndexByName(const elementname: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementNameByIndex(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[33], VA 006690C4..00669107
    dd -1, 58
    db ` function GetGUIElementNameByIndex(index: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementPositionX(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[34], VA 00669108..0066914A
    dd -1, 57
    db ` function GetGUIElementPositionX(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementPositionY(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[35], VA 0066914C..0066918E
    dd -1, 57
    db ` function GetGUIElementPositionY(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementPositionX(index: Integer; x: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[36], VA 00669190..006691D5
    dd -1, 60
    db `procedure SetGUIElementPositionX(index: Integer; x: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementPositionY(index: Integer; y: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementPositionY(index: Integer; y: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[37], VA 006691D8..0066921D
    dd -1, 60
    db `procedure SetGUIElementPositionY(index: Integer; y: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementPosition(index: Integer; x: Integer; y: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementPosition(index: Integer; x: Integer; y: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[38], VA 00669220..00669270
    dd -1, 71
    db `procedure SetGUIElementPosition(index: Integer; x: Integer; y: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[39], VA 00669270..006692B9
    dd -1, 64
    db `procedure SetGUIElementScale(index: Integer; x: Float; y: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGUIElementScale(index: Integer; var x: Float; var y: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GetGUIElementScale(index: Integer; var x: Float; var y: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[40], VA 006692BC..0066930D
    dd -1, 72
    db `procedure GetGUIElementScale(index: Integer; var x: Float; var y: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementScaleX(index: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIElementScaleX(index: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[41], VA 00669310..0066934D
    dd -1, 52
    db ` function GetGUIElementScaleX(index: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementScaleY(index: Integer): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIElementScaleY(index: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[42], VA 00669350..0066938D
    dd -1, 52
    db ` function GetGUIElementScaleY(index: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementScaleX(index: Integer; x: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementScaleX(index: Integer; x: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[43], VA 00669390..006693D0
    dd -1, 55
    db `procedure SetGUIElementScaleX(index: Integer; x: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[44], VA 006693D0..00669410
    dd -1, 55
    db `procedure SetGUIElementScaleY(index: Integer; y: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[45], VA 00669410..0066944E
    dd -1, 53
    db ` function GetGUIElementVAlign(index: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementHAlign(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[46], VA 00669450..0066948E
    dd -1, 53
    db ` function GetGUIElementHAlign(index: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementVAlign(index: Integer; const valign: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[47], VA 00669490..006694DC
    dd -1, 67
    db `procedure SetGUIElementVAlign(index: Integer; const valign: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[48], VA 006694DC..00669528
    dd -1, 67
    db `procedure SetGUIElementHAlign(index: Integer; const halign: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[49], VA 00669528..00669589
    dd -1, 88
    db `procedure SetGUIElementAlign(index: Integer; const halign: String; const valign: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementTextAlign(index: Integer; const halign: String; const valign: String; xoffset: Integer; yoffset: Integer) (script-declaration-storage-202
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementTextAlign(index: Integer; const halign: String; const valign: String; xoffset: Integer; yoffset: Integer) (script-declaration-storage-202
; Script API declaration C3ScriptRuntime.RegisterGUI[50], VA 0066958C..00669615
    dd -1, 128
    db `procedure SetGUIElementTextAlign(index: Integer; const halign: String; const valign: String; xoffset: Integer; yoffset: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGUIElementTextAlign(index: Integer; var halign: String; var valign: String; var xoffset: Integer; var yoffset: Integer) (script-declaration-storage
    db C3AlignZero27 ; zero alignment before procedure GetGUIElementTextAlign(index: Integer; var halign: String; var valign: String; var xoffset: Integer; var yoffset: Integer) (script-declaration-storage
; Script API declaration C3ScriptRuntime.RegisterGUI[51], VA 00669618..006696A5
    dd -1, 132
    db `procedure GetGUIElementTextAlign(index: Integer; var halign: String; var valign: String; var xoffset: Integer; var yoffset: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGUIElementAlignPosition(index: Integer; var x: Integer; var y: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GetGUIElementAlignPosition(index: Integer; var x: Integer; var y: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[52], VA 006696A8..00669705
    dd -1, 84
    db `procedure GetGUIElementAlignPosition(index: Integer; var x: Integer; var y: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure RemoveGUIElement(index: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure RemoveGUIElement(index: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[53], VA 00669708..0066973B
    dd -1, 42
    db `procedure RemoveGUIElement(index: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure RemoveGUIChildren(index: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[54], VA 0066973C..00669770
    dd -1, 43
    db `procedure RemoveGUIChildren(index: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[55], VA 00669770..006697A4
    dd -1, 43
    db `procedure DestroyGUIElement(index: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[56], VA 006697A4..006697D9
    dd -1, 44
    db `procedure DestroyGUIChildren(index: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure AttachGUIElementToElement(aindex: Integer; aattachto: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure AttachGUIElementToElement(aindex: Integer; aattachto: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[57], VA 006697DC..0066982D
    dd -1, 72
    db `procedure AttachGUIElementToElement(aindex: Integer; aattachto: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIMiniMapVisible(): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIMiniMapVisible(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[58], VA 00669830..00669862
    dd -1, 41
    db ` function GetGUIMiniMapVisible(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapVisible(visible: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[59], VA 00669864..0066989D
    dd -1, 48
    db `procedure SetGUIMiniMapVisible(visible: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementVisible(index: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIElementVisible(index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[60], VA 006698A0..006698E0
    dd -1, 55
    db ` function GetGUIElementVisible(index: Integer): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[61], VA 006698E0..00669929
    dd -1, 64
    db `procedure SetGUIElementVisible(index: Integer; visible: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementInstanced(index: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIElementInstanced(index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[62], VA 0066992C..0066996E
    dd -1, 57
    db ` function GetGUIElementInstanced(index: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementInstanced(index: Integer; instanced: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[63], VA 00669970..006699BD
    dd -1, 68
    db `procedure SetGUIElementInstanced(index: Integer; instanced: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementAbsScaled(index: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIElementAbsScaled(index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[64], VA 006699C0..00669A02
    dd -1, 57
    db ` function GetGUIElementAbsScaled(index: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementAbsScaled(index: Integer; absscaled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[65], VA 00669A04..00669A51
    dd -1, 68
    db `procedure SetGUIElementAbsScaled(index: Integer; absscaled: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementBlink(index: Integer; interval: Float; count: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementBlink(index: Integer; interval: Float; count: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[66], VA 00669A54..00669AAA
    dd -1, 77
    db `procedure SetGUIElementBlink(index: Integer; interval: Float; count: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementBlink(index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[67], VA 00669AAC..00669AEA
    dd -1, 53
    db ` function GetGUIElementBlink(index: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementBlinkMode(index: Integer; mode: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[68], VA 00669AEC..00669B34
    dd -1, 63
    db `procedure SetGUIElementBlinkMode(index: Integer; mode: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[69], VA 00669B34..00669B76
    dd -1, 57
    db ` function GetGUIElementBlinkMode(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIMiniMapUpdate() (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[70], VA 00669B78..00669B9D
    dd -1, 28
    db `procedure GUIMiniMapUpdate()`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIMiniMapWidth(): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIMiniMapWidth(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[71], VA 00669BA0..00669BCE
    dd -1, 37
    db ` function GetGUIMiniMapWidth(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIMiniMapHeight(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[72], VA 00669BD0..00669BFF
    dd -1, 38
    db ` function GetGUIMiniMapHeight(): Float`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapWidth(width: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[73], VA 00669C00..00669C33
    dd -1, 42
    db `procedure SetGUIMiniMapWidth(width: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapHeight(height: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[74], VA 00669C34..00669C69
    dd -1, 44
    db `procedure SetGUIMiniMapHeight(height: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapTextureSize(width, height: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapTextureSize(width, height: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[75], VA 00669C6C..00669CAF
    dd -1, 58
    db `procedure SetGUIMiniMapTextureSize(width, height: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIMiniMapTextureWidth(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[76], VA 00669CB0..00669CE7
    dd -1, 46
    db ` function GetGUIMiniMapTextureWidth(): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIMiniMapTextureHeight(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[77], VA 00669CE8..00669D20
    dd -1, 47
    db ` function GetGUIMiniMapTextureHeight(): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[78], VA 00669D20..00669D61
    dd -1, 56
    db `procedure GUIMiniMapSaveToBitmap(const filename: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIMiniMapUseCustomMaterial: Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIMiniMapUseCustomMaterial: Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[79], VA 00669D64..00669D9E
    dd -1, 49
    db ` function GetGUIMiniMapUseCustomMaterial: Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapUseCustomMaterial(const val: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[80], VA 00669DA0..00669DE5
    dd -1, 60
    db `procedure SetGUIMiniMapUseCustomMaterial(const val: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[81], VA 00669DE8..00669E3B
    dd -1, 74
    db `procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename: String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[82], VA 00669E3C..00669E8F
    dd -1, 74
    db `procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIMiniMapVAlign(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[83], VA 00669E90..00669EC0
    dd -1, 39
    db ` function GetGUIMiniMapVAlign(): String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[84], VA 00669EC0..00669EF0
    dd -1, 39
    db ` function GetGUIMiniMapHAlign(): String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[85], VA 00669EF0..00669F2C
    dd -1, 51
    db `procedure SetGUIMiniMapVAlign(const valign: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[86], VA 00669F2C..00669F68
    dd -1, 51
    db `procedure SetGUIMiniMapHAlign(const halign: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[87], VA 00669F68..00669F9A
    dd -1, 41
    db ` function GetGUIMiniMapPositionX(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIMiniMapPositionY(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[88], VA 00669F9C..00669FCE
    dd -1, 41
    db ` function GetGUIMiniMapPositionY(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIMiniMapPositionZ(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[89], VA 00669FD0..0066A002
    dd -1, 41
    db ` function GetGUIMiniMapPositionZ(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapPosition(x: Float; y: Float; z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[90], VA 0066A004..0066A04A
    dd -1, 61
    db `procedure SetGUIMiniMapPosition(x: Float; y: Float; z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetMiniMapFrustumVisible(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[91], VA 0066A04C..0066A082
    dd -1, 45
    db ` function GetMiniMapFrustumVisible(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetMiniMapFrustumVisible(frustumvisible: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[92], VA 0066A084..0066A0C8
    dd -1, 59
    db `procedure SetMiniMapFrustumVisible(frustumvisible: Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[93], VA 0066A0C8..0066A106
    dd -1, 53
    db ` function GetGUIElementWidth(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementHeight(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[94], VA 0066A108..0066A147
    dd -1, 54
    db ` function GetGUIElementHeight(index: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementWidth(index: Integer; width: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[95], VA 0066A148..0066A18D
    dd -1, 60
    db `procedure SetGUIElementWidth(index: Integer; width: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementHeight(index: Integer; height: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementHeight(index: Integer; height: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[96], VA 0066A190..0066A1D7
    dd -1, 62
    db `procedure SetGUIElementHeight(index: Integer; height: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementLogicWidth(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[97], VA 0066A1D8..0066A21B
    dd -1, 58
    db ` function GetGUIElementLogicWidth(index: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementLogicHeight(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[98], VA 0066A21C..0066A260
    dd -1, 59
    db ` function GetGUIElementLogicHeight(index: Integer): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[99], VA 0066A260..0066A2AA
    dd -1, 65
    db `procedure SetGUIElementLogicWidth(index: Integer; width: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementLogicHeight(index: Integer; height: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[100], VA 0066A2AC..0066A2F8
    dd -1, 67
    db `procedure SetGUIElementLogicHeight(index: Integer; height: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[101], VA 0066A2F8..0066A34D
    dd -1, 76
    db `procedure SetGUIElementRect(index: Integer; width: Integer; height: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementLogicRect(index: Integer; width: Integer; height: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementLogicRect(index: Integer; width: Integer; height: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[102], VA 0066A350..0066A3AA
    dd -1, 81
    db `procedure SetGUIElementLogicRect(index: Integer; width: Integer; height: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementAllRect(index: Integer; width: Integer; height: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[103], VA 0066A3AC..0066A404
    dd -1, 79
    db `procedure SetGUIElementAllRect(index: Integer; width: Integer; height: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[104], VA 0066A404..0066A479
    dd -1, 108
    db `procedure SetGUIElementPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementLogicPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementLogicPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[105], VA 0066A47C..0066A4F6
    dd -1, 113
    db `procedure SetGUIElementLogicPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementAllPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[106], VA 0066A4F8..0066A570
    dd -1, 111
    db `procedure SetGUIElementAllPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[107], VA 0066A570..0066A5F4
    dd -1, 123
    db `procedure GetGUIElementBoundingBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[108], VA 0066A5F4..0066A67D
    dd -1, 128
    db `procedure GetGUIElementBoundingLogicBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementTileScales(index: Integer; x: Float; y: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementTileScales(index: Integer; x: Float; y: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[109], VA 0066A680..0066A6CE
    dd -1, 69
    db `procedure SetGUIElementTileScales(index: Integer; x: Float; y: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGUIElementTileScales(index: Integer; var x: Float; var y: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[110], VA 0066A6D0..0066A726
    dd -1, 77
    db `procedure GetGUIElementTileScales(index: Integer; var x: Float; var y: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIShiftStateLeft(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[111], VA 0066A728..0066A75A
    dd -1, 41
    db ` function GetGUIShiftStateLeft(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIShiftStateRight(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[112], VA 0066A75C..0066A78F
    dd -1, 42
    db ` function GetGUIShiftStateRight(): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIShiftStateMiddle(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[113], VA 0066A790..0066A7C4
    dd -1, 43
    db ` function GetGUIShiftStateMiddle(): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[114], VA 0066A7C4..0066A7F8
    dd -1, 43
    db ` function GetGUIShiftStateDouble(): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[115], VA 0066A7F8..0066A82B
    dd -1, 42
    db ` function GetGUIShiftStateShift(): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIShiftStateAlt(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[116], VA 0066A82C..0066A85D
    dd -1, 40
    db ` function GetGUIShiftStateAlt(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIShiftStateCtrl(): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIShiftStateCtrl(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[117], VA 0066A860..0066A892
    dd -1, 41
    db ` function GetGUIShiftStateCtrl(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function IsKeyDown(vk: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[118], VA 0066A894..0066A8C6
    dd -1, 41
    db ` function IsKeyDown(vk: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function KeyPressed(minvkcode: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[119], VA 0066A8C8..0066A902
    dd -1, 49
    db ` function KeyPressed(minvkcode: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function IsKeyDownByName(const sname: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[120], VA 0066A904..0066A944
    dd -1, 55
    db ` function IsKeyDownByName(const sname: String): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[121], VA 0066A944..0066A985
    dd -1, 56
    db ` function GetKeyCodeByName(const sname: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetKeyNameByCode(code: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetKeyNameByCode(code: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[122], VA 0066A988..0066A9C2
    dd -1, 49
    db ` function GetKeyNameByCode(code: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIUpdateKeys (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[123], VA 0066A9C4..0066A9E4
    dd -1, 23
    db `procedure GUIUpdateKeys`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[124], VA 0066A9E4..0066AA14
    dd -1, 39
    db ` function GUIUpdateKeysUpState: Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[125], VA 0066AA14..0066AA3B
    dd -1, 30
    db `procedure GUIProgressShortcuts`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementCursorByName(index: Integer; const cursor: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[126], VA 0066AA3C..0066AA8E
    dd -1, 73
    db `procedure SetGUIElementCursorByName(index: Integer; const cursor: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementCursorByIndex(index: Integer; cursor: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[127], VA 0066AA90..0066AADE
    dd -1, 69
    db `procedure SetGUIElementCursorByIndex(index: Integer; cursor: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementCursorByName(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[128], VA 0066AAE0..0066AB24
    dd -1, 59
    db ` function GetGUIElementCursorByName(index: Integer): String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[129], VA 0066AB24..0066AB6A
    dd -1, 61
    db ` function GetGUIElementCursorByIndex(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUICursorByName(const cursor: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[130], VA 0066AB6C..0066ABA7
    dd -1, 50
    db `procedure SetGUICursorByName(const cursor: String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUICursorByIndex(cursor: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[131], VA 0066ABA8..0066ABDF
    dd -1, 46
    db `procedure SetGUICursorByIndex(cursor: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUICursorByName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[132], VA 0066ABE0..0066AC0F
    dd -1, 38
    db ` function GetGUICursorByName(): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUICursorByIndex(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[133], VA 0066AC10..0066AC41
    dd -1, 40
    db ` function GetGUICursorByIndex(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIDirectCursorByName(const value: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIDirectCursorByName(const value: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[134], VA 0066AC44..0066AC84
    dd -1, 55
    db `procedure SetGUIDirectCursorByName(const value: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[135], VA 0066AC84..0066ACC0
    dd -1, 51
    db `procedure SetGUIDirectCursorByIndex(value: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[136], VA 0066ACC0..0066ACF5
    dd -1, 44
    db ` function GetGUIDirectCursorByName(): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIDirectCursorByIndex(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIDirectCursorByIndex(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[137], VA 0066ACF8..0066AD2F
    dd -1, 46
    db ` function GetGUIDirectCursorByIndex(): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUIDirectCursorUpdate (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[138], VA 0066AD30..0066AD58
    dd -1, 31
    db `procedure GUIDirectCursorUpdate`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[139], VA 0066AD58..0066AD91
    dd -1, 48
    db `procedure SetGUISelectionEnable(enable: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUISelectionEnable(): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUISelectionEnable(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[140], VA 0066AD94..0066ADC7
    dd -1, 42
    db ` function GetGUISelectionEnable(): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementPressState(index: Integer; const statename: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[141], VA 0066ADC8..0066AE1B
    dd -1, 74
    db `procedure SetGUIElementPressState(index: Integer; const statename: String)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementPressState(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[142], VA 0066AE1C..0066AE5E
    dd -1, 57
    db ` function GetGUIElementPressState(index: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIElementEmulatePress(index: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[143], VA 0066AE60..0066AE99
    dd -1, 48
    db `procedure GUIElementEmulatePress(index: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementFont(index: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIElementFont(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[144], VA 0066AE9C..0066AED8
    dd -1, 51
    db ` function GetGUIElementFont(index: Integer): String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[145], VA 0066AED8..0066AF20
    dd -1, 63
    db `procedure SetGUIElementFont(index: Integer; const font: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[146], VA 0066AF20..0066AF68
    dd -1, 63
    db `procedure SetGUIElementText(index: Integer; const text: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[147], VA 0066AF68..0066AFA4
    dd -1, 51
    db ` function GetGUIElementText(index: Integer): String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[148], VA 0066AFA4..0066AFF3
    dd -1, 70
    db `procedure SetGUIElementWideText(index: Integer; afromwidearg: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetGUIElementWideText(index: Integer; atowidearg: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[149], VA 0066AFF4..0066B041
    dd -1, 68
    db `procedure GetGUIElementWideText(index: Integer; atowidearg: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementTextRect(index: Integer; const text: String; var width: Integer; var height: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIElementTextRect(index: Integer; const text: String; var width: Integer; var height: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[150], VA 0066B044..0066B0C2
    dd -1, 117
    db ` function GetGUIElementTextRect(index: Integer; const text: String; var width: Integer; var height: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementWideTextRect(index: Integer; arg: Integer; var width: Integer; var height: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[151], VA 0066B0C4..0066B140
    dd -1, 115
    db ` function GetGUIElementWideTextRect(index: Integer; arg: Integer; var width: Integer; var height: Integer): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[152], VA 0066B140..0066B19D
    dd -1, 84
    db `procedure SetGUIElementColor(index: Integer; r: Float; g: Float; b: Float; a: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementBlinkColor(index: Integer; r: Float; g: Float; b: Float; a: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementBlinkColor(index: Integer; r: Float; g: Float; b: Float; a: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[153], VA 0066B1A0..0066B202
    dd -1, 89
    db `procedure SetGUIElementBlinkColor(index: Integer; r: Float; g: Float; b: Float; a: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementUserBlend(index: Integer; aalpha: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[154], VA 0066B204..0066B24C
    dd -1, 63
    db `procedure SetGUIElementUserBlend(index: Integer; aalpha: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[155], VA 0066B24C..0066B28C
    dd -1, 55
    db ` function GetGUIElementUserBlend(index: Integer): Float`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[156], VA 0066B28C..0066B2EB
    dd -1, 86
    db `procedure SetGUIElementUseUserColor(const index: Integer; const useusercolor: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementUseUserColor(const index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[157], VA 0066B2EC..0066B337
    dd -1, 66
    db ` function GetGUIElementUseUserColor(const index: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementUserColor(const index: Integer; const r, g, b, a: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[158], VA 0066B338..0066B390
    dd -1, 79
    db `procedure SetGUIElementUserColor(const index: Integer; const r, g, b, a: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[159], VA 0066B390..0066B3E6
    dd -1, 77
    db `procedure GetGUIElementUserColor(const index: Integer; var r, g, b, a: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementFadingTimes(index: Integer; fadetime: Float; freezetime: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[160], VA 0066B3E8..0066B447
    dd -1, 86
    db `procedure SetGUIElementFadingTimes(index: Integer; fadetime: Float; freezetime: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementFadeInEnabled(index: Integer; enabled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[161], VA 0066B448..0066B497
    dd -1, 70
    db `procedure SetGUIElementFadeInEnabled(index: Integer; enabled: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementFadeOutEnabled(index: Integer; enabled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[162], VA 0066B498..0066B4E8
    dd -1, 71
    db `procedure SetGUIElementFadeOutEnabled(index: Integer; enabled: Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[163], VA 0066B4E8..0066B53E
    dd -1, 77
    db `procedure SetGUIElementFadeRecursiveEnabled(index: Integer; enabled: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementFadeCount(index: Integer; acount: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[164], VA 0066B540..0066B58A
    dd -1, 65
    db `procedure SetGUIElementFadeCount(index: Integer; acount: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementFreezeEnabled(index: Integer; enabled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[165], VA 0066B58C..0066B5DB
    dd -1, 70
    db `procedure SetGUIElementFreezeEnabled(index: Integer; enabled: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementFadeAutoDestroy(index: Integer; enabled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[166], VA 0066B5DC..0066B62D
    dd -1, 72
    db `procedure SetGUIElementFadeAutoDestroy(index: Integer; enabled: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementFadeStart(index: Integer; enabled: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementFadeStart(index: Integer; enabled: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[167], VA 0066B630..0066B67B
    dd -1, 66
    db `procedure SetGUIElementFadeStart(index: Integer; enabled: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function CreateGUIMiniMapPrimitive(const name: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[168], VA 0066B67C..0066B6C5
    dd -1, 64
    db ` function CreateGUIMiniMapPrimitive(const name: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapPrimitivePosition(index: Integer; x: Float; y: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapPrimitivePosition(index: Integer; x: Float; y: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[169], VA 0066B6C8..0066B71D
    dd -1, 76
    db `procedure SetGUIMiniMapPrimitivePosition(index: Integer; x: Float; y: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapPrimitiveDirection(index: Integer; x: Float; y: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapPrimitiveDirection(index: Integer; x: Float; y: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[170], VA 0066B720..0066B776
    dd -1, 77
    db `procedure SetGUIMiniMapPrimitiveDirection(index: Integer; x: Float; y: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[171], VA 0066B778..0066B7C2
    dd -1, 65
    db `procedure SetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapPrimitiveName(index: Integer; const aname: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[172], VA 0066B7C4..0066B816
    dd -1, 73
    db `procedure SetGUIMiniMapPrimitiveName(index: Integer; const aname: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapPrimitiveBlink(index: Integer; ainterval: Float; acount: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[173], VA 0066B818..0066B879
    dd -1, 88
    db `procedure SetGUIMiniMapPrimitiveBlink(index: Integer; ainterval: Float; acount: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[174], VA 0066B87C..0066B8CA
    dd -1, 69
    db `procedure SetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIMiniMapPrimitivesClear() (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[175], VA 0066B8CC..0066B8FA
    dd -1, 37
    db `procedure GUIMiniMapPrimitivesClear()`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure RemoveGUIMiniMapPrimitive(index: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[176], VA 0066B8FC..0066B938
    dd -1, 51
    db `procedure RemoveGUIMiniMapPrimitive(index: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[177], VA 0066B938..0066B97D
    dd -1, 60
    db ` function GetGUIMiniMapPrimitiveTag(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIMiniMapPrimitiveVisible(index: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIMiniMapPrimitiveVisible(index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[178], VA 0066B980..0066B9C9
    dd -1, 64
    db ` function GetGUIMiniMapPrimitiveVisible(index: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIMiniMapPrimitivesCount(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIMiniMapPrimitivesCount(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[179], VA 0066B9CC..0066BA06
    dd -1, 49
    db ` function GetGUIMiniMapPrimitivesCount(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIMiniMapPrimitiveIndexOfTag(atag: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[180], VA 0066BA08..0066BA53
    dd -1, 66
    db ` function GetGUIMiniMapPrimitiveIndexOfTag(atag: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIMinimapZoom(zoom: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[181], VA 0066BA54..0066BA85
    dd -1, 40
    db `procedure SetGUIMinimapZoom(zoom: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIMinimapZoom(): Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIMinimapZoom(): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[182], VA 0066BA88..0066BAB5
    dd -1, 36
    db ` function GetGUIMinimapZoom(): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUILoadProgressBarActiveIndex(index: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUILoadProgressBarActiveIndex(index: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[183], VA 0066BAB8..0066BAFB
    dd -1, 58
    db `procedure SetGUILoadProgressBarActiveIndex(index: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUILoadProgressBarActiveName(const name: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[184], VA 0066BAFC..0066BB42
    dd -1, 61
    db `procedure SetGUILoadProgressBarActiveName(const name: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUISaveProgressBarActiveIndex(index: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[185], VA 0066BB44..0066BB87
    dd -1, 58
    db `procedure SetGUISaveProgressBarActiveIndex(index: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUISaveProgressBarActiveName(const name: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[186], VA 0066BB88..0066BBCE
    dd -1, 61
    db `procedure SetGUISaveProgressBarActiveName(const name: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUISaveProgressBarActiveIndex(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[187], VA 0066BBD0..0066BC0E
    dd -1, 53
    db ` function GetGUISaveProgressBarActiveIndex(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUISaveProgressBarActiveName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[188], VA 0066BC10..0066BC4C
    dd -1, 51
    db ` function GetGUISaveProgressBarActiveName(): String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[189], VA 0066BC4C..0066BC8A
    dd -1, 53
    db ` function GetGUILoadProgressBarActiveIndex(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUILoadProgressBarActiveName(): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[190], VA 0066BC8C..0066BCC8
    dd -1, 51
    db ` function GetGUILoadProgressBarActiveName(): String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[191], VA 0066BCC8..0066BD04
    dd -1, 51
    db ` function GetGUIProgressBarElementHandle(): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[192], VA 0066BD04..0066BD42
    dd -1, 53
    db `procedure SetGUPProgressBarFullScreen(value: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUPProgressBarFullScreen(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[193], VA 0066BD44..0066BD7D
    dd -1, 48
    db ` function GetGUPProgressBarFullScreen(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ReloadGUILoadProgressBar() (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure ReloadGUILoadProgressBar() (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[194], VA 0066BD80..0066BDAD
    dd -1, 36
    db `procedure ReloadGUILoadProgressBar()`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ReloadGUISaveProgressBar() (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure ReloadGUISaveProgressBar() (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[195], VA 0066BDB0..0066BDDD
    dd -1, 36
    db `procedure ReloadGUISaveProgressBar()`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementSelStart(index: Integer; selstart: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementSelStart(index: Integer; selstart: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[196], VA 0066BDE0..0066BE2B
    dd -1, 66
    db `procedure SetGUIElementSelStart(index: Integer; selstart: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementEditChar(index: Integer; const editchar: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[197], VA 0066BE2C..0066BE7C
    dd -1, 71
    db `procedure SetGUIElementEditChar(index: Integer; const editchar: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[198], VA 0066BE7C..0066BECE
    dd -1, 73
    db `procedure SetGUIElementEditFilter(index: Integer; const editchar: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementEditMultiLineMode(index: Integer; amode: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[199], VA 0066BED0..0066BF21
    dd -1, 72
    db `procedure SetGUIElementEditMultiLineMode(index: Integer; amode: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementEditMultiLineMode(index: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIElementEditMultiLineMode(index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[200], VA 0066BF24..0066BF6E
    dd -1, 65
    db ` function GetGUIElementEditMultiLineMode(index: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementMaxTextLength(index: Integer; maxlen: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[201], VA 0066BF70..0066BFBE
    dd -1, 69
    db `procedure SetGUIElementMaxTextLength(index: Integer; maxlen: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure RegisterGUIShortcut(bignorefocus: Boolean; const name: String; const shortcut: String; const presstype: String; const executestate: String; tag: Integ
; Script API declaration C3ScriptRuntime.RegisterGUI[202], VA 0066BFC0..0066C06C
    dd -1, 163
    db `procedure RegisterGUIShortcut(bignorefocus: Boolean; const name: String; const shortcut: String; const presstype: String; const executestate: String; tag: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[203], VA 0066C06C..0066C0B1
    dd -1, 60
    db ` function GetRegisterGUIShortcut(const name: String): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function IsGUIShortcutPressed(const name: String): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function IsGUIShortcutPressed(const name: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[204], VA 0066C0B4..0066C0F8
    dd -1, 59
    db ` function IsGUIShortcutPressed(const name: String): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[205], VA 0066C0F8..0066C1CB
    dd -1, 202
    db `procedure RegisterGUIShortcutIgnoreShift(bignorefocus: Boolean; const name: String; const shortcut: String; const signoreshift: String; const presstype: String; const executestate: String; tag: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure UnregisterGUIShortcut(const name: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[206], VA 0066C1CC..0066C208
    dd -1, 51
    db `procedure UnregisterGUIShortcut(const name: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[207], VA 0066C208..0066C236
    dd -1, 37
    db `procedure UnregisterGUIAllShortcuts()`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure EmulateGUIShortcut(const name: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[208], VA 0066C238..0066C271
    dd -1, 48
    db `procedure EmulateGUIShortcut(const name: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIStoreElementToFile(index: Integer; const filename: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIStoreElementToFile(index: Integer; const filename: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[209], VA 0066C274..0066C2C4
    dd -1, 71
    db `procedure GUIStoreElementToFile(index: Integer; const filename: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[210], VA 0066C2C4..0066C316
    dd -1, 73
    db `procedure GUISetupElementFromFile(index: Integer; const filename: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUISetupElementFromCollection(index: Integer; const itemname: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[211], VA 0066C318..0066C370
    dd -1, 79
    db `procedure GUISetupElementFromCollection(index: Integer; const itemname: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[212], VA 0066C370..0066C3CE
    dd -1, 85
    db `procedure SetGUIVisibleStretchBrushVisualizer(plhandle: Integer; busetarget: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIVisibleStretchBrushVisualizer(): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[213], VA 0066C3D0..0066C411
    dd -1, 56
    db ` function GetGUIVisibleStretchBrushVisualizer(): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIVisibleStretchBrushRender(brender: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIVisibleStretchBrushRender(brender: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[214], VA 0066C414..0066C458
    dd -1, 59
    db `procedure SetGUIVisibleStretchBrushRender(brender: Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[215], VA 0066C458..0066C49B
    dd -1, 58
    db `procedure SetGUIStretchBrushRenderAddMode(bvalue: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementTag(index: Integer; tag: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[216], VA 0066C49C..0066C4DD
    dd -1, 56
    db `procedure SetGUIElementTag(index: Integer; tag: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementTag(index: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIElementTag(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[217], VA 0066C4E0..0066C51C
    dd -1, 51
    db ` function GetGUIElementTag(index: Integer): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[218], VA 0066C51C..0066C568
    dd -1, 67
    db `procedure SetGUIElementStringTag(index: Integer; const tag: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[219], VA 0066C568..0066C5A9
    dd -1, 56
    db ` function GetGUIElementStringTag(index: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementHint(index: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIElementHint(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[220], VA 0066C5AC..0066C5E8
    dd -1, 51
    db ` function GetGUIElementHint(index: Integer): String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[221], VA 0066C5E8..0066C630
    dd -1, 63
    db `procedure SetGUIElementHint(index: Integer; const hint: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[222], VA 0066C630..0066C676
    dd -1, 61
    db `procedure SetGUIClickStretchLogicByIndex(logicindex: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIClickStretchLogicIndex(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[223], VA 0066C678..0066C6B2
    dd -1, 49
    db ` function GetGUIClickStretchLogicIndex(): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIAllowEvents(index: Integer; mouse: Boolean; keyboard: Boolean; focus: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[224], VA 0066C6B4..0066C71B
    dd -1, 94
    db `procedure SetGUIAllowEvents(index: Integer; mouse: Boolean; keyboard: Boolean; focus: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIAllowDrag(index: Integer; drag: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[225], VA 0066C71C..0066C75D
    dd -1, 56
    db `procedure SetGUIAllowDrag(index: Integer; drag: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGUIAllowEvents(index: Integer; var mouse: Boolean; var keyboard: Boolean; var focus: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GetGUIAllowEvents(index: Integer; var mouse: Boolean; var keyboard: Boolean; var focus: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[226], VA 0066C760..0066C7D3
    dd -1, 106
    db `procedure GetGUIAllowEvents(index: Integer; var mouse: Boolean; var keyboard: Boolean; var focus: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIAllowMouseButtons(index: Integer; btnleft, btnright, btnmiddle: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[227], VA 0066C7D4..0066C835
    dd -1, 88
    db `procedure SetGUIAllowMouseButtons(index: Integer; btnleft, btnright, btnmiddle: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementMaterial(index: Integer; const material: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementMaterial(index: Integer; const material: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[228], VA 0066C838..0066C888
    dd -1, 71
    db `procedure SetGUIElementMaterial(index: Integer; const material: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[229], VA 0066C888..0066C8C8
    dd -1, 55
    db ` function GetGUIElementMaterial(index: Integer): String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[230], VA 0066C8C8..0066C92A
    dd -1, 89
    db `procedure SetGUIElementStateMaterial(index: Integer; const anormalmat, ahovermat: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementStateNormalMaterial(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[231], VA 0066C92C..0066C977
    dd -1, 66
    db ` function GetGUIElementStateNormalMaterial(index: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementStateHoverMaterial(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[232], VA 0066C978..0066C9C2
    dd -1, 65
    db ` function GetGUIElementStateHoverMaterial(index: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementMaterialOffset(index: Integer; offsx, offsy: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[233], VA 0066C9C4..0066CA19
    dd -1, 76
    db `procedure SetGUIElementMaterialOffset(index: Integer; offsx, offsy: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUICmdCount(): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUICmdCount(): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[234], VA 0066CA1C..0066CA48
    dd -1, 35
    db ` function GetGUICmdCount(): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[235], VA 0066CA48..0066CA96
    dd -1, 69
    db ` function GetGUICmdButtonHandleByCmdIndex(cmdindex: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUICmdIndexByCmdName(const cmdname: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[236], VA 0066CA98..0066CAE2
    dd -1, 65
    db ` function GetGUICmdIndexByCmdName(const cmdname: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUICmdNameByCmdIndex(cmdindex: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[237], VA 0066CAE4..0066CB29
    dd -1, 60
    db ` function GetGUICmdNameByCmdIndex(cmdindex: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUICmdButtonNameByCmdIndex(cmdindex: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUICmdButtonNameByCmdIndex(cmdindex: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[238], VA 0066CB2C..0066CB77
    dd -1, 66
    db ` function GetGUICmdButtonNameByCmdIndex(cmdindex: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[239], VA 0066CB78..0066CBC1
    dd -1, 64
    db ` function GetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[240], VA 0066CBC4..0066CC0D
    dd -1, 64
    db ` function GetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUICmdStateNameByCmdIndex(cmdindex: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUICmdStateNameByCmdIndex(cmdindex: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[241], VA 0066CC10..0066CC5A
    dd -1, 65
    db ` function GetGUICmdStateNameByCmdIndex(cmdindex: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[242], VA 0066CC5C..0066CCA6
    dd -1, 65
    db ` function GetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[243], VA 0066CCA8..0066CCFF
    dd -1, 78
    db `procedure SetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementEnabled(index: Integer; value: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[244], VA 0066CD00..0066CD47
    dd -1, 62
    db `procedure SetGUIElementEnabled(index: Integer; value: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementEnabled(index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[245], VA 0066CD48..0066CD88
    dd -1, 55
    db ` function GetGUIElementEnabled(index: Integer): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[246], VA 0066CD88..0066CE09
    dd -1, 120
    db `procedure GetGUIElementFontTextRect(const fontname: String; const text: String; var width: Integer; var height: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGUIElementFontWideTextRect(const fontname: String; arg: Integer; var width: Integer; var height: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GetGUIElementFontWideTextRect(const fontname: String; arg: Integer; var width: Integer; var height: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[247], VA 0066CE0C..0066CE8B
    dd -1, 118
    db `procedure GetGUIElementFontWideTextRect(const fontname: String; arg: Integer; var width: Integer; var height: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementFontHeight(const fontname: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[248], VA 0066CE8C..0066CED7
    dd -1, 66
    db ` function GetGUIElementFontHeight(const fontname: String): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementFontHeight(const fontname: String; const val: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[249], VA 0066CED8..0066CF2E
    dd -1, 77
    db `procedure SetGUIElementFontHeight(const fontname: String; const val: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIFontCharOffsetX(const fontname: String; const ch: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[250], VA 0066CF30..0066CF8C
    dd -1, 83
    db ` function GetGUIFontCharOffsetX(const fontname: String; const ch: Integer): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[251], VA 0066CF8C..0066CFE4
    dd -1, 79
    db `procedure SetGUIFontCharOffsetX(const fontname: String; const ch, val: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[252], VA 0066CFE4..0066D03E
    dd -1, 81
    db ` function GetGUIFontCharWidth(const fontname: String; const ch: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIFontCharWidth(const fontname: String; const ch, val: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[253], VA 0066D040..0066D096
    dd -1, 77
    db `procedure SetGUIFontCharWidth(const fontname: String; const ch, val: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIWrappedTextByFont(const fontname: String; const text: String; width: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[254], VA 0066D098..0066D106
    dd -1, 101
    db ` function GetGUIWrappedTextByFont(const fontname: String; const text: String; width: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGUIWrappedWideTextByFont(const fontname: String; arg: Integer; width: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[255], VA 0066D108..0066D16C
    dd -1, 91
    db `procedure GetGUIWrappedWideTextByFont(const fontname: String; arg: Integer; width: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[256], VA 0066D16C..0066D1B8
    dd -1, 67
    db `procedure SetGUIElementHoverEnabled(index: Integer; value: Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[257], VA 0066D1B8..0066D1FD
    dd -1, 60
    db ` function GetGUIElementHoverEnabled(index: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementButtonStyle(index: Integer; const astyle: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementButtonStyle(index: Integer; const astyle: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[258], VA 0066D200..0066D251
    dd -1, 72
    db `procedure SetGUIElementButtonStyle(index: Integer; const astyle: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementButtonStyle(index: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIElementButtonStyle(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[259], VA 0066D254..0066D297
    dd -1, 58
    db ` function GetGUIElementButtonStyle(index: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementChecked(index: Integer; const avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[260], VA 0066D298..0066D2E6
    dd -1, 69
    db `procedure SetGUIElementChecked(index: Integer; const avalue: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementChecked(index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[261], VA 0066D2E8..0066D328
    dd -1, 55
    db ` function GetGUIElementChecked(index: Integer): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[262], VA 0066D328..0066D37C
    dd -1, 75
    db `procedure SetGUIElementCurrentProperty(index: Integer; const sprop: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[263], VA 0066D37C..0066D460
    dd -1, 219
    db `procedure SetGUIElementVisibleProperties(index: Integer; const visprop, matname: String; const xoffset, yoffset, textxoffset, textyoffset, cursorind: Integer; const textcolorr, textcolorg, textcolorb, textcolora: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[264], VA 0066D460..0066D4D8
    dd -1, 111
    db `procedure SetGUIScrollButtonSource(index: Integer; buttonid: Integer; const source: String; autoalign: Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[265], VA 0066D4D8..0066D51F
    dd -1, 62
    db `procedure SetGUIScrollBarPosition(index: Integer; apos: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIScrollBarPosition(index: Integer): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[266], VA 0066D520..0066D561
    dd -1, 56
    db ` function GetGUIScrollBarPosition(index: Integer): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[267], VA 0066D564..0066D5B4
    dd -1, 71
    db `procedure SetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[268], VA 0066D5B4..0066D5FC
    dd -1, 63
    db ` function GetGUIScrollBarAutoScrollSpeed(index: Integer): Float`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[269], VA 0066D5FC..0066D63C
    dd -1, 55
    db ` function GetGUIElementVScroll(index: Integer): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[270], VA 0066D63C..0066D67C
    dd -1, 55
    db ` function GetGUIElementHScroll(index: Integer): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[271], VA 0066D67C..0066D6C7
    dd -1, 66
    db `procedure SetGUIElementAllowScroll(index: Integer; allow: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementAllowScroll(index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[272], VA 0066D6C8..0066D70C
    dd -1, 59
    db ` function GetGUIElementAllowScroll(index: Integer): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[273], VA 0066D70C..0066D754
    dd -1, 63
    db `procedure SetGUIScrollEnabled(index: Integer; enabled: Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[274], VA 0066D754..0066D793
    dd -1, 54
    db ` function GetGUIScrollEnabled(index: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementName(index: Integer; const name: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[275], VA 0066D794..0066D7DC
    dd -1, 63
    db `procedure SetGUIElementName(index: Integer; const name: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[276], VA 0066D7DC..0066D81E
    dd -1, 57
    db `procedure SetGUIElementZOrder(index: Integer; z: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementZOrder(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[277], VA 0066D820..0066D85F
    dd -1, 54
    db ` function GetGUIElementZOrder(index: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementScrollButtonIndex(wndindex: Integer; buttonid: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[278], VA 0066D860..0066D8C0
    dd -1, 87
    db ` function GetGUIElementScrollButtonIndex(wndindex: Integer; buttonid: Integer): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[279], VA 0066D8C0..0066D8F9
    dd -1, 48
    db `procedure GUIElementBringToFront(index: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIElementSendToBack(index: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIElementSendToBack(index: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[280], VA 0066D8FC..0066D933
    dd -1, 46
    db `procedure GUIElementSendToBack(index: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIScrollWindowScrollerVisible(index: Integer; byhoriz: Boolean): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[281], VA 0066D934..0066D993
    dd -1, 86
    db ` function GetGUIScrollWindowScrollerVisible(index: Integer; byhoriz: Boolean): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIElementFadeStarted(index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[282], VA 0066D994..0066D9D8
    dd -1, 59
    db ` function GetGUIElementFadeStarted(index: Integer): Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[283], VA 0066D9D8..0066DA0E
    dd -1, 45
    db `procedure SetGUICameraControl(index: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGUIPreviousMouseCoord(var ax, ay: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[284], VA 0066DA10..0066DA50
    dd -1, 55
    db `procedure GetGUIPreviousMouseCoord(var ax, ay: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[285], VA 0066DA50..0066DA8F
    dd -1, 54
    db `procedure GetGUICurrentMouseCoord(var ax, ay: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetCurrentMouseWorldCoord(var arayx, arayy, arayz: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[286], VA 0066DA90..0066DADC
    dd -1, 67
    db `procedure GetCurrentMouseWorldCoord(var arayx, arayy, arayz: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[287], VA 0066DADC..0066DB0E
    dd -1, 41
    db ` function GetGUIElementUnderMouse:Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIMinimapUnderMouse:Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[288], VA 0066DB10..0066DB42
    dd -1, 41
    db ` function GetGUIMinimapUnderMouse:Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementFocusedHandle(aindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[289], VA 0066DB44..0066DB82
    dd -1, 53
    db `procedure SetGUIElementFocusedHandle(aindex: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIElementFocusedByHandle(aindex: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[290], VA 0066DB84..0066DBCD
    dd -1, 64
    db ` function GetGUIElementFocusedByHandle(aindex: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIFocusedElementHandle: Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIFocusedElementHandle: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[291], VA 0066DBD0..0066DC06
    dd -1, 45
    db ` function GetGUIFocusedElementHandle: Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIInvalidateChildrenPositions(aindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[292], VA 0066DC08..0066DC4A
    dd -1, 57
    db `procedure GUIInvalidateChildrenPositions(aindex: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIInvalidateParentPositions(aindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[293], VA 0066DC4C..0066DC8C
    dd -1, 55
    db `procedure GUIInvalidateParentPositions(aindex: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[294], VA 0066DC8C..0066DCF5
    dd -1, 96
    db `procedure SetGUIElementBackgroundMaterial(aindex: Integer; side: Integer; const matname: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[295], VA 0066DCF8..0066DD4E
    dd -1, 77
    db `procedure SetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIElementBackgroundCornerOffset(aindex: Integer; offset: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[296], VA 0066DD50..0066DDA8
    dd -1, 79
    db `procedure SetGUIElementBackgroundCornerOffset(aindex: Integer; offset: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[297], VA 0066DDA8..0066DE1F
    dd -1, 110
    db `procedure SetGUIElementBackgroundTextureOffset(aindex: Integer; left, right, top, bottom, tilex, tiley: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GetGUIElementBackgroundTextureOffset(aindex: Integer; var left, right, top, bottom, tilex, tiley: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[298], VA 0066DE20..0066DE9B
    dd -1, 114
    db `procedure GetGUIElementBackgroundTextureOffset(aindex: Integer; var left, right, top, bottom, tilex, tiley: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerMatName(const matname:String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[299], VA 0066DE9C..0066DEE1
    dd -1, 60
    db `procedure GUISetGroupDataViewerMatName(const matname:String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerBlinked(avalue:boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerBlinked(avalue:boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[300], VA 0066DEE4..0066DF23
    dd -1, 54
    db `procedure GUISetGroupDataViewerBlinked(avalue:boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerBlinkingCount(avalue:integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[301], VA 0066DF24..0066DF69
    dd -1, 60
    db `procedure GUISetGroupDataViewerBlinkingCount(avalue:integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerBlinkingFreq(avalue:Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerBlinkingFreq(avalue:Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[302], VA 0066DF6C..0066DFAE
    dd -1, 57
    db `procedure GUISetGroupDataViewerBlinkingFreq(avalue:Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerFade(avalue:boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[303], VA 0066DFB0..0066DFEC
    dd -1, 51
    db `procedure GUISetGroupDataViewerFade(avalue:boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[304], VA 0066DFEC..0066E02D
    dd -1, 56
    db `procedure GUISetGroupDataViewerFadeCount(avalue:integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerFadeFreq(avalue:Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerFadeFreq(avalue:Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[305], VA 0066E030..0066E06E
    dd -1, 53
    db `procedure GUISetGroupDataViewerFadeFreq(avalue:Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerSize(avalue:Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[306], VA 0066E070..0066E0AA
    dd -1, 49
    db `procedure GUISetGroupDataViewerSize(avalue:Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerMinDistance(avalue:Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[307], VA 0066E0AC..0066E0ED
    dd -1, 56
    db `procedure GUISetGroupDataViewerMinDistance(avalue:Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerMidDistance(avalue:Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerMidDistance(avalue:Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[308], VA 0066E0F0..0066E131
    dd -1, 56
    db `procedure GUISetGroupDataViewerMidDistance(avalue:Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerMaxDistance(avalue:Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerMaxDistance(avalue:Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[309], VA 0066E134..0066E175
    dd -1, 56
    db `procedure GUISetGroupDataViewerMaxDistance(avalue:Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerAutoDestroy(avalue:Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUISetGroupDataViewerAutoDestroy(avalue:Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[310], VA 0066E178..0066E1BB
    dd -1, 58
    db `procedure GUISetGroupDataViewerAutoDestroy(avalue:Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUIAddGroupDataViewer(agrhandle:integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[311], VA 0066E1BC..0066E1F7
    dd -1, 50
    db `procedure GUIAddGroupDataViewer(agrhandle:integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUIDeleteGroupDataViewer(agrhandle:integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[312], VA 0066E1F8..0066E236
    dd -1, 53
    db `procedure GUIDeleteGroupDataViewer(agrhandle:integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GUIGetGroupDataViewerExist(agrhandle:integer):Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[313], VA 0066E238..0066E280
    dd -1, 63
    db ` function GUIGetGroupDataViewerExist(agrhandle:integer):Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[314], VA 0066E280..0066E2AC
    dd -1, 35
    db `procedure GUIClearGroupDataViewer()`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[315], VA 0066E2AC..0066E2DA
    dd -1, 37
    db `procedure GUIFullClearGroupDataViewer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIAddGroupDataViewerFixed(agrhandle:integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[316], VA 0066E2DC..0066E31C
    dd -1, 55
    db `procedure GUIAddGroupDataViewerFixed(agrhandle:integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[317], VA 0066E31C..0066E35F
    dd -1, 58
    db `procedure GUIDeleteGroupDataViewerFixed(agrhandle:integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GUIGetGroupDataViewerFixedExist(agrhandle:integer):Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[318], VA 0066E360..0066E3AD
    dd -1, 68
    db ` function GUIGetGroupDataViewerFixedExist(agrhandle:integer):Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIClearGroupDataViewerFixed (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIClearGroupDataViewerFixed (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[319], VA 0066E3B0..0066E3DF
    dd -1, 38
    db `procedure GUIClearGroupDataViewerFixed`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUIAddGroupDataViewerZone(agrhandle:integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[320], VA 0066E3E0..0066E41F
    dd -1, 54
    db `procedure GUIAddGroupDataViewerZone(agrhandle:integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUIDeleteGroupDataViewerZone(agrhandle:integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[321], VA 0066E420..0066E462
    dd -1, 57
    db `procedure GUIDeleteGroupDataViewerZone(agrhandle:integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GUIGetGroupDataViewerZoneExist(agrhandle:integer):Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[322], VA 0066E464..0066E4B0
    dd -1, 67
    db ` function GUIGetGroupDataViewerZoneExist(agrhandle:integer):Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[323], VA 0066E4B0..0066E4DF
    dd -1, 38
    db `procedure GUIClearGroupDataViewerZones`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle:integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[324], VA 0066E4E0..0066E539
    dd -1, 80
    db `procedure GUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle:integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIClearAllPlayersGroupDataViewerSelection (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIClearAllPlayersGroupDataViewerSelection (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[325], VA 0066E53C..0066E579
    dd -1, 52
    db `procedure GUIClearAllPlayersGroupDataViewerSelection`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIClearGroupDataViewerCurrentSelection (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIClearGroupDataViewerCurrentSelection (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[326], VA 0066E57C..0066E5B6
    dd -1, 49
    db `procedure GUIClearGroupDataViewerCurrentSelection`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIAddGroupDataViewerCurrentSelection(agrhandle:integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[327], VA 0066E5B8..0066E603
    dd -1, 66
    db `procedure GUIAddGroupDataViewerCurrentSelection(agrhandle:integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUIDeleteGroupDataViewerCurrentSelection(agrhandle:integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[328], VA 0066E604..0066E652
    dd -1, 69
    db `procedure GUIDeleteGroupDataViewerCurrentSelection(agrhandle:integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GUIGetGroupDataViewerCurrentSelectionExist(agrhandle:integer):Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[329], VA 0066E654..0066E6AC
    dd -1, 79
    db ` function GUIGetGroupDataViewerCurrentSelectionExist(agrhandle:integer):Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[330], VA 0066E6AC..0066E6F0
    dd -1, 59
    db `procedure GUICurrentGroupDataViewerSelectionApplyProperties`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[331], VA 0066E6F0..0066E740
    dd -1, 71
    db `procedure GUISetGroupDataViewerCurrentSelectionEnabled(avalue: Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[332], VA 0066E740..0066E7A3
    dd -1, 90
    db `procedure GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled: boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUICurrentGroupDataViewerSelectionBorderColorInside(r: Float; g: Float; b: Float; a: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[333], VA 0066E7A4..0066E812
    dd -1, 101
    db `procedure GUICurrentGroupDataViewerSelectionBorderColorInside(r: Float; g: Float; b: Float; a: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUICurrentGroupDataViewerSelectionBorderColorOutside(r: Float; g: Float; b: Float; a: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[334], VA 0066E814..0066E883
    dd -1, 102
    db `procedure GUICurrentGroupDataViewerSelectionBorderColorOutside(r: Float; g: Float; b: Float; a: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUICurrentGroupDataViewerSelectionBorderSize(asize: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[335], VA 0066E884..0066E8D1
    dd -1, 68
    db `procedure GUICurrentGroupDataViewerSelectionBorderSize(asize: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[336], VA 0066E8D4..0066E925
    dd -1, 72
    db `procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[337], VA 0066E928..0066E983
    dd -1, 82
    db `procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[338], VA 0066E984..0066E9E9
    dd -1, 92
    db `procedure GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled: boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled: boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[339], VA 0066E9EC..0066EA4B
    dd -1, 86
    db `procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled: boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[340], VA 0066EA4C..0066EAA3
    dd -1, 78
    db `procedure GUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIListBoxWideMode(index: Integer; amode: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[341], VA 0066EAA4..0066EAEC
    dd -1, 63
    db `procedure SetGUIListBoxWideMode(index: Integer; amode: Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[342], VA 0066EAEC..0066EB2D
    dd -1, 56
    db ` function GetGUIListBoxWideMode(index: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[343], VA 0066EB30..0066EB8D
    dd -1, 84
    db `procedure SetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[344], VA 0066EB90..0066EBED
    dd -1, 84
    db `procedure SetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[345], VA 0066EBF0..0066EC4F
    dd -1, 86
    db `procedure SetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial: String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIListBoxMouseTrackFontColor(index: Integer; r: Float; g: Float; b: Float; a: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[346], VA 0066EC50..0066ECBB
    dd -1, 98
    db `procedure SetGUIListBoxMouseTrackFontColor(index: Integer; r: Float; g: Float; b: Float; a: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIListBoxItemsCount(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[347], VA 0066ECBC..0066ECFF
    dd -1, 58
    db ` function GetGUIListBoxItemsCount(index: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUIListBoxClear(index: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[348], VA 0066ED00..0066ED32
    dd -1, 41
    db `procedure GUIListBoxClear(index: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIListBoxClearSilent(index: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[349], VA 0066ED34..0066ED6C
    dd -1, 47
    db `procedure GUIListBoxClearSilent(index: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[350], VA 0066ED6C..0066EDC5
    dd -1, 80
    db `procedure GUIListBoxAddItem(index: Integer; const avalue: String; atag: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIListBoxAddWideItem(index: Integer; arg: Integer; atag: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIListBoxAddWideItem(index: Integer; arg: Integer; atag: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[351], VA 0066EDC8..0066EE1D
    dd -1, 76
    db `procedure GUIListBoxAddWideItem(index: Integer; arg: Integer; atag: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIListBoxInsertItem(index: Integer; aitemindex: Integer; const avalue: String; atag: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIListBoxInsertItem(index: Integer; aitemindex: Integer; const avalue: String; atag: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[352], VA 0066EE20..0066EE91
    dd -1, 104
    db `procedure GUIListBoxInsertItem(index: Integer; aitemindex: Integer; const avalue: String; atag: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIListBoxInsertWideItem(index: Integer; aitemindex: Integer; arg: Integer; atag: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIListBoxInsertWideItem(index: Integer; aitemindex: Integer; arg: Integer; atag: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[353], VA 0066EE94..0066EF01
    dd -1, 100
    db `procedure GUIListBoxInsertWideItem(index: Integer; aitemindex: Integer; arg: Integer; atag: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIListBoxDeleteItem(index: Integer; aitemindex: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIListBoxDeleteItem(index: Integer; aitemindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[354], VA 0066EF04..0066EF50
    dd -1, 67
    db `procedure GUIListBoxDeleteItem(index: Integer; aitemindex: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[355], VA 0066EF50..0066EFA2
    dd -1, 73
    db `procedure GUIListBoxDeleteItemSilent(index: Integer; aitemindex: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIListBoxItemValue(index: Integer; aitemindex: Integer; const aitemvalue: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[356], VA 0066EFA4..0066F00C
    dd -1, 95
    db `procedure SetGUIListBoxItemValue(index: Integer; aitemindex: Integer; const aitemvalue: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[357], VA 0066F00C..0066F06C
    dd -1, 87
    db `procedure SetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[358], VA 0066F06C..0066F0C2
    dd -1, 77
    db ` function GetGUIListBoxItemValue(index: Integer; aitemindex: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[359], VA 0066F0C4..0066F124
    dd -1, 87
    db `procedure GetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[360], VA 0066F124..0066F183
    dd -1, 86
    db `procedure SetGUIListBoxItemTag(index: Integer; aitemindex: Integer; aitemtag: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIListBoxItemTag(index: Integer; aitemindex: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[361], VA 0066F184..0066F1D9
    dd -1, 76
    db ` function GetGUIListBoxItemTag(index: Integer; aitemindex: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIListBoxTopIndex(index: Integer; aitemindex: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIListBoxTopIndex(index: Integer; aitemindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[362], VA 0066F1DC..0066F229
    dd -1, 68
    db `procedure SetGUIListBoxTopIndex(index: Integer; aitemindex: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIListBoxTopIndex(index: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIListBoxTopIndex(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[363], VA 0066F22C..0066F26D
    dd -1, 56
    db ` function GetGUIListBoxTopIndex(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIListBoxItemIndex(index: Integer; aitemindex: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIListBoxItemIndex(index: Integer; aitemindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[364], VA 0066F270..0066F2BE
    dd -1, 69
    db `procedure SetGUIListBoxItemIndex(index: Integer; aitemindex: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIListBoxItemIndexSilent(index: Integer; aitemindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[365], VA 0066F2C0..0066F314
    dd -1, 75
    db `procedure SetGUIListBoxItemIndexSilent(index: Integer; aitemindex: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[366], VA 0066F314..0066F356
    dd -1, 57
    db ` function GetGUIListBoxItemIndex(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIListBoxItemIndexOfValue(index: Integer; const avalue: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[367], VA 0066F358..0066F3B7
    dd -1, 86
    db ` function GetGUIListBoxItemIndexOfValue(index: Integer; const avalue: String): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIListBoxItemIndexOfWideValue(index: Integer; arg: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[368], VA 0066F3B8..0066F413
    dd -1, 82
    db ` function GetGUIListBoxItemIndexOfWideValue(index: Integer; arg: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIListBoxItemIndexOfTag(index: Integer; atag: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[369], VA 0066F414..0066F46A
    dd -1, 77
    db ` function GetGUIListBoxItemIndexOfTag(index: Integer; atag: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIListBoxRowHeight(index: Integer; arowheight: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[370], VA 0066F46C..0066F4BA
    dd -1, 69
    db `procedure SetGUIListBoxRowHeight(index: Integer; arowheight: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIListBoxRowHeight(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[371], VA 0066F4BC..0066F4FE
    dd -1, 57
    db ` function GetGUIListBoxRowHeight(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIListBoxVisibleRows(index: Integer; avisiblerows: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[372], VA 0066F500..0066F552
    dd -1, 73
    db `procedure SetGUIListBoxVisibleRows(index: Integer; avisiblerows: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIListBoxVisibleRows(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[373], VA 0066F554..0066F598
    dd -1, 59
    db ` function GetGUIListBoxVisibleRows(index: Integer): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[374], VA 0066F598..0066F5E3
    dd -1, 66
    db `procedure SetGUIListBoxMouseTrack(index: Integer; atrack: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIComboBoxListBoxHandle(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[375], VA 0066F5E4..0066F62B
    dd -1, 62
    db ` function GetGUIComboBoxListBoxHandle(index: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIListBoxComboBoxHandle(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[376], VA 0066F62C..0066F673
    dd -1, 62
    db ` function GetGUIListBoxComboBoxHandle(index: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIListBoxScrollerHandle(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[377], VA 0066F674..0066F6BB
    dd -1, 62
    db ` function GetGUIListBoxScrollerHandle(index: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIComboBoxDropDown(index: Integer; adropdown: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[378], VA 0066F6BC..0066F709
    dd -1, 68
    db `procedure SetGUIComboBoxDropDown(index: Integer; adropdown: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIComboBoxDropDown(index: Integer): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIComboBoxDropDown(index: Integer): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[379], VA 0066F70C..0066F74E
    dd -1, 57
    db ` function GetGUIComboBoxDropDown(index: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIComboBoxCurrent: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[380], VA 0066F750..0066F781
    dd -1, 40
    db ` function GetGUIComboBoxCurrent: Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIListBoxItemsFromActiveParser(index: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIListBoxItemsFromActiveParser(index: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[381], VA 0066F784..0066F7C9
    dd -1, 60
    db `procedure SetGUIListBoxItemsFromActiveParser(index: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGUIListBoxItemsToActiveParser(index: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GetGUIListBoxItemsToActiveParser(index: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[382], VA 0066F7CC..0066F80F
    dd -1, 58
    db `procedure GetGUIListBoxItemsToActiveParser(index: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIListBoxTabsCount(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[383], VA 0066F810..0066F852
    dd -1, 57
    db ` function GetGUIListBoxTabsCount(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GetGUIListBoxTabProperty(index: Integer; atabindex: Integer; var cr, cb, cg, ca: Float; var width: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[384], VA 0066F854..0066F8D2
    dd -1, 117
    db `procedure GetGUIListBoxTabProperty(index: Integer; atabindex: Integer; var cr, cb, cg, ca: Float; var width: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure AddGUIListBoxTabProperty(index: Integer; cr, cb, cg, ca: Float; width: Integer; const atabstyle: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[385], VA 0066F8D4..0066F94F
    dd -1, 114
    db `procedure AddGUIListBoxTabProperty(index: Integer; cr, cb, cg, ca: Float; width: Integer; const atabstyle: String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure DeleteGUIListBoxTab(index: Integer; atabindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[386], VA 0066F950..0066F99A
    dd -1, 65
    db `procedure DeleteGUIListBoxTab(index: Integer; atabindex: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIPageControlAddNewPage(aindex: Integer; const sname: String; atag: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[387], VA 0066F99C..0066FA08
    dd -1, 99
    db ` function GetGUIPageControlAddNewPage(aindex: Integer; const sname: String; atag: Integer): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[388], VA 0066FA08..0066FA59
    dd -1, 72
    db `procedure GUIPageControlRemovePage(aindex: Integer; const sname: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIPageControlActivePage(aindex: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIPageControlActivePage(aindex: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[389], VA 0066FA5C..0066FAA4
    dd -1, 63
    db ` function GetGUIPageControlActivePage(aindex: Integer): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[390], VA 0066FAA4..0066FB02
    dd -1, 85
    db `procedure SetGUIPageControlActivePageByName(aindex: Integer; const spagename: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIPageControlActivePage(aindex: Integer; apageindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[391], VA 0066FB04..0066FB58
    dd -1, 75
    db `procedure SetGUIPageControlActivePage(aindex: Integer; apageindex: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[392], VA 0066FB58..0066FB8F
    dd -1, 46
    db `procedure SetGUIGroupHUDReset(aindex: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDAutoDestroy(aindex: Integer; avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[393], VA 0066FB90..0066FBDE
    dd -1, 69
    db `procedure SetGUIGroupHUDAutoDestroy(aindex: Integer; avalue: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDMinDistance(aindex: Integer; avalue: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[394], VA 0066FBE0..0066FC2C
    dd -1, 67
    db `procedure SetGUIGroupHUDMinDistance(aindex: Integer; avalue: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[395], VA 0066FC2C..0066FC78
    dd -1, 67
    db `procedure SetGUIGroupHUDMidDistance(aindex: Integer; avalue: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[396], VA 0066FC78..0066FCC4
    dd -1, 67
    db `procedure SetGUIGroupHUDMaxDistance(aindex: Integer; avalue: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[397], VA 0066FCC4..0066FD15
    dd -1, 72
    db `procedure SetGUIGroupHUDMaxScaleDistance(aindex: Integer; avalue: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[398], VA 0066FD18..0066FD69
    dd -1, 72
    db `procedure SetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDMinScale(aindex: Integer; avalue: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDMinScale(aindex: Integer; avalue: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[399], VA 0066FD6C..0066FDB5
    dd -1, 64
    db `procedure SetGUIGroupHUDMinScale(aindex: Integer; avalue: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDMaxScale(aindex: Integer; avalue: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDMaxScale(aindex: Integer; avalue: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[400], VA 0066FDB8..0066FE01
    dd -1, 64
    db `procedure SetGUIGroupHUDMaxScale(aindex: Integer; avalue: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDAlwaysShow (aindex: Integer; avalue: Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDAlwaysShow (aindex: Integer; avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[401], VA 0066FE04..0066FE52
    dd -1, 69
    db `procedure SetGUIGroupHUDAlwaysShow (aindex: Integer; avalue: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[402], VA 0066FE54..0066FEA2
    dd -1, 69
    db `procedure SetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup: Integer):Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[403], VA 0066FEA4..0066FF04
    dd -1, 87
    db ` function GetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup: Integer):Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[404], VA 0066FF04..0066FF5E
    dd -1, 81
    db ` function GUIGroupHUDCollectionAddGroup(aindex: Integer; agroup: Integer):Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[405], VA 0066FF60..0066FFB5
    dd -1, 76
    db `procedure GUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[406], VA 0066FFB8..0067000F
    dd -1, 78
    db `procedure GUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUIGroupHUDCollectionClear(aindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[407], VA 00670010..0067004E
    dd -1, 53
    db `procedure GUIGroupHUDCollectionClear(aindex: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIGroupHUDCollectionItemByGameObject(aindex: Integer; agameobject: Integer):Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[408], VA 00670050..006700BA
    dd -1, 97
    db ` function GetGUIGroupHUDCollectionItemByGameObject(aindex: Integer; agameobject: Integer):Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function GUIGroupHUDCollectionAddGameObject(aindex: Integer; agameobject: Integer):Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[409], VA 006700BC..00670120
    dd -1, 91
    db ` function GUIGroupHUDCollectionAddGameObject(aindex: Integer; agameobject: Integer):Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[410], VA 00670120..0067017F
    dd -1, 86
    db `procedure GUIGroupHUDCollectionDeleteGameObject(aindex: Integer; agameobject: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[411], VA 00670180..006701CA
    dd -1, 65
    db `procedure SetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIGroupHUDRestrictLinesClear(aindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[412], VA 006701CC..0067020D
    dd -1, 56
    db `procedure GUIGroupHUDRestrictLinesClear(aindex: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[413], VA 00670210..0067026C
    dd -1, 83
    db `procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[414], VA 0067026C..006702C5
    dd -1, 80
    db `procedure SetGUIGroupHUDRestrictLinesAddTop(aindex: Integer; x1, x2, y: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[415], VA 006702C8..00670322
    dd -1, 81
    db `procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[416], VA 00670324..0067037F
    dd -1, 82
    db `procedure SetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function  GetGUIDeltaTime:Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[417], VA 00670380..006703A8
    dd -1, 31
    db `function  GetGUIDeltaTime:Float`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[418], VA 006703A8..006703DC
    dd -1, 43
    db `procedure CreateSnapShot(ashowgui: Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[419], VA 006703DC..00670445
    dd -1, 96
    db `procedure CreateSnapShotExt(const showgui: Boolean; const filename: String; const w, h: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetLastCreateSnapShotFileName: String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetLastCreateSnapShotFileName: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[420], VA 00670448..00670480
    dd -1, 47
    db ` function GetLastCreateSnapShotFileName: String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[421], VA 00670480..006704E6
    dd -1, 93
    db ` function LoadMapSnapShotToMaterial(const smapfile: String; const smaterial: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function LoadImageToMaterial(const simagefile: String; const smaterial: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[422], VA 006704E8..0067054A
    dd -1, 89
    db ` function LoadImageToMaterial(const simagefile: String; const smaterial: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SetMinimapTextureToMaterial(const material: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[423], VA 0067054C..0067059B
    dd -1, 70
    db ` function SetMinimapTextureToMaterial(const material: String): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SetGUIPlayerByHandle(plhandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[424], VA 0067059C..006705D6
    dd -1, 49
    db `procedure SetGUIPlayerByHandle(plhandle: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure NeedRestartGUI (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[425], VA 006705D8..006705F9
    dd -1, 24
    db `procedure NeedRestartGUI`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetStateOnCameraRotate(const state: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SetStateOnCameraRotate(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[426], VA 006705FC..0067063A
    dd -1, 53
    db `procedure SetStateOnCameraRotate(const state: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SetStateOnCameraDistance(const state: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[427], VA 0067063C..0067067C
    dd -1, 55
    db `procedure SetStateOnCameraDistance(const state: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[428], VA 0067067C..006706BD
    dd -1, 56
    db `procedure GUIAddPlayerDataViewerZone(cplhandle: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIAddPlayerWithColorDataViewerZone(cplhandle: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float) (script-declaration-storage-2026112
    db C3AlignZero27 ; zero alignment before procedure GUIAddPlayerWithColorDataViewerZone(cplhandle: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float) (script-declaration-storage-2026112
; Script API declaration C3ScriptRuntime.RegisterGUI[429], VA 006706C0..00670745
    dd -1, 124
    db `procedure GUIAddPlayerWithColorDataViewerZone(cplhandle: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIDeletePlayerDataViewerZone(cplhandle: Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIDeletePlayerDataViewerZone(cplhandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[430], VA 00670748..0067078C
    dd -1, 59
    db `procedure GUIDeletePlayerDataViewerZone(cplhandle: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[431], VA 0067078C..006707DB
    dd -1, 70
    db ` function GUIGetPlayerDataViewerZoneExist(cplhandle: Integer): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUIClearPlayerDataViewerZones (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[432], VA 006707DC..0067080C
    dd -1, 39
    db `procedure GUIClearPlayerDataViewerZones`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[433], VA 0067080C..00670844
    dd -1, 47
    db `procedure GUIBuildRestrictPlayerDataViewerZones`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[434], VA 00670844..00670874
    dd -1, 39
    db ` function GUIAddDataViewerZone: Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[435], VA 00670874..006708E4
    dd -1, 103
    db ` function GUIAddDataViewerZoneColor(cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[436], VA 006708E4..0067095C
    dd -1, 111
    db `procedure GUISetDataViewerZoneColor(cindex: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[437], VA 0067095C..006709DB
    dd -1, 118
    db ` function GUIAddDataViewerZoneColorExt(csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUISetDataViewerZoneColorExt(cindex: Integer; csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float) (script-declaration-storage-20261
; Script API declaration C3ScriptRuntime.RegisterGUI[438], VA 006709DC..00670A63
    dd -1, 126
    db `procedure GUISetDataViewerZoneColorExt(cindex: Integer; csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUIDeleteDataViewerZone(cindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[439], VA 00670A64..00670A9F
    dd -1, 50
    db `procedure GUIDeleteDataViewerZone(cindex: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function GUIGetDataViewerZoneCount: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[440], VA 00670AA0..00670AD5
    dd -1, 44
    db ` function GUIGetDataViewerZoneCount: Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIClearDataViewerZones (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUIClearDataViewerZones (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[441], VA 00670AD8..00670B02
    dd -1, 33
    db `procedure GUIClearDataViewerZones`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUIDataViewerZonePointListClear(cindex: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[442], VA 00670B04..00670B47
    dd -1, 58
    db `procedure GUIDataViewerZonePointListClear(cindex: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure GUIDataViewerZonePointListAdd(cindex: Integer; x, y, z: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[443], VA 00670B48..00670B99
    dd -1, 72
    db `procedure GUIDataViewerZonePointListAdd(cindex: Integer; x, y, z: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure GUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Float) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure GUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[444], VA 00670B9C..00670BF9
    dd -1, 84
    db `procedure GUISetupDataViewerZone(raycastenabled: Boolean; size, offset, step: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIEventStateOnCreateGUI: String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIEventStateOnCreateGUI: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[445], VA 00670BFC..00670C32
    dd -1, 45
    db ` function GetGUIEventStateOnCreateGUI: String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIEventStateOnDestroyGUI: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[446], VA 00670C34..00670C6B
    dd -1, 46
    db ` function GetGUIEventStateOnDestroyGUI: String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIEventStateOnUpdateGUI: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[447], VA 00670C6C..00670CA2
    dd -1, 45
    db ` function GetGUIEventStateOnUpdateGUI: String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIEventStateOnPressGUI: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[448], VA 00670CA4..00670CD9
    dd -1, 44
    db ` function GetGUIEventStateOnPressGUI: String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIEventStateOnUnPressGUI: String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIEventStateOnUnPressGUI: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[449], VA 00670CDC..00670D13
    dd -1, 46
    db ` function GetGUIEventStateOnUnPressGUI: String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIEventStateOnClickGUI: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[450], VA 00670D14..00670D49
    dd -1, 44
    db ` function GetGUIEventStateOnClickGUI: String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIEventStateOnMouseEnterGUI: String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIEventStateOnMouseEnterGUI: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[451], VA 00670D4C..00670D86
    dd -1, 49
    db ` function GetGUIEventStateOnMouseEnterGUI: String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIEventStateOnMouseLeaveGUI: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[452], VA 00670D88..00670DC2
    dd -1, 49
    db ` function GetGUIEventStateOnMouseLeaveGUI: String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIEventStateOnMouseMove: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[453], VA 00670DC4..00670DFA
    dd -1, 45
    db ` function GetGUIEventStateOnMouseMove: String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIEventStateOnMouseDown: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[454], VA 00670DFC..00670E32
    dd -1, 45
    db ` function GetGUIEventStateOnMouseDown: String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIEventStateOnMouseUp: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[455], VA 00670E34..00670E68
    dd -1, 43
    db ` function GetGUIEventStateOnMouseUp: String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[456], VA 00670E68..00670E9C
    dd -1, 43
    db ` function GetGUIEventStateOnHintGUI: String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterGUI[457], VA 00670E9C..00670ED9
    dd -1, 52
    db ` function GetGUIEventStateOnProcessSelection: String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIEventStateOnBeginSelection: String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIEventStateOnBeginSelection: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[458], VA 00670EDC..00670F17
    dd -1, 50
    db ` function GetGUIEventStateOnBeginSelection: String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIEventStateOnEndSelection: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[459], VA 00670F18..00670F51
    dd -1, 48
    db ` function GetGUIEventStateOnEndSelection: String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIEventStateOnCameraRotate: String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIEventStateOnCameraRotate: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[460], VA 00670F54..00670F8D
    dd -1, 48
    db ` function GetGUIEventStateOnCameraRotate: String`
    db 0
    dw C3AlignZero27 ; zero alignment before function GetGUIEventStateOnCameraDistance: String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function GetGUIEventStateOnCameraDistance: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[461], VA 00670F90..00670FCB
    dd -1, 50
    db ` function GetGUIEventStateOnCameraDistance: String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIEventStateOnCmdExecute: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[462], VA 00670FCC..00671003
    dd -1, 46
    db ` function GetGUIEventStateOnCmdExecute: String`
    db 0
    db C3AlignZero27 ; zero alignment before function GetGUIEventStateOnBeforeCmdExecute: String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterGUI[463], VA 00671004..0067101D
    dd -1, 52
    db ` function GetGUIE`
