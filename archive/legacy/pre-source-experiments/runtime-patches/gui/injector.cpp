#include "injector.h"

#include <tlhelp32.h>
#include <stdio.h>
#include <string.h>

namespace injector {

DWORD find_pid_by_name(const char *exe_name) {
    HANDLE h_snap = CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    if (h_snap == INVALID_HANDLE_VALUE) return 0;
    PROCESSENTRY32 pe;
    pe.dwSize = sizeof(pe);
    DWORD pid = 0;
    if (Process32First(h_snap, &pe)) {
        do {
            if (_stricmp(pe.szExeFile, exe_name) == 0) {
                pid = pe.th32ProcessID;
                break;
            }
        } while (Process32Next(h_snap, &pe));
    }
    CloseHandle(h_snap);
    return pid;
}

bool is_process_named(DWORD pid, const char *exe_name) {
    if (!pid || !exe_name || !*exe_name) return false;
    HANDLE h_snap = CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    if (h_snap == INVALID_HANDLE_VALUE) return false;
    PROCESSENTRY32 pe;
    pe.dwSize = sizeof(pe);
    bool found = false;
    if (Process32First(h_snap, &pe)) {
        do {
            if (pe.th32ProcessID == pid &&
                _stricmp(pe.szExeFile, exe_name) == 0) {
                found = true;
                break;
            }
        } while (Process32Next(h_snap, &pe));
    }
    CloseHandle(h_snap);
    return found;
}

bool inject_dll(DWORD pid, const char *dll_path,
                 char *err_buf, size_t err_buf_len) {
    #define ERR(...) do { if (err_buf) snprintf(err_buf, err_buf_len, __VA_ARGS__); } while (0)

    if (!pid) { ERR("cossacks.exe is not running"); return false; }
    if (GetFileAttributesA(dll_path) == INVALID_FILE_ATTRIBUTES) {
        ERR("DLL not found: %s", dll_path);
        return false;
    }

    HANDLE h_proc = OpenProcess(PROCESS_ALL_ACCESS, FALSE, pid);
    if (!h_proc) {
        ERR("OpenProcess(pid=%lu) FAILED: error %lu", pid, GetLastError());
        return false;
    }

    HMODULE h_k32 = GetModuleHandleA("kernel32.dll");
    FARPROC load_lib = GetProcAddress(h_k32, "LoadLibraryA");
    if (!load_lib) {
        ERR("GetProcAddress(LoadLibraryA) FAILED");
        CloseHandle(h_proc);
        return false;
    }

    size_t path_len = strlen(dll_path) + 1;
    void *remote_buf = VirtualAllocEx(h_proc, NULL, path_len,
                                       MEM_COMMIT | MEM_RESERVE,
                                       PAGE_READWRITE);
    if (!remote_buf) {
        ERR("VirtualAllocEx FAILED: error %lu", GetLastError());
        CloseHandle(h_proc);
        return false;
    }

    SIZE_T written = 0;
    if (!WriteProcessMemory(h_proc, remote_buf, dll_path, path_len, &written)) {
        ERR("WriteProcessMemory FAILED: error %lu", GetLastError());
        VirtualFreeEx(h_proc, remote_buf, 0, MEM_RELEASE);
        CloseHandle(h_proc);
        return false;
    }

    HANDLE h_thread = CreateRemoteThread(h_proc, NULL, 0,
        (LPTHREAD_START_ROUTINE)load_lib, remote_buf, 0, NULL);
    if (!h_thread) {
        ERR("CreateRemoteThread FAILED: error %lu", GetLastError());
        VirtualFreeEx(h_proc, remote_buf, 0, MEM_RELEASE);
        CloseHandle(h_proc);
        return false;
    }

    WaitForSingleObject(h_thread, 10000);  // 10s timeout
    DWORD remote_exit = 0;
    GetExitCodeThread(h_thread, &remote_exit);
    CloseHandle(h_thread);
    VirtualFreeEx(h_proc, remote_buf, 0, MEM_RELEASE);
    CloseHandle(h_proc);

    if (remote_exit == 0) {
        ERR("LoadLibraryA returned NULL (DLL failed to load: bad PE, missing dependencies, or DllMain returned FALSE)");
        return false;
    }

    if (err_buf) err_buf[0] = '\0';
    return true;
    #undef ERR
}

bool is_dll_loaded(DWORD pid, const char *dll_basename) {
    if (!pid || !dll_basename) return false;
    HANDLE h_snap = CreateToolhelp32Snapshot(TH32CS_SNAPMODULE, pid);
    if (h_snap == INVALID_HANDLE_VALUE) return false;
    MODULEENTRY32 me;
    me.dwSize = sizeof(me);
    bool found = false;
    if (Module32First(h_snap, &me)) {
        do {
            if (_stricmp(me.szModule, dll_basename) == 0) { found = true; break; }
        } while (Module32Next(h_snap, &me));
    }
    CloseHandle(h_snap);
    return found;
}

bool is_dll_loaded_prefix(DWORD pid, const char *dll_prefix) {
    if (!pid || !dll_prefix || !*dll_prefix) return false;
    size_t prefix_len = strlen(dll_prefix);
    HANDLE h_snap = CreateToolhelp32Snapshot(TH32CS_SNAPMODULE, pid);
    if (h_snap == INVALID_HANDLE_VALUE) return false;
    MODULEENTRY32 me;
    me.dwSize = sizeof(me);
    bool found = false;
    if (Module32First(h_snap, &me)) {
        do {
            if (_strnicmp(me.szModule, dll_prefix, prefix_len) == 0) {
                found = true;
                break;
            }
        } while (Module32Next(h_snap, &me));
    }
    CloseHandle(h_snap);
    return found;
}

}  // namespace injector
