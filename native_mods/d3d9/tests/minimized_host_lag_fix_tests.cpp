#include "../d3d9/fixes/minimized_host_lag_fix.cpp"

uint32_t g_seenSelf = 0;
uint32_t g_seenContext = 0;
uint32_t g_seenEntryFlags = 0;
uint32_t g_seenReturnFlags = 0;
uint32_t g_childCalls = 0;

__declspec(naked) void FakeExplicitTarget()
{
    __asm {
        mov dword ptr [g_seenSelf], eax
        mov dword ptr [g_seenContext], edx
        pushfd
        pop ecx
        mov dword ptr [g_seenEntryFlags], ecx
        mov eax, 12345678h
        stc
        ret
    }
}

__declspec(naked) uint32_t InvokeExplicitBridge(uintptr_t, uintptr_t)
{
    __asm {
        mov eax, dword ptr [esp+4]
        mov edx, dword ptr [esp+8]
        clc
        call ExplicitBridge
        pushfd
        pop ecx
        mov dword ptr [g_seenReturnFlags], ecx
        ret
    }
}

__declspec(naked) void FakeChildTarget()
{
    __asm {
        mov dword ptr [g_seenSelf], eax
        mov dword ptr [g_seenContext], edx
        pushfd
        pop ecx
        mov dword ptr [g_seenEntryFlags], ecx
        inc dword ptr [g_childCalls]
        mov eax, 87654321h
        stc
        ret
    }
}

__declspec(naked) uint32_t InvokeChildBridge(uintptr_t, uintptr_t)
{
    __asm {
        mov eax, dword ptr [esp+4]
        mov edx, dword ptr [esp+8]
        clc
        call ChildBridge
        pushfd
        pop ecx
        mov dword ptr [g_seenReturnFlags], ecx
        ret
    }
}

int main()
{
    const uint32_t dimension[2] = {64, 128};
    Bounds narrow{{5, 8, 20, 40}};
    Bounds full{{0, 0, 63, 127}};
    Bounds invalid{{5, 8, 64, 40}};
    if (!BoundsValid(narrow, dimension) || FullGrid(narrow, dimension) ||
        !FullGrid(full, dimension) || BoundsValid(invalid, dimension))
        return 1;
    const uint32_t dimension320[2] = {320, 320};
    Bounds full320{{0, 0, 319, 319}};
    if (!FullGrid(full320, dimension320) || FullGrid(full320, dimension))
        return 2;

    RegionSnapshot before{0x1111, 0x2222, {64, 128}, narrow};
    RegionSnapshot cached = before;
    cached.bounds.value[0] = 7;
    Bounds candidate{};
    if (!SelectCandidate(before, true, cached, true, &candidate) ||
        memcmp(&candidate, &narrow, sizeof(Bounds)) != 0)
        return 3; // same-invocation narrow bounds have priority
    before.bounds = full;
    if (!SelectCandidate(before, false, cached, true, &candidate) ||
        candidate.value[0] != 7)
        return 4;
    cached.region = 0x3333;
    if (SelectCandidate(before, false, cached, true, &candidate))
        return 5;
    cached = before;
    if (SelectCandidate(before, false, cached, true, &candidate))
        return 6; // a full-grid cache is never a candidate
    RegionSnapshot after = before;
    after.bounds = narrow;
    if (ShouldRestore(before, true, after, true) ||
        ShouldRestore(before, true, before, false))
        return 7;
    after.bounds = full;
    after.region = 0x3333;
    if (ShouldRestore(before, true, after, true))
        return 8;

    // Synthetic x86 objects exercise guarded VMT/field reads and the actual
    // post-pass write, including the cache fallback and identity guard.
    alignas(4) BYTE shadow[0x1B0]{};
    alignas(4) BYTE region[0xE0]{};
    alignas(4) BYTE otherRegion[0xE0]{};
    g_exeBase = 0x00400000;
    const uint32_t shadowVmt = static_cast<uint32_t>(g_exeBase + kShadowVmtRva);
    const uint32_t regionVmt = static_cast<uint32_t>(g_exeBase + kRegionVmtRva);
    const uint32_t regionPointer = static_cast<uint32_t>(reinterpret_cast<uintptr_t>(region));
    memcpy(shadow, &shadowVmt, 4);
    memcpy(shadow + 0x1A4, &regionPointer, 4);
    memcpy(region, &regionVmt, 4);
    memcpy(region + 0xA4, dimension, sizeof(dimension));
    memcpy(region + 0xC8, &narrow, sizeof(narrow));
    const uintptr_t self = reinterpret_cast<uintptr_t>(shadow);
    g_minimized.store(false);
    g_hz = 0;
    if (!ChildBefore(self) || !g_cacheValid)
        return 9;
    PassContext pass{};
    ExplicitBefore(self, &pass);
    memcpy(region + 0xC8, &full, sizeof(full));
    SetMinimizedHostLagWindowMinimized(true);
    ExplicitAfter(&pass);
    if (memcmp(region + 0xC8, &narrow, sizeof(narrow)) != 0 ||
        g_restores.load() != 1)
        return 10;

    memcpy(region + 0xC8, &full, sizeof(full));
    ExplicitBefore(self, &pass); // pre-pass is full: use cached narrow bounds
    ExplicitAfter(&pass);
    if (memcmp(region + 0xC8, &narrow, sizeof(narrow)) != 0 ||
        g_restores.load() != 2)
        return 11;

    memcpy(region + 0xC8, &full, sizeof(full));
    ExplicitBefore(self, &pass);
    const uint32_t otherPointer = static_cast<uint32_t>(
        reinterpret_cast<uintptr_t>(otherRegion));
    memcpy(otherRegion, &regionVmt, 4);
    memcpy(otherRegion + 0xA4, dimension, sizeof(dimension));
    memcpy(otherRegion + 0xC8, &full, sizeof(full));
    memcpy(shadow + 0x1A4, &otherPointer, 4);
    ExplicitAfter(&pass);
    if (memcmp(otherRegion + 0xC8, &full, sizeof(full)) != 0 ||
        g_restores.load() != 2)
        return 12;

    memcpy(shadow + 0x1A4, &regionPointer, 4);
    memcpy(region + 0xC8, &narrow, sizeof(narrow));
    g_hostLagExplicitTarget = reinterpret_cast<uintptr_t>(&FakeExplicitTarget);
    const uintptr_t context = 0x13572468;
    if (InvokeExplicitBridge(self, context) != 0x12345678 ||
        g_seenSelf != self || g_seenContext != context ||
        (g_seenEntryFlags & 1) != 0 || (g_seenReturnFlags & 1) == 0)
        return 20;

    g_hostLagChildTarget = reinterpret_cast<uintptr_t>(&FakeChildTarget);
    SetMinimizedHostLagWindowMinimized(false);
    if (InvokeChildBridge(self, context) != 0x87654321 ||
        g_childCalls != 1 || g_seenSelf != self || g_seenContext != context ||
        (g_seenEntryFlags & 1) != 0 || (g_seenReturnFlags & 1) == 0)
        return 21;

    g_hz = 0;
    if (!ThrottleAllowsChild())
        return 13;
    g_hz = 60;
    LARGE_INTEGER frequency{};
    if (!QueryPerformanceFrequency(&frequency))
        return 14;
    g_frequency = frequency.QuadPart;
    g_lastApprovedTick.store(0);
    SetMinimizedHostLagWindowMinimized(true);
    if (!ThrottleAllowsChild() || ThrottleAllowsChild())
        return 15;
    SetMinimizedHostLagWindowMinimized(false);
    if (!ThrottleAllowsChild() || g_lastApprovedTick.load() != 0)
        return 16;

    // Signature failure must reject both sites before changing the first.
    constexpr SIZE_T imageSize = 0x00500000;
    BYTE* image = static_cast<BYTE*>(VirtualAlloc(nullptr, imageSize,
        MEM_RESERVE | MEM_COMMIT, PAGE_EXECUTE_READWRITE));
    if (!image)
        return 17;
    memcpy(image + kChildCallRva, kChildCall, 5);
    if (InstallPatches(reinterpret_cast<uintptr_t>(image), imageSize) ||
        memcmp(image + kChildCallRva, kChildCall, 5) != 0)
        return 18;
    memcpy(image + kExplicitCallRva, kExplicitCall, 5);
    if (!InstallPatches(reinterpret_cast<uintptr_t>(image), imageSize) ||
        image[kChildCallRva] != 0xE8 || image[kExplicitCallRva] != 0xE8 ||
        memcmp(image + kChildCallRva, kChildCall, 5) == 0 ||
        memcmp(image + kExplicitCallRva, kExplicitCall, 5) == 0)
        return 19;
    VirtualFree(image, 0, MEM_RELEASE);
    return 0;
}
