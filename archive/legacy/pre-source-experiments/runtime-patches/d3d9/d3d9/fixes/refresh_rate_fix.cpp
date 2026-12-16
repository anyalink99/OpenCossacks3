#define WIN32_LEAN_AND_MEAN
#include <Windows.h>

#include <atomic>
#include <cstddef>
#include <cstdint>
#include <cstdarg>
#include <cstdio>
#include <cstring>

#include "refresh_rate_fix.h"
#include "../core/runtime_log.h"

#ifndef _M_IX86
#error The refresh-rate fix requires x86 MSVC.
#endif

extern "C" uintptr_t g_refreshSetterEntry;
extern "C" uintptr_t g_refreshConfigGetter;

namespace {
constexpr uintptr_t kImageBase = 0x00400000;
constexpr uintptr_t kModeCallRva = 0x0017B040;
constexpr uintptr_t kFindBestModeRva = 0x0017A4BC;
constexpr uintptr_t kBppCompareRva = 0x0017B08E;
constexpr uintptr_t kBppTableRva = 0x004F7070;
// DMScript_GetAvailableResolutionsToActiveParser_006AEAC0
constexpr uintptr_t kParserDefaultRva = 0x002AECEE;
constexpr uintptr_t kParserDefaultContinueRva = 0x002AECF5;
constexpr uintptr_t kParserNotDefaultRva = 0x002AECFC;
constexpr uintptr_t kParserDefaultKeyRva = 0x002AEDBC;
constexpr uintptr_t kMainFormGlobalRva = 0x00506068;
// Delphi instances point at the first virtual-method slot (class_type_va),
// which is 0x4C after the VMT block base reported by the RTTI dump.
constexpr uintptr_t kMainFormClassTypeRva = 0x004EE0E0;
constexpr uintptr_t kProjectClassTypeRva = 0x0030EFC4;
constexpr uintptr_t kViewerClassTypeRva = 0x0017BCDC;
constexpr uintptr_t kFullScreenViewerClassTypeRva = 0x0017AAD0;
constexpr uintptr_t kStartupSetRefreshRva = 0x004EEAF3;
constexpr uintptr_t kSetterEntryRva = 0x0017C600;
constexpr uintptr_t kParserEntryRva = 0x002AEAC0;
constexpr uintptr_t kConfigGetterCallRva = 0x004EB85F;
constexpr uintptr_t kConfigGetterRva = 0x00496A8C;
constexpr uintptr_t kFirstParserCallRva = 0x004EB7B2;
constexpr uintptr_t kProfileNameGetterRva = 0x00496BAC;
constexpr uintptr_t kProfileChildGetterRva = 0x004959F8;
constexpr uintptr_t kStringArrayClearRva = 0x00005424;
constexpr uintptr_t kProfileNameKeyRva = 0x004EBE48;
constexpr uintptr_t kFrequencyKeyRva = 0x004EBFF0;
constexpr BYTE kStartupSetRefreshBytes[7] = {0x33, 0xD2, 0xE8, 0x06, 0xDB, 0xC8, 0xFF};
constexpr BYTE kSetterEntryBytes[9] = {0x8B, 0x40, 0x30, 0x89, 0x90, 0xE4, 0x00, 0x00, 0x00};
constexpr BYTE kParserEntryBytes[6] = {0x55, 0x8B, 0xEC, 0x83, 0xC4, 0xEC};
constexpr BYTE kConfigGetterCallBytes[5] = {0xE8, 0x28, 0xB2, 0xFA, 0xFF};
constexpr BYTE kFirstParserCallBytes[5] = {0xE8, 0x09, 0x33, 0xDC, 0xFF};
constexpr BYTE kModeCallBytes[5] = {0xE8, 0x77, 0xF4, 0xFF, 0xFF};
constexpr BYTE kBppCompareBytes[7] = {0x3B, 0x04, 0x95, 0x70, 0x70, 0x8F, 0x00};
constexpr BYTE kParserDefaultBytes[7] = {0xB1, 0x01, 0xBA, 0xBC, 0xED, 0x6A, 0x00};

void Logf(const char* format, ...);
void Debugf(const char* format, ...);
void Tracef(const char* format, ...);
void Warnf(const char* format, ...);

uintptr_t g_refreshMainFormGlobal = 0;
uintptr_t g_refreshExeBase = 0;
std::atomic<uint64_t> g_refreshLogSequence{0};
std::atomic<uint32_t> g_refreshSetterCalls{0};
std::atomic<uint32_t> g_refreshParserCalls{0};
std::atomic<DWORD> g_refreshConfiguredHz{0};
uintptr_t g_refreshProfileNameGetter = 0;
uintptr_t g_refreshProfileChildGetter = 0;
uintptr_t g_refreshStringArrayClear = 0;
uintptr_t g_refreshProfileNameKey = 0;
uintptr_t g_refreshFrequencyKey = 0;
__declspec(thread) uint32_t g_refreshCurrentSetterCall = 0;

uint64_t NextRefreshSequence()
{
    return g_refreshLogSequence.fetch_add(1, std::memory_order_relaxed) + 1;
}

void ExpectedBppCompare(uintptr_t base, BYTE bytes[7])
{
    memcpy(bytes, kBppCompareBytes, sizeof(kBppCompareBytes));
    const uint32_t tableAddress = static_cast<uint32_t>(base + kBppTableRva);
    memcpy(bytes + 3, &tableAddress, sizeof(tableAddress));
}

void ExpectedParserDefault(uintptr_t base, BYTE bytes[7])
{
    memcpy(bytes, kParserDefaultBytes, sizeof(kParserDefaultBytes));
    const uint32_t keyAddress = static_cast<uint32_t>(base + kParserDefaultKeyRva);
    memcpy(bytes + 3, &keyAddress, sizeof(keyAddress));
}

void LogByteMismatch(const char* site, uintptr_t address,
                     const BYTE* expected, const BYTE* actual, size_t size)
{
    char wanted[3 * 9]{}, found[3 * 9]{};
    for (size_t i = 0; i < size; ++i) {
        snprintf(wanted + i * 3, sizeof(wanted) - i * 3, "%02X%s",
                 expected[i], i + 1 == size ? "" : " ");
        snprintf(found + i * 3, sizeof(found) - i * 3, "%02X%s",
                 actual[i], i + 1 == size ? "" : " ");
    }
    Logf("[RefreshRateFix] %s mismatch at VA=%08lX: expected [%s], found [%s]",
         site, static_cast<unsigned long>(address), wanted, found);
}

bool ReadBytes(uintptr_t address, void* output, size_t size)
{
    __try {
        memcpy(output, reinterpret_cast<const void*>(address), size);
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

bool WriteBytes(uintptr_t address, const BYTE* bytes, size_t size)
{
    DWORD oldProtection = 0;
    void* const target = reinterpret_cast<void*>(address);
    if (!VirtualProtect(target, size, PAGE_EXECUTE_READWRITE, &oldProtection)) {
        Logf("[RefreshRateFix] VirtualProtect failed at VA=%08lX, Win32=%lu",
             static_cast<unsigned long>(address), GetLastError());
        return false;
    }
    SIZE_T written = 0;
    const BOOL wrote = WriteProcessMemory(GetCurrentProcess(), target,
                                         bytes, size, &written);
    const DWORD writeError = wrote ? ERROR_SUCCESS : GetLastError();
    const BOOL flushed = FlushInstructionCache(GetCurrentProcess(), target, size);
    const DWORD flushError = flushed ? ERROR_SUCCESS : GetLastError();
    DWORD ignored = 0;
    const BOOL restored = VirtualProtect(target, size, oldProtection, &ignored);
    const DWORD restoreError = restored ? ERROR_SUCCESS : GetLastError();
    if (!wrote || written != size)
        Logf("[RefreshRateFix] WriteProcessMemory failed at VA=%08lX: wrote %lu/%lu, Win32=%lu",
             static_cast<unsigned long>(address), static_cast<unsigned long>(written),
             static_cast<unsigned long>(size), static_cast<unsigned long>(writeError));
    else if (!flushed)
        Logf("[RefreshRateFix] FlushInstructionCache failed at VA=%08lX, Win32=%lu",
             static_cast<unsigned long>(address), static_cast<unsigned long>(flushError));
    else if (!restored)
        Logf("[RefreshRateFix] restoring page protection failed at VA=%08lX, Win32=%lu",
             static_cast<unsigned long>(address), static_cast<unsigned long>(restoreError));
    return wrote && written == size && flushed && restored;
}

bool ImageSize(uintptr_t base, uint32_t* size)
{
    IMAGE_DOS_HEADER dos{};
    IMAGE_NT_HEADERS32 nt{};
    if (!ReadBytes(base, &dos, sizeof(dos)) || dos.e_magic != IMAGE_DOS_SIGNATURE ||
        dos.e_lfanew < 0 || dos.e_lfanew > 4096) {
        Logf("[RefreshRateFix] invalid/unreadable DOS header at base=%08lX",
             static_cast<unsigned long>(base));
        return false;
    }
    if (!ReadBytes(base + dos.e_lfanew, &nt, sizeof(nt)) ||
        nt.Signature != IMAGE_NT_SIGNATURE ||
        nt.OptionalHeader.Magic != IMAGE_NT_OPTIONAL_HDR32_MAGIC) {
        Logf("[RefreshRateFix] invalid/unreadable PE header at base=%08lX",
             static_cast<unsigned long>(base));
        return false;
    }
    if (nt.OptionalHeader.ImageBase != kImageBase) {
        Logf("[RefreshRateFix] unexpected preferred image base=%08lX (expected %08lX)",
             static_cast<unsigned long>(nt.OptionalHeader.ImageBase),
             static_cast<unsigned long>(kImageBase));
        return false;
    }
    *size = nt.OptionalHeader.SizeOfImage;
    return true;
}

bool SiblingPath(const char* name, char path[MAX_PATH])
{
    const DWORD length = GetModuleFileNameA(nullptr, path, MAX_PATH);
    if (!length || length >= MAX_PATH)
        return false;
    size_t prefix = length;
    while (prefix && path[prefix - 1] != '\\' && path[prefix - 1] != '/')
        --prefix;
    const size_t nameLength = strlen(name);
    if (!prefix || prefix + nameLength + 1 > MAX_PATH)
        return false;
    memcpy(path + prefix, name, nameLength + 1);
    return true;
}

void Log(const char* message)
{
    RuntimeLog::Write(RuntimeLog::Fix::RefreshRate,
                      RuntimeLog::Level::Error, "%s", message);
}

void Logf(const char* format, ...)
{
    va_list args;
    va_start(args, format);
    RuntimeLog::WriteV(RuntimeLog::Fix::RefreshRate,
                       RuntimeLog::Level::Error, format, args);
    va_end(args);
}

void Debugf(const char* format, ...)
{
    va_list args;
    va_start(args, format);
    RuntimeLog::WriteV(RuntimeLog::Fix::RefreshRate,
                       RuntimeLog::Level::Debug, format, args);
    va_end(args);
}

void Tracef(const char* format, ...)
{
    va_list args;
    va_start(args, format);
    RuntimeLog::WriteV(RuntimeLog::Fix::RefreshRate,
                       RuntimeLog::Level::Trace, format, args);
    va_end(args);
}

void Warnf(const char* format, ...)
{
    va_list args;
    va_start(args, format);
    RuntimeLog::WriteV(RuntimeLog::Fix::RefreshRate,
                       RuntimeLog::Level::Warn, format, args);
    va_end(args);
}

// A failed query forces mode application instead of declaring the settings equal.
int __cdecl CurrentRefreshDifference(uintptr_t viewer)
{
    DWORD requested = 0;
    if (!ReadBytes(viewer + 0xE4, &requested, sizeof(requested)))
        return 1;
    if (!requested)
        return 0;
    DEVMODEA mode{};
    mode.dmSize = sizeof(mode);
    if (!EnumDisplaySettingsA(nullptr, ENUM_CURRENT_SETTINGS, &mode) ||
        !(mode.dmFields & DM_DISPLAYFREQUENCY))
        return 1;
    return mode.dmDisplayFrequency == requested ? 0 : 1;
}

struct DMScript_ModeKey_006AEAC0 {
    uint16_t width;
    uint16_t height;
    uint8_t colorDepth;
    uint8_t refreshRate;
};
static_assert(sizeof(DMScript_ModeKey_006AEAC0) == 6);

// DMScript_GetAvailableResolutionsToActiveParser_006AEAC0: EDI points to
// Display_ModeTable and EBX is the current ten-byte entry index.
bool DMScript_ReadModeKey_006AEAC0(uintptr_t tablePointer,
                                   uint32_t modeIndex,
                                   DMScript_ModeKey_006AEAC0* mode)
{
    if (!tablePointer || modeIndex > UINT32_MAX / 10)
        return false;
    uintptr_t modeTable = 0;
    return ReadBytes(tablePointer, &modeTable, sizeof(modeTable)) && modeTable &&
        ReadBytes(modeTable + static_cast<uintptr_t>(modeIndex) * 10,
                  mode, sizeof(*mode));
}

// The parser loop starts at index 1. If the mode table contains duplicate
// 32-bpp entries, only its first exact entry may carry Default=True.
bool DMScript_IsFirstMatchingMode_006AEAC0(uintptr_t tablePointer,
                                           uint32_t modeIndex,
                                           const DMScript_ModeKey_006AEAC0& mode)
{
    for (uint32_t previous = 1; previous < modeIndex; ++previous) {
        DMScript_ModeKey_006AEAC0 earlier{};
        if (!DMScript_ReadModeKey_006AEAC0(tablePointer, previous, &earlier))
            return false;
        if (earlier.width == mode.width && earlier.height == mode.height &&
            earlier.colorDepth == mode.colorDepth &&
            earlier.refreshRate == mode.refreshRate)
            return false;
    }
    return true;
}

// TMainForm global -> TXProject (+0x2FC) -> TXViewer (+0x54) ->
// TOSWFullScreenViewer (+0x30). Read existing objects only.
bool DMScript_ReadGameSelectedRefresh_006AEAC0(DWORD* refreshRate)
{
    uintptr_t mainForm = 0, project = 0, viewer = 0;
    uintptr_t fullScreenViewer = 0, vmt = 0;
    if (!g_refreshExeBase || !g_refreshMainFormGlobal ||
        !ReadBytes(g_refreshMainFormGlobal, &mainForm, sizeof(mainForm)) ||
        !mainForm ||
        !ReadBytes(mainForm, &vmt, sizeof(vmt)) ||
        vmt != g_refreshExeBase + kMainFormClassTypeRva ||
        !ReadBytes(mainForm + 0x2FC, &project, sizeof(project)) || !project ||
        !ReadBytes(project, &vmt, sizeof(vmt)) ||
        vmt != g_refreshExeBase + kProjectClassTypeRva ||
        !ReadBytes(project + 0x54, &viewer, sizeof(viewer)) || !viewer ||
        !ReadBytes(viewer, &vmt, sizeof(vmt)) ||
        vmt != g_refreshExeBase + kViewerClassTypeRva ||
        !ReadBytes(viewer + 0x30, &fullScreenViewer, sizeof(fullScreenViewer)) ||
        !fullScreenViewer ||
        !ReadBytes(fullScreenViewer, &vmt, sizeof(vmt)) ||
        vmt != g_refreshExeBase + kFullScreenViewerClassTypeRva ||
        !ReadBytes(fullScreenViewer + 0xE4, refreshRate, sizeof(*refreshRate)))
        return false;
    return true;
}

bool TXViewer_ReadFullScreenRefresh_0057C600(uintptr_t viewer,
                                             uintptr_t* fullScreenViewer,
                                             DWORD* refreshRate)
{
    uintptr_t classType = 0, fullScreen = 0;
    if (!g_refreshExeBase || !viewer ||
        !ReadBytes(viewer, &classType, sizeof(classType)) ||
        classType != g_refreshExeBase + kViewerClassTypeRva ||
        !ReadBytes(viewer + 0x30, &fullScreen, sizeof(fullScreen)) ||
        !fullScreen ||
        !ReadBytes(fullScreen, &classType, sizeof(classType)) ||
        classType != g_refreshExeBase + kFullScreenViewerClassTypeRva ||
        !ReadBytes(fullScreen + 0xE4, refreshRate, sizeof(*refreshRate)))
        return false;
    *fullScreenViewer = fullScreen;
    return true;
}

DWORD __cdecl GameStartup_PrepareRefresh_008EE5B8(uintptr_t viewer)
{
    uintptr_t fullScreenViewer = 0;
    DWORD before = 0;
    const bool readable = TXViewer_ReadFullScreenRefresh_0057C600(
        viewer, &fullScreenViewer, &before);
    const DWORD configured = g_refreshConfiguredHz.load(std::memory_order_relaxed);
    // Preserve a value already selected by the game. The startup site's
    // original zero remains the fallback when neither source is available.
    const DWORD selected = configured ? configured : (readable ? before : 0);
    Tracef("[RefreshRateFix] seq=%llu GameStartup_InitializeViewer_008EE5B8 StartupSetRefresh viewer=%08lX fullScreenViewer=%08lX before=%lu configured=%lu EDX=%lu source=%s",
         static_cast<unsigned long long>(NextRefreshSequence()),
         static_cast<unsigned long>(viewer),
         static_cast<unsigned long>(fullScreenViewer),
         static_cast<unsigned long>(before),
         static_cast<unsigned long>(configured),
         static_cast<unsigned long>(selected),
         configured ? "profile/config" : (selected ? "viewer-preexisting" : "unavailable"));
    if (!selected)
        Tracef("[RefreshRateFix] seq=%llu configured-refresh-unavailable at startup",
             static_cast<unsigned long long>(NextRefreshSequence()));
    return selected;
}

void __cdecl GameStartup_LogRefreshResult_008EE5B8(uintptr_t fullScreenViewer)
{
    DWORD after = 0;
    const bool readable = fullScreenViewer &&
        ReadBytes(fullScreenViewer + 0xE4, &after, sizeof(after));
    Tracef("[RefreshRateFix] seq=%llu StartupSetRefresh result fullScreenViewer=%08lX after=%lu%s",
         static_cast<unsigned long long>(NextRefreshSequence()),
         static_cast<unsigned long>(fullScreenViewer),
         static_cast<unsigned long>(after), readable ? "" : " unreadable");
}

struct RefreshSetterFrame {
    uint32_t edi, esi, ebp, originalEsp, ebx, edx, ecx, eax;
    uint32_t flags, caller;
};
static_assert(offsetof(RefreshSetterFrame, caller) == 36);

void __cdecl TXViewer_LogSetRefreshBefore_0057C600(const RefreshSetterFrame* frame)
{
    const uint32_t call = g_refreshSetterCalls.fetch_add(1,
        std::memory_order_relaxed) + 1;
    g_refreshCurrentSetterCall = call;
    uintptr_t fullScreenViewer = 0;
    DWORD before = 0;
    const bool readable = TXViewer_ReadFullScreenRefresh_0057C600(
        frame->eax, &fullScreenViewer, &before);
    Tracef("[RefreshRateFix] seq=%llu TXViewer_SetRefreshRate_0057C600 #%lu caller=%08lX viewer=%08lX requested=%lu fullScreenViewer=%08lX before=%lu%s",
         static_cast<unsigned long long>(NextRefreshSequence()),
         static_cast<unsigned long>(call),
         static_cast<unsigned long>(frame->caller),
         static_cast<unsigned long>(frame->eax),
         static_cast<unsigned long>(frame->edx),
         static_cast<unsigned long>(fullScreenViewer),
         static_cast<unsigned long>(before), readable ? "" : " unreadable");
}

void __cdecl TXViewer_LogSetRefreshAfter_0057C600(const RefreshSetterFrame* frame)
{
    DWORD after = 0;
    const bool readable = frame->eax &&
        ReadBytes(frame->eax + 0xE4, &after, sizeof(after));
    Tracef("[RefreshRateFix] seq=%llu TXViewer_SetRefreshRate_0057C600 #%lu result caller=%08lX fullScreenViewer=%08lX after=%lu%s",
         static_cast<unsigned long long>(NextRefreshSequence()),
         static_cast<unsigned long>(g_refreshCurrentSetterCall),
         static_cast<unsigned long>(frame->caller),
         static_cast<unsigned long>(frame->eax),
         static_cast<unsigned long>(after), readable ? "" : " unreadable");
    if (!readable || after != frame->edx)
        Logf("[RefreshRateFix] TXViewer_SetRefreshRate_0057C600 #%lu failed: caller=%08lX requested=%lu after=%lu%s",
             static_cast<unsigned long>(g_refreshCurrentSetterCall),
             static_cast<unsigned long>(frame->caller),
             static_cast<unsigned long>(frame->edx),
             static_cast<unsigned long>(after), readable ? "" : " unreadable");
}

void __cdecl DMScript_LogParserEntry_006AEAC0()
{
    const uint32_t call = g_refreshParserCalls.fetch_add(1,
        std::memory_order_relaxed) + 1;
    DWORD refresh = 0;
    const bool readable = DMScript_ReadGameSelectedRefresh_006AEAC0(&refresh);
    uintptr_t fullScreenViewer = 0;
    if (readable) {
        // The validated chain is also used by the per-mode decision below.
        uintptr_t mainForm = 0, project = 0, viewer = 0;
        ReadBytes(g_refreshMainFormGlobal, &mainForm, sizeof(mainForm));
        ReadBytes(mainForm + 0x2FC, &project, sizeof(project));
        ReadBytes(project + 0x54, &viewer, sizeof(viewer));
        ReadBytes(viewer + 0x30, &fullScreenViewer, sizeof(fullScreenViewer));
    }
    Tracef("[RefreshRateFix] seq=%llu DMScript_GetAvailableResolutionsToActiveParser_006AEAC0 call #%lu fullScreenViewer=%08lX viewer+E4=%lu configured=%lu%s",
         static_cast<unsigned long long>(NextRefreshSequence()),
         static_cast<unsigned long>(call),
         static_cast<unsigned long>(fullScreenViewer),
         static_cast<unsigned long>(refresh),
         static_cast<unsigned long>(g_refreshConfiguredHz.load(std::memory_order_relaxed)),
         readable ? "" : " viewer-unavailable");
    if (g_refreshConfiguredHz.load(std::memory_order_relaxed) &&
        (!readable || !refresh))
        Logf("[RefreshRateFix] DMScript_GetAvailableResolutionsToActiveParser_006AEAC0 call #%lu has configured Frequency but viewer refresh is %s",
             static_cast<unsigned long>(call),
             readable ? "zero" : "unavailable");
}

void __cdecl VideoSettings_CaptureConfiguredRefresh_008EB85D(DWORD raw)
{
    const DWORD selected = raw >= 1 && raw <= 255 ? raw : 0;
    g_refreshConfiguredHz.store(selected, std::memory_order_relaxed);
    Debugf("[RefreshRateFix] seq=%llu ConfiguredRefresh source=profile/config Frequency raw=%lu selected=%lu%s",
         static_cast<unsigned long long>(NextRefreshSequence()),
         static_cast<unsigned long>(raw),
         static_cast<unsigned long>(selected),
         selected ? "" : " configured-refresh-unavailable");
    if (!selected)
        Warnf("[RefreshRateFix] configured Frequency unavailable or outside 1..255 (raw=%lu)",
              static_cast<unsigned long>(raw));
}

// Video settings resolves the selected profile node immediately after its
// first parser call. Use those same game getters beforehand so the first
// enumeration sees the saved Frequency, without reading Windows timing or
// guessing a profile.cfg path. The temporary Delphi string is released with
// the game's own AnsiString cleanup routine.
void __cdecl VideoSettings_InitializeBeforeParser_008EB7B2(uintptr_t callerFrame)
{
    uintptr_t profileRoot = 0, nameSource = 0;
    if (!ReadBytes(callerFrame + 0x10, &profileRoot, sizeof(profileRoot)) ||
        !ReadBytes(callerFrame - 8, &nameSource, sizeof(nameSource)) ||
        !profileRoot || !nameSource) {
        g_refreshConfiguredHz.store(0, std::memory_order_relaxed);
        Debugf("[RefreshRateFix] seq=%llu ConfiguredRefresh source=video-settings-profile configured-refresh-unavailable (profile node unavailable)",
             static_cast<unsigned long long>(NextRefreshSequence()));
        return;
    }

    uintptr_t name = 0, profileNode = 0;
    DWORD raw = 0;
    const uintptr_t nameGetter = g_refreshProfileNameGetter;
    const uintptr_t childGetter = g_refreshProfileChildGetter;
    const uintptr_t intGetter = g_refreshConfigGetter;
    const uintptr_t clearString = g_refreshStringArrayClear;
    const uintptr_t nameKey = g_refreshProfileNameKey;
    const uintptr_t frequencyKey = g_refreshFrequencyKey;
    __asm {
        lea eax, name
        push eax
        xor ecx, ecx
        mov edx, nameKey
        mov eax, nameSource
        call nameGetter
        mov edx, name
        mov eax, profileRoot
        call childGetter
        mov profileNode, eax
    }
    if (profileNode) {
        __asm {
            xor ecx, ecx
            mov edx, frequencyKey
            mov eax, profileNode
            call intGetter
            mov raw, eax
        }
    }
    __asm {
        lea eax, name
        mov edx, 1
        call clearString
    }
    const DWORD selected = raw >= 1 && raw <= 255 ? raw : 0;
    g_refreshConfiguredHz.store(selected, std::memory_order_relaxed);
    Debugf("[RefreshRateFix] seq=%llu ConfiguredRefresh source=video-settings-profile Frequency raw=%lu selected=%lu%s",
         static_cast<unsigned long long>(NextRefreshSequence()),
         static_cast<unsigned long>(raw),
         static_cast<unsigned long>(selected),
         selected ? "" : " configured-refresh-unavailable");
    if (!selected) {
        Warnf("[RefreshRateFix] selected profile Frequency unavailable or outside 1..255 (raw=%lu)",
              static_cast<unsigned long>(raw));
        return;
    }

    uintptr_t mainForm = 0, project = 0, viewer = 0, classType = 0;
    uintptr_t fullScreenViewer = 0;
    if (!ReadBytes(g_refreshMainFormGlobal, &mainForm, sizeof(mainForm)) ||
        !mainForm || !ReadBytes(mainForm, &classType, sizeof(classType)) ||
        classType != g_refreshExeBase + kMainFormClassTypeRva ||
        !ReadBytes(mainForm + 0x2FC, &project, sizeof(project)) ||
        !project || !ReadBytes(project, &classType, sizeof(classType)) ||
        classType != g_refreshExeBase + kProjectClassTypeRva ||
        !ReadBytes(project + 0x54, &viewer, sizeof(viewer)) || !viewer) {
        Logf("[RefreshRateFix] seq=%llu pre-parser refresh initialization skipped: TXViewer unavailable",
             static_cast<unsigned long long>(NextRefreshSequence()));
        return;
    }
    DWORD before = 0;
    if (!TXViewer_ReadFullScreenRefresh_0057C600(viewer,
                                                  &fullScreenViewer, &before)) {
        Logf("[RefreshRateFix] seq=%llu pre-parser refresh initialization skipped: TOSWFullScreenViewer unavailable",
             static_cast<unsigned long long>(NextRefreshSequence()));
        return;
    }
    if (before != selected) {
        const uintptr_t setter = g_refreshSetterEntry;
        __asm {
            mov eax, viewer
            mov edx, selected
            call setter
        }
    }
    DWORD after = 0;
    const bool readable = TXViewer_ReadFullScreenRefresh_0057C600(
        viewer, &fullScreenViewer, &after);
    Debugf("[RefreshRateFix] seq=%llu pre-parser refresh initialization viewer=%08lX fullScreenViewer=%08lX before=%lu configured=%lu after=%lu%s",
         static_cast<unsigned long long>(NextRefreshSequence()),
         static_cast<unsigned long>(viewer),
         static_cast<unsigned long>(fullScreenViewer),
         static_cast<unsigned long>(before),
         static_cast<unsigned long>(selected),
         static_cast<unsigned long>(after), readable ? "" : " unreadable");
    if (!readable || after != selected)
        Logf("[RefreshRateFix] pre-parser refresh initialization failed: viewer=%08lX configured=%lu after=%lu%s",
             static_cast<unsigned long>(viewer),
             static_cast<unsigned long>(selected),
             static_cast<unsigned long>(after), readable ? "" : " unreadable");
}

int __cdecl DMScript_IsCurrentModeDefault_006AEAC0(uintptr_t tablePointer,
                                                    uint32_t modeIndex)
{
    DMScript_ModeKey_006AEAC0 mode{};
    const bool haveMode = DMScript_ReadModeKey_006AEAC0(
        tablePointer, modeIndex, &mode);
    DWORD gameRefresh = 0;
    const bool haveViewer = DMScript_ReadGameSelectedRefresh_006AEAC0(&gameRefresh);
    const bool allow = haveMode && haveViewer && gameRefresh != 0 &&
        mode.refreshRate == gameRefresh &&
        DMScript_IsFirstMatchingMode_006AEAC0(tablePointer, modeIndex, mode);
    Tracef("[RefreshRateFix] seq=%llu DMScript_GetAvailableResolutionsToActiveParser_006AEAC0: mode=%lu %ux%u@%u viewer+E4=%lu Default=%u%s%s",
         static_cast<unsigned long long>(NextRefreshSequence()),
         static_cast<unsigned long>(modeIndex),
         static_cast<unsigned>(mode.width), static_cast<unsigned>(mode.height),
         static_cast<unsigned>(mode.refreshRate),
         static_cast<unsigned long>(gameRefresh),
         allow ? 1u : 0u,
         haveMode ? "" : " mode-unavailable",
         haveViewer ? "" : " viewer-unavailable");
    return allow ? 1 : 0;
}

} // namespace

extern "C" uintptr_t g_refreshFindBestMode = 0;
extern "C" uintptr_t g_refreshBppTable = 0;
extern "C" uintptr_t g_refreshCompareReturn = 0;
extern "C" uintptr_t g_refreshParserDefaultKey = 0;
extern "C" uintptr_t g_refreshParserDefaultContinue = 0;
extern "C" uintptr_t g_refreshParserNotDefault = 0;
extern "C" uintptr_t g_refreshStartupContinue = 0;
extern "C" uintptr_t g_refreshSetterEntry = 0;
extern "C" uintptr_t g_refreshParserEntryContinue = 0;
extern "C" uintptr_t g_refreshConfigGetter = 0;
extern "C" uintptr_t g_refreshParserEntry = 0;

__declspec(naked) void GameStartup_InitializeViewer_008EE5B8_RefreshBridge()
{
    __asm {
        pushfd
        pushad
        push dword ptr [esp+28]
        call GameStartup_PrepareRefresh_008EE5B8
        add esp, 4
        mov dword ptr [esp+20], eax
        popad
        popfd
        push ecx
        xor ecx, ecx
        pop ecx
        call dword ptr [g_refreshSetterEntry]
        pushfd
        pushad
        push dword ptr [esp+28]
        call GameStartup_LogRefreshResult_008EE5B8
        add esp, 4
        popad
        popfd
        jmp dword ptr [g_refreshStartupContinue]
    }
}

__declspec(naked) void TXViewer_SetRefreshRate_0057C600_TraceBridge()
{
    __asm {
        pushfd
        pushad
        lea eax, [esp]
        push eax
        call TXViewer_LogSetRefreshBefore_0057C600
        add esp, 4
        popad
        popfd
        mov eax, dword ptr [eax+30h]
        mov dword ptr [eax+0E4h], edx
        pushfd
        pushad
        lea eax, [esp]
        push eax
        call TXViewer_LogSetRefreshAfter_0057C600
        add esp, 4
        popad
        popfd
        ret
    }
}

__declspec(naked) void DMScript_GetAvailableResolutionsToActiveParser_006AEAC0_EntryBridge()
{
    __asm {
        push ebp
        mov ebp, esp
        add esp, -14h
        pushfd
        pushad
        call DMScript_LogParserEntry_006AEAC0
        popad
        popfd
        jmp dword ptr [g_refreshParserEntryContinue]
    }
}

__declspec(naked) void VideoSettings_ConfiguredRefresh_008EB85D_Bridge()
{
    __asm {
        call dword ptr [g_refreshConfigGetter]
        pushfd
        pushad
        push dword ptr [esp+28]
        call VideoSettings_CaptureConfiguredRefresh_008EB85D
        add esp, 4
        popad
        popfd
        ret
    }
}

__declspec(naked) void VideoSettings_FirstParserCall_008EB7B2_Bridge()
{
    __asm {
        pushfd
        pushad
        push dword ptr [esp+8]
        call VideoSettings_InitializeBeforeParser_008EB7B2
        add esp, 4
        popad
        popfd
        call dword ptr [g_refreshParserEntry]
        ret
    }
}

// Entry stack: caller return, then the game's PUSH 0. Replace only that
// argument; EAX/EDX/ECX and flags reach FindBestMode exactly as before.
__declspec(naked) void RefreshModeCallBridge()
{
    __asm {
        push ecx
        mov ecx, dword ptr [ebx+0E4h]
        mov dword ptr [esp+8], ecx
        pop ecx
        jmp dword ptr [g_refreshFindBestMode]
    }
}

// Replays the displaced BPP comparison, then clears ZF when the requested
// frequency differs. The original JE at 0057B095 remains in charge of exit.
__declspec(naked) void RefreshEarlyExitBridge()
{
    __asm {
        push ecx
        mov ecx, dword ptr [g_refreshBppTable]
        cmp eax, dword ptr [ecx+edx*4]
        pop ecx
        jne done
        pushad
        push ebx
        call CurrentRefreshDifference
        add esp, 4
        test eax, eax
        popad
    done:
        jmp dword ptr [g_refreshCompareReturn]
    }
}

// The original width and height checks have already succeeded. Preserve all
// registers while reading the game's selected refresh rate, then replay the
// displaced parser key setup only for an exact mode refresh match.
__declspec(naked) void DMScript_GetAvailableResolutionsToActiveParser_006AEAC0_DefaultBridge()
{
    __asm {
        pushad
        push ebx
        push edi
        call DMScript_IsCurrentModeDefault_006AEAC0
        add esp, 8
        test eax, eax
        popad
        jz notDefault
        mov cl, 1
        mov edx, dword ptr [g_refreshParserDefaultKey]
        jmp dword ptr [g_refreshParserDefaultContinue]
    notDefault:
        jmp dword ptr [g_refreshParserNotDefault]
    }
}

namespace {
bool Install(uintptr_t base, uint32_t imageSize)
{
    if (kFindBestModeRva >= imageSize ||
        kBppTableRva + sizeof(DWORD) > imageSize ||
        kParserNotDefaultRva >= imageSize || kParserDefaultKeyRva >= imageSize ||
        kMainFormGlobalRva + sizeof(DWORD) > imageSize ||
        kMainFormClassTypeRva >= imageSize ||
        kProjectClassTypeRva >= imageSize ||
        kViewerClassTypeRva >= imageSize ||
        kFullScreenViewerClassTypeRva >= imageSize ||
        kConfigGetterRva >= imageSize ||
        kProfileNameGetterRva >= imageSize ||
        kProfileChildGetterRva >= imageSize ||
        kStringArrayClearRva >= imageSize ||
        kProfileNameKeyRva >= imageSize ||
        kFrequencyKeyRva >= imageSize) {
        Logf("[RefreshRateFix] hook RVA outside image: base=%08lX size=%08lX",
             static_cast<unsigned long>(base), static_cast<unsigned long>(imageSize));
        return false;
    }
    BYTE expectedCompare[sizeof(kBppCompareBytes)]{};
    BYTE expectedParser[sizeof(kParserDefaultBytes)]{};
    ExpectedBppCompare(base, expectedCompare);
    ExpectedParserDefault(base, expectedParser);

    struct Site {
        const char* name;
        uintptr_t rva;
        const BYTE* expected;
        size_t size;
        uintptr_t bridge;
        BYTE opcode;
    };
    const Site sites[] = {
        {"TXViewer_SetRefreshRate_0057C600 entry", kSetterEntryRva,
         kSetterEntryBytes, sizeof(kSetterEntryBytes),
         reinterpret_cast<uintptr_t>(&TXViewer_SetRefreshRate_0057C600_TraceBridge), 0xE9},
        {"GameStartup_InitializeViewer_008EE5B8 startup refresh", kStartupSetRefreshRva,
         kStartupSetRefreshBytes, sizeof(kStartupSetRefreshBytes),
         reinterpret_cast<uintptr_t>(&GameStartup_InitializeViewer_008EE5B8_RefreshBridge), 0xE9},
        {"video settings configured Frequency getter", kConfigGetterCallRva,
         kConfigGetterCallBytes, sizeof(kConfigGetterCallBytes),
         reinterpret_cast<uintptr_t>(&VideoSettings_ConfiguredRefresh_008EB85D_Bridge), 0xE8},
        {"video settings first parser call", kFirstParserCallRva,
         kFirstParserCallBytes, sizeof(kFirstParserCallBytes),
         reinterpret_cast<uintptr_t>(&VideoSettings_FirstParserCall_008EB7B2_Bridge), 0xE8},
        {"DMScript_GetAvailableResolutionsToActiveParser_006AEAC0 entry", kParserEntryRva,
         kParserEntryBytes, sizeof(kParserEntryBytes),
         reinterpret_cast<uintptr_t>(&DMScript_GetAvailableResolutionsToActiveParser_006AEAC0_EntryBridge), 0xE9},
        {"DMScript_GetAvailableResolutionsToActiveParser_006AEAC0 Default", kParserDefaultRva,
         expectedParser, sizeof(expectedParser),
         reinterpret_cast<uintptr_t>(&DMScript_GetAvailableResolutionsToActiveParser_006AEAC0_DefaultBridge), 0xE9},
        {"Display_FindBestMode_0057A4BC call", kModeCallRva,
         kModeCallBytes, sizeof(kModeCallBytes),
         reinterpret_cast<uintptr_t>(&RefreshModeCallBridge), 0xE8},
        {"Display_ApplyFullScreenSettings_0057B014 BPP compare", kBppCompareRva,
         expectedCompare, sizeof(expectedCompare),
         reinterpret_cast<uintptr_t>(&RefreshEarlyExitBridge), 0xE9}
    };
    for (const Site& site : sites) {
        if (site.rva + site.size > imageSize) {
            Logf("[RefreshRateFix] %s outside image at VA=%08lX size=%08lX",
                 site.name, static_cast<unsigned long>(base + site.rva),
                 static_cast<unsigned long>(imageSize));
            return false;
        }
        BYTE actual[9]{};
        if (!ReadBytes(base + site.rva, actual, site.size)) {
            Logf("[RefreshRateFix] cannot read %s at VA=%08lX",
                 site.name, static_cast<unsigned long>(base + site.rva));
            return false;
        }
        if (memcmp(actual, site.expected, site.size)) {
            LogByteMismatch(site.name, base + site.rva,
                            site.expected, actual, site.size);
            return false;
        }
    }

    g_refreshFindBestMode = base + kFindBestModeRva;
    g_refreshBppTable = base + kBppTableRva;
    g_refreshCompareReturn = base + kBppCompareRva + sizeof(kBppCompareBytes);
    g_refreshParserDefaultKey = base + kParserDefaultKeyRva;
    g_refreshParserDefaultContinue = base + kParserDefaultContinueRva;
    g_refreshParserNotDefault = base + kParserNotDefaultRva;
    g_refreshStartupContinue = base + kStartupSetRefreshRva + sizeof(kStartupSetRefreshBytes);
    g_refreshSetterEntry = base + kSetterEntryRva;
    g_refreshParserEntryContinue = base + kParserEntryRva + sizeof(kParserEntryBytes);
    g_refreshConfigGetter = base + kConfigGetterRva;
    g_refreshParserEntry = base + kParserEntryRva;
    g_refreshProfileNameGetter = base + kProfileNameGetterRva;
    g_refreshProfileChildGetter = base + kProfileChildGetterRva;
    g_refreshStringArrayClear = base + kStringArrayClearRva;
    g_refreshProfileNameKey = base + kProfileNameKeyRva;
    g_refreshFrequencyKey = base + kFrequencyKeyRva;
    g_refreshExeBase = base;
    g_refreshMainFormGlobal = base + kMainFormGlobalRva;

    size_t installed = 0;
    for (; installed < sizeof(sites) / sizeof(sites[0]); ++installed) {
        const Site& site = sites[installed];
        BYTE patch[9] = {site.opcode};
        const uint32_t relative = static_cast<uint32_t>(
            site.bridge - (base + site.rva + 5));
        memcpy(patch + 1, &relative, sizeof(relative));
        for (size_t i = 5; i < site.size; ++i)
            patch[i] = 0x90;
        if (!WriteBytes(base + site.rva, patch, site.size)) {
            Logf("[RefreshRateFix] installation failed: %s at VA=%08lX",
                 site.name, static_cast<unsigned long>(base + site.rva));
            BYTE actual[9]{};
            if (ReadBytes(base + site.rva, actual, site.size))
                LogByteMismatch(site.name, base + site.rva,
                                site.expected, actual, site.size);
            if (!WriteBytes(base + site.rva, site.expected, site.size))
                Logf("[RefreshRateFix] rollback failed: %s", site.name);
            break;
        }
    }
    if (installed != sizeof(sites) / sizeof(sites[0])) {
        while (installed) {
            const Site& site = sites[--installed];
            if (!WriteBytes(base + site.rva, site.expected, site.size))
                Logf("[RefreshRateFix] rollback failed: %s", site.name);
        }
        return false;
    }
    RuntimeLog::Write(RuntimeLog::Fix::RefreshRate, RuntimeLog::Level::Info,
        "[RefreshRateFix] startup refresh initialization hook installed");
    RuntimeLog::Write(RuntimeLog::Fix::RefreshRate, RuntimeLog::Level::Info,
        "[RefreshRateFix] video settings pre-parser Frequency hook installed");
    RuntimeLog::Write(RuntimeLog::Fix::RefreshRate, RuntimeLog::Level::Info,
        "[RefreshRateFix] TXViewer_SetRefreshRate_0057C600 trace hook installed");
    RuntimeLog::Write(RuntimeLog::Fix::RefreshRate, RuntimeLog::Level::Info,
        "[RefreshRateFix] parser Default hook installed");
    return true;
}

DWORD WINAPI Bootstrap(LPVOID)
{
    RuntimeLog::Start();
    char ini[MAX_PATH]{};
    const bool haveIniPath = SiblingPath("cossacks_patch.ini", ini);
    if (haveIniPath && !GetPrivateProfileIntA("Fixes", "RefreshRate", 1, ini)) {
        RuntimeLog::Write(RuntimeLog::Fix::RefreshRate, RuntimeLog::Level::Info,
            "[RefreshRateFix] disabled by [Fixes] RefreshRate=0");
        return 0;
    }
    const uintptr_t base = reinterpret_cast<uintptr_t>(GetModuleHandleW(nullptr));
    uint32_t imageSize = 0;
    if (!base)
        Log("[RefreshRateFix] GetModuleHandleW(NULL) failed");
    else if (ImageSize(base, &imageSize) && Install(base, imageSize))
        RuntimeLog::Write(RuntimeLog::Fix::RefreshRate, RuntimeLog::Level::Info,
            "[RefreshRateFix] enabled: mode selection, refresh-only application, and parser Default hooks installed");
    return 0;
}
} // namespace

void StartRefreshRateFixModule()
{
    HANDLE worker = CreateThread(nullptr, 0, Bootstrap, nullptr, 0, nullptr);
    if (worker)
        CloseHandle(worker);
    else
        RuntimeLog::Write(RuntimeLog::Fix::RefreshRate, RuntimeLog::Level::Error,
            "[RefreshRateFix] could not start bootstrap thread (Win32=%lu)",
            GetLastError());
}
