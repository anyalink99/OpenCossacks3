@echo off
setlocal
cd /d "%~dp0"
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 exit /b 1
cl /nologo /MT /O2 /W4 /EHsc /utf-8 embedded_resource_test.cpp /Fe:embedded_resource_test.exe
if errorlevel 1 exit /b 1
del *.obj 2>nul
embedded_resource_test.exe
endlocal
