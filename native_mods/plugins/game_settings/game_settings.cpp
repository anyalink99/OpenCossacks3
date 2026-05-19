// game_settings.cpp — override игровых настроек через DWS Eval.
// Runtime toggle через INI polling.
//
// Revert поведение (best-effort, не всё restoreable мид-матча):
// - peacetime → 0 (выключить peacemode)
// - fow → re-enable (default state)
// - starting_resources → нельзя revert (нельзя «забрать» ресурсы)
// - balloon/cannons/century18/limit/startingunits → нельзя revert
//   (читались engine'ом при match init, мутируем enum-поле но эффект
//   уже применён к live матчу). Если включить заново → новые значения
//   повлияют на следующее match-init (когда повторно стартует матч).

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <process.h>
#include "../../shared/c3_addrs.h"
#include "../../shared/c3_eval.h"
#include "../../shared/c3_log.h"
#include "../../shared/c3_log_bridge.h"
#include "../../shared/c3_config.h"
#include "../../shared/c3_version.h"
#include "../../shared/c3_toggle.h"

// ── Enum mappers ────────────────────────────────────────────────────
static int map_yes_no_default(const char *s, int yes_val, int no_val) {
    if (!s || !*s) return -1;
    if (_stricmp(s, "yes") == 0 || _stricmp(s, "with") == 0 ||
        _stricmp(s, "on") == 0  || _stricmp(s, "1") == 0)   return yes_val;
    if (_stricmp(s, "no") == 0  || _stricmp(s, "off") == 0 ||
        _stricmp(s, "0") == 0)                              return no_val;
    if (_stricmp(s, "default") == 0)                        return 0;
    return -1;
}
static int map_limit_units(const char *s) {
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
static int map_startingunits(const char *s) {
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

// ── Config ──────────────────────────────────────────────────────────
struct Cfg {
    bool enabled = false;
    int  starting_resources = 0;
    int  peacetime_min = -1;
    int  fow = -1;
    int  balloon = -1, cannons = -1, century18 = -1;
    int  limit = -1, startingunits = -1;
};

static Cfg     g_cfg;
static HMODULE g_self;

static int read_str_to_enum(const char *section, const char *key,
                             int (*mapper)(const char*), const char *ini) {
    char buf[64];
    c3::config_str(section, key, "", buf, sizeof(buf), ini);
    return mapper(buf);
}

static void read_cfg(HMODULE self) {
    char ini[MAX_PATH];
    bool found = c3::config_path_near_exe(ini, sizeof(ini))
              || c3::config_path_near_dll(self, ini, sizeof(ini));
    if (!found) { g_cfg = {}; return; }

    g_cfg.enabled            = c3::config_bool("game_settings", "enabled",            false, ini);
    g_cfg.starting_resources = c3::config_int ("game_settings", "starting_resources", 0,     ini);
    g_cfg.peacetime_min      = c3::config_int ("game_settings", "peacetime",          -1,    ini);

    char buf[32];
    c3::config_str("game_settings", "fow", "", buf, sizeof(buf), ini);
    g_cfg.fow = map_yes_no_default(buf, 1, 0);

    g_cfg.limit         = read_str_to_enum("game_settings", "limit",         map_limit_units,   ini);
    g_cfg.startingunits = read_str_to_enum("game_settings", "startingunits", map_startingunits, ini);

    c3::config_str("game_settings", "balloon",   "", buf, sizeof(buf), ini);
    g_cfg.balloon   = map_yes_no_default(buf, 2, 1);
    c3::config_str("game_settings", "cannons",   "", buf, sizeof(buf), ini);
    g_cfg.cannons   = map_yes_no_default(buf, 2, 1);
    c3::config_str("game_settings", "century18", "", buf, sizeof(buf), ini);
    g_cfg.century18 = map_yes_no_default(buf, 2, 1);
}

static void build_apply(char *out, size_t out_size) {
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
        APPEND("gfloat_peacetime := %d; gbool_peacemode := true; ",
               g_cfg.peacetime_min);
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

static void build_revert(char *out, size_t out_size) {
    size_t off = 0;
    #define APPEND(...) off += (size_t)snprintf(out + off, out_size - off, __VA_ARGS__)

    // Peacetime: безусловно выключить если был выставлен.
    if (g_cfg.peacetime_min >= 0) {
        APPEND("gbool_peacemode := false; gfloat_peacetime := 0; ");
    }
    // FOW: вернуть в дефолт (включён).
    if (g_cfg.fow >= 0) {
        APPEND("SetFOWEnable(true); ");
    }
    // Lobby enums (balloon/cannons/century18/limit/startingunits) —
    // вернуть в «default» (enum=0). Engine может не пересчитать
    // в active match, но для следующего match-init это сработает.
    #define REV(field, val) \
        if ((val) >= 0) APPEND("gMap.settings.additional." field " := 0; ")
    REV("balloon",       g_cfg.balloon);
    REV("cannons",       g_cfg.cannons);
    REV("century18",     g_cfg.century18);
    REV("limit",         g_cfg.limit);
    REV("startingunits", g_cfg.startingunits);
    #undef REV

    // starting_resources: НЕЛЬЗЯ revert — нельзя «забрать» уже выданные
    // ресурсы (это бы испортило игру: игрок мог их потратить и теперь
    // окажется в минусе). Лучше: при следующем включении applied'нем
    // снова или другие значения.

    #undef APPEND
}

static unsigned __stdcall worker(void*) {
    c3::toggle_worker_loop<Cfg>(
        "game_settings", g_self, g_cfg,
        &read_cfg, &build_apply, &build_revert,
        [](const Cfg &c) { return c.enabled; }
    );
    return 0;
}

BOOL APIENTRY DllMain(HMODULE hModule, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(hModule);
        g_self = hModule;
        c3::set_log_path_near_dll(hModule);
        c3::log_attach_banner("game_settings.dll");
        if (!c3::verify_game_version()) return TRUE;
        // Install DWS Log() bridge — все Log(...) из скриптов теперь
        // попадают в наш cossacks_inject.log с префиксом [dws_log].
        c3::ensure_log_bridge_installed();
        _beginthreadex(nullptr, 0, worker, nullptr, 0, nullptr);
    }
    return TRUE;
}
