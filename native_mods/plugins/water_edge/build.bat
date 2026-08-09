@echo off
REM Build water_edge.dll
setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 ( echo ERROR: vcvars32.bat & exit /b 1 )

cl /nologo /LD /MT /O2 /W3 /EHsc water_edge.cpp /Fe:water_edge.dll /link /SUBSYSTEM:WINDOWS
if errorlevel 1 ( echo BUILD FAILED & exit /b 1 )
del water_edge.obj water_edge.exp water_edge.lib 2>nul
echo.
echo BUILT: water_edge.dll
dir /b water_edge.dll
endlocal
