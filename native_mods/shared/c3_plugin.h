// c3_plugin.h — Plugin contract для host-based архитектуры.
//
// Host DLL (`c3patch.dll`) загружает plugin DLL'и из `plugins/*.dll`,
// находит экспортированные функции `c3plugin_*`, и тикает их в своём
// worker-потоке.
//
// Плюсы host-pattern'а:
//   - Один worker-thread на весь патч (вместо N threads), один INI-poll,
//     один лог-call site → меньше overhead'а
//   - Plugin становится тоньше: не нужны DllMain, _beginthreadex,
//     ini-polling — host этим занимается
//   - Standardized HostApi: log, safe_eval, config, game state — общий
//     для всех плагинов
//
// Plugin ОБЯЗАН экспортировать 4 функции:
//   c3plugin_manifest() → PluginManifest* — metadata (name, interval)
//   c3plugin_init(api*) — вызывается ОДИН РАЗ при загрузке
//   c3plugin_tick() — вызывается периодически host'ом по schedule'у
//   c3plugin_shutdown() — вызывается при выгрузке
//
// Plugin может (но не обязан) иметь DllMain для CRT-init и т.п.
// (`/MT` static-CRT-linkage требует DllMain даже пустой).

#pragma once

#include <windows.h>
#include <stdint.h>

namespace c3 {

// ── Plugin manifest ────────────────────────────────────────────────
struct PluginManifest {
    const char *name;              // имя плагина для лога ("cheats")
    const char *version;           // semver-like ("1.0.0")
    int         interval_ms;       // как часто host тикает (200 = 5 FPS)
    int         run_in_menu;       // 1 = тикать и в mode!=2 (визуал-плагины)
};

// ── HostApi: всё что host даёт плагину ──────────────────────────────
struct HostApi {
    // Версия структуры для forward-compat. Бамп при изменении API.
    int api_version;

    // Logging — пишет в c3patch.log с префиксом [plugin_name].
    void (*log)(const char *plugin_name, const char *fmt, ...);

    // DWS Eval с perf-metrics, returns success. plugin_name используется
    // для логов compile-fail / slow-dispatch.
    bool (*safe_eval)(const char *plugin_name, const char *script);

    // GetProjectModeInt: 0=menu, 1=editor, 2=match.
    int (*get_project_mode)();

    // Config readers (читает из c3patch.ini).
    int  (*config_int) (const char *section, const char *key, int  fallback);
    bool (*config_bool)(const char *section, const char *key, bool fallback);
    void (*config_str) (const char *section, const char *key,
                        const char *fallback, char *out, size_t outlen);
    float (*config_float)(const char *section, const char *key, float fallback);

    // Путь к c3patch.ini (для special use cases — например plugin
    // хочет читать свою отдельную секцию INI-helper'ами).
    const char *ini_path;

    // HMODULE host'а (c3patch.dll), на случай если plugin'у нужно
    // что-то от него (rare).
    HMODULE host_self;
};

const int HOST_API_VERSION = 1;

// ── Plugin export signatures ───────────────────────────────────────
typedef const PluginManifest* (*PluginManifestFn)(void);
typedef void  (*PluginInitFn)(const HostApi *api);
typedef void  (*PluginTickFn)(void);
typedef void  (*PluginShutdownFn)(void);

// ── Self-describing schema (для INI auto-population + GUI rendering) ─
//
// Каждый плагин экспортирует `c3plugin_get_schema()` — статический
// const PluginSchema*. Host при загрузке:
//   1. Зовёт get_schema
//   2. Для каждого field: если ключа НЕТ в INI — пишет default
//   3. Если есть — не трогает (preserve user customisations)
//
// GUI (отдельный процесс c3patch_gui.exe):
//   1. Читает [loader] plugins= из INI
//   2. LoadLibrary каждый plugin DLL
//   3. GetProcAddress get_schema → рендерит UI
//   4. На commit'е поля — WritePrivateProfile прямо в INI
//
// IMPORTANT: schema export не должен зависеть от HostApi (не звать
// g_api ничего). Это чисто статика, отдаваемая до init.

enum FieldType {
    FT_BOOL,                // checkbox / 0|1
    FT_INT,                 // numeric integer
    FT_FLOAT,               // numeric float
    FT_STRING,              // free-text
    FT_INT_ENUM,            // discrete int values, enum_int_vals + enum_labels
    FT_STRING_ENUM,         // discrete string values, enum_str_vals + enum_labels
    FT_PEACETIME_SPECIAL,   // ad-hoc widget (preset combo + custom checkbox)
                            //   stored as one int in INI; GUI знает как рендерить
};

struct PluginField {
    const char *key;            // INI key (required)
    const char *label;          // GUI label (NULL → use key)
    const char *tooltip;        // GUI tooltip (NULL → none)
    FieldType   type;
    // Defaults (exactly one used depending on type):
    bool        bdef;
    int         idef;
    float       fdef;
    const char *sdef;
    // Numeric bounds (FT_INT, FT_FLOAT):
    float       fmin, fmax, fstep;
    int         imin, imax;
    // Enums (FT_*_ENUM):
    const char *const *enum_labels;     // null-terminated array of labels
    const int         *enum_int_vals;   // for FT_INT_ENUM, same count as labels-1
    const char *const *enum_str_vals;   // for FT_STRING_ENUM
};

struct PluginSchema {
    int                schema_version;  // = 1 for now (forward-compat)
    const char        *section;         // INI section name (usually = plugin name)
    const char        *description;     // long description for GUI section header
    const PluginField *fields;
    int                field_count;
};

typedef const PluginSchema * (*PluginGetSchemaFn)(void);

// Magic export names (host ищет через GetProcAddress).
#define C3_PLUGIN_EXPORT_MANIFEST  "c3plugin_manifest"
#define C3_PLUGIN_EXPORT_INIT      "c3plugin_init"
#define C3_PLUGIN_EXPORT_TICK      "c3plugin_tick"
#define C3_PLUGIN_EXPORT_SHUTDOWN  "c3plugin_shutdown"
#define C3_PLUGIN_EXPORT_SCHEMA    "c3plugin_get_schema"

}  // namespace c3
