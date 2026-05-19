// balance_tweaks.cpp — host-based plugin: глобальные multipliers
// для unit/building статов через DWS Eval.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "../../shared/c3_plugin.h"

namespace {

const c3::HostApi *g_api = nullptr;

struct Cfg {
    bool  enabled       = false;
    float buildtime     = 1.0f;
    float hp            = 1.0f;
    float damage        = 1.0f;
    float attack_speed  = 1.0f;
    float vision        = 1.0f;
    float cost          = 1.0f;
};

Cfg g_cfg;
Cfg g_applied;
bool g_applied_any = false;
DWORD g_last_ini_check = 0;
bool g_first_match_seen = false;

void read_cfg() {
    g_cfg.enabled      = g_api->config_bool ("balance_tweaks", "enabled",      false);
    g_cfg.buildtime    = g_api->config_float("balance_tweaks", "buildtime",    1.0f);
    g_cfg.hp           = g_api->config_float("balance_tweaks", "hp",           1.0f);
    g_cfg.damage       = g_api->config_float("balance_tweaks", "damage",       1.0f);
    g_cfg.attack_speed = g_api->config_float("balance_tweaks", "attack_speed", 1.0f);
    g_cfg.vision       = g_api->config_float("balance_tweaks", "vision",       1.0f);
    g_cfg.cost         = g_api->config_float("balance_tweaks", "cost",         1.0f);
}

void build_script_with_factors(char *out, size_t out_size,
                                float vision_f, float buildtime_f,
                                float hp_f, float damage_f,
                                float atkspd_f, float cost_f) {
    size_t off = 0;
    #define APPEND(...) off += (size_t)snprintf(out + off, out_size - off, __VA_ARGS__)
    APPEND("var i, j, k, w, r: Integer; ");

    if (vision_f != 1.0f) {
        APPEND("for j := 0 to gc_MaxCountryCount-1 do "
               "  for k := 0 to gc_country_maxmembers-1 do "
               "    gObjProp[j][k].vision := "
               "      round(gObjProp[j][k].vision * %g); ",
               vision_f);
    }
    bool any_perplayer = (buildtime_f != 1.0f) || (hp_f != 1.0f)
                       || (damage_f != 1.0f) || (atkspd_f != 1.0f)
                       || (cost_f != 1.0f);
    if (any_perplayer) {
        APPEND("for i := 0 to gc_MaxPlayerCount-1 do "
               "  for j := 0 to gc_MaxCountryCount-1 do "
               "    for k := 0 to gc_country_maxmembers-1 do begin "
               "      try ");
        if (buildtime_f != 1.0f)
            APPEND("      gPlayer[i].objbase[j][k].buildtime := "
                   "        gPlayer[i].objbase[j][k].buildtime * %g; ", buildtime_f);
        if (hp_f != 1.0f)
            APPEND("      gPlayer[i].objbase[j][k].maxhp := "
                   "        round(gPlayer[i].objbase[j][k].maxhp * %g); ", hp_f);
        if (damage_f != 1.0f)
            APPEND("      for w := 0 to gc_obj_MaxWeapon-1 do "
                   "        if gPlayer[i].objbase[j][k].weapon[w] <> nil then "
                   "          gPlayer[i].objbase[j][k].weapon[w].damage := "
                   "            round(gPlayer[i].objbase[j][k].weapon[w].damage * %g); ",
                   damage_f);
        if (atkspd_f != 1.0f)
            APPEND("      for w := 0 to gc_obj_MaxWeapon-1 do "
                   "        if gPlayer[i].objbase[j][k].weapon[w] <> nil then "
                   "          gPlayer[i].objbase[j][k].weapon[w].pause := "
                   "            gPlayer[i].objbase[j][k].weapon[w].pause / %g; ",
                   atkspd_f);
        if (cost_f != 1.0f)
            APPEND("      for r := 0 to gc_ResCount-1 do "
                   "        gPlayer[i].objbase[j][k].price[r] := "
                   "          round(gPlayer[i].objbase[j][k].price[r] * %g); ",
                   cost_f);
        APPEND("      except end; "
               "    end; ");
    }
    #undef APPEND
}

void build_apply(char *out, size_t out_size) {
    build_script_with_factors(out, out_size,
        g_cfg.vision, g_cfg.buildtime, g_cfg.hp,
        g_cfg.damage, g_cfg.attack_speed, g_cfg.cost);
}

void build_revert(char *out, size_t out_size) {
    auto inv = [](float x) { return (x == 0.0f) ? 1.0f : 1.0f / x; };
    build_script_with_factors(out, out_size,
        inv(g_applied.vision), inv(g_applied.buildtime), inv(g_applied.hp),
        inv(g_applied.damage), inv(g_applied.attack_speed), inv(g_applied.cost));
}

// ── Schema ──────────────────────────────────────────────────────────
static const c3::PluginField FIELDS[] = {
    {"enabled", "Enabled",
     "Apply multipliers when match starts.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"buildtime", "Build / production time",
     "Multiplier. 0.5 = 2x faster. 1.0 = no-op.",
     c3::FT_FLOAT, false,0,1.0f,nullptr, 0.1f,5.0f,0.05f, 0,0, nullptr,nullptr,nullptr},

    {"hp", "Max HP",
     "Max HP multiplier for all units and buildings.",
     c3::FT_FLOAT, false,0,1.0f,nullptr, 0.1f,10.0f,0.1f, 0,0, nullptr,nullptr,nullptr},

    {"damage", "Weapon damage",
     "Base damage multiplier for all weapon types.",
     c3::FT_FLOAT, false,0,1.0f,nullptr, 0.1f,10.0f,0.1f, 0,0, nullptr,nullptr,nullptr},

    {"attack_speed", "Attack speed",
     "> 1.0 = attack more often (divides weapon pause).",
     c3::FT_FLOAT, false,0,1.0f,nullptr, 0.1f,5.0f,0.05f, 0,0, nullptr,nullptr,nullptr},

    {"vision", "Vision radius",
     "Vision multiplier for units and buildings (including towers).",
     c3::FT_FLOAT, false,0,1.0f,nullptr, 0.1f,5.0f,0.1f, 0,0, nullptr,nullptr,nullptr},

    {"cost", "Cost",
     "Multiplier for unit/building cost across all resources.",
     c3::FT_FLOAT, false,0,1.0f,nullptr, 0.1f,5.0f,0.05f, 0,0, nullptr,nullptr,nullptr},
};
static const c3::PluginSchema SCHEMA = {
    1, "balance_tweaks",
    "Global multipliers for unit/building stats. Applied at match start.",
    FIELDS, sizeof(FIELDS)/sizeof(FIELDS[0])
};

}  // namespace

extern "C" {

__declspec(dllexport) const c3::PluginSchema *c3plugin_get_schema(void) {
    return &SCHEMA;
}

__declspec(dllexport) const c3::PluginManifest *c3plugin_manifest(void) {
    static const c3::PluginManifest m = {"balance_tweaks", "1.0.0", 1500, 0};
    return &m;
}

__declspec(dllexport) void c3plugin_init(const c3::HostApi *api) {
    g_api = api;
    g_api->log("balance_tweaks", "init\n");
}

__declspec(dllexport) void c3plugin_tick(void) {
    DWORD now = GetTickCount();
    if (now - g_last_ini_check > 1500 || g_last_ini_check == 0) {
        read_cfg();
        g_last_ini_check = now;
    }
    int mode = g_api->get_project_mode();
    bool in_match = (mode == 2);
    if (!in_match) {
        if (g_applied_any || g_first_match_seen) {
            g_api->log("balance_tweaks", "match ended, reset\n");
            g_applied_any = false;
            g_first_match_seen = false;
            g_applied = {};
        }
        return;
    }
    g_first_match_seen = true;

    bool want_enabled = g_cfg.enabled;
    bool config_changed = memcmp(&g_cfg, &g_applied, sizeof(Cfg)) != 0;
    if (!config_changed && g_applied_any == want_enabled) return;

    if (g_applied_any) {
        char rev[8192]; rev[0] = '\0';
        build_revert(rev, sizeof(rev));
        if (rev[0]) {
            g_api->log("balance_tweaks", "reverting\n");
            g_api->safe_eval("balance_tweaks", rev);
        }
        g_applied_any = false;
    }

    if (want_enabled) {
        char ap[8192]; ap[0] = '\0';
        build_apply(ap, sizeof(ap));
        if (ap[0]) {
            g_api->log("balance_tweaks", "applying\n");
            g_api->safe_eval("balance_tweaks", ap);
        }
        g_applied = g_cfg;
        g_applied_any = true;
    }
}

__declspec(dllexport) void c3plugin_shutdown(void) {
    g_api->log("balance_tweaks", "shutdown\n");
}

}  // extern "C"

BOOL APIENTRY DllMain(HMODULE, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) DisableThreadLibraryCalls(nullptr);
    return TRUE;
}
