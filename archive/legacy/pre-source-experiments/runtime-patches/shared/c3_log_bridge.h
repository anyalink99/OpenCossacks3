// c3_log_bridge.h - bridge from DWS Log() native into our c3patch.log.
//
// Problem: evaluated Pascal calls `Log('something')` - the standard DWS
// debug native @ 0x0060dbd8 - but that output goes to an internal DWS debug
// stream invisible to C plugins. Debug messages inside scripts are thus
// unavailable for our diagnostics.
//
// Solution: 5-byte JMP hook on `Log`. Our handler reads the Delphi string
// msg (null-terminated char* to data), writes it to our log_line with the
// `[dws_log]` prefix, then calls the original via the trampoline so stock
// `Log()` behavior stays intact.
//
// Usage:
//   #include "c3_log_bridge.h"
//   // in DllMain of any plugin (idempotent per DLL):
//   c3::ensure_log_bridge_installed();
//
// Afterwards, in evaluated Pascal:
//   Log('checkpoint A, x=' + IntToStr(x));
// -> appears in c3patch.log / C:\Temp\cossacks_inject.log as:
//   [dws_log] checkpoint A, x=42
//
// Prologue of Log @ 0x0060dbd8: `55 8b ec 6a 00` (push ebp; mov ebp, esp;
// push 0). All 5 bytes are non-relative - clean copy into the trampoline.

#pragma once

#include <windows.h>
#include <stdint.h>
#include "c3_log.h"
#include "c3_hook.h"

namespace c3 {

static const uintptr_t C3_FN_LogNative = 0x0060dbd8;

typedef void (__stdcall *LogFn)(const char *msg);

// Storage for the trampoline pointer. Each plugin DLL is a separate module
// with its own copy of this function-static. Within one DLL the hook is
// installed once, but the guard is not shared across DLLs. If multiple DLLs
// call ensure_log_bridge_installed, the second sees that Log's first byte
// is already 0xE9 (jmp), so install_jmp_hook fails prologue_safe_to_copy and
// returns false. Harmless: the hook installed by the FIRST DLL keeps running.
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

// Install the bridge. Idempotent per DLL: function-static guard prevents
// double-install within one DLL. See log_trampoline_ptr() comment for
// cross-DLL semantics.
inline bool ensure_log_bridge_installed() {
    static bool tried = false;
    static bool ok_result = false;
    if (tried) return ok_result;
    tried = true;

    void *target = (void*)C3_FN_LogNative;
    void *tramp = nullptr;
    bool ok = c3::install_jmp_hook(target, (void*)&_hook_log, &tramp, 5);
    if (!ok) {
        c3::log_line("[c3_log_bridge] install failed (target already hooked "
                     "by another DLL or prologue invalid)\n");
        ok_result = false;
        return false;
    }
    log_trampoline_ptr() = (LogFn)tramp;
    c3::log_line("[c3_log_bridge] installed: tramp=0x%p, all DWS Log() "
                 "calls are now forwarded with the [dws_log] prefix\n", tramp);
    ok_result = true;
    return true;
}

}  // namespace c3
