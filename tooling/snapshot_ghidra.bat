@echo off
REM Снимает datestamp'нутый снапшот живого Ghidra-проекта в C:\re\snapshots\.
REM Снапшоты НЕ хранятся в репо — они слишком большие (~200 MB каждый).
REM Перед запуском: закрой Ghidra GUI (иначе lock-файлы попадут в копию).
REM
REM Используй когда: сделал заметную работу в Ghidra (rename'ы, struct'ы,
REM комментарии), и хочешь иметь точку отката. Pass-2 восстанавливает
REM базовый набор имён за 30 секунд, так что для чистого набора скрипта
REM снапшот не нужен — нужен только когда есть ручные правки сверх него.

setlocal
set TS=%date:~6,4%-%date:~3,2%-%date:~0,2%_%time:~0,2%-%time:~3,2%
set TS=%TS: =0%
set DEST=C:\re\snapshots\%TS%

if not exist "C:\re\snapshots\" mkdir "C:\re\snapshots\"
if exist "C:\re\projects\cossacks.lock" (
    echo ERROR: Ghidra GUI lock is active. Close Ghidra first.
    exit /b 1
)

echo Snapshotting C:\re\projects\ to %DEST%
xcopy "C:\re\projects\*" "%DEST%\" /E /I /H /Q /Y
if errorlevel 1 (
    echo Snapshot failed.
    exit /b 1
)
echo Done: %DEST%
endlocal
