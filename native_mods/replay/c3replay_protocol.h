#pragma once

#include <stdint.h>
#include <stdio.h>

// Wire protocol between c3replay.exe and replay_controller.dll.
// Keep this POD-only: both sides are separate 32-bit processes/modules.
namespace c3replay {

static const uint32_t PROTOCOL_MAGIC   = 0x33525043u; // "CPR3"
static const uint32_t PROTOCOL_VERSION = 4;
// The controller can keep an unlimited number of checkpoints. Status carries
// the newest 512 markers, which covers more than 21 hours at the default rate.
static const uint32_t STATUS_CHECKPOINT_CAPACITY = 512;

enum CommandType : uint32_t {
    CMD_GET_STATUS = 1,
    CMD_SET_PAUSED = 2,  // value: 0=play, non-zero=pause
    CMD_TOGGLE_PAUSE = 3,
    CMD_SET_SPEED = 4,   // value: playback multiplier
    CMD_SEEK = 5,        // value: displayed replay seconds
    CMD_SEEK_RELATIVE = 6,
    CMD_CANCEL_SEEK = 7,
    CMD_SET_REPLAY_FILE = 8, // text: current .rep path/name, rewind fallback
    // value: interval in replay seconds; flags: maximum files, 0=unlimited.
    CMD_SET_CHECKPOINT_SETTINGS = 9,
};

enum CommandFlags : uint32_t {
    // For CMD_SEEK/CMD_SEEK_RELATIVE: advance only RecordManager's package
    // clock in chunks. Very fast, but unit movement is not simulation-exact.
    SEEK_FLAG_FAST_PACKAGES = 1u << 0,
    // CMD_SEEK/CMD_SEEK_RELATIVE exact-mode multiplier is stored as an
    // integer in bits 8..15. Zero keeps the backwards-compatible 20x default.
    SEEK_SPEED_SHIFT = 8,
    SEEK_SPEED_MASK = 0xffu << SEEK_SPEED_SHIFT,
};

enum ControllerState : uint32_t {
    STATE_STARTING = 0,
    STATE_WAITING_FOR_REPLAY = 1,
    STATE_READY = 2,
    STATE_SEEKING_FORWARD = 3,
    STATE_RELOADING = 4,
    STATE_ERROR = 5,
};

enum ErrorCode : uint32_t {
    C3R_ERR_NONE = 0,
    C3R_ERR_UNSUPPORTED_BUILD = 1,
    C3R_ERR_HOOK_INSTALL = 2,
    C3R_ERR_NOT_IN_REPLAY = 3,
    C3R_ERR_REPLAY_PATH = 4,
    C3R_ERR_RELOAD_FAILED = 5,
    C3R_ERR_BAD_COMMAND = 6,
};

#pragma pack(push, 1)
struct Command {
    uint32_t magic;
    uint32_t version;
    uint32_t size;
    uint32_t type;
    uint32_t request_id;
    uint32_t flags;
    double   value;
    char     text[520];
};

struct Status {
    uint32_t magic;
    uint32_t version;
    uint32_t size;
    uint32_t request_id;
    uint32_t process_id;
    uint32_t controller_state;
    uint32_t error_code;
    int32_t  replay_mode;
    int32_t  package_cursor;
    int32_t  package_count;
    uint32_t paused;
    uint32_t seek_can_go_back;
    double   current_seconds;
    double   total_seconds;
    double   speed_multiplier;
    uint32_t checkpoint_count;
    uint32_t checkpoint_total_count;
    uint32_t checkpoint_interval_seconds;
    uint32_t checkpoint_limit;
    double   checkpoint_seconds[STATUS_CHECKPOINT_CAPACITY];
    char     replay_path[520];
    char     message[256];
};
#pragma pack(pop)

static_assert(sizeof(Command) == 552, "c3replay Command wire size changed");
static_assert(sizeof(Status) == 4960, "c3replay Status wire size changed");

inline void make_pipe_name(uint32_t pid, char *out, uint32_t out_size) {
    if (!out || out_size == 0) return;
#if defined(_MSC_VER)
    _snprintf_s(out, out_size, _TRUNCATE, "\\\\.\\pipe\\c3replay_%lu",
                (unsigned long)pid);
#else
    snprintf(out, out_size, "\\\\.\\pipe\\c3replay_%lu", (unsigned long)pid);
#endif
}

} // namespace c3replay
