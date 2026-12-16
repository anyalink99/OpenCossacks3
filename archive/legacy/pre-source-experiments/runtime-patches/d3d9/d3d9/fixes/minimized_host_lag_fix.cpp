#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <Windows.h>
#include <TlHelp32.h>

#include <atomic>
#include <cstdarg>
#include <cstdint>
#include <cstdio>
#include <cstring>

#include "minimized_host_lag_fix.h"
#include "../core/runtime_log.h"

#ifndef _M_IX86
#error The minimized host lag fix requires x86 MSVC.
#endif

namespace {
constexpr uintptr_t kChildCallRva = 0x0041BE72;
constexpr uintptr_t kExplicitCallRva = 0x000D0651;
constexpr uintptr_t kChildTargetRva = 0x000CBB04;
constexpr uintptr_t kExplicitTargetRva = 0x000CBD38;
constexpr uintptr_t kShadowVmtRva = 0x0041B028;
constexpr uintptr_t kRegionVmtRva = 0x0041EE2C;
constexpr BYTE kChildCall[5] = {0xE8, 0x8D, 0xFC, 0xCA, 0xFF};
constexpr BYTE kExplicitCall[5] = {0xE8, 0xE2, 0xB6, 0xFF, 0xFF};

struct Bounds {
    uint32_t value[4]{}; // min X, min Y, max X, max Y
};
struct RegionSnapshot {
    uintptr_t shadow = 0;
    uintptr_t region = 0;
    uint32_t dimension[2]{};
    Bounds bounds{};
};
struct PassContext {
    RegionSnapshot before{};
    bool verified = false;
    bool narrow = false;
    bool minimizedAtEntry = false;
};
static_assert(sizeof(PassContext) == 36);

SRWLOCK g_cacheLock = SRWLOCK_INIT;
RegionSnapshot g_cached{};
bool g_cacheValid = false;
std::atomic<bool> g_minimized{false};
std::atomic<int64_t> g_lastApprovedTick{0};
std::atomic<uint64_t> g_restores{0};
std::atomic<uint64_t> g_restoreFailures{0};
std::atomic<uint64_t> g_throttledSkips{0};
uint32_t g_hz = 60;
int64_t g_frequency = 0;
uintptr_t g_exeBase = 0;
bool g_installed = false;
MinimizedHostLagLog g_log = nullptr;

// These targets are accessed by the x86 bridges without a C++ name mangling.
} // namespace
extern "C" uintptr_t g_hostLagChildTarget = 0;
extern "C" uintptr_t g_hostLagExplicitTarget = 0;
namespace {

// A leaf SEH helper is used for every pointer from the game. A destroyed map
// object must not turn a diagnostic or restore attempt into an access fault.
bool CopyGame(void* destination, const void* source, size_t size)
{
    __try {
        memcpy(destination, source, size);
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

bool WriteGame(void* destination, const void* source, size_t size)
{
    __try {
        memcpy(destination, source, size);
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

template <typename T> bool ReadGame(uintptr_t address, T* value)
{
    return address && CopyGame(value, reinterpret_cast<const void*>(address), sizeof(T));
}

bool SaneDimensions(const uint32_t dimension[2])
{
    return dimension[0] >= 1 && dimension[0] <= 4096 &&
           dimension[1] >= 1 && dimension[1] <= 4096;
}

bool BoundsValid(const Bounds& bounds, const uint32_t dimension[2])
{
    return SaneDimensions(dimension) &&
        bounds.value[0] <= bounds.value[2] &&
        bounds.value[1] <= bounds.value[3] &&
        bounds.value[2] < dimension[0] &&
        bounds.value[3] < dimension[1];
}

bool FullGrid(const Bounds& bounds, const uint32_t dimension[2])
{
    return BoundsValid(bounds, dimension) &&
        bounds.value[0] == 0 && bounds.value[1] == 0 &&
        bounds.value[2] == dimension[0] - 1 &&
        bounds.value[3] == dimension[1] - 1;
}

bool SameIdentity(const RegionSnapshot& a, const RegionSnapshot& b)
{
    return a.shadow == b.shadow && a.region == b.region &&
        a.dimension[0] == b.dimension[0] &&
        a.dimension[1] == b.dimension[1];
}

// A narrow pre-pass rectangle wins. The cache can only serve the exact same
// shadow/region/dimension tuple, never a recreated map or resized grid.
bool SelectCandidate(const RegionSnapshot& before, bool beforeValid,
                     const RegionSnapshot& cached, bool cacheValid,
                     Bounds* result)
{
    if (beforeValid && BoundsValid(before.bounds, before.dimension) &&
        !FullGrid(before.bounds, before.dimension)) {
        *result = before.bounds;
        return true;
    }
    if (cacheValid && SameIdentity(before, cached) &&
        BoundsValid(cached.bounds, cached.dimension) &&
        !FullGrid(cached.bounds, cached.dimension)) {
        *result = cached.bounds;
        return true;
    }
    return false;
}

bool ShouldRestore(const RegionSnapshot& before, bool beforeValid,
                   const RegionSnapshot& after, bool minimized)
{
    return minimized && beforeValid && SameIdentity(before, after) &&
        FullGrid(after.bounds, after.dimension);
}

bool ReadRegion(uintptr_t self, RegionSnapshot* snapshot)
{
    *snapshot = {};
    snapshot->shadow = self;
    uint32_t vmt = 0;
    if (!ReadGame(self, &vmt) || vmt != g_exeBase + kShadowVmtRva ||
        !ReadGame(self + 0x1A4, &snapshot->region) || !snapshot->region ||
        !ReadGame(snapshot->region, &vmt) ||
        vmt != g_exeBase + kRegionVmtRva ||
        !ReadGame(snapshot->region + 0xA4, &snapshot->dimension) ||
        !ReadGame(snapshot->region + 0xC8, &snapshot->bounds))
        return false;
    return SaneDimensions(snapshot->dimension);
}

void InvalidateCache()
{
    AcquireSRWLockExclusive(&g_cacheLock);
    g_cached = {};
    g_cacheValid = false;
    ReleaseSRWLockExclusive(&g_cacheLock);
}

bool ThrottleAllowsChild()
{
    if (!g_minimized.load(std::memory_order_acquire) || !g_hz)
        return true;
    LARGE_INTEGER clock{};
    if (!QueryPerformanceCounter(&clock))
        return true;
    const int64_t interval = (g_frequency + g_hz / 2) / g_hz;
    int64_t last = g_lastApprovedTick.load(std::memory_order_relaxed);
    for (;;) {
        if (last && clock.QuadPart >= last && clock.QuadPart - last < interval) {
            g_throttledSkips.fetch_add(1, std::memory_order_relaxed);
            return false;
        }
        if (g_lastApprovedTick.compare_exchange_weak(last, clock.QuadPart,
                std::memory_order_relaxed, std::memory_order_relaxed))
            return true;
    }
}

int __cdecl ChildBefore(uintptr_t self)
{
    if (!g_minimized.load(std::memory_order_acquire)) {
        RegionSnapshot current{};
        const bool valid = ReadRegion(self, &current);
        AcquireSRWLockExclusive(&g_cacheLock);
        // A changed identity or failed validation invalidates the previous
        // game's candidate even if the current bounds are full-grid.
        if (!valid || (g_cacheValid && !SameIdentity(current, g_cached))) {
            g_cached = {};
            g_cacheValid = false;
        }
        if (valid && BoundsValid(current.bounds, current.dimension) &&
            !FullGrid(current.bounds, current.dimension)) {
            g_cached = current;
            g_cacheValid = true;
        }
        ReleaseSRWLockExclusive(&g_cacheLock);
    }
    return ThrottleAllowsChild() ? 1 : 0;
}

void __cdecl ExplicitBefore(uintptr_t self, PassContext* context)
{
    *context = {};
    context->minimizedAtEntry = g_minimized.load(std::memory_order_acquire);
    context->verified = ReadRegion(self, &context->before);
    context->narrow = context->verified &&
        BoundsValid(context->before.bounds, context->before.dimension) &&
        !FullGrid(context->before.bounds, context->before.dimension);
}

void __cdecl ExplicitAfter(PassContext* context)
{
    if (!context->verified ||
        !(context->minimizedAtEntry || g_minimized.load(std::memory_order_acquire)))
        return;

    RegionSnapshot after{};
    if (!ReadRegion(context->before.shadow, &after) ||
        !ShouldRestore(context->before, true, after, true))
        return;
    RegionSnapshot cached{};
    bool cacheValid = false;
    AcquireSRWLockShared(&g_cacheLock);
    cached = g_cached;
    cacheValid = g_cacheValid;
    ReleaseSRWLockShared(&g_cacheLock);
    Bounds selected{};
    if (!SelectCandidate(context->before, context->narrow, cached,
                         cacheValid, &selected))
        return;

    // Revalidate the attachment immediately before writing. A new region
    // instance must never receive bounds saved for the old instance.
    RegionSnapshot latest{};
    if (!ReadRegion(context->before.shadow, &latest) ||
        !ShouldRestore(context->before, true, latest, true))
        return;
    const uintptr_t field = latest.region + 0xC8;
    Bounds verify{};
    if (!WriteGame(reinterpret_cast<void*>(field), &selected, sizeof(selected)) ||
        !ReadGame(field, &verify) ||
        memcmp(&verify, &selected, sizeof(selected)) != 0) {
        g_restoreFailures.fetch_add(1, std::memory_order_relaxed);
        return;
    }
    g_restores.fetch_add(1, std::memory_order_relaxed);
}

// Only the TXShadowMap_Update CALL at 0081BE72 is redirected. The helper's
// decision is kept in one stack dword. Original EAX/EDX/ECX and flags are
// restored before the Delphi-register child call; a skipped call returns to
// 0081BE77 without touching any other SceneObject_UpdateChildren caller.
__declspec(naked) void ChildBridge()
{
    __asm {
        pushfd
        sub esp, 4
        pushad
        push dword ptr [esp+28]
        call ChildBefore
        add esp, 4
        mov dword ptr [esp+32], eax
        popad
        cmp dword ptr [esp], 0
        je skip_child
        push dword ptr [esp+4]
        popfd
        lea esp, [esp+8]
        call dword ptr [g_hostLagChildTarget]
        ret
    skip_child:
        push dword ptr [esp+4]
        popfd
        lea esp, [esp+8]
        ret
    }
}

// Only explicit callsite 004D0651 is redirected. Its original CALL 004CBD38
// always runs. The 36-byte invocation context stays on this stack, so nested
// or concurrent explicit passes cannot overwrite each other's pre-pass state.
// pushad/popad plus the saved entry flags preserve Delphi's EAX/EDX/ECX and
// flags before the original body. The after helper also preserves the game's
// return registers and flags before returning to 004D0656.
__declspec(naked) void ExplicitBridge()
{
    __asm {
        pushfd
        sub esp, 36
        pushad
        lea ecx, [esp+32]
        push ecx
        push dword ptr [esp+32]
        call ExplicitBefore
        add esp, 8
        popad
        push dword ptr [esp+36]
        popfd
        call dword ptr [g_hostLagExplicitTarget]
        pushfd
        pushad
        lea ecx, [esp+36]
        push ecx
        call ExplicitAfter
        add esp, 4
        popad
        popfd
        lea esp, [esp+40]
        ret
    }
}

bool ReadImageSize(uintptr_t base, uint32_t* imageSize)
{
    IMAGE_DOS_HEADER dos{};
    IMAGE_NT_HEADERS32 nt{};
    if (!ReadGame(base, &dos) || dos.e_magic != IMAGE_DOS_SIGNATURE ||
        dos.e_lfanew < 0 || dos.e_lfanew > 4096 ||
        !ReadGame(base + dos.e_lfanew, &nt) ||
        nt.Signature != IMAGE_NT_SIGNATURE ||
        nt.OptionalHeader.Magic != IMAGE_NT_OPTIONAL_HDR32_MAGIC)
        return false;
    *imageSize = nt.OptionalHeader.SizeOfImage;
    return true;
}

bool MatchesKnownCallSites(uintptr_t exeBase, uint32_t imageSize)
{
    BYTE first[5]{}, second[5]{};
    return exeBase && kChildCallRva <= imageSize &&
        imageSize - kChildCallRva >= 5 &&
        kExplicitCallRva <= imageSize &&
        imageSize - kExplicitCallRva >= 5 &&
        CopyGame(first, reinterpret_cast<const void*>(exeBase + kChildCallRva), 5) &&
        CopyGame(second, reinterpret_cast<const void*>(exeBase + kExplicitCallRva), 5) &&
        memcmp(first, kChildCall, 5) == 0 &&
        memcmp(second, kExplicitCall, 5) == 0;
}

bool WriteCode(uintptr_t address, const BYTE bytes[5])
{
    DWORD oldProtection = 0;
    if (!VirtualProtect(reinterpret_cast<void*>(address), 5,
                        PAGE_EXECUTE_READWRITE, &oldProtection))
        return false;
    SIZE_T written = 0;
    const bool wrote = !!WriteProcessMemory(GetCurrentProcess(),
        reinterpret_cast<void*>(address), bytes, 5, &written) && written == 5;
    const bool flushed = !!FlushInstructionCache(GetCurrentProcess(),
        reinterpret_cast<void*>(address), 5);
    DWORD ignored = 0;
    const bool protectedAgain = !!VirtualProtect(
        reinterpret_cast<void*>(address), 5, oldProtection, &ignored);
    return wrote && flushed && protectedAgain;
}

struct Patch {
    uintptr_t rva;
    const BYTE* expected;
    uintptr_t bridge;
    BYTE original[5];
};

bool InstallPatches(uintptr_t exeBase, uint32_t imageSize)
{
    Patch patches[2] = {
        {kChildCallRva, kChildCall, reinterpret_cast<uintptr_t>(&ChildBridge), {}},
        {kExplicitCallRva, kExplicitCall, reinterpret_cast<uintptr_t>(&ExplicitBridge), {}}
    };
    // Validate both complete instructions and their rel32 targets before any
    // code change. This also rejects a research DLL already on these sites.
    for (Patch& patch : patches) {
        if (patch.rva > imageSize || imageSize - patch.rva < 5 ||
            !CopyGame(patch.original,
                      reinterpret_cast<const void*>(exeBase + patch.rva), 5) ||
            memcmp(patch.original, patch.expected, 5) != 0)
            return false;
    }
    g_hostLagChildTarget = exeBase + kChildTargetRva;
    g_hostLagExplicitTarget = exeBase + kExplicitTargetRva;
    unsigned installed = 0;
    for (Patch& patch : patches) {
        const uintptr_t site = exeBase + patch.rva;
        BYTE replacement[5] = {0xE8};
        const uint32_t relative = static_cast<uint32_t>(patch.bridge - (site + 5));
        memcpy(replacement + 1, &relative, sizeof(relative));
        BYTE current[5]{};
        if (!CopyGame(current, reinterpret_cast<const void*>(site), 5) ||
            memcmp(current, patch.original, 5) != 0)
            break; // A competing patch must be left exactly as found.
        if (!WriteCode(site, replacement)) {
            // A short/failed write may have changed some bytes at this site.
            WriteCode(site, patch.original);
            break;
        }
        ++installed;
    }
    if (installed != 2) {
        for (unsigned i = 0; i < installed; ++i)
            WriteCode(exeBase + patches[i].rva, patches[i].original);
        return false;
    }
    return true;
}

bool SiblingPath(const char* filename, char path[MAX_PATH])
{
    char exe[MAX_PATH]{};
    const DWORD length = GetModuleFileNameA(nullptr, exe, MAX_PATH);
    if (!length || length >= MAX_PATH)
        return false;
    size_t prefix = length;
    while (prefix && exe[prefix - 1] != '\\' && exe[prefix - 1] != '/')
        --prefix;
    const size_t nameLength = strlen(filename);
    if (!prefix || prefix + nameLength + 1 > MAX_PATH)
        return false;
    memcpy(path, exe, prefix);
    memcpy(path + prefix, filename, nameLength + 1);
    return true;
}

void Log(const char* format, ...)
{
    const RuntimeLog::Level level =
        strcmp(format, "[MinimizedHostLagFix] enabled shadowHz=%lu") == 0
            ? RuntimeLog::Level::Info : RuntimeLog::Level::Error;
    va_list args;
    va_start(args, format);
    RuntimeLog::WriteV(RuntimeLog::Fix::MinimizedHostLag, level, format, args);
    va_end(args);
}

struct WindowChoice {
    DWORD pid = 0;
    HWND window = nullptr;
    unsigned rank = 0;
};

bool IsOpenGLWindow(HWND window)
{
    char name[128]{};
    GetClassNameA(window, name, sizeof(name));
    for (const char* start = name; *start; ++start) {
        const char* cursor = start;
        const char* pattern = "opengl";
        while (*cursor && *pattern && (*cursor | 0x20) == *pattern) {
            ++cursor;
            ++pattern;
        }
        if (!*pattern)
            return true;
    }
    return false;
}

BOOL CALLBACK HasOpenGLChild(HWND window, LPARAM parameter)
{
    if (IsOpenGLWindow(window)) {
        *reinterpret_cast<bool*>(parameter) = true;
        return FALSE;
    }
    return TRUE;
}

BOOL CALLBACK ChooseWindow(HWND window, LPARAM parameter)
{
    auto& choice = *reinterpret_cast<WindowChoice*>(parameter);
    DWORD pid = 0;
    GetWindowThreadProcessId(window, &pid);
    if (pid != choice.pid)
        return TRUE;
    char name[128]{};
    GetClassNameA(window, name, sizeof(name));
    if (_stricmp(name, "TApplication") == 0)
        return TRUE;
    const bool visible = !!IsWindowVisible(window);
    const bool iconic = !!IsIconic(window);
    bool glChild = false;
    EnumChildWindows(window, HasOpenGLChild, reinterpret_cast<LPARAM>(&glChild));
    const bool gl = IsOpenGLWindow(window) || glChild;
    const unsigned rank = gl && (visible || iconic) ? 4 :
                          visible ? 3 : iconic ? 2 : 0;
    if (rank > choice.rank) {
        choice.rank = rank;
        choice.window = window;
    }
    return TRUE;
}

HWND FindGameWindow()
{
    WindowChoice choice{GetCurrentProcessId()};
    EnumWindows(ChooseWindow, reinterpret_cast<LPARAM>(&choice));
    if (!choice.window) {
        HANDLE snapshot = CreateToolhelp32Snapshot(TH32CS_SNAPTHREAD, 0);
        if (snapshot != INVALID_HANDLE_VALUE) {
            THREADENTRY32 entry{};
            entry.dwSize = sizeof(entry);
            if (Thread32First(snapshot, &entry)) {
                do {
                    if (entry.th32OwnerProcessID == choice.pid)
                        EnumThreadWindows(entry.th32ThreadID, ChooseWindow,
                                          reinterpret_cast<LPARAM>(&choice));
                } while (Thread32Next(snapshot, &entry));
            }
            CloseHandle(snapshot);
        }
    }
    return choice.window;
}

std::atomic<HWND> g_window{nullptr};
std::atomic<WNDPROC> g_originalWndProc{nullptr};

LRESULT CALLBACK FixWndProc(HWND window, UINT message, WPARAM wParam, LPARAM lParam)
{
    WNDPROC original = g_originalWndProc.load(std::memory_order_acquire);
    while (!original) {
        SwitchToThread(); // publication race immediately after subclassing
        original = g_originalWndProc.load(std::memory_order_acquire);
    }
    if (message == WM_SIZE) {
        if (wParam == SIZE_MINIMIZED)
            SetMinimizedHostLagWindowMinimized(true);
        else if (wParam == SIZE_RESTORED || wParam == SIZE_MAXIMIZED)
            SetMinimizedHostLagWindowMinimized(false);
    } else if (message == WM_NCDESTROY) {
        SetMinimizedHostLagWindowMinimized(false);
        g_window.store(nullptr, std::memory_order_release);
    }
    return CallWindowProcA(original, window, message, wParam, lParam);
}

bool InstallWindowSubclass(HWND window)
{
    if (!window || !IsWindow(window))
        return false;
    g_window.store(window, std::memory_order_release);
    g_originalWndProc.store(nullptr, std::memory_order_release);
    SetLastError(0);
    const LONG_PTR previous = SetWindowLongPtrA(
        window, GWLP_WNDPROC, reinterpret_cast<LONG_PTR>(FixWndProc));
    if (!previous) {
        g_originalWndProc.store(DefWindowProcA, std::memory_order_release);
        g_window.store(nullptr, std::memory_order_release);
        return false;
    }
    g_originalWndProc.store(reinterpret_cast<WNDPROC>(previous),
                            std::memory_order_release);
    SetMinimizedHostLagWindowMinimized(!!IsIconic(window));
    return true;
}

DWORD WINAPI Bootstrap(LPVOID)
{
    char ini[MAX_PATH]{};
    SiblingPath("cossacks_patch.ini", ini);
    const bool enabled = !ini[0] ||
        GetPrivateProfileIntA("Fixes", "MinimizedHostLag", 1, ini) != 0;
    if (!enabled)
        return 0;
    int requestedHz = ini[0] ? static_cast<int>(GetPrivateProfileIntA(
        "Fixes", "MinimizedShadowHz", 60, ini)) : 60;
    if (requestedHz < 0 || requestedHz > 1000)
        requestedHz = 60;
    const uintptr_t exeBase = reinterpret_cast<uintptr_t>(GetModuleHandleW(nullptr));
    uint32_t imageSize = 0;
    if (!ReadImageSize(exeBase, &imageSize) ||
        !MatchesKnownCallSites(exeBase, imageSize)) {
        Log("[MinimizedHostLagFix] unsupported/conflicting executable; fix disabled");
        return 0;
    }
    HWND window = nullptr;
    // Discover the main HWND before installing code hooks. The first hooked
    // invocation then sees the correct state even if the game started iconic.
    while (!(window = FindGameWindow()))
        Sleep(250);
    SetMinimizedHostLagWindowMinimized(!!IsIconic(window));
    if (!StartMinimizedHostLagFix(exeBase, imageSize, true,
                                  static_cast<uint32_t>(requestedHz), Log))
        return 0;
    // This worker only waits for the game's HWND to exist, installs the same
    // WM_SIZE subclass pattern as the research runtime, then exits. Window
    // state is never polled by a dedicated thread.
    for (;;) {
        if (window && InstallWindowSubclass(window))
            return 0;
        window = FindGameWindow();
        Sleep(250);
    }
}
} // namespace

bool StartMinimizedHostLagFix(uintptr_t exeBase, uint32_t imageSize,
                              bool enabled, uint32_t minimizedShadowHz,
                              MinimizedHostLagLog log)
{
    if (!enabled)
        return false;
    g_log = log;
    if (g_installed)
        return true;
    LARGE_INTEGER frequency{};
    if (!exeBase || !imageSize ||
        kChildTargetRva >= imageSize || kExplicitTargetRva >= imageSize ||
        kShadowVmtRva >= imageSize || kRegionVmtRva >= imageSize ||
        (minimizedShadowHz && !QueryPerformanceFrequency(&frequency))) {
        if (g_log)
            g_log("[MinimizedHostLagFix] unsupported/conflicting executable; fix disabled");
        return false;
    }
    g_exeBase = exeBase;
    g_hz = minimizedShadowHz;
    g_frequency = frequency.QuadPart;
    if (!InstallPatches(exeBase, imageSize)) {
        if (g_log)
            g_log("[MinimizedHostLagFix] unsupported/conflicting executable or installation failed; fix disabled (rollback attempted)");
        return false;
    }
    g_installed = true;
    if (g_log)
        g_log("[MinimizedHostLagFix] enabled shadowHz=%lu",
              static_cast<unsigned long>(g_hz));
    return true;
}

void SetMinimizedHostLagWindowMinimized(bool minimized)
{
    const bool previous = g_minimized.exchange(minimized, std::memory_order_acq_rel);
    if (previous != minimized)
        g_lastApprovedTick.store(0, std::memory_order_release);
}

void StartMinimizedHostLagFixModule()
{
    HANDLE worker = CreateThread(nullptr, 0, Bootstrap, nullptr, 0, nullptr);
    if (worker)
        CloseHandle(worker); // no waiting under the loader lock
}
