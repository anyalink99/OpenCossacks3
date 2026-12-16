#include "tab_actions.h"

#include <windows.h>
#include <shellapi.h>
#include <stdio.h>
#include <string.h>

#include "imgui/imgui.h"
#include "injector.h"

#pragma comment(lib, "shell32.lib")

namespace tab_actions {

static char g_host_dll[MAX_PATH] = {};
static char g_ini_path[MAX_PATH] = {};

// Status text of the last action (shown under the buttons)
static char  g_status[512]    = {};
static DWORD g_status_set_at  = 0;
static bool  g_status_is_error = false;

static void set_status(bool is_error, const char *fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(g_status, sizeof(g_status), fmt, ap);
    va_end(ap);
    g_status_set_at  = GetTickCount();
    g_status_is_error = is_error;
}

void init(const char *host_dll_path, const char *ini_path) {
    strncpy_s(g_host_dll, sizeof(g_host_dll), host_dll_path, _TRUNCATE);
    strncpy_s(g_ini_path, sizeof(g_ini_path), ini_path,      _TRUNCATE);
}

// ── Action handlers ─────────────────────────────────────────────────

static void action_inject() {
    DWORD pid = injector::find_cossacks_pid();
    if (!pid) {
        set_status(true, "Cossacks is not running. Launch the game via Steam first.");
        return;
    }
    if (injector::is_dll_loaded(pid, "c3patch.dll")) {
        set_status(false, "c3patch.dll is already loaded in PID %lu. Re-injection is not needed.", pid);
        return;
    }
    char err[512];
    if (injector::inject_dll(pid, g_host_dll, err, sizeof(err))) {
        set_status(false, "Inject OK -> PID %lu (%s)", pid, g_host_dll);
    } else {
        set_status(true, "Inject FAILED: %s", err);
    }
}

// Triggering an eval flush through INI or a one-shot DLL is not implemented
// yet; instruct the user to toggle hp_bars/unit_groups off for ~1.5s instead.
static void action_force_flush() {
    set_status(false,
        "Force-flush via GUI is not implemented.\n"
        "Workaround: in the Plugins tab, uncheck hp_bars/unit_groups,\n"
        "wait 1.5 sec, then re-enable - the plugin will clear DebugDraw.");
}

static void action_open_in_explorer(const char *path) {
    if (GetFileAttributesA(path) == INVALID_FILE_ATTRIBUTES) {
        set_status(true, "File does not exist: %s", path);
        return;
    }
    // /select,<path> opens Explorer with the file highlighted
    char cmd[MAX_PATH + 16];
    snprintf(cmd, sizeof(cmd), "/select,\"%s\"", path);
    HINSTANCE r = ShellExecuteA(NULL, "open", "explorer.exe", cmd, NULL, SW_SHOWNORMAL);
    if ((INT_PTR)r <= 32) {
        set_status(true, "ShellExecute FAILED (code %lld) for %s", (long long)(INT_PTR)r, path);
    } else {
        set_status(false, "Opened in Explorer: %s", path);
    }
}

static void action_open_log_with_default() {
    char log_path[MAX_PATH];
    strncpy_s(log_path, sizeof(log_path), g_host_dll, _TRUNCATE);
    char *slash = strrchr(log_path, '\\');
    if (slash) strcpy_s(slash + 1, sizeof(log_path) - (slash + 1 - log_path), "c3patch.log");
    if (GetFileAttributesA(log_path) == INVALID_FILE_ATTRIBUTES) {
        set_status(true, "Log file does not exist: %s", log_path);
        return;
    }
    HINSTANCE r = ShellExecuteA(NULL, "open", log_path, NULL, NULL, SW_SHOWNORMAL);
    if ((INT_PTR)r <= 32) {
        set_status(true, "ShellExecute FAILED (code %lld) for %s", (long long)(INT_PTR)r, log_path);
    } else {
        set_status(false, "Opened: %s", log_path);
    }
}

static void action_open_ini() {
    HINSTANCE r = ShellExecuteA(NULL, "open", g_ini_path, NULL, NULL, SW_SHOWNORMAL);
    if ((INT_PTR)r <= 32) {
        set_status(true, "ShellExecute FAILED (code %lld) for %s", (long long)(INT_PTR)r, g_ini_path);
    } else {
        set_status(false, "Opened: %s", g_ini_path);
    }
}

// -- Draw -------------------------------------------------------------

void draw() {
    DWORD pid = injector::find_cossacks_pid();
    bool host_loaded = pid ? injector::is_dll_loaded(pid, "c3patch.dll") : false;

    ImGui::TextWrapped("One-shot actions. Cossacks status is shown in the bottom bar.");
    ImGui::Spacing();
    ImGui::Separator();
    ImGui::Spacing();

    // -- Inject --
    ImGui::SeparatorText("Inject c3patch.dll (host)");
    ImGui::TextWrapped(
        "Loads c3patch.dll into the running cossacks.exe. The host automatically "
        "loads all enabled plugins listed under [loader] in c3patch.ini.");
    ImGui::BeginDisabled(!pid || host_loaded);
    if (ImGui::Button("Inject"))  action_inject();
    ImGui::EndDisabled();
    ImGui::SameLine();
    if (!pid)               ImGui::TextDisabled("(Cossacks not running)");
    else if (host_loaded)   ImGui::TextDisabled("(already loaded in PID %lu)", pid);
    else                    ImGui::TextDisabled("(ready to inject into PID %lu)", pid);

    ImGui::Spacing();

    // -- Force-flush --
    ImGui::SeparatorText("Clear visuals (DebugDraw / DebugText)");
    ImGui::TextWrapped(
        "If visual artifacts from hp_bars/unit_groups remain on screen - for "
        "example, if a plugin was disabled mid-tick before clearing.");
    if (ImGui::Button("Force flush"))  action_force_flush();

    ImGui::Spacing();

    // -- Open files --
    ImGui::SeparatorText("Files");
    if (ImGui::Button("Open c3patch.log in editor"))  action_open_log_with_default();
    ImGui::SameLine();
    if (ImGui::Button("Show log in Explorer")) {
        char log_path[MAX_PATH];
        strncpy_s(log_path, sizeof(log_path), g_host_dll, _TRUNCATE);
        char *slash = strrchr(log_path, '\\');
        if (slash) strcpy_s(slash + 1, sizeof(log_path) - (slash + 1 - log_path), "c3patch.log");
        action_open_in_explorer(log_path);
    }

    if (ImGui::Button("Open c3patch.ini in editor"))  action_open_ini();
    ImGui::SameLine();
    if (ImGui::Button("Show INI in Explorer"))          action_open_in_explorer(g_ini_path);

    ImGui::Spacing();
    ImGui::Separator();
    ImGui::Spacing();

    // ── Status line (last action result) ──
    if (g_status[0]) {
        DWORD age = GetTickCount() - g_status_set_at;
        float alpha = 1.0f;
        if (age > 8000) alpha = 1.0f - (age - 8000) / 4000.0f;
        if (alpha < 0.0f) { g_status[0] = '\0'; }
        else {
            ImVec4 col = g_status_is_error
                ? ImVec4(1.0f, 0.4f, 0.4f, alpha)
                : ImVec4(0.4f, 1.0f, 0.4f, alpha);
            ImGui::PushStyleColor(ImGuiCol_Text, col);
            ImGui::TextWrapped("%s", g_status);
            ImGui::PopStyleColor();
        }
    }
}

}  // namespace tab_actions
