// c3_config.h - INI config helpers for plugin DLLs.
//
// Convention: each plugin reads its own [section] from c3patch.ini located
// next to c3patch.exe. The DLL locates the INI via
// GetModuleFileNameA(GetModuleHandleA(NULL)) (the host process, not our
// DLL) and looks for c3patch.ini in the same directory. This works when
// c3patch.exe injects us; if cossacks.exe is started directly without the
// loader, no config is found and defaults are used.
//
// Alternative strategy: look next to the DLL itself (via
// GetModuleHandle(self_dll)). Useful when the mod lives in plugins/ and no
// loader is present.

#pragma once

#include <windows.h>
#include <string.h>

namespace c3 {

// Path to c3patch.ini in the same folder as the host EXE (cossacks.exe or
// other). Returns true if the file exists.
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

// Path to c3patch.ini near this DLL. Useful when c3patch.exe injects the
// DLL: loader.exe and c3patch.ini sit in one folder, and that folder also
// holds plugins/*.dll (one level deeper). In practice users place the
// config next to c3patch.exe.
inline bool config_path_near_dll(HMODULE self, char *out, size_t out_size) {
    char dll_path[MAX_PATH];
    if (!GetModuleFileNameA(self, dll_path, MAX_PATH)) return false;
    char *slash = strrchr(dll_path, '\\');
    if (!slash) return false;
    *(slash + 1) = '\0';
    // If the DLL is inside plugins/xxx.dll, step up one level
    // (where c3patch.exe resides).
    *(slash) = '\0';                              // strip filename
    char *parent_slash = strrchr(dll_path, '\\');
    if (parent_slash && _stricmp(parent_slash + 1, "plugins") == 0) {
        *(parent_slash + 1) = '\0';               // back to .exe directory
    } else {
        *(slash) = '\\';                           // not in plugins/, keep dll-dir
        *(slash + 1) = '\0';
    }
    if (strlen(dll_path) + strlen("c3patch.ini") + 1 > out_size) return false;
    strcpy_s(out, out_size, dll_path);
    strcat_s(out, out_size, "c3patch.ini");
    return GetFileAttributesA(out) != INVALID_FILE_ATTRIBUTES;
}

// Convenience readers. ini_path must be an absolute path (see config_path_*).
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
