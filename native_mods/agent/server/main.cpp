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
    PAYLOAD_OPTIONS
};

static std::string response_json(const c3agent::Response &response,
                                 PayloadKind payload_kind) {
    std::ostringstream out;
    out << "{\"ok\":" << (response.error_code == c3agent::C3A_OK ? "true" : "false")
        << ",\"error_code\":" << response.error_code
        << ",\"message\":" << json_quote(response.message)
        << ",\"process_id\":" << response.process_id
        << ",\"controller_state\":" << response.controller_state
        << ",\"project_mode\":" << response.project_mode
        << ",\"in_live_match\":" << (response.project_mode == 2 ? "true" : "false")
        << ",\"game_time\":" << response.game_time
        << ",\"player_handle\":" << response.player_handle
        << ",\"player_index\":" << response.player_index;
    if (payload_kind == PAYLOAD_UNITS || payload_kind == PAYLOAD_RESOURCES ||
        payload_kind == PAYLOAD_OPTIONS) {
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
                                  ? "options" : "units") << "\":[";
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
    } else if (response.accepted_handles || response.result_handle) {
        out << ",\"accepted_handles\":" << response.accepted_handles
            << ",\"result_handle\":" << response.result_handle;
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
              (c >= '0' && c <= '9') || c == '_')) return false;
    }
    return true;
}

static bool build_tool_command(const std::string &name, const Json *args,
                               c3agent::Command *command,
                               PayloadKind *payload_kind, std::string *error) {
    memset(command, 0, sizeof(*command));
    *payload_kind = PAYLOAD_STATUS;
    if (name == "session_state") {
        command->type = c3agent::CMD_GET_STATUS;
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
    if (name == "available_options") {
        command->type = c3agent::CMD_GET_OPTIONS;
        *payload_kind = PAYLOAD_OPTIONS;
        double handle = 0;
        if (!number_arg(args, "producer_handle", &handle, true, error) ||
            !_finite(handle) || handle <= 0 || handle > INT32_MAX ||
            floor(handle) != handle) {
            if (error->empty())
                *error = "producer_handle must be a positive 32-bit integer";
            return false;
        }
        command->handle_count = 1;
        command->handles[0] = (int32_t)handle;
        return true;
    }
    const char *handle_key = (name == "produce") ? "building_handles" :
                             (name == "build") ? "worker_handles" : "handles";
    if (!handles_arg(args, handle_key, command, error)) return false;
    double x = 0, z = 0, count = 0, target = 0;
    std::string sid;
    if (name == "move_units" || name == "attack_move" ||
        name == "gather" || name == "build") {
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
        if (!string_arg(args, "unit_sid", &sid, true, error) ||
            !number_arg(args, "count", &count, true, error)) return false;
        if (!valid_sid(sid)) {
            *error = "unit_sid must contain 1..63 ASCII letters, digits, or underscores";
            return false;
        }
        if (count < 1 || count > 1000 || floor(count) != count) {
            *error = "count must be an integer from 1 to 1000";
            return false;
        }
        command->amount = (int32_t)count;
        strncpy_s(command->sid, sizeof(command->sid), sid.c_str(), _TRUNCATE);
    } else if (name == "build") {
        command->type = c3agent::CMD_BUILD;
        if (!string_arg(args, "building_sid", &sid, true, error)) return false;
        if (!valid_sid(sid)) {
            *error = "building_sid must contain 1..63 ASCII letters, digits, or underscores";
            return false;
        }
        strncpy_s(command->sid, sizeof(command->sid), sid.c_str(), _TRUNCATE);
    } else if (name == "stop_units") command->type = c3agent::CMD_STOP;
    else { *error = "Unknown tool: " + name; return false; }
    return true;
}

static const char *tools_json() {
    return R"JSON({"tools":[
{"name":"session_state","description":"Connect to the running Cossacks 3 process and report whether a live match is controllable. The simulation is never paused.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"observe_units","description":"Read a paginated live snapshot. Enemy units are returned only while currently visible through fog of war. The game keeps running during observation.","inputSchema":{"type":"object","additionalProperties":false,"properties":{"scope":{"type":"string","enum":["own","visible_enemies","own_and_visible_enemies"],"default":"own_and_visible_enemies"},"offset":{"type":"integer","minimum":0,"default":0},"limit":{"type":"integer","minimum":1,"maximum":192,"default":192}}}},
{"name":"observe_resources","description":"Find currently fog-visible food, wood, stone, gold, iron, and coal nodes around a world position while the simulation keeps running.","inputSchema":{"type":"object","additionalProperties":false,"required":["x","z"],"properties":{"x":{"type":"number"},"z":{"type":"number"},"radius":{"type":"number","exclusiveMinimum":0,"maximum":500,"default":80},"offset":{"type":"integer","minimum":0,"default":0},"limit":{"type":"integer","minimum":1,"maximum":192,"default":192}}}},
{"name":"available_options","description":"List the normal build or production options, current access state, costs, and build time for one owned worker or production building.","inputSchema":{"type":"object","additionalProperties":false,"required":["producer_handle"],"properties":{"producer_handle":{"type":"integer","minimum":1}}}},
{"name":"move_units","description":"Issue a normal movement order to owned unit handles while the match continues.","inputSchema":{"type":"object","additionalProperties":false,"required":["handles","x","z"],"properties":{"handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"x":{"type":"number"},"z":{"type":"number"}}}},
{"name":"attack_move","description":"Issue an attack-move order to owned units at world coordinates.","inputSchema":{"type":"object","additionalProperties":false,"required":["handles","x","z"],"properties":{"handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"x":{"type":"number"},"z":{"type":"number"}}}},
{"name":"attack_units","description":"Order owned units to attack a currently valid enemy handle.","inputSchema":{"type":"object","additionalProperties":false,"required":["handles","target_handle"],"properties":{"handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"target_handle":{"type":"integer","minimum":1}}}},
{"name":"gather","description":"Order owned workers to find and gather a resource near world coordinates.","inputSchema":{"type":"object","additionalProperties":false,"required":["handles","resource","x","z"],"properties":{"handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"resource":{"type":"string","enum":["food","wood","stone","gold","iron","coal"]},"x":{"type":"number"},"z":{"type":"number"}}}},
{"name":"produce","description":"Queue units in owned production buildings using an internal SID such as peasant or pikeman.","inputSchema":{"type":"object","additionalProperties":false,"required":["building_handles","unit_sid","count"],"properties":{"building_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"unit_sid":{"type":"string","pattern":"^[A-Za-z0-9_]+$"},"count":{"type":"integer","minimum":1,"maximum":1000}}}},
{"name":"build","description":"Construct a building with owned workers using an internal building SID and world coordinates. Returns the new building handle when accepted.","inputSchema":{"type":"object","additionalProperties":false,"required":["worker_handles","building_sid","x","z"],"properties":{"worker_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"building_sid":{"type":"string","pattern":"^[A-Za-z0-9_]+$"},"x":{"type":"number"},"z":{"type":"number"}}}},
{"name":"stop_units","description":"Stop owned units and clear their active orders through the normal recorded command path.","inputSchema":{"type":"object","additionalProperties":false,"required":["handles"],"properties":{"handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}}}}}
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
            "\"serverInfo\":{\"name\":\"c3agent\",\"version\":\"0.1.0\"},"
            "\"instructions\":\"Controls an already running Cossacks 3 live match without pausing it. Observe before acting; handles can become stale as units die.\"}");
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
