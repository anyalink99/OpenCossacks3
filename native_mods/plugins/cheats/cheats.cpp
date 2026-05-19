// cheats.cpp — разблокирует встроенные cheat-флаги cossacks.exe.
// Runtime toggle: edit c3patch.ini → save → в течение ~1.5 сек плагин
// re-apply'нет (или revert'нет если enabled=0).
//
// Поля TProfile.bCheat* (classes.script:5130):
//   bCheatPlaceUnits       — клавиша P в игре → editor-style панель
//                            размещения юнитов
//   bCheatNoFogOfWar       — отключить FOW (cheat-механизм)
//   bCheatSwitchPlayer     — Alt+1..8 / Num0..9 → переключение
//                            управляемого игрока
//   bCheatPeaceMode        — Ctrl+W → toggle peace mode
//   bCheatNoSpeedLimit, bCheatCopyPaste, bCheatMoveUnits,
//   bCheatShowAllMissions  — editor-только
//
// Revert: установить все cheat-флаги в false (дефолтное состояние).
// Это true revert — после отката всё как из коробки.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <process.h>
#include "../../shared/c3_addrs.h"
#include "../../shared/c3_eval.h"
#include "../../shared/c3_log.h"
#include "../../shared/c3_config.h"
#include "../../shared/c3_version.h"
#include "../../shared/c3_toggle.h"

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

static Cfg     g_cfg;
static HMODULE g_self;

static void read_cfg(HMODULE self) {
    char ini[MAX_PATH];
    bool found = c3::config_path_near_exe(ini, sizeof(ini))
              || c3::config_path_near_dll(self, ini, sizeof(ini));
    if (!found) { g_cfg = {}; return; }

    g_cfg.enabled           = c3::config_bool("cheats", "enabled",           false, ini);
    g_cfg.switch_player     = c3::config_bool("cheats", "switch_player",     false, ini);
    g_cfg.peace_mode        = c3::config_bool("cheats", "peace_mode",        false, ini);
    g_cfg.no_fog_of_war     = c3::config_bool("cheats", "no_fog_of_war",     false, ini);
    g_cfg.no_speed_limit    = c3::config_bool("cheats", "no_speed_limit",    false, ini);
    g_cfg.place_units       = c3::config_bool("cheats", "place_units",       false, ini);
    g_cfg.copy_paste        = c3::config_bool("cheats", "copy_paste",        false, ini);
    g_cfg.move_units        = c3::config_bool("cheats", "move_units",        false, ini);
    g_cfg.show_all_missions = c3::config_bool("cheats", "show_all_missions", false, ini);
}

static void build_apply(char *out, size_t out_size) {
    size_t off = 0;
    #define APPEND(...) off += (size_t)snprintf(out + off, out_size - off, __VA_ARGS__)
    #define SET(field, val) if (val) APPEND("gProfile." field " := true; ")
    SET("bCheatSwitchPlayer",    g_cfg.switch_player);
    SET("bCheatPeaceMode",       g_cfg.peace_mode);
    SET("bCheatNoFogOfWar",      g_cfg.no_fog_of_war);
    SET("bCheatNoSpeedLimit",    g_cfg.no_speed_limit);
    SET("bCheatPlaceUnits",      g_cfg.place_units);
    SET("bCheatCopyPaste",       g_cfg.copy_paste);
    SET("bCheatMoveUnits",       g_cfg.move_units);
    SET("bCheatShowAllMissions", g_cfg.show_all_missions);
    #undef SET
    #undef APPEND
}

static void build_revert(char *out, size_t out_size) {
    // True revert: сбросить ВСЕ cheat-флаги в дефолтное false. Для cheat-
    // плагина не имеет смысла «частичный revert» — мы их разблокировали,
    // теперь блокируем все.
    snprintf(out, out_size,
        "gProfile.bCheatSwitchPlayer    := false; "
        "gProfile.bCheatPeaceMode       := false; "
        "gProfile.bCheatNoFogOfWar      := false; "
        "gProfile.bCheatNoSpeedLimit    := false; "
        "gProfile.bCheatPlaceUnits      := false; "
        "gProfile.bCheatCopyPaste       := false; "
        "gProfile.bCheatMoveUnits       := false; "
        "gProfile.bCheatShowAllMissions := false; "
    );
}

static unsigned __stdcall worker(void*) {
    c3::toggle_worker_loop<Cfg>(
        "cheats", g_self, g_cfg,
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
        c3::log_attach_banner("cheats.dll");
        if (!c3::verify_game_version()) return TRUE;
        _beginthreadex(nullptr, 0, worker, nullptr, 0, nullptr);
    }
    return TRUE;
}
