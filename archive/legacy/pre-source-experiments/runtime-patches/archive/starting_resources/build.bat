@echo off
REM Build start_resources.dll as 32-bit DLL (cossacks.exe is x86).

setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 (
    echo ERROR: vcvars32.bat failed.
    exit /b 1
)

REM /LD     build DLL
REM /MT     static CRT
REM /O2     optimize
REM /W3     warning level
REM /EHsc   standard C++ exception model
cl /nologo /LD /MT /O2 /W3 /EHsc start_resources.cpp /Fe:start_resources.dll /link /SUBSYSTEM:WINDOWS

if errorlevel 1 (
    echo BUILD FAILED.
    exit /b 1
)

del start_resources.obj start_resources.exp start_resources.lib 2>nul

echo.
echo BUILT: start_resources.dll
dir /b start_resources.dll
endlocal
