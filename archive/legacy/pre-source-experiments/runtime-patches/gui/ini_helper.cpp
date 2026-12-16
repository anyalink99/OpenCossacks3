#include "ini_helper.h"

#include <windows.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

namespace ini {

static char g_path[MAX_PATH] = {};

void set_path(const char *path) {
    if (!path) { g_path[0] = '\0'; return; }
    strncpy_s(g_path, sizeof(g_path), path, _TRUNCATE);
}

const char *get_path() { return g_path; }

int get_int(const char *section, const char *key, int fallback) {
    return (int)GetPrivateProfileIntA(section, key, fallback, g_path);
}

bool get_bool(const char *section, const char *key, bool fallback) {
    char buf[16];
    GetPrivateProfileStringA(section, key, fallback ? "1" : "0",
                              buf, sizeof(buf), g_path);
    if (!buf[0]) return fallback;
    if (_stricmp(buf, "1") == 0 || _stricmp(buf, "true") == 0 ||
        _stricmp(buf, "yes") == 0 || _stricmp(buf, "on") == 0) return true;
    if (_stricmp(buf, "0") == 0 || _stricmp(buf, "false") == 0 ||
        _stricmp(buf, "no") == 0 || _stricmp(buf, "off") == 0) return false;
    return fallback;
}

float get_float(const char *section, const char *key, float fallback) {
    char buf[64], fb[32];
    snprintf(fb, sizeof(fb), "%g", fallback);
    GetPrivateProfileStringA(section, key, fb, buf, sizeof(buf), g_path);
    char *end = nullptr;
    float v = (float)strtod(buf, &end);
    return (end == buf) ? fallback : v;
}

void get_string(const char *section, const char *key, const char *fallback,
                 char *out, size_t outlen) {
    GetPrivateProfileStringA(section, key, fallback ? fallback : "",
                              out, (DWORD)outlen, g_path);
}

bool set_int(const char *section, const char *key, int value) {
    char buf[32];
    snprintf(buf, sizeof(buf), "%d", value);
    return WritePrivateProfileStringA(section, key, buf, g_path) != 0;
}

bool set_bool(const char *section, const char *key, bool value) {
    return WritePrivateProfileStringA(section, key, value ? "1" : "0", g_path) != 0;
}

bool set_float(const char *section, const char *key, float value) {
    char buf[32];
    snprintf(buf, sizeof(buf), "%g", value);
    return WritePrivateProfileStringA(section, key, buf, g_path) != 0;
}

bool set_string(const char *section, const char *key, const char *value) {
    return WritePrivateProfileStringA(section, key, value ? value : "",
                                       g_path) != 0;
}

}  // namespace ini
