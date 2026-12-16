@echo off
setlocal
cd /d "%~dp0.."
title Restore Original Steam Cossacks 3
python tools\install_steam_win64.py --restore %*
pause
endlocal
