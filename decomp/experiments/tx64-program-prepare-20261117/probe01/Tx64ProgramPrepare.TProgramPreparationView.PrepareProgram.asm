00412300 55                   push ebp
00412301 8bec                 mov ebp, esp
00412303 83c4b4               add esp, -0x4c
00412306 53                   push ebx
00412307 56                   push esi
00412308 57                   push edi
00412309 8bf2                 mov esi, edx
0041230B 8bf8                 mov edi, eax
0041230D 8d5db7               lea ebx, [ebp - 0x49]
00412310 c645ff00             mov byte ptr [ebp - 1], 0
00412314 8b4710               mov eax, dword ptr [edi + 0x10]
00412317 8b158c214100         mov edx, dword ptr [0x41218c]
0041231D e8ae0cffff           call 0x402fd0
00412322 84c0                 test al, al
00412324 7509                 jne 0x41232f
00412326 c645ff01             mov byte ptr [ebp - 1], 1
0041232A e988020000           jmp 0x4125b7
0041232F 8b4710               mov eax, dword ptr [edi + 0x10]
00412332 8b158c214100         mov edx, dword ptr [0x41218c]
00412338 e8b70cffff           call 0x402ff4
0041233D 8945f4               mov dword ptr [ebp - 0xc], eax
00412340 8b55f4               mov edx, dword ptr [ebp - 0xc]
00412343 8bc6                 mov eax, esi
00412345 e83e030000           call 0x412688
0041234A 837f0800             cmp dword ptr [edi + 8], 0
0041234E 740e                 je 0x41235e
00412350 6b470839             imul eax, dword ptr [edi + 8], 0x39
00412354 8b5704               mov edx, dword ptr [edi + 4]
00412357 807c02ff01           cmp byte ptr [edx + eax - 1], 1
0041235C 7414                 je 0x412372
0041235E 33c9                 xor ecx, ecx
00412360 8b55f4               mov edx, dword ptr [ebp - 0xc]
00412363 8bc7                 mov eax, edi
00412365 e8d2030000           call 0x41273c
0041236A 84c0                 test al, al
0041236C 0f8445020000         je 0x4125b7
00412372 803d8c48410000       cmp byte ptr [0x41488c], 0
00412379 7418                 je 0x412393
0041237B 6a00                 push 0
0041237D 6a00                 push 0
0041237F b101                 mov cl, 1
00412381 8b55f4               mov edx, dword ptr [ebp - 0xc]
00412384 8bc6                 mov eax, esi
00412386 e875030000           call 0x412700
0041238B 84c0                 test al, al
0041238D 0f8424020000         je 0x4125b7
00412393 8bc3                 mov eax, ebx
00412395 e8aefcffff           call 0x412048
0041239A b201                 mov dl, 1
0041239C 8bc3                 mov eax, ebx
0041239E e8c9fcffff           call 0x41206c
004123A3 c6430103             mov byte ptr [ebx + 1], 3
004123A7 c6430201             mov byte ptr [ebx + 2], 1
004123AB c6430305             mov byte ptr [ebx + 3], 5
004123AF 8d4319               lea eax, [ebx + 0x19]
004123B2 50                   push eax
004123B3 e894020000           call 0x41264c
004123B8 8bcb                 mov ecx, ebx
004123BA bacc254100           mov edx, 0x4125cc
004123BF e848020000           call 0x41260c
004123C4 894334               mov dword ptr [ebx + 0x34], eax
004123C7 8bd3                 mov edx, ebx
004123C9 8bc6                 mov eax, esi
004123CB e8f4020000           call 0x4126c4
004123D0 84c0                 test al, al
004123D2 0f84df010000         je 0x4125b7
004123D8 b201                 mov dl, 1
004123DA 8d4319               lea eax, [ebx + 0x19]
004123DD e88afcffff           call 0x41206c
004123E2 c6431a03             mov byte ptr [ebx + 0x1a], 3
004123E6 c6431b01             mov byte ptr [ebx + 0x1b], 1
004123EA c6431c04             mov byte ptr [ebx + 0x1c], 4
004123EE 8d4319               lea eax, [ebx + 0x19]
004123F1 50                   push eax
004123F2 e855020000           call 0x41264c
004123F7 8bcb                 mov ecx, ebx
004123F9 badc254100           mov edx, 0x4125dc
004123FE e809020000           call 0x41260c
00412403 894334               mov dword ptr [ebx + 0x34], eax
00412406 8bd3                 mov edx, ebx
00412408 8bc6                 mov eax, esi
0041240A e8b5020000           call 0x4126c4
0041240F 84c0                 test al, al
00412411 0f84a0010000         je 0x4125b7
00412417 56                   push esi
00412418 57                   push edi
00412419 8d7319               lea esi, [ebx + 0x19]
0041241C 8bfb                 mov edi, ebx
0041241E b906000000           mov ecx, 6
00412423 f3a5                 rep movsd dword ptr es:[edi], dword ptr [esi]
00412425 a4                   movsb byte ptr es:[edi], byte ptr [esi]
00412426 5f                   pop edi
00412427 5e                   pop esi
00412428 b203                 mov dl, 3
0041242A 8d4319               lea eax, [ebx + 0x19]
0041242D e83afcffff           call 0x41206c
00412432 c6431a03             mov byte ptr [ebx + 0x1a], 3
00412436 8b45f4               mov eax, dword ptr [ebp - 0xc]
00412439 89432d               mov dword ptr [ebx + 0x2d], eax
0041243C c6433108             mov byte ptr [ebx + 0x31], 8
00412440 8d4319               lea eax, [ebx + 0x19]
00412443 50                   push eax
00412444 e803020000           call 0x41264c
00412449 8bcb                 mov ecx, ebx
0041244B baec254100           mov edx, 0x4125ec
00412450 e8b7010000           call 0x41260c
00412455 894334               mov dword ptr [ebx + 0x34], eax
00412458 8bd3                 mov edx, ebx
0041245A 8bc6                 mov eax, esi
0041245C e863020000           call 0x4126c4
00412461 84c0                 test al, al
00412463 0f844e010000         je 0x4125b7
00412469 8b4708               mov eax, dword ptr [edi + 8]
0041246C 48                   dec eax
0041246D 85c0                 test eax, eax
0041246F 0f8c3e010000         jl 0x4125b3
00412475 40                   inc eax
00412476 8945f0               mov dword ptr [ebp - 0x10], eax
00412479 c745f800000000       mov dword ptr [ebp - 8], 0
00412480 6b45f839             imul eax, dword ptr [ebp - 8], 0x39
00412484 8b5704               mov edx, dword ptr [edi + 4]
00412487 807c023801           cmp byte ptr [edx + eax + 0x38], 1
0041248C 0f8501010000         jne 0x412593
00412492 803d8d48410000       cmp byte ptr [0x41488d], 0
00412499 7418                 je 0x4124b3
0041249B 6a00                 push 0
0041249D 6a00                 push 0
0041249F b101                 mov cl, 1
004124A1 8b55f4               mov edx, dword ptr [ebp - 0xc]
004124A4 8bc6                 mov eax, esi
004124A6 e855020000           call 0x412700
004124AB 84c0                 test al, al
004124AD 0f8404010000         je 0x4125b7
004124B3 8bc3                 mov eax, ebx
004124B5 e88efbffff           call 0x412048
004124BA b201                 mov dl, 1
004124BC 8bc3                 mov eax, ebx
004124BE e8a9fbffff           call 0x41206c
004124C3 c6430103             mov byte ptr [ebx + 1], 3
004124C7 c6430201             mov byte ptr [ebx + 2], 1
004124CB c6430304             mov byte ptr [ebx + 3], 4
004124CF b201                 mov dl, 1
004124D1 8d4319               lea eax, [ebx + 0x19]
004124D4 e893fbffff           call 0x41206c
004124D9 c6431a03             mov byte ptr [ebx + 0x1a], 3
004124DD c6431b01             mov byte ptr [ebx + 0x1b], 1
004124E1 c6431c05             mov byte ptr [ebx + 0x1c], 5
004124E5 8d4319               lea eax, [ebx + 0x19]
004124E8 50                   push eax
004124E9 e85e010000           call 0x41264c
004124EE 8bcb                 mov ecx, ebx
004124F0 badc254100           mov edx, 0x4125dc
004124F5 e812010000           call 0x41260c
004124FA 894334               mov dword ptr [ebx + 0x34], eax
004124FD 8bd3                 mov edx, ebx
004124FF 8bc6                 mov eax, esi
00412501 e8be010000           call 0x4126c4
00412506 84c0                 test al, al
00412508 0f84a9000000         je 0x4125b7
0041250E 56                   push esi
0041250F 57                   push edi
00412510 8d7319               lea esi, [ebx + 0x19]
00412513 8bfb                 mov edi, ebx
00412515 b906000000           mov ecx, 6
0041251A f3a5                 rep movsd dword ptr es:[edi], dword ptr [esi]
0041251C a4                   movsb byte ptr es:[edi], byte ptr [esi]
0041251D 5f                   pop edi
0041251E 5e                   pop esi
0041251F 33d2                 xor edx, edx
00412521 8d4319               lea eax, [ebx + 0x19]
00412524 e843fbffff           call 0x41206c
00412529 8d4319               lea eax, [ebx + 0x19]
0041252C 50                   push eax
0041252D e81a010000           call 0x41264c
00412532 8bcb                 mov ecx, ebx
00412534 bafc254100           mov edx, 0x4125fc
00412539 e8ce000000           call 0x41260c
0041253E 894334               mov dword ptr [ebx + 0x34], eax
00412541 8bd3                 mov edx, ebx
00412543 8bc6                 mov eax, esi
00412545 e87a010000           call 0x4126c4
0041254A 84c0                 test al, al
0041254C 7469                 je 0x4125b7
0041254E 8bc3                 mov eax, ebx
00412550 e8f3faffff           call 0x412048
00412555 b203                 mov dl, 3
00412557 8bc3                 mov eax, ebx
00412559 e80efbffff           call 0x41206c
0041255E c6430102             mov byte ptr [ebx + 1], 2
00412562 8b45f4               mov eax, dword ptr [ebp - 0xc]
00412565 894314               mov dword ptr [ebx + 0x14], eax
00412568 c6431809             mov byte ptr [ebx + 0x18], 9
0041256C 8d4319               lea eax, [ebx + 0x19]
0041256F 50                   push eax
00412570 e8d7000000           call 0x41264c
00412575 8bcb                 mov ecx, ebx
00412577 ba08264100           mov edx, 0x412608
0041257C e88b000000           call 0x41260c
00412581 894334               mov dword ptr [ebx + 0x34], eax
00412584 8bd3                 mov edx, ebx
00412586 8bc6                 mov eax, esi
00412588 e837010000           call 0x4126c4
0041258D 84c0                 test al, al
0041258F 7426                 je 0x4125b7
00412591 eb14                 jmp 0x4125a7
00412593 6b45f839             imul eax, dword ptr [ebp - 8], 0x39
00412597 8b5704               mov edx, dword ptr [edi + 4]
0041259A 03d0                 add edx, eax
0041259C 8bc6                 mov eax, esi
0041259E e821010000           call 0x4126c4
004125A3 84c0                 test al, al
004125A5 7410                 je 0x4125b7
004125A7 ff45f8               inc dword ptr [ebp - 8]
004125AA ff4df0               dec dword ptr [ebp - 0x10]
004125AD 0f85cdfeffff         jne 0x412480
004125B3 c645ff01             mov byte ptr [ebp - 1], 1
004125B7 8a45ff               mov al, byte ptr [ebp - 1]
004125BA 5f                   pop edi
004125BB 5e                   pop esi
004125BC 5b                   pop ebx
004125BD 8be5                 mov esp, ebp
004125BF 5d                   pop ebp
004125C0 c3                   ret 