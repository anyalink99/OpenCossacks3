@echo off
REM Takes a datestamped snapshot of the live Ghidra project in C:\re\snapshots\.
REM Snapshots are NOT stored in the repo — they are too large (~200 MB each).
REM Before running: close the Ghidra GUI (otherwise lock files end up in the copy).
REM
REM Use this when you have done substantial work in Ghidra (renames, structs,
REM comments) and want a rollback point. Pass 2 restores the baseline name set
REM in 30 seconds, so a snapshot is only needed when you have manual edits on top.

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
