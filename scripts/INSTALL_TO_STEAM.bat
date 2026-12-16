@echo off
setlocal
cd /d "%~dp0.."
title Install Win64 Cossacks 3 to Steam
python tools\install_steam_win64.py --install %*
pause
endlocal
