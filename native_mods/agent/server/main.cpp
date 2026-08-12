#include <windows.h>
#include <climits>
#include <cstdlib>
#include <cstring>
#include <stdio.h>
#include <stdint.h>
#include <math.h>
#include <algorithm>
#include <iostream>
#include <map>
#include <sstream>
#include <string>
#include <vector>

#include "../../gui/injector.h"
#include "agent_client.h"
#include "resource.h"

namespace {

struct Json {
    enum Type { NUL, BOOL, NUMBER, STRING, ARRAY, OBJECT } type = NUL;
    bool boolean = false;
    double number = 0.0;
    std::string string;
    std::vector<Json> array;
    std::map<std::string, Json> object;

    const Json *get(const char *key) const {
        if (type != OBJECT || !key) return nullptr;
        std::map<std::string, Json>::const_iterator it = object.find(key);
        return it == object.end() ? nullptr : &it->second;
    }
};

static void append_utf8(std::string *out, unsigned value) {
    if (value <= 0x7f) out->push_back((char)value);
    else if (value <= 0x7ff) {
        out->push_back((char)(0xc0 | (value >> 6)));
        out->push_back((char)(0x80 | (value & 0x3f)));
    } else if (value <= 0xffff) {
        out->push_back((char)(0xe0 | (value >> 12)));
        out->push_back((char)(0x80 | ((value >> 6) & 0x3f)));
        out->push_back((char)(0x80 | (value & 0x3f)));
    } else {
        out->push_back((char)(0xf0 | (value >> 18)));
        out->push_back((char)(0x80 | ((value >> 12) & 0x3f)));
        out->push_back((char)(0x80 | ((value >> 6) & 0x3f)));
        out->push_back((char)(0x80 | (value & 0x3f)));
    }
}

class JsonParser {
public:
    explicit JsonParser(const std::string &input)
        : input_(input), position_(0) {}

    bool parse(Json *value, std::string *error) {
        // Some Windows shells prepend a UTF-8 BOM to the first piped line.
        // Accept it so offline diagnostics exercise the same stdio endpoint.
        if (input_.size() >= 3 &&
            (unsigned char)input_[0] == 0xef &&
            (unsigned char)input_[1] == 0xbb &&
            (unsigned char)input_[2] == 0xbf) position_ = 3;
        skip_space();
        if (!parse_value(value, error)) return false;
        skip_space();
        if (position_ != input_.size()) {
            *error = "Trailing JSON data";
            return false;
        }
        return true;
    }

private:
    const std::string &input_;
    size_t position_;

    void skip_space() {
        while (position_ < input_.size() &&
               (input_[position_] == ' ' || input_[position_] == '\t' ||
                input_[position_] == '\r' || input_[position_] == '\n'))
            ++position_;
    }

    bool take(const char *literal) {
        size_t length = strlen(literal);
        if (input_.compare(position_, length, literal) != 0) return false;
        position_ += length;
        return true;
    }

    bool parse_value(Json *value, std::string *error) {
        skip_space();
        if (position_ >= input_.size()) {
            *error = "Unexpected end of JSON";
            return false;
        }
        char c = input_[position_];
        if (c == 'n' && take("null")) { value->type = Json::NUL; return true; }
        if (c == 't' && take("true")) { value->type = Json::BOOL; value->boolean = true; return true; }
        if (c == 'f' && take("false")) { value->type = Json::BOOL; value->boolean = false; return true; }
        if (c == '"') { value->type = Json::STRING; return parse_string(&value->string, error); }
        if (c == '[') return parse_array(value, error);
        if (c == '{') return parse_object(value, error);
        if (c == '-' || (c >= '0' && c <= '9')) return parse_number(value, error);
        *error = "Unexpected JSON token";
        return false;
    }

    bool parse_hex4(unsigned *value) {
        if (position_ + 4 > input_.size()) return false;
        unsigned result = 0;
        for (int i = 0; i < 4; ++i) {
            char c = input_[position_++];
            unsigned digit = 0;
            if (c >= '0' && c <= '9') digit = c - '0';
            else if (c >= 'a' && c <= 'f') digit = c - 'a' + 10;
            else if (c >= 'A' && c <= 'F') digit = c - 'A' + 10;
            else return false;
            result = result * 16 + digit;
        }
        *value = result;
        return true;
    }

    bool parse_string(std::string *out, std::string *error) {
        if (input_[position_++] != '"') return false;
        while (position_ < input_.size()) {
            unsigned char c = (unsigned char)input_[position_++];
            if (c == '"') return true;
            if (c < 0x20) { *error = "Control byte in JSON string"; return false; }
            if (c != '\\') { out->push_back((char)c); continue; }
            if (position_ >= input_.size()) { *error = "Bad JSON escape"; return false; }
            char e = input_[position_++];
            switch (e) {
            case '"': out->push_back('"'); break;
            case '\\': out->push_back('\\'); break;
            case '/': out->push_back('/'); break;
            case 'b': out->push_back('\b'); break;
            case 'f': out->push_back('\f'); break;
            case 'n': out->push_back('\n'); break;
            case 'r': out->push_back('\r'); break;
            case 't': out->push_back('\t'); break;
            case 'u': {
                unsigned code = 0;
                if (!parse_hex4(&code)) { *error = "Bad Unicode escape"; return false; }
                if (code >= 0xd800 && code <= 0xdbff &&
                    position_ + 6 <= input_.size() && input_[position_] == '\\' &&
                    input_[position_ + 1] == 'u') {
                    position_ += 2;
                    unsigned low = 0;
                    if (!parse_hex4(&low) || low < 0xdc00 || low > 0xdfff) {
                        *error = "Bad Unicode surrogate pair";
                        return false;
                    }
                    code = 0x10000 + ((code - 0xd800) << 10) + (low - 0xdc00);
                }
                append_utf8(out, code);
                break;
            }
            default: *error = "Unknown JSON escape"; return false;
            }
        }
        *error = "Unterminated JSON string";
        return false;
    }

    bool parse_number(Json *value, std::string *error) {
        const char *start = input_.c_str() + position_;
        char *end = nullptr;
        double number = strtod(start, &end);
        if (!end || end == start) { *error = "Bad JSON number"; return false; }
        if (!_finite(number)) { *error = "JSON number is out of range"; return false; }
        position_ += (size_t)(end - start);
        value->type = Json::NUMBER;
        value->number = number;
        return true;
    }

    bool parse_array(Json *value, std::string *error) {
        value->type = Json::ARRAY;
        ++position_;
        skip_space();
        if (position_ < input_.size() && input_[position_] == ']') { ++position_; return true; }
        for (;;) {
            Json item;
            if (!parse_value(&item, error)) return false;
            value->array.push_back(item);
            skip_space();
            if (position_ >= input_.size()) break;
            char c = input_[position_++];
            if (c == ']') return true;
            if (c != ',') { *error = "Expected comma in JSON array"; return false; }
        }
        *error = "Unterminated JSON array";
        return false;
    }

    bool parse_object(Json *value, std::string *error) {
        value->type = Json::OBJECT;
        ++position_;
        skip_space();
        if (position_ < input_.size() && input_[position_] == '}') { ++position_; return true; }
        for (;;) {
            skip_space();
            std::string key;
            if (position_ >= input_.size() || input_[position_] != '"' ||
                !parse_string(&key, error)) return false;
            skip_space();
            if (position_ >= input_.size() || input_[position_++] != ':') {
                *error = "Expected colon in JSON object";
                return false;
            }
            Json item;
            if (!parse_value(&item, error)) return false;
            value->object[key] = item;
            skip_space();
            if (position_ >= input_.size()) break;
            char c = input_[position_++];
            if (c == '}') return true;
            if (c != ',') { *error = "Expected comma in JSON object"; return false; }
        }
        *error = "Unterminated JSON object";
        return false;
    }
};

static std::string json_quote(const std::string &value) {
    std::ostringstream out;
    out << '"';
    static const char hex[] = "0123456789abcdef";
    for (size_t i = 0; i < value.size(); ++i) {
        unsigned char c = (unsigned char)value[i];
        switch (c) {
        case '"': out << "\\\""; break;
        case '\\': out << "\\\\"; break;
        case '\b': out << "\\b"; break;
        case '\f': out << "\\f"; break;
        case '\n': out << "\\n"; break;
        case '\r': out << "\\r"; break;
        case '\t': out << "\\t"; break;
        default:
            if (c < 0x20) out << "\\u00" << hex[c >> 4] << hex[c & 15];
            else out << (char)c;
            break;
        }
    }
    out << '"';
    return out.str();
}

static std::string json_dump(const Json &value) {
    std::ostringstream out;
    switch (value.type) {
    case Json::NUL: return "null";
    case Json::BOOL: return value.boolean ? "true" : "false";
    case Json::NUMBER:
        if (floor(value.number) == value.number && fabs(value.number) < 9.0e15)
            out << (long long)value.number;
        else out << value.number;
        return out.str();
    case Json::STRING: return json_quote(value.string);
    case Json::ARRAY:
        out << '[';
        for (size_t i = 0; i < value.array.size(); ++i) {
            if (i) out << ',';
            out << json_dump(value.array[i]);
        }
        out << ']';
        return out.str();
    case Json::OBJECT:
        out << '{';
        for (std::map<std::string, Json>::const_iterator it = value.object.begin();
             it != value.object.end(); ++it) {
            if (it != value.object.begin()) out << ',';
            out << json_quote(it->first) << ':' << json_dump(it->second);
        }
        out << '}';
        return out.str();
    }
    return "null";
}

static bool file_matches_blob(const char *path, const unsigned char *data,
                              DWORD size) {
    HANDLE file = CreateFileA(path, GENERIC_READ, FILE_SHARE_READ, nullptr,
                              OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE) return false;
    DWORD high = 0;
    DWORD low = GetFileSize(file, &high);
    bool matches = high == 0 && low == size;
    unsigned char buffer[16384];
    DWORD offset = 0;
    while (matches && offset < size) {
        DWORD wanted = std::min<DWORD>(size - offset, sizeof(buffer));
        DWORD got = 0;
        if (!ReadFile(file, buffer, wanted, &got, nullptr) || got != wanted ||
            memcmp(buffer, data + offset, wanted) != 0) matches = false;
        offset += got;
    }
    CloseHandle(file);
    return matches;
}

class BridgeRuntime {
public:
    bool initialize(std::string *error) {
        HMODULE module = GetModuleHandleA(nullptr);
        HRSRC resource = FindResourceA(module,
            MAKEINTRESOURCEA(IDR_AGENT_CONTROLLER), RT_RCDATA);
        if (!resource) { *error = "Embedded agent controller is missing"; return false; }
        HGLOBAL loaded = LoadResource(module, resource);
        DWORD size = SizeofResource(module, resource);
        const unsigned char *data = loaded
            ? (const unsigned char*)LockResource(loaded) : nullptr;
        if (!data || !size) { *error = "Embedded agent controller is unreadable"; return false; }
        uint32_t hash = 2166136261u;
        for (DWORD i = 0; i < size; ++i) { hash ^= data[i]; hash *= 16777619u; }
        char temp[MAX_PATH];
        DWORD length = GetTempPathA(sizeof(temp), temp);
        if (!length || length >= sizeof(temp)) { *error = "Windows temp folder unavailable"; return false; }
        char directory[MAX_PATH];
        _snprintf_s(directory, sizeof(directory), _TRUNCATE,
                    "%sc3agent-runtime", temp);
        if (!CreateDirectoryA(directory, nullptr) && GetLastError() != ERROR_ALREADY_EXISTS) {
            *error = "Cannot create c3agent runtime folder";
            return false;
        }
        _snprintf_s(controller_basename_, sizeof(controller_basename_), _TRUNCATE,
                    "agent_controller_%08x.dll", hash);
        _snprintf_s(controller_path_, sizeof(controller_path_), _TRUNCATE,
                    "%s\\%s", directory, controller_basename_);
        if (file_matches_blob(controller_path_, data, size)) return true;
        HANDLE file = CreateFileA(controller_path_, GENERIC_WRITE, 0, nullptr,
                                  CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
        if (file == INVALID_HANDLE_VALUE) { *error = "Cannot extract agent controller"; return false; }
        DWORD written = 0;
        bool ok = WriteFile(file, data, size, &written, nullptr) != FALSE && written == size;
        CloseHandle(file);
        if (!ok) { DeleteFileA(controller_path_); *error = "Cannot write agent controller"; }
        return ok;
    }

    bool ensure_connected(std::string *error) {
        DWORD pid = injector::find_cossacks_pid();
        if (!pid) { client_.set_process(0); *error = "cossacks.exe is not running"; return false; }
        client_.set_process(pid);
        if (client_.connect()) return true;

        bool current_loaded = injector::is_dll_loaded(pid, controller_basename_);
        if (!current_loaded && injector::is_dll_loaded_prefix(pid, "agent_controller_")) {
            *error = "Cossacks contains an older c3agent controller; restart the game once";
            return false;
        }
        if (!current_loaded) {
            char inject_error[300] = {};
            if (!injector::inject_dll(pid, controller_path_, inject_error,
                                      sizeof(inject_error))) {
                *error = inject_error;
                return false;
            }
        }
        DWORD started = GetTickCount();
        while (GetTickCount() - started < 5000) {
            if (client_.connect()) return true;
            Sleep(25);
        }
        *error = client_.last_error();
        return false;
    }

    bool request(c3agent::Command *command, c3agent::Response *response,
                 std::string *error) {
        if (!ensure_connected(error)) return false;
        command->request_id = client_.next_request_id();
        if (!client_.request(*command, response)) {
            *error = client_.last_error();
            return false;
        }
        return true;
    }

    const char *controller_path() const { return controller_path_; }

private:
    char controller_path_[MAX_PATH] = {};
    char controller_basename_[MAX_PATH] = {};
    AgentClient client_;
};

static BridgeRuntime g_runtime;

enum PayloadKind {
    PAYLOAD_STATUS,
    PAYLOAD_UNITS,
    PAYLOAD_RESOURCES,
    PAYLOAD_OPTIONS,
    PAYLOAD_UPGRADES,
    PAYLOAD_TRADE,
    PAYLOAD_MACRO,
    PAYLOAD_QUEUES,
    PAYLOAD_EVENTS,
    PAYLOAD_TERRITORY,
    PAYLOAD_OPTIMIZE,
    PAYLOAD_MICRO
};

static const char *resource_name(int type) {
    static const char *names[] = {
        "none", "food", "wood", "stone", "gold", "iron", "coal"
    };
    return type >= 1 && type <= 6 ? names[type] : "none";
}

static const char *victory_name(int state) {
    if (state == 1) return "won";
    if (state == 2) return "lost";
    return "in_progress";
}

static const char *queue_block_name(int reason) {
    switch (reason) {
    case c3agent::QUEUE_BLOCKED_POPULATION: return "population";
    case c3agent::QUEUE_BLOCKED_RESOURCES: return "resources";
    case c3agent::QUEUE_BLOCKED_CAPTURER: return "nearby_enemy_capturer";
    case c3agent::QUEUE_BLOCKED_ACCESS: return "access_requirements";
    default: return "none";
    }
}

static const char *action_result_name(int code) {
    switch (code) {
    case c3agent::ACTION_RESULT_NO_LEGAL_SITE: return "no_legal_build_site";
    case c3agent::ACTION_RESULT_ENEMY_THREAT: return "visible_enemy_within_35_cells";
    case c3agent::ACTION_RESULT_NO_FREE_MINE_SLOTS: return "mine_has_no_free_worker_slots";
    case c3agent::ACTION_RESULT_INVALID_DEPOSIT_OR_MINE: return "invalid_or_hidden_deposit_or_mine";
    case c3agent::ACTION_RESULT_PEACE_MODE_ACTIVE: return "peace_mode_active_attack_rejected";
    case c3agent::ACTION_RESULT_PEACE_BORDER_UNSAFE: return "peace_border_unsafe_command_rejected";
    default: return "none";
    }
}

static const char *event_name(int id) {
    static const char *names[] = {
        "none", "famine", "terrain_prevents_shot", "obstacle_prevents_shot",
        "not_enough_resource", "not_enough_housing", "population_limit_reached",
        "cannot_shoot_no_gold", "cannot_shoot_no_coal_or_iron", "gold_exhausted",
        "upgrade_completed", "object_captured", "building_destroyed", "building_completed",
        "ship_completed", "custom", "low_food", "low_gold", "low_ammunition",
        "unit_information", "alarm_attack", "alarm_capture", "alarm_attacked",
        "alarm_captured"
    };
    return id >= 0 && id <= 23 ? names[id] : "unknown";
}

static const char *alarm_event_name(int id) {
    switch (id) {
    case 1: return "attack";
    case 2: return "capture";
    case 3: return "attacked";
    case 4: return "captured";
    default: return "none";
    }
}

static void append_resource_flow(std::ostringstream *out,
                                 const c3agent::Response &response) {
    static const char *names[] = {"food", "wood", "stone", "gold", "iron", "coal"};
    *out << '{';
    for (int i = 0; i < 6; ++i) {
        if (i) *out << ',';
        *out << json_quote(names[i]) << ":{\"income\":" << response.resource_income[i]
             << ",\"consumption\":" << response.resource_consumption[i]
             << ",\"net\":" << (response.resource_income[i] - response.resource_consumption[i]) << '}';
    }
    *out << '}';
}

static std::string response_json(const c3agent::Response &response,
                                 PayloadKind payload_kind) {
    std::ostringstream out;
    bool live_match = response.project_mode == 2 &&
        (payload_kind != PAYLOAD_MACRO || response.game_mode == 1);
    out << "{\"ok\":" << (response.error_code == c3agent::C3A_OK ? "true" : "false")
        << ",\"error_code\":" << response.error_code
        << ",\"message\":" << json_quote(response.message)
        << ",\"process_id\":" << response.process_id
        << ",\"controller_state\":" << response.controller_state
        << ",\"project_mode\":" << response.project_mode
        << ",\"in_live_match\":" << (live_match ? "true" : "false")
        << ",\"game_time\":" << response.game_time
        << ",\"player_handle\":" << response.player_handle
        << ",\"player_index\":" << response.player_index;
    if (payload_kind == PAYLOAD_MACRO) {
        out << ",\"game_mode\":" << response.game_mode
            << ",\"match_result\":"
            << json_quote(response.project_mode == 2
                              ? victory_name(response.victory_state)
                              : "not_in_match")
            << ",\"victory_state\":" << response.victory_state
            << ",\"resources\":{\"food\":" << response.resources[0]
            << ",\"wood\":" << response.resources[1]
            << ",\"stone\":" << response.resources[2]
            << ",\"gold\":" << response.resources[3]
            << ",\"iron\":" << response.resources[4]
            << ",\"coal\":" << response.resources[5] << "}"
            << ",\"population\":{\"used\":" << response.population_used
            << ",\"capacity\":" << response.population_capacity
            << ",\"free\":" << (response.population_capacity - response.population_used)
            << "},\"peasants\":{\"total\":" << response.total_peasants
            << ",\"idle\":" << response.idle_peasants
            << ",\"gathering_or_entering_mine\":" << response.gathering_peasants
            << ",\"building_or_repairing\":" << response.building_peasants
            << ",\"gather_orders_by_resource\":{\"food\":" << response.peasant_jobs[0]
            << ",\"wood\":" << response.peasant_jobs[1]
            << ",\"stone\":" << response.peasant_jobs[2]
            << ",\"gold\":" << response.peasant_jobs[3]
            << ",\"iron\":" << response.peasant_jobs[4]
            << ",\"coal\":" << response.peasant_jobs[5] << "}}"
            << ",\"forces\":{\"own_units\":" << response.owned_units
            << ",\"own_buildings\":" << response.owned_buildings
            << ",\"visible_enemy_units\":" << response.visible_enemy_units
            << ",\"visible_enemy_buildings\":" << response.visible_enemy_buildings << "}"
            << ",\"mines\":{\"count\":" << response.owned_mines
            << ",\"workers_inside\":" << response.mine_workers
            << ",\"capacity\":" << response.mine_capacity
            << ",\"free_slots\":" << (response.mine_capacity - response.mine_workers)
            << "},\"microcontroller\":{\"enabled\":" << (response.micro_enabled ? "true" : "false")
            << ",\"food_target\":" << response.micro_food_target
            << ",\"primary_resource\":" << json_quote(resource_name(response.micro_primary_resource))
            << ",\"queued_buildings\":" << response.micro_build_queue
            << ",\"active_building\":" << response.micro_active_building
            << "},\"hazards\":{\"famine\":" << (response.famine ? "true" : "false")
            << ",\"mercenary_rebellion\":" << (response.rebellion ? "true" : "false")
            << ",\"under_attack\":"
            << ((response.last_attack_time > response.event_clock &&
                 (response.alarm_event == 3 || response.alarm_event == 4)) ? "true" : "false")
            << "},\"peace\":{\"active\":" << (response.peace_mode ? "true" : "false")
            << ",\"seconds_remaining\":" << response.peace_time_remaining
            << "},\"resource_flow\":";
        append_resource_flow(&out, response);
        out << ",\"players\":[";
        for (uint32_t i = 0; i < response.player_count; ++i) {
            if (i) out << ',';
            const c3agent::PlayerState &p = response.players[i];
            out << "{\"handle\":" << p.player_handle
                << ",\"index\":" << p.player_index
                << ",\"country_id\":" << p.country_id
                << ",\"team\":" << p.team
                << ",\"color\":" << p.color
                << ",\"human\":" << ((p.flags & c3agent::PLAYER_HUMAN) ? "true" : "false")
                << ",\"enemy\":" << ((p.flags & c3agent::PLAYER_ENEMY) ? "true" : "false")
                << ",\"ai\":" << ((p.flags & c3agent::PLAYER_AI) ? "true" : "false")
                << ",\"objects\":" << p.total_objects
                << ",\"result\":" << json_quote(victory_name(p.victory_state)) << '}';
        }
        out << "],\"alerts\":[";
        bool alert = false;
        if (response.victory_state == 1) {
            out << json_quote("match_won"); alert = true;
        } else if (response.victory_state == 2) {
            out << json_quote("match_lost"); alert = true;
        }
        if (response.peace_mode) {
            if (alert) out << ',';
            out << json_quote("peace_time_active_check_territory_before_crossing_or_attacking");
            alert = true;
        }
        if (response.population_capacity > 0 &&
            response.population_used * 100 >= response.population_capacity * 80) {
            if (alert) out << ','; out << json_quote("build_housing_before_population_cap"); alert = true;
        }
        if (response.idle_peasants >= 10 &&
            response.idle_peasants * 20 >= response.total_peasants) {
            if (alert) out << ','; out << json_quote("reassign_idle_peasants"); alert = true;
        }
        if (response.mine_capacity > response.mine_workers) {
            if (alert) out << ','; out << json_quote("fill_or_upgrade_mines"); alert = true;
        }
        if (response.famine) {
            if (alert) out << ','; out << json_quote("famine_units_are_dying"); alert = true;
        }
        if (response.rebellion) {
            if (alert) out << ','; out << json_quote("gold_upkeep_failed_mercenaries_rebelling"); alert = true;
        }
        if (response.last_attack_time > response.event_clock &&
            (response.alarm_event == 3 || response.alarm_event == 4)) {
            if (alert) out << ','; out << json_quote("under_attack_or_being_captured");
        }
        out << ']';
    }
    if (payload_kind == PAYLOAD_UNITS || payload_kind == PAYLOAD_RESOURCES ||
        payload_kind == PAYLOAD_OPTIONS || payload_kind == PAYLOAD_UPGRADES) {
        out << ",\"resources\":{\"food\":" << response.resources[0]
            << ",\"wood\":" << response.resources[1]
            << ",\"stone\":" << response.resources[2]
            << ",\"gold\":" << response.resources[3]
            << ",\"iron\":" << response.resources[4]
            << ",\"coal\":" << response.resources[5] << "}"
            << ",\"pagination\":{\"offset\":" << response.offset
            << ",\"returned\":" << response.returned_units
            << ",\"total\":" << response.total_units
            << ",\"has_more\":"
            << (response.offset + response.returned_units < response.total_units ? "true" : "false")
            << "},\"" << (payload_kind == PAYLOAD_RESOURCES
                              ? "resource_nodes"
                              : payload_kind == PAYLOAD_OPTIONS
                                  ? "options"
                                  : payload_kind == PAYLOAD_UPGRADES
                                      ? "upgrades" : "units") << "\":[";
        for (uint32_t i = 0; i < response.returned_units; ++i) {
            if (i) out << ',';
            const c3agent::UnitState &u = response.units[i];
            if (payload_kind == PAYLOAD_RESOURCES) {
                out << "{\"handle\":" << u.handle
                    << ",\"type\":" << json_quote(u.sid)
                    << ",\"resource_type\":" << u.usage
                    << ",\"position\":{\"x\":" << u.x
                    << ",\"y\":" << u.y << ",\"z\":" << u.z << "}}";
                continue;
            }
            if (payload_kind == PAYLOAD_OPTIONS) {
                out << "{\"sid\":" << json_quote(u.sid)
                    << ",\"object_id\":" << u.object_id
                    << ",\"usage\":" << u.usage
                    << ",\"building\":"
                    << ((u.flags & c3agent::UNIT_BUILDING) ? "true" : "false")
                    << ",\"available_now\":" << (u.player_index == 0 ? "true" : "false")
                    << ",\"access_result\":" << u.player_index
                    << ",\"cost\":{\"food\":" << u.hp
                    << ",\"wood\":" << u.max_hp
                    << ",\"stone\":" << u.order_type
                    << ",\"gold\":" << u.order_target
                    << ",\"iron\":" << u.country_id
                    << ",\"coal\":" << u.unique_id << "}"
                    << ",\"build_time\":" << u.build_progress << '}';
                continue;
            }
            if (payload_kind == PAYLOAD_UPGRADES) {
                out << "{\"sid\":" << json_quote(u.sid)
                    << ",\"name\":" << json_quote(u.state)
                    << ",\"upgrade_id\":" << u.object_id
                    << ",\"type\":" << u.usage
                    << ",\"level\":" << (int)u.order_z
                    << ",\"effect_value\":" << (int)u.order_x
                    << ",\"available_now\":" << (u.player_index == 0 ? "true" : "false")
                    << ",\"access_result\":" << u.player_index
                    << ",\"done\":"
                    << ((u.flags & c3agent::UPGRADE_DONE) ? "true" : "false")
                    << ",\"in_progress\":"
                    << ((u.flags & c3agent::UPGRADE_IN_PROGRESS) ? "true" : "false")
                    << ",\"enabled\":"
                    << ((u.flags & c3agent::UPGRADE_ENABLED) ? "true" : "false")
                    << ",\"cost\":{\"food\":" << u.hp
                    << ",\"wood\":" << u.max_hp
                    << ",\"stone\":" << u.order_type
                    << ",\"gold\":" << u.order_target
                    << ",\"iron\":" << u.country_id
                    << ",\"coal\":" << u.unique_id << "}"
                    << ",\"research_time\":" << u.build_progress << '}';
                continue;
            }
            out << "{\"handle\":" << u.handle
                << ",\"unique_id\":" << u.unique_id
                << ",\"player_handle\":" << u.player_handle
                << ",\"player_index\":" << u.player_index
                << ",\"country_id\":" << u.country_id
                << ",\"object_id\":" << u.object_id
                << ",\"sid\":" << json_quote(u.sid)
                << ",\"usage\":" << u.usage
                << ",\"enemy\":" << ((u.flags & c3agent::UNIT_ENEMY) ? "true" : "false")
                << ",\"building\":" << ((u.flags & c3agent::UNIT_BUILDING) ? "true" : "false")
                << ",\"built\":" << ((u.flags & c3agent::UNIT_BUILT) ? "true" : "false")
                << ",\"hp\":" << u.hp << ",\"max_hp\":" << u.max_hp
                << ",\"build_progress\":" << u.build_progress
                << ",\"position\":{\"x\":" << u.x << ",\"y\":" << u.y << ",\"z\":" << u.z << "}"
                << ",\"state\":" << json_quote(u.state)
                << ",\"order\":{\"type\":" << u.order_type
                << ",\"target_handle\":" << u.order_target
                << ",\"x\":" << u.order_x << ",\"z\":" << u.order_z << "}}";
        }
        out << ']';
    } else if (payload_kind == PAYLOAD_QUEUES) {
        out << ",\"queue_entries\":[";
        for (uint32_t i = 0; i < response.queue_count; ++i) {
            if (i) out << ',';
            const c3agent::QueueState &q = response.queues[i];
            out << "{\"building_handle\":" << q.building_handle
                << ",\"slot\":" << q.slot
                << ",\"order_type\":" << q.order_type
                << ",\"sid\":" << json_quote(q.sid)
                << ",\"item_country_id\":" << q.item_country_id
                << ",\"item_id\":" << q.item_id
                << ",\"amount\":" << q.amount
                << ",\"infinite\":" << (q.amount == -1 ? "true" : "false")
                << ",\"progress\":" << q.progress
                << ",\"blocked_reason\":" << json_quote(queue_block_name(q.block_reason))
                << ",\"building_queue_count\":" << q.queue_count << '}';
        }
        out << ']';
    } else if (payload_kind == PAYLOAD_EVENTS) {
        bool active_alarm = response.last_attack_time > response.event_clock;
        bool under_attack = active_alarm &&
            (response.alarm_event == 3 || response.alarm_event == 4);
        out << ",\"persistent_hazards\":{\"famine\":"
            << (response.famine ? "true" : "false")
            << ",\"mercenary_rebellion\":" << (response.rebellion ? "true" : "false")
            << ",\"under_attack_or_capture\":" << (under_attack ? "true" : "false")
            << "},\"peace\":{\"active\":" << (response.peace_mode ? "true" : "false")
            << ",\"seconds_remaining\":" << response.peace_time_remaining
            << "},\"latest_alarm\":{\"active\":" << (active_alarm ? "true" : "false")
            << ",\"event\":" << json_quote(alarm_event_name(response.alarm_event))
            << ",\"event_id\":" << response.alarm_event
            << ",\"position\":{\"x\":" << response.alarm_x << ",\"z\":" << response.alarm_z << "}"
            << ",\"seconds_remaining\":"
            << (active_alarm ? response.last_attack_time - response.event_clock : 0) << '}'
            << ",\"resource_flow\":";
        append_resource_flow(&out, response);
        out << ",\"active_ui_messages\":[";
        for (uint32_t i = 0; i < response.event_count; ++i) {
            if (i) out << ',';
            const c3agent::EventState &event = response.events[i];
            std::ostringstream key;
            key << event.id << ':' << event.time << ':'
                << event.argument1 << ':' << event.argument2;
            out << "{\"event_key\":" << json_quote(key.str())
                << ",\"id\":" << event.id
                << ",\"type\":" << json_quote(event_name(event.id))
                << ",\"time\":" << event.time
                << ",\"argument1\":" << json_quote(event.argument1)
                << ",\"argument2\":" << json_quote(event.argument2)
                << ",\"allows_duplicates\":" << ((event.flags & 1) ? "true" : "false") << '}';
        }
        out << ']';
    } else if (payload_kind == PAYLOAD_TERRITORY) {
        out << ",\"position_owner_index\":" << response.result_handle
            << ",\"safe_during_peace\":"
            << (response.result_resource_type ? "true" : "false");
    } else if (payload_kind == PAYLOAD_TRADE) {
        out << ",\"accepted_handles\":" << response.accepted_handles
            << ",\"bought_amount\":" << response.result_handle;
    } else if (payload_kind == PAYLOAD_OPTIMIZE) {
        out << ",\"reassigned_peasants\":" << response.accepted_handles
            << ",\"sent_to_mines\":" << response.result_handle
            << ",\"sent_to_construction\":" << response.result_resource_type
            << ",\"primary_resource\":" << json_quote(resource_name(response.micro_primary_resource))
            << ",\"mine_upgrades_started\":" << response.micro_last_mine_upgrades
            << ",\"claimed_mine_handle\":" << response.micro_last_claimed_mine
            << ",\"continuous\":" << (response.micro_enabled ? "true" : "false");
    } else if (payload_kind == PAYLOAD_MICRO) {
        out << ",\"microcontroller\":{\"enabled\":" << (response.micro_enabled ? "true" : "false")
            << ",\"food_target\":" << response.micro_food_target
            << ",\"primary_resource\":" << json_quote(resource_name(response.micro_primary_resource))
            << ",\"queued_buildings\":" << response.micro_build_queue
            << ",\"active_building\":" << response.micro_active_building
            << ",\"last_reassigned\":" << response.micro_last_reassigned
            << ",\"last_mine_upgrades\":" << response.micro_last_mine_upgrades
            << ",\"last_claimed_mine\":" << response.micro_last_claimed_mine << '}';
    } else if (response.accepted_handles || response.result_handle) {
        out << ",\"accepted_handles\":" << response.accepted_handles
            << ",\"result_handle\":" << response.result_handle;
        if (response.result_resource_type)
            out << ",\"resource_type\":"
                << json_quote(resource_name(response.result_resource_type));
        if (response.result_code)
            out << ",\"result_reason\":"
                << json_quote(action_result_name(response.result_code));
    }
    out << '}';
    return out.str();
}

static const Json *arguments_of(const Json &request) {
    const Json *params = request.get("params");
    if (!params || params->type != Json::OBJECT) return nullptr;
    const Json *args = params->get("arguments");
    return args && args->type == Json::OBJECT ? args : nullptr;
}

static bool number_arg(const Json *args, const char *key, double *value,
                       bool required, std::string *error) {
    const Json *arg = args ? args->get(key) : nullptr;
    if (!arg) {
        if (required) *error = std::string("Missing argument: ") + key;
        return !required;
    }
    if (arg->type != Json::NUMBER) {
        *error = std::string("Argument must be numeric: ") + key;
        return false;
    }
    *value = arg->number;
    return true;
}

static bool string_arg(const Json *args, const char *key, std::string *value,
                       bool required, std::string *error) {
    const Json *arg = args ? args->get(key) : nullptr;
    if (!arg) {
        if (required) *error = std::string("Missing argument: ") + key;
        return !required;
    }
    if (arg->type != Json::STRING) {
        *error = std::string("Argument must be a string: ") + key;
        return false;
    }
    *value = arg->string;
    return true;
}

static bool bool_arg(const Json *args, const char *key, bool *value,
                     bool required, std::string *error) {
    const Json *arg = args ? args->get(key) : nullptr;
    if (!arg) {
        if (required) *error = std::string("Missing argument: ") + key;
        return !required;
    }
    if (arg->type != Json::BOOL) {
        *error = std::string("Argument must be boolean: ") + key;
        return false;
    }
    *value = arg->boolean;
    return true;
}

static bool handles_arg(const Json *args, const char *key,
                        c3agent::Command *command, std::string *error) {
    const Json *arg = args ? args->get(key) : nullptr;
    if (!arg || arg->type != Json::ARRAY || arg->array.empty()) {
        *error = std::string("Argument must be a non-empty integer array: ") + key;
        return false;
    }
    if (arg->array.size() > c3agent::MAX_COMMAND_HANDLES) {
        *error = "At most 256 handles are accepted per command";
        return false;
    }
    command->handle_count = (uint32_t)arg->array.size();
    for (size_t i = 0; i < arg->array.size(); ++i) {
        if (arg->array[i].type != Json::NUMBER ||
            floor(arg->array[i].number) != arg->array[i].number ||
            arg->array[i].number <= 0 || arg->array[i].number > INT32_MAX) {
            *error = "Every handle must be a positive 32-bit integer";
            return false;
        }
        command->handles[i] = (int32_t)arg->array[i].number;
    }
    return true;
}

static int resource_type(const std::string &name) {
    // Engine constants reserve zero for gc_resource_type_none.
    if (name == "food") return 1;
    if (name == "wood") return 2;
    if (name == "stone") return 3;
    if (name == "gold") return 4;
    if (name == "iron") return 5;
    if (name == "coal") return 6;
    return -1;
}

static bool valid_sid(const std::string &sid) {
    if (sid.empty() || sid.size() >= 64) return false;
    for (size_t i = 0; i < sid.size(); ++i) {
        unsigned char c = (unsigned char)sid[i];
        if (!((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') ||
              (c >= '0' && c <= '9') || c == '_' || c == '.' ||
              c == '-')) return false;
    }
    return true;
}

static bool is_mine_sid(const std::string &sid) {
    return sid == "eurgol" || sid == "euriro" || sid == "eurcoa";
}

static bool build_tool_command(const std::string &name, const Json *args,
                               c3agent::Command *command,
                               PayloadKind *payload_kind, std::string *error) {
    memset(command, 0, sizeof(*command));
    *payload_kind = PAYLOAD_STATUS;
    if (name == "session_state" || name == "macro_status") {
        command->type = c3agent::CMD_GET_MACRO_STATUS;
        *payload_kind = PAYLOAD_MACRO;
        return true;
    }
    if (name == "economy_micro_status" ||
        name == "stop_economy_micro" ||
        name == "clear_build_queue") {
        command->type = name == "economy_micro_status"
            ? c3agent::CMD_GET_MICRO_STATUS
            : name == "stop_economy_micro"
                ? c3agent::CMD_STOP_ECONOMY_MICRO
                : c3agent::CMD_CLEAR_BUILD_QUEUE;
        *payload_kind = PAYLOAD_MICRO;
        return true;
    }
    if (name == "queue_building") {
        command->type = c3agent::CMD_ENQUEUE_BUILDING;
        *payload_kind = PAYLOAD_MICRO;
        std::string sid;
        double count = 1;
        if (!string_arg(args, "building_sid", &sid, true, error) ||
            !number_arg(args, "count", &count, false, error)) return false;
        if (!valid_sid(sid) || is_mine_sid(sid) || !_finite(count) ||
            floor(count) != count || count < 1 || count > 32) {
            *error = "building_sid must be a non-Mine SID and count must be 1..32";
            return false;
        }
        command->amount = (int32_t)count;
        strncpy_s(command->sid, sizeof(command->sid), sid.c_str(), _TRUNCATE);
        return true;
    }
    if (name == "territory_status") {
        command->type = c3agent::CMD_GET_TERRITORY_STATUS;
        *payload_kind = PAYLOAD_TERRITORY;
        double x = 0, z = 0;
        if (!number_arg(args, "x", &x, true, error) ||
            !number_arg(args, "z", &z, true, error)) return false;
        if (!_finite(x) || !_finite(z) || x <= -1000000.0 ||
            x >= 1000000.0 || z <= -1000000.0 || z >= 1000000.0) {
            *error = "Map coordinates are outside the supported range";
            return false;
        }
        command->x = (float)x;
        command->z = (float)z;
        return true;
    }
    if (name == "poll_events") {
        command->type = c3agent::CMD_GET_EVENTS;
        *payload_kind = PAYLOAD_EVENTS;
        return true;
    }
    if (name == "observe_units") {
        command->type = c3agent::CMD_OBSERVE;
        *payload_kind = PAYLOAD_UNITS;
        std::string scope = "own_and_visible_enemies";
        if (!string_arg(args, "scope", &scope, false, error)) return false;
        if (scope == "own") command->scope = c3agent::SCOPE_OWN;
        else if (scope == "visible_enemies") command->scope = c3agent::SCOPE_VISIBLE_ENEMIES;
        else if (scope == "own_and_visible_enemies") command->scope = c3agent::SCOPE_OWN_AND_VISIBLE_ENEMIES;
        else { *error = "scope must be own, visible_enemies, or own_and_visible_enemies"; return false; }
        double offset = 0, limit = c3agent::MAX_RESPONSE_UNITS;
        if (!number_arg(args, "offset", &offset, false, error) ||
            !number_arg(args, "limit", &limit, false, error)) return false;
        if (!_finite(offset) || !_finite(limit) || offset < 0 ||
            offset > UINT32_MAX || floor(offset) != offset ||
            limit < 1 || limit > c3agent::MAX_RESPONSE_UNITS || floor(limit) != limit) {
            *error = "offset must be non-negative and limit must be 1..192";
            return false;
        }
        command->offset = (uint32_t)offset;
        command->limit = (uint32_t)limit;
        return true;
    }
    if (name == "observe_resources") {
        command->type = c3agent::CMD_OBSERVE_RESOURCES;
        *payload_kind = PAYLOAD_RESOURCES;
        double x = 0, z = 0, radius = 80, offset = 0;
        double limit = c3agent::MAX_RESPONSE_UNITS;
        if (!number_arg(args, "x", &x, true, error) ||
            !number_arg(args, "z", &z, true, error) ||
            !number_arg(args, "radius", &radius, false, error) ||
            !number_arg(args, "offset", &offset, false, error) ||
            !number_arg(args, "limit", &limit, false, error)) return false;
        if (!_finite(x) || !_finite(z) || !_finite(radius) ||
            !_finite(offset) || !_finite(limit) ||
            radius < 0.1 || radius > 500 || offset < 0 ||
            floor(offset) != offset || offset > UINT32_MAX || limit < 1 ||
            limit > c3agent::MAX_RESPONSE_UNITS || floor(limit) != limit) {
            *error = "Invalid resource search coordinates, radius, or pagination";
            return false;
        }
        command->x = (float)x;
        command->z = (float)z;
        command->radius = (float)radius;
        command->offset = (uint32_t)offset;
        command->limit = (uint32_t)limit;
        return true;
    }
    if (name == "available_options" || name == "available_upgrades") {
        command->type = name == "available_options"
            ? c3agent::CMD_GET_OPTIONS : c3agent::CMD_GET_UPGRADES;
        *payload_kind = name == "available_options"
            ? PAYLOAD_OPTIONS : PAYLOAD_UPGRADES;
        double handle = 0;
        const char *key = name == "available_options"
            ? "producer_handle" : "building_handle";
        if (!number_arg(args, key, &handle, true, error) ||
            !_finite(handle) || handle <= 0 || handle > INT32_MAX ||
            floor(handle) != handle) {
            if (error->empty())
                *error = std::string(key) + " must be a positive 32-bit integer";
            return false;
        }
        command->handle_count = 1;
        command->handles[0] = (int32_t)handle;
        return true;
    }
    if (name == "observe_queues") {
        command->type = c3agent::CMD_GET_QUEUES;
        *payload_kind = PAYLOAD_QUEUES;
        if (!handles_arg(args, "building_handles", command, error)) return false;
        if (command->handle_count > 16) {
            *error = "At most sixteen buildings can be inspected per call";
            return false;
        }
        return true;
    }
    if (name == "optimize_peasants") {
        command->type = c3agent::CMD_OPTIMIZE_PEASANTS;
        *payload_kind = PAYLOAD_OPTIMIZE;
        double food_workers = 20, wood_percent = 80, max_builders = 25;
        double claim_radius = 100;
        bool continuous = true, auto_mine_upgrades = true, auto_claim_mines = true;
        if (!number_arg(args, "food_workers", &food_workers, false, error) ||
            !number_arg(args, "wood_percent", &wood_percent, false, error) ||
            !number_arg(args, "max_builders", &max_builders, false, error) ||
            !number_arg(args, "claim_radius", &claim_radius, false, error) ||
            !bool_arg(args, "continuous", &continuous, false, error) ||
            !bool_arg(args, "auto_mine_upgrades", &auto_mine_upgrades, false, error) ||
            !bool_arg(args, "auto_claim_mines", &auto_claim_mines, false, error)) return false;
        if (!_finite(food_workers) || floor(food_workers) != food_workers ||
            food_workers < 0 || food_workers > 200 || !_finite(wood_percent) ||
            floor(wood_percent) != wood_percent || wood_percent < 0 ||
            wood_percent > 100 || !_finite(max_builders) ||
            floor(max_builders) != max_builders || max_builders < 1 ||
            max_builders > 25 || !_finite(claim_radius) ||
            claim_radius < 10 || claim_radius > 160) {
            *error = "food_workers must be 0..200, wood_percent 0..100, max_builders 1..25, and claim_radius 10..160";
            return false;
        }
        command->amount = (int32_t)food_workers;
        command->resource_type = (int32_t)wood_percent;
        command->target_handle = (int32_t)max_builders;
        command->radius = (float)claim_radius;
        if (continuous) command->flags |= c3agent::COMMAND_FLAG_CONTINUOUS;
        if (auto_mine_upgrades) command->flags |= c3agent::COMMAND_FLAG_AUTO_MINE_UPGRADES;
        if (auto_claim_mines) command->flags |= c3agent::COMMAND_FLAG_AUTO_CLAIM_MINES;
        return true;
    }
    if (name == "assist_construction") {
        command->type = c3agent::CMD_ASSIST_CONSTRUCTION;
        if (!handles_arg(args, "worker_handles", command, error)) return false;
        double target = 0, max_builders = 25;
        if (!number_arg(args, "building_handle", &target, true, error) ||
            !number_arg(args, "max_builders", &max_builders, false, error) ||
            !_finite(target) || target <= 0 || target > INT32_MAX ||
            floor(target) != target || !_finite(max_builders) ||
            max_builders < 1 || max_builders > 25 || floor(max_builders) != max_builders) {
            if (error->empty()) *error = "building_handle must be positive and max_builders must be 1..25";
            return false;
        }
        command->target_handle = (int32_t)target;
        command->amount = (int32_t)max_builders;
        return true;
    }
    if (name == "cancel_production") {
        command->type = c3agent::CMD_CANCEL_PRODUCTION;
        if (!handles_arg(args, "building_handles", command, error)) return false;
        std::string sid;
        double count = 1;
        bool all = true;
        if (!string_arg(args, "unit_sid", &sid, true, error) ||
            !number_arg(args, "count", &count, false, error) ||
            !bool_arg(args, "all", &all, false, error)) return false;
        if (!valid_sid(sid) || !_finite(count) || count < 1 ||
            count > 1000 || floor(count) != count) {
            *error = "unit_sid is invalid or count is not an integer from 1 to 1000";
            return false;
        }
        command->amount = all ? -1 : (int32_t)count;
        strncpy_s(command->sid, sizeof(command->sid), sid.c_str(), _TRUNCATE);
        return true;
    }
    if (name == "build_mine" || name == "fill_mine") {
        command->type = name == "build_mine"
            ? c3agent::CMD_BUILD_MINE : c3agent::CMD_FILL_MINE;
        if (!handles_arg(args, "worker_handles", command, error)) return false;
        double target = 0;
        const char *key = name == "build_mine" ? "deposit_handle" : "mine_handle";
        if (!number_arg(args, key, &target, true, error) || !_finite(target) ||
            target <= 0 || target > INT32_MAX || floor(target) != target) {
            if (error->empty()) *error = std::string(key) + " must be a positive integer";
            return false;
        }
        command->target_handle = (int32_t)target;
        return true;
    }
    if (name == "build_near") {
        command->type = c3agent::CMD_BUILD_NEAR;
        if (!handles_arg(args, "worker_handles", command, error)) return false;
        std::string sid;
        double radius = 20;
        if (!string_arg(args, "building_sid", &sid, true, error) ||
            !number_arg(args, "search_radius", &radius, false, error)) return false;
        if (!valid_sid(sid) || is_mine_sid(sid)) {
            *error = "building_sid must be a non-Mine SID; use build_mine for deposits";
            return false;
        }
        if (!_finite(radius) || radius < 1 || radius > 40 || floor(radius) != radius) {
            *error = "search_radius must be an integer from 1 to 40";
            return false;
        }
        command->radius = (float)radius;
        strncpy_s(command->sid, sizeof(command->sid), sid.c_str(), _TRUNCATE);
        return true;
    }
    if (name == "trade_resources") {
        command->type = c3agent::CMD_TRADE;
        *payload_kind = PAYLOAD_TRADE;
        double market = 0, amount = 0;
        std::string sell_resource, buy_resource;
        if (!number_arg(args, "market_handle", &market, true, error) ||
            !number_arg(args, "amount", &amount, true, error) ||
            !string_arg(args, "sell_resource", &sell_resource, true, error) ||
            !string_arg(args, "buy_resource", &buy_resource, true, error))
            return false;
        command->resource_type = resource_type(sell_resource);
        command->target_handle = resource_type(buy_resource);
        if (!_finite(market) || market <= 0 || market > INT32_MAX ||
            floor(market) != market || !_finite(amount) || amount < 1 ||
            amount > INT32_MAX || floor(amount) != amount ||
            command->resource_type < 1 || command->target_handle < 1 ||
            command->resource_type == command->target_handle) {
            *error = "Invalid market handle, resource pair, or amount";
            return false;
        }
        command->handle_count = 1;
        command->handles[0] = (int32_t)market;
        command->amount = (int32_t)amount;
        return true;
    }
    const char *handle_key = (name == "produce" ||
                              name == "set_rally_point" ||
                              name == "research") ? "building_handles" :
                             (name == "build") ? "worker_handles" : "handles";
    if (!handles_arg(args, handle_key, command, error)) return false;
    double x = 0, z = 0, count = 0, target = 0;
    std::string sid;
    if (name == "move_units" || name == "attack_move" ||
        name == "gather" || name == "build" ||
        name == "set_rally_point") {
        if (!number_arg(args, "x", &x, true, error) ||
            !number_arg(args, "z", &z, true, error)) return false;
        if (!_finite(x) || !_finite(z) || x <= -1000000.0 ||
            x >= 1000000.0 || z <= -1000000.0 || z >= 1000000.0) {
            *error = "Map coordinates are outside the supported range";
            return false;
        }
        command->x = (float)x;
        command->z = (float)z;
    }
    if (name == "move_units") command->type = c3agent::CMD_MOVE;
    else if (name == "attack_move") command->type = c3agent::CMD_ATTACK_MOVE;
    else if (name == "attack_units") {
        command->type = c3agent::CMD_ATTACK;
        if (!number_arg(args, "target_handle", &target, true, error) ||
            target <= 0 || floor(target) != target || target > INT32_MAX) {
            if (error->empty()) *error = "target_handle must be a positive integer";
            return false;
        }
        command->target_handle = (int32_t)target;
    } else if (name == "gather") {
        command->type = c3agent::CMD_GATHER;
        std::string resource;
        if (!string_arg(args, "resource", &resource, true, error)) return false;
        command->resource_type = resource_type(resource);
        if (command->resource_type < 0) { *error = "Unknown resource name"; return false; }
    } else if (name == "produce") {
        command->type = c3agent::CMD_PRODUCE;
        bool infinite = false;
        count = 1;
        if (!string_arg(args, "unit_sid", &sid, true, error) ||
            !number_arg(args, "count", &count, false, error) ||
            !bool_arg(args, "infinite", &infinite, false, error)) return false;
        if (!valid_sid(sid)) {
            *error = "unit_sid must contain 1..63 safe SID characters";
            return false;
        }
        if (count < 1 || count > 1000 || floor(count) != count) {
            *error = "count must be an integer from 1 to 1000";
            return false;
        }
        command->amount = infinite ? -1 : (int32_t)count;
        strncpy_s(command->sid, sizeof(command->sid), sid.c_str(), _TRUNCATE);
    } else if (name == "build") {
        command->type = c3agent::CMD_BUILD;
        if (!string_arg(args, "building_sid", &sid, true, error)) return false;
        if (!valid_sid(sid) || is_mine_sid(sid)) {
            *error = is_mine_sid(sid)
                ? "Mines must be built with build_mine and a deposit handle"
                : "building_sid must contain 1..63 safe SID characters";
            return false;
        }
        strncpy_s(command->sid, sizeof(command->sid), sid.c_str(), _TRUNCATE);
    } else if (name == "set_rally_point") {
        command->type = c3agent::CMD_SET_RALLY;
    } else if (name == "research") {
        command->type = c3agent::CMD_RESEARCH;
        if (!string_arg(args, "upgrade_sid", &sid, true, error)) return false;
        if (!valid_sid(sid)) {
            *error = "upgrade_sid must contain 1..63 safe SID characters";
            return false;
        }
        strncpy_s(command->sid, sizeof(command->sid), sid.c_str(), _TRUNCATE);
    } else if (name == "stop_units") command->type = c3agent::CMD_STOP;
    else { *error = "Unknown tool: " + name; return false; }
    return true;
}

static const char *tools_json() {
    return R"JSON({"tools":[
{"name":"session_state","description":"Connect to the running Cossacks 3 process and report the live match, result, population, worker, Mine, player, and alert summary. The simulation is never paused.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"macro_status","description":"Read the compact economy and combat dashboard used for frequent macro decisions: population, idle Peasants, Mine occupancy, visible enemies, players, victory state, and actionable alerts.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"economy_micro_status","description":"Read the persistent native economy microcontroller policy, last worker allocation, automatic Mine work, and sequential construction queue state.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"stop_economy_micro","description":"Stop continuous native worker, field, Mine, and mandatory economy-upgrade management without clearing the construction queue.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"queue_building","description":"Append one or more non-Mine buildings to a persistent sequential construction plan. The controller waits for the active project to finish, picks the nearest 25 available Peasants regardless of gathered resource, then starts the next compact safe project.","inputSchema":{"type":"object","additionalProperties":false,"required":["building_sid"],"properties":{"building_sid":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"},"count":{"type":"integer","minimum":1,"maximum":32,"default":1}}}},
{"name":"clear_build_queue","description":"Remove buildings that have not yet started from the persistent construction plan. An already active construction is not cancelled.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"poll_events","description":"Poll the engine's eight-slot UI notification buffer plus persistent famine, mercenary rebellion, resource income/upkeep, and recent attack alarm state. Call every 3-5 real seconds because ordinary UI messages live about eight seconds; repeated active messages keep the same event_key for deduplication.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"territory_status","description":"Query the engine's exact peace-time scan-grid ownership rule for a world position. safe_during_peace is the same check used by the game to decide whether crossing or constructing there is lethal.","inputSchema":{"type":"object","additionalProperties":false,"required":["x","z"],"properties":{"x":{"type":"number"},"z":{"type":"number"}}}},
{"name":"execute_batch","description":"Execute up to 32 allow-listed MCP operations sequentially in one call and return every native result in order. Use this for precomputed opening steps and independent macro orders; handles are not substituted between steps, and the simulation keeps running.","inputSchema":{"type":"object","additionalProperties":false,"required":["commands"],"properties":{"commands":{"type":"array","minItems":1,"maxItems":32,"items":{"type":"object","additionalProperties":false,"required":["name","arguments"],"properties":{"name":{"type":"string"},"arguments":{"type":"object"}}}},"stop_on_error":{"type":"boolean","default":true}}}},
{"name":"observe_units","description":"Read a paginated live snapshot. Enemy units are returned only while currently visible through fog of war. The game keeps running during observation.","inputSchema":{"type":"object","additionalProperties":false,"properties":{"scope":{"type":"string","enum":["own","visible_enemies","own_and_visible_enemies"],"default":"own_and_visible_enemies"},"offset":{"type":"integer","minimum":0,"default":0},"limit":{"type":"integer","minimum":1,"maximum":192,"default":192}}}},
{"name":"observe_resources","description":"Find currently fog-visible food, wood, stone, gold, iron, and coal nodes around a world position while the simulation keeps running.","inputSchema":{"type":"object","additionalProperties":false,"required":["x","z"],"properties":{"x":{"type":"number"},"z":{"type":"number"},"radius":{"type":"number","exclusiveMinimum":0,"maximum":500,"default":80},"offset":{"type":"integer","minimum":0,"default":0},"limit":{"type":"integer","minimum":1,"maximum":192,"default":192}}}},
{"name":"available_options","description":"List the normal build or production options, current access state, costs, and build time for one owned worker or production building.","inputSchema":{"type":"object","additionalProperties":false,"required":["producer_handle"],"properties":{"producer_handle":{"type":"integer","minimum":1}}}},
{"name":"available_upgrades","description":"List the normal research options, localized names, effects, access state, costs, and duration for one owned research building.","inputSchema":{"type":"object","additionalProperties":false,"required":["building_handle"],"properties":{"building_handle":{"type":"integer","minimum":1}}}},
{"name":"observe_queues","description":"Inspect the actual native production and research queues of up to sixteen owned buildings, including finite/infinite amount, progress, queue occupancy, and detected block reason.","inputSchema":{"type":"object","additionalProperties":false,"required":["building_handles"],"properties":{"building_handles":{"type":"array","minItems":1,"maxItems":16,"items":{"type":"integer","minimum":1}}}}},
{"name":"move_units","description":"Issue a normal movement order to owned unit handles while the match continues. Groups above 256 are transparently chunked. During peace, exact scan-grid border checks reject lethal destinations.","inputSchema":{"type":"object","additionalProperties":false,"required":["handles","x","z"],"properties":{"handles":{"type":"array","minItems":1,"maxItems":4096,"items":{"type":"integer","minimum":1}},"x":{"type":"number"},"z":{"type":"number"}}}},
{"name":"attack_move","description":"Issue an attack-move order to owned units, transparently chunking groups above 256. During peace it remains allowed on own or neutral scan-grid territory and is rejected only across the lethal enemy border.","inputSchema":{"type":"object","additionalProperties":false,"required":["handles","x","z"],"properties":{"handles":{"type":"array","minItems":1,"maxItems":4096,"items":{"type":"integer","minimum":1}},"x":{"type":"number"},"z":{"type":"number"}}}},
{"name":"attack_units","description":"Order owned units to attack a currently valid enemy handle, transparently chunking groups above 256. During peace, enemies on own or neutral territory can still be attacked; only targets beyond the lethal enemy border are rejected.","inputSchema":{"type":"object","additionalProperties":false,"required":["handles","target_handle"],"properties":{"handles":{"type":"array","minItems":1,"maxItems":4096,"items":{"type":"integer","minimum":1}},"target_handle":{"type":"integer","minimum":1}}}},
{"name":"gather","description":"Order owned workers to find and gather a resource near world coordinates. Groups above 256 are transparently chunked.","inputSchema":{"type":"object","additionalProperties":false,"required":["handles","resource","x","z"],"properties":{"handles":{"type":"array","minItems":1,"maxItems":4096,"items":{"type":"integer","minimum":1}},"resource":{"type":"string","enum":["food","wood","stone","gold","iron","coal"]},"x":{"type":"number"},"z":{"type":"number"}}}},
{"name":"produce","description":"Queue a finite count or enable the game's native infinite production for a unit in owned production buildings.","inputSchema":{"type":"object","additionalProperties":false,"required":["building_handles","unit_sid"],"properties":{"building_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"unit_sid":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"},"count":{"type":"integer","minimum":1,"maximum":1000,"default":1},"infinite":{"type":"boolean","default":false}}}},
{"name":"build","description":"Construct a non-Mine building at explicit coordinates after the same native collision and placement check used by the normal UI. Returns the new building handle only when actually created.","inputSchema":{"type":"object","additionalProperties":false,"required":["worker_handles","building_sid","x","z"],"properties":{"worker_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"building_sid":{"type":"string","pattern":"^[A-Za-z0-9_]+$"},"x":{"type":"number"},"z":{"type":"number"}}}},
{"name":"build_near","description":"Find the nearest legal compact non-Mine building site around the selected workers using native placement and exact peace-border checks. Rejects a site within 35 cells of a visible enemy.","inputSchema":{"type":"object","additionalProperties":false,"required":["worker_handles","building_sid"],"properties":{"worker_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"building_sid":{"type":"string","pattern":"^[A-Za-z0-9_]+$"},"search_radius":{"type":"integer","minimum":1,"maximum":40,"default":20}}}},
{"name":"build_mine","description":"Safely construct the correct Gold, Iron, or Coal Mine on a visible deposit handle. The Mine SID and exact position are derived from the deposit and cannot be forged.","inputSchema":{"type":"object","additionalProperties":false,"required":["worker_handles","deposit_handle"],"properties":{"worker_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"deposit_handle":{"type":"integer","minimum":1}}}},
{"name":"fill_mine","description":"Send only as many owned Peasants as there are currently free worker slots in an owned completed Mine. Returns the validated Mine resource type.","inputSchema":{"type":"object","additionalProperties":false,"required":["worker_handles","mine_handle"],"properties":{"worker_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"mine_handle":{"type":"integer","minimum":1}}}},
{"name":"assist_construction","description":"Attach up to 25 owned Peasants to an existing unfinished owned building through the native build order.","inputSchema":{"type":"object","additionalProperties":false,"required":["worker_handles","building_handle"],"properties":{"worker_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"building_handle":{"type":"integer","minimum":1},"max_builders":{"type":"integer","minimum":1,"maximum":25,"default":25}}}},
{"name":"optimize_peasants","description":"Run and normally enable the persistent native economy microcontroller. Every 1.5 seconds it takes the nearest Peasants from any ordinary resource for Mine vacancies and construction, caps Food at 20, returns finished builders to gathering, defaults new Peasants to Wood after the +100% Wood upgrade and to Stone after both Academy Stone upgrades, plants fields, starts mandatory economy research, cheaply upgrades every Mine to 10 places, and claims safe nearby deposits.","inputSchema":{"type":"object","additionalProperties":false,"properties":{"food_workers":{"type":"integer","minimum":0,"maximum":200,"default":20},"wood_percent":{"type":"integer","minimum":0,"maximum":100,"default":80},"max_builders":{"type":"integer","minimum":1,"maximum":25,"default":25},"continuous":{"type":"boolean","default":true},"auto_mine_upgrades":{"type":"boolean","default":true},"auto_claim_mines":{"type":"boolean","default":true},"claim_radius":{"type":"number","minimum":10,"maximum":160,"default":100}}}},
{"name":"trade_resources","description":"Use an owned completed market to sell one resource and buy another through the game's normal dynamic exchange rates. Returns the bought amount.","inputSchema":{"type":"object","additionalProperties":false,"required":["market_handle","sell_resource","buy_resource","amount"],"properties":{"market_handle":{"type":"integer","minimum":1},"sell_resource":{"type":"string","enum":["food","wood","stone","gold","iron","coal"]},"buy_resource":{"type":"string","enum":["food","wood","stone","gold","iron","coal"]},"amount":{"type":"integer","minimum":1}}}},
{"name":"set_rally_point","description":"Set the native rally point of owned completed town centers or production buildings. Peasants rallied onto a nearby resource automatically begin gathering it.","inputSchema":{"type":"object","additionalProperties":false,"required":["building_handles","x","z"],"properties":{"building_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"x":{"type":"number"},"z":{"type":"number"}}}},
{"name":"research","description":"Start an available normal upgrade by SID in one or more owned buildings of the matching type.","inputSchema":{"type":"object","additionalProperties":false,"required":["building_handles","upgrade_sid"],"properties":{"building_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"upgrade_sid":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"}}}},
{"name":"cancel_production","description":"Cancel an owned building's matching unit production order. By default removes the entire finite or infinite order; set all=false and count to remove only a finite number.","inputSchema":{"type":"object","additionalProperties":false,"required":["building_handles","unit_sid"],"properties":{"building_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"unit_sid":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"},"count":{"type":"integer","minimum":1,"maximum":1000,"default":1},"all":{"type":"boolean","default":true}}}},
{"name":"stop_units","description":"Stop owned units and clear their active orders through the normal recorded command path. Groups above 256 are transparently chunked.","inputSchema":{"type":"object","additionalProperties":false,"required":["handles"],"properties":{"handles":{"type":"array","minItems":1,"maxItems":4096,"items":{"type":"integer","minimum":1}}}}}
]})JSON";
}

static void write_line(const std::string &line) {
    // MCP stdio is one JSON-RPC message per physical line. The static tool
    // schema is formatted in the source for readability, so remove only raw
    // CR/LF whitespace before sending it.
    for (size_t i = 0; i < line.size(); ++i) {
        if (line[i] != '\r' && line[i] != '\n') std::cout << line[i];
    }
    std::cout << '\n' << std::flush;
}

static void send_error(const Json *id, int code, const std::string &message) {
    std::string id_text = id ? json_dump(*id) : "null";
    write_line("{\"jsonrpc\":\"2.0\",\"id\":" + id_text +
               ",\"error\":{\"code\":" + std::to_string(code) +
               ",\"message\":" + json_quote(message) + "}}");
}

static void send_result(const Json &id, const std::string &result) {
    write_line("{\"jsonrpc\":\"2.0\",\"id\":" + json_dump(id) +
               ",\"result\":" + result + "}");
}

static void send_tool_result(const Json &id, const std::string &payload,
                             bool is_error) {
    std::string result = "{\"content\":[{\"type\":\"text\",\"text\":" +
        json_quote(payload) + "}],\"isError\":" +
        (is_error ? "true" : "false") + "}";
    send_result(id, result);
}

static const char *chunked_handle_key(const std::string &name) {
    if (name == "move_units" || name == "attack_move" ||
        name == "attack_units" || name == "gather" ||
        name == "stop_units") return "handles";
    return nullptr;
}

static bool process_chunked_group_order(const Json &id, const std::string &name,
                                        const Json *args) {
    const char *key = chunked_handle_key(name);
    const Json *handles = key && args ? args->get(key) : nullptr;
    if (!handles || handles->type != Json::ARRAY ||
        handles->array.size() <= c3agent::MAX_COMMAND_HANDLES) return false;
    if (handles->array.size() > 4096) {
        send_tool_result(id,
            "{\"ok\":false,\"message\":\"At most 4096 handles are accepted per group order\"}",
            true);
        return true;
    }
    for (size_t i = 0; i < handles->array.size(); ++i) {
        if (handles->array[i].type != Json::NUMBER ||
            floor(handles->array[i].number) != handles->array[i].number ||
            handles->array[i].number <= 0 ||
            handles->array[i].number > INT32_MAX) {
            send_tool_result(id,
                "{\"ok\":false,\"message\":\"Every handle must be a positive 32-bit integer\"}",
                true);
            return true;
        }
    }
    std::ostringstream results;
    results << '[';
    size_t accepted = 0;
    size_t chunks = 0;
    bool all_ok = true;
    for (size_t offset = 0; offset < handles->array.size();
         offset += c3agent::MAX_COMMAND_HANDLES) {
        size_t end = offset + (size_t)c3agent::MAX_COMMAND_HANDLES;
        if (end > handles->array.size()) end = handles->array.size();
        Json chunk_args = *args;
        Json &chunk_handles = chunk_args.object[key];
        chunk_handles.array.assign(handles->array.begin() + offset,
                                   handles->array.begin() + end);
        c3agent::Command command = {};
        c3agent::Response response = {};
        PayloadKind payload = PAYLOAD_STATUS;
        std::string error;
        bool requested = build_tool_command(name, &chunk_args, &command,
                                             &payload, &error) &&
                         g_runtime.request(&command, &response, &error);
        bool ok = requested && response.error_code == c3agent::C3A_OK;
        if (chunks) results << ',';
        results << "{\"offset\":" << offset
                << ",\"count\":" << (end - offset)
                << ",\"ok\":" << (ok ? "true" : "false")
                << ",\"response\":";
        if (requested) {
            results << response_json(response, payload);
            accepted += response.accepted_handles;
        } else {
            results << "{\"ok\":false,\"message\":" << json_quote(error) << '}';
        }
        results << '}';
        ++chunks;
        if (!ok) { all_ok = false; break; }
    }
    results << ']';
    std::ostringstream payload;
    payload << "{\"ok\":" << (all_ok ? "true" : "false")
            << ",\"requested_handles\":" << handles->array.size()
            << ",\"chunks_executed\":" << chunks
            << ",\"accepted_handles\":" << accepted
            << ",\"results\":" << results.str() << '}';
    send_tool_result(id, payload.str(), !all_ok);
    return true;
}

static void process_request(const Json &request) {
    const Json *method = request.get("method");
    const Json *id = request.get("id");
    if (!method || method->type != Json::STRING) {
        if (id) send_error(id, -32600, "Invalid JSON-RPC request");
        return;
    }
    if (method->string == "notifications/initialized" ||
        method->string == "notifications/cancelled") return;
    if (!id) return;
    if (method->string == "initialize") {
        std::string protocol = "2024-11-05";
        const Json *params = request.get("params");
        const Json *requested = params ? params->get("protocolVersion") : nullptr;
        if (requested && requested->type == Json::STRING) protocol = requested->string;
        send_result(*id, "{\"protocolVersion\":" + json_quote(protocol) +
            ",\"capabilities\":{\"tools\":{\"listChanged\":false}},"
            "\"serverInfo\":{\"name\":\"c3agent\",\"version\":\"0.6.0\"},"
            "\"instructions\":\"Controls an already running Cossacks 3 live match without pausing it. Enable optimize_peasants once for continuous native economy management, submit dependent building sequences with queue_building, read macro_status and poll_events frequently, audit military upgrades, query territory_status near the peace border, and verify production through observe_queues. Handles can become stale as units die.\"}");
        return;
    }
    if (method->string == "ping") { send_result(*id, "{}"); return; }
    if (method->string == "tools/list") { send_result(*id, tools_json()); return; }
    if (method->string != "tools/call") {
        send_error(id, -32601, "Method not found");
        return;
    }
    const Json *params = request.get("params");
    const Json *name = params ? params->get("name") : nullptr;
    if (!name || name->type != Json::STRING) {
        send_error(id, -32602, "tools/call requires a tool name");
        return;
    }
    if (name->string == "execute_batch") {
        const Json *args = arguments_of(request);
        const Json *commands = args ? args->get("commands") : nullptr;
        if (!commands || commands->type != Json::ARRAY || commands->array.empty() ||
            commands->array.size() > 32) {
            send_tool_result(*id,
                "{\"ok\":false,\"message\":\"commands must contain 1..32 operations\"}", true);
            return;
        }
        bool stop_on_error = true;
        const Json *stop = args->get("stop_on_error");
        if (stop) {
            if (stop->type != Json::BOOL) {
                send_tool_result(*id,
                    "{\"ok\":false,\"message\":\"stop_on_error must be boolean\"}", true);
                return;
            }
            stop_on_error = stop->boolean;
        }
        std::ostringstream batch;
        batch << "{\"ok\":true,\"requested\":" << commands->array.size()
              << ",\"executed\":";
        std::ostringstream results;
        results << '[';
        size_t executed = 0;
        bool all_ok = true;
        for (size_t i = 0; i < commands->array.size(); ++i) {
            const Json &item = commands->array[i];
            const Json *inner_name = item.get("name");
            const Json *inner_args = item.get("arguments");
            std::string inner_error;
            c3agent::Command inner_command = {};
            c3agent::Response inner_response = {};
            PayloadKind inner_payload = PAYLOAD_STATUS;
            bool valid = item.type == Json::OBJECT && inner_name &&
                inner_name->type == Json::STRING && inner_name->string != "execute_batch" &&
                inner_args && inner_args->type == Json::OBJECT &&
                build_tool_command(inner_name->string, inner_args, &inner_command,
                                   &inner_payload, &inner_error);
            bool requested = valid &&
                g_runtime.request(&inner_command, &inner_response, &inner_error);
            bool ok = requested && inner_response.error_code == c3agent::C3A_OK;
            if (executed) results << ',';
            results << "{\"index\":" << i << ",\"name\":"
                    << json_quote(inner_name && inner_name->type == Json::STRING
                                      ? inner_name->string : "")
                    << ",\"ok\":" << (ok ? "true" : "false")
                    << ",\"response\":";
            if (requested) results << response_json(inner_response, inner_payload);
            else results << "{\"ok\":false,\"message\":" << json_quote(inner_error) << '}';
            results << '}';
            ++executed;
            if (!ok) {
                all_ok = false;
                if (stop_on_error) break;
            }
        }
        results << ']';
        batch << executed << ",\"stopped_early\":"
              << (executed < commands->array.size() ? "true" : "false")
              << ",\"results\":" << results.str() << '}';
        std::string payload = batch.str();
        if (!all_ok) payload.replace(6, 4, "false");
        send_tool_result(*id, payload, !all_ok);
        return;
    }
    if (process_chunked_group_order(*id, name->string, arguments_of(request)))
        return;
    c3agent::Command command = {};
    PayloadKind payload_kind = PAYLOAD_STATUS;
    std::string error;
    if (!build_tool_command(name->string, arguments_of(request), &command,
                            &payload_kind, &error)) {
        send_tool_result(*id, "{\"ok\":false,\"message\":" +
                         json_quote(error) + "}", true);
        return;
    }
    c3agent::Response response = {};
    if (!g_runtime.request(&command, &response, &error)) {
        send_tool_result(*id, "{\"ok\":false,\"message\":" +
                         json_quote(error) + "}", true);
        return;
    }
    bool is_error = response.error_code != c3agent::C3A_OK &&
                    name->string != "session_state";
    send_tool_result(*id, response_json(response, payload_kind), is_error);
}

static int run_stdio() {
    std::string line;
    while (std::getline(std::cin, line)) {
        if (line.empty()) continue;
        Json request;
        std::string error;
        JsonParser parser(line);
        if (!parser.parse(&request, &error) || request.type != Json::OBJECT) {
            send_error(nullptr, -32700, error.empty() ? "Parse error" : error);
            continue;
        }
        process_request(request);
    }
    return 0;
}

static int diagnose() {
    c3agent::Command command = {};
    command.type = c3agent::CMD_GET_STATUS;
    c3agent::Response response = {};
    std::string error;
    if (!g_runtime.request(&command, &response, &error)) {
        std::cout << "{\"ok\":false,\"message\":" << json_quote(error) << "}\n";
        return 1;
    }
    std::cout << response_json(response, PAYLOAD_STATUS) << '\n';
    return response.error_code == c3agent::C3A_OK ? 0 : 2;
}

static int probe_live_observation() {
    c3agent::Command status_command = {};
    status_command.type = c3agent::CMD_GET_STATUS;
    c3agent::Response status = {};
    std::string error;
    if (!g_runtime.request(&status_command, &status, &error)) {
        std::cout << "{\"ok\":false,\"message\":" << json_quote(error) << "}\n";
        return 1;
    }
    if (status.error_code != c3agent::C3A_OK) {
        std::cout << response_json(status, PAYLOAD_STATUS) << '\n';
        return 2;
    }
    c3agent::Command observe = {};
    observe.type = c3agent::CMD_OBSERVE;
    observe.scope = c3agent::SCOPE_OWN_AND_VISIBLE_ENEMIES;
    observe.limit = 32;
    c3agent::Response snapshot = {};
    if (!g_runtime.request(&observe, &snapshot, &error)) {
        std::cout << "{\"ok\":false,\"message\":" << json_quote(error) << "}\n";
        return 1;
    }
    std::cout << response_json(snapshot, PAYLOAD_UNITS) << '\n';
    return snapshot.error_code == c3agent::C3A_OK ? 0 : 3;
}

} // namespace

int main(int argc, char **argv) {
    SetConsoleOutputCP(CP_UTF8);
    SetConsoleCP(CP_UTF8);
    std::ios::sync_with_stdio(false);
    std::string error;
    if (!g_runtime.initialize(&error)) {
        fprintf(stderr, "c3agent: %s\n", error.c_str());
        if (argc > 1 && strcmp(argv[1], "--self-test") == 0) return 1;
    }
    if (argc > 1 && strcmp(argv[1], "--self-test") == 0) {
        if (resource_type("food") != 1 || resource_type("wood") != 2 ||
            resource_type("stone") != 3 || resource_type("gold") != 4 ||
            resource_type("iron") != 5 || resource_type("coal") != 6 ||
            resource_type("none") != -1) {
            std::cerr << "c3agent self-test FAILED: resource ID mapping\n";
            return 1;
        }
        std::cout << "c3agent self-test OK\n"
                  << "protocol=" << c3agent::PROTOCOL_VERSION << "\n"
                  << "command_size=" << sizeof(c3agent::Command) << "\n"
                  << "response_size=" << sizeof(c3agent::Response) << "\n"
                  << "controller=" << g_runtime.controller_path() << "\n";
        return 0;
    }
    if (argc > 1 && strcmp(argv[1], "--diagnose") == 0) return diagnose();
    if (argc > 1 && strcmp(argv[1], "--probe") == 0)
        return probe_live_observation();
    return run_stdio();
}
