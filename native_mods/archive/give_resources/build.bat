@echo off
REM Build give_resources.dll as 32-bit DLL (cossacks.exe is x86).

setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 (
    echo ERROR: vcvars32.bat failed.
    exit /b 1
)

cl /nologo /LD /MT /O2 /W3 /EHsc give_resources.cpp /Fe:give_resources.dll /link /SUBSYSTEM:WINDOWS

if errorlevel 1 (
    echo BUILD FAILED.
    exit /b 1
)

del give_resources.obj give_resources.exp give_resources.lib 2>nul

echo.
echo BUILT: give_resources.dll
dir /b give_resources.dll
endlocal
