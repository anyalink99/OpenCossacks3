@echo off
setlocal
cd /d "%~dp0"
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 exit /b 1
cl /nologo /LD /MT /O2 /W4 /EHsc /utf-8 state_probe.cpp /Fe:state_probe.dll
if errorlevel 1 exit /b 1
del *.obj *.exp *.lib 2>nul
endlocal
