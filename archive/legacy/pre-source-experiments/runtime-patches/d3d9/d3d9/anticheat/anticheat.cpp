#include <windows.h>
#include <tlhelp32.h>
#include <stdint.h>
#include <string.h>
#include "../core/runtime_log.h"
#include "anticheat.h"
#include "guard_policy.h"

#if !defined(_M_IX86)
#error anticheat requires the MSVC x86 compiler.
#endif

namespace {
SRWLOCK g_lock = SRWLOCK_INIT;
anticheat::Roster g_roster;
bool g_enabled = false;

enum EventKind { Added, Armed, Unarmed, Allow, Kill, JoinKill };
struct Logging {
    bool kills = true;
    bool roster = true;
    bool allow = false;
    bool system = true;

    bool permits(EventKind kind) const {
        switch (kind) {
        case Kill: case JoinKill: return kills;
        case Added: case Armed: case Unarmed: return roster;
        case Allow: return allow;
        }
        return false;
    }
};
Logging g_logging; // configured before hooks are installed, then read-only

struct Event { EventKind kind; uint32_t id; uint32_t command; };
Event g_events[128];
unsigned g_head = 0, g_size = 0, g_lost = 0;

// Called with g_lock held. A flood cannot allocate memory or block on disk.
void record(EventKind kind, uint32_t id = 0, uint32_t command = 0) {
    if (!g_logging.permits(kind)) return;
    if (g_size == _countof(g_events)) { ++g_lost; return; }
    g_events[(g_head + g_size++) % _countof(g_events)] = {kind, id, command};
}

uintptr_t g_get_command = 0x005B3DE8;
uintptr_t g_read_member = 0x005B415C;
uintptr_t g_kill_client = 0x005B5BA0;
uintptr_t g_rx_return = 0x005B77E9;
uintptr_t g_join_return = 0x005B9E56;
uintptr_t g_clear_return = 0x005B89C5;
uintptr_t g_add_return = 0x005B89D4;
uintptr_t g_active_return = 0x005B8A39;

uint32_t command_of(void* packet) {
    uint32_t result;
    __asm {
        mov eax, packet
        call dword ptr [g_get_command]
        mov result, eax
    }
    return result;
}

void kill_client(void* lan, int32_t id) {
    __asm {
        mov eax, lan
        mov edx, id
        call dword ptr [g_kill_client]
    }
}

// Hooks preserve the game's registers, flags and FP/SSE state around these
// C++ helpers. Never hold the policy lock across a call back into the game.
int __cdecl on_receive(void* lan, void* client, void* packet) {
    if (!lan || !client || !packet) return 0;
    int32_t id = *reinterpret_cast<int32_t*>(static_cast<char*>(client) + 0x10);

    AcquireSRWLockShared(&g_lock);
    bool inspect = g_roster.unknown(reinterpret_cast<uintptr_t>(lan), id, g_enabled);
    ReleaseSRWLockShared(&g_lock);
    if (!inspect) return 0;

    uint32_t command = command_of(packet);

    AcquireSRWLockExclusive(&g_lock);
    anticheat::Verdict verdict = g_roster.packet(
        reinterpret_cast<uintptr_t>(lan), id, command, g_enabled);

    if (verdict == anticheat::Verdict::Kill) record(Kill, id, command);
    else if (verdict == anticheat::Verdict::AllowService) record(Allow, id, command);
    ReleaseSRWLockExclusive(&g_lock);

    if (verdict != anticheat::Verdict::Kill) return 0;
    kill_client(lan, id);
    return 1;
}

void __cdecl on_join(void* lan) {
    if (!lan) return;
    int32_t id = *reinterpret_cast<int32_t*>(static_cast<char*>(lan) + 0x98);
    AcquireSRWLockExclusive(&g_lock);
    bool reject = g_roster.unknown(reinterpret_cast<uintptr_t>(lan), id, g_enabled);
    if (reject) record(JoinKill, id);
    ReleaseSRWLockExclusive(&g_lock);
    if (reject) kill_client(lan, id);
}

void __cdecl on_begin(void* lan, int32_t count) {
    AcquireSRWLockExclusive(&g_lock);
    g_roster.begin(reinterpret_cast<uintptr_t>(lan), count);
    ReleaseSRWLockExclusive(&g_lock);
}

void __cdecl on_member(void* lan, int32_t id) {
    AcquireSRWLockExclusive(&g_lock);
    if (g_roster.add(reinterpret_cast<uintptr_t>(lan), id)) record(Added, id);
    ReleaseSRWLockExclusive(&g_lock);
}

void __cdecl on_finish(void* lan) {
    AcquireSRWLockExclusive(&g_lock);
    bool armed = g_roster.finish(reinterpret_cast<uintptr_t>(lan));
    record(armed ? Armed : Unarmed, g_roster.count);
    ReleaseSRWLockExclusive(&g_lock);
}

// pushad layout: EDI +0, ESI +4, EBP +8, ESP +12, EBX +16,
// EDX +20, ECX +24, EAX +28. EBP points at this saved frame while
// ESP is aligned for FXSAVE. Saved ESI in RX already equals Packet*.
#define SAVE_STATE __asm pushfd __asm pushad __asm cld \
    __asm mov ebp, esp __asm sub esp, 528 __asm and esp, -16 \
    __asm fxsave [esp]
#define RESTORE_STATE __asm fxrstor [esp] __asm mov esp, ebp \
    __asm popad __asm popfd

__declspec(naked) void rx_hook() {
    __asm {
        push ebx
        push esi
        push edi
        mov esi, ecx
    }
    SAVE_STATE
    __asm {
        push dword ptr [ebp+24]
        push dword ptr [ebp+20]
        push dword ptr [ebp+28]
        call on_receive
        add esp, 12
        test eax, eax
        jnz drop_packet
    }
    RESTORE_STATE
    __asm jmp dword ptr [g_rx_return]
    __asm drop_packet:
    RESTORE_STATE
    __asm {
        pop edi
        pop esi
        pop ebx
        ret
    }
}

__declspec(naked) void join_hook() {
    SAVE_STATE
    __asm {
        push dword ptr [ebp+4]
        call on_join
        add esp, 4
    }
    RESTORE_STATE
    __asm jmp dword ptr [g_join_return]
}

__declspec(naked) void clear_hook() {
    // Original packet read is pure; retain its returned count and flags.
    __asm call dword ptr [g_read_member]
    SAVE_STATE
    __asm {
        push dword ptr [ebp+28]
        push dword ptr [ebp+4]
        call on_begin
        add esp, 8
    }
    RESTORE_STATE
    __asm jmp dword ptr [g_clear_return]
}

__declspec(naked) void add_hook() {
    __asm call dword ptr [g_read_member]
    SAVE_STATE
    __asm {
        push dword ptr [ebp+28]
        push dword ptr [ebp+4]
        call on_member
        add esp, 8
    }
    RESTORE_STATE
    __asm jmp dword ptr [g_add_return]
}

__declspec(naked) void active_hook() {
    SAVE_STATE
    __asm {
        push dword ptr [ebp+4]
        call on_finish
        add esp, 4
    }
    RESTORE_STATE
    __asm {
        mov ecx, [eax]
        call dword ptr [ecx+20h]
        jmp dword ptr [g_active_return]
    }
}

struct Patch {
    uintptr_t address;
    unsigned char original[5];
    void (*hook)();
    unsigned char jump[5];
    DWORD protection;
};
Patch g_patches[] = {
    {0x005B77E4, {0x53,0x56,0x57,0x8B,0xF1}, rx_hook},
    {0x005B896C, {0xE9,0xE5,0x14,0x00,0x00}, join_hook},
    {0x005B89C0, {0xE8,0x97,0xB7,0xFF,0xFF}, clear_hook},
    {0x005B89CF, {0xE8,0x88,0xB7,0xFF,0xFF}, add_hook},
    {0x005B8A34, {0x8B,0x08,0xFF,0x51,0x20}, active_hook},
};

bool bytes_equal(uintptr_t address, const unsigned char* bytes, size_t count) {
    __try { return memcmp(reinterpret_cast<void*>(address), bytes, count) == 0; }
    __except (EXCEPTION_EXECUTE_HANDLER) { return false; }
}

bool signatures_match() {
    for (const Patch& patch : g_patches)
        if (!bytes_equal(patch.address, patch.original, 5)) return false;
    static const unsigned char command[] = {
        0x8B,0x40,0x08,0x85,0xC0,0x74,0x05,0x0F,0xB7,0x40,0x04,0xC3,0x33,0xC0,0xC3};
    static const unsigned char read[] = {
        0x51,0x8B,0xD4,0xB9,0x04,0,0,0,0xE8,0x1B,0xFD,0xFF,0xFF,0x8B,0x04,0x24,0x5A,0xC3};
    static const unsigned char kill[] = {
        0x55,0x8B,0xEC,0x83,0xC4,0xEC,0x53,0x56,0x57,0x8B,0xFA,0x8B,0xD8};
    return bytes_equal(g_get_command, command, sizeof(command)) &&
           bytes_equal(g_read_member, read, sizeof(read)) &&
           bytes_equal(g_kill_client, kill, sizeof(kill));
}

// Prepare all handles/protections before suspension. While threads are stopped,
// do not allocate, log, take locks, or call the loader (they may own its locks).
// Busy instruction pointers cause a retry rather than resuming inside a JMP.
enum class InstallResult { Installed, Retry, Incompatible, Failed };
InstallResult install_hooks() {
    if (!signatures_match()) return InstallResult::Incompatible;
    if (!IsProcessorFeaturePresent(PF_XMMI_INSTRUCTIONS_AVAILABLE))
        return InstallResult::Incompatible;
    if (reinterpret_cast<uintptr_t>(GetModuleHandleW(nullptr)) != 0x00400000)
        return InstallResult::Incompatible;
    HMODULE pinned;
    // Permanent forwarding hooks: never unload code beneath a network callback.
    // Disable/shutdown only gates decisions; DLL upgrades require a game restart.
    if (!GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS |
                           GET_MODULE_HANDLE_EX_FLAG_PIN,
                           reinterpret_cast<LPCWSTR>(&StartAnticheatModule), &pinned))
        return InstallResult::Failed;
    HANDLE snapshot = CreateToolhelp32Snapshot(TH32CS_SNAPTHREAD, 0);
    if (snapshot == INVALID_HANDLE_VALUE) return InstallResult::Retry;
    HANDLE threads[256] = {};
    unsigned count = 0;
    bool ready = true;
    THREADENTRY32 entry = {sizeof(entry)};
    if (!Thread32First(snapshot, &entry)) ready = false;
    else do {
        if (entry.th32OwnerProcessID != GetCurrentProcessId() ||
            entry.th32ThreadID == GetCurrentThreadId()) continue;
        if (count == _countof(threads)) { ready = false; break; }
        HANDLE thread = OpenThread(THREAD_SUSPEND_RESUME | THREAD_GET_CONTEXT |
                                  THREAD_QUERY_INFORMATION, FALSE, entry.th32ThreadID);
        if (!thread) { ready = false; break; }
        threads[count++] = thread;
    } while (Thread32Next(snapshot, &entry));
    CloseHandle(snapshot);

    unsigned writable = 0;
    if (ready) for (Patch& patch : g_patches) {
        patch.jump[0] = 0xE9;
        int32_t offset = static_cast<int32_t>(reinterpret_cast<uintptr_t>(patch.hook)
                                             - patch.address - 5);
        memcpy(patch.jump + 1, &offset, 4);
        if (!VirtualProtect(reinterpret_cast<void*>(patch.address), 5,
                            PAGE_EXECUTE_READWRITE, &patch.protection)) {
            ready = false;
            break;
        }
        ++writable;
    }
    unsigned suspended = 0;
    if (ready) for (unsigned i = 0; i < count; ++i) {
        if (SuspendThread(threads[i]) == DWORD(-1)) { ready = false; break; }
        ++suspended;
        CONTEXT context = {};
        context.ContextFlags = CONTEXT_CONTROL;
        if (!GetThreadContext(threads[i], &context)) { ready = false; break; }
        for (const Patch& patch : g_patches)
            if (context.Eip >= patch.address && context.Eip < patch.address + 5)
                ready = false;
        if (!ready) break;
    }
    InstallResult result = InstallResult::Retry;
    if (ready) {
        if (!signatures_match()) result = InstallResult::Incompatible;
        else {
            for (const Patch& patch : g_patches)
                memcpy(reinterpret_cast<void*>(patch.address), patch.jump, 5);
            if (FlushInstructionCache(GetCurrentProcess(), nullptr, 0))
                result = InstallResult::Installed;
            else {
                for (const Patch& patch : g_patches)
                    memcpy(reinterpret_cast<void*>(patch.address), patch.original, 5);
                FlushInstructionCache(GetCurrentProcess(), nullptr, 0);
                result = InstallResult::Failed;
            }
        }
    }
    // Reverse order matters: four sites share the same memory page.
    while (writable) {
        Patch& patch = g_patches[--writable];
        DWORD ignored;
        VirtualProtect(reinterpret_cast<void*>(patch.address), 5, patch.protection, &ignored);
    }
    while (suspended) ResumeThread(threads[--suspended]);
    for (unsigned i = 0; i < count; ++i) CloseHandle(threads[i]);
    return result;
}

bool sibling_ini_path(char (&path)[MAX_PATH]) {
    const DWORD length = GetModuleFileNameA(nullptr, path, MAX_PATH);
    if (!length || length >= MAX_PATH) return false;
    size_t prefix = length;
    while (prefix && path[prefix - 1] != '\\' && path[prefix - 1] != '/')
        --prefix;
    static const char name[] = "cossacks_patch.ini";
    if (!prefix || prefix + sizeof(name) > MAX_PATH) return false;
    memcpy(path + prefix, name, sizeof(name));
    return true;
}

void log_event(EventKind kind, uint32_t id, uint32_t command) {
    using RuntimeLog::Fix;
    using RuntimeLog::Level;
    switch (kind) {
    case Added:
        RuntimeLog::Write(Fix::Anticheat, Level::Info,
            "[Anticheat] roster add id=%u", id);
        break;
    case Armed:
        RuntimeLog::Write(Fix::Anticheat, Level::Info,
            "[Anticheat] roster captured (%u IDs)", id);
        break;
    case Unarmed:
        RuntimeLog::Write(Fix::Anticheat, Level::Warn,
            "[Anticheat] incomplete/invalid roster; protection waiting");
        break;
    case JoinKill:
        RuntimeLog::Write(Fix::Anticheat, Level::Warn,
            "[Anticheat] rejected join id=%u", id);
        break;
    case Kill:
        RuntimeLog::Write(Fix::Anticheat, Level::Warn,
            "[Anticheat] rejected packet sender=%u cmd=0x%X", id, command);
        break;
    case Allow:
        RuntimeLog::Write(Fix::Anticheat, Level::Info,
            "[Anticheat] allowed service packet sender=%u cmd=0x%X", id, command);
        break;
    }
}

void drain_events() {
    Event events[_countof(g_events)];
    AcquireSRWLockExclusive(&g_lock);
    const unsigned count = g_size, lost = g_lost;
    for (unsigned i = 0; i < count; ++i)
        events[i] = g_events[(g_head + i) % _countof(g_events)];
    g_head = g_size = g_lost = 0;
    ReleaseSRWLockExclusive(&g_lock);
    for (unsigned i = 0; i < count; ++i)
        log_event(events[i].kind, events[i].id, events[i].command);
    if (lost && g_logging.system)
        RuntimeLog::Write(RuntimeLog::Fix::Anticheat, RuntimeLog::Level::Warn,
            "[Anticheat] log queue full: %u messages suppressed", lost);
}

DWORD WINAPI bootstrap(LPVOID) {
    char ini[MAX_PATH]{};
    const bool have_ini = sibling_ini_path(ini);
    const auto setting = [&](const char* key, int default_value) {
        return have_ini ? GetPrivateProfileIntA(
            "Anticheat", key, default_value, ini) != 0 : default_value != 0;
    };
    if (!setting("Enabled", 1)) return 0;
    g_logging.kills = setting("LogKills", 1);
    g_logging.roster = setting("LogRoster", 1);
    g_logging.allow = setting("LogAllow", 0);
    g_logging.system = setting("LogSystem", 1);

    bool reported_retry = false;
    for (;;) {
        const InstallResult result = install_hooks();
        if (result == InstallResult::Installed) break;
        if (result != InstallResult::Retry) {
            if (g_logging.system)
                RuntimeLog::Write(RuntimeLog::Fix::Anticheat, RuntimeLog::Level::Error,
                    "[Anticheat] installation refused: incompatible/conflicting game code or patch failure");
            return 0;
        }
        if (!reported_retry && g_logging.system) {
            RuntimeLog::Write(RuntimeLog::Fix::Anticheat, RuntimeLog::Level::Warn,
                "[Anticheat] patch sites or threads busy; retrying installation");
            reported_retry = true;
        }
        Sleep(1500);
    }
    AcquireSRWLockExclusive(&g_lock);
    g_enabled = true;
    ReleaseSRWLockExclusive(&g_lock);
    if (g_logging.system)
        RuntimeLog::Write(RuntimeLog::Fix::Anticheat, RuntimeLog::Level::Info,
            "[Anticheat] hooks installed; waiting for starting roster (0x1A3)");
    for (;;) {
        Sleep(1000);
        drain_events();
    }
}
} // namespace

void StartAnticheatModule() {
    HANDLE worker = CreateThread(nullptr, 0, bootstrap, nullptr, 0, nullptr);
    if (worker)
        CloseHandle(worker);
    else
        RuntimeLog::Write(RuntimeLog::Fix::Anticheat, RuntimeLog::Level::Error,
            "[Anticheat] could not start installation worker (Win32=%lu)", GetLastError());
}
