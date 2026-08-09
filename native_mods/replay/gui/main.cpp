#include <windows.h>
#include <d3d11.h>
#include <shellapi.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

#include "imgui.h"
#include "backends/imgui_impl_win32.h"
#include "backends/imgui_impl_dx11.h"

#include "../../gui/injector.h"
#include "resource.h"
#include "replay_client.h"

#pragma comment(lib, "d3d11.lib")
#pragma comment(lib, "dxgi.lib")
#pragma comment(lib, "d3dcompiler.lib")
#pragma comment(lib, "shell32.lib")

static ID3D11Device *g_device = nullptr;
static ID3D11DeviceContext *g_context = nullptr;
static IDXGISwapChain *g_swap_chain = nullptr;
static ID3D11RenderTargetView *g_render_target = nullptr;
static UINT g_resize_w = 0, g_resize_h = 0;

static char g_controller_dll[MAX_PATH] = {};
static char g_controller_basename[MAX_PATH] = {};
static ReplayClient g_client;
static c3replay::Status g_status = {};
static bool g_have_status = false;
static char g_activity[384] = "Ожидание запуска Cossacks 3";
static double g_slider_seconds = 0.0;
static bool g_slider_active = false;
static bool g_fast_package_seek = false;
static int g_seek_speed_multiplier = 20;
static int g_checkpoint_interval_seconds = 150;
static int g_checkpoint_limit = 0;
static bool g_checkpoint_settings_initialized = false;
static char g_last_seek_origin[96] = {};

bool CreateDeviceD3D(HWND hwnd);
void CleanupDeviceD3D();
void CreateRenderTarget();
void CleanupRenderTarget();
LRESULT WINAPI WndProc(HWND hwnd, UINT msg, WPARAM wparam, LPARAM lparam);
extern IMGUI_IMPL_API LRESULT ImGui_ImplWin32_WndProcHandler(HWND, UINT, WPARAM, LPARAM);

static void set_activity(const char *text) {
    strncpy_s(g_activity, sizeof(g_activity), text ? text : "", _TRUNCATE);
}

static void describe_seek_origin(double target_seconds,
                                 char *out, size_t out_size);

static bool send_command(uint32_t type, double value = 0.0,
                         const char *text = nullptr, uint32_t flags = 0) {
    c3replay::Status response;
    if (!g_client.request(type, value, &response, text, flags)) {
        g_have_status = false;
        set_activity(g_client.last_error());
        return false;
    }
    g_status = response;
    g_have_status = true;
    if (response.message[0]) set_activity(response.message);
    return response.error_code == c3replay::C3R_ERR_NONE;
}

static bool send_progress_command(uint32_t type, double value = 0.0) {
    uint32_t flags = 0;
    if ((type == c3replay::CMD_SEEK ||
         type == c3replay::CMD_SEEK_RELATIVE)) {
        double target = type == c3replay::CMD_SEEK_RELATIVE
                      ? g_status.current_seconds + value : value;
        if (target < 0.0) target = 0.0;
        if (g_status.total_seconds > 0.0 && target > g_status.total_seconds)
            target = g_status.total_seconds;
        describe_seek_origin(target, g_last_seek_origin,
                             sizeof(g_last_seek_origin));
        if (g_fast_package_seek)
            flags |= c3replay::SEEK_FLAG_FAST_PACKAGES;
        else
            flags |= ((uint32_t)g_seek_speed_multiplier <<
                      c3replay::SEEK_SPEED_SHIFT) & c3replay::SEEK_SPEED_MASK;
    }
    return send_command(type, value, nullptr, flags);
}

static void format_time(double seconds, char *out, size_t out_size) {
    if (!_finite(seconds) || seconds < 0.0) seconds = 0.0;
    unsigned total = (unsigned)(seconds + 0.5);
    unsigned h = total / 3600;
    unsigned m = (total / 60) % 60;
    unsigned s = total % 60;
    if (h) _snprintf_s(out, out_size, _TRUNCATE, "%u:%02u:%02u", h, m, s);
    else _snprintf_s(out, out_size, _TRUNCATE, "%02u:%02u", m, s);
}

static bool checkpoint_for_target(double target_seconds,
                                  double *checkpoint_seconds) {
    bool found = false;
    double best = 0.0;
    uint32_t count = g_status.checkpoint_count;
    if (count > c3replay::STATUS_CHECKPOINT_CAPACITY)
        count = c3replay::STATUS_CHECKPOINT_CAPACITY;
    for (uint32_t i = 0; i < count; ++i) {
        double value = g_status.checkpoint_seconds[i];
        if (!_finite(value) || value < 0.0 ||
            value > target_seconds + 0.01)
            continue;
        if (!found || value > best) {
            best = value;
            found = true;
        }
    }
    if (found && checkpoint_seconds) *checkpoint_seconds = best;
    return found;
}

static void describe_seek_origin(double target_seconds,
                                 char *out, size_t out_size) {
    if (!out || out_size == 0) return;
    out[0] = 0;
    if (!g_have_status || target_seconds + 0.01 >= g_status.current_seconds)
        return;
    double checkpoint = 0.0;
    if (checkpoint_for_target(target_seconds, &checkpoint)) {
        char time_text[32];
        format_time(checkpoint, time_text, sizeof(time_text));
        _snprintf_s(out, out_size, _TRUNCATE,
                    "Назад • со снимка %s", time_text);
    } else {
        _snprintf_s(out, out_size, _TRUNCATE,
                    "Назад • с начала реплея");
    }
}

static void show_seek_tooltip(const char *action, double target_seconds) {
    char origin[96];
    describe_seek_origin(target_seconds, origin, sizeof(origin));
    if (origin[0]) ImGui::SetTooltip("%s\n%s", action, origin);
    else ImGui::SetTooltip("%s", action);
}

static const char *replay_basename() {
    const char *path = g_status.replay_path;
    const char *a = strrchr(path, '\\');
    const char *b = strrchr(path, '/');
    const char *p = a;
    if (!p || (b && b > p)) p = b;
    return p ? p + 1 : path;
}

static const char *acp_to_utf8(const char *input) {
    static char output[1040];
    output[0] = 0;
    if (!input || !*input) return output;
    wchar_t wide[520];
    int wn = MultiByteToWideChar(CP_ACP, 0, input, -1, wide,
                                 (int)(sizeof(wide) / sizeof(wide[0])));
    if (!wn) return input;
    int n = WideCharToMultiByte(CP_UTF8, 0, wide, -1, output,
                                sizeof(output), nullptr, nullptr);
    return n ? output : input;
}

static void open_replay_folder() {
    if (!g_status.replay_path[0]) return;
    char path[520];
    strncpy_s(path, sizeof(path), g_status.replay_path, _TRUNCATE);
    char *a = strrchr(path, '\\');
    char *b = strrchr(path, '/');
    char *slash = a;
    if (!slash || (b && b > slash)) slash = b;
    if (slash) *slash = 0;
    if (path[0]) ShellExecuteA(nullptr, "open", path, nullptr, nullptr, SW_SHOWNORMAL);
}

static void draw_connection_header(DWORD pid, bool dll_loaded,
                                   bool controller_update_required) {
    ImGui::PushStyleVar(ImGuiStyleVar_ChildRounding, 8.0f);
    ImGui::PushStyleColor(ImGuiCol_ChildBg, ImVec4(0.075f, 0.085f, 0.105f, 1.0f));
    ImGui::BeginChild("connection", ImVec2(0, 82), true);

    ImVec4 green(0.35f, 0.90f, 0.55f, 1.0f);
    ImVec4 amber(1.00f, 0.68f, 0.25f, 1.0f);
    ImVec4 muted(0.58f, 0.62f, 0.70f, 1.0f);
    if (!pid) {
        ImGui::TextColored(muted, "Игра не запущена");
        ImGui::TextDisabled("Запустите Cossacks 3. Контроллер подключится автоматически.");
    } else if (!dll_loaded) {
        ImGui::TextColored(amber, "Cossacks 3 найден — подключаю контроллер...");
        ImGui::TextDisabled("PID %lu", pid);
    } else if (controller_update_required) {
        ImGui::TextColored(amber, "В игре уже загружена другая версия контроллера");
        ImGui::TextDisabled("Перезапустите Cossacks 3 для безопасного обновления.");
    } else if (!g_client.connected() || !g_have_status) {
        ImGui::TextColored(amber, "Контроллер загружен — ожидаю IPC...");
        ImGui::TextDisabled("PID %lu", pid);
    } else if (g_status.controller_state == c3replay::STATE_ERROR) {
        ImGui::TextColored(ImVec4(1.0f, 0.38f, 0.38f, 1.0f), "Ошибка контроллера");
        ImGui::TextWrapped("%s", g_status.message);
    } else if (g_status.replay_mode != 1) {
        ImGui::TextColored(amber, "Игра подключена — реплей не открыт");
        ImGui::TextDisabled("Откройте нужный replay обычным способом в меню игры.");
    } else {
        ImGui::TextColored(green, "Реплей подключен");
        ImGui::Text("%s", replay_basename()[0]
                   ? acp_to_utf8(replay_basename()) : "Имя .rep пока не захвачено");
        ImGui::SameLine();
        ImGui::TextDisabled("  •  пакеты %d / %d",
                            g_status.package_cursor, g_status.package_count);
    }
    ImGui::EndChild();
    ImGui::PopStyleColor();
    ImGui::PopStyleVar();
}

static bool replay_ready() {
    return g_have_status && g_status.replay_mode == 1 &&
           g_status.controller_state != c3replay::STATE_ERROR;
}

static void draw_timeline() {
    bool ready = replay_ready();
    bool busy = ready && (g_status.controller_state == c3replay::STATE_SEEKING_FORWARD ||
                          g_status.controller_state == c3replay::STATE_RELOADING);
    if (!g_slider_active && ready) g_slider_seconds = g_status.current_seconds;

    char now_text[32], total_text[32];
    format_time(ready ? g_status.current_seconds : 0.0, now_text, sizeof(now_text));
    format_time(ready ? g_status.total_seconds : 0.0, total_text, sizeof(total_text));

    ImGui::BeginDisabled(!ready);
    ImGui::TextDisabled("РЕЖИМ ПЕРЕМОТКИ");
    ImGui::SameLine();
    ImGui::BeginDisabled(busy);
    if (ImGui::RadioButton("Точная", !g_fast_package_seek))
        g_fast_package_seek = false;
    if (ImGui::IsItemHovered())
        ImGui::SetTooltip("Ускоренно проигрывает всю симуляцию; корректные позиции юнитов");
    ImGui::SameLine();
    if (ImGui::RadioButton("Быстрая", g_fast_package_seek))
        g_fast_package_seek = true;
    if (ImGui::IsItemHovered())
        ImGui::SetTooltip("Пакетный скачок: почти мгновенно, но движение юнитов не догоняет время");
    ImGui::EndDisabled();

    ImGui::TextDisabled("СКОРОСТЬ ТОЧНОЙ");
    ImGui::SameLine();
    ImGui::BeginDisabled(busy || g_fast_package_seek);
    ImGui::SetNextItemWidth(190.0f);
    ImGui::SliderInt("##seek_speed", &g_seek_speed_multiplier, 2, 20, "%d×",
                     ImGuiSliderFlags_AlwaysClamp);
    if (ImGui::IsItemHovered())
        ImGui::SetTooltip("Скорость полноценной симуляции во время точной перемотки");
    ImGui::EndDisabled();

    ImGui::TextDisabled("ТАЙМЛАЙН");
    ImGui::SameLine(ImGui::GetContentRegionAvail().x - 100.0f);
    ImGui::Text("%s / %s", now_text, total_text);

    double min_value = 0.0;
    double max_value = ready && g_status.total_seconds > 0.0
                     ? g_status.total_seconds : 1.0;
    ImGui::SetNextItemWidth(-1);
    ImGui::SliderScalar("##timeline", ImGuiDataType_Double,
                        &g_slider_seconds, &min_value, &max_value, "",
                        ImGuiSliderFlags_AlwaysClamp);
    ImVec2 timeline_min = ImGui::GetItemRectMin();
    ImVec2 timeline_max = ImGui::GetItemRectMax();
    float timeline_width = timeline_max.x - timeline_min.x;
    ImDrawList *timeline_draw = ImGui::GetWindowDrawList();
    const ImU32 checkpoint_color = IM_COL32(232, 174, 88, 255);
    uint32_t checkpoint_count = g_status.checkpoint_count;
    if (checkpoint_count > c3replay::STATUS_CHECKPOINT_CAPACITY)
        checkpoint_count = c3replay::STATUS_CHECKPOINT_CAPACITY;
    for (uint32_t i = 0; i < checkpoint_count; ++i) {
        double checkpoint = g_status.checkpoint_seconds[i];
        if (!_finite(checkpoint) || checkpoint < min_value ||
            checkpoint > max_value || timeline_width <= 0.0f)
            continue;
        float x = timeline_min.x + timeline_width *
                  (float)((checkpoint - min_value) / (max_value - min_value));
        timeline_draw->AddLine(ImVec2(x, timeline_min.y + 3.0f),
                               ImVec2(x, timeline_max.y - 3.0f),
                               checkpoint_color, 2.0f);
        timeline_draw->AddTriangleFilled(
            ImVec2(x, timeline_min.y + 1.0f),
            ImVec2(x - 4.0f, timeline_min.y + 6.0f),
            ImVec2(x + 4.0f, timeline_min.y + 6.0f),
            checkpoint_color);
    }

    bool timeline_hovered = ImGui::IsItemHovered();
    double hover_seconds = -1.0;
    if (timeline_hovered) {
        float fraction = timeline_width > 0.0f
                       ? (ImGui::GetIO().MousePos.x - timeline_min.x) /
                         timeline_width
                       : 0.0f;
        if (fraction < 0.0f) fraction = 0.0f;
        if (fraction > 1.0f) fraction = 1.0f;
        hover_seconds = min_value + (max_value - min_value) * fraction;
        char hover_text[32], origin[96];
        format_time(hover_seconds, hover_text, sizeof(hover_text));
        describe_seek_origin(hover_seconds, origin, sizeof(origin));

        double marker_time = 0.0;
        bool marker_hovered = false;
        float best_distance = 7.0f;
        for (uint32_t i = 0; i < checkpoint_count; ++i) {
            double checkpoint = g_status.checkpoint_seconds[i];
            float marker_x = timeline_min.x + timeline_width *
                (float)((checkpoint - min_value) / (max_value - min_value));
            float distance = fabsf(ImGui::GetIO().MousePos.x - marker_x);
            if (distance < best_distance) {
                best_distance = distance;
                marker_time = checkpoint;
                marker_hovered = true;
            }
        }
        if (marker_hovered) {
            char marker_text[32];
            format_time(marker_time, marker_text, sizeof(marker_text));
            if (origin[0])
                ImGui::SetTooltip("Снимок %s\nПерейти к %s\n%s",
                                  marker_text, hover_text, origin);
            else
                ImGui::SetTooltip("Снимок %s\nПерейти к %s",
                                  marker_text, hover_text);
        } else if (origin[0]) {
            ImGui::SetTooltip("Перейти к %s\n%s", hover_text, origin);
        } else {
            ImGui::SetTooltip("Перейти к %s", hover_text);
        }
    }
    g_slider_active = ImGui::IsItemActive();
    if (ImGui::IsItemDeactivatedAfterEdit())
        send_progress_command(c3replay::CMD_SEEK, g_slider_seconds);

    char preview[128] = {};
    if (timeline_hovered)
        describe_seek_origin(hover_seconds, preview, sizeof(preview));
    else if (g_slider_active)
        describe_seek_origin(g_slider_seconds, preview, sizeof(preview));
    if (preview[0]) {
        ImGui::TextColored(ImVec4(0.91f, 0.68f, 0.35f, 1.0f), "%s", preview);
    } else if (checkpoint_count > 0) {
        char latest[32];
        format_time(g_status.checkpoint_seconds[checkpoint_count - 1],
                    latest, sizeof(latest));
        if (g_status.checkpoint_total_count > checkpoint_count)
            ImGui::TextDisabled("Снимки: %u • на шкале последние %u • последний %s",
                                g_status.checkpoint_total_count,
                                checkpoint_count, latest);
        else
            ImGui::TextDisabled("Снимки: %u • последний %s",
                                checkpoint_count, latest);
    } else {
        ImGui::TextDisabled("Снимков пока нет • rewind начнётся с начала реплея");
    }

    float width = ImGui::GetContentRegionAvail().x;
    float button_w = (width - ImGui::GetStyle().ItemSpacing.x * 6.0f) / 7.0f;
    if (ImGui::Button("|<", ImVec2(button_w, 38))) send_progress_command(c3replay::CMD_SEEK, 0.0);
    if (ImGui::IsItemHovered()) show_seek_tooltip("В начало", 0.0);
    ImGui::SameLine();
    if (ImGui::Button("-60", ImVec2(button_w, 38))) send_progress_command(c3replay::CMD_SEEK_RELATIVE, -60.0);
    if (ImGui::IsItemHovered())
        show_seek_tooltip("Назад на 60 секунд",
                          g_status.current_seconds > 60.0
                          ? g_status.current_seconds - 60.0 : 0.0);
    ImGui::SameLine();
    if (ImGui::Button("-10", ImVec2(button_w, 38))) send_progress_command(c3replay::CMD_SEEK_RELATIVE, -10.0);
    if (ImGui::IsItemHovered())
        show_seek_tooltip("Назад на 10 секунд",
                          g_status.current_seconds > 10.0
                          ? g_status.current_seconds - 10.0 : 0.0);
    ImGui::SameLine();

    const bool paused = g_status.paused != 0;
    if (ImGui::Button(paused ? "Пуск" : "Пауза", ImVec2(button_w, 38))) {
        if (paused) send_progress_command(c3replay::CMD_TOGGLE_PAUSE);
        else send_command(c3replay::CMD_TOGGLE_PAUSE);
    }
    if (ImGui::IsItemHovered()) ImGui::SetTooltip(paused ? "Воспроизвести" : "Пауза");
    ImGui::SameLine();
    if (ImGui::Button("+10", ImVec2(button_w, 38))) send_progress_command(c3replay::CMD_SEEK_RELATIVE, 10.0);
    ImGui::SameLine();
    if (ImGui::Button("+60", ImVec2(button_w, 38))) send_progress_command(c3replay::CMD_SEEK_RELATIVE, 60.0);
    ImGui::SameLine();
    if (ImGui::Button(">|", ImVec2(button_w, 38))) send_progress_command(c3replay::CMD_SEEK, g_status.total_seconds);
    if (ImGui::IsItemHovered()) ImGui::SetTooltip("В конец");
    ImGui::EndDisabled();

    if (busy) {
        float fraction = g_status.total_seconds > 0.0
                       ? (float)(g_status.current_seconds / g_status.total_seconds) : 0.0f;
        const char *label = g_status.controller_state == c3replay::STATE_RELOADING
                          ? (g_last_seek_origin[0]
                             ? g_last_seek_origin
                             : "Восстановление для перемотки назад...")
                          : (g_fast_package_seek
                             ? "Быстрая пакетная перемотка..."
                             : "Точная перемотка симуляции...");
        ImGui::ProgressBar(fraction, ImVec2(-90.0f, 20.0f), label);
        ImGui::SameLine();
        if (ImGui::Button("Стоп")) send_command(c3replay::CMD_CANCEL_SEEK);
    } else {
        ImGui::Dummy(ImVec2(0, 24));
    }
}

static void apply_checkpoint_settings() {
    if (g_checkpoint_interval_seconds < 10)
        g_checkpoint_interval_seconds = 10;
    if (g_checkpoint_interval_seconds > 3600)
        g_checkpoint_interval_seconds = 3600;
    if (g_checkpoint_limit < 0) g_checkpoint_limit = 0;
    if (g_checkpoint_limit > 4096) g_checkpoint_limit = 4096;
    send_command(c3replay::CMD_SET_CHECKPOINT_SETTINGS,
                 (double)g_checkpoint_interval_seconds, nullptr,
                 (uint32_t)g_checkpoint_limit);
}

static void draw_checkpoint_settings() {
    if (g_have_status && !g_checkpoint_settings_initialized) {
        if (g_status.checkpoint_interval_seconds >= 10)
            g_checkpoint_interval_seconds =
                (int)g_status.checkpoint_interval_seconds;
        g_checkpoint_limit = (int)g_status.checkpoint_limit;
        g_checkpoint_settings_initialized = true;
    }

    ImGui::TextDisabled("СНИМКИ");
    ImGui::SameLine();
    ImGui::TextUnformatted("каждые");
    ImGui::SameLine();
    ImGui::BeginDisabled(!g_have_status);
    ImGui::SetNextItemWidth(100.0f);
    ImGui::InputInt("##checkpoint_interval", &g_checkpoint_interval_seconds,
                    10, 60);
    bool apply = ImGui::IsItemDeactivatedAfterEdit();
    if (ImGui::IsItemHovered())
        ImGui::SetTooltip("Интервал по времени реплея: от 10 до 3600 секунд");
    ImGui::SameLine();
    ImGui::TextUnformatted("секунд");
    ImGui::SameLine();
    bool unlimited = g_checkpoint_limit == 0;
    if (ImGui::Checkbox("Без лимита", &unlimited)) {
        g_checkpoint_limit = unlimited ? 0 : 8;
        apply = true;
    }
    if (ImGui::IsItemHovered())
        ImGui::SetTooltip("Без лимита снимки занимают всё больше места во временной папке");
    if (!unlimited) {
        ImGui::SameLine();
        ImGui::TextUnformatted("лимит");
        ImGui::SameLine();
        ImGui::SetNextItemWidth(100.0f);
        ImGui::InputInt("##checkpoint_limit", &g_checkpoint_limit, 1, 8);
        if (ImGui::IsItemDeactivatedAfterEdit()) apply = true;
        if (ImGui::IsItemHovered())
            ImGui::SetTooltip("Старые снимки удаляются после достижения лимита; максимум 4096");
    }
    ImGui::EndDisabled();
    if (apply) apply_checkpoint_settings();
}

static void draw_speed_and_info() {
    bool ready = replay_ready();
    ImGui::Separator();
    ImGui::TextDisabled("СКОРОСТЬ");
    ImGui::BeginDisabled(!ready);
    const double speeds[] = {0.5, 1.0, 2.0, 4.0, 10.0};
    const char *labels[] = {"0.5×", "1×", "2×", "4×", "10×"};
    for (int i = 0; i < 5; ++i) {
        if (i) ImGui::SameLine();
        bool selected = fabs(g_status.speed_multiplier - speeds[i]) < 0.01;
        if (selected) ImGui::PushStyleColor(ImGuiCol_Button, ImVec4(0.18f, 0.48f, 0.72f, 1.0f));
        if (ImGui::Button(labels[i], ImVec2(72, 32)))
            send_command(c3replay::CMD_SET_SPEED, speeds[i]);
        if (selected) ImGui::PopStyleColor();
    }
    if (g_status.replay_path[0]) {
        ImGui::SameLine();
        if (strchr(g_status.replay_path, '\\') || strchr(g_status.replay_path, '/')) {
            if (ImGui::Button("Открыть папку реплеев", ImVec2(190, 32)))
                open_replay_folder();
        }
    }
    ImGui::EndDisabled();

    ImGui::Spacing();
    draw_checkpoint_settings();
    ImGui::Spacing();
    ImGui::TextDisabled("%s", g_activity);
}

static bool get_checkpoint_root(char *out, size_t out_size) {
    if (!out || out_size == 0) return false;
    char temp[MAX_PATH];
    DWORD length = GetTempPathA(sizeof(temp), temp);
    if (!length || length >= sizeof(temp)) return false;
    _snprintf_s(out, out_size, _TRUNCATE,
                "%sc3replay-checkpoints", temp);
    return true;
}

static void delete_checkpoint_maps_in_directory(const char *directory) {
    if (!directory || !*directory) return;
    char pattern[MAX_PATH];
    _snprintf_s(pattern, sizeof(pattern), _TRUNCATE,
                "%s\\checkpoint_*.map", directory);
    WIN32_FIND_DATAA found = {};
    HANDLE search = FindFirstFileA(pattern, &found);
    if (search != INVALID_HANDLE_VALUE) {
        do {
            if ((found.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0)
                continue;
            char path[MAX_PATH];
            _snprintf_s(path, sizeof(path), _TRUNCATE,
                        "%s\\%s", directory, found.cFileName);
            DeleteFileA(path);
        } while (FindNextFileA(search, &found));
        FindClose(search);
    }
    RemoveDirectoryA(directory);
}

static void cleanup_checkpoint_session(DWORD pid) {
    if (!pid) return;
    char root[MAX_PATH], directory[MAX_PATH];
    if (!get_checkpoint_root(root, sizeof(root))) return;
    _snprintf_s(directory, sizeof(directory), _TRUNCATE,
                "%s\\%lu", root, (unsigned long)pid);
    delete_checkpoint_maps_in_directory(directory);
    RemoveDirectoryA(root);
}

static void cleanup_stale_checkpoint_sessions() {
    char root[MAX_PATH];
    if (!get_checkpoint_root(root, sizeof(root))) return;

    // Old builds stored maps directly in the root. They can only be removed
    // safely when no Cossacks process could still be using that layout.
    if (injector::find_cossacks_pid() == 0)
        delete_checkpoint_maps_in_directory(root);

    char pattern[MAX_PATH];
    _snprintf_s(pattern, sizeof(pattern), _TRUNCATE, "%s\\*", root);
    WIN32_FIND_DATAA found = {};
    HANDLE search = FindFirstFileA(pattern, &found);
    if (search == INVALID_HANDLE_VALUE) return;
    do {
        if ((found.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) == 0 ||
            strcmp(found.cFileName, ".") == 0 ||
            strcmp(found.cFileName, "..") == 0)
            continue;
        char *end = nullptr;
        unsigned long value = strtoul(found.cFileName, &end, 10);
        if (!end || *end != 0 || value == 0)
            continue;
        DWORD pid = (DWORD)value;
        if (!injector::is_process_named(pid, "cossacks.exe"))
            cleanup_checkpoint_session(pid);
    } while (FindNextFileA(search, &found));
    FindClose(search);
    RemoveDirectoryA(root);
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
        DWORD wanted = size - offset;
        if (wanted > sizeof(buffer)) wanted = sizeof(buffer);
        DWORD got = 0;
        if (!ReadFile(file, buffer, wanted, &got, nullptr) || got != wanted ||
            memcmp(buffer, data + offset, wanted) != 0) {
            matches = false;
            break;
        }
        offset += got;
    }
    CloseHandle(file);
    return matches;
}

static bool extract_embedded_controller(char *error, size_t error_size) {
    HMODULE module = GetModuleHandleA(nullptr);
    HRSRC resource = FindResourceA(module,
        MAKEINTRESOURCEA(IDR_REPLAY_CONTROLLER), RT_RCDATA);
    if (!resource) {
        _snprintf_s(error, error_size, _TRUNCATE,
                    "Embedded replay controller was not found (Win32 %lu).",
                    GetLastError());
        return false;
    }
    HGLOBAL loaded = LoadResource(module, resource);
    DWORD size = SizeofResource(module, resource);
    const unsigned char *data = loaded
                              ? (const unsigned char*)LockResource(loaded)
                              : nullptr;
    if (!data || size == 0) {
        strcpy_s(error, error_size,
                 "Embedded replay controller could not be read.");
        return false;
    }

    uint32_t hash = 2166136261u;
    for (DWORD i = 0; i < size; ++i) {
        hash ^= data[i];
        hash *= 16777619u;
    }

    char temp[MAX_PATH];
    DWORD temp_length = GetTempPathA(sizeof(temp), temp);
    if (!temp_length || temp_length >= sizeof(temp)) {
        strcpy_s(error, error_size, "Windows temporary folder is unavailable.");
        return false;
    }
    char directory[MAX_PATH];
    _snprintf_s(directory, sizeof(directory), _TRUNCATE,
                "%sc3replay-runtime", temp);
    if (!CreateDirectoryA(directory, nullptr) &&
        GetLastError() != ERROR_ALREADY_EXISTS) {
        _snprintf_s(error, error_size, _TRUNCATE,
                    "Cannot create c3replay runtime folder (Win32 %lu).",
                    GetLastError());
        return false;
    }
    _snprintf_s(g_controller_basename, sizeof(g_controller_basename),
                _TRUNCATE, "replay_controller_%08x.dll", hash);
    _snprintf_s(g_controller_dll, sizeof(g_controller_dll), _TRUNCATE,
                "%s\\%s", directory, g_controller_basename);
    if (file_matches_blob(g_controller_dll, data, size)) return true;

    HANDLE file = CreateFileA(g_controller_dll, GENERIC_WRITE, 0, nullptr,
                              CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
    if (file == INVALID_HANDLE_VALUE) {
        _snprintf_s(error, error_size, _TRUNCATE,
                    "Cannot extract replay controller (Win32 %lu).",
                    GetLastError());
        return false;
    }
    DWORD written = 0;
    bool ok = WriteFile(file, data, size, &written, nullptr) != FALSE &&
              written == size;
    DWORD write_error = ok ? ERROR_SUCCESS : GetLastError();
    CloseHandle(file);
    if (!ok) {
        DeleteFileA(g_controller_dll);
        _snprintf_s(error, error_size, _TRUNCATE,
                    "Cannot write replay controller (Win32 %lu).",
                    write_error);
        return false;
    }
    return true;
}

int APIENTRY WinMain(HINSTANCE, HINSTANCE, LPSTR, int) {
    cleanup_stale_checkpoint_sessions();
    char extraction_error[300] = {};
    if (!extract_embedded_controller(extraction_error,
                                     sizeof(extraction_error))) {
        MessageBoxA(nullptr, extraction_error, "c3replay", MB_ICONERROR);
        return 1;
    }

    WNDCLASSEXA wc = {sizeof(wc), CS_CLASSDC, WndProc, 0L, 0L,
        GetModuleHandleA(nullptr), nullptr, nullptr, nullptr, nullptr,
        "c3replay_window", nullptr};
    RegisterClassExA(&wc);
    // A normal taskbar/Alt-Tab window.
    HWND hwnd = CreateWindowExA(WS_EX_APPWINDOW,
        wc.lpszClassName, "c3replay — Replay Timeline",
        WS_OVERLAPPEDWINDOW, 130, 130, 920, 610,
        nullptr, nullptr, wc.hInstance, nullptr);
    if (!CreateDeviceD3D(hwnd)) {
        CleanupDeviceD3D();
        UnregisterClassA(wc.lpszClassName, wc.hInstance);
        MessageBoxA(nullptr, "DirectX 11 device creation failed.",
                    "c3replay", MB_ICONERROR);
        return 1;
    }
    ShowWindow(hwnd, SW_SHOWDEFAULT);
    UpdateWindow(hwnd);

    IMGUI_CHECKVERSION();
    ImGui::CreateContext();
    ImGuiIO &io = ImGui::GetIO();
    io.ConfigFlags |= ImGuiConfigFlags_NavEnableKeyboard;
    io.IniFilename = nullptr;
    ImGui::StyleColorsDark();
    ImGuiStyle &style = ImGui::GetStyle();
    style.WindowPadding = ImVec2(22, 20);
    style.FramePadding = ImVec2(10, 7);
    style.ItemSpacing = ImVec2(9, 9);
    style.FrameRounding = 6.0f;
    style.GrabRounding = 6.0f;
    style.ScrollbarRounding = 6.0f;
    style.Colors[ImGuiCol_WindowBg] = ImVec4(0.045f, 0.050f, 0.065f, 1.0f);
    style.Colors[ImGuiCol_Button] = ImVec4(0.13f, 0.16f, 0.21f, 1.0f);
    style.Colors[ImGuiCol_ButtonHovered] = ImVec4(0.20f, 0.42f, 0.64f, 1.0f);
    style.Colors[ImGuiCol_SliderGrab] = ImVec4(0.27f, 0.70f, 0.96f, 1.0f);
    style.Colors[ImGuiCol_SliderGrabActive] = ImVec4(0.40f, 0.82f, 1.0f, 1.0f);

    ImFontConfig font_cfg;
    font_cfg.OversampleH = 2;
    font_cfg.OversampleV = 2;
    ImFont *font = io.Fonts->AddFontFromFileTTF(
        "C:\\Windows\\Fonts\\segoeui.ttf", 17.0f, &font_cfg,
        io.Fonts->GetGlyphRangesCyrillic());
    if (!font) io.Fonts->AddFontDefault();

    ImGui_ImplWin32_Init(hwnd);
    ImGui_ImplDX11_Init(g_device, g_context);

    DWORD last_process_check = 0;
    DWORD last_status_check = 0;
    DWORD current_pid = 0;
    DWORD last_inject_attempt = 0;
    bool controller_loaded = false;
    bool controller_update_required = false;
    bool done = false;

    while (!done) {
        MSG msg;
        while (PeekMessage(&msg, nullptr, 0U, 0U, PM_REMOVE)) {
            TranslateMessage(&msg);
            DispatchMessage(&msg);
            if (msg.message == WM_QUIT) done = true;
        }
        if (done) break;

        if (g_resize_w && g_resize_h) {
            CleanupRenderTarget();
            g_swap_chain->ResizeBuffers(0, g_resize_w, g_resize_h,
                                        DXGI_FORMAT_UNKNOWN, 0);
            g_resize_w = g_resize_h = 0;
            CreateRenderTarget();
        }

        DWORD now = GetTickCount();
        if (now - last_process_check >= 500) {
            last_process_check = now;
            DWORD pid = injector::find_cossacks_pid();
            if (pid != current_pid) {
                DWORD previous_pid = current_pid;
                if (previous_pid &&
                    !injector::is_process_named(previous_pid,
                                                "cossacks.exe"))
                    cleanup_checkpoint_session(previous_pid);
                current_pid = pid;
                g_client.set_process(pid);
                g_have_status = false;
                g_checkpoint_settings_initialized = false;
                controller_loaded = false;
                controller_update_required = false;
                set_activity(pid ? "Cossacks 3 найден" : "Ожидание запуска Cossacks 3");
                if (!pid) cleanup_stale_checkpoint_sessions();
            }
            if (current_pid) {
                bool current_controller = injector::is_dll_loaded(
                    current_pid, g_controller_basename);
                bool any_controller = current_controller ||
                    injector::is_dll_loaded(
                        current_pid, "replay_controller.dll") ||
                    injector::is_dll_loaded_prefix(
                        current_pid, "replay_controller_");
                controller_loaded = any_controller;
                controller_update_required =
                    any_controller && !current_controller;
            }
        }

        if (current_pid && !controller_loaded && now - last_inject_attempt >= 1500) {
            last_inject_attempt = now;
            char error[300];
            if (injector::inject_dll(current_pid, g_controller_dll,
                                     error, sizeof(error))) {
                controller_loaded = true;
                set_activity("replay_controller.dll загружен");
            } else {
                set_activity(error);
            }
        }

        if (controller_loaded && !controller_update_required &&
            now - last_status_check >= 120) {
            last_status_check = now;
            send_command(c3replay::CMD_GET_STATUS);
        }

        ImGui_ImplDX11_NewFrame();
        ImGui_ImplWin32_NewFrame();
        ImGui::NewFrame();
        ImGuiViewport *vp = ImGui::GetMainViewport();
        ImGui::SetNextWindowPos(vp->Pos);
        ImGui::SetNextWindowSize(vp->Size);
        ImGui::Begin("##root", nullptr,
            ImGuiWindowFlags_NoTitleBar | ImGuiWindowFlags_NoResize |
            ImGuiWindowFlags_NoMove | ImGuiWindowFlags_NoCollapse |
            ImGuiWindowFlags_NoBringToFrontOnFocus);
        draw_connection_header(current_pid, controller_loaded,
                               controller_update_required);
        ImGui::Spacing();
        draw_timeline();
        draw_speed_and_info();
        ImGui::End();

        ImGui::Render();
        const float clear[4] = {0.045f, 0.050f, 0.065f, 1.0f};
        g_context->OMSetRenderTargets(1, &g_render_target, nullptr);
        g_context->ClearRenderTargetView(g_render_target, clear);
        ImGui_ImplDX11_RenderDrawData(ImGui::GetDrawData());
        g_swap_chain->Present(1, 0);
    }

    g_client.disconnect();
    ImGui_ImplDX11_Shutdown();
    ImGui_ImplWin32_Shutdown();
    ImGui::DestroyContext();
    CleanupDeviceD3D();
    DestroyWindow(hwnd);
    UnregisterClassA(wc.lpszClassName, wc.hInstance);
    return 0;
}

bool CreateDeviceD3D(HWND hwnd) {
    DXGI_SWAP_CHAIN_DESC sd = {};
    sd.BufferCount = 2;
    sd.BufferDesc.Format = DXGI_FORMAT_R8G8B8A8_UNORM;
    sd.BufferUsage = DXGI_USAGE_RENDER_TARGET_OUTPUT;
    sd.OutputWindow = hwnd;
    sd.SampleDesc.Count = 1;
    sd.Windowed = TRUE;
    sd.SwapEffect = DXGI_SWAP_EFFECT_DISCARD;
    D3D_FEATURE_LEVEL levels[] = {D3D_FEATURE_LEVEL_11_0, D3D_FEATURE_LEVEL_10_0};
    D3D_FEATURE_LEVEL level;
    HRESULT hr = D3D11CreateDeviceAndSwapChain(nullptr, D3D_DRIVER_TYPE_HARDWARE,
        nullptr, 0, levels, 2, D3D11_SDK_VERSION, &sd, &g_swap_chain,
        &g_device, &level, &g_context);
    if (hr == DXGI_ERROR_UNSUPPORTED)
        hr = D3D11CreateDeviceAndSwapChain(nullptr, D3D_DRIVER_TYPE_WARP,
            nullptr, 0, levels, 2, D3D11_SDK_VERSION, &sd, &g_swap_chain,
            &g_device, &level, &g_context);
    if (hr != S_OK) return false;
    CreateRenderTarget();
    return true;
}

void CleanupDeviceD3D() {
    CleanupRenderTarget();
    if (g_swap_chain) { g_swap_chain->Release(); g_swap_chain = nullptr; }
    if (g_context) { g_context->Release(); g_context = nullptr; }
    if (g_device) { g_device->Release(); g_device = nullptr; }
}

void CreateRenderTarget() {
    ID3D11Texture2D *back_buffer = nullptr;
    g_swap_chain->GetBuffer(0, IID_PPV_ARGS(&back_buffer));
    g_device->CreateRenderTargetView(back_buffer, nullptr, &g_render_target);
    back_buffer->Release();
}

void CleanupRenderTarget() {
    if (g_render_target) { g_render_target->Release(); g_render_target = nullptr; }
}

LRESULT WINAPI WndProc(HWND hwnd, UINT msg, WPARAM wparam, LPARAM lparam) {
    if (ImGui_ImplWin32_WndProcHandler(hwnd, msg, wparam, lparam)) return true;
    switch (msg) {
    case WM_SIZE:
        if (wparam == SIZE_MINIMIZED) return 0;
        g_resize_w = LOWORD(lparam);
        g_resize_h = HIWORD(lparam);
        return 0;
    case WM_SYSCOMMAND:
        if ((wparam & 0xfff0) == SC_KEYMENU) return 0;
        break;
    case WM_DESTROY:
        PostQuitMessage(0);
        return 0;
    }
    return DefWindowProcA(hwnd, msg, wparam, lparam);
}
