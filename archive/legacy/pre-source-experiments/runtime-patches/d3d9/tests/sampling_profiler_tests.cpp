#include "../d3d9/diagnostics/sampling_profiler.cpp"

HWND FindGameMainWindow()
{
    return nullptr;
}

volatile LONG g_stopSamplingTest = 0;
volatile LONG g_samplingTestProgress = 0;

DWORD WINAPI SamplingTarget(LPVOID)
{
    while (!InterlockedCompareExchange(&g_stopSamplingTest, 0, 0)) {
        InterlockedIncrement(&g_samplingTestProgress);
        Sleep(1);
    }
    return 0;
}

int main()
{
    bool wasDown = false;
    if (PressedOnEdge(false, wasDown) || !PressedOnEdge(true, wasDown) ||
        PressedOnEdge(true, wasDown) || PressedOnEdge(false, wasDown) ||
        !PressedOnEdge(true, wasDown))
        return 9;
    Settings settings;
    settings.bucketSize = 16;
    Profile profile;
    std::vector<Module> modules;
    if (!RefreshModules(modules, profile) ||
        !FindModule(modules, reinterpret_cast<DWORD>(GetModuleHandleA(nullptr))))
        return 1;
    HANDLE thread = CreateThread(nullptr, 0, SamplingTarget, nullptr, 0, nullptr);
    if (!thread)
        return 2;
    const DWORD tid = GetThreadId(thread);
    HANDLE sampleHandle = OpenThread(THREAD_SUSPEND_RESUME | THREAD_GET_CONTEXT |
                                     THREAD_QUERY_INFORMATION, FALSE, tid);
    if (!sampleHandle)
        return 3;
    Sleep(10);
    SampleThread(tid, sampleHandle, modules, settings, 10, profile);
    const ThreadStats& stats = profile.threads[tid];
    if (stats.samples != 1 || stats.failed != 0 || stats.hits.size() != 1)
        return 4;
    if (ProfileReport(profile, settings).find("total_samples=1") == std::string::npos)
        return 7;
    Profile normal, minimized;
    const uintptr_t base = reinterpret_cast<uintptr_t>(GetModuleHandleA(nullptr));
    normal.modules[base] = Module{base, 0x1000, "cossacks_mod.exe"};
    minimized.modules = normal.modules;
    normal.threads[tid].samples = 100;
    minimized.threads[tid].samples = 100;
    normal.threads[tid].hits[Address{base, 0x100}] = 40;
    minimized.threads[tid].hits[Address{base, 0x100}] = 2;
    const std::string difference = DifferenceReport(normal, minimized);
    if (difference.find("cossacks_mod.exe+0x00000100") == std::string::npos ||
        difference.find("40.0%") == std::string::npos ||
        difference.find("2.0%") == std::string::npos)
        return 8;
    const LONG before = InterlockedCompareExchange(&g_samplingTestProgress, 0, 0);
    Sleep(30);
    const LONG after = InterlockedCompareExchange(&g_samplingTestProgress, 0, 0);
    if (after <= before)
        return 5; // The sampling path must resume the target thread.
    InterlockedExchange(&g_stopSamplingTest, 1);
    if (WaitForSingleObject(thread, 5000) != WAIT_OBJECT_0)
        return 6;
    CloseHandle(sampleHandle);
    CloseHandle(thread);
    return 0;
}
