@echo off
setlocal
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat" >nul
if errorlevel 1 exit /b 1
cd /d "%~dp0\..\.."
if not exist .local\behavior-worker mkdir .local\behavior-worker
cl /nologo /W4 /O2 /EHsc /Fe.local\behavior-worker\pe_leaf_worker.exe /Fo.local\behavior-worker\pe_leaf_worker.obj toolchain\c3\pe_leaf_worker.cpp
exit /b %errorlevel%
