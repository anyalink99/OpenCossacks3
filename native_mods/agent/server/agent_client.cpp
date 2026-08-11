#include "agent_client.h"

#include <stdio.h>
#include <string.h>

AgentClient::AgentClient()
    : pipe_(INVALID_HANDLE_VALUE), pid_(0), next_request_id_(1) {
    last_error_[0] = 0;
}

AgentClient::~AgentClient() {
    disconnect();
}

void AgentClient::set_process(DWORD pid) {
    if (pid_ == pid) return;
    disconnect();
    pid_ = pid;
}

void AgentClient::disconnect() {
    if (pipe_ != INVALID_HANDLE_VALUE) {
        CloseHandle(pipe_);
        pipe_ = INVALID_HANDLE_VALUE;
    }
}

bool AgentClient::connect() {
    if (connected()) return true;
    if (!pid_) {
        strcpy_s(last_error_, "cossacks.exe is not running");
        return false;
    }
    char pipe_name[128];
    c3agent::make_pipe_name(pid_, pipe_name, sizeof(pipe_name));
    pipe_ = CreateFileA(pipe_name, GENERIC_READ | GENERIC_WRITE, 0, nullptr,
                        OPEN_EXISTING, 0, nullptr);
    if (pipe_ == INVALID_HANDLE_VALUE) {
        _snprintf_s(last_error_, sizeof(last_error_), _TRUNCATE,
                    "Agent controller IPC is not ready (Win32 %lu)",
                    GetLastError());
        return false;
    }
    DWORD mode = PIPE_READMODE_MESSAGE;
    if (!SetNamedPipeHandleState(pipe_, &mode, nullptr, nullptr)) {
        _snprintf_s(last_error_, sizeof(last_error_), _TRUNCATE,
                    "Cannot configure agent IPC (Win32 %lu)", GetLastError());
        disconnect();
        return false;
    }
    last_error_[0] = 0;
    return true;
}

bool AgentClient::request(const c3agent::Command &input,
                          c3agent::Response *response) {
    if (!response || (!connected() && !connect())) return false;
    c3agent::Command command = input;
    command.magic = c3agent::PROTOCOL_MAGIC;
    command.version = c3agent::PROTOCOL_VERSION;
    command.size = sizeof(command);
    if (!command.request_id) command.request_id = next_request_id();

    DWORD sent = 0;
    if (!WriteFile(pipe_, &command, sizeof(command), &sent, nullptr) ||
        sent != sizeof(command)) {
        _snprintf_s(last_error_, sizeof(last_error_), _TRUNCATE,
                    "Agent IPC write failed (Win32 %lu)", GetLastError());
        disconnect();
        return false;
    }
    DWORD started = GetTickCount();
    for (;;) {
        DWORD available = 0;
        if (!PeekNamedPipe(pipe_, nullptr, 0, nullptr, &available, nullptr)) {
            _snprintf_s(last_error_, sizeof(last_error_), _TRUNCATE,
                        "Agent IPC connection lost (Win32 %lu)",
                        GetLastError());
            disconnect();
            return false;
        }
        if (available >= sizeof(*response)) break;
        if (GetTickCount() - started > 5000) {
            strcpy_s(last_error_, "Agent controller response timed out");
            disconnect();
            return false;
        }
        Sleep(1);
    }
    DWORD got = 0;
    if (!ReadFile(pipe_, response, sizeof(*response), &got, nullptr) ||
        got != sizeof(*response)) {
        _snprintf_s(last_error_, sizeof(last_error_), _TRUNCATE,
                    "Agent IPC read failed (Win32 %lu)", GetLastError());
        disconnect();
        return false;
    }
    if (response->magic != c3agent::PROTOCOL_MAGIC ||
        response->version != c3agent::PROTOCOL_VERSION ||
        response->size != sizeof(*response) ||
        response->request_id != command.request_id) {
        strcpy_s(last_error_, "Agent controller protocol mismatch");
        disconnect();
        return false;
    }
    last_error_[0] = 0;
    return true;
}

