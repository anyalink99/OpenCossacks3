// c3_toggle.h — runtime toggle/reload loop для плагинов.
//
// Стандартный worker-цикл:
//   1. Ждать пока mode==2 (active match).
//   2. Каждый ~1.5 сек re-read INI config.
//   3. Если config изменился ИЛИ enabled-флаг изменился — выполнить
//      revert (со старыми значениями) + apply (с новыми).
//   4. На match-end → сбросить applied state, ждать следующего матча.
//
// Конкретный плагин предоставляет:
//   - Cfg-структуру (POD, без указателей, чтобы можно было memcmp)
//   - ReadConfigFn(self, &cfg) — заполняет Cfg из INI
//   - BuildScriptFn(out, out_size, &cfg) — строит pascal-snippet для
//     apply / revert (две разные функции). Если результат пустой —
//     ничего не евалится.
//   - EnabledFn(&cfg) → bool — проверка enabled-флага в Cfg
//
// Полная фабрика для каждого плагина:
//   namespace { Cfg g_cfg; }
//   static void read_cfg(HMODULE self) { ... }
//   static void build_apply(char *out, size_t out_size) { ... uses g_cfg ... }
//   static void build_revert(char *out, size_t out_size) { ... uses g_cfg ... }
//   static unsigned __stdcall worker(void*) {
//       c3::toggle_worker_loop("my_plugin", g_self, g_cfg,
//                              &read_cfg, &build_apply, &build_revert,
//                              [](const Cfg &c) { return c.enabled; });
//       return 0;
//   }

#pragma once

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include "c3_addrs.h"
#include "c3_eval.h"
#include "c3_log.h"

namespace c3 {

// Generic шаблонная функция. T = тип Cfg-структуры конкретного плагина.
template <typename Cfg, typename EnabledCheck>
inline void toggle_worker_loop(
    const char *plugin_name,
    HMODULE self,
    Cfg &g_cfg,
    void (*read_config)(HMODULE),
    void (*build_apply_script)(char*, size_t),
    void (*build_revert_script)(char*, size_t),
    EnabledCheck is_enabled,
    DWORD poll_interval_ms = 1500
) {
    log_line("[%s] worker started tid=%lu (toggle-aware)\n",
             plugin_name, GetCurrentThreadId());
    Sleep(2000);

    Cfg applied_cfg = {};
    bool applied = false;
    bool first_match_seen = false;

    for (;;) {
        int mode = c3::GetProjectModeInt()();
        bool in_match = (mode == 2);

        if (!in_match) {
            if (applied || first_match_seen) {
                log_line("[%s] match ended (mode=%d), reset\n", plugin_name, mode);
                applied = false;
                first_match_seen = false;
                applied_cfg = {};
            }
            Sleep(poll_interval_ms);
            continue;
        }
        first_match_seen = true;

        // Re-read INI каждый poll
        read_config(self);

        bool want_enabled = is_enabled(g_cfg);
        bool config_changed = memcmp(&g_cfg, &applied_cfg, sizeof(Cfg)) != 0;

        if (!config_changed && applied == want_enabled) {
            Sleep(poll_interval_ms);
            continue;
        }

        // Revert старое если что-то было применено
        if (applied) {
            char rev[8192]; rev[0] = '\0';
            // Передаём applied_cfg как «было применено» — restoreS used the
            // currently-applied values, not the new ones.
            Cfg new_cfg_backup = g_cfg;
            g_cfg = applied_cfg;
            build_revert_script(rev, sizeof(rev));
            g_cfg = new_cfg_backup;

            if (rev[0]) {
                log_line("[%s] reverting: %s\n", plugin_name, rev);
                bool ok = c3::EvaluateCodeThread()(c3::make_delphi_string(rev));
                log_line("[%s] revert eval returned %d\n", plugin_name, (int)ok);
            }
            applied = false;
        }

        // Apply новое если enabled
        if (want_enabled) {
            char ap[8192]; ap[0] = '\0';
            build_apply_script(ap, sizeof(ap));
            if (ap[0]) {
                log_line("[%s] applying: %s\n", plugin_name, ap);
                bool ok = c3::EvaluateCodeThread()(c3::make_delphi_string(ap));
                log_line("[%s] apply eval returned %d\n", plugin_name, (int)ok);
            }
            applied_cfg = g_cfg;
            applied = true;
        }

        Sleep(poll_interval_ms);
    }
}

}  // namespace c3
