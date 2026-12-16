@echo off
REM Build balance_tweaks.dll — 32-bit DLL.

setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 (
    echo ERROR: vcvars32.bat failed.
    exit /b 1
)

cl /nologo /LD /MT /O2 /W3 /EHsc balance_tweaks.cpp /Fe:balance_tweaks.dll /link /SUBSYSTEM:WINDOWS

if errorlevel 1 (
    echo BUILD FAILED.
    exit /b 1
)

del balance_tweaks.obj balance_tweaks.exp balance_tweaks.lib 2>nul

echo.
echo BUILT: balance_tweaks.dll
dir /b balance_tweaks.dll
endlocal
