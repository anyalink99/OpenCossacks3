// host.cpp - c3patch.dll, host for the plugin-based architecture.
//
// loader.exe (c3patch.exe) injects ONLY c3patch.dll. This DLL loads plugins
// from plugins/*.dll (per [loader] plugins= in c3patch.ini), resolves their
// c3plugin_* exports, initializes them, and ticks them on schedule.
//
// Main thread flow:
//   1. setup_log_path + log bridge
//   2. wait ~2 sec for game init
//   3. read c3patch.ini [loader] plugins=
//   4. for each DLL: LoadLibraryA + GetProcAddress 4 functions
//      + call c3plugin_init(&host_api)
//   5. main tick loop: for each plugin, when now - last >= interval_ms,
//      call c3plugin_tick() and update last_tick. Sleep min(remaining
//      intervals, 50ms).
//   6. (on unload) shutdown - non-critical, OS handles cleanup.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <process.h>

#include "../shared/c3_addrs.h"
#include "../shared/c3_eval.h"
#include "../shared/c3_log.h"
#include "../shared/c3_log_bridge.h"
#include "../shared/c3_debugtext_bridge.h"
#include "../shared/c3_config.h"
#include "../shared/c3_version.h"
#include "../shared/c3_plugin.h"

namespace {

struct LoadedPlugin {
    HMODULE                  hmod;
    const c3::PluginManifest *manifest;
    c3::PluginInitFn         init_fn;
    c3::PluginTickFn         tick_fn;
    c3::PluginShutdownFn     shutdown_fn;
    DWORD                    last_tick_ms;
    // Per-plugin debug mode (verbose tick logging). Enabled via INI key
    // `_debug = 1` in the plugin section. Read by host in the tick loop.
    bool                     debug_mode;
    DWORD                    last_debug_check_ms;
    char                     full_dll_path[MAX_PATH];  // for hot-reload
    // Perf-stats
    DWORD                    tick_count;
    DWORD                    tick_total_ms;
    DWORD                    tick_max_ms;
};

constexpr int MAX_PLUGINS = 32;
LoadedPlugin g_plugins[MAX_PLUGINS];
int          g_plugin_count = 0;
HMODULE      g_self = nullptr;
char         g_ini_path[MAX_PATH] = {};

volatile bool g_shutting_down = false;
HANDLE        g_worker_thread = nullptr;
HWND          g_main_hwnd     = nullptr;

// -- Known engine-bug AV suppression (Vectored Exception Handler) ---
//
// Family of engine AV bugs that Delphi surfaces as a modal popup, freezing
// the game. Each bug site specifies:
//   - exact instruction address
//   - register to substitute with a valid pointer (our zero buffer)
//
// The VEH catches the AV before the Delphi handler. At a matching address,
// it replaces the listed register in ContextRecord with the address of a
// 256-byte zero buffer and returns EXCEPTION_CONTINUE_EXECUTION so the
// instruction re-executes, reads 0, and computation continues with finite
// fallback values.
//
// Detailed diagnoses of each AV: see cossacks-deep/findings/systems/.

enum RegToPatch { REG_ESI, REG_EDI, REG_EAX, REG_EDX, REG_ECX, REG_EBX };

struct KnownAv {
    DWORD64    addr;
    RegToPatch reg;
    const char *finding_doc;
};

static const KnownAv g_known_avs[] = {
    {0x004A585D, REG_ESI, "frustum_cull_math.md"},   // fmul [esi] in _Plane_SignedDistance
    {0x004C9F33, REG_EAX, "(undocumented yet)"},     // push [eax+0x1c]
    {0x004A4617, REG_ECX, "(undocumented yet)"},     // fstp [ecx] in matrix*vec
    {0x0053DBFA, REG_EAX, "(undocumented yet)"},     // fld [eax+0x24]
    {0x0053C340, REG_EAX, "0x0053C340_font_charwidth_nil.md"}, // mov [eax+0x44]; nil-font (verified EAX=0)
    // 0x53D33E/0x53D37A REMOVED - neither REG_EAX nor REG_EBX breaks the loop
    // (cap=1000 is hit every time -> modal). A single-register patch is not
    // enough here (likely chained deref or caller retry loop).
    // Root cause: the text-layout AV is triggered by our text plugins
    // (resource_chunks env iteration). Mitigated by disabling the triggering
    // plugin rather than suppressing. Revisit after Ghidra asm analysis of
    // FUN_0053D314.
};

// Hard cap on per-AV suppression count. Guards against infinite loops when
// our patched register does not cover the actual nil reg -> engine re-derefs
// nil -> AV repeats -> CPU starvation -> crash. Once exceeded, fall through
// silently to the SEH chain (normal modal popup).
static const LONG MAX_SUPPRESS_PER_AV = 1000;
static const int g_known_avs_count = sizeof(g_known_avs)/sizeof(g_known_avs[0]);

// 256 zero bytes - large enough for most offset reads (plane, matrix,
// vec*N). 16 bytes was too small for AVs reading [reg+0x1c].
static char g_zero_buf[256] = {0};

static LONG g_av_suppression_count[g_known_avs_count] = {0};
static PVOID g_veh_handle = nullptr;

static LONG g_nil_call_count = 0;
static LONG g_driver_av_count = 0;

// Checks whether IP falls inside a known third-party module (graphics
// driver, etc.) where Cossacks passes nil/garbage and the driver AVs, but
// the root cause is in stock Cossacks code we cannot fix directly. Safe
// whitelist by module name prefix.
static bool is_thirdparty_av_module(DWORD64 ip, char *out_modname, size_t outlen) {
    HMODULE hMod = nullptr;
    if (!GetModuleHandleExA(
            GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS |
            GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
            (LPCSTR)(uintptr_t)ip, &hMod) || !hMod) {
        if (out_modname && outlen) out_modname[0] = '\0';
        return false;
    }
    char path[MAX_PATH];
    DWORD len = GetModuleFileNameA(hMod, path, sizeof(path));
    if (len == 0) {
        if (out_modname && outlen) out_modname[0] = '\0';
        return false;
    }
    // basename only
    const char *base = strrchr(path, '\\');
    base = base ? base + 1 : path;
    if (out_modname && outlen) strncpy_s(out_modname, outlen, base, _TRUNCATE);
    // Whitelist of 3rd-party modules where we suppress AV
    static const char *prefixes[] = {
        "nvoglv",        // NVIDIA OpenGL
        "atioglx",       // AMD OpenGL
        "atig",          // AMD legacy
        "ig9icd",        // Intel modern
        "ig8icd",        // Intel
        "ig7icd",        // Intel
        "ig4icd",        // Intel legacy
        nullptr
    };
    for (int i = 0; prefixes[i]; i++) {
        if (_strnicmp(base, prefixes[i], strlen(prefixes[i])) == 0) return true;
    }
    return false;
}

// -- Crash bundle ---------------------------------------------------
//
// For every newly encountered exception address, write a detailed report to
// dist/crashes/<timestamp>_<addr>.txt for fast diagnosis (especially for
// unrecognized AVs not covered by the VEH).
//
// Limit: first 10 unique IPs per host lifetime to avoid flooding disk.
static const int MAX_CRASH_REPORTS = 10;
static DWORD64 g_reported_ips[MAX_CRASH_REPORTS] = {};
static int g_reported_count = 0;

static bool already_reported(DWORD64 ip) {
    for (int i = 0; i < g_reported_count; i++)
        if (g_reported_ips[i] == ip) return true;
    if (g_reported_count >= MAX_CRASH_REPORTS) return true;
    g_reported_ips[g_reported_count++] = ip;
    return false;
}

static void write_crash_bundle(EXCEPTION_POINTERS *info, const char *handled_by) {
    EXCEPTION_RECORD *er = info->ExceptionRecord;
    CONTEXT *ctx = info->ContextRecord;
    DWORD64 ip = (DWORD64)(uintptr_t)er->ExceptionAddress;

    // Resolve module
    char modname[MAX_PATH] = "?";
    DWORD64 mod_offset = 0;
    HMODULE hMod = nullptr;
    if (GetModuleHandleExA(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS |
                            GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
                            (LPCSTR)(uintptr_t)ip, &hMod) && hMod) {
        char path[MAX_PATH];
        if (GetModuleFileNameA(hMod, path, sizeof(path)) > 0) {
            const char *base = strrchr(path, '\\');
            strncpy_s(modname, sizeof(modname), base ? base + 1 : path, _TRUNCATE);
        }
        mod_offset = ip - (DWORD64)(uintptr_t)hMod;
    }

    // Build crash file path: dist/crashes/<ts>_0xADDR.txt
    char dll_dir[MAX_PATH];
    GetModuleFileNameA(g_self, dll_dir, sizeof(dll_dir));
    char *slash = strrchr(dll_dir, '\\');
    if (slash) *(slash + 1) = '\0';
    char crash_dir[MAX_PATH];
    snprintf(crash_dir, sizeof(crash_dir), "%scrashes", dll_dir);
    CreateDirectoryA(crash_dir, nullptr);

    SYSTEMTIME st;
    GetLocalTime(&st);
    char fname[MAX_PATH];
    snprintf(fname, sizeof(fname),
        "%s\\%04d-%02d-%02d_%02d%02d%02d_0x%08lx.txt",
        crash_dir, st.wYear, st.wMonth, st.wDay,
        st.wHour, st.wMinute, st.wSecond,
        (unsigned long)ip);

    HANDLE h = CreateFileA(fname, GENERIC_WRITE,
                            FILE_SHARE_READ | FILE_SHARE_WRITE,
                            nullptr, CREATE_ALWAYS,
                            FILE_ATTRIBUTE_NORMAL, nullptr);
    if (h == INVALID_HANDLE_VALUE) return;

    char buf[4096];
    int len = snprintf(buf, sizeof(buf),
        "Crash bundle %04d-%02d-%02d %02d:%02d:%02d (PID %lu)\n"
        "==============================================================\n"
        "Handled by: %s\n"
        "Exception:  0x%08lx (%s)\n"
        "Address:    0x%llx in %s+0x%llx\n"
        "Info[0]:    %llu (%s)\n"
        "Info[1]:    0x%llx (faulting address)\n"
        "\n"
        "Registers:\n"
        "  EAX=%08lx  EBX=%08lx  ECX=%08lx  EDX=%08lx\n"
        "  ESI=%08lx  EDI=%08lx  EBP=%08lx  ESP=%08lx\n"
        "  EIP=%08lx  EFL=%08lx\n"
        "\n"
        "Stack dump (first 64 bytes from ESP):\n",
        st.wYear, st.wMonth, st.wDay, st.wHour, st.wMinute, st.wSecond,
        GetCurrentProcessId(),
        handled_by,
        er->ExceptionCode,
        er->ExceptionCode == EXCEPTION_ACCESS_VIOLATION ? "ACCESS_VIOLATION" : "?",
        (unsigned long long)ip, modname, (unsigned long long)mod_offset,
        (unsigned long long)(er->NumberParameters >= 1 ? er->ExceptionInformation[0] : 0),
        er->NumberParameters >= 1 && er->ExceptionInformation[0] == 0 ? "read" :
        er->NumberParameters >= 1 && er->ExceptionInformation[0] == 1 ? "write" :
        er->NumberParameters >= 1 && er->ExceptionInformation[0] == 8 ? "execute" : "?",
        (unsigned long long)(er->NumberParameters >= 2 ? er->ExceptionInformation[1] : 0),
        ctx->Eax, ctx->Ebx, ctx->Ecx, ctx->Edx,
        ctx->Esi, ctx->Edi, ctx->Ebp, ctx->Esp,
        ctx->Eip, ctx->EFlags);
    DWORD written;
    WriteFile(h, buf, len, &written, nullptr);

    // Stack dump (64 bytes / 16 dwords)
    DWORD *esp = (DWORD*)(uintptr_t)ctx->Esp;
    if (esp) {
        __try {
            for (int i = 0; i < 16; i++) {
                len = snprintf(buf, sizeof(buf),
                    "  [esp+0x%02x] 0x%08lx\n", i * 4, esp[i]);
                WriteFile(h, buf, len, &written, nullptr);
            }
        } __except (EXCEPTION_EXECUTE_HANDLER) {
            const char *msg = "  (stack dump faulted)\n";
            WriteFile(h, msg, (DWORD)strlen(msg), &written, nullptr);
        }
    }

    const char *footer = "\nSee findings/meta/modding_lessons.md §6.7 for VEH-pattern\n"
                          "and engine_bugs/ for known engine AV catalog.\n";
    WriteFile(h, footer, (DWORD)strlen(footer), &written, nullptr);
    CloseHandle(h);

    c3::log_line("[host] crash bundle saved: %s\n", fname);
}

LONG CALLBACK veh_handler(EXCEPTION_POINTERS *info) {
    EXCEPTION_RECORD *er = info->ExceptionRecord;
    if (er->ExceptionCode != EXCEPTION_ACCESS_VIOLATION) {
        return EXCEPTION_CONTINUE_SEARCH;
    }
    DWORD64 ip = (DWORD64)(uintptr_t)er->ExceptionAddress;

    // Crash bundle for each newly seen IP (whether handled or not - still
    // useful for diagnostics).
    if (!already_reported(ip)) {
        write_crash_bundle(info, "(deciding...)");
    }

    // ── Driver-module AV ──
    // AV in graphics driver (nvoglv32, atioglxx, ig*icd, etc) — cossacks
    // feeds nil/garbage to GL, driver crashes. Simulate "GL call returned":
    // pop return addr to EIP, EAX:=0, ESP += 4. Same trick as nil-call AV.
    char modname[64];
    if (is_thirdparty_av_module(ip, modname, sizeof(modname))) {
        CONTEXT *ctx = info->ContextRecord;
        DWORD *esp = (DWORD*)(uintptr_t)ctx->Esp;
        if (esp) {
            ctx->Eip = *esp;
            ctx->Esp += 4;
            ctx->Eax = 0;
            LONG cur = InterlockedIncrement(&g_driver_av_count);
            if (cur == 1) {
                c3::log_line("[host] suppressed driver AV in %s at 0x%llx; "
                             "simulated return; further silent\n",
                             modname, (unsigned long long)ip);
            } else if ((cur % 200) == 0) {
                c3::log_line("[host] suppressed driver AV: %d total\n", cur);
            }
            return EXCEPTION_CONTINUE_EXECUTION;
        }
        return EXCEPTION_CONTINUE_SEARCH;
    }

    // -- Nil-CALL handling: EIP == 0, execute-violation --
    // Happens when code executes `call [ptr]` with ptr == nil. EIP jumps to
    // 0 and the OS raises AV with ExceptionInformation[0]=8 (execute), [1]=0.
    // Cannot patch a register because the instruction pointer is already lost.
    // Simulate "function returned": ESP holds the return address from CALL,
    // pop it -> Eip, ESP += 4, Eax := 0. Caller continues as if the call
    // returned nil/zero (standard failure semantics).
    if (ip == 0
        && er->NumberParameters >= 2
        && er->ExceptionInformation[0] == 8   // execute violation
        && er->ExceptionInformation[1] == 0)  // at address 0
    {
        CONTEXT *ctx = info->ContextRecord;
        DWORD *esp = (DWORD*)(uintptr_t)ctx->Esp;
        if (esp) {
            ctx->Eip = *esp;       // return-addr from stack top
            ctx->Esp += 4;         // pop return-addr (cdecl/stdcall)
            ctx->Eax = 0;          // "returned 0"
            LONG cur = InterlockedIncrement(&g_nil_call_count);
            if (cur == 1) {
                c3::log_line("[host] suppressed nil-call AV (EIP=0); "
                             "simulated return; further silent\n");
            } else if ((cur % 200) == 0) {
                c3::log_line("[host] suppressed nil-call AV: %d total\n", cur);
            }
            return EXCEPTION_CONTINUE_EXECUTION;
        }
        return EXCEPTION_CONTINUE_SEARCH;
    }

    int match = -1;
    for (int i = 0; i < g_known_avs_count; i++) {
        if (g_known_avs[i].addr == ip) { match = i; break; }
    }
    if (match < 0) return EXCEPTION_CONTINUE_SEARCH;

    // Safety cap: if this AV has fired > MAX_SUPPRESS_PER_AV times, our
    // patched register does not cover the real nil reg -> infinite loop.
    // Give up and fall through to the SEH chain (modal popup as before).
    LONG cur = InterlockedIncrement(&g_av_suppression_count[match]);
    if (cur > MAX_SUPPRESS_PER_AV) {
        if (cur == MAX_SUPPRESS_PER_AV + 1) {
            c3::log_line("[host] AV 0x%llx exceeded cap (%d) — suppression "
                         "abandoned (register guess wrong?); falling to SEH\n",
                         (unsigned long long)ip, MAX_SUPPRESS_PER_AV);
        }
        return EXCEPTION_CONTINUE_SEARCH;
    }

    DWORD safe_ptr = (DWORD)(uintptr_t)g_zero_buf;
    CONTEXT *ctx = info->ContextRecord;
    switch (g_known_avs[match].reg) {
        case REG_ESI: ctx->Esi = safe_ptr; break;
        case REG_EDI: ctx->Edi = safe_ptr; break;
        case REG_EAX: ctx->Eax = safe_ptr; break;
        case REG_EDX: ctx->Edx = safe_ptr; break;
        case REG_ECX: ctx->Ecx = safe_ptr; break;
        case REG_EBX: ctx->Ebx = safe_ptr; break;
    }

    if (cur == 1) {
        c3::log_line("[host] suppressed engine AV at 0x%llx "
                     "(see findings/systems/%s); further silent\n",
                     (unsigned long long)ip, g_known_avs[match].finding_doc);
    } else if ((cur % 200) == 0) {
        c3::log_line("[host] suppressed AV 0x%llx: %d total\n",
                     (unsigned long long)ip, cur);
    }
    return EXCEPTION_CONTINUE_EXECUTION;
}

// ── HostApi impl ────────────────────────────────────────────────────

void api_log(const char *plugin_name, const char *fmt, ...) {
    char buf[2048];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(buf, sizeof(buf), fmt, ap);
    va_end(ap);
    c3::log_line("[%s] %s", plugin_name, buf);
}

bool api_safe_eval(const char *plugin_name, const char *script) {
    return c3::safe_eval(plugin_name, script);
}

int api_get_project_mode() {
    return c3::GetProjectModeInt()();
}

int api_config_int(const char *section, const char *key, int fallback) {
    return c3::config_int(section, key, fallback, g_ini_path);
}

bool api_config_bool(const char *section, const char *key, bool fallback) {
    return c3::config_bool(section, key, fallback, g_ini_path);
}

void api_config_str(const char *section, const char *key,
                    const char *fallback, char *out, size_t outlen) {
    c3::config_str(section, key, fallback, out, outlen, g_ini_path);
}

float api_config_float(const char *section, const char *key, float fallback) {
    char buf[64], fb[32];
    snprintf(fb, sizeof(fb), "%g", fallback);
    c3::config_str(section, key, fb, buf, sizeof(buf), g_ini_path);
    char *end = nullptr;
    float v = (float)strtod(buf, &end);
    return (end == buf) ? fallback : v;
}

// -- R3a: iterate game state ----------------------------------------
// All native functions are invoked via known addresses from c3_addrs.h.
// Wrappers provide a C++-friendly interface for plugins.

typedef int   (__stdcall *GetPlayerHandleByIndexFn)(int idx);
typedef int   (__stdcall *GetPlayerGameObjectsCountByHandleFn)(int plh);
typedef int   (__stdcall *GetGameObjectHandleByIndexFn)(int idx, int plh);
typedef float (__stdcall *GetGameObjectPositionXByHandleFn)(int hnd);
typedef float (__stdcall *GetGameObjectPositionYByHandleFn)(int hnd);
typedef float (__stdcall *GetGameObjectPositionZByHandleFn)(int hnd);
typedef bool  (__stdcall *GetGameObjectVisibleByHandleFn)(int hnd);
typedef bool  (__stdcall *GetGameObjectPlayableObjectByHandleFn)(int hnd);

int api_get_player_count() { return 12; /* gc_MaxPlayerCount */ }

int api_get_player_handle(int idx) {
    return ((GetPlayerHandleByIndexFn)C3_FN_GetPlayerHandleByIndex)(idx);
}

int api_get_unit_count(int plh) {
    return ((GetPlayerGameObjectsCountByHandleFn)0x00696294)(plh);
}

int api_get_unit_handle(int plh, int idx) {
    return ((GetGameObjectHandleByIndexFn)0x0064e6b4)(idx, plh);
}

float api_get_unit_pos_x(int hnd) {
    return ((GetGameObjectPositionXByHandleFn)0x006477dc)(hnd);
}

float api_get_unit_pos_y(int hnd) {
    return ((GetGameObjectPositionYByHandleFn)0x00646abc)(hnd);
}

float api_get_unit_pos_z(int hnd) {
    return ((GetGameObjectPositionZByHandleFn)0x00646aec)(hnd);
}

bool api_get_unit_visible(int hnd) {
    return ((GetGameObjectVisibleByHandleFn)0x0064d718)(hnd);
}

bool api_get_unit_playable(int hnd) {
    return ((GetGameObjectPlayableObjectByHandleFn)0x0064ac80)(hnd);
}

int api_get_project_mode_int() {
    return c3::GetProjectModeInt()();
}

// ── R3b: Hotkey API ────────────────────────────────────────────────
// Side-thread polls GetAsyncKeyState ~50ms. Detect edge press → call
// registered callback. Callbacks runs on hotkey thread; should be fast
// (delegate heavy work via publish() to plugin tick).

struct Hotkey {
    bool                     used;
    char                     name[32];
    int                      vk_code;
    int                      mods;       // bitmask HOTKEY_MOD_*
    c3::HotkeyCallback       cb;
    void                    *user_data;
    bool                     was_pressed;
};
constexpr int MAX_HOTKEYS = 64;
static Hotkey g_hotkeys[MAX_HOTKEYS] = {};
static CRITICAL_SECTION g_hotkey_lock;
static bool g_hotkey_lock_inited = false;
static HANDLE g_hotkey_thread = nullptr;

int api_register_hotkey(const char *name, int vk, int mods,
                         c3::HotkeyCallback cb, void *ud) {
    if (!cb || !name) return -1;
    if (!g_hotkey_lock_inited) {
        InitializeCriticalSection(&g_hotkey_lock);
        g_hotkey_lock_inited = true;
    }
    EnterCriticalSection(&g_hotkey_lock);
    int id = -1;
    for (int i = 0; i < MAX_HOTKEYS; i++) {
        if (!g_hotkeys[i].used) {
            g_hotkeys[i].used = true;
            strncpy_s(g_hotkeys[i].name, sizeof(g_hotkeys[i].name), name, _TRUNCATE);
            g_hotkeys[i].vk_code = vk;
            g_hotkeys[i].mods = mods;
            g_hotkeys[i].cb = cb;
            g_hotkeys[i].user_data = ud;
            g_hotkeys[i].was_pressed = false;
            id = i;
            break;
        }
    }
    LeaveCriticalSection(&g_hotkey_lock);
    c3::log_line("[host] register_hotkey '%s' vk=0x%02x mods=%d -> id=%d\n",
                 name, vk, mods, id);
    return id;
}

void api_unregister_hotkey(int id) {
    if (id < 0 || id >= MAX_HOTKEYS) return;
    EnterCriticalSection(&g_hotkey_lock);
    g_hotkeys[id].used = false;
    g_hotkeys[id].cb = nullptr;
    LeaveCriticalSection(&g_hotkey_lock);
}

// -- R3c+d: Event subscription + cross-plugin pub/sub --------------
// Built-in events: "on_tick", "on_match_start", "on_match_end", "on_second"
// are published by the host. Plugins can also publish any custom topic via
// publish() - this is R3d (cross-plugin messaging).
// At the data-model level there is no separation: all callbacks live in one
// topic -> [subscribers] list. Built-in topics are just published by host.

struct Subscriber {
    bool                used;
    char                topic[64];
    void               *cb;          // EventCallback or MessageCallback
    void               *user_data;
    bool                is_event;    // event API vs message API (different sig)
};
constexpr int MAX_SUBSCRIBERS = 256;
static Subscriber g_subs[MAX_SUBSCRIBERS] = {};
static CRITICAL_SECTION g_sub_lock;
static bool g_sub_lock_inited = false;

static void ensure_sub_lock() {
    if (!g_sub_lock_inited) {
        InitializeCriticalSection(&g_sub_lock);
        g_sub_lock_inited = true;
    }
}

static void dispatch(const char *topic, const void *data, int size, bool is_event_path) {
    ensure_sub_lock();
    EnterCriticalSection(&g_sub_lock);
    // collect matching subs into local array (to release lock before calling)
    void *cbs[MAX_SUBSCRIBERS];
    void *uds[MAX_SUBSCRIBERS];
    bool  is_ev[MAX_SUBSCRIBERS];
    int n = 0;
    for (int i = 0; i < MAX_SUBSCRIBERS; i++) {
        if (g_subs[i].used && strcmp(g_subs[i].topic, topic) == 0) {
            cbs[n] = g_subs[i].cb;
            uds[n] = g_subs[i].user_data;
            is_ev[n] = g_subs[i].is_event;
            n++;
        }
    }
    LeaveCriticalSection(&g_sub_lock);
    for (int i = 0; i < n; i++) {
        __try {
            if (is_ev[i]) {
                ((c3::EventCallback)cbs[i])(topic, data, size, uds[i]);
            } else {
                ((c3::MessageCallback)cbs[i])(topic, data, size, uds[i]);
            }
        } __except (EXCEPTION_EXECUTE_HANDLER) {
            c3::log_line("[host] subscriber callback AV for topic '%s'\n", topic);
        }
    }
}

void api_subscribe_event(const char *event, c3::EventCallback cb, void *ud) {
    if (!event || !cb) return;
    ensure_sub_lock();
    EnterCriticalSection(&g_sub_lock);
    for (int i = 0; i < MAX_SUBSCRIBERS; i++) {
        if (!g_subs[i].used) {
            g_subs[i].used = true;
            strncpy_s(g_subs[i].topic, sizeof(g_subs[i].topic), event, _TRUNCATE);
            g_subs[i].cb = (void*)cb;
            g_subs[i].user_data = ud;
            g_subs[i].is_event = true;
            break;
        }
    }
    LeaveCriticalSection(&g_sub_lock);
}

void api_unsubscribe_event(const char *event, c3::EventCallback cb) {
    ensure_sub_lock();
    EnterCriticalSection(&g_sub_lock);
    for (int i = 0; i < MAX_SUBSCRIBERS; i++) {
        if (g_subs[i].used && g_subs[i].is_event
            && (void*)cb == g_subs[i].cb
            && strcmp(g_subs[i].topic, event) == 0) {
            g_subs[i].used = false;
        }
    }
    LeaveCriticalSection(&g_sub_lock);
}

void api_publish(const char *topic, const void *data, int size) {
    if (!topic) return;
    dispatch(topic, data, size, false);
}

void api_subscribe_msg(const char *topic, c3::MessageCallback cb, void *ud) {
    if (!topic || !cb) return;
    ensure_sub_lock();
    EnterCriticalSection(&g_sub_lock);
    for (int i = 0; i < MAX_SUBSCRIBERS; i++) {
        if (!g_subs[i].used) {
            g_subs[i].used = true;
            strncpy_s(g_subs[i].topic, sizeof(g_subs[i].topic), topic, _TRUNCATE);
            g_subs[i].cb = (void*)cb;
            g_subs[i].user_data = ud;
            g_subs[i].is_event = false;
            break;
        }
    }
    LeaveCriticalSection(&g_sub_lock);
}

void api_unsubscribe_msg(const char *topic, c3::MessageCallback cb) {
    ensure_sub_lock();
    EnterCriticalSection(&g_sub_lock);
    for (int i = 0; i < MAX_SUBSCRIBERS; i++) {
        if (g_subs[i].used && !g_subs[i].is_event
            && (void*)cb == g_subs[i].cb
            && strcmp(g_subs[i].topic, topic) == 0) {
            g_subs[i].used = false;
        }
    }
    LeaveCriticalSection(&g_sub_lock);
}

unsigned __stdcall hotkey_poll_thread(void *) {
    while (!g_shutting_down) {
        Sleep(40);
        if (!g_hotkey_lock_inited) continue;
        bool ctrl  = (GetAsyncKeyState(VK_CONTROL) & 0x8000) != 0;
        bool shift = (GetAsyncKeyState(VK_SHIFT)   & 0x8000) != 0;
        bool alt   = (GetAsyncKeyState(VK_MENU)    & 0x8000) != 0;
        int cur_mods = (ctrl ? c3::HOTKEY_MOD_CTRL : 0)
                     | (shift ? c3::HOTKEY_MOD_SHIFT : 0)
                     | (alt ? c3::HOTKEY_MOD_ALT : 0);
        EnterCriticalSection(&g_hotkey_lock);
        for (int i = 0; i < MAX_HOTKEYS; i++) {
            if (!g_hotkeys[i].used) continue;
            bool pressed = (GetAsyncKeyState(g_hotkeys[i].vk_code) & 0x8000) != 0;
            if (pressed && !g_hotkeys[i].was_pressed
                && cur_mods == g_hotkeys[i].mods) {
                c3::HotkeyCallback cb = g_hotkeys[i].cb;
                void *ud = g_hotkeys[i].user_data;
                LeaveCriticalSection(&g_hotkey_lock);
                __try { if (cb) cb(ud); }
                __except (EXCEPTION_EXECUTE_HANDLER) {
                    c3::log_line("[host] hotkey callback AV (id=%d)\n", i);
                }
                EnterCriticalSection(&g_hotkey_lock);
            }
            g_hotkeys[i].was_pressed = pressed;
        }
        LeaveCriticalSection(&g_hotkey_lock);
    }
    return 0;
}

c3::HostApi g_host_api = {
    /* api_version    */ c3::HOST_API_VERSION,
    /* log            */ api_log,
    /* safe_eval      */ api_safe_eval,
    /* get_project_mode */ api_get_project_mode,
    /* config_int     */ api_config_int,
    /* config_bool    */ api_config_bool,
    /* config_str     */ api_config_str,
    /* config_float   */ api_config_float,
    /* ini_path       */ g_ini_path,
    /* host_self      */ nullptr,
    // R3 extensions:
    /* get_player_count */    api_get_player_count,
    /* get_player_handle */   api_get_player_handle,
    /* get_unit_count */      api_get_unit_count,
    /* get_unit_handle */     api_get_unit_handle,
    /* get_unit_pos_x */      api_get_unit_pos_x,
    /* get_unit_pos_y */      api_get_unit_pos_y,
    /* get_unit_pos_z */      api_get_unit_pos_z,
    /* get_unit_visible */    api_get_unit_visible,
    /* get_unit_playable */   api_get_unit_playable,
    /* get_project_mode_int*/ api_get_project_mode_int,
    /* register_hotkey */     api_register_hotkey,
    /* unregister_hotkey */   api_unregister_hotkey,
    /* subscribe_event */     api_subscribe_event,
    /* unsubscribe_event */   api_unsubscribe_event,
    /* publish */             api_publish,
    /* subscribe_msg */       api_subscribe_msg,
    /* unsubscribe_msg */     api_unsubscribe_msg,
};

// ── Plugin loading ─────────────────────────────────────────────────

// If a key is MISSING in [section], write the default from schema. If
// present, leave it untouched (preserve user customizations). This auto-
// populates the INI when a new plugin or new field is added.
void apply_schema_defaults(const c3::PluginSchema *schema) {
    if (!schema || !schema->section || !schema->fields) return;
    for (int i = 0; i < schema->field_count; i++) {
        const c3::PluginField &f = schema->fields[i];
        if (!f.key) continue;

        char existing[64];
        DWORD got = GetPrivateProfileStringA(schema->section, f.key,
                                              "\x01", // sentinel = "not present"
                                              existing, sizeof(existing),
                                              g_ini_path);
        // GetPrivateProfileString returns value length. If the key is absent,
        // it returns our sentinel "\x01" (length 1).
        if (got == 1 && existing[0] == '\x01') {
            char val[64];
            switch (f.type) {
            case c3::FT_BOOL:
                strcpy_s(val, sizeof(val), f.bdef ? "1" : "0");
                break;
            case c3::FT_INT:
            case c3::FT_INT_ENUM:
            case c3::FT_PEACETIME_SPECIAL:
                snprintf(val, sizeof(val), "%d", f.idef);
                break;
            case c3::FT_FLOAT:
                snprintf(val, sizeof(val), "%g", f.fdef);
                break;
            case c3::FT_STRING:
            case c3::FT_STRING_ENUM:
                strncpy_s(val, sizeof(val), f.sdef ? f.sdef : "", _TRUNCATE);
                break;
            }
            WritePrivateProfileStringA(schema->section, f.key, val, g_ini_path);
            c3::log_line("[host]   default-write [%s] %s = %s\n",
                         schema->section, f.key, val);
        }
    }
}

void load_plugin(const char *full_dll_path) {
    if (g_plugin_count >= MAX_PLUGINS) {
        c3::log_line("[host] MAX_PLUGINS exceeded, skipping %s\n", full_dll_path);
        return;
    }

    HMODULE hmod = LoadLibraryA(full_dll_path);
    if (!hmod) {
        c3::log_line("[host] LoadLibrary FAILED for %s (err %lu)\n",
                     full_dll_path, GetLastError());
        return;
    }

    auto manifest_fn = (c3::PluginManifestFn)GetProcAddress(hmod, C3_PLUGIN_EXPORT_MANIFEST);
    auto init_fn     = (c3::PluginInitFn)    GetProcAddress(hmod, C3_PLUGIN_EXPORT_INIT);
    auto tick_fn     = (c3::PluginTickFn)    GetProcAddress(hmod, C3_PLUGIN_EXPORT_TICK);
    auto shutdown_fn = (c3::PluginShutdownFn)GetProcAddress(hmod, C3_PLUGIN_EXPORT_SHUTDOWN);

    if (!manifest_fn || !init_fn || !tick_fn) {
        c3::log_line("[host] plugin %s missing exports (manifest=%p, init=%p, tick=%p)\n",
                     full_dll_path, manifest_fn, init_fn, tick_fn);
        FreeLibrary(hmod);
        return;
    }

    const c3::PluginManifest *m = manifest_fn();
    if (!m || !m->name) {
        c3::log_line("[host] plugin %s returned null/invalid manifest\n",
                     full_dll_path);
        FreeLibrary(hmod);
        return;
    }

    c3::log_line("[host] loaded plugin: %s v%s (interval %dms, run_in_menu=%d)\n",
                 m->name, m->version ? m->version : "?",
                 m->interval_ms, m->run_in_menu);

    // Schema-driven INI default-write (if the plugin exports
    // c3plugin_get_schema). Run BEFORE init so the plugin's first read_cfg()
    // already sees its defaults in the INI.
    auto schema_fn = (c3::PluginGetSchemaFn)GetProcAddress(hmod, C3_PLUGIN_EXPORT_SCHEMA);
    if (schema_fn) {
        const c3::PluginSchema *schema = schema_fn();
        if (schema) {
            c3::log_line("[host]   schema: %s, %d field(s)\n",
                         schema->section, schema->field_count);
            apply_schema_defaults(schema);
        }
    } else {
        c3::log_line("[host]   no schema export (legacy plugin)\n");
    }

    LoadedPlugin &p = g_plugins[g_plugin_count++];
    p.hmod         = hmod;
    p.manifest     = m;
    p.init_fn      = init_fn;
    p.tick_fn      = tick_fn;
    p.shutdown_fn  = shutdown_fn;
    p.last_tick_ms = 0;
    p.debug_mode   = false;
    p.last_debug_check_ms = 0;
    p.tick_count = 0;
    p.tick_total_ms = 0;
    p.tick_max_ms = 0;
    strncpy_s(p.full_dll_path, sizeof(p.full_dll_path), full_dll_path, _TRUNCATE);

    init_fn(&g_host_api);
}

// CSV parser, in-place; returns count of tokens.
int split_csv(char *s, const char **out, int max_out) {
    int n = 0;
    char *p = s;
    while (*p && n < max_out) {
        while (*p == ' ' || *p == '\t') p++;
        if (!*p) break;
        out[n++] = p;
        while (*p && *p != ',') p++;
        if (*p == ',') *p++ = '\0';
    }
    for (int i = 0; i < n; i++) {
        char *e = (char*)out[i] + strlen(out[i]);
        while (e > out[i] && (e[-1] == ' ' || e[-1] == '\t' || e[-1] == '\r')) {
            *--e = '\0';
        }
    }
    return n;
}

void load_all_plugins_from_ini() {
    char ini_dir[MAX_PATH];
    strcpy_s(ini_dir, g_ini_path);
    char *slash = strrchr(ini_dir, '\\');
    if (!slash) {
        c3::log_line("[host] ini_path has no dir component: %s\n", g_ini_path);
        return;
    }
    *(slash + 1) = '\0';  // keep trailing '\'

    char plugins_csv[4096];
    DWORD n = GetPrivateProfileStringA("loader", "plugins", "",
                                        plugins_csv, sizeof(plugins_csv),
                                        g_ini_path);
    if (n == 0) {
        c3::log_line("[host] [loader] plugins= empty in %s\n", g_ini_path);
        return;
    }

    const char *tokens[32];
    int ntok = split_csv(plugins_csv, tokens, 32);
    c3::log_line("[host] loading %d plugin(s) from %s\n", ntok, g_ini_path);

    for (int i = 0; i < ntok; i++) {
        const char *rel = tokens[i];
        char full_path[MAX_PATH];
        if (rel[0] == '\\' || (strlen(rel) > 1 && rel[1] == ':')) {
            strcpy_s(full_path, rel);
        } else {
            snprintf(full_path, sizeof(full_path), "%s%s", ini_dir, rel);
        }
        load_plugin(full_path);
    }
}

// -- Hot-reload plugin -----------------------------------------------
//
// Reloads a plugin DLL: shutdown -> FreeLibrary -> LoadLibrary ->
// re-resolve exports -> schema defaults -> init. Called between ticks
// (worker thread is single-threaded, safe).
//
// Trigger: INI flag `[plugin_name] _reload = 1`. After reloading, host
// clears `_reload = 0`. The GUI Actions tab can trigger this via button.
//
// On failure (LoadLibrary failed / missing exports), the plugin stays
// unloaded (hmod == nullptr -> ticks are safely skipped).
void reload_plugin(int idx) {
    LoadedPlugin &p = g_plugins[idx];
    const char *name = p.manifest ? p.manifest->name : "?";
    c3::log_line("[host] reloading plugin '%s' from %s\n", name, p.full_dll_path);

    // 1. Shutdown
    if (p.shutdown_fn) {
        __try { p.shutdown_fn(); }
        __except (EXCEPTION_EXECUTE_HANDLER) {
            c3::log_line("[host] reload: shutdown_fn AV (code=0x%08lx)\n",
                         GetExceptionCode());
        }
    }
    // 2. Free
    if (p.hmod) {
        FreeLibrary(p.hmod);
        p.hmod = nullptr;
        p.manifest = nullptr;
        p.init_fn = nullptr;
        p.tick_fn = nullptr;
        p.shutdown_fn = nullptr;
    }
    Sleep(50);  // give OS time to release file handle
    // 3. Load fresh
    HMODULE hmod = LoadLibraryA(p.full_dll_path);
    if (!hmod) {
        c3::log_line("[host] reload FAILED: LoadLibrary err=%lu\n", GetLastError());
        return;
    }
    auto manifest_fn = (c3::PluginManifestFn)GetProcAddress(hmod, C3_PLUGIN_EXPORT_MANIFEST);
    auto init_fn     = (c3::PluginInitFn)    GetProcAddress(hmod, C3_PLUGIN_EXPORT_INIT);
    auto tick_fn     = (c3::PluginTickFn)    GetProcAddress(hmod, C3_PLUGIN_EXPORT_TICK);
    auto shutdown_fn = (c3::PluginShutdownFn)GetProcAddress(hmod, C3_PLUGIN_EXPORT_SHUTDOWN);
    if (!manifest_fn || !init_fn || !tick_fn) {
        c3::log_line("[host] reload FAILED: missing exports\n");
        FreeLibrary(hmod);
        return;
    }
    const c3::PluginManifest *m = manifest_fn();
    if (!m || !m->name) {
        c3::log_line("[host] reload FAILED: invalid manifest\n");
        FreeLibrary(hmod);
        return;
    }
    p.hmod = hmod;
    p.manifest = m;
    p.init_fn = init_fn;
    p.tick_fn = tick_fn;
    p.shutdown_fn = shutdown_fn;
    p.last_tick_ms = 0;
    p.tick_count = 0;
    p.tick_total_ms = 0;
    p.tick_max_ms = 0;
    // 4. Re-apply schema defaults
    auto schema_fn = (c3::PluginGetSchemaFn)GetProcAddress(hmod, C3_PLUGIN_EXPORT_SCHEMA);
    if (schema_fn) {
        const c3::PluginSchema *schema = schema_fn();
        if (schema) apply_schema_defaults(schema);
    }
    // 5. Init
    init_fn(&g_host_api);
    c3::log_line("[host] reload OK: '%s' v%s interval=%dms\n",
                 m->name, m->version ? m->version : "?", m->interval_ms);
}

// SEH guard around plugin tick. Any crash in plugin C++ code (or an
// escaped native AV) is logged and the worker keeps running with no system
// crash dialog. Isolated in its own function because MSVC forbids
// __try/__except inside functions with C++ unwinding scopes.
void _call_plugin_tick_seh(c3::PluginTickFn fn, const char *name) {
    __try {
        fn();
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        c3::log_line("[host] plugin '%s' tick NATIVE EXCEPTION code=0x%08lx\n",
                     name, GetExceptionCode());
    }
}

// -- Main-window detection --------------------------------------------
//
// On game startup we locate the main Cossacks HWND. In the worker loop we
// check IsWindow(g_main_hwnd) every ~500ms - if the window disappears, the
// game is shutting down (Application.Terminate destroys the form BEFORE
// Halt runs FinalizeUnits/FastMM uninstall). Setting g_shutting_down lets
// the worker exit cleanly before Delphi finalization, preventing FastMM's
// "FreeMem after uninstall" warning.
//
// We cache the HWND; if it disappears we try to re-find it (in case of a
// legitimate recreate on fullscreen toggle / device reset). Only when no
// replacement is found do we treat shutdown as in progress.

BOOL CALLBACK find_main_window_cb(HWND hwnd, LPARAM lparam) {
    DWORD pid = 0;
    GetWindowThreadProcessId(hwnd, &pid);
    if (pid != GetCurrentProcessId()) return TRUE;
    if (GetParent(hwnd) != nullptr)   return TRUE;
    if (!IsWindowVisible(hwnd))       return TRUE;
    RECT r;
    if (!GetClientRect(hwnd, &r))     return TRUE;
    // The main Cossacks window fills the screen - filter out tiny tool windows.
    if ((r.right - r.left) < 200 || (r.bottom - r.top) < 200) return TRUE;
    *(HWND*)lparam = hwnd;
    return FALSE;
}

HWND find_main_window() {
    HWND result = nullptr;
    EnumWindows(find_main_window_cb, (LPARAM)&result);
    return result;
}

// -- Main host loop --------------------------------------------------
unsigned __stdcall host_worker(void *) {
    c3::log_line("[host] worker started tid=%lu\n", GetCurrentThreadId());
    Sleep(2000);  // give game init time to finish loading

    load_all_plugins_from_ini();

    if (g_plugin_count == 0) {
        c3::log_line("[host] no plugins loaded, worker exits\n");
        return 0;
    }

    DWORD last_wcheck = 0;
    int   last_mode = -1;
    DWORD last_second_ms = 0;

    while (!g_shutting_down) {
        DWORD now = GetTickCount();

        // R3c built-in events ─────────────────────────────────────────
        int cur_mode = c3::GetProjectModeInt()();
        if (cur_mode != last_mode) {
            if (last_mode == 0 && cur_mode == 2) {
                dispatch("on_match_start", nullptr, 0, true);
            } else if (last_mode == 2 && cur_mode == 0) {
                dispatch("on_match_end", nullptr, 0, true);
            }
            last_mode = cur_mode;
        }
        if (now - last_second_ms >= 1000) {
            last_second_ms = now;
            dispatch("on_second", nullptr, 0, true);
        }
        dispatch("on_tick", nullptr, 0, true);

        // R3e inline-script: GUI writes script -> dist/inline_script.dws.
        // Host reads, evaluates via safe_eval, and deletes it. Output goes to
        // c3patch.log via the [dws_log] bridge.
        {
            char dll_dir[MAX_PATH];
            GetModuleFileNameA(g_self, dll_dir, MAX_PATH);
            char *slash = strrchr(dll_dir, '\\');
            if (slash) *(slash + 1) = '\0';
            char inline_path[MAX_PATH];
            snprintf(inline_path, sizeof(inline_path), "%sinline_script.dws", dll_dir);
            HANDLE h = CreateFileA(inline_path, GENERIC_READ,
                                    FILE_SHARE_READ | FILE_SHARE_WRITE,
                                    nullptr, OPEN_EXISTING,
                                    FILE_ATTRIBUTE_NORMAL, nullptr);
            if (h != INVALID_HANDLE_VALUE) {
                DWORD size = GetFileSize(h, nullptr);
                if (size > 0 && size < 64 * 1024) {
                    char *buf = (char*)malloc(size + 1);
                    DWORD got = 0;
                    if (ReadFile(h, buf, size, &got, nullptr) && got > 0) {
                        buf[got] = '\0';
                        CloseHandle(h);
                        DeleteFileA(inline_path);
                        c3::log_line("[host] inline-script: eval'ing %lu bytes\n", got);
                        c3::safe_eval("_inline", buf);
                    } else {
                        CloseHandle(h);
                    }
                    free(buf);
                } else {
                    CloseHandle(h);
                }
            }
        }

        // -- Main-window watch (~every 500ms) --
        if (now - last_wcheck > 500) {
            last_wcheck = now;
            if (!g_main_hwnd) {
                g_main_hwnd = find_main_window();
            } else if (!IsWindow(g_main_hwnd)) {
                HWND nw = find_main_window();
                if (nw) {
                    c3::log_line("[host] main hwnd recreated: %p -> %p\n",
                                 g_main_hwnd, nw);
                    g_main_hwnd = nw;
                } else {
                    c3::log_line("[host] main hwnd gone, worker exiting "
                                 "(graceful pre-FastMM-uninstall stop)\n");
                    g_shutting_down = true;
                    break;
                }
            }
        }

        int mode = c3::GetProjectModeInt()();
        bool in_world = (mode == 1) || (mode == 2);

        DWORD next_due_in = 1000;  // max wait

        for (int i = 0; i < g_plugin_count; i++) {
            LoadedPlugin &p = g_plugins[i];
            // skip dead-after-failed-reload plugins
            if (!p.hmod || !p.manifest) continue;

            // Hot-reload check: INI key `_reload = 1` → reload + clear.
            if (c3::config_bool(p.manifest->name, "_reload", false, g_ini_path)) {
                reload_plugin(i);
                WritePrivateProfileStringA(p.manifest->name, "_reload",
                                            "0", g_ini_path);
                continue;  // skip tick this iteration, next time
            }

            // skip menu-only plugins when not in world
            if (!in_world && !p.manifest->run_in_menu) continue;

            DWORD interval = (DWORD)p.manifest->interval_ms;
            if (interval == 0) interval = 200;  // sane default
            DWORD elapsed = now - p.last_tick_ms;

            DWORD remaining;
            if (p.last_tick_ms == 0 || elapsed >= interval) {
                // Re-read _debug toggle ~every 1.5sec (per-plugin INI key).
                if (now - p.last_debug_check_ms > 1500 || p.last_debug_check_ms == 0) {
                    p.last_debug_check_ms = now;
                    p.debug_mode = c3::config_bool(p.manifest->name, "_debug",
                                                    false, g_ini_path);
                }
                DWORD t0 = GetTickCount();
                if (p.debug_mode) {
                    c3::log_line("[%s] tick start\n", p.manifest->name);
                }
                _call_plugin_tick_seh(p.tick_fn, p.manifest->name);
                DWORD took = GetTickCount() - t0;
                p.tick_count++;
                p.tick_total_ms += took;
                if (took > p.tick_max_ms) p.tick_max_ms = took;
                if (p.debug_mode) {
                    c3::log_line("[%s] tick done in %lums (avg %lums, max %lums, count %lu)\n",
                                 p.manifest->name, took,
                                 p.tick_total_ms / (p.tick_count ? p.tick_count : 1),
                                 p.tick_max_ms, p.tick_count);
                }
                p.last_tick_ms = now;
                remaining = interval;  // next fire due in `interval` ms
            } else {
                remaining = interval - elapsed;
            }
            if (remaining < next_due_in) next_due_in = remaining;
        }

        if (next_due_in < 10) next_due_in = 10;  // never busy-loop
        Sleep(next_due_in);
    }
    c3::log_line("[host] worker exited cleanly\n");
    return 0;
}

}  // anonymous namespace

BOOL APIENTRY DllMain(HMODULE hModule, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(hModule);
        g_self = hModule;
        g_host_api.host_self = hModule;

        c3::set_log_path_near_dll(hModule);
        c3::log_attach_banner("c3patch.dll (host)");

        if (!c3::verify_game_version()) {
            c3::log_line("[host] aborting: unsupported cossacks.exe build\n");
            return TRUE;
        }
        c3::ensure_log_bridge_installed();
        // NB: c3_debugtext_bridge UNINSTALLED - our __stdcall hook breaks
        // Delphi's register-call float convention (x/y/z/scale/rgba are
        // passed via the FPU stack in Delphi, not the regular stack), causing
        // garbage coordinates and displaced text. A proper hook requires raw
        // ASM preserving FPU state. TODO V2.
        // c3::ensure_debugtext_bridge_installed();

        // Vectored Exception Handler for suppressing the frustum-cull AV popup
        // (see comment on veh_handler above). Registered with FIRST=TRUE so
        // our handler takes priority over others.
        g_veh_handle = AddVectoredExceptionHandler(1, veh_handler);
        c3::log_line("[host] VEH installed for frustum-cull AV suppression\n");

        // Resolve INI path (next to host DLL, since DLL is in same dir as
        // c3patch.exe — both live in dist/).
        char dll_path[MAX_PATH];
        GetModuleFileNameA(hModule, dll_path, MAX_PATH);
        char *slash = strrchr(dll_path, '\\');
        if (slash) *(slash + 1) = '\0';
        snprintf(g_ini_path, sizeof(g_ini_path), "%sc3patch.ini", dll_path);
        c3::log_line("[host] ini_path=%s\n", g_ini_path);

        g_worker_thread = (HANDLE)_beginthreadex(nullptr, 0, host_worker,
                                                  nullptr, 0, nullptr);
        // R3b: hotkey polling thread
        g_hotkey_thread = (HANDLE)_beginthreadex(nullptr, 0, hotkey_poll_thread,
                                                  nullptr, 0, nullptr);
    } else if (reason == DLL_PROCESS_DETACH) {
        // Backup signal - if the worker missed main-hwnd disappearance
        // (e.g., shutdown via TerminateProcess), DllMain still sets the flag.
        // Cannot wait long here because DLL detach runs under the loader lock.
        g_shutting_down = true;
        if (g_worker_thread) {
            // 200 ms is enough for the worker to finish its sleep and exit.
            WaitForSingleObject(g_worker_thread, 200);
            CloseHandle(g_worker_thread);
            g_worker_thread = nullptr;
        }
        if (g_hotkey_thread) {
            WaitForSingleObject(g_hotkey_thread, 200);
            CloseHandle(g_hotkey_thread);
            g_hotkey_thread = nullptr;
        }
        if (g_veh_handle) {
            RemoveVectoredExceptionHandler(g_veh_handle);
            g_veh_handle = nullptr;
        }
    }
    return TRUE;
}
