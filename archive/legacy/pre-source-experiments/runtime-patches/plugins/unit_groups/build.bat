@echo off
REM Build unit_groups.dll — 32-bit DLL.

setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 (
    echo ERROR: vcvars32.bat failed.
    exit /b 1
)

cl /nologo /LD /MT /O2 /W3 /EHsc unit_groups.cpp /Fe:unit_groups.dll /link /SUBSYSTEM:WINDOWS

if errorlevel 1 (
    echo BUILD FAILED.
    exit /b 1
)

del unit_groups.obj unit_groups.exp unit_groups.lib 2>nul

echo.
echo BUILT: unit_groups.dll
dir /b unit_groups.dll
endlocal
