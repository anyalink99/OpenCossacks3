// c3_log_bridge.h — мост из DWS Log() native в наш c3patch.log.
//
// Проблема: evalled-Pascal вызывает `Log('something')` — стандартный
// DWS-debug native @ 0x0060dbd8 — но этот вывод уходит во внутренний
// DWS debug-stream который из C-плагина не видно. Debug-сообщения
// внутри скриптов недоступны для нашей диагностики.
//
// Решение: 5-байтный JMP-хук на `Log`. Наш handler читает Delphi-string
// msg (char* указатель на data, null-terminated), пишет в наш log_line
// с префиксом `[dws_log]`, потом вызывает оригинал через trampoline
// чтобы не сломать стоковую работу `Log()`.
//
// Usage:
//   #include "c3_log_bridge.h"
//   // в DllMain любого плагина (идемпотентно — install один раз
//   // глобально на процесс благодаря std::atomic guard):
//   c3::ensure_log_bridge_installed();
//
// После этого в evalled-pascal:
//   Log('checkpoint A, x=' + IntToStr(x));
// → попадает в C:\Temp\cossacks_inject.log как:
//   [dws_log] checkpoint A, x=42
//
// Прологна Log @ 0x0060dbd8: `55 8b ec 6a 00` (push ebp; mov ebp esp;
// push 0). Все 5 байт non-relative — clean copy в trampoline.

#pragma once

#include <windows.h>
#include <stdint.h>
#include "c3_log.h"
#include "c3_hook.h"

namespace c3 {

static const uintptr_t C3_FN_LogNative = 0x0060dbd8;

typedef void (__stdcall *LogFn)(const char *msg);

// Хранилище указателя на trampoline. Каждая plugin-DLL — отдельный
// модуль с собственной копией этой function-static. То есть в одной
// DLL хук установится один раз, но между DLL'ями guard не общий.
// Если несколько DLL'ей вызовут ensure_log_bridge_installed —
// каждая попытается поставить хук → вторая увидит что байты Log уже
// = e9-jmp, install_jmp_hook упадёт на prologue_safe_to_copy check
// и вернёт false. Не ломает игру, просто вторая DLL не активирует
// bridge со своей стороны. Hook от ПЕРВОЙ DLL продолжает работать.
inline LogFn &log_trampoline_ptr() {
    static LogFn g_trampoline = nullptr;
    return g_trampoline;
}

inline void __stdcall _hook_log(const char *msg) {
    if (msg) {
        c3::log_line("[dws_log] %s\n", msg);
    }
    LogFn t = log_trampoline_ptr();
    if (t) t(msg);
}

// Install the bridge. Idempotent per-DLL: function-static guard
// prevents double-install внутри одной DLL. См. комментарий
// log_trampoline_ptr() про cross-DLL semantics.
inline bool ensure_log_bridge_installed() {
    static bool tried = false;
    static bool ok_result = false;
    if (tried) return ok_result;
    tried = true;

    void *target = (void*)C3_FN_LogNative;
    void *tramp = nullptr;
    bool ok = c3::install_jmp_hook(target, (void*)&_hook_log, &tramp, 5);
    if (!ok) {
        c3::log_line("[c3_log_bridge] install failed (target uже захукан "
                     "другой DLL или prologue невалиден)\n");
        ok_result = false;
        return false;
    }
    log_trampoline_ptr() = (LogFn)tramp;
    c3::log_line("[c3_log_bridge] installed: tramp=0x%p, все DWS Log() "
                 "теперь идут с префиксом [dws_log]\n", tramp);
    ok_result = true;
    return true;
}

}  // namespace c3
