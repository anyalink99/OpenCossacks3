@echo off
rem Starts a release: checks branch/tag/version, pushes the vX.Y.Z tag,
rem GitHub Actions (.github/workflows/release.yml) builds and publishes it.
setlocal
cd /d "%~dp0"
where python >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Python not found in PATH.
  pause
  exit /b 1
)
python tools\release.py %*
set "RC=%ERRORLEVEL%"
echo.
pause
exit /b %RC%
