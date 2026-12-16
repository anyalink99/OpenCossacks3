#include "game_window.h"

#include <TlHelp32.h>
#include <cstdint>

namespace {
struct WindowChoice {
    DWORD pid;
    HWND hwnd = nullptr;
    uint64_t area = 0;
    unsigned rank = 0;
};

bool IsOpenGLClass(HWND window)
{
    char name[128]{};
    GetClassNameA(window, name, sizeof(name));
    for (const char* start = name; *start; ++start) {
        const char* cursor = start;
        const char* pattern = "opengl";
        while (*cursor && *pattern && (*cursor | 0x20) == *pattern) {
            ++cursor;
            ++pattern;
        }
        if (!*pattern)
            return true;
    }
    return false;
}

BOOL CALLBACK FindOpenGLChildForRanking(HWND window, LPARAM parameter)
{
    DWORD pid = 0;
    GetWindowThreadProcessId(window, &pid);
    if (pid == GetCurrentProcessId() && IsOpenGLClass(window)) {
        *reinterpret_cast<bool*>(parameter) = true;
        return FALSE;
    }
    return TRUE;
}

BOOL CALLBACK ChooseWindow(HWND window, LPARAM parameter)
{
    auto* choice = reinterpret_cast<WindowChoice*>(parameter);
    DWORD pid = 0;
    GetWindowThreadProcessId(window, &pid);
    if (pid != choice->pid)
        return TRUE;
    char className[128]{};
    GetClassNameA(window, className, sizeof(className));
    // Delphi's TApplication is a helper HWND, even when it has the game title.
    if (_stricmp(className, "TApplication") == 0)
        return TRUE;
    const bool visible = !!IsWindowVisible(window);
    const bool iconic = !!IsIconic(window);
    const bool owned = GetWindow(window, GW_OWNER) != nullptr;
    bool hasOpenGLChild = false;
    EnumChildWindows(window, FindOpenGLChildForRanking,
                     reinterpret_cast<LPARAM>(&hasOpenGLChild));
    const bool openGL = IsOpenGLClass(window) || hasOpenGLChild;
    const unsigned rank = openGL && visible ? 8 :
                          openGL && iconic ? 7 :
                          visible ? (owned ? 4 : 5) :
                          iconic ? (owned ? 2 : 3) : 0;
    if (!rank)
        return TRUE;
    RECT rectangle{};
    uint64_t area = 0;
    if (GetWindowRect(window, &rectangle)) {
        const int64_t width = static_cast<int64_t>(rectangle.right) - rectangle.left;
        const int64_t height = static_cast<int64_t>(rectangle.bottom) - rectangle.top;
        if (width > 0 && height > 0)
            area = static_cast<uint64_t>(width * height);
    }
    if (!choice->hwnd || rank > choice->rank ||
        (rank == choice->rank && area > choice->area)) {
        choice->hwnd = window;
        choice->area = area;
        choice->rank = rank;
    }
    return TRUE;
}
} // namespace

HWND FindGameMainWindow()
{
    WindowChoice choice{GetCurrentProcessId()};
    EnumWindows(ChooseWindow, reinterpret_cast<LPARAM>(&choice));
    // A worker on another desktop may need the GUI thread's window enumeration.
    if (!choice.hwnd) {
        HANDLE snapshot = CreateToolhelp32Snapshot(TH32CS_SNAPTHREAD, 0);
        if (snapshot != INVALID_HANDLE_VALUE) {
            THREADENTRY32 entry{};
            entry.dwSize = sizeof(entry);
            if (Thread32First(snapshot, &entry)) {
                do {
                    if (entry.th32OwnerProcessID == choice.pid)
                        EnumThreadWindows(entry.th32ThreadID, ChooseWindow,
                                          reinterpret_cast<LPARAM>(&choice));
                } while (Thread32Next(snapshot, &entry));
            }
            CloseHandle(snapshot);
        }
    }
    return choice.hwnd;
}
