#include "replay_client.h"

#include <stdio.h>
#include <string.h>

ReplayClient::ReplayClient()
    : pipe_(INVALID_HANDLE_VALUE), pid_(0), next_request_id_(1) {
    last_error_[0] = 0;
}

ReplayClient::~ReplayClient() {
    disconnect();
}

void ReplayClient::set_process(DWORD pid) {
    if (pid_ == pid) return;
    disconnect();
    pid_ = pid;
}

void ReplayClient::disconnect() {
    if (pipe_ != INVALID_HANDLE_VALUE) {
        CloseHandle(pipe_);
        pipe_ = INVALID_HANDLE_VALUE;
    }
}

bool ReplayClient::connect() {
    if (connected()) return true;
    if (!pid_) {
        strcpy_s(last_error_, "Cossacks 3 is not running");
        return false;
    }

    char pipe_name[128];
    c3replay::make_pipe_name(pid_, pipe_name, sizeof(pipe_name));
    pipe_ = CreateFileA(pipe_name, GENERIC_READ | GENERIC_WRITE, 0, nullptr,
                        OPEN_EXISTING, 0, nullptr);
    if (pipe_ == INVALID_HANDLE_VALUE) {
        _snprintf_s(last_error_, sizeof(last_error_), _TRUNCATE,
                    "Controller IPC is not ready (Win32 %lu)", GetLastError());
        return false;
    }

    DWORD mode = PIPE_READMODE_MESSAGE;
    if (!SetNamedPipeHandleState(pipe_, &mode, nullptr, nullptr)) {
        _snprintf_s(last_error_, sizeof(last_error_), _TRUNCATE,
                    "Cannot configure controller IPC (Win32 %lu)", GetLastError());
        disconnect();
        return false;
    }
    last_error_[0] = 0;
    return true;
}

bool ReplayClient::request(uint32_t type, double value,
                           c3replay::Status *out_status, const char *text,
                           uint32_t flags) {
    if (!out_status || (!connected() && !connect())) return false;

    c3replay::Command cmd = {};
    cmd.magic = c3replay::PROTOCOL_MAGIC;
    cmd.version = c3replay::PROTOCOL_VERSION;
    cmd.size = sizeof(cmd);
    cmd.type = type;
    cmd.request_id = next_request_id_++;
    cmd.flags = flags;
    cmd.value = value;
    if (text) strncpy_s(cmd.text, sizeof(cmd.text), text, _TRUNCATE);

    DWORD sent = 0;
    if (!WriteFile(pipe_, &cmd, sizeof(cmd), &sent, nullptr) || sent != sizeof(cmd)) {
        _snprintf_s(last_error_, sizeof(last_error_), _TRUNCATE,
                    "IPC write failed (Win32 %lu)", GetLastError());
        disconnect();
        return false;
    }

    DWORD started = GetTickCount();
    for (;;) {
        DWORD available = 0;
        if (!PeekNamedPipe(pipe_, nullptr, 0, nullptr, &available, nullptr)) {
            _snprintf_s(last_error_, sizeof(last_error_), _TRUNCATE,
                        "IPC connection lost (Win32 %lu)", GetLastError());
            disconnect();
            return false;
        }
        if (available >= sizeof(*out_status)) break;
        if (GetTickCount() - started > 350) {
            strcpy_s(last_error_, "Controller response timed out");
            disconnect();
            return false;
        }
        Sleep(1);
    }

    DWORD got = 0;
    if (!ReadFile(pipe_, out_status, sizeof(*out_status), &got, nullptr) ||
        got != sizeof(*out_status)) {
        _snprintf_s(last_error_, sizeof(last_error_), _TRUNCATE,
                    "IPC read failed (Win32 %lu)", GetLastError());
        disconnect();
        return false;
    }
    if (out_status->magic != c3replay::PROTOCOL_MAGIC ||
        out_status->version != c3replay::PROTOCOL_VERSION ||
        out_status->size != sizeof(*out_status) ||
        out_status->request_id != cmd.request_id) {
        strcpy_s(last_error_, "Controller protocol mismatch");
        disconnect();
        return false;
    }

    last_error_[0] = 0;
    return true;
}
