@echo off
REM Build trade.dll
setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 ( echo ERROR: vcvars32.bat & exit /b 1 )

cl /nologo /LD /MT /O2 /W3 /EHsc trade.cpp /Fe:trade.dll /link /SUBSYSTEM:WINDOWS
if errorlevel 1 ( echo BUILD FAILED & exit /b 1 )

del trade.obj trade.exp trade.lib 2>nul

echo.
echo BUILT: trade.dll
dir /b trade.dll
endlocal
