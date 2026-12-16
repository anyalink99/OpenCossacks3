@echo off
REM Build resource_chunks.dll - host-based plugin.

setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 (
    echo ERROR: vcvars32.bat failed.
    exit /b 1
)

cl /nologo /LD /MT /O2 /W3 /EHsc resource_chunks.cpp /Fe:resource_chunks.dll /link /SUBSYSTEM:WINDOWS

if errorlevel 1 (
    echo BUILD FAILED.
    exit /b 1
)

del resource_chunks.obj resource_chunks.exp resource_chunks.lib 2>nul

echo.
echo BUILT: resource_chunks.dll
dir /b resource_chunks.dll
endlocal
