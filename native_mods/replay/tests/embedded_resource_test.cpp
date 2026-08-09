#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <vector>

#include "../gui/resource.h"

int main() {
    HMODULE exe = LoadLibraryExA("..\\gui\\c3replay.exe", nullptr,
                                 LOAD_LIBRARY_AS_DATAFILE);
    if (!exe) {
        fprintf(stderr, "cannot load c3replay.exe as data: %lu\n", GetLastError());
        return 1;
    }
    HRSRC resource = FindResourceA(exe,
        MAKEINTRESOURCEA(IDR_REPLAY_CONTROLLER), RT_RCDATA);
    HGLOBAL loaded = resource ? LoadResource(exe, resource) : nullptr;
    DWORD embedded_size = resource ? SizeofResource(exe, resource) : 0;
    const unsigned char *embedded = loaded
                                  ? (const unsigned char*)LockResource(loaded)
                                  : nullptr;
    if (!embedded || !embedded_size) {
        fprintf(stderr, "controller resource is missing\n");
        FreeLibrary(exe);
        return 2;
    }

    HANDLE dll = CreateFileA("..\\controller\\replay_controller.dll",
                             GENERIC_READ, FILE_SHARE_READ, nullptr,
                             OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (dll == INVALID_HANDLE_VALUE) {
        fprintf(stderr, "controller DLL is missing\n");
        FreeLibrary(exe);
        return 3;
    }
    DWORD high = 0;
    DWORD dll_size = GetFileSize(dll, &high);
    std::vector<unsigned char> bytes(dll_size);
    DWORD got = 0;
    bool ok = high == 0 && dll_size == embedded_size &&
              ReadFile(dll, bytes.data(), dll_size, &got, nullptr) &&
              got == dll_size &&
              memcmp(bytes.data(), embedded, dll_size) == 0;
    CloseHandle(dll);
    FreeLibrary(exe);
    if (!ok) {
        fprintf(stderr, "embedded controller differs from built DLL\n");
        return 4;
    }
    printf("embedded controller resource ok: %lu bytes\n",
           (unsigned long)dll_size);
    return 0;
}
