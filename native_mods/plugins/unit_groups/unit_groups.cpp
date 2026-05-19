// unit_groups.cpp — над каждой «естественной группой» юнитов
// показывает count / total damage / avg HP.
//
// Группа = все юниты ОДНОГО типа (cid, id) у локального игрока, которые
// сейчас в frustum'е камеры. Это та же логика что double-click в C3
// (`_misc_SelectAllUnitsOfType` фильтрует через
// `GetGameObjectIsVolumeClippedByHandle` = «не за пределами frustum'а»).
// То есть это ровно то выделение которое получил бы игрок daлбкликом
// по любому юниту этого типа на экране.
//
// Расчёт:
//   count      = N (юнитов в группе)
//   total_dmg  = сумма damage всех weapon-слотов одного юнита × N
//                (учитывает upgrades — они пишут в objbase.weapon.damage)
//   avg_hp     = sum(TObj.hp) / N
//
// Текст рендерится в world-space над центром масс группы через
// DebugTextWrite.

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
    float height_offset = 2.5f;   // выше hp_bars (1.5) но чтоб не далеко
    float text_scale    = 0.03f;  // ~3% размера debug-шрифта (1.0 был огромный)
    int   update_ms     = 250;
    int   min_group     = 2;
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
    g_cfg.height_offset = ini_float      ("unit_groups", "height_offset", 3.0f,  ini);
    g_cfg.text_scale    = ini_float      ("unit_groups", "text_scale",    1.0f,  ini);
    g_cfg.update_ms     = c3::config_int ("unit_groups", "update_ms",     250,   ini);
    g_cfg.min_group     = c3::config_int ("unit_groups", "min_group",     2,     ini);
    if (g_cfg.update_ms < 100)  g_cfg.update_ms = 100;
    if (g_cfg.update_ms > 5000) g_cfg.update_ms = 5000;
}

// ── Pascal-скрипт ───────────────────────────────────────────────────
//
// Использует фиксированные размеры массивов (gc_MaxCountryCount × 256).
// 256 чтобы покрыть все возможные unit-id'ы (gc_country_maxmembers
// может быть до 256). Память для arrays: 16×256 × (Integer+3×Float+Integer) ≈
// 16×256×24 = ~100KB stack — может быть проблема, но DWS вроде позволяет.

static void build_apply(char *out, size_t out_size) {
    // v4: группировка через gIntegerList (heap-аллокация — не на stack
    // как огромные 2D-массивы которые крашили worker thread).
    //
    // Алгоритм O(N²):
    //   gIntegerList хранит «уже обработанные» ключи (cid*256+id).
    //   Для каждого visible-unit'а:
    //     key := cid*256 + id
    //     если key not in gIntegerList → новая группа:
    //       inner-loop по всем visible-units same (cid, id) →
    //         накапливаем sumX/sumY/sumZ/sumHp/count/totalDmg
    //       рисуем text в centroid
    //       gIntegerList.Add(key)
    //
    // Для типичных матчей (<200 visible units) ~ 40000 операций per tick
    // → дёшево.
    snprintf(out, out_size,
        "DebugTextClean(''); "
        "gIntegerList.Clear; "
        "const KEY_MULT = 1024; "
        "var plInd, i, count, hnd, key, cid, id: Integer; "
        "var pObj: Pointer; "
        // Локальный игрок — чьи stats показываем (это игрок чей UI у нас)
        "var myPlHnd: Integer = GetPlayerHandleInterfaceIO; "
        "var myPlInd: Integer = GetPlayerIndexByHandle(myPlHnd); "
        "if myPlInd < 0 then myPlInd := 0; "
        "for plInd := 0 to gc_MaxPlayerCount-1 do begin "
        "  var plh: Integer = GetPlayerHandleByIndex(plInd); "
        "  if plh = 0 then continue; "
        "  count := GetPlayerGameObjectsCountByHandle(plh); "
        "  for i := 0 to count-1 do begin "
        "    hnd := GetGameObjectHandleByIndex(i, plh); "
        "    if not GetGameObjectPlayableObjectByHandle(hnd) then continue; "
        "    if not GetGameObjectVisibleByHandle(hnd) then continue; "
        "    pObj := _unit_GetTObj(hnd); "
        "    if pObj = nil then continue; "
        "    cid := TObj(pObj).cid; "
        "    id := TObj(pObj).id; "
        "    if gObjProp[cid][id].bbuilding then continue; "
        "    key := cid * KEY_MULT + id; "
        "    if gIntegerList.IndexOf(key) >= 0 then continue; "
        "    gIntegerList.Add(key); "
        // Inner loop: find all same-type visible units, accumulate.
        "    var n: Integer = 0; "
        "    var sumX, sumY, sumZ: Float; "
        "    var sumHp: Integer = 0; "
        "    var p2, i2, h2, c2: Integer; "
        "    var pObj2: Pointer; "
        "    for p2 := 0 to gc_MaxPlayerCount-1 do begin "
        "      var plh2: Integer = GetPlayerHandleByIndex(p2); "
        "      if plh2 = 0 then continue; "
        "      c2 := GetPlayerGameObjectsCountByHandle(plh2); "
        "      for i2 := 0 to c2-1 do begin "
        "        h2 := GetGameObjectHandleByIndex(i2, plh2); "
        "        if not GetGameObjectPlayableObjectByHandle(h2) then continue; "
        "        if not GetGameObjectVisibleByHandle(h2) then continue; "
        "        pObj2 := _unit_GetTObj(h2); "
        "        if pObj2 = nil then continue; "
        "        if (TObj(pObj2).cid <> cid) or (TObj(pObj2).id <> id) then continue; "
        "        n := n + 1; "
        "        sumX := sumX + GetGameObjectPositionXByHandle(h2); "
        "        sumY := sumY + GetGameObjectPositionYByHandle(h2); "
        "        sumZ := sumZ + GetGameObjectPositionZByHandle(h2); "
        "        sumHp := sumHp + TObj(pObj2).hp; "
        "      end; "
        "    end; "
        "    if n >= %d then begin "
        "      var cx: Float = sumX / n; "
        "      var cy: Float = sumY / n + %g; "
        "      var cz: Float = sumZ / n; "
        "      var avghp: Integer = sumHp div n; "
        // Total damage = sum-of-weapons на одного юнита × n. Damage
        // берём из objbase ИГРОКА которого юнит (используем plInd
        // от outer-loop — этот игрок имеет хотя бы один юнит этой группы).
        // Используем myPlInd (локального игрока) — damage учитывает
        // ЕГО апгрейды. Иначе показываем stats от случайного владельца
        // первого юнита группы.
        // Nil-check на weapon[w]: после некоторых апгрейдов часть
        // weapon-слотов = nil → раньше крашили на read 0x30 (damage offset).
        "      var perUnitDmg: Integer = 0; "
        "      var w: Integer; "
        "      for w := 0 to gc_obj_MaxWeapon-1 do "
        "        if gPlayer[myPlInd].objbase[cid][id].weapon[w] <> nil then "
        "          perUnitDmg := perUnitDmg + gPlayer[myPlInd].objbase[cid][id].weapon[w].damage; "
        "      var totalDmg: Integer = perUnitDmg * n; "
        "      var txt: String = IntToStr(n) + ' | DMG ' + IntToStr(totalDmg) + ' | HP ' + IntToStr(avghp); "
        "      DebugTextWrite('ug'+IntToStr(key), 'sans14', txt, "
        "                     cx, cy, cz, %g, 1.0, 1.0, 1.0, 1.0, 0, 0); "
        "    end; "
        "  end; "
        "end; ",
        g_cfg.min_group, g_cfg.height_offset, g_cfg.text_scale);
}

static unsigned __stdcall worker(void*) {
    c3::log_line("[unit_groups] worker started tid=%lu\n", GetCurrentThreadId());
    Sleep(2000);
    c3::log_line("[unit_groups] post-sleep, entering loop\n");

    bool was_active = false;

    for (;;) {
        DWORD now = GetTickCount();
        if (now - g_last_ini_check > 1500 || g_last_ini_check == 0) {
            c3::log_line("[unit_groups] reading config\n");
            read_cfg();
            c3::log_line("[unit_groups] config read, enabled=%d\n", (int)g_cfg.enabled);
            g_last_ini_check = now;
        }
        c3::log_line("[unit_groups] calling GetProjectModeInt\n");
        int mode = c3::GetProjectModeInt()();
        c3::log_line("[unit_groups] GetProjectModeInt returned %d\n", mode);
        // mode: 0=menu, 1=editor, 2=match. Visual overlays активны в обоих.
        bool in_world = (mode == 1) || (mode == 2);
        bool active = in_world && g_cfg.enabled;
        bool in_match = in_world;  // alias для совместимости с heartbeat-логом

        // Heartbeat: каждые ~5 сек логируем что worker жив и что видит
        static int hb_counter = 0;
        if ((hb_counter++ % 10) == 0) {
            c3::log_line("[unit_groups] heartbeat: enabled=%d mode=%d in_match=%d active=%d\n",
                         (int)g_cfg.enabled, mode, (int)in_match, (int)active);
        }

        if (active != was_active) {
            c3::log_line("[unit_groups] state: %s\n", active ? "ACTIVE" : "INACTIVE");
            if (!active) {
                // Cleanup text on disable
                c3::EvaluateCodeThread()(c3::make_delphi_string("DebugTextClean('');"));
            }
            was_active = active;
        }

        if (active) {
            char buf[8192];
            build_apply(buf, sizeof(buf));
            bool ok = c3::EvaluateCodeThread()(c3::make_delphi_string(buf));
            static int log_counter = 0;
            // Логируем результат каждый ~5 секунд (избегаем спама)
            if ((log_counter++ % 20) == 0) {
                c3::log_line("[unit_groups] eval returned %d (script len=%zu)\n",
                             (int)ok, strlen(buf));
            }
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
        c3::log_attach_banner("unit_groups.dll");
        if (!c3::verify_game_version()) return TRUE;
        _beginthreadex(nullptr, 0, worker, nullptr, 0, nullptr);
    }
    return TRUE;
}
