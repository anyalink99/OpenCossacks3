@echo off
REM ─────────────────────────────────────────────────────────────────────
REM apply_all.bat — single entry point for rebuilding the RE metadata.
REM
REM Steps (in order):
REM   1. NameKnownAnonymous        — apply manual names to FUN_xxx
REM   2. TypeStructs               — define/update /Cossacks/ structs
REM   3. TypeRTLHelpers            — apply RTL/Engine function signatures
REM   4. ExportDWSFunctions        — export derived/named_functions.json
REM   5. ExportAnonymousCandidates — export derived/anonymous_candidates.json
REM   6. CategoriseNamedFunctions  — export derived/function_categories.json
REM   7. ExportXrefs               — export derived/xrefs.json (call graph)
REM   8. ExportGlobalRefs          — export derived/data_globals.json
REM   9. BuildFunctionIndex        — generate derived/functions.md
REM
REM Operates on the _ro mirror (C:\re\projects_ro). The live project in
REM C:\re\projects\ is untouched so it can stay open in the Ghidra GUI
REM in parallel. To sync live -> _ro before applying, pass `sync`:
REM     apply_all.bat sync
REM
REM apply_all does NOT bulk-decompile all functions (slow and rarely
REM needed). Use run_decompile.bat or DecompileAll.py separately.
REM ─────────────────────────────────────────────────────────────────────

setlocal
set GHIDRA=C:\re\ghidra\support\analyzeHeadless.bat
set PROJDIR=C:\re\projects_ro
set PROJNAME=cossacks
set BIN=cossacks.exe
set SCRIPTS=%~dp0
if "%SCRIPTS:~-1%"=="\" set SCRIPTS=%SCRIPTS:~0,-1%
for %%I in ("%SCRIPTS%\..") do set RESEARCH_ROOT=%%~fI

if "%1"=="sync" (
    if exist "C:\re\projects\cossacks.lock" (
        echo ERROR: live project has an active Ghidra lock. Close Ghidra GUI first.
        exit /b 1
    )
    echo === Sync live -^> _ro ===
    robocopy "C:\re\projects" "C:\re\projects_ro" /MIR /NFL /NDL /NJH /NJS /NC /NS /NP
    if errorlevel 8 (
        echo Sync failed.
        exit /b 1
    )
)

echo === 1/9 NameKnownAnonymous ===
call "%GHIDRA%" "%PROJDIR%" %PROJNAME% -process %BIN% -noanalysis ^
    -scriptPath "%SCRIPTS%" -postScript NameKnownAnonymous.py
if errorlevel 1 goto fail

echo === 2/9 TypeStructs ===
call "%GHIDRA%" "%PROJDIR%" %PROJNAME% -process %BIN% -noanalysis ^
    -scriptPath "%SCRIPTS%" -postScript TypeStructs.py
if errorlevel 1 goto fail

echo === 3/9 TypeRTLHelpers ===
call "%GHIDRA%" "%PROJDIR%" %PROJNAME% -process %BIN% -noanalysis ^
    -scriptPath "%SCRIPTS%" -postScript TypeRTLHelpers.py
if errorlevel 1 goto fail

echo === 4/9 ExportDWSFunctions (named_functions.json) ===
call "%GHIDRA%" "%PROJDIR%" %PROJNAME% -process %BIN% -noanalysis ^
    -scriptPath "%SCRIPTS%" -postScript ExportDWSFunctions.py
if errorlevel 1 goto fail

echo === 5/9 ExportAnonymousCandidates (anonymous_candidates.json) ===
call "%GHIDRA%" "%PROJDIR%" %PROJNAME% -process %BIN% -noanalysis ^
    -scriptPath "%SCRIPTS%" -postScript ExportAnonymousCandidates.py
if errorlevel 1 goto fail

echo === 6/9 CategoriseNamedFunctions (function_categories.json) ===
call "%GHIDRA%" "%PROJDIR%" %PROJNAME% -process %BIN% -noanalysis ^
    -scriptPath "%SCRIPTS%" -postScript CategoriseNamedFunctions.py
if errorlevel 1 goto fail

echo === 7/9 ExportXrefs (xrefs.json) ===
call "%GHIDRA%" "%PROJDIR%" %PROJNAME% -process %BIN% -noanalysis ^
    -scriptPath "%SCRIPTS%" -postScript ExportXrefs.py
if errorlevel 1 goto fail

echo === 8/9 ExportGlobalRefs (data_globals.json) ===
call "%GHIDRA%" "%PROJDIR%" %PROJNAME% -process %BIN% -noanalysis ^
    -scriptPath "%SCRIPTS%" -postScript ExportGlobalRefs.py
if errorlevel 1 goto fail

echo === 9/9 BuildFunctionIndex (functions.md) ===
python "%SCRIPTS%\BuildFunctionIndex.py"
if errorlevel 1 goto fail

echo.
echo === apply_all: DONE ===
echo Derived artefacts in %RESEARCH_ROOT%\derived\
exit /b 0

:fail
echo.
echo === apply_all: FAILED at step above ===
exit /b 1
