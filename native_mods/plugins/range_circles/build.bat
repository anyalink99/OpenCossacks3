@echo off
REM Build range_circles.dll
setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 ( echo ERROR: vcvars32.bat & exit /b 1 )

cl /nologo /LD /MT /O2 /W3 /EHsc range_circles.cpp /Fe:range_circles.dll /link /SUBSYSTEM:WINDOWS
if errorlevel 1 ( echo BUILD FAILED & exit /b 1 )
del range_circles.obj range_circles.exp range_circles.lib 2>nul
echo.
echo BUILT: range_circles.dll
dir /b range_circles.dll
endlocal
