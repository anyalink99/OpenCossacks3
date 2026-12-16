@echo off
REM Build cadencer_cap.dll
setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 ( echo ERROR: vcvars32.bat & exit /b 1 )

cl /nologo /LD /MT /O2 /W3 /EHsc cadencer_cap.cpp /Fe:cadencer_cap.dll /link /SUBSYSTEM:WINDOWS
if errorlevel 1 ( echo BUILD FAILED & exit /b 1 )
del cadencer_cap.obj cadencer_cap.exp cadencer_cap.lib 2>nul
echo.
echo BUILT: cadencer_cap.dll
dir /b cadencer_cap.dll
endlocal
