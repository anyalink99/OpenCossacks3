@echo off
setlocal
cd /d "%~dp0"

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 ( echo ERROR: vcvars32.bat failed & exit /b 1 )

rc.exe /nologo /fo c3agent.res c3agent.rc
if errorlevel 1 ( echo RESOURCE BUILD FAILED & exit /b 1 )

cl /nologo /O2 /W4 /EHsc /MT /DNDEBUG /utf-8 main.cpp agent_client.cpp ^
   ..\..\..\native_mods\gui\injector.cpp c3agent.res /Fe:c3agent.exe ^
   /link user32.lib /SUBSYSTEM:CONSOLE /OPT:REF /OPT:ICF
if errorlevel 1 ( echo BUILD FAILED: c3agent.exe & exit /b 1 )

del *.obj c3agent.res 2>nul
echo BUILT: c3agent.exe
endlocal
