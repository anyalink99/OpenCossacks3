# Run from PowerShell at the repository root (or use the script's full path):
#   .\build.ps1                         # Production DLL: .\build\prod\d3d9.dll
#   .\build.ps1 -Test                   # Production DLL and all unit tests
#   .\build.ps1 -Flavor Research        # Research DLL: .\build\research\d3d9.dll
#   .\build.ps1 -Flavor Research -Test  # Research DLL and all unit tests
#
# Requires the Visual Studio x86 C++ toolchain. The script locates Visual
# Studio with vswhere, or uses cl.exe from an x86 Developer PowerShell.
# -DllOnly is accepted for older commands; DLL builds are already the default.

param(
    [ValidateSet('Production', 'Research')]
    [string]$Flavor = 'Production',
    [switch]$Test,
    # Kept so existing .\build.ps1 -DllOnly commands continue to work.
    [switch]$DllOnly
)

$ErrorActionPreference = 'Stop'

$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
$vcvars = $null
if (Test-Path -LiteralPath $vswhere) {
    $vsPath = & $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
    if ($vsPath) {
        $vcvars = Join-Path $vsPath 'VC\Auxiliary\Build\vcvarsall.bat'
    }
}
if (-not $vcvars -and
    (-not (Get-Command cl.exe -ErrorAction SilentlyContinue) -or
     -not (Get-Command rc.exe -ErrorAction SilentlyContinue))) {
    throw 'MSVC and the Windows resource compiler were not found. Run this script in an x86 Visual Studio Developer PowerShell.'
}

$flavorName = if ($Flavor -eq 'Production') { 'prod' } else { 'research' }
$outputDirectory = Join-Path $PSScriptRoot (Join-Path 'build' $flavorName)
$testDirectory = Join-Path $PSScriptRoot 'build\tests'
New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null
if ($Test) {
    New-Item -ItemType Directory -Path $testDirectory -Force | Out-Null
}
$dllOutput = "build\$flavorName\d3d9.dll"
Push-Location $PSScriptRoot
try {
    if ($vcvars) {
        $env:COSSACKS_VCVARS = $vcvars
        # VsDevCmd trusts inherited VS/SDK paths. A stale path from another
        # terminal or IDE can make it fail before cl.exe starts. Reset these
        # only in the child cmd.exe process, then initialize the x86 tools.
        $resetToolchain = @(
            'set "VSINSTALLDIR="',
            'set "VCINSTALLDIR="',
            'set "DevEnvDir="',
            'set "VSCMD_START_DIR="',
            'set "WindowsSdkDir="',
            'set "WindowsSDKVersion="',
            'set "UniversalCRTSdkDir="',
            'set "UCRTVersion="',
            'set "INCLUDE="',
            'set "LIB="',
            'set "LIBPATH="',
            'set "EXTERNAL_INCLUDE="'
        )
        $prefix = ($resetToolchain -join ' && ') + ' && call "%COSSACKS_VCVARS%" x86 && '
    } else {
        $prefix = ''
    }

    if ($Flavor -eq 'Research') {
        $moduleSources = 'd3d9\core\game_window.cpp d3d9\diagnostics\sampling_profiler.cpp'
        $definition = '/DC3_RUNTIME_RESEARCH'
    } else {
        $moduleSources = 'd3d9\fixes\minimized_host_lag_fix.cpp d3d9\fixes\multiple_instances_fix.cpp'
        $definition = ''
    }
    $resourceOutput = "build\$flavorName\d3d9_version.res"
    $resourceCommand = "rc /nologo /fo $resourceOutput d3d9\core\d3d9_version.rc"
    $dllCommand = "cl /nologo /EHsc /O2 /MT /std:c++17 $definition /LD d3d9\core\d3d9_proxy.cpp d3d9\script\script_errors_hook.cpp d3d9\script\script_error_window.cpp d3d9\core\runtime_log.cpp d3d9\fixes\refresh_rate_fix.cpp d3d9\anticheat\anticheat.cpp $moduleSources /Fo:build\$flavorName\ /link $resourceOutput /DEF:d3d9\d3d9.def /IMPLIB:build\$flavorName\d3d9_proxy.lib /OUT:$dllOutput user32.lib gdi32.lib"
    $commands = @($resourceCommand, $dllCommand)
    if ($Test) {
        $commands += 'cl /nologo /EHsc /O2 /MT /std:c++17 tests\anticheat_policy_tests.cpp /Fe:build\tests\anticheat_policy_tests.exe /Fo:build\tests\anticheat_policy_tests.obj'
        $commands += 'cl /nologo /EHsc /O2 /MT /std:c++17 tests\script_errors_hook_tests.cpp /Fe:build\tests\script_errors_hook_tests.exe /Fo:build\tests\script_errors_hook_tests.obj user32.lib'
        $commands += 'cl /nologo /EHsc /O2 /MT /std:c++17 tests\game_window_tests.cpp d3d9\core\game_window.cpp /Fe:build\tests\game_window_tests.exe /Fo:build\tests\ user32.lib'
        $commands += 'cl /nologo /EHsc /O2 /MT /std:c++17 tests\sampling_profiler_tests.cpp /Fe:build\tests\sampling_profiler_tests.exe /Fo:build\tests\sampling_profiler_tests.obj user32.lib'
        $commands += 'cl /nologo /EHsc /O2 /MT /std:c++17 tests\minimized_host_lag_fix_tests.cpp d3d9\core\runtime_log.cpp /Fe:build\tests\minimized_host_lag_fix_tests.exe /Fo:build\tests\ user32.lib'
        $commands += 'cl /nologo /EHsc /O2 /MT /std:c++17 tests\refresh_rate_fix_tests.cpp d3d9\core\runtime_log.cpp /Fe:build\tests\refresh_rate_fix_tests.exe /Fo:build\tests\ user32.lib'
        $commands += "cl /nologo /EHsc /O2 /MT /std:c++17 $definition tests\runtime_log_tests.cpp d3d9\core\runtime_log.cpp /Fe:build\tests\runtime_log_tests.exe /Fo:build\tests\ user32.lib"
        $commands += 'cl /nologo /EHsc /O2 /MT /std:c++17 tests\multiple_instances_fix_tests.cpp d3d9\fixes\multiple_instances_fix.cpp d3d9\core\runtime_log.cpp /Fe:build\tests\multiple_instances_fix_tests.exe /Fo:build\tests\ user32.lib'
    }
    foreach ($command in $commands) {
        & $env:ComSpec /d /c ($prefix + $command)
        if ($LASTEXITCODE -ne 0) {
            throw "MSVC build failed (exit code $LASTEXITCODE). See the compiler or linker output above."
        }
    }
    if ($Test) {
        & .\build\tests\anticheat_policy_tests.exe
        if ($LASTEXITCODE -ne 0) {
            throw "Anticheat policy tests failed with exit code $LASTEXITCODE."
        }
        & .\build\tests\script_errors_hook_tests.exe
        if ($LASTEXITCODE -ne 0) {
            throw "Hook tests failed with exit code $LASTEXITCODE."
        }
        & .\build\tests\game_window_tests.exe
        if ($LASTEXITCODE -ne 0) {
            throw "Game window tests failed with exit code $LASTEXITCODE."
        }
        & .\build\tests\sampling_profiler_tests.exe
        if ($LASTEXITCODE -ne 0) {
            throw "Sampling profiler tests failed with exit code $LASTEXITCODE."
        }
        & .\build\tests\minimized_host_lag_fix_tests.exe
        if ($LASTEXITCODE -ne 0) {
            throw "Minimized host lag fix tests failed with exit code $LASTEXITCODE."
        }
        & .\build\tests\refresh_rate_fix_tests.exe
        if ($LASTEXITCODE -ne 0) {
            throw "Refresh-rate fix tests failed with exit code $LASTEXITCODE."
        }
        & .\build\tests\multiple_instances_fix_tests.exe
        if ($LASTEXITCODE -ne 0) {
            throw "Multiple-instances fix tests failed with exit code $LASTEXITCODE."
        }
        & .\build\tests\runtime_log_tests.exe
        if ($LASTEXITCODE -ne 0) {
            throw "Runtime log tests failed with exit code $LASTEXITCODE."
        }
        & .\build\tests\runtime_log_tests.exe --defaults
        if ($LASTEXITCODE -ne 0) {
            throw "Runtime log default-fixes test failed with exit code $LASTEXITCODE."
        }
        & .\build\tests\runtime_log_tests.exe --none
        if ($LASTEXITCODE -ne 0) {
            throw "Runtime log disabled-fixes test failed with exit code $LASTEXITCODE."
        }
        & .\build\tests\runtime_log_tests.exe --script-off
        if ($LASTEXITCODE -ne 0) {
            throw "Runtime log disabled-script-module test failed with exit code $LASTEXITCODE."
        }
        & .\build\tests\runtime_log_tests.exe --core-off
        if ($LASTEXITCODE -ne 0) {
            throw "Runtime log Core=Off test failed with exit code $LASTEXITCODE."
        }
        & .\build\tests\runtime_log_tests.exe --core-error
        if ($LASTEXITCODE -ne 0) {
            throw "Runtime log Core=Error test failed with exit code $LASTEXITCODE."
        }
    }
} finally {
    Pop-Location
    if ($vcvars) {
        Remove-Item Env:COSSACKS_VCVARS
    }
}

Write-Host "Built $(Join-Path $PSScriptRoot $dllOutput)"
