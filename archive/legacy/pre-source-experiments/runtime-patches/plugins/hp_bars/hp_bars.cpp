// hp_bars.cpp - host-based plugin: world-space HP bars above units
// rendered via DebugDrawLine.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "../../shared/c3_plugin.h"

namespace {

const c3::HostApi *g_api = nullptr;

struct Cfg {
    bool  enabled        = false;
    float width          = 1.5f;
    float height_offset  = 1.5f;
    bool  show_buildings = false;
};

Cfg g_cfg;
DWORD g_last_ini_check = 0;
bool g_was_active = false;
DWORD g_active_since_ms = 0;

// Settle delay: skip the first N milliseconds after transitioning to ACTIVE.
// Empirically, frustum-cull crashes (see findings/systems/frustum_cull_math.md)
// occur on the first tick after mode==2 before scene/render state settles.
static const DWORD SETTLE_MS = 2500;

void read_cfg() {
    g_cfg.enabled        = g_api->config_bool ("hp_bars", "enabled",        false);
    g_cfg.width          = g_api->config_float("hp_bars", "width",          1.5f);
    g_cfg.height_offset  = g_api->config_float("hp_bars", "height_offset",  1.5f);
    g_cfg.show_buildings = g_api->config_bool ("hp_bars", "show_buildings", false);
}

void build_apply(char *out, size_t out_size) {
    const char *building_filter = g_cfg.show_buildings
        ? ""
        : "if gObjProp[cid][id].bbuilding then continue; ";
    // NB: Do NOT call DebugDrawClean('') - it is a wildcard that clears
    // entries of ALL plugins (causing range_circles flicker, etc.). Use
    // per-id clean+write like unit_groups / resource_chunks.
    // Trade-off: stale entries for dead units persist until restart.
    snprintf(out, out_size,
        "var i, j, count, hnd, maxhp, pl, cid, id: Integer; "
        "var pObj: Pointer; "
        "var x, y, z, hp_ratio, px1, px2, py, pz, split: Float; "
        "var plhnd: Integer; "
        "for i := 0 to gc_MaxPlayerCount-1 do begin "
        "  plhnd := GetPlayerHandleByIndex(i); "
        "  if plhnd = 0 then continue; "
        "  count := GetPlayerGameObjectsCountByHandle(plhnd); "
        "  for j := 0 to count-1 do begin "
        "  try "
        "    hnd := GetGameObjectHandleByIndex(j, plhnd); "
        "    if hnd = 0 then continue; "
        "    pObj := _unit_GetTObj(hnd); "
        "    if pObj = nil then continue; "
        "    pl  := TObj(pObj).pl; "
        "    cid := TObj(pObj).cid; "
        "    id  := TObj(pObj).id; "
        "    if (pl  < 0) or (pl  >= gc_MaxPlayerCount)     then continue; "
        "    if (cid < 0) or (cid >= gc_MaxCountryCount)    then continue; "
        "    if (id  < 0) or (id  >= gc_country_maxmembers) then continue; "
        "    if TObj(pObj).hp <= 0 then continue; "
        "    %s"
        "    maxhp := gPlayer[pl].objbase[cid][id].maxhp; "
        "    if maxhp <= 0 then continue; "
        "    hp_ratio := TObj(pObj).hp / maxhp; "
        "    if hp_ratio > 1.0 then hp_ratio := 1.0; "
        "    if hp_ratio < 0.0 then hp_ratio := 0.0; "
        "    x := GetGameObjectPositionXByHandle(hnd); "
        "    y := GetGameObjectPositionYByHandle(hnd); "
        "    z := GetGameObjectPositionZByHandle(hnd); "
        "    px1 := x - %g; "
        "    px2 := x + %g; "
        "    py := y + %g; "
        "    pz := z; "
        "    split := px1 + (px2 - px1) * hp_ratio; "
        "    DebugDrawClean('hg'+IntToStr(hnd)); "
        "    DebugDrawClean('hr'+IntToStr(hnd)); "
        "    DebugDrawLine('hg'+IntToStr(hnd), px1, py, pz, split, py, pz, 0, 1, 0); "
        "    DebugDrawLine('hr'+IntToStr(hnd), split, py, pz, px2, py, pz, 1, 0, 0); "
        "  except end; "
        "  end; "
        "end; ",
        building_filter,
        g_cfg.width / 2.0f, g_cfg.width / 2.0f, g_cfg.height_offset);
}

// ── Schema ──────────────────────────────────────────────────────────
static const c3::PluginField FIELDS[] = {
    {"enabled", "Enabled",
     "Draw HP bars over units (and optionally buildings).",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"width", "Bar width (world units)", "",
     c3::FT_FLOAT, false,0,1.5f,nullptr, 0.3f,5.0f,0.1f, 0,0, nullptr,nullptr,nullptr},

    {"height_offset", "Bar height above unit (world)", "",
     c3::FT_FLOAT, false,0,1.5f,nullptr, 0.0f,5.0f,0.1f, 0,0, nullptr,nullptr,nullptr},

    {"show_buildings", "Show over buildings",
     "By default only over units.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"update_ms", "Update interval (ms)",
     "Plugin floors at 30ms. Lower = smoother, more expensive.",
     c3::FT_INT, false,150,0,nullptr, 0,0,0, 30,5000, nullptr,nullptr,nullptr},
};
static const c3::PluginSchema SCHEMA = {
    1, "hp_bars",
    "HP bars over units rendered via DebugDrawLine (green/red split).",
    FIELDS, sizeof(FIELDS)/sizeof(FIELDS[0])
};

}  // namespace

// Manifest is MUTABLE - interval_ms is updated from INI update_ms in tick().
// Host reads manifest->interval_ms on every tick for scheduling.
static c3::PluginManifest g_manifest = {"hp_bars", "1.0.0", 150, 1};

extern "C" {

__declspec(dllexport) const c3::PluginSchema *c3plugin_get_schema(void) {
    return &SCHEMA;
}

__declspec(dllexport) const c3::PluginManifest *c3plugin_manifest(void) {
    return &g_manifest;
}

__declspec(dllexport) void c3plugin_init(const c3::HostApi *api) {
    g_api = api;
    g_api->log("hp_bars", "init\n");
}

__declspec(dllexport) void c3plugin_tick(void) {
    DWORD now = GetTickCount();
    if (now - g_last_ini_check > 1500 || g_last_ini_check == 0) {
        read_cfg();
        // Sync update_ms from INI -> manifest.interval_ms (host re-reads
        // this on every tick for scheduling).
        int ums = g_api->config_int("hp_bars", "update_ms", 150);
        if (ums < 30)   ums = 30;
        if (ums > 5000) ums = 5000;
        g_manifest.interval_ms = ums;
        g_last_ini_check = now;
    }
    int mode = g_api->get_project_mode();
    bool in_world = (mode == 1) || (mode == 2);
    bool active = in_world && g_cfg.enabled;

    if (active != g_was_active) {
        g_api->log("hp_bars", "state: %s\n", active ? "ACTIVE" : "INACTIVE");
        if (active) g_active_since_ms = now;
        // On disable, clear all hp_bars entries by hg*/hr* prefix.
        // Do NOT call DebugDrawClean('') - it is a wildcard and would erase
        // entries belonging to other plugins (range_circles, etc.).
        if (!active) {
            g_api->safe_eval("hp_bars",
                "try "
                "var i, j, count, hnd, plhnd : Integer; "
                "for i := 0 to gc_MaxPlayerCount-1 do begin "
                "  plhnd := GetPlayerHandleByIndex(i); "
                "  if plhnd = 0 then continue; "
                "  count := GetPlayerGameObjectsCountByHandle(plhnd); "
                "  for j := 0 to count-1 do begin "
                "    hnd := GetGameObjectHandleByIndex(j, plhnd); "
                "    if hnd = 0 then continue; "
                "    DebugDrawClean('hg'+IntToStr(hnd)); "
                "    DebugDrawClean('hr'+IntToStr(hnd)); "
                "  end; "
                "end; "
                "except end; ");
        }
        g_was_active = active;
    }
    if (active && (now - g_active_since_ms) < SETTLE_MS) {
        return;  // settle delay
    }
    if (active) {
        char buf[4096];
        build_apply(buf, sizeof(buf));
        g_api->safe_eval("hp_bars", buf);
    }
}

__declspec(dllexport) void c3plugin_shutdown(void) {
    g_api->log("hp_bars", "shutdown\n");
}

}  // extern "C"

BOOL APIENTRY DllMain(HMODULE, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) DisableThreadLibraryCalls(nullptr);
    return TRUE;
}
