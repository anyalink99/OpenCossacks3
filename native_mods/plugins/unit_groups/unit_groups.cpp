// unit_groups.cpp — над каждой «естественной группой» юнитов
// показывает count / total DPS / avg HP цветом игрока.
//
// Группа = same (player, cid, id) + visible-on-screen. Per-player
// чтобы союзники с разными апгрейдами/цветами рендерились отдельно.
// (Это близко к C3 double-click semantic + расширение на per-player.)
//
// Расчёт:
//   count      = N (юнитов в группе)
//   total_DPS  = sum(weapon[w].damage / weapon[w].pause) per юнит × N
//                (учитывает upgrades — они меняют objbase.weapon.damage
//                для конкретного игрока)
//   avg_HP     = sum(TObj.hp) / N
//   color      = gKeyColor[gMap.players[plInd].color] (R,G,B 0..1)
//
// Лимит k weapon[w] = nil — после некоторых апгрейдов отдельные слоты
// = nil. Без nil-check'а — access violation на read 0x30 (damage
// field offset в TObjWeapon).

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

struct Cfg {
    bool  enabled       = false;
    float height_offset = 2.5f;
    float text_scale    = 0.03f;
    int   update_ms     = 250;
    int   min_group     = 2;
    // Тень (читаемость текста). align/layout: 0=left/top, 1=center, 2=right/bottom.
    bool  shadow_enabled  = true;
    float shadow_offset_x = 0.03f;
    float shadow_offset_y = -0.06f;  // negative = вниз
    float shadow_offset_z = -0.06f;
    float shadow_r = 0.0f;
    float shadow_g = 0.0f;
    float shadow_b = 0.0f;
    float shadow_a = 1.0f;
    int   text_align  = 1;  // 1 = центр по горизонтали
    int   text_layout = 1;  // 1 = центр по вертикали
};

static Cfg     g_cfg;
static HMODULE g_self;
static DWORD   g_last_ini_check = 0;

static float ini_float(const char *section, const char *key, float fallback,
                       const char *ini) {
    char buf[32], fb[32];
    snprintf(fb, sizeof(fb), "%g", fallback);
    c3::config_str(section, key, fb, buf, sizeof(buf), ini);
    char *end = NULL;
    float v = (float)strtod(buf, &end);
    return (end == buf) ? fallback : v;
}

static void read_cfg() {
    char ini[MAX_PATH];
    bool found = c3::config_path_near_exe(ini, sizeof(ini))
              || c3::config_path_near_dll(g_self, ini, sizeof(ini));
    if (!found) { g_cfg = {}; return; }

    g_cfg.enabled       = c3::config_bool("unit_groups", "enabled",       false, ini);
    g_cfg.height_offset = ini_float      ("unit_groups", "height_offset", 2.5f,  ini);
    g_cfg.text_scale    = ini_float      ("unit_groups", "text_scale",    0.03f, ini);
    g_cfg.update_ms     = c3::config_int ("unit_groups", "update_ms",     250,   ini);
    g_cfg.min_group     = c3::config_int ("unit_groups", "min_group",     2,     ini);
    g_cfg.shadow_enabled  = c3::config_bool("unit_groups", "shadow_enabled",  true,   ini);
    g_cfg.shadow_offset_x = ini_float      ("unit_groups", "shadow_offset_x", 0.03f,  ini);
    g_cfg.shadow_offset_y = ini_float      ("unit_groups", "shadow_offset_y", -0.06f, ini);
    g_cfg.shadow_offset_z = ini_float      ("unit_groups", "shadow_offset_z", -0.06f, ini);
    g_cfg.shadow_r = ini_float("unit_groups", "shadow_r", 0.0f, ini);
    g_cfg.shadow_g = ini_float("unit_groups", "shadow_g", 0.0f, ini);
    g_cfg.shadow_b = ini_float("unit_groups", "shadow_b", 0.0f, ini);
    g_cfg.shadow_a = ini_float("unit_groups", "shadow_a", 1.0f, ini);
    g_cfg.text_align  = c3::config_int("unit_groups", "text_align",  1, ini);
    g_cfg.text_layout = c3::config_int("unit_groups", "text_layout", 1, ini);
    if (g_cfg.update_ms < 100)  g_cfg.update_ms = 100;
    if (g_cfg.update_ms > 5000) g_cfg.update_ms = 5000;
}

static void build_apply(char *out, size_t out_size) {
    // Заранее собираем shadow-fragment (или пустую строку если отключён).
    char shadow_call[512] = "";
    if (g_cfg.shadow_enabled) {
        snprintf(shadow_call, sizeof(shadow_call),
            "      DebugTextWrite('us'+IntToStr(key), 'sans14', txt, "
            "                     cx+%g, cy+%g, cz+%g, "
            "                     %g, %g, %g, %g, %g, %d, %d); ",
            g_cfg.shadow_offset_x, g_cfg.shadow_offset_y, g_cfg.shadow_offset_z,
            g_cfg.text_scale,
            g_cfg.shadow_r, g_cfg.shadow_g, g_cfg.shadow_b, g_cfg.shadow_a,
            g_cfg.text_align, g_cfg.text_layout);
    }

    snprintf(out, out_size,
        "DebugTextClean(''); "
        "gIntegerList.Clear; "
        "const KEY_PLAYER_MULT = 100000; "
        "const KEY_CID_MULT = 1024; "
        "var plInd, i, count, hnd, key, cid, id: Integer; "
        "var pObj: Pointer; "
        // Внешний try/except теперь в c3::safe_eval. Оставляем inner
        // per-unit try чтобы один проблемный юнит не пропускал остальных
        // в этом тике.
        "for plInd := 0 to gc_MaxPlayerCount-1 do begin "
        "  var plh: Integer = GetPlayerHandleByIndex(plInd); "
        "  if plh = 0 then continue; "
        "  count := GetPlayerGameObjectsCountByHandle(plh); "
        "  for i := 0 to count-1 do begin "
        "  try "
        "    hnd := GetGameObjectHandleByIndex(i, plh); "
        "    if hnd = 0 then continue; "
        "    if not GetGameObjectPlayableObjectByHandle(hnd) then continue; "
        "    if not GetGameObjectVisibleByHandle(hnd) then continue; "
        "    pObj := _unit_GetTObj(hnd); "
        "    if pObj = nil then continue; "
        "    if TObj(pObj).hp <= 0 then continue; "
        "    cid := TObj(pObj).cid; "
        "    id := TObj(pObj).id; "
        "    if (cid < 0) or (cid >= gc_MaxCountryCount) then continue; "
        "    if (id < 0) or (id >= gc_country_maxmembers) then continue; "
        "    if gObjProp[cid][id].bbuilding then continue; "
        // Группировка per-player per-(cid,id)
        "    key := plInd * KEY_PLAYER_MULT + cid * KEY_CID_MULT + id; "
        "    if gIntegerList.IndexOf(key) >= 0 then continue; "
        "    gIntegerList.Add(key); "
        // Inner loop: same player, same (cid, id), visible.
        "    var n: Integer = 0; "
        "    var sumX, sumY, sumZ: Float; "
        "    var sumHp: Integer = 0; "
        "    var i2, h2: Integer; "
        "    var pObj2: Pointer; "
        "    for i2 := 0 to count-1 do begin "
        "      h2 := GetGameObjectHandleByIndex(i2, plh); "
        "      if h2 = 0 then continue; "
        "      if not GetGameObjectPlayableObjectByHandle(h2) then continue; "
        "      if not GetGameObjectVisibleByHandle(h2) then continue; "
        "      pObj2 := _unit_GetTObj(h2); "
        "      if pObj2 = nil then continue; "
        "      if TObj(pObj2).hp <= 0 then continue; "
        "      if (TObj(pObj2).cid <> cid) or (TObj(pObj2).id <> id) then continue; "
        "      n := n + 1; "
        "      sumX := sumX + GetGameObjectPositionXByHandle(h2); "
        "      sumY := sumY + GetGameObjectPositionYByHandle(h2); "
        "      sumZ := sumZ + GetGameObjectPositionZByHandle(h2); "
        "      sumHp := sumHp + TObj(pObj2).hp; "
        "    end; "
        "    if n >= %d then begin "
        "      var cx: Float = sumX / n; "
        "      var cy: Float = sumY / n + %g; "
        "      var cz: Float = sumZ / n; "
        "      var avghp: Integer = sumHp div n; "
        "      var maxhp: Integer = gPlayer[plInd].objbase[cid][id].maxhp; "
        // DPS-selection: предпочитаем RANGED weapon (pause>0). Если нет
        // ranged — fallback на weapon[0] с default melee pause.
        // - Гренадер: weapon[0]=мушкет (pause>0) → берём мушкет
        // - Польский мушкетёр: weapon[0]=штык (pause=0), weapon[1]=мушкет
        //   (pause>0) → берём мушкет
        // - Пикинер: только weapon[0]=pike (pause=0) → fallback с
        //   DEFAULT_MELEE_PAUSE
        // Nil-check защищает от crash после апгрейдов.
        "      const DEFAULT_MELEE_PAUSE = 1.5; "
        "      var perUnitDps: Float = 0; "
        "      var w: Integer; "
        "      var wp: Pointer; "
        "      for w := 0 to gc_obj_MaxWeapon-1 do begin "
        "        wp := gPlayer[plInd].objbase[cid][id].weapon[w]; "
        "        if wp = nil then continue; "
        "        if TObjWeapon(wp).damage <= 0 then continue; "
        "        if TObjWeapon(wp).pause <= 0 then continue; "
        "        perUnitDps := TObjWeapon(wp).damage / TObjWeapon(wp).pause; "
        "        break; "
        "      end; "
        "      if perUnitDps = 0 then begin "
        "        wp := gPlayer[plInd].objbase[cid][id].weapon[0]; "
        "        if (wp <> nil) and (TObjWeapon(wp).damage > 0) then begin "
        "          perUnitDps := TObjWeapon(wp).damage / DEFAULT_MELEE_PAUSE; "
        "        end; "
        "      end; "
        "      var totalDps: Integer = round(perUnitDps * n); "
        "      var txt: String = IntToStr(n) + ' | DPS ' + IntToStr(totalDps) "
        "                      + ' | HP ' + IntToStr(avghp) + '/' + IntToStr(maxhp); "
        // Цвет игрока: gMap.players[plInd].color → gKeyColor[idx]
        "      var colorIdx: Integer = gMap.players[plInd].color; "
        "      var pr, pg, pb: Float; "
        "      if (colorIdx >= 0) and (colorIdx < gc_MaxColorCount) then begin "
        "        pr := gKeyColor[colorIdx][0]; "
        "        pg := gKeyColor[colorIdx][1]; "
        "        pb := gKeyColor[colorIdx][2]; "
        "      end else begin "
        "        pr := 1; pg := 1; pb := 1; "
        "      end; "
        // Order: main FIRST, shadow SECOND. Если рендер за «later=above» —
        // shadow на верху; если за «later=below» — shadow внизу. Это
        // эмпирически. align/layout = центрирование позиции anchor'а.
        "      DebugTextWrite('ug'+IntToStr(key), 'sans14', txt, "
        "                     cx, cy, cz, %g, pr, pg, pb, 1.0, %d, %d); "
        "%s"  // shadow optional
        "    end; "
        "  except end; "  // per-unit inner try/except (внешний — в safe_eval)
        "  end; "
        "end; ",
        g_cfg.min_group, g_cfg.height_offset,
        g_cfg.text_scale, g_cfg.text_align, g_cfg.text_layout,
        shadow_call);
}

static unsigned __stdcall worker(void*) {
    c3::log_line("[unit_groups] worker started tid=%lu\n", GetCurrentThreadId());
    Sleep(2000);

    bool was_active = false;

    for (;;) {
        DWORD now = GetTickCount();
        if (now - g_last_ini_check > 1500 || g_last_ini_check == 0) {
            read_cfg();
            g_last_ini_check = now;
        }
        int mode = c3::GetProjectModeInt()();
        bool in_world = (mode == 1) || (mode == 2);
        bool active = in_world && g_cfg.enabled;

        if (active != was_active) {
            c3::log_line("[unit_groups] state: %s (mode=%d)\n",
                         active ? "ACTIVE" : "INACTIVE", mode);
            if (!active) {
                c3::safe_eval("unit_groups", "DebugTextClean('');");
            }
            was_active = active;
        }

        if (active) {
            char buf[8192];
            build_apply(buf, sizeof(buf));
            c3::safe_eval("unit_groups", buf);
            Sleep(g_cfg.update_ms);
        } else {
            Sleep(500);
        }
    }
}

BOOL APIENTRY DllMain(HMODULE hModule, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(hModule);
        g_self = hModule;
        c3::set_log_path_near_dll(hModule);
        c3::log_attach_banner("unit_groups.dll");
        if (!c3::verify_game_version()) return TRUE;
        _beginthreadex(nullptr, 0, worker, nullptr, 0, nullptr);
    }
    return TRUE;
}
