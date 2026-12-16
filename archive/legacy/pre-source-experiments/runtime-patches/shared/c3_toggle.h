// c3_toggle.h - runtime toggle/reload loop for plugins.
//
// Standard worker loop:
//   1. Wait until mode == 2 (active match).
//   2. Every ~1.5 sec re-read INI config.
//   3. If config changed OR enabled flag changed, execute revert (with old
//      values) + apply (with new values).
//   4. On match end -> reset applied state and wait for the next match.
//
// Each plugin provides:
//   - Cfg struct (POD, no pointers, so memcmp works)
//   - ReadConfigFn(self, &cfg) - populates Cfg from INI
//   - BuildScriptFn(out, out_size, &cfg) - builds Pascal snippet for
//     apply / revert (two separate functions). If output is empty, nothing
//     is evaluated.
//   - EnabledFn(&cfg) -> bool - checks the enabled flag in Cfg
//
// Typical plugin wiring:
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

// Generic template function. T = plugin-specific Cfg struct type.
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

        // Re-read INI on every poll
        read_config(self);

        bool want_enabled = is_enabled(g_cfg);
        bool config_changed = memcmp(&g_cfg, &applied_cfg, sizeof(Cfg)) != 0;

        if (!config_changed && applied == want_enabled) {
            Sleep(poll_interval_ms);
            continue;
        }

        // Revert previous state if anything was applied
        if (applied) {
            char rev[8192]; rev[0] = '\0';
            // Pass applied_cfg as "what was applied" so revert uses the
            // currently-applied values rather than the new ones.
            Cfg new_cfg_backup = g_cfg;
            g_cfg = applied_cfg;
            build_revert_script(rev, sizeof(rev));
            g_cfg = new_cfg_backup;

            if (rev[0]) {
                log_line("[%s] reverting\n", plugin_name);
                c3::safe_eval(plugin_name, rev);
            }
            applied = false;
        }

        // Apply new settings if enabled
        if (want_enabled) {
            char ap[8192]; ap[0] = '\0';
            build_apply_script(ap, sizeof(ap));
            if (ap[0]) {
                log_line("[%s] applying\n", plugin_name);
                c3::safe_eval(plugin_name, ap);
            }
            applied_cfg = g_cfg;
            applied = true;
        }

        Sleep(poll_interval_ms);
    }
}

}  // namespace c3
