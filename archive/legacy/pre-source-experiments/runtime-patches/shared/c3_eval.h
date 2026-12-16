// c3_eval.h - wrapper around DWS EvaluateCode for running Pascal snippets.
//
// DWS is egrange/dwscript (Bitbucket), the scripting engine embedded in
// cossacks.exe. EvaluateCodeThread takes a Pascal code string, compiles it
// to DWS bytecode on a dedicated worker thread, and executes it in the
// game's active script context. Our Pascal code therefore has access to ALL
// global script variables (gPlayer, gMap, gEconomy...) and all native
// functions registered in DWS. This is the most versatile modding mechanism.
//
// Delphi 2007 AnsiString layout (8-byte header):
//   [-8] refcount: Int32   (-1 = "constant string", do not free)
//   [-4] length:   Int32   (character count, excluding null)
//   [+0..+length-1] chars
//   [+length] '\0'         (null terminator for C compatibility)
//
// A Delphi `const akey: String` parameter points to the data (not the
// header). When reading, DWS inspects [data-4] for the length, so passing a
// plain C string reads garbage bytes at that offset. The helper here builds
// a valid header.

#pragma once

#include <windows.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#include "c3_addrs.h"
#include "c3_log.h"

namespace c3 {

typedef int  (__stdcall *GetProjectModeIntFn)(void);
typedef bool (__stdcall *EvaluateCodeThreadFn)(const char *code);
typedef void (__stdcall *EvaluateCodeFn)(const char *code);

inline GetProjectModeIntFn  GetProjectModeInt()  {
    return (GetProjectModeIntFn) C3_FN_GetProjectModeInt;
}
inline EvaluateCodeThreadFn EvaluateCodeThread() {
    return (EvaluateCodeThreadFn)C3_FN_EvaluateCodeThread;
}
inline EvaluateCodeFn       EvaluateCode()       {
    return (EvaluateCodeFn)      C3_FN_EvaluateCode;
}

// Delphi 2007 AnsiString header layout.
struct AnsiStringHeader {
    int32_t refcount;
    int32_t length;
};

// Allocates a Delphi string and returns a pointer to its data. Leaks memory
// (acceptable for short script literals in a long-running mod; if needed,
// call `free((char*)result - sizeof(AnsiStringHeader))`).
//
// refcount = -1 tells the Delphi RTL "do not manage this string", so
// EvaluateCodeThread will not try to free it when internally calling
// `_System_LStrAsg` (string-assign copy).
inline const char* make_delphi_string(const char *src) {
    size_t len = strlen(src);
    char *blob = (char*)malloc(sizeof(AnsiStringHeader) + len + 1);
    if (!blob) return nullptr;
    AnsiStringHeader *h = (AnsiStringHeader*)blob;
    h->refcount = -1;
    h->length   = (int32_t)len;
    char *data  = blob + sizeof(AnsiStringHeader);
    memcpy(data, src, len + 1);
    return data;
}

// Convenient one-liner: evaluate arbitrary Pascal code on the worker thread.
inline bool eval_pascal(const char *pascal_code) {
    const char *ds = make_delphi_string(pascal_code);
    if (!ds) return false;
    return EvaluateCodeThread()(ds);
}

// -- safe_eval: standard wrapper for plugins ---------------------------
//
// Does three things:
//   1. Guards native calls with SEH (runtime errors in Pascal can be caught
//      per-plugin with try/except and logged via DWS `Log()`, bridged via
//      c3_log_bridge.h which must be installed BEFORE safe_eval).
//   2. Measures dispatch time. If > slow_threshold_ms, logs
//      "[plugin] SLOW dispatch: Xms".
//   3. Logs when compilation fails (returned 0).
//
// Usage:
//   if (!c3::safe_eval("my_plugin", "Log('hello'); ...")) {
//       // compile failed - script syntax error
//   }
//
// slow_threshold_ms = 0 disables the perf warning. Default 50 ms - at
// 4-7 FPS update rates this is already noticeable to the user.

// SEH guard around EvaluateCodeThread. Returns the result; on a native AV
// (or any SEH exception), writes the exception code to *out_seh_code and
// returns false. Isolated in its own function because MSVC forbids mixing
// __try/__except with C++ scopes that require unwinding.
inline bool _eval_with_seh(EvaluateCodeThreadFn fn, const char *ds,
                            DWORD *out_seh_code) {
    *out_seh_code = 0;
    __try {
        return fn(ds);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        *out_seh_code = GetExceptionCode();
        return false;
    }
}

inline bool safe_eval(const char *plugin_name, const char *script,
                       int slow_threshold_ms = 50) {
    if (!plugin_name || !script) return false;

    // NB: Do NOT wrap in DWS try/except here. DWS requires `var`
    // declarations at the start of a scope; wrapping in an extra begin..end
    // causes a compile error (var after statements is invalid). Each plugin
    // decides where it needs `try/except` in Pascal code (per-unit, etc.).
    // Here we add an SEH guard against native access violations - if
    // something escapes the DWS layer (or hits a native callback), we simply
    // log it and continue without popping up a system crash dialog.
    size_t script_len = strlen(script);
    const char *ds = make_delphi_string(script);
    if (!ds) {
        c3::log_line("[%s] safe_eval: Delphi string allocation FAILED (script len=%zu)\n",
                     plugin_name, script_len);
        return false;
    }
    DWORD t0 = GetTickCount();
    DWORD seh_code = 0;
    bool ok = _eval_with_seh(EvaluateCodeThread(), ds, &seh_code);
    DWORD elapsed = GetTickCount() - t0;

    if (seh_code) {
        c3::log_line("[%s] safe_eval: NATIVE EXCEPTION code=0x%08lx "
                     "(script len=%zu, dispatch %lums)\n",
                     plugin_name, seh_code, script_len, elapsed);
    } else if (!ok) {
        c3::log_line("[%s] safe_eval: compile FAILED (script len=%zu)\n",
                     plugin_name, script_len);
    }
    if (slow_threshold_ms > 0 && elapsed >= (DWORD)slow_threshold_ms) {
        c3::log_line("[%s] safe_eval: SLOW dispatch %lums (script len=%zu)\n",
                     plugin_name, elapsed, script_len);
    }
    return ok;
}

}  // namespace c3
