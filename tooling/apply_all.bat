@echo off
REM ─────────────────────────────────────────────────────────────────────
REM apply_all.bat — единая точка входа для пересборки RE-инфраструктуры.
REM
REM Что делает (в порядке):
REM   1. NameKnownAnonymous  — применяет ручные имена к FUN_xxx
REM   2. TypeStructs         — определяет/обновляет структуры /Cossacks/
REM   3. TypeRTLHelpers      — применяет сигнатуры RTL/Engine функций
REM   4. ExportDWSFunctions  — выгружает derived/named_functions.json
REM   5. ExportAnonymousCandidates — derived/anonymous_candidates.json
REM   6. CategoriseNamedFunctions  — derived/function_categories.json
REM   7. ExportXrefs         — derived/xrefs.json (call graph)
REM   8. BuildFunctionIndex  — derived/functions.md (browsable markdown)
REM
REM Работает на _ro-mirror (C:\re\projects_ro). Live-проект в
REM C:\re\projects\ не трогается — его можно держать открытым в Ghidra
REM GUI параллельно. Чтобы синкнуть live → _ro перед апплаем, передай
REM аргумент `sync`:
REM     apply_all.bat sync
REM
REM Декомпиляцию всех функций apply_all НЕ делает (медленно и
REM редко нужно). Для этого есть отдельный run_decompile.bat и
REM DecompileAll.py.
REM ─────────────────────────────────────────────────────────────────────

setlocal
set GHIDRA=C:\re\ghidra\support\analyzeHeadless.bat
set PROJDIR=C:\re\projects_ro
set PROJNAME=cossacks
set BIN=cossacks.exe
set SCRIPTS=C:\projects\other\cossacks-deep\tooling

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
echo Derived artefacts in C:\projects\other\cossacks-deep\derived\
exit /b 0

:fail
echo.
echo === apply_all: FAILED at step above ===
exit /b 1
