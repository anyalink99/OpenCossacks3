#include "../d3d9/fixes/refresh_rate_fix.cpp"

DWORD g_seenWidth = 0;
DWORD g_seenHeight = 0;
DWORD g_seenBpp = 0;
DWORD g_seenRefresh = 0;
DWORD g_exitFlags = 0;
DWORD g_seenStartupEdx = 0;
DWORD g_seenStartupEax = 0;
DWORD g_fakeProfileHz = 75;
DWORD g_fakeStringClears = 0;
char g_fakeProfileName[] = "profile";
uintptr_t g_fakeProfileNode = 0x12345678;

__declspec(naked) void FakeProfileNameGetter()
{
    __asm {
        mov eax, dword ptr [esp+4]
        mov dword ptr [eax], offset g_fakeProfileName
        ret 4
    }
}

__declspec(naked) void FakeProfileChildGetter()
{
    __asm {
        mov eax, dword ptr [g_fakeProfileNode]
        ret
    }
}

__declspec(naked) void FakeProfileFrequencyGetter()
{
    __asm {
        mov eax, dword ptr [g_fakeProfileHz]
        ret
    }
}

__declspec(naked) void FakeStringArrayClear()
{
    __asm {
        mov dword ptr [eax], 0
        inc dword ptr [g_fakeStringClears]
        ret
    }
}

__declspec(naked) void FakeStartupContinuation()
{
    __asm {
        mov dword ptr [g_seenStartupEdx], edx
        mov dword ptr [g_seenStartupEax], eax
        ret
    }
}

__declspec(naked) void InvokeStartupBridge(void*)
{
    __asm {
        mov eax, dword ptr [esp+4]
        call GameStartup_InitializeViewer_008EE5B8_RefreshBridge
        ret
    }
}

__declspec(naked) DWORD FakeConfiguredGetter()
{
    __asm {
        mov eax, 75
        ret
    }
}

__declspec(naked) DWORD InvokeConfiguredGetterBridge()
{
    __asm {
        call VideoSettings_ConfiguredRefresh_008EB85D_Bridge
        ret
    }
}

__declspec(naked) void FakeParserEntryContinuation()
{
    __asm {
        mov esp, ebp
        pop ebp
        ret
    }
}

__declspec(naked) void InvokeParserEntryBridge()
{
    __asm {
        call DMScript_GetAvailableResolutionsToActiveParser_006AEAC0_EntryBridge
        ret
    }
}

__declspec(naked) void FakeFindBestMode()
{
    __asm {
        mov dword ptr [g_seenWidth], eax
        mov dword ptr [g_seenHeight], edx
        mov dword ptr [g_seenBpp], ecx
        mov ecx, dword ptr [esp+4]
        mov dword ptr [g_seenRefresh], ecx
        xor eax, eax
        cmp ecx, 60
        je selected
        mov eax, 1
    selected:
        ret 4
    }
}

__declspec(naked) DWORD InvokeModeBridge(void*)
{
    __asm {
        push ebx
        mov ebx, dword ptr [esp+8]
        mov eax, 2560
        mov edx, 1440
        mov ecx, 32
        push 0
        call RefreshModeCallBridge
        pop ebx
        ret
    }
}

__declspec(naked) void FakeEarlyExitContinuation()
{
    __asm {
        pushfd
        pop dword ptr [g_exitFlags]
        ret
    }
}

__declspec(naked) void InvokeEarlyExitBridge(void*, DWORD)
{
    __asm {
        push ebx
        mov ebx, dword ptr [esp+8]
        mov eax, dword ptr [esp+12]
        xor edx, edx
        call RefreshEarlyExitBridge
        pop ebx
        ret
    }
}

int main()
{
    if (RuntimeLog::ParseLevel(nullptr) != RuntimeLog::Level::Error ||
        RuntimeLog::ParseLevel("unexpected") != RuntimeLog::Level::Error ||
        RuntimeLog::ParseLevel("Off") != RuntimeLog::Level::Off ||
        RuntimeLog::ParseLevel("error") != RuntimeLog::Level::Error ||
        RuntimeLog::ParseLevel("WARN") != RuntimeLog::Level::Warn ||
        RuntimeLog::ParseLevel("Info") != RuntimeLog::Level::Info ||
        RuntimeLog::ParseLevel("DEBUG") != RuntimeLog::Level::Debug ||
        RuntimeLog::ParseLevel("trace") != RuntimeLog::Level::Trace ||
        RuntimeLog::ResolveLevel(RuntimeLog::Level::Warn, "Inherit") !=
            RuntimeLog::Level::Warn ||
        RuntimeLog::ResolveLevel(RuntimeLog::Level::Error, "Trace") !=
            RuntimeLog::Level::Trace ||
        RuntimeLog::ResolveLevel(RuntimeLog::Level::Debug, "invalid") !=
            RuntimeLog::Level::Error ||
        !RuntimeLog::Allows(RuntimeLog::Level::Error,
                            RuntimeLog::Level::Error) ||
        RuntimeLog::Allows(RuntimeLog::Level::Error,
                           RuntimeLog::Level::Info) ||
        RuntimeLog::Allows(RuntimeLog::Level::Off,
                           RuntimeLog::Level::Error) ||
        !RuntimeLog::Allows(RuntimeLog::Level::Debug,
                            RuntimeLog::Level::Debug) ||
        RuntimeLog::Allows(RuntimeLog::Level::Debug,
                           RuntimeLog::Level::Trace))
        return 24;
    BYTE expectedCompare[7]{};
    ExpectedBppCompare(0x00400000, expectedCompare);
    if (memcmp(expectedCompare, kBppCompareBytes, sizeof(expectedCompare)))
        return 7;
    ExpectedBppCompare(0x00500000, expectedCompare);
    const BYTE relocatedCompare[7] = {0x3B, 0x04, 0x95, 0x70, 0x70, 0x9F, 0x00};
    if (memcmp(expectedCompare, relocatedCompare, sizeof(expectedCompare)))
        return 8;
    BYTE expectedParser[7]{};
    ExpectedParserDefault(0x00400000, expectedParser);
    if (memcmp(expectedParser, kParserDefaultBytes, sizeof(expectedParser)))
        return 9;
    ExpectedParserDefault(0x00500000, expectedParser);
    const BYTE relocatedParser[7] = {0xB1, 0x01, 0xBA, 0xBC, 0xED, 0x7A, 0x00};
    if (memcmp(expectedParser, relocatedParser, sizeof(expectedParser)))
        return 10;

    BYTE modes[40]{};
    modes[5] = 59;
    modes[15] = 60;
    modes[25] = 75;
    modes[35] = 60;
    const uint16_t width = 2560, height = 1440;
    for (unsigned index = 0; index < 4; ++index) {
        memcpy(modes + index * 10, &width, sizeof(width));
        memcpy(modes + index * 10 + 2, &height, sizeof(height));
        modes[index * 10 + 4] = 32;
    }
    uintptr_t modeTable = reinterpret_cast<uintptr_t>(modes);
    const uintptr_t modeTablePointer = reinterpret_cast<uintptr_t>(&modeTable);
    BYTE mainForm[0x300]{}, project[0x58]{}, xViewer[0x34]{};
    BYTE fullScreenViewer[0xE8]{};
    const uintptr_t base = 0x00400000;
    if (base + kMainFormClassTypeRva != 0x008EE0E0 ||
        base + kProjectClassTypeRva != 0x0070EFC4 ||
        base + kViewerClassTypeRva != 0x0057BCDC ||
        base + kFullScreenViewerClassTypeRva != 0x0057AAD0)
        return 15;
    const uintptr_t mainFormVmt = base + kMainFormClassTypeRva;
    const uintptr_t projectVmt = base + kProjectClassTypeRva;
    const uintptr_t viewerVmt = base + kViewerClassTypeRva;
    const uintptr_t fullScreenVmt = base + kFullScreenViewerClassTypeRva;
    uintptr_t mainFormPointer = reinterpret_cast<uintptr_t>(mainForm);
    const uintptr_t projectPointer = reinterpret_cast<uintptr_t>(project);
    const uintptr_t viewerPointer = reinterpret_cast<uintptr_t>(xViewer);
    const uintptr_t fullScreenPointer = reinterpret_cast<uintptr_t>(fullScreenViewer);
    memcpy(mainForm, &mainFormVmt, sizeof(mainFormVmt));
    memcpy(mainForm + 0x2FC, &projectPointer, sizeof(projectPointer));
    memcpy(project, &projectVmt, sizeof(projectVmt));
    memcpy(project + 0x54, &viewerPointer, sizeof(viewerPointer));
    memcpy(xViewer, &viewerVmt, sizeof(viewerVmt));
    memcpy(xViewer + 0x30, &fullScreenPointer, sizeof(fullScreenPointer));
    memcpy(fullScreenViewer, &fullScreenVmt, sizeof(fullScreenVmt));
    g_refreshExeBase = base;
    g_refreshMainFormGlobal = reinterpret_cast<uintptr_t>(&mainFormPointer);
    const DWORD currentRates[] = {60, 75, 72, 0};
    for (DWORD current : currentRates) {
        memcpy(fullScreenViewer + 0xE4, &current, sizeof(current));
        for (uint32_t index = 0; index < 4; ++index) {
            const bool expected = (current == 60 && index == 1) ||
                                  (current == 75 && index == 2);
            if (!!DMScript_IsCurrentModeDefault_006AEAC0(
                    modeTablePointer, index) != expected)
                return 11;
        }
    }
    DWORD current = 60;
    memcpy(fullScreenViewer + 0xE4, &current, sizeof(current));
    mainFormPointer = 0;
    if (DMScript_IsCurrentModeDefault_006AEAC0(modeTablePointer, 1))
        return 12;
    mainFormPointer = reinterpret_cast<uintptr_t>(mainForm);
    if (DMScript_IsCurrentModeDefault_006AEAC0(0, 1))
        return 13;
    const uintptr_t invalidVmt = 0;
    memcpy(fullScreenViewer, &invalidVmt, sizeof(invalidVmt));
    if (DMScript_IsCurrentModeDefault_006AEAC0(modeTablePointer, 1))
        return 14;
    memcpy(fullScreenViewer, &fullScreenVmt, sizeof(fullScreenVmt));

    g_refreshSetterEntry = reinterpret_cast<uintptr_t>(
        &TXViewer_SetRefreshRate_0057C600_TraceBridge);
    g_refreshStartupContinue = reinterpret_cast<uintptr_t>(&FakeStartupContinuation);
    g_refreshConfigGetter = reinterpret_cast<uintptr_t>(&FakeConfiguredGetter);
    g_refreshParserEntryContinue = reinterpret_cast<uintptr_t>(
        &FakeParserEntryContinuation);
    g_refreshConfiguredHz.store(0);
    current = 0;
    memcpy(fullScreenViewer + 0xE4, &current, sizeof(current));
    if (InvokeConfiguredGetterBridge() != 75 || g_refreshConfiguredHz.load() != 75)
        return 16;
    InvokeStartupBridge(xViewer);
    memcpy(&current, fullScreenViewer + 0xE4, sizeof(current));
    if (current != 75 || g_seenStartupEdx != 75 ||
        g_seenStartupEax != fullScreenPointer || g_refreshSetterCalls.load() != 1)
        return 17;
    const uint32_t parserCallsBefore = g_refreshParserCalls.load();
    InvokeParserEntryBridge();
    if (g_refreshParserCalls.load() != parserCallsBefore + 1)
        return 18;
    g_refreshConfiguredHz.store(0);
    current = 60;
    memcpy(fullScreenViewer + 0xE4, &current, sizeof(current));
    InvokeStartupBridge(xViewer);
    memcpy(&current, fullScreenViewer + 0xE4, sizeof(current));
    if (current != 60 || g_seenStartupEdx != 60)
        return 19;
    current = 0;
    memcpy(fullScreenViewer + 0xE4, &current, sizeof(current));
    InvokeStartupBridge(xViewer);
    if (g_seenStartupEdx != 0)
        return 20;

    // The saved Frequency must reach the viewer before the first parser call.
    // The real video-settings function obtains this node immediately after
    // that call; this exercises the hook's prefetch and setter path.
    g_refreshProfileNameGetter = reinterpret_cast<uintptr_t>(&FakeProfileNameGetter);
    g_refreshProfileChildGetter = reinterpret_cast<uintptr_t>(&FakeProfileChildGetter);
    g_refreshConfigGetter = reinterpret_cast<uintptr_t>(&FakeProfileFrequencyGetter);
    g_refreshStringArrayClear = reinterpret_cast<uintptr_t>(&FakeStringArrayClear);
    g_refreshProfileNameKey = reinterpret_cast<uintptr_t>("Name");
    g_refreshFrequencyKey = reinterpret_cast<uintptr_t>("Frequency");
    BYTE callerFrameStorage[0x80]{};
    const uintptr_t callerFrame = reinterpret_cast<uintptr_t>(callerFrameStorage + 0x40);
    const uintptr_t fakeRoot = 0x87654321, fakeNameSource = 0x11223344;
    memcpy(reinterpret_cast<void*>(callerFrame + 0x10), &fakeRoot, sizeof(fakeRoot));
    memcpy(reinterpret_cast<void*>(callerFrame - 8), &fakeNameSource, sizeof(fakeNameSource));
    g_fakeProfileHz = 75;
    g_refreshConfiguredHz.store(0);
    VideoSettings_InitializeBeforeParser_008EB7B2(callerFrame);
    memcpy(&current, fullScreenViewer + 0xE4, sizeof(current));
    if (current != 75 || g_refreshConfiguredHz.load() != 75 ||
        g_fakeStringClears != 1)
        return 21;
    g_fakeProfileHz = 60;
    VideoSettings_InitializeBeforeParser_008EB7B2(callerFrame);
    memcpy(&current, fullScreenViewer + 0xE4, sizeof(current));
    if (current != 60 || g_refreshConfiguredHz.load() != 60 ||
        g_fakeStringClears != 2)
        return 22;
    g_fakeProfileHz = 0;
    VideoSettings_InitializeBeforeParser_008EB7B2(callerFrame);
    memcpy(&current, fullScreenViewer + 0xE4, sizeof(current));
    if (current != 60 || g_refreshConfiguredHz.load() != 0 ||
        g_fakeStringClears != 3)
        return 23;

    alignas(4) BYTE viewer[0xE8]{};
    g_refreshFindBestMode = reinterpret_cast<uintptr_t>(&FakeFindBestMode);
    DWORD requested = 60;
    memcpy(viewer + 0xE4, &requested, sizeof(requested));
    if (InvokeModeBridge(viewer) != 0 || g_seenWidth != 2560 ||
        g_seenHeight != 1440 || g_seenBpp != 32 || g_seenRefresh != 60)
        return 1;
    requested = 75;
    memcpy(viewer + 0xE4, &requested, sizeof(requested));
    if (InvokeModeBridge(viewer) != 1 || g_seenRefresh != 75)
        return 2;

    DWORD bppTable[1] = {32};
    g_refreshBppTable = reinterpret_cast<uintptr_t>(bppTable);
    g_refreshCompareReturn = reinterpret_cast<uintptr_t>(&FakeEarlyExitContinuation);
    requested = 0; // unspecified refresh preserves the original early exit
    memcpy(viewer + 0xE4, &requested, sizeof(requested));
    InvokeEarlyExitBridge(viewer, 32);
    if (!(g_exitFlags & 0x40))
        return 3;
    InvokeEarlyExitBridge(viewer, 16);
    if (g_exitFlags & 0x40)
        return 4;

    DEVMODEA mode{};
    mode.dmSize = sizeof(mode);
    if (EnumDisplaySettingsA(nullptr, ENUM_CURRENT_SETTINGS, &mode) &&
        (mode.dmFields & DM_DISPLAYFREQUENCY) && mode.dmDisplayFrequency) {
        requested = mode.dmDisplayFrequency;
        memcpy(viewer + 0xE4, &requested, sizeof(requested));
        InvokeEarlyExitBridge(viewer, 32);
        if (!(g_exitFlags & 0x40))
            return 5;
        ++requested;
        memcpy(viewer + 0xE4, &requested, sizeof(requested));
        InvokeEarlyExitBridge(viewer, 32);
        if (g_exitFlags & 0x40)
            return 6;
    }
    return 0;
}
