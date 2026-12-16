// cadencer_cap.cpp - clamps cadencer max_step (+0x60) so a dt spike after
// alt-tab (or on slow PCs) does not cause a catch-up spiral -> desync.
//
// Root cause (findings/systems/alttab_fullscreen.md section 1):
//   _TCadencer_Progress (0x0050b090) pauses on alt-tab (active flag
//   cad+0x40 = 0) and last_time (cad+0xa8) freezes. On refocus,
//   current_dt = now - last_time equals the entire alt-tab duration. If
//   max_step (cad+0x60) == 0, clamping is skipped -> the subtick loop runs
//   elapsed/substep catch-up iterations -> local simulation diverges from
//   the server -> desync / quantum-tunneling. If max_step > 0, dt is
//   clamped and excess time is discarded -> no catch-up.
//
// Pointer chain to cadencer:
//   root = GetDMScriptRoot()  (@ 0x705944)
//   sub  = *(root + 0x4c)     (TGameSubManager)
//   cad  = *(sub  + 0x70)     (TCadencer)
//   cad + 0x60 = max_step (double, game-time seconds)  <- written here
//
// No SetCadencerMaxStep native exists -> raw write. Validate pointers and
// verify the current value is sane before writing. Save the original and
// restore on disable.
//
// WARNING: raw write into a sim-critical struct. INI-gated, default off.
// Test carefully. Recovery: enabled=0 (restores original) or restart.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <math.h>
#include "../../shared/c3_plugin.h"
#include "../../shared/c3_addrs.h"

namespace {

const c3::HostApi *g_api = nullptr;

struct Cfg {
    bool  enabled     = false;
    float max_step_ms = 100.0f;  // cap per dt step (ms game-time)
};

Cfg g_cfg;
DWORD g_last_ini_check = 0;
bool   g_was_active = false;
bool   g_have_orig = false;
double g_orig_max_step = 0.0;

typedef void* (__stdcall *GetDMScriptRootFn)();

// Returns pointer to cadencer max_step (double*), or nullptr.
double* get_cadencer_maxstep_ptr() {
    GetDMScriptRootFn fn = (GetDMScriptRootFn)C3_FN_GetDMScriptRoot;
    void *root = fn();
    if (!root) return nullptr;
    // sub = *(root + 0x4c)
    void *sub = *(void**)((char*)root + 0x4c);
    if (!sub) return nullptr;
    // cad = *(sub + 0x70)
    void *cad = *(void**)((char*)sub + 0x70);
    if (!cad) return nullptr;
    // max_step at cad + 0x60
    return (double*)((char*)cad + 0x60);
}

void read_cfg() {
    g_cfg.enabled     = g_api->config_bool ("cadencer_cap", "enabled",     false);
    g_cfg.max_step_ms = g_api->config_float("cadencer_cap", "max_step_ms", 100.0f);
    if (g_cfg.max_step_ms < 10.0f)   g_cfg.max_step_ms = 10.0f;    // sane floor
    if (g_cfg.max_step_ms > 1000.0f) g_cfg.max_step_ms = 1000.0f;
}

void apply_cap() {
    double *p = get_cadencer_maxstep_ptr();
    if (!p) return;

    // Validation: read current value. If NaN/inf/nonsense, offset is wrong
    // or cadencer is not ready -> do NOT write.
    double cur = *p;
    if (!(cur >= 0.0 && cur < 100.0)) {  // 0..100 sec = sane range
        return;
    }

    if (!g_have_orig) {
        g_orig_max_step = cur;
        g_have_orig = true;
        g_api->log("cadencer_cap", "orig max_step = %.4f sec\n", g_orig_max_step);
    }

    double target = (double)g_cfg.max_step_ms / 1000.0;
    if (fabs(cur - target) > 1e-6) {
        *p = target;
    }
}

void restore_cap() {
    if (!g_have_orig) return;
    double *p = get_cadencer_maxstep_ptr();
    if (p) {
        double cur = *p;
        if (cur >= 0.0 && cur < 100.0) {
            *p = g_orig_max_step;
            g_api->log("cadencer_cap", "restored max_step = %.4f sec\n", g_orig_max_step);
        }
    }
    g_have_orig = false;
}

}  // namespace

static c3::PluginField FIELDS[] = {
    {"enabled", "Enabled",
     "Clamps cadencer max_step so a dt spike after alt-tab does not trigger "
     "a catch-up spiral (desync). Also mitigates tunneling on slow PCs. "
     "WARNING: raw write to sim struct, test carefully.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"max_step_ms", "Max dt step (ms, game-time)",
     "Ceiling per simulation tick. 100ms is roughly safe (fast units move "
     "<0.3 tile/step). Lower clamps spikes harder, but slows the world on "
     "hitches on slow PCs. Adjust if needed.",
     c3::FT_FLOAT, false,0,100.0f,nullptr, 10.0f,1000.0f,10.0f, 0,0, nullptr,nullptr,nullptr},
};
static const c3::PluginSchema SCHEMA = {
    1, "cadencer_cap",
    "Cadencer max_step clamp: suppresses dt spikes (alt-tab / slow PC) to "
    "prevent catch-up -> desync. Raw write to cad+0x60. Sim-affecting.",
    FIELDS, sizeof(FIELDS)/sizeof(FIELDS[0])
};

static c3::PluginManifest g_manifest = {"cadencer_cap", "0.1.0", 1000, 1};

extern "C" {

__declspec(dllexport) const c3::PluginSchema *c3plugin_get_schema(void) { return &SCHEMA; }
__declspec(dllexport) const c3::PluginManifest *c3plugin_manifest(void) { return &g_manifest; }

__declspec(dllexport) void c3plugin_init(const c3::HostApi *api) {
    g_api = api;
    g_api->log("cadencer_cap", "init (v0.1.0)\n");
}

__declspec(dllexport) void c3plugin_tick(void) {
    DWORD now = GetTickCount();
    if (now - g_last_ini_check > 1500 || g_last_ini_check == 0) {
        read_cfg();
        g_last_ini_check = now;
    }

    if (!g_cfg.enabled) {
        if (g_was_active) {
            restore_cap();
            g_api->log("cadencer_cap", "disabled\n");
            g_was_active = false;
        }
        return;
    }

    // Active only in match (mode==2) where cadencer drives gameplay.
    // The menu also has a cadencer, but restricting to matches keeps things clean.
    int mode = g_api->get_project_mode();
    if (mode != 2) return;

    if (!g_was_active) {
        g_api->log("cadencer_cap", "active (max_step=%.0fms)\n", g_cfg.max_step_ms);
        g_was_active = true;
    }

    apply_cap();  // re-assert every tick (engine may overwrite)
}

__declspec(dllexport) void c3plugin_shutdown(void) {
    if (g_api) {
        restore_cap();
        g_api->log("cadencer_cap", "shutdown\n");
    }
}

}  // extern "C"

BOOL APIENTRY DllMain(HMODULE, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) DisableThreadLibraryCalls(nullptr);
    return TRUE;
}
