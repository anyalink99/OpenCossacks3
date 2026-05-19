@echo off
REM Build c3patch.dll (host) — 32-bit DLL.

setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 (
    echo ERROR: vcvars32.bat failed.
    exit /b 1
)

cl /nologo /LD /MT /O2 /W3 /EHsc host.cpp /Fe:c3patch.dll /link /SUBSYSTEM:WINDOWS user32.lib

if errorlevel 1 (
    echo BUILD FAILED.
    exit /b 1
)

del host.obj host.exp host.lib 2>nul

echo.
echo BUILT: c3patch.dll
dir /b c3patch.dll
endlocal
