// ini_helper.h - thin wrapper over GetPrivateProfile* / WritePrivateProfile*.
//
// All functions operate on a single global INI path configured via
// ini::set_path(). This simplifies caller code by avoiding passing the path
// everywhere; sufficient for the GUI, which uses a single c3patch.ini next
// to the executable.

#pragma once

#include <stddef.h>

namespace ini {

void  set_path(const char *path);
const char *get_path();

// Readers. Returns the value from INI, or fallback if missing/invalid.
int   get_int   (const char *section, const char *key, int   fallback);
bool  get_bool  (const char *section, const char *key, bool  fallback);
float get_float (const char *section, const char *key, float fallback);
void  get_string(const char *section, const char *key, const char *fallback,
                  char *out, size_t outlen);

// Writers. Returns true if WritePrivateProfileString returned TRUE.
bool  set_int   (const char *section, const char *key, int   value);
bool  set_bool  (const char *section, const char *key, bool  value);
bool  set_float (const char *section, const char *key, float value);
bool  set_string(const char *section, const char *key, const char *value);

}  // namespace ini
