// game_settings.cpp — host-based plugin: override lobby settings,
// peacetime, FOW, starting resources.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include "../../shared/c3_plugin.h"

namespace {

const c3::HostApi *g_api = nullptr;

int map_yes_no_default(const char *s, int yes_val, int no_val) {
    if (!s || !*s) return -1;
    if (_stricmp(s, "yes") == 0 || _stricmp(s, "with") == 0 ||
        _stricmp(s, "on") == 0  || _stricmp(s, "1") == 0)   return yes_val;
    if (_stricmp(s, "no") == 0  || _stricmp(s, "off") == 0 ||
        _stricmp(s, "0") == 0)                              return no_val;
    if (_stricmp(s, "default") == 0)                        return 0;
    return -1;
}
int map_limit_units(const char *s) {
    if (!s || !*s) return -1;
    int u = atoi(s);
    switch (u) {
        case 500:  return 1;  case 750:  return 2;
        case 1000: return 3;  case 1500: return 4;
        case 2200: return 5;  case 3000: return 6;
        case 5000: return 7;  case 8000: return 8;
        default:   return -1;
    }
}
int map_startingunits(const char *s) {
    if (!s || !*s) return -1;
    struct { const char *name; int val; } map[] = {
        {"default", 0}, {"small_army", 1}, {"armysmall", 1},
        {"medium_army", 2}, {"armymedium", 2}, {"large_army", 3},
        {"armylarge", 3}, {"peasantslot", 4}, {"peasant_slot", 4},
        {"differentnations", 5}, {"different_nations", 5}, {"towers", 6},
        {"cannons", 7}, {"cannonsandhowitzers", 8},
        {"cannons_and_howitzers", 8}, {"barrack18", 9}, {"barrack17", 10},
        {"village", 11}, {"logcabins", 12}, {"log_cabins", 12}, {"union", 13},
    };
    for (auto &m : map) if (_stricmp(s, m.name) == 0) return m.val;
    return -1;
}

struct Cfg {
    bool enabled = false;
    int  starting_resources = 0;
    int  peacetime_min = -1;
    int  fow = -1;
    int  balloon = -1, cannons = -1, century18 = -1;
    int  limit = -1, startingunits = -1;
};

Cfg g_cfg;
Cfg g_applied;
bool g_applied_any = false;
DWORD g_last_ini_check = 0;
bool g_first_match_seen = false;

int read_str_to_enum(const char *section, const char *key,
                      int (*mapper)(const char*)) {
    char buf[64];
    g_api->config_str(section, key, "", buf, sizeof(buf));
    return mapper(buf);
}

void read_cfg() {
    g_cfg.enabled            = g_api->config_bool("game_settings", "enabled",            false);
    g_cfg.starting_resources = g_api->config_int ("game_settings", "starting_resources", 0);
    g_cfg.peacetime_min      = g_api->config_int ("game_settings", "peacetime",          -1);

    char buf[32];
    g_api->config_str("game_settings", "fow", "", buf, sizeof(buf));
    g_cfg.fow = map_yes_no_default(buf, 1, 0);

    g_cfg.limit         = read_str_to_enum("game_settings", "limit",         map_limit_units);
    g_cfg.startingunits = read_str_to_enum("game_settings", "startingunits", map_startingunits);

    g_api->config_str("game_settings", "balloon",   "", buf, sizeof(buf));
    g_cfg.balloon   = map_yes_no_default(buf, 2, 1);
    g_api->config_str("game_settings", "cannons",   "", buf, sizeof(buf));
    g_cfg.cannons   = map_yes_no_default(buf, 2, 1);
    g_api->config_str("game_settings", "century18", "", buf, sizeof(buf));
    g_cfg.century18 = map_yes_no_default(buf, 2, 1);
}

void build_apply(char *out, size_t out_size) {
    size_t off = 0;
    #define APPEND(...) off += (size_t)snprintf(out + off, out_size - off, __VA_ARGS__)
    #define MAYBE(field, val) \
        if ((val) >= 0) APPEND("gMap.settings.additional." field " := %d; ", (val))
    MAYBE("balloon",       g_cfg.balloon);
    MAYBE("cannons",       g_cfg.cannons);
    MAYBE("century18",     g_cfg.century18);
    MAYBE("limit",         g_cfg.limit);
    MAYBE("startingunits", g_cfg.startingunits);
    if (g_cfg.fow == 0) APPEND("SetFOWEnable(false); ");
    if (g_cfg.fow == 1) APPEND("SetFOWEnable(true); ");
    if (g_cfg.peacetime_min == 0) {
        APPEND("gbool_peacemode := false; gfloat_peacetime := 0; ");
    } else if (g_cfg.peacetime_min > 0) {
        APPEND("gfloat_peacetime := %d; gbool_peacemode := true; ", g_cfg.peacetime_min);
    }
    if (g_cfg.starting_resources > 0) {
        APPEND(
            "var i, j: Integer; "
            "for i := 0 to gc_MaxPlayerCount-1 do "
            "  for j := 0 to gc_ResCount-1 do begin "
            "    gPlayer[i].setres[j] := not %d; "
            "    gPlayer[i].res[j]    := not %d; "
            "    gPlayer[i].lanres[j] := not %d; "
            "  end; ",
            g_cfg.starting_resources, g_cfg.starting_resources,
            g_cfg.starting_resources);
    }
    #undef MAYBE
    #undef APPEND
}

void build_revert(char *out, size_t out_size) {
    size_t off = 0;
    #define APPEND(...) off += (size_t)snprintf(out + off, out_size - off, __VA_ARGS__)
    if (g_applied.peacetime_min >= 0) APPEND("gbool_peacemode := false; gfloat_peacetime := 0; ");
    if (g_applied.fow >= 0)           APPEND("SetFOWEnable(true); ");
    #define REV(field, val) \
        if ((val) >= 0) APPEND("gMap.settings.additional." field " := 0; ")
    REV("balloon",       g_applied.balloon);
    REV("cannons",       g_applied.cannons);
    REV("century18",     g_applied.century18);
    REV("limit",         g_applied.limit);
    REV("startingunits", g_applied.startingunits);
    #undef REV
    #undef APPEND
}

}  // namespace

extern "C" {

__declspec(dllexport) const c3::PluginManifest *c3plugin_manifest(void) {
    static const c3::PluginManifest m = {
        "game_settings", "1.0.0", 1500, 0
    };
    return &m;
}

__declspec(dllexport) void c3plugin_init(const c3::HostApi *api) {
    g_api = api;
    g_api->log("game_settings", "init\n");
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
            g_api->log("game_settings", "match ended, reset\n");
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
        char rev[2048]; rev[0] = '\0';
        build_revert(rev, sizeof(rev));
        if (rev[0]) {
            g_api->log("game_settings", "reverting\n");
            g_api->safe_eval("game_settings", rev);
        }
        g_applied_any = false;
    }

    if (want_enabled) {
        char ap[4096]; ap[0] = '\0';
        build_apply(ap, sizeof(ap));
        if (ap[0]) {
            g_api->log("game_settings", "applying\n");
            g_api->safe_eval("game_settings", ap);
        }
        g_applied = g_cfg;
        g_applied_any = true;
    }
}

__declspec(dllexport) void c3plugin_shutdown(void) {
    g_api->log("game_settings", "shutdown\n");
}

}  // extern "C"

BOOL APIENTRY DllMain(HMODULE, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) DisableThreadLibraryCalls(nullptr);
    return TRUE;
}
