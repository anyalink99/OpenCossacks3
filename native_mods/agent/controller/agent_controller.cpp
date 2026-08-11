#include <windows.h>
#include <process.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <string>
#include <vector>

#include "../c3agent_protocol.h"
#include "../../shared/c3_addrs.h"
#include "../../shared/c3_eval.h"
#include "../../shared/c3_log.h"
#include "../../shared/c3_version.h"

namespace {

static const uintptr_t DMSCRIPT_ROOT_SINGLETON = 0x00905134;
static const uintptr_t GET_PLAYER_HANDLE_INTERFACE_IO = 0x00694a08;
static const uintptr_t GET_PLAYER_INDEX_BY_HANDLE = 0x006962fc;

static HMODULE g_self = nullptr;
static HANDLE g_worker = nullptr;
static HANDLE g_stop_event = nullptr;
static HANDLE g_pipe = INVALID_HANDLE_VALUE;
static volatile LONG g_state = c3agent::STATE_STARTING;
static volatile LONG g_error = c3agent::C3A_OK;
static volatile LONG g_supported_build = 1;
static char g_message[256] = "Waiting for the Cossacks 3 engine";

typedef float (__stdcall *GetGameTimeFn)(void);
typedef bool (__stdcall *IsLanGameFn)(void);
typedef int (__stdcall *GetPlayerHandleInterfaceIOFn)(void);
typedef int (__stdcall *GetPlayerIndexByHandleFn)(int);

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
              (c >= '0' && c <= '9') || c == '_')) return false;
    }
    return true;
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
        if (command.handle_count != 1 || command.handles[0] <= 0) {
            strcpy_s(error, error_size, "Exactly one owned producer handle is required");
            return false;
        }
        return true;
    case c3agent::CMD_MOVE:
    case c3agent::CMD_ATTACK_MOVE:
    case c3agent::CMD_GATHER:
    case c3agent::CMD_BUILD:
        if (!finite_coordinate(command.x) || !finite_coordinate(command.z)) {
            strcpy_s(error, error_size, "Invalid map coordinates");
            return false;
        }
        break;
    default:
        break;
    }
    if (command.type >= c3agent::CMD_MOVE &&
        command.type <= c3agent::CMD_STOP && command.handle_count == 0) {
        strcpy_s(error, error_size, "At least one unit handle is required");
        return false;
    }
    if ((command.type == c3agent::CMD_PRODUCE ||
         command.type == c3agent::CMD_BUILD) && !valid_sid(command.sid)) {
        strcpy_s(error, error_size, "Invalid unit/building SID");
        return false;
    }
    if (command.type == c3agent::CMD_PRODUCE &&
        (command.amount < 1 || command.amount > 1000)) {
        strcpy_s(error, error_size, "Production count must be 1..1000");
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
    if (command.type < c3agent::CMD_GET_STATUS ||
        command.type > c3agent::CMD_GET_OPTIONS) {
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
    bool ok = c3::_eval_with_seh(c3::EvaluateCodeThread(), delphi, seh_code);
    // EvaluateCodeThread compiles the source synchronously and hands an owned
    // program object to TDWSScriptEvalThread before returning.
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
        "matchCount, emitted, unitFlags, maxhp, ordType, ordTarget : Integer; "
        "var pobj : Pointer; var includeObj, enemyObj : Boolean; "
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
        "unitFlags := unitFlags+2; if gObjProp[TObj(pobj).cid][TObj(pobj).id].bbuilding then unitFlags := unitFlags+4; "
        "if TObj(pobj).bbuilt then unitFlags := unitFlags+8; if enemyObj then unitFlags := unitFlags+16; "
        "maxhp := gPlayer[TObj(pobj).pl].objbase[TObj(pobj).cid][TObj(pobj).id].maxhp; "
        "ordType := TObj(pobj).orders[0].itype; ordTarget := TObj(pobj).orders[0].info.trg; "
        "ordX := TObj(pobj).orders[0].info.x; ordZ := TObj(pobj).orders[0].info.y; "
        "WriteString(fs, 'U|'+IntToStr(hnd)+'|'+IntToStr(GetGameObjectUniqueIdByHandle(hnd))+'|'+"
        "IntToStr(plHnd)+'|'+IntToStr(plInd)+'|'+IntToStr(TObj(pobj).cid)+'|'+IntToStr(TObj(pobj).id)+'|'+"
        "IntToStr(gObjProp[TObj(pobj).cid][TObj(pobj).id].usage)+'|'+IntToStr(unitFlags)+'|'+"
        "IntToStr(TObj(pobj).hp)+'|'+IntToStr(maxhp)+'|'+IntToStr(Round(TObj(pobj).buildprogress*1000))+'|'+"
        "IntToStr(Round(GetGameObjectPositionXByHandle(hnd)*1000))+'|'+"
        "IntToStr(Round(GetGameObjectPositionYByHandle(hnd)*1000))+'|'+"
        "IntToStr(Round(GetGameObjectPositionZByHandle(hnd)*1000))+'|'+IntToStr(ordType)+'|'+"
        "IntToStr(ordTarget)+'|'+IntToStr(Round(ordX*1000))+'|'+IntToStr(Round(ordZ*1000))+'|'+"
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

static void append_handle_validation(std::string *script,
                                     const c3agent::Command &command) {
    char line[256];
    for (uint32_t i = 0; i < command.handle_count; ++i) {
        if (command.handles[i] <= 0) continue;
        _snprintf_s(line, sizeof(line), _TRUNCATE,
            "hnd := %ld; pobj := _unit_GetTObj(hnd); "
            "if (pobj<>nil) and (TObj(pobj).pl=plInd) then begin "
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
        "var fs, plHnd, plInd, hnd, accepted, resultHnd, cid, id, producerId, fixedInd, i : Integer; "
        "var pobj, targetObj : Pointer; var ok : Boolean; "
        "var list : TIntegerList; var squads : TPtrList; var sid, producerSid : String; "
        "begin plHnd := GetPlayerHandleInterfaceIO(); plInd := GetPlayerIndexByHandle(plHnd); "
        "accepted := 0; resultHnd := 0; ok := false; ");
    std::string script(header);
    append_handle_validation(&script, command);

    char action[4096];
    switch (command.type) {
    case c3agent::CMD_MOVE:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "if list.GetCount>0 then begin _player_SetUnitsPosition(plInd, "
            "gc_obj_order_move_mode_default, list, %.6f, %.6f, 0, -1); ok := true; end; ",
            command.x, command.z);
        break;
    case c3agent::CMD_ATTACK_MOVE:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "if list.GetCount>0 then begin _player_SetUnitsPosition(plInd, "
            "gc_obj_order_move_mode_attack, list, %.6f, %.6f, 0, -1); ok := true; end; ",
            command.x, command.z);
        break;
    case c3agent::CMD_ATTACK:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "targetObj := _unit_GetTObj(%ld); if (list.GetCount>0) and "
            "(targetObj<>nil) and GetIsEnemyPlayersByHandle(plHnd, "
            "GetGameObjectPlayerHandleByHandle(%ld)) and "
            "((not GetFOWEnable()) or (GetFOWLOSData(GetGameObjectPositionXByHandle(%ld), "
            "GetGameObjectPositionZByHandle(%ld))>0)) then begin "
            "_player_OrderUnitsToAttack(plInd, %ld, list, squads, true, true); ok := true; end; ",
            (long)command.target_handle, (long)command.target_handle,
            (long)command.target_handle, (long)command.target_handle,
            (long)command.target_handle);
        break;
    case c3agent::CMD_GATHER:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "for i := list.GetCount-1 downto 0 do begin pobj := _unit_GetTObj(list.Get(i)); "
            "if (pobj=nil) or (gObjProp[TObj(pobj).cid][TObj(pobj).id].usage<>gc_obj_usage_peasant) "
            "then list.Delete(i); end; accepted := list.GetCount; "
            "if accepted>0 then begin _player_OrderUnitsListToGainRes(list, %.6f, %.6f, %ld, true); ok := true; end; ",
            command.x, command.z, (long)command.resource_type);
        break;
    case c3agent::CMD_PRODUCE:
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
            "ok := _unit_ProduceUnit(plHnd, list, cid, id, %ld, true, true, true); end; end; end; ",
            command.sid, (long)command.amount);
        break;
    case c3agent::CMD_BUILD:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "if list.GetCount>0 then begin pobj := _unit_GetTObj(list.Get(0)); "
            "if pobj<>nil then begin cid := TObj(pobj).cid; producerId := TObj(pobj).id; "
            "producerSid := gObjProp[cid][producerId].sid; sid := '%s'; "
            "fixedInd := _country_GetFixedProduceIndexBySID(cid, producerSid, false); "
            "id := _unit_ConvertObjSIDToID(cid, sid); "
            "if (id>0) and gObjProp[cid][id].bbuilding and IsPositionInMapWorld(%.6f, 0, %.6f) and (fixedInd>=0) and "
            "(_country_GetFixedProduceBuildIndexBySID(cid, fixedInd, sid)>=0) and "
            "(_player_CheckAccessControlRequirements(plHnd, cid, sid)=gc_result_checkaccesscontrolreq_ok) then begin "
            "for i := list.GetCount-1 downto 0 do begin pobj := _unit_GetTObj(list.Get(i)); "
            "if (pobj=nil) or (TObj(pobj).cid<>cid) or (TObj(pobj).id<>producerId) then list.Delete(i); end; "
            "accepted := list.GetCount; if accepted>0 then begin "
            "resultHnd := _player_ConstructBuildingList(plHnd, cid, sid, %.6f, %.6f, list, true, true); "
            "ok := resultHnd<>0; end; end; end; end; ",
            command.sid, command.x, command.z, command.x, command.z);
        break;
    case c3agent::CMD_STOP:
        _snprintf_s(action, sizeof(action), _TRUNCATE,
            "if list.GetCount>0 then begin _player_StopSelectedUnits(plInd, list, squads, true); ok := true; end; ");
        break;
    default:
        action[0] = 0;
        break;
    }
    script.append(action);
    char footer[1024];
    _snprintf_s(footer, sizeof(footer), _TRUNCATE,
        "fs := OpenFileWrite('%s'); if ok then "
        "WriteString(fs, 'A|1|'+IntToStr(accepted)+'|'+IntToStr(resultHnd)) "
        "else WriteString(fs, 'A|0|'+IntToStr(accepted)+'|'+IntToStr(resultHnd)); "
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
        if (f[0] == "U" && f.size() >= 21 &&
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
            unit.order_x = fixed_to_float(f[17]);
            unit.order_z = fixed_to_float(f[18]);
            strncpy_s(unit.sid, sizeof(unit.sid), f[19].c_str(), _TRUNCATE);
            strncpy_s(unit.state, sizeof(unit.state), f[20].c_str(), _TRUNCATE);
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
    return summary;
}

static bool parse_action(const std::vector<std::string> &records,
                         c3agent::Response *response) {
    if (records.empty()) return false;
    std::vector<std::string> f = split_record(records.back());
    if (f.size() < 4 || f[0] != "A") return false;
    response->accepted_handles = (uint32_t)to_int(f[2]);
    response->result_handle = to_int(f[3]);
    return to_int(f[1]) != 0;
}

static void execute_eval_command(const c3agent::Command &command,
                                 c3agent::Response *response) {
    if (response->project_mode != 2 || response->player_handle == 0 ||
        response->player_index < 0) {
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
    char result_path[MAX_PATH];
    if (!make_result_path(command.request_id, result_path,
                          sizeof(result_path))) {
        fail_response(response, c3agent::C3A_ERR_INTERNAL,
                      "Could not create a temporary result path");
        return;
    }
    std::string script;
    if (command.type == c3agent::CMD_OBSERVE)
        script = build_observe_script(command, result_path);
    else if (command.type == c3agent::CMD_OBSERVE_RESOURCES)
        script = build_resource_script(command, result_path);
    else if (command.type == c3agent::CMD_GET_OPTIONS)
        script = build_options_script(command, result_path);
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
                     command.type == c3agent::CMD_GET_OPTIONS)
                  ? 3000 : 2000;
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
        command.type == c3agent::CMD_GET_OPTIONS) {
        response->offset = command.offset;
        ok = parse_observation(records, response);
        if (ok) {
            strcpy_s(response->message, "Live observation captured");
        }
    } else {
        ok = parse_action(records, response);
        if (ok) {
            strcpy_s(response->message,
                     "Command accepted by the running simulation");
        }
    }
    if (!ok) {
        fail_response(response, c3agent::C3A_ERR_BAD_COMMAND,
                      (command.type == c3agent::CMD_OBSERVE ||
                       command.type == c3agent::CMD_OBSERVE_RESOURCES ||
                       command.type == c3agent::CMD_GET_OPTIONS)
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
    if (command.type == c3agent::CMD_GET_STATUS) {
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
            return;
        }
        if (available < sizeof(c3agent::Command)) return;
        c3agent::Command command = {};
        DWORD got = 0;
        if (!ReadFile(g_pipe, &command, sizeof(command), &got, nullptr) ||
            got != sizeof(command)) {
            DisconnectNamedPipe(g_pipe);
            *connected = false;
            return;
        }
        c3agent::Response response;
        handle_command(command, &response);
        DWORD sent = 0;
        if (!WriteFile(g_pipe, &response, sizeof(response), &sent, nullptr) ||
            sent != sizeof(response)) {
            DisconnectNamedPipe(g_pipe);
            *connected = false;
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
        if (InterlockedCompareExchange(&g_state, 0, 0) ==
            c3agent::STATE_STARTING && engine_root_is_initialized()) {
            InterlockedExchange(&g_state, c3agent::STATE_READY);
            InterlockedExchange(&g_error, c3agent::C3A_OK);
            set_message("c3agent controller is ready");
            c3::log_line("[c3agent] engine initialized, live bridge ready\n");
        }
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
