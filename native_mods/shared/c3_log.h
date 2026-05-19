// c3_log.h — общий логгер для мод-DLL.
//
// Пишет в `c3patch.log` рядом с c3patch.exe (определяется при первом
// `set_log_path_near_dll`). Если не вызван — fallback на `C:\Temp\
// cossacks_inject.log` (старое поведение).
//
// CreateFileA с FILE_SHARE_READ|WRITE|DELETE — fopen_s ломался когда
// несколько плагинов параллельно держали файл (Windows lock).

#pragma once

#include <windows.h>
#include <stdio.h>
#include <stdarg.h>
#include <string.h>
#include <time.h>

namespace c3 {

// Storage для активного log-path. Не writable извне — только через
// set_log_path_near_dll() (или set_log_path() напрямую).
inline char* _log_path_storage() {
    static char g_path[MAX_PATH] = "C:\\Temp\\cossacks_inject.log";
    return g_path;
}

inline const char* default_log_path() {
    return _log_path_storage();
}

// Установить путь явно. Идемпотентно (первый успешный set «выигрывает»
// в каждой DLL, последующие в той же DLL no-op).
inline void set_log_path(const char *path) {
    static bool already_set = false;
    if (already_set || !path || !*path) return;
    strncpy_s(_log_path_storage(), MAX_PATH, path, _TRUNCATE);
    already_set = true;
}

// Определить путь к c3patch.log рядом с c3patch.exe. self — HMODULE
// этой DLL. Логика: подняться из dist/plugins/X.dll на уровень dist/
// и положить туда c3patch.log. Если DLL не в plugins/ — кладёт рядом
// с самой DLL.
inline void set_log_path_near_dll(HMODULE self) {
    char dll_path[MAX_PATH];
    if (!GetModuleFileNameA(self, dll_path, MAX_PATH)) return;

    char *slash = strrchr(dll_path, '\\');
    if (!slash) return;
    *slash = '\0';                       // отрезаем имя файла → dll-dir

    // Если родительская папка называется "plugins" — подняться выше.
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
