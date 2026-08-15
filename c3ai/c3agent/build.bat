@echo off
setlocal
cd /d "%~dp0"

echo === Building c3agent injected controller ===
call controller\build.bat
if errorlevel 1 ( echo FAILED: c3agent controller & exit /b 1 )

echo.
echo === Building one-file c3agent MCP server ===
call server\build.bat
if errorlevel 1 ( echo FAILED: c3agent server & exit /b 1 )

echo.
echo BUILT: server\c3agent.exe
endlocal
