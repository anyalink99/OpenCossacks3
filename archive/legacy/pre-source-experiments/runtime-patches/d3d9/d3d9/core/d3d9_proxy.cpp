#define WIN32_LEAN_AND_MEAN
#include <Windows.h>
#include <d3d9.h>

#include "../script/script_errors_hook.h"
#include "../anticheat/anticheat.h"
#include "runtime_log.h"
#include "../fixes/refresh_rate_fix.h"
#ifndef C3_RUNTIME_RESEARCH
#include "../fixes/multiple_instances_fix.h"
#endif
#ifdef C3_RUNTIME_RESEARCH
#include "../diagnostics/sampling_profiler.h"
#else
#include "../fixes/minimized_host_lag_fix.h"
#endif

using Direct3DCreate9Fn = IDirect3D9* (WINAPI*)(UINT);

static HMODULE g_realD3D9 = nullptr;
static Direct3DCreate9Fn g_realDirect3DCreate9 = nullptr;

static bool LoadRealD3D9()
{
    if (g_realDirect3DCreate9)
        return true;

    char path[MAX_PATH]{};
    const UINT length = GetSystemDirectoryA(path, MAX_PATH);
    if (!length || length >= MAX_PATH || length + sizeof("\\d3d9.dll") > MAX_PATH)
        return false;

    lstrcatA(path, "\\d3d9.dll");
    g_realD3D9 = LoadLibraryA(path);
    if (!g_realD3D9)
        return false;

    g_realDirect3DCreate9 = reinterpret_cast<Direct3DCreate9Fn>(
        GetProcAddress(g_realD3D9, "Direct3DCreate9"));
    return g_realDirect3DCreate9 != nullptr;
}

extern "C" IDirect3D9* WINAPI ProxyDirect3DCreate9(UINT sdkVersion)
{
    if (!LoadRealD3D9())
        return nullptr;
    return g_realDirect3DCreate9(sdkVersion);
}

BOOL WINAPI DllMain(HINSTANCE instance, DWORD reason, LPVOID)
{
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(instance);
#ifndef C3_RUNTIME_RESEARCH
        MultipleInstancesFix::Start();
#endif
        if (RuntimeLog::ScriptModuleEnabled())
            InstallScriptErrorHooks();
        StartRefreshRateFixModule();
        StartAnticheatModule();
#ifdef C3_RUNTIME_RESEARCH
        StartSamplingProfiler();
#else
        StartMinimizedHostLagFixModule();
#endif
    }
    return TRUE;
}
