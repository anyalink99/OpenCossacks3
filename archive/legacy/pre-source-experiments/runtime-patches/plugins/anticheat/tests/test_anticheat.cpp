// Runs the production x86 hooks against fake game memory in THIS process.
// No game process is opened, injected into, disconnected, or modified.
//
// How the test works:
//
// 1. Include the implementation.
//    ANTICHEAT_TEST enables test-specific setup, then anticheat.cpp is included
//    directly so the tests exercise the actual policy, hooks, and lifecycle.
//
// 2. Create fake game memory.
//    Allocate a relocated game-code fixture containing the expected instruction
//    bytes and redirect the hook addresses into it. Fake structures represent
//    the network session, clients, and packets.
//
// 3. Exercise the real hooks.
//    Simulate roster capture, reconnects, unknown joins, and packets around the
//    0x3E9 boundary. A fake LanKillClient records who would be disconnected;
//    a dispatch counter confirms rejected packets never reach dispatch.
//
// 4. Check correctness.
//    Verify registers, flags, and floating-point state survive hook execution.
//    Also check signature rejection, patch installation, roster limits,
//    lifecycle behavior, and all 16 combinations of the logging options.
//
// 5. Load the built DLL.
//    Check its exported interface and GUI settings schema, then confirm schema
//    discovery allows the DLL to unload without pinning it in the test process.
//
// Run from native_mods: .\plugins\anticheat\tests\build.bat
// A failed CHECK prints its source line and exits with an error; success prints
// a PASS count. No network traffic is sent. Live multiplayer still needs testing.
#define ANTICHEAT_TEST
#include "../anticheat.cpp"
#include <stdio.h>
#include <stdlib.h>
#include <stdarg.h>

#define CHECK(expr) do { if (!(expr)) { \
    fprintf(stderr, "FAIL line %d: %s\n", __LINE__, #expr); exit(1); } } while (0)

namespace {
unsigned g_checks = 0;
unsigned g_dispatched = 0, g_kills = 0, g_callbacks = 0;
bool g_callback_armed = false;
uintptr_t g_killed_lan = 0;
int32_t g_killed_id = 0, g_read_value = 0;
uintptr_t g_site, g_eax, g_edx, g_ecx, g_esi;
struct Registers { DWORD edi, esi, ebp, esp, ebx, edx, ecx, eax, flags; } g_observed;
__declspec(align(16)) unsigned char g_fp_before[512] = {};
__declspec(align(16)) unsigned char g_fp_after[512] = {};
unsigned char g_lan[0xA0] = {}, g_client[0x20] = {};
unsigned char g_data[8] = {};
struct Packet { DWORD unused[2]; void* data; } g_packet = {{0,0}, g_data};
bool g_config_enabled = false, g_config_allow = false;
bool g_config_kills = true, g_config_roster = true, g_config_system = true;
int g_mode = 0;
unsigned g_logs = 0;
unsigned g_written[6] = {};
uintptr_t g_fixture = 0;
uintptr_t at(uintptr_t original) { return g_fixture + original - 0x005B0000; }

__declspec(naked) void fake_kill() {
    __asm {
        mov g_killed_lan, eax
        mov g_killed_id, edx
        inc g_kills
        // Deliberately trash caller-saved state, including FP/SSE.
        mov eax, 0deadbeefh
        mov ecx, 0baadf00dh
        mov edx, 0aabbccddh
        pxor xmm0, xmm0
        fldz
        ret
    }
}

__declspec(naked) void fake_read() {
    __asm {
        mov eax, g_read_value
        stc
        ret
    }
}

void callback_body() { ++g_callbacks; g_callback_armed = g_roster.active; }
__declspec(naked) void fake_callback() {
    __asm {
        pushfd
        pushad
        call callback_body
        popad
        popfd
        ret
    }
}

__declspec(naked) void rx_continue() {
    __asm {
        pushfd
        inc g_dispatched
        popfd
        pop edi
        pop esi
        pop ebx
        ret
    }
}

__declspec(naked) void plain_return() { __asm ret }

// Invoke a patched site with Delphi register arguments. Verify everything the
// injected C++ helper could clobber, including the stack and direction flag.
__declspec(naked) void invoke() {
    __asm {
        pushfd
        pushad
        fxsave g_fp_before
        mov eax, g_eax
        mov edx, g_edx
        mov ecx, g_ecx
        mov esi, g_esi
        mov ebx, 11223344h
        mov edi, 55667788h
        mov ebp, 12345678h
        push 646h // DF set: helpers must clear it and restore it on return
        popfd
        call dword ptr [g_site]
        pushfd
        pushad
        fxsave g_fp_after
        cld
        mov esi, esp
        lea edi, g_observed
        mov ecx, 9
        rep movsd
        add esp, 36
        popad
        popfd
        ret
    }
}

void write_jump(uintptr_t at, void (*fn)()) {
    unsigned char* dst = reinterpret_cast<unsigned char*>(at);
    dst[0] = 0xE9;
    int32_t relative = static_cast<int32_t>(reinterpret_cast<uintptr_t>(fn) - at - 5);
    memcpy(dst + 1, &relative, 4);
}

void make_fixture() {
    void* fixture = VirtualAlloc(nullptr, 0x10000,
                                MEM_RESERVE | MEM_COMMIT, PAGE_EXECUTE_READWRITE);
    CHECK(fixture != nullptr);
    g_fixture = reinterpret_cast<uintptr_t>(fixture);
    // Keep every relative game address intact, relocating the fixture as a whole
    // so Windows heap/ASLR mappings cannot collide with the original low VAs.
    for (Patch& p : g_patches) p.address = at(p.address);
    g_get_command = at(g_get_command);
    g_read_member = at(g_read_member);
    g_kill_client = at(g_kill_client);
    g_rx_return = at(g_rx_return);
    g_join_return = at(g_join_return);
    g_clear_return = at(g_clear_return);
    g_add_return = at(g_add_return);
    g_active_return = at(g_active_return);
    for (const Patch& p : g_patches) memcpy(reinterpret_cast<void*>(p.address), p.original, 5);
    const unsigned char command[] = {
        0x8B,0x40,0x08,0x85,0xC0,0x74,0x05,0x0F,0xB7,0x40,0x04,0xC3,0x33,0xC0,0xC3};
    const unsigned char read[] = {
        0x51,0x8B,0xD4,0xB9,0x04,0,0,0,0xE8,0x1B,0xFD,0xFF,0xFF,0x8B,0x04,0x24,0x5A,0xC3};
    const unsigned char kill[] = {
        0x55,0x8B,0xEC,0x83,0xC4,0xEC,0x53,0x56,0x57,0x8B,0xFA,0x8B,0xD8};
    memcpy(reinterpret_cast<void*>(g_get_command), command, sizeof(command));
    memcpy(reinterpret_cast<void*>(g_read_member), read, sizeof(read));
    memcpy(reinterpret_cast<void*>(g_kill_client), kill, sizeof(kill));
    write_jump(g_rx_return, rx_continue);
    write_jump(g_join_return, plain_return);
    write_jump(g_clear_return, plain_return);
    write_jump(g_add_return, plain_return);
    write_jump(g_active_return, plain_return);
    FlushInstructionCache(GetCurrentProcess(), nullptr, 0);
}

void check_registers(DWORD eax, DWORD ecx, DWORD esi, DWORD flags = 0x646) {
    CHECK(g_observed.eax == eax);
    CHECK(g_observed.ecx == ecx);
    CHECK(g_observed.edx == g_edx);
    CHECK(g_observed.esi == esi);
    CHECK(g_observed.ebx == 0x11223344);
    CHECK(g_observed.edi == 0x55667788);
    CHECK(g_observed.ebp == 0x12345678);
    CHECK((g_observed.flags & 0xED7) == flags);
    // FXSAVE stores x87, MXCSR and XMM registers through byte 287 on x86.
    CHECK(memcmp(g_fp_before, g_fp_after, 288) == 0);
    ++g_checks;
}

void receive(int32_t id, uint16_t command, bool drop = false) {
    *reinterpret_cast<int32_t*>(g_client + 0x10) = id;
    *reinterpret_cast<uint16_t*>(g_data + 4) = command;
    g_site = at(0x005B77E4);
    g_eax = reinterpret_cast<uintptr_t>(g_lan);
    g_edx = reinterpret_cast<uintptr_t>(g_client);
    g_ecx = reinterpret_cast<uintptr_t>(&g_packet);
    g_esi = 0x87654321;
    unsigned before_dispatch = g_dispatched, before_kills = g_kills;
    invoke();
    check_registers(g_eax, g_ecx, g_esi);
    CHECK(g_dispatched == before_dispatch + (drop ? 0 : 1));
    CHECK(g_kills == before_kills + (drop ? 1 : 0));
    if (drop) {
        CHECK(g_killed_lan == reinterpret_cast<uintptr_t>(g_lan));
        CHECK(g_killed_id == id);
    }
}

void read_site(uintptr_t site, int32_t value) {
    g_site = at(site);
    g_read_value = value;
    g_eax = reinterpret_cast<uintptr_t>(&g_packet);
    g_esi = reinterpret_cast<uintptr_t>(g_lan);
    g_ecx = 0xAABBCCDD;
    g_edx = 0x10101010;
    invoke();
    check_registers(static_cast<DWORD>(value), g_ecx, g_esi, 0x647);
}

void finish_roster() {
    uintptr_t table[9] = {};
    table[8] = reinterpret_cast<uintptr_t>(fake_callback);
    uintptr_t* object = table;
    g_site = at(0x005B8A34);
    g_eax = reinterpret_cast<uintptr_t>(&object);
    g_esi = reinterpret_cast<uintptr_t>(g_lan);
    g_ecx = 0;
    g_edx = 0x10101010;
    unsigned calls = g_callbacks;
    invoke();
    check_registers(g_eax, reinterpret_cast<uintptr_t>(table), g_esi);
    CHECK(g_callbacks == calls + 1);
}

void capture_roster() {
    read_site(0x005B89C0, 2);
    CHECK(!g_roster.active);
    receive(99, 0x3E9); // no decisions until the whole roster is captured
    read_site(0x005B89CF, 11);
    read_site(0x005B89CF, 22);
    finish_roster();
    CHECK(g_roster.active && g_callback_armed);
}

void join(int32_t id, bool reject) {
    *reinterpret_cast<int32_t*>(g_lan + 0x98) = id;
    // This site is AFTER leShellSessionJoin. The hook must not replay it.
    unsigned calls = g_callbacks, kills = g_kills;
    g_site = at(0x005B896C);
    g_eax = 0x10;
    g_edx = 0x20;
    g_ecx = 0x30;
    g_esi = reinterpret_cast<uintptr_t>(g_lan);
    invoke();
    check_registers(g_eax, g_ecx, g_esi);
    CHECK(g_callbacks == calls);
    CHECK(g_kills == kills + (reject ? 1 : 0));
    if (reject) CHECK(g_killed_id == id && g_killed_lan == g_esi);
}

DWORD WINAPI idle_thread(void*) { return 0; }
void test_install() {
    CHECK(signatures_match());
    // Any hook conflict refuses the ENTIRE transaction.
    for (Patch& p : g_patches) {
        *reinterpret_cast<unsigned char*>(p.address) ^= 1;
        CHECK(install_hooks() == InstallResult::Incompatible);
        *reinterpret_cast<unsigned char*>(p.address) ^= 1;
        CHECK(signatures_match());
    }
    *reinterpret_cast<unsigned char*>(g_kill_client) ^= 1;
    CHECK(install_hooks() == InstallResult::Incompatible);
    *reinterpret_cast<unsigned char*>(g_kill_client) ^= 1;

    HANDLE thread = CreateThread(nullptr, 0, idle_thread, nullptr, CREATE_SUSPENDED, nullptr);
    CHECK(thread != nullptr);
    CONTEXT original = {};
    original.ContextFlags = CONTEXT_CONTROL;
    CHECK(GetThreadContext(thread, &original));
    CONTEXT busy = original;
    busy.Eip = at(0x005B89C2); // parked in the middle of a soon-to-be-replaced CALL
    CHECK(SetThreadContext(thread, &busy));
    CHECK(install_hooks() == InstallResult::Retry);
    CHECK(signatures_match());
    CHECK(SetThreadContext(thread, &original));
    CHECK(ResumeThread(thread) == 1); // installer balanced its suspend count
    CHECK(WaitForSingleObject(thread, 5000) == WAIT_OBJECT_0);
    CloseHandle(thread);
    ++g_checks;
}

void test_policy() {
    using anticheat::Roster;
    using anticheat::Verdict;
    Roster roster;
    CHECK(roster.packet(1, 10, 0xFFFFFFFF, true) == Verdict::Pass);
    roster.begin(1, 4);
    CHECK(roster.add(1, 10));
    CHECK(!roster.add(1, 10)); // duplicate does not consume whitelist capacity
    CHECK(!roster.add(1, 0));
    CHECK(!roster.add(1, -1));
    CHECK(roster.finish(1));
    CHECK(roster.count == 1);
    CHECK(roster.packet(1, 10, 0xFFFFFFFF, true) == Verdict::Pass);
    CHECK(roster.packet(1, 20, 0x3E8, true) == Verdict::AllowService);
    CHECK(roster.packet(1, 20, 0x3E9, true) == Verdict::Kill);
    CHECK(roster.packet(1, 20, 0xFFFFFFFF, true) == Verdict::Kill);
    CHECK(roster.packet(1, 20, 0x3E9, false) == Verdict::Pass);
    CHECK(roster.packet(2, 20, 0x3E9, true) == Verdict::Pass);
    CHECK(!roster.unknown(1, 0, true) && !roster.unknown(1, -1, true));
    roster.begin(1, 32);
    for (int32_t id = 1; id <= 32; ++id) CHECK(roster.add(1, id));
    CHECK(roster.finish(1) && roster.count == 32);
    roster.begin(1, 33);
    CHECK(!roster.finish(1));
    roster.begin(1, 0);
    CHECK(!roster.finish(1));
    roster.begin(1, -1);
    CHECK(!roster.finish(1));
    roster.begin(1, 2);
    roster.add(1, 10);
    CHECK(!roster.finish(1)); // truncated roster cannot evict legitimate peers
    roster.begin(1, 1);
    roster.add(1, 10);
    roster.add(1, 20);
    CHECK(!roster.finish(1)); // overflow cannot silently truncate a whitelist
    roster.begin(1, 1);
    CHECK(!roster.add(2, 10) && !roster.finish(2));
    roster.reset();
    CHECK(!roster.active && !roster.collecting && roster.owner == 0);
    ++g_checks;
}

void log_stub(const char*, const char* format, ...) {
    ++g_logs;
    char line[1024];
    va_list args;
    va_start(args, format);
    vsnprintf(line, sizeof(line), format, args);
    va_end(args);
    if (strstr(line, "JOIN KILL")) ++g_written[JoinKill];
    else if (strstr(line, "] KILL")) ++g_written[Kill];
    else if (strstr(line, "] ALLOW")) ++g_written[Allow];
    else if (strstr(line, "WL add")) ++g_written[Added];
    else if (strstr(line, "roster captured")) ++g_written[Armed];
    else if (strstr(line, "invalid/incomplete roster")) ++g_written[Unarmed];
}
int mode_stub() { return g_mode; }
bool config_stub(const char*, const char* key, bool fallback) {
    if (strcmp(key, "enabled") == 0) return g_config_enabled;
    if (strcmp(key, "log_kills") == 0) return g_config_kills;
    if (strcmp(key, "log_roster") == 0) return g_config_roster;
    if (strcmp(key, "log_allow") == 0) return g_config_allow;
    if (strcmp(key, "log_system") == 0) return g_config_system;
    return fallback;
}

void test_logging_controls(const c3::HostApi* api) {
    drain_events();
    // Every combination must independently control its category while the
    // existing x86 helpers still verify dispatch, disconnects, and registers.
    for (unsigned mask = 0; mask < 16; ++mask) {
        g_config_kills = (mask & 1) != 0;
        g_config_roster = (mask & 2) != 0;
        g_config_allow = (mask & 4) != 0;
        g_config_system = (mask & 8) != 0;
        configure();
        memset(g_written, 0, sizeof(g_written));
        unsigned logs = g_logs;
        capture_roster();
        receive(99, 0x3E8);
        receive(99, 0x3E9, true);
        join(99, true);
        read_site(0x005B89C0, 33);
        finish_roster();
        unsigned expected = (g_config_kills ? 2 : 0) +
                            (g_config_roster ? 4 : 0) + (g_config_allow ? 1 : 0);
        CHECK(g_size == expected && g_lost == 0);
        drain_events();
        CHECK(g_logs == logs + expected);
        CHECK(g_written[Kill] == (g_config_kills ? 1u : 0u));
        CHECK(g_written[JoinKill] == (g_config_kills ? 1u : 0u));
        CHECK(g_written[Added] == (g_config_roster ? 2u : 0u));
        CHECK(g_written[Armed] == (g_config_roster ? 1u : 0u));
        CHECK(g_written[Unarmed] == (g_config_roster ? 1u : 0u));
        CHECK(g_written[Allow] == (g_config_allow ? 1u : 0u));

        logs = g_logs;
        g_config_enabled = false;
        configure();
        g_config_enabled = true;
        configure();
        g_mode = 2;
        c3plugin_tick();
        g_mode = 0;
        c3plugin_tick();
        c3plugin_shutdown();
        c3plugin_init(api);
        CHECK(g_logs == logs + (g_config_system ? 5 : 0));
        ++g_checks;
    }

    // Switching off a category before draining suppresses already queued logs.
    capture_roster();
    drain_events();
    receive(99, 0x3E9, true);
    join(99, true);
    g_config_kills = false;
    configure();
    unsigned logs = g_logs;
    drain_events();
    CHECK(g_logs == logs);
    receive(99, 0x3E9, true);
    join(99, true);
    CHECK(g_size == 0 && g_lost == 0);

    // System logging off also suppresses overflow notices, not the ALLOW events themselves.
    g_config_system = false;
    configure();
    for (unsigned i = 0; i < 130; ++i) receive(99, 1);
    CHECK(g_size == 128 && g_lost == 2);
    logs = g_logs;
    drain_events();
    CHECK(g_logs == logs + 128);

    g_config_kills = g_config_roster = g_config_system = true;
    g_config_allow = false;
    configure();
    ++g_checks;
}

void test_hooks_and_lifecycle() {
    c3::HostApi api = {};
    api.api_version = c3::HOST_API_VERSION;
    api.log = log_stub;
    api.get_project_mode = mode_stub;
    api.config_bool = config_stub;
    CHECK(strcmp(c3plugin_manifest()->name, "anticheat") == 0);
    CHECK(c3plugin_get_schema()->field_count == 5);
    c3plugin_init(&api);
    CHECK(!g_installed && signatures_match()); // disabled/schema loading has no hooks

    // System logging applies to the initial refusal and installation too.
    unsigned initial_logs = g_logs;
    *reinterpret_cast<unsigned char*>(g_kill_client) ^= 1;
    g_config_system = false;
    g_config_enabled = true;
    configure();
    CHECK(g_failed && !g_installed && g_logs == initial_logs);
    g_config_enabled = false;
    configure();
    g_config_system = true;
    g_config_enabled = true;
    configure();
    CHECK(g_failed && !g_installed && g_logs == initial_logs + 1);
    *reinterpret_cast<unsigned char*>(g_kill_client) ^= 1;
    g_config_enabled = false;
    configure();
    g_config_system = false;

    DWORD previous;
    CHECK(VirtualProtect(reinterpret_cast<void*>(g_fixture), 0x10000,
                         PAGE_EXECUTE_READ, &previous));
    g_config_enabled = true;
    configure();
    CHECK(g_installed && g_enabled);
    CHECK(g_logs == initial_logs + 1);
    g_config_system = true;
    configure();
    for (const Patch& p : g_patches) {
        CHECK(bytes_equal(p.address, p.jump, 5));
        MEMORY_BASIC_INFORMATION info = {};
        CHECK(VirtualQuery(reinterpret_cast<void*>(p.address), &info, sizeof(info)) != 0);
        CHECK(info.Protect == PAGE_EXECUTE_READ);
    }
    // Keep the actual packet-opcode helper; substitute only engine side effects.
    g_read_member = reinterpret_cast<uintptr_t>(fake_read);
    g_kill_client = reinterpret_cast<uintptr_t>(fake_kill);
    receive(99, 0x3E9); // attaching mid-match must wait for a roster
    capture_roster();
    receive(11, 0xFFFF);
    receive(22, 0x3E9);
    receive(0, 0xFFFF);
    receive(-1, 0xFFFF);
    receive(99, 0x3E8);
    receive(99, 0x3E9, true);
    receive(99, 0xFFFF, true);
    join(11, false);
    join(22, false);
    join(99, true);
    join(0, false);
    CHECK(on_receive(nullptr, g_client, &g_packet) == 0);
    CHECK(on_receive(g_lan, nullptr, &g_packet) == 0);
    CHECK(on_receive(g_lan, g_client, nullptr) == 0);

    drain_events();
    receive(99, 1);
    CHECK(g_size == 0); // service logs off by default
    g_config_allow = true;
    configure();
    for (unsigned i = 0; i < 200; ++i) receive(99, 1);
    CHECK(g_size == 128 && g_lost == 72);
    unsigned logs = g_logs;
    c3plugin_tick();
    CHECK(g_size == 0 && g_lost == 0 && g_logs == logs + 129);

    g_config_enabled = false;
    configure();
    receive(99, 0x3E9);
    join(99, false);
    g_config_enabled = true;
    configure();
    receive(99, 0x3E9, true);

    // New roster replaces old identities, rather than growing forever.
    read_site(0x005B89C0, 1);
    read_site(0x005B89CF, 33);
    finish_roster();
    receive(11, 0x3E9, true);
    receive(33, 0x3E9);
    read_site(0x005B89C0, 33);
    finish_roster();
    CHECK(!g_roster.active && !g_callback_armed);
    receive(99, 0x3E9);

    capture_roster();
    g_mode = 2;
    c3plugin_tick();
    g_mode = 0;
    c3plugin_tick();
    CHECK(!g_roster.active);
    receive(99, 0x3E9);
    capture_roster();
    c3plugin_shutdown();
    CHECK(!g_enabled && !g_api);
    receive(99, 0x3E9);
    join(99, false);
    c3plugin_init(&api); // retained hooks may safely reinitialize after host reload
    receive(99, 0x3E9); // fresh roster required
    capture_roster();
    receive(99, 0x3E9, true);
    test_logging_controls(&api);
    c3plugin_shutdown();
    ++g_checks;
}

void test_dll_discovery() {
    HMODULE module = LoadLibraryW(L"..\\anticheat.dll");
    CHECK(module != nullptr);
    auto schema = reinterpret_cast<c3::PluginGetSchemaFn>(GetProcAddress(module, C3_PLUGIN_EXPORT_SCHEMA));
    auto manifest = reinterpret_cast<c3::PluginManifestFn>(GetProcAddress(module, C3_PLUGIN_EXPORT_MANIFEST));
    auto init = reinterpret_cast<c3::PluginInitFn>(GetProcAddress(module, C3_PLUGIN_EXPORT_INIT));
    auto tick = reinterpret_cast<c3::PluginTickFn>(GetProcAddress(module, C3_PLUGIN_EXPORT_TICK));
    auto shutdown = reinterpret_cast<c3::PluginShutdownFn>(GetProcAddress(module, C3_PLUGIN_EXPORT_SHUTDOWN));
    CHECK(schema && manifest && init && tick && shutdown);
    CHECK(schema()->field_count == 5 && !schema()->fields[0].bdef);
    const char* keys[] = {"log_kills", "log_roster", "log_allow", "log_system"};
    const bool defaults[] = {true, true, false, true};
    for (unsigned i = 0; i < _countof(keys); ++i) {
        CHECK(strcmp(schema()->fields[i + 1].key, keys[i]) == 0);
        CHECK(schema()->fields[i + 1].bdef == defaults[i]);
    }
    CHECK(strcmp(manifest()->name, "anticheat") == 0);
    CHECK(FreeLibrary(module));
    CHECK(GetModuleHandleW(L"anticheat.dll") == nullptr); // GUI discovery did not pin it
    ++g_checks;
}
} // namespace

int main() {
    test_policy();
    make_fixture();
    test_install();
    test_hooks_and_lifecycle();
    test_dll_discovery();
    printf("PASS: %u checks of policy, x86 hook ABI, patch installation and lifecycle\n", g_checks);
    return 0;
}
