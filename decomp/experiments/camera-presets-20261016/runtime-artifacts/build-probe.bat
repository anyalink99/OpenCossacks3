@echo off
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat"
if errorlevel 1 exit /b 1
cl /nologo /W4 /O2 /EHsc /LD "C:\projects\other\cossacks-deep\decomp\experiments\camera-presets-20261016\native_probe.cpp" /Fe:camera-probe.dll /link user32.lib
