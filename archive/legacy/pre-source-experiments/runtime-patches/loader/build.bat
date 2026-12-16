@echo off
REM Build c3patch.exe — 32-bit Windows console EXE with embedded UAC manifest.
REM Manifest declares the EXE as asInvoker (not an installer) so Windows
REM Program Compatibility Assistant doesnt flag it as a failed setup.

setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 (
    echo ERROR: vcvars32.bat failed.
    exit /b 1
)

REM /MANIFEST:NO  disables the default cl-generated manifest.
REM mt.exe will embed our custom manifest as resource ID 1 below.
cl /nologo /MT /O2 /W3 /EHsc loader.cpp /Fe:c3patch.exe /link /SUBSYSTEM:CONSOLE /MANIFEST:NO

if errorlevel 1 (
    echo BUILD FAILED.
    exit /b 1
)

mt.exe -nologo -manifest c3patch.manifest -outputresource:c3patch.exe;1

if errorlevel 1 (
    echo MT.EXE FAILED to embed manifest.
    exit /b 1
)

del loader.obj 2>nul

echo.
echo BUILT: c3patch.exe with embedded manifest
dir /b c3patch.exe
endlocal
