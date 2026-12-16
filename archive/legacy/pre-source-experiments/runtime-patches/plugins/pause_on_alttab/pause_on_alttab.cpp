// pause_on_alttab.cpp - triggers C3's BUILT-IN synchronized pause
// (WritePause) on alt-tab so the match freezes synchronously for all
// players -> zero desync. Unpauses when focus returns.
//
// Why this is better than cadencer_cap for MP:
//   cadencer_cap clamps the dt spike on refocus (the client resyncs, but
//   fell behind the host while alt-tabbed). pause_on_alttab instead PAUSES
//   THE ENTIRE MATCH synchronously: host and all clients freeze together,
//   so nobody falls behind and desync is structurally impossible.
//
// Mechanism (see writepause.inc + onshortcut.inc):
//   ExecuteState('WritePause') is the built-in pause toggle. Offline/server
//   -> SetProgressingPauseMode(not pause). Online -> sends ReadPause record
//   -> server broadcasts -> synchronized pause for everyone.
//   Built-in anti-abuse: gc_pause_countlimit=4 pauses per
//   gc_pause_timelimit=120 sec (onshortcut.inc) - exceeding blocks pausing.
//
// Focus detection: cadencer active flag (cad+0x40) - engine sets it to 0
//   on WM_ACTIVATEAPP(deactivate), 1 on activate. Chain:
//   GetDMScriptRoot() -> +0x4c -> +0x70 -> cad; active byte = cad+0x40.
//
// Guards inside eval (atomic, no cross-thread state reads):
//   pause:   if not GetProgressingPauseMode then ExecuteState('WritePause')
//   unpause: if GetProgressingPauseMode then ExecuteState('WritePause')
//
// WARNING: Default off. Auto-pause on alt-tab in rated matches is a matter
//   of preference (though rate-limited by the engine). Ideal for co-op/casual.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include "../../shared/c3_plugin.h"
#include "../../shared/c3_addrs.h"

namespace {

const c3::HostApi *g_api = nullptr;

struct Cfg { bool enabled = false; };
Cfg g_cfg;
DWORD g_last_ini_check = 0;
bool g_was_active = false;       // plugin active (match + enabled)
int  g_prev_focus = -1;          // -1 unknown, 0 unfocused, 1 focused
bool g_we_paused = false;        // did WE trigger the pause?

typedef void* (__stdcall *GetDMScriptRootFn)();

// active-flag byte at cadencer+0x40 (1 = focused, 0 = alt-tabbed).
// Returns -1 if cadencer not reachable.
int read_focus_flag() {
    GetDMScriptRootFn fn = (GetDMScriptRootFn)C3_FN_GetDMScriptRoot;
    void *root = fn();
    if (!root) return -1;
    void *sub = *(void**)((char*)root + 0x4c);
    if (!sub) return -1;
    void *cad = *(void**)((char*)sub + 0x70);
    if (!cad) return -1;
    return *(unsigned char*)((char*)cad + 0x40) ? 1 : 0;
}

void read_cfg() {
    g_cfg.enabled = g_api->config_bool("pause_on_alttab", "enabled", false);
}

void eval_pause() {
    // Pause only if the match is not already paused (idempotent guard in DWS).
    g_api->safe_eval("pause_on_alttab",
        "try if not GetProgressingPauseMode then ExecuteState('WritePause'); except end;");
}

void eval_unpause() {
    // Unpause only if currently paused (idempotent guard in DWS).
    g_api->safe_eval("pause_on_alttab",
        "try if GetProgressingPauseMode then ExecuteState('WritePause'); except end;");
}

}  // namespace

static c3::PluginField FIELDS[] = {
    {"enabled", "Enabled",
     "Alt-tab -> built-in synchronized pause (WritePause) for all players, "
     "zero desync. Focus return -> unpause. Engine rate-limits pauses "
     "(4 per 120s). Great for co-op/casual; in rated auto-pause is taste.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},
};
static const c3::PluginSchema SCHEMA = {
    1, "pause_on_alttab",
    "Alt-tab triggers built-in MP pause (WritePause) -> match freezes "
    "synchronously for all players. Alternative to cadencer_cap for MP.",
    FIELDS, sizeof(FIELDS)/sizeof(FIELDS[0])
};

static c3::PluginManifest g_manifest = {"pause_on_alttab", "0.1.0", 100, 0};

extern "C" {

__declspec(dllexport) const c3::PluginSchema *c3plugin_get_schema(void) { return &SCHEMA; }
__declspec(dllexport) const c3::PluginManifest *c3plugin_manifest(void) { return &g_manifest; }

__declspec(dllexport) void c3plugin_init(const c3::HostApi *api) {
    g_api = api;
    g_api->log("pause_on_alttab", "init (v0.1.0)\n");
}

__declspec(dllexport) void c3plugin_tick(void) {
    DWORD now = GetTickCount();
    if (now - g_last_ini_check > 1500 || g_last_ini_check == 0) {
        read_cfg();
        g_last_ini_check = now;
    }
    if (!g_cfg.enabled) {
        if (g_was_active) { g_api->log("pause_on_alttab", "disabled\n"); g_was_active = false; }
        g_prev_focus = -1;
        return;
    }
    int mode = g_api->get_project_mode();
    if (mode != 2) { g_prev_focus = -1; return; }  // matches only

    if (!g_was_active) {
        g_api->log("pause_on_alttab", "active\n");
        g_was_active = true;
    }

    int focus = read_focus_flag();
    if (focus < 0) return;  // cadencer not ready

    if (g_prev_focus < 0) { g_prev_focus = focus; return; }  // baseline

    if (focus != g_prev_focus) {
        if (focus == 0) {
            g_api->log("pause_on_alttab", "focus lost -> pause\n");
            eval_pause();
            g_we_paused = true;
        } else {
            if (g_we_paused) {
                g_api->log("pause_on_alttab", "focus gained -> unpause\n");
                eval_unpause();
                g_we_paused = false;
            }
        }
        g_prev_focus = focus;
    }
}

__declspec(dllexport) void c3plugin_shutdown(void) {
    if (g_api) g_api->log("pause_on_alttab", "shutdown\n");
}

}  // extern "C"

BOOL APIENTRY DllMain(HMODULE, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) DisableThreadLibraryCalls(nullptr);
    return TRUE;
}
