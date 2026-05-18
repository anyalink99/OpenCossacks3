@echo off
REM Build hello.dll as 32-bit (cossacks.exe is x86) via MSVC 2022.
REM Output: hello.dll in this directory.

setlocal
cd /d "%~dp0"

REM Initialise 32-bit toolchain (sets PATH, INCLUDE, LIB for x86 cl.exe).
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 (
    echo ERROR: vcvars32.bat failed.
    exit /b 1
)

REM /LD     — build DLL
REM /MT     — static CRT (no msvcrt dependency for the host process)
REM /O2     — optimize
REM /nologo — silence header
REM /W3     — warning level
cl /nologo /LD /MT /O2 /W3 hello.cpp /Fe:hello.dll /link /SUBSYSTEM:WINDOWS

if errorlevel 1 (
    echo BUILD FAILED.
    exit /b 1
)

REM Clean intermediate files
del hello.obj hello.exp hello.lib 2>nul

echo.
echo BUILT: hello.dll
dir /b hello.dll
endlocal
