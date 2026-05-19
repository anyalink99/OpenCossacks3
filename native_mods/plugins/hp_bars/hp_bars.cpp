// hp_bars.cpp — рисует HP-полоски над юнитами в world-space через
// DebugDrawLine. В C3 нет built-in HP-bar системы, рисуем сами.
//
// Подход:
// - Каждые ~150мс worker запускает большой pascal-скрипт через
//   EvaluateCodeThread.
// - Скрипт итерирует всех игроков и их game-objects, для не-зданий
//   считает hp_ratio = TObj.hp / objbase.maxhp.
// - Рисует две линии в world-space: зелёная (hp) + красная (damage).
//   Named ключи `hg<handle>` / `hr<handle>` — DebugDrawLine с одним
//   именем UPDATES существующую линию (не дублирует).
//
// Поля:
//   TObj.hp        — текущий HP
//   TObj.pl/cid/id — player index, country, unit type
//   gPlayer[pl].objbase[cid][id].maxhp — макс HP
//   gObjProp[cid][id].bbuilding — фильтр (не рисуем над зданиями)
//
// Известные ограничения:
// - Линии для мёртвых юнитов остаются в последней позиции до конца матча
//   или revert'а (т.к. движок не очищает named лайны автоматически).
// - Зависит от FPS DWS-eval не покрывает абсолютно каждый кадр; при
//   быстром движении камеры/юнитов полоска может «дёргаться».
// - Размер полоски в world units, не масштабируется под zoom камеры.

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
    bool  enabled        = false;
    float width          = 1.5f;   // world units wide
    float height_offset  = 1.5f;   // world units above unit origin (just above head)
    bool  show_buildings = false;
    int   update_ms      = 150;    // 6-7 FPS update rate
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

    g_cfg.enabled        = c3::config_bool("hp_bars", "enabled",        false, ini);
    g_cfg.width          = ini_float      ("hp_bars", "width",          1.5f,  ini);
    g_cfg.height_offset  = ini_float      ("hp_bars", "height_offset",  1.5f,  ini);
    g_cfg.show_buildings = c3::config_bool("hp_bars", "show_buildings", false, ini);
    g_cfg.update_ms      = c3::config_int ("hp_bars", "update_ms",      150,   ini);
    if (g_cfg.update_ms < 30)   g_cfg.update_ms = 30;
    if (g_cfg.update_ms > 2000) g_cfg.update_ms = 2000;
}

// ── Скрипты ─────────────────────────────────────────────────────────
//
// build_apply — большой for-loop по всем юнитам всех игроков.
// build_clean — попытка стереть все наши hp-линии (best effort).

static void build_apply(char *out, size_t out_size) {
    const char *building_filter = g_cfg.show_buildings
        ? ""
        : "if not gObjProp[TObj(pObj).cid][TObj(pObj).id].bbuilding then ";

    // DebugDrawLine с одним name НЕ заменяет старую линию а добавляет
    // новую. Поэтому каждый тик ОЧИЩАЕМ все debug-линии перед redraw'ом.
    //
    // `DebugDrawClean('')` — пустая Delphi-строка передаётся как nil
    // указатель, что в native-коде триггерит ветку «удалить ВСЕ записи»
    // (см. decompiled/debug.c:179). Дёшево и эффективно. Минус: стирает
    // линии из других мест если они есть (но обычно DebugDraw используется
    // только для debug-отладки projectiles, у нас в normal-game empty).
    snprintf(out, out_size,
        "var i, j, count, hnd, maxhp: Integer; "
        "var pObj: Pointer; "
        "var x, y, z, hp_ratio, px1, px2, py, pz, split: Float; "
        "var plhnd: Integer; "
        // Clear ALL debug lines (pass empty string = nil → clears all).
        "DebugDrawClean(''); "
        // Now draw current frame.
        "for i := 0 to gc_MaxPlayerCount-1 do begin "
        "  plhnd := GetPlayerHandleByIndex(i); "
        "  if plhnd <> 0 then begin "
        "    count := GetPlayerGameObjectsCountByHandle(plhnd); "
        "    for j := 0 to count-1 do begin "
        "      hnd := GetGameObjectHandleByIndex(j, plhnd); "
        "      pObj := _unit_GetTObj(hnd); "
        "      if pObj <> nil then begin "
        "        %s "
        "        begin "
        "          maxhp := gPlayer[TObj(pObj).pl].objbase[TObj(pObj).cid][TObj(pObj).id].maxhp; "
        "          if maxhp > 0 then begin "
        "            hp_ratio := TObj(pObj).hp / maxhp; "
        "            if hp_ratio > 1.0 then hp_ratio := 1.0; "
        "            if hp_ratio < 0.0 then hp_ratio := 0.0; "
        "            x := GetGameObjectPositionXByHandle(hnd); "
        "            y := GetGameObjectPositionYByHandle(hnd); "
        "            z := GetGameObjectPositionZByHandle(hnd); "
        "            px1 := x - %g; "
        "            px2 := x + %g; "
        "            py := y + %g; "
        "            pz := z; "
        "            split := px1 + (px2 - px1) * hp_ratio; "
        "            DebugDrawLine('hg'+IntToStr(hnd), px1, py, pz, split, py, pz, 0, 1, 0); "
        "            DebugDrawLine('hr'+IntToStr(hnd), split, py, pz, px2, py, pz, 1, 0, 0); "
        "          end; "
        "        end; "
        "      end; "
        "    end; "
        "  end; "
        "end; ",
        building_filter,
        g_cfg.width / 2.0f, g_cfg.width / 2.0f, g_cfg.height_offset);
}

// Попытка очистить все наши HP-линии. Итерируем handle-range 0..3000
// (примерно лимит юнитов на тяжёлой карте) и вызываем DebugDrawClean
// для каждого. 6000 вызовов, разовая операция при выключении.
static void build_clean(char *out, size_t out_size) {
    snprintf(out, out_size,
        "var i: Integer; "
        "for i := 0 to 3000 do begin "
        "  DebugDrawClean('hg'+IntToStr(i)); "
        "  DebugDrawClean('hr'+IntToStr(i)); "
        "end; "
    );
}

// ── Worker ──────────────────────────────────────────────────────────
static unsigned __stdcall worker(void*) {
    c3::log_line("[hp_bars] worker started tid=%lu\n", GetCurrentThreadId());
    Sleep(2000);

    bool active = false;          // applying tick by tick?
    bool was_active = false;      // applied in prev iter?

    for (;;) {
        // Re-read config каждые ~1.5 сек чтобы поддержать toggle.
        DWORD now = GetTickCount();
        if (now - g_last_ini_check > 1500 || g_last_ini_check == 0) {
            read_cfg();
            g_last_ini_check = now;
        }

        int mode = c3::GetProjectModeInt()();
        // mode: 0=menu, 1=editor, 2=match. Visual overlays активны в обоих
        // edit+match режимах (юниты на сцене есть в обоих).
        bool in_world = (mode == 1) || (mode == 2);
        active = in_world && g_cfg.enabled;

        if (active != was_active) {
            c3::log_line("[hp_bars] state: %s (enabled=%d, in_match=%d)\n",
                         active ? "ACTIVE" : "INACTIVE",
                         (int)g_cfg.enabled, (int)in_world);
            if (!active) {
                // Cleanup при переходе ACTIVE → INACTIVE
                char clean_buf[1024];
                build_clean(clean_buf, sizeof(clean_buf));
                c3::EvaluateCodeThread()(c3::make_delphi_string(clean_buf));
            }
            was_active = active;
        }

        if (active) {
            char buf[4096];
            build_apply(buf, sizeof(buf));
            c3::EvaluateCodeThread()(c3::make_delphi_string(buf));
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
        c3::log_attach_banner("hp_bars.dll");
        if (!c3::verify_game_version()) return TRUE;
        _beginthreadex(nullptr, 0, worker, nullptr, 0, nullptr);
    }
    return TRUE;
}
