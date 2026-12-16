// range_circles.cpp - attack-range circle over selected units.
//
// WARNING: TODO / PARTIALLY WORKING (2026-05-20)
// Plugin is disabled by default. Items requiring fixes:
//   1. RENDER-GATE: the circle is drawn via DebugDrawLine, but the engine's
//      render pipeline iterates the debug-draw collection only during
//      RMB-hold (command-preview overlay pass). Without RMB, the circle
//      freezes at the last RMB press and stops updating. Needs render-loop
//      RE (class PTR_FUN_006eb5a4) + a hook to force re-iteration every
//      frame. See notes and engine_bugs/.
//   2. RANGE = "aggro or firing?": reads weapon[w].radiusmax (per
//      unit.script:6356 this is firing range) + high-ground bonus. User
//      reported it looks like aggro radius - double-check which slot is
//      used and whether the bonus inflates it.
//
// Drawing: DebugDrawLine segments. Per-segment Y from GetHeightData so the
// circle hugs the terrain and visualizes how high ground increases
// effective range (formula in unit.script:6339: bonusrng=(attacker.y-target_y)*2
// for ranged units).
//
// IMPORTANT pattern (per-id immediate Clean+Draw):
//   for each segment: DebugDrawClean(id); DebugDrawLine(id, ...);
// An upfront cleanup pool (separate pre-clean loop) broke visibility -
// the circle only became visible during the RMB-hold overlay pass.
// The hp_bars pattern (per-id clean+draw without pool) works consistently.
// Trade-off: stale entries for deselected units persist in memory.
// shutdown attempts to clean them up.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include "../../shared/c3_plugin.h"

namespace {

const c3::HostApi *g_api = nullptr;

struct Cfg {
    bool  enabled         = false;
    int   segments        = 48;
    int   max_units       = 8;
    float color_r         = 1.0f;
    float color_g         = 1.0f;
    float color_b         = 0.0f;
    float y_lift          = 1.0f;   // lift above terrain in hugging mode
    bool  terrain_hugging = true;   // terrain height + high-ground bonus
    float height_offset   = 1.5f;   // for flat mode (terrain_hugging=false)
};

Cfg g_cfg;
DWORD g_last_ini_check = 0;
bool g_was_active = false;

void read_cfg() {
    g_cfg.enabled         = g_api->config_bool ("range_circles", "enabled",         false);
    g_cfg.segments        = g_api->config_int  ("range_circles", "segments",        48);
    g_cfg.max_units       = g_api->config_int  ("range_circles", "max_units",       8);
    g_cfg.color_r         = g_api->config_float("range_circles", "color_r",         1.0f);
    g_cfg.color_g         = g_api->config_float("range_circles", "color_g",         1.0f);
    g_cfg.color_b         = g_api->config_float("range_circles", "color_b",         0.0f);
    g_cfg.y_lift          = g_api->config_float("range_circles", "y_lift",          1.0f);
    g_cfg.terrain_hugging = g_api->config_bool ("range_circles", "terrain_hugging", true);
    g_cfg.height_offset   = g_api->config_float("range_circles", "height_offset",   1.5f);

    if (g_cfg.segments < 8)   g_cfg.segments = 8;
    if (g_cfg.segments > 256) g_cfg.segments = 256;
    if (g_cfg.max_units < 1)  g_cfg.max_units = 1;
    if (g_cfg.max_units > 64) g_cfg.max_units = 64;
}

void build_apply(char *out, size_t out_size) {
    snprintf(out, out_size,
        "try "
        "var plhnd : Integer = GetPlayerHandleInterfaceIO; "
        "if plhnd = 0 then exit; "
        "var plInd : Integer = GetPlayerIndexByHandle(plhnd); "
        "var selgrhnd : Integer = GetPlayerGrHandleByHandle(plhnd, gc_group_selected); "
        "if (selgrhnd = 0) then exit; "
        "var ucount : Integer = GetGroupCountGameObjectsByHandle(selgrhnd); "
        "if ucount = 0 then exit; "
        "if ucount > %d then ucount := %d; "

        "var uIdx : Integer; "
        "for uIdx := 0 to ucount - 1 do begin "
        "try "
        "  var hnd : Integer = GetGroupGOHandleByGOIndexByHandle(selgrhnd, uIdx); "
        "  if hnd = 0 then continue; "
        "  var pObj : Pointer = _unit_GetTObj(hnd); "
        "  if pObj = nil then continue; "
        "  if TObj(pObj).hp <= 0 then continue; "
        "  var cid : Integer = TObj(pObj).cid; "
        "  var id  : Integer = TObj(pObj).id; "
        "  if (cid < 0) or (cid >= gc_MaxCountryCount) then continue; "
        "  if (id  < 0) or (id  >= gc_country_maxmembers) then continue; "

        // Max weapon range across all weapons w/ damage>0.
        "  var range : Float = 0; "
        "  var w : Integer; "
        "  var wp : Pointer; "
        "  for w := 0 to gc_obj_MaxWeapon - 1 do begin "
        "    wp := gPlayer[plInd].objbase[cid][id].weapon[w]; "
        "    if wp = nil then continue; "
        "    if TObjWeapon(wp).damage <= 0 then continue; "
        "    if TObjWeapon(wp).radiusmax > range then "
        "      range := TObjWeapon(wp).radiusmax; "
        "  end; "
        "  if range <= 0 then continue; "

        "  var cx : Float = GetGameObjectPositionXByHandle(hnd); "
        "  var cy : Float = GetGameObjectPositionYByHandle(hnd); "
        "  var cz : Float = GetGameObjectPositionZByHandle(hnd); "
        "  var isRanged : Boolean = range > 3.5; "  // gc_unit_meleeattackradius
        "  var bHug : Boolean = %s; "  // terrain_hugging

        "  var prevX, prevY, prevZ : Float; "
        "  var i : Integer; "
        "  var ang, dx, dz, ty, bonus, eff : Float; "
        "  var idStr : String; "
        "  for i := 0 to %d do begin "
        "    ang := (i / %d) * 2 * pi; "
        "    eff := range; "
        // High-ground bonus (unit.script:6339, ranged only):
        "    if bHug and isRanged then begin "
        "      dx := cx + range * cos(ang); "
        "      dz := cz + range * sin(ang); "
        "      ty := GetHeightData(round(dx), round(dz)); "
        "      bonus := (cy - ty) * 2; "
        "      eff := range + bonus; "
        "      if eff < 0 then eff := 0; "
        "    end; "
        "    dx := cx + eff * cos(ang); "
        "    dz := cz + eff * sin(ang); "
        "    if bHug then "
        "      ty := GetHeightData(round(dx), round(dz)) + %g "  // y_lift
        "    else "
        "      ty := cy + %g; "  // height_offset (flat mode)
        "    if i > 0 then begin "
        // Per-id immediate Clean+Draw (like hp_bars). ID uses hnd (stable
        // across frames). Deselected unit entries are not cleared in time
        // and persist (acceptable - visually outdated).
        "      idStr := 'rc' + IntToStr(hnd) + '_' + IntToStr(i - 1); "
        "      DebugDrawClean(idStr); "
        "      DebugDrawLine(idStr, prevX, prevY, prevZ, dx, ty, dz, "
        "                    %g, %g, %g); "
        "    end; "
        "    prevX := dx; prevY := ty; prevZ := dz; "
        "  end; "
        "except end; "
        "end; "
        "except end; ",
        // %d %d: max_units cap (selection limit, applied twice for clamp)
        g_cfg.max_units, g_cfg.max_units,
        // %s: bHug literal
        g_cfg.terrain_hugging ? "True" : "False",
        // %d %d: SEG (loop bound + division)
        g_cfg.segments, g_cfg.segments,
        // %g %g: y_lift, height_offset
        g_cfg.y_lift, g_cfg.height_offset,
        // %g %g %g: color R G B
        g_cfg.color_r, g_cfg.color_g, g_cfg.color_b);
}

static const c3::PluginField FIELDS[] = {
    {"enabled", "Enabled",
     "Attack-range circle over selected units. Terrain-hugging by default.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"segments", "Circle segments",
     "Resolution of circle. 48 ≈ smooth, 24 = polygon-y, 96 = silky.",
     c3::FT_INT, false,48,0,nullptr, 0,0,0, 8,256, nullptr,nullptr,nullptr},

    {"max_units", "Max units in selection",
     "Cap on how many selected units get circles. >cap = truncated.",
     c3::FT_INT, false,8,0,nullptr, 0,0,0, 1,64, nullptr,nullptr,nullptr},

    {"color_r", "Color R (0..1)", "",
     c3::FT_FLOAT, false,0,1.0f,nullptr, 0.0f,1.0f,0.05f, 0,0, nullptr,nullptr,nullptr},

    {"color_g", "Color G (0..1)", "",
     c3::FT_FLOAT, false,0,1.0f,nullptr, 0.0f,1.0f,0.05f, 0,0, nullptr,nullptr,nullptr},

    {"color_b", "Color B (0..1)", "",
     c3::FT_FLOAT, false,0,0.0f,nullptr, 0.0f,1.0f,0.05f, 0,0, nullptr,nullptr,nullptr},

    {"terrain_hugging", "Terrain-hugging mode",
     "True (default): per-segment Y from GetHeightData; circle hugs terrain + "
     "ranged units get high-ground range bonus. False: flat circle at "
     "unit.y + height_offset (useful for debugging).",
     c3::FT_BOOL, true,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"y_lift", "Terrain-hugging Y lift",
     "Line height above terrain in hugging mode. 1.0 avoids z-fighting.",
     c3::FT_FLOAT, false,0,1.0f,nullptr, 0.0f,5.0f,0.05f, 0,0, nullptr,nullptr,nullptr},

    {"height_offset", "Flat-mode Y offset",
     "When terrain_hugging=False: Y offset above unit.y.",
     c3::FT_FLOAT, false,0,1.5f,nullptr, 0.0f,5.0f,0.1f, 0,0, nullptr,nullptr,nullptr},
};
static const c3::PluginSchema SCHEMA = {
    1, "range_circles",
    "Attack-range circle over selected unit(s). Per-segment terrain Y + "
    "high-ground bonus (unit.script:6339). Sim-safe.",
    FIELDS, sizeof(FIELDS)/sizeof(FIELDS[0])
};

}  // namespace

static c3::PluginManifest g_manifest = {"range_circles", "0.2.0", 100, 0};

extern "C" {

__declspec(dllexport) const c3::PluginSchema *c3plugin_get_schema(void) {
    return &SCHEMA;
}

__declspec(dllexport) const c3::PluginManifest *c3plugin_manifest(void) {
    return &g_manifest;
}

__declspec(dllexport) void c3plugin_init(const c3::HostApi *api) {
    g_api = api;
    g_api->log("range_circles", "init (v0.2.0)\n");
}

__declspec(dllexport) void c3plugin_tick(void) {
    DWORD now = GetTickCount();
    if (now - g_last_ini_check > 1500 || g_last_ini_check == 0) {
        read_cfg();
        g_last_ini_check = now;
    }
    if (!g_cfg.enabled) {
        if (g_was_active) {
            g_api->log("range_circles", "disabled\n");
            g_was_active = false;
        }
        return;
    }
    int mode = g_api->get_project_mode();
    if (mode != 2) return;

    if (!g_was_active) {
        g_api->log("range_circles", "active (seg=%d max_units=%d hugging=%d)\n",
                   g_cfg.segments, g_cfg.max_units, (int)g_cfg.terrain_hugging);
        g_was_active = true;
    }

    char buf[8192];
    build_apply(buf, sizeof(buf));
    g_api->safe_eval("range_circles", buf);
}

__declspec(dllexport) void c3plugin_shutdown(void) {
    if (g_api) g_api->log("range_circles", "shutdown\n");
}

}  // extern "C"

BOOL APIENTRY DllMain(HMODULE, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) DisableThreadLibraryCalls(nullptr);
    return TRUE;
}
