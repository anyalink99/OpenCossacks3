// c3_hook.h — простой 5-байтный JMP-хук для функций cossacks.exe.
//
// Используется когда мод нужно хукнуть конкретную нативу. Если мод просто
// шлёт pascal через EvaluateCodeThread — хук не нужен, см. c3_eval.h.
//
// Ограничение: работает ТОЛЬКО для функций, чей пролог в первых 5 байтах
// НЕ содержит относительных инструкций (jmp/call rel32, jcc rel8). Иначе
// после копирования пролога в trampoline относительный offset смотрит
// в неверное место. Для прологов с relative-call нужен более умный
// disassembler (LDE — Length Disassembler Engine) и fixup, см. MinHook
// (https://github.com/TsudaKageyu/minhook) если припрёт.
//
// Большинство Delphi-функций начинаются `55 8b ec` (push ebp; mov ebp esp;)
// часто с дополнительными `53 56 57` (push ebx/esi/edi) или
// `83 c4 fc/f8` (sub esp, N). Если первые ≥5 байт = эти, хук безопасен.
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

// Возвращает true если первые `size` байт пролога безопасны для копирования
// (не содержат relative-call/jmp/jcc). Эвристика: проверяем что нет байтов
// 0xE8 (call rel32), 0xE9 (jmp rel32), 0x0F-prefix jcc.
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

// Installer для 5-byte JMP hook. Параметры:
//   target   — адрес функции которую перехватываем
//   hook     — наша функция-обработчик
//   trampoline_out — *trampoline_out получит адрес trampoline для вызова
//                    оригинала (вызывать через указатель той же сигнатуры
//                    что target)
//   prologue_size — сколько байт пролога копировать (>= 5, должно ровно
//                   покрывать целое число инструкций)
//
// Возвращает true при успехе. При false — нет изменений, причина в логе.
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
