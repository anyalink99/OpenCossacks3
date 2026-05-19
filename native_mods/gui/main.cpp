// main.cpp — c3patch_gui.exe — Win32 + DirectX 11 + Dear ImGui frontend.
//
// Three tabs:
//   1. Plugins   — checkboxes + sliders для каждого плагина, auto-save в INI
//   2. Log       — live tail c3patch.log с фильтром по плагину
//   3. Actions   — Inject host / Force-flush debug visuals / Reload INI
//
// Не закрывается после инжекта (в отличие от console-loader'а) —
// продолжает крутиться чтобы можно было править settings, видеть лог,
// и пере-инжектить.
//
// Status bar внизу показывает PID Cossacks + статус c3patch.dll.

#include <windows.h>
#include <d3d11.h>
#include <tchar.h>
#include <stdio.h>
#include <string.h>

#include "imgui/imgui.h"
#include "imgui/backends/imgui_impl_win32.h"
#include "imgui/backends/imgui_impl_dx11.h"

#include "ini_helper.h"
#include "injector.h"
#include "tab_plugins.h"
#include "tab_log.h"
#include "tab_actions.h"
#include "tab_scripts.h"

#pragma comment(lib, "d3d11.lib")
#pragma comment(lib, "dxgi.lib")
#pragma comment(lib, "d3dcompiler.lib")

// ── DX11 globals ────────────────────────────────────────────────────
static ID3D11Device           *g_pd3dDevice         = nullptr;
static ID3D11DeviceContext    *g_pd3dDeviceContext  = nullptr;
static IDXGISwapChain         *g_pSwapChain         = nullptr;
static UINT                    g_ResizeWidth        = 0;
static UINT                    g_ResizeHeight       = 0;
static ID3D11RenderTargetView *g_mainRenderTargetView = nullptr;

// ── Globals (sticky state) ──────────────────────────────────────────
static char g_exe_dir[MAX_PATH]  = {};
static char g_ini_path[MAX_PATH] = {};
static char g_host_dll[MAX_PATH] = {};
static char g_log_path[MAX_PATH] = {};

// ── Forward decls ────────────────────────────────────────────────────
bool CreateDeviceD3D(HWND hWnd);
void CleanupDeviceD3D();
void CreateRenderTarget();
void CleanupRenderTarget();
LRESULT WINAPI WndProc(HWND hWnd, UINT msg, WPARAM wParam, LPARAM lParam);

extern IMGUI_IMPL_API LRESULT ImGui_ImplWin32_WndProcHandler(HWND, UINT, WPARAM, LPARAM);

// ────────────────────────────────────────────────────────────────────
int APIENTRY WinMain(HINSTANCE hInst, HINSTANCE, LPSTR, int) {
    // Резолвим пути относительно exe.
    GetModuleFileNameA(NULL, g_exe_dir, MAX_PATH);
    char *slash = strrchr(g_exe_dir, '\\');
    if (slash) *(slash + 1) = '\0';
    snprintf(g_ini_path, sizeof(g_ini_path), "%sc3patch.ini",  g_exe_dir);
    snprintf(g_host_dll, sizeof(g_host_dll), "%sc3patch.dll",  g_exe_dir);
    snprintf(g_log_path, sizeof(g_log_path), "%sc3patch.log",  g_exe_dir);

    ini::set_path(g_ini_path);

    // Init under-the-hood modules.
    tab_plugins::init();
    tab_log::init(g_log_path);
    tab_actions::init(g_host_dll, g_ini_path);
    tab_scripts::init(g_exe_dir);

    // Создаём window.
    WNDCLASSEXA wc = { sizeof(wc), CS_CLASSDC, WndProc, 0L, 0L,
                       GetModuleHandle(NULL), NULL, NULL, NULL, NULL,
                       "c3patch_gui", NULL };
    ::RegisterClassExA(&wc);
    HWND hwnd = ::CreateWindowA(wc.lpszClassName, "c3patch GUI",
                                 WS_OVERLAPPEDWINDOW, 100, 100, 1000, 720,
                                 NULL, NULL, wc.hInstance, NULL);

    if (!CreateDeviceD3D(hwnd)) {
        CleanupDeviceD3D();
        ::UnregisterClassA(wc.lpszClassName, wc.hInstance);
        MessageBoxA(NULL, "Не удалось создать D3D11 device.\n"
                    "Возможно отсутствует DirectX 11 runtime.",
                    "c3patch GUI", MB_ICONERROR);
        return 1;
    }

    ::ShowWindow(hwnd, SW_SHOWDEFAULT);
    ::UpdateWindow(hwnd);

    // Setup ImGui.
    IMGUI_CHECKVERSION();
    ImGui::CreateContext();
    ImGuiIO &io = ImGui::GetIO();
    io.ConfigFlags |= ImGuiConfigFlags_NavEnableKeyboard;
    io.IniFilename = NULL;  // не сохраняем layout (нам не нужно)
    ImGui::StyleColorsDark();

    // Грузим Segoe UI с диапазоном кириллицы — дефолтный ImGui-font
    // только ASCII, без этого русский текст превращается в `?`.
    // segoeui.ttf есть на любом Vista+. Fallback на default — если файла
    // нет (нестандартный Windows), будет ASCII-only.
    ImFontConfig fcfg;
    fcfg.OversampleH = 2;
    fcfg.OversampleV = 2;
    ImFont *font = io.Fonts->AddFontFromFileTTF(
        "C:\\Windows\\Fonts\\segoeui.ttf", 16.0f, &fcfg,
        io.Fonts->GetGlyphRangesCyrillic());
    if (!font) io.Fonts->AddFontDefault();

    ImGui_ImplWin32_Init(hwnd);
    ImGui_ImplDX11_Init(g_pd3dDevice, g_pd3dDeviceContext);

    // Auto-inject: если Cossacks запущен при старте и host не загружен,
    // инжектим сразу — матчит поведение console-loader'а. Также
    // отслеживаем новые запуски игры в main loop.
    DWORD last_seen_pid     = 0;
    DWORD last_inject_check = 0;
    char  last_inject_msg[256] = {};

    int current_tab = 0;  // 0=plugins, 1=log, 2=actions

    // ── Main loop ────────────────────────────────────────────────────
    bool done = false;
    while (!done) {
        MSG msg;
        while (::PeekMessage(&msg, NULL, 0U, 0U, PM_REMOVE)) {
            ::TranslateMessage(&msg);
            ::DispatchMessage(&msg);
            if (msg.message == WM_QUIT) done = true;
        }
        if (done) break;

        if (g_ResizeWidth != 0 && g_ResizeHeight != 0) {
            CleanupRenderTarget();
            g_pSwapChain->ResizeBuffers(0, g_ResizeWidth, g_ResizeHeight,
                                         DXGI_FORMAT_UNKNOWN, 0);
            g_ResizeWidth = g_ResizeHeight = 0;
            CreateRenderTarget();
        }

        // ── Auto-inject check (~раз в 1.5 сек) ───────────────────────
        DWORD now_ms = GetTickCount();
        if (now_ms - last_inject_check > 1500) {
            last_inject_check = now_ms;
            DWORD pid = injector::find_cossacks_pid();
            if (pid && pid != last_seen_pid) {
                last_seen_pid = pid;
                if (!injector::is_dll_loaded(pid, "c3patch.dll")) {
                    char err[256];
                    if (injector::inject_dll(pid, g_host_dll, err, sizeof(err))) {
                        snprintf(last_inject_msg, sizeof(last_inject_msg),
                                 "Auto-inject OK -> PID %lu", pid);
                    } else {
                        snprintf(last_inject_msg, sizeof(last_inject_msg),
                                 "Auto-inject FAILED: %s", err);
                    }
                }
            } else if (!pid) {
                last_seen_pid = 0;  // игра закрылась — позволим re-inject при перезапуске
            }
        }

        ImGui_ImplDX11_NewFrame();
        ImGui_ImplWin32_NewFrame();
        ImGui::NewFrame();

        // Заполняем всё окно одной root-window'кой (без borders/title)
        ImGuiViewport *vp = ImGui::GetMainViewport();
        ImGui::SetNextWindowPos(vp->Pos);
        ImGui::SetNextWindowSize(vp->Size);
        ImGui::Begin("##root", nullptr,
            ImGuiWindowFlags_NoTitleBar | ImGuiWindowFlags_NoResize |
            ImGuiWindowFlags_NoMove | ImGuiWindowFlags_NoCollapse |
            ImGuiWindowFlags_NoBringToFrontOnFocus | ImGuiWindowFlags_NoScrollbar);

        // Резервируем место под status bar внизу — child с -status_h
        // даёт TabBar и его контенту точно вычислимый remaining height
        // без перекрытия status'а.
        float status_h = ImGui::GetFrameHeightWithSpacing() + 4.0f;
        ImGui::BeginChild("##main_area", ImVec2(0, -status_h), false, 0);

        if (ImGui::BeginTabBar("##tabs")) {
            if (ImGui::BeginTabItem("Плагины")) {
                current_tab = 0;
                tab_plugins::draw();
                ImGui::EndTabItem();
            }
            if (ImGui::BeginTabItem("Лог")) {
                current_tab = 1;
                tab_log::draw();
                ImGui::EndTabItem();
            }
            if (ImGui::BeginTabItem("Действия")) {
                current_tab = 2;
                tab_actions::draw();
                ImGui::EndTabItem();
            }
            if (ImGui::BeginTabItem("Скрипты")) {
                current_tab = 3;
                tab_scripts::draw();
                ImGui::EndTabItem();
            }
            ImGui::EndTabBar();
        }
        ImGui::EndChild();

        // ── Status bar ───────────────────────────────────────────────
        ImGui::Separator();
        DWORD pid = injector::find_cossacks_pid();
        if (pid) {
            bool host_loaded = injector::is_dll_loaded(pid, "c3patch.dll");
            if (host_loaded) {
                ImGui::TextColored(ImVec4(0.4f, 1.0f, 0.4f, 1.0f),
                    "Cossacks PID %lu - c3patch.dll загружен", pid);
            } else {
                ImGui::TextColored(ImVec4(1.0f, 0.7f, 0.2f, 1.0f),
                    "Cossacks PID %lu - c3patch.dll НЕ загружен (auto-inject пытается, или Действия -> Inject)", pid);
            }
        } else {
            ImGui::TextColored(ImVec4(0.7f, 0.7f, 0.7f, 1.0f),
                "Cossacks не запущен (запусти через Steam, GUI авто-инжектит при появлении процесса)");
        }
        if (last_inject_msg[0]) {
            ImGui::SameLine();
            ImGui::TextDisabled("  |  %s", last_inject_msg);
        }
        (void)current_tab;

        ImGui::End();

        // Render
        ImGui::Render();
        const float clear[4] = { 0.10f, 0.10f, 0.12f, 1.0f };
        g_pd3dDeviceContext->OMSetRenderTargets(1, &g_mainRenderTargetView, NULL);
        g_pd3dDeviceContext->ClearRenderTargetView(g_mainRenderTargetView, clear);
        ImGui_ImplDX11_RenderDrawData(ImGui::GetDrawData());
        g_pSwapChain->Present(1, 0);  // vsync
    }

    // Cleanup
    tab_log::shutdown();
    ImGui_ImplDX11_Shutdown();
    ImGui_ImplWin32_Shutdown();
    ImGui::DestroyContext();
    CleanupDeviceD3D();
    ::DestroyWindow(hwnd);
    ::UnregisterClassA(wc.lpszClassName, wc.hInstance);
    return 0;
}

// ── DX11 helpers ────────────────────────────────────────────────────
bool CreateDeviceD3D(HWND hWnd) {
    DXGI_SWAP_CHAIN_DESC sd = {};
    sd.BufferCount        = 2;
    sd.BufferDesc.Width   = 0;
    sd.BufferDesc.Height  = 0;
    sd.BufferDesc.Format  = DXGI_FORMAT_R8G8B8A8_UNORM;
    sd.BufferDesc.RefreshRate.Numerator   = 60;
    sd.BufferDesc.RefreshRate.Denominator = 1;
    sd.Flags               = DXGI_SWAP_CHAIN_FLAG_ALLOW_MODE_SWITCH;
    sd.BufferUsage         = DXGI_USAGE_RENDER_TARGET_OUTPUT;
    sd.OutputWindow        = hWnd;
    sd.SampleDesc.Count    = 1;
    sd.SampleDesc.Quality  = 0;
    sd.Windowed            = TRUE;
    sd.SwapEffect          = DXGI_SWAP_EFFECT_DISCARD;

    UINT createDeviceFlags = 0;
    D3D_FEATURE_LEVEL featureLevelArray[2] = {
        D3D_FEATURE_LEVEL_11_0, D3D_FEATURE_LEVEL_10_0,
    };
    D3D_FEATURE_LEVEL featureLevel;
    HRESULT res = D3D11CreateDeviceAndSwapChain(NULL, D3D_DRIVER_TYPE_HARDWARE,
        NULL, createDeviceFlags, featureLevelArray, 2, D3D11_SDK_VERSION,
        &sd, &g_pSwapChain, &g_pd3dDevice, &featureLevel, &g_pd3dDeviceContext);
    if (res == DXGI_ERROR_UNSUPPORTED) {
        res = D3D11CreateDeviceAndSwapChain(NULL, D3D_DRIVER_TYPE_WARP, NULL,
            createDeviceFlags, featureLevelArray, 2, D3D11_SDK_VERSION,
            &sd, &g_pSwapChain, &g_pd3dDevice, &featureLevel, &g_pd3dDeviceContext);
    }
    if (res != S_OK) return false;
    CreateRenderTarget();
    return true;
}

void CleanupDeviceD3D() {
    CleanupRenderTarget();
    if (g_pSwapChain)        { g_pSwapChain->Release();        g_pSwapChain        = nullptr; }
    if (g_pd3dDeviceContext) { g_pd3dDeviceContext->Release(); g_pd3dDeviceContext = nullptr; }
    if (g_pd3dDevice)        { g_pd3dDevice->Release();        g_pd3dDevice        = nullptr; }
}

void CreateRenderTarget() {
    ID3D11Texture2D *pBackBuffer;
    g_pSwapChain->GetBuffer(0, IID_PPV_ARGS(&pBackBuffer));
    g_pd3dDevice->CreateRenderTargetView(pBackBuffer, NULL, &g_mainRenderTargetView);
    pBackBuffer->Release();
}

void CleanupRenderTarget() {
    if (g_mainRenderTargetView) {
        g_mainRenderTargetView->Release();
        g_mainRenderTargetView = nullptr;
    }
}

LRESULT WINAPI WndProc(HWND hWnd, UINT msg, WPARAM wParam, LPARAM lParam) {
    if (ImGui_ImplWin32_WndProcHandler(hWnd, msg, wParam, lParam))
        return true;

    switch (msg) {
    case WM_SIZE:
        if (wParam == SIZE_MINIMIZED) return 0;
        g_ResizeWidth  = (UINT)LOWORD(lParam);
        g_ResizeHeight = (UINT)HIWORD(lParam);
        return 0;
    case WM_SYSCOMMAND:
        if ((wParam & 0xfff0) == SC_KEYMENU) return 0;  // disable alt-menu
        break;
    case WM_DESTROY:
        ::PostQuitMessage(0);
        return 0;
    }
    return ::DefWindowProcA(hWnd, msg, wParam, lParam);
}
