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
if exist dist rmdir /s /q dist
mkdir dist
mkdir dist\plugins
copy /y loader\c3patch.exe dist\c3patch.exe >nul
copy /y gui\c3patch_gui.exe dist\c3patch_gui.exe >nul
copy /y host\c3patch.dll dist\c3patch.dll >nul
copy /y c3patch.ini.example dist\c3patch.ini >nul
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
