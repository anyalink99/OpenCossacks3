// balance_tweaks.cpp — глобальные multipliers для unit/building статов.
// Runtime toggle через INI mtime polling.
//
// Revert: inverse-multiply (X /= multiplier) — возвращает значения к
// величинам до apply. Работает в пределах float-precision. Если за
// время apply'я engine успел спавнить юнитов с боностями — у них
// уже свои cached stats, revert на них не повлияет.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <process.h>
#include "../../shared/c3_addrs.h"
#include "../../shared/c3_eval.h"
#include "../../shared/c3_log.h"
#include "../../shared/c3_config.h"
#include "../../shared/c3_version.h"
#include "../../shared/c3_toggle.h"

struct Cfg {
    bool  enabled       = false;
    float buildtime     = 1.0f;
    float hp            = 1.0f;
    float damage        = 1.0f;
    float attack_speed  = 1.0f;
    float vision        = 1.0f;
    float cost          = 1.0f;
};

static Cfg     g_cfg;
static HMODULE g_self;

static float ini_float(const char *section, const char *key, float fallback,
                       const char *ini) {
    char buf[32], fb[32];
    snprintf(fb, sizeof(fb), "%g", fallback);
    c3::config_str(section, key, fb, buf, sizeof(buf), ini);
    char *end = NULL;
    float v = (float)strtod(buf, &end);
    return (end == buf) ? fallback : v;
}

static void read_cfg(HMODULE self) {
    char ini[MAX_PATH];
    bool found = c3::config_path_near_exe(ini, sizeof(ini))
              || c3::config_path_near_dll(self, ini, sizeof(ini));
    if (!found) { g_cfg = {}; return; }

    g_cfg.enabled      = c3::config_bool("balance_tweaks", "enabled",      false, ini);
    g_cfg.buildtime    = ini_float      ("balance_tweaks", "buildtime",    1.0f,  ini);
    g_cfg.hp           = ini_float      ("balance_tweaks", "hp",           1.0f,  ini);
    g_cfg.damage       = ini_float      ("balance_tweaks", "damage",       1.0f,  ini);
    g_cfg.attack_speed = ini_float      ("balance_tweaks", "attack_speed", 1.0f,  ini);
    g_cfg.vision       = ini_float      ("balance_tweaks", "vision",       1.0f,  ini);
    g_cfg.cost         = ini_float      ("balance_tweaks", "cost",         1.0f,  ini);
}

// Сборка скрипта: same loops для apply и revert, только множитель разный.
// `mul_factor` — действующий множитель (для apply = g_cfg.X, для revert
// = 1.0f/g_cfg.X).
static void build_script_with_factors(char *out, size_t out_size,
                                       float vision_f, float buildtime_f,
                                       float hp_f, float damage_f,
                                       float atkspd_f, float cost_f) {
    size_t off = 0;
    #define APPEND(...) off += (size_t)snprintf(out + off, out_size - off, __VA_ARGS__)
    APPEND("var i, j, k, w, r: Integer; ");

    if (vision_f != 1.0f) {
        APPEND(
            "for j := 0 to gc_MaxCountryCount-1 do "
            "  for k := 0 to gc_country_maxmembers-1 do "
            "    gObjProp[j][k].vision := "
            "      round(gObjProp[j][k].vision * %g); ",
            vision_f);
    }

    bool any_perplayer = (buildtime_f != 1.0f) || (hp_f != 1.0f)
                       || (damage_f != 1.0f) || (atkspd_f != 1.0f)
                       || (cost_f != 1.0f);
    if (any_perplayer) {
        APPEND(
            "for i := 0 to gc_MaxPlayerCount-1 do "
            "  for j := 0 to gc_MaxCountryCount-1 do "
            "    for k := 0 to gc_country_maxmembers-1 do begin "
            "      try "  // per-entry try/except
        );
        if (buildtime_f != 1.0f) {
            APPEND("      gPlayer[i].objbase[j][k].buildtime := "
                   "        gPlayer[i].objbase[j][k].buildtime * %g; ", buildtime_f);
        }
        if (hp_f != 1.0f) {
            APPEND("      gPlayer[i].objbase[j][k].maxhp := "
                   "        round(gPlayer[i].objbase[j][k].maxhp * %g); ", hp_f);
        }
        if (damage_f != 1.0f) {
            // Nil-check: после апгрейдов часть weapon-слотов = nil →
            // доступ к .damage крашит на read offset 0x30.
            APPEND("      for w := 0 to gc_obj_MaxWeapon-1 do "
                   "        if gPlayer[i].objbase[j][k].weapon[w] <> nil then "
                   "          gPlayer[i].objbase[j][k].weapon[w].damage := "
                   "            round(gPlayer[i].objbase[j][k].weapon[w].damage * %g); ",
                   damage_f);
        }
        if (atkspd_f != 1.0f) {
            APPEND("      for w := 0 to gc_obj_MaxWeapon-1 do "
                   "        if gPlayer[i].objbase[j][k].weapon[w] <> nil then "
                   "          gPlayer[i].objbase[j][k].weapon[w].pause := "
                   "            gPlayer[i].objbase[j][k].weapon[w].pause / %g; ",
                   atkspd_f);
        }
        if (cost_f != 1.0f) {
            APPEND("      for r := 0 to gc_ResCount-1 do "
                   "        gPlayer[i].objbase[j][k].price[r] := "
                   "          round(gPlayer[i].objbase[j][k].price[r] * %g); ",
                   cost_f);
        }
        APPEND("      except end; ");  // per-entry except
        APPEND("    end; ");
    }
    #undef APPEND
}

static void build_apply(char *out, size_t out_size) {
    build_script_with_factors(out, out_size,
        g_cfg.vision, g_cfg.buildtime, g_cfg.hp,
        g_cfg.damage, g_cfg.attack_speed, g_cfg.cost);
}

static void build_revert(char *out, size_t out_size) {
    // Inverse: применить 1/X чтобы вернуть к original.
    auto inv = [](float x) { return (x == 0.0f) ? 1.0f : 1.0f / x; };
    build_script_with_factors(out, out_size,
        inv(g_cfg.vision), inv(g_cfg.buildtime), inv(g_cfg.hp),
        inv(g_cfg.damage), inv(g_cfg.attack_speed), inv(g_cfg.cost));
}

static unsigned __stdcall worker(void*) {
    c3::toggle_worker_loop<Cfg>(
        "balance_tweaks", g_self, g_cfg,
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
        c3::log_attach_banner("balance_tweaks.dll");
        if (!c3::verify_game_version()) return TRUE;
        _beginthreadex(nullptr, 0, worker, nullptr, 0, nullptr);
    }
    return TRUE;
}
