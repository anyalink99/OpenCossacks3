// c3_log.h — общий логгер для мод-DLL.
//
// Пишет в C:\Temp\cossacks_inject.log через CreateFileA с явным
// FILE_SHARE_READ|WRITE|DELETE. fopen_s ломался когда несколько
// плагинов параллельно держали файл (Windows lock-on-append), и
// последующие writes молча fail'или → workers «зависали» после
// первой записи.

#pragma once

#include <windows.h>
#include <stdio.h>
#include <stdarg.h>
#include <string.h>
#include <time.h>

namespace c3 {

inline const char* default_log_path() { return "C:\\Temp\\cossacks_inject.log"; }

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
