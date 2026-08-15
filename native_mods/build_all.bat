@echo off
REM build_all.bat - rebuild loader.exe + c3patch.dll (host) + plugins,
REM stage to dist/.

setlocal enabledelayedexpansion
set ROOT=%~dp0
cd /d "%ROOT%"

echo === Building loader ===
call "%ROOT%loader\build.bat"
if errorlevel 1 ( echo FAILED: loader & exit /b 1 )

echo.
echo === Building host (c3patch.dll) ===
call "%ROOT%host\build.bat"
if errorlevel 1 ( echo FAILED: host & exit /b 1 )

echo.
echo === Building GUI (c3patch_gui.exe) ===
call "%ROOT%gui\build.bat"
if errorlevel 1 ( echo FAILED: gui & exit /b 1 )

echo.
echo === Building replay controller (c3replay.exe) ===
call "%ROOT%replay\build.bat"
if errorlevel 1 ( echo FAILED: replay controller & exit /b 1 )

echo.
echo === Building C3AI live agent bridge (c3agent.exe) ===
call "%ROOT%..\c3ai\c3agent\build.bat"
if errorlevel 1 ( echo FAILED: live agent bridge & exit /b 1 )

echo.
echo === Building plugins ===
for /d %%P in ("%ROOT%plugins\*") do (
    if exist "%%P\build.bat" (
        echo --- %%P
        call "%%P\build.bat"
        if errorlevel 1 ( echo FAILED: %%P & exit /b 1 )
    )
)
cd /d "%ROOT%"

echo.
echo === Staging to dist/ ===
REM Preserve user's c3patch.ini if it exists (host writes new schema-defaults
REM into it on plugin load; loosing user customisations is rude). Plugins/
REM directory is wiped to remove DLLs from removed plugins.
if exist dist\plugins rmdir /s /q dist\plugins
if not exist dist mkdir dist
mkdir dist\plugins
copy /y loader\c3patch.exe dist\c3patch.exe >nul
copy /y gui\c3patch_gui.exe dist\c3patch_gui.exe >nul
copy /y host\c3patch.dll dist\c3patch.dll >nul
copy /y replay\gui\c3replay.exe dist\c3replay.exe >nul
copy /y ..\c3ai\c3agent\server\c3agent.exe dist\c3agent.exe >nul
if exist dist\replay_controller.dll del /q dist\replay_controller.dll
copy /y c3patch.ini.example dist\c3patch.ini.example >nul
if not exist dist\c3patch.ini copy /y c3patch.ini.example dist\c3patch.ini >nul
copy /y dist-readme.md dist\README.md >nul 2>nul

for /d %%P in (plugins\*) do (
    for %%D in (%%P\*.dll) do (
        copy /y "%%D" dist\plugins\ >nul
        echo   staged %%~nxD
    )
)

echo.
echo === Done. Distributable in dist/ ===
dir /b dist\
echo.
dir /b dist\plugins\
endlocal
