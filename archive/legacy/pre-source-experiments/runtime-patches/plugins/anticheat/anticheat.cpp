#include <windows.h>
#include <tlhelp32.h>
#include <stdint.h>
#include <string.h>
#include "../../shared/c3_plugin.h"
#include "guard_policy.h"

#if !defined(_M_IX86)
#error anticheat requires the MSVC x86 compiler.
#endif

namespace {
const c3::HostApi* g_api = nullptr; // host worker only; never used by game hooks
HMODULE g_self = nullptr;
SRWLOCK g_lock = SRWLOCK_INIT;
anticheat::Roster g_roster;
bool g_enabled = false;
bool g_installed = false;
bool g_failed = false;
bool g_reported_retry = false;
DWORD g_last_config = 0;
int g_last_mode = -1;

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
Logging g_logging; // read/write under g_lock; system is used on the host worker only

template <typename... Args>
void log_system(const char* format, Args... args) {
    if (g_logging.system) g_api->log("anticheat", format, args...);
}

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
    anticheat::Verdict verdict = command == 0x66
        ? anticheat::Verdict::Kill
        : g_roster.packet(reinterpret_cast<uintptr_t>(lan), id, command, g_enabled);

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
#ifndef ANTICHEAT_TEST
    if (reinterpret_cast<uintptr_t>(GetModuleHandleW(nullptr)) != 0x00400000)
        return InstallResult::Incompatible;
    HMODULE pinned;
    // Permanent forwarding hooks: never unload code beneath a network callback.
    // Disable/shutdown only gates decisions; DLL upgrades require a game restart.
    if (!GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS |
                           GET_MODULE_HANDLE_EX_FLAG_PIN,
                           reinterpret_cast<LPCWSTR>(g_self), &pinned))
        return InstallResult::Failed;
#endif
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

void drain_events() {
    Event events[_countof(g_events)];
    AcquireSRWLockExclusive(&g_lock);
    unsigned count = g_size, lost = g_lost;
    Logging logging = g_logging;
    for (unsigned i = 0; i < count; ++i)
        events[i] = g_events[(g_head + i) % _countof(g_events)];
    g_head = g_size = g_lost = 0;
    ReleaseSRWLockExclusive(&g_lock);
    for (unsigned i = 0; i < count; ++i) {
        const Event& e = events[i];
        // A runtime toggle also suppresses matching events still in the queue.
        if (!logging.permits(e.kind)) continue;
        switch (e.kind) {
        case Added: g_api->log("anticheat", "[ANTICHEAT] WL add id=%u\n", e.id); break;
        case Armed: g_api->log("anticheat", "[ANTICHEAT] roster captured (%u IDs)\n", e.id); break;
        case Unarmed: g_api->log("anticheat", "[ANTICHEAT] invalid/incomplete roster; protection waiting\n"); break;
        case JoinKill: g_api->log("anticheat", "[ANTICHEAT] JOIN KILL id=%u\n", e.id); break;
        default: g_api->log("anticheat", "[ANTICHEAT] %s sender=%u cmd=0x%X\n",
                            e.kind == Kill ? "KILL" : "ALLOW", e.id, e.command); break;
        }
    }
    if (lost) log_system("[ANTICHEAT] log queue full: %u messages suppressed\n", lost);
}

void configure() {
    bool enabled = g_api->config_bool("anticheat", "enabled", false);
    Logging logging;
    logging.kills = g_api->config_bool("anticheat", "log_kills", true);
    logging.roster = g_api->config_bool("anticheat", "log_roster", true);
    logging.allow = g_api->config_bool("anticheat", "log_allow", false);
    logging.system = g_api->config_bool("anticheat", "log_system", true);
    // Apply logging first so log_system also controls the initial install result.
    AcquireSRWLockExclusive(&g_lock);
    g_logging = logging;
    ReleaseSRWLockExclusive(&g_lock);
    if (!enabled) { g_failed = false; g_reported_retry = false; }
    if (enabled && !g_installed && !g_failed) {
        InstallResult result = install_hooks();
        g_installed = result == InstallResult::Installed;
        g_failed = result == InstallResult::Incompatible || result == InstallResult::Failed;
        if (g_installed) log_system("[ANTICHEAT] hooks installed; waiting for start roster (0x1A3). DLL updates require a game restart.\n");
        else if (g_failed) log_system("[ANTICHEAT] installation refused: incompatible/conflicting code or patch failure; protection OFF\n");
        else if (!g_reported_retry) {
            g_reported_retry = true;
            log_system("[ANTICHEAT] patch sites/threads busy or inaccessible; protection OFF, retrying installation\n");
        }
    }
    AcquireSRWLockExclusive(&g_lock);
    bool changed = g_enabled != (enabled && g_installed);
    g_enabled = enabled && g_installed;
    ReleaseSRWLockExclusive(&g_lock);
    if (changed) log_system("[ANTICHEAT] enforcement %s\n", enabled ? "enabled" : "disabled");
}

const c3::PluginField FIELDS[] = {
    {"enabled", "Intruder protection",
     "Enable before starting the match. Captures starting LanIDs, allows their reconnects, "
     "and rejects unknown joins/gameplay packets. Waits for a complete roster. "
     "Disable stops enforcement; installed hooks remain until game exit.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},
    {"log_kills", "1. Log rejected packets and joins",
     "Log KILL and JOIN KILL events. Disabling these logs does not stop rejection or disconnects.",
     c3::FT_BOOL, true,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},
    {"log_roster", "2. Log whitelist and roster",
     "Log WL add, roster captured, and invalid/incomplete roster events.",
     c3::FT_BOOL, true,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},
    {"log_allow", "3. Log allowed packets",
     "Log ALLOW events: unknown senders with command < 0x3E9, except 0x66 which is rejected. "
     "Bounded queue; excess messages are suppressed.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},
    {"log_system", "4. Log system events",
     "Log hooks installed/refused/retrying, enforcement changes, match end, shutdown, and log queue overflow.",
     c3::FT_BOOL, true,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},
};
const c3::PluginSchema SCHEMA = {1, "anticheat",
    "anticheat: starting-roster intruder defense. "
    "Not a general cheat detector. Restart the game to update this DLL.", FIELDS, _countof(FIELDS)};
const c3::PluginManifest MANIFEST = {"anticheat", "1.1.0", 200, 1};
} // namespace

extern "C" {
__declspec(dllexport) const c3::PluginManifest* c3plugin_manifest() { return &MANIFEST; }
__declspec(dllexport) const c3::PluginSchema* c3plugin_get_schema() { return &SCHEMA; }

__declspec(dllexport) void c3plugin_init(const c3::HostApi* api) {
    g_api = api;
    g_last_config = GetTickCount();
    g_last_mode = api->get_project_mode();
    configure();
}

__declspec(dllexport) void c3plugin_tick() {
    if (!g_api) return;

    DWORD now = GetTickCount();

    if (now - g_last_config >= 1500) {
        g_last_config = now;
        configure();
    }

    drain_events();
}

__declspec(dllexport) void c3plugin_shutdown() {
    AcquireSRWLockExclusive(&g_lock);
    g_enabled = false;
    g_roster.reset();
    ReleaseSRWLockExclusive(&g_lock);
    if (g_api) {
        drain_events();
        log_system("[ANTICHEAT] shutdown; enforcement OFF, forwarding hooks retained until process exit\n");
    }
    g_api = nullptr;
}
}

#ifndef ANTICHEAT_TEST
BOOL APIENTRY DllMain(HMODULE self, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) g_self = self;
    return TRUE; // Schema discovery must never patch or pin the GUI process.
}
#endif
