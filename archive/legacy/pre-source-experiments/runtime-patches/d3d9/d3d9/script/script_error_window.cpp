#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <Windows.h>

#include <algorithm>
#include <string>

#include "script_error_window.h"

namespace {
constexpr char kClassName[] = "CossacksScriptErrorWindow";
constexpr int kMargin = 12;
constexpr int kButtonWidth = 88;
constexpr int kButtonHeight = 28;
constexpr int kButtonGap = 8;
constexpr int kContinueButtonId = 1;
constexpr int kExitButtonId = 2;

struct WindowState {
    const std::string* error;
    const std::string* context;
    int selectionStart;
    int selectionEnd;
    HWND label = nullptr;
    HWND edit = nullptr;
    HWND continueButton = nullptr;
    HWND exitButton = nullptr;
    HFONT monoFont = nullptr;
    HFONT uiFont = nullptr;
};

void Layout(HWND window, WindowState* state)
{
    RECT client{};
    GetClientRect(window, &client);
    const int width = std::max(0L, client.right - client.left);
    const int height = std::max(0L, client.bottom - client.top);
    MoveWindow(state->label, kMargin, kMargin, std::max(0, width - 2 * kMargin), 52, TRUE);
    MoveWindow(state->edit, kMargin, 70, std::max(0, width - 2 * kMargin),
               std::max(0, height - 70 - kButtonHeight - 2 * kMargin), TRUE);
    MoveWindow(state->continueButton, std::max(kMargin, width - kMargin - 2 * kButtonWidth - kButtonGap),
               std::max(0, height - kMargin - kButtonHeight),
               kButtonWidth, kButtonHeight, TRUE);
    MoveWindow(state->exitButton, std::max(kMargin, width - kMargin - kButtonWidth),
               std::max(0, height - kMargin - kButtonHeight),
               kButtonWidth, kButtonHeight, TRUE);
}

LRESULT CALLBACK WindowProc(HWND window, UINT message, WPARAM wParam, LPARAM lParam)
{
    auto* state = reinterpret_cast<WindowState*>(GetWindowLongPtrA(window, GWLP_USERDATA));
    switch (message) {
    case WM_NCCREATE: {
        const auto* create = reinterpret_cast<const CREATESTRUCTA*>(lParam);
        SetWindowLongPtrA(window, GWLP_USERDATA, reinterpret_cast<LONG_PTR>(create->lpCreateParams));
        return TRUE;
    }
    case WM_CREATE: {
        state = reinterpret_cast<WindowState*>(GetWindowLongPtrA(window, GWLP_USERDATA));
        state->label = CreateWindowExA(0, "STATIC", state->error->c_str(),
            WS_CHILD | WS_VISIBLE | SS_LEFT, 0, 0, 0, 0, window, nullptr, nullptr, nullptr);
        state->edit = CreateWindowExA(WS_EX_CLIENTEDGE, "EDIT", state->context->c_str(),
            WS_CHILD | WS_VISIBLE | WS_TABSTOP | WS_HSCROLL | WS_VSCROLL |
            ES_MULTILINE | ES_READONLY | ES_AUTOVSCROLL | ES_AUTOHSCROLL,
            0, 0, 0, 0, window, nullptr, nullptr, nullptr);
        state->continueButton = CreateWindowExA(0, "BUTTON", "Continue",
            WS_CHILD | WS_VISIBLE | WS_TABSTOP | BS_DEFPUSHBUTTON,
            0, 0, 0, 0, window, reinterpret_cast<HMENU>(kContinueButtonId), nullptr, nullptr);
        state->exitButton = CreateWindowExA(0, "BUTTON", "Exit",
            WS_CHILD | WS_VISIBLE | WS_TABSTOP | BS_PUSHBUTTON,
            0, 0, 0, 0, window, reinterpret_cast<HMENU>(kExitButtonId), nullptr, nullptr);
        if (!state->label || !state->edit || !state->continueButton || !state->exitButton)
            return -1;

        state->uiFont = static_cast<HFONT>(GetStockObject(DEFAULT_GUI_FONT));
        state->monoFont = CreateFontA(-16, 0, 0, 0, FW_NORMAL, FALSE, FALSE, FALSE,
            DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS,
            CLEARTYPE_QUALITY, FIXED_PITCH | FF_MODERN, "Consolas");
        if (!state->monoFont)
            state->monoFont = static_cast<HFONT>(GetStockObject(ANSI_FIXED_FONT));
        SendMessageA(state->label, WM_SETFONT, reinterpret_cast<WPARAM>(state->uiFont), TRUE);
        SendMessageA(state->edit, WM_SETFONT, reinterpret_cast<WPARAM>(state->monoFont), TRUE);
        SendMessageA(state->continueButton, WM_SETFONT, reinterpret_cast<WPARAM>(state->uiFont), TRUE);
        SendMessageA(state->exitButton, WM_SETFONT, reinterpret_cast<WPARAM>(state->uiFont), TRUE);
        SendMessageA(state->edit, EM_SETSEL, state->selectionStart, state->selectionEnd);
        SendMessageA(state->edit, EM_SCROLLCARET, 0, 0);
        Layout(window, state);
        return 0;
    }
    case WM_SIZE:
        if (state && state->edit)
            Layout(window, state);
        return 0;
    case WM_GETMINMAXINFO: {
        auto* limits = reinterpret_cast<MINMAXINFO*>(lParam);
        limits->ptMinTrackSize.x = 300;
        limits->ptMinTrackSize.y = 220;
        return 0;
    }
    case WM_COMMAND:
        if (HIWORD(wParam) == BN_CLICKED) {
            if (LOWORD(wParam) == kContinueButtonId) {
                DestroyWindow(window);
                return 0;
            }
            if (LOWORD(wParam) == kExitButtonId) {
                ExitProcess(1);
            }
        }
        break;
    case WM_CLOSE:
        DestroyWindow(window);
        return 0;
    case WM_DESTROY:
        if (state && state->monoFont && state->monoFont != GetStockObject(ANSI_FIXED_FONT))
            DeleteObject(state->monoFont);
        return 0;
    }
    return DefWindowProcA(window, message, wParam, lParam);
}
} // namespace

void ShowScriptErrorWindow(const std::string& error, const std::string& context,
                           int selectionStart, int selectionEnd)
{
    const HINSTANCE instance = GetModuleHandleA(nullptr);
    const HWND foreground = GetForegroundWindow();
    DWORD foregroundProcess = 0;
    if (foreground)
        GetWindowThreadProcessId(foreground, &foregroundProcess);
    const HMONITOR monitor = foregroundProcess == GetCurrentProcessId() ?
        MonitorFromWindow(foreground, MONITOR_DEFAULTTOPRIMARY) :
        MonitorFromPoint(POINT{0, 0}, MONITOR_DEFAULTTOPRIMARY);
    WNDCLASSEXA windowClass{};
    windowClass.cbSize = sizeof(windowClass);
    windowClass.hInstance = instance;
    windowClass.lpfnWndProc = WindowProc;
    windowClass.lpszClassName = kClassName;
    windowClass.hCursor = LoadCursorA(nullptr, IDC_ARROW);
    windowClass.hbrBackground = reinterpret_cast<HBRUSH>(COLOR_BTNFACE + 1);
    if (!RegisterClassExA(&windowClass) && GetLastError() != ERROR_CLASS_ALREADY_EXISTS)
        return;

    WindowState state{&error, &context, selectionStart, selectionEnd};
    HWND window = CreateWindowExA(WS_EX_APPWINDOW, kClassName, "Script compilation error",
        WS_OVERLAPPEDWINDOW, CW_USEDEFAULT, CW_USEDEFAULT, 900, 660,
        nullptr, nullptr, instance, &state);
    if (!window)
        return;

    MONITORINFO monitorInfo{sizeof(monitorInfo)};
    RECT windowRect{};
    if (GetMonitorInfoA(monitor, &monitorInfo) && GetWindowRect(window, &windowRect)) {
        const RECT& work = monitorInfo.rcWork;
        const LONG width = windowRect.right - windowRect.left;
        const LONG height = windowRect.bottom - windowRect.top;
        const int x = work.left + std::max(0L, work.right - work.left - width) / 2;
        const int y = work.top + std::max(0L, work.bottom - work.top - height) / 2;
        SetWindowPos(window, nullptr, x, y, 0, 0, SWP_NOSIZE | SWP_NOZORDER | SWP_NOACTIVATE);
    }

    ShowWindow(window, SW_SHOW);
    UpdateWindow(window);
    SetFocus(state.edit);
    SendMessageA(state.edit, EM_SETSEL, selectionStart, selectionEnd);
    SendMessageA(state.edit, EM_SCROLLCARET, 0, 0);

    MSG message{};
    while (IsWindow(window)) {
        const BOOL result = GetMessageA(&message, nullptr, 0, 0);
        if (result <= 0) {
            if (result == 0)
                PostQuitMessage(static_cast<int>(message.wParam));
            if (IsWindow(window))
                DestroyWindow(window);
            break;
        }
        if (!IsDialogMessageA(window, &message)) {
            TranslateMessage(&message);
            DispatchMessageA(&message);
        }
    }
}
