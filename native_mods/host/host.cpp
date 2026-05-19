// host.cpp — c3patch.dll, host для plugin-based архитектуры.
//
// loader.exe (c3patch.exe) инжектит ТОЛЬКО c3patch.dll. Эта dll сама
// loads плагины из plugins/*.dll (per [loader] plugins= в c3patch.ini),
// находит c3plugin_* exports, инициализирует, тикает по расписанию.
//
// Главный поток:
//   1. setup_log_path + log bridge
//   2. ждёт ~2 сек на game-init
//   3. читает c3patch.ini [loader] plugins=
//   4. для каждого DLL: LoadLibraryA + GetProcAddress 4 функций
//      + вызов c3plugin_init(&host_api)
//   5. main tick loop: для каждого plugin, если now-last>=interval_ms,
//      вызываем c3plugin_tick() + update last_tick. Sleep min(remaining
//      intervals, 50ms).
//   6. (когда умираем при unload) shutdown — не критично, OS cleanup.

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <process.h>

#include "../shared/c3_addrs.h"
#include "../shared/c3_eval.h"
#include "../shared/c3_log.h"
#include "../shared/c3_log_bridge.h"
#include "../shared/c3_config.h"
#include "../shared/c3_version.h"
#include "../shared/c3_plugin.h"

namespace {

struct LoadedPlugin {
    HMODULE                  hmod;
    const c3::PluginManifest *manifest;
    c3::PluginInitFn         init_fn;
    c3::PluginTickFn         tick_fn;
    c3::PluginShutdownFn     shutdown_fn;
    DWORD                    last_tick_ms;
};

constexpr int MAX_PLUGINS = 32;
LoadedPlugin g_plugins[MAX_PLUGINS];
int          g_plugin_count = 0;
HMODULE      g_self = nullptr;
char         g_ini_path[MAX_PATH] = {};

volatile bool g_shutting_down = false;
HANDLE        g_worker_thread = nullptr;
HWND          g_main_hwnd     = nullptr;

// ── HostApi impl ────────────────────────────────────────────────────

void api_log(const char *plugin_name, const char *fmt, ...) {
    char buf[2048];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(buf, sizeof(buf), fmt, ap);
    va_end(ap);
    c3::log_line("[%s] %s", plugin_name, buf);
}

bool api_safe_eval(const char *plugin_name, const char *script) {
    return c3::safe_eval(plugin_name, script);
}

int api_get_project_mode() {
    return c3::GetProjectModeInt()();
}

int api_config_int(const char *section, const char *key, int fallback) {
    return c3::config_int(section, key, fallback, g_ini_path);
}

bool api_config_bool(const char *section, const char *key, bool fallback) {
    return c3::config_bool(section, key, fallback, g_ini_path);
}

void api_config_str(const char *section, const char *key,
                    const char *fallback, char *out, size_t outlen) {
    c3::config_str(section, key, fallback, out, outlen, g_ini_path);
}

float api_config_float(const char *section, const char *key, float fallback) {
    char buf[64], fb[32];
    snprintf(fb, sizeof(fb), "%g", fallback);
    c3::config_str(section, key, fb, buf, sizeof(buf), g_ini_path);
    char *end = nullptr;
    float v = (float)strtod(buf, &end);
    return (end == buf) ? fallback : v;
}

c3::HostApi g_host_api = {
    /* api_version    */ c3::HOST_API_VERSION,
    /* log            */ api_log,
    /* safe_eval      */ api_safe_eval,
    /* get_project_mode */ api_get_project_mode,
    /* config_int     */ api_config_int,
    /* config_bool    */ api_config_bool,
    /* config_str     */ api_config_str,
    /* config_float   */ api_config_float,
    /* ini_path       */ g_ini_path,
    /* host_self      */ nullptr,
};

// ── Plugin loading ─────────────────────────────────────────────────

void load_plugin(const char *full_dll_path) {
    if (g_plugin_count >= MAX_PLUGINS) {
        c3::log_line("[host] MAX_PLUGINS exceeded, skipping %s\n", full_dll_path);
        return;
    }

    HMODULE hmod = LoadLibraryA(full_dll_path);
    if (!hmod) {
        c3::log_line("[host] LoadLibrary FAILED for %s (err %lu)\n",
                     full_dll_path, GetLastError());
        return;
    }

    auto manifest_fn = (c3::PluginManifestFn)GetProcAddress(hmod, C3_PLUGIN_EXPORT_MANIFEST);
    auto init_fn     = (c3::PluginInitFn)    GetProcAddress(hmod, C3_PLUGIN_EXPORT_INIT);
    auto tick_fn     = (c3::PluginTickFn)    GetProcAddress(hmod, C3_PLUGIN_EXPORT_TICK);
    auto shutdown_fn = (c3::PluginShutdownFn)GetProcAddress(hmod, C3_PLUGIN_EXPORT_SHUTDOWN);

    if (!manifest_fn || !init_fn || !tick_fn) {
        c3::log_line("[host] plugin %s missing exports (manifest=%p, init=%p, tick=%p)\n",
                     full_dll_path, manifest_fn, init_fn, tick_fn);
        FreeLibrary(hmod);
        return;
    }

    const c3::PluginManifest *m = manifest_fn();
    if (!m || !m->name) {
        c3::log_line("[host] plugin %s returned null/invalid manifest\n",
                     full_dll_path);
        FreeLibrary(hmod);
        return;
    }

    c3::log_line("[host] loaded plugin: %s v%s (interval %dms, run_in_menu=%d)\n",
                 m->name, m->version ? m->version : "?",
                 m->interval_ms, m->run_in_menu);

    LoadedPlugin &p = g_plugins[g_plugin_count++];
    p.hmod         = hmod;
    p.manifest     = m;
    p.init_fn      = init_fn;
    p.tick_fn      = tick_fn;
    p.shutdown_fn  = shutdown_fn;
    p.last_tick_ms = 0;

    init_fn(&g_host_api);
}

// CSV parser, in-place; returns count of tokens.
int split_csv(char *s, const char **out, int max_out) {
    int n = 0;
    char *p = s;
    while (*p && n < max_out) {
        while (*p == ' ' || *p == '\t') p++;
        if (!*p) break;
        out[n++] = p;
        while (*p && *p != ',') p++;
        if (*p == ',') *p++ = '\0';
    }
    for (int i = 0; i < n; i++) {
        char *e = (char*)out[i] + strlen(out[i]);
        while (e > out[i] && (e[-1] == ' ' || e[-1] == '\t' || e[-1] == '\r')) {
            *--e = '\0';
        }
    }
    return n;
}

void load_all_plugins_from_ini() {
    char ini_dir[MAX_PATH];
    strcpy_s(ini_dir, g_ini_path);
    char *slash = strrchr(ini_dir, '\\');
    if (!slash) {
        c3::log_line("[host] ini_path has no dir component: %s\n", g_ini_path);
        return;
    }
    *(slash + 1) = '\0';  // оставляем trailing '\'

    char plugins_csv[4096];
    DWORD n = GetPrivateProfileStringA("loader", "plugins", "",
                                        plugins_csv, sizeof(plugins_csv),
                                        g_ini_path);
    if (n == 0) {
        c3::log_line("[host] [loader] plugins= empty in %s\n", g_ini_path);
        return;
    }

    const char *tokens[32];
    int ntok = split_csv(plugins_csv, tokens, 32);
    c3::log_line("[host] loading %d plugin(s) from %s\n", ntok, g_ini_path);

    for (int i = 0; i < ntok; i++) {
        const char *rel = tokens[i];
        char full_path[MAX_PATH];
        if (rel[0] == '\\' || (strlen(rel) > 1 && rel[1] == ':')) {
            strcpy_s(full_path, rel);
        } else {
            snprintf(full_path, sizeof(full_path), "%s%s", ini_dir, rel);
        }
        load_plugin(full_path);
    }
}

// SEH-guard вокруг plugin tick. Любой crash в C++-коде плагина (или
// прорвавшийся native AV) логируется + worker продолжает работать,
// никакого системного crash-dialog. Изолировано в отдельной функции:
// MSVC не разрешает __try/__except в функциях с C++ unwinding scope.
void _call_plugin_tick_seh(c3::PluginTickFn fn, const char *name) {
    __try {
        fn();
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        c3::log_line("[host] plugin '%s' tick NATIVE EXCEPTION code=0x%08lx\n",
                     name, GetExceptionCode());
    }
}

// ── Main-window detection ────────────────────────────────────────────
//
// При старте game-процесса находим cossacks main HWND. В worker-loop'е
// каждые ~500ms проверяем IsWindow(g_main_hwnd) — если окно исчезло,
// значит game завершается (Application.Terminate уничтожает форму
// ДО того как Halt запустит FinalizeUnits/FastMM uninstall). Ставим
// g_shutting_down → worker корректно завершается ДО Delphi-finalize,
// и FastMM-warning «FreeMem after uninstall» не появится.
//
// Кэшируем HWND; при пропаже пробуем re-find (на случай legitimate
// recreate при fullscreen toggle / device reset). Только если новый
// тоже не найден — считаем что shutdown реально начался.

BOOL CALLBACK find_main_window_cb(HWND hwnd, LPARAM lparam) {
    DWORD pid = 0;
    GetWindowThreadProcessId(hwnd, &pid);
    if (pid != GetCurrentProcessId()) return TRUE;
    if (GetParent(hwnd) != nullptr)   return TRUE;
    if (!IsWindowVisible(hwnd))       return TRUE;
    RECT r;
    if (!GetClientRect(hwnd, &r))     return TRUE;
    // Hosting окно cossacks занимает экран — фильтруем мелочь (тoolbox'ы).
    if ((r.right - r.left) < 200 || (r.bottom - r.top) < 200) return TRUE;
    *(HWND*)lparam = hwnd;
    return FALSE;
}

HWND find_main_window() {
    HWND result = nullptr;
    EnumWindows(find_main_window_cb, (LPARAM)&result);
    return result;
}

// ── Main host loop ──────────────────────────────────────────────────
unsigned __stdcall host_worker(void *) {
    c3::log_line("[host] worker started tid=%lu\n", GetCurrentThreadId());
    Sleep(2000);  // дать game-init дозагрузиться

    load_all_plugins_from_ini();

    if (g_plugin_count == 0) {
        c3::log_line("[host] no plugins loaded, worker exits\n");
        return 0;
    }

    DWORD last_wcheck = 0;

    while (!g_shutting_down) {
        DWORD now = GetTickCount();

        // ── Main-window watch (≈ каждые 500ms) ──
        if (now - last_wcheck > 500) {
            last_wcheck = now;
            if (!g_main_hwnd) {
                g_main_hwnd = find_main_window();
            } else if (!IsWindow(g_main_hwnd)) {
                HWND nw = find_main_window();
                if (nw) {
                    c3::log_line("[host] main hwnd recreated: %p -> %p\n",
                                 g_main_hwnd, nw);
                    g_main_hwnd = nw;
                } else {
                    c3::log_line("[host] main hwnd gone, worker exiting "
                                 "(graceful pre-FastMM-uninstall stop)\n");
                    g_shutting_down = true;
                    break;
                }
            }
        }

        int mode = c3::GetProjectModeInt()();
        bool in_world = (mode == 1) || (mode == 2);

        DWORD next_due_in = 1000;  // max wait

        for (int i = 0; i < g_plugin_count; i++) {
            LoadedPlugin &p = g_plugins[i];
            // skip menu-only plugins when not in world
            if (!in_world && !p.manifest->run_in_menu) continue;

            DWORD interval = (DWORD)p.manifest->interval_ms;
            if (interval == 0) interval = 200;  // sane default
            DWORD elapsed = now - p.last_tick_ms;

            DWORD remaining;
            if (p.last_tick_ms == 0 || elapsed >= interval) {
                _call_plugin_tick_seh(p.tick_fn, p.manifest->name);
                p.last_tick_ms = now;
                remaining = interval;  // next fire due in `interval` ms
            } else {
                remaining = interval - elapsed;
            }
            if (remaining < next_due_in) next_due_in = remaining;
        }

        if (next_due_in < 10) next_due_in = 10;  // never busy-loop
        Sleep(next_due_in);
    }
    c3::log_line("[host] worker exited cleanly\n");
    return 0;
}

}  // anonymous namespace

BOOL APIENTRY DllMain(HMODULE hModule, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(hModule);
        g_self = hModule;
        g_host_api.host_self = hModule;

        c3::set_log_path_near_dll(hModule);
        c3::log_attach_banner("c3patch.dll (host)");

        if (!c3::verify_game_version()) {
            c3::log_line("[host] aborting: unsupported cossacks.exe build\n");
            return TRUE;
        }
        c3::ensure_log_bridge_installed();

        // Resolve INI path (next to host DLL, since DLL is in same dir as
        // c3patch.exe — both live in dist/).
        char dll_path[MAX_PATH];
        GetModuleFileNameA(hModule, dll_path, MAX_PATH);
        char *slash = strrchr(dll_path, '\\');
        if (slash) *(slash + 1) = '\0';
        snprintf(g_ini_path, sizeof(g_ini_path), "%sc3patch.ini", dll_path);
        c3::log_line("[host] ini_path=%s\n", g_ini_path);

        g_worker_thread = (HANDLE)_beginthreadex(nullptr, 0, host_worker,
                                                  nullptr, 0, nullptr);
    } else if (reason == DLL_PROCESS_DETACH) {
        // Backup signal — если worker не успел поймать main-hwnd-исчезновение
        // (например shutdown через TerminateProcess), DllMain'е всё равно
        // ставим flag. Ждать здесь долго нельзя — DLL detach в loader lock'е.
        g_shutting_down = true;
        if (g_worker_thread) {
            // 200 ms — достаточно чтобы worker докрутил sleep + вышел.
            WaitForSingleObject(g_worker_thread, 200);
            CloseHandle(g_worker_thread);
            g_worker_thread = nullptr;
        }
    }
    return TRUE;
}
