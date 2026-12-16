@echo off
setlocal
cd /d "%~dp0.."

title Cossacks 3 (Win32 Standalone Sandbox)

where python >nul 2>&1
if not errorlevel 1 (
    set "PY_CMD=python"
) else (
    where py >nul 2>&1
    if not errorlevel 1 (
        set "PY_CMD=py -3"
    ) else (
        echo [ERROR] Python 3 was not found in PATH.
        echo Install Python 3 or add it to PATH, then try again.
        pause
        exit /b 1
    )
)

%PY_CMD% tools\run_win32_sandbox.py --launch --detach %*
set "RC=%ERRORLEVEL%"
if not "%RC%"=="0" (
    echo.
    echo [ERROR] Cossacks 3 Win32 exited with error code %RC%.
    pause
    exit /b %RC%
)

endlocal
exit /b 0
