@echo off
REM Build game_settings.dll — 32-bit DLL.

setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 (
    echo ERROR: vcvars32.bat failed.
    exit /b 1
)

cl /nologo /LD /MT /O2 /W3 /EHsc game_settings.cpp /Fe:game_settings.dll /link /SUBSYSTEM:WINDOWS

if errorlevel 1 (
    echo BUILD FAILED.
    exit /b 1
)

del game_settings.obj game_settings.exp game_settings.lib 2>nul

echo.
echo BUILT: game_settings.dll
dir /b game_settings.dll
endlocal
