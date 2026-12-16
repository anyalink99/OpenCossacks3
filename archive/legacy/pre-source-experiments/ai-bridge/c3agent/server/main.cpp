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
#include <set>
#include <sstream>
#include <string>
#include <vector>

#include "../../../native_mods/gui/injector.h"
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

static bool valid_utf8(const std::string &value) {
    int remaining = 0;
    for (size_t i = 0; i < value.size(); ++i) {
        unsigned char c = (unsigned char)value[i];
        if (!remaining) {
            if (c <= 0x7f) continue;
            if (c >= 0xc2 && c <= 0xdf) remaining = 1;
            else if (c >= 0xe0 && c <= 0xef) remaining = 2;
            else if (c >= 0xf0 && c <= 0xf4) remaining = 3;
            else return false;
        } else {
            if ((c & 0xc0) != 0x80) return false;
            --remaining;
        }
    }
    return remaining == 0;
}

static std::string localized_text_utf8(const std::string &value) {
    if (value.empty() || valid_utf8(value)) return value;
    int wide_size = MultiByteToWideChar(1251, 0, value.data(),
                                        (int)value.size(), nullptr, 0);
    if (wide_size <= 0) return std::string();
    std::vector<wchar_t> wide((size_t)wide_size);
    MultiByteToWideChar(1251, 0, value.data(), (int)value.size(),
                        wide.data(), wide_size);
    int utf8_size = WideCharToMultiByte(CP_UTF8, 0, wide.data(), wide_size,
                                        nullptr, 0, nullptr, nullptr);
    if (utf8_size <= 0) return std::string();
    std::string result((size_t)utf8_size, '\0');
    WideCharToMultiByte(CP_UTF8, 0, wide.data(), wide_size, &result[0],
                        utf8_size, nullptr, nullptr);
    return result;
}

static std::string json_quote(const std::string &raw_value) {
    const std::string value = localized_text_utf8(raw_value);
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

static std::string trace_file_path(const char *filename) {
    char temp[MAX_PATH] = {};
    if (!GetTempPathA(sizeof(temp), temp)) return std::string();
    char directory[MAX_PATH] = {};
    _snprintf_s(directory, sizeof(directory), _TRUNCATE,
                "%sc3agent-runtime", temp);
    CreateDirectoryA(directory, nullptr);
    char path[MAX_PATH] = {};
    _snprintf_s(path, sizeof(path), _TRUNCATE,
                "%s\\%s", directory, filename);
    return std::string(path);
}

static void trace_json(const char *filename, const std::string &fields) {
    std::string path = trace_file_path(filename);
    if (path.empty()) return;
    HANDLE mutex = CreateMutexA(nullptr, FALSE,
                                "Local\\C3AgentJsonlTraceWriter");
    if (mutex) WaitForSingleObject(mutex, 2000);
    FILE *file = nullptr;
    if (fopen_s(&file, path.c_str(), "ab") == 0 && file) {
        SYSTEMTIME now = {};
        GetLocalTime(&now);
        fprintf(file,
            "{\"timestamp\":\"%04u-%02u-%02uT%02u:%02u:%02u.%03u\",%s}\r\n",
            now.wYear, now.wMonth, now.wDay, now.wHour, now.wMinute,
            now.wSecond, now.wMilliseconds, fields.c_str());
        fclose(file);
    }
    if (mutex) {
        ReleaseMutex(mutex);
        CloseHandle(mutex);
    }
}

static void launch_trace_window(const char *title, const char *filename,
                                const char *color) {
    if (FindWindowA(nullptr, title)) return;
    std::string path = trace_file_path(filename);
    if (path.empty()) return;
    HANDLE file = CreateFileA(path.c_str(), FILE_APPEND_DATA,
                              FILE_SHARE_READ | FILE_SHARE_WRITE, nullptr,
                              OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file != INVALID_HANDLE_VALUE) CloseHandle(file);

    std::ostringstream command;
    command << "powershell.exe -NoLogo -NoProfile -NoExit -ExecutionPolicy Bypass "
            << "-Command \"$Host.UI.RawUI.WindowTitle='" << title
            << "'; $Host.UI.RawUI.ForegroundColor='" << color
            << "'; [Console]::OutputEncoding=[Text.UTF8Encoding]::new($false); "
            << "Write-Host 'Live JSONL: " << path << "'; "
            << "Get-Content -LiteralPath '" << path
            << "' -Encoding UTF8 -Tail 120 -Wait\"";
    std::string mutable_command = command.str();
    std::vector<char> buffer(mutable_command.begin(), mutable_command.end());
    buffer.push_back('\0');
    STARTUPINFOA startup = {};
    startup.cb = sizeof(startup);
    PROCESS_INFORMATION process = {};
    if (CreateProcessA(nullptr, buffer.data(), nullptr, nullptr, FALSE,
                       CREATE_NEW_CONSOLE, nullptr, nullptr,
                       &startup, &process)) {
        CloseHandle(process.hThread);
        CloseHandle(process.hProcess);
    }
}

static void ensure_trace_windows() {
    char disabled[8] = {};
    if (GetEnvironmentVariableA("C3AGENT_NO_TRACE_WINDOWS", disabled,
                                sizeof(disabled)) > 0) return;
    const char *commands_title = "C3Agent - Commands and Microcontroller";
    const char *observations_title = "C3Agent - Observations and Input";
    if (!FindWindowA(nullptr, commands_title) &&
        !FindWindowA(nullptr, observations_title)) {
        const char *files[] = { "commands.jsonl", "observations.jsonl" };
        for (size_t i = 0; i < 2; ++i) {
            std::string path = trace_file_path(files[i]);
            HANDLE file = CreateFileA(path.c_str(), GENERIC_WRITE,
                                      FILE_SHARE_READ | FILE_SHARE_WRITE,
                                      nullptr, CREATE_ALWAYS,
                                      FILE_ATTRIBUTE_NORMAL, nullptr);
            if (file != INVALID_HANDLE_VALUE) CloseHandle(file);
        }
    }
    launch_trace_window(commands_title,
                        "commands.jsonl", "Green");
    launch_trace_window(observations_title,
                        "observations.jsonl", "Cyan");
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
    BridgeRuntime() { InitializeCriticalSection(&lock_); }
    ~BridgeRuntime() { DeleteCriticalSection(&lock_); }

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
        EnterCriticalSection(&lock_);
        bool ok = ensure_connected(error);
        if (ok) {
            command->request_id = client_.next_request_id();
            ok = client_.request(*command, response);
            if (!ok) *error = client_.last_error();
        }
        LeaveCriticalSection(&lock_);
        return ok;
    }

    const char *controller_path() const { return controller_path_; }

private:
    char controller_path_[MAX_PATH] = {};
    char controller_basename_[MAX_PATH] = {};
    AgentClient client_;
    CRITICAL_SECTION lock_;
};

static BridgeRuntime g_runtime;

struct AssetLossTracker {
    bool initialized = false;
    int32_t player_handle = 0;
    float game_time = 0.0f;
    float active_until = 0.0f;
    int32_t peasants = 0;
    int32_t buildings = 0;
    int32_t mines = 0;
    int32_t lost_peasants = 0;
    int32_t lost_buildings = 0;
    int32_t lost_mines = 0;
};

static AssetLossTracker g_asset_loss;

static void update_asset_loss(c3agent::Response *response) {
    if (!response || response->project_mode != 2 || response->player_handle == 0 ||
        response->victory_state != 0) {
        g_asset_loss = AssetLossTracker();
        return;
    }
    bool reset = !g_asset_loss.initialized ||
        g_asset_loss.player_handle != response->player_handle ||
        response->game_time < g_asset_loss.game_time;
    int32_t strategic_buildings = response->owned_functional_buildings +
        response->owned_houses;
    if (!reset && response->game_time > g_asset_loss.game_time) {
        int32_t lost_peasants = g_asset_loss.peasants > response->total_peasants
            ? g_asset_loss.peasants - response->total_peasants : 0;
        int32_t lost_buildings = g_asset_loss.buildings > strategic_buildings
            ? g_asset_loss.buildings - strategic_buildings : 0;
        int32_t lost_mines = g_asset_loss.mines > response->owned_mines
            ? g_asset_loss.mines - response->owned_mines : 0;
        if (lost_peasants >= 3 || lost_buildings > 0 || lost_mines > 0) {
            g_asset_loss.lost_peasants = lost_peasants;
            g_asset_loss.lost_buildings = lost_buildings;
            g_asset_loss.lost_mines = lost_mines;
            g_asset_loss.active_until = response->game_time + 20.0f;
        }
    }
    g_asset_loss.initialized = true;
    g_asset_loss.player_handle = response->player_handle;
    g_asset_loss.game_time = response->game_time;
    g_asset_loss.peasants = response->total_peasants;
    g_asset_loss.buildings = strategic_buildings;
    g_asset_loss.mines = response->owned_mines;
    response->asset_loss_or_capture_active =
        response->game_time < g_asset_loss.active_until ? 1 : 0;
    if (response->asset_loss_or_capture_active) {
        response->recent_lost_peasants = g_asset_loss.lost_peasants;
        response->recent_lost_buildings = g_asset_loss.lost_buildings;
        response->recent_lost_mines = g_asset_loss.lost_mines;
    } else {
        response->recent_lost_peasants = 0;
        response->recent_lost_buildings = 0;
        response->recent_lost_mines = 0;
    }
}

enum PayloadKind {
    PAYLOAD_STATUS,
    PAYLOAD_SIMULATION,
    PAYLOAD_UNITS,
    PAYLOAD_RESOURCES,
    PAYLOAD_OPTIONS,
    PAYLOAD_UPGRADES,
    PAYLOAD_TRADE,
    PAYLOAD_MACRO,
    PAYLOAD_QUEUES,
    PAYLOAD_EVENTS,
    PAYLOAD_TERRITORY
};

static const char *command_type_name(uint32_t type) {
    switch (type) {
    case c3agent::CMD_GET_STATUS: return "get_status";
    case c3agent::CMD_OBSERVE: return "observe_units";
    case c3agent::CMD_MOVE: return "move";
    case c3agent::CMD_ATTACK: return "attack";
    case c3agent::CMD_ATTACK_MOVE: return "attack_move";
    case c3agent::CMD_GATHER: return "gather";
    case c3agent::CMD_PRODUCE: return "produce";
    case c3agent::CMD_BUILD: return "build";
    case c3agent::CMD_STOP: return "stop";
    case c3agent::CMD_OBSERVE_RESOURCES: return "observe_resources";
    case c3agent::CMD_GET_OPTIONS: return "available_options";
    case c3agent::CMD_TRADE: return "trade";
    case c3agent::CMD_SET_RALLY: return "set_rally";
    case c3agent::CMD_GET_UPGRADES: return "available_upgrades";
    case c3agent::CMD_RESEARCH: return "research";
    case c3agent::CMD_GET_MACRO_STATUS: return "macro_status";
    case c3agent::CMD_GET_QUEUES: return "observe_queues";
    case c3agent::CMD_BUILD_MINE: return "build_mine";
    case c3agent::CMD_FILL_MINE: return "fill_mine";
    case c3agent::CMD_BUILD_NEAR: return "build_near";
    case c3agent::CMD_GET_EVENTS: return "poll_events";
    case c3agent::CMD_GET_TERRITORY_STATUS: return "territory_status";
    case c3agent::CMD_ASSIST_CONSTRUCTION: return "assist_construction";
    case c3agent::CMD_CANCEL_PRODUCTION: return "cancel_production";
    case c3agent::CMD_GET_SIMULATION: return "simulation_status";
    case c3agent::CMD_SET_SIMULATION: return "set_simulation";
    case c3agent::CMD_START_SKIRMISH: return "start_skirmish";
    case c3agent::CMD_SET_PAUSE: return "set_pause";
    default: return "unknown";
    }
}

static bool is_observation_command(uint32_t type) {
    return type == c3agent::CMD_GET_STATUS ||
           type == c3agent::CMD_OBSERVE ||
           type == c3agent::CMD_OBSERVE_RESOURCES ||
           type == c3agent::CMD_GET_OPTIONS ||
           type == c3agent::CMD_GET_UPGRADES ||
           type == c3agent::CMD_GET_MACRO_STATUS ||
           type == c3agent::CMD_GET_QUEUES ||
           type == c3agent::CMD_GET_EVENTS ||
           type == c3agent::CMD_GET_TERRITORY_STATUS ||
           type == c3agent::CMD_GET_SIMULATION;
}

static bool is_observation_tool(const std::string &name) {
    return name == "session_state" || name == "macro_status" ||
           name == "simulation_status" || name == "poll_events" ||
           name == "observe_units" || name == "observe_resources" ||
           name == "available_options" || name == "available_upgrades" ||
           name == "observe_queues" || name == "territory_status" ||
           name == "economy_micro_status";
}

static void trace_native_command(const c3agent::Command &command,
                                 const char *source,
                                 const char *direction) {
    std::ostringstream fields;
    fields << "\"source\":" << json_quote(source)
           << ",\"direction\":" << json_quote(direction)
           << ",\"command\":" << json_quote(command_type_name(command.type))
           << ",\"request_id\":" << command.request_id
           << ",\"handle_count\":" << command.handle_count
           << ",\"handles\":[";
    for (uint32_t i = 0; i < command.handle_count; ++i) {
        if (i) fields << ',';
        fields << command.handles[i];
    }
    fields << "],\"target_handle\":" << command.target_handle
           << ",\"sid\":" << json_quote(command.sid)
           << ",\"amount\":" << command.amount
           << ",\"resource_type\":" << command.resource_type
           << ",\"position\":{\"x\":" << command.x
           << ",\"z\":" << command.z << "}"
           << ",\"radius\":" << command.radius
           << ",\"scope\":" << command.scope
           << ",\"offset\":" << command.offset
           << ",\"limit\":" << command.limit;
    trace_json(is_observation_command(command.type)
                   ? "observations.jsonl" : "commands.jsonl",
               fields.str());
}

static const char *resource_name(int type) {
    static const char *names[] = {
        "none", "food", "wood", "stone", "gold", "iron", "coal"
    };
    return type >= 1 && type <= 6 ? names[type] : "none";
}

static int country_id_from_sid(const std::string &sid) {
    static const char *countries[] = {
        "aus", "fra", "eng", "spa", "rus", "ukr", "pol", "swe",
        "pru", "ven", "tur", "alg", "mis", "net", "den", "por",
        "pie", "sax", "bav", "hun", "swi", "sco", "tat", "lit"
    };
    for (int i = 0; i < 24; ++i)
        if (_stricmp(sid.c_str(), countries[i]) == 0) return i;
    return -1;
}

static int difficulty_id(const std::string &name) {
    static const char *names[] = {
        "easy", "normal", "hard", "very_hard", "impossible"
    };
    for (int i = 0; i < 5; ++i)
        if (name == names[i]) return i;
    return -1;
}

static int map_size_id(const std::string &name) {
    if (name == "small") return 0;
    if (name == "medium") return 1;
    if (name == "large") return 2;
    if (name == "tiny") return 3;
    return -1;
}

static int peace_time_id(int minutes) {
    switch (minutes) {
    case 0: return 0;
    case 10: return 1;
    case 15: return 11;
    case 20: return 2;
    case 30: return 3;
    case 45: return 4;
    case 60: return 5;
    case 90: return 6;
    case 120: return 7;
    case 180: return 8;
    case 240: return 9;
    default: return -1;
    }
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

static const char *alarm_category_name(int id) {
    switch (id) {
    case 1: return "combat_contact";
    case 2: return "capture_contact";
    case 3: return "own_asset_under_attack";
    case 4: return "own_asset_captured";
    default: return "none";
    }
}

static const char *structure_class_name(uint32_t flags) {
    if (!(flags & c3agent::UNIT_BUILDING)) return "not_a_structure";
    if (flags & c3agent::UNIT_STRUCTURE_HOUSE) return "house";
    if (flags & c3agent::UNIT_STRUCTURE_GATE) return "gate";
    if (flags & c3agent::UNIT_STRUCTURE_WALL) return "wall";
    if (flags & c3agent::UNIT_STRUCTURE_FIELD) return "field";
    return "functional_building";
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

static bool populate_approaching_enemy_from_units(
        c3agent::Response *events,
        const c3agent::UnitState *own_units, size_t own_count,
        const c3agent::UnitState *enemy_units, size_t enemy_count,
        bool scan_complete) {
    if (!events) return false;
    events->approaching_enemy_units = 0;
    events->approaching_enemy_x = 0.0f;
    events->approaching_enemy_z = 0.0f;
    events->approaching_enemy_distance = 0.0f;
    events->approaching_enemy_direct_attack = 0;
    events->approaching_enemy_scan_complete = 0;

    const c3agent::UnitState *base = nullptr;
    std::map<int32_t, const c3agent::UnitState*> owned;
    for (size_t i = 0; i < own_count; ++i) {
        const c3agent::UnitState &unit = own_units[i];
        owned[unit.handle] = &unit;
        bool completed_building =
            (unit.flags & c3agent::UNIT_BUILDING) &&
            (unit.flags & c3agent::UNIT_BUILT);
        if (!completed_building) continue;
        if (!base || (unit.usage == 3 && base->usage != 3))
            base = &unit; // prefer the first gc_obj_usage_center
    }
    if (!base) return false;

    float nearest_sq = 0.0f;
    for (size_t i = 0; i < enemy_count; ++i) {
        const c3agent::UnitState &unit = enemy_units[i];
        if (!(unit.flags & c3agent::UNIT_ENEMY) ||
            (unit.flags & c3agent::UNIT_BUILDING) || unit.usage == 23)
            continue; // buildings and Peasants are not an approaching army

        float dx = unit.x - base->x;
        float dz = unit.z - base->z;
        float current_sq = dx * dx + dz * dz;
        bool moving_toward = false;
        bool direct_attack = false;
        float destination_x = unit.order_x;
        float destination_z = unit.order_z;
        bool has_destination = unit.order_type == 1 || // move
            unit.order_type == 5 ||                    // patrol
            unit.order_type == 6 ||                    // attack point
            unit.order_type == 7;                      // continue attack point

        if (unit.order_type == 2) { // attack object
            std::map<int32_t, const c3agent::UnitState*>::const_iterator target =
                owned.find(unit.order_target);
            if (target != owned.end()) {
                destination_x = target->second->x;
                destination_z = target->second->z;
                has_destination = true;
                direct_attack = true;
            }
        }
        if (has_destination) {
            float target_dx = destination_x - base->x;
            float target_dz = destination_z - base->z;
            float destination_sq = target_dx * target_dx + target_dz * target_dz;
            moving_toward = direct_attack || destination_sq + 25.0f < current_sq;
        }
        if (!moving_toward) continue;

        ++events->approaching_enemy_units;
        if (direct_attack) events->approaching_enemy_direct_attack = 1;
        if (nearest_sq == 0.0f || current_sq < nearest_sq) {
            nearest_sq = current_sq;
            events->approaching_enemy_x = unit.x;
            events->approaching_enemy_z = unit.z;
        }
    }
    if (nearest_sq > 0.0f)
        events->approaching_enemy_distance = sqrtf(nearest_sq);
    events->approaching_enemy_scan_complete = scan_complete ? 1 : 0;
    return true;
}

static bool populate_approaching_enemy(
        c3agent::Response *events,
        const c3agent::Response &own,
        const c3agent::Response &enemies) {
    bool complete = own.total_units <= own.returned_units &&
        enemies.total_units <= enemies.returned_units;
    return populate_approaching_enemy_from_units(
        events, own.units, own.returned_units,
        enemies.units, enemies.returned_units, complete);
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
        << ",\"player_index\":" << response.player_index
        << ",\"simulation\":{\"monotonic_time_ms\":" << response.monotonic_time_ms
        << ",\"engine_speed_multiplier\":" << response.engine_speed_multiplier
        << ",\"requested_speed_multiplier\":" << response.requested_speed_multiplier
        << ",\"achieved_speed_multiplier\":" << response.achieved_speed_multiplier
        << ",\"efficiency\":"
        << (response.requested_speed_multiplier > 0.0f
                ? response.achieved_speed_multiplier /
                      response.requested_speed_multiplier
                : 0.0f)
        << ",\"control_active\":"
        << (response.simulation_control_active ? "true" : "false")
        << ",\"background_progress\":"
        << (response.background_progress_enabled ? "true" : "false")
        << ",\"paused\":"
        << (response.progressing_paused ? "true" : "false")
        << ",\"cadencer_active\":"
        << (response.cadencer_active ? "true" : "false")
        << ",\"cadencer_progress_depth\":"
        << response.cadencer_progress_depth
        << ",\"window_minimized\":"
        << (response.window_minimized ? "true" : "false")
        << ",\"background_progress_stalled\":"
        << (response.background_progress_stalled ? "true" : "false")
        << ",\"background_stall_duration_ms\":"
        << response.background_stall_duration_ms
        << ",\"window_foreground\":"
        << (response.window_foreground ? "true" : "false") << '}';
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
            << ",\"own_structures_total\":" << response.owned_buildings
            << ",\"own_structures\":{\"functional_buildings\":" << response.owned_functional_buildings
            << ",\"houses\":" << response.owned_houses
            << ",\"walls\":" << response.owned_walls
            << ",\"gates\":" << response.owned_gates
            << ",\"fields\":" << response.owned_fields << "}"
            << ",\"visible_enemy_units\":" << response.visible_enemy_units
            << ",\"visible_enemy_buildings\":" << response.visible_enemy_buildings
            << ",\"visible_enemy_structures_total\":" << response.visible_enemy_buildings
            << ",\"visible_enemy_structures\":{\"functional_buildings\":" << response.visible_enemy_functional_buildings
            << ",\"houses\":" << response.visible_enemy_houses
            << ",\"walls\":" << response.visible_enemy_walls
            << ",\"gates\":" << response.visible_enemy_gates
            << ",\"fields\":" << response.visible_enemy_fields << "}}"
            << ",\"mines\":{\"count\":" << response.owned_mines
            << ",\"workers_inside\":" << response.mine_workers
            << ",\"capacity\":" << response.mine_capacity
            << ",\"free_slots\":" << (response.mine_capacity - response.mine_workers)
            << "},\"hazards\":{\"famine\":" << (response.famine ? "true" : "false")
            << ",\"mercenary_rebellion\":" << (response.rebellion ? "true" : "false")
            << ",\"under_attack\":"
            << ((response.last_attack_time > response.event_clock &&
                 (response.alarm_event == 3 || response.alarm_event == 4)) ? "true" : "false")
            << ",\"asset_loss_or_capture\":"
            << (response.asset_loss_or_capture_active ? "true" : "false")
            << "},\"recent_asset_loss\":{\"peasants\":"
            << response.recent_lost_peasants
            << ",\"buildings\":" << response.recent_lost_buildings
            << ",\"mines\":" << response.recent_lost_mines
            << ",\"cause\":\"capture_or_destruction_requires_observation\"}"
            << ",\"peace\":{\"active\":" << (response.peace_mode ? "true" : "false")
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
        if (response.asset_loss_or_capture_active) {
            if (alert) out << ',';
            out << json_quote("assets_lost_or_captured_defend_recapture_or_rebuild");
            alert = true;
        }
        if (response.background_progress_stalled) {
            if (alert) out << ',';
            out << json_quote("background_progress_stalled_focus_game_or_disable_control");
            alert = true;
        }
        if (response.last_attack_time > response.event_clock &&
            (response.alarm_event == 3 || response.alarm_event == 4)) {
            if (alert) out << ','; out << json_quote("under_attack_or_being_captured");
            alert = true;
        } else if (response.last_attack_time > response.event_clock &&
                   (response.alarm_event == 1 || response.alarm_event == 2)) {
            if (alert) out << ',';
            out << json_quote("combat_or_capture_contact_observe_alarm_position");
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
            << ",\"snapshot_generation\":" << response.snapshot_generation
            << ",\"page_atomic\":true"
            << ",\"next_page_requires_same_generation\":true"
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
                << ",\"structure_class\":" << json_quote(structure_class_name(u.flags))
                << ",\"built\":" << ((u.flags & c3agent::UNIT_BUILT) ? "true" : "false")
                << ",\"hp\":" << u.hp << ",\"max_hp\":" << u.max_hp
                << ",\"build_progress\":" << u.build_progress
                << ",\"position\":{\"x\":" << u.x << ",\"y\":" << u.y << ",\"z\":" << u.z << "}"
                << ",\"state\":" << json_quote(u.state)
                << ",\"order\":{\"type\":" << u.order_type
                << ",\"target_handle\":" << u.order_target
                << ",\"resource_type\":" << u.order_resource_type
                << ",\"activity\":" << u.activity
                << ",\"x\":" << u.order_x << ",\"z\":" << u.order_z << '}';
            if (u.usage == 7) {
                out << ",\"mine\":{\"inside\":" << u.inside_count
                    << ",\"capacity\":" << u.inside_capacity
                    << ",\"reserved\":" << u.inside_reserved << '}';
            }
            out << '}';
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
        bool combat_contact = active_alarm &&
            (response.alarm_event == 1 || response.alarm_event == 2);
        bool approaching_enemy = response.approaching_enemy_units > 0 &&
            (response.approaching_enemy_units >= 3 ||
             response.approaching_enemy_direct_attack ||
             response.approaching_enemy_distance <= 35.0f);
        out << ",\"persistent_hazards\":{\"famine\":"
            << (response.famine ? "true" : "false")
            << ",\"mercenary_rebellion\":" << (response.rebellion ? "true" : "false")
            << ",\"under_attack_or_capture\":" << (under_attack ? "true" : "false")
            << ",\"combat_or_capture_contact\":" << (combat_contact ? "true" : "false")
            << ",\"enemy_army_approaching\":" << (approaching_enemy ? "true" : "false")
            << ",\"asset_loss_or_capture\":"
            << (response.asset_loss_or_capture_active ? "true" : "false")
            << ",\"background_progress_stalled\":"
            << (response.background_progress_stalled ? "true" : "false")
            << "},\"peace\":{\"active\":" << (response.peace_mode ? "true" : "false")
            << ",\"seconds_remaining\":" << response.peace_time_remaining
            << "},\"latest_alarm\":{\"active\":" << (active_alarm ? "true" : "false")
            << ",\"event\":" << json_quote(alarm_event_name(response.alarm_event))
            << ",\"category\":" << json_quote(alarm_category_name(response.alarm_event))
            << ",\"event_id\":" << response.alarm_event
            << ",\"position\":{\"x\":" << response.alarm_x << ",\"z\":" << response.alarm_z << "}"
            << ",\"seconds_remaining\":"
            << (active_alarm ? response.last_attack_time - response.event_clock : 0) << '}'
            << ",\"approaching_enemy_army\":{\"active\":"
            << (approaching_enemy ? "true" : "false")
            << ",\"scan_complete\":"
            << (response.approaching_enemy_scan_complete ? "true" : "false")
            << ",\"visible_units_moving_toward_base\":"
            << response.approaching_enemy_units
            << ",\"nearest_position\":{\"x\":" << response.approaching_enemy_x
            << ",\"z\":" << response.approaching_enemy_z << "}"
            << ",\"distance_to_base\":" << response.approaching_enemy_distance
            << ",\"direct_attack_order\":"
            << (response.approaching_enemy_direct_attack ? "true" : "false") << '}'
            << ",\"recent_asset_loss\":{\"peasants\":"
            << response.recent_lost_peasants
            << ",\"buildings\":" << response.recent_lost_buildings
            << ",\"mines\":" << response.recent_lost_mines
            << ",\"cause\":\"capture_or_destruction_requires_observation\"}"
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

static PayloadKind payload_for_command(uint32_t type) {
    switch (type) {
    case c3agent::CMD_GET_SIMULATION: return PAYLOAD_SIMULATION;
    case c3agent::CMD_OBSERVE: return PAYLOAD_UNITS;
    case c3agent::CMD_OBSERVE_RESOURCES: return PAYLOAD_RESOURCES;
    case c3agent::CMD_GET_OPTIONS: return PAYLOAD_OPTIONS;
    case c3agent::CMD_GET_UPGRADES: return PAYLOAD_UPGRADES;
    case c3agent::CMD_GET_MACRO_STATUS: return PAYLOAD_MACRO;
    case c3agent::CMD_GET_QUEUES: return PAYLOAD_QUEUES;
    case c3agent::CMD_GET_EVENTS: return PAYLOAD_EVENTS;
    case c3agent::CMD_GET_TERRITORY_STATUS: return PAYLOAD_TERRITORY;
    default: return PAYLOAD_STATUS;
    }
}

static void trace_native_response(const c3agent::Command &command,
                                  const c3agent::Response &response,
                                  const char *source) {
    std::ostringstream fields;
    fields << "\"source\":" << json_quote(source)
           << ",\"direction\":\"game_to_controller\""
           << ",\"command\":" << json_quote(command_type_name(command.type))
           << ",\"request_id\":" << command.request_id;
    if (is_observation_command(command.type)) {
        fields << ",\"response\":"
               << response_json(response, payload_for_command(command.type));
        trace_json("observations.jsonl", fields.str());
    } else {
        fields << ",\"ok\":"
               << (response.error_code == c3agent::C3A_OK ? "true" : "false")
               << ",\"error_code\":" << response.error_code
               << ",\"accepted_handles\":" << response.accepted_handles
               << ",\"result_handle\":" << response.result_handle
               << ",\"result_code\":" << response.result_code
               << ",\"message\":" << json_quote(response.message);
        trace_json("commands.jsonl", fields.str());
    }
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

struct MicroPolicy {
    int food_workers = 20;
    int wood_percent = 80;
    int max_builders = 25;
    int default_resource = 2;
};

enum WorkerMode {
    WORKER_MODE_FREE = 0,
    WORKER_MODE_ECONOMIC = 1,
};

enum PlanAction {
    PLAN_BUILD = 1,
    PLAN_RESEARCH = 2,
    PLAN_PRODUCE = 3,
    PLAN_SET_RALLY = 4,
};

enum PlanState {
    PLAN_PENDING = 0,
    PLAN_RUNNING = 1,
    PLAN_DONE = 2,
};

struct PlanStep {
    std::string id;
    std::vector<std::string> after;
    PlanAction action = PLAN_BUILD;
    PlanState state = PLAN_PENDING;
    std::string building_sid;
    std::string building_step_id;
    std::string item_sid;
    std::string near_building_sid;
    std::string near_step_id;
    int count = 1;
    int builders = 25;
    bool infinite = false;
    bool has_position = false;
    float x = 0;
    float z = 0;
    int resource_type = 0;
    int32_t active_handle = 0;
};

static float distance_squared(float ax, float az, float bx, float bz) {
    float dx = ax - bx, dz = az - bz;
    return dx * dx + dz * dz;
}

static void micro_log(const std::string &message) {
    char temp[MAX_PATH] = {};
    if (!GetTempPathA(sizeof(temp), temp)) return;
    char path[MAX_PATH] = {};
    _snprintf_s(path, sizeof(path), _TRUNCATE,
                "%sc3agent-runtime\\c3micro.log", temp);
    FILE *file = nullptr;
    if (fopen_s(&file, path, "ab") != 0 || !file) return;
    SYSTEMTIME now = {};
    GetLocalTime(&now);
    fprintf(file, "[%04u-%02u-%02u %02u:%02u:%02u] %s\r\n",
            now.wYear, now.wMonth, now.wDay, now.wHour, now.wMinute,
            now.wSecond, message.c_str());
    fclose(file);
}

class ExternalMicrocontroller {
public:
    ExternalMicrocontroller() {
        InitializeCriticalSection(&lock_);
        stop_event_ = CreateEventA(nullptr, TRUE, FALSE, nullptr);
        wake_event_ = CreateEventA(nullptr, FALSE, FALSE, nullptr);
    }

    ~ExternalMicrocontroller() {
        if (stop_event_) SetEvent(stop_event_);
        if (wake_event_) SetEvent(wake_event_);
        if (thread_) {
            WaitForSingleObject(thread_, 5000);
            CloseHandle(thread_);
        }
        if (wake_event_) CloseHandle(wake_event_);
        if (stop_event_) CloseHandle(stop_event_);
        DeleteCriticalSection(&lock_);
    }

    void configure(const MicroPolicy &policy, WorkerMode mode, bool run_once) {
        EnterCriticalSection(&lock_);
        policy_ = policy;
        worker_mode_ = mode;
        pending_once_ = run_once;
        last_error_.clear();
        LeaveCriticalSection(&lock_);
        ensure_thread();
        SetEvent(wake_event_);
        micro_log(mode == WORKER_MODE_ECONOMIC
            ? "worker mode changed to economic"
            : "worker mode changed to free");
    }

    void stop() {
        EnterCriticalSection(&lock_);
        worker_mode_ = WORKER_MODE_FREE;
        pending_once_ = false;
        LeaveCriticalSection(&lock_);
        micro_log("worker mode changed to free");
    }

    bool enqueue(const std::string &sid, int count, std::string *error) {
        std::vector<PlanStep> steps;
        std::string previous;
        EnterCriticalSection(&lock_);
        for (size_t i = plan_.size(); i > 0; --i) {
            if (plan_[i - 1].state != PLAN_DONE) {
                previous = plan_[i - 1].id;
                break;
            }
        }
        LeaveCriticalSection(&lock_);
        for (int i = 0; i < count; ++i) {
            PlanStep step;
            std::ostringstream id;
            EnterCriticalSection(&lock_);
            uint64_t generated = next_generated_id_++;
            LeaveCriticalSection(&lock_);
            id << "queued_build_" << generated;
            step.id = id.str();
            step.action = PLAN_BUILD;
            step.building_sid = sid;
            if (!previous.empty()) step.after.push_back(previous);
            previous = step.id;
            steps.push_back(step);
        }
        return enqueue_steps(steps, error);
    }

    bool enqueue_steps(const std::vector<PlanStep> &steps,
                       std::string *error) {
        EnterCriticalSection(&lock_);
        if (plan_.size() + steps.size() > 256) {
            LeaveCriticalSection(&lock_);
            *error = "Execution plan is limited to 256 queued steps";
            return false;
        }
        std::set<std::string> ids;
        for (size_t i = 0; i < plan_.size(); ++i) ids.insert(plan_[i].id);
        for (size_t i = 0; i < steps.size(); ++i) {
            if (steps[i].id.empty() || ids.find(steps[i].id) != ids.end()) {
                LeaveCriticalSection(&lock_);
                *error = "Every plan step id must be non-empty and unique";
                return false;
            }
            ids.insert(steps[i].id);
        }
        for (size_t i = 0; i < steps.size(); ++i) {
            for (size_t j = 0; j < steps[i].after.size(); ++j) {
                if (steps[i].after[j] == steps[i].id ||
                    ids.find(steps[i].after[j]) == ids.end()) {
                    LeaveCriticalSection(&lock_);
                    *error = "Every after dependency must reference another known step id";
                    return false;
                }
            }
            if ((!steps[i].building_step_id.empty() &&
                 ids.find(steps[i].building_step_id) == ids.end()) ||
                (!steps[i].near_step_id.empty() &&
                 ids.find(steps[i].near_step_id) == ids.end())) {
                LeaveCriticalSection(&lock_);
                *error = "building_step_id and near_step_id must reference known step ids";
                return false;
            }
            for (int reference_kind = 0; reference_kind < 2; ++reference_kind) {
                const std::string &reference = reference_kind == 0
                    ? steps[i].building_step_id : steps[i].near_step_id;
                if (reference.empty()) continue;
                bool is_build = false;
                for (size_t p = 0; p < plan_.size(); ++p)
                    if (plan_[p].id == reference) {
                        is_build = plan_[p].action == PLAN_BUILD; break;
                    }
                for (size_t p = 0; p < steps.size(); ++p)
                    if (steps[p].id == reference) {
                        is_build = steps[p].action == PLAN_BUILD; break;
                    }
                if (!is_build) {
                    LeaveCriticalSection(&lock_);
                    *error = "building_step_id and near_step_id must reference build actions";
                    return false;
                }
            }
        }
        plan_.insert(plan_.end(), steps.begin(), steps.end());
        LeaveCriticalSection(&lock_);
        ensure_thread();
        SetEvent(wake_event_);
        return true;
    }

    void clear_queue() {
        EnterCriticalSection(&lock_);
        plan_.clear();
        LeaveCriticalSection(&lock_);
    }

    std::string status_json(const char *message = "External microcontroller status") {
        EnterCriticalSection(&lock_);
        std::ostringstream out;
        out << "{\"ok\":true,\"message\":" << json_quote(message)
            << ",\"microcontroller\":{\"architecture\":\"external_process\""
            << ",\"worker_mode\":" << json_quote(
                worker_mode_ == WORKER_MODE_ECONOMIC ? "economic" : "free")
            << ",\"enabled\":" << (worker_mode_ == WORKER_MODE_ECONOMIC ? "true" : "false")
            << ",\"food_target\":" << policy_.food_workers
            << ",\"default_resource\":" << json_quote(resource_name(policy_.default_resource))
            << ",\"queued_steps\":";
        size_t queued = 0, running = 0, completed = 0;
        for (size_t i = 0; i < plan_.size(); ++i) {
            if (plan_[i].state == PLAN_DONE) ++completed;
            else {
                ++queued;
                if (plan_[i].state == PLAN_RUNNING) ++running;
            }
        }
        out << queued << ",\"running_steps\":" << running
            << ",\"completed_steps\":" << completed
            << ",\"last_reassigned\":" << last_reassigned_
            << ",\"last_game_time\":" << last_game_time_
            << ",\"cycles\":" << cycles_
            << ",\"last_error\":" << json_quote(last_error_)
            << ",\"steps\":[";
        bool first = true;
        for (size_t i = 0; i < plan_.size(); ++i) {
            const PlanStep &step = plan_[i];
            if (step.state == PLAN_DONE) continue;
            if (!first) out << ',';
            first = false;
            const char *action = step.action == PLAN_BUILD ? "build" :
                step.action == PLAN_RESEARCH ? "research" :
                step.action == PLAN_PRODUCE ? "produce" : "set_rally";
            out << "{\"id\":" << json_quote(step.id)
                << ",\"action\":" << json_quote(action)
                << ",\"state\":" << json_quote(
                    step.state == PLAN_RUNNING ? "running" : "pending")
                << ",\"building_sid\":" << json_quote(step.building_sid)
                << ",\"building_step_id\":" << json_quote(step.building_step_id)
                << ",\"item_sid\":" << json_quote(step.item_sid)
                << ",\"builders\":" << step.builders
                << ",\"near_building_sid\":" << json_quote(step.near_building_sid)
                << ",\"near_step_id\":" << json_quote(step.near_step_id)
                << ",\"resource\":" << json_quote(resource_name(step.resource_type))
                << ",\"after\":[";
            for (size_t d = 0; d < step.after.size(); ++d) {
                if (d) out << ',';
                out << json_quote(step.after[d]);
            }
            out << ']'
                << ",\"active_handle\":" << step.active_handle << '}';
        }
        out << "]}}";
        std::string result = out.str();
        LeaveCriticalSection(&lock_);
        return result;
    }

private:
    CRITICAL_SECTION lock_;
    HANDLE stop_event_ = nullptr;
    HANDLE wake_event_ = nullptr;
    HANDLE thread_ = nullptr;
    MicroPolicy policy_;
    WorkerMode worker_mode_ = WORKER_MODE_FREE;
    bool pending_once_ = false;
    std::vector<PlanStep> plan_;
    uint64_t next_generated_id_ = 1;
    int last_reassigned_ = 0;
    float last_game_time_ = 0;
    uint64_t cycles_ = 0;
    std::string last_error_;

    bool has_unfinished_plan_locked() const {
        for (size_t i = 0; i < plan_.size(); ++i)
            if (plan_[i].state != PLAN_DONE) return true;
        return false;
    }

    int planned_builder_limit(int32_t building_handle, int fallback) {
        EnterCriticalSection(&lock_);
        for (size_t i = 0; i < plan_.size(); ++i)
            if (plan_[i].action == PLAN_BUILD &&
                plan_[i].active_handle == building_handle &&
                plan_[i].state != PLAN_DONE) {
                int result = plan_[i].builders;
                LeaveCriticalSection(&lock_);
                return result;
            }
        LeaveCriticalSection(&lock_);
        return fallback;
    }

    static DWORD WINAPI thread_entry(void *context) {
        static_cast<ExternalMicrocontroller*>(context)->thread_loop();
        return 0;
    }

    void ensure_thread() {
        EnterCriticalSection(&lock_);
        if (!thread_) thread_ = CreateThread(nullptr, 0, thread_entry,
                                             this, 0, nullptr);
        LeaveCriticalSection(&lock_);
    }

    void thread_loop() {
        HANDLE events[2] = { stop_event_, wake_event_ };
        for (;;) {
            DWORD wait = WaitForMultipleObjects(2, events, FALSE, 3000);
            if (wait == WAIT_OBJECT_0) return;
            bool should_run = false;
            EnterCriticalSection(&lock_);
            should_run = worker_mode_ == WORKER_MODE_ECONOMIC ||
                         pending_once_ || has_unfinished_plan_locked();
            LeaveCriticalSection(&lock_);
            if (should_run) run_cycle();
        }
    }

    bool request(c3agent::Command *command, c3agent::Response *response,
                 std::string *error) {
        trace_native_command(*command, "microcontroller", "controller_to_game");
        if (!g_runtime.request(command, response, error)) {
            trace_json(is_observation_command(command->type)
                           ? "observations.jsonl" : "commands.jsonl",
                "\"source\":\"microcontroller\",\"direction\":\"bridge_error\","
                "\"command\":" + json_quote(command_type_name(command->type)) +
                ",\"message\":" + json_quote(*error));
            return false;
        }
        trace_native_response(*command, *response, "microcontroller");
        if (response->error_code != c3agent::C3A_OK) {
            *error = response->message;
            return false;
        }
        return true;
    }

    bool observe_world(std::vector<c3agent::UnitState> *units,
                       c3agent::Response *summary, std::string *error) {
        uint32_t offset = 0;
        uint64_t generation = 0;
        uint32_t total = 0;
        for (int page = 0; page < 32; ++page) {
            c3agent::Command command = {};
            command.type = c3agent::CMD_OBSERVE;
            command.scope = c3agent::SCOPE_OWN_AND_VISIBLE_ENEMIES;
            command.offset = offset;
            command.limit = c3agent::MAX_RESPONSE_UNITS;
            c3agent::Response response = {};
            if (!request(&command, &response, error)) return false;
            if (page == 0) {
                *summary = response;
                generation = response.snapshot_generation;
                total = response.total_units;
            } else if (response.snapshot_generation != generation ||
                       response.total_units != total) {
                *error = "World changed during paginated observation; retry from a fresh snapshot";
                return false;
            }
            units->insert(units->end(), response.units,
                          response.units + response.returned_units);
            offset += response.returned_units;
            if (!response.returned_units || offset >= response.total_units) break;
        }
        return true;
    }

    bool observe_resources(float x, float z, float radius,
                           std::vector<c3agent::UnitState> *resources,
                           std::string *error) {
        uint32_t offset = 0;
        uint64_t generation = 0;
        uint32_t total = 0;
        for (int page = 0; page < 8; ++page) {
            c3agent::Command command = {};
            command.type = c3agent::CMD_OBSERVE_RESOURCES;
            command.x = x; command.z = z; command.radius = radius;
            command.offset = offset;
            command.limit = c3agent::MAX_RESPONSE_UNITS;
            c3agent::Response response = {};
            if (!request(&command, &response, error)) return false;
            if (page == 0) {
                generation = response.snapshot_generation;
                total = response.total_units;
            } else if (response.snapshot_generation != generation ||
                       response.total_units != total) {
                *error = "Resources changed during paginated observation; retry from a fresh snapshot";
                return false;
            }
            resources->insert(resources->end(), response.units,
                              response.units + response.returned_units);
            offset += response.returned_units;
            if (!response.returned_units || offset >= response.total_units) break;
        }
        return true;
    }

    static std::vector<int32_t> take_nearest(
            std::vector<const c3agent::UnitState*> *workers,
            float x, float z, int count) {
        std::vector<int32_t> result;
        while (count-- > 0 && !workers->empty()) {
            size_t best = 0;
            float best_distance = distance_squared((*workers)[0]->x,
                                                   (*workers)[0]->z, x, z);
            for (size_t i = 1; i < workers->size(); ++i) {
                float candidate = distance_squared((*workers)[i]->x,
                                                   (*workers)[i]->z, x, z);
                if (candidate < best_distance) {
                    best = i; best_distance = candidate;
                }
            }
            result.push_back((*workers)[best]->handle);
            workers->erase(workers->begin() + best);
        }
        return result;
    }

    bool send_handles(uint32_t type, const std::vector<int32_t> &handles,
                      int32_t target, int resource, float x, float z,
                      const char *sid, c3agent::Response *response,
                      std::string *error) {
        if (handles.empty()) return false;
        c3agent::Command command = {};
        command.type = type;
        command.handle_count = (uint32_t)std::min<size_t>(handles.size(), 256);
        for (uint32_t i = 0; i < command.handle_count; ++i)
            command.handles[i] = handles[i];
        command.target_handle = target;
        command.resource_type = resource;
        command.x = x; command.z = z;
        if (sid) strncpy_s(command.sid, sizeof(command.sid), sid, _TRUNCATE);
        return request(&command, response, error);
    }

    bool dependencies_satisfied_locked(const PlanStep &step) const {
        for (size_t d = 0; d < step.after.size(); ++d) {
            bool done = false;
            for (size_t i = 0; i < plan_.size(); ++i)
                if (plan_[i].id == step.after[d]) {
                    done = plan_[i].state == PLAN_DONE;
                    break;
                }
            if (!done) return false;
        }
        return true;
    }

    bool get_step(const std::string &id, PlanStep *step) {
        EnterCriticalSection(&lock_);
        for (size_t i = 0; i < plan_.size(); ++i)
            if (plan_[i].id == id) {
                *step = plan_[i];
                LeaveCriticalSection(&lock_);
                return true;
            }
        LeaveCriticalSection(&lock_);
        return false;
    }

    void update_step(const PlanStep &step) {
        EnterCriticalSection(&lock_);
        for (size_t i = 0; i < plan_.size(); ++i)
            if (plan_[i].id == step.id) {
                plan_[i] = step;
                break;
            }
        LeaveCriticalSection(&lock_);
    }

    void complete_step(const std::string &id) {
        EnterCriticalSection(&lock_);
        for (size_t i = 0; i < plan_.size(); ++i)
            if (plan_[i].id == id) {
                plan_[i].state = PLAN_DONE;
                break;
            }
        LeaveCriticalSection(&lock_);
    }

    const c3agent::UnitState *find_completed_building(
            const std::vector<c3agent::UnitState> &units,
            const std::string &sid) const {
        for (size_t i = 0; i < units.size(); ++i)
            if (!(units[i].flags & c3agent::UNIT_ENEMY) &&
                (units[i].flags & c3agent::UNIT_BUILDING) &&
                (units[i].flags & c3agent::UNIT_BUILT) &&
                sid == units[i].sid) return &units[i];
        return nullptr;
    }

    const c3agent::UnitState *find_unit_by_handle(
            const std::vector<c3agent::UnitState> &units,
            int32_t handle, bool require_built) const {
        for (size_t i = 0; i < units.size(); ++i)
            if (units[i].handle == handle &&
                (!require_built || (units[i].flags & c3agent::UNIT_BUILT)))
                return &units[i];
        return nullptr;
    }

    const c3agent::UnitState *resolve_building(
            const std::vector<c3agent::UnitState> &units,
            const PlanStep &step, bool require_built) {
        if (!step.building_step_id.empty()) {
            PlanStep source;
            if (!get_step(step.building_step_id, &source) ||
                source.action != PLAN_BUILD || !source.active_handle) return nullptr;
            return find_unit_by_handle(units, source.active_handle, require_built);
        }
        return require_built ? find_completed_building(units, step.building_sid) :
            find_completed_building(units, step.building_sid);
    }

    const c3agent::UnitState *resolve_near_anchor(
            const std::vector<c3agent::UnitState> &units,
            const PlanStep &step,
            const c3agent::UnitState *fallback) {
        if (!step.near_step_id.empty()) {
            PlanStep source;
            if (get_step(step.near_step_id, &source) && source.active_handle) {
                const c3agent::UnitState *unit = find_unit_by_handle(
                    units, source.active_handle, false);
                if (unit) return unit;
            }
        }
        if (!step.near_building_sid.empty()) {
            const c3agent::UnitState *building = find_completed_building(
                units, step.near_building_sid);
            if (building) return building;
        }
        return fallback;
    }

    void execute_one_step(const std::string &id,
                          const std::vector<c3agent::UnitState> &units,
                          std::vector<const c3agent::UnitState*> *workers,
                          const c3agent::UnitState *anchor,
                          std::string *error) {
        PlanStep step;
        if (!get_step(id, &step) || step.state == PLAN_DONE) return;
        if (step.action == PLAN_BUILD) {
            if (step.active_handle) {
                const c3agent::UnitState *building = find_unit_by_handle(
                    units, step.active_handle, false);
                if (building && (building->flags & c3agent::UNIT_BUILT))
                    complete_step(step.id);
                else if (!building) {
                    step.active_handle = 0;
                    step.state = PLAN_PENDING;
                    update_step(step);
                }
                return;
            }
            const c3agent::UnitState *build_anchor = resolve_near_anchor(
                units, step, anchor);
            if (workers->empty()) return;
            if (!build_anchor) build_anchor = (*workers)[0];
            std::vector<int32_t> selected = take_nearest(
                workers, build_anchor->x, build_anchor->z, step.builders);
            c3agent::Command build = {};
            build.type = c3agent::CMD_BUILD_NEAR;
            build.radius = 20;
            build.handle_count = (uint32_t)selected.size();
            for (uint32_t i = 0; i < build.handle_count; ++i)
                build.handles[i] = selected[i];
            strncpy_s(build.sid, sizeof(build.sid),
                      step.building_sid.c_str(), _TRUNCATE);
            c3agent::Response action = {};
            if (request(&build, &action, error) && action.result_handle > 0) {
                step.active_handle = action.result_handle;
                step.state = PLAN_RUNNING;
                update_step(step);
            }
            return;
        }

        const c3agent::UnitState *building = resolve_building(units, step, true);
        if (!building) return;
        if (step.action == PLAN_RESEARCH) {
            c3agent::Command query = {};
            query.type = c3agent::CMD_GET_UPGRADES;
            query.handle_count = 1;
            query.handles[0] = building->handle;
            c3agent::Response upgrades = {};
            if (!request(&query, &upgrades, error)) return;
            for (uint32_t i = 0; i < upgrades.returned_units; ++i) {
                const c3agent::UnitState &upgrade = upgrades.units[i];
                if (step.item_sid != upgrade.sid) continue;
                if (upgrade.flags & c3agent::UPGRADE_DONE) {
                    complete_step(step.id);
                    return;
                }
                if ((upgrade.flags & c3agent::UPGRADE_IN_PROGRESS) ||
                    !(upgrade.flags & c3agent::UPGRADE_ENABLED) ||
                    upgrade.player_index != 0) return;
                c3agent::Command research = {};
                research.type = c3agent::CMD_RESEARCH;
                research.handle_count = 1;
                research.handles[0] = building->handle;
                strncpy_s(research.sid, sizeof(research.sid),
                          step.item_sid.c_str(), _TRUNCATE);
                c3agent::Response action = {};
                if (request(&research, &action, error)) {
                    step.state = PLAN_RUNNING;
                    update_step(step);
                }
                return;
            }
            return;
        }

        if (step.action == PLAN_PRODUCE) {
            c3agent::Command produce = {};
            produce.type = c3agent::CMD_PRODUCE;
            produce.handle_count = 1;
            produce.handles[0] = building->handle;
            produce.amount = step.infinite ? -1 : step.count;
            strncpy_s(produce.sid, sizeof(produce.sid),
                      step.item_sid.c_str(), _TRUNCATE);
            c3agent::Response action = {};
            if (request(&produce, &action, error)) complete_step(step.id);
            return;
        }

        if (step.action == PLAN_SET_RALLY) {
            float x = step.x, z = step.z;
            if (!step.has_position) {
                const c3agent::UnitState *reference_anchor = resolve_near_anchor(
                    units, step, building);
                if (!reference_anchor || !step.resource_type) return;
                std::vector<c3agent::UnitState> resources;
                if (!observe_resources(reference_anchor->x, reference_anchor->z,
                                       80, &resources, error))
                    return;
                const c3agent::UnitState *best = nullptr;
                for (size_t i = 0; i < resources.size(); ++i)
                    if (resources[i].usage == step.resource_type &&
                        (!best || distance_squared(resources[i].x, resources[i].z,
                         reference_anchor->x, reference_anchor->z) <
                         distance_squared(best->x, best->z,
                         reference_anchor->x, reference_anchor->z)))
                        best = &resources[i];
                if (!best) return;
                x = best->x; z = best->z;
            }
            std::vector<int32_t> handles(1, building->handle);
            c3agent::Response action = {};
            if (send_handles(c3agent::CMD_SET_RALLY, handles, 0, 0,
                             x, z, nullptr, &action, error))
                complete_step(step.id);
        }
    }

    void execute_ready_steps(const std::vector<c3agent::UnitState> &units,
                             std::vector<const c3agent::UnitState*> *workers,
                             const c3agent::UnitState *anchor,
                             std::string *error) {
        std::vector<std::string> ready;
        EnterCriticalSection(&lock_);
        for (size_t i = 0; i < plan_.size(); ++i)
            if (plan_[i].state != PLAN_DONE &&
                dependencies_satisfied_locked(plan_[i]))
                ready.push_back(plan_[i].id);
        LeaveCriticalSection(&lock_);
        for (size_t i = 0; i < ready.size(); ++i)
            execute_one_step(ready[i], units, workers, anchor, error);
    }

    void run_cycle() {
        MicroPolicy policy;
        bool economic = false;
        EnterCriticalSection(&lock_);
        policy = policy_;
        economic = worker_mode_ == WORKER_MODE_ECONOMIC;
        LeaveCriticalSection(&lock_);

        std::vector<c3agent::UnitState> units;
        c3agent::Response summary = {};
        std::string error;
        if (!observe_world(&units, &summary, &error)) {
            EnterCriticalSection(&lock_); last_error_ = error; LeaveCriticalSection(&lock_);
            return;
        }

        std::vector<const c3agent::UnitState*> workers, mines, unfinished;
        const c3agent::UnitState *anchor = nullptr, *mill = nullptr;
        for (size_t i = 0; i < units.size(); ++i) {
            const c3agent::UnitState &unit = units[i];
            if (unit.flags & c3agent::UNIT_ENEMY) continue;
            if (unit.usage == 23 &&
                (unit.activity == c3agent::UNIT_ACTIVITY_IDLE ||
                 unit.activity == c3agent::UNIT_ACTIVITY_GATHER)) workers.push_back(&unit);
            if (unit.flags & c3agent::UNIT_BUILDING) {
                if (!(unit.flags & c3agent::UNIT_BUILT)) unfinished.push_back(&unit);
                if ((unit.flags & c3agent::UNIT_BUILT) && unit.usage == 7) mines.push_back(&unit);
                if ((unit.flags & c3agent::UNIT_BUILT) && unit.usage == 1 && !mill) mill = &unit;
                if ((unit.flags & c3agent::UNIT_BUILT) &&
                    (unit.usage == 3 || unit.usage == 4) && !anchor) anchor = &unit;
            }
        }

        int reassigned = 0;
        execute_ready_steps(units, &workers, anchor, &error);

        if (economic) {
            for (size_t i = 0; i < mines.size(); ++i) {
                int free_slots = mines[i]->inside_capacity - mines[i]->inside_count -
                                 mines[i]->inside_reserved;
                std::vector<int32_t> selected = take_nearest(&workers,
                    mines[i]->x, mines[i]->z, free_slots > 0 ? free_slots : 0);
                c3agent::Response action = {};
                if (send_handles(c3agent::CMD_FILL_MINE, selected,
                                 mines[i]->handle, 0, 0, 0, nullptr,
                                 &action, &error)) reassigned += action.accepted_handles;
            }

            for (size_t i = 0; i < unfinished.size(); ++i) {
                int builders = 0;
                for (size_t j = 0; j < units.size(); ++j)
                    if (units[j].usage == 23 &&
                        units[j].activity == c3agent::UNIT_ACTIVITY_BUILD &&
                        units[j].order_target == unfinished[i]->handle) ++builders;
                int builder_limit = unfinished[i]->usage == 7
                    ? 5 : planned_builder_limit(
                        unfinished[i]->handle, policy.max_builders);
                std::vector<int32_t> selected = take_nearest(&workers,
                    unfinished[i]->x, unfinished[i]->z,
                    builder_limit > builders ? builder_limit - builders : 0);
                c3agent::Response action = {};
                if (send_handles(c3agent::CMD_ASSIST_CONSTRUCTION, selected,
                                 unfinished[i]->handle, 0, 0, 0, nullptr,
                                 &action, &error)) reassigned += action.accepted_handles;
            }
        }

        std::vector<c3agent::UnitState> resources;
        if (economic && anchor)
            observe_resources(anchor->x, anchor->z, 120,
                              &resources, &error);
        const c3agent::UnitState *wood_node = nullptr, *stone_node = nullptr;
        for (size_t i = 0; i < resources.size(); ++i) {
            if (resources[i].usage == 2 && (!wood_node ||
                distance_squared(resources[i].x, resources[i].z, anchor->x, anchor->z) <
                distance_squared(wood_node->x, wood_node->z, anchor->x, anchor->z))) wood_node = &resources[i];
            if (resources[i].usage == 3 && (!stone_node ||
                distance_squared(resources[i].x, resources[i].z, anchor->x, anchor->z) <
                distance_squared(stone_node->x, stone_node->z, anchor->x, anchor->z))) stone_node = &resources[i];
        }

        int primary = policy.default_resource;

        if (economic && mill) {
            std::vector<const c3agent::UnitState*> food_workers;
            for (size_t i = 0; i < workers.size(); ++i)
                if (workers[i]->activity == c3agent::UNIT_ACTIVITY_GATHER &&
                    workers[i]->order_resource_type == 1) food_workers.push_back(workers[i]);
            int keep = std::min<int>(policy.food_workers, food_workers.size());
            for (int i = 0; i < keep; ++i) {
                for (size_t j = 0; j < workers.size(); ++j)
                    if (workers[j]->handle == food_workers[i]->handle) {
                        workers.erase(workers.begin() + j); break;
                    }
            }
            std::vector<int32_t> selected = take_nearest(&workers, mill->x, mill->z,
                                                         policy.food_workers - keep);
            c3agent::Response action = {};
            if (send_handles(c3agent::CMD_GATHER, selected, 0, 1,
                             mill->x, mill->z, nullptr, &action, &error))
                reassigned += action.accepted_handles;
        }

        if (economic && anchor && !workers.empty()) {
            if (primary == 3 && stone_node) {
                std::vector<int32_t> selected = take_nearest(&workers,
                    stone_node->x, stone_node->z, (int)workers.size());
                c3agent::Response action = {};
                if (send_handles(c3agent::CMD_GATHER, selected, 0, 3,
                    stone_node->x, stone_node->z, nullptr, &action, &error))
                    reassigned += action.accepted_handles;
            } else if (primary == 2 && wood_node) {
                std::vector<int32_t> selected = take_nearest(&workers,
                    wood_node->x, wood_node->z, (int)workers.size());
                c3agent::Response action = {};
                if (send_handles(c3agent::CMD_GATHER, selected, 0, 2,
                    wood_node->x, wood_node->z, nullptr, &action, &error))
                    reassigned += action.accepted_handles;
            } else {
                int wood_count = (int)workers.size() * policy.wood_percent / 100;
                if (wood_node) {
                    std::vector<int32_t> selected = take_nearest(&workers,
                        wood_node->x, wood_node->z, wood_count);
                    c3agent::Response action = {};
                    if (send_handles(c3agent::CMD_GATHER, selected, 0, 2,
                        wood_node->x, wood_node->z, nullptr, &action, &error))
                        reassigned += action.accepted_handles;
                }
                if (stone_node && !workers.empty()) {
                    std::vector<int32_t> selected = take_nearest(&workers,
                        stone_node->x, stone_node->z, (int)workers.size());
                    c3agent::Response action = {};
                    if (send_handles(c3agent::CMD_GATHER, selected, 0, 3,
                        stone_node->x, stone_node->z, nullptr, &action, &error))
                        reassigned += action.accepted_handles;
                }
            }
        }

        EnterCriticalSection(&lock_);
        last_reassigned_ = reassigned;
        last_game_time_ = summary.game_time;
        ++cycles_;
        last_error_ = error;
        pending_once_ = false;
        LeaveCriticalSection(&lock_);
    }
};

static ExternalMicrocontroller g_micro;

static bool parse_micro_policy(const Json *args, MicroPolicy *policy,
                               WorkerMode *mode, std::string *error) {
    double food = 20, wood = 80, builders = 25;
    std::string mode_name = "economic";
    std::string default_resource = "wood";
    if (!number_arg(args, "food_workers", &food, false, error) ||
        !number_arg(args, "wood_percent", &wood, false, error) ||
        !number_arg(args, "max_builders", &builders, false, error) ||
        !string_arg(args, "default_resource", &default_resource, false, error) ||
        !string_arg(args, "mode", &mode_name, false, error)) return false;
    if (!_finite(food) || floor(food) != food || food < 0 || food > 200 ||
        !_finite(wood) || floor(wood) != wood || wood < 0 || wood > 100 ||
        !_finite(builders) || floor(builders) != builders || builders < 1 ||
        builders > 25 || (mode_name != "economic" && mode_name != "free") ||
                         (default_resource != "wood" &&
                          default_resource != "stone" &&
                          default_resource != "split")) {
        *error = "mode must be economic/free; food_workers 0..200, wood_percent 0..100, max_builders 1..25, and default_resource wood/stone/split required";
        return false;
    }
    policy->food_workers = (int)food;
    policy->wood_percent = (int)wood;
    policy->max_builders = (int)builders;
    policy->default_resource = default_resource == "stone" ? 3 :
                               default_resource == "split" ? 0 : 2;
    *mode = mode_name == "economic" ? WORKER_MODE_ECONOMIC : WORKER_MODE_FREE;
    return true;
}

static bool parse_plan_steps(const Json *args, std::vector<PlanStep> *steps,
                             std::string *error) {
    const Json *items = args ? args->get("steps") : nullptr;
    if (!items || items->type != Json::ARRAY || items->array.empty() ||
        items->array.size() > 64) {
        *error = "steps must contain 1..64 deterministic plan operations";
        return false;
    }
    std::set<std::string> batch_ids;
    for (size_t i = 0; i < items->array.size(); ++i) {
        const Json &item = items->array[i];
        std::string id, action, building_sid, building_step_id, item_sid;
        std::string near_building_sid, near_step_id, resource;
        double count = 1;
        double builders = 25;
        double x = 0, z = 0;
        bool infinite = false;
        if (item.type != Json::OBJECT ||
            !string_arg(&item, "id", &id, true, error) ||
            !string_arg(&item, "action", &action, true, error) ||
            !valid_sid(id) || batch_ids.find(id) != batch_ids.end()) {
            if (error->empty()) *error = "Every plan step needs a unique valid id";
            return false;
        }
        batch_ids.insert(id);
        PlanStep step;
        step.id = id;
        const Json *after = item.get("after");
        if (after) {
            if (after->type != Json::ARRAY || after->array.size() > 64) {
                *error = "after must be an array of at most 64 step ids";
                return false;
            }
            for (size_t d = 0; d < after->array.size(); ++d) {
                if (after->array[d].type != Json::STRING ||
                    !valid_sid(after->array[d].string)) {
                    *error = "Every after dependency must be a valid step id";
                    return false;
                }
                step.after.push_back(after->array[d].string);
            }
        } else if (!steps->empty()) {
            // Backward-compatible shorthand: omitted `after` means sequential.
            step.after.push_back(steps->back().id);
        }

        string_arg(&item, "building_sid", &building_sid, false, error);
        string_arg(&item, "building_step_id", &building_step_id, false, error);
        string_arg(&item, "near_building_sid", &near_building_sid, false, error);
        string_arg(&item, "near_step_id", &near_step_id, false, error);
        if (!error->empty() || (!building_sid.empty() && !valid_sid(building_sid)) ||
            (!building_step_id.empty() && !valid_sid(building_step_id)) ||
            (!near_building_sid.empty() && !valid_sid(near_building_sid)) ||
            (!near_step_id.empty() && !valid_sid(near_step_id))) {
            if (error->empty()) *error = "Plan SID and step references must be valid";
            return false;
        }
        step.building_sid = building_sid;
        step.building_step_id = building_step_id;
        step.near_building_sid = near_building_sid;
        step.near_step_id = near_step_id;
        if (!building_step_id.empty() &&
            std::find(step.after.begin(), step.after.end(), building_step_id) == step.after.end())
            step.after.push_back(building_step_id);
        if (!near_step_id.empty() &&
            std::find(step.after.begin(), step.after.end(), near_step_id) == step.after.end())
            step.after.push_back(near_step_id);

        if (action == "build") {
            if (building_sid.empty() || is_mine_sid(building_sid) ||
                !number_arg(&item, "builders", &builders, false, error) ||
                !_finite(builders) || floor(builders) != builders ||
                builders < 1 || builders > 25) {
                if (error->empty()) *error = "Build steps require a non-Mine building_sid and builders 1..25";
                return false;
            }
            step.action = PLAN_BUILD;
            step.builders = (int)builders;
        } else if (action == "research") {
            if (building_sid.empty() == building_step_id.empty()) {
                *error = "Research requires exactly one of building_sid or building_step_id";
                return false;
            }
            if (!string_arg(&item, "upgrade_sid", &item_sid, true, error) ||
                !valid_sid(item_sid)) return false;
            step.action = PLAN_RESEARCH;
            step.item_sid = item_sid;
        } else if (action == "produce") {
            if (building_sid.empty() == building_step_id.empty()) {
                *error = "Produce requires exactly one of building_sid or building_step_id";
                return false;
            }
            if (!string_arg(&item, "unit_sid", &item_sid, true, error) ||
                !number_arg(&item, "count", &count, false, error) ||
                !bool_arg(&item, "infinite", &infinite, false, error) ||
                !valid_sid(item_sid) || !_finite(count) || floor(count) != count ||
                count < 1 || count > 1000) return false;
            step.action = PLAN_PRODUCE;
            step.item_sid = item_sid;
            step.count = (int)count;
            step.infinite = infinite;
        } else if (action == "set_rally") {
            if (building_sid.empty() == building_step_id.empty()) {
                *error = "set_rally requires exactly one of building_sid or building_step_id";
                return false;
            }
            const Json *x_arg = item.get("x"), *z_arg = item.get("z");
            if ((x_arg != nullptr) != (z_arg != nullptr)) {
                *error = "set_rally requires both x and z, or neither";
                return false;
            }
            step.action = PLAN_SET_RALLY;
            if (x_arg) {
                if (!number_arg(&item, "x", &x, true, error) ||
                    !number_arg(&item, "z", &z, true, error) ||
                    !_finite(x) || !_finite(z)) return false;
                step.has_position = true;
                step.x = (float)x; step.z = (float)z;
            } else {
                if (!string_arg(&item, "resource", &resource, true, error))
                    return false;
                step.resource_type = resource_type(resource);
                if (step.resource_type < 1) {
                    *error = "set_rally resource must be food/wood/stone/gold/iron/coal";
                    return false;
                }
            }
        } else {
            *error = "Plan action must be build, research, produce, or set_rally";
            return false;
        }
        steps->push_back(step);
        if (steps->size() > 256) {
            *error = "Expanded execution plan exceeds 256 steps";
            return false;
        }
    }
    // Reject dependency cycles contained in this submitted batch.
    std::set<std::string> resolved;
    bool progress = true;
    while (resolved.size() < steps->size() && progress) {
        progress = false;
        for (size_t i = 0; i < steps->size(); ++i) {
            if (resolved.find((*steps)[i].id) != resolved.end()) continue;
            bool ready = true;
            for (size_t d = 0; d < (*steps)[i].after.size(); ++d)
                if (batch_ids.find((*steps)[i].after[d]) != batch_ids.end() &&
                    resolved.find((*steps)[i].after[d]) == resolved.end()) {
                    ready = false; break;
                }
            if (ready) { resolved.insert((*steps)[i].id); progress = true; }
        }
    }
    if (resolved.size() != steps->size()) {
        *error = "Plan dependencies contain a cycle";
        return false;
    }
    return true;
}

static bool build_tool_command(const std::string &name, const Json *args,
                               c3agent::Command *command,
                               PayloadKind *payload_kind, std::string *error) {
    memset(command, 0, sizeof(*command));
    *payload_kind = PAYLOAD_STATUS;
    if (name == "simulation_status") {
        command->type = c3agent::CMD_GET_SIMULATION;
        *payload_kind = PAYLOAD_SIMULATION;
        return true;
    }
    if (name == "set_simulation_control") {
        bool enabled = true;
        bool background = true;
        double speed = 1.0;
        if (!bool_arg(args, "enabled", &enabled, true, error) ||
            !bool_arg(args, "background_progress", &background, false, error) ||
            !number_arg(args, "speed_multiplier", &speed, false, error))
            return false;
        command->type = c3agent::CMD_SET_SIMULATION;
        *payload_kind = PAYLOAD_SIMULATION;
        if (!enabled) {
            command->flags = c3agent::SIMULATION_DISABLE;
            return true;
        }
        if (!_finite(speed) || speed < 0.1 || speed > 20.0) {
            *error = "speed_multiplier must be between 0.1 and 20";
            return false;
        }
        command->x = (float)speed;
        if (background)
            command->flags |= c3agent::SIMULATION_BACKGROUND_PROGRESS;
        return true;
    }
    if (name == "start_skirmish") {
        std::string player_country = "pru";
        std::string opponent_country = "rus";
        std::string difficulty = "normal";
        std::string map_size = "tiny";
        double peace_time_minutes = 0.0;
        if (!string_arg(args, "player_country", &player_country, false, error) ||
            !string_arg(args, "opponent_country", &opponent_country, false, error) ||
            !string_arg(args, "ai_difficulty", &difficulty, false, error) ||
            !string_arg(args, "map_size", &map_size, false, error) ||
            !number_arg(args, "peace_time_minutes", &peace_time_minutes, false, error))
            return false;
        int player_id = country_id_from_sid(player_country);
        int opponent_id = country_id_from_sid(opponent_country);
        int difficulty_value = difficulty_id(difficulty);
        int size_value = map_size_id(map_size);
        int peace_value = _finite(peace_time_minutes) &&
            floor(peace_time_minutes) == peace_time_minutes
            ? peace_time_id((int)peace_time_minutes) : -1;
        if (player_id < 0 || opponent_id < 0 || difficulty_value < 0 ||
            size_value < 0 || peace_value < 0) {
            *error = "Unknown country SID, AI difficulty, map size, or peace time";
            return false;
        }
        command->type = c3agent::CMD_START_SKIRMISH;
        command->resource_type = player_id;
        command->target_handle = opponent_id;
        command->amount = difficulty_value;
        command->scope = (uint32_t)size_value;
        command->flags = (uint32_t)peace_value;
        return true;
    }
    if (name == "set_game_paused") {
        bool paused = false;
        if (!bool_arg(args, "paused", &paused, true, error)) return false;
        command->type = c3agent::CMD_SET_PAUSE;
        command->amount = paused ? 1 : 0;
        return true;
    }
    if (name == "session_state" || name == "macro_status") {
        command->type = c3agent::CMD_GET_MACRO_STATUS;
        *payload_kind = PAYLOAD_MACRO;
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
        double expected_generation = 0;
        if (!number_arg(args, "offset", &offset, false, error) ||
            !number_arg(args, "limit", &limit, false, error) ||
            !number_arg(args, "expected_snapshot_generation",
                        &expected_generation, false, error)) return false;
        if (!_finite(offset) || !_finite(limit) || offset < 0 ||
            offset > UINT32_MAX || floor(offset) != offset ||
            limit < 1 || limit > c3agent::MAX_RESPONSE_UNITS || floor(limit) != limit ||
            !_finite(expected_generation) || expected_generation < 0 ||
            expected_generation > UINT32_MAX || floor(expected_generation) != expected_generation) {
            *error = "offset and expected_snapshot_generation must be non-negative integers; limit must be 1..192";
            return false;
        }
        if (offset > 0 && expected_generation == 0) {
            *error = "expected_snapshot_generation is required when offset is greater than zero";
            return false;
        }
        command->offset = (uint32_t)offset;
        command->limit = (uint32_t)limit;
        command->flags = (uint32_t)expected_generation;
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
        if (name == "build_mine" && command->handle_count != 5) {
            *error = "build_mine requires exactly five Peasant handles";
            return false;
        }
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

static std::string tools_json() {
    std::string result = R"JSON({"tools":[
    {"name":"session_state","description":"Connect to the running Cossacks 3 process and report the live match, result, population, worker, Mine, player, and alert summary. The simulation is never paused.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
    {"name":"simulation_status","description":"Read lightweight live-simulation telemetry without a full world scan: game and monotonic clocks, configured engine speed, achieved game-seconds per real second, efficiency, focus, and background-progress control state.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
    {"name":"set_simulation_control","description":"Explicitly configure accelerated time for a live single-player match. background_progress requests an unfocused cadencer and telemetry reports background_progress_stalled if game time still stops. The original speed and focus-derived cadencer state are restored when disabled, when the match ends, or when the MCP client disconnects. Never available in network matches.","inputSchema":{"type":"object","additionalProperties":false,"required":["enabled"],"properties":{"enabled":{"type":"boolean"},"speed_multiplier":{"type":"number","minimum":0.1,"maximum":20.0,"default":1.0},"background_progress":{"type":"boolean","default":true}}}},
    {"name":"start_skirmish","description":"Request a configured single-player random-map match through the game's own menu state machine, without keyboard, mouse, or screen capture. Valid in the main menu (including its background project) and never in LAN/network state. Poll session_state until game_mode is 1 and own_units is nonzero before issuing gameplay commands.","inputSchema":{"type":"object","additionalProperties":false,"properties":{"player_country":{"type":"string","enum":["aus","fra","eng","spa","rus","ukr","pol","swe","pru","ven","tur","alg","mis","net","den","por","pie","sax","bav","hun","swi","sco","tat","lit"],"default":"pru"},"opponent_country":{"type":"string","enum":["aus","fra","eng","spa","rus","ukr","pol","swe","pru","ven","tur","alg","mis","net","den","por","pie","sax","bav","hun","swi","sco","tat","lit"],"default":"rus"},"ai_difficulty":{"type":"string","enum":["easy","normal","hard","very_hard","impossible"],"default":"normal"},"map_size":{"type":"string","enum":["tiny","small","medium","large"],"default":"tiny"},"peace_time_minutes":{"type":"integer","enum":[0,10,15,20,30,45,60,90,120,180,240],"default":0}}}},
    {"name":"set_game_paused","description":"Explicitly pause or resume the progressing clock of a live offline match through the engine state, without keyboard input. Use simulation.paused to distinguish a paused match from a stopped background cadencer. Never available in network matches.","inputSchema":{"type":"object","additionalProperties":false,"required":["paused"],"properties":{"paused":{"type":"boolean"}}}},
    {"name":"macro_status","description":"Read the compact economy and combat dashboard used for frequent macro decisions: population, idle Peasants, Mine occupancy, visible enemies, players, victory state, and actionable alerts.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"economy_micro_status","description":"Read the external deterministic executor's worker policy, ordered plan, cycle count, and last error. It never selects buildings, Mines, units, or upgrades strategically.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"stop_economy_micro","description":"Compatibility command that switches Peasant mechanics to free mode. The deterministic plan continues running.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"set_peasant_mode","description":"Switch Peasant mechanics explicitly. economic fills existing Mine vacancies, assists existing construction and allocates workers using the supplied policy; free disables all automatic worker reassignment while the exact execution plan keeps running.","inputSchema":{"type":"object","additionalProperties":false,"required":["mode"],"properties":{"mode":{"type":"string","enum":["economic","free"]},"food_workers":{"type":"integer","minimum":0,"maximum":200,"default":20},"default_resource":{"type":"string","enum":["wood","stone","split"],"default":"wood"},"wood_percent":{"type":"integer","minimum":0,"maximum":100,"default":80},"max_builders":{"type":"integer","minimum":1,"maximum":25,"default":25}}}},
{"name":"queue_building","description":"Convenience command that appends explicitly requested non-Mine build steps to the deterministic external plan.","inputSchema":{"type":"object","additionalProperties":false,"required":["building_sid"],"properties":{"building_sid":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"},"count":{"type":"integer","minimum":1,"maximum":32,"default":1}}}},
{"name":"queue_plan","description":"Append an exact deterministic dependency graph. Every step has a unique id; omitted after means sequential after the previous submitted step, while after:[] starts a root that may run in parallel. Actions are build, research, produce, and set_rally. References to building_step_id target the exact building created by that build step. The executor never invents a step.","inputSchema":{"type":"object","additionalProperties":false,"required":["steps"],"properties":{"steps":{"type":"array","minItems":1,"maxItems":64,"items":{"type":"object","additionalProperties":false,"required":["id","action"],"properties":{"id":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"},"after":{"type":"array","maxItems":64,"items":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"}},"action":{"type":"string","enum":["build","research","produce","set_rally"]},"building_sid":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"},"building_step_id":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"},"near_building_sid":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"},"near_step_id":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"},"builders":{"type":"integer","minimum":1,"maximum":25,"default":25},"upgrade_sid":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"},"unit_sid":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"},"count":{"type":"integer","minimum":1,"maximum":1000,"default":1},"infinite":{"type":"boolean","default":false},"x":{"type":"number"},"z":{"type":"number"},"resource":{"type":"string","enum":["food","wood","stone","gold","iron","coal"]}}}}}}},
)JSON";
    result += R"JSON(
{"name":"clear_plan","description":"Clear every uncompleted step from the deterministic external execution plan. An atomic command already accepted by the game is not undone.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"clear_build_queue","description":"Clear every uncompleted step from the external execution plan. An atomic command already accepted by the game is not undone.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"poll_events","description":"Poll the engine's eight-slot UI notification buffer plus persistent famine, mercenary rebellion, resource income/upkeep, recent attack alarms, and the synthetic enemy_army_approaching early warning derived only from currently fog-visible enemy orders. Call every 3-5 real seconds because ordinary UI messages live about eight seconds; repeated active messages keep the same event_key for deduplication.","inputSchema":{"type":"object","additionalProperties":false,"properties":{}}},
{"name":"territory_status","description":"Query the engine's exact peace-time scan-grid ownership rule for a world position. safe_during_peace is the same check used by the game to decide whether crossing or constructing there is lethal.","inputSchema":{"type":"object","additionalProperties":false,"required":["x","z"],"properties":{"x":{"type":"number"},"z":{"type":"number"}}}},
{"name":"execute_batch","description":"Execute up to 32 allow-listed MCP operations sequentially in one call and return every native result in order. Use this for precomputed opening steps and independent macro orders; handles are not substituted between steps, and the simulation keeps running.","inputSchema":{"type":"object","additionalProperties":false,"required":["commands"],"properties":{"commands":{"type":"array","minItems":1,"maxItems":32,"items":{"type":"object","additionalProperties":false,"required":["name","arguments"],"properties":{"name":{"type":"string"},"arguments":{"type":"object"}}}},"stop_on_error":{"type":"boolean","default":true}}}},
{"name":"observe_units","description":"Read one atomic page of a live snapshot. Enemy units are returned only while currently visible through fog of war. Pass the first page's snapshot_generation as expected_snapshot_generation on every later page; cross-frame pagination is rejected instead of silently merging simulation states.","inputSchema":{"type":"object","additionalProperties":false,"properties":{"scope":{"type":"string","enum":["own","visible_enemies","own_and_visible_enemies"],"default":"own_and_visible_enemies"},"offset":{"type":"integer","minimum":0,"default":0},"limit":{"type":"integer","minimum":1,"maximum":192,"default":192},"expected_snapshot_generation":{"type":"integer","minimum":0,"maximum":4294967295,"default":0}}}},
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
{"name":"build_mine","description":"Safely construct the correct Gold, Iron, or Coal Mine on a visible deposit handle using exactly five Peasants. The Mine SID and exact position are derived from the deposit and cannot be forged.","inputSchema":{"type":"object","additionalProperties":false,"required":["worker_handles","deposit_handle"],"properties":{"worker_handles":{"type":"array","minItems":5,"maxItems":5,"items":{"type":"integer","minimum":1}},"deposit_handle":{"type":"integer","minimum":1}}}},
{"name":"fill_mine","description":"Send only as many owned Peasants as there are currently free worker slots in an owned completed Mine. Returns the validated Mine resource type.","inputSchema":{"type":"object","additionalProperties":false,"required":["worker_handles","mine_handle"],"properties":{"worker_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"mine_handle":{"type":"integer","minimum":1}}}},
{"name":"assist_construction","description":"Attach up to 25 owned Peasants to an existing unfinished owned building through the native build order.","inputSchema":{"type":"object","additionalProperties":false,"required":["worker_handles","building_handle"],"properties":{"worker_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"building_handle":{"type":"integer","minimum":1},"max_builders":{"type":"integer","minimum":1,"maximum":25,"default":25}}}},
{"name":"optimize_peasants","description":"Compatibility alias for set_peasant_mode with economic as the default mode. It never constructs a building, changes a rally point, orders an upgrade, or starts production itself.","inputSchema":{"type":"object","additionalProperties":false,"properties":{"mode":{"type":"string","enum":["economic","free"],"default":"economic"},"food_workers":{"type":"integer","minimum":0,"maximum":200,"default":20},"default_resource":{"type":"string","enum":["wood","stone","split"],"default":"wood"},"wood_percent":{"type":"integer","minimum":0,"maximum":100,"default":80},"max_builders":{"type":"integer","minimum":1,"maximum":25,"default":25}}}},
{"name":"trade_resources","description":"Use an owned completed market to sell one resource and buy another through the game's normal dynamic exchange rates. Returns the bought amount.","inputSchema":{"type":"object","additionalProperties":false,"required":["market_handle","sell_resource","buy_resource","amount"],"properties":{"market_handle":{"type":"integer","minimum":1},"sell_resource":{"type":"string","enum":["food","wood","stone","gold","iron","coal"]},"buy_resource":{"type":"string","enum":["food","wood","stone","gold","iron","coal"]},"amount":{"type":"integer","minimum":1}}}},
{"name":"set_rally_point","description":"Set the native rally point of owned completed town centers or production buildings. Peasants rallied onto a nearby resource automatically begin gathering it.","inputSchema":{"type":"object","additionalProperties":false,"required":["building_handles","x","z"],"properties":{"building_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"x":{"type":"number"},"z":{"type":"number"}}}},
{"name":"research","description":"Start an available normal upgrade by SID in one or more owned buildings of the matching type.","inputSchema":{"type":"object","additionalProperties":false,"required":["building_handles","upgrade_sid"],"properties":{"building_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"upgrade_sid":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"}}}},
{"name":"cancel_production","description":"Cancel an owned building's matching unit production order. By default removes the entire finite or infinite order; set all=false and count to remove only a finite number.","inputSchema":{"type":"object","additionalProperties":false,"required":["building_handles","unit_sid"],"properties":{"building_handles":{"type":"array","minItems":1,"maxItems":256,"items":{"type":"integer","minimum":1}},"unit_sid":{"type":"string","pattern":"^[A-Za-z0-9_.-]+$"},"count":{"type":"integer","minimum":1,"maximum":1000,"default":1},"all":{"type":"boolean","default":true}}}},
{"name":"stop_units","description":"Stop owned units and clear their active orders through the normal recorded command path. Groups above 256 are transparently chunked.","inputSchema":{"type":"object","additionalProperties":false,"required":["handles"],"properties":{"handles":{"type":"array","minItems":1,"maxItems":4096,"items":{"type":"integer","minimum":1}}}}}
]})JSON";
    return result;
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
            "\"serverInfo\":{\"name\":\"c3agent\",\"version\":\"0.25.0\"},"
            "\"instructions\":\"Controls an already running Cossacks 3 live match without pausing it. Every strategic action must follow the explicit chain: immediate goal, blocker, feasible alternatives, fastest profitable resolution, action, observed verification. The DLL is an atomic bridge. The external microcontroller is a deterministic executor, never a strategist: select economic/free Peasant mode explicitly and submit an exact dependency graph of build/research/produce/set_rally steps with queue_plan. Independent steps may run concurrently. The agent remains responsible for selecting every building, Mine, upgrade, unit, rally target, and resource transition.\"}");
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
    if (name->string == "economy_micro_status") {
        std::string status = g_micro.status_json();
        trace_json("observations.jsonl",
            "\"source\":\"mcp\",\"direction\":\"response\","
            "\"tool\":\"economy_micro_status\",\"response\":" + status);
        send_tool_result(*id, status, false);
        return;
    }
    if (name->string == "stop_economy_micro") {
        g_micro.stop();
        send_tool_result(*id, g_micro.status_json("Peasant mode changed to free"), false);
        return;
    }
    if (name->string == "clear_build_queue" || name->string == "clear_plan") {
        g_micro.clear_queue();
        send_tool_result(*id, g_micro.status_json("External execution plan cleared"), false);
        return;
    }
    if (name->string == "queue_plan") {
        std::vector<PlanStep> steps;
        std::string error;
        if (!parse_plan_steps(arguments_of(request), &steps, &error) ||
            !g_micro.enqueue_steps(steps, &error)) {
            send_tool_result(*id, "{\"ok\":false,\"message\":" +
                             json_quote(error) + "}", true);
            return;
        }
        send_tool_result(*id, g_micro.status_json(
            "Deterministic dependency plan appended"), false);
        return;
    }
    if (name->string == "queue_building") {
        const Json *args = arguments_of(request);
        std::string sid, error;
        double count = 1;
        if (!string_arg(args, "building_sid", &sid, true, &error) ||
            !number_arg(args, "count", &count, false, &error) ||
            !valid_sid(sid) || is_mine_sid(sid) || !_finite(count) ||
            floor(count) != count || count < 1 || count > 32) {
            if (error.empty()) error = "building_sid must be a non-Mine SID and count 1..32";
            send_tool_result(*id, "{\"ok\":false,\"message\":" +
                             json_quote(error) + "}", true);
            return;
        }
        bool ok = g_micro.enqueue(sid, (int)count, &error);
        send_tool_result(*id, ok ? g_micro.status_json("Building appended to external construction queue")
                                : "{\"ok\":false,\"message\":" + json_quote(error) + "}", !ok);
        return;
    }
    if (name->string == "optimize_peasants" ||
        name->string == "set_peasant_mode") {
        MicroPolicy policy;
        WorkerMode mode = WORKER_MODE_ECONOMIC;
        std::string error;
        const Json *micro_args = arguments_of(request);
        if (name->string == "set_peasant_mode" &&
            (!micro_args || !micro_args->get("mode"))) {
            send_tool_result(*id,
                "{\"ok\":false,\"message\":\"Missing argument: mode\"}", true);
            return;
        }
        if (!parse_micro_policy(micro_args, &policy,
                                &mode, &error)) {
            send_tool_result(*id, "{\"ok\":false,\"message\":" +
                             json_quote(error) + "}", true);
            return;
        }
        g_micro.configure(policy, mode, false);
        send_tool_result(*id, g_micro.status_json(
            mode == WORKER_MODE_ECONOMIC ? "Peasant mode changed to economic"
                                         : "Peasant mode changed to free"), false);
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
    if (name->string == "observe_units" && command.flags != 0 &&
        response.error_code == c3agent::C3A_OK &&
        response.snapshot_generation != command.flags) {
        std::ostringstream stale;
        stale << "{\"ok\":false,\"error\":\"stale_snapshot\""
              << ",\"message\":\"Requested generation is not the current immutable snapshot; restart at offset 0\""
              << ",\"expected_snapshot_generation\":" << command.flags
              << ",\"actual_snapshot_generation\":"
              << response.snapshot_generation << '}';
        send_tool_result(*id, stale.str(), true);
        return;
    }
    if (name->string == "poll_events" &&
        response.error_code == c3agent::C3A_OK) {
        std::vector<c3agent::UnitState> own_buildings;
        std::vector<c3agent::UnitState> enemy_combat_units;
        std::string observation_error;
        auto collect_threat_world = [&]() {
            uint32_t offset = 0;
            uint64_t generation = 0;
            uint32_t total = 0;
            bool complete = true;
            for (;;) {
                c3agent::Command page_command = {};
                page_command.type = c3agent::CMD_OBSERVE;
                page_command.scope = c3agent::SCOPE_OWN_AND_VISIBLE_ENEMIES;
                page_command.offset = offset;
                page_command.limit = c3agent::MAX_RESPONSE_UNITS;
                c3agent::Response page = {};
                if (!g_runtime.request(&page_command, &page, &observation_error) ||
                    page.error_code != c3agent::C3A_OK) return false;
                if (offset == 0) {
                    generation = page.snapshot_generation;
                    total = page.total_units;
                } else if (page.snapshot_generation != generation ||
                           page.total_units != total) {
                    complete = false;
                }
                for (uint32_t i = 0; i < page.returned_units; ++i) {
                    const c3agent::UnitState &unit = page.units[i];
                    if (!(unit.flags & c3agent::UNIT_ENEMY) &&
                        (unit.flags & c3agent::UNIT_BUILDING))
                        own_buildings.push_back(unit);
                    else if ((unit.flags & c3agent::UNIT_ENEMY) &&
                             !(unit.flags & c3agent::UNIT_BUILDING) &&
                             unit.usage != 23)
                        enemy_combat_units.push_back(unit);
                }
                offset += page.returned_units;
                if (!page.returned_units || offset >= page.total_units) break;
            }
            return complete;
        };
        bool threat_scan_ok = collect_threat_world();
        if (threat_scan_ok)
            populate_approaching_enemy_from_units(
                &response,
                own_buildings.empty() ? nullptr : own_buildings.data(),
                own_buildings.size(),
                enemy_combat_units.empty() ? nullptr : enemy_combat_units.data(),
                enemy_combat_units.size(), true);
        else
            response.approaching_enemy_scan_complete = 0;

        c3agent::Command macro_command = {};
        macro_command.type = c3agent::CMD_GET_MACRO_STATUS;
        c3agent::Response macro_response = {};
        if (g_runtime.request(&macro_command, &macro_response,
                              &observation_error) &&
            macro_response.error_code == c3agent::C3A_OK) {
            update_asset_loss(&macro_response);
            response.asset_loss_or_capture_active =
                macro_response.asset_loss_or_capture_active;
            response.recent_lost_peasants = macro_response.recent_lost_peasants;
            response.recent_lost_buildings = macro_response.recent_lost_buildings;
            response.recent_lost_mines = macro_response.recent_lost_mines;
        }
    }
    if (payload_kind == PAYLOAD_MACRO) update_asset_loss(&response);
    bool is_error = response.error_code != c3agent::C3A_OK &&
                    name->string != "session_state" &&
                    name->string != "simulation_status";
    std::string payload = response_json(response, payload_kind);
    if (is_observation_tool(name->string)) {
        trace_json("observations.jsonl",
            "\"source\":\"mcp\",\"direction\":\"response\","
            "\"tool\":" + json_quote(name->string) +
            ",\"response\":" + payload);
    }
    send_tool_result(*id, payload, is_error);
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
        const Json *method = request.get("method");
        const Json *params = request.get("params");
        const Json *name = params ? params->get("name") : nullptr;
        std::string tool = name && name->type == Json::STRING
            ? name->string : std::string();
        std::ostringstream trace;
        trace << "\"source\":\"mcp\",\"direction\":\"request\""
              << ",\"method\":"
              << json_quote(method && method->type == Json::STRING
                                ? method->string : "")
              << ",\"tool\":" << json_quote(tool)
              << ",\"request\":" << json_dump(request);
        trace_json(is_observation_tool(tool)
                       ? "observations.jsonl" : "commands.jsonl",
                   trace.str());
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
    if (argc == 1) {
        ensure_trace_windows();
        std::ostringstream started;
        started << "\"source\":\"c3agent\",\"direction\":\"lifecycle\","
                << "\"event\":\"server_started\",\"process_id\":"
                << GetCurrentProcessId();
        trace_json("commands.jsonl", started.str());
    }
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
        if (peace_time_id(0) != 0 || peace_time_id(15) != 11 ||
            peace_time_id(240) != 9 || peace_time_id(12) != -1) {
            std::cerr << "c3agent self-test FAILED: peace-time ID mapping\n";
            return 1;
        }
        std::string cp1251_name("\xcf\xf0\xee\xe2\xe5\xf0\xea\xe0", 8);
        std::string encoded_name = json_quote(cp1251_name);
        if (!valid_utf8(encoded_name) ||
            encoded_name.find("\xd0\x9f\xd1\x80") == std::string::npos) {
            std::cerr << "c3agent self-test FAILED: CP1251 JSON conversion\n";
            return 1;
        }
        g_asset_loss = AssetLossTracker();
        c3agent::Response economy_before = {};
        economy_before.project_mode = 2;
        economy_before.player_handle = 1;
        economy_before.game_time = 100.0f;
        economy_before.total_peasants = 50;
        economy_before.owned_buildings = 12;
        economy_before.owned_functional_buildings = 10;
        economy_before.owned_houses = 2;
        economy_before.owned_mines = 5;
        update_asset_loss(&economy_before);
        c3agent::Response economy_after = economy_before;
        economy_after.game_time = 101.0f;
        economy_after.total_peasants = 40;
        economy_after.owned_buildings = 10;
        economy_after.owned_functional_buildings = 8;
        economy_after.owned_houses = 2;
        economy_after.owned_mines = 4;
        update_asset_loss(&economy_after);
        if (!economy_after.asset_loss_or_capture_active ||
            economy_after.recent_lost_peasants != 10 ||
            economy_after.recent_lost_buildings != 2 ||
            economy_after.recent_lost_mines != 1) {
            std::cerr << "c3agent self-test FAILED: asset-loss alert\n";
            return 1;
        }
        g_asset_loss = AssetLossTracker();
        c3agent::Response palisade_before = economy_after;
        palisade_before.game_time = 200.0f;
        palisade_before.owned_buildings = 20;
        palisade_before.owned_walls = 10;
        update_asset_loss(&palisade_before);
        c3agent::Response palisade_after = palisade_before;
        palisade_after.game_time = 201.0f;
        palisade_after.owned_buildings = 13;
        palisade_after.owned_walls = 3;
        update_asset_loss(&palisade_after);
        if (palisade_after.asset_loss_or_capture_active ||
            palisade_after.recent_lost_buildings != 0) {
            std::cerr << "c3agent self-test FAILED: wall loss changed strategic building delta\n";
            return 1;
        }
        c3agent::UnitState wall = {};
        wall.flags = c3agent::UNIT_BUILDING | c3agent::UNIT_STRUCTURE_WALL;
        if (strcmp(structure_class_name(wall.flags), "wall") != 0 ||
            strcmp(alarm_category_name(1), "combat_contact") != 0 ||
            strcmp(alarm_category_name(3), "own_asset_under_attack") != 0) {
            std::cerr << "c3agent self-test FAILED: structure/alarm classification\n";
            return 1;
        }
        c3agent::Response events = {};
        c3agent::Response own = {};
        c3agent::Response enemies = {};
        own.total_units = own.returned_units = 1;
        own.units[0].handle = 100;
        own.units[0].usage = 3;
        own.units[0].flags = c3agent::UNIT_BUILDING | c3agent::UNIT_BUILT;
        enemies.total_units = enemies.returned_units = 3;
        for (uint32_t i = 0; i < enemies.returned_units; ++i) {
            enemies.units[i].handle = 200 + (int32_t)i;
            enemies.units[i].flags = c3agent::UNIT_ENEMY;
            enemies.units[i].usage = 1;
            enemies.units[i].x = 50.0f + (float)i;
            enemies.units[i].order_type = 1;
            enemies.units[i].order_x = 0.0f;
            enemies.units[i].order_z = 0.0f;
        }
        if (!populate_approaching_enemy(&events, own, enemies) ||
            events.approaching_enemy_units != 3 ||
            events.approaching_enemy_distance != 50.0f ||
            !events.approaching_enemy_scan_complete ||
            response_json(events, PAYLOAD_EVENTS).find(
                "\"enemy_army_approaching\":true") == std::string::npos) {
            std::cerr << "c3agent self-test FAILED: approaching enemy alert\n";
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
