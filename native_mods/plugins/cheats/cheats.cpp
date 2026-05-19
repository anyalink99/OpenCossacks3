// cheats.cpp — разблокирует gProfile.bCheat* флаги.
// Host-based plugin: экспортирует c3plugin_* функции, host вызывает.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include "../../shared/c3_plugin.h"

namespace {

const c3::HostApi *g_api = nullptr;

struct Cfg {
    bool enabled            = false;
    bool switch_player      = false;
    bool peace_mode         = false;
    bool no_fog_of_war      = false;
    bool no_speed_limit     = false;
    bool place_units        = false;
    bool copy_paste         = false;
    bool move_units         = false;
    bool show_all_missions  = false;
};

Cfg g_cfg;
Cfg g_applied;
bool g_applied_any = false;
DWORD g_last_ini_check = 0;
bool g_first_match_seen = false;

void read_cfg() {
    g_cfg.enabled           = g_api->config_bool("cheats", "enabled",           false);
    g_cfg.switch_player     = g_api->config_bool("cheats", "switch_player",     false);
    g_cfg.peace_mode        = g_api->config_bool("cheats", "peace_mode",        false);
    g_cfg.no_fog_of_war     = g_api->config_bool("cheats", "no_fog_of_war",     false);
    g_cfg.no_speed_limit    = g_api->config_bool("cheats", "no_speed_limit",    false);
    g_cfg.place_units       = g_api->config_bool("cheats", "place_units",       false);
    g_cfg.copy_paste        = g_api->config_bool("cheats", "copy_paste",        false);
    g_cfg.move_units        = g_api->config_bool("cheats", "move_units",        false);
    g_cfg.show_all_missions = g_api->config_bool("cheats", "show_all_missions", false);
}

void build_script(char *out, size_t out_size, const Cfg &c) {
    size_t off = 0;
    #define APPEND(...) off += (size_t)snprintf(out + off, out_size - off, __VA_ARGS__)
    #define SET(field, val, b) APPEND("gProfile." field " := %s; ", (val) ? "true" : "false")
    SET("bCheatSwitchPlayer",    c.switch_player,     true);
    SET("bCheatPeaceMode",       c.peace_mode,        true);
    SET("bCheatNoFogOfWar",      c.no_fog_of_war,     true);
    SET("bCheatNoSpeedLimit",    c.no_speed_limit,    true);
    SET("bCheatPlaceUnits",      c.place_units,       true);
    SET("bCheatCopyPaste",       c.copy_paste,        true);
    SET("bCheatMoveUnits",       c.move_units,        true);
    SET("bCheatShowAllMissions", c.show_all_missions, true);
    #undef SET
    #undef APPEND
}

// ── Schema for INI auto-population + GUI ────────────────────────────
static const c3::PluginField FIELDS[] = {
    {"enabled", "Enabled", "Apply selected cheat flags when in match.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"switch_player", "Switch player  (Alt+1..8)",
     "Take control of an AFK / left ally. Most-requested community cheat.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"peace_mode", "Peace mode  (Ctrl+W)",
     "Toggle whether units fire weapons.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"no_fog_of_war", "No fog of war",
     "Cheat mechanism, separate from game_settings.fow.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"place_units", "Place units  (P)",
     "Editor-style unit placement panel (any nation).",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"no_speed_limit", "No speed limit",
     "Editor-only. Can break MP sync.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"copy_paste", "Copy / paste",
     "Editor-only.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"move_units", "Move units (force)",
     "Editor-only.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"show_all_missions", "Show all missions",
     "Campaign / single-player.",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},
};
static const c3::PluginSchema SCHEMA = {
    1, "cheats",
    "Unlocks built-in gProfile.bCheat* flags (not exposed in stock UI).",
    FIELDS, sizeof(FIELDS)/sizeof(FIELDS[0])
};

}  // anonymous namespace

extern "C" {

__declspec(dllexport) const c3::PluginSchema *c3plugin_get_schema(void) {
    return &SCHEMA;
}

__declspec(dllexport) const c3::PluginManifest *c3plugin_manifest(void) {
    static const c3::PluginManifest m = {
        /* name        */ "cheats",
        /* version     */ "1.0.0",
        /* interval_ms */ 1500,
        /* run_in_menu */ 0,
    };
    return &m;
}

__declspec(dllexport) void c3plugin_init(const c3::HostApi *api) {
    g_api = api;
    g_api->log("cheats", "init\n");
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
            g_api->log("cheats", "match ended, reset\n");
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

    // Revert old (set all flags false)
    if (g_applied_any) {
        char rev[512];
        snprintf(rev, sizeof(rev),
            "gProfile.bCheatSwitchPlayer := false; "
            "gProfile.bCheatPeaceMode := false; "
            "gProfile.bCheatNoFogOfWar := false; "
            "gProfile.bCheatNoSpeedLimit := false; "
            "gProfile.bCheatPlaceUnits := false; "
            "gProfile.bCheatCopyPaste := false; "
            "gProfile.bCheatMoveUnits := false; "
            "gProfile.bCheatShowAllMissions := false; ");
        g_api->log("cheats", "reverting\n");
        g_api->safe_eval("cheats", rev);
        g_applied_any = false;
    }

    if (want_enabled) {
        char ap[1024];
        build_script(ap, sizeof(ap), g_cfg);
        g_api->log("cheats", "applying\n");
        g_api->safe_eval("cheats", ap);
        g_applied = g_cfg;
        g_applied_any = true;
    }
}

__declspec(dllexport) void c3plugin_shutdown(void) {
    g_api->log("cheats", "shutdown\n");
}

}  // extern "C"

// Минимальный DllMain — /MT requires entry point even если ничего не делаем.
BOOL APIENTRY DllMain(HMODULE, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(nullptr);
    }
    return TRUE;
}
