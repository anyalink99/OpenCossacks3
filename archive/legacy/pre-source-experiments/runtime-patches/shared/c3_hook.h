// c3_hook.h - simple 5-byte JMP hook for cossacks.exe functions.
//
// Used when a mod needs to hook a specific native function. If a mod only
// runs Pascal snippets via EvaluateCodeThread, no hook is needed (see
// c3_eval.h).
//
// Limitation: works ONLY for functions whose first 5 bytes of prologue do
// NOT contain relative instructions (jmp/call rel32, jcc rel8). Otherwise,
// copying the prologue into the trampoline leaves relative offsets pointing
// to the wrong address. For prologues with relative calls, a length
// disassembler (LDE) and fixup are required (see MinHook:
// https://github.com/TsudaKageyu/minhook).
//
// Most Delphi functions begin with `55 8b ec` (push ebp; mov ebp, esp)
// often followed by `53 56 57` (push ebx/esi/edi) or `83 c4 fc/f8`
// (sub esp, N). If the first >=5 bytes are those, hooking is safe.
//
// Usage:
//   typedef int (__stdcall *FooFn)(int, char*);
//   static FooFn g_orig = nullptr;
//   static int __stdcall hook_foo(int a, char *b) { ... g_orig(a, b); ... }
//   c3::install_jmp_hook((void*)0x006eabd4, (void*)&hook_foo, (void**)&g_orig);

#pragma once

#include <windows.h>
#include <stdint.h>
#include <string.h>
#include "c3_log.h"

namespace c3 {

// Returns true if the first `size` bytes of the prologue are safe to copy
// (contain no relative call/jmp/jcc). Heuristic: reject bytes 0xE8 (call
// rel32), 0xE9 (jmp rel32), 0xEB (jmp rel8), 0x70..0x7F (jcc rel8), and
// 0x0F 0x80..0x8F (jcc rel32).
inline bool prologue_safe_to_copy(const uint8_t *p, size_t size) {
    for (size_t i = 0; i < size; i++) {
        uint8_t b = p[i];
        if (b == 0xE8 || b == 0xE9) return false;
        if (b == 0xEB) return false;                     // jmp rel8
        if (b >= 0x70 && b <= 0x7F) return false;        // jcc rel8
        if (b == 0x0F && i+1 < size &&
            p[i+1] >= 0x80 && p[i+1] <= 0x8F) return false; // jcc rel32
    }
    return true;
}

// Installer for a 5-byte JMP hook. Parameters:
//   target         - address of the function to intercept
//   hook           - our handler function
//   trampoline_out - *trampoline_out receives the trampoline address for
//                    calling the original (cast to target's signature)
//   prologue_size  - number of prologue bytes to copy (>= 5, must cover an
//                    exact number of whole instructions)
//
// Returns true on success. On false, no bytes are modified and the reason
// is written to the log.
inline bool install_jmp_hook(void *target, void *hook, void **trampoline_out,
                              size_t prologue_size = 5) {
    if (prologue_size < 5) {
        log_line("[c3_hook] prologue_size %zu < 5\n", prologue_size);
        return false;
    }
    uint8_t *t = (uint8_t*)target;
    if (!prologue_safe_to_copy(t, prologue_size)) {
        log_line("[c3_hook] prologue at %p has relative-addr instruction, unsafe to copy\n", target);
        return false;
    }

    size_t tramp_size = prologue_size + 5;  // copied prologue + jmp back
    uint8_t *tramp = (uint8_t*)VirtualAlloc(NULL, tramp_size,
        MEM_COMMIT | MEM_RESERVE, PAGE_EXECUTE_READWRITE);
    if (!tramp) {
        log_line("[c3_hook] VirtualAlloc failed: %lu\n", GetLastError());
        return false;
    }

    memcpy(tramp, t, prologue_size);
    int32_t back = (int32_t)((uintptr_t)(t + prologue_size)
                           - (uintptr_t)(tramp + prologue_size + 5));
    tramp[prologue_size] = 0xE9;
    *(int32_t*)(tramp + prologue_size + 1) = back;

    DWORD old_prot;
    if (!VirtualProtect(t, prologue_size, PAGE_EXECUTE_READWRITE, &old_prot)) {
        log_line("[c3_hook] VirtualProtect failed: %lu\n", GetLastError());
        return false;
    }
    int32_t fwd = (int32_t)((uintptr_t)hook - (uintptr_t)t - 5);
    t[0] = 0xE9;
    *(int32_t*)(t + 1) = fwd;
    for (size_t i = 5; i < prologue_size; i++) t[i] = 0x90;   // pad with nop
    VirtualProtect(t, prologue_size, old_prot, &old_prot);

    FlushInstructionCache(GetCurrentProcess(), t, prologue_size);
    FlushInstructionCache(GetCurrentProcess(), tramp, tramp_size);

    *trampoline_out = tramp;
    log_line("[c3_hook] installed target=%p trampoline=%p hook=%p\n",
             target, tramp, hook);
    return true;
}

}  // namespace c3
