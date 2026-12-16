// c3_log.h - shared logger for mod DLLs.
//
// Writes to `c3patch.log` next to c3patch.exe (determined on the first
// `set_log_path_near_dll` call). If not called, falls back to
// `C:\Temp\cossacks_inject.log` (legacy behavior).
//
// Uses CreateFileA with FILE_SHARE_READ|WRITE|DELETE because fopen_s failed
// when multiple plugins held the file concurrently (Windows sharing lock).

#pragma once

#include <windows.h>
#include <stdio.h>
#include <stdarg.h>
#include <string.h>
#include <time.h>

namespace c3 {

// Storage for the active log path. Not directly writable externally - only
// via set_log_path_near_dll() (or set_log_path() directly).
inline char* _log_path_storage() {
    static char g_path[MAX_PATH] = "C:\\Temp\\cossacks_inject.log";
    return g_path;
}

inline const char* default_log_path() {
    return _log_path_storage();
}

// Explicitly set the path. Idempotent (the first successful set wins in
// each DLL; subsequent calls in the same DLL are no-ops).
inline void set_log_path(const char *path) {
    static bool already_set = false;
    if (already_set || !path || !*path) return;
    strncpy_s(_log_path_storage(), MAX_PATH, path, _TRUNCATE);
    already_set = true;
}

// Resolve c3patch.log next to c3patch.exe. `self` is this DLL's HMODULE.
// Logic: step up from dist/plugins/X.dll to dist/ and place c3patch.log
// there. If the DLL is not inside plugins/, place it next to the DLL.
inline void set_log_path_near_dll(HMODULE self) {
    char dll_path[MAX_PATH];
    if (!GetModuleFileNameA(self, dll_path, MAX_PATH)) return;

    char *slash = strrchr(dll_path, '\\');
    if (!slash) return;
    *slash = '\0';                       // strip filename -> dll dir

    // If the parent directory is named "plugins", step up one level.
    char *last_dir = strrchr(dll_path, '\\');
    if (last_dir && _stricmp(last_dir + 1, "plugins") == 0) {
        *last_dir = '\0';                // dist/
    }

    char full[MAX_PATH];
    int n = snprintf(full, sizeof(full), "%s\\c3patch.log", dll_path);
    if (n > 0 && n < (int)sizeof(full)) set_log_path(full);
}

inline void log_line(const char *fmt, ...) {
    char buf[2048];
    va_list ap;
    va_start(ap, fmt);
    int len = vsnprintf(buf, sizeof(buf), fmt, ap);
    va_end(ap);
    if (len <= 0) return;
    if (len >= (int)sizeof(buf)) len = (int)sizeof(buf) - 1;

    HANDLE h = CreateFileA(
        default_log_path(),
        FILE_APPEND_DATA,
        FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
        nullptr,
        OPEN_ALWAYS,
        FILE_ATTRIBUTE_NORMAL,
        nullptr
    );
    if (h == INVALID_HANDLE_VALUE) return;

    DWORD written = 0;
    WriteFile(h, buf, (DWORD)len, &written, nullptr);
    CloseHandle(h);
}

inline void log_attach_banner(const char *mod_name) {
    time_t now = time(nullptr);
    struct tm tm_now;
    localtime_s(&tm_now, &now);
    char tb[64];
    strftime(tb, sizeof(tb), "%Y-%m-%d %H:%M:%S", &tm_now);
    log_line("\n[%s] %s PROCESS_ATTACH pid=%lu\n",
             tb, mod_name, GetCurrentProcessId());
}

}  // namespace c3
