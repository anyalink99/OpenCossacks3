#include <windows.h>
#include <stdio.h>
#include <stdlib.h>

#include "../gui/replay_client.h"

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "usage: ipc_probe.exe <pid> [status|pause|play|toggle|"
                        "speed N|seek SEC|relative SEC|cancel|file PATH]\n");
        return 2;
    }
    DWORD pid = (DWORD)strtoul(argv[1], nullptr, 10);
    uint32_t command = c3replay::CMD_GET_STATUS;
    double value = 0.0;
    const char *text = nullptr;
    if (argc >= 3) {
        if (_stricmp(argv[2], "status") == 0) command = c3replay::CMD_GET_STATUS;
        else if (_stricmp(argv[2], "pause") == 0) { command = c3replay::CMD_SET_PAUSED; value = 1; }
        else if (_stricmp(argv[2], "play") == 0) command = c3replay::CMD_SET_PAUSED;
        else if (_stricmp(argv[2], "toggle") == 0) command = c3replay::CMD_TOGGLE_PAUSE;
        else if (_stricmp(argv[2], "speed") == 0 && argc >= 4) {
            command = c3replay::CMD_SET_SPEED; value = atof(argv[3]);
        } else if (_stricmp(argv[2], "seek") == 0 && argc >= 4) {
            command = c3replay::CMD_SEEK; value = atof(argv[3]);
        } else if (_stricmp(argv[2], "relative") == 0 && argc >= 4) {
            command = c3replay::CMD_SEEK_RELATIVE; value = atof(argv[3]);
        } else if (_stricmp(argv[2], "cancel") == 0) command = c3replay::CMD_CANCEL_SEEK;
        else if (_stricmp(argv[2], "file") == 0 && argc >= 4) {
            command = c3replay::CMD_SET_REPLAY_FILE; text = argv[3];
        } else {
            fprintf(stderr, "invalid command\n");
            return 2;
        }
    }
    ReplayClient client;
    client.set_process(pid);
    c3replay::Status status;
    if (!client.request(command, value, &status, text)) {
        fprintf(stderr, "IPC error: %s\n", client.last_error());
        return 1;
    }
    printf("pid=%lu state=%u error=%u mode=%d paused=%u "
           "time=%.3f/%.3f cursor=%d/%d speed=%.2f path=%s message=%s\n",
           (unsigned long)status.process_id,
           status.controller_state, status.error_code, status.replay_mode,
           status.paused, status.current_seconds, status.total_seconds,
           status.package_cursor, status.package_count,
           status.speed_multiplier, status.replay_path, status.message);
    return 0;
}
