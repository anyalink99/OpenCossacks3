// unit_groups.cpp - host-based plugin: count/DPS/HP labels above unit groups.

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
    // (intrinsic engine bug). Pass `world_pos*(1-drift_*)` to undo.
    // 0.035 = empirically dialed-in value that kills 95% of the drift.
    float drift_x       = 0.035f;
    float drift_z       = 0.0f;
    float text_scale    = 0.03f;
    int   min_group     = 2;
    int   text_align    = 2;      // 2=right edge at anchor
    int   text_layout   = 1;      // 1=center vertically on anchor
    bool  shadow_enabled  = true;
    float shadow_offset_x = 0.03f;
    float shadow_offset_y = -0.06f;
    float shadow_offset_z = -0.06f;
    float shadow_r = 0.0f, shadow_g = 0.0f, shadow_b = 0.0f, shadow_a = 1.0f;
};

Cfg g_cfg;
DWORD g_last_ini_check = 0;
bool g_was_active = false;
DWORD g_active_since_ms = 0;

// See findings/systems/frustum_cull_math.md - frustum-cull crash on the
// first tick after mode==2. Workaround: settle delay.
static const DWORD SETTLE_MS = 2500;

void read_cfg() {
    g_cfg.enabled       = g_api->config_bool ("unit_groups", "enabled",       false);
    g_cfg.offset_x      = g_api->config_float("unit_groups", "offset_x",      0.0f);
    g_cfg.height_offset = g_api->config_float("unit_groups", "height_offset", 2.0f);
    g_cfg.offset_z      = g_api->config_float("unit_groups", "offset_z",      0.0f);
    g_cfg.drift_x       = g_api->config_float("unit_groups", "drift_x",       0.035f);
    g_cfg.drift_z       = g_api->config_float("unit_groups", "drift_z",       0.0f);
    g_cfg.text_scale    = g_api->config_float("unit_groups", "text_scale",    0.03f);
    g_cfg.min_group     = g_api->config_int  ("unit_groups", "min_group",     2);
    g_cfg.text_align    = g_api->config_int  ("unit_groups", "text_align",    2);
    g_cfg.text_layout   = g_api->config_int  ("unit_groups", "text_layout",   1);
    g_cfg.shadow_enabled  = g_api->config_bool ("unit_groups", "shadow_enabled",  true);
    g_cfg.shadow_offset_x = g_api->config_float("unit_groups", "shadow_offset_x", 0.03f);
    g_cfg.shadow_offset_y = g_api->config_float("unit_groups", "shadow_offset_y", -0.06f);
    g_cfg.shadow_offset_z = g_api->config_float("unit_groups", "shadow_offset_z", -0.06f);
    g_cfg.shadow_r = g_api->config_float("unit_groups", "shadow_r", 0.0f);
    g_cfg.shadow_g = g_api->config_float("unit_groups", "shadow_g", 0.0f);
    g_cfg.shadow_b = g_api->config_float("unit_groups", "shadow_b", 0.0f);
    g_cfg.shadow_a = g_api->config_float("unit_groups", "shadow_a", 1.0f);
}

void build_apply(char *out, size_t out_size) {
    char shadow_call[512] = "";
    if (g_cfg.shadow_enabled) {
        // Per-id clean+write: prevents accumulation WITHOUT calling
        // DebugTextClean(''), which would erase entries of other plugins
        // (resource_chunks, etc.). See modding_lessons "flicker fix".
        snprintf(shadow_call, sizeof(shadow_call),
            "      DebugTextClean('us'+IntToStr(key)); "
            "      DebugTextWrite('us'+IntToStr(key), 'sans14', txt, "
            "                     cx+%g, cy+%g, cz+%g, "
            "                     %g, %g, %g, %g, %g, %d, %d); ",
            g_cfg.shadow_offset_x, g_cfg.shadow_offset_y, g_cfg.shadow_offset_z,
            g_cfg.text_scale,
            g_cfg.shadow_r, g_cfg.shadow_g, g_cfg.shadow_b, g_cfg.shadow_a,
            g_cfg.text_align, g_cfg.text_layout);
    }

    snprintf(out, out_size,
        // NB: Do NOT call DebugTextClean('') - that would wipe entries of
        // neighboring text plugins. Per-entry: DebugTextClean(id);
        // DebugTextWrite(id, ...). Each plugin owns its prefix (ug/us),
        // clearing only its own IDs without touching others.
        // Trade-off: stale entries from destroyed objects persist until
        // restart. GUI Actions tab has "Force flush" (TODO).
        "gIntegerList.Clear; "
        "gIntegerList.Clear; "
        "const KEY_PLAYER_MULT = 100000; "
        "const KEY_CID_MULT = 1024; "
        "var plInd, i, count, hnd, key, cid, id: Integer; "
        "var pObj: Pointer; "

        "for plInd := 0 to gc_MaxPlayerCount-1 do begin "
        "  var plh: Integer = GetPlayerHandleByIndex(plInd); "
        "  if plh = 0 then continue; "
        "  count := GetPlayerGameObjectsCountByHandle(plh); "
        "  for i := 0 to count-1 do begin "
        "  try "
        "    hnd := GetGameObjectHandleByIndex(i, plh); "
        "    if hnd = 0 then continue; "
        "    if not GetGameObjectPlayableObjectByHandle(hnd) then continue; "
        "    if not GetGameObjectVisibleByHandle(hnd) then continue; "
        "    pObj := _unit_GetTObj(hnd); "
        "    if pObj = nil then continue; "
        "    if TObj(pObj).hp <= 0 then continue; "
        "    cid := TObj(pObj).cid; "
        "    id := TObj(pObj).id; "
        "    if (cid < 0) or (cid >= gc_MaxCountryCount) then continue; "
        "    if (id < 0) or (id >= gc_country_maxmembers) then continue; "
        "    if gObjProp[cid][id].bbuilding then continue; "
        "    key := plInd * KEY_PLAYER_MULT + cid * KEY_CID_MULT + id; "
        "    if gIntegerList.IndexOf(key) >= 0 then continue; "
        "    gIntegerList.Add(key); "
        "    var n: Integer = 0; "
        "    var sumX, sumY, sumZ: Float; "
        "    var sumHp: Integer = 0; "
        "    var i2, h2: Integer; "
        "    var pObj2: Pointer; "
        "    for i2 := 0 to count-1 do begin "
        "      h2 := GetGameObjectHandleByIndex(i2, plh); "
        "      if h2 = 0 then continue; "
        "      if not GetGameObjectPlayableObjectByHandle(h2) then continue; "
        "      if not GetGameObjectVisibleByHandle(h2) then continue; "
        "      pObj2 := _unit_GetTObj(h2); "
        "      if pObj2 = nil then continue; "
        "      if TObj(pObj2).hp <= 0 then continue; "
        "      if (TObj(pObj2).cid <> cid) or (TObj(pObj2).id <> id) then continue; "
        "      n := n + 1; "
        "      sumX := sumX + GetGameObjectPositionXByHandle(h2); "
        "      sumY := sumY + GetGameObjectPositionYByHandle(h2); "
        "      sumZ := sumZ + GetGameObjectPositionZByHandle(h2); "
        "      sumHp := sumHp + TObj(pObj2).hp; "
        "    end; "
        "    if n >= %d then begin "
        "      var cx: Float = (sumX / n) * (1 - %g) + %g; "
        "      var cy: Float = sumY / n + %g; "
        "      var cz: Float = (sumZ / n) * (1 - %g) + %g; "
        "      var avghp: Integer = sumHp div n; "
        "      var maxhp: Integer = gPlayer[plInd].objbase[cid][id].maxhp; "
        "      const DEFAULT_MELEE_PAUSE = 1.5; "
        "      var perUnitDps: Float = 0; "
        "      var w: Integer; "
        "      var wp: Pointer; "
        "      for w := 0 to gc_obj_MaxWeapon-1 do begin "
        "        wp := gPlayer[plInd].objbase[cid][id].weapon[w]; "
        "        if wp = nil then continue; "
        "        if TObjWeapon(wp).damage <= 0 then continue; "
        "        if TObjWeapon(wp).pause <= 0 then continue; "
        "        perUnitDps := TObjWeapon(wp).damage / TObjWeapon(wp).pause; "
        "        break; "
        "      end; "
        "      if perUnitDps = 0 then begin "
        "        wp := gPlayer[plInd].objbase[cid][id].weapon[0]; "
        // NB: nested ifs, NOT combined `(wp<>nil) and
        // (TObjWeapon(wp).damage > 0)` - DWS uses full boolean evaluation by
        // default, so the second check would deref .damage on nil wp -> AV.
        "        if wp <> nil then "
        "          if TObjWeapon(wp).damage > 0 then "
        "            perUnitDps := TObjWeapon(wp).damage / DEFAULT_MELEE_PAUSE; "
        "      end; "
        "      var totalDps: Integer = round(perUnitDps * n); "
        "      var txt: String = IntToStr(n) + ' | DPS ' + IntToStr(totalDps) "
        "                      + ' | HP ' + IntToStr(avghp) + '/' + IntToStr(maxhp); "
        "      var colorIdx: Integer = gMap.players[plInd].color; "
        "      var pr, pg, pb: Float; "
        "      if (colorIdx >= 0) and (colorIdx < gc_MaxColorCount) then begin "
        "        pr := gKeyColor[colorIdx][0]; "
        "        pg := gKeyColor[colorIdx][1]; "
        "        pb := gKeyColor[colorIdx][2]; "
        "      end else begin pr := 1; pg := 1; pb := 1; end; "
        "      DebugTextClean('ug'+IntToStr(key)); "
        "      DebugTextWrite('ug'+IntToStr(key), 'sans14', txt, "
        "                     cx, cy, cz, %g, pr, pg, pb, 1.0, %d, %d); "
        "%s"
        "    end; "
        "  except end; "
        "  end; "
        "end; ",
        g_cfg.min_group,
        g_cfg.drift_x, g_cfg.offset_x, g_cfg.height_offset, g_cfg.drift_z, g_cfg.offset_z,
        g_cfg.text_scale, g_cfg.text_align, g_cfg.text_layout,
        shadow_call);
}

// ── Schema ──────────────────────────────────────────────────────────
static const int   UG_ALIGN_VALUES[] = { 0, 1, 2 };
static const char *UG_ALIGN_LABELS[] = { "0 - left/top", "1 - center", "2 - right/bottom", nullptr };

static const c3::PluginField FIELDS[] = {
    {"enabled", "Enabled",
     "Over groups of same-type units, show count / DPS / HP.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"offset_x", "Text offset X (world)",
     "Horizontal offset of text from group anchor. 0 = no shift.",
     c3::FT_FLOAT, false,0,0.0f,nullptr, -5.0f,5.0f,0.1f, 0,0, nullptr,nullptr,nullptr},

    {"height_offset", "Text offset Y (world; above group)",
     "Vertical offset above group center. Legacy name kept for backward compat.",
     c3::FT_FLOAT, false,0,2.0f,nullptr, -5.0f,5.0f,0.1f, 0,0, nullptr,nullptr,nullptr},

    {"offset_z", "Text offset Z (world)",
     "Depth offset of text from group anchor. 0 = no shift.",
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
     c3::FT_FLOAT, false,0,0.03f,nullptr, 0.005f,0.1f,0.005f, 0,0, nullptr,nullptr,nullptr},

    {"update_ms", "Update interval (ms)", "Plugin floors at 100ms.",
     c3::FT_INT, false,250,0,nullptr, 0,0,0, 100,5000, nullptr,nullptr,nullptr},

    {"min_group", "Min group size", "Don't show for groups smaller than this.",
     c3::FT_INT, false,2,0,nullptr, 0,0,0, 1,20, nullptr,nullptr,nullptr},

    {"text_align", "Horizontal alignment", "",
     c3::FT_INT_ENUM, false,2,0,nullptr, 0,0,0, 0,0,
     UG_ALIGN_LABELS, UG_ALIGN_VALUES, nullptr},

    {"text_layout", "Vertical alignment", "",
     c3::FT_INT_ENUM, false,1,0,nullptr, 0,0,0, 0,0,
     UG_ALIGN_LABELS, UG_ALIGN_VALUES, nullptr},

    {"shadow_enabled", "Shadow for readability",
     "Disable if shadow ends up rendered on top of text.",
     c3::FT_BOOL, true,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"shadow_offset_x", "Shadow offset X (world)", "",
     c3::FT_FLOAT, false,0,0.03f,nullptr, -0.5f,0.5f,0.01f, 0,0, nullptr,nullptr,nullptr},

    {"shadow_offset_y", "Shadow offset Y (world)", "",
     c3::FT_FLOAT, false,0,-0.06f,nullptr, -0.5f,0.5f,0.01f, 0,0, nullptr,nullptr,nullptr},

    {"shadow_offset_z", "Shadow offset Z (world)", "",
     c3::FT_FLOAT, false,0,-0.06f,nullptr, -0.5f,0.5f,0.01f, 0,0, nullptr,nullptr,nullptr},
};
static const c3::PluginSchema SCHEMA = {
    1, "unit_groups",
    "Over groups of same-type visible units (your team), shows count / total DPS / avg HP.",
    FIELDS, sizeof(FIELDS)/sizeof(FIELDS[0])
};

}  // namespace

// Mutable manifest - interval_ms is updated from INI update_ms in tick().
static c3::PluginManifest g_manifest = {"unit_groups", "1.0.0", 250, 1};

extern "C" {

__declspec(dllexport) const c3::PluginSchema *c3plugin_get_schema(void) {
    return &SCHEMA;
}

__declspec(dllexport) const c3::PluginManifest *c3plugin_manifest(void) {
    return &g_manifest;
}

__declspec(dllexport) void c3plugin_init(const c3::HostApi *api) {
    g_api = api;
    g_api->log("unit_groups", "init\n");
}

__declspec(dllexport) void c3plugin_tick(void) {
    DWORD now = GetTickCount();
    if (now - g_last_ini_check > 1500 || g_last_ini_check == 0) {
        read_cfg();
        int ums = g_api->config_int("unit_groups", "update_ms", 250);
        if (ums < 100)  ums = 100;
        if (ums > 5000) ums = 5000;
        g_manifest.interval_ms = ums;
        g_last_ini_check = now;
    }
    int mode = g_api->get_project_mode();
    bool in_world = (mode == 1) || (mode == 2);
    bool active = in_world && g_cfg.enabled;

    if (active != g_was_active) {
        g_api->log("unit_groups", "state: %s (mode=%d)\n",
                   active ? "ACTIVE" : "INACTIVE", mode);
        if (active) g_active_since_ms = now;
        if (!active) {
            g_api->safe_eval("unit_groups", "DebugTextClean('');");
        }
        g_was_active = active;
    }
    if (active && (now - g_active_since_ms) < SETTLE_MS) {
        return;  // settle delay - see SETTLE_MS comment
    }
    if (active) {
        char buf[8192];
        build_apply(buf, sizeof(buf));
        g_api->safe_eval("unit_groups", buf);
    }
}

__declspec(dllexport) void c3plugin_shutdown(void) {
    g_api->log("unit_groups", "shutdown\n");
}

}  // extern "C"

BOOL APIENTRY DllMain(HMODULE, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) DisableThreadLibraryCalls(nullptr);
    return TRUE;
}
