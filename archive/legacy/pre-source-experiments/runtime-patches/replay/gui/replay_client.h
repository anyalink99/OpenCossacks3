#pragma once

#include <windows.h>
#include "../c3replay_protocol.h"

class ReplayClient {
public:
    ReplayClient();
    ~ReplayClient();

    void set_process(DWORD pid);
    void disconnect();
    bool connect();
    bool connected() const { return pipe_ != INVALID_HANDLE_VALUE; }
    DWORD process_id() const { return pid_; }

    bool request(uint32_t type, double value, c3replay::Status *out_status,
                 const char *text = nullptr, uint32_t flags = 0);
    const char *last_error() const { return last_error_; }

private:
    HANDLE pipe_;
    DWORD pid_;
    uint32_t next_request_id_;
    char last_error_[256];
};
