@echo off
REM Build c3patch_gui.exe - 32-bit Win32 + DX11 + ImGui EXE with manifest.
REM
REM /MANIFEST:NO disables cl-generated default; mt.exe embeds our custom
REM manifest as resource ID 1 below. Manifest declares asInvoker +
REM supportedOS list, which suppresses the Windows Program Compatibility
REM Assistant "this program might not have installed correctly" popup.

setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 (
    echo ERROR: vcvars32.bat failed.
    exit /b 1
)

REM /MT static-link CRT, /O2 release, /W3 warnings, /EHsc C++ exceptions.
REM /DNDEBUG disables asserts in ImGui.

set SRC=main.cpp ini_helper.cpp injector.cpp tab_plugins.cpp tab_log.cpp tab_actions.cpp tab_scripts.cpp ^
        imgui\imgui.cpp imgui\imgui_draw.cpp imgui\imgui_tables.cpp imgui\imgui_widgets.cpp ^
        imgui\backends\imgui_impl_win32.cpp imgui\backends\imgui_impl_dx11.cpp

set CFLAGS=/nologo /O2 /W3 /EHsc /MT /DNDEBUG /Iimgui

cl %CFLAGS% %SRC% /Fe:c3patch_gui.exe ^
   /link /SUBSYSTEM:WINDOWS /OPT:REF /OPT:ICF /MANIFEST:NO

if errorlevel 1 (
    echo BUILD FAILED.
    exit /b 1
)

mt.exe -nologo -manifest c3patch_gui.manifest -outputresource:c3patch_gui.exe;1
if errorlevel 1 (
    echo MT.EXE FAILED to embed manifest.
    exit /b 1
)

del *.obj 2>nul
del imgui\*.obj 2>nul
del imgui\backends\*.obj 2>nul

echo.
echo BUILT: c3patch_gui.exe with embedded manifest
dir /b c3patch_gui.exe
endlocal
