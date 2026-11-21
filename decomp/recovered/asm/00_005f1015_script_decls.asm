; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x005f1015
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
c3_at 0x0, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F1015
c3_at 0x2, 5, mov eax, strict dword 0x5f11f4 ; VA=005F1017
c3_at 0x7, 5, call near 0x40ddf8 ; VA=005F101C
c3_at 0xc, 3, mov eax, dword [byte ebp - 0x2c] ; VA=005F1021
c3_at 0xf, 1, push eax ; VA=005F1024
c3_at 0x10, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=005F1025
c3_at 0x12, 5, mov edx, strict dword 3 ; VA=005F1027
c3_at 0x17, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F102C
c3_at 0x19, 5, call near 0x5f08d4 ; VA=005F102E
c3_at 0x1e, 3, lea eax, [byte ebp - 0x30] ; VA=005F1033
c3_at 0x21, 1, push eax ; VA=005F1036
c3_at 0x22, 3, fld qword [byte esi + 0x50] ; VA=005F1037
c3_at 0x25, 3, db 0xdb,0x7d,0xd8 ; VA=005F103A OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x28, 1, wait ; VA=005F103D
c3_at 0x29, 3, lea eax, [byte ebp - 0x28] ; VA=005F103E
c3_at 0x2c, 3, mov dword [byte ebp - 0x1c], eax ; VA=005F1041
c3_at 0x2f, 4, mov byte [byte ebp - 0x18], strict byte 3 ; VA=005F1044
c3_at 0x33, 3, lea edx, [byte ebp - 0x1c] ; VA=005F1048
c3_at 0x36, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F104B
c3_at 0x38, 5, mov eax, strict dword 0x5f11f4 ; VA=005F104D
c3_at 0x3d, 5, call near 0x40ddf8 ; VA=005F1052
c3_at 0x42, 3, mov eax, dword [byte ebp - 0x30] ; VA=005F1057
c3_at 0x45, 1, push eax ; VA=005F105A
c3_at 0x46, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=005F105B
c3_at 0x48, 5, mov edx, strict dword 4 ; VA=005F105D
c3_at 0x4d, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F1062
c3_at 0x4f, 5, call near 0x5f08d4 ; VA=005F1064
c3_at 0x54, 3, lea eax, [byte ebp - 0x34] ; VA=005F1069
c3_at 0x57, 1, push eax ; VA=005F106C
c3_at 0x58, 3, fld qword [byte esi + 0x38] ; VA=005F106D
c3_at 0x5b, 3, db 0xdb,0x7d,0xd8 ; VA=005F1070 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x5e, 1, wait ; VA=005F1073
c3_at 0x5f, 3, lea eax, [byte ebp - 0x28] ; VA=005F1074
c3_at 0x62, 3, mov dword [byte ebp - 0x1c], eax ; VA=005F1077
c3_at 0x65, 4, mov byte [byte ebp - 0x18], strict byte 3 ; VA=005F107A
c3_at 0x69, 3, lea edx, [byte ebp - 0x1c] ; VA=005F107E
c3_at 0x6c, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F1081
c3_at 0x6e, 5, mov eax, strict dword 0x5f11f4 ; VA=005F1083
c3_at 0x73, 5, call near 0x40ddf8 ; VA=005F1088
c3_at 0x78, 3, mov eax, dword [byte ebp - 0x34] ; VA=005F108D
c3_at 0x7b, 1, push eax ; VA=005F1090
c3_at 0x7c, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=005F1091
c3_at 0x7e, 5, mov edx, strict dword 5 ; VA=005F1093
c3_at 0x83, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F1098
c3_at 0x85, 5, call near 0x5f08d4 ; VA=005F109A
c3_at 0x8a, 3, mov eax, dword [byte esi + 0x18] ; VA=005F109F
c3_at 0x8d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F10A2
c3_at 0x8f, 1, push edx ; VA=005F10A4
c3_at 0x90, 1, push eax ; VA=005F10A5
c3_at 0x91, 3, lea eax, [byte ebp - 0x38] ; VA=005F10A6
c3_at 0x94, 5, call near 0x40c928 ; VA=005F10A9
c3_at 0x99, 3, mov eax, dword [byte ebp - 0x38] ; VA=005F10AE
c3_at 0x9c, 1, push eax ; VA=005F10B1
c3_at 0x9d, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=005F10B2
c3_at 0x9f, 5, mov edx, strict dword 6 ; VA=005F10B4
c3_at 0xa4, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F10B9
c3_at 0xa6, 5, call near 0x5f08d4 ; VA=005F10BB
c3_at 0xab, 3, lea eax, [byte ebp - 0x3c] ; VA=005F10C0
c3_at 0xae, 1, push eax ; VA=005F10C3
c3_at 0xaf, 3, fld qword [byte esi + 0x58] ; VA=005F10C4
c3_at 0xb2, 6, fmul dword [dword 0x5f11fc] ; VA=005F10C7
c3_at 0xb8, 3, db 0xdb,0x7d,0xd8 ; VA=005F10CD OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xbb, 1, wait ; VA=005F10D0
c3_at 0xbc, 3, lea eax, [byte ebp - 0x28] ; VA=005F10D1
c3_at 0xbf, 3, mov dword [byte ebp - 0x1c], eax ; VA=005F10D4
c3_at 0xc2, 4, mov byte [byte ebp - 0x18], strict byte 3 ; VA=005F10D7
c3_at 0xc6, 3, lea edx, [byte ebp - 0x1c] ; VA=005F10DB
c3_at 0xc9, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F10DE
c3_at 0xcb, 5, mov eax, strict dword 0x5f1208 ; VA=005F10E0
c3_at 0xd0, 5, call near 0x40ddf8 ; VA=005F10E5
c3_at 0xd5, 3, mov eax, dword [byte ebp - 0x3c] ; VA=005F10EA
c3_at 0xd8, 1, push eax ; VA=005F10ED
c3_at 0xd9, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=005F10EE
c3_at 0xdb, 5, mov edx, strict dword 7 ; VA=005F10F0
c3_at 0xe0, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F10F5
c3_at 0xe2, 5, call near 0x5f08d4 ; VA=005F10F7
c3_at 0xe7, 3, inc dword [byte ebp - 8] ; VA=005F10FC
c3_at 0xea, 3, dec dword [byte ebp - 0xc] ; VA=005F10FF
c3_at 0xed, 6, jne near 0x5f0f80 ; VA=005F1102
c3_at 0xf3, 3, lea edx, [byte ebx + 1] ; VA=005F1108
c3_at 0xf6, 5, mov eax, strict dword 2 ; VA=005F110B
c3_at 0xfb, 5, call near 0x43a1f4 ; VA=005F1110
c3_at 0x100, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F1115
c3_at 0x102, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F1117
c3_at 0x104, 5, call near 0x5ee750 ; VA=005F1119
c3_at 0x109, 3, mov eax, dword [byte ebp - 4] ; VA=005F111E
c3_at 0x10c, 3, mov eax, dword [byte eax + 0x1c] ; VA=005F1121
c3_at 0x10f, 5, call near 0x479174 ; VA=005F1124
c3_at 0x114, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F1129
c3_at 0x116, 1, pop edx ; VA=005F112B
c3_at 0x117, 1, pop ecx ; VA=005F112C
c3_at 0x118, 1, pop ecx ; VA=005F112D
c3_at 0x119, 3, mov dword fs:[eax], edx ; VA=005F112E
c3_at 0x11c, 5, push strict dword 0x5f1158 ; VA=005F1131
c3_at 0x121, 3, lea eax, [byte ebp - 0x3c] ; VA=005F1136
c3_at 0x124, 5, mov edx, strict dword 5 ; VA=005F1139
c3_at 0x129, 5, call near 0x405424 ; VA=005F113E
c3_at 0x12e, 3, lea eax, [byte ebp - 0x14] ; VA=005F1143
c3_at 0x131, 5, mov edx, strict dword 2 ; VA=005F1146
c3_at 0x136, 5, call near 0x405424 ; VA=005F114B
c3_at 0x13b, 1, ret ; VA=005F1150
opaque 0x13c, 0x1f0551, 0xbf
c3_at 0x1fb, 1, push ebx ; VA=005F1210
c3_at 0x1fc, 1, push esi ; VA=005F1211
c3_at 0x1fd, 1, push edi ; VA=005F1212
c3_at 0x1fe, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=005F1213
c3_at 0x200, 3, mov eax, dword [byte edi + 0x18] ; VA=005F1215
c3_at 0x203, 3, mov ebx, dword [byte eax + 8] ; VA=005F1218
c3_at 0x206, 1, dec ebx ; VA=005F121B
c3_at 0x207, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005F121C
c3_at 0x209, 2, jl short 0x5f1236 ; VA=005F121E
c3_at 0x20b, 1, inc ebx ; VA=005F1220
c3_at 0x20c, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=005F1221
c3_at 0x20e, 3, mov eax, dword [byte edi + 0x18] ; VA=005F1223
c3_at 0x211, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F1226
c3_at 0x213, 5, call near 0x424d50 ; VA=005F1228
c3_at 0x218, 5, call near 0x5f0b34 ; VA=005F122D
c3_at 0x21d, 1, inc esi ; VA=005F1232
c3_at 0x21e, 1, dec ebx ; VA=005F1233
c3_at 0x21f, 2, jne short 0x5f1223 ; VA=005F1234
c3_at 0x221, 3, lea eax, [byte edi + 0x10] ; VA=005F1236
c3_at 0x224, 5, call near 0x891630 ; VA=005F1239
c3_at 0x229, 1, pop edi ; VA=005F123E
c3_at 0x22a, 1, pop esi ; VA=005F123F
c3_at 0x22b, 1, pop ebx ; VA=005F1240
c3_at 0x22c, 1, ret ; VA=005F1241
opaque 0x22d, 0x1f0642, 0x2
c3_at 0x22f, 1, push ebx ; VA=005F1244
c3_at 0x230, 1, push esi ; VA=005F1245
c3_at 0x231, 1, push edi ; VA=005F1246
c3_at 0x232, 3, add esp, strict byte -8 ; VA=005F1247
c3_at 0x235, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F124A
c3_at 0x237, 2, c3rr 0x8b, eax, esp ; mov eax, esp ; VA=005F124C
c3_at 0x239, 5, call near 0x891630 ; VA=005F124E
c3_at 0x23e, 3, mov eax, dword [esp] ; VA=005F1253
c3_at 0x241, 4, mov edx, dword [byte esp + 4] ; VA=005F1256
c3_at 0x245, 3, sub eax, dword [byte ebx + 0x10] ; VA=005F125A
c3_at 0x248, 3, sbb edx, dword [byte ebx + 0x14] ; VA=005F125D
c3_at 0x24b, 3, mov dword [byte ebx + 0x10], eax ; VA=005F1260
c3_at 0x24e, 3, mov dword [byte ebx + 0x14], edx ; VA=005F1263
c3_at 0x251, 3, mov eax, dword [byte ebx + 0x18] ; VA=005F1266
c3_at 0x254, 3, mov esi, dword [byte eax + 8] ; VA=005F1269
c3_at 0x257, 1, dec esi ; VA=005F126C
c3_at 0x258, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F126D
c3_at 0x25a, 2, jl short 0x5f1293 ; VA=005F126F
c3_at 0x25c, 1, inc esi ; VA=005F1271
c3_at 0x25d, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=005F1272
c3_at 0x25f, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F1274
c3_at 0x261, 3, mov eax, dword [byte ebx + 0x18] ; VA=005F1276
c3_at 0x264, 5, call near 0x424d50 ; VA=005F1279
c3_at 0x269, 3, push dword [byte ebx + 0x14] ; VA=005F127E
c3_at 0x26c, 3, push dword [byte ebx + 0x10] ; VA=005F1281
c3_at 0x26f, 3, push dword [byte ebx + 0xc] ; VA=005F1284
c3_at 0x272, 3, push dword [byte ebx + 8] ; VA=005F1287
c3_at 0x275, 5, call near 0x5f0ba0 ; VA=005F128A
c3_at 0x27a, 1, inc edi ; VA=005F128F
c3_at 0x27b, 1, dec esi ; VA=005F1290
c3_at 0x27c, 2, jne short 0x5f1274 ; VA=005F1291
c3_at 0x27e, 3, lea eax, [byte ebx + 0x10] ; VA=005F1293
c3_at 0x281, 5, call near 0x891630 ; VA=005F1296
c3_at 0x286, 1, pop ecx ; VA=005F129B
c3_at 0x287, 1, pop edx ; VA=005F129C
c3_at 0x288, 1, pop edi ; VA=005F129D
c3_at 0x289, 1, pop esi ; VA=005F129E
c3_at 0x28a, 1, pop ebx ; VA=005F129F
c3_at 0x28b, 1, ret ; VA=005F12A0
opaque 0x28c, 0x1f06a1, 0x373
c3_at 0x5ff, 1, push ebx ; VA=005F1614
c3_at 0x600, 1, push esi ; VA=005F1615
c3_at 0x601, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F1616
c3_at 0x603, 6, mov edx, dword [dword 0x5f13dc] ; VA=005F1618
c3_at 0x609, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F161E
c3_at 0x60b, 5, call near 0x4c4b58 ; VA=005F1620
c3_at 0x610, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F1625
c3_at 0x612, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005F1627
c3_at 0x614, 2, jl short 0x5f1637 ; VA=005F1629
c3_at 0x616, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F162B
c3_at 0x618, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F162D
c3_at 0x61a, 5, call near 0x4cc8bc ; VA=005F162F
c3_at 0x61f, 1, pop esi ; VA=005F1634
c3_at 0x620, 1, pop ebx ; VA=005F1635
c3_at 0x621, 1, ret ; VA=005F1636
c3_at 0x622, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=005F1637
c3_at 0x624, 2, mov dl, strict byte 1 ; VA=005F1639
c3_at 0x626, 5, mov eax, dword [dword 0x5f13dc] ; VA=005F163B
c3_at 0x62b, 5, call near 0x5f1884 ; VA=005F1640
c3_at 0x630, 1, pop esi ; VA=005F1645
c3_at 0x631, 1, pop ebx ; VA=005F1646
c3_at 0x632, 1, ret ; VA=005F1647
c3_at 0x633, 1, push ebx ; VA=005F1648
c3_at 0x634, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F1649
c3_at 0x636, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F164B
c3_at 0x638, 5, call near 0x4cc3e4 ; VA=005F164D
c3_at 0x63d, 5, call near 0x5f1614 ; VA=005F1652
c3_at 0x642, 1, pop ebx ; VA=005F1657
c3_at 0x643, 1, ret ; VA=005F1658
opaque 0x644, 0x1f0a59, 0x3
c3_at 0x647, 1, push ebx ; VA=005F165C
c3_at 0x648, 1, push esi ; VA=005F165D
c3_at 0x649, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005F165E
c3_at 0x64b, 2, je short 0x5f166a ; VA=005F1660
c3_at 0x64d, 3, add esp, strict byte -0x10 ; VA=005F1662
c3_at 0x650, 5, call near 0x4048ec ; VA=005F1665
c3_at 0x655, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=005F166A
c3_at 0x657, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F166C
c3_at 0x659, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F166E
c3_at 0x65b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F1670
c3_at 0x65d, 5, call near 0x890780 ; VA=005F1672
c3_at 0x662, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F1677
c3_at 0x664, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=005F1679
c3_at 0x666, 2, je short 0x5f168c ; VA=005F167B
c3_at 0x668, 5, call near 0x404944 ; VA=005F167D
c3_at 0x66d, 7, pop dword fs:[dword 0] ; VA=005F1682
c3_at 0x674, 3, add esp, strict byte 0xc ; VA=005F1689
c3_at 0x677, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F168C
c3_at 0x679, 1, pop esi ; VA=005F168E
c3_at 0x67a, 1, pop ebx ; VA=005F168F
c3_at 0x67b, 1, ret ; VA=005F1690
opaque 0x67c, 0x1f0a91, 0x67
c3_at 0x6e3, 1, push ebx ; VA=005F16F8
c3_at 0x6e4, 1, push esi ; VA=005F16F9
c3_at 0x6e5, 1, push edi ; VA=005F16FA
c3_at 0x6e6, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F16FB
c3_at 0x6e8, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=005F16FD
c3_at 0x6ea, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F16FF
c3_at 0x6ec, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F1701
c3_at 0x6ee, 5, call near 0x42c238 ; VA=005F1703
c3_at 0x6f3, 3, fld dword [byte edi + 0x18] ; VA=005F1708
c3_at 0x6f6, 6, fcomp dword [dword 0x5f177c] ; VA=005F170B
c3_at 0x6fc, 2, fnstsw ax ; VA=005F1711
c3_at 0x6fe, 1, sahf ; VA=005F1713
c3_at 0x6ff, 2, jne short 0x5f1736 ; VA=005F1714
c3_at 0x701, 3, fld dword [byte edi + 0x1c] ; VA=005F1716
c3_at 0x704, 6, fcomp dword [dword 0x5f177c] ; VA=005F1719
c3_at 0x70a, 2, fnstsw ax ; VA=005F171F
c3_at 0x70c, 1, sahf ; VA=005F1721
c3_at 0x70d, 2, jne short 0x5f1736 ; VA=005F1722
c3_at 0x70f, 3, fld dword [byte edi + 0x20] ; VA=005F1724
c3_at 0x712, 6, fcomp dword [dword 0x5f177c] ; VA=005F1727
c3_at 0x718, 2, fnstsw ax ; VA=005F172D
c3_at 0x71a, 1, sahf ; VA=005F172F
c3_at 0x71b, 2, jne short 0x5f1736 ; VA=005F1730
c3_at 0x71d, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005F1732
c3_at 0x71f, 2, jmp short 0x5f1738 ; VA=005F1734
c3_at 0x721, 2, mov bl, strict byte 1 ; VA=005F1736
c3_at 0x723, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F1738
c3_at 0x725, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F173A
c3_at 0x727, 5, call near 0x42ba14 ; VA=005F173C
c3_at 0x72c, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=005F1741
c3_at 0x72e, 2, je short 0x5f1778 ; VA=005F1743
c3_at 0x730, 3, fld dword [byte edi + 0x18] ; VA=005F1745
c3_at 0x733, 3, add esp, strict byte -0xc ; VA=005F1748
c3_at 0x736, 3, db 0xdb,0x3c,0x24 ; VA=005F174B OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x739, 1, wait ; VA=005F174E
c3_at 0x73a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F174F
c3_at 0x73c, 5, call near 0x42c0e4 ; VA=005F1751
c3_at 0x741, 3, fld dword [byte edi + 0x1c] ; VA=005F1756
c3_at 0x744, 3, add esp, strict byte -0xc ; VA=005F1759
c3_at 0x747, 3, db 0xdb,0x3c,0x24 ; VA=005F175C OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x74a, 1, wait ; VA=005F175F
c3_at 0x74b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F1760
c3_at 0x74d, 5, call near 0x42c0e4 ; VA=005F1762
c3_at 0x752, 3, fld dword [byte edi + 0x20] ; VA=005F1767
c3_at 0x755, 3, add esp, strict byte -0xc ; VA=005F176A
c3_at 0x758, 3, db 0xdb,0x3c,0x24 ; VA=005F176D OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x75b, 1, wait ; VA=005F1770
c3_at 0x75c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F1771
c3_at 0x75e, 5, call near 0x42c0e4 ; VA=005F1773
c3_at 0x763, 1, pop edi ; VA=005F1778
c3_at 0x764, 1, pop esi ; VA=005F1779
c3_at 0x765, 1, pop ebx ; VA=005F177A
c3_at 0x766, 1, ret ; VA=005F177B
opaque 0x767, 0x1f0b7c, 0x4
c3_at 0x76b, 1, push ebx ; VA=005F1780
c3_at 0x76c, 1, push esi ; VA=005F1781
c3_at 0x76d, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F1782
c3_at 0x76f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F1784
c3_at 0x771, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F1786
c3_at 0x773, 5, call near 0x42a020 ; VA=005F1788
c3_at 0x778, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F178D
c3_at 0x77a, 5, call near 0x42955c ; VA=005F178F
c3_at 0x77f, 2, c3rr 0x84, al, al ; test al, al ; VA=005F1794
c3_at 0x781, 2, je short 0x5f17bc ; VA=005F1796
c3_at 0x783, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F1798
c3_at 0x785, 5, call near 0x429e04 ; VA=005F179A
c3_at 0x78a, 3, fstp dword [byte ebx + 0x18] ; VA=005F179F
c3_at 0x78d, 1, wait ; VA=005F17A2
c3_at 0x78e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F17A3
c3_at 0x790, 5, call near 0x429e04 ; VA=005F17A5
c3_at 0x795, 3, fstp dword [byte ebx + 0x1c] ; VA=005F17AA
c3_at 0x798, 1, wait ; VA=005F17AD
c3_at 0x799, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F17AE
c3_at 0x79b, 5, call near 0x429e04 ; VA=005F17B0
c3_at 0x7a0, 3, fstp dword [byte ebx + 0x20] ; VA=005F17B5
c3_at 0x7a3, 1, wait ; VA=005F17B8
c3_at 0x7a4, 1, pop esi ; VA=005F17B9
c3_at 0x7a5, 1, pop ebx ; VA=005F17BA
c3_at 0x7a6, 1, ret ; VA=005F17BB
c3_at 0x7a7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F17BC
c3_at 0x7a9, 3, mov dword [byte ebx + 0x18], eax ; VA=005F17BE
c3_at 0x7ac, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F17C1
c3_at 0x7ae, 3, mov dword [byte ebx + 0x1c], eax ; VA=005F17C3
c3_at 0x7b1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F17C6
c3_at 0x7b3, 3, mov dword [byte ebx + 0x20], eax ; VA=005F17C8
c3_at 0x7b6, 1, pop esi ; VA=005F17CB
c3_at 0x7b7, 1, pop ebx ; VA=005F17CC
c3_at 0x7b8, 1, ret ; VA=005F17CD
opaque 0x7b9, 0x1f0bce, 0x2
c3_at 0x7bb, 1, push ebp ; VA=005F17D0
c3_at 0x7bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F17D1
c3_at 0x7be, 3, add esp, strict byte -0x10 ; VA=005F17D3
c3_at 0x7c1, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F17D6
c3_at 0x7c3, 2, jmp short 0x5f1832 ; VA=005F17D8
c3_at 0x7c5, 6, db 0xdb,0x2d,0x58,0x18,0x5f,0x00 ; VA=005F17DA OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x7cb, 3, fcomp qword [byte ebp + 8] ; VA=005F17E0
c3_at 0x7ce, 2, fnstsw ax ; VA=005F17E3
c3_at 0x7d0, 1, sahf ; VA=005F17E5
c3_at 0x7d1, 2, jae short 0x5f1805 ; VA=005F17E6
c3_at 0x7d3, 7, mov dword [byte ebp - 0x10], strict dword 0x47ae147b ; VA=005F17E8
c3_at 0x7da, 7, mov dword [byte ebp - 0xc], strict dword 0x3f847ae1 ; VA=005F17EF
c3_at 0x7e1, 6, db 0xdb,0x2d,0x58,0x18,0x5f,0x00 ; VA=005F17F6 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x7e7, 3, fsubr qword [byte ebp + 8] ; VA=005F17FC
c3_at 0x7ea, 3, fstp qword [byte ebp + 8] ; VA=005F17FF
c3_at 0x7ed, 1, wait ; VA=005F1802
c3_at 0x7ee, 2, jmp short 0x5f1819 ; VA=005F1803
c3_at 0x7f0, 3, mov eax, dword [byte ebp + 8] ; VA=005F1805
c3_at 0x7f3, 3, mov dword [byte ebp - 0x10], eax ; VA=005F1808
c3_at 0x7f6, 3, mov eax, dword [byte ebp + 0xc] ; VA=005F180B
c3_at 0x7f9, 3, mov dword [byte ebp - 0xc], eax ; VA=005F180E
c3_at 0x7fc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F1811
c3_at 0x7fe, 3, mov dword [byte ebp + 8], eax ; VA=005F1813
c3_at 0x801, 3, mov dword [byte ebp + 0xc], eax ; VA=005F1816
c3_at 0x804, 3, fld dword [byte edx + 0x20] ; VA=005F1819
c3_at 0x807, 3, fmul qword [byte ebp + 0x10] ; VA=005F181C
c3_at 0x80a, 3, fadd dword [byte edx + 0x1c] ; VA=005F181F
c3_at 0x80d, 3, fmul qword [byte ebp + 0x10] ; VA=005F1822
c3_at 0x810, 3, fadd dword [byte edx + 0x18] ; VA=005F1825
c3_at 0x813, 3, fmul qword [byte ebp - 0x10] ; VA=005F1828
c3_at 0x816, 3, fsubr qword [byte ebp + 0x10] ; VA=005F182B
c3_at 0x819, 3, fstp qword [byte ebp + 0x10] ; VA=005F182E
c3_at 0x81c, 1, wait ; VA=005F1831
c3_at 0x81d, 3, fld qword [byte ebp + 8] ; VA=005F1832
c3_at 0x820, 6, fcomp dword [dword 0x5f1864] ; VA=005F1835
c3_at 0x826, 2, fnstsw ax ; VA=005F183B
c3_at 0x828, 1, sahf ; VA=005F183D
c3_at 0x829, 2, ja short 0x5f17da ; VA=005F183E
c3_at 0x82b, 3, mov eax, dword [byte ebp + 0x10] ; VA=005F1840
c3_at 0x82e, 3, mov dword [byte ebp - 8], eax ; VA=005F1843
c3_at 0x831, 3, mov eax, dword [byte ebp + 0x14] ; VA=005F1846
c3_at 0x834, 3, mov dword [byte ebp - 4], eax ; VA=005F1849
c3_at 0x837, 3, fld qword [byte ebp - 8] ; VA=005F184C
c3_at 0x83a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005F184F
c3_at 0x83c, 1, pop ebp ; VA=005F1851
c3_at 0x83d, 3, ret 0x10 ; VA=005F1852
opaque 0x840, 0x1f0c55, 0x13
c3_at 0x853, 1, push ebp ; VA=005F1868
c3_at 0x854, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F1869
c3_at 0x856, 3, mov edx, dword [byte ebp + 0x10] ; VA=005F186B
c3_at 0x859, 3, mov dword [byte eax + 0x18], edx ; VA=005F186E
c3_at 0x85c, 3, mov edx, dword [byte ebp + 0xc] ; VA=005F1871
c3_at 0x85f, 3, mov dword [byte eax + 0x1c], edx ; VA=005F1874
c3_at 0x862, 3, mov edx, dword [byte ebp + 8] ; VA=005F1877
c3_at 0x865, 3, mov dword [byte eax + 0x20], edx ; VA=005F187A
c3_at 0x868, 1, pop ebp ; VA=005F187D
c3_at 0x869, 3, ret 0xc ; VA=005F187E
opaque 0x86c, 0x1f0c81, 0x3
c3_at 0x86f, 1, push ebx ; VA=005F1884
c3_at 0x870, 1, push esi ; VA=005F1885
c3_at 0x871, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005F1886
c3_at 0x873, 2, je short 0x5f1892 ; VA=005F1888
c3_at 0x875, 3, add esp, strict byte -0x10 ; VA=005F188A
c3_at 0x878, 5, call near 0x4048ec ; VA=005F188D
c3_at 0x87d, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=005F1892
c3_at 0x87f, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F1894
c3_at 0x881, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F1896
c3_at 0x883, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F1898
c3_at 0x885, 5, call near 0x4cc518 ; VA=005F189A
c3_at 0x88a, 5, mov eax, dword [dword 0x8fbd00] ; VA=005F189F
c3_at 0x88f, 1, push eax ; VA=005F18A4
c3_at 0x890, 2, push strict byte 1 ; VA=005F18A5
c3_at 0x892, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=005F18A7
c3_at 0x894, 2, mov dl, strict byte 1 ; VA=005F18A9
c3_at 0x896, 5, mov eax, dword [dword 0x890314] ; VA=005F18AB
c3_at 0x89b, 5, call near 0x890888 ; VA=005F18B0
c3_at 0x8a0, 3, mov dword [byte esi + 0x10], eax ; VA=005F18B5
c3_at 0x8a3, 7, mov dword [byte esi + 0xc], strict dword 0x3f800000 ; VA=005F18B8
c3_at 0x8aa, 4, mov byte [byte esi + 0x28], strict byte 1 ; VA=005F18BF
c3_at 0x8ae, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=005F18C3
c3_at 0x8b0, 2, mov dl, strict byte 1 ; VA=005F18C5
c3_at 0x8b2, 5, mov eax, dword [dword 0x5f12dc] ; VA=005F18C7
c3_at 0x8b7, 5, call near 0x5f165c ; VA=005F18CC
c3_at 0x8bc, 3, mov dword [byte esi + 0x20], eax ; VA=005F18D1
c3_at 0x8bf, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=005F18D4
c3_at 0x8c1, 2, mov dl, strict byte 1 ; VA=005F18D6
c3_at 0x8c3, 5, mov eax, dword [dword 0x5f12dc] ; VA=005F18D8
c3_at 0x8c8, 5, call near 0x5f165c ; VA=005F18DD
c3_at 0x8cd, 3, mov dword [byte esi + 0x24], eax ; VA=005F18E2
c3_at 0x8d0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F18E5
c3_at 0x8d2, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=005F18E7
c3_at 0x8d4, 2, je short 0x5f18fa ; VA=005F18E9
c3_at 0x8d6, 5, call near 0x404944 ; VA=005F18EB
c3_at 0x8db, 7, pop dword fs:[dword 0] ; VA=005F18F0
c3_at 0x8e2, 3, add esp, strict byte 0xc ; VA=005F18F7
c3_at 0x8e5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F18FA
c3_at 0x8e7, 1, pop esi ; VA=005F18FC
c3_at 0x8e8, 1, pop ebx ; VA=005F18FD
c3_at 0x8e9, 1, ret ; VA=005F18FE
opaque 0x8ea, 0x1f0cff, 0x1a5
c3_at 0xa8f, 3, mov eax, dword [byte eax + 0x10] ; VA=005F1AA4
c3_at 0xa92, 2, mov ecx, dword [eax] ; VA=005F1AA7
c3_at 0xa94, 3, call dword [byte ecx + 8] ; VA=005F1AA9
c3_at 0xa97, 1, ret ; VA=005F1AAC
opaque 0xa98, 0x1f0ead, 0x3
c3_at 0xa9b, 3, mov eax, dword [byte eax + 0x20] ; VA=005F1AB0
c3_at 0xa9e, 2, mov ecx, dword [eax] ; VA=005F1AB3
c3_at 0xaa0, 3, call dword [byte ecx + 8] ; VA=005F1AB5
c3_at 0xaa3, 1, ret ; VA=005F1AB8
opaque 0xaa4, 0x1f0eb9, 0x3
c3_at 0xaa7, 3, mov eax, dword [byte eax + 0x24] ; VA=005F1ABC
c3_at 0xaaa, 2, mov ecx, dword [eax] ; VA=005F1ABF
c3_at 0xaac, 3, call dword [byte ecx + 8] ; VA=005F1AC1
c3_at 0xaaf, 1, ret ; VA=005F1AC4
opaque 0xab0, 0x1f0ec5, 0x3
c3_at 0xab3, 1, push ebx ; VA=005F1AC8
c3_at 0xab4, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=005F1AC9
c3_at 0xab6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F1ACB
c3_at 0xab8, 5, mov edx, strict dword 0x5f1ae4 ; VA=005F1ACD
c3_at 0xabd, 5, call near 0x405454 ; VA=005F1AD2
c3_at 0xac2, 1, pop ebx ; VA=005F1AD7
c3_at 0xac3, 1, ret ; VA=005F1AD8
opaque 0xac4, 0x1f0ed9, 0x1b
c3_at 0xadf, 1, push ebx ; VA=005F1AF4
c3_at 0xae0, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=005F1AF5
c3_at 0xae2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F1AF7
c3_at 0xae4, 5, mov edx, strict dword 0x5f1b10 ; VA=005F1AF9
c3_at 0xae9, 5, call near 0x405454 ; VA=005F1AFE
c3_at 0xaee, 1, pop ebx ; VA=005F1B03
c3_at 0xaef, 1, ret ; VA=005F1B04
opaque 0xaf0, 0x1f0f05, 0x37
c3_at 0xb27, 2, mov al, strict byte 1 ; VA=005F1B3C
c3_at 0xb29, 1, ret ; VA=005F1B3E
opaque 0xb2a, 0x1f0f3f, 0x1
c3_at 0xb2b, 1, push ebx ; VA=005F1B40
c3_at 0xb2c, 1, push esi ; VA=005F1B41
c3_at 0xb2d, 1, push edi ; VA=005F1B42
c3_at 0xb2e, 2, c3rr 0x8b, ebx, ecx ; mov ebx, ecx ; VA=005F1B43
c3_at 0xb30, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F1B45
c3_at 0xb32, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=005F1B47
c3_at 0xb34, 5, mov edx, strict dword 0x5f1b68 ; VA=005F1B49
c3_at 0xb39, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F1B4E
c3_at 0xb3b, 5, call near 0x40be30 ; VA=005F1B50
c3_at 0xb40, 2, c3rr 0x84, al, al ; test al, al ; VA=005F1B55
c3_at 0xb42, 2, je short 0x5f1b5c ; VA=005F1B57
c3_at 0xb44, 3, mov byte [byte edi + 0x28], bl ; VA=005F1B59
c3_at 0xb47, 1, pop edi ; VA=005F1B5C
c3_at 0xb48, 1, pop esi ; VA=005F1B5D
c3_at 0xb49, 1, pop ebx ; VA=005F1B5E
c3_at 0xb4a, 1, ret ; VA=005F1B5F
opaque 0xb4b, 0x1f0f60, 0xb50
c3_at 0x169b, 1, push ebp ; VA=005F26B0
c3_at 0x169c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F26B1
c3_at 0x169e, 1, push ebx ; VA=005F26B3
c3_at 0x169f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F26B4
c3_at 0x16a1, 2, fld dword [ebx] ; VA=005F26B6
c3_at 0x16a3, 6, fcomp dword [dword 0x5f273c] ; VA=005F26B8
c3_at 0x16a9, 2, fnstsw ax ; VA=005F26BE
c3_at 0x16ab, 1, sahf ; VA=005F26C0
c3_at 0x16ac, 2, jbe short 0x5f26fc ; VA=005F26C1
c3_at 0x16ae, 2, fld dword [ebx] ; VA=005F26C3
c3_at 0x16b0, 3, add esp, strict byte -8 ; VA=005F26C5
c3_at 0x16b3, 3, fstp qword [esp] ; VA=005F26C8
c3_at 0x16b6, 1, wait ; VA=005F26CB
c3_at 0x16b7, 3, mov eax, dword [byte ebp + 8] ; VA=005F26CC
c3_at 0x16ba, 3, mov eax, dword [byte eax - 8] ; VA=005F26CF
c3_at 0x16bd, 3, push dword [byte eax + 4] ; VA=005F26D2
c3_at 0x16c0, 2, push dword [eax] ; VA=005F26D5
c3_at 0x16c2, 3, mov eax, dword [byte ebp + 8] ; VA=005F26D7
c3_at 0x16c5, 3, mov eax, dword [byte eax - 4] ; VA=005F26DA
c3_at 0x16c8, 3, mov eax, dword [byte eax + 0x24] ; VA=005F26DD
c3_at 0x16cb, 5, call near 0x5f17d0 ; VA=005F26E0
c3_at 0x16d0, 2, fstp dword [ebx] ; VA=005F26E5
c3_at 0x16d2, 1, wait ; VA=005F26E7
c3_at 0x16d3, 2, fld dword [ebx] ; VA=005F26E8
c3_at 0x16d5, 6, fcomp dword [dword 0x5f273c] ; VA=005F26EA
c3_at 0x16db, 2, fnstsw ax ; VA=005F26F0
c3_at 0x16dd, 1, sahf ; VA=005F26F2
c3_at 0x16de, 2, ja short 0x5f2736 ; VA=005F26F3
c3_at 0x16e0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F26F5
c3_at 0x16e2, 2, mov dword [ebx], eax ; VA=005F26F7
c3_at 0x16e4, 1, pop ebx ; VA=005F26F9
c3_at 0x16e5, 1, pop ebp ; VA=005F26FA
c3_at 0x16e6, 1, ret ; VA=005F26FB
c3_at 0x16e7, 2, fld dword [ebx] ; VA=005F26FC
c3_at 0x16e9, 2, fchs ; VA=005F26FE
c3_at 0x16eb, 3, add esp, strict byte -8 ; VA=005F2700
c3_at 0x16ee, 3, fstp qword [esp] ; VA=005F2703
c3_at 0x16f1, 1, wait ; VA=005F2706
c3_at 0x16f2, 3, mov eax, dword [byte ebp + 8] ; VA=005F2707
c3_at 0x16f5, 3, mov eax, dword [byte eax - 8] ; VA=005F270A
c3_at 0x16f8, 3, push dword [byte eax + 4] ; VA=005F270D
c3_at 0x16fb, 2, push dword [eax] ; VA=005F2710
c3_at 0x16fd, 3, mov eax, dword [byte ebp + 8] ; VA=005F2712
c3_at 0x1700, 3, mov eax, dword [byte eax - 4] ; VA=005F2715
c3_at 0x1703, 3, mov eax, dword [byte eax + 0x24] ; VA=005F2718
c3_at 0x1706, 5, call near 0x5f17d0 ; VA=005F271B
c3_at 0x170b, 2, fchs ; VA=005F2720
c3_at 0x170d, 2, fstp dword [ebx] ; VA=005F2722
c3_at 0x170f, 1, wait ; VA=005F2724
c3_at 0x1710, 2, fld dword [ebx] ; VA=005F2725
c3_at 0x1712, 6, fcomp dword [dword 0x5f273c] ; VA=005F2727
c3_at 0x1718, 2, fnstsw ax ; VA=005F272D
c3_at 0x171a, 1, sahf ; VA=005F272F
c3_at 0x171b, 2, jb short 0x5f2736 ; VA=005F2730
c3_at 0x171d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F2732
c3_at 0x171f, 2, mov dword [ebx], eax ; VA=005F2734
c3_at 0x1721, 1, pop ebx ; VA=005F2736
c3_at 0x1722, 1, pop ebp ; VA=005F2737
c3_at 0x1723, 1, ret ; VA=005F2738
opaque 0x1724, 0x1f1b39, 0x18f
c3_at 0x18b3, 1, push ebp ; VA=005F28C8
c3_at 0x18b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F28C9
c3_at 0x18b6, 3, add esp, strict byte -0x10 ; VA=005F28CB
c3_at 0x18b9, 1, push ebx ; VA=005F28CE
c3_at 0x18ba, 1, push esi ; VA=005F28CF
c3_at 0x18bb, 1, push edi ; VA=005F28D0
c3_at 0x18bc, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F28D1
c3_at 0x18be, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F28D3
c3_at 0x18c0, 5, push strict dword 0x3f800000 ; VA=005F28D5
c3_at 0x18c5, 3, fld qword [byte ebp + 8] ; VA=005F28DA
c3_at 0x18c8, 3, add esp, strict byte -4 ; VA=005F28DD
c3_at 0x18cb, 3, fstp dword [esp] ; VA=005F28E0
c3_at 0x18ce, 1, wait ; VA=005F28E3
c3_at 0x18cf, 3, lea ecx, [byte ebp - 0x10] ; VA=005F28E4
c3_at 0x18d2, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F28E7
c3_at 0x18d4, 3, mov esi, dword [byte ebx + 0x10] ; VA=005F28E9
c3_at 0x18d7, 3, lea eax, [byte esi + 0x1c] ; VA=005F28EC
c3_at 0x18da, 5, call near 0x4a2888 ; VA=005F28EF
c3_at 0x18df, 3, lea edx, [byte ebp - 0x10] ; VA=005F28F4
c3_at 0x18e2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F28F7
c3_at 0x18e4, 5, call near 0x890cd0 ; VA=005F28F9
c3_at 0x18e9, 1, pop edi ; VA=005F28FE
c3_at 0x18ea, 1, pop esi ; VA=005F28FF
c3_at 0x18eb, 1, pop ebx ; VA=005F2900
c3_at 0x18ec, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005F2901
c3_at 0x18ee, 1, pop ebp ; VA=005F2903
c3_at 0x18ef, 3, ret 8 ; VA=005F2904
opaque 0x18f2, 0x1f1d07, 0x1
c3_at 0x18f3, 1, push ebp ; VA=005F2908
c3_at 0x18f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F2909
c3_at 0x18f6, 3, add esp, strict byte -0x10 ; VA=005F290B
c3_at 0x18f9, 1, push ebx ; VA=005F290E
c3_at 0x18fa, 1, push esi ; VA=005F290F
c3_at 0x18fb, 1, push edi ; VA=005F2910
c3_at 0x18fc, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F2911
c3_at 0x18fe, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F2913
c3_at 0x1900, 3, fld dword [byte ebx + 0xc] ; VA=005F2915
c3_at 0x1903, 6, fcomp dword [dword 0x5f2958] ; VA=005F2918
c3_at 0x1909, 2, fnstsw ax ; VA=005F291E
c3_at 0x190b, 1, sahf ; VA=005F2920
c3_at 0x190c, 2, je short 0x5f294f ; VA=005F2921
c3_at 0x190e, 5, push strict dword 0x3f800000 ; VA=005F2923
c3_at 0x1913, 3, fld qword [byte ebp + 8] ; VA=005F2928
c3_at 0x1916, 3, fdiv dword [byte ebx + 0xc] ; VA=005F292B
c3_at 0x1919, 3, add esp, strict byte -4 ; VA=005F292E
c3_at 0x191c, 3, fstp dword [esp] ; VA=005F2931
c3_at 0x191f, 1, wait ; VA=005F2934
c3_at 0x1920, 3, lea ecx, [byte ebp - 0x10] ; VA=005F2935
c3_at 0x1923, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F2938
c3_at 0x1925, 3, mov esi, dword [byte ebx + 0x10] ; VA=005F293A
c3_at 0x1928, 3, lea eax, [byte esi + 0x1c] ; VA=005F293D
c3_at 0x192b, 5, call near 0x4a2888 ; VA=005F2940
c3_at 0x1930, 3, lea edx, [byte ebp - 0x10] ; VA=005F2945
c3_at 0x1933, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F2948
c3_at 0x1935, 5, call near 0x890cd0 ; VA=005F294A
c3_at 0x193a, 1, pop edi ; VA=005F294F
c3_at 0x193b, 1, pop esi ; VA=005F2950
c3_at 0x193c, 1, pop ebx ; VA=005F2951
c3_at 0x193d, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005F2952
c3_at 0x193f, 1, pop ebp ; VA=005F2954
c3_at 0x1940, 3, ret 8 ; VA=005F2955
opaque 0x1943, 0x1f1d58, 0x4
c3_at 0x1947, 1, push ebp ; VA=005F295C
c3_at 0x1948, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F295D
c3_at 0x194a, 3, add esp, strict byte -8 ; VA=005F295F
c3_at 0x194d, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F2962
c3_at 0x194f, 3, fld dword [byte edx + 0xc] ; VA=005F2964
c3_at 0x1952, 6, fcomp dword [dword 0x5f29ac] ; VA=005F2967
c3_at 0x1958, 2, fnstsw ax ; VA=005F296D
c3_at 0x195a, 1, sahf ; VA=005F296F
c3_at 0x195b, 2, je short 0x5f29a3 ; VA=005F2970
c3_at 0x195d, 3, fld qword [byte ebp + 0x14] ; VA=005F2972
c3_at 0x1960, 3, fdiv dword [byte edx + 0xc] ; VA=005F2975
c3_at 0x1963, 3, fstp qword [byte ebp - 8] ; VA=005F2978
c3_at 0x1966, 1, wait ; VA=005F297B
c3_at 0x1967, 3, fld dword [byte ebp + 0x10] ; VA=005F297C
c3_at 0x196a, 3, fmul qword [byte ebp - 8] ; VA=005F297F
c3_at 0x196d, 3, fadd dword [byte edx + 0x14] ; VA=005F2982
c3_at 0x1970, 3, fstp dword [byte edx + 0x14] ; VA=005F2985
c3_at 0x1973, 1, wait ; VA=005F2988
c3_at 0x1974, 3, fld dword [byte ebp + 0xc] ; VA=005F2989
c3_at 0x1977, 3, fmul qword [byte ebp - 8] ; VA=005F298C
c3_at 0x197a, 3, fadd dword [byte edx + 0x18] ; VA=005F298F
c3_at 0x197d, 3, fstp dword [byte edx + 0x18] ; VA=005F2992
c3_at 0x1980, 1, wait ; VA=005F2995
c3_at 0x1981, 3, fld dword [byte ebp + 8] ; VA=005F2996
c3_at 0x1984, 3, fmul qword [byte ebp - 8] ; VA=005F2999
c3_at 0x1987, 3, fadd dword [byte edx + 0x1c] ; VA=005F299C
c3_at 0x198a, 3, fstp dword [byte edx + 0x1c] ; VA=005F299F
c3_at 0x198d, 1, wait ; VA=005F29A2
c3_at 0x198e, 1, pop ecx ; VA=005F29A3
c3_at 0x198f, 1, pop ecx ; VA=005F29A4
c3_at 0x1990, 1, pop ebp ; VA=005F29A5
c3_at 0x1991, 3, ret 0x14 ; VA=005F29A6
opaque 0x1994, 0x1f1da9, 0x7
c3_at 0x199b, 3, mov eax, dword [byte eax + 0x10] ; VA=005F29B0
c3_at 0x199e, 5, call near 0x890ba4 ; VA=005F29B3
c3_at 0x19a3, 1, ret ; VA=005F29B8
opaque 0x19a4, 0x1f1db9, 0x3
c3_at 0x19a7, 1, push ebp ; VA=005F29BC
c3_at 0x19a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F29BD
c3_at 0x19aa, 1, push ecx ; VA=005F29BF
c3_at 0x19ab, 1, push ebx ; VA=005F29C0
c3_at 0x19ac, 1, push esi ; VA=005F29C1
c3_at 0x19ad, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F29C2
c3_at 0x19af, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F29C4
c3_at 0x19b1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F29C6
c3_at 0x19b3, 3, mov eax, dword [byte ebx + 0x10] ; VA=005F29C8
c3_at 0x19b6, 3, add eax, strict byte 0x1c ; VA=005F29CB
c3_at 0x19b9, 5, call near 0x4a29e8 ; VA=005F29CE
c3_at 0x19be, 3, fstp dword [byte ebp - 4] ; VA=005F29D3
c3_at 0x19c1, 1, wait ; VA=005F29D6
c3_at 0x19c2, 3, fld dword [byte ebp - 4] ; VA=005F29D7
c3_at 0x19c5, 6, fcomp dword [dword 0x5f2a18] ; VA=005F29DA
c3_at 0x19cb, 2, fnstsw ax ; VA=005F29E0
c3_at 0x19cd, 1, sahf ; VA=005F29E2
c3_at 0x19ce, 2, jae short 0x5f2a0f ; VA=005F29E3
c3_at 0x19d0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F29E5
c3_at 0x19d2, 5, call near 0x4a3278 ; VA=005F29E7
c3_at 0x19d7, 3, fld dword [byte ebp - 4] ; VA=005F29EC
c3_at 0x19da, 2, fchs ; VA=005F29EF
c3_at 0x19dc, 2, fdivrp st1 ; VA=005F29F1
c3_at 0x19de, 6, fld dword [dword 0x5f2a1c] ; VA=005F29F3
c3_at 0x19e4, 3, fadd dword [byte ebp + 8] ; VA=005F29F9
c3_at 0x19e7, 2, fmulp st1 ; VA=005F29FC
c3_at 0x19e9, 3, add esp, strict byte -4 ; VA=005F29FE
c3_at 0x19ec, 3, fstp dword [esp] ; VA=005F2A01
c3_at 0x19ef, 1, wait ; VA=005F2A04
c3_at 0x19f0, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F2A05
c3_at 0x19f2, 3, mov eax, dword [byte ebx + 0x10] ; VA=005F2A07
c3_at 0x19f5, 5, call near 0x890b1c ; VA=005F2A0A
c3_at 0x19fa, 1, pop esi ; VA=005F2A0F
c3_at 0x19fb, 1, pop ebx ; VA=005F2A10
c3_at 0x19fc, 1, pop ecx ; VA=005F2A11
c3_at 0x19fd, 1, pop ebp ; VA=005F2A12
c3_at 0x19fe, 3, ret 4 ; VA=005F2A13
opaque 0x1a01, 0x1f1e16, 0x5a
c3_at 0x1a5b, 1, push ebx ; VA=005F2A70
c3_at 0x1a5c, 1, push esi ; VA=005F2A71
c3_at 0x1a5d, 1, push edi ; VA=005F2A72
c3_at 0x1a5e, 1, push ebp ; VA=005F2A73
c3_at 0x1a5f, 3, add esp, strict byte -0x3c ; VA=005F2A74
c3_at 0x1a62, 3, mov dword [esp], edx ; VA=005F2A77
c3_at 0x1a65, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F2A7A
c3_at 0x1a67, 2, c3rr 0x85, ebp, ebp ; test ebp, ebp ; VA=005F2A7C
c3_at 0x1a69, 6, je near 0x5f2c56 ; VA=005F2A7E
c3_at 0x1a6f, 4, cmp dword [byte ebp + 0xc], strict byte 0 ; VA=005F2A84
c3_at 0x1a73, 6, jle near 0x5f2c56 ; VA=005F2A88
c3_at 0x1a79, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F2A8E
c3_at 0x1a7b, 4, mov dword [byte esp + 4], eax ; VA=005F2A90
c3_at 0x1a7f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F2A94
c3_at 0x1a81, 4, mov dword [byte esp + 8], eax ; VA=005F2A96
c3_at 0x1a85, 6, mov edx, dword [dword 0x8fc308] ; VA=005F2A9A
c3_at 0x1a8b, 4, lea eax, [byte esp + 0x18] ; VA=005F2AA0
c3_at 0x1a8f, 5, call near 0x4a21b4 ; VA=005F2AA4
c3_at 0x1a94, 6, mov edx, dword [dword 0x8fc308] ; VA=005F2AA9
c3_at 0x1a9a, 4, lea eax, [byte esp + 0xc] ; VA=005F2AAF
c3_at 0x1a9e, 5, call near 0x4a21b4 ; VA=005F2AB3
c3_at 0x1aa3, 3, mov esi, dword [byte ebp + 0xc] ; VA=005F2AB8
c3_at 0x1aa6, 1, dec esi ; VA=005F2ABB
c3_at 0x1aa7, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F2ABC
c3_at 0x1aa9, 6, jl near 0x5f2b6a ; VA=005F2ABE
c3_at 0x1aaf, 1, inc esi ; VA=005F2AC4
c3_at 0x1ab0, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=005F2AC5
c3_at 0x1ab2, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F2AC7
c3_at 0x1ab4, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=005F2AC9
c3_at 0x1ab6, 5, call near 0x89df30 ; VA=005F2ACB
c3_at 0x1abb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F2AD0
c3_at 0x1abd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F2AD2
c3_at 0x1abf, 6, mov edx, dword [dword 0x7af5e8] ; VA=005F2AD4
c3_at 0x1ac5, 5, call near 0x40470c ; VA=005F2ADA
c3_at 0x1aca, 2, c3rr 0x84, al, al ; test al, al ; VA=005F2ADF
c3_at 0x1acc, 2, je short 0x5f2b18 ; VA=005F2AE1
c3_at 0x1ace, 4, inc dword [byte esp + 4] ; VA=005F2AE3
c3_at 0x1ad2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F2AE7
c3_at 0x1ad4, 5, call near 0x7b39f0 ; VA=005F2AE9
c3_at 0x1ad9, 4, lea ecx, [byte esp + 0x24] ; VA=005F2AEE
c3_at 0x1add, 4, lea edx, [byte esp + 0x18] ; VA=005F2AF2
c3_at 0x1ae1, 3, lea eax, [byte ebx + 0x48] ; VA=005F2AF6
c3_at 0x1ae4, 5, call near 0x4a2338 ; VA=005F2AF9
c3_at 0x1ae9, 4, mov eax, dword [byte esp + 0x24] ; VA=005F2AFE
c3_at 0x1aed, 4, mov dword [byte esp + 0x18], eax ; VA=005F2B02
c3_at 0x1af1, 4, mov eax, dword [byte esp + 0x28] ; VA=005F2B06
c3_at 0x1af5, 4, mov dword [byte esp + 0x1c], eax ; VA=005F2B0A
c3_at 0x1af9, 4, mov eax, dword [byte esp + 0x2c] ; VA=005F2B0E
c3_at 0x1afd, 4, mov dword [byte esp + 0x20], eax ; VA=005F2B12
c3_at 0x1b01, 2, jmp short 0x5f2b62 ; VA=005F2B16
c3_at 0x1b03, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F2B18
c3_at 0x1b05, 6, mov edx, dword [dword 0x7c3160] ; VA=005F2B1A
c3_at 0x1b0b, 5, call near 0x40470c ; VA=005F2B20
c3_at 0x1b10, 2, c3rr 0x84, al, al ; test al, al ; VA=005F2B25
c3_at 0x1b12, 2, je short 0x5f2b62 ; VA=005F2B27
c3_at 0x1b14, 4, inc dword [byte esp + 8] ; VA=005F2B29
c3_at 0x1b18, 4, lea edx, [byte esp + 0x30] ; VA=005F2B2D
c3_at 0x1b1c, 3, mov eax, dword [byte ebx + 0x44] ; VA=005F2B31
c3_at 0x1b1f, 5, call near 0x890d28 ; VA=005F2B34
c3_at 0x1b24, 4, lea eax, [byte esp + 0x30] ; VA=005F2B39
c3_at 0x1b28, 4, lea ecx, [byte esp + 0x24] ; VA=005F2B3D
c3_at 0x1b2c, 4, lea edx, [byte esp + 0xc] ; VA=005F2B41
c3_at 0x1b30, 5, call near 0x4a2338 ; VA=005F2B45
c3_at 0x1b35, 4, mov eax, dword [byte esp + 0x24] ; VA=005F2B4A
c3_at 0x1b39, 4, mov dword [byte esp + 0xc], eax ; VA=005F2B4E
c3_at 0x1b3d, 4, mov eax, dword [byte esp + 0x28] ; VA=005F2B52
c3_at 0x1b41, 4, mov dword [byte esp + 0x10], eax ; VA=005F2B56
c3_at 0x1b45, 4, mov eax, dword [byte esp + 0x2c] ; VA=005F2B5A
c3_at 0x1b49, 4, mov dword [byte esp + 0x14], eax ; VA=005F2B5E
c3_at 0x1b4d, 1, inc edi ; VA=005F2B62
c3_at 0x1b4e, 1, dec esi ; VA=005F2B63
c3_at 0x1b4f, 6, jne near 0x5f2ac7 ; VA=005F2B64
c3_at 0x1b55, 5, cmp dword [byte esp + 4], strict byte 0 ; VA=005F2B6A
c3_at 0x1b5a, 2, jle short 0x5f2b8b ; VA=005F2B6F
c3_at 0x1b5c, 4, fild dword [byte esp + 4] ; VA=005F2B71
c3_at 0x1b60, 6, fdivr dword [dword 0x5f2c60] ; VA=005F2B75
c3_at 0x1b66, 3, add esp, strict byte -4 ; VA=005F2B7B
c3_at 0x1b69, 3, fstp dword [esp] ; VA=005F2B7E
c3_at 0x1b6c, 1, wait ; VA=005F2B81
c3_at 0x1b6d, 4, lea eax, [byte esp + 0x1c] ; VA=005F2B82
c3_at 0x1b71, 5, call near 0x4a35d4 ; VA=005F2B86
c3_at 0x1b76, 5, cmp dword [byte esp + 8], strict byte 0 ; VA=005F2B8B
c3_at 0x1b7b, 2, jle short 0x5f2bac ; VA=005F2B90
c3_at 0x1b7d, 4, fild dword [byte esp + 8] ; VA=005F2B92
c3_at 0x1b81, 6, fdivr dword [dword 0x5f2c60] ; VA=005F2B96
c3_at 0x1b87, 3, add esp, strict byte -4 ; VA=005F2B9C
c3_at 0x1b8a, 3, fstp dword [esp] ; VA=005F2B9F
c3_at 0x1b8d, 1, wait ; VA=005F2BA2
c3_at 0x1b8e, 4, lea eax, [byte esp + 0x10] ; VA=005F2BA3
c3_at 0x1b92, 5, call near 0x4a35d4 ; VA=005F2BA7
c3_at 0x1b97, 3, mov esi, dword [byte ebp + 0xc] ; VA=005F2BAC
c3_at 0x1b9a, 1, dec esi ; VA=005F2BAF
c3_at 0x1b9b, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F2BB0
c3_at 0x1b9d, 6, jl near 0x5f2c56 ; VA=005F2BB2
c3_at 0x1ba3, 1, inc esi ; VA=005F2BB8
c3_at 0x1ba4, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=005F2BB9
c3_at 0x1ba6, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F2BBB
c3_at 0x1ba8, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=005F2BBD
c3_at 0x1baa, 5, call near 0x89df30 ; VA=005F2BBF
c3_at 0x1baf, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F2BC4
c3_at 0x1bb1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F2BC6
c3_at 0x1bb3, 6, mov edx, dword [dword 0x7af5e8] ; VA=005F2BC8
c3_at 0x1bb9, 5, call near 0x40470c ; VA=005F2BCE
c3_at 0x1bbe, 2, c3rr 0x84, al, al ; test al, al ; VA=005F2BD3
c3_at 0x1bc0, 2, je short 0x5f2c05 ; VA=005F2BD5
c3_at 0x1bc2, 4, lea ecx, [byte esp + 0x30] ; VA=005F2BD7
c3_at 0x1bc6, 4, lea edx, [byte esp + 0x18] ; VA=005F2BDB
c3_at 0x1bca, 3, lea eax, [byte ebx + 0x48] ; VA=005F2BDF
c3_at 0x1bcd, 5, call near 0x4a2504 ; VA=005F2BE2
c3_at 0x1bd2, 4, lea edx, [byte esp + 0x30] ; VA=005F2BE7
c3_at 0x1bd6, 4, lea ecx, [byte esp + 0x24] ; VA=005F2BEB
c3_at 0x1bda, 3, mov eax, dword [esp] ; VA=005F2BEF
c3_at 0x1bdd, 5, call near 0x4a2338 ; VA=005F2BF2
c3_at 0x1be2, 4, lea edx, [byte esp + 0x24] ; VA=005F2BF7
c3_at 0x1be6, 3, mov eax, dword [byte ebx + 0x38] ; VA=005F2BFB
c3_at 0x1be9, 5, call near 0x890d00 ; VA=005F2BFE
c3_at 0x1bee, 2, jmp short 0x5f2c4e ; VA=005F2C03
c3_at 0x1bf0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F2C05
c3_at 0x1bf2, 6, mov edx, dword [dword 0x7c3160] ; VA=005F2C07
c3_at 0x1bf8, 5, call near 0x40470c ; VA=005F2C0D
c3_at 0x1bfd, 2, c3rr 0x84, al, al ; test al, al ; VA=005F2C12
c3_at 0x1bff, 2, je short 0x5f2c4e ; VA=005F2C14
c3_at 0x1c01, 4, lea edx, [byte esp + 0x24] ; VA=005F2C16
c3_at 0x1c05, 3, mov eax, dword [byte ebx + 0x44] ; VA=005F2C1A
c3_at 0x1c08, 5, call near 0x890d28 ; VA=005F2C1D
c3_at 0x1c0d, 4, lea eax, [byte esp + 0x24] ; VA=005F2C22
c3_at 0x1c11, 4, lea ecx, [byte esp + 0x30] ; VA=005F2C26
c3_at 0x1c15, 4, lea edx, [byte esp + 0xc] ; VA=005F2C2A
c3_at 0x1c19, 5, call near 0x4a2504 ; VA=005F2C2E
c3_at 0x1c1e, 4, lea edx, [byte esp + 0x30] ; VA=005F2C33
c3_at 0x1c22, 4, lea ecx, [byte esp + 0x24] ; VA=005F2C37
c3_at 0x1c26, 3, mov eax, dword [esp] ; VA=005F2C3B
c3_at 0x1c29, 5, call near 0x4a2338 ; VA=005F2C3E
c3_at 0x1c2e, 4, lea edx, [byte esp + 0x24] ; VA=005F2C43
c3_at 0x1c32, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F2C47
c3_at 0x1c34, 5, call near 0x7ca574 ; VA=005F2C49
c3_at 0x1c39, 1, inc edi ; VA=005F2C4E
c3_at 0x1c3a, 1, dec esi ; VA=005F2C4F
c3_at 0x1c3b, 6, jne near 0x5f2bbb ; VA=005F2C50
c3_at 0x1c41, 3, add esp, strict byte 0x3c ; VA=005F2C56
c3_at 0x1c44, 1, pop ebp ; VA=005F2C59
c3_at 0x1c45, 1, pop edi ; VA=005F2C5A
c3_at 0x1c46, 1, pop esi ; VA=005F2C5B
c3_at 0x1c47, 1, pop ebx ; VA=005F2C5C
c3_at 0x1c48, 1, ret ; VA=005F2C5D
opaque 0x1c49, 0x1f205e, 0x6
c3_at 0x1c4f, 1, push ebx ; VA=005F2C64
c3_at 0x1c50, 1, push esi ; VA=005F2C65
c3_at 0x1c51, 1, push edi ; VA=005F2C66
c3_at 0x1c52, 1, push ebp ; VA=005F2C67
c3_at 0x1c53, 3, add esp, strict byte -0x20 ; VA=005F2C68
c3_at 0x1c56, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F2C6B
c3_at 0x1c58, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F2C6D
c3_at 0x1c5a, 6, mov edx, dword [dword 0x8fc308] ; VA=005F2C6F
c3_at 0x1c60, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F2C75
c3_at 0x1c62, 5, call near 0x4a21b4 ; VA=005F2C77
c3_at 0x1c67, 2, c3rr 0x85, ebp, ebp ; test ebp, ebp ; VA=005F2C7C
c3_at 0x1c69, 6, je near 0x5f2d4d ; VA=005F2C7E
c3_at 0x1c6f, 3, mov esi, dword [byte ebp + 0xc] ; VA=005F2C84
c3_at 0x1c72, 1, dec esi ; VA=005F2C87
c3_at 0x1c73, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F2C88
c3_at 0x1c75, 6, jl near 0x5f2d2a ; VA=005F2C8A
c3_at 0x1c7b, 1, inc esi ; VA=005F2C90
c3_at 0x1c7c, 7, mov dword [esp], strict dword 0 ; VA=005F2C91
c3_at 0x1c83, 3, mov edx, dword [esp] ; VA=005F2C98
c3_at 0x1c86, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=005F2C9B
c3_at 0x1c88, 5, call near 0x89df30 ; VA=005F2C9D
c3_at 0x1c8d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F2CA2
c3_at 0x1c8f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F2CA4
c3_at 0x1c91, 6, mov edx, dword [dword 0x7af5e8] ; VA=005F2CA6
c3_at 0x1c97, 5, call near 0x40470c ; VA=005F2CAC
c3_at 0x1c9c, 2, c3rr 0x84, al, al ; test al, al ; VA=005F2CB1
c3_at 0x1c9e, 2, je short 0x5f2ce0 ; VA=005F2CB3
c3_at 0x1ca0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F2CB5
c3_at 0x1ca2, 5, call near 0x7b39f0 ; VA=005F2CB7
c3_at 0x1ca7, 4, lea ecx, [byte esp + 4] ; VA=005F2CBC
c3_at 0x1cab, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F2CC0
c3_at 0x1cad, 3, lea eax, [byte ebx + 0x48] ; VA=005F2CC2
c3_at 0x1cb0, 5, call near 0x4a2338 ; VA=005F2CC5
c3_at 0x1cb5, 4, mov eax, dword [byte esp + 4] ; VA=005F2CCA
c3_at 0x1cb9, 2, mov dword [edi], eax ; VA=005F2CCE
c3_at 0x1cbb, 4, mov eax, dword [byte esp + 8] ; VA=005F2CD0
c3_at 0x1cbf, 3, mov dword [byte edi + 4], eax ; VA=005F2CD4
c3_at 0x1cc2, 4, mov eax, dword [byte esp + 0xc] ; VA=005F2CD7
c3_at 0x1cc6, 3, mov dword [byte edi + 8], eax ; VA=005F2CDB
c3_at 0x1cc9, 2, jmp short 0x5f2d20 ; VA=005F2CDE
c3_at 0x1ccb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F2CE0
c3_at 0x1ccd, 6, mov edx, dword [dword 0x7c3160] ; VA=005F2CE2
c3_at 0x1cd3, 5, call near 0x40470c ; VA=005F2CE8
c3_at 0x1cd8, 2, c3rr 0x84, al, al ; test al, al ; VA=005F2CED
c3_at 0x1cda, 2, je short 0x5f2d20 ; VA=005F2CEF
c3_at 0x1cdc, 4, lea edx, [byte esp + 0x10] ; VA=005F2CF1
c3_at 0x1ce0, 3, mov eax, dword [byte ebx + 0x44] ; VA=005F2CF5
c3_at 0x1ce3, 5, call near 0x890d28 ; VA=005F2CF8
c3_at 0x1ce8, 4, lea eax, [byte esp + 0x10] ; VA=005F2CFD
c3_at 0x1cec, 4, lea ecx, [byte esp + 4] ; VA=005F2D01
c3_at 0x1cf0, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F2D05
c3_at 0x1cf2, 5, call near 0x4a2338 ; VA=005F2D07
c3_at 0x1cf7, 4, mov eax, dword [byte esp + 4] ; VA=005F2D0C
c3_at 0x1cfb, 2, mov dword [edi], eax ; VA=005F2D10
c3_at 0x1cfd, 4, mov eax, dword [byte esp + 8] ; VA=005F2D12
c3_at 0x1d01, 3, mov dword [byte edi + 4], eax ; VA=005F2D16
c3_at 0x1d04, 4, mov eax, dword [byte esp + 0xc] ; VA=005F2D19
c3_at 0x1d08, 3, mov dword [byte edi + 8], eax ; VA=005F2D1D
c3_at 0x1d0b, 3, inc dword [esp] ; VA=005F2D20
c3_at 0x1d0e, 1, dec esi ; VA=005F2D23
c3_at 0x1d0f, 6, jne near 0x5f2c98 ; VA=005F2D24
c3_at 0x1d15, 3, mov eax, dword [byte ebp + 0xc] ; VA=005F2D2A
c3_at 0x1d18, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F2D2D
c3_at 0x1d1a, 2, jle short 0x5f2d4d ; VA=005F2D2F
c3_at 0x1d1c, 4, mov dword [byte esp + 0x1c], eax ; VA=005F2D31
c3_at 0x1d20, 4, fild dword [byte esp + 0x1c] ; VA=005F2D35
c3_at 0x1d24, 6, fdivr dword [dword 0x5f2d58] ; VA=005F2D39
c3_at 0x1d2a, 3, add esp, strict byte -4 ; VA=005F2D3F
c3_at 0x1d2d, 3, fstp dword [esp] ; VA=005F2D42
c3_at 0x1d30, 1, wait ; VA=005F2D45
c3_at 0x1d31, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F2D46
c3_at 0x1d33, 5, call near 0x4a35d4 ; VA=005F2D48
c3_at 0x1d38, 3, add esp, strict byte 0x20 ; VA=005F2D4D
c3_at 0x1d3b, 1, pop ebp ; VA=005F2D50
c3_at 0x1d3c, 1, pop edi ; VA=005F2D51
c3_at 0x1d3d, 1, pop esi ; VA=005F2D52
c3_at 0x1d3e, 1, pop ebx ; VA=005F2D53
c3_at 0x1d3f, 1, ret ; VA=005F2D54
opaque 0x1d40, 0x1f2155, 0x423
c3_at 0x2163, 7, mov byte [dword eax + 0x191], strict byte 1 ; VA=005F3178
c3_at 0x216a, 7, mov byte [dword eax + 0x1ac], strict byte 1 ; VA=005F317F
c3_at 0x2171, 10, mov dword [dword eax + 0x198], strict dword 0x3f800000 ; VA=005F3186
c3_at 0x217b, 10, mov dword [dword eax + 0x194], strict dword 0x41200000 ; VA=005F3190
c3_at 0x2185, 10, mov dword [dword eax + 0x1a0], strict dword 0x42c80000 ; VA=005F319A
c3_at 0x218f, 10, mov dword [dword eax + 0x1a4], strict dword 0x41200000 ; VA=005F31A4
c3_at 0x2199, 10, mov dword [dword eax + 0x1a8], strict dword 0x41f00000 ; VA=005F31AE
c3_at 0x21a3, 10, mov dword [dword eax + 0x19c], strict dword 0x3f800000 ; VA=005F31B8
c3_at 0x21ad, 10, mov dword [dword eax + 0x1b4], strict dword 0x3f800000 ; VA=005F31C2
c3_at 0x21b7, 10, mov dword [dword eax + 0x1b0], strict dword 0x3f800000 ; VA=005F31CC
c3_at 0x21c1, 7, mov byte [dword eax + 0x1b8], strict byte 1 ; VA=005F31D6
c3_at 0x21c8, 1, ret ; VA=005F31DD
opaque 0x21c9, 0x1f25de, 0x52
c3_at 0x221b, 1, push ebx ; VA=005F3230
c3_at 0x221c, 1, push esi ; VA=005F3231
c3_at 0x221d, 1, push edi ; VA=005F3232
c3_at 0x221e, 1, push ebp ; VA=005F3233
c3_at 0x221f, 3, add esp, strict byte -0x10 ; VA=005F3234
c3_at 0x2222, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F3237
c3_at 0x2224, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F3239
c3_at 0x2226, 5, mov eax, dword [dword 0x8fc308] ; VA=005F323B
c3_at 0x222b, 2, mov edx, dword [eax] ; VA=005F3240
c3_at 0x222d, 2, mov dword [esi], edx ; VA=005F3242
c3_at 0x222f, 3, mov edx, dword [byte eax + 4] ; VA=005F3244
c3_at 0x2232, 3, mov dword [byte esi + 4], edx ; VA=005F3247
c3_at 0x2235, 3, mov edx, dword [byte eax + 8] ; VA=005F324A
c3_at 0x2238, 3, mov dword [byte esi + 8], edx ; VA=005F324D
c3_at 0x223b, 6, mov edi, dword [dword ebx + 0x188] ; VA=005F3250
c3_at 0x2241, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=005F3256
c3_at 0x2243, 2, je short 0x5f32a5 ; VA=005F3258
c3_at 0x2245, 6, mov ebp, dword [dword edi + 0x164] ; VA=005F325A
c3_at 0x224b, 2, c3rr 0x85, ebp, ebp ; test ebp, ebp ; VA=005F3260
c3_at 0x224d, 2, jne short 0x5f3291 ; VA=005F3262
c3_at 0x224f, 3, mov eax, dword [byte edi + 0x48] ; VA=005F3264
c3_at 0x2252, 2, mov dword [esi], eax ; VA=005F3267
c3_at 0x2254, 3, mov eax, dword [byte edi + 0x4c] ; VA=005F3269
c3_at 0x2257, 3, mov dword [byte esi + 4], eax ; VA=005F326C
c3_at 0x225a, 3, mov eax, dword [byte edi + 0x50] ; VA=005F326F
c3_at 0x225d, 3, mov dword [byte esi + 8], eax ; VA=005F3272
c3_at 0x2260, 2, push dword [esi] ; VA=005F3275
c3_at 0x2262, 3, push dword [byte esi + 8] ; VA=005F3277
c3_at 0x2265, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F327A
c3_at 0x2267, 5, call near 0x7b049c ; VA=005F327C
c3_at 0x226c, 3, mov eax, dword [byte eax + 4] ; VA=005F3281
c3_at 0x226f, 3, mov eax, dword [byte eax + 0x34] ; VA=005F3284
c3_at 0x2272, 3, lea edx, [byte esi + 4] ; VA=005F3287
c3_at 0x2275, 5, call near 0x7175f0 ; VA=005F328A
c3_at 0x227a, 2, jmp short 0x5f32c1 ; VA=005F328F
c3_at 0x227c, 2, c3rr 0x8b, edx, esp ; mov edx, esp ; VA=005F3291
c3_at 0x227e, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=005F3293
c3_at 0x2280, 5, call near 0x4ca428 ; VA=005F3295
c3_at 0x2285, 2, c3rr 0x8b, eax, esp ; mov eax, esp ; VA=005F329A
c3_at 0x2287, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F329C
c3_at 0x2289, 5, call near 0x4a215c ; VA=005F329E
c3_at 0x228e, 2, jmp short 0x5f32c1 ; VA=005F32A3
c3_at 0x2290, 6, mov edi, dword [dword ebx + 0x18c] ; VA=005F32A5
c3_at 0x2296, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=005F32AB
c3_at 0x2298, 2, je short 0x5f32ce ; VA=005F32AD
c3_at 0x229a, 2, c3rr 0x8b, edx, esp ; mov edx, esp ; VA=005F32AF
c3_at 0x229c, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F32B1
c3_at 0x229e, 5, call near 0x4ca428 ; VA=005F32B3
c3_at 0x22a3, 2, c3rr 0x8b, eax, esp ; mov eax, esp ; VA=005F32B8
c3_at 0x22a5, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F32BA
c3_at 0x22a7, 5, call near 0x4a215c ; VA=005F32BC
c3_at 0x22ac, 3, fld dword [byte esi + 4] ; VA=005F32C1
c3_at 0x22af, 6, fadd dword [dword ebx + 0x19c] ; VA=005F32C4
c3_at 0x22b5, 3, fstp dword [byte esi + 4] ; VA=005F32CA
c3_at 0x22b8, 1, wait ; VA=005F32CD
c3_at 0x22b9, 3, add esp, strict byte 0x10 ; VA=005F32CE
c3_at 0x22bc, 1, pop ebp ; VA=005F32D1
c3_at 0x22bd, 1, pop edi ; VA=005F32D2
c3_at 0x22be, 1, pop esi ; VA=005F32D3
c3_at 0x22bf, 1, pop ebx ; VA=005F32D4
c3_at 0x22c0, 1, ret ; VA=005F32D5
opaque 0x22c1, 0x1f26d6, 0x2
c3_at 0x22c3, 1, push ebp ; VA=005F32D8
c3_at 0x22c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F32D9
c3_at 0x22c6, 6, add esp, strict dword 0xffffff48 ; VA=005F32DB
c3_at 0x22cc, 1, push ebx ; VA=005F32E1
c3_at 0x22cd, 1, push esi ; VA=005F32E2
c3_at 0x22ce, 1, push edi ; VA=005F32E3
c3_at 0x22cf, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F32E4
c3_at 0x22d1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F32E6
c3_at 0x22d3, 7, mov byte [dword ebx + 0x190], strict byte 0 ; VA=005F32E8
c3_at 0x22da, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F32EF
c3_at 0x22dc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F32F1
c3_at 0x22de, 2, mov ecx, dword [eax] ; VA=005F32F3
c3_at 0x22e0, 3, call dword [byte ecx + 0x38] ; VA=005F32F5
c3_at 0x22e3, 7, cmp byte [dword ebx + 0x1b8], strict byte 0 ; VA=005F32F8
c3_at 0x22ea, 6, je near 0x5f3867 ; VA=005F32FF
c3_at 0x22f0, 7, cmp dword [dword ebx + 0x188], strict byte 0 ; VA=005F3305
c3_at 0x22f7, 2, jne short 0x5f331b ; VA=005F330C
c3_at 0x22f9, 7, cmp dword [dword ebx + 0x18c], strict byte 0 ; VA=005F330E
c3_at 0x2300, 6, je near 0x5f3867 ; VA=005F3315
c3_at 0x2306, 2, push strict byte 0 ; VA=005F331B
c3_at 0x2308, 6, lea edx, [dword ebp - 0xa4] ; VA=005F331D
c3_at 0x230e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F3323
c3_at 0x2310, 5, call near 0x5f3230 ; VA=005F3325
c3_at 0x2315, 6, lea edx, [dword ebp - 0xa4] ; VA=005F332A
c3_at 0x231b, 3, lea eax, [byte ebp - 0x48] ; VA=005F3330
c3_at 0x231e, 5, call near 0x4a227c ; VA=005F3333
c3_at 0x2323, 3, lea edx, [byte esi + 8] ; VA=005F3338
c3_at 0x2326, 3, lea eax, [byte ebp - 0x48] ; VA=005F333B
c3_at 0x2329, 5, call near 0x4a3930 ; VA=005F333E
c3_at 0x232e, 6, fstp dword [dword ebx + 0x1bc] ; VA=005F3343
c3_at 0x2334, 1, wait ; VA=005F3349
c3_at 0x2335, 6, fld dword [dword ebx + 0x1bc] ; VA=005F334A
c3_at 0x233b, 6, fcomp dword [dword ebx + 0x198] ; VA=005F3350
c3_at 0x2341, 2, fnstsw ax ; VA=005F3356
c3_at 0x2343, 1, sahf ; VA=005F3358
c3_at 0x2344, 6, jb near 0x5f3867 ; VA=005F3359
c3_at 0x234a, 6, fld dword [dword ebx + 0x1bc] ; VA=005F335F
c3_at 0x2350, 6, fcomp dword [dword ebx + 0x1a0] ; VA=005F3365
c3_at 0x2356, 2, fnstsw ax ; VA=005F336B
c3_at 0x2358, 1, sahf ; VA=005F336D
c3_at 0x2359, 6, ja near 0x5f3867 ; VA=005F336E
c3_at 0x235f, 6, fld dword [dword ebx + 0x1bc] ; VA=005F3374
c3_at 0x2365, 6, fcomp dword [dword ebx + 0x194] ; VA=005F337A
c3_at 0x236b, 2, fnstsw ax ; VA=005F3380
c3_at 0x236d, 1, sahf ; VA=005F3382
c3_at 0x236e, 2, jb short 0x5f3393 ; VA=005F3383
c3_at 0x2370, 5, push strict dword 0x3f800000 ; VA=005F3385
c3_at 0x2375, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F338A
c3_at 0x2377, 5, call near 0x869174 ; VA=005F338C
c3_at 0x237c, 2, jmp short 0x5f33c1 ; VA=005F3391
c3_at 0x237e, 6, fld dword [dword ebx + 0x194] ; VA=005F3393
c3_at 0x2384, 6, fsub dword [dword ebx + 0x1bc] ; VA=005F3399
c3_at 0x238a, 6, fld dword [dword ebx + 0x194] ; VA=005F339F
c3_at 0x2390, 6, fsub dword [dword ebx + 0x198] ; VA=005F33A5
c3_at 0x2396, 2, fdivp st1 ; VA=005F33AB
c3_at 0x2398, 6, fsubr dword [dword 0x5f3870] ; VA=005F33AD
c3_at 0x239e, 3, add esp, strict byte -4 ; VA=005F33B3
c3_at 0x23a1, 3, fstp dword [esp] ; VA=005F33B6
c3_at 0x23a4, 1, wait ; VA=005F33B9
c3_at 0x23a5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F33BA
c3_at 0x23a7, 5, call near 0x869174 ; VA=005F33BC
c3_at 0x23ac, 6, fld dword [dword ebx + 0x1b4] ; VA=005F33C1
c3_at 0x23b2, 6, fcomp dword [dword 0x5f3874] ; VA=005F33C7
c3_at 0x23b8, 2, fnstsw ax ; VA=005F33CD
c3_at 0x23ba, 1, sahf ; VA=005F33CF
c3_at 0x23bb, 6, jbe near 0x5f345e ; VA=005F33D0
c3_at 0x23c1, 6, fld dword [dword ebx + 0x1b4] ; VA=005F33D6
c3_at 0x23c7, 6, fcomp dword [dword ebx + 0x1b0] ; VA=005F33DC
c3_at 0x23cd, 2, fnstsw ax ; VA=005F33E2
c3_at 0x23cf, 1, sahf ; VA=005F33E4
c3_at 0x23d0, 2, jae short 0x5f345e ; VA=005F33E5
c3_at 0x23d2, 6, fld dword [dword ebx + 0x1a8] ; VA=005F33E7
c3_at 0x23d8, 6, fsub dword [dword ebx + 0x1a4] ; VA=005F33ED
c3_at 0x23de, 3, fstp dword [byte ebp - 0x38] ; VA=005F33F3
c3_at 0x23e1, 1, wait ; VA=005F33F6
c3_at 0x23e2, 3, fld dword [byte ebp - 0x38] ; VA=005F33F7
c3_at 0x23e5, 6, fcomp dword [dword 0x5f3874] ; VA=005F33FA
c3_at 0x23eb, 2, fnstsw ax ; VA=005F3400
c3_at 0x23ed, 1, sahf ; VA=005F3402
c3_at 0x23ee, 2, jbe short 0x5f3450 ; VA=005F3403
c3_at 0x23f0, 6, push dword [dword ebx + 0x1b4] ; VA=005F3405
c3_at 0x23f6, 6, push dword [dword ebx + 0x1b0] ; VA=005F340B
c3_at 0x23fc, 6, fld dword [dword ebx + 0x1bc] ; VA=005F3411
c3_at 0x2402, 6, fsub dword [dword ebx + 0x1a4] ; VA=005F3417
c3_at 0x2408, 3, fsubr dword [byte ebp - 0x38] ; VA=005F341D
c3_at 0x240b, 3, fdiv dword [byte ebp - 0x38] ; VA=005F3420
c3_at 0x240e, 3, add esp, strict byte -4 ; VA=005F3423
c3_at 0x2411, 3, fstp dword [esp] ; VA=005F3426
c3_at 0x2414, 1, wait ; VA=005F3429
c3_at 0x2415, 5, call near 0x4a2b6c ; VA=005F342A
c3_at 0x241a, 3, add esp, strict byte -4 ; VA=005F342F
c3_at 0x241d, 3, fstp dword [esp] ; VA=005F3432
c3_at 0x2420, 1, wait ; VA=005F3435
c3_at 0x2421, 6, push dword [dword ebx + 0x1b4] ; VA=005F3436
c3_at 0x2427, 6, push dword [dword ebx + 0x1b0] ; VA=005F343C
c3_at 0x242d, 5, call near 0x4a6e64 ; VA=005F3442
c3_at 0x2432, 3, mov eax, dword [byte ebx + 0x50] ; VA=005F3447
c3_at 0x2435, 3, fstp dword [byte eax + 0x1c] ; VA=005F344A
c3_at 0x2438, 1, wait ; VA=005F344D
c3_at 0x2439, 2, jmp short 0x5f3468 ; VA=005F344E
c3_at 0x243b, 3, mov eax, dword [byte ebx + 0x50] ; VA=005F3450
c3_at 0x243e, 6, mov edx, dword [dword ebx + 0x1b0] ; VA=005F3453
c3_at 0x2444, 3, mov dword [byte eax + 0x1c], edx ; VA=005F3459
c3_at 0x2447, 2, jmp short 0x5f3468 ; VA=005F345C
c3_at 0x2449, 3, mov eax, dword [byte ebx + 0x50] ; VA=005F345E
c3_at 0x244c, 7, mov dword [byte eax + 0x1c], strict dword 0x3f800000 ; VA=005F3461
c3_at 0x2453, 3, mov eax, dword [byte ebx + 0x50] ; VA=005F3468
c3_at 0x2456, 3, mov edx, dword [byte eax + 0x1c] ; VA=005F346B
c3_at 0x2459, 3, mov dword [byte eax + 0x20], edx ; VA=005F346E
c3_at 0x245c, 3, lea edx, [byte ebp - 0x48] ; VA=005F3471
c3_at 0x245f, 6, lea eax, [dword esi + 0x90] ; VA=005F3474
c3_at 0x2465, 5, call near 0x4a5884 ; VA=005F347A
c3_at 0x246a, 6, fcomp dword [dword 0x5f3874] ; VA=005F347F
c3_at 0x2470, 2, fnstsw ax ; VA=005F3485
c3_at 0x2472, 1, sahf ; VA=005F3487
c3_at 0x2473, 2, jbe short 0x5f34f2 ; VA=005F3488
c3_at 0x2475, 3, lea edx, [byte ebp - 0x48] ; VA=005F348A
c3_at 0x2478, 6, lea eax, [dword esi + 0xb0] ; VA=005F348D
c3_at 0x247e, 5, call near 0x4a5884 ; VA=005F3493
c3_at 0x2483, 6, fcomp dword [dword 0x5f3874] ; VA=005F3498
c3_at 0x2489, 2, fnstsw ax ; VA=005F349E
c3_at 0x248b, 1, sahf ; VA=005F34A0
c3_at 0x248c, 2, jbe short 0x5f34f2 ; VA=005F34A1
c3_at 0x248e, 3, lea edx, [byte ebp - 0x48] ; VA=005F34A3
c3_at 0x2491, 6, lea eax, [dword esi + 0xa0] ; VA=005F34A6
c3_at 0x2497, 5, call near 0x4a5884 ; VA=005F34AC
c3_at 0x249c, 6, fcomp dword [dword 0x5f3874] ; VA=005F34B1
c3_at 0x24a2, 2, fnstsw ax ; VA=005F34B7
c3_at 0x24a4, 1, sahf ; VA=005F34B9
c3_at 0x24a5, 2, jbe short 0x5f34f2 ; VA=005F34BA
c3_at 0x24a7, 3, lea edx, [byte ebp - 0x48] ; VA=005F34BC
c3_at 0x24aa, 6, lea eax, [dword esi + 0xc0] ; VA=005F34BF
c3_at 0x24b0, 5, call near 0x4a5884 ; VA=005F34C5
c3_at 0x24b5, 6, fcomp dword [dword 0x5f3874] ; VA=005F34CA
c3_at 0x24bb, 2, fnstsw ax ; VA=005F34D0
c3_at 0x24bd, 1, sahf ; VA=005F34D2
c3_at 0x24be, 2, jbe short 0x5f34f2 ; VA=005F34D3
c3_at 0x24c0, 3, lea edx, [byte ebp - 0x48] ; VA=005F34D5
c3_at 0x24c3, 6, lea eax, [dword esi + 0xd0] ; VA=005F34D8
c3_at 0x24c9, 5, call near 0x4a5884 ; VA=005F34DE
c3_at 0x24ce, 6, fcomp dword [dword 0x5f3874] ; VA=005F34E3
c3_at 0x24d4, 2, fnstsw ax ; VA=005F34E9
c3_at 0x24d6, 1, sahf ; VA=005F34EB
c3_at 0x24d7, 6, ja near 0x5f37da ; VA=005F34EC
c3_at 0x24dd, 7, cmp byte [dword ebx + 0x191], strict byte 0 ; VA=005F34F2
c3_at 0x24e4, 6, je near 0x5f3867 ; VA=005F34F9
c3_at 0x24ea, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F34FF
c3_at 0x24ec, 3, mov dword [byte ebp - 4], eax ; VA=005F3501
c3_at 0x24ef, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F3504
c3_at 0x24f1, 3, mov dword [byte ebp - 0x24], eax ; VA=005F3506
c3_at 0x24f4, 6, lea eax, [dword ebp - 0x98] ; VA=005F3509
c3_at 0x24fa, 1, push eax ; VA=005F350F
c3_at 0x24fb, 6, lea ecx, [dword esi + 0xa0] ; VA=005F3510
c3_at 0x2501, 6, lea edx, [dword esi + 0x90] ; VA=005F3516
c3_at 0x2507, 6, lea eax, [dword esi + 0xe0] ; VA=005F351C
c3_at 0x250d, 5, call near 0x4a7a08 ; VA=005F3522
c3_at 0x2512, 6, lea eax, [dword ebp - 0x88] ; VA=005F3527
c3_at 0x2518, 1, push eax ; VA=005F352D
c3_at 0x2519, 6, lea ecx, [dword esi + 0xa0] ; VA=005F352E
c3_at 0x251f, 6, lea edx, [dword esi + 0xb0] ; VA=005F3534
c3_at 0x2525, 6, lea eax, [dword esi + 0xe0] ; VA=005F353A
c3_at 0x252b, 5, call near 0x4a7a08 ; VA=005F3540
c3_at 0x2530, 3, lea eax, [byte ebp - 0x78] ; VA=005F3545
c3_at 0x2533, 1, push eax ; VA=005F3548
c3_at 0x2534, 6, lea ecx, [dword esi + 0xc0] ; VA=005F3549
c3_at 0x253a, 6, lea edx, [dword esi + 0xb0] ; VA=005F354F
c3_at 0x2540, 6, lea eax, [dword esi + 0xe0] ; VA=005F3555
c3_at 0x2546, 5, call near 0x4a7a08 ; VA=005F355B
c3_at 0x254b, 3, lea eax, [byte ebp - 0x68] ; VA=005F3560
c3_at 0x254e, 1, push eax ; VA=005F3563
c3_at 0x254f, 6, lea ecx, [dword esi + 0xc0] ; VA=005F3564
c3_at 0x2555, 6, lea edx, [dword esi + 0x90] ; VA=005F356A
c3_at 0x255b, 6, lea eax, [dword esi + 0xe0] ; VA=005F3570
c3_at 0x2561, 5, call near 0x4a7a08 ; VA=005F3576
c3_at 0x2566, 6, fld dword [dword ebp - 0x98] ; VA=005F357B
c3_at 0x256c, 6, fadd dword [dword ebp - 0x88] ; VA=005F3581
c3_at 0x2572, 3, fadd dword [byte ebp - 0x78] ; VA=005F3587
c3_at 0x2575, 3, fadd dword [byte ebp - 0x68] ; VA=005F358A
c3_at 0x2578, 6, fdiv dword [dword 0x5f3878] ; VA=005F358D
c3_at 0x257e, 3, fstp dword [byte ebp - 0x10] ; VA=005F3593
c3_at 0x2581, 1, wait ; VA=005F3596
c3_at 0x2582, 6, fld dword [dword ebp - 0x94] ; VA=005F3597
c3_at 0x2588, 6, fadd dword [dword ebp - 0x84] ; VA=005F359D
c3_at 0x258e, 3, fadd dword [byte ebp - 0x74] ; VA=005F35A3
c3_at 0x2591, 3, fadd dword [byte ebp - 0x64] ; VA=005F35A6
c3_at 0x2594, 6, fdiv dword [dword 0x5f3878] ; VA=005F35A9
c3_at 0x259a, 3, fstp dword [byte ebp - 0xc] ; VA=005F35AF
c3_at 0x259d, 1, wait ; VA=005F35B2
c3_at 0x259e, 6, fld dword [dword ebp - 0x90] ; VA=005F35B3
c3_at 0x25a4, 3, fadd dword [byte ebp - 0x80] ; VA=005F35B9
c3_at 0x25a7, 3, fadd dword [byte ebp - 0x70] ; VA=005F35BC
c3_at 0x25aa, 3, fadd dword [byte ebp - 0x60] ; VA=005F35BF
c3_at 0x25ad, 6, fdiv dword [dword 0x5f3878] ; VA=005F35C2
c3_at 0x25b3, 3, fstp dword [byte ebp - 8] ; VA=005F35C8
c3_at 0x25b6, 1, wait ; VA=005F35CB
c3_at 0x25b7, 7, mov dword [byte ebp - 0x34], strict dword 0x7f7fc99e ; VA=005F35CC
c3_at 0x25be, 1, push esi ; VA=005F35D3
c3_at 0x25bf, 3, lea esi, [byte ebp - 0x48] ; VA=005F35D4
c3_at 0x25c2, 3, lea edi, [byte ebp - 0x58] ; VA=005F35D7
c3_at 0x25c5, 1, db 0xa5 ; VA=005F35DA OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x25c6, 1, db 0xa5 ; VA=005F35DB OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x25c7, 1, db 0xa5 ; VA=005F35DC OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x25c8, 1, db 0xa5 ; VA=005F35DD OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x25c9, 1, pop esi ; VA=005F35DE
c3_at 0x25ca, 3, lea ecx, [byte ebp - 0x20] ; VA=005F35DF
c3_at 0x25cd, 3, lea edx, [byte ebp - 0x48] ; VA=005F35E2
c3_at 0x25d0, 3, lea eax, [byte ebp - 0x10] ; VA=005F35E5
c3_at 0x25d3, 5, call near 0x5104c0 ; VA=005F35E8
c3_at 0x25d8, 3, lea eax, [byte ebp - 0x30] ; VA=005F35ED
c3_at 0x25db, 1, push eax ; VA=005F35F0
c3_at 0x25dc, 6, lea ecx, [dword esi + 0x90] ; VA=005F35F1
c3_at 0x25e2, 3, lea edx, [byte ebp - 0x20] ; VA=005F35F7
c3_at 0x25e5, 3, lea eax, [byte ebp - 0x10] ; VA=005F35FA
c3_at 0x25e8, 5, call near 0x4a7be0 ; VA=005F35FD
c3_at 0x25ed, 1, dec eax ; VA=005F3602
c3_at 0x25ee, 2, jne short 0x5f3664 ; VA=005F3603
c3_at 0x25f0, 6, lea ecx, [dword ebp - 0xa4] ; VA=005F3605
c3_at 0x25f6, 3, lea edx, [byte ebp - 0x30] ; VA=005F360B
c3_at 0x25f9, 3, lea eax, [byte ebp - 0x10] ; VA=005F360E
c3_at 0x25fc, 5, call near 0x510528 ; VA=005F3611
c3_at 0x2601, 6, lea edx, [dword ebp - 0xa4] ; VA=005F3616
c3_at 0x2607, 3, lea eax, [byte ebp - 0x20] ; VA=005F361C
c3_at 0x260a, 5, call near 0x4a3528 ; VA=005F361F
c3_at 0x260f, 6, db 0xdb,0x2d,0x7c,0x38,0x5f,0x00 ; VA=005F3624 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x2615, 2, fcompp ; VA=005F362A
c3_at 0x2617, 2, fnstsw ax ; VA=005F362C
c3_at 0x2619, 1, sahf ; VA=005F362E
c3_at 0x261a, 2, jae short 0x5f3664 ; VA=005F362F
c3_at 0x261c, 3, lea edx, [byte ebp - 0x30] ; VA=005F3631
c3_at 0x261f, 3, lea eax, [byte ebp - 0x10] ; VA=005F3634
c3_at 0x2622, 5, call near 0x4a3910 ; VA=005F3637
c3_at 0x2627, 3, fstp dword [byte ebp - 0x38] ; VA=005F363C
c3_at 0x262a, 1, wait ; VA=005F363F
c3_at 0x262b, 3, fld dword [byte ebp - 0x34] ; VA=005F3640
c3_at 0x262e, 3, fcomp dword [byte ebp - 0x38] ; VA=005F3643
c3_at 0x2631, 2, fnstsw ax ; VA=005F3646
c3_at 0x2633, 1, sahf ; VA=005F3648
c3_at 0x2634, 2, jbe short 0x5f3664 ; VA=005F3649
c3_at 0x2636, 7, mov byte [dword ebx + 0x190], strict byte 2 ; VA=005F364B
c3_at 0x263d, 1, push esi ; VA=005F3652
c3_at 0x263e, 3, lea esi, [byte ebp - 0x30] ; VA=005F3653
c3_at 0x2641, 3, lea edi, [byte ebp - 0x58] ; VA=005F3656
c3_at 0x2644, 1, db 0xa5 ; VA=005F3659 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x2645, 1, db 0xa5 ; VA=005F365A OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x2646, 1, db 0xa5 ; VA=005F365B OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x2647, 1, db 0xa5 ; VA=005F365C OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x2648, 1, pop esi ; VA=005F365D
c3_at 0x2649, 3, mov eax, dword [byte ebp - 0x38] ; VA=005F365E
c3_at 0x264c, 3, mov dword [byte ebp - 0x34], eax ; VA=005F3661
c3_at 0x264f, 3, lea eax, [byte ebp - 0x30] ; VA=005F3664
c3_at 0x2652, 1, push eax ; VA=005F3667
c3_at 0x2653, 6, lea ecx, [dword esi + 0xa0] ; VA=005F3668
c3_at 0x2659, 3, lea edx, [byte ebp - 0x20] ; VA=005F366E
c3_at 0x265c, 3, lea eax, [byte ebp - 0x10] ; VA=005F3671
c3_at 0x265f, 5, call near 0x4a7be0 ; VA=005F3674
c3_at 0x2664, 1, dec eax ; VA=005F3679
c3_at 0x2665, 2, jne short 0x5f36db ; VA=005F367A
c3_at 0x2667, 6, lea ecx, [dword ebp - 0xa4] ; VA=005F367C
c3_at 0x266d, 3, lea edx, [byte ebp - 0x30] ; VA=005F3682
c3_at 0x2670, 3, lea eax, [byte ebp - 0x10] ; VA=005F3685
c3_at 0x2673, 5, call near 0x510528 ; VA=005F3688
c3_at 0x2678, 6, lea edx, [dword ebp - 0xa4] ; VA=005F368D
c3_at 0x267e, 3, lea eax, [byte ebp - 0x20] ; VA=005F3693
c3_at 0x2681, 5, call near 0x4a3528 ; VA=005F3696
c3_at 0x2686, 6, db 0xdb,0x2d,0x7c,0x38,0x5f,0x00 ; VA=005F369B OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x268c, 2, fcompp ; VA=005F36A1
c3_at 0x268e, 2, fnstsw ax ; VA=005F36A3
c3_at 0x2690, 1, sahf ; VA=005F36A5
c3_at 0x2691, 2, jae short 0x5f36db ; VA=005F36A6
c3_at 0x2693, 3, lea edx, [byte ebp - 0x30] ; VA=005F36A8
c3_at 0x2696, 3, lea eax, [byte ebp - 0x10] ; VA=005F36AB
c3_at 0x2699, 5, call near 0x4a3910 ; VA=005F36AE
c3_at 0x269e, 3, fstp dword [byte ebp - 0x38] ; VA=005F36B3
c3_at 0x26a1, 1, wait ; VA=005F36B6
c3_at 0x26a2, 3, fld dword [byte ebp - 0x34] ; VA=005F36B7
c3_at 0x26a5, 3, fcomp dword [byte ebp - 0x38] ; VA=005F36BA
c3_at 0x26a8, 2, fnstsw ax ; VA=005F36BD
c3_at 0x26aa, 1, sahf ; VA=005F36BF
c3_at 0x26ab, 2, jbe short 0x5f36db ; VA=005F36C0
c3_at 0x26ad, 7, mov byte [dword ebx + 0x190], strict byte 3 ; VA=005F36C2
c3_at 0x26b4, 1, push esi ; VA=005F36C9
c3_at 0x26b5, 3, lea esi, [byte ebp - 0x30] ; VA=005F36CA
c3_at 0x26b8, 3, lea edi, [byte ebp - 0x58] ; VA=005F36CD
c3_at 0x26bb, 1, db 0xa5 ; VA=005F36D0 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x26bc, 1, db 0xa5 ; VA=005F36D1 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x26bd, 1, db 0xa5 ; VA=005F36D2 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x26be, 1, db 0xa5 ; VA=005F36D3 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x26bf, 1, pop esi ; VA=005F36D4
c3_at 0x26c0, 3, mov eax, dword [byte ebp - 0x38] ; VA=005F36D5
c3_at 0x26c3, 3, mov dword [byte ebp - 0x34], eax ; VA=005F36D8
c3_at 0x26c6, 3, lea eax, [byte ebp - 0x30] ; VA=005F36DB
c3_at 0x26c9, 1, push eax ; VA=005F36DE
c3_at 0x26ca, 6, lea ecx, [dword esi + 0xb0] ; VA=005F36DF
c3_at 0x26d0, 3, lea edx, [byte ebp - 0x20] ; VA=005F36E5
c3_at 0x26d3, 3, lea eax, [byte ebp - 0x10] ; VA=005F36E8
c3_at 0x26d6, 5, call near 0x4a7be0 ; VA=005F36EB
c3_at 0x26db, 1, dec eax ; VA=005F36F0
c3_at 0x26dc, 2, jne short 0x5f3752 ; VA=005F36F1
c3_at 0x26de, 6, lea ecx, [dword ebp - 0xa4] ; VA=005F36F3
c3_at 0x26e4, 3, lea edx, [byte ebp - 0x30] ; VA=005F36F9
c3_at 0x26e7, 3, lea eax, [byte ebp - 0x10] ; VA=005F36FC
c3_at 0x26ea, 5, call near 0x510528 ; VA=005F36FF
c3_at 0x26ef, 6, lea edx, [dword ebp - 0xa4] ; VA=005F3704
c3_at 0x26f5, 3, lea eax, [byte ebp - 0x20] ; VA=005F370A
c3_at 0x26f8, 5, call near 0x4a3528 ; VA=005F370D
c3_at 0x26fd, 6, db 0xdb,0x2d,0x7c,0x38,0x5f,0x00 ; VA=005F3712 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x2703, 2, fcompp ; VA=005F3718
c3_at 0x2705, 2, fnstsw ax ; VA=005F371A
c3_at 0x2707, 1, sahf ; VA=005F371C
c3_at 0x2708, 2, jae short 0x5f3752 ; VA=005F371D
c3_at 0x270a, 3, lea edx, [byte ebp - 0x30] ; VA=005F371F
c3_at 0x270d, 3, lea eax, [byte ebp - 0x10] ; VA=005F3722
c3_at 0x2710, 5, call near 0x4a3910 ; VA=005F3725
c3_at 0x2715, 3, fstp dword [byte ebp - 0x38] ; VA=005F372A
c3_at 0x2718, 1, wait ; VA=005F372D
c3_at 0x2719, 3, fld dword [byte ebp - 0x34] ; VA=005F372E
c3_at 0x271c, 3, fcomp dword [byte ebp - 0x38] ; VA=005F3731
c3_at 0x271f, 2, fnstsw ax ; VA=005F3734
c3_at 0x2721, 1, sahf ; VA=005F3736
c3_at 0x2722, 2, jbe short 0x5f3752 ; VA=005F3737
c3_at 0x2724, 7, mov byte [dword ebx + 0x190], strict byte 4 ; VA=005F3739
c3_at 0x272b, 1, push esi ; VA=005F3740
c3_at 0x272c, 3, lea esi, [byte ebp - 0x30] ; VA=005F3741
c3_at 0x272f, 3, lea edi, [byte ebp - 0x58] ; VA=005F3744
c3_at 0x2732, 1, db 0xa5 ; VA=005F3747 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x2733, 1, db 0xa5 ; VA=005F3748 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x2734, 1, db 0xa5 ; VA=005F3749 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x2735, 1, db 0xa5 ; VA=005F374A OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x2736, 1, pop esi ; VA=005F374B
c3_at 0x2737, 3, mov eax, dword [byte ebp - 0x38] ; VA=005F374C
c3_at 0x273a, 3, mov dword [byte ebp - 0x34], eax ; VA=005F374F
c3_at 0x273d, 3, lea eax, [byte ebp - 0x30] ; VA=005F3752
c3_at 0x2740, 1, push eax ; VA=005F3755
c3_at 0x2741, 6, lea ecx, [dword esi + 0xc0] ; VA=005F3756
c3_at 0x2747, 3, lea edx, [byte ebp - 0x20] ; VA=005F375C
c3_at 0x274a, 3, lea eax, [byte ebp - 0x10] ; VA=005F375F
c3_at 0x274d, 5, call near 0x4a7be0 ; VA=005F3762
c3_at 0x2752, 1, dec eax ; VA=005F3767
c3_at 0x2753, 2, jne short 0x5f37c1 ; VA=005F3768
c3_at 0x2755, 6, lea ecx, [dword ebp - 0xa4] ; VA=005F376A
c3_at 0x275b, 3, lea edx, [byte ebp - 0x30] ; VA=005F3770
c3_at 0x275e, 3, lea eax, [byte ebp - 0x10] ; VA=005F3773
c3_at 0x2761, 5, call near 0x510528 ; VA=005F3776
c3_at 0x2766, 6, lea edx, [dword ebp - 0xa4] ; VA=005F377B
c3_at 0x276c, 3, lea eax, [byte ebp - 0x20] ; VA=005F3781
c3_at 0x276f, 5, call near 0x4a3528 ; VA=005F3784
c3_at 0x2774, 6, db 0xdb,0x2d,0x7c,0x38,0x5f,0x00 ; VA=005F3789 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x277a, 2, fcompp ; VA=005F378F
c3_at 0x277c, 2, fnstsw ax ; VA=005F3791
c3_at 0x277e, 1, sahf ; VA=005F3793
c3_at 0x277f, 2, jae short 0x5f37c1 ; VA=005F3794
c3_at 0x2781, 3, lea edx, [byte ebp - 0x30] ; VA=005F3796
c3_at 0x2784, 3, lea eax, [byte ebp - 0x10] ; VA=005F3799
c3_at 0x2787, 5, call near 0x4a3910 ; VA=005F379C
c3_at 0x278c, 3, fstp dword [byte ebp - 0x38] ; VA=005F37A1
c3_at 0x278f, 1, wait ; VA=005F37A4
c3_at 0x2790, 3, fld dword [byte ebp - 0x34] ; VA=005F37A5
c3_at 0x2793, 3, fcomp dword [byte ebp - 0x38] ; VA=005F37A8
c3_at 0x2796, 2, fnstsw ax ; VA=005F37AB
c3_at 0x2798, 1, sahf ; VA=005F37AD
c3_at 0x2799, 2, jbe short 0x5f37c1 ; VA=005F37AE
c3_at 0x279b, 7, mov byte [dword ebx + 0x190], strict byte 5 ; VA=005F37B0
c3_at 0x27a2, 3, lea esi, [byte ebp - 0x30] ; VA=005F37B7
c3_at 0x27a5, 3, lea edi, [byte ebp - 0x58] ; VA=005F37BA
c3_at 0x27a8, 1, db 0xa5 ; VA=005F37BD OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x27a9, 1, db 0xa5 ; VA=005F37BE OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x27aa, 1, db 0xa5 ; VA=005F37BF OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x27ab, 1, db 0xa5 ; VA=005F37C0 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x27ac, 7, cmp byte [dword ebx + 0x190], strict byte 0 ; VA=005F37C1
c3_at 0x27b3, 6, je near 0x5f3867 ; VA=005F37C8
c3_at 0x27b9, 3, lea esi, [byte ebp - 0x58] ; VA=005F37CE
c3_at 0x27bc, 3, lea edi, [byte ebp - 0x48] ; VA=005F37D1
c3_at 0x27bf, 1, db 0xa5 ; VA=005F37D4 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x27c0, 1, db 0xa5 ; VA=005F37D5 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x27c1, 1, db 0xa5 ; VA=005F37D6 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x27c2, 1, db 0xa5 ; VA=005F37D7 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x27c3, 2, jmp short 0x5f3803 ; VA=005F37D8
c3_at 0x27c5, 7, cmp byte [dword ebx + 0x191], strict byte 0 ; VA=005F37DA
c3_at 0x27cc, 2, jne short 0x5f37fc ; VA=005F37E1
c3_at 0x27ce, 3, lea edx, [byte ebp - 0x48] ; VA=005F37E3
c3_at 0x27d1, 6, lea eax, [dword esi + 0xe0] ; VA=005F37E6
c3_at 0x27d7, 5, call near 0x4a5884 ; VA=005F37EC
c3_at 0x27dc, 6, fcomp dword [dword 0x5f3874] ; VA=005F37F1
c3_at 0x27e2, 2, fnstsw ax ; VA=005F37F7
c3_at 0x27e4, 1, sahf ; VA=005F37F9
c3_at 0x27e5, 2, jbe short 0x5f3867 ; VA=005F37FA
c3_at 0x27e7, 7, mov byte [dword ebx + 0x190], strict byte 1 ; VA=005F37FC
c3_at 0x27ee, 6, lea ecx, [dword ebp - 0xb4] ; VA=005F3803
c3_at 0x27f4, 3, lea edx, [byte ebp - 0x48] ; VA=005F3809
c3_at 0x27f7, 3, mov eax, dword [byte ebx + 0x5c] ; VA=005F380C
c3_at 0x27fa, 3, mov eax, dword [byte eax + 0x50] ; VA=005F380F
c3_at 0x27fd, 5, call near 0x4d1e9c ; VA=005F3812
c3_at 0x2802, 6, lea esi, [dword ebp - 0xb4] ; VA=005F3817
c3_at 0x2808, 3, lea edi, [byte ebp - 0x48] ; VA=005F381D
c3_at 0x280b, 1, db 0xa5 ; VA=005F3820 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x280c, 1, db 0xa5 ; VA=005F3821 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x280d, 1, db 0xa5 ; VA=005F3822 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x280e, 1, db 0xa5 ; VA=005F3823 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x280f, 3, push dword [byte ebp - 0x48] ; VA=005F3824
c3_at 0x2812, 5, call near 0x4a6a5c ; VA=005F3827
c3_at 0x2817, 6, mov dword [dword ebx + 0xb8], eax ; VA=005F382C
c3_at 0x281d, 3, mov eax, dword [byte ebx + 0x5c] ; VA=005F3832
c3_at 0x2820, 3, mov eax, dword [byte eax + 0x50] ; VA=005F3835
c3_at 0x2823, 5, call near 0x4d1868 ; VA=005F3838
c3_at 0x2828, 6, mov dword [dword ebp - 0xb8], eax ; VA=005F383D
c3_at 0x282e, 6, fild dword [dword ebp - 0xb8] ; VA=005F3843
c3_at 0x2834, 3, fsub dword [byte ebp - 0x44] ; VA=005F3849
c3_at 0x2837, 3, add esp, strict byte -4 ; VA=005F384C
c3_at 0x283a, 3, fstp dword [esp] ; VA=005F384F
c3_at 0x283d, 1, wait ; VA=005F3852
c3_at 0x283e, 5, call near 0x4a6a5c ; VA=005F3853
c3_at 0x2843, 6, mov dword [dword ebx + 0xbc], eax ; VA=005F3858
c3_at 0x2849, 2, mov dl, strict byte 1 ; VA=005F385E
c3_at 0x284b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F3860
c3_at 0x284d, 2, mov ecx, dword [eax] ; VA=005F3862
c3_at 0x284f, 3, call dword [byte ecx + 0x38] ; VA=005F3864
c3_at 0x2852, 1, pop edi ; VA=005F3867
c3_at 0x2853, 1, pop esi ; VA=005F3868
c3_at 0x2854, 1, pop ebx ; VA=005F3869
c3_at 0x2855, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005F386A
c3_at 0x2857, 1, pop ebp ; VA=005F386C
c3_at 0x2858, 1, ret ; VA=005F386D
opaque 0x2859, 0x1f2c6e, 0xae
c3_at 0x2907, 1, push ebx ; VA=005F391C
c3_at 0x2908, 1, push esi ; VA=005F391D
c3_at 0x2909, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F391E
c3_at 0x290b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F3920
c3_at 0x290d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F3922
c3_at 0x290f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F3924
c3_at 0x2911, 5, call near 0x5f3b58 ; VA=005F3926
c3_at 0x2916, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F392B
c3_at 0x2918, 6, jne near 0x5f39d4 ; VA=005F392D
c3_at 0x291e, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F3933
c3_at 0x2920, 6, je near 0x5f39d4 ; VA=005F3935
c3_at 0x2926, 6, mov edx, dword [dword 0x5f2d94] ; VA=005F393B
c3_at 0x292c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F3941
c3_at 0x292e, 2, mov ecx, dword [eax] ; VA=005F3943
c3_at 0x2930, 3, call dword [byte ecx + 0x6c] ; VA=005F3945
c3_at 0x2933, 6, mov dword [dword eax + 0x98], ebx ; VA=005F3948
c3_at 0x2939, 6, mov dword [dword eax + 0x188], esi ; VA=005F394E
c3_at 0x293f, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F3954
c3_at 0x2941, 6, mov dword [dword eax + 0x18c], edx ; VA=005F3956
c3_at 0x2947, 6, mov dl, byte [dword ebx + 0x188] ; VA=005F395C
c3_at 0x294d, 6, mov byte [dword eax + 0x191], dl ; VA=005F3962
c3_at 0x2953, 6, mov dl, byte [dword ebx + 0x1a4] ; VA=005F3968
c3_at 0x2959, 6, mov byte [dword eax + 0x1ac], dl ; VA=005F396E
c3_at 0x295f, 6, mov edx, dword [dword ebx + 0x194] ; VA=005F3974
c3_at 0x2965, 6, mov dword [dword eax + 0x19c], edx ; VA=005F397A
c3_at 0x296b, 6, mov edx, dword [dword ebx + 0x190] ; VA=005F3980
c3_at 0x2971, 6, mov dword [dword eax + 0x198], edx ; VA=005F3986
c3_at 0x2977, 6, mov edx, dword [dword ebx + 0x18c] ; VA=005F398C
c3_at 0x297d, 6, mov dword [dword eax + 0x194], edx ; VA=005F3992
c3_at 0x2983, 6, mov edx, dword [dword ebx + 0x198] ; VA=005F3998
c3_at 0x2989, 6, mov dword [dword eax + 0x1a0], edx ; VA=005F399E
c3_at 0x298f, 6, mov edx, dword [dword ebx + 0x19c] ; VA=005F39A4
c3_at 0x2995, 6, mov dword [dword eax + 0x1a4], edx ; VA=005F39AA
c3_at 0x299b, 6, mov edx, dword [dword ebx + 0x1a0] ; VA=005F39B0
c3_at 0x29a1, 6, mov dword [dword eax + 0x1a8], edx ; VA=005F39B6
c3_at 0x29a7, 6, mov edx, dword [dword ebx + 0x1ac] ; VA=005F39BC
c3_at 0x29ad, 6, mov dword [dword eax + 0x1b4], edx ; VA=005F39C2
c3_at 0x29b3, 6, mov edx, dword [dword ebx + 0x1a8] ; VA=005F39C8
c3_at 0x29b9, 6, mov dword [dword eax + 0x1b0], edx ; VA=005F39CE
c3_at 0x29bf, 1, pop esi ; VA=005F39D4
c3_at 0x29c0, 1, pop ebx ; VA=005F39D5
c3_at 0x29c1, 1, ret ; VA=005F39D6
opaque 0x29c2, 0x1f2dd7, 0x1
c3_at 0x29c3, 1, push ebx ; VA=005F39D8
c3_at 0x29c4, 1, push esi ; VA=005F39D9
c3_at 0x29c5, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F39DA
c3_at 0x29c7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F39DC
c3_at 0x29c9, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F39DE
c3_at 0x29cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F39E0
c3_at 0x29cd, 5, call near 0x5f3ba8 ; VA=005F39E2
c3_at 0x29d2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F39E7
c3_at 0x29d4, 6, jne near 0x5f3a90 ; VA=005F39E9
c3_at 0x29da, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F39EF
c3_at 0x29dc, 6, je near 0x5f3a90 ; VA=005F39F1
c3_at 0x29e2, 6, mov edx, dword [dword 0x5f2d94] ; VA=005F39F7
c3_at 0x29e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F39FD
c3_at 0x29ea, 2, mov ecx, dword [eax] ; VA=005F39FF
c3_at 0x29ec, 3, call dword [byte ecx + 0x6c] ; VA=005F3A01
c3_at 0x29ef, 6, mov dword [dword eax + 0x98], ebx ; VA=005F3A04
c3_at 0x29f5, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F3A0A
c3_at 0x29f7, 6, mov dword [dword eax + 0x188], edx ; VA=005F3A0C
c3_at 0x29fd, 6, mov dword [dword eax + 0x18c], esi ; VA=005F3A12
c3_at 0x2a03, 6, mov dl, byte [dword ebx + 0x188] ; VA=005F3A18
c3_at 0x2a09, 6, mov byte [dword eax + 0x191], dl ; VA=005F3A1E
c3_at 0x2a0f, 6, mov dl, byte [dword ebx + 0x1a4] ; VA=005F3A24
c3_at 0x2a15, 6, mov byte [dword eax + 0x1ac], dl ; VA=005F3A2A
c3_at 0x2a1b, 6, mov edx, dword [dword ebx + 0x194] ; VA=005F3A30
c3_at 0x2a21, 6, mov dword [dword eax + 0x19c], edx ; VA=005F3A36
c3_at 0x2a27, 6, mov edx, dword [dword ebx + 0x190] ; VA=005F3A3C
c3_at 0x2a2d, 6, mov dword [dword eax + 0x198], edx ; VA=005F3A42
c3_at 0x2a33, 6, mov edx, dword [dword ebx + 0x18c] ; VA=005F3A48
c3_at 0x2a39, 6, mov dword [dword eax + 0x194], edx ; VA=005F3A4E
c3_at 0x2a3f, 6, mov edx, dword [dword ebx + 0x198] ; VA=005F3A54
c3_at 0x2a45, 6, mov dword [dword eax + 0x1a0], edx ; VA=005F3A5A
c3_at 0x2a4b, 6, mov edx, dword [dword ebx + 0x19c] ; VA=005F3A60
c3_at 0x2a51, 6, mov dword [dword eax + 0x1a4], edx ; VA=005F3A66
c3_at 0x2a57, 6, mov edx, dword [dword ebx + 0x1a0] ; VA=005F3A6C
c3_at 0x2a5d, 6, mov dword [dword eax + 0x1a8], edx ; VA=005F3A72
c3_at 0x2a63, 6, mov edx, dword [dword ebx + 0x1ac] ; VA=005F3A78
c3_at 0x2a69, 6, mov dword [dword eax + 0x1b4], edx ; VA=005F3A7E
c3_at 0x2a6f, 6, mov edx, dword [dword ebx + 0x1a8] ; VA=005F3A84
c3_at 0x2a75, 6, mov dword [dword eax + 0x1b0], edx ; VA=005F3A8A
c3_at 0x2a7b, 1, pop esi ; VA=005F3A90
c3_at 0x2a7c, 1, pop ebx ; VA=005F3A91
c3_at 0x2a7d, 1, ret ; VA=005F3A92
opaque 0x2a7e, 0x1f2e93, 0x1
c3_at 0x2a7f, 1, push ebx ; VA=005F3A94
c3_at 0x2a80, 1, push esi ; VA=005F3A95
c3_at 0x2a81, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F3A96
c3_at 0x2a83, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F3A98
c3_at 0x2a85, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F3A9A
c3_at 0x2a87, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F3A9C
c3_at 0x2a89, 5, call near 0x5f3b58 ; VA=005F3A9E
c3_at 0x2a8e, 5, call near 0x404574 ; VA=005F3AA3
c3_at 0x2a93, 1, pop esi ; VA=005F3AA8
c3_at 0x2a94, 1, pop ebx ; VA=005F3AA9
c3_at 0x2a95, 1, ret ; VA=005F3AAA
opaque 0x2a96, 0x1f2eab, 0x1
c3_at 0x2a97, 1, push ebx ; VA=005F3AAC
c3_at 0x2a98, 1, push esi ; VA=005F3AAD
c3_at 0x2a99, 1, push edi ; VA=005F3AAE
c3_at 0x2a9a, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F3AAF
c3_at 0x2a9c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F3AB1
c3_at 0x2a9e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3AB3
c3_at 0x2aa0, 5, call near 0x4c9d90 ; VA=005F3AB5
c3_at 0x2aa5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F3ABA
c3_at 0x2aa7, 1, dec ebx ; VA=005F3ABC
c3_at 0x2aa8, 3, cmp ebx, strict byte 0 ; VA=005F3ABD
c3_at 0x2aab, 2, jl short 0x5f3b3a ; VA=005F3AC0
c3_at 0x2aad, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3AC2
c3_at 0x2aaf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3AC4
c3_at 0x2ab1, 5, call near 0x4c9d70 ; VA=005F3AC6
c3_at 0x2ab6, 6, cmp esi, dword [dword eax + 0x98] ; VA=005F3ACB
c3_at 0x2abc, 2, jne short 0x5f3b34 ; VA=005F3AD1
c3_at 0x2abe, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3AD3
c3_at 0x2ac0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3AD5
c3_at 0x2ac2, 5, call near 0x4c9d70 ; VA=005F3AD7
c3_at 0x2ac7, 7, cmp dword [dword eax + 0x188], strict byte 0 ; VA=005F3ADC
c3_at 0x2ace, 2, je short 0x5f3afd ; VA=005F3AE3
c3_at 0x2ad0, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3AE5
c3_at 0x2ad2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3AE7
c3_at 0x2ad4, 5, call near 0x4c9d70 ; VA=005F3AE9
c3_at 0x2ad9, 6, mov eax, dword [dword eax + 0x188] ; VA=005F3AEE
c3_at 0x2adf, 5, call near 0x7b049c ; VA=005F3AF4
c3_at 0x2ae4, 2, c3rr 0x3b, edi, eax ; cmp edi, eax ; VA=005F3AF9
c3_at 0x2ae6, 2, je short 0x5f3b26 ; VA=005F3AFB
c3_at 0x2ae8, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3AFD
c3_at 0x2aea, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3AFF
c3_at 0x2aec, 5, call near 0x4c9d70 ; VA=005F3B01
c3_at 0x2af1, 7, cmp dword [dword eax + 0x18c], strict byte 0 ; VA=005F3B06
c3_at 0x2af8, 2, je short 0x5f3b34 ; VA=005F3B0D
c3_at 0x2afa, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3B0F
c3_at 0x2afc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3B11
c3_at 0x2afe, 5, call near 0x4c9d70 ; VA=005F3B13
c3_at 0x2b03, 6, mov eax, dword [dword eax + 0x18c] ; VA=005F3B18
c3_at 0x2b09, 6, cmp edi, dword [dword eax + 0xa8] ; VA=005F3B1E
c3_at 0x2b0f, 2, jne short 0x5f3b34 ; VA=005F3B24
c3_at 0x2b11, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3B26
c3_at 0x2b13, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3B28
c3_at 0x2b15, 5, call near 0x4c9d70 ; VA=005F3B2A
c3_at 0x2b1a, 5, call near 0x404574 ; VA=005F3B2F
c3_at 0x2b1f, 1, dec ebx ; VA=005F3B34
c3_at 0x2b20, 3, cmp ebx, strict byte -1 ; VA=005F3B35
c3_at 0x2b23, 2, jne short 0x5f3ac2 ; VA=005F3B38
c3_at 0x2b25, 1, pop edi ; VA=005F3B3A
c3_at 0x2b26, 1, pop esi ; VA=005F3B3B
c3_at 0x2b27, 1, pop ebx ; VA=005F3B3C
c3_at 0x2b28, 1, ret ; VA=005F3B3D
opaque 0x2b29, 0x1f2f3e, 0x2
c3_at 0x2b2b, 1, push ebx ; VA=005F3B40
c3_at 0x2b2c, 1, push esi ; VA=005F3B41
c3_at 0x2b2d, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F3B42
c3_at 0x2b2f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F3B44
c3_at 0x2b31, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F3B46
c3_at 0x2b33, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F3B48
c3_at 0x2b35, 5, call near 0x5f3ba8 ; VA=005F3B4A
c3_at 0x2b3a, 5, call near 0x404574 ; VA=005F3B4F
c3_at 0x2b3f, 1, pop esi ; VA=005F3B54
c3_at 0x2b40, 1, pop ebx ; VA=005F3B55
c3_at 0x2b41, 1, ret ; VA=005F3B56
opaque 0x2b42, 0x1f2f57, 0x1
c3_at 0x2b43, 1, push ebx ; VA=005F3B58
c3_at 0x2b44, 1, push esi ; VA=005F3B59
c3_at 0x2b45, 1, push edi ; VA=005F3B5A
c3_at 0x2b46, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F3B5B
c3_at 0x2b48, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F3B5D
c3_at 0x2b4a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3B5F
c3_at 0x2b4c, 5, call near 0x4c9d90 ; VA=005F3B61
c3_at 0x2b51, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F3B66
c3_at 0x2b53, 1, dec ebx ; VA=005F3B68
c3_at 0x2b54, 3, cmp ebx, strict byte 0 ; VA=005F3B69
c3_at 0x2b57, 2, jl short 0x5f3ba1 ; VA=005F3B6C
c3_at 0x2b59, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3B6E
c3_at 0x2b5b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3B70
c3_at 0x2b5d, 5, call near 0x4c9d70 ; VA=005F3B72
c3_at 0x2b62, 6, cmp esi, dword [dword eax + 0x98] ; VA=005F3B77
c3_at 0x2b68, 2, jne short 0x5f3b9b ; VA=005F3B7D
c3_at 0x2b6a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3B7F
c3_at 0x2b6c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3B81
c3_at 0x2b6e, 5, call near 0x4c9d70 ; VA=005F3B83
c3_at 0x2b73, 6, cmp edi, dword [dword eax + 0x188] ; VA=005F3B88
c3_at 0x2b79, 2, jne short 0x5f3b9b ; VA=005F3B8E
c3_at 0x2b7b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3B90
c3_at 0x2b7d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3B92
c3_at 0x2b7f, 5, call near 0x4c9d70 ; VA=005F3B94
c3_at 0x2b84, 2, jmp short 0x5f3ba3 ; VA=005F3B99
c3_at 0x2b86, 1, dec ebx ; VA=005F3B9B
c3_at 0x2b87, 3, cmp ebx, strict byte -1 ; VA=005F3B9C
c3_at 0x2b8a, 2, jne short 0x5f3b6e ; VA=005F3B9F
c3_at 0x2b8c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F3BA1
c3_at 0x2b8e, 1, pop edi ; VA=005F3BA3
c3_at 0x2b8f, 1, pop esi ; VA=005F3BA4
c3_at 0x2b90, 1, pop ebx ; VA=005F3BA5
c3_at 0x2b91, 1, ret ; VA=005F3BA6
opaque 0x2b92, 0x1f2fa7, 0x1
c3_at 0x2b93, 1, push ebx ; VA=005F3BA8
c3_at 0x2b94, 1, push esi ; VA=005F3BA9
c3_at 0x2b95, 1, push edi ; VA=005F3BAA
c3_at 0x2b96, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F3BAB
c3_at 0x2b98, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F3BAD
c3_at 0x2b9a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3BAF
c3_at 0x2b9c, 5, call near 0x4c9d90 ; VA=005F3BB1
c3_at 0x2ba1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F3BB6
c3_at 0x2ba3, 1, dec ebx ; VA=005F3BB8
c3_at 0x2ba4, 3, cmp ebx, strict byte 0 ; VA=005F3BB9
c3_at 0x2ba7, 2, jl short 0x5f3bf1 ; VA=005F3BBC
c3_at 0x2ba9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3BBE
c3_at 0x2bab, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3BC0
c3_at 0x2bad, 5, call near 0x4c9d70 ; VA=005F3BC2
c3_at 0x2bb2, 6, cmp esi, dword [dword eax + 0x98] ; VA=005F3BC7
c3_at 0x2bb8, 2, jne short 0x5f3beb ; VA=005F3BCD
c3_at 0x2bba, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3BCF
c3_at 0x2bbc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3BD1
c3_at 0x2bbe, 5, call near 0x4c9d70 ; VA=005F3BD3
c3_at 0x2bc3, 6, cmp edi, dword [dword eax + 0x18c] ; VA=005F3BD8
c3_at 0x2bc9, 2, jne short 0x5f3beb ; VA=005F3BDE
c3_at 0x2bcb, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3BE0
c3_at 0x2bcd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F3BE2
c3_at 0x2bcf, 5, call near 0x4c9d70 ; VA=005F3BE4
c3_at 0x2bd4, 2, jmp short 0x5f3bf3 ; VA=005F3BE9
c3_at 0x2bd6, 1, dec ebx ; VA=005F3BEB
c3_at 0x2bd7, 3, cmp ebx, strict byte -1 ; VA=005F3BEC
c3_at 0x2bda, 2, jne short 0x5f3bbe ; VA=005F3BEF
c3_at 0x2bdc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F3BF1
c3_at 0x2bde, 1, pop edi ; VA=005F3BF3
c3_at 0x2bdf, 1, pop esi ; VA=005F3BF4
c3_at 0x2be0, 1, pop ebx ; VA=005F3BF5
c3_at 0x2be1, 1, ret ; VA=005F3BF6
opaque 0x2be2, 0x1f2ff7, 0x1
c3_at 0x2be3, 7, mov byte [dword eax + 0x188], strict byte 1 ; VA=005F3BF8
c3_at 0x2bea, 7, mov byte [dword eax + 0x1a4], strict byte 1 ; VA=005F3BFF
c3_at 0x2bf1, 10, mov dword [dword eax + 0x190], strict dword 0x3f800000 ; VA=005F3C06
c3_at 0x2bfb, 10, mov dword [dword eax + 0x18c], strict dword 0x41200000 ; VA=005F3C10
c3_at 0x2c05, 10, mov dword [dword eax + 0x198], strict dword 0x42c80000 ; VA=005F3C1A
c3_at 0x2c0f, 10, mov dword [dword eax + 0x19c], strict dword 0x41200000 ; VA=005F3C24
c3_at 0x2c19, 10, mov dword [dword eax + 0x1a0], strict dword 0x41f00000 ; VA=005F3C2E
c3_at 0x2c23, 10, mov dword [dword eax + 0x194], strict dword 0x3f800000 ; VA=005F3C38
c3_at 0x2c2d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F3C42
c3_at 0x2c2f, 6, mov dword [dword eax + 0x1ac], edx ; VA=005F3C44
c3_at 0x2c35, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F3C4A
c3_at 0x2c37, 6, mov dword [dword eax + 0x1a8], edx ; VA=005F3C4C
c3_at 0x2c3d, 1, ret ; VA=005F3C52
opaque 0x2c3e, 0x1f3053, 0x1
c3_at 0x2c3f, 1, push ebp ; VA=005F3C54
c3_at 0x2c40, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F3C55
c3_at 0x2c42, 3, add esp, strict byte -8 ; VA=005F3C57
c3_at 0x2c45, 1, push esi ; VA=005F3C5A
c3_at 0x2c46, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F3C5B
c3_at 0x2c48, 3, mov dword [byte ebp - 4], edx ; VA=005F3C5D
c3_at 0x2c4b, 3, fild dword [byte ebp - 4] ; VA=005F3C60
c3_at 0x2c4e, 3, add esp, strict byte -4 ; VA=005F3C63
c3_at 0x2c51, 3, fstp dword [esp] ; VA=005F3C66
c3_at 0x2c54, 1, wait ; VA=005F3C69
c3_at 0x2c55, 3, mov dword [byte ebp - 8], ecx ; VA=005F3C6A
c3_at 0x2c58, 3, fild dword [byte ebp - 8] ; VA=005F3C6D
c3_at 0x2c5b, 3, add esp, strict byte -4 ; VA=005F3C70
c3_at 0x2c5e, 3, fstp dword [esp] ; VA=005F3C73
c3_at 0x2c61, 1, wait ; VA=005F3C76
c3_at 0x2c62, 3, fild dword [byte ebp + 8] ; VA=005F3C77
c3_at 0x2c65, 3, add esp, strict byte -4 ; VA=005F3C7A
c3_at 0x2c68, 3, fstp dword [esp] ; VA=005F3C7D
c3_at 0x2c6b, 1, wait ; VA=005F3C80
c3_at 0x2c6c, 5, push strict dword 0x40400000 ; VA=005F3C81
c3_at 0x2c71, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3C86
c3_at 0x2c77, 5, call near 0x4aa1cc ; VA=005F3C8C
c3_at 0x2c7c, 1, pop esi ; VA=005F3C91
c3_at 0x2c7d, 1, pop ecx ; VA=005F3C92
c3_at 0x2c7e, 1, pop ecx ; VA=005F3C93
c3_at 0x2c7f, 1, pop ebp ; VA=005F3C94
c3_at 0x2c80, 3, ret 4 ; VA=005F3C95
c3_at 0x2c83, 1, push ebp ; VA=005F3C98
c3_at 0x2c84, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F3C99
c3_at 0x2c86, 3, add esp, strict byte -8 ; VA=005F3C9B
c3_at 0x2c89, 1, push esi ; VA=005F3C9E
c3_at 0x2c8a, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F3C9F
c3_at 0x2c8c, 3, mov dword [byte ebp - 4], edx ; VA=005F3CA1
c3_at 0x2c8f, 3, fild dword [byte ebp - 4] ; VA=005F3CA4
c3_at 0x2c92, 3, add esp, strict byte -4 ; VA=005F3CA7
c3_at 0x2c95, 3, fstp dword [esp] ; VA=005F3CAA
c3_at 0x2c98, 1, wait ; VA=005F3CAD
c3_at 0x2c99, 3, mov dword [byte ebp - 8], ecx ; VA=005F3CAE
c3_at 0x2c9c, 3, fild dword [byte ebp - 8] ; VA=005F3CB1
c3_at 0x2c9f, 3, add esp, strict byte -4 ; VA=005F3CB4
c3_at 0x2ca2, 3, fstp dword [esp] ; VA=005F3CB7
c3_at 0x2ca5, 1, wait ; VA=005F3CBA
c3_at 0x2ca6, 3, fild dword [byte ebp + 8] ; VA=005F3CBB
c3_at 0x2ca9, 3, add esp, strict byte -4 ; VA=005F3CBE
c3_at 0x2cac, 3, fstp dword [esp] ; VA=005F3CC1
c3_at 0x2caf, 1, wait ; VA=005F3CC4
c3_at 0x2cb0, 2, push strict byte 0 ; VA=005F3CC5
c3_at 0x2cb2, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3CC7
c3_at 0x2cb8, 5, call near 0x4aa1cc ; VA=005F3CCD
c3_at 0x2cbd, 1, pop esi ; VA=005F3CD2
c3_at 0x2cbe, 1, pop ecx ; VA=005F3CD3
c3_at 0x2cbf, 1, pop ecx ; VA=005F3CD4
c3_at 0x2cc0, 1, pop ebp ; VA=005F3CD5
c3_at 0x2cc1, 3, ret 4 ; VA=005F3CD6
opaque 0x2cc4, 0x1f30d9, 0x3
c3_at 0x2cc7, 1, push ebp ; VA=005F3CDC
c3_at 0x2cc8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F3CDD
c3_at 0x2cca, 3, add esp, strict byte -8 ; VA=005F3CDF
c3_at 0x2ccd, 1, push esi ; VA=005F3CE2
c3_at 0x2cce, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F3CE3
c3_at 0x2cd0, 3, mov dword [byte ebp - 4], edx ; VA=005F3CE5
c3_at 0x2cd3, 3, fild dword [byte ebp - 4] ; VA=005F3CE8
c3_at 0x2cd6, 3, add esp, strict byte -4 ; VA=005F3CEB
c3_at 0x2cd9, 3, fstp dword [esp] ; VA=005F3CEE
c3_at 0x2cdc, 1, wait ; VA=005F3CF1
c3_at 0x2cdd, 3, mov dword [byte ebp - 8], ecx ; VA=005F3CF2
c3_at 0x2ce0, 3, fild dword [byte ebp - 8] ; VA=005F3CF5
c3_at 0x2ce3, 3, add esp, strict byte -4 ; VA=005F3CF8
c3_at 0x2ce6, 3, fstp dword [esp] ; VA=005F3CFB
c3_at 0x2ce9, 1, wait ; VA=005F3CFE
c3_at 0x2cea, 3, fild dword [byte ebp + 8] ; VA=005F3CFF
c3_at 0x2ced, 3, add esp, strict byte -4 ; VA=005F3D02
c3_at 0x2cf0, 3, fstp dword [esp] ; VA=005F3D05
c3_at 0x2cf3, 1, wait ; VA=005F3D08
c3_at 0x2cf4, 5, push strict dword 0x40000000 ; VA=005F3D09
c3_at 0x2cf9, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3D0E
c3_at 0x2cff, 5, call near 0x4aa1cc ; VA=005F3D14
c3_at 0x2d04, 1, pop esi ; VA=005F3D19
c3_at 0x2d05, 1, pop ecx ; VA=005F3D1A
c3_at 0x2d06, 1, pop ecx ; VA=005F3D1B
c3_at 0x2d07, 1, pop ebp ; VA=005F3D1C
c3_at 0x2d08, 3, ret 4 ; VA=005F3D1D
c3_at 0x2d0b, 1, push ebp ; VA=005F3D20
c3_at 0x2d0c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F3D21
c3_at 0x2d0e, 3, add esp, strict byte -8 ; VA=005F3D23
c3_at 0x2d11, 1, push esi ; VA=005F3D26
c3_at 0x2d12, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F3D27
c3_at 0x2d14, 3, mov dword [byte ebp - 4], edx ; VA=005F3D29
c3_at 0x2d17, 3, fild dword [byte ebp - 4] ; VA=005F3D2C
c3_at 0x2d1a, 3, add esp, strict byte -4 ; VA=005F3D2F
c3_at 0x2d1d, 3, fstp dword [esp] ; VA=005F3D32
c3_at 0x2d20, 1, wait ; VA=005F3D35
c3_at 0x2d21, 3, mov dword [byte ebp - 8], ecx ; VA=005F3D36
c3_at 0x2d24, 3, fild dword [byte ebp - 8] ; VA=005F3D39
c3_at 0x2d27, 3, add esp, strict byte -4 ; VA=005F3D3C
c3_at 0x2d2a, 3, fstp dword [esp] ; VA=005F3D3F
c3_at 0x2d2d, 1, wait ; VA=005F3D42
c3_at 0x2d2e, 3, fild dword [byte ebp + 8] ; VA=005F3D43
c3_at 0x2d31, 3, add esp, strict byte -4 ; VA=005F3D46
c3_at 0x2d34, 3, fstp dword [esp] ; VA=005F3D49
c3_at 0x2d37, 1, wait ; VA=005F3D4C
c3_at 0x2d38, 5, push strict dword 0x3f800000 ; VA=005F3D4D
c3_at 0x2d3d, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3D52
c3_at 0x2d43, 5, call near 0x4aa1cc ; VA=005F3D58
c3_at 0x2d48, 1, pop esi ; VA=005F3D5D
c3_at 0x2d49, 1, pop ecx ; VA=005F3D5E
c3_at 0x2d4a, 1, pop ecx ; VA=005F3D5F
c3_at 0x2d4b, 1, pop ebp ; VA=005F3D60
c3_at 0x2d4c, 3, ret 4 ; VA=005F3D61
c3_at 0x2d4f, 6, mov eax, dword [dword eax + 0x1b0] ; VA=005F3D64
c3_at 0x2d55, 5, call near 0x4a96c4 ; VA=005F3D6A
c3_at 0x2d5a, 1, ret ; VA=005F3D6F
c3_at 0x2d5b, 1, push ebx ; VA=005F3D70
c3_at 0x2d5c, 1, push esi ; VA=005F3D71
c3_at 0x2d5d, 1, push edi ; VA=005F3D72
c3_at 0x2d5e, 1, push ebp ; VA=005F3D73
c3_at 0x2d5f, 3, add esp, strict byte -0x24 ; VA=005F3D74
c3_at 0x2d62, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F3D77
c3_at 0x2d64, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F3D79
c3_at 0x2d66, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3D7B
c3_at 0x2d6c, 3, mov ebx, dword [byte eax + 8] ; VA=005F3D81
c3_at 0x2d6f, 1, dec ebx ; VA=005F3D84
c3_at 0x2d70, 3, cmp ebx, strict byte 0 ; VA=005F3D85
c3_at 0x2d73, 6, jl near 0x5f407d ; VA=005F3D88
c3_at 0x2d79, 4, lea ecx, [byte esp + 0x10] ; VA=005F3D8E
c3_at 0x2d7d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3D92
c3_at 0x2d7f, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3D94
c3_at 0x2d85, 5, call near 0x4aa220 ; VA=005F3D9A
c3_at 0x2d8a, 4, push dword [byte esp + 0x1c] ; VA=005F3D9F
c3_at 0x2d8e, 5, call near 0x4a6a5c ; VA=005F3DA3
c3_at 0x2d93, 3, sub eax, strict byte 1 ; VA=005F3DA8
c3_at 0x2d96, 2, jb short 0x5f3dc6 ; VA=005F3DAB
c3_at 0x2d98, 6, je near 0x5f3e6e ; VA=005F3DAD
c3_at 0x2d9e, 1, dec eax ; VA=005F3DB3
c3_at 0x2d9f, 6, je near 0x5f3f19 ; VA=005F3DB4
c3_at 0x2da5, 1, dec eax ; VA=005F3DBA
c3_at 0x2da6, 6, je near 0x5f3fcb ; VA=005F3DBB
c3_at 0x2dac, 5, jmp near 0x5f4073 ; VA=005F3DC1
c3_at 0x2db1, 4, lea ecx, [byte esp + 0x10] ; VA=005F3DC6
c3_at 0x2db5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3DCA
c3_at 0x2db7, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3DCC
c3_at 0x2dbd, 5, call near 0x4aa220 ; VA=005F3DD2
c3_at 0x2dc2, 4, push dword [byte esp + 0x10] ; VA=005F3DD7
c3_at 0x2dc6, 5, call near 0x4a6a5c ; VA=005F3DDB
c3_at 0x2dcb, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F3DE0
c3_at 0x2dcd, 4, lea ecx, [byte esp + 0x10] ; VA=005F3DE2
c3_at 0x2dd1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3DE6
c3_at 0x2dd3, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3DE8
c3_at 0x2dd9, 5, call near 0x4aa220 ; VA=005F3DEE
c3_at 0x2dde, 4, push dword [byte esp + 0x14] ; VA=005F3DF3
c3_at 0x2de2, 5, call near 0x4a6a5c ; VA=005F3DF7
c3_at 0x2de7, 4, mov dword [byte esp + 0xc], eax ; VA=005F3DFC
c3_at 0x2deb, 4, lea ecx, [byte esp + 0x10] ; VA=005F3E00
c3_at 0x2def, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3E04
c3_at 0x2df1, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3E06
c3_at 0x2df7, 5, call near 0x4aa220 ; VA=005F3E0C
c3_at 0x2dfc, 4, push dword [byte esp + 0x18] ; VA=005F3E11
c3_at 0x2e00, 5, call near 0x4a6a5c ; VA=005F3E15
c3_at 0x2e05, 3, mov dword [esp], eax ; VA=005F3E1A
c3_at 0x2e08, 6, fild dword [dword edi + 0xbc] ; VA=005F3E1D
c3_at 0x2e0e, 3, add esp, strict byte -4 ; VA=005F3E23
c3_at 0x2e11, 3, fstp dword [esp] ; VA=005F3E26
c3_at 0x2e14, 1, wait ; VA=005F3E29
c3_at 0x2e15, 4, mov dword [byte esp + 0x24], ebp ; VA=005F3E2A
c3_at 0x2e19, 4, fild dword [byte esp + 0x24] ; VA=005F3E2E
c3_at 0x2e1d, 3, add esp, strict byte -4 ; VA=005F3E32
c3_at 0x2e20, 3, fstp dword [esp] ; VA=005F3E35
c3_at 0x2e23, 1, wait ; VA=005F3E38
c3_at 0x2e24, 4, fild dword [byte esp + 0x14] ; VA=005F3E39
c3_at 0x2e28, 3, add esp, strict byte -4 ; VA=005F3E3D
c3_at 0x2e2b, 3, fstp dword [esp] ; VA=005F3E40
c3_at 0x2e2e, 1, wait ; VA=005F3E43
c3_at 0x2e2f, 5, call near 0x4a6b30 ; VA=005F3E44
c3_at 0x2e34, 2, c3rr 0x84, al, al ; test al, al ; VA=005F3E49
c3_at 0x2e36, 6, je near 0x5f4073 ; VA=005F3E4B
c3_at 0x2e3c, 6, mov eax, dword [dword edi + 0xb8] ; VA=005F3E51
c3_at 0x2e42, 3, cmp eax, dword [esp] ; VA=005F3E57
c3_at 0x2e45, 6, jge near 0x5f4073 ; VA=005F3E5A
c3_at 0x2e4b, 3, mov eax, dword [esp] ; VA=005F3E60
c3_at 0x2e4e, 6, mov dword [dword edi + 0xb8], eax ; VA=005F3E63
c3_at 0x2e54, 5, jmp near 0x5f4073 ; VA=005F3E69
c3_at 0x2e59, 4, lea ecx, [byte esp + 0x10] ; VA=005F3E6E
c3_at 0x2e5d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3E72
c3_at 0x2e5f, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3E74
c3_at 0x2e65, 5, call near 0x4aa220 ; VA=005F3E7A
c3_at 0x2e6a, 4, push dword [byte esp + 0x10] ; VA=005F3E7F
c3_at 0x2e6e, 5, call near 0x4a6a5c ; VA=005F3E83
c3_at 0x2e73, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F3E88
c3_at 0x2e75, 4, lea ecx, [byte esp + 0x10] ; VA=005F3E8A
c3_at 0x2e79, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3E8E
c3_at 0x2e7b, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3E90
c3_at 0x2e81, 5, call near 0x4aa220 ; VA=005F3E96
c3_at 0x2e86, 4, push dword [byte esp + 0x14] ; VA=005F3E9B
c3_at 0x2e8a, 5, call near 0x4a6a5c ; VA=005F3E9F
c3_at 0x2e8f, 4, mov dword [byte esp + 8], eax ; VA=005F3EA4
c3_at 0x2e93, 4, lea ecx, [byte esp + 0x10] ; VA=005F3EA8
c3_at 0x2e97, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3EAC
c3_at 0x2e99, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3EAE
c3_at 0x2e9f, 5, call near 0x4aa220 ; VA=005F3EB4
c3_at 0x2ea4, 4, push dword [byte esp + 0x18] ; VA=005F3EB9
c3_at 0x2ea8, 5, call near 0x4a6a5c ; VA=005F3EBD
c3_at 0x2ead, 4, mov dword [byte esp + 4], eax ; VA=005F3EC2
c3_at 0x2eb1, 6, fild dword [dword edi + 0xb8] ; VA=005F3EC6
c3_at 0x2eb7, 3, add esp, strict byte -4 ; VA=005F3ECC
c3_at 0x2eba, 3, fstp dword [esp] ; VA=005F3ECF
c3_at 0x2ebd, 1, wait ; VA=005F3ED2
c3_at 0x2ebe, 4, mov dword [byte esp + 0x24], ebp ; VA=005F3ED3
c3_at 0x2ec2, 4, fild dword [byte esp + 0x24] ; VA=005F3ED7
c3_at 0x2ec6, 3, add esp, strict byte -4 ; VA=005F3EDB
c3_at 0x2ec9, 3, fstp dword [esp] ; VA=005F3EDE
c3_at 0x2ecc, 1, wait ; VA=005F3EE1
c3_at 0x2ecd, 4, fild dword [byte esp + 0x10] ; VA=005F3EE2
c3_at 0x2ed1, 3, add esp, strict byte -4 ; VA=005F3EE6
c3_at 0x2ed4, 3, fstp dword [esp] ; VA=005F3EE9
c3_at 0x2ed7, 1, wait ; VA=005F3EEC
c3_at 0x2ed8, 5, call near 0x4a6b30 ; VA=005F3EED
c3_at 0x2edd, 2, c3rr 0x84, al, al ; test al, al ; VA=005F3EF2
c3_at 0x2edf, 6, je near 0x5f4073 ; VA=005F3EF4
c3_at 0x2ee5, 6, mov eax, dword [dword edi + 0xbc] ; VA=005F3EFA
c3_at 0x2eeb, 4, cmp eax, dword [byte esp + 4] ; VA=005F3F00
c3_at 0x2eef, 6, jge near 0x5f4073 ; VA=005F3F04
c3_at 0x2ef5, 4, mov eax, dword [byte esp + 4] ; VA=005F3F0A
c3_at 0x2ef9, 6, mov dword [dword edi + 0xbc], eax ; VA=005F3F0E
c3_at 0x2eff, 5, jmp near 0x5f4073 ; VA=005F3F14
c3_at 0x2f04, 4, lea ecx, [byte esp + 0x10] ; VA=005F3F19
c3_at 0x2f08, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3F1D
c3_at 0x2f0a, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3F1F
c3_at 0x2f10, 5, call near 0x4aa220 ; VA=005F3F25
c3_at 0x2f15, 4, push dword [byte esp + 0x10] ; VA=005F3F2A
c3_at 0x2f19, 5, call near 0x4a6a5c ; VA=005F3F2E
c3_at 0x2f1e, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F3F33
c3_at 0x2f20, 4, lea ecx, [byte esp + 0x10] ; VA=005F3F35
c3_at 0x2f24, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3F39
c3_at 0x2f26, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3F3B
c3_at 0x2f2c, 5, call near 0x4aa220 ; VA=005F3F41
c3_at 0x2f31, 4, push dword [byte esp + 0x14] ; VA=005F3F46
c3_at 0x2f35, 5, call near 0x4a6a5c ; VA=005F3F4A
c3_at 0x2f3a, 4, mov dword [byte esp + 0xc], eax ; VA=005F3F4F
c3_at 0x2f3e, 4, lea ecx, [byte esp + 0x10] ; VA=005F3F53
c3_at 0x2f42, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3F57
c3_at 0x2f44, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3F59
c3_at 0x2f4a, 5, call near 0x4aa220 ; VA=005F3F5F
c3_at 0x2f4f, 4, push dword [byte esp + 0x18] ; VA=005F3F64
c3_at 0x2f53, 5, call near 0x4a6a5c ; VA=005F3F68
c3_at 0x2f58, 3, mov dword [esp], eax ; VA=005F3F6D
c3_at 0x2f5b, 6, fild dword [dword edi + 0xbc] ; VA=005F3F70
c3_at 0x2f61, 3, add esp, strict byte -4 ; VA=005F3F76
c3_at 0x2f64, 3, fstp dword [esp] ; VA=005F3F79
c3_at 0x2f67, 1, wait ; VA=005F3F7C
c3_at 0x2f68, 4, mov dword [byte esp + 0x24], ebp ; VA=005F3F7D
c3_at 0x2f6c, 4, fild dword [byte esp + 0x24] ; VA=005F3F81
c3_at 0x2f70, 3, add esp, strict byte -4 ; VA=005F3F85
c3_at 0x2f73, 3, fstp dword [esp] ; VA=005F3F88
c3_at 0x2f76, 1, wait ; VA=005F3F8B
c3_at 0x2f77, 4, fild dword [byte esp + 0x14] ; VA=005F3F8C
c3_at 0x2f7b, 3, add esp, strict byte -4 ; VA=005F3F90
c3_at 0x2f7e, 3, fstp dword [esp] ; VA=005F3F93
c3_at 0x2f81, 1, wait ; VA=005F3F96
c3_at 0x2f82, 5, call near 0x4a6b30 ; VA=005F3F97
c3_at 0x2f87, 2, c3rr 0x84, al, al ; test al, al ; VA=005F3F9C
c3_at 0x2f89, 6, je near 0x5f4073 ; VA=005F3F9E
c3_at 0x2f8f, 6, mov edx, dword [dword edi + 0xb8] ; VA=005F3FA4
c3_at 0x2f95, 6, mov eax, dword [dword edi + 0xa8] ; VA=005F3FAA
c3_at 0x2f9b, 2, c3rr 0x03, edx, eax ; add edx, eax ; VA=005F3FB0
c3_at 0x2f9d, 3, cmp edx, dword [esp] ; VA=005F3FB2
c3_at 0x2fa0, 6, jle near 0x5f4073 ; VA=005F3FB5
c3_at 0x2fa6, 3, mov edx, dword [esp] ; VA=005F3FBB
c3_at 0x2fa9, 2, c3rr 0x2b, edx, eax ; sub edx, eax ; VA=005F3FBE
c3_at 0x2fab, 6, mov dword [dword edi + 0xb8], edx ; VA=005F3FC0
c3_at 0x2fb1, 5, jmp near 0x5f4073 ; VA=005F3FC6
c3_at 0x2fb6, 4, lea ecx, [byte esp + 0x10] ; VA=005F3FCB
c3_at 0x2fba, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3FCF
c3_at 0x2fbc, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3FD1
c3_at 0x2fc2, 5, call near 0x4aa220 ; VA=005F3FD7
c3_at 0x2fc7, 4, push dword [byte esp + 0x10] ; VA=005F3FDC
c3_at 0x2fcb, 5, call near 0x4a6a5c ; VA=005F3FE0
c3_at 0x2fd0, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F3FE5
c3_at 0x2fd2, 4, lea ecx, [byte esp + 0x10] ; VA=005F3FE7
c3_at 0x2fd6, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F3FEB
c3_at 0x2fd8, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F3FED
c3_at 0x2fde, 5, call near 0x4aa220 ; VA=005F3FF3
c3_at 0x2fe3, 4, push dword [byte esp + 0x14] ; VA=005F3FF8
c3_at 0x2fe7, 5, call near 0x4a6a5c ; VA=005F3FFC
c3_at 0x2fec, 4, mov dword [byte esp + 8], eax ; VA=005F4001
c3_at 0x2ff0, 4, lea ecx, [byte esp + 0x10] ; VA=005F4005
c3_at 0x2ff4, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F4009
c3_at 0x2ff6, 6, mov eax, dword [dword esi + 0x1b0] ; VA=005F400B
c3_at 0x2ffc, 5, call near 0x4aa220 ; VA=005F4011
c3_at 0x3001, 4, push dword [byte esp + 0x18] ; VA=005F4016
c3_at 0x3005, 5, call near 0x4a6a5c ; VA=005F401A
c3_at 0x300a, 4, mov dword [byte esp + 4], eax ; VA=005F401F
c3_at 0x300e, 6, fild dword [dword edi + 0xb8] ; VA=005F4023
c3_at 0x3014, 3, add esp, strict byte -4 ; VA=005F4029
c3_at 0x3017, 3, fstp dword [esp] ; VA=005F402C
c3_at 0x301a, 1, wait ; VA=005F402F
c3_at 0x301b, 4, mov dword [byte esp + 0x24], ebp ; VA=005F4030
c3_at 0x301f, 4, fild dword [byte esp + 0x24] ; VA=005F4034
c3_at 0x3023, 3, add esp, strict byte -4 ; VA=005F4038
c3_at 0x3026, 3, fstp dword [esp] ; VA=005F403B
c3_at 0x3029, 1, wait ; VA=005F403E
c3_at 0x302a, 4, fild dword [byte esp + 0x10] ; VA=005F403F
c3_at 0x302e, 3, add esp, strict byte -4 ; VA=005F4043
c3_at 0x3031, 3, fstp dword [esp] ; VA=005F4046
c3_at 0x3034, 1, wait ; VA=005F4049
c3_at 0x3035, 5, call near 0x4a6b30 ; VA=005F404A
c3_at 0x303a, 2, c3rr 0x84, al, al ; test al, al ; VA=005F404F
c3_at 0x303c, 2, je short 0x5f4073 ; VA=005F4051
c3_at 0x303e, 6, mov edx, dword [dword edi + 0xbc] ; VA=005F4053
c3_at 0x3044, 6, mov eax, dword [dword edi + 0xac] ; VA=005F4059
c3_at 0x304a, 2, c3rr 0x03, edx, eax ; add edx, eax ; VA=005F405F
c3_at 0x304c, 4, cmp edx, dword [byte esp + 4] ; VA=005F4061
c3_at 0x3050, 2, jle short 0x5f4073 ; VA=005F4065
c3_at 0x3052, 4, mov edx, dword [byte esp + 4] ; VA=005F4067
c3_at 0x3056, 2, c3rr 0x2b, edx, eax ; sub edx, eax ; VA=005F406B
c3_at 0x3058, 6, mov dword [dword edi + 0xbc], edx ; VA=005F406D
c3_at 0x305e, 1, dec ebx ; VA=005F4073
c3_at 0x305f, 3, cmp ebx, strict byte -1 ; VA=005F4074
c3_at 0x3062, 6, jne near 0x5f3d8e ; VA=005F4077
c3_at 0x3068, 6, mov eax, dword [dword edi + 0xb8] ; VA=005F407D
c3_at 0x306e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F4083
c3_at 0x3070, 2, jge short 0x5f4091 ; VA=005F4085
c3_at 0x3072, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F4087
c3_at 0x3074, 6, mov dword [dword edi + 0xb8], eax ; VA=005F4089
c3_at 0x307a, 2, jmp short 0x5f40ab ; VA=005F408F
c3_at 0x307c, 6, mov ecx, dword [dword edi + 0xa8] ; VA=005F4091
c3_at 0x3082, 2, c3rr 0x03, eax, ecx ; add eax, ecx ; VA=005F4097
c3_at 0x3084, 6, mov edx, dword [dword esi + 0xa8] ; VA=005F4099
c3_at 0x308a, 2, c3rr 0x3b, eax, edx ; cmp eax, edx ; VA=005F409F
c3_at 0x308c, 2, jle short 0x5f40ab ; VA=005F40A1
c3_at 0x308e, 2, c3rr 0x2b, edx, ecx ; sub edx, ecx ; VA=005F40A3
c3_at 0x3090, 6, mov dword [dword edi + 0xb8], edx ; VA=005F40A5
c3_at 0x3096, 6, mov eax, dword [dword edi + 0xbc] ; VA=005F40AB
c3_at 0x309c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F40B1
c3_at 0x309e, 2, jge short 0x5f40bf ; VA=005F40B3
c3_at 0x30a0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F40B5
c3_at 0x30a2, 6, mov dword [dword edi + 0xbc], eax ; VA=005F40B7
c3_at 0x30a8, 2, jmp short 0x5f40d9 ; VA=005F40BD
c3_at 0x30aa, 6, mov ecx, dword [dword edi + 0xac] ; VA=005F40BF
c3_at 0x30b0, 2, c3rr 0x03, eax, ecx ; add eax, ecx ; VA=005F40C5
c3_at 0x30b2, 6, mov edx, dword [dword esi + 0xac] ; VA=005F40C7
c3_at 0x30b8, 2, c3rr 0x3b, eax, edx ; cmp eax, edx ; VA=005F40CD
c3_at 0x30ba, 2, jle short 0x5f40d9 ; VA=005F40CF
c3_at 0x30bc, 2, c3rr 0x2b, edx, ecx ; sub edx, ecx ; VA=005F40D1
c3_at 0x30be, 6, mov dword [dword edi + 0xbc], edx ; VA=005F40D3
c3_at 0x30c4, 3, add esp, strict byte 0x24 ; VA=005F40D9
c3_at 0x30c7, 1, pop ebp ; VA=005F40DC
c3_at 0x30c8, 1, pop edi ; VA=005F40DD
c3_at 0x30c9, 1, pop esi ; VA=005F40DE
c3_at 0x30ca, 1, pop ebx ; VA=005F40DF
c3_at 0x30cb, 1, ret ; VA=005F40E0
opaque 0x30cc, 0x1f34e1, 0x3
c3_at 0x30cf, 1, push ebx ; VA=005F40E4
c3_at 0x30d0, 1, push esi ; VA=005F40E5
c3_at 0x30d1, 1, push edi ; VA=005F40E6
c3_at 0x30d2, 1, push ebp ; VA=005F40E7
c3_at 0x30d3, 2, c3rr 0x8b, ebp, edx ; mov ebp, edx ; VA=005F40E8
c3_at 0x30d5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F40EA
c3_at 0x30d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F40EC
c3_at 0x30d9, 5, call near 0x4c9d90 ; VA=005F40EE
c3_at 0x30de, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F40F3
c3_at 0x30e0, 1, dec esi ; VA=005F40F5
c3_at 0x30e1, 3, cmp esi, strict byte 0 ; VA=005F40F6
c3_at 0x30e4, 2, jl short 0x5f4138 ; VA=005F40F9
c3_at 0x30e6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F40FB
c3_at 0x30e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F40FD
c3_at 0x30ea, 5, call near 0x4c9d70 ; VA=005F40FF
c3_at 0x30ef, 6, cmp ebx, dword [dword eax + 0x98] ; VA=005F4104
c3_at 0x30f5, 2, jne short 0x5f4132 ; VA=005F410A
c3_at 0x30f7, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F410C
c3_at 0x30f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F410E
c3_at 0x30fb, 5, call near 0x4c9d70 ; VA=005F4110
c3_at 0x3100, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=005F4115
c3_at 0x3102, 2, c3rr 0x8b, edx, ebp ; mov edx, ebp ; VA=005F4117
c3_at 0x3104, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F4119
c3_at 0x3106, 5, call near 0x5f32d8 ; VA=005F411B
c3_at 0x310b, 7, cmp byte [dword edi + 0x190], strict byte 0 ; VA=005F4120
c3_at 0x3112, 2, je short 0x5f4132 ; VA=005F4127
c3_at 0x3114, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F4129
c3_at 0x3116, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F412B
c3_at 0x3118, 5, call near 0x5f3d70 ; VA=005F412D
c3_at 0x311d, 1, dec esi ; VA=005F4132
c3_at 0x311e, 3, cmp esi, strict byte -1 ; VA=005F4133
c3_at 0x3121, 2, jne short 0x5f40fb ; VA=005F4136
c3_at 0x3123, 1, pop ebp ; VA=005F4138
c3_at 0x3124, 1, pop edi ; VA=005F4139
c3_at 0x3125, 1, pop esi ; VA=005F413A
c3_at 0x3126, 1, pop ebx ; VA=005F413B
c3_at 0x3127, 1, ret ; VA=005F413C
opaque 0x3128, 0x1f353d, 0x3
c3_at 0x312b, 1, push ebx ; VA=005F4140
c3_at 0x312c, 1, push esi ; VA=005F4141
c3_at 0x312d, 1, push edi ; VA=005F4142
c3_at 0x312e, 1, push ebp ; VA=005F4143
c3_at 0x312f, 3, add esp, strict byte -0xc ; VA=005F4144
c3_at 0x3132, 4, mov dword [byte esp + 4], ecx ; VA=005F4147
c3_at 0x3136, 3, mov dword [esp], edx ; VA=005F414B
c3_at 0x3139, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F414E
c3_at 0x313b, 4, mov eax, dword [byte esp + 4] ; VA=005F4150
c3_at 0x313f, 3, sub eax, dword [esp] ; VA=005F4154
c3_at 0x3142, 1, dec eax ; VA=005F4157
c3_at 0x3143, 6, jle near 0x5f431f ; VA=005F4158
c3_at 0x3149, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F415E
c3_at 0x314b, 5, call near 0x4c9d90 ; VA=005F4160
c3_at 0x3150, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F4165
c3_at 0x3152, 1, dec ecx ; VA=005F4167
c3_at 0x3153, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F4168
c3_at 0x3155, 3, mov eax, dword [esp] ; VA=005F416A
c3_at 0x3158, 5, call near 0x4a6e54 ; VA=005F416D
c3_at 0x315d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F4172
c3_at 0x315f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F4174
c3_at 0x3161, 5, call near 0x4c9d90 ; VA=005F4176
c3_at 0x3166, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F417B
c3_at 0x3168, 1, dec ecx ; VA=005F417D
c3_at 0x3169, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F417E
c3_at 0x316b, 4, mov eax, dword [byte esp + 4] ; VA=005F4180
c3_at 0x316f, 5, call near 0x4a6e54 ; VA=005F4184
c3_at 0x3174, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=005F4189
c3_at 0x3176, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F418B
c3_at 0x3178, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F418D
c3_at 0x317a, 5, call near 0x4c9d70 ; VA=005F418F
c3_at 0x317f, 6, cmp ebx, dword [dword eax + 0x98] ; VA=005F4194
c3_at 0x3185, 2, je short 0x5f41b8 ; VA=005F419A
c3_at 0x3187, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F419C
c3_at 0x3189, 5, call near 0x4c9d90 ; VA=005F419E
c3_at 0x318e, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F41A3
c3_at 0x3190, 1, dec ecx ; VA=005F41A5
c3_at 0x3191, 3, lea eax, [byte esi + 1] ; VA=005F41A6
c3_at 0x3194, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F41A9
c3_at 0x3196, 5, call near 0x4a6e54 ; VA=005F41AB
c3_at 0x319b, 3, mov dword [esp], eax ; VA=005F41B0
c3_at 0x319e, 5, jmp near 0x5f4315 ; VA=005F41B3
c3_at 0x31a3, 3, mov edx, dword [esp] ; VA=005F41B8
c3_at 0x31a6, 4, add edx, dword [byte esp + 4] ; VA=005F41BB
c3_at 0x31aa, 2, shr edx, 1 ; VA=005F41BF
c3_at 0x31ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F41C1
c3_at 0x31ae, 5, call near 0x4c9d70 ; VA=005F41C3
c3_at 0x31b3, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F41C8
c3_at 0x31b5, 6, push dword [dword ebp + 0x1bc] ; VA=005F41CA
c3_at 0x31bb, 5, call near 0x43a0f4 ; VA=005F41D0
c3_at 0x31c0, 2, c3rr 0x84, al, al ; test al, al ; VA=005F41D5
c3_at 0x31c2, 6, jne near 0x5f431f ; VA=005F41D7
c3_at 0x31c8, 2, jmp short 0x5f41e0 ; VA=005F41DD
c3_at 0x31ca, 1, inc esi ; VA=005F41DF
c3_at 0x31cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F41E0
c3_at 0x31cd, 5, call near 0x4c9d90 ; VA=005F41E2
c3_at 0x31d2, 1, dec eax ; VA=005F41E7
c3_at 0x31d3, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F41E8
c3_at 0x31d5, 2, jge short 0x5f4232 ; VA=005F41EA
c3_at 0x31d7, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F41EC
c3_at 0x31d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F41EE
c3_at 0x31db, 5, call near 0x4c9d70 ; VA=005F41F0
c3_at 0x31e0, 6, cmp ebx, dword [dword eax + 0x98] ; VA=005F41F5
c3_at 0x31e6, 2, jne short 0x5f41df ; VA=005F41FB
c3_at 0x31e8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F41FD
c3_at 0x31ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F41FF
c3_at 0x31ec, 5, call near 0x4c9d70 ; VA=005F4201
c3_at 0x31f1, 6, push dword [dword eax + 0x1bc] ; VA=005F4206
c3_at 0x31f7, 5, call near 0x43a0f4 ; VA=005F420C
c3_at 0x31fc, 2, c3rr 0x84, al, al ; test al, al ; VA=005F4211
c3_at 0x31fe, 2, jne short 0x5f41df ; VA=005F4213
c3_at 0x3200, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F4215
c3_at 0x3202, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F4217
c3_at 0x3204, 5, call near 0x4c9d70 ; VA=005F4219
c3_at 0x3209, 6, fld dword [dword eax + 0x1bc] ; VA=005F421E
c3_at 0x320f, 6, fcomp dword [dword ebp + 0x1bc] ; VA=005F4224
c3_at 0x3215, 2, fnstsw ax ; VA=005F422A
c3_at 0x3217, 1, sahf ; VA=005F422C
c3_at 0x3218, 2, ja short 0x5f41df ; VA=005F422D
c3_at 0x321a, 2, jmp short 0x5f4232 ; VA=005F422F
c3_at 0x321c, 1, dec edi ; VA=005F4231
c3_at 0x321d, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=005F4232
c3_at 0x321f, 2, jle short 0x5f4279 ; VA=005F4234
c3_at 0x3221, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F4236
c3_at 0x3223, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F4238
c3_at 0x3225, 5, call near 0x4c9d70 ; VA=005F423A
c3_at 0x322a, 6, cmp ebx, dword [dword eax + 0x98] ; VA=005F423F
c3_at 0x3230, 2, jne short 0x5f4231 ; VA=005F4245
c3_at 0x3232, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F4247
c3_at 0x3234, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F4249
c3_at 0x3236, 5, call near 0x4c9d70 ; VA=005F424B
c3_at 0x323b, 6, push dword [dword eax + 0x1bc] ; VA=005F4250
c3_at 0x3241, 5, call near 0x43a0f4 ; VA=005F4256
c3_at 0x3246, 2, c3rr 0x84, al, al ; test al, al ; VA=005F425B
c3_at 0x3248, 2, jne short 0x5f4231 ; VA=005F425D
c3_at 0x324a, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F425F
c3_at 0x324c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F4261
c3_at 0x324e, 5, call near 0x4c9d70 ; VA=005F4263
c3_at 0x3253, 6, fld dword [dword eax + 0x1bc] ; VA=005F4268
c3_at 0x3259, 6, fcomp dword [dword ebp + 0x1bc] ; VA=005F426E
c3_at 0x325f, 2, fnstsw ax ; VA=005F4274
c3_at 0x3261, 1, sahf ; VA=005F4276
c3_at 0x3262, 2, jb short 0x5f4231 ; VA=005F4277
c3_at 0x3264, 2, c3rr 0x3b, edi, esi ; cmp edi, esi ; VA=005F4279
c3_at 0x3266, 2, jl short 0x5f42f9 ; VA=005F427B
c3_at 0x3268, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F427D
c3_at 0x326a, 2, jl short 0x5f42f9 ; VA=005F427F
c3_at 0x326c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F4281
c3_at 0x326e, 5, call near 0x4c9d90 ; VA=005F4283
c3_at 0x3273, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F4288
c3_at 0x3275, 2, jge short 0x5f42f9 ; VA=005F428A
c3_at 0x3277, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=005F428C
c3_at 0x3279, 2, jl short 0x5f42f9 ; VA=005F428E
c3_at 0x327b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F4290
c3_at 0x327d, 5, call near 0x4c9d90 ; VA=005F4292
c3_at 0x3282, 2, c3rr 0x3b, edi, eax ; cmp edi, eax ; VA=005F4297
c3_at 0x3284, 2, jge short 0x5f42f9 ; VA=005F4299
c3_at 0x3286, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F429B
c3_at 0x3288, 3, mov eax, dword [byte ebx + 0x60] ; VA=005F429D
c3_at 0x328b, 5, call near 0x89df30 ; VA=005F42A0
c3_at 0x3290, 4, mov dword [byte esp + 8], eax ; VA=005F42A5
c3_at 0x3294, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F42A9
c3_at 0x3296, 3, mov eax, dword [byte ebx + 0x60] ; VA=005F42AB
c3_at 0x3299, 5, call near 0x89df30 ; VA=005F42AE
c3_at 0x329e, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F42B3
c3_at 0x32a0, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F42B5
c3_at 0x32a2, 3, mov eax, dword [byte ebx + 0x60] ; VA=005F42B7
c3_at 0x32a5, 5, call near 0x89e030 ; VA=005F42BA
c3_at 0x32aa, 4, mov ecx, dword [byte esp + 8] ; VA=005F42BF
c3_at 0x32ae, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F42C3
c3_at 0x32b0, 3, mov eax, dword [byte ebx + 0x60] ; VA=005F42C5
c3_at 0x32b3, 5, call near 0x89e030 ; VA=005F42C8
c3_at 0x32b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F42CD
c3_at 0x32ba, 5, call near 0x4c9d90 ; VA=005F42CF
c3_at 0x32bf, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F42D4
c3_at 0x32c1, 1, dec ecx ; VA=005F42D6
c3_at 0x32c2, 3, lea eax, [byte esi + 1] ; VA=005F42D7
c3_at 0x32c5, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F42DA
c3_at 0x32c7, 5, call near 0x4a6e54 ; VA=005F42DC
c3_at 0x32cc, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F42E1
c3_at 0x32ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F42E3
c3_at 0x32d0, 5, call near 0x4c9d90 ; VA=005F42E5
c3_at 0x32d5, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F42EA
c3_at 0x32d7, 1, dec ecx ; VA=005F42EC
c3_at 0x32d8, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F42ED
c3_at 0x32da, 1, dec eax ; VA=005F42EF
c3_at 0x32db, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F42F0
c3_at 0x32dd, 5, call near 0x4a6e54 ; VA=005F42F2
c3_at 0x32e2, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=005F42F7
c3_at 0x32e4, 2, c3rr 0x3b, edi, esi ; cmp edi, esi ; VA=005F42F9
c3_at 0x32e6, 6, jge near 0x5f41e0 ; VA=005F42FB
c3_at 0x32ec, 3, cmp edi, dword [esp] ; VA=005F4301
c3_at 0x32ef, 2, jle short 0x5f4312 ; VA=005F4304
c3_at 0x32f1, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F4306
c3_at 0x32f3, 3, mov edx, dword [esp] ; VA=005F4308
c3_at 0x32f6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F430B
c3_at 0x32f8, 5, call near 0x5f4140 ; VA=005F430D
c3_at 0x32fd, 3, mov dword [esp], esi ; VA=005F4312
c3_at 0x3300, 4, cmp esi, dword [byte esp + 4] ; VA=005F4315
c3_at 0x3304, 6, jl near 0x5f415e ; VA=005F4319
c3_at 0x330a, 3, add esp, strict byte 0xc ; VA=005F431F
c3_at 0x330d, 1, pop ebp ; VA=005F4322
c3_at 0x330e, 1, pop edi ; VA=005F4323
c3_at 0x330f, 1, pop esi ; VA=005F4324
c3_at 0x3310, 1, pop ebx ; VA=005F4325
c3_at 0x3311, 1, ret ; VA=005F4326
opaque 0x3312, 0x1f3727, 0x1
c3_at 0x3313, 1, push ebp ; VA=005F4328
c3_at 0x3314, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F4329
c3_at 0x3316, 3, add esp, strict byte -0xc ; VA=005F432B
c3_at 0x3319, 1, push ebx ; VA=005F432E
c3_at 0x331a, 1, push esi ; VA=005F432F
c3_at 0x331b, 1, push edi ; VA=005F4330
c3_at 0x331c, 3, mov byte [byte ebp - 9], cl ; VA=005F4331
c3_at 0x331f, 3, mov dword [byte ebp - 8], edx ; VA=005F4334
c3_at 0x3322, 3, mov dword [byte ebp - 4], eax ; VA=005F4337
c3_at 0x3325, 3, mov eax, dword [byte ebp - 4] ; VA=005F433A
c3_at 0x3328, 3, mov eax, dword [byte eax + 0x5c] ; VA=005F433D
c3_at 0x332b, 5, call near 0x4cfef4 ; VA=005F4340
c3_at 0x3330, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F4345
c3_at 0x3332, 1, push ebp ; VA=005F4347
c3_at 0x3333, 5, push strict dword 0x5f4388 ; VA=005F4348
c3_at 0x3338, 3, push dword fs:[eax] ; VA=005F434D
c3_at 0x333b, 3, mov dword fs:[eax], esp ; VA=005F4350
c3_at 0x333e, 3, mov edx, dword [byte ebp - 8] ; VA=005F4353
c3_at 0x3341, 3, mov eax, dword [byte ebp - 4] ; VA=005F4356
c3_at 0x3344, 5, call near 0x5f40e4 ; VA=005F4359
c3_at 0x3349, 3, mov eax, dword [byte ebp - 4] ; VA=005F435E
c3_at 0x334c, 5, call near 0x4c9d90 ; VA=005F4361
c3_at 0x3351, 1, dec eax ; VA=005F4366
c3_at 0x3352, 2, jle short 0x5f437e ; VA=005F4367
c3_at 0x3354, 3, mov eax, dword [byte ebp - 4] ; VA=005F4369
c3_at 0x3357, 5, call near 0x4c9d90 ; VA=005F436C
c3_at 0x335c, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F4371
c3_at 0x335e, 1, dec ecx ; VA=005F4373
c3_at 0x335f, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F4374
c3_at 0x3361, 3, mov eax, dword [byte ebp - 4] ; VA=005F4376
c3_at 0x3364, 5, call near 0x5f4140 ; VA=005F4379
c3_at 0x3369, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F437E
c3_at 0x336b, 1, pop edx ; VA=005F4380
c3_at 0x336c, 1, pop ecx ; VA=005F4381
c3_at 0x336d, 1, pop ecx ; VA=005F4382
c3_at 0x336e, 3, mov dword fs:[eax], edx ; VA=005F4383
c3_at 0x3371, 2, jmp short 0x5f4392 ; VA=005F4386
opaque 0x3373, 0x1f3788, 0xa
c3_at 0x337d, 3, mov eax, dword [byte ebp - 4] ; VA=005F4392
c3_at 0x3380, 3, mov eax, dword [byte eax + 0x5c] ; VA=005F4395
c3_at 0x3383, 5, call near 0x4cfef8 ; VA=005F4398
c3_at 0x3388, 3, mov al, byte [byte ebp + 8] ; VA=005F439D
c3_at 0x338b, 1, push eax ; VA=005F43A0
c3_at 0x338c, 3, mov edx, dword [byte ebp - 8] ; VA=005F43A1
c3_at 0x338f, 3, mov cl, byte [byte ebp - 9] ; VA=005F43A4
c3_at 0x3392, 3, mov eax, dword [byte ebp - 4] ; VA=005F43A7
c3_at 0x3395, 5, call near 0x869330 ; VA=005F43AA
c3_at 0x339a, 1, pop edi ; VA=005F43AF
c3_at 0x339b, 1, pop esi ; VA=005F43B0
c3_at 0x339c, 1, pop ebx ; VA=005F43B1
c3_at 0x339d, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005F43B2
c3_at 0x339f, 1, pop ebp ; VA=005F43B4
c3_at 0x33a0, 3, ret 4 ; VA=005F43B5
c3_at 0x33a3, 1, push ebp ; VA=005F43B8
c3_at 0x33a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F43B9
c3_at 0x33a6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F43BB
c3_at 0x33a8, 1, push ebp ; VA=005F43BD
c3_at 0x33a9, 5, push strict dword 0x5f43dd ; VA=005F43BE
c3_at 0x33ae, 3, push dword fs:[eax] ; VA=005F43C3
c3_at 0x33b1, 3, mov dword fs:[eax], esp ; VA=005F43C6
c3_at 0x33b4, 6, inc dword [dword 0x9043cc] ; VA=005F43C9
c3_at 0x33ba, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F43CF
c3_at 0x33bc, 1, pop edx ; VA=005F43D1
c3_at 0x33bd, 1, pop ecx ; VA=005F43D2
c3_at 0x33be, 1, pop ecx ; VA=005F43D3
c3_at 0x33bf, 3, mov dword fs:[eax], edx ; VA=005F43D4
c3_at 0x33c2, 5, push strict dword 0x5f43e4 ; VA=005F43D7
c3_at 0x33c7, 1, ret ; VA=005F43DC
c3_at 0x33c8, 5, jmp near 0x404d1c ; VA=005F43DD
c3_at 0x33cd, 2, jmp short 0x5f43dc ; VA=005F43E2
c3_at 0x33cf, 1, pop ebp ; VA=005F43E4
c3_at 0x33d0, 1, ret ; VA=005F43E5
opaque 0x33d1, 0x1f37e6, 0x486
c3_at 0x3857, 5, mov eax, dword [dword 0x9043d4] ; VA=005F486C
c3_at 0x385c, 1, ret ; VA=005F4871
opaque 0x385d, 0x1f3c72, 0x346
c3_at 0x3ba3, 1, push ebx ; VA=005F4BB8
c3_at 0x3ba4, 1, push esi ; VA=005F4BB9
c3_at 0x3ba5, 1, push ecx ; VA=005F4BBA
c3_at 0x3ba6, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F4BBB
c3_at 0x3ba8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F4BBD
c3_at 0x3baa, 6, add esi, dword [dword ebx + 0x190] ; VA=005F4BBF
c3_at 0x3bb0, 3, mov dword [esp], esi ; VA=005F4BC5
c3_at 0x3bb3, 3, fild dword [esp] ; VA=005F4BC8
c3_at 0x3bb6, 3, mov eax, dword [byte ebx + 0x44] ; VA=005F4BCB
c3_at 0x3bb9, 3, fsub dword [byte eax + 0x20] ; VA=005F4BCE
c3_at 0x3bbc, 6, fild dword [dword ebx + 0x27c] ; VA=005F4BD1
c3_at 0x3bc2, 6, fmul dword [dword ebx + 0xf8] ; VA=005F4BD7
c3_at 0x3bc8, 2, fdivp st1 ; VA=005F4BDD
c3_at 0x3bca, 3, add esp, strict byte -4 ; VA=005F4BDF
c3_at 0x3bcd, 3, fstp dword [esp] ; VA=005F4BE2
c3_at 0x3bd0, 1, wait ; VA=005F4BE5
c3_at 0x3bd1, 5, call near 0x4a698c ; VA=005F4BE6
c3_at 0x3bd6, 6, add eax, dword [dword ebx + 0x278] ; VA=005F4BEB
c3_at 0x3bdc, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F4BF1
c3_at 0x3bde, 6, mov eax, dword [dword ebx + 0x278] ; VA=005F4BF3
c3_at 0x3be4, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F4BF9
c3_at 0x3be6, 2, jge short 0x5f4c01 ; VA=005F4BFB
c3_at 0x3be8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F4BFD
c3_at 0x3bea, 2, jmp short 0x5f4c10 ; VA=005F4BFF
c3_at 0x3bec, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F4C01
c3_at 0x3bee, 6, add edx, dword [dword ebx + 0x274] ; VA=005F4C03
c3_at 0x3bf4, 1, dec edx ; VA=005F4C09
c3_at 0x3bf5, 2, c3rr 0x3b, esi, edx ; cmp esi, edx ; VA=005F4C0A
c3_at 0x3bf7, 2, jle short 0x5f4c10 ; VA=005F4C0C
c3_at 0x3bf9, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F4C0E
c3_at 0x3bfb, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F4C10
c3_at 0x3bfd, 2, jge short 0x5f4c19 ; VA=005F4C12
c3_at 0x3bff, 3, or esi, strict byte 0xffffffff ; VA=005F4C14
c3_at 0x3c02, 2, jmp short 0x5f4c2e ; VA=005F4C17
c3_at 0x3c04, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F4C19
c3_at 0x3c06, 5, call near 0x5f5ae4 ; VA=005F4C1B
c3_at 0x3c0b, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F4C20
c3_at 0x3c0d, 2, jl short 0x5f4c2e ; VA=005F4C22
c3_at 0x3c0f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F4C24
c3_at 0x3c11, 5, call near 0x5f5ae4 ; VA=005F4C26
c3_at 0x3c16, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F4C2B
c3_at 0x3c18, 1, dec esi ; VA=005F4C2D
c3_at 0x3c19, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F4C2E
c3_at 0x3c1b, 1, pop edx ; VA=005F4C30
c3_at 0x3c1c, 1, pop esi ; VA=005F4C31
c3_at 0x3c1d, 1, pop ebx ; VA=005F4C32
c3_at 0x3c1e, 1, ret ; VA=005F4C33
c3_at 0x3c1f, 1, push ebp ; VA=005F4C34
c3_at 0x3c20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F4C35
c3_at 0x3c22, 3, add esp, strict byte -0x34 ; VA=005F4C37
c3_at 0x3c25, 1, push ebx ; VA=005F4C3A
c3_at 0x3c26, 1, push esi ; VA=005F4C3B
c3_at 0x3c27, 1, push edi ; VA=005F4C3C
c3_at 0x3c28, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005F4C3D
c3_at 0x3c2a, 3, mov dword [byte ebp - 0x34], ebx ; VA=005F4C3F
c3_at 0x3c2d, 3, mov dword [byte ebp - 0x30], ebx ; VA=005F4C42
c3_at 0x3c30, 2, c3rr 0x8b, esi, ecx ; mov esi, ecx ; VA=005F4C45
c3_at 0x3c32, 3, lea edi, [byte ebp - 0x1c] ; VA=005F4C47
c3_at 0x3c35, 1, db 0xa5 ; VA=005F4C4A OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3c36, 1, db 0xa5 ; VA=005F4C4B OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3c37, 1, db 0xa5 ; VA=005F4C4C OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3c38, 1, db 0xa5 ; VA=005F4C4D OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3c39, 3, mov dword [byte ebp - 4], edx ; VA=005F4C4E
c3_at 0x3c3c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F4C51
c3_at 0x3c3e, 3, mov eax, dword [byte ebp + 8] ; VA=005F4C53
c3_at 0x3c41, 5, call near 0x4058b0 ; VA=005F4C56
c3_at 0x3c46, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F4C5B
c3_at 0x3c48, 1, push ebp ; VA=005F4C5D
c3_at 0x3c49, 5, push strict dword 0x5f4e37 ; VA=005F4C5E
c3_at 0x3c4e, 3, push dword fs:[eax] ; VA=005F4C63
c3_at 0x3c51, 3, mov dword fs:[eax], esp ; VA=005F4C66
c3_at 0x3c54, 6, mov eax, dword [dword esi + 0x2b0] ; VA=005F4C69
c3_at 0x3c5a, 4, cmp dword [byte eax + 0xc], strict byte 0 ; VA=005F4C6F
c3_at 0x3c5e, 6, jle near 0x5f4ded ; VA=005F4C73
c3_at 0x3c64, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F4C79
c3_at 0x3c66, 3, mov dword [byte ebp - 8], eax ; VA=005F4C7B
c3_at 0x3c69, 5, mov edi, strict dword 1 ; VA=005F4C7E
c3_at 0x3c6e, 5, mov ecx, strict dword 1 ; VA=005F4C83
c3_at 0x3c73, 3, mov edx, dword [byte ebp + 8] ; VA=005F4C88
c3_at 0x3c76, 5, mov eax, strict dword 0x5f4e50 ; VA=005F4C8B
c3_at 0x3c7b, 5, call near 0x414a6c ; VA=005F4C90
c3_at 0x3c80, 3, mov dword [byte ebp - 0xc], eax ; VA=005F4C95
c3_at 0x3c83, 5, jmp near 0x5f4dce ; VA=005F4C98
c3_at 0x3c88, 4, cmp dword [byte ebp - 0xc], strict byte 1 ; VA=005F4C9D
c3_at 0x3c8c, 2, jge short 0x5f4caf ; VA=005F4CA1
c3_at 0x3c8e, 3, mov eax, dword [byte ebp + 8] ; VA=005F4CA3
c3_at 0x3c91, 5, call near 0x4056c0 ; VA=005F4CA6
c3_at 0x3c96, 1, inc eax ; VA=005F4CAB
c3_at 0x3c97, 3, mov dword [byte ebp - 0xc], eax ; VA=005F4CAC
c3_at 0x3c9a, 3, mov edx, dword [byte ebp - 8] ; VA=005F4CAF
c3_at 0x3c9d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F4CB2
c3_at 0x3c9f, 5, call near 0x5f6178 ; VA=005F4CB4
c3_at 0x3ca4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F4CB9
c3_at 0x3ca6, 3, fld dword [byte ebx + 4] ; VA=005F4CBB
c3_at 0x3ca9, 3, fmul dword [byte ebp - 0x1c] ; VA=005F4CBE
c3_at 0x3cac, 3, fstp dword [byte ebp - 0x2c] ; VA=005F4CC1
c3_at 0x3caf, 1, wait ; VA=005F4CC4
c3_at 0x3cb0, 3, fld dword [byte ebx + 8] ; VA=005F4CC5
c3_at 0x3cb3, 3, fmul dword [byte ebp - 0x18] ; VA=005F4CC8
c3_at 0x3cb6, 3, fstp dword [byte ebp - 0x28] ; VA=005F4CCB
c3_at 0x3cb9, 1, wait ; VA=005F4CCE
c3_at 0x3cba, 3, fld dword [byte ebx + 0xc] ; VA=005F4CCF
c3_at 0x3cbd, 3, fmul dword [byte ebp - 0x14] ; VA=005F4CD2
c3_at 0x3cc0, 3, fstp dword [byte ebp - 0x24] ; VA=005F4CD5
c3_at 0x3cc3, 1, wait ; VA=005F4CD8
c3_at 0x3cc4, 3, fld dword [byte ebx + 0x10] ; VA=005F4CD9
c3_at 0x3cc7, 3, fmul dword [byte ebp - 0x10] ; VA=005F4CDC
c3_at 0x3cca, 3, fstp dword [byte ebp - 0x20] ; VA=005F4CDF
c3_at 0x3ccd, 1, wait ; VA=005F4CE2
c3_at 0x3cce, 4, cmp byte [byte ebx + 0x18], strict byte 0 ; VA=005F4CE3
c3_at 0x3cd2, 2, jne short 0x5f4d27 ; VA=005F4CE7
c3_at 0x3cd4, 3, push dword [byte ebp + 0x10] ; VA=005F4CE9
c3_at 0x3cd7, 3, push dword [byte ebp + 0xc] ; VA=005F4CEC
c3_at 0x3cda, 3, lea eax, [byte ebp - 0x30] ; VA=005F4CEF
c3_at 0x3cdd, 1, push eax ; VA=005F4CF2
c3_at 0x3cde, 3, mov ecx, dword [byte ebp - 0xc] ; VA=005F4CF3
c3_at 0x3ce1, 2, c3rr 0x2b, ecx, edi ; sub ecx, edi ; VA=005F4CF6
c3_at 0x3ce3, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F4CF8
c3_at 0x3ce5, 3, mov eax, dword [byte ebp + 8] ; VA=005F4CFA
c3_at 0x3ce8, 5, call near 0x405920 ; VA=005F4CFD
c3_at 0x3ced, 3, mov eax, dword [byte ebp - 0x30] ; VA=005F4D02
c3_at 0x3cf0, 1, push eax ; VA=005F4D05
c3_at 0x3cf1, 3, mov eax, dword [byte ebx + 0x14] ; VA=005F4D06
c3_at 0x3cf4, 1, push eax ; VA=005F4D09
c3_at 0x3cf5, 6, mov eax, dword [dword esi + 0x27c] ; VA=005F4D0A
c3_at 0x3cfb, 1, push eax ; VA=005F4D10
c3_at 0x3cfc, 2, push strict byte 0 ; VA=005F4D11
c3_at 0x3cfe, 2, push strict byte 0 ; VA=005F4D13
c3_at 0x3d00, 3, mov edx, dword [byte ebp - 4] ; VA=005F4D15
c3_at 0x3d03, 3, lea ecx, [byte ebp - 0x2c] ; VA=005F4D18
c3_at 0x3d06, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F4D1B
c3_at 0x3d08, 2, mov edi, dword [eax] ; VA=005F4D1D
c3_at 0x3d0a, 6, call dword [dword edi + 0x148] ; VA=005F4D1F
c3_at 0x3d10, 2, jmp short 0x5f4d99 ; VA=005F4D25
c3_at 0x3d12, 3, lea eax, [byte ebp - 0x34] ; VA=005F4D27
c3_at 0x3d15, 1, push eax ; VA=005F4D2A
c3_at 0x3d16, 3, mov ecx, dword [byte ebp - 0xc] ; VA=005F4D2B
c3_at 0x3d19, 2, c3rr 0x2b, ecx, edi ; sub ecx, edi ; VA=005F4D2E
c3_at 0x3d1b, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F4D30
c3_at 0x3d1d, 3, mov eax, dword [byte ebp + 8] ; VA=005F4D32
c3_at 0x3d20, 5, call near 0x405920 ; VA=005F4D35
c3_at 0x3d25, 3, mov eax, dword [byte ebp - 0x34] ; VA=005F4D3A
c3_at 0x3d28, 1, push eax ; VA=005F4D3D
c3_at 0x3d29, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F4D3E
c3_at 0x3d2b, 5, call near 0x86c8c4 ; VA=005F4D40
c3_at 0x3d30, 3, mov eax, dword [byte eax + 0x34] ; VA=005F4D45
c3_at 0x3d33, 1, pop edx ; VA=005F4D48
c3_at 0x3d34, 5, call near 0x4f0d48 ; VA=005F4D49
c3_at 0x3d39, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F4D4E
c3_at 0x3d3b, 2, je short 0x5f4d99 ; VA=005F4D50
c3_at 0x3d3d, 3, lea edx, [byte ebp - 0x2c] ; VA=005F4D52
c3_at 0x3d40, 1, push edx ; VA=005F4D55
c3_at 0x3d41, 6, fild dword [dword esi + 0x18c] ; VA=005F4D56
c3_at 0x3d47, 3, fadd dword [byte ebp + 0x10] ; VA=005F4D5C
c3_at 0x3d4a, 3, add esp, strict byte -4 ; VA=005F4D5F
c3_at 0x3d4d, 3, fstp dword [esp] ; VA=005F4D62
c3_at 0x3d50, 1, wait ; VA=005F4D65
c3_at 0x3d51, 6, fild dword [dword esi + 0x190] ; VA=005F4D66
c3_at 0x3d57, 3, fadd dword [byte ebp + 0xc] ; VA=005F4D6C
c3_at 0x3d5a, 3, add esp, strict byte -4 ; VA=005F4D6F
c3_at 0x3d5d, 3, fstp dword [esp] ; VA=005F4D72
c3_at 0x3d60, 1, wait ; VA=005F4D75
c3_at 0x3d61, 3, fild dword [byte ebx + 0x14] ; VA=005F4D76
c3_at 0x3d64, 3, add esp, strict byte -4 ; VA=005F4D79
c3_at 0x3d67, 3, fstp dword [esp] ; VA=005F4D7C
c3_at 0x3d6a, 1, wait ; VA=005F4D7F
c3_at 0x3d6b, 6, fild dword [dword esi + 0x27c] ; VA=005F4D80
c3_at 0x3d71, 3, add esp, strict byte -4 ; VA=005F4D86
c3_at 0x3d74, 3, fstp dword [esp] ; VA=005F4D89
c3_at 0x3d77, 1, wait ; VA=005F4D8C
c3_at 0x3d78, 3, mov edx, dword [byte ebp - 4] ; VA=005F4D8D
c3_at 0x3d7b, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F4D90
c3_at 0x3d7d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F4D92
c3_at 0x3d7f, 5, call near 0x86ca14 ; VA=005F4D94
c3_at 0x3d84, 3, fild dword [byte ebx + 0x14] ; VA=005F4D99
c3_at 0x3d87, 3, fadd dword [byte ebp + 0x10] ; VA=005F4D9C
c3_at 0x3d8a, 3, fstp dword [byte ebp + 0x10] ; VA=005F4D9F
c3_at 0x3d8d, 1, wait ; VA=005F4DA2
c3_at 0x3d8e, 3, mov edi, dword [byte ebp - 0xc] ; VA=005F4DA3
c3_at 0x3d91, 1, inc edi ; VA=005F4DA6
c3_at 0x3d92, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F4DA7
c3_at 0x3d94, 3, mov edx, dword [byte ebp + 8] ; VA=005F4DA9
c3_at 0x3d97, 5, mov eax, strict dword 0x5f4e50 ; VA=005F4DAC
c3_at 0x3d9c, 5, call near 0x414a6c ; VA=005F4DB1
c3_at 0x3da1, 3, mov dword [byte ebp - 0xc], eax ; VA=005F4DB6
c3_at 0x3da4, 3, inc dword [byte ebp - 8] ; VA=005F4DB9
c3_at 0x3da7, 6, mov eax, dword [dword esi + 0x2b0] ; VA=005F4DBC
c3_at 0x3dad, 3, mov eax, dword [byte eax + 0xc] ; VA=005F4DC2
c3_at 0x3db0, 3, cmp eax, dword [byte ebp - 8] ; VA=005F4DC5
c3_at 0x3db3, 2, jg short 0x5f4dce ; VA=005F4DC8
c3_at 0x3db5, 1, dec eax ; VA=005F4DCA
c3_at 0x3db6, 3, mov dword [byte ebp - 8], eax ; VA=005F4DCB
c3_at 0x3db9, 3, mov eax, dword [byte ebp + 8] ; VA=005F4DCE
c3_at 0x3dbc, 5, call near 0x4056c0 ; VA=005F4DD1
c3_at 0x3dc1, 3, cmp eax, dword [byte ebp - 0xc] ; VA=005F4DD6
c3_at 0x3dc4, 2, jl short 0x5f4e14 ; VA=005F4DD9
c3_at 0x3dc6, 3, mov eax, dword [byte ebp + 8] ; VA=005F4DDB
c3_at 0x3dc9, 5, call near 0x4056c0 ; VA=005F4DDE
c3_at 0x3dce, 2, c3rr 0x3b, edi, eax ; cmp edi, eax ; VA=005F4DE3
c3_at 0x3dd0, 6, jl near 0x5f4c9d ; VA=005F4DE5
c3_at 0x3dd6, 2, jmp short 0x5f4e14 ; VA=005F4DEB
c3_at 0x3dd8, 3, push dword [byte ebp + 0x10] ; VA=005F4DED
c3_at 0x3ddb, 3, push dword [byte ebp + 0xc] ; VA=005F4DF0
c3_at 0x3dde, 3, mov eax, dword [byte ebp + 8] ; VA=005F4DF3
c3_at 0x3de1, 1, push eax ; VA=005F4DF6
c3_at 0x3de2, 2, push strict byte -1 ; VA=005F4DF7
c3_at 0x3de4, 6, mov eax, dword [dword esi + 0x27c] ; VA=005F4DF9
c3_at 0x3dea, 1, push eax ; VA=005F4DFF
c3_at 0x3deb, 2, push strict byte 0 ; VA=005F4E00
c3_at 0x3ded, 2, push strict byte 0 ; VA=005F4E02
c3_at 0x3def, 3, mov edx, dword [byte ebp - 4] ; VA=005F4E04
c3_at 0x3df2, 3, lea ecx, [byte ebp - 0x1c] ; VA=005F4E07
c3_at 0x3df5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F4E0A
c3_at 0x3df7, 2, mov ebx, dword [eax] ; VA=005F4E0C
c3_at 0x3df9, 6, call dword [dword ebx + 0x148] ; VA=005F4E0E
c3_at 0x3dff, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F4E14
c3_at 0x3e01, 1, pop edx ; VA=005F4E16
c3_at 0x3e02, 1, pop ecx ; VA=005F4E17
c3_at 0x3e03, 1, pop ecx ; VA=005F4E18
c3_at 0x3e04, 3, mov dword fs:[eax], edx ; VA=005F4E19
c3_at 0x3e07, 5, push strict dword 0x5f4e3e ; VA=005F4E1C
c3_at 0x3e0c, 3, lea eax, [byte ebp - 0x34] ; VA=005F4E21
c3_at 0x3e0f, 5, mov edx, strict dword 2 ; VA=005F4E24
c3_at 0x3e14, 5, call near 0x405424 ; VA=005F4E29
c3_at 0x3e19, 3, lea eax, [byte ebp + 8] ; VA=005F4E2E
c3_at 0x3e1c, 5, call near 0x405400 ; VA=005F4E31
c3_at 0x3e21, 1, ret ; VA=005F4E36
opaque 0x3e22, 0x1f4237, 0x1d
c3_at 0x3e3f, 1, push ebp ; VA=005F4E54
c3_at 0x3e40, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F4E55
c3_at 0x3e42, 3, add esp, strict byte -0x38 ; VA=005F4E57
c3_at 0x3e45, 1, push ebx ; VA=005F4E5A
c3_at 0x3e46, 1, push esi ; VA=005F4E5B
c3_at 0x3e47, 1, push edi ; VA=005F4E5C
c3_at 0x3e48, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005F4E5D
c3_at 0x3e4a, 3, mov dword [byte ebp - 0x34], ebx ; VA=005F4E5F
c3_at 0x3e4d, 3, mov dword [byte ebp - 0x38], ebx ; VA=005F4E62
c3_at 0x3e50, 3, mov dword [byte ebp - 0x30], ebx ; VA=005F4E65
c3_at 0x3e53, 2, c3rr 0x8b, esi, ecx ; mov esi, ecx ; VA=005F4E68
c3_at 0x3e55, 3, lea edi, [byte ebp - 0x1c] ; VA=005F4E6A
c3_at 0x3e58, 1, db 0xa5 ; VA=005F4E6D OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3e59, 1, db 0xa5 ; VA=005F4E6E OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3e5a, 1, db 0xa5 ; VA=005F4E6F OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3e5b, 1, db 0xa5 ; VA=005F4E70 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x3e5c, 3, mov dword [byte ebp - 4], edx ; VA=005F4E71
c3_at 0x3e5f, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F4E74
c3_at 0x3e61, 3, lea eax, [byte ebp + 8] ; VA=005F4E76
c3_at 0x3e64, 5, call near 0x406134 ; VA=005F4E79
c3_at 0x3e69, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F4E7E
c3_at 0x3e6b, 1, push ebp ; VA=005F4E80
c3_at 0x3e6c, 5, push strict dword 0x5f5070 ; VA=005F4E81
c3_at 0x3e71, 3, push dword fs:[eax] ; VA=005F4E86
c3_at 0x3e74, 3, mov dword fs:[eax], esp ; VA=005F4E89
c3_at 0x3e77, 6, mov eax, dword [dword esi + 0x2b0] ; VA=005F4E8C
c3_at 0x3e7d, 4, cmp dword [byte eax + 0xc], strict byte 0 ; VA=005F4E92
c3_at 0x3e81, 6, jle near 0x5f501b ; VA=005F4E96
c3_at 0x3e87, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F4E9C
c3_at 0x3e89, 3, mov dword [byte ebp - 8], eax ; VA=005F4E9E
c3_at 0x3e8c, 5, mov edi, strict dword 1 ; VA=005F4EA1
c3_at 0x3e91, 5, mov ecx, strict dword 1 ; VA=005F4EA6
c3_at 0x3e96, 3, mov edx, dword [byte ebp + 8] ; VA=005F4EAB
c3_at 0x3e99, 5, mov eax, strict dword 0x5f5084 ; VA=005F4EAE
c3_at 0x3e9e, 5, call near 0x53e038 ; VA=005F4EB3
c3_at 0x3ea3, 3, mov dword [byte ebp - 0xc], eax ; VA=005F4EB8
c3_at 0x3ea6, 5, jmp near 0x5f4ffc ; VA=005F4EBB
c3_at 0x3eab, 4, cmp dword [byte ebp - 0xc], strict byte 1 ; VA=005F4EC0
c3_at 0x3eaf, 2, jge short 0x5f4ed2 ; VA=005F4EC4
c3_at 0x3eb1, 3, mov eax, dword [byte ebp + 8] ; VA=005F4EC6
c3_at 0x3eb4, 5, call near 0x405d84 ; VA=005F4EC9
c3_at 0x3eb9, 1, inc eax ; VA=005F4ECE
c3_at 0x3eba, 3, mov dword [byte ebp - 0xc], eax ; VA=005F4ECF
c3_at 0x3ebd, 3, mov edx, dword [byte ebp - 8] ; VA=005F4ED2
c3_at 0x3ec0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F4ED5
c3_at 0x3ec2, 5, call near 0x5f6178 ; VA=005F4ED7
c3_at 0x3ec7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F4EDC
c3_at 0x3ec9, 3, fld dword [byte ebx + 4] ; VA=005F4EDE
c3_at 0x3ecc, 3, fmul dword [byte ebp - 0x1c] ; VA=005F4EE1
c3_at 0x3ecf, 3, fstp dword [byte ebp - 0x2c] ; VA=005F4EE4
c3_at 0x3ed2, 1, wait ; VA=005F4EE7
c3_at 0x3ed3, 3, fld dword [byte ebx + 8] ; VA=005F4EE8
c3_at 0x3ed6, 3, fmul dword [byte ebp - 0x18] ; VA=005F4EEB
c3_at 0x3ed9, 3, fstp dword [byte ebp - 0x28] ; VA=005F4EEE
c3_at 0x3edc, 1, wait ; VA=005F4EF1
c3_at 0x3edd, 3, fld dword [byte ebx + 0xc] ; VA=005F4EF2
c3_at 0x3ee0, 3, fmul dword [byte ebp - 0x14] ; VA=005F4EF5
c3_at 0x3ee3, 3, fstp dword [byte ebp - 0x24] ; VA=005F4EF8
c3_at 0x3ee6, 1, wait ; VA=005F4EFB
c3_at 0x3ee7, 3, fld dword [byte ebx + 0x10] ; VA=005F4EFC
c3_at 0x3eea, 3, fmul dword [byte ebp - 0x10] ; VA=005F4EFF
c3_at 0x3eed, 3, fstp dword [byte ebp - 0x20] ; VA=005F4F02
c3_at 0x3ef0, 1, wait ; VA=005F4F05
c3_at 0x3ef1, 4, cmp byte [byte ebx + 0x18], strict byte 0 ; VA=005F4F06
c3_at 0x3ef5, 2, jne short 0x5f4f4a ; VA=005F4F0A
c3_at 0x3ef7, 3, push dword [byte ebp + 0x10] ; VA=005F4F0C
c3_at 0x3efa, 3, push dword [byte ebp + 0xc] ; VA=005F4F0F
c3_at 0x3efd, 3, lea eax, [byte ebp - 0x30] ; VA=005F4F12
c3_at 0x3f00, 1, push eax ; VA=005F4F15
c3_at 0x3f01, 3, mov ecx, dword [byte ebp - 0xc] ; VA=005F4F16
c3_at 0x3f04, 2, c3rr 0x2b, ecx, edi ; sub ecx, edi ; VA=005F4F19
c3_at 0x3f06, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F4F1B
c3_at 0x3f08, 3, mov eax, dword [byte ebp + 8] ; VA=005F4F1D
c3_at 0x3f0b, 5, call near 0x53e0a4 ; VA=005F4F20
c3_at 0x3f10, 3, mov eax, dword [byte ebp - 0x30] ; VA=005F4F25
c3_at 0x3f13, 1, push eax ; VA=005F4F28
c3_at 0x3f14, 3, mov eax, dword [byte ebx + 0x14] ; VA=005F4F29
c3_at 0x3f17, 1, push eax ; VA=005F4F2C
c3_at 0x3f18, 6, mov eax, dword [dword esi + 0x27c] ; VA=005F4F2D
c3_at 0x3f1e, 1, push eax ; VA=005F4F33
c3_at 0x3f1f, 2, push strict byte 0 ; VA=005F4F34
c3_at 0x3f21, 2, push strict byte 0 ; VA=005F4F36
c3_at 0x3f23, 3, mov edx, dword [byte ebp - 4] ; VA=005F4F38
c3_at 0x3f26, 3, lea ecx, [byte ebp - 0x2c] ; VA=005F4F3B
c3_at 0x3f29, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F4F3E
c3_at 0x3f2b, 2, mov edi, dword [eax] ; VA=005F4F40
c3_at 0x3f2d, 6, call dword [dword edi + 0x14c] ; VA=005F4F42
c3_at 0x3f33, 2, jmp short 0x5f4fc7 ; VA=005F4F48
c3_at 0x3f35, 3, lea eax, [byte ebp - 0x38] ; VA=005F4F4A
c3_at 0x3f38, 1, push eax ; VA=005F4F4D
c3_at 0x3f39, 3, mov ecx, dword [byte ebp - 0xc] ; VA=005F4F4E
c3_at 0x3f3c, 2, c3rr 0x2b, ecx, edi ; sub ecx, edi ; VA=005F4F51
c3_at 0x3f3e, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F4F53
c3_at 0x3f40, 3, mov eax, dword [byte ebp + 8] ; VA=005F4F55
c3_at 0x3f43, 5, call near 0x53e0a4 ; VA=005F4F58
c3_at 0x3f48, 3, mov edx, dword [byte ebp - 0x38] ; VA=005F4F5D
c3_at 0x3f4b, 3, lea eax, [byte ebp - 0x34] ; VA=005F4F60
c3_at 0x3f4e, 5, call near 0x405688 ; VA=005F4F63
c3_at 0x3f53, 3, mov eax, dword [byte ebp - 0x34] ; VA=005F4F68
c3_at 0x3f56, 1, push eax ; VA=005F4F6B
c3_at 0x3f57, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F4F6C
c3_at 0x3f59, 5, call near 0x86c8c4 ; VA=005F4F6E
c3_at 0x3f5e, 3, mov eax, dword [byte eax + 0x34] ; VA=005F4F73
c3_at 0x3f61, 1, pop edx ; VA=005F4F76
c3_at 0x3f62, 5, call near 0x4f0d48 ; VA=005F4F77
c3_at 0x3f67, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F4F7C
c3_at 0x3f69, 2, je short 0x5f4fc7 ; VA=005F4F7E
c3_at 0x3f6b, 3, lea edx, [byte ebp - 0x2c] ; VA=005F4F80
c3_at 0x3f6e, 1, push edx ; VA=005F4F83
c3_at 0x3f6f, 6, fild dword [dword esi + 0x18c] ; VA=005F4F84
c3_at 0x3f75, 3, fadd dword [byte ebp + 0x10] ; VA=005F4F8A
c3_at 0x3f78, 3, add esp, strict byte -4 ; VA=005F4F8D
c3_at 0x3f7b, 3, fstp dword [esp] ; VA=005F4F90
c3_at 0x3f7e, 1, wait ; VA=005F4F93
c3_at 0x3f7f, 6, fild dword [dword esi + 0x190] ; VA=005F4F94
c3_at 0x3f85, 3, fadd dword [byte ebp + 0xc] ; VA=005F4F9A
c3_at 0x3f88, 3, add esp, strict byte -4 ; VA=005F4F9D
c3_at 0x3f8b, 3, fstp dword [esp] ; VA=005F4FA0
c3_at 0x3f8e, 1, wait ; VA=005F4FA3
c3_at 0x3f8f, 3, fild dword [byte ebx + 0x14] ; VA=005F4FA4
c3_at 0x3f92, 3, add esp, strict byte -4 ; VA=005F4FA7
c3_at 0x3f95, 3, fstp dword [esp] ; VA=005F4FAA
c3_at 0x3f98, 1, wait ; VA=005F4FAD
c3_at 0x3f99, 6, fild dword [dword esi + 0x27c] ; VA=005F4FAE
c3_at 0x3f9f, 3, add esp, strict byte -4 ; VA=005F4FB4
c3_at 0x3fa2, 3, fstp dword [esp] ; VA=005F4FB7
c3_at 0x3fa5, 1, wait ; VA=005F4FBA
c3_at 0x3fa6, 3, mov edx, dword [byte ebp - 4] ; VA=005F4FBB
c3_at 0x3fa9, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F4FBE
c3_at 0x3fab, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F4FC0
c3_at 0x3fad, 5, call near 0x86ca14 ; VA=005F4FC2
c3_at 0x3fb2, 3, fild dword [byte ebx + 0x14] ; VA=005F4FC7
c3_at 0x3fb5, 3, fadd dword [byte ebp + 0x10] ; VA=005F4FCA
c3_at 0x3fb8, 3, fstp dword [byte ebp + 0x10] ; VA=005F4FCD
c3_at 0x3fbb, 1, wait ; VA=005F4FD0
c3_at 0x3fbc, 3, mov edi, dword [byte ebp - 0xc] ; VA=005F4FD1
c3_at 0x3fbf, 1, inc edi ; VA=005F4FD4
c3_at 0x3fc0, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F4FD5
c3_at 0x3fc2, 3, mov edx, dword [byte ebp + 8] ; VA=005F4FD7
c3_at 0x3fc5, 5, mov eax, strict dword 0x5f5084 ; VA=005F4FDA
c3_at 0x3fca, 5, call near 0x53e038 ; VA=005F4FDF
c3_at 0x3fcf, 3, mov dword [byte ebp - 0xc], eax ; VA=005F4FE4
c3_at 0x3fd2, 3, inc dword [byte ebp - 8] ; VA=005F4FE7
c3_at 0x3fd5, 6, mov eax, dword [dword esi + 0x2b0] ; VA=005F4FEA
c3_at 0x3fdb, 3, mov eax, dword [byte eax + 0xc] ; VA=005F4FF0
c3_at 0x3fde, 3, cmp eax, dword [byte ebp - 8] ; VA=005F4FF3
c3_at 0x3fe1, 2, jg short 0x5f4ffc ; VA=005F4FF6
c3_at 0x3fe3, 1, dec eax ; VA=005F4FF8
c3_at 0x3fe4, 3, mov dword [byte ebp - 8], eax ; VA=005F4FF9
c3_at 0x3fe7, 3, mov eax, dword [byte ebp + 8] ; VA=005F4FFC
c3_at 0x3fea, 5, call near 0x405d84 ; VA=005F4FFF
c3_at 0x3fef, 3, cmp eax, dword [byte ebp - 0xc] ; VA=005F5004
c3_at 0x3ff2, 2, jl short 0x5f5042 ; VA=005F5007
c3_at 0x3ff4, 3, mov eax, dword [byte ebp + 8] ; VA=005F5009
c3_at 0x3ff7, 5, call near 0x405d84 ; VA=005F500C
c3_at 0x3ffc, 2, c3rr 0x3b, edi, eax ; cmp edi, eax ; VA=005F5011
c3_at 0x3ffe, 6, jl near 0x5f4ec0 ; VA=005F5013
c3_at 0x4004, 2, jmp short 0x5f5042 ; VA=005F5019
c3_at 0x4006, 3, push dword [byte ebp + 0x10] ; VA=005F501B
c3_at 0x4009, 3, push dword [byte ebp + 0xc] ; VA=005F501E
c3_at 0x400c, 3, mov eax, dword [byte ebp + 8] ; VA=005F5021
c3_at 0x400f, 1, push eax ; VA=005F5024
c3_at 0x4010, 2, push strict byte -1 ; VA=005F5025
c3_at 0x4012, 6, mov eax, dword [dword esi + 0x27c] ; VA=005F5027
c3_at 0x4018, 1, push eax ; VA=005F502D
c3_at 0x4019, 2, push strict byte 0 ; VA=005F502E
c3_at 0x401b, 2, push strict byte 0 ; VA=005F5030
c3_at 0x401d, 3, mov edx, dword [byte ebp - 4] ; VA=005F5032
c3_at 0x4020, 3, lea ecx, [byte ebp - 0x1c] ; VA=005F5035
c3_at 0x4023, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F5038
c3_at 0x4025, 2, mov ebx, dword [eax] ; VA=005F503A
c3_at 0x4027, 6, call dword [dword ebx + 0x14c] ; VA=005F503C
c3_at 0x402d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5042
c3_at 0x402f, 1, pop edx ; VA=005F5044
c3_at 0x4030, 1, pop ecx ; VA=005F5045
c3_at 0x4031, 1, pop ecx ; VA=005F5046
c3_at 0x4032, 3, mov dword fs:[eax], edx ; VA=005F5047
c3_at 0x4035, 5, push strict dword 0x5f5077 ; VA=005F504A
c3_at 0x403a, 3, lea eax, [byte ebp - 0x38] ; VA=005F504F
c3_at 0x403d, 5, call near 0x405b48 ; VA=005F5052
c3_at 0x4042, 3, lea eax, [byte ebp - 0x34] ; VA=005F5057
c3_at 0x4045, 5, call near 0x405400 ; VA=005F505A
c3_at 0x404a, 3, lea eax, [byte ebp - 0x30] ; VA=005F505F
c3_at 0x404d, 5, call near 0x405b48 ; VA=005F5062
c3_at 0x4052, 3, lea eax, [byte ebp + 8] ; VA=005F5067
c3_at 0x4055, 5, call near 0x405b48 ; VA=005F506A
c3_at 0x405a, 1, ret ; VA=005F506F
opaque 0x405b, 0x1f4470, 0x18
c3_at 0x4073, 1, push ebp ; VA=005F5088
c3_at 0x4074, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F5089
c3_at 0x4076, 3, add esp, strict byte -0x18 ; VA=005F508B
c3_at 0x4079, 1, push ebx ; VA=005F508E
c3_at 0x407a, 1, push esi ; VA=005F508F
c3_at 0x407b, 1, push edi ; VA=005F5090
c3_at 0x407c, 3, mov dword [byte ebp - 4], ecx ; VA=005F5091
c3_at 0x407f, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F5094
c3_at 0x4081, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5096
c3_at 0x4083, 3, mov esi, dword [byte ebp + 8] ; VA=005F5098
c3_at 0x4086, 6, cmp esi, dword [dword ebx + 0x278] ; VA=005F509B
c3_at 0x408c, 6, jl near 0x5f5249 ; VA=005F50A1
c3_at 0x4092, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F50A7
c3_at 0x4094, 5, call near 0x5f5ae4 ; VA=005F50A9
c3_at 0x4099, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F50AE
c3_at 0x409b, 1, dec edx ; VA=005F50B0
c3_at 0x409c, 6, mov eax, dword [dword ebx + 0x278] ; VA=005F50B1
c3_at 0x40a2, 6, add eax, dword [dword ebx + 0x274] ; VA=005F50B7
c3_at 0x40a8, 1, dec eax ; VA=005F50BD
c3_at 0x40a9, 5, call near 0x43a13c ; VA=005F50BE
c3_at 0x40ae, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F50C3
c3_at 0x40b0, 6, jg near 0x5f5249 ; VA=005F50C5
c3_at 0x40b6, 6, sub esi, dword [dword ebx + 0x278] ; VA=005F50CB
c3_at 0x40bc, 2, neg esi ; VA=005F50D1
c3_at 0x40be, 7, imul esi, dword [dword ebx + 0x27c] ; VA=005F50D3
c3_at 0x40c5, 6, add esi, dword [dword ebx + 0x190] ; VA=005F50DA
c3_at 0x40cb, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F50E0
c3_at 0x40cd, 3, mov eax, dword [byte ebp - 4] ; VA=005F50E2
c3_at 0x40d0, 5, call near 0x4ef810 ; VA=005F50E5
c3_at 0x40d5, 6, fld dword [dword 0x5f5254] ; VA=005F50EA
c3_at 0x40db, 5, mov eax, dword [dword 0x8fc430] ; VA=005F50F0
c3_at 0x40e0, 2, fsub dword [eax] ; VA=005F50F5
c3_at 0x40e2, 6, fcomp dword [dword ebx + 0xd8] ; VA=005F50F7
c3_at 0x40e8, 2, fnstsw ax ; VA=005F50FD
c3_at 0x40ea, 1, sahf ; VA=005F50FF
c3_at 0x40eb, 6, jbe near 0x5f518d ; VA=005F5100
c3_at 0x40f1, 3, mov eax, dword [byte edi + 0x64] ; VA=005F5106
c3_at 0x40f4, 2, mov dl, strict byte 2 ; VA=005F5109
c3_at 0x40f6, 5, call near 0x88f0f0 ; VA=005F510B
c3_at 0x40fb, 3, mov eax, dword [byte edi + 0x64] ; VA=005F5110
c3_at 0x40fe, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F5113
c3_at 0x4100, 5, call near 0x88f0f0 ; VA=005F5115
c3_at 0x4105, 3, mov eax, dword [byte edi + 0x64] ; VA=005F511A
c3_at 0x4108, 2, mov cl, strict byte 7 ; VA=005F511D
c3_at 0x410a, 2, mov dl, strict byte 6 ; VA=005F511F
c3_at 0x410c, 5, call near 0x88fb78 ; VA=005F5121
c3_at 0x4111, 3, mov eax, dword [byte edi + 0x64] ; VA=005F5126
c3_at 0x4114, 5, mov ecx, strict dword 0x1602 ; VA=005F5129
c3_at 0x4119, 5, mov edx, strict dword 0x408 ; VA=005F512E
c3_at 0x411e, 5, call near 0x88fc8c ; VA=005F5133
c3_at 0x4123, 3, mov eax, dword [byte ebp - 4] ; VA=005F5138
c3_at 0x4126, 4, cmp dword [byte eax + 0x44], strict byte 0 ; VA=005F513B
c3_at 0x412a, 2, je short 0x5f5160 ; VA=005F513F
c3_at 0x412c, 3, mov eax, dword [byte ebp - 4] ; VA=005F5141
c3_at 0x412f, 3, mov eax, dword [byte eax + 0x44] ; VA=005F5144
c3_at 0x4132, 3, mov eax, dword [byte eax + 0x18] ; VA=005F5147
c3_at 0x4135, 3, mov eax, dword [byte eax + 0x18] ; VA=005F514A
c3_at 0x4138, 3, mov eax, dword [byte eax + 0x1c] ; VA=005F514D
c3_at 0x413b, 1, push esi ; VA=005F5150
c3_at 0x413c, 1, push edi ; VA=005F5151
c3_at 0x413d, 3, lea esi, [byte eax + 0x18] ; VA=005F5152
c3_at 0x4140, 3, lea edi, [byte ebp - 0x14] ; VA=005F5155
c3_at 0x4143, 1, db 0xa5 ; VA=005F5158 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4144, 1, db 0xa5 ; VA=005F5159 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4145, 1, db 0xa5 ; VA=005F515A OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4146, 1, db 0xa5 ; VA=005F515B OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4147, 1, pop edi ; VA=005F515C
c3_at 0x4148, 1, pop esi ; VA=005F515D
c3_at 0x4149, 2, jmp short 0x5f5177 ; VA=005F515E
c3_at 0x414b, 3, mov eax, dword [byte ebp - 4] ; VA=005F5160
c3_at 0x414e, 3, mov eax, dword [byte eax + 0x18] ; VA=005F5163
c3_at 0x4151, 3, mov eax, dword [byte eax + 0x1c] ; VA=005F5166
c3_at 0x4154, 1, push esi ; VA=005F5169
c3_at 0x4155, 1, push edi ; VA=005F516A
c3_at 0x4156, 3, lea esi, [byte eax + 0x18] ; VA=005F516B
c3_at 0x4159, 3, lea edi, [byte ebp - 0x14] ; VA=005F516E
c3_at 0x415c, 1, db 0xa5 ; VA=005F5171 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x415d, 1, db 0xa5 ; VA=005F5172 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x415e, 1, db 0xa5 ; VA=005F5173 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x415f, 1, db 0xa5 ; VA=005F5174 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x4160, 1, pop edi ; VA=005F5175
c3_at 0x4161, 1, pop esi ; VA=005F5176
c3_at 0x4162, 3, fld dword [byte ebp - 8] ; VA=005F5177
c3_at 0x4165, 6, fmul dword [dword ebx + 0xd8] ; VA=005F517A
c3_at 0x416b, 3, fstp dword [byte ebp - 8] ; VA=005F5180
c3_at 0x416e, 1, wait ; VA=005F5183
c3_at 0x416f, 3, lea eax, [byte ebp - 0x14] ; VA=005F5184
c3_at 0x4172, 1, push eax ; VA=005F5187
c3_at 0x4173, 5, call near 0x4afca4 ; VA=005F5188
c3_at 0x4178, 2, push strict byte 7 ; VA=005F518D
c3_at 0x417a, 5, call near 0x4afc6c ; VA=005F518F
c3_at 0x417f, 2, push strict byte 0 ; VA=005F5194
c3_at 0x4181, 2, push strict byte 0 ; VA=005F5196
c3_at 0x4183, 5, call near 0x4afdfc ; VA=005F5198
c3_at 0x4188, 3, mov dword [byte ebp - 0x18], esi ; VA=005F519D
c3_at 0x418b, 3, fild dword [byte ebp - 0x18] ; VA=005F51A0
c3_at 0x418e, 3, add esp, strict byte -4 ; VA=005F51A3
c3_at 0x4191, 3, fstp dword [esp] ; VA=005F51A6
c3_at 0x4194, 1, wait ; VA=005F51A9
c3_at 0x4195, 2, push strict byte 0 ; VA=005F51AA
c3_at 0x4197, 5, call near 0x4afe7c ; VA=005F51AC
c3_at 0x419c, 5, push strict dword 0xbf800000 ; VA=005F51B1
c3_at 0x41a1, 2, push strict byte 0 ; VA=005F51B6
c3_at 0x41a3, 5, call near 0x4afdfc ; VA=005F51B8
c3_at 0x41a8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F51BD
c3_at 0x41aa, 6, sub eax, dword [dword ebx + 0x27c] ; VA=005F51BF
c3_at 0x41b0, 3, mov dword [byte ebp - 0x18], eax ; VA=005F51C5
c3_at 0x41b3, 3, fild dword [byte ebp - 0x18] ; VA=005F51C8
c3_at 0x41b6, 3, add esp, strict byte -4 ; VA=005F51CB
c3_at 0x41b9, 3, fstp dword [esp] ; VA=005F51CE
c3_at 0x41bc, 1, wait ; VA=005F51D1
c3_at 0x41bd, 2, push strict byte 0 ; VA=005F51D2
c3_at 0x41bf, 5, call near 0x4afe7c ; VA=005F51D4
c3_at 0x41c4, 5, push strict dword 0xbf800000 ; VA=005F51D9
c3_at 0x41c9, 5, push strict dword 0x3f800000 ; VA=005F51DE
c3_at 0x41ce, 5, call near 0x4afdfc ; VA=005F51E3
c3_at 0x41d3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F51E8
c3_at 0x41d5, 6, sub eax, dword [dword ebx + 0x27c] ; VA=005F51EA
c3_at 0x41db, 3, mov dword [byte ebp - 0x18], eax ; VA=005F51F0
c3_at 0x41de, 3, fild dword [byte ebp - 0x18] ; VA=005F51F3
c3_at 0x41e1, 3, add esp, strict byte -4 ; VA=005F51F6
c3_at 0x41e4, 3, fstp dword [esp] ; VA=005F51F9
c3_at 0x41e7, 1, wait ; VA=005F51FC
c3_at 0x41e8, 6, fild dword [dword ebx + 0xa0] ; VA=005F51FD
c3_at 0x41ee, 3, add esp, strict byte -4 ; VA=005F5203
c3_at 0x41f1, 3, fstp dword [esp] ; VA=005F5206
c3_at 0x41f4, 1, wait ; VA=005F5209
c3_at 0x41f5, 5, call near 0x4afe7c ; VA=005F520A
c3_at 0x41fa, 2, push strict byte 0 ; VA=005F520F
c3_at 0x41fc, 5, push strict dword 0x3f800000 ; VA=005F5211
c3_at 0x4201, 5, call near 0x4afdfc ; VA=005F5216
c3_at 0x4206, 3, mov dword [byte ebp - 0x18], esi ; VA=005F521B
c3_at 0x4209, 3, fild dword [byte ebp - 0x18] ; VA=005F521E
c3_at 0x420c, 3, add esp, strict byte -4 ; VA=005F5221
c3_at 0x420f, 3, fstp dword [esp] ; VA=005F5224
c3_at 0x4212, 1, wait ; VA=005F5227
c3_at 0x4213, 6, fild dword [dword ebx + 0xa0] ; VA=005F5228
c3_at 0x4219, 3, add esp, strict byte -4 ; VA=005F522E
c3_at 0x421c, 3, fstp dword [esp] ; VA=005F5231
c3_at 0x421f, 1, wait ; VA=005F5234
c3_at 0x4220, 5, call near 0x4afe7c ; VA=005F5235
c3_at 0x4225, 5, call near 0x4afcd4 ; VA=005F523A
c3_at 0x422a, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F523F
c3_at 0x422c, 3, mov eax, dword [byte ebp - 4] ; VA=005F5241
c3_at 0x422f, 5, call near 0x4efafc ; VA=005F5244
c3_at 0x4234, 1, pop edi ; VA=005F5249
c3_at 0x4235, 1, pop esi ; VA=005F524A
c3_at 0x4236, 1, pop ebx ; VA=005F524B
c3_at 0x4237, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005F524C
c3_at 0x4239, 1, pop ebp ; VA=005F524E
c3_at 0x423a, 3, ret 4 ; VA=005F524F
opaque 0x423d, 0x1f4652, 0x3b6
c3_at 0x45f3, 1, push ebx ; VA=005F5608
c3_at 0x45f4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5609
c3_at 0x45f6, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=005F560B
c3_at 0x45f8, 6, mov dword [dword ebx + 0x274], eax ; VA=005F560D
c3_at 0x45fe, 1, dec eax ; VA=005F5613
c3_at 0x45ff, 2, jge short 0x5f563e ; VA=005F5614
c3_at 0x4601, 6, mov eax, dword [dword ebx + 0xac] ; VA=005F5616
c3_at 0x4607, 6, add eax, dword [dword ebx + 0x190] ; VA=005F561C
c3_at 0x460d, 1, cdq ; VA=005F5622
c3_at 0x460e, 6, idiv dword [dword ebx + 0x27c] ; VA=005F5623
c3_at 0x4614, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F5629
c3_at 0x4616, 6, mov dword [dword ebx + 0x274], ecx ; VA=005F562B
c3_at 0x461c, 1, dec ecx ; VA=005F5631
c3_at 0x461d, 2, jge short 0x5f563e ; VA=005F5632
c3_at 0x461f, 10, mov dword [dword ebx + 0x274], strict dword 1 ; VA=005F5634
c3_at 0x4629, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F563E
c3_at 0x462b, 5, call near 0x5f5ae4 ; VA=005F5640
c3_at 0x4630, 6, cmp eax, dword [dword ebx + 0x274] ; VA=005F5645
c3_at 0x4636, 3, setg dl ; VA=005F564B
c3_at 0x4639, 6, mov eax, dword [dword ebx + 0x2a8] ; VA=005F564E
c3_at 0x463f, 2, mov ecx, dword [eax] ; VA=005F5654
c3_at 0x4641, 3, call dword [byte ecx + 0x38] ; VA=005F5656
c3_at 0x4644, 1, pop ebx ; VA=005F5659
c3_at 0x4645, 1, ret ; VA=005F565A
opaque 0x4646, 0x1f4a5b, 0x1
c3_at 0x4647, 2, c3rr 0x8b, ecx, edx ; mov ecx, edx ; VA=005F565C
c3_at 0x4649, 6, mov dword [dword eax + 0x27c], ecx ; VA=005F565E
c3_at 0x464f, 1, dec ecx ; VA=005F5664
c3_at 0x4650, 2, jge short 0x5f5671 ; VA=005F5665
c3_at 0x4652, 10, mov dword [dword eax + 0x27c], strict dword 1 ; VA=005F5667
c3_at 0x465c, 1, ret ; VA=005F5671
opaque 0x465d, 0x1f4a72, 0x2
c3_at 0x465f, 1, push ebx ; VA=005F5674
c3_at 0x4660, 1, push esi ; VA=005F5675
c3_at 0x4661, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5676
c3_at 0x4663, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F5678
c3_at 0x4665, 6, mov dword [dword ebx + 0x278], esi ; VA=005F567A
c3_at 0x466b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5680
c3_at 0x466d, 5, call near 0x5f5ae4 ; VA=005F5682
c3_at 0x4672, 6, sub eax, dword [dword ebx + 0x274] ; VA=005F5687
c3_at 0x4678, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F568D
c3_at 0x467a, 2, jle short 0x5f56a4 ; VA=005F568F
c3_at 0x467c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5691
c3_at 0x467e, 5, call near 0x5f5ae4 ; VA=005F5693
c3_at 0x4683, 6, sub eax, dword [dword ebx + 0x274] ; VA=005F5698
c3_at 0x4689, 6, mov dword [dword ebx + 0x278], eax ; VA=005F569E
c3_at 0x468f, 7, cmp dword [dword ebx + 0x278], strict byte 0 ; VA=005F56A4
c3_at 0x4696, 2, jge short 0x5f56b5 ; VA=005F56AB
c3_at 0x4698, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F56AD
c3_at 0x469a, 6, mov dword [dword ebx + 0x278], eax ; VA=005F56AF
c3_at 0x46a0, 1, pop esi ; VA=005F56B5
c3_at 0x46a1, 1, pop ebx ; VA=005F56B6
c3_at 0x46a2, 1, ret ; VA=005F56B7
c3_at 0x46a3, 1, push ebx ; VA=005F56B8
c3_at 0x46a4, 1, push esi ; VA=005F56B9
c3_at 0x46a5, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F56BA
c3_at 0x46a7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F56BC
c3_at 0x46a9, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F56BE
c3_at 0x46ab, 2, jge short 0x5f56cf ; VA=005F56C0
c3_at 0x46ad, 3, or edx, strict byte 0xffffffff ; VA=005F56C2
c3_at 0x46b0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F56C5
c3_at 0x46b2, 5, call near 0x5f56fc ; VA=005F56C7
c3_at 0x46b7, 1, pop esi ; VA=005F56CC
c3_at 0x46b8, 1, pop ebx ; VA=005F56CD
c3_at 0x46b9, 1, ret ; VA=005F56CE
c3_at 0x46ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F56CF
c3_at 0x46bc, 5, call near 0x5f5ae4 ; VA=005F56D1
c3_at 0x46c1, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F56D6
c3_at 0x46c3, 2, jge short 0x5f56e5 ; VA=005F56D8
c3_at 0x46c5, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F56DA
c3_at 0x46c7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F56DC
c3_at 0x46c9, 5, call near 0x5f56fc ; VA=005F56DE
c3_at 0x46ce, 2, jmp short 0x5f56f6 ; VA=005F56E3
c3_at 0x46d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F56E5
c3_at 0x46d2, 5, call near 0x5f5ae4 ; VA=005F56E7
c3_at 0x46d7, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F56EC
c3_at 0x46d9, 1, dec edx ; VA=005F56EE
c3_at 0x46da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F56EF
c3_at 0x46dc, 5, call near 0x5f56fc ; VA=005F56F1
c3_at 0x46e1, 1, pop esi ; VA=005F56F6
c3_at 0x46e2, 1, pop ebx ; VA=005F56F7
c3_at 0x46e3, 1, ret ; VA=005F56F8
opaque 0x46e4, 0x1f4af9, 0x3
c3_at 0x46e7, 1, push ebx ; VA=005F56FC
c3_at 0x46e8, 6, cmp edx, dword [dword eax + 0x280] ; VA=005F56FD
c3_at 0x46ee, 2, je short 0x5f5725 ; VA=005F5703
c3_at 0x46f0, 6, mov dword [dword eax + 0x280], edx ; VA=005F5705
c3_at 0x46f6, 8, cmp word [dword eax + 0x28a], strict byte 0 ; VA=005F570B
c3_at 0x46fe, 2, je short 0x5f5725 ; VA=005F5713
c3_at 0x4700, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5715
c3_at 0x4702, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F5717
c3_at 0x4704, 6, mov eax, dword [dword ebx + 0x28c] ; VA=005F5719
c3_at 0x470a, 6, call dword [dword ebx + 0x288] ; VA=005F571F
c3_at 0x4710, 1, pop ebx ; VA=005F5725
c3_at 0x4711, 1, ret ; VA=005F5726
opaque 0x4712, 0x1f4b27, 0x1
c3_at 0x4713, 1, push ebp ; VA=005F5728
c3_at 0x4714, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F5729
c3_at 0x4716, 2, push strict byte 0 ; VA=005F572B
c3_at 0x4718, 1, push ebx ; VA=005F572D
c3_at 0x4719, 1, push esi ; VA=005F572E
c3_at 0x471a, 1, push edi ; VA=005F572F
c3_at 0x471b, 2, c3rr 0x8b, edi, ecx ; mov edi, ecx ; VA=005F5730
c3_at 0x471d, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F5732
c3_at 0x471f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5734
c3_at 0x4721, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5736
c3_at 0x4723, 1, push ebp ; VA=005F5738
c3_at 0x4724, 5, push strict dword 0x5f57a9 ; VA=005F5739
c3_at 0x4729, 3, push dword fs:[eax] ; VA=005F573E
c3_at 0x472c, 3, mov dword fs:[eax], esp ; VA=005F5741
c3_at 0x472f, 7, cmp byte [dword ebx + 0x2b4], strict byte 0 ; VA=005F5744
c3_at 0x4736, 2, je short 0x5f5769 ; VA=005F574B
c3_at 0x4738, 3, lea eax, [byte ebp - 4] ; VA=005F574D
c3_at 0x473b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5750
c3_at 0x473d, 5, call near 0x405cf8 ; VA=005F5752
c3_at 0x4742, 3, mov edx, dword [byte ebp - 4] ; VA=005F5757
c3_at 0x4745, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F575A
c3_at 0x4747, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F575C
c3_at 0x474d, 5, call near 0x53e5c8 ; VA=005F5762
c3_at 0x4752, 2, jmp short 0x5f5778 ; VA=005F5767
c3_at 0x4754, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F5769
c3_at 0x4756, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F576B
c3_at 0x4758, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F576D
c3_at 0x475e, 2, mov esi, dword [eax] ; VA=005F5773
c3_at 0x4760, 3, call dword [byte esi + 0x3c] ; VA=005F5775
c3_at 0x4763, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5778
c3_at 0x4765, 5, call near 0x5f5ae4 ; VA=005F577A
c3_at 0x476a, 6, cmp eax, dword [dword ebx + 0x274] ; VA=005F577F
c3_at 0x4770, 3, setg dl ; VA=005F5785
c3_at 0x4773, 6, mov eax, dword [dword ebx + 0x2a8] ; VA=005F5788
c3_at 0x4779, 2, mov ecx, dword [eax] ; VA=005F578E
c3_at 0x477b, 3, call dword [byte ecx + 0x38] ; VA=005F5790
c3_at 0x477e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5793
c3_at 0x4780, 1, pop edx ; VA=005F5795
c3_at 0x4781, 1, pop ecx ; VA=005F5796
c3_at 0x4782, 1, pop ecx ; VA=005F5797
c3_at 0x4783, 3, mov dword fs:[eax], edx ; VA=005F5798
c3_at 0x4786, 5, push strict dword 0x5f57b0 ; VA=005F579B
c3_at 0x478b, 3, lea eax, [byte ebp - 4] ; VA=005F57A0
c3_at 0x478e, 5, call near 0x405b48 ; VA=005F57A3
c3_at 0x4793, 1, ret ; VA=005F57A8
c3_at 0x4794, 5, jmp near 0x404d1c ; VA=005F57A9
c3_at 0x4799, 2, jmp short 0x5f57a0 ; VA=005F57AE
c3_at 0x479b, 1, pop edi ; VA=005F57B0
c3_at 0x479c, 1, pop esi ; VA=005F57B1
c3_at 0x479d, 1, pop ebx ; VA=005F57B2
c3_at 0x479e, 1, pop ecx ; VA=005F57B3
c3_at 0x479f, 1, pop ebp ; VA=005F57B4
c3_at 0x47a0, 1, ret ; VA=005F57B5
opaque 0x47a1, 0x1f4bb6, 0x2
c3_at 0x47a3, 1, push ebp ; VA=005F57B8
c3_at 0x47a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F57B9
c3_at 0x47a6, 2, push strict byte 0 ; VA=005F57BB
c3_at 0x47a8, 1, push ebx ; VA=005F57BD
c3_at 0x47a9, 1, push esi ; VA=005F57BE
c3_at 0x47aa, 1, push edi ; VA=005F57BF
c3_at 0x47ab, 2, c3rr 0x8b, edi, ecx ; mov edi, ecx ; VA=005F57C0
c3_at 0x47ad, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F57C2
c3_at 0x47af, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F57C4
c3_at 0x47b1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F57C6
c3_at 0x47b3, 1, push ebp ; VA=005F57C8
c3_at 0x47b4, 5, push strict dword 0x5f5839 ; VA=005F57C9
c3_at 0x47b9, 3, push dword fs:[eax] ; VA=005F57CE
c3_at 0x47bc, 3, mov dword fs:[eax], esp ; VA=005F57D1
c3_at 0x47bf, 7, cmp byte [dword ebx + 0x2b4], strict byte 0 ; VA=005F57D4
c3_at 0x47c6, 2, je short 0x5f57ee ; VA=005F57DB
c3_at 0x47c8, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F57DD
c3_at 0x47ca, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F57DF
c3_at 0x47cc, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F57E1
c3_at 0x47d2, 5, call near 0x53e5c8 ; VA=005F57E7
c3_at 0x47d7, 2, jmp short 0x5f5808 ; VA=005F57EC
c3_at 0x47d9, 3, lea eax, [byte ebp - 4] ; VA=005F57EE
c3_at 0x47dc, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F57F1
c3_at 0x47de, 5, call near 0x405688 ; VA=005F57F3
c3_at 0x47e3, 3, mov edx, dword [byte ebp - 4] ; VA=005F57F8
c3_at 0x47e6, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F57FB
c3_at 0x47e8, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F57FD
c3_at 0x47ee, 2, mov esi, dword [eax] ; VA=005F5803
c3_at 0x47f0, 3, call dword [byte esi + 0x3c] ; VA=005F5805
c3_at 0x47f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5808
c3_at 0x47f5, 5, call near 0x5f5ae4 ; VA=005F580A
c3_at 0x47fa, 6, cmp eax, dword [dword ebx + 0x274] ; VA=005F580F
c3_at 0x4800, 3, setg dl ; VA=005F5815
c3_at 0x4803, 6, mov eax, dword [dword ebx + 0x2a8] ; VA=005F5818
c3_at 0x4809, 2, mov ecx, dword [eax] ; VA=005F581E
c3_at 0x480b, 3, call dword [byte ecx + 0x38] ; VA=005F5820
c3_at 0x480e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5823
c3_at 0x4810, 1, pop edx ; VA=005F5825
c3_at 0x4811, 1, pop ecx ; VA=005F5826
c3_at 0x4812, 1, pop ecx ; VA=005F5827
c3_at 0x4813, 3, mov dword fs:[eax], edx ; VA=005F5828
c3_at 0x4816, 5, push strict dword 0x5f5840 ; VA=005F582B
c3_at 0x481b, 3, lea eax, [byte ebp - 4] ; VA=005F5830
c3_at 0x481e, 5, call near 0x405400 ; VA=005F5833
c3_at 0x4823, 1, ret ; VA=005F5838
c3_at 0x4824, 5, jmp near 0x404d1c ; VA=005F5839
c3_at 0x4829, 2, jmp short 0x5f5830 ; VA=005F583E
c3_at 0x482b, 1, pop edi ; VA=005F5840
c3_at 0x482c, 1, pop esi ; VA=005F5841
c3_at 0x482d, 1, pop ebx ; VA=005F5842
c3_at 0x482e, 1, pop ecx ; VA=005F5843
c3_at 0x482f, 1, pop ebp ; VA=005F5844
c3_at 0x4830, 1, ret ; VA=005F5845
opaque 0x4831, 0x1f4c46, 0x2
c3_at 0x4833, 1, push ebx ; VA=005F5848
c3_at 0x4834, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5849
c3_at 0x4836, 7, cmp byte [dword ebx + 0x2b4], strict byte 0 ; VA=005F584B
c3_at 0x483d, 2, je short 0x5f5861 ; VA=005F5852
c3_at 0x483f, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5854
c3_at 0x4845, 5, call near 0x53e558 ; VA=005F585A
c3_at 0x484a, 2, jmp short 0x5f586c ; VA=005F585F
c3_at 0x484c, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5861
c3_at 0x4852, 2, mov edx, dword [eax] ; VA=005F5867
c3_at 0x4854, 3, call dword [byte edx + 0x44] ; VA=005F5869
c3_at 0x4857, 10, mov dword [dword ebx + 0x294], strict dword 0xffffffff ; VA=005F586C
c3_at 0x4861, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5876
c3_at 0x4863, 6, mov dword [dword ebx + 0x278], eax ; VA=005F5878
c3_at 0x4869, 3, or edx, strict byte 0xffffffff ; VA=005F587E
c3_at 0x486c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5881
c3_at 0x486e, 5, call near 0x5f56fc ; VA=005F5883
c3_at 0x4873, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F5888
c3_at 0x4875, 6, mov eax, dword [dword ebx + 0x2a8] ; VA=005F588A
c3_at 0x487b, 2, mov ecx, dword [eax] ; VA=005F5890
c3_at 0x487d, 3, call dword [byte ecx + 0x38] ; VA=005F5892
c3_at 0x4880, 1, pop ebx ; VA=005F5895
c3_at 0x4881, 1, ret ; VA=005F5896
opaque 0x4882, 0x1f4c97, 0x1
c3_at 0x4883, 1, push ebx ; VA=005F5898
c3_at 0x4884, 1, push esi ; VA=005F5899
c3_at 0x4885, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F589A
c3_at 0x4887, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F589C
c3_at 0x4889, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F589E
c3_at 0x488b, 5, call near 0x5f5ae4 ; VA=005F58A0
c3_at 0x4890, 1, cdq ; VA=005F58A5
c3_at 0x4891, 1, push edx ; VA=005F58A6
c3_at 0x4892, 1, push eax ; VA=005F58A7
c3_at 0x4893, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F58A8
c3_at 0x4895, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F58AA
c3_at 0x4897, 4, cmp edx, dword [byte esp + 4] ; VA=005F58AC
c3_at 0x489b, 2, jne short 0x5f58bb ; VA=005F58B0
c3_at 0x489d, 3, cmp eax, dword [esp] ; VA=005F58B2
c3_at 0x48a0, 1, pop edx ; VA=005F58B5
c3_at 0x48a1, 1, pop eax ; VA=005F58B6
c3_at 0x48a2, 2, jae short 0x5f58e4 ; VA=005F58B7
c3_at 0x48a4, 2, jmp short 0x5f58bf ; VA=005F58B9
c3_at 0x48a6, 1, pop edx ; VA=005F58BB
c3_at 0x48a7, 1, pop eax ; VA=005F58BC
c3_at 0x48a8, 2, jge short 0x5f58e4 ; VA=005F58BD
c3_at 0x48aa, 7, cmp byte [dword ebx + 0x2b4], strict byte 0 ; VA=005F58BF
c3_at 0x48b1, 2, je short 0x5f58d7 ; VA=005F58C6
c3_at 0x48b3, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F58C8
c3_at 0x48b5, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F58CA
c3_at 0x48bb, 5, call near 0x53e694 ; VA=005F58D0
c3_at 0x48c0, 2, jmp short 0x5f58e4 ; VA=005F58D5
c3_at 0x48c2, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F58D7
c3_at 0x48c4, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F58D9
c3_at 0x48ca, 2, mov ecx, dword [eax] ; VA=005F58DF
c3_at 0x48cc, 3, call dword [byte ecx + 0x48] ; VA=005F58E1
c3_at 0x48cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F58E4
c3_at 0x48d1, 5, call near 0x5f5ae4 ; VA=005F58E6
c3_at 0x48d6, 6, cmp eax, dword [dword ebx + 0x280] ; VA=005F58EB
c3_at 0x48dc, 2, jg short 0x5f5904 ; VA=005F58F1
c3_at 0x48de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F58F3
c3_at 0x48e0, 5, call near 0x5f5ae4 ; VA=005F58F5
c3_at 0x48e5, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F58FA
c3_at 0x48e7, 1, dec edx ; VA=005F58FC
c3_at 0x48e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F58FD
c3_at 0x48ea, 5, call near 0x5f56fc ; VA=005F58FF
c3_at 0x48ef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5904
c3_at 0x48f1, 5, call near 0x5f5ae4 ; VA=005F5906
c3_at 0x48f6, 6, cmp eax, dword [dword ebx + 0x278] ; VA=005F590B
c3_at 0x48fc, 2, jg short 0x5f592f ; VA=005F5911
c3_at 0x48fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5913
c3_at 0x4900, 5, call near 0x5f5ae4 ; VA=005F5915
c3_at 0x4905, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F591A
c3_at 0x4907, 6, sub edx, dword [dword ebx + 0x274] ; VA=005F591C
c3_at 0x490d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5922
c3_at 0x490f, 5, call near 0x43a1f4 ; VA=005F5924
c3_at 0x4914, 6, mov dword [dword ebx + 0x278], eax ; VA=005F5929
c3_at 0x491a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F592F
c3_at 0x491c, 5, call near 0x5f5ae4 ; VA=005F5931
c3_at 0x4921, 6, cmp eax, dword [dword ebx + 0x294] ; VA=005F5936
c3_at 0x4927, 2, jg short 0x5f5948 ; VA=005F593C
c3_at 0x4929, 10, mov dword [dword ebx + 0x294], strict dword 0xffffffff ; VA=005F593E
c3_at 0x4933, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5948
c3_at 0x4935, 5, call near 0x5f5ae4 ; VA=005F594A
c3_at 0x493a, 6, cmp eax, dword [dword ebx + 0x274] ; VA=005F594F
c3_at 0x4940, 3, setg dl ; VA=005F5955
c3_at 0x4943, 6, mov eax, dword [dword ebx + 0x2a8] ; VA=005F5958
c3_at 0x4949, 2, mov ecx, dword [eax] ; VA=005F595E
c3_at 0x494b, 3, call dword [byte ecx + 0x38] ; VA=005F5960
c3_at 0x494e, 1, pop esi ; VA=005F5963
c3_at 0x494f, 1, pop ebx ; VA=005F5964
c3_at 0x4950, 1, ret ; VA=005F5965
opaque 0x4951, 0x1f4d66, 0x2
c3_at 0x4953, 1, push ebp ; VA=005F5968
c3_at 0x4954, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F5969
c3_at 0x4956, 3, add esp, strict byte -8 ; VA=005F596B
c3_at 0x4959, 1, push ebx ; VA=005F596E
c3_at 0x495a, 1, push esi ; VA=005F596F
c3_at 0x495b, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005F5970
c3_at 0x495d, 3, mov dword [byte ebp - 8], ebx ; VA=005F5972
c3_at 0x4960, 3, mov dword [byte ebp - 4], ecx ; VA=005F5975
c3_at 0x4963, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F5978
c3_at 0x4965, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F597A
c3_at 0x4967, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F597C
c3_at 0x4969, 1, push ebp ; VA=005F597E
c3_at 0x496a, 5, push strict dword 0x5f59f7 ; VA=005F597F
c3_at 0x496f, 3, push dword fs:[eax] ; VA=005F5984
c3_at 0x4972, 3, mov dword fs:[eax], esp ; VA=005F5987
c3_at 0x4975, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F598A
c3_at 0x4977, 5, call near 0x5f5ae4 ; VA=005F598C
c3_at 0x497c, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F5991
c3_at 0x497e, 2, jge short 0x5f59d1 ; VA=005F5993
c3_at 0x4980, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F5995
c3_at 0x4982, 2, jl short 0x5f59d1 ; VA=005F5997
c3_at 0x4984, 7, cmp byte [dword ebx + 0x2b4], strict byte 0 ; VA=005F5999
c3_at 0x498b, 2, je short 0x5f59bf ; VA=005F59A0
c3_at 0x498d, 3, lea ecx, [byte ebp - 8] ; VA=005F59A2
c3_at 0x4990, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F59A5
c3_at 0x4992, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F59A7
c3_at 0x4998, 5, call near 0x53e4ac ; VA=005F59AD
c3_at 0x499d, 3, mov edx, dword [byte ebp - 8] ; VA=005F59B2
c3_at 0x49a0, 3, mov eax, dword [byte ebp - 4] ; VA=005F59B5
c3_at 0x49a3, 5, call near 0x405688 ; VA=005F59B8
c3_at 0x49a8, 2, jmp short 0x5f59e1 ; VA=005F59BD
c3_at 0x49aa, 3, mov ecx, dword [byte ebp - 4] ; VA=005F59BF
c3_at 0x49ad, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F59C2
c3_at 0x49af, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F59C4
c3_at 0x49b5, 2, mov ebx, dword [eax] ; VA=005F59CA
c3_at 0x49b7, 3, call dword [byte ebx + 0xc] ; VA=005F59CC
c3_at 0x49ba, 2, jmp short 0x5f59e1 ; VA=005F59CF
c3_at 0x49bc, 3, mov eax, dword [byte ebp - 4] ; VA=005F59D1
c3_at 0x49bf, 6, mov edx, dword [dword 0x8fc930] ; VA=005F59D4
c3_at 0x49c5, 2, mov edx, dword [edx] ; VA=005F59DA
c3_at 0x49c7, 5, call near 0x405454 ; VA=005F59DC
c3_at 0x49cc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F59E1
c3_at 0x49ce, 1, pop edx ; VA=005F59E3
c3_at 0x49cf, 1, pop ecx ; VA=005F59E4
c3_at 0x49d0, 1, pop ecx ; VA=005F59E5
c3_at 0x49d1, 3, mov dword fs:[eax], edx ; VA=005F59E6
c3_at 0x49d4, 5, push strict dword 0x5f59fe ; VA=005F59E9
c3_at 0x49d9, 3, lea eax, [byte ebp - 8] ; VA=005F59EE
c3_at 0x49dc, 5, call near 0x405b48 ; VA=005F59F1
c3_at 0x49e1, 1, ret ; VA=005F59F6
c3_at 0x49e2, 5, jmp near 0x404d1c ; VA=005F59F7
c3_at 0x49e7, 2, jmp short 0x5f59ee ; VA=005F59FC
c3_at 0x49e9, 1, pop esi ; VA=005F59FE
c3_at 0x49ea, 1, pop ebx ; VA=005F59FF
c3_at 0x49eb, 1, pop ecx ; VA=005F5A00
c3_at 0x49ec, 1, pop ecx ; VA=005F5A01
c3_at 0x49ed, 1, pop ebp ; VA=005F5A02
c3_at 0x49ee, 1, ret ; VA=005F5A03
c3_at 0x49ef, 1, push ebp ; VA=005F5A04
c3_at 0x49f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F5A05
c3_at 0x49f2, 3, add esp, strict byte -8 ; VA=005F5A07
c3_at 0x49f5, 1, push ebx ; VA=005F5A0A
c3_at 0x49f6, 1, push esi ; VA=005F5A0B
c3_at 0x49f7, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005F5A0C
c3_at 0x49f9, 3, mov dword [byte ebp - 8], ebx ; VA=005F5A0E
c3_at 0x49fc, 3, mov dword [byte ebp - 4], ecx ; VA=005F5A11
c3_at 0x49ff, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F5A14
c3_at 0x4a01, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5A16
c3_at 0x4a03, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5A18
c3_at 0x4a05, 1, push ebp ; VA=005F5A1A
c3_at 0x4a06, 5, push strict dword 0x5f5a93 ; VA=005F5A1B
c3_at 0x4a0b, 3, push dword fs:[eax] ; VA=005F5A20
c3_at 0x4a0e, 3, mov dword fs:[eax], esp ; VA=005F5A23
c3_at 0x4a11, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5A26
c3_at 0x4a13, 5, call near 0x5f5ae4 ; VA=005F5A28
c3_at 0x4a18, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F5A2D
c3_at 0x4a1a, 2, jge short 0x5f5a6d ; VA=005F5A2F
c3_at 0x4a1c, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F5A31
c3_at 0x4a1e, 2, jl short 0x5f5a6d ; VA=005F5A33
c3_at 0x4a20, 7, cmp byte [dword ebx + 0x2b4], strict byte 0 ; VA=005F5A35
c3_at 0x4a27, 2, je short 0x5f5a50 ; VA=005F5A3C
c3_at 0x4a29, 3, mov ecx, dword [byte ebp - 4] ; VA=005F5A3E
c3_at 0x4a2c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5A41
c3_at 0x4a2e, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5A43
c3_at 0x4a34, 5, call near 0x53e4ac ; VA=005F5A49
c3_at 0x4a39, 2, jmp short 0x5f5a7d ; VA=005F5A4E
c3_at 0x4a3b, 3, lea ecx, [byte ebp - 8] ; VA=005F5A50
c3_at 0x4a3e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5A53
c3_at 0x4a40, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5A55
c3_at 0x4a46, 2, mov ebx, dword [eax] ; VA=005F5A5B
c3_at 0x4a48, 3, call dword [byte ebx + 0xc] ; VA=005F5A5D
c3_at 0x4a4b, 3, mov edx, dword [byte ebp - 8] ; VA=005F5A60
c3_at 0x4a4e, 3, mov eax, dword [byte ebp - 4] ; VA=005F5A63
c3_at 0x4a51, 5, call near 0x405cf8 ; VA=005F5A66
c3_at 0x4a56, 2, jmp short 0x5f5a7d ; VA=005F5A6B
c3_at 0x4a58, 3, mov eax, dword [byte ebp - 4] ; VA=005F5A6D
c3_at 0x4a5b, 6, mov edx, dword [dword 0x8fbee4] ; VA=005F5A70
c3_at 0x4a61, 2, mov edx, dword [edx] ; VA=005F5A76
c3_at 0x4a63, 5, call near 0x405b84 ; VA=005F5A78
c3_at 0x4a68, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5A7D
c3_at 0x4a6a, 1, pop edx ; VA=005F5A7F
c3_at 0x4a6b, 1, pop ecx ; VA=005F5A80
c3_at 0x4a6c, 1, pop ecx ; VA=005F5A81
c3_at 0x4a6d, 3, mov dword fs:[eax], edx ; VA=005F5A82
c3_at 0x4a70, 5, push strict dword 0x5f5a9a ; VA=005F5A85
c3_at 0x4a75, 3, lea eax, [byte ebp - 8] ; VA=005F5A8A
c3_at 0x4a78, 5, call near 0x405400 ; VA=005F5A8D
c3_at 0x4a7d, 1, ret ; VA=005F5A92
c3_at 0x4a7e, 5, jmp near 0x404d1c ; VA=005F5A93
c3_at 0x4a83, 2, jmp short 0x5f5a8a ; VA=005F5A98
c3_at 0x4a85, 1, pop esi ; VA=005F5A9A
c3_at 0x4a86, 1, pop ebx ; VA=005F5A9B
c3_at 0x4a87, 1, pop ecx ; VA=005F5A9C
c3_at 0x4a88, 1, pop ecx ; VA=005F5A9D
c3_at 0x4a89, 1, pop ebp ; VA=005F5A9E
c3_at 0x4a8a, 1, ret ; VA=005F5A9F
c3_at 0x4a8b, 1, push ebx ; VA=005F5AA0
c3_at 0x4a8c, 1, push esi ; VA=005F5AA1
c3_at 0x4a8d, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F5AA2
c3_at 0x4a8f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5AA4
c3_at 0x4a91, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5AA6
c3_at 0x4a93, 5, call near 0x5f5ae4 ; VA=005F5AA8
c3_at 0x4a98, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F5AAD
c3_at 0x4a9a, 2, jge short 0x5f5add ; VA=005F5AAF
c3_at 0x4a9c, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F5AB1
c3_at 0x4a9e, 2, jl short 0x5f5add ; VA=005F5AB3
c3_at 0x4aa0, 7, cmp byte [dword ebx + 0x2b4], strict byte 0 ; VA=005F5AB5
c3_at 0x4aa7, 2, je short 0x5f5acd ; VA=005F5ABC
c3_at 0x4aa9, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5ABE
c3_at 0x4aab, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5AC0
c3_at 0x4ab1, 5, call near 0x53e600 ; VA=005F5AC6
c3_at 0x4ab6, 2, jmp short 0x5f5adf ; VA=005F5ACB
c3_at 0x4ab8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5ACD
c3_at 0x4aba, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5ACF
c3_at 0x4ac0, 2, mov ecx, dword [eax] ; VA=005F5AD5
c3_at 0x4ac2, 3, call dword [byte ecx + 0x18] ; VA=005F5AD7
c3_at 0x4ac5, 1, pop esi ; VA=005F5ADA
c3_at 0x4ac6, 1, pop ebx ; VA=005F5ADB
c3_at 0x4ac7, 1, ret ; VA=005F5ADC
c3_at 0x4ac8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5ADD
c3_at 0x4aca, 1, pop esi ; VA=005F5ADF
c3_at 0x4acb, 1, pop ebx ; VA=005F5AE0
c3_at 0x4acc, 1, ret ; VA=005F5AE1
opaque 0x4acd, 0x1f4ee2, 0x2
c3_at 0x4acf, 7, cmp byte [dword eax + 0x2b4], strict byte 0 ; VA=005F5AE4
c3_at 0x4ad6, 2, je short 0x5f5af9 ; VA=005F5AEB
c3_at 0x4ad8, 6, mov eax, dword [dword eax + 0x270] ; VA=005F5AED
c3_at 0x4ade, 5, call near 0x53e550 ; VA=005F5AF3
c3_at 0x4ae3, 1, ret ; VA=005F5AF8
c3_at 0x4ae4, 6, mov eax, dword [dword eax + 0x270] ; VA=005F5AF9
c3_at 0x4aea, 2, mov edx, dword [eax] ; VA=005F5AFF
c3_at 0x4aec, 3, call dword [byte edx + 0x14] ; VA=005F5B01
c3_at 0x4aef, 1, ret ; VA=005F5B04
opaque 0x4af0, 0x1f4f05, 0x3
c3_at 0x4af3, 1, push ebp ; VA=005F5B08
c3_at 0x4af4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F5B09
c3_at 0x4af6, 3, add esp, strict byte -0xc ; VA=005F5B0B
c3_at 0x4af9, 1, push ebx ; VA=005F5B0E
c3_at 0x4afa, 1, push esi ; VA=005F5B0F
c3_at 0x4afb, 1, push edi ; VA=005F5B10
c3_at 0x4afc, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005F5B11
c3_at 0x4afe, 3, mov dword [byte ebp - 0xc], ebx ; VA=005F5B13
c3_at 0x4b01, 3, mov dword [byte ebp - 8], ecx ; VA=005F5B16
c3_at 0x4b04, 3, mov dword [byte ebp - 4], edx ; VA=005F5B19
c3_at 0x4b07, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F5B1C
c3_at 0x4b09, 3, mov edi, dword [byte ebp + 8] ; VA=005F5B1E
c3_at 0x4b0c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5B21
c3_at 0x4b0e, 1, push ebp ; VA=005F5B23
c3_at 0x4b0f, 5, push strict dword 0x5f5bc5 ; VA=005F5B24
c3_at 0x4b14, 3, push dword fs:[eax] ; VA=005F5B29
c3_at 0x4b17, 3, mov dword fs:[eax], esp ; VA=005F5B2C
c3_at 0x4b1a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F5B2F
c3_at 0x4b1c, 5, call near 0x5f5ae4 ; VA=005F5B31
c3_at 0x4b21, 2, c3rr 0x3b, edi, eax ; cmp edi, eax ; VA=005F5B36
c3_at 0x4b23, 2, jg short 0x5f5baf ; VA=005F5B38
c3_at 0x4b25, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=005F5B3A
c3_at 0x4b27, 2, jl short 0x5f5baf ; VA=005F5B3C
c3_at 0x4b29, 7, cmp byte [dword esi + 0x2b4], strict byte 0 ; VA=005F5B3E
c3_at 0x4b30, 2, je short 0x5f5b74 ; VA=005F5B45
c3_at 0x4b32, 3, lea eax, [byte ebp - 0xc] ; VA=005F5B47
c3_at 0x4b35, 3, mov edx, dword [byte ebp - 4] ; VA=005F5B4A
c3_at 0x4b38, 5, call near 0x405cf8 ; VA=005F5B4D
c3_at 0x4b3d, 3, mov ecx, dword [byte ebp - 0xc] ; VA=005F5B52
c3_at 0x4b40, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F5B55
c3_at 0x4b42, 6, mov eax, dword [dword esi + 0x270] ; VA=005F5B57
c3_at 0x4b48, 5, call near 0x53e594 ; VA=005F5B5D
c3_at 0x4b4d, 3, mov ecx, dword [byte ebp - 8] ; VA=005F5B62
c3_at 0x4b50, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F5B65
c3_at 0x4b52, 6, mov eax, dword [dword esi + 0x270] ; VA=005F5B67
c3_at 0x4b58, 5, call near 0x53e668 ; VA=005F5B6D
c3_at 0x4b5d, 2, jmp short 0x5f5b94 ; VA=005F5B72
c3_at 0x4b5f, 3, mov ecx, dword [byte ebp - 4] ; VA=005F5B74
c3_at 0x4b62, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F5B77
c3_at 0x4b64, 6, mov eax, dword [dword esi + 0x270] ; VA=005F5B79
c3_at 0x4b6a, 2, mov ebx, dword [eax] ; VA=005F5B7F
c3_at 0x4b6c, 3, call dword [byte ebx + 0x60] ; VA=005F5B81
c3_at 0x4b6f, 3, mov ecx, dword [byte ebp - 8] ; VA=005F5B84
c3_at 0x4b72, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F5B87
c3_at 0x4b74, 6, mov eax, dword [dword esi + 0x270] ; VA=005F5B89
c3_at 0x4b7a, 2, mov ebx, dword [eax] ; VA=005F5B8F
c3_at 0x4b7c, 3, call dword [byte ebx + 0x24] ; VA=005F5B91
c3_at 0x4b7f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F5B94
c3_at 0x4b81, 5, call near 0x5f5ae4 ; VA=005F5B96
c3_at 0x4b86, 6, cmp eax, dword [dword esi + 0x274] ; VA=005F5B9B
c3_at 0x4b8c, 3, setg dl ; VA=005F5BA1
c3_at 0x4b8f, 6, mov eax, dword [dword esi + 0x2a8] ; VA=005F5BA4
c3_at 0x4b95, 2, mov ecx, dword [eax] ; VA=005F5BAA
c3_at 0x4b97, 3, call dword [byte ecx + 0x38] ; VA=005F5BAC
c3_at 0x4b9a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5BAF
c3_at 0x4b9c, 1, pop edx ; VA=005F5BB1
c3_at 0x4b9d, 1, pop ecx ; VA=005F5BB2
c3_at 0x4b9e, 1, pop ecx ; VA=005F5BB3
c3_at 0x4b9f, 3, mov dword fs:[eax], edx ; VA=005F5BB4
c3_at 0x4ba2, 5, push strict dword 0x5f5bcc ; VA=005F5BB7
c3_at 0x4ba7, 3, lea eax, [byte ebp - 0xc] ; VA=005F5BBC
c3_at 0x4baa, 5, call near 0x405b48 ; VA=005F5BBF
c3_at 0x4baf, 1, ret ; VA=005F5BC4
opaque 0x4bb0, 0x1f4fc5, 0x13
c3_at 0x4bc3, 1, push ebp ; VA=005F5BD8
c3_at 0x4bc4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F5BD9
c3_at 0x4bc6, 3, add esp, strict byte -0xc ; VA=005F5BDB
c3_at 0x4bc9, 1, push ebx ; VA=005F5BDE
c3_at 0x4bca, 1, push esi ; VA=005F5BDF
c3_at 0x4bcb, 1, push edi ; VA=005F5BE0
c3_at 0x4bcc, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005F5BE1
c3_at 0x4bce, 3, mov dword [byte ebp - 0xc], ebx ; VA=005F5BE3
c3_at 0x4bd1, 3, mov dword [byte ebp - 8], ecx ; VA=005F5BE6
c3_at 0x4bd4, 3, mov dword [byte ebp - 4], edx ; VA=005F5BE9
c3_at 0x4bd7, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F5BEC
c3_at 0x4bd9, 3, mov edi, dword [byte ebp + 8] ; VA=005F5BEE
c3_at 0x4bdc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5BF1
c3_at 0x4bde, 1, push ebp ; VA=005F5BF3
c3_at 0x4bdf, 5, push strict dword 0x5f5c95 ; VA=005F5BF4
c3_at 0x4be4, 3, push dword fs:[eax] ; VA=005F5BF9
c3_at 0x4be7, 3, mov dword fs:[eax], esp ; VA=005F5BFC
c3_at 0x4bea, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F5BFF
c3_at 0x4bec, 5, call near 0x5f5ae4 ; VA=005F5C01
c3_at 0x4bf1, 2, c3rr 0x3b, edi, eax ; cmp edi, eax ; VA=005F5C06
c3_at 0x4bf3, 2, jg short 0x5f5c7f ; VA=005F5C08
c3_at 0x4bf5, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=005F5C0A
c3_at 0x4bf7, 2, jl short 0x5f5c7f ; VA=005F5C0C
c3_at 0x4bf9, 7, cmp byte [dword esi + 0x2b4], strict byte 0 ; VA=005F5C0E
c3_at 0x4c00, 2, je short 0x5f5c39 ; VA=005F5C15
c3_at 0x4c02, 3, mov ecx, dword [byte ebp - 4] ; VA=005F5C17
c3_at 0x4c05, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F5C1A
c3_at 0x4c07, 6, mov eax, dword [dword esi + 0x270] ; VA=005F5C1C
c3_at 0x4c0d, 5, call near 0x53e594 ; VA=005F5C22
c3_at 0x4c12, 3, mov ecx, dword [byte ebp - 8] ; VA=005F5C27
c3_at 0x4c15, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F5C2A
c3_at 0x4c17, 6, mov eax, dword [dword esi + 0x270] ; VA=005F5C2C
c3_at 0x4c1d, 5, call near 0x53e668 ; VA=005F5C32
c3_at 0x4c22, 2, jmp short 0x5f5c64 ; VA=005F5C37
c3_at 0x4c24, 3, lea eax, [byte ebp - 0xc] ; VA=005F5C39
c3_at 0x4c27, 3, mov edx, dword [byte ebp - 4] ; VA=005F5C3C
c3_at 0x4c2a, 5, call near 0x405688 ; VA=005F5C3F
c3_at 0x4c2f, 3, mov ecx, dword [byte ebp - 0xc] ; VA=005F5C44
c3_at 0x4c32, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F5C47
c3_at 0x4c34, 6, mov eax, dword [dword esi + 0x270] ; VA=005F5C49
c3_at 0x4c3a, 2, mov ebx, dword [eax] ; VA=005F5C4F
c3_at 0x4c3c, 3, call dword [byte ebx + 0x60] ; VA=005F5C51
c3_at 0x4c3f, 3, mov ecx, dword [byte ebp - 8] ; VA=005F5C54
c3_at 0x4c42, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F5C57
c3_at 0x4c44, 6, mov eax, dword [dword esi + 0x270] ; VA=005F5C59
c3_at 0x4c4a, 2, mov ebx, dword [eax] ; VA=005F5C5F
c3_at 0x4c4c, 3, call dword [byte ebx + 0x24] ; VA=005F5C61
c3_at 0x4c4f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F5C64
c3_at 0x4c51, 5, call near 0x5f5ae4 ; VA=005F5C66
c3_at 0x4c56, 6, cmp eax, dword [dword esi + 0x274] ; VA=005F5C6B
c3_at 0x4c5c, 3, setg dl ; VA=005F5C71
c3_at 0x4c5f, 6, mov eax, dword [dword esi + 0x2a8] ; VA=005F5C74
c3_at 0x4c65, 2, mov ecx, dword [eax] ; VA=005F5C7A
c3_at 0x4c67, 3, call dword [byte ecx + 0x38] ; VA=005F5C7C
c3_at 0x4c6a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5C7F
c3_at 0x4c6c, 1, pop edx ; VA=005F5C81
c3_at 0x4c6d, 1, pop ecx ; VA=005F5C82
c3_at 0x4c6e, 1, pop ecx ; VA=005F5C83
c3_at 0x4c6f, 3, mov dword fs:[eax], edx ; VA=005F5C84
c3_at 0x4c72, 5, push strict dword 0x5f5c9c ; VA=005F5C87
c3_at 0x4c77, 3, lea eax, [byte ebp - 0xc] ; VA=005F5C8C
c3_at 0x4c7a, 5, call near 0x405400 ; VA=005F5C8F
c3_at 0x4c7f, 1, ret ; VA=005F5C94
opaque 0x4c80, 0x1f5095, 0x13
c3_at 0x4c93, 1, push ebp ; VA=005F5CA8
c3_at 0x4c94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F5CA9
c3_at 0x4c96, 2, push strict byte 0 ; VA=005F5CAB
c3_at 0x4c98, 1, push ebx ; VA=005F5CAD
c3_at 0x4c99, 1, push esi ; VA=005F5CAE
c3_at 0x4c9a, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F5CAF
c3_at 0x4c9c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5CB1
c3_at 0x4c9e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5CB3
c3_at 0x4ca0, 1, push ebp ; VA=005F5CB5
c3_at 0x4ca1, 5, push strict dword 0x5f5d0b ; VA=005F5CB6
c3_at 0x4ca6, 3, push dword fs:[eax] ; VA=005F5CBB
c3_at 0x4ca9, 3, mov dword fs:[eax], esp ; VA=005F5CBE
c3_at 0x4cac, 7, cmp byte [dword ebx + 0x2b4], strict byte 0 ; VA=005F5CC1
c3_at 0x4cb3, 2, je short 0x5f5ce6 ; VA=005F5CC8
c3_at 0x4cb5, 3, lea eax, [byte ebp - 4] ; VA=005F5CCA
c3_at 0x4cb8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5CCD
c3_at 0x4cba, 5, call near 0x405cf8 ; VA=005F5CCF
c3_at 0x4cbf, 3, mov edx, dword [byte ebp - 4] ; VA=005F5CD4
c3_at 0x4cc2, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5CD7
c3_at 0x4cc8, 5, call near 0x53e4fc ; VA=005F5CDD
c3_at 0x4ccd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5CE2
c3_at 0x4ccf, 2, jmp short 0x5f5cf5 ; VA=005F5CE4
c3_at 0x4cd1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5CE6
c3_at 0x4cd3, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5CE8
c3_at 0x4cd9, 2, mov ecx, dword [eax] ; VA=005F5CEE
c3_at 0x4cdb, 3, call dword [byte ecx + 0x54] ; VA=005F5CF0
c3_at 0x4cde, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5CF3
c3_at 0x4ce0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5CF5
c3_at 0x4ce2, 1, pop edx ; VA=005F5CF7
c3_at 0x4ce3, 1, pop ecx ; VA=005F5CF8
c3_at 0x4ce4, 1, pop ecx ; VA=005F5CF9
c3_at 0x4ce5, 3, mov dword fs:[eax], edx ; VA=005F5CFA
c3_at 0x4ce8, 5, push strict dword 0x5f5d12 ; VA=005F5CFD
c3_at 0x4ced, 3, lea eax, [byte ebp - 4] ; VA=005F5D02
c3_at 0x4cf0, 5, call near 0x405b48 ; VA=005F5D05
c3_at 0x4cf5, 1, ret ; VA=005F5D0A
opaque 0x4cf6, 0x1f510b, 0x11
c3_at 0x4d07, 1, push ebp ; VA=005F5D1C
c3_at 0x4d08, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F5D1D
c3_at 0x4d0a, 2, push strict byte 0 ; VA=005F5D1F
c3_at 0x4d0c, 1, push ebx ; VA=005F5D21
c3_at 0x4d0d, 1, push esi ; VA=005F5D22
c3_at 0x4d0e, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F5D23
c3_at 0x4d10, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5D25
c3_at 0x4d12, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5D27
c3_at 0x4d14, 1, push ebp ; VA=005F5D29
c3_at 0x4d15, 5, push strict dword 0x5f5d7f ; VA=005F5D2A
c3_at 0x4d1a, 3, push dword fs:[eax] ; VA=005F5D2F
c3_at 0x4d1d, 3, mov dword fs:[eax], esp ; VA=005F5D32
c3_at 0x4d20, 7, cmp byte [dword ebx + 0x2b4], strict byte 0 ; VA=005F5D35
c3_at 0x4d27, 2, je short 0x5f5d4f ; VA=005F5D3C
c3_at 0x4d29, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5D3E
c3_at 0x4d2b, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5D40
c3_at 0x4d31, 5, call near 0x53e4fc ; VA=005F5D46
c3_at 0x4d36, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5D4B
c3_at 0x4d38, 2, jmp short 0x5f5d69 ; VA=005F5D4D
c3_at 0x4d3a, 3, lea eax, [byte ebp - 4] ; VA=005F5D4F
c3_at 0x4d3d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5D52
c3_at 0x4d3f, 5, call near 0x405688 ; VA=005F5D54
c3_at 0x4d44, 3, mov edx, dword [byte ebp - 4] ; VA=005F5D59
c3_at 0x4d47, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5D5C
c3_at 0x4d4d, 2, mov ecx, dword [eax] ; VA=005F5D62
c3_at 0x4d4f, 3, call dword [byte ecx + 0x54] ; VA=005F5D64
c3_at 0x4d52, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5D67
c3_at 0x4d54, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5D69
c3_at 0x4d56, 1, pop edx ; VA=005F5D6B
c3_at 0x4d57, 1, pop ecx ; VA=005F5D6C
c3_at 0x4d58, 1, pop ecx ; VA=005F5D6D
c3_at 0x4d59, 3, mov dword fs:[eax], edx ; VA=005F5D6E
c3_at 0x4d5c, 5, push strict dword 0x5f5d86 ; VA=005F5D71
c3_at 0x4d61, 3, lea eax, [byte ebp - 4] ; VA=005F5D76
c3_at 0x4d64, 5, call near 0x405400 ; VA=005F5D79
c3_at 0x4d69, 1, ret ; VA=005F5D7E
opaque 0x4d6a, 0x1f517f, 0x11
c3_at 0x4d7b, 7, cmp byte [dword eax + 0x2b4], strict byte 0 ; VA=005F5D90
c3_at 0x4d82, 2, je short 0x5f5da5 ; VA=005F5D97
c3_at 0x4d84, 6, mov eax, dword [dword eax + 0x270] ; VA=005F5D99
c3_at 0x4d8a, 5, call near 0x53e624 ; VA=005F5D9F
c3_at 0x4d8f, 1, ret ; VA=005F5DA4
c3_at 0x4d90, 6, mov eax, dword [dword eax + 0x270] ; VA=005F5DA5
c3_at 0x4d96, 2, mov ecx, dword [eax] ; VA=005F5DAB
c3_at 0x4d98, 3, call dword [byte ecx + 0x5c] ; VA=005F5DAD
c3_at 0x4d9b, 1, ret ; VA=005F5DB0
opaque 0x4d9c, 0x1f51b1, 0x3
c3_at 0x4d9f, 1, push ebp ; VA=005F5DB4
c3_at 0x4da0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F5DB5
c3_at 0x4da2, 2, push strict byte 0 ; VA=005F5DB7
c3_at 0x4da4, 1, push ebx ; VA=005F5DB9
c3_at 0x4da5, 1, push esi ; VA=005F5DBA
c3_at 0x4da6, 1, push edi ; VA=005F5DBB
c3_at 0x4da7, 2, c3rr 0x8b, edi, ecx ; mov edi, ecx ; VA=005F5DBC
c3_at 0x4da9, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F5DBE
c3_at 0x4dab, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5DC0
c3_at 0x4dad, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5DC2
c3_at 0x4daf, 1, push ebp ; VA=005F5DC4
c3_at 0x4db0, 5, push strict dword 0x5f5e29 ; VA=005F5DC5
c3_at 0x4db5, 3, push dword fs:[eax] ; VA=005F5DCA
c3_at 0x4db8, 3, mov dword fs:[eax], esp ; VA=005F5DCD
c3_at 0x4dbb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5DD0
c3_at 0x4dbd, 5, call near 0x5f5ae4 ; VA=005F5DD2
c3_at 0x4dc2, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F5DD7
c3_at 0x4dc4, 2, jge short 0x5f5e13 ; VA=005F5DD9
c3_at 0x4dc6, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F5DDB
c3_at 0x4dc8, 2, jl short 0x5f5e13 ; VA=005F5DDD
c3_at 0x4dca, 7, cmp byte [dword ebx + 0x2b4], strict byte 0 ; VA=005F5DDF
c3_at 0x4dd1, 2, je short 0x5f5e04 ; VA=005F5DE6
c3_at 0x4dd3, 3, lea eax, [byte ebp - 4] ; VA=005F5DE8
c3_at 0x4dd6, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F5DEB
c3_at 0x4dd8, 5, call near 0x405cf8 ; VA=005F5DED
c3_at 0x4ddd, 3, mov ecx, dword [byte ebp - 4] ; VA=005F5DF2
c3_at 0x4de0, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5DF5
c3_at 0x4de2, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5DF7
c3_at 0x4de8, 5, call near 0x53e4e8 ; VA=005F5DFD
c3_at 0x4ded, 2, jmp short 0x5f5e13 ; VA=005F5E02
c3_at 0x4def, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F5E04
c3_at 0x4df1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5E06
c3_at 0x4df3, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5E08
c3_at 0x4df9, 2, mov ebx, dword [eax] ; VA=005F5E0E
c3_at 0x4dfb, 3, call dword [byte ebx + 0x20] ; VA=005F5E10
c3_at 0x4dfe, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5E13
c3_at 0x4e00, 1, pop edx ; VA=005F5E15
c3_at 0x4e01, 1, pop ecx ; VA=005F5E16
c3_at 0x4e02, 1, pop ecx ; VA=005F5E17
c3_at 0x4e03, 3, mov dword fs:[eax], edx ; VA=005F5E18
c3_at 0x4e06, 5, push strict dword 0x5f5e30 ; VA=005F5E1B
c3_at 0x4e0b, 3, lea eax, [byte ebp - 4] ; VA=005F5E20
c3_at 0x4e0e, 5, call near 0x405b48 ; VA=005F5E23
c3_at 0x4e13, 1, ret ; VA=005F5E28
c3_at 0x4e14, 5, jmp near 0x404d1c ; VA=005F5E29
c3_at 0x4e19, 2, jmp short 0x5f5e20 ; VA=005F5E2E
c3_at 0x4e1b, 1, pop edi ; VA=005F5E30
c3_at 0x4e1c, 1, pop esi ; VA=005F5E31
c3_at 0x4e1d, 1, pop ebx ; VA=005F5E32
c3_at 0x4e1e, 1, pop ecx ; VA=005F5E33
c3_at 0x4e1f, 1, pop ebp ; VA=005F5E34
c3_at 0x4e20, 1, ret ; VA=005F5E35
opaque 0x4e21, 0x1f5236, 0x2
c3_at 0x4e23, 1, push ebp ; VA=005F5E38
c3_at 0x4e24, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F5E39
c3_at 0x4e26, 2, push strict byte 0 ; VA=005F5E3B
c3_at 0x4e28, 1, push ebx ; VA=005F5E3D
c3_at 0x4e29, 1, push esi ; VA=005F5E3E
c3_at 0x4e2a, 1, push edi ; VA=005F5E3F
c3_at 0x4e2b, 2, c3rr 0x8b, edi, ecx ; mov edi, ecx ; VA=005F5E40
c3_at 0x4e2d, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F5E42
c3_at 0x4e2f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5E44
c3_at 0x4e31, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5E46
c3_at 0x4e33, 1, push ebp ; VA=005F5E48
c3_at 0x4e34, 5, push strict dword 0x5f5ead ; VA=005F5E49
c3_at 0x4e39, 3, push dword fs:[eax] ; VA=005F5E4E
c3_at 0x4e3c, 3, mov dword fs:[eax], esp ; VA=005F5E51
c3_at 0x4e3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5E54
c3_at 0x4e41, 5, call near 0x5f5ae4 ; VA=005F5E56
c3_at 0x4e46, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F5E5B
c3_at 0x4e48, 2, jge short 0x5f5e97 ; VA=005F5E5D
c3_at 0x4e4a, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F5E5F
c3_at 0x4e4c, 2, jl short 0x5f5e97 ; VA=005F5E61
c3_at 0x4e4e, 7, cmp byte [dword ebx + 0x2b4], strict byte 0 ; VA=005F5E63
c3_at 0x4e55, 2, je short 0x5f5e7d ; VA=005F5E6A
c3_at 0x4e57, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F5E6C
c3_at 0x4e59, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5E6E
c3_at 0x4e5b, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5E70
c3_at 0x4e61, 5, call near 0x53e4e8 ; VA=005F5E76
c3_at 0x4e66, 2, jmp short 0x5f5e97 ; VA=005F5E7B
c3_at 0x4e68, 3, lea eax, [byte ebp - 4] ; VA=005F5E7D
c3_at 0x4e6b, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F5E80
c3_at 0x4e6d, 5, call near 0x405688 ; VA=005F5E82
c3_at 0x4e72, 3, mov ecx, dword [byte ebp - 4] ; VA=005F5E87
c3_at 0x4e75, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5E8A
c3_at 0x4e77, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5E8C
c3_at 0x4e7d, 2, mov ebx, dword [eax] ; VA=005F5E92
c3_at 0x4e7f, 3, call dword [byte ebx + 0x20] ; VA=005F5E94
c3_at 0x4e82, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5E97
c3_at 0x4e84, 1, pop edx ; VA=005F5E99
c3_at 0x4e85, 1, pop ecx ; VA=005F5E9A
c3_at 0x4e86, 1, pop ecx ; VA=005F5E9B
c3_at 0x4e87, 3, mov dword fs:[eax], edx ; VA=005F5E9C
c3_at 0x4e8a, 5, push strict dword 0x5f5eb4 ; VA=005F5E9F
c3_at 0x4e8f, 3, lea eax, [byte ebp - 4] ; VA=005F5EA4
c3_at 0x4e92, 5, call near 0x405400 ; VA=005F5EA7
c3_at 0x4e97, 1, ret ; VA=005F5EAC
c3_at 0x4e98, 5, jmp near 0x404d1c ; VA=005F5EAD
c3_at 0x4e9d, 2, jmp short 0x5f5ea4 ; VA=005F5EB2
c3_at 0x4e9f, 1, pop edi ; VA=005F5EB4
c3_at 0x4ea0, 1, pop esi ; VA=005F5EB5
c3_at 0x4ea1, 1, pop ebx ; VA=005F5EB6
c3_at 0x4ea2, 1, pop ecx ; VA=005F5EB7
c3_at 0x4ea3, 1, pop ebp ; VA=005F5EB8
c3_at 0x4ea4, 1, ret ; VA=005F5EB9
opaque 0x4ea5, 0x1f52ba, 0x2
c3_at 0x4ea7, 1, push ebx ; VA=005F5EBC
c3_at 0x4ea8, 1, push esi ; VA=005F5EBD
c3_at 0x4ea9, 1, push edi ; VA=005F5EBE
c3_at 0x4eaa, 2, c3rr 0x8b, edi, ecx ; mov edi, ecx ; VA=005F5EBF
c3_at 0x4eac, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F5EC1
c3_at 0x4eae, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F5EC3
c3_at 0x4eb0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F5EC5
c3_at 0x4eb2, 5, call near 0x5f5ae4 ; VA=005F5EC7
c3_at 0x4eb7, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=005F5ECC
c3_at 0x4eb9, 2, jge short 0x5f5efd ; VA=005F5ECE
c3_at 0x4ebb, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F5ED0
c3_at 0x4ebd, 2, jl short 0x5f5efd ; VA=005F5ED2
c3_at 0x4ebf, 7, cmp byte [dword ebx + 0x2b4], strict byte 0 ; VA=005F5ED4
c3_at 0x4ec6, 2, je short 0x5f5eee ; VA=005F5EDB
c3_at 0x4ec8, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F5EDD
c3_at 0x4eca, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5EDF
c3_at 0x4ecc, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5EE1
c3_at 0x4ed2, 5, call near 0x53e668 ; VA=005F5EE7
c3_at 0x4ed7, 2, jmp short 0x5f5efd ; VA=005F5EEC
c3_at 0x4ed9, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F5EEE
c3_at 0x4edb, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F5EF0
c3_at 0x4edd, 6, mov eax, dword [dword ebx + 0x270] ; VA=005F5EF2
c3_at 0x4ee3, 2, mov ebx, dword [eax] ; VA=005F5EF8
c3_at 0x4ee5, 3, call dword [byte ebx + 0x24] ; VA=005F5EFA
c3_at 0x4ee8, 1, pop edi ; VA=005F5EFD
c3_at 0x4ee9, 1, pop esi ; VA=005F5EFE
c3_at 0x4eea, 1, pop ebx ; VA=005F5EFF
c3_at 0x4eeb, 1, ret ; VA=005F5F00
opaque 0x4eec, 0x1f5301, 0x3
c3_at 0x4eef, 1, push ebp ; VA=005F5F04
c3_at 0x4ef0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F5F05
c3_at 0x4ef2, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F5F07
c3_at 0x4ef4, 1, push ecx ; VA=005F5F09
c3_at 0x4ef5, 1, push ecx ; VA=005F5F0A
c3_at 0x4ef6, 1, push ecx ; VA=005F5F0B
c3_at 0x4ef7, 1, push ecx ; VA=005F5F0C
c3_at 0x4ef8, 1, push ecx ; VA=005F5F0D
c3_at 0x4ef9, 1, push ecx ; VA=005F5F0E
c3_at 0x4efa, 1, push ecx ; VA=005F5F0F
c3_at 0x4efb, 1, push ebx ; VA=005F5F10
c3_at 0x4efc, 1, push esi ; VA=005F5F11
c3_at 0x4efd, 1, push edi ; VA=005F5F12
c3_at 0x4efe, 3, mov dword [byte ebp - 4], eax ; VA=005F5F13
c3_at 0x4f01, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F5F16
c3_at 0x4f03, 1, push ebp ; VA=005F5F18
c3_at 0x4f04, 5, push strict dword 0x5f605b ; VA=005F5F19
c3_at 0x4f09, 3, push dword fs:[eax] ; VA=005F5F1E
c3_at 0x4f0c, 3, mov dword fs:[eax], esp ; VA=005F5F21
c3_at 0x4f0f, 3, mov eax, dword [byte ebp - 4] ; VA=005F5F24
c3_at 0x4f12, 6, cmp dl, byte [dword eax + 0x2b4] ; VA=005F5F27
c3_at 0x4f18, 6, je near 0x5f6030 ; VA=005F5F2D
c3_at 0x4f1e, 3, mov ecx, dword [byte ebp - 4] ; VA=005F5F33
c3_at 0x4f21, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=005F5F36
c3_at 0x4f23, 6, mov byte [dword ecx + 0x2b4], al ; VA=005F5F38
c3_at 0x4f29, 2, c3rr 0x84, al, al ; test al, al ; VA=005F5F3E
c3_at 0x4f2b, 2, je short 0x5f5fba ; VA=005F5F40
c3_at 0x4f2d, 3, mov eax, dword [byte ebp - 4] ; VA=005F5F42
c3_at 0x4f30, 6, mov eax, dword [dword eax + 0x270] ; VA=005F5F45
c3_at 0x4f36, 3, mov dword [byte ebp - 8], eax ; VA=005F5F4B
c3_at 0x4f39, 2, mov dl, strict byte 1 ; VA=005F5F4E
c3_at 0x4f3b, 5, mov eax, dword [dword 0x53df28] ; VA=005F5F50
c3_at 0x4f40, 5, call near 0x53e414 ; VA=005F5F55
c3_at 0x4f45, 3, mov dword [byte ebp - 0xc], eax ; VA=005F5F5A
c3_at 0x4f48, 3, mov eax, dword [byte ebp - 8] ; VA=005F5F5D
c3_at 0x4f4b, 2, mov edx, dword [eax] ; VA=005F5F60
c3_at 0x4f4d, 3, call dword [byte edx + 0x14] ; VA=005F5F62
c3_at 0x4f50, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F5F65
c3_at 0x4f52, 1, dec esi ; VA=005F5F67
c3_at 0x4f53, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F5F68
c3_at 0x4f55, 2, jl short 0x5f5fa4 ; VA=005F5F6A
c3_at 0x4f57, 1, inc esi ; VA=005F5F6C
c3_at 0x4f58, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005F5F6D
c3_at 0x4f5a, 3, lea ecx, [byte ebp - 0x14] ; VA=005F5F6F
c3_at 0x4f5d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F5F72
c3_at 0x4f5f, 3, mov eax, dword [byte ebp - 8] ; VA=005F5F74
c3_at 0x4f62, 2, mov edi, dword [eax] ; VA=005F5F77
c3_at 0x4f64, 3, call dword [byte edi + 0xc] ; VA=005F5F79
c3_at 0x4f67, 3, mov edx, dword [byte ebp - 0x14] ; VA=005F5F7C
c3_at 0x4f6a, 3, lea eax, [byte ebp - 0x10] ; VA=005F5F7F
c3_at 0x4f6d, 5, call near 0x405cf8 ; VA=005F5F82
c3_at 0x4f72, 3, mov eax, dword [byte ebp - 0x10] ; VA=005F5F87
c3_at 0x4f75, 1, push eax ; VA=005F5F8A
c3_at 0x4f76, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F5F8B
c3_at 0x4f78, 3, mov eax, dword [byte ebp - 8] ; VA=005F5F8D
c3_at 0x4f7b, 2, mov ecx, dword [eax] ; VA=005F5F90
c3_at 0x4f7d, 3, call dword [byte ecx + 0x18] ; VA=005F5F92
c3_at 0x4f80, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F5F95
c3_at 0x4f82, 3, mov eax, dword [byte ebp - 0xc] ; VA=005F5F97
c3_at 0x4f85, 1, pop edx ; VA=005F5F9A
c3_at 0x4f86, 5, call near 0x53e5c8 ; VA=005F5F9B
c3_at 0x4f8b, 1, inc ebx ; VA=005F5FA0
c3_at 0x4f8c, 1, dec esi ; VA=005F5FA1
c3_at 0x4f8d, 2, jne short 0x5f5f6f ; VA=005F5FA2
c3_at 0x4f8f, 3, mov eax, dword [byte ebp - 8] ; VA=005F5FA4
c3_at 0x4f92, 5, call near 0x404574 ; VA=005F5FA7
c3_at 0x4f97, 3, mov eax, dword [byte ebp - 4] ; VA=005F5FAC
c3_at 0x4f9a, 3, mov edx, dword [byte ebp - 0xc] ; VA=005F5FAF
c3_at 0x4f9d, 6, mov dword [dword eax + 0x270], edx ; VA=005F5FB2
c3_at 0x4fa3, 2, jmp short 0x5f6030 ; VA=005F5FB8
c3_at 0x4fa5, 2, mov dl, strict byte 1 ; VA=005F5FBA
c3_at 0x4fa7, 5, mov eax, dword [dword 0x4229d8] ; VA=005F5FBC
c3_at 0x4fac, 5, call near 0x404544 ; VA=005F5FC1
c3_at 0x4fb1, 3, mov dword [byte ebp - 8], eax ; VA=005F5FC6
c3_at 0x4fb4, 3, mov eax, dword [byte ebp - 4] ; VA=005F5FC9
c3_at 0x4fb7, 6, mov eax, dword [dword eax + 0x270] ; VA=005F5FCC
c3_at 0x4fbd, 3, mov dword [byte ebp - 0xc], eax ; VA=005F5FD2
c3_at 0x4fc0, 3, mov eax, dword [byte ebp - 0xc] ; VA=005F5FD5
c3_at 0x4fc3, 5, call near 0x53e550 ; VA=005F5FD8
c3_at 0x4fc8, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F5FDD
c3_at 0x4fca, 1, dec esi ; VA=005F5FDF
c3_at 0x4fcb, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F5FE0
c3_at 0x4fcd, 2, jl short 0x5f601c ; VA=005F5FE2
c3_at 0x4fcf, 1, inc esi ; VA=005F5FE4
c3_at 0x4fd0, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005F5FE5
c3_at 0x4fd2, 3, lea ecx, [byte ebp - 0x1c] ; VA=005F5FE7
c3_at 0x4fd5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F5FEA
c3_at 0x4fd7, 3, mov eax, dword [byte ebp - 0xc] ; VA=005F5FEC
c3_at 0x4fda, 5, call near 0x53e4ac ; VA=005F5FEF
c3_at 0x4fdf, 3, mov edx, dword [byte ebp - 0x1c] ; VA=005F5FF4
c3_at 0x4fe2, 3, lea eax, [byte ebp - 0x18] ; VA=005F5FF7
c3_at 0x4fe5, 5, call near 0x405688 ; VA=005F5FFA
c3_at 0x4fea, 3, mov eax, dword [byte ebp - 0x18] ; VA=005F5FFF
c3_at 0x4fed, 1, push eax ; VA=005F6002
c3_at 0x4fee, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F6003
c3_at 0x4ff0, 3, mov eax, dword [byte ebp - 0xc] ; VA=005F6005
c3_at 0x4ff3, 5, call near 0x53e600 ; VA=005F6008
c3_at 0x4ff8, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F600D
c3_at 0x4ffa, 3, mov eax, dword [byte ebp - 8] ; VA=005F600F
c3_at 0x4ffd, 1, pop edx ; VA=005F6012
c3_at 0x4ffe, 2, mov edi, dword [eax] ; VA=005F6013
c3_at 0x5000, 3, call dword [byte edi + 0x3c] ; VA=005F6015
c3_at 0x5003, 1, inc ebx ; VA=005F6018
c3_at 0x5004, 1, dec esi ; VA=005F6019
c3_at 0x5005, 2, jne short 0x5f5fe7 ; VA=005F601A
c3_at 0x5007, 3, mov eax, dword [byte ebp - 0xc] ; VA=005F601C
c3_at 0x500a, 5, call near 0x404574 ; VA=005F601F
c3_at 0x500f, 3, mov eax, dword [byte ebp - 4] ; VA=005F6024
c3_at 0x5012, 3, mov edx, dword [byte ebp - 8] ; VA=005F6027
c3_at 0x5015, 6, mov dword [dword eax + 0x270], edx ; VA=005F602A
c3_at 0x501b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F6030
c3_at 0x501d, 1, pop edx ; VA=005F6032
c3_at 0x501e, 1, pop ecx ; VA=005F6033
c3_at 0x501f, 1, pop ecx ; VA=005F6034
c3_at 0x5020, 3, mov dword fs:[eax], edx ; VA=005F6035
c3_at 0x5023, 5, push strict dword 0x5f6062 ; VA=005F6038
c3_at 0x5028, 3, lea eax, [byte ebp - 0x1c] ; VA=005F603D
c3_at 0x502b, 5, call near 0x405b48 ; VA=005F6040
c3_at 0x5030, 3, lea eax, [byte ebp - 0x18] ; VA=005F6045
c3_at 0x5033, 5, mov edx, strict dword 2 ; VA=005F6048
c3_at 0x5038, 5, call near 0x405424 ; VA=005F604D
c3_at 0x503d, 3, lea eax, [byte ebp - 0x10] ; VA=005F6052
c3_at 0x5040, 5, call near 0x405b48 ; VA=005F6055
c3_at 0x5045, 1, ret ; VA=005F605A
opaque 0x5046, 0x1f545b, 0x11
c3_at 0x5057, 1, push ebp ; VA=005F606C
c3_at 0x5058, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F606D
c3_at 0x505a, 1, push ecx ; VA=005F606F
c3_at 0x505b, 1, push ebx ; VA=005F6070
c3_at 0x505c, 1, push esi ; VA=005F6071
c3_at 0x505d, 1, push edi ; VA=005F6072
c3_at 0x505e, 3, mov dword [byte ebp - 4], ecx ; VA=005F6073
c3_at 0x5061, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F6076
c3_at 0x5063, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F6078
c3_at 0x5065, 2, mov dl, strict byte 1 ; VA=005F607A
c3_at 0x5067, 5, mov eax, dword [dword 0x5f43fc] ; VA=005F607C
c3_at 0x506c, 5, call near 0x404544 ; VA=005F6081
c3_at 0x5071, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F6086
c3_at 0x5073, 1, push esi ; VA=005F6088
c3_at 0x5074, 2, c3rr 0x8b, esi, edi ; mov esi, edi ; VA=005F6089
c3_at 0x5076, 3, lea edi, [byte ebx + 4] ; VA=005F608B
c3_at 0x5079, 1, db 0xa5 ; VA=005F608E OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x507a, 1, db 0xa5 ; VA=005F608F OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x507b, 1, db 0xa5 ; VA=005F6090 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x507c, 1, db 0xa5 ; VA=005F6091 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x507d, 1, pop esi ; VA=005F6092
c3_at 0x507e, 3, mov eax, dword [byte ebp - 4] ; VA=005F6093
c3_at 0x5081, 3, mov dword [byte ebx + 0x14], eax ; VA=005F6096
c3_at 0x5084, 3, mov al, byte [byte ebp + 8] ; VA=005F6099
c3_at 0x5087, 3, mov byte [byte ebx + 0x18], al ; VA=005F609C
c3_at 0x508a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F609F
c3_at 0x508c, 6, mov eax, dword [dword esi + 0x2b0] ; VA=005F60A1
c3_at 0x5092, 5, call near 0x89e558 ; VA=005F60A7
c3_at 0x5097, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F60AC
c3_at 0x5099, 1, pop edi ; VA=005F60AE
c3_at 0x509a, 1, pop esi ; VA=005F60AF
c3_at 0x509b, 1, pop ebx ; VA=005F60B0
c3_at 0x509c, 1, pop ecx ; VA=005F60B1
c3_at 0x509d, 1, pop ebp ; VA=005F60B2
c3_at 0x509e, 3, ret 4 ; VA=005F60B3
opaque 0x50a1, 0x1f54b6, 0x72
c3_at 0x5113, 6, mov eax, dword [dword eax + 0x2b0] ; VA=005F6128
c3_at 0x5119, 2, mov edx, dword [eax] ; VA=005F612E
c3_at 0x511b, 3, call dword [byte edx + 0x4c] ; VA=005F6130
c3_at 0x511e, 1, ret ; VA=005F6133
c3_at 0x511f, 1, push ebx ; VA=005F6134
c3_at 0x5120, 1, push esi ; VA=005F6135
c3_at 0x5121, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=005F6136
c3_at 0x5123, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=005F6138
c3_at 0x5125, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F613A
c3_at 0x5127, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F613C
c3_at 0x5129, 1, push edx ; VA=005F613E
c3_at 0x512a, 1, push eax ; VA=005F613F
c3_at 0x512b, 6, mov esi, dword [dword ecx + 0x2b0] ; VA=005F6140
c3_at 0x5131, 3, mov eax, dword [byte esi + 0xc] ; VA=005F6146
c3_at 0x5134, 1, cdq ; VA=005F6149
c3_at 0x5135, 4, cmp edx, dword [byte esp + 4] ; VA=005F614A
c3_at 0x5139, 2, jne short 0x5f6159 ; VA=005F614E
c3_at 0x513b, 3, cmp eax, dword [esp] ; VA=005F6150
c3_at 0x513e, 1, pop edx ; VA=005F6153
c3_at 0x513f, 1, pop eax ; VA=005F6154
c3_at 0x5140, 2, jbe short 0x5f6166 ; VA=005F6155
c3_at 0x5142, 2, jmp short 0x5f615d ; VA=005F6157
c3_at 0x5144, 1, pop edx ; VA=005F6159
c3_at 0x5145, 1, pop eax ; VA=005F615A
c3_at 0x5146, 2, jle short 0x5f6166 ; VA=005F615B
c3_at 0x5148, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F615D
c3_at 0x514a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F615F
c3_at 0x514c, 5, call near 0x89e128 ; VA=005F6161
c3_at 0x5151, 1, pop esi ; VA=005F6166
c3_at 0x5152, 1, pop ebx ; VA=005F6167
c3_at 0x5153, 1, ret ; VA=005F6168
opaque 0x5154, 0x1f5569, 0x3
c3_at 0x5157, 6, mov eax, dword [dword eax + 0x2b0] ; VA=005F616C
c3_at 0x515d, 3, mov eax, dword [byte eax + 0xc] ; VA=005F6172
c3_at 0x5160, 1, ret ; VA=005F6175
opaque 0x5161, 0x1f5576, 0x2
c3_at 0x5163, 1, push ebx ; VA=005F6178
c3_at 0x5164, 1, push esi ; VA=005F6179
c3_at 0x5165, 1, push edi ; VA=005F617A
c3_at 0x5166, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F617B
c3_at 0x5168, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F617D
c3_at 0x516a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F617F
c3_at 0x516c, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F6181
c3_at 0x516e, 1, push edx ; VA=005F6183
c3_at 0x516f, 1, push eax ; VA=005F6184
c3_at 0x5170, 6, mov edi, dword [dword ebx + 0x2b0] ; VA=005F6185
c3_at 0x5176, 3, mov eax, dword [byte edi + 0xc] ; VA=005F618B
c3_at 0x5179, 1, cdq ; VA=005F618E
c3_at 0x517a, 4, cmp edx, dword [byte esp + 4] ; VA=005F618F
c3_at 0x517e, 2, jne short 0x5f619e ; VA=005F6193
c3_at 0x5180, 3, cmp eax, dword [esp] ; VA=005F6195
c3_at 0x5183, 1, pop edx ; VA=005F6198
c3_at 0x5184, 1, pop eax ; VA=005F6199
c3_at 0x5185, 2, jbe short 0x5f61ad ; VA=005F619A
c3_at 0x5187, 2, jmp short 0x5f61a2 ; VA=005F619C
c3_at 0x5189, 1, pop edx ; VA=005F619E
c3_at 0x518a, 1, pop eax ; VA=005F619F
c3_at 0x518b, 2, jle short 0x5f61ad ; VA=005F61A0
c3_at 0x518d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F61A2
c3_at 0x518f, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F61A4
c3_at 0x5191, 5, call near 0x89df30 ; VA=005F61A6
c3_at 0x5196, 2, jmp short 0x5f61af ; VA=005F61AB
c3_at 0x5198, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F61AD
c3_at 0x519a, 1, pop edi ; VA=005F61AF
c3_at 0x519b, 1, pop esi ; VA=005F61B0
c3_at 0x519c, 1, pop ebx ; VA=005F61B1
c3_at 0x519d, 1, ret ; VA=005F61B2
opaque 0x519e, 0x1f55b3, 0x1
c3_at 0x519f, 1, push ebp ; VA=005F61B4
c3_at 0x51a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F61B5
c3_at 0x51a2, 1, push ecx ; VA=005F61B7
c3_at 0x51a3, 1, push ebx ; VA=005F61B8
c3_at 0x51a4, 1, push esi ; VA=005F61B9
c3_at 0x51a5, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005F61BA
c3_at 0x51a7, 2, je short 0x5f61c6 ; VA=005F61BC
c3_at 0x51a9, 3, add esp, strict byte -0x10 ; VA=005F61BE
c3_at 0x51ac, 5, call near 0x4048ec ; VA=005F61C1
c3_at 0x51b1, 3, mov byte [byte ebp - 1], dl ; VA=005F61C6
c3_at 0x51b4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F61C9
c3_at 0x51b6, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F61CB
c3_at 0x51b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F61CD
c3_at 0x51ba, 5, call near 0x86bf8c ; VA=005F61CF
c3_at 0x51bf, 6, mov al, byte [dword ebx + 0x170] ; VA=005F61D4
c3_at 0x51c5, 6, or al, byte [dword 0x5f6264] ; VA=005F61DA
c3_at 0x51cb, 6, mov byte [dword ebx + 0x170], al ; VA=005F61E0
c3_at 0x51d1, 6, mov edx, dword [dword 0x5f4458] ; VA=005F61E6
c3_at 0x51d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F61EC
c3_at 0x51d9, 2, mov ecx, dword [eax] ; VA=005F61EE
c3_at 0x51db, 3, call dword [byte ecx + 0x6c] ; VA=005F61F0
c3_at 0x51de, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F61F3
c3_at 0x51e0, 6, mov dword [dword ebx + 0x268], esi ; VA=005F61F5
c3_at 0x51e6, 7, mov byte [dword esi + 0xc6], strict byte 1 ; VA=005F61FB
c3_at 0x51ed, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6202
c3_at 0x51ef, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F6204
c3_at 0x51f1, 2, mov ecx, dword [eax] ; VA=005F6206
c3_at 0x51f3, 3, call dword [byte ecx + 0x38] ; VA=005F6208
c3_at 0x51f6, 6, mov eax, dword [dword ebx + 0x268] ; VA=005F620B
c3_at 0x51fc, 7, mov byte [dword eax + 0xb4], strict byte 5 ; VA=005F6211
c3_at 0x5203, 7, mov byte [dword eax + 0xb5], strict byte 6 ; VA=005F6218
c3_at 0x520a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F621F
c3_at 0x520c, 6, mov dword [dword eax + 0xb8], edx ; VA=005F6221
c3_at 0x5212, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F6227
c3_at 0x5214, 6, mov dword [dword eax + 0xbc], edx ; VA=005F6229
c3_at 0x521a, 6, mov dword [dword eax + 0x28c], ebx ; VA=005F622F
c3_at 0x5220, 10, mov dword [dword eax + 0x288], strict dword 0x5f64a8 ; VA=005F6235
c3_at 0x522a, 6, mov dword [dword eax + 0x2ac], ebx ; VA=005F623F
c3_at 0x5230, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F6245
c3_at 0x5232, 4, cmp byte [byte ebp - 1], strict byte 0 ; VA=005F6247
c3_at 0x5236, 2, je short 0x5f625c ; VA=005F624B
c3_at 0x5238, 5, call near 0x404944 ; VA=005F624D
c3_at 0x523d, 7, pop dword fs:[dword 0] ; VA=005F6252
c3_at 0x5244, 3, add esp, strict byte 0xc ; VA=005F6259
c3_at 0x5247, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F625C
c3_at 0x5249, 1, pop esi ; VA=005F625E
c3_at 0x524a, 1, pop ebx ; VA=005F625F
c3_at 0x524b, 1, pop ecx ; VA=005F6260
c3_at 0x524c, 1, pop ebp ; VA=005F6261
c3_at 0x524d, 1, ret ; VA=005F6262
opaque 0x524e, 0x1f5663, 0x39
c3_at 0x5287, 1, push ebx ; VA=005F629C
c3_at 0x5288, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F629D
c3_at 0x528a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F629F
c3_at 0x528c, 5, call near 0x5f6390 ; VA=005F62A1
c3_at 0x5291, 2, c3rr 0x84, al, al ; test al, al ; VA=005F62A6
c3_at 0x5293, 2, je short 0x5f62be ; VA=005F62A8
c3_at 0x5295, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F62AA
c3_at 0x5297, 6, mov eax, dword [dword ebx + 0x268] ; VA=005F62AC
c3_at 0x529d, 2, mov ecx, dword [eax] ; VA=005F62B2
c3_at 0x529f, 3, call dword [byte ecx + 0x38] ; VA=005F62B4
c3_at 0x52a2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F62B7
c3_at 0x52a4, 5, mov dword [dword 0x9043d4], eax ; VA=005F62B9
c3_at 0x52a9, 1, pop ebx ; VA=005F62BE
c3_at 0x52aa, 1, ret ; VA=005F62BF
c3_at 0x52ab, 1, push ebx ; VA=005F62C0
c3_at 0x52ac, 1, push esi ; VA=005F62C1
c3_at 0x52ad, 1, push edi ; VA=005F62C2
c3_at 0x52ae, 1, push ecx ; VA=005F62C3
c3_at 0x52af, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F62C4
c3_at 0x52b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F62C6
c3_at 0x52b3, 5, call near 0x5f6390 ; VA=005F62C8
c3_at 0x52b8, 2, c3rr 0x84, al, al ; test al, al ; VA=005F62CD
c3_at 0x52ba, 6, jne near 0x5f6388 ; VA=005F62CF
c3_at 0x52c0, 7, cmp dword [dword 0x9043d4], strict byte 0 ; VA=005F62D5
c3_at 0x52c7, 2, je short 0x5f62e8 ; VA=005F62DC
c3_at 0x52c9, 5, mov eax, dword [dword 0x9043d4] ; VA=005F62DE
c3_at 0x52ce, 5, call near 0x5f629c ; VA=005F62E3
c3_at 0x52d3, 6, mov dword [dword 0x9043d4], ebx ; VA=005F62E8
c3_at 0x52d9, 2, mov dl, strict byte 1 ; VA=005F62EE
c3_at 0x52db, 6, mov eax, dword [dword ebx + 0x268] ; VA=005F62F0
c3_at 0x52e1, 2, mov ecx, dword [eax] ; VA=005F62F6
c3_at 0x52e3, 3, call dword [byte ecx + 0x38] ; VA=005F62F8
c3_at 0x52e6, 6, mov eax, dword [dword ebx + 0x268] ; VA=005F62FB
c3_at 0x52ec, 5, call near 0x5f5ae4 ; VA=005F6301
c3_at 0x52f1, 6, mov esi, dword [dword ebx + 0x268] ; VA=005F6306
c3_at 0x52f7, 6, mov edi, dword [dword esi + 0x274] ; VA=005F630C
c3_at 0x52fd, 2, c3rr 0x2b, eax, edi ; sub eax, edi ; VA=005F6312
c3_at 0x52ff, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F6314
c3_at 0x5301, 2, jle short 0x5f637b ; VA=005F6316
c3_at 0x5303, 6, mov eax, dword [dword esi + 0x280] ; VA=005F6318
c3_at 0x5309, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F631E
c3_at 0x530b, 2, jl short 0x5f6336 ; VA=005F6320
c3_at 0x530d, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F6322
c3_at 0x530f, 2, sar edi, 1 ; VA=005F6324
c3_at 0x5311, 2, jns short 0x5f632b ; VA=005F6326
c3_at 0x5313, 3, adc edi, strict byte 0 ; VA=005F6328
c3_at 0x5316, 2, c3rr 0x2b, edx, edi ; sub edx, edi ; VA=005F632B
c3_at 0x5318, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F632D
c3_at 0x531a, 5, call near 0x5f5674 ; VA=005F632F
c3_at 0x531f, 2, jmp short 0x5f6340 ; VA=005F6334
c3_at 0x5321, 3, or edx, strict byte 0xffffffff ; VA=005F6336
c3_at 0x5324, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6339
c3_at 0x5326, 5, call near 0x5f5674 ; VA=005F633B
c3_at 0x532b, 6, mov esi, dword [dword ebx + 0x268] ; VA=005F6340
c3_at 0x5331, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6346
c3_at 0x5333, 5, call near 0x5f5ae4 ; VA=005F6348
c3_at 0x5338, 6, mov edx, dword [dword ebx + 0x268] ; VA=005F634D
c3_at 0x533e, 6, sub eax, dword [dword edx + 0x274] ; VA=005F6353
c3_at 0x5344, 3, mov dword [esp], eax ; VA=005F6359
c3_at 0x5347, 3, fild dword [esp] ; VA=005F635C
c3_at 0x534a, 6, fild dword [dword esi + 0x278] ; VA=005F635F
c3_at 0x5350, 2, fdivrp st1 ; VA=005F6365
c3_at 0x5352, 3, add esp, strict byte -4 ; VA=005F6367
c3_at 0x5355, 3, fstp dword [esp] ; VA=005F636A
c3_at 0x5358, 1, wait ; VA=005F636D
c3_at 0x5359, 6, mov eax, dword [dword esi + 0x2a8] ; VA=005F636E
c3_at 0x535f, 5, call near 0x5a8c70 ; VA=005F6374
c3_at 0x5364, 2, jmp short 0x5f6388 ; VA=005F6379
c3_at 0x5366, 2, push strict byte 0 ; VA=005F637B
c3_at 0x5368, 6, mov eax, dword [dword esi + 0x2a8] ; VA=005F637D
c3_at 0x536e, 5, call near 0x5a8c70 ; VA=005F6383
c3_at 0x5373, 1, pop edx ; VA=005F6388
c3_at 0x5374, 1, pop edi ; VA=005F6389
c3_at 0x5375, 1, pop esi ; VA=005F638A
c3_at 0x5376, 1, pop ebx ; VA=005F638B
c3_at 0x5377, 1, ret ; VA=005F638C
opaque 0x5378, 0x1f578d, 0x3
c3_at 0x537b, 6, cmp eax, dword [dword 0x9043d4] ; VA=005F6390
c3_at 0x5381, 3, sete al ; VA=005F6396
c3_at 0x5384, 1, ret ; VA=005F6399
opaque 0x5385, 0x1f579a, 0x106
c3_at 0x548b, 1, push ebp ; VA=005F64A0
c3_at 0x548c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F64A1
c3_at 0x548e, 1, pop ebp ; VA=005F64A3
c3_at 0x548f, 3, ret 8 ; VA=005F64A4
opaque 0x5492, 0x1f58a7, 0x589
c3_at 0x5a1b, 1, push ebx ; VA=005F6A30
c3_at 0x5a1c, 1, push esi ; VA=005F6A31
c3_at 0x5a1d, 1, push edi ; VA=005F6A32
c3_at 0x5a1e, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F6A33
c3_at 0x5a20, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F6A35
c3_at 0x5a22, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F6A37
c3_at 0x5a24, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6A39
c3_at 0x5a26, 5, call near 0x5f6bf0 ; VA=005F6A3B
c3_at 0x5a2b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F6A40
c3_at 0x5a2d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005F6A42
c3_at 0x5a2f, 2, jne short 0x5f6aa7 ; VA=005F6A44
c3_at 0x5a31, 6, mov edx, dword [dword 0x5f659c] ; VA=005F6A46
c3_at 0x5a37, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6A4C
c3_at 0x5a39, 2, mov ecx, dword [eax] ; VA=005F6A4E
c3_at 0x5a3b, 3, call dword [byte ecx + 0x6c] ; VA=005F6A50
c3_at 0x5a3e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F6A53
c3_at 0x5a40, 6, lea eax, [dword ebx + 0x174] ; VA=005F6A55
c3_at 0x5a46, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F6A5B
c3_at 0x5a48, 5, call near 0x405454 ; VA=005F6A5D
c3_at 0x5a4d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6A62
c3_at 0x5a4f, 5, call near 0x86c8c4 ; VA=005F6A64
c3_at 0x5a54, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F6A69
c3_at 0x5a56, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F6A6B
c3_at 0x5a58, 2, mov ecx, dword [eax] ; VA=005F6A6D
c3_at 0x5a5a, 6, call dword [dword ecx + 0x168] ; VA=005F6A6F
c3_at 0x5a60, 6, mov dword [dword ebx + 0x29c], esi ; VA=005F6A75
c3_at 0x5a66, 10, mov dword [dword ebx + 0x298], strict dword 0x5f6dbc ; VA=005F6A7B
c3_at 0x5a70, 2, mov dl, strict byte 1 ; VA=005F6A85
c3_at 0x5a72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F6A87
c3_at 0x5a74, 2, mov ecx, dword [eax] ; VA=005F6A89
c3_at 0x5a76, 6, call dword [dword ecx + 0x170] ; VA=005F6A8B
c3_at 0x5a7c, 7, cmp dword [dword esi + 0x268], strict byte 0 ; VA=005F6A91
c3_at 0x5a83, 2, jne short 0x5f6aa7 ; VA=005F6A98
c3_at 0x5a85, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=005F6A9A
c3_at 0x5a87, 2, je short 0x5f6aa7 ; VA=005F6A9C
c3_at 0x5a89, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F6A9E
c3_at 0x5a8b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6AA0
c3_at 0x5a8d, 5, call near 0x5f6b10 ; VA=005F6AA2
c3_at 0x5a92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F6AA7
c3_at 0x5a94, 1, pop edi ; VA=005F6AA9
c3_at 0x5a95, 1, pop esi ; VA=005F6AAA
c3_at 0x5a96, 1, pop ebx ; VA=005F6AAB
c3_at 0x5a97, 1, ret ; VA=005F6AAC
opaque 0x5a98, 0x1f5ead, 0x3
c3_at 0x5a9b, 1, push ebx ; VA=005F6AB0
c3_at 0x5a9c, 1, push esi ; VA=005F6AB1
c3_at 0x5a9d, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F6AB2
c3_at 0x5a9f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F6AB4
c3_at 0x5aa1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F6AB6
c3_at 0x5aa3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F6AB8
c3_at 0x5aa5, 5, call near 0x5f6bf0 ; VA=005F6ABA
c3_at 0x5aaa, 5, call near 0x404574 ; VA=005F6ABF
c3_at 0x5aaf, 6, mov edx, dword [dword ebx + 0x268] ; VA=005F6AC4
c3_at 0x5ab5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6ACA
c3_at 0x5ab7, 5, call near 0x40be30 ; VA=005F6ACC
c3_at 0x5abc, 2, c3rr 0x84, al, al ; test al, al ; VA=005F6AD1
c3_at 0x5abe, 2, je short 0x5f6ae0 ; VA=005F6AD3
c3_at 0x5ac0, 6, lea eax, [dword ebx + 0x268] ; VA=005F6AD5
c3_at 0x5ac6, 5, call near 0x405400 ; VA=005F6ADB
c3_at 0x5acb, 1, pop esi ; VA=005F6AE0
c3_at 0x5acc, 1, pop ebx ; VA=005F6AE1
c3_at 0x5acd, 1, ret ; VA=005F6AE2
opaque 0x5ace, 0x1f5ee3, 0x1
c3_at 0x5acf, 6, mov edx, dword [dword eax + 0x268] ; VA=005F6AE4
c3_at 0x5ad5, 5, call near 0x5f6bf0 ; VA=005F6AEA
c3_at 0x5ada, 1, ret ; VA=005F6AEF
c3_at 0x5adb, 2, c3rr 0x85, edx, edx ; test edx, edx ; VA=005F6AF0
c3_at 0x5add, 2, jne short 0x5f6afc ; VA=005F6AF2
c3_at 0x5adf, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F6AF4
c3_at 0x5ae1, 5, call near 0x5f6b10 ; VA=005F6AF6
c3_at 0x5ae6, 1, ret ; VA=005F6AFB
c3_at 0x5ae7, 3, cmp eax, dword [byte edx + 0x58] ; VA=005F6AFC
c3_at 0x5aea, 2, jne short 0x5f6b0c ; VA=005F6AFF
c3_at 0x5aec, 6, mov edx, dword [dword edx + 0x174] ; VA=005F6B01
c3_at 0x5af2, 5, call near 0x5f6b10 ; VA=005F6B07
c3_at 0x5af7, 1, ret ; VA=005F6B0C
opaque 0x5af8, 0x1f5f0d, 0x3
c3_at 0x5afb, 1, push ebx ; VA=005F6B10
c3_at 0x5afc, 1, push esi ; VA=005F6B11
c3_at 0x5afd, 1, push edi ; VA=005F6B12
c3_at 0x5afe, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F6B13
c3_at 0x5b00, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F6B15
c3_at 0x5b02, 6, mov edx, dword [dword ebx + 0x268] ; VA=005F6B17
c3_at 0x5b08, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F6B1D
c3_at 0x5b0a, 5, call near 0x40be30 ; VA=005F6B1F
c3_at 0x5b0f, 2, c3rr 0x84, al, al ; test al, al ; VA=005F6B24
c3_at 0x5b11, 2, jne short 0x5f6b92 ; VA=005F6B26
c3_at 0x5b13, 6, mov edx, dword [dword ebx + 0x268] ; VA=005F6B28
c3_at 0x5b19, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F6B2E
c3_at 0x5b1b, 5, call near 0x5f6bf0 ; VA=005F6B30
c3_at 0x5b20, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F6B35
c3_at 0x5b22, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F6B37
c3_at 0x5b24, 2, je short 0x5f6b47 ; VA=005F6B39
c3_at 0x5b26, 2, mov dl, strict byte 1 ; VA=005F6B3B
c3_at 0x5b28, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6B3D
c3_at 0x5b2a, 2, mov ecx, dword [eax] ; VA=005F6B3F
c3_at 0x5b2c, 6, call dword [dword ecx + 0x170] ; VA=005F6B41
c3_at 0x5b32, 6, lea eax, [dword ebx + 0x268] ; VA=005F6B47
c3_at 0x5b38, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F6B4D
c3_at 0x5b3a, 5, call near 0x405454 ; VA=005F6B4F
c3_at 0x5b3f, 6, mov edx, dword [dword ebx + 0x268] ; VA=005F6B54
c3_at 0x5b45, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F6B5A
c3_at 0x5b47, 5, call near 0x5f6bf0 ; VA=005F6B5C
c3_at 0x5b4c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F6B61
c3_at 0x5b4e, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F6B63
c3_at 0x5b50, 2, je short 0x5f6b7a ; VA=005F6B65
c3_at 0x5b52, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6B67
c3_at 0x5b54, 5, call near 0x869cd4 ; VA=005F6B69
c3_at 0x5b59, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F6B6E
c3_at 0x5b5b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6B70
c3_at 0x5b5d, 2, mov ecx, dword [eax] ; VA=005F6B72
c3_at 0x5b5f, 6, call dword [dword ecx + 0x170] ; VA=005F6B74
c3_at 0x5b65, 8, cmp word [dword ebx + 0x272], strict byte 0 ; VA=005F6B7A
c3_at 0x5b6d, 2, je short 0x5f6b92 ; VA=005F6B82
c3_at 0x5b6f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F6B84
c3_at 0x5b71, 6, mov eax, dword [dword ebx + 0x274] ; VA=005F6B86
c3_at 0x5b77, 6, call dword [dword ebx + 0x270] ; VA=005F6B8C
c3_at 0x5b7d, 1, pop edi ; VA=005F6B92
c3_at 0x5b7e, 1, pop esi ; VA=005F6B93
c3_at 0x5b7f, 1, pop ebx ; VA=005F6B94
c3_at 0x5b80, 1, ret ; VA=005F6B95
opaque 0x5b81, 0x1f5f96, 0x5a
c3_at 0x5bdb, 1, push ebx ; VA=005F6BF0
c3_at 0x5bdc, 1, push esi ; VA=005F6BF1
c3_at 0x5bdd, 1, push edi ; VA=005F6BF2
c3_at 0x5bde, 1, push ebp ; VA=005F6BF3
c3_at 0x5bdf, 2, c3rr 0x8b, ebp, edx ; mov ebp, edx ; VA=005F6BF4
c3_at 0x5be1, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F6BF6
c3_at 0x5be3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6BF8
c3_at 0x5be5, 5, call near 0x4c9d90 ; VA=005F6BFA
c3_at 0x5bea, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=005F6BFF
c3_at 0x5bec, 1, dec edi ; VA=005F6C01
c3_at 0x5bed, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=005F6C02
c3_at 0x5bef, 2, jl short 0x5f6c4a ; VA=005F6C04
c3_at 0x5bf1, 1, inc edi ; VA=005F6C06
c3_at 0x5bf2, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005F6C07
c3_at 0x5bf4, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F6C09
c3_at 0x5bf6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6C0B
c3_at 0x5bf8, 5, call near 0x4c9d70 ; VA=005F6C0D
c3_at 0x5bfd, 6, mov edx, dword [dword 0x5f659c] ; VA=005F6C12
c3_at 0x5c03, 5, call near 0x40470c ; VA=005F6C18
c3_at 0x5c08, 2, c3rr 0x84, al, al ; test al, al ; VA=005F6C1D
c3_at 0x5c0a, 2, je short 0x5f6c46 ; VA=005F6C1F
c3_at 0x5c0c, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F6C21
c3_at 0x5c0e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6C23
c3_at 0x5c10, 5, call near 0x4c9d70 ; VA=005F6C25
c3_at 0x5c15, 6, mov eax, dword [dword eax + 0x174] ; VA=005F6C2A
c3_at 0x5c1b, 2, c3rr 0x8b, edx, ebp ; mov edx, ebp ; VA=005F6C30
c3_at 0x5c1d, 5, call near 0x40be30 ; VA=005F6C32
c3_at 0x5c22, 2, c3rr 0x84, al, al ; test al, al ; VA=005F6C37
c3_at 0x5c24, 2, je short 0x5f6c46 ; VA=005F6C39
c3_at 0x5c26, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F6C3B
c3_at 0x5c28, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6C3D
c3_at 0x5c2a, 5, call near 0x4c9d70 ; VA=005F6C3F
c3_at 0x5c2f, 2, jmp short 0x5f6c4c ; VA=005F6C44
c3_at 0x5c31, 1, inc ebx ; VA=005F6C46
c3_at 0x5c32, 1, dec edi ; VA=005F6C47
c3_at 0x5c33, 2, jne short 0x5f6c09 ; VA=005F6C48
c3_at 0x5c35, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F6C4A
c3_at 0x5c37, 1, pop ebp ; VA=005F6C4C
c3_at 0x5c38, 1, pop edi ; VA=005F6C4D
c3_at 0x5c39, 1, pop esi ; VA=005F6C4E
c3_at 0x5c3a, 1, pop ebx ; VA=005F6C4F
c3_at 0x5c3b, 1, ret ; VA=005F6C50
opaque 0x5c3c, 0x1f6051, 0x10f
c3_at 0x5d4b, 1, push ebp ; VA=005F6D60
c3_at 0x5d4c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F6D61
c3_at 0x5d4e, 1, push ebx ; VA=005F6D63
c3_at 0x5d4f, 1, push esi ; VA=005F6D64
c3_at 0x5d50, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F6D65
c3_at 0x5d52, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F6D67
c3_at 0x5d54, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F6D69
c3_at 0x5d56, 5, call near 0x5f6d94 ; VA=005F6D6B
c3_at 0x5d5b, 6, mov edx, dword [dword eax + 0x268] ; VA=005F6D70
c3_at 0x5d61, 6, mov eax, dword [dword ebx + 0x174] ; VA=005F6D76
c3_at 0x5d67, 5, call near 0x40be30 ; VA=005F6D7C
c3_at 0x5d6c, 1, push eax ; VA=005F6D81
c3_at 0x5d6d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F6D82
c3_at 0x5d6f, 2, mov cl, strict byte 1 ; VA=005F6D84
c3_at 0x5d71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F6D86
c3_at 0x5d73, 5, call near 0x57e11c ; VA=005F6D88
c3_at 0x5d78, 1, pop esi ; VA=005F6D8D
c3_at 0x5d79, 1, pop ebx ; VA=005F6D8E
c3_at 0x5d7a, 1, pop ebp ; VA=005F6D8F
c3_at 0x5d7b, 3, ret 4 ; VA=005F6D90
opaque 0x5d7e, 0x1f6193, 0x1
c3_at 0x5d7f, 1, push ebx ; VA=005F6D94
c3_at 0x5d80, 1, push esi ; VA=005F6D95
c3_at 0x5d81, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F6D96
c3_at 0x5d83, 3, mov esi, dword [byte ebx + 0x58] ; VA=005F6D98
c3_at 0x5d86, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6D9B
c3_at 0x5d88, 6, mov edx, dword [dword 0x5f67ac] ; VA=005F6D9D
c3_at 0x5d8e, 5, call near 0x40470c ; VA=005F6DA3
c3_at 0x5d93, 2, c3rr 0x84, al, al ; test al, al ; VA=005F6DA8
c3_at 0x5d95, 2, je short 0x5f6db1 ; VA=005F6DAA
c3_at 0x5d97, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F6DAC
c3_at 0x5d99, 1, pop esi ; VA=005F6DAE
c3_at 0x5d9a, 1, pop ebx ; VA=005F6DAF
c3_at 0x5d9b, 1, ret ; VA=005F6DB0
c3_at 0x5d9c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F6DB1
c3_at 0x5d9e, 1, pop esi ; VA=005F6DB3
c3_at 0x5d9f, 1, pop ebx ; VA=005F6DB4
c3_at 0x5da0, 1, ret ; VA=005F6DB5
opaque 0x5da1, 0x1f61b6, 0x2
c3_at 0x5da3, 1, ret ; VA=005F6DB8
opaque 0x5da4, 0x1f61b9, 0x27
c3_at 0x5dcb, 1, push ebp ; VA=005F6DE0
c3_at 0x5dcc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F6DE1
c3_at 0x5dce, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F6DE3
c3_at 0x5dd0, 1, push ebp ; VA=005F6DE5
c3_at 0x5dd1, 5, push strict dword 0x5f6e05 ; VA=005F6DE6
c3_at 0x5dd6, 3, push dword fs:[eax] ; VA=005F6DEB
c3_at 0x5dd9, 3, mov dword fs:[eax], esp ; VA=005F6DEE
c3_at 0x5ddc, 6, inc dword [dword 0x9043d8] ; VA=005F6DF1
c3_at 0x5de2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F6DF7
c3_at 0x5de4, 1, pop edx ; VA=005F6DF9
c3_at 0x5de5, 1, pop ecx ; VA=005F6DFA
c3_at 0x5de6, 1, pop ecx ; VA=005F6DFB
c3_at 0x5de7, 3, mov dword fs:[eax], edx ; VA=005F6DFC
c3_at 0x5dea, 5, push strict dword 0x5f6e0c ; VA=005F6DFF
c3_at 0x5def, 1, ret ; VA=005F6E04
c3_at 0x5df0, 5, jmp near 0x404d1c ; VA=005F6E05
c3_at 0x5df5, 2, jmp short 0x5f6e04 ; VA=005F6E0A
c3_at 0x5df7, 1, pop ebp ; VA=005F6E0C
c3_at 0x5df8, 1, ret ; VA=005F6E0D
opaque 0x5df9, 0x1f620e, 0x412
c3_at 0x620b, 1, push ebp ; VA=005F7220
c3_at 0x620c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F7221
c3_at 0x620e, 5, mov ecx, strict dword 4 ; VA=005F7223
c3_at 0x6213, 2, push strict byte 0 ; VA=005F7228
c3_at 0x6215, 2, push strict byte 0 ; VA=005F722A
c3_at 0x6217, 1, dec ecx ; VA=005F722C
c3_at 0x6218, 2, jne short 0x5f7228 ; VA=005F722D
c3_at 0x621a, 1, push ecx ; VA=005F722F
c3_at 0x621b, 1, push ebx ; VA=005F7230
c3_at 0x621c, 1, push esi ; VA=005F7231
c3_at 0x621d, 1, push edi ; VA=005F7232
c3_at 0x621e, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F7233
c3_at 0x6220, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F7235
c3_at 0x6222, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F7237
c3_at 0x6224, 1, push ebp ; VA=005F7239
c3_at 0x6225, 5, push strict dword 0x5f736b ; VA=005F723A
c3_at 0x622a, 3, push dword fs:[eax] ; VA=005F723F
c3_at 0x622d, 3, mov dword fs:[eax], esp ; VA=005F7242
c3_at 0x6230, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F7245
c3_at 0x6232, 6, mov edx, dword [dword 0x5f6e24] ; VA=005F7247
c3_at 0x6238, 5, call near 0x40470c ; VA=005F724D
c3_at 0x623d, 2, c3rr 0x84, al, al ; test al, al ; VA=005F7252
c3_at 0x623f, 6, je near 0x5f7347 ; VA=005F7254
c3_at 0x6245, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F725A
c3_at 0x6247, 2, mov edx, dword [eax] ; VA=005F725C
c3_at 0x6249, 6, call dword [dword edx + 0x88] ; VA=005F725E
c3_at 0x624f, 3, lea edx, [byte ebp - 4] ; VA=005F7264
c3_at 0x6252, 2, c3rr 0x8b, edi, esi ; mov edi, esi ; VA=005F7267
c3_at 0x6254, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F7269
c3_at 0x6256, 5, call near 0x5f73b4 ; VA=005F726B
c3_at 0x625b, 3, mov edx, dword [byte ebp - 4] ; VA=005F7270
c3_at 0x625e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F7273
c3_at 0x6260, 5, call near 0x5f7d00 ; VA=005F7275
c3_at 0x6265, 3, lea edx, [byte ebp - 8] ; VA=005F727A
c3_at 0x6268, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F727D
c3_at 0x626a, 5, call near 0x5f7408 ; VA=005F727F
c3_at 0x626f, 3, mov edx, dword [byte ebp - 8] ; VA=005F7284
c3_at 0x6272, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F7287
c3_at 0x6274, 5, call near 0x5f7d24 ; VA=005F7289
c3_at 0x6279, 3, lea edx, [byte ebp - 0xc] ; VA=005F728E
c3_at 0x627c, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F7291
c3_at 0x627e, 5, call near 0x5f745c ; VA=005F7293
c3_at 0x6283, 3, mov edx, dword [byte ebp - 0xc] ; VA=005F7298
c3_at 0x6286, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F729B
c3_at 0x6288, 5, call near 0x5f7d48 ; VA=005F729D
c3_at 0x628d, 3, lea edx, [byte ebp - 0x10] ; VA=005F72A2
c3_at 0x6290, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F72A5
c3_at 0x6292, 5, call near 0x5f737c ; VA=005F72A7
c3_at 0x6297, 3, mov edx, dword [byte ebp - 0x10] ; VA=005F72AC
c3_at 0x629a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F72AF
c3_at 0x629c, 5, call near 0x5f7ce8 ; VA=005F72B1
c3_at 0x62a1, 3, lea edx, [byte ebp - 0x14] ; VA=005F72B6
c3_at 0x62a4, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F72B9
c3_at 0x62a6, 5, call near 0x5f73d0 ; VA=005F72BB
c3_at 0x62ab, 3, mov edx, dword [byte ebp - 0x14] ; VA=005F72C0
c3_at 0x62ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F72C3
c3_at 0x62b0, 5, call near 0x5f7d0c ; VA=005F72C5
c3_at 0x62b5, 3, lea edx, [byte ebp - 0x18] ; VA=005F72CA
c3_at 0x62b8, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F72CD
c3_at 0x62ba, 5, call near 0x5f7424 ; VA=005F72CF
c3_at 0x62bf, 3, mov edx, dword [byte ebp - 0x18] ; VA=005F72D4
c3_at 0x62c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F72D7
c3_at 0x62c4, 5, call near 0x5f7d30 ; VA=005F72D9
c3_at 0x62c9, 3, lea edx, [byte ebp - 0x1c] ; VA=005F72DE
c3_at 0x62cc, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F72E1
c3_at 0x62ce, 5, call near 0x5f7398 ; VA=005F72E3
c3_at 0x62d3, 3, mov edx, dword [byte ebp - 0x1c] ; VA=005F72E8
c3_at 0x62d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F72EB
c3_at 0x62d8, 5, call near 0x5f7cf4 ; VA=005F72ED
c3_at 0x62dd, 3, lea edx, [byte ebp - 0x20] ; VA=005F72F2
c3_at 0x62e0, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F72F5
c3_at 0x62e2, 5, call near 0x5f73ec ; VA=005F72F7
c3_at 0x62e7, 3, mov edx, dword [byte ebp - 0x20] ; VA=005F72FC
c3_at 0x62ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F72FF
c3_at 0x62ec, 5, call near 0x5f7d18 ; VA=005F7301
c3_at 0x62f1, 3, lea edx, [byte ebp - 0x24] ; VA=005F7306
c3_at 0x62f4, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F7309
c3_at 0x62f6, 5, call near 0x5f7440 ; VA=005F730B
c3_at 0x62fb, 3, mov edx, dword [byte ebp - 0x24] ; VA=005F7310
c3_at 0x62fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F7313
c3_at 0x6300, 5, call near 0x5f7d3c ; VA=005F7315
c3_at 0x6305, 6, mov eax, dword [dword edi + 0x1ac] ; VA=005F731A
c3_at 0x630b, 6, mov dword [dword ebx + 0x1ac], eax ; VA=005F7320
c3_at 0x6311, 6, mov eax, dword [dword edi + 0x1b0] ; VA=005F7326
c3_at 0x6317, 6, mov dword [dword ebx + 0x1b0], eax ; VA=005F732C
c3_at 0x631d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7332
c3_at 0x631f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F7334
c3_at 0x6321, 5, call near 0x86a228 ; VA=005F7336
c3_at 0x6326, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F733B
c3_at 0x6328, 2, mov edx, dword [eax] ; VA=005F733D
c3_at 0x632a, 6, call dword [dword edx + 0x8c] ; VA=005F733F
c3_at 0x6330, 2, jmp short 0x5f7350 ; VA=005F7345
c3_at 0x6332, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7347
c3_at 0x6334, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F7349
c3_at 0x6336, 5, call near 0x86a228 ; VA=005F734B
c3_at 0x633b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F7350
c3_at 0x633d, 1, pop edx ; VA=005F7352
c3_at 0x633e, 1, pop ecx ; VA=005F7353
c3_at 0x633f, 1, pop ecx ; VA=005F7354
c3_at 0x6340, 3, mov dword fs:[eax], edx ; VA=005F7355
c3_at 0x6343, 5, push strict dword 0x5f7372 ; VA=005F7358
c3_at 0x6348, 3, lea eax, [byte ebp - 0x24] ; VA=005F735D
c3_at 0x634b, 5, mov edx, strict dword 9 ; VA=005F7360
c3_at 0x6350, 5, call near 0x405424 ; VA=005F7365
c3_at 0x6355, 1, ret ; VA=005F736A
opaque 0x6356, 0x1f676b, 0x11
c3_at 0x6367, 1, push ebx ; VA=005F737C
c3_at 0x6368, 1, push esi ; VA=005F737D
c3_at 0x6369, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F737E
c3_at 0x636b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F7380
c3_at 0x636d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F7382
c3_at 0x636f, 6, mov edx, dword [dword ebx + 0x194] ; VA=005F7384
c3_at 0x6375, 3, mov edx, dword [byte edx + 0x3c] ; VA=005F738A
c3_at 0x6378, 5, call near 0x405454 ; VA=005F738D
c3_at 0x637d, 1, pop esi ; VA=005F7392
c3_at 0x637e, 1, pop ebx ; VA=005F7393
c3_at 0x637f, 1, ret ; VA=005F7394
opaque 0x6380, 0x1f6795, 0x3
c3_at 0x6383, 1, push ebx ; VA=005F7398
c3_at 0x6384, 1, push esi ; VA=005F7399
c3_at 0x6385, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F739A
c3_at 0x6387, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F739C
c3_at 0x6389, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F739E
c3_at 0x638b, 6, mov edx, dword [dword ebx + 0x1a0] ; VA=005F73A0
c3_at 0x6391, 3, mov edx, dword [byte edx + 0x3c] ; VA=005F73A6
c3_at 0x6394, 5, call near 0x405454 ; VA=005F73A9
c3_at 0x6399, 1, pop esi ; VA=005F73AE
c3_at 0x639a, 1, pop ebx ; VA=005F73AF
c3_at 0x639b, 1, ret ; VA=005F73B0
opaque 0x639c, 0x1f67b1, 0x3
c3_at 0x639f, 1, push ebx ; VA=005F73B4
c3_at 0x63a0, 1, push esi ; VA=005F73B5
c3_at 0x63a1, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F73B6
c3_at 0x63a3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F73B8
c3_at 0x63a5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F73BA
c3_at 0x63a7, 6, mov edx, dword [dword ebx + 0x188] ; VA=005F73BC
c3_at 0x63ad, 3, mov edx, dword [byte edx + 0x3c] ; VA=005F73C2
c3_at 0x63b0, 5, call near 0x405454 ; VA=005F73C5
c3_at 0x63b5, 1, pop esi ; VA=005F73CA
c3_at 0x63b6, 1, pop ebx ; VA=005F73CB
c3_at 0x63b7, 1, ret ; VA=005F73CC
opaque 0x63b8, 0x1f67cd, 0x3
c3_at 0x63bb, 1, push ebx ; VA=005F73D0
c3_at 0x63bc, 1, push esi ; VA=005F73D1
c3_at 0x63bd, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F73D2
c3_at 0x63bf, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F73D4
c3_at 0x63c1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F73D6
c3_at 0x63c3, 6, mov edx, dword [dword ebx + 0x198] ; VA=005F73D8
c3_at 0x63c9, 3, mov edx, dword [byte edx + 0x3c] ; VA=005F73DE
c3_at 0x63cc, 5, call near 0x405454 ; VA=005F73E1
c3_at 0x63d1, 1, pop esi ; VA=005F73E6
c3_at 0x63d2, 1, pop ebx ; VA=005F73E7
c3_at 0x63d3, 1, ret ; VA=005F73E8
opaque 0x63d4, 0x1f67e9, 0x3
c3_at 0x63d7, 1, push ebx ; VA=005F73EC
c3_at 0x63d8, 1, push esi ; VA=005F73ED
c3_at 0x63d9, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F73EE
c3_at 0x63db, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F73F0
c3_at 0x63dd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F73F2
c3_at 0x63df, 6, mov edx, dword [dword ebx + 0x19c] ; VA=005F73F4
c3_at 0x63e5, 3, mov edx, dword [byte edx + 0x3c] ; VA=005F73FA
c3_at 0x63e8, 5, call near 0x405454 ; VA=005F73FD
c3_at 0x63ed, 1, pop esi ; VA=005F7402
c3_at 0x63ee, 1, pop ebx ; VA=005F7403
c3_at 0x63ef, 1, ret ; VA=005F7404
opaque 0x63f0, 0x1f6805, 0x3
c3_at 0x63f3, 1, push ebx ; VA=005F7408
c3_at 0x63f4, 1, push esi ; VA=005F7409
c3_at 0x63f5, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F740A
c3_at 0x63f7, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F740C
c3_at 0x63f9, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F740E
c3_at 0x63fb, 6, mov edx, dword [dword ebx + 0x18c] ; VA=005F7410
c3_at 0x6401, 3, mov edx, dword [byte edx + 0x3c] ; VA=005F7416
c3_at 0x6404, 5, call near 0x405454 ; VA=005F7419
c3_at 0x6409, 1, pop esi ; VA=005F741E
c3_at 0x640a, 1, pop ebx ; VA=005F741F
c3_at 0x640b, 1, ret ; VA=005F7420
opaque 0x640c, 0x1f6821, 0x3
c3_at 0x640f, 1, push ebx ; VA=005F7424
c3_at 0x6410, 1, push esi ; VA=005F7425
c3_at 0x6411, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F7426
c3_at 0x6413, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F7428
c3_at 0x6415, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F742A
c3_at 0x6417, 6, mov edx, dword [dword ebx + 0x19c] ; VA=005F742C
c3_at 0x641d, 3, mov edx, dword [byte edx + 0x3c] ; VA=005F7432
c3_at 0x6420, 5, call near 0x405454 ; VA=005F7435
c3_at 0x6425, 1, pop esi ; VA=005F743A
c3_at 0x6426, 1, pop ebx ; VA=005F743B
c3_at 0x6427, 1, ret ; VA=005F743C
opaque 0x6428, 0x1f683d, 0x3
c3_at 0x642b, 1, push ebx ; VA=005F7440
c3_at 0x642c, 1, push esi ; VA=005F7441
c3_at 0x642d, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F7442
c3_at 0x642f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F7444
c3_at 0x6431, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F7446
c3_at 0x6433, 6, mov edx, dword [dword ebx + 0x1a8] ; VA=005F7448
c3_at 0x6439, 3, mov edx, dword [byte edx + 0x3c] ; VA=005F744E
c3_at 0x643c, 5, call near 0x405454 ; VA=005F7451
c3_at 0x6441, 1, pop esi ; VA=005F7456
c3_at 0x6442, 1, pop ebx ; VA=005F7457
c3_at 0x6443, 1, ret ; VA=005F7458
opaque 0x6444, 0x1f6859, 0x3
c3_at 0x6447, 1, push ebx ; VA=005F745C
c3_at 0x6448, 1, push esi ; VA=005F745D
c3_at 0x6449, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F745E
c3_at 0x644b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F7460
c3_at 0x644d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F7462
c3_at 0x644f, 6, mov edx, dword [dword ebx + 0x190] ; VA=005F7464
c3_at 0x6455, 3, mov edx, dword [byte edx + 0x3c] ; VA=005F746A
c3_at 0x6458, 5, call near 0x405454 ; VA=005F746D
c3_at 0x645d, 1, pop esi ; VA=005F7472
c3_at 0x645e, 1, pop ebx ; VA=005F7473
c3_at 0x645f, 1, ret ; VA=005F7474
opaque 0x6460, 0x1f6875, 0xd3
c3_at 0x6533, 1, push ebx ; VA=005F7548
c3_at 0x6534, 1, push esi ; VA=005F7549
c3_at 0x6535, 1, push edi ; VA=005F754A
c3_at 0x6536, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F754B
c3_at 0x6538, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F754D
c3_at 0x653a, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F754F
c3_at 0x653c, 2, je short 0x5f7580 ; VA=005F7551
c3_at 0x653e, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7553
c3_at 0x6540, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F7555
c3_at 0x6542, 5, call near 0x86a4a4 ; VA=005F7557
c3_at 0x6547, 6, lea edx, [dword ebx + 0x1ac] ; VA=005F755C
c3_at 0x654d, 5, mov ecx, strict dword 4 ; VA=005F7562
c3_at 0x6552, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F7567
c3_at 0x6554, 2, mov edi, dword [eax] ; VA=005F7569
c3_at 0x6556, 3, call dword [byte edi + 0x10] ; VA=005F756B
c3_at 0x6559, 6, lea edx, [dword ebx + 0x1b0] ; VA=005F756E
c3_at 0x655f, 5, mov ecx, strict dword 4 ; VA=005F7574
c3_at 0x6564, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F7579
c3_at 0x6566, 2, mov ebx, dword [eax] ; VA=005F757B
c3_at 0x6568, 3, call dword [byte ebx + 0x10] ; VA=005F757D
c3_at 0x656b, 1, pop edi ; VA=005F7580
c3_at 0x656c, 1, pop esi ; VA=005F7581
c3_at 0x656d, 1, pop ebx ; VA=005F7582
c3_at 0x656e, 1, ret ; VA=005F7583
c3_at 0x656f, 1, push ebp ; VA=005F7584
c3_at 0x6570, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F7585
c3_at 0x6572, 1, push ecx ; VA=005F7587
c3_at 0x6573, 5, mov ecx, strict dword 8 ; VA=005F7588
c3_at 0x6578, 2, push strict byte 0 ; VA=005F758D
c3_at 0x657a, 2, push strict byte 0 ; VA=005F758F
c3_at 0x657c, 1, dec ecx ; VA=005F7591
c3_at 0x657d, 2, jne short 0x5f758d ; VA=005F7592
c3_at 0x657f, 1, push ecx ; VA=005F7594
c3_at 0x6580, 3, xchg dword [byte ebp - 4], ecx ; VA=005F7595
c3_at 0x6583, 1, push ebx ; VA=005F7598
c3_at 0x6584, 1, push esi ; VA=005F7599
c3_at 0x6585, 1, push edi ; VA=005F759A
c3_at 0x6586, 2, c3rr 0x8b, ebx, ecx ; mov ebx, ecx ; VA=005F759B
c3_at 0x6588, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F759D
c3_at 0x658a, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=005F759F
c3_at 0x658c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F75A1
c3_at 0x658e, 1, push ebp ; VA=005F75A3
c3_at 0x658f, 5, push strict dword 0x5f77e5 ; VA=005F75A4
c3_at 0x6594, 3, push dword fs:[eax] ; VA=005F75A9
c3_at 0x6597, 3, mov dword fs:[eax], esp ; VA=005F75AC
c3_at 0x659a, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F75AF
c3_at 0x659c, 6, je near 0x5f77ca ; VA=005F75B1
c3_at 0x65a2, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F75B7
c3_at 0x65a4, 2, mov edx, dword [eax] ; VA=005F75B9
c3_at 0x65a6, 6, call dword [dword edx + 0x88] ; VA=005F75BB
c3_at 0x65ac, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=005F75C1
c3_at 0x65ae, 2, je short 0x5f7626 ; VA=005F75C3
c3_at 0x65b0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F75C5
c3_at 0x65b2, 6, mov dword [dword edi + 0x1ac], eax ; VA=005F75C7
c3_at 0x65b8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F75CD
c3_at 0x65ba, 6, mov dword [dword edi + 0x1b0], eax ; VA=005F75CF
c3_at 0x65c0, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F75D5
c3_at 0x65c2, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F75D7
c3_at 0x65c4, 5, call near 0x5f7d00 ; VA=005F75D9
c3_at 0x65c9, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F75DE
c3_at 0x65cb, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F75E0
c3_at 0x65cd, 5, call near 0x5f7d24 ; VA=005F75E2
c3_at 0x65d2, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F75E7
c3_at 0x65d4, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F75E9
c3_at 0x65d6, 5, call near 0x5f7d48 ; VA=005F75EB
c3_at 0x65db, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F75F0
c3_at 0x65dd, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F75F2
c3_at 0x65df, 5, call near 0x5f7ce8 ; VA=005F75F4
c3_at 0x65e4, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F75F9
c3_at 0x65e6, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F75FB
c3_at 0x65e8, 5, call near 0x5f7d0c ; VA=005F75FD
c3_at 0x65ed, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F7602
c3_at 0x65ef, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F7604
c3_at 0x65f1, 5, call near 0x5f7d30 ; VA=005F7606
c3_at 0x65f6, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F760B
c3_at 0x65f8, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F760D
c3_at 0x65fa, 5, call near 0x5f7cf4 ; VA=005F760F
c3_at 0x65ff, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F7614
c3_at 0x6601, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F7616
c3_at 0x6603, 5, call near 0x5f7d18 ; VA=005F7618
c3_at 0x6608, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F761D
c3_at 0x660a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F761F
c3_at 0x660c, 5, call near 0x5f7d3c ; VA=005F7621
c3_at 0x6611, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=005F7626
c3_at 0x6613, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7628
c3_at 0x6615, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F762A
c3_at 0x6617, 5, call near 0x86a2b4 ; VA=005F762C
c3_at 0x661c, 6, mov ecx, dword [dword edi + 0x1ac] ; VA=005F7631
c3_at 0x6622, 5, mov edx, strict dword 0x5f77fc ; VA=005F7637
c3_at 0x6627, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F763C
c3_at 0x6629, 5, call near 0x896a8c ; VA=005F763E
c3_at 0x662e, 6, mov dword [dword edi + 0x1ac], eax ; VA=005F7643
c3_at 0x6634, 6, mov ecx, dword [dword edi + 0x1b0] ; VA=005F7649
c3_at 0x663a, 5, mov edx, strict dword 0x5f7810 ; VA=005F764F
c3_at 0x663f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F7654
c3_at 0x6641, 5, call near 0x896a8c ; VA=005F7656
c3_at 0x6646, 6, mov dword [dword edi + 0x1b0], eax ; VA=005F765B
c3_at 0x664c, 3, lea eax, [byte ebp - 4] ; VA=005F7661
c3_at 0x664f, 1, push eax ; VA=005F7664
c3_at 0x6650, 3, lea edx, [byte ebp - 8] ; VA=005F7665
c3_at 0x6653, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F7668
c3_at 0x6655, 5, call near 0x5f73b4 ; VA=005F766A
c3_at 0x665a, 3, mov ecx, dword [byte ebp - 8] ; VA=005F766F
c3_at 0x665d, 5, mov edx, strict dword 0x5f7828 ; VA=005F7672
c3_at 0x6662, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F7677
c3_at 0x6664, 5, call near 0x896bac ; VA=005F7679
c3_at 0x6669, 3, mov edx, dword [byte ebp - 4] ; VA=005F767E
c3_at 0x666c, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F7681
c3_at 0x666e, 5, call near 0x5f7d00 ; VA=005F7683
c3_at 0x6673, 3, lea eax, [byte ebp - 0xc] ; VA=005F7688
c3_at 0x6676, 1, push eax ; VA=005F768B
c3_at 0x6677, 3, lea edx, [byte ebp - 0x10] ; VA=005F768C
c3_at 0x667a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F768F
c3_at 0x667c, 5, call near 0x5f7408 ; VA=005F7691
c3_at 0x6681, 3, mov ecx, dword [byte ebp - 0x10] ; VA=005F7696
c3_at 0x6684, 5, mov edx, strict dword 0x5f783c ; VA=005F7699
c3_at 0x6689, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F769E
c3_at 0x668b, 5, call near 0x896bac ; VA=005F76A0
c3_at 0x6690, 3, mov edx, dword [byte ebp - 0xc] ; VA=005F76A5
c3_at 0x6693, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F76A8
c3_at 0x6695, 5, call near 0x5f7d24 ; VA=005F76AA
c3_at 0x669a, 3, lea eax, [byte ebp - 0x14] ; VA=005F76AF
c3_at 0x669d, 1, push eax ; VA=005F76B2
c3_at 0x669e, 3, lea edx, [byte ebp - 0x18] ; VA=005F76B3
c3_at 0x66a1, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F76B6
c3_at 0x66a3, 5, call near 0x5f745c ; VA=005F76B8
c3_at 0x66a8, 3, mov ecx, dword [byte ebp - 0x18] ; VA=005F76BD
c3_at 0x66ab, 5, mov edx, strict dword 0x5f7854 ; VA=005F76C0
c3_at 0x66b0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F76C5
c3_at 0x66b2, 5, call near 0x896bac ; VA=005F76C7
c3_at 0x66b7, 3, mov edx, dword [byte ebp - 0x14] ; VA=005F76CC
c3_at 0x66ba, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F76CF
c3_at 0x66bc, 5, call near 0x5f7d48 ; VA=005F76D1
c3_at 0x66c1, 3, lea eax, [byte ebp - 0x1c] ; VA=005F76D6
c3_at 0x66c4, 1, push eax ; VA=005F76D9
c3_at 0x66c5, 3, lea edx, [byte ebp - 0x20] ; VA=005F76DA
c3_at 0x66c8, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F76DD
c3_at 0x66ca, 5, call near 0x5f737c ; VA=005F76DF
c3_at 0x66cf, 3, mov ecx, dword [byte ebp - 0x20] ; VA=005F76E4
c3_at 0x66d2, 5, mov edx, strict dword 0x5f7868 ; VA=005F76E7
c3_at 0x66d7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F76EC
c3_at 0x66d9, 5, call near 0x896bac ; VA=005F76EE
c3_at 0x66de, 3, mov edx, dword [byte ebp - 0x1c] ; VA=005F76F3
c3_at 0x66e1, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F76F6
c3_at 0x66e3, 5, call near 0x5f7ce8 ; VA=005F76F8
c3_at 0x66e8, 3, lea eax, [byte ebp - 0x24] ; VA=005F76FD
c3_at 0x66eb, 1, push eax ; VA=005F7700
c3_at 0x66ec, 3, lea edx, [byte ebp - 0x28] ; VA=005F7701
c3_at 0x66ef, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F7704
c3_at 0x66f1, 5, call near 0x5f73d0 ; VA=005F7706
c3_at 0x66f6, 3, mov ecx, dword [byte ebp - 0x28] ; VA=005F770B
c3_at 0x66f9, 5, mov edx, strict dword 0x5f7880 ; VA=005F770E
c3_at 0x66fe, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F7713
c3_at 0x6700, 5, call near 0x896bac ; VA=005F7715
c3_at 0x6705, 3, mov edx, dword [byte ebp - 0x24] ; VA=005F771A
c3_at 0x6708, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F771D
c3_at 0x670a, 5, call near 0x5f7d0c ; VA=005F771F
c3_at 0x670f, 3, lea eax, [byte ebp - 0x2c] ; VA=005F7724
c3_at 0x6712, 1, push eax ; VA=005F7727
c3_at 0x6713, 3, lea edx, [byte ebp - 0x30] ; VA=005F7728
c3_at 0x6716, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F772B
c3_at 0x6718, 5, call near 0x5f7424 ; VA=005F772D
c3_at 0x671d, 3, mov ecx, dword [byte ebp - 0x30] ; VA=005F7732
c3_at 0x6720, 5, mov edx, strict dword 0x5f7894 ; VA=005F7735
c3_at 0x6725, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F773A
c3_at 0x6727, 5, call near 0x896bac ; VA=005F773C
c3_at 0x672c, 3, mov edx, dword [byte ebp - 0x2c] ; VA=005F7741
c3_at 0x672f, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F7744
c3_at 0x6731, 5, call near 0x5f7d30 ; VA=005F7746
c3_at 0x6736, 3, lea eax, [byte ebp - 0x34] ; VA=005F774B
c3_at 0x6739, 1, push eax ; VA=005F774E
c3_at 0x673a, 3, lea edx, [byte ebp - 0x38] ; VA=005F774F
c3_at 0x673d, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F7752
c3_at 0x673f, 5, call near 0x5f7398 ; VA=005F7754
c3_at 0x6744, 3, mov ecx, dword [byte ebp - 0x38] ; VA=005F7759
c3_at 0x6747, 5, mov edx, strict dword 0x5f78a8 ; VA=005F775C
c3_at 0x674c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F7761
c3_at 0x674e, 5, call near 0x896bac ; VA=005F7763
c3_at 0x6753, 3, mov edx, dword [byte ebp - 0x34] ; VA=005F7768
c3_at 0x6756, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F776B
c3_at 0x6758, 5, call near 0x5f7cf4 ; VA=005F776D
c3_at 0x675d, 3, lea eax, [byte ebp - 0x3c] ; VA=005F7772
c3_at 0x6760, 1, push eax ; VA=005F7775
c3_at 0x6761, 3, lea edx, [byte ebp - 0x40] ; VA=005F7776
c3_at 0x6764, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F7779
c3_at 0x6766, 5, call near 0x5f73ec ; VA=005F777B
c3_at 0x676b, 3, mov ecx, dword [byte ebp - 0x40] ; VA=005F7780
c3_at 0x676e, 5, mov edx, strict dword 0x5f78bc ; VA=005F7783
c3_at 0x6773, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F7788
c3_at 0x6775, 5, call near 0x896bac ; VA=005F778A
c3_at 0x677a, 3, mov edx, dword [byte ebp - 0x3c] ; VA=005F778F
c3_at 0x677d, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F7792
c3_at 0x677f, 5, call near 0x5f7d18 ; VA=005F7794
c3_at 0x6784, 3, lea eax, [byte ebp - 0x44] ; VA=005F7799
c3_at 0x6787, 1, push eax ; VA=005F779C
c3_at 0x6788, 3, lea edx, [byte ebp - 0x48] ; VA=005F779D
c3_at 0x678b, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F77A0
c3_at 0x678d, 5, call near 0x5f7440 ; VA=005F77A2
c3_at 0x6792, 3, mov ecx, dword [byte ebp - 0x48] ; VA=005F77A7
c3_at 0x6795, 5, mov edx, strict dword 0x5f78d0 ; VA=005F77AA
c3_at 0x679a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F77AF
c3_at 0x679c, 5, call near 0x896bac ; VA=005F77B1
c3_at 0x67a1, 3, mov edx, dword [byte ebp - 0x44] ; VA=005F77B6
c3_at 0x67a4, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F77B9
c3_at 0x67a6, 5, call near 0x5f7d3c ; VA=005F77BB
c3_at 0x67ab, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005F77C0
c3_at 0x67ad, 2, mov edx, dword [eax] ; VA=005F77C2
c3_at 0x67af, 6, call dword [dword edx + 0x8c] ; VA=005F77C4
c3_at 0x67b5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F77CA
c3_at 0x67b7, 1, pop edx ; VA=005F77CC
c3_at 0x67b8, 1, pop ecx ; VA=005F77CD
c3_at 0x67b9, 1, pop ecx ; VA=005F77CE
c3_at 0x67ba, 3, mov dword fs:[eax], edx ; VA=005F77CF
c3_at 0x67bd, 5, push strict dword 0x5f77ec ; VA=005F77D2
c3_at 0x67c2, 3, lea eax, [byte ebp - 0x48] ; VA=005F77D7
c3_at 0x67c5, 5, mov edx, strict dword 0x12 ; VA=005F77DA
c3_at 0x67ca, 5, call near 0x405424 ; VA=005F77DF
c3_at 0x67cf, 1, ret ; VA=005F77E4
opaque 0x67d0, 0x1f6be5, 0x503
c3_at 0x6cd3, 6, mov eax, dword [dword eax + 0x194] ; VA=005F7CE8
c3_at 0x6cd9, 5, call near 0x4ef2c0 ; VA=005F7CEE
c3_at 0x6cde, 1, ret ; VA=005F7CF3
c3_at 0x6cdf, 6, mov eax, dword [dword eax + 0x1a0] ; VA=005F7CF4
c3_at 0x6ce5, 5, call near 0x4ef2c0 ; VA=005F7CFA
c3_at 0x6cea, 1, ret ; VA=005F7CFF
c3_at 0x6ceb, 6, mov eax, dword [dword eax + 0x188] ; VA=005F7D00
c3_at 0x6cf1, 5, call near 0x4ef2c0 ; VA=005F7D06
c3_at 0x6cf6, 1, ret ; VA=005F7D0B
c3_at 0x6cf7, 6, mov eax, dword [dword eax + 0x198] ; VA=005F7D0C
c3_at 0x6cfd, 5, call near 0x4ef2c0 ; VA=005F7D12
c3_at 0x6d02, 1, ret ; VA=005F7D17
c3_at 0x6d03, 6, mov eax, dword [dword eax + 0x1a4] ; VA=005F7D18
c3_at 0x6d09, 5, call near 0x4ef2c0 ; VA=005F7D1E
c3_at 0x6d0e, 1, ret ; VA=005F7D23
c3_at 0x6d0f, 6, mov eax, dword [dword eax + 0x18c] ; VA=005F7D24
c3_at 0x6d15, 5, call near 0x4ef2c0 ; VA=005F7D2A
c3_at 0x6d1a, 1, ret ; VA=005F7D2F
c3_at 0x6d1b, 6, mov eax, dword [dword eax + 0x19c] ; VA=005F7D30
c3_at 0x6d21, 5, call near 0x4ef2c0 ; VA=005F7D36
c3_at 0x6d26, 1, ret ; VA=005F7D3B
c3_at 0x6d27, 6, mov eax, dword [dword eax + 0x1a8] ; VA=005F7D3C
c3_at 0x6d2d, 5, call near 0x4ef2c0 ; VA=005F7D42
c3_at 0x6d32, 1, ret ; VA=005F7D47
c3_at 0x6d33, 6, mov eax, dword [dword eax + 0x190] ; VA=005F7D48
c3_at 0x6d39, 5, call near 0x4ef2c0 ; VA=005F7D4E
c3_at 0x6d3e, 1, ret ; VA=005F7D53
c3_at 0x6d3f, 1, push ebx ; VA=005F7D54
c3_at 0x6d40, 1, push esi ; VA=005F7D55
c3_at 0x6d41, 1, push edi ; VA=005F7D56
c3_at 0x6d42, 1, push ebp ; VA=005F7D57
c3_at 0x6d43, 3, add esp, strict byte -0x10 ; VA=005F7D58
c3_at 0x6d46, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F7D5B
c3_at 0x6d48, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F7D5D
c3_at 0x6d4a, 2, c3rr 0x8b, edi, esp ; mov edi, esp ; VA=005F7D5F
c3_at 0x6d4c, 7, cmp dword [dword ebx + 0xa0], strict byte 0 ; VA=005F7D61
c3_at 0x6d53, 6, je near 0x5f81f4 ; VA=005F7D68
c3_at 0x6d59, 7, cmp dword [dword ebx + 0xa4], strict byte 0 ; VA=005F7D6E
c3_at 0x6d60, 6, je near 0x5f81f4 ; VA=005F7D75
c3_at 0x6d66, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7D7B
c3_at 0x6d68, 6, mov eax, dword [dword ebx + 0x1a8] ; VA=005F7D7D
c3_at 0x6d6e, 5, call near 0x4ef810 ; VA=005F7D83
c3_at 0x6d73, 6, mov eax, dword [dword ebx + 0x1a8] ; VA=005F7D88
c3_at 0x6d79, 5, call near 0x4efd50 ; VA=005F7D8E
c3_at 0x6d7e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F7D93
c3_at 0x6d80, 2, je short 0x5f7db3 ; VA=005F7D95
c3_at 0x6d82, 4, cmp byte [byte eax + 0x23], strict byte 0 ; VA=005F7D97
c3_at 0x6d86, 2, jne short 0x5f7db3 ; VA=005F7D9B
c3_at 0x6d88, 6, mov eax, dword [dword ebx + 0x1a8] ; VA=005F7D9D
c3_at 0x6d8e, 5, call near 0x4efd68 ; VA=005F7DA3
c3_at 0x6d93, 6, mov eax, dword [dword ebx + 0x1a8] ; VA=005F7DA8
c3_at 0x6d99, 5, call near 0x4efda4 ; VA=005F7DAE
c3_at 0x6d9e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F7DB3
c3_at 0x6da0, 2, mov dword [edi], eax ; VA=005F7DB5
c3_at 0x6da2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F7DB7
c3_at 0x6da4, 3, mov dword [byte edi + 4], eax ; VA=005F7DB9
c3_at 0x6da7, 2, mov eax, dword [edi] ; VA=005F7DBC
c3_at 0x6da9, 6, add eax, dword [dword ebx + 0xa0] ; VA=005F7DBE
c3_at 0x6daf, 3, mov dword [byte edi + 8], eax ; VA=005F7DC4
c3_at 0x6db2, 3, mov eax, dword [byte edi + 4] ; VA=005F7DC7
c3_at 0x6db5, 6, add eax, dword [dword ebx + 0xa4] ; VA=005F7DCA
c3_at 0x6dbb, 3, mov dword [byte edi + 0xc], eax ; VA=005F7DD0
c3_at 0x6dbe, 6, mov eax, dword [dword ebx + 0x1a8] ; VA=005F7DD3
c3_at 0x6dc4, 1, push eax ; VA=005F7DD9
c3_at 0x6dc5, 6, push dword [dword ebx + 0x1c4] ; VA=005F7DDA
c3_at 0x6dcb, 6, push dword [dword ebx + 0x1c8] ; VA=005F7DE0
c3_at 0x6dd1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7DE6
c3_at 0x6dd3, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F7DE8
c3_at 0x6dd5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F7DEA
c3_at 0x6dd7, 5, call near 0x5f81fc ; VA=005F7DEC
c3_at 0x6ddc, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7DF1
c3_at 0x6dde, 6, mov eax, dword [dword ebx + 0x1a8] ; VA=005F7DF3
c3_at 0x6de4, 5, call near 0x4efafc ; VA=005F7DF9
c3_at 0x6de9, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7DFE
c3_at 0x6deb, 6, mov eax, dword [dword ebx + 0x188] ; VA=005F7E00
c3_at 0x6df1, 5, call near 0x4ef810 ; VA=005F7E06
c3_at 0x6df6, 6, mov eax, dword [dword ebx + 0x188] ; VA=005F7E0B
c3_at 0x6dfc, 5, call near 0x4efd50 ; VA=005F7E11
c3_at 0x6e01, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F7E16
c3_at 0x6e03, 2, je short 0x5f7e20 ; VA=005F7E18
c3_at 0x6e05, 4, cmp byte [byte eax + 0x23], strict byte 0 ; VA=005F7E1A
c3_at 0x6e09, 2, je short 0x5f7e27 ; VA=005F7E1E
c3_at 0x6e0b, 5, mov ebp, strict dword 1 ; VA=005F7E20
c3_at 0x6e10, 2, jmp short 0x5f7e34 ; VA=005F7E25
c3_at 0x6e12, 6, mov eax, dword [dword ebx + 0x188] ; VA=005F7E27
c3_at 0x6e18, 5, call near 0x4efd68 ; VA=005F7E2D
c3_at 0x6e1d, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F7E32
c3_at 0x6e1f, 6, mov eax, dword [dword ebx + 0x1ac] ; VA=005F7E34
c3_at 0x6e25, 2, neg eax ; VA=005F7E3A
c3_at 0x6e27, 2, mov dword [edi], eax ; VA=005F7E3C
c3_at 0x6e29, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F7E3E
c3_at 0x6e2b, 3, mov dword [byte edi + 4], eax ; VA=005F7E40
c3_at 0x6e2e, 2, add ebp, dword [edi] ; VA=005F7E43
c3_at 0x6e30, 3, mov dword [byte edi + 8], ebp ; VA=005F7E45
c3_at 0x6e33, 6, mov eax, dword [dword ebx + 0xa4] ; VA=005F7E48
c3_at 0x6e39, 3, mov dword [byte edi + 0xc], eax ; VA=005F7E4E
c3_at 0x6e3c, 6, mov eax, dword [dword ebx + 0x188] ; VA=005F7E51
c3_at 0x6e42, 1, push eax ; VA=005F7E57
c3_at 0x6e43, 2, push strict byte 0 ; VA=005F7E58
c3_at 0x6e45, 6, push dword [dword ebx + 0x1b4] ; VA=005F7E5A
c3_at 0x6e4b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7E60
c3_at 0x6e4d, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F7E62
c3_at 0x6e4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F7E64
c3_at 0x6e51, 5, call near 0x5f81fc ; VA=005F7E66
c3_at 0x6e56, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7E6B
c3_at 0x6e58, 6, mov eax, dword [dword ebx + 0x188] ; VA=005F7E6D
c3_at 0x6e5e, 5, call near 0x4efafc ; VA=005F7E73
c3_at 0x6e63, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7E78
c3_at 0x6e65, 6, mov eax, dword [dword ebx + 0x18c] ; VA=005F7E7A
c3_at 0x6e6b, 5, call near 0x4ef810 ; VA=005F7E80
c3_at 0x6e70, 6, mov eax, dword [dword ebx + 0x18c] ; VA=005F7E85
c3_at 0x6e76, 5, call near 0x4efd50 ; VA=005F7E8B
c3_at 0x6e7b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F7E90
c3_at 0x6e7d, 2, je short 0x5f7e9a ; VA=005F7E92
c3_at 0x6e7f, 4, cmp byte [byte eax + 0x23], strict byte 0 ; VA=005F7E94
c3_at 0x6e83, 2, je short 0x5f7ea1 ; VA=005F7E98
c3_at 0x6e85, 5, mov ebp, strict dword 1 ; VA=005F7E9A
c3_at 0x6e8a, 2, jmp short 0x5f7eae ; VA=005F7E9F
c3_at 0x6e8c, 6, mov eax, dword [dword ebx + 0x18c] ; VA=005F7EA1
c3_at 0x6e92, 5, call near 0x4efd68 ; VA=005F7EA7
c3_at 0x6e97, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F7EAC
c3_at 0x6e99, 6, mov eax, dword [dword ebx + 0xa0] ; VA=005F7EAE
c3_at 0x6e9f, 2, c3rr 0x2b, eax, ebp ; sub eax, ebp ; VA=005F7EB4
c3_at 0x6ea1, 6, add eax, dword [dword ebx + 0x1ac] ; VA=005F7EB6
c3_at 0x6ea7, 2, mov dword [edi], eax ; VA=005F7EBC
c3_at 0x6ea9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F7EBE
c3_at 0x6eab, 3, mov dword [byte edi + 4], eax ; VA=005F7EC0
c3_at 0x6eae, 2, add ebp, dword [edi] ; VA=005F7EC3
c3_at 0x6eb0, 3, mov dword [byte edi + 8], ebp ; VA=005F7EC5
c3_at 0x6eb3, 6, mov eax, dword [dword ebx + 0xa4] ; VA=005F7EC8
c3_at 0x6eb9, 3, mov dword [byte edi + 0xc], eax ; VA=005F7ECE
c3_at 0x6ebc, 6, mov eax, dword [dword ebx + 0x18c] ; VA=005F7ED1
c3_at 0x6ec2, 1, push eax ; VA=005F7ED7
c3_at 0x6ec3, 2, push strict byte 0 ; VA=005F7ED8
c3_at 0x6ec5, 6, push dword [dword ebx + 0x1b8] ; VA=005F7EDA
c3_at 0x6ecb, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7EE0
c3_at 0x6ecd, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F7EE2
c3_at 0x6ecf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F7EE4
c3_at 0x6ed1, 5, call near 0x5f81fc ; VA=005F7EE6
c3_at 0x6ed6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7EEB
c3_at 0x6ed8, 6, mov eax, dword [dword ebx + 0x18c] ; VA=005F7EED
c3_at 0x6ede, 5, call near 0x4efafc ; VA=005F7EF3
c3_at 0x6ee3, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7EF8
c3_at 0x6ee5, 6, mov eax, dword [dword ebx + 0x190] ; VA=005F7EFA
c3_at 0x6eeb, 5, call near 0x4ef810 ; VA=005F7F00
c3_at 0x6ef0, 6, mov eax, dword [dword ebx + 0x190] ; VA=005F7F05
c3_at 0x6ef6, 5, call near 0x4efd50 ; VA=005F7F0B
c3_at 0x6efb, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F7F10
c3_at 0x6efd, 2, je short 0x5f7f1a ; VA=005F7F12
c3_at 0x6eff, 4, cmp byte [byte eax + 0x23], strict byte 0 ; VA=005F7F14
c3_at 0x6f03, 2, je short 0x5f7f21 ; VA=005F7F18
c3_at 0x6f05, 5, mov eax, strict dword 1 ; VA=005F7F1A
c3_at 0x6f0a, 2, jmp short 0x5f7f2c ; VA=005F7F1F
c3_at 0x6f0c, 6, mov eax, dword [dword ebx + 0x190] ; VA=005F7F21
c3_at 0x6f12, 5, call near 0x4efda4 ; VA=005F7F27
c3_at 0x6f17, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F7F2C
c3_at 0x6f19, 2, mov dword [edi], edx ; VA=005F7F2E
c3_at 0x6f1b, 6, mov edx, dword [dword ebx + 0x1ac] ; VA=005F7F30
c3_at 0x6f21, 2, neg edx ; VA=005F7F36
c3_at 0x6f23, 3, mov dword [byte edi + 4], edx ; VA=005F7F38
c3_at 0x6f26, 6, mov edx, dword [dword ebx + 0xa0] ; VA=005F7F3B
c3_at 0x6f2c, 3, mov dword [byte edi + 8], edx ; VA=005F7F41
c3_at 0x6f2f, 3, add eax, dword [byte edi + 4] ; VA=005F7F44
c3_at 0x6f32, 3, mov dword [byte edi + 0xc], eax ; VA=005F7F47
c3_at 0x6f35, 6, mov eax, dword [dword ebx + 0x190] ; VA=005F7F4A
c3_at 0x6f3b, 1, push eax ; VA=005F7F50
c3_at 0x6f3c, 6, push dword [dword ebx + 0x1bc] ; VA=005F7F51
c3_at 0x6f42, 2, push strict byte 0 ; VA=005F7F57
c3_at 0x6f44, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7F59
c3_at 0x6f46, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F7F5B
c3_at 0x6f48, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F7F5D
c3_at 0x6f4a, 5, call near 0x5f81fc ; VA=005F7F5F
c3_at 0x6f4f, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7F64
c3_at 0x6f51, 6, mov eax, dword [dword ebx + 0x190] ; VA=005F7F66
c3_at 0x6f57, 5, call near 0x4efafc ; VA=005F7F6C
c3_at 0x6f5c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7F71
c3_at 0x6f5e, 6, mov eax, dword [dword ebx + 0x194] ; VA=005F7F73
c3_at 0x6f64, 5, call near 0x4ef810 ; VA=005F7F79
c3_at 0x6f69, 6, mov eax, dword [dword ebx + 0x194] ; VA=005F7F7E
c3_at 0x6f6f, 5, call near 0x4efd50 ; VA=005F7F84
c3_at 0x6f74, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F7F89
c3_at 0x6f76, 2, je short 0x5f7f93 ; VA=005F7F8B
c3_at 0x6f78, 4, cmp byte [byte eax + 0x23], strict byte 0 ; VA=005F7F8D
c3_at 0x6f7c, 2, je short 0x5f7f9a ; VA=005F7F91
c3_at 0x6f7e, 5, mov eax, strict dword 1 ; VA=005F7F93
c3_at 0x6f83, 2, jmp short 0x5f7fa5 ; VA=005F7F98
c3_at 0x6f85, 6, mov eax, dword [dword ebx + 0x194] ; VA=005F7F9A
c3_at 0x6f8b, 5, call near 0x4efda4 ; VA=005F7FA0
c3_at 0x6f90, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F7FA5
c3_at 0x6f92, 2, mov dword [edi], edx ; VA=005F7FA7
c3_at 0x6f94, 6, mov edx, dword [dword ebx + 0xa4] ; VA=005F7FA9
c3_at 0x6f9a, 2, c3rr 0x2b, edx, eax ; sub edx, eax ; VA=005F7FAF
c3_at 0x6f9c, 6, add edx, dword [dword ebx + 0x1ac] ; VA=005F7FB1
c3_at 0x6fa2, 3, mov dword [byte edi + 4], edx ; VA=005F7FB7
c3_at 0x6fa5, 6, mov edx, dword [dword ebx + 0xa0] ; VA=005F7FBA
c3_at 0x6fab, 3, mov dword [byte edi + 8], edx ; VA=005F7FC0
c3_at 0x6fae, 3, add eax, dword [byte edi + 4] ; VA=005F7FC3
c3_at 0x6fb1, 3, mov dword [byte edi + 0xc], eax ; VA=005F7FC6
c3_at 0x6fb4, 6, mov eax, dword [dword ebx + 0x194] ; VA=005F7FC9
c3_at 0x6fba, 1, push eax ; VA=005F7FCF
c3_at 0x6fbb, 6, push dword [dword ebx + 0x1c0] ; VA=005F7FD0
c3_at 0x6fc1, 2, push strict byte 0 ; VA=005F7FD6
c3_at 0x6fc3, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7FD8
c3_at 0x6fc5, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F7FDA
c3_at 0x6fc7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F7FDC
c3_at 0x6fc9, 5, call near 0x5f81fc ; VA=005F7FDE
c3_at 0x6fce, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F7FE3
c3_at 0x6fd0, 6, mov eax, dword [dword ebx + 0x194] ; VA=005F7FE5
c3_at 0x6fd6, 5, call near 0x4efafc ; VA=005F7FEB
c3_at 0x6fdb, 6, mov eax, dword [dword ebx + 0x198] ; VA=005F7FF0
c3_at 0x6fe1, 5, call near 0x4efd50 ; VA=005F7FF6
c3_at 0x6fe6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F7FFB
c3_at 0x6fe8, 2, je short 0x5f806d ; VA=005F7FFD
c3_at 0x6fea, 4, cmp byte [byte eax + 0x23], strict byte 0 ; VA=005F7FFF
c3_at 0x6fee, 2, jne short 0x5f806d ; VA=005F8003
c3_at 0x6ff0, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F8005
c3_at 0x6ff2, 6, mov eax, dword [dword ebx + 0x198] ; VA=005F8007
c3_at 0x6ff8, 5, call near 0x4ef810 ; VA=005F800D
c3_at 0x6ffd, 6, mov eax, dword [dword ebx + 0x198] ; VA=005F8012
c3_at 0x7003, 5, call near 0x4efd68 ; VA=005F8018
c3_at 0x7008, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F801D
c3_at 0x700a, 6, mov eax, dword [dword ebx + 0x198] ; VA=005F801F
c3_at 0x7010, 5, call near 0x4efda4 ; VA=005F8025
c3_at 0x7015, 6, mov edx, dword [dword ebx + 0x1b0] ; VA=005F802A
c3_at 0x701b, 2, neg edx ; VA=005F8030
c3_at 0x701d, 2, mov dword [edi], edx ; VA=005F8032
c3_at 0x701f, 6, mov ecx, dword [dword ebx + 0x1b0] ; VA=005F8034
c3_at 0x7025, 2, neg ecx ; VA=005F803A
c3_at 0x7027, 3, mov dword [byte edi + 4], edx ; VA=005F803C
c3_at 0x702a, 2, add ebp, dword [edi] ; VA=005F803F
c3_at 0x702c, 3, mov dword [byte edi + 8], ebp ; VA=005F8041
c3_at 0x702f, 3, add eax, dword [byte edi + 4] ; VA=005F8044
c3_at 0x7032, 3, mov dword [byte edi + 0xc], eax ; VA=005F8047
c3_at 0x7035, 6, mov eax, dword [dword ebx + 0x198] ; VA=005F804A
c3_at 0x703b, 1, push eax ; VA=005F8050
c3_at 0x703c, 2, push strict byte 0 ; VA=005F8051
c3_at 0x703e, 2, push strict byte 0 ; VA=005F8053
c3_at 0x7040, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F8055
c3_at 0x7042, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F8057
c3_at 0x7044, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8059
c3_at 0x7046, 5, call near 0x5f81fc ; VA=005F805B
c3_at 0x704b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F8060
c3_at 0x704d, 6, mov eax, dword [dword ebx + 0x198] ; VA=005F8062
c3_at 0x7053, 5, call near 0x4efafc ; VA=005F8068
c3_at 0x7058, 6, mov eax, dword [dword ebx + 0x19c] ; VA=005F806D
c3_at 0x705e, 5, call near 0x4efd50 ; VA=005F8073
c3_at 0x7063, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F8078
c3_at 0x7065, 2, je short 0x5f80ec ; VA=005F807A
c3_at 0x7067, 4, cmp byte [byte eax + 0x23], strict byte 0 ; VA=005F807C
c3_at 0x706b, 2, jne short 0x5f80ec ; VA=005F8080
c3_at 0x706d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F8082
c3_at 0x706f, 6, mov eax, dword [dword ebx + 0x19c] ; VA=005F8084
c3_at 0x7075, 5, call near 0x4ef810 ; VA=005F808A
c3_at 0x707a, 6, mov eax, dword [dword ebx + 0x19c] ; VA=005F808F
c3_at 0x7080, 5, call near 0x4efd68 ; VA=005F8095
c3_at 0x7085, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F809A
c3_at 0x7087, 6, mov eax, dword [dword ebx + 0x19c] ; VA=005F809C
c3_at 0x708d, 5, call near 0x4efda4 ; VA=005F80A2
c3_at 0x7092, 6, mov ecx, dword [dword ebx + 0xa0] ; VA=005F80A7
c3_at 0x7098, 2, c3rr 0x2b, ecx, ebp ; sub ecx, ebp ; VA=005F80AD
c3_at 0x709a, 6, mov edx, dword [dword ebx + 0x1b0] ; VA=005F80AF
c3_at 0x70a0, 2, c3rr 0x03, ecx, edx ; add ecx, edx ; VA=005F80B5
c3_at 0x70a2, 2, mov dword [edi], ecx ; VA=005F80B7
c3_at 0x70a4, 2, neg edx ; VA=005F80B9
c3_at 0x70a6, 3, mov dword [byte edi + 4], edx ; VA=005F80BB
c3_at 0x70a9, 2, add ebp, dword [edi] ; VA=005F80BE
c3_at 0x70ab, 3, mov dword [byte edi + 8], ebp ; VA=005F80C0
c3_at 0x70ae, 3, add eax, dword [byte edi + 4] ; VA=005F80C3
c3_at 0x70b1, 3, mov dword [byte edi + 0xc], eax ; VA=005F80C6
c3_at 0x70b4, 6, mov eax, dword [dword ebx + 0x19c] ; VA=005F80C9
c3_at 0x70ba, 1, push eax ; VA=005F80CF
c3_at 0x70bb, 2, push strict byte 0 ; VA=005F80D0
c3_at 0x70bd, 2, push strict byte 0 ; VA=005F80D2
c3_at 0x70bf, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F80D4
c3_at 0x70c1, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F80D6
c3_at 0x70c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F80D8
c3_at 0x70c5, 5, call near 0x5f81fc ; VA=005F80DA
c3_at 0x70ca, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F80DF
c3_at 0x70cc, 6, mov eax, dword [dword ebx + 0x19c] ; VA=005F80E1
c3_at 0x70d2, 5, call near 0x4efafc ; VA=005F80E7
c3_at 0x70d7, 6, mov eax, dword [dword ebx + 0x1a4] ; VA=005F80EC
c3_at 0x70dd, 5, call near 0x4efd50 ; VA=005F80F2
c3_at 0x70e2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F80F7
c3_at 0x70e4, 2, je short 0x5f8173 ; VA=005F80F9
c3_at 0x70e6, 4, cmp byte [byte eax + 0x23], strict byte 0 ; VA=005F80FB
c3_at 0x70ea, 2, jne short 0x5f8173 ; VA=005F80FF
c3_at 0x70ec, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F8101
c3_at 0x70ee, 6, mov eax, dword [dword ebx + 0x1a4] ; VA=005F8103
c3_at 0x70f4, 5, call near 0x4ef810 ; VA=005F8109
c3_at 0x70f9, 6, mov eax, dword [dword ebx + 0x1a4] ; VA=005F810E
c3_at 0x70ff, 5, call near 0x4efd68 ; VA=005F8114
c3_at 0x7104, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F8119
c3_at 0x7106, 6, mov eax, dword [dword ebx + 0x1a4] ; VA=005F811B
c3_at 0x710c, 5, call near 0x4efda4 ; VA=005F8121
c3_at 0x7111, 6, mov ecx, dword [dword ebx + 0xa0] ; VA=005F8126
c3_at 0x7117, 2, c3rr 0x2b, ecx, ebp ; sub ecx, ebp ; VA=005F812C
c3_at 0x7119, 6, mov edx, dword [dword ebx + 0x1b0] ; VA=005F812E
c3_at 0x711f, 2, c3rr 0x03, ecx, edx ; add ecx, edx ; VA=005F8134
c3_at 0x7121, 2, mov dword [edi], ecx ; VA=005F8136
c3_at 0x7123, 6, mov ecx, dword [dword ebx + 0xa4] ; VA=005F8138
c3_at 0x7129, 2, c3rr 0x2b, ecx, eax ; sub ecx, eax ; VA=005F813E
c3_at 0x712b, 2, c3rr 0x03, ecx, edx ; add ecx, edx ; VA=005F8140
c3_at 0x712d, 3, mov dword [byte edi + 4], ecx ; VA=005F8142
c3_at 0x7130, 2, add ebp, dword [edi] ; VA=005F8145
c3_at 0x7132, 3, mov dword [byte edi + 8], ebp ; VA=005F8147
c3_at 0x7135, 3, add eax, dword [byte edi + 4] ; VA=005F814A
c3_at 0x7138, 3, mov dword [byte edi + 0xc], eax ; VA=005F814D
c3_at 0x713b, 6, mov eax, dword [dword ebx + 0x1a4] ; VA=005F8150
c3_at 0x7141, 1, push eax ; VA=005F8156
c3_at 0x7142, 2, push strict byte 0 ; VA=005F8157
c3_at 0x7144, 2, push strict byte 0 ; VA=005F8159
c3_at 0x7146, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F815B
c3_at 0x7148, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F815D
c3_at 0x714a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F815F
c3_at 0x714c, 5, call near 0x5f81fc ; VA=005F8161
c3_at 0x7151, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F8166
c3_at 0x7153, 6, mov eax, dword [dword ebx + 0x1a4] ; VA=005F8168
c3_at 0x7159, 5, call near 0x4ef810 ; VA=005F816E
c3_at 0x715e, 6, mov eax, dword [dword ebx + 0x1a0] ; VA=005F8173
c3_at 0x7164, 5, call near 0x4efd50 ; VA=005F8179
c3_at 0x7169, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F817E
c3_at 0x716b, 2, je short 0x5f81f4 ; VA=005F8180
c3_at 0x716d, 4, cmp byte [byte eax + 0x23], strict byte 0 ; VA=005F8182
c3_at 0x7171, 2, jne short 0x5f81f4 ; VA=005F8186
c3_at 0x7173, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F8188
c3_at 0x7175, 6, mov eax, dword [dword ebx + 0x1a0] ; VA=005F818A
c3_at 0x717b, 5, call near 0x4ef810 ; VA=005F8190
c3_at 0x7180, 6, mov eax, dword [dword ebx + 0x1a0] ; VA=005F8195
c3_at 0x7186, 5, call near 0x4efd68 ; VA=005F819B
c3_at 0x718b, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=005F81A0
c3_at 0x718d, 6, mov eax, dword [dword ebx + 0x1a0] ; VA=005F81A2
c3_at 0x7193, 5, call near 0x4efda4 ; VA=005F81A8
c3_at 0x7198, 6, mov edx, dword [dword ebx + 0x1b0] ; VA=005F81AD
c3_at 0x719e, 2, c3rr 0x8b, ecx, edx ; mov ecx, edx ; VA=005F81B3
c3_at 0x71a0, 2, neg ecx ; VA=005F81B5
c3_at 0x71a2, 2, mov dword [edi], ecx ; VA=005F81B7
c3_at 0x71a4, 6, mov ecx, dword [dword ebx + 0xa4] ; VA=005F81B9
c3_at 0x71aa, 2, c3rr 0x2b, ecx, eax ; sub ecx, eax ; VA=005F81BF
c3_at 0x71ac, 2, c3rr 0x03, ecx, edx ; add ecx, edx ; VA=005F81C1
c3_at 0x71ae, 3, mov dword [byte edi + 4], ecx ; VA=005F81C3
c3_at 0x71b1, 2, add ebp, dword [edi] ; VA=005F81C6
c3_at 0x71b3, 3, mov dword [byte edi + 8], ebp ; VA=005F81C8
c3_at 0x71b6, 3, add eax, dword [byte edi + 4] ; VA=005F81CB
c3_at 0x71b9, 3, mov dword [byte edi + 0xc], eax ; VA=005F81CE
c3_at 0x71bc, 6, mov eax, dword [dword ebx + 0x1a0] ; VA=005F81D1
c3_at 0x71c2, 1, push eax ; VA=005F81D7
c3_at 0x71c3, 2, push strict byte 0 ; VA=005F81D8
c3_at 0x71c5, 2, push strict byte 0 ; VA=005F81DA
c3_at 0x71c7, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F81DC
c3_at 0x71c9, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005F81DE
c3_at 0x71cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F81E0
c3_at 0x71cd, 5, call near 0x5f81fc ; VA=005F81E2
c3_at 0x71d2, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005F81E7
c3_at 0x71d4, 6, mov eax, dword [dword ebx + 0x1a0] ; VA=005F81E9
c3_at 0x71da, 5, call near 0x4ef810 ; VA=005F81EF
c3_at 0x71df, 3, add esp, strict byte 0x10 ; VA=005F81F4
c3_at 0x71e2, 1, pop ebp ; VA=005F81F7
c3_at 0x71e3, 1, pop edi ; VA=005F81F8
c3_at 0x71e4, 1, pop esi ; VA=005F81F9
c3_at 0x71e5, 1, pop ebx ; VA=005F81FA
c3_at 0x71e6, 1, ret ; VA=005F81FB
c3_at 0x71e7, 1, push ebp ; VA=005F81FC
c3_at 0x71e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F81FD
c3_at 0x71ea, 3, add esp, strict byte -0x34 ; VA=005F81FF
c3_at 0x71ed, 1, push ebx ; VA=005F8202
c3_at 0x71ee, 1, push esi ; VA=005F8203
c3_at 0x71ef, 1, push edi ; VA=005F8204
c3_at 0x71f0, 2, c3rr 0x8b, esi, ecx ; mov esi, ecx ; VA=005F8205
c3_at 0x71f2, 3, lea edi, [byte ebp - 0x14] ; VA=005F8207
c3_at 0x71f5, 1, db 0xa5 ; VA=005F820A OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x71f6, 1, db 0xa5 ; VA=005F820B OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x71f7, 1, db 0xa5 ; VA=005F820C OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x71f8, 1, db 0xa5 ; VA=005F820D OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x71f9, 3, mov dword [byte ebp - 4], edx ; VA=005F820E
c3_at 0x71fc, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=005F8211
c3_at 0x71fe, 3, mov eax, dword [byte ebp - 0xc] ; VA=005F8213
c3_at 0x7201, 3, cmp eax, dword [byte ebp - 0x14] ; VA=005F8216
c3_at 0x7204, 6, je near 0x5f8466 ; VA=005F8219
c3_at 0x720a, 3, mov eax, dword [byte ebp - 8] ; VA=005F821F
c3_at 0x720d, 3, cmp eax, dword [byte ebp - 0x10] ; VA=005F8222
c3_at 0x7210, 6, je near 0x5f8466 ; VA=005F8225
c3_at 0x7216, 3, mov eax, dword [byte ebp + 0x10] ; VA=005F822B
c3_at 0x7219, 5, call near 0x4efd50 ; VA=005F822E
c3_at 0x721e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F8233
c3_at 0x7220, 2, je short 0x5f823d ; VA=005F8235
c3_at 0x7222, 4, cmp byte [byte eax + 0x23], strict byte 0 ; VA=005F8237
c3_at 0x7226, 2, je short 0x5f824b ; VA=005F823B
c3_at 0x7228, 3, mov ebx, dword [byte ebp - 0xc] ; VA=005F823D
c3_at 0x722b, 3, sub ebx, dword [byte ebp - 0x14] ; VA=005F8240
c3_at 0x722e, 3, mov esi, dword [byte ebp - 8] ; VA=005F8243
c3_at 0x7231, 3, sub esi, dword [byte ebp - 0x10] ; VA=005F8246
c3_at 0x7234, 2, jmp short 0x5f825f ; VA=005F8249
c3_at 0x7236, 3, mov eax, dword [byte ebp + 0x10] ; VA=005F824B
c3_at 0x7239, 5, call near 0x4efd68 ; VA=005F824E
c3_at 0x723e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F8253
c3_at 0x7240, 3, mov eax, dword [byte ebp + 0x10] ; VA=005F8255
c3_at 0x7243, 5, call near 0x4efda4 ; VA=005F8258
c3_at 0x7248, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F825D
c3_at 0x724a, 3, cmp ebx, strict byte 1 ; VA=005F825F
c3_at 0x724d, 2, jge short 0x5f8269 ; VA=005F8262
c3_at 0x724f, 5, mov ebx, strict dword 1 ; VA=005F8264
c3_at 0x7254, 3, cmp esi, strict byte 1 ; VA=005F8269
c3_at 0x7257, 2, jge short 0x5f8273 ; VA=005F826C
c3_at 0x7259, 5, mov esi, strict dword 1 ; VA=005F826E
c3_at 0x725e, 6, fld dword [dword 0x5f8470] ; VA=005F8273
c3_at 0x7264, 5, mov eax, dword [dword 0x8fc430] ; VA=005F8279
c3_at 0x7269, 2, fsub dword [eax] ; VA=005F827E
c3_at 0x726b, 6, fcomp dword [dword edi + 0xd8] ; VA=005F8280
c3_at 0x7271, 2, fnstsw ax ; VA=005F8286
c3_at 0x7273, 1, sahf ; VA=005F8288
c3_at 0x7274, 6, jbe near 0x5f833e ; VA=005F8289
c3_at 0x727a, 3, mov eax, dword [byte ebp - 4] ; VA=005F828F
c3_at 0x727d, 3, mov eax, dword [byte eax + 0x64] ; VA=005F8292
c3_at 0x7280, 2, mov dl, strict byte 2 ; VA=005F8295
c3_at 0x7282, 5, call near 0x88f0f0 ; VA=005F8297
c3_at 0x7287, 3, mov eax, dword [byte ebp - 4] ; VA=005F829C
c3_at 0x728a, 3, mov eax, dword [byte eax + 0x64] ; VA=005F829F
c3_at 0x728d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F82A2
c3_at 0x728f, 5, call near 0x88f0f0 ; VA=005F82A4
c3_at 0x7294, 3, mov eax, dword [byte ebp - 4] ; VA=005F82A9
c3_at 0x7297, 3, mov eax, dword [byte eax + 0x64] ; VA=005F82AC
c3_at 0x729a, 2, mov cl, strict byte 7 ; VA=005F82AF
c3_at 0x729c, 2, mov dl, strict byte 6 ; VA=005F82B1
c3_at 0x729e, 5, call near 0x88fb78 ; VA=005F82B3
c3_at 0x72a3, 3, mov eax, dword [byte ebp - 4] ; VA=005F82B8
c3_at 0x72a6, 3, mov eax, dword [byte eax + 0x64] ; VA=005F82BB
c3_at 0x72a9, 5, mov ecx, strict dword 0x1602 ; VA=005F82BE
c3_at 0x72ae, 5, mov edx, strict dword 0x408 ; VA=005F82C3
c3_at 0x72b3, 5, call near 0x88fc8c ; VA=005F82C8
c3_at 0x72b8, 7, cmp byte [dword edi + 0xe0], strict byte 0 ; VA=005F82CD
c3_at 0x72bf, 2, je short 0x5f82e9 ; VA=005F82D4
c3_at 0x72c1, 1, push esi ; VA=005F82D6
c3_at 0x72c2, 1, push edi ; VA=005F82D7
c3_at 0x72c3, 6, lea esi, [dword edi + 0xe4] ; VA=005F82D8
c3_at 0x72c9, 3, lea edi, [byte ebp - 0x24] ; VA=005F82DE
c3_at 0x72cc, 1, db 0xa5 ; VA=005F82E1 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x72cd, 1, db 0xa5 ; VA=005F82E2 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x72ce, 1, db 0xa5 ; VA=005F82E3 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x72cf, 1, db 0xa5 ; VA=005F82E4 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x72d0, 1, pop edi ; VA=005F82E5
c3_at 0x72d1, 1, pop esi ; VA=005F82E6
c3_at 0x72d2, 2, jmp short 0x5f8328 ; VA=005F82E7
c3_at 0x72d4, 3, mov eax, dword [byte ebp + 0x10] ; VA=005F82E9
c3_at 0x72d7, 4, cmp dword [byte eax + 0x44], strict byte 0 ; VA=005F82EC
c3_at 0x72db, 2, je short 0x5f8311 ; VA=005F82F0
c3_at 0x72dd, 3, mov eax, dword [byte ebp + 0x10] ; VA=005F82F2
c3_at 0x72e0, 3, mov eax, dword [byte eax + 0x44] ; VA=005F82F5
c3_at 0x72e3, 3, mov eax, dword [byte eax + 0x18] ; VA=005F82F8
c3_at 0x72e6, 3, mov eax, dword [byte eax + 0x18] ; VA=005F82FB
c3_at 0x72e9, 3, mov eax, dword [byte eax + 0x1c] ; VA=005F82FE
c3_at 0x72ec, 1, push esi ; VA=005F8301
c3_at 0x72ed, 1, push edi ; VA=005F8302
c3_at 0x72ee, 3, lea esi, [byte eax + 0x18] ; VA=005F8303
c3_at 0x72f1, 3, lea edi, [byte ebp - 0x24] ; VA=005F8306
c3_at 0x72f4, 1, db 0xa5 ; VA=005F8309 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x72f5, 1, db 0xa5 ; VA=005F830A OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x72f6, 1, db 0xa5 ; VA=005F830B OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x72f7, 1, db 0xa5 ; VA=005F830C OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x72f8, 1, pop edi ; VA=005F830D
c3_at 0x72f9, 1, pop esi ; VA=005F830E
c3_at 0x72fa, 2, jmp short 0x5f8328 ; VA=005F830F
c3_at 0x72fc, 3, mov eax, dword [byte ebp + 0x10] ; VA=005F8311
c3_at 0x72ff, 3, mov eax, dword [byte eax + 0x18] ; VA=005F8314
c3_at 0x7302, 3, mov eax, dword [byte eax + 0x1c] ; VA=005F8317
c3_at 0x7305, 1, push esi ; VA=005F831A
c3_at 0x7306, 1, push edi ; VA=005F831B
c3_at 0x7307, 3, lea esi, [byte eax + 0x18] ; VA=005F831C
c3_at 0x730a, 3, lea edi, [byte ebp - 0x24] ; VA=005F831F
c3_at 0x730d, 1, db 0xa5 ; VA=005F8322 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x730e, 1, db 0xa5 ; VA=005F8323 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x730f, 1, db 0xa5 ; VA=005F8324 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x7310, 1, db 0xa5 ; VA=005F8325 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x7311, 1, pop edi ; VA=005F8326
c3_at 0x7312, 1, pop esi ; VA=005F8327
c3_at 0x7313, 3, fld dword [byte ebp - 0x18] ; VA=005F8328
c3_at 0x7316, 6, fmul dword [dword edi + 0xd8] ; VA=005F832B
c3_at 0x731c, 3, fstp dword [byte ebp - 0x18] ; VA=005F8331
c3_at 0x731f, 1, wait ; VA=005F8334
c3_at 0x7320, 3, lea eax, [byte ebp - 0x24] ; VA=005F8335
c3_at 0x7323, 1, push eax ; VA=005F8338
c3_at 0x7324, 5, call near 0x4afca4 ; VA=005F8339
c3_at 0x7329, 2, push strict byte 7 ; VA=005F833E
c3_at 0x732b, 5, call near 0x4afc6c ; VA=005F8340
c3_at 0x7330, 3, push dword [byte ebp + 8] ; VA=005F8345
c3_at 0x7333, 3, push dword [byte ebp + 0xc] ; VA=005F8348
c3_at 0x7336, 5, call near 0x4afdfc ; VA=005F834B
c3_at 0x733b, 3, mov eax, dword [byte ebp - 0x10] ; VA=005F8350
c3_at 0x733e, 2, neg eax ; VA=005F8353
c3_at 0x7340, 3, mov dword [byte ebp - 0x28], eax ; VA=005F8355
c3_at 0x7343, 3, fild dword [byte ebp - 0x28] ; VA=005F8358
c3_at 0x7346, 3, add esp, strict byte -4 ; VA=005F835B
c3_at 0x7349, 3, fstp dword [esp] ; VA=005F835E
c3_at 0x734c, 1, wait ; VA=005F8361
c3_at 0x734d, 3, fild dword [byte ebp - 0x14] ; VA=005F8362
c3_at 0x7350, 3, add esp, strict byte -4 ; VA=005F8365
c3_at 0x7353, 3, fstp dword [esp] ; VA=005F8368
c3_at 0x7356, 1, wait ; VA=005F836B
c3_at 0x7357, 5, call near 0x4afe7c ; VA=005F836C
c3_at 0x735c, 3, mov eax, dword [byte ebp - 8] ; VA=005F8371
c3_at 0x735f, 3, sub eax, dword [byte ebp - 0x10] ; VA=005F8374
c3_at 0x7362, 3, mov dword [byte ebp - 0x28], eax ; VA=005F8377
c3_at 0x7365, 3, fild dword [byte ebp - 0x28] ; VA=005F837A
c3_at 0x7368, 3, mov dword [byte ebp - 0x2c], esi ; VA=005F837D
c3_at 0x736b, 3, fild dword [byte ebp - 0x2c] ; VA=005F8380
c3_at 0x736e, 2, fdivp st1 ; VA=005F8383
c3_at 0x7370, 3, fsubr dword [byte ebp + 8] ; VA=005F8385
c3_at 0x7373, 3, add esp, strict byte -4 ; VA=005F8388
c3_at 0x7376, 3, fstp dword [esp] ; VA=005F838B
c3_at 0x7379, 1, wait ; VA=005F838E
c3_at 0x737a, 3, push dword [byte ebp + 0xc] ; VA=005F838F
c3_at 0x737d, 5, call near 0x4afdfc ; VA=005F8392
c3_at 0x7382, 3, mov eax, dword [byte ebp - 8] ; VA=005F8397
c3_at 0x7385, 2, neg eax ; VA=005F839A
c3_at 0x7387, 3, mov dword [byte ebp - 0x28], eax ; VA=005F839C
c3_at 0x738a, 3, fild dword [byte ebp - 0x28] ; VA=005F839F
c3_at 0x738d, 3, add esp, strict byte -4 ; VA=005F83A2
c3_at 0x7390, 3, fstp dword [esp] ; VA=005F83A5
c3_at 0x7393, 1, wait ; VA=005F83A8
c3_at 0x7394, 3, fild dword [byte ebp - 0x14] ; VA=005F83A9
c3_at 0x7397, 3, add esp, strict byte -4 ; VA=005F83AC
c3_at 0x739a, 3, fstp dword [esp] ; VA=005F83AF
c3_at 0x739d, 1, wait ; VA=005F83B2
c3_at 0x739e, 5, call near 0x4afe7c ; VA=005F83B3
c3_at 0x73a3, 3, mov eax, dword [byte ebp - 8] ; VA=005F83B8
c3_at 0x73a6, 3, sub eax, dword [byte ebp - 0x10] ; VA=005F83BB
c3_at 0x73a9, 3, mov dword [byte ebp - 0x28], eax ; VA=005F83BE
c3_at 0x73ac, 3, fild dword [byte ebp - 0x28] ; VA=005F83C1
c3_at 0x73af, 3, mov dword [byte ebp - 0x2c], esi ; VA=005F83C4
c3_at 0x73b2, 3, fild dword [byte ebp - 0x2c] ; VA=005F83C7
c3_at 0x73b5, 2, fdivp st1 ; VA=005F83CA
c3_at 0x73b7, 3, fsubr dword [byte ebp + 8] ; VA=005F83CC
c3_at 0x73ba, 3, add esp, strict byte -4 ; VA=005F83CF
c3_at 0x73bd, 3, fstp dword [esp] ; VA=005F83D2
c3_at 0x73c0, 1, wait ; VA=005F83D5
c3_at 0x73c1, 3, mov eax, dword [byte ebp - 0xc] ; VA=005F83D6
c3_at 0x73c4, 3, sub eax, dword [byte ebp - 0x14] ; VA=005F83D9
c3_at 0x73c7, 3, mov dword [byte ebp - 0x30], eax ; VA=005F83DC
c3_at 0x73ca, 3, fild dword [byte ebp - 0x30] ; VA=005F83DF
c3_at 0x73cd, 3, mov dword [byte ebp - 0x34], ebx ; VA=005F83E2
c3_at 0x73d0, 3, fild dword [byte ebp - 0x34] ; VA=005F83E5
c3_at 0x73d3, 2, fdivp st1 ; VA=005F83E8
c3_at 0x73d5, 3, fadd dword [byte ebp + 0xc] ; VA=005F83EA
c3_at 0x73d8, 3, add esp, strict byte -4 ; VA=005F83ED
c3_at 0x73db, 3, fstp dword [esp] ; VA=005F83F0
c3_at 0x73de, 1, wait ; VA=005F83F3
c3_at 0x73df, 5, call near 0x4afdfc ; VA=005F83F4
c3_at 0x73e4, 3, mov eax, dword [byte ebp - 8] ; VA=005F83F9
c3_at 0x73e7, 2, neg eax ; VA=005F83FC
c3_at 0x73e9, 3, mov dword [byte ebp - 0x28], eax ; VA=005F83FE
c3_at 0x73ec, 3, fild dword [byte ebp - 0x28] ; VA=005F8401
c3_at 0x73ef, 3, add esp, strict byte -4 ; VA=005F8404
c3_at 0x73f2, 3, fstp dword [esp] ; VA=005F8407
c3_at 0x73f5, 1, wait ; VA=005F840A
c3_at 0x73f6, 3, fild dword [byte ebp - 0xc] ; VA=005F840B
c3_at 0x73f9, 3, add esp, strict byte -4 ; VA=005F840E
c3_at 0x73fc, 3, fstp dword [esp] ; VA=005F8411
c3_at 0x73ff, 1, wait ; VA=005F8414
c3_at 0x7400, 5, call near 0x4afe7c ; VA=005F8415
c3_at 0x7405, 3, push dword [byte ebp + 8] ; VA=005F841A
c3_at 0x7408, 3, mov eax, dword [byte ebp - 0xc] ; VA=005F841D
c3_at 0x740b, 3, sub eax, dword [byte ebp - 0x14] ; VA=005F8420
c3_at 0x740e, 3, mov dword [byte ebp - 0x28], eax ; VA=005F8423
c3_at 0x7411, 3, fild dword [byte ebp - 0x28] ; VA=005F8426
c3_at 0x7414, 3, mov dword [byte ebp - 0x2c], ebx ; VA=005F8429
c3_at 0x7417, 3, fild dword [byte ebp - 0x2c] ; VA=005F842C
c3_at 0x741a, 2, fdivp st1 ; VA=005F842F
c3_at 0x741c, 3, fadd dword [byte ebp + 0xc] ; VA=005F8431
c3_at 0x741f, 3, add esp, strict byte -4 ; VA=005F8434
c3_at 0x7422, 3, fstp dword [esp] ; VA=005F8437
c3_at 0x7425, 1, wait ; VA=005F843A
c3_at 0x7426, 5, call near 0x4afdfc ; VA=005F843B
c3_at 0x742b, 3, mov eax, dword [byte ebp - 0x10] ; VA=005F8440
c3_at 0x742e, 2, neg eax ; VA=005F8443
c3_at 0x7430, 3, mov dword [byte ebp - 0x28], eax ; VA=005F8445
c3_at 0x7433, 3, fild dword [byte ebp - 0x28] ; VA=005F8448
c3_at 0x7436, 3, add esp, strict byte -4 ; VA=005F844B
c3_at 0x7439, 3, fstp dword [esp] ; VA=005F844E
c3_at 0x743c, 1, wait ; VA=005F8451
c3_at 0x743d, 3, fild dword [byte ebp - 0xc] ; VA=005F8452
c3_at 0x7440, 3, add esp, strict byte -4 ; VA=005F8455
c3_at 0x7443, 3, fstp dword [esp] ; VA=005F8458
c3_at 0x7446, 1, wait ; VA=005F845B
c3_at 0x7447, 5, call near 0x4afe7c ; VA=005F845C
c3_at 0x744c, 5, call near 0x4afcd4 ; VA=005F8461
c3_at 0x7451, 1, pop edi ; VA=005F8466
c3_at 0x7452, 1, pop esi ; VA=005F8467
c3_at 0x7453, 1, pop ebx ; VA=005F8468
c3_at 0x7454, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005F8469
c3_at 0x7456, 1, pop ebp ; VA=005F846B
c3_at 0x7457, 3, ret 0xc ; VA=005F846C
opaque 0x745a, 0x1f786f, 0x49
c3_at 0x74a3, 1, push ebx ; VA=005F84B8
c3_at 0x74a4, 1, push esi ; VA=005F84B9
c3_at 0x74a5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F84BA
c3_at 0x74a7, 5, mov ecx, strict dword 0x5fad04 ; VA=005F84BC
c3_at 0x74ac, 5, mov edx, strict dword 0x5f8970 ; VA=005F84C1
c3_at 0x74b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F84C6
c3_at 0x74b3, 2, mov esi, dword [eax] ; VA=005F84C8
c3_at 0x74b5, 3, call dword [byte esi + 0x30] ; VA=005F84CA
c3_at 0x74b8, 5, mov ecx, strict dword 0x5fad10 ; VA=005F84CD
c3_at 0x74bd, 5, mov edx, strict dword 0x5f89b4 ; VA=005F84D2
c3_at 0x74c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F84D7
c3_at 0x74c4, 2, mov esi, dword [eax] ; VA=005F84D9
c3_at 0x74c6, 3, call dword [byte esi + 0x30] ; VA=005F84DB
c3_at 0x74c9, 5, mov ecx, strict dword 0x5fad18 ; VA=005F84DE
c3_at 0x74ce, 5, mov edx, strict dword 0x5f89e8 ; VA=005F84E3
c3_at 0x74d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F84E8
c3_at 0x74d5, 2, mov esi, dword [eax] ; VA=005F84EA
c3_at 0x74d7, 3, call dword [byte esi + 0x30] ; VA=005F84EC
c3_at 0x74da, 5, mov ecx, strict dword 0x5fad1c ; VA=005F84EF
c3_at 0x74df, 5, mov edx, strict dword 0x5f8a08 ; VA=005F84F4
c3_at 0x74e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F84F9
c3_at 0x74e6, 2, mov esi, dword [eax] ; VA=005F84FB
c3_at 0x74e8, 3, call dword [byte esi + 0x30] ; VA=005F84FD
c3_at 0x74eb, 5, mov ecx, strict dword 0x5fad24 ; VA=005F8500
c3_at 0x74f0, 5, mov edx, strict dword 0x5f8a40 ; VA=005F8505
c3_at 0x74f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F850A
c3_at 0x74f7, 2, mov esi, dword [eax] ; VA=005F850C
c3_at 0x74f9, 3, call dword [byte esi + 0x30] ; VA=005F850E
c3_at 0x74fc, 5, mov ecx, strict dword 0x5fad58 ; VA=005F8511
c3_at 0x7501, 5, mov edx, strict dword 0x5f8a94 ; VA=005F8516
c3_at 0x7506, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F851B
c3_at 0x7508, 2, mov esi, dword [eax] ; VA=005F851D
c3_at 0x750a, 3, call dword [byte esi + 0x30] ; VA=005F851F
c3_at 0x750d, 5, mov ecx, strict dword 0x5fad80 ; VA=005F8522
c3_at 0x7512, 5, mov edx, strict dword 0x5f8ae8 ; VA=005F8527
c3_at 0x7517, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F852C
c3_at 0x7519, 2, mov esi, dword [eax] ; VA=005F852E
c3_at 0x751b, 3, call dword [byte esi + 0x30] ; VA=005F8530
c3_at 0x751e, 5, mov ecx, strict dword 0x5fada8 ; VA=005F8533
c3_at 0x7523, 5, mov edx, strict dword 0x5f8b44 ; VA=005F8538
c3_at 0x7528, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F853D
c3_at 0x752a, 2, mov esi, dword [eax] ; VA=005F853F
c3_at 0x752c, 3, call dword [byte esi + 0x30] ; VA=005F8541
c3_at 0x752f, 5, mov ecx, strict dword 0x5fadd0 ; VA=005F8544
c3_at 0x7534, 5, mov edx, strict dword 0x5f8b9c ; VA=005F8549
c3_at 0x7539, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F854E
c3_at 0x753b, 2, mov esi, dword [eax] ; VA=005F8550
c3_at 0x753d, 3, call dword [byte esi + 0x30] ; VA=005F8552
c3_at 0x7540, 5, mov ecx, strict dword 0x5fadd8 ; VA=005F8555
c3_at 0x7545, 5, mov edx, strict dword 0x5f8c08 ; VA=005F855A
c3_at 0x754a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F855F
c3_at 0x754c, 2, mov esi, dword [eax] ; VA=005F8561
c3_at 0x754e, 3, call dword [byte esi + 0x30] ; VA=005F8563
c3_at 0x7551, 5, mov ecx, strict dword 0x5fade0 ; VA=005F8566
c3_at 0x7556, 5, mov edx, strict dword 0x5f8c44 ; VA=005F856B
c3_at 0x755b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8570
c3_at 0x755d, 2, mov esi, dword [eax] ; VA=005F8572
c3_at 0x755f, 3, call dword [byte esi + 0x30] ; VA=005F8574
c3_at 0x7562, 5, mov ecx, strict dword 0x5fae00 ; VA=005F8577
c3_at 0x7567, 5, mov edx, strict dword 0x5f8c78 ; VA=005F857C
c3_at 0x756c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8581
c3_at 0x756e, 2, mov esi, dword [eax] ; VA=005F8583
c3_at 0x7570, 3, call dword [byte esi + 0x30] ; VA=005F8585
c3_at 0x7573, 5, mov ecx, strict dword 0x5faf54 ; VA=005F8588
c3_at 0x7578, 5, mov edx, strict dword 0x5f8cbc ; VA=005F858D
c3_at 0x757d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8592
c3_at 0x757f, 2, mov esi, dword [eax] ; VA=005F8594
c3_at 0x7581, 3, call dword [byte esi + 0x30] ; VA=005F8596
c3_at 0x7584, 5, mov ecx, strict dword 0x5faf68 ; VA=005F8599
c3_at 0x7589, 5, mov edx, strict dword 0x5f8cf8 ; VA=005F859E
c3_at 0x758e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F85A3
c3_at 0x7590, 2, mov esi, dword [eax] ; VA=005F85A5
c3_at 0x7592, 3, call dword [byte esi + 0x30] ; VA=005F85A7
c3_at 0x7595, 5, mov ecx, strict dword 0x5fb18c ; VA=005F85AA
c3_at 0x759a, 5, mov edx, strict dword 0x5f8d3c ; VA=005F85AF
c3_at 0x759f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F85B4
c3_at 0x75a1, 2, mov esi, dword [eax] ; VA=005F85B6
c3_at 0x75a3, 3, call dword [byte esi + 0x30] ; VA=005F85B8
c3_at 0x75a6, 5, mov ecx, strict dword 0x5fb194 ; VA=005F85BB
c3_at 0x75ab, 5, mov edx, strict dword 0x5f8d74 ; VA=005F85C0
c3_at 0x75b0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F85C5
c3_at 0x75b2, 2, mov esi, dword [eax] ; VA=005F85C7
c3_at 0x75b4, 3, call dword [byte esi + 0x30] ; VA=005F85C9
c3_at 0x75b7, 5, mov ecx, strict dword 0x5fb1b0 ; VA=005F85CC
c3_at 0x75bc, 5, mov edx, strict dword 0x5f8ddc ; VA=005F85D1
c3_at 0x75c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F85D6
c3_at 0x75c3, 2, mov esi, dword [eax] ; VA=005F85D8
c3_at 0x75c5, 3, call dword [byte esi + 0x30] ; VA=005F85DA
c3_at 0x75c8, 5, mov ecx, strict dword 0x5fb1fc ; VA=005F85DD
c3_at 0x75cd, 5, mov edx, strict dword 0x5f8e18 ; VA=005F85E2
c3_at 0x75d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F85E7
c3_at 0x75d4, 2, mov esi, dword [eax] ; VA=005F85E9
c3_at 0x75d6, 3, call dword [byte esi + 0x30] ; VA=005F85EB
c3_at 0x75d9, 5, mov ecx, strict dword 0x5fb25c ; VA=005F85EE
c3_at 0x75de, 5, mov edx, strict dword 0x5f8e60 ; VA=005F85F3
c3_at 0x75e3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F85F8
c3_at 0x75e5, 2, mov esi, dword [eax] ; VA=005F85FA
c3_at 0x75e7, 3, call dword [byte esi + 0x30] ; VA=005F85FC
c3_at 0x75ea, 5, mov ecx, strict dword 0x5fb268 ; VA=005F85FF
c3_at 0x75ef, 5, mov edx, strict dword 0x5f8e90 ; VA=005F8604
c3_at 0x75f4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8609
c3_at 0x75f6, 2, mov esi, dword [eax] ; VA=005F860B
c3_at 0x75f8, 3, call dword [byte esi + 0x30] ; VA=005F860D
c3_at 0x75fb, 5, mov ecx, strict dword 0x5fb280 ; VA=005F8610
c3_at 0x7600, 5, mov edx, strict dword 0x5f8ed4 ; VA=005F8615
c3_at 0x7605, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F861A
c3_at 0x7607, 2, mov esi, dword [eax] ; VA=005F861C
c3_at 0x7609, 3, call dword [byte esi + 0x30] ; VA=005F861E
c3_at 0x760c, 5, mov ecx, strict dword 0x5fb29c ; VA=005F8621
c3_at 0x7611, 5, mov edx, strict dword 0x5f8f1c ; VA=005F8626
c3_at 0x7616, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F862B
c3_at 0x7618, 2, mov esi, dword [eax] ; VA=005F862D
c3_at 0x761a, 3, call dword [byte esi + 0x30] ; VA=005F862F
c3_at 0x761d, 5, mov ecx, strict dword 0x5fb2bc ; VA=005F8632
c3_at 0x7622, 5, mov edx, strict dword 0x5f8f88 ; VA=005F8637
c3_at 0x7627, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F863C
c3_at 0x7629, 2, mov esi, dword [eax] ; VA=005F863E
c3_at 0x762b, 3, call dword [byte esi + 0x30] ; VA=005F8640
c3_at 0x762e, 5, mov ecx, strict dword 0x5fb2d4 ; VA=005F8643
c3_at 0x7633, 5, mov edx, strict dword 0x5f8fd0 ; VA=005F8648
c3_at 0x7638, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F864D
c3_at 0x763a, 2, mov esi, dword [eax] ; VA=005F864F
c3_at 0x763c, 3, call dword [byte esi + 0x30] ; VA=005F8651
c3_at 0x763f, 5, mov ecx, strict dword 0x5fb2ec ; VA=005F8654
c3_at 0x7644, 5, mov edx, strict dword 0x5f9018 ; VA=005F8659
c3_at 0x7649, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F865E
c3_at 0x764b, 2, mov esi, dword [eax] ; VA=005F8660
c3_at 0x764d, 3, call dword [byte esi + 0x30] ; VA=005F8662
c3_at 0x7650, 5, mov ecx, strict dword 0x5fb2f8 ; VA=005F8665
c3_at 0x7655, 5, mov edx, strict dword 0x5f9044 ; VA=005F866A
c3_at 0x765a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F866F
c3_at 0x765c, 2, mov esi, dword [eax] ; VA=005F8671
c3_at 0x765e, 3, call dword [byte esi + 0x30] ; VA=005F8673
c3_at 0x7661, 5, mov ecx, strict dword 0x5fb304 ; VA=005F8676
c3_at 0x7666, 5, mov edx, strict dword 0x5f906c ; VA=005F867B
c3_at 0x766b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8680
c3_at 0x766d, 2, mov esi, dword [eax] ; VA=005F8682
c3_at 0x766f, 3, call dword [byte esi + 0x30] ; VA=005F8684
c3_at 0x7672, 5, mov ecx, strict dword 0x5fb310 ; VA=005F8687
c3_at 0x7677, 5, mov edx, strict dword 0x5f909c ; VA=005F868C
c3_at 0x767c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8691
c3_at 0x767e, 2, mov esi, dword [eax] ; VA=005F8693
c3_at 0x7680, 3, call dword [byte esi + 0x30] ; VA=005F8695
c3_at 0x7683, 5, mov ecx, strict dword 0x5fb324 ; VA=005F8698
c3_at 0x7688, 5, mov edx, strict dword 0x5f90f8 ; VA=005F869D
c3_at 0x768d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F86A2
c3_at 0x768f, 2, mov esi, dword [eax] ; VA=005F86A4
c3_at 0x7691, 3, call dword [byte esi + 0x30] ; VA=005F86A6
c3_at 0x7694, 5, mov ecx, strict dword 0x5fb338 ; VA=005F86A9
c3_at 0x7699, 5, mov edx, strict dword 0x5f9148 ; VA=005F86AE
c3_at 0x769e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F86B3
c3_at 0x76a0, 2, mov esi, dword [eax] ; VA=005F86B5
c3_at 0x76a2, 3, call dword [byte esi + 0x30] ; VA=005F86B7
c3_at 0x76a5, 5, mov ecx, strict dword 0x5fb354 ; VA=005F86BA
c3_at 0x76aa, 5, mov edx, strict dword 0x5f9190 ; VA=005F86BF
c3_at 0x76af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F86C4
c3_at 0x76b1, 2, mov esi, dword [eax] ; VA=005F86C6
c3_at 0x76b3, 3, call dword [byte esi + 0x30] ; VA=005F86C8
c3_at 0x76b6, 5, mov ecx, strict dword 0x5fb368 ; VA=005F86CB
c3_at 0x76bb, 5, mov edx, strict dword 0x5f91cc ; VA=005F86D0
c3_at 0x76c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F86D5
c3_at 0x76c2, 2, mov esi, dword [eax] ; VA=005F86D7
c3_at 0x76c4, 3, call dword [byte esi + 0x30] ; VA=005F86D9
c3_at 0x76c7, 5, mov ecx, strict dword 0x5fb37c ; VA=005F86DC
c3_at 0x76cc, 5, mov edx, strict dword 0x5f9208 ; VA=005F86E1
c3_at 0x76d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F86E6
c3_at 0x76d3, 2, mov esi, dword [eax] ; VA=005F86E8
c3_at 0x76d5, 3, call dword [byte esi + 0x30] ; VA=005F86EA
c3_at 0x76d8, 5, mov ecx, strict dword 0x5fb380 ; VA=005F86ED
c3_at 0x76dd, 5, mov edx, strict dword 0x5f9230 ; VA=005F86F2
c3_at 0x76e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F86F7
c3_at 0x76e4, 2, mov esi, dword [eax] ; VA=005F86F9
c3_at 0x76e6, 3, call dword [byte esi + 0x30] ; VA=005F86FB
c3_at 0x76e9, 5, mov ecx, strict dword 0x5fb384 ; VA=005F86FE
c3_at 0x76ee, 5, mov edx, strict dword 0x5f9254 ; VA=005F8703
c3_at 0x76f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8708
c3_at 0x76f5, 2, mov esi, dword [eax] ; VA=005F870A
c3_at 0x76f7, 3, call dword [byte esi + 0x30] ; VA=005F870C
c3_at 0x76fa, 5, mov ecx, strict dword 0x5fb388 ; VA=005F870F
c3_at 0x76ff, 5, mov edx, strict dword 0x5f9288 ; VA=005F8714
c3_at 0x7704, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8719
c3_at 0x7706, 2, mov esi, dword [eax] ; VA=005F871B
c3_at 0x7708, 3, call dword [byte esi + 0x30] ; VA=005F871D
c3_at 0x770b, 5, mov ecx, strict dword 0x5fb3a0 ; VA=005F8720
c3_at 0x7710, 5, mov edx, strict dword 0x5f92c0 ; VA=005F8725
c3_at 0x7715, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F872A
c3_at 0x7717, 2, mov esi, dword [eax] ; VA=005F872C
c3_at 0x7719, 3, call dword [byte esi + 0x30] ; VA=005F872E
c3_at 0x771c, 5, mov ecx, strict dword 0x5fb3c4 ; VA=005F8731
c3_at 0x7721, 5, mov edx, strict dword 0x5f92fc ; VA=005F8736
c3_at 0x7726, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F873B
c3_at 0x7728, 2, mov esi, dword [eax] ; VA=005F873D
c3_at 0x772a, 3, call dword [byte esi + 0x30] ; VA=005F873F
c3_at 0x772d, 5, mov ecx, strict dword 0x5fb3e0 ; VA=005F8742
c3_at 0x7732, 5, mov edx, strict dword 0x5f933c ; VA=005F8747
c3_at 0x7737, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F874C
c3_at 0x7739, 2, mov esi, dword [eax] ; VA=005F874E
c3_at 0x773b, 3, call dword [byte esi + 0x30] ; VA=005F8750
c3_at 0x773e, 5, mov ecx, strict dword 0x5fb404 ; VA=005F8753
c3_at 0x7743, 5, mov edx, strict dword 0x5f9384 ; VA=005F8758
c3_at 0x7748, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F875D
c3_at 0x774a, 2, mov esi, dword [eax] ; VA=005F875F
c3_at 0x774c, 3, call dword [byte esi + 0x30] ; VA=005F8761
c3_at 0x774f, 5, mov ecx, strict dword 0x5fb420 ; VA=005F8764
c3_at 0x7754, 5, mov edx, strict dword 0x5f93c4 ; VA=005F8769
c3_at 0x7759, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F876E
c3_at 0x775b, 2, mov esi, dword [eax] ; VA=005F8770
c3_at 0x775d, 3, call dword [byte esi + 0x30] ; VA=005F8772
c3_at 0x7760, 5, mov ecx, strict dword 0x5fb444 ; VA=005F8775
c3_at 0x7765, 5, mov edx, strict dword 0x5f9408 ; VA=005F877A
c3_at 0x776a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F877F
c3_at 0x776c, 2, mov esi, dword [eax] ; VA=005F8781
c3_at 0x776e, 3, call dword [byte esi + 0x30] ; VA=005F8783
c3_at 0x7771, 5, mov ecx, strict dword 0x5fb468 ; VA=005F8786
c3_at 0x7776, 5, mov edx, strict dword 0x5f9448 ; VA=005F878B
c3_at 0x777b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8790
c3_at 0x777d, 2, mov esi, dword [eax] ; VA=005F8792
c3_at 0x777f, 3, call dword [byte esi + 0x30] ; VA=005F8794
c3_at 0x7782, 5, mov ecx, strict dword 0x5fb48c ; VA=005F8797
c3_at 0x7787, 5, mov edx, strict dword 0x5f948c ; VA=005F879C
c3_at 0x778c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F87A1
c3_at 0x778e, 2, mov esi, dword [eax] ; VA=005F87A3
c3_at 0x7790, 3, call dword [byte esi + 0x30] ; VA=005F87A5
c3_at 0x7793, 5, mov ecx, strict dword 0x5fb4b0 ; VA=005F87A8
c3_at 0x7798, 5, mov edx, strict dword 0x5f94c8 ; VA=005F87AD
c3_at 0x779d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F87B2
c3_at 0x779f, 2, mov esi, dword [eax] ; VA=005F87B4
c3_at 0x77a1, 3, call dword [byte esi + 0x30] ; VA=005F87B6
c3_at 0x77a4, 5, mov ecx, strict dword 0x5fb4d4 ; VA=005F87B9
c3_at 0x77a9, 5, mov edx, strict dword 0x5f950c ; VA=005F87BE
c3_at 0x77ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F87C3
c3_at 0x77b0, 2, mov esi, dword [eax] ; VA=005F87C5
c3_at 0x77b2, 3, call dword [byte esi + 0x30] ; VA=005F87C7
c3_at 0x77b5, 5, mov ecx, strict dword 0x5fb554 ; VA=005F87CA
c3_at 0x77ba, 5, mov edx, strict dword 0x5f9558 ; VA=005F87CF
c3_at 0x77bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F87D4
c3_at 0x77c1, 2, mov esi, dword [eax] ; VA=005F87D6
c3_at 0x77c3, 3, call dword [byte esi + 0x30] ; VA=005F87D8
c3_at 0x77c6, 5, mov ecx, strict dword 0x5fb594 ; VA=005F87DB
c3_at 0x77cb, 5, mov edx, strict dword 0x5f95a0 ; VA=005F87E0
c3_at 0x77d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F87E5
c3_at 0x77d2, 2, mov esi, dword [eax] ; VA=005F87E7
c3_at 0x77d4, 3, call dword [byte esi + 0x30] ; VA=005F87E9
c3_at 0x77d7, 5, mov ecx, strict dword 0x5fb614 ; VA=005F87EC
c3_at 0x77dc, 5, mov edx, strict dword 0x5f95ec ; VA=005F87F1
c3_at 0x77e1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F87F6
c3_at 0x77e3, 2, mov esi, dword [eax] ; VA=005F87F8
c3_at 0x77e5, 3, call dword [byte esi + 0x30] ; VA=005F87FA
c3_at 0x77e8, 5, mov ecx, strict dword 0x5fb654 ; VA=005F87FD
c3_at 0x77ed, 5, mov edx, strict dword 0x5f9634 ; VA=005F8802
c3_at 0x77f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8807
c3_at 0x77f4, 2, mov esi, dword [eax] ; VA=005F8809
c3_at 0x77f6, 3, call dword [byte esi + 0x30] ; VA=005F880B
c3_at 0x77f9, 5, mov ecx, strict dword 0x5fb668 ; VA=005F880E
c3_at 0x77fe, 5, mov edx, strict dword 0x5f9668 ; VA=005F8813
c3_at 0x7803, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8818
c3_at 0x7805, 2, mov esi, dword [eax] ; VA=005F881A
c3_at 0x7807, 3, call dword [byte esi + 0x30] ; VA=005F881C
c3_at 0x780a, 5, mov ecx, strict dword 0x5fb688 ; VA=005F881F
c3_at 0x780f, 5, mov edx, strict dword 0x5f96a4 ; VA=005F8824
c3_at 0x7814, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8829
c3_at 0x7816, 2, mov esi, dword [eax] ; VA=005F882B
c3_at 0x7818, 3, call dword [byte esi + 0x30] ; VA=005F882D
c3_at 0x781b, 5, mov ecx, strict dword 0x5fb6a0 ; VA=005F8830
c3_at 0x7820, 5, mov edx, strict dword 0x5f96d4 ; VA=005F8835
c3_at 0x7825, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F883A
c3_at 0x7827, 2, mov esi, dword [eax] ; VA=005F883C
c3_at 0x7829, 3, call dword [byte esi + 0x30] ; VA=005F883E
c3_at 0x782c, 5, mov ecx, strict dword 0x5fb6c0 ; VA=005F8841
c3_at 0x7831, 5, mov edx, strict dword 0x5f9710 ; VA=005F8846
c3_at 0x7836, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F884B
c3_at 0x7838, 2, mov esi, dword [eax] ; VA=005F884D
c3_at 0x783a, 3, call dword [byte esi + 0x30] ; VA=005F884F
c3_at 0x783d, 5, mov ecx, strict dword 0x5fb6e0 ; VA=005F8852
c3_at 0x7842, 5, mov edx, strict dword 0x5f9758 ; VA=005F8857
c3_at 0x7847, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F885C
c3_at 0x7849, 2, mov esi, dword [eax] ; VA=005F885E
c3_at 0x784b, 3, call dword [byte esi + 0x30] ; VA=005F8860
c3_at 0x784e, 5, mov ecx, strict dword 0x5fb6f8 ; VA=005F8863
c3_at 0x7853, 5, mov edx, strict dword 0x5f9794 ; VA=005F8868
c3_at 0x7858, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F886D
c3_at 0x785a, 2, mov esi, dword [eax] ; VA=005F886F
c3_at 0x785c, 3, call dword [byte esi + 0x30] ; VA=005F8871
c3_at 0x785f, 5, mov ecx, strict dword 0x5fb718 ; VA=005F8874
c3_at 0x7864, 5, mov edx, strict dword 0x5f97dc ; VA=005F8879
c3_at 0x7869, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F887E
c3_at 0x786b, 2, mov esi, dword [eax] ; VA=005F8880
c3_at 0x786d, 3, call dword [byte esi + 0x30] ; VA=005F8882
c3_at 0x7870, 5, mov ecx, strict dword 0x5fb730 ; VA=005F8885
c3_at 0x7875, 5, mov edx, strict dword 0x5f9818 ; VA=005F888A
c3_at 0x787a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F888F
c3_at 0x787c, 2, mov esi, dword [eax] ; VA=005F8891
c3_at 0x787e, 3, call dword [byte esi + 0x30] ; VA=005F8893
c3_at 0x7881, 5, mov ecx, strict dword 0x5fb750 ; VA=005F8896
c3_at 0x7886, 5, mov edx, strict dword 0x5f985c ; VA=005F889B
c3_at 0x788b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F88A0
c3_at 0x788d, 2, mov esi, dword [eax] ; VA=005F88A2
c3_at 0x788f, 3, call dword [byte esi + 0x30] ; VA=005F88A4
c3_at 0x7892, 5, mov ecx, strict dword 0x5fb768 ; VA=005F88A7
c3_at 0x7897, 5, mov edx, strict dword 0x5f9898 ; VA=005F88AC
c3_at 0x789c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F88B1
c3_at 0x789e, 2, mov esi, dword [eax] ; VA=005F88B3
c3_at 0x78a0, 3, call dword [byte esi + 0x30] ; VA=005F88B5
c3_at 0x78a3, 5, mov ecx, strict dword 0x5fb788 ; VA=005F88B8
c3_at 0x78a8, 5, mov edx, strict dword 0x5f98e0 ; VA=005F88BD
c3_at 0x78ad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F88C2
c3_at 0x78af, 2, mov esi, dword [eax] ; VA=005F88C4
c3_at 0x78b1, 3, call dword [byte esi + 0x30] ; VA=005F88C6
c3_at 0x78b4, 5, mov ecx, strict dword 0x5fb7a0 ; VA=005F88C9
c3_at 0x78b9, 5, mov edx, strict dword 0x5f991c ; VA=005F88CE
c3_at 0x78be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F88D3
c3_at 0x78c0, 2, mov esi, dword [eax] ; VA=005F88D5
c3_at 0x78c2, 3, call dword [byte esi + 0x30] ; VA=005F88D7
c3_at 0x78c5, 5, mov ecx, strict dword 0x5fb7c0 ; VA=005F88DA
c3_at 0x78ca, 5, mov edx, strict dword 0x5f9964 ; VA=005F88DF
c3_at 0x78cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F88E4
c3_at 0x78d1, 2, mov esi, dword [eax] ; VA=005F88E6
c3_at 0x78d3, 3, call dword [byte esi + 0x30] ; VA=005F88E8
c3_at 0x78d6, 5, mov ecx, strict dword 0x5fb7d8 ; VA=005F88EB
c3_at 0x78db, 5, mov edx, strict dword 0x5f99a0 ; VA=005F88F0
c3_at 0x78e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F88F5
c3_at 0x78e2, 2, mov esi, dword [eax] ; VA=005F88F7
c3_at 0x78e4, 3, call dword [byte esi + 0x30] ; VA=005F88F9
c3_at 0x78e7, 5, mov ecx, strict dword 0x5fb7f8 ; VA=005F88FC
c3_at 0x78ec, 5, mov edx, strict dword 0x5f99e4 ; VA=005F8901
c3_at 0x78f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8906
c3_at 0x78f3, 2, mov esi, dword [eax] ; VA=005F8908
c3_at 0x78f5, 3, call dword [byte esi + 0x30] ; VA=005F890A
c3_at 0x78f8, 5, mov ecx, strict dword 0x5fb810 ; VA=005F890D
c3_at 0x78fd, 5, mov edx, strict dword 0x5f9a20 ; VA=005F8912
c3_at 0x7902, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8917
c3_at 0x7904, 2, mov esi, dword [eax] ; VA=005F8919
c3_at 0x7906, 3, call dword [byte esi + 0x30] ; VA=005F891B
c3_at 0x7909, 5, mov ecx, strict dword 0x5fb828 ; VA=005F891E
c3_at 0x790e, 5, mov edx, strict dword 0x5f9a50 ; VA=005F8923
c3_at 0x7913, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8928
c3_at 0x7915, 2, mov esi, dword [eax] ; VA=005F892A
c3_at 0x7917, 3, call dword [byte esi + 0x30] ; VA=005F892C
c3_at 0x791a, 5, mov ecx, strict dword 0x5fb848 ; VA=005F892F
c3_at 0x791f, 5, mov edx, strict dword 0x5f9a94 ; VA=005F8934
c3_at 0x7924, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F8939
c3_at 0x7926, 2, mov esi, dword [eax] ; VA=005F893B
c3_at 0x7928, 3, call dword [byte esi + 0x30] ; VA=005F893D
c3_at 0x792b, 5, mov ecx, strict dword 0x5fb868 ; VA=005F8940
c3_at 0x7930, 5, mov edx, strict dword 0x5f9ad8 ; VA=005F8945
c3_at 0x7935, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F894A
c3_at 0x7937, 2, mov esi, dword [eax] ; VA=005F894C
c3_at 0x7939, 3, call dword [byte esi + 0x30] ; VA=005F894E
c3_at 0x793c, 5, mov ecx, strict dword 0x5fb888 ; VA=005F8951
c3_at 0x7941, 5, mov edx, strict dword 0x5f9b28 ; VA=005F8956
c3_at 0x7946, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F895B
c3_at 0x7948, 2, mov ebx, dword [eax] ; VA=005F895D
c3_at 0x794a, 3, call dword [byte ebx + 0x30] ; VA=005F895F
c3_at 0x794d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F8962
c3_at 0x794f, 1, pop esi ; VA=005F8964
c3_at 0x7950, 1, pop ebx ; VA=005F8965
c3_at 0x7951, 1, ret ; VA=005F8966
opaque 0x7952, 0x1f7d67, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[0], VA 005F8968..005F89A9
    dd -1, 56
    db ` function EditorExecuteMenu(const smenu: String):Boolean`
    db 0
opaque 0x7994, 0x1f7da9, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[1], VA 005F89AC..005F89E0
    dd -1, 43
    db `procedure EditorLoadMap(const sMap: String)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[2], VA 005F89E0..005F8A00
    dd -1, 23
    db `procedure EditorSaveMap`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[3], VA 005F8A00..005F8A36
    dd -1, 45
    db `procedure EditorSaveMapAs(const map : String)`
    db 0
opaque 0x7a21, 0x1f7e36, 0x2
; Script API declaration C3RegisterEditorBindings.RegisterEditor[4], VA 005F8A38..005F8A8C
    dd -1, 75
    db `procedure EditorPlayerImportFromFile(const cplayername, cfilename : String)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[5], VA 005F8A8C..005F8ADE
    dd -1, 73
    db `procedure EditorPlayerExportToFile(const cplayername, cfilename : String)`
    db 0
opaque 0x7ac9, 0x1f7ede, 0x2
; Script API declaration C3RegisterEditorBindings.RegisterEditor[6], VA 005F8AE0..005F8B3A
    dd -1, 81
    db `procedure EditorPlayerArmiesImportFromFile(const cplayername, cfilename : String)`
    db 0
opaque 0x7b25, 0x1f7f3a, 0x2
; Script API declaration C3RegisterEditorBindings.RegisterEditor[7], VA 005F8B3C..005F8B94
    dd -1, 79
    db `procedure EditorPlayerArmiesExportToFile(const cplayername, cfilename : String)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[8], VA 005F8B94..005F8BFD
    dd -1, 96
    db `procedure EditorRegisterMenu(const smenu: String; const sstate: String; const sshortcut: String)`
    db 0
opaque 0x7be8, 0x1f7ffd, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[9], VA 005F8C00..005F8C3C
    dd -1, 51
    db `procedure EditorUnRegisterMenu(const smenu: String)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[10], VA 005F8C3C..005F8C6D
    dd -1, 40
    db `procedure EditorMouseMove(x, y: Integer)`
    db 0
opaque 0x7c58, 0x1f806d, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[11], VA 005F8C70..005F8CB1
    dd -1, 56
    db `procedure EditorMousePress(btn: Integer; press: Integer)`
    db 0
opaque 0x7c9c, 0x1f80b1, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[12], VA 005F8CB4..005F8CEF
    dd -1, 50
    db `procedure EditorKeyboardType(const avalue: String)`
    db 0
opaque 0x7cda, 0x1f80ef, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[13], VA 005F8CF0..005F8D31
    dd -1, 56
    db `procedure EditorExecuteShortCut(const sshortcut: String)`
    db 0
opaque 0x7d1c, 0x1f8131, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[14], VA 005F8D34..005F8D6C
    dd -1, 47
    db `procedure EditorShowMessage(const smsg: String)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[15], VA 005F8D6C..005F8DD3
    dd -1, 94
    db `procedure AddEditorFormInput(const skey: String; const slabel: String; const sdefault: String)`
    db 0
opaque 0x7dbe, 0x1f81d3, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[16], VA 005F8DD4..005F8E0E
    dd -1, 49
    db `procedure EditorFormClear(const scaption: String)`
    db 0
opaque 0x7df9, 0x1f820e, 0x2
; Script API declaration C3RegisterEditorBindings.RegisterEditor[17], VA 005F8E10..005F8E57
    dd -1, 62
    db `procedure SetEditorFormButtonNames(const sok, scancel: String)`
    db 0
opaque 0x7e42, 0x1f8257, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[18], VA 005F8E58..005F8E85
    dd -1, 36
    db ` function EditorFormExecute: Boolean`
    db 0
opaque 0x7e70, 0x1f8285, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[19], VA 005F8E88..005F8EC9
    dd -1, 56
    db ` function GetEditorFormValue(const skey: String): String`
    db 0
opaque 0x7eb4, 0x1f82c9, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[20], VA 005F8ECC..005F8F13
    dd -1, 62
    db ` function SetEditorCurrentControl(const skey: String): Boolean`
    db 0
opaque 0x7efe, 0x1f8313, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[21], VA 005F8F14..005F8F80
    dd -1, 99
    db ` function AddEditorControl(const skey: String; const slabel: String; const sclass: String): Boolean`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[22], VA 005F8F80..005F8FC7
    dd -1, 62
    db ` function SetEditorControlValue(const svalue: String): Boolean`
    db 0
opaque 0x7fb2, 0x1f83c7, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[23], VA 005F8FC8..005F900F
    dd -1, 62
    db ` function AddEditorControlValue(const svalue: String): Boolean`
    db 0
opaque 0x7ffa, 0x1f840f, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[24], VA 005F9010..005F9039
    dd -1, 32
    db `procedure EditorProfManagerStart`
    db 0
opaque 0x8024, 0x1f8439, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[25], VA 005F903C..005F9064
    dd -1, 31
    db `procedure EditorProfManagerStop`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[26], VA 005F9064..005F9092
    dd -1, 37
    db `procedure EditorProfManagerShowReport`
    db 0
opaque 0x807d, 0x1f8492, 0x2
; Script API declaration C3RegisterEditorBindings.RegisterEditor[27], VA 005F9094..005F90ED
    dd -1, 80
    db ` function EditorProfManagerGetProfilerHandleByName(const sname: String): Integer`
    db 0
opaque 0x80d8, 0x1f84ed, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[28], VA 005F90F0..005F9140
    dd -1, 71
    db ` function EditorProfManagerCreateProfiler(const sname: String): Integer`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[29], VA 005F9140..005F9188
    dd -1, 63
    db `procedure EditorProfManagerDestroyProfiler(const sname: String)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[30], VA 005F9188..005F91C3
    dd -1, 50
    db `procedure EditorProfilerBegin(profhandle: Integer)`
    db 0
opaque 0x81ae, 0x1f85c3, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[31], VA 005F91C4..005F91FD
    dd -1, 48
    db `procedure EditorProfilerEnd(profhandle: Integer)`
    db 0
opaque 0x81e8, 0x1f85fd, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[32], VA 005F9200..005F9225
    dd -1, 28
    db `procedure EditorStartCapture`
    db 0
opaque 0x8210, 0x1f8625, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[33], VA 005F9228..005F924C
    dd -1, 27
    db `procedure EditorStopCapture`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[34], VA 005F924C..005F927D
    dd -1, 40
    db ` function EditorGetCaptureMode : Integer`
    db 0
opaque 0x8268, 0x1f867d, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[35], VA 005F9280..005F92B7
    dd -1, 46
    db ` function EditorGetWorldViewerVisible: Boolean`
    db 0
opaque 0x82a2, 0x1f86b7, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[36], VA 005F92B8..005F92F4
    dd -1, 51
    db `procedure EditorSetWorldViewerVisible(val: Boolean)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[37], VA 005F92F4..005F9334
    dd -1, 55
    db ` function EditorGetWorldViewerCollisionVisible: Boolean`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[38], VA 005F9334..005F9379
    dd -1, 60
    db `procedure EditorSetWorldViewerCollisionVisible(val: Boolean)`
    db 0
opaque 0x8364, 0x1f8779, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[39], VA 005F937C..005F93BB
    dd -1, 54
    db ` function EditorGetWorldViewerTopologyVisible: Boolean`
    db 0
opaque 0x83a6, 0x1f87bb, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[40], VA 005F93BC..005F9400
    dd -1, 59
    db `procedure EditorSetWorldViewerTopologyVisible(val: Boolean)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[41], VA 005F9400..005F943D
    dd -1, 52
    db ` function EditorGetWorldViewerCollisionOffset: Float`
    db 0
opaque 0x8428, 0x1f883d, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[42], VA 005F9440..005F9482
    dd -1, 57
    db `procedure EditorSetWorldViewerCollisionOffset(val: Float)`
    db 0
opaque 0x846d, 0x1f8882, 0x2
; Script API declaration C3RegisterEditorBindings.RegisterEditor[43], VA 005F9484..005F94C0
    dd -1, 51
    db ` function EditorGetWorldViewerTopologyOffset: Float`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[44], VA 005F94C0..005F9501
    dd -1, 56
    db `procedure EditorSetWorldViewerTopologyOffset(val: Float)`
    db 0
opaque 0x84ec, 0x1f8901, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[45], VA 005F9504..005F9550
    dd -1, 67
    db `procedure EditorGetWorldViewerCollisionColor(var r, g, b, a: Float)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[46], VA 005F9550..005F9598
    dd -1, 63
    db `procedure EditorSetWorldViewerCollisionColor(r, g, b, a: Float)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[47], VA 005F9598..005F95E3
    dd -1, 66
    db `procedure EditorGetWorldViewerTopologyColor(var r, g, b, a: Float)`
    db 0
opaque 0x85ce, 0x1f89e3, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[48], VA 005F95E4..005F962B
    dd -1, 62
    db `procedure EditorSetWorldViewerTopologyColor(r, g, b, a: Float)`
    db 0
opaque 0x8616, 0x1f8a2b, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[49], VA 005F962C..005F965D
    dd -1, 40
    db ` function EditorBrushGetVisible: Boolean`
    db 0
opaque 0x8648, 0x1f8a5d, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[50], VA 005F9660..005F969C
    dd -1, 51
    db `procedure EditorBrushSetVisible(const val: Boolean)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[51], VA 005F969C..005F96CA
    dd -1, 37
    db ` function EditorBrushGetMode: Integer`
    db 0
opaque 0x86b5, 0x1f8aca, 0x2
; Script API declaration C3RegisterEditorBindings.RegisterEditor[52], VA 005F96CC..005F9705
    dd -1, 48
    db `procedure EditorBrushSetMode(const val: Integer)`
    db 0
opaque 0x86f0, 0x1f8b05, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[53], VA 005F9708..005F974F
    dd -1, 62
    db `procedure EditorBrushSetShowGroupTransform(const val: Boolean)`
    db 0
opaque 0x873a, 0x1f8b4f, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[54], VA 005F9750..005F978C
    dd -1, 51
    db ` function EditorBrushGetShowGroupTransform: Boolean`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[55], VA 005F978C..005F97D3
    dd -1, 62
    db `procedure EditorBrushSetShowWorldTransform(const val: Boolean)`
    db 0
opaque 0x87be, 0x1f8bd3, 0x1
; Script API declaration C3RegisterEditorBindings.RegisterEditor[56], VA 005F97D4..005F9810
    dd -1, 51
    db ` function EditorBrushGetShowWorldTransform: Boolean`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[57], VA 005F9810..005F9854
    dd -1, 59
    db `procedure EditorBrushSetShowBoundingBox(const val: Boolean)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[58], VA 005F9854..005F988D
    dd -1, 48
    db ` function EditorBrushGetShowBoundingBox: Boolean`
    db 0
opaque 0x8878, 0x1f8c8d, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[59], VA 005F9890..005F98D5
    dd -1, 60
    db `procedure EditorBrushSetShowCustAABBinSP(const val: Boolean)`
    db 0
opaque 0x88c0, 0x1f8cd5, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[60], VA 005F98D8..005F9912
    dd -1, 49
    db ` function EditorBrushGetShowCustAABBinSP: Boolean`
    db 0
opaque 0x88fd, 0x1f8d12, 0x2
; Script API declaration C3RegisterEditorBindings.RegisterEditor[61], VA 005F9914..005F9959
    dd -1, 60
    db `procedure EditorBrushSetShowTerrainBrush(const val: Boolean)`
    db 0
opaque 0x8944, 0x1f8d59, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[62], VA 005F995C..005F9996
    dd -1, 49
    db ` function EditorBrushGetShowTerrainBrush: Boolean`
    db 0
opaque 0x8981, 0x1f8d96, 0x2
; Script API declaration C3RegisterEditorBindings.RegisterEditor[63], VA 005F9998..005F99DC
    dd -1, 59
    db `procedure EditorBrushSetShowTrackPoints(const val: Boolean)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[64], VA 005F99DC..005F9A15
    dd -1, 48
    db ` function EditorBrushGetShowTrackPoints: Boolean`
    db 0
opaque 0x8a00, 0x1f8e15, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[65], VA 005F9A18..005F9A48
    dd -1, 39
    db `procedure EditorBrushClearTargetObjects`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[66], VA 005F9A48..005F9A89
    dd -1, 56
    db `procedure EditorBrushAddTargetObject(const hnd: Integer)`
    db 0
opaque 0x8a74, 0x1f8e89, 0x3
; Script API declaration C3RegisterEditorBindings.RegisterEditor[67], VA 005F9A8C..005F9AD0
    dd -1, 59
    db `procedure EditorBrushRemoveTargetObject(const hnd: Integer)`
    db 0
; Script API declaration C3RegisterEditorBindings.RegisterEditor[68], VA 005F9AD0..005F9B1E
    dd -1, 69
    db ` function EditorBrushIndexOfTargetObject(const hnd: Integer): Integer`
    db 0
opaque 0x8b09, 0x1f8f1e, 0x2
; Script API declaration C3RegisterEditorBindings.RegisterEditor[69], VA 005F9B20..005F9B69
    dd -1, 64
    db `procedure EditorSetWindowSize(left, top, width, height: Integer)`
    db 0
opaque 0x8b54, 0x1f8f69, 0x3
c3_at 0x8b57, 2, push strict byte 0 ; VA=005F9B6C
c3_at 0x8b59, 5, push strict dword 0x5f9b7c ; VA=005F9B6E
c3_at 0x8b5e, 1, push eax ; VA=005F9B73
c3_at 0x8b5f, 2, push strict byte 0 ; VA=005F9B74
c3_at 0x8b61, 5, call near 0x408c6c ; VA=005F9B76
c3_at 0x8b66, 1, ret ; VA=005F9B7B
opaque 0x8b67, 0x1f8f7c, 0xc
c3_at 0x8b73, 2, db 0x22,0xc2 ; VA=005F9B88 OPAQUE-INSTRUCTION: NASM selects another encoding; original bytes retained explicitly
c3_at 0x8b75, 2, cmp al, strict byte 1 ; VA=005F9B8A
c3_at 0x8b77, 2, c3rr 0x1b, eax, eax ; sbb eax, eax ; VA=005F9B8C
c3_at 0x8b79, 1, inc eax ; VA=005F9B8E
c3_at 0x8b7a, 1, ret ; VA=005F9B8F
c3_at 0x8b7b, 2, or byte [eax], dl ; VA=005F9B90
c3_at 0x8b7d, 1, ret ; VA=005F9B92
opaque 0x8b7e, 0x1f8f93, 0x1
c3_at 0x8b7f, 1, push ebp ; VA=005F9B94
c3_at 0x8b80, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F9B95
c3_at 0x8b82, 3, add esp, strict byte -0x1c ; VA=005F9B97
c3_at 0x8b85, 2, push strict byte 0 ; VA=005F9B9A
c3_at 0x8b87, 1, push ecx ; VA=005F9B9C
c3_at 0x8b88, 1, push edx ; VA=005F9B9D
c3_at 0x8b89, 1, push eax ; VA=005F9B9E
c3_at 0x8b8a, 5, call near 0x408ef4 ; VA=005F9B9F
c3_at 0x8b8f, 3, mov eax, dword [byte ebp + 8] ; VA=005F9BA4
c3_at 0x8b92, 4, cmp byte [byte eax - 1], strict byte 0 ; VA=005F9BA7
c3_at 0x8b96, 2, je short 0x5f9bdc ; VA=005F9BAB
c3_at 0x8b98, 2, jmp short 0x5f9bc1 ; VA=005F9BAD
c3_at 0x8b9a, 3, lea eax, [byte ebp - 0x1c] ; VA=005F9BAF
c3_at 0x8b9d, 1, push eax ; VA=005F9BB2
c3_at 0x8b9e, 5, call near 0x408e84 ; VA=005F9BB3
c3_at 0x8ba3, 3, lea eax, [byte ebp - 0x1c] ; VA=005F9BB8
c3_at 0x8ba6, 1, push eax ; VA=005F9BBB
c3_at 0x8ba7, 5, call near 0x4088cc ; VA=005F9BBC
c3_at 0x8bac, 2, push strict byte 1 ; VA=005F9BC1
c3_at 0x8bae, 5, push strict dword 0x108 ; VA=005F9BC3
c3_at 0x8bb3, 5, push strict dword 0x100 ; VA=005F9BC8
c3_at 0x8bb8, 2, push strict byte 0 ; VA=005F9BCD
c3_at 0x8bba, 3, lea eax, [byte ebp - 0x1c] ; VA=005F9BCF
c3_at 0x8bbd, 1, push eax ; VA=005F9BD2
c3_at 0x8bbe, 5, call near 0x408c9c ; VA=005F9BD3
c3_at 0x8bc3, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005F9BD8
c3_at 0x8bc5, 2, jne short 0x5f9baf ; VA=005F9BDA
c3_at 0x8bc7, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005F9BDC
c3_at 0x8bc9, 1, pop ebp ; VA=005F9BDE
c3_at 0x8bca, 1, ret ; VA=005F9BDF
c3_at 0x8bcb, 1, push ebp ; VA=005F9BE0
c3_at 0x8bcc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F9BE1
c3_at 0x8bce, 6, add esp, strict dword 0xfffffefc ; VA=005F9BE3
c3_at 0x8bd4, 1, push ebx ; VA=005F9BE9
c3_at 0x8bd5, 1, push esi ; VA=005F9BEA
c3_at 0x8bd6, 3, mov byte [byte ebp - 1], cl ; VA=005F9BEB
c3_at 0x8bd9, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005F9BEE
c3_at 0x8bdb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F9BF0
c3_at 0x8bdd, 3, cmp bl, strict byte 0x90 ; VA=005F9BF2
c3_at 0x8be0, 2, jne short 0x5f9c34 ; VA=005F9BF5
c3_at 0x8be2, 5, push strict dword 0x90 ; VA=005F9BF7
c3_at 0x8be7, 5, call near 0x408a3c ; VA=005F9BFC
c3_at 0x8bec, 4, and ax, strict byte 1 ; VA=005F9C01
c3_at 0x8bf0, 2, cmp al, strict byte 1 ; VA=005F9C05
c3_at 0x8bf2, 2, c3rr 0x1b, ebx, ebx ; sbb ebx, ebx ; VA=005F9C07
c3_at 0x8bf4, 1, inc ebx ; VA=005F9C09
c3_at 0x8bf5, 6, lea eax, [dword ebp - 0x102] ; VA=005F9C0A
c3_at 0x8bfb, 5, call near 0x5a27d0 ; VA=005F9C10
c3_at 0x8c00, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=005F9C15
c3_at 0x8c02, 2, je short 0x5f9c1f ; VA=005F9C17
c3_at 0x8c04, 4, and byte [byte ebp - 0x72], strict byte 0xfe ; VA=005F9C19
c3_at 0x8c08, 2, jmp short 0x5f9c23 ; VA=005F9C1D
c3_at 0x8c0a, 4, or byte [byte ebp - 0x72], strict byte 1 ; VA=005F9C1F
c3_at 0x8c0e, 6, lea eax, [dword ebp - 0x102] ; VA=005F9C23
c3_at 0x8c14, 1, push eax ; VA=005F9C29
c3_at 0x8c15, 5, call near 0x408d8c ; VA=005F9C2A
c3_at 0x8c1a, 5, jmp near 0x5f9cba ; VA=005F9C2F
c3_at 0x8c1f, 2, push strict byte 0 ; VA=005F9C34
c3_at 0x8c21, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F9C36
c3_at 0x8c23, 2, c3rr 0x8a, al, bl ; mov al, bl ; VA=005F9C38
c3_at 0x8c25, 1, push eax ; VA=005F9C3A
c3_at 0x8c26, 5, call near 0x408c4c ; VA=005F9C3B
c3_at 0x8c2b, 2, and al, strict byte 0xff ; VA=005F9C40
c3_at 0x8c2d, 3, mov byte [byte ebp - 2], al ; VA=005F9C42
c3_at 0x8c30, 3, test si, si ; VA=005F9C45
c3_at 0x8c33, 2, jbe short 0x5f9cba ; VA=005F9C48
c3_at 0x8c35, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9C4A
c3_at 0x8c37, 5, and eax, strict dword 0xff ; VA=005F9C4C
c3_at 0x8c3c, 7, bt dword [dword 0x8fa298], eax ; VA=005F9C51
c3_at 0x8c43, 2, jae short 0x5f9c8a ; VA=005F9C58
c3_at 0x8c45, 3, mov eax, dword [byte ebp + 8] ; VA=005F9C5A
c3_at 0x8c48, 1, push eax ; VA=005F9C5D
c3_at 0x8c49, 5, mov ecx, strict dword 1 ; VA=005F9C5E
c3_at 0x8c4e, 3, mov dl, byte [byte ebp - 2] ; VA=005F9C63
c3_at 0x8c51, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9C66
c3_at 0x8c53, 5, call near 0x5f9b94 ; VA=005F9C68
c3_at 0x8c58, 1, pop ecx ; VA=005F9C6D
c3_at 0x8c59, 4, cmp byte [byte ebp - 1], strict byte 0 ; VA=005F9C6E
c3_at 0x8c5d, 2, je short 0x5f9cb5 ; VA=005F9C72
c3_at 0x8c5f, 3, mov eax, dword [byte ebp + 8] ; VA=005F9C74
c3_at 0x8c62, 1, push eax ; VA=005F9C77
c3_at 0x8c63, 5, mov ecx, strict dword 3 ; VA=005F9C78
c3_at 0x8c68, 3, mov dl, byte [byte ebp - 2] ; VA=005F9C7D
c3_at 0x8c6b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9C80
c3_at 0x8c6d, 5, call near 0x5f9b94 ; VA=005F9C82
c3_at 0x8c72, 1, pop ecx ; VA=005F9C87
c3_at 0x8c73, 2, jmp short 0x5f9cb5 ; VA=005F9C88
c3_at 0x8c75, 3, mov eax, dword [byte ebp + 8] ; VA=005F9C8A
c3_at 0x8c78, 1, push eax ; VA=005F9C8D
c3_at 0x8c79, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F9C8E
c3_at 0x8c7b, 3, mov dl, byte [byte ebp - 2] ; VA=005F9C90
c3_at 0x8c7e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9C93
c3_at 0x8c80, 5, call near 0x5f9b94 ; VA=005F9C95
c3_at 0x8c85, 1, pop ecx ; VA=005F9C9A
c3_at 0x8c86, 4, cmp byte [byte ebp - 1], strict byte 0 ; VA=005F9C9B
c3_at 0x8c8a, 2, je short 0x5f9cb5 ; VA=005F9C9F
c3_at 0x8c8c, 3, mov eax, dword [byte ebp + 8] ; VA=005F9CA1
c3_at 0x8c8f, 1, push eax ; VA=005F9CA4
c3_at 0x8c90, 5, mov ecx, strict dword 2 ; VA=005F9CA5
c3_at 0x8c95, 3, mov dl, byte [byte ebp - 2] ; VA=005F9CAA
c3_at 0x8c98, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9CAD
c3_at 0x8c9a, 5, call near 0x5f9b94 ; VA=005F9CAF
c3_at 0x8c9f, 1, pop ecx ; VA=005F9CB4
c3_at 0x8ca0, 3, db 0x66,0xff,0xce ; VA=005F9CB5 OPAQUE-INSTRUCTION: NASM selects another encoding; original bytes retained explicitly
c3_at 0x8ca3, 2, jne short 0x5f9c4a ; VA=005F9CB8
c3_at 0x8ca5, 1, pop esi ; VA=005F9CBA
c3_at 0x8ca6, 1, pop ebx ; VA=005F9CBB
c3_at 0x8ca7, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005F9CBC
c3_at 0x8ca9, 1, pop ebp ; VA=005F9CBE
c3_at 0x8caa, 1, ret ; VA=005F9CBF
c3_at 0x8cab, 1, push ebp ; VA=005F9CC0
c3_at 0x8cac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F9CC1
c3_at 0x8cae, 1, push ebx ; VA=005F9CC3
c3_at 0x8caf, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005F9CC4
c3_at 0x8cb1, 2, push strict byte 0 ; VA=005F9CC6
c3_at 0x8cb3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F9CC8
c3_at 0x8cb5, 2, c3rr 0x8a, al, bl ; mov al, bl ; VA=005F9CCA
c3_at 0x8cb7, 1, push eax ; VA=005F9CCC
c3_at 0x8cb8, 5, call near 0x408c4c ; VA=005F9CCD
c3_at 0x8cbd, 2, and al, strict byte 0xff ; VA=005F9CD2
c3_at 0x8cbf, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005F9CD4
c3_at 0x8cc1, 6, and edx, strict dword 0xff ; VA=005F9CD6
c3_at 0x8cc7, 7, bt dword [dword 0x8fa298], edx ; VA=005F9CDC
c3_at 0x8cce, 2, jae short 0x5f9cf8 ; VA=005F9CE3
c3_at 0x8cd0, 3, mov edx, dword [byte ebp + 8] ; VA=005F9CE5
c3_at 0x8cd3, 1, push edx ; VA=005F9CE8
c3_at 0x8cd4, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F9CE9
c3_at 0x8cd6, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F9CEB
c3_at 0x8cd8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9CED
c3_at 0x8cda, 5, call near 0x5f9b94 ; VA=005F9CEF
c3_at 0x8cdf, 1, pop ecx ; VA=005F9CF4
c3_at 0x8ce0, 1, pop ebx ; VA=005F9CF5
c3_at 0x8ce1, 1, pop ebp ; VA=005F9CF6
c3_at 0x8ce2, 1, ret ; VA=005F9CF7
c3_at 0x8ce3, 3, mov edx, dword [byte ebp + 8] ; VA=005F9CF8
c3_at 0x8ce6, 1, push edx ; VA=005F9CFB
c3_at 0x8ce7, 5, mov ecx, strict dword 2 ; VA=005F9CFC
c3_at 0x8cec, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005F9D01
c3_at 0x8cee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9D03
c3_at 0x8cf0, 5, call near 0x5f9b94 ; VA=005F9D05
c3_at 0x8cf5, 1, pop ecx ; VA=005F9D0A
c3_at 0x8cf6, 1, pop ebx ; VA=005F9D0B
c3_at 0x8cf7, 1, pop ebp ; VA=005F9D0C
c3_at 0x8cf8, 1, ret ; VA=005F9D0D
opaque 0x8cf9, 0x1f910e, 0x2
c3_at 0x8cfb, 1, push ebp ; VA=005F9D10
c3_at 0x8cfc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F9D11
c3_at 0x8cfe, 1, push ecx ; VA=005F9D13
c3_at 0x8cff, 1, push ebx ; VA=005F9D14
c3_at 0x8d00, 1, push esi ; VA=005F9D15
c3_at 0x8d01, 1, push edi ; VA=005F9D16
c3_at 0x8d02, 3, mov byte [byte ebp - 1], cl ; VA=005F9D17
c3_at 0x8d05, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F9D1A
c3_at 0x8d07, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F9D1C
c3_at 0x8d09, 2, c3rr 0x8b, ebx, esi ; mov ebx, esi ; VA=005F9D1E
c3_at 0x8d0b, 4, shr bx, strict byte 8 ; VA=005F9D20
c3_at 0x8d0f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9D24
c3_at 0x8d11, 2, mov dl, strict byte 1 ; VA=005F9D26
c3_at 0x8d13, 5, call near 0x5f9b88 ; VA=005F9D28
c3_at 0x8d18, 2, c3rr 0x84, al, al ; test al, al ; VA=005F9D2D
c3_at 0x8d1a, 2, je short 0x5f9d43 ; VA=005F9D2F
c3_at 0x8d1c, 3, mov eax, dword [byte ebp + 8] ; VA=005F9D31
c3_at 0x8d1f, 1, push eax ; VA=005F9D34
c3_at 0x8d20, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F9D35
c3_at 0x8d22, 4, mov dx, strict word 1 ; VA=005F9D37
c3_at 0x8d26, 2, mov al, strict byte 0x10 ; VA=005F9D3B
c3_at 0x8d28, 5, call near 0x5f9be0 ; VA=005F9D3D
c3_at 0x8d2d, 1, pop ecx ; VA=005F9D42
c3_at 0x8d2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9D43
c3_at 0x8d30, 2, mov dl, strict byte 2 ; VA=005F9D45
c3_at 0x8d32, 5, call near 0x5f9b88 ; VA=005F9D47
c3_at 0x8d37, 2, c3rr 0x84, al, al ; test al, al ; VA=005F9D4C
c3_at 0x8d39, 2, je short 0x5f9d62 ; VA=005F9D4E
c3_at 0x8d3b, 3, mov eax, dword [byte ebp + 8] ; VA=005F9D50
c3_at 0x8d3e, 1, push eax ; VA=005F9D53
c3_at 0x8d3f, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F9D54
c3_at 0x8d41, 4, mov dx, strict word 1 ; VA=005F9D56
c3_at 0x8d45, 2, mov al, strict byte 0x11 ; VA=005F9D5A
c3_at 0x8d47, 5, call near 0x5f9be0 ; VA=005F9D5C
c3_at 0x8d4c, 1, pop ecx ; VA=005F9D61
c3_at 0x8d4d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9D62
c3_at 0x8d4f, 2, mov dl, strict byte 4 ; VA=005F9D64
c3_at 0x8d51, 5, call near 0x5f9b88 ; VA=005F9D66
c3_at 0x8d56, 2, c3rr 0x84, al, al ; test al, al ; VA=005F9D6B
c3_at 0x8d58, 2, je short 0x5f9d81 ; VA=005F9D6D
c3_at 0x8d5a, 3, mov eax, dword [byte ebp + 8] ; VA=005F9D6F
c3_at 0x8d5d, 1, push eax ; VA=005F9D72
c3_at 0x8d5e, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F9D73
c3_at 0x8d60, 4, mov dx, strict word 1 ; VA=005F9D75
c3_at 0x8d64, 2, mov al, strict byte 0x12 ; VA=005F9D79
c3_at 0x8d66, 5, call near 0x5f9be0 ; VA=005F9D7B
c3_at 0x8d6b, 1, pop ecx ; VA=005F9D80
c3_at 0x8d6c, 3, mov eax, dword [byte ebp + 8] ; VA=005F9D81
c3_at 0x8d6f, 1, push eax ; VA=005F9D84
c3_at 0x8d70, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F9D85
c3_at 0x8d72, 2, and al, strict byte 0xff ; VA=005F9D87
c3_at 0x8d74, 3, mov cl, byte [byte ebp - 1] ; VA=005F9D89
c3_at 0x8d77, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005F9D8C
c3_at 0x8d79, 5, call near 0x5f9be0 ; VA=005F9D8E
c3_at 0x8d7e, 1, pop ecx ; VA=005F9D93
c3_at 0x8d7f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9D94
c3_at 0x8d81, 2, mov dl, strict byte 1 ; VA=005F9D96
c3_at 0x8d83, 5, call near 0x5f9b88 ; VA=005F9D98
c3_at 0x8d88, 2, c3rr 0x84, al, al ; test al, al ; VA=005F9D9D
c3_at 0x8d8a, 2, je short 0x5f9dad ; VA=005F9D9F
c3_at 0x8d8c, 3, mov eax, dword [byte ebp + 8] ; VA=005F9DA1
c3_at 0x8d8f, 1, push eax ; VA=005F9DA4
c3_at 0x8d90, 2, mov al, strict byte 0x10 ; VA=005F9DA5
c3_at 0x8d92, 5, call near 0x5f9cc0 ; VA=005F9DA7
c3_at 0x8d97, 1, pop ecx ; VA=005F9DAC
c3_at 0x8d98, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9DAD
c3_at 0x8d9a, 2, mov dl, strict byte 2 ; VA=005F9DAF
c3_at 0x8d9c, 5, call near 0x5f9b88 ; VA=005F9DB1
c3_at 0x8da1, 2, c3rr 0x84, al, al ; test al, al ; VA=005F9DB6
c3_at 0x8da3, 2, je short 0x5f9dc6 ; VA=005F9DB8
c3_at 0x8da5, 3, mov eax, dword [byte ebp + 8] ; VA=005F9DBA
c3_at 0x8da8, 1, push eax ; VA=005F9DBD
c3_at 0x8da9, 2, mov al, strict byte 0x11 ; VA=005F9DBE
c3_at 0x8dab, 5, call near 0x5f9cc0 ; VA=005F9DC0
c3_at 0x8db0, 1, pop ecx ; VA=005F9DC5
c3_at 0x8db1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005F9DC6
c3_at 0x8db3, 2, mov dl, strict byte 4 ; VA=005F9DC8
c3_at 0x8db5, 5, call near 0x5f9b88 ; VA=005F9DCA
c3_at 0x8dba, 2, c3rr 0x84, al, al ; test al, al ; VA=005F9DCF
c3_at 0x8dbc, 2, je short 0x5f9ddf ; VA=005F9DD1
c3_at 0x8dbe, 3, mov eax, dword [byte ebp + 8] ; VA=005F9DD3
c3_at 0x8dc1, 1, push eax ; VA=005F9DD6
c3_at 0x8dc2, 2, mov al, strict byte 0x12 ; VA=005F9DD7
c3_at 0x8dc4, 5, call near 0x5f9cc0 ; VA=005F9DD9
c3_at 0x8dc9, 1, pop ecx ; VA=005F9DDE
c3_at 0x8dca, 1, pop edi ; VA=005F9DDF
c3_at 0x8dcb, 1, pop esi ; VA=005F9DE0
c3_at 0x8dcc, 1, pop ebx ; VA=005F9DE1
c3_at 0x8dcd, 1, pop ecx ; VA=005F9DE2
c3_at 0x8dce, 1, pop ebp ; VA=005F9DE3
c3_at 0x8dcf, 1, ret ; VA=005F9DE4
opaque 0x8dd0, 0x1f91e5, 0x3
c3_at 0x8dd3, 1, push ebp ; VA=005F9DE8
c3_at 0x8dd4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F9DE9
c3_at 0x8dd6, 6, add esp, strict dword 0xfffffefc ; VA=005F9DEB
c3_at 0x8ddc, 1, push ebx ; VA=005F9DF1
c3_at 0x8ddd, 1, push esi ; VA=005F9DF2
c3_at 0x8dde, 1, push edi ; VA=005F9DF3
c3_at 0x8ddf, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F9DF4
c3_at 0x8de1, 6, lea edi, [dword ebp - 0x104] ; VA=005F9DF6
c3_at 0x8de7, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F9DFC
c3_at 0x8de9, 2, mov cl, byte [esi] ; VA=005F9DFE
c3_at 0x8deb, 1, inc ecx ; VA=005F9E00
c3_at 0x8dec, 2, db 0xf3,0xa4 ; VA=005F9E01 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0x8dee, 4, mov si, strict word 0xffff ; VA=005F9E03
c3_at 0x8df2, 4, mov byte [byte ebp - 3], strict byte 1 ; VA=005F9E07
c3_at 0x8df6, 4, mov byte [byte ebp - 4], strict byte 0x29 ; VA=005F9E0B
c3_at 0x8dfa, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=005F9E0F
c3_at 0x8dfe, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005F9E13
c3_at 0x8e00, 3, mov bl, byte [byte ebp - 3] ; VA=005F9E15
c3_at 0x8e03, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F9E18
c3_at 0x8e05, 3, mov al, byte [byte ebp - 4] ; VA=005F9E1A
c3_at 0x8e08, 2, c3rr 0x03, ebx, eax ; add ebx, eax ; VA=005F9E1D
c3_at 0x8e0a, 2, shr ebx, 1 ; VA=005F9E1F
c3_at 0x8e0c, 3, cmp bl, byte [byte ebp - 3] ; VA=005F9E21
c3_at 0x8e0f, 2, je short 0x5f9e2f ; VA=005F9E24
c3_at 0x8e11, 3, cmp bl, byte [byte ebp - 4] ; VA=005F9E26
c3_at 0x8e14, 2, je short 0x5f9e2f ; VA=005F9E29
c3_at 0x8e16, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F9E2B
c3_at 0x8e18, 2, jmp short 0x5f9e31 ; VA=005F9E2D
c3_at 0x8e1a, 2, mov al, strict byte 1 ; VA=005F9E2F
c3_at 0x8e1c, 3, mov byte [byte ebp - 2], al ; VA=005F9E31
c3_at 0x8e1f, 6, lea eax, [dword ebp - 0x104] ; VA=005F9E34
c3_at 0x8e25, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F9E3A
c3_at 0x8e27, 2, c3rr 0x8a, dl, bl ; mov dl, bl ; VA=005F9E3C
c3_at 0x8e29, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005F9E3E
c3_at 0x8e2b, 3, shl edi, strict byte 8 ; VA=005F9E40
c3_at 0x8e2e, 2, c3rr 0x03, edi, edx ; add edi, edx ; VA=005F9E43
c3_at 0x8e30, 6, lea edx, [dword edi + 0x8f786b] ; VA=005F9E45
c3_at 0x8e36, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F9E4B
c3_at 0x8e38, 2, mov cl, byte [eax] ; VA=005F9E4D
c3_at 0x8e3a, 1, inc ecx ; VA=005F9E4F
c3_at 0x8e3b, 5, call near 0x40397c ; VA=005F9E50
c3_at 0x8e40, 2, jne short 0x5f9e64 ; VA=005F9E55
c3_at 0x8e42, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=005F9E57
c3_at 0x8e46, 7, movzx esi, byte [dword edi + 0x8f796b] ; VA=005F9E5B
c3_at 0x8e4d, 2, jmp short 0x5f9e9e ; VA=005F9E62
c3_at 0x8e4f, 6, lea eax, [dword ebp - 0x104] ; VA=005F9E64
c3_at 0x8e55, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005F9E6A
c3_at 0x8e57, 2, c3rr 0x8a, dl, bl ; mov dl, bl ; VA=005F9E6C
c3_at 0x8e59, 2, c3rr 0x8b, ecx, edx ; mov ecx, edx ; VA=005F9E6E
c3_at 0x8e5b, 3, shl edx, strict byte 8 ; VA=005F9E70
c3_at 0x8e5e, 2, c3rr 0x03, edx, ecx ; add edx, ecx ; VA=005F9E73
c3_at 0x8e60, 6, add edx, strict dword 0x8f786b ; VA=005F9E75
c3_at 0x8e66, 5, call near 0x4038f8 ; VA=005F9E7B
c3_at 0x8e6b, 2, jbe short 0x5f9e87 ; VA=005F9E80
c3_at 0x8e6d, 3, mov byte [byte ebp - 3], bl ; VA=005F9E82
c3_at 0x8e70, 2, jmp short 0x5f9e8a ; VA=005F9E85
c3_at 0x8e72, 3, mov byte [byte ebp - 4], bl ; VA=005F9E87
c3_at 0x8e75, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005F9E8A
c3_at 0x8e77, 3, mov bl, byte [byte ebp - 3] ; VA=005F9E8C
c3_at 0x8e7a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F9E8F
c3_at 0x8e7c, 3, mov al, byte [byte ebp - 4] ; VA=005F9E91
c3_at 0x8e7f, 2, c3rr 0x03, ebx, eax ; add ebx, eax ; VA=005F9E94
c3_at 0x8e81, 1, inc ebx ; VA=005F9E96
c3_at 0x8e82, 2, sar ebx, 1 ; VA=005F9E97
c3_at 0x8e84, 2, jns short 0x5f9e9e ; VA=005F9E99
c3_at 0x8e86, 3, adc ebx, strict byte 0 ; VA=005F9E9B
c3_at 0x8e89, 3, mov al, byte [byte ebp - 1] ; VA=005F9E9E
c3_at 0x8e8c, 3, or al, byte [byte ebp - 2] ; VA=005F9EA1
c3_at 0x8e8f, 6, je near 0x5f9e21 ; VA=005F9EA4
c3_at 0x8e95, 5, cmp si, strict word 0xffff ; VA=005F9EAA
c3_at 0x8e9a, 2, jne short 0x5f9ebb ; VA=005F9EAF
c3_at 0x8e9c, 5, mov eax, strict dword 0x5f9ec4 ; VA=005F9EB1
c3_at 0x8ea1, 5, call near 0x5f9b6c ; VA=005F9EB6
c3_at 0x8ea6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005F9EBB
c3_at 0x8ea8, 1, pop edi ; VA=005F9EBD
c3_at 0x8ea9, 1, pop esi ; VA=005F9EBE
c3_at 0x8eaa, 1, pop ebx ; VA=005F9EBF
c3_at 0x8eab, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005F9EC0
c3_at 0x8ead, 1, pop ebp ; VA=005F9EC2
c3_at 0x8eae, 1, ret ; VA=005F9EC3
opaque 0x8eaf, 0x1f92c4, 0x14
c3_at 0x8ec3, 1, push ebp ; VA=005F9ED8
c3_at 0x8ec4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F9ED9
c3_at 0x8ec6, 3, mov eax, dword [byte ebp + 8] ; VA=005F9EDB
c3_at 0x8ec9, 4, cmp byte [byte eax - 2], strict byte 0 ; VA=005F9EDE
c3_at 0x8ecd, 2, jne short 0x5f9f38 ; VA=005F9EE2
c3_at 0x8ecf, 3, mov eax, dword [byte ebp + 8] ; VA=005F9EE4
c3_at 0x8ed2, 4, cmp byte [byte eax - 3], strict byte 0 ; VA=005F9EE7
c3_at 0x8ed6, 2, je short 0x5f9ef9 ; VA=005F9EEB
c3_at 0x8ed8, 3, mov eax, dword [byte ebp + 8] ; VA=005F9EED
c3_at 0x8edb, 1, push eax ; VA=005F9EF0
c3_at 0x8edc, 2, mov al, strict byte 0x10 ; VA=005F9EF1
c3_at 0x8ede, 5, call near 0x5f9cc0 ; VA=005F9EF3
c3_at 0x8ee3, 1, pop ecx ; VA=005F9EF8
c3_at 0x8ee4, 3, mov eax, dword [byte ebp + 8] ; VA=005F9EF9
c3_at 0x8ee7, 4, cmp byte [byte eax - 4], strict byte 0 ; VA=005F9EFC
c3_at 0x8eeb, 2, je short 0x5f9f0e ; VA=005F9F00
c3_at 0x8eed, 3, mov eax, dword [byte ebp + 8] ; VA=005F9F02
c3_at 0x8ef0, 1, push eax ; VA=005F9F05
c3_at 0x8ef1, 2, mov al, strict byte 0x11 ; VA=005F9F06
c3_at 0x8ef3, 5, call near 0x5f9cc0 ; VA=005F9F08
c3_at 0x8ef8, 1, pop ecx ; VA=005F9F0D
c3_at 0x8ef9, 3, mov eax, dword [byte ebp + 8] ; VA=005F9F0E
c3_at 0x8efc, 4, cmp byte [byte eax - 5], strict byte 0 ; VA=005F9F11
c3_at 0x8f00, 2, je short 0x5f9f23 ; VA=005F9F15
c3_at 0x8f02, 3, mov eax, dword [byte ebp + 8] ; VA=005F9F17
c3_at 0x8f05, 1, push eax ; VA=005F9F1A
c3_at 0x8f06, 2, mov al, strict byte 0x12 ; VA=005F9F1B
c3_at 0x8f08, 5, call near 0x5f9cc0 ; VA=005F9F1D
c3_at 0x8f0d, 1, pop ecx ; VA=005F9F22
c3_at 0x8f0e, 3, mov eax, dword [byte ebp + 8] ; VA=005F9F23
c3_at 0x8f11, 4, mov byte [byte eax - 3], strict byte 0 ; VA=005F9F26
c3_at 0x8f15, 3, mov eax, dword [byte ebp + 8] ; VA=005F9F2A
c3_at 0x8f18, 4, mov byte [byte eax - 4], strict byte 0 ; VA=005F9F2D
c3_at 0x8f1c, 3, mov eax, dword [byte ebp + 8] ; VA=005F9F31
c3_at 0x8f1f, 4, mov byte [byte eax - 5], strict byte 0 ; VA=005F9F34
c3_at 0x8f23, 1, pop ebp ; VA=005F9F38
c3_at 0x8f24, 1, ret ; VA=005F9F39
opaque 0x8f25, 0x1f933a, 0x2
c3_at 0x8f27, 1, push ebp ; VA=005F9F3C
c3_at 0x8f28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005F9F3D
c3_at 0x8f2a, 3, add esp, strict byte -0x48 ; VA=005F9F3F
c3_at 0x8f2d, 1, push ebx ; VA=005F9F42
c3_at 0x8f2e, 1, push esi ; VA=005F9F43
c3_at 0x8f2f, 1, push edi ; VA=005F9F44
c3_at 0x8f30, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F9F45
c3_at 0x8f32, 3, mov dword [byte ebp - 0x30], ecx ; VA=005F9F47
c3_at 0x8f35, 3, mov byte [byte ebp - 1], dl ; VA=005F9F4A
c3_at 0x8f38, 3, mov dword [byte ebp - 0xc], eax ; VA=005F9F4D
c3_at 0x8f3b, 3, mov eax, dword [byte ebp - 0xc] ; VA=005F9F50
c3_at 0x8f3e, 5, call near 0x4058b0 ; VA=005F9F53
c3_at 0x8f43, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F9F58
c3_at 0x8f45, 1, push ebp ; VA=005F9F5A
c3_at 0x8f46, 5, push strict dword 0x5fa234 ; VA=005F9F5B
c3_at 0x8f4b, 3, push dword fs:[eax] ; VA=005F9F60
c3_at 0x8f4e, 3, mov dword fs:[eax], esp ; VA=005F9F63
c3_at 0x8f51, 4, mov byte [byte ebp - 0xd], strict byte 0 ; VA=005F9F66
c3_at 0x8f55, 4, mov byte [byte ebp - 2], strict byte 0 ; VA=005F9F6A
c3_at 0x8f59, 4, mov byte [byte ebp - 3], strict byte 0 ; VA=005F9F6E
c3_at 0x8f5d, 4, mov byte [byte ebp - 4], strict byte 0 ; VA=005F9F72
c3_at 0x8f61, 4, mov byte [byte ebp - 5], strict byte 0 ; VA=005F9F76
c3_at 0x8f65, 5, mov edi, strict dword 1 ; VA=005F9F7A
c3_at 0x8f6a, 3, mov eax, dword [byte ebp - 0xc] ; VA=005F9F7F
c3_at 0x8f6d, 5, call near 0x4056c0 ; VA=005F9F82
c3_at 0x8f72, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005F9F87
c3_at 0x8f74, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005F9F89
c3_at 0x8f76, 6, je near 0x5fa216 ; VA=005F9F8B
c3_at 0x8f7c, 2, c3rr 0x3b, esi, edi ; cmp esi, edi ; VA=005F9F91
c3_at 0x8f7e, 6, jl near 0x5fa20b ; VA=005F9F93
c3_at 0x8f84, 3, mov eax, dword [byte ebp - 0xc] ; VA=005F9F99
c3_at 0x8f87, 4, mov bl, byte [byte eax + edi - 1] ; VA=005F9F9C
c3_at 0x8f8b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005F9FA0
c3_at 0x8f8d, 2, c3rr 0x8a, al, bl ; mov al, bl ; VA=005F9FA2
c3_at 0x8f8f, 3, cmp eax, strict byte 0x2b ; VA=005F9FA4
c3_at 0x8f92, 2, jg short 0x5f9fbd ; VA=005F9FA7
c3_at 0x8f94, 2, je short 0x5fa009 ; VA=005F9FA9
c3_at 0x8f96, 3, sub eax, strict byte 0x25 ; VA=005F9FAB
c3_at 0x8f99, 2, je short 0x5f9ff0 ; VA=005F9FAE
c3_at 0x8f9b, 3, sub eax, strict byte 3 ; VA=005F9FB0
c3_at 0x8f9e, 2, je short 0x5f9fd5 ; VA=005F9FB3
c3_at 0x8fa0, 1, dec eax ; VA=005F9FB5
c3_at 0x8fa1, 2, je short 0x5f9fdf ; VA=005F9FB6
c3_at 0x8fa3, 5, jmp near 0x5fa1cc ; VA=005F9FB8
c3_at 0x8fa8, 3, sub eax, strict byte 0x5e ; VA=005F9FBD
c3_at 0x8fab, 2, je short 0x5fa022 ; VA=005F9FC0
c3_at 0x8fad, 3, sub eax, strict byte 0x1d ; VA=005F9FC2
c3_at 0x8fb0, 2, je short 0x5fa03b ; VA=005F9FC5
c3_at 0x8fb2, 3, sub eax, strict byte 3 ; VA=005F9FC7
c3_at 0x8fb5, 6, je near 0x5fa1b3 ; VA=005F9FCA
c3_at 0x8fbb, 5, jmp near 0x5fa1cc ; VA=005F9FD0
c3_at 0x8fc0, 4, mov byte [byte ebp - 2], strict byte 1 ; VA=005F9FD5
c3_at 0x8fc4, 1, inc edi ; VA=005F9FD9
c3_at 0x8fc5, 5, jmp near 0x5fa203 ; VA=005F9FDA
c3_at 0x8fca, 4, mov byte [byte ebp - 2], strict byte 0 ; VA=005F9FDF
c3_at 0x8fce, 1, push ebp ; VA=005F9FE3
c3_at 0x8fcf, 5, call near 0x5f9ed8 ; VA=005F9FE4
c3_at 0x8fd4, 1, pop ecx ; VA=005F9FE9
c3_at 0x8fd5, 1, inc edi ; VA=005F9FEA
c3_at 0x8fd6, 5, jmp near 0x5fa203 ; VA=005F9FEB
c3_at 0x8fdb, 4, mov byte [byte ebp - 5], strict byte 1 ; VA=005F9FF0
c3_at 0x8fdf, 1, push ebp ; VA=005F9FF4
c3_at 0x8fe0, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005F9FF5
c3_at 0x8fe2, 4, mov dx, strict word 1 ; VA=005F9FF7
c3_at 0x8fe6, 2, mov al, strict byte 0x12 ; VA=005F9FFB
c3_at 0x8fe8, 5, call near 0x5f9be0 ; VA=005F9FFD
c3_at 0x8fed, 1, pop ecx ; VA=005FA002
c3_at 0x8fee, 1, inc edi ; VA=005FA003
c3_at 0x8fef, 5, jmp near 0x5fa203 ; VA=005FA004
c3_at 0x8ff4, 4, mov byte [byte ebp - 3], strict byte 1 ; VA=005FA009
c3_at 0x8ff8, 1, push ebp ; VA=005FA00D
c3_at 0x8ff9, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005FA00E
c3_at 0x8ffb, 4, mov dx, strict word 1 ; VA=005FA010
c3_at 0x8fff, 2, mov al, strict byte 0x10 ; VA=005FA014
c3_at 0x9001, 5, call near 0x5f9be0 ; VA=005FA016
c3_at 0x9006, 1, pop ecx ; VA=005FA01B
c3_at 0x9007, 1, inc edi ; VA=005FA01C
c3_at 0x9008, 5, jmp near 0x5fa203 ; VA=005FA01D
c3_at 0x900d, 4, mov byte [byte ebp - 4], strict byte 1 ; VA=005FA022
c3_at 0x9011, 1, push ebp ; VA=005FA026
c3_at 0x9012, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005FA027
c3_at 0x9014, 4, mov dx, strict word 1 ; VA=005FA029
c3_at 0x9018, 2, mov al, strict byte 0x11 ; VA=005FA02D
c3_at 0x901a, 5, call near 0x5f9be0 ; VA=005FA02F
c3_at 0x901f, 1, pop ecx ; VA=005FA034
c3_at 0x9020, 1, inc edi ; VA=005FA035
c3_at 0x9021, 5, jmp near 0x5fa203 ; VA=005FA036
c3_at 0x9026, 6, mov word [byte ebp - 0x10], strict word 1 ; VA=005FA03B
c3_at 0x902c, 3, mov eax, dword [byte ebp - 0xc] ; VA=005FA041
c3_at 0x902f, 4, cmp byte [eax + edi], strict byte 0x7b ; VA=005FA044
c3_at 0x9033, 2, jne short 0x5fa07a ; VA=005FA048
c3_at 0x9035, 6, mov word [byte ebp - 8], strict word 0xdb ; VA=005FA04A
c3_at 0x903b, 3, lea eax, [byte ebp - 7] ; VA=005FA050
c3_at 0x903e, 2, mov dl, strict byte 1 ; VA=005FA053
c3_at 0x9040, 5, call near 0x5f9b90 ; VA=005FA055
c3_at 0x9045, 1, push ebp ; VA=005FA05A
c3_at 0x9046, 2, mov cl, strict byte 1 ; VA=005FA05B
c3_at 0x9048, 4, mov dx, strict word 1 ; VA=005FA05D
c3_at 0x904c, 4, mov ax, word [byte ebp - 8] ; VA=005FA061
c3_at 0x9050, 5, call near 0x5f9d10 ; VA=005FA065
c3_at 0x9055, 1, pop ecx ; VA=005FA06A
c3_at 0x9056, 1, push ebp ; VA=005FA06B
c3_at 0x9057, 5, call near 0x5f9ed8 ; VA=005FA06C
c3_at 0x905c, 1, pop ecx ; VA=005FA071
c3_at 0x905d, 3, add edi, strict byte 3 ; VA=005FA072
c3_at 0x9060, 5, jmp near 0x5fa203 ; VA=005FA075
c3_at 0x9065, 4, mov byte [byte ebp - 0x25], strict byte 0 ; VA=005FA07A
c3_at 0x9069, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005FA07E
c3_at 0x906b, 2, c3rr 0x3b, esi, edi ; cmp esi, edi ; VA=005FA080
c3_at 0x906d, 2, jl short 0x5fa0bc ; VA=005FA082
c3_at 0x906f, 1, inc edi ; VA=005FA084
c3_at 0x9070, 3, mov eax, dword [byte ebp - 0xc] ; VA=005FA085
c3_at 0x9073, 5, cmp byte [byte eax + edi - 1], strict byte 0x7d ; VA=005FA088
c3_at 0x9078, 2, jne short 0x5fa094 ; VA=005FA08D
c3_at 0x907a, 2, mov bl, strict byte 1 ; VA=005FA08F
c3_at 0x907c, 1, inc edi ; VA=005FA091
c3_at 0x907d, 2, jmp short 0x5fa0bc ; VA=005FA092
c3_at 0x907f, 3, mov eax, dword [byte ebp - 0xc] ; VA=005FA094
c3_at 0x9082, 4, mov al, byte [byte eax + edi - 1] ; VA=005FA097
c3_at 0x9086, 5, call near 0x4033e0 ; VA=005FA09B
c3_at 0x908b, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA0A0
c3_at 0x908d, 3, lea eax, [byte ebp - 0x2c] ; VA=005FA0A2
c3_at 0x9090, 3, mov byte [byte eax + 1], dl ; VA=005FA0A5
c3_at 0x9093, 3, mov byte [eax], strict byte 1 ; VA=005FA0A8
c3_at 0x9096, 3, lea edx, [byte ebp - 0x2c] ; VA=005FA0AB
c3_at 0x9099, 3, lea eax, [byte ebp - 0x25] ; VA=005FA0AE
c3_at 0x909c, 2, mov cl, strict byte 0x14 ; VA=005FA0B1
c3_at 0x909e, 5, call near 0x4038a0 ; VA=005FA0B3
c3_at 0x90a3, 2, c3rr 0x3b, esi, edi ; cmp esi, edi ; VA=005FA0B8
c3_at 0x90a5, 2, jge short 0x5fa084 ; VA=005FA0BA
c3_at 0x90a7, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=005FA0BC
c3_at 0x90a9, 2, jne short 0x5fa0cf ; VA=005FA0BE
c3_at 0x90ab, 5, mov eax, strict dword 0x5fa248 ; VA=005FA0C0
c3_at 0x90b0, 5, call near 0x5f9b6c ; VA=005FA0C5
c3_at 0x90b5, 5, jmp near 0x5fa216 ; VA=005FA0CA
c3_at 0x90ba, 3, mov eax, dword [byte ebp - 0xc] ; VA=005FA0CF
c3_at 0x90bd, 5, cmp byte [byte eax + edi - 1], strict byte 0x7d ; VA=005FA0D2
c3_at 0x90c2, 2, jne short 0x5fa107 ; VA=005FA0D7
c3_at 0x90c4, 6, mov word [byte ebp - 8], strict word 0xdd ; VA=005FA0D9
c3_at 0x90ca, 3, lea eax, [byte ebp - 7] ; VA=005FA0DF
c3_at 0x90cd, 2, mov dl, strict byte 1 ; VA=005FA0E2
c3_at 0x90cf, 5, call near 0x5f9b90 ; VA=005FA0E4
c3_at 0x90d4, 1, push ebp ; VA=005FA0E9
c3_at 0x90d5, 2, mov cl, strict byte 1 ; VA=005FA0EA
c3_at 0x90d7, 4, mov dx, strict word 1 ; VA=005FA0EC
c3_at 0x90db, 4, mov ax, word [byte ebp - 8] ; VA=005FA0F0
c3_at 0x90df, 5, call near 0x5f9d10 ; VA=005FA0F4
c3_at 0x90e4, 1, pop ecx ; VA=005FA0F9
c3_at 0x90e5, 1, push ebp ; VA=005FA0FA
c3_at 0x90e6, 5, call near 0x5f9ed8 ; VA=005FA0FB
c3_at 0x90eb, 1, pop ecx ; VA=005FA100
c3_at 0x90ec, 1, inc edi ; VA=005FA101
c3_at 0x90ed, 5, jmp near 0x5fa203 ; VA=005FA102
c3_at 0x90f2, 3, lea edx, [byte ebp - 0x25] ; VA=005FA107
c3_at 0x90f5, 5, mov eax, strict dword 0x5fa254 ; VA=005FA10A
c3_at 0x90fa, 5, call near 0x403374 ; VA=005FA10F
c3_at 0x90ff, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FA114
c3_at 0x9101, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=005FA116
c3_at 0x9103, 2, je short 0x5fa170 ; VA=005FA118
c3_at 0x9105, 3, lea eax, [byte ebp - 0x48] ; VA=005FA11A
c3_at 0x9108, 1, push eax ; VA=005FA11D
c3_at 0x9109, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005FA11E
c3_at 0x910b, 3, mov cl, byte [byte ebp - 0x25] ; VA=005FA120
c3_at 0x910e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FA123
c3_at 0x9110, 2, c3rr 0x8a, al, bl ; mov al, bl ; VA=005FA125
c3_at 0x9112, 2, c3rr 0x2b, ecx, eax ; sub ecx, eax ; VA=005FA127
c3_at 0x9114, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FA129
c3_at 0x9116, 2, c3rr 0x8a, dl, bl ; mov dl, bl ; VA=005FA12B
c3_at 0x9118, 1, inc edx ; VA=005FA12D
c3_at 0x9119, 3, lea eax, [byte ebp - 0x25] ; VA=005FA12E
c3_at 0x911c, 5, call near 0x4030a0 ; VA=005FA131
c3_at 0x9121, 3, lea edx, [byte ebp - 0x48] ; VA=005FA136
c3_at 0x9124, 3, lea eax, [byte ebp - 0x30] ; VA=005FA139
c3_at 0x9127, 5, call near 0x405664 ; VA=005FA13C
c3_at 0x912c, 3, mov eax, dword [byte ebp - 0x30] ; VA=005FA141
c3_at 0x912f, 5, call near 0x40c978 ; VA=005FA144
c3_at 0x9134, 4, mov word [byte ebp - 0x10], ax ; VA=005FA149
c3_at 0x9138, 3, lea eax, [byte ebp - 0x48] ; VA=005FA14D
c3_at 0x913b, 1, push eax ; VA=005FA150
c3_at 0x913c, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005FA151
c3_at 0x913e, 2, c3rr 0x8a, cl, bl ; mov cl, bl ; VA=005FA153
c3_at 0x9140, 1, dec ecx ; VA=005FA155
c3_at 0x9141, 5, mov edx, strict dword 1 ; VA=005FA156
c3_at 0x9146, 3, lea eax, [byte ebp - 0x25] ; VA=005FA15B
c3_at 0x9149, 5, call near 0x4030a0 ; VA=005FA15E
c3_at 0x914e, 3, lea edx, [byte ebp - 0x48] ; VA=005FA163
c3_at 0x9151, 3, lea eax, [byte ebp - 0x25] ; VA=005FA166
c3_at 0x9154, 2, mov cl, strict byte 0x14 ; VA=005FA169
c3_at 0x9156, 5, call near 0x4038dc ; VA=005FA16B
c3_at 0x915b, 4, cmp byte [byte ebp - 0x25], strict byte 1 ; VA=005FA170
c3_at 0x915f, 2, jne short 0x5fa185 ; VA=005FA174
c3_at 0x9161, 3, mov al, byte [byte ebp - 0x24] ; VA=005FA176
c3_at 0x9164, 1, push eax ; VA=005FA179
c3_at 0x9165, 5, call near 0x408ec4 ; VA=005FA17A
c3_at 0x916a, 4, mov word [byte ebp - 8], ax ; VA=005FA17F
c3_at 0x916e, 2, jmp short 0x5fa191 ; VA=005FA183
c3_at 0x9170, 3, lea eax, [byte ebp - 0x25] ; VA=005FA185
c3_at 0x9173, 5, call near 0x5f9de8 ; VA=005FA188
c3_at 0x9178, 4, mov word [byte ebp - 8], ax ; VA=005FA18D
c3_at 0x917c, 6, cmp word [byte ebp - 8], strict word 0xffff ; VA=005FA191
c3_at 0x9182, 2, je short 0x5fa203 ; VA=005FA197
c3_at 0x9184, 1, push ebp ; VA=005FA199
c3_at 0x9185, 2, mov cl, strict byte 1 ; VA=005FA19A
c3_at 0x9187, 4, mov dx, word [byte ebp - 0x10] ; VA=005FA19C
c3_at 0x918b, 4, mov ax, word [byte ebp - 8] ; VA=005FA1A0
c3_at 0x918f, 5, call near 0x5f9d10 ; VA=005FA1A4
c3_at 0x9194, 1, pop ecx ; VA=005FA1A9
c3_at 0x9195, 1, push ebp ; VA=005FA1AA
c3_at 0x9196, 5, call near 0x5f9ed8 ; VA=005FA1AB
c3_at 0x919b, 1, pop ecx ; VA=005FA1B0
c3_at 0x919c, 2, jmp short 0x5fa203 ; VA=005FA1B1
c3_at 0x919e, 1, push ebp ; VA=005FA1B3
c3_at 0x919f, 2, mov cl, strict byte 1 ; VA=005FA1B4
c3_at 0x91a1, 4, mov dx, strict word 1 ; VA=005FA1B6
c3_at 0x91a5, 2, mov al, strict byte 0xd ; VA=005FA1BA
c3_at 0x91a7, 5, call near 0x5f9be0 ; VA=005FA1BC
c3_at 0x91ac, 1, pop ecx ; VA=005FA1C1
c3_at 0x91ad, 1, push ebp ; VA=005FA1C2
c3_at 0x91ae, 5, call near 0x5f9ed8 ; VA=005FA1C3
c3_at 0x91b3, 1, pop ecx ; VA=005FA1C8
c3_at 0x91b4, 1, inc edi ; VA=005FA1C9
c3_at 0x91b5, 2, jmp short 0x5fa203 ; VA=005FA1CA
c3_at 0x91b7, 1, push ebx ; VA=005FA1CC
c3_at 0x91b8, 5, call near 0x408ec4 ; VA=005FA1CD
c3_at 0x91bd, 4, mov word [byte ebp - 8], ax ; VA=005FA1D2
c3_at 0x91c1, 6, cmp word [byte ebp - 8], strict word 0xffff ; VA=005FA1D6
c3_at 0x91c7, 2, je short 0x5fa1f8 ; VA=005FA1DC
c3_at 0x91c9, 1, push ebp ; VA=005FA1DE
c3_at 0x91ca, 2, mov cl, strict byte 1 ; VA=005FA1DF
c3_at 0x91cc, 4, mov dx, strict word 1 ; VA=005FA1E1
c3_at 0x91d0, 4, mov ax, word [byte ebp - 8] ; VA=005FA1E5
c3_at 0x91d4, 5, call near 0x5f9d10 ; VA=005FA1E9
c3_at 0x91d9, 1, pop ecx ; VA=005FA1EE
c3_at 0x91da, 1, push ebp ; VA=005FA1EF
c3_at 0x91db, 5, call near 0x5f9ed8 ; VA=005FA1F0
c3_at 0x91e0, 1, pop ecx ; VA=005FA1F5
c3_at 0x91e1, 2, jmp short 0x5fa202 ; VA=005FA1F6
c3_at 0x91e3, 5, mov eax, strict dword 0x5fa258 ; VA=005FA1F8
c3_at 0x91e8, 5, call near 0x5f9b6c ; VA=005FA1FD
c3_at 0x91ed, 1, inc edi ; VA=005FA202
c3_at 0x91ee, 2, c3rr 0x3b, esi, edi ; cmp esi, edi ; VA=005FA203
c3_at 0x91f0, 6, jge near 0x5f9f99 ; VA=005FA205
c3_at 0x91f6, 4, mov byte [byte ebp - 0xd], strict byte 1 ; VA=005FA20B
c3_at 0x91fa, 1, push ebp ; VA=005FA20F
c3_at 0x91fb, 5, call near 0x5f9ed8 ; VA=005FA210
c3_at 0x9200, 1, pop ecx ; VA=005FA215
c3_at 0x9201, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FA216
c3_at 0x9203, 1, pop edx ; VA=005FA218
c3_at 0x9204, 1, pop ecx ; VA=005FA219
c3_at 0x9205, 1, pop ecx ; VA=005FA21A
c3_at 0x9206, 3, mov dword fs:[eax], edx ; VA=005FA21B
c3_at 0x9209, 5, push strict dword 0x5fa23b ; VA=005FA21E
c3_at 0x920e, 3, lea eax, [byte ebp - 0x30] ; VA=005FA223
c3_at 0x9211, 5, call near 0x405400 ; VA=005FA226
c3_at 0x9216, 3, lea eax, [byte ebp - 0xc] ; VA=005FA22B
c3_at 0x9219, 5, call near 0x405400 ; VA=005FA22E
c3_at 0x921e, 1, ret ; VA=005FA233
opaque 0x921f, 0x1f9634, 0x1b4
c3_at 0x93d3, 1, push ebp ; VA=005FA3E8
c3_at 0x93d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FA3E9
c3_at 0x93d6, 1, push ecx ; VA=005FA3EB
c3_at 0x93d7, 1, push ebx ; VA=005FA3EC
c3_at 0x93d8, 1, push esi ; VA=005FA3ED
c3_at 0x93d9, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=005FA3EE
c3_at 0x93db, 2, je short 0x5fa3fa ; VA=005FA3F0
c3_at 0x93dd, 3, add esp, strict byte -0x10 ; VA=005FA3F2
c3_at 0x93e0, 5, call near 0x4048ec ; VA=005FA3F5
c3_at 0x93e5, 3, mov byte [byte ebp - 1], dl ; VA=005FA3FA
c3_at 0x93e8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FA3FD
c3_at 0x93ea, 3, mov eax, dword [byte ebp + 8] ; VA=005FA3FF
c3_at 0x93ed, 1, push eax ; VA=005FA402
c3_at 0x93ee, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FA403
c3_at 0x93f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA405
c3_at 0x93f2, 5, call near 0x474fc8 ; VA=005FA407
c3_at 0x93f7, 2, mov dl, strict byte 1 ; VA=005FA40C
c3_at 0x93f9, 5, mov eax, dword [dword 0x89d1dc] ; VA=005FA40E
c3_at 0x93fe, 5, call near 0x89dd0c ; VA=005FA413
c3_at 0x9403, 6, mov dword [dword ebx + 0x304], eax ; VA=005FA418
c3_at 0x9409, 2, mov dl, strict byte 4 ; VA=005FA41E
c3_at 0x940b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA420
c3_at 0x940d, 5, call near 0x4765d8 ; VA=005FA422
c3_at 0x9412, 5, mov edx, strict dword 0x28 ; VA=005FA427
c3_at 0x9417, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA42C
c3_at 0x9419, 5, call near 0x475c28 ; VA=005FA42E
c3_at 0x941e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FA433
c3_at 0x9420, 6, mov dword [dword ebx + 0x2f8], eax ; VA=005FA435
c3_at 0x9426, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=005FA43B
c3_at 0x9428, 2, mov dl, strict byte 1 ; VA=005FA43D
c3_at 0x942a, 5, mov eax, dword [dword 0x4650d4] ; VA=005FA43F
c3_at 0x942f, 5, call near 0x46baa4 ; VA=005FA444
c3_at 0x9434, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005FA449
c3_at 0x9436, 6, mov dword [dword ebx + 0x2fc], esi ; VA=005FA44B
c3_at 0x943c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA451
c3_at 0x943e, 5, call near 0x492324 ; VA=005FA453
c3_at 0x9443, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA458
c3_at 0x9445, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA45A
c3_at 0x9447, 5, call near 0x48fa58 ; VA=005FA45C
c3_at 0x944c, 6, mov eax, dword [dword ebx + 0x2fc] ; VA=005FA461
c3_at 0x9452, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FA467
c3_at 0x9454, 2, mov ecx, dword [eax] ; VA=005FA469
c3_at 0x9456, 3, call dword [byte ecx + 0x68] ; VA=005FA46B
c3_at 0x9459, 6, mov eax, dword [dword ebx + 0x2fc] ; VA=005FA46E
c3_at 0x945f, 5, mov edx, strict dword 0x5fa580 ; VA=005FA474
c3_at 0x9464, 5, call near 0x48bb64 ; VA=005FA479
c3_at 0x9469, 6, mov eax, dword [dword ebx + 0x2fc] ; VA=005FA47E
c3_at 0x946f, 5, mov edx, strict dword 0x35 ; VA=005FA484
c3_at 0x9474, 5, call near 0x48b27c ; VA=005FA489
c3_at 0x9479, 6, mov eax, dword [dword ebx + 0x2fc] ; VA=005FA48E
c3_at 0x947f, 5, mov edx, strict dword 7 ; VA=005FA494
c3_at 0x9484, 5, call near 0x48b2a0 ; VA=005FA499
c3_at 0x9489, 6, mov eax, dword [dword ebx + 0x2fc] ; VA=005FA49E
c3_at 0x948f, 2, mov dl, strict byte 1 ; VA=005FA4A4
c3_at 0x9491, 5, call near 0x46bb84 ; VA=005FA4A6
c3_at 0x9496, 6, mov eax, dword [dword ebx + 0x2fc] ; VA=005FA4AB
c3_at 0x949c, 10, mov dword [dword eax + 0x214], strict dword 1 ; VA=005FA4B1
c3_at 0x94a6, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=005FA4BB
c3_at 0x94a8, 2, mov dl, strict byte 1 ; VA=005FA4BD
c3_at 0x94aa, 5, mov eax, dword [dword 0x4650d4] ; VA=005FA4BF
c3_at 0x94af, 5, call near 0x46baa4 ; VA=005FA4C4
c3_at 0x94b4, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005FA4C9
c3_at 0x94b6, 6, mov dword [dword ebx + 0x300], esi ; VA=005FA4CB
c3_at 0x94bc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA4D1
c3_at 0x94be, 5, call near 0x492324 ; VA=005FA4D3
c3_at 0x94c3, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA4D8
c3_at 0x94c5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA4DA
c3_at 0x94c7, 5, call near 0x48fa58 ; VA=005FA4DC
c3_at 0x94cc, 6, mov eax, dword [dword ebx + 0x300] ; VA=005FA4E1
c3_at 0x94d2, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FA4E7
c3_at 0x94d4, 2, mov ecx, dword [eax] ; VA=005FA4E9
c3_at 0x94d6, 3, call dword [byte ecx + 0x68] ; VA=005FA4EB
c3_at 0x94d9, 6, mov eax, dword [dword ebx + 0x300] ; VA=005FA4EE
c3_at 0x94df, 5, mov edx, strict dword 0x5fa58c ; VA=005FA4F4
c3_at 0x94e4, 5, call near 0x48bb64 ; VA=005FA4F9
c3_at 0x94e9, 6, mov eax, dword [dword ebx + 0x300] ; VA=005FA4FE
c3_at 0x94ef, 5, mov edx, strict dword 0xbb ; VA=005FA504
c3_at 0x94f4, 5, call near 0x48b27c ; VA=005FA509
c3_at 0x94f9, 6, mov eax, dword [dword ebx + 0x300] ; VA=005FA50E
c3_at 0x94ff, 5, mov edx, strict dword 7 ; VA=005FA514
c3_at 0x9504, 5, call near 0x48b2a0 ; VA=005FA519
c3_at 0x9509, 6, mov eax, dword [dword ebx + 0x300] ; VA=005FA51E
c3_at 0x950f, 6, mov dl, byte [dword 0x5fa594] ; VA=005FA524
c3_at 0x9515, 5, call near 0x48ae60 ; VA=005FA52A
c3_at 0x951a, 6, mov eax, dword [dword ebx + 0x300] ; VA=005FA52F
c3_at 0x9520, 7, mov byte [dword eax + 0x211], strict byte 1 ; VA=005FA535
c3_at 0x9527, 10, mov dword [dword eax + 0x214], strict dword 2 ; VA=005FA53C
c3_at 0x9531, 2, mov dl, strict byte 6 ; VA=005FA546
c3_at 0x9533, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA548
c3_at 0x9535, 5, call near 0x476c38 ; VA=005FA54A
c3_at 0x953a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FA54F
c3_at 0x953c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA551
c3_at 0x953e, 5, call near 0x475c58 ; VA=005FA553
c3_at 0x9543, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA558
c3_at 0x9545, 4, cmp byte [byte ebp - 1], strict byte 0 ; VA=005FA55A
c3_at 0x9549, 2, je short 0x5fa56f ; VA=005FA55E
c3_at 0x954b, 5, call near 0x404944 ; VA=005FA560
c3_at 0x9550, 7, pop dword fs:[dword 0] ; VA=005FA565
c3_at 0x9557, 3, add esp, strict byte 0xc ; VA=005FA56C
c3_at 0x955a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA56F
c3_at 0x955c, 1, pop esi ; VA=005FA571
c3_at 0x955d, 1, pop ebx ; VA=005FA572
c3_at 0x955e, 1, pop ecx ; VA=005FA573
c3_at 0x955f, 1, pop ebp ; VA=005FA574
c3_at 0x9560, 3, ret 4 ; VA=005FA575
opaque 0x9563, 0x1f9978, 0x60
c3_at 0x95c3, 1, push ebp ; VA=005FA5D8
c3_at 0x95c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FA5D9
c3_at 0x95c6, 1, push ebx ; VA=005FA5DB
c3_at 0x95c7, 1, push esi ; VA=005FA5DC
c3_at 0x95c8, 1, push edi ; VA=005FA5DD
c3_at 0x95c9, 2, c3rr 0x8b, edi, ecx ; mov edi, ecx ; VA=005FA5DE
c3_at 0x95cb, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005FA5E0
c3_at 0x95cd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FA5E2
c3_at 0x95cf, 5, push strict dword 0x5fa614 ; VA=005FA5E4
c3_at 0x95d4, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=005FA5E9
c3_at 0x95d6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005FA5EB
c3_at 0x95d8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA5ED
c3_at 0x95da, 5, call near 0x5fa86c ; VA=005FA5EF
c3_at 0x95df, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FA5F4
c3_at 0x95e1, 2, je short 0x5fa602 ; VA=005FA5F6
c3_at 0x95e3, 3, mov eax, dword [byte ebp + 8] ; VA=005FA5F8
c3_at 0x95e6, 1, push eax ; VA=005FA5FB
c3_at 0x95e7, 1, push ebx ; VA=005FA5FC
c3_at 0x95e8, 5, call near 0x5fac50 ; VA=005FA5FD
c3_at 0x95ed, 1, pop edi ; VA=005FA602
c3_at 0x95ee, 1, pop esi ; VA=005FA603
c3_at 0x95ef, 1, pop ebx ; VA=005FA604
c3_at 0x95f0, 1, pop ebp ; VA=005FA605
c3_at 0x95f1, 3, ret 4 ; VA=005FA606
opaque 0x95f4, 0x1f9a09, 0x13
c3_at 0x9607, 1, push ebx ; VA=005FA61C
c3_at 0x9608, 1, push esi ; VA=005FA61D
c3_at 0x9609, 2, c3rr 0x8b, esi, ecx ; mov esi, ecx ; VA=005FA61E
c3_at 0x960b, 5, call near 0x5fa828 ; VA=005FA620
c3_at 0x9610, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FA625
c3_at 0x9612, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FA627
c3_at 0x9614, 2, je short 0x5fa648 ; VA=005FA629
c3_at 0x9616, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA62B
c3_at 0x9618, 6, mov edx, dword [dword 0x443050] ; VA=005FA62D
c3_at 0x961e, 5, call near 0x40470c ; VA=005FA633
c3_at 0x9623, 2, c3rr 0x84, al, al ; test al, al ; VA=005FA638
c3_at 0x9625, 2, je short 0x5fa648 ; VA=005FA63A
c3_at 0x9627, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005FA63C
c3_at 0x9629, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA63E
c3_at 0x962b, 5, call near 0x48bb34 ; VA=005FA640
c3_at 0x9630, 1, pop esi ; VA=005FA645
c3_at 0x9631, 1, pop ebx ; VA=005FA646
c3_at 0x9632, 1, ret ; VA=005FA647
c3_at 0x9633, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FA648
c3_at 0x9635, 2, je short 0x5fa668 ; VA=005FA64A
c3_at 0x9637, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA64C
c3_at 0x9639, 6, mov edx, dword [dword 0x4644c8] ; VA=005FA64E
c3_at 0x963f, 5, call near 0x40470c ; VA=005FA654
c3_at 0x9644, 2, c3rr 0x84, al, al ; test al, al ; VA=005FA659
c3_at 0x9646, 2, je short 0x5fa668 ; VA=005FA65B
c3_at 0x9648, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005FA65D
c3_at 0x964a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA65F
c3_at 0x964c, 5, call near 0x48bb34 ; VA=005FA661
c3_at 0x9651, 2, jmp short 0x5fa699 ; VA=005FA666
c3_at 0x9653, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FA668
c3_at 0x9655, 2, je short 0x5fa692 ; VA=005FA66A
c3_at 0x9657, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA66C
c3_at 0x9659, 6, mov edx, dword [dword 0x465994] ; VA=005FA66E
c3_at 0x965f, 5, call near 0x40470c ; VA=005FA674
c3_at 0x9664, 2, c3rr 0x84, al, al ; test al, al ; VA=005FA679
c3_at 0x9666, 2, je short 0x5fa692 ; VA=005FA67B
c3_at 0x9668, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA67D
c3_at 0x966a, 2, mov edx, dword [eax] ; VA=005FA67F
c3_at 0x966c, 6, call dword [dword edx + 0xc8] ; VA=005FA681
c3_at 0x9672, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=005FA687
c3_at 0x9674, 2, mov dl, strict byte 1 ; VA=005FA689
c3_at 0x9676, 5, call near 0x40cbfc ; VA=005FA68B
c3_at 0x967b, 2, jmp short 0x5fa699 ; VA=005FA690
c3_at 0x967d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA692
c3_at 0x967f, 5, call near 0x405400 ; VA=005FA694
c3_at 0x9684, 1, pop esi ; VA=005FA699
c3_at 0x9685, 1, pop ebx ; VA=005FA69A
c3_at 0x9686, 1, ret ; VA=005FA69B
c3_at 0x9687, 1, push ebx ; VA=005FA69C
c3_at 0x9688, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FA69D
c3_at 0x968a, 6, mov eax, dword [dword ebx + 0x304] ; VA=005FA69F
c3_at 0x9690, 2, mov edx, dword [eax] ; VA=005FA6A5
c3_at 0x9692, 3, call dword [byte edx + 0x4c] ; VA=005FA6A7
c3_at 0x9695, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FA6AA
c3_at 0x9697, 6, mov dword [dword ebx + 0x308], eax ; VA=005FA6AC
c3_at 0x969d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FA6B2
c3_at 0x969f, 6, mov dword [dword ebx + 0x2f8], eax ; VA=005FA6B4
c3_at 0x96a5, 5, mov edx, strict dword 0x28 ; VA=005FA6BA
c3_at 0x96aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA6BF
c3_at 0x96ac, 5, call near 0x475c28 ; VA=005FA6C1
c3_at 0x96b1, 1, pop ebx ; VA=005FA6C6
c3_at 0x96b2, 1, ret ; VA=005FA6C7
c3_at 0x96b3, 1, push ebx ; VA=005FA6C8
c3_at 0x96b4, 1, push esi ; VA=005FA6C9
c3_at 0x96b5, 1, push edi ; VA=005FA6CA
c3_at 0x96b6, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=005FA6CB
c3_at 0x96b8, 6, mov esi, dword [dword edi + 0x2fc] ; VA=005FA6CD
c3_at 0x96be, 3, mov al, byte [byte esi + 0x57] ; VA=005FA6D3
c3_at 0x96c1, 2, c3rr 0x84, al, al ; test al, al ; VA=005FA6D6
c3_at 0x96c3, 2, je short 0x5fa735 ; VA=005FA6D8
c3_at 0x96c5, 6, mov edx, dword [dword edi + 0x300] ; VA=005FA6DA
c3_at 0x96cb, 4, cmp byte [byte edx + 0x57], strict byte 0 ; VA=005FA6E0
c3_at 0x96cf, 2, je short 0x5fa735 ; VA=005FA6E4
c3_at 0x96d1, 5, mov edx, strict dword 0x35 ; VA=005FA6E6
c3_at 0x96d6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA6EB
c3_at 0x96d8, 5, call near 0x48b27c ; VA=005FA6ED
c3_at 0x96dd, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005FA6F2
c3_at 0x96df, 5, call near 0x48b57c ; VA=005FA6F4
c3_at 0x96e4, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA6F9
c3_at 0x96e6, 3, sub edx, strict byte 0x21 ; VA=005FA6FB
c3_at 0x96e9, 6, mov eax, dword [dword edi + 0x2fc] ; VA=005FA6FE
c3_at 0x96ef, 5, call near 0x48b2a0 ; VA=005FA704
c3_at 0x96f4, 5, mov edx, strict dword 0xbb ; VA=005FA709
c3_at 0x96f9, 6, mov eax, dword [dword edi + 0x300] ; VA=005FA70E
c3_at 0x96ff, 5, call near 0x48b27c ; VA=005FA714
c3_at 0x9704, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005FA719
c3_at 0x9706, 5, call near 0x48b57c ; VA=005FA71B
c3_at 0x970b, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA720
c3_at 0x970d, 3, sub edx, strict byte 0x21 ; VA=005FA722
c3_at 0x9710, 6, mov eax, dword [dword edi + 0x300] ; VA=005FA725
c3_at 0x9716, 5, call near 0x48b2a0 ; VA=005FA72B
c3_at 0x971b, 5, jmp near 0x5fa7d0 ; VA=005FA730
c3_at 0x9720, 2, c3rr 0x84, al, al ; test al, al ; VA=005FA735
c3_at 0x9722, 2, je short 0x5fa772 ; VA=005FA737
c3_at 0x9724, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005FA739
c3_at 0x9726, 5, call near 0x48b538 ; VA=005FA73B
c3_at 0x972b, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA740
c3_at 0x972d, 6, mov eax, dword [dword edi + 0x2fc] ; VA=005FA742
c3_at 0x9733, 3, sub edx, dword [byte eax + 0x48] ; VA=005FA748
c3_at 0x9736, 2, sar edx, 1 ; VA=005FA74B
c3_at 0x9738, 2, jns short 0x5fa752 ; VA=005FA74D
c3_at 0x973a, 3, adc edx, strict byte 0 ; VA=005FA74F
c3_at 0x973d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA752
c3_at 0x973f, 5, call near 0x48b27c ; VA=005FA754
c3_at 0x9744, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005FA759
c3_at 0x9746, 5, call near 0x48b57c ; VA=005FA75B
c3_at 0x974b, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA760
c3_at 0x974d, 3, sub edx, strict byte 0x21 ; VA=005FA762
c3_at 0x9750, 6, mov eax, dword [dword edi + 0x2fc] ; VA=005FA765
c3_at 0x9756, 5, call near 0x48b2a0 ; VA=005FA76B
c3_at 0x975b, 2, jmp short 0x5fa7d0 ; VA=005FA770
c3_at 0x975d, 6, mov eax, dword [dword edi + 0x300] ; VA=005FA772
c3_at 0x9763, 4, cmp byte [byte eax + 0x57], strict byte 0 ; VA=005FA778
c3_at 0x9767, 2, jne short 0x5fa788 ; VA=005FA77C
c3_at 0x9769, 5, mov edx, strict dword 0x5fa820 ; VA=005FA77E
c3_at 0x976e, 5, call near 0x48bb64 ; VA=005FA783
c3_at 0x9773, 2, mov dl, strict byte 1 ; VA=005FA788
c3_at 0x9775, 6, mov eax, dword [dword edi + 0x300] ; VA=005FA78A
c3_at 0x977b, 5, call near 0x48ba54 ; VA=005FA790
c3_at 0x9780, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005FA795
c3_at 0x9782, 5, call near 0x48b538 ; VA=005FA797
c3_at 0x9787, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA79C
c3_at 0x9789, 6, mov eax, dword [dword edi + 0x300] ; VA=005FA79E
c3_at 0x978f, 3, sub edx, dword [byte eax + 0x48] ; VA=005FA7A4
c3_at 0x9792, 2, sar edx, 1 ; VA=005FA7A7
c3_at 0x9794, 2, jns short 0x5fa7ae ; VA=005FA7A9
c3_at 0x9796, 3, adc edx, strict byte 0 ; VA=005FA7AB
c3_at 0x9799, 6, mov eax, dword [dword edi + 0x300] ; VA=005FA7AE
c3_at 0x979f, 5, call near 0x48b27c ; VA=005FA7B4
c3_at 0x97a4, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005FA7B9
c3_at 0x97a6, 5, call near 0x48b57c ; VA=005FA7BB
c3_at 0x97ab, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA7C0
c3_at 0x97ad, 3, sub edx, strict byte 0x21 ; VA=005FA7C2
c3_at 0x97b0, 6, mov eax, dword [dword edi + 0x300] ; VA=005FA7C5
c3_at 0x97b6, 5, call near 0x48b2a0 ; VA=005FA7CB
c3_at 0x97bb, 2, mov dl, strict byte 1 ; VA=005FA7D0
c3_at 0x97bd, 6, mov eax, dword [dword edi + 0x300] ; VA=005FA7D2
c3_at 0x97c3, 2, mov ecx, dword [eax] ; VA=005FA7D8
c3_at 0x97c5, 3, call dword [byte ecx + 0x64] ; VA=005FA7DA
c3_at 0x97c8, 2, mov dl, strict byte 1 ; VA=005FA7DD
c3_at 0x97ca, 6, mov eax, dword [dword edi + 0x2fc] ; VA=005FA7DF
c3_at 0x97d0, 2, mov ecx, dword [eax] ; VA=005FA7E5
c3_at 0x97d2, 3, call dword [byte ecx + 0x64] ; VA=005FA7E7
c3_at 0x97d5, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005FA7EA
c3_at 0x97d7, 2, mov edx, dword [eax] ; VA=005FA7EC
c3_at 0x97d9, 6, call dword [dword edx + 0xec] ; VA=005FA7EE
c3_at 0x97df, 1, dec eax ; VA=005FA7F4
c3_at 0x97e0, 3, sete bl ; VA=005FA7F5
c3_at 0x97e3, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FA7F8
c3_at 0x97e5, 6, mov eax, dword [dword edi + 0x300] ; VA=005FA7FA
c3_at 0x97eb, 2, mov ecx, dword [eax] ; VA=005FA800
c3_at 0x97ed, 3, call dword [byte ecx + 0x64] ; VA=005FA802
c3_at 0x97f0, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FA805
c3_at 0x97f2, 6, mov eax, dword [dword edi + 0x2fc] ; VA=005FA807
c3_at 0x97f8, 2, mov ecx, dword [eax] ; VA=005FA80D
c3_at 0x97fa, 3, call dword [byte ecx + 0x64] ; VA=005FA80F
c3_at 0x97fd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA812
c3_at 0x97ff, 1, pop edi ; VA=005FA814
c3_at 0x9800, 1, pop esi ; VA=005FA815
c3_at 0x9801, 1, pop ebx ; VA=005FA816
c3_at 0x9802, 1, ret ; VA=005FA817
opaque 0x9803, 0x1f9c18, 0x10
c3_at 0x9813, 1, push ebx ; VA=005FA828
c3_at 0x9814, 1, push esi ; VA=005FA829
c3_at 0x9815, 1, push edi ; VA=005FA82A
c3_at 0x9816, 1, push ebp ; VA=005FA82B
c3_at 0x9817, 2, c3rr 0x8b, ebp, edx ; mov ebp, edx ; VA=005FA82C
c3_at 0x9819, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=005FA82E
c3_at 0x981b, 6, mov eax, dword [dword edi + 0x304] ; VA=005FA830
c3_at 0x9821, 3, mov ebx, dword [byte eax + 0xc] ; VA=005FA836
c3_at 0x9824, 1, dec ebx ; VA=005FA839
c3_at 0x9825, 3, cmp ebx, strict byte 0 ; VA=005FA83A
c3_at 0x9828, 2, jl short 0x5fa862 ; VA=005FA83D
c3_at 0x982a, 6, mov eax, dword [dword edi + 0x304] ; VA=005FA83F
c3_at 0x9830, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FA845
c3_at 0x9832, 5, call near 0x89df30 ; VA=005FA847
c3_at 0x9837, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005FA84C
c3_at 0x9839, 3, mov eax, dword [byte esi + 8] ; VA=005FA84E
c3_at 0x983c, 2, c3rr 0x8b, edx, ebp ; mov edx, ebp ; VA=005FA851
c3_at 0x983e, 5, call near 0x40be30 ; VA=005FA853
c3_at 0x9843, 2, c3rr 0x84, al, al ; test al, al ; VA=005FA858
c3_at 0x9845, 2, jne short 0x5fa864 ; VA=005FA85A
c3_at 0x9847, 1, dec ebx ; VA=005FA85C
c3_at 0x9848, 3, cmp ebx, strict byte -1 ; VA=005FA85D
c3_at 0x984b, 2, jne short 0x5fa83f ; VA=005FA860
c3_at 0x984d, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=005FA862
c3_at 0x984f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA864
c3_at 0x9851, 1, pop ebp ; VA=005FA866
c3_at 0x9852, 1, pop edi ; VA=005FA867
c3_at 0x9853, 1, pop esi ; VA=005FA868
c3_at 0x9854, 1, pop ebx ; VA=005FA869
c3_at 0x9855, 1, ret ; VA=005FA86A
opaque 0x9856, 0x1f9c6b, 0x1
c3_at 0x9857, 1, push ebp ; VA=005FA86C
c3_at 0x9858, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FA86D
c3_at 0x985a, 3, add esp, strict byte -8 ; VA=005FA86F
c3_at 0x985d, 1, push ebx ; VA=005FA872
c3_at 0x985e, 1, push esi ; VA=005FA873
c3_at 0x985f, 1, push edi ; VA=005FA874
c3_at 0x9860, 3, mov dword [byte ebp - 4], ecx ; VA=005FA875
c3_at 0x9863, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=005FA878
c3_at 0x9865, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FA87A
c3_at 0x9867, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=005FA87C
c3_at 0x9869, 2, je short 0x5fa88d ; VA=005FA87E
c3_at 0x986b, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005FA880
c3_at 0x986d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA882
c3_at 0x986f, 5, call near 0x5fa828 ; VA=005FA884
c3_at 0x9874, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FA889
c3_at 0x9876, 2, je short 0x5fa894 ; VA=005FA88B
c3_at 0x9878, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FA88D
c3_at 0x987a, 5, jmp near 0x5fab5c ; VA=005FA88F
c3_at 0x987f, 5, mov edx, strict dword 0x5fab74 ; VA=005FA894
c3_at 0x9884, 3, mov eax, dword [byte ebp + 8] ; VA=005FA899
c3_at 0x9887, 5, call near 0x40be30 ; VA=005FA89C
c3_at 0x988c, 2, c3rr 0x84, al, al ; test al, al ; VA=005FA8A1
c3_at 0x988e, 6, je near 0x5fa975 ; VA=005FA8A3
c3_at 0x9894, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=005FA8A9
c3_at 0x9896, 2, mov dl, strict byte 1 ; VA=005FA8AB
c3_at 0x9898, 5, mov eax, dword [dword 0x443050] ; VA=005FA8AD
c3_at 0x989d, 5, call near 0x44594c ; VA=005FA8B2
c3_at 0x98a2, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005FA8B7
c3_at 0x98a4, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005FA8B9
c3_at 0x98a6, 6, mov eax, dword [dword ebx + 0x304] ; VA=005FA8BB
c3_at 0x98ac, 5, call near 0x89dd90 ; VA=005FA8C1
c3_at 0x98b1, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005FA8C6
c3_at 0x98b3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA8C8
c3_at 0x98b5, 2, mov ecx, dword [eax] ; VA=005FA8CA
c3_at 0x98b7, 3, call dword [byte ecx + 0x18] ; VA=005FA8CC
c3_at 0x98ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA8CF
c3_at 0x98bc, 5, call near 0x492324 ; VA=005FA8D1
c3_at 0x98c1, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA8D6
c3_at 0x98c3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA8D8
c3_at 0x98c5, 5, call near 0x48fa58 ; VA=005FA8DA
c3_at 0x98ca, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FA8DF
c3_at 0x98cc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA8E1
c3_at 0x98ce, 2, mov ecx, dword [eax] ; VA=005FA8E3
c3_at 0x98d0, 3, call dword [byte ecx + 0x68] ; VA=005FA8E5
c3_at 0x98d3, 5, mov edx, strict dword 0x10 ; VA=005FA8E8
c3_at 0x98d8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA8ED
c3_at 0x98da, 5, call near 0x48b27c ; VA=005FA8EF
c3_at 0x98df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA8F4
c3_at 0x98e1, 5, call near 0x48b538 ; VA=005FA8F6
c3_at 0x98e6, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA8FB
c3_at 0x98e8, 3, sub edx, strict byte 0x20 ; VA=005FA8FD
c3_at 0x98eb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA900
c3_at 0x98ed, 5, call near 0x48b2c8 ; VA=005FA902
c3_at 0x98f2, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=005FA907
c3_at 0x98f6, 2, jne short 0x5fa91c ; VA=005FA90B
c3_at 0x98f8, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005FA90D
c3_at 0x98fa, 6, mov eax, dword [dword esi + 0x220] ; VA=005FA90F
c3_at 0x9900, 5, call near 0x48bb64 ; VA=005FA915
c3_at 0x9905, 2, jmp short 0x5fa92a ; VA=005FA91A
c3_at 0x9907, 3, mov edx, dword [byte ebp - 4] ; VA=005FA91C
c3_at 0x990a, 6, mov eax, dword [dword esi + 0x220] ; VA=005FA91F
c3_at 0x9910, 5, call near 0x48bb64 ; VA=005FA925
c3_at 0x9915, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FA92A
c3_at 0x9917, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA92C
c3_at 0x9919, 5, call near 0x48bb64 ; VA=005FA92E
c3_at 0x991e, 6, mov eax, dword [dword esi + 0x220] ; VA=005FA933
c3_at 0x9924, 5, call near 0x4458dc ; VA=005FA939
c3_at 0x9929, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA93E
c3_at 0x992b, 6, mov eax, dword [dword ebx + 0x2f8] ; VA=005FA940
c3_at 0x9931, 3, add eax, strict byte 5 ; VA=005FA946
c3_at 0x9934, 2, c3rr 0x03, edx, eax ; add edx, eax ; VA=005FA949
c3_at 0x9936, 3, add edx, strict byte 5 ; VA=005FA94B
c3_at 0x9939, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA94E
c3_at 0x993b, 5, call near 0x48b2a0 ; VA=005FA950
c3_at 0x9940, 3, mov eax, dword [byte esi + 0x44] ; VA=005FA955
c3_at 0x9943, 3, add eax, dword [byte esi + 0x4c] ; VA=005FA958
c3_at 0x9946, 1, inc eax ; VA=005FA95B
c3_at 0x9947, 6, mov dword [dword ebx + 0x2f8], eax ; VA=005FA95C
c3_at 0x994d, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA962
c3_at 0x994f, 3, add edx, strict byte 0x28 ; VA=005FA964
c3_at 0x9952, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA967
c3_at 0x9954, 5, call near 0x475c28 ; VA=005FA969
c3_at 0x9959, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA96E
c3_at 0x995b, 5, jmp near 0x5fab5c ; VA=005FA970
c3_at 0x9960, 5, mov edx, strict dword 0x5fab84 ; VA=005FA975
c3_at 0x9965, 3, mov eax, dword [byte ebp + 8] ; VA=005FA97A
c3_at 0x9968, 5, call near 0x40be30 ; VA=005FA97D
c3_at 0x996d, 2, c3rr 0x84, al, al ; test al, al ; VA=005FA982
c3_at 0x996f, 6, je near 0x5faa9f ; VA=005FA984
c3_at 0x9975, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=005FA98A
c3_at 0x9977, 2, mov dl, strict byte 1 ; VA=005FA98C
c3_at 0x9979, 5, mov eax, dword [dword 0x4644c8] ; VA=005FA98E
c3_at 0x997e, 5, call near 0x46a944 ; VA=005FA993
c3_at 0x9983, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005FA998
c3_at 0x9985, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005FA99A
c3_at 0x9987, 6, mov eax, dword [dword ebx + 0x304] ; VA=005FA99C
c3_at 0x998d, 5, call near 0x89dd90 ; VA=005FA9A2
c3_at 0x9992, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005FA9A7
c3_at 0x9994, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA9A9
c3_at 0x9996, 2, mov ecx, dword [eax] ; VA=005FA9AB
c3_at 0x9998, 3, call dword [byte ecx + 0x18] ; VA=005FA9AD
c3_at 0x999b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA9B0
c3_at 0x999d, 5, call near 0x492324 ; VA=005FA9B2
c3_at 0x99a2, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA9B7
c3_at 0x99a4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA9B9
c3_at 0x99a6, 5, call near 0x48fa58 ; VA=005FA9BB
c3_at 0x99ab, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FA9C0
c3_at 0x99ad, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA9C2
c3_at 0x99af, 2, mov ecx, dword [eax] ; VA=005FA9C4
c3_at 0x99b1, 3, call dword [byte ecx + 0x68] ; VA=005FA9C6
c3_at 0x99b4, 5, mov edx, strict dword 0x10 ; VA=005FA9C9
c3_at 0x99b9, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA9CE
c3_at 0x99bb, 5, call near 0x48b27c ; VA=005FA9D0
c3_at 0x99c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FA9D5
c3_at 0x99c2, 5, call near 0x48b538 ; VA=005FA9D7
c3_at 0x99c7, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FA9DC
c3_at 0x99c9, 3, sub edx, strict byte 0x20 ; VA=005FA9DE
c3_at 0x99cc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FA9E1
c3_at 0x99ce, 5, call near 0x48b2c8 ; VA=005FA9E3
c3_at 0x99d3, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=005FA9E8
c3_at 0x99d5, 2, mov dl, strict byte 1 ; VA=005FA9EA
c3_at 0x99d7, 5, mov eax, dword [dword 0x4621f0] ; VA=005FA9EC
c3_at 0x99dc, 5, call near 0x468020 ; VA=005FA9F1
c3_at 0x99e1, 3, mov dword [byte ebp - 8], eax ; VA=005FA9F6
c3_at 0x99e4, 3, mov edx, dword [byte ebp - 8] ; VA=005FA9F9
c3_at 0x99e7, 6, mov eax, dword [dword ebx + 0x304] ; VA=005FA9FC
c3_at 0x99ed, 5, call near 0x89dd90 ; VA=005FAA02
c3_at 0x99f2, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FAA07
c3_at 0x99f4, 3, mov eax, dword [byte ebp - 8] ; VA=005FAA09
c3_at 0x99f7, 2, mov ecx, dword [eax] ; VA=005FAA0C
c3_at 0x99f9, 3, call dword [byte ecx + 0x68] ; VA=005FAA0E
c3_at 0x99fc, 5, mov edx, strict dword 0x10 ; VA=005FAA11
c3_at 0x9a01, 3, mov eax, dword [byte ebp - 8] ; VA=005FAA16
c3_at 0x9a04, 5, call near 0x48b27c ; VA=005FAA19
c3_at 0x9a09, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FAA1E
c3_at 0x9a0b, 5, call near 0x48b538 ; VA=005FAA20
c3_at 0x9a10, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FAA25
c3_at 0x9a12, 3, sub edx, strict byte 0x20 ; VA=005FAA27
c3_at 0x9a15, 3, mov eax, dword [byte ebp - 8] ; VA=005FAA2A
c3_at 0x9a18, 5, call near 0x48b2c8 ; VA=005FAA2D
c3_at 0x9a1d, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=005FAA32
c3_at 0x9a21, 2, jne short 0x5faa44 ; VA=005FAA36
c3_at 0x9a23, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005FAA38
c3_at 0x9a25, 3, mov eax, dword [byte ebp - 8] ; VA=005FAA3A
c3_at 0x9a28, 5, call near 0x48bb64 ; VA=005FAA3D
c3_at 0x9a2d, 2, jmp short 0x5faa4f ; VA=005FAA42
c3_at 0x9a2f, 3, mov edx, dword [byte ebp - 4] ; VA=005FAA44
c3_at 0x9a32, 3, mov eax, dword [byte ebp - 8] ; VA=005FAA47
c3_at 0x9a35, 5, call near 0x48bb64 ; VA=005FAA4A
c3_at 0x9a3a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FAA4F
c3_at 0x9a3c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAA51
c3_at 0x9a3e, 5, call near 0x48bb64 ; VA=005FAA53
c3_at 0x9a43, 6, mov edx, dword [dword ebx + 0x2f8] ; VA=005FAA58
c3_at 0x9a49, 3, add edx, strict byte 5 ; VA=005FAA5E
c3_at 0x9a4c, 3, mov eax, dword [byte ebp - 8] ; VA=005FAA61
c3_at 0x9a4f, 5, call near 0x48b2a0 ; VA=005FAA64
c3_at 0x9a54, 3, mov eax, dword [byte ebp - 8] ; VA=005FAA69
c3_at 0x9a57, 3, mov edx, dword [byte eax + 0x44] ; VA=005FAA6C
c3_at 0x9a5a, 3, mov eax, dword [byte ebp - 8] ; VA=005FAA6F
c3_at 0x9a5d, 3, add edx, dword [byte eax + 0x4c] ; VA=005FAA72
c3_at 0x9a60, 3, add edx, strict byte 5 ; VA=005FAA75
c3_at 0x9a63, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAA78
c3_at 0x9a65, 5, call near 0x48b2a0 ; VA=005FAA7A
c3_at 0x9a6a, 3, mov eax, dword [byte esi + 0x44] ; VA=005FAA7F
c3_at 0x9a6d, 3, add eax, dword [byte esi + 0x4c] ; VA=005FAA82
c3_at 0x9a70, 1, inc eax ; VA=005FAA85
c3_at 0x9a71, 6, mov dword [dword ebx + 0x2f8], eax ; VA=005FAA86
c3_at 0x9a77, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FAA8C
c3_at 0x9a79, 3, add edx, strict byte 0x28 ; VA=005FAA8E
c3_at 0x9a7c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FAA91
c3_at 0x9a7e, 5, call near 0x475c28 ; VA=005FAA93
c3_at 0x9a83, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAA98
c3_at 0x9a85, 5, jmp near 0x5fab5c ; VA=005FAA9A
c3_at 0x9a8a, 5, mov edx, strict dword 0x5fab94 ; VA=005FAA9F
c3_at 0x9a8f, 3, mov eax, dword [byte ebp + 8] ; VA=005FAAA4
c3_at 0x9a92, 5, call near 0x40be30 ; VA=005FAAA7
c3_at 0x9a97, 2, c3rr 0x84, al, al ; test al, al ; VA=005FAAAC
c3_at 0x9a99, 6, je near 0x5fab5a ; VA=005FAAAE
c3_at 0x9a9f, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=005FAAB4
c3_at 0x9aa1, 2, mov dl, strict byte 1 ; VA=005FAAB6
c3_at 0x9aa3, 5, mov eax, dword [dword 0x465994] ; VA=005FAAB8
c3_at 0x9aa8, 5, call near 0x46bde0 ; VA=005FAABD
c3_at 0x9aad, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005FAAC2
c3_at 0x9aaf, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005FAAC4
c3_at 0x9ab1, 6, mov eax, dword [dword ebx + 0x304] ; VA=005FAAC6
c3_at 0x9ab7, 5, call near 0x89dd90 ; VA=005FAACC
c3_at 0x9abc, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005FAAD1
c3_at 0x9abe, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAAD3
c3_at 0x9ac0, 2, mov ecx, dword [eax] ; VA=005FAAD5
c3_at 0x9ac2, 3, call dword [byte ecx + 0x18] ; VA=005FAAD7
c3_at 0x9ac5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FAADA
c3_at 0x9ac7, 5, call near 0x492324 ; VA=005FAADC
c3_at 0x9acc, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FAAE1
c3_at 0x9ace, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAAE3
c3_at 0x9ad0, 5, call near 0x48fa58 ; VA=005FAAE5
c3_at 0x9ad5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FAAEA
c3_at 0x9ad7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAAEC
c3_at 0x9ad9, 2, mov ecx, dword [eax] ; VA=005FAAEE
c3_at 0x9adb, 3, call dword [byte ecx + 0x68] ; VA=005FAAF0
c3_at 0x9ade, 5, mov edx, strict dword 0x10 ; VA=005FAAF3
c3_at 0x9ae3, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAAF8
c3_at 0x9ae5, 5, call near 0x48b27c ; VA=005FAAFA
c3_at 0x9aea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FAAFF
c3_at 0x9aec, 5, call near 0x48b538 ; VA=005FAB01
c3_at 0x9af1, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FAB06
c3_at 0x9af3, 3, sub edx, strict byte 0x20 ; VA=005FAB08
c3_at 0x9af6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAB0B
c3_at 0x9af8, 5, call near 0x48b2c8 ; VA=005FAB0D
c3_at 0x9afd, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=005FAB12
c3_at 0x9b01, 2, jne short 0x5fab23 ; VA=005FAB16
c3_at 0x9b03, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=005FAB18
c3_at 0x9b05, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAB1A
c3_at 0x9b07, 5, call near 0x48bb64 ; VA=005FAB1C
c3_at 0x9b0c, 2, jmp short 0x5fab2d ; VA=005FAB21
c3_at 0x9b0e, 3, mov edx, dword [byte ebp - 4] ; VA=005FAB23
c3_at 0x9b11, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAB26
c3_at 0x9b13, 5, call near 0x48bb64 ; VA=005FAB28
c3_at 0x9b18, 6, mov edx, dword [dword ebx + 0x2f8] ; VA=005FAB2D
c3_at 0x9b1e, 3, add edx, strict byte 5 ; VA=005FAB33
c3_at 0x9b21, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAB36
c3_at 0x9b23, 5, call near 0x48b2a0 ; VA=005FAB38
c3_at 0x9b28, 3, mov eax, dword [byte esi + 0x44] ; VA=005FAB3D
c3_at 0x9b2b, 3, add eax, dword [byte esi + 0x4c] ; VA=005FAB40
c3_at 0x9b2e, 1, inc eax ; VA=005FAB43
c3_at 0x9b2f, 6, mov dword [dword ebx + 0x2f8], eax ; VA=005FAB44
c3_at 0x9b35, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FAB4A
c3_at 0x9b37, 3, add edx, strict byte 0x28 ; VA=005FAB4C
c3_at 0x9b3a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FAB4F
c3_at 0x9b3c, 5, call near 0x475c28 ; VA=005FAB51
c3_at 0x9b41, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAB56
c3_at 0x9b43, 2, jmp short 0x5fab5c ; VA=005FAB58
c3_at 0x9b45, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FAB5A
c3_at 0x9b47, 6, mov dword [dword ebx + 0x308], eax ; VA=005FAB5C
c3_at 0x9b4d, 1, pop edi ; VA=005FAB62
c3_at 0x9b4e, 1, pop esi ; VA=005FAB63
c3_at 0x9b4f, 1, pop ebx ; VA=005FAB64
c3_at 0x9b50, 1, pop ecx ; VA=005FAB65
c3_at 0x9b51, 1, pop ecx ; VA=005FAB66
c3_at 0x9b52, 1, pop ebp ; VA=005FAB67
c3_at 0x9b53, 3, ret 4 ; VA=005FAB68
opaque 0x9b56, 0x1f9f6b, 0x31
c3_at 0x9b87, 1, push ebp ; VA=005FAB9C
c3_at 0x9b88, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FAB9D
c3_at 0x9b8a, 1, push ebx ; VA=005FAB9F
c3_at 0x9b8b, 1, push esi ; VA=005FABA0
c3_at 0x9b8c, 1, push edi ; VA=005FABA1
c3_at 0x9b8d, 3, mov edi, dword [byte ebp + 8] ; VA=005FABA2
c3_at 0x9b90, 6, mov esi, dword [dword edi + 0x308] ; VA=005FABA5
c3_at 0x9b96, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005FABAB
c3_at 0x9b98, 2, je short 0x5fabcc ; VA=005FABAD
c3_at 0x9b9a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FABAF
c3_at 0x9b9c, 6, mov edx, dword [dword 0x443050] ; VA=005FABB1
c3_at 0x9ba2, 5, call near 0x40470c ; VA=005FABB7
c3_at 0x9ba7, 2, c3rr 0x84, al, al ; test al, al ; VA=005FABBC
c3_at 0x9ba9, 2, je short 0x5fabcc ; VA=005FABBE
c3_at 0x9bab, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FABC0
c3_at 0x9bae, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FABC3
c3_at 0x9bb0, 5, call near 0x48bb64 ; VA=005FABC5
c3_at 0x9bb5, 2, jmp short 0x5fac2a ; VA=005FABCA
c3_at 0x9bb7, 6, mov esi, dword [dword edi + 0x308] ; VA=005FABCC
c3_at 0x9bbd, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005FABD2
c3_at 0x9bbf, 2, je short 0x5fabf7 ; VA=005FABD4
c3_at 0x9bc1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FABD6
c3_at 0x9bc3, 6, mov edx, dword [dword 0x4644c8] ; VA=005FABD8
c3_at 0x9bc9, 5, call near 0x40470c ; VA=005FABDE
c3_at 0x9bce, 2, c3rr 0x84, al, al ; test al, al ; VA=005FABE3
c3_at 0x9bd0, 2, je short 0x5fabf7 ; VA=005FABE5
c3_at 0x9bd2, 6, mov eax, dword [dword esi + 0x23c] ; VA=005FABE7
c3_at 0x9bd8, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FABED
c3_at 0x9bdb, 2, mov ecx, dword [eax] ; VA=005FABF0
c3_at 0x9bdd, 3, call dword [byte ecx + 0x38] ; VA=005FABF2
c3_at 0x9be0, 2, jmp short 0x5fac2a ; VA=005FABF5
c3_at 0x9be2, 6, mov esi, dword [dword edi + 0x308] ; VA=005FABF7
c3_at 0x9be8, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005FABFD
c3_at 0x9bea, 2, je short 0x5fac28 ; VA=005FABFF
c3_at 0x9bec, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAC01
c3_at 0x9bee, 6, mov edx, dword [dword 0x465994] ; VA=005FAC03
c3_at 0x9bf4, 5, call near 0x40470c ; VA=005FAC09
c3_at 0x9bf9, 2, c3rr 0x84, al, al ; test al, al ; VA=005FAC0E
c3_at 0x9bfb, 2, je short 0x5fac28 ; VA=005FAC10
c3_at 0x9bfd, 3, mov eax, dword [byte ebp + 0xc] ; VA=005FAC12
c3_at 0x9c00, 5, call near 0x40cad0 ; VA=005FAC15
c3_at 0x9c05, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FAC1A
c3_at 0x9c07, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAC1C
c3_at 0x9c09, 2, mov ecx, dword [eax] ; VA=005FAC1E
c3_at 0x9c0b, 6, call dword [dword ecx + 0xcc] ; VA=005FAC20
c3_at 0x9c11, 2, jmp short 0x5fac2a ; VA=005FAC26
c3_at 0x9c13, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005FAC28
c3_at 0x9c15, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FAC2A
c3_at 0x9c17, 1, pop edi ; VA=005FAC2C
c3_at 0x9c18, 1, pop esi ; VA=005FAC2D
c3_at 0x9c19, 1, pop ebx ; VA=005FAC2E
c3_at 0x9c1a, 1, pop ebp ; VA=005FAC2F
c3_at 0x9c1b, 3, ret 8 ; VA=005FAC30
opaque 0x9c1e, 0x1fa033, 0x1
c3_at 0x9c1f, 1, push ebx ; VA=005FAC34
c3_at 0x9c20, 1, push esi ; VA=005FAC35
c3_at 0x9c21, 1, push edi ; VA=005FAC36
c3_at 0x9c22, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=005FAC37
c3_at 0x9c24, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FAC39
c3_at 0x9c26, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=005FAC3B
c3_at 0x9c28, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FAC3D
c3_at 0x9c2a, 5, call near 0x5fa828 ; VA=005FAC3F
c3_at 0x9c2f, 6, mov dword [dword ebx + 0x308], eax ; VA=005FAC44
c3_at 0x9c35, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=005FAC4A
c3_at 0x9c37, 1, pop edi ; VA=005FAC4C
c3_at 0x9c38, 1, pop esi ; VA=005FAC4D
c3_at 0x9c39, 1, pop ebx ; VA=005FAC4E
c3_at 0x9c3a, 1, ret ; VA=005FAC4F
c3_at 0x9c3b, 1, push ebp ; VA=005FAC50
c3_at 0x9c3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FAC51
c3_at 0x9c3e, 1, push ebx ; VA=005FAC53
c3_at 0x9c3f, 1, push esi ; VA=005FAC54
c3_at 0x9c40, 1, push edi ; VA=005FAC55
c3_at 0x9c41, 3, mov edi, dword [byte ebp + 8] ; VA=005FAC56
c3_at 0x9c44, 6, mov esi, dword [dword edi + 0x308] ; VA=005FAC59
c3_at 0x9c4a, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005FAC5F
c3_at 0x9c4c, 2, je short 0x5fac80 ; VA=005FAC61
c3_at 0x9c4e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAC63
c3_at 0x9c50, 6, mov edx, dword [dword 0x443050] ; VA=005FAC65
c3_at 0x9c56, 5, call near 0x40470c ; VA=005FAC6B
c3_at 0x9c5b, 2, c3rr 0x84, al, al ; test al, al ; VA=005FAC70
c3_at 0x9c5d, 2, je short 0x5fac80 ; VA=005FAC72
c3_at 0x9c5f, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FAC74
c3_at 0x9c62, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAC77
c3_at 0x9c64, 5, call near 0x48bb64 ; VA=005FAC79
c3_at 0x9c69, 2, jmp short 0x5facd6 ; VA=005FAC7E
c3_at 0x9c6b, 6, mov esi, dword [dword edi + 0x308] ; VA=005FAC80
c3_at 0x9c71, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005FAC86
c3_at 0x9c73, 2, je short 0x5faca7 ; VA=005FAC88
c3_at 0x9c75, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAC8A
c3_at 0x9c77, 6, mov edx, dword [dword 0x4644c8] ; VA=005FAC8C
c3_at 0x9c7d, 5, call near 0x40470c ; VA=005FAC92
c3_at 0x9c82, 2, c3rr 0x84, al, al ; test al, al ; VA=005FAC97
c3_at 0x9c84, 2, je short 0x5faca7 ; VA=005FAC99
c3_at 0x9c86, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FAC9B
c3_at 0x9c89, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FAC9E
c3_at 0x9c8b, 5, call near 0x48bb64 ; VA=005FACA0
c3_at 0x9c90, 2, jmp short 0x5facd6 ; VA=005FACA5
c3_at 0x9c92, 6, mov esi, dword [dword edi + 0x308] ; VA=005FACA7
c3_at 0x9c98, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=005FACAD
c3_at 0x9c9a, 2, je short 0x5facd6 ; VA=005FACAF
c3_at 0x9c9c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FACB1
c3_at 0x9c9e, 6, mov edx, dword [dword 0x465994] ; VA=005FACB3
c3_at 0x9ca4, 5, call near 0x40470c ; VA=005FACB9
c3_at 0x9ca9, 2, c3rr 0x84, al, al ; test al, al ; VA=005FACBE
c3_at 0x9cab, 2, je short 0x5facd6 ; VA=005FACC0
c3_at 0x9cad, 3, mov eax, dword [byte ebp + 0xc] ; VA=005FACC2
c3_at 0x9cb0, 5, call near 0x40cad0 ; VA=005FACC5
c3_at 0x9cb5, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FACCA
c3_at 0x9cb7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FACCC
c3_at 0x9cb9, 2, mov ecx, dword [eax] ; VA=005FACCE
c3_at 0x9cbb, 6, call dword [dword ecx + 0xcc] ; VA=005FACD0
c3_at 0x9cc1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FACD6
c3_at 0x9cc3, 1, pop edi ; VA=005FACD8
c3_at 0x9cc4, 1, pop esi ; VA=005FACD9
c3_at 0x9cc5, 1, pop ebx ; VA=005FACDA
c3_at 0x9cc6, 1, pop ebp ; VA=005FACDB
c3_at 0x9cc7, 3, ret 8 ; VA=005FACDC
opaque 0x9cca, 0x1fa0df, 0x1
c3_at 0x9ccb, 7, cmp dword [dword 0x9043e4], strict byte 0 ; VA=005FACE0
c3_at 0x9cd2, 2, jne short 0x5facfe ; VA=005FACE7
c3_at 0x9cd4, 2, push strict byte 0 ; VA=005FACE9
c3_at 0x9cd6, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=005FACEB
c3_at 0x9cd8, 2, mov dl, strict byte 1 ; VA=005FACED
c3_at 0x9cda, 5, mov eax, dword [dword 0x5fa268] ; VA=005FACEF
c3_at 0x9cdf, 5, call near 0x5fa3e8 ; VA=005FACF4
c3_at 0x9ce4, 5, mov dword [dword 0x9043e4], eax ; VA=005FACF9
c3_at 0x9ce9, 5, mov eax, dword [dword 0x9043e4] ; VA=005FACFE
c3_at 0x9cee, 1, ret ; VA=005FAD03
c3_at 0x9cef, 1, push ebp ; VA=005FAD04
c3_at 0x9cf0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FAD05
c3_at 0x9cf2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FAD07
c3_at 0x9cf4, 1, pop ebp ; VA=005FAD09
c3_at 0x9cf5, 3, ret 4 ; VA=005FAD0A
opaque 0x9cf8, 0x1fa10d, 0x3
c3_at 0x9cfb, 1, push ebp ; VA=005FAD10
c3_at 0x9cfc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FAD11
c3_at 0x9cfe, 1, pop ebp ; VA=005FAD13
c3_at 0x9cff, 3, ret 4 ; VA=005FAD14
opaque 0x9d02, 0x1fa117, 0x1
c3_at 0x9d03, 1, ret ; VA=005FAD18
opaque 0x9d04, 0x1fa119, 0x3
c3_at 0x9d07, 1, push ebp ; VA=005FAD1C
c3_at 0x9d08, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FAD1D
c3_at 0x9d0a, 1, pop ebp ; VA=005FAD1F
c3_at 0x9d0b, 3, ret 4 ; VA=005FAD20
opaque 0x9d0e, 0x1fa123, 0x1
c3_at 0x9d0f, 1, push ebp ; VA=005FAD24
c3_at 0x9d10, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FAD25
c3_at 0x9d12, 1, push ebx ; VA=005FAD27
c3_at 0x9d13, 5, call near 0x705944 ; VA=005FAD28
c3_at 0x9d18, 5, call near 0x705dbc ; VA=005FAD2D
c3_at 0x9d1d, 3, mov edx, dword [byte ebp + 8] ; VA=005FAD32
c3_at 0x9d20, 5, call near 0x78f90c ; VA=005FAD35
c3_at 0x9d25, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FAD3A
c3_at 0x9d27, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FAD3C
c3_at 0x9d29, 2, je short 0x5fad51 ; VA=005FAD3E
c3_at 0x9d2b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FAD40
c3_at 0x9d2d, 5, call near 0x78edbc ; VA=005FAD42
c3_at 0x9d32, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FAD47
c3_at 0x9d35, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FAD4A
c3_at 0x9d37, 5, call near 0x78ef14 ; VA=005FAD4C
c3_at 0x9d3c, 1, pop ebx ; VA=005FAD51
c3_at 0x9d3d, 1, pop ebp ; VA=005FAD52
c3_at 0x9d3e, 3, ret 8 ; VA=005FAD53
opaque 0x9d41, 0x1fa156, 0x2
c3_at 0x9d43, 1, push ebp ; VA=005FAD58
c3_at 0x9d44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FAD59
c3_at 0x9d46, 5, call near 0x705944 ; VA=005FAD5B
c3_at 0x9d4b, 5, call near 0x705dbc ; VA=005FAD60
c3_at 0x9d50, 3, mov edx, dword [byte ebp + 8] ; VA=005FAD65
c3_at 0x9d53, 5, call near 0x78f90c ; VA=005FAD68
c3_at 0x9d58, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FAD6D
c3_at 0x9d5a, 2, je short 0x5fad79 ; VA=005FAD6F
c3_at 0x9d5c, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FAD71
c3_at 0x9d5f, 5, call near 0x78eec4 ; VA=005FAD74
c3_at 0x9d64, 1, pop ebp ; VA=005FAD79
c3_at 0x9d65, 3, ret 8 ; VA=005FAD7A
opaque 0x9d68, 0x1fa17d, 0x3
c3_at 0x9d6b, 1, push ebp ; VA=005FAD80
c3_at 0x9d6c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FAD81
c3_at 0x9d6e, 5, call near 0x705944 ; VA=005FAD83
c3_at 0x9d73, 5, call near 0x705dbc ; VA=005FAD88
c3_at 0x9d78, 3, mov edx, dword [byte ebp + 8] ; VA=005FAD8D
c3_at 0x9d7b, 5, call near 0x78f90c ; VA=005FAD90
c3_at 0x9d80, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FAD95
c3_at 0x9d82, 2, je short 0x5fada4 ; VA=005FAD97
c3_at 0x9d84, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FAD99
c3_at 0x9d87, 3, mov eax, dword [byte eax + 0x68] ; VA=005FAD9C
c3_at 0x9d8a, 5, call near 0x78a21c ; VA=005FAD9F
c3_at 0x9d8f, 1, pop ebp ; VA=005FADA4
c3_at 0x9d90, 3, ret 8 ; VA=005FADA5
c3_at 0x9d93, 1, push ebp ; VA=005FADA8
c3_at 0x9d94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FADA9
c3_at 0x9d96, 5, call near 0x705944 ; VA=005FADAB
c3_at 0x9d9b, 5, call near 0x705dbc ; VA=005FADB0
c3_at 0x9da0, 3, mov edx, dword [byte ebp + 8] ; VA=005FADB5
c3_at 0x9da3, 5, call near 0x78f90c ; VA=005FADB8
c3_at 0x9da8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FADBD
c3_at 0x9daa, 2, je short 0x5fadcc ; VA=005FADBF
c3_at 0x9dac, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FADC1
c3_at 0x9daf, 3, mov eax, dword [byte eax + 0x68] ; VA=005FADC4
c3_at 0x9db2, 5, call near 0x78a1bc ; VA=005FADC7
c3_at 0x9db7, 1, pop ebp ; VA=005FADCC
c3_at 0x9db8, 3, ret 8 ; VA=005FADCD
c3_at 0x9dbb, 1, push ebp ; VA=005FADD0
c3_at 0x9dbc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FADD1
c3_at 0x9dbe, 1, pop ebp ; VA=005FADD3
c3_at 0x9dbf, 3, ret 0xc ; VA=005FADD4
opaque 0x9dc2, 0x1fa1d7, 0x1
c3_at 0x9dc3, 1, push ebp ; VA=005FADD8
c3_at 0x9dc4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FADD9
c3_at 0x9dc6, 1, pop ebp ; VA=005FADDB
c3_at 0x9dc7, 3, ret 4 ; VA=005FADDC
opaque 0x9dca, 0x1fa1df, 0x1
c3_at 0x9dcb, 1, push ebp ; VA=005FADE0
c3_at 0x9dcc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FADE1
c3_at 0x9dce, 2, push strict byte 0 ; VA=005FADE3
c3_at 0x9dd0, 2, push strict byte 0 ; VA=005FADE5
c3_at 0x9dd2, 3, mov eax, dword [byte ebp + 0xc] ; VA=005FADE7
c3_at 0x9dd5, 1, push eax ; VA=005FADEA
c3_at 0x9dd6, 3, mov eax, dword [byte ebp + 8] ; VA=005FADEB
c3_at 0x9dd9, 1, push eax ; VA=005FADEE
c3_at 0x9dda, 5, push strict dword 0x8001 ; VA=005FADEF
c3_at 0x9ddf, 5, call near 0x408efc ; VA=005FADF4
c3_at 0x9de4, 1, pop ebp ; VA=005FADF9
c3_at 0x9de5, 3, ret 8 ; VA=005FADFA
opaque 0x9de8, 0x1fa1fd, 0x3
c3_at 0x9deb, 1, push ebp ; VA=005FAE00
c3_at 0x9dec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FAE01
c3_at 0x9dee, 3, add esp, strict byte -0x1c ; VA=005FAE03
c3_at 0x9df1, 1, push ebx ; VA=005FAE06
c3_at 0x9df2, 1, push esi ; VA=005FAE07
c3_at 0x9df3, 1, push edi ; VA=005FAE08
c3_at 0x9df4, 3, mov ebx, dword [byte ebp + 0xc] ; VA=005FAE09
c3_at 0x9df7, 3, lea edx, [byte ebp - 8] ; VA=005FAE0C
c3_at 0x9dfa, 5, mov eax, dword [dword 0x8fcc3c] ; VA=005FAE0F
c3_at 0x9dff, 2, mov eax, dword [eax] ; VA=005FAE14
c3_at 0x9e01, 5, call near 0x496c34 ; VA=005FAE16
c3_at 0x9e06, 3, mov eax, dword [byte ebp - 8] ; VA=005FAE1B
c3_at 0x9e09, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FAE1E
c3_at 0x9e0b, 3, shl eax, strict byte 0x10 ; VA=005FAE20
c3_at 0x9e0e, 2, c3rr 0x2b, eax, edx ; sub eax, edx ; VA=005FAE23
c3_at 0x9e10, 3, mov dword [byte ebp - 0xc], eax ; VA=005FAE25
c3_at 0x9e13, 3, fild dword [byte ebp - 0xc] ; VA=005FAE28
c3_at 0x9e16, 3, db 0xdb,0x7d,0xe8 ; VA=005FAE2B OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x9e19, 1, wait ; VA=005FAE2E
c3_at 0x9e1a, 5, mov eax, dword [dword 0x8fcd5c] ; VA=005FAE2F
c3_at 0x9e1f, 2, mov eax, dword [eax] ; VA=005FAE34
c3_at 0x9e21, 5, call near 0x47a1d0 ; VA=005FAE36
c3_at 0x9e26, 3, mov dword [byte ebp - 0x1c], eax ; VA=005FAE3B
c3_at 0x9e29, 3, fild dword [byte ebp - 0x1c] ; VA=005FAE3E
c3_at 0x9e2c, 3, db 0xdb,0x6d,0xe8 ; VA=005FAE41 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x9e2f, 2, fdivrp st1 ; VA=005FAE44
c3_at 0x9e31, 3, add esp, strict byte -4 ; VA=005FAE46
c3_at 0x9e34, 3, fstp dword [esp] ; VA=005FAE49
c3_at 0x9e37, 1, wait ; VA=005FAE4C
c3_at 0x9e38, 5, call near 0x4a6a5c ; VA=005FAE4D
c3_at 0x9e3d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=005FAE52
c3_at 0x9e3f, 3, lea edx, [byte ebp - 8] ; VA=005FAE54
c3_at 0x9e42, 5, mov eax, dword [dword 0x8fcc3c] ; VA=005FAE57
c3_at 0x9e47, 2, mov eax, dword [eax] ; VA=005FAE5C
c3_at 0x9e49, 5, call near 0x496c34 ; VA=005FAE5E
c3_at 0x9e4e, 3, mov eax, dword [byte ebp - 4] ; VA=005FAE63
c3_at 0x9e51, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FAE66
c3_at 0x9e53, 3, shl eax, strict byte 0x10 ; VA=005FAE68
c3_at 0x9e56, 2, c3rr 0x2b, eax, edx ; sub eax, edx ; VA=005FAE6B
c3_at 0x9e58, 3, mov dword [byte ebp - 0xc], eax ; VA=005FAE6D
c3_at 0x9e5b, 3, fild dword [byte ebp - 0xc] ; VA=005FAE70
c3_at 0x9e5e, 3, db 0xdb,0x7d,0xe8 ; VA=005FAE73 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x9e61, 1, wait ; VA=005FAE76
c3_at 0x9e62, 5, mov eax, dword [dword 0x8fcd5c] ; VA=005FAE77
c3_at 0x9e67, 2, mov eax, dword [eax] ; VA=005FAE7C
c3_at 0x9e69, 5, call near 0x47a1c4 ; VA=005FAE7E
c3_at 0x9e6e, 3, mov dword [byte ebp - 0x1c], eax ; VA=005FAE83
c3_at 0x9e71, 3, fild dword [byte ebp - 0x1c] ; VA=005FAE86
c3_at 0x9e74, 3, db 0xdb,0x6d,0xe8 ; VA=005FAE89 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0x9e77, 2, fdivrp st1 ; VA=005FAE8C
c3_at 0x9e79, 3, add esp, strict byte -4 ; VA=005FAE8E
c3_at 0x9e7c, 3, fstp dword [esp] ; VA=005FAE91
c3_at 0x9e7f, 1, wait ; VA=005FAE94
c3_at 0x9e80, 5, call near 0x4a6a5c ; VA=005FAE95
c3_at 0x9e85, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=005FAE9A
c3_at 0x9e87, 3, mov eax, dword [byte ebp + 8] ; VA=005FAE9C
c3_at 0x9e8a, 3, sub eax, strict byte 1 ; VA=005FAE9F
c3_at 0x9e8d, 2, jb short 0x5faeae ; VA=005FAEA2
c3_at 0x9e8f, 2, je short 0x5faee2 ; VA=005FAEA4
c3_at 0x9e91, 1, dec eax ; VA=005FAEA6
c3_at 0x9e92, 2, je short 0x5faf16 ; VA=005FAEA7
c3_at 0x9e94, 5, jmp near 0x5faf48 ; VA=005FAEA9
c3_at 0x9e99, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FAEAE
c3_at 0x9e9b, 2, je short 0x5faeb7 ; VA=005FAEB0
c3_at 0x9e9d, 3, cmp ebx, strict byte 1 ; VA=005FAEB2
c3_at 0x9ea0, 2, jne short 0x5faec7 ; VA=005FAEB5
c3_at 0x9ea2, 2, push strict byte 0 ; VA=005FAEB7
c3_at 0x9ea4, 2, push strict byte 0 ; VA=005FAEB9
c3_at 0x9ea6, 1, push edi ; VA=005FAEBB
c3_at 0x9ea7, 1, push esi ; VA=005FAEBC
c3_at 0x9ea8, 5, push strict dword 0x8002 ; VA=005FAEBD
c3_at 0x9ead, 5, call near 0x408efc ; VA=005FAEC2
c3_at 0x9eb2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FAEC7
c3_at 0x9eb4, 2, je short 0x5faed0 ; VA=005FAEC9
c3_at 0x9eb6, 3, cmp ebx, strict byte 2 ; VA=005FAECB
c3_at 0x9eb9, 2, jne short 0x5faf48 ; VA=005FAECE
c3_at 0x9ebb, 2, push strict byte 0 ; VA=005FAED0
c3_at 0x9ebd, 2, push strict byte 0 ; VA=005FAED2
c3_at 0x9ebf, 1, push edi ; VA=005FAED4
c3_at 0x9ec0, 1, push esi ; VA=005FAED5
c3_at 0x9ec1, 5, push strict dword 0x8004 ; VA=005FAED6
c3_at 0x9ec6, 5, call near 0x408efc ; VA=005FAEDB
c3_at 0x9ecb, 2, jmp short 0x5faf48 ; VA=005FAEE0
c3_at 0x9ecd, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FAEE2
c3_at 0x9ecf, 2, je short 0x5faeeb ; VA=005FAEE4
c3_at 0x9ed1, 3, cmp ebx, strict byte 1 ; VA=005FAEE6
c3_at 0x9ed4, 2, jne short 0x5faefb ; VA=005FAEE9
c3_at 0x9ed6, 2, push strict byte 0 ; VA=005FAEEB
c3_at 0x9ed8, 2, push strict byte 0 ; VA=005FAEED
c3_at 0x9eda, 1, push edi ; VA=005FAEEF
c3_at 0x9edb, 1, push esi ; VA=005FAEF0
c3_at 0x9edc, 5, push strict dword 0x8008 ; VA=005FAEF1
c3_at 0x9ee1, 5, call near 0x408efc ; VA=005FAEF6
c3_at 0x9ee6, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FAEFB
c3_at 0x9ee8, 2, je short 0x5faf04 ; VA=005FAEFD
c3_at 0x9eea, 3, cmp ebx, strict byte 2 ; VA=005FAEFF
c3_at 0x9eed, 2, jne short 0x5faf48 ; VA=005FAF02
c3_at 0x9eef, 2, push strict byte 0 ; VA=005FAF04
c3_at 0x9ef1, 2, push strict byte 0 ; VA=005FAF06
c3_at 0x9ef3, 1, push edi ; VA=005FAF08
c3_at 0x9ef4, 1, push esi ; VA=005FAF09
c3_at 0x9ef5, 5, push strict dword 0x8010 ; VA=005FAF0A
c3_at 0x9efa, 5, call near 0x408efc ; VA=005FAF0F
c3_at 0x9eff, 2, jmp short 0x5faf48 ; VA=005FAF14
c3_at 0x9f01, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FAF16
c3_at 0x9f03, 2, je short 0x5faf1f ; VA=005FAF18
c3_at 0x9f05, 3, cmp ebx, strict byte 1 ; VA=005FAF1A
c3_at 0x9f08, 2, jne short 0x5faf2f ; VA=005FAF1D
c3_at 0x9f0a, 2, push strict byte 0 ; VA=005FAF1F
c3_at 0x9f0c, 2, push strict byte 0 ; VA=005FAF21
c3_at 0x9f0e, 1, push edi ; VA=005FAF23
c3_at 0x9f0f, 1, push esi ; VA=005FAF24
c3_at 0x9f10, 5, push strict dword 0x8020 ; VA=005FAF25
c3_at 0x9f15, 5, call near 0x408efc ; VA=005FAF2A
c3_at 0x9f1a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FAF2F
c3_at 0x9f1c, 2, je short 0x5faf38 ; VA=005FAF31
c3_at 0x9f1e, 3, cmp ebx, strict byte 2 ; VA=005FAF33
c3_at 0x9f21, 2, jne short 0x5faf48 ; VA=005FAF36
c3_at 0x9f23, 2, push strict byte 0 ; VA=005FAF38
c3_at 0x9f25, 2, push strict byte 0 ; VA=005FAF3A
c3_at 0x9f27, 1, push edi ; VA=005FAF3C
c3_at 0x9f28, 1, push esi ; VA=005FAF3D
c3_at 0x9f29, 5, push strict dword 0x8040 ; VA=005FAF3E
c3_at 0x9f2e, 5, call near 0x408efc ; VA=005FAF43
c3_at 0x9f33, 1, pop edi ; VA=005FAF48
c3_at 0x9f34, 1, pop esi ; VA=005FAF49
c3_at 0x9f35, 1, pop ebx ; VA=005FAF4A
c3_at 0x9f36, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005FAF4B
c3_at 0x9f38, 1, pop ebp ; VA=005FAF4D
c3_at 0x9f39, 3, ret 8 ; VA=005FAF4E
opaque 0x9f3c, 0x1fa351, 0x3
c3_at 0x9f3f, 1, push ebp ; VA=005FAF54
c3_at 0x9f40, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FAF55
c3_at 0x9f42, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FAF57
c3_at 0x9f44, 3, mov eax, dword [byte ebp + 8] ; VA=005FAF59
c3_at 0x9f47, 5, call near 0x5f9f3c ; VA=005FAF5C
c3_at 0x9f4c, 1, pop ebp ; VA=005FAF61
c3_at 0x9f4d, 3, ret 4 ; VA=005FAF62
opaque 0x9f50, 0x1fa365, 0x3
c3_at 0x9f53, 1, push ebp ; VA=005FAF68
c3_at 0x9f54, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FAF69
c3_at 0x9f56, 3, add esp, strict byte -8 ; VA=005FAF6B
c3_at 0x9f59, 1, push ebx ; VA=005FAF6E
c3_at 0x9f5a, 1, push esi ; VA=005FAF6F
c3_at 0x9f5b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FAF70
c3_at 0x9f5d, 3, mov dword [byte ebp - 8], eax ; VA=005FAF72
c3_at 0x9f60, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FAF75
c3_at 0x9f62, 1, push ebp ; VA=005FAF77
c3_at 0x9f63, 5, push strict dword 0x5fb17c ; VA=005FAF78
c3_at 0x9f68, 3, push dword fs:[eax] ; VA=005FAF7D
c3_at 0x9f6b, 3, mov dword fs:[eax], esp ; VA=005FAF80
c3_at 0x9f6e, 3, lea eax, [byte ebp - 1] ; VA=005FAF83
c3_at 0x9f71, 1, push eax ; VA=005FAF86
c3_at 0x9f72, 3, lea ecx, [byte ebp - 2] ; VA=005FAF87
c3_at 0x9f75, 3, mov edx, dword [byte ebp + 8] ; VA=005FAF8A
c3_at 0x9f78, 5, mov eax, dword [dword 0x5a2184] ; VA=005FAF8D
c3_at 0x9f7d, 5, call near 0x5a261c ; VA=005FAF92
c3_at 0x9f82, 2, c3rr 0x84, al, al ; test al, al ; VA=005FAF97
c3_at 0x9f84, 6, je near 0x5fb166 ; VA=005FAF99
c3_at 0x9f8a, 2, push strict byte 0 ; VA=005FAF9F
c3_at 0x9f8c, 2, push strict byte 2 ; VA=005FAFA1
c3_at 0x9f8e, 2, push strict byte 0 ; VA=005FAFA3
c3_at 0x9f90, 2, push strict byte 1 ; VA=005FAFA5
c3_at 0x9f92, 5, call near 0x408c4c ; VA=005FAFA7
c3_at 0x9f97, 1, push eax ; VA=005FAFAC
c3_at 0x9f98, 2, push strict byte 1 ; VA=005FAFAD
c3_at 0x9f9a, 5, call near 0x408ef4 ; VA=005FAFAF
c3_at 0x9f9f, 2, push strict byte 0 ; VA=005FAFB4
c3_at 0x9fa1, 2, push strict byte 2 ; VA=005FAFB6
c3_at 0x9fa3, 2, push strict byte 0 ; VA=005FAFB8
c3_at 0x9fa5, 2, push strict byte 2 ; VA=005FAFBA
c3_at 0x9fa7, 5, call near 0x408c4c ; VA=005FAFBC
c3_at 0x9fac, 1, push eax ; VA=005FAFC1
c3_at 0x9fad, 2, push strict byte 2 ; VA=005FAFC2
c3_at 0x9faf, 5, call near 0x408ef4 ; VA=005FAFC4
c3_at 0x9fb4, 2, push strict byte 0 ; VA=005FAFC9
c3_at 0x9fb6, 2, push strict byte 2 ; VA=005FAFCB
c3_at 0x9fb8, 2, push strict byte 0 ; VA=005FAFCD
c3_at 0x9fba, 2, push strict byte 4 ; VA=005FAFCF
c3_at 0x9fbc, 5, call near 0x408c4c ; VA=005FAFD1
c3_at 0x9fc1, 1, push eax ; VA=005FAFD6
c3_at 0x9fc2, 2, push strict byte 4 ; VA=005FAFD7
c3_at 0x9fc4, 5, call near 0x408ef4 ; VA=005FAFD9
c3_at 0x9fc9, 2, push strict byte 0 ; VA=005FAFDE
c3_at 0x9fcb, 2, push strict byte 2 ; VA=005FAFE0
c3_at 0x9fcd, 2, push strict byte 0 ; VA=005FAFE2
c3_at 0x9fcf, 2, push strict byte 0x10 ; VA=005FAFE4
c3_at 0x9fd1, 5, call near 0x408c4c ; VA=005FAFE6
c3_at 0x9fd6, 1, push eax ; VA=005FAFEB
c3_at 0x9fd7, 2, push strict byte 0x10 ; VA=005FAFEC
c3_at 0x9fd9, 5, call near 0x408ef4 ; VA=005FAFEE
c3_at 0x9fde, 2, push strict byte 0 ; VA=005FAFF3
c3_at 0x9fe0, 2, push strict byte 2 ; VA=005FAFF5
c3_at 0x9fe2, 2, push strict byte 0 ; VA=005FAFF7
c3_at 0x9fe4, 2, push strict byte 0x11 ; VA=005FAFF9
c3_at 0x9fe6, 5, call near 0x408c4c ; VA=005FAFFB
c3_at 0x9feb, 1, push eax ; VA=005FB000
c3_at 0x9fec, 2, push strict byte 0x11 ; VA=005FB001
c3_at 0x9fee, 5, call near 0x408ef4 ; VA=005FB003
c3_at 0x9ff3, 2, push strict byte 0 ; VA=005FB008
c3_at 0x9ff5, 2, push strict byte 2 ; VA=005FB00A
c3_at 0x9ff7, 2, push strict byte 0 ; VA=005FB00C
c3_at 0x9ff9, 2, push strict byte 0x12 ; VA=005FB00E
c3_at 0x9ffb, 5, call near 0x408c4c ; VA=005FB010
c3_at 0xa000, 1, push eax ; VA=005FB015
c3_at 0xa001, 2, push strict byte 0x12 ; VA=005FB016
c3_at 0xa003, 5, call near 0x408ef4 ; VA=005FB018
c3_at 0xa008, 4, test byte [byte ebp - 2], strict byte 8 ; VA=005FB01D
c3_at 0xa00c, 2, je short 0x5fb030 ; VA=005FB021
c3_at 0xa00e, 2, push strict byte 0 ; VA=005FB023
c3_at 0xa010, 2, push strict byte 0 ; VA=005FB025
c3_at 0xa012, 2, push strict byte 0 ; VA=005FB027
c3_at 0xa014, 2, push strict byte 1 ; VA=005FB029
c3_at 0xa016, 5, call near 0x408ef4 ; VA=005FB02B
c3_at 0xa01b, 4, test byte [byte ebp - 2], strict byte 0x10 ; VA=005FB030
c3_at 0xa01f, 2, je short 0x5fb043 ; VA=005FB034
c3_at 0xa021, 2, push strict byte 0 ; VA=005FB036
c3_at 0xa023, 2, push strict byte 0 ; VA=005FB038
c3_at 0xa025, 2, push strict byte 0 ; VA=005FB03A
c3_at 0xa027, 2, push strict byte 2 ; VA=005FB03C
c3_at 0xa029, 5, call near 0x408ef4 ; VA=005FB03E
c3_at 0xa02e, 4, test byte [byte ebp - 2], strict byte 0x20 ; VA=005FB043
c3_at 0xa032, 2, je short 0x5fb056 ; VA=005FB047
c3_at 0xa034, 2, push strict byte 0 ; VA=005FB049
c3_at 0xa036, 2, push strict byte 0 ; VA=005FB04B
c3_at 0xa038, 2, push strict byte 0 ; VA=005FB04D
c3_at 0xa03a, 2, push strict byte 4 ; VA=005FB04F
c3_at 0xa03c, 5, call near 0x408ef4 ; VA=005FB051
c3_at 0xa041, 4, test byte [byte ebp - 2], strict byte 1 ; VA=005FB056
c3_at 0xa045, 2, je short 0x5fb069 ; VA=005FB05A
c3_at 0xa047, 2, push strict byte 0 ; VA=005FB05C
c3_at 0xa049, 2, push strict byte 0 ; VA=005FB05E
c3_at 0xa04b, 2, push strict byte 0 ; VA=005FB060
c3_at 0xa04d, 2, push strict byte 0x10 ; VA=005FB062
c3_at 0xa04f, 5, call near 0x408ef4 ; VA=005FB064
c3_at 0xa054, 4, test byte [byte ebp - 2], strict byte 4 ; VA=005FB069
c3_at 0xa058, 2, je short 0x5fb07c ; VA=005FB06D
c3_at 0xa05a, 2, push strict byte 0 ; VA=005FB06F
c3_at 0xa05c, 2, push strict byte 0 ; VA=005FB071
c3_at 0xa05e, 2, push strict byte 0 ; VA=005FB073
c3_at 0xa060, 2, push strict byte 0x11 ; VA=005FB075
c3_at 0xa062, 5, call near 0x408ef4 ; VA=005FB077
c3_at 0xa067, 4, test byte [byte ebp - 2], strict byte 2 ; VA=005FB07C
c3_at 0xa06b, 2, je short 0x5fb08f ; VA=005FB080
c3_at 0xa06d, 2, push strict byte 0 ; VA=005FB082
c3_at 0xa06f, 2, push strict byte 0 ; VA=005FB084
c3_at 0xa071, 2, push strict byte 0 ; VA=005FB086
c3_at 0xa073, 2, push strict byte 0x12 ; VA=005FB088
c3_at 0xa075, 5, call near 0x408ef4 ; VA=005FB08A
c3_at 0xa07a, 3, lea eax, [byte ebp - 8] ; VA=005FB08F
c3_at 0xa07d, 3, mov dl, byte [byte ebp - 1] ; VA=005FB092
c3_at 0xa080, 5, call near 0x4055e8 ; VA=005FB095
c3_at 0xa085, 3, mov edx, dword [byte ebp - 8] ; VA=005FB09A
c3_at 0xa088, 5, mov eax, dword [dword 0x5a2184] ; VA=005FB09D
c3_at 0xa08d, 5, call near 0x5a2340 ; VA=005FB0A2
c3_at 0xa092, 3, movzx esi, ax ; VA=005FB0A7
c3_at 0xa095, 2, push strict byte 0 ; VA=005FB0AA
c3_at 0xa097, 2, push strict byte 0 ; VA=005FB0AC
c3_at 0xa099, 2, push strict byte 0x20 ; VA=005FB0AE
c3_at 0xa09b, 2, c3rr 0x8b, ebx, esi ; mov ebx, esi ; VA=005FB0B0
c3_at 0xa09d, 1, push ebx ; VA=005FB0B2
c3_at 0xa09e, 5, call near 0x408ef4 ; VA=005FB0B3
c3_at 0xa0a3, 2, push strict byte 0 ; VA=005FB0B8
c3_at 0xa0a5, 2, push strict byte 2 ; VA=005FB0BA
c3_at 0xa0a7, 2, push strict byte 0x20 ; VA=005FB0BC
c3_at 0xa0a9, 1, push ebx ; VA=005FB0BE
c3_at 0xa0aa, 5, call near 0x408ef4 ; VA=005FB0BF
c3_at 0xa0af, 4, test byte [byte ebp - 2], strict byte 8 ; VA=005FB0C4
c3_at 0xa0b3, 2, je short 0x5fb0df ; VA=005FB0C8
c3_at 0xa0b5, 2, push strict byte 0 ; VA=005FB0CA
c3_at 0xa0b7, 2, push strict byte 2 ; VA=005FB0CC
c3_at 0xa0b9, 2, push strict byte 0 ; VA=005FB0CE
c3_at 0xa0bb, 2, push strict byte 1 ; VA=005FB0D0
c3_at 0xa0bd, 5, call near 0x408c4c ; VA=005FB0D2
c3_at 0xa0c2, 1, push eax ; VA=005FB0D7
c3_at 0xa0c3, 2, push strict byte 1 ; VA=005FB0D8
c3_at 0xa0c5, 5, call near 0x408ef4 ; VA=005FB0DA
c3_at 0xa0ca, 4, test byte [byte ebp - 2], strict byte 0x10 ; VA=005FB0DF
c3_at 0xa0ce, 2, je short 0x5fb0fa ; VA=005FB0E3
c3_at 0xa0d0, 2, push strict byte 0 ; VA=005FB0E5
c3_at 0xa0d2, 2, push strict byte 2 ; VA=005FB0E7
c3_at 0xa0d4, 2, push strict byte 0 ; VA=005FB0E9
c3_at 0xa0d6, 2, push strict byte 2 ; VA=005FB0EB
c3_at 0xa0d8, 5, call near 0x408c4c ; VA=005FB0ED
c3_at 0xa0dd, 1, push eax ; VA=005FB0F2
c3_at 0xa0de, 2, push strict byte 2 ; VA=005FB0F3
c3_at 0xa0e0, 5, call near 0x408ef4 ; VA=005FB0F5
c3_at 0xa0e5, 4, test byte [byte ebp - 2], strict byte 0x20 ; VA=005FB0FA
c3_at 0xa0e9, 2, je short 0x5fb115 ; VA=005FB0FE
c3_at 0xa0eb, 2, push strict byte 0 ; VA=005FB100
c3_at 0xa0ed, 2, push strict byte 2 ; VA=005FB102
c3_at 0xa0ef, 2, push strict byte 0 ; VA=005FB104
c3_at 0xa0f1, 2, push strict byte 4 ; VA=005FB106
c3_at 0xa0f3, 5, call near 0x408c4c ; VA=005FB108
c3_at 0xa0f8, 1, push eax ; VA=005FB10D
c3_at 0xa0f9, 2, push strict byte 4 ; VA=005FB10E
c3_at 0xa0fb, 5, call near 0x408ef4 ; VA=005FB110
c3_at 0xa100, 4, test byte [byte ebp - 2], strict byte 1 ; VA=005FB115
c3_at 0xa104, 2, je short 0x5fb130 ; VA=005FB119
c3_at 0xa106, 2, push strict byte 0 ; VA=005FB11B
c3_at 0xa108, 2, push strict byte 2 ; VA=005FB11D
c3_at 0xa10a, 2, push strict byte 0 ; VA=005FB11F
c3_at 0xa10c, 2, push strict byte 0x10 ; VA=005FB121
c3_at 0xa10e, 5, call near 0x408c4c ; VA=005FB123
c3_at 0xa113, 1, push eax ; VA=005FB128
c3_at 0xa114, 2, push strict byte 0x10 ; VA=005FB129
c3_at 0xa116, 5, call near 0x408ef4 ; VA=005FB12B
c3_at 0xa11b, 4, test byte [byte ebp - 2], strict byte 4 ; VA=005FB130
c3_at 0xa11f, 2, je short 0x5fb14b ; VA=005FB134
c3_at 0xa121, 2, push strict byte 0 ; VA=005FB136
c3_at 0xa123, 2, push strict byte 2 ; VA=005FB138
c3_at 0xa125, 2, push strict byte 0 ; VA=005FB13A
c3_at 0xa127, 2, push strict byte 0x11 ; VA=005FB13C
c3_at 0xa129, 5, call near 0x408c4c ; VA=005FB13E
c3_at 0xa12e, 1, push eax ; VA=005FB143
c3_at 0xa12f, 2, push strict byte 0x11 ; VA=005FB144
c3_at 0xa131, 5, call near 0x408ef4 ; VA=005FB146
c3_at 0xa136, 4, test byte [byte ebp - 2], strict byte 2 ; VA=005FB14B
c3_at 0xa13a, 2, je short 0x5fb166 ; VA=005FB14F
c3_at 0xa13c, 2, push strict byte 0 ; VA=005FB151
c3_at 0xa13e, 2, push strict byte 2 ; VA=005FB153
c3_at 0xa140, 2, push strict byte 0 ; VA=005FB155
c3_at 0xa142, 2, push strict byte 0x12 ; VA=005FB157
c3_at 0xa144, 5, call near 0x408c4c ; VA=005FB159
c3_at 0xa149, 1, push eax ; VA=005FB15E
c3_at 0xa14a, 2, push strict byte 0x12 ; VA=005FB15F
c3_at 0xa14c, 5, call near 0x408ef4 ; VA=005FB161
c3_at 0xa151, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FB166
c3_at 0xa153, 1, pop edx ; VA=005FB168
c3_at 0xa154, 1, pop ecx ; VA=005FB169
c3_at 0xa155, 1, pop ecx ; VA=005FB16A
c3_at 0xa156, 3, mov dword fs:[eax], edx ; VA=005FB16B
c3_at 0xa159, 5, push strict dword 0x5fb183 ; VA=005FB16E
c3_at 0xa15e, 3, lea eax, [byte ebp - 8] ; VA=005FB173
c3_at 0xa161, 5, call near 0x405400 ; VA=005FB176
c3_at 0xa166, 1, ret ; VA=005FB17B
c3_at 0xa167, 5, jmp near 0x404d1c ; VA=005FB17C
c3_at 0xa16c, 2, jmp short 0x5fb173 ; VA=005FB181
c3_at 0xa16e, 1, pop esi ; VA=005FB183
c3_at 0xa16f, 1, pop ebx ; VA=005FB184
c3_at 0xa170, 1, pop ecx ; VA=005FB185
c3_at 0xa171, 1, pop ecx ; VA=005FB186
c3_at 0xa172, 1, pop ebp ; VA=005FB187
c3_at 0xa173, 3, ret 4 ; VA=005FB188
opaque 0xa176, 0x1fa58b, 0x1
c3_at 0xa177, 1, push ebp ; VA=005FB18C
c3_at 0xa178, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB18D
c3_at 0xa17a, 1, pop ebp ; VA=005FB18F
c3_at 0xa17b, 3, ret 4 ; VA=005FB190
opaque 0xa17e, 0x1fa593, 0x1
c3_at 0xa17f, 1, push ebp ; VA=005FB194
c3_at 0xa180, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB195
c3_at 0xa182, 3, mov eax, dword [byte ebp + 0x10] ; VA=005FB197
c3_at 0xa185, 1, push eax ; VA=005FB19A
c3_at 0xa186, 5, call near 0x5face0 ; VA=005FB19B
c3_at 0xa18b, 3, mov ecx, dword [byte ebp + 0xc] ; VA=005FB1A0
c3_at 0xa18e, 3, mov edx, dword [byte ebp + 8] ; VA=005FB1A3
c3_at 0xa191, 5, call near 0x5fa5d8 ; VA=005FB1A6
c3_at 0xa196, 1, pop ebp ; VA=005FB1AB
c3_at 0xa197, 3, ret 0xc ; VA=005FB1AC
opaque 0xa19a, 0x1fa5af, 0x1
c3_at 0xa19b, 1, push ebp ; VA=005FB1B0
c3_at 0xa19c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB1B1
c3_at 0xa19e, 5, call near 0x5face0 ; VA=005FB1B3
c3_at 0xa1a3, 5, call near 0x5fa69c ; VA=005FB1B8
c3_at 0xa1a8, 5, call near 0x5face0 ; VA=005FB1BD
c3_at 0xa1ad, 3, mov edx, dword [byte ebp + 8] ; VA=005FB1C2
c3_at 0xa1b0, 5, call near 0x48bb64 ; VA=005FB1C5
c3_at 0xa1b5, 5, push strict dword 0x5fb1e8 ; VA=005FB1CA
c3_at 0xa1ba, 5, push strict dword 0x5fb1f8 ; VA=005FB1CF
c3_at 0xa1bf, 5, call near 0x5fb1fc ; VA=005FB1D4
c3_at 0xa1c4, 1, pop ebp ; VA=005FB1D9
c3_at 0xa1c5, 3, ret 4 ; VA=005FB1DA
opaque 0xa1c8, 0x1fa5dd, 0x1f
c3_at 0xa1e7, 1, push ebp ; VA=005FB1FC
c3_at 0xa1e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB1FD
c3_at 0xa1ea, 1, push ebx ; VA=005FB1FF
c3_at 0xa1eb, 3, mov ebx, dword [byte ebp + 8] ; VA=005FB200
c3_at 0xa1ee, 5, call near 0x5face0 ; VA=005FB203
c3_at 0xa1f3, 6, mov eax, dword [dword eax + 0x2fc] ; VA=005FB208
c3_at 0xa1f9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FB20E
c3_at 0xa1fb, 5, call near 0x48bb64 ; VA=005FB210
c3_at 0xa200, 5, call near 0x5face0 ; VA=005FB215
c3_at 0xa205, 6, mov eax, dword [dword eax + 0x2fc] ; VA=005FB21A
c3_at 0xa20b, 1, push eax ; VA=005FB220
c3_at 0xa20c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FB221
c3_at 0xa20e, 3, setne dl ; VA=005FB223
c3_at 0xa211, 1, pop eax ; VA=005FB226
c3_at 0xa212, 5, call near 0x48ba54 ; VA=005FB227
c3_at 0xa217, 5, call near 0x5face0 ; VA=005FB22C
c3_at 0xa21c, 6, mov eax, dword [dword eax + 0x300] ; VA=005FB231
c3_at 0xa222, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FB237
c3_at 0xa225, 5, call near 0x48bb64 ; VA=005FB23A
c3_at 0xa22a, 5, call near 0x5face0 ; VA=005FB23F
c3_at 0xa22f, 6, mov eax, dword [dword eax + 0x300] ; VA=005FB244
c3_at 0xa235, 1, push eax ; VA=005FB24A
c3_at 0xa236, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FB24B
c3_at 0xa238, 3, setne dl ; VA=005FB24D
c3_at 0xa23b, 1, pop eax ; VA=005FB250
c3_at 0xa23c, 5, call near 0x48ba54 ; VA=005FB251
c3_at 0xa241, 1, pop ebx ; VA=005FB256
c3_at 0xa242, 1, pop ebp ; VA=005FB257
c3_at 0xa243, 3, ret 8 ; VA=005FB258
opaque 0xa246, 0x1fa65b, 0x1
c3_at 0xa247, 5, call near 0x5face0 ; VA=005FB25C
c3_at 0xa24c, 5, call near 0x5fa6c8 ; VA=005FB261
c3_at 0xa251, 1, ret ; VA=005FB266
opaque 0xa252, 0x1fa667, 0x1
c3_at 0xa253, 1, push ebp ; VA=005FB268
c3_at 0xa254, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB269
c3_at 0xa256, 5, call near 0x5face0 ; VA=005FB26B
c3_at 0xa25b, 3, mov ecx, dword [byte ebp + 8] ; VA=005FB270
c3_at 0xa25e, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FB273
c3_at 0xa261, 5, call near 0x5fa61c ; VA=005FB276
c3_at 0xa266, 1, pop ebp ; VA=005FB27B
c3_at 0xa267, 3, ret 8 ; VA=005FB27C
opaque 0xa26a, 0x1fa67f, 0x1
c3_at 0xa26b, 1, push ebp ; VA=005FB280
c3_at 0xa26c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB281
c3_at 0xa26e, 5, call near 0x5face0 ; VA=005FB283
c3_at 0xa273, 3, mov edx, dword [byte ebp + 8] ; VA=005FB288
c3_at 0xa276, 5, call near 0x5fac34 ; VA=005FB28B
c3_at 0xa27b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FB290
c3_at 0xa27d, 3, setne al ; VA=005FB292
c3_at 0xa280, 1, pop ebp ; VA=005FB295
c3_at 0xa281, 3, ret 4 ; VA=005FB296
opaque 0xa284, 0x1fa699, 0x3
c3_at 0xa287, 1, push ebp ; VA=005FB29C
c3_at 0xa288, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB29D
c3_at 0xa28a, 3, mov eax, dword [byte ebp + 0x10] ; VA=005FB29F
c3_at 0xa28d, 1, push eax ; VA=005FB2A2
c3_at 0xa28e, 5, call near 0x5face0 ; VA=005FB2A3
c3_at 0xa293, 3, mov ecx, dword [byte ebp + 0xc] ; VA=005FB2A8
c3_at 0xa296, 3, mov edx, dword [byte ebp + 8] ; VA=005FB2AB
c3_at 0xa299, 5, call near 0x5fa86c ; VA=005FB2AE
c3_at 0xa29e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FB2B3
c3_at 0xa2a0, 3, setne al ; VA=005FB2B5
c3_at 0xa2a3, 1, pop ebp ; VA=005FB2B8
c3_at 0xa2a4, 3, ret 0xc ; VA=005FB2B9
c3_at 0xa2a7, 1, push ebp ; VA=005FB2BC
c3_at 0xa2a8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB2BD
c3_at 0xa2aa, 3, mov eax, dword [byte ebp + 8] ; VA=005FB2BF
c3_at 0xa2ad, 1, push eax ; VA=005FB2C2
c3_at 0xa2ae, 5, call near 0x5face0 ; VA=005FB2C3
c3_at 0xa2b3, 1, push eax ; VA=005FB2C8
c3_at 0xa2b4, 5, call near 0x5fac50 ; VA=005FB2C9
c3_at 0xa2b9, 2, mov al, strict byte 1 ; VA=005FB2CE
c3_at 0xa2bb, 1, pop ebp ; VA=005FB2D0
c3_at 0xa2bc, 3, ret 4 ; VA=005FB2D1
c3_at 0xa2bf, 1, push ebp ; VA=005FB2D4
c3_at 0xa2c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB2D5
c3_at 0xa2c2, 3, mov eax, dword [byte ebp + 8] ; VA=005FB2D7
c3_at 0xa2c5, 1, push eax ; VA=005FB2DA
c3_at 0xa2c6, 5, call near 0x5face0 ; VA=005FB2DB
c3_at 0xa2cb, 1, push eax ; VA=005FB2E0
c3_at 0xa2cc, 5, call near 0x5fab9c ; VA=005FB2E1
c3_at 0xa2d1, 2, mov al, strict byte 1 ; VA=005FB2E6
c3_at 0xa2d3, 1, pop ebp ; VA=005FB2E8
c3_at 0xa2d4, 3, ret 4 ; VA=005FB2E9
c3_at 0xa2d7, 5, call near 0x5f0a7c ; VA=005FB2EC
c3_at 0xa2dc, 5, call near 0x5f1210 ; VA=005FB2F1
c3_at 0xa2e1, 1, ret ; VA=005FB2F6
opaque 0xa2e2, 0x1fa6f7, 0x1
c3_at 0xa2e3, 5, call near 0x5f0a7c ; VA=005FB2F8
c3_at 0xa2e8, 5, call near 0x5f1244 ; VA=005FB2FD
c3_at 0xa2ed, 1, ret ; VA=005FB302
opaque 0xa2ee, 0x1fa703, 0x1
c3_at 0xa2ef, 5, call near 0x5f0a7c ; VA=005FB304
c3_at 0xa2f4, 5, call near 0x5f0da0 ; VA=005FB309
c3_at 0xa2f9, 1, ret ; VA=005FB30E
opaque 0xa2fa, 0x1fa70f, 0x1
c3_at 0xa2fb, 1, push ebp ; VA=005FB310
c3_at 0xa2fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB311
c3_at 0xa2fe, 5, call near 0x5f0a7c ; VA=005FB313
c3_at 0xa303, 3, mov edx, dword [byte ebp + 8] ; VA=005FB318
c3_at 0xa306, 5, call near 0x5f0d28 ; VA=005FB31B
c3_at 0xa30b, 1, pop ebp ; VA=005FB320
c3_at 0xa30c, 3, ret 4 ; VA=005FB321
c3_at 0xa30f, 1, push ebp ; VA=005FB324
c3_at 0xa310, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB325
c3_at 0xa312, 5, call near 0x5f0a7c ; VA=005FB327
c3_at 0xa317, 3, mov edx, dword [byte ebp + 8] ; VA=005FB32C
c3_at 0xa31a, 5, call near 0x5f0cc0 ; VA=005FB32F
c3_at 0xa31f, 1, pop ebp ; VA=005FB334
c3_at 0xa320, 3, ret 4 ; VA=005FB335
c3_at 0xa323, 1, push ebp ; VA=005FB338
c3_at 0xa324, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB339
c3_at 0xa326, 5, call near 0x5f0a7c ; VA=005FB33B
c3_at 0xa32b, 3, mov edx, dword [byte ebp + 8] ; VA=005FB340
c3_at 0xa32e, 5, call near 0x5f0d28 ; VA=005FB343
c3_at 0xa333, 5, call near 0x404574 ; VA=005FB348
c3_at 0xa338, 1, pop ebp ; VA=005FB34D
c3_at 0xa339, 3, ret 4 ; VA=005FB34E
opaque 0xa33c, 0x1fa751, 0x3
c3_at 0xa33f, 1, push ebp ; VA=005FB354
c3_at 0xa340, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB355
c3_at 0xa342, 3, mov eax, dword [byte ebp + 8] ; VA=005FB357
c3_at 0xa345, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FB35A
c3_at 0xa347, 2, je short 0x5fb363 ; VA=005FB35C
c3_at 0xa349, 5, call near 0x5f0a9c ; VA=005FB35E
c3_at 0xa34e, 1, pop ebp ; VA=005FB363
c3_at 0xa34f, 3, ret 4 ; VA=005FB364
opaque 0xa352, 0x1fa767, 0x1
c3_at 0xa353, 1, push ebp ; VA=005FB368
c3_at 0xa354, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB369
c3_at 0xa356, 3, mov eax, dword [byte ebp + 8] ; VA=005FB36B
c3_at 0xa359, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FB36E
c3_at 0xa35b, 2, je short 0x5fb377 ; VA=005FB370
c3_at 0xa35d, 5, call near 0x5f0ab0 ; VA=005FB372
c3_at 0xa362, 1, pop ebp ; VA=005FB377
c3_at 0xa363, 3, ret 4 ; VA=005FB378
opaque 0xa366, 0x1fa77b, 0x1
c3_at 0xa367, 1, ret ; VA=005FB37C
opaque 0xa368, 0x1fa77d, 0x3
c3_at 0xa36b, 1, ret ; VA=005FB380
opaque 0xa36c, 0x1fa781, 0x3
c3_at 0xa36f, 1, ret ; VA=005FB384
opaque 0xa370, 0x1fa785, 0x3
c3_at 0xa373, 5, call near 0x705944 ; VA=005FB388
c3_at 0xa378, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB38D
c3_at 0xa37b, 5, call near 0x7101f0 ; VA=005FB390
c3_at 0xa380, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB395
c3_at 0xa386, 3, mov al, byte [byte eax + 0x64] ; VA=005FB39B
c3_at 0xa389, 1, ret ; VA=005FB39E
opaque 0xa38a, 0x1fa79f, 0x1
c3_at 0xa38b, 1, push ebp ; VA=005FB3A0
c3_at 0xa38c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB3A1
c3_at 0xa38e, 5, call near 0x705944 ; VA=005FB3A3
c3_at 0xa393, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB3A8
c3_at 0xa396, 5, call near 0x7101f0 ; VA=005FB3AB
c3_at 0xa39b, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB3B0
c3_at 0xa3a1, 3, mov dl, byte [byte ebp + 8] ; VA=005FB3B6
c3_at 0xa3a4, 2, mov ecx, dword [eax] ; VA=005FB3B9
c3_at 0xa3a6, 3, call dword [byte ecx + 0x38] ; VA=005FB3BB
c3_at 0xa3a9, 1, pop ebp ; VA=005FB3BE
c3_at 0xa3aa, 3, ret 4 ; VA=005FB3BF
opaque 0xa3ad, 0x1fa7c2, 0x2
c3_at 0xa3af, 5, call near 0x705944 ; VA=005FB3C4
c3_at 0xa3b4, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB3C9
c3_at 0xa3b7, 5, call near 0x7101f0 ; VA=005FB3CC
c3_at 0xa3bc, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB3D1
c3_at 0xa3c2, 6, mov al, byte [dword eax + 0xd8] ; VA=005FB3D7
c3_at 0xa3c8, 1, ret ; VA=005FB3DD
opaque 0xa3c9, 0x1fa7de, 0x2
c3_at 0xa3cb, 1, push ebp ; VA=005FB3E0
c3_at 0xa3cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB3E1
c3_at 0xa3ce, 5, call near 0x705944 ; VA=005FB3E3
c3_at 0xa3d3, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB3E8
c3_at 0xa3d6, 5, call near 0x7101f0 ; VA=005FB3EB
c3_at 0xa3db, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB3F0
c3_at 0xa3e1, 3, mov dl, byte [byte ebp + 8] ; VA=005FB3F6
c3_at 0xa3e4, 6, mov byte [dword eax + 0xd8], dl ; VA=005FB3F9
c3_at 0xa3ea, 1, pop ebp ; VA=005FB3FF
c3_at 0xa3eb, 3, ret 4 ; VA=005FB400
opaque 0xa3ee, 0x1fa803, 0x1
c3_at 0xa3ef, 5, call near 0x705944 ; VA=005FB404
c3_at 0xa3f4, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB409
c3_at 0xa3f7, 5, call near 0x7101f0 ; VA=005FB40C
c3_at 0xa3fc, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB411
c3_at 0xa402, 6, mov al, byte [dword eax + 0xd9] ; VA=005FB417
c3_at 0xa408, 1, ret ; VA=005FB41D
opaque 0xa409, 0x1fa81e, 0x2
c3_at 0xa40b, 1, push ebp ; VA=005FB420
c3_at 0xa40c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB421
c3_at 0xa40e, 5, call near 0x705944 ; VA=005FB423
c3_at 0xa413, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB428
c3_at 0xa416, 5, call near 0x7101f0 ; VA=005FB42B
c3_at 0xa41b, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB430
c3_at 0xa421, 3, mov dl, byte [byte ebp + 8] ; VA=005FB436
c3_at 0xa424, 6, mov byte [dword eax + 0xd9], dl ; VA=005FB439
c3_at 0xa42a, 1, pop ebp ; VA=005FB43F
c3_at 0xa42b, 3, ret 4 ; VA=005FB440
opaque 0xa42e, 0x1fa843, 0x1
c3_at 0xa42f, 1, push ecx ; VA=005FB444
c3_at 0xa430, 5, call near 0x705944 ; VA=005FB445
c3_at 0xa435, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB44A
c3_at 0xa438, 5, call near 0x7101f0 ; VA=005FB44D
c3_at 0xa43d, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB452
c3_at 0xa443, 6, mov eax, dword [dword eax + 0xac] ; VA=005FB458
c3_at 0xa449, 3, mov dword [esp], eax ; VA=005FB45E
c3_at 0xa44c, 3, fld dword [esp] ; VA=005FB461
c3_at 0xa44f, 1, pop edx ; VA=005FB464
c3_at 0xa450, 1, ret ; VA=005FB465
opaque 0xa451, 0x1fa866, 0x2
c3_at 0xa453, 1, push ebp ; VA=005FB468
c3_at 0xa454, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB469
c3_at 0xa456, 3, push dword [byte ebp + 8] ; VA=005FB46B
c3_at 0xa459, 5, call near 0x705944 ; VA=005FB46E
c3_at 0xa45e, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB473
c3_at 0xa461, 5, call near 0x7101f0 ; VA=005FB476
c3_at 0xa466, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB47B
c3_at 0xa46c, 5, call near 0x7775f4 ; VA=005FB481
c3_at 0xa471, 1, pop ebp ; VA=005FB486
c3_at 0xa472, 3, ret 4 ; VA=005FB487
opaque 0xa475, 0x1fa88a, 0x2
c3_at 0xa477, 1, push ecx ; VA=005FB48C
c3_at 0xa478, 5, call near 0x705944 ; VA=005FB48D
c3_at 0xa47d, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB492
c3_at 0xa480, 5, call near 0x7101f0 ; VA=005FB495
c3_at 0xa485, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB49A
c3_at 0xa48b, 6, mov eax, dword [dword eax + 0xc4] ; VA=005FB4A0
c3_at 0xa491, 3, mov dword [esp], eax ; VA=005FB4A6
c3_at 0xa494, 3, fld dword [esp] ; VA=005FB4A9
c3_at 0xa497, 1, pop edx ; VA=005FB4AC
c3_at 0xa498, 1, ret ; VA=005FB4AD
opaque 0xa499, 0x1fa8ae, 0x2
c3_at 0xa49b, 1, push ebp ; VA=005FB4B0
c3_at 0xa49c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB4B1
c3_at 0xa49e, 3, push dword [byte ebp + 8] ; VA=005FB4B3
c3_at 0xa4a1, 5, call near 0x705944 ; VA=005FB4B6
c3_at 0xa4a6, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB4BB
c3_at 0xa4a9, 5, call near 0x7101f0 ; VA=005FB4BE
c3_at 0xa4ae, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB4C3
c3_at 0xa4b4, 5, call near 0x777624 ; VA=005FB4C9
c3_at 0xa4b9, 1, pop ebp ; VA=005FB4CE
c3_at 0xa4ba, 3, ret 4 ; VA=005FB4CF
opaque 0xa4bd, 0x1fa8d2, 0x2
c3_at 0xa4bf, 1, push ebp ; VA=005FB4D4
c3_at 0xa4c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB4D5
c3_at 0xa4c2, 5, call near 0x705944 ; VA=005FB4D7
c3_at 0xa4c7, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB4DC
c3_at 0xa4ca, 5, call near 0x7101f0 ; VA=005FB4DF
c3_at 0xa4cf, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB4E4
c3_at 0xa4d5, 6, mov eax, dword [dword eax + 0xb0] ; VA=005FB4EA
c3_at 0xa4db, 3, mov edx, dword [byte ebp + 8] ; VA=005FB4F0
c3_at 0xa4de, 2, mov dword [edx], eax ; VA=005FB4F3
c3_at 0xa4e0, 5, call near 0x705944 ; VA=005FB4F5
c3_at 0xa4e5, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB4FA
c3_at 0xa4e8, 5, call near 0x7101f0 ; VA=005FB4FD
c3_at 0xa4ed, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB502
c3_at 0xa4f3, 6, mov eax, dword [dword eax + 0xb4] ; VA=005FB508
c3_at 0xa4f9, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FB50E
c3_at 0xa4fc, 2, mov dword [edx], eax ; VA=005FB511
c3_at 0xa4fe, 5, call near 0x705944 ; VA=005FB513
c3_at 0xa503, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB518
c3_at 0xa506, 5, call near 0x7101f0 ; VA=005FB51B
c3_at 0xa50b, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB520
c3_at 0xa511, 6, mov eax, dword [dword eax + 0xb8] ; VA=005FB526
c3_at 0xa517, 3, mov edx, dword [byte ebp + 0x10] ; VA=005FB52C
c3_at 0xa51a, 2, mov dword [edx], eax ; VA=005FB52F
c3_at 0xa51c, 5, call near 0x705944 ; VA=005FB531
c3_at 0xa521, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB536
c3_at 0xa524, 5, call near 0x7101f0 ; VA=005FB539
c3_at 0xa529, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB53E
c3_at 0xa52f, 6, mov eax, dword [dword eax + 0xbc] ; VA=005FB544
c3_at 0xa535, 3, mov edx, dword [byte ebp + 0x14] ; VA=005FB54A
c3_at 0xa538, 2, mov dword [edx], eax ; VA=005FB54D
c3_at 0xa53a, 1, pop ebp ; VA=005FB54F
c3_at 0xa53b, 3, ret 0x10 ; VA=005FB550
opaque 0xa53e, 0x1fa953, 0x1
c3_at 0xa53f, 1, push ebp ; VA=005FB554
c3_at 0xa540, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB555
c3_at 0xa542, 3, add esp, strict byte -0x10 ; VA=005FB557
c3_at 0xa545, 3, push dword [byte ebp + 8] ; VA=005FB55A
c3_at 0xa548, 3, push dword [byte ebp + 0xc] ; VA=005FB55D
c3_at 0xa54b, 3, push dword [byte ebp + 0x10] ; VA=005FB560
c3_at 0xa54e, 3, push dword [byte ebp + 0x14] ; VA=005FB563
c3_at 0xa551, 3, lea eax, [byte ebp - 0x10] ; VA=005FB566
c3_at 0xa554, 5, call near 0x4a21e8 ; VA=005FB569
c3_at 0xa559, 3, lea eax, [byte ebp - 0x10] ; VA=005FB56E
c3_at 0xa55c, 1, push eax ; VA=005FB571
c3_at 0xa55d, 5, call near 0x705944 ; VA=005FB572
c3_at 0xa562, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB577
c3_at 0xa565, 5, call near 0x7101f0 ; VA=005FB57A
c3_at 0xa56a, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB57F
c3_at 0xa570, 1, pop edx ; VA=005FB585
c3_at 0xa571, 5, call near 0x777604 ; VA=005FB586
c3_at 0xa576, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005FB58B
c3_at 0xa578, 1, pop ebp ; VA=005FB58D
c3_at 0xa579, 3, ret 0x10 ; VA=005FB58E
opaque 0xa57c, 0x1fa991, 0x3
c3_at 0xa57f, 1, push ebp ; VA=005FB594
c3_at 0xa580, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB595
c3_at 0xa582, 5, call near 0x705944 ; VA=005FB597
c3_at 0xa587, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB59C
c3_at 0xa58a, 5, call near 0x7101f0 ; VA=005FB59F
c3_at 0xa58f, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB5A4
c3_at 0xa595, 6, mov eax, dword [dword eax + 0xc8] ; VA=005FB5AA
c3_at 0xa59b, 3, mov edx, dword [byte ebp + 8] ; VA=005FB5B0
c3_at 0xa59e, 2, mov dword [edx], eax ; VA=005FB5B3
c3_at 0xa5a0, 5, call near 0x705944 ; VA=005FB5B5
c3_at 0xa5a5, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB5BA
c3_at 0xa5a8, 5, call near 0x7101f0 ; VA=005FB5BD
c3_at 0xa5ad, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB5C2
c3_at 0xa5b3, 6, mov eax, dword [dword eax + 0xcc] ; VA=005FB5C8
c3_at 0xa5b9, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FB5CE
c3_at 0xa5bc, 2, mov dword [edx], eax ; VA=005FB5D1
c3_at 0xa5be, 5, call near 0x705944 ; VA=005FB5D3
c3_at 0xa5c3, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB5D8
c3_at 0xa5c6, 5, call near 0x7101f0 ; VA=005FB5DB
c3_at 0xa5cb, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB5E0
c3_at 0xa5d1, 6, mov eax, dword [dword eax + 0xd0] ; VA=005FB5E6
c3_at 0xa5d7, 3, mov edx, dword [byte ebp + 0x10] ; VA=005FB5EC
c3_at 0xa5da, 2, mov dword [edx], eax ; VA=005FB5EF
c3_at 0xa5dc, 5, call near 0x705944 ; VA=005FB5F1
c3_at 0xa5e1, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB5F6
c3_at 0xa5e4, 5, call near 0x7101f0 ; VA=005FB5F9
c3_at 0xa5e9, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB5FE
c3_at 0xa5ef, 6, mov eax, dword [dword eax + 0xd4] ; VA=005FB604
c3_at 0xa5f5, 3, mov edx, dword [byte ebp + 0x14] ; VA=005FB60A
c3_at 0xa5f8, 2, mov dword [edx], eax ; VA=005FB60D
c3_at 0xa5fa, 1, pop ebp ; VA=005FB60F
c3_at 0xa5fb, 3, ret 0x10 ; VA=005FB610
opaque 0xa5fe, 0x1faa13, 0x1
c3_at 0xa5ff, 1, push ebp ; VA=005FB614
c3_at 0xa600, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB615
c3_at 0xa602, 3, add esp, strict byte -0x10 ; VA=005FB617
c3_at 0xa605, 3, push dword [byte ebp + 8] ; VA=005FB61A
c3_at 0xa608, 3, push dword [byte ebp + 0xc] ; VA=005FB61D
c3_at 0xa60b, 3, push dword [byte ebp + 0x10] ; VA=005FB620
c3_at 0xa60e, 3, push dword [byte ebp + 0x14] ; VA=005FB623
c3_at 0xa611, 3, lea eax, [byte ebp - 0x10] ; VA=005FB626
c3_at 0xa614, 5, call near 0x4a21e8 ; VA=005FB629
c3_at 0xa619, 3, lea eax, [byte ebp - 0x10] ; VA=005FB62E
c3_at 0xa61c, 1, push eax ; VA=005FB631
c3_at 0xa61d, 5, call near 0x705944 ; VA=005FB632
c3_at 0xa622, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB637
c3_at 0xa625, 5, call near 0x7101f0 ; VA=005FB63A
c3_at 0xa62a, 6, mov eax, dword [dword eax + 0xd8] ; VA=005FB63F
c3_at 0xa630, 1, pop edx ; VA=005FB645
c3_at 0xa631, 5, call near 0x777634 ; VA=005FB646
c3_at 0xa636, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005FB64B
c3_at 0xa638, 1, pop ebp ; VA=005FB64D
c3_at 0xa639, 3, ret 0x10 ; VA=005FB64E
opaque 0xa63c, 0x1faa51, 0x3
c3_at 0xa63f, 5, call near 0x705944 ; VA=005FB654
c3_at 0xa644, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB659
c3_at 0xa647, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB65C
c3_at 0xa64a, 5, call near 0x73e6c4 ; VA=005FB65F
c3_at 0xa64f, 3, mov al, byte [byte eax + 0x64] ; VA=005FB664
c3_at 0xa652, 1, ret ; VA=005FB667
c3_at 0xa653, 1, push ebp ; VA=005FB668
c3_at 0xa654, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB669
c3_at 0xa656, 5, call near 0x705944 ; VA=005FB66B
c3_at 0xa65b, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB670
c3_at 0xa65e, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB673
c3_at 0xa661, 5, call near 0x73e6c4 ; VA=005FB676
c3_at 0xa666, 3, mov dl, byte [byte ebp + 8] ; VA=005FB67B
c3_at 0xa669, 2, mov ecx, dword [eax] ; VA=005FB67E
c3_at 0xa66b, 3, call dword [byte ecx + 0x38] ; VA=005FB680
c3_at 0xa66e, 1, pop ebp ; VA=005FB683
c3_at 0xa66f, 3, ret 4 ; VA=005FB684
opaque 0xa672, 0x1faa87, 0x1
c3_at 0xa673, 5, call near 0x705944 ; VA=005FB688
c3_at 0xa678, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB68D
c3_at 0xa67b, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB690
c3_at 0xa67e, 5, call near 0x73e6c4 ; VA=005FB693
c3_at 0xa683, 7, movzx eax, byte [dword eax + 0x130] ; VA=005FB698
c3_at 0xa68a, 1, ret ; VA=005FB69F
c3_at 0xa68b, 1, push ebp ; VA=005FB6A0
c3_at 0xa68c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB6A1
c3_at 0xa68e, 5, call near 0x705944 ; VA=005FB6A3
c3_at 0xa693, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB6A8
c3_at 0xa696, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB6AB
c3_at 0xa699, 5, call near 0x73e6c4 ; VA=005FB6AE
c3_at 0xa69e, 3, mov dl, byte [byte ebp + 8] ; VA=005FB6B3
c3_at 0xa6a1, 6, mov byte [dword eax + 0x130], dl ; VA=005FB6B6
c3_at 0xa6a7, 1, pop ebp ; VA=005FB6BC
c3_at 0xa6a8, 3, ret 4 ; VA=005FB6BD
c3_at 0xa6ab, 1, push ebp ; VA=005FB6C0
c3_at 0xa6ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB6C1
c3_at 0xa6ae, 5, call near 0x705944 ; VA=005FB6C3
c3_at 0xa6b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB6C8
c3_at 0xa6b6, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB6CB
c3_at 0xa6b9, 5, call near 0x73e6c4 ; VA=005FB6CE
c3_at 0xa6be, 3, mov dl, byte [byte ebp + 8] ; VA=005FB6D3
c3_at 0xa6c1, 6, mov byte [dword eax + 0x131], dl ; VA=005FB6D6
c3_at 0xa6c7, 1, pop ebp ; VA=005FB6DC
c3_at 0xa6c8, 3, ret 4 ; VA=005FB6DD
c3_at 0xa6cb, 5, call near 0x705944 ; VA=005FB6E0
c3_at 0xa6d0, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB6E5
c3_at 0xa6d3, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB6E8
c3_at 0xa6d6, 5, call near 0x73e6c4 ; VA=005FB6EB
c3_at 0xa6db, 6, mov al, byte [dword eax + 0x131] ; VA=005FB6F0
c3_at 0xa6e1, 1, ret ; VA=005FB6F6
opaque 0xa6e2, 0x1faaf7, 0x1
c3_at 0xa6e3, 1, push ebp ; VA=005FB6F8
c3_at 0xa6e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB6F9
c3_at 0xa6e6, 5, call near 0x705944 ; VA=005FB6FB
c3_at 0xa6eb, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB700
c3_at 0xa6ee, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB703
c3_at 0xa6f1, 5, call near 0x73e6c4 ; VA=005FB706
c3_at 0xa6f6, 3, mov dl, byte [byte ebp + 8] ; VA=005FB70B
c3_at 0xa6f9, 6, mov byte [dword eax + 0x132], dl ; VA=005FB70E
c3_at 0xa6ff, 1, pop ebp ; VA=005FB714
c3_at 0xa700, 3, ret 4 ; VA=005FB715
c3_at 0xa703, 5, call near 0x705944 ; VA=005FB718
c3_at 0xa708, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB71D
c3_at 0xa70b, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB720
c3_at 0xa70e, 5, call near 0x73e6c4 ; VA=005FB723
c3_at 0xa713, 6, mov al, byte [dword eax + 0x132] ; VA=005FB728
c3_at 0xa719, 1, ret ; VA=005FB72E
opaque 0xa71a, 0x1fab2f, 0x1
c3_at 0xa71b, 1, push ebp ; VA=005FB730
c3_at 0xa71c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB731
c3_at 0xa71e, 5, call near 0x705944 ; VA=005FB733
c3_at 0xa723, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB738
c3_at 0xa726, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB73B
c3_at 0xa729, 5, call near 0x73e6c4 ; VA=005FB73E
c3_at 0xa72e, 3, mov dl, byte [byte ebp + 8] ; VA=005FB743
c3_at 0xa731, 6, mov byte [dword eax + 0x210], dl ; VA=005FB746
c3_at 0xa737, 1, pop ebp ; VA=005FB74C
c3_at 0xa738, 3, ret 4 ; VA=005FB74D
c3_at 0xa73b, 5, call near 0x705944 ; VA=005FB750
c3_at 0xa740, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB755
c3_at 0xa743, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB758
c3_at 0xa746, 5, call near 0x73e6c4 ; VA=005FB75B
c3_at 0xa74b, 6, mov al, byte [dword eax + 0x210] ; VA=005FB760
c3_at 0xa751, 1, ret ; VA=005FB766
opaque 0xa752, 0x1fab67, 0x1
c3_at 0xa753, 1, push ebp ; VA=005FB768
c3_at 0xa754, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB769
c3_at 0xa756, 5, call near 0x705944 ; VA=005FB76B
c3_at 0xa75b, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB770
c3_at 0xa75e, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB773
c3_at 0xa761, 5, call near 0x73e6c4 ; VA=005FB776
c3_at 0xa766, 3, mov dl, byte [byte ebp + 8] ; VA=005FB77B
c3_at 0xa769, 6, mov byte [dword eax + 0x211], dl ; VA=005FB77E
c3_at 0xa76f, 1, pop ebp ; VA=005FB784
c3_at 0xa770, 3, ret 4 ; VA=005FB785
c3_at 0xa773, 5, call near 0x705944 ; VA=005FB788
c3_at 0xa778, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB78D
c3_at 0xa77b, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB790
c3_at 0xa77e, 5, call near 0x73e6c4 ; VA=005FB793
c3_at 0xa783, 6, mov al, byte [dword eax + 0x211] ; VA=005FB798
c3_at 0xa789, 1, ret ; VA=005FB79E
opaque 0xa78a, 0x1fab9f, 0x1
c3_at 0xa78b, 1, push ebp ; VA=005FB7A0
c3_at 0xa78c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB7A1
c3_at 0xa78e, 5, call near 0x705944 ; VA=005FB7A3
c3_at 0xa793, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB7A8
c3_at 0xa796, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB7AB
c3_at 0xa799, 5, call near 0x73e6c4 ; VA=005FB7AE
c3_at 0xa79e, 3, mov dl, byte [byte ebp + 8] ; VA=005FB7B3
c3_at 0xa7a1, 6, mov byte [dword eax + 0x218], dl ; VA=005FB7B6
c3_at 0xa7a7, 1, pop ebp ; VA=005FB7BC
c3_at 0xa7a8, 3, ret 4 ; VA=005FB7BD
c3_at 0xa7ab, 5, call near 0x705944 ; VA=005FB7C0
c3_at 0xa7b0, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB7C5
c3_at 0xa7b3, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB7C8
c3_at 0xa7b6, 5, call near 0x73e6c4 ; VA=005FB7CB
c3_at 0xa7bb, 6, mov al, byte [dword eax + 0x218] ; VA=005FB7D0
c3_at 0xa7c1, 1, ret ; VA=005FB7D6
opaque 0xa7c2, 0x1fabd7, 0x1
c3_at 0xa7c3, 1, push ebp ; VA=005FB7D8
c3_at 0xa7c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB7D9
c3_at 0xa7c6, 5, call near 0x705944 ; VA=005FB7DB
c3_at 0xa7cb, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB7E0
c3_at 0xa7ce, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB7E3
c3_at 0xa7d1, 5, call near 0x73e6c4 ; VA=005FB7E6
c3_at 0xa7d6, 3, mov dl, byte [byte ebp + 8] ; VA=005FB7EB
c3_at 0xa7d9, 6, mov byte [dword eax + 0x219], dl ; VA=005FB7EE
c3_at 0xa7df, 1, pop ebp ; VA=005FB7F4
c3_at 0xa7e0, 3, ret 4 ; VA=005FB7F5
c3_at 0xa7e3, 5, call near 0x705944 ; VA=005FB7F8
c3_at 0xa7e8, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB7FD
c3_at 0xa7eb, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB800
c3_at 0xa7ee, 5, call near 0x73e6c4 ; VA=005FB803
c3_at 0xa7f3, 6, mov al, byte [dword eax + 0x219] ; VA=005FB808
c3_at 0xa7f9, 1, ret ; VA=005FB80E
opaque 0xa7fa, 0x1fac0f, 0x1
c3_at 0xa7fb, 5, call near 0x705944 ; VA=005FB810
c3_at 0xa800, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB815
c3_at 0xa803, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB818
c3_at 0xa806, 5, call near 0x73e6c4 ; VA=005FB81B
c3_at 0xa80b, 5, call near 0x743d9c ; VA=005FB820
c3_at 0xa810, 1, ret ; VA=005FB825
opaque 0xa811, 0x1fac26, 0x2
c3_at 0xa813, 1, push ebp ; VA=005FB828
c3_at 0xa814, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB829
c3_at 0xa816, 5, call near 0x705944 ; VA=005FB82B
c3_at 0xa81b, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB830
c3_at 0xa81e, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB833
c3_at 0xa821, 5, call near 0x73e6c4 ; VA=005FB836
c3_at 0xa826, 3, mov edx, dword [byte ebp + 8] ; VA=005FB83B
c3_at 0xa829, 5, call near 0x743da8 ; VA=005FB83E
c3_at 0xa82e, 1, pop ebp ; VA=005FB843
c3_at 0xa82f, 3, ret 4 ; VA=005FB844
opaque 0xa832, 0x1fac47, 0x1
c3_at 0xa833, 1, push ebp ; VA=005FB848
c3_at 0xa834, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB849
c3_at 0xa836, 5, call near 0x705944 ; VA=005FB84B
c3_at 0xa83b, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB850
c3_at 0xa83e, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB853
c3_at 0xa841, 5, call near 0x73e6c4 ; VA=005FB856
c3_at 0xa846, 3, mov edx, dword [byte ebp + 8] ; VA=005FB85B
c3_at 0xa849, 5, call near 0x743e6c ; VA=005FB85E
c3_at 0xa84e, 1, pop ebp ; VA=005FB863
c3_at 0xa84f, 3, ret 4 ; VA=005FB864
opaque 0xa852, 0x1fac67, 0x1
c3_at 0xa853, 1, push ebp ; VA=005FB868
c3_at 0xa854, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB869
c3_at 0xa856, 5, call near 0x705944 ; VA=005FB86B
c3_at 0xa85b, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FB870
c3_at 0xa85e, 3, mov eax, dword [byte eax + 0x64] ; VA=005FB873
c3_at 0xa861, 5, call near 0x73e6c4 ; VA=005FB876
c3_at 0xa866, 3, mov edx, dword [byte ebp + 8] ; VA=005FB87B
c3_at 0xa869, 5, call near 0x743de8 ; VA=005FB87E
c3_at 0xa86e, 1, pop ebp ; VA=005FB883
c3_at 0xa86f, 3, ret 4 ; VA=005FB884
opaque 0xa872, 0x1fac87, 0x1
c3_at 0xa873, 1, push ebp ; VA=005FB888
c3_at 0xa874, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FB889
c3_at 0xa876, 1, pop ebp ; VA=005FB88B
c3_at 0xa877, 3, ret 0x10 ; VA=005FB88C
opaque 0xa87a, 0x1fac8f, 0x39
c3_at 0xa8b3, 1, push ebx ; VA=005FB8C8
c3_at 0xa8b4, 1, push esi ; VA=005FB8C9
c3_at 0xa8b5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FB8CA
c3_at 0xa8b7, 5, mov ecx, strict dword 0x5fef88 ; VA=005FB8CC
c3_at 0xa8bc, 5, mov edx, strict dword 0x5fc2d0 ; VA=005FB8D1
c3_at 0xa8c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB8D6
c3_at 0xa8c3, 2, mov esi, dword [eax] ; VA=005FB8D8
c3_at 0xa8c5, 3, call dword [byte esi + 0x30] ; VA=005FB8DA
c3_at 0xa8c8, 5, mov ecx, strict dword 0x5fefa8 ; VA=005FB8DD
c3_at 0xa8cd, 5, mov edx, strict dword 0x5fc30c ; VA=005FB8E2
c3_at 0xa8d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB8E7
c3_at 0xa8d4, 2, mov esi, dword [eax] ; VA=005FB8E9
c3_at 0xa8d6, 3, call dword [byte esi + 0x30] ; VA=005FB8EB
c3_at 0xa8d9, 5, mov ecx, strict dword 0x5fefbc ; VA=005FB8EE
c3_at 0xa8de, 5, mov edx, strict dword 0x5fc344 ; VA=005FB8F3
c3_at 0xa8e3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB8F8
c3_at 0xa8e5, 2, mov esi, dword [eax] ; VA=005FB8FA
c3_at 0xa8e7, 3, call dword [byte esi + 0x30] ; VA=005FB8FC
c3_at 0xa8ea, 5, mov ecx, strict dword 0x5fefe0 ; VA=005FB8FF
c3_at 0xa8ef, 5, mov edx, strict dword 0x5fc38c ; VA=005FB904
c3_at 0xa8f4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB909
c3_at 0xa8f6, 2, mov esi, dword [eax] ; VA=005FB90B
c3_at 0xa8f8, 3, call dword [byte esi + 0x30] ; VA=005FB90D
c3_at 0xa8fb, 5, mov ecx, strict dword 0x5ff000 ; VA=005FB910
c3_at 0xa900, 5, mov edx, strict dword 0x5fc3c0 ; VA=005FB915
c3_at 0xa905, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB91A
c3_at 0xa907, 2, mov esi, dword [eax] ; VA=005FB91C
c3_at 0xa909, 3, call dword [byte esi + 0x30] ; VA=005FB91E
c3_at 0xa90c, 5, mov ecx, strict dword 0x5ff01c ; VA=005FB921
c3_at 0xa911, 5, mov edx, strict dword 0x5fc404 ; VA=005FB926
c3_at 0xa916, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB92B
c3_at 0xa918, 2, mov esi, dword [eax] ; VA=005FB92D
c3_at 0xa91a, 3, call dword [byte esi + 0x30] ; VA=005FB92F
c3_at 0xa91d, 5, mov ecx, strict dword 0x5ff038 ; VA=005FB932
c3_at 0xa922, 5, mov edx, strict dword 0x5fc448 ; VA=005FB937
c3_at 0xa927, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB93C
c3_at 0xa929, 2, mov esi, dword [eax] ; VA=005FB93E
c3_at 0xa92b, 3, call dword [byte esi + 0x30] ; VA=005FB940
c3_at 0xa92e, 5, mov ecx, strict dword 0x5ff04c ; VA=005FB943
c3_at 0xa933, 5, mov edx, strict dword 0x5fc488 ; VA=005FB948
c3_at 0xa938, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB94D
c3_at 0xa93a, 2, mov esi, dword [eax] ; VA=005FB94F
c3_at 0xa93c, 3, call dword [byte esi + 0x30] ; VA=005FB951
c3_at 0xa93f, 5, mov ecx, strict dword 0x5ff060 ; VA=005FB954
c3_at 0xa944, 5, mov edx, strict dword 0x5fc4c8 ; VA=005FB959
c3_at 0xa949, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB95E
c3_at 0xa94b, 2, mov esi, dword [eax] ; VA=005FB960
c3_at 0xa94d, 3, call dword [byte esi + 0x30] ; VA=005FB962
c3_at 0xa950, 5, mov ecx, strict dword 0x5ff08c ; VA=005FB965
c3_at 0xa955, 5, mov edx, strict dword 0x5fc504 ; VA=005FB96A
c3_at 0xa95a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB96F
c3_at 0xa95c, 2, mov esi, dword [eax] ; VA=005FB971
c3_at 0xa95e, 3, call dword [byte esi + 0x30] ; VA=005FB973
c3_at 0xa961, 5, mov ecx, strict dword 0x5ff0ac ; VA=005FB976
c3_at 0xa966, 5, mov edx, strict dword 0x5fc53c ; VA=005FB97B
c3_at 0xa96b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB980
c3_at 0xa96d, 2, mov esi, dword [eax] ; VA=005FB982
c3_at 0xa96f, 3, call dword [byte esi + 0x30] ; VA=005FB984
c3_at 0xa972, 5, mov ecx, strict dword 0x5ff128 ; VA=005FB987
c3_at 0xa977, 5, mov edx, strict dword 0x5fc59c ; VA=005FB98C
c3_at 0xa97c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB991
c3_at 0xa97e, 2, mov esi, dword [eax] ; VA=005FB993
c3_at 0xa980, 3, call dword [byte esi + 0x30] ; VA=005FB995
c3_at 0xa983, 5, mov ecx, strict dword 0x5ff16c ; VA=005FB998
c3_at 0xa988, 5, mov edx, strict dword 0x5fc5e8 ; VA=005FB99D
c3_at 0xa98d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB9A2
c3_at 0xa98f, 2, mov esi, dword [eax] ; VA=005FB9A4
c3_at 0xa991, 3, call dword [byte esi + 0x30] ; VA=005FB9A6
c3_at 0xa994, 5, mov ecx, strict dword 0x5ff18c ; VA=005FB9A9
c3_at 0xa999, 5, mov edx, strict dword 0x5fc620 ; VA=005FB9AE
c3_at 0xa99e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB9B3
c3_at 0xa9a0, 2, mov esi, dword [eax] ; VA=005FB9B5
c3_at 0xa9a2, 3, call dword [byte esi + 0x30] ; VA=005FB9B7
c3_at 0xa9a5, 5, mov ecx, strict dword 0x5ff1b0 ; VA=005FB9BA
c3_at 0xa9aa, 5, mov edx, strict dword 0x5fc658 ; VA=005FB9BF
c3_at 0xa9af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB9C4
c3_at 0xa9b1, 2, mov esi, dword [eax] ; VA=005FB9C6
c3_at 0xa9b3, 3, call dword [byte esi + 0x30] ; VA=005FB9C8
c3_at 0xa9b6, 5, mov ecx, strict dword 0x5ff1d0 ; VA=005FB9CB
c3_at 0xa9bb, 5, mov edx, strict dword 0x5fc684 ; VA=005FB9D0
c3_at 0xa9c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB9D5
c3_at 0xa9c2, 2, mov esi, dword [eax] ; VA=005FB9D7
c3_at 0xa9c4, 3, call dword [byte esi + 0x30] ; VA=005FB9D9
c3_at 0xa9c7, 5, mov ecx, strict dword 0x5ff1fc ; VA=005FB9DC
c3_at 0xa9cc, 5, mov edx, strict dword 0x5fc6bc ; VA=005FB9E1
c3_at 0xa9d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB9E6
c3_at 0xa9d3, 2, mov esi, dword [eax] ; VA=005FB9E8
c3_at 0xa9d5, 3, call dword [byte esi + 0x30] ; VA=005FB9EA
c3_at 0xa9d8, 5, mov ecx, strict dword 0x5ff224 ; VA=005FB9ED
c3_at 0xa9dd, 5, mov edx, strict dword 0x5fc6f0 ; VA=005FB9F2
c3_at 0xa9e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FB9F7
c3_at 0xa9e4, 2, mov esi, dword [eax] ; VA=005FB9F9
c3_at 0xa9e6, 3, call dword [byte esi + 0x30] ; VA=005FB9FB
c3_at 0xa9e9, 5, mov ecx, strict dword 0x5ff254 ; VA=005FB9FE
c3_at 0xa9ee, 5, mov edx, strict dword 0x5fc744 ; VA=005FBA03
c3_at 0xa9f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBA08
c3_at 0xa9f5, 2, mov esi, dword [eax] ; VA=005FBA0A
c3_at 0xa9f7, 3, call dword [byte esi + 0x30] ; VA=005FBA0C
c3_at 0xa9fa, 5, mov ecx, strict dword 0x5ff294 ; VA=005FBA0F
c3_at 0xa9ff, 5, mov edx, strict dword 0x5fc788 ; VA=005FBA14
c3_at 0xaa04, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBA19
c3_at 0xaa06, 2, mov esi, dword [eax] ; VA=005FBA1B
c3_at 0xaa08, 3, call dword [byte esi + 0x30] ; VA=005FBA1D
c3_at 0xaa0b, 5, mov ecx, strict dword 0x5ff2d4 ; VA=005FBA20
c3_at 0xaa10, 5, mov edx, strict dword 0x5fc7d4 ; VA=005FBA25
c3_at 0xaa15, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBA2A
c3_at 0xaa17, 2, mov esi, dword [eax] ; VA=005FBA2C
c3_at 0xaa19, 3, call dword [byte esi + 0x30] ; VA=005FBA2E
c3_at 0xaa1c, 5, mov ecx, strict dword 0x5ff300 ; VA=005FBA31
c3_at 0xaa21, 5, mov edx, strict dword 0x5fc820 ; VA=005FBA36
c3_at 0xaa26, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBA3B
c3_at 0xaa28, 2, mov esi, dword [eax] ; VA=005FBA3D
c3_at 0xaa2a, 3, call dword [byte esi + 0x30] ; VA=005FBA3F
c3_at 0xaa2d, 5, mov ecx, strict dword 0x5ff348 ; VA=005FBA42
c3_at 0xaa32, 5, mov edx, strict dword 0x5fc868 ; VA=005FBA47
c3_at 0xaa37, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBA4C
c3_at 0xaa39, 2, mov esi, dword [eax] ; VA=005FBA4E
c3_at 0xaa3b, 3, call dword [byte esi + 0x30] ; VA=005FBA50
c3_at 0xaa3e, 5, mov ecx, strict dword 0x5ff368 ; VA=005FBA53
c3_at 0xaa43, 5, mov edx, strict dword 0x5fc8b8 ; VA=005FBA58
c3_at 0xaa48, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBA5D
c3_at 0xaa4a, 2, mov esi, dword [eax] ; VA=005FBA5F
c3_at 0xaa4c, 3, call dword [byte esi + 0x30] ; VA=005FBA61
c3_at 0xaa4f, 5, mov ecx, strict dword 0x5ff39c ; VA=005FBA64
c3_at 0xaa54, 5, mov edx, strict dword 0x5fc8f8 ; VA=005FBA69
c3_at 0xaa59, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBA6E
c3_at 0xaa5b, 2, mov esi, dword [eax] ; VA=005FBA70
c3_at 0xaa5d, 3, call dword [byte esi + 0x30] ; VA=005FBA72
c3_at 0xaa60, 5, mov ecx, strict dword 0x5ff3e4 ; VA=005FBA75
c3_at 0xaa65, 5, mov edx, strict dword 0x5fc93c ; VA=005FBA7A
c3_at 0xaa6a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBA7F
c3_at 0xaa6c, 2, mov esi, dword [eax] ; VA=005FBA81
c3_at 0xaa6e, 3, call dword [byte esi + 0x30] ; VA=005FBA83
c3_at 0xaa71, 5, mov ecx, strict dword 0x5ff400 ; VA=005FBA86
c3_at 0xaa76, 5, mov edx, strict dword 0x5fc978 ; VA=005FBA8B
c3_at 0xaa7b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBA90
c3_at 0xaa7d, 2, mov esi, dword [eax] ; VA=005FBA92
c3_at 0xaa7f, 3, call dword [byte esi + 0x30] ; VA=005FBA94
c3_at 0xaa82, 5, mov ecx, strict dword 0x5ff414 ; VA=005FBA97
c3_at 0xaa87, 5, mov edx, strict dword 0x5fc9b0 ; VA=005FBA9C
c3_at 0xaa8c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBAA1
c3_at 0xaa8e, 2, mov esi, dword [eax] ; VA=005FBAA3
c3_at 0xaa90, 3, call dword [byte esi + 0x30] ; VA=005FBAA5
c3_at 0xaa93, 5, mov ecx, strict dword 0x5ff434 ; VA=005FBAA8
c3_at 0xaa98, 5, mov edx, strict dword 0x5fc9f0 ; VA=005FBAAD
c3_at 0xaa9d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBAB2
c3_at 0xaa9f, 2, mov esi, dword [eax] ; VA=005FBAB4
c3_at 0xaaa1, 3, call dword [byte esi + 0x30] ; VA=005FBAB6
c3_at 0xaaa4, 5, mov ecx, strict dword 0x5ff450 ; VA=005FBAB9
c3_at 0xaaa9, 5, mov edx, strict dword 0x5fca28 ; VA=005FBABE
c3_at 0xaaae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBAC3
c3_at 0xaab0, 2, mov esi, dword [eax] ; VA=005FBAC5
c3_at 0xaab2, 3, call dword [byte esi + 0x30] ; VA=005FBAC7
c3_at 0xaab5, 5, mov ecx, strict dword 0x5ff488 ; VA=005FBACA
c3_at 0xaaba, 5, mov edx, strict dword 0x5fca84 ; VA=005FBACF
c3_at 0xaabf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBAD4
c3_at 0xaac1, 2, mov esi, dword [eax] ; VA=005FBAD6
c3_at 0xaac3, 3, call dword [byte esi + 0x30] ; VA=005FBAD8
c3_at 0xaac6, 5, mov ecx, strict dword 0x5ff4c8 ; VA=005FBADB
c3_at 0xaacb, 5, mov edx, strict dword 0x5fcae0 ; VA=005FBAE0
c3_at 0xaad0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBAE5
c3_at 0xaad2, 2, mov esi, dword [eax] ; VA=005FBAE7
c3_at 0xaad4, 3, call dword [byte esi + 0x30] ; VA=005FBAE9
c3_at 0xaad7, 5, mov ecx, strict dword 0x5ff500 ; VA=005FBAEC
c3_at 0xaadc, 5, mov edx, strict dword 0x5fcb40 ; VA=005FBAF1
c3_at 0xaae1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBAF6
c3_at 0xaae3, 2, mov esi, dword [eax] ; VA=005FBAF8
c3_at 0xaae5, 3, call dword [byte esi + 0x30] ; VA=005FBAFA
c3_at 0xaae8, 5, mov ecx, strict dword 0x5ff540 ; VA=005FBAFD
c3_at 0xaaed, 5, mov edx, strict dword 0x5fcba0 ; VA=005FBB02
c3_at 0xaaf2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBB07
c3_at 0xaaf4, 2, mov esi, dword [eax] ; VA=005FBB09
c3_at 0xaaf6, 3, call dword [byte esi + 0x30] ; VA=005FBB0B
c3_at 0xaaf9, 5, mov ecx, strict dword 0x5ff594 ; VA=005FBB0E
c3_at 0xaafe, 5, mov edx, strict dword 0x5fcbf8 ; VA=005FBB13
c3_at 0xab03, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBB18
c3_at 0xab05, 2, mov esi, dword [eax] ; VA=005FBB1A
c3_at 0xab07, 3, call dword [byte esi + 0x30] ; VA=005FBB1C
c3_at 0xab0a, 5, mov ecx, strict dword 0x5ff5c8 ; VA=005FBB1F
c3_at 0xab0f, 5, mov edx, strict dword 0x5fcc48 ; VA=005FBB24
c3_at 0xab14, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBB29
c3_at 0xab16, 2, mov esi, dword [eax] ; VA=005FBB2B
c3_at 0xab18, 3, call dword [byte esi + 0x30] ; VA=005FBB2D
c3_at 0xab1b, 5, mov ecx, strict dword 0x5ff600 ; VA=005FBB30
c3_at 0xab20, 5, mov edx, strict dword 0x5fcc9c ; VA=005FBB35
c3_at 0xab25, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBB3A
c3_at 0xab27, 2, mov esi, dword [eax] ; VA=005FBB3C
c3_at 0xab29, 3, call dword [byte esi + 0x30] ; VA=005FBB3E
c3_at 0xab2c, 5, mov ecx, strict dword 0x5ff61c ; VA=005FBB41
c3_at 0xab31, 5, mov edx, strict dword 0x5fccd0 ; VA=005FBB46
c3_at 0xab36, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBB4B
c3_at 0xab38, 2, mov esi, dword [eax] ; VA=005FBB4D
c3_at 0xab3a, 3, call dword [byte esi + 0x30] ; VA=005FBB4F
c3_at 0xab3d, 5, mov ecx, strict dword 0x5ff664 ; VA=005FBB52
c3_at 0xab42, 5, mov edx, strict dword 0x5fcd20 ; VA=005FBB57
c3_at 0xab47, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBB5C
c3_at 0xab49, 2, mov esi, dword [eax] ; VA=005FBB5E
c3_at 0xab4b, 3, call dword [byte esi + 0x30] ; VA=005FBB60
c3_at 0xab4e, 5, mov ecx, strict dword 0x5ff680 ; VA=005FBB63
c3_at 0xab53, 5, mov edx, strict dword 0x5fcd58 ; VA=005FBB68
c3_at 0xab58, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBB6D
c3_at 0xab5a, 2, mov esi, dword [eax] ; VA=005FBB6F
c3_at 0xab5c, 3, call dword [byte esi + 0x30] ; VA=005FBB71
c3_at 0xab5f, 5, mov ecx, strict dword 0x5ff6b4 ; VA=005FBB74
c3_at 0xab64, 5, mov edx, strict dword 0x5fcd98 ; VA=005FBB79
c3_at 0xab69, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBB7E
c3_at 0xab6b, 2, mov esi, dword [eax] ; VA=005FBB80
c3_at 0xab6d, 3, call dword [byte esi + 0x30] ; VA=005FBB82
c3_at 0xab70, 5, mov ecx, strict dword 0x5ff6e8 ; VA=005FBB85
c3_at 0xab75, 5, mov edx, strict dword 0x5fcdd8 ; VA=005FBB8A
c3_at 0xab7a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBB8F
c3_at 0xab7c, 2, mov esi, dword [eax] ; VA=005FBB91
c3_at 0xab7e, 3, call dword [byte esi + 0x30] ; VA=005FBB93
c3_at 0xab81, 5, mov ecx, strict dword 0x5ff708 ; VA=005FBB96
c3_at 0xab86, 5, mov edx, strict dword 0x5fce14 ; VA=005FBB9B
c3_at 0xab8b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBBA0
c3_at 0xab8d, 2, mov esi, dword [eax] ; VA=005FBBA2
c3_at 0xab8f, 3, call dword [byte esi + 0x30] ; VA=005FBBA4
c3_at 0xab92, 5, mov ecx, strict dword 0x5ff720 ; VA=005FBBA7
c3_at 0xab97, 5, mov edx, strict dword 0x5fce44 ; VA=005FBBAC
c3_at 0xab9c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBBB1
c3_at 0xab9e, 2, mov esi, dword [eax] ; VA=005FBBB3
c3_at 0xaba0, 3, call dword [byte esi + 0x30] ; VA=005FBBB5
c3_at 0xaba3, 5, mov ecx, strict dword 0x5ff74c ; VA=005FBBB8
c3_at 0xaba8, 5, mov edx, strict dword 0x5fce78 ; VA=005FBBBD
c3_at 0xabad, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBBC2
c3_at 0xabaf, 2, mov esi, dword [eax] ; VA=005FBBC4
c3_at 0xabb1, 3, call dword [byte esi + 0x30] ; VA=005FBBC6
c3_at 0xabb4, 5, mov ecx, strict dword 0x5ff794 ; VA=005FBBC9
c3_at 0xabb9, 5, mov edx, strict dword 0x5fcebc ; VA=005FBBCE
c3_at 0xabbe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBBD3
c3_at 0xabc0, 2, mov esi, dword [eax] ; VA=005FBBD5
c3_at 0xabc2, 3, call dword [byte esi + 0x30] ; VA=005FBBD7
c3_at 0xabc5, 5, mov ecx, strict dword 0x5ff7a8 ; VA=005FBBDA
c3_at 0xabca, 5, mov edx, strict dword 0x5fcef8 ; VA=005FBBDF
c3_at 0xabcf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBBE4
c3_at 0xabd1, 2, mov esi, dword [eax] ; VA=005FBBE6
c3_at 0xabd3, 3, call dword [byte esi + 0x30] ; VA=005FBBE8
c3_at 0xabd6, 5, mov ecx, strict dword 0x5ff810 ; VA=005FBBEB
c3_at 0xabdb, 5, mov edx, strict dword 0x5fcf48 ; VA=005FBBF0
c3_at 0xabe0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBBF5
c3_at 0xabe2, 2, mov esi, dword [eax] ; VA=005FBBF7
c3_at 0xabe4, 3, call dword [byte esi + 0x30] ; VA=005FBBF9
c3_at 0xabe7, 5, mov ecx, strict dword 0x5ff850 ; VA=005FBBFC
c3_at 0xabec, 5, mov edx, strict dword 0x5fcf94 ; VA=005FBC01
c3_at 0xabf1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBC06
c3_at 0xabf3, 2, mov esi, dword [eax] ; VA=005FBC08
c3_at 0xabf5, 3, call dword [byte esi + 0x30] ; VA=005FBC0A
c3_at 0xabf8, 5, mov ecx, strict dword 0x5ff884 ; VA=005FBC0D
c3_at 0xabfd, 5, mov edx, strict dword 0x5fcfc0 ; VA=005FBC12
c3_at 0xac02, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBC17
c3_at 0xac04, 2, mov esi, dword [eax] ; VA=005FBC19
c3_at 0xac06, 3, call dword [byte esi + 0x30] ; VA=005FBC1B
c3_at 0xac09, 5, mov ecx, strict dword 0x5ff910 ; VA=005FBC1E
c3_at 0xac0e, 5, mov edx, strict dword 0x5fd054 ; VA=005FBC23
c3_at 0xac13, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBC28
c3_at 0xac15, 2, mov esi, dword [eax] ; VA=005FBC2A
c3_at 0xac17, 3, call dword [byte esi + 0x30] ; VA=005FBC2C
c3_at 0xac1a, 5, mov ecx, strict dword 0x5ff9a0 ; VA=005FBC2F
c3_at 0xac1f, 5, mov edx, strict dword 0x5fd0f8 ; VA=005FBC34
c3_at 0xac24, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBC39
c3_at 0xac26, 2, mov esi, dword [eax] ; VA=005FBC3B
c3_at 0xac28, 3, call dword [byte esi + 0x30] ; VA=005FBC3D
c3_at 0xac2b, 5, mov ecx, strict dword 0x5ff9d0 ; VA=005FBC40
c3_at 0xac30, 5, mov edx, strict dword 0x5fd15c ; VA=005FBC45
c3_at 0xac35, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBC4A
c3_at 0xac37, 2, mov esi, dword [eax] ; VA=005FBC4C
c3_at 0xac39, 3, call dword [byte esi + 0x30] ; VA=005FBC4E
c3_at 0xac3c, 5, mov ecx, strict dword 0x5ffa00 ; VA=005FBC51
c3_at 0xac41, 5, mov edx, strict dword 0x5fd1c8 ; VA=005FBC56
c3_at 0xac46, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBC5B
c3_at 0xac48, 2, mov esi, dword [eax] ; VA=005FBC5D
c3_at 0xac4a, 3, call dword [byte esi + 0x30] ; VA=005FBC5F
c3_at 0xac4d, 5, mov ecx, strict dword 0x5ffa30 ; VA=005FBC62
c3_at 0xac52, 5, mov edx, strict dword 0x5fd224 ; VA=005FBC67
c3_at 0xac57, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBC6C
c3_at 0xac59, 2, mov esi, dword [eax] ; VA=005FBC6E
c3_at 0xac5b, 3, call dword [byte esi + 0x30] ; VA=005FBC70
c3_at 0xac5e, 5, mov ecx, strict dword 0x5ffa64 ; VA=005FBC73
c3_at 0xac63, 5, mov edx, strict dword 0x5fd274 ; VA=005FBC78
c3_at 0xac68, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBC7D
c3_at 0xac6a, 2, mov esi, dword [eax] ; VA=005FBC7F
c3_at 0xac6c, 3, call dword [byte esi + 0x30] ; VA=005FBC81
c3_at 0xac6f, 5, mov ecx, strict dword 0x5ffa98 ; VA=005FBC84
c3_at 0xac74, 5, mov edx, strict dword 0x5fd2cc ; VA=005FBC89
c3_at 0xac79, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBC8E
c3_at 0xac7b, 2, mov esi, dword [eax] ; VA=005FBC90
c3_at 0xac7d, 3, call dword [byte esi + 0x30] ; VA=005FBC92
c3_at 0xac80, 5, mov ecx, strict dword 0x5ffac8 ; VA=005FBC95
c3_at 0xac85, 5, mov edx, strict dword 0x5fd344 ; VA=005FBC9A
c3_at 0xac8a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBC9F
c3_at 0xac8c, 2, mov esi, dword [eax] ; VA=005FBCA1
c3_at 0xac8e, 3, call dword [byte esi + 0x30] ; VA=005FBCA3
c3_at 0xac91, 5, mov ecx, strict dword 0x5ffafc ; VA=005FBCA6
c3_at 0xac96, 5, mov edx, strict dword 0x5fd3a8 ; VA=005FBCAB
c3_at 0xac9b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBCB0
c3_at 0xac9d, 2, mov esi, dword [eax] ; VA=005FBCB2
c3_at 0xac9f, 3, call dword [byte esi + 0x30] ; VA=005FBCB4
c3_at 0xaca2, 5, mov ecx, strict dword 0x5ffb30 ; VA=005FBCB7
c3_at 0xaca7, 5, mov edx, strict dword 0x5fd3f4 ; VA=005FBCBC
c3_at 0xacac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBCC1
c3_at 0xacae, 2, mov esi, dword [eax] ; VA=005FBCC3
c3_at 0xacb0, 3, call dword [byte esi + 0x30] ; VA=005FBCC5
c3_at 0xacb3, 5, mov ecx, strict dword 0x5ffb68 ; VA=005FBCC8
c3_at 0xacb8, 5, mov edx, strict dword 0x5fd438 ; VA=005FBCCD
c3_at 0xacbd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBCD2
c3_at 0xacbf, 2, mov esi, dword [eax] ; VA=005FBCD4
c3_at 0xacc1, 3, call dword [byte esi + 0x30] ; VA=005FBCD6
c3_at 0xacc4, 5, mov ecx, strict dword 0x5ffba8 ; VA=005FBCD9
c3_at 0xacc9, 5, mov edx, strict dword 0x5fd484 ; VA=005FBCDE
c3_at 0xacce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBCE3
c3_at 0xacd0, 2, mov esi, dword [eax] ; VA=005FBCE5
c3_at 0xacd2, 3, call dword [byte esi + 0x30] ; VA=005FBCE7
c3_at 0xacd5, 5, mov ecx, strict dword 0x5ffbe8 ; VA=005FBCEA
c3_at 0xacda, 5, mov edx, strict dword 0x5fd4d4 ; VA=005FBCEF
c3_at 0xacdf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBCF4
c3_at 0xace1, 2, mov esi, dword [eax] ; VA=005FBCF6
c3_at 0xace3, 3, call dword [byte esi + 0x30] ; VA=005FBCF8
c3_at 0xace6, 5, mov ecx, strict dword 0x5ffc10 ; VA=005FBCFB
c3_at 0xaceb, 5, mov edx, strict dword 0x5fd518 ; VA=005FBD00
c3_at 0xacf0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBD05
c3_at 0xacf2, 2, mov esi, dword [eax] ; VA=005FBD07
c3_at 0xacf4, 3, call dword [byte esi + 0x30] ; VA=005FBD09
c3_at 0xacf7, 5, mov ecx, strict dword 0x5ffc40 ; VA=005FBD0C
c3_at 0xacfc, 5, mov edx, strict dword 0x5fd54c ; VA=005FBD11
c3_at 0xad01, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBD16
c3_at 0xad03, 2, mov esi, dword [eax] ; VA=005FBD18
c3_at 0xad05, 3, call dword [byte esi + 0x30] ; VA=005FBD1A
c3_at 0xad08, 5, mov ecx, strict dword 0x5ffc68 ; VA=005FBD1D
c3_at 0xad0d, 5, mov edx, strict dword 0x5fd590 ; VA=005FBD22
c3_at 0xad12, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBD27
c3_at 0xad14, 2, mov esi, dword [eax] ; VA=005FBD29
c3_at 0xad16, 3, call dword [byte esi + 0x30] ; VA=005FBD2B
c3_at 0xad19, 5, mov ecx, strict dword 0x5ffc98 ; VA=005FBD2E
c3_at 0xad1e, 5, mov edx, strict dword 0x5fd5c4 ; VA=005FBD33
c3_at 0xad23, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBD38
c3_at 0xad25, 2, mov esi, dword [eax] ; VA=005FBD3A
c3_at 0xad27, 3, call dword [byte esi + 0x30] ; VA=005FBD3C
c3_at 0xad2a, 5, mov ecx, strict dword 0x5ffcc8 ; VA=005FBD3F
c3_at 0xad2f, 5, mov edx, strict dword 0x5fd618 ; VA=005FBD44
c3_at 0xad34, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBD49
c3_at 0xad36, 2, mov esi, dword [eax] ; VA=005FBD4B
c3_at 0xad38, 3, call dword [byte esi + 0x30] ; VA=005FBD4D
c3_at 0xad3b, 5, mov ecx, strict dword 0x5ffd04 ; VA=005FBD50
c3_at 0xad40, 5, mov edx, strict dword 0x5fd654 ; VA=005FBD55
c3_at 0xad45, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBD5A
c3_at 0xad47, 2, mov esi, dword [eax] ; VA=005FBD5C
c3_at 0xad49, 3, call dword [byte esi + 0x30] ; VA=005FBD5E
c3_at 0xad4c, 5, mov ecx, strict dword 0x5ffd2c ; VA=005FBD61
c3_at 0xad51, 5, mov edx, strict dword 0x5fd69c ; VA=005FBD66
c3_at 0xad56, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBD6B
c3_at 0xad58, 2, mov esi, dword [eax] ; VA=005FBD6D
c3_at 0xad5a, 3, call dword [byte esi + 0x30] ; VA=005FBD6F
c3_at 0xad5d, 5, mov ecx, strict dword 0x5ffd50 ; VA=005FBD72
c3_at 0xad62, 5, mov edx, strict dword 0x5fd6d4 ; VA=005FBD77
c3_at 0xad67, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBD7C
c3_at 0xad69, 2, mov esi, dword [eax] ; VA=005FBD7E
c3_at 0xad6b, 3, call dword [byte esi + 0x30] ; VA=005FBD80
c3_at 0xad6e, 5, mov ecx, strict dword 0x5ffd78 ; VA=005FBD83
c3_at 0xad73, 5, mov edx, strict dword 0x5fd71c ; VA=005FBD88
c3_at 0xad78, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBD8D
c3_at 0xad7a, 2, mov esi, dword [eax] ; VA=005FBD8F
c3_at 0xad7c, 3, call dword [byte esi + 0x30] ; VA=005FBD91
c3_at 0xad7f, 5, mov ecx, strict dword 0x5ffd9c ; VA=005FBD94
c3_at 0xad84, 5, mov edx, strict dword 0x5fd754 ; VA=005FBD99
c3_at 0xad89, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBD9E
c3_at 0xad8b, 2, mov esi, dword [eax] ; VA=005FBDA0
c3_at 0xad8d, 3, call dword [byte esi + 0x30] ; VA=005FBDA2
c3_at 0xad90, 5, mov ecx, strict dword 0x5ffdd0 ; VA=005FBDA5
c3_at 0xad95, 5, mov edx, strict dword 0x5fd798 ; VA=005FBDAA
c3_at 0xad9a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBDAF
c3_at 0xad9c, 2, mov esi, dword [eax] ; VA=005FBDB1
c3_at 0xad9e, 3, call dword [byte esi + 0x30] ; VA=005FBDB3
c3_at 0xada1, 5, mov ecx, strict dword 0x5ffdf4 ; VA=005FBDB6
c3_at 0xada6, 5, mov edx, strict dword 0x5fd7d0 ; VA=005FBDBB
c3_at 0xadab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBDC0
c3_at 0xadad, 2, mov esi, dword [eax] ; VA=005FBDC2
c3_at 0xadaf, 3, call dword [byte esi + 0x30] ; VA=005FBDC4
c3_at 0xadb2, 5, mov ecx, strict dword 0x5ffe1c ; VA=005FBDC7
c3_at 0xadb7, 5, mov edx, strict dword 0x5fd810 ; VA=005FBDCC
c3_at 0xadbc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBDD1
c3_at 0xadbe, 2, mov esi, dword [eax] ; VA=005FBDD3
c3_at 0xadc0, 3, call dword [byte esi + 0x30] ; VA=005FBDD5
c3_at 0xadc3, 5, mov ecx, strict dword 0x5ffe40 ; VA=005FBDD8
c3_at 0xadc8, 5, mov edx, strict dword 0x5fd844 ; VA=005FBDDD
c3_at 0xadcd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBDE2
c3_at 0xadcf, 2, mov esi, dword [eax] ; VA=005FBDE4
c3_at 0xadd1, 3, call dword [byte esi + 0x30] ; VA=005FBDE6
c3_at 0xadd4, 5, mov ecx, strict dword 0x5ffe7c ; VA=005FBDE9
c3_at 0xadd9, 5, mov edx, strict dword 0x5fd880 ; VA=005FBDEE
c3_at 0xadde, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBDF3
c3_at 0xade0, 2, mov esi, dword [eax] ; VA=005FBDF5
c3_at 0xade2, 3, call dword [byte esi + 0x30] ; VA=005FBDF7
c3_at 0xade5, 5, mov ecx, strict dword 0x5ffe90 ; VA=005FBDFA
c3_at 0xadea, 5, mov edx, strict dword 0x5fd8b0 ; VA=005FBDFF
c3_at 0xadef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBE04
c3_at 0xadf1, 2, mov esi, dword [eax] ; VA=005FBE06
c3_at 0xadf3, 3, call dword [byte esi + 0x30] ; VA=005FBE08
c3_at 0xadf6, 5, mov ecx, strict dword 0x5ffee0 ; VA=005FBE0B
c3_at 0xadfb, 5, mov edx, strict dword 0x5fd8fc ; VA=005FBE10
c3_at 0xae00, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBE15
c3_at 0xae02, 2, mov esi, dword [eax] ; VA=005FBE17
c3_at 0xae04, 3, call dword [byte esi + 0x30] ; VA=005FBE19
c3_at 0xae07, 5, mov ecx, strict dword 0x5fffac ; VA=005FBE1C
c3_at 0xae0c, 5, mov edx, strict dword 0x5fd948 ; VA=005FBE21
c3_at 0xae11, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBE26
c3_at 0xae13, 2, mov esi, dword [eax] ; VA=005FBE28
c3_at 0xae15, 3, call dword [byte esi + 0x30] ; VA=005FBE2A
c3_at 0xae18, 5, mov ecx, strict dword 0x600020 ; VA=005FBE2D
c3_at 0xae1d, 5, mov edx, strict dword 0x5fd994 ; VA=005FBE32
c3_at 0xae22, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBE37
c3_at 0xae24, 2, mov esi, dword [eax] ; VA=005FBE39
c3_at 0xae26, 3, call dword [byte esi + 0x30] ; VA=005FBE3B
c3_at 0xae29, 5, mov ecx, strict dword 0x600094 ; VA=005FBE3E
c3_at 0xae2e, 5, mov edx, strict dword 0x5fd9e4 ; VA=005FBE43
c3_at 0xae33, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBE48
c3_at 0xae35, 2, mov esi, dword [eax] ; VA=005FBE4A
c3_at 0xae37, 3, call dword [byte esi + 0x30] ; VA=005FBE4C
c3_at 0xae3a, 5, mov ecx, strict dword 0x6001e0 ; VA=005FBE4F
c3_at 0xae3f, 5, mov edx, strict dword 0x5fda60 ; VA=005FBE54
c3_at 0xae44, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBE59
c3_at 0xae46, 2, mov esi, dword [eax] ; VA=005FBE5B
c3_at 0xae48, 3, call dword [byte esi + 0x30] ; VA=005FBE5D
c3_at 0xae4b, 5, mov ecx, strict dword 0x6002dc ; VA=005FBE60
c3_at 0xae50, 5, mov edx, strict dword 0x5fdaf4 ; VA=005FBE65
c3_at 0xae55, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBE6A
c3_at 0xae57, 2, mov esi, dword [eax] ; VA=005FBE6C
c3_at 0xae59, 3, call dword [byte esi + 0x30] ; VA=005FBE6E
c3_at 0xae5c, 5, mov ecx, strict dword 0x600390 ; VA=005FBE71
c3_at 0xae61, 5, mov edx, strict dword 0x5fdb68 ; VA=005FBE76
c3_at 0xae66, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBE7B
c3_at 0xae68, 2, mov esi, dword [eax] ; VA=005FBE7D
c3_at 0xae6a, 3, call dword [byte esi + 0x30] ; VA=005FBE7F
c3_at 0xae6d, 5, mov ecx, strict dword 0x600450 ; VA=005FBE82
c3_at 0xae72, 5, mov edx, strict dword 0x5fdbb0 ; VA=005FBE87
c3_at 0xae77, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBE8C
c3_at 0xae79, 2, mov esi, dword [eax] ; VA=005FBE8E
c3_at 0xae7b, 3, call dword [byte esi + 0x30] ; VA=005FBE90
c3_at 0xae7e, 5, mov ecx, strict dword 0x600508 ; VA=005FBE93
c3_at 0xae83, 5, mov edx, strict dword 0x5fdc08 ; VA=005FBE98
c3_at 0xae88, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBE9D
c3_at 0xae8a, 2, mov esi, dword [eax] ; VA=005FBE9F
c3_at 0xae8c, 3, call dword [byte esi + 0x30] ; VA=005FBEA1
c3_at 0xae8f, 5, mov ecx, strict dword 0x600580 ; VA=005FBEA4
c3_at 0xae94, 5, mov edx, strict dword 0x5fdc48 ; VA=005FBEA9
c3_at 0xae99, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBEAE
c3_at 0xae9b, 2, mov esi, dword [eax] ; VA=005FBEB0
c3_at 0xae9d, 3, call dword [byte esi + 0x30] ; VA=005FBEB2
c3_at 0xaea0, 5, mov ecx, strict dword 0x6005b8 ; VA=005FBEB5
c3_at 0xaea5, 5, mov edx, strict dword 0x5fdc84 ; VA=005FBEBA
c3_at 0xaeaa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBEBF
c3_at 0xaeac, 2, mov esi, dword [eax] ; VA=005FBEC1
c3_at 0xaeae, 3, call dword [byte esi + 0x30] ; VA=005FBEC3
c3_at 0xaeb1, 5, mov ecx, strict dword 0x6005d8 ; VA=005FBEC6
c3_at 0xaeb6, 5, mov edx, strict dword 0x5fdcc4 ; VA=005FBECB
c3_at 0xaebb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBED0
c3_at 0xaebd, 2, mov esi, dword [eax] ; VA=005FBED2
c3_at 0xaebf, 3, call dword [byte esi + 0x30] ; VA=005FBED4
c3_at 0xaec2, 5, mov ecx, strict dword 0x6005f4 ; VA=005FBED7
c3_at 0xaec7, 5, mov edx, strict dword 0x5fdcfc ; VA=005FBEDC
c3_at 0xaecc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBEE1
c3_at 0xaece, 2, mov esi, dword [eax] ; VA=005FBEE3
c3_at 0xaed0, 3, call dword [byte esi + 0x30] ; VA=005FBEE5
c3_at 0xaed3, 5, mov ecx, strict dword 0x600608 ; VA=005FBEE8
c3_at 0xaed8, 5, mov edx, strict dword 0x5fdd38 ; VA=005FBEED
c3_at 0xaedd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBEF2
c3_at 0xaedf, 2, mov esi, dword [eax] ; VA=005FBEF4
c3_at 0xaee1, 3, call dword [byte esi + 0x30] ; VA=005FBEF6
c3_at 0xaee4, 5, mov ecx, strict dword 0x600664 ; VA=005FBEF9
c3_at 0xaee9, 5, mov edx, strict dword 0x5fdda0 ; VA=005FBEFE
c3_at 0xaeee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBF03
c3_at 0xaef0, 2, mov esi, dword [eax] ; VA=005FBF05
c3_at 0xaef2, 3, call dword [byte esi + 0x30] ; VA=005FBF07
c3_at 0xaef5, 5, mov ecx, strict dword 0x6006b4 ; VA=005FBF0A
c3_at 0xaefa, 5, mov edx, strict dword 0x5fde18 ; VA=005FBF0F
c3_at 0xaeff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBF14
c3_at 0xaf01, 2, mov esi, dword [eax] ; VA=005FBF16
c3_at 0xaf03, 3, call dword [byte esi + 0x30] ; VA=005FBF18
c3_at 0xaf06, 5, mov ecx, strict dword 0x6006c8 ; VA=005FBF1B
c3_at 0xaf0b, 5, mov edx, strict dword 0x5fde4c ; VA=005FBF20
c3_at 0xaf10, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBF25
c3_at 0xaf12, 2, mov esi, dword [eax] ; VA=005FBF27
c3_at 0xaf14, 3, call dword [byte esi + 0x30] ; VA=005FBF29
c3_at 0xaf17, 5, mov ecx, strict dword 0x6006e4 ; VA=005FBF2C
c3_at 0xaf1c, 5, mov edx, strict dword 0x5fde8c ; VA=005FBF31
c3_at 0xaf21, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBF36
c3_at 0xaf23, 2, mov esi, dword [eax] ; VA=005FBF38
c3_at 0xaf25, 3, call dword [byte esi + 0x30] ; VA=005FBF3A
c3_at 0xaf28, 5, mov ecx, strict dword 0x600700 ; VA=005FBF3D
c3_at 0xaf2d, 5, mov edx, strict dword 0x5fdec8 ; VA=005FBF42
c3_at 0xaf32, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBF47
c3_at 0xaf34, 2, mov esi, dword [eax] ; VA=005FBF49
c3_at 0xaf36, 3, call dword [byte esi + 0x30] ; VA=005FBF4B
c3_at 0xaf39, 5, mov ecx, strict dword 0x60071c ; VA=005FBF4E
c3_at 0xaf3e, 5, mov edx, strict dword 0x5fdf04 ; VA=005FBF53
c3_at 0xaf43, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBF58
c3_at 0xaf45, 2, mov esi, dword [eax] ; VA=005FBF5A
c3_at 0xaf47, 3, call dword [byte esi + 0x30] ; VA=005FBF5C
c3_at 0xaf4a, 5, mov ecx, strict dword 0x600738 ; VA=005FBF5F
c3_at 0xaf4f, 5, mov edx, strict dword 0x5fdf3c ; VA=005FBF64
c3_at 0xaf54, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBF69
c3_at 0xaf56, 2, mov esi, dword [eax] ; VA=005FBF6B
c3_at 0xaf58, 3, call dword [byte esi + 0x30] ; VA=005FBF6D
c3_at 0xaf5b, 5, mov ecx, strict dword 0x600754 ; VA=005FBF70
c3_at 0xaf60, 5, mov edx, strict dword 0x5fdf70 ; VA=005FBF75
c3_at 0xaf65, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBF7A
c3_at 0xaf67, 2, mov esi, dword [eax] ; VA=005FBF7C
c3_at 0xaf69, 3, call dword [byte esi + 0x30] ; VA=005FBF7E
c3_at 0xaf6c, 5, mov ecx, strict dword 0x600774 ; VA=005FBF81
c3_at 0xaf71, 5, mov edx, strict dword 0x5fdfb0 ; VA=005FBF86
c3_at 0xaf76, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBF8B
c3_at 0xaf78, 2, mov esi, dword [eax] ; VA=005FBF8D
c3_at 0xaf7a, 3, call dword [byte esi + 0x30] ; VA=005FBF8F
c3_at 0xaf7d, 5, mov ecx, strict dword 0x600788 ; VA=005FBF92
c3_at 0xaf82, 5, mov edx, strict dword 0x5fdfe0 ; VA=005FBF97
c3_at 0xaf87, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBF9C
c3_at 0xaf89, 2, mov esi, dword [eax] ; VA=005FBF9E
c3_at 0xaf8b, 3, call dword [byte esi + 0x30] ; VA=005FBFA0
c3_at 0xaf8e, 5, mov ecx, strict dword 0x6007a4 ; VA=005FBFA3
c3_at 0xaf93, 5, mov edx, strict dword 0x5fe018 ; VA=005FBFA8
c3_at 0xaf98, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBFAD
c3_at 0xaf9a, 2, mov esi, dword [eax] ; VA=005FBFAF
c3_at 0xaf9c, 3, call dword [byte esi + 0x30] ; VA=005FBFB1
c3_at 0xaf9f, 5, mov ecx, strict dword 0x6007c0 ; VA=005FBFB4
c3_at 0xafa4, 5, mov edx, strict dword 0x5fe048 ; VA=005FBFB9
c3_at 0xafa9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBFBE
c3_at 0xafab, 2, mov esi, dword [eax] ; VA=005FBFC0
c3_at 0xafad, 3, call dword [byte esi + 0x30] ; VA=005FBFC2
c3_at 0xafb0, 5, mov ecx, strict dword 0x6007dc ; VA=005FBFC5
c3_at 0xafb5, 5, mov edx, strict dword 0x5fe090 ; VA=005FBFCA
c3_at 0xafba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBFCF
c3_at 0xafbc, 2, mov esi, dword [eax] ; VA=005FBFD1
c3_at 0xafbe, 3, call dword [byte esi + 0x30] ; VA=005FBFD3
c3_at 0xafc1, 5, mov ecx, strict dword 0x6007fc ; VA=005FBFD6
c3_at 0xafc6, 5, mov edx, strict dword 0x5fe0c8 ; VA=005FBFDB
c3_at 0xafcb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBFE0
c3_at 0xafcd, 2, mov esi, dword [eax] ; VA=005FBFE2
c3_at 0xafcf, 3, call dword [byte esi + 0x30] ; VA=005FBFE4
c3_at 0xafd2, 5, mov ecx, strict dword 0x600840 ; VA=005FBFE7
c3_at 0xafd7, 5, mov edx, strict dword 0x5fe110 ; VA=005FBFEC
c3_at 0xafdc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FBFF1
c3_at 0xafde, 2, mov esi, dword [eax] ; VA=005FBFF3
c3_at 0xafe0, 3, call dword [byte esi + 0x30] ; VA=005FBFF5
c3_at 0xafe3, 5, mov ecx, strict dword 0x600854 ; VA=005FBFF8
c3_at 0xafe8, 5, mov edx, strict dword 0x5fe148 ; VA=005FBFFD
c3_at 0xafed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC002
c3_at 0xafef, 2, mov esi, dword [eax] ; VA=005FC004
c3_at 0xaff1, 3, call dword [byte esi + 0x30] ; VA=005FC006
c3_at 0xaff4, 5, mov ecx, strict dword 0x600884 ; VA=005FC009
c3_at 0xaff9, 5, mov edx, strict dword 0x5fe184 ; VA=005FC00E
c3_at 0xaffe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC013
c3_at 0xb000, 2, mov esi, dword [eax] ; VA=005FC015
c3_at 0xb002, 3, call dword [byte esi + 0x30] ; VA=005FC017
c3_at 0xb005, 5, mov ecx, strict dword 0x600898 ; VA=005FC01A
c3_at 0xb00a, 5, mov edx, strict dword 0x5fe1c0 ; VA=005FC01F
c3_at 0xb00f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC024
c3_at 0xb011, 2, mov esi, dword [eax] ; VA=005FC026
c3_at 0xb013, 3, call dword [byte esi + 0x30] ; VA=005FC028
c3_at 0xb016, 5, mov ecx, strict dword 0x6008b8 ; VA=005FC02B
c3_at 0xb01b, 5, mov edx, strict dword 0x5fe210 ; VA=005FC030
c3_at 0xb020, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC035
c3_at 0xb022, 2, mov esi, dword [eax] ; VA=005FC037
c3_at 0xb024, 3, call dword [byte esi + 0x30] ; VA=005FC039
c3_at 0xb027, 5, mov ecx, strict dword 0x6008d4 ; VA=005FC03C
c3_at 0xb02c, 5, mov edx, strict dword 0x5fe254 ; VA=005FC041
c3_at 0xb031, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC046
c3_at 0xb033, 2, mov esi, dword [eax] ; VA=005FC048
c3_at 0xb035, 3, call dword [byte esi + 0x30] ; VA=005FC04A
c3_at 0xb038, 5, mov ecx, strict dword 0x6008f0 ; VA=005FC04D
c3_at 0xb03d, 5, mov edx, strict dword 0x5fe298 ; VA=005FC052
c3_at 0xb042, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC057
c3_at 0xb044, 2, mov esi, dword [eax] ; VA=005FC059
c3_at 0xb046, 3, call dword [byte esi + 0x30] ; VA=005FC05B
c3_at 0xb049, 5, mov ecx, strict dword 0x600970 ; VA=005FC05E
c3_at 0xb04e, 5, mov edx, strict dword 0x5fe2e8 ; VA=005FC063
c3_at 0xb053, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC068
c3_at 0xb055, 2, mov esi, dword [eax] ; VA=005FC06A
c3_at 0xb057, 3, call dword [byte esi + 0x30] ; VA=005FC06C
c3_at 0xb05a, 5, mov ecx, strict dword 0x6009e8 ; VA=005FC06F
c3_at 0xb05f, 5, mov edx, strict dword 0x5fe340 ; VA=005FC074
c3_at 0xb064, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC079
c3_at 0xb066, 2, mov esi, dword [eax] ; VA=005FC07B
c3_at 0xb068, 3, call dword [byte esi + 0x30] ; VA=005FC07D
c3_at 0xb06b, 5, mov ecx, strict dword 0x600a04 ; VA=005FC080
c3_at 0xb070, 5, mov edx, strict dword 0x5fe374 ; VA=005FC085
c3_at 0xb075, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC08A
c3_at 0xb077, 2, mov esi, dword [eax] ; VA=005FC08C
c3_at 0xb079, 3, call dword [byte esi + 0x30] ; VA=005FC08E
c3_at 0xb07c, 5, mov ecx, strict dword 0x600a20 ; VA=005FC091
c3_at 0xb081, 5, mov edx, strict dword 0x5fe3ac ; VA=005FC096
c3_at 0xb086, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC09B
c3_at 0xb088, 2, mov esi, dword [eax] ; VA=005FC09D
c3_at 0xb08a, 3, call dword [byte esi + 0x30] ; VA=005FC09F
c3_at 0xb08d, 5, mov ecx, strict dword 0x600a34 ; VA=005FC0A2
c3_at 0xb092, 5, mov edx, strict dword 0x5fe3e0 ; VA=005FC0A7
c3_at 0xb097, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC0AC
c3_at 0xb099, 2, mov esi, dword [eax] ; VA=005FC0AE
c3_at 0xb09b, 3, call dword [byte esi + 0x30] ; VA=005FC0B0
c3_at 0xb09e, 5, mov ecx, strict dword 0x600a54 ; VA=005FC0B3
c3_at 0xb0a3, 5, mov edx, strict dword 0x5fe424 ; VA=005FC0B8
c3_at 0xb0a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC0BD
c3_at 0xb0aa, 2, mov esi, dword [eax] ; VA=005FC0BF
c3_at 0xb0ac, 3, call dword [byte esi + 0x30] ; VA=005FC0C1
c3_at 0xb0af, 5, mov ecx, strict dword 0x600a68 ; VA=005FC0C4
c3_at 0xb0b4, 5, mov edx, strict dword 0x5fe458 ; VA=005FC0C9
c3_at 0xb0b9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC0CE
c3_at 0xb0bb, 2, mov esi, dword [eax] ; VA=005FC0D0
c3_at 0xb0bd, 3, call dword [byte esi + 0x30] ; VA=005FC0D2
c3_at 0xb0c0, 5, mov ecx, strict dword 0x600a88 ; VA=005FC0D5
c3_at 0xb0c5, 5, mov edx, strict dword 0x5fe494 ; VA=005FC0DA
c3_at 0xb0ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC0DF
c3_at 0xb0cc, 2, mov esi, dword [eax] ; VA=005FC0E1
c3_at 0xb0ce, 3, call dword [byte esi + 0x30] ; VA=005FC0E3
c3_at 0xb0d1, 5, mov ecx, strict dword 0x600aa4 ; VA=005FC0E6
c3_at 0xb0d6, 5, mov edx, strict dword 0x5fe4c8 ; VA=005FC0EB
c3_at 0xb0db, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC0F0
c3_at 0xb0dd, 2, mov esi, dword [eax] ; VA=005FC0F2
c3_at 0xb0df, 3, call dword [byte esi + 0x30] ; VA=005FC0F4
c3_at 0xb0e2, 5, mov ecx, strict dword 0x600ac4 ; VA=005FC0F7
c3_at 0xb0e7, 5, mov edx, strict dword 0x5fe504 ; VA=005FC0FC
c3_at 0xb0ec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC101
c3_at 0xb0ee, 2, mov esi, dword [eax] ; VA=005FC103
c3_at 0xb0f0, 3, call dword [byte esi + 0x30] ; VA=005FC105
c3_at 0xb0f3, 5, mov ecx, strict dword 0x600ae0 ; VA=005FC108
c3_at 0xb0f8, 5, mov edx, strict dword 0x5fe534 ; VA=005FC10D
c3_at 0xb0fd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC112
c3_at 0xb0ff, 2, mov esi, dword [eax] ; VA=005FC114
c3_at 0xb101, 3, call dword [byte esi + 0x30] ; VA=005FC116
c3_at 0xb104, 5, mov ecx, strict dword 0x600b00 ; VA=005FC119
c3_at 0xb109, 5, mov edx, strict dword 0x5fe56c ; VA=005FC11E
c3_at 0xb10e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC123
c3_at 0xb110, 2, mov esi, dword [eax] ; VA=005FC125
c3_at 0xb112, 3, call dword [byte esi + 0x30] ; VA=005FC127
c3_at 0xb115, 5, mov ecx, strict dword 0x600b1c ; VA=005FC12A
c3_at 0xb11a, 5, mov edx, strict dword 0x5fe5a0 ; VA=005FC12F
c3_at 0xb11f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC134
c3_at 0xb121, 2, mov esi, dword [eax] ; VA=005FC136
c3_at 0xb123, 3, call dword [byte esi + 0x30] ; VA=005FC138
c3_at 0xb126, 5, mov ecx, strict dword 0x600b3c ; VA=005FC13B
c3_at 0xb12b, 5, mov edx, strict dword 0x5fe5dc ; VA=005FC140
c3_at 0xb130, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC145
c3_at 0xb132, 2, mov esi, dword [eax] ; VA=005FC147
c3_at 0xb134, 3, call dword [byte esi + 0x30] ; VA=005FC149
c3_at 0xb137, 5, mov ecx, strict dword 0x600b58 ; VA=005FC14C
c3_at 0xb13c, 5, mov edx, strict dword 0x5fe610 ; VA=005FC151
c3_at 0xb141, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC156
c3_at 0xb143, 2, mov esi, dword [eax] ; VA=005FC158
c3_at 0xb145, 3, call dword [byte esi + 0x30] ; VA=005FC15A
c3_at 0xb148, 5, mov ecx, strict dword 0x600b78 ; VA=005FC15D
c3_at 0xb14d, 5, mov edx, strict dword 0x5fe64c ; VA=005FC162
c3_at 0xb152, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC167
c3_at 0xb154, 2, mov esi, dword [eax] ; VA=005FC169
c3_at 0xb156, 3, call dword [byte esi + 0x30] ; VA=005FC16B
c3_at 0xb159, 5, mov ecx, strict dword 0x600b94 ; VA=005FC16E
c3_at 0xb15e, 5, mov edx, strict dword 0x5fe680 ; VA=005FC173
c3_at 0xb163, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC178
c3_at 0xb165, 2, mov esi, dword [eax] ; VA=005FC17A
c3_at 0xb167, 3, call dword [byte esi + 0x30] ; VA=005FC17C
c3_at 0xb16a, 5, mov ecx, strict dword 0x600bb4 ; VA=005FC17F
c3_at 0xb16f, 5, mov edx, strict dword 0x5fe6bc ; VA=005FC184
c3_at 0xb174, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC189
c3_at 0xb176, 2, mov esi, dword [eax] ; VA=005FC18B
c3_at 0xb178, 3, call dword [byte esi + 0x30] ; VA=005FC18D
c3_at 0xb17b, 5, mov ecx, strict dword 0x600c2c ; VA=005FC190
c3_at 0xb180, 5, mov edx, strict dword 0x5fe768 ; VA=005FC195
c3_at 0xb185, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC19A
c3_at 0xb187, 2, mov esi, dword [eax] ; VA=005FC19C
c3_at 0xb189, 3, call dword [byte esi + 0x30] ; VA=005FC19E
c3_at 0xb18c, 5, mov ecx, strict dword 0x600ca4 ; VA=005FC1A1
c3_at 0xb191, 5, mov edx, strict dword 0x5fe870 ; VA=005FC1A6
c3_at 0xb196, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC1AB
c3_at 0xb198, 2, mov esi, dword [eax] ; VA=005FC1AD
c3_at 0xb19a, 3, call dword [byte esi + 0x30] ; VA=005FC1AF
c3_at 0xb19d, 5, mov ecx, strict dword 0x600d20 ; VA=005FC1B2
c3_at 0xb1a2, 5, mov edx, strict dword 0x5fe94c ; VA=005FC1B7
c3_at 0xb1a7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC1BC
c3_at 0xb1a9, 2, mov esi, dword [eax] ; VA=005FC1BE
c3_at 0xb1ab, 3, call dword [byte esi + 0x30] ; VA=005FC1C0
c3_at 0xb1ae, 5, mov ecx, strict dword 0x600d90 ; VA=005FC1C3
c3_at 0xb1b3, 5, mov edx, strict dword 0x5fea54 ; VA=005FC1C8
c3_at 0xb1b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC1CD
c3_at 0xb1ba, 2, mov esi, dword [eax] ; VA=005FC1CF
c3_at 0xb1bc, 3, call dword [byte esi + 0x30] ; VA=005FC1D1
c3_at 0xb1bf, 5, mov ecx, strict dword 0x600ddc ; VA=005FC1D4
c3_at 0xb1c4, 5, mov edx, strict dword 0x5feac0 ; VA=005FC1D9
c3_at 0xb1c9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC1DE
c3_at 0xb1cb, 2, mov esi, dword [eax] ; VA=005FC1E0
c3_at 0xb1cd, 3, call dword [byte esi + 0x30] ; VA=005FC1E2
c3_at 0xb1d0, 5, mov ecx, strict dword 0x600e2c ; VA=005FC1E5
c3_at 0xb1d5, 5, mov edx, strict dword 0x5feb44 ; VA=005FC1EA
c3_at 0xb1da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC1EF
c3_at 0xb1dc, 2, mov esi, dword [eax] ; VA=005FC1F1
c3_at 0xb1de, 3, call dword [byte esi + 0x30] ; VA=005FC1F3
c3_at 0xb1e1, 5, mov ecx, strict dword 0x600e60 ; VA=005FC1F6
c3_at 0xb1e6, 5, mov edx, strict dword 0x5feb94 ; VA=005FC1FB
c3_at 0xb1eb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC200
c3_at 0xb1ed, 2, mov esi, dword [eax] ; VA=005FC202
c3_at 0xb1ef, 3, call dword [byte esi + 0x30] ; VA=005FC204
c3_at 0xb1f2, 5, mov ecx, strict dword 0x600e98 ; VA=005FC207
c3_at 0xb1f7, 5, mov edx, strict dword 0x5febec ; VA=005FC20C
c3_at 0xb1fc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC211
c3_at 0xb1fe, 2, mov esi, dword [eax] ; VA=005FC213
c3_at 0xb200, 3, call dword [byte esi + 0x30] ; VA=005FC215
c3_at 0xb203, 5, mov ecx, strict dword 0x600f28 ; VA=005FC218
c3_at 0xb208, 5, mov edx, strict dword 0x5fecdc ; VA=005FC21D
c3_at 0xb20d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC222
c3_at 0xb20f, 2, mov esi, dword [eax] ; VA=005FC224
c3_at 0xb211, 3, call dword [byte esi + 0x30] ; VA=005FC226
c3_at 0xb214, 5, mov ecx, strict dword 0x600f8c ; VA=005FC229
c3_at 0xb219, 5, mov edx, strict dword 0x5fed48 ; VA=005FC22E
c3_at 0xb21e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC233
c3_at 0xb220, 2, mov esi, dword [eax] ; VA=005FC235
c3_at 0xb222, 3, call dword [byte esi + 0x30] ; VA=005FC237
c3_at 0xb225, 5, mov ecx, strict dword 0x600fcc ; VA=005FC23A
c3_at 0xb22a, 5, mov edx, strict dword 0x5fedb4 ; VA=005FC23F
c3_at 0xb22f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC244
c3_at 0xb231, 2, mov esi, dword [eax] ; VA=005FC246
c3_at 0xb233, 3, call dword [byte esi + 0x30] ; VA=005FC248
c3_at 0xb236, 5, mov ecx, strict dword 0x600fdc ; VA=005FC24B
c3_at 0xb23b, 5, mov edx, strict dword 0x5fede0 ; VA=005FC250
c3_at 0xb240, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC255
c3_at 0xb242, 2, mov esi, dword [eax] ; VA=005FC257
c3_at 0xb244, 3, call dword [byte esi + 0x30] ; VA=005FC259
c3_at 0xb247, 5, mov ecx, strict dword 0x600ff0 ; VA=005FC25C
c3_at 0xb24c, 5, mov edx, strict dword 0x5fee14 ; VA=005FC261
c3_at 0xb251, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC266
c3_at 0xb253, 2, mov esi, dword [eax] ; VA=005FC268
c3_at 0xb255, 3, call dword [byte esi + 0x30] ; VA=005FC26A
c3_at 0xb258, 5, mov ecx, strict dword 0x60100c ; VA=005FC26D
c3_at 0xb25d, 5, mov edx, strict dword 0x5fee4c ; VA=005FC272
c3_at 0xb262, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC277
c3_at 0xb264, 2, mov esi, dword [eax] ; VA=005FC279
c3_at 0xb266, 3, call dword [byte esi + 0x30] ; VA=005FC27B
c3_at 0xb269, 5, mov ecx, strict dword 0x601028 ; VA=005FC27E
c3_at 0xb26e, 5, mov edx, strict dword 0x5fee90 ; VA=005FC283
c3_at 0xb273, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC288
c3_at 0xb275, 2, mov esi, dword [eax] ; VA=005FC28A
c3_at 0xb277, 3, call dword [byte esi + 0x30] ; VA=005FC28C
c3_at 0xb27a, 5, mov ecx, strict dword 0x601044 ; VA=005FC28F
c3_at 0xb27f, 5, mov edx, strict dword 0x5feec8 ; VA=005FC294
c3_at 0xb284, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC299
c3_at 0xb286, 2, mov esi, dword [eax] ; VA=005FC29B
c3_at 0xb288, 3, call dword [byte esi + 0x30] ; VA=005FC29D
c3_at 0xb28b, 5, mov ecx, strict dword 0x601060 ; VA=005FC2A0
c3_at 0xb290, 5, mov edx, strict dword 0x5fef08 ; VA=005FC2A5
c3_at 0xb295, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC2AA
c3_at 0xb297, 2, mov esi, dword [eax] ; VA=005FC2AC
c3_at 0xb299, 3, call dword [byte esi + 0x30] ; VA=005FC2AE
c3_at 0xb29c, 5, mov ecx, strict dword 0x6010ec ; VA=005FC2B1
c3_at 0xb2a1, 5, mov edx, strict dword 0x5fef50 ; VA=005FC2B6
c3_at 0xb2a6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FC2BB
c3_at 0xb2a8, 2, mov ebx, dword [eax] ; VA=005FC2BD
c3_at 0xb2aa, 3, call dword [byte ebx + 0x30] ; VA=005FC2BF
c3_at 0xb2ad, 2, mov al, strict byte 1 ; VA=005FC2C2
c3_at 0xb2af, 1, pop esi ; VA=005FC2C4
c3_at 0xb2b0, 1, pop ebx ; VA=005FC2C5
c3_at 0xb2b1, 1, ret ; VA=005FC2C6
opaque 0xb2b2, 0x1fb6c7, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[0], VA 005FC2C8..005FC301
    dd -1, 48
    db `procedure SetCameraProgressEnable(bval: Boolean)`
    db 0
opaque 0xb2ec, 0x1fb701, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[1], VA 005FC304..005FC339
    dd -1, 44
    db ` function GetCameraProgressEnable(): Boolean`
    db 0
opaque 0xb324, 0x1fb739, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[2], VA 005FC33C..005FC384
    dd -1, 63
    db `procedure SetCameraControlMode(const cameracontrolmode: String)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[3], VA 005FC384..005FC3B5
    dd -1, 40
    db ` function GetCameraControlMode(): String`
    db 0
opaque 0xb3a0, 0x1fb7b5, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[4], VA 005FC3B8..005FC3FA
    dd -1, 57
    db `procedure SetCameraControlMouseWheelRotate(val : Boolean)`
    db 0
opaque 0xb3e5, 0x1fb7fa, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[5], VA 005FC3FC..005FC440
    dd -1, 59
    db `procedure SetCameraControlMouseWheelDistance(val : Boolean)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[6], VA 005FC440..005FC47D
    dd -1, 52
    db ` function GetCameraControlMouseWheelRotate : Boolean`
    db 0
opaque 0xb468, 0x1fb87d, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[7], VA 005FC480..005FC4BF
    dd -1, 54
    db ` function GetCameraControlMouseWheelDistance : Boolean`
    db 0
opaque 0xb4aa, 0x1fb8bf, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[8], VA 005FC4C0..005FC4FC
    dd -1, 51
    db `procedure SetCameraTrackListEnable(enable: Boolean)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[9], VA 005FC4FC..005FC532
    dd -1, 45
    db ` function GetCameraTrackListEnable(): Boolean`
    db 0
opaque 0xb51d, 0x1fb932, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[10], VA 005FC534..005FC591
    dd -1, 84
    db `procedure SetCameraTrackMovementMode(const name: String; const movementmode: String)`
    db 0
opaque 0xb57c, 0x1fb991, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[11], VA 005FC594..005FC5DD
    dd -1, 64
    db ` function GetCameraTrackMovementMode(const name: String): String`
    db 0
opaque 0xb5c8, 0x1fb9dd, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[12], VA 005FC5E0..005FC618
    dd -1, 47
    db ` function GetCameraCurrentTrackIndex(): Integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[13], VA 005FC618..005FC64D
    dd -1, 44
    db ` function GetCameraTrackListCount(): Integer`
    db 0
opaque 0xb638, 0x1fba4d, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[14], VA 005FC650..005FC679
    dd -1, 32
    db `procedure CameraTrackListClear()`
    db 0
opaque 0xb664, 0x1fba79, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[15], VA 005FC67C..005FC6B3
    dd -1, 46
    db `procedure CameraTrackClear(const name: String)`
    db 0
opaque 0xb69e, 0x1fbab3, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[16], VA 005FC6B4..005FC6E8
    dd -1, 43
    db `procedure DeleteCameraTrack(index: Integer)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[17], VA 005FC6E8..005FC73C
    dd -1, 75
    db `procedure DeleteCameraTrackPointByIndex(const name: String; index: Integer)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[18], VA 005FC73C..005FC780
    dd -1, 59
    db ` function GetCameraTrackNameByIndex(index: Integer): String`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[19], VA 005FC780..005FC7C9
    dd -1, 64
    db ` function GetCameraTrackIndexByName(const name: String): Integer`
    db 0
opaque 0xb7b4, 0x1fbbc9, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[20], VA 005FC7CC..005FC815
    dd -1, 64
    db `procedure SetCameraCurrentTrackIndex(currenttrackindex: Integer)`
    db 0
opaque 0xb800, 0x1fbc15, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[21], VA 005FC818..005FC85F
    dd -1, 62
    db `procedure SetMainCameraRotateXYZ(x: Float; y: Float; z: Float)`
    db 0
opaque 0xb84a, 0x1fbc5f, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[22], VA 005FC860..005FC8AD
    dd -1, 68
    db `procedure SetMainCameraRotateToTargetDir(rotatetotargetdir: Boolean)`
    db 0
opaque 0xb898, 0x1fbcad, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[23], VA 005FC8B0..005FC8EE
    dd -1, 53
    db `procedure SetMainCameraPositionXZ(x: Float; z: Float)`
    db 0
opaque 0xb8d9, 0x1fbcee, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[24], VA 005FC8F0..005FC932
    dd -1, 57
    db `procedure SetMainCameraMoveToTargetXZ(x: Float; z: Float)`
    db 0
opaque 0xb91d, 0x1fbd32, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[25], VA 005FC934..005FC96E
    dd -1, 49
    db `procedure SetMainCameraMoveToTarget(val: Boolean)`
    db 0
opaque 0xb959, 0x1fbd6e, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[26], VA 005FC970..005FC9A5
    dd -1, 44
    db ` function GetMainCameraMoveToTarget: Boolean`
    db 0
opaque 0xb990, 0x1fbda5, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[27], VA 005FC9A8..005FC9E5
    dd -1, 52
    db `procedure SetMainCameraMoveToTargetSpeed(val: Float)`
    db 0
opaque 0xb9d0, 0x1fbde5, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[28], VA 005FC9E8..005FCA20
    dd -1, 47
    db ` function GetMainCameraMoveToTargetSpeed: Float`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[29], VA 005FCA20..005FCA7B
    dd -1, 82
    db `procedure GetCameraAbsoluteLeftDirection(var x: Float; var y: Float; var z: Float)`
    db 0
opaque 0xba66, 0x1fbe7b, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[30], VA 005FCA7C..005FCAD8
    dd -1, 83
    db `procedure GetCameraAbsoluteRightDirection(var x: Float; var y: Float; var z: Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[31], VA 005FCAD8..005FCB36
    dd -1, 85
    db `procedure GetCameraAbsoluteForwardDirection(var x: Float; var y: Float; var z: Float)`
    db 0
opaque 0xbb21, 0x1fbf36, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[32], VA 005FCB38..005FCB97
    dd -1, 86
    db `procedure GetCameraAbsoluteBackwardDirection(var x: Float; var y: Float; var z: Float)`
    db 0
opaque 0xbb82, 0x1fbf97, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[33], VA 005FCB98..005FCBEE
    dd -1, 77
    db `procedure GetCameraAbsolutePosition(var x: Float; var y: Float; var z: Float)`
    db 0
opaque 0xbbd9, 0x1fbfee, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[34], VA 005FCBF0..005FCC3E
    dd -1, 69
    db `procedure GetCameraPosition(var x: Float; var y: Float; var z: Float)`
    db 0
opaque 0xbc29, 0x1fc03e, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[35], VA 005FCC40..005FCC94
    dd -1, 75
    db `procedure GetCameraTargetPosition(var x: Float; var y: Float; var z: Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[36], VA 005FCC94..005FCCC8
    dd -1, 43
    db ` function GetCameraElasticDistance(): Float`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[37], VA 005FCCC8..005FCD16
    dd -1, 69
    db `procedure SetCameraElasticMoveDirection(x: Float; y: Float; z: Float)`
    db 0
opaque 0xbd01, 0x1fc116, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[38], VA 005FCD18..005FCD50
    dd -1, 47
    db `procedure SetCameraElasticDistance(dist: Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[39], VA 005FCD50..005FCD8E
    dd -1, 53
    db `procedure SetCameraElasticRotateFactor(factor: Float)`
    db 0
opaque 0xbd79, 0x1fc18e, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[40], VA 005FCD90..005FCDCF
    dd -1, 54
    db `procedure SetCameraElasticVRotateFactor(factor: Float)`
    db 0
opaque 0xbdba, 0x1fc1cf, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[41], VA 005FCDD0..005FCE0C
    dd -1, 51
    db `procedure SetCameraElasticMoveFactor(factor: Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[42], VA 005FCE0C..005FCE3C
    dd -1, 39
    db `procedure SetCameraElasticMoveTurnOff()`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[43], VA 005FCE3C..005FCE70
    dd -1, 43
    db `procedure SetCameraElasticRotationTurnOff()`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[44], VA 005FCE70..005FCEB2
    dd -1, 57
    db `procedure SetCameraElasticTargetObject(gohandle: Integer)`
    db 0
opaque 0xbe9d, 0x1fc2b2, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[45], VA 005FCEB4..005FCEEE
    dd -1, 49
    db ` function GetCameraElasticTargetObject(): Integer`
    db 0
opaque 0xbed9, 0x1fc2ee, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[46], VA 005FCEF0..005FCF40
    dd -1, 71
    db ` function GetCameraElasticAbsoluteHeightByXZ(x: Float; z: Float): Float`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[47], VA 005FCF40..005FCF89
    dd -1, 64
    db ` function GetCameraAbsoluteHeightByXZ(x: Float; z: Float): Float`
    db 0
opaque 0xbf74, 0x1fc389, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[48], VA 005FCF8C..005FCFB8
    dd -1, 35
    db ` function AddCameraTrack(): Integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[49], VA 005FCFB8..005FD049
    dd -1, 136
    db `procedure AddCameraTrackPoint(const name: String; targetx: Float; targety: Float; targetz: Float; eyex: Float; eyey: Float; eyez: Float)`
    db 0
opaque 0xc034, 0x1fc449, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[50], VA 005FD04C..005FD0F0
    dd -1, 155
    db `procedure InsertCameraTrackPoint(const name: String; index: Integer; targetx: Float; targety: Float; targetz: Float; eyex: Float; eyey: Float; eyez: Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[51], VA 005FD0F0..005FD152
    dd -1, 89
    db `procedure SetCameraTrackAccelerationFactor(const name: String; accelerationfactor: Float)`
    db 0
opaque 0xc13d, 0x1fc552, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[52], VA 005FD154..005FD1C0
    dd -1, 99
    db `procedure SetCameraTrackSmoothMoveStepInterval(const name: String; smoothmovestepinterval: Integer)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[53], VA 005FD1C0..005FD21A
    dd -1, 81
    db `procedure SetCameraTrackSmoothMoveStep(const name: String; smoothmovestep: Float)`
    db 0
opaque 0xc205, 0x1fc61a, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[54], VA 005FD21C..005FD26C
    dd -1, 71
    db `procedure SetCameraTrackSmoothMoveTime(const name: String; time: Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[55], VA 005FD26C..005FD2C1
    dd -1, 76
    db `procedure SetCameraTrackSmoothLocalMoveTime(const name: String; time: Float)`
    db 0
opaque 0xc2ac, 0x1fc6c1, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[56], VA 005FD2C4..005FD33A
    dd -1, 109
    db `procedure SetCameraTrackSmoothLocalMoveStepInterval(const name: String; smoothlocalmovestepinterval: Integer)`
    db 0
opaque 0xc325, 0x1fc73a, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[57], VA 005FD33C..005FD3A0
    dd -1, 91
    db `procedure SetCameraTrackSmoothLocalMoveStep(const name: String; smoothlocalmovestep: Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[58], VA 005FD3A0..005FD3EC
    dd -1, 67
    db `procedure SetCameraTrackSmooth(const name: String; smooth: Boolean)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[59], VA 005FD3EC..005FD430
    dd -1, 59
    db ` function GetCameraTrackSmooth(const name: String): Boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[60], VA 005FD430..005FD47A
    dd -1, 65
    db ` function GetCameraTrackSmoothMoveTime(const name: String): Float`
    db 0
opaque 0xc465, 0x1fc87a, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[61], VA 005FD47C..005FD4CB
    dd -1, 70
    db ` function GetCameraTrackSmoothLocalMoveTime(const name: String): Float`
    db 0
opaque 0xc4b6, 0x1fc8cb, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[62], VA 005FD4CC..005FD50F
    dd -1, 58
    db `procedure SetCameraMoveSpeedToMark(movespeedtomark: Float)`
    db 0
opaque 0xc4fa, 0x1fc90f, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[63], VA 005FD510..005FD544
    dd -1, 43
    db ` function GetCameraMoveSpeedToMark(): Float`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[64], VA 005FD544..005FD587
    dd -1, 58
    db `procedure SetCameraTurnSpeedToMark(turnspeedtomark: Float)`
    db 0
opaque 0xc572, 0x1fc987, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[65], VA 005FD588..005FD5BC
    dd -1, 43
    db ` function GetCameraTurnSpeedToMark(): Float`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[66], VA 005FD5BC..005FD60E
    dd -1, 73
    db `procedure SetCameraRelativeMarkQuarter(const relativemarkquarter: String)`
    db 0
opaque 0xc5f9, 0x1fca0e, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[67], VA 005FD610..005FD649
    dd -1, 48
    db ` function GetCameraRelativeMarkQuarter(): String`
    db 0
opaque 0xc634, 0x1fca49, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[68], VA 005FD64C..005FD693
    dd -1, 62
    db `procedure SetCameraMoveToMarkObject(movetomarkobject: Boolean)`
    db 0
opaque 0xc67e, 0x1fca93, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[69], VA 005FD694..005FD6CB
    dd -1, 46
    db ` function GetCameraMoveToMarkObject(): Boolean`
    db 0
opaque 0xc6b6, 0x1fcacb, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[70], VA 005FD6CC..005FD713
    dd -1, 62
    db `procedure SetCameraTurnToMarkObject(turntomarkobject: Boolean)`
    db 0
opaque 0xc6fe, 0x1fcb13, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[71], VA 005FD714..005FD74B
    dd -1, 46
    db ` function GetCameraTurnToMarkObject(): Boolean`
    db 0
opaque 0xc736, 0x1fcb4b, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[72], VA 005FD74C..005FD78D
    dd -1, 56
    db `procedure SetCameraMarkObjectByHandle(gohandle: integer)`
    db 0
opaque 0xc778, 0x1fcb8d, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[73], VA 005FD790..005FD7C7
    dd -1, 46
    db ` function GetCameraMarkObjectHandle(): integer`
    db 0
opaque 0xc7b2, 0x1fcbc7, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[74], VA 005FD7C8..005FD805
    dd -1, 52
    db `procedure SetCameraAutoRayCast(autoraycast: Boolean)`
    db 0
opaque 0xc7f0, 0x1fcc05, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[75], VA 005FD808..005FD83A
    dd -1, 41
    db ` function GetCameraAutoRayCast(): Boolean`
    db 0
opaque 0xc825, 0x1fcc3a, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[76], VA 005FD83C..005FD876
    dd -1, 49
    db `procedure AddCameraInfo(const cameraname: String)`
    db 0
opaque 0xc861, 0x1fcc76, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[77], VA 005FD878..005FD8A6
    dd -1, 37
    db ` function GetCameraInfoCount: Integer`
    db 0
opaque 0xc891, 0x1fcca6, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[78], VA 005FD8A8..005FD8F3
    dd -1, 66
    db ` function GetCameraInfoNameByIndex(const index : Integer) : String`
    db 0
opaque 0xc8de, 0x1fccf3, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[79], VA 005FD8F4..005FD93E
    dd -1, 65
    db `procedure CameraInfoSaveFromCurrentView(const cameraname: String)`
    db 0
opaque 0xc929, 0x1fcd3e, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[80], VA 005FD940..005FD989
    dd -1, 64
    db `procedure CameraInfoNormalizeToElastic(const cameraname: String)`
    db 0
opaque 0xc974, 0x1fcd89, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[81], VA 005FD98C..005FD9DA
    dd -1, 69
    db `procedure CameraInfoNormalizeToFreeRotation(const cameraname: String)`
    db 0
opaque 0xc9c5, 0x1fcdda, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[82], VA 005FD9DC..005FDA56
    dd -1, 113
    db ` function CameraInfoLoadWithProperties(tx: Float; ty: Float; tz: Float; cx: Float; cy: Float; cz: Float): Boolean`
    db 0
opaque 0xca41, 0x1fce56, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[83], VA 005FDA58..005FDAEC
    dd -1, 139
    db ` function CameraInfoSaveWithProperties(const cameraname: String; tx: Float; ty: Float; tz: Float; cx: Float; cy: Float; cz: Float): Boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[84], VA 005FDAEC..005FDB5D
    dd -1, 104
    db ` function CameraInfoReadProperties(const cameraname: String; var tx, ty, tz, cx, cy, cz: Float): Boolean`
    db 0
opaque 0xcb48, 0x1fcf5d, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[85], VA 005FDB60..005FDBA8
    dd -1, 63
    db `procedure CameraInfoLoadToCurrentView(const cameraname: String)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[86], VA 005FDBA8..005FDBFF
    dd -1, 78
    db `procedure CameraInfoAssignFromCamera(const cameraname, fromcameraname: String)`
    db 0
opaque 0xcbea, 0x1fcfff, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[87], VA 005FDC00..005FDC3D
    dd -1, 52
    db `procedure DeleteCameraInfo(const cameraname: String)`
    db 0
opaque 0xcc28, 0x1fd03d, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[88], VA 005FDC40..005FDC7A
    dd -1, 49
    db `procedure SetCameraInfoSmoothingTime(time: Float)`
    db 0
opaque 0xcc65, 0x1fd07a, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[89], VA 005FDC7C..005FDCBC
    dd -1, 55
    db `procedure SetCameraInfoSmoothingChange(change: Boolean)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[90], VA 005FDCBC..005FDCF2
    dd -1, 45
    db ` function GetCameraInfoSmoothingTime(): Float`
    db 0
opaque 0xccdd, 0x1fd0f2, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[91], VA 005FDCF4..005FDD2E
    dd -1, 49
    db ` function GetCameraInfoSmoothingChange(): Boolean`
    db 0
opaque 0xcd19, 0x1fd12e, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[92], VA 005FDD30..005FDD95
    dd -1, 92
    db `procedure SetCameraElasticRestrict(leftx: Float; topy: Float; rightx: Float; bottomy: Float)`
    db 0
opaque 0xcd80, 0x1fd195, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[93], VA 005FDD98..005FDE0D
    dd -1, 108
    db `procedure GetCameraElasticRestrict(var leftx: Float; var topy: Float; var rightx: Float; var bottomy: Float)`
    db 0
opaque 0xcdf8, 0x1fd20d, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[94], VA 005FDE10..005FDE44
    dd -1, 43
    db ` function IsCameraMoveToPosition(): Boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[95], VA 005FDE44..005FDE82
    dd -1, 53
    db `procedure SetCameraElasticTargetDistance(dist: Float)`
    db 0
opaque 0xce6d, 0x1fd282, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[96], VA 005FDE84..005FDEBE
    dd -1, 49
    db ` function GetCameraElasticTargetDistance(): Float`
    db 0
opaque 0xcea9, 0x1fd2be, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[97], VA 005FDEC0..005FDEFC
    dd -1, 51
    db `procedure SetCameraElasticTargetAngle(angle: Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[98], VA 005FDEFC..005FDF33
    dd -1, 46
    db ` function GetCameraElasticTargetAngle(): Float`
    db 0
opaque 0xcf1e, 0x1fd333, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[99], VA 005FDF34..005FDF65
    dd -1, 40
    db ` function GetCameraDistToGroups(): Float`
    db 0
opaque 0xcf50, 0x1fd365, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[100], VA 005FDF68..005FDFA5
    dd -1, 52
    db `procedure SetCameraDistToGroups(disttogroups: Float)`
    db 0
opaque 0xcf90, 0x1fd3a5, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[101], VA 005FDFA8..005FDFD6
    dd -1, 37
    db ` function GetCameraBounded(): Boolean`
    db 0
opaque 0xcfc1, 0x1fd3d6, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[102], VA 005FDFD8..005FE00D
    dd -1, 44
    db `procedure SetCameraBounded(bounded: Boolean)`
    db 0
opaque 0xcff8, 0x1fd40d, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[103], VA 005FE010..005FE03F
    dd -1, 38
    db `function GetCameraHeightTarget : Float`
    db 0
opaque 0xd02a, 0x1fd43f, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[104], VA 005FE040..005FE087
    dd -1, 62
    db `procedure SetCameraPropertiesFromFile(const sfilename: String)`
    db 0
opaque 0xd072, 0x1fd487, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[105], VA 005FE088..005FE0BD
    dd -1, 44
    db ` function GetCameraPropertieFileName: String`
    db 0
opaque 0xd0a8, 0x1fd4bd, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[106], VA 005FE0C0..005FE105
    dd -1, 60
    db ` function GetCameraExist(const cameraname: String) : boolean`
    db 0
opaque 0xd0f0, 0x1fd505, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[107], VA 005FE108..005FE140
    dd -1, 47
    db ` function GetCameraFreeRotationMode() : Boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[108], VA 005FE140..005FE17C
    dd -1, 51
    db ` function GetCameraDistanceToTargetObject() : Float`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[109], VA 005FE17C..005FE1B6
    dd -1, 49
    db ` function GetCameraDynamicFocalLength() : Boolean`
    db 0
opaque 0xd1a1, 0x1fd5b6, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[110], VA 005FE1B8..005FE205
    dd -1, 68
    db `procedure SetCameraDynamicFocalLength(adynamicfocallength : Boolean)`
    db 0
opaque 0xd1f0, 0x1fd605, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[111], VA 005FE208..005FE24C
    dd -1, 59
    db `procedure SetCameraElasticModesTargetRayCast(val : Boolean)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[112], VA 005FE24C..005FE290
    dd -1, 59
    db `procedure SetCameraElasticModesCameraRayCast(val : Boolean)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[113], VA 005FE290..005FE2DE
    dd -1, 69
    db ` function CameraInfoReadDepthOfView(const cameraname: String) : Float`
    db 0
opaque 0xd2c9, 0x1fd6de, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[114], VA 005FE2E0..005FE338
    dd -1, 79
    db `procedure CameraInfoWriteDepthOfView(const cameraname: String; const d : Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[115], VA 005FE338..005FE369
    dd -1, 40
    db ` function GetCameraDepthOfView() : Float`
    db 0
opaque 0xd354, 0x1fd769, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[116], VA 005FE36C..005FE3A4
    dd -1, 47
    db `procedure SetCameraDepthOfView(const d : Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[117], VA 005FE3A4..005FE3D6
    dd -1, 41
    db ` function GetCameraDynamicDOF() : Boolean`
    db 0
opaque 0xd3c1, 0x1fd7d6, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[118], VA 005FE3D8..005FE41A
    dd -1, 57
    db `procedure SetCameraDynamicDOF(const dynamicdof : Boolean)`
    db 0
opaque 0xd405, 0x1fd81a, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[119], VA 005FE41C..005FE44F
    dd -1, 42
    db ` function GetCameraDynFogDepth() : Boolean`
    db 0
opaque 0xd43a, 0x1fd84f, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[120], VA 005FE450..005FE48C
    dd -1, 51
    db `procedure SetCameraDynFogDepth(const val : Boolean)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[121], VA 005FE48C..005FE4BD
    dd -1, 40
    db ` function GetCameraDynFogStart() : Float`
    db 0
opaque 0xd4a8, 0x1fd8bd, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[122], VA 005FE4C0..005FE4FA
    dd -1, 49
    db `procedure SetCameraDynFogStart(const val : Float)`
    db 0
opaque 0xd4e5, 0x1fd8fa, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[123], VA 005FE4FC..005FE52B
    dd -1, 38
    db ` function GetCameraDynFogEnd() : Float`
    db 0
opaque 0xd516, 0x1fd92b, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[124], VA 005FE52C..005FE564
    dd -1, 47
    db `procedure SetCameraDynFogEnd(const val : Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[125], VA 005FE564..005FE597
    dd -1, 42
    db ` function GetCameraDynFogDensity() : Float`
    db 0
opaque 0xd582, 0x1fd997, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[126], VA 005FE598..005FE5D4
    dd -1, 51
    db `procedure SetCameraDynFogDensity(const val : Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[127], VA 005FE5D4..005FE605
    dd -1, 40
    db ` function GetCameraDynFogPower() : Float`
    db 0
opaque 0xd5f0, 0x1fda05, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[128], VA 005FE608..005FE642
    dd -1, 49
    db `procedure SetCameraDynFogPower(const val : Float)`
    db 0
opaque 0xd62d, 0x1fda42, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[129], VA 005FE644..005FE676
    dd -1, 41
    db ` function GetCameraDynFogOffset() : Float`
    db 0
opaque 0xd661, 0x1fda76, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[130], VA 005FE678..005FE6B3
    dd -1, 50
    db `procedure SetCameraDynFogOffset(const val : Float)`
    db 0
opaque 0xd69e, 0x1fdab3, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[131], VA 005FE6B4..005FE75D
    dd -1, 160
    db `procedure SetCameraRestrictInfo(const leftx, rightx, forwardy, backwardy, heighttargetmin, sphereheight, sphereheightmin, spherelength, spherelengthmin : Float)`
    db 0
opaque 0xd748, 0x1fdb5d, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[132], VA 005FE760..005FE867
    dd -1, 254
    db `procedure GetCameraRestrictInfo(var leftx : Float; var rightx : Float; var forwardy : Float; var backwardy : Float; var heighttargetmin : Float; var sphereheight : Float; var sphereheightmin : Float; var spherelength : Float; var spherelengthmin : Float)`
    db 0
opaque 0xd852, 0x1fdc67, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[133], VA 005FE868..005FE941
    dd -1, 208
    db `procedure SetCameraFreeRotationInfo(const minheightminangle, minheightmaxangle, maxheightminangle, maxheightmaxangle, anglelerppower, mindisttotargetobject, maxdisttotargetobject, maxheightlerpfactor : Float)`
    db 0
opaque 0xd92c, 0x1fdd41, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[134], VA 005FE944..005FEA4C
    dd -1, 255
    db `procedure GetCameraFreeRotationInfo(var minheightminangle:Float;var minheightmaxangle:Float;var maxheightminangle:Float;var maxheightmaxangle:Float;var anglelerppower:Float;var MinDistToTarget:Float;var MaxDistToTarget:Float;var maxheightlerpfactor:Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[135], VA 005FEA4C..005FEAB7
    dd -1, 98
    db `procedure SetCameraFocalLengthInfo(const minfocallength, maxfocallength, focallengthpower : Float)`
    db 0
opaque 0xdaa2, 0x1fdeb7, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[136], VA 005FEAB8..005FEB39
    dd -1, 120
    db `procedure GetCameraFocalLengthInfo(var minfocallength : Float; var maxfocallength : Float; var focallengthpower : Float)`
    db 0
opaque 0xdb24, 0x1fdf39, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[137], VA 005FEB3C..005FEB8A
    dd -1, 69
    db `procedure SetCameraSceneScale(const scenescalex, scenescaley : Float)`
    db 0
opaque 0xdb75, 0x1fdf8a, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[138], VA 005FEB8C..005FEBE4
    dd -1, 79
    db `procedure GetCameraSceneScale(var scenescalex : Float; var scenescaley : Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[139], VA 005FEBE4..005FECD1
    dd -1, 228
    db `procedure GetCameraFrustumQuadrangle(var x0 : Float; var y0 : Float; var z0 : Float; var x1 : Float; var y1 : Float; var z1 : Float; var x2 : Float; var y2 : Float; var z2 : Float; var x3 : Float; var y3 : Float; var z3 : Float)`
    db 0
opaque 0xdcbc, 0x1fe0d1, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[140], VA 005FECD4..005FED3E
    dd -1, 97
    db ` function GetCameraFieldOfViewByFocalLength(const focallength, viewportdimension : Float) : Float`
    db 0
opaque 0xdd29, 0x1fe13e, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[141], VA 005FED40..005FEDAA
    dd -1, 97
    db ` function GetCameraFocalLengthByFieldOfView(const fieldofview, viewportdimension : Float) : Float`
    db 0
opaque 0xdd95, 0x1fe1aa, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[142], VA 005FEDAC..005FEDD8
    dd -1, 35
    db ` function GetCameraHandle : Integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[143], VA 005FEDD8..005FEE0A
    dd -1, 41
    db ` function GetCameraTargetHandle : Integer`
    db 0
opaque 0xddf5, 0x1fe20a, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[144], VA 005FEE0C..005FEE42
    dd -1, 45
    db ` function GetCameraMouseDistanceSpeed : Float`
    db 0
opaque 0xde2d, 0x1fe242, 0x2
; Script API declaration C3ScriptAdditional.Register_005FB8C8[145], VA 005FEE44..005FEE85
    dd -1, 56
    db `procedure SetCameraMouseDistanceSpeed(const val : Float)`
    db 0
opaque 0xde70, 0x1fe285, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[146], VA 005FEE88..005FEEBD
    dd -1, 44
    db ` function GetCameraMouseRotateFactor : Float`
    db 0
opaque 0xdea8, 0x1fe2bd, 0x3
; Script API declaration C3ScriptAdditional.Register_005FB8C8[147], VA 005FEEC0..005FEF00
    dd -1, 55
    db `procedure SetCameraMouseRotateFactor(const val : Float)`
    db 0
; Script API declaration C3ScriptAdditional.Register_005FB8C8[148], VA 005FEF00..005FEF47
    dd -1, 62
    db `procedure SetCameraEventWheelDelta(const wheeldelta : Integer)`
    db 0
opaque 0xdf32, 0x1fe347, 0x1
; Script API declaration C3ScriptAdditional.Register_005FB8C8[149], VA 005FEF48..005FEF85
    dd -1, 52
    db `procedure SetCameraEventDistance(const dist : Float)`
    db 0
opaque 0xdf70, 0x1fe385, 0x3
c3_at 0xdf73, 1, push ebp ; VA=005FEF88
c3_at 0xdf74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FEF89
c3_at 0xdf76, 5, call near 0x705944 ; VA=005FEF8B
c3_at 0xdf7b, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FEF90
c3_at 0xdf7e, 5, call near 0x710280 ; VA=005FEF93
c3_at 0xdf83, 3, mov dl, byte [byte ebp + 8] ; VA=005FEF98
c3_at 0xdf86, 6, mov byte [dword eax + 0x31e], dl ; VA=005FEF9B
c3_at 0xdf8c, 1, pop ebp ; VA=005FEFA1
c3_at 0xdf8d, 3, ret 4 ; VA=005FEFA2
opaque 0xdf90, 0x1fe3a5, 0x3
c3_at 0xdf93, 5, call near 0x705944 ; VA=005FEFA8
c3_at 0xdf98, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FEFAD
c3_at 0xdf9b, 5, call near 0x710280 ; VA=005FEFB0
c3_at 0xdfa0, 6, mov al, byte [dword eax + 0x31e] ; VA=005FEFB5
c3_at 0xdfa6, 1, ret ; VA=005FEFBB
c3_at 0xdfa7, 1, push ebp ; VA=005FEFBC
c3_at 0xdfa8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FEFBD
c3_at 0xdfaa, 3, mov eax, dword [byte ebp + 8] ; VA=005FEFBF
c3_at 0xdfad, 5, call near 0x8471fc ; VA=005FEFC2
c3_at 0xdfb2, 1, push eax ; VA=005FEFC7
c3_at 0xdfb3, 5, call near 0x705944 ; VA=005FEFC8
c3_at 0xdfb8, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FEFCD
c3_at 0xdfbb, 3, mov eax, dword [byte eax + 0x68] ; VA=005FEFD0
c3_at 0xdfbe, 1, pop edx ; VA=005FEFD3
c3_at 0xdfbf, 5, call near 0x7424c0 ; VA=005FEFD4
c3_at 0xdfc4, 1, pop ebp ; VA=005FEFD9
c3_at 0xdfc5, 3, ret 4 ; VA=005FEFDA
opaque 0xdfc8, 0x1fe3dd, 0x3
c3_at 0xdfcb, 1, push ebp ; VA=005FEFE0
c3_at 0xdfcc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FEFE1
c3_at 0xdfce, 5, call near 0x705944 ; VA=005FEFE3
c3_at 0xdfd3, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FEFE8
c3_at 0xdfd6, 3, mov eax, dword [byte eax + 0x68] ; VA=005FEFEB
c3_at 0xdfd9, 6, mov al, byte [dword eax + 0x115] ; VA=005FEFEE
c3_at 0xdfdf, 3, mov edx, dword [byte ebp + 8] ; VA=005FEFF4
c3_at 0xdfe2, 5, call near 0x8471dc ; VA=005FEFF7
c3_at 0xdfe7, 1, pop ebp ; VA=005FEFFC
c3_at 0xdfe8, 3, ret 4 ; VA=005FEFFD
c3_at 0xdfeb, 1, push ebp ; VA=005FF000
c3_at 0xdfec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF001
c3_at 0xdfee, 5, call near 0x705944 ; VA=005FF003
c3_at 0xdff3, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF008
c3_at 0xdff6, 3, mov eax, dword [byte eax + 0x68] ; VA=005FF00B
c3_at 0xdff9, 3, mov dl, byte [byte ebp + 8] ; VA=005FF00E
c3_at 0xdffc, 6, mov byte [dword eax + 0x116], dl ; VA=005FF011
c3_at 0xe002, 1, pop ebp ; VA=005FF017
c3_at 0xe003, 3, ret 4 ; VA=005FF018
opaque 0xe006, 0x1fe41b, 0x1
c3_at 0xe007, 1, push ebp ; VA=005FF01C
c3_at 0xe008, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF01D
c3_at 0xe00a, 5, call near 0x705944 ; VA=005FF01F
c3_at 0xe00f, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF024
c3_at 0xe012, 3, mov eax, dword [byte eax + 0x68] ; VA=005FF027
c3_at 0xe015, 3, mov dl, byte [byte ebp + 8] ; VA=005FF02A
c3_at 0xe018, 6, mov byte [dword eax + 0x117], dl ; VA=005FF02D
c3_at 0xe01e, 1, pop ebp ; VA=005FF033
c3_at 0xe01f, 3, ret 4 ; VA=005FF034
opaque 0xe022, 0x1fe437, 0x1
c3_at 0xe023, 5, call near 0x705944 ; VA=005FF038
c3_at 0xe028, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF03D
c3_at 0xe02b, 3, mov eax, dword [byte eax + 0x68] ; VA=005FF040
c3_at 0xe02e, 6, mov al, byte [dword eax + 0x116] ; VA=005FF043
c3_at 0xe034, 1, ret ; VA=005FF049
opaque 0xe035, 0x1fe44a, 0x2
c3_at 0xe037, 5, call near 0x705944 ; VA=005FF04C
c3_at 0xe03c, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF051
c3_at 0xe03f, 3, mov eax, dword [byte eax + 0x68] ; VA=005FF054
c3_at 0xe042, 6, mov al, byte [dword eax + 0x117] ; VA=005FF057
c3_at 0xe048, 1, ret ; VA=005FF05D
opaque 0xe049, 0x1fe45e, 0x2
c3_at 0xe04b, 1, push ebp ; VA=005FF060
c3_at 0xe04c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF061
c3_at 0xe04e, 1, push ebx ; VA=005FF063
c3_at 0xe04f, 5, call near 0x705944 ; VA=005FF064
c3_at 0xe054, 5, call near 0x705df4 ; VA=005FF069
c3_at 0xe059, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF06E
c3_at 0xe05b, 2, je short 0x5ff086 ; VA=005FF070
c3_at 0xe05d, 3, mov bl, byte [byte ebp + 8] ; VA=005FF072
c3_at 0xe060, 5, call near 0x705944 ; VA=005FF075
c3_at 0xe065, 5, call near 0x705df4 ; VA=005FF07A
c3_at 0xe06a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FF07F
c3_at 0xe06c, 5, call near 0x599900 ; VA=005FF081
c3_at 0xe071, 1, pop ebx ; VA=005FF086
c3_at 0xe072, 1, pop ebp ; VA=005FF087
c3_at 0xe073, 3, ret 4 ; VA=005FF088
opaque 0xe076, 0x1fe48b, 0x1
c3_at 0xe077, 5, call near 0x705944 ; VA=005FF08C
c3_at 0xe07c, 5, call near 0x705df4 ; VA=005FF091
c3_at 0xe081, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF096
c3_at 0xe083, 2, je short 0x5ff0a8 ; VA=005FF098
c3_at 0xe085, 5, call near 0x705944 ; VA=005FF09A
c3_at 0xe08a, 5, call near 0x705df4 ; VA=005FF09F
c3_at 0xe08f, 3, mov al, byte [byte eax + 0x38] ; VA=005FF0A4
c3_at 0xe092, 1, ret ; VA=005FF0A7
c3_at 0xe093, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FF0A8
c3_at 0xe095, 1, ret ; VA=005FF0AA
opaque 0xe096, 0x1fe4ab, 0x1
c3_at 0xe097, 1, push ebp ; VA=005FF0AC
c3_at 0xe098, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF0AD
c3_at 0xe09a, 2, push strict byte 0 ; VA=005FF0AF
c3_at 0xe09c, 1, push ebx ; VA=005FF0B1
c3_at 0xe09d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FF0B2
c3_at 0xe09f, 1, push ebp ; VA=005FF0B4
c3_at 0xe0a0, 5, push strict dword 0x5ff118 ; VA=005FF0B5
c3_at 0xe0a5, 3, push dword fs:[eax] ; VA=005FF0BA
c3_at 0xe0a8, 3, mov dword fs:[eax], esp ; VA=005FF0BD
c3_at 0xe0ab, 5, call near 0x705944 ; VA=005FF0C0
c3_at 0xe0b0, 5, call near 0x705df4 ; VA=005FF0C5
c3_at 0xe0b5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF0CA
c3_at 0xe0b7, 2, je short 0x5ff102 ; VA=005FF0CC
c3_at 0xe0b9, 3, lea eax, [byte ebp - 4] ; VA=005FF0CE
c3_at 0xe0bc, 3, mov edx, dword [byte ebp + 8] ; VA=005FF0D1
c3_at 0xe0bf, 5, call near 0x405498 ; VA=005FF0D4
c3_at 0xe0c4, 5, call near 0x705944 ; VA=005FF0D9
c3_at 0xe0c9, 5, call near 0x705df4 ; VA=005FF0DE
c3_at 0xe0ce, 3, mov edx, dword [byte ebp - 4] ; VA=005FF0E3
c3_at 0xe0d1, 5, call near 0x5999b0 ; VA=005FF0E6
c3_at 0xe0d6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FF0EB
c3_at 0xe0d8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FF0ED
c3_at 0xe0da, 2, je short 0x5ff102 ; VA=005FF0EF
c3_at 0xe0dc, 3, mov eax, dword [byte ebp + 0xc] ; VA=005FF0F1
c3_at 0xe0df, 5, call near 0x84709c ; VA=005FF0F4
c3_at 0xe0e4, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FF0F9
c3_at 0xe0e6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FF0FB
c3_at 0xe0e8, 5, call near 0x597f8c ; VA=005FF0FD
c3_at 0xe0ed, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FF102
c3_at 0xe0ef, 1, pop edx ; VA=005FF104
c3_at 0xe0f0, 1, pop ecx ; VA=005FF105
c3_at 0xe0f1, 1, pop ecx ; VA=005FF106
c3_at 0xe0f2, 3, mov dword fs:[eax], edx ; VA=005FF107
c3_at 0xe0f5, 5, push strict dword 0x5ff11f ; VA=005FF10A
c3_at 0xe0fa, 3, lea eax, [byte ebp - 4] ; VA=005FF10F
c3_at 0xe0fd, 5, call near 0x405400 ; VA=005FF112
c3_at 0xe102, 1, ret ; VA=005FF117
c3_at 0xe103, 5, jmp near 0x404d1c ; VA=005FF118
c3_at 0xe108, 2, jmp short 0x5ff10f ; VA=005FF11D
c3_at 0xe10a, 1, pop ebx ; VA=005FF11F
c3_at 0xe10b, 1, pop ecx ; VA=005FF120
c3_at 0xe10c, 1, pop ebp ; VA=005FF121
c3_at 0xe10d, 3, ret 8 ; VA=005FF122
opaque 0xe110, 0x1fe525, 0x3
c3_at 0xe113, 1, push ebp ; VA=005FF128
c3_at 0xe114, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF129
c3_at 0xe116, 1, push ebx ; VA=005FF12B
c3_at 0xe117, 3, mov ebx, dword [byte ebp + 8] ; VA=005FF12C
c3_at 0xe11a, 5, call near 0x705944 ; VA=005FF12F
c3_at 0xe11f, 5, call near 0x705df4 ; VA=005FF134
c3_at 0xe124, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF139
c3_at 0xe126, 2, je short 0x5ff15d ; VA=005FF13B
c3_at 0xe128, 5, call near 0x705944 ; VA=005FF13D
c3_at 0xe12d, 5, call near 0x705df4 ; VA=005FF142
c3_at 0xe132, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FF147
c3_at 0xe135, 5, call near 0x5999b0 ; VA=005FF14A
c3_at 0xe13a, 5, call near 0x597f88 ; VA=005FF14F
c3_at 0xe13f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FF154
c3_at 0xe141, 5, call near 0x84707c ; VA=005FF156
c3_at 0xe146, 2, jmp short 0x5ff164 ; VA=005FF15B
c3_at 0xe148, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FF15D
c3_at 0xe14a, 5, call near 0x405400 ; VA=005FF15F
c3_at 0xe14f, 1, pop ebx ; VA=005FF164
c3_at 0xe150, 1, pop ebp ; VA=005FF165
c3_at 0xe151, 3, ret 8 ; VA=005FF166
opaque 0xe154, 0x1fe569, 0x3
c3_at 0xe157, 5, call near 0x705944 ; VA=005FF16C
c3_at 0xe15c, 5, call near 0x705df4 ; VA=005FF171
c3_at 0xe161, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF176
c3_at 0xe163, 2, je short 0x5ff188 ; VA=005FF178
c3_at 0xe165, 5, call near 0x705944 ; VA=005FF17A
c3_at 0xe16a, 5, call near 0x705df4 ; VA=005FF17F
c3_at 0xe16f, 3, mov eax, dword [byte eax + 0x34] ; VA=005FF184
c3_at 0xe172, 1, ret ; VA=005FF187
c3_at 0xe173, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FF188
c3_at 0xe175, 1, ret ; VA=005FF18A
opaque 0xe176, 0x1fe58b, 0x1
c3_at 0xe177, 1, push ebx ; VA=005FF18C
c3_at 0xe178, 5, call near 0x705944 ; VA=005FF18D
c3_at 0xe17d, 5, call near 0x705df4 ; VA=005FF192
c3_at 0xe182, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF197
c3_at 0xe184, 2, je short 0x5ff1ac ; VA=005FF199
c3_at 0xe186, 5, call near 0x705944 ; VA=005FF19B
c3_at 0xe18b, 5, call near 0x705df4 ; VA=005FF1A0
c3_at 0xe190, 5, call near 0x599b04 ; VA=005FF1A5
c3_at 0xe195, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FF1AA
c3_at 0xe197, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FF1AC
c3_at 0xe199, 1, pop ebx ; VA=005FF1AE
c3_at 0xe19a, 1, ret ; VA=005FF1AF
c3_at 0xe19b, 5, call near 0x705944 ; VA=005FF1B0
c3_at 0xe1a0, 5, call near 0x705df4 ; VA=005FF1B5
c3_at 0xe1a5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF1BA
c3_at 0xe1a7, 2, je short 0x5ff1cd ; VA=005FF1BC
c3_at 0xe1a9, 5, call near 0x705944 ; VA=005FF1BE
c3_at 0xe1ae, 5, call near 0x705df4 ; VA=005FF1C3
c3_at 0xe1b3, 5, call near 0x599acc ; VA=005FF1C8
c3_at 0xe1b8, 1, ret ; VA=005FF1CD
opaque 0xe1b9, 0x1fe5ce, 0x2
c3_at 0xe1bb, 1, push ebp ; VA=005FF1D0
c3_at 0xe1bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF1D1
c3_at 0xe1be, 5, call near 0x705944 ; VA=005FF1D3
c3_at 0xe1c3, 5, call near 0x705df4 ; VA=005FF1D8
c3_at 0xe1c8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF1DD
c3_at 0xe1ca, 2, je short 0x5ff1f8 ; VA=005FF1DF
c3_at 0xe1cc, 5, call near 0x705944 ; VA=005FF1E1
c3_at 0xe1d1, 5, call near 0x705df4 ; VA=005FF1E6
c3_at 0xe1d6, 3, mov edx, dword [byte ebp + 8] ; VA=005FF1EB
c3_at 0xe1d9, 5, call near 0x5999b0 ; VA=005FF1EE
c3_at 0xe1de, 5, call near 0x599514 ; VA=005FF1F3
c3_at 0xe1e3, 1, pop ebp ; VA=005FF1F8
c3_at 0xe1e4, 3, ret 4 ; VA=005FF1F9
c3_at 0xe1e7, 1, push ebp ; VA=005FF1FC
c3_at 0xe1e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF1FD
c3_at 0xe1ea, 5, call near 0x705944 ; VA=005FF1FF
c3_at 0xe1ef, 5, call near 0x705df4 ; VA=005FF204
c3_at 0xe1f4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF209
c3_at 0xe1f6, 2, je short 0x5ff21f ; VA=005FF20B
c3_at 0xe1f8, 5, call near 0x705944 ; VA=005FF20D
c3_at 0xe1fd, 5, call near 0x705df4 ; VA=005FF212
c3_at 0xe202, 3, mov edx, dword [byte ebp + 8] ; VA=005FF217
c3_at 0xe205, 5, call near 0x599954 ; VA=005FF21A
c3_at 0xe20a, 1, pop ebp ; VA=005FF21F
c3_at 0xe20b, 3, ret 4 ; VA=005FF220
opaque 0xe20e, 0x1fe623, 0x1
c3_at 0xe20f, 1, push ebp ; VA=005FF224
c3_at 0xe210, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF225
c3_at 0xe212, 5, call near 0x705944 ; VA=005FF227
c3_at 0xe217, 5, call near 0x705df4 ; VA=005FF22C
c3_at 0xe21c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF231
c3_at 0xe21e, 2, je short 0x5ff24f ; VA=005FF233
c3_at 0xe220, 5, call near 0x705944 ; VA=005FF235
c3_at 0xe225, 5, call near 0x705df4 ; VA=005FF23A
c3_at 0xe22a, 3, mov edx, dword [byte ebp + 8] ; VA=005FF23F
c3_at 0xe22d, 5, call near 0x5999b0 ; VA=005FF242
c3_at 0xe232, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FF247
c3_at 0xe235, 5, call near 0x5994e0 ; VA=005FF24A
c3_at 0xe23a, 1, pop ebp ; VA=005FF24F
c3_at 0xe23b, 3, ret 8 ; VA=005FF250
opaque 0xe23e, 0x1fe653, 0x1
c3_at 0xe23f, 1, push ebp ; VA=005FF254
c3_at 0xe240, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF255
c3_at 0xe242, 1, push ebx ; VA=005FF257
c3_at 0xe243, 3, mov ebx, dword [byte ebp + 8] ; VA=005FF258
c3_at 0xe246, 5, call near 0x705944 ; VA=005FF25B
c3_at 0xe24b, 5, call near 0x705df4 ; VA=005FF260
c3_at 0xe250, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF265
c3_at 0xe252, 2, je short 0x5ff287 ; VA=005FF267
c3_at 0xe254, 5, call near 0x705944 ; VA=005FF269
c3_at 0xe259, 5, call near 0x705df4 ; VA=005FF26E
c3_at 0xe25e, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FF273
c3_at 0xe261, 5, call near 0x599988 ; VA=005FF276
c3_at 0xe266, 3, mov edx, dword [byte eax + 4] ; VA=005FF27B
c3_at 0xe269, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FF27E
c3_at 0xe26b, 5, call near 0x405454 ; VA=005FF280
c3_at 0xe270, 2, jmp short 0x5ff28e ; VA=005FF285
c3_at 0xe272, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FF287
c3_at 0xe274, 5, call near 0x405400 ; VA=005FF289
c3_at 0xe279, 1, pop ebx ; VA=005FF28E
c3_at 0xe27a, 1, pop ebp ; VA=005FF28F
c3_at 0xe27b, 3, ret 8 ; VA=005FF290
opaque 0xe27e, 0x1fe693, 0x1
c3_at 0xe27f, 1, push ebp ; VA=005FF294
c3_at 0xe280, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF295
c3_at 0xe282, 5, call near 0x705944 ; VA=005FF297
c3_at 0xe287, 5, call near 0x705df4 ; VA=005FF29C
c3_at 0xe28c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF2A1
c3_at 0xe28e, 2, je short 0x5ff2ca ; VA=005FF2A3
c3_at 0xe290, 5, call near 0x705944 ; VA=005FF2A5
c3_at 0xe295, 5, call near 0x705df4 ; VA=005FF2AA
c3_at 0xe29a, 3, mov edx, dword [byte ebp + 8] ; VA=005FF2AF
c3_at 0xe29d, 5, call near 0x5999b0 ; VA=005FF2B2
c3_at 0xe2a2, 1, push eax ; VA=005FF2B7
c3_at 0xe2a3, 5, call near 0x705944 ; VA=005FF2B8
c3_at 0xe2a8, 5, call near 0x705df4 ; VA=005FF2BD
c3_at 0xe2ad, 1, pop edx ; VA=005FF2C2
c3_at 0xe2ae, 5, call near 0x599ac0 ; VA=005FF2C3
c3_at 0xe2b3, 2, jmp short 0x5ff2cd ; VA=005FF2C8
c3_at 0xe2b5, 3, or eax, strict byte 0xffffffff ; VA=005FF2CA
c3_at 0xe2b8, 1, pop ebp ; VA=005FF2CD
c3_at 0xe2b9, 3, ret 4 ; VA=005FF2CE
opaque 0xe2bc, 0x1fe6d1, 0x3
c3_at 0xe2bf, 1, push ebp ; VA=005FF2D4
c3_at 0xe2c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF2D5
c3_at 0xe2c2, 1, push ebx ; VA=005FF2D7
c3_at 0xe2c3, 5, call near 0x705944 ; VA=005FF2D8
c3_at 0xe2c8, 5, call near 0x705df4 ; VA=005FF2DD
c3_at 0xe2cd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF2E2
c3_at 0xe2cf, 2, je short 0x5ff2fa ; VA=005FF2E4
c3_at 0xe2d1, 3, mov ebx, dword [byte ebp + 8] ; VA=005FF2E6
c3_at 0xe2d4, 5, call near 0x705944 ; VA=005FF2E9
c3_at 0xe2d9, 5, call near 0x705df4 ; VA=005FF2EE
c3_at 0xe2de, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FF2F3
c3_at 0xe2e0, 5, call near 0x599890 ; VA=005FF2F5
c3_at 0xe2e5, 1, pop ebx ; VA=005FF2FA
c3_at 0xe2e6, 1, pop ebp ; VA=005FF2FB
c3_at 0xe2e7, 3, ret 4 ; VA=005FF2FC
opaque 0xe2ea, 0x1fe6ff, 0x1
c3_at 0xe2eb, 1, push ebp ; VA=005FF300
c3_at 0xe2ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF301
c3_at 0xe2ee, 3, add esp, strict byte -0xc ; VA=005FF303
c3_at 0xe2f1, 3, push dword [byte ebp + 8] ; VA=005FF306
c3_at 0xe2f4, 3, push dword [byte ebp + 0xc] ; VA=005FF309
c3_at 0xe2f7, 3, push dword [byte ebp + 0x10] ; VA=005FF30C
c3_at 0xe2fa, 3, lea eax, [byte ebp - 0xc] ; VA=005FF30F
c3_at 0xe2fd, 5, call near 0x4a2188 ; VA=005FF312
c3_at 0xe302, 5, call near 0x705944 ; VA=005FF317
c3_at 0xe307, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF31C
c3_at 0xe30a, 5, call near 0x710280 ; VA=005FF31F
c3_at 0xe30f, 3, mov edx, dword [byte ebp - 0xc] ; VA=005FF324
c3_at 0xe312, 6, mov dword [dword eax + 0x124], edx ; VA=005FF327
c3_at 0xe318, 3, mov edx, dword [byte ebp - 8] ; VA=005FF32D
c3_at 0xe31b, 6, mov dword [dword eax + 0x128], edx ; VA=005FF330
c3_at 0xe321, 3, mov edx, dword [byte ebp - 4] ; VA=005FF336
c3_at 0xe324, 6, mov dword [dword eax + 0x12c], edx ; VA=005FF339
c3_at 0xe32a, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005FF33F
c3_at 0xe32c, 1, pop ebp ; VA=005FF341
c3_at 0xe32d, 3, ret 0xc ; VA=005FF342
opaque 0xe330, 0x1fe745, 0x3
c3_at 0xe333, 1, push ebp ; VA=005FF348
c3_at 0xe334, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF349
c3_at 0xe336, 5, call near 0x705944 ; VA=005FF34B
c3_at 0xe33b, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF350
c3_at 0xe33e, 5, call near 0x710280 ; VA=005FF353
c3_at 0xe343, 3, mov dl, byte [byte ebp + 8] ; VA=005FF358
c3_at 0xe346, 6, mov byte [dword eax + 0x120], dl ; VA=005FF35B
c3_at 0xe34c, 1, pop ebp ; VA=005FF361
c3_at 0xe34d, 3, ret 4 ; VA=005FF362
opaque 0xe350, 0x1fe765, 0x3
c3_at 0xe353, 1, push ebp ; VA=005FF368
c3_at 0xe354, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF369
c3_at 0xe356, 3, push dword [byte ebp + 8] ; VA=005FF36B
c3_at 0xe359, 5, call near 0x705944 ; VA=005FF36E
c3_at 0xe35e, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF373
c3_at 0xe361, 5, call near 0x710280 ; VA=005FF376
c3_at 0xe366, 5, call near 0x7a5c08 ; VA=005FF37B
c3_at 0xe36b, 3, push dword [byte ebp + 0xc] ; VA=005FF380
c3_at 0xe36e, 5, call near 0x705944 ; VA=005FF383
c3_at 0xe373, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF388
c3_at 0xe376, 5, call near 0x710280 ; VA=005FF38B
c3_at 0xe37b, 5, call near 0x7a5c30 ; VA=005FF390
c3_at 0xe380, 1, pop ebp ; VA=005FF395
c3_at 0xe381, 3, ret 8 ; VA=005FF396
opaque 0xe384, 0x1fe799, 0x3
c3_at 0xe387, 1, push ebp ; VA=005FF39C
c3_at 0xe388, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF39D
c3_at 0xe38a, 5, call near 0x705944 ; VA=005FF39F
c3_at 0xe38f, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF3A4
c3_at 0xe392, 5, call near 0x710280 ; VA=005FF3A7
c3_at 0xe397, 3, mov edx, dword [byte ebp + 8] ; VA=005FF3AC
c3_at 0xe39a, 6, mov dword [dword eax + 0x10c], edx ; VA=005FF3AF
c3_at 0xe3a0, 5, call near 0x705944 ; VA=005FF3B5
c3_at 0xe3a5, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF3BA
c3_at 0xe3a8, 5, call near 0x710280 ; VA=005FF3BD
c3_at 0xe3ad, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FF3C2
c3_at 0xe3b0, 6, mov dword [dword eax + 0x110], edx ; VA=005FF3C5
c3_at 0xe3b6, 5, call near 0x705944 ; VA=005FF3CB
c3_at 0xe3bb, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF3D0
c3_at 0xe3be, 5, call near 0x710280 ; VA=005FF3D3
c3_at 0xe3c3, 2, mov dl, strict byte 1 ; VA=005FF3D8
c3_at 0xe3c5, 5, call near 0x7a60b8 ; VA=005FF3DA
c3_at 0xe3ca, 1, pop ebp ; VA=005FF3DF
c3_at 0xe3cb, 3, ret 8 ; VA=005FF3E0
opaque 0xe3ce, 0x1fe7e3, 0x1
c3_at 0xe3cf, 1, push ebp ; VA=005FF3E4
c3_at 0xe3d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF3E5
c3_at 0xe3d2, 5, call near 0x705944 ; VA=005FF3E7
c3_at 0xe3d7, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF3EC
c3_at 0xe3da, 5, call near 0x710280 ; VA=005FF3EF
c3_at 0xe3df, 3, mov dl, byte [byte ebp + 8] ; VA=005FF3F4
c3_at 0xe3e2, 5, call near 0x7a60b8 ; VA=005FF3F7
c3_at 0xe3e7, 1, pop ebp ; VA=005FF3FC
c3_at 0xe3e8, 3, ret 4 ; VA=005FF3FD
c3_at 0xe3eb, 5, call near 0x705944 ; VA=005FF400
c3_at 0xe3f0, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF405
c3_at 0xe3f3, 5, call near 0x710280 ; VA=005FF408
c3_at 0xe3f8, 6, mov al, byte [dword eax + 0x114] ; VA=005FF40D
c3_at 0xe3fe, 1, ret ; VA=005FF413
c3_at 0xe3ff, 1, push ebp ; VA=005FF414
c3_at 0xe400, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF415
c3_at 0xe402, 5, call near 0x705944 ; VA=005FF417
c3_at 0xe407, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF41C
c3_at 0xe40a, 5, call near 0x710280 ; VA=005FF41F
c3_at 0xe40f, 3, mov edx, dword [byte ebp + 8] ; VA=005FF424
c3_at 0xe412, 6, mov dword [dword eax + 0x11c], edx ; VA=005FF427
c3_at 0xe418, 1, pop ebp ; VA=005FF42D
c3_at 0xe419, 3, ret 4 ; VA=005FF42E
opaque 0xe41c, 0x1fe831, 0x3
c3_at 0xe41f, 1, push ecx ; VA=005FF434
c3_at 0xe420, 5, call near 0x705944 ; VA=005FF435
c3_at 0xe425, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF43A
c3_at 0xe428, 5, call near 0x710280 ; VA=005FF43D
c3_at 0xe42d, 6, mov eax, dword [dword eax + 0x11c] ; VA=005FF442
c3_at 0xe433, 3, mov dword [esp], eax ; VA=005FF448
c3_at 0xe436, 3, fld dword [esp] ; VA=005FF44B
c3_at 0xe439, 1, pop edx ; VA=005FF44E
c3_at 0xe43a, 1, ret ; VA=005FF44F
c3_at 0xe43b, 1, push ebp ; VA=005FF450
c3_at 0xe43c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF451
c3_at 0xe43e, 5, call near 0x705944 ; VA=005FF453
c3_at 0xe443, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF458
c3_at 0xe446, 5, call near 0x710280 ; VA=005FF45B
c3_at 0xe44b, 3, mov edx, dword [byte ebp + 8] ; VA=005FF460
c3_at 0xe44e, 6, mov ecx, dword [dword eax + 0x1a8] ; VA=005FF463
c3_at 0xe454, 2, mov dword [edx], ecx ; VA=005FF469
c3_at 0xe456, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FF46B
c3_at 0xe459, 6, mov ecx, dword [dword eax + 0x1ac] ; VA=005FF46E
c3_at 0xe45f, 2, mov dword [edx], ecx ; VA=005FF474
c3_at 0xe461, 3, mov edx, dword [byte ebp + 0x10] ; VA=005FF476
c3_at 0xe464, 6, mov eax, dword [dword eax + 0x1b0] ; VA=005FF479
c3_at 0xe46a, 2, mov dword [edx], eax ; VA=005FF47F
c3_at 0xe46c, 1, pop ebp ; VA=005FF481
c3_at 0xe46d, 3, ret 0xc ; VA=005FF482
opaque 0xe470, 0x1fe885, 0x3
c3_at 0xe473, 1, push ebp ; VA=005FF488
c3_at 0xe474, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF489
c3_at 0xe476, 5, call near 0x705944 ; VA=005FF48B
c3_at 0xe47b, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF490
c3_at 0xe47e, 5, call near 0x710280 ; VA=005FF493
c3_at 0xe483, 6, fld dword [dword eax + 0x1a8] ; VA=005FF498
c3_at 0xe489, 2, fchs ; VA=005FF49E
c3_at 0xe48b, 3, mov edx, dword [byte ebp + 8] ; VA=005FF4A0
c3_at 0xe48e, 2, fstp dword [edx] ; VA=005FF4A3
c3_at 0xe490, 1, wait ; VA=005FF4A5
c3_at 0xe491, 6, fld dword [dword eax + 0x1ac] ; VA=005FF4A6
c3_at 0xe497, 2, fchs ; VA=005FF4AC
c3_at 0xe499, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FF4AE
c3_at 0xe49c, 2, fstp dword [edx] ; VA=005FF4B1
c3_at 0xe49e, 1, wait ; VA=005FF4B3
c3_at 0xe49f, 6, fld dword [dword eax + 0x1b0] ; VA=005FF4B4
c3_at 0xe4a5, 2, fchs ; VA=005FF4BA
c3_at 0xe4a7, 3, mov eax, dword [byte ebp + 0x10] ; VA=005FF4BC
c3_at 0xe4aa, 2, fstp dword [eax] ; VA=005FF4BF
c3_at 0xe4ac, 1, wait ; VA=005FF4C1
c3_at 0xe4ad, 1, pop ebp ; VA=005FF4C2
c3_at 0xe4ae, 3, ret 0xc ; VA=005FF4C3
opaque 0xe4b1, 0x1fe8c6, 0x2
c3_at 0xe4b3, 1, push ebp ; VA=005FF4C8
c3_at 0xe4b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF4C9
c3_at 0xe4b6, 5, call near 0x705944 ; VA=005FF4CB
c3_at 0xe4bb, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF4D0
c3_at 0xe4be, 5, call near 0x710280 ; VA=005FF4D3
c3_at 0xe4c3, 3, mov edx, dword [byte ebp + 8] ; VA=005FF4D8
c3_at 0xe4c6, 6, mov ecx, dword [dword eax + 0x1b4] ; VA=005FF4DB
c3_at 0xe4cc, 2, mov dword [edx], ecx ; VA=005FF4E1
c3_at 0xe4ce, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FF4E3
c3_at 0xe4d1, 6, mov ecx, dword [dword eax + 0x1b8] ; VA=005FF4E6
c3_at 0xe4d7, 2, mov dword [edx], ecx ; VA=005FF4EC
c3_at 0xe4d9, 3, mov edx, dword [byte ebp + 0x10] ; VA=005FF4EE
c3_at 0xe4dc, 6, mov eax, dword [dword eax + 0x1bc] ; VA=005FF4F1
c3_at 0xe4e2, 2, mov dword [edx], eax ; VA=005FF4F7
c3_at 0xe4e4, 1, pop ebp ; VA=005FF4F9
c3_at 0xe4e5, 3, ret 0xc ; VA=005FF4FA
opaque 0xe4e8, 0x1fe8fd, 0x3
c3_at 0xe4eb, 1, push ebp ; VA=005FF500
c3_at 0xe4ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF501
c3_at 0xe4ee, 5, call near 0x705944 ; VA=005FF503
c3_at 0xe4f3, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF508
c3_at 0xe4f6, 5, call near 0x710280 ; VA=005FF50B
c3_at 0xe4fb, 6, fld dword [dword eax + 0x1b4] ; VA=005FF510
c3_at 0xe501, 2, fchs ; VA=005FF516
c3_at 0xe503, 3, mov edx, dword [byte ebp + 8] ; VA=005FF518
c3_at 0xe506, 2, fstp dword [edx] ; VA=005FF51B
c3_at 0xe508, 1, wait ; VA=005FF51D
c3_at 0xe509, 6, fld dword [dword eax + 0x1b8] ; VA=005FF51E
c3_at 0xe50f, 2, fchs ; VA=005FF524
c3_at 0xe511, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FF526
c3_at 0xe514, 2, fstp dword [edx] ; VA=005FF529
c3_at 0xe516, 1, wait ; VA=005FF52B
c3_at 0xe517, 6, fld dword [dword eax + 0x1bc] ; VA=005FF52C
c3_at 0xe51d, 2, fchs ; VA=005FF532
c3_at 0xe51f, 3, mov eax, dword [byte ebp + 0x10] ; VA=005FF534
c3_at 0xe522, 2, fstp dword [eax] ; VA=005FF537
c3_at 0xe524, 1, wait ; VA=005FF539
c3_at 0xe525, 1, pop ebp ; VA=005FF53A
c3_at 0xe526, 3, ret 0xc ; VA=005FF53B
opaque 0xe529, 0x1fe93e, 0x2
c3_at 0xe52b, 1, push ebp ; VA=005FF540
c3_at 0xe52c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF541
c3_at 0xe52e, 3, add esp, strict byte -0x10 ; VA=005FF543
c3_at 0xe531, 1, push ebx ; VA=005FF546
c3_at 0xe532, 5, call near 0x705944 ; VA=005FF547
c3_at 0xe537, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF54C
c3_at 0xe53a, 5, call near 0x710280 ; VA=005FF54F
c3_at 0xe53f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FF554
c3_at 0xe541, 3, lea edx, [byte ebp - 0x10] ; VA=005FF556
c3_at 0xe544, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FF559
c3_at 0xe546, 5, call near 0x4ca428 ; VA=005FF55B
c3_at 0xe54b, 3, mov eax, dword [byte ebp - 0x10] ; VA=005FF560
c3_at 0xe54e, 3, mov edx, dword [byte ebp + 8] ; VA=005FF563
c3_at 0xe551, 2, mov dword [edx], eax ; VA=005FF566
c3_at 0xe553, 3, lea edx, [byte ebp - 0x10] ; VA=005FF568
c3_at 0xe556, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FF56B
c3_at 0xe558, 5, call near 0x4ca428 ; VA=005FF56D
c3_at 0xe55d, 3, mov eax, dword [byte ebp - 0xc] ; VA=005FF572
c3_at 0xe560, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FF575
c3_at 0xe563, 2, mov dword [edx], eax ; VA=005FF578
c3_at 0xe565, 3, lea edx, [byte ebp - 0x10] ; VA=005FF57A
c3_at 0xe568, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FF57D
c3_at 0xe56a, 5, call near 0x4ca428 ; VA=005FF57F
c3_at 0xe56f, 3, mov eax, dword [byte ebp - 8] ; VA=005FF584
c3_at 0xe572, 3, mov edx, dword [byte ebp + 0x10] ; VA=005FF587
c3_at 0xe575, 2, mov dword [edx], eax ; VA=005FF58A
c3_at 0xe577, 1, pop ebx ; VA=005FF58C
c3_at 0xe578, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005FF58D
c3_at 0xe57a, 1, pop ebp ; VA=005FF58F
c3_at 0xe57b, 3, ret 0xc ; VA=005FF590
opaque 0xe57e, 0x1fe993, 0x1
c3_at 0xe57f, 1, push ebp ; VA=005FF594
c3_at 0xe580, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF595
c3_at 0xe582, 1, push ebx ; VA=005FF597
c3_at 0xe583, 5, call near 0x705944 ; VA=005FF598
c3_at 0xe588, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF59D
c3_at 0xe58b, 5, call near 0x710280 ; VA=005FF5A0
c3_at 0xe590, 3, mov edx, dword [byte eax + 0x44] ; VA=005FF5A5
c3_at 0xe593, 3, mov ecx, dword [byte edx + 0x1c] ; VA=005FF5A8
c3_at 0xe596, 3, mov ebx, dword [byte ebp + 8] ; VA=005FF5AB
c3_at 0xe599, 2, mov dword [ebx], ecx ; VA=005FF5AE
c3_at 0xe59b, 3, mov ecx, dword [byte edx + 0x20] ; VA=005FF5B0
c3_at 0xe59e, 3, mov ebx, dword [byte ebp + 0xc] ; VA=005FF5B3
c3_at 0xe5a1, 2, mov dword [ebx], ecx ; VA=005FF5B6
c3_at 0xe5a3, 3, mov eax, dword [byte edx + 0x24] ; VA=005FF5B8
c3_at 0xe5a6, 3, mov edx, dword [byte ebp + 0x10] ; VA=005FF5BB
c3_at 0xe5a9, 2, mov dword [edx], eax ; VA=005FF5BE
c3_at 0xe5ab, 1, pop ebx ; VA=005FF5C0
c3_at 0xe5ac, 1, pop ebp ; VA=005FF5C1
c3_at 0xe5ad, 3, ret 0xc ; VA=005FF5C2
opaque 0xe5b0, 0x1fe9c5, 0x3
c3_at 0xe5b3, 1, push ebp ; VA=005FF5C8
c3_at 0xe5b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF5C9
c3_at 0xe5b6, 1, push ebx ; VA=005FF5CB
c3_at 0xe5b7, 5, call near 0x705944 ; VA=005FF5CC
c3_at 0xe5bc, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF5D1
c3_at 0xe5bf, 5, call near 0x710280 ; VA=005FF5D4
c3_at 0xe5c4, 6, mov eax, dword [dword eax + 0xb4] ; VA=005FF5D9
c3_at 0xe5ca, 3, mov edx, dword [byte eax + 0x44] ; VA=005FF5DF
c3_at 0xe5cd, 3, mov ecx, dword [byte edx + 0x1c] ; VA=005FF5E2
c3_at 0xe5d0, 3, mov ebx, dword [byte ebp + 8] ; VA=005FF5E5
c3_at 0xe5d3, 2, mov dword [ebx], ecx ; VA=005FF5E8
c3_at 0xe5d5, 3, mov ecx, dword [byte edx + 0x20] ; VA=005FF5EA
c3_at 0xe5d8, 3, mov ebx, dword [byte ebp + 0xc] ; VA=005FF5ED
c3_at 0xe5db, 2, mov dword [ebx], ecx ; VA=005FF5F0
c3_at 0xe5dd, 3, mov eax, dword [byte edx + 0x24] ; VA=005FF5F2
c3_at 0xe5e0, 3, mov edx, dword [byte ebp + 0x10] ; VA=005FF5F5
c3_at 0xe5e3, 2, mov dword [edx], eax ; VA=005FF5F8
c3_at 0xe5e5, 1, pop ebx ; VA=005FF5FA
c3_at 0xe5e6, 1, pop ebp ; VA=005FF5FB
c3_at 0xe5e7, 3, ret 0xc ; VA=005FF5FC
opaque 0xe5ea, 0x1fe9ff, 0x1
c3_at 0xe5eb, 1, push ecx ; VA=005FF600
c3_at 0xe5ec, 5, call near 0x705944 ; VA=005FF601
c3_at 0xe5f1, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF606
c3_at 0xe5f4, 5, call near 0x710280 ; VA=005FF609
c3_at 0xe5f9, 6, mov eax, dword [dword eax + 0x294] ; VA=005FF60E
c3_at 0xe5ff, 3, mov dword [esp], eax ; VA=005FF614
c3_at 0xe602, 3, fld dword [esp] ; VA=005FF617
c3_at 0xe605, 1, pop edx ; VA=005FF61A
c3_at 0xe606, 1, ret ; VA=005FF61B
c3_at 0xe607, 1, push ebp ; VA=005FF61C
c3_at 0xe608, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF61D
c3_at 0xe60a, 3, add esp, strict byte -0xc ; VA=005FF61F
c3_at 0xe60d, 3, push dword [byte ebp + 8] ; VA=005FF622
c3_at 0xe610, 3, push dword [byte ebp + 0xc] ; VA=005FF625
c3_at 0xe613, 3, push dword [byte ebp + 0x10] ; VA=005FF628
c3_at 0xe616, 3, lea eax, [byte ebp - 0xc] ; VA=005FF62B
c3_at 0xe619, 5, call near 0x4a2144 ; VA=005FF62E
c3_at 0xe61e, 3, lea eax, [byte ebp - 0xc] ; VA=005FF633
c3_at 0xe621, 1, push eax ; VA=005FF636
c3_at 0xe622, 5, call near 0x705944 ; VA=005FF637
c3_at 0xe627, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF63C
c3_at 0xe62a, 5, call near 0x710280 ; VA=005FF63F
c3_at 0xe62f, 1, pop edx ; VA=005FF644
c3_at 0xe630, 5, call near 0x7aeac4 ; VA=005FF645
c3_at 0xe635, 5, call near 0x705944 ; VA=005FF64A
c3_at 0xe63a, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF64F
c3_at 0xe63d, 5, call near 0x710280 ; VA=005FF652
c3_at 0xe642, 2, mov dl, strict byte 1 ; VA=005FF657
c3_at 0xe644, 5, call near 0x7a8c3c ; VA=005FF659
c3_at 0xe649, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005FF65E
c3_at 0xe64b, 1, pop ebp ; VA=005FF660
c3_at 0xe64c, 3, ret 0xc ; VA=005FF661
c3_at 0xe64f, 1, push ebp ; VA=005FF664
c3_at 0xe650, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF665
c3_at 0xe652, 3, push dword [byte ebp + 8] ; VA=005FF667
c3_at 0xe655, 5, call near 0x705944 ; VA=005FF66A
c3_at 0xe65a, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF66F
c3_at 0xe65d, 5, call near 0x710280 ; VA=005FF672
c3_at 0xe662, 5, call near 0x7ab56c ; VA=005FF677
c3_at 0xe667, 1, pop ebp ; VA=005FF67C
c3_at 0xe668, 3, ret 4 ; VA=005FF67D
c3_at 0xe66b, 1, push ebp ; VA=005FF680
c3_at 0xe66c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF681
c3_at 0xe66e, 5, call near 0x705944 ; VA=005FF683
c3_at 0xe673, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF688
c3_at 0xe676, 5, call near 0x710280 ; VA=005FF68B
c3_at 0xe67b, 3, mov edx, dword [byte ebp + 8] ; VA=005FF690
c3_at 0xe67e, 6, mov dword [dword eax + 0x2a0], edx ; VA=005FF693
c3_at 0xe684, 5, call near 0x705944 ; VA=005FF699
c3_at 0xe689, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF69E
c3_at 0xe68c, 5, call near 0x710280 ; VA=005FF6A1
c3_at 0xe691, 2, mov dl, strict byte 1 ; VA=005FF6A6
c3_at 0xe693, 5, call near 0x7aea4c ; VA=005FF6A8
c3_at 0xe698, 1, pop ebp ; VA=005FF6AD
c3_at 0xe699, 3, ret 4 ; VA=005FF6AE
opaque 0xe69c, 0x1feab1, 0x3
c3_at 0xe69f, 1, push ebp ; VA=005FF6B4
c3_at 0xe6a0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF6B5
c3_at 0xe6a2, 5, call near 0x705944 ; VA=005FF6B7
c3_at 0xe6a7, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF6BC
c3_at 0xe6aa, 5, call near 0x710280 ; VA=005FF6BF
c3_at 0xe6af, 3, mov edx, dword [byte ebp + 8] ; VA=005FF6C4
c3_at 0xe6b2, 6, mov dword [dword eax + 0x2a4], edx ; VA=005FF6C7
c3_at 0xe6b8, 5, call near 0x705944 ; VA=005FF6CD
c3_at 0xe6bd, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF6D2
c3_at 0xe6c0, 5, call near 0x710280 ; VA=005FF6D5
c3_at 0xe6c5, 2, mov dl, strict byte 1 ; VA=005FF6DA
c3_at 0xe6c7, 5, call near 0x7aea88 ; VA=005FF6DC
c3_at 0xe6cc, 1, pop ebp ; VA=005FF6E1
c3_at 0xe6cd, 3, ret 4 ; VA=005FF6E2
opaque 0xe6d0, 0x1feae5, 0x3
c3_at 0xe6d3, 1, push ebp ; VA=005FF6E8
c3_at 0xe6d4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF6E9
c3_at 0xe6d6, 5, call near 0x705944 ; VA=005FF6EB
c3_at 0xe6db, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF6F0
c3_at 0xe6de, 5, call near 0x710280 ; VA=005FF6F3
c3_at 0xe6e3, 3, mov edx, dword [byte ebp + 8] ; VA=005FF6F8
c3_at 0xe6e6, 6, mov dword [dword eax + 0x2a8], edx ; VA=005FF6FB
c3_at 0xe6ec, 1, pop ebp ; VA=005FF701
c3_at 0xe6ed, 3, ret 4 ; VA=005FF702
opaque 0xe6f0, 0x1feb05, 0x3
c3_at 0xe6f3, 5, call near 0x705944 ; VA=005FF708
c3_at 0xe6f8, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF70D
c3_at 0xe6fb, 5, call near 0x710280 ; VA=005FF710
c3_at 0xe700, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FF715
c3_at 0xe702, 5, call near 0x7a8c3c ; VA=005FF717
c3_at 0xe707, 1, ret ; VA=005FF71C
opaque 0xe708, 0x1feb1d, 0x3
c3_at 0xe70b, 5, call near 0x705944 ; VA=005FF720
c3_at 0xe710, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF725
c3_at 0xe713, 5, call near 0x710280 ; VA=005FF728
c3_at 0xe718, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FF72D
c3_at 0xe71a, 5, call near 0x7aea4c ; VA=005FF72F
c3_at 0xe71f, 5, call near 0x705944 ; VA=005FF734
c3_at 0xe724, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF739
c3_at 0xe727, 5, call near 0x710280 ; VA=005FF73C
c3_at 0xe72c, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FF741
c3_at 0xe72e, 5, call near 0x7aea88 ; VA=005FF743
c3_at 0xe733, 1, ret ; VA=005FF748
opaque 0xe734, 0x1feb49, 0x3
c3_at 0xe737, 1, push ebp ; VA=005FF74C
c3_at 0xe738, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF74D
c3_at 0xe73a, 1, push ebx ; VA=005FF74F
c3_at 0xe73b, 5, call near 0x705944 ; VA=005FF750
c3_at 0xe740, 3, mov edx, dword [byte ebp + 8] ; VA=005FF755
c3_at 0xe743, 5, call near 0x706090 ; VA=005FF758
c3_at 0xe748, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FF75D
c3_at 0xe74a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FF75F
c3_at 0xe74c, 2, je short 0x5ff779 ; VA=005FF761
c3_at 0xe74e, 5, call near 0x705944 ; VA=005FF763
c3_at 0xe753, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF768
c3_at 0xe756, 5, call near 0x710280 ; VA=005FF76B
c3_at 0xe75b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FF770
c3_at 0xe75d, 5, call near 0x7aef44 ; VA=005FF772
c3_at 0xe762, 2, jmp short 0x5ff78d ; VA=005FF777
c3_at 0xe764, 5, call near 0x705944 ; VA=005FF779
c3_at 0xe769, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF77E
c3_at 0xe76c, 5, call near 0x710280 ; VA=005FF781
c3_at 0xe771, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FF786
c3_at 0xe773, 5, call near 0x7aef44 ; VA=005FF788
c3_at 0xe778, 1, pop ebx ; VA=005FF78D
c3_at 0xe779, 1, pop ebp ; VA=005FF78E
c3_at 0xe77a, 3, ret 4 ; VA=005FF78F
opaque 0xe77d, 0x1feb92, 0x2
c3_at 0xe77f, 5, call near 0x705944 ; VA=005FF794
c3_at 0xe784, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF799
c3_at 0xe787, 5, call near 0x710280 ; VA=005FF79C
c3_at 0xe78c, 6, mov eax, dword [dword eax + 0x2f0] ; VA=005FF7A1
c3_at 0xe792, 1, ret ; VA=005FF7A7
c3_at 0xe793, 1, push ebp ; VA=005FF7A8
c3_at 0xe794, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF7A9
c3_at 0xe796, 3, add esp, strict byte -0x10 ; VA=005FF7AB
c3_at 0xe799, 3, mov eax, dword [byte ebp + 8] ; VA=005FF7AE
c3_at 0xe79c, 3, mov dword [byte ebp - 0xc], eax ; VA=005FF7B1
c3_at 0xe79f, 3, mov eax, dword [byte ebp + 0xc] ; VA=005FF7B4
c3_at 0xe7a2, 3, mov dword [byte ebp - 0x10], eax ; VA=005FF7B7
c3_at 0xe7a5, 3, push dword [byte ebp - 0xc] ; VA=005FF7BA
c3_at 0xe7a8, 3, push dword [byte ebp - 0x10] ; VA=005FF7BD
c3_at 0xe7ab, 5, call near 0x705944 ; VA=005FF7C0
c3_at 0xe7b0, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF7C5
c3_at 0xe7b3, 5, call near 0x710280 ; VA=005FF7C8
c3_at 0xe7b8, 5, call near 0x7ac19c ; VA=005FF7CD
c3_at 0xe7bd, 3, fstp dword [byte ebp - 8] ; VA=005FF7D2
c3_at 0xe7c0, 1, wait ; VA=005FF7D5
c3_at 0xe7c1, 3, push dword [byte ebp - 0xc] ; VA=005FF7D6
c3_at 0xe7c4, 3, fld dword [byte ebp - 0x10] ; VA=005FF7D9
c3_at 0xe7c7, 2, fchs ; VA=005FF7DC
c3_at 0xe7c9, 3, add esp, strict byte -4 ; VA=005FF7DE
c3_at 0xe7cc, 3, fstp dword [esp] ; VA=005FF7E1
c3_at 0xe7cf, 1, wait ; VA=005FF7E4
c3_at 0xe7d0, 5, call near 0x705944 ; VA=005FF7E5
c3_at 0xe7d5, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF7EA
c3_at 0xe7d8, 5, call near 0x7101f8 ; VA=005FF7ED
c3_at 0xe7dd, 5, call near 0x80ffe0 ; VA=005FF7F2
c3_at 0xe7e2, 3, fadd dword [byte ebp - 8] ; VA=005FF7F7
c3_at 0xe7e5, 3, fstp dword [byte ebp - 8] ; VA=005FF7FA
c3_at 0xe7e8, 1, wait ; VA=005FF7FD
c3_at 0xe7e9, 3, mov eax, dword [byte ebp - 8] ; VA=005FF7FE
c3_at 0xe7ec, 3, mov dword [byte ebp - 4], eax ; VA=005FF801
c3_at 0xe7ef, 3, fld dword [byte ebp - 4] ; VA=005FF804
c3_at 0xe7f2, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005FF807
c3_at 0xe7f4, 1, pop ebp ; VA=005FF809
c3_at 0xe7f5, 3, ret 8 ; VA=005FF80A
opaque 0xe7f8, 0x1fec0d, 0x3
c3_at 0xe7fb, 1, push ebp ; VA=005FF810
c3_at 0xe7fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF811
c3_at 0xe7fe, 3, add esp, strict byte -0xc ; VA=005FF813
c3_at 0xe801, 3, mov eax, dword [byte ebp + 8] ; VA=005FF816
c3_at 0xe804, 3, mov dword [byte ebp - 8], eax ; VA=005FF819
c3_at 0xe807, 3, mov eax, dword [byte ebp + 0xc] ; VA=005FF81C
c3_at 0xe80a, 3, mov dword [byte ebp - 0xc], eax ; VA=005FF81F
c3_at 0xe80d, 3, push dword [byte ebp - 8] ; VA=005FF822
c3_at 0xe810, 3, fld dword [byte ebp - 0xc] ; VA=005FF825
c3_at 0xe813, 2, fchs ; VA=005FF828
c3_at 0xe815, 3, add esp, strict byte -4 ; VA=005FF82A
c3_at 0xe818, 3, fstp dword [esp] ; VA=005FF82D
c3_at 0xe81b, 1, wait ; VA=005FF830
c3_at 0xe81c, 5, call near 0x705944 ; VA=005FF831
c3_at 0xe821, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FF836
c3_at 0xe824, 5, call near 0x7101f8 ; VA=005FF839
c3_at 0xe829, 5, call near 0x80ffe0 ; VA=005FF83E
c3_at 0xe82e, 3, fstp dword [byte ebp - 4] ; VA=005FF843
c3_at 0xe831, 1, wait ; VA=005FF846
c3_at 0xe832, 3, fld dword [byte ebp - 4] ; VA=005FF847
c3_at 0xe835, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005FF84A
c3_at 0xe837, 1, pop ebp ; VA=005FF84C
c3_at 0xe838, 3, ret 8 ; VA=005FF84D
c3_at 0xe83b, 5, call near 0x705944 ; VA=005FF850
c3_at 0xe840, 5, call near 0x705df4 ; VA=005FF855
c3_at 0xe845, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF85A
c3_at 0xe847, 2, je short 0x5ff87e ; VA=005FF85C
c3_at 0xe849, 5, call near 0x705944 ; VA=005FF85E
c3_at 0xe84e, 5, call near 0x705df4 ; VA=005FF863
c3_at 0xe853, 5, call near 0x599930 ; VA=005FF868
c3_at 0xe858, 5, call near 0x705944 ; VA=005FF86D
c3_at 0xe85d, 5, call near 0x705df4 ; VA=005FF872
c3_at 0xe862, 5, call near 0x599b04 ; VA=005FF877
c3_at 0xe867, 1, dec eax ; VA=005FF87C
c3_at 0xe868, 1, ret ; VA=005FF87D
c3_at 0xe869, 3, or eax, strict byte 0xffffffff ; VA=005FF87E
c3_at 0xe86c, 1, ret ; VA=005FF881
opaque 0xe86d, 0x1fec82, 0x2
c3_at 0xe86f, 1, push ebp ; VA=005FF884
c3_at 0xe870, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF885
c3_at 0xe872, 1, push ebx ; VA=005FF887
c3_at 0xe873, 5, call near 0x705944 ; VA=005FF888
c3_at 0xe878, 5, call near 0x705df4 ; VA=005FF88D
c3_at 0xe87d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF892
c3_at 0xe87f, 2, je short 0x5ff909 ; VA=005FF894
c3_at 0xe881, 5, call near 0x705944 ; VA=005FF896
c3_at 0xe886, 5, call near 0x705df4 ; VA=005FF89B
c3_at 0xe88b, 3, mov edx, dword [byte ebp + 8] ; VA=005FF8A0
c3_at 0xe88e, 5, call near 0x5999b0 ; VA=005FF8A3
c3_at 0xe893, 5, call near 0x599494 ; VA=005FF8A8
c3_at 0xe898, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FF8AD
c3_at 0xe89a, 3, push dword [byte ebp + 0x18] ; VA=005FF8AF
c3_at 0xe89d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FF8B2
c3_at 0xe89f, 3, mov eax, dword [byte ebx + 0x14] ; VA=005FF8B4
c3_at 0xe8a2, 5, call near 0x890d34 ; VA=005FF8B7
c3_at 0xe8a7, 3, push dword [byte ebp + 0x1c] ; VA=005FF8BC
c3_at 0xe8aa, 5, mov edx, strict dword 1 ; VA=005FF8BF
c3_at 0xe8af, 3, mov eax, dword [byte ebx + 0x14] ; VA=005FF8C4
c3_at 0xe8b2, 5, call near 0x890d34 ; VA=005FF8C7
c3_at 0xe8b7, 3, push dword [byte ebp + 0x20] ; VA=005FF8CC
c3_at 0xe8ba, 5, mov edx, strict dword 2 ; VA=005FF8CF
c3_at 0xe8bf, 3, mov eax, dword [byte ebx + 0x14] ; VA=005FF8D4
c3_at 0xe8c2, 5, call near 0x890d34 ; VA=005FF8D7
c3_at 0xe8c7, 3, push dword [byte ebp + 0xc] ; VA=005FF8DC
c3_at 0xe8ca, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FF8DF
c3_at 0xe8cc, 3, mov eax, dword [byte ebx + 0x10] ; VA=005FF8E1
c3_at 0xe8cf, 5, call near 0x890d34 ; VA=005FF8E4
c3_at 0xe8d4, 3, push dword [byte ebp + 0x10] ; VA=005FF8E9
c3_at 0xe8d7, 5, mov edx, strict dword 1 ; VA=005FF8EC
c3_at 0xe8dc, 3, mov eax, dword [byte ebx + 0x10] ; VA=005FF8F1
c3_at 0xe8df, 5, call near 0x890d34 ; VA=005FF8F4
c3_at 0xe8e4, 3, push dword [byte ebp + 0x14] ; VA=005FF8F9
c3_at 0xe8e7, 5, mov edx, strict dword 2 ; VA=005FF8FC
c3_at 0xe8ec, 3, mov eax, dword [byte ebx + 0x10] ; VA=005FF901
c3_at 0xe8ef, 5, call near 0x890d34 ; VA=005FF904
c3_at 0xe8f4, 1, pop ebx ; VA=005FF909
c3_at 0xe8f5, 1, pop ebp ; VA=005FF90A
c3_at 0xe8f6, 3, ret 0x1c ; VA=005FF90B
opaque 0xe8f9, 0x1fed0e, 0x2
c3_at 0xe8fb, 1, push ebp ; VA=005FF910
c3_at 0xe8fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF911
c3_at 0xe8fe, 1, push ebx ; VA=005FF913
c3_at 0xe8ff, 5, call near 0x705944 ; VA=005FF914
c3_at 0xe904, 5, call near 0x705df4 ; VA=005FF919
c3_at 0xe909, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF91E
c3_at 0xe90b, 2, je short 0x5ff998 ; VA=005FF920
c3_at 0xe90d, 5, call near 0x705944 ; VA=005FF922
c3_at 0xe912, 5, call near 0x705df4 ; VA=005FF927
c3_at 0xe917, 3, mov edx, dword [byte ebp + 8] ; VA=005FF92C
c3_at 0xe91a, 5, call near 0x5999b0 ; VA=005FF92F
c3_at 0xe91f, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FF934
c3_at 0xe922, 5, call near 0x59954c ; VA=005FF937
c3_at 0xe927, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FF93C
c3_at 0xe929, 3, push dword [byte ebp + 0x1c] ; VA=005FF93E
c3_at 0xe92c, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FF941
c3_at 0xe92e, 3, mov eax, dword [byte ebx + 0x14] ; VA=005FF943
c3_at 0xe931, 5, call near 0x890d34 ; VA=005FF946
c3_at 0xe936, 3, push dword [byte ebp + 0x20] ; VA=005FF94B
c3_at 0xe939, 5, mov edx, strict dword 1 ; VA=005FF94E
c3_at 0xe93e, 3, mov eax, dword [byte ebx + 0x14] ; VA=005FF953
c3_at 0xe941, 5, call near 0x890d34 ; VA=005FF956
c3_at 0xe946, 3, push dword [byte ebp + 0x24] ; VA=005FF95B
c3_at 0xe949, 5, mov edx, strict dword 2 ; VA=005FF95E
c3_at 0xe94e, 3, mov eax, dword [byte ebx + 0x14] ; VA=005FF963
c3_at 0xe951, 5, call near 0x890d34 ; VA=005FF966
c3_at 0xe956, 3, push dword [byte ebp + 0x10] ; VA=005FF96B
c3_at 0xe959, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=005FF96E
c3_at 0xe95b, 3, mov eax, dword [byte ebx + 0x10] ; VA=005FF970
c3_at 0xe95e, 5, call near 0x890d34 ; VA=005FF973
c3_at 0xe963, 3, push dword [byte ebp + 0x14] ; VA=005FF978
c3_at 0xe966, 5, mov edx, strict dword 1 ; VA=005FF97B
c3_at 0xe96b, 3, mov eax, dword [byte ebx + 0x10] ; VA=005FF980
c3_at 0xe96e, 5, call near 0x890d34 ; VA=005FF983
c3_at 0xe973, 3, push dword [byte ebp + 0x18] ; VA=005FF988
c3_at 0xe976, 5, mov edx, strict dword 2 ; VA=005FF98B
c3_at 0xe97b, 3, mov eax, dword [byte ebx + 0x10] ; VA=005FF990
c3_at 0xe97e, 5, call near 0x890d34 ; VA=005FF993
c3_at 0xe983, 1, pop ebx ; VA=005FF998
c3_at 0xe984, 1, pop ebp ; VA=005FF999
c3_at 0xe985, 3, ret 0x20 ; VA=005FF99A
opaque 0xe988, 0x1fed9d, 0x3
c3_at 0xe98b, 1, push ebp ; VA=005FF9A0
c3_at 0xe98c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF9A1
c3_at 0xe98e, 5, call near 0x705944 ; VA=005FF9A3
c3_at 0xe993, 5, call near 0x705df4 ; VA=005FF9A8
c3_at 0xe998, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF9AD
c3_at 0xe99a, 2, je short 0x5ff9c9 ; VA=005FF9AF
c3_at 0xe99c, 5, call near 0x705944 ; VA=005FF9B1
c3_at 0xe9a1, 5, call near 0x705df4 ; VA=005FF9B6
c3_at 0xe9a6, 3, mov edx, dword [byte ebp + 8] ; VA=005FF9BB
c3_at 0xe9a9, 5, call near 0x5999b0 ; VA=005FF9BE
c3_at 0xe9ae, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FF9C3
c3_at 0xe9b1, 3, mov dword [byte eax + 0x3c], edx ; VA=005FF9C6
c3_at 0xe9b4, 1, pop ebp ; VA=005FF9C9
c3_at 0xe9b5, 3, ret 8 ; VA=005FF9CA
opaque 0xe9b8, 0x1fedcd, 0x3
c3_at 0xe9bb, 1, push ebp ; VA=005FF9D0
c3_at 0xe9bc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FF9D1
c3_at 0xe9be, 5, call near 0x705944 ; VA=005FF9D3
c3_at 0xe9c3, 5, call near 0x705df4 ; VA=005FF9D8
c3_at 0xe9c8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FF9DD
c3_at 0xe9ca, 2, je short 0x5ff9f9 ; VA=005FF9DF
c3_at 0xe9cc, 5, call near 0x705944 ; VA=005FF9E1
c3_at 0xe9d1, 5, call near 0x705df4 ; VA=005FF9E6
c3_at 0xe9d6, 3, mov edx, dword [byte ebp + 8] ; VA=005FF9EB
c3_at 0xe9d9, 5, call near 0x5999b0 ; VA=005FF9EE
c3_at 0xe9de, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FF9F3
c3_at 0xe9e1, 3, mov dword [byte eax + 0x24], edx ; VA=005FF9F6
c3_at 0xe9e4, 1, pop ebp ; VA=005FF9F9
c3_at 0xe9e5, 3, ret 8 ; VA=005FF9FA
opaque 0xe9e8, 0x1fedfd, 0x3
c3_at 0xe9eb, 1, push ebp ; VA=005FFA00
c3_at 0xe9ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFA01
c3_at 0xe9ee, 5, call near 0x705944 ; VA=005FFA03
c3_at 0xe9f3, 5, call near 0x705df4 ; VA=005FFA08
c3_at 0xe9f8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFA0D
c3_at 0xe9fa, 2, je short 0x5ffa29 ; VA=005FFA0F
c3_at 0xe9fc, 5, call near 0x705944 ; VA=005FFA11
c3_at 0xea01, 5, call near 0x705df4 ; VA=005FFA16
c3_at 0xea06, 3, mov edx, dword [byte ebp + 8] ; VA=005FFA1B
c3_at 0xea09, 5, call near 0x5999b0 ; VA=005FFA1E
c3_at 0xea0e, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FFA23
c3_at 0xea11, 3, mov dword [byte eax + 0x28], edx ; VA=005FFA26
c3_at 0xea14, 1, pop ebp ; VA=005FFA29
c3_at 0xea15, 3, ret 8 ; VA=005FFA2A
opaque 0xea18, 0x1fee2d, 0x3
c3_at 0xea1b, 1, push ebp ; VA=005FFA30
c3_at 0xea1c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFA31
c3_at 0xea1e, 5, call near 0x705944 ; VA=005FFA33
c3_at 0xea23, 5, call near 0x705df4 ; VA=005FFA38
c3_at 0xea28, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFA3D
c3_at 0xea2a, 2, je short 0x5ffa5f ; VA=005FFA3F
c3_at 0xea2c, 5, call near 0x705944 ; VA=005FFA41
c3_at 0xea31, 5, call near 0x705df4 ; VA=005FFA46
c3_at 0xea36, 3, mov edx, dword [byte ebp + 8] ; VA=005FFA4B
c3_at 0xea39, 5, call near 0x5999b0 ; VA=005FFA4E
c3_at 0xea3e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFA53
c3_at 0xea40, 2, je short 0x5ffa5f ; VA=005FFA55
c3_at 0xea42, 3, push dword [byte ebp + 0xc] ; VA=005FFA57
c3_at 0xea45, 5, call near 0x5986d8 ; VA=005FFA5A
c3_at 0xea4a, 1, pop ebp ; VA=005FFA5F
c3_at 0xea4b, 3, ret 8 ; VA=005FFA60
opaque 0xea4e, 0x1fee63, 0x1
c3_at 0xea4f, 1, push ebp ; VA=005FFA64
c3_at 0xea50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFA65
c3_at 0xea52, 5, call near 0x705944 ; VA=005FFA67
c3_at 0xea57, 5, call near 0x705df4 ; VA=005FFA6C
c3_at 0xea5c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFA71
c3_at 0xea5e, 2, je short 0x5ffa93 ; VA=005FFA73
c3_at 0xea60, 5, call near 0x705944 ; VA=005FFA75
c3_at 0xea65, 5, call near 0x705df4 ; VA=005FFA7A
c3_at 0xea6a, 3, mov edx, dword [byte ebp + 8] ; VA=005FFA7F
c3_at 0xea6d, 5, call near 0x5999b0 ; VA=005FFA82
c3_at 0xea72, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFA87
c3_at 0xea74, 2, je short 0x5ffa93 ; VA=005FFA89
c3_at 0xea76, 3, push dword [byte ebp + 0xc] ; VA=005FFA8B
c3_at 0xea79, 5, call near 0x59879c ; VA=005FFA8E
c3_at 0xea7e, 1, pop ebp ; VA=005FFA93
c3_at 0xea7f, 3, ret 8 ; VA=005FFA94
opaque 0xea82, 0x1fee97, 0x1
c3_at 0xea83, 1, push ebp ; VA=005FFA98
c3_at 0xea84, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFA99
c3_at 0xea86, 5, call near 0x705944 ; VA=005FFA9B
c3_at 0xea8b, 5, call near 0x705df4 ; VA=005FFAA0
c3_at 0xea90, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFAA5
c3_at 0xea92, 2, je short 0x5ffac1 ; VA=005FFAA7
c3_at 0xea94, 5, call near 0x705944 ; VA=005FFAA9
c3_at 0xea99, 5, call near 0x705df4 ; VA=005FFAAE
c3_at 0xea9e, 3, mov edx, dword [byte ebp + 8] ; VA=005FFAB3
c3_at 0xeaa1, 5, call near 0x5999b0 ; VA=005FFAB6
c3_at 0xeaa6, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FFABB
c3_at 0xeaa9, 3, mov dword [byte eax + 0x2c], edx ; VA=005FFABE
c3_at 0xeaac, 1, pop ebp ; VA=005FFAC1
c3_at 0xeaad, 3, ret 8 ; VA=005FFAC2
opaque 0xeab0, 0x1feec5, 0x3
c3_at 0xeab3, 1, push ebp ; VA=005FFAC8
c3_at 0xeab4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFAC9
c3_at 0xeab6, 5, call near 0x705944 ; VA=005FFACB
c3_at 0xeabb, 5, call near 0x705df4 ; VA=005FFAD0
c3_at 0xeac0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFAD5
c3_at 0xeac2, 2, je short 0x5ffaf5 ; VA=005FFAD7
c3_at 0xeac4, 5, call near 0x705944 ; VA=005FFAD9
c3_at 0xeac9, 5, call near 0x705df4 ; VA=005FFADE
c3_at 0xeace, 3, mov edx, dword [byte ebp + 8] ; VA=005FFAE3
c3_at 0xead1, 5, call near 0x5999b0 ; VA=005FFAE6
c3_at 0xead6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFAEB
c3_at 0xead8, 2, je short 0x5ffaf5 ; VA=005FFAED
c3_at 0xeada, 3, mov edx, dword [byte ebp + 0xc] ; VA=005FFAEF
c3_at 0xeadd, 3, mov dword [byte eax + 0x30], edx ; VA=005FFAF2
c3_at 0xeae0, 1, pop ebp ; VA=005FFAF5
c3_at 0xeae1, 3, ret 8 ; VA=005FFAF6
opaque 0xeae4, 0x1feef9, 0x3
c3_at 0xeae7, 1, push ebp ; VA=005FFAFC
c3_at 0xeae8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFAFD
c3_at 0xeaea, 5, call near 0x705944 ; VA=005FFAFF
c3_at 0xeaef, 5, call near 0x705df4 ; VA=005FFB04
c3_at 0xeaf4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFB09
c3_at 0xeaf6, 2, je short 0x5ffb2b ; VA=005FFB0B
c3_at 0xeaf8, 5, call near 0x705944 ; VA=005FFB0D
c3_at 0xeafd, 5, call near 0x705df4 ; VA=005FFB12
c3_at 0xeb02, 3, mov edx, dword [byte ebp + 8] ; VA=005FFB17
c3_at 0xeb05, 5, call near 0x5999b0 ; VA=005FFB1A
c3_at 0xeb0a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFB1F
c3_at 0xeb0c, 2, je short 0x5ffb2b ; VA=005FFB21
c3_at 0xeb0e, 3, mov dl, byte [byte ebp + 0xc] ; VA=005FFB23
c3_at 0xeb11, 5, call near 0x597fa4 ; VA=005FFB26
c3_at 0xeb16, 1, pop ebp ; VA=005FFB2B
c3_at 0xeb17, 3, ret 8 ; VA=005FFB2C
opaque 0xeb1a, 0x1fef2f, 0x1
c3_at 0xeb1b, 1, push ebp ; VA=005FFB30
c3_at 0xeb1c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFB31
c3_at 0xeb1e, 1, push ebx ; VA=005FFB33
c3_at 0xeb1f, 5, call near 0x705944 ; VA=005FFB34
c3_at 0xeb24, 5, call near 0x705df4 ; VA=005FFB39
c3_at 0xeb29, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFB3E
c3_at 0xeb2b, 2, je short 0x5ffb5d ; VA=005FFB40
c3_at 0xeb2d, 5, call near 0x705944 ; VA=005FFB42
c3_at 0xeb32, 5, call near 0x705df4 ; VA=005FFB47
c3_at 0xeb37, 3, mov edx, dword [byte ebp + 8] ; VA=005FFB4C
c3_at 0xeb3a, 5, call near 0x5999b0 ; VA=005FFB4F
c3_at 0xeb3f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFB54
c3_at 0xeb41, 2, je short 0x5ffb5f ; VA=005FFB56
c3_at 0xeb43, 3, mov bl, byte [byte eax + 0x20] ; VA=005FFB58
c3_at 0xeb46, 2, jmp short 0x5ffb5f ; VA=005FFB5B
c3_at 0xeb48, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=005FFB5D
c3_at 0xeb4a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FFB5F
c3_at 0xeb4c, 1, pop ebx ; VA=005FFB61
c3_at 0xeb4d, 1, pop ebp ; VA=005FFB62
c3_at 0xeb4e, 3, ret 4 ; VA=005FFB63
opaque 0xeb51, 0x1fef66, 0x2
c3_at 0xeb53, 1, push ebp ; VA=005FFB68
c3_at 0xeb54, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFB69
c3_at 0xeb56, 1, push ecx ; VA=005FFB6B
c3_at 0xeb57, 5, call near 0x705944 ; VA=005FFB6C
c3_at 0xeb5c, 5, call near 0x705df4 ; VA=005FFB71
c3_at 0xeb61, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFB76
c3_at 0xeb63, 2, je short 0x5ffb9b ; VA=005FFB78
c3_at 0xeb65, 5, call near 0x705944 ; VA=005FFB7A
c3_at 0xeb6a, 5, call near 0x705df4 ; VA=005FFB7F
c3_at 0xeb6f, 3, mov edx, dword [byte ebp + 8] ; VA=005FFB84
c3_at 0xeb72, 5, call near 0x5999b0 ; VA=005FFB87
c3_at 0xeb77, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFB8C
c3_at 0xeb79, 2, je short 0x5ffba0 ; VA=005FFB8E
c3_at 0xeb7b, 5, call near 0x598740 ; VA=005FFB90
c3_at 0xeb80, 3, fstp dword [byte ebp - 4] ; VA=005FFB95
c3_at 0xeb83, 1, wait ; VA=005FFB98
c3_at 0xeb84, 2, jmp short 0x5ffba0 ; VA=005FFB99
c3_at 0xeb86, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FFB9B
c3_at 0xeb88, 3, mov dword [byte ebp - 4], eax ; VA=005FFB9D
c3_at 0xeb8b, 3, fld dword [byte ebp - 4] ; VA=005FFBA0
c3_at 0xeb8e, 1, pop ecx ; VA=005FFBA3
c3_at 0xeb8f, 1, pop ebp ; VA=005FFBA4
c3_at 0xeb90, 3, ret 4 ; VA=005FFBA5
c3_at 0xeb93, 1, push ebp ; VA=005FFBA8
c3_at 0xeb94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFBA9
c3_at 0xeb96, 1, push ecx ; VA=005FFBAB
c3_at 0xeb97, 5, call near 0x705944 ; VA=005FFBAC
c3_at 0xeb9c, 5, call near 0x705df4 ; VA=005FFBB1
c3_at 0xeba1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFBB6
c3_at 0xeba3, 2, je short 0x5ffbdb ; VA=005FFBB8
c3_at 0xeba5, 5, call near 0x705944 ; VA=005FFBBA
c3_at 0xebaa, 5, call near 0x705df4 ; VA=005FFBBF
c3_at 0xebaf, 3, mov edx, dword [byte ebp + 8] ; VA=005FFBC4
c3_at 0xebb2, 5, call near 0x5999b0 ; VA=005FFBC7
c3_at 0xebb7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=005FFBCC
c3_at 0xebb9, 2, je short 0x5ffbe0 ; VA=005FFBCE
c3_at 0xebbb, 5, call near 0x598804 ; VA=005FFBD0
c3_at 0xebc0, 3, fstp dword [byte ebp - 4] ; VA=005FFBD5
c3_at 0xebc3, 1, wait ; VA=005FFBD8
c3_at 0xebc4, 2, jmp short 0x5ffbe0 ; VA=005FFBD9
c3_at 0xebc6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FFBDB
c3_at 0xebc8, 3, mov dword [byte ebp - 4], eax ; VA=005FFBDD
c3_at 0xebcb, 3, fld dword [byte ebp - 4] ; VA=005FFBE0
c3_at 0xebce, 1, pop ecx ; VA=005FFBE3
c3_at 0xebcf, 1, pop ebp ; VA=005FFBE4
c3_at 0xebd0, 3, ret 4 ; VA=005FFBE5
c3_at 0xebd3, 1, push ebp ; VA=005FFBE8
c3_at 0xebd4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFBE9
c3_at 0xebd6, 5, call near 0x705944 ; VA=005FFBEB
c3_at 0xebdb, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFBF0
c3_at 0xebdf, 2, je short 0x5ffc0c ; VA=005FFBF4
c3_at 0xebe1, 5, call near 0x705944 ; VA=005FFBF6
c3_at 0xebe6, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFBFB
c3_at 0xebe9, 5, call near 0x710280 ; VA=005FFBFE
c3_at 0xebee, 3, mov edx, dword [byte ebp + 8] ; VA=005FFC03
c3_at 0xebf1, 6, mov dword [dword eax + 0x1c0], edx ; VA=005FFC06
c3_at 0xebf7, 1, pop ebp ; VA=005FFC0C
c3_at 0xebf8, 3, ret 4 ; VA=005FFC0D
c3_at 0xebfb, 1, push ecx ; VA=005FFC10
c3_at 0xebfc, 5, call near 0x705944 ; VA=005FFC11
c3_at 0xec01, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFC16
c3_at 0xec05, 2, je short 0x5ffc34 ; VA=005FFC1A
c3_at 0xec07, 5, call near 0x705944 ; VA=005FFC1C
c3_at 0xec0c, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFC21
c3_at 0xec0f, 5, call near 0x710280 ; VA=005FFC24
c3_at 0xec14, 6, mov eax, dword [dword eax + 0x1c0] ; VA=005FFC29
c3_at 0xec1a, 3, mov dword [esp], eax ; VA=005FFC2F
c3_at 0xec1d, 2, jmp short 0x5ffc39 ; VA=005FFC32
c3_at 0xec1f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FFC34
c3_at 0xec21, 3, mov dword [esp], eax ; VA=005FFC36
c3_at 0xec24, 3, fld dword [esp] ; VA=005FFC39
c3_at 0xec27, 1, pop edx ; VA=005FFC3C
c3_at 0xec28, 1, ret ; VA=005FFC3D
opaque 0xec29, 0x1ff03e, 0x2
c3_at 0xec2b, 1, push ebp ; VA=005FFC40
c3_at 0xec2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFC41
c3_at 0xec2e, 5, call near 0x705944 ; VA=005FFC43
c3_at 0xec33, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFC48
c3_at 0xec37, 2, je short 0x5ffc64 ; VA=005FFC4C
c3_at 0xec39, 5, call near 0x705944 ; VA=005FFC4E
c3_at 0xec3e, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFC53
c3_at 0xec41, 5, call near 0x710280 ; VA=005FFC56
c3_at 0xec46, 3, mov edx, dword [byte ebp + 8] ; VA=005FFC5B
c3_at 0xec49, 6, mov dword [dword eax + 0x1c4], edx ; VA=005FFC5E
c3_at 0xec4f, 1, pop ebp ; VA=005FFC64
c3_at 0xec50, 3, ret 4 ; VA=005FFC65
c3_at 0xec53, 1, push ecx ; VA=005FFC68
c3_at 0xec54, 5, call near 0x705944 ; VA=005FFC69
c3_at 0xec59, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFC6E
c3_at 0xec5d, 2, je short 0x5ffc8c ; VA=005FFC72
c3_at 0xec5f, 5, call near 0x705944 ; VA=005FFC74
c3_at 0xec64, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFC79
c3_at 0xec67, 5, call near 0x710280 ; VA=005FFC7C
c3_at 0xec6c, 6, mov eax, dword [dword eax + 0x1c4] ; VA=005FFC81
c3_at 0xec72, 3, mov dword [esp], eax ; VA=005FFC87
c3_at 0xec75, 2, jmp short 0x5ffc91 ; VA=005FFC8A
c3_at 0xec77, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FFC8C
c3_at 0xec79, 3, mov dword [esp], eax ; VA=005FFC8E
c3_at 0xec7c, 3, fld dword [esp] ; VA=005FFC91
c3_at 0xec7f, 1, pop edx ; VA=005FFC94
c3_at 0xec80, 1, ret ; VA=005FFC95
opaque 0xec81, 0x1ff096, 0x2
c3_at 0xec83, 1, push ebp ; VA=005FFC98
c3_at 0xec84, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFC99
c3_at 0xec86, 5, call near 0x705944 ; VA=005FFC9B
c3_at 0xec8b, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFCA0
c3_at 0xec8f, 2, je short 0x5ffcc2 ; VA=005FFCA4
c3_at 0xec91, 3, mov eax, dword [byte ebp + 8] ; VA=005FFCA6
c3_at 0xec94, 5, call near 0x8471a4 ; VA=005FFCA9
c3_at 0xec99, 1, push eax ; VA=005FFCAE
c3_at 0xec9a, 5, call near 0x705944 ; VA=005FFCAF
c3_at 0xec9f, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFCB4
c3_at 0xeca2, 5, call near 0x710280 ; VA=005FFCB7
c3_at 0xeca7, 1, pop edx ; VA=005FFCBC
c3_at 0xeca8, 5, call near 0x7a8c0c ; VA=005FFCBD
c3_at 0xecad, 1, pop ebp ; VA=005FFCC2
c3_at 0xecae, 3, ret 4 ; VA=005FFCC3
opaque 0xecb1, 0x1ff0c6, 0x2
c3_at 0xecb3, 1, push ebp ; VA=005FFCC8
c3_at 0xecb4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFCC9
c3_at 0xecb6, 1, push ebx ; VA=005FFCCB
c3_at 0xecb7, 3, mov ebx, dword [byte ebp + 8] ; VA=005FFCCC
c3_at 0xecba, 5, call near 0x705944 ; VA=005FFCCF
c3_at 0xecbf, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFCD4
c3_at 0xecc3, 2, je short 0x5ffcf6 ; VA=005FFCD8
c3_at 0xecc5, 5, call near 0x705944 ; VA=005FFCDA
c3_at 0xecca, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFCDF
c3_at 0xeccd, 5, call near 0x710280 ; VA=005FFCE2
c3_at 0xecd2, 6, mov al, byte [dword eax + 0x1c8] ; VA=005FFCE7
c3_at 0xecd8, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FFCED
c3_at 0xecda, 5, call near 0x847184 ; VA=005FFCEF
c3_at 0xecdf, 2, jmp short 0x5ffcfd ; VA=005FFCF4
c3_at 0xece1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=005FFCF6
c3_at 0xece3, 5, call near 0x405400 ; VA=005FFCF8
c3_at 0xece8, 1, pop ebx ; VA=005FFCFD
c3_at 0xece9, 1, pop ebp ; VA=005FFCFE
c3_at 0xecea, 3, ret 4 ; VA=005FFCFF
opaque 0xeced, 0x1ff102, 0x2
c3_at 0xecef, 1, push ebp ; VA=005FFD04
c3_at 0xecf0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFD05
c3_at 0xecf2, 5, call near 0x705944 ; VA=005FFD07
c3_at 0xecf7, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFD0C
c3_at 0xecfb, 2, je short 0x5ffd27 ; VA=005FFD10
c3_at 0xecfd, 5, call near 0x705944 ; VA=005FFD12
c3_at 0xed02, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFD17
c3_at 0xed05, 5, call near 0x710280 ; VA=005FFD1A
c3_at 0xed0a, 3, mov dl, byte [byte ebp + 8] ; VA=005FFD1F
c3_at 0xed0d, 5, call near 0x7a8c14 ; VA=005FFD22
c3_at 0xed12, 1, pop ebp ; VA=005FFD27
c3_at 0xed13, 3, ret 4 ; VA=005FFD28
opaque 0xed16, 0x1ff12b, 0x1
c3_at 0xed17, 5, call near 0x705944 ; VA=005FFD2C
c3_at 0xed1c, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFD31
c3_at 0xed20, 2, je short 0x5ffd4b ; VA=005FFD35
c3_at 0xed22, 5, call near 0x705944 ; VA=005FFD37
c3_at 0xed27, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFD3C
c3_at 0xed2a, 5, call near 0x710280 ; VA=005FFD3F
c3_at 0xed2f, 6, mov al, byte [dword eax + 0x1c9] ; VA=005FFD44
c3_at 0xed35, 1, ret ; VA=005FFD4A
c3_at 0xed36, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FFD4B
c3_at 0xed38, 1, ret ; VA=005FFD4D
opaque 0xed39, 0x1ff14e, 0x2
c3_at 0xed3b, 1, push ebp ; VA=005FFD50
c3_at 0xed3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFD51
c3_at 0xed3e, 5, call near 0x705944 ; VA=005FFD53
c3_at 0xed43, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFD58
c3_at 0xed47, 2, je short 0x5ffd73 ; VA=005FFD5C
c3_at 0xed49, 5, call near 0x705944 ; VA=005FFD5E
c3_at 0xed4e, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFD63
c3_at 0xed51, 5, call near 0x710280 ; VA=005FFD66
c3_at 0xed56, 3, mov dl, byte [byte ebp + 8] ; VA=005FFD6B
c3_at 0xed59, 5, call near 0x7a8d6c ; VA=005FFD6E
c3_at 0xed5e, 1, pop ebp ; VA=005FFD73
c3_at 0xed5f, 3, ret 4 ; VA=005FFD74
opaque 0xed62, 0x1ff177, 0x1
c3_at 0xed63, 5, call near 0x705944 ; VA=005FFD78
c3_at 0xed68, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFD7D
c3_at 0xed6c, 2, je short 0x5ffd97 ; VA=005FFD81
c3_at 0xed6e, 5, call near 0x705944 ; VA=005FFD83
c3_at 0xed73, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFD88
c3_at 0xed76, 5, call near 0x710280 ; VA=005FFD8B
c3_at 0xed7b, 6, mov al, byte [dword eax + 0x1ca] ; VA=005FFD90
c3_at 0xed81, 1, ret ; VA=005FFD96
c3_at 0xed82, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FFD97
c3_at 0xed84, 1, ret ; VA=005FFD99
opaque 0xed85, 0x1ff19a, 0x2
c3_at 0xed87, 1, push ebp ; VA=005FFD9C
c3_at 0xed88, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFD9D
c3_at 0xed8a, 5, call near 0x705944 ; VA=005FFD9F
c3_at 0xed8f, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFDA4
c3_at 0xed93, 2, je short 0x5ffdcb ; VA=005FFDA8
c3_at 0xed95, 5, call near 0x705944 ; VA=005FFDAA
c3_at 0xed9a, 3, mov edx, dword [byte ebp + 8] ; VA=005FFDAF
c3_at 0xed9d, 5, call near 0x706090 ; VA=005FFDB2
c3_at 0xeda2, 1, push eax ; VA=005FFDB7
c3_at 0xeda3, 5, call near 0x705944 ; VA=005FFDB8
c3_at 0xeda8, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFDBD
c3_at 0xedab, 5, call near 0x710280 ; VA=005FFDC0
c3_at 0xedb0, 1, pop edx ; VA=005FFDC5
c3_at 0xedb1, 5, call near 0x7a8de8 ; VA=005FFDC6
c3_at 0xedb6, 1, pop ebp ; VA=005FFDCB
c3_at 0xedb7, 3, ret 4 ; VA=005FFDCC
opaque 0xedba, 0x1ff1cf, 0x1
c3_at 0xedbb, 5, call near 0x705944 ; VA=005FFDD0
c3_at 0xedc0, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFDD5
c3_at 0xedc4, 2, je short 0x5ffdee ; VA=005FFDD9
c3_at 0xedc6, 5, call near 0x705944 ; VA=005FFDDB
c3_at 0xedcb, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFDE0
c3_at 0xedce, 5, call near 0x710280 ; VA=005FFDE3
c3_at 0xedd3, 5, call near 0x7a8e94 ; VA=005FFDE8
c3_at 0xedd8, 1, ret ; VA=005FFDED
c3_at 0xedd9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FFDEE
c3_at 0xeddb, 1, ret ; VA=005FFDF0
opaque 0xeddc, 0x1ff1f1, 0x3
c3_at 0xeddf, 1, push ebp ; VA=005FFDF4
c3_at 0xede0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFDF5
c3_at 0xede2, 5, call near 0x705944 ; VA=005FFDF7
c3_at 0xede7, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFDFC
c3_at 0xedeb, 2, je short 0x5ffe18 ; VA=005FFE00
c3_at 0xeded, 5, call near 0x705944 ; VA=005FFE02
c3_at 0xedf2, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFE07
c3_at 0xedf5, 5, call near 0x710280 ; VA=005FFE0A
c3_at 0xedfa, 3, mov dl, byte [byte ebp + 8] ; VA=005FFE0F
c3_at 0xedfd, 6, mov byte [dword eax + 0x1e0], dl ; VA=005FFE12
c3_at 0xee03, 1, pop ebp ; VA=005FFE18
c3_at 0xee04, 3, ret 4 ; VA=005FFE19
c3_at 0xee07, 5, call near 0x705944 ; VA=005FFE1C
c3_at 0xee0c, 4, cmp dword [byte eax + 0x4c], strict byte 0 ; VA=005FFE21
c3_at 0xee10, 2, je short 0x5ffe3b ; VA=005FFE25
c3_at 0xee12, 5, call near 0x705944 ; VA=005FFE27
c3_at 0xee17, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFE2C
c3_at 0xee1a, 5, call near 0x710280 ; VA=005FFE2F
c3_at 0xee1f, 6, mov al, byte [dword eax + 0x1e0] ; VA=005FFE34
c3_at 0xee25, 1, ret ; VA=005FFE3A
c3_at 0xee26, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=005FFE3B
c3_at 0xee28, 1, ret ; VA=005FFE3D
opaque 0xee29, 0x1ff23e, 0x2
c3_at 0xee2b, 1, push ebp ; VA=005FFE40
c3_at 0xee2c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFE41
c3_at 0xee2e, 6, add esp, strict dword 0xffffff00 ; VA=005FFE43
c3_at 0xee34, 5, call near 0x705944 ; VA=005FFE49
c3_at 0xee39, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFE4E
c3_at 0xee3c, 5, call near 0x710270 ; VA=005FFE51
c3_at 0xee41, 1, push eax ; VA=005FFE56
c3_at 0xee42, 6, lea eax, [dword ebp - 0x100] ; VA=005FFE57
c3_at 0xee48, 3, mov edx, dword [byte ebp + 8] ; VA=005FFE5D
c3_at 0xee4b, 5, mov ecx, strict dword 0xff ; VA=005FFE60
c3_at 0xee50, 5, call near 0x40569c ; VA=005FFE65
c3_at 0xee55, 6, lea edx, [dword ebp - 0x100] ; VA=005FFE6A
c3_at 0xee5b, 1, pop eax ; VA=005FFE70
c3_at 0xee5c, 5, call near 0x7aa0ec ; VA=005FFE71
c3_at 0xee61, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005FFE76
c3_at 0xee63, 1, pop ebp ; VA=005FFE78
c3_at 0xee64, 3, ret 4 ; VA=005FFE79
c3_at 0xee67, 5, call near 0x705944 ; VA=005FFE7C
c3_at 0xee6c, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFE81
c3_at 0xee6f, 5, call near 0x710270 ; VA=005FFE84
c3_at 0xee74, 3, mov eax, dword [byte eax + 8] ; VA=005FFE89
c3_at 0xee77, 1, ret ; VA=005FFE8C
opaque 0xee78, 0x1ff28d, 0x3
c3_at 0xee7b, 1, push ebp ; VA=005FFE90
c3_at 0xee7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFE91
c3_at 0xee7e, 1, push ebx ; VA=005FFE93
c3_at 0xee7f, 1, push esi ; VA=005FFE94
c3_at 0xee80, 3, mov esi, dword [byte ebp + 8] ; VA=005FFE95
c3_at 0xee83, 3, mov ebx, dword [byte ebp + 0xc] ; VA=005FFE98
c3_at 0xee86, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FFE9B
c3_at 0xee88, 2, jl short 0x5ffed0 ; VA=005FFE9D
c3_at 0xee8a, 5, call near 0x705944 ; VA=005FFE9F
c3_at 0xee8f, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFEA4
c3_at 0xee92, 5, call near 0x710270 ; VA=005FFEA7
c3_at 0xee97, 3, cmp ebx, dword [byte eax + 8] ; VA=005FFEAC
c3_at 0xee9a, 2, jge short 0x5ffed0 ; VA=005FFEAF
c3_at 0xee9c, 5, call near 0x705944 ; VA=005FFEB1
c3_at 0xeea1, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFEB6
c3_at 0xeea4, 5, call near 0x710270 ; VA=005FFEB9
c3_at 0xeea9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FFEBE
c3_at 0xeeab, 5, call near 0x7aa1b8 ; VA=005FFEC0
c3_at 0xeeb0, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=005FFEC5
c3_at 0xeeb2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FFEC7
c3_at 0xeeb4, 5, call near 0x405664 ; VA=005FFEC9
c3_at 0xeeb9, 2, jmp short 0x5ffed7 ; VA=005FFECE
c3_at 0xeebb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=005FFED0
c3_at 0xeebd, 5, call near 0x405400 ; VA=005FFED2
c3_at 0xeec2, 1, pop esi ; VA=005FFED7
c3_at 0xeec3, 1, pop ebx ; VA=005FFED8
c3_at 0xeec4, 1, pop ebp ; VA=005FFED9
c3_at 0xeec5, 3, ret 8 ; VA=005FFEDA
opaque 0xeec8, 0x1ff2dd, 0x3
c3_at 0xeecb, 1, push ebp ; VA=005FFEE0
c3_at 0xeecc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFEE1
c3_at 0xeece, 6, add esp, strict dword 0xffffff00 ; VA=005FFEE3
c3_at 0xeed4, 1, push ebx ; VA=005FFEE9
c3_at 0xeed5, 5, call near 0x705944 ; VA=005FFEEA
c3_at 0xeeda, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFEEF
c3_at 0xeedd, 5, call near 0x710270 ; VA=005FFEF2
c3_at 0xeee2, 1, push eax ; VA=005FFEF7
c3_at 0xeee3, 6, lea eax, [dword ebp - 0x100] ; VA=005FFEF8
c3_at 0xeee9, 3, mov edx, dword [byte ebp + 8] ; VA=005FFEFE
c3_at 0xeeec, 5, mov ecx, strict dword 0xff ; VA=005FFF01
c3_at 0xeef1, 5, call near 0x40569c ; VA=005FFF06
c3_at 0xeef6, 6, lea edx, [dword ebp - 0x100] ; VA=005FFF0B
c3_at 0xeefc, 1, pop eax ; VA=005FFF11
c3_at 0xeefd, 5, call near 0x7aa044 ; VA=005FFF12
c3_at 0xef02, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FFF17
c3_at 0xef04, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FFF19
c3_at 0xef06, 6, jl near 0x5fffa3 ; VA=005FFF1B
c3_at 0xef0c, 5, call near 0x705944 ; VA=005FFF21
c3_at 0xef11, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFF26
c3_at 0xef14, 5, call near 0x710270 ; VA=005FFF29
c3_at 0xef19, 6, mov eax, dword [dword eax + 0x11c] ; VA=005FFF2E
c3_at 0xef1f, 7, cmp byte [dword eax + 0x1cb], strict byte 0 ; VA=005FFF34
c3_at 0xef26, 2, jne short 0x5fffa3 ; VA=005FFF3B
c3_at 0xef28, 5, call near 0x705944 ; VA=005FFF3D
c3_at 0xef2d, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFF42
c3_at 0xef30, 5, call near 0x710270 ; VA=005FFF45
c3_at 0xef35, 6, mov eax, dword [dword eax + 0x11c] ; VA=005FFF4A
c3_at 0xef3b, 7, cmp byte [dword eax + 0x1c9], strict byte 0 ; VA=005FFF50
c3_at 0xef42, 2, jne short 0x5fffa3 ; VA=005FFF57
c3_at 0xef44, 5, call near 0x705944 ; VA=005FFF59
c3_at 0xef49, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFF5E
c3_at 0xef4c, 5, call near 0x710270 ; VA=005FFF61
c3_at 0xef51, 6, mov eax, dword [dword eax + 0x11c] ; VA=005FFF66
c3_at 0xef57, 7, cmp byte [dword eax + 0x1ca], strict byte 0 ; VA=005FFF6C
c3_at 0xef5e, 2, jne short 0x5fffa3 ; VA=005FFF73
c3_at 0xef60, 5, call near 0x705944 ; VA=005FFF75
c3_at 0xef65, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFF7A
c3_at 0xef68, 5, call near 0x710270 ; VA=005FFF7D
c3_at 0xef6d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FFF82
c3_at 0xef6f, 5, call near 0x7aa1b8 ; VA=005FFF84
c3_at 0xef74, 1, push eax ; VA=005FFF89
c3_at 0xef75, 5, call near 0x705944 ; VA=005FFF8A
c3_at 0xef7a, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFF8F
c3_at 0xef7d, 5, call near 0x710270 ; VA=005FFF92
c3_at 0xef82, 6, mov eax, dword [dword eax + 0x11c] ; VA=005FFF97
c3_at 0xef88, 1, pop edx ; VA=005FFF9D
c3_at 0xef89, 5, call near 0x7a95e8 ; VA=005FFF9E
c3_at 0xef8e, 1, pop ebx ; VA=005FFFA3
c3_at 0xef8f, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=005FFFA4
c3_at 0xef91, 1, pop ebp ; VA=005FFFA6
c3_at 0xef92, 3, ret 4 ; VA=005FFFA7
opaque 0xef95, 0x1ff3aa, 0x2
c3_at 0xef97, 1, push ebp ; VA=005FFFAC
c3_at 0xef98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=005FFFAD
c3_at 0xef9a, 6, add esp, strict dword 0xffffff00 ; VA=005FFFAF
c3_at 0xefa0, 1, push ebx ; VA=005FFFB5
c3_at 0xefa1, 5, call near 0x705944 ; VA=005FFFB6
c3_at 0xefa6, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFFBB
c3_at 0xefa9, 5, call near 0x710270 ; VA=005FFFBE
c3_at 0xefae, 1, push eax ; VA=005FFFC3
c3_at 0xefaf, 6, lea eax, [dword ebp - 0x100] ; VA=005FFFC4
c3_at 0xefb5, 3, mov edx, dword [byte ebp + 8] ; VA=005FFFCA
c3_at 0xefb8, 5, mov ecx, strict dword 0xff ; VA=005FFFCD
c3_at 0xefbd, 5, call near 0x40569c ; VA=005FFFD2
c3_at 0xefc2, 6, lea edx, [dword ebp - 0x100] ; VA=005FFFD7
c3_at 0xefc8, 1, pop eax ; VA=005FFFDD
c3_at 0xefc9, 5, call near 0x7aa044 ; VA=005FFFDE
c3_at 0xefce, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=005FFFE3
c3_at 0xefd0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=005FFFE5
c3_at 0xefd2, 2, jl short 0x600017 ; VA=005FFFE7
c3_at 0xefd4, 5, call near 0x705944 ; VA=005FFFE9
c3_at 0xefd9, 3, mov eax, dword [byte eax + 0x4c] ; VA=005FFFEE
c3_at 0xefdc, 5, call near 0x710270 ; VA=005FFFF1
c3_at 0xefe1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=005FFFF6
c3_at 0xefe3, 5, call near 0x7aa1b8 ; VA=005FFFF8
c3_at 0xefe8, 1, push eax ; VA=005FFFFD
c3_at 0xefe9, 5, call near 0x705944 ; VA=005FFFFE
c3_at 0xefee, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600003
c3_at 0xeff1, 5, call near 0x710270 ; VA=00600006
c3_at 0xeff6, 6, mov eax, dword [dword eax + 0x11c] ; VA=0060000B
c3_at 0xeffc, 1, pop edx ; VA=00600011
c3_at 0xeffd, 5, call near 0x7aeb98 ; VA=00600012
c3_at 0xf002, 1, pop ebx ; VA=00600017
c3_at 0xf003, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00600018
c3_at 0xf005, 1, pop ebp ; VA=0060001A
c3_at 0xf006, 3, ret 4 ; VA=0060001B
opaque 0xf009, 0x1ff41e, 0x2
c3_at 0xf00b, 1, push ebp ; VA=00600020
c3_at 0xf00c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600021
c3_at 0xf00e, 6, add esp, strict dword 0xffffff00 ; VA=00600023
c3_at 0xf014, 1, push ebx ; VA=00600029
c3_at 0xf015, 5, call near 0x705944 ; VA=0060002A
c3_at 0xf01a, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060002F
c3_at 0xf01d, 5, call near 0x710270 ; VA=00600032
c3_at 0xf022, 1, push eax ; VA=00600037
c3_at 0xf023, 6, lea eax, [dword ebp - 0x100] ; VA=00600038
c3_at 0xf029, 3, mov edx, dword [byte ebp + 8] ; VA=0060003E
c3_at 0xf02c, 5, mov ecx, strict dword 0xff ; VA=00600041
c3_at 0xf031, 5, call near 0x40569c ; VA=00600046
c3_at 0xf036, 6, lea edx, [dword ebp - 0x100] ; VA=0060004B
c3_at 0xf03c, 1, pop eax ; VA=00600051
c3_at 0xf03d, 5, call near 0x7aa044 ; VA=00600052
c3_at 0xf042, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00600057
c3_at 0xf044, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=00600059
c3_at 0xf046, 2, jl short 0x60008b ; VA=0060005B
c3_at 0xf048, 5, call near 0x705944 ; VA=0060005D
c3_at 0xf04d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600062
c3_at 0xf050, 5, call near 0x710270 ; VA=00600065
c3_at 0xf055, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0060006A
c3_at 0xf057, 5, call near 0x7aa1b8 ; VA=0060006C
c3_at 0xf05c, 1, push eax ; VA=00600071
c3_at 0xf05d, 5, call near 0x705944 ; VA=00600072
c3_at 0xf062, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600077
c3_at 0xf065, 5, call near 0x710270 ; VA=0060007A
c3_at 0xf06a, 6, mov eax, dword [dword eax + 0x11c] ; VA=0060007F
c3_at 0xf070, 1, pop edx ; VA=00600085
c3_at 0xf071, 5, call near 0x7aedfc ; VA=00600086
c3_at 0xf076, 1, pop ebx ; VA=0060008B
c3_at 0xf077, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0060008C
c3_at 0xf079, 1, pop ebp ; VA=0060008E
c3_at 0xf07a, 3, ret 4 ; VA=0060008F
opaque 0xf07d, 0x1ff492, 0x2
c3_at 0xf07f, 1, push ebp ; VA=00600094
c3_at 0xf080, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600095
c3_at 0xf082, 3, add esp, strict byte -0x24 ; VA=00600097
c3_at 0xf085, 5, call near 0x705944 ; VA=0060009A
c3_at 0xf08a, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060009F
c3_at 0xf08d, 5, call near 0x710280 ; VA=006000A2
c3_at 0xf092, 7, cmp byte [dword eax + 0x1cb], strict byte 0 ; VA=006000A7
c3_at 0xf099, 2, jne short 0x6000dc ; VA=006000AE
c3_at 0xf09b, 5, call near 0x705944 ; VA=006000B0
c3_at 0xf0a0, 3, mov eax, dword [byte eax + 0x4c] ; VA=006000B5
c3_at 0xf0a3, 5, call near 0x710280 ; VA=006000B8
c3_at 0xf0a8, 7, cmp byte [dword eax + 0x1c9], strict byte 0 ; VA=006000BD
c3_at 0xf0af, 2, jne short 0x6000dc ; VA=006000C4
c3_at 0xf0b1, 5, call near 0x705944 ; VA=006000C6
c3_at 0xf0b6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006000CB
c3_at 0xf0b9, 5, call near 0x710280 ; VA=006000CE
c3_at 0xf0be, 7, cmp byte [dword eax + 0x1ca], strict byte 0 ; VA=006000D3
c3_at 0xf0c5, 2, je short 0x6000e3 ; VA=006000DA
c3_at 0xf0c7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006000DC
c3_at 0xf0c9, 5, jmp near 0x6001d9 ; VA=006000DE
c3_at 0xf0ce, 3, push dword [byte ebp + 8] ; VA=006000E3
c3_at 0xf0d1, 3, push dword [byte ebp + 0xc] ; VA=006000E6
c3_at 0xf0d4, 3, push dword [byte ebp + 0x10] ; VA=006000E9
c3_at 0xf0d7, 3, lea eax, [byte ebp - 0xc] ; VA=006000EC
c3_at 0xf0da, 5, call near 0x4a2188 ; VA=006000EF
c3_at 0xf0df, 3, push dword [byte ebp + 0x14] ; VA=006000F4
c3_at 0xf0e2, 3, push dword [byte ebp + 0x18] ; VA=006000F7
c3_at 0xf0e5, 3, push dword [byte ebp + 0x1c] ; VA=006000FA
c3_at 0xf0e8, 3, lea eax, [byte ebp - 0x18] ; VA=006000FD
c3_at 0xf0eb, 5, call near 0x4a2188 ; VA=00600100
c3_at 0xf0f0, 3, lea ecx, [byte ebp - 0x24] ; VA=00600105
c3_at 0xf0f3, 3, lea edx, [byte ebp - 0xc] ; VA=00600108
c3_at 0xf0f6, 3, lea eax, [byte ebp - 0x18] ; VA=0060010B
c3_at 0xf0f9, 5, call near 0x4a2504 ; VA=0060010E
c3_at 0xf0fe, 3, mov eax, dword [byte ebp - 0x24] ; VA=00600113
c3_at 0xf101, 3, mov dword [byte ebp - 0x18], eax ; VA=00600116
c3_at 0xf104, 3, mov eax, dword [byte ebp - 0x20] ; VA=00600119
c3_at 0xf107, 3, mov dword [byte ebp - 0x14], eax ; VA=0060011C
c3_at 0xf10a, 3, mov eax, dword [byte ebp - 0x1c] ; VA=0060011F
c3_at 0xf10d, 3, mov dword [byte ebp - 0x10], eax ; VA=00600122
c3_at 0xf110, 5, call near 0x705944 ; VA=00600125
c3_at 0xf115, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060012A
c3_at 0xf118, 5, call near 0x710270 ; VA=0060012D
c3_at 0xf11d, 7, cmp byte [dword eax + 0x110], strict byte 0 ; VA=00600132
c3_at 0xf124, 2, je short 0x6001a1 ; VA=00600139
c3_at 0xf126, 5, call near 0x705944 ; VA=0060013B
c3_at 0xf12b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600140
c3_at 0xf12e, 5, call near 0x710280 ; VA=00600143
c3_at 0xf133, 3, mov edx, dword [byte ebp - 0xc] ; VA=00600148
c3_at 0xf136, 6, mov dword [dword eax + 0x158], edx ; VA=0060014B
c3_at 0xf13c, 3, mov edx, dword [byte ebp - 8] ; VA=00600151
c3_at 0xf13f, 6, mov dword [dword eax + 0x15c], edx ; VA=00600154
c3_at 0xf145, 3, mov edx, dword [byte ebp - 4] ; VA=0060015A
c3_at 0xf148, 6, mov dword [dword eax + 0x160], edx ; VA=0060015D
c3_at 0xf14e, 5, call near 0x705944 ; VA=00600163
c3_at 0xf153, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600168
c3_at 0xf156, 5, call near 0x710280 ; VA=0060016B
c3_at 0xf15b, 3, mov edx, dword [byte ebp - 0x18] ; VA=00600170
c3_at 0xf15e, 6, mov dword [dword eax + 0x14c], edx ; VA=00600173
c3_at 0xf164, 3, mov edx, dword [byte ebp - 0x14] ; VA=00600179
c3_at 0xf167, 6, mov dword [dword eax + 0x150], edx ; VA=0060017C
c3_at 0xf16d, 3, mov edx, dword [byte ebp - 0x10] ; VA=00600182
c3_at 0xf170, 6, mov dword [dword eax + 0x154], edx ; VA=00600185
c3_at 0xf176, 5, call near 0x705944 ; VA=0060018B
c3_at 0xf17b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600190
c3_at 0xf17e, 5, call near 0x710280 ; VA=00600193
c3_at 0xf183, 2, mov dl, strict byte 1 ; VA=00600198
c3_at 0xf185, 5, call near 0x7a5d44 ; VA=0060019A
c3_at 0xf18a, 2, jmp short 0x6001d7 ; VA=0060019F
c3_at 0xf18c, 5, call near 0x705944 ; VA=006001A1
c3_at 0xf191, 3, mov eax, dword [byte eax + 0x4c] ; VA=006001A6
c3_at 0xf194, 5, call near 0x710280 ; VA=006001A9
c3_at 0xf199, 6, mov eax, dword [dword eax + 0xb4] ; VA=006001AE
c3_at 0xf19f, 3, mov eax, dword [byte eax + 0x44] ; VA=006001B4
c3_at 0xf1a2, 3, lea edx, [byte ebp - 0xc] ; VA=006001B7
c3_at 0xf1a5, 5, call near 0x890d00 ; VA=006001BA
c3_at 0xf1aa, 5, call near 0x705944 ; VA=006001BF
c3_at 0xf1af, 3, mov eax, dword [byte eax + 0x4c] ; VA=006001C4
c3_at 0xf1b2, 5, call near 0x710280 ; VA=006001C7
c3_at 0xf1b7, 3, mov eax, dword [byte eax + 0x44] ; VA=006001CC
c3_at 0xf1ba, 3, lea edx, [byte ebp - 0x18] ; VA=006001CF
c3_at 0xf1bd, 5, call near 0x890d00 ; VA=006001D2
c3_at 0xf1c2, 2, mov al, strict byte 1 ; VA=006001D7
c3_at 0xf1c4, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006001D9
c3_at 0xf1c6, 1, pop ebp ; VA=006001DB
c3_at 0xf1c7, 3, ret 0x18 ; VA=006001DC
opaque 0xf1ca, 0x1ff5df, 0x1
c3_at 0xf1cb, 1, push ebp ; VA=006001E0
c3_at 0xf1cc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006001E1
c3_at 0xf1ce, 6, add esp, strict dword 0xfffffedc ; VA=006001E3
c3_at 0xf1d4, 1, push ebx ; VA=006001E9
c3_at 0xf1d5, 1, push esi ; VA=006001EA
c3_at 0xf1d6, 3, mov esi, dword [byte ebp + 8] ; VA=006001EB
c3_at 0xf1d9, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006001EE
c3_at 0xf1db, 3, push dword [byte ebp + 0xc] ; VA=006001F0
c3_at 0xf1de, 3, push dword [byte ebp + 0x10] ; VA=006001F3
c3_at 0xf1e1, 3, push dword [byte ebp + 0x14] ; VA=006001F6
c3_at 0xf1e4, 3, lea eax, [byte ebp - 0xc] ; VA=006001F9
c3_at 0xf1e7, 5, call near 0x4a2188 ; VA=006001FC
c3_at 0xf1ec, 3, push dword [byte ebp + 0x18] ; VA=00600201
c3_at 0xf1ef, 3, push dword [byte ebp + 0x1c] ; VA=00600204
c3_at 0xf1f2, 3, push dword [byte ebp + 0x20] ; VA=00600207
c3_at 0xf1f5, 3, lea eax, [byte ebp - 0x18] ; VA=0060020A
c3_at 0xf1f8, 5, call near 0x4a2188 ; VA=0060020D
c3_at 0xf1fd, 3, lea ecx, [byte ebp - 0x24] ; VA=00600212
c3_at 0xf200, 3, lea edx, [byte ebp - 0xc] ; VA=00600215
c3_at 0xf203, 3, lea eax, [byte ebp - 0x18] ; VA=00600218
c3_at 0xf206, 5, call near 0x4a2504 ; VA=0060021B
c3_at 0xf20b, 3, mov eax, dword [byte ebp - 0x24] ; VA=00600220
c3_at 0xf20e, 3, mov dword [byte ebp - 0x18], eax ; VA=00600223
c3_at 0xf211, 3, mov eax, dword [byte ebp - 0x20] ; VA=00600226
c3_at 0xf214, 3, mov dword [byte ebp - 0x14], eax ; VA=00600229
c3_at 0xf217, 3, mov eax, dword [byte ebp - 0x1c] ; VA=0060022C
c3_at 0xf21a, 3, mov dword [byte ebp - 0x10], eax ; VA=0060022F
c3_at 0xf21d, 5, call near 0x705944 ; VA=00600232
c3_at 0xf222, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600237
c3_at 0xf225, 5, call near 0x710270 ; VA=0060023A
c3_at 0xf22a, 1, push eax ; VA=0060023F
c3_at 0xf22b, 6, lea eax, [dword ebp - 0x124] ; VA=00600240
c3_at 0xf231, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00600246
c3_at 0xf233, 5, mov ecx, strict dword 0xff ; VA=00600248
c3_at 0xf238, 5, call near 0x40569c ; VA=0060024D
c3_at 0xf23d, 6, lea edx, [dword ebp - 0x124] ; VA=00600252
c3_at 0xf243, 1, pop eax ; VA=00600258
c3_at 0xf244, 5, call near 0x7aa044 ; VA=00600259
c3_at 0xf249, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0060025E
c3_at 0xf24b, 2, jl short 0x6002d0 ; VA=00600260
c3_at 0xf24d, 5, call near 0x705944 ; VA=00600262
c3_at 0xf252, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600267
c3_at 0xf255, 5, call near 0x710270 ; VA=0060026A
c3_at 0xf25a, 1, push eax ; VA=0060026F
c3_at 0xf25b, 6, lea eax, [dword ebp - 0x124] ; VA=00600270
c3_at 0xf261, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00600276
c3_at 0xf263, 5, mov ecx, strict dword 0xff ; VA=00600278
c3_at 0xf268, 5, call near 0x40569c ; VA=0060027D
c3_at 0xf26d, 6, lea edx, [dword ebp - 0x124] ; VA=00600282
c3_at 0xf273, 1, pop eax ; VA=00600288
c3_at 0xf274, 5, call near 0x7aa198 ; VA=00600289
c3_at 0xf279, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=0060028E
c3_at 0xf27b, 5, call near 0x705944 ; VA=00600290
c3_at 0xf280, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600295
c3_at 0xf283, 5, call near 0x710270 ; VA=00600298
c3_at 0xf288, 6, mov eax, dword [dword eax + 0x11c] ; VA=0060029D
c3_at 0xf28e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006002A3
c3_at 0xf290, 5, call near 0x7a95e8 ; VA=006002A5
c3_at 0xf295, 3, mov eax, dword [byte ebp - 0xc] ; VA=006002AA
c3_at 0xf298, 3, mov dword [byte ebx + 0x18], eax ; VA=006002AD
c3_at 0xf29b, 3, mov eax, dword [byte ebp - 8] ; VA=006002B0
c3_at 0xf29e, 3, mov dword [byte ebx + 0x1c], eax ; VA=006002B3
c3_at 0xf2a1, 3, mov eax, dword [byte ebp - 4] ; VA=006002B6
c3_at 0xf2a4, 3, mov dword [byte ebx + 0x20], eax ; VA=006002B9
c3_at 0xf2a7, 3, mov eax, dword [byte ebp - 0x18] ; VA=006002BC
c3_at 0xf2aa, 3, mov dword [byte ebx + 0x24], eax ; VA=006002BF
c3_at 0xf2ad, 3, mov eax, dword [byte ebp - 0x14] ; VA=006002C2
c3_at 0xf2b0, 3, mov dword [byte ebx + 0x28], eax ; VA=006002C5
c3_at 0xf2b3, 3, mov eax, dword [byte ebp - 0x10] ; VA=006002C8
c3_at 0xf2b6, 3, mov dword [byte ebx + 0x2c], eax ; VA=006002CB
c3_at 0xf2b9, 2, mov bl, strict byte 1 ; VA=006002CE
c3_at 0xf2bb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006002D0
c3_at 0xf2bd, 1, pop esi ; VA=006002D2
c3_at 0xf2be, 1, pop ebx ; VA=006002D3
c3_at 0xf2bf, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006002D4
c3_at 0xf2c1, 1, pop ebp ; VA=006002D6
c3_at 0xf2c2, 3, ret 0x1c ; VA=006002D7
opaque 0xf2c5, 0x1ff6da, 0x2
c3_at 0xf2c7, 1, push ebp ; VA=006002DC
c3_at 0xf2c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006002DD
c3_at 0xf2ca, 6, add esp, strict dword 0xffffff00 ; VA=006002DF
c3_at 0xf2d0, 1, push ebx ; VA=006002E5
c3_at 0xf2d1, 1, push esi ; VA=006002E6
c3_at 0xf2d2, 3, mov esi, dword [byte ebp + 8] ; VA=006002E7
c3_at 0xf2d5, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006002EA
c3_at 0xf2d7, 5, call near 0x705944 ; VA=006002EC
c3_at 0xf2dc, 3, mov eax, dword [byte eax + 0x4c] ; VA=006002F1
c3_at 0xf2df, 5, call near 0x710270 ; VA=006002F4
c3_at 0xf2e4, 1, push eax ; VA=006002F9
c3_at 0xf2e5, 6, lea eax, [dword ebp - 0x100] ; VA=006002FA
c3_at 0xf2eb, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00600300
c3_at 0xf2ed, 5, mov ecx, strict dword 0xff ; VA=00600302
c3_at 0xf2f2, 5, call near 0x40569c ; VA=00600307
c3_at 0xf2f7, 6, lea edx, [dword ebp - 0x100] ; VA=0060030C
c3_at 0xf2fd, 1, pop eax ; VA=00600312
c3_at 0xf2fe, 5, call near 0x7aa044 ; VA=00600313
c3_at 0xf303, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00600318
c3_at 0xf305, 2, jl short 0x600386 ; VA=0060031A
c3_at 0xf307, 5, call near 0x705944 ; VA=0060031C
c3_at 0xf30c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600321
c3_at 0xf30f, 5, call near 0x710270 ; VA=00600324
c3_at 0xf314, 1, push eax ; VA=00600329
c3_at 0xf315, 6, lea eax, [dword ebp - 0x100] ; VA=0060032A
c3_at 0xf31b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=00600330
c3_at 0xf31d, 5, mov ecx, strict dword 0xff ; VA=00600332
c3_at 0xf322, 5, call near 0x40569c ; VA=00600337
c3_at 0xf327, 6, lea edx, [dword ebp - 0x100] ; VA=0060033C
c3_at 0xf32d, 1, pop eax ; VA=00600342
c3_at 0xf32e, 5, call near 0x7aa198 ; VA=00600343
c3_at 0xf333, 3, mov edx, dword [byte ebp + 0xc] ; VA=00600348
c3_at 0xf336, 3, mov ecx, dword [byte eax + 0x18] ; VA=0060034B
c3_at 0xf339, 2, mov dword [edx], ecx ; VA=0060034E
c3_at 0xf33b, 3, mov edx, dword [byte ebp + 0x10] ; VA=00600350
c3_at 0xf33e, 3, mov ecx, dword [byte eax + 0x1c] ; VA=00600353
c3_at 0xf341, 2, mov dword [edx], ecx ; VA=00600356
c3_at 0xf343, 3, mov edx, dword [byte ebp + 0x14] ; VA=00600358
c3_at 0xf346, 3, mov ecx, dword [byte eax + 0x20] ; VA=0060035B
c3_at 0xf349, 2, mov dword [edx], ecx ; VA=0060035E
c3_at 0xf34b, 3, fld dword [byte eax + 0x18] ; VA=00600360
c3_at 0xf34e, 3, fadd dword [byte eax + 0x24] ; VA=00600363
c3_at 0xf351, 3, mov edx, dword [byte ebp + 0x18] ; VA=00600366
c3_at 0xf354, 2, fstp dword [edx] ; VA=00600369
c3_at 0xf356, 1, wait ; VA=0060036B
c3_at 0xf357, 3, fld dword [byte eax + 0x1c] ; VA=0060036C
c3_at 0xf35a, 3, fadd dword [byte eax + 0x28] ; VA=0060036F
c3_at 0xf35d, 3, mov edx, dword [byte ebp + 0x1c] ; VA=00600372
c3_at 0xf360, 2, fstp dword [edx] ; VA=00600375
c3_at 0xf362, 1, wait ; VA=00600377
c3_at 0xf363, 3, fld dword [byte eax + 0x20] ; VA=00600378
c3_at 0xf366, 3, fadd dword [byte eax + 0x2c] ; VA=0060037B
c3_at 0xf369, 3, mov eax, dword [byte ebp + 0x20] ; VA=0060037E
c3_at 0xf36c, 2, fstp dword [eax] ; VA=00600381
c3_at 0xf36e, 1, wait ; VA=00600383
c3_at 0xf36f, 2, mov bl, strict byte 1 ; VA=00600384
c3_at 0xf371, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=00600386
c3_at 0xf373, 1, pop esi ; VA=00600388
c3_at 0xf374, 1, pop ebx ; VA=00600389
c3_at 0xf375, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0060038A
c3_at 0xf377, 1, pop ebp ; VA=0060038C
c3_at 0xf378, 3, ret 0x1c ; VA=0060038D
c3_at 0xf37b, 1, push ebp ; VA=00600390
c3_at 0xf37c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600391
c3_at 0xf37e, 6, add esp, strict dword 0xffffff00 ; VA=00600393
c3_at 0xf384, 1, push ebx ; VA=00600399
c3_at 0xf385, 5, call near 0x705944 ; VA=0060039A
c3_at 0xf38a, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060039F
c3_at 0xf38d, 5, call near 0x710270 ; VA=006003A2
c3_at 0xf392, 1, push eax ; VA=006003A7
c3_at 0xf393, 6, lea eax, [dword ebp - 0x100] ; VA=006003A8
c3_at 0xf399, 3, mov edx, dword [byte ebp + 8] ; VA=006003AE
c3_at 0xf39c, 5, mov ecx, strict dword 0xff ; VA=006003B1
c3_at 0xf3a1, 5, call near 0x40569c ; VA=006003B6
c3_at 0xf3a6, 6, lea edx, [dword ebp - 0x100] ; VA=006003BB
c3_at 0xf3ac, 1, pop eax ; VA=006003C1
c3_at 0xf3ad, 5, call near 0x7aa044 ; VA=006003C2
c3_at 0xf3b2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006003C7
c3_at 0xf3b4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006003C9
c3_at 0xf3b6, 2, jl short 0x600449 ; VA=006003CB
c3_at 0xf3b8, 5, call near 0x705944 ; VA=006003CD
c3_at 0xf3bd, 3, mov eax, dword [byte eax + 0x4c] ; VA=006003D2
c3_at 0xf3c0, 5, call near 0x710270 ; VA=006003D5
c3_at 0xf3c5, 6, mov eax, dword [dword eax + 0x11c] ; VA=006003DA
c3_at 0xf3cb, 7, cmp byte [dword eax + 0x1cb], strict byte 0 ; VA=006003E0
c3_at 0xf3d2, 2, jne short 0x600449 ; VA=006003E7
c3_at 0xf3d4, 5, call near 0x705944 ; VA=006003E9
c3_at 0xf3d9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006003EE
c3_at 0xf3dc, 5, call near 0x710270 ; VA=006003F1
c3_at 0xf3e1, 6, mov eax, dword [dword eax + 0x11c] ; VA=006003F6
c3_at 0xf3e7, 7, cmp byte [dword eax + 0x1c9], strict byte 0 ; VA=006003FC
c3_at 0xf3ee, 2, jne short 0x600449 ; VA=00600403
c3_at 0xf3f0, 5, call near 0x705944 ; VA=00600405
c3_at 0xf3f5, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060040A
c3_at 0xf3f8, 5, call near 0x710270 ; VA=0060040D
c3_at 0xf3fd, 6, mov eax, dword [dword eax + 0x11c] ; VA=00600412
c3_at 0xf403, 7, cmp byte [dword eax + 0x1ca], strict byte 0 ; VA=00600418
c3_at 0xf40a, 2, jne short 0x600449 ; VA=0060041F
c3_at 0xf40c, 5, call near 0x705944 ; VA=00600421
c3_at 0xf411, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600426
c3_at 0xf414, 5, call near 0x710270 ; VA=00600429
c3_at 0xf419, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=0060042E
c3_at 0xf41b, 5, call near 0x7aa1b8 ; VA=00600430
c3_at 0xf420, 1, push eax ; VA=00600435
c3_at 0xf421, 5, call near 0x705944 ; VA=00600436
c3_at 0xf426, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060043B
c3_at 0xf429, 5, call near 0x710270 ; VA=0060043E
c3_at 0xf42e, 1, pop edx ; VA=00600443
c3_at 0xf42f, 5, call near 0x7aa23c ; VA=00600444
c3_at 0xf434, 1, pop ebx ; VA=00600449
c3_at 0xf435, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0060044A
c3_at 0xf437, 1, pop ebp ; VA=0060044C
c3_at 0xf438, 3, ret 4 ; VA=0060044D
c3_at 0xf43b, 1, push ebp ; VA=00600450
c3_at 0xf43c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600451
c3_at 0xf43e, 6, add esp, strict dword 0xffffff00 ; VA=00600453
c3_at 0xf444, 1, push ebx ; VA=00600459
c3_at 0xf445, 1, push esi ; VA=0060045A
c3_at 0xf446, 5, call near 0x705944 ; VA=0060045B
c3_at 0xf44b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600460
c3_at 0xf44e, 5, call near 0x710270 ; VA=00600463
c3_at 0xf453, 1, push eax ; VA=00600468
c3_at 0xf454, 6, lea eax, [dword ebp - 0x100] ; VA=00600469
c3_at 0xf45a, 3, mov edx, dword [byte ebp + 8] ; VA=0060046F
c3_at 0xf45d, 5, mov ecx, strict dword 0xff ; VA=00600472
c3_at 0xf462, 5, call near 0x40569c ; VA=00600477
c3_at 0xf467, 6, lea edx, [dword ebp - 0x100] ; VA=0060047C
c3_at 0xf46d, 1, pop eax ; VA=00600482
c3_at 0xf46e, 5, call near 0x7aa044 ; VA=00600483
c3_at 0xf473, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=00600488
c3_at 0xf475, 5, call near 0x705944 ; VA=0060048A
c3_at 0xf47a, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060048F
c3_at 0xf47d, 5, call near 0x710270 ; VA=00600492
c3_at 0xf482, 1, push eax ; VA=00600497
c3_at 0xf483, 6, lea eax, [dword ebp - 0x100] ; VA=00600498
c3_at 0xf489, 3, mov edx, dword [byte ebp + 0xc] ; VA=0060049E
c3_at 0xf48c, 5, mov ecx, strict dword 0xff ; VA=006004A1
c3_at 0xf491, 5, call near 0x40569c ; VA=006004A6
c3_at 0xf496, 6, lea edx, [dword ebp - 0x100] ; VA=006004AB
c3_at 0xf49c, 1, pop eax ; VA=006004B1
c3_at 0xf49d, 5, call near 0x7aa044 ; VA=006004B2
c3_at 0xf4a2, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006004B7
c3_at 0xf4a4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006004B9
c3_at 0xf4a6, 2, jl short 0x6004ff ; VA=006004BB
c3_at 0xf4a8, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006004BD
c3_at 0xf4aa, 2, jl short 0x6004ff ; VA=006004BF
c3_at 0xf4ac, 5, call near 0x705944 ; VA=006004C1
c3_at 0xf4b1, 3, mov eax, dword [byte eax + 0x4c] ; VA=006004C6
c3_at 0xf4b4, 5, call near 0x710270 ; VA=006004C9
c3_at 0xf4b9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006004CE
c3_at 0xf4bb, 5, call near 0x7aa1b8 ; VA=006004D0
c3_at 0xf4c0, 1, push eax ; VA=006004D5
c3_at 0xf4c1, 5, call near 0x705944 ; VA=006004D6
c3_at 0xf4c6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006004DB
c3_at 0xf4c9, 5, call near 0x710270 ; VA=006004DE
c3_at 0xf4ce, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006004E3
c3_at 0xf4d0, 5, call near 0x7aa1b8 ; VA=006004E5
c3_at 0xf4d5, 1, push eax ; VA=006004EA
c3_at 0xf4d6, 5, call near 0x705944 ; VA=006004EB
c3_at 0xf4db, 3, mov eax, dword [byte eax + 0x4c] ; VA=006004F0
c3_at 0xf4de, 5, call near 0x710270 ; VA=006004F3
c3_at 0xf4e3, 1, pop edx ; VA=006004F8
c3_at 0xf4e4, 1, pop ecx ; VA=006004F9
c3_at 0xf4e5, 5, call near 0x7aa1cc ; VA=006004FA
c3_at 0xf4ea, 1, pop esi ; VA=006004FF
c3_at 0xf4eb, 1, pop ebx ; VA=00600500
c3_at 0xf4ec, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00600501
c3_at 0xf4ee, 1, pop ebp ; VA=00600503
c3_at 0xf4ef, 3, ret 8 ; VA=00600504
opaque 0xf4f2, 0x1ff907, 0x1
c3_at 0xf4f3, 1, push ebp ; VA=00600508
c3_at 0xf4f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600509
c3_at 0xf4f6, 6, add esp, strict dword 0xfffffefc ; VA=0060050B
c3_at 0xf4fc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00600511
c3_at 0xf4fe, 3, mov dword [byte ebp - 4], eax ; VA=00600513
c3_at 0xf501, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00600516
c3_at 0xf503, 1, push ebp ; VA=00600518
c3_at 0xf504, 5, push strict dword 0x600572 ; VA=00600519
c3_at 0xf509, 3, push dword fs:[eax] ; VA=0060051E
c3_at 0xf50c, 3, mov dword fs:[eax], esp ; VA=00600521
c3_at 0xf50f, 3, lea eax, [byte ebp - 4] ; VA=00600524
c3_at 0xf512, 3, mov edx, dword [byte ebp + 8] ; VA=00600527
c3_at 0xf515, 5, call near 0x405498 ; VA=0060052A
c3_at 0xf51a, 5, call near 0x705944 ; VA=0060052F
c3_at 0xf51f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600534
c3_at 0xf522, 5, call near 0x710270 ; VA=00600537
c3_at 0xf527, 1, push eax ; VA=0060053C
c3_at 0xf528, 6, lea eax, [dword ebp - 0x104] ; VA=0060053D
c3_at 0xf52e, 3, mov edx, dword [byte ebp - 4] ; VA=00600543
c3_at 0xf531, 5, mov ecx, strict dword 0xff ; VA=00600546
c3_at 0xf536, 5, call near 0x40569c ; VA=0060054B
c3_at 0xf53b, 6, lea edx, [dword ebp - 0x104] ; VA=00600550
c3_at 0xf541, 1, pop eax ; VA=00600556
c3_at 0xf542, 5, call near 0x7aa178 ; VA=00600557
c3_at 0xf547, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=0060055C
c3_at 0xf549, 1, pop edx ; VA=0060055E
c3_at 0xf54a, 1, pop ecx ; VA=0060055F
c3_at 0xf54b, 1, pop ecx ; VA=00600560
c3_at 0xf54c, 3, mov dword fs:[eax], edx ; VA=00600561
c3_at 0xf54f, 5, push strict dword 0x600579 ; VA=00600564
c3_at 0xf554, 3, lea eax, [byte ebp - 4] ; VA=00600569
c3_at 0xf557, 5, call near 0x405400 ; VA=0060056C
c3_at 0xf55c, 1, ret ; VA=00600571
opaque 0xf55d, 0x1ff972, 0xe
c3_at 0xf56b, 1, push ebp ; VA=00600580
c3_at 0xf56c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600581
c3_at 0xf56e, 1, push ecx ; VA=00600583
c3_at 0xf56f, 3, mov eax, dword [byte ebp + 8] ; VA=00600584
c3_at 0xf572, 3, mov dword [byte ebp - 4], eax ; VA=00600587
c3_at 0xf575, 3, fld dword [byte ebp - 4] ; VA=0060058A
c3_at 0xf578, 6, fcomp dword [dword 0x6005b4] ; VA=0060058D
c3_at 0xf57e, 2, fnstsw ax ; VA=00600593
c3_at 0xf580, 1, sahf ; VA=00600595
c3_at 0xf581, 2, jbe short 0x6005ae ; VA=00600596
c3_at 0xf583, 5, call near 0x705944 ; VA=00600598
c3_at 0xf588, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060059D
c3_at 0xf58b, 5, call near 0x710270 ; VA=006005A0
c3_at 0xf590, 3, mov edx, dword [byte ebp - 4] ; VA=006005A5
c3_at 0xf593, 6, mov dword [dword eax + 0x114], edx ; VA=006005A8
c3_at 0xf599, 1, pop ecx ; VA=006005AE
c3_at 0xf59a, 1, pop ebp ; VA=006005AF
c3_at 0xf59b, 3, ret 4 ; VA=006005B0
opaque 0xf59e, 0x1ff9b3, 0x5
c3_at 0xf5a3, 1, push ebp ; VA=006005B8
c3_at 0xf5a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006005B9
c3_at 0xf5a6, 5, call near 0x705944 ; VA=006005BB
c3_at 0xf5ab, 3, mov eax, dword [byte eax + 0x4c] ; VA=006005C0
c3_at 0xf5ae, 5, call near 0x710270 ; VA=006005C3
c3_at 0xf5b3, 3, mov dl, byte [byte ebp + 8] ; VA=006005C8
c3_at 0xf5b6, 6, mov byte [dword eax + 0x110], dl ; VA=006005CB
c3_at 0xf5bc, 1, pop ebp ; VA=006005D1
c3_at 0xf5bd, 3, ret 4 ; VA=006005D2
opaque 0xf5c0, 0x1ff9d5, 0x3
c3_at 0xf5c3, 1, push ecx ; VA=006005D8
c3_at 0xf5c4, 5, call near 0x705944 ; VA=006005D9
c3_at 0xf5c9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006005DE
c3_at 0xf5cc, 5, call near 0x710270 ; VA=006005E1
c3_at 0xf5d1, 6, mov eax, dword [dword eax + 0x114] ; VA=006005E6
c3_at 0xf5d7, 3, mov dword [esp], eax ; VA=006005EC
c3_at 0xf5da, 3, fld dword [esp] ; VA=006005EF
c3_at 0xf5dd, 1, pop edx ; VA=006005F2
c3_at 0xf5de, 1, ret ; VA=006005F3
c3_at 0xf5df, 5, call near 0x705944 ; VA=006005F4
c3_at 0xf5e4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006005F9
c3_at 0xf5e7, 5, call near 0x710270 ; VA=006005FC
c3_at 0xf5ec, 6, mov al, byte [dword eax + 0x110] ; VA=00600601
c3_at 0xf5f2, 1, ret ; VA=00600607
c3_at 0xf5f3, 1, push ebp ; VA=00600608
c3_at 0xf5f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600609
c3_at 0xf5f6, 3, add esp, strict byte -0x24 ; VA=0060060B
c3_at 0xf5f9, 1, push esi ; VA=0060060E
c3_at 0xf5fa, 1, push edi ; VA=0060060F
c3_at 0xf5fb, 5, call near 0x705944 ; VA=00600610
c3_at 0xf600, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600615
c3_at 0xf603, 5, call near 0x710280 ; VA=00600618
c3_at 0xf608, 6, lea esi, [dword eax + 0x1f0] ; VA=0060061D
c3_at 0xf60e, 3, lea edi, [byte ebp - 0x24] ; VA=00600623
c3_at 0xf611, 5, mov ecx, strict dword 9 ; VA=00600626
c3_at 0xf616, 2, db 0xf3,0xa5 ; VA=0060062B OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xf618, 3, mov eax, dword [byte ebp + 8] ; VA=0060062D
c3_at 0xf61b, 3, mov dword [byte ebp - 0x24], eax ; VA=00600630
c3_at 0xf61e, 3, mov eax, dword [byte ebp + 0x10] ; VA=00600633
c3_at 0xf621, 3, mov dword [byte ebp - 0x20], eax ; VA=00600636
c3_at 0xf624, 3, mov eax, dword [byte ebp + 0xc] ; VA=00600639
c3_at 0xf627, 3, mov dword [byte ebp - 0x1c], eax ; VA=0060063C
c3_at 0xf62a, 3, mov eax, dword [byte ebp + 0x14] ; VA=0060063F
c3_at 0xf62d, 3, mov dword [byte ebp - 0x18], eax ; VA=00600642
c3_at 0xf630, 5, call near 0x705944 ; VA=00600645
c3_at 0xf635, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060064A
c3_at 0xf638, 5, call near 0x710280 ; VA=0060064D
c3_at 0xf63d, 3, lea edx, [byte ebp - 0x24] ; VA=00600652
c3_at 0xf640, 5, call near 0x7ab648 ; VA=00600655
c3_at 0xf645, 1, pop edi ; VA=0060065A
c3_at 0xf646, 1, pop esi ; VA=0060065B
c3_at 0xf647, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=0060065C
c3_at 0xf649, 1, pop ebp ; VA=0060065E
c3_at 0xf64a, 3, ret 0x10 ; VA=0060065F
opaque 0xf64d, 0x1ffa62, 0x2
c3_at 0xf64f, 1, push ebp ; VA=00600664
c3_at 0xf650, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600665
c3_at 0xf652, 3, add esp, strict byte -0x24 ; VA=00600667
c3_at 0xf655, 1, push esi ; VA=0060066A
c3_at 0xf656, 1, push edi ; VA=0060066B
c3_at 0xf657, 5, call near 0x705944 ; VA=0060066C
c3_at 0xf65c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600671
c3_at 0xf65f, 5, call near 0x710280 ; VA=00600674
c3_at 0xf664, 6, lea esi, [dword eax + 0x1f0] ; VA=00600679
c3_at 0xf66a, 3, lea edi, [byte ebp - 0x24] ; VA=0060067F
c3_at 0xf66d, 5, mov ecx, strict dword 9 ; VA=00600682
c3_at 0xf672, 2, db 0xf3,0xa5 ; VA=00600687 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xf674, 3, mov eax, dword [byte ebp + 8] ; VA=00600689
c3_at 0xf677, 3, mov edx, dword [byte ebp - 0x24] ; VA=0060068C
c3_at 0xf67a, 2, mov dword [eax], edx ; VA=0060068F
c3_at 0xf67c, 3, mov eax, dword [byte ebp + 0x10] ; VA=00600691
c3_at 0xf67f, 3, mov edx, dword [byte ebp - 0x20] ; VA=00600694
c3_at 0xf682, 2, mov dword [eax], edx ; VA=00600697
c3_at 0xf684, 3, mov eax, dword [byte ebp + 0xc] ; VA=00600699
c3_at 0xf687, 3, mov edx, dword [byte ebp - 0x1c] ; VA=0060069C
c3_at 0xf68a, 2, mov dword [eax], edx ; VA=0060069F
c3_at 0xf68c, 3, mov eax, dword [byte ebp + 0x14] ; VA=006006A1
c3_at 0xf68f, 3, mov edx, dword [byte ebp - 0x18] ; VA=006006A4
c3_at 0xf692, 2, mov dword [eax], edx ; VA=006006A7
c3_at 0xf694, 1, pop edi ; VA=006006A9
c3_at 0xf695, 1, pop esi ; VA=006006AA
c3_at 0xf696, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006006AB
c3_at 0xf698, 1, pop ebp ; VA=006006AD
c3_at 0xf699, 3, ret 0x10 ; VA=006006AE
opaque 0xf69c, 0x1ffab1, 0x3
c3_at 0xf69f, 5, call near 0x705944 ; VA=006006B4
c3_at 0xf6a4, 3, mov eax, dword [byte eax + 0x4c] ; VA=006006B9
c3_at 0xf6a7, 5, call near 0x710280 ; VA=006006BC
c3_at 0xf6ac, 6, mov al, byte [dword eax + 0x164] ; VA=006006C1
c3_at 0xf6b2, 1, ret ; VA=006006C7
c3_at 0xf6b3, 1, push ebp ; VA=006006C8
c3_at 0xf6b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006006C9
c3_at 0xf6b6, 3, push dword [byte ebp + 8] ; VA=006006CB
c3_at 0xf6b9, 5, call near 0x705944 ; VA=006006CE
c3_at 0xf6be, 3, mov eax, dword [byte eax + 0x4c] ; VA=006006D3
c3_at 0xf6c1, 5, call near 0x710280 ; VA=006006D6
c3_at 0xf6c6, 5, call near 0x7af1e8 ; VA=006006DB
c3_at 0xf6cb, 1, pop ebp ; VA=006006E0
c3_at 0xf6cc, 3, ret 4 ; VA=006006E1
c3_at 0xf6cf, 1, push ecx ; VA=006006E4
c3_at 0xf6d0, 5, call near 0x705944 ; VA=006006E5
c3_at 0xf6d5, 3, mov eax, dword [byte eax + 0x4c] ; VA=006006EA
c3_at 0xf6d8, 5, call near 0x710280 ; VA=006006ED
c3_at 0xf6dd, 5, call near 0x7af120 ; VA=006006F2
c3_at 0xf6e2, 3, fstp dword [esp] ; VA=006006F7
c3_at 0xf6e5, 1, wait ; VA=006006FA
c3_at 0xf6e6, 3, fld dword [esp] ; VA=006006FB
c3_at 0xf6e9, 1, pop edx ; VA=006006FE
c3_at 0xf6ea, 1, ret ; VA=006006FF
c3_at 0xf6eb, 1, push ebp ; VA=00600700
c3_at 0xf6ec, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600701
c3_at 0xf6ee, 3, push dword [byte ebp + 8] ; VA=00600703
c3_at 0xf6f1, 5, call near 0x705944 ; VA=00600706
c3_at 0xf6f6, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060070B
c3_at 0xf6f9, 5, call near 0x710280 ; VA=0060070E
c3_at 0xf6fe, 5, call near 0x7af154 ; VA=00600713
c3_at 0xf703, 1, pop ebp ; VA=00600718
c3_at 0xf704, 3, ret 4 ; VA=00600719
c3_at 0xf707, 1, push ecx ; VA=0060071C
c3_at 0xf708, 5, call near 0x705944 ; VA=0060071D
c3_at 0xf70d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600722
c3_at 0xf710, 5, call near 0x710280 ; VA=00600725
c3_at 0xf715, 5, call near 0x7af0dc ; VA=0060072A
c3_at 0xf71a, 3, fstp dword [esp] ; VA=0060072F
c3_at 0xf71d, 1, wait ; VA=00600732
c3_at 0xf71e, 3, fld dword [esp] ; VA=00600733
c3_at 0xf721, 1, pop edx ; VA=00600736
c3_at 0xf722, 1, ret ; VA=00600737
c3_at 0xf723, 1, push ecx ; VA=00600738
c3_at 0xf724, 5, call near 0x705944 ; VA=00600739
c3_at 0xf729, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060073E
c3_at 0xf72c, 5, call near 0x710270 ; VA=00600741
c3_at 0xf731, 6, mov eax, dword [dword eax + 0x118] ; VA=00600746
c3_at 0xf737, 3, mov dword [esp], eax ; VA=0060074C
c3_at 0xf73a, 3, fld dword [esp] ; VA=0060074F
c3_at 0xf73d, 1, pop edx ; VA=00600752
c3_at 0xf73e, 1, ret ; VA=00600753
c3_at 0xf73f, 1, push ebp ; VA=00600754
c3_at 0xf740, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600755
c3_at 0xf742, 5, call near 0x705944 ; VA=00600757
c3_at 0xf747, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060075C
c3_at 0xf74a, 5, call near 0x710270 ; VA=0060075F
c3_at 0xf74f, 3, mov edx, dword [byte ebp + 8] ; VA=00600764
c3_at 0xf752, 6, mov dword [dword eax + 0x118], edx ; VA=00600767
c3_at 0xf758, 1, pop ebp ; VA=0060076D
c3_at 0xf759, 3, ret 4 ; VA=0060076E
opaque 0xf75c, 0x1ffb71, 0x3
c3_at 0xf75f, 5, call near 0x705944 ; VA=00600774
c3_at 0xf764, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600779
c3_at 0xf767, 5, call near 0x710280 ; VA=0060077C
c3_at 0xf76c, 6, mov al, byte [dword eax + 0x31c] ; VA=00600781
c3_at 0xf772, 1, ret ; VA=00600787
c3_at 0xf773, 1, push ebp ; VA=00600788
c3_at 0xf774, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600789
c3_at 0xf776, 5, call near 0x705944 ; VA=0060078B
c3_at 0xf77b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600790
c3_at 0xf77e, 5, call near 0x710280 ; VA=00600793
c3_at 0xf783, 3, mov dl, byte [byte ebp + 8] ; VA=00600798
c3_at 0xf786, 5, call near 0x7a93ec ; VA=0060079B
c3_at 0xf78b, 1, pop ebp ; VA=006007A0
c3_at 0xf78c, 3, ret 4 ; VA=006007A1
c3_at 0xf78f, 1, push ecx ; VA=006007A4
c3_at 0xf790, 5, call near 0x705944 ; VA=006007A5
c3_at 0xf795, 3, mov eax, dword [byte eax + 0x4c] ; VA=006007AA
c3_at 0xf798, 5, call near 0x710280 ; VA=006007AD
c3_at 0xf79d, 6, mov eax, dword [dword eax + 0x298] ; VA=006007B2
c3_at 0xf7a3, 3, mov dword [esp], eax ; VA=006007B8
c3_at 0xf7a6, 3, fld dword [esp] ; VA=006007BB
c3_at 0xf7a9, 1, pop edx ; VA=006007BE
c3_at 0xf7aa, 1, ret ; VA=006007BF
c3_at 0xf7ab, 1, push ebp ; VA=006007C0
c3_at 0xf7ac, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006007C1
c3_at 0xf7ae, 5, call near 0x705944 ; VA=006007C3
c3_at 0xf7b3, 3, mov eax, dword [byte eax + 0x4c] ; VA=006007C8
c3_at 0xf7b6, 3, mov eax, dword [byte eax + 0x50] ; VA=006007CB
c3_at 0xf7b9, 3, mov edx, dword [byte ebp + 8] ; VA=006007CE
c3_at 0xf7bc, 5, call near 0x753b38 ; VA=006007D1
c3_at 0xf7c1, 1, pop ebp ; VA=006007D6
c3_at 0xf7c2, 3, ret 4 ; VA=006007D7
opaque 0xf7c5, 0x1ffbda, 0x2
c3_at 0xf7c7, 1, push ebp ; VA=006007DC
c3_at 0xf7c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006007DD
c3_at 0xf7ca, 5, call near 0x705944 ; VA=006007DF
c3_at 0xf7cf, 3, mov eax, dword [byte eax + 0x4c] ; VA=006007E4
c3_at 0xf7d2, 3, mov eax, dword [byte eax + 0x50] ; VA=006007E7
c3_at 0xf7d5, 6, mov edx, dword [dword eax + 0x12c] ; VA=006007EA
c3_at 0xf7db, 3, mov eax, dword [byte ebp + 8] ; VA=006007F0
c3_at 0xf7de, 5, call near 0x405454 ; VA=006007F3
c3_at 0xf7e3, 1, pop ebp ; VA=006007F8
c3_at 0xf7e4, 3, ret 4 ; VA=006007F9
c3_at 0xf7e7, 1, push ebp ; VA=006007FC
c3_at 0xf7e8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006007FD
c3_at 0xf7ea, 6, add esp, strict dword 0xffffff00 ; VA=006007FF
c3_at 0xf7f0, 5, call near 0x705944 ; VA=00600805
c3_at 0xf7f5, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060080A
c3_at 0xf7f8, 5, call near 0x710270 ; VA=0060080D
c3_at 0xf7fd, 1, push eax ; VA=00600812
c3_at 0xf7fe, 6, lea eax, [dword ebp - 0x100] ; VA=00600813
c3_at 0xf804, 3, mov edx, dword [byte ebp + 8] ; VA=00600819
c3_at 0xf807, 5, mov ecx, strict dword 0xff ; VA=0060081C
c3_at 0xf80c, 5, call near 0x40569c ; VA=00600821
c3_at 0xf811, 6, lea edx, [dword ebp - 0x100] ; VA=00600826
c3_at 0xf817, 1, pop eax ; VA=0060082C
c3_at 0xf818, 5, call near 0x7aa044 ; VA=0060082D
c3_at 0xf81d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=00600832
c3_at 0xf81f, 3, setge al ; VA=00600834
c3_at 0xf822, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00600837
c3_at 0xf824, 1, pop ebp ; VA=00600839
c3_at 0xf825, 3, ret 4 ; VA=0060083A
opaque 0xf828, 0x1ffc3d, 0x3
c3_at 0xf82b, 5, call near 0x705944 ; VA=00600840
c3_at 0xf830, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600845
c3_at 0xf833, 5, call near 0x710280 ; VA=00600848
c3_at 0xf838, 6, mov al, byte [dword eax + 0x31f] ; VA=0060084D
c3_at 0xf83e, 1, ret ; VA=00600853
c3_at 0xf83f, 3, add esp, strict byte -0x10 ; VA=00600854
c3_at 0xf842, 5, call near 0x705944 ; VA=00600857
c3_at 0xf847, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060085C
c3_at 0xf84a, 5, call near 0x710280 ; VA=0060085F
c3_at 0xf84f, 3, mov eax, dword [byte eax + 0x44] ; VA=00600864
c3_at 0xf852, 4, lea edx, [byte esp + 4] ; VA=00600867
c3_at 0xf856, 5, call near 0x890d28 ; VA=0060086B
c3_at 0xf85b, 4, lea eax, [byte esp + 4] ; VA=00600870
c3_at 0xf85f, 5, call near 0x4a31fc ; VA=00600874
c3_at 0xf864, 3, fstp dword [esp] ; VA=00600879
c3_at 0xf867, 1, wait ; VA=0060087C
c3_at 0xf868, 3, fld dword [esp] ; VA=0060087D
c3_at 0xf86b, 3, add esp, strict byte 0x10 ; VA=00600880
c3_at 0xf86e, 1, ret ; VA=00600883
c3_at 0xf86f, 5, call near 0x705944 ; VA=00600884
c3_at 0xf874, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600889
c3_at 0xf877, 5, call near 0x710280 ; VA=0060088C
c3_at 0xf87c, 6, mov al, byte [dword eax + 0x34c] ; VA=00600891
c3_at 0xf882, 1, ret ; VA=00600897
c3_at 0xf883, 1, push ebp ; VA=00600898
c3_at 0xf884, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600899
c3_at 0xf886, 5, call near 0x705944 ; VA=0060089B
c3_at 0xf88b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006008A0
c3_at 0xf88e, 5, call near 0x710280 ; VA=006008A3
c3_at 0xf893, 3, mov dl, byte [byte ebp + 8] ; VA=006008A8
c3_at 0xf896, 6, mov byte [dword eax + 0x34c], dl ; VA=006008AB
c3_at 0xf89c, 1, pop ebp ; VA=006008B1
c3_at 0xf89d, 3, ret 4 ; VA=006008B2
opaque 0xf8a0, 0x1ffcb5, 0x3
c3_at 0xf8a3, 1, push ebp ; VA=006008B8
c3_at 0xf8a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006008B9
c3_at 0xf8a6, 5, call near 0x705944 ; VA=006008BB
c3_at 0xf8ab, 3, mov eax, dword [byte eax + 0x4c] ; VA=006008C0
c3_at 0xf8ae, 5, call near 0x710280 ; VA=006008C3
c3_at 0xf8b3, 3, mov dl, byte [byte ebp + 8] ; VA=006008C8
c3_at 0xf8b6, 5, call near 0x7ae9d0 ; VA=006008CB
c3_at 0xf8bb, 1, pop ebp ; VA=006008D0
c3_at 0xf8bc, 3, ret 4 ; VA=006008D1
c3_at 0xf8bf, 1, push ebp ; VA=006008D4
c3_at 0xf8c0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006008D5
c3_at 0xf8c2, 5, call near 0x705944 ; VA=006008D7
c3_at 0xf8c7, 3, mov eax, dword [byte eax + 0x4c] ; VA=006008DC
c3_at 0xf8ca, 5, call near 0x710280 ; VA=006008DF
c3_at 0xf8cf, 3, mov dl, byte [byte ebp + 8] ; VA=006008E4
c3_at 0xf8d2, 5, call near 0x7ae994 ; VA=006008E7
c3_at 0xf8d7, 1, pop ebp ; VA=006008EC
c3_at 0xf8d8, 3, ret 4 ; VA=006008ED
c3_at 0xf8db, 1, push ebp ; VA=006008F0
c3_at 0xf8dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006008F1
c3_at 0xf8de, 6, add esp, strict dword 0xfffffefc ; VA=006008F3
c3_at 0xf8e4, 1, push ebx ; VA=006008F9
c3_at 0xf8e5, 3, mov ebx, dword [byte ebp + 8] ; VA=006008FA
c3_at 0xf8e8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006008FD
c3_at 0xf8ea, 3, mov dword [byte ebp - 4], eax ; VA=006008FF
c3_at 0xf8ed, 5, call near 0x705944 ; VA=00600902
c3_at 0xf8f2, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600907
c3_at 0xf8f5, 5, call near 0x710270 ; VA=0060090A
c3_at 0xf8fa, 1, push eax ; VA=0060090F
c3_at 0xf8fb, 6, lea eax, [dword ebp - 0x104] ; VA=00600910
c3_at 0xf901, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00600916
c3_at 0xf903, 5, mov ecx, strict dword 0xff ; VA=00600918
c3_at 0xf908, 5, call near 0x40569c ; VA=0060091D
c3_at 0xf90d, 6, lea edx, [dword ebp - 0x104] ; VA=00600922
c3_at 0xf913, 1, pop eax ; VA=00600928
c3_at 0xf914, 5, call near 0x7aa044 ; VA=00600929
c3_at 0xf919, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=0060092E
c3_at 0xf91b, 2, jl short 0x600964 ; VA=00600930
c3_at 0xf91d, 5, call near 0x705944 ; VA=00600932
c3_at 0xf922, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600937
c3_at 0xf925, 5, call near 0x710270 ; VA=0060093A
c3_at 0xf92a, 1, push eax ; VA=0060093F
c3_at 0xf92b, 6, lea eax, [dword ebp - 0x104] ; VA=00600940
c3_at 0xf931, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00600946
c3_at 0xf933, 5, mov ecx, strict dword 0xff ; VA=00600948
c3_at 0xf938, 5, call near 0x40569c ; VA=0060094D
c3_at 0xf93d, 6, lea edx, [dword ebp - 0x104] ; VA=00600952
c3_at 0xf943, 1, pop eax ; VA=00600958
c3_at 0xf944, 5, call near 0x7aa198 ; VA=00600959
c3_at 0xf949, 3, mov eax, dword [byte eax + 0x4c] ; VA=0060095E
c3_at 0xf94c, 3, mov dword [byte ebp - 4], eax ; VA=00600961
c3_at 0xf94f, 3, fld dword [byte ebp - 4] ; VA=00600964
c3_at 0xf952, 1, pop ebx ; VA=00600967
c3_at 0xf953, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00600968
c3_at 0xf955, 1, pop ebp ; VA=0060096A
c3_at 0xf956, 3, ret 4 ; VA=0060096B
opaque 0xf959, 0x1ffd6e, 0x2
c3_at 0xf95b, 1, push ebp ; VA=00600970
c3_at 0xf95c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600971
c3_at 0xf95e, 6, add esp, strict dword 0xffffff00 ; VA=00600973
c3_at 0xf964, 1, push ebx ; VA=00600979
c3_at 0xf965, 3, mov ebx, dword [byte ebp + 8] ; VA=0060097A
c3_at 0xf968, 5, call near 0x705944 ; VA=0060097D
c3_at 0xf96d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600982
c3_at 0xf970, 5, call near 0x710270 ; VA=00600985
c3_at 0xf975, 1, push eax ; VA=0060098A
c3_at 0xf976, 6, lea eax, [dword ebp - 0x100] ; VA=0060098B
c3_at 0xf97c, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=00600991
c3_at 0xf97e, 5, mov ecx, strict dword 0xff ; VA=00600993
c3_at 0xf983, 5, call near 0x40569c ; VA=00600998
c3_at 0xf988, 6, lea edx, [dword ebp - 0x100] ; VA=0060099D
c3_at 0xf98e, 1, pop eax ; VA=006009A3
c3_at 0xf98f, 5, call near 0x7aa044 ; VA=006009A4
c3_at 0xf994, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006009A9
c3_at 0xf996, 2, jl short 0x6009df ; VA=006009AB
c3_at 0xf998, 5, call near 0x705944 ; VA=006009AD
c3_at 0xf99d, 3, mov eax, dword [byte eax + 0x4c] ; VA=006009B2
c3_at 0xf9a0, 5, call near 0x710270 ; VA=006009B5
c3_at 0xf9a5, 1, push eax ; VA=006009BA
c3_at 0xf9a6, 6, lea eax, [dword ebp - 0x100] ; VA=006009BB
c3_at 0xf9ac, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006009C1
c3_at 0xf9ae, 5, mov ecx, strict dword 0xff ; VA=006009C3
c3_at 0xf9b3, 5, call near 0x40569c ; VA=006009C8
c3_at 0xf9b8, 6, lea edx, [dword ebp - 0x100] ; VA=006009CD
c3_at 0xf9be, 1, pop eax ; VA=006009D3
c3_at 0xf9bf, 5, call near 0x7aa198 ; VA=006009D4
c3_at 0xf9c4, 3, mov edx, dword [byte ebp + 0xc] ; VA=006009D9
c3_at 0xf9c7, 3, mov dword [byte eax + 0x4c], edx ; VA=006009DC
c3_at 0xf9ca, 1, pop ebx ; VA=006009DF
c3_at 0xf9cb, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006009E0
c3_at 0xf9cd, 1, pop ebp ; VA=006009E2
c3_at 0xf9ce, 3, ret 8 ; VA=006009E3
opaque 0xf9d1, 0x1ffde6, 0x2
c3_at 0xf9d3, 1, push ecx ; VA=006009E8
c3_at 0xf9d4, 5, call near 0x705944 ; VA=006009E9
c3_at 0xf9d9, 3, mov eax, dword [byte eax + 0x4c] ; VA=006009EE
c3_at 0xf9dc, 5, call near 0x710280 ; VA=006009F1
c3_at 0xf9e1, 6, mov eax, dword [dword eax + 0xa4] ; VA=006009F6
c3_at 0xf9e7, 3, mov dword [esp], eax ; VA=006009FC
c3_at 0xf9ea, 3, fld dword [esp] ; VA=006009FF
c3_at 0xf9ed, 1, pop edx ; VA=00600A02
c3_at 0xf9ee, 1, ret ; VA=00600A03
c3_at 0xf9ef, 1, push ebp ; VA=00600A04
c3_at 0xf9f0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600A05
c3_at 0xf9f2, 3, push dword [byte ebp + 8] ; VA=00600A07
c3_at 0xf9f5, 5, call near 0x705944 ; VA=00600A0A
c3_at 0xf9fa, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600A0F
c3_at 0xf9fd, 5, call near 0x710280 ; VA=00600A12
c3_at 0xfa02, 5, call near 0x4ce890 ; VA=00600A17
c3_at 0xfa07, 1, pop ebp ; VA=00600A1C
c3_at 0xfa08, 3, ret 4 ; VA=00600A1D
c3_at 0xfa0b, 5, call near 0x705944 ; VA=00600A20
c3_at 0xfa10, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600A25
c3_at 0xfa13, 5, call near 0x710280 ; VA=00600A28
c3_at 0xfa18, 6, mov al, byte [dword eax + 0x364] ; VA=00600A2D
c3_at 0xfa1e, 1, ret ; VA=00600A33
c3_at 0xfa1f, 1, push ebp ; VA=00600A34
c3_at 0xfa20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600A35
c3_at 0xfa22, 5, call near 0x705944 ; VA=00600A37
c3_at 0xfa27, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600A3C
c3_at 0xfa2a, 5, call near 0x710280 ; VA=00600A3F
c3_at 0xfa2f, 3, mov dl, byte [byte ebp + 8] ; VA=00600A44
c3_at 0xfa32, 6, mov byte [dword eax + 0x364], dl ; VA=00600A47
c3_at 0xfa38, 1, pop ebp ; VA=00600A4D
c3_at 0xfa39, 3, ret 4 ; VA=00600A4E
opaque 0xfa3c, 0x1ffe51, 0x3
c3_at 0xfa3f, 5, call near 0x705944 ; VA=00600A54
c3_at 0xfa44, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600A59
c3_at 0xfa47, 5, call near 0x710280 ; VA=00600A5C
c3_at 0xfa4c, 6, mov al, byte [dword eax + 0x3bc] ; VA=00600A61
c3_at 0xfa52, 1, ret ; VA=00600A67
c3_at 0xfa53, 1, push ebp ; VA=00600A68
c3_at 0xfa54, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600A69
c3_at 0xfa56, 5, call near 0x705944 ; VA=00600A6B
c3_at 0xfa5b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600A70
c3_at 0xfa5e, 5, call near 0x710280 ; VA=00600A73
c3_at 0xfa63, 3, mov dl, byte [byte ebp + 8] ; VA=00600A78
c3_at 0xfa66, 6, mov byte [dword eax + 0x3bc], dl ; VA=00600A7B
c3_at 0xfa6c, 1, pop ebp ; VA=00600A81
c3_at 0xfa6d, 3, ret 4 ; VA=00600A82
opaque 0xfa70, 0x1ffe85, 0x3
c3_at 0xfa73, 1, push ecx ; VA=00600A88
c3_at 0xfa74, 5, call near 0x705944 ; VA=00600A89
c3_at 0xfa79, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600A8E
c3_at 0xfa7c, 5, call near 0x710280 ; VA=00600A91
c3_at 0xfa81, 6, mov eax, dword [dword eax + 0x3c0] ; VA=00600A96
c3_at 0xfa87, 3, mov dword [esp], eax ; VA=00600A9C
c3_at 0xfa8a, 3, fld dword [esp] ; VA=00600A9F
c3_at 0xfa8d, 1, pop edx ; VA=00600AA2
c3_at 0xfa8e, 1, ret ; VA=00600AA3
c3_at 0xfa8f, 1, push ebp ; VA=00600AA4
c3_at 0xfa90, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600AA5
c3_at 0xfa92, 5, call near 0x705944 ; VA=00600AA7
c3_at 0xfa97, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600AAC
c3_at 0xfa9a, 5, call near 0x710280 ; VA=00600AAF
c3_at 0xfa9f, 3, mov edx, dword [byte ebp + 8] ; VA=00600AB4
c3_at 0xfaa2, 6, mov dword [dword eax + 0x3c0], edx ; VA=00600AB7
c3_at 0xfaa8, 1, pop ebp ; VA=00600ABD
c3_at 0xfaa9, 3, ret 4 ; VA=00600ABE
opaque 0xfaac, 0x1ffec1, 0x3
c3_at 0xfaaf, 1, push ecx ; VA=00600AC4
c3_at 0xfab0, 5, call near 0x705944 ; VA=00600AC5
c3_at 0xfab5, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600ACA
c3_at 0xfab8, 5, call near 0x710280 ; VA=00600ACD
c3_at 0xfabd, 6, mov eax, dword [dword eax + 0x3c4] ; VA=00600AD2
c3_at 0xfac3, 3, mov dword [esp], eax ; VA=00600AD8
c3_at 0xfac6, 3, fld dword [esp] ; VA=00600ADB
c3_at 0xfac9, 1, pop edx ; VA=00600ADE
c3_at 0xfaca, 1, ret ; VA=00600ADF
c3_at 0xfacb, 1, push ebp ; VA=00600AE0
c3_at 0xfacc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600AE1
c3_at 0xface, 5, call near 0x705944 ; VA=00600AE3
c3_at 0xfad3, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600AE8
c3_at 0xfad6, 5, call near 0x710280 ; VA=00600AEB
c3_at 0xfadb, 3, mov edx, dword [byte ebp + 8] ; VA=00600AF0
c3_at 0xfade, 6, mov dword [dword eax + 0x3c4], edx ; VA=00600AF3
c3_at 0xfae4, 1, pop ebp ; VA=00600AF9
c3_at 0xfae5, 3, ret 4 ; VA=00600AFA
opaque 0xfae8, 0x1ffefd, 0x3
c3_at 0xfaeb, 1, push ecx ; VA=00600B00
c3_at 0xfaec, 5, call near 0x705944 ; VA=00600B01
c3_at 0xfaf1, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600B06
c3_at 0xfaf4, 5, call near 0x710280 ; VA=00600B09
c3_at 0xfaf9, 6, mov eax, dword [dword eax + 0x3c8] ; VA=00600B0E
c3_at 0xfaff, 3, mov dword [esp], eax ; VA=00600B14
c3_at 0xfb02, 3, fld dword [esp] ; VA=00600B17
c3_at 0xfb05, 1, pop edx ; VA=00600B1A
c3_at 0xfb06, 1, ret ; VA=00600B1B
c3_at 0xfb07, 1, push ebp ; VA=00600B1C
c3_at 0xfb08, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600B1D
c3_at 0xfb0a, 5, call near 0x705944 ; VA=00600B1F
c3_at 0xfb0f, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600B24
c3_at 0xfb12, 5, call near 0x710280 ; VA=00600B27
c3_at 0xfb17, 3, mov edx, dword [byte ebp + 8] ; VA=00600B2C
c3_at 0xfb1a, 6, mov dword [dword eax + 0x3c8], edx ; VA=00600B2F
c3_at 0xfb20, 1, pop ebp ; VA=00600B35
c3_at 0xfb21, 3, ret 4 ; VA=00600B36
opaque 0xfb24, 0x1fff39, 0x3
c3_at 0xfb27, 1, push ecx ; VA=00600B3C
c3_at 0xfb28, 5, call near 0x705944 ; VA=00600B3D
c3_at 0xfb2d, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600B42
c3_at 0xfb30, 5, call near 0x710280 ; VA=00600B45
c3_at 0xfb35, 6, mov eax, dword [dword eax + 0x3cc] ; VA=00600B4A
c3_at 0xfb3b, 3, mov dword [esp], eax ; VA=00600B50
c3_at 0xfb3e, 3, fld dword [esp] ; VA=00600B53
c3_at 0xfb41, 1, pop edx ; VA=00600B56
c3_at 0xfb42, 1, ret ; VA=00600B57
c3_at 0xfb43, 1, push ebp ; VA=00600B58
c3_at 0xfb44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600B59
c3_at 0xfb46, 5, call near 0x705944 ; VA=00600B5B
c3_at 0xfb4b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600B60
c3_at 0xfb4e, 5, call near 0x710280 ; VA=00600B63
c3_at 0xfb53, 3, mov edx, dword [byte ebp + 8] ; VA=00600B68
c3_at 0xfb56, 6, mov dword [dword eax + 0x3cc], edx ; VA=00600B6B
c3_at 0xfb5c, 1, pop ebp ; VA=00600B71
c3_at 0xfb5d, 3, ret 4 ; VA=00600B72
opaque 0xfb60, 0x1fff75, 0x3
c3_at 0xfb63, 1, push ecx ; VA=00600B78
c3_at 0xfb64, 5, call near 0x705944 ; VA=00600B79
c3_at 0xfb69, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600B7E
c3_at 0xfb6c, 5, call near 0x710280 ; VA=00600B81
c3_at 0xfb71, 6, mov eax, dword [dword eax + 0x3d0] ; VA=00600B86
c3_at 0xfb77, 3, mov dword [esp], eax ; VA=00600B8C
c3_at 0xfb7a, 3, fld dword [esp] ; VA=00600B8F
c3_at 0xfb7d, 1, pop edx ; VA=00600B92
c3_at 0xfb7e, 1, ret ; VA=00600B93
c3_at 0xfb7f, 1, push ebp ; VA=00600B94
c3_at 0xfb80, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600B95
c3_at 0xfb82, 5, call near 0x705944 ; VA=00600B97
c3_at 0xfb87, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600B9C
c3_at 0xfb8a, 5, call near 0x710280 ; VA=00600B9F
c3_at 0xfb8f, 3, mov edx, dword [byte ebp + 8] ; VA=00600BA4
c3_at 0xfb92, 6, mov dword [dword eax + 0x3d0], edx ; VA=00600BA7
c3_at 0xfb98, 1, pop ebp ; VA=00600BAD
c3_at 0xfb99, 3, ret 4 ; VA=00600BAE
opaque 0xfb9c, 0x1fffb1, 0x3
c3_at 0xfb9f, 1, push ebp ; VA=00600BB4
c3_at 0xfba0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600BB5
c3_at 0xfba2, 3, add esp, strict byte -0x24 ; VA=00600BB7
c3_at 0xfba5, 1, push esi ; VA=00600BBA
c3_at 0xfba6, 1, push edi ; VA=00600BBB
c3_at 0xfba7, 5, call near 0x705944 ; VA=00600BBC
c3_at 0xfbac, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600BC1
c3_at 0xfbaf, 5, call near 0x710280 ; VA=00600BC4
c3_at 0xfbb4, 6, lea esi, [dword eax + 0x1f0] ; VA=00600BC9
c3_at 0xfbba, 3, lea edi, [byte ebp - 0x24] ; VA=00600BCF
c3_at 0xfbbd, 5, mov ecx, strict dword 9 ; VA=00600BD2
c3_at 0xfbc2, 2, db 0xf3,0xa5 ; VA=00600BD7 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xfbc4, 3, mov eax, dword [byte ebp + 8] ; VA=00600BD9
c3_at 0xfbc7, 3, mov dword [byte ebp - 0x24], eax ; VA=00600BDC
c3_at 0xfbca, 3, mov eax, dword [byte ebp + 0xc] ; VA=00600BDF
c3_at 0xfbcd, 3, mov dword [byte ebp - 0x20], eax ; VA=00600BE2
c3_at 0xfbd0, 3, mov eax, dword [byte ebp + 0x10] ; VA=00600BE5
c3_at 0xfbd3, 3, mov dword [byte ebp - 0x1c], eax ; VA=00600BE8
c3_at 0xfbd6, 3, mov eax, dword [byte ebp + 0x14] ; VA=00600BEB
c3_at 0xfbd9, 3, mov dword [byte ebp - 0x18], eax ; VA=00600BEE
c3_at 0xfbdc, 3, mov eax, dword [byte ebp + 0x18] ; VA=00600BF1
c3_at 0xfbdf, 3, mov dword [byte ebp - 0x14], eax ; VA=00600BF4
c3_at 0xfbe2, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00600BF7
c3_at 0xfbe5, 3, mov dword [byte ebp - 0x10], eax ; VA=00600BFA
c3_at 0xfbe8, 3, mov eax, dword [byte ebp + 0x20] ; VA=00600BFD
c3_at 0xfbeb, 3, mov dword [byte ebp - 0xc], eax ; VA=00600C00
c3_at 0xfbee, 3, mov eax, dword [byte ebp + 0x24] ; VA=00600C03
c3_at 0xfbf1, 3, mov dword [byte ebp - 8], eax ; VA=00600C06
c3_at 0xfbf4, 3, mov eax, dword [byte ebp + 0x28] ; VA=00600C09
c3_at 0xfbf7, 3, mov dword [byte ebp - 4], eax ; VA=00600C0C
c3_at 0xfbfa, 5, call near 0x705944 ; VA=00600C0F
c3_at 0xfbff, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600C14
c3_at 0xfc02, 5, call near 0x710280 ; VA=00600C17
c3_at 0xfc07, 3, lea edx, [byte ebp - 0x24] ; VA=00600C1C
c3_at 0xfc0a, 5, call near 0x7ab648 ; VA=00600C1F
c3_at 0xfc0f, 1, pop edi ; VA=00600C24
c3_at 0xfc10, 1, pop esi ; VA=00600C25
c3_at 0xfc11, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00600C26
c3_at 0xfc13, 1, pop ebp ; VA=00600C28
c3_at 0xfc14, 3, ret 0x24 ; VA=00600C29
c3_at 0xfc17, 1, push ebp ; VA=00600C2C
c3_at 0xfc18, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600C2D
c3_at 0xfc1a, 3, add esp, strict byte -0x24 ; VA=00600C2F
c3_at 0xfc1d, 1, push esi ; VA=00600C32
c3_at 0xfc1e, 1, push edi ; VA=00600C33
c3_at 0xfc1f, 5, call near 0x705944 ; VA=00600C34
c3_at 0xfc24, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600C39
c3_at 0xfc27, 5, call near 0x710280 ; VA=00600C3C
c3_at 0xfc2c, 6, lea esi, [dword eax + 0x1f0] ; VA=00600C41
c3_at 0xfc32, 3, lea edi, [byte ebp - 0x24] ; VA=00600C47
c3_at 0xfc35, 5, mov ecx, strict dword 9 ; VA=00600C4A
c3_at 0xfc3a, 2, db 0xf3,0xa5 ; VA=00600C4F OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xfc3c, 3, mov eax, dword [byte ebp + 8] ; VA=00600C51
c3_at 0xfc3f, 3, mov edx, dword [byte ebp - 0x24] ; VA=00600C54
c3_at 0xfc42, 2, mov dword [eax], edx ; VA=00600C57
c3_at 0xfc44, 3, mov eax, dword [byte ebp + 0xc] ; VA=00600C59
c3_at 0xfc47, 3, mov edx, dword [byte ebp - 0x20] ; VA=00600C5C
c3_at 0xfc4a, 2, mov dword [eax], edx ; VA=00600C5F
c3_at 0xfc4c, 3, mov eax, dword [byte ebp + 0x10] ; VA=00600C61
c3_at 0xfc4f, 3, mov edx, dword [byte ebp - 0x1c] ; VA=00600C64
c3_at 0xfc52, 2, mov dword [eax], edx ; VA=00600C67
c3_at 0xfc54, 3, mov eax, dword [byte ebp + 0x14] ; VA=00600C69
c3_at 0xfc57, 3, mov edx, dword [byte ebp - 0x18] ; VA=00600C6C
c3_at 0xfc5a, 2, mov dword [eax], edx ; VA=00600C6F
c3_at 0xfc5c, 3, mov eax, dword [byte ebp + 0x18] ; VA=00600C71
c3_at 0xfc5f, 3, mov edx, dword [byte ebp - 0x14] ; VA=00600C74
c3_at 0xfc62, 2, mov dword [eax], edx ; VA=00600C77
c3_at 0xfc64, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00600C79
c3_at 0xfc67, 3, mov edx, dword [byte ebp - 0x10] ; VA=00600C7C
c3_at 0xfc6a, 2, mov dword [eax], edx ; VA=00600C7F
c3_at 0xfc6c, 3, mov eax, dword [byte ebp + 0x20] ; VA=00600C81
c3_at 0xfc6f, 3, mov edx, dword [byte ebp - 0xc] ; VA=00600C84
c3_at 0xfc72, 2, mov dword [eax], edx ; VA=00600C87
c3_at 0xfc74, 3, mov eax, dword [byte ebp + 0x24] ; VA=00600C89
c3_at 0xfc77, 3, mov edx, dword [byte ebp - 8] ; VA=00600C8C
c3_at 0xfc7a, 2, mov dword [eax], edx ; VA=00600C8F
c3_at 0xfc7c, 3, mov eax, dword [byte ebp + 0x28] ; VA=00600C91
c3_at 0xfc7f, 3, mov edx, dword [byte ebp - 4] ; VA=00600C94
c3_at 0xfc82, 2, mov dword [eax], edx ; VA=00600C97
c3_at 0xfc84, 1, pop edi ; VA=00600C99
c3_at 0xfc85, 1, pop esi ; VA=00600C9A
c3_at 0xfc86, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00600C9B
c3_at 0xfc88, 1, pop ebp ; VA=00600C9D
c3_at 0xfc89, 3, ret 0x24 ; VA=00600C9E
opaque 0xfc8c, 0x2000a1, 0x3
c3_at 0xfc8f, 1, push ebp ; VA=00600CA4
c3_at 0xfc90, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600CA5
c3_at 0xfc92, 3, add esp, strict byte -0x20 ; VA=00600CA7
c3_at 0xfc95, 1, push esi ; VA=00600CAA
c3_at 0xfc96, 1, push edi ; VA=00600CAB
c3_at 0xfc97, 5, call near 0x705944 ; VA=00600CAC
c3_at 0xfc9c, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600CB1
c3_at 0xfc9f, 5, call near 0x710280 ; VA=00600CB4
c3_at 0xfca4, 6, lea esi, [dword eax + 0x24c] ; VA=00600CB9
c3_at 0xfcaa, 3, lea edi, [byte ebp - 0x20] ; VA=00600CBF
c3_at 0xfcad, 5, mov ecx, strict dword 8 ; VA=00600CC2
c3_at 0xfcb2, 2, db 0xf3,0xa5 ; VA=00600CC7 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xfcb4, 3, mov eax, dword [byte ebp + 8] ; VA=00600CC9
c3_at 0xfcb7, 3, mov dword [byte ebp - 0x20], eax ; VA=00600CCC
c3_at 0xfcba, 3, mov eax, dword [byte ebp + 0xc] ; VA=00600CCF
c3_at 0xfcbd, 3, mov dword [byte ebp - 0x1c], eax ; VA=00600CD2
c3_at 0xfcc0, 3, mov eax, dword [byte ebp + 0x10] ; VA=00600CD5
c3_at 0xfcc3, 3, mov dword [byte ebp - 0x18], eax ; VA=00600CD8
c3_at 0xfcc6, 3, mov eax, dword [byte ebp + 0x14] ; VA=00600CDB
c3_at 0xfcc9, 3, mov dword [byte ebp - 0x14], eax ; VA=00600CDE
c3_at 0xfccc, 3, mov eax, dword [byte ebp + 0x18] ; VA=00600CE1
c3_at 0xfccf, 3, mov dword [byte ebp - 0x10], eax ; VA=00600CE4
c3_at 0xfcd2, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00600CE7
c3_at 0xfcd5, 3, mov dword [byte ebp - 0xc], eax ; VA=00600CEA
c3_at 0xfcd8, 3, mov eax, dword [byte ebp + 0x20] ; VA=00600CED
c3_at 0xfcdb, 3, mov dword [byte ebp - 8], eax ; VA=00600CF0
c3_at 0xfcde, 3, mov eax, dword [byte ebp + 0x24] ; VA=00600CF3
c3_at 0xfce1, 3, mov dword [byte ebp - 4], eax ; VA=00600CF6
c3_at 0xfce4, 5, call near 0x705944 ; VA=00600CF9
c3_at 0xfce9, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600CFE
c3_at 0xfcec, 5, call near 0x710280 ; VA=00600D01
c3_at 0xfcf1, 6, lea edi, [dword eax + 0x24c] ; VA=00600D06
c3_at 0xfcf7, 3, lea esi, [byte ebp - 0x20] ; VA=00600D0C
c3_at 0xfcfa, 5, mov ecx, strict dword 8 ; VA=00600D0F
c3_at 0xfcff, 2, db 0xf3,0xa5 ; VA=00600D14 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xfd01, 1, pop edi ; VA=00600D16
c3_at 0xfd02, 1, pop esi ; VA=00600D17
c3_at 0xfd03, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00600D18
c3_at 0xfd05, 1, pop ebp ; VA=00600D1A
c3_at 0xfd06, 3, ret 0x20 ; VA=00600D1B
opaque 0xfd09, 0x20011e, 0x2
c3_at 0xfd0b, 1, push ebp ; VA=00600D20
c3_at 0xfd0c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600D21
c3_at 0xfd0e, 3, add esp, strict byte -0x20 ; VA=00600D23
c3_at 0xfd11, 1, push esi ; VA=00600D26
c3_at 0xfd12, 1, push edi ; VA=00600D27
c3_at 0xfd13, 5, call near 0x705944 ; VA=00600D28
c3_at 0xfd18, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600D2D
c3_at 0xfd1b, 5, call near 0x710280 ; VA=00600D30
c3_at 0xfd20, 6, lea esi, [dword eax + 0x24c] ; VA=00600D35
c3_at 0xfd26, 3, lea edi, [byte ebp - 0x20] ; VA=00600D3B
c3_at 0xfd29, 5, mov ecx, strict dword 8 ; VA=00600D3E
c3_at 0xfd2e, 2, db 0xf3,0xa5 ; VA=00600D43 OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xfd30, 3, mov eax, dword [byte ebp + 8] ; VA=00600D45
c3_at 0xfd33, 3, mov edx, dword [byte ebp - 0x20] ; VA=00600D48
c3_at 0xfd36, 2, mov dword [eax], edx ; VA=00600D4B
c3_at 0xfd38, 3, mov eax, dword [byte ebp + 0xc] ; VA=00600D4D
c3_at 0xfd3b, 3, mov edx, dword [byte ebp - 0x1c] ; VA=00600D50
c3_at 0xfd3e, 2, mov dword [eax], edx ; VA=00600D53
c3_at 0xfd40, 3, mov eax, dword [byte ebp + 0x10] ; VA=00600D55
c3_at 0xfd43, 3, mov edx, dword [byte ebp - 0x18] ; VA=00600D58
c3_at 0xfd46, 2, mov dword [eax], edx ; VA=00600D5B
c3_at 0xfd48, 3, mov eax, dword [byte ebp + 0x14] ; VA=00600D5D
c3_at 0xfd4b, 3, mov edx, dword [byte ebp - 0x14] ; VA=00600D60
c3_at 0xfd4e, 2, mov dword [eax], edx ; VA=00600D63
c3_at 0xfd50, 3, mov eax, dword [byte ebp + 0x18] ; VA=00600D65
c3_at 0xfd53, 3, mov edx, dword [byte ebp - 0x10] ; VA=00600D68
c3_at 0xfd56, 2, mov dword [eax], edx ; VA=00600D6B
c3_at 0xfd58, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00600D6D
c3_at 0xfd5b, 3, mov edx, dword [byte ebp - 0xc] ; VA=00600D70
c3_at 0xfd5e, 2, mov dword [eax], edx ; VA=00600D73
c3_at 0xfd60, 3, mov eax, dword [byte ebp + 0x20] ; VA=00600D75
c3_at 0xfd63, 3, mov edx, dword [byte ebp - 8] ; VA=00600D78
c3_at 0xfd66, 2, mov dword [eax], edx ; VA=00600D7B
c3_at 0xfd68, 3, mov eax, dword [byte ebp + 0x24] ; VA=00600D7D
c3_at 0xfd6b, 3, mov edx, dword [byte ebp - 4] ; VA=00600D80
c3_at 0xfd6e, 2, mov dword [eax], edx ; VA=00600D83
c3_at 0xfd70, 1, pop edi ; VA=00600D85
c3_at 0xfd71, 1, pop esi ; VA=00600D86
c3_at 0xfd72, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00600D87
c3_at 0xfd74, 1, pop ebp ; VA=00600D89
c3_at 0xfd75, 3, ret 0x20 ; VA=00600D8A
opaque 0xfd78, 0x20018d, 0x3
c3_at 0xfd7b, 1, push ebp ; VA=00600D90
c3_at 0xfd7c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600D91
c3_at 0xfd7e, 5, call near 0x705944 ; VA=00600D93
c3_at 0xfd83, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600D98
c3_at 0xfd86, 5, call near 0x710280 ; VA=00600D9B
c3_at 0xfd8b, 3, mov edx, dword [byte ebp + 8] ; VA=00600DA0
c3_at 0xfd8e, 6, mov dword [dword eax + 0x350], edx ; VA=00600DA3
c3_at 0xfd94, 5, call near 0x705944 ; VA=00600DA9
c3_at 0xfd99, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600DAE
c3_at 0xfd9c, 5, call near 0x710280 ; VA=00600DB1
c3_at 0xfda1, 3, mov edx, dword [byte ebp + 0xc] ; VA=00600DB6
c3_at 0xfda4, 6, mov dword [dword eax + 0x354], edx ; VA=00600DB9
c3_at 0xfdaa, 5, call near 0x705944 ; VA=00600DBF
c3_at 0xfdaf, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600DC4
c3_at 0xfdb2, 5, call near 0x710280 ; VA=00600DC7
c3_at 0xfdb7, 3, mov edx, dword [byte ebp + 0x10] ; VA=00600DCC
c3_at 0xfdba, 6, mov dword [dword eax + 0x360], edx ; VA=00600DCF
c3_at 0xfdc0, 1, pop ebp ; VA=00600DD5
c3_at 0xfdc1, 3, ret 0xc ; VA=00600DD6
opaque 0xfdc4, 0x2001d9, 0x3
c3_at 0xfdc7, 1, push ebp ; VA=00600DDC
c3_at 0xfdc8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600DDD
c3_at 0xfdca, 5, call near 0x705944 ; VA=00600DDF
c3_at 0xfdcf, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600DE4
c3_at 0xfdd2, 5, call near 0x710280 ; VA=00600DE7
c3_at 0xfdd7, 6, mov eax, dword [dword eax + 0x350] ; VA=00600DEC
c3_at 0xfddd, 3, mov edx, dword [byte ebp + 8] ; VA=00600DF2
c3_at 0xfde0, 2, mov dword [edx], eax ; VA=00600DF5
c3_at 0xfde2, 5, call near 0x705944 ; VA=00600DF7
c3_at 0xfde7, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600DFC
c3_at 0xfdea, 5, call near 0x710280 ; VA=00600DFF
c3_at 0xfdef, 6, mov eax, dword [dword eax + 0x354] ; VA=00600E04
c3_at 0xfdf5, 3, mov edx, dword [byte ebp + 0xc] ; VA=00600E0A
c3_at 0xfdf8, 2, mov dword [edx], eax ; VA=00600E0D
c3_at 0xfdfa, 5, call near 0x705944 ; VA=00600E0F
c3_at 0xfdff, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600E14
c3_at 0xfe02, 5, call near 0x710280 ; VA=00600E17
c3_at 0xfe07, 6, mov eax, dword [dword eax + 0x360] ; VA=00600E1C
c3_at 0xfe0d, 3, mov edx, dword [byte ebp + 0x10] ; VA=00600E22
c3_at 0xfe10, 2, mov dword [edx], eax ; VA=00600E25
c3_at 0xfe12, 1, pop ebp ; VA=00600E27
c3_at 0xfe13, 3, ret 0xc ; VA=00600E28
opaque 0xfe16, 0x20022b, 0x1
c3_at 0xfe17, 1, push ebp ; VA=00600E2C
c3_at 0xfe18, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600E2D
c3_at 0xfe1a, 3, push dword [byte ebp + 8] ; VA=00600E2F
c3_at 0xfe1d, 5, call near 0x705944 ; VA=00600E32
c3_at 0xfe22, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600E37
c3_at 0xfe25, 5, call near 0x710280 ; VA=00600E3A
c3_at 0xfe2a, 5, call near 0x4ce9f4 ; VA=00600E3F
c3_at 0xfe2f, 3, push dword [byte ebp + 0xc] ; VA=00600E44
c3_at 0xfe32, 5, call near 0x705944 ; VA=00600E47
c3_at 0xfe37, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600E4C
c3_at 0xfe3a, 5, call near 0x710280 ; VA=00600E4F
c3_at 0xfe3f, 5, call near 0x4cea30 ; VA=00600E54
c3_at 0xfe44, 1, pop ebp ; VA=00600E59
c3_at 0xfe45, 3, ret 8 ; VA=00600E5A
opaque 0xfe48, 0x20025d, 0x3
c3_at 0xfe4b, 1, push ebp ; VA=00600E60
c3_at 0xfe4c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600E61
c3_at 0xfe4e, 5, call near 0x705944 ; VA=00600E63
c3_at 0xfe53, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600E68
c3_at 0xfe56, 5, call near 0x710280 ; VA=00600E6B
c3_at 0xfe5b, 6, mov eax, dword [dword eax + 0xcc] ; VA=00600E70
c3_at 0xfe61, 3, mov edx, dword [byte ebp + 8] ; VA=00600E76
c3_at 0xfe64, 2, mov dword [edx], eax ; VA=00600E79
c3_at 0xfe66, 5, call near 0x705944 ; VA=00600E7B
c3_at 0xfe6b, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600E80
c3_at 0xfe6e, 5, call near 0x710280 ; VA=00600E83
c3_at 0xfe73, 6, mov eax, dword [dword eax + 0xd0] ; VA=00600E88
c3_at 0xfe79, 3, mov edx, dword [byte ebp + 0xc] ; VA=00600E8E
c3_at 0xfe7c, 2, mov dword [edx], eax ; VA=00600E91
c3_at 0xfe7e, 1, pop ebp ; VA=00600E93
c3_at 0xfe7f, 3, ret 8 ; VA=00600E94
opaque 0xfe82, 0x200297, 0x1
c3_at 0xfe83, 1, push ebp ; VA=00600E98
c3_at 0xfe84, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600E99
c3_at 0xfe86, 3, add esp, strict byte -0x30 ; VA=00600E9B
c3_at 0xfe89, 1, push ebx ; VA=00600E9E
c3_at 0xfe8a, 1, push esi ; VA=00600E9F
c3_at 0xfe8b, 1, push edi ; VA=00600EA0
c3_at 0xfe8c, 3, lea ebx, [byte ebp - 0x30] ; VA=00600EA1
c3_at 0xfe8f, 5, call near 0x705944 ; VA=00600EA4
c3_at 0xfe94, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600EA9
c3_at 0xfe97, 5, call near 0x710238 ; VA=00600EAC
c3_at 0xfe9c, 6, lea esi, [dword eax + 0xe8] ; VA=00600EB1
c3_at 0xfea2, 2, c3rr 0x8b, edi, ebx ; mov edi, ebx ; VA=00600EB7
c3_at 0xfea4, 5, mov ecx, strict dword 0xc ; VA=00600EB9
c3_at 0xfea9, 2, db 0xf3,0xa5 ; VA=00600EBE OPAQUE-INSTRUCTION: NASM rejects encoding: invalid combination of opcode and operands
c3_at 0xfeab, 3, mov eax, dword [byte ebp + 8] ; VA=00600EC0
c3_at 0xfeae, 2, mov edx, dword [ebx] ; VA=00600EC3
c3_at 0xfeb0, 2, mov dword [eax], edx ; VA=00600EC5
c3_at 0xfeb2, 3, mov eax, dword [byte ebp + 0xc] ; VA=00600EC7
c3_at 0xfeb5, 3, mov edx, dword [byte ebx + 4] ; VA=00600ECA
c3_at 0xfeb8, 2, mov dword [eax], edx ; VA=00600ECD
c3_at 0xfeba, 3, mov eax, dword [byte ebp + 0x10] ; VA=00600ECF
c3_at 0xfebd, 3, mov edx, dword [byte ebx + 8] ; VA=00600ED2
c3_at 0xfec0, 2, mov dword [eax], edx ; VA=00600ED5
c3_at 0xfec2, 3, mov eax, dword [byte ebp + 0x14] ; VA=00600ED7
c3_at 0xfec5, 3, mov edx, dword [byte ebx + 0xc] ; VA=00600EDA
c3_at 0xfec8, 2, mov dword [eax], edx ; VA=00600EDD
c3_at 0xfeca, 3, mov eax, dword [byte ebp + 0x18] ; VA=00600EDF
c3_at 0xfecd, 3, mov edx, dword [byte ebx + 0x10] ; VA=00600EE2
c3_at 0xfed0, 2, mov dword [eax], edx ; VA=00600EE5
c3_at 0xfed2, 3, mov eax, dword [byte ebp + 0x1c] ; VA=00600EE7
c3_at 0xfed5, 3, mov edx, dword [byte ebx + 0x14] ; VA=00600EEA
c3_at 0xfed8, 2, mov dword [eax], edx ; VA=00600EED
c3_at 0xfeda, 3, mov eax, dword [byte ebp + 0x20] ; VA=00600EEF
c3_at 0xfedd, 3, mov edx, dword [byte ebx + 0x18] ; VA=00600EF2
c3_at 0xfee0, 2, mov dword [eax], edx ; VA=00600EF5
c3_at 0xfee2, 3, mov eax, dword [byte ebp + 0x24] ; VA=00600EF7
c3_at 0xfee5, 3, mov edx, dword [byte ebx + 0x1c] ; VA=00600EFA
c3_at 0xfee8, 2, mov dword [eax], edx ; VA=00600EFD
c3_at 0xfeea, 3, mov eax, dword [byte ebp + 0x28] ; VA=00600EFF
c3_at 0xfeed, 3, mov edx, dword [byte ebx + 0x20] ; VA=00600F02
c3_at 0xfef0, 2, mov dword [eax], edx ; VA=00600F05
c3_at 0xfef2, 3, mov eax, dword [byte ebp + 0x2c] ; VA=00600F07
c3_at 0xfef5, 3, mov edx, dword [byte ebx + 0x24] ; VA=00600F0A
c3_at 0xfef8, 2, mov dword [eax], edx ; VA=00600F0D
c3_at 0xfefa, 3, mov eax, dword [byte ebp + 0x30] ; VA=00600F0F
c3_at 0xfefd, 3, mov edx, dword [byte ebx + 0x28] ; VA=00600F12
c3_at 0xff00, 2, mov dword [eax], edx ; VA=00600F15
c3_at 0xff02, 3, mov eax, dword [byte ebp + 0x34] ; VA=00600F17
c3_at 0xff05, 3, mov edx, dword [byte ebx + 0x2c] ; VA=00600F1A
c3_at 0xff08, 2, mov dword [eax], edx ; VA=00600F1D
c3_at 0xff0a, 1, pop edi ; VA=00600F1F
c3_at 0xff0b, 1, pop esi ; VA=00600F20
c3_at 0xff0c, 1, pop ebx ; VA=00600F21
c3_at 0xff0d, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=00600F22
c3_at 0xff0f, 1, pop ebp ; VA=00600F24
c3_at 0xff10, 3, ret 0x30 ; VA=00600F25
c3_at 0xff13, 1, push ebp ; VA=00600F28
c3_at 0xff14, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600F29
c3_at 0xff16, 1, push ecx ; VA=00600F2B
c3_at 0xff17, 3, fld dword [byte ebp + 8] ; VA=00600F2C
c3_at 0xff1a, 6, fcomp dword [dword 0x600f80] ; VA=00600F2F
c3_at 0xff20, 2, fnstsw ax ; VA=00600F35
c3_at 0xff22, 1, sahf ; VA=00600F37
c3_at 0xff23, 2, jne short 0x600f41 ; VA=00600F38
c3_at 0xff25, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=00600F3A
c3_at 0xff27, 3, mov dword [byte ebp - 4], eax ; VA=00600F3C
c3_at 0xff2a, 2, jmp short 0x600f76 ; VA=00600F3F
c3_at 0xff2c, 3, fld dword [byte ebp + 0xc] ; VA=00600F41
c3_at 0xff2f, 6, fmul dword [dword 0x600f84] ; VA=00600F44
c3_at 0xff35, 3, add esp, strict byte -0xc ; VA=00600F4A
c3_at 0xff38, 3, db 0xdb,0x3c,0x24 ; VA=00600F4D OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xff3b, 1, wait ; VA=00600F50
c3_at 0xff3c, 3, fld dword [byte ebp + 8] ; VA=00600F51
c3_at 0xff3f, 3, add esp, strict byte -0xc ; VA=00600F54
c3_at 0xff42, 3, db 0xdb,0x3c,0x24 ; VA=00600F57 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xff45, 1, wait ; VA=00600F5A
c3_at 0xff46, 5, call near 0x4a6828 ; VA=00600F5B
c3_at 0xff4b, 6, fmul dword [dword 0x600f88] ; VA=00600F60
c3_at 0xff51, 3, add esp, strict byte -0xc ; VA=00600F66
c3_at 0xff54, 3, db 0xdb,0x3c,0x24 ; VA=00600F69 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xff57, 1, wait ; VA=00600F6C
c3_at 0xff58, 5, call near 0x4a64f4 ; VA=00600F6D
c3_at 0xff5d, 3, fstp dword [byte ebp - 4] ; VA=00600F72
c3_at 0xff60, 1, wait ; VA=00600F75
c3_at 0xff61, 3, fld dword [byte ebp - 4] ; VA=00600F76
c3_at 0xff64, 1, pop ecx ; VA=00600F79
c3_at 0xff65, 1, pop ebp ; VA=00600F7A
c3_at 0xff66, 3, ret 8 ; VA=00600F7B
opaque 0xff69, 0x20037e, 0xe
c3_at 0xff77, 1, push ebp ; VA=00600F8C
c3_at 0xff78, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=00600F8D
c3_at 0xff7a, 1, push ecx ; VA=00600F8F
c3_at 0xff7b, 3, fld dword [byte ebp + 8] ; VA=00600F90
c3_at 0xff7e, 6, fdiv dword [dword 0x600fc8] ; VA=00600F93
c3_at 0xff84, 3, add esp, strict byte -0xc ; VA=00600F99
c3_at 0xff87, 3, db 0xdb,0x3c,0x24 ; VA=00600F9C OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xff8a, 1, wait ; VA=00600F9F
c3_at 0xff8b, 5, call near 0x4a64b8 ; VA=00600FA0
c3_at 0xff90, 3, add esp, strict byte -0xc ; VA=00600FA5
c3_at 0xff93, 3, db 0xdb,0x3c,0x24 ; VA=00600FA8 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xff96, 1, wait ; VA=00600FAB
c3_at 0xff97, 5, call near 0x4a6914 ; VA=00600FAC
c3_at 0xff9c, 6, fmul dword [dword 0x600fc8] ; VA=00600FB1
c3_at 0xffa2, 3, fdivr dword [byte ebp + 0xc] ; VA=00600FB7
c3_at 0xffa5, 3, fstp dword [byte ebp - 4] ; VA=00600FBA
c3_at 0xffa8, 1, wait ; VA=00600FBD
c3_at 0xffa9, 3, fld dword [byte ebp - 4] ; VA=00600FBE
c3_at 0xffac, 1, pop ecx ; VA=00600FC1
c3_at 0xffad, 1, pop ebp ; VA=00600FC2
c3_at 0xffae, 3, ret 8 ; VA=00600FC3
opaque 0xffb1, 0x2003c6, 0x6
c3_at 0xffb7, 5, call near 0x705944 ; VA=00600FCC
c3_at 0xffbc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600FD1
c3_at 0xffbf, 5, call near 0x710280 ; VA=00600FD4
c3_at 0xffc4, 1, ret ; VA=00600FD9
opaque 0xffc5, 0x2003da, 0x2
c3_at 0xffc7, 5, call near 0x705944 ; VA=00600FDC
c3_at 0xffcc, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600FE1
c3_at 0xffcf, 5, call near 0x710280 ; VA=00600FE4
c3_at 0xffd4, 6, mov eax, dword [dword eax + 0xb4] ; VA=00600FE9
c3_at 0xffda, 1, ret ; VA=00600FEF
c3_at 0xffdb, 1, push ecx ; VA=00600FF0
c3_at 0xffdc, 5, call near 0x705944 ; VA=00600FF1
c3_at 0xffe1, 3, mov eax, dword [byte eax + 0x4c] ; VA=00600FF6
c3_at 0xffe4, 3, mov eax, dword [byte eax + 0x68] ; VA=00600FF9
c3_at 0xffe7, 6, mov eax, dword [dword eax + 0x10c] ; VA=00600FFC
c3_at 0xffed, 3, mov dword [esp], eax ; VA=00601002
c3_at 0xfff0, 3, fld dword [esp] ; VA=00601005
c3_at 0xfff3, 1, pop edx ; VA=00601008
c3_at 0xfff4, 1, ret ; VA=00601009
opaque 0xfff5, 0x20040a, 0x2
c3_at 0xfff7, 1, push ebp ; VA=0060100C
c3_at 0xfff8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=0060100D
c3_at 0xfffa, 3, push dword [byte ebp + 8] ; VA=0060100F
c3_at 0xfffd, 5, call near 0x705944 ; VA=00601012
