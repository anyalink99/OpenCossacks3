@echo off
REM Runs DecompileByName.py against the read-only Ghidra project mirror.
REM Pre-conditions:
REM   1. C:\re\out\decompile_request.txt exists (one function name per line).
REM   2. The live Ghidra project is closed OR we're using the _ro mirror
REM      (default below uses _ro so it is safe to run while GUI is open).
REM
REM Output: C:\re\out\decomp\<name>.c per requested function.

"C:\re\ghidra\support\analyzeHeadless.bat" ^
    "C:\re\projects_ro" cossacks ^
    -process cossacks.exe ^
    -noanalysis ^
    -scriptPath "C:\projects\other\cossacks-deep\tooling" ^
    -postScript DecompileByName.py
