@echo off
REM Build c3patch_gui.exe - 32-bit Win32 + DX11 + ImGui EXE.

setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 (
    echo ERROR: vcvars32.bat failed.
    exit /b 1
)

REM /MT static-link CRT, /O2 release, /W3 warnings, /EHsc C++ exceptions.
REM /DNDEBUG disables asserts in ImGui.

set SRC=main.cpp ini_helper.cpp injector.cpp tab_plugins.cpp tab_log.cpp tab_actions.cpp ^
        imgui\imgui.cpp imgui\imgui_draw.cpp imgui\imgui_tables.cpp imgui\imgui_widgets.cpp ^
        imgui\backends\imgui_impl_win32.cpp imgui\backends\imgui_impl_dx11.cpp

set CFLAGS=/nologo /O2 /W3 /EHsc /MT /DNDEBUG /Iimgui

cl %CFLAGS% %SRC% /Fe:c3patch_gui.exe ^
   /link /SUBSYSTEM:WINDOWS /OPT:REF /OPT:ICF

if errorlevel 1 (
    echo BUILD FAILED.
    exit /b 1
)

del *.obj 2>nul
del imgui\*.obj 2>nul
del imgui\backends\*.obj 2>nul

echo.
echo BUILT: c3patch_gui.exe
dir /b c3patch_gui.exe
endlocal
