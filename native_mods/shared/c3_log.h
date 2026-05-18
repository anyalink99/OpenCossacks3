// c3_log.h — общий логгер для мод-DLL.
//
// Пишет в C:\Temp\cossacks_inject.log в append-mode. Используется и для
// диагностики во время разработки, и для пользовательских bug-report'ов
// (юзер прикладывает файл к сообщению).
//
// fopen_s с modeстрокой "a" — Windows CRT по умолчанию деnies write при
// concurrent доступе. Если несколько мод-DLL пишут одновременно или
// внешние tail -F-наблюдатели открывают файл — могут быть ошибки. Для
// надёжности — переключить на CreateFile с FILE_SHARE_*, но пока fopen
// хватает.

#pragma once

#include <windows.h>
#include <stdio.h>
#include <stdarg.h>
#include <time.h>

namespace c3 {

inline const char* default_log_path() { return "C:\\Temp\\cossacks_inject.log"; }

inline void log_line(const char *fmt, ...) {
    FILE *fp = nullptr;
    if (fopen_s(&fp, default_log_path(), "a") != 0 || !fp) return;

    va_list ap;
    va_start(ap, fmt);
    vfprintf(fp, fmt, ap);
    va_end(ap);
    fclose(fp);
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
