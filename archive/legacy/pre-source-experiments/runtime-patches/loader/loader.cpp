// loader.cpp — c3patch.exe, user-facing multi-plugin injector.
//
// Reads c3patch.ini, finds [loader] plugins= value (comma-separated list of
// DLL paths relative to c3patch.exe), and injects each one into running
// cossacks.exe in turn.
//
// 32-bit EXE — same bitness as cossacks.exe (Delphi PE32 x86), so cross-
// bitness PE-parsing tricks (used in dev/attach.py for 64-bit Python) are
// unnecessary: GetModuleHandleA("kernel32.dll") returns the same kernel32
// loaded in target, and GetProcAddress(LoadLibraryA) returns a directly
// usable function pointer.
//
// Application manifest (c3patch.manifest) embedded as resource ID 1
// declares asInvoker + supportedOS, so Windows Program Compatibility
// Assistant doesn't flag us as a failed installer.

#include <windows.h>
#include <tlhelp32.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static DWORD find_pid_by_name(const char *name) {
    HANDLE h_snap = CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS, 0);
    if (h_snap == INVALID_HANDLE_VALUE) return 0;
    PROCESSENTRY32 pe;
    pe.dwSize = sizeof(pe);
    DWORD pid = 0;
    if (Process32First(h_snap, &pe)) {
        do {
            if (_stricmp(pe.szExeFile, name) == 0) {
                pid = pe.th32ProcessID;
                break;
            }
        } while (Process32Next(h_snap, &pe));
    }
    CloseHandle(h_snap);
    return pid;
}

static bool inject_dll(HANDLE h_proc, FARPROC load_lib, const char *dll_path) {
    size_t path_len = strlen(dll_path) + 1;
    void *remote_buf = VirtualAllocEx(h_proc, NULL, path_len,
                                       MEM_COMMIT | MEM_RESERVE,
                                       PAGE_READWRITE);
    if (!remote_buf) {
        fprintf(stderr, "  ERROR: VirtualAllocEx failed: %lu\n", GetLastError());
        return false;
    }

    SIZE_T written = 0;
    if (!WriteProcessMemory(h_proc, remote_buf, dll_path, path_len, &written)) {
        fprintf(stderr, "  ERROR: WriteProcessMemory failed: %lu\n", GetLastError());
        return false;
    }

    HANDLE h_thread = CreateRemoteThread(h_proc, NULL, 0,
        (LPTHREAD_START_ROUTINE)load_lib, remote_buf, 0, NULL);
    if (!h_thread) {
        fprintf(stderr, "  ERROR: CreateRemoteThread failed: %lu\n", GetLastError());
        return false;
    }

    WaitForSingleObject(h_thread, INFINITE);
    DWORD remote_exit = 0;
    GetExitCodeThread(h_thread, &remote_exit);
    CloseHandle(h_thread);

    if (remote_exit == 0) {
        fprintf(stderr, "  ERROR: LoadLibraryA returned NULL "
                        "(DLL not found or missing dependencies)\n");
        return false;
    }
    return true;
}

// Splits a comma-separated string into trimmed tokens. Modifies `s` in place
// (replaces commas with \0). Returns number of tokens; writes pointers to `out`.
static int split_csv(char *s, const char **out, int max_out) {
    int n = 0;
    char *p = s;
    while (*p && n < max_out) {
        while (*p == ' ' || *p == '\t') p++;
        if (!*p) break;
        out[n++] = p;
        while (*p && *p != ',') p++;
        if (*p == ',') { *p++ = '\0'; }
    }
    // Trim trailing whitespace from each token
    for (int i = 0; i < n; i++) {
        char *e = (char*)out[i] + strlen(out[i]);
        while (e > out[i] && (e[-1] == ' ' || e[-1] == '\t' || e[-1] == '\r')) {
            *--e = '\0';
        }
    }
    return n;
}

int main(int argc, char **argv) {
    // Directory containing loader.exe
    char exe_dir[MAX_PATH];
    GetModuleFileNameA(NULL, exe_dir, MAX_PATH);
    char *last_slash = strrchr(exe_dir, '\\');
    if (last_slash) *(last_slash + 1) = '\0';

    char ini_path[MAX_PATH];
    snprintf(ini_path, sizeof(ini_path), "%sc3patch.ini", exe_dir);

    DWORD explicit_pid = 0;
    const char *process_name = "cossacks.exe";
    const char *override_dll = NULL;

    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "--pid") == 0 && i+1 < argc) {
            explicit_pid = (DWORD)strtoul(argv[++i], NULL, 10);
        } else if (strcmp(argv[i], "--process") == 0 && i+1 < argc) {
            process_name = argv[++i];
        } else if (strcmp(argv[i], "--dll") == 0 && i+1 < argc) {
            override_dll = argv[++i];
        } else if (strcmp(argv[i], "--ini") == 0 && i+1 < argc) {
            strcpy_s(ini_path, sizeof(ini_path), argv[++i]);
        } else if (strcmp(argv[i], "--help") == 0 || strcmp(argv[i], "-h") == 0) {
            printf("c3patch.exe - Cossacks 3 community-patch loader.\n\n"
                   "Usage:\n"
                   "  c3patch.exe                  - read c3patch.ini, inject all enabled plugins\n"
                   "  c3patch.exe --dll <path>     - inject only this one DLL (ignore INI)\n"
                   "  c3patch.exe --ini <path>     - use custom INI location\n"
                   "  c3patch.exe --pid <N>        - target this PID instead of cossacks.exe\n"
                   "  c3patch.exe --process <name> - target process by name\n");
            return 0;
        } else {
            fprintf(stderr, "Unknown arg: %s (try --help)\n", argv[i]);
            return 2;
        }
    }

    DWORD pid = explicit_pid;
    if (!pid) {
        pid = find_pid_by_name(process_name);
        if (!pid) {
            fprintf(stderr,
                "ERROR: %s not running. Launch the game via Steam first,\n"
                "wait for the main menu, then run this loader.\n",
                process_name);
            return 1;
        }
    }

    HANDLE h_proc = OpenProcess(PROCESS_ALL_ACCESS, FALSE, pid);
    if (!h_proc) {
        fprintf(stderr, "ERROR: OpenProcess(pid=%lu) failed: %lu\n",
                pid, GetLastError());
        return 3;
    }
    HMODULE h_k32 = GetModuleHandleA("kernel32.dll");
    FARPROC load_lib = GetProcAddress(h_k32, "LoadLibraryA");
    if (!load_lib) {
        fprintf(stderr, "ERROR: GetProcAddress(LoadLibraryA) failed\n");
        CloseHandle(h_proc);
        return 4;
    }

    printf("c3patch loader\n");
    printf("  target pid: %lu (%s)\n", pid, process_name);
    printf("\n");

    int total = 0, ok = 0;

    // --dll explicit override mode (legacy / debug)
    if (override_dll) {
        printf("Injecting (explicit --dll): %s\n", override_dll);
        if (inject_dll(h_proc, load_lib, override_dll)) ok++;
        total++;
    } else {
        // Host-based mode: inject ONLY c3patch.dll (host).
        // The host loads plugins from plugins/*.dll by reading
        // [loader] plugins= in c3patch.ini.
        char host_dll[MAX_PATH];
        snprintf(host_dll, sizeof(host_dll), "%sc3patch.dll", exe_dir);
        DWORD attrs = GetFileAttributesA(host_dll);
        if (attrs != INVALID_FILE_ATTRIBUTES) {
            printf("Injecting host: %s\n", host_dll);
            if (inject_dll(h_proc, load_lib, host_dll)) ok++;
            total++;
            CloseHandle(h_proc);
            printf("\n");
            if (ok == total) printf("OK: %d/%d injected.\n", ok, total);
            else             printf("PARTIAL: %d/%d injected.\n", ok, total);
            return (ok == total) ? 0 : 7;
        }

        // Fallback to legacy mode (if c3patch.dll is absent - old layout
        // with individual plugin DLLs).
        printf("(host c3patch.dll not found, falling back to legacy multi-DLL mode)\n");
        attrs = GetFileAttributesA(ini_path);
        if (attrs == INVALID_FILE_ATTRIBUTES) {
            fprintf(stderr, "ERROR: INI not found: %s\n"
                            "Copy c3patch.ini.example -> c3patch.ini and edit.\n",
                            ini_path);
            CloseHandle(h_proc);
            return 5;
        }

        char plugins_csv[4096];
        DWORD n = GetPrivateProfileStringA("loader", "plugins", "",
                                            plugins_csv, sizeof(plugins_csv),
                                            ini_path);
        if (n == 0) {
            fprintf(stderr, "ERROR: c3patch.ini [loader] plugins= empty.\n"
                            "Example: plugins = plugins/give_resources.dll\n");
            CloseHandle(h_proc);
            return 6;
        }

        const char *tokens[64];
        int ntok = split_csv(plugins_csv, tokens, 64);
        printf("INI:        %s\n", ini_path);
        printf("Plugins:    %d to inject\n", ntok);
        printf("\n");

        for (int i = 0; i < ntok; i++) {
            // Resolve path relative to exe_dir
            char full_path[MAX_PATH];
            if (tokens[i][0] == '\\' || (strlen(tokens[i]) > 1 && tokens[i][1] == ':')) {
                strcpy_s(full_path, sizeof(full_path), tokens[i]);
            } else {
                snprintf(full_path, sizeof(full_path), "%s%s", exe_dir, tokens[i]);
            }

            printf("[%d/%d] %s\n", i+1, ntok, full_path);
            if (GetFileAttributesA(full_path) == INVALID_FILE_ATTRIBUTES) {
                fprintf(stderr, "  ERROR: file not found\n");
                total++;
                continue;
            }
            if (inject_dll(h_proc, load_lib, full_path)) {
                printf("  OK\n");
                ok++;
            }
            total++;
        }
    }

    CloseHandle(h_proc);
    printf("\n");
    if (ok == total) {
        printf("OK: %d/%d injected.\n", ok, total);
        return 0;
    } else {
        printf("PARTIAL: %d/%d injected.\n", ok, total);
        return 7;
    }
}
