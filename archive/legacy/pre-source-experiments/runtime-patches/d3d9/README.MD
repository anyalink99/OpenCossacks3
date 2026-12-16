# Cossacks 3 runtime patch

32-bit `d3d9.dll` proxy with refresh-rate, minimized-host lag and multiple-instance
fixes, script error reporting, and starting-roster intruder protection.

Build with the Visual Studio x86 C++ toolchain: `.\build.ps1`. Add `-Test` to run
tests or `-Flavor Research` to build the profiler variant.

Copy `build\prod\d3d9.dll` and `cossacks_patch.ini` beside the game executable.
See [docs](docs/) for details.
