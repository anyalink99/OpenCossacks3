@echo off
REM Build pause_on_alttab.dll
setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 ( echo ERROR: vcvars32.bat & exit /b 1 )

cl /nologo /LD /MT /O2 /W3 /EHsc pause_on_alttab.cpp /Fe:pause_on_alttab.dll /link /SUBSYSTEM:WINDOWS
if errorlevel 1 ( echo BUILD FAILED & exit /b 1 )
del pause_on_alttab.obj pause_on_alttab.exp pause_on_alttab.lib 2>nul
echo.
echo BUILT: pause_on_alttab.dll
dir /b pause_on_alttab.dll
endlocal
