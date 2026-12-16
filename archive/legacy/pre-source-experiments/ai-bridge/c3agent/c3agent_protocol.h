#pragma once

#include <stdint.h>
#include <stdio.h>

// Fixed-size local IPC between c3agent.exe and agent_controller.dll.
// The public-facing side of c3agent.exe speaks MCP JSON-RPC; the injected
// controller deliberately receives only allow-listed, validated operations.
namespace c3agent {

static const uint32_t PROTOCOL_MAGIC = 0x33474143u; // "CAG3"
static const uint32_t PROTOCOL_VERSION = 25;
static const uint32_t MAX_COMMAND_HANDLES = 256;
static const uint32_t MAX_RESPONSE_UNITS = 192;
static const uint32_t MAX_RESPONSE_PLAYERS = 8;
static const uint32_t MAX_RESPONSE_QUEUES = 96;
static const uint32_t MAX_RESPONSE_EVENTS = 8;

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
    CMD_TRADE = 12,
    CMD_SET_RALLY = 13,
    CMD_GET_UPGRADES = 14,
    CMD_RESEARCH = 15,
    CMD_GET_MACRO_STATUS = 16,
    CMD_GET_QUEUES = 17,
    CMD_BUILD_MINE = 18,
    CMD_FILL_MINE = 19,
    CMD_BUILD_NEAR = 20,
    CMD_GET_EVENTS = 21,
    CMD_GET_TERRITORY_STATUS = 22,
    CMD_ASSIST_CONSTRUCTION = 23,
    CMD_CANCEL_PRODUCTION = 24,
    CMD_GET_SIMULATION = 25,
    CMD_SET_SIMULATION = 26,
    CMD_START_SKIRMISH = 27,
    CMD_SET_PAUSE = 28,
};

enum SimulationFlags : uint32_t {
    SIMULATION_BACKGROUND_PROGRESS = 1u << 0,
    SIMULATION_DISABLE = 1u << 1,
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
    UPGRADE_DONE = 1u << 6,
    UPGRADE_IN_PROGRESS = 1u << 7,
    UPGRADE_ENABLED = 1u << 8,
    UNIT_STRUCTURE_HOUSE = 1u << 9,
    UNIT_STRUCTURE_WALL = 1u << 10,
    UNIT_STRUCTURE_GATE = 1u << 11,
    UNIT_STRUCTURE_FIELD = 1u << 12,
    UNIT_STRUCTURE_FUNCTIONAL = 1u << 13,
};

enum UnitActivity : int32_t {
    UNIT_ACTIVITY_OTHER = 0,
    UNIT_ACTIVITY_IDLE = 1,
    UNIT_ACTIVITY_GATHER = 2,
    UNIT_ACTIVITY_BUILD = 3,
    UNIT_ACTIVITY_ENTER_MINE = 4,
};

enum PlayerFlags : uint32_t {
    PLAYER_EXISTS = 1u << 0,
    PLAYER_HUMAN = 1u << 1,
    PLAYER_ENEMY = 1u << 2,
    PLAYER_AI = 1u << 3,
};

enum QueueBlockReason : int32_t {
    QUEUE_NOT_BLOCKED = 0,
    QUEUE_BLOCKED_POPULATION = 1,
    QUEUE_BLOCKED_RESOURCES = 2,
    QUEUE_BLOCKED_CAPTURER = 3,
    QUEUE_BLOCKED_ACCESS = 4,
};

enum ActionResultCode : int32_t {
    ACTION_RESULT_NONE = 0,
    ACTION_RESULT_NO_LEGAL_SITE = 1,
    ACTION_RESULT_ENEMY_THREAT = 2,
    ACTION_RESULT_NO_FREE_MINE_SLOTS = 3,
    ACTION_RESULT_INVALID_DEPOSIT_OR_MINE = 4,
    ACTION_RESULT_PEACE_MODE_ACTIVE = 5,
    ACTION_RESULT_PEACE_BORDER_UNSAFE = 6,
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
    int32_t order_resource_type;
    int32_t activity;
    int32_t inside_count;
    int32_t inside_capacity;
    int32_t inside_reserved;
    float order_x;
    float order_z;
    char sid[48];
    char state[48];
};

struct PlayerState {
    int32_t player_handle;
    int32_t player_index;
    int32_t country_id;
    int32_t team;
    int32_t color;
    int32_t victory_state;
    int32_t total_objects;
    uint32_t flags;
};

struct QueueState {
    int32_t building_handle;
    int32_t slot;
    int32_t order_type;
    int32_t item_country_id;
    int32_t item_id;
    int32_t amount;
    float progress;
    int32_t block_reason;
    int32_t queue_count;
    char sid[48];
};

struct EventState {
    int32_t id;
    float time;
    uint32_t flags;
    char argument1[96];
    char argument2[96];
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
    uint64_t snapshot_generation;
    uint32_t accepted_handles;
    int32_t result_handle;
    int32_t result_resource_type;
    int32_t result_code;
    int32_t game_mode;
    int32_t victory_state;
    int32_t population_used;
    int32_t population_capacity;
    int32_t total_peasants;
    int32_t idle_peasants;
    int32_t gathering_peasants;
    int32_t building_peasants;
    int32_t peasant_jobs[6]; // food, wood, stone, gold, iron, coal orders
    int32_t owned_units;
    int32_t owned_buildings;
    int32_t visible_enemy_units;
    int32_t visible_enemy_buildings;
    int32_t owned_functional_buildings;
    int32_t owned_houses;
    int32_t owned_walls;
    int32_t owned_gates;
    int32_t owned_fields;
    int32_t visible_enemy_functional_buildings;
    int32_t visible_enemy_houses;
    int32_t visible_enemy_walls;
    int32_t visible_enemy_gates;
    int32_t visible_enemy_fields;
    int32_t owned_mines;
    int32_t mine_workers;
    int32_t mine_capacity;
    int32_t famine;
    int32_t rebellion;
    int32_t peace_mode;
    float peace_time_remaining;
    float event_clock;
    float last_attack_time;
    int32_t alarm_event;
    float alarm_x;
    float alarm_z;
    int32_t approaching_enemy_units;
    float approaching_enemy_x;
    float approaching_enemy_z;
    float approaching_enemy_distance;
    int32_t approaching_enemy_direct_attack;
    int32_t approaching_enemy_scan_complete;
    uint64_t monotonic_time_ms;
    float engine_speed_multiplier;
    float requested_speed_multiplier;
    float achieved_speed_multiplier;
    int32_t simulation_control_active;
    int32_t background_progress_enabled;
    int32_t window_foreground;
    int32_t progressing_paused;
    int32_t cadencer_active;
    int32_t cadencer_progress_depth;
    int32_t window_minimized;
    int32_t background_progress_stalled;
    uint64_t background_stall_duration_ms;
    int32_t asset_loss_or_capture_active;
    int32_t recent_lost_peasants;
    int32_t recent_lost_buildings;
    int32_t recent_lost_mines;
    int32_t resource_income[6];
    int32_t resource_consumption[6];
    uint32_t player_count;
    PlayerState players[MAX_RESPONSE_PLAYERS];
    uint32_t queue_count;
    QueueState queues[MAX_RESPONSE_QUEUES];
    uint32_t event_count;
    EventState events[MAX_RESPONSE_EVENTS];
    UnitState units[MAX_RESPONSE_UNITS];
    char message[256];
};
#pragma pack(pop)

static_assert(sizeof(Command) == 1152, "c3agent Command wire size changed");
static_assert(sizeof(UnitState) == 188, "c3agent UnitState wire size changed");
static_assert(sizeof(PlayerState) == 32, "c3agent PlayerState wire size changed");
static_assert(sizeof(QueueState) == 84, "c3agent QueueState wire size changed");
static_assert(sizeof(EventState) == 204, "c3agent EventState wire size changed");
static_assert(sizeof(Response) == 46728, "c3agent Response wire size changed");

inline void make_pipe_name(uint32_t pid, char *out, uint32_t out_size) {
    if (!out || out_size == 0) return;
#if defined(_MSC_VER)
    _snprintf_s(out, out_size, _TRUNCATE, "\\\\.\\pipe\\c3agent_v%lu_%lu",
                (unsigned long)PROTOCOL_VERSION, (unsigned long)pid);
#else
    snprintf(out, out_size, "\\\\.\\pipe\\c3agent_v%u_%lu",
             PROTOCOL_VERSION, (unsigned long)pid);
#endif
}

} // namespace c3agent
