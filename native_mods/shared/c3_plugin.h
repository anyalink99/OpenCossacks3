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

// Magic export names (host ищет через GetProcAddress).
#define C3_PLUGIN_EXPORT_MANIFEST  "c3plugin_manifest"
#define C3_PLUGIN_EXPORT_INIT      "c3plugin_init"
#define C3_PLUGIN_EXPORT_TICK      "c3plugin_tick"
#define C3_PLUGIN_EXPORT_SHUTDOWN  "c3plugin_shutdown"

}  // namespace c3
