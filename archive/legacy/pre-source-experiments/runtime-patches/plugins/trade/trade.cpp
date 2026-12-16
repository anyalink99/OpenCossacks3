// trade.cpp - runtime DLL modifying the resource transfer UI + multiplier.
//
// -- v1: ally filter --
// The stock game only allows sending resources to allied teammates.
// This plugin lifts that restriction purely via GUI polling + DWS eval
// (without modifying game files):
//   1. Under the top GUI element, locates the open 'TradeResources' dialog.
//      If present, calls ClearSilent on the 'playeridTrade' combobox and
//      populates it with ALL existing players (allies + enemies; enemies
//      are prefixed with '[!] ').
//   2. Under 'Menu', locates the 'btraderesources' button (stock logic
//      disables it when there are no allies OR game time < 15 min) and
//      calls SetGUIElementEnabled(True), SetGUIElementHint('').
//
// -- v2: multiplier --
// Stock WriteTradeResources performs a symmetric transfer:
//   sender.res -= amount;  receiver.res += amount;
// So that the receiver gets `amount * multiplier`, we add (or subtract)
// `round(amount * (mult - 1))` right after the transfer completes.
//
// Detection-by-effect: instead of instrumenting the click handler (which
// would require editing an .inc file or hooking a native in .exe), we poll
// `gPlayer[self].res[restype]` for the active trade target along with the
// `gint_gui_*` globals. When sender.res drops by EXACTLY `amount`
// (= gint_gui_market_resamount visible in the open dialog), the plugin
// concludes that WriteTradeResources just fired and applies the delta
// top-up to the receiver.
//
// C++ <-> DWS IPC: snapshot is written from DWS via TParser to
// `c3patch_trade_state.cfg` next to c3patch.ini. The plugin reads it as
// plain text at ~5 Hz (~150 bytes).
//
// Limitations of v2:
//   - Works as long as `gint_gui_market_resamount` is not changed between
//     Accept and our poll. In practice the dialog preserves amount after
//     Accept (see eventtraderesources.inc:76-91).
//   - Multiple sequential trades with identical (target, restype, amount)
//     are distinguished by comparing the sender.res drop against amount
//     and updating the baseline after each detection.
//   - >200ms race condition: if the user clicks Accept and quickly opens
//     another trade or closes the dialog before our tick runs, the top-up
//     is skipped. Acceptable for a prototype.
//
// WARNING: sim-affecting -> NOT for rated MP or unmodded opponents.

#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "../../shared/c3_plugin.h"

namespace {

const c3::HostApi *g_api = nullptr;

struct Cfg {
    bool  enabled    = false;
    float multiplier = 1.0f;
};

Cfg g_cfg;
DWORD g_last_ini_check = 0;
bool g_was_active = false;

// Per-tick snapshot of (target, restype, amount, sender.res, dialog_open).
// Set by DWS-side poll, read by C++ next tick to detect transfer.
struct Snap {
    bool valid;
    int  self_pid;
    int  target_pid;
    int  restype;
    int  amount;
    int  sender_res;
    bool dialog_open;
};
Snap g_prev_snap = {};
char g_snap_path[MAX_PATH] = {};

void read_cfg() {
    g_cfg.enabled    = g_api->config_bool ("trade", "enabled",    false);
    g_cfg.multiplier = g_api->config_float("trade", "multiplier", 1.0f);
}

// DWS-side script: GUI hook + write snapshot to file.
void build_poll_script(char *out, size_t out_size) {
    snprintf(out, out_size,
        "try "
        "var elmTop : Integer = GetGUIElementTopIndexByName(gc_gui_element_top); "
        "var bDialog : Boolean = False; "
        "if elmTop > 0 then begin "

        // 1. Game-menu button
        "  var elmMenu : Integer = GetGUIElementIndexByNameParent('Menu', elmTop); "
        "  if elmMenu > 0 then begin "
        "    var elmMain : Integer = GetGUIElementIndexByNameParent('main', elmMenu); "
        "    if elmMain > 0 then begin "
        "      var elmBtn : Integer = GetGUIElementIndexByNameParent('btraderesources', elmMain); "
        "      if elmBtn > 0 then begin "
        "        SetGUIElementEnabled(elmBtn, True); "
        "        SetGUIElementHint(elmBtn, ''); "
        "      end; "
        "    end; "
        "  end; "

        // 2. Trade dialog dropdown
        "  var elmDlg : Integer = GetGUIElementIndexByNameParent('TradeResources', elmTop); "
        "  if elmDlg > 0 then begin "
        "    bDialog := True; "
        "    var elmCtl : Integer = GetGUIElementIndexByNameParent('control', elmDlg); "
        "    if elmCtl > 0 then begin "
        "      var elmBox : Integer = GetGUIElementIndexByNameParent('playeridTrade', elmCtl); "
        "      if elmBox > 0 then begin "
        "        var plHnd : Integer = GetPlayerHandleInterfaceIO; "
        "        var plInd : Integer = GetPlayerIndexByHandle(plHnd); "
        "        var myteam : Integer = gMap.players[plInd].team; "
        "        var expected : Integer = 0; "
        "        var i : Integer; "
        "        for i := 0 to gc_MaxPlayerCount-1 do "
        "          if (i <> plInd) and (gMap.players[i].bexists) then "
        "            expected := expected + 1; "
        "        var actual : Integer = GetGUIListBoxItemsCount(elmBox); "
        "        if actual <> expected then begin "
        "          GUIListBoxClearSilent(elmBox); "
        "          for i := 0 to gc_MaxPlayerCount-1 do begin "
        "            if (i <> plInd) and (gMap.players[i].bexists) then begin "
        "              var nm : String; "
        "              if not gMap.players[i].bhuman then begin "
        "                nm := GetLocaleTableListItemByID('gui', 'difficulty.' + IntToStr(gMap.players[i].aidifficulty + 1)); "
        "                if nm = '' then nm := 'AI'; "
        "              end else nm := gMap.players[i].name; "
        "              var benemy : Boolean = (gMap.players[i].team <> myteam) or (gMap.players[i].team = 0); "
        "              if benemy then nm := '[!] ' + nm; "
        "              GUIListBoxAddItem(elmBox, nm, i + 1000); "
        "            end; "
        "          end; "
        "          if GetGUIListBoxItemIndex(elmBox) < 0 then "
        "            SetGUIListBoxItemIndex(elmBox, 0); "
        "          Log('[trade] dropdown rebuilt: ' + IntToStr(expected) + ' players'); "
        "        end; "
        "      end; "
        "    end; "
        "  end; "
        "end; "

        // 3. Snapshot for multiplier delta-detect.
        "var psnap : Integer = ParserCreate('trade_snap'); "
        "var pself : Integer = GetPlayerIndexByHandle(GetPlayerHandleInterfaceIO); "
        "var stgt : Integer = gint_gui_selectedplayertrade; "
        "var srt : Integer = gint_gui_market_sellrestype; "
        "var samt : Integer = gint_gui_market_resamount; "
        "var ssres : Integer = 0; "
        "if (pself >= 0) and (srt > 0) and (srt < gc_ResCount) then "
        "  ssres := gPlayer[pself].res[srt]; "
        "ParserSetIntValueByKeyByHandle(psnap, 'pself', pself); "
        "ParserSetIntValueByKeyByHandle(psnap, 'target', stgt); "
        "ParserSetIntValueByKeyByHandle(psnap, 'restype', srt); "
        "ParserSetIntValueByKeyByHandle(psnap, 'amount', samt); "
        "ParserSetIntValueByKeyByHandle(psnap, 'senderres', ssres); "
        "if bDialog then "
        "  ParserSetIntValueByKeyByHandle(psnap, 'dialog', 1) "
        "else "
        "  ParserSetIntValueByKeyByHandle(psnap, 'dialog', 0); "
        "ParserSaveToFileByHandle(psnap, '%s'); "
        "ParserFreeByHandle(psnap); "

        "except end; ", g_snap_path);
}

// Apply receiver top-up after detected transfer.
void apply_topup(int target_pid, int restype, int amount, float mult) {
    if (target_pid < 0 || target_pid >= 12) return;
    if (restype <= 0 || restype >= 7) return;
    int delta = (int)lround((double)amount * ((double)mult - 1.0));
    if (delta == 0) return;
    char buf[2048];
    snprintf(buf, sizeof(buf),
        "try "
        "gPlayer[%d].res[%d] := gPlayer[%d].res[%d] + (%d); "
        "gPlayer[%d].setres[%d] := gPlayer[%d].res[%d]; "
        "gPlayer[%d].lanres[%d] := gPlayer[%d].res[%d]; "
        "if _net_IsServer then _misc_LanForceSyncRes; "
        "Log('[trade] mult applied: target=' + IntToStr(%d) + "
        "    ' restype=' + IntToStr(%d) + ' base=' + IntToStr(%d) + "
        "    ' delta=' + IntToStr(%d)); "
        "except end; ",
        target_pid, restype, target_pid, restype, delta,
        target_pid, restype, target_pid, restype,
        target_pid, restype, target_pid, restype,
        target_pid, restype, amount, delta);
    g_api->safe_eval("trade", buf);
}

// Read a key=value line out of TParser .cfg output. Returns true if key parsed.
// TParser format: indented "   key = value" inside section.begin/end.
bool parse_int_kv(const char *line, const char *key, int *out) {
    const char *p = line;
    while (*p == ' ' || *p == '\t') p++;
    size_t klen = strlen(key);
    if (strncmp(p, key, klen) != 0) return false;
    p += klen;
    while (*p == ' ' || *p == '\t') p++;
    if (*p != '=') return false;
    p++;
    while (*p == ' ' || *p == '\t') p++;
    *out = atoi(p);
    return true;
}

// Read snapshot file, fill Snap. Returns true on full parse.
bool read_snapshot(Snap *s) {
    FILE *f = fopen(g_snap_path, "r");
    if (!f) return false;
    char line[512];
    int got = 0;
    int dlg = 0;
    s->self_pid = s->target_pid = s->restype = s->amount = s->sender_res = -1;
    while (fgets(line, sizeof(line), f)) {
        if (parse_int_kv(line, "pself",     &s->self_pid))    { got++; continue; }
        if (parse_int_kv(line, "target",    &s->target_pid))  { got++; continue; }
        if (parse_int_kv(line, "restype",   &s->restype))     { got++; continue; }
        if (parse_int_kv(line, "amount",    &s->amount))      { got++; continue; }
        if (parse_int_kv(line, "senderres", &s->sender_res))  { got++; continue; }
        if (parse_int_kv(line, "dialog",    &dlg))            { got++; continue; }
    }
    fclose(f);
    s->dialog_open = (dlg != 0);
    s->valid = (got >= 6);
    return s->valid;
}

void detect_transfer_and_topup() {
    Snap cur;
    if (!read_snapshot(&cur)) return;

    bool baseline_match =
        g_prev_snap.valid &&
        g_prev_snap.target_pid == cur.target_pid &&
        g_prev_snap.restype    == cur.restype &&
        g_prev_snap.amount     == cur.amount &&
        g_prev_snap.amount     > 0 &&
        cur.target_pid         >= 0 &&
        cur.restype            >  0 &&
        cur.self_pid           >= 0 &&
        cur.target_pid         != cur.self_pid;

    if (baseline_match) {
        int drop = g_prev_snap.sender_res - cur.sender_res;
        if (drop == cur.amount) {
            // Transfer just happened.
            if (g_cfg.multiplier != 1.0f) {
                apply_topup(cur.target_pid, cur.restype, cur.amount,
                            g_cfg.multiplier);
            } else {
                g_api->log("trade", "transfer detected p%d→p%d r%d amount=%d (mult=1, no top-up)\n",
                           cur.self_pid, cur.target_pid, cur.restype, cur.amount);
            }
        }
    }

    g_prev_snap = cur;
}

static const c3::PluginField FIELDS[] = {
    {"enabled", "Enabled",
     "Plugin active. False = trade dialog reverts to vanilla (allies-only "
     "and no multiplier).",
     c3::FT_BOOL, false,0,0,nullptr, 0,0,0, 0,0, nullptr,nullptr,nullptr},

    {"multiplier", "Multiplier",
     "Ratio receiver-gets vs sender-loses. 1.0 = 1:1, 1.5 = +50%, 0.5 = -50%. "
     "0.0 = receiver gets nothing (pure tax). Applied AFTER transfer as "
     "delta top-up to receiver.",
     c3::FT_FLOAT, false,0,1.0f,nullptr, 0.0f,10.0f,0.05f, 0,0, nullptr,nullptr,nullptr},
};
static const c3::PluginSchema SCHEMA = {
    1, "trade",
    "Removes the ally filter in the resource transfer dialog (combobox shows "
    "all players, menu button stays enabled). Multiplier is applied via delta "
    "detection: receiver gets round(amount*(mult-1)) extra after a transfer.",
    FIELDS, sizeof(FIELDS)/sizeof(FIELDS[0])
};

}  // namespace

static c3::PluginManifest g_manifest = {"trade", "0.3.0", 200, 0};

extern "C" {

__declspec(dllexport) const c3::PluginSchema *c3plugin_get_schema(void) {
    return &SCHEMA;
}

__declspec(dllexport) const c3::PluginManifest *c3plugin_manifest(void) {
    return &g_manifest;
}

__declspec(dllexport) void c3plugin_init(const c3::HostApi *api) {
    g_api = api;

    // Snapshot file co-located with c3patch.ini (== dist/ dir).
    strncpy_s(g_snap_path, sizeof(g_snap_path), api->ini_path, _TRUNCATE);
    char *slash = strrchr(g_snap_path, '\\');
    if (!slash) slash = strrchr(g_snap_path, '/');
    if (slash) *(slash + 1) = '\0';
    else g_snap_path[0] = '\0';
    strncat_s(g_snap_path, sizeof(g_snap_path), "c3patch_trade_state.cfg",
              _TRUNCATE);

    g_api->log("trade", "init (v0.3.0; snap=%s)\n", g_snap_path);
}

__declspec(dllexport) void c3plugin_tick(void) {
    DWORD now = GetTickCount();
    if (now - g_last_ini_check > 1500 || g_last_ini_check == 0) {
        read_cfg();
        g_last_ini_check = now;
    }
    if (!g_cfg.enabled) {
        if (g_was_active) {
            g_api->log("trade", "disabled\n");
            g_was_active = false;
            g_prev_snap.valid = false;
        }
        return;
    }
    int mode = g_api->get_project_mode();
    if (mode != 2) {
        g_prev_snap.valid = false;
        return;
    }

    if (!g_was_active) {
        g_api->log("trade", "active (multiplier=%g)\n", g_cfg.multiplier);
        g_was_active = true;
    }

    char buf[8192];
    build_poll_script(buf, sizeof(buf));
    g_api->safe_eval("trade", buf);

    detect_transfer_and_topup();
}

__declspec(dllexport) void c3plugin_shutdown(void) {
    if (g_api) g_api->log("trade", "shutdown\n");
}

}  // extern "C"

BOOL APIENTRY DllMain(HMODULE, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) DisableThreadLibraryCalls(nullptr);
    return TRUE;
}
