// c3_config.h — INI-config helpers для plugin-DLL.
//
// Convention: каждый plugin читает свою [section] из c3patch.ini,
// который лежит рядом с c3patch.exe. DLL находит INI через
// GetModuleFileNameA(GetModuleHandleA(NULL)) (главного процесса, не
// нашей DLL), потом ищет c3patch.ini в той же папке. Это работает
// потому что c3patch.exe инжектит нас, но если запускают cossacks.exe
// напрямую (без loader'а) — config не найдётся, используются дефолты.
//
// Альтернативная стратегия: искать рядом с самой DLL (через
// GetModuleHandle(self_dll)). Полезно когда мод лежит в plugins/ а
// loader'а нет.

#pragma once

#include <windows.h>
#include <string.h>

namespace c3 {

// Path к c3patch.ini в той же папке что хост-EXE (cossacks.exe или иной).
// Возвращает true если файл существует.
inline bool config_path_near_exe(char *out, size_t out_size) {
    char exe_path[MAX_PATH];
    if (!GetModuleFileNameA(NULL, exe_path, MAX_PATH)) return false;
    char *slash = strrchr(exe_path, '\\');
    if (!slash) return false;
    *(slash + 1) = '\0';
    if (strlen(exe_path) + strlen("c3patch.ini") + 1 > out_size) return false;
    strcpy_s(out, out_size, exe_path);
    strcat_s(out, out_size, "c3patch.ini");
    return GetFileAttributesA(out) != INVALID_FILE_ATTRIBUTES;
}

// Path к c3patch.ini в той же папке что данная DLL. Полезно когда
// c3patch.exe инжектит DLL: loader.exe и c3patch.ini в одной папке,
// и эта папка же содержит plugins/*.dll (хотя плагины глубже).
// Реально пользователь конфиг кладёт рядом с c3patch.exe.
inline bool config_path_near_dll(HMODULE self, char *out, size_t out_size) {
    char dll_path[MAX_PATH];
    if (!GetModuleFileNameA(self, dll_path, MAX_PATH)) return false;
    char *slash = strrchr(dll_path, '\\');
    if (!slash) return false;
    *(slash + 1) = '\0';
    // Если DLL лежит в plugins/xxx.dll — поднимаемся на уровень выше
    // (c3patch.exe там).
    *(slash) = '\0';                              // отрезаем имя файла
    char *parent_slash = strrchr(dll_path, '\\');
    if (parent_slash && _stricmp(parent_slash + 1, "plugins") == 0) {
        *(parent_slash + 1) = '\0';               // вернулись на уровень с .exe
    } else {
        *(slash) = '\\';                           // не в plugins/, оставляем dll-dir
        *(slash + 1) = '\0';
    }
    if (strlen(dll_path) + strlen("c3patch.ini") + 1 > out_size) return false;
    strcpy_s(out, out_size, dll_path);
    strcat_s(out, out_size, "c3patch.ini");
    return GetFileAttributesA(out) != INVALID_FILE_ATTRIBUTES;
}

// Удобные ридеры. INI должен быть абсолютным путём (см. config_path_*).
inline int  config_int (const char *section, const char *key, int  fallback,
                        const char *ini_path) {
    return GetPrivateProfileIntA(section, key, fallback, ini_path);
}

inline bool config_bool(const char *section, const char *key, bool fallback,
                        const char *ini_path) {
    return GetPrivateProfileIntA(section, key, fallback ? 1 : 0, ini_path) != 0;
}

inline void config_str (const char *section, const char *key,
                        const char *fallback, char *out, size_t out_size,
                        const char *ini_path) {
    GetPrivateProfileStringA(section, key, fallback, out, (DWORD)out_size, ini_path);
}

}  // namespace c3
