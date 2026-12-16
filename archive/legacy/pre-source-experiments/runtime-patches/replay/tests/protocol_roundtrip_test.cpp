#include <windows.h>
#include <stdio.h>
#include <string.h>

#include "../gui/replay_client.h"

static volatile LONG g_server_ok = 0;

static DWORD WINAPI server_thread(void*) {
    char name[128];
    c3replay::make_pipe_name(GetCurrentProcessId(), name, sizeof(name));
    HANDLE pipe = CreateNamedPipeA(name, PIPE_ACCESS_DUPLEX,
        PIPE_TYPE_MESSAGE | PIPE_READMODE_MESSAGE | PIPE_WAIT,
        1, sizeof(c3replay::Status), sizeof(c3replay::Command), 0, nullptr);
    if (pipe == INVALID_HANDLE_VALUE) return 1;
    if (!ConnectNamedPipe(pipe, nullptr) && GetLastError() != ERROR_PIPE_CONNECTED) {
        CloseHandle(pipe);
        return 2;
    }
    c3replay::Command command = {};
    DWORD got = 0;
    if (!ReadFile(pipe, &command, sizeof(command), &got, nullptr) ||
        got != sizeof(command)) {
        CloseHandle(pipe);
        return 3;
    }
    bool valid = command.magic == c3replay::PROTOCOL_MAGIC &&
                 command.version == c3replay::PROTOCOL_VERSION &&
                 command.size == sizeof(command) &&
                 command.type == c3replay::CMD_SET_CHECKPOINT_SETTINGS &&
                 command.value == 45.0 && command.flags == 12;

    c3replay::Status status = {};
    status.magic = c3replay::PROTOCOL_MAGIC;
    status.version = c3replay::PROTOCOL_VERSION;
    status.size = sizeof(status);
    status.request_id = command.request_id;
    status.process_id = GetCurrentProcessId();
    status.controller_state = c3replay::STATE_READY;
    status.replay_mode = 1;
    status.total_seconds = 123.5;
    status.checkpoint_count = 2;
    status.checkpoint_total_count = 12;
    status.checkpoint_interval_seconds = 150;
    status.checkpoint_limit = 0;
    status.checkpoint_seconds[0] = 30.0;
    status.checkpoint_seconds[1] = 90.0;
    strcpy_s(status.replay_path, "C:\\profile\\current.rep");
    strcpy_s(status.message, valid ? "roundtrip ok" : "bad command");
    if (!valid) status.error_code = c3replay::C3R_ERR_BAD_COMMAND;
    DWORD sent = 0;
    WriteFile(pipe, &status, sizeof(status), &sent, nullptr);
    FlushFileBuffers(pipe);
    InterlockedExchange(&g_server_ok, valid && sent == sizeof(status));
    DisconnectNamedPipe(pipe);
    CloseHandle(pipe);
    return 0;
}

int main() {
    HANDLE thread = CreateThread(nullptr, 0, server_thread, nullptr, 0, nullptr);
    if (!thread) return 1;
    Sleep(50);
    ReplayClient client;
    client.set_process(GetCurrentProcessId());
    c3replay::Status status;
    bool ok = client.request(c3replay::CMD_SET_CHECKPOINT_SETTINGS, 45.0,
                             &status, nullptr, 12);
    WaitForSingleObject(thread, 2000);
    CloseHandle(thread);
    if (!ok || !g_server_ok || status.replay_mode != 1 ||
        status.total_seconds != 123.5 ||
        status.checkpoint_count != 2 ||
        status.checkpoint_total_count != 12 ||
        status.checkpoint_interval_seconds != 150 ||
        status.checkpoint_limit != 0 ||
        status.checkpoint_seconds[0] != 30.0 ||
        status.checkpoint_seconds[1] != 90.0 ||
        strcmp(status.message, "roundtrip ok") != 0) {
        fprintf(stderr, "roundtrip failed: client=%d server=%ld error=%s\n",
                ok ? 1 : 0, g_server_ok, client.last_error());
        return 1;
    }
    printf("protocol v%u roundtrip ok: Command=%zu Status=%zu\n",
           c3replay::PROTOCOL_VERSION,
           sizeof(c3replay::Command), sizeof(c3replay::Status));
    return 0;
}
