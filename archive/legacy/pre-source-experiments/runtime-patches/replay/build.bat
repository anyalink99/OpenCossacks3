@echo off
setlocal
cd /d "%~dp0"

call controller\build.bat
if errorlevel 1 exit /b 1
call gui\build.bat
if errorlevel 1 exit /b 1

if not exist "..\dist" mkdir "..\dist"
copy /y gui\c3replay.exe ..\dist\c3replay.exe >nul
if errorlevel 1 ( echo ERROR: cannot stage c3replay.exe - is it still running? & exit /b 1 )
if exist "..\dist\replay_controller.dll" del /q "..\dist\replay_controller.dll"
echo STAGED: ..\dist\c3replay.exe ^(single-file build^)
endlocal
