C3AlignZero30 equ 0x0
; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x00621019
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
c3_at 0x0, 3, push dword fs:[eax] ; VA=00621019
c3_at 0x3, 3, mov dword fs:[eax], esp ; VA=0062101C
c3_at 0x6, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0062101F
c3_at 0x8, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00621021
c3_at 0xa, 6, je near 0x621145 ; VA=00621023
c3_at 0x10, 6, lea edx, [dword ebp - 0x104] ; VA=00621029
c3_at 0x16, 2, mov eax, dword [edi] ; VA=0062102F
c3_at 0x18, 5, call near 0x4044c4 ; VA=00621031
c3_at 0x1d, 6, lea edx, [dword ebp - 0x104] ; VA=00621036
c3_at 0x23, 3, lea eax, [byte ebp - 4] ; VA=0062103C
c3_at 0x26, 5, call near 0x405664 ; VA=0062103F
c3_at 0x2b, 3, mov ecx, dword [byte ebp - 4] ; VA=00621044
c3_at 0x2e, 5, mov edx, strict dword 0x621174 ; VA=00621047
c3_at 0x33, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062104C
c3_at 0x35, 5, call near 0x8971c4 ; VA=0062104E
c3_at 0x3a, 3, mov ecx, dword [byte edi + 8] ; VA=00621053
c3_at 0x3d, 5, mov edx, strict dword 0x621188 ; VA=00621056
c3_at 0x42, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062105B
c3_at 0x44, 5, call near 0x8971c4 ; VA=0062105D
c3_at 0x49, 3, push dword [byte edi + 0xc] ; VA=00621062
c3_at 0x4c, 5, mov edx, strict dword 0x621198 ; VA=00621065
c3_at 0x51, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062106A
c3_at 0x53, 5, call near 0x89713c ; VA=0062106C
c3_at 0x58, 3, push dword [byte edi + 0x10] ; VA=00621071
c3_at 0x5b, 5, mov edx, strict dword 0x6211a8 ; VA=00621074
c3_at 0x60, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00621079
c3_at 0x62, 5, call near 0x89713c ; VA=0062107B
c3_at 0x67, 3, push dword [byte edi + 0x14] ; VA=00621080
c3_at 0x6a, 5, mov edx, strict dword 0x6211c0 ; VA=00621083
c3_at 0x6f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00621088
c3_at 0x71, 5, call near 0x89713c ; VA=0062108A
c3_at 0x76, 3, mov ecx, dword [byte edi + 0x18] ; VA=0062108F
c3_at 0x79, 5, mov edx, strict dword 0x6211d0 ; VA=00621092
c3_at 0x7e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00621097
c3_at 0x80, 5, call near 0x8970b0 ; VA=00621099
c3_at 0x85, 3, push dword [byte edi + 0x1c] ; VA=0062109E
c3_at 0x88, 5, mov edx, strict dword 0x6211e4 ; VA=006210A1
c3_at 0x8d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006210A6
c3_at 0x8f, 5, call near 0x89713c ; VA=006210A8
c3_at 0x94, 3, push dword [byte edi + 0x20] ; VA=006210AD
c3_at 0x97, 5, mov edx, strict dword 0x6211fc ; VA=006210B0
c3_at 0x9c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006210B5
c3_at 0x9e, 5, call near 0x89713c ; VA=006210B7
c3_at 0xa3, 3, mov ecx, dword [byte edi + 0x24] ; VA=006210BC
c3_at 0xa6, 5, mov edx, strict dword 0x62120c ; VA=006210BF
c3_at 0xab, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006210C4
c3_at 0xad, 5, call near 0x8970b0 ; VA=006210C6
c3_at 0xb2, 3, push dword [byte edi + 0x38] ; VA=006210CB
c3_at 0xb5, 5, mov edx, strict dword 0x62121c ; VA=006210CE
c3_at 0xba, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006210D3
c3_at 0xbc, 5, call near 0x89713c ; VA=006210D5
c3_at 0xc1, 3, push dword [byte edi + 0x3c] ; VA=006210DA
c3_at 0xc4, 5, mov edx, strict dword 0x621238 ; VA=006210DD
c3_at 0xc9, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006210E2
c3_at 0xcb, 5, call near 0x89713c ; VA=006210E4
c3_at 0xd0, 3, push dword [byte edi + 0x40] ; VA=006210E9
c3_at 0xd3, 5, mov edx, strict dword 0x621248 ; VA=006210EC
c3_at 0xd8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006210F1
c3_at 0xda, 5, call near 0x89713c ; VA=006210F3
c3_at 0xdf, 3, push dword [byte edi + 0x44] ; VA=006210F8
c3_at 0xe2, 5, mov edx, strict dword 0x62125c ; VA=006210FB
c3_at 0xe7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00621100
c3_at 0xe9, 5, call near 0x89713c ; VA=00621102
c3_at 0xee, 3, mov cl, byte [byte edi + 0x48] ; VA=00621107
c3_at 0xf1, 5, mov edx, strict dword 0x621274 ; VA=0062110A
c3_at 0xf6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062110F
c3_at 0xf8, 5, call near 0x896e90 ; VA=00621111
c3_at 0xfd, 3, mov cl, byte [byte edi + 0x49] ; VA=00621116
c3_at 0x100, 5, mov edx, strict dword 0x621284 ; VA=00621119
c3_at 0x105, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062111E
c3_at 0x107, 5, call near 0x896e90 ; VA=00621120
c3_at 0x10c, 3, mov cl, byte [byte edi + 0x4a] ; VA=00621125
c3_at 0x10f, 5, mov edx, strict dword 0x621294 ; VA=00621128
c3_at 0x114, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062112D
c3_at 0x116, 5, call near 0x896e90 ; VA=0062112F
c3_at 0x11b, 3, push dword [byte edi + 0x34] ; VA=00621134
c3_at 0x11e, 5, mov edx, strict dword 0x6212ac ; VA=00621137
c3_at 0x123, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062113C
c3_at 0x125, 5, call near 0x89713c ; VA=0062113E
c3_at 0x12a, 2, mov bl, strict byte 1 ; VA=00621143
c3_at 0x12c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00621145
c3_at 0x12e, 1, pop edx ; VA=00621147
c3_at 0x12f, 1, pop ecx ; VA=00621148
c3_at 0x130, 1, pop ecx ; VA=00621149
c3_at 0x131, 3, mov dword fs:[eax], edx ; VA=0062114A
c3_at 0x134, 5, push strict dword 0x621162 ; VA=0062114D
c3_at 0x139, 3, lea eax, [byte ebp - 4] ; VA=00621152
c3_at 0x13c, 5, call near 0x405400 ; VA=00621155
c3_at 0x141, 1, ret ; VA=0062115A
opaque 0x142, 0x22055b, 0x15b
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00620FFC before sub_006212B8
opaque 0x29f, 0x2206b8, 0x3d7
    db C3AlignZero30 ; zero alignment before literal Single 1.0 read by Pascal 0x6212b8+49 (game-template-bodies-146-20261123)
opaque 0x677, 0x220a90, 0x94
c3_at 0x70b, 1, push ebx ; VA=00621724
c3_at 0x70c, 1, push esi ; VA=00621725
c3_at 0x70d, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=00621726
c3_at 0x70f, 2, je short 0x621732 ; VA=00621728
c3_at 0x711, 3, add esp, strict byte -0x10 ; VA=0062172A
c3_at 0x714, 5, call near 0x4048ec ; VA=0062172D
c3_at 0x719, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00621732
c3_at 0x71b, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00621734
c3_at 0x71d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00621736
c3_at 0x71f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00621738
c3_at 0x721, 5, call near 0x4cc518 ; VA=0062173A
c3_at 0x726, 7, mov dword [byte esi + 0xc], strict dword 0x42b40000 ; VA=0062173F
c3_at 0x72d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00621746
c3_at 0x72f, 3, mov dword [byte esi + 0x10], eax ; VA=00621748
c3_at 0x732, 7, mov dword [byte esi + 0x14], strict dword 0x3f800000 ; VA=0062174B
c3_at 0x739, 4, mov byte [byte esi + 0x18], strict byte 1 ; VA=00621752
c3_at 0x73d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00621756
c3_at 0x73f, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=00621758
c3_at 0x741, 2, je short 0x62176b ; VA=0062175A
c3_at 0x743, 5, call near 0x404944 ; VA=0062175C
c3_at 0x748, 7, pop dword fs:[dword 0] ; VA=00621761
c3_at 0x74f, 3, add esp, strict byte 0xc ; VA=00621768
c3_at 0x752, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062176B
c3_at 0x754, 1, pop esi ; VA=0062176D
c3_at 0x755, 1, pop ebx ; VA=0062176E
c3_at 0x756, 1, ret ; VA=0062176F
opaque 0x757, 0x220b70, 0x6c
c3_at 0x7c3, 1, push ebx ; VA=006217DC
c3_at 0x7c4, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=006217DD
c3_at 0x7c6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006217DF
c3_at 0x7c8, 5, mov edx, strict dword 0x6217f8 ; VA=006217E1
c3_at 0x7cd, 5, call near 0x405454 ; VA=006217E6
c3_at 0x7d2, 1, pop ebx ; VA=006217EB
c3_at 0x7d3, 1, ret ; VA=006217EC
opaque 0x7d4, 0x220bed, 0x21
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006217DC before sub_00621810
c3_at 0x7f7, 1, push ebx ; VA=00621810
c3_at 0x7f8, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00621811
c3_at 0x7fa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00621813
c3_at 0x7fc, 5, mov edx, strict dword 0x62182c ; VA=00621815
c3_at 0x801, 5, call near 0x405454 ; VA=0062181A
c3_at 0x806, 1, pop ebx ; VA=0062181F
c3_at 0x807, 1, ret ; VA=00621820
opaque 0x808, 0x220c21, 0x17
c3_at 0x81f, 2, mov al, strict byte 1 ; VA=00621838
c3_at 0x821, 1, ret ; VA=0062183A
opaque 0x822, 0x220c3b, 0x1
c3_at 0x823, 3, mov byte [byte eax + 0x18], dl ; VA=0062183C
c3_at 0x826, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0062183F
c3_at 0x828, 3, mov dword [byte eax + 0x10], edx ; VA=00621841
c3_at 0x82b, 1, ret ; VA=00621844
opaque 0x82c, 0x220c45, 0xd4
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00621880 before sub_0062191C
opaque 0x903, 0x220d1c, 0x6d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062191C before sub_0062198C
opaque 0x973, 0x220d8c, 0xd1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006219C0 before sub_00621A60
opaque 0xa47, 0x220e60, 0x3d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00621A60 before sub_00621AA0
opaque 0xa87, 0x220ea0, 0x311
    dw C3AlignZero30 ; zero alignment before literal Bytes 35c26821a2da0fc90040 read by Pascal 0x621d00+113 (game-template-bodies-100-20261123)
    db C3AlignZero30 ; zero alignment before literal Bytes 35c26821a2da0fc90040 read by Pascal 0x621d00+113 (game-template-bodies-100-20261123)
opaque 0xd9b, 0x2211b4, 0xa
    dw C3AlignZero30 ; zero alignment before literal Single 180.0 read by Pascal 0x621d00+122 (game-template-bodies-100-20261123)
opaque 0xda7, 0x2211c0, 0x3d4
c3_at 0x117b, 1, push ebx ; VA=00622194
c3_at 0x117c, 1, push esi ; VA=00622195
c3_at 0x117d, 3, add esp, strict byte -0x40 ; VA=00622196
c3_at 0x1180, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=00622199
c3_at 0x1182, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062219B
c3_at 0x1184, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062219D
c3_at 0x1186, 3, mov eax, dword [byte ebx + 0xc] ; VA=0062219F
c3_at 0x1189, 5, call near 0x89dd90 ; VA=006221A2
c3_at 0x118e, 2, c3rr 0x8b, edx, esp ; mov edx, esp ; VA=006221A7
c3_at 0x1190, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006221A9
c3_at 0x1192, 5, call near 0x4cc268 ; VA=006221AB
c3_at 0x1197, 2, c3rr 0x8b, edx, esp ; mov edx, esp ; VA=006221B0
c3_at 0x1199, 3, mov eax, dword [byte ebx + 0x10] ; VA=006221B2
c3_at 0x119c, 5, call near 0x4aa38c ; VA=006221B5
c3_at 0x11a1, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=006221BA
c3_at 0x11a8, 3, add esp, strict byte 0x40 ; VA=006221C1
c3_at 0x11ab, 1, pop esi ; VA=006221C4
c3_at 0x11ac, 1, pop ebx ; VA=006221C5
c3_at 0x11ad, 1, ret ; VA=006221C6
opaque 0x11ae, 0x2215c7, 0x1
c3_at 0x11af, 1, push ebx ; VA=006221C8
c3_at 0x11b0, 1, push esi ; VA=006221C9
c3_at 0x11b1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006221CA
c3_at 0x11b3, 3, mov eax, dword [byte ebx + 0xc] ; VA=006221CC
c3_at 0x11b6, 5, call near 0x89df38 ; VA=006221CF
c3_at 0x11bb, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006221D4
c3_at 0x11bd, 3, cmp esi, strict byte -1 ; VA=006221D6
c3_at 0x11c0, 2, je short 0x6221ef ; VA=006221D9
c3_at 0x11c2, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006221DB
c3_at 0x11c4, 3, mov eax, dword [byte ebx + 0xc] ; VA=006221DD
c3_at 0x11c7, 5, call near 0x89de54 ; VA=006221E0
c3_at 0x11cc, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006221E5
c3_at 0x11ce, 3, mov eax, dword [byte ebx + 0x10] ; VA=006221E7
c3_at 0x11d1, 5, call near 0x4a96e8 ; VA=006221EA
c3_at 0x11d6, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=006221EF
c3_at 0x11dd, 1, pop esi ; VA=006221F6
c3_at 0x11de, 1, pop ebx ; VA=006221F7
c3_at 0x11df, 1, ret ; VA=006221F8
opaque 0x11e0, 0x2215f9, 0x3
c3_at 0x11e3, 1, push ebx ; VA=006221FC
c3_at 0x11e4, 1, push esi ; VA=006221FD
c3_at 0x11e5, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=006221FE
c3_at 0x11e7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00622200
c3_at 0x11e9, 3, cmp esi, strict byte -1 ; VA=00622202
c3_at 0x11ec, 2, jle short 0x622223 ; VA=00622205
c3_at 0x11ee, 3, mov eax, dword [byte ebx + 0xc] ; VA=00622207
c3_at 0x11f1, 3, cmp esi, dword [byte eax + 0xc] ; VA=0062220A
c3_at 0x11f4, 2, jge short 0x622223 ; VA=0062220D
c3_at 0x11f6, 3, mov eax, dword [byte ebx + 0xc] ; VA=0062220F
c3_at 0x11f9, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00622212
c3_at 0x11fb, 5, call near 0x89de54 ; VA=00622214
c3_at 0x1200, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00622219
c3_at 0x1202, 3, mov eax, dword [byte ebx + 0x10] ; VA=0062221B
c3_at 0x1205, 5, call near 0x4a96e8 ; VA=0062221E
c3_at 0x120a, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=00622223
c3_at 0x1211, 1, pop esi ; VA=0062222A
c3_at 0x1212, 1, pop ebx ; VA=0062222B
c3_at 0x1213, 1, ret ; VA=0062222C
opaque 0x1214, 0x22162d, 0x3
c3_at 0x1217, 1, push ebx ; VA=00622230
c3_at 0x1218, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00622231
c3_at 0x121a, 3, mov eax, dword [byte ebx + 0xc] ; VA=00622233
c3_at 0x121d, 2, mov edx, dword [eax] ; VA=00622236
c3_at 0x121f, 3, call dword [byte edx + 0x48] ; VA=00622238
c3_at 0x1222, 3, mov eax, dword [byte ebx + 0x10] ; VA=0062223B
c3_at 0x1225, 5, call near 0x4a96c4 ; VA=0062223E
c3_at 0x122a, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=00622243
c3_at 0x1231, 1, pop ebx ; VA=0062224A
c3_at 0x1232, 1, ret ; VA=0062224B
c3_at 0x1233, 1, push ebx ; VA=0062224C
c3_at 0x1234, 1, push esi ; VA=0062224D
c3_at 0x1235, 1, push edi ; VA=0062224E
c3_at 0x1236, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=0062224F
c3_at 0x1238, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00622251
c3_at 0x123a, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00622253
c3_at 0x123c, 3, mov eax, dword [byte ebx + 0xc] ; VA=00622255
c3_at 0x123f, 5, call near 0x89df38 ; VA=00622258
c3_at 0x1244, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0062225D
c3_at 0x1246, 3, cmp esi, strict byte -1 ; VA=0062225F
c3_at 0x1249, 2, je short 0x622281 ; VA=00622262
c3_at 0x124b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00622264
c3_at 0x124d, 3, mov eax, dword [byte ebx + 0xc] ; VA=00622266
c3_at 0x1250, 5, call near 0x89de54 ; VA=00622269
c3_at 0x1255, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062226E
c3_at 0x1257, 3, mov eax, dword [byte ebx + 0x10] ; VA=00622270
c3_at 0x125a, 5, call near 0x4a96e8 ; VA=00622273
c3_at 0x125f, 2, mov dl, strict byte 1 ; VA=00622278
c3_at 0x1261, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0062227A
c3_at 0x1263, 2, mov ecx, dword [eax] ; VA=0062227C
c3_at 0x1265, 3, call dword [byte ecx - 4] ; VA=0062227E
c3_at 0x1268, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=00622281
c3_at 0x126f, 1, pop edi ; VA=00622288
c3_at 0x1270, 1, pop esi ; VA=00622289
c3_at 0x1271, 1, pop ebx ; VA=0062228A
c3_at 0x1272, 1, ret ; VA=0062228B
c3_at 0x1273, 1, push ebx ; VA=0062228C
c3_at 0x1274, 1, push esi ; VA=0062228D
c3_at 0x1275, 1, push edi ; VA=0062228E
c3_at 0x1276, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=0062228F
c3_at 0x1278, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00622291
c3_at 0x127a, 3, cmp esi, strict byte -1 ; VA=00622293
c3_at 0x127d, 2, jle short 0x6222c3 ; VA=00622296
c3_at 0x127f, 3, mov eax, dword [byte ebx + 0xc] ; VA=00622298
c3_at 0x1282, 3, cmp esi, dword [byte eax + 0xc] ; VA=0062229B
c3_at 0x1285, 2, jge short 0x6222c3 ; VA=0062229E
c3_at 0x1287, 3, mov eax, dword [byte ebx + 0xc] ; VA=006222A0
c3_at 0x128a, 3, mov edx, dword [byte eax + 8] ; VA=006222A3
c3_at 0x128d, 3, mov edi, dword [edx + esi*4] ; VA=006222A6
c3_at 0x1290, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006222A9
c3_at 0x1292, 5, call near 0x89de54 ; VA=006222AB
c3_at 0x1297, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006222B0
c3_at 0x1299, 3, mov eax, dword [byte ebx + 0x10] ; VA=006222B2
c3_at 0x129c, 5, call near 0x4a96e8 ; VA=006222B5
c3_at 0x12a1, 2, mov dl, strict byte 1 ; VA=006222BA
c3_at 0x12a3, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006222BC
c3_at 0x12a5, 2, mov ecx, dword [eax] ; VA=006222BE
c3_at 0x12a7, 3, call dword [byte ecx - 4] ; VA=006222C0
c3_at 0x12aa, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=006222C3
c3_at 0x12b1, 1, pop edi ; VA=006222CA
c3_at 0x12b2, 1, pop esi ; VA=006222CB
c3_at 0x12b3, 1, pop ebx ; VA=006222CC
c3_at 0x12b4, 1, ret ; VA=006222CD
opaque 0x12b5, 0x2216ce, 0x2
c3_at 0x12b7, 1, push ebx ; VA=006222D0
c3_at 0x12b8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006222D1
c3_at 0x12ba, 3, mov eax, dword [byte ebx + 0xc] ; VA=006222D3
c3_at 0x12bd, 2, mov edx, dword [eax] ; VA=006222D6
c3_at 0x12bf, 3, call dword [byte edx + 0x4c] ; VA=006222D8
c3_at 0x12c2, 3, mov eax, dword [byte ebx + 0x10] ; VA=006222DB
c3_at 0x12c5, 5, call near 0x4a96c4 ; VA=006222DE
c3_at 0x12ca, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=006222E3
c3_at 0x12d1, 1, pop ebx ; VA=006222EA
c3_at 0x12d2, 1, ret ; VA=006222EB
c3_at 0x12d3, 1, push ebx ; VA=006222EC
c3_at 0x12d4, 1, push esi ; VA=006222ED
c3_at 0x12d5, 1, push edi ; VA=006222EE
c3_at 0x12d6, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=006222EF
c3_at 0x12d8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006222F1
c3_at 0x12da, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006222F3
c3_at 0x12dc, 6, mov edx, dword [dword 0x612d48] ; VA=006222F5
c3_at 0x12e2, 5, call near 0x40470c ; VA=006222FB
c3_at 0x12e7, 2, c3rr 0x84, al, al ; test al, al ; VA=00622300
c3_at 0x12e9, 2, je short 0x622329 ; VA=00622302
c3_at 0x12eb, 2, c3rr 0x8b, edi, esi ; mov edi, esi ; VA=00622304
c3_at 0x12ed, 3, mov edx, dword [byte edi + 0xc] ; VA=00622306
c3_at 0x12f0, 3, mov eax, dword [byte ebx + 0xc] ; VA=00622309
c3_at 0x12f3, 2, mov ecx, dword [eax] ; VA=0062230C
c3_at 0x12f5, 3, call dword [byte ecx + 8] ; VA=0062230E
c3_at 0x12f8, 3, mov edx, dword [byte edi + 0x10] ; VA=00622311
c3_at 0x12fb, 3, mov eax, dword [byte ebx + 0x10] ; VA=00622314
c3_at 0x12fe, 2, mov ecx, dword [eax] ; VA=00622317
c3_at 0x1300, 3, call dword [byte ecx + 8] ; VA=00622319
c3_at 0x1303, 3, mov eax, dword [byte edi + 0x14] ; VA=0062231C
c3_at 0x1306, 3, mov dword [byte ebx + 0x14], eax ; VA=0062231F
c3_at 0x1309, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=00622322
c3_at 0x1310, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00622329
c3_at 0x1312, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062232B
c3_at 0x1314, 5, call near 0x4c43e0 ; VA=0062232D
c3_at 0x1319, 1, pop edi ; VA=00622332
c3_at 0x131a, 1, pop esi ; VA=00622333
c3_at 0x131b, 1, pop ebx ; VA=00622334
c3_at 0x131c, 1, ret ; VA=00622335
opaque 0x131d, 0x221736, 0x2
c3_at 0x131f, 1, push ebp ; VA=00622338
c3_at 0x1320, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00622339
c3_at 0x1322, 1, push ecx ; VA=0062233B
c3_at 0x1323, 1, push ebx ; VA=0062233C
c3_at 0x1324, 1, push esi ; VA=0062233D
c3_at 0x1325, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=0062233E
c3_at 0x1327, 2, je short 0x62234a ; VA=00622340
c3_at 0x1329, 3, add esp, strict byte -0x10 ; VA=00622342
c3_at 0x132c, 5, call near 0x4048ec ; VA=00622345
c3_at 0x1331, 3, mov byte [byte ebp - 1], dl ; VA=0062234A
c3_at 0x1334, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062234D
c3_at 0x1336, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0062234F
c3_at 0x1338, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622351
c3_at 0x133a, 5, call near 0x4cc518 ; VA=00622353
c3_at 0x133f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00622358
c3_at 0x1341, 3, mov dword [byte ebx + 0x14], eax ; VA=0062235A
c3_at 0x1344, 2, mov dl, strict byte 1 ; VA=0062235D
c3_at 0x1346, 5, mov eax, dword [dword 0x89d1dc] ; VA=0062235F
c3_at 0x134b, 5, call near 0x89dd0c ; VA=00622364
c3_at 0x1350, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00622369
c3_at 0x1352, 3, mov dword [byte ebx + 0xc], esi ; VA=0062236B
c3_at 0x1355, 4, mov byte [byte esi + 0x18], strict byte 0 ; VA=0062236E
c3_at 0x1359, 2, mov dl, strict byte 1 ; VA=00622372
c3_at 0x135b, 5, mov eax, dword [dword 0x4a8b9c] ; VA=00622374
c3_at 0x1360, 5, call near 0x4aa304 ; VA=00622379
c3_at 0x1365, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0062237E
c3_at 0x1367, 3, mov dword [byte ebx + 0x10], esi ; VA=00622380
c3_at 0x136a, 4, mov byte [byte esi + 0x19], strict byte 0 ; VA=00622383
c3_at 0x136e, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=00622387
c3_at 0x1375, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062238E
c3_at 0x1377, 4, cmp byte [byte ebp - 1], strict byte 0 ; VA=00622390
c3_at 0x137b, 2, je short 0x6223a5 ; VA=00622394
c3_at 0x137d, 5, call near 0x404944 ; VA=00622396
c3_at 0x1382, 7, pop dword fs:[dword 0] ; VA=0062239B
c3_at 0x1389, 3, add esp, strict byte 0xc ; VA=006223A2
c3_at 0x138c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006223A5
c3_at 0x138e, 1, pop esi ; VA=006223A7
c3_at 0x138f, 1, pop ebx ; VA=006223A8
c3_at 0x1390, 1, pop ecx ; VA=006223A9
c3_at 0x1391, 1, pop ebp ; VA=006223AA
c3_at 0x1392, 1, ret ; VA=006223AB
opaque 0x1393, 0x2217ac, 0x188
c3_at 0x151b, 1, push ebx ; VA=00622534
c3_at 0x151c, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00622535
c3_at 0x151e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622537
c3_at 0x1520, 5, mov edx, strict dword 0x622550 ; VA=00622539
c3_at 0x1525, 5, call near 0x405454 ; VA=0062253E
c3_at 0x152a, 1, pop ebx ; VA=00622543
c3_at 0x152b, 1, ret ; VA=00622544
opaque 0x152c, 0x221945, 0x21
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00622534 before sub_00622568
c3_at 0x154f, 1, push ebx ; VA=00622568
c3_at 0x1550, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00622569
c3_at 0x1552, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062256B
c3_at 0x1554, 5, mov edx, strict dword 0x622584 ; VA=0062256D
c3_at 0x1559, 5, call near 0x405454 ; VA=00622572
c3_at 0x155e, 1, pop ebx ; VA=00622577
c3_at 0x155f, 1, ret ; VA=00622578
opaque 0x1560, 0x221979, 0x21
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00622568 before sub_0062259C
c3_at 0x1583, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0062259C
c3_at 0x1585, 1, ret ; VA=0062259E
opaque 0x1586, 0x22199f, 0x1
c3_at 0x1587, 1, push ebx ; VA=006225A0
c3_at 0x1588, 1, push esi ; VA=006225A1
c3_at 0x1589, 1, push edi ; VA=006225A2
c3_at 0x158a, 2, c3rr 0x8b, edi, ecx ; mov edi, ecx ; VA=006225A3
c3_at 0x158c, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=006225A5
c3_at 0x158e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006225A7
c3_at 0x1590, 5, mov edx, strict dword 0x622680 ; VA=006225A9
c3_at 0x1595, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006225AE
c3_at 0x1597, 5, call near 0x40be30 ; VA=006225B0
c3_at 0x159c, 2, c3rr 0x84, al, al ; test al, al ; VA=006225B5
c3_at 0x159e, 2, je short 0x6225c7 ; VA=006225B7
c3_at 0x15a0, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006225B9
c3_at 0x15a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006225BB
c3_at 0x15a4, 5, call near 0x622194 ; VA=006225BD
c3_at 0x15a9, 5, jmp near 0x62266b ; VA=006225C2
c3_at 0x15ae, 5, mov edx, strict dword 0x622694 ; VA=006225C7
c3_at 0x15b3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006225CC
c3_at 0x15b5, 5, call near 0x40be30 ; VA=006225CE
c3_at 0x15ba, 2, c3rr 0x84, al, al ; test al, al ; VA=006225D3
c3_at 0x15bc, 2, je short 0x6225df ; VA=006225D5
c3_at 0x15be, 3, mov dword [byte ebx + 0x14], edi ; VA=006225D7
c3_at 0x15c1, 5, jmp near 0x62266b ; VA=006225DA
c3_at 0x15c6, 5, mov edx, strict dword 0x6226ac ; VA=006225DF
c3_at 0x15cb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006225E4
c3_at 0x15cd, 5, call near 0x40be30 ; VA=006225E6
c3_at 0x15d2, 2, c3rr 0x84, al, al ; test al, al ; VA=006225EB
c3_at 0x15d4, 2, je short 0x6225fa ; VA=006225ED
c3_at 0x15d6, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006225EF
c3_at 0x15d8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006225F1
c3_at 0x15da, 5, call near 0x62224c ; VA=006225F3
c3_at 0x15df, 2, jmp short 0x62266b ; VA=006225F8
c3_at 0x15e1, 5, mov edx, strict dword 0x6226cc ; VA=006225FA
c3_at 0x15e6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006225FF
c3_at 0x15e8, 5, call near 0x40be30 ; VA=00622601
c3_at 0x15ed, 2, c3rr 0x84, al, al ; test al, al ; VA=00622606
c3_at 0x15ef, 2, je short 0x622615 ; VA=00622608
c3_at 0x15f1, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0062260A
c3_at 0x15f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062260C
c3_at 0x15f5, 5, call near 0x62228c ; VA=0062260E
c3_at 0x15fa, 2, jmp short 0x62266b ; VA=00622613
c3_at 0x15fc, 5, mov edx, strict dword 0x6226ec ; VA=00622615
c3_at 0x1601, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062261A
c3_at 0x1603, 5, call near 0x40be30 ; VA=0062261C
c3_at 0x1608, 2, c3rr 0x84, al, al ; test al, al ; VA=00622621
c3_at 0x160a, 2, je short 0x62262e ; VA=00622623
c3_at 0x160c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622625
c3_at 0x160e, 5, call near 0x6222d0 ; VA=00622627
c3_at 0x1613, 2, jmp short 0x62266b ; VA=0062262C
c3_at 0x1615, 5, mov edx, strict dword 0x622704 ; VA=0062262E
c3_at 0x161a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00622633
c3_at 0x161c, 5, call near 0x40be30 ; VA=00622635
c3_at 0x1621, 2, c3rr 0x84, al, al ; test al, al ; VA=0062263A
c3_at 0x1623, 2, je short 0x622649 ; VA=0062263C
c3_at 0x1625, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0062263E
c3_at 0x1627, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622640
c3_at 0x1629, 5, call near 0x6221c8 ; VA=00622642
c3_at 0x162e, 2, jmp short 0x62266b ; VA=00622647
c3_at 0x1630, 5, mov edx, strict dword 0x62271c ; VA=00622649
c3_at 0x1635, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062264E
c3_at 0x1637, 5, call near 0x40be30 ; VA=00622650
c3_at 0x163c, 2, c3rr 0x84, al, al ; test al, al ; VA=00622655
c3_at 0x163e, 2, je short 0x622664 ; VA=00622657
c3_at 0x1640, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00622659
c3_at 0x1642, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062265B
c3_at 0x1644, 5, call near 0x6221fc ; VA=0062265D
c3_at 0x1649, 2, jmp short 0x62266b ; VA=00622662
c3_at 0x164b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622664
c3_at 0x164d, 5, call near 0x622230 ; VA=00622666
c3_at 0x1652, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=0062266B
c3_at 0x1659, 1, pop edi ; VA=00622672
c3_at 0x165a, 1, pop esi ; VA=00622673
c3_at 0x165b, 1, pop ebx ; VA=00622674
c3_at 0x165c, 1, ret ; VA=00622675
opaque 0x165d, 0x221a76, 0xb3
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006225A0 before sub_0062272C
opaque 0x1713, 0x221b2c, 0x6d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062272C before sub_0062279C
opaque 0x1783, 0x221b9c, 0x39
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062279C before sub_006227D8
opaque 0x17bf, 0x221bd8, 0x3d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006227D8 before sub_00622818
c3_at 0x17ff, 3, mov eax, dword [byte eax + 0xc] ; VA=00622818
c3_at 0x1802, 3, mov eax, dword [byte eax + 8] ; VA=0062281B
c3_at 0x1805, 3, mov eax, dword [eax + edx*4] ; VA=0062281E
c3_at 0x1808, 1, ret ; VA=00622821
opaque 0x1809, 0x221c22, 0x2
c3_at 0x180b, 3, mov eax, dword [byte eax + 0xc] ; VA=00622824
c3_at 0x180e, 3, mov eax, dword [byte eax + 0xc] ; VA=00622827
c3_at 0x1811, 1, ret ; VA=0062282A
opaque 0x1812, 0x221c2b, 0x1
c3_at 0x1813, 1, push ebp ; VA=0062282C
c3_at 0x1814, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0062282D
c3_at 0x1816, 3, add esp, strict byte -0x2c ; VA=0062282F
c3_at 0x1819, 1, push ebx ; VA=00622832
c3_at 0x181a, 1, push esi ; VA=00622833
c3_at 0x181b, 1, push edi ; VA=00622834
c3_at 0x181c, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00622835
c3_at 0x181e, 3, mov dword [byte ebp - 0x2c], ecx ; VA=00622837
c3_at 0x1821, 3, mov dword [byte ebp - 0x28], ecx ; VA=0062283A
c3_at 0x1824, 3, mov dword [byte ebp - 0x24], ecx ; VA=0062283D
c3_at 0x1827, 3, mov dword [byte ebp - 0x18], ecx ; VA=00622840
c3_at 0x182a, 3, mov dword [byte ebp - 0x1c], ecx ; VA=00622843
c3_at 0x182d, 3, mov dword [byte ebp - 4], edx ; VA=00622846
c3_at 0x1830, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00622849
c3_at 0x1832, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0062284B
c3_at 0x1834, 1, push ebp ; VA=0062284D
c3_at 0x1835, 5, push strict dword 0x622b2a ; VA=0062284E
c3_at 0x183a, 3, push dword fs:[eax] ; VA=00622853
c3_at 0x183d, 3, mov dword fs:[eax], esp ; VA=00622856
c3_at 0x1840, 4, mov byte [byte ebp - 5], strict byte 0 ; VA=00622859
c3_at 0x1844, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=0062285D
c3_at 0x1848, 6, je near 0x622b02 ; VA=00622861
c3_at 0x184e, 3, lea eax, [byte ebp - 0x24] ; VA=00622867
c3_at 0x1851, 1, push eax ; VA=0062286A
c3_at 0x1852, 3, mov ecx, dword [byte ebx + 8] ; VA=0062286B
c3_at 0x1855, 5, mov edx, strict dword 0x622b44 ; VA=0062286E
c3_at 0x185a, 3, mov eax, dword [byte ebp - 4] ; VA=00622873
c3_at 0x185d, 5, call near 0x896bac ; VA=00622876
c3_at 0x1862, 3, mov edx, dword [byte ebp - 0x24] ; VA=0062287B
c3_at 0x1865, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062287E
c3_at 0x1867, 2, mov ecx, dword [eax] ; VA=00622880
c3_at 0x1869, 3, call dword [byte ecx + 0xc] ; VA=00622882
c3_at 0x186c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622885
c3_at 0x186e, 5, call near 0x622230 ; VA=00622887
c3_at 0x1873, 5, mov edx, strict dword 0x622b54 ; VA=0062288C
c3_at 0x1878, 3, mov eax, dword [byte ebp - 4] ; VA=00622891
c3_at 0x187b, 5, call near 0x8959f8 ; VA=00622894
c3_at 0x1880, 3, mov dword [byte ebp - 0x14], eax ; VA=00622899
c3_at 0x1883, 4, cmp dword [byte ebp - 0x14], strict byte 0 ; VA=0062289C
c3_at 0x1887, 6, je near 0x6229de ; VA=006228A0
c3_at 0x188d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006228A6
c3_at 0x188f, 5, call near 0x4cc5c8 ; VA=006228A8
c3_at 0x1894, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006228AD
c3_at 0x1896, 6, je near 0x6229de ; VA=006228AF
c3_at 0x189c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006228B5
c3_at 0x189e, 5, call near 0x4cc5c8 ; VA=006228B7
c3_at 0x18a3, 6, mov edx, dword [dword 0x7c3160] ; VA=006228BC
c3_at 0x18a9, 5, call near 0x40470c ; VA=006228C2
c3_at 0x18ae, 2, c3rr 0x84, al, al ; test al, al ; VA=006228C7
c3_at 0x18b0, 6, je near 0x6229de ; VA=006228C9
c3_at 0x18b6, 3, mov eax, dword [byte ebp - 0x14] ; VA=006228CF
c3_at 0x18b9, 5, call near 0x8959b0 ; VA=006228D2
c3_at 0x18be, 1, dec eax ; VA=006228D7
c3_at 0x18bf, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006228D8
c3_at 0x18c1, 6, jl near 0x6229de ; VA=006228DA
c3_at 0x18c7, 1, inc eax ; VA=006228E0
c3_at 0x18c8, 3, mov dword [byte ebp - 0x20], eax ; VA=006228E1
c3_at 0x18cb, 7, mov dword [byte ebp - 0xc], strict dword 0 ; VA=006228E4
c3_at 0x18d2, 3, mov edx, dword [byte ebp - 0xc] ; VA=006228EB
c3_at 0x18d5, 3, mov eax, dword [byte ebp - 0x14] ; VA=006228EE
c3_at 0x18d8, 5, call near 0x895d5c ; VA=006228F1
c3_at 0x18dd, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006228F6
c3_at 0x18df, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=006228F8
c3_at 0x18e1, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006228FA
c3_at 0x18e3, 5, mov edx, strict dword 0x622b64 ; VA=006228FC
c3_at 0x18e8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00622901
c3_at 0x18ea, 5, call near 0x8967b4 ; VA=00622903
c3_at 0x18ef, 3, mov byte [byte ebp - 6], al ; VA=00622908
c3_at 0x18f2, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=0062290B
c3_at 0x18f4, 5, mov edx, strict dword 0x622b74 ; VA=0062290D
c3_at 0x18f9, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00622912
c3_at 0x18fb, 5, call near 0x896a8c ; VA=00622914
c3_at 0x1900, 3, mov dword [byte ebp - 0x10], eax ; VA=00622919
c3_at 0x1903, 3, lea eax, [byte ebp - 0x1c] ; VA=0062291C
c3_at 0x1906, 1, push eax ; VA=0062291F
c3_at 0x1907, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00622920
c3_at 0x1909, 5, mov edx, strict dword 0x622b84 ; VA=00622922
c3_at 0x190e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00622927
c3_at 0x1910, 5, call near 0x896bac ; VA=00622929
c3_at 0x1915, 3, lea eax, [byte ebp - 0x18] ; VA=0062292E
c3_at 0x1918, 1, push eax ; VA=00622931
c3_at 0x1919, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00622932
c3_at 0x191b, 5, mov edx, strict dword 0x622b98 ; VA=00622934
c3_at 0x1920, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00622939
c3_at 0x1922, 5, call near 0x896bac ; VA=0062293B
c3_at 0x1927, 4, cmp dword [byte ebp - 0x1c], strict byte 0 ; VA=00622940
c3_at 0x192b, 3, setne al ; VA=00622944
c3_at 0x192e, 3, and al, byte [byte ebp - 6] ; VA=00622947
c3_at 0x1931, 2, je short 0x622961 ; VA=0062294A
c3_at 0x1933, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062294C
c3_at 0x1935, 5, call near 0x4cc5c8 ; VA=0062294E
c3_at 0x193a, 2, mov cl, strict byte 1 ; VA=00622953
c3_at 0x193c, 3, mov edx, dword [byte ebp - 0x1c] ; VA=00622955
c3_at 0x193f, 5, call near 0x7ccd38 ; VA=00622958
c3_at 0x1944, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0062295D
c3_at 0x1946, 2, jmp short 0x6229c5 ; VA=0062295F
c3_at 0x1948, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622961
c3_at 0x194a, 5, call near 0x4cc5c8 ; VA=00622963
c3_at 0x194f, 3, lea edx, [byte ebp - 0x28] ; VA=00622968
c3_at 0x1952, 5, call near 0x7c7d48 ; VA=0062296B
c3_at 0x1957, 3, mov edx, dword [byte ebp - 0x28] ; VA=00622970
c3_at 0x195a, 3, mov eax, dword [byte ebp - 0x1c] ; VA=00622973
c3_at 0x195d, 5, call near 0x40be30 ; VA=00622976
c3_at 0x1962, 2, c3rr 0x84, al, al ; test al, al ; VA=0062297B
c3_at 0x1964, 2, je short 0x62298a ; VA=0062297D
c3_at 0x1966, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062297F
c3_at 0x1968, 5, call near 0x4cc5c8 ; VA=00622981
c3_at 0x196d, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00622986
c3_at 0x196f, 2, jmp short 0x6229c5 ; VA=00622988
c3_at 0x1971, 4, cmp dword [byte ebp - 0x10], strict byte 0 ; VA=0062298A
c3_at 0x1975, 2, jle short 0x6229a8 ; VA=0062298E
c3_at 0x1977, 5, mov eax, dword [dword 0x8fc414] ; VA=00622990
c3_at 0x197c, 2, mov eax, dword [eax] ; VA=00622995
c3_at 0x197e, 5, call near 0x710238 ; VA=00622997
c3_at 0x1983, 3, mov edx, dword [byte ebp - 0x10] ; VA=0062299C
c3_at 0x1986, 5, call near 0x828528 ; VA=0062299F
c3_at 0x198b, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006229A4
c3_at 0x198d, 2, jmp short 0x6229c5 ; VA=006229A6
c3_at 0x198f, 4, cmp dword [byte ebp - 0x1c], strict byte 0 ; VA=006229A8
c3_at 0x1993, 2, je short 0x6229c5 ; VA=006229AC
c3_at 0x1995, 5, mov eax, dword [dword 0x8fc414] ; VA=006229AE
c3_at 0x199a, 2, mov eax, dword [eax] ; VA=006229B3
c3_at 0x199c, 3, mov eax, dword [byte eax + 0x60] ; VA=006229B5
c3_at 0x199f, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=006229B8
c3_at 0x19a2, 3, mov edx, dword [byte ebp - 0x18] ; VA=006229BB
c3_at 0x19a5, 5, call near 0x78f998 ; VA=006229BE
c3_at 0x19aa, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006229C3
c3_at 0x19ac, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006229C5
c3_at 0x19ae, 2, je short 0x6229d2 ; VA=006229C7
c3_at 0x19b0, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006229C9
c3_at 0x19b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006229CB
c3_at 0x19b4, 5, call near 0x622194 ; VA=006229CD
c3_at 0x19b9, 3, inc dword [byte ebp - 0xc] ; VA=006229D2
c3_at 0x19bc, 3, dec dword [byte ebp - 0x20] ; VA=006229D5
c3_at 0x19bf, 6, jne near 0x6228eb ; VA=006229D8
c3_at 0x19c5, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006229DE
c3_at 0x19c7, 5, mov edx, strict dword 0x622bac ; VA=006229E0
c3_at 0x19cc, 3, mov eax, dword [byte ebp - 4] ; VA=006229E5
c3_at 0x19cf, 5, call near 0x8967b4 ; VA=006229E8
c3_at 0x19d4, 3, mov byte [byte ebp - 6], al ; VA=006229ED
c3_at 0x19d7, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006229F0
c3_at 0x19d9, 5, mov edx, strict dword 0x622bc4 ; VA=006229F2
c3_at 0x19de, 3, mov eax, dword [byte ebp - 4] ; VA=006229F7
c3_at 0x19e1, 5, call near 0x896a8c ; VA=006229FA
c3_at 0x19e6, 3, mov dword [byte ebp - 0x10], eax ; VA=006229FF
c3_at 0x19e9, 3, lea eax, [byte ebp - 0x1c] ; VA=00622A02
c3_at 0x19ec, 1, push eax ; VA=00622A05
c3_at 0x19ed, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00622A06
c3_at 0x19ef, 5, mov edx, strict dword 0x622bd8 ; VA=00622A08
c3_at 0x19f4, 3, mov eax, dword [byte ebp - 4] ; VA=00622A0D
c3_at 0x19f7, 5, call near 0x896bac ; VA=00622A10
c3_at 0x19fc, 3, lea eax, [byte ebp - 0x18] ; VA=00622A15
c3_at 0x19ff, 1, push eax ; VA=00622A18
c3_at 0x1a00, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00622A19
c3_at 0x1a02, 5, mov edx, strict dword 0x622bf0 ; VA=00622A1B
c3_at 0x1a07, 3, mov eax, dword [byte ebp - 4] ; VA=00622A20
c3_at 0x1a0a, 5, call near 0x896bac ; VA=00622A23
c3_at 0x1a0f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622A28
c3_at 0x1a11, 5, call near 0x4cc5c8 ; VA=00622A2A
c3_at 0x1a16, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00622A2F
c3_at 0x1a18, 6, je near 0x622aed ; VA=00622A31
c3_at 0x1a1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622A37
c3_at 0x1a20, 5, call near 0x4cc5c8 ; VA=00622A39
c3_at 0x1a25, 6, mov edx, dword [dword 0x7c3160] ; VA=00622A3E
c3_at 0x1a2b, 5, call near 0x40470c ; VA=00622A44
c3_at 0x1a30, 2, c3rr 0x84, al, al ; test al, al ; VA=00622A49
c3_at 0x1a32, 6, je near 0x622aed ; VA=00622A4B
c3_at 0x1a38, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=00622A51
c3_at 0x1a3a, 4, cmp dword [byte ebp - 0x1c], strict byte 0 ; VA=00622A53
c3_at 0x1a3e, 3, setne al ; VA=00622A57
c3_at 0x1a41, 3, and al, byte [byte ebp - 6] ; VA=00622A5A
c3_at 0x1a44, 2, je short 0x622a74 ; VA=00622A5D
c3_at 0x1a46, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622A5F
c3_at 0x1a48, 5, call near 0x4cc5c8 ; VA=00622A61
c3_at 0x1a4d, 2, mov cl, strict byte 1 ; VA=00622A66
c3_at 0x1a4f, 3, mov edx, dword [byte ebp - 0x1c] ; VA=00622A68
c3_at 0x1a52, 5, call near 0x7ccd38 ; VA=00622A6B
c3_at 0x1a57, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00622A70
c3_at 0x1a59, 2, jmp short 0x622ad8 ; VA=00622A72
c3_at 0x1a5b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622A74
c3_at 0x1a5d, 5, call near 0x4cc5c8 ; VA=00622A76
c3_at 0x1a62, 3, lea edx, [byte ebp - 0x2c] ; VA=00622A7B
c3_at 0x1a65, 5, call near 0x7c7d48 ; VA=00622A7E
c3_at 0x1a6a, 3, mov edx, dword [byte ebp - 0x2c] ; VA=00622A83
c3_at 0x1a6d, 3, mov eax, dword [byte ebp - 0x1c] ; VA=00622A86
c3_at 0x1a70, 5, call near 0x40be30 ; VA=00622A89
c3_at 0x1a75, 2, c3rr 0x84, al, al ; test al, al ; VA=00622A8E
c3_at 0x1a77, 2, je short 0x622a9d ; VA=00622A90
c3_at 0x1a79, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622A92
c3_at 0x1a7b, 5, call near 0x4cc5c8 ; VA=00622A94
c3_at 0x1a80, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00622A99
c3_at 0x1a82, 2, jmp short 0x622ad8 ; VA=00622A9B
c3_at 0x1a84, 4, cmp dword [byte ebp - 0x10], strict byte 0 ; VA=00622A9D
c3_at 0x1a88, 2, jle short 0x622abb ; VA=00622AA1
c3_at 0x1a8a, 5, mov eax, dword [dword 0x8fc414] ; VA=00622AA3
c3_at 0x1a8f, 2, mov eax, dword [eax] ; VA=00622AA8
c3_at 0x1a91, 5, call near 0x710238 ; VA=00622AAA
c3_at 0x1a96, 3, mov edx, dword [byte ebp - 0x10] ; VA=00622AAF
c3_at 0x1a99, 5, call near 0x828528 ; VA=00622AB2
c3_at 0x1a9e, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00622AB7
c3_at 0x1aa0, 2, jmp short 0x622ad8 ; VA=00622AB9
c3_at 0x1aa2, 4, cmp dword [byte ebp - 0x1c], strict byte 0 ; VA=00622ABB
c3_at 0x1aa6, 2, je short 0x622ad8 ; VA=00622ABF
c3_at 0x1aa8, 5, mov eax, dword [dword 0x8fc414] ; VA=00622AC1
c3_at 0x1aad, 2, mov eax, dword [eax] ; VA=00622AC6
c3_at 0x1aaf, 3, mov eax, dword [byte eax + 0x60] ; VA=00622AC8
c3_at 0x1ab2, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=00622ACB
c3_at 0x1ab5, 3, mov edx, dword [byte ebp - 0x18] ; VA=00622ACE
c3_at 0x1ab8, 5, call near 0x78f998 ; VA=00622AD1
c3_at 0x1abd, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00622AD6
c3_at 0x1abf, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00622AD8
c3_at 0x1ac1, 2, je short 0x622ae1 ; VA=00622ADA
c3_at 0x1ac3, 3, mov dword [byte ebx + 0x14], edi ; VA=00622ADC
c3_at 0x1ac6, 2, jmp short 0x622af7 ; VA=00622ADF
c3_at 0x1ac8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622AE1
c3_at 0x1aca, 5, call near 0x4cc5c8 ; VA=00622AE3
c3_at 0x1acf, 3, mov dword [byte ebx + 0x14], eax ; VA=00622AE8
c3_at 0x1ad2, 2, jmp short 0x622af7 ; VA=00622AEB
c3_at 0x1ad4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00622AED
c3_at 0x1ad6, 5, call near 0x4cc5c8 ; VA=00622AEF
c3_at 0x1adb, 3, mov dword [byte ebx + 0x14], eax ; VA=00622AF4
c3_at 0x1ade, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=00622AF7
c3_at 0x1ae5, 4, mov byte [byte ebp - 5], strict byte 1 ; VA=00622AFE
c3_at 0x1ae9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00622B02
c3_at 0x1aeb, 1, pop edx ; VA=00622B04
c3_at 0x1aec, 1, pop ecx ; VA=00622B05
c3_at 0x1aed, 1, pop ecx ; VA=00622B06
c3_at 0x1aee, 3, mov dword fs:[eax], edx ; VA=00622B07
c3_at 0x1af1, 5, push strict dword 0x622b31 ; VA=00622B0A
c3_at 0x1af6, 3, lea eax, [byte ebp - 0x2c] ; VA=00622B0F
c3_at 0x1af9, 5, mov edx, strict dword 3 ; VA=00622B12
c3_at 0x1afe, 5, call near 0x405424 ; VA=00622B17
c3_at 0x1b03, 3, lea eax, [byte ebp - 0x1c] ; VA=00622B1C
c3_at 0x1b06, 5, mov edx, strict dword 2 ; VA=00622B1F
c3_at 0x1b0b, 5, call near 0x405424 ; VA=00622B24
c3_at 0x1b10, 1, ret ; VA=00622B29
opaque 0x1b11, 0x221f2a, 0x6f6
c3_at 0x2207, 1, push ebp ; VA=00623220
c3_at 0x2208, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00623221
c3_at 0x220a, 1, push ebx ; VA=00623223
c3_at 0x220b, 1, push esi ; VA=00623224
c3_at 0x220c, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=00623225
c3_at 0x220e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00623227
c3_at 0x2210, 5, mov edx, strict dword 0x6232d8 ; VA=00623229
c3_at 0x2215, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062322E
c3_at 0x2217, 5, call near 0x40be30 ; VA=00623230
c3_at 0x221c, 2, c3rr 0x84, al, al ; test al, al ; VA=00623235
c3_at 0x221e, 2, je short 0x623244 ; VA=00623237
c3_at 0x2220, 3, mov eax, dword [byte ebp + 8] ; VA=00623239
c3_at 0x2223, 3, mov dword [byte ebx + 0x50], eax ; VA=0062323C
c3_at 0x2226, 5, jmp near 0x6232c8 ; VA=0062323F
c3_at 0x222b, 5, mov edx, strict dword 0x6232e8 ; VA=00623244
c3_at 0x2230, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00623249
c3_at 0x2232, 5, call near 0x40be30 ; VA=0062324B
c3_at 0x2237, 2, c3rr 0x84, al, al ; test al, al ; VA=00623250
c3_at 0x2239, 2, je short 0x62325c ; VA=00623252
c3_at 0x223b, 3, mov eax, dword [byte ebp + 8] ; VA=00623254
c3_at 0x223e, 3, mov dword [byte ebx + 0x14], eax ; VA=00623257
c3_at 0x2241, 2, jmp short 0x6232c8 ; VA=0062325A
c3_at 0x2243, 5, mov edx, strict dword 0x6232f8 ; VA=0062325C
c3_at 0x2248, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00623261
c3_at 0x224a, 5, call near 0x40be30 ; VA=00623263
c3_at 0x224f, 2, c3rr 0x84, al, al ; test al, al ; VA=00623268
c3_at 0x2251, 2, je short 0x623274 ; VA=0062326A
c3_at 0x2253, 3, mov eax, dword [byte ebp + 8] ; VA=0062326C
c3_at 0x2256, 3, mov dword [byte ebx + 0x54], eax ; VA=0062326F
c3_at 0x2259, 2, jmp short 0x6232c8 ; VA=00623272
c3_at 0x225b, 5, mov edx, strict dword 0x623310 ; VA=00623274
c3_at 0x2260, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00623279
c3_at 0x2262, 5, call near 0x40be30 ; VA=0062327B
c3_at 0x2267, 2, c3rr 0x84, al, al ; test al, al ; VA=00623280
c3_at 0x2269, 2, je short 0x62328c ; VA=00623282
c3_at 0x226b, 3, mov eax, dword [byte ebp + 8] ; VA=00623284
c3_at 0x226e, 3, mov dword [byte ebx + 0x1c], eax ; VA=00623287
c3_at 0x2271, 2, jmp short 0x6232c8 ; VA=0062328A
c3_at 0x2273, 5, mov edx, strict dword 0x623328 ; VA=0062328C
c3_at 0x2278, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00623291
c3_at 0x227a, 5, call near 0x40be30 ; VA=00623293
c3_at 0x227f, 2, c3rr 0x84, al, al ; test al, al ; VA=00623298
c3_at 0x2281, 2, je short 0x6232a4 ; VA=0062329A
c3_at 0x2283, 3, mov eax, dword [byte ebp + 8] ; VA=0062329C
c3_at 0x2286, 3, mov dword [byte ebx + 0x70], eax ; VA=0062329F
c3_at 0x2289, 2, jmp short 0x6232c8 ; VA=006232A2
c3_at 0x228b, 5, mov edx, strict dword 0x623340 ; VA=006232A4
c3_at 0x2290, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006232A9
c3_at 0x2292, 5, call near 0x40be30 ; VA=006232AB
c3_at 0x2297, 2, c3rr 0x84, al, al ; test al, al ; VA=006232B0
c3_at 0x2299, 2, je short 0x6232bc ; VA=006232B2
c3_at 0x229b, 3, mov eax, dword [byte ebp + 8] ; VA=006232B4
c3_at 0x229e, 3, mov dword [byte ebx + 0x74], eax ; VA=006232B7
c3_at 0x22a1, 2, jmp short 0x6232c8 ; VA=006232BA
c3_at 0x22a3, 3, push dword [byte ebp + 8] ; VA=006232BC
c3_at 0x22a6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006232BF
c3_at 0x22a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006232C1
c3_at 0x22aa, 5, call near 0x620744 ; VA=006232C3
c3_at 0x22af, 1, pop esi ; VA=006232C8
c3_at 0x22b0, 1, pop ebx ; VA=006232C9
c3_at 0x22b1, 1, pop ebp ; VA=006232CA
c3_at 0x22b2, 3, ret 4 ; VA=006232CB
opaque 0x22b5, 0x2226ce, 0x7c
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00623220 before sub_0062334C
opaque 0x2333, 0x22274c, 0xbd
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062334C before sub_0062340C
opaque 0x23f3, 0x22280c, 0x96
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062340C before sub_006234A4
opaque 0x248b, 0x2228a4, 0x13a
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006234A4 before sub_006235E0
opaque 0x25c7, 0x2229e0, 0x131
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006235E0 before sub_00623714
opaque 0x26fb, 0x222b14, 0x1c2
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00623714 before slot24
opaque 0x28bf, 0x222cd8, 0xa3
    db 0x00 ; Delphi literal-pool tail fill after the pool of 006238D8 before sub_0062397C
opaque 0x2963, 0x222d7c, 0x9f
    db 0x00 ; Delphi literal-pool tail fill after the pool of 0062397C before sub_00623A1C
opaque 0x2a03, 0x222e1c, 0x30d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00623AA0 before sub_00623D2C
opaque 0x2d13, 0x22312c, 0x255
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00623D2C before dep_00623F84
c3_at 0x2f6b, 1, push ebp ; VA=00623F84
c3_at 0x2f6c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00623F85
c3_at 0x2f6e, 3, add esp, strict byte -0x24 ; VA=00623F87
c3_at 0x2f71, 1, push ebx ; VA=00623F8A
c3_at 0x2f72, 3, mov ebx, dword [byte ebp + 0xc] ; VA=00623F8B
c3_at 0x2f75, 3, add ebx, strict byte -4 ; VA=00623F8E
c3_at 0x2f78, 2, mov eax, dword [ebx] ; VA=00623F91
c3_at 0x2f7a, 5, call near 0x4cc5c8 ; VA=00623F93
c3_at 0x2f7f, 3, mov eax, dword [byte eax + 0x44] ; VA=00623F98
c3_at 0x2f82, 3, lea edx, [byte ebp - 0x24] ; VA=00623F9B
c3_at 0x2f85, 5, call near 0x890d28 ; VA=00623F9E
c3_at 0x2f8a, 3, lea edx, [byte ebp - 0x24] ; VA=00623FA3
c3_at 0x2f8d, 3, lea ecx, [byte ebp - 0xc] ; VA=00623FA6
c3_at 0x2f90, 2, mov eax, dword [ebx] ; VA=00623FA9
c3_at 0x2f92, 3, add eax, strict byte 0x5c ; VA=00623FAB
c3_at 0x2f95, 5, call near 0x4a2504 ; VA=00623FAE
c3_at 0x2f9a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00623FB3
c3_at 0x2f9c, 3, mov dword [byte ebp - 8], eax ; VA=00623FB5
c3_at 0x2f9f, 3, lea eax, [byte ebp - 0xc] ; VA=00623FB8
c3_at 0x2fa2, 5, call near 0x4a328c ; VA=00623FBB
c3_at 0x2fa7, 3, lea ecx, [byte ebp - 0x18] ; VA=00623FC0
c3_at 0x2faa, 6, mov edx, dword [dword 0x8fc6bc] ; VA=00623FC3
c3_at 0x2fb0, 3, lea eax, [byte ebp - 0xc] ; VA=00623FC9
c3_at 0x2fb3, 5, call near 0x4a2a60 ; VA=00623FCC
c3_at 0x2fb8, 3, fld dword [byte ebp + 8] ; VA=00623FD1
c3_at 0x2fbb, 2, fchs ; VA=00623FD4
c3_at 0x2fbd, 3, add esp, strict byte -4 ; VA=00623FD6
c3_at 0x2fc0, 3, fstp dword [esp] ; VA=00623FD9
c3_at 0x2fc3, 1, wait ; VA=00623FDC
c3_at 0x2fc4, 3, lea edx, [byte ebp - 0x18] ; VA=00623FDD
c3_at 0x2fc7, 3, lea eax, [byte ebp - 0xc] ; VA=00623FE0
c3_at 0x2fca, 5, call near 0x4a3a84 ; VA=00623FE3
c3_at 0x2fcf, 2, mov eax, dword [ebx] ; VA=00623FE8
c3_at 0x2fd1, 3, mov edx, dword [byte ebp - 0xc] ; VA=00623FEA
c3_at 0x2fd4, 3, mov dword [byte eax + 0x28], edx ; VA=00623FED
c3_at 0x2fd7, 3, mov edx, dword [byte ebp - 8] ; VA=00623FF0
c3_at 0x2fda, 3, mov dword [byte eax + 0x2c], edx ; VA=00623FF3
c3_at 0x2fdd, 3, mov edx, dword [byte ebp - 4] ; VA=00623FF6
c3_at 0x2fe0, 3, mov dword [byte eax + 0x30], edx ; VA=00623FF9
c3_at 0x2fe3, 3, fld dword [byte ebp + 8] ; VA=00623FFC
c3_at 0x2fe6, 5, call near 0x403404 ; VA=00623FFF
c3_at 0x2feb, 2, mov eax, dword [ebx] ; VA=00624004
c3_at 0x2fed, 3, fmul dword [byte eax + 0xc] ; VA=00624006
c3_at 0x2ff0, 2, mov eax, dword [ebx] ; VA=00624009
c3_at 0x2ff2, 3, fstp dword [byte eax + 0x50] ; VA=0062400B
c3_at 0x2ff5, 1, wait ; VA=0062400E
c3_at 0x2ff6, 3, fld dword [byte ebp + 8] ; VA=0062400F
c3_at 0x2ff9, 5, call near 0x40342c ; VA=00624012
c3_at 0x2ffe, 2, mov eax, dword [ebx] ; VA=00624017
c3_at 0x3000, 3, fmul dword [byte eax + 0xc] ; VA=00624019
c3_at 0x3003, 2, mov eax, dword [ebx] ; VA=0062401C
c3_at 0x3005, 3, fstp dword [byte eax + 0x14] ; VA=0062401E
c3_at 0x3008, 1, wait ; VA=00624021
c3_at 0x3009, 2, mov eax, dword [ebx] ; VA=00624022
c3_at 0x300b, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00624024
c3_at 0x300d, 3, mov dword [byte eax + 0x54], edx ; VA=00624026
c3_at 0x3010, 3, fld dword [byte ebp + 8] ; VA=00624029
c3_at 0x3013, 5, call near 0x40342c ; VA=0062402C
c3_at 0x3018, 2, mov eax, dword [ebx] ; VA=00624031
c3_at 0x301a, 3, fmul dword [byte eax + 0x10] ; VA=00624033
c3_at 0x301d, 2, fabs ; VA=00624036
c3_at 0x301f, 2, mov eax, dword [ebx] ; VA=00624038
c3_at 0x3021, 3, fstp dword [byte eax + 0x1c] ; VA=0062403A
c3_at 0x3024, 1, wait ; VA=0062403D
c3_at 0x3025, 2, mov eax, dword [ebx] ; VA=0062403E
c3_at 0x3027, 4, mov byte [byte eax + 0x58], strict byte 1 ; VA=00624040
c3_at 0x302b, 1, pop ebx ; VA=00624044
c3_at 0x302c, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00624045
c3_at 0x302e, 1, pop ebp ; VA=00624047
c3_at 0x302f, 3, ret 4 ; VA=00624048
opaque 0x3032, 0x22344b, 0x1
c3_at 0x3033, 1, push ebp ; VA=0062404C
c3_at 0x3034, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0062404D
c3_at 0x3036, 3, add esp, strict byte -0x38 ; VA=0062404F
c3_at 0x3039, 1, push ebx ; VA=00624052
c3_at 0x303a, 1, push esi ; VA=00624053
c3_at 0x303b, 3, mov dword [byte ebp - 4], eax ; VA=00624054
c3_at 0x303e, 3, lea esi, [byte ebp - 4] ; VA=00624057
c3_at 0x3041, 2, mov eax, dword [esi] ; VA=0062405A
c3_at 0x3043, 5, call near 0x4cc5c8 ; VA=0062405C
c3_at 0x3048, 3, mov eax, dword [byte eax + 0x44] ; VA=00624061
c3_at 0x304b, 3, lea edx, [byte ebp - 0x28] ; VA=00624064
c3_at 0x304e, 5, call near 0x890d28 ; VA=00624067
c3_at 0x3053, 3, lea eax, [byte ebp - 0x28] ; VA=0062406C
c3_at 0x3056, 2, mov edx, dword [esi] ; VA=0062406F
c3_at 0x3058, 3, add edx, strict byte 0x5c ; VA=00624071
c3_at 0x305b, 5, call near 0x5103e0 ; VA=00624074
c3_at 0x3060, 3, fstp dword [byte ebp - 0x14] ; VA=00624079
c3_at 0x3063, 1, wait ; VA=0062407C
c3_at 0x3064, 2, mov eax, dword [esi] ; VA=0062407D
c3_at 0x3066, 5, call near 0x4cc5c8 ; VA=0062407F
c3_at 0x306b, 3, mov eax, dword [byte eax + 0x44] ; VA=00624084
c3_at 0x306e, 3, fld dword [byte eax + 0x20] ; VA=00624087
c3_at 0x3071, 2, mov eax, dword [esi] ; VA=0062408A
c3_at 0x3073, 3, fsubr dword [byte eax + 0x60] ; VA=0062408C
c3_at 0x3076, 3, fstp dword [byte ebp - 0x18] ; VA=0062408F
c3_at 0x3079, 1, wait ; VA=00624092
c3_at 0x307a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00624093
c3_at 0x307c, 3, mov dword [byte ebp - 0x1c], eax ; VA=00624095
c3_at 0x307f, 5, mov ebx, strict dword 0xffffffa6 ; VA=00624098
c3_at 0x3084, 3, mov dword [byte ebp - 0x2c], ebx ; VA=0062409D
c3_at 0x3087, 3, fild dword [byte ebp - 0x2c] ; VA=006240A0
c3_at 0x308a, 3, add esp, strict byte -4 ; VA=006240A3
c3_at 0x308d, 3, fstp dword [esp] ; VA=006240A6
c3_at 0x3090, 1, wait ; VA=006240A9
c3_at 0x3091, 5, call near 0x4a64e4 ; VA=006240AA
c3_at 0x3096, 3, fstp dword [byte ebp - 0xc] ; VA=006240AF
c3_at 0x3099, 1, wait ; VA=006240B2
c3_at 0x309a, 3, fld dword [byte ebp - 0xc] ; VA=006240B3
c3_at 0x309d, 5, call near 0x403404 ; VA=006240B6
c3_at 0x30a2, 2, mov eax, dword [esi] ; VA=006240BB
c3_at 0x30a4, 3, fmul dword [byte eax + 0xc] ; VA=006240BD
c3_at 0x30a7, 2, fmul st0 ; VA=006240C0
c3_at 0x30a9, 6, fld dword [dword 0x624154] ; VA=006240C2
c3_at 0x30af, 3, fmul dword [byte ebp - 0x1c] ; VA=006240C8
c3_at 0x30b2, 3, fmul dword [byte ebp - 0x14] ; VA=006240CB
c3_at 0x30b5, 2, fsubp st1 ; VA=006240CE
c3_at 0x30b7, 6, fcomp dword [dword 0x624158] ; VA=006240D0
c3_at 0x30bd, 2, fnstsw ax ; VA=006240D6
c3_at 0x30bf, 1, sahf ; VA=006240D8
c3_at 0x30c0, 2, jb short 0x624135 ; VA=006240D9
c3_at 0x30c2, 3, fld dword [byte ebp - 0xc] ; VA=006240DB
c3_at 0x30c5, 5, call near 0x403404 ; VA=006240DE
c3_at 0x30ca, 2, mov eax, dword [esi] ; VA=006240E3
c3_at 0x30cc, 3, fmul dword [byte eax + 0xc] ; VA=006240E5
c3_at 0x30cf, 3, fdivr dword [byte ebp - 0x14] ; VA=006240E8
c3_at 0x30d2, 3, fstp dword [byte ebp - 0x10] ; VA=006240EB
c3_at 0x30d5, 1, wait ; VA=006240EE
c3_at 0x30d6, 3, fld dword [byte ebp - 0xc] ; VA=006240EF
c3_at 0x30d9, 5, call near 0x40342c ; VA=006240F2
c3_at 0x30de, 3, fld dword [byte ebp - 0x10] ; VA=006240F7
c3_at 0x30e1, 2, mov eax, dword [esi] ; VA=006240FA
c3_at 0x30e3, 3, fmul dword [byte eax + 0xc] ; VA=006240FC
c3_at 0x30e6, 2, fmulp st1 ; VA=006240FF
c3_at 0x30e8, 3, db 0xdb,0x7d,0xc8 ; VA=00624101 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x30eb, 1, wait ; VA=00624104
c3_at 0x30ec, 3, fld dword [byte ebp - 0x10] ; VA=00624105
c3_at 0x30ef, 2, fmul st0 ; VA=00624108
c3_at 0x30f1, 2, mov eax, dword [esi] ; VA=0062410A
c3_at 0x30f3, 3, fmul dword [byte eax + 0x3c] ; VA=0062410C
c3_at 0x30f6, 6, fdiv dword [dword 0x624154] ; VA=0062410F
c3_at 0x30fc, 3, db 0xdb,0x6d,0xc8 ; VA=00624115 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x30ff, 2, fsubrp st1 ; VA=00624118
c3_at 0x3101, 3, fstp dword [byte ebp - 8] ; VA=0062411A
c3_at 0x3104, 1, wait ; VA=0062411D
c3_at 0x3105, 3, fld dword [byte ebp - 8] ; VA=0062411E
c3_at 0x3108, 3, fcomp dword [byte ebp - 0x18] ; VA=00624121
c3_at 0x310b, 2, fnstsw ax ; VA=00624124
c3_at 0x310d, 1, sahf ; VA=00624126
c3_at 0x310e, 2, jbe short 0x624135 ; VA=00624127
c3_at 0x3110, 1, push ebp ; VA=00624129
c3_at 0x3111, 3, push dword [byte ebp - 0xc] ; VA=0062412A
c3_at 0x3114, 5, call near 0x623f84 ; VA=0062412D
c3_at 0x3119, 1, pop ecx ; VA=00624132
c3_at 0x311a, 2, jmp short 0x62414b ; VA=00624133
c3_at 0x311c, 1, inc ebx ; VA=00624135
c3_at 0x311d, 3, cmp ebx, strict byte 0x5b ; VA=00624136
c3_at 0x3120, 6, jne near 0x62409d ; VA=00624139
c3_at 0x3126, 1, push ebp ; VA=0062413F
c3_at 0x3127, 5, push strict dword 0x3f490fdb ; VA=00624140
c3_at 0x312c, 5, call near 0x623f84 ; VA=00624145
c3_at 0x3131, 1, pop ecx ; VA=0062414A
c3_at 0x3132, 1, pop esi ; VA=0062414B
c3_at 0x3133, 1, pop ebx ; VA=0062414C
c3_at 0x3134, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0062414D
c3_at 0x3136, 1, pop ebp ; VA=0062414F
c3_at 0x3137, 1, ret ; VA=00624150
    dw C3AlignZero30 ; zero alignment before literal Single 2.0 read by Pascal 0x62404c+120 (game-template-bodies-131-20261123)
    db C3AlignZero30 ; zero alignment before literal Single 2.0 read by Pascal 0x62404c+120 (game-template-bodies-131-20261123)
opaque 0x313b, 0x223554, 0x8
c3_at 0x3143, 1, push ebx ; VA=0062415C
c3_at 0x3144, 3, add esp, strict byte -0x10 ; VA=0062415D
c3_at 0x3147, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00624160
c3_at 0x3149, 4, lea edx, [byte esp + 4] ; VA=00624162
c3_at 0x314d, 3, lea eax, [byte ebx + 0x28] ; VA=00624166
c3_at 0x3150, 5, call near 0x4a3308 ; VA=00624169
c3_at 0x3155, 4, lea edx, [byte esp + 4] ; VA=0062416E
c3_at 0x3159, 5, mov eax, dword [dword 0x8fc6bc] ; VA=00624172
c3_at 0x315e, 5, call near 0x4a29d0 ; VA=00624177
c3_at 0x3163, 3, add esp, strict byte -4 ; VA=0062417C
c3_at 0x3166, 3, fstp dword [esp] ; VA=0062417F
c3_at 0x3169, 1, wait ; VA=00624182
c3_at 0x316a, 5, call near 0x4a67b8 ; VA=00624183
c3_at 0x316f, 3, fstp dword [esp] ; VA=00624188
c3_at 0x3172, 1, wait ; VA=0062418B
c3_at 0x3173, 6, db 0xdb,0x2d,0xdc,0x41,0x62,0x00 ; VA=0062418C OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x3179, 3, fsub dword [esp] ; VA=00624192
c3_at 0x317c, 3, fstp dword [esp] ; VA=00624195
c3_at 0x317f, 1, wait ; VA=00624198
c3_at 0x3180, 3, fld dword [esp] ; VA=00624199
c3_at 0x3183, 5, call near 0x403404 ; VA=0062419C
c3_at 0x3188, 3, fmul dword [byte ebx + 0xc] ; VA=006241A1
c3_at 0x318b, 3, fstp dword [byte ebx + 0x50] ; VA=006241A4
c3_at 0x318e, 1, wait ; VA=006241A7
c3_at 0x318f, 3, fld dword [esp] ; VA=006241A8
c3_at 0x3192, 5, call near 0x40342c ; VA=006241AB
c3_at 0x3197, 3, fmul dword [byte ebx + 0xc] ; VA=006241B0
c3_at 0x319a, 3, fstp dword [byte ebx + 0x14] ; VA=006241B3
c3_at 0x319d, 1, wait ; VA=006241B6
c3_at 0x319e, 3, fld dword [esp] ; VA=006241B7
c3_at 0x31a1, 5, call near 0x403404 ; VA=006241BA
c3_at 0x31a6, 3, fmul dword [byte ebx + 0x10] ; VA=006241BF
c3_at 0x31a9, 3, fstp dword [byte ebx + 0x54] ; VA=006241C2
c3_at 0x31ac, 1, wait ; VA=006241C5
c3_at 0x31ad, 3, fld dword [esp] ; VA=006241C6
c3_at 0x31b0, 5, call near 0x40342c ; VA=006241C9
c3_at 0x31b5, 3, fmul dword [byte ebx + 0x10] ; VA=006241CE
c3_at 0x31b8, 2, fabs ; VA=006241D1
c3_at 0x31ba, 3, fstp dword [byte ebx + 0x1c] ; VA=006241D3
c3_at 0x31bd, 1, wait ; VA=006241D6
c3_at 0x31be, 3, add esp, strict byte 0x10 ; VA=006241D7
c3_at 0x31c1, 1, pop ebx ; VA=006241DA
c3_at 0x31c2, 1, ret ; VA=006241DB
opaque 0x31c3, 0x2235dc, 0xa
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062415C before sub_006241E8
c3_at 0x31cf, 1, push ebx ; VA=006241E8
c3_at 0x31d0, 1, push esi ; VA=006241E9
c3_at 0x31d1, 3, add esp, strict byte -0x38 ; VA=006241EA
c3_at 0x31d4, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006241ED
c3_at 0x31d6, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006241EF
c3_at 0x31d8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006241F1
c3_at 0x31da, 5, call near 0x4cc5c8 ; VA=006241F3
c3_at 0x31df, 3, mov eax, dword [byte eax + 0x44] ; VA=006241F8
c3_at 0x31e2, 4, lea edx, [byte esp + 0x14] ; VA=006241FB
c3_at 0x31e6, 5, call near 0x890d28 ; VA=006241FF
c3_at 0x31eb, 4, lea ecx, [byte esp + 0x2c] ; VA=00624204
c3_at 0x31ef, 4, lea edx, [byte esp + 0x14] ; VA=00624208
c3_at 0x31f3, 3, lea eax, [byte esi + 0x5c] ; VA=0062420C
c3_at 0x31f6, 5, call near 0x4a2504 ; VA=0062420F
c3_at 0x31fb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00624214
c3_at 0x31fd, 4, mov dword [byte esp + 0x30], eax ; VA=00624216
c3_at 0x3201, 4, lea eax, [byte esp + 0x2c] ; VA=0062421A
c3_at 0x3205, 5, call near 0x4a31fc ; VA=0062421E
c3_at 0x320a, 6, fcomp dword [dword 0x62437c] ; VA=00624223
c3_at 0x3210, 2, fnstsw ax ; VA=00624229
c3_at 0x3212, 1, sahf ; VA=0062422B
c3_at 0x3213, 6, jbe near 0x624372 ; VA=0062422C
c3_at 0x3219, 3, lea eax, [byte esi + 0x28] ; VA=00624232
c3_at 0x321c, 5, call near 0x4a3214 ; VA=00624235
c3_at 0x3221, 6, fcomp dword [dword 0x62437c] ; VA=0062423A
c3_at 0x3227, 2, fnstsw ax ; VA=00624240
c3_at 0x3229, 1, sahf ; VA=00624242
c3_at 0x322a, 6, jbe near 0x624372 ; VA=00624243
c3_at 0x3230, 3, mov eax, dword [byte esi + 0x28] ; VA=00624249
c3_at 0x3233, 4, mov dword [byte esp + 0x20], eax ; VA=0062424C
c3_at 0x3237, 3, mov eax, dword [byte esi + 0x2c] ; VA=00624250
c3_at 0x323a, 4, mov dword [byte esp + 0x24], eax ; VA=00624253
c3_at 0x323e, 3, mov eax, dword [byte esi + 0x30] ; VA=00624257
c3_at 0x3241, 4, mov dword [byte esp + 0x28], eax ; VA=0062425A
c3_at 0x3245, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0062425E
c3_at 0x3247, 4, mov dword [byte esp + 0x24], eax ; VA=00624260
c3_at 0x324b, 4, lea edx, [byte esp + 0x20] ; VA=00624264
c3_at 0x324f, 4, lea eax, [byte esp + 0x2c] ; VA=00624268
c3_at 0x3253, 5, call near 0x4a3528 ; VA=0062426C
c3_at 0x3258, 6, fsub dword [dword 0x624380] ; VA=00624271
c3_at 0x325e, 2, fabs ; VA=00624277
c3_at 0x3260, 6, db 0xdb,0x2d,0x84,0x43,0x62,0x00 ; VA=00624279 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x3266, 2, fcompp ; VA=0062427F
c3_at 0x3268, 2, fnstsw ax ; VA=00624281
c3_at 0x326a, 1, sahf ; VA=00624283
c3_at 0x326b, 6, jbe near 0x624372 ; VA=00624284
c3_at 0x3271, 3, lea edx, [byte esi + 0x28] ; VA=0062428A
c3_at 0x3274, 5, mov eax, dword [dword 0x8fc6bc] ; VA=0062428D
c3_at 0x3279, 5, call near 0x510bbc ; VA=00624292
c3_at 0x327e, 4, fstp dword [byte esp + 4] ; VA=00624297
c3_at 0x3282, 1, wait ; VA=0062429B
c3_at 0x3283, 6, fld dword [dword 0x624390] ; VA=0062429C
c3_at 0x3289, 4, fsub dword [byte esp + 4] ; VA=006242A2
c3_at 0x328d, 3, add esp, strict byte -0xc ; VA=006242A6
c3_at 0x3290, 3, db 0xdb,0x3c,0x24 ; VA=006242A9 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x3293, 1, wait ; VA=006242AC
c3_at 0x3294, 5, call near 0x4a64b8 ; VA=006242AD
c3_at 0x3299, 4, fstp dword [byte esp + 4] ; VA=006242B2
c3_at 0x329d, 1, wait ; VA=006242B6
c3_at 0x329e, 3, lea edx, [byte esi + 0x5c] ; VA=006242B7
c3_at 0x32a1, 4, lea eax, [byte esp + 0x14] ; VA=006242BA
c3_at 0x32a5, 5, call near 0x5103e0 ; VA=006242BE
c3_at 0x32aa, 4, fstp dword [byte esp + 8] ; VA=006242C3
c3_at 0x32ae, 1, wait ; VA=006242C7
c3_at 0x32af, 4, mov eax, dword [byte esp + 0x18] ; VA=006242C8
c3_at 0x32b3, 4, mov dword [byte esp + 0xc], eax ; VA=006242CC
c3_at 0x32b7, 3, mov eax, dword [byte esi + 0x60] ; VA=006242D0
c3_at 0x32ba, 4, mov dword [byte esp + 0x10], eax ; VA=006242D3
c3_at 0x32be, 3, fld dword [byte esi + 0x3c] ; VA=006242D7
c3_at 0x32c1, 6, fcomp dword [dword 0x62437c] ; VA=006242DA
c3_at 0x32c7, 2, fnstsw ax ; VA=006242E0
c3_at 0x32c9, 1, sahf ; VA=006242E2
c3_at 0x32ca, 6, jbe near 0x624372 ; VA=006242E3
c3_at 0x32d0, 4, push dword [byte esp + 4] ; VA=006242E9
c3_at 0x32d4, 5, call near 0x4a6924 ; VA=006242ED
c3_at 0x32d9, 4, fld dword [byte esp + 0x10] ; VA=006242F2
c3_at 0x32dd, 4, fsub dword [byte esp + 0xc] ; VA=006242F6
c3_at 0x32e1, 4, fdiv dword [byte esp + 8] ; VA=006242FA
c3_at 0x32e5, 2, fcompp ; VA=006242FE
c3_at 0x32e7, 2, fnstsw ax ; VA=00624300
c3_at 0x32e9, 1, sahf ; VA=00624302
c3_at 0x32ea, 2, jae short 0x624372 ; VA=00624303
c3_at 0x32ec, 4, push dword [byte esp + 4] ; VA=00624305
c3_at 0x32f0, 5, call near 0x4a6924 ; VA=00624309
c3_at 0x32f5, 4, fmul dword [byte esp + 8] ; VA=0062430E
c3_at 0x32f9, 4, fld dword [byte esp + 0xc] ; VA=00624312
c3_at 0x32fd, 4, fsub dword [byte esp + 0x10] ; VA=00624316
c3_at 0x3301, 2, faddp st1 ; VA=0062431A
c3_at 0x3303, 6, fld dword [dword 0x624394] ; VA=0062431C
c3_at 0x3309, 3, fdiv dword [byte esi + 0x3c] ; VA=00624322
c3_at 0x330c, 2, fmulp st1 ; VA=00624325
c3_at 0x330e, 2, fsqrt ; VA=00624327
c3_at 0x3310, 3, fstp dword [esp] ; VA=00624329
c3_at 0x3313, 1, wait ; VA=0062432C
c3_at 0x3314, 4, fld dword [byte esp + 4] ; VA=0062432D
c3_at 0x3318, 5, call near 0x403404 ; VA=00624331
c3_at 0x331d, 3, fmul dword [esp] ; VA=00624336
c3_at 0x3320, 4, fdivr dword [byte esp + 8] ; VA=00624339
c3_at 0x3324, 3, fstp dword [byte esi + 0xc] ; VA=0062433D
c3_at 0x3327, 1, wait ; VA=00624340
c3_at 0x3328, 4, fld dword [byte esp + 4] ; VA=00624341
c3_at 0x332c, 5, call near 0x403404 ; VA=00624345
c3_at 0x3331, 3, fmul dword [byte esi + 0xc] ; VA=0062434A
c3_at 0x3334, 3, fstp dword [byte esi + 0x50] ; VA=0062434D
c3_at 0x3337, 1, wait ; VA=00624350
c3_at 0x3338, 4, fld dword [byte esp + 4] ; VA=00624351
c3_at 0x333c, 5, call near 0x40342c ; VA=00624355
c3_at 0x3341, 3, fmul dword [byte esi + 0xc] ; VA=0062435A
c3_at 0x3344, 3, fstp dword [byte esi + 0x14] ; VA=0062435D
c3_at 0x3347, 1, wait ; VA=00624360
c3_at 0x3348, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00624361
c3_at 0x334a, 3, mov dword [byte esi + 0x10], eax ; VA=00624363
c3_at 0x334d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00624366
c3_at 0x334f, 3, mov dword [byte esi + 0x54], eax ; VA=00624368
c3_at 0x3352, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0062436B
c3_at 0x3354, 3, mov dword [byte esi + 0x1c], eax ; VA=0062436D
c3_at 0x3357, 2, mov bl, strict byte 1 ; VA=00624370
c3_at 0x3359, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00624372
c3_at 0x335b, 3, add esp, strict byte 0x38 ; VA=00624374
c3_at 0x335e, 1, pop esi ; VA=00624377
c3_at 0x335f, 1, pop ebx ; VA=00624378
c3_at 0x3360, 1, ret ; VA=00624379
    dw C3AlignZero30 ; zero alignment before literal Single 0.0 read by Pascal 0x6241e8+61 (game-template-bodies-78-20261123)
opaque 0x3363, 0x22377c, 0x12
    dw C3AlignZero30 ; zero alignment before literal Single 90.0 read by Pascal 0x6241e8+182 (game-template-bodies-78-20261123)
opaque 0x3377, 0x223790, 0x8
c3_at 0x337f, 1, push ebx ; VA=00624398
c3_at 0x3380, 1, push esi ; VA=00624399
c3_at 0x3381, 3, add esp, strict byte -0x28 ; VA=0062439A
c3_at 0x3384, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0062439D
c3_at 0x3386, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0062439F
c3_at 0x3388, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006243A1
c3_at 0x338a, 5, call near 0x4cc5c8 ; VA=006243A3
c3_at 0x338f, 3, mov eax, dword [byte eax + 0x44] ; VA=006243A8
c3_at 0x3392, 4, lea edx, [byte esp + 0x10] ; VA=006243AB
c3_at 0x3396, 5, call near 0x890d28 ; VA=006243AF
c3_at 0x339b, 3, lea edx, [byte esi + 0x5c] ; VA=006243B4
c3_at 0x339e, 4, lea eax, [byte esp + 0x10] ; VA=006243B7
c3_at 0x33a2, 5, call near 0x5103e0 ; VA=006243BB
c3_at 0x33a7, 4, fstp dword [byte esp + 4] ; VA=006243C0
c3_at 0x33ab, 1, wait ; VA=006243C4
c3_at 0x33ac, 4, fld dword [byte esp + 4] ; VA=006243C5
c3_at 0x33b0, 6, fcomp dword [dword 0x624478] ; VA=006243C9
c3_at 0x33b6, 2, fnstsw ax ; VA=006243CF
c3_at 0x33b8, 1, sahf ; VA=006243D1
c3_at 0x33b9, 6, jbe near 0x62446f ; VA=006243D2
c3_at 0x33bf, 3, fld dword [byte esi + 0x50] ; VA=006243D8
c3_at 0x33c2, 6, fcomp dword [dword 0x624478] ; VA=006243DB
c3_at 0x33c8, 2, fnstsw ax ; VA=006243E1
c3_at 0x33ca, 1, sahf ; VA=006243E3
c3_at 0x33cb, 6, jbe near 0x62446f ; VA=006243E4
c3_at 0x33d1, 4, fld dword [byte esp + 4] ; VA=006243EA
c3_at 0x33d5, 3, fdiv dword [byte esi + 0x50] ; VA=006243EE
c3_at 0x33d8, 3, fstp dword [esp] ; VA=006243F1
c3_at 0x33db, 1, wait ; VA=006243F4
c3_at 0x33dc, 4, mov eax, dword [byte esp + 0x14] ; VA=006243F5
c3_at 0x33e0, 4, mov dword [byte esp + 8], eax ; VA=006243F9
c3_at 0x33e4, 3, mov eax, dword [byte esi + 0x60] ; VA=006243FD
c3_at 0x33e7, 4, mov dword [byte esp + 0xc], eax ; VA=00624400
c3_at 0x33eb, 3, fld dword [esp] ; VA=00624404
c3_at 0x33ee, 2, fmul st0 ; VA=00624407
c3_at 0x33f0, 3, fmul dword [byte esi + 0x3c] ; VA=00624409
c3_at 0x33f3, 6, fdiv dword [dword 0x62447c] ; VA=0062440C
c3_at 0x33f9, 4, fld dword [byte esp + 0xc] ; VA=00624412
c3_at 0x33fd, 4, fsub dword [byte esp + 8] ; VA=00624416
c3_at 0x3401, 2, faddp st1 ; VA=0062441A
c3_at 0x3403, 3, fdiv dword [esp] ; VA=0062441C
c3_at 0x3406, 3, fstp dword [byte esi + 0x14] ; VA=0062441F
c3_at 0x3409, 1, wait ; VA=00624422
c3_at 0x340a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00624423
c3_at 0x340c, 3, mov dword [byte esi + 0x10], eax ; VA=00624425
c3_at 0x340f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00624428
c3_at 0x3411, 3, mov dword [byte esi + 0x54], eax ; VA=0062442A
c3_at 0x3414, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0062442D
c3_at 0x3416, 3, mov dword [byte esi + 0x1c], eax ; VA=0062442F
c3_at 0x3419, 4, lea ecx, [byte esp + 0x1c] ; VA=00624432
c3_at 0x341d, 4, lea edx, [byte esp + 0x10] ; VA=00624436
c3_at 0x3421, 3, lea eax, [byte esi + 0x5c] ; VA=0062443A
c3_at 0x3424, 5, call near 0x4a2504 ; VA=0062443D
c3_at 0x3429, 4, mov eax, dword [byte esp + 0x1c] ; VA=00624442
c3_at 0x342d, 3, mov dword [byte esi + 0x28], eax ; VA=00624446
c3_at 0x3430, 4, mov eax, dword [byte esp + 0x20] ; VA=00624449
c3_at 0x3434, 3, mov dword [byte esi + 0x2c], eax ; VA=0062444D
c3_at 0x3437, 4, mov eax, dword [byte esp + 0x24] ; VA=00624450
c3_at 0x343b, 3, mov dword [byte esi + 0x30], eax ; VA=00624454
c3_at 0x343e, 4, fld dword [byte esp + 4] ; VA=00624457
c3_at 0x3442, 3, fmul dword [byte esi + 0x14] ; VA=0062445B
c3_at 0x3445, 3, fdiv dword [byte esi + 0x50] ; VA=0062445E
c3_at 0x3448, 3, fstp dword [byte esi + 0x2c] ; VA=00624461
c3_at 0x344b, 1, wait ; VA=00624464
c3_at 0x344c, 3, lea eax, [byte esi + 0x28] ; VA=00624465
c3_at 0x344f, 5, call near 0x4a328c ; VA=00624468
c3_at 0x3454, 2, mov bl, strict byte 1 ; VA=0062446D
c3_at 0x3456, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062446F
c3_at 0x3458, 3, add esp, strict byte 0x28 ; VA=00624471
c3_at 0x345b, 1, pop esi ; VA=00624474
c3_at 0x345c, 1, pop ebx ; VA=00624475
c3_at 0x345d, 1, ret ; VA=00624476
    db C3AlignZero30 ; zero alignment before literal Single 0.0 read by Pascal 0x624398+51 (game-template-bodies-79-20261123)
opaque 0x345f, 0x223878, 0x7cf
    db C3AlignZero30 ; zero alignment before literal Single 1.0 read by Pascal 0x624480+55 (game-template-bodies-114-20261123)
opaque 0x3c2f, 0x224048, 0x16
    dw C3AlignZero30 ; zero alignment before literal Bytes b6696caf05bd3786eb3f read by Pascal 0x624480+746 (game-template-bodies-114-20261123)
opaque 0x3c47, 0x224060, 0xa
    dw C3AlignZero30 ; zero alignment before literal Single 4.0 read by Pascal 0x624480+1005 (game-template-bodies-114-20261123)
opaque 0x3c53, 0x22406c, 0xe
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00624480 before sub_00624C7C
opaque 0x3c63, 0x22407c, 0x3d0
c3_at 0x4033, 1, push ebx ; VA=0062504C
c3_at 0x4034, 1, push esi ; VA=0062504D
c3_at 0x4035, 3, add esp, strict byte -0x40 ; VA=0062504E
c3_at 0x4038, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=00625051
c3_at 0x403a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00625053
c3_at 0x403c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00625055
c3_at 0x403e, 3, mov eax, dword [byte ebx + 0xc] ; VA=00625057
c3_at 0x4041, 5, call near 0x89dd90 ; VA=0062505A
c3_at 0x4046, 2, c3rr 0x8b, edx, esp ; mov edx, esp ; VA=0062505F
c3_at 0x4048, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00625061
c3_at 0x404a, 5, call near 0x4cc268 ; VA=00625063
c3_at 0x404f, 2, c3rr 0x8b, edx, esp ; mov edx, esp ; VA=00625068
c3_at 0x4051, 3, mov eax, dword [byte ebx + 0x10] ; VA=0062506A
c3_at 0x4054, 5, call near 0x4aa38c ; VA=0062506D
c3_at 0x4059, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=00625072
c3_at 0x4060, 3, add esp, strict byte 0x40 ; VA=00625079
c3_at 0x4063, 1, pop esi ; VA=0062507C
c3_at 0x4064, 1, pop ebx ; VA=0062507D
c3_at 0x4065, 1, ret ; VA=0062507E
opaque 0x4066, 0x22447f, 0x1
c3_at 0x4067, 1, push ebx ; VA=00625080
c3_at 0x4068, 1, push esi ; VA=00625081
c3_at 0x4069, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00625082
c3_at 0x406b, 3, mov eax, dword [byte ebx + 0xc] ; VA=00625084
c3_at 0x406e, 5, call near 0x89df38 ; VA=00625087
c3_at 0x4073, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0062508C
c3_at 0x4075, 3, cmp esi, strict byte -1 ; VA=0062508E
c3_at 0x4078, 2, je short 0x6250a7 ; VA=00625091
c3_at 0x407a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00625093
c3_at 0x407c, 3, mov eax, dword [byte ebx + 0xc] ; VA=00625095
c3_at 0x407f, 5, call near 0x89de54 ; VA=00625098
c3_at 0x4084, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062509D
c3_at 0x4086, 3, mov eax, dword [byte ebx + 0x10] ; VA=0062509F
c3_at 0x4089, 5, call near 0x4a96e8 ; VA=006250A2
c3_at 0x408e, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=006250A7
c3_at 0x4095, 1, pop esi ; VA=006250AE
c3_at 0x4096, 1, pop ebx ; VA=006250AF
c3_at 0x4097, 1, ret ; VA=006250B0
opaque 0x4098, 0x2244b1, 0x3
c3_at 0x409b, 1, push ebx ; VA=006250B4
c3_at 0x409c, 1, push esi ; VA=006250B5
c3_at 0x409d, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=006250B6
c3_at 0x409f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006250B8
c3_at 0x40a1, 3, cmp esi, strict byte -1 ; VA=006250BA
c3_at 0x40a4, 2, jle short 0x6250db ; VA=006250BD
c3_at 0x40a6, 3, mov eax, dword [byte ebx + 0xc] ; VA=006250BF
c3_at 0x40a9, 3, cmp esi, dword [byte eax + 0xc] ; VA=006250C2
c3_at 0x40ac, 2, jge short 0x6250db ; VA=006250C5
c3_at 0x40ae, 3, mov eax, dword [byte ebx + 0xc] ; VA=006250C7
c3_at 0x40b1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006250CA
c3_at 0x40b3, 5, call near 0x89de54 ; VA=006250CC
c3_at 0x40b8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006250D1
c3_at 0x40ba, 3, mov eax, dword [byte ebx + 0x10] ; VA=006250D3
c3_at 0x40bd, 5, call near 0x4a96e8 ; VA=006250D6
c3_at 0x40c2, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=006250DB
c3_at 0x40c9, 1, pop esi ; VA=006250E2
c3_at 0x40ca, 1, pop ebx ; VA=006250E3
c3_at 0x40cb, 1, ret ; VA=006250E4
opaque 0x40cc, 0x2244e5, 0x3
c3_at 0x40cf, 1, push ebx ; VA=006250E8
c3_at 0x40d0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006250E9
c3_at 0x40d2, 3, mov eax, dword [byte ebx + 0xc] ; VA=006250EB
c3_at 0x40d5, 2, mov edx, dword [eax] ; VA=006250EE
c3_at 0x40d7, 3, call dword [byte edx + 0x48] ; VA=006250F0
c3_at 0x40da, 3, mov eax, dword [byte ebx + 0x10] ; VA=006250F3
c3_at 0x40dd, 5, call near 0x4a96c4 ; VA=006250F6
c3_at 0x40e2, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=006250FB
c3_at 0x40e9, 1, pop ebx ; VA=00625102
c3_at 0x40ea, 1, ret ; VA=00625103
c3_at 0x40eb, 1, push ebx ; VA=00625104
c3_at 0x40ec, 1, push esi ; VA=00625105
c3_at 0x40ed, 1, push edi ; VA=00625106
c3_at 0x40ee, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=00625107
c3_at 0x40f0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00625109
c3_at 0x40f2, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=0062510B
c3_at 0x40f4, 3, mov eax, dword [byte ebx + 0xc] ; VA=0062510D
c3_at 0x40f7, 5, call near 0x89df38 ; VA=00625110
c3_at 0x40fc, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00625115
c3_at 0x40fe, 3, cmp esi, strict byte -1 ; VA=00625117
c3_at 0x4101, 2, je short 0x625139 ; VA=0062511A
c3_at 0x4103, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062511C
c3_at 0x4105, 3, mov eax, dword [byte ebx + 0xc] ; VA=0062511E
c3_at 0x4108, 5, call near 0x89de54 ; VA=00625121
c3_at 0x410d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00625126
c3_at 0x410f, 3, mov eax, dword [byte ebx + 0x10] ; VA=00625128
c3_at 0x4112, 5, call near 0x4a96e8 ; VA=0062512B
c3_at 0x4117, 2, mov dl, strict byte 1 ; VA=00625130
c3_at 0x4119, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00625132
c3_at 0x411b, 2, mov ecx, dword [eax] ; VA=00625134
c3_at 0x411d, 3, call dword [byte ecx - 4] ; VA=00625136
c3_at 0x4120, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=00625139
c3_at 0x4127, 1, pop edi ; VA=00625140
c3_at 0x4128, 1, pop esi ; VA=00625141
c3_at 0x4129, 1, pop ebx ; VA=00625142
c3_at 0x412a, 1, ret ; VA=00625143
c3_at 0x412b, 1, push ebx ; VA=00625144
c3_at 0x412c, 1, push esi ; VA=00625145
c3_at 0x412d, 1, push edi ; VA=00625146
c3_at 0x412e, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=00625147
c3_at 0x4130, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00625149
c3_at 0x4132, 3, cmp esi, strict byte -1 ; VA=0062514B
c3_at 0x4135, 2, jle short 0x62517b ; VA=0062514E
c3_at 0x4137, 3, mov eax, dword [byte ebx + 0xc] ; VA=00625150
c3_at 0x413a, 3, cmp esi, dword [byte eax + 0xc] ; VA=00625153
c3_at 0x413d, 2, jge short 0x62517b ; VA=00625156
c3_at 0x413f, 3, mov eax, dword [byte ebx + 0xc] ; VA=00625158
c3_at 0x4142, 3, mov edx, dword [byte eax + 8] ; VA=0062515B
c3_at 0x4145, 3, mov edi, dword [edx + esi*4] ; VA=0062515E
c3_at 0x4148, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00625161
c3_at 0x414a, 5, call near 0x89de54 ; VA=00625163
c3_at 0x414f, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00625168
c3_at 0x4151, 3, mov eax, dword [byte ebx + 0x10] ; VA=0062516A
c3_at 0x4154, 5, call near 0x4a96e8 ; VA=0062516D
c3_at 0x4159, 2, mov dl, strict byte 1 ; VA=00625172
c3_at 0x415b, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00625174
c3_at 0x415d, 2, mov ecx, dword [eax] ; VA=00625176
c3_at 0x415f, 3, call dword [byte ecx - 4] ; VA=00625178
c3_at 0x4162, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=0062517B
c3_at 0x4169, 1, pop edi ; VA=00625182
c3_at 0x416a, 1, pop esi ; VA=00625183
c3_at 0x416b, 1, pop ebx ; VA=00625184
c3_at 0x416c, 1, ret ; VA=00625185
opaque 0x416d, 0x224586, 0x2
c3_at 0x416f, 1, push ebx ; VA=00625188
c3_at 0x4170, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00625189
c3_at 0x4172, 3, mov eax, dword [byte ebx + 0xc] ; VA=0062518B
c3_at 0x4175, 2, mov edx, dword [eax] ; VA=0062518E
c3_at 0x4177, 3, call dword [byte edx + 0x4c] ; VA=00625190
c3_at 0x417a, 3, mov eax, dword [byte ebx + 0x10] ; VA=00625193
c3_at 0x417d, 5, call near 0x4a96c4 ; VA=00625196
c3_at 0x4182, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=0062519B
c3_at 0x4189, 1, pop ebx ; VA=006251A2
c3_at 0x418a, 1, ret ; VA=006251A3
c3_at 0x418b, 1, push ebx ; VA=006251A4
c3_at 0x418c, 1, push esi ; VA=006251A5
c3_at 0x418d, 1, push edi ; VA=006251A6
c3_at 0x418e, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=006251A7
c3_at 0x4190, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006251A9
c3_at 0x4192, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006251AB
c3_at 0x4194, 6, mov edx, dword [dword 0x6130a0] ; VA=006251AD
c3_at 0x419a, 5, call near 0x40470c ; VA=006251B3
c3_at 0x419f, 2, c3rr 0x84, al, al ; test al, al ; VA=006251B8
c3_at 0x41a1, 2, je short 0x6251e1 ; VA=006251BA
c3_at 0x41a3, 2, c3rr 0x8b, edi, esi ; mov edi, esi ; VA=006251BC
c3_at 0x41a5, 3, mov edx, dword [byte edi + 0xc] ; VA=006251BE
c3_at 0x41a8, 3, mov eax, dword [byte ebx + 0xc] ; VA=006251C1
c3_at 0x41ab, 2, mov ecx, dword [eax] ; VA=006251C4
c3_at 0x41ad, 3, call dword [byte ecx + 8] ; VA=006251C6
c3_at 0x41b0, 3, mov edx, dword [byte edi + 0x10] ; VA=006251C9
c3_at 0x41b3, 3, mov eax, dword [byte ebx + 0x10] ; VA=006251CC
c3_at 0x41b6, 2, mov ecx, dword [eax] ; VA=006251CF
c3_at 0x41b8, 3, call dword [byte ecx + 8] ; VA=006251D1
c3_at 0x41bb, 3, mov eax, dword [byte edi + 0x14] ; VA=006251D4
c3_at 0x41be, 3, mov dword [byte ebx + 0x14], eax ; VA=006251D7
c3_at 0x41c1, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=006251DA
c3_at 0x41c8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006251E1
c3_at 0x41ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006251E3
c3_at 0x41cc, 5, call near 0x4c43e0 ; VA=006251E5
c3_at 0x41d1, 1, pop edi ; VA=006251EA
c3_at 0x41d2, 1, pop esi ; VA=006251EB
c3_at 0x41d3, 1, pop ebx ; VA=006251EC
c3_at 0x41d4, 1, ret ; VA=006251ED
opaque 0x41d5, 0x2245ee, 0x2
c3_at 0x41d7, 1, push ebp ; VA=006251F0
c3_at 0x41d8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006251F1
c3_at 0x41da, 1, push ecx ; VA=006251F3
c3_at 0x41db, 1, push ebx ; VA=006251F4
c3_at 0x41dc, 1, push esi ; VA=006251F5
c3_at 0x41dd, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=006251F6
c3_at 0x41df, 2, je short 0x625202 ; VA=006251F8
c3_at 0x41e1, 3, add esp, strict byte -0x10 ; VA=006251FA
c3_at 0x41e4, 5, call near 0x4048ec ; VA=006251FD
c3_at 0x41e9, 3, mov byte [byte ebp - 1], dl ; VA=00625202
c3_at 0x41ec, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00625205
c3_at 0x41ee, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00625207
c3_at 0x41f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00625209
c3_at 0x41f2, 5, call near 0x4cc518 ; VA=0062520B
c3_at 0x41f7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00625210
c3_at 0x41f9, 3, mov dword [byte ebx + 0x14], eax ; VA=00625212
c3_at 0x41fc, 2, mov dl, strict byte 1 ; VA=00625215
c3_at 0x41fe, 5, mov eax, dword [dword 0x89d1dc] ; VA=00625217
c3_at 0x4203, 5, call near 0x89dd0c ; VA=0062521C
c3_at 0x4208, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00625221
c3_at 0x420a, 3, mov dword [byte ebx + 0xc], esi ; VA=00625223
c3_at 0x420d, 4, mov byte [byte esi + 0x18], strict byte 0 ; VA=00625226
c3_at 0x4211, 2, mov dl, strict byte 1 ; VA=0062522A
c3_at 0x4213, 5, mov eax, dword [dword 0x4a8b9c] ; VA=0062522C
c3_at 0x4218, 5, call near 0x4aa304 ; VA=00625231
c3_at 0x421d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00625236
c3_at 0x421f, 3, mov dword [byte ebx + 0x10], esi ; VA=00625238
c3_at 0x4222, 4, mov byte [byte esi + 0x19], strict byte 0 ; VA=0062523B
c3_at 0x4226, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=0062523F
c3_at 0x422d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00625246
c3_at 0x422f, 4, cmp byte [byte ebp - 1], strict byte 0 ; VA=00625248
c3_at 0x4233, 2, je short 0x62525d ; VA=0062524C
c3_at 0x4235, 5, call near 0x404944 ; VA=0062524E
c3_at 0x423a, 7, pop dword fs:[dword 0] ; VA=00625253
c3_at 0x4241, 3, add esp, strict byte 0xc ; VA=0062525A
c3_at 0x4244, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062525D
c3_at 0x4246, 1, pop esi ; VA=0062525F
c3_at 0x4247, 1, pop ebx ; VA=00625260
c3_at 0x4248, 1, pop ecx ; VA=00625261
c3_at 0x4249, 1, pop ebp ; VA=00625262
c3_at 0x424a, 1, ret ; VA=00625263
opaque 0x424b, 0x224664, 0x188
c3_at 0x43d3, 1, push ebx ; VA=006253EC
c3_at 0x43d4, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=006253ED
c3_at 0x43d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006253EF
c3_at 0x43d8, 5, mov edx, strict dword 0x625408 ; VA=006253F1
c3_at 0x43dd, 5, call near 0x405454 ; VA=006253F6
c3_at 0x43e2, 1, pop ebx ; VA=006253FB
c3_at 0x43e3, 1, ret ; VA=006253FC
opaque 0x43e4, 0x2247fd, 0x29
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006253EC before sub_00625428
c3_at 0x440f, 1, push ebx ; VA=00625428
c3_at 0x4410, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00625429
c3_at 0x4412, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062542B
c3_at 0x4414, 5, mov edx, strict dword 0x625444 ; VA=0062542D
c3_at 0x4419, 5, call near 0x405454 ; VA=00625432
c3_at 0x441e, 1, pop ebx ; VA=00625437
c3_at 0x441f, 1, ret ; VA=00625438
opaque 0x4420, 0x224839, 0x29
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00625428 before sub_00625464
c3_at 0x444b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00625464
c3_at 0x444d, 1, ret ; VA=00625466
opaque 0x444e, 0x224867, 0x1
c3_at 0x444f, 1, push ebx ; VA=00625468
c3_at 0x4450, 1, push esi ; VA=00625469
c3_at 0x4451, 1, push edi ; VA=0062546A
c3_at 0x4452, 2, c3rr 0x8b, edi, ecx ; mov edi, ecx ; VA=0062546B
c3_at 0x4454, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=0062546D
c3_at 0x4456, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062546F
c3_at 0x4458, 5, mov edx, strict dword 0x625548 ; VA=00625471
c3_at 0x445d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00625476
c3_at 0x445f, 5, call near 0x40be30 ; VA=00625478
c3_at 0x4464, 2, c3rr 0x84, al, al ; test al, al ; VA=0062547D
c3_at 0x4466, 2, je short 0x62548f ; VA=0062547F
c3_at 0x4468, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00625481
c3_at 0x446a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00625483
c3_at 0x446c, 5, call near 0x62504c ; VA=00625485
c3_at 0x4471, 5, jmp near 0x625533 ; VA=0062548A
c3_at 0x4476, 5, mov edx, strict dword 0x62555c ; VA=0062548F
c3_at 0x447b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00625494
c3_at 0x447d, 5, call near 0x40be30 ; VA=00625496
c3_at 0x4482, 2, c3rr 0x84, al, al ; test al, al ; VA=0062549B
c3_at 0x4484, 2, je short 0x6254a7 ; VA=0062549D
c3_at 0x4486, 3, mov dword [byte ebx + 0x14], edi ; VA=0062549F
c3_at 0x4489, 5, jmp near 0x625533 ; VA=006254A2
c3_at 0x448e, 5, mov edx, strict dword 0x625574 ; VA=006254A7
c3_at 0x4493, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006254AC
c3_at 0x4495, 5, call near 0x40be30 ; VA=006254AE
c3_at 0x449a, 2, c3rr 0x84, al, al ; test al, al ; VA=006254B3
c3_at 0x449c, 2, je short 0x6254c2 ; VA=006254B5
c3_at 0x449e, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006254B7
c3_at 0x44a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006254B9
c3_at 0x44a2, 5, call near 0x625104 ; VA=006254BB
c3_at 0x44a7, 2, jmp short 0x625533 ; VA=006254C0
c3_at 0x44a9, 5, mov edx, strict dword 0x625594 ; VA=006254C2
c3_at 0x44ae, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006254C7
c3_at 0x44b0, 5, call near 0x40be30 ; VA=006254C9
c3_at 0x44b5, 2, c3rr 0x84, al, al ; test al, al ; VA=006254CE
c3_at 0x44b7, 2, je short 0x6254dd ; VA=006254D0
c3_at 0x44b9, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006254D2
c3_at 0x44bb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006254D4
c3_at 0x44bd, 5, call near 0x625144 ; VA=006254D6
c3_at 0x44c2, 2, jmp short 0x625533 ; VA=006254DB
c3_at 0x44c4, 5, mov edx, strict dword 0x6255b4 ; VA=006254DD
c3_at 0x44c9, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006254E2
c3_at 0x44cb, 5, call near 0x40be30 ; VA=006254E4
c3_at 0x44d0, 2, c3rr 0x84, al, al ; test al, al ; VA=006254E9
c3_at 0x44d2, 2, je short 0x6254f6 ; VA=006254EB
c3_at 0x44d4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006254ED
c3_at 0x44d6, 5, call near 0x625188 ; VA=006254EF
c3_at 0x44db, 2, jmp short 0x625533 ; VA=006254F4
c3_at 0x44dd, 5, mov edx, strict dword 0x6255cc ; VA=006254F6
c3_at 0x44e2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006254FB
c3_at 0x44e4, 5, call near 0x40be30 ; VA=006254FD
c3_at 0x44e9, 2, c3rr 0x84, al, al ; test al, al ; VA=00625502
c3_at 0x44eb, 2, je short 0x625511 ; VA=00625504
c3_at 0x44ed, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00625506
c3_at 0x44ef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00625508
c3_at 0x44f1, 5, call near 0x625080 ; VA=0062550A
c3_at 0x44f6, 2, jmp short 0x625533 ; VA=0062550F
c3_at 0x44f8, 5, mov edx, strict dword 0x6255e4 ; VA=00625511
c3_at 0x44fd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00625516
c3_at 0x44ff, 5, call near 0x40be30 ; VA=00625518
c3_at 0x4504, 2, c3rr 0x84, al, al ; test al, al ; VA=0062551D
c3_at 0x4506, 2, je short 0x62552c ; VA=0062551F
c3_at 0x4508, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00625521
c3_at 0x450a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00625523
c3_at 0x450c, 5, call near 0x6250b4 ; VA=00625525
c3_at 0x4511, 2, jmp short 0x625533 ; VA=0062552A
c3_at 0x4513, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062552C
c3_at 0x4515, 5, call near 0x6250e8 ; VA=0062552E
c3_at 0x451a, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=00625533
c3_at 0x4521, 1, pop edi ; VA=0062553A
c3_at 0x4522, 1, pop esi ; VA=0062553B
c3_at 0x4523, 1, pop ebx ; VA=0062553C
c3_at 0x4524, 1, ret ; VA=0062553D
opaque 0x4525, 0x22493e, 0xb3
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00625468 before sub_006255F4
opaque 0x45db, 0x2249f4, 0x6d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006255F4 before sub_00625664
opaque 0x464b, 0x224a64, 0x39
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00625664 before sub_006256A0
opaque 0x4687, 0x224aa0, 0x3d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006256A0 before sub_006256E0
c3_at 0x46c7, 3, mov eax, dword [byte eax + 0xc] ; VA=006256E0
c3_at 0x46ca, 3, mov eax, dword [byte eax + 8] ; VA=006256E3
c3_at 0x46cd, 3, mov eax, dword [eax + edx*4] ; VA=006256E6
c3_at 0x46d0, 1, ret ; VA=006256E9
opaque 0x46d1, 0x224aea, 0x2
c3_at 0x46d3, 3, mov eax, dword [byte eax + 0xc] ; VA=006256EC
c3_at 0x46d6, 3, mov eax, dword [byte eax + 0xc] ; VA=006256EF
c3_at 0x46d9, 1, ret ; VA=006256F2
opaque 0x46da, 0x224af3, 0x1
c3_at 0x46db, 1, push ebp ; VA=006256F4
c3_at 0x46dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006256F5
c3_at 0x46de, 3, add esp, strict byte -0x2c ; VA=006256F7
c3_at 0x46e1, 1, push ebx ; VA=006256FA
c3_at 0x46e2, 1, push esi ; VA=006256FB
c3_at 0x46e3, 1, push edi ; VA=006256FC
c3_at 0x46e4, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006256FD
c3_at 0x46e6, 3, mov dword [byte ebp - 0x2c], ecx ; VA=006256FF
c3_at 0x46e9, 3, mov dword [byte ebp - 0x28], ecx ; VA=00625702
c3_at 0x46ec, 3, mov dword [byte ebp - 0x24], ecx ; VA=00625705
c3_at 0x46ef, 3, mov dword [byte ebp - 0x18], ecx ; VA=00625708
c3_at 0x46f2, 3, mov dword [byte ebp - 0x1c], ecx ; VA=0062570B
c3_at 0x46f5, 3, mov dword [byte ebp - 4], edx ; VA=0062570E
c3_at 0x46f8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00625711
c3_at 0x46fa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00625713
c3_at 0x46fc, 1, push ebp ; VA=00625715
c3_at 0x46fd, 5, push strict dword 0x6259f2 ; VA=00625716
c3_at 0x4702, 3, push dword fs:[eax] ; VA=0062571B
c3_at 0x4705, 3, mov dword fs:[eax], esp ; VA=0062571E
c3_at 0x4708, 4, mov byte [byte ebp - 5], strict byte 0 ; VA=00625721
c3_at 0x470c, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=00625725
c3_at 0x4710, 6, je near 0x6259ca ; VA=00625729
c3_at 0x4716, 3, lea eax, [byte ebp - 0x24] ; VA=0062572F
c3_at 0x4719, 1, push eax ; VA=00625732
c3_at 0x471a, 3, mov ecx, dword [byte ebx + 8] ; VA=00625733
c3_at 0x471d, 5, mov edx, strict dword 0x625a0c ; VA=00625736
c3_at 0x4722, 3, mov eax, dword [byte ebp - 4] ; VA=0062573B
c3_at 0x4725, 5, call near 0x896bac ; VA=0062573E
c3_at 0x472a, 3, mov edx, dword [byte ebp - 0x24] ; VA=00625743
c3_at 0x472d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00625746
c3_at 0x472f, 2, mov ecx, dword [eax] ; VA=00625748
c3_at 0x4731, 3, call dword [byte ecx + 0xc] ; VA=0062574A
c3_at 0x4734, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062574D
c3_at 0x4736, 5, call near 0x6250e8 ; VA=0062574F
c3_at 0x473b, 5, mov edx, strict dword 0x625a1c ; VA=00625754
c3_at 0x4740, 3, mov eax, dword [byte ebp - 4] ; VA=00625759
c3_at 0x4743, 5, call near 0x8959f8 ; VA=0062575C
c3_at 0x4748, 3, mov dword [byte ebp - 0x14], eax ; VA=00625761
c3_at 0x474b, 4, cmp dword [byte ebp - 0x14], strict byte 0 ; VA=00625764
c3_at 0x474f, 6, je near 0x6258a6 ; VA=00625768
c3_at 0x4755, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062576E
c3_at 0x4757, 5, call near 0x4cc5c8 ; VA=00625770
c3_at 0x475c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00625775
c3_at 0x475e, 6, je near 0x6258a6 ; VA=00625777
c3_at 0x4764, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062577D
c3_at 0x4766, 5, call near 0x4cc5c8 ; VA=0062577F
c3_at 0x476b, 6, mov edx, dword [dword 0x7c3160] ; VA=00625784
c3_at 0x4771, 5, call near 0x40470c ; VA=0062578A
c3_at 0x4776, 2, c3rr 0x84, al, al ; test al, al ; VA=0062578F
c3_at 0x4778, 6, je near 0x6258a6 ; VA=00625791
c3_at 0x477e, 3, mov eax, dword [byte ebp - 0x14] ; VA=00625797
c3_at 0x4781, 5, call near 0x8959b0 ; VA=0062579A
c3_at 0x4786, 1, dec eax ; VA=0062579F
c3_at 0x4787, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006257A0
c3_at 0x4789, 6, jl near 0x6258a6 ; VA=006257A2
c3_at 0x478f, 1, inc eax ; VA=006257A8
c3_at 0x4790, 3, mov dword [byte ebp - 0x20], eax ; VA=006257A9
c3_at 0x4793, 7, mov dword [byte ebp - 0xc], strict dword 0 ; VA=006257AC
c3_at 0x479a, 3, mov edx, dword [byte ebp - 0xc] ; VA=006257B3
c3_at 0x479d, 3, mov eax, dword [byte ebp - 0x14] ; VA=006257B6
c3_at 0x47a0, 5, call near 0x895d5c ; VA=006257B9
c3_at 0x47a5, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006257BE
c3_at 0x47a7, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=006257C0
c3_at 0x47a9, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006257C2
c3_at 0x47ab, 5, mov edx, strict dword 0x625a2c ; VA=006257C4
c3_at 0x47b0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006257C9
c3_at 0x47b2, 5, call near 0x8967b4 ; VA=006257CB
c3_at 0x47b7, 3, mov byte [byte ebp - 6], al ; VA=006257D0
c3_at 0x47ba, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006257D3
c3_at 0x47bc, 5, mov edx, strict dword 0x625a3c ; VA=006257D5
c3_at 0x47c1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006257DA
c3_at 0x47c3, 5, call near 0x896a8c ; VA=006257DC
c3_at 0x47c8, 3, mov dword [byte ebp - 0x10], eax ; VA=006257E1
c3_at 0x47cb, 3, lea eax, [byte ebp - 0x1c] ; VA=006257E4
c3_at 0x47ce, 1, push eax ; VA=006257E7
c3_at 0x47cf, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006257E8
c3_at 0x47d1, 5, mov edx, strict dword 0x625a4c ; VA=006257EA
c3_at 0x47d6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006257EF
c3_at 0x47d8, 5, call near 0x896bac ; VA=006257F1
c3_at 0x47dd, 3, lea eax, [byte ebp - 0x18] ; VA=006257F6
c3_at 0x47e0, 1, push eax ; VA=006257F9
c3_at 0x47e1, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006257FA
c3_at 0x47e3, 5, mov edx, strict dword 0x625a60 ; VA=006257FC
c3_at 0x47e8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00625801
c3_at 0x47ea, 5, call near 0x896bac ; VA=00625803
c3_at 0x47ef, 4, cmp dword [byte ebp - 0x1c], strict byte 0 ; VA=00625808
c3_at 0x47f3, 3, setne al ; VA=0062580C
c3_at 0x47f6, 3, and al, byte [byte ebp - 6] ; VA=0062580F
c3_at 0x47f9, 2, je short 0x625829 ; VA=00625812
c3_at 0x47fb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00625814
c3_at 0x47fd, 5, call near 0x4cc5c8 ; VA=00625816
c3_at 0x4802, 2, mov cl, strict byte 1 ; VA=0062581B
c3_at 0x4804, 3, mov edx, dword [byte ebp - 0x1c] ; VA=0062581D
c3_at 0x4807, 5, call near 0x7ccd38 ; VA=00625820
c3_at 0x480c, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00625825
c3_at 0x480e, 2, jmp short 0x62588d ; VA=00625827
c3_at 0x4810, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00625829
c3_at 0x4812, 5, call near 0x4cc5c8 ; VA=0062582B
c3_at 0x4817, 3, lea edx, [byte ebp - 0x28] ; VA=00625830
c3_at 0x481a, 5, call near 0x7c7d48 ; VA=00625833
c3_at 0x481f, 3, mov edx, dword [byte ebp - 0x28] ; VA=00625838
c3_at 0x4822, 3, mov eax, dword [byte ebp - 0x1c] ; VA=0062583B
c3_at 0x4825, 5, call near 0x40be30 ; VA=0062583E
c3_at 0x482a, 2, c3rr 0x84, al, al ; test al, al ; VA=00625843
c3_at 0x482c, 2, je short 0x625852 ; VA=00625845
c3_at 0x482e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00625847
c3_at 0x4830, 5, call near 0x4cc5c8 ; VA=00625849
c3_at 0x4835, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0062584E
c3_at 0x4837, 2, jmp short 0x62588d ; VA=00625850
c3_at 0x4839, 4, cmp dword [byte ebp - 0x10], strict byte 0 ; VA=00625852
c3_at 0x483d, 2, jle short 0x625870 ; VA=00625856
c3_at 0x483f, 5, mov eax, dword [dword 0x8fc414] ; VA=00625858
c3_at 0x4844, 2, mov eax, dword [eax] ; VA=0062585D
c3_at 0x4846, 5, call near 0x710238 ; VA=0062585F
c3_at 0x484b, 3, mov edx, dword [byte ebp - 0x10] ; VA=00625864
c3_at 0x484e, 5, call near 0x828528 ; VA=00625867
c3_at 0x4853, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0062586C
c3_at 0x4855, 2, jmp short 0x62588d ; VA=0062586E
c3_at 0x4857, 4, cmp dword [byte ebp - 0x1c], strict byte 0 ; VA=00625870
c3_at 0x485b, 2, je short 0x62588d ; VA=00625874
c3_at 0x485d, 5, mov eax, dword [dword 0x8fc414] ; VA=00625876
c3_at 0x4862, 2, mov eax, dword [eax] ; VA=0062587B
c3_at 0x4864, 3, mov eax, dword [byte eax + 0x60] ; VA=0062587D
c3_at 0x4867, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=00625880
c3_at 0x486a, 3, mov edx, dword [byte ebp - 0x18] ; VA=00625883
c3_at 0x486d, 5, call near 0x78f998 ; VA=00625886
c3_at 0x4872, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0062588B
c3_at 0x4874, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=0062588D
c3_at 0x4876, 2, je short 0x62589a ; VA=0062588F
c3_at 0x4878, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=00625891
c3_at 0x487a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00625893
c3_at 0x487c, 5, call near 0x62504c ; VA=00625895
c3_at 0x4881, 3, inc dword [byte ebp - 0xc] ; VA=0062589A
c3_at 0x4884, 3, dec dword [byte ebp - 0x20] ; VA=0062589D
c3_at 0x4887, 6, jne near 0x6257b3 ; VA=006258A0
c3_at 0x488d, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006258A6
c3_at 0x488f, 5, mov edx, strict dword 0x625a74 ; VA=006258A8
c3_at 0x4894, 3, mov eax, dword [byte ebp - 4] ; VA=006258AD
c3_at 0x4897, 5, call near 0x8967b4 ; VA=006258B0
c3_at 0x489c, 3, mov byte [byte ebp - 6], al ; VA=006258B5
c3_at 0x489f, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006258B8
c3_at 0x48a1, 5, mov edx, strict dword 0x625a8c ; VA=006258BA
c3_at 0x48a6, 3, mov eax, dword [byte ebp - 4] ; VA=006258BF
c3_at 0x48a9, 5, call near 0x896a8c ; VA=006258C2
c3_at 0x48ae, 3, mov dword [byte ebp - 0x10], eax ; VA=006258C7
c3_at 0x48b1, 3, lea eax, [byte ebp - 0x1c] ; VA=006258CA
c3_at 0x48b4, 1, push eax ; VA=006258CD
c3_at 0x48b5, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006258CE
c3_at 0x48b7, 5, mov edx, strict dword 0x625aa0 ; VA=006258D0
c3_at 0x48bc, 3, mov eax, dword [byte ebp - 4] ; VA=006258D5
c3_at 0x48bf, 5, call near 0x896bac ; VA=006258D8
c3_at 0x48c4, 3, lea eax, [byte ebp - 0x18] ; VA=006258DD
c3_at 0x48c7, 1, push eax ; VA=006258E0
c3_at 0x48c8, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006258E1
c3_at 0x48ca, 5, mov edx, strict dword 0x625ab8 ; VA=006258E3
c3_at 0x48cf, 3, mov eax, dword [byte ebp - 4] ; VA=006258E8
c3_at 0x48d2, 5, call near 0x896bac ; VA=006258EB
c3_at 0x48d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006258F0
c3_at 0x48d9, 5, call near 0x4cc5c8 ; VA=006258F2
c3_at 0x48de, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006258F7
c3_at 0x48e0, 6, je near 0x6259b5 ; VA=006258F9
c3_at 0x48e6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006258FF
c3_at 0x48e8, 5, call near 0x4cc5c8 ; VA=00625901
c3_at 0x48ed, 6, mov edx, dword [dword 0x7c3160] ; VA=00625906
c3_at 0x48f3, 5, call near 0x40470c ; VA=0062590C
c3_at 0x48f8, 2, c3rr 0x84, al, al ; test al, al ; VA=00625911
c3_at 0x48fa, 6, je near 0x6259b5 ; VA=00625913
c3_at 0x4900, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=00625919
c3_at 0x4902, 4, cmp dword [byte ebp - 0x1c], strict byte 0 ; VA=0062591B
c3_at 0x4906, 3, setne al ; VA=0062591F
c3_at 0x4909, 3, and al, byte [byte ebp - 6] ; VA=00625922
c3_at 0x490c, 2, je short 0x62593c ; VA=00625925
c3_at 0x490e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00625927
c3_at 0x4910, 5, call near 0x4cc5c8 ; VA=00625929
c3_at 0x4915, 2, mov cl, strict byte 1 ; VA=0062592E
c3_at 0x4917, 3, mov edx, dword [byte ebp - 0x1c] ; VA=00625930
c3_at 0x491a, 5, call near 0x7ccd38 ; VA=00625933
c3_at 0x491f, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00625938
c3_at 0x4921, 2, jmp short 0x6259a0 ; VA=0062593A
c3_at 0x4923, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062593C
c3_at 0x4925, 5, call near 0x4cc5c8 ; VA=0062593E
c3_at 0x492a, 3, lea edx, [byte ebp - 0x2c] ; VA=00625943
c3_at 0x492d, 5, call near 0x7c7d48 ; VA=00625946
c3_at 0x4932, 3, mov edx, dword [byte ebp - 0x2c] ; VA=0062594B
c3_at 0x4935, 3, mov eax, dword [byte ebp - 0x1c] ; VA=0062594E
c3_at 0x4938, 5, call near 0x40be30 ; VA=00625951
c3_at 0x493d, 2, c3rr 0x84, al, al ; test al, al ; VA=00625956
c3_at 0x493f, 2, je short 0x625965 ; VA=00625958
c3_at 0x4941, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062595A
c3_at 0x4943, 5, call near 0x4cc5c8 ; VA=0062595C
c3_at 0x4948, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00625961
c3_at 0x494a, 2, jmp short 0x6259a0 ; VA=00625963
c3_at 0x494c, 4, cmp dword [byte ebp - 0x10], strict byte 0 ; VA=00625965
c3_at 0x4950, 2, jle short 0x625983 ; VA=00625969
c3_at 0x4952, 5, mov eax, dword [dword 0x8fc414] ; VA=0062596B
c3_at 0x4957, 2, mov eax, dword [eax] ; VA=00625970
c3_at 0x4959, 5, call near 0x710238 ; VA=00625972
c3_at 0x495e, 3, mov edx, dword [byte ebp - 0x10] ; VA=00625977
c3_at 0x4961, 5, call near 0x828528 ; VA=0062597A
c3_at 0x4966, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0062597F
c3_at 0x4968, 2, jmp short 0x6259a0 ; VA=00625981
c3_at 0x496a, 4, cmp dword [byte ebp - 0x1c], strict byte 0 ; VA=00625983
c3_at 0x496e, 2, je short 0x6259a0 ; VA=00625987
c3_at 0x4970, 5, mov eax, dword [dword 0x8fc414] ; VA=00625989
c3_at 0x4975, 2, mov eax, dword [eax] ; VA=0062598E
c3_at 0x4977, 3, mov eax, dword [byte eax + 0x60] ; VA=00625990
c3_at 0x497a, 3, mov ecx, dword [byte ebp - 0x1c] ; VA=00625993
c3_at 0x497d, 3, mov edx, dword [byte ebp - 0x18] ; VA=00625996
c3_at 0x4980, 5, call near 0x78f998 ; VA=00625999
c3_at 0x4985, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0062599E
c3_at 0x4987, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006259A0
c3_at 0x4989, 2, je short 0x6259a9 ; VA=006259A2
c3_at 0x498b, 3, mov dword [byte ebx + 0x14], edi ; VA=006259A4
c3_at 0x498e, 2, jmp short 0x6259bf ; VA=006259A7
c3_at 0x4990, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006259A9
c3_at 0x4992, 5, call near 0x4cc5c8 ; VA=006259AB
c3_at 0x4997, 3, mov dword [byte ebx + 0x14], eax ; VA=006259B0
c3_at 0x499a, 2, jmp short 0x6259bf ; VA=006259B3
c3_at 0x499c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006259B5
c3_at 0x499e, 5, call near 0x4cc5c8 ; VA=006259B7
c3_at 0x49a3, 3, mov dword [byte ebx + 0x14], eax ; VA=006259BC
c3_at 0x49a6, 7, mov dword [byte ebx + 0x18], strict dword 0xffffffff ; VA=006259BF
c3_at 0x49ad, 4, mov byte [byte ebp - 5], strict byte 1 ; VA=006259C6
c3_at 0x49b1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006259CA
c3_at 0x49b3, 1, pop edx ; VA=006259CC
c3_at 0x49b4, 1, pop ecx ; VA=006259CD
c3_at 0x49b5, 1, pop ecx ; VA=006259CE
c3_at 0x49b6, 3, mov dword fs:[eax], edx ; VA=006259CF
c3_at 0x49b9, 5, push strict dword 0x6259f9 ; VA=006259D2
c3_at 0x49be, 3, lea eax, [byte ebp - 0x2c] ; VA=006259D7
c3_at 0x49c1, 5, mov edx, strict dword 3 ; VA=006259DA
c3_at 0x49c6, 5, call near 0x405424 ; VA=006259DF
c3_at 0x49cb, 3, lea eax, [byte ebp - 0x1c] ; VA=006259E4
c3_at 0x49ce, 5, mov edx, strict dword 2 ; VA=006259E7
c3_at 0x49d3, 5, call near 0x405424 ; VA=006259EC
c3_at 0x49d8, 1, ret ; VA=006259F1
opaque 0x49d9, 0x224df2, 0x4b2
c3_at 0x4e8b, 1, push ebp ; VA=00625EA4
c3_at 0x4e8c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00625EA5
c3_at 0x4e8e, 3, add esp, strict byte -0x1c ; VA=00625EA7
c3_at 0x4e91, 1, push ebx ; VA=00625EAA
c3_at 0x4e92, 1, push esi ; VA=00625EAB
c3_at 0x4e93, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=00625EAC
c3_at 0x4e95, 2, je short 0x625eb8 ; VA=00625EAE
c3_at 0x4e97, 3, add esp, strict byte -0x10 ; VA=00625EB0
c3_at 0x4e9a, 5, call near 0x4048ec ; VA=00625EB3
c3_at 0x4e9f, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00625EB8
c3_at 0x4ea1, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00625EBA
c3_at 0x4ea3, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00625EBC
c3_at 0x4ea5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00625EBE
c3_at 0x4ea7, 5, call near 0x4cc518 ; VA=00625EC0
c3_at 0x4eac, 7, mov dword [byte esi + 0xc], strict dword 0x3f800000 ; VA=00625EC5
c3_at 0x4eb3, 5, push strict dword 0x3f800000 ; VA=00625ECC
c3_at 0x4eb8, 2, push strict byte 0 ; VA=00625ED1
c3_at 0x4eba, 2, push strict byte 0 ; VA=00625ED3
c3_at 0x4ebc, 3, lea eax, [byte ebp - 0xc] ; VA=00625ED5
c3_at 0x4ebf, 5, call near 0x4a2144 ; VA=00625ED8
c3_at 0x4ec4, 3, mov eax, dword [byte ebp - 0xc] ; VA=00625EDD
c3_at 0x4ec7, 3, mov dword [byte esi + 0x10], eax ; VA=00625EE0
c3_at 0x4eca, 3, mov eax, dword [byte ebp - 8] ; VA=00625EE3
c3_at 0x4ecd, 3, mov dword [byte esi + 0x14], eax ; VA=00625EE6
c3_at 0x4ed0, 3, mov eax, dword [byte ebp - 4] ; VA=00625EE9
c3_at 0x4ed3, 3, mov dword [byte esi + 0x18], eax ; VA=00625EEC
c3_at 0x4ed6, 2, push strict byte 0 ; VA=00625EEF
c3_at 0x4ed8, 5, push strict dword 0x3f800000 ; VA=00625EF1
c3_at 0x4edd, 2, push strict byte 0 ; VA=00625EF6
c3_at 0x4edf, 3, lea eax, [byte ebp - 0xc] ; VA=00625EF8
c3_at 0x4ee2, 5, call near 0x4a2144 ; VA=00625EFB
c3_at 0x4ee7, 3, mov eax, dword [byte ebp - 0xc] ; VA=00625F00
c3_at 0x4eea, 3, mov dword [byte esi + 0x1c], eax ; VA=00625F03
c3_at 0x4eed, 3, mov eax, dword [byte ebp - 8] ; VA=00625F06
c3_at 0x4ef0, 3, mov dword [byte esi + 0x20], eax ; VA=00625F09
c3_at 0x4ef3, 3, mov eax, dword [byte ebp - 4] ; VA=00625F0C
c3_at 0x4ef6, 3, mov dword [byte esi + 0x24], eax ; VA=00625F0F
c3_at 0x4ef9, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00625F12
c3_at 0x4efb, 5, call near 0x4cc5c8 ; VA=00625F14
c3_at 0x4f00, 3, lea edx, [byte ebp - 0x1c] ; VA=00625F19
c3_at 0x4f03, 5, call near 0x4ca428 ; VA=00625F1C
c3_at 0x4f08, 3, lea eax, [byte ebp - 0x1c] ; VA=00625F21
c3_at 0x4f0b, 3, lea edx, [byte ebp - 0xc] ; VA=00625F24
c3_at 0x4f0e, 5, call near 0x4a215c ; VA=00625F27
c3_at 0x4f13, 3, mov eax, dword [byte ebp - 0xc] ; VA=00625F2C
c3_at 0x4f16, 3, mov dword [byte esi + 0x28], eax ; VA=00625F2F
c3_at 0x4f19, 3, mov eax, dword [byte ebp - 8] ; VA=00625F32
c3_at 0x4f1c, 3, mov dword [byte esi + 0x2c], eax ; VA=00625F35
c3_at 0x4f1f, 3, mov eax, dword [byte ebp - 4] ; VA=00625F38
c3_at 0x4f22, 3, mov dword [byte esi + 0x30], eax ; VA=00625F3B
c3_at 0x4f25, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00625F3E
c3_at 0x4f27, 5, call near 0x4cc5c8 ; VA=00625F40
c3_at 0x4f2c, 3, mov eax, dword [byte eax + 0x58] ; VA=00625F45
c3_at 0x4f2f, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00625F48
c3_at 0x4f31, 5, call near 0x4c9e38 ; VA=00625F4A
c3_at 0x4f36, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00625F4F
c3_at 0x4f38, 5, call near 0x4cc5c8 ; VA=00625F51
c3_at 0x4f3d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00625F56
c3_at 0x4f3f, 5, call near 0x4c9df0 ; VA=00625F58
c3_at 0x4f44, 4, mov byte [byte esi + 0x34], strict byte 1 ; VA=00625F5D
c3_at 0x4f48, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00625F61
c3_at 0x4f4a, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=00625F63
c3_at 0x4f4c, 2, je short 0x625f76 ; VA=00625F65
c3_at 0x4f4e, 5, call near 0x404944 ; VA=00625F67
c3_at 0x4f53, 7, pop dword fs:[dword 0] ; VA=00625F6C
c3_at 0x4f5a, 3, add esp, strict byte 0xc ; VA=00625F73
c3_at 0x4f5d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00625F76
c3_at 0x4f5f, 1, pop esi ; VA=00625F78
c3_at 0x4f60, 1, pop ebx ; VA=00625F79
c3_at 0x4f61, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00625F7A
c3_at 0x4f63, 1, pop ebp ; VA=00625F7C
c3_at 0x4f64, 1, ret ; VA=00625F7D
opaque 0x4f65, 0x22537e, 0x306
c3_at 0x526b, 1, push ebx ; VA=00626284
c3_at 0x526c, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00626285
c3_at 0x526e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00626287
c3_at 0x5270, 5, mov edx, strict dword 0x6262a0 ; VA=00626289
c3_at 0x5275, 5, call near 0x405454 ; VA=0062628E
c3_at 0x527a, 1, pop ebx ; VA=00626293
c3_at 0x527b, 1, ret ; VA=00626294
opaque 0x527c, 0x225695, 0x1a
    db 0x00 ; Delphi literal-pool tail fill after the pool of 00626284 before sub_006262B0
c3_at 0x5297, 1, push ebx ; VA=006262B0
c3_at 0x5298, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=006262B1
c3_at 0x529a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006262B3
c3_at 0x529c, 5, mov edx, strict dword 0x6262cc ; VA=006262B5
c3_at 0x52a1, 5, call near 0x405454 ; VA=006262BA
c3_at 0x52a6, 1, pop ebx ; VA=006262BF
c3_at 0x52a7, 1, ret ; VA=006262C0
opaque 0x52a8, 0x2256c1, 0x19
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006262B0 before sub_006262DC
c3_at 0x52c3, 2, mov al, strict byte 1 ; VA=006262DC
c3_at 0x52c5, 1, ret ; VA=006262DE
opaque 0x52c6, 0x2256df, 0x1
c3_at 0x52c7, 1, push ebx ; VA=006262E0
c3_at 0x52c8, 1, push esi ; VA=006262E1
c3_at 0x52c9, 1, push edi ; VA=006262E2
c3_at 0x52ca, 2, c3rr 0x8b, ebx, ecx ; mov ebx, ecx ; VA=006262E3
c3_at 0x52cc, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=006262E5
c3_at 0x52ce, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006262E7
c3_at 0x52d0, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006262E9
c3_at 0x52d2, 5, mov eax, strict dword 0x626308 ; VA=006262EB
c3_at 0x52d7, 5, call near 0x40be30 ; VA=006262F0
c3_at 0x52dc, 2, c3rr 0x84, al, al ; test al, al ; VA=006262F5
c3_at 0x52de, 2, je short 0x6262fc ; VA=006262F7
c3_at 0x52e0, 3, mov byte [byte edi + 0x34], bl ; VA=006262F9
c3_at 0x52e3, 1, pop edi ; VA=006262FC
c3_at 0x52e4, 1, pop esi ; VA=006262FD
c3_at 0x52e5, 1, pop ebx ; VA=006262FE
c3_at 0x52e6, 1, ret ; VA=006262FF
opaque 0x52e7, 0x225700, 0x1d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006262E0 before sub_00626320
opaque 0x5307, 0x225720, 0x112
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006263D4 before sub_00626434
opaque 0x541b, 0x225834, 0x6d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00626434 before sub_006264A4
opaque 0x548b, 0x2258a4, 0x41
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006264A4 before sub_006264E8
opaque 0x54cf, 0x2258e8, 0x62
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006264E8 before sub_0062654C
opaque 0x5533, 0x22594c, 0xd1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006265E0 before sub_00626620
opaque 0x5607, 0x225a20, 0x166
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00626620 before sub_00626788
opaque 0x576f, 0x225b88, 0x162
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00626788 before sub_006268EC
opaque 0x58d3, 0x225cec, 0x2e9
    dw C3AlignZero30 ; zero alignment before literal Single 1.0 read by Pascal 0x626a90+36 (game-template-bodies-146-20261123)
    db C3AlignZero30 ; zero alignment before literal Single 1.0 read by Pascal 0x626a90+36 (game-template-bodies-146-20261123)
opaque 0x5bbf, 0x225fd8, 0x4
c3_at 0x5bc3, 1, push ebx ; VA=00626BDC
c3_at 0x5bc4, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00626BDD
c3_at 0x5bc6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00626BDF
c3_at 0x5bc8, 5, mov edx, strict dword 0x626bf8 ; VA=00626BE1
c3_at 0x5bcd, 5, call near 0x405454 ; VA=00626BE6
c3_at 0x5bd2, 1, pop ebx ; VA=00626BEB
c3_at 0x5bd3, 1, ret ; VA=00626BEC
opaque 0x5bd4, 0x225fed, 0x1e
    db 0x00 ; Delphi literal-pool tail fill after the pool of 00626BDC before sub_00626C0C
c3_at 0x5bf3, 1, push ebx ; VA=00626C0C
c3_at 0x5bf4, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00626C0D
c3_at 0x5bf6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00626C0F
c3_at 0x5bf8, 5, mov edx, strict dword 0x626c28 ; VA=00626C11
c3_at 0x5bfd, 5, call near 0x405454 ; VA=00626C16
c3_at 0x5c02, 1, pop ebx ; VA=00626C1B
c3_at 0x5c03, 1, ret ; VA=00626C1C
opaque 0x5c04, 0x22601d, 0x1e
    db 0x00 ; Delphi literal-pool tail fill after the pool of 00626C0C before sub_00626C3C
opaque 0x5c23, 0x22603c, 0x101
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00626CDC before sub_00626D40
opaque 0x5d27, 0x226140, 0x6d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00626D40 before ReadScalar
opaque 0x5d97, 0x2261b0, 0x65
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00626DB0 before sub_00626E18
opaque 0x5dff, 0x226218, 0xd5
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00626EB0 before sub_00626EF0
opaque 0x5ed7, 0x2262f0, 0x278
c3_at 0x614f, 2, mov al, strict byte 1 ; VA=00627168
c3_at 0x6151, 1, ret ; VA=0062716A
opaque 0x6152, 0x22656b, 0x1dd
c3_at 0x632f, 1, push ebp ; VA=00627348
c3_at 0x6330, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00627349
c3_at 0x6332, 3, add esp, strict byte -0xc ; VA=0062734B
c3_at 0x6335, 1, push ebx ; VA=0062734E
c3_at 0x6336, 1, push esi ; VA=0062734F
c3_at 0x6337, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=00627350
c3_at 0x6339, 2, je short 0x62735c ; VA=00627352
c3_at 0x633b, 3, add esp, strict byte -0x10 ; VA=00627354
c3_at 0x633e, 5, call near 0x4048ec ; VA=00627357
c3_at 0x6343, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=0062735C
c3_at 0x6345, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0062735E
c3_at 0x6347, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00627360
c3_at 0x6349, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00627362
c3_at 0x634b, 5, call near 0x4cc518 ; VA=00627364
c3_at 0x6350, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00627369
c3_at 0x6352, 3, mov dword [byte esi + 0xc], eax ; VA=0062736B
c3_at 0x6355, 5, push strict dword 0x3f800000 ; VA=0062736E
c3_at 0x635a, 5, push strict dword 0x3f800000 ; VA=00627373
c3_at 0x635f, 5, push strict dword 0x3f800000 ; VA=00627378
c3_at 0x6364, 3, lea eax, [byte ebp - 0xc] ; VA=0062737D
c3_at 0x6367, 5, call near 0x4a2144 ; VA=00627380
c3_at 0x636c, 3, mov eax, dword [byte ebp - 0xc] ; VA=00627385
c3_at 0x636f, 3, mov dword [byte esi + 0x10], eax ; VA=00627388
c3_at 0x6372, 3, mov eax, dword [byte ebp - 8] ; VA=0062738B
c3_at 0x6375, 3, mov dword [byte esi + 0x14], eax ; VA=0062738E
c3_at 0x6378, 3, mov eax, dword [byte ebp - 4] ; VA=00627391
c3_at 0x637b, 3, mov dword [byte esi + 0x18], eax ; VA=00627394
c3_at 0x637e, 7, mov dword [byte esi + 0x1c], strict dword 0x3f800000 ; VA=00627397
c3_at 0x6385, 7, mov dword [byte esi + 0x20], strict dword 0x3f800000 ; VA=0062739E
c3_at 0x638c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006273A5
c3_at 0x638e, 3, mov dword [byte esi + 0x24], eax ; VA=006273A7
c3_at 0x6391, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006273AA
c3_at 0x6393, 3, mov dword [byte esi + 0x28], eax ; VA=006273AC
c3_at 0x6396, 5, push strict dword 0x3f800000 ; VA=006273AF
c3_at 0x639b, 5, push strict dword 0x3f800000 ; VA=006273B4
c3_at 0x63a0, 5, push strict dword 0x3f800000 ; VA=006273B9
c3_at 0x63a5, 3, lea eax, [byte ebp - 0xc] ; VA=006273BE
c3_at 0x63a8, 5, call near 0x4a2144 ; VA=006273C1
c3_at 0x63ad, 3, mov eax, dword [byte ebp - 0xc] ; VA=006273C6
c3_at 0x63b0, 3, mov dword [byte esi + 0x2c], eax ; VA=006273C9
c3_at 0x63b3, 3, mov eax, dword [byte ebp - 8] ; VA=006273CC
c3_at 0x63b6, 3, mov dword [byte esi + 0x30], eax ; VA=006273CF
c3_at 0x63b9, 3, mov eax, dword [byte ebp - 4] ; VA=006273D2
c3_at 0x63bc, 3, mov dword [byte esi + 0x34], eax ; VA=006273D5
c3_at 0x63bf, 7, mov dword [byte esi + 0x38], strict dword 0x3f800000 ; VA=006273D8
c3_at 0x63c6, 7, mov dword [byte esi + 0x3c], strict dword 0x3f800000 ; VA=006273DF
c3_at 0x63cd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006273E6
c3_at 0x63cf, 3, mov dword [byte esi + 0x40], eax ; VA=006273E8
c3_at 0x63d2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006273EB
c3_at 0x63d4, 3, mov dword [byte esi + 0x44], eax ; VA=006273ED
c3_at 0x63d7, 5, push strict dword 0x3f800000 ; VA=006273F0
c3_at 0x63dc, 5, push strict dword 0x3f800000 ; VA=006273F5
c3_at 0x63e1, 5, push strict dword 0x3f800000 ; VA=006273FA
c3_at 0x63e6, 3, lea eax, [byte ebp - 0xc] ; VA=006273FF
c3_at 0x63e9, 5, call near 0x4a2144 ; VA=00627402
c3_at 0x63ee, 3, mov eax, dword [byte ebp - 0xc] ; VA=00627407
c3_at 0x63f1, 3, mov dword [byte esi + 0x48], eax ; VA=0062740A
c3_at 0x63f4, 3, mov eax, dword [byte ebp - 8] ; VA=0062740D
c3_at 0x63f7, 3, mov dword [byte esi + 0x4c], eax ; VA=00627410
c3_at 0x63fa, 3, mov eax, dword [byte ebp - 4] ; VA=00627413
c3_at 0x63fd, 3, mov dword [byte esi + 0x50], eax ; VA=00627416
c3_at 0x6400, 7, mov dword [byte esi + 0x54], strict dword 0x3f800000 ; VA=00627419
c3_at 0x6407, 7, mov dword [byte esi + 0x58], strict dword 0x3f800000 ; VA=00627420
c3_at 0x640e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00627427
c3_at 0x6410, 3, mov dword [byte esi + 0x5c], eax ; VA=00627429
c3_at 0x6413, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0062742C
c3_at 0x6415, 3, mov dword [byte esi + 0x60], eax ; VA=0062742E
c3_at 0x6418, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00627431
c3_at 0x641a, 3, mov dword [byte esi + 0x64], eax ; VA=00627433
c3_at 0x641d, 4, mov byte [byte esi + 0x68], strict byte 0 ; VA=00627436
c3_at 0x6421, 4, mov byte [byte esi + 0x69], strict byte 0 ; VA=0062743A
c3_at 0x6425, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062743E
c3_at 0x6427, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=00627440
c3_at 0x6429, 2, je short 0x627453 ; VA=00627442
c3_at 0x642b, 5, call near 0x404944 ; VA=00627444
c3_at 0x6430, 7, pop dword fs:[dword 0] ; VA=00627449
c3_at 0x6437, 3, add esp, strict byte 0xc ; VA=00627450
c3_at 0x643a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00627453
c3_at 0x643c, 1, pop esi ; VA=00627455
c3_at 0x643d, 1, pop ebx ; VA=00627456
c3_at 0x643e, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00627457
c3_at 0x6440, 1, pop ebp ; VA=00627459
c3_at 0x6441, 1, ret ; VA=0062745A
opaque 0x6442, 0x22685b, 0xe9
c3_at 0x652b, 1, push ebx ; VA=00627544
c3_at 0x652c, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00627545
c3_at 0x652e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00627547
c3_at 0x6530, 5, mov edx, strict dword 0x627560 ; VA=00627549
c3_at 0x6535, 5, call near 0x405454 ; VA=0062754E
c3_at 0x653a, 1, pop ebx ; VA=00627553
c3_at 0x653b, 1, ret ; VA=00627554
opaque 0x653c, 0x226955, 0x2a
    db 0x00 ; Delphi literal-pool tail fill after the pool of 00627544 before sub_00627580
c3_at 0x6567, 1, push ebx ; VA=00627580
c3_at 0x6568, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00627581
c3_at 0x656a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00627583
c3_at 0x656c, 5, mov edx, strict dword 0x62759c ; VA=00627585
c3_at 0x6571, 5, call near 0x405454 ; VA=0062758A
c3_at 0x6576, 1, pop ebx ; VA=0062758F
c3_at 0x6577, 1, ret ; VA=00627590
opaque 0x6578, 0x226991, 0x23
c3_at 0x659b, 2, mov al, strict byte 1 ; VA=006275B4
c3_at 0x659d, 1, ret ; VA=006275B6
opaque 0x659e, 0x2269b7, 0x1
c3_at 0x659f, 1, push ebx ; VA=006275B8
c3_at 0x65a0, 1, push esi ; VA=006275B9
c3_at 0x65a1, 1, push edi ; VA=006275BA
c3_at 0x65a2, 2, c3rr 0x8b, ebx, ecx ; mov ebx, ecx ; VA=006275BB
c3_at 0x65a4, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=006275BD
c3_at 0x65a6, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006275BF
c3_at 0x65a8, 5, mov edx, strict dword 0x6275f8 ; VA=006275C1
c3_at 0x65ad, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006275C6
c3_at 0x65af, 5, call near 0x40be30 ; VA=006275C8
c3_at 0x65b4, 2, c3rr 0x84, al, al ; test al, al ; VA=006275CD
c3_at 0x65b6, 2, je short 0x6275d6 ; VA=006275CF
c3_at 0x65b8, 3, mov byte [byte edi + 0x68], bl ; VA=006275D1
c3_at 0x65bb, 2, jmp short 0x6275e9 ; VA=006275D4
c3_at 0x65bd, 5, mov edx, strict dword 0x627608 ; VA=006275D6
c3_at 0x65c2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006275DB
c3_at 0x65c4, 5, call near 0x40be30 ; VA=006275DD
c3_at 0x65c9, 2, c3rr 0x84, al, al ; test al, al ; VA=006275E2
c3_at 0x65cb, 2, je short 0x6275e9 ; VA=006275E4
c3_at 0x65cd, 3, mov byte [byte edi + 0x69], bl ; VA=006275E6
c3_at 0x65d0, 1, pop edi ; VA=006275E9
c3_at 0x65d1, 1, pop esi ; VA=006275EA
c3_at 0x65d2, 1, pop ebx ; VA=006275EB
c3_at 0x65d3, 1, ret ; VA=006275EC
opaque 0x65d4, 0x2269ed, 0x28
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006275B8 before sub_00627618
opaque 0x65ff, 0x226a18, 0x28d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00627618 before slot19
opaque 0x688f, 0x226ca8, 0xed
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006278A8 before sub_00627998
opaque 0x697f, 0x226d98, 0x6d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00627998 before sub_00627A08
opaque 0x69ef, 0x226e08, 0x5d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00627A08 before sub_00627A68
opaque 0x6a4f, 0x226e68, 0x291
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00627A68 before sub_00627CFC
opaque 0x6ce3, 0x2270fc, 0xd5
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00627CFC before sub_00627DD4
opaque 0x6dbb, 0x2271d4, 0x3d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00627DD4 before sub_00627E14
opaque 0x6dfb, 0x227214, 0x3a1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00627E14 before sub_006281B8
opaque 0x719f, 0x2275b8, 0x351
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006281B8 before sub_0062850C
opaque 0x74f3, 0x22790c, 0x278
c3_at 0x776b, 1, push ebx ; VA=00628784
c3_at 0x776c, 1, push esi ; VA=00628785
c3_at 0x776d, 3, add esp, strict byte -0x18 ; VA=00628786
c3_at 0x7770, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=00628789
c3_at 0x7772, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062878B
c3_at 0x7774, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0062878D
c3_at 0x7776, 2, je short 0x6287be ; VA=0062878F
c3_at 0x7778, 4, cmp dword [byte ebx + 4], strict byte 0 ; VA=00628791
c3_at 0x777c, 2, je short 0x6287be ; VA=00628795
c3_at 0x777e, 4, lea edx, [byte esp + 0xc] ; VA=00628797
c3_at 0x7782, 3, mov eax, dword [byte esi + 0x44] ; VA=0062879B
c3_at 0x7785, 5, call near 0x890d28 ; VA=0062879E
c3_at 0x778a, 4, lea eax, [byte esp + 0xc] ; VA=006287A3
c3_at 0x778e, 2, c3rr 0x8b, ecx, esp ; mov ecx, esp ; VA=006287A7
c3_at 0x7790, 3, lea edx, [byte ebx + 8] ; VA=006287A9
c3_at 0x7793, 5, call near 0x4a2338 ; VA=006287AC
c3_at 0x7798, 2, c3rr 0x8b, edx, esp ; mov edx, esp ; VA=006287B1
c3_at 0x779a, 3, mov eax, dword [byte ebx + 4] ; VA=006287B3
c3_at 0x779d, 3, mov eax, dword [byte eax + 0x44] ; VA=006287B6
c3_at 0x77a0, 5, call near 0x890d00 ; VA=006287B9
c3_at 0x77a5, 3, add esp, strict byte 0x18 ; VA=006287BE
c3_at 0x77a8, 1, pop esi ; VA=006287C1
c3_at 0x77a9, 1, pop ebx ; VA=006287C2
c3_at 0x77aa, 1, ret ; VA=006287C3
c3_at 0x77ab, 1, push ebx ; VA=006287C4
c3_at 0x77ac, 1, push esi ; VA=006287C5
c3_at 0x77ad, 1, push edi ; VA=006287C6
c3_at 0x77ae, 1, push ebp ; VA=006287C7
c3_at 0x77af, 1, push ecx ; VA=006287C8
c3_at 0x77b0, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=006287C9
c3_at 0x77b2, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=006287CB
c3_at 0x77b4, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006287CD
c3_at 0x77b6, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=006287CF
c3_at 0x77b8, 5, call near 0x4cc59c ; VA=006287D1
c3_at 0x77bd, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006287D6
c3_at 0x77bf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006287D8
c3_at 0x77c1, 5, call near 0x42c238 ; VA=006287DA
c3_at 0x77c6, 3, mov dl, byte [byte ebp + 0x10] ; VA=006287DF
c3_at 0x77c9, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006287E2
c3_at 0x77cb, 5, call near 0x42ba14 ; VA=006287E4
c3_at 0x77d0, 3, mov eax, dword [byte ebp + 0xc] ; VA=006287E9
c3_at 0x77d3, 3, mov edx, dword [byte eax + 0xc] ; VA=006287EC
c3_at 0x77d6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006287EF
c3_at 0x77d8, 5, call near 0x42c238 ; VA=006287F1
c3_at 0x77dd, 3, mov eax, dword [byte ebp + 0xc] ; VA=006287F6
c3_at 0x77e0, 3, mov edi, dword [byte eax + 0xc] ; VA=006287F9
c3_at 0x77e3, 1, dec edi ; VA=006287FC
c3_at 0x77e4, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006287FD
c3_at 0x77e6, 2, jl short 0x628849 ; VA=006287FF
c3_at 0x77e8, 1, inc edi ; VA=00628801
c3_at 0x77e9, 7, mov dword [esp], strict dword 0 ; VA=00628802
c3_at 0x77f0, 3, mov eax, dword [byte ebp + 0xc] ; VA=00628809
c3_at 0x77f3, 3, mov eax, dword [byte eax + 8] ; VA=0062880C
c3_at 0x77f6, 3, mov edx, dword [esp] ; VA=0062880F
c3_at 0x77f9, 3, mov ebx, dword [eax + edx*4] ; VA=00628812
c3_at 0x77fc, 3, mov eax, dword [byte ebx + 4] ; VA=00628815
c3_at 0x77ff, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00628818
c3_at 0x7801, 2, je short 0x62882b ; VA=0062881A
c3_at 0x7803, 6, mov edx, dword [dword eax + 0xa8] ; VA=0062881C
c3_at 0x7809, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00628822
c3_at 0x780b, 5, call near 0x42da78 ; VA=00628824
c3_at 0x7810, 2, jmp short 0x628834 ; VA=00628829
c3_at 0x7812, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=0062882B
c3_at 0x7814, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062882D
c3_at 0x7816, 5, call near 0x42da78 ; VA=0062882F
c3_at 0x781b, 3, lea edx, [byte ebx + 8] ; VA=00628834
c3_at 0x781e, 5, mov ecx, strict dword 0xc ; VA=00628837
c3_at 0x7823, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062883C
c3_at 0x7825, 5, call near 0x42b928 ; VA=0062883E
c3_at 0x782a, 3, inc dword [esp] ; VA=00628843
c3_at 0x782d, 1, dec edi ; VA=00628846
c3_at 0x782e, 2, jne short 0x628809 ; VA=00628847
c3_at 0x7830, 1, pop edx ; VA=00628849
c3_at 0x7831, 1, pop ebp ; VA=0062884A
c3_at 0x7832, 1, pop edi ; VA=0062884B
c3_at 0x7833, 1, pop esi ; VA=0062884C
c3_at 0x7834, 1, pop ebx ; VA=0062884D
c3_at 0x7835, 1, ret ; VA=0062884E
opaque 0x7836, 0x227c4f, 0x1
c3_at 0x7837, 1, push ebp ; VA=00628850
c3_at 0x7838, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00628851
c3_at 0x783a, 3, add esp, strict byte -0x14 ; VA=00628853
c3_at 0x783d, 1, push ebx ; VA=00628856
c3_at 0x783e, 1, push esi ; VA=00628857
c3_at 0x783f, 1, push edi ; VA=00628858
c3_at 0x7840, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=00628859
c3_at 0x7842, 3, mov dword [byte ebp - 8], ecx ; VA=0062885B
c3_at 0x7845, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=0062885E
c3_at 0x7847, 3, mov dword [byte ebp - 4], eax ; VA=00628860
c3_at 0x784a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00628863
c3_at 0x784c, 1, push ebp ; VA=00628865
c3_at 0x784d, 5, push strict dword 0x62890b ; VA=00628866
c3_at 0x7852, 3, push dword fs:[eax] ; VA=0062886B
c3_at 0x7855, 3, mov dword fs:[eax], esp ; VA=0062886E
c3_at 0x7858, 3, mov eax, dword [byte ebp - 4] ; VA=00628871
c3_at 0x785b, 5, call near 0x629d7c ; VA=00628874
c3_at 0x7860, 5, mov eax, dword [dword 0x8fc414] ; VA=00628879
c3_at 0x7865, 2, mov eax, dword [eax] ; VA=0062887E
c3_at 0x7867, 5, call near 0x710220 ; VA=00628880
c3_at 0x786c, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00628885
c3_at 0x786e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00628887
c3_at 0x7870, 3, mov eax, dword [byte ebp - 4] ; VA=00628889
c3_at 0x7873, 5, call near 0x4cc5b4 ; VA=0062888C
c3_at 0x7878, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00628891
c3_at 0x787a, 5, call near 0x42a020 ; VA=00628893
c3_at 0x787f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00628898
c3_at 0x7881, 5, call near 0x42955c ; VA=0062889A
c3_at 0x7886, 3, mov edx, dword [byte ebp - 4] ; VA=0062889F
c3_at 0x7889, 3, mov byte [byte edx + 0x10], al ; VA=006288A2
c3_at 0x788c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006288A5
c3_at 0x788e, 5, call near 0x42a020 ; VA=006288A7
c3_at 0x7893, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006288AC
c3_at 0x7895, 1, dec esi ; VA=006288AE
c3_at 0x7896, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006288AF
c3_at 0x7898, 2, jl short 0x6288f5 ; VA=006288B1
c3_at 0x789a, 1, inc esi ; VA=006288B3
c3_at 0x789b, 3, lea edx, [byte ebp - 8] ; VA=006288B4
c3_at 0x789e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006288B7
c3_at 0x78a0, 5, call near 0x42ad70 ; VA=006288B9
c3_at 0x78a5, 3, lea edx, [byte ebp - 0x14] ; VA=006288BE
c3_at 0x78a8, 5, mov ecx, strict dword 0xc ; VA=006288C1
c3_at 0x78ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006288C6
c3_at 0x78af, 5, call near 0x4294d4 ; VA=006288C8
c3_at 0x78b4, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006288CD
c3_at 0x78b6, 2, je short 0x6288f2 ; VA=006288CF
c3_at 0x78b8, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=006288D1
c3_at 0x78bc, 2, je short 0x6288f2 ; VA=006288D5
c3_at 0x78be, 3, mov edx, dword [byte ebp - 8] ; VA=006288D7
c3_at 0x78c1, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006288DA
c3_at 0x78c3, 5, call near 0x80c874 ; VA=006288DC
c3_at 0x78c8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006288E1
c3_at 0x78ca, 2, je short 0x6288f2 ; VA=006288E3
c3_at 0x78cc, 3, lea ecx, [byte ebp - 0x14] ; VA=006288E5
c3_at 0x78cf, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006288E8
c3_at 0x78d1, 3, mov eax, dword [byte ebp - 4] ; VA=006288EA
c3_at 0x78d4, 5, call near 0x629c6c ; VA=006288ED
c3_at 0x78d9, 1, dec esi ; VA=006288F2
c3_at 0x78da, 2, jne short 0x6288b4 ; VA=006288F3
c3_at 0x78dc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006288F5
c3_at 0x78de, 1, pop edx ; VA=006288F7
c3_at 0x78df, 1, pop ecx ; VA=006288F8
c3_at 0x78e0, 1, pop ecx ; VA=006288F9
c3_at 0x78e1, 3, mov dword fs:[eax], edx ; VA=006288FA
c3_at 0x78e4, 5, push strict dword 0x628912 ; VA=006288FD
c3_at 0x78e9, 3, lea eax, [byte ebp - 8] ; VA=00628902
c3_at 0x78ec, 5, call near 0x405400 ; VA=00628905
c3_at 0x78f1, 1, ret ; VA=0062890A
opaque 0x78f2, 0x227d0b, 0x9d
c3_at 0x798f, 1, push ebx ; VA=006289A8
c3_at 0x7990, 1, push esi ; VA=006289A9
c3_at 0x7991, 1, push edi ; VA=006289AA
c3_at 0x7992, 1, push ebp ; VA=006289AB
c3_at 0x7993, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=006289AC
c3_at 0x7995, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=006289AE
c3_at 0x7997, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006289B0
c3_at 0x7999, 6, mov edx, dword [dword 0x613568] ; VA=006289B2
c3_at 0x799f, 5, call near 0x40470c ; VA=006289B8
c3_at 0x79a4, 2, c3rr 0x84, al, al ; test al, al ; VA=006289BD
c3_at 0x79a6, 2, je short 0x628a06 ; VA=006289BF
c3_at 0x79a8, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=006289C1
c3_at 0x79aa, 5, call near 0x629d24 ; VA=006289C3
c3_at 0x79af, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=006289C8
c3_at 0x79b1, 3, mov al, byte [byte esi + 0x10] ; VA=006289CA
c3_at 0x79b4, 3, mov byte [byte ebp + 0x10], al ; VA=006289CD
c3_at 0x79b7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006289D0
c3_at 0x79b9, 5, call near 0x629f00 ; VA=006289D2
c3_at 0x79be, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006289D7
c3_at 0x79c0, 1, dec edi ; VA=006289D9
c3_at 0x79c1, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006289DA
c3_at 0x79c3, 2, jl short 0x628a06 ; VA=006289DC
c3_at 0x79c5, 1, inc edi ; VA=006289DE
c3_at 0x79c6, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006289DF
c3_at 0x79c8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006289E1
c3_at 0x79ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006289E3
c3_at 0x79cc, 5, call near 0x629e8c ; VA=006289E5
c3_at 0x79d1, 3, add eax, strict byte 8 ; VA=006289EA
c3_at 0x79d4, 1, push eax ; VA=006289ED
c3_at 0x79d5, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006289EE
c3_at 0x79d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006289F0
c3_at 0x79d9, 5, call near 0x629e8c ; VA=006289F2
c3_at 0x79de, 3, mov edx, dword [byte eax + 4] ; VA=006289F7
c3_at 0x79e1, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=006289FA
c3_at 0x79e3, 1, pop ecx ; VA=006289FC
c3_at 0x79e4, 5, call near 0x629c6c ; VA=006289FD
c3_at 0x79e9, 1, inc esi ; VA=00628A02
c3_at 0x79ea, 1, dec edi ; VA=00628A03
c3_at 0x79eb, 2, jne short 0x6289e1 ; VA=00628A04
c3_at 0x79ed, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00628A06
c3_at 0x79ef, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=00628A08
c3_at 0x79f1, 5, call near 0x4c43e0 ; VA=00628A0A
c3_at 0x79f6, 1, pop ebp ; VA=00628A0F
c3_at 0x79f7, 1, pop edi ; VA=00628A10
c3_at 0x79f8, 1, pop esi ; VA=00628A11
c3_at 0x79f9, 1, pop ebx ; VA=00628A12
c3_at 0x79fa, 1, ret ; VA=00628A13
c3_at 0x79fb, 1, push ebx ; VA=00628A14
c3_at 0x79fc, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00628A15
c3_at 0x79fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00628A17
c3_at 0x7a00, 5, mov edx, strict dword 0x628a30 ; VA=00628A19
c3_at 0x7a05, 5, call near 0x405454 ; VA=00628A1E
c3_at 0x7a0a, 1, pop ebx ; VA=00628A23
c3_at 0x7a0b, 1, ret ; VA=00628A24
opaque 0x7a0c, 0x227e25, 0x22
    db 0x00 ; Delphi literal-pool tail fill after the pool of 00628A14 before sub_00628A48
c3_at 0x7a2f, 1, push ebx ; VA=00628A48
c3_at 0x7a30, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00628A49
c3_at 0x7a32, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00628A4B
c3_at 0x7a34, 5, mov edx, strict dword 0x628a64 ; VA=00628A4D
c3_at 0x7a39, 5, call near 0x405454 ; VA=00628A52
c3_at 0x7a3e, 1, pop ebx ; VA=00628A57
c3_at 0x7a3f, 1, ret ; VA=00628A58
opaque 0x7a40, 0x227e59, 0x24
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00628A48 before sub_00628A80
c3_at 0x7a67, 2, mov al, strict byte 1 ; VA=00628A80
c3_at 0x7a69, 1, ret ; VA=00628A82
opaque 0x7a6a, 0x227e83, 0x1
c3_at 0x7a6b, 1, push ebx ; VA=00628A84
c3_at 0x7a6c, 1, push esi ; VA=00628A85
c3_at 0x7a6d, 1, push edi ; VA=00628A86
c3_at 0x7a6e, 2, c3rr 0x8b, ebx, ecx ; mov ebx, ecx ; VA=00628A87
c3_at 0x7a70, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=00628A89
c3_at 0x7a72, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00628A8B
c3_at 0x7a74, 5, mov edx, strict dword 0x628aac ; VA=00628A8D
c3_at 0x7a79, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00628A92
c3_at 0x7a7b, 5, call near 0x40be30 ; VA=00628A94
c3_at 0x7a80, 2, c3rr 0x84, al, al ; test al, al ; VA=00628A99
c3_at 0x7a82, 2, je short 0x628aa0 ; VA=00628A9B
c3_at 0x7a84, 3, mov byte [byte edi + 0x10], bl ; VA=00628A9D
c3_at 0x7a87, 1, pop edi ; VA=00628AA0
c3_at 0x7a88, 1, pop esi ; VA=00628AA1
c3_at 0x7a89, 1, pop ebx ; VA=00628AA2
c3_at 0x7a8a, 1, ret ; VA=00628AA3
opaque 0x7a8b, 0x227ea4, 0x19
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00628A84 before sub_00628AC0
opaque 0x7aa7, 0x227ec0, 0x129
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00628AC0 before sub_00628BEC
opaque 0x7bd3, 0x227fec, 0x205
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00628BEC before sub_00628DF4
opaque 0x7ddb, 0x2281f4, 0xbd
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00628DF4 before sub_00628EB4
opaque 0x7e9b, 0x2282b4, 0x3d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00628EB4 before sub_00628EF4
opaque 0x7edb, 0x2282f4, 0x26d
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00629040 before sub_00629164
opaque 0x814b, 0x228564, 0xcd
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00629164 before sub_00629234
opaque 0x821b, 0x228634, 0x9ae
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006299E8 before M
opaque 0x8bcb, 0x228fe4, 0x3c
c3_at 0x8c07, 1, push ebx ; VA=00629C20
c3_at 0x8c08, 1, push esi ; VA=00629C21
c3_at 0x8c09, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00629C22
c3_at 0x8c0b, 2, mov dl, strict byte 1 ; VA=00629C24
c3_at 0x8c0d, 5, mov eax, dword [dword 0x61350c] ; VA=00629C26
c3_at 0x8c12, 5, call near 0x404544 ; VA=00629C2B
c3_at 0x8c17, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00629C30
c3_at 0x8c19, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00629C32
c3_at 0x8c1b, 3, mov eax, dword [byte ebx + 0xc] ; VA=00629C34
c3_at 0x8c1e, 5, call near 0x89dd90 ; VA=00629C37
c3_at 0x8c23, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00629C3C
c3_at 0x8c25, 1, pop esi ; VA=00629C3E
c3_at 0x8c26, 1, pop ebx ; VA=00629C3F
c3_at 0x8c27, 1, ret ; VA=00629C40
opaque 0x8c28, 0x229041, 0x3
c3_at 0x8c2b, 1, push ebx ; VA=00629C44
c3_at 0x8c2c, 1, push esi ; VA=00629C45
c3_at 0x8c2d, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=00629C46
c3_at 0x8c2f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00629C48
c3_at 0x8c31, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00629C4A
c3_at 0x8c33, 2, je short 0x629c67 ; VA=00629C4C
c3_at 0x8c35, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00629C4E
c3_at 0x8c37, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629C50
c3_at 0x8c39, 5, call near 0x629db8 ; VA=00629C52
c3_at 0x8c3e, 1, inc eax ; VA=00629C57
c3_at 0x8c3f, 2, jne short 0x629c67 ; VA=00629C58
c3_at 0x8c41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629C5A
c3_at 0x8c43, 5, call near 0x629c20 ; VA=00629C5C
c3_at 0x8c48, 3, mov dword [byte eax + 4], esi ; VA=00629C61
c3_at 0x8c4b, 1, pop esi ; VA=00629C64
c3_at 0x8c4c, 1, pop ebx ; VA=00629C65
c3_at 0x8c4d, 1, ret ; VA=00629C66
c3_at 0x8c4e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00629C67
c3_at 0x8c50, 1, pop esi ; VA=00629C69
c3_at 0x8c51, 1, pop ebx ; VA=00629C6A
c3_at 0x8c52, 1, ret ; VA=00629C6B
c3_at 0x8c53, 1, push ebx ; VA=00629C6C
c3_at 0x8c54, 2, c3rr 0x8b, ebx, ecx ; mov ebx, ecx ; VA=00629C6D
c3_at 0x8c56, 5, call near 0x629c44 ; VA=00629C6F
c3_at 0x8c5b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00629C74
c3_at 0x8c5d, 2, je short 0x629c89 ; VA=00629C76
c3_at 0x8c5f, 2, mov edx, dword [ebx] ; VA=00629C78
c3_at 0x8c61, 3, mov dword [byte eax + 8], edx ; VA=00629C7A
c3_at 0x8c64, 3, mov edx, dword [byte ebx + 4] ; VA=00629C7D
c3_at 0x8c67, 3, mov dword [byte eax + 0xc], edx ; VA=00629C80
c3_at 0x8c6a, 3, mov edx, dword [byte ebx + 8] ; VA=00629C83
c3_at 0x8c6d, 3, mov dword [byte eax + 0x10], edx ; VA=00629C86
c3_at 0x8c70, 1, pop ebx ; VA=00629C89
c3_at 0x8c71, 1, ret ; VA=00629C8A
opaque 0x8c72, 0x22908b, 0x1
c3_at 0x8c73, 1, push ebx ; VA=00629C8C
c3_at 0x8c74, 1, push esi ; VA=00629C8D
c3_at 0x8c75, 1, push edi ; VA=00629C8E
c3_at 0x8c76, 2, c3rr 0x8b, esi, ecx ; mov esi, ecx ; VA=00629C8F
c3_at 0x8c78, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=00629C91
c3_at 0x8c7a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00629C93
c3_at 0x8c7c, 5, mov eax, dword [dword 0x8fc414] ; VA=00629C95
c3_at 0x8c81, 2, mov eax, dword [eax] ; VA=00629C9A
c3_at 0x8c83, 5, call near 0x710220 ; VA=00629C9C
c3_at 0x8c88, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00629CA1
c3_at 0x8c8a, 2, je short 0x629cdb ; VA=00629CA3
c3_at 0x8c8c, 5, mov eax, dword [dword 0x8fc414] ; VA=00629CA5
c3_at 0x8c91, 2, mov eax, dword [eax] ; VA=00629CAA
c3_at 0x8c93, 5, call near 0x710238 ; VA=00629CAC
c3_at 0x8c98, 1, push eax ; VA=00629CB1
c3_at 0x8c99, 5, mov eax, dword [dword 0x8fc414] ; VA=00629CB2
c3_at 0x8c9e, 2, mov eax, dword [eax] ; VA=00629CB7
c3_at 0x8ca0, 5, call near 0x710220 ; VA=00629CB9
c3_at 0x8ca5, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=00629CBE
c3_at 0x8ca7, 1, pop edx ; VA=00629CC0
c3_at 0x8ca8, 5, call near 0x80c728 ; VA=00629CC1
c3_at 0x8cad, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00629CC6
c3_at 0x8caf, 2, je short 0x629cd7 ; VA=00629CC8
c3_at 0x8cb1, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=00629CCA
c3_at 0x8cb3, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00629CCC
c3_at 0x8cb5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629CCE
c3_at 0x8cb7, 5, call near 0x629c6c ; VA=00629CD0
c3_at 0x8cbc, 2, jmp short 0x629cdd ; VA=00629CD5
c3_at 0x8cbe, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00629CD7
c3_at 0x8cc0, 2, jmp short 0x629cdd ; VA=00629CD9
c3_at 0x8cc2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00629CDB
c3_at 0x8cc4, 1, pop edi ; VA=00629CDD
c3_at 0x8cc5, 1, pop esi ; VA=00629CDE
c3_at 0x8cc6, 1, pop ebx ; VA=00629CDF
c3_at 0x8cc7, 1, ret ; VA=00629CE0
opaque 0x8cc8, 0x2290e1, 0x3
c3_at 0x8ccb, 1, push ebx ; VA=00629CE4
c3_at 0x8ccc, 1, push esi ; VA=00629CE5
c3_at 0x8ccd, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=00629CE6
c3_at 0x8ccf, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00629CE8
c3_at 0x8cd1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00629CEA
c3_at 0x8cd3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629CEC
c3_at 0x8cd5, 5, call near 0x629db8 ; VA=00629CEE
c3_at 0x8cda, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00629CF3
c3_at 0x8cdc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629CF5
c3_at 0x8cde, 5, call near 0x629d00 ; VA=00629CF7
c3_at 0x8ce3, 1, pop esi ; VA=00629CFC
c3_at 0x8ce4, 1, pop ebx ; VA=00629CFD
c3_at 0x8ce5, 1, ret ; VA=00629CFE
opaque 0x8ce6, 0x2290ff, 0x1
c3_at 0x8ce7, 1, push ebx ; VA=00629D00
c3_at 0x8ce8, 1, push esi ; VA=00629D01
c3_at 0x8ce9, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=00629D02
c3_at 0x8ceb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00629D04
c3_at 0x8ced, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00629D06
c3_at 0x8cef, 2, jl short 0x629d1f ; VA=00629D08
c3_at 0x8cf1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629D0A
c3_at 0x8cf3, 5, call near 0x629f00 ; VA=00629D0C
c3_at 0x8cf8, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=00629D11
c3_at 0x8cfa, 2, jge short 0x629d1f ; VA=00629D13
c3_at 0x8cfc, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00629D15
c3_at 0x8cfe, 3, mov eax, dword [byte ebx + 0xc] ; VA=00629D17
c3_at 0x8d01, 5, call near 0x89e128 ; VA=00629D1A
c3_at 0x8d06, 1, pop esi ; VA=00629D1F
c3_at 0x8d07, 1, pop ebx ; VA=00629D20
c3_at 0x8d08, 1, ret ; VA=00629D21
opaque 0x8d09, 0x229122, 0x2
c3_at 0x8d0b, 3, mov eax, dword [byte eax + 0xc] ; VA=00629D24
c3_at 0x8d0e, 2, mov edx, dword [eax] ; VA=00629D27
c3_at 0x8d10, 3, call dword [byte edx + 0x4c] ; VA=00629D29
c3_at 0x8d13, 1, ret ; VA=00629D2C
opaque 0x8d14, 0x22912d, 0x3
c3_at 0x8d17, 1, push ebx ; VA=00629D30
c3_at 0x8d18, 1, push esi ; VA=00629D31
c3_at 0x8d19, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=00629D32
c3_at 0x8d1b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00629D34
c3_at 0x8d1d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00629D36
c3_at 0x8d1f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629D38
c3_at 0x8d21, 5, call near 0x629db8 ; VA=00629D3A
c3_at 0x8d26, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00629D3F
c3_at 0x8d28, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629D41
c3_at 0x8d2a, 5, call near 0x629d4c ; VA=00629D43
c3_at 0x8d2f, 1, pop esi ; VA=00629D48
c3_at 0x8d30, 1, pop ebx ; VA=00629D49
c3_at 0x8d31, 1, ret ; VA=00629D4A
opaque 0x8d32, 0x22914b, 0x1
c3_at 0x8d33, 1, push ebx ; VA=00629D4C
c3_at 0x8d34, 1, push esi ; VA=00629D4D
c3_at 0x8d35, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=00629D4E
c3_at 0x8d37, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00629D50
c3_at 0x8d39, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00629D52
c3_at 0x8d3b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629D54
c3_at 0x8d3d, 5, call near 0x629e8c ; VA=00629D56
c3_at 0x8d42, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00629D5B
c3_at 0x8d44, 2, je short 0x629d77 ; VA=00629D5D
c3_at 0x8d46, 3, mov edx, dword [byte eax + 4] ; VA=00629D5F
c3_at 0x8d49, 2, c3rr 0x85, edx, edx ; test edx, edx ; VA=00629D62
c3_at 0x8d4b, 2, je short 0x629d6d ; VA=00629D64
c3_at 0x8d4d, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=00629D66
c3_at 0x8d4f, 5, call near 0x404574 ; VA=00629D68
c3_at 0x8d54, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00629D6D
c3_at 0x8d56, 3, mov eax, dword [byte ebx + 0xc] ; VA=00629D6F
c3_at 0x8d59, 5, call near 0x89e128 ; VA=00629D72
c3_at 0x8d5e, 1, pop esi ; VA=00629D77
c3_at 0x8d5f, 1, pop ebx ; VA=00629D78
c3_at 0x8d60, 1, ret ; VA=00629D79
opaque 0x8d61, 0x22917a, 0x2
c3_at 0x8d63, 1, push ebx ; VA=00629D7C
c3_at 0x8d64, 1, push esi ; VA=00629D7D
c3_at 0x8d65, 1, push edi ; VA=00629D7E
c3_at 0x8d66, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00629D7F
c3_at 0x8d68, 3, mov eax, dword [byte edi + 0xc] ; VA=00629D81
c3_at 0x8d6b, 3, mov ebx, dword [byte eax + 0xc] ; VA=00629D84
c3_at 0x8d6e, 1, dec ebx ; VA=00629D87
c3_at 0x8d6f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00629D88
c3_at 0x8d71, 2, jl short 0x629daa ; VA=00629D8A
c3_at 0x8d73, 1, inc ebx ; VA=00629D8C
c3_at 0x8d74, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00629D8D
c3_at 0x8d76, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00629D8F
c3_at 0x8d78, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00629D91
c3_at 0x8d7a, 5, call near 0x629e8c ; VA=00629D93
c3_at 0x8d7f, 3, mov edx, dword [byte eax + 4] ; VA=00629D98
c3_at 0x8d82, 2, c3rr 0x85, edx, edx ; test edx, edx ; VA=00629D9B
c3_at 0x8d84, 2, je short 0x629da6 ; VA=00629D9D
c3_at 0x8d86, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=00629D9F
c3_at 0x8d88, 5, call near 0x404574 ; VA=00629DA1
c3_at 0x8d8d, 1, inc esi ; VA=00629DA6
c3_at 0x8d8e, 1, dec ebx ; VA=00629DA7
c3_at 0x8d8f, 2, jne short 0x629d8f ; VA=00629DA8
c3_at 0x8d91, 3, mov eax, dword [byte edi + 0xc] ; VA=00629DAA
c3_at 0x8d94, 2, mov edx, dword [eax] ; VA=00629DAD
c3_at 0x8d96, 3, call dword [byte edx + 0x4c] ; VA=00629DAF
c3_at 0x8d99, 1, pop edi ; VA=00629DB2
c3_at 0x8d9a, 1, pop esi ; VA=00629DB3
c3_at 0x8d9b, 1, pop ebx ; VA=00629DB4
c3_at 0x8d9c, 1, ret ; VA=00629DB5
opaque 0x8d9d, 0x2291b6, 0x2
c3_at 0x8d9f, 1, push ebx ; VA=00629DB8
c3_at 0x8da0, 1, push esi ; VA=00629DB9
c3_at 0x8da1, 1, push edi ; VA=00629DBA
c3_at 0x8da2, 1, push ebp ; VA=00629DBB
c3_at 0x8da3, 1, push ecx ; VA=00629DBC
c3_at 0x8da4, 2, c3rr 0x8b, ebp, edx ; mov ebp, edx ; VA=00629DBD
c3_at 0x8da6, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=00629DBF
c3_at 0x8da8, 7, mov dword [esp], strict dword 0xffffffff ; VA=00629DC1
c3_at 0x8daf, 3, mov eax, dword [byte edi + 0xc] ; VA=00629DC8
c3_at 0x8db2, 3, mov esi, dword [byte eax + 0xc] ; VA=00629DCB
c3_at 0x8db5, 1, dec esi ; VA=00629DCE
c3_at 0x8db6, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=00629DCF
c3_at 0x8db8, 2, jl short 0x629ded ; VA=00629DD1
c3_at 0x8dba, 1, inc esi ; VA=00629DD3
c3_at 0x8dbb, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=00629DD4
c3_at 0x8dbd, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00629DD6
c3_at 0x8dbf, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=00629DD8
c3_at 0x8dc1, 5, call near 0x629e8c ; VA=00629DDA
c3_at 0x8dc6, 3, cmp ebp, dword [byte eax + 4] ; VA=00629DDF
c3_at 0x8dc9, 2, jne short 0x629de9 ; VA=00629DE2
c3_at 0x8dcb, 3, mov dword [esp], ebx ; VA=00629DE4
c3_at 0x8dce, 2, jmp short 0x629ded ; VA=00629DE7
c3_at 0x8dd0, 1, inc ebx ; VA=00629DE9
c3_at 0x8dd1, 1, dec esi ; VA=00629DEA
c3_at 0x8dd2, 2, jne short 0x629dd6 ; VA=00629DEB
c3_at 0x8dd4, 3, mov eax, dword [esp] ; VA=00629DED
c3_at 0x8dd7, 1, pop edx ; VA=00629DF0
c3_at 0x8dd8, 1, pop ebp ; VA=00629DF1
c3_at 0x8dd9, 1, pop edi ; VA=00629DF2
c3_at 0x8dda, 1, pop esi ; VA=00629DF3
c3_at 0x8ddb, 1, pop ebx ; VA=00629DF4
c3_at 0x8ddc, 1, ret ; VA=00629DF5
opaque 0x8ddd, 0x2291f6, 0x2
c3_at 0x8ddf, 1, push ebp ; VA=00629DF8
c3_at 0x8de0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00629DF9
c3_at 0x8de2, 3, add esp, strict byte -0xc ; VA=00629DFB
c3_at 0x8de5, 1, push ebx ; VA=00629DFE
c3_at 0x8de6, 1, push esi ; VA=00629DFF
c3_at 0x8de7, 1, push edi ; VA=00629E00
c3_at 0x8de8, 3, mov dword [byte ebp - 8], edx ; VA=00629E01
c3_at 0x8deb, 3, mov dword [byte ebp - 4], eax ; VA=00629E04
c3_at 0x8dee, 3, mov eax, dword [byte ebp - 8] ; VA=00629E07
c3_at 0x8df1, 5, call near 0x4058b0 ; VA=00629E0A
c3_at 0x8df6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00629E0F
c3_at 0x8df8, 1, push ebp ; VA=00629E11
c3_at 0x8df9, 5, push strict dword 0x629e7b ; VA=00629E12
c3_at 0x8dfe, 3, push dword fs:[eax] ; VA=00629E17
c3_at 0x8e01, 3, mov dword fs:[eax], esp ; VA=00629E1A
c3_at 0x8e04, 7, mov dword [byte ebp - 0xc], strict dword 0xffffffff ; VA=00629E1D
c3_at 0x8e0b, 3, mov eax, dword [byte ebp - 4] ; VA=00629E24
c3_at 0x8e0e, 3, mov eax, dword [byte eax + 0xc] ; VA=00629E27
c3_at 0x8e11, 3, mov edi, dword [byte eax + 0xc] ; VA=00629E2A
c3_at 0x8e14, 1, dec edi ; VA=00629E2D
c3_at 0x8e15, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=00629E2E
c3_at 0x8e17, 2, jl short 0x629e65 ; VA=00629E30
c3_at 0x8e19, 1, inc edi ; VA=00629E32
c3_at 0x8e1a, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=00629E33
c3_at 0x8e1c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00629E35
c3_at 0x8e1e, 3, mov eax, dword [byte ebp - 4] ; VA=00629E37
c3_at 0x8e21, 5, call near 0x629e8c ; VA=00629E3A
c3_at 0x8e26, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00629E3F
c3_at 0x8e28, 4, cmp dword [byte ebx + 4], strict byte 0 ; VA=00629E41
c3_at 0x8e2c, 2, je short 0x629e61 ; VA=00629E45
c3_at 0x8e2e, 3, mov eax, dword [byte ebx + 4] ; VA=00629E47
c3_at 0x8e31, 6, mov edx, dword [dword eax + 0xa8] ; VA=00629E4A
c3_at 0x8e37, 3, mov eax, dword [byte ebp - 8] ; VA=00629E50
c3_at 0x8e3a, 5, call near 0x40be30 ; VA=00629E53
c3_at 0x8e3f, 2, c3rr 0x84, al, al ; test al, al ; VA=00629E58
c3_at 0x8e41, 2, je short 0x629e61 ; VA=00629E5A
c3_at 0x8e43, 3, mov dword [byte ebp - 0xc], esi ; VA=00629E5C
c3_at 0x8e46, 2, jmp short 0x629e65 ; VA=00629E5F
c3_at 0x8e48, 1, inc esi ; VA=00629E61
c3_at 0x8e49, 1, dec edi ; VA=00629E62
c3_at 0x8e4a, 2, jne short 0x629e35 ; VA=00629E63
c3_at 0x8e4c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00629E65
c3_at 0x8e4e, 1, pop edx ; VA=00629E67
c3_at 0x8e4f, 1, pop ecx ; VA=00629E68
c3_at 0x8e50, 1, pop ecx ; VA=00629E69
c3_at 0x8e51, 3, mov dword fs:[eax], edx ; VA=00629E6A
c3_at 0x8e54, 5, push strict dword 0x629e82 ; VA=00629E6D
c3_at 0x8e59, 3, lea eax, [byte ebp - 8] ; VA=00629E72
c3_at 0x8e5c, 5, call near 0x405400 ; VA=00629E75
c3_at 0x8e61, 1, ret ; VA=00629E7A
opaque 0x8e62, 0x22927b, 0x11
c3_at 0x8e73, 2, c3rr 0x85, edx, edx ; test edx, edx ; VA=00629E8C
c3_at 0x8e75, 2, jl short 0x629ea2 ; VA=00629E8E
c3_at 0x8e77, 3, mov ecx, dword [byte eax + 0xc] ; VA=00629E90
c3_at 0x8e7a, 3, cmp edx, dword [byte ecx + 0xc] ; VA=00629E93
c3_at 0x8e7d, 2, jge short 0x629ea2 ; VA=00629E96
c3_at 0x8e7f, 3, mov eax, dword [byte eax + 0xc] ; VA=00629E98
c3_at 0x8e82, 3, mov eax, dword [byte eax + 8] ; VA=00629E9B
c3_at 0x8e85, 3, mov eax, dword [eax + edx*4] ; VA=00629E9E
c3_at 0x8e88, 1, ret ; VA=00629EA1
c3_at 0x8e89, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00629EA2
c3_at 0x8e8b, 1, ret ; VA=00629EA4
opaque 0x8e8c, 0x2292a5, 0x3
c3_at 0x8e8f, 1, push ebp ; VA=00629EA8
c3_at 0x8e90, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00629EA9
c3_at 0x8e92, 1, push ecx ; VA=00629EAB
c3_at 0x8e93, 1, push ebx ; VA=00629EAC
c3_at 0x8e94, 3, mov dword [byte ebp - 4], edx ; VA=00629EAD
c3_at 0x8e97, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00629EB0
c3_at 0x8e99, 3, mov eax, dword [byte ebp - 4] ; VA=00629EB2
c3_at 0x8e9c, 5, call near 0x4058b0 ; VA=00629EB5
c3_at 0x8ea1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00629EBA
c3_at 0x8ea3, 1, push ebp ; VA=00629EBC
c3_at 0x8ea4, 5, push strict dword 0x629ef3 ; VA=00629EBD
c3_at 0x8ea9, 3, push dword fs:[eax] ; VA=00629EC2
c3_at 0x8eac, 3, mov dword fs:[eax], esp ; VA=00629EC5
c3_at 0x8eaf, 3, mov edx, dword [byte ebp - 4] ; VA=00629EC8
c3_at 0x8eb2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629ECB
c3_at 0x8eb4, 5, call near 0x629df8 ; VA=00629ECD
c3_at 0x8eb9, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=00629ED2
c3_at 0x8ebb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629ED4
c3_at 0x8ebd, 5, call near 0x629e8c ; VA=00629ED6
c3_at 0x8ec2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00629EDB
c3_at 0x8ec4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00629EDD
c3_at 0x8ec6, 1, pop edx ; VA=00629EDF
c3_at 0x8ec7, 1, pop ecx ; VA=00629EE0
c3_at 0x8ec8, 1, pop ecx ; VA=00629EE1
c3_at 0x8ec9, 3, mov dword fs:[eax], edx ; VA=00629EE2
c3_at 0x8ecc, 5, push strict dword 0x629efa ; VA=00629EE5
c3_at 0x8ed1, 3, lea eax, [byte ebp - 4] ; VA=00629EEA
c3_at 0x8ed4, 5, call near 0x405400 ; VA=00629EED
c3_at 0x8ed9, 1, ret ; VA=00629EF2
opaque 0x8eda, 0x2292f3, 0xd
c3_at 0x8ee7, 3, mov eax, dword [byte eax + 0xc] ; VA=00629F00
c3_at 0x8eea, 3, mov eax, dword [byte eax + 0xc] ; VA=00629F03
c3_at 0x8eed, 1, ret ; VA=00629F06
opaque 0x8eee, 0x229307, 0x4d
c3_at 0x8f3b, 1, push ebx ; VA=00629F54
c3_at 0x8f3c, 1, push esi ; VA=00629F55
c3_at 0x8f3d, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=00629F56
c3_at 0x8f3f, 2, je short 0x629f62 ; VA=00629F58
c3_at 0x8f41, 3, add esp, strict byte -0x10 ; VA=00629F5A
c3_at 0x8f44, 5, call near 0x4048ec ; VA=00629F5D
c3_at 0x8f49, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00629F62
c3_at 0x8f4b, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=00629F64
c3_at 0x8f4d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=00629F66
c3_at 0x8f4f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00629F68
c3_at 0x8f51, 5, call near 0x4cc518 ; VA=00629F6A
c3_at 0x8f56, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00629F6F
c3_at 0x8f58, 3, mov dword [byte esi + 0xc], eax ; VA=00629F71
c3_at 0x8f5b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00629F74
c3_at 0x8f5d, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=00629F76
c3_at 0x8f5f, 2, je short 0x629f89 ; VA=00629F78
c3_at 0x8f61, 5, call near 0x404944 ; VA=00629F7A
c3_at 0x8f66, 7, pop dword fs:[dword 0] ; VA=00629F7F
c3_at 0x8f6d, 3, add esp, strict byte 0xc ; VA=00629F86
c3_at 0x8f70, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=00629F89
c3_at 0x8f72, 1, pop esi ; VA=00629F8B
c3_at 0x8f73, 1, pop ebx ; VA=00629F8C
c3_at 0x8f74, 1, ret ; VA=00629F8D
opaque 0x8f75, 0x22938e, 0x2e
c3_at 0x8fa3, 1, push ebx ; VA=00629FBC
c3_at 0x8fa4, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00629FBD
c3_at 0x8fa6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629FBF
c3_at 0x8fa8, 5, mov edx, strict dword 0x629fd8 ; VA=00629FC1
c3_at 0x8fad, 5, call near 0x405454 ; VA=00629FC6
c3_at 0x8fb2, 1, pop ebx ; VA=00629FCB
c3_at 0x8fb3, 1, ret ; VA=00629FCC
opaque 0x8fb4, 0x2293cd, 0x21
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 00629FBC before sub_00629FF0
c3_at 0x8fd7, 1, push ebx ; VA=00629FF0
c3_at 0x8fd8, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=00629FF1
c3_at 0x8fda, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00629FF3
c3_at 0x8fdc, 5, mov edx, strict dword 0x62a00c ; VA=00629FF5
c3_at 0x8fe1, 5, call near 0x405454 ; VA=00629FFA
c3_at 0x8fe6, 1, pop ebx ; VA=00629FFF
c3_at 0x8fe7, 1, ret ; VA=0062A000
opaque 0x8fe8, 0x229401, 0x23
c3_at 0x900b, 2, mov al, strict byte 1 ; VA=0062A024
c3_at 0x900d, 1, ret ; VA=0062A026
opaque 0x900e, 0x229427, 0x1
c3_at 0x900f, 1, push ebp ; VA=0062A028
c3_at 0x9010, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0062A029
c3_at 0x9012, 1, push ebx ; VA=0062A02B
c3_at 0x9013, 1, push esi ; VA=0062A02C
c3_at 0x9014, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=0062A02D
c3_at 0x9016, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062A02F
c3_at 0x9018, 5, mov edx, strict dword 0x62a058 ; VA=0062A031
c3_at 0x901d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062A036
c3_at 0x901f, 5, call near 0x40be30 ; VA=0062A038
c3_at 0x9024, 2, c3rr 0x84, al, al ; test al, al ; VA=0062A03D
c3_at 0x9026, 2, je short 0x62a047 ; VA=0062A03F
c3_at 0x9028, 3, mov eax, dword [byte ebp + 8] ; VA=0062A041
c3_at 0x902b, 3, mov dword [byte ebx + 0xc], eax ; VA=0062A044
c3_at 0x902e, 1, pop esi ; VA=0062A047
c3_at 0x902f, 1, pop ebx ; VA=0062A048
c3_at 0x9030, 1, pop ebp ; VA=0062A049
c3_at 0x9031, 3, ret 4 ; VA=0062A04A
opaque 0x9034, 0x22944d, 0x15
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062A028 before ReadScalar
opaque 0x904b, 0x229464, 0x3e
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062A064 before sub_0062A0A4
opaque 0x908b, 0x2294a4, 0xa6
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062A0A4 before sub_0062A14C
opaque 0x9133, 0x22954c, 0xd2
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062A14C before sub_0062A220
opaque 0x9207, 0x229620, 0x5e
    dw C3AlignZero30 ; zero alignment before literal Single 0.0 read by Pascal 0x62a220+38 (game-template-bodies-57-20261123)
opaque 0x9267, 0x229680, 0x41c
c3_at 0x9683, 1, push ebx ; VA=0062A69C
c3_at 0x9684, 1, push esi ; VA=0062A69D
c3_at 0x9685, 1, push edi ; VA=0062A69E
c3_at 0x9686, 1, push ebp ; VA=0062A69F
c3_at 0x9687, 5, call near 0x404954 ; VA=0062A6A0
c3_at 0x968c, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=0062A6A5
c3_at 0x968e, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=0062A6A7
c3_at 0x9690, 4, cmp byte [byte ebp + 0x10], strict byte 0 ; VA=0062A6A9
c3_at 0x9694, 2, je short 0x62a6e4 ; VA=0062A6AD
c3_at 0x9696, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=0062A6AF
c3_at 0x9698, 5, call near 0x62b77c ; VA=0062A6B1
c3_at 0x969d, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0062A6B6
c3_at 0x969f, 1, dec edi ; VA=0062A6B8
c3_at 0x96a0, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=0062A6B9
c3_at 0x96a2, 2, jl short 0x62a6e4 ; VA=0062A6BB
c3_at 0x96a4, 1, inc edi ; VA=0062A6BD
c3_at 0x96a5, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=0062A6BE
c3_at 0x96a7, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062A6C0
c3_at 0x96a9, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=0062A6C2
c3_at 0x96ab, 5, call near 0x62b754 ; VA=0062A6C4
c3_at 0x96b0, 4, cmp dword [byte eax + 8], strict byte 0 ; VA=0062A6C9
c3_at 0x96b4, 2, je short 0x62a6e0 ; VA=0062A6CD
c3_at 0x96b6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062A6CF
c3_at 0x96b8, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=0062A6D1
c3_at 0x96ba, 5, call near 0x62b754 ; VA=0062A6D3
c3_at 0x96bf, 3, mov eax, dword [byte eax + 8] ; VA=0062A6D8
c3_at 0x96c2, 5, call near 0x404574 ; VA=0062A6DB
c3_at 0x96c7, 1, inc esi ; VA=0062A6E0
c3_at 0x96c8, 1, dec edi ; VA=0062A6E1
c3_at 0x96c9, 2, jne short 0x62a6c0 ; VA=0062A6E2
c3_at 0x96cb, 3, mov eax, dword [byte ebp + 0xc] ; VA=0062A6E4
c3_at 0x96ce, 5, call near 0x89e1b4 ; VA=0062A6E7
c3_at 0x96d3, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0062A6EC
c3_at 0x96d5, 3, and dl, strict byte 0xfc ; VA=0062A6EE
c3_at 0x96d8, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=0062A6F1
c3_at 0x96da, 5, call near 0x4cc550 ; VA=0062A6F3
c3_at 0x96df, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=0062A6F8
c3_at 0x96e1, 2, jle short 0x62a703 ; VA=0062A6FA
c3_at 0x96e3, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=0062A6FC
c3_at 0x96e5, 5, call near 0x40493c ; VA=0062A6FE
c3_at 0x96ea, 1, pop ebp ; VA=0062A703
c3_at 0x96eb, 1, pop edi ; VA=0062A704
c3_at 0x96ec, 1, pop esi ; VA=0062A705
c3_at 0x96ed, 1, pop ebx ; VA=0062A706
c3_at 0x96ee, 1, ret ; VA=0062A707
c3_at 0x96ef, 1, push ebx ; VA=0062A708
c3_at 0x96f0, 1, push esi ; VA=0062A709
c3_at 0x96f1, 1, push edi ; VA=0062A70A
c3_at 0x96f2, 1, push ebp ; VA=0062A70B
c3_at 0x96f3, 1, push ecx ; VA=0062A70C
c3_at 0x96f4, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=0062A70D
c3_at 0x96f6, 3, mov dword [esp], eax ; VA=0062A70F
c3_at 0x96f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062A712
c3_at 0x96fb, 6, mov edx, dword [dword 0x6137f8] ; VA=0062A714
c3_at 0x9701, 5, call near 0x40470c ; VA=0062A71A
c3_at 0x9706, 2, c3rr 0x84, al, al ; test al, al ; VA=0062A71F
c3_at 0x9708, 2, je short 0x62a776 ; VA=0062A721
c3_at 0x970a, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=0062A723
c3_at 0x970c, 3, mov al, byte [byte esi + 0x10] ; VA=0062A725
c3_at 0x970f, 3, mov edx, dword [esp] ; VA=0062A728
c3_at 0x9712, 3, mov byte [byte edx + 0x10], al ; VA=0062A72B
c3_at 0x9715, 3, mov eax, dword [esp] ; VA=0062A72E
c3_at 0x9718, 3, mov eax, dword [byte eax + 0xc] ; VA=0062A731
c3_at 0x971b, 2, mov edx, dword [eax] ; VA=0062A734
c3_at 0x971d, 3, call dword [byte edx + 0x4c] ; VA=0062A736
c3_at 0x9720, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062A739
c3_at 0x9722, 5, call near 0x62b77c ; VA=0062A73B
c3_at 0x9727, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=0062A740
c3_at 0x9729, 1, dec ebp ; VA=0062A742
c3_at 0x972a, 2, c3rr 0x85, ebp, ebp ; test ebp, ebp ; VA=0062A743
c3_at 0x972c, 2, jl short 0x62a776 ; VA=0062A745
c3_at 0x972e, 1, inc ebp ; VA=0062A747
c3_at 0x972f, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=0062A748
c3_at 0x9731, 3, mov eax, dword [esp] ; VA=0062A74A
c3_at 0x9734, 5, call near 0x62b5b8 ; VA=0062A74D
c3_at 0x9739, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0062A752
c3_at 0x973b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062A754
c3_at 0x973d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062A756
c3_at 0x973f, 5, call near 0x62b754 ; VA=0062A758
c3_at 0x9744, 3, mov eax, dword [byte eax + 8] ; VA=0062A75D
c3_at 0x9747, 3, mov dword [byte edi + 8], eax ; VA=0062A760
c3_at 0x974a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062A763
c3_at 0x974c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062A765
c3_at 0x974e, 5, call near 0x62b754 ; VA=0062A767
c3_at 0x9753, 3, mov eax, dword [byte eax + 4] ; VA=0062A76C
c3_at 0x9756, 3, mov dword [byte edi + 4], eax ; VA=0062A76F
c3_at 0x9759, 1, inc esi ; VA=0062A772
c3_at 0x975a, 1, dec ebp ; VA=0062A773
c3_at 0x975b, 2, jne short 0x62a74a ; VA=0062A774
c3_at 0x975d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0062A776
c3_at 0x975f, 3, mov eax, dword [esp] ; VA=0062A778
c3_at 0x9762, 5, call near 0x4c43e0 ; VA=0062A77B
c3_at 0x9767, 1, pop edx ; VA=0062A780
c3_at 0x9768, 1, pop ebp ; VA=0062A781
c3_at 0x9769, 1, pop edi ; VA=0062A782
c3_at 0x976a, 1, pop esi ; VA=0062A783
c3_at 0x976b, 1, pop ebx ; VA=0062A784
c3_at 0x976c, 1, ret ; VA=0062A785
opaque 0x976d, 0x229b86, 0x2
c3_at 0x976f, 1, push ebx ; VA=0062A788
c3_at 0x9770, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=0062A789
c3_at 0x9772, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062A78B
c3_at 0x9774, 5, mov edx, strict dword 0x62a7a4 ; VA=0062A78D
c3_at 0x9779, 5, call near 0x405454 ; VA=0062A792
c3_at 0x977e, 1, pop ebx ; VA=0062A797
c3_at 0x977f, 1, ret ; VA=0062A798
opaque 0x9780, 0x229b99, 0x25
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062A788 before sub_0062A7C0
c3_at 0x97a7, 1, push ebx ; VA=0062A7C0
c3_at 0x97a8, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=0062A7C1
c3_at 0x97aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062A7C3
c3_at 0x97ac, 5, mov edx, strict dword 0x62a7dc ; VA=0062A7C5
c3_at 0x97b1, 5, call near 0x405454 ; VA=0062A7CA
c3_at 0x97b6, 1, pop ebx ; VA=0062A7CF
c3_at 0x97b7, 1, ret ; VA=0062A7D0
opaque 0x97b8, 0x229bd1, 0x27
c3_at 0x97df, 2, mov al, strict byte 1 ; VA=0062A7F8
c3_at 0x97e1, 1, ret ; VA=0062A7FA
opaque 0x97e2, 0x229bfb, 0x1
c3_at 0x97e3, 1, push ebx ; VA=0062A7FC
c3_at 0x97e4, 1, push esi ; VA=0062A7FD
c3_at 0x97e5, 1, push edi ; VA=0062A7FE
c3_at 0x97e6, 2, c3rr 0x8b, ebx, ecx ; mov ebx, ecx ; VA=0062A7FF
c3_at 0x97e8, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=0062A801
c3_at 0x97ea, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0062A803
c3_at 0x97ec, 5, mov edx, strict dword 0x62a824 ; VA=0062A805
c3_at 0x97f1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062A80A
c3_at 0x97f3, 5, call near 0x40be30 ; VA=0062A80C
c3_at 0x97f8, 2, c3rr 0x84, al, al ; test al, al ; VA=0062A811
c3_at 0x97fa, 2, je short 0x62a818 ; VA=0062A813
c3_at 0x97fc, 3, mov byte [byte edi + 0x10], bl ; VA=0062A815
c3_at 0x97ff, 1, pop edi ; VA=0062A818
c3_at 0x9800, 1, pop esi ; VA=0062A819
c3_at 0x9801, 1, pop ebx ; VA=0062A81A
c3_at 0x9802, 1, ret ; VA=0062A81B
opaque 0x9803, 0x229c1c, 0x17
    db 0x00 ; Delphi literal-pool tail fill after the pool of 0062A7FC before sub_0062A834
opaque 0x981b, 0x229c34, 0x1ef
    db 0x00 ; Delphi literal-pool tail fill after the pool of 0062A834 before sub_0062AA24
opaque 0x9a0b, 0x229e24, 0xae
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062AA24 before sub_0062AAD4
opaque 0x9abb, 0x229ed4, 0x3b
    db 0x00 ; Delphi literal-pool tail fill after the pool of 0062AAD4 before sub_0062AB10
opaque 0x9af7, 0x229f10, 0x153
    db 0x00 ; Delphi literal-pool tail fill after the pool of 0062AB10 before sub_0062AC64
opaque 0x9c4b, 0x22a064, 0xb6
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062AC64 before sub_0062AD1C
opaque 0x9d03, 0x22a11c, 0x40a
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062AD1C before sub_0062B128
opaque 0xa10f, 0x22a528, 0x402
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 0062B128 before sub_0062B52C
opaque 0xa513, 0x22a92c, 0x85
    dw C3AlignZero30 ; zero alignment before literal Single 0.0 read by Pascal 0x62b52c+62 (game-template-bodies-96-20261123)
    db C3AlignZero30 ; zero alignment before literal Single 0.0 read by Pascal 0x62b52c+62 (game-template-bodies-96-20261123)
opaque 0xa59b, 0x22a9b4, 0x4
c3_at 0xa59f, 1, push ebx ; VA=0062B5B8
c3_at 0xa5a0, 1, push esi ; VA=0062B5B9
c3_at 0xa5a1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062B5BA
c3_at 0xa5a3, 2, mov dl, strict byte 1 ; VA=0062B5BC
c3_at 0xa5a5, 5, mov eax, dword [dword 0x613794] ; VA=0062B5BE
c3_at 0xa5aa, 5, call near 0x404544 ; VA=0062B5C3
c3_at 0xa5af, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0062B5C8
c3_at 0xa5b1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062B5CA
c3_at 0xa5b3, 3, mov eax, dword [byte ebx + 0xc] ; VA=0062B5CC
c3_at 0xa5b6, 5, call near 0x89dd90 ; VA=0062B5CF
c3_at 0xa5bb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062B5D4
c3_at 0xa5bd, 1, pop esi ; VA=0062B5D6
c3_at 0xa5be, 1, pop ebx ; VA=0062B5D7
c3_at 0xa5bf, 1, ret ; VA=0062B5D8
opaque 0xa5c0, 0x22a9d9, 0x3
c3_at 0xa5c3, 1, push ebx ; VA=0062B5DC
c3_at 0xa5c4, 1, push esi ; VA=0062B5DD
c3_at 0xa5c5, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=0062B5DE
c3_at 0xa5c7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062B5E0
c3_at 0xa5c9, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0062B5E2
c3_at 0xa5cb, 2, je short 0x62b5ff ; VA=0062B5E4
c3_at 0xa5cd, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062B5E6
c3_at 0xa5cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062B5E8
c3_at 0xa5d1, 5, call near 0x62b714 ; VA=0062B5EA
c3_at 0xa5d6, 1, inc eax ; VA=0062B5EF
c3_at 0xa5d7, 2, jne short 0x62b5ff ; VA=0062B5F0
c3_at 0xa5d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062B5F2
c3_at 0xa5db, 5, call near 0x62b5b8 ; VA=0062B5F4
c3_at 0xa5e0, 3, mov dword [byte eax + 8], esi ; VA=0062B5F9
c3_at 0xa5e3, 1, pop esi ; VA=0062B5FC
c3_at 0xa5e4, 1, pop ebx ; VA=0062B5FD
c3_at 0xa5e5, 1, ret ; VA=0062B5FE
c3_at 0xa5e6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0062B5FF
c3_at 0xa5e8, 1, pop esi ; VA=0062B601
c3_at 0xa5e9, 1, pop ebx ; VA=0062B602
c3_at 0xa5ea, 1, ret ; VA=0062B603
c3_at 0xa5eb, 1, push ebx ; VA=0062B604
c3_at 0xa5ec, 1, push esi ; VA=0062B605
c3_at 0xa5ed, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=0062B606
c3_at 0xa5ef, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062B608
c3_at 0xa5f1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062B60A
c3_at 0xa5f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062B60C
c3_at 0xa5f5, 5, call near 0x62b714 ; VA=0062B60E
c3_at 0xa5fa, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0062B613
c3_at 0xa5fc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062B615
c3_at 0xa5fe, 5, call near 0x62b620 ; VA=0062B617
c3_at 0xa603, 1, pop esi ; VA=0062B61C
c3_at 0xa604, 1, pop ebx ; VA=0062B61D
c3_at 0xa605, 1, ret ; VA=0062B61E
opaque 0xa606, 0x22aa1f, 0x1
c3_at 0xa607, 1, push ebx ; VA=0062B620
c3_at 0xa608, 1, push esi ; VA=0062B621
c3_at 0xa609, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=0062B622
c3_at 0xa60b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062B624
c3_at 0xa60d, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0062B626
c3_at 0xa60f, 2, jl short 0x62b63f ; VA=0062B628
c3_at 0xa611, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062B62A
c3_at 0xa613, 5, call near 0x62b77c ; VA=0062B62C
c3_at 0xa618, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=0062B631
c3_at 0xa61a, 2, jge short 0x62b63f ; VA=0062B633
c3_at 0xa61c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062B635
c3_at 0xa61e, 3, mov eax, dword [byte ebx + 0xc] ; VA=0062B637
c3_at 0xa621, 5, call near 0x89e128 ; VA=0062B63A
c3_at 0xa626, 1, pop esi ; VA=0062B63F
c3_at 0xa627, 1, pop ebx ; VA=0062B640
c3_at 0xa628, 1, ret ; VA=0062B641
opaque 0xa629, 0x22aa42, 0x2
c3_at 0xa62b, 1, push ebx ; VA=0062B644
c3_at 0xa62c, 1, push esi ; VA=0062B645
c3_at 0xa62d, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=0062B646
c3_at 0xa62f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062B648
c3_at 0xa631, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062B64A
c3_at 0xa633, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062B64C
c3_at 0xa635, 5, call near 0x62b714 ; VA=0062B64E
c3_at 0xa63a, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=0062B653
c3_at 0xa63c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062B655
c3_at 0xa63e, 5, call near 0x62b660 ; VA=0062B657
c3_at 0xa643, 1, pop esi ; VA=0062B65C
c3_at 0xa644, 1, pop ebx ; VA=0062B65D
c3_at 0xa645, 1, ret ; VA=0062B65E
opaque 0xa646, 0x22aa5f, 0x1
c3_at 0xa647, 1, push ebx ; VA=0062B660
c3_at 0xa648, 1, push esi ; VA=0062B661
c3_at 0xa649, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=0062B662
c3_at 0xa64b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062B664
c3_at 0xa64d, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0062B666
c3_at 0xa64f, 2, jl short 0x62b6ae ; VA=0062B668
c3_at 0xa651, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062B66A
c3_at 0xa653, 5, call near 0x62b77c ; VA=0062B66C
c3_at 0xa658, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=0062B671
c3_at 0xa65a, 2, jge short 0x62b6ae ; VA=0062B673
c3_at 0xa65c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062B675
c3_at 0xa65e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062B677
c3_at 0xa660, 5, call near 0x62b754 ; VA=0062B679
c3_at 0xa665, 4, cmp dword [byte eax + 8], strict byte 0 ; VA=0062B67E
c3_at 0xa669, 2, je short 0x62b6a4 ; VA=0062B682
c3_at 0xa66b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062B684
c3_at 0xa66d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062B686
c3_at 0xa66f, 5, call near 0x62b754 ; VA=0062B688
c3_at 0xa674, 4, cmp dword [byte eax + 8], strict byte 0 ; VA=0062B68D
c3_at 0xa678, 2, je short 0x62b6a4 ; VA=0062B691
c3_at 0xa67a, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062B693
c3_at 0xa67c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062B695
c3_at 0xa67e, 5, call near 0x62b754 ; VA=0062B697
c3_at 0xa683, 3, mov eax, dword [byte eax + 8] ; VA=0062B69C
c3_at 0xa686, 5, call near 0x404574 ; VA=0062B69F
c3_at 0xa68b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=0062B6A4
c3_at 0xa68d, 3, mov eax, dword [byte ebx + 0xc] ; VA=0062B6A6
c3_at 0xa690, 5, call near 0x89e128 ; VA=0062B6A9
c3_at 0xa695, 1, pop esi ; VA=0062B6AE
c3_at 0xa696, 1, pop ebx ; VA=0062B6AF
c3_at 0xa697, 1, ret ; VA=0062B6B0
opaque 0xa698, 0x22aab1, 0x3
c3_at 0xa69b, 3, mov eax, dword [byte eax + 0xc] ; VA=0062B6B4
c3_at 0xa69e, 2, mov edx, dword [eax] ; VA=0062B6B7
c3_at 0xa6a0, 3, call dword [byte edx + 0x4c] ; VA=0062B6B9
c3_at 0xa6a3, 1, ret ; VA=0062B6BC
opaque 0xa6a4, 0x22aabd, 0x3
c3_at 0xa6a7, 1, push ebx ; VA=0062B6C0
c3_at 0xa6a8, 1, push esi ; VA=0062B6C1
c3_at 0xa6a9, 1, push edi ; VA=0062B6C2
c3_at 0xa6aa, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=0062B6C3
c3_at 0xa6ac, 3, mov eax, dword [byte esi + 0xc] ; VA=0062B6C5
c3_at 0xa6af, 3, mov edi, dword [byte eax + 0xc] ; VA=0062B6C8
c3_at 0xa6b2, 1, dec edi ; VA=0062B6CB
c3_at 0xa6b3, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=0062B6CC
c3_at 0xa6b5, 2, jl short 0x62b706 ; VA=0062B6CE
c3_at 0xa6b7, 1, inc edi ; VA=0062B6D0
c3_at 0xa6b8, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0062B6D1
c3_at 0xa6ba, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0062B6D3
c3_at 0xa6bc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062B6D5
c3_at 0xa6be, 5, call near 0x62b754 ; VA=0062B6D7
c3_at 0xa6c3, 4, cmp dword [byte eax + 8], strict byte 0 ; VA=0062B6DC
c3_at 0xa6c7, 2, je short 0x62b702 ; VA=0062B6E0
c3_at 0xa6c9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0062B6E2
c3_at 0xa6cb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062B6E4
c3_at 0xa6cd, 5, call near 0x62b754 ; VA=0062B6E6
c3_at 0xa6d2, 4, cmp dword [byte eax + 8], strict byte 0 ; VA=0062B6EB
c3_at 0xa6d6, 2, je short 0x62b702 ; VA=0062B6EF
c3_at 0xa6d8, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0062B6F1
c3_at 0xa6da, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=0062B6F3
c3_at 0xa6dc, 5, call near 0x62b754 ; VA=0062B6F5
c3_at 0xa6e1, 3, mov eax, dword [byte eax + 8] ; VA=0062B6FA
c3_at 0xa6e4, 5, call near 0x404574 ; VA=0062B6FD
c3_at 0xa6e9, 1, inc ebx ; VA=0062B702
c3_at 0xa6ea, 1, dec edi ; VA=0062B703
c3_at 0xa6eb, 2, jne short 0x62b6d3 ; VA=0062B704
c3_at 0xa6ed, 3, mov eax, dword [byte esi + 0xc] ; VA=0062B706
c3_at 0xa6f0, 2, mov edx, dword [eax] ; VA=0062B709
c3_at 0xa6f2, 3, call dword [byte edx + 0x4c] ; VA=0062B70B
c3_at 0xa6f5, 1, pop edi ; VA=0062B70E
c3_at 0xa6f6, 1, pop esi ; VA=0062B70F
c3_at 0xa6f7, 1, pop ebx ; VA=0062B710
c3_at 0xa6f8, 1, ret ; VA=0062B711
opaque 0xa6f9, 0x22ab12, 0x2
c3_at 0xa6fb, 1, push ebx ; VA=0062B714
c3_at 0xa6fc, 1, push esi ; VA=0062B715
c3_at 0xa6fd, 1, push edi ; VA=0062B716
c3_at 0xa6fe, 1, push ebp ; VA=0062B717
c3_at 0xa6ff, 1, push ecx ; VA=0062B718
c3_at 0xa700, 2, c3rr 0x8b, ebp, edx ; mov ebp, edx ; VA=0062B719
c3_at 0xa702, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=0062B71B
c3_at 0xa704, 7, mov dword [esp], strict dword 0xffffffff ; VA=0062B71D
c3_at 0xa70b, 3, mov eax, dword [byte edi + 0xc] ; VA=0062B724
c3_at 0xa70e, 3, mov esi, dword [byte eax + 0xc] ; VA=0062B727
c3_at 0xa711, 1, dec esi ; VA=0062B72A
c3_at 0xa712, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=0062B72B
c3_at 0xa714, 2, jl short 0x62b749 ; VA=0062B72D
c3_at 0xa716, 1, inc esi ; VA=0062B72F
c3_at 0xa717, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=0062B730
c3_at 0xa719, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0062B732
c3_at 0xa71b, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=0062B734
c3_at 0xa71d, 5, call near 0x62b754 ; VA=0062B736
c3_at 0xa722, 3, cmp ebp, dword [byte eax + 8] ; VA=0062B73B
c3_at 0xa725, 2, jne short 0x62b745 ; VA=0062B73E
c3_at 0xa727, 3, mov dword [esp], ebx ; VA=0062B740
c3_at 0xa72a, 2, jmp short 0x62b749 ; VA=0062B743
c3_at 0xa72c, 1, inc ebx ; VA=0062B745
c3_at 0xa72d, 1, dec esi ; VA=0062B746
c3_at 0xa72e, 2, jne short 0x62b732 ; VA=0062B747
c3_at 0xa730, 3, mov eax, dword [esp] ; VA=0062B749
c3_at 0xa733, 1, pop edx ; VA=0062B74C
c3_at 0xa734, 1, pop ebp ; VA=0062B74D
c3_at 0xa735, 1, pop edi ; VA=0062B74E
c3_at 0xa736, 1, pop esi ; VA=0062B74F
c3_at 0xa737, 1, pop ebx ; VA=0062B750
c3_at 0xa738, 1, ret ; VA=0062B751
opaque 0xa739, 0x22ab52, 0x2
c3_at 0xa73b, 1, push ebx ; VA=0062B754
c3_at 0xa73c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062B755
c3_at 0xa73e, 2, c3rr 0x85, edx, edx ; test edx, edx ; VA=0062B757
c3_at 0xa740, 2, jl short 0x62b775 ; VA=0062B759
c3_at 0xa742, 3, mov eax, dword [byte ebx + 0xc] ; VA=0062B75B
c3_at 0xa745, 3, cmp edx, dword [byte eax + 0xc] ; VA=0062B75E
c3_at 0xa748, 2, jge short 0x62b775 ; VA=0062B761
c3_at 0xa74a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062B763
c3_at 0xa74c, 5, call near 0x4c45e8 ; VA=0062B765
c3_at 0xa751, 3, mov edx, dword [byte ebx + 0xc] ; VA=0062B76A
c3_at 0xa754, 3, mov edx, dword [byte edx + 8] ; VA=0062B76D
c3_at 0xa757, 3, mov eax, dword [edx + eax*4] ; VA=0062B770
c3_at 0xa75a, 1, pop ebx ; VA=0062B773
c3_at 0xa75b, 1, ret ; VA=0062B774
c3_at 0xa75c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0062B775
c3_at 0xa75e, 1, pop ebx ; VA=0062B777
c3_at 0xa75f, 1, ret ; VA=0062B778
opaque 0xa760, 0x22ab79, 0x3
c3_at 0xa763, 3, mov eax, dword [byte eax + 0xc] ; VA=0062B77C
c3_at 0xa766, 3, mov eax, dword [byte eax + 0xc] ; VA=0062B77F
c3_at 0xa769, 1, ret ; VA=0062B782
opaque 0xa76a, 0x22ab83, 0x1
c3_at 0xa76b, 1, push ebp ; VA=0062B784
c3_at 0xa76c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0062B785
c3_at 0xa76e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0062B787
c3_at 0xa770, 1, push ebp ; VA=0062B789
c3_at 0xa771, 5, push strict dword 0x62b954 ; VA=0062B78A
c3_at 0xa776, 3, push dword fs:[eax] ; VA=0062B78F
c3_at 0xa779, 3, mov dword fs:[eax], esp ; VA=0062B792
c3_at 0xa77c, 6, inc dword [dword 0x9048dc] ; VA=0062B795
c3_at 0xa782, 6, jne near 0x62b946 ; VA=0062B79B
c3_at 0xa788, 5, mov eax, dword [dword 0x6122e8] ; VA=0062B7A1
c3_at 0xa78d, 5, call near 0x4c4228 ; VA=0062B7A6
c3_at 0xa792, 5, mov eax, dword [dword 0x612528] ; VA=0062B7AB
c3_at 0xa797, 5, call near 0x4c4228 ; VA=0062B7B0
c3_at 0xa79c, 5, mov eax, dword [dword 0x612648] ; VA=0062B7B5
c3_at 0xa7a1, 5, call near 0x4c4228 ; VA=0062B7BA
c3_at 0xa7a6, 5, mov eax, dword [dword 0x611d9c] ; VA=0062B7BF
c3_at 0xa7ab, 5, call near 0x4c4228 ; VA=0062B7C4
c3_at 0xa7b0, 5, mov eax, dword [dword 0x612874] ; VA=0062B7C9
c3_at 0xa7b5, 5, call near 0x4c4228 ; VA=0062B7CE
c3_at 0xa7ba, 5, mov eax, dword [dword 0x612ba4] ; VA=0062B7D3
c3_at 0xa7bf, 5, call near 0x4c4228 ; VA=0062B7D8
c3_at 0xa7c4, 5, mov eax, dword [dword 0x612d48] ; VA=0062B7DD
c3_at 0xa7c9, 5, call near 0x4c4228 ; VA=0062B7E2
c3_at 0xa7ce, 5, mov eax, dword [dword 0x612e80] ; VA=0062B7E7
c3_at 0xa7d3, 5, call near 0x4c4228 ; VA=0062B7EC
c3_at 0xa7d8, 5, mov eax, dword [dword 0x6130a0] ; VA=0062B7F1
c3_at 0xa7dd, 5, call near 0x4c4228 ; VA=0062B7F6
c3_at 0xa7e2, 5, mov eax, dword [dword 0x6131e8] ; VA=0062B7FB
c3_at 0xa7e7, 5, call near 0x4c4228 ; VA=0062B800
c3_at 0xa7ec, 5, mov eax, dword [dword 0x6132ec] ; VA=0062B805
c3_at 0xa7f1, 5, call near 0x4c4228 ; VA=0062B80A
c3_at 0xa7f6, 5, mov eax, dword [dword 0x6121c4] ; VA=0062B80F
c3_at 0xa7fb, 5, call near 0x4c4228 ; VA=0062B814
c3_at 0xa800, 5, mov eax, dword [dword 0x611eb8] ; VA=0062B819
c3_at 0xa805, 5, call near 0x4c4228 ; VA=0062B81E
c3_at 0xa80a, 5, mov eax, dword [dword 0x6120a8] ; VA=0062B823
c3_at 0xa80f, 5, call near 0x4c4228 ; VA=0062B828
c3_at 0xa814, 5, mov eax, dword [dword 0x6123f0] ; VA=0062B82D
c3_at 0xa819, 5, call near 0x4c4228 ; VA=0062B832
c3_at 0xa81e, 5, mov eax, dword [dword 0x6133f4] ; VA=0062B837
c3_at 0xa823, 5, call near 0x4c4228 ; VA=0062B83C
c3_at 0xa828, 5, mov eax, dword [dword 0x613568] ; VA=0062B841
c3_at 0xa82d, 5, call near 0x4c4228 ; VA=0062B846
c3_at 0xa832, 5, mov eax, dword [dword 0x613680] ; VA=0062B84B
c3_at 0xa837, 5, call near 0x4c4228 ; VA=0062B850
c3_at 0xa83c, 5, mov eax, dword [dword 0x6137f8] ; VA=0062B855
c3_at 0xa841, 5, call near 0x4c4228 ; VA=0062B85A
c3_at 0xa846, 5, mov eax, strict dword 0x8fa398 ; VA=0062B85F
c3_at 0xa84b, 5, mov ecx, strict dword 6 ; VA=0062B864
c3_at 0xa850, 6, mov edx, dword [dword 0x401118] ; VA=0062B869
c3_at 0xa856, 5, call near 0x406270 ; VA=0062B86F
c3_at 0xa85b, 5, mov eax, strict dword 0x8fa38c ; VA=0062B874
c3_at 0xa860, 5, mov ecx, strict dword 3 ; VA=0062B879
c3_at 0xa865, 6, mov edx, dword [dword 0x401118] ; VA=0062B87E
c3_at 0xa86b, 5, call near 0x406270 ; VA=0062B884
c3_at 0xa870, 5, mov eax, strict dword 0x8fa380 ; VA=0062B889
c3_at 0xa875, 5, mov ecx, strict dword 3 ; VA=0062B88E
c3_at 0xa87a, 6, mov edx, dword [dword 0x401118] ; VA=0062B893
c3_at 0xa880, 5, call near 0x406270 ; VA=0062B899
c3_at 0xa885, 5, mov eax, strict dword 0x8fa374 ; VA=0062B89E
c3_at 0xa88a, 5, mov ecx, strict dword 3 ; VA=0062B8A3
c3_at 0xa88f, 6, mov edx, dword [dword 0x401118] ; VA=0062B8A8
c3_at 0xa895, 5, call near 0x406270 ; VA=0062B8AE
c3_at 0xa89a, 5, mov eax, strict dword 0x8fa368 ; VA=0062B8B3
c3_at 0xa89f, 5, mov ecx, strict dword 3 ; VA=0062B8B8
c3_at 0xa8a4, 6, mov edx, dword [dword 0x401118] ; VA=0062B8BD
c3_at 0xa8aa, 5, call near 0x406270 ; VA=0062B8C3
c3_at 0xa8af, 5, mov eax, strict dword 0x8fa360 ; VA=0062B8C8
c3_at 0xa8b4, 5, mov ecx, strict dword 2 ; VA=0062B8CD
c3_at 0xa8b9, 6, mov edx, dword [dword 0x401118] ; VA=0062B8D2
c3_at 0xa8bf, 5, call near 0x406270 ; VA=0062B8D8
c3_at 0xa8c4, 5, mov eax, strict dword 0x8fa358 ; VA=0062B8DD
c3_at 0xa8c9, 5, mov ecx, strict dword 2 ; VA=0062B8E2
c3_at 0xa8ce, 6, mov edx, dword [dword 0x401118] ; VA=0062B8E7
c3_at 0xa8d4, 5, call near 0x406270 ; VA=0062B8ED
c3_at 0xa8d9, 5, mov eax, strict dword 0x8fa340 ; VA=0062B8F2
c3_at 0xa8de, 5, mov ecx, strict dword 6 ; VA=0062B8F7
c3_at 0xa8e3, 6, mov edx, dword [dword 0x401118] ; VA=0062B8FC
c3_at 0xa8e9, 5, call near 0x406270 ; VA=0062B902
c3_at 0xa8ee, 5, mov eax, strict dword 0x8fa330 ; VA=0062B907
c3_at 0xa8f3, 5, mov ecx, strict dword 4 ; VA=0062B90C
c3_at 0xa8f8, 6, mov edx, dword [dword 0x401118] ; VA=0062B911
c3_at 0xa8fe, 5, call near 0x406270 ; VA=0062B917
c3_at 0xa903, 5, mov eax, strict dword 0x8fa324 ; VA=0062B91C
c3_at 0xa908, 5, mov ecx, strict dword 3 ; VA=0062B921
c3_at 0xa90d, 6, mov edx, dword [dword 0x401118] ; VA=0062B926
c3_at 0xa913, 5, call near 0x406270 ; VA=0062B92C
c3_at 0xa918, 5, mov eax, strict dword 0x8fa310 ; VA=0062B931
c3_at 0xa91d, 5, mov ecx, strict dword 5 ; VA=0062B936
c3_at 0xa922, 6, mov edx, dword [dword 0x401118] ; VA=0062B93B
c3_at 0xa928, 5, call near 0x406270 ; VA=0062B941
c3_at 0xa92d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0062B946
c3_at 0xa92f, 1, pop edx ; VA=0062B948
c3_at 0xa930, 1, pop ecx ; VA=0062B949
c3_at 0xa931, 1, pop ecx ; VA=0062B94A
c3_at 0xa932, 3, mov dword fs:[eax], edx ; VA=0062B94B
c3_at 0xa935, 5, push strict dword 0x62b95b ; VA=0062B94E
c3_at 0xa93a, 1, ret ; VA=0062B953
c3_at 0xa93b, 5, jmp near 0x404d1c ; VA=0062B954
c3_at 0xa940, 2, jmp short 0x62b953 ; VA=0062B959
c3_at 0xa942, 1, pop ebp ; VA=0062B95B
c3_at 0xa943, 1, ret ; VA=0062B95C
opaque 0xa944, 0x22ad5d, 0xcf
c3_at 0xaa13, 1, push ebx ; VA=0062BA2C
c3_at 0xaa14, 1, push esi ; VA=0062BA2D
c3_at 0xaa15, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0062BA2E
c3_at 0xaa17, 5, mov ecx, strict dword 0x653058 ; VA=0062BA30
c3_at 0xaa1c, 5, mov edx, strict dword 0x62caa4 ; VA=0062BA35
c3_at 0xaa21, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BA3A
c3_at 0xaa23, 2, mov esi, dword [eax] ; VA=0062BA3C
c3_at 0xaa25, 3, call dword [byte esi + 0x30] ; VA=0062BA3E
c3_at 0xaa28, 5, mov ecx, strict dword 0x65307c ; VA=0062BA41
c3_at 0xaa2d, 5, mov edx, strict dword 0x62caf0 ; VA=0062BA46
c3_at 0xaa32, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BA4B
c3_at 0xaa34, 2, mov esi, dword [eax] ; VA=0062BA4D
c3_at 0xaa36, 3, call dword [byte esi + 0x30] ; VA=0062BA4F
c3_at 0xaa39, 5, mov ecx, strict dword 0x6530d8 ; VA=0062BA52
c3_at 0xaa3e, 5, mov edx, strict dword 0x62cb1c ; VA=0062BA57
c3_at 0xaa43, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BA5C
c3_at 0xaa45, 2, mov esi, dword [eax] ; VA=0062BA5E
c3_at 0xaa47, 3, call dword [byte esi + 0x30] ; VA=0062BA60
c3_at 0xaa4a, 5, mov ecx, strict dword 0x653134 ; VA=0062BA63
c3_at 0xaa4f, 5, mov edx, strict dword 0x62cb64 ; VA=0062BA68
c3_at 0xaa54, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BA6D
c3_at 0xaa56, 2, mov esi, dword [eax] ; VA=0062BA6F
c3_at 0xaa58, 3, call dword [byte esi + 0x30] ; VA=0062BA71
c3_at 0xaa5b, 5, mov ecx, strict dword 0x6531ec ; VA=0062BA74
c3_at 0xaa60, 5, mov edx, strict dword 0x62cbe0 ; VA=0062BA79
c3_at 0xaa65, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BA7E
c3_at 0xaa67, 2, mov esi, dword [eax] ; VA=0062BA80
c3_at 0xaa69, 3, call dword [byte esi + 0x30] ; VA=0062BA82
c3_at 0xaa6c, 5, mov ecx, strict dword 0x6532ac ; VA=0062BA85
c3_at 0xaa71, 5, mov edx, strict dword 0x62cc40 ; VA=0062BA8A
c3_at 0xaa76, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BA8F
c3_at 0xaa78, 2, mov esi, dword [eax] ; VA=0062BA91
c3_at 0xaa7a, 3, call dword [byte esi + 0x30] ; VA=0062BA93
c3_at 0xaa7d, 5, mov ecx, strict dword 0x653304 ; VA=0062BA96
c3_at 0xaa82, 5, mov edx, strict dword 0x62cca0 ; VA=0062BA9B
c3_at 0xaa87, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BAA0
c3_at 0xaa89, 2, mov esi, dword [eax] ; VA=0062BAA2
c3_at 0xaa8b, 3, call dword [byte esi + 0x30] ; VA=0062BAA4
c3_at 0xaa8e, 5, mov ecx, strict dword 0x65335c ; VA=0062BAA7
c3_at 0xaa93, 5, mov edx, strict dword 0x62cd00 ; VA=0062BAAC
c3_at 0xaa98, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BAB1
c3_at 0xaa9a, 2, mov esi, dword [eax] ; VA=0062BAB3
c3_at 0xaa9c, 3, call dword [byte esi + 0x30] ; VA=0062BAB5
c3_at 0xaa9f, 5, mov ecx, strict dword 0x653390 ; VA=0062BAB8
c3_at 0xaaa4, 5, mov edx, strict dword 0x62cd7c ; VA=0062BABD
c3_at 0xaaa9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BAC2
c3_at 0xaaab, 2, mov esi, dword [eax] ; VA=0062BAC4
c3_at 0xaaad, 3, call dword [byte esi + 0x30] ; VA=0062BAC6
c3_at 0xaab0, 5, mov ecx, strict dword 0x653474 ; VA=0062BAC9
c3_at 0xaab5, 5, mov edx, strict dword 0x62cdf8 ; VA=0062BACE
c3_at 0xaaba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BAD3
c3_at 0xaabc, 2, mov esi, dword [eax] ; VA=0062BAD5
c3_at 0xaabe, 3, call dword [byte esi + 0x30] ; VA=0062BAD7
c3_at 0xaac1, 5, mov ecx, strict dword 0x6534c4 ; VA=0062BADA
c3_at 0xaac6, 5, mov edx, strict dword 0x62ce60 ; VA=0062BADF
c3_at 0xaacb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BAE4
c3_at 0xaacd, 2, mov esi, dword [eax] ; VA=0062BAE6
c3_at 0xaacf, 3, call dword [byte esi + 0x30] ; VA=0062BAE8
c3_at 0xaad2, 5, mov ecx, strict dword 0x653548 ; VA=0062BAEB
c3_at 0xaad7, 5, mov edx, strict dword 0x62cebc ; VA=0062BAF0
c3_at 0xaadc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BAF5
c3_at 0xaade, 2, mov esi, dword [eax] ; VA=0062BAF7
c3_at 0xaae0, 3, call dword [byte esi + 0x30] ; VA=0062BAF9
c3_at 0xaae3, 5, mov ecx, strict dword 0x65362c ; VA=0062BAFC
c3_at 0xaae8, 5, mov edx, strict dword 0x62cf30 ; VA=0062BB01
c3_at 0xaaed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BB06
c3_at 0xaaef, 2, mov esi, dword [eax] ; VA=0062BB08
c3_at 0xaaf1, 3, call dword [byte esi + 0x30] ; VA=0062BB0A
c3_at 0xaaf4, 5, mov ecx, strict dword 0x653734 ; VA=0062BB0D
c3_at 0xaaf9, 5, mov edx, strict dword 0x62cfb4 ; VA=0062BB12
c3_at 0xaafe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BB17
c3_at 0xab00, 2, mov esi, dword [eax] ; VA=0062BB19
c3_at 0xab02, 3, call dword [byte esi + 0x30] ; VA=0062BB1B
c3_at 0xab05, 5, mov ecx, strict dword 0x653754 ; VA=0062BB1E
c3_at 0xab0a, 5, mov edx, strict dword 0x62d010 ; VA=0062BB23
c3_at 0xab0f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BB28
c3_at 0xab11, 2, mov esi, dword [eax] ; VA=0062BB2A
c3_at 0xab13, 3, call dword [byte esi + 0x30] ; VA=0062BB2C
c3_at 0xab16, 5, mov ecx, strict dword 0x653778 ; VA=0062BB2F
c3_at 0xab1b, 5, mov edx, strict dword 0x62d060 ; VA=0062BB34
c3_at 0xab20, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BB39
c3_at 0xab22, 2, mov esi, dword [eax] ; VA=0062BB3B
c3_at 0xab24, 3, call dword [byte esi + 0x30] ; VA=0062BB3D
c3_at 0xab27, 5, mov ecx, strict dword 0x653798 ; VA=0062BB40
c3_at 0xab2c, 5, mov edx, strict dword 0x62d0d0 ; VA=0062BB45
c3_at 0xab31, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BB4A
c3_at 0xab33, 2, mov esi, dword [eax] ; VA=0062BB4C
c3_at 0xab35, 3, call dword [byte esi + 0x30] ; VA=0062BB4E
c3_at 0xab38, 5, mov ecx, strict dword 0x6537bc ; VA=0062BB51
c3_at 0xab3d, 5, mov edx, strict dword 0x62d134 ; VA=0062BB56
c3_at 0xab42, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BB5B
c3_at 0xab44, 2, mov esi, dword [eax] ; VA=0062BB5D
c3_at 0xab46, 3, call dword [byte esi + 0x30] ; VA=0062BB5F
c3_at 0xab49, 5, mov ecx, strict dword 0x65380c ; VA=0062BB62
c3_at 0xab4e, 5, mov edx, strict dword 0x62d194 ; VA=0062BB67
c3_at 0xab53, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BB6C
c3_at 0xab55, 2, mov esi, dword [eax] ; VA=0062BB6E
c3_at 0xab57, 3, call dword [byte esi + 0x30] ; VA=0062BB70
c3_at 0xab5a, 5, mov ecx, strict dword 0x653898 ; VA=0062BB73
c3_at 0xab5f, 5, mov edx, strict dword 0x62d1e8 ; VA=0062BB78
c3_at 0xab64, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BB7D
c3_at 0xab66, 2, mov esi, dword [eax] ; VA=0062BB7F
c3_at 0xab68, 3, call dword [byte esi + 0x30] ; VA=0062BB81
c3_at 0xab6b, 5, mov ecx, strict dword 0x6538b8 ; VA=0062BB84
c3_at 0xab70, 5, mov edx, strict dword 0x62d230 ; VA=0062BB89
c3_at 0xab75, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BB8E
c3_at 0xab77, 2, mov esi, dword [eax] ; VA=0062BB90
c3_at 0xab79, 3, call dword [byte esi + 0x30] ; VA=0062BB92
c3_at 0xab7c, 5, mov ecx, strict dword 0x6538e8 ; VA=0062BB95
c3_at 0xab81, 5, mov edx, strict dword 0x62d27c ; VA=0062BB9A
c3_at 0xab86, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BB9F
c3_at 0xab88, 2, mov esi, dword [eax] ; VA=0062BBA1
c3_at 0xab8a, 3, call dword [byte esi + 0x30] ; VA=0062BBA3
c3_at 0xab8d, 5, mov ecx, strict dword 0x653990 ; VA=0062BBA6
c3_at 0xab92, 5, mov edx, strict dword 0x62d2e0 ; VA=0062BBAB
c3_at 0xab97, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BBB0
c3_at 0xab99, 2, mov esi, dword [eax] ; VA=0062BBB2
c3_at 0xab9b, 3, call dword [byte esi + 0x30] ; VA=0062BBB4
c3_at 0xab9e, 5, mov ecx, strict dword 0x653abc ; VA=0062BBB7
c3_at 0xaba3, 5, mov edx, strict dword 0x62d344 ; VA=0062BBBC
c3_at 0xaba8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BBC1
c3_at 0xabaa, 2, mov esi, dword [eax] ; VA=0062BBC3
c3_at 0xabac, 3, call dword [byte esi + 0x30] ; VA=0062BBC5
c3_at 0xabaf, 5, mov ecx, strict dword 0x653c5c ; VA=0062BBC8
c3_at 0xabb4, 5, mov edx, strict dword 0x62d398 ; VA=0062BBCD
c3_at 0xabb9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BBD2
c3_at 0xabbb, 2, mov esi, dword [eax] ; VA=0062BBD4
c3_at 0xabbd, 3, call dword [byte esi + 0x30] ; VA=0062BBD6
c3_at 0xabc0, 5, mov ecx, strict dword 0x653ca0 ; VA=0062BBD9
c3_at 0xabc5, 5, mov edx, strict dword 0x62d3ec ; VA=0062BBDE
c3_at 0xabca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BBE3
c3_at 0xabcc, 2, mov esi, dword [eax] ; VA=0062BBE5
c3_at 0xabce, 3, call dword [byte esi + 0x30] ; VA=0062BBE7
c3_at 0xabd1, 5, mov ecx, strict dword 0x653d18 ; VA=0062BBEA
c3_at 0xabd6, 5, mov edx, strict dword 0x62d454 ; VA=0062BBEF
c3_at 0xabdb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BBF4
c3_at 0xabdd, 2, mov esi, dword [eax] ; VA=0062BBF6
c3_at 0xabdf, 3, call dword [byte esi + 0x30] ; VA=0062BBF8
c3_at 0xabe2, 5, mov ecx, strict dword 0x653dcc ; VA=0062BBFB
c3_at 0xabe7, 5, mov edx, strict dword 0x62d54c ; VA=0062BC00
c3_at 0xabec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BC05
c3_at 0xabee, 2, mov esi, dword [eax] ; VA=0062BC07
c3_at 0xabf0, 3, call dword [byte esi + 0x30] ; VA=0062BC09
c3_at 0xabf3, 5, mov ecx, strict dword 0x653e68 ; VA=0062BC0C
c3_at 0xabf8, 5, mov edx, strict dword 0x62d5d4 ; VA=0062BC11
c3_at 0xabfd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BC16
c3_at 0xabff, 2, mov esi, dword [eax] ; VA=0062BC18
c3_at 0xac01, 3, call dword [byte esi + 0x30] ; VA=0062BC1A
c3_at 0xac04, 5, mov ecx, strict dword 0x653f00 ; VA=0062BC1D
c3_at 0xac09, 5, mov edx, strict dword 0x62d670 ; VA=0062BC22
c3_at 0xac0e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BC27
c3_at 0xac10, 2, mov esi, dword [eax] ; VA=0062BC29
c3_at 0xac12, 3, call dword [byte esi + 0x30] ; VA=0062BC2B
c3_at 0xac15, 5, mov ecx, strict dword 0x653f24 ; VA=0062BC2E
c3_at 0xac1a, 5, mov edx, strict dword 0x62d6c0 ; VA=0062BC33
c3_at 0xac1f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BC38
c3_at 0xac21, 2, mov esi, dword [eax] ; VA=0062BC3A
c3_at 0xac23, 3, call dword [byte esi + 0x30] ; VA=0062BC3C
c3_at 0xac26, 5, mov ecx, strict dword 0x653f48 ; VA=0062BC3F
c3_at 0xac2b, 5, mov edx, strict dword 0x62d714 ; VA=0062BC44
c3_at 0xac30, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BC49
c3_at 0xac32, 2, mov esi, dword [eax] ; VA=0062BC4B
c3_at 0xac34, 3, call dword [byte esi + 0x30] ; VA=0062BC4D
c3_at 0xac37, 5, mov ecx, strict dword 0x65405c ; VA=0062BC50
c3_at 0xac3c, 5, mov edx, strict dword 0x62d814 ; VA=0062BC55
c3_at 0xac41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BC5A
c3_at 0xac43, 2, mov esi, dword [eax] ; VA=0062BC5C
c3_at 0xac45, 3, call dword [byte esi + 0x30] ; VA=0062BC5E
c3_at 0xac48, 5, mov ecx, strict dword 0x6543d8 ; VA=0062BC61
c3_at 0xac4d, 5, mov edx, strict dword 0x62d904 ; VA=0062BC66
c3_at 0xac52, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BC6B
c3_at 0xac54, 2, mov esi, dword [eax] ; VA=0062BC6D
c3_at 0xac56, 3, call dword [byte esi + 0x30] ; VA=0062BC6F
c3_at 0xac59, 5, mov ecx, strict dword 0x654690 ; VA=0062BC72
c3_at 0xac5e, 5, mov edx, strict dword 0x62da08 ; VA=0062BC77
c3_at 0xac63, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BC7C
c3_at 0xac65, 2, mov esi, dword [eax] ; VA=0062BC7E
c3_at 0xac67, 3, call dword [byte esi + 0x30] ; VA=0062BC80
c3_at 0xac6a, 5, mov ecx, strict dword 0x6547ac ; VA=0062BC83
c3_at 0xac6f, 5, mov edx, strict dword 0x62dad0 ; VA=0062BC88
c3_at 0xac74, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BC8D
c3_at 0xac76, 2, mov esi, dword [eax] ; VA=0062BC8F
c3_at 0xac78, 3, call dword [byte esi + 0x30] ; VA=0062BC91
c3_at 0xac7b, 5, mov ecx, strict dword 0x654854 ; VA=0062BC94
c3_at 0xac80, 5, mov edx, strict dword 0x62dbb4 ; VA=0062BC99
c3_at 0xac85, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BC9E
c3_at 0xac87, 2, mov esi, dword [eax] ; VA=0062BCA0
c3_at 0xac89, 3, call dword [byte esi + 0x30] ; VA=0062BCA2
c3_at 0xac8c, 5, mov ecx, strict dword 0x654998 ; VA=0062BCA5
c3_at 0xac91, 5, mov edx, strict dword 0x62dc78 ; VA=0062BCAA
c3_at 0xac96, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BCAF
c3_at 0xac98, 2, mov esi, dword [eax] ; VA=0062BCB1
c3_at 0xac9a, 3, call dword [byte esi + 0x30] ; VA=0062BCB3
c3_at 0xac9d, 5, mov ecx, strict dword 0x654b20 ; VA=0062BCB6
c3_at 0xaca2, 5, mov edx, strict dword 0x62dd64 ; VA=0062BCBB
c3_at 0xaca7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BCC0
c3_at 0xaca9, 2, mov esi, dword [eax] ; VA=0062BCC2
c3_at 0xacab, 3, call dword [byte esi + 0x30] ; VA=0062BCC4
c3_at 0xacae, 5, mov ecx, strict dword 0x654c84 ; VA=0062BCC7
c3_at 0xacb3, 5, mov edx, strict dword 0x62de44 ; VA=0062BCCC
c3_at 0xacb8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BCD1
c3_at 0xacba, 2, mov esi, dword [eax] ; VA=0062BCD3
c3_at 0xacbc, 3, call dword [byte esi + 0x30] ; VA=0062BCD5
c3_at 0xacbf, 5, mov ecx, strict dword 0x654e0c ; VA=0062BCD8
c3_at 0xacc4, 5, mov edx, strict dword 0x62df3c ; VA=0062BCDD
c3_at 0xacc9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BCE2
c3_at 0xaccb, 2, mov esi, dword [eax] ; VA=0062BCE4
c3_at 0xaccd, 3, call dword [byte esi + 0x30] ; VA=0062BCE6
c3_at 0xacd0, 5, mov ecx, strict dword 0x654f24 ; VA=0062BCE9
c3_at 0xacd5, 5, mov edx, strict dword 0x62dfd8 ; VA=0062BCEE
c3_at 0xacda, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BCF3
c3_at 0xacdc, 2, mov esi, dword [eax] ; VA=0062BCF5
c3_at 0xacde, 3, call dword [byte esi + 0x30] ; VA=0062BCF7
c3_at 0xace1, 5, mov ecx, strict dword 0x655058 ; VA=0062BCFA
c3_at 0xace6, 5, mov edx, strict dword 0x62e018 ; VA=0062BCFF
c3_at 0xaceb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BD04
c3_at 0xaced, 2, mov esi, dword [eax] ; VA=0062BD06
c3_at 0xacef, 3, call dword [byte esi + 0x30] ; VA=0062BD08
c3_at 0xacf2, 5, mov ecx, strict dword 0x65508c ; VA=0062BD0B
c3_at 0xacf7, 5, mov edx, strict dword 0x62e070 ; VA=0062BD10
c3_at 0xacfc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BD15
c3_at 0xacfe, 2, mov esi, dword [eax] ; VA=0062BD17
c3_at 0xad00, 3, call dword [byte esi + 0x30] ; VA=0062BD19
c3_at 0xad03, 5, mov ecx, strict dword 0x6552e8 ; VA=0062BD1C
c3_at 0xad08, 5, mov edx, strict dword 0x62e0b4 ; VA=0062BD21
c3_at 0xad0d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BD26
c3_at 0xad0f, 2, mov esi, dword [eax] ; VA=0062BD28
c3_at 0xad11, 3, call dword [byte esi + 0x30] ; VA=0062BD2A
c3_at 0xad14, 5, mov ecx, strict dword 0x655308 ; VA=0062BD2D
c3_at 0xad19, 5, mov edx, strict dword 0x62e10c ; VA=0062BD32
c3_at 0xad1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BD37
c3_at 0xad20, 2, mov esi, dword [eax] ; VA=0062BD39
c3_at 0xad22, 3, call dword [byte esi + 0x30] ; VA=0062BD3B
c3_at 0xad25, 5, mov ecx, strict dword 0x65532c ; VA=0062BD3E
c3_at 0xad2a, 5, mov edx, strict dword 0x62e160 ; VA=0062BD43
c3_at 0xad2f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BD48
c3_at 0xad31, 2, mov esi, dword [eax] ; VA=0062BD4A
c3_at 0xad33, 3, call dword [byte esi + 0x30] ; VA=0062BD4C
c3_at 0xad36, 5, mov ecx, strict dword 0x65534c ; VA=0062BD4F
c3_at 0xad3b, 5, mov edx, strict dword 0x62e1bc ; VA=0062BD54
c3_at 0xad40, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BD59
c3_at 0xad42, 2, mov esi, dword [eax] ; VA=0062BD5B
c3_at 0xad44, 3, call dword [byte esi + 0x30] ; VA=0062BD5D
c3_at 0xad47, 5, mov ecx, strict dword 0x65537c ; VA=0062BD60
c3_at 0xad4c, 5, mov edx, strict dword 0x62e210 ; VA=0062BD65
c3_at 0xad51, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BD6A
c3_at 0xad53, 2, mov esi, dword [eax] ; VA=0062BD6C
c3_at 0xad55, 3, call dword [byte esi + 0x30] ; VA=0062BD6E
c3_at 0xad58, 5, mov ecx, strict dword 0x65539c ; VA=0062BD71
c3_at 0xad5d, 5, mov edx, strict dword 0x62e270 ; VA=0062BD76
c3_at 0xad62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BD7B
c3_at 0xad64, 2, mov esi, dword [eax] ; VA=0062BD7D
c3_at 0xad66, 3, call dword [byte esi + 0x30] ; VA=0062BD7F
c3_at 0xad69, 5, mov ecx, strict dword 0x6468d0 ; VA=0062BD82
c3_at 0xad6e, 5, mov edx, strict dword 0x62e2c8 ; VA=0062BD87
c3_at 0xad73, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BD8C
c3_at 0xad75, 2, mov esi, dword [eax] ; VA=0062BD8E
c3_at 0xad77, 3, call dword [byte esi + 0x30] ; VA=0062BD90
c3_at 0xad7a, 5, mov ecx, strict dword 0x646930 ; VA=0062BD93
c3_at 0xad7f, 5, mov edx, strict dword 0x62e324 ; VA=0062BD98
c3_at 0xad84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BD9D
c3_at 0xad86, 2, mov esi, dword [eax] ; VA=0062BD9F
c3_at 0xad88, 3, call dword [byte esi + 0x30] ; VA=0062BDA1
c3_at 0xad8b, 5, mov ecx, strict dword 0x646980 ; VA=0062BDA4
c3_at 0xad90, 5, mov edx, strict dword 0x62e398 ; VA=0062BDA9
c3_at 0xad95, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BDAE
c3_at 0xad97, 2, mov esi, dword [eax] ; VA=0062BDB0
c3_at 0xad99, 3, call dword [byte esi + 0x30] ; VA=0062BDB2
c3_at 0xad9c, 5, mov ecx, strict dword 0x6469f4 ; VA=0062BDB5
c3_at 0xada1, 5, mov edx, strict dword 0x62e40c ; VA=0062BDBA
c3_at 0xada6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BDBF
c3_at 0xada8, 2, mov esi, dword [eax] ; VA=0062BDC1
c3_at 0xadaa, 3, call dword [byte esi + 0x30] ; VA=0062BDC3
c3_at 0xadad, 5, mov ecx, strict dword 0x64dff8 ; VA=0062BDC6
c3_at 0xadb2, 5, mov edx, strict dword 0x62e464 ; VA=0062BDCB
c3_at 0xadb7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BDD0
c3_at 0xadb9, 2, mov esi, dword [eax] ; VA=0062BDD2
c3_at 0xadbb, 3, call dword [byte esi + 0x30] ; VA=0062BDD4
c3_at 0xadbe, 5, mov ecx, strict dword 0x64e044 ; VA=0062BDD7
c3_at 0xadc3, 5, mov edx, strict dword 0x62e4d0 ; VA=0062BDDC
c3_at 0xadc8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BDE1
c3_at 0xadca, 2, mov esi, dword [eax] ; VA=0062BDE3
c3_at 0xadcc, 3, call dword [byte esi + 0x30] ; VA=0062BDE5
c3_at 0xadcf, 5, mov ecx, strict dword 0x64e090 ; VA=0062BDE8
c3_at 0xadd4, 5, mov edx, strict dword 0x62e53c ; VA=0062BDED
c3_at 0xadd9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BDF2
c3_at 0xaddb, 2, mov esi, dword [eax] ; VA=0062BDF4
c3_at 0xaddd, 3, call dword [byte esi + 0x30] ; VA=0062BDF6
c3_at 0xade0, 5, mov ecx, strict dword 0x64e0dc ; VA=0062BDF9
c3_at 0xade5, 5, mov edx, strict dword 0x62e5a8 ; VA=0062BDFE
c3_at 0xadea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BE03
c3_at 0xadec, 2, mov esi, dword [eax] ; VA=0062BE05
c3_at 0xadee, 3, call dword [byte esi + 0x30] ; VA=0062BE07
c3_at 0xadf1, 5, mov ecx, strict dword 0x64e118 ; VA=0062BE0A
c3_at 0xadf6, 5, mov edx, strict dword 0x62e62c ; VA=0062BE0F
c3_at 0xadfb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BE14
c3_at 0xadfd, 2, mov esi, dword [eax] ; VA=0062BE16
c3_at 0xadff, 3, call dword [byte esi + 0x30] ; VA=0062BE18
c3_at 0xae02, 5, mov ecx, strict dword 0x64e154 ; VA=0062BE1B
c3_at 0xae07, 5, mov edx, strict dword 0x62e6b0 ; VA=0062BE20
c3_at 0xae0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BE25
c3_at 0xae0e, 2, mov esi, dword [eax] ; VA=0062BE27
c3_at 0xae10, 3, call dword [byte esi + 0x30] ; VA=0062BE29
c3_at 0xae13, 5, mov ecx, strict dword 0x6553c0 ; VA=0062BE2C
c3_at 0xae18, 5, mov edx, strict dword 0x62e734 ; VA=0062BE31
c3_at 0xae1d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BE36
c3_at 0xae1f, 2, mov esi, dword [eax] ; VA=0062BE38
c3_at 0xae21, 3, call dword [byte esi + 0x30] ; VA=0062BE3A
c3_at 0xae24, 5, mov ecx, strict dword 0x655450 ; VA=0062BE3D
c3_at 0xae29, 5, mov edx, strict dword 0x62e7b4 ; VA=0062BE42
c3_at 0xae2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BE47
c3_at 0xae30, 2, mov esi, dword [eax] ; VA=0062BE49
c3_at 0xae32, 3, call dword [byte esi + 0x30] ; VA=0062BE4B
c3_at 0xae35, 5, mov ecx, strict dword 0x6554e4 ; VA=0062BE4E
c3_at 0xae3a, 5, mov edx, strict dword 0x62e7f8 ; VA=0062BE53
c3_at 0xae3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BE58
c3_at 0xae41, 2, mov esi, dword [eax] ; VA=0062BE5A
c3_at 0xae43, 3, call dword [byte esi + 0x30] ; VA=0062BE5C
c3_at 0xae46, 5, mov ecx, strict dword 0x6550b8 ; VA=0062BE5F
c3_at 0xae4b, 5, mov edx, strict dword 0x62e840 ; VA=0062BE64
c3_at 0xae50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BE69
c3_at 0xae52, 2, mov esi, dword [eax] ; VA=0062BE6B
c3_at 0xae54, 3, call dword [byte esi + 0x30] ; VA=0062BE6D
c3_at 0xae57, 5, mov ecx, strict dword 0x655150 ; VA=0062BE70
c3_at 0xae5c, 5, mov edx, strict dword 0x62e8f0 ; VA=0062BE75
c3_at 0xae61, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BE7A
c3_at 0xae63, 2, mov esi, dword [eax] ; VA=0062BE7C
c3_at 0xae65, 3, call dword [byte esi + 0x30] ; VA=0062BE7E
c3_at 0xae68, 5, mov ecx, strict dword 0x6551e8 ; VA=0062BE81
c3_at 0xae6d, 5, mov edx, strict dword 0x62e9a8 ; VA=0062BE86
c3_at 0xae72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BE8B
c3_at 0xae74, 2, mov esi, dword [eax] ; VA=0062BE8D
c3_at 0xae76, 3, call dword [byte esi + 0x30] ; VA=0062BE8F
c3_at 0xae79, 5, mov ecx, strict dword 0x655208 ; VA=0062BE92
c3_at 0xae7e, 5, mov edx, strict dword 0x62e9f0 ; VA=0062BE97
c3_at 0xae83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BE9C
c3_at 0xae85, 2, mov esi, dword [eax] ; VA=0062BE9E
c3_at 0xae87, 3, call dword [byte esi + 0x30] ; VA=0062BEA0
c3_at 0xae8a, 5, mov ecx, strict dword 0x655248 ; VA=0062BEA3
c3_at 0xae8f, 5, mov edx, strict dword 0x62ea88 ; VA=0062BEA8
c3_at 0xae94, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BEAD
c3_at 0xae96, 2, mov esi, dword [eax] ; VA=0062BEAF
c3_at 0xae98, 3, call dword [byte esi + 0x30] ; VA=0062BEB1
c3_at 0xae9b, 5, mov ecx, strict dword 0x6552c8 ; VA=0062BEB4
c3_at 0xaea0, 5, mov edx, strict dword 0x62eb38 ; VA=0062BEB9
c3_at 0xaea5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BEBE
c3_at 0xaea7, 2, mov esi, dword [eax] ; VA=0062BEC0
c3_at 0xaea9, 3, call dword [byte esi + 0x30] ; VA=0062BEC2
c3_at 0xaeac, 5, mov ecx, strict dword 0x65558c ; VA=0062BEC5
c3_at 0xaeb1, 5, mov edx, strict dword 0x62eb80 ; VA=0062BECA
c3_at 0xaeb6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BECF
c3_at 0xaeb8, 2, mov esi, dword [eax] ; VA=0062BED1
c3_at 0xaeba, 3, call dword [byte esi + 0x30] ; VA=0062BED3
c3_at 0xaebd, 5, mov ecx, strict dword 0x6555fc ; VA=0062BED6
c3_at 0xaec2, 5, mov edx, strict dword 0x62ebf4 ; VA=0062BEDB
c3_at 0xaec7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BEE0
c3_at 0xaec9, 2, mov esi, dword [eax] ; VA=0062BEE2
c3_at 0xaecb, 3, call dword [byte esi + 0x30] ; VA=0062BEE4
c3_at 0xaece, 5, mov ecx, strict dword 0x655648 ; VA=0062BEE7
c3_at 0xaed3, 5, mov edx, strict dword 0x62ec6c ; VA=0062BEEC
c3_at 0xaed8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BEF1
c3_at 0xaeda, 2, mov esi, dword [eax] ; VA=0062BEF3
c3_at 0xaedc, 3, call dword [byte esi + 0x30] ; VA=0062BEF5
c3_at 0xaedf, 5, mov ecx, strict dword 0x655694 ; VA=0062BEF8
c3_at 0xaee4, 5, mov edx, strict dword 0x62ecec ; VA=0062BEFD
c3_at 0xaee9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BF02
c3_at 0xaeeb, 2, mov esi, dword [eax] ; VA=0062BF04
c3_at 0xaeed, 3, call dword [byte esi + 0x30] ; VA=0062BF06
c3_at 0xaef0, 5, mov ecx, strict dword 0x655884 ; VA=0062BF09
c3_at 0xaef5, 5, mov edx, strict dword 0x62ed60 ; VA=0062BF0E
c3_at 0xaefa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BF13
c3_at 0xaefc, 2, mov esi, dword [eax] ; VA=0062BF15
c3_at 0xaefe, 3, call dword [byte esi + 0x30] ; VA=0062BF17
c3_at 0xaf01, 5, mov ecx, strict dword 0x655930 ; VA=0062BF1A
c3_at 0xaf06, 5, mov edx, strict dword 0x62edd0 ; VA=0062BF1F
c3_at 0xaf0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BF24
c3_at 0xaf0d, 2, mov esi, dword [eax] ; VA=0062BF26
c3_at 0xaf0f, 3, call dword [byte esi + 0x30] ; VA=0062BF28
c3_at 0xaf12, 5, mov ecx, strict dword 0x6559dc ; VA=0062BF2B
c3_at 0xaf17, 5, mov edx, strict dword 0x62ee4c ; VA=0062BF30
c3_at 0xaf1c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BF35
c3_at 0xaf1e, 2, mov esi, dword [eax] ; VA=0062BF37
c3_at 0xaf20, 3, call dword [byte esi + 0x30] ; VA=0062BF39
c3_at 0xaf23, 5, mov ecx, strict dword 0x655a34 ; VA=0062BF3C
c3_at 0xaf28, 5, mov edx, strict dword 0x62eeb8 ; VA=0062BF41
c3_at 0xaf2d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BF46
c3_at 0xaf2f, 2, mov esi, dword [eax] ; VA=0062BF48
c3_at 0xaf31, 3, call dword [byte esi + 0x30] ; VA=0062BF4A
c3_at 0xaf34, 5, mov ecx, strict dword 0x655a7c ; VA=0062BF4D
c3_at 0xaf39, 5, mov edx, strict dword 0x62ef10 ; VA=0062BF52
c3_at 0xaf3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BF57
c3_at 0xaf40, 2, mov esi, dword [eax] ; VA=0062BF59
c3_at 0xaf42, 3, call dword [byte esi + 0x30] ; VA=0062BF5B
c3_at 0xaf45, 5, mov ecx, strict dword 0x655ab8 ; VA=0062BF5E
c3_at 0xaf4a, 5, mov edx, strict dword 0x62ef74 ; VA=0062BF63
c3_at 0xaf4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BF68
c3_at 0xaf51, 2, mov esi, dword [eax] ; VA=0062BF6A
c3_at 0xaf53, 3, call dword [byte esi + 0x30] ; VA=0062BF6C
c3_at 0xaf56, 5, mov ecx, strict dword 0x655b00 ; VA=0062BF6F
c3_at 0xaf5b, 5, mov edx, strict dword 0x62efd4 ; VA=0062BF74
c3_at 0xaf60, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BF79
c3_at 0xaf62, 2, mov esi, dword [eax] ; VA=0062BF7B
c3_at 0xaf64, 3, call dword [byte esi + 0x30] ; VA=0062BF7D
c3_at 0xaf67, 5, mov ecx, strict dword 0x655b28 ; VA=0062BF80
c3_at 0xaf6c, 5, mov edx, strict dword 0x62f030 ; VA=0062BF85
c3_at 0xaf71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BF8A
c3_at 0xaf73, 2, mov esi, dword [eax] ; VA=0062BF8C
c3_at 0xaf75, 3, call dword [byte esi + 0x30] ; VA=0062BF8E
c3_at 0xaf78, 5, mov ecx, strict dword 0x655b5c ; VA=0062BF91
c3_at 0xaf7d, 5, mov edx, strict dword 0x62f088 ; VA=0062BF96
c3_at 0xaf82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BF9B
c3_at 0xaf84, 2, mov esi, dword [eax] ; VA=0062BF9D
c3_at 0xaf86, 3, call dword [byte esi + 0x30] ; VA=0062BF9F
c3_at 0xaf89, 5, mov ecx, strict dword 0x655be8 ; VA=0062BFA2
c3_at 0xaf8e, 5, mov edx, strict dword 0x62f0e0 ; VA=0062BFA7
c3_at 0xaf93, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BFAC
c3_at 0xaf95, 2, mov esi, dword [eax] ; VA=0062BFAE
c3_at 0xaf97, 3, call dword [byte esi + 0x30] ; VA=0062BFB0
c3_at 0xaf9a, 5, mov ecx, strict dword 0x655c10 ; VA=0062BFB3
c3_at 0xaf9f, 5, mov edx, strict dword 0x62f140 ; VA=0062BFB8
c3_at 0xafa4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BFBD
c3_at 0xafa6, 2, mov esi, dword [eax] ; VA=0062BFBF
c3_at 0xafa8, 3, call dword [byte esi + 0x30] ; VA=0062BFC1
c3_at 0xafab, 5, mov ecx, strict dword 0x655c38 ; VA=0062BFC4
c3_at 0xafb0, 5, mov edx, strict dword 0x62f190 ; VA=0062BFC9
c3_at 0xafb5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BFCE
c3_at 0xafb7, 2, mov esi, dword [eax] ; VA=0062BFD0
c3_at 0xafb9, 3, call dword [byte esi + 0x30] ; VA=0062BFD2
c3_at 0xafbc, 5, mov ecx, strict dword 0x655d20 ; VA=0062BFD5
c3_at 0xafc1, 5, mov edx, strict dword 0x62f250 ; VA=0062BFDA
c3_at 0xafc6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BFDF
c3_at 0xafc8, 2, mov esi, dword [eax] ; VA=0062BFE1
c3_at 0xafca, 3, call dword [byte esi + 0x30] ; VA=0062BFE3
c3_at 0xafcd, 5, mov ecx, strict dword 0x655d94 ; VA=0062BFE6
c3_at 0xafd2, 5, mov edx, strict dword 0x62f2ac ; VA=0062BFEB
c3_at 0xafd7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062BFF0
c3_at 0xafd9, 2, mov esi, dword [eax] ; VA=0062BFF2
c3_at 0xafdb, 3, call dword [byte esi + 0x30] ; VA=0062BFF4
c3_at 0xafde, 5, mov ecx, strict dword 0x655db8 ; VA=0062BFF7
c3_at 0xafe3, 5, mov edx, strict dword 0x62f310 ; VA=0062BFFC
c3_at 0xafe8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C001
c3_at 0xafea, 2, mov esi, dword [eax] ; VA=0062C003
c3_at 0xafec, 3, call dword [byte esi + 0x30] ; VA=0062C005
c3_at 0xafef, 5, mov ecx, strict dword 0x655dfc ; VA=0062C008
c3_at 0xaff4, 5, mov edx, strict dword 0x62f384 ; VA=0062C00D
c3_at 0xaff9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C012
c3_at 0xaffb, 2, mov esi, dword [eax] ; VA=0062C014
c3_at 0xaffd, 3, call dword [byte esi + 0x30] ; VA=0062C016
c3_at 0xb000, 5, mov ecx, strict dword 0x655e38 ; VA=0062C019
c3_at 0xb005, 5, mov edx, strict dword 0x62f3dc ; VA=0062C01E
c3_at 0xb00a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C023
c3_at 0xb00c, 2, mov esi, dword [eax] ; VA=0062C025
c3_at 0xb00e, 3, call dword [byte esi + 0x30] ; VA=0062C027
c3_at 0xb011, 5, mov ecx, strict dword 0x655e74 ; VA=0062C02A
c3_at 0xb016, 5, mov edx, strict dword 0x62f44c ; VA=0062C02F
c3_at 0xb01b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C034
c3_at 0xb01d, 2, mov esi, dword [eax] ; VA=0062C036
c3_at 0xb01f, 3, call dword [byte esi + 0x30] ; VA=0062C038
c3_at 0xb022, 5, mov ecx, strict dword 0x655eac ; VA=0062C03B
c3_at 0xb027, 5, mov edx, strict dword 0x62f4a4 ; VA=0062C040
c3_at 0xb02c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C045
c3_at 0xb02e, 2, mov esi, dword [eax] ; VA=0062C047
c3_at 0xb030, 3, call dword [byte esi + 0x30] ; VA=0062C049
c3_at 0xb033, 5, mov ecx, strict dword 0x655ed4 ; VA=0062C04C
c3_at 0xb038, 5, mov edx, strict dword 0x62f510 ; VA=0062C051
c3_at 0xb03d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C056
c3_at 0xb03f, 2, mov esi, dword [eax] ; VA=0062C058
c3_at 0xb041, 3, call dword [byte esi + 0x30] ; VA=0062C05A
c3_at 0xb044, 5, mov ecx, strict dword 0x655efc ; VA=0062C05D
c3_at 0xb049, 5, mov edx, strict dword 0x62f570 ; VA=0062C062
c3_at 0xb04e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C067
c3_at 0xb050, 2, mov esi, dword [eax] ; VA=0062C069
c3_at 0xb052, 3, call dword [byte esi + 0x30] ; VA=0062C06B
c3_at 0xb055, 5, mov ecx, strict dword 0x655f24 ; VA=0062C06E
c3_at 0xb05a, 5, mov edx, strict dword 0x62f5dc ; VA=0062C073
c3_at 0xb05f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C078
c3_at 0xb061, 2, mov esi, dword [eax] ; VA=0062C07A
c3_at 0xb063, 3, call dword [byte esi + 0x30] ; VA=0062C07C
c3_at 0xb066, 5, mov ecx, strict dword 0x655f48 ; VA=0062C07F
c3_at 0xb06b, 5, mov edx, strict dword 0x62f630 ; VA=0062C084
c3_at 0xb070, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C089
c3_at 0xb072, 2, mov esi, dword [eax] ; VA=0062C08B
c3_at 0xb074, 3, call dword [byte esi + 0x30] ; VA=0062C08D
c3_at 0xb077, 5, mov ecx, strict dword 0x655f94 ; VA=0062C090
c3_at 0xb07c, 5, mov edx, strict dword 0x62f688 ; VA=0062C095
c3_at 0xb081, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C09A
c3_at 0xb083, 2, mov esi, dword [eax] ; VA=0062C09C
c3_at 0xb085, 3, call dword [byte esi + 0x30] ; VA=0062C09E
c3_at 0xb088, 5, mov ecx, strict dword 0x655fb8 ; VA=0062C0A1
c3_at 0xb08d, 5, mov edx, strict dword 0x62f6dc ; VA=0062C0A6
c3_at 0xb092, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C0AB
c3_at 0xb094, 2, mov esi, dword [eax] ; VA=0062C0AD
c3_at 0xb096, 3, call dword [byte esi + 0x30] ; VA=0062C0AF
c3_at 0xb099, 5, mov ecx, strict dword 0x656004 ; VA=0062C0B2
c3_at 0xb09e, 5, mov edx, strict dword 0x62f730 ; VA=0062C0B7
c3_at 0xb0a3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C0BC
c3_at 0xb0a5, 2, mov esi, dword [eax] ; VA=0062C0BE
c3_at 0xb0a7, 3, call dword [byte esi + 0x30] ; VA=0062C0C0
c3_at 0xb0aa, 5, mov ecx, strict dword 0x656028 ; VA=0062C0C3
c3_at 0xb0af, 5, mov edx, strict dword 0x62f78c ; VA=0062C0C8
c3_at 0xb0b4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C0CD
c3_at 0xb0b6, 2, mov esi, dword [eax] ; VA=0062C0CF
c3_at 0xb0b8, 3, call dword [byte esi + 0x30] ; VA=0062C0D1
c3_at 0xb0bb, 5, mov ecx, strict dword 0x656074 ; VA=0062C0D4
c3_at 0xb0c0, 5, mov edx, strict dword 0x62f7f4 ; VA=0062C0D9
c3_at 0xb0c5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C0DE
c3_at 0xb0c7, 2, mov esi, dword [eax] ; VA=0062C0E0
c3_at 0xb0c9, 3, call dword [byte esi + 0x30] ; VA=0062C0E2
c3_at 0xb0cc, 5, mov ecx, strict dword 0x65609c ; VA=0062C0E5
c3_at 0xb0d1, 5, mov edx, strict dword 0x62f84c ; VA=0062C0EA
c3_at 0xb0d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C0EF
c3_at 0xb0d8, 2, mov esi, dword [eax] ; VA=0062C0F1
c3_at 0xb0da, 3, call dword [byte esi + 0x30] ; VA=0062C0F3
c3_at 0xb0dd, 5, mov ecx, strict dword 0x6560c4 ; VA=0062C0F6
c3_at 0xb0e2, 5, mov edx, strict dword 0x62f8ac ; VA=0062C0FB
c3_at 0xb0e7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C100
c3_at 0xb0e9, 2, mov esi, dword [eax] ; VA=0062C102
c3_at 0xb0eb, 3, call dword [byte esi + 0x30] ; VA=0062C104
c3_at 0xb0ee, 5, mov ecx, strict dword 0x6560ec ; VA=0062C107
c3_at 0xb0f3, 5, mov edx, strict dword 0x62f904 ; VA=0062C10C
c3_at 0xb0f8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C111
c3_at 0xb0fa, 2, mov esi, dword [eax] ; VA=0062C113
c3_at 0xb0fc, 3, call dword [byte esi + 0x30] ; VA=0062C115
c3_at 0xb0ff, 5, mov ecx, strict dword 0x656114 ; VA=0062C118
c3_at 0xb104, 5, mov edx, strict dword 0x62f964 ; VA=0062C11D
c3_at 0xb109, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C122
c3_at 0xb10b, 2, mov esi, dword [eax] ; VA=0062C124
c3_at 0xb10d, 3, call dword [byte esi + 0x30] ; VA=0062C126
c3_at 0xb110, 5, mov ecx, strict dword 0x65613c ; VA=0062C129
c3_at 0xb115, 5, mov edx, strict dword 0x62f9c0 ; VA=0062C12E
c3_at 0xb11a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C133
c3_at 0xb11c, 2, mov esi, dword [eax] ; VA=0062C135
c3_at 0xb11e, 3, call dword [byte esi + 0x30] ; VA=0062C137
c3_at 0xb121, 5, mov ecx, strict dword 0x65618c ; VA=0062C13A
c3_at 0xb126, 5, mov edx, strict dword 0x62fa24 ; VA=0062C13F
c3_at 0xb12b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C144
c3_at 0xb12d, 2, mov esi, dword [eax] ; VA=0062C146
c3_at 0xb12f, 3, call dword [byte esi + 0x30] ; VA=0062C148
c3_at 0xb132, 5, mov ecx, strict dword 0x6561b4 ; VA=0062C14B
c3_at 0xb137, 5, mov edx, strict dword 0x62fa7c ; VA=0062C150
c3_at 0xb13c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C155
c3_at 0xb13e, 2, mov esi, dword [eax] ; VA=0062C157
c3_at 0xb140, 3, call dword [byte esi + 0x30] ; VA=0062C159
c3_at 0xb143, 5, mov ecx, strict dword 0x656204 ; VA=0062C15C
c3_at 0xb148, 5, mov edx, strict dword 0x62fadc ; VA=0062C161
c3_at 0xb14d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C166
c3_at 0xb14f, 2, mov esi, dword [eax] ; VA=0062C168
c3_at 0xb151, 3, call dword [byte esi + 0x30] ; VA=0062C16A
c3_at 0xb154, 5, mov ecx, strict dword 0x656234 ; VA=0062C16D
c3_at 0xb159, 5, mov edx, strict dword 0x62fb34 ; VA=0062C172
c3_at 0xb15e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C177
c3_at 0xb160, 2, mov esi, dword [eax] ; VA=0062C179
c3_at 0xb162, 3, call dword [byte esi + 0x30] ; VA=0062C17B
c3_at 0xb165, 5, mov ecx, strict dword 0x656260 ; VA=0062C17E
c3_at 0xb16a, 5, mov edx, strict dword 0x62fb94 ; VA=0062C183
c3_at 0xb16f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C188
c3_at 0xb171, 2, mov esi, dword [eax] ; VA=0062C18A
c3_at 0xb173, 3, call dword [byte esi + 0x30] ; VA=0062C18C
c3_at 0xb176, 5, mov ecx, strict dword 0x6562b0 ; VA=0062C18F
c3_at 0xb17b, 5, mov edx, strict dword 0x62fbfc ; VA=0062C194
c3_at 0xb180, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C199
c3_at 0xb182, 2, mov esi, dword [eax] ; VA=0062C19B
c3_at 0xb184, 3, call dword [byte esi + 0x30] ; VA=0062C19D
c3_at 0xb187, 5, mov ecx, strict dword 0x656330 ; VA=0062C1A0
c3_at 0xb18c, 5, mov edx, strict dword 0x62fc9c ; VA=0062C1A5
c3_at 0xb191, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C1AA
c3_at 0xb193, 2, mov esi, dword [eax] ; VA=0062C1AC
c3_at 0xb195, 3, call dword [byte esi + 0x30] ; VA=0062C1AE
c3_at 0xb198, 5, mov ecx, strict dword 0x6563e8 ; VA=0062C1B1
c3_at 0xb19d, 5, mov edx, strict dword 0x62fd14 ; VA=0062C1B6
c3_at 0xb1a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C1BB
c3_at 0xb1a4, 2, mov esi, dword [eax] ; VA=0062C1BD
c3_at 0xb1a6, 3, call dword [byte esi + 0x30] ; VA=0062C1BF
c3_at 0xb1a9, 5, mov ecx, strict dword 0x64f824 ; VA=0062C1C2
c3_at 0xb1ae, 5, mov edx, strict dword 0x62fd78 ; VA=0062C1C7
c3_at 0xb1b3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C1CC
c3_at 0xb1b5, 2, mov esi, dword [eax] ; VA=0062C1CE
c3_at 0xb1b7, 3, call dword [byte esi + 0x30] ; VA=0062C1D0
c3_at 0xb1ba, 5, mov ecx, strict dword 0x64f89c ; VA=0062C1D3
c3_at 0xb1bf, 5, mov edx, strict dword 0x62fe18 ; VA=0062C1D8
c3_at 0xb1c4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C1DD
c3_at 0xb1c6, 2, mov esi, dword [eax] ; VA=0062C1DF
c3_at 0xb1c8, 3, call dword [byte esi + 0x30] ; VA=0062C1E1
c3_at 0xb1cb, 5, mov ecx, strict dword 0x64f910 ; VA=0062C1E4
c3_at 0xb1d0, 5, mov edx, strict dword 0x62fed4 ; VA=0062C1E9
c3_at 0xb1d5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C1EE
c3_at 0xb1d7, 2, mov esi, dword [eax] ; VA=0062C1F0
c3_at 0xb1d9, 3, call dword [byte esi + 0x30] ; VA=0062C1F2
c3_at 0xb1dc, 5, mov ecx, strict dword 0x64f9ac ; VA=0062C1F5
c3_at 0xb1e1, 5, mov edx, strict dword 0x62ff7c ; VA=0062C1FA
c3_at 0xb1e6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C1FF
c3_at 0xb1e8, 2, mov esi, dword [eax] ; VA=0062C201
c3_at 0xb1ea, 3, call dword [byte esi + 0x30] ; VA=0062C203
c3_at 0xb1ed, 5, mov ecx, strict dword 0x64fa3c ; VA=0062C206
c3_at 0xb1f2, 5, mov edx, strict dword 0x630040 ; VA=0062C20B
c3_at 0xb1f7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C210
c3_at 0xb1f9, 2, mov esi, dword [eax] ; VA=0062C212
c3_at 0xb1fb, 3, call dword [byte esi + 0x30] ; VA=0062C214
c3_at 0xb1fe, 5, mov ecx, strict dword 0x64fad8 ; VA=0062C217
c3_at 0xb203, 5, mov edx, strict dword 0x6300e8 ; VA=0062C21C
c3_at 0xb208, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C221
c3_at 0xb20a, 2, mov esi, dword [eax] ; VA=0062C223
c3_at 0xb20c, 3, call dword [byte esi + 0x30] ; VA=0062C225
c3_at 0xb20f, 5, mov ecx, strict dword 0x64fb68 ; VA=0062C228
c3_at 0xb214, 5, mov edx, strict dword 0x6301ac ; VA=0062C22D
c3_at 0xb219, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C232
c3_at 0xb21b, 2, mov esi, dword [eax] ; VA=0062C234
c3_at 0xb21d, 3, call dword [byte esi + 0x30] ; VA=0062C236
c3_at 0xb220, 5, mov ecx, strict dword 0x64fc30 ; VA=0062C239
c3_at 0xb225, 5, mov edx, strict dword 0x630278 ; VA=0062C23E
c3_at 0xb22a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C243
c3_at 0xb22c, 2, mov esi, dword [eax] ; VA=0062C245
c3_at 0xb22e, 3, call dword [byte esi + 0x30] ; VA=0062C247
c3_at 0xb231, 5, mov ecx, strict dword 0x64fcec ; VA=0062C24A
c3_at 0xb236, 5, mov edx, strict dword 0x630360 ; VA=0062C24F
c3_at 0xb23b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C254
c3_at 0xb23d, 2, mov esi, dword [eax] ; VA=0062C256
c3_at 0xb23f, 3, call dword [byte esi + 0x30] ; VA=0062C258
c3_at 0xb242, 5, mov ecx, strict dword 0x64fd64 ; VA=0062C25B
c3_at 0xb247, 5, mov edx, strict dword 0x6303e4 ; VA=0062C260
c3_at 0xb24c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C265
c3_at 0xb24e, 2, mov esi, dword [eax] ; VA=0062C267
c3_at 0xb250, 3, call dword [byte esi + 0x30] ; VA=0062C269
c3_at 0xb253, 5, mov ecx, strict dword 0x64fdd4 ; VA=0062C26C
c3_at 0xb258, 5, mov edx, strict dword 0x630484 ; VA=0062C271
c3_at 0xb25d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C276
c3_at 0xb25f, 2, mov esi, dword [eax] ; VA=0062C278
c3_at 0xb261, 3, call dword [byte esi + 0x30] ; VA=0062C27A
c3_at 0xb264, 5, mov ecx, strict dword 0x64fe4c ; VA=0062C27D
c3_at 0xb269, 5, mov edx, strict dword 0x63050c ; VA=0062C282
c3_at 0xb26e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C287
c3_at 0xb270, 2, mov esi, dword [eax] ; VA=0062C289
c3_at 0xb272, 3, call dword [byte esi + 0x30] ; VA=0062C28B
c3_at 0xb275, 5, mov ecx, strict dword 0x64febc ; VA=0062C28E
c3_at 0xb27a, 5, mov edx, strict dword 0x6305b0 ; VA=0062C293
c3_at 0xb27f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C298
c3_at 0xb281, 2, mov esi, dword [eax] ; VA=0062C29A
c3_at 0xb283, 3, call dword [byte esi + 0x30] ; VA=0062C29C
c3_at 0xb286, 5, mov ecx, strict dword 0x64ff38 ; VA=0062C29F
c3_at 0xb28b, 5, mov edx, strict dword 0x630638 ; VA=0062C2A4
c3_at 0xb290, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C2A9
c3_at 0xb292, 2, mov esi, dword [eax] ; VA=0062C2AB
c3_at 0xb294, 3, call dword [byte esi + 0x30] ; VA=0062C2AD
c3_at 0xb297, 5, mov ecx, strict dword 0x65650c ; VA=0062C2B0
c3_at 0xb29c, 5, mov edx, strict dword 0x6306dc ; VA=0062C2B5
c3_at 0xb2a1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C2BA
c3_at 0xb2a3, 2, mov esi, dword [eax] ; VA=0062C2BC
c3_at 0xb2a5, 3, call dword [byte esi + 0x30] ; VA=0062C2BE
c3_at 0xb2a8, 5, mov ecx, strict dword 0x656534 ; VA=0062C2C1
c3_at 0xb2ad, 5, mov edx, strict dword 0x630738 ; VA=0062C2C6
c3_at 0xb2b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C2CB
c3_at 0xb2b4, 2, mov esi, dword [eax] ; VA=0062C2CD
c3_at 0xb2b6, 3, call dword [byte esi + 0x30] ; VA=0062C2CF
c3_at 0xb2b9, 5, mov ecx, strict dword 0x65655c ; VA=0062C2D2
c3_at 0xb2be, 5, mov edx, strict dword 0x6307a0 ; VA=0062C2D7
c3_at 0xb2c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C2DC
c3_at 0xb2c5, 2, mov esi, dword [eax] ; VA=0062C2DE
c3_at 0xb2c7, 3, call dword [byte esi + 0x30] ; VA=0062C2E0
c3_at 0xb2ca, 5, mov ecx, strict dword 0x6565b8 ; VA=0062C2E3
c3_at 0xb2cf, 5, mov edx, strict dword 0x630844 ; VA=0062C2E8
c3_at 0xb2d4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C2ED
c3_at 0xb2d6, 2, mov esi, dword [eax] ; VA=0062C2EF
c3_at 0xb2d8, 3, call dword [byte esi + 0x30] ; VA=0062C2F1
c3_at 0xb2db, 5, mov ecx, strict dword 0x6565f4 ; VA=0062C2F4
c3_at 0xb2e0, 5, mov edx, strict dword 0x6308d0 ; VA=0062C2F9
c3_at 0xb2e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C2FE
c3_at 0xb2e7, 2, mov esi, dword [eax] ; VA=0062C300
c3_at 0xb2e9, 3, call dword [byte esi + 0x30] ; VA=0062C302
c3_at 0xb2ec, 5, mov ecx, strict dword 0x656634 ; VA=0062C305
c3_at 0xb2f1, 5, mov edx, strict dword 0x63094c ; VA=0062C30A
c3_at 0xb2f6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C30F
c3_at 0xb2f8, 2, mov esi, dword [eax] ; VA=0062C311
c3_at 0xb2fa, 3, call dword [byte esi + 0x30] ; VA=0062C313
c3_at 0xb2fd, 5, mov ecx, strict dword 0x656674 ; VA=0062C316
c3_at 0xb302, 5, mov edx, strict dword 0x6309cc ; VA=0062C31B
c3_at 0xb307, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C320
c3_at 0xb309, 2, mov esi, dword [eax] ; VA=0062C322
c3_at 0xb30b, 3, call dword [byte esi + 0x30] ; VA=0062C324
c3_at 0xb30e, 5, mov ecx, strict dword 0x6566f8 ; VA=0062C327
c3_at 0xb313, 5, mov edx, strict dword 0x630a54 ; VA=0062C32C
c3_at 0xb318, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C331
c3_at 0xb31a, 2, mov esi, dword [eax] ; VA=0062C333
c3_at 0xb31c, 3, call dword [byte esi + 0x30] ; VA=0062C335
c3_at 0xb31f, 5, mov ecx, strict dword 0x656754 ; VA=0062C338
c3_at 0xb324, 5, mov edx, strict dword 0x630ae0 ; VA=0062C33D
c3_at 0xb329, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C342
c3_at 0xb32b, 2, mov esi, dword [eax] ; VA=0062C344
c3_at 0xb32d, 3, call dword [byte esi + 0x30] ; VA=0062C346
c3_at 0xb330, 5, mov ecx, strict dword 0x6567b0 ; VA=0062C349
c3_at 0xb335, 5, mov edx, strict dword 0x630b60 ; VA=0062C34E
c3_at 0xb33a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C353
c3_at 0xb33c, 2, mov esi, dword [eax] ; VA=0062C355
c3_at 0xb33e, 3, call dword [byte esi + 0x30] ; VA=0062C357
c3_at 0xb341, 5, mov ecx, strict dword 0x656844 ; VA=0062C35A
c3_at 0xb346, 5, mov edx, strict dword 0x630be8 ; VA=0062C35F
c3_at 0xb34b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C364
c3_at 0xb34d, 2, mov esi, dword [eax] ; VA=0062C366
c3_at 0xb34f, 3, call dword [byte esi + 0x30] ; VA=0062C368
c3_at 0xb352, 5, mov ecx, strict dword 0x6568d8 ; VA=0062C36B
c3_at 0xb357, 5, mov edx, strict dword 0x630c70 ; VA=0062C370
c3_at 0xb35c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C375
c3_at 0xb35e, 2, mov esi, dword [eax] ; VA=0062C377
c3_at 0xb360, 3, call dword [byte esi + 0x30] ; VA=0062C379
c3_at 0xb363, 5, mov ecx, strict dword 0x65696c ; VA=0062C37C
c3_at 0xb368, 5, mov edx, strict dword 0x630cf4 ; VA=0062C381
c3_at 0xb36d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C386
c3_at 0xb36f, 2, mov esi, dword [eax] ; VA=0062C388
c3_at 0xb371, 3, call dword [byte esi + 0x30] ; VA=0062C38A
c3_at 0xb374, 5, mov ecx, strict dword 0x6569c8 ; VA=0062C38D
c3_at 0xb379, 5, mov edx, strict dword 0x630d70 ; VA=0062C392
c3_at 0xb37e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C397
c3_at 0xb380, 2, mov esi, dword [eax] ; VA=0062C399
c3_at 0xb382, 3, call dword [byte esi + 0x30] ; VA=0062C39B
c3_at 0xb385, 5, mov ecx, strict dword 0x656a24 ; VA=0062C39E
c3_at 0xb38a, 5, mov edx, strict dword 0x630dec ; VA=0062C3A3
c3_at 0xb38f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C3A8
c3_at 0xb391, 2, mov esi, dword [eax] ; VA=0062C3AA
c3_at 0xb393, 3, call dword [byte esi + 0x30] ; VA=0062C3AC
c3_at 0xb396, 5, mov ecx, strict dword 0x656a80 ; VA=0062C3AF
c3_at 0xb39b, 5, mov edx, strict dword 0x630e70 ; VA=0062C3B4
c3_at 0xb3a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C3B9
c3_at 0xb3a2, 2, mov esi, dword [eax] ; VA=0062C3BB
c3_at 0xb3a4, 3, call dword [byte esi + 0x30] ; VA=0062C3BD
c3_at 0xb3a7, 5, mov ecx, strict dword 0x656adc ; VA=0062C3C0
c3_at 0xb3ac, 5, mov edx, strict dword 0x630ef0 ; VA=0062C3C5
c3_at 0xb3b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C3CA
c3_at 0xb3b3, 2, mov esi, dword [eax] ; VA=0062C3CC
c3_at 0xb3b5, 3, call dword [byte esi + 0x30] ; VA=0062C3CE
c3_at 0xb3b8, 5, mov ecx, strict dword 0x656b38 ; VA=0062C3D1
c3_at 0xb3bd, 5, mov edx, strict dword 0x630f70 ; VA=0062C3D6
c3_at 0xb3c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C3DB
c3_at 0xb3c4, 2, mov esi, dword [eax] ; VA=0062C3DD
c3_at 0xb3c6, 3, call dword [byte esi + 0x30] ; VA=0062C3DF
c3_at 0xb3c9, 5, mov ecx, strict dword 0x656b98 ; VA=0062C3E2
c3_at 0xb3ce, 5, mov edx, strict dword 0x631004 ; VA=0062C3E7
c3_at 0xb3d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C3EC
c3_at 0xb3d5, 2, mov esi, dword [eax] ; VA=0062C3EE
c3_at 0xb3d7, 3, call dword [byte esi + 0x30] ; VA=0062C3F0
c3_at 0xb3da, 5, mov ecx, strict dword 0x656c0c ; VA=0062C3F3
c3_at 0xb3df, 5, mov edx, strict dword 0x631098 ; VA=0062C3F8
c3_at 0xb3e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C3FD
c3_at 0xb3e6, 2, mov esi, dword [eax] ; VA=0062C3FF
c3_at 0xb3e8, 3, call dword [byte esi + 0x30] ; VA=0062C401
c3_at 0xb3eb, 5, mov ecx, strict dword 0x651f30 ; VA=0062C404
c3_at 0xb3f0, 5, mov edx, strict dword 0x63112c ; VA=0062C409
c3_at 0xb3f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C40E
c3_at 0xb3f7, 2, mov esi, dword [eax] ; VA=0062C410
c3_at 0xb3f9, 3, call dword [byte esi + 0x30] ; VA=0062C412
c3_at 0xb3fc, 5, mov ecx, strict dword 0x651f54 ; VA=0062C415
c3_at 0xb401, 5, mov edx, strict dword 0x63118c ; VA=0062C41A
c3_at 0xb406, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C41F
c3_at 0xb408, 2, mov esi, dword [eax] ; VA=0062C421
c3_at 0xb40a, 3, call dword [byte esi + 0x30] ; VA=0062C423
c3_at 0xb40d, 5, mov ecx, strict dword 0x651f98 ; VA=0062C426
c3_at 0xb412, 5, mov edx, strict dword 0x6311f0 ; VA=0062C42B
c3_at 0xb417, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C430
c3_at 0xb419, 2, mov esi, dword [eax] ; VA=0062C432
c3_at 0xb41b, 3, call dword [byte esi + 0x30] ; VA=0062C434
c3_at 0xb41e, 5, mov ecx, strict dword 0x651fd8 ; VA=0062C437
c3_at 0xb423, 5, mov edx, strict dword 0x631244 ; VA=0062C43C
c3_at 0xb428, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C441
c3_at 0xb42a, 2, mov esi, dword [eax] ; VA=0062C443
c3_at 0xb42c, 3, call dword [byte esi + 0x30] ; VA=0062C445
c3_at 0xb42f, 5, mov ecx, strict dword 0x652024 ; VA=0062C448
c3_at 0xb434, 5, mov edx, strict dword 0x63129c ; VA=0062C44D
c3_at 0xb439, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C452
c3_at 0xb43b, 2, mov esi, dword [eax] ; VA=0062C454
c3_at 0xb43d, 3, call dword [byte esi + 0x30] ; VA=0062C456
c3_at 0xb440, 5, mov ecx, strict dword 0x652064 ; VA=0062C459
c3_at 0xb445, 5, mov edx, strict dword 0x6312f0 ; VA=0062C45E
c3_at 0xb44a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C463
c3_at 0xb44c, 2, mov esi, dword [eax] ; VA=0062C465
c3_at 0xb44e, 3, call dword [byte esi + 0x30] ; VA=0062C467
c3_at 0xb451, 5, mov ecx, strict dword 0x6520b0 ; VA=0062C46A
c3_at 0xb456, 5, mov edx, strict dword 0x631348 ; VA=0062C46F
c3_at 0xb45b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C474
c3_at 0xb45d, 2, mov esi, dword [eax] ; VA=0062C476
c3_at 0xb45f, 3, call dword [byte esi + 0x30] ; VA=0062C478
c3_at 0xb462, 5, mov ecx, strict dword 0x6520f0 ; VA=0062C47B
c3_at 0xb467, 5, mov edx, strict dword 0x63139c ; VA=0062C480
c3_at 0xb46c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C485
c3_at 0xb46e, 2, mov esi, dword [eax] ; VA=0062C487
c3_at 0xb470, 3, call dword [byte esi + 0x30] ; VA=0062C489
c3_at 0xb473, 5, mov ecx, strict dword 0x65213c ; VA=0062C48C
c3_at 0xb478, 5, mov edx, strict dword 0x6313f8 ; VA=0062C491
c3_at 0xb47d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C496
c3_at 0xb47f, 2, mov esi, dword [eax] ; VA=0062C498
c3_at 0xb481, 3, call dword [byte esi + 0x30] ; VA=0062C49A
c3_at 0xb484, 5, mov ecx, strict dword 0x6521d0 ; VA=0062C49D
c3_at 0xb489, 5, mov edx, strict dword 0x6314b0 ; VA=0062C4A2
c3_at 0xb48e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C4A7
c3_at 0xb490, 2, mov esi, dword [eax] ; VA=0062C4A9
c3_at 0xb492, 3, call dword [byte esi + 0x30] ; VA=0062C4AB
c3_at 0xb495, 5, mov ecx, strict dword 0x652244 ; VA=0062C4AE
c3_at 0xb49a, 5, mov edx, strict dword 0x631534 ; VA=0062C4B3
c3_at 0xb49f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C4B8
c3_at 0xb4a1, 2, mov esi, dword [eax] ; VA=0062C4BA
c3_at 0xb4a3, 3, call dword [byte esi + 0x30] ; VA=0062C4BC
c3_at 0xb4a6, 5, mov ecx, strict dword 0x65236c ; VA=0062C4BF
c3_at 0xb4ab, 5, mov edx, strict dword 0x6315a8 ; VA=0062C4C4
c3_at 0xb4b0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C4C9
c3_at 0xb4b2, 2, mov esi, dword [eax] ; VA=0062C4CB
c3_at 0xb4b4, 3, call dword [byte esi + 0x30] ; VA=0062C4CD
c3_at 0xb4b7, 5, mov ecx, strict dword 0x65241c ; VA=0062C4D0
c3_at 0xb4bc, 5, mov edx, strict dword 0x631640 ; VA=0062C4D5
c3_at 0xb4c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C4DA
c3_at 0xb4c3, 2, mov esi, dword [eax] ; VA=0062C4DC
c3_at 0xb4c5, 3, call dword [byte esi + 0x30] ; VA=0062C4DE
c3_at 0xb4c8, 5, mov ecx, strict dword 0x652468 ; VA=0062C4E1
c3_at 0xb4cd, 5, mov edx, strict dword 0x63169c ; VA=0062C4E6
c3_at 0xb4d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C4EB
c3_at 0xb4d4, 2, mov esi, dword [eax] ; VA=0062C4ED
c3_at 0xb4d6, 3, call dword [byte esi + 0x30] ; VA=0062C4EF
c3_at 0xb4d9, 5, mov ecx, strict dword 0x6524b4 ; VA=0062C4F2
c3_at 0xb4de, 5, mov edx, strict dword 0x6316fc ; VA=0062C4F7
c3_at 0xb4e3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C4FC
c3_at 0xb4e5, 2, mov esi, dword [eax] ; VA=0062C4FE
c3_at 0xb4e7, 3, call dword [byte esi + 0x30] ; VA=0062C500
c3_at 0xb4ea, 5, mov ecx, strict dword 0x6524f4 ; VA=0062C503
c3_at 0xb4ef, 5, mov edx, strict dword 0x631754 ; VA=0062C508
c3_at 0xb4f4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C50D
c3_at 0xb4f6, 2, mov esi, dword [eax] ; VA=0062C50F
c3_at 0xb4f8, 3, call dword [byte esi + 0x30] ; VA=0062C511
c3_at 0xb4fb, 5, mov ecx, strict dword 0x652534 ; VA=0062C514
c3_at 0xb500, 5, mov edx, strict dword 0x6317b0 ; VA=0062C519
c3_at 0xb505, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C51E
c3_at 0xb507, 2, mov esi, dword [eax] ; VA=0062C520
c3_at 0xb509, 3, call dword [byte esi + 0x30] ; VA=0062C522
c3_at 0xb50c, 5, mov ecx, strict dword 0x652574 ; VA=0062C525
c3_at 0xb511, 5, mov edx, strict dword 0x63180c ; VA=0062C52A
c3_at 0xb516, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C52F
c3_at 0xb518, 2, mov esi, dword [eax] ; VA=0062C531
c3_at 0xb51a, 3, call dword [byte esi + 0x30] ; VA=0062C533
c3_at 0xb51d, 5, mov ecx, strict dword 0x6525b4 ; VA=0062C536
c3_at 0xb522, 5, mov edx, strict dword 0x63186c ; VA=0062C53B
c3_at 0xb527, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C540
c3_at 0xb529, 2, mov esi, dword [eax] ; VA=0062C542
c3_at 0xb52b, 3, call dword [byte esi + 0x30] ; VA=0062C544
c3_at 0xb52e, 5, mov ecx, strict dword 0x6525f4 ; VA=0062C547
c3_at 0xb533, 5, mov edx, strict dword 0x6318c0 ; VA=0062C54C
c3_at 0xb538, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C551
c3_at 0xb53a, 2, mov esi, dword [eax] ; VA=0062C553
c3_at 0xb53c, 3, call dword [byte esi + 0x30] ; VA=0062C555
c3_at 0xb53f, 5, mov ecx, strict dword 0x652634 ; VA=0062C558
c3_at 0xb544, 5, mov edx, strict dword 0x631918 ; VA=0062C55D
c3_at 0xb549, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C562
c3_at 0xb54b, 2, mov esi, dword [eax] ; VA=0062C564
c3_at 0xb54d, 3, call dword [byte esi + 0x30] ; VA=0062C566
c3_at 0xb550, 5, mov ecx, strict dword 0x652674 ; VA=0062C569
c3_at 0xb555, 5, mov edx, strict dword 0x631974 ; VA=0062C56E
c3_at 0xb55a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C573
c3_at 0xb55c, 2, mov esi, dword [eax] ; VA=0062C575
c3_at 0xb55e, 3, call dword [byte esi + 0x30] ; VA=0062C577
c3_at 0xb561, 5, mov ecx, strict dword 0x6526b4 ; VA=0062C57A
c3_at 0xb566, 5, mov edx, strict dword 0x6319d4 ; VA=0062C57F
c3_at 0xb56b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C584
c3_at 0xb56d, 2, mov esi, dword [eax] ; VA=0062C586
c3_at 0xb56f, 3, call dword [byte esi + 0x30] ; VA=0062C588
c3_at 0xb572, 5, mov ecx, strict dword 0x652700 ; VA=0062C58B
c3_at 0xb577, 5, mov edx, strict dword 0x631a28 ; VA=0062C590
c3_at 0xb57c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C595
c3_at 0xb57e, 2, mov esi, dword [eax] ; VA=0062C597
c3_at 0xb580, 3, call dword [byte esi + 0x30] ; VA=0062C599
c3_at 0xb583, 5, mov ecx, strict dword 0x652740 ; VA=0062C59C
c3_at 0xb588, 5, mov edx, strict dword 0x631a80 ; VA=0062C5A1
c3_at 0xb58d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C5A6
c3_at 0xb58f, 2, mov esi, dword [eax] ; VA=0062C5A8
c3_at 0xb591, 3, call dword [byte esi + 0x30] ; VA=0062C5AA
c3_at 0xb594, 5, mov ecx, strict dword 0x652784 ; VA=0062C5AD
c3_at 0xb599, 5, mov edx, strict dword 0x631ad8 ; VA=0062C5B2
c3_at 0xb59e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C5B7
c3_at 0xb5a0, 2, mov esi, dword [eax] ; VA=0062C5B9
c3_at 0xb5a2, 3, call dword [byte esi + 0x30] ; VA=0062C5BB
c3_at 0xb5a5, 5, mov ecx, strict dword 0x652800 ; VA=0062C5BE
c3_at 0xb5aa, 5, mov edx, strict dword 0x631b34 ; VA=0062C5C3
c3_at 0xb5af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C5C8
c3_at 0xb5b1, 2, mov esi, dword [eax] ; VA=0062C5CA
c3_at 0xb5b3, 3, call dword [byte esi + 0x30] ; VA=0062C5CC
c3_at 0xb5b6, 5, mov ecx, strict dword 0x652854 ; VA=0062C5CF
c3_at 0xb5bb, 5, mov edx, strict dword 0x631b8c ; VA=0062C5D4
c3_at 0xb5c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C5D9
c3_at 0xb5c2, 2, mov esi, dword [eax] ; VA=0062C5DB
c3_at 0xb5c4, 3, call dword [byte esi + 0x30] ; VA=0062C5DD
c3_at 0xb5c7, 5, mov ecx, strict dword 0x6528d0 ; VA=0062C5E0
c3_at 0xb5cc, 5, mov edx, strict dword 0x631bec ; VA=0062C5E5
c3_at 0xb5d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C5EA
c3_at 0xb5d3, 2, mov esi, dword [eax] ; VA=0062C5EC
c3_at 0xb5d5, 3, call dword [byte esi + 0x30] ; VA=0062C5EE
c3_at 0xb5d8, 5, mov ecx, strict dword 0x65290c ; VA=0062C5F1
c3_at 0xb5dd, 5, mov edx, strict dword 0x631c40 ; VA=0062C5F6
c3_at 0xb5e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C5FB
c3_at 0xb5e4, 2, mov esi, dword [eax] ; VA=0062C5FD
c3_at 0xb5e6, 3, call dword [byte esi + 0x30] ; VA=0062C5FF
c3_at 0xb5e9, 5, mov ecx, strict dword 0x65293c ; VA=0062C602
c3_at 0xb5ee, 5, mov edx, strict dword 0x631c98 ; VA=0062C607
c3_at 0xb5f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C60C
c3_at 0xb5f5, 2, mov esi, dword [eax] ; VA=0062C60E
c3_at 0xb5f7, 3, call dword [byte esi + 0x30] ; VA=0062C610
c3_at 0xb5fa, 5, mov ecx, strict dword 0x652978 ; VA=0062C613
c3_at 0xb5ff, 5, mov edx, strict dword 0x631ce8 ; VA=0062C618
c3_at 0xb604, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C61D
c3_at 0xb606, 2, mov esi, dword [eax] ; VA=0062C61F
c3_at 0xb608, 3, call dword [byte esi + 0x30] ; VA=0062C621
c3_at 0xb60b, 5, mov ecx, strict dword 0x6529a8 ; VA=0062C624
c3_at 0xb610, 5, mov edx, strict dword 0x631d40 ; VA=0062C629
c3_at 0xb615, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C62E
c3_at 0xb617, 2, mov esi, dword [eax] ; VA=0062C630
c3_at 0xb619, 3, call dword [byte esi + 0x30] ; VA=0062C632
c3_at 0xb61c, 5, mov ecx, strict dword 0x6529e4 ; VA=0062C635
c3_at 0xb621, 5, mov edx, strict dword 0x631d94 ; VA=0062C63A
c3_at 0xb626, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C63F
c3_at 0xb628, 2, mov esi, dword [eax] ; VA=0062C641
c3_at 0xb62a, 3, call dword [byte esi + 0x30] ; VA=0062C643
c3_at 0xb62d, 5, mov ecx, strict dword 0x652a14 ; VA=0062C646
c3_at 0xb632, 5, mov edx, strict dword 0x631df0 ; VA=0062C64B
c3_at 0xb637, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C650
c3_at 0xb639, 2, mov esi, dword [eax] ; VA=0062C652
c3_at 0xb63b, 3, call dword [byte esi + 0x30] ; VA=0062C654
c3_at 0xb63e, 5, mov ecx, strict dword 0x652a50 ; VA=0062C657
c3_at 0xb643, 5, mov edx, strict dword 0x631e44 ; VA=0062C65C
c3_at 0xb648, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C661
c3_at 0xb64a, 2, mov esi, dword [eax] ; VA=0062C663
c3_at 0xb64c, 3, call dword [byte esi + 0x30] ; VA=0062C665
c3_at 0xb64f, 5, mov ecx, strict dword 0x652a80 ; VA=0062C668
c3_at 0xb654, 5, mov edx, strict dword 0x631e9c ; VA=0062C66D
c3_at 0xb659, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C672
c3_at 0xb65b, 2, mov esi, dword [eax] ; VA=0062C674
c3_at 0xb65d, 3, call dword [byte esi + 0x30] ; VA=0062C676
c3_at 0xb660, 5, mov ecx, strict dword 0x652abc ; VA=0062C679
c3_at 0xb665, 5, mov edx, strict dword 0x631ef0 ; VA=0062C67E
c3_at 0xb66a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C683
c3_at 0xb66c, 2, mov esi, dword [eax] ; VA=0062C685
c3_at 0xb66e, 3, call dword [byte esi + 0x30] ; VA=0062C687
c3_at 0xb671, 5, mov ecx, strict dword 0x652aec ; VA=0062C68A
c3_at 0xb676, 5, mov edx, strict dword 0x631f48 ; VA=0062C68F
c3_at 0xb67b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C694
c3_at 0xb67d, 2, mov esi, dword [eax] ; VA=0062C696
c3_at 0xb67f, 3, call dword [byte esi + 0x30] ; VA=0062C698
c3_at 0xb682, 5, mov ecx, strict dword 0x652b28 ; VA=0062C69B
c3_at 0xb687, 5, mov edx, strict dword 0x631f9c ; VA=0062C6A0
c3_at 0xb68c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C6A5
c3_at 0xb68e, 2, mov esi, dword [eax] ; VA=0062C6A7
c3_at 0xb690, 3, call dword [byte esi + 0x30] ; VA=0062C6A9
c3_at 0xb693, 5, mov ecx, strict dword 0x652b58 ; VA=0062C6AC
c3_at 0xb698, 5, mov edx, strict dword 0x631ff4 ; VA=0062C6B1
c3_at 0xb69d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C6B6
c3_at 0xb69f, 2, mov esi, dword [eax] ; VA=0062C6B8
c3_at 0xb6a1, 3, call dword [byte esi + 0x30] ; VA=0062C6BA
c3_at 0xb6a4, 5, mov ecx, strict dword 0x652b94 ; VA=0062C6BD
c3_at 0xb6a9, 5, mov edx, strict dword 0x632048 ; VA=0062C6C2
c3_at 0xb6ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C6C7
c3_at 0xb6b0, 2, mov esi, dword [eax] ; VA=0062C6C9
c3_at 0xb6b2, 3, call dword [byte esi + 0x30] ; VA=0062C6CB
c3_at 0xb6b5, 5, mov ecx, strict dword 0x652bc4 ; VA=0062C6CE
c3_at 0xb6ba, 5, mov edx, strict dword 0x6320a0 ; VA=0062C6D3
c3_at 0xb6bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C6D8
c3_at 0xb6c1, 2, mov esi, dword [eax] ; VA=0062C6DA
c3_at 0xb6c3, 3, call dword [byte esi + 0x30] ; VA=0062C6DC
c3_at 0xb6c6, 5, mov ecx, strict dword 0x652c00 ; VA=0062C6DF
c3_at 0xb6cb, 5, mov edx, strict dword 0x6320fc ; VA=0062C6E4
c3_at 0xb6d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C6E9
c3_at 0xb6d2, 2, mov esi, dword [eax] ; VA=0062C6EB
c3_at 0xb6d4, 3, call dword [byte esi + 0x30] ; VA=0062C6ED
c3_at 0xb6d7, 5, mov ecx, strict dword 0x656c80 ; VA=0062C6F0
c3_at 0xb6dc, 5, mov edx, strict dword 0x63215c ; VA=0062C6F5
c3_at 0xb6e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C6FA
c3_at 0xb6e3, 2, mov esi, dword [eax] ; VA=0062C6FC
c3_at 0xb6e5, 3, call dword [byte esi + 0x30] ; VA=0062C6FE
c3_at 0xb6e8, 5, mov ecx, strict dword 0x656cec ; VA=0062C701
c3_at 0xb6ed, 5, mov edx, strict dword 0x6321d0 ; VA=0062C706
c3_at 0xb6f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C70B
c3_at 0xb6f4, 2, mov esi, dword [eax] ; VA=0062C70D
c3_at 0xb6f6, 3, call dword [byte esi + 0x30] ; VA=0062C70F
c3_at 0xb6f9, 5, mov ecx, strict dword 0x656d40 ; VA=0062C712
c3_at 0xb6fe, 5, mov edx, strict dword 0x63222c ; VA=0062C717
c3_at 0xb703, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C71C
c3_at 0xb705, 2, mov esi, dword [eax] ; VA=0062C71E
c3_at 0xb707, 3, call dword [byte esi + 0x30] ; VA=0062C720
c3_at 0xb70a, 5, mov ecx, strict dword 0x656d64 ; VA=0062C723
c3_at 0xb70f, 5, mov edx, strict dword 0x632280 ; VA=0062C728
c3_at 0xb714, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C72D
c3_at 0xb716, 2, mov esi, dword [eax] ; VA=0062C72F
c3_at 0xb718, 3, call dword [byte esi + 0x30] ; VA=0062C731
c3_at 0xb71b, 5, mov ecx, strict dword 0x656ddc ; VA=0062C734
c3_at 0xb720, 5, mov edx, strict dword 0x6322d4 ; VA=0062C739
c3_at 0xb725, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C73E
c3_at 0xb727, 2, mov esi, dword [eax] ; VA=0062C740
c3_at 0xb729, 3, call dword [byte esi + 0x30] ; VA=0062C742
c3_at 0xb72c, 5, mov ecx, strict dword 0x656e24 ; VA=0062C745
c3_at 0xb731, 5, mov edx, strict dword 0x63231c ; VA=0062C74A
c3_at 0xb736, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C74F
c3_at 0xb738, 2, mov esi, dword [eax] ; VA=0062C751
c3_at 0xb73a, 3, call dword [byte esi + 0x30] ; VA=0062C753
c3_at 0xb73d, 5, mov ecx, strict dword 0x656e58 ; VA=0062C756
c3_at 0xb742, 5, mov edx, strict dword 0x632364 ; VA=0062C75B
c3_at 0xb747, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C760
c3_at 0xb749, 2, mov esi, dword [eax] ; VA=0062C762
c3_at 0xb74b, 3, call dword [byte esi + 0x30] ; VA=0062C764
c3_at 0xb74e, 5, mov ecx, strict dword 0x656eb0 ; VA=0062C767
c3_at 0xb753, 5, mov edx, strict dword 0x6323dc ; VA=0062C76C
c3_at 0xb758, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C771
c3_at 0xb75a, 2, mov esi, dword [eax] ; VA=0062C773
c3_at 0xb75c, 3, call dword [byte esi + 0x30] ; VA=0062C775
c3_at 0xb75f, 5, mov ecx, strict dword 0x656efc ; VA=0062C778
c3_at 0xb764, 5, mov edx, strict dword 0x632440 ; VA=0062C77D
c3_at 0xb769, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C782
c3_at 0xb76b, 2, mov esi, dword [eax] ; VA=0062C784
c3_at 0xb76d, 3, call dword [byte esi + 0x30] ; VA=0062C786
c3_at 0xb770, 5, mov ecx, strict dword 0x656f54 ; VA=0062C789
c3_at 0xb775, 5, mov edx, strict dword 0x6324b8 ; VA=0062C78E
c3_at 0xb77a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C793
c3_at 0xb77c, 2, mov esi, dword [eax] ; VA=0062C795
c3_at 0xb77e, 3, call dword [byte esi + 0x30] ; VA=0062C797
c3_at 0xb781, 5, mov ecx, strict dword 0x656f74 ; VA=0062C79A
c3_at 0xb786, 5, mov edx, strict dword 0x632518 ; VA=0062C79F
c3_at 0xb78b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C7A4
c3_at 0xb78d, 2, mov esi, dword [eax] ; VA=0062C7A6
c3_at 0xb78f, 3, call dword [byte esi + 0x30] ; VA=0062C7A8
c3_at 0xb792, 5, mov ecx, strict dword 0x656fa0 ; VA=0062C7AB
c3_at 0xb797, 5, mov edx, strict dword 0x63257c ; VA=0062C7B0
c3_at 0xb79c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C7B5
c3_at 0xb79e, 2, mov esi, dword [eax] ; VA=0062C7B7
c3_at 0xb7a0, 3, call dword [byte esi + 0x30] ; VA=0062C7B9
c3_at 0xb7a3, 5, mov ecx, strict dword 0x656fd8 ; VA=0062C7BC
c3_at 0xb7a8, 5, mov edx, strict dword 0x6325e4 ; VA=0062C7C1
c3_at 0xb7ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C7C6
c3_at 0xb7af, 2, mov esi, dword [eax] ; VA=0062C7C8
c3_at 0xb7b1, 3, call dword [byte esi + 0x30] ; VA=0062C7CA
c3_at 0xb7b4, 5, mov ecx, strict dword 0x657014 ; VA=0062C7CD
c3_at 0xb7b9, 5, mov edx, strict dword 0x632630 ; VA=0062C7D2
c3_at 0xb7be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C7D7
c3_at 0xb7c0, 2, mov esi, dword [eax] ; VA=0062C7D9
c3_at 0xb7c2, 3, call dword [byte esi + 0x30] ; VA=0062C7DB
c3_at 0xb7c5, 5, mov ecx, strict dword 0x657044 ; VA=0062C7DE
c3_at 0xb7ca, 5, mov edx, strict dword 0x632684 ; VA=0062C7E3
c3_at 0xb7cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C7E8
c3_at 0xb7d1, 2, mov esi, dword [eax] ; VA=0062C7EA
c3_at 0xb7d3, 3, call dword [byte esi + 0x30] ; VA=0062C7EC
c3_at 0xb7d6, 5, mov ecx, strict dword 0x657080 ; VA=0062C7EF
c3_at 0xb7db, 5, mov edx, strict dword 0x6326d4 ; VA=0062C7F4
c3_at 0xb7e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C7F9
c3_at 0xb7e2, 2, mov esi, dword [eax] ; VA=0062C7FB
c3_at 0xb7e4, 3, call dword [byte esi + 0x30] ; VA=0062C7FD
c3_at 0xb7e7, 5, mov ecx, strict dword 0x6570c0 ; VA=0062C800
c3_at 0xb7ec, 5, mov edx, strict dword 0x63271c ; VA=0062C805
c3_at 0xb7f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C80A
c3_at 0xb7f3, 2, mov esi, dword [eax] ; VA=0062C80C
c3_at 0xb7f5, 3, call dword [byte esi + 0x30] ; VA=0062C80E
c3_at 0xb7f8, 5, mov ecx, strict dword 0x657114 ; VA=0062C811
c3_at 0xb7fd, 5, mov edx, strict dword 0x632774 ; VA=0062C816
c3_at 0xb802, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C81B
c3_at 0xb804, 2, mov esi, dword [eax] ; VA=0062C81D
c3_at 0xb806, 3, call dword [byte esi + 0x30] ; VA=0062C81F
c3_at 0xb809, 5, mov ecx, strict dword 0x657148 ; VA=0062C822
c3_at 0xb80e, 5, mov edx, strict dword 0x6327c4 ; VA=0062C827
c3_at 0xb813, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C82C
c3_at 0xb815, 2, mov esi, dword [eax] ; VA=0062C82E
c3_at 0xb817, 3, call dword [byte esi + 0x30] ; VA=0062C830
c3_at 0xb81a, 5, mov ecx, strict dword 0x657188 ; VA=0062C833
c3_at 0xb81f, 5, mov edx, strict dword 0x632820 ; VA=0062C838
c3_at 0xb824, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C83D
c3_at 0xb826, 2, mov esi, dword [eax] ; VA=0062C83F
c3_at 0xb828, 3, call dword [byte esi + 0x30] ; VA=0062C841
c3_at 0xb82b, 5, mov ecx, strict dword 0x6571c8 ; VA=0062C844
c3_at 0xb830, 5, mov edx, strict dword 0x63287c ; VA=0062C849
c3_at 0xb835, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C84E
c3_at 0xb837, 2, mov esi, dword [eax] ; VA=0062C850
c3_at 0xb839, 3, call dword [byte esi + 0x30] ; VA=0062C852
c3_at 0xb83c, 5, mov ecx, strict dword 0x657224 ; VA=0062C855
c3_at 0xb841, 5, mov edx, strict dword 0x6328e0 ; VA=0062C85A
c3_at 0xb846, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C85F
c3_at 0xb848, 2, mov esi, dword [eax] ; VA=0062C861
c3_at 0xb84a, 3, call dword [byte esi + 0x30] ; VA=0062C863
c3_at 0xb84d, 5, mov ecx, strict dword 0x657264 ; VA=0062C866
c3_at 0xb852, 5, mov edx, strict dword 0x63293c ; VA=0062C86B
c3_at 0xb857, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C870
c3_at 0xb859, 2, mov esi, dword [eax] ; VA=0062C872
c3_at 0xb85b, 3, call dword [byte esi + 0x30] ; VA=0062C874
c3_at 0xb85e, 5, mov ecx, strict dword 0x6572a0 ; VA=0062C877
c3_at 0xb863, 5, mov edx, strict dword 0x63299c ; VA=0062C87C
c3_at 0xb868, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C881
c3_at 0xb86a, 2, mov esi, dword [eax] ; VA=0062C883
c3_at 0xb86c, 3, call dword [byte esi + 0x30] ; VA=0062C885
c3_at 0xb86f, 5, mov ecx, strict dword 0x6572c8 ; VA=0062C888
c3_at 0xb874, 5, mov edx, strict dword 0x6329f4 ; VA=0062C88D
c3_at 0xb879, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C892
c3_at 0xb87b, 2, mov esi, dword [eax] ; VA=0062C894
c3_at 0xb87d, 3, call dword [byte esi + 0x30] ; VA=0062C896
c3_at 0xb880, 5, mov ecx, strict dword 0x6572ec ; VA=0062C899
c3_at 0xb885, 5, mov edx, strict dword 0x632a58 ; VA=0062C89E
c3_at 0xb88a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C8A3
c3_at 0xb88c, 2, mov esi, dword [eax] ; VA=0062C8A5
c3_at 0xb88e, 3, call dword [byte esi + 0x30] ; VA=0062C8A7
c3_at 0xb891, 5, mov ecx, strict dword 0x657314 ; VA=0062C8AA
c3_at 0xb896, 5, mov edx, strict dword 0x632a98 ; VA=0062C8AF
c3_at 0xb89b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C8B4
c3_at 0xb89d, 2, mov esi, dword [eax] ; VA=0062C8B6
c3_at 0xb89f, 3, call dword [byte esi + 0x30] ; VA=0062C8B8
c3_at 0xb8a2, 5, mov ecx, strict dword 0x657344 ; VA=0062C8BB
c3_at 0xb8a7, 5, mov edx, strict dword 0x632ae4 ; VA=0062C8C0
c3_at 0xb8ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C8C5
c3_at 0xb8ae, 2, mov esi, dword [eax] ; VA=0062C8C7
c3_at 0xb8b0, 3, call dword [byte esi + 0x30] ; VA=0062C8C9
c3_at 0xb8b3, 5, mov ecx, strict dword 0x65736c ; VA=0062C8CC
c3_at 0xb8b8, 5, mov edx, strict dword 0x632b40 ; VA=0062C8D1
c3_at 0xb8bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C8D6
c3_at 0xb8bf, 2, mov esi, dword [eax] ; VA=0062C8D8
c3_at 0xb8c1, 3, call dword [byte esi + 0x30] ; VA=0062C8DA
c3_at 0xb8c4, 5, mov ecx, strict dword 0x657394 ; VA=0062C8DD
c3_at 0xb8c9, 5, mov edx, strict dword 0x632ba8 ; VA=0062C8E2
c3_at 0xb8ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C8E7
c3_at 0xb8d0, 2, mov esi, dword [eax] ; VA=0062C8E9
c3_at 0xb8d2, 3, call dword [byte esi + 0x30] ; VA=0062C8EB
c3_at 0xb8d5, 5, mov ecx, strict dword 0x6573c8 ; VA=0062C8EE
c3_at 0xb8da, 5, mov edx, strict dword 0x632be8 ; VA=0062C8F3
c3_at 0xb8df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C8F8
c3_at 0xb8e1, 2, mov esi, dword [eax] ; VA=0062C8FA
c3_at 0xb8e3, 3, call dword [byte esi + 0x30] ; VA=0062C8FC
c3_at 0xb8e6, 5, mov ecx, strict dword 0x6573f8 ; VA=0062C8FF
c3_at 0xb8eb, 5, mov edx, strict dword 0x632c30 ; VA=0062C904
c3_at 0xb8f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C909
c3_at 0xb8f2, 2, mov esi, dword [eax] ; VA=0062C90B
c3_at 0xb8f4, 3, call dword [byte esi + 0x30] ; VA=0062C90D
c3_at 0xb8f7, 5, mov ecx, strict dword 0x65742c ; VA=0062C910
c3_at 0xb8fc, 5, mov edx, strict dword 0x632c8c ; VA=0062C915
c3_at 0xb901, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C91A
c3_at 0xb903, 2, mov esi, dword [eax] ; VA=0062C91C
c3_at 0xb905, 3, call dword [byte esi + 0x30] ; VA=0062C91E
c3_at 0xb908, 5, mov ecx, strict dword 0x657454 ; VA=0062C921
c3_at 0xb90d, 5, mov edx, strict dword 0x632cf0 ; VA=0062C926
c3_at 0xb912, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C92B
c3_at 0xb914, 2, mov esi, dword [eax] ; VA=0062C92D
c3_at 0xb916, 3, call dword [byte esi + 0x30] ; VA=0062C92F
c3_at 0xb919, 5, mov ecx, strict dword 0x657488 ; VA=0062C932
c3_at 0xb91e, 5, mov edx, strict dword 0x632d30 ; VA=0062C937
c3_at 0xb923, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C93C
c3_at 0xb925, 2, mov esi, dword [eax] ; VA=0062C93E
c3_at 0xb927, 3, call dword [byte esi + 0x30] ; VA=0062C940
c3_at 0xb92a, 5, mov ecx, strict dword 0x6574b8 ; VA=0062C943
c3_at 0xb92f, 5, mov edx, strict dword 0x632d7c ; VA=0062C948
c3_at 0xb934, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C94D
c3_at 0xb936, 2, mov esi, dword [eax] ; VA=0062C94F
c3_at 0xb938, 3, call dword [byte esi + 0x30] ; VA=0062C951
c3_at 0xb93b, 5, mov ecx, strict dword 0x6574ec ; VA=0062C954
c3_at 0xb940, 5, mov edx, strict dword 0x632dd8 ; VA=0062C959
c3_at 0xb945, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C95E
c3_at 0xb947, 2, mov esi, dword [eax] ; VA=0062C960
c3_at 0xb949, 3, call dword [byte esi + 0x30] ; VA=0062C962
c3_at 0xb94c, 5, mov ecx, strict dword 0x657514 ; VA=0062C965
c3_at 0xb951, 5, mov edx, strict dword 0x632e40 ; VA=0062C96A
c3_at 0xb956, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C96F
c3_at 0xb958, 2, mov esi, dword [eax] ; VA=0062C971
c3_at 0xb95a, 3, call dword [byte esi + 0x30] ; VA=0062C973
c3_at 0xb95d, 5, mov ecx, strict dword 0x65753c ; VA=0062C976
c3_at 0xb962, 5, mov edx, strict dword 0x632e84 ; VA=0062C97B
c3_at 0xb967, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C980
c3_at 0xb969, 2, mov esi, dword [eax] ; VA=0062C982
c3_at 0xb96b, 3, call dword [byte esi + 0x30] ; VA=0062C984
c3_at 0xb96e, 5, mov ecx, strict dword 0x65756c ; VA=0062C987
c3_at 0xb973, 5, mov edx, strict dword 0x632ed0 ; VA=0062C98C
c3_at 0xb978, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C991
c3_at 0xb97a, 2, mov esi, dword [eax] ; VA=0062C993
c3_at 0xb97c, 3, call dword [byte esi + 0x30] ; VA=0062C995
c3_at 0xb97f, 5, mov ecx, strict dword 0x657594 ; VA=0062C998
c3_at 0xb984, 5, mov edx, strict dword 0x632f30 ; VA=0062C99D
c3_at 0xb989, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C9A2
c3_at 0xb98b, 2, mov esi, dword [eax] ; VA=0062C9A4
c3_at 0xb98d, 3, call dword [byte esi + 0x30] ; VA=0062C9A6
c3_at 0xb990, 5, mov ecx, strict dword 0x6575bc ; VA=0062C9A9
c3_at 0xb995, 5, mov edx, strict dword 0x632f98 ; VA=0062C9AE
c3_at 0xb99a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C9B3
c3_at 0xb99c, 2, mov esi, dword [eax] ; VA=0062C9B5
c3_at 0xb99e, 3, call dword [byte esi + 0x30] ; VA=0062C9B7
c3_at 0xb9a1, 5, mov ecx, strict dword 0x657604 ; VA=0062C9BA
c3_at 0xb9a6, 5, mov edx, strict dword 0x632ff8 ; VA=0062C9BF
c3_at 0xb9ab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C9C4
c3_at 0xb9ad, 2, mov esi, dword [eax] ; VA=0062C9C6
c3_at 0xb9af, 3, call dword [byte esi + 0x30] ; VA=0062C9C8
c3_at 0xb9b2, 5, mov ecx, strict dword 0x65764c ; VA=0062C9CB
c3_at 0xb9b7, 5, mov edx, strict dword 0x633064 ; VA=0062C9D0
c3_at 0xb9bc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C9D5
c3_at 0xb9be, 2, mov esi, dword [eax] ; VA=0062C9D7
c3_at 0xb9c0, 3, call dword [byte esi + 0x30] ; VA=0062C9D9
c3_at 0xb9c3, 5, mov ecx, strict dword 0x65765c ; VA=0062C9DC
c3_at 0xb9c8, 5, mov edx, strict dword 0x633098 ; VA=0062C9E1
c3_at 0xb9cd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C9E6
c3_at 0xb9cf, 2, mov esi, dword [eax] ; VA=0062C9E8
c3_at 0xb9d1, 3, call dword [byte esi + 0x30] ; VA=0062C9EA
c3_at 0xb9d4, 5, mov ecx, strict dword 0x657670 ; VA=0062C9ED
c3_at 0xb9d9, 5, mov edx, strict dword 0x6330d4 ; VA=0062C9F2
c3_at 0xb9de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062C9F7
c3_at 0xb9e0, 2, mov esi, dword [eax] ; VA=0062C9F9
c3_at 0xb9e2, 3, call dword [byte esi + 0x30] ; VA=0062C9FB
c3_at 0xb9e5, 5, mov ecx, strict dword 0x6576a0 ; VA=0062C9FE
c3_at 0xb9ea, 5, mov edx, strict dword 0x633140 ; VA=0062CA03
c3_at 0xb9ef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062CA08
c3_at 0xb9f1, 2, mov esi, dword [eax] ; VA=0062CA0A
c3_at 0xb9f3, 3, call dword [byte esi + 0x30] ; VA=0062CA0C
c3_at 0xb9f6, 5, mov ecx, strict dword 0x6576d0 ; VA=0062CA0F
c3_at 0xb9fb, 5, mov edx, strict dword 0x6331ac ; VA=0062CA14
c3_at 0xba00, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062CA19
c3_at 0xba02, 2, mov esi, dword [eax] ; VA=0062CA1B
c3_at 0xba04, 3, call dword [byte esi + 0x30] ; VA=0062CA1D
c3_at 0xba07, 5, mov ecx, strict dword 0x6576f4 ; VA=0062CA20
c3_at 0xba0c, 5, mov edx, strict dword 0x6331fc ; VA=0062CA25
c3_at 0xba11, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062CA2A
c3_at 0xba13, 2, mov esi, dword [eax] ; VA=0062CA2C
c3_at 0xba15, 3, call dword [byte esi + 0x30] ; VA=0062CA2E
c3_at 0xba18, 5, mov ecx, strict dword 0x65771c ; VA=0062CA31
c3_at 0xba1d, 5, mov edx, strict dword 0x63324c ; VA=0062CA36
c3_at 0xba22, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062CA3B
c3_at 0xba24, 2, mov esi, dword [eax] ; VA=0062CA3D
c3_at 0xba26, 3, call dword [byte esi + 0x30] ; VA=0062CA3F
c3_at 0xba29, 5, mov ecx, strict dword 0x657740 ; VA=0062CA42
c3_at 0xba2e, 5, mov edx, strict dword 0x6332a4 ; VA=0062CA47
c3_at 0xba33, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062CA4C
c3_at 0xba35, 2, mov esi, dword [eax] ; VA=0062CA4E
c3_at 0xba37, 3, call dword [byte esi + 0x30] ; VA=0062CA50
c3_at 0xba3a, 5, mov ecx, strict dword 0x6577ac ; VA=0062CA53
c3_at 0xba3f, 5, mov edx, strict dword 0x633310 ; VA=0062CA58
c3_at 0xba44, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062CA5D
c3_at 0xba46, 2, mov esi, dword [eax] ; VA=0062CA5F
c3_at 0xba48, 3, call dword [byte esi + 0x30] ; VA=0062CA61
c3_at 0xba4b, 5, mov ecx, strict dword 0x6577d4 ; VA=0062CA64
c3_at 0xba50, 5, mov edx, strict dword 0x633364 ; VA=0062CA69
c3_at 0xba55, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062CA6E
c3_at 0xba57, 2, mov esi, dword [eax] ; VA=0062CA70
c3_at 0xba59, 3, call dword [byte esi + 0x30] ; VA=0062CA72
c3_at 0xba5c, 5, mov ecx, strict dword 0x657804 ; VA=0062CA75
c3_at 0xba61, 5, mov edx, strict dword 0x6333b8 ; VA=0062CA7A
c3_at 0xba66, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062CA7F
c3_at 0xba68, 2, mov esi, dword [eax] ; VA=0062CA81
c3_at 0xba6a, 3, call dword [byte esi + 0x30] ; VA=0062CA83
c3_at 0xba6d, 5, mov ecx, strict dword 0x657830 ; VA=0062CA86
c3_at 0xba72, 5, mov edx, strict dword 0x633408 ; VA=0062CA8B
c3_at 0xba77, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=0062CA90
c3_at 0xba79, 2, mov ebx, dword [eax] ; VA=0062CA92
c3_at 0xba7b, 3, call dword [byte ebx + 0x30] ; VA=0062CA94
c3_at 0xba7e, 2, mov al, strict byte 1 ; VA=0062CA97
c3_at 0xba80, 1, pop esi ; VA=0062CA99
c3_at 0xba81, 1, pop ebx ; VA=0062CA9A
c3_at 0xba82, 1, ret ; VA=0062CA9B
; Script API declaration C3ScriptObjects.RegisterObjectCore[0], VA 0062CA9C..0062CAE6
    dd -1, 65
    db ` function GetGameObjectIsParent(const gohandle: Integer): Boolean`
    db 0
opaque 0xbacd, 0x22bee6, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[1], VA 0062CAE8..0062CB11
    dd -1, 32
    db `procedure GameObjectMyResetDirUp`
    db 0
opaque 0xbaf8, 0x22bf11, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[2], VA 0062CB14..0062CB5C
    dd -1, 63
    db `procedure GameObjectResetDirUpByHandle(const gohandle: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[3], VA 0062CB5C..0062CBD8
    dd -1, 115
    db ` function GetGameObjectChildStrExistsBaseNameByHandle(const gohandle: Integer; const csubbasename: String): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[4], VA 0062CBD8..0062CC35
    dd -1, 84
    db ` function GetGameObjectMyChildStrExistsBaseName(const csubbasename: String): Integer`
    db 0
opaque 0xbc1c, 0x22c035, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[5], VA 0062CC38..0062CC95
    dd -1, 84
    db `procedure GameObjectAnimationControllerStatesInclude(const gohandle, state: Integer)`
    db 0
opaque 0xbc7c, 0x22c095, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[6], VA 0062CC98..0062CCF5
    dd -1, 84
    db `procedure GameObjectAnimationControllerStatesExclude(const gohandle, state: Integer)`
    db 0
opaque 0xbcdc, 0x22c0f5, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[7], VA 0062CCF8..0062CD72
    dd -1, 113
    db ` function GameObjectAddNewChild(const gohandle: integer; const racename: string; const basename: string): Integer`
    db 0
opaque 0xbd59, 0x22c172, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[8], VA 0062CD74..0062CDF0
    dd -1, 115
    db ` function GameObjectCreateTLFAnimationChildrenBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[9], VA 0062CDF0..0062CE56
    dd -1, 93
    db ` function GetGameObjectCountInTLFAnimationChildrenBehaviour(const gohandle: Integer): Integer`
    db 0
opaque 0xbe3d, 0x22c256, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[10], VA 0062CE58..0062CEB2
    dd -1, 81
    db `procedure GameObjectDestroyTLFAnimationChildrenBehaviour(const gohandle: Integer)`
    db 0
opaque 0xbe99, 0x22c2b2, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[11], VA 0062CEB4..0062CF28
    dd -1, 107
    db ` function GameObjectCreateTLFAnimationBehaviour(const gohandle, gobehhandle, gotlfhandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[12], VA 0062CF28..0062CFA9
    dd -1, 120
    db `procedure SetGameObjectMatrixByHandle(const gohandle: integer; posx, posy, posz, dirx, diry, dirz, upx, upy, upz: Float)`
    db 0
opaque 0xbf90, 0x22c3a9, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[13], VA 0062CFAC..0062D007
    dd -1, 82
    db `procedure SetGameObjectUseIdentityMatrix(const gohnd: Integer; const val: Boolean)`
    db 0
opaque 0xbfee, 0x22c407, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[14], VA 0062D008..0062D058
    dd -1, 71
    db ` function GetGameObjectUseIdentityMatrix(const gohnd: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[15], VA 0062D058..0062D0C7
    dd -1, 102
    db `procedure SetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer; const val: Boolean)`
    db 0
opaque 0xc0ae, 0x22c4c7, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[16], VA 0062D0C8..0062D12C
    dd -1, 91
    db ` function GetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[17], VA 0062D12C..0062D18A
    dd -1, 85
    db ` function GetGameObjectCountInTLFAnimationBehaviour(const gohandle: Integer): Integer`
    db 0
opaque 0xc171, 0x22c58a, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[18], VA 0062D18C..0062D1DE
    dd -1, 73
    db `procedure GameObjectDestroyTLFAnimationBehaviour(const gohandle: Integer)`
    db 0
opaque 0xc1c5, 0x22c5de, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[19], VA 0062D1E0..0062D225
    dd -1, 60
    db `procedure GameObjectDestroyByHandle(const gohandle: Integer)`
    db 0
opaque 0xc20c, 0x22c625, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[20], VA 0062D228..0062D273
    dd -1, 66
    db `procedure GameObjectRequestToDestroyByHandle(const gohnd: Integer)`
    db 0
opaque 0xc25a, 0x22c673, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[21], VA 0062D274..0062D2D8
    dd -1, 91
    db ` function GameObjectGetUseableSeasonMaterialCount(const gohandle, season: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[22], VA 0062D2D8..0062D339
    dd -1, 88
    db ` function GameObjectIsSeasonMaterialCompatible(const gohandle, season: Integer): Boolean`
    db 0
opaque 0xc320, 0x22c739, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[23], VA 0062D33C..0062D38F
    dd -1, 74
    db ` function GameObjectIsSeasonMaterialSame(const gohandle: Integer): Boolean`
    db 0
opaque 0xc376, 0x22c78f, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[24], VA 0062D390..0062D3E1
    dd -1, 72
    db `procedure GameObjectRestartAutoChildrenProperty(const gohandle: Integer)`
    db 0
opaque 0xc3c8, 0x22c7e1, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[25], VA 0062D3E4..0062D449
    dd -1, 92
    db ` function GetGameObjectsBetweenGroupHandle(const gohandle, targetgohandle: Integer): Integer`
    db 0
opaque 0xc430, 0x22c849, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[26], VA 0062D44C..0062D541
    dd -1, 236
    db ` function GameObjectCalcPathAdvByHandle(const gohandle: Integer; const endx, endz: Float; const usethread, useclear: Boolean; const curind, skipcount, maxwavedepth: Integer; const onthreadstate: String; const calcasap: Boolean): Integer`
    db 0
opaque 0xc528, 0x22c941, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[27], VA 0062D544..0062D5CA
    dd -1, 125
    db ` function GameObjectCalcPathByHandle(const gohandle: Integer; const endx, endz: Float; usethread, useclear: Boolean): Integer`
    db 0
opaque 0xc5b1, 0x22c9ca, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[28], VA 0062D5CC..0062D665
    dd -1, 144
    db ` function GameObjectCalcPathExtByHandle(const gohandle: Integer; const startx, startz, endx, endz: Float; usethread, useclear: Boolean): Integer`
    db 0
opaque 0xc64c, 0x22ca65, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[29], VA 0062D668..0062D6B7
    dd -1, 70
    db `procedure SetGameObjectTagPathDataThread(const gohandle, tag: Integer)`
    db 0
opaque 0xc69e, 0x22cab7, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[30], VA 0062D6B8..0062D70B
    dd -1, 74
    db ` function GetGameObjectTagPathDataThread(const gohandle: Integer): Integer`
    db 0
opaque 0xc6f2, 0x22cb0b, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[31], VA 0062D70C..0062D80A
    dd -1, 245
    db ` function GetGameObjectDoProcessFriendsStateLogic0(const gohandle, ffov, fmycountcollidedobjects_greater, fhiscollidedtag_equal, fhiscollidedtag_gequal: Integer; fhisisendpointindex_equal: Boolean; fhisrelativequarter_notequal: Integer): Boolean`
    db 0
opaque 0xc7f1, 0x22cc0a, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[32], VA 0062D80C..0062D8FA
    dd -1, 229
    db `procedure GameObjectDoProcessFriendsStateLogic1(const gohandle, ffov, fcoltag_equal, fcountcolobjs_greater, fgroupstackindextoincval, fcoltagtoset: Integer; const fexecutestate: String; fhisrelquart_equal, fmyrelq_equal: Integer)`
    db 0
opaque 0xc8e1, 0x22ccfa, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[33], VA 0062D8FC..0062D9FE
    dd -1, 249
    db `procedure GObjDoProcFrndsStLog2(const gohandle: Integer; ffov, fcoltag_equal: Integer; fisendpind_equal: Boolean; fcountcolobjs_greater, frelquart_notequal, fgrstackindtodecv, fcoltagtoset: Integer; fexecstendpind_true, fexecstendpind_false: String)`
    db 0
opaque 0xc9e5, 0x22cdfe, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[34], VA 0062DA00..0062DAC5
    dd -1, 188
    db ` function GetGameObjectDoProcessFriendsStateLogic3(const myhandle, gohandle: Integer; ffov, fcountcolobjs_greater: Integer; fisendpind_equal: Boolean; frelquart_notequal: Integer): Integer`
    db 0
opaque 0xcaac, 0x22cec5, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[35], VA 0062DAC8..0062DBAA
    dd -1, 217
    db ` function GetGameObjectDoFindEnemyStateLogic0(const gohandle: Integer; fgameobjectstackindex, fgameobjectstackval_notequal, fgameobjectstackval_equal, fcstatestagstatemove_and, fcenummovewalk_lequal: Integer): Integer`
    db 0
opaque 0xcb91, 0x22cfaa, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[36], VA 0062DBAC..0062DC6E
    dd -1, 185
    db `procedure DoGameObjectProcLogic0AnimationReachedInf(const cenumactionfight, cenumactionresurrect: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate: String)`
    db 0
opaque 0xcc55, 0x22d06e, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[37], VA 0062DC70..0062DD5C
    dd -1, 227
    db `procedure DoGameObjectProcLogic0AnimationReachedInfArch(const cenumactionfight, cenumactionresurrect, cgostack_wpnstate: Integer; const continueteststate, dofightdefence2continuestate, resurrectstate, firecontinuestate: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[38], VA 0062DD5C..0062DE3B
    dd -1, 214
    db `procedure DoGameObjectProcLogic0AnimationReachedCav(const cenumactionfight, cgostack_action, cenummovewalk, cenummoverun: Integer; const continueteststate, dofightdefence2continuestate, dospeedcontrolstate: String)`
    db 0
opaque 0xce22, 0x22d23b, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[39], VA 0062DE3C..0062DF31
    dd -1, 236
    db `procedure DoGameObjectProcLogic0AnimationReachedCavArch(const cenumactionfight, cgostack_action, cgostack_wpnstate, cenummovewalk, cenummoverun: Integer; const continuetest, dofightdefence2continue, dospeedcontrol, firecontinue: String)`
    db 0
opaque 0xcf18, 0x22d331, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[40], VA 0062DF34..0062DFD0
    dd -1, 147
    db ` function CreatePoolGameObjectHandle(const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[41], VA 0062DFD0..0062E010
    dd -1, 55
    db `procedure FreeToPoolGameObjectHandle(gohandle: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[42], VA 0062E010..0062E067
    dd -1, 78
    db `procedure FreeToPoolGameObjectTimeoutHandle(gohandle: Integer; Timeout: Float)`
    db 0
opaque 0xd04e, 0x22d467, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[43], VA 0062E068..0062E0AB
    dd -1, 58
    db ` function GetGameObjectRaceTag(gohandle: Integer): Integer`
    db 0
opaque 0xd092, 0x22d4ab, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[44], VA 0062E0AC..0062E102
    dd -1, 77
    db `procedure SetGameObjectBVTestEnabledByHandle(gohandle: Integer; val: Boolean)`
    db 0
opaque 0xd0e9, 0x22d502, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[45], VA 0062E104..0062E155
    dd -1, 72
    db ` function GetGameObjectBVTestEnabledByHandle(gohandle: Integer): Boolean`
    db 0
opaque 0xd13c, 0x22d555, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[46], VA 0062E158..0062E1B1
    dd -1, 80
    db `procedure SetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer; val: Float)`
    db 0
opaque 0xd198, 0x22d5b1, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[47], VA 0062E1B4..0062E208
    dd -1, 75
    db ` function GetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer): Float`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[48], VA 0062E208..0062E265
    dd -1, 84
    db `procedure SetGameObjectCollisionPriorityByHandle(gohandle: Integer; aprior: Integer)`
    db 0
opaque 0xd24c, 0x22d665, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[49], VA 0062E268..0062E2BD
    dd -1, 76
    db ` function GetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer`
    db 0
opaque 0xd2a4, 0x22d6bd, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[50], VA 0062E2C0..0062E31B
    dd -1, 82
    db `procedure GameObjectMyTrackPointInsert(ind: Integer; x: Float; y: Float; z: Float)`
    db 0
opaque 0xd302, 0x22d71b, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[51], VA 0062E31C..0062E390
    dd -1, 107
    db `procedure GameObjectTrackPointInsertByHandle(gohandle: Integer; ind: Integer; x: Float; y: Float; z: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[52], VA 0062E390..0062E401
    dd -1, 104
    db `procedure GameObjectTrackPointSetByHandle(gohandle: Integer; ind: Integer; x: Float; y: Float; z: Float)`
    db 0
opaque 0xd3e8, 0x22d801, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[53], VA 0062E404..0062E45A
    dd -1, 77
    db `procedure GameObjectTrackPointDeleteByHandle(gohandle: Integer; ind: Integer)`
    db 0
opaque 0xd441, 0x22d85a, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[54], VA 0062E45C..0062E4C7
    dd -1, 98
    db `procedure SetGameObjectMyRuleUnCollidedExecFr(cerq: Integer; fov: Float; bignoremovemode: Boolean)`
    db 0
opaque 0xd4ae, 0x22d8c7, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[55], VA 0062E4C8..0062E533
    dd -1, 98
    db `procedure SetGameObjectMyRuleUnCollidedExecEn(cerq: Integer; fov: Float; bignoremovemode: Boolean)`
    db 0
opaque 0xd51a, 0x22d933, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[56], VA 0062E534..0062E59F
    dd -1, 98
    db `procedure SetGameObjectMyRuleUnCollidedExecNl(cerq: Integer; fov: Float; bignoremovemode: Boolean)`
    db 0
opaque 0xd586, 0x22d99f, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[57], VA 0062E5A0..0062E624
    dd -1, 123
    db `procedure SetGameObjectRuleUnCollidedExecFrByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[58], VA 0062E624..0062E6A8
    dd -1, 123
    db `procedure SetGameObjectRuleUnCollidedExecEnByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[59], VA 0062E6A8..0062E72C
    dd -1, 123
    db `procedure SetGameObjectRuleUnCollidedExecNlByHandle(gohandle: Integer; cerq: Integer; fov: Float; bignoremovemode: Boolean)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[60], VA 0062E72C..0062E7AB
    dd -1, 118
    db ` function GameObjectCheckLine(gohandle: Integer; lsx, lsz, lex, lez: Float; var resx: Float; var resz: Float): Integer`
    db 0
opaque 0xd792, 0x22dbab, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[61], VA 0062E7AC..0062E7EF
    dd -1, 58
    db ` function GetWallCollidedCount(gohandle: Integer): Integer`
    db 0
opaque 0xd7d6, 0x22dbef, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[62], VA 0062E7F0..0062E836
    dd -1, 61
    db ` function GetWallMaxCollidedCount(gohandle: Integer): Integer`
    db 0
opaque 0xd81d, 0x22dc36, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[63], VA 0062E838..0062E8E6
    dd -1, 165
    db ` function OctreeRayCastIntersect(gohandle: Integer; rs_x, rs_y, rs_z: Float; dir_x, dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean`
    db 0
opaque 0xd8cd, 0x22dce6, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[64], VA 0062E8E8..0062E99E
    dd -1, 173
    db ` function OctreeRayCastIntersectChildren(gohandle: Integer; rs_x, rs_y, rs_z: Float; dir_x, dir_y, dir_z: Float; var p_x, p_y, p_z: Float; var n_x, n_y, n_z: Float): Boolean`
    db 0
opaque 0xd985, 0x22dd9e, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[65], VA 0062E9A0..0062E9E8
    dd -1, 63
    db `procedure GameObjectResetFrameAnimationBlend(gohandle: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[66], VA 0062E9E8..0062EA7F
    dd -1, 142
    db `procedure SetGameObjectOrientationByHandle(gohandle: Integer; up_x: Float; up_y: Float; up_z: Float; dir_x: Float; dir_y: Float; dir_z: Float)`
    db 0
opaque 0xda66, 0x22de7f, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[67], VA 0062EA80..0062EB2F
    dd -1, 166
    db `procedure GetGameObjectOrientationByHandle(gohandle: Integer; var up_x: Float; var up_y: Float; var up_z: Float; var dir_x: Float; var dir_y: Float; var dir_z: Float)`
    db 0
opaque 0xdb16, 0x22df2f, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[68], VA 0062EB30..0062EB78
    dd -1, 63
    db ` function GetGameObjectParentHandle(gohandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[69], VA 0062EB78..0062EBEA
    dd -1, 105
    db `procedure SetGameObjectColIntMaskOptionsByHandle(const gohandle: Integer; const optest, opwrite: Boolean)`
    db 0
opaque 0xdbd1, 0x22dfea, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[70], VA 0062EBEC..0062EC63
    dd -1, 110
    db `procedure SetGameObjectColIntMaskTestTypeOptionByHandle(const gohandle: Integer; const testtypeoption: String)`
    db 0
opaque 0xdc4a, 0x22e063, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[71], VA 0062EC64..0062ECE3
    dd -1, 118
    db `procedure SetGameObjectColIntMaskTestPriorityOptionByHandle(const gohandle: Integer; const testpriorityoption: String)`
    db 0
opaque 0xdcca, 0x22e0e3, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[72], VA 0062ECE4..0062ED55
    dd -1, 104
    db `procedure SetGameObjectVisualPropertiesByHandle(const gohandle: Integer; const newrace, newbase: String)`
    db 0
opaque 0xdd3c, 0x22e155, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[73], VA 0062ED58..0062EDC7
    dd -1, 102
    db ` function GetGameObjectNearestToPlayerByHandle(const gohandle: Integer; toplayerhnd: Integer): Integer`
    db 0
opaque 0xddae, 0x22e1c7, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[74], VA 0062EDC8..0062EE44
    dd -1, 115
    db ` function GetGameObjectExistPlayerInRadiusByHandle(const gohandle, toplayerhnd: Integer; const rad: Float): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[75], VA 0062EE44..0062EEAE
    dd -1, 97
    db `procedure GetGameObjectAxisAlignedDimensionsByHandle(const gohandle: Integer; var x, y, z: Float)`
    db 0
opaque 0xde95, 0x22e2ae, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[76], VA 0062EEB0..0062EF07
    dd -1, 78
    db ` function GetGameObjectOnStateDestroyByHandle(const gohandle: Integer): String`
    db 0
opaque 0xdeee, 0x22e307, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[77], VA 0062EF08..0062EF6C
    dd -1, 91
    db `procedure SetGameObjectOnStateDestroyByHandle(const gohandle: Integer; const state: String)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[78], VA 0062EF6C..0062EFCA
    dd -1, 85
    db `procedure SetGameObjectPlayerHandleByHandle(const gohandle, newplayerhandle: Integer)`
    db 0
opaque 0xdfb1, 0x22e3ca, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[79], VA 0062EFCC..0062F028
    dd -1, 83
    db ` function GetGameObjectWantWallCellHandleByHandle(const gohandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[80], VA 0062F028..0062F080
    dd -1, 79
    db ` function GetGameObjectWantWallHandleByHandle(const gohandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[81], VA 0062F080..0062F0D6
    dd -1, 77
    db ` function GetGameObjectWallHandleByHandle(const wallhandle: Integer): Integer`
    db 0
opaque 0xe0bd, 0x22e4d6, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[82], VA 0062F0D8..0062F136
    dd -1, 85
    db ` function GetGameObjectActiveWallCellHandleByHandle(const gohandle: Integer): Integer`
    db 0
opaque 0xe11d, 0x22e536, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[83], VA 0062F138..0062F188
    dd -1, 71
    db `procedure GameObjectDeleteWantWallCellByHandle(const gohandle: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[84], VA 0062F188..0062F248
    dd -1, 183
    db ` function GameObjectCreateProgressStateMachineBehaviour(const gohandle: Integer; const filescript, statename: String; const static, enabled: Boolean; const interval: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[85], VA 0062F248..0062F2A2
    dd -1, 81
    db `procedure GameObjectDestroyProgressStateMachineBehaviour(const gohandle: Integer)`
    db 0
opaque 0xe289, 0x22e6a2, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[86], VA 0062F2A4..0062F307
    dd -1, 90
    db ` function GetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer): Boolean`
    db 0
opaque 0xe2ee, 0x22e707, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[87], VA 0062F308..0062F37B
    dd -1, 106
    db `procedure SetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer; const cenabled: Boolean)`
    db 0
opaque 0xe362, 0x22e77b, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[88], VA 0062F37C..0062F3D4
    dd -1, 79
    db ` function GetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[89], VA 0062F3D4..0062F443
    dd -1, 102
    db `procedure SetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer; const cbvusetracknode: Boolean)`
    db 0
opaque 0xe42a, 0x22e843, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[90], VA 0062F444..0062F49A
    dd -1, 77
    db ` function GetGameObjectIntervalFactorByHandle(const gohandle: Integer): Float`
    db 0
opaque 0xe481, 0x22e89a, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[91], VA 0062F49C..0062F508
    dd -1, 99
    db `procedure SetGameObjectIntervalFactorByHandle(const gohandle: Integer; const intervalfactor: Float)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[92], VA 0062F508..0062F568
    dd -1, 87
    db ` function GetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[93], VA 0062F568..0062F5D3
    dd -1, 98
    db `procedure SetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer; const val: Boolean)`
    db 0
opaque 0xe5ba, 0x22e9d3, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[94], VA 0062F5D4..0062F628
    dd -1, 75
    db ` function GetGameObjectStartFrameByHandle(const gohandle: Integer): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[95], VA 0062F628..0062F67F
    dd -1, 78
    db `procedure SetGameObjectStartFrameByHandle(const gohandle, startframe: Integer)`
    db 0
opaque 0xe666, 0x22ea7f, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[96], VA 0062F680..0062F6D2
    dd -1, 73
    db ` function GetGameObjectEndFrameByHandle(const gohandle: Integer): Integer`
    db 0
opaque 0xe6b9, 0x22ead2, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[97], VA 0062F6D4..0062F727
    dd -1, 74
    db `procedure SetGameObjectEndFrameByHandle(const gohandle, endframe: Integer)`
    db 0
opaque 0xe70e, 0x22eb27, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[98], VA 0062F728..0062F783
    dd -1, 82
    db ` function GetGameObjectCurrentFrameBlendByHandle(const gohandle: Integer): Integer`
    db 0
opaque 0xe76a, 0x22eb83, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[99], VA 0062F784..0062F7E9
    dd -1, 92
    db `procedure SetGameObjectCurrentFrameBlendByHandle(const gohandle, currentframeblend: Integer)`
    db 0
opaque 0xe7d0, 0x22ebe9, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[100], VA 0062F7EC..0062F843
    dd -1, 78
    db ` function GetGameObjectMaxFrameBlendByHandle(const gohandle: Integer): Integer`
    db 0
opaque 0xe82a, 0x22ec43, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[101], VA 0062F844..0062F8A1
    dd -1, 84
    db `procedure SetGameObjectMaxFrameBlendByHandle(const gohandle, maxframeblend: Integer)`
    db 0
opaque 0xe888, 0x22eca1, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[102], VA 0062F8A4..0062F8FB
    dd -1, 78
    db ` function GetGameObjectMinFrameBlendByHandle(const gohandle: Integer): Integer`
    db 0
opaque 0xe8e2, 0x22ecfb, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[103], VA 0062F8FC..0062F959
    dd -1, 84
    db `procedure SetGameObjectMinFrameBlendByHandle(const gohandle, minframeblend: Integer)`
    db 0
opaque 0xe940, 0x22ed59, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[104], VA 0062F95C..0062F9B5
    dd -1, 80
    db ` function GetGameObjectStartFrameBlendByHandle(const gohandle: Integer): Integer`
    db 0
opaque 0xe99c, 0x22edb5, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[105], VA 0062F9B8..0062FA19
    dd -1, 88
    db `procedure SetGameObjectStartFrameBlendByHandle(const gohandle, startframeblend: Integer)`
    db 0
opaque 0xea00, 0x22ee19, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[106], VA 0062FA1C..0062FA73
    dd -1, 78
    db ` function GetGameObjectEndFrameBlendByHandle(const gohandle: Integer): Integer`
    db 0
opaque 0xea5a, 0x22ee73, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[107], VA 0062FA74..0062FAD1
    dd -1, 84
    db `procedure SetGameObjectEndFrameBlendByHandle(const gohandle, endframeblend: Integer)`
    db 0
opaque 0xeab8, 0x22eed1, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[108], VA 0062FAD4..0062FB2B
    dd -1, 78
    db ` function GetGameObjectOrignIntervalByHandle(const gohandle: Integer): Integer`
    db 0
opaque 0xeb12, 0x22ef2b, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[109], VA 0062FB2C..0062FB89
    dd -1, 84
    db `procedure SetGameObjectOrignIntervalByHandle(const gohandle, origninterval: Integer)`
    db 0
opaque 0xeb70, 0x22ef89, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[110], VA 0062FB8C..0062FBF2
    dd -1, 93
    db `procedure SetGameObjectCurrentFrameDeltaByHandle(const gohandle: Integer; const delta: Float)`
    db 0
opaque 0xebd9, 0x22eff2, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[111], VA 0062FBF4..0062FC94
    dd -1, 151
    db ` function GetGameObjectFrameAnimationDataByHandle(const gohandle: Integer; const name: String; var startframe: Integer; var endframe: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[112], VA 0062FC94..0062FD0A
    dd -1, 109
    db ` function GetGameObjectAnimationCycleCountFrameByHandle(const gohandle: Integer; const name: String): Integer`
    db 0
opaque 0xecf1, 0x22f10a, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[113], VA 0062FD0C..0062FD6D
    dd -1, 88
    db ` function GetGameObjectAnimationCycleLeftFrameByHandle(const gohandle: Integer): Integer`
    db 0
opaque 0xed54, 0x22f16d, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[114], VA 0062FD70..0062FE0F
    dd -1, 150
    db `procedure GameObjectMySwitchToFrameAnimationBlend(const name: String; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer)`
    db 0
opaque 0xedf6, 0x22f20f, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[115], VA 0062FE10..0062FECB
    dd -1, 178
    db `procedure GameObjectSwitchToFrameAnimationBlendByHandle(const gohnd: Integer; const name: String; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer)`
    db 0
opaque 0xeeb2, 0x22f2cb, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[116], VA 0062FECC..0062FF72
    dd -1, 157
    db `procedure GameObjectMySwitchToAnimationCyclesBlend(const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)`
    db 0
opaque 0xef59, 0x22f372, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[117], VA 0062FF74..00630036
    dd -1, 185
    db `procedure GameObjectSwitchToAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)`
    db 0
opaque 0xf01d, 0x22f436, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[118], VA 00630038..006300E0
    dd -1, 159
    db `procedure GameObjectMySwitchToFBAnimationCyclesBlend(const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[119], VA 006300E0..006301A4
    dd -1, 187
    db `procedure GameObjectSwitchToFBAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[120], VA 006301A4..0063026D
    dd -1, 192
    db `procedure GameObjectMySwitchToTreeAnimationCyclesBlend(const name: String; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer)`
    db 0
opaque 0xf254, 0x22f66d, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[121], VA 00630270..00630355
    dd -1, 220
    db `procedure GameObjectSwitchToTreeAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer)`
    db 0
opaque 0xf33c, 0x22f755, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[122], VA 00630358..006303DB
    dd -1, 122
    db `procedure GameObjectMySwitchToAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)`
    db 0
opaque 0xf3c2, 0x22f7db, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[123], VA 006303DC..0063047B
    dd -1, 150
    db `procedure GameObjectSwitchToAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)`
    db 0
opaque 0xf462, 0x22f87b, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[124], VA 0063047C..00630501
    dd -1, 124
    db `procedure GameObjectMySwitchToFBAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)`
    db 0
opaque 0xf4e8, 0x22f901, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[125], VA 00630504..006305A5
    dd -1, 152
    db `procedure GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)`
    db 0
opaque 0xf58c, 0x22f9a5, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[126], VA 006305A8..0063062F
    dd -1, 126
    db `procedure GameObjectMySwitchToTreeAnimationCyclesBlendDefault(const name: String; const minframeblend, maxframeblend: Integer)`
    db 0
opaque 0xf616, 0x22fa2f, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[127], VA 00630630..006306D3
    dd -1, 154
    db `procedure GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)`
    db 0
opaque 0xf6ba, 0x22fad3, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[128], VA 006306D4..00630730
    dd -1, 83
    db ` function GetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer): Boolean`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[129], VA 00630730..00630797
    dd -1, 94
    db `procedure SetGameObjectDeferredFrameBlendByHandle(const gohandle: Integer; const def: Boolean)`
    db 0
opaque 0xf77e, 0x22fb97, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[130], VA 00630798..0063083B
    dd -1, 154
    db `procedure GetGameObjectDeferredFramesByHandle(const gohandle: Integer; var defcurrentframe: Integer; var defstartframe: Integer; var defendframe: Integer)`
    db 0
opaque 0xf822, 0x22fc3b, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[131], VA 0063083C..006308C7
    dd -1, 130
    db `procedure SetGameObjectDeferredFramesByHandle(const gohandle: Integer; const defcurrentframe, defstartframe, defendframe: Integer)`
    db 0
opaque 0xf8ae, 0x22fcc7, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[132], VA 006308C8..00630944
    dd -1, 115
    db ` function GameObjectGetOrCreateEffectFXSourceByHandle(const gohnd: Integer; const sourcename, key: String): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[133], VA 00630944..006309C2
    dd -1, 117
    db ` function GameObjectGetOrCreateEffectFXManagerByHandle(const gohnd: Integer; const managername, key: String): Integer`
    db 0
opaque 0xf9a9, 0x22fdc2, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[134], VA 006309C4..00630A4A
    dd -1, 125
    db ` function GameObjectThorFXTargetByHandle(const gohnd: Integer; const managername, key: String; const x, y, z: Float): Integer`
    db 0
opaque 0xfa31, 0x22fe4a, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[135], VA 00630A4C..00630AD5
    dd -1, 128
    db ` function GameObjectThorFXGlowSizeByHandle(const gohnd: Integer; const managername, key: String; const glowsize: Float): Integer`
    db 0
opaque 0xfabc, 0x22fed5, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[136], VA 00630AD8..00630B57
    dd -1, 118
    db ` function GameObjectThorFXVibrate(const gohnd: Integer; const managername, key: String; const vibrate: Float): Integer`
    db 0
opaque 0xfb3e, 0x22ff57, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[137], VA 00630B58..00630BDD
    dd -1, 124
    db ` function GameObjectThorFXInnerColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer`
    db 0
opaque 0xfbc4, 0x22ffdd, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[138], VA 00630BE0..00630C65
    dd -1, 124
    db ` function GameObjectThorFXOuterColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer`
    db 0
opaque 0xfc4c, 0x230065, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[139], VA 00630C68..00630CEC
    dd -1, 123
    db ` function GameObjectThorFXCoreColor(const gohnd: Integer; const managername, key: String; const r, g, b, a: Float): Integer`
    db 0
; Script API declaration C3ScriptObjects.RegisterObjectCore[140], VA 00630CEC..00630D67
    dd -1, 114
    db ` function GameObjectThorFXCore(const gohnd: Integer; const managername, key: String; const core: Boolean): Integer`
    db 0
opaque 0xfd4e, 0x230167, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[141], VA 00630D68..00630DE3
    dd -1, 114
    db ` function GameObjectThorFXGlow(const gohnd: Integer; const managername, key: String; const glow: Boolean): Integer`
    db 0
opaque 0xfdca, 0x2301e3, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[142], VA 00630DE4..00630E65
    dd -1, 120
    db ` function GameObjectThorFXWildness(const gohnd: Integer; const managername, key: String; const wildness: Float): Integer`
    db 0
opaque 0xfe4c, 0x230265, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[143], VA 00630E68..00630EE7
    dd -1, 118
    db ` function GameObjectThorFXZWrite(const gohnd: Integer; const managername, key: String; const zwrite: Boolean): Integer`
    db 0
opaque 0xfece, 0x2302e7, 0x1
; Script API declaration C3ScriptObjects.RegisterObjectCore[144], VA 00630EE8..00630F65
    dd -1, 116
    db ` function GameObjectThorFXZTest(const gohnd: Integer; const managername, key: String; const ztest: Boolean): Integer`
    db 0
opaque 0xff4c, 0x230365, 0x3
; Script API declaration C3ScriptObjects.RegisterObjectCore[145], VA 00630F68..00630FFA
    dd -1, 137
    db ` function GameObjectThorFXOnCalcPointState(const gohnd: Integer; const managername, key: String; const oncalcpointstate: String): Integer`
    db 0
opaque 0xffe1, 0x2303fa, 0x2
; Script API declaration C3ScriptObjects.RegisterObjectCore[146], VA 00630FFC..00631019
    dd -1, 137
    db ` function GameObjectT`
