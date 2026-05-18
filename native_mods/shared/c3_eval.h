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
    return EvaluateCodeThread()(ds);
}

}  // namespace c3
