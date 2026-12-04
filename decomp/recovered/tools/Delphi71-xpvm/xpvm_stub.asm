; Deterministic address-space shim for the official Delphi 7.1 DCC32.EXE (7.0.8.1), toolchain profile delphi71-xpvm.
; Built into DCC32.EXE by tools/delphi71_xpvm.py: assembled with the repository NASM (-f bin) into the new
; section .w13 at RVA 0xC9000; the import thunks of LocalAlloc, LocalFree, LocalReAlloc and VirtualAlloc jump
; to the labels la, lf, lr and va below. Only the placement of DCC32's own memory changes:
;   (1) LocalAlloc/LocalReAlloc blocks of at least THR bytes are taken from VirtualAlloc instead of the
;       process heap (no random heap offset); a 32-byte header with MAGIC marks them for LocalFree/LocalReAlloc;
;   (2) every VirtualAlloc(NULL, ...) of DCC32 takes the lowest free 64 KB step from 0x10000000 upwards
;       (bottom-up first fit, the Windows XP placement), a range no system allocation of the process uses.
; Smaller LocalAlloc blocks, all other API calls and the whole compiler are unchanged.
; Origin: wave-13 measurement source xpvm_stub2_71.asm (sha256 2f696d8b...); only these comments differ,
; the assembled code is identical (manifest.json: shim.code_sha256).
bits 32
org 0x4C9000                 ; image base 0x400000 + RVA of section .w13
THR      equ 0x7EFF0         ; size threshold of (1)
MAGIC    equ 0x58334457      ; header tag of shim blocks
IAT_LA   equ 0x4B429C        ; IAT slot kernel32!LocalAlloc
IAT_LF   equ 0x4B42A0        ; IAT slot kernel32!LocalFree
IAT_LR   equ 0x4B42A4        ; IAT slot kernel32!LocalReAlloc
IAT_VA   equ 0x4B42F0        ; IAT slot kernel32!VirtualAlloc
VF_THUNK equ 0x4962C0        ; DCC32's unchanged VirtualFree import thunk

la:                          ; LocalAlloc(flags, size)
    mov eax, [esp+8]
    cmp eax, THR
    jb .orig
    push esi
    mov esi, eax
    push 4                   ; PAGE_READWRITE
    push 0x3000              ; MEM_COMMIT | MEM_RESERVE
    lea eax, [esi+0x20]
    push eax
    push 0
    call va
    test eax, eax
    jz .r
    mov dword [eax], MAGIC
    mov [eax+4], esi         ; requested size
    add eax, 0x20
.r: pop esi
    ret 8
.orig:
    jmp dword [IAT_LA]
isours:                      ; ZF=1 iff eax is a block of (1)
    test eax, eax
    jz .no
    cmp ax, 0x20
    jne .no2
    cmp dword [eax-0x20], MAGIC
    ret
.no: test esp, esp
.no2:
    ret
lf:                          ; LocalFree(mem)
    mov eax, [esp+4]
    call isours
    jnz .orig
    sub eax, 0x20
    push 0x8000              ; MEM_RELEASE
    push 0
    push eax
    call VF_THUNK
    xor eax, eax
    ret 4
.orig:
    jmp dword [IAT_LF]
lr:                          ; LocalReAlloc(mem, size, flags)
    mov eax, [esp+4]
    call isours
    jz .move
    mov ecx, [esp+8]
    cmp ecx, THR
    jae .move
    jmp dword [IAT_LR]
.move:                       ; new block through la, copy min(old, new) bytes, free the old block
    push ebx
    push esi
    push edi
    mov ebx, [esp+16]
    push dword [esp+20]
    push 0
    call la
    test eax, eax
    jz .done
    mov edi, eax
    mov eax, ebx
    call isours
    jnz .heapold
    mov ecx, [ebx-0x20+4]
    jmp .have
.heapold:
    mov ecx, [ebx+8]
    add ecx, 16
.have:
    cmp ecx, [esp+20]
    jbe .c
    mov ecx, [esp+20]
.c: push edi
    mov esi, ebx
    cld
    rep movsb
    push ebx
    call lf
    pop eax
.done:
    pop edi
    pop esi
    pop ebx
    ret 12
va:                          ; VirtualAlloc(addr, size, type, prot)
    cmp dword [esp+4], 0
    jne .orig
    push ebx
    mov ebx, 0x10000000
.loop:
    push dword [esp+20]      ; prot
    mov eax, [esp+20]        ; type
    or eax, 0x2000           ; MEM_RESERVE
    push eax
    push dword [esp+20]      ; size
    push ebx
    call dword [IAT_VA]
    test eax, eax
    jnz .done
    add ebx, 0x10000
    cmp ebx, 0x70000000
    jb .loop
    xor eax, eax
.done:
    pop ebx
    ret 16
.orig:
    jmp dword [IAT_VA]
