@echo off
setlocal
cd /d "%~dp0"
call ..\build.bat
if errorlevel 1 exit /b 1
cd /d "%~dp0"
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 exit /b 1
cl /nologo /MT /O2 /W4 /WX /EHsc test_anticheat.cpp /Fe:test_anticheat.exe
if errorlevel 1 exit /b 1
test_anticheat.exe
if errorlevel 1 exit /b 1
del test_anticheat.obj test_anticheat.exp test_anticheat.lib 2>nul
endlocal
