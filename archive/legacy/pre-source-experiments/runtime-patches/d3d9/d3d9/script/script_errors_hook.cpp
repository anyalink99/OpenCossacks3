#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <Windows.h>

#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <memory>
#include <new>
#include <string>
#include <utility>

#include "script_errors_hook.h"
#include "script_error_window.h"

#ifndef _M_IX86
#error The Cossacks 3 hooks require an x86 MSVC build.
#endif

namespace {
constexpr DWORD kReportRva = 0x00134ED0;
constexpr DWORD kDetailedRva = 0x00464D1A;
constexpr DWORD kGetScriptRva = 0x00305944;
constexpr DWORD kClearStringRva = 0x00005400;
constexpr DWORD kFormatLogRva = 0x004CEC54;
constexpr DWORD kErrorFormatRva = 0x00464D4C;
constexpr DWORD kFrameworkErrorRva = 0x0030915F;
constexpr DWORD kFrameworkErrorFormatRva = 0x0030942C;
constexpr DWORD kMaxSourceLength = 16 * 1024 * 1024;
constexpr BYTE kReportBytes[5] = {0x55, 0x8B, 0xEC, 0x6A, 0x00};
constexpr BYTE kDetailedBytes[5] = {0x33, 0xC0, 0x5A, 0x59, 0x59};

// Delphi static AnsiString: refcount, byte length, then the text.
struct StaticAnsiString {
    LONG refCount;
    DWORD length;
    char text[14];
};
const StaticAnsiString kSourceFormat = {-1, 13, "Source %d: %s"};

struct CapturedSource {
    const char* source;
    DWORD length;
    int line;
    int column;
    bool valid;
};

CapturedSource g_capture{};
uintptr_t g_moduleBase = 0;
bool g_windowShown = false; // Suppress repeated unit diagnostics in a cascade.
bool g_frameworkWindowShown = false;

struct VarRec {
    const void* value;
    DWORD type;
};

// This routine has no C++ objects with destructors, so MSVC SEH can catch a
// stale game pointer without allowing an access violation to escape the hook.
bool CopyGameMemory(void* destination, const void* source, size_t length)
{
    __try {
        memcpy(destination, source, length);
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

bool ReadGameDword(const void* address, DWORD* result)
{
    return CopyGameMemory(result, address, sizeof(*result));
}

void* GameAddress(DWORD rva)
{
    return reinterpret_cast<void*>(g_moduleBase + rva);
}

// The following wrappers reproduce the exact register/stack convention used
// by patches/script_errors.asm. Delphi's callees clean their stack arguments.
void* GetDMScript()
{
    void* result;
    void* function = GameAddress(kGetScriptRva);
    __asm {
        mov esi, function
        call esi
        mov result, eax
    }
    return result;
}

int ErrorCount(void* list)
{
    int result;
    __asm {
        mov eax, list
        mov edx, [eax]
        call dword ptr [edx+14h]
        mov result, eax
    }
    return result;
}

void GetError(void* list, int index, char** result)
{
    __asm {
        mov eax, list
        mov edx, index
        mov ecx, result
        mov edi, [eax]
        call dword ptr [edi+0Ch]
    }
}

void ClearString(char** value)
{
    void* function = GameAddress(kClearStringRva);
    __asm {
        mov eax, value
        mov esi, function
        call esi
    }
}

void FormatLog(const char* format, VarRec* args, int highIndex)
{
    char* formatted = nullptr;
    void* function = GameAddress(kFormatLogRva);
    __asm {
        lea eax, formatted
        push eax
        mov eax, format
        mov edx, args
        mov ecx, highIndex
        mov esi, function
        call esi
    }
    ClearString(&formatted);
}

std::string CopyDelphiString(const char* value)
{
    if (!value)
        return {};
    DWORD length = 0;
    if (!ReadGameDword(value - 4, &length) || length > 64 * 1024)
        return {};
    std::string copy(length, '\0');
    if (length && !CopyGameMemory(&copy[0], value, length))
        return {};
    return copy;
}

bool SnapshotFrameworkSource(void* script, std::string* snapshot)
{
    DWORD sourceAddress = 0, length = 0;
    if (!script || !ReadGameDword(static_cast<const BYTE*>(script) + 0x90, &sourceAddress) ||
        !sourceAddress ||
        !ReadGameDword(reinterpret_cast<const void*>(static_cast<uintptr_t>(sourceAddress) - 4), &length) ||
        !length || length > kMaxSourceLength)
        return false;
    snapshot->resize(length);
    if (!CopyGameMemory(&(*snapshot)[0], reinterpret_cast<const void*>(static_cast<uintptr_t>(sourceAddress)), length)) {
        snapshot->clear();
        return false;
    }
    return true;
}

bool SnapshotSource(std::string* snapshot, int* line)
{
    const CapturedSource saved = g_capture;
    if (!saved.valid || !saved.source || !saved.length ||
        saved.length > kMaxSourceLength || saved.line < 0)
        return false;
    snapshot->resize(saved.length);
    if (!CopyGameMemory(&(*snapshot)[0], saved.source, saved.length)) {
        snapshot->clear();
        return false;
    }
    *line = saved.line;
    return true;
}

struct SourceLine { size_t begin; size_t end; size_t next; };

SourceLine ReadLine(const std::string& source, size_t begin)
{
    size_t end = begin;
    while (end < source.size() && source[end] != '\r' && source[end] != '\n')
        ++end;
    if (end == source.size())
        return {begin, end, source.size() + 1};
    size_t next = end + 1;
    if (source[end] == '\r' && next < source.size() && source[next] == '\n')
        ++next;
    return {begin, end, next};
}

bool ParseDecimal(const std::string& text, size_t position, int* result)
{
    while (position < text.size() && text[position] == ' ')
        ++position;
    if (position == text.size() || text[position] < '0' || text[position] > '9')
        return false;
    int value = 0;
    do {
        const int digit = text[position++] - '0';
        if (value > (INT32_MAX - digit) / 10)
            return false;
        value = value * 10 + digit;
    } while (position < text.size() && text[position] >= '0' && text[position] <= '9');
    *result = value;
    return true;
}

bool ParseErrorCoordinates(const std::string& error, int* line, int* column)
{
    const size_t lineLabel = error.find("Line:");
    if (lineLabel == std::string::npos || !ParseDecimal(error, lineLabel + 5, line))
        return false;
    const size_t columnLabel = error.find("Column:", lineLabel + 5);
    return columnLabel != std::string::npos &&
           ParseDecimal(error, columnLabel + 7, column);
}

bool ReadIncludeMarker(const std::string& source, const SourceLine& line, std::string* name)
{
    constexpr char kPrefix[] = "//#include<";
    size_t position = line.begin;
    while (position < line.end && (source[position] == ' ' || source[position] == '\t'))
        ++position;
    if (line.end - position < sizeof(kPrefix) - 1 ||
        source.compare(position, sizeof(kPrefix) - 1, kPrefix) != 0)
        return false;
    const size_t nameBegin = position + sizeof(kPrefix) - 1;
    const size_t close = source.find('>', nameBegin);
    if (close == std::string::npos || close >= line.end || close == nameBegin ||
        close - nameBegin > MAX_PATH)
        return false;
    *name = source.substr(nameBegin, close - nameBegin);
    return true;
}

struct IncludeRegion {
    size_t markerLine = 0;
    size_t nextMarkerLine = SIZE_MAX;
    std::string name;
    bool found = false;
};

IncludeRegion FindIncludeRegion(const std::string& source, size_t globalLine)
{
    IncludeRegion result;
    size_t cursor = 0;
    for (size_t lineNumber = 0; cursor <= source.size(); ++lineNumber) {
        const SourceLine line = ReadLine(source, cursor);
        std::string name;
        if (ReadIncludeMarker(source, line, &name)) {
            if (lineNumber <= globalLine) {
                result.markerLine = lineNumber; // Last marker before the error is nearest.
                result.name = std::move(name);
                result.found = true;
            } else {
                result.nextMarkerLine = lineNumber;
                break;
            }
        }
        if (lineNumber >= globalLine + 20)
            break;
        cursor = line.next;
    }
    return result;
}

// Render tabs as spaces so a byte-based compiler column has a stable position
// in the monospaced EDIT control. Return the visual offset of the caret.
size_t AppendVisibleLine(std::string* context, const std::string& source,
                         const SourceLine& line, size_t caretByteOffset)
{
    constexpr size_t kMaxVisibleColumns = 4096;
    constexpr size_t kTabWidth = 4;
    size_t visualWidth = 0, caretWidth = 0, consumed = 0;
    for (size_t pos = line.begin; pos < line.end; ++pos) {
        const char character = source[pos];
        const size_t characterWidth = character == '\t' ?
            kTabWidth - visualWidth % kTabWidth : 1;
        if (visualWidth + characterWidth > kMaxVisibleColumns)
            break;
        if (character == '\t')
            context->append(characterWidth, ' ');
        else
            context->push_back(character == '\0' ? ' ' : character);
        visualWidth += characterWidth;
        ++consumed;
        if (consumed <= caretByteOffset)
            caretWidth = visualWidth;
    }
    if (caretByteOffset > consumed)
        caretWidth = visualWidth;
    if (consumed < line.end - line.begin)
        context->append(" ... [line truncated]");
    return caretWidth;
}

bool MakeContextAt(const std::string& source, size_t target, size_t firstLimit,
                   size_t lastLimit, size_t displayBase, int savedColumn,
                   std::string* context, std::string* offending,
                   int* selectionStart, int* selectionEnd)
{
    if (firstLimit > target || lastLimit < target || displayBase > firstLimit)
        return false;
    const size_t first = std::max(firstLimit, target > 20 ? target - 20 : 0);
    const size_t last = std::min(lastLimit, target + 20);
    size_t cursor = 0, firstCursor = 0;
    SourceLine chosen{};
    bool found = false;
    for (size_t index = 0; cursor <= source.size(); ++index) {
        if (index == first)
            firstCursor = cursor;
        const SourceLine line = ReadLine(source, cursor);
        if (index == target) {
            chosen = line;
            found = true;
            break;
        }
        cursor = line.next;
    }
    if (!found)
        return false;
    *offending = source.substr(chosen.begin, std::min<size_t>(chosen.end - chosen.begin, 4096));

    cursor = firstCursor;
    for (size_t i = first; i <= last && cursor <= source.size(); ++i) {
        const int displayed = static_cast<int>(i - displayBase);
        char prefix[32];
        std::snprintf(prefix, sizeof(prefix), "%c %5d | ", i == target ? '>' : ' ', displayed);
        if (i == target)
            *selectionStart = static_cast<int>(context->size());
        context->append(prefix);
        const SourceLine item = ReadLine(source, cursor);
        const size_t lineLength = item.end - item.begin;
        const size_t columnOffset = i == target ?
            std::min<size_t>(savedColumn > 0 ? static_cast<size_t>(savedColumn - 1) : 0,
                             lineLength) : 0;
        const size_t caretOffset = AppendVisibleLine(context, source, item, columnOffset);
        if (i == target)
            *selectionEnd = static_cast<int>(context->size());
        context->append("\r\n");
        if (i == target) {
            std::string caretPrefix(prefix);
            for (char& character : caretPrefix) {
                if (character != '|')
                    character = ' ';
            }
            context->append(caretPrefix);
            context->append(caretOffset, ' ');
            context->append("^\r\n");
        }
        cursor = item.next;
    }
    return true;
}

bool MakeContext(const std::string& source, int savedLine, std::string* context,
                 std::string* offending, int* selectionStart, int* selectionEnd,
                 int savedColumn = 1)
{
    if (savedLine < 0)
        return false;
    const int sourceLineIndex = savedLine > 0 ? savedLine : 1;
    return MakeContextAt(source, static_cast<size_t>(sourceLineIndex - 1), 0,
                         SIZE_MAX, 0, savedColumn, context, offending,
                         selectionStart, selectionEnd);
}

void ReportHookFailure(const char* message)
{
    OutputDebugStringA(message);
}

struct HookSite {
    DWORD rva;
    const BYTE* expected;
    const void* destination;
};

bool VerifySite(const HookSite& site, DWORD imageSize)
{
    BYTE current[5];
    return site.rva <= imageSize && imageSize - site.rva >= sizeof(current) &&
           CopyGameMemory(current, GameAddress(site.rva), sizeof(current)) &&
           memcmp(current, site.expected, sizeof(current)) == 0;
}

bool WriteSite(const HookSite& site, const BYTE bytes[5])
{
    void* target = GameAddress(site.rva);
    DWORD oldProtection = 0;
    if (!VirtualProtect(target, 5, PAGE_EXECUTE_READWRITE, &oldProtection))
        return false;
    const bool wrote = CopyGameMemory(target, bytes, 5);
    FlushInstructionCache(GetCurrentProcess(), target, 5);
    DWORD ignored = 0;
    const bool restored = !!VirtualProtect(target, 5, oldProtection, &ignored);
    return wrote && restored;
}

bool InstallJump(const HookSite& site)
{
    BYTE jump[5] = {0xE9};
    const intptr_t displacement = reinterpret_cast<intptr_t>(site.destination) -
                                  (g_moduleBase + site.rva + 5);
    const int32_t relative = static_cast<int32_t>(displacement);
    if (static_cast<intptr_t>(relative) != displacement)
        return false;
    memcpy(jump + 1, &relative, sizeof(relative));
    return WriteSite(site, jump);
}
} // namespace

extern "C" void __cdecl CaptureCompilerError(void* compiler)
{
    if (g_capture.valid)
        return; // Keep the first usable compiler context in a compilation cascade.
    DWORD sourceObject = 0, source = 0, token = 0;
    DWORD length = 0, line = 0, column = 0;
    const auto address = [](DWORD base, DWORD offset) {
        return reinterpret_cast<const void*>(static_cast<uintptr_t>(base) + offset);
    };
    if (!compiler || !ReadGameDword(static_cast<const BYTE*>(compiler) + 0x3C, &sourceObject) ||
        !sourceObject || !ReadGameDword(address(sourceObject, 0x04), &source) || !source ||
        !ReadGameDword(address(sourceObject, 0x28), &token) || !token ||
        !ReadGameDword(address(token, 0x19), &line) ||
        !ReadGameDword(address(token, 0x15), &column) ||
        !ReadGameDword(reinterpret_cast<const void*>(static_cast<uintptr_t>(source) - 4), &length) ||
        !length || length > kMaxSourceLength || line > INT32_MAX)
        return;
    g_capture = {reinterpret_cast<const char*>(source), length,
                 static_cast<int>(line), static_cast<int>(std::min<DWORD>(column, INT32_MAX)), true};
}

extern "C" void __cdecl HandleDetailedError(void* scriptUnit)
{
    BYTE hasError = 0;
    if (!scriptUnit || !CopyGameMemory(&hasError, static_cast<BYTE*>(scriptUnit) + 0x10, 1) || !hasError)
        return;

    std::string firstError;
    void* script = GetDMScript();
    DWORD listAddress = 0;
    if (script && ReadGameDword(static_cast<BYTE*>(script) + 0x44, &listAddress) && listAddress) {
        void* list = reinterpret_cast<void*>(static_cast<uintptr_t>(listAddress));
        const int count = ErrorCount(list);
        for (int index = 0; index < count && index < 1024; ++index) {
            char* error = nullptr;
            GetError(list, index, &error);
            if (error) {
                if (firstError.empty())
                    firstError = CopyDelphiString(error);
                VarRec argument = {error, 0x0B}; // vtAnsiString
                FormatLog(static_cast<const char*>(GameAddress(kErrorFormatRva)), &argument, 0);
            }
            ClearString(&error);
        }
    }

    if (g_windowShown || firstError.empty())
        return;
    g_windowShown = true;

    std::string source, context, offending;
    int savedLine = 0, selectBegin = 0, selectEnd = 0;
    if (SnapshotSource(&source, &savedLine) &&
        MakeContext(source, savedLine, &context, &offending, &selectBegin, &selectEnd,
                    g_capture.column)) {
        // The old patch also logged the source line. Use a bounded, terminated copy.
        const int displayedLine = savedLine > 0 ? savedLine - 1 : 0;
        VarRec arguments[2] = {{reinterpret_cast<const void*>(static_cast<uintptr_t>(displayedLine)), 0},
                               {offending.c_str(), 6}}; // vtInteger, vtPChar
        FormatLog(kSourceFormat.text, arguments, 1);
    } else {
        context = "Source context is unavailable for this compiler error.\r\n";
    }
    ShowScriptErrorWindow(firstError, context, selectBegin, selectEnd);
}

// 0x0070915F is inside CompileFramework's error-list loop. ECX is the
// AnsiString returned by Get(index), and EBX is the DMScript that owns the
// merged source at +0x90. Neither coordinate comes from ReportError's cache.
extern "C" void __cdecl HandleFrameworkError(void* script, const char* errorString)
{
    if (g_frameworkWindowShown)
        return;
    const std::string error = CopyDelphiString(errorString);
    int globalLine = 0, column = 0;
    if (error.empty() || !ParseErrorCoordinates(error, &globalLine, &column))
        return;

    std::string source, context, offending, description = error;
    int selectBegin = 0, selectEnd = 0;
    if (SnapshotFrameworkSource(script, &source)) {
        const IncludeRegion region = FindIncludeRegion(source, static_cast<size_t>(globalLine));
        size_t firstLimit = 0, lastLimit = SIZE_MAX, displayBase = 0;
        if (region.found) {
            displayBase = region.markerLine;
            firstLimit = region.markerLine < static_cast<size_t>(globalLine) ?
                region.markerLine + 1 : region.markerLine;
            if (region.nextMarkerLine != SIZE_MAX)
                lastLimit = region.nextMarkerLine - 1;
        }
        if (MakeContextAt(source, static_cast<size_t>(globalLine), firstLimit,
                          lastLimit, displayBase, column, &context, &offending,
                          &selectBegin, &selectEnd)) {
            if (region.found) {
                const int localLine = globalLine - static_cast<int>(region.markerLine);
                description += "\r\n" + region.name + ":" + std::to_string(localLine);
            } else {
                description += "\r\nMerged source line " + std::to_string(globalLine);
            }
        } else {
            context = "Source context is unavailable for this framework error.\r\n";
        }
    } else {
        context = "Merged framework source is unavailable.\r\n";
    }

    g_frameworkWindowShown = true;
    g_windowShown = true; // A framework diagnostic suppresses later unit cascades.
    ShowScriptErrorWindow(description, context, selectBegin, selectEnd);
}

extern "C" uintptr_t g_reportReturn = 0;
extern "C" uintptr_t g_detailedReturn = 0;
extern "C" uintptr_t g_frameworkReturn = 0;
extern "C" uintptr_t g_frameworkErrorFormat = 0;

extern "C" __declspec(naked) void ReportErrorStub()
{
    __asm {
        pushfd
        pushad
        push eax
        call CaptureCompilerError
        add esp, 4
        popad
        popfd
        push ebp
        mov ebp, esp
        push 0
        jmp dword ptr [g_reportReturn]
    }
}

extern "C" __declspec(naked) void DetailedErrorStub()
{
    __asm {
        pushfd
        pushad
        push ebx
        call HandleDetailedError
        add esp, 4
        popad
        popfd
        xor eax, eax
        pop edx
        pop ecx
        pop ecx
        jmp dword ptr [g_detailedReturn]
    }
}

extern "C" __declspec(naked) void FrameworkErrorStub()
{
    __asm {
        pushfd
        pushad
        push ecx
        push ebx
        call HandleFrameworkError
        add esp, 8
        popad
        popfd
        mov edx, dword ptr [g_frameworkErrorFormat]
        jmp dword ptr [g_frameworkReturn]
    }
}

void InstallScriptErrorHooks()
{
    g_moduleBase = reinterpret_cast<uintptr_t>(GetModuleHandleA(nullptr));
    if (!g_moduleBase)
        return;

    IMAGE_DOS_HEADER dos{};
    if (!CopyGameMemory(&dos, reinterpret_cast<void*>(g_moduleBase), sizeof(dos)) ||
        dos.e_magic != IMAGE_DOS_SIGNATURE || dos.e_lfanew < 0 || dos.e_lfanew > 4096)
        return;
    IMAGE_NT_HEADERS32 nt{};
    if (!CopyGameMemory(&nt, reinterpret_cast<void*>(g_moduleBase + dos.e_lfanew), sizeof(nt)) ||
        nt.Signature != IMAGE_NT_SIGNATURE || nt.OptionalHeader.Magic != IMAGE_NT_OPTIONAL_HDR32_MAGIC)
        return;

    const HookSite report = {kReportRva, kReportBytes, reinterpret_cast<void*>(&ReportErrorStub)};
    const HookSite detailed = {kDetailedRva, kDetailedBytes, reinterpret_cast<void*>(&DetailedErrorStub)};
    BYTE frameworkBytes[5] = {0xBA}; // mov edx, <relocated Delphi AnsiString>
    const DWORD frameworkFormatAddress = static_cast<DWORD>(g_moduleBase + kFrameworkErrorFormatRva);
    memcpy(frameworkBytes + 1, &frameworkFormatAddress, sizeof(frameworkFormatAddress));
    const HookSite framework = {kFrameworkErrorRva, frameworkBytes,
                                reinterpret_cast<void*>(&FrameworkErrorStub)};
    if (!VerifySite(report, nt.OptionalHeader.SizeOfImage) ||
        !VerifySite(detailed, nt.OptionalHeader.SizeOfImage) ||
        !VerifySite(framework, nt.OptionalHeader.SizeOfImage)) {
        ReportHookFailure("Cossacks d3d9 proxy: hook byte mismatch; hooks disabled.\n");
        return;
    }

    g_reportReturn = g_moduleBase + kReportRva + 5;
    g_detailedReturn = g_moduleBase + kDetailedRva + 5;
    g_frameworkReturn = g_moduleBase + kFrameworkErrorRva + 5;
    g_frameworkErrorFormat = g_moduleBase + kFrameworkErrorFormatRva;
    if (!InstallJump(report)) {
        WriteSite(report, kReportBytes);
        ReportHookFailure("Cossacks d3d9 proxy: report hook installation failed.\n");
        return;
    }
    if (!InstallJump(detailed)) {
        WriteSite(detailed, kDetailedBytes);
        WriteSite(report, kReportBytes);
        ReportHookFailure("Cossacks d3d9 proxy: detailed hook installation failed; rolled back.\n");
        return;
    }
    if (!InstallJump(framework)) {
        WriteSite(framework, frameworkBytes);
        WriteSite(detailed, kDetailedBytes);
        WriteSite(report, kReportBytes);
        ReportHookFailure("Cossacks d3d9 proxy: framework hook installation failed; rolled back.\n");
    }
}
