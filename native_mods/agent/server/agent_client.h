#pragma once

#include <windows.h>
#include <stddef.h>
#include "../c3agent_protocol.h"

class AgentClient {
public:
    AgentClient();
    ~AgentClient();

    void set_process(DWORD pid);
    void disconnect();
    bool connect();
    bool request(const c3agent::Command &command,
                 c3agent::Response *response);
    bool connected() const { return pipe_ != INVALID_HANDLE_VALUE; }
    DWORD process_id() const { return pid_; }
    uint32_t next_request_id() { return next_request_id_++; }
    const char *last_error() const { return last_error_; }

private:
    HANDLE pipe_;
    DWORD pid_;
    uint32_t next_request_id_;
    char last_error_[256];
};

