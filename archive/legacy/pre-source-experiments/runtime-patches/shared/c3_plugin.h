// c3_plugin.h - Plugin contract for the host-based architecture.
//
// Host DLL (`c3patch.dll`) loads plugin DLLs from `plugins/*.dll`, looks up
// exported `c3plugin_*` functions, and ticks them on its worker thread.
//
// Advantages of the host pattern:
//   - Single worker thread for the entire patch (instead of N threads), one
//     INI poll, one logging call site -> lower overhead
//   - Thinner plugins: no DllMain, _beginthreadex, or INI polling needed -
//     the host handles all of that
//   - Standardized HostApi: log, safe_eval, config, game state shared by
//     all plugins
//
// A plugin MUST export 4 functions:
//   c3plugin_manifest() -> PluginManifest* - metadata (name, interval)
//   c3plugin_init(api*) - called ONCE on load
//   c3plugin_tick() - called periodically by the host on schedule
//   c3plugin_shutdown() - called on unload
//
// A plugin may (optionally) define DllMain for CRT init, etc.
// (`/MT` static CRT linkage requires a DllMain, even an empty one).

#pragma once

#include <windows.h>
#include <stdint.h>

namespace c3 {

// -- R3 callback types (forward - referenced by HostApi struct) -----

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

// -- Plugin manifest ------------------------------------------------
struct PluginManifest {
    const char *name;              // plugin name for logging ("cheats")
    const char *version;           // semver-like ("1.0.0")
    int         interval_ms;       // how often host ticks (200 = 5 FPS)
    int         run_in_menu;       // 1 = tick even in mode!=2 (visual plugins)
};

// -- HostApi: everything the host provides to a plugin --------------
struct HostApi {
    // Struct version for forward compatibility. Bump on API changes.
    int api_version;

    // Logging - writes to c3patch.log with [plugin_name] prefix.
    void (*log)(const char *plugin_name, const char *fmt, ...);

    // DWS Eval with perf metrics, returns success. plugin_name is used for
    // compile-fail / slow-dispatch logs.
    bool (*safe_eval)(const char *plugin_name, const char *script);

    // GetProjectModeInt: 0=menu, 1=editor, 2=match.
    int (*get_project_mode)();

    // Config readers (reads from c3patch.ini).
    int  (*config_int) (const char *section, const char *key, int  fallback);
    bool (*config_bool)(const char *section, const char *key, bool fallback);
    void (*config_str) (const char *section, const char *key,
                        const char *fallback, char *out, size_t outlen);
    float (*config_float)(const char *section, const char *key, float fallback);

    // Path to c3patch.ini (for special use cases where a plugin reads its
    // own section via Win32 INI helpers directly).
    const char *ini_path;

    // Host HMODULE (c3patch.dll), in case a plugin needs anything from it
    // (rare).
    HMODULE host_self;

    // -- R3 EXTENSIONS (api_version >= 2) -----------------------------
    // Older plugins built for api_version=1 do not call these -> safe.

    // R3a - Iterate game state without DWS eval. All methods wrap DWS
    // natives, callable directly from C++.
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

    // R3b - Hotkey API. vk_code = Windows virtual-key code (VK_*),
    // mods = bitmask of HOTKEY_MOD_*. Callback runs on hotkey-poll
    // thread (NOT plugin tick thread) - keep fast.
    // Returns hotkey ID (>= 0) or -1 on failure (too many).
    int   (*register_hotkey)(const char *name, int vk_code, int mods,
                              HotkeyCallback cb, void *user_data);
    void  (*unregister_hotkey)(int hotkey_id);

    // R3c - Event subscription. Built-in events: "on_tick",
    // "on_match_start", "on_match_end", "on_second".
    // Callback runs on host worker thread.
    void  (*subscribe_event)(const char *event, EventCallback cb,
                              void *user_data);
    void  (*unsubscribe_event)(const char *event, EventCallback cb);

    // R3d - Cross-plugin pub/sub. Plugins can publish to ANY topic,
    // subscribe to ANY topic. data/size passed by reference (callback
    // must copy if needed beyond callback duration).
    void  (*publish)(const char *topic, const void *data, int data_size);
    void  (*subscribe_msg)(const char *topic, MessageCallback cb,
                            void *user_data);
    void  (*unsubscribe_msg)(const char *topic, MessageCallback cb);
};

const int HOST_API_VERSION = 2;

// -- Plugin export signatures ---------------------------------------
typedef const PluginManifest* (*PluginManifestFn)(void);
typedef void  (*PluginInitFn)(const HostApi *api);
typedef void  (*PluginTickFn)(void);
typedef void  (*PluginShutdownFn)(void);

// -- Self-describing schema (for INI auto-population + GUI rendering) -
//
// Each plugin exports `c3plugin_get_schema()` returning a static
// const PluginSchema*. On load, the host:
//   1. Calls get_schema
//   2. For each field: if the key is MISSING in INI, writes the default
//   3. If present, leaves it untouched (preserves user customizations)
//
// The GUI (separate process c3patch_gui.exe):
//   1. Reads [loader] plugins= from INI
//   2. Calls LoadLibrary on each plugin DLL
//   3. Calls GetProcAddress for get_schema -> renders UI
//   4. On field commit, calls WritePrivateProfile directly to INI
//
// IMPORTANT: the schema export must NOT depend on HostApi (must not touch
// g_api). It is purely static data returned prior to init.

enum FieldType {
    FT_BOOL,                // checkbox / 0|1
    FT_INT,                 // numeric integer
    FT_FLOAT,               // numeric float
    FT_STRING,              // free-text
    FT_INT_ENUM,            // discrete int values, enum_int_vals + enum_labels
    FT_STRING_ENUM,         // discrete string values, enum_str_vals + enum_labels
    FT_PEACETIME_SPECIAL,   // ad-hoc widget (preset combo + custom checkbox)
                            //   stored as one int in INI; GUI knows how to render it
};

struct PluginField {
    const char *key;            // INI key (required)
    const char *label;          // GUI label (NULL -> use key)
    const char *tooltip;        // GUI tooltip (NULL -> none)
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

// Magic export names (host resolves via GetProcAddress).
#define C3_PLUGIN_EXPORT_MANIFEST  "c3plugin_manifest"
#define C3_PLUGIN_EXPORT_INIT      "c3plugin_init"
#define C3_PLUGIN_EXPORT_TICK      "c3plugin_tick"
#define C3_PLUGIN_EXPORT_SHUTDOWN  "c3plugin_shutdown"
#define C3_PLUGIN_EXPORT_SCHEMA    "c3plugin_get_schema"

}  // namespace c3
