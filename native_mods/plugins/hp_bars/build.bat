@echo off
REM Build hp_bars.dll — 32-bit DLL.

setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 (
    echo ERROR: vcvars32.bat failed.
    exit /b 1
)

cl /nologo /LD /MT /O2 /W3 /EHsc hp_bars.cpp /Fe:hp_bars.dll /link /SUBSYSTEM:WINDOWS

if errorlevel 1 (
    echo BUILD FAILED.
    exit /b 1
)

del hp_bars.obj hp_bars.exp hp_bars.lib 2>nul

echo.
echo BUILT: hp_bars.dll
dir /b hp_bars.dll
endlocal
