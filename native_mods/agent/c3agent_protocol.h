#pragma once

#include <stdint.h>
#include <stdio.h>

// Fixed-size local IPC between c3agent.exe and agent_controller.dll.
// The public-facing side of c3agent.exe speaks MCP JSON-RPC; the injected
// controller deliberately receives only allow-listed, validated operations.
namespace c3agent {

static const uint32_t PROTOCOL_MAGIC = 0x33474143u; // "CAG3"
static const uint32_t PROTOCOL_VERSION = 1;
static const uint32_t MAX_COMMAND_HANDLES = 256;
static const uint32_t MAX_RESPONSE_UNITS = 192;

enum CommandType : uint32_t {
    CMD_GET_STATUS = 1,
    CMD_OBSERVE = 2,
    CMD_MOVE = 3,
    CMD_ATTACK = 4,
    CMD_ATTACK_MOVE = 5,
    CMD_GATHER = 6,
    CMD_PRODUCE = 7,
    CMD_BUILD = 8,
    CMD_STOP = 9,
    CMD_OBSERVE_RESOURCES = 10,
    CMD_GET_OPTIONS = 11,
};

enum ObserveScope : uint32_t {
    SCOPE_OWN = 0,
    SCOPE_VISIBLE_ENEMIES = 1,
    SCOPE_OWN_AND_VISIBLE_ENEMIES = 2,
};

enum ControllerState : uint32_t {
    STATE_STARTING = 0,
    STATE_READY = 1,
    STATE_NOT_IN_MATCH = 2,
    STATE_ERROR = 3,
};

enum ErrorCode : uint32_t {
    C3A_OK = 0,
    C3A_ERR_UNSUPPORTED_BUILD = 1,
    C3A_ERR_NOT_IN_MATCH = 2,
    C3A_ERR_BAD_COMMAND = 3,
    C3A_ERR_EVAL_COMPILE = 4,
    C3A_ERR_EVAL_TIMEOUT = 5,
    C3A_ERR_RESULT_FORMAT = 6,
    C3A_ERR_INTERNAL = 7,
};

enum UnitFlags : uint32_t {
    UNIT_VISIBLE = 1u << 0,
    UNIT_PLAYABLE = 1u << 1,
    UNIT_BUILDING = 1u << 2,
    UNIT_BUILT = 1u << 3,
    UNIT_ENEMY = 1u << 4,
    UNIT_RESOURCE = 1u << 5,
};

#pragma pack(push, 1)
struct Command {
    uint32_t magic;
    uint32_t version;
    uint32_t size;
    uint32_t type;
    uint32_t request_id;
    uint32_t flags;
    uint32_t scope;
    uint32_t offset;
    uint32_t limit;
    uint32_t handle_count;
    int32_t handles[MAX_COMMAND_HANDLES];
    int32_t target_handle;
    int32_t amount;
    int32_t resource_type;
    float x;
    float z;
    float radius;
    char sid[64];
};

struct UnitState {
    int32_t handle;
    int32_t unique_id;
    int32_t player_handle;
    int32_t player_index;
    int32_t country_id;
    int32_t object_id;
    int32_t usage;
    uint32_t flags;
    int32_t hp;
    int32_t max_hp;
    float build_progress;
    float x;
    float y;
    float z;
    int32_t order_type;
    int32_t order_target;
    float order_x;
    float order_z;
    char sid[48];
    char state[48];
};

struct Response {
    uint32_t magic;
    uint32_t version;
    uint32_t size;
    uint32_t request_id;
    uint32_t process_id;
    uint32_t controller_state;
    uint32_t error_code;
    int32_t project_mode;
    float game_time;
    int32_t player_handle;
    int32_t player_index;
    int32_t resources[6]; // food, wood, stone, gold, iron, coal
    uint32_t total_units;
    uint32_t returned_units;
    uint32_t offset;
    uint32_t accepted_handles;
    int32_t result_handle;
    UnitState units[MAX_RESPONSE_UNITS];
    char message[256];
};
#pragma pack(pop)

static_assert(sizeof(Command) == 1152, "c3agent Command wire size changed");
static_assert(sizeof(UnitState) == 168, "c3agent UnitState wire size changed");
static_assert(sizeof(Response) == 32600, "c3agent Response wire size changed");

inline void make_pipe_name(uint32_t pid, char *out, uint32_t out_size) {
    if (!out || out_size == 0) return;
#if defined(_MSC_VER)
    _snprintf_s(out, out_size, _TRUNCATE, "\\\\.\\pipe\\c3agent_%lu",
                (unsigned long)pid);
#else
    snprintf(out, out_size, "\\\\.\\pipe\\c3agent_%lu", (unsigned long)pid);
#endif
}

} // namespace c3agent
