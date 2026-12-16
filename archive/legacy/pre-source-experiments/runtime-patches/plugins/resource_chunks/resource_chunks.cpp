// resource_chunks.cpp - host-based plugin: shows "N/M" (current peasants /
// max capacity) above each resource chunk.
//
// WARNING: TODO / KNOWN-BROKEN (2026-05-20)
// Plugin is disabled by default. Issues requiring fixes:
//   1. FLICKER: N/M text flickers heavily (especially env wood/stone).
//   2. GIANT TEXT: occasionally a number renders across the entire screen -
//      env iteration likely reads a stale handle from gResGrid.Get(0) ->
//      garbage position -> projection explodes to infinity.
//   3. ENGINE AV: triggers text-layout AV 0x53D33E/0x53D37A in cossacks.exe
//      (FUN_0053D314) - cannot be suppressed with a single register patch,
//      crashes the game. Likely caused by #2 (bad text entry -> layout on
//      nil struct).
// Fixes needed: (a) validate env handle before reading position, (b) find
//   why giant scale happens, (c) Ghidra analysis of FUN_0053D314 for a
//   proper AV fix OR prevention. Mines-only mode (show_trees=0 show_stones=0)
//   may be more stable - untested.
//
// Phase 1: MINES only (peasantabsorber > 0, bbuilding == true).
//   - max  = gObjProp[cid][id].peasantabsorber + TObj(mine).individual.addpeasantabsorber
//   - cur  = TIntegerList(_misc_GetObjectArgData(hnd, gc_argunit_inside)).Count
//   - filter: bbuilt == true so unfinished mines are not labeled
//   - exclude transports: they also use the inside mechanism via .transport,
//     but their peasantabsorber == 0, so the filter excludes them.
//
// Phase 2 (TODO): forests/stones/fields - needs a tree clustering algorithm
// and max-cap logic for wood/stone gathering per resource.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "../../shared/c3_plugin.h"

namespace {

const c3::HostApi *g_api = nullptr;

struct Cfg {
    bool  enabled       = false;
    float offset_x      = 0.0f;   // text X offset (world units)
    float height_offset = 2.0f;   // text Y offset (world units; legacy name)
    float offset_z      = 0.0f;   // text Z offset (world units)
    // Empirical drift compensation: engine's DebugTextWrite adds a
    // small "factor*world_x" outward shift to text screen-position
    // (intrinsic engine bug, this API never used in match-mode).
    // Pass `world_pos * (1 - drift_*)` → text projects back to correct
    // location. 0.035 = empirically dialed-in (kills ~95% of drift).
    float drift_x       = 0.035f;
    float drift_z       = 0.0f;
    float text_scale    = 0.04f;  // slightly larger than unit_groups
    int   text_align    = 1;      // 1=center horizontally over anchor
    int   text_layout   = 1;      // 1=center vertically on anchor
    // Phase 2a: which resource types to display
    bool  show_mines     = true;   // peasantabsorber buildings (gold/iron/coal mines)
    bool  show_trees     = true;   // wood env-objects (max=2)
    bool  show_stones    = true;   // stone env-objects (max=3)
    bool  show_fields    = false;  // food env-objects (Phase 2c - TODO mill clusters)
    bool  show_idle      = true;   // if false, skip resources with 0 workers (less visual noise)
    bool  shadow_enabled  = true;
    float shadow_offset_x = 0.03f;
    float shadow_offset_y = -0.06f;
    float shadow_offset_z = -0.06f;
    float shadow_r = 0.0f, shadow_g = 0.0f, shadow_b = 0.0f, shadow_a = 1.0f;
};

Cfg g_cfg;
DWORD g_last_ini_check = 0;
bool g_was_active = false;

// NB: SETTLE_MS removed. Previously used as a workaround for the frustum-cull
// AV on the first mode==2 tick, but the host now installs a global VEH that
// catches that AV (see findings/systems/frustum_cull_math.md "Workaround v2").
// The settle delay caused an issue: during rapid mode transitions (match load
// goes through several ACTIVE->INACTIVE->ACTIVE steps within 2.5 sec), the
// timer kept resetting and eval never ran.

void read_cfg() {
    g_cfg.enabled       = g_api->config_bool ("resource_chunks", "enabled",       false);
    g_cfg.offset_x      = g_api->config_float("resource_chunks", "offset_x",      0.0f);
    g_cfg.height_offset = g_api->config_float("resource_chunks", "height_offset", 2.0f);
    g_cfg.offset_z      = g_api->config_float("resource_chunks", "offset_z",      0.0f);
    g_cfg.drift_x       = g_api->config_float("resource_chunks", "drift_x",       0.035f);
    g_cfg.drift_z       = g_api->config_float("resource_chunks", "drift_z",       0.0f);
    g_cfg.text_scale    = g_api->config_float("resource_chunks", "text_scale",    0.04f);
    g_cfg.text_align    = g_api->config_int  ("resource_chunks", "text_align",    1);
    g_cfg.text_layout   = g_api->config_int  ("resource_chunks", "text_layout",   1);
    g_cfg.show_mines    = g_api->config_bool ("resource_chunks", "show_mines",    true);
    g_cfg.show_trees    = g_api->config_bool ("resource_chunks", "show_trees",    true);
    g_cfg.show_stones   = g_api->config_bool ("resource_chunks", "show_stones",   true);
    g_cfg.show_fields   = g_api->config_bool ("resource_chunks", "show_fields",   false);
    g_cfg.show_idle     = g_api->config_bool ("resource_chunks", "show_idle",     true);
    g_cfg.shadow_enabled  = g_api->config_bool ("resource_chunks", "shadow_enabled",  true);
    g_cfg.shadow_offset_x = g_api->config_float("resource_chunks", "shadow_offset_x", 0.03f);
    g_cfg.shadow_offset_y = g_api->config_float("resource_chunks", "shadow_offset_y", -0.06f);
    g_cfg.shadow_offset_z = g_api->config_float("resource_chunks", "shadow_offset_z", -0.06f);
    g_cfg.shadow_r = g_api->config_float("resource_chunks", "shadow_r", 0.0f);
    g_cfg.shadow_g = g_api->config_float("resource_chunks", "shadow_g", 0.0f);
    g_cfg.shadow_b = g_api->config_float("resource_chunks", "shadow_b", 0.0f);
    g_cfg.shadow_a = g_api->config_float("resource_chunks", "shadow_a", 1.0f);
}

void build_apply(char *out, size_t out_size) {
    char shadow_call[512] = "";
    if (g_cfg.shadow_enabled) {
        // 'rcms' = resource_chunks MINE shadow (distinct from env-stone
        // 'rcs' so mine handle does not collide with cell id gx*1000+gy).
        snprintf(shadow_call, sizeof(shadow_call),
            "    DebugTextClean('rcms'+IntToStr(hnd)); "
            "    DebugTextWrite('rcms'+IntToStr(hnd), 'sans14', txt, "
            "                   x+%g, y+%g, z+%g, "
            "                   %g, %g, %g, %g, %g, %d, %d); ",
            g_cfg.shadow_offset_x, g_cfg.shadow_offset_y, g_cfg.shadow_offset_z,
            g_cfg.text_scale,
            g_cfg.shadow_r, g_cfg.shadow_g, g_cfg.shadow_b, g_cfg.shadow_a,
            g_cfg.text_align, g_cfg.text_layout);
    }

    snprintf(out, out_size,
        // Phase 2a: mines via per-player iter (works) + env via gResGrid
        // iter (NEW). Each gResGrid cell (4x4 tile area) is a natural
        // chunk; engine maintains fResCount[restype] and fWorkerCount[pl]
        // [restype] on each cell already.
        //
        // NB: Do NOT call DebugTextClean('') - that would wipe unit_groups
        // entries. Per-entry: DebugTextClean(id); DebugTextWrite(id, ...).
        // Each plugin owns its prefixes (rcm/rcms/rcw/rcs) and clears only
        // its own IDs. Trade-off: stale entries from destroyed mines/trees
        // persist until restart (TODO Force flush in GUI Actions).
        "var plInd, i, count, hnd, cid, id, base_abs, max_cap, cur: Integer; "
        "var pObj, pInside: Pointer; "
        "var x, y, z, pr, pg, pb: Float; "
        "var gx, gy, resW, resS, workW, workS, pl, maxW, maxS, firstHnd: Integer; "
        "var cx, cz, fx, fy, fz: Float; "

        // ── MINE iteration (per-player) ──
        "for plInd := 0 to gc_MaxPlayerCount-1 do begin "
        "  var plh: Integer = GetPlayerHandleByIndex(plInd); "
        "  if plh = 0 then continue; "
        "  count := GetPlayerGameObjectsCountByHandle(plh); "
        "  for i := 0 to count-1 do begin "
        "  try "
        "    hnd := GetGameObjectHandleByIndex(i, plh); "
        "    if hnd = 0 then continue; "
        "    if not GetGameObjectVisibleByHandle(hnd) then continue; "
        "    pObj := _unit_GetTObj(hnd); "
        "    if pObj = nil then continue; "
        "    if TObj(pObj).hp <= 0 then continue; "
        "    if not TObj(pObj).bbuilt then continue; "
        "    cid := TObj(pObj).cid; "
        "    id  := TObj(pObj).id; "
        "    if (cid < 0) or (cid >= gc_MaxCountryCount)    then continue; "
        "    if (id  < 0) or (id  >= gc_country_maxmembers) then continue; "
        "    if not gObjProp[cid][id].bbuilding then continue; "
        "    base_abs := gObjProp[cid][id].peasantabsorber; "
        "    if base_abs <= 0 then continue; "
        "    max_cap := base_abs + TObj(pObj).individual.addpeasantabsorber; "
        "    if max_cap <= 0 then continue; "
        "    pInside := _misc_GetObjectArgData(hnd, gc_argunit_inside); "
        "    cur := 0; "
        "    if pInside <> nil then cur := TIntegerList(pInside).GetCount; "
        "    x := GetGameObjectPositionXByHandle(hnd) * (1 - %g) + %g; "
        "    y := GetGameObjectPositionYByHandle(hnd) + %g; "
        "    z := GetGameObjectPositionZByHandle(hnd) * (1 - %g) + %g; "
        "    var txt: String = IntToStr(cur) + '/' + IntToStr(max_cap); "
        "    var colorIdx: Integer = gMap.players[plInd].color; "
        "    if (colorIdx >= 0) and (colorIdx < gc_MaxColorCount) then begin "
        "      pr := gKeyColor[colorIdx][0]; "
        "      pg := gKeyColor[colorIdx][1]; "
        "      pb := gKeyColor[colorIdx][2]; "
        "    end else begin pr := 1; pg := 1; pb := 1; end; "
        "%s"
        "    DebugTextClean('rcm'+IntToStr(hnd)); "
        "    DebugTextWrite('rcm'+IntToStr(hnd), 'sans14', txt, "
        "                   x, y, z, %g, pr, pg, pb, 1.0, %d, %d); "
        "  except end; "
        "  end; "
        "end; "
        // -- ENV iteration (gResGrid cells) --
        // Read X/Y/Z from a REAL env object in the cell (Get(0)), because
        // fixed Y=5 may be above/below terrain and the render pass skips
        // drawing (frustum cull yields garbage).
        "for gx := 0 to gc_resgrid_countx-1 do begin "
        "  for gy := 0 to gc_resgrid_county-1 do begin "
        "  try "
        "    if gResGrid[gx][gy].GetCount = 0 then continue; "
        "    resW := gResGrid[gx][gy].fResCount[gc_resource_type_wood]; "
        "    resS := gResGrid[gx][gy].fResCount[gc_resource_type_stone]; "
        "    if (resW = 0) and (resS = 0) then continue; "
        "    workW := 0; workS := 0; "
        "    for pl := 0 to gc_MaxPlayerCount-1 do begin "
        "      workW := workW + gResGrid[gx][gy].fWorkerCount[pl][gc_resource_type_wood]; "
        "      workS := workS + gResGrid[gx][gy].fWorkerCount[pl][gc_resource_type_stone]; "
        "    end; "
        // Position from first object in cell (real X/Y/Z).
        "    firstHnd := gResGrid[gx][gy].Get(0); "
        "    if firstHnd = 0 then continue; "
        "    fx := GetGameObjectPositionXByHandle(firstHnd) * (1 - %g) + %g; "
        "    fy := GetGameObjectPositionYByHandle(firstHnd); "
        "    fz := GetGameObjectPositionZByHandle(firstHnd) * (1 - %g) + %g; "
        "    if resW > 0 then begin "
        "      maxW := resW * gc_gameplay_resource_maxattackers_wood; "
        "      DebugTextClean('rcw'+IntToStr(gx*1000+gy)); "
        "      DebugTextWrite('rcw'+IntToStr(gx*1000+gy), 'sans14', "
        "                     IntToStr(workW)+'/'+IntToStr(maxW), "
        "                     fx, fy + %g, fz, %g, 0.4, 1.0, 0.4, 1.0, %d, %d); "
        "    end; "
        "    if resS > 0 then begin "
        "      maxS := resS * gc_gameplay_resource_maxattackers_stone; "
        "      DebugTextClean('rcs'+IntToStr(gx*1000+gy)); "
        "      DebugTextWrite('rcs'+IntToStr(gx*1000+gy), 'sans14', "
        "                     IntToStr(workS)+'/'+IntToStr(maxS), "
        "                     fx, fy + %g, fz, %g, 0.8, 0.8, 0.9, 1.0, %d, %d); "
        "    end; "
        "  except end; "
        "  end; "
        "end; ",
        // mines: x = pos_x*(1-drift_x) + offset_x  →  drift_x, offset_x, height_offset, drift_z, offset_z
        g_cfg.drift_x, g_cfg.offset_x, g_cfg.height_offset, g_cfg.drift_z, g_cfg.offset_z, shadow_call,
        g_cfg.text_scale, g_cfg.text_align, g_cfg.text_layout,
        // env: fx = pos_x*(1-drift_x) + offset_x
        g_cfg.drift_x, g_cfg.offset_x, g_cfg.drift_z, g_cfg.offset_z,
        // env wood: fy + height_offset
        g_cfg.height_offset, g_cfg.text_scale, g_cfg.text_align, g_cfg.text_layout,
        // env stone: fy + height_offset + 1.5 (avoid overlap with wood)
        g_cfg.height_offset + 1.5f, g_cfg.text_scale, g_cfg.text_align, g_cfg.text_layout);
}

// ── Schema ──────────────────────────────────────────────────────────
static const int   RC_ALIGN_VALUES[] = { 0, 1, 2 };
static const char *RC_ALIGN_LABELS[] = { "0 - left/top", "1 - center", "2 - right/bottom", nullptr };

static const c3::PluginField FIELDS[] = {
    {"enabled", "Enabled",
     "Show 'current/max peasants' over mines (phase 1 - mines only).",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"offset_x", "Text offset X (world)",
     "Horizontal offset of text from resource anchor. 0 = no shift.",
     c3::FT_FLOAT, false,0,0.0f,nullptr, -5.0f,5.0f,0.1f, 0,0, nullptr,nullptr,nullptr},

    {"height_offset", "Text offset Y (world; above resource)",
     "Vertical offset above resource. Legacy name kept for backward compat.",
     c3::FT_FLOAT, false,0,2.0f,nullptr, -5.0f,5.0f,0.1f, 0,0, nullptr,nullptr,nullptr},

    {"offset_z", "Text offset Z (world)",
     "Depth offset of text from resource anchor. 0 = no shift.",
     c3::FT_FLOAT, false,0,0.0f,nullptr, -5.0f,5.0f,0.1f, 0,0, nullptr,nullptr,nullptr},

    {"drift_x", "Drift compensation X",
     "Engine DebugTextWrite has a bug: text shifts in screen-X proportional to world_x "
     "(drift away from map center on edges). Pass world_x*(1-drift_x) to compensate. "
     "0.035 empirically kills ~95% of the drift. Dial if needed.",
     c3::FT_FLOAT, false,0,0.035f,nullptr, -0.5f,0.5f,0.005f, 0,0, nullptr,nullptr,nullptr},

    {"drift_z", "Drift compensation Z",
     "Same as drift_x but for world_z (depth) axis. Empirically 0 was fine.",
     c3::FT_FLOAT, false,0,0.0f,nullptr, -0.5f,0.5f,0.005f, 0,0, nullptr,nullptr,nullptr},

    {"text_scale", "Text scale", "",
     c3::FT_FLOAT, false,0,0.04f,nullptr, 0.005f,0.1f,0.005f, 0,0, nullptr,nullptr,nullptr},

    {"update_ms", "Update interval (ms)",
     "Resources don't change often; 500ms (~2 FPS) is plenty.",
     c3::FT_INT, false,500,0,nullptr, 0,0,0, 200,5000, nullptr,nullptr,nullptr},

    {"show_mines", "Show over mines",
     "Buildings with peasantabsorber (gold/iron/coal mines). Max = base + addpeasantabsorber.",
     c3::FT_BOOL, true,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"show_trees", "Show over trees",
     "Wood env-objects. Max = 2 (gc_gameplay_resource_maxattackers_wood).",
     c3::FT_BOOL, true,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"show_stones", "Show over stones",
     "Stone env-objects. Max = 3.",
     c3::FT_BOOL, true,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"show_fields", "Show over fields",
     "Food env-objects (max=3). Default off until forest+field clustering is done.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"show_idle", "Show idle resources",
     "Off = only resources with active workers (less visual noise).",
     c3::FT_BOOL, true,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"text_align", "Horizontal alignment", "",
     c3::FT_INT_ENUM, false,1,0,nullptr, 0,0,0, 0,0,
     RC_ALIGN_LABELS, RC_ALIGN_VALUES, nullptr},

    {"text_layout", "Vertical alignment", "",
     c3::FT_INT_ENUM, false,1,0,nullptr, 0,0,0, 0,0,
     RC_ALIGN_LABELS, RC_ALIGN_VALUES, nullptr},

    {"shadow_enabled", "Shadow for readability", "",
     c3::FT_BOOL, true,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"shadow_offset_x", "Shadow offset X (world)", "",
     c3::FT_FLOAT, false,0,0.03f,nullptr, -0.5f,0.5f,0.01f, 0,0, nullptr,nullptr,nullptr},

    {"shadow_offset_y", "Shadow offset Y (world)", "",
     c3::FT_FLOAT, false,0,-0.06f,nullptr, -0.5f,0.5f,0.01f, 0,0, nullptr,nullptr,nullptr},

    {"shadow_offset_z", "Shadow offset Z (world)", "",
     c3::FT_FLOAT, false,0,-0.06f,nullptr, -0.5f,0.5f,0.01f, 0,0, nullptr,nullptr,nullptr},
};
static const c3::PluginSchema SCHEMA = {
    1, "resource_chunks",
    "Over each mine shows 'current/max peasants' (peasants inside / peasantabsorber + addpeasantabsorber).",
    FIELDS, sizeof(FIELDS)/sizeof(FIELDS[0])
};

}  // namespace

static c3::PluginManifest g_manifest = {"resource_chunks", "1.0.0", 500, 1};

extern "C" {

__declspec(dllexport) const c3::PluginSchema *c3plugin_get_schema(void) {
    return &SCHEMA;
}

__declspec(dllexport) const c3::PluginManifest *c3plugin_manifest(void) {
    return &g_manifest;
}

__declspec(dllexport) void c3plugin_init(const c3::HostApi *api) {
    g_api = api;
    g_api->log("resource_chunks", "init\n");
}

__declspec(dllexport) void c3plugin_tick(void) {
    DWORD now = GetTickCount();
    if (now - g_last_ini_check > 1500 || g_last_ini_check == 0) {
        read_cfg();
        int ums = g_api->config_int("resource_chunks", "update_ms", 500);
        if (ums < 200)  ums = 200;
        if (ums > 5000) ums = 5000;
        g_manifest.interval_ms = ums;
        g_last_ini_check = now;
    }
    int mode = g_api->get_project_mode();
    bool in_world = (mode == 1) || (mode == 2);
    bool active = in_world && g_cfg.enabled;

    if (active != g_was_active) {
        g_api->log("resource_chunks", "state: %s (mode=%d)\n",
                   active ? "ACTIVE" : "INACTIVE", mode);
        if (!active) {
            g_api->safe_eval("resource_chunks", "DebugTextClean('');");
        }
        g_was_active = active;
    }
    if (active) {
        char buf[8192];
        build_apply(buf, sizeof(buf));
        g_api->safe_eval("resource_chunks", buf);
    }
}

__declspec(dllexport) void c3plugin_shutdown(void) {
    g_api->log("resource_chunks", "shutdown\n");
}

}  // extern "C"

BOOL APIENTRY DllMain(HMODULE, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) DisableThreadLibraryCalls(nullptr);
    return TRUE;
}
