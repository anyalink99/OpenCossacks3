#define WIN32_LEAN_AND_MEAN
#include <Windows.h>

#include <atomic>
#include <cstdint>
#include <cstdio>
#include <cstring>

#include "runtime_log.h"

namespace RuntimeLog {
namespace {
std::atomic<int> g_level{-1};
std::atomic<int> g_coreLevel{-1};
std::atomic<int> g_fixLevels[4]{{-1}, {-1}, {-1}, {-1}};
constexpr const char* kFixKeys[4] = {
    "RefreshRate", "MinimizedHostLag", "MultipleInstances", "Anticheat"};
constexpr size_t kMessageCapacity = 2048;
constexpr size_t kLineCapacity = 2160;
struct FixSetting {
    const char* section;
    const char* key;
    const char* name;
    int defaultValue;
    bool requireOne;
};
constexpr FixSetting kStartupFixes[] = {
    {"Fixes", "RefreshRate", "RefreshRateFix", 1, false},
#ifndef C3_RUNTIME_RESEARCH
    {"Fixes", "MinimizedHostLag", "MinimizedHostLagFix", 1, false},
    {"Fixes", "AllowMultipleInstances", "MultipleInstancesFix", 0, true},
#endif
    {"Anticheat", "Enabled", "Anticheat", 1, false},
};
SRWLOCK g_writeLock = SRWLOCK_INIT;
bool g_fileCreated = false;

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

void EnabledFixes(char (&enabled)[128])
{
    char ini[MAX_PATH]{};
    const bool haveIni = SiblingPath("cossacks_patch.ini", ini);
    for (const FixSetting& fix : kStartupFixes) {
        const int value = haveIni
            ? static_cast<int>(GetPrivateProfileIntA(
                fix.section, fix.key, fix.defaultValue, ini))
            : fix.defaultValue;
        if (fix.requireOne ? value != 1 : value == 0)
            continue;
        if (enabled[0])
            strcat_s(enabled, ", ");
        strcat_s(enabled, fix.name);
    }
}

Level ConfiguredLevel()
{
    const int cached = g_level.load(std::memory_order_acquire);
    if (cached >= 0)
        return static_cast<Level>(cached);
    char path[MAX_PATH]{};
    char value[32]{};
    Level level = Level::Error;
    if (SiblingPath("cossacks_patch.ini", path)) {
        GetPrivateProfileStringA("Logging", "Level", "Error",
                                 value, sizeof(value), path);
        level = ParseLevel(value);
    }
    g_level.store(static_cast<int>(level), std::memory_order_release);
    return level;
}

Level ConfiguredCoreLevel()
{
    const int cached = g_coreLevel.load(std::memory_order_acquire);
    if (cached >= 0)
        return static_cast<Level>(cached);
    char path[MAX_PATH]{};
    char value[32]{};
    Level level = Level::Error;
    if (SiblingPath("cossacks_patch.ini", path)) {
        GetPrivateProfileStringA("Logging", "Core", "Error",
                                 value, sizeof(value), path);
        level = ParseLevel(value);
    }
    g_coreLevel.store(static_cast<int>(level), std::memory_order_release);
    return level;
}

Level ConfiguredLevel(Fix fix)
{
    const int index = static_cast<int>(fix);
    if (index < 0 || index >= 4)
        return ConfiguredLevel();
    const int cached = g_fixLevels[index].load(std::memory_order_acquire);
    if (cached >= 0)
        return static_cast<Level>(cached);
    Level level = ConfiguredLevel();
    char path[MAX_PATH]{};
    if (SiblingPath("cossacks_patch.ini", path)) {
        char value[32]{};
        GetPrivateProfileStringA("Logging", kFixKeys[index], "Inherit",
                                 value, sizeof(value), path);
        level = ResolveLevel(level, value);
    }
    g_fixLevels[index].store(static_cast<int>(level), std::memory_order_release);
    return level;
}
} // namespace

Level ParseLevel(const char* value)
{
    if (!value)
        return Level::Error;
    if (_stricmp(value, "Off") == 0)
        return Level::Off;
    if (_stricmp(value, "Error") == 0)
        return Level::Error;
    if (_stricmp(value, "Warn") == 0)
        return Level::Warn;
    if (_stricmp(value, "Info") == 0)
        return Level::Info;
    if (_stricmp(value, "Debug") == 0)
        return Level::Debug;
    if (_stricmp(value, "Trace") == 0)
        return Level::Trace;
    return Level::Error;
}

Level ResolveLevel(Level global, const char* overrideValue)
{
    return !overrideValue || !*overrideValue ||
        _stricmp(overrideValue, "Inherit") == 0
        ? global : ParseLevel(overrideValue);
}

bool Allows(Level configured, Level message)
{
    return message != Level::Off &&
        static_cast<int>(message) <= static_cast<int>(configured);
}

bool Enabled(Level message)
{
    return Allows(ConfiguredLevel(), message);
}

bool Enabled(Fix fix, Level message)
{
    return Allows(ConfiguredLevel(fix), message);
}

bool ScriptModuleEnabled()
{
    char ini[MAX_PATH]{};
    return !SiblingPath("cossacks_patch.ini", ini) ||
        GetPrivateProfileIntA("Features", "ScriptModule", 1, ini) != 0;
}

const char* LevelName(Level level)
{
    switch (level) {
    case Level::Error: return "ERROR";
    case Level::Warn: return "WARN";
    case Level::Info: return "INFO";
    case Level::Debug: return "DEBUG";
    case Level::Trace: return "TRACE";
    default: return "OFF";
    }
}

void FormatLine(Level level, const char* message,
                char (&line)[kLineCapacity])
{
    FILETIME utcFileTime{}, localFileTime{};
    GetSystemTimeAsFileTime(&utcFileTime);
    if (!FileTimeToLocalFileTime(&utcFileTime, &localFileTime))
        localFileTime = utcFileTime;
    SYSTEMTIME local{};
    FileTimeToSystemTime(&localFileTime, &local);
    ULARGE_INTEGER utc{}, localTicks{};
    utc.LowPart = utcFileTime.dwLowDateTime;
    utc.HighPart = utcFileTime.dwHighDateTime;
    localTicks.LowPart = localFileTime.dwLowDateTime;
    localTicks.HighPart = localFileTime.dwHighDateTime;
    const int64_t offsetMinutes =
        (static_cast<int64_t>(localTicks.QuadPart) -
         static_cast<int64_t>(utc.QuadPart)) / 600000000;
    const char offsetSign = offsetMinutes < 0 ? '-' : '+';
    const int64_t absoluteOffset = offsetMinutes < 0
        ? -offsetMinutes : offsetMinutes;
    snprintf(line, sizeof(line),
             "%04u-%02u-%02uT%02u:%02u:%02u.%03u%c%02lld:%02lld %5s %s\r\n",
             local.wYear, local.wMonth, local.wDay,
             local.wHour, local.wMinute, local.wSecond, local.wMilliseconds,
             offsetSign, static_cast<long long>(absoluteOffset / 60),
             static_cast<long long>(absoluteOffset % 60),
             LevelName(level), message);
}

void WriteStartupLine(HANDLE file, const char* message)
{
    char line[kLineCapacity]{};
    FormatLine(Level::Info, message, line);
    OutputDebugStringA(line);
    DWORD written = 0;
    WriteFile(file, line, static_cast<DWORD>(strlen(line)), &written, nullptr);
}

void Emit(Level level, const char* message)
{
    AcquireSRWLockExclusive(&g_writeLock);
    char path[MAX_PATH]{};
    const bool havePath = SiblingPath("cossacks_patch.log", path);
    HANDLE file = havePath ? CreateFileA(path,
        g_fileCreated ? FILE_APPEND_DATA : GENERIC_WRITE,
        FILE_SHARE_READ | FILE_SHARE_WRITE, nullptr,
        g_fileCreated ? OPEN_ALWAYS : CREATE_ALWAYS,
        FILE_ATTRIBUTE_NORMAL, nullptr) : INVALID_HANDLE_VALUE;
    if (file != INVALID_HANDLE_VALUE && !g_fileCreated) {
        g_fileCreated = true;
        if (Allows(ConfiguredCoreLevel(), Level::Info)) {
            WriteStartupLine(file,
                "[Core] Cossacks 3 Runtime Patch (d3d9.dll) started");
            char fixes[128]{};
            EnabledFixes(fixes);
            char message[kMessageCapacity]{};
            snprintf(message, sizeof(message), "[Core] Enabled fixes: %s",
                fixes[0] ? fixes : "none");
            WriteStartupLine(file, message);
            snprintf(message, sizeof(message), "[Core] Enabled features: %s",
                ScriptModuleEnabled() ? "ScriptModule" : "none");
            WriteStartupLine(file, message);
        }
    }
    if (message) {
        char line[kLineCapacity]{};
        FormatLine(level, message, line);
        OutputDebugStringA(line);
        if (file != INVALID_HANDLE_VALUE && g_fileCreated) {
            DWORD written = 0;
            WriteFile(file, line, static_cast<DWORD>(strlen(line)),
                      &written, nullptr);
        }
    }
    if (file != INVALID_HANDLE_VALUE)
        CloseHandle(file);
    ReleaseSRWLockExclusive(&g_writeLock);
}

void Start()
{
    if (!Allows(ConfiguredCoreLevel(), Level::Info))
        return;
    AcquireSRWLockExclusive(&g_writeLock);
    const bool started = g_fileCreated;
    ReleaseSRWLockExclusive(&g_writeLock);
    if (!started)
        Emit(Level::Info, nullptr);
}

void WriteV(Level level, const char* format, va_list args)
{
    if (!Enabled(level) || !format)
        return;
    char message[kMessageCapacity]{};
    vsnprintf(message, sizeof(message), format, args);
    Emit(level, message);
}

void WriteV(Fix fix, Level level, const char* format, va_list args)
{
    if (!Enabled(fix, level) || !format)
        return;
    char message[kMessageCapacity]{};
    vsnprintf(message, sizeof(message), format, args);
    Emit(level, message);
}

void Write(Level level, const char* format, ...)
{
    va_list args;
    va_start(args, format);
    WriteV(level, format, args);
    va_end(args);
}

void Write(Fix fix, Level level, const char* format, ...)
{
    va_list args;
    va_start(args, format);
    WriteV(fix, level, format, args);
    va_end(args);
}

} // namespace RuntimeLog
