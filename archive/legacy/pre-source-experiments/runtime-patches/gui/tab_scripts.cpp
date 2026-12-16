#include "tab_scripts.h"

#include <windows.h>
#include <stdio.h>
#include <string.h>

#include "imgui/imgui.h"

namespace tab_scripts {

static char g_dist_dir[MAX_PATH] = {};

// Large script buffer. ImGui::InputTextMultiline requires a fixed-size buffer.
static char g_script_buf[16384] =
    "// Inline DWS-pascal script. Click Run to send to host.\n"
    "// Output via Log(...) appears in the Log tab.\n"
    "// Example:\n"
    "//\n"
    "// var i, plh, count: Integer;\n"
    "// for i := 0 to gc_MaxPlayerCount-1 do begin\n"
    "//   plh := GetPlayerHandleByIndex(i);\n"
    "//   if plh = 0 then continue;\n"
    "//   count := GetPlayerGameObjectsCountByHandle(plh);\n"
    "//   Log('player ' + IntToStr(i) + ': ' + IntToStr(count) + ' objects');\n"
    "// end;\n"
    "\n"
    "Log('hello from inline editor');\n";

static char g_last_status[256] = "";
static DWORD g_status_set_at = 0;
static bool  g_status_error = false;

void init(const char *dist_dir) {
    strncpy_s(g_dist_dir, sizeof(g_dist_dir), dist_dir, _TRUNCATE);
}

static void set_status(bool error, const char *msg) {
    strncpy_s(g_last_status, sizeof(g_last_status), msg, _TRUNCATE);
    g_status_set_at = GetTickCount();
    g_status_error = error;
}

static void run_script() {
    if (!g_script_buf[0]) {
        set_status(true, "Script is empty");
        return;
    }
    char path[MAX_PATH];
    snprintf(path, sizeof(path), "%sinline_script.dws", g_dist_dir);
    HANDLE h = CreateFileA(path, GENERIC_WRITE, FILE_SHARE_READ,
                            nullptr, CREATE_ALWAYS,
                            FILE_ATTRIBUTE_NORMAL, nullptr);
    if (h == INVALID_HANDLE_VALUE) {
        char buf[512];
        snprintf(buf, sizeof(buf), "Failed to write %s (err %lu)",
                 path, GetLastError());
        set_status(true, buf);
        return;
    }
    DWORD written = 0;
    DWORD len = (DWORD)strlen(g_script_buf);
    BOOL ok = WriteFile(h, g_script_buf, len, &written, nullptr);
    CloseHandle(h);
    if (!ok || written != len) {
        set_status(true, "WriteFile failed");
        return;
    }
    char buf[256];
    snprintf(buf, sizeof(buf),
             "Sent %lu bytes to host (eval pending — see Log tab)", len);
    set_status(false, buf);
}

void draw() {
    ImGui::TextWrapped(
        "Inline DWS-pascal scripting. Click Run -> script is written to "
        "dist/inline_script.dws, host picks it up and evaluates it. Output "
        "from Log(...) appears in the Log tab with the [dws_log] prefix.");
    ImGui::Spacing();
    ImGui::Separator();
    ImGui::Spacing();

    // Buttons
    if (ImGui::Button("Run")) run_script();
    ImGui::SameLine();
    if (ImGui::Button("Clear")) g_script_buf[0] = '\0';
    ImGui::SameLine();
    ImGui::TextDisabled("(host should be injected for Run to do anything)");

    ImGui::Spacing();

    // Status line
    if (g_last_status[0]) {
        DWORD age = GetTickCount() - g_status_set_at;
        if (age < 12000) {
            ImVec4 col = g_status_error
                ? ImVec4(1.0f, 0.4f, 0.4f, 1.0f)
                : ImVec4(0.4f, 1.0f, 0.4f, 1.0f);
            ImGui::PushStyleColor(ImGuiCol_Text, col);
            ImGui::TextWrapped("%s", g_last_status);
            ImGui::PopStyleColor();
        } else {
            g_last_status[0] = '\0';
        }
    }

    ImGui::Spacing();

    // Multi-line editor
    ImVec2 avail = ImGui::GetContentRegionAvail();
    ImGui::InputTextMultiline("##script", g_script_buf, sizeof(g_script_buf),
                               avail, ImGuiInputTextFlags_AllowTabInput);
}

}  // namespace tab_scripts
