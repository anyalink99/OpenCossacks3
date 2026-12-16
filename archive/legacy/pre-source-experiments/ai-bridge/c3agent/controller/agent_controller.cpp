#include <windows.h>
#include <process.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <string>
#include <vector>

#include "../c3agent_protocol.h"
#include "../../../native_mods/shared/c3_addrs.h"
#include "../../../native_mods/shared/c3_eval.h"
#include "../../../native_mods/shared/c3_log.h"
#include "../../../native_mods/shared/c3_version.h"

#pragma comment(lib, "user32.lib")

namespace {

static const uintptr_t DMSCRIPT_ROOT_SINGLETON = 0x00905134;
static const uintptr_t GET_PLAYER_HANDLE_INTERFACE_IO = 0x00694a08;
static const uintptr_t GET_PLAYER_INDEX_BY_HANDLE = 0x006962fc;
static const uintptr_t GET_PROGRESSING_PAUSE_MODE = 0x006acca8;

static HMODULE g_self = nullptr;
static HANDLE g_worker = nullptr;
static HANDLE g_stop_event = nullptr;
static HANDLE g_pipe = INVALID_HANDLE_VALUE;
static HWND g_main_window = nullptr;
static WNDPROC g_original_wndproc = nullptr;
static UINT g_eval_message = 0;
static volatile LONG g_state = c3agent::STATE_STARTING;
static volatile LONG g_error = c3agent::C3A_OK;
static volatile LONG g_supported_build = 1;
static char g_message[256] = "Waiting for the Cossacks 3 engine";
static volatile LONG g_simulation_control_active = 0;
static volatile LONG g_background_progress_enabled = 0;
static volatile LONG g_requested_speed_milli = 1000;
static volatile LONG g_achieved_speed_milli = 0;
static volatile LONG g_restore_minimized_window = 0;
static float g_original_engine_speed = 10.0f;
static bool g_have_original_engine_speed = false;
static ULONGLONG g_last_rate_wall_ms = 0;
static ULONGLONG g_last_game_progress_wall_ms = 0;
static float g_last_rate_game_time = 0.0f;
static bool g_have_rate_sample = false;
static ULONGLONG g_last_control_enforce_ms = 0;

struct ObservationCache {
    bool valid = false;
    uint32_t scope = 0;
    int32_t player_handle = 0;
    uint64_t generation = 0;
    float x = 0.0f;
    float z = 0.0f;
    float radius = 0.0f;
    int32_t resources[6] = {};
    std::vector<c3agent::UnitState> units;
};

static ObservationCache g_unit_snapshot;
static ObservationCache g_resource_snapshot;

struct MainThreadEvalRequest {
    const char *delphi;
    DWORD seh_code;
    bool completed;
};

typedef float (__stdcall *GetGameTimeFn)(void);
typedef bool (__stdcall *IsLanGameFn)(void);
typedef int (__stdcall *GetPlayerHandleInterfaceIOFn)(void);
typedef int (__stdcall *GetPlayerIndexByHandleFn)(int);
typedef bool (__stdcall *GetProgressingPauseModeFn)(void);

static bool evaluate_code_sync_seh(const char *delphi, DWORD *seh_code) {
    if (seh_code) *seh_code = 0;
    __try {
        c3::EvaluateCode()(delphi);
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        if (seh_code) *seh_code = GetExceptionCode();
        return false;
    }
}

static LRESULT CALLBACK agent_window_proc(HWND window, UINT message,
                                           WPARAM wparam, LPARAM lparam) {
    if (g_eval_message && message == g_eval_message) {
        MainThreadEvalRequest *request =
            reinterpret_cast<MainThreadEvalRequest*>(lparam);
        if (!request || !request->delphi) return 0;
        bool ok = evaluate_code_sync_seh(request->delphi,
                                         &request->seh_code);
        request->completed = true;
        return ok ? 1 : 0;
    }
    return CallWindowProcA(g_original_wndproc, window, message,
                           wparam, lparam);
}

static BOOL CALLBACK find_main_window_callback(HWND window, LPARAM lparam) {
    DWORD process_id = 0;
    GetWindowThreadProcessId(window, &process_id);
    if (process_id != GetCurrentProcessId() || GetParent(window) != nullptr ||
        !IsWindowVisible(window)) return TRUE;
    char title[64] = {};
    GetWindowTextA(window, title, sizeof(title));
    // The borderless/fullscreen host reports a 0x0 client and window rect even
    // while actively rendering. The stable top-level title is a safer identity
    // than geometry for this build.
    if (_stricmp(title, "Cossacks 3") != 0) return TRUE;
    *reinterpret_cast<HWND*>(lparam) = window;
    return FALSE;
}

static bool ensure_main_window_subclassed() {
    if (g_main_window && IsWindow(g_main_window) &&
        reinterpret_cast<WNDPROC>(GetWindowLongPtrA(
            g_main_window, GWLP_WNDPROC)) == agent_window_proc) return true;

    HWND window = nullptr;
    EnumWindows(find_main_window_callback,
                reinterpret_cast<LPARAM>(&window));
    if (!window) return false;

    if (!g_eval_message) {
        char message_name[96];
        _snprintf_s(message_name, sizeof(message_name), _TRUNCATE,
                    "C3Agent.MainThreadEvaluate.2C8276E1.v%lu",
                    (unsigned long)c3agent::PROTOCOL_VERSION);
        g_eval_message = RegisterWindowMessageA(message_name);
        if (!g_eval_message) return false;
    }

    SetLastError(ERROR_SUCCESS);
    LONG_PTR previous = SetWindowLongPtrA(
        window, GWLP_WNDPROC,
        reinterpret_cast<LONG_PTR>(agent_window_proc));
    if (!previous && GetLastError() != ERROR_SUCCESS) return false;
    g_main_window = window;
    g_original_wndproc = reinterpret_cast<WNDPROC>(previous);
    c3::log_line("[c3agent] main-window dispatch installed hwnd=%p tid=%lu\n",
                 window, GetWindowThreadProcessId(window, nullptr));
    return g_original_wndproc != nullptr;
}

static void set_message(const char *message) {
    strncpy_s(g_message, sizeof(g_message), message ? message : "", _TRUNCATE);
}

static bool engine_root_is_initialized() {
    __try {
        return *(void**)DMSCRIPT_ROOT_SINGLETON != nullptr;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

static bool is_network_game_guarded();

static bool read_runtime_objects(void **sub_out, void **cadencer_out) {
    if (sub_out) *sub_out = nullptr;
    if (cadencer_out) *cadencer_out = nullptr;
    __try {
        void *root = *(void**)DMSCRIPT_ROOT_SINGLETON;
        if (!root) return false;
        void *sub = *(void**)((char*)root + 0x4c);
        if (!sub) return false;
        void *cadencer = *(void**)((char*)sub + 0x70);
        if (sub_out) *sub_out = sub;
        if (cadencer_out) *cadencer_out = cadencer;
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

static bool get_engine_speed(float *multiplier) {
    if (!multiplier) return false;
    void *sub = nullptr;
    if (!read_runtime_objects(&sub, nullptr)) return false;
    __try {
        void *ui_holder = *(void**)((char*)sub + 0x58);
        void *ui_root = ui_holder ? *(void**)((char*)ui_holder + 0x34) : nullptr;
        void *environment = ui_root ? *(void**)((char*)ui_root + 0xb8) : nullptr;
        void *time_state = environment ? *(void**)((char*)environment + 0xa4) : nullptr;
        if (!time_state) return false;
        float factor = *(float*)((char*)time_state + 0x14);
        if (!_finite(factor) || factor <= 0.0f || factor > 1000.0f) return false;
        *multiplier = factor / 10.0f;
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

static bool set_engine_speed(float multiplier) {
    if (!_finite(multiplier) || multiplier < 0.1f || multiplier > 20.0f)
        return false;
    void *sub = nullptr;
    if (!read_runtime_objects(&sub, nullptr)) return false;
    __try {
        void *ui_holder = *(void**)((char*)sub + 0x58);
        void *ui_root = ui_holder ? *(void**)((char*)ui_holder + 0x34) : nullptr;
        void *environment = ui_root ? *(void**)((char*)ui_root + 0xb8) : nullptr;
        void *time_state = environment ? *(void**)((char*)environment + 0xa4) : nullptr;
        if (!time_state) return false;
        *(float*)((char*)time_state + 0x14) = multiplier * 10.0f;
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

static bool get_progressing_paused(bool *paused) {
    if (!paused || !engine_root_is_initialized()) return false;
    __try {
        *paused = ((GetProgressingPauseModeFn)GET_PROGRESSING_PAUSE_MODE)();
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

static bool read_cadencer_state(int *active, int *progress_depth) {
    void *cadencer = nullptr;
    if (!read_runtime_objects(nullptr, &cadencer) || !cadencer) return false;
    __try {
        if (active) *active = *(unsigned char*)((char*)cadencer + 0x40) ? 1 : 0;
        if (progress_depth) *progress_depth = *(int*)((char*)cadencer + 0x90);
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

static HWND find_game_window() {
    if (g_main_window && IsWindow(g_main_window)) return g_main_window;
    HWND window = nullptr;
    EnumWindows(find_main_window_callback, reinterpret_cast<LPARAM>(&window));
    return window;
}

static void ensure_background_window_available() {
    HWND window = find_game_window();
    if (!window || !IsIconic(window)) return;
    InterlockedExchange(&g_restore_minimized_window, 1);
    // A minimized borderless Cossacks window stops calling the cadencer even
    // when its active byte is forced. Restore it behind the current app and
    // never request focus; this keeps injection-only background runs alive.
    ShowWindowAsync(window, SW_SHOWNOACTIVATE);
}

static void restore_original_window_state() {
    if (!InterlockedExchange(&g_restore_minimized_window, 0)) return;
    HWND window = find_game_window();
    if (window) ShowWindowAsync(window, SW_SHOWMINNOACTIVE);
}

static void restore_cadencer_focus_state() {
    void *cadencer = nullptr;
    if (!read_runtime_objects(nullptr, &cadencer) || !cadencer) return;
    HWND window = find_game_window();
    unsigned char active = window && GetForegroundWindow() == window ? 1 : 0;
    __try {
        *(unsigned char*)((char*)cadencer + 0x40) = active;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
    }
}

static void disable_simulation_control(const char *reason) {
    if (InterlockedExchange(&g_simulation_control_active, 0)) {
        if (g_have_original_engine_speed) {
            set_engine_speed(g_original_engine_speed / 10.0f);
        }
        restore_cadencer_focus_state();
        restore_original_window_state();
        c3::log_line("[c3agent] simulation control disabled: %s\n",
                     reason ? reason : "requested");
    }
    InterlockedExchange(&g_background_progress_enabled, 0);
    InterlockedExchange(&g_requested_speed_milli, 1000);
    InterlockedExchange(&g_achieved_speed_milli, 0);
    g_have_original_engine_speed = false;
    g_have_rate_sample = false;
    g_last_rate_wall_ms = 0;
    g_last_game_progress_wall_ms = 0;
    g_last_control_enforce_ms = 0;
}

static bool enable_simulation_control(float multiplier, bool background,
                                      char *error, size_t error_size) {
    if (!_finite(multiplier) || multiplier < 0.1f || multiplier > 20.0f) {
        strcpy_s(error, error_size, "Speed multiplier must be between 0.1 and 20");
        return false;
    }
    if (!engine_root_is_initialized() || c3::GetProjectModeInt()() != 2) {
        strcpy_s(error, error_size, "Open a live single-player/skirmish match");
        return false;
    }
    if (is_network_game_guarded()) {
        strcpy_s(error, error_size, "Simulation control is forbidden in network matches");
        return false;
    }
    if (!InterlockedCompareExchange(&g_simulation_control_active, 0, 0)) {
        float current = 0.0f;
        if (!get_engine_speed(&current)) {
            strcpy_s(error, error_size, "Could not read the engine speed state");
            return false;
        }
        g_original_engine_speed = current * 10.0f;
        g_have_original_engine_speed = true;
    }
    if (!set_engine_speed(multiplier)) {
        strcpy_s(error, error_size, "Could not write the engine speed state");
        return false;
    }
    InterlockedExchange(&g_requested_speed_milli,
                        (LONG)(multiplier * 1000.0f + 0.5f));
    InterlockedExchange(&g_background_progress_enabled, background ? 1 : 0);
    InterlockedExchange(&g_simulation_control_active, 1);
    InterlockedExchange(&g_achieved_speed_milli, 0);
    g_have_rate_sample = false;
    g_last_rate_wall_ms = 0;
    g_last_game_progress_wall_ms = GetTickCount64();
    g_last_control_enforce_ms = 0;
    if (background) ensure_background_window_available();
    c3::log_line("[c3agent] simulation control enabled: %.2fx background=%d\n",
                 multiplier, background ? 1 : 0);
    return true;
}

static void update_achieved_simulation_rate() {
    ULONGLONG now = GetTickCount64();
    if (g_last_rate_wall_ms && now - g_last_rate_wall_ms < 250) return;
    int mode = 0;
    float game_time = 0.0f;
    __try {
        if (engine_root_is_initialized()) {
            mode = c3::GetProjectModeInt()();
            if (mode == 2) game_time = ((GetGameTimeFn)C3_FN_GetGameTime)();
        }
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        mode = 0;
    }
    if (mode != 2 || !_finite(game_time) || game_time < 0.0f) {
        g_have_rate_sample = false;
        g_last_rate_wall_ms = now;
        InterlockedExchange(&g_achieved_speed_milli, 0);
        return;
    }
    if (!g_have_rate_sample || game_time > g_last_rate_game_time + 0.001f)
        g_last_game_progress_wall_ms = now;
    if (g_have_rate_sample && game_time >= g_last_rate_game_time &&
        now > g_last_rate_wall_ms) {
        float rate = (game_time - g_last_rate_game_time) * 1000.0f /
                     (float)(now - g_last_rate_wall_ms);
        if (_finite(rate) && rate >= 0.0f && rate < 100.0f) {
            LONG previous = InterlockedCompareExchange(&g_achieved_speed_milli, 0, 0);
            LONG sample = (LONG)(rate * 1000.0f + 0.5f);
            LONG smoothed = previous > 0 ? (previous * 3 + sample) / 4 : sample;
            InterlockedExchange(&g_achieved_speed_milli, smoothed);
        }
    }
    g_last_rate_game_time = game_time;
    g_last_rate_wall_ms = now;
    g_have_rate_sample = true;
}

static void maintain_simulation_control() {
    update_achieved_simulation_rate();
    if (!InterlockedCompareExchange(&g_simulation_control_active, 0, 0)) return;
    int mode = 0;
    __try {
        mode = engine_root_is_initialized() ? c3::GetProjectModeInt()() : 0;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        mode = 0;
    }
    if (mode != 2 || is_network_game_guarded()) {
        disable_simulation_control("match ended or network mode detected");
        return;
    }
    ULONGLONG now = GetTickCount64();
    if (!g_last_control_enforce_ms || now - g_last_control_enforce_ms >= 100) {
        float requested = (float)InterlockedCompareExchange(
            &g_requested_speed_milli, 0, 0) / 1000.0f;
        set_engine_speed(requested);
        g_last_control_enforce_ms = now;
    }
    if (InterlockedCompareExchange(&g_background_progress_enabled, 0, 0)) {
        ensure_background_window_available();
        HWND window = find_game_window();
        if (window) PostMessageA(window, WM_NULL, 0, 0);
        void *cadencer = nullptr;
        if (read_runtime_objects(nullptr, &cadencer) && cadencer) {
            __try {
                *(unsigned char*)((char*)cadencer + 0x40) = 1;
            } __except (EXCEPTION_EXECUTE_HANDLER) {
            }
        }
    }
}

static bool is_network_game_guarded() {
    __try {
        return ((IsLanGameFn)C3_FN_IsLanGame)();
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        // Refuse control if this build cannot answer safely.
        return true;
    }
}

static void read_basic_state(c3agent::Response *response) {
    if (!response) return;
    response->process_id = GetCurrentProcessId();
    response->monotonic_time_ms = GetTickCount64();
    response->simulation_control_active =
        (int32_t)InterlockedCompareExchange(&g_simulation_control_active, 0, 0);
    response->background_progress_enabled =
        (int32_t)InterlockedCompareExchange(&g_background_progress_enabled, 0, 0);
    response->requested_speed_multiplier =
        (float)InterlockedCompareExchange(&g_requested_speed_milli, 0, 0) / 1000.0f;
    response->achieved_speed_multiplier =
        (float)InterlockedCompareExchange(&g_achieved_speed_milli, 0, 0) / 1000.0f;
    HWND window = find_game_window();
    response->window_foreground = window && GetForegroundWindow() == window ? 1 : 0;
    response->window_minimized = window && IsIconic(window) ? 1 : 0;
    bool paused = false;
    if (get_progressing_paused(&paused))
        response->progressing_paused = paused ? 1 : 0;
    if (response->simulation_control_active &&
        response->background_progress_enabled && !response->progressing_paused &&
        g_last_game_progress_wall_ms &&
        response->monotonic_time_ms > g_last_game_progress_wall_ms + 2000) {
        response->background_progress_stalled = 1;
        response->background_stall_duration_ms =
            response->monotonic_time_ms - g_last_game_progress_wall_ms;
    }
    read_cadencer_state(&response->cadencer_active,
                        &response->cadencer_progress_depth);
    float engine_speed = 0.0f;
    if (get_engine_speed(&engine_speed)) response->engine_speed_multiplier = engine_speed;
    response->controller_state = (uint32_t)InterlockedCompareExchange(&g_state, 0, 0);
    response->error_code = (uint32_t)InterlockedCompareExchange(&g_error, 0, 0);
    if (!InterlockedCompareExchange(&g_supported_build, 0, 0) ||
        !engine_root_is_initialized()) {
        response->project_mode = 0;
        response->game_time = 0.0f;
        response->player_handle = 0;
        response->player_index = -1;
        strncpy_s(response->message, sizeof(response->message), g_message,
                  _TRUNCATE);
        return;
    }
    __try {
        response->project_mode = c3::GetProjectModeInt()();
        response->game_time = ((GetGameTimeFn)C3_FN_GetGameTime)();
        response->player_handle =
            ((GetPlayerHandleInterfaceIOFn)GET_PLAYER_HANDLE_INTERFACE_IO)();
        if (response->player_handle) {
            response->player_index =
                ((GetPlayerIndexByHandleFn)GET_PLAYER_INDEX_BY_HANDLE)(
                    response->player_handle);
        } else {
            response->player_index = -1;
        }
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        response->project_mode = 0;
        response->game_time = 0.0f;
        response->player_handle = 0;
        response->player_index = -1;
    }
    strncpy_s(response->message, sizeof(response->message), g_message,
              _TRUNCATE);
}

static void init_response(const c3agent::Command &command,
                          c3agent::Response *response) {
    memset(response, 0, sizeof(*response));
    response->magic = c3agent::PROTOCOL_MAGIC;
    response->version = c3agent::PROTOCOL_VERSION;
    response->size = sizeof(*response);
    response->request_id = command.request_id;
    response->player_index = -1;
    read_basic_state(response);
}

static void fail_response(c3agent::Response *response, uint32_t error,
                          const char *message) {
    response->error_code = error;
    if (message) {
        strncpy_s(response->message, sizeof(response->message), message,
                  _TRUNCATE);
    }
}

static bool valid_sid(const char *sid) {
    if (!sid || !sid[0]) return false;
    size_t length = strnlen_s(sid, 64);
    if (length == 0 || length >= 64) return false;
    for (size_t i = 0; i < length; ++i) {
        unsigned char c = (unsigned char)sid[i];
        if (!((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
              (c >= '0' && c <= '9') || c == '_' || c == '.' ||
              c == '-')) return false;
    }
    return true;
}

static bool is_mine_sid(const char *sid) {
    return sid && (_stricmp(sid, "eurgol") == 0 ||
                   _stricmp(sid, "euriro") == 0 ||
                   _stricmp(sid, "eurcoa") == 0);
}

static bool finite_coordinate(float value) {
    return value == value && value > -1000000.0f && value < 1000000.0f;
}

static bool validate_command(const c3agent::Command &command,
                             char *error, size_t error_size) {
    if (command.magic != c3agent::PROTOCOL_MAGIC ||
        command.version != c3agent::PROTOCOL_VERSION ||
        command.size != sizeof(command)) {
        strcpy_s(error, error_size, "Controller protocol mismatch");
        return false;
    }
    if (command.handle_count > c3agent::MAX_COMMAND_HANDLES) {
        strcpy_s(error, error_size, "Too many unit handles");
        return false;
    }
    switch (command.type) {
    case c3agent::CMD_GET_STATUS:
    case c3agent::CMD_GET_SIMULATION:
    case c3agent::CMD_GET_MACRO_STATUS:
    case c3agent::CMD_GET_EVENTS:
        return true;
    case c3agent::CMD_SET_SIMULATION:
        if (command.flags & ~(c3agent::SIMULATION_BACKGROUND_PROGRESS |
                              c3agent::SIMULATION_DISABLE)) {
            strcpy_s(error, error_size, "Unknown simulation-control flags");
            return false;
        }
        if (!(command.flags & c3agent::SIMULATION_DISABLE) &&
            (!finite_coordinate(command.x) || command.x < 0.1f ||
             command.x > 20.0f)) {
            strcpy_s(error, error_size, "Speed multiplier must be between 0.1 and 20");
            return false;
        }
        return true;
    case c3agent::CMD_START_SKIRMISH:
        if (command.resource_type < 0 || command.resource_type > 23 ||
            command.target_handle < 0 || command.target_handle > 23 ||
            command.amount < 0 || command.amount > 4 ||
            command.scope > 3) {
            strcpy_s(error, error_size, "Invalid skirmish configuration");
            return false;
        }
        return true;
    case c3agent::CMD_SET_PAUSE:
        if (command.amount != 0 && command.amount != 1) {
            strcpy_s(error, error_size, "Pause state must be zero or one");
            return false;
        }
        return true;
    case c3agent::CMD_GET_TERRITORY_STATUS:
        if (!finite_coordinate(command.x) || !finite_coordinate(command.z)) {
            strcpy_s(error, error_size, "Invalid territory coordinates");
            return false;
        }
        return true;
    case c3agent::CMD_OBSERVE:
        if (command.scope > c3agent::SCOPE_OWN_AND_VISIBLE_ENEMIES) {
            strcpy_s(error, error_size, "Invalid observation scope");
            return false;
        }
        return true;
    case c3agent::CMD_OBSERVE_RESOURCES:
        if (!finite_coordinate(command.x) || !finite_coordinate(command.z) ||
            !finite_coordinate(command.radius) || command.radius < 0.1f ||
            command.radius > 500.0f) {
            strcpy_s(error, error_size, "Invalid resource search area");
            return false;
        }
        return true;
    case c3agent::CMD_GET_OPTIONS:
    case c3agent::CMD_GET_UPGRADES:
        if (command.handle_count != 1 || command.handles[0] <= 0) {
            strcpy_s(error, error_size, "Exactly one owned building handle is required");
            return false;
        }
        return true;
    case c3agent::CMD_GET_QUEUES:
        if (command.handle_count == 0 || command.handle_count > 16) {
            strcpy_s(error, error_size, "One to sixteen owned building handles are required");
            return false;
        }
        return true;
    case c3agent::CMD_BUILD_MINE:
    case c3agent::CMD_FILL_MINE:
    case c3agent::CMD_ASSIST_CONSTRUCTION:
        if (command.handle_count == 0 || command.target_handle <= 0) {
            strcpy_s(error, error_size, "Workers and a positive target handle are required");
            return false;
        }
        return true;
    case c3agent::CMD_CANCEL_PRODUCTION:
        if (command.handle_count == 0 || !valid_sid(command.sid) ||
            (command.amount != -1 && (command.amount < 1 || command.amount > 1000))) {
            strcpy_s(error, error_size, "Buildings, a unit SID, and cancellation count are required");
            return false;
        }
        return true;
    case c3agent::CMD_BUILD_NEAR:
        if (!valid_sid(command.sid) || command.handle_count == 0 ||
            !finite_coordinate(command.radius) || command.radius < 1.0f ||
            command.radius > 40.0f) {
            strcpy_s(error, error_size, "Workers, a building SID, and search radius 1..40 are required");
            return false;
        }
        if (is_mine_sid(command.sid)) {
            strcpy_s(error, error_size, "Mines must be built with build_mine");
            return false;
        }
        return true;
    case c3agent::CMD_MOVE:
    case c3agent::CMD_ATTACK_MOVE:
    case c3agent::CMD_GATHER:
    case c3agent::CMD_BUILD:
    case c3agent::CMD_SET_RALLY:
        if (!finite_coordinate(command.x) || !finite_coordinate(command.z)) {
            strcpy_s(error, error_size, "Invalid map coordinates");
            return false;
        }
        break;
    default:
        break;
    }
    if ((command.type == c3agent::CMD_MOVE ||
         command.type == c3agent::CMD_ATTACK ||
         command.type == c3agent::CMD_ATTACK_MOVE ||
         command.type == c3agent::CMD_GATHER ||
         command.type == c3agent::CMD_PRODUCE ||
         command.type == c3agent::CMD_BUILD ||
         command.type == c3agent::CMD_STOP ||
         command.type == c3agent::CMD_SET_RALLY ||
         command.type == c3agent::CMD_RESEARCH) &&
        command.handle_count == 0) {
        strcpy_s(error, error_size, "At least one unit handle is required");
        return false;
    }
    if ((command.type == c3agent::CMD_PRODUCE ||
         command.type == c3agent::CMD_BUILD ||
         command.type == c3agent::CMD_RESEARCH) && !valid_sid(command.sid)) {
        strcpy_s(error, error_size, "Invalid unit/building SID");
        return false;
    }
    if (command.type == c3agent::CMD_BUILD && is_mine_sid(command.sid)) {
        strcpy_s(error, error_size,
                 "Generic Mine construction is forbidden; use build_mine with a deposit handle");
        return false;
    }
    if (command.type == c3agent::CMD_PRODUCE &&
        command.amount != -1 &&
        (command.amount < 1 || command.amount > 1000)) {
        strcpy_s(error, error_size, "Production count must be infinite or 1..1000");
        return false;
    }
    if (command.type == c3agent::CMD_GATHER &&
        (command.resource_type < 1 || command.resource_type > 6)) {
        strcpy_s(error, error_size, "Resource type must be 1..6");
        return false;
    }
    if (command.type == c3agent::CMD_ATTACK && command.target_handle <= 0) {
        strcpy_s(error, error_size, "A positive target handle is required");
        return false;
    }
    if (command.type == c3agent::CMD_TRADE &&
        (command.handle_count != 1 || command.handles[0] <= 0 ||
         command.resource_type < 1 || command.resource_type > 6 ||
         command.target_handle < 1 || command.target_handle > 6 ||
         command.resource_type == command.target_handle ||
         command.amount < 1)) {
        strcpy_s(error, error_size, "Invalid market, resource pair, or trade amount");
        return false;
    }
    if (command.type < c3agent::CMD_GET_STATUS ||
        command.type > c3agent::CMD_SET_PAUSE) {
        strcpy_s(error, error_size, "Unknown command type");
        return false;
    }
    return true;
}

static std::string pascal_path(const char *path) {
    std::string result(path ? path : "");
    for (size_t i = 0; i < result.size(); ++i) {
        if (result[i] == '\\') result[i] = '/';
        if (result[i] == '\'') {
            result.insert(i, 1, '\'');
            ++i;
        }
    }
    return result;
}

static bool make_result_path(uint32_t request_id, char *path,
                             size_t path_size) {
    char temp[MAX_PATH];
    DWORD length = GetTempPathA(sizeof(temp), temp);
    if (!length || length >= sizeof(temp)) return false;
    char directory[MAX_PATH];
    _snprintf_s(directory, sizeof(directory), _TRUNCATE,
                "%sc3agent-runtime", temp);
    if (!CreateDirectoryA(directory, nullptr) &&
        GetLastError() != ERROR_ALREADY_EXISTS) return false;
    char requests[MAX_PATH];
    _snprintf_s(requests, sizeof(requests), _TRUNCATE,
                "%s\\requests", directory);
    if (!CreateDirectoryA(requests, nullptr) &&
        GetLastError() != ERROR_ALREADY_EXISTS) return false;
    _snprintf_s(path, path_size, _TRUNCATE,
                "%s\\%lu_%lu_%lu.bin", requests,
                (unsigned long)GetCurrentProcessId(),
                (unsigned long)request_id,
                (unsigned long)GetTickCount());
    DeleteFileA(path);
    return true;
}

static bool dispatch_script(const std::string &script, DWORD *seh_code) {
    const char *delphi = c3::make_delphi_string(script.c_str());
    if (!delphi) return false;
    bool ok = false;
    if (ensure_main_window_subclassed()) {
        MainThreadEvalRequest request = { delphi, 0, false };
        DWORD_PTR message_result = 0;
        LRESULT sent = SendMessageTimeoutA(
            g_main_window, g_eval_message, 0,
            reinterpret_cast<LPARAM>(&request),
            SMTO_ABORTIFHUNG | SMTO_BLOCK, 5000, &message_result);
        ok = sent != 0 && request.completed && message_result != 0;
        if (seh_code) *seh_code = request.seh_code;
    } else if (seh_code) {
        *seh_code = ERROR_INVALID_WINDOW_HANDLE;
    }
    // All game-state access must run on the window/simulation thread. The old
    // EvaluateCodeThread path created a TDWSScriptEvalThread which could race
    // renderer spatial-list traversal while a building was being inserted.
    free((char*)delphi - sizeof(c3::AnsiStringHeader));
    return ok;
}

static bool read_completed_result(const char *path,
                                  std::vector<unsigned char> *data,
                                  DWORD timeout_ms) {
    DWORD started = GetTickCount();
    for (;;) {
        HANDLE file = CreateFileA(path, GENERIC_READ, 0, nullptr,
                                  OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL,
                                  nullptr);
        if (file != INVALID_HANDLE_VALUE) {
            LARGE_INTEGER size = {};
            bool ok = GetFileSizeEx(file, &size) != FALSE &&
                      size.QuadPart >= 0 && size.QuadPart <= 4 * 1024 * 1024;
            if (ok) {
                data->resize((size_t)size.QuadPart);
                DWORD got = 0;
                ok = data->empty() ||
                     (ReadFile(file, data->data(), (DWORD)data->size(),
                               &got, nullptr) != FALSE &&
                      got == data->size());
            }
            CloseHandle(file);
            if (ok) return true;
        }
        if (GetTickCount() - started >= timeout_ms) return false;
        if (WaitForSingleObject(g_stop_event, 5) != WAIT_TIMEOUT) return false;
    }
}

static bool parse_length_strings(const std::vector<unsigned char> &data,
                                 std::vector<std::string> *records) {
    size_t offset = 0;
    while (offset < data.size()) {
        if (data.size() - offset < sizeof(int32_t)) return false;
        int32_t length = 0;
        memcpy(&length, data.data() + offset, sizeof(length));
        offset += sizeof(length);
        if (length < 0 || (size_t)length > data.size() - offset) return false;
        records->push_back(std::string(
            (const char*)data.data() + offset, (size_t)length));
        offset += (size_t)length;
    }
    return true;
}

static std::vector<std::string> split_record(const std::string &record) {
    std::vector<std::string> fields;
    size_t start = 0;
    for (;;) {
        size_t separator = record.find('|', start);
        if (separator == std::string::npos) {
            fields.push_back(record.substr(start));
            break;
        }
        fields.push_back(record.substr(start, separator - start));
        start = separator + 1;
    }
    return fields;
}

static int to_int(const std::string &value) {
    return (int)strtol(value.c_str(), nullptr, 10);
}

static float fixed_to_float(const std::string &value) {
    return (float)(strtol(value.c_str(), nullptr, 10) / 1000.0);
}

static std::string build_observe_script(const c3agent::Command &command,
                                        const char *result_path) {
    uint32_t limit = command.limit;
    if (!limit || limit > c3agent::MAX_RESPONSE_UNITS)
        limit = c3agent::MAX_RESPONSE_UNITS;
    // Offset zero captures the complete filtered registry in one simulation-
    // thread evaluation. Later pages are served from the immutable native
    // cache and never run this script again.
    if (command.offset == 0) limit = 0x7fffffffu;
    // The observation program is intentionally self-contained. Keep enough
    // room for the full source: truncating DWS here produces a silent compile
    // failure in the game and looks like an IPC timeout to the MCP client.
    char prefix[16384];
    std::string path = pascal_path(result_path);
    const char *include_logic = nullptr;
    if (command.scope == c3agent::SCOPE_OWN) {
        include_logic =
            "if not enemyObj then includeObj := true; ";
    } else if (command.scope == c3agent::SCOPE_VISIBLE_ENEMIES) {
        include_logic =
            "if enemyObj and GetIsEnemyPlayersByHandle(myPlHnd, plHnd) then begin "
            "if (not GetFOWEnable()) or "
            "(GetFOWLOSData(GetGameObjectPositionXByHandle(hnd), "
            "GetGameObjectPositionZByHandle(hnd))>0) then includeObj := true; end; ";
    } else {
        include_logic =
            "if not enemyObj then includeObj := true; "
            "if enemyObj and GetIsEnemyPlayersByHandle(myPlHnd, plHnd) then begin "
            "if (not GetFOWEnable()) or "
            "(GetFOWLOSData(GetGameObjectPositionXByHandle(hnd), "
            "GetGameObjectPositionZByHandle(hnd))>0) then includeObj := true; end; ";
    }
    _snprintf_s(prefix, sizeof(prefix), _TRUNCATE,
        "var fs, myPlHnd, myPlInd, plCount, plInd, plHnd, goCount, i, hnd, "
        "matchCount, emitted, unitFlags, maxhp, ordType, ordTarget, ordRes, activity, "
        "insideCount, insideCapacity, insideReserved : Integer; "
        "var pobj, pInside : Pointer; var includeObj, enemyObj : Boolean; "
        "var ordX, ordZ : Float; begin "
        "fs := OpenFileWrite('%s'); myPlHnd := GetPlayerHandleInterfaceIO(); "
        "myPlInd := GetPlayerIndexByHandle(myPlHnd); matchCount := 0; "
        "emitted := 0; plCount := GetCountOfPlayers(); "
        "for plInd := 0 to plCount-1 do begin "
        "plHnd := GetPlayerHandleByIndex(plInd); "
        "if plHnd<>0 then begin goCount := GetPlayerGameObjectsCountByHandle(plHnd); "
        "for i := 0 to goCount-1 do begin hnd := GetGameObjectHandleByIndex(i, plHnd); "
        "if (hnd<>0) and GetGameObjectPlayableObjectByHandle(hnd) then begin "
        "enemyObj := plHnd<>myPlHnd; includeObj := false; "
        "%s"
        "if includeObj then begin "
        "if (matchCount>=%lu) and (emitted<%lu) then begin "
        "pobj := _unit_GetTObj(hnd); if pobj<>nil then begin "
        "unitFlags := 0; if GetGameObjectVisibleByHandle(hnd) then unitFlags := unitFlags+1; "
        "unitFlags := unitFlags+2; if gObjProp[TObj(pobj).cid][TObj(pobj).id].bbuilding then begin "
        "unitFlags := unitFlags+4; if gObjProp[TObj(pobj).cid][TObj(pobj).id].usage=gc_obj_usage_field then unitFlags := unitFlags+4096 "
        "else if gObjProp[TObj(pobj).cid][TObj(pobj).id].usage=gc_obj_usage_farm then unitFlags := unitFlags+512 "
        "else if (gObjProp[TObj(pobj).cid][TObj(pobj).id].usage=gc_obj_usage_weakwall) or "
        "(gObjProp[TObj(pobj).cid][TObj(pobj).id].usage=gc_obj_usage_hardwall) then begin "
        "if (gObjProp[TObj(pobj).cid][TObj(pobj).id].sid='ukrwga') or "
        "(gObjProp[TObj(pobj).cid][TObj(pobj).id].sid='eursga') or "
        "(gObjProp[TObj(pobj).cid][TObj(pobj).id].sid='russga') or "
        "(gObjProp[TObj(pobj).cid][TObj(pobj).id].sid='tursga') "
        "then unitFlags := unitFlags+2048 else unitFlags := unitFlags+1024; end else unitFlags := unitFlags+8192; end; "
        "if TObj(pobj).bbuilt then unitFlags := unitFlags+8; if enemyObj then unitFlags := unitFlags+16; "
        "maxhp := gPlayer[TObj(pobj).pl].objbase[TObj(pobj).cid][TObj(pobj).id].maxhp; "
        "ordType := TObj(pobj).orders[0].itype; ordTarget := TObj(pobj).orders[0].info.trg; "
        "ordRes := TObj(pobj).orders[0].info.restype; activity := 0; "
        "if ordType=gc_obj_order_type_none then activity := 1 "
        "else if ordType=gc_obj_order_type_gainres then activity := 2 "
        "else if ordType=gc_obj_order_type_build then activity := 3; "
        "insideCount := 0; insideCapacity := 0; insideReserved := 0; "
        "if gObjProp[TObj(pobj).cid][TObj(pobj).id].usage=gc_obj_usage_mine then begin "
        "insideCapacity := gObjProp[TObj(pobj).cid][TObj(pobj).id].peasantabsorber+TObj(pobj).individual.addpeasantabsorber; "
        "insideReserved := TObj(pobj).insidereserved; pInside := _misc_GetObjectArgData(hnd, gc_argunit_inside); "
        "if pInside<>nil then insideCount := TIntegerList(pInside).GetCount; end; "
        "ordX := TObj(pobj).orders[0].info.x; ordZ := TObj(pobj).orders[0].info.y; "
        "WriteString(fs, 'U|'+IntToStr(hnd)+'|'+IntToStr(GetGameObjectUniqueIdByHandle(hnd))+'|'+"
        "IntToStr(plHnd)+'|'+IntToStr(plInd)+'|'+IntToStr(TObj(pobj).cid)+'|'+IntToStr(TObj(pobj).id)+'|'+"
        "IntToStr(gObjProp[TObj(pobj).cid][TObj(pobj).id].usage)+'|'+IntToStr(unitFlags)+'|'+"
        "IntToStr(TObj(pobj).hp)+'|'+IntToStr(maxhp)+'|'+IntToStr(Round(TObj(pobj).buildprogress*1000))+'|'+"
        "IntToStr(Round(GetGameObjectPositionXByHandle(hnd)*1000))+'|'+"
        "IntToStr(Round(GetGameObjectPositionYByHandle(hnd)*1000))+'|'+"
        "IntToStr(Round(GetGameObjectPositionZByHandle(hnd)*1000))+'|'+IntToStr(ordType)+'|'+"
        "IntToStr(ordTarget)+'|'+IntToStr(ordRes)+'|'+IntToStr(activity)+'|'+IntToStr(insideCount)+'|'+"
        "IntToStr(insideCapacity)+'|'+IntToStr(insideReserved)+'|'+IntToStr(Round(ordX*1000))+'|'+IntToStr(Round(ordZ*1000))+'|'+"
        "gObjProp[TObj(pobj).cid][TObj(pobj).id].sid+'|'+GetGameObjectStateNameByHandle(hnd)); "
        "emitted := emitted+1; end; end; matchCount := matchCount+1; end; end; end; end; end; "
        "if (myPlInd>=0) and (myPlInd<gc_MaxPlayerCount) then "
        "WriteString(fs, 'S|'+IntToStr(Round(GetGameTime()*1000))+'|'+IntToStr(myPlHnd)+'|'+IntToStr(myPlInd)+'|'+"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_food])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_wood])+'|'+"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_stone])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_gold])+'|'+"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_iron])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_coal])+'|'+IntToStr(matchCount)) "
        "else WriteString(fs, 'E|no_current_player'); CloseFile(fs); end;",
        path.c_str(), include_logic,
        (unsigned long)command.offset, (unsigned long)limit);
    return std::string(prefix);
}

static std::string build_resource_script(const c3agent::Command &command,
                                         const char *result_path) {
    uint32_t limit = command.limit;
    if (!limit || limit > c3agent::MAX_RESPONSE_UNITS)
        limit = c3agent::MAX_RESPONSE_UNITS;
    if (command.offset == 0) limit = 0x7fffffffu;
    char source[8192];
    std::string path = pascal_path(result_path);
    _snprintf_s(source, sizeof(source), _TRUNCATE,
        "var fs, myPlHnd, myPlInd, i, hnd, matchCount, emitted, resType : Integer; "
        "var list : TIntegerList; var pres : Pointer; begin "
        "fs := OpenFileWrite('%s'); myPlHnd := GetPlayerHandleInterfaceIO(); "
        "myPlInd := GetPlayerIndexByHandle(myPlHnd); matchCount := 0; emitted := 0; "
        "_misc_MakeListEnvironmentInRadius(%.6f, %.6f, %.6f, true, true, true, true, true, list); "
        "for i := 0 to list.GetCount-1 do begin hnd := list.Get(i); "
        "pres := _res_GetTRes(hnd); if pres<>nil then begin resType := TRes(pres).itype; "
        "if (resType<>gc_resource_type_none) and TRes(pres).brised and "
        "((not GetFOWEnable()) or (GetFOWLOSData(GetGameObjectPositionXByHandle(hnd), "
        "GetGameObjectPositionZByHandle(hnd))>0)) then begin "
        "if (matchCount>=%lu) and (emitted<%lu) then begin "
        "WriteString(fs, 'R|'+IntToStr(hnd)+'|'+IntToStr(resType)+'|' +"
        "IntToStr(Round(GetGameObjectPositionXByHandle(hnd)*1000))+'|' +"
        "IntToStr(Round(GetGameObjectPositionYByHandle(hnd)*1000))+'|' +"
        "IntToStr(Round(GetGameObjectPositionZByHandle(hnd)*1000))); "
        "emitted := emitted+1; end; matchCount := matchCount+1; end; end; end; "
        "if (myPlInd>=0) and (myPlInd<gc_MaxPlayerCount) then "
        "WriteString(fs, 'S|'+IntToStr(Round(GetGameTime()*1000))+'|'+IntToStr(myPlHnd)+'|'+IntToStr(myPlInd)+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_food])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_wood])+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_stone])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_gold])+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_iron])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_coal])+'|'+IntToStr(matchCount)) "
        "else WriteString(fs, 'E|no_current_player'); CloseFile(fs); end;",
        path.c_str(), command.x, command.z, command.radius,
        (unsigned long)command.offset, (unsigned long)limit);
    return std::string(source);
}

static std::string build_options_script(const c3agent::Command &command,
                                        const char *result_path) {
    char source[8192];
    std::string path = pascal_path(result_path);
    _snprintf_s(source, sizeof(source), _TRUNCATE,
        "var fs, myPlHnd, myPlInd, hnd, cid, producerId, fixedInd, i, id, access, buildingInt, "
        "matchCount, food, wood, stone, gold, iron, coal : Integer; "
        "var pobj : Pointer; var sid, producerSid : String; begin "
        "fs := OpenFileWrite('%s'); myPlHnd := GetPlayerHandleInterfaceIO(); "
        "myPlInd := GetPlayerIndexByHandle(myPlHnd); matchCount := 0; hnd := %ld; "
        "pobj := _unit_GetTObj(hnd); if (pobj<>nil) and (TObj(pobj).pl=myPlInd) then begin "
        "cid := TObj(pobj).cid; producerId := TObj(pobj).id; "
        "producerSid := gObjProp[cid][producerId].sid; "
        "fixedInd := _country_GetFixedProduceIndexBySID(cid, producerSid, false); "
        "if fixedInd>=0 then for i := 0 to gc_country_fixedproduce_maxcount-1 do begin "
        "sid := gCountry[cid].fixedproduce[fixedInd].build[i].id; "
        "if sid<>'' then begin id := _unit_ConvertObjSIDToID(cid, sid); if id>0 then begin "
        "access := _player_CheckAccessControlRequirements(myPlHnd, cid, sid); "
        "buildingInt := 0; if gObjProp[cid][id].bbuilding then buildingInt := 1; "
        "_unit_GetCostByID(cid, id, myPlInd, food, wood, stone, gold, iron, coal); "
        "WriteString(fs, 'O|'+sid+'|'+IntToStr(id)+'|' +"
        "IntToStr(gObjProp[cid][id].usage)+'|'+IntToStr(buildingInt)+'|' +"
        "IntToStr(access)+'|'+IntToStr(food)+'|'+IntToStr(wood)+'|'+IntToStr(stone)+'|' +"
        "IntToStr(gold)+'|'+IntToStr(iron)+'|'+IntToStr(coal)+'|' +"
        "IntToStr(Round(gPlayer[myPlInd].objbase[cid][id].buildtime*1000))); "
        "matchCount := matchCount+1; end; end; end; end; "
        "if (myPlInd>=0) and (myPlInd<gc_MaxPlayerCount) then "
        "WriteString(fs, 'S|'+IntToStr(Round(GetGameTime()*1000))+'|'+IntToStr(myPlHnd)+'|'+IntToStr(myPlInd)+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_food])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_wood])+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_stone])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_gold])+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_iron])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_coal])+'|'+IntToStr(matchCount)) "
        "else WriteString(fs, 'E|no_current_player'); CloseFile(fs); end;",
        path.c_str(), (long)command.handles[0]);
    return std::string(source);
}

static std::string build_upgrades_script(const c3agent::Command &command,
                                         const char *result_path) {
    char source[8192];
    std::string path = pascal_path(result_path);
    _snprintf_s(source, sizeof(source), _TRUNCATE,
        "var fs, myPlHnd, myPlInd, hnd, cid, producerId, upgplaceInd, i, upgind, access, "
        "matchCount, doneInt, progressInt, enabledInt : Integer; "
        "var pobj : Pointer; var upgsid, upgname, producerSid : String; begin "
        "fs := OpenFileWrite('%s'); myPlHnd := GetPlayerHandleInterfaceIO(); "
        "myPlInd := GetPlayerIndexByHandle(myPlHnd); matchCount := 0; hnd := %ld; "
        "pobj := _unit_GetTObj(hnd); if (pobj<>nil) and (TObj(pobj).pl=myPlInd) then begin "
        "cid := TObj(pobj).cid; producerId := TObj(pobj).id; "
        "producerSid := gObjProp[cid][producerId].sid; "
        "upgplaceInd := _country_GetUpgradePlaceIndexBySID(cid, producerSid, false); "
        "if upgplaceInd>=0 then for i := 0 to gc_country_upgradeplace_maxcount-1 do begin "
        "upgsid := gCountry[cid].upgradeplace[upgplaceInd].upgrade[i]; "
        "if upgsid<>'' then begin upgind := _country_GetUpgradeIndexByUpgradeID(cid, upgsid, false); "
        "if upgind>=0 then begin access := _player_CheckAccessControlRequirements(myPlHnd, cid, upgsid); "
        "doneInt := 0; if gPlayer[myPlInd].upgstate[cid][upgind].done then doneInt := 1; "
        "progressInt := 0; if gPlayer[myPlInd].upgstate[cid][upgind].inprogress then progressInt := 1; "
        "enabledInt := 0; if gPlayer[myPlInd].upgstate[cid][upgind].enabled then enabledInt := 1; "
        "upgname := ''; _country_GetUpgradeNameBySID(cid, upgsid, upgname); "
        "WriteString(fs, 'G|'+upgsid+'|'+IntToStr(upgind)+'|' +"
        "IntToStr(gCountry[cid].upgrade[upgind].itype)+'|'+IntToStr(gCountry[cid].upgrade[upgind].level)+'|' +"
        "IntToStr(access)+'|'+IntToStr(gCountry[cid].upgrade[upgind].price[gc_resource_type_food])+'|' +"
        "IntToStr(gCountry[cid].upgrade[upgind].price[gc_resource_type_wood])+'|' +"
        "IntToStr(gCountry[cid].upgrade[upgind].price[gc_resource_type_stone])+'|' +"
        "IntToStr(gCountry[cid].upgrade[upgind].price[gc_resource_type_gold])+'|' +"
        "IntToStr(gCountry[cid].upgrade[upgind].price[gc_resource_type_iron])+'|' +"
        "IntToStr(gCountry[cid].upgrade[upgind].price[gc_resource_type_coal])+'|' +"
        "IntToStr(Round(gCountry[cid].upgrade[upgind].time*1000))+'|' +"
        "IntToStr(Round(gCountry[cid].upgrade[upgind].value))+'|'+IntToStr(doneInt)+'|' +"
        "IntToStr(progressInt)+'|'+IntToStr(enabledInt)+'|'+upgname); "
        "matchCount := matchCount+1; end; end; end; end; "
        "if (myPlInd>=0) and (myPlInd<gc_MaxPlayerCount) then "
        "WriteString(fs, 'S|'+IntToStr(Round(GetGameTime()*1000))+'|'+IntToStr(myPlHnd)+'|'+IntToStr(myPlInd)+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_food])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_wood])+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_stone])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_gold])+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_iron])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_coal])+'|'+IntToStr(matchCount)) "
        "else WriteString(fs, 'E|no_current_player'); CloseFile(fs); end;",
        path.c_str(), (long)command.handles[0]);
    return std::string(source);
}

static std::string build_macro_script(const char *result_path) {
    char source[16384];
    std::string path = pascal_path(result_path);
    _snprintf_s(source, sizeof(source), _TRUNCATE,
        "var fs, myPlHnd, myPlInd, plInd, plHnd, goCount, i, hnd, flags, "
        "popCap, totalPeasants, idlePeasants, gatheringPeasants, buildingPeasants, "
        "ownedUnits, ownedBuildings, enemyUnits, enemyBuildings, ownedMines, "
        "ownedFunctional, ownedHouses, ownedWalls, ownedGates, ownedFields, "
        "enemyFunctional, enemyHouses, enemyWalls, enemyGates, enemyFields, usage, "
        "mineWorkers, mineCapacity, baseCapacity, cap, insideCount, playerCount, resType, "
        "foodWorkers, woodWorkers, stoneWorkers, goldWorkers, ironWorkers, coalWorkers, "
        "famineInt, rebellionInt, peaceModeInt, peaceRemainingMs : Integer; "
        "var pobj, pInside : Pointer; var enemyObj, visibleObj : Boolean; var sid : String; begin "
        "fs := OpenFileWrite('%s'); myPlHnd := GetPlayerHandleInterfaceIO(); "
        "myPlInd := GetPlayerIndexByHandle(myPlHnd); playerCount := 0; "
        "if (myPlInd>=0) and (myPlInd<gc_MaxPlayerCount) then begin "
        "popCap := gPlayer[myPlInd].farm; case gMap.settings.additional.limit of "
        "1: popCap := Min(popCap, gc_mapsettings_limit_1); "
        "2: popCap := Min(popCap, gc_mapsettings_limit_2); "
        "3: popCap := Min(popCap, gc_mapsettings_limit_3); "
        "4: popCap := Min(popCap, gc_mapsettings_limit_4); "
        "5: popCap := Min(popCap, gc_mapsettings_limit_5); "
        "6: popCap := Min(popCap, gc_mapsettings_limit_6); "
        "7: popCap := Min(popCap, gc_mapsettings_limit_7); "
        "8: popCap := Min(popCap, gc_mapsettings_limit_8); end; "
        "goCount := GetPlayerGameObjectsCountByHandle(myPlHnd); "
        "for i := 0 to goCount-1 do begin hnd := GetGameObjectHandleByIndex(i, myPlHnd); "
        "pobj := _unit_GetTObj(hnd); if pobj<>nil then begin "
        "if gObjProp[TObj(pobj).cid][TObj(pobj).id].bbuilding then begin "
        "ownedBuildings := ownedBuildings+1; usage := gObjProp[TObj(pobj).cid][TObj(pobj).id].usage; "
        "sid := gObjProp[TObj(pobj).cid][TObj(pobj).id].sid; "
        "if usage=gc_obj_usage_field then ownedFields := ownedFields+1 "
        "else if usage=gc_obj_usage_farm then ownedHouses := ownedHouses+1 "
        "else if (usage=gc_obj_usage_weakwall) or (usage=gc_obj_usage_hardwall) then begin "
        "if (sid='ukrwga') or (sid='eursga') or (sid='russga') or (sid='tursga') "
        "then ownedGates := ownedGates+1 else ownedWalls := ownedWalls+1; end "
        "else ownedFunctional := ownedFunctional+1; "
        "if usage=gc_obj_usage_mine then begin "
        "ownedMines := ownedMines+1; baseCapacity := gObjProp[TObj(pobj).cid][TObj(pobj).id].peasantabsorber; "
        "cap := baseCapacity+TObj(pobj).individual.addpeasantabsorber; "
        "mineCapacity := mineCapacity+cap; pInside := _misc_GetObjectArgData(hnd, gc_argunit_inside); "
        "if pInside<>nil then begin insideCount := TIntegerList(pInside).GetCount; "
        "mineWorkers := mineWorkers+insideCount; end; end; end else begin "
        "ownedUnits := ownedUnits+1; if gObjProp[TObj(pobj).cid][TObj(pobj).id].usage=gc_obj_usage_peasant then begin "
        "totalPeasants := totalPeasants+1; "
        "if TObj(pobj).orders[0].itype=gc_obj_order_type_none then idlePeasants := idlePeasants+1 "
        "else if TObj(pobj).orders[0].itype=gc_obj_order_type_gainres then begin "
        "gatheringPeasants := gatheringPeasants+1; resType := TObj(pobj).orders[0].info.restype; "
        "case resType of gc_resource_type_food: foodWorkers := foodWorkers+1; "
        "gc_resource_type_wood: woodWorkers := woodWorkers+1; gc_resource_type_stone: stoneWorkers := stoneWorkers+1; "
        "gc_resource_type_gold: goldWorkers := goldWorkers+1; gc_resource_type_iron: ironWorkers := ironWorkers+1; "
        "gc_resource_type_coal: coalWorkers := coalWorkers+1; end; end "
        "else if TObj(pobj).orders[0].itype=gc_obj_order_type_gotomine then gatheringPeasants := gatheringPeasants+1 "
        "else if (TObj(pobj).orders[0].itype=gc_obj_order_type_build) or "
        "(TObj(pobj).orders[0].itype=gc_obj_order_type_repair) then buildingPeasants := buildingPeasants+1; "
        "end; end; end; end; "
        "for plInd := 0 to gc_MaxPlayerCount-1 do begin plHnd := GetPlayerHandleByIndex(plInd); "
        "if gMap.players[plInd].bexists then begin flags := 1; "
        "if gMap.players[plInd].bhuman then flags := flags+2; "
        "if gPlayer[plInd].bai then flags := flags+8; "
        "if (plInd<>myPlInd) and GetIsEnemyPlayersByHandle(myPlHnd, plHnd) then flags := flags+4; "
        "goCount := GetPlayerGameObjectsCountByHandle(plHnd); "
        "WriteString(fs, 'P|'+IntToStr(plHnd)+'|'+IntToStr(plInd)+'|'+IntToStr(gMap.players[plInd].cid)+'|' +"
        "IntToStr(gMap.players[plInd].team)+'|'+IntToStr(gMap.players[plInd].color)+'|' +"
        "IntToStr(gPlayer[plInd].victorystate)+'|'+IntToStr(goCount)+'|'+IntToStr(flags)); "
        "playerCount := playerCount+1; "
        "if (plInd<>myPlInd) and GetIsEnemyPlayersByHandle(myPlHnd, plHnd) then "
        "for i := 0 to goCount-1 do begin hnd := GetGameObjectHandleByIndex(i, plHnd); "
        "pobj := _unit_GetTObj(hnd); if pobj<>nil then begin visibleObj := (not GetFOWEnable()) or "
        "(GetFOWLOSData(GetGameObjectPositionXByHandle(hnd), GetGameObjectPositionZByHandle(hnd))>0); "
        "if visibleObj then begin if gObjProp[TObj(pobj).cid][TObj(pobj).id].bbuilding then begin "
        "enemyBuildings := enemyBuildings+1; usage := gObjProp[TObj(pobj).cid][TObj(pobj).id].usage; "
        "sid := gObjProp[TObj(pobj).cid][TObj(pobj).id].sid; "
        "if usage=gc_obj_usage_field then enemyFields := enemyFields+1 "
        "else if usage=gc_obj_usage_farm then enemyHouses := enemyHouses+1 "
        "else if (usage=gc_obj_usage_weakwall) or (usage=gc_obj_usage_hardwall) then begin "
        "if (sid='ukrwga') or (sid='eursga') or (sid='russga') or (sid='tursga') "
        "then enemyGates := enemyGates+1 else enemyWalls := enemyWalls+1; end "
        "else enemyFunctional := enemyFunctional+1; end else enemyUnits := enemyUnits+1; end; end; end; end; end; "
        "famineInt := 0; if gPlayer[myPlInd].bfamine then famineInt := 1; "
        "rebellionInt := 0; if gPlayer[myPlInd].brebellion then rebellionInt := 1; "
        "peaceModeInt := 0; peaceRemainingMs := 0; if gbool_peacemode then begin "
        "peaceModeInt := 1; peaceRemainingMs := Round((gfloat_peacetime-GetGameTime)*1000); "
        "if peaceRemainingMs<0 then peaceRemainingMs := 0; end; "
        "WriteString(fs, 'H|'+IntToStr(Round(GetCurrentTime*1000))+'|'+IntToStr(famineInt)+'|'+IntToStr(rebellionInt)+'|' +"
        "IntToStr(Round(gPlayer[myPlInd].lastattacktime*1000))+'|'+IntToStr(gint_gui_alarmevent)+'|' +"
        "IntToStr(Round(gfloat_gui_alarmx*1000))+'|'+IntToStr(Round(gfloat_gui_alarmz*1000))+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.resincome[gc_resource_type_food])+'|'+IntToStr(gPlayer[myPlInd].counter.resincome[gc_resource_type_wood])+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.resincome[gc_resource_type_stone])+'|'+IntToStr(gPlayer[myPlInd].counter.resincome[gc_resource_type_gold])+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.resincome[gc_resource_type_iron])+'|'+IntToStr(gPlayer[myPlInd].counter.resincome[gc_resource_type_coal])+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.resconsume[gc_resource_type_food])+'|'+IntToStr(gPlayer[myPlInd].counter.resconsume[gc_resource_type_wood])+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.resconsume[gc_resource_type_stone])+'|'+IntToStr(gPlayer[myPlInd].counter.resconsume[gc_resource_type_gold])+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.resconsume[gc_resource_type_iron])+'|'+IntToStr(gPlayer[myPlInd].counter.resconsume[gc_resource_type_coal])+'|' +"
        "IntToStr(peaceModeInt)+'|'+IntToStr(peaceRemainingMs)); "
        "WriteString(fs, 'M|'+IntToStr(Round(GetGameTime()*1000))+'|'+IntToStr(myPlHnd)+'|'+IntToStr(myPlInd)+'|' +"
        "IntToStr(gInterface.gamemode)+'|'+IntToStr(gPlayer[myPlInd].victorystate)+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.farmused)+'|'+IntToStr(popCap)+'|'+IntToStr(totalPeasants)+'|' +"
        "IntToStr(idlePeasants)+'|'+IntToStr(gatheringPeasants)+'|'+IntToStr(buildingPeasants)+'|' +"
        "IntToStr(foodWorkers)+'|'+IntToStr(woodWorkers)+'|'+IntToStr(stoneWorkers)+'|'+IntToStr(goldWorkers)+'|' +"
        "IntToStr(ironWorkers)+'|'+IntToStr(coalWorkers)+'|'+IntToStr(ownedUnits)+'|'+IntToStr(ownedBuildings)+'|' +"
        "IntToStr(enemyUnits)+'|'+IntToStr(enemyBuildings)+'|' +"
        "IntToStr(ownedFunctional)+'|'+IntToStr(ownedHouses)+'|'+IntToStr(ownedWalls)+'|'+IntToStr(ownedGates)+'|'+IntToStr(ownedFields)+'|' +"
        "IntToStr(enemyFunctional)+'|'+IntToStr(enemyHouses)+'|'+IntToStr(enemyWalls)+'|'+IntToStr(enemyGates)+'|'+IntToStr(enemyFields)+'|' +"
        "IntToStr(ownedMines)+'|'+IntToStr(mineWorkers)+'|'+IntToStr(mineCapacity)+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_food])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_wood])+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_stone])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_gold])+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_iron])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_coal])+'|'+IntToStr(playerCount)); "
        "end else WriteString(fs, 'E|no_current_player'); CloseFile(fs); end;",
        path.c_str());
    return std::string(source);
}

static std::string build_events_script(const char *result_path) {
    char source[12288];
    std::string path = pascal_path(result_path);
    _snprintf_s(source, sizeof(source), _TRUNCATE,
        "var fs, myPlHnd, myPlInd, i, duplicateInt, famineInt, rebellionInt, peaceModeInt, peaceRemainingMs : Integer; "
        "var arg1, arg2 : String; begin fs := OpenFileWrite('%s'); "
        "myPlHnd := GetPlayerHandleInterfaceIO(); myPlInd := GetPlayerIndexByHandle(myPlHnd); "
        "if (myPlInd>=0) and (myPlInd<gc_MaxPlayerCount) then begin "
        "for i := 0 to gLogMessages.count-1 do if (i<%lu) and "
        "(gLogMessages.msg[i].id<>gc_logmessagesid_none) then begin "
        "duplicateInt := 0; if gLogMessages.msg[i].ballowdublicates then duplicateInt := 1; "
        "arg1 := StrReplace(gLogMessages.msg[i].s1, '|', '/'); "
        "arg2 := StrReplace(gLogMessages.msg[i].s2, '|', '/'); "
        "WriteString(fs, 'N|'+IntToStr(gLogMessages.msg[i].id)+'|' +"
        "IntToStr(Round(gLogMessages.msg[i].time*1000))+'|'+IntToStr(duplicateInt)+'|'+arg1+'|'+arg2); end; "
        "famineInt := 0; if gPlayer[myPlInd].bfamine then famineInt := 1; "
        "rebellionInt := 0; if gPlayer[myPlInd].brebellion then rebellionInt := 1; "
        "peaceModeInt := 0; peaceRemainingMs := 0; if gbool_peacemode then begin "
        "peaceModeInt := 1; peaceRemainingMs := Round((gfloat_peacetime-GetGameTime)*1000); "
        "if peaceRemainingMs<0 then peaceRemainingMs := 0; end; "
        "WriteString(fs, 'H|'+IntToStr(Round(GetCurrentTime*1000))+'|'+IntToStr(famineInt)+'|'+IntToStr(rebellionInt)+'|' +"
        "IntToStr(Round(gPlayer[myPlInd].lastattacktime*1000))+'|'+IntToStr(gint_gui_alarmevent)+'|' +"
        "IntToStr(Round(gfloat_gui_alarmx*1000))+'|'+IntToStr(Round(gfloat_gui_alarmz*1000))+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.resincome[gc_resource_type_food])+'|'+IntToStr(gPlayer[myPlInd].counter.resincome[gc_resource_type_wood])+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.resincome[gc_resource_type_stone])+'|'+IntToStr(gPlayer[myPlInd].counter.resincome[gc_resource_type_gold])+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.resincome[gc_resource_type_iron])+'|'+IntToStr(gPlayer[myPlInd].counter.resincome[gc_resource_type_coal])+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.resconsume[gc_resource_type_food])+'|'+IntToStr(gPlayer[myPlInd].counter.resconsume[gc_resource_type_wood])+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.resconsume[gc_resource_type_stone])+'|'+IntToStr(gPlayer[myPlInd].counter.resconsume[gc_resource_type_gold])+'|' +"
        "IntToStr(gPlayer[myPlInd].counter.resconsume[gc_resource_type_iron])+'|'+IntToStr(gPlayer[myPlInd].counter.resconsume[gc_resource_type_coal])+'|' +"
        "IntToStr(peaceModeInt)+'|'+IntToStr(peaceRemainingMs)); "
        "WriteString(fs, 'S|'+IntToStr(Round(GetGameTime()*1000))+'|'+IntToStr(myPlHnd)+'|'+IntToStr(myPlInd)+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_food])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_wood])+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_stone])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_gold])+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_iron])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_coal])+'|' +"
        "IntToStr(gLogMessages.count)); end else WriteString(fs, 'E|no_current_player'); CloseFile(fs); end;",
        path.c_str(), (unsigned long)c3agent::MAX_RESPONSE_EVENTS);
    return std::string(source);
}

static std::string build_queues_script(const c3agent::Command &command,
                                       const char *result_path) {
    std::string path = pascal_path(result_path);
    char header[4096];
    _snprintf_s(header, sizeof(header), _TRUNCATE,
        "var fs, myPlHnd, myPlInd, hnd, i, j, cid, itemCid, itemId, queueCount, "
        "emitted, blockReason, popCap : Integer; var pobj : Pointer; "
        "var sid : String; begin fs := OpenFileWrite('%s'); "
        "myPlHnd := GetPlayerHandleInterfaceIO(); myPlInd := GetPlayerIndexByHandle(myPlHnd); "
        "emitted := 0; popCap := gPlayer[myPlInd].farm; case gMap.settings.additional.limit of "
        "1: popCap := Min(popCap, gc_mapsettings_limit_1); 2: popCap := Min(popCap, gc_mapsettings_limit_2); "
        "3: popCap := Min(popCap, gc_mapsettings_limit_3); 4: popCap := Min(popCap, gc_mapsettings_limit_4); "
        "5: popCap := Min(popCap, gc_mapsettings_limit_5); 6: popCap := Min(popCap, gc_mapsettings_limit_6); "
        "7: popCap := Min(popCap, gc_mapsettings_limit_7); 8: popCap := Min(popCap, gc_mapsettings_limit_8); end; ",
        path.c_str());
    std::string script(header);
    char body[4096];
    for (uint32_t n = 0; n < command.handle_count; ++n) {
        _snprintf_s(body, sizeof(body), _TRUNCATE,
            "hnd := %ld; pobj := _unit_GetTObj(hnd); if (pobj<>nil) and "
            "(TObj(pobj).pl=myPlInd) and gObjProp[TObj(pobj).cid][TObj(pobj).id].bbuilding then begin "
            "cid := TObj(pobj).cid; queueCount := 0; for j := 0 to gc_obj_MaxOrderCount-1 do "
            "if TObj(pobj).orders[j].itype<>gc_obj_order_type_none then queueCount := queueCount+1; "
            "for j := 0 to gc_obj_MaxOrderCount-1 do if (emitted<%lu) and "
            "(TObj(pobj).orders[j].itype<>gc_obj_order_type_none) then begin "
            "itemCid := 0; itemId := 0; sid := ''; blockReason := 0; "
            "if TObj(pobj).orders[j].itype=gc_obj_order_type_produce then begin "
            "itemCid := TObj(pobj).orders[j].info.upgradeid; itemId := TObj(pobj).orders[j].info.produceid; "
            "if itemId>0 then sid := gObjProp[itemCid][itemId].sid; "
            "if (j=0) and (gPlayer[myPlInd].counter.farmused>=popCap) and "
            "(not gObjProp[itemCid][itemId].bbuilding) and "
            "(gObjProp[itemCid][itemId].usage<>gc_obj_usage_field) then blockReason := 1 "
            "else if (j=0) and _unit_CheckCapturersStopProduce(hnd) then blockReason := 3 "
            "else if (j=0) and (TObj(pobj).orders[j].info.amount=gc_obj_order_produce_infinite) and "
            "(TObj(pobj).orders[j].info.progress=0) and (not _unit_CanApplyCostByID(itemCid, itemId, myPlInd)) "
            "then blockReason := 2 "
            "else if _player_CheckAccessControlRequirements(myPlHnd, itemCid, sid)<>gc_result_checkaccesscontrolreq_ok "
            "then blockReason := 4; end else if TObj(pobj).orders[j].itype=gc_obj_order_type_performupgrade then begin "
            "itemCid := cid; itemId := TObj(pobj).orders[j].info.upgradeid; "
            "_country_GetUpgradeSIDByUpgradeID(itemCid, itemId, sid); end; "
            "WriteString(fs, 'Q|'+IntToStr(hnd)+'|'+IntToStr(j)+'|'+IntToStr(TObj(pobj).orders[j].itype)+'|' +"
            "IntToStr(itemCid)+'|'+IntToStr(itemId)+'|'+IntToStr(TObj(pobj).orders[j].info.amount)+'|' +"
            "IntToStr(Round(TObj(pobj).orders[j].info.progress*1000))+'|'+IntToStr(blockReason)+'|' +"
            "IntToStr(queueCount)+'|'+sid); emitted := emitted+1; end; end; ",
            (long)command.handles[n],
            (unsigned long)c3agent::MAX_RESPONSE_QUEUES);
        script.append(body);
    }
    char footer[2048];
    _snprintf_s(footer, sizeof(footer), _TRUNCATE,
        "WriteString(fs, 'S|'+IntToStr(Round(GetGameTime()*1000))+'|'+IntToStr(myPlHnd)+'|'+IntToStr(myPlInd)+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_food])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_wood])+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_stone])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_gold])+'|' +"
        "IntToStr(not gPlayer[myPlInd].res[gc_resource_type_iron])+'|'+IntToStr(not gPlayer[myPlInd].res[gc_resource_type_coal])+'|' +"
        "IntToStr(emitted)); CloseFile(fs); end;");
    script.append(footer);
    return script;
}

static void append_handle_validation(std::string *script,
                                     const c3agent::Command &command) {
    char line[512];
    for (uint32_t i = 0; i < command.handle_count; ++i) {
        if (command.handles[i] <= 0) continue;
        _snprintf_s(line, sizeof(line), _TRUNCATE,
            "hnd := %ld; found := false; for j := 0 to goCount-1 do "
            "if GetGameObjectHandleByIndex(j, plHnd)=hnd then found := true; "
            "if found then begin "
            "list.Add(hnd); accepted := accepted+1; end; ",
            (long)command.handles[i]);
        script->append(line);
    }
}

static std::string build_action_script(const c3agent::Command &command,
                                       const char *result_path) {
    char header[2048];
    std::string path = pascal_path(result_path);
    _snprintf_s(header, sizeof(header), _TRUNCATE,
        "var fs, plHnd, plInd, hnd, accepted, resultHnd, cid, id, producerId, fixedInd, "
        "upgplaceInd, upgid, i, j, dummyHnd, miscPlHnd, usage, resType, resultCode, capacity, "
        "insideCount, freeSlots, ring, dx, dz, otherPl, otherHnd, otherCount, k, scanGridX, scanGridY, "
        "goCount, mineAssigned, buildAssigned, foodAssigned, woodAssigned, stoneAssigned, foodCount, "
        "takeCount, desiredWood, desiredStone, anchorHnd, millHnd, existingBuilders, cancelAmount, "
        "countryCid, primaryRes, stoneUpgradeCount, mineUpgradesStarted, claimedMine, bestIndex, "
        "claimHnd, claimRes, fieldId, fieldQueued, access, queueHasUpgrade, econUpgradesStarted : Integer; "
        "var pobj, targetObj, pres, pInside : Pointer; var ok, allowed, canplace, found, threatened, woodBoost, foodBoost : Boolean; "
        "var buildX, buildZ, centerX, centerZ, candidateX, candidateZ, distX, distZ, "
        "anchorX, anchorZ, millX, millZ, woodX, woodZ, stoneX, stoneZ, targetX, targetZ, "
        "bestDist, currentDist, bestClaimDist, woodBestDist, stoneBestDist : Float; "
        "var list, workList, resList : TIntegerList; var squads : TPtrList; var sid, producerSid : String; "
        "begin plHnd := GetPlayerHandleInterfaceIO(); plInd := GetPlayerIndexByHandle(plHnd); "
        "accepted := 0; resultHnd := 0; resType := 0; resultCode := 0; primaryRes := 0; "
        "mineUpgradesStarted := 0; claimedMine := 0; ok := false; allowed := false; ");
    std::string script(header);
    script.append(
        "goCount := GetPlayerGameObjectsCountByHandle(plHnd); "
        "if (plInd>=0) and (gPlayer[plInd].victorystate=0) then begin ");
    append_handle_validation(&script, command);

    // Optimizer scripts are intentionally self-contained and can be large.
    // Leave enough room so _snprintf_s cannot silently truncate valid DWS.
    char action[65536];
    switch (command.type) {
    case c3agent::CMD_GET_TERRITORY_STATUS:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "resultHnd := -2; resType := 0; if _misc_PosToScanGridIndices(%.6f, %.6f, scanGridX, scanGridY) then begin "
            "resultHnd := gScanGrid[scanGridX,scanGridY].owner; if (resultHnd<0) or (resultHnd=plInd) "
            "then resType := 1; accepted := 1; ok := true; end; ", command.x, command.z);
        break;
    case c3agent::CMD_MOVE:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "allowed := true; if gbool_peacemode then begin allowed := false; "
            "if _misc_PosToScanGridIndices(%.6f, %.6f, scanGridX, scanGridY) then "
            "allowed := _misc_IsCorrectScanCellOwner(plInd, scanGridX, scanGridY); end; "
            "if not allowed then resultCode := 6 else if list.GetCount>0 then begin _player_SetUnitsPosition(plInd, "
            "gc_obj_order_move_mode_default, list, %.6f, %.6f, 0, -1); ok := true; end; ",
            command.x, command.z, command.x, command.z);
        break;
    case c3agent::CMD_ATTACK_MOVE:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "allowed := true; if gbool_peacemode then begin allowed := false; "
            "if _misc_PosToScanGridIndices(%.6f, %.6f, scanGridX, scanGridY) then "
            "allowed := _misc_IsCorrectScanCellOwner(plInd, scanGridX, scanGridY); end; "
            "if not allowed then resultCode := 6 else if list.GetCount>0 then begin _player_SetUnitsPosition(plInd, "
            "gc_obj_order_move_mode_attack, list, %.6f, %.6f, 0, -1); ok := true; end; ",
            command.x, command.z, command.x, command.z);
        break;
    case c3agent::CMD_ATTACK:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "targetObj := _unit_GetTObj(%ld); allowed := true; if gbool_peacemode then begin allowed := false; "
            "if targetObj<>nil then if _misc_PosToScanGridIndices(GetGameObjectPositionXByHandle(%ld), "
            "GetGameObjectPositionZByHandle(%ld), scanGridX, scanGridY) then "
            "allowed := _misc_IsCorrectScanCellOwner(plInd, scanGridX, scanGridY); end; "
            "if not allowed then resultCode := 6 else if (list.GetCount>0) and "
            "(targetObj<>nil) and GetIsEnemyPlayersByHandle(plHnd, "
            "GetGameObjectPlayerHandleByHandle(%ld)) and "
            "((not GetFOWEnable()) or (GetFOWLOSData(GetGameObjectPositionXByHandle(%ld), "
            "GetGameObjectPositionZByHandle(%ld))>0)) then begin "
            "_player_OrderUnitsToAttack(plInd, %ld, list, squads, true, true); ok := true; end; ",
            (long)command.target_handle, (long)command.target_handle,
            (long)command.target_handle, (long)command.target_handle,
            (long)command.target_handle, (long)command.target_handle,
            (long)command.target_handle);
        break;
    case c3agent::CMD_GATHER:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "for i := list.GetCount-1 downto 0 do begin pobj := _unit_GetTObj(list.Get(i)); "
            "if (pobj=nil) or (gObjProp[TObj(pobj).cid][TObj(pobj).id].usage<>gc_obj_usage_peasant) "
            "then list.Delete(i); end; accepted := list.GetCount; "
            "allowed := true; if gbool_peacemode then begin allowed := false; "
            "if _misc_PosToScanGridIndices(%.6f, %.6f, scanGridX, scanGridY) then "
            "allowed := _misc_IsCorrectScanCellOwner(plInd, scanGridX, scanGridY); end; "
            "if not allowed then resultCode := 6 else if accepted>0 then begin "
            "_player_OrderUnitsListToGainRes(list, %.6f, %.6f, %ld, true); ok := true; end; ",
            command.x, command.z, command.x, command.z, (long)command.resource_type);
        break;
    case c3agent::CMD_PRODUCE: {
        char amount_text[40];
        if (command.amount == -1)
            strcpy_s(amount_text, "gc_obj_order_produce_infinite");
        else
            _snprintf_s(amount_text, sizeof(amount_text), _TRUNCATE,
                        "%ld", (long)command.amount);
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "if list.GetCount>0 then begin pobj := _unit_GetTObj(list.Get(0)); "
            "if pobj<>nil then begin cid := TObj(pobj).cid; producerId := TObj(pobj).id; "
            "producerSid := gObjProp[cid][producerId].sid; sid := '%s'; "
            "fixedInd := _country_GetFixedProduceIndexBySID(cid, producerSid, false); "
            "id := _unit_ConvertObjSIDToID(cid, sid); "
            "if (id>0) and (fixedInd>=0) and "
            "(_country_GetFixedProduceBuildIndexBySID(cid, fixedInd, sid)>=0) and "
            "(_player_CheckAccessControlRequirements(plHnd, cid, sid)=gc_result_checkaccesscontrolreq_ok) then begin "
            "for i := list.GetCount-1 downto 0 do begin pobj := _unit_GetTObj(list.Get(i)); "
            "if (pobj=nil) or (TObj(pobj).cid<>cid) or (TObj(pobj).id<>producerId) then list.Delete(i); end; "
            "accepted := list.GetCount; if accepted>0 then "
            "ok := _unit_ProduceUnit(plHnd, list, cid, id, %s, true, true, true); end; end; end; ",
            command.sid, amount_text);
        break;
    }
    case c3agent::CMD_BUILD:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "allowed := true; if gbool_peacemode then begin allowed := false; "
            "if _misc_PosToScanGridIndices(%.6f, %.6f, scanGridX, scanGridY) then "
            "allowed := _misc_IsCorrectScanCellOwner(plInd, scanGridX, scanGridY); end; "
            "if not allowed then resultCode := 6 else if list.GetCount>0 then begin pobj := _unit_GetTObj(list.Get(0)); "
            "if pobj<>nil then begin cid := TObj(pobj).cid; producerId := TObj(pobj).id; "
            "producerSid := gObjProp[cid][producerId].sid; sid := '%s'; "
            "fixedInd := _country_GetFixedProduceIndexBySID(cid, producerSid, false); "
            "id := _unit_ConvertObjSIDToID(cid, sid); "
            "if (id>0) and gObjProp[cid][id].bbuilding and "
            "(gObjProp[cid][id].usage<>gc_obj_usage_mine) and IsPositionInMapWorld(%.6f, 0, %.6f) and (fixedInd>=0) and "
            "(_country_GetFixedProduceBuildIndexBySID(cid, fixedInd, sid)>=0) and "
            "(_player_CheckAccessControlRequirements(plHnd, cid, sid)=gc_result_checkaccesscontrolreq_ok) then begin "
            "for i := list.GetCount-1 downto 0 do begin pobj := _unit_GetTObj(list.Get(i)); "
            "if (pobj=nil) or (TObj(pobj).cid<>cid) or (TObj(pobj).id<>producerId) then list.Delete(i); end; "
            "accepted := list.GetCount; canplace := false; miscPlHnd := GetPlayerHandleByIndex(gc_playerind_misc); "
            "dummyHnd := _player_CreateConstructionDummyBySID(miscPlHnd, cid, sid, %.6f, %.6f); "
            "if dummyHnd<>0 then begin usage := gObjProp[cid][id].usage; "
            "canplace := _misc_CanPlaceBuilding(dummyHnd, plInd, usage, %.6f, %.6f, "
            "gc_path_mincoldist, 0.26, 0.5, gc_path_minemincoldist, true); "
            "GameObjectDestroyByHandle(dummyHnd); end; if not canplace then resultCode := 1; "
            "if (accepted>0) and canplace then begin "
            "resultHnd := _player_ConstructBuildingList(plHnd, cid, sid, %.6f, %.6f, list, true, true); "
            "ok := resultHnd<>0; end; end; end; end; ",
            command.x, command.z, command.sid, command.x, command.z,
            command.x, command.z, command.x, command.z,
            command.x, command.z);
        break;
    case c3agent::CMD_BUILD_MINE:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "resultCode := 4; pres := _res_GetTRes(%ld); allowed := true; if (pres<>nil) and gbool_peacemode then begin "
            "allowed := false; if _misc_PosToScanGridIndices(GetGameObjectPositionXByHandle(%ld), "
            "GetGameObjectPositionZByHandle(%ld), scanGridX, scanGridY) then "
            "allowed := _misc_IsCorrectScanCellOwner(plInd, scanGridX, scanGridY); end; "
            "if not allowed then resultCode := 6 else if (list.GetCount>0) and (pres<>nil) and TRes(pres).brised and "
            "((not GetFOWEnable()) or (GetFOWLOSData(GetGameObjectPositionXByHandle(%ld), "
            "GetGameObjectPositionZByHandle(%ld))>0)) then begin resType := TRes(pres).itype; sid := ''; "
            "case resType of gc_resource_type_gold: sid := 'eurgol'; "
            "gc_resource_type_iron: sid := 'euriro'; gc_resource_type_coal: sid := 'eurcoa'; end; "
            "if sid<>'' then begin resultCode := 1; pobj := _unit_GetTObj(list.Get(0)); if pobj<>nil then begin "
            "cid := TObj(pobj).cid; producerId := TObj(pobj).id; producerSid := gObjProp[cid][producerId].sid; "
            "fixedInd := _country_GetFixedProduceIndexBySID(cid, producerSid, false); id := _unit_ConvertObjSIDToID(cid, sid); "
            "producerSid := 'eurgol'; if (id>0) and (fixedInd>=0) and "
            "(_country_GetFixedProduceBuildIndexBySID(cid, fixedInd, producerSid)>=0) and "
            "(_player_CheckAccessControlRequirements(plHnd, cid, producerSid)=gc_result_checkaccesscontrolreq_ok) then begin "
            "for i := list.GetCount-1 downto 0 do begin pobj := _unit_GetTObj(list.Get(i)); "
            "if (pobj=nil) or (TObj(pobj).cid<>cid) or (TObj(pobj).id<>producerId) then list.Delete(i); end; "
            "while list.GetCount>5 do list.Delete(list.GetCount-1); "
            "buildX := GetGameObjectPositionXByHandle(%ld); buildZ := GetGameObjectPositionZByHandle(%ld); "
            "accepted := list.GetCount; if accepted>0 then begin "
            "resultHnd := _player_ConstructBuildingList(plHnd, cid, sid, buildX, buildZ, list, true, true); "
            "ok := resultHnd<>0; if ok then resultCode := 0; end; end; end; end; end; ",
            (long)command.target_handle, (long)command.target_handle, (long)command.target_handle,
            (long)command.target_handle, (long)command.target_handle,
            (long)command.target_handle, (long)command.target_handle);
        break;
    case c3agent::CMD_FILL_MINE:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "resultCode := 4; targetObj := _unit_GetTObj(%ld); if (targetObj<>nil) and (TObj(targetObj).pl=plInd) and "
            "TObj(targetObj).bbuilt and (gObjProp[TObj(targetObj).cid][TObj(targetObj).id].usage=gc_obj_usage_mine) then begin "
            "sid := gObjProp[TObj(targetObj).cid][TObj(targetObj).id].sid; resType := 0; "
            "if sid='eurgol' then resType := gc_resource_type_gold else if sid='euriro' then resType := gc_resource_type_iron "
            "else if sid='eurcoa' then resType := gc_resource_type_coal; "
            "for i := list.GetCount-1 downto 0 do begin pobj := _unit_GetTObj(list.Get(i)); "
            "if (pobj=nil) or (gObjProp[TObj(pobj).cid][TObj(pobj).id].usage<>gc_obj_usage_peasant) then list.Delete(i); end; "
            "capacity := gObjProp[TObj(targetObj).cid][TObj(targetObj).id].peasantabsorber+"
            "TObj(targetObj).individual.addpeasantabsorber; insideCount := 0; "
            "pInside := _misc_GetObjectArgData(%ld, gc_argunit_inside); if pInside<>nil then insideCount := TIntegerList(pInside).GetCount; "
            "freeSlots := capacity-insideCount-TObj(targetObj).insidereserved; if freeSlots<0 then freeSlots := 0; resultCode := 3; "
            "while list.GetCount>freeSlots do list.Delete(list.GetCount-1); accepted := list.GetCount; "
            "if (accepted>0) and (resType>0) then begin _player_OrderUnitsToGoInside(plInd, list, squads, %ld, true, true); "
            "resultHnd := %ld; ok := true; resultCode := 0; end; end; ",
            (long)command.target_handle, (long)command.target_handle,
            (long)command.target_handle,
            (long)command.target_handle);
        break;
    case c3agent::CMD_ASSIST_CONSTRUCTION:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "resultCode := 4; found := false; for i := 0 to goCount-1 do "
            "if GetGameObjectHandleByIndex(i, plHnd)=%ld then found := true; "
            "targetObj := nil; if found then targetObj := _unit_GetTObj(%ld); "
            "if (targetObj<>nil) and (TObj(targetObj).pl=plInd) and (not TObj(targetObj).bbuilt) and "
            "gObjProp[TObj(targetObj).cid][TObj(targetObj).id].bbuilding then begin "
            "for i := list.GetCount-1 downto 0 do begin pobj := _unit_GetTObj(list.Get(i)); "
            "if (pobj=nil) or (gObjProp[TObj(pobj).cid][TObj(pobj).id].usage<>gc_obj_usage_peasant) "
            "then list.Delete(i); end; existingBuilders := 0; goCount := GetPlayerGameObjectsCountByHandle(plHnd); "
            "for i := 0 to goCount-1 do begin otherHnd := GetGameObjectHandleByIndex(i, plHnd); pobj := _unit_GetTObj(otherHnd); "
            "if (pobj<>nil) and (gObjProp[TObj(pobj).cid][TObj(pobj).id].usage=gc_obj_usage_peasant) and "
            "(TObj(pobj).orders[0].itype=gc_obj_order_type_build) and "
            "(TObj(pobj).orders[0].info.trg=%ld) then existingBuilders := existingBuilders+1; end; "
            "takeCount := %ld; if (gObjProp[TObj(targetObj).cid][TObj(targetObj).id].usage=gc_obj_usage_mine) "
            "and (takeCount>5) then takeCount := 5; takeCount := takeCount-existingBuilders; if takeCount<0 then takeCount := 0; "
            "while list.GetCount>takeCount do list.Delete(list.GetCount-1); "
            "accepted := list.GetCount; if accepted>0 then begin "
            "_player_OrderUnitsToBuild(list, %ld, true, false, true); resultHnd := %ld; ok := true; resultCode := 0; end; end; ",
            (long)command.target_handle, (long)command.target_handle,
            (long)command.target_handle, (long)command.amount,
            (long)command.target_handle, (long)command.target_handle);
        break;
    case c3agent::CMD_CANCEL_PRODUCTION:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "accepted := 0; sid := '%s'; for i := 0 to list.GetCount-1 do begin hnd := list.Get(i); "
            "pobj := _unit_GetTObj(hnd); if pobj<>nil then begin cid := TObj(pobj).cid; "
            "id := _unit_ConvertObjSIDToID(cid, sid); found := false; cancelAmount := %ld; "
            "if id>0 then for j := 0 to gc_obj_MaxOrderCount-1 do "
            "if (TObj(pobj).orders[j].itype=gc_obj_order_type_produce) and "
            "(TObj(pobj).orders[j].info.produceid=id) then begin found := true; "
            "if cancelAmount=-1 then begin cancelAmount := TObj(pobj).orders[j].info.amount; "
            "if cancelAmount<=0 then cancelAmount := -1; end; end; "
            "if found then begin _unit_CancelUnitProduction(hnd, cid, id, cancelAmount, false); "
            "accepted := accepted+1; end; end; end; "
            "ok := accepted>0; ", command.sid, (long)command.amount);
        break;
#if 0 // Persistent policy belongs to c3agent.exe, never to the injected bridge.
    case c3agent::CMD_OPTIMIZE_PEASANTS:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "mineAssigned := 0; buildAssigned := 0; foodAssigned := 0; woodAssigned := 0; stoneAssigned := 0; "
            "econUpgradesStarted := 0; anchorHnd := 0; millHnd := 0; countryCid := -1; "
            "woodBoost := false; foodBoost := false; stoneUpgradeCount := 0; goCount := GetPlayerGameObjectsCountByHandle(plHnd); "
            "for i := 0 to goCount-1 do begin hnd := GetGameObjectHandleByIndex(i, plHnd); pobj := _unit_GetTObj(hnd); "
            "if pobj<>nil then begin usage := gObjProp[TObj(pobj).cid][TObj(pobj).id].usage; "
            "if countryCid<0 then countryCid := TObj(pobj).cid; "
            "if gObjProp[TObj(pobj).cid][TObj(pobj).id].bbuilding then begin "
            "if TObj(pobj).bbuilt and ((usage=gc_obj_usage_storage) or (usage=gc_obj_usage_center)) and (anchorHnd=0) then anchorHnd := hnd; "
            "if TObj(pobj).bbuilt and (usage=gc_obj_usage_mill) and (millHnd=0) then millHnd := hnd; end "
            "else if (usage=gc_obj_usage_peasant) and ((TObj(pobj).orders[0].itype=gc_obj_order_type_none) or "
            "(TObj(pobj).orders[0].itype=gc_obj_order_type_gainres)) then list.Add(hnd); end; end; "
            // Start the four mandatory economy lines (Mill Food, Academy Wood,
            // Blacksmith fields, and both Academy Stone upgrades) as soon as
            // their real access and resource checks permit it.
            "for i := 0 to goCount-1 do begin hnd := GetGameObjectHandleByIndex(i, plHnd); targetObj := _unit_GetTObj(hnd); "
            "if (targetObj<>nil) and TObj(targetObj).bbuilt and "
            "gObjProp[TObj(targetObj).cid][TObj(targetObj).id].bbuilding then begin "
            "cid := TObj(targetObj).cid; producerSid := gObjProp[cid][TObj(targetObj).id].sid; "
            "upgplaceInd := _country_GetUpgradePlaceIndexBySID(cid, producerSid, false); queueHasUpgrade := 0; "
            "for j := 0 to gc_obj_MaxOrderCount-1 do if TObj(targetObj).orders[j].itype=gc_obj_order_type_performupgrade then queueHasUpgrade := 1; "
            "found := false; if (upgplaceInd>=0) and (queueHasUpgrade=0) then "
            "for k := 0 to gc_country_upgradeplace_maxcount-1 do if not found then begin "
            "sid := gCountry[cid].upgradeplace[upgplaceInd].upgrade[k]; if sid<>'' then begin "
            "upgid := _country_GetUpgradeIndexByUpgradeID(cid, sid, false); allowed := false; "
            "if upgid>=0 then begin usage := gCountry[cid].upgrade[upgid].itype; "
            "if gPlayer[plInd].upgstate[cid][upgid].done then begin "
            "if (usage=gc_upg_type_effectfood) and (gCountry[cid].upgrade[upgid].value>=140) then foodBoost := true; "
            "if (usage=gc_upg_type_effectwoodperc) and (gCountry[cid].upgrade[upgid].value>=100) then woodBoost := true; "
            "if (usage=gc_upg_type_effectstoneperc) and (gCountry[cid].upgrade[upgid].value>=100) then stoneUpgradeCount := stoneUpgradeCount+1; end; "
            "if (usage=gc_upg_type_effectfood) and (gCountry[cid].upgrade[upgid].value>=140) then allowed := true; "
            "if (usage=gc_upg_type_effectwoodperc) and (gCountry[cid].upgrade[upgid].value>=100) then allowed := true; "
            "if (usage=gc_upg_type_fieldlifeperc) and (Round(gCountry[cid].upgrade[upgid].value)=100) then allowed := true; "
            "if (usage=gc_upg_type_effectstoneperc) and (gCountry[cid].upgrade[upgid].value>=100) then allowed := true; "
            "if allowed and (not gPlayer[plInd].upgstate[cid][upgid].done) and "
            "(not gPlayer[plInd].upgstate[cid][upgid].inprogress) and gPlayer[plInd].upgstate[cid][upgid].enabled and "
            "(_player_CheckAccessControlRequirements(plHnd, cid, sid)=gc_result_checkaccesscontrolreq_ok) and "
            "_unit_CanApplyUpgradeCostBySID(plHnd, cid, sid) then begin workList.Clear; workList.Add(hnd); "
            "if _unit_MakeUpgrade(plHnd, workList, upgid, true, true) then begin found := true; econUpgradesStarted := econUpgradesStarted+1; end; end; end; end; end; end; end; "
            "if stoneUpgradeCount>=2 then primaryRes := gc_resource_type_stone "
            "else if woodBoost then primaryRes := gc_resource_type_wood else primaryRes := gc_resource_type_none; "

            // Fill and cheaply expand every completed Mine. insidereserved is
            // counted so repeated pulses do not over-order peasants in transit.
            "for i := 0 to goCount-1 do begin hnd := GetGameObjectHandleByIndex(i, plHnd); targetObj := _unit_GetTObj(hnd); "
            "if (targetObj<>nil) and TObj(targetObj).bbuilt and "
            "(gObjProp[TObj(targetObj).cid][TObj(targetObj).id].usage=gc_obj_usage_mine) then begin "
            "capacity := gObjProp[TObj(targetObj).cid][TObj(targetObj).id].peasantabsorber+TObj(targetObj).individual.addpeasantabsorber; "
            "if (%ld<>0) and (capacity<=5) then begin cid := TObj(targetObj).cid; producerSid := gObjProp[cid][TObj(targetObj).id].sid; "
            "upgplaceInd := _country_GetUpgradePlaceIndexBySID(cid, producerSid, false); queueHasUpgrade := 0; "
            "for j := 0 to gc_obj_MaxOrderCount-1 do if TObj(targetObj).orders[j].itype=gc_obj_order_type_performupgrade then queueHasUpgrade := 1; "
            "found := false; if (upgplaceInd>=0) and (queueHasUpgrade=0) then "
            "for k := 0 to gc_country_upgradeplace_maxcount-1 do if not found then begin sid := gCountry[cid].upgradeplace[upgplaceInd].upgrade[k]; "
            "if sid<>'' then begin upgid := _country_GetUpgradeIndexByUpgradeID(cid, sid, false); if (upgid>=0) and "
            "(gCountry[cid].upgrade[upgid].itype=gc_upg_type_single_inside_mine) and "
            "(Round(gCountry[cid].upgrade[upgid].value)=5) and "
            "(_player_CheckAccessControlRequirements(plHnd, cid, sid)=gc_result_checkaccesscontrolreq_ok) and "
            "_unit_CanApplyUpgradeCostBySID(plHnd, cid, sid) then begin workList.Clear; workList.Add(hnd); "
            "if _unit_MakeUpgrade(plHnd, workList, upgid, true, true) then begin found := true; mineUpgradesStarted := mineUpgradesStarted+1; end; end; end; end; end; "
            "insideCount := 0; pInside := _misc_GetObjectArgData(hnd, gc_argunit_inside); "
            "if pInside<>nil then insideCount := TIntegerList(pInside).GetCount; freeSlots := capacity-insideCount-TObj(targetObj).insidereserved; "
            "targetX := GetGameObjectPositionXByHandle(hnd); targetZ := GetGameObjectPositionZByHandle(hnd); "
            "workList.Clear; while (freeSlots>0) and (list.GetCount>0) do begin bestIndex := -1; bestDist := 1.0E30; "
            "for j := 0 to list.GetCount-1 do begin distX := GetGameObjectPositionXByHandle(list.Get(j))-targetX; "
            "distZ := GetGameObjectPositionZByHandle(list.Get(j))-targetZ; currentDist := distX*distX+distZ*distZ; "
            "if currentDist<bestDist then begin bestDist := currentDist; bestIndex := j; end; end; "
            "if bestIndex>=0 then begin workList.Add(list.Get(bestIndex)); list.Delete(bestIndex); "
            "freeSlots := freeSlots-1; mineAssigned := mineAssigned+1; end else freeSlots := 0; end; "
            "if workList.GetCount>0 then _player_OrderUnitsToGoInside(plInd, workList, squads, hnd, true, true); end; end; "

            // Use the geographically nearest available Peasants for every
            // unfinished building, independent of their current resource.
            "for i := 0 to goCount-1 do begin hnd := GetGameObjectHandleByIndex(i, plHnd); targetObj := _unit_GetTObj(hnd); "
            "if (targetObj<>nil) and (not TObj(targetObj).bbuilt) and "
            "gObjProp[TObj(targetObj).cid][TObj(targetObj).id].bbuilding and (list.GetCount>0) then begin "
            "existingBuilders := 0; for j := 0 to goCount-1 do begin otherHnd := GetGameObjectHandleByIndex(j, plHnd); pobj := _unit_GetTObj(otherHnd); "
            "if (pobj<>nil) and (TObj(pobj).orders[0].itype=gc_obj_order_type_build) and "
            "(TObj(pobj).orders[0].info.trg=hnd) then existingBuilders := existingBuilders+1; end; "
            "targetX := GetGameObjectPositionXByHandle(hnd); targetZ := GetGameObjectPositionZByHandle(hnd); "
            "workList.Clear; takeCount := %ld-existingBuilders; while (takeCount>0) and (list.GetCount>0) do begin "
            "bestIndex := -1; bestDist := 1.0E30; for j := 0 to list.GetCount-1 do begin "
            "distX := GetGameObjectPositionXByHandle(list.Get(j))-targetX; distZ := GetGameObjectPositionZByHandle(list.Get(j))-targetZ; "
            "currentDist := distX*distX+distZ*distZ; if currentDist<bestDist then begin bestDist := currentDist; bestIndex := j; end; end; "
            "if bestIndex>=0 then begin workList.Add(list.Get(bestIndex)); list.Delete(bestIndex); takeCount := takeCount-1; "
            "buildAssigned := buildAssigned+1; end else takeCount := 0; end; "
            "if workList.GetCount>0 then _player_OrderUnitsToBuild(workList, hnd, true, false, true); end; end; "

            // Keep at most the requested Food workers. Construction may take
            // them; the closest remaining candidates refill the quota.
            "foodCount := 0; for i := list.GetCount-1 downto 0 do begin pobj := _unit_GetTObj(list.Get(i)); "
            "if (pobj<>nil) and (TObj(pobj).orders[0].itype=gc_obj_order_type_gainres) and "
            "(TObj(pobj).orders[0].info.restype=gc_resource_type_food) and (foodCount<%ld) then begin "
            "foodCount := foodCount+1; list.Delete(i); end; end; "
            "if millHnd<>0 then begin millX := GetGameObjectPositionXByHandle(millHnd); millZ := GetGameObjectPositionZByHandle(millHnd); "
            "workList.Clear; takeCount := %ld-foodCount; while (takeCount>0) and (list.GetCount>0) do begin "
            "bestIndex := -1; bestDist := 1.0E30; for j := 0 to list.GetCount-1 do begin "
            "distX := GetGameObjectPositionXByHandle(list.Get(j))-millX; distZ := GetGameObjectPositionZByHandle(list.Get(j))-millZ; "
            "currentDist := distX*distX+distZ*distZ; if currentDist<bestDist then begin bestDist := currentDist; bestIndex := j; end; end; "
            "if bestIndex>=0 then begin workList.Add(list.Get(bestIndex)); list.Delete(bestIndex); takeCount := takeCount-1; "
            "foodAssigned := foodAssigned+1; end else takeCount := 0; end; "
            "if workList.GetCount>0 then _player_OrderUnitsListToGainRes(workList, millX, millZ, gc_resource_type_food, true); end; "

            // Infinite field planting starts only after the mandatory Mill
            // Food upgrade, so research can never sit behind an infinite queue.
            "if (millHnd<>0) and foodBoost then begin targetObj := _unit_GetTObj(millHnd); cid := TObj(targetObj).cid; fieldId := _unit_ConvertObjSIDToID(cid, 'field'); "
            "fieldQueued := 0; for j := 0 to gc_obj_MaxOrderCount-1 do if (TObj(targetObj).orders[j].itype=gc_obj_order_type_produce) and "
            "(TObj(targetObj).orders[j].info.produceid=fieldId) then fieldQueued := 1; "
            "if (fieldId>0) and (fieldQueued=0) then begin workList.Clear; workList.Add(millHnd); "
            "_unit_ProduceUnit(plHnd, workList, cid, fieldId, gc_obj_order_produce_infinite, true, true, true); end; end; "

            "if anchorHnd<>0 then begin anchorX := GetGameObjectPositionXByHandle(anchorHnd); anchorZ := GetGameObjectPositionZByHandle(anchorHnd); "
            "woodX := anchorX; woodZ := anchorZ; stoneX := anchorX; stoneZ := anchorZ; woodBestDist := 1.0E30; stoneBestDist := 1.0E30; "
            "resList.Clear; _misc_MakeListEnvironmentInRadius(anchorX, anchorZ, 120, true, false, true, true, false, resList); "
            "for i := 0 to resList.GetCount-1 do begin pres := _res_GetTRes(resList.Get(i)); if pres<>nil then begin "
            "targetX := GetGameObjectPositionXByHandle(resList.Get(i)); targetZ := GetGameObjectPositionZByHandle(resList.Get(i)); "
            "distX := targetX-anchorX; distZ := targetZ-anchorZ; currentDist := distX*distX+distZ*distZ; "
            "if (TRes(pres).itype=gc_resource_type_wood) and (currentDist<woodBestDist) then begin woodBestDist := currentDist; woodX := targetX; woodZ := targetZ; end "
            "else if (TRes(pres).itype=gc_resource_type_stone) and (currentDist<stoneBestDist) then begin stoneBestDist := currentDist; stoneX := targetX; stoneZ := targetZ; end; end; end; "
            "if primaryRes=gc_resource_type_wood then begin desiredWood := list.GetCount; desiredStone := 0; end "
            "else if primaryRes=gc_resource_type_stone then begin desiredWood := 0; desiredStone := list.GetCount; end "
            "else begin desiredWood := (list.GetCount*%ld) div 100; desiredStone := list.GetCount-desiredWood; end; "
            "workList.Clear; while (desiredWood>0) and (list.GetCount>0) do begin workList.Add(list.Get(list.GetCount-1)); "
            "list.Delete(list.GetCount-1); desiredWood := desiredWood-1; woodAssigned := woodAssigned+1; end; "
            "if workList.GetCount>0 then _player_OrderUnitsListToGainRes(workList, woodX, woodZ, gc_resource_type_wood, true); "
            "workList.Clear; while (desiredStone>0) and (list.GetCount>0) do begin workList.Add(list.Get(list.GetCount-1)); "
            "list.Delete(list.GetCount-1); desiredStone := desiredStone-1; stoneAssigned := stoneAssigned+1; end; "
            "if workList.GetCount>0 then _player_OrderUnitsListToGainRes(workList, stoneX, stoneZ, gc_resource_type_stone, true); "
            "for i := 0 to goCount-1 do begin hnd := GetGameObjectHandleByIndex(i, plHnd); pobj := _unit_GetTObj(hnd); "
            "if (pobj<>nil) and TObj(pobj).bbuilt and "
            "(gObjProp[TObj(pobj).cid][TObj(pobj).id].usage=gc_obj_usage_center) and gObjProp[TObj(pobj).cid][TObj(pobj).id].bcansetrally then begin "
            "if primaryRes=gc_resource_type_stone then begin if (not TObj(pobj).brally) or (Abs(TObj(pobj).rallyx-stoneX)>1) or "
            "(Abs(TObj(pobj).rallyy-stoneZ)>1) then _unit_SetRallyPoint(hnd, stoneX, stoneZ, true, true); end "
            "else if (not TObj(pobj).brally) or (Abs(TObj(pobj).rallyx-woodX)>1) or "
            "(Abs(TObj(pobj).rallyy-woodZ)>1) then _unit_SetRallyPoint(hnd, woodX, woodZ, true, true); end; end; end; "

            // Claim one safe, visible, unoccupied nearby deposit per pulse.
            "if (%ld<>0) and (anchorHnd<>0) then begin resList.Clear; "
            "_misc_MakeListEnvironmentInRadius(anchorX, anchorZ, %.3f, true, false, false, false, true, resList); "
            "claimHnd := 0; bestClaimDist := 1.0E30; for i := 0 to resList.GetCount-1 do begin pres := _res_GetTRes(resList.Get(i)); "
            "if (pres<>nil) and TRes(pres).brised and ((TRes(pres).itype=gc_resource_type_gold) or "
            "(TRes(pres).itype=gc_resource_type_iron) or (TRes(pres).itype=gc_resource_type_coal)) then begin "
            "targetX := GetGameObjectPositionXByHandle(resList.Get(i)); targetZ := GetGameObjectPositionZByHandle(resList.Get(i)); "
            "allowed := false; if _misc_PosToScanGridIndices(targetX, targetZ, scanGridX, scanGridY) then "
            "allowed := _misc_IsCorrectScanCellOwner(plInd, scanGridX, scanGridY); "
            "threatened := false; if allowed then for otherPl := 0 to gc_MaxPlayerCount-1 do if (otherPl<>plInd) and "
            "gMap.players[otherPl].bexists then begin otherHnd := GetPlayerHandleByIndex(otherPl); "
            "if GetIsEnemyPlayersByHandle(plHnd,otherHnd) then begin otherCount := GetPlayerGameObjectsCountByHandle(otherHnd); "
            "for k := 0 to otherCount-1 do begin hnd := GetGameObjectHandleByIndex(k,otherHnd); "
            "if (not GetFOWEnable()) or (GetFOWLOSData(GetGameObjectPositionXByHandle(hnd),GetGameObjectPositionZByHandle(hnd))>0) then begin "
            "distX := GetGameObjectPositionXByHandle(hnd)-targetX; distZ := GetGameObjectPositionZByHandle(hnd)-targetZ; "
            "if distX*distX+distZ*distZ<1225 then threatened := true; end; end; end; end; "
            "distX := targetX-anchorX; distZ := targetZ-anchorZ; currentDist := distX*distX+distZ*distZ; "
            "if allowed and (not threatened) and (currentDist<bestClaimDist) then begin bestClaimDist := currentDist; claimHnd := resList.Get(i); end; end; "
            "if claimHnd<>0 then begin pres := _res_GetTRes(claimHnd); claimRes := TRes(pres).itype; sid := ''; "
            "case claimRes of gc_resource_type_gold: sid := 'eurgol'; gc_resource_type_iron: sid := 'euriro'; "
            "gc_resource_type_coal: sid := 'eurcoa'; end; targetX := GetGameObjectPositionXByHandle(claimHnd); "
            "targetZ := GetGameObjectPositionZByHandle(claimHnd); list.Clear; "
            "for i := 0 to goCount-1 do begin hnd := GetGameObjectHandleByIndex(i, plHnd); pobj := _unit_GetTObj(hnd); "
            "if (pobj<>nil) and (gObjProp[TObj(pobj).cid][TObj(pobj).id].usage=gc_obj_usage_peasant) and "
            "((TObj(pobj).orders[0].itype=gc_obj_order_type_none) or (TObj(pobj).orders[0].itype=gc_obj_order_type_gainres)) then list.Add(hnd); end; "
            "workList.Clear; takeCount := 25; while (takeCount>0) and (list.GetCount>0) do begin bestIndex := -1; bestDist := 1.0E30; "
            "for j := 0 to list.GetCount-1 do begin distX := GetGameObjectPositionXByHandle(list.Get(j))-targetX; "
            "distZ := GetGameObjectPositionZByHandle(list.Get(j))-targetZ; currentDist := distX*distX+distZ*distZ; "
            "if currentDist<bestDist then begin bestDist := currentDist; bestIndex := j; end; end; if bestIndex>=0 then begin "
            "workList.Add(list.Get(bestIndex)); list.Delete(bestIndex); takeCount := takeCount-1; end else takeCount := 0; end; "
            "if workList.GetCount>0 then begin pobj := _unit_GetTObj(workList.Get(0)); cid := TObj(pobj).cid; "
            "id := _unit_ConvertObjSIDToID(cid, sid); producerSid := 'eurgol'; "
            "if (id>0) and (_player_CheckAccessControlRequirements(plHnd, cid, producerSid)=gc_result_checkaccesscontrolreq_ok) and "
            "_unit_CanApplyCostByID(cid, id, plInd) then claimedMine := _player_ConstructBuildingList(plHnd, cid, sid, targetX, targetZ, workList, true, true); end; end; end; "
            "accepted := mineAssigned+buildAssigned+foodAssigned+woodAssigned+stoneAssigned; resultHnd := mineAssigned; "
            "resType := buildAssigned; resultCode := 0; ok := true; ",
            (long)((command.flags & c3agent::COMMAND_FLAG_AUTO_MINE_UPGRADES) != 0),
            (long)command.target_handle, (long)command.amount, (long)command.amount,
            (long)command.resource_type,
            (long)((command.flags & c3agent::COMMAND_FLAG_AUTO_CLAIM_MINES) != 0),
            command.radius);
        break;
    case c3agent::CMD_BUILD_QUEUE_STEP:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "resultCode := 0; targetObj := _unit_GetTObj(%ld); "
            "if (targetObj<>nil) and (TObj(targetObj).pl=plInd) and (not TObj(targetObj).bbuilt) then begin "
            "resultHnd := %ld; resultCode := 1; ok := true; end else begin sid := '%s'; "
            "if sid='' then ok := true else begin anchorHnd := 0; countryCid := -1; goCount := GetPlayerGameObjectsCountByHandle(plHnd); "
            "for i := 0 to goCount-1 do begin hnd := GetGameObjectHandleByIndex(i, plHnd); pobj := _unit_GetTObj(hnd); "
            "if pobj<>nil then begin usage := gObjProp[TObj(pobj).cid][TObj(pobj).id].usage; "
            "if TObj(pobj).bbuilt and gObjProp[TObj(pobj).cid][TObj(pobj).id].bbuilding and "
            "((usage=gc_obj_usage_center) or (usage=gc_obj_usage_storage) or (usage=gc_obj_usage_mill)) and (anchorHnd=0) then anchorHnd := hnd; "
            "if (usage=gc_obj_usage_peasant) and ((TObj(pobj).orders[0].itype=gc_obj_order_type_none) or "
            "(TObj(pobj).orders[0].itype=gc_obj_order_type_gainres)) then begin list.Add(hnd); if countryCid<0 then countryCid := TObj(pobj).cid; end; end; end; "
            "if (anchorHnd<>0) and (countryCid>=0) and (list.GetCount>0) then begin anchorX := GetGameObjectPositionXByHandle(anchorHnd); "
            "anchorZ := GetGameObjectPositionZByHandle(anchorHnd); workList.Clear; takeCount := 25; "
            "while (takeCount>0) and (list.GetCount>0) do begin bestIndex := -1; bestDist := 1.0E30; "
            "for j := 0 to list.GetCount-1 do begin distX := GetGameObjectPositionXByHandle(list.Get(j))-anchorX; "
            "distZ := GetGameObjectPositionZByHandle(list.Get(j))-anchorZ; currentDist := distX*distX+distZ*distZ; "
            "if currentDist<bestDist then begin bestDist := currentDist; bestIndex := j; end; end; "
            "if bestIndex>=0 then begin workList.Add(list.Get(bestIndex)); list.Delete(bestIndex); takeCount := takeCount-1; end else takeCount := 0; end; "
            "pobj := _unit_GetTObj(workList.Get(0)); cid := TObj(pobj).cid; producerId := TObj(pobj).id; "
            "producerSid := gObjProp[cid][producerId].sid; fixedInd := _country_GetFixedProduceIndexBySID(cid, producerSid, false); "
            "id := _unit_ConvertObjSIDToID(cid, sid); resultCode := 3; if (id>0) and gObjProp[cid][id].bbuilding and "
            "(gObjProp[cid][id].usage<>gc_obj_usage_mine) and (fixedInd>=0) and "
            "(_country_GetFixedProduceBuildIndexBySID(cid, fixedInd, sid)>=0) and "
            "(_player_CheckAccessControlRequirements(plHnd, cid, sid)=gc_result_checkaccesscontrolreq_ok) and "
            "_unit_CanApplyCostByID(cid, id, plInd) then begin found := false; miscPlHnd := GetPlayerHandleByIndex(gc_playerind_misc); "
            "usage := gObjProp[cid][id].usage; ring := 0; while (ring<=20) and (not found) do begin dx := -ring; "
            "while (dx<=ring) and (not found) do begin dz := -ring; while (dz<=ring) and (not found) do begin "
            "if (ring=0) or (Abs(dx)=ring) or (Abs(dz)=ring) then begin candidateX := Floor(anchorX)+0.5+dx; "
            "candidateZ := Floor(anchorZ)+0.5+dz; if IsPositionInMapWorld(candidateX,0,candidateZ) then begin allowed := false; "
            "if _misc_PosToScanGridIndices(candidateX,candidateZ,scanGridX,scanGridY) then "
            "allowed := _misc_IsCorrectScanCellOwner(plInd,scanGridX,scanGridY); if allowed then begin "
            "dummyHnd := _player_CreateConstructionDummyBySID(miscPlHnd,cid,sid,candidateX,candidateZ); canplace := false; "
            "if dummyHnd<>0 then begin canplace := _misc_CanPlaceBuilding(dummyHnd,plInd,usage,candidateX,candidateZ, "
            "gc_path_mincoldist,0.26,0.5,gc_path_minemincoldist,true); GameObjectDestroyByHandle(dummyHnd); end; "
            "if canplace then begin found := true; buildX := candidateX; buildZ := candidateZ; end; end; end; end; "
            "dz := dz+1; end; dx := dx+1; end; ring := ring+1; end; "
            "if found then begin threatened := false; for otherPl := 0 to gc_MaxPlayerCount-1 do if (otherPl<>plInd) and "
            "gMap.players[otherPl].bexists then begin otherHnd := GetPlayerHandleByIndex(otherPl); "
            "if GetIsEnemyPlayersByHandle(plHnd,otherHnd) then begin otherCount := GetPlayerGameObjectsCountByHandle(otherHnd); "
            "for k := 0 to otherCount-1 do begin hnd := GetGameObjectHandleByIndex(k,otherHnd); "
            "if (not GetFOWEnable()) or (GetFOWLOSData(GetGameObjectPositionXByHandle(hnd),GetGameObjectPositionZByHandle(hnd))>0) then begin "
            "distX := GetGameObjectPositionXByHandle(hnd)-buildX; distZ := GetGameObjectPositionZByHandle(hnd)-buildZ; "
            "if distX*distX+distZ*distZ<1225 then threatened := true; end; end; end; end; "
            "if not threatened then begin resultHnd := _player_ConstructBuildingList(plHnd,cid,sid,buildX,buildZ,workList,true,true); "
            "if resultHnd<>0 then resultCode := 2; end; end; end; end; ok := true; end; end; ",
            (long)command.target_handle, (long)command.target_handle, command.sid);
        break;
#endif
    case c3agent::CMD_BUILD_NEAR:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "if list.GetCount>0 then begin pobj := _unit_GetTObj(list.Get(0)); if pobj<>nil then begin "
            "cid := TObj(pobj).cid; producerId := TObj(pobj).id; producerSid := gObjProp[cid][producerId].sid; sid := '%s'; "
            "fixedInd := _country_GetFixedProduceIndexBySID(cid, producerSid, false); id := _unit_ConvertObjSIDToID(cid, sid); "
            "if (id>0) and gObjProp[cid][id].bbuilding and (gObjProp[cid][id].usage<>gc_obj_usage_mine) and "
            "(fixedInd>=0) and (_country_GetFixedProduceBuildIndexBySID(cid, fixedInd, sid)>=0) and "
            "(_player_CheckAccessControlRequirements(plHnd, cid, sid)=gc_result_checkaccesscontrolreq_ok) then begin "
            "resultCode := 1; "
            "centerX := 0; centerZ := 0; for i := list.GetCount-1 downto 0 do begin pobj := _unit_GetTObj(list.Get(i)); "
            "if (pobj=nil) or (TObj(pobj).cid<>cid) or (TObj(pobj).id<>producerId) then list.Delete(i) "
            "else begin centerX := centerX+GetGameObjectPositionXByHandle(list.Get(i)); "
            "centerZ := centerZ+GetGameObjectPositionZByHandle(list.Get(i)); end; end; accepted := list.GetCount; "
            "if accepted>0 then begin centerX := centerX/accepted; centerZ := centerZ/accepted; found := false; "
            "miscPlHnd := GetPlayerHandleByIndex(gc_playerind_misc); usage := gObjProp[cid][id].usage; ring := 0; "
            "while (ring<=%ld) and (not found) do begin dx := -ring; while (dx<=ring) and (not found) do begin "
            "dz := -ring; while (dz<=ring) and (not found) do begin if (ring=0) or (Abs(dx)=ring) or (Abs(dz)=ring) then begin "
            "candidateX := Floor(centerX)+0.5+dx; candidateZ := Floor(centerZ)+0.5+dz; "
            "if IsPositionInMapWorld(candidateX, 0, candidateZ) then begin allowed := true; "
            "if gbool_peacemode then begin allowed := false; if _misc_PosToScanGridIndices(candidateX, candidateZ, scanGridX, scanGridY) "
            "then allowed := _misc_IsCorrectScanCellOwner(plInd, scanGridX, scanGridY); end; if allowed then begin canplace := false; "
            "dummyHnd := _player_CreateConstructionDummyBySID(miscPlHnd, cid, sid, candidateX, candidateZ); "
            "if dummyHnd<>0 then begin canplace := _misc_CanPlaceBuilding(dummyHnd, plInd, usage, candidateX, candidateZ, "
            "gc_path_mincoldist, 0.26, 0.5, gc_path_minemincoldist, true); GameObjectDestroyByHandle(dummyHnd); end; "
            "if canplace then begin found := true; buildX := candidateX; buildZ := candidateZ; end; end; end; end; "
            "dz := dz+1; end; dx := dx+1; end; ring := ring+1; end; "
            "if found then begin threatened := false; for otherPl := 0 to gc_MaxPlayerCount-1 do if (otherPl<>plInd) and "
            "gMap.players[otherPl].bexists then begin otherHnd := GetPlayerHandleByIndex(otherPl); "
            "if GetIsEnemyPlayersByHandle(plHnd, otherHnd) then begin otherCount := GetPlayerGameObjectsCountByHandle(otherHnd); "
            "for k := 0 to otherCount-1 do begin hnd := GetGameObjectHandleByIndex(k, otherHnd); "
            "if (not GetFOWEnable()) or (GetFOWLOSData(GetGameObjectPositionXByHandle(hnd), GetGameObjectPositionZByHandle(hnd))>0) then begin "
            "distX := GetGameObjectPositionXByHandle(hnd)-buildX; distZ := GetGameObjectPositionZByHandle(hnd)-buildZ; "
            "if distX*distX+distZ*distZ<1225 then threatened := true; end; end; end; end; "
            "if threatened then resultCode := 2 else begin resultHnd := _player_ConstructBuildingList(plHnd, cid, sid, buildX, buildZ, list, true, true); "
            "ok := resultHnd<>0; if ok then resultCode := 0; end; end; end; end; end; end; ",
            command.sid, (long)command.radius);
        break;
    case c3agent::CMD_STOP:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "if list.GetCount>0 then begin _player_StopSelectedUnits(plInd, list, squads, true); ok := true; end; ");
        break;
    case c3agent::CMD_TRADE:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "if list.GetCount=1 then begin pobj := _unit_GetTObj(list.Get(0)); "
            "if pobj<>nil then begin cid := TObj(pobj).cid; id := TObj(pobj).id; "
            "if TObj(pobj).bbuilt and gObjProp[cid][id].bmarket then begin "
            "resultHnd := _res_MarketTradeResources(plHnd, %ld, %ld, %ld); "
            "accepted := 1; ok := resultHnd>0; end; end; end; ",
            (long)command.resource_type, (long)command.target_handle,
            (long)command.amount);
        break;
    case c3agent::CMD_SET_RALLY:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "allowed := true; if gbool_peacemode then begin allowed := false; "
            "if _misc_PosToScanGridIndices(%.6f, %.6f, scanGridX, scanGridY) then "
            "allowed := _misc_IsCorrectScanCellOwner(plInd, scanGridX, scanGridY); end; "
            "if not allowed then resultCode := 6 else begin accepted := 0; for i := list.GetCount-1 downto 0 do begin "
            "pobj := _unit_GetTObj(list.Get(i)); if pobj<>nil then begin "
            "cid := TObj(pobj).cid; id := TObj(pobj).id; "
            "if TObj(pobj).bbuilt and gObjProp[cid][id].bcansetrally then begin "
            "_unit_SetRallyPoint(list.Get(i), %.6f, %.6f, true, true); "
            "accepted := accepted+1; end; end; end; ok := accepted>0; end; ",
            command.x, command.z, command.x, command.z);
        break;
    case c3agent::CMD_RESEARCH:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "if list.GetCount>0 then begin pobj := _unit_GetTObj(list.Get(0)); "
            "if pobj<>nil then begin cid := TObj(pobj).cid; producerId := TObj(pobj).id; "
            "producerSid := gObjProp[cid][producerId].sid; sid := '%s'; "
            "upgplaceInd := _country_GetUpgradePlaceIndexBySID(cid, producerSid, false); "
            "upgid := _country_GetUpgradeIndexByUpgradeID(cid, sid, false); allowed := false; "
            "if upgplaceInd>=0 then for i := 0 to gc_country_upgradeplace_maxcount-1 do "
            "if gCountry[cid].upgradeplace[upgplaceInd].upgrade[i]=sid then allowed := true; "
            "if allowed and (upgid>=0) and "
            "(_player_CheckAccessControlRequirements(plHnd, cid, sid)=gc_result_checkaccesscontrolreq_ok) then begin "
            "for i := list.GetCount-1 downto 0 do begin pobj := _unit_GetTObj(list.Get(i)); "
            "if (pobj=nil) or (TObj(pobj).cid<>cid) or (TObj(pobj).id<>producerId) "
            "then list.Delete(i); end; accepted := list.GetCount; "
            "if accepted>0 then ok := _unit_MakeUpgrade(plHnd, list, upgid, true, true); "
            "end; end; end; ", command.sid);
        break;
    default:
        action[0] = 0;
        break;
    }
    script.append(action);
    char footer[1024];
    _snprintf_s(footer, sizeof(footer), _TRUNCATE,
        "end else resultCode := 4; fs := OpenFileWrite('%s'); if ok then "
        "WriteString(fs, 'A|1|'+IntToStr(accepted)+'|'+IntToStr(resultHnd)+'|'+IntToStr(resType)+'|'+IntToStr(resultCode)+'|' +"
        "IntToStr(primaryRes)+'|'+IntToStr(mineUpgradesStarted)+'|'+IntToStr(claimedMine)) "
        "else WriteString(fs, 'A|0|'+IntToStr(accepted)+'|'+IntToStr(resultHnd)+'|'+IntToStr(resType)+'|'+IntToStr(resultCode)+'|' +"
        "IntToStr(primaryRes)+'|'+IntToStr(mineUpgradesStarted)+'|'+IntToStr(claimedMine)); "
        "CloseFile(fs); end;", path.c_str());
    script.append(footer);
    return script;
}

static bool parse_observation(const std::vector<std::string> &records,
                              c3agent::Response *response) {
    bool summary = false;
    for (size_t index = 0; index < records.size(); ++index) {
        std::vector<std::string> f = split_record(records[index]);
        if (f.empty()) continue;
        if (f[0] == "U" && f.size() >= 26 &&
            response->returned_units < c3agent::MAX_RESPONSE_UNITS) {
            c3agent::UnitState &unit =
                response->units[response->returned_units++];
            unit.handle = to_int(f[1]);
            unit.unique_id = to_int(f[2]);
            unit.player_handle = to_int(f[3]);
            unit.player_index = to_int(f[4]);
            unit.country_id = to_int(f[5]);
            unit.object_id = to_int(f[6]);
            unit.usage = to_int(f[7]);
            unit.flags = (uint32_t)to_int(f[8]);
            unit.hp = to_int(f[9]);
            unit.max_hp = to_int(f[10]);
            unit.build_progress = fixed_to_float(f[11]);
            unit.x = fixed_to_float(f[12]);
            unit.y = fixed_to_float(f[13]);
            unit.z = fixed_to_float(f[14]);
            unit.order_type = to_int(f[15]);
            unit.order_target = to_int(f[16]);
            unit.order_resource_type = to_int(f[17]);
            unit.activity = to_int(f[18]);
            unit.inside_count = to_int(f[19]);
            unit.inside_capacity = to_int(f[20]);
            unit.inside_reserved = to_int(f[21]);
            unit.order_x = fixed_to_float(f[22]);
            unit.order_z = fixed_to_float(f[23]);
            strncpy_s(unit.sid, sizeof(unit.sid), f[24].c_str(), _TRUNCATE);
            strncpy_s(unit.state, sizeof(unit.state), f[25].c_str(), _TRUNCATE);
        } else if (f[0] == "R" && f.size() >= 6 &&
                   response->returned_units < c3agent::MAX_RESPONSE_UNITS) {
            c3agent::UnitState &resource =
                response->units[response->returned_units++];
            resource.handle = to_int(f[1]);
            resource.usage = to_int(f[2]);
            resource.flags = c3agent::UNIT_VISIBLE | c3agent::UNIT_RESOURCE;
            resource.x = fixed_to_float(f[3]);
            resource.y = fixed_to_float(f[4]);
            resource.z = fixed_to_float(f[5]);
            static const char *names[] = {
                "food", "wood", "stone", "gold", "iron", "coal"
            };
            if (resource.usage >= 1 && resource.usage <= 6)
                strncpy_s(resource.sid, sizeof(resource.sid),
                          names[resource.usage - 1], _TRUNCATE);
        } else if (f[0] == "O" && f.size() >= 13 &&
                   response->returned_units < c3agent::MAX_RESPONSE_UNITS) {
            c3agent::UnitState &option =
                response->units[response->returned_units++];
            strncpy_s(option.sid, sizeof(option.sid), f[1].c_str(), _TRUNCATE);
            option.object_id = to_int(f[2]);
            option.usage = to_int(f[3]);
            if (to_int(f[4])) option.flags |= c3agent::UNIT_BUILDING;
            option.player_index = to_int(f[5]); // access-result code
            option.hp = to_int(f[6]);           // food
            option.max_hp = to_int(f[7]);       // wood
            option.order_type = to_int(f[8]);   // stone
            option.order_target = to_int(f[9]); // gold
            option.country_id = to_int(f[10]);  // iron
            option.unique_id = to_int(f[11]);   // coal
            option.build_progress = fixed_to_float(f[12]);
        } else if (f[0] == "G" && f.size() >= 18 &&
                   response->returned_units < c3agent::MAX_RESPONSE_UNITS) {
            c3agent::UnitState &upgrade =
                response->units[response->returned_units++];
            strncpy_s(upgrade.sid, sizeof(upgrade.sid),
                      f[1].c_str(), _TRUNCATE);
            upgrade.object_id = to_int(f[2]);
            upgrade.usage = to_int(f[3]);
            upgrade.order_z = (float)to_int(f[4]); // level
            upgrade.player_index = to_int(f[5]);  // access-result code
            upgrade.hp = to_int(f[6]);            // food
            upgrade.max_hp = to_int(f[7]);        // wood
            upgrade.order_type = to_int(f[8]);    // stone
            upgrade.order_target = to_int(f[9]);  // gold
            upgrade.country_id = to_int(f[10]);   // iron
            upgrade.unique_id = to_int(f[11]);    // coal
            upgrade.build_progress = fixed_to_float(f[12]);
            upgrade.order_x = (float)to_int(f[13]); // effect value
            if (to_int(f[14])) upgrade.flags |= c3agent::UPGRADE_DONE;
            if (to_int(f[15])) upgrade.flags |= c3agent::UPGRADE_IN_PROGRESS;
            if (to_int(f[16])) upgrade.flags |= c3agent::UPGRADE_ENABLED;
            strncpy_s(upgrade.state, sizeof(upgrade.state),
                      f[17].c_str(), _TRUNCATE);
        } else if (f[0] == "P" && f.size() >= 9 &&
                   response->player_count < c3agent::MAX_RESPONSE_PLAYERS) {
            c3agent::PlayerState &player =
                response->players[response->player_count++];
            player.player_handle = to_int(f[1]);
            player.player_index = to_int(f[2]);
            player.country_id = to_int(f[3]);
            player.team = to_int(f[4]);
            player.color = to_int(f[5]);
            player.victory_state = to_int(f[6]);
            player.total_objects = to_int(f[7]);
            player.flags = (uint32_t)to_int(f[8]);
        } else if (f[0] == "Q" && f.size() >= 11 &&
                   response->queue_count < c3agent::MAX_RESPONSE_QUEUES) {
            c3agent::QueueState &queue =
                response->queues[response->queue_count++];
            queue.building_handle = to_int(f[1]);
            queue.slot = to_int(f[2]);
            queue.order_type = to_int(f[3]);
            queue.item_country_id = to_int(f[4]);
            queue.item_id = to_int(f[5]);
            queue.amount = to_int(f[6]);
            queue.progress = fixed_to_float(f[7]);
            queue.block_reason = to_int(f[8]);
            queue.queue_count = to_int(f[9]);
            strncpy_s(queue.sid, sizeof(queue.sid), f[10].c_str(), _TRUNCATE);
        } else if (f[0] == "N" && f.size() >= 6 &&
                   response->event_count < c3agent::MAX_RESPONSE_EVENTS) {
            c3agent::EventState &event =
                response->events[response->event_count++];
            event.id = to_int(f[1]);
            event.time = fixed_to_float(f[2]);
            event.flags = (uint32_t)to_int(f[3]);
            strncpy_s(event.argument1, sizeof(event.argument1),
                      f[4].c_str(), _TRUNCATE);
            strncpy_s(event.argument2, sizeof(event.argument2),
                      f[5].c_str(), _TRUNCATE);
        } else if (f[0] == "T" && f.size() >= 6) {
            response->approaching_enemy_units = to_int(f[1]);
            response->approaching_enemy_x = fixed_to_float(f[2]);
            response->approaching_enemy_z = fixed_to_float(f[3]);
            response->approaching_enemy_distance = fixed_to_float(f[4]);
            response->approaching_enemy_direct_attack = to_int(f[5]);
        } else if (f[0] == "H" && f.size() >= 22) {
            response->event_clock = fixed_to_float(f[1]);
            response->famine = to_int(f[2]);
            response->rebellion = to_int(f[3]);
            response->last_attack_time = fixed_to_float(f[4]);
            response->alarm_event = to_int(f[5]);
            response->alarm_x = fixed_to_float(f[6]);
            response->alarm_z = fixed_to_float(f[7]);
            for (int r = 0; r < 6; ++r)
                response->resource_income[r] = to_int(f[8 + r]);
            for (int r = 0; r < 6; ++r)
                response->resource_consumption[r] = to_int(f[14 + r]);
            response->peace_mode = to_int(f[20]);
            response->peace_time_remaining = fixed_to_float(f[21]);
        } else if (f[0] == "M" && f.size() >= 42) {
            response->game_time = fixed_to_float(f[1]);
            response->player_handle = to_int(f[2]);
            response->player_index = to_int(f[3]);
            response->game_mode = to_int(f[4]);
            response->victory_state = to_int(f[5]);
            response->population_used = to_int(f[6]);
            response->population_capacity = to_int(f[7]);
            response->total_peasants = to_int(f[8]);
            response->idle_peasants = to_int(f[9]);
            response->gathering_peasants = to_int(f[10]);
            response->building_peasants = to_int(f[11]);
            for (int r = 0; r < 6; ++r)
                response->peasant_jobs[r] = to_int(f[12 + r]);
            response->owned_units = to_int(f[18]);
            response->owned_buildings = to_int(f[19]);
            response->visible_enemy_units = to_int(f[20]);
            response->visible_enemy_buildings = to_int(f[21]);
            response->owned_functional_buildings = to_int(f[22]);
            response->owned_houses = to_int(f[23]);
            response->owned_walls = to_int(f[24]);
            response->owned_gates = to_int(f[25]);
            response->owned_fields = to_int(f[26]);
            response->visible_enemy_functional_buildings = to_int(f[27]);
            response->visible_enemy_houses = to_int(f[28]);
            response->visible_enemy_walls = to_int(f[29]);
            response->visible_enemy_gates = to_int(f[30]);
            response->visible_enemy_fields = to_int(f[31]);
            response->owned_mines = to_int(f[32]);
            response->mine_workers = to_int(f[33]);
            response->mine_capacity = to_int(f[34]);
            for (int r = 0; r < 6; ++r)
                response->resources[r] = to_int(f[35 + r]);
            response->total_units =
                (uint32_t)(response->owned_units + response->owned_buildings);
            summary = true;
        } else if (f[0] == "S" && f.size() >= 11) {
            response->game_time = fixed_to_float(f[1]);
            response->player_handle = to_int(f[2]);
            response->player_index = to_int(f[3]);
            for (int r = 0; r < 6; ++r) response->resources[r] = to_int(f[4 + r]);
            response->total_units = (uint32_t)to_int(f[10]);
            summary = true;
        } else if (f[0] == "E") {
            return false;
        }
    }
    if (summary)
        response->snapshot_generation =
            (uint64_t)(response->game_time * 1000.0f + 0.5f);
    return summary;
}

static void collect_snapshot_units(const std::vector<std::string> &records,
                                   char marker,
                                   std::vector<c3agent::UnitState> *units) {
    units->clear();
    for (size_t i = 0; i < records.size(); ++i) {
        if (records[i].size() < 2 || records[i][0] != marker ||
            records[i][1] != '|') continue;
        c3agent::Response item = {};
        std::vector<std::string> one(1, records[i]);
        parse_observation(one, &item);
        if (item.returned_units == 1) units->push_back(item.units[0]);
    }
}

static bool fill_snapshot_page(const ObservationCache &cache,
                               const c3agent::Command &command,
                               c3agent::Response *response) {
    if (!cache.valid || cache.player_handle != response->player_handle ||
        command.offset > cache.units.size()) return false;
    uint32_t limit = command.limit;
    if (!limit || limit > c3agent::MAX_RESPONSE_UNITS)
        limit = c3agent::MAX_RESPONSE_UNITS;
    size_t remaining = cache.units.size() - command.offset;
    uint32_t returned = remaining < limit ? (uint32_t)remaining : limit;
    if (returned)
        memcpy(response->units, cache.units.data() + command.offset,
               returned * sizeof(c3agent::UnitState));
    response->offset = command.offset;
    response->returned_units = returned;
    response->total_units = (uint32_t)cache.units.size();
    response->snapshot_generation = cache.generation;
    response->game_time = (float)cache.generation / 1000.0f;
    memcpy(response->resources, cache.resources, sizeof(cache.resources));
    response->error_code = c3agent::C3A_OK;
    strcpy_s(response->message, "Immutable observation snapshot page returned");
    return true;
}

static bool parse_action(const std::vector<std::string> &records,
                         c3agent::Response *response) {
    if (records.empty()) return false;
    std::vector<std::string> f = split_record(records.back());
    if (f.size() < 4 || f[0] != "A") return false;
    response->accepted_handles = (uint32_t)to_int(f[2]);
    response->result_handle = to_int(f[3]);
    if (f.size() >= 5) response->result_resource_type = to_int(f[4]);
    if (f.size() >= 6) response->result_code = to_int(f[5]);
    return to_int(f[1]) != 0;
}

static std::string build_start_skirmish_script(
        const c3agent::Command &command, const char *result_path) {
    char source[8192];
    std::string path = pascal_path(result_path);
    _snprintf_s(source, sizeof(source), _TRUNCATE,
        "var fs, i : Integer; var playerSid, enemySid : String; begin "
        "fs := OpenFileWrite('%s'); "
        "if gInterface.gamemode<>gc_gamemode_mainmenu then begin "
        "WriteString(fs, 'A|0|0|0|0|0|not_in_main_menu'); CloseFile(fs); end "
        "else begin "
        "_map_ResetMapSettings(gMap, True, False, True, False, False, False); "
        "for i := 0 to gc_MaxPlayerCount-1 do gMap.players[i].color := i; "
        "gMap.players[0].bexists := True; gMap.players[0].bhuman := True; "
        "gMap.players[0].bai := False; gMap.players[0].bclosed := False; "
        "gMap.players[0].cid := %ld; _country_GetSIDByID(%ld, playerSid); "
        "gMap.players[0].csid := playerSid; gMap.players[0].team := 1; "
        "gMap.players[1].bexists := True; gMap.players[1].bhuman := False; "
        "gMap.players[1].bai := True; gMap.players[1].bclosed := False; "
        "gMap.players[1].aidifficulty := %ld; gMap.players[1].cid := %ld; "
        "_country_GetSIDByID(%ld, enemySid); gMap.players[1].csid := enemySid; "
        "gMap.players[1].team := 2; gMap.players[1].color := 1; "
        "gMap.settings.gen.mapsize := %lu; gMap.settings.gen.season := 0; "
        "gMap.settings.gen.relieftype := 3; gMap.settings.gen.resourcestart := 2; "
        "gMap.settings.gen.resourcemines := 1; gMap.settings.additional.teams := 1; "
        "gMap.settings.additional.peacetime := %lu; "
        "gMap.bbattle := False; gMap.brating := False; "
        "WriteString(fs, 'A|1|1|0|0|0|skirmish_requested'); CloseFile(fs); "
        "GUIExecuteState('DoNewGame'); end; end;",
        path.c_str(),
        (long)command.resource_type, (long)command.resource_type,
        (long)command.amount,
        (long)command.target_handle, (long)command.target_handle,
        (unsigned long)command.scope, (unsigned long)command.flags);
    return std::string(source);
}

static std::string build_pause_script(const c3agent::Command &command,
                                      const char *result_path) {
    char source[1024];
    std::string path = pascal_path(result_path);
    _snprintf_s(source, sizeof(source), _TRUNCATE,
        "var fs : Integer; begin SetProgressingPauseMode(%s); "
        "fs := OpenFileWrite('%s'); "
        "WriteString(fs, 'A|1|1|0|0|0|pause_state_applied'); "
        "CloseFile(fs); end;",
        command.amount ? "True" : "False", path.c_str());
    return std::string(source);
}

static void execute_eval_command(const c3agent::Command &command,
                                 c3agent::Response *response) {
    const bool bootstrap = command.type == c3agent::CMD_START_SKIRMISH;
    if (!bootstrap && (response->project_mode != 2 ||
        response->player_handle == 0 || response->player_index < 0)) {
        fail_response(response, c3agent::C3A_ERR_NOT_IN_MATCH,
                      "Open a live single-player/skirmish match");
        response->controller_state = c3agent::STATE_NOT_IN_MATCH;
        return;
    }
    if (is_network_game_guarded()) {
        fail_response(response, c3agent::C3A_ERR_BAD_COMMAND,
                      "c3agent controls single-player matches only");
        return;
    }
    if (command.type == c3agent::CMD_OBSERVE && command.offset > 0) {
        if (!g_unit_snapshot.valid || g_unit_snapshot.scope != command.scope ||
            !fill_snapshot_page(g_unit_snapshot, command, response)) {
            fail_response(response, c3agent::C3A_ERR_BAD_COMMAND,
                          "Unit snapshot expired; restart observation at offset 0");
        }
        return;
    }
    if (command.type == c3agent::CMD_OBSERVE_RESOURCES && command.offset > 0) {
        bool same_query = g_resource_snapshot.valid &&
            g_resource_snapshot.x == command.x &&
            g_resource_snapshot.z == command.z &&
            g_resource_snapshot.radius == command.radius;
        if (!same_query ||
            !fill_snapshot_page(g_resource_snapshot, command, response)) {
            fail_response(response, c3agent::C3A_ERR_BAD_COMMAND,
                          "Resource snapshot expired; restart observation at offset 0");
        }
        return;
    }
    char result_path[MAX_PATH];
    if (!make_result_path(command.request_id, result_path,
                          sizeof(result_path))) {
        fail_response(response, c3agent::C3A_ERR_INTERNAL,
                      "Could not create a temporary result path");
        return;
    }
    std::string script;
    if (command.type == c3agent::CMD_START_SKIRMISH)
        script = build_start_skirmish_script(command, result_path);
    else if (command.type == c3agent::CMD_SET_PAUSE)
        script = build_pause_script(command, result_path);
    else if (command.type == c3agent::CMD_OBSERVE)
        script = build_observe_script(command, result_path);
    else if (command.type == c3agent::CMD_OBSERVE_RESOURCES)
        script = build_resource_script(command, result_path);
    else if (command.type == c3agent::CMD_GET_OPTIONS)
        script = build_options_script(command, result_path);
    else if (command.type == c3agent::CMD_GET_UPGRADES)
        script = build_upgrades_script(command, result_path);
    else if (command.type == c3agent::CMD_GET_MACRO_STATUS)
        script = build_macro_script(result_path);
    else if (command.type == c3agent::CMD_GET_EVENTS)
        script = build_events_script(result_path);
    else if (command.type == c3agent::CMD_GET_QUEUES)
        script = build_queues_script(command, result_path);
    else
        script = build_action_script(command, result_path);
    DWORD seh_code = 0;
    if (!dispatch_script(script, &seh_code)) {
        char message[128];
        if (seh_code) {
            _snprintf_s(message, sizeof(message), _TRUNCATE,
                        "DWS dispatch faulted (0x%08lx)", seh_code);
        } else {
            strcpy_s(message, "DWS command did not compile");
        }
        fail_response(response, c3agent::C3A_ERR_EVAL_COMPILE, message);
        DeleteFileA(result_path);
        c3::log_line("[c3agent] eval dispatch failed: type=%lu seh=0x%08lx script_len=%zu\n",
                     (unsigned long)command.type, seh_code, script.size());
        return;
    }
    std::vector<unsigned char> raw;
    DWORD timeout = (command.type == c3agent::CMD_OBSERVE ||
                     command.type == c3agent::CMD_OBSERVE_RESOURCES ||
                     command.type == c3agent::CMD_GET_OPTIONS ||
                     command.type == c3agent::CMD_GET_UPGRADES ||
                     command.type == c3agent::CMD_GET_MACRO_STATUS ||
                     command.type == c3agent::CMD_GET_EVENTS ||
                     command.type == c3agent::CMD_GET_QUEUES)
                  ? ((command.type == c3agent::CMD_OBSERVE ||
                      command.type == c3agent::CMD_OBSERVE_RESOURCES) ? 5000 : 3000)
                  : 2000;
    if (!read_completed_result(result_path, &raw, timeout)) {
        fail_response(response, c3agent::C3A_ERR_EVAL_TIMEOUT,
                      "The live game command timed out");
        DeleteFileA(result_path);
        return;
    }
    DeleteFileA(result_path);
    std::vector<std::string> records;
    if (!parse_length_strings(raw, &records)) {
        fail_response(response, c3agent::C3A_ERR_RESULT_FORMAT,
                      "Malformed DWS result stream");
        return;
    }
    bool ok = false;
    if (command.type == c3agent::CMD_OBSERVE ||
        command.type == c3agent::CMD_OBSERVE_RESOURCES ||
        command.type == c3agent::CMD_GET_OPTIONS ||
        command.type == c3agent::CMD_GET_UPGRADES ||
        command.type == c3agent::CMD_GET_MACRO_STATUS ||
        command.type == c3agent::CMD_GET_EVENTS ||
        command.type == c3agent::CMD_GET_QUEUES) {
        response->offset = command.offset;
        ok = parse_observation(records, response);
        if (ok && command.type == c3agent::CMD_OBSERVE && command.offset == 0) {
            collect_snapshot_units(records, 'U', &g_unit_snapshot.units);
            if (g_unit_snapshot.units.size() != response->total_units) {
                ok = false;
                g_unit_snapshot.valid = false;
            } else {
                g_unit_snapshot.valid = true;
                g_unit_snapshot.scope = command.scope;
                g_unit_snapshot.player_handle = response->player_handle;
                g_unit_snapshot.generation = response->snapshot_generation;
                memcpy(g_unit_snapshot.resources, response->resources,
                       sizeof(g_unit_snapshot.resources));
                ok = fill_snapshot_page(g_unit_snapshot, command, response);
            }
        } else if (ok && command.type == c3agent::CMD_OBSERVE_RESOURCES &&
                   command.offset == 0) {
            collect_snapshot_units(records, 'R', &g_resource_snapshot.units);
            if (g_resource_snapshot.units.size() != response->total_units) {
                ok = false;
                g_resource_snapshot.valid = false;
            } else {
                g_resource_snapshot.valid = true;
                g_resource_snapshot.player_handle = response->player_handle;
                g_resource_snapshot.generation = response->snapshot_generation;
                memcpy(g_resource_snapshot.resources, response->resources,
                       sizeof(g_resource_snapshot.resources));
                g_resource_snapshot.x = command.x;
                g_resource_snapshot.z = command.z;
                g_resource_snapshot.radius = command.radius;
                ok = fill_snapshot_page(g_resource_snapshot, command, response);
            }
        }
        if (ok) {
            if (command.type != c3agent::CMD_OBSERVE &&
                command.type != c3agent::CMD_OBSERVE_RESOURCES)
                strcpy_s(response->message, "Live observation captured");
        }
    } else {
        ok = parse_action(records, response);
        if (ok) {
            strcpy_s(response->message, bootstrap
                ? "Single-player skirmish launch requested through the game state machine"
                : command.type == c3agent::CMD_SET_PAUSE
                ? (command.amount ? "Live simulation paused" : "Live simulation resumed")
                : "Command accepted by the running simulation");
        }
    }
    if (!ok) {
        fail_response(response, c3agent::C3A_ERR_BAD_COMMAND,
                      (command.type == c3agent::CMD_OBSERVE ||
                       command.type == c3agent::CMD_OBSERVE_RESOURCES ||
                       command.type == c3agent::CMD_GET_OPTIONS ||
                       command.type == c3agent::CMD_GET_UPGRADES ||
                       command.type == c3agent::CMD_GET_MACRO_STATUS ||
                       command.type == c3agent::CMD_GET_EVENTS ||
                       command.type == c3agent::CMD_GET_QUEUES)
                          ? "Could not capture the requested live state"
                          : "The game rejected the command or its handles");
    }
}

static void handle_command(const c3agent::Command &command,
                           c3agent::Response *response) {
    init_response(command, response);
    if (!InterlockedCompareExchange(&g_supported_build, 0, 0)) {
        fail_response(response, c3agent::C3A_ERR_UNSUPPORTED_BUILD,
                      "Unsupported cossacks.exe build");
        response->controller_state = c3agent::STATE_ERROR;
        return;
    }
    char validation[160] = {};
    if (!validate_command(command, validation, sizeof(validation))) {
        fail_response(response, c3agent::C3A_ERR_BAD_COMMAND, validation);
        return;
    }
    if (command.type == c3agent::CMD_GET_STATUS ||
        command.type == c3agent::CMD_GET_SIMULATION) {
        if (response->project_mode == 2 && response->player_handle != 0) {
            if (!is_network_game_guarded()) {
                response->controller_state = c3agent::STATE_READY;
                response->error_code = c3agent::C3A_OK;
                strcpy_s(response->message, "Connected to a live single-player match");
            } else {
                response->controller_state = c3agent::STATE_NOT_IN_MATCH;
                response->error_code = c3agent::C3A_ERR_BAD_COMMAND;
                strcpy_s(response->message, "Network matches are intentionally not controllable");
            }
        } else {
            response->controller_state = c3agent::STATE_NOT_IN_MATCH;
            response->error_code = c3agent::C3A_ERR_NOT_IN_MATCH;
            strcpy_s(response->message,
                     "Controller is ready; open a live match");
        }
        return;
    }
    if (command.type == c3agent::CMD_SET_SIMULATION) {
        if (command.flags & c3agent::SIMULATION_DISABLE) {
            disable_simulation_control("client request");
            read_basic_state(response);
            response->controller_state = c3agent::STATE_READY;
            response->error_code = c3agent::C3A_OK;
            response->accepted_handles = 1;
            strcpy_s(response->message,
                     "Simulation control disabled and engine speed restored");
            return;
        }
        char control_error[160] = {};
        if (!enable_simulation_control(
                command.x,
                (command.flags & c3agent::SIMULATION_BACKGROUND_PROGRESS) != 0,
                control_error, sizeof(control_error))) {
            fail_response(response, c3agent::C3A_ERR_BAD_COMMAND, control_error);
            return;
        }
        read_basic_state(response);
        response->controller_state = c3agent::STATE_READY;
        response->error_code = c3agent::C3A_OK;
        response->accepted_handles = 1;
        strcpy_s(response->message, "Simulation control applied");
        return;
    }
    if (command.type == c3agent::CMD_START_SKIRMISH) {
        execute_eval_command(command, response);
        return;
    }
    execute_eval_command(command, response);
}

static bool create_pipe() {
    char name[128];
    c3agent::make_pipe_name(GetCurrentProcessId(), name, sizeof(name));
    g_pipe = CreateNamedPipeA(
        name, PIPE_ACCESS_DUPLEX,
        PIPE_TYPE_MESSAGE | PIPE_READMODE_MESSAGE | PIPE_NOWAIT,
        1, sizeof(c3agent::Response), sizeof(c3agent::Command),
        0, nullptr);
    return g_pipe != INVALID_HANDLE_VALUE;
}

static void service_pipe(bool *connected) {
    if (g_pipe == INVALID_HANDLE_VALUE) return;
    if (!*connected) {
        BOOL ok = ConnectNamedPipe(g_pipe, nullptr);
        DWORD error = GetLastError();
        if (ok || error == ERROR_PIPE_CONNECTED) *connected = true;
        else if (error != ERROR_PIPE_LISTENING && error != ERROR_NO_DATA) {
            DisconnectNamedPipe(g_pipe);
        }
        return;
    }
    for (;;) {
        DWORD available = 0;
        if (!PeekNamedPipe(g_pipe, nullptr, 0, nullptr, &available, nullptr)) {
            DisconnectNamedPipe(g_pipe);
            *connected = false;
            disable_simulation_control("client disconnected");
            return;
        }
        if (available < sizeof(c3agent::Command)) return;
        c3agent::Command command = {};
        DWORD got = 0;
        if (!ReadFile(g_pipe, &command, sizeof(command), &got, nullptr) ||
            got != sizeof(command)) {
            DisconnectNamedPipe(g_pipe);
            *connected = false;
            disable_simulation_control("client disconnected while reading");
            return;
        }
        c3agent::Response response;
        handle_command(command, &response);
        DWORD sent = 0;
        if (!WriteFile(g_pipe, &response, sizeof(response), &sent, nullptr) ||
            sent != sizeof(response)) {
            DisconnectNamedPipe(g_pipe);
            *connected = false;
            disable_simulation_control("client disconnected while writing");
            return;
        }
    }
}

static unsigned __stdcall worker_main(void*) {
    bool connected = false;
    if (!create_pipe()) {
        InterlockedExchange(&g_state, c3agent::STATE_ERROR);
        InterlockedExchange(&g_error, c3agent::C3A_ERR_INTERNAL);
        set_message("Could not create c3agent IPC pipe");
        return 0;
    }
    if (!c3::verify_game_version()) {
        InterlockedExchange(&g_supported_build, 0);
        InterlockedExchange(&g_state, c3agent::STATE_ERROR);
        InterlockedExchange(&g_error, c3agent::C3A_ERR_UNSUPPORTED_BUILD);
        set_message("Unsupported cossacks.exe build");
    }
    while (WaitForSingleObject(g_stop_event, 10) == WAIT_TIMEOUT) {
        service_pipe(&connected);
        maintain_simulation_control();
        if (InterlockedCompareExchange(&g_state, 0, 0) ==
            c3agent::STATE_STARTING && engine_root_is_initialized()) {
            InterlockedExchange(&g_state, c3agent::STATE_READY);
            InterlockedExchange(&g_error, c3agent::C3A_OK);
            set_message("c3agent controller is ready");
            c3::log_line("[c3agent] engine initialized, live bridge ready\n");
        }
    }
    disable_simulation_control("controller shutdown");
    if (g_pipe != INVALID_HANDLE_VALUE) {
        DisconnectNamedPipe(g_pipe);
        CloseHandle(g_pipe);
        g_pipe = INVALID_HANDLE_VALUE;
    }
    return 0;
}

static void setup_log(HMODULE self) {
    char path[MAX_PATH];
    if (!GetModuleFileNameA(self, path, sizeof(path))) return;
    char *slash = strrchr(path, '\\');
    if (slash) {
        slash[1] = 0;
        strcat_s(path, sizeof(path), "c3agent.log");
        c3::set_log_path(path);
    }
    c3::log_attach_banner("agent_controller.dll");
}

} // namespace

BOOL APIENTRY DllMain(HMODULE module, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) {
        g_self = module;
        DisableThreadLibraryCalls(module);
        setup_log(module);
        g_stop_event = CreateEventA(nullptr, TRUE, FALSE, nullptr);
        unsigned thread_id = 0;
        g_worker = (HANDLE)_beginthreadex(nullptr, 0, worker_main, nullptr,
                                          0, &thread_id);
        if (!g_stop_event || !g_worker) return FALSE;
    } else if (reason == DLL_PROCESS_DETACH) {
        if (g_stop_event) SetEvent(g_stop_event);
    }
    return TRUE;
}
