@echo off
setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 ( echo ERROR: vcvars32.bat failed & exit /b 1 )

cl /nologo /LD /MT /O2 /W4 /EHsc /utf-8 replay_controller.cpp ^
   /Fe:replay_controller.dll /link /SUBSYSTEM:WINDOWS /OPT:REF /OPT:ICF
if errorlevel 1 ( echo BUILD FAILED: replay_controller.dll & exit /b 1 )

del replay_controller.obj replay_controller.exp replay_controller.lib 2>nul
echo BUILT: replay_controller.dll
endlocal
