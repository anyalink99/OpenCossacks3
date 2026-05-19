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

// ── Known engine-bug AV suppression (Vectored Exception Handler) ───
//
// Семейство движковых AV-багов которые Delphi показывает modal-popup'ом,
// замораживая игру. Каждый bug-site имеет:
//   - точный адрес инструкции
//   - регистр который надо подменить на валидный pointer (наш zero-buffer)
//
// VEH ловит AV до Delphi-handler'а. На матчинговом адресе подменяет
// указанный регистр в ContextRecord на адрес 256-байтного нулевого
// буфера и `EXCEPTION_CONTINUE_EXECUTION` → инструкция перевыполняется,
// читает 0, computation продолжается с garbage-but-finite результатом.
//
// Подробные диагнозы каждого AV: см. cossacks-deep/findings/systems/.

enum RegToPatch { REG_ESI, REG_EDI, REG_EAX, REG_EDX, REG_ECX, REG_EBX };

struct KnownAv {
    DWORD64    addr;
    RegToPatch reg;
    const char *finding_doc;
};

static const KnownAv g_known_avs[] = {
    {0x004A585D, REG_ESI, "frustum_cull_math.md"},   // fmul [esi] in _Plane_SignedDistance
    {0x004C9F33, REG_EAX, "(undocumented yet)"},     // push [eax+0x1c]
    {0x004A4617, REG_ECX, "(undocumented yet)"},     // fstp [ecx] in matrix*vec
};
static const int g_known_avs_count = sizeof(g_known_avs)/sizeof(g_known_avs[0]);

// 256 zero bytes — достаточно для большинства offset-reads (плоскость,
// matrix, vec*N). 16 байт было мало для AV которые читают [reg+0x1c].
static char g_zero_buf[256] = {0};

static LONG g_av_suppression_count[g_known_avs_count] = {0};
static PVOID g_veh_handle = nullptr;

static LONG g_nil_call_count = 0;

LONG CALLBACK veh_handler(EXCEPTION_POINTERS *info) {
    EXCEPTION_RECORD *er = info->ExceptionRecord;
    if (er->ExceptionCode != EXCEPTION_ACCESS_VIOLATION) {
        return EXCEPTION_CONTINUE_SEARCH;
    }
    DWORD64 ip = (DWORD64)(uintptr_t)er->ExceptionAddress;

    // ── Nil-CALL handling: EIP == 0, execute-violation ──
    // Случается когда code делает `call [ptr]` где ptr = nil. EIP уходит
    // в 0, OS raises AV с ExceptionInformation[0]=8 (execute), [1]=0.
    // Не можем patch'ить регистр — instruction pointer уже потерян.
    // Simulate "function returned": ESP содержит return-address от CALL,
    // pop её → Eip, ESP += 4, Eax := 0. Caller продолжает как если бы
    // вызов вернул nil/zero (стандартная failure semantic).
    if (ip == 0
        && er->NumberParameters >= 2
        && er->ExceptionInformation[0] == 8   // execute violation
        && er->ExceptionInformation[1] == 0)  // at address 0
    {
        CONTEXT *ctx = info->ContextRecord;
        DWORD *esp = (DWORD*)(uintptr_t)ctx->Esp;
        if (esp) {
            ctx->Eip = *esp;       // return-addr from stack top
            ctx->Esp += 4;         // pop return-addr (cdecl/stdcall)
            ctx->Eax = 0;          // "returned 0"
            LONG cur = InterlockedIncrement(&g_nil_call_count);
            if (cur == 1) {
                c3::log_line("[host] suppressed nil-call AV (EIP=0); "
                             "simulated return; further silent\n");
            } else if ((cur % 200) == 0) {
                c3::log_line("[host] suppressed nil-call AV: %d total\n", cur);
            }
            return EXCEPTION_CONTINUE_EXECUTION;
        }
        return EXCEPTION_CONTINUE_SEARCH;
    }

    int match = -1;
    for (int i = 0; i < g_known_avs_count; i++) {
        if (g_known_avs[i].addr == ip) { match = i; break; }
    }
    if (match < 0) return EXCEPTION_CONTINUE_SEARCH;

    DWORD safe_ptr = (DWORD)(uintptr_t)g_zero_buf;
    CONTEXT *ctx = info->ContextRecord;
    switch (g_known_avs[match].reg) {
        case REG_ESI: ctx->Esi = safe_ptr; break;
        case REG_EDI: ctx->Edi = safe_ptr; break;
        case REG_EAX: ctx->Eax = safe_ptr; break;
        case REG_EDX: ctx->Edx = safe_ptr; break;
        case REG_ECX: ctx->Ecx = safe_ptr; break;
        case REG_EBX: ctx->Ebx = safe_ptr; break;
    }

    LONG cur = InterlockedIncrement(&g_av_suppression_count[match]);
    if (cur == 1) {
        c3::log_line("[host] suppressed engine AV at 0x%llx "
                     "(see findings/systems/%s); further silent\n",
                     (unsigned long long)ip, g_known_avs[match].finding_doc);
    } else if ((cur % 200) == 0) {
        c3::log_line("[host] suppressed AV 0x%llx: %d total\n",
                     (unsigned long long)ip, cur);
    }
    return EXCEPTION_CONTINUE_EXECUTION;
}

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

// Если ключа НЕТ в [section] — пишем default из schema. Если есть —
// не трогаем (preserve user customisations). Так INI авто-заполняется
// при добавлении плагина / нового поля в существующий плагин.
void apply_schema_defaults(const c3::PluginSchema *schema) {
    if (!schema || !schema->section || !schema->fields) return;
    for (int i = 0; i < schema->field_count; i++) {
        const c3::PluginField &f = schema->fields[i];
        if (!f.key) continue;

        char existing[64];
        DWORD got = GetPrivateProfileStringA(schema->section, f.key,
                                              "\x01", // sentinel = «not present»
                                              existing, sizeof(existing),
                                              g_ini_path);
        // GetPrivateProfileString returns length of value. Если ключ
        // отсутствует, оно возвращает наш sentinel "\x01" (длина 1).
        if (got == 1 && existing[0] == '\x01') {
            char val[64];
            switch (f.type) {
            case c3::FT_BOOL:
                strcpy_s(val, sizeof(val), f.bdef ? "1" : "0");
                break;
            case c3::FT_INT:
            case c3::FT_INT_ENUM:
            case c3::FT_PEACETIME_SPECIAL:
                snprintf(val, sizeof(val), "%d", f.idef);
                break;
            case c3::FT_FLOAT:
                snprintf(val, sizeof(val), "%g", f.fdef);
                break;
            case c3::FT_STRING:
            case c3::FT_STRING_ENUM:
                strncpy_s(val, sizeof(val), f.sdef ? f.sdef : "", _TRUNCATE);
                break;
            }
            WritePrivateProfileStringA(schema->section, f.key, val, g_ini_path);
            c3::log_line("[host]   default-write [%s] %s = %s\n",
                         schema->section, f.key, val);
        }
    }
}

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

    // Schema-driven INI default-write (если плагин экспортирует
    // c3plugin_get_schema). Делаем ДО init чтобы плагин при первом
    // read_cfg() уже видел свои дефолты в INI.
    auto schema_fn = (c3::PluginGetSchemaFn)GetProcAddress(hmod, C3_PLUGIN_EXPORT_SCHEMA);
    if (schema_fn) {
        const c3::PluginSchema *schema = schema_fn();
        if (schema) {
            c3::log_line("[host]   schema: %s, %d field(s)\n",
                         schema->section, schema->field_count);
            apply_schema_defaults(schema);
        }
    } else {
        c3::log_line("[host]   no schema export (legacy plugin)\n");
    }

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

        // Vectored Exception Handler для подавления frustum-cull AV-popup'а
        // (см. comment у veh_handler выше). Регистрируем FIRST=TRUE — наш
        // handler приоритетнее любых других.
        g_veh_handle = AddVectoredExceptionHandler(1, veh_handler);
        c3::log_line("[host] VEH installed for frustum-cull AV suppression\n");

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
        if (g_veh_handle) {
            RemoveVectoredExceptionHandler(g_veh_handle);
            g_veh_handle = nullptr;
        }
    }
    return TRUE;
}
