#include <windows.h>
#include <process.h>
#include <stdio.h>
#include <string.h>

#include "../../shared/c3_addrs.h"
#include "../../shared/c3_log.h"

namespace {

static HMODULE g_self;

static bool readable(const void *ptr, size_t bytes) {
    if (!ptr || bytes == 0) return false;
    MEMORY_BASIC_INFORMATION mbi;
    if (!VirtualQuery(ptr, &mbi, sizeof(mbi))) return false;
    if (mbi.State != MEM_COMMIT || (mbi.Protect & (PAGE_NOACCESS | PAGE_GUARD))) return false;
    uintptr_t begin = (uintptr_t)ptr;
    uintptr_t end = begin + bytes;
    return end >= begin && end <= (uintptr_t)mbi.BaseAddress + mbi.RegionSize;
}

static void probe_delphi_string(const char *owner, void *base, int offset) {
    __try {
        const char *p = *(const char**)((char*)base + offset);
        if (!readable(p - 8, 9)) return;
        int refcount = *(const int*)(p - 8);
        int length = *(const int*)(p - 4);
        if (length <= 0 || length > 519 || !readable(p, (size_t)length)) return;
        char text[520];
        memcpy(text, p, length);
        text[length] = 0;
        for (int i = 0; i < length; ++i)
            if ((unsigned char)text[i] < 0x20 && text[i] != '\t') text[i] = '?';
        c3::log_line("%s+0x%03x ptr=%p ref=%d len=%d text=%s\n",
                     owner, offset, p, refcount, length, text);
    } __except (EXCEPTION_EXECUTE_HANDLER) {}
}

static unsigned __stdcall run(void*) {
    Sleep(300);
    typedef void* (__stdcall *GetDMScriptRootFn)();
    void *root = nullptr, *sub = nullptr, *rm = nullptr;
    __try {
        root = ((GetDMScriptRootFn)C3_FN_GetDMScriptRoot)();
        sub = root ? *(void**)((char*)root + 0x4c) : nullptr;
        rm = sub ? *(void**)((char*)sub + 0x6c) : nullptr;
    } __except (EXCEPTION_EXECUTE_HANDLER) {}
    c3::log_line("state probe root=%p sub=%p rm=%p\n", root, sub, rm);
    if (root) for (int o = 0; o <= 0x240; o += 4) probe_delphi_string("root", root, o);
    if (sub) for (int o = 0; o <= 0x240; o += 4) probe_delphi_string("sub ", sub, o);
    if (rm) for (int o = 0; o <= 0x180; o += 4) probe_delphi_string("rm  ", rm, o);
    c3::log_line("state probe complete\n");
    return 0;
}

static void setup_log() {
    char path[MAX_PATH];
    GetModuleFileNameA(g_self, path, sizeof(path));
    char *slash = strrchr(path, '\\');
    if (slash) { slash[1] = 0; strcat_s(path, "state_probe.log"); }
    c3::set_log_path(path);
}

} // namespace

BOOL APIENTRY DllMain(HMODULE module, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) {
        g_self = module;
        DisableThreadLibraryCalls(module);
        setup_log();
        uintptr_t thread = _beginthreadex(nullptr, 0, run, nullptr, 0, nullptr);
        if (thread) CloseHandle((HANDLE)thread);
    }
    return TRUE;
}
