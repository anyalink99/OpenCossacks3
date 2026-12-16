#include "tab_log.h"

#include <windows.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#include "imgui/imgui.h"

namespace tab_log {

static char    g_path[MAX_PATH] = {};
static char   *g_buf = nullptr;       // ring-buffer raw log text (entire file tail)
static size_t  g_buf_cap = 0;
static size_t  g_buf_len = 0;
static LARGE_INTEGER g_last_size = {0};
static DWORD   g_last_poll_ms = 0;

static const size_t MAX_BUF       = 1 * 1024 * 1024;  // 1 MB ring buffer
static const size_t POLL_INTERVAL = 300;              // ms

// Filter UI state
static char  g_filter[64]      = {};
static bool  g_auto_scroll     = true;
static bool  g_wrap_long_lines = false;

static void ensure_buf() {
    if (!g_buf) {
        g_buf_cap = MAX_BUF;
        g_buf     = (char*)malloc(g_buf_cap + 1);
        g_buf[0]  = '\0';
        g_buf_len = 0;
    }
}

void init(const char *log_path) {
    strncpy_s(g_path, sizeof(g_path), log_path, _TRUNCATE);
    ensure_buf();
}

void shutdown() {
    if (g_buf) { free(g_buf); g_buf = nullptr; g_buf_cap = g_buf_len = 0; }
}

// Appends to g_buf, truncating from the front if it overflows.
static void append(const char *data, size_t len) {
    if (!g_buf) return;
    if (len > g_buf_cap) {
        // If an oversized chunk arrived, keep only its tail
        data += (len - g_buf_cap);
        len = g_buf_cap;
        g_buf_len = 0;
    }
    if (g_buf_len + len > g_buf_cap) {
        size_t drop = g_buf_len + len - g_buf_cap;
        // Round drop up to the start of the next line to avoid mid-line cuts
        size_t newline = drop;
        while (newline < g_buf_len && g_buf[newline] != '\n') newline++;
        if (newline < g_buf_len) drop = newline + 1;
        memmove(g_buf, g_buf + drop, g_buf_len - drop);
        g_buf_len -= drop;
    }
    memcpy(g_buf + g_buf_len, data, len);
    g_buf_len += len;
    g_buf[g_buf_len] = '\0';
}

static void poll_file() {
    DWORD now = GetTickCount();
    if (now - g_last_poll_ms < POLL_INTERVAL) return;
    g_last_poll_ms = now;

    // Open shared (host writes with FILE_SHARE_READ|WRITE|DELETE)
    HANDLE h = CreateFileA(g_path, GENERIC_READ,
                            FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
                            NULL, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, NULL);
    if (h == INVALID_HANDLE_VALUE) return;

    LARGE_INTEGER size;
    if (!GetFileSizeEx(h, &size)) { CloseHandle(h); return; }

    if (size.QuadPart < g_last_size.QuadPart) {
        // File shrank (truncated/rotated). Re-read from start (capped to MAX_BUF).
        g_buf_len = 0;
        g_buf[0] = '\0';
        g_last_size.QuadPart = 0;
    }

    LONGLONG delta = size.QuadPart - g_last_size.QuadPart;
    if (delta <= 0) { CloseHandle(h); return; }

    if (delta > (LONGLONG)MAX_BUF) {
        // Jump straight to the tail
        LARGE_INTEGER offset;
        offset.QuadPart = size.QuadPart - (LONGLONG)MAX_BUF;
        SetFilePointerEx(h, offset, NULL, FILE_BEGIN);
        delta = MAX_BUF;
        g_buf_len = 0;
        g_buf[0] = '\0';
    } else {
        LARGE_INTEGER offset = g_last_size;
        SetFilePointerEx(h, offset, NULL, FILE_BEGIN);
    }

    char chunk[16384];
    while (delta > 0) {
        DWORD want = (DWORD)((delta > (LONGLONG)sizeof(chunk)) ? sizeof(chunk) : delta);
        DWORD got = 0;
        if (!ReadFile(h, chunk, want, &got, NULL) || got == 0) break;
        append(chunk, got);
        delta -= got;
    }
    g_last_size = size;
    CloseHandle(h);
}

// Simple substring search (memchr-style, without strstr since buf spans
// are not null-terminated internally).
static const void *memmem_simple(const char *hay, size_t haylen,
                                  const char *needle, size_t nlen) {
    if (nlen == 0 || nlen > haylen) return nullptr;
    for (size_t i = 0; i + nlen <= haylen; i++) {
        if (memcmp(hay + i, needle, nlen) == 0) return hay + i;
    }
    return nullptr;
}

static bool line_matches_filter(const char *line, size_t len) {
    if (!g_filter[0]) return true;
    // Simple case-insensitive substring search.
    size_t flen = strlen(g_filter);
    if (flen > len) return false;
    for (size_t i = 0; i + flen <= len; i++) {
        if (_strnicmp(line + i, g_filter, flen) == 0) return true;
    }
    return false;
}

void draw() {
    poll_file();

    // Filter + controls bar
    ImGui::Text("Filter (substring, case-insensitive):");
    ImGui::SameLine();
    ImGui::SetNextItemWidth(220);
    ImGui::InputTextWithHint("##filter", "e.g. [hp_bars] / SLOW / NATIVE", g_filter, sizeof(g_filter));
    ImGui::SameLine();
    if (ImGui::Button("Reset")) g_filter[0] = '\0';
    ImGui::SameLine();
    ImGui::Checkbox("Auto-scroll", &g_auto_scroll);
    ImGui::SameLine();
    ImGui::Checkbox("Wrap", &g_wrap_long_lines);
    ImGui::SameLine();
    if (ImGui::Button("Clear view")) {
        g_buf_len = 0;
        if (g_buf) g_buf[0] = '\0';
        // Keep last_size so new lines will appear as appended to the file.
    }
    ImGui::SameLine();
    ImGui::TextDisabled("(kept in file)");

    ImGui::Separator();

    if (!g_buf || g_buf_len == 0) {
        ImGui::TextDisabled("Log is empty. File: %s", g_path);
        return;
    }

    ImGui::BeginChild("##log_scroll", ImVec2(0, 0), false,
                       g_wrap_long_lines ? 0 : ImGuiWindowFlags_HorizontalScrollbar);

    if (g_wrap_long_lines) ImGui::PushTextWrapPos(0.0f);

    // Iterate by lines, apply filter
    const char *p   = g_buf;
    const char *end = g_buf + g_buf_len;
    while (p < end) {
        const char *nl = (const char*)memchr(p, '\n', end - p);
        const char *lend = nl ? nl : end;
        size_t llen = lend - p;
        if (line_matches_filter(p, llen)) {
            // Coloring: [dws_log] = yellow, NATIVE EXCEPTION = red, SLOW = orange
            ImVec4 color(0.85f, 0.85f, 0.85f, 1.0f);
            if (memmem_simple(p, llen, "NATIVE EXCEPTION", 16))
                color = ImVec4(1.0f, 0.3f, 0.3f, 1.0f);
            else if (memmem_simple(p, llen, "SLOW", 4))
                color = ImVec4(1.0f, 0.7f, 0.2f, 1.0f);
            else if (memmem_simple(p, llen, "[dws_log]", 9))
                color = ImVec4(0.95f, 0.95f, 0.55f, 1.0f);
            else if (memmem_simple(p, llen, "FAILED", 6))
                color = ImVec4(1.0f, 0.5f, 0.5f, 1.0f);

            ImGui::PushStyleColor(ImGuiCol_Text, color);
            ImGui::TextUnformatted(p, lend);
            ImGui::PopStyleColor();
        }
        p = nl ? nl + 1 : end;
    }

    if (g_wrap_long_lines) ImGui::PopTextWrapPos();

    if (g_auto_scroll && ImGui::GetScrollY() >= ImGui::GetScrollMaxY() - 1)
        ImGui::SetScrollHereY(1.0f);

    ImGui::EndChild();
}

}  // namespace tab_log
