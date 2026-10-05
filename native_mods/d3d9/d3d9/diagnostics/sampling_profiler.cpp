#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <Windows.h>
#include <TlHelp32.h>

#include <algorithm>
#include <cmath>
#include <cstdarg>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <iomanip>
#include <map>
#include <set>
#include <sstream>
#include <string>
#include <vector>
#include <utility>

#include "../core/game_window.h"
#include "sampling_profiler.h"

#ifndef _M_IX86
#error The sampling profiler requires an x86 build.
#endif

namespace {
struct Settings {
    bool enabled = false;
    bool automatic = true;
    bool raw = false;
    bool unsupportedHotkey = false;
    DWORD intervalMs = 10;
    DWORD durationSec = 10;
    DWORD bucketSize = 16;
};

char g_reportPath[MAX_PATH]{};
char g_rawPath[MAX_PATH]{};
char g_exePath[MAX_PATH]{};

bool SiblingPath(const char* filename, char output[MAX_PATH])
{
    const DWORD length = GetModuleFileNameA(nullptr, g_exePath, MAX_PATH);
    if (!length || length >= MAX_PATH)
        return false;
    const char* lastSlash = strrchr(g_exePath, '\\');
    if (!lastSlash)
        return false;
    const size_t prefix = static_cast<size_t>(lastSlash - g_exePath + 1);
    const size_t suffix = strlen(filename);
    if (prefix + suffix + 1 > MAX_PATH)
        return false;
    memcpy(output, g_exePath, prefix);
    memcpy(output + prefix, filename, suffix + 1);
    return true;
}

void AppendFile(const char* path, const std::string& content)
{
    if (!path[0] || content.empty())
        return;
    HANDLE file = CreateFileA(path, FILE_APPEND_DATA, FILE_SHARE_READ | FILE_SHARE_WRITE,
                              nullptr, OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE) {
        OutputDebugStringA("[Profiler] could not open output file.\n");
        return;
    }
    DWORD written = 0;
    if (!WriteFile(file, content.data(), static_cast<DWORD>(content.size()), &written, nullptr) ||
        written != content.size())
        OutputDebugStringA("[Profiler] could not write complete output file.\n");
    CloseHandle(file);
}

void ProfilerLog(const char* format, ...)
{
    char message[512]{};
    va_list args;
    va_start(args, format);
    vsnprintf(message, sizeof(message), format, args);
    va_end(args);
    std::string line = std::string("[Profiler] ") + message + "\r\n";
    OutputDebugStringA(line.c_str());
    AppendFile(g_reportPath, line);
}

Settings ReadSettings()
{
    Settings settings;
    char iniPath[MAX_PATH]{};
    if (!SiblingPath("cossacks_patch.ini", iniPath)) {
        OutputDebugStringA("[Profiler] could not resolve EXE sibling config path.\n");
        return settings;
    }
    settings.enabled = GetPrivateProfileIntA(
        "Profiler", "EnableSamplingProfiler", 0, iniPath) == 1;
    settings.automatic = GetPrivateProfileIntA(
        "Profiler", "AutoProfileWindowState", 1, iniPath) == 1;
    settings.raw = GetPrivateProfileIntA(
        "Profiler", "WriteRawSamples", 0, iniPath) == 1;
    char hotkey[32]{};
    GetPrivateProfileStringA("Profiler", "StartProfilerHotkey", "F8",
                             hotkey, sizeof(hotkey), iniPath);
    settings.unsupportedHotkey = _stricmp(hotkey, "F8") != 0;
    const int interval = static_cast<int>(GetPrivateProfileIntA(
        "Profiler", "SamplingIntervalMs", 10, iniPath));
    const int duration = static_cast<int>(GetPrivateProfileIntA(
        "Profiler", "SamplingDurationSec", 10, iniPath));
    const int bucket = static_cast<int>(GetPrivateProfileIntA(
        "Profiler", "AddressBucketSize", 16, iniPath));
    if (interval >= 1 && interval <= 1000)
        settings.intervalMs = interval;
    if (duration >= 1 && duration <= 300)
        settings.durationSec = duration;
    if (bucket >= 1 && bucket <= 4096 && (bucket & (bucket - 1)) == 0)
        settings.bucketSize = bucket;
    return settings;
}

struct Module {
    uintptr_t base = 0;
    DWORD size = 0;
    std::string name;
};

struct Address {
    uintptr_t moduleBase = 0;
    uint32_t bucket = 0;

    bool operator<(const Address& other) const
    {
        return moduleBase < other.moduleBase ||
            (moduleBase == other.moduleBase && bucket < other.bucket);
    }
};

struct ThreadStats {
    unsigned samples = 0;
    unsigned failed = 0;
    DWORD lastEsp = 0;
    DWORD lastEbp = 0;
    FILETIME creation{};
    bool hasCreation = false;
    std::map<Address, unsigned> hits;
};

struct RawSample {
    DWORD elapsedMs = 0;
    DWORD tid = 0;
    DWORD eip = 0;
    DWORD esp = 0;
    DWORD ebp = 0;
    uintptr_t moduleBase = 0;
    DWORD rva = 0;
};

struct Profile {
    std::string state;
    SYSTEMTIME started{};
    double duration = 0;
    unsigned failed = 0;
    std::map<DWORD, ThreadStats> threads;
    std::map<uintptr_t, Module> modules;
    std::vector<RawSample> raw;
};

struct TargetThread {
    HANDLE handle = nullptr;
};

bool RefreshModules(std::vector<Module>& ranges, Profile& profile)
{
    HANDLE snapshot = CreateToolhelp32Snapshot(
        TH32CS_SNAPMODULE | TH32CS_SNAPMODULE32, GetCurrentProcessId());
    if (snapshot == INVALID_HANDLE_VALUE)
        return false;
    std::vector<Module> fresh;
    MODULEENTRY32 entry{};
    entry.dwSize = sizeof(entry);
    if (Module32First(snapshot, &entry)) {
        do {
            Module module;
            module.base = reinterpret_cast<uintptr_t>(entry.modBaseAddr);
            module.size = entry.modBaseSize;
            module.name = entry.szModule;
            fresh.push_back(module);
            profile.modules[module.base] = module;
        } while (Module32Next(snapshot, &entry));
    }
    const DWORD error = GetLastError();
    CloseHandle(snapshot);
    if (fresh.empty()) {
        SetLastError(error);
        return false;
    }
    std::sort(fresh.begin(), fresh.end(), [](const Module& a, const Module& b) {
        return a.base < b.base;
    });
    ranges.swap(fresh);
    return true;
}

bool RefreshThreads(std::map<DWORD, TargetThread>& active, Profile& profile,
                    DWORD profilerTid)
{
    HANDLE snapshot = CreateToolhelp32Snapshot(TH32CS_SNAPTHREAD, 0);
    if (snapshot == INVALID_HANDLE_VALUE)
        return false;
    std::set<DWORD> seen;
    THREADENTRY32 entry{};
    entry.dwSize = sizeof(entry);
    const bool enumerated = !!Thread32First(snapshot, &entry);
    if (enumerated) {
        do {
            if (entry.th32OwnerProcessID != GetCurrentProcessId() ||
                entry.th32ThreadID == profilerTid)
                continue;
            const DWORD tid = entry.th32ThreadID;
            seen.insert(tid);
            if (active.find(tid) != active.end())
                continue;
            HANDLE handle = OpenThread(THREAD_SUSPEND_RESUME | THREAD_GET_CONTEXT |
                                       THREAD_QUERY_INFORMATION, FALSE, tid);
            if (!handle) {
                ++profile.threads[tid].failed;
                ++profile.failed;
                continue;
            }
            active[tid] = TargetThread{handle};
            FILETIME created{}, exited{}, kernel{}, user{};
            if (GetThreadTimes(handle, &created, &exited, &kernel, &user)) {
                ThreadStats& stats = profile.threads[tid];
                stats.creation = created;
                stats.hasCreation = true;
            }
        } while (Thread32Next(snapshot, &entry));
    }
    const DWORD enumerationError = GetLastError();
    CloseHandle(snapshot);
    if (!enumerated) {
        SetLastError(enumerationError);
        return false;
    }
    for (auto it = active.begin(); it != active.end();) {
        if (seen.find(it->first) == seen.end()) {
            CloseHandle(it->second.handle);
            it = active.erase(it);
        } else {
            ++it;
        }
    }
    return true;
}

const Module* FindModule(const std::vector<Module>& ranges, DWORD eip)
{
    for (const Module& module : ranges) {
        if (static_cast<uint64_t>(eip) >= module.base &&
            static_cast<uint64_t>(eip) <
                static_cast<uint64_t>(module.base) + module.size)
            return &module;
    }
    return nullptr;
}

void SampleThread(DWORD tid, HANDLE handle, const std::vector<Module>& ranges,
                  const Settings& settings, DWORD elapsedMs, Profile& profile)
{
    ThreadStats& stats = profile.threads[tid];
    const DWORD previousCount = SuspendThread(handle);
    if (previousCount == static_cast<DWORD>(-1)) {
        ++stats.failed;
        ++profile.failed;
        return;
    }
    CONTEXT context{};
    context.ContextFlags = CONTEXT_CONTROL;
    const bool gotContext = !!GetThreadContext(handle, &context);
    // Do nothing except resume while the target is suspended.
    bool resumed = false;
    for (int attempt = 0; attempt < 4 && !resumed; ++attempt)
        resumed = ResumeThread(handle) != static_cast<DWORD>(-1);
    if (!resumed || !gotContext) {
        ++stats.failed;
        ++profile.failed;
        return;
    }

    const Module* module = FindModule(ranges, context.Eip);
    const uintptr_t base = module ? module->base : 0;
    const DWORD rva = module ? context.Eip - static_cast<DWORD>(base) : context.Eip;
    const Address bucket{base, rva & ~(settings.bucketSize - 1)};
    ++stats.samples;
    stats.lastEsp = context.Esp;
    stats.lastEbp = context.Ebp;
    ++stats.hits[bucket];
    if (settings.raw)
        profile.raw.push_back(RawSample{elapsedMs, tid, context.Eip,
                                        context.Esp, context.Ebp, base, rva});
}

bool WindowState(HWND window, bool* minimized)
{
    DWORD pid = 0;
    if (!window || !IsWindow(window) ||
        !GetWindowThreadProcessId(window, &pid) || pid != GetCurrentProcessId())
        return false;
    WINDOWPLACEMENT placement{};
    placement.length = sizeof(placement);
    *minimized = !!IsIconic(window) ||
        (GetWindowPlacement(window, &placement) &&
         placement.showCmd == SW_SHOWMINIMIZED);
    return true;
}

HANDLE CreateTimer()
{
    HANDLE timer = CreateWaitableTimerExA(nullptr, nullptr, 0x00000002,
                                         TIMER_MODIFY_STATE | SYNCHRONIZE);
    return timer ? timer : CreateWaitableTimerA(nullptr, FALSE, nullptr);
}

void WaitUntil(HANDLE& timer, ULONGLONG due)
{
    const ULONGLONG now = GetTickCount64();
    if (due <= now)
        return;
    const DWORD delay = static_cast<DWORD>(due - now);
    if (timer) {
        LARGE_INTEGER relative{};
        relative.QuadPart = -static_cast<LONGLONG>(delay) * 10000;
        if (SetWaitableTimer(timer, &relative, 0, nullptr, nullptr, FALSE)) {
            WaitForSingleObject(timer, INFINITE);
            return;
        }
        ProfilerLog("waitable timer failed, error=%lu; using Sleep", GetLastError());
        CloseHandle(timer);
        timer = nullptr;
    }
    Sleep(delay);
}

bool CollectProfile(HWND window, bool expectedMinimized, const Settings& settings,
                    Profile& profile)
{
    profile.state = expectedMinimized ? "MINIMIZED" : "NORMAL";
    GetLocalTime(&profile.started);
    std::vector<Module> ranges;
    if (!RefreshModules(ranges, profile))
        ProfilerLog("module snapshot failed, error=%lu; unknown addresses will be reported", GetLastError());
    std::map<DWORD, TargetThread> active;
    const DWORD profilerTid = GetCurrentThreadId();
    if (!RefreshThreads(active, profile, profilerTid))
        ProfilerLog("thread snapshot failed, error=%lu", GetLastError());
    HANDLE timer = CreateTimer();
    ProfilerLog("%s timer=%s", profile.state.c_str(),
        timer ? "waitable" : "Sleep fallback");
    const ULONGLONG started = GetTickCount64();
    const ULONGLONG end = started + static_cast<ULONGLONG>(settings.durationSec) * 1000;
    ULONGLONG next = started;
    ULONGLONG nextRefresh = started + 1000;
    bool completed = true;

    for (;;) {
        WaitUntil(timer, next);
        const ULONGLONG now = GetTickCount64();
        if (now >= end)
            break;
        bool minimized = false;
        if (!WindowState(window, &minimized) || minimized != expectedMinimized) {
            completed = false;
            break;
        }
        if (now >= nextRefresh) {
            if (FindGameMainWindow() != window) {
                completed = false;
                break;
            }
            if (!RefreshThreads(active, profile, profilerTid))
                ProfilerLog("thread refresh failed, error=%lu", GetLastError());
            if (!RefreshModules(ranges, profile))
                ProfilerLog("module refresh failed, error=%lu", GetLastError());
            nextRefresh = now + 1000;
        }
        const DWORD elapsed = static_cast<DWORD>(now - started);
        for (const auto& thread : active)
            SampleThread(thread.first, thread.second.handle, ranges,
                         settings, elapsed, profile);
        next = now + settings.intervalMs;
    }
    bool finalMinimized = false;
    if (!WindowState(window, &finalMinimized) ||
        finalMinimized != expectedMinimized ||
        FindGameMainWindow() != window)
        completed = false;
    profile.duration = (GetTickCount64() - started) / 1000.0;
    for (const auto& thread : active)
        CloseHandle(thread.second.handle);
    if (timer)
        CloseHandle(timer);
    return completed;
}

std::string AddressLabel(const Address& address, const Profile& profile, bool absolute)
{
    const auto found = profile.modules.find(address.moduleBase);
    const char* name = found != profile.modules.end() ?
        found->second.name.c_str() : "[unknown]";
    char buffer[256]{};
    if (absolute) {
        snprintf(buffer, sizeof(buffer), "%s+0x%08lX  abs=%08lX", name,
            static_cast<unsigned long>(address.bucket),
            static_cast<unsigned long>(address.moduleBase + address.bucket));
    } else {
        snprintf(buffer, sizeof(buffer), "%s+0x%08lX", name,
            static_cast<unsigned long>(address.bucket));
    }
    return buffer;
}

std::string CreationTime(const ThreadStats& stats)
{
    if (!stats.hasCreation)
        return "unknown";
    SYSTEMTIME utc{};
    if (!FileTimeToSystemTime(&stats.creation, &utc))
        return "unknown";
    char buffer[64]{};
    snprintf(buffer, sizeof(buffer), "%04u-%02u-%02u %02u:%02u:%02u UTC",
        utc.wYear, utc.wMonth, utc.wDay, utc.wHour, utc.wMinute, utc.wSecond);
    return buffer;
}

std::string ProfileReport(const Profile& profile, const Settings& settings)
{
    std::ostringstream out;
    unsigned totalSamples = 0;
    for (const auto& thread : profile.threads)
        totalSamples += thread.second.samples;
    out << "\r\n=== Sampling profile: " << profile.state << " ===\r\n";
    out << "pid=" << GetCurrentProcessId() << " exe_base=0x" << std::hex
        << std::uppercase << reinterpret_cast<uintptr_t>(GetModuleHandleA(nullptr))
        << std::dec << " exe_path=" << g_exePath << "\r\n";
    out << "timestamp=" << std::setfill('0') << std::setw(4) << profile.started.wYear
        << '-' << std::setw(2) << profile.started.wMonth << '-'
        << std::setw(2) << profile.started.wDay << ' '
        << std::setw(2) << profile.started.wHour << ':'
        << std::setw(2) << profile.started.wMinute << ':'
        << std::setw(2) << profile.started.wSecond << " local\r\n";
    out << std::setfill(' ') << std::fixed << std::setprecision(2)
        << "duration=" << profile.duration << " sec interval="
        << settings.intervalMs << " ms bucket=" << settings.bucketSize
        << " bytes total_samples=" << totalSamples
        << " failed_samples=" << profile.failed << "\r\n";
    for (const auto& thread : profile.threads) {
        const ThreadStats& stats = thread.second;
        out << "\r\nThread " << thread.first << " created="
            << CreationTime(stats) << " samples=" << stats.samples
            << " failed=" << stats.failed << " last_esp=0x"
            << std::hex << std::uppercase << stats.lastEsp
            << " last_ebp=0x" << stats.lastEbp << std::dec << "\r\n";
        std::vector<std::pair<Address, unsigned>> hits(stats.hits.begin(), stats.hits.end());
        std::sort(hits.begin(), hits.end(), [](const auto& a, const auto& b) {
            return a.second > b.second;
        });
        for (size_t i = 0; i < hits.size() && i < 20; ++i) {
            const double percent = stats.samples ?
                100.0 * hits[i].second / stats.samples : 0.0;
            out << std::setprecision(1) << std::setw(5) << percent << "%  "
                << AddressLabel(hits[i].first, profile, true)
                << "  hits=" << hits[i].second << "\r\n";
        }
    }
    return out.str();
}

std::string DifferenceReport(const Profile& normal, const Profile& minimized)
{
    std::ostringstream out;
    out << "\r\n=== Difference summary: NORMAL vs MINIMIZED ===\r\n";
    out << "pid=" << GetCurrentProcessId() << " sorted by absolute percentage-point change\r\n";
    for (const auto& thread : normal.threads) {
        const auto other = minimized.threads.find(thread.first);
        if (other == minimized.threads.end() || !thread.second.samples ||
            !other->second.samples)
            continue;
        std::set<Address> addresses;
        for (const auto& hit : thread.second.hits)
            addresses.insert(hit.first);
        for (const auto& hit : other->second.hits)
            addresses.insert(hit.first);
        struct Change { Address address; double normal; double minimized; };
        std::vector<Change> changes;
        for (const Address& address : addresses) {
            const auto a = thread.second.hits.find(address);
            const auto b = other->second.hits.find(address);
            const double normalPercent = 100.0 *
                (a == thread.second.hits.end() ? 0 : a->second) / thread.second.samples;
            const double minimizedPercent = 100.0 *
                (b == other->second.hits.end() ? 0 : b->second) / other->second.samples;
            changes.push_back(Change{address, normalPercent, minimizedPercent});
        }
        std::sort(changes.begin(), changes.end(), [](const Change& a, const Change& b) {
            return std::abs(a.normal - a.minimized) >
                   std::abs(b.normal - b.minimized);
        });
        out << "\r\nThread " << thread.first << "\r\n"
            << "Address                                      Normal  Minimized  Change\r\n";
        for (size_t i = 0; i < changes.size() && i < 20; ++i) {
            const Change& change = changes[i];
            const Profile& labelProfile =
                normal.modules.find(change.address.moduleBase) != normal.modules.end() ?
                normal : minimized;
            out << std::left << std::setw(44)
                << AddressLabel(change.address, labelProfile, false)
                << std::right << std::fixed << std::setprecision(1)
                << std::setw(6) << change.normal << "% "
                << std::setw(8) << change.minimized << "% "
                << std::setw(7) << change.minimized - change.normal << " pp\r\n";
        }
    }
    return out.str();
}

void WriteRaw(const Profile& profile)
{
    if (!g_rawPath[0] || profile.raw.empty())
        return;
    const DWORD attributes = GetFileAttributesA(g_rawPath);
    std::ostringstream out;
    if (attributes == INVALID_FILE_ATTRIBUTES)
        out << "timestamp_ms,state,pid,tid,eip,esp,ebp,module,rva\r\n";
    for (const RawSample& sample : profile.raw) {
        const auto found = profile.modules.find(sample.moduleBase);
        const char* name = found != profile.modules.end() ?
            found->second.name.c_str() : "[unknown]";
        out << sample.elapsedMs << ',' << profile.state << ','
            << GetCurrentProcessId() << ',' << sample.tid
            << ",0x" << std::hex << std::uppercase << sample.eip
            << ",0x" << sample.esp << ",0x" << sample.ebp
            << ',' << name << ",0x" << sample.rva << std::dec << "\r\n";
    }
    AppendFile(g_rawPath, out.str());
}

bool PressedOnEdge(bool down, bool& previousDown)
{
    const bool pressed = down && !previousDown;
    previousDown = down;
    return pressed;
}

DWORD WINAPI ProfilerThread(LPVOID)
{
    const Settings settings = ReadSettings();
    if (!settings.enabled)
        return 0;
    SiblingPath("cossacks_sampling_profile.log", g_reportPath);
    SiblingPath("cossacks_sampling_samples.csv", g_rawPath);
    ProfilerLog("started pid=%lu exe=%s interval=%lu ms duration=%lu sec bucket=%lu auto=%d raw=%d",
        GetCurrentProcessId(), g_exePath, settings.intervalMs, settings.durationSec,
        settings.bucketSize, settings.automatic ? 1 : 0, settings.raw ? 1 : 0);
    if (settings.unsupportedHotkey)
        ProfilerLog("unsupported StartProfilerHotkey; using F8");
    ProfilerLog("armed/idle; press F8 while the game window is normal");

    Profile normal, minimized;
    HWND normalWindow = nullptr;
    bool previousKeyDown = (GetAsyncKeyState(VK_F8) & 0x8000) != 0;
    for (;;) {
        const bool keyDown = (GetAsyncKeyState(VK_F8) & 0x8000) != 0;
        if (!PressedOnEdge(keyDown, previousKeyDown)) {
            Sleep(20);
            continue;
        }
        HWND window = FindGameMainWindow();
        bool isMinimized = false;
        if (!WindowState(window, &isMinimized) || isMinimized) {
            ProfilerLog("F8 ignored: game window is unavailable or minimized");
            continue;
        }
        Profile candidate;
        ProfilerLog("Profiler armed: starting NORMAL capture; hwnd=%08lX",
            static_cast<unsigned long>(reinterpret_cast<uintptr_t>(window)));
        if (!CollectProfile(window, false, settings, candidate)) {
            ProfilerLog("discarded NORMAL capture because window state changed; press F8 to retry");
            continue;
        }
        AppendFile(g_reportPath, ProfileReport(candidate, settings));
        if (settings.raw)
            WriteRaw(candidate);
        normal = std::move(candidate);
        normalWindow = window;
        if (settings.automatic)
            ProfilerLog("NORMAL complete; waiting for minimized state");
        else
            ProfilerLog("NORMAL complete; AutoProfileWindowState=0, stopping");
        break;
    }

    if (settings.automatic) {
        ULONGLONG minimizedSince = 0;
        ULONGLONG lastWaitingLog = 0;
        for (;;) {
            HWND selected = FindGameMainWindow();
            if (selected != normalWindow) {
                if (!IsWindow(normalWindow) && selected) {
                    ProfilerLog("game main HWND recreated: %08lX -> %08lX",
                        static_cast<unsigned long>(reinterpret_cast<uintptr_t>(normalWindow)),
                        static_cast<unsigned long>(reinterpret_cast<uintptr_t>(selected)));
                    normalWindow = selected;
                    minimizedSince = 0;
                } else {
                    minimizedSince = 0;
                    Sleep(100);
                    continue;
                }
            }
            bool isMinimized = false;
            const ULONGLONG now = GetTickCount64();
            if (!WindowState(normalWindow, &isMinimized) || !isMinimized) {
                minimizedSince = 0;
                if (!lastWaitingLog || now - lastWaitingLog >= 10000) {
                    ProfilerLog("waiting for minimized state on hwnd=%08lX",
                        static_cast<unsigned long>(reinterpret_cast<uintptr_t>(normalWindow)));
                    lastWaitingLog = now;
                }
                Sleep(100);
                continue;
            }
            if (!minimizedSince)
                minimizedSince = now;
            if (now - minimizedSince < 1000) {
                Sleep(100);
                continue;
            }
            Profile candidate;
            ProfilerLog("starting MINIMIZED capture; hwnd=%08lX",
                static_cast<unsigned long>(reinterpret_cast<uintptr_t>(normalWindow)));
            if (!CollectProfile(normalWindow, true, settings, candidate)) {
                ProfilerLog("discarded MINIMIZED capture because window state changed; waiting again");
                minimizedSince = 0;
                Sleep(100);
                continue;
            }
            AppendFile(g_reportPath, ProfileReport(candidate, settings));
            if (settings.raw)
                WriteRaw(candidate);
            minimized = std::move(candidate);
            ProfilerLog("MINIMIZED complete");
            AppendFile(g_reportPath, DifferenceReport(normal, minimized));
            break;
        }
    }
    ProfilerLog("finished pid=%lu", GetCurrentProcessId());
    return 0;
}
} // namespace

void StartSamplingProfiler()
{
    HANDLE thread = CreateThread(nullptr, 0, ProfilerThread, nullptr, 0, nullptr);
    if (thread)
        CloseHandle(thread);
    else
        OutputDebugStringA("[Profiler] could not start worker thread.\n");
}
