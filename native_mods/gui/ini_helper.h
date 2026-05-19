// ini_helper.h — тонкая обёртка над GetPrivateProfile* / WritePrivateProfile*.
//
// Все функции работают с одним глобальным INI-путём, заданным через
// ini::set_path(). Это упрощает API вызывающего: не нужно везде таскать
// путь. Для GUI этого достаточно — у нас один c3patch.ini рядом с exe.

#pragma once

#include <stddef.h>

namespace ini {

void  set_path(const char *path);
const char *get_path();

// Readers. Возврат: значение из INI или fallback если ключ отсутствует/невалиден.
int   get_int   (const char *section, const char *key, int   fallback);
bool  get_bool  (const char *section, const char *key, bool  fallback);
float get_float (const char *section, const char *key, float fallback);
void  get_string(const char *section, const char *key, const char *fallback,
                  char *out, size_t outlen);

// Writers. Возврат: true = WritePrivateProfileString вернул TRUE.
bool  set_int   (const char *section, const char *key, int   value);
bool  set_bool  (const char *section, const char *key, bool  value);
bool  set_float (const char *section, const char *key, float value);
bool  set_string(const char *section, const char *key, const char *value);

}  // namespace ini
