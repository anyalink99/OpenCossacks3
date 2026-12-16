#include "../d3d9/core/game_window.h"

LRESULT CALLBACK WindowProc(HWND window, UINT message, WPARAM wParam, LPARAM lParam)
{
    return DefWindowProcA(window, message, wParam, lParam);
}

int main()
{
    WNDCLASSA windowClass{};
    windowClass.lpfnWndProc = WindowProc;
    windowClass.hInstance = GetModuleHandleA(nullptr);
    windowClass.lpszClassName = "TApplication";
    if (!RegisterClassA(&windowClass))
        return 1;
    windowClass.lpszClassName = "GameWindowTest";
    if (!RegisterClassA(&windowClass))
        return 2;
    windowClass.lpszClassName = "TestOpenGLSurface";
    if (!RegisterClassA(&windowClass))
        return 3;

    HWND helper = CreateWindowExA(0, "TApplication", "Cossacks 3",
        WS_OVERLAPPEDWINDOW | WS_VISIBLE, 0, 0, 1200, 900,
        nullptr, nullptr, windowClass.hInstance, nullptr);
    HWND game = CreateWindowExA(0, "GameWindowTest", "game",
        WS_OVERLAPPEDWINDOW | WS_VISIBLE, 0, 0, 800, 600,
        nullptr, nullptr, windowClass.hInstance, nullptr);
    if (!helper || !game)
        return 4;
    HWND surface = CreateWindowExA(0, "TestOpenGLSurface", "",
        WS_CHILD | WS_VISIBLE, 0, 0, 800, 600,
        game, nullptr, windowClass.hInstance, nullptr);
    if (!surface || FindGameMainWindow() != game)
        return 5;
    DestroyWindow(game);

    HWND minimized = CreateWindowExA(0, "TestOpenGLSurface", "game",
        WS_OVERLAPPEDWINDOW | WS_VISIBLE, 0, 0, 800, 600,
        helper, nullptr, windowClass.hInstance, nullptr);
    if (!minimized)
        return 6;
    ShowWindow(minimized, SW_MINIMIZE);
    if (!IsIconic(minimized) || FindGameMainWindow() != minimized)
        return 7;
    DestroyWindow(minimized);
    DestroyWindow(helper);
    return 0;
}
