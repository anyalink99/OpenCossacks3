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

// ── R3 callback types (forward — referenced by HostApi struct) ─────

typedef void (*HotkeyCallback)(void *user_data);

// Built-in events host publishes: "on_tick", "on_match_start",
// "on_match_end", "on_second". Plus any custom topic published via
// `publish()` from any plugin (overlap with MessageCallback dispatch).
typedef void (*EventCallback)(const char *event, const void *data,
                               int data_size, void *user_data);

// Cross-plugin pub/sub callback.
typedef void (*MessageCallback)(const char *topic, const void *data,
                                 int data_size, void *user_data);

// Hotkey modifier flags (bit mask).
enum HotkeyMod {
    HOTKEY_MOD_NONE  = 0,
    HOTKEY_MOD_CTRL  = 1,
    HOTKEY_MOD_SHIFT = 2,
    HOTKEY_MOD_ALT   = 4,
};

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

    // ── R3 EXTENSIONS (api_version >= 2) ─────────────────────────────
    // Старые плагины с api_version=1 не вызывают эти методы → safe.

    // R3a — Iterate game state без DWS-eval. Все методы — wrappers
    // вокруг DWS-natives, но callable из C++.
    int   (*get_player_count)();                              // gc_MaxPlayerCount = 12
    int   (*get_player_handle)(int idx);                      // 0 = no such player
    int   (*get_unit_count)(int plh);                         // # objects this player owns
    int   (*get_unit_handle)(int plh, int idx);               // hnd of nth object
    float (*get_unit_pos_x)(int hnd);
    float (*get_unit_pos_y)(int hnd);
    float (*get_unit_pos_z)(int hnd);
    bool  (*get_unit_visible)(int hnd);
    bool  (*get_unit_playable)(int hnd);
    int   (*get_project_mode_int)();                          // duplicate of get_project_mode

    // R3b — Hotkey API. vk_code = Windows virtual-key code (VK_*),
    // mods = bitmask of HOTKEY_MOD_*. Callback runs on hotkey-poll
    // thread (NOT plugin tick thread) — keep fast.
    // Returns hotkey ID (>= 0) or -1 on failure (too many).
    int   (*register_hotkey)(const char *name, int vk_code, int mods,
                              HotkeyCallback cb, void *user_data);
    void  (*unregister_hotkey)(int hotkey_id);

    // R3c — Event subscription. Built-in events: "on_tick",
    // "on_match_start", "on_match_end", "on_second".
    // Callback runs on host worker thread.
    void  (*subscribe_event)(const char *event, EventCallback cb,
                              void *user_data);
    void  (*unsubscribe_event)(const char *event, EventCallback cb);

    // R3d — Cross-plugin pub/sub. Plugins can publish to ANY topic,
    // subscribe to ANY topic. data/size copy-by-reference (callback
    // must copy if needed beyond callback duration).
    void  (*publish)(const char *topic, const void *data, int data_size);
    void  (*subscribe_msg)(const char *topic, MessageCallback cb,
                            void *user_data);
    void  (*unsubscribe_msg)(const char *topic, MessageCallback cb);
};

const int HOST_API_VERSION = 2;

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
