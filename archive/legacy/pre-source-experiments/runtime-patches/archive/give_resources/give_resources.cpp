// give_resources.cpp - community mod: starting resource override.
//
// Uses the DWS Eval API (EvaluateCodeThread @ 0x006c4a34) to run a Pascal
// snippet that grants a custom amount of resources to all players at the
// start of every match. Alternative to the fixed 1000/4000/5000 bytecode
// constants in initmapgen.inc for random maps.
//
// Activation: after match start (GetProjectModeInt() == 2). Resets the
// trigger upon exiting the match, so the next match also receives the
// bonus without re-injecting the DLL.
//
// Configuration via c3patch.ini in the same folder as the DLL:
//   [give_resources]
//   amount=999999    ; how much of each resource to grant all players
//   enabled=1        ; 1=enabled, 0=disabled (DLL loads but does nothing)
//
// If c3patch.ini is absent: default amount=999999, enabled=1.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <process.h>
#include "../../shared/c3_addrs.h"
#include "../../shared/c3_eval.h"
#include "../../shared/c3_log.h"
#include "../../shared/c3_config.h"
#include "../../shared/c3_version.h"

// -- Config reading --------------------------------------------------
static int   g_amount  = 999999;
static bool  g_enabled = true;

static void read_config(HMODULE self) {
    char ini_path[MAX_PATH];
    bool found = c3::config_path_near_exe(ini_path, sizeof(ini_path));
    if (!found) found = c3::config_path_near_dll(self, ini_path, sizeof(ini_path));
    if (!found) {
        c3::log_line("[give_resources] no c3patch.ini found, using defaults "
                     "(amount=%d enabled=%d)\n", g_amount, (int)g_enabled);
        return;
    }
    g_amount  = c3::config_int ("give_resources", "amount",  g_amount,  ini_path);
    g_enabled = c3::config_bool("give_resources", "enabled", g_enabled, ini_path);
    c3::log_line("[give_resources] config %s: amount=%d enabled=%d\n",
                 ini_path, g_amount, (int)g_enabled);
}

// -- Background loop -------------------------------------------------
static unsigned __stdcall worker(void*) {
    c3::log_line("[give_resources] worker started tid=%lu\n", GetCurrentThreadId());

    if (!g_enabled) {
        c3::log_line("[give_resources] disabled via config, exiting worker\n");
        return 0;
    }

    Sleep(3000);  // give the game time to finish loading

    // Pascal snippet: writes g_amount to all resources of all players.
    // `not value` is Delphi bitwise NOT; Cossacks stores resources in
    // obfuscated form (see lib/res.script:_res_SetResToPlayerByIndex).
    char script[512];
    snprintf(script, sizeof(script),
        "var i, j: Integer; "
        "for i:=0 to gc_MaxPlayerCount-1 do "
        "  for j:=0 to gc_ResCount-1 do begin "
        "    gPlayer[i].setres[j] := not %d; "
        "    gPlayer[i].res[j]    := not %d; "
        "    gPlayer[i].lanres[j] := not %d; "
        "  end;",
        g_amount, g_amount, g_amount);

    const char *script_ds = c3::make_delphi_string(script);
    bool triggered = false;

    for (;;) {
        int mode = c3::GetProjectModeInt()();
        if (mode == 2 && !triggered) {
            c3::log_line("[give_resources] match active (mode=2), giving %d resources\n",
                         g_amount);
            bool ok = c3::EvaluateCodeThread()(script_ds);
            c3::log_line("[give_resources] EvaluateCodeThread returned %d\n", (int)ok);
            triggered = true;
        } else if (mode != 2 && triggered) {
            c3::log_line("[give_resources] match ended (mode=%d), reset trigger\n", mode);
            triggered = false;
        }
        Sleep(1000);
    }
}

// -- DllMain --------------------------------------------------------
BOOL APIENTRY DllMain(HMODULE hModule, DWORD reason, LPVOID /*reserved*/) {
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(hModule);
        c3::log_attach_banner("give_resources.dll");
        if (!c3::verify_game_version()) {
            c3::log_line("[give_resources] aborting: unsupported cossacks.exe build\n");
            return TRUE;
        }
        read_config(hModule);
        _beginthreadex(nullptr, 0, worker, nullptr, 0, nullptr);
    }
    return TRUE;
}
