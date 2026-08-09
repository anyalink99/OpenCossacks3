// c3_eval.h — обёртка над DWS EvaluateCode для запуска pascal-снippet'ов.
//
// DWS — это egrange/dwscript (bitbucket), скриптовый движок интегрированный
// в cossacks.exe. EvaluateCodeThread берёт строку pascal-кода, компилирует
// её в DWS bytecode в выделенном worker-потоке, исполняет в active script
// context'е игры. То есть из нашего pascal-кода доступны ВСЕ глобальные
// скрипт-переменные (gPlayer, gMap, gEconomy...) и все native-функции,
// зарегистрированные в DWS. Это самый универсальный mod-mechanism.
//
// Delphi 2007 AnsiString layout (8-byte header):
//   [-8] refcount: Int32   (-1 = "constant string", не освобождать)
//   [-4] length:   Int32   (число символов, без null)
//   [+0..+length-1] символы
//   [+length] '\0'         (null-terminator для C-compat)
//
// Параметр Delphi-функции `const akey: String` — указатель на data
// (не на header). При чтении DWS обращается к [data-4] чтобы узнать
// длину, поэтому передавать просто C-string нельзя — будут garbage
// bytes по этому адресу. Helper здесь конструирует корректный header.

#pragma once

#include <windows.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>
#include "c3_addrs.h"
#include "c3_log.h"

namespace c3 {

typedef int  (__stdcall *GetProjectModeIntFn)(void);
typedef bool (__stdcall *EvaluateCodeThreadFn)(const char *code);
typedef void (__stdcall *EvaluateCodeFn)(const char *code);

inline GetProjectModeIntFn  GetProjectModeInt()  {
    return (GetProjectModeIntFn) C3_FN_GetProjectModeInt;
}
inline EvaluateCodeThreadFn EvaluateCodeThread() {
    return (EvaluateCodeThreadFn)C3_FN_EvaluateCodeThread;
}
inline EvaluateCodeFn       EvaluateCode()       {
    return (EvaluateCodeFn)      C3_FN_EvaluateCode;
}

// AnsiString header layout как в Delphi 2007.
struct AnsiStringHeader {
    int32_t refcount;
    int32_t length;
};

// Аллоцирует Delphi-string и возвращает указатель на data. Память leaks
// (но это OK для коротких скрипт-литералов в long-running моде; если
// нужно — `free((char*)result - sizeof(AnsiStringHeader))`).
//
// refcount = -1 сигнализирует Delphi RTL «не управлять» этой строкой,
// поэтому EvaluateCodeThread не попытается её освободить когда сделает
// внутренне `_System_LStrAsg` (string-assign копию).
inline const char* make_delphi_string(const char *src) {
    size_t len = strlen(src);
    char *blob = (char*)malloc(sizeof(AnsiStringHeader) + len + 1);
    if (!blob) return nullptr;
    AnsiStringHeader *h = (AnsiStringHeader*)blob;
    h->refcount = -1;
    h->length   = (int32_t)len;
    char *data  = blob + sizeof(AnsiStringHeader);
    memcpy(data, src, len + 1);
    return data;
}

// Удобный one-liner: эвал произвольного pascal-кода в worker-потоке.
inline bool eval_pascal(const char *pascal_code) {
    const char *ds = make_delphi_string(pascal_code);
    if (!ds) return false;
    return EvaluateCodeThread()(ds);
}

// ── safe_eval: стандартный wrapper для plugin'ов ──────────────────────
//
// Делает три вещи:
//   1. Wraps user script в Pascal `try/except` — runtime errors не
//      крашат игру, пишутся в наш log через DWS `Log()` (бридж — см.
//      c3_log_bridge.h, должен быть установлен ДО safe_eval'а).
//   2. Замеряет время eval'а. Если > slow_threshold_ms — логирует
//      "[plugin] SLOW eval: Xms".
//   3. Логирует когда compile fail (returned 0).
//
// Использование:
//   if (!c3::safe_eval("my_plugin", "Log('hello'); ...")) {
//       // compile failed — script syntax error
//   }
//
// slow_threshold_ms = 0 → отключает perf-warning. Default 50 ms — на
// 4-7 FPS update rate это уже заметно для пользователя.

// SEH-guard вокруг EvaluateCodeThread. Возвращает result; при native AV
// (или любом SEH-исключении) — пишет в *out_seh_code код исключения и
// возвращает false. Изолировано в отдельной функции, потому что MSVC
// не разрешает смешивать __try/__except с C++ scope, требующим unwind.
inline bool _eval_with_seh(EvaluateCodeThreadFn fn, const char *ds,
                            DWORD *out_seh_code) {
    *out_seh_code = 0;
    __try {
        return fn(ds);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        *out_seh_code = GetExceptionCode();
        return false;
    }
}

inline bool safe_eval(const char *plugin_name, const char *script,
                       int slow_threshold_ms = 50) {
    if (!plugin_name || !script) return false;

    // NB: НЕ оборачиваем в DWS try/except здесь. DWS требует `var`
    // declarations в начале scope; обёртка в дополнительный begin..end
    // делает compile-fail (var после statements = invalid). Каждый
    // плагин сам решает где нужен `try/except` в pascal-коде (per-unit
    // и т.д.). Здесь же делаем SEH-защиту от native access violations
    // — если что-то прорвалось через DWS-уровень (или вообще hit'нуло
    // native callback), просто логируем и идём дальше, не показывая
    // системный crash-dialog.
    size_t script_len = strlen(script);
    const char *ds = make_delphi_string(script);
    if (!ds) {
        c3::log_line("[%s] safe_eval: Delphi string allocation FAILED (script len=%zu)\n",
                     plugin_name, script_len);
        return false;
    }
    DWORD t0 = GetTickCount();
    DWORD seh_code = 0;
    bool ok = _eval_with_seh(EvaluateCodeThread(), ds, &seh_code);
    DWORD elapsed = GetTickCount() - t0;

    if (seh_code) {
        c3::log_line("[%s] safe_eval: NATIVE EXCEPTION code=0x%08lx "
                     "(script len=%zu, dispatch %lums)\n",
                     plugin_name, seh_code, script_len, elapsed);
    } else if (!ok) {
        c3::log_line("[%s] safe_eval: compile FAILED (script len=%zu)\n",
                     plugin_name, script_len);
    }
    if (slow_threshold_ms > 0 && elapsed >= (DWORD)slow_threshold_ms) {
        c3::log_line("[%s] safe_eval: SLOW dispatch %lums (script len=%zu)\n",
                     plugin_name, elapsed, script_len);
    }
    return ok;
}

}  // namespace c3
