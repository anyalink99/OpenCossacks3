# Vtable-call frequency map

Сгенерировано `tooling/DetectVtableCalls.py`. **Не редактировать**. Для каждого offset'а из паттерна `(**(code **)(*X + 0xNN))(...)` показано сколько раз он встречается в `decompiled/*.c` (включая анонимные). Высокочастотные слоты, которых ещё нет в `findings/vtables.md` — кандидаты на следующую именование (по сути это виртуальные методы базовых классов, и мы не можем понять что они значат пока не назовём их per-class).

- **Files scanned:** 513
- **Distinct offsets:** 88
- **Total vtable calls:** 5660

## Top offsets

| Offset | Occurrences | Sample call |
|---|---:|---|
| `vmt[+0xc]` | 1533 | `decompiled/base.c:141` — `(**(code **)(*list + 0xc))(list,key);` |
| `vmt[+0x10]` | 1177 | `decompiled/user.c:106` — `(**(code **)(*piVar1 + 0x10))(piVar1,iVar5);` |
| `vmt[+0x30]` | 450 | `decompiled/_anonymous/0041.c:13149` — `(**(code **)(*local_c + 0x30))(local_c,param_1,0xc);` |
| `vmt[+0x14]` | 227 | `decompiled/count.c:308` — `iVar6 = (**(code **)(*piVar5 + 0x14))();` |
| `vmt[+0x38]` | 187 | `decompiled/behaviour.c:873` — `(**(code **)(*piVar1 + 0x38))(piVar1,name,value);` |
| `vmt[+0x18]` | 162 | `decompiled/base.c:136` — `cVar1 = (**(code **)(*piVar7 + 0x18))(piVar7,puVar4);` |
| `vmt[+0x34]` | 150 | `decompiled/_anonymous/0041.c:12884` — `uVar5 = (**(code **)(*local_1c + 0x34))(local_1c,&local_2c,local_8);` |
| `vmt[+0x20]` | 136 | `decompiled/state/machine.c:1243` — `(**(code **)(*piVar6 + 0x20))();` |
| `vmt[+0x48]` | 78 | `decompiled/behaviour.c:1073` — `(**(code **)(*piVar1 + 0x48))(piVar1,name,*piVar1,w,z,y,x);` |
| `vmt[+0x1c]` | 76 | `decompiled/state/machine.c:1296` — `(**(code **)(*piVar6 + 0x1c))();` |
| `vmt[+0xa0]` | 75 | `decompiled/_anonymous/0048.c:11988` — `(**(code **)(*param_1 + 0xa0))();` |
| `vmt[+0x6c]` | 74 | `decompiled/behaviour.c:711` — `(**(code **)(*piVar2 + 0x6c))(piVar2,*(undefined4 *)(puVar1 + 0x74));` |
| `vmt[+0x40]` | 70 | `decompiled/behaviour.c:893` — `(**(code **)(*piVar1 + 0x40))(piVar1,name,*piVar1,value);` |
| `vmt[+0x4c]` | 64 | `decompiled/behaviour.c:853` — `(**(code **)(*piVar1 + 0x4c))(piVar1,name,*piVar1,z,y,x);` |
| `vmt[+0x44]` | 63 | `decompiled/behaviour.c:1049` — `(**(code **)(*piVar1 + 0x44))(piVar1,name,value);` |
| `vmt[+0x2c]` | 60 | `decompiled/_anonymous/0041.c:11656` — `(**(code **)(*local_1c + 0x2c))(local_1c,local_8,local_c);` |
| `vmt[+0xbc]` | 59 | `decompiled/_anonymous/004f.c:4884` — `iVar2 = (**(code **)(*param_2 + 0xbc))();` |
| `vmt[+0x7c]` | 54 | `decompiled/_anonymous/0044.c:1312` — `(**(code **)(*param_1 + 0x7c))();` |
| `vmt[+0x24]` | 52 | `decompiled/_anonymous/0041.c:6699` — `(**(code **)(*local_c + 0x24))(local_c,param_1);` |
| `vmt[+0x3c]` | 49 | `decompiled/behaviour.c:932` — `(**(code **)(*piVar1 + 0x3c))(piVar1,name,value);` |
| `vmt[+0x50]` | 48 | `decompiled/behaviour.c:444` — `uVar1 = (**(code **)(*piVar2 + 0x50))(piVar2,name);` |
| `vmt[+0x54]` | 48 | `decompiled/behaviour.c:661` — `iVar2 = (**(code **)(*piVar1 + 0x54))(piVar1,name);` |
| `vmt[+0x68]` | 46 | `decompiled/base.c:90` — `(**(code **)(*list + 0x68))(list,*(undefined4 *)(puVar4 + 0x74));` |
| `vmt[+0x28]` | 44 | `decompiled/_anonymous/0041.c:7000` — `(**(code **)(*local_10 + 0x28))(local_10,param_1,param_2,0);` |
| `vmt[+0x84]` | 39 | `decompiled/_anonymous/0042.c:7135` — `(**(code **)(*param_1 + 0x84))();` |
| `vmt[-0x10]` | 36 | `decompiled/_anonymous/0044.c:4071` — `(**(code **)(*param_1 + -0x10))(param_1,param_2);` |
| `vmt[+0x88]` | 35 | `decompiled/_anonymous/0042.c:7121` — `(**(code **)(*param_1 + 0x88))(param_1,local_14,param_2,param_3);` |
| `vmt[+0xd0]` | 34 | `decompiled/_anonymous/0045.c:944` — `local_10 = (**(code **)(*param_1 + 0xd0))(param_1,WVar3);` |
| `vmt[+0xcc]` | 34 | `decompiled/_anonymous/0046.c:2086` — `local_c = (**(code **)(*param_1 + 0xcc))();` |
| `vmt[+0xe8]` | 34 | `decompiled/_anonymous/0046.c:3058` — `(cVar2 = (**(code **)(*piVar3 + 0xe8))(piVar3,local_8), puVar1 = puStack_20,` |
| `vmt[+0x58]` | 29 | `decompiled/behaviour.c:616` — `fVar2 = (float)(**(code **)(*piVar1 + 0x58))(piVar1,name);` |
| `vmt[+0xd4]` | 24 | `decompiled/lib.c:1127` — `(**(code **)(*piVar2 + 0xd4))(piVar2,filename);` |
| `vmt[+0xa8]` | 23 | `decompiled/_anonymous/004c.c:6444` — `(**(code **)(*param_1 + 0xa8))();` |
| `vmt[+0xa4]` | 22 | `decompiled/decal.c:374` — `(**(code **)(*piVar2 + 0xa4))(piVar2,piVar2[0x11]);` |
| `vmt[+0x78]` | 21 | `decompiled/gui/group.c:106` — `(**(code **)(*obj + 0x78))();` |
| `vmt[+0x80]` | 21 | `decompiled/_anonymous/0042.c:7139` — `(**(code **)(*param_1 + 0x80))();` |
| `vmt[+0x90]` | 20 | `decompiled/_anonymous/0042.c:7378` — `(**(code **)(*param_1 + 0x90))();` |
| `vmt[+0x8c]` | 19 | `decompiled/_anonymous/0042.c:7111` — `cVar1 = (**(code **)(*param_1 + 0x8c))(param_1,param_2,&local_14);` |
| `vmt[+0x98]` | 19 | `decompiled/_anonymous/0045.c:6559` — `(**(code **)(*param_1 + 0x98))();` |
| `vmt[+0x70]` | 17 | `decompiled/base.c:92` — `(**(code **)(*list + 0x70))();` |

## Full distribution

| Offset | Occurrences |
|---|---:|
| `vmt[+0xc]` | 1533 |
| `vmt[+0x10]` | 1177 |
| `vmt[+0x30]` | 450 |
| `vmt[+0x14]` | 227 |
| `vmt[+0x38]` | 187 |
| `vmt[+0x18]` | 162 |
| `vmt[+0x34]` | 150 |
| `vmt[+0x20]` | 136 |
| `vmt[+0x48]` | 78 |
| `vmt[+0x1c]` | 76 |
| `vmt[+0xa0]` | 75 |
| `vmt[+0x6c]` | 74 |
| `vmt[+0x40]` | 70 |
| `vmt[+0x4c]` | 64 |
| `vmt[+0x44]` | 63 |
| `vmt[+0x2c]` | 60 |
| `vmt[+0xbc]` | 59 |
| `vmt[+0x7c]` | 54 |
| `vmt[+0x24]` | 52 |
| `vmt[+0x3c]` | 49 |
| `vmt[+0x50]` | 48 |
| `vmt[+0x54]` | 48 |
| `vmt[+0x68]` | 46 |
| `vmt[+0x28]` | 44 |
| `vmt[+0x84]` | 39 |
| `vmt[-0x10]` | 36 |
| `vmt[+0x88]` | 35 |
| `vmt[+0xd0]` | 34 |
| `vmt[+0xcc]` | 34 |
| `vmt[+0xe8]` | 34 |
| `vmt[+0x58]` | 29 |
| `vmt[+0xd4]` | 24 |
| `vmt[+0xa8]` | 23 |
| `vmt[+0xa4]` | 22 |
| `vmt[+0x78]` | 21 |
| `vmt[+0x80]` | 21 |
| `vmt[+0x90]` | 20 |
| `vmt[+0x8c]` | 19 |
| `vmt[+0x98]` | 19 |
| `vmt[+0x70]` | 17 |
| `vmt[+0xb0]` | 15 |
| `vmt[+0x9c]` | 15 |
| `vmt[+0xec]` | 14 |
| `vmt[+0xc4]` | 13 |
| `vmt[+0xb4]` | 12 |
| `vmt[+0x5c]` | 11 |
| `vmt[+0x170]` | 11 |
| `vmt[+0xd8]` | 9 |
| `vmt[+0xf8]` | 9 |
| `vmt[+0x74]` | 9 |
| `vmt[+0x60]` | 8 |
| `vmt[+0x94]` | 8 |
| `vmt[+0xf0]` | 8 |
| `vmt[+0x110]` | 7 |
| `vmt[+0x158]` | 6 |
| `vmt[+0xdc]` | 6 |
| `vmt[+0x124]` | 5 |
| `vmt[+0x138]` | 5 |
| `vmt[+0x13c]` | 5 |
| `vmt[+0x140]` | 5 |
| `vmt[+0xe4]` | 5 |
| `vmt[+0xf4]` | 5 |
| `vmt[-0x14]` | 4 |
| `vmt[+0x128]` | 4 |
| `vmt[+0xfc]` | 4 |
| `vmt[+0x114]` | 4 |
| `vmt[+0xac]` | 4 |
| `vmt[+0xb8]` | 4 |
| `vmt[+0x168]` | 4 |
| `vmt[+0xe0]` | 3 |
| `vmt[+0x11c]` | 3 |
| `vmt[+0x150]` | 2 |
| `vmt[+0x144]` | 2 |
| `vmt[+0x104]` | 2 |
| `vmt[+0xc0]` | 2 |
| `vmt[+0x16c]` | 2 |
| `vmt[+0x120]` | 2 |
| `vmt[+0x15c]` | 2 |
| `vmt[+0x154]` | 2 |
| `vmt[-0x18]` | 2 |
| `vmt[+0x118]` | 1 |
| `vmt[+0x100]` | 1 |
| `vmt[+0x10c]` | 1 |
| `vmt[+0x160]` | 1 |
| `vmt[+0x164]` | 1 |
| `vmt[+0x14c]` | 1 |
| `vmt[+0x108]` | 1 |
| `vmt[-0x1c]` | 1 |