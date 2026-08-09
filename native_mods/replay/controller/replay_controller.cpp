#include <windows.h>
#include <process.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <math.h>
#include <float.h>
#include <vector>

#include "../c3replay_protocol.h"
#include "../../shared/c3_addrs.h"
#include "../../shared/c3_eval.h"
#include "../../shared/c3_hook.h"
#include "../../shared/c3_log.h"

#pragma comment(lib, "user32.lib")

namespace {

static const uintptr_t REPLAY_CONSUMER = 0x00732078;
static const uintptr_t USER_PROFILE_LOAD_REPLAY = 0x006c7ba8;
static const uintptr_t INTERNAL_SAVE_MAP = 0x0071228c;
// Backing storage used by GetDMScriptRoot. Reading it is side-effect free;
// calling GetDMScriptRoot while it is null lazily constructs the Delphi root
// and allocates through the default memory manager before FastMM is installed.
static const uintptr_t DMSCRIPT_ROOT_SINGLETON = 0x00905134;
static const unsigned char REPLAY_CONSUMER_PROLOGUE[6] =
    {0x55, 0x8b, 0xec, 0x83, 0xc4, 0xec};
static const unsigned char LOAD_REPLAY_PROLOGUE[5] =
    {0x55, 0x8b, 0xec, 0x6a, 0x00};

static HMODULE g_self = nullptr;
static HANDLE g_worker = nullptr;
static HANDLE g_stop_event = nullptr;
static HANDLE g_pipe = INVALID_HANDLE_VALUE;
static void *g_consumer_trampoline = nullptr;
static void *g_load_replay_trampoline = nullptr;

static volatile LONG g_seek_active = 0;
static volatile LONG g_seek_finished = 0;
static volatile LONG g_pause_after_seek = 1;
static volatile LONG g_reload_dispatch_pending = 0;
static volatile LONG g_reload_dispatch_failed = 0;
static volatile LONG g_checkpoint_save_dispatch_pending = 0;
static volatile LONG g_checkpoint_save_finished = 0;
static volatile LONG g_checkpoint_save_failed = 0;
static volatile LONG g_checkpoint_restore_dispatch_pending = 0;
static volatile LONG g_checkpoint_restore_dispatch_failed = 0;
static volatile LONG g_checkpoint_restore_applied = 0;
static volatile LONG g_soft_paused = 0;
static volatile LONG g_seek_fast_packages = 0;
static double g_seek_target_raw = 0.0;
static const double FAST_SEEK_CHUNK_RAW = 50.0; // 5 displayed seconds per tick
// The engine treats an exact zero speed factor as "unset" and substitutes
// 200.0 (20x). A small positive value effectively freezes replay time while
// all Cadencer listeners and the game's render loop remain alive.
static const float SOFT_PAUSE_ENGINE_FACTOR = 0.0001f;
// Seek must advance the whole simulation, not only RecordManager's package
// clock. 200 is the engine's supported 20x time-speed factor.
static const float SEEK_ENGINE_FACTOR = 200.0f;
static float g_active_seek_engine_factor = SEEK_ENGINE_FACTOR;

static volatile LONG g_controller_state = c3replay::STATE_STARTING;
static volatile LONG g_error_code = c3replay::C3R_ERR_NONE;
static double g_speed_multiplier = 1.0;
static float g_resume_engine_factor = 0.0f;
static float g_seek_restore_engine_factor = 10.0f;
static char g_message[256] = "Controller is starting";
static char g_current_replay_file[520] = {};

// A replay contains only its initial world snapshot. Honest rewind therefore
// needs later full-world snapshots. The game already has a complete OSWMap13
// serializer; c3replay keeps periodic hidden-by-name profile saves and restores
// the nearest one before simulating to the target. By default they are kept for
// the lifetime of this controller without a fixed ring limit.
static const LONG DEFAULT_CHECKPOINT_INTERVAL_SECONDS = 150;
static const LONG MAX_CHECKPOINT_INTERVAL_SECONDS = 3600;
static const LONG MAX_CHECKPOINT_LIMIT = 4096;

struct ReplayCheckpoint {
    bool valid;
    uint32_t id;
    int cursor;
    int count;
    double current_raw;
    double total_raw;
    char file_path[520];
};

struct CheckpointSaveRequest {
    bool active;
    ReplayCheckpoint checkpoint;
};

struct CheckpointRestoreRequest {
    bool active;
    bool pause_after;
    bool fast_packages;
    double seek_speed_multiplier;
    double target_raw;
    double old_current_raw;
    int old_cursor;
    DWORD started_ms;
    ReplayCheckpoint checkpoint;
};

static std::vector<ReplayCheckpoint> g_checkpoints;
static SRWLOCK g_checkpoint_lock = SRWLOCK_INIT;
static CheckpointSaveRequest g_checkpoint_save = {};
static CheckpointRestoreRequest g_checkpoint_restore = {};
static uint32_t g_next_checkpoint_id = 1;
static volatile LONG g_checkpoint_interval_seconds =
    DEFAULT_CHECKPOINT_INTERVAL_SECONDS;
static volatile LONG g_checkpoint_limit = 0; // zero means unlimited
static double g_next_auto_checkpoint_raw =
    DEFAULT_CHECKPOINT_INTERVAL_SECONDS * 10.0;
static char g_checkpoint_replay_identity[260] = {};

struct ReplaySnapshot {
    bool valid;
    int mode;
    int cursor;
    int count;
    bool paused;
    double current_raw;
    double total_raw;
    void *sub;
    void *record_manager;
    void *cadencer;
    char path[520];
};

static bool finite_nonnegative(double v) {
    return _finite(v) != 0 && v >= 0.0 && v < 1000000000.0;
}

static bool read_snapshot_from_sub(void *sub, ReplaySnapshot *out) {
    if (!sub || !out) return false;
    memset(out, 0, sizeof(*out));
    __try {
        void *rm = *(void**)((char*)sub + 0x6c);
        void *cad = *(void**)((char*)sub + 0x70);
        if (!rm || !cad) return false;

        void *collection = *(void**)((char*)rm + 0xfc);
        int count = collection ? *(int*)((char*)collection + 0x0c) : 0;
        int cursor = *(int*)((char*)rm + 0x100);
        double current = *(double*)((char*)rm + 0x108);
        double total = *(double*)((char*)rm + 0x110);
        int mode = *(unsigned char*)((char*)rm + 0xf1);

        if (count < 0 || count > 10000000 || cursor < 0 || cursor > count + 1)
            return false;
        if (!finite_nonnegative(current) || !finite_nonnegative(total))
            return false;

        out->valid = true;
        out->mode = mode;
        out->cursor = cursor;
        out->count = count;
        out->paused = (*(unsigned char*)((char*)cad + 0x98) != 0);
        out->current_raw = current;
        out->total_raw = total;
        out->sub = sub;
        out->record_manager = rm;
        out->cadencer = cad;

        const char *path = *(const char**)((char*)sub + 0x7c);
        if (path) strncpy_s(out->path, sizeof(out->path), path, _TRUNCATE);
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        memset(out, 0, sizeof(*out));
        return false;
    }
}

static bool read_snapshot(ReplaySnapshot *out) {
    __try {
        // Never invoke the lazy getter from an auto-injected DLL. c3replay can
        // arrive during the first milliseconds of process startup, before the
        // game's FastMM unit has replaced Delphi's default memory manager.
        void *root = *(void**)DMSCRIPT_ROOT_SINGLETON;
        if (!root) return false;
        void *sub = *(void**)((char*)root + 0x4c);
        return read_snapshot_from_sub(sub, out);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        if (out) memset(out, 0, sizeof(*out));
        return false;
    }
}

static bool read_consumer_snapshot(void *record_manager, ReplaySnapshot *out) {
    // FUN_00732078 is a TRecordManager method: its Delphi Self register points
    // at the record manager itself, not at TGameSubManager. Resolve the full
    // snapshot through the singleton, then make sure this is the same instance
    // that is currently executing the replay consumer.
    return read_snapshot(out) && out->record_manager == record_manager;
}

static bool engine_root_is_initialized() {
    __try {
        return *(void**)DMSCRIPT_ROOT_SINGLETON != nullptr;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

static void set_message(const char *text) {
    if (!text) text = "";
    strncpy_s(g_message, sizeof(g_message), text, _TRUNCATE);
}

static bool set_speed_factor_direct(void *sub, float factor) {
    if (!sub || !_finite(factor) || factor <= 0.0f) return false;
    __try {
        // SetTimeSpeedFactor resolves this exact chain, then writes +0x14
        // (FUN_00710228 -> FUN_00872e6c).
        void *ui_holder = *(void**)((char*)sub + 0x58);
        void *ui_root = ui_holder
                      ? *(void**)((char*)ui_holder + 0x34) : nullptr;
        void *environment = ui_root
                          ? *(void**)((char*)ui_root + 0xb8) : nullptr;
        void *time_state = environment
                         ? *(void**)((char*)environment + 0xa4) : nullptr;
        if (!time_state) return false;
        *(float*)((char*)time_state + 0x14) = factor;
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

static bool get_speed_factor_direct(void *sub, float *factor) {
    if (!sub || !factor) return false;
    __try {
        void *ui_holder = *(void**)((char*)sub + 0x58);
        void *ui_root = ui_holder
                      ? *(void**)((char*)ui_holder + 0x34) : nullptr;
        void *environment = ui_root
                          ? *(void**)((char*)ui_root + 0xb8) : nullptr;
        void *time_state = environment
                         ? *(void**)((char*)environment + 0xa4) : nullptr;
        if (!time_state) return false;
        float value = *(float*)((char*)time_state + 0x14);
        if (!_finite(value) || value <= 0.0f) return false;
        *factor = value;
        return true;
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        return false;
    }
}

static bool effectively_paused(const ReplaySnapshot &snap) {
    return snap.paused ||
           InterlockedCompareExchange(&g_soft_paused, 0, 0) != 0;
}

static bool request_pause(bool pause) {
    ReplaySnapshot snap;
    if (!read_snapshot(&snap) || snap.mode != 1) return false;

    // Never clear the native pause byte from the pipe thread. On this build a
    // direct native pause/unpause transition can leave the replay consumer in
    // a permanent busy loop. c3replay owns only its soft pause state.
    if (snap.paused) {
        if (pause) {
            InterlockedExchange(&g_soft_paused, 1);
            return true;
        }
        return false;
    }

    if (pause) {
        float current = 0.0f;
        if (get_speed_factor_direct(snap.sub, &current) &&
            current > SOFT_PAUSE_ENGINE_FACTOR * 10.0f)
            g_resume_engine_factor = current;
        if (!set_speed_factor_direct(snap.sub, SOFT_PAUSE_ENGINE_FACTOR))
            return false;
        InterlockedExchange(&g_soft_paused, 1);
        return true;
    }

    float resume = g_resume_engine_factor;
    if (!_finite(resume) || resume <= SOFT_PAUSE_ENGINE_FACTOR * 10.0f)
        resume = (float)(g_speed_multiplier * 10.0);
    if (!set_speed_factor_direct(snap.sub, resume)) return false;
    InterlockedExchange(&g_soft_paused, 0);
    return true;
}

static bool is_rep_file(const char *path) {
    if (!path || !*path) return false;
    const char *dot = strrchr(path, '.');
    return dot && _stricmp(dot, ".rep") == 0;
}

static const char *basename_ptr(const char *path);

static double checkpoint_interval_raw() {
    LONG seconds = InterlockedCompareExchange(
        &g_checkpoint_interval_seconds, 0, 0);
    if (seconds < 10) seconds = 10;
    if (seconds > MAX_CHECKPOINT_INTERVAL_SECONDS)
        seconds = MAX_CHECKPOINT_INTERVAL_SECONDS;
    return (double)seconds * 10.0;
}

static double next_checkpoint_grid_after(double current_raw) {
    double interval = checkpoint_interval_raw();
    return (floor(current_raw / interval) + 1.0) * interval;
}

static bool get_checkpoint_root(char *out, size_t out_size, bool create) {
    if (!out || out_size == 0) return false;
    char temp[MAX_PATH];
    DWORD length = GetTempPathA(sizeof(temp), temp);
    if (!length || length >= sizeof(temp)) return false;
    _snprintf_s(out, out_size, _TRUNCATE,
                "%sc3replay-checkpoints", temp);
    if (create && !CreateDirectoryA(out, nullptr) &&
        GetLastError() != ERROR_ALREADY_EXISTS)
        return false;
    return true;
}

static bool get_checkpoint_directory(char *out, size_t out_size,
                                     bool create) {
    char root[MAX_PATH];
    if (!get_checkpoint_root(root, sizeof(root), create)) return false;
    _snprintf_s(out, out_size, _TRUNCATE, "%s\\%lu", root,
                (unsigned long)GetCurrentProcessId());
    if (create && !CreateDirectoryA(out, nullptr) &&
        GetLastError() != ERROR_ALREADY_EXISTS)
        return false;
    return true;
}

static void delete_checkpoint_files() {
    char directory[MAX_PATH];
    if (!get_checkpoint_directory(directory, sizeof(directory), false)) return;
    char pattern[MAX_PATH];
    _snprintf_s(pattern, sizeof(pattern), _TRUNCATE,
                "%s\\checkpoint_*.map", directory);
    WIN32_FIND_DATAA found = {};
    HANDLE search = FindFirstFileA(pattern, &found);
    if (search == INVALID_HANDLE_VALUE) {
        RemoveDirectoryA(directory);
        return;
    }
    do {
        if ((found.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0) continue;
        char path[MAX_PATH];
        _snprintf_s(path, sizeof(path), _TRUNCATE,
                    "%s\\%s", directory, found.cFileName);
        DeleteFileA(path);
    } while (FindNextFileA(search, &found));
    FindClose(search);
    RemoveDirectoryA(directory);
}

static void normalize_replay_identity(const char *path,
                                      char *out, size_t out_size) {
    if (!out || out_size == 0) return;
    const char *base = basename_ptr(path);
    strncpy_s(out, out_size, base ? base : "", _TRUNCATE);
    char *dot = strrchr(out, '.');
    if (dot && _stricmp(dot, ".rep") == 0) *dot = 0;
}

static void reset_checkpoints_for_replay(const char *path) {
    char identity[260];
    normalize_replay_identity(path, identity, sizeof(identity));
    if (!identity[0]) return;

    AcquireSRWLockExclusive(&g_checkpoint_lock);
    if (g_checkpoint_replay_identity[0] &&
        _stricmp(g_checkpoint_replay_identity, identity) == 0) {
        ReleaseSRWLockExclusive(&g_checkpoint_lock);
        return;
    }

    g_checkpoints.clear();
    g_next_checkpoint_id = 1;
    strncpy_s(g_checkpoint_replay_identity,
              sizeof(g_checkpoint_replay_identity), identity, _TRUNCATE);
    ReleaseSRWLockExclusive(&g_checkpoint_lock);

    memset(&g_checkpoint_save, 0, sizeof(g_checkpoint_save));
    memset(&g_checkpoint_restore, 0, sizeof(g_checkpoint_restore));
    g_next_auto_checkpoint_raw = checkpoint_interval_raw();
    InterlockedExchange(&g_checkpoint_save_dispatch_pending, 0);
    InterlockedExchange(&g_checkpoint_save_finished, 0);
    InterlockedExchange(&g_checkpoint_save_failed, 0);
    InterlockedExchange(&g_checkpoint_restore_dispatch_pending, 0);
    InterlockedExchange(&g_checkpoint_restore_dispatch_failed, 0);
    InterlockedExchange(&g_checkpoint_restore_applied, 0);
    delete_checkpoint_files();
    c3::log_line("[c3replay] checkpoints reset for replay: %s\n", identity);
}

static void remember_replay_file(const char *path) {
    if (!is_rep_file(path)) return;
    reset_checkpoints_for_replay(path);
    strncpy_s(g_current_replay_file, sizeof(g_current_replay_file),
              path, _TRUNCATE);
    c3::log_line("[c3replay] captured replay file: %s\n", path);
}

static void remember_replay_argument(const char *name) {
    if (!name) return;
    __try {
        int length = *(const int*)(name - 4);
        if (length <= 0 || length >= (int)sizeof(g_current_replay_file)) return;
        char path[520];
        memcpy(path, name, length);
        path[length] = 0;
        reset_checkpoints_for_replay(path);
        memcpy(g_current_replay_file, name, length);
        g_current_replay_file[length] = 0;
        c3::log_line("[c3replay] captured UserProfileLoadReplay argument: %s\n",
                     g_current_replay_file);
    } __except (EXCEPTION_EXECUTE_HANDLER) {}
}

static void capture_pending_replay_file() {
    ReplaySnapshot snap;
    if (!read_snapshot(&snap) || !snap.sub) return;
    __try {
        const char *pending = *(const char**)((char*)snap.sub + 0xec);
        if (pending && is_rep_file(pending) &&
            _stricmp(pending, g_current_replay_file) != 0)
            remember_replay_file(pending);
    } __except (EXCEPTION_EXECUTE_HANDLER) {}
}

static void dispatch_pending_reload_on_main_thread();
static void call_internal_save_map(void *game_sub, const char *delphi_path) {
    __asm {
        mov eax, game_sub
        mov edx, delphi_path
        mov ecx, INTERNAL_SAVE_MAP
        call ecx
    }
}

static void dispatch_pending_checkpoint_save_on_main_thread() {
    if (InterlockedExchange(&g_checkpoint_save_dispatch_pending, 0) == 0)
        return;

    const char *delphi_name =
        c3::make_delphi_string(g_checkpoint_save.checkpoint.file_path);
    if (!delphi_name) {
        InterlockedExchange(&g_checkpoint_save_failed, 1);
        return;
    }

    ReplaySnapshot snap;
    if (!read_snapshot(&snap) || snap.mode != 1) {
        free((char*)delphi_name - sizeof(c3::AnsiStringHeader));
        InterlockedExchange(&g_checkpoint_save_failed, 1);
        return;
    }
    __try {
        // FUN_0071228c is the game's complete OSWMap13 writer. It uses the
        // Delphi register convention (Self in EAX, path in EDX), so invoke it
        // through the tiny assembly bridge above instead of a C calling type.
        call_internal_save_map(snap.sub, delphi_name);
        c3::log_line("[c3replay] checkpoint save dispatched: %s at %.3f cursor=%d/%d\n",
                     g_checkpoint_save.checkpoint.file_path,
                     g_checkpoint_save.checkpoint.current_raw / 10.0,
                     g_checkpoint_save.checkpoint.cursor,
                     g_checkpoint_save.checkpoint.count);
        InterlockedExchange(&g_checkpoint_save_finished, 1);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        c3::log_line("[c3replay] checkpoint save faulted: 0x%08lx\n",
                     GetExceptionCode());
        InterlockedExchange(&g_checkpoint_save_failed, 1);
    }
    free((char*)delphi_name - sizeof(c3::AnsiStringHeader));
}

static void dispatch_pending_checkpoint_restore_on_main_thread() {
    if (InterlockedExchange(&g_checkpoint_restore_dispatch_pending, 0) == 0)
        return;

    const char *delphi_name =
        c3::make_delphi_string(g_checkpoint_restore.checkpoint.file_path);
    if (!delphi_name) {
        InterlockedExchange(&g_checkpoint_restore_dispatch_failed, 1);
        return;
    }

    ReplaySnapshot snap;
    if (!read_snapshot(&snap) || snap.mode != 1) {
        free((char*)delphi_name - sizeof(c3::AnsiStringHeader));
        InterlockedExchange(&g_checkpoint_restore_dispatch_failed, 1);
        return;
    }
    __try {
        // UserProfileLoadMap only resolves names inside the profile. The main
        // progress loop ultimately consumes these two TGameSubManager fields,
        // and accepts an absolute OSWMap13 path. A constant Delphi string is
        // safe here: the loader clears it without taking ownership.
        if (*(unsigned char*)((char*)snap.sub + 0xea) != 0) {
            InterlockedExchange(&g_checkpoint_restore_dispatch_failed, 1);
        } else {
            *(const char**)((char*)snap.sub + 0xec) = delphi_name;
            *(unsigned char*)((char*)snap.sub + 0xea) = 1;
            // Ownership intentionally transfers to the load request. With a
            // refcount of -1 Delphi won't free it; leaking a few path strings
            // avoids a use-after-free while the next main-loop tick loads it.
            delphi_name = nullptr;
        }
        c3::log_line("[c3replay] checkpoint restore dispatched: %s at %.3f\n",
                     g_checkpoint_restore.checkpoint.file_path,
                     g_checkpoint_restore.checkpoint.current_raw / 10.0);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        c3::log_line("[c3replay] checkpoint restore dispatch faulted: 0x%08lx\n",
                     GetExceptionCode());
        InterlockedExchange(&g_checkpoint_restore_dispatch_failed, 1);
    }
    if (delphi_name)
        free((char*)delphi_name - sizeof(c3::AnsiStringHeader));
}

static void apply_checkpoint_restore_before_consume(void *self) {
    if (!g_checkpoint_restore.active ||
        InterlockedCompareExchange(&g_checkpoint_restore_applied, 0, 0) != 0)
        return;

    ReplaySnapshot snap;
    if (!read_consumer_snapshot(self, &snap) || snap.mode != 1) return;
    const ReplayCheckpoint &cp = g_checkpoint_restore.checkpoint;
    bool reset_seen = snap.count == cp.count &&
                     (snap.cursor < g_checkpoint_restore.old_cursor ||
                      snap.current_raw + 1.0 <
                          g_checkpoint_restore.old_current_raw);
    if (!reset_seen) return;

    __try {
        // OSWMap13 serializes the replay packages and its clock but not the
        // package cursor. Replay-mode loading intentionally resets the clock
        // to zero and uses the stored clock as its new total. Put back the
        // exact checkpoint metadata before the first package can be consumed.
        *(int*)((char*)snap.record_manager + 0x100) = cp.cursor;
        *(double*)((char*)snap.record_manager + 0x108) = cp.current_raw;
        *(double*)((char*)snap.record_manager + 0x110) = cp.total_raw;
        *(unsigned char*)((char*)snap.record_manager + 0xf1) = 1;
        c3::log_line("[c3replay] checkpoint metadata restored before consume: current=%.3f cursor=%d/%d total=%.3f\n",
                     cp.current_raw / 10.0, cp.cursor, cp.count,
                     cp.total_raw / 10.0);
        InterlockedExchange(&g_checkpoint_restore_applied, 1);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        c3::log_line("[c3replay] checkpoint metadata restore faulted: 0x%08lx\n",
                     GetExceptionCode());
        InterlockedExchange(&g_checkpoint_restore_dispatch_failed, 1);
    }
}

static void hook_pre(void *self) {
    // UserProfileLoadReplay touches Delphi managed strings and must execute on
    // the game's own progress thread, never in the IPC worker.
    dispatch_pending_reload_on_main_thread();
    dispatch_pending_checkpoint_save_on_main_thread();
    dispatch_pending_checkpoint_restore_on_main_thread();
    apply_checkpoint_restore_before_consume(self);
    if (InterlockedCompareExchange(&g_seek_active, 0, 0) == 0 ||
        InterlockedCompareExchange(&g_seek_fast_packages, 0, 0) == 0)
        return;

    ReplaySnapshot snap;
    if (!read_consumer_snapshot(self, &snap) || snap.mode != 1) return;

    double target = g_seek_target_raw;
    if (!finite_nonnegative(target)) return;
    if (snap.total_raw > 0.0 && target > snap.total_raw) target = snap.total_raw;
    double next = snap.current_raw + FAST_SEEK_CHUNK_RAW;
    if (next > target || snap.current_raw > target) next = target;
    __try {
        *(double*)((char*)snap.record_manager + 0x108) = next;
    } __except (EXCEPTION_EXECUTE_HANDLER) {}
}

static void hook_post(void *self) {
    if (InterlockedCompareExchange(&g_seek_active, 0, 0) == 0) return;

    ReplaySnapshot snap;
    if (!read_consumer_snapshot(self, &snap) || snap.mode != 1) return;
    if (snap.current_raw + 0.001 < g_seek_target_raw) return;

    if (InterlockedExchange(&g_seek_active, 0) != 0) {
        // Do not change the speed from inside RecordManager.Progress. Other
        // listeners in this same Cadencer tick still need the accelerated dt.
        // The worker restores speed/pause after this complete tick returns.
        c3::log_line("[c3replay] forward seek complete: current=%.3f target=%.3f cursor=%d/%d\n",
                     snap.current_raw / 10.0, g_seek_target_raw / 10.0,
                     snap.cursor, snap.count);
        InterlockedExchange(&g_seek_finished, 1);
    }
}

__declspec(naked) static void replay_consumer_hook() {
    __asm {
        // Original Delphi method receives Self in EAX.
        push eax
        pushfd
        pushad
        push eax
        call hook_pre
        add esp, 4
        popad
        popfd
        pop eax

        // Keep Self for the post callback, then run the original function.
        push eax
        call dword ptr [g_consumer_trampoline]
        pop ecx

        pushfd
        pushad
        push ecx
        call hook_post
        add esp, 4
        popad
        popfd
        ret
    }
}

__declspec(naked) static void load_replay_hook() {
    __asm {
        // At entry: [esp] return address, [esp+4] Delphi AnsiString argument.
        pushfd
        pushad
        push dword ptr [esp + 40]
        call remember_replay_argument
        add esp, 4
        popad
        popfd
        jmp dword ptr [g_load_replay_trampoline]
    }
}

static bool install_replay_hook() {
    __try {
        if (memcmp((const void*)REPLAY_CONSUMER,
                   REPLAY_CONSUMER_PROLOGUE,
                   sizeof(REPLAY_CONSUMER_PROLOGUE)) != 0) {
            InterlockedExchange(&g_error_code, c3replay::C3R_ERR_UNSUPPORTED_BUILD);
            InterlockedExchange(&g_controller_state, c3replay::STATE_ERROR);
            set_message("Unsupported cossacks.exe build (replay hook signature differs)");
            c3::log_line("[c3replay] unsupported build: replay consumer signature mismatch\n");
            return false;
        }
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_UNSUPPORTED_BUILD);
        InterlockedExchange(&g_controller_state, c3replay::STATE_ERROR);
        set_message("Could not verify cossacks.exe replay code");
        return false;
    }

    if (!c3::install_jmp_hook((void*)REPLAY_CONSUMER,
                              (void*)replay_consumer_hook,
                              &g_consumer_trampoline, 6)) {
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_HOOK_INSTALL);
        InterlockedExchange(&g_controller_state, c3replay::STATE_ERROR);
        set_message("Failed to install replay consumer hook");
        return false;
    }

    c3::log_line("[c3replay] replay hook installed at 0x%08lx\n",
                 (unsigned long)REPLAY_CONSUMER);

    // Optional-but-important rewind metadata hook. Forward seek remains usable
    // if it cannot be installed; the GUI can still assign the .rep manually.
    __try {
        if (memcmp((const void*)USER_PROFILE_LOAD_REPLAY,
                   LOAD_REPLAY_PROLOGUE, sizeof(LOAD_REPLAY_PROLOGUE)) == 0 &&
            c3::install_jmp_hook((void*)USER_PROFILE_LOAD_REPLAY,
                                 (void*)load_replay_hook,
                                 &g_load_replay_trampoline, 5)) {
            c3::log_line("[c3replay] replay filename hook installed at 0x%08lx\n",
                         (unsigned long)USER_PROFILE_LOAD_REPLAY);
        } else {
            c3::log_line("[c3replay] replay filename hook unavailable; polling fallback only\n");
        }
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        c3::log_line("[c3replay] replay filename hook verification faulted\n");
    }
    return true;
}

static bool begin_forward_seek(double target_raw, bool pause_after,
                               bool fast_packages,
                               double seek_speed_multiplier) {
    ReplaySnapshot snap;
    if (!read_snapshot(&snap) || snap.mode != 1) return false;
    if (snap.total_raw > 0.0 && target_raw > snap.total_raw)
        target_raw = snap.total_raw;
    if (target_raw < snap.current_raw) return false;

    bool already_seeking =
        InterlockedCompareExchange(&g_seek_active, 0, 0) != 0;
    g_seek_target_raw = target_raw;
    InterlockedExchange(&g_pause_after_seek, pause_after ? 1 : 0);
    InterlockedExchange(&g_seek_finished, 0);
    if (!already_seeking) {
        if (!_finite(seek_speed_multiplier) || seek_speed_multiplier < 2.0)
            seek_speed_multiplier = 2.0;
        if (seek_speed_multiplier > 20.0) seek_speed_multiplier = 20.0;
        g_active_seek_engine_factor = (float)(seek_speed_multiplier * 10.0);
        float restore = g_resume_engine_factor;
        if (InterlockedCompareExchange(&g_soft_paused, 0, 0) == 0)
            get_speed_factor_direct(snap.sub, &restore);
        if (!_finite(restore) || restore <= SOFT_PAUSE_ENGINE_FACTOR * 10.0f)
            restore = (float)(g_speed_multiplier * 10.0);
        g_seek_restore_engine_factor = restore;

        if (!request_pause(false) ||
            (!fast_packages &&
             !set_speed_factor_direct(snap.sub,
                                      g_active_seek_engine_factor))) {
            InterlockedExchange(&g_error_code, c3replay::C3R_ERR_BAD_COMMAND);
            InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
            set_message("Could not start deterministic replay seek");
            return false;
        }
        InterlockedExchange(&g_seek_fast_packages, fast_packages ? 1 : 0);
    }
    InterlockedExchange(&g_seek_active, 1);
    InterlockedExchange(&g_controller_state, c3replay::STATE_SEEKING_FORWARD);
    InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NONE);
    set_message(fast_packages ? "Fast package seek" : "Deterministic replay seek");
    c3::log_line("[c3replay] %s forward seek started: current=%.3f target=%.3f seek_speed=%.1fx pause_after=%d restore_factor=%.3f\n",
                 fast_packages ? "package" : "deterministic",
                 snap.current_raw / 10.0, target_raw / 10.0,
                 g_active_seek_engine_factor / 10.0f,
                 pause_after ? 1 : 0, g_seek_restore_engine_factor);
    return true;
}

static const char *basename_ptr(const char *path) {
    if (!path) return nullptr;
    const char *a = strrchr(path, '\\');
    const char *b = strrchr(path, '/');
    const char *p = a;
    if (!p || (b && b > p)) p = b;
    return p ? p + 1 : path;
}

static bool find_checkpoint(double target_raw, ReplayCheckpoint *out) {
    ReplayCheckpoint best = {};
    bool found = false;
    AcquireSRWLockShared(&g_checkpoint_lock);
    for (size_t i = 0; i < g_checkpoints.size(); ++i) {
        const ReplayCheckpoint &cp = g_checkpoints[i];
        if (!cp.valid || cp.current_raw > target_raw + 0.01) continue;
        if (!found || cp.current_raw > best.current_raw) {
            best = cp;
            found = true;
        }
    }
    ReleaseSRWLockShared(&g_checkpoint_lock);
    if (found && out) *out = best;
    return found;
}

static bool build_checkpoint_path(uint32_t id, char *out, size_t out_size) {
    if (!out || out_size == 0) return false;
    char directory[MAX_PATH];
    if (!get_checkpoint_directory(directory, sizeof(directory), true))
        return false;
    _snprintf_s(out, out_size, _TRUNCATE,
                "%s\\checkpoint_%06lu.map", directory,
                (unsigned long)id);
    return true;
}

static bool schedule_checkpoint_save(const ReplaySnapshot &snap) {
    LONG state = InterlockedCompareExchange(&g_controller_state, 0, 0);
    bool exact_seek = state == c3replay::STATE_SEEKING_FORWARD &&
        InterlockedCompareExchange(&g_seek_active, 0, 0) != 0 &&
        InterlockedCompareExchange(&g_seek_fast_packages, 0, 0) == 0;
    if (g_checkpoint_save.active || g_checkpoint_restore.active ||
        (state != c3replay::STATE_READY && !exact_seek) ||
        snap.mode != 1 || snap.paused ||
        snap.current_raw < 1.0 || snap.count <= 0)
        return false;

    ReplayCheckpoint cp = {};
    cp.valid = true;
    AcquireSRWLockExclusive(&g_checkpoint_lock);
    cp.id = g_next_checkpoint_id++;
    if (g_next_checkpoint_id == 0) g_next_checkpoint_id = 1;
    ReleaseSRWLockExclusive(&g_checkpoint_lock);
    cp.cursor = snap.cursor;
    cp.count = snap.count;
    cp.current_raw = snap.current_raw;
    cp.total_raw = snap.total_raw;
    if (!build_checkpoint_path(cp.id, cp.file_path, sizeof(cp.file_path))) {
        c3::log_line("[c3replay] could not create checkpoint temp path\n");
        return false;
    }

    g_checkpoint_save.checkpoint = cp;
    g_checkpoint_save.active = true;
    InterlockedExchange(&g_checkpoint_save_finished, 0);
    InterlockedExchange(&g_checkpoint_save_failed, 0);
    InterlockedExchange(&g_checkpoint_save_dispatch_pending, 1);
    c3::log_line("[c3replay] checkpoint save queued: id=%lu current=%.3f cursor=%d/%d\n",
                 (unsigned long)cp.id, cp.current_raw / 10.0,
                 cp.cursor, cp.count);
    return true;
}

static bool begin_checkpoint_restore(const ReplaySnapshot &snap,
                                     const ReplayCheckpoint &cp,
                                     double target_raw, bool pause_after,
                                     bool fast_packages,
                                     double seek_speed_multiplier) {
    InterlockedExchange(&g_seek_active, 0);
    g_checkpoint_restore.active = true;
    g_checkpoint_restore.pause_after = pause_after;
    g_checkpoint_restore.fast_packages = fast_packages;
    g_checkpoint_restore.seek_speed_multiplier = seek_speed_multiplier;
    g_checkpoint_restore.target_raw = target_raw;
    g_checkpoint_restore.old_current_raw = snap.current_raw;
    g_checkpoint_restore.old_cursor = snap.cursor;
    g_checkpoint_restore.started_ms = GetTickCount();
    g_checkpoint_restore.checkpoint = cp;
    if (!request_pause(false)) {
        g_checkpoint_restore.active = false;
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_RELOAD_FAILED);
        InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
        set_message("Could not resume replay for checkpoint restore");
        return false;
    }
    InterlockedExchange(&g_checkpoint_restore_applied, 0);
    InterlockedExchange(&g_checkpoint_restore_dispatch_failed, 0);
    InterlockedExchange(&g_checkpoint_restore_dispatch_pending, 1);
    InterlockedExchange(&g_controller_state, c3replay::STATE_RELOADING);
    InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NONE);
    set_message("Restoring nearest replay checkpoint");
    c3::log_line("[c3replay] checkpoint rewind started: checkpoint=%.3f current=%.3f target=%.3f id=%lu\n",
                 cp.current_raw / 10.0, snap.current_raw / 10.0,
                 target_raw / 10.0, (unsigned long)cp.id);
    return true;
}

static void dispatch_pending_reload_on_main_thread() {
    if (InterlockedExchange(&g_reload_dispatch_pending, 0) == 0) return;

    const char *base = basename_ptr(g_current_replay_file);
    const char *delphi_name = (base && *base)
                             ? c3::make_delphi_string(base) : nullptr;
    if (!delphi_name) {
        InterlockedExchange(&g_reload_dispatch_failed, 1);
        return;
    }

    typedef void (__stdcall *LoadReplayFn)(const char*);
    LoadReplayFn fn = (LoadReplayFn)(g_load_replay_trampoline
                    ? g_load_replay_trampoline
                    : (void*)USER_PROFILE_LOAD_REPLAY);
    __try {
        fn(delphi_name);
        c3::log_line("[c3replay] main-thread replay reload dispatched: %s\n", base);
    } __except (EXCEPTION_EXECUTE_HANDLER) {
        c3::log_line("[c3replay] main-thread replay reload faulted: 0x%08lx\n",
                     GetExceptionCode());
        InterlockedExchange(&g_reload_dispatch_failed, 1);
    }
    free((char*)delphi_name - sizeof(c3::AnsiStringHeader));
}

struct ReloadRequest {
    bool active;
    bool pause_after;
    bool fast_packages;
    double seek_speed_multiplier;
    bool saw_unloaded;
    double target_raw;
    double old_current_raw;
    int old_cursor;
    DWORD started_ms;
};
static ReloadRequest g_reload = {};

static bool begin_backward_seek(const ReplaySnapshot &snap,
                                double target_raw, bool pause_after,
                                bool fast_packages,
                                double seek_speed_multiplier) {
    ReplayCheckpoint checkpoint;
    if (find_checkpoint(target_raw, &checkpoint)) {
        return begin_checkpoint_restore(snap, checkpoint, target_raw,
                                        pause_after, fast_packages,
                                        seek_speed_multiplier);
    }

    const char *base = basename_ptr(g_current_replay_file);
    if (!base || !*base || !is_rep_file(base)) {
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_REPLAY_PATH);
        InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
        set_message("Assign the current .rep file before seeking backwards");
        return false;
    }

    InterlockedExchange(&g_seek_active, 0);
    g_reload.active = true;
    g_reload.pause_after = pause_after;
    g_reload.fast_packages = fast_packages;
    g_reload.seek_speed_multiplier = seek_speed_multiplier;
    g_reload.saw_unloaded = false;
    g_reload.target_raw = target_raw;
    g_reload.old_current_raw = snap.current_raw;
    g_reload.old_cursor = snap.cursor;
    g_reload.started_ms = GetTickCount();
    if (!request_pause(false)) {
        g_reload.active = false;
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_RELOAD_FAILED);
        InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
        set_message("Could not resume replay for backwards seek");
        return false;
    }
    InterlockedExchange(&g_reload_dispatch_failed, 0);
    InterlockedExchange(&g_reload_dispatch_pending, 1);
    InterlockedExchange(&g_controller_state, c3replay::STATE_RELOADING);
    InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NONE);
    set_message("No earlier checkpoint; reloading replay from the start");
    c3::log_line("[c3replay] fallback backwards seek from replay start: replay=%s current=%.3f target=%.3f pause_after=%d\n",
                 base, snap.current_raw / 10.0, target_raw / 10.0,
                 pause_after ? 1 : 0);
    return true;
}

static void update_reload() {
    if (!g_reload.active) return;
    if (InterlockedExchange(&g_reload_dispatch_failed, 0) != 0) {
        g_reload.active = false;
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_RELOAD_FAILED);
        InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
        set_message("Replay reload request failed on the game thread");
        return;
    }
    DWORD elapsed = GetTickCount() - g_reload.started_ms;
    ReplaySnapshot snap;
    bool ok = read_snapshot(&snap);

    if (elapsed > 20000) {
        g_reload.active = false;
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_RELOAD_FAILED);
        InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
        set_message("Timed out while reloading replay");
        return;
    }

    if (!ok || snap.mode != 1) {
        g_reload.saw_unloaded = true;
        return;
    }
    if (elapsed < 300) return;
    bool reset_seen = g_reload.saw_unloaded ||
                      snap.cursor < g_reload.old_cursor ||
                      snap.current_raw + 1.0 < g_reload.old_current_raw;
    if (!reset_seen) return;

    double target = g_reload.target_raw;
    bool pause_after = g_reload.pause_after;
    bool fast_packages = g_reload.fast_packages;
    double seek_speed_multiplier = g_reload.seek_speed_multiplier;
    g_reload.active = false;
    if (target <= snap.current_raw + 0.01) {
        request_pause(pause_after);
        InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
        set_message("Backwards seek complete");
    } else {
        begin_forward_seek(target, pause_after, fast_packages,
                           seek_speed_multiplier);
    }
}

static void prune_checkpoints_to_limit() {
    LONG limit = InterlockedCompareExchange(&g_checkpoint_limit, 0, 0);
    if (limit <= 0) return;

    std::vector<ReplayCheckpoint> removed;
    AcquireSRWLockExclusive(&g_checkpoint_lock);
    if (g_checkpoints.size() > (size_t)limit) {
        size_t count = g_checkpoints.size() - (size_t)limit;
        removed.assign(g_checkpoints.begin(), g_checkpoints.begin() + count);
        g_checkpoints.erase(g_checkpoints.begin(),
                            g_checkpoints.begin() + count);
    }
    ReleaseSRWLockExclusive(&g_checkpoint_lock);
    for (size_t i = 0; i < removed.size(); ++i)
        DeleteFileA(removed[i].file_path);
}

static void remove_checkpoint(uint32_t id) {
    char path[520] = {};
    AcquireSRWLockExclusive(&g_checkpoint_lock);
    for (std::vector<ReplayCheckpoint>::iterator it = g_checkpoints.begin();
         it != g_checkpoints.end(); ++it) {
        if (it->id != id) continue;
        strncpy_s(path, sizeof(path), it->file_path, _TRUNCATE);
        g_checkpoints.erase(it);
        break;
    }
    ReleaseSRWLockExclusive(&g_checkpoint_lock);
    if (path[0]) DeleteFileA(path);
}

static void update_checkpoint_save() {
    if (!g_checkpoint_save.active) return;
    if (InterlockedExchange(&g_checkpoint_save_failed, 0) != 0) {
        c3::log_line("[c3replay] checkpoint save failed; continuing without id %lu\n",
                     (unsigned long)g_checkpoint_save.checkpoint.id);
        g_checkpoint_save.active = false;
        return;
    }
    if (InterlockedExchange(&g_checkpoint_save_finished, 0) == 0) return;

    ReplayCheckpoint cp = g_checkpoint_save.checkpoint;
    AcquireSRWLockExclusive(&g_checkpoint_lock);
    g_checkpoints.push_back(cp);
    ReleaseSRWLockExclusive(&g_checkpoint_lock);
    prune_checkpoints_to_limit();
    double interval = checkpoint_interval_raw();
    while (g_next_auto_checkpoint_raw <= cp.current_raw + 0.01)
        g_next_auto_checkpoint_raw += interval;
    g_checkpoint_save.active = false;
    c3::log_line("[c3replay] checkpoint ready: id=%lu current=%.3f next_auto=%.3f\n",
                 (unsigned long)cp.id, cp.current_raw / 10.0,
                 g_next_auto_checkpoint_raw / 10.0);
}

static void fail_checkpoint_restore(const char *message) {
    remove_checkpoint(g_checkpoint_restore.checkpoint.id);
    g_checkpoint_restore.active = false;
    InterlockedExchange(&g_checkpoint_restore_dispatch_pending, 0);
    InterlockedExchange(&g_checkpoint_restore_applied, 0);
    InterlockedExchange(&g_error_code, c3replay::C3R_ERR_RELOAD_FAILED);
    InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
    set_message(message);
}

static void update_checkpoint_restore() {
    if (!g_checkpoint_restore.active) return;
    if (InterlockedExchange(&g_checkpoint_restore_dispatch_failed, 0) != 0) {
        fail_checkpoint_restore("Checkpoint restore failed; use seek again for replay fallback");
        return;
    }
    if (GetTickCount() - g_checkpoint_restore.started_ms > 20000) {
        fail_checkpoint_restore("Checkpoint restore timed out; use seek again for replay fallback");
        return;
    }
    if (InterlockedExchange(&g_checkpoint_restore_applied, 0) == 0) return;

    double target = g_checkpoint_restore.target_raw;
    bool pause_after = g_checkpoint_restore.pause_after;
    bool fast_packages = g_checkpoint_restore.fast_packages;
    double seek_speed_multiplier =
        g_checkpoint_restore.seek_speed_multiplier;
    g_checkpoint_restore.active = false;

    ReplaySnapshot snap;
    if (!read_snapshot(&snap) || snap.mode != 1) {
        fail_checkpoint_restore("Checkpoint loaded but replay state is unavailable");
        return;
    }

    // A checkpoint can contain the soft-pause epsilon in the serialized time
    // state. Make sure both seek modes have a live clock after loading it.
    float resume = g_resume_engine_factor;
    if (!_finite(resume) || resume <= SOFT_PAUSE_ENGINE_FACTOR * 10.0f)
        resume = (float)(g_speed_multiplier * 10.0);
    set_speed_factor_direct(snap.sub, resume);
    InterlockedExchange(&g_soft_paused, 0);

    if (target <= snap.current_raw + 0.01) {
        request_pause(pause_after);
        InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NONE);
        set_message("Backwards seek restored from checkpoint");
    } else {
        begin_forward_seek(target, pause_after, fast_packages,
                           seek_speed_multiplier);
    }
}

static void update_auto_checkpoints() {
    if (g_checkpoint_save.active || g_checkpoint_restore.active ||
        g_reload.active)
        return;

    ReplaySnapshot snap;
    if (!read_snapshot(&snap) || snap.mode != 1) return;
    bool seeking = InterlockedCompareExchange(&g_seek_active, 0, 0) != 0;
    bool fast_seeking = seeking &&
        InterlockedCompareExchange(&g_seek_fast_packages, 0, 0) != 0;
    if (fast_seeking) return;
    double interval = checkpoint_interval_raw();
    double next_grid = next_checkpoint_grid_after(snap.current_raw);
    if (next_grid + 0.01 < g_next_auto_checkpoint_raw)
        g_next_auto_checkpoint_raw = next_grid;
    if (snap.current_raw + 0.01 < g_next_auto_checkpoint_raw) return;
    if (snap.total_raw > 0.0 && snap.current_raw + 1.0 >= snap.total_raw) {
        return;
    }

    // Avoid writing the same interval twice after a rewind revisits a point
    // already represented by a checkpoint.
    int current_bucket = (int)floor(snap.current_raw / interval);
    bool already_saved = false;
    AcquireSRWLockShared(&g_checkpoint_lock);
    for (size_t i = 0; i < g_checkpoints.size(); ++i) {
        if (g_checkpoints[i].valid &&
            (int)floor(g_checkpoints[i].current_raw / interval) ==
                current_bucket) {
            already_saved = true;
            break;
        }
    }
    ReleaseSRWLockShared(&g_checkpoint_lock);
    if (already_saved) {
            while (g_next_auto_checkpoint_raw <= snap.current_raw + 0.01)
                g_next_auto_checkpoint_raw += interval;
            return;
    }
    schedule_checkpoint_save(snap);
}

static void update_seek_completion() {
    if (InterlockedExchange(&g_seek_finished, 0) == 0) return;
    bool pause_after = InterlockedCompareExchange(&g_pause_after_seek, 0, 0) != 0;
    ReplaySnapshot snap;
    if (read_snapshot(&snap) && snap.mode == 1) {
        float restore = g_seek_restore_engine_factor;
        if (!_finite(restore) || restore <= SOFT_PAUSE_ENGINE_FACTOR * 10.0f)
            restore = (float)(g_speed_multiplier * 10.0);
        g_resume_engine_factor = restore;
        if (pause_after) {
            if (set_speed_factor_direct(snap.sub, SOFT_PAUSE_ENGINE_FACTOR))
                InterlockedExchange(&g_soft_paused, 1);
        } else {
            if (set_speed_factor_direct(snap.sub, restore))
                InterlockedExchange(&g_soft_paused, 0);
        }
    }
    InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
    InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NONE);
    set_message("Seek complete");
    if (InterlockedCompareExchange(&g_seek_fast_packages, 0, 0) != 0 &&
        read_snapshot(&snap) && snap.mode == 1) {
        // Package seek deliberately creates no checkpoints, including at its
        // destination. Resume the regular grid at the next configured point.
        g_next_auto_checkpoint_raw = next_checkpoint_grid_after(snap.current_raw);
    }
    InterlockedExchange(&g_seek_fast_packages, 0);
}

static void fill_status(c3replay::Status *status, uint32_t request_id) {
    memset(status, 0, sizeof(*status));
    status->magic = c3replay::PROTOCOL_MAGIC;
    status->version = c3replay::PROTOCOL_VERSION;
    status->size = sizeof(*status);
    status->request_id = request_id;
    status->process_id = GetCurrentProcessId();
    status->controller_state =
        (uint32_t)InterlockedCompareExchange(&g_controller_state, 0, 0);
    status->error_code =
        (uint32_t)InterlockedCompareExchange(&g_error_code, 0, 0);
    status->speed_multiplier = g_speed_multiplier;
    status->seek_can_go_back = 0;
    status->checkpoint_interval_seconds = (uint32_t)
        InterlockedCompareExchange(&g_checkpoint_interval_seconds, 0, 0);
    status->checkpoint_limit = (uint32_t)
        InterlockedCompareExchange(&g_checkpoint_limit, 0, 0);
    strncpy_s(status->message, sizeof(status->message), g_message, _TRUNCATE);

    ReplaySnapshot snap;
    if (!read_snapshot(&snap)) {
        status->replay_mode = -1;
        return;
    }
    status->replay_mode = snap.mode;
    status->package_cursor = snap.cursor;
    status->package_count = snap.count;
    status->paused = effectively_paused(snap) ? 1u : 0u;
    status->current_seconds = snap.current_raw / 10.0;
    status->total_seconds = snap.total_raw / 10.0;
    bool has_checkpoint = false;
    AcquireSRWLockShared(&g_checkpoint_lock);
    status->checkpoint_total_count = (uint32_t)g_checkpoints.size();
    size_t first = g_checkpoints.size() > c3replay::STATUS_CHECKPOINT_CAPACITY
                 ? g_checkpoints.size() - c3replay::STATUS_CHECKPOINT_CAPACITY
                 : 0;
    for (size_t i = 0; i < g_checkpoints.size(); ++i) {
        if (!g_checkpoints[i].valid) continue;
        has_checkpoint = true;
        if (i < first) continue;
        double seconds = g_checkpoints[i].current_raw / 10.0;
        uint32_t position = status->checkpoint_count;
        while (position > 0 &&
               status->checkpoint_seconds[position - 1] > seconds) {
            status->checkpoint_seconds[position] =
                status->checkpoint_seconds[position - 1];
            --position;
        }
        status->checkpoint_seconds[position] = seconds;
        ++status->checkpoint_count;
    }
    ReleaseSRWLockShared(&g_checkpoint_lock);
    status->seek_can_go_back =
        (g_current_replay_file[0] || has_checkpoint) ? 1u : 0u;
    strncpy_s(status->replay_path, sizeof(status->replay_path),
              g_current_replay_file, _TRUNCATE);

    LONG state = InterlockedCompareExchange(&g_controller_state, 0, 0);
    if (snap.mode == 1 && state == c3replay::STATE_WAITING_FOR_REPLAY) {
        InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
        status->controller_state = c3replay::STATE_READY;
        set_message("Replay is ready");
        strncpy_s(status->message, sizeof(status->message), g_message, _TRUNCATE);
    } else if (snap.mode != 1 && state == c3replay::STATE_READY) {
        InterlockedExchange(&g_controller_state, c3replay::STATE_WAITING_FOR_REPLAY);
        status->controller_state = c3replay::STATE_WAITING_FOR_REPLAY;
        set_message("Open a replay in Cossacks 3");
        strncpy_s(status->message, sizeof(status->message), g_message, _TRUNCATE);
    }
}

static void handle_command(const c3replay::Command &cmd,
                           c3replay::Status *response) {
    ReplaySnapshot snap;
    bool has_replay = read_snapshot(&snap) && snap.mode == 1;

    if (cmd.type != c3replay::CMD_GET_STATUS &&
        cmd.type != c3replay::CMD_SET_CHECKPOINT_SETTINGS && !has_replay) {
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NOT_IN_REPLAY);
        set_message("No replay is currently loaded");
        fill_status(response, cmd.request_id);
        return;
    }

    switch (cmd.type) {
    case c3replay::CMD_GET_STATUS:
        if (has_replay &&
            InterlockedCompareExchange(&g_controller_state, 0, 0) != c3replay::STATE_ERROR)
            InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NONE);
        break;

    case c3replay::CMD_SET_PAUSED: {
        bool pause = cmd.value != 0.0;
        if (InterlockedCompareExchange(&g_seek_active, 0, 0) ||
            g_reload.active || g_checkpoint_restore.active) {
            InterlockedExchange(&g_pause_after_seek, pause ? 1 : 0);
            g_reload.pause_after = pause;
            g_checkpoint_restore.pause_after = pause;
            set_message(pause ? "Will pause after seek" : "Will play after seek");
        } else {
            if (!request_pause(pause)) {
                InterlockedExchange(&g_error_code, c3replay::C3R_ERR_BAD_COMMAND);
                set_message("Could not change replay pause state");
                break;
            }
            set_message(pause ? "Replay paused" : "Replay playing");
        }
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NONE);
        break;
    }

    case c3replay::CMD_TOGGLE_PAUSE: {
        bool pause = !effectively_paused(snap);
        if (!request_pause(pause)) {
            InterlockedExchange(&g_error_code, c3replay::C3R_ERR_BAD_COMMAND);
            set_message("Could not change replay pause state");
            break;
        }
        set_message(pause ? "Replay paused" : "Replay playing");
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NONE);
        break;
    }

    case c3replay::CMD_SET_SPEED: {
        double v = cmd.value;
        if (!_finite(v) || v < 0.1 || v > 20.0) {
            InterlockedExchange(&g_error_code, c3replay::C3R_ERR_BAD_COMMAND);
            set_message("Playback speed must be between 0.1x and 20x");
            break;
        }
        // Engine factor is ticks per real second: Normal=10. GUI values are
        // conventional multipliers, so 0.5x/1x/2x map to 5/10/20.
        float old_resume = g_resume_engine_factor;
        float old_seek_restore = g_seek_restore_engine_factor;
        float requested = (float)(v * 10.0);
        g_resume_engine_factor = requested;
        bool seeking = InterlockedCompareExchange(&g_seek_active, 0, 0) != 0;
        if (seeking) g_seek_restore_engine_factor = requested;
        float applied = seeking ? g_active_seek_engine_factor
                      : InterlockedCompareExchange(&g_soft_paused, 0, 0)
                      ? SOFT_PAUSE_ENGINE_FACTOR : requested;
        if (set_speed_factor_direct(snap.sub, applied)) {
            g_speed_multiplier = v;
            InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NONE);
            set_message("Playback speed changed");
        } else {
            g_resume_engine_factor = old_resume;
            g_seek_restore_engine_factor = old_seek_restore;
            InterlockedExchange(&g_error_code, c3replay::C3R_ERR_BAD_COMMAND);
            set_message("Could not access the replay speed state");
        }
        break;
    }

    case c3replay::CMD_SEEK:
    case c3replay::CMD_SEEK_RELATIVE: {
        double seconds = cmd.type == c3replay::CMD_SEEK_RELATIVE
                       ? snap.current_raw / 10.0 + cmd.value
                       : cmd.value;
        if (!_finite(seconds)) seconds = 0.0;
        if (seconds < 0.0) seconds = 0.0;
        double target_raw = seconds * 10.0;
        if (snap.total_raw > 0.0 && target_raw > snap.total_raw)
            target_raw = snap.total_raw;
        bool operation_active =
            InterlockedCompareExchange(&g_seek_active, 0, 0) != 0 ||
            g_reload.active || g_checkpoint_restore.active;
        bool pause_after = operation_active
                         ? (InterlockedCompareExchange(&g_pause_after_seek, 0, 0) != 0)
                         : effectively_paused(snap);
        bool fast_packages =
            (cmd.flags & c3replay::SEEK_FLAG_FAST_PACKAGES) != 0;
        uint32_t encoded_speed =
            (cmd.flags & c3replay::SEEK_SPEED_MASK) >>
            c3replay::SEEK_SPEED_SHIFT;
        double seek_speed_multiplier = encoded_speed ? encoded_speed : 20.0;
        if (target_raw + 0.01 < snap.current_raw)
            begin_backward_seek(snap, target_raw, pause_after, fast_packages,
                                seek_speed_multiplier);
        else
            begin_forward_seek(target_raw, pause_after, fast_packages,
                               seek_speed_multiplier);
        break;
    }

    case c3replay::CMD_CANCEL_SEEK:
        InterlockedExchange(&g_seek_active, 0);
        if (InterlockedExchange(&g_seek_fast_packages, 0) != 0) {
            g_next_auto_checkpoint_raw =
                next_checkpoint_grid_after(snap.current_raw);
        }
        InterlockedExchange(&g_reload_dispatch_pending, 0);
        g_reload.active = false;
        InterlockedExchange(&g_checkpoint_restore_dispatch_pending, 0);
        g_checkpoint_restore.active = false;
        InterlockedExchange(&g_checkpoint_restore_applied, 0);
        g_resume_engine_factor = g_seek_restore_engine_factor;
        if (set_speed_factor_direct(snap.sub, SOFT_PAUSE_ENGINE_FACTOR))
            InterlockedExchange(&g_soft_paused, 1);
        InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NONE);
        set_message("Seek cancelled");
        break;

    case c3replay::CMD_SET_REPLAY_FILE: {
        char path[520];
        memcpy(path, cmd.text, sizeof(path));
        path[sizeof(path) - 1] = 0;
        if (!is_rep_file(path)) {
            InterlockedExchange(&g_error_code, c3replay::C3R_ERR_REPLAY_PATH);
            set_message("Select the .rep file that is currently open");
        } else {
            remember_replay_file(path);
            InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NONE);
            InterlockedExchange(&g_controller_state, c3replay::STATE_READY);
            set_message("Replay file assigned; backwards seek is available");
        }
        break;
    }

    case c3replay::CMD_SET_CHECKPOINT_SETTINGS: {
        LONG interval = (LONG)floor(cmd.value + 0.5);
        LONG limit = (LONG)cmd.flags;
        if (!_finite(cmd.value) || interval < 10 ||
            interval > MAX_CHECKPOINT_INTERVAL_SECONDS ||
            limit < 0 || limit > MAX_CHECKPOINT_LIMIT) {
            InterlockedExchange(&g_error_code, c3replay::C3R_ERR_BAD_COMMAND);
            set_message("Checkpoint interval must be 10-3600 seconds; limit 0-4096");
            break;
        }
        InterlockedExchange(&g_checkpoint_interval_seconds, interval);
        InterlockedExchange(&g_checkpoint_limit, limit);
        if (has_replay)
            g_next_auto_checkpoint_raw =
                next_checkpoint_grid_after(snap.current_raw);
        else
            g_next_auto_checkpoint_raw = checkpoint_interval_raw();
        prune_checkpoints_to_limit();
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_NONE);
        set_message(limit == 0
                  ? "Checkpoint settings changed: unlimited files"
                  : "Checkpoint settings changed");
        c3::log_line("[c3replay] checkpoint settings: interval=%ld sec limit=%ld\n",
                     interval, limit);
        break;
    }

    default:
        InterlockedExchange(&g_error_code, c3replay::C3R_ERR_BAD_COMMAND);
        set_message("Unknown IPC command");
        break;
    }

    fill_status(response, cmd.request_id);
}

static bool create_pipe() {
    char pipe_name[128];
    c3replay::make_pipe_name(GetCurrentProcessId(), pipe_name, sizeof(pipe_name));
    g_pipe = CreateNamedPipeA(
        pipe_name,
        PIPE_ACCESS_DUPLEX,
        PIPE_TYPE_MESSAGE | PIPE_READMODE_MESSAGE | PIPE_NOWAIT,
        1,
        sizeof(c3replay::Status) * 4,
        sizeof(c3replay::Command) * 16,
        0,
        nullptr);
    if (g_pipe == INVALID_HANDLE_VALUE) {
        c3::log_line("[c3replay] CreateNamedPipe failed: %lu\n", GetLastError());
        return false;
    }
    c3::log_line("[c3replay] IPC ready: %s\n", pipe_name);
    return true;
}

static void service_pipe(bool *connected) {
    if (g_pipe == INVALID_HANDLE_VALUE) return;
    if (!*connected) {
        BOOL ok = ConnectNamedPipe(g_pipe, nullptr);
        DWORD err = ok ? ERROR_SUCCESS : GetLastError();
        if (ok || err == ERROR_PIPE_CONNECTED) *connected = true;
        else if (err != ERROR_PIPE_LISTENING && err != ERROR_NO_DATA) {
            DisconnectNamedPipe(g_pipe);
        }
        return;
    }

    DWORD available = 0;
    if (!PeekNamedPipe(g_pipe, nullptr, 0, nullptr, &available, nullptr)) {
        DisconnectNamedPipe(g_pipe);
        *connected = false;
        return;
    }
    while (available >= sizeof(c3replay::Command)) {
        c3replay::Command cmd = {};
        DWORD got = 0;
        if (!ReadFile(g_pipe, &cmd, sizeof(cmd), &got, nullptr) ||
            got != sizeof(cmd)) {
            DisconnectNamedPipe(g_pipe);
            *connected = false;
            return;
        }

        c3replay::Status response;
        if (cmd.magic != c3replay::PROTOCOL_MAGIC ||
            cmd.version != c3replay::PROTOCOL_VERSION ||
            cmd.size != sizeof(cmd)) {
            memset(&response, 0, sizeof(response));
            response.magic = c3replay::PROTOCOL_MAGIC;
            response.version = c3replay::PROTOCOL_VERSION;
            response.size = sizeof(response);
            response.request_id = cmd.request_id;
            response.error_code = c3replay::C3R_ERR_BAD_COMMAND;
            strncpy_s(response.message, sizeof(response.message),
                      "IPC protocol mismatch", _TRUNCATE);
        } else {
            handle_command(cmd, &response);
        }

        DWORD sent = 0;
        if (!WriteFile(g_pipe, &response, sizeof(response), &sent, nullptr)) {
            DisconnectNamedPipe(g_pipe);
            *connected = false;
            return;
        }
        if (!PeekNamedPipe(g_pipe, nullptr, 0, nullptr, &available, nullptr)) {
            DisconnectNamedPipe(g_pipe);
            *connected = false;
            return;
        }
    }
}

static unsigned __stdcall worker_main(void*) {
    bool pipe_connected = false;
    bool hooks_installed = false;
    create_pipe();
    InterlockedExchange(&g_controller_state, c3replay::STATE_STARTING);
    set_message("Waiting for Cossacks 3 engine initialization");

    while (WaitForSingleObject(g_stop_event, 10) == WAIT_TIMEOUT) {
        service_pipe(&pipe_connected);
        if (!hooks_installed) {
            if (!engine_root_is_initialized()) continue;
            hooks_installed = true;
            install_replay_hook();
            if (InterlockedCompareExchange(&g_controller_state, 0, 0) !=
                c3replay::STATE_ERROR) {
                InterlockedExchange(&g_controller_state,
                                    c3replay::STATE_WAITING_FOR_REPLAY);
                set_message("Open a replay in Cossacks 3");
            }
            continue;
        }
        capture_pending_replay_file();
        update_reload();
        update_checkpoint_save();
        update_checkpoint_restore();
        update_seek_completion();
        update_auto_checkpoints();
    }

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
        strcat_s(path, sizeof(path), "c3replay.log");
        c3::set_log_path(path);
    }
    c3::log_attach_banner("replay_controller.dll");
}

} // namespace

BOOL APIENTRY DllMain(HMODULE module, DWORD reason, LPVOID) {
    if (reason == DLL_PROCESS_ATTACH) {
        g_self = module;
        DisableThreadLibraryCalls(module);
        setup_log(module);
        g_stop_event = CreateEventA(nullptr, TRUE, FALSE, nullptr);
        unsigned thread_id = 0;
        g_worker = (HANDLE)_beginthreadex(nullptr, 0, worker_main, nullptr, 0, &thread_id);
        if (!g_stop_event || !g_worker) return FALSE;
    } else if (reason == DLL_PROCESS_DETACH) {
        if (g_stop_event) SetEvent(g_stop_event);
        // No blocking wait under loader lock. Normal c3replay operation keeps the
        // controller loaded until cossacks.exe exits, when the OS reclaims it.
    }
    return TRUE;
}
