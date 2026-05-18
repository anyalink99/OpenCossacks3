// hello.cpp — minimal proof-of-concept DLL that demonstrates we can
// inject code into the Cossacks 3 process.
//
// On DLL_PROCESS_ATTACH we open a log file in %TEMP% and write:
//   - PID of the host process
//   - module name (should be cossacks.exe)
//   - timestamp
//   - HMODULE of cossacks.exe (image base)
//
// If you see entries in the log after launching cossacks.exe via inject.py,
// the injection works. Next iteration adds actual hooks.

#include <windows.h>
#include <stdio.h>
#include <time.h>

static const char* LOG_PATH = "C:\\Temp\\cossacks_inject.log";

static void log_attach(HMODULE hSelf) {
    FILE* fp = nullptr;
    fopen_s(&fp, LOG_PATH, "a");
    if (!fp) return;

    time_t now = time(nullptr);
    struct tm tm_now;
    localtime_s(&tm_now, &now);

    char timebuf[64];
    strftime(timebuf, sizeof(timebuf), "%Y-%m-%d %H:%M:%S", &tm_now);

    char modname[MAX_PATH] = {};
    GetModuleFileNameA(nullptr, modname, MAX_PATH);

    HMODULE hHost = GetModuleHandleA(nullptr);

    fprintf(fp, "[%s] DLL_PROCESS_ATTACH  pid=%lu  host=%s  base=0x%p  self=0x%p\n",
            timebuf, GetCurrentProcessId(), modname, (void*)hHost, (void*)hSelf);
    fclose(fp);
}

BOOL APIENTRY DllMain(HMODULE hModule, DWORD reason, LPVOID /*reserved*/) {
    switch (reason) {
        case DLL_PROCESS_ATTACH:
            DisableThreadLibraryCalls(hModule);  // we don't care about per-thread
            log_attach(hModule);
            break;
        case DLL_PROCESS_DETACH:
            break;
    }
    return TRUE;
}
