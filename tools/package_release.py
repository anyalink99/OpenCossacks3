#!/usr/bin/env python3
"""Package a standalone OpenCossacks3 Win64 player release ZIP.

Bundles:
  - cossacks64.exe (compiled from src/engine.dpr with FPC -O3)
  - win64/ open-source audio runtime DLLs (OpenAL32.dll, ogg.dll, vorbis.dll,
    vorbisfile.dll) + alsoft.ini
  - win64/oc3_mods/ bundled native script mods (when <repo-root>/oc3_mods/ exists)
  - Zero-Python INSTALL_TO_STEAM.bat and RESTORE_STEAM_ORIGINAL.bat launchers
    (built-in Windows PowerShell locates Steam, copies steam_api64.dll from the
    user's own local Steam installation or downloads Valve's copy from NuGet
    (SHA-256 checked), and installs win64/ + cossacks64.exe as
    OpenCossacks3.exe with a desktop shortcut; -Play port|original says what
    cossacks.exe, so Play in Steam, starts)
  - OpenCossacks3Updater.exe (optional, --installer): GUI installer that finds
    the Steam or GOG copy of Cossacks 3 (tools/build_installer.py)
  - README.txt and LICENSE

Proprietary Valve binaries (steam_api64.dll) and Cossacks 3 game assets are
never bundled into the archive.
"""

from __future__ import annotations

import argparse
import hashlib
import os
import shutil
import struct
import sys
import zipfile
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
DEFAULT_EXE = REPO_ROOT / ".local" / "build_win64" / "exe" / "cossacks64.exe"
DEFAULT_RUNTIME_DIR = REPO_ROOT / ".local" / "runtime_win64"
DEFAULT_OC3_MODS_DIR = REPO_ROOT / "oc3_mods"
DEFAULT_OUT_DIR = REPO_ROOT / ".local" / "release"
SKIP_DIR_NAMES = {".git", "__pycache__"}

OPEN_SOURCE_DLLS = (
    "OpenAL32.dll",
    "ogg.dll",
    "vorbis.dll",
    "vorbisfile.dll",
)

ALSOFT_INI_DEFAULT = """[general]
drivers = wasapi,dsound,winmm
channels = stereo
sample-type = float32
frequency = 22050
periods = 3
period_size = 256
sources = 256
slots = 64
hrtf = false
resampler = bsinc24
"""

INSTALL_BAT_CONTENT = r"""@echo off
setlocal
title OpenCossacks3 Win64 - Install to Steam
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0win64\install_steam.ps1" -Action install %*
set "RC=%ERRORLEVEL%"
echo.
pause
exit /b %RC%
"""

RESTORE_BAT_CONTENT = r"""@echo off
setlocal
title OpenCossacks3 Win64 - Restore Original Steam Executable
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0win64\install_steam.ps1" -Action restore %*
set "RC=%ERRORLEVEL%"
echo.
pause
exit /b %RC%
"""

INSTALL_PS1_CONTENT = r"""param(
    [ValidateSet("install", "restore", "status")]
    [string]$Action = "install",
    [string]$SteamDir = "",
    [ValidateSet("port", "original")]
    [string]$Play = "port",
    [switch]$NoShortcut
)

$ErrorActionPreference = "Stop"

function Test-PeMachine([string]$FilePath) {
    if (-not (Test-Path -LiteralPath $FilePath)) { return 0 }
    $fs = [System.IO.File]::OpenRead($FilePath)
    try {
        $br = New-Object System.IO.BinaryReader($fs)
        if ($fs.Length -lt 64) { return 0 }
        $mz = $br.ReadBytes(2)
        if ($mz[0] -ne 0x4D -or $mz[1] -ne 0x5A) { return 0 }
        $fs.Seek(0x3C, [System.IO.SeekOrigin]::Begin) | Out-Null
        $peOff = $br.ReadInt32()
        if ($peOff -lt 64 -or ($peOff + 6) -gt $fs.Length) { return 0 }
        $fs.Seek($peOff, [System.IO.SeekOrigin]::Begin) | Out-Null
        $sig = $br.ReadBytes(4)
        if ($sig[0] -ne 0x50 -or $sig[1] -ne 0x45 -or $sig[2] -ne 0 -or $sig[3] -ne 0) { return 0 }
        return $br.ReadUInt16()
    } finally {
        $fs.Close()
    }
}

function Find-SteamRoots {
    $roots = New-Object System.Collections.Generic.List[string]
    foreach ($regPath in @(
        "HKCU:\Software\Valve\Steam",
        "HKLM:\SOFTWARE\WOW6432Node\Valve\Steam",
        "HKLM:\SOFTWARE\Valve\Steam"
    )) {
        try {
            $props = Get-ItemProperty -Path $regPath -ErrorAction Stop
            foreach ($key in @("SteamPath", "InstallPath")) {
                if ($props.$key -and (Test-Path -LiteralPath $props.$key)) {
                    $p = (Resolve-Path -LiteralPath $props.$key).Path
                    if (-not $roots.Contains($p)) { $roots.Add($p) }
                }
            }
        } catch {}
    }
    foreach ($fallback in @(
        "C:\Program Files (x86)\Steam",
        "C:\Program Files\Steam",
        "D:\Steam",
        "D:\SteamLibrary",
        "E:\SteamLibrary"
    )) {
        if ((Test-Path -LiteralPath $fallback) -and (-not $roots.Contains($fallback))) {
            $roots.Add($fallback)
        }
    }
    $libs = New-Object System.Collections.Generic.List[string]
    foreach ($r in $roots) {
        if (-not $libs.Contains($r)) { $libs.Add($r) }
        $vdf = Join-Path $r "steamapps\libraryfolders.vdf"
        if (Test-Path -LiteralPath $vdf) {
            $txt = Get-Content -LiteralPath $vdf -Raw -ErrorAction SilentlyContinue
            foreach ($m in [regex]::Matches($txt, '"path"\s+"([^"]+)"')) {
                $lp = $m.Groups[1].Value -replace '\\\\', '\'
                if ((Test-Path -LiteralPath $lp) -and (-not $libs.Contains($lp))) {
                    $libs.Add($lp)
                }
            }
        }
    }
    return $libs
}

function Find-Cossacks3Dir([string]$ExplicitDir) {
    if ($ExplicitDir) {
        if (Test-Path -LiteralPath $ExplicitDir) { return (Resolve-Path -LiteralPath $ExplicitDir).Path }
        throw "Specified SteamDir does not exist: $ExplicitDir"
    }
    foreach ($lib in (Find-SteamRoots)) {
        $cand = Join-Path $lib "steamapps\common\Cossacks 3"
        if ((Test-Path -LiteralPath (Join-Path $cand "data")) -and
            ((Test-Path -LiteralPath (Join-Path $cand "cossacks.exe")) -or
             (Test-Path -LiteralPath (Join-Path $cand "cossacks.exe.steam_backup")))) {
            return $cand
        }
    }
    throw "Could not find Cossacks 3 Steam installation automatically. Pass -SteamDir ""C:\path\to\Cossacks 3""."
}

# Valve's steam_api64.dll of the Steamworks SDK 1.65 (the build HITMAN 3 and
# the NuGet package below carry); preferred over any other 64-bit version.
$KnownSteamApi64Sha256 = "E6D9BAFB9A41E42FBA7B21553DB49F8719027AF3F0DEB23FF86CFC44D60E776D"

function Test-KnownSteamApi64([string]$FilePath) {
    if ((Test-PeMachine $FilePath) -ne 0x8664) { return $false }
    try {
        return ((Get-FileHash -LiteralPath $FilePath -Algorithm SHA256 -ErrorAction Stop).Hash -eq $KnownSteamApi64Sha256)
    } catch {
        return $false
    }
}

# 64-bit steam_api64.dll in local Steam games: Exact = Valve's known build,
# Any = the first other 64-bit one
function Find-LocalSteamApi64 {
    $any = ""
    foreach ($lib in (Find-SteamRoots)) {
        $common = Join-Path $lib "steamapps\common"
        if (-not (Test-Path -LiteralPath $common)) { continue }
        foreach ($cand in (Get-ChildItem -LiteralPath $common -Filter "steam_api64.dll" -Recurse -Depth 3 -File -ErrorAction SilentlyContinue)) {
            if ((Test-PeMachine $cand.FullName) -ne 0x8664) { continue }
            if (Test-KnownSteamApi64 $cand.FullName) { return @{ Exact = $cand.FullName; Any = $any } }
            if (-not $any) { $any = $cand.FullName }
        }
    }
    return @{ Exact = ""; Any = $any }
}

# Valve's steam_api64.dll (Steamworks SDK 1.65) as repackaged on NuGet by
# Facepunch.Steamworks.Dll 1.65.0; installed only with exactly the known SHA-256.
function Get-SteamApi64FromNuGet([string]$Destination) {
    $url = "https://www.nuget.org/api/v2/package/Facepunch.Steamworks.Dll/1.65.0"
    $tmp = Join-Path ([IO.Path]::GetTempPath()) ("oc3-steamapi-" + [Guid]::NewGuid().ToString("N"))
    try {
        New-Item -ItemType Directory -Force -Path $tmp | Out-Null
        $pkg = Join-Path $tmp "steamworks.nupkg"
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri $url -OutFile $pkg -UseBasicParsing -ErrorAction Stop
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        $zip = [IO.Compression.ZipFile]::OpenRead($pkg)
        try {
            $entry = $zip.Entries | Where-Object { $_.FullName -eq "runtimes/win-x64/native/steam_api64.dll" } | Select-Object -First 1
            if (-not $entry) { return $false }
            $dll = Join-Path $tmp "steam_api64.dll"
            [IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $dll, $true)
        } finally {
            $zip.Dispose()
        }
        if (-not (Test-KnownSteamApi64 $dll)) { return $false }
        Copy-Item -LiteralPath $dll -Destination $Destination -Force
        return $true
    } catch {
        return $false
    } finally {
        Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
    }
}

# OpenCossacks3.exe (the engine reads <exe name>.ini) is installed next to the
# original game, with a desktop shortcut. -Play says what Play in Steam and GOG
# starts: "port" makes cossacks.exe a copy of OpenCossacks3.exe and keeps the
# original as cossacks_original.exe; "original" leaves cossacks.exe the original.
function Get-DesktopShortcut {
    return (Join-Path ([Environment]::GetFolderPath("DesktopDirectory")) "OpenCossacks3.lnk")
}

function Set-PlayDefault([bool]$Port) {
    # v0.5.0 kept the original as cossacks.exe.steam_backup
    if (((Test-PeMachine $OrigExe) -ne 0x014C) -and ((Test-PeMachine $TargetExe) -ne 0x014C) -and
        ((Test-PeMachine $BackupExe) -eq 0x014C)) {
        Copy-Item -LiteralPath $BackupExe -Destination $OrigExe -Force
    }
    if ($Port) {
        # a 32-bit cossacks.exe is the freshest original, also after a Steam update
        if ((Test-PeMachine $TargetExe) -eq 0x014C) {
            Copy-Item -LiteralPath $TargetExe -Destination $OrigExe -Force
        }
        $mainIni = Join-Path $GameDir "cossacks.ini"
        if (-not (Test-Path -LiteralPath $OrigIni) -and (Test-Path -LiteralPath $mainIni)) {
            Copy-Item -LiteralPath $mainIni -Destination $OrigIni
        }
        Copy-Item -LiteralPath $PortExe -Destination $TargetExe -Force
        Write-Host "[OK] Play in Steam and GOG now starts OpenCossacks3; the original is kept as cossacks_original.exe"
    } else {
        if ((Test-PeMachine $TargetExe) -ne 0x014C) {
            if ((Test-PeMachine $OrigExe) -ne 0x014C) {
                throw "The original cossacks.exe is not found. Verify the integrity of the game files in Steam and run this again."
            }
            Copy-Item -LiteralPath $OrigExe -Destination $TargetExe -Force
        }
        Remove-Item -LiteralPath $OrigExe, $OrigIni -Force -ErrorAction SilentlyContinue
        Write-Host "[OK] Play in Steam and GOG starts the original game"
    }
    if (((Test-PeMachine $TargetExe) -eq 0x014C) -or ((Test-PeMachine $OrigExe) -eq 0x014C)) {
        Remove-Item -LiteralPath $BackupExe -Force -ErrorAction SilentlyContinue
    }
}

$PkgRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")).Path
$SrcExe = Join-Path $PkgRoot "cossacks64.exe"
$SrcWin64 = Join-Path $PkgRoot "win64"

$GameDir = Find-Cossacks3Dir $SteamDir
$TargetExe = Join-Path $GameDir "cossacks.exe"
$BackupExe = Join-Path $GameDir "cossacks.exe.steam_backup"
$PortExe = Join-Path $GameDir "OpenCossacks3.exe"
$PortIni = Join-Path $GameDir "OpenCossacks3.ini"
$OrigExe = Join-Path $GameDir "cossacks_original.exe"
$OrigIni = Join-Path $GameDir "cossacks_original.ini"
# remembered like OpenCossacks3Updater.exe does: started from anywhere, it opens this install
$OurKey = "HKCU:\Software\OpenCossacks3"
$OurVersion = "__OC3_VERSION__"
$TargetWin64 = Join-Path $GameDir "win64"

Write-Host "Target Cossacks 3 folder: $GameDir"

if ($Action -eq "status") {
    Write-Host ("  cossacks.exe              : 0x{0:X4}" -f (Test-PeMachine $TargetExe))
    Write-Host ("  OpenCossacks3.exe         : 0x{0:X4}" -f (Test-PeMachine $PortExe))
    Write-Host ("  cossacks_original.exe     : 0x{0:X4}" -f (Test-PeMachine $OrigExe))
    Write-Host ("  desktop shortcut          : {0}" -f (Test-Path -LiteralPath (Get-DesktopShortcut)))
    foreach ($f in @("OpenAL32.dll", "ogg.dll", "vorbis.dll", "vorbisfile.dll", "alsoft.ini", "steam_api64.dll")) {
        $p = Join-Path $TargetWin64 $f
        Write-Host ("  win64\{0,-16} : {1}" -f $f, (Test-Path -LiteralPath $p))
    }
    $targetMods = Join-Path $TargetWin64 "oc3_mods"
    if (Test-Path -LiteralPath $targetMods) {
        $modFiles = @(Get-ChildItem -LiteralPath $targetMods -Recurse -File -ErrorAction SilentlyContinue)
        Write-Host ("  win64\oc3_mods\         : True ({0} file(s))" -f $modFiles.Count)
    } else {
        Write-Host "  win64\oc3_mods\         : False"
    }
    exit 0
}

foreach ($exe in @($PortExe, $TargetExe, $OrigExe)) {
    $running = Get-Process -Name ([IO.Path]::GetFileNameWithoutExtension($exe)) -ErrorAction SilentlyContinue |
        Where-Object { $_.Path -and ($_.Path -ieq $exe) }
    if ($running) {
        throw "Cossacks 3 is currently running from $GameDir. Please close the game first and run this again."
    }
}

if ($Action -eq "restore") {
    Set-PlayDefault $false
    Remove-Item -LiteralPath $PortExe, $PortIni, (Get-DesktopShortcut) -Force -ErrorAction SilentlyContinue
    $known = Get-ItemProperty -LiteralPath $OurKey -Name InstallDir -ErrorAction SilentlyContinue
    if ($known -and ($known.InstallDir -ieq $GameDir)) {
        Remove-ItemProperty -LiteralPath $OurKey -Name InstallDir, Version -ErrorAction SilentlyContinue
    }
    Write-Host "[OK] Removed OpenCossacks3.exe and its desktop shortcut. cossacks.exe is the original game."
    Write-Host "     (You may safely delete the win64\ folder if you no longer need it.)"
    exit 0
}

# Action == install
if ((Test-PeMachine $SrcExe) -ne 0x8664) {
    throw "cossacks64.exe is missing or not a 64-bit AMD64 binary: $SrcExe"
}

New-Item -ItemType Directory -Force -Path $TargetWin64 | Out-Null
foreach ($dll in @("OpenAL32.dll", "ogg.dll", "vorbis.dll", "vorbisfile.dll", "alsoft.ini")) {
    $src = Join-Path $SrcWin64 $dll
    if (-not (Test-Path -LiteralPath $src)) {
        throw "Release package is missing win64\$dll"
    }
    Copy-Item -LiteralPath $src -Destination (Join-Path $TargetWin64 $dll) -Force
    Write-Host "[OK] Installed win64\$dll"
}

$srcMods = Join-Path $SrcWin64 "oc3_mods"
$dstMods = Join-Path $TargetWin64 "oc3_mods"
if (Test-Path -LiteralPath $srcMods) {
    if (Test-Path -LiteralPath $dstMods) {
        $dstItem = Get-Item -LiteralPath $dstMods -Force
        if ($dstItem.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
            throw "Refusing to remove reparse point at $dstMods"
        }
        Remove-Item -LiteralPath $dstMods -Recurse -Force
    }
    New-Item -ItemType Directory -Force -Path $dstMods | Out-Null
    Get-ChildItem -LiteralPath $srcMods -Force | ForEach-Object {
        Copy-Item -LiteralPath $_.FullName -Destination $dstMods -Recurse -Force
    }
    $modFiles = @(Get-ChildItem -LiteralPath $dstMods -Recurse -File -ErrorAction SilentlyContinue)
    Write-Host ("[OK] Installed win64\oc3_mods\ ({0} file(s))" -f $modFiles.Count)
}

$steamApiDst = Join-Path $TargetWin64 "steam_api64.dll"
$steamApi = @{ Exact = ""; Any = "" }
if (Test-KnownSteamApi64 $steamApiDst) {
    Write-Host "[OK] win64\steam_api64.dll is already Valve's Steamworks SDK 1.65 build"
} elseif (($steamApi = Find-LocalSteamApi64).Exact) {
    Copy-Item -LiteralPath $steamApi.Exact -Destination $steamApiDst -Force
    Write-Host "[OK] Staged Valve's steam_api64.dll (Steamworks SDK 1.65) from local Steam library"
} elseif (Get-SteamApi64FromNuGet $steamApiDst) {
    Write-Host "[OK] Downloaded Valve's steam_api64.dll (Steamworks SDK 1.65) from NuGet, SHA-256 verified"
} elseif ((Test-PeMachine $steamApiDst) -eq 0x8664) {
    Write-Host "[OK] Kept the existing 64-bit win64\steam_api64.dll"
} elseif ($steamApi.Any) {
    Copy-Item -LiteralPath $steamApi.Any -Destination $steamApiDst -Force
    Write-Host "[OK] Staged another 64-bit steam_api64.dll from local Steam library"
} else {
    Write-Host "[INFO] No local 64-bit steam_api64.dll found in other Steam games."
    Write-Host "       Singleplayer and local play will run in clean offline mode."
    Write-Host "       For Steam overlay / Workshop / Steam auth, copy Valve's steam_api64.dll into win64\."
}

Copy-Item -LiteralPath $SrcExe -Destination $PortExe -Force
Write-Host "[OK] Installed OpenCossacks3.exe next to the original cossacks.exe"
$mainIni = Join-Path $GameDir "cossacks.ini"
if (-not (Test-Path -LiteralPath $PortIni) -and (Test-Path -LiteralPath $mainIni)) {
    Copy-Item -LiteralPath $mainIni -Destination $PortIni
}
Set-PlayDefault ($Play -eq "port")
if (-not (Test-Path -LiteralPath $OurKey)) { New-Item -Path $OurKey | Out-Null }
Set-ItemProperty -LiteralPath $OurKey -Name InstallDir -Value $GameDir
Set-ItemProperty -LiteralPath $OurKey -Name Version -Value $OurVersion
if ($NoShortcut) {
    Remove-Item -LiteralPath (Get-DesktopShortcut) -Force -ErrorAction SilentlyContinue
} else {
    $shell = New-Object -ComObject WScript.Shell
    $lnk = $shell.CreateShortcut((Get-DesktopShortcut))
    $lnk.TargetPath = $PortExe
    $lnk.WorkingDirectory = $GameDir
    $lnk.IconLocation = "$PortExe,0"
    $lnk.Save()
    Write-Host "[OK] Created the OpenCossacks3 shortcut on the desktop"
}
Write-Host ""
if ($Play -eq "port") {
    Write-Host "Done! Play in Steam and GOG starts OpenCossacks3."
    Write-Host "The original game is cossacks_original.exe in the game folder."
} else {
    if ($NoShortcut) {
        Write-Host "Done! Start OpenCossacks3.exe in the game folder."
    } else {
        Write-Host "Done! Start OpenCossacks3 from the desktop shortcut or OpenCossacks3.exe in the game folder."
    }
    Write-Host "Play in Steam and GOG starts the original game."
}
Write-Host "data/, dlcs/ and mods/ were not modified."
Write-Host "Run RESTORE_STEAM_ORIGINAL.bat at any time to uninstall OpenCossacks3."
"""


def pe_machine(path: Path) -> int:
    data = path.read_bytes()
    if len(data) < 64 or data[:2] != b"MZ":
        return 0
    pe_off = struct.unpack_from("<I", data, 0x3C)[0]
    if pe_off + 6 > len(data) or data[pe_off : pe_off + 4] != b"PE\x00\x00":
        return 0
    return struct.unpack_from("<H", data, pe_off + 4)[0]


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def build_readme_txt(version: str) -> str:
    return f"""OpenCossacks3 Win64 ({version})
========================================================================

Native 64-bit Windows build of the OpenCossacks3 Object Pascal engine.
Requires a legitimate Steam or GOG installation of Cossacks 3.
No game assets, scripts, music, or Valve binaries are included.

Quick Install (Steam or GOG)
----------------------------
1. Close Cossacks 3 if it is running.
2. Extract this ZIP to any temporary folder.
3. Double-click OpenCossacks3Updater.exe. It finds your Steam or GOG copy of
   Cossacks 3 (or lets you choose the folder) and installs OpenCossacks3 as
   OpenCossacks3.exe. Choose what Play in Steam and GOG starts: OpenCossacks3
   (the original game is then kept as cossacks_original.exe) or the original.
   Run it again to update, to change that choice, to start either game or
   to uninstall OpenCossacks3.
4. Start OpenCossacks3 with Play in Steam or GOG (if you chose it), from the
   desktop shortcut (an option in the installer) or OpenCossacks3.exe in the
   game folder.

The installer keeps a copy of itself in the game's win64 directory. When the
game finds a new release, it starts that copy, which downloads the release,
installs it and starts the game again. OpenCossacks3Updater.exe is also
published on its own on the release page: run alone, it downloads this ZIP
from GitHub and installs it.

Install with the batch file (Steam)
-----------------------------------
1. Close Cossacks 3 if it is running.
2. Extract this ZIP to any temporary folder.
3. Double-click INSTALL_TO_STEAM.bat.
   - Installs OpenCossacks3.exe and makes Play in Steam start it: cossacks.exe
     becomes a copy of it, the original is kept as cossacks_original.exe.
     To keep Play on the original game, run from a command prompt:
       INSTALL_TO_STEAM.bat -Play original
     Add -NoShortcut to skip the desktop shortcut.
   - Places 64-bit OpenAL / Ogg / Vorbis DLLs and bundled native script hooks
     (win64\\oc3_mods\\) in a separate win64\\ folder (original 32-bit DLLs,
     editor.exe, modman.exe, data/, dlcs/, and mods/ are not modified).
   - Puts Valve's steam_api64.dll (Steamworks SDK 1.65, checked by SHA-256)
     into win64\\: from another Steam game, else downloaded from NuGet; only
     without both another 64-bit steam_api64.dll from your Steam games.
4. Start OpenCossacks3 with Play in Steam or from the desktop shortcut.

Uninstall
---------
Run OpenCossacks3Updater.exe and click "Uninstall OpenCossacks3", or
double-click RESTORE_STEAM_ORIGINAL.bat. Both put the original cossacks.exe
back and delete OpenCossacks3.exe and its desktop shortcut.

In-Game Controls
----------------
- Open native Settings (the Win64 Port Settings panel docks beside it) or
  press F10 anywhere in-game to toggle Borderless Fullscreen, FPS HUD,
  VSync, FPS limit, fast unit response, and replay auto-snapshots.
- The port UI defaults to English and automatically follows all 11 official
  Cossacks 3 game languages (en, ru, uk, de, fr, pl, es, it, cs, po, tu).
- In replays, use the bottom replay bar to scrub backward and forward
  through RAM snapshots without disk cache writes.

Source Code & Bug Reports
-------------------------
https://github.com/anyalink99/OpenCossacks3
"""


def main() -> int:
    parser = argparse.ArgumentParser(description="Package OpenCossacks3 Win64 release ZIP")
    parser.add_argument("--version", default="v0.1.0", help="Release tag/version (default: v0.1.0)")
    parser.add_argument("--exe", type=Path, default=DEFAULT_EXE, help="Path to compiled cossacks64.exe")
    parser.add_argument("--runtime-dir", type=Path, default=DEFAULT_RUNTIME_DIR, help="Path to 64-bit audio DLLs")
    parser.add_argument("--oc3-mods-dir", type=Path, default=DEFAULT_OC3_MODS_DIR, help="Path to bundled oc3_mods directory")
    parser.add_argument("--out-dir", type=Path, default=DEFAULT_OUT_DIR, help="Output directory for release ZIP")
    parser.add_argument("--installer", type=Path, default=None, help="Path to OpenCossacks3Updater.exe (optional)")
    args = parser.parse_args()

    if not args.exe.is_file() or pe_machine(args.exe) != 0x8664:
        print(f"[ERROR] Valid 64-bit cossacks64.exe not found at {args.exe}", file=sys.stderr)
        return 1

    for dll in OPEN_SOURCE_DLLS:
        p = args.runtime_dir / dll
        if not p.is_file() or pe_machine(p) != 0x8664:
            print(f"[ERROR] Missing or non-64-bit runtime DLL: {p}", file=sys.stderr)
            return 1

    if args.installer is not None and (not args.installer.is_file() or pe_machine(args.installer) != 0x8664):
        print(f"[ERROR] Valid 64-bit installer not found at {args.installer}", file=sys.stderr)
        return 1

    args.out_dir.mkdir(parents=True, exist_ok=True)
    zip_name = f"OpenCossacks3-Win64-{args.version}.zip"
    zip_path = args.out_dir / zip_name

    alsoft_path = args.runtime_dir / "alsoft.ini"
    alsoft_text = alsoft_path.read_text(encoding="utf-8") if alsoft_path.is_file() else ALSOFT_INI_DEFAULT
    license_path = REPO_ROOT / "LICENSE"

    with zipfile.ZipFile(zip_path, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as zf:
        zf.write(args.exe, "cossacks64.exe")
        for dll in OPEN_SOURCE_DLLS:
            zf.write(args.runtime_dir / dll, f"win64/{dll}")
        zf.writestr("win64/alsoft.ini", alsoft_text)
        zf.writestr("win64/install_steam.ps1",
                    INSTALL_PS1_CONTENT.replace("__OC3_VERSION__", args.version.lstrip("vV")))
        if args.oc3_mods_dir.is_dir():
            mod_files: list[tuple[str, Path]] = []
            for dirpath, dirnames, filenames in os.walk(args.oc3_mods_dir, topdown=True, followlinks=False):
                dirnames[:] = [d for d in sorted(dirnames) if d not in SKIP_DIR_NAMES]
                for fname in sorted(filenames):
                    src_file = Path(dirpath) / fname
                    if not src_file.is_file() or src_file.is_symlink():
                        continue
                    rel_posix = src_file.relative_to(args.oc3_mods_dir).as_posix()
                    mod_files.append((f"win64/oc3_mods/{rel_posix}", src_file))
            for arcname, src_file in sorted(mod_files, key=lambda item: item[0]):
                zf.write(src_file, arcname)
        else:
            print(f"[INFO] No bundled oc3_mods/ folder at {args.oc3_mods_dir}; packaging without win64/oc3_mods/.")
        if args.installer is not None:
            zf.write(args.installer, "OpenCossacks3Updater.exe")
            # also under win64/: the in-game updater of older versions copies only
            # cossacks64.exe and win64/, this way the game gets the installer too
            zf.write(args.installer, "win64/OpenCossacks3Updater.exe")
        zf.writestr("INSTALL_TO_STEAM.bat", INSTALL_BAT_CONTENT)
        zf.writestr("RESTORE_STEAM_ORIGINAL.bat", RESTORE_BAT_CONTENT)
        zf.writestr("README.txt", build_readme_txt(args.version))
        if license_path.is_file():
            zf.write(license_path, "LICENSE")

    digest = sha256_file(zip_path)
    sha_path = args.out_dir / f"{zip_name}.sha256"
    sha_path.write_text(f"{digest}  {zip_name}\n", encoding="utf-8")

    print(f"[OK] Packaged {zip_path}")
    print(f"     Size   : {zip_path.stat().st_size:,} bytes")
    print(f"     SHA-256: {digest}")
    with zipfile.ZipFile(zip_path, "r") as zf:
        for info in zf.infolist():
            print(f"     - {info.filename:44s} {info.file_size:>10,} B")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
