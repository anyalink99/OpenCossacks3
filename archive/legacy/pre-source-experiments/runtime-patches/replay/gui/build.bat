@echo off
setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 ( echo ERROR: vcvars32.bat failed & exit /b 1 )

set IMGUI=..\..\gui\imgui
set SRC=main.cpp replay_client.cpp ..\..\gui\injector.cpp ^
        %IMGUI%\imgui.cpp %IMGUI%\imgui_draw.cpp %IMGUI%\imgui_tables.cpp %IMGUI%\imgui_widgets.cpp ^
        %IMGUI%\backends\imgui_impl_win32.cpp %IMGUI%\backends\imgui_impl_dx11.cpp
set CFLAGS=/nologo /O2 /W4 /EHsc /MT /DNDEBUG /utf-8 /I%IMGUI%

rc.exe /nologo /fo c3replay.res c3replay.rc
if errorlevel 1 ( echo RESOURCE BUILD FAILED & exit /b 1 )

cl %CFLAGS% %SRC% c3replay.res /Fe:c3replay.exe ^
   /link /SUBSYSTEM:WINDOWS /OPT:REF /OPT:ICF /MANIFEST:NO
if errorlevel 1 ( echo BUILD FAILED: c3replay.exe & exit /b 1 )

mt.exe -nologo -manifest c3replay.manifest -outputresource:c3replay.exe;1
if errorlevel 1 ( echo MT.EXE FAILED & exit /b 1 )

del *.obj c3replay.res 2>nul
echo BUILT: c3replay.exe
endlocal
