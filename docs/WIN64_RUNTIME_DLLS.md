# 64-bit Windows (`x86_64-win64`) Runtime DLLs & Steam Handling

This document catalogs every dynamic library loaded by the Cossacks 3 engine on Windows, explains why retail 32-bit Steam and audio DLLs cannot load into a 64-bit process, and walks through staging native `AMD64 (0x8664)` runtime DLLs and launching `cossacks64.exe` cleanly against an owned game install.

---

## 1. Complete Runtime DLL Inventory

An audit of `src/` (`XSteamApp.pas`, `steamwrap.pas`, `steamwraptypes.pas`, `XDScriptSteamAPP.pas`, `openal.pas`, `oggvorbis.pas`, `OSWSMOpenAL.pas`, `OSWSMFMOD.pas`, `OSWOpenGL.pas`, `XMonitorApi.pas`, `XHardwareUtils.pas`, and vendor units) identifies four categories of DLLs.

### 1.1 Required Third-Party Audio DLLs (Must Be 64-bit `AMD64`)

These four DLLs ship as **32-bit x86** (`0x014C`) binaries in retail Cossacks 3 installs and **must be replaced with native 64-bit (`0x8664`) builds** in the `cossacks64.exe` runtime directory:

| DLL | Loaded By | How It Is Checked / Loaded | Win64 Replacement |
|---|---|---|---|
| `OpenAL32.dll` | `src/framework/OSWSMOpenAL.pas`, `src/vendor/glscene-audio/openal.pas` | `IsOpenALExists` calls `FastFileExists('openal32.dll')`; `TOSWSMOpenAL.DoActivate` calls `InitOpenAL('openal32.dll')` (`LoadLibrary`). Selected ahead of FMOD by `XSound.pas:ValidateSoundInterface`. | OpenAL Soft `bin/Win64/soft_oal.dll` renamed to `OpenAL32.dll` (LGPL-2.0+) |
| `ogg.dll` | `src/framework/OSWSMOpenAL.pas`, `src/vendor/glscene-audio/oggvorbis.pas` | `IsOggVorbisExists` checks `FileExists('ogg.dll') and FileExists('vorbis.dll') and FileExists('vorbisfile.dll')`; `InitOgg('ogg.dll')` (`OggLibRequired = True`). | Xiph `libogg` x64 (`ogg.dll`, BSD-3-Clause) |
| `vorbis.dll` | `src/framework/OSWSMOpenAL.pas`, `src/vendor/glscene-audio/oggvorbis.pas` | Checked by `IsOggVorbisExists`; `InitVorbis('vorbis.dll')` (`VorbisLibRequired = True`). | Xiph `libvorbis` 1.3.7 x64 (`vorbis.dll`, BSD-3-Clause) |
| `vorbisfile.dll` | `src/framework/OSWSMOpenAL.pas`, `src/vendor/glscene-audio/oggvorbis.pas` | Checked by `IsOggVorbisExists`; `InitVorbisFile('vorbisfile.dll')` (`VorbisFileLibRequired = True`). Drives Ogg Vorbis streaming (`ov_open_callbacks`, `ov_read`, etc.). | Xiph `libvorbisfile` 1.3.7 x64 (`vorbisfile.dll`, BSD-3-Clause) |

### 1.2 Steam / Platform Integration DLLs (Handled by `XSteamStub64.pas`)

| DLL | Loaded By | Notes on 64-bit Windows |
|---|---|---|
| `steamwrap.dll` | `src/game/steamwrap.pas` (`InitSteamWrap`), invoked from `src/game/XDScriptSteamAPP.pas` (`DScriptSteamwrapInit` / `DScriptSteamwrapInitSafe`) | Retail installs ship a 32-bit custom C++ wrapper around `steam_api.dll`. Cannot load into `cossacks64.exe`. Legacy `steamwrap.pas` also stores `SteamWrapHandle` in a 32-bit `Cardinal` instead of 64-bit `THandle`. |
| `steam_api.dll` / `steam_api64.dll` | Loaded transitively by `steamwrap.dll` (32-bit) or directly by `src/compat/XSteamStub64.pas` (64-bit) | Retail `steam_api.dll` is 32-bit. If Valve's official 64-bit `steam_api64.dll` is present next to `cossacks64.exe` and Steam is running, `XSteamStub64` can bind it; otherwise it falls back cleanly to offline/DRM-free mode. |
| `steamapp.dll` | `src/game/XSteamApp.pas` (`SteamAppLoad`) | Legacy 32-bit achievement helper (`InitSteam`, `SteamTriggerAchievements`, `SteamClearAchievements`). Cannot load into `cossacks64.exe`; `XSteamStub64` provides `Steam64App*` safe no-op/64-bit equivalents. |

### 1.3 Optional / Legacy / Unused Third-Party DLLs

| DLL | Referenced In | Status on Win64 |
|---|---|---|
| `fmod.dll` | `src/framework/OSWSMFMOD.pas`, `src/vendor/glscene-audio/fmoddyn.pas` | Legacy FMOD 3.75 fallback only selected if `openal32.dll` is absent. FMOD 3.75 has no 64-bit Windows release; **always use OpenAL Soft x64** (`OpenAL32.dll`). |
| `alut.dll` | `src/vendor/glscene-audio/openal.pas` | Disabled (`{ $ DEFINE ALUT}` is commented out); the unit uses its internal `alutInit`/`alutExit` implementation on top of `alc*`. Not needed. |
| `vorbisenc.dll` | `src/vendor/glscene-audio/oggvorbis.pas` | Optional (`VorbisEncLibRequired = False`); only needed for encoding. Can be staged with `--include-optional`. |
| `vcedit.dll` | `src/vendor/glscene-audio/oggvorbis.pas` | Optional (`VCEditLibRequired = False`); not used by the game. |
| `FastMM_FullDebugMode64.dll` | `src/vendor/fastmm4/` | Excluded on `CPUX86_64` (FPC uses its native 64-bit heap manager in `src/engine.dpr`). |

### 1.4 Built-In 64-bit Windows System DLLs (No Staging Needed)

All core Windows graphics, windowing, networking, and OS APIs are provided natively by 64-bit Windows in `C:\Windows\System32` (never copy these from a 32-bit install or `SysWOW64`):

- **OpenGL**: `opengl32.dll`, `glu32.dll` (`src/framework/OSWOpenGL.pas`) — Windows automatically routes calls to the GPU vendor's 64-bit OpenGL ICD (`nvoglv64.dll`, `atio6axx.dll`, `ig*icd64.dll`, etc.).
- **Win32 / System**: `kernel32.dll`, `user32.dll`, `gdi32.dll`, `shell32.dll`, `shcore.dll`, `powrprof.dll`, `ole32.dll`, `winmm.dll`, `ws2_32.dll`, `psapi.dll`, `riched20.dll`, `advapi32.dll`, `avrt.dll`, `msvcrt.dll`.
- **DirectX / DirectShow (header-only/system)**: `d3d9.dll`, `ddraw.dll`, `dsound.dll`, `quartz.dll`, `msdmo.dll`, `ksuser.dll` (built-in 64-bit Windows components if ever referenced).

---

## 2. Why 32-bit Steam (and Audio) DLLs Cannot Load in a 64-bit Process

Windows enforces a strict architecture boundary per process:

1. **PE32 vs PE32+ incompatibility**: A 64-bit Windows executable (`cossacks64.exe`, COFF Machine `0x8664` / `AMD64`, Optional Header `0x020B` / `PE32+`) **cannot** map a 32-bit DLL (COFF Machine `0x014C` / `I386`, Optional Header `0x010B` / `PE32`) into its virtual address space. Every call to `LoadLibrary` on a 32-bit DLL immediately fails with Win32 error **`ERROR_BAD_EXE_FORMAT` (`193` / `0xC1`)**.
2. **Retail game directory hazards**: A stock Steam/GOG Cossacks 3 folder contains 32-bit `steamwrap.dll`, `steam_api.dll`, `steamapp.dll`, `openal32.dll`, `ogg.dll`, `vorbis.dll`, and `vorbisfile.dll` directly next to `cossacks.exe`. Because Windows checks the executable's directory first in the DLL search order, dropping `cossacks64.exe` straight into a retail install causes `LoadLibrary('openal32.dll')`, `LoadLibrary('ogg.dll')`, and `LoadLibrary('steamwrap.dll')` to hit the 32-bit binaries and fail with error `193` (resulting in silent audio and/or Steam init failures).
3. **32-bit handle truncation in legacy `steamwrap.pas`**: `src/game/steamwrap.pas` declares `SteamWrapHandle: Cardinal = 0`. On Win64, `HMODULE`/`THandle` is 64 bits wide (`QWord`); truncating a loaded module address above 4 GiB to 32-bit `Cardinal` corrupts subsequent `GetProcAddress` and `FreeLibrary` calls.

---

## 3. How `src/compat/XSteamStub64.pas` Solves Steam on Win64

`src/compat/XSteamStub64.pas` provides a self-contained 64-bit-safe Steam loader and offline/DRM-free fallback layer:

- **PE Bitness Pre-Check (`ProbeDllArchitecture`, `IsDllNativeArchitecture`)**: Reads the DOS + PE COFF header on disk *before* calling `LoadLibraryA`. If a candidate DLL is 32-bit (`spaX86`), it is skipped cleanly with `ERROR_BAD_EXE_FORMAT (193)` recorded in `Steam64GetStatus` — no OS error popups (`SetErrorMode(SEM_FAILCRITICALERRORS or SEM_NOOPENFILEERRORBOX)`), no crashes.
- **Native 64-bit `THandle` storage**: All handles (`gSteamApi64Handle`, `gSteamWrap64Handle`, `gSteamApp64Handle`) use native 64-bit `THandle`.
- **Automatic Backend Selection (`Steam64Init`)**:
  1. Explicit native 64-bit wrapper path (if passed and verified `AMD64`).
  2. Native `steamwrap64.dll` (if present and `AMD64`).
  3. Valve's native 64-bit `steam_api64.dll` (if present, `AMD64`, and `SteamAPI_Init()` succeeds against a running Steam client).
  4. **Graceful Offline / DRM-Free Fallback (`sbmOfflineFallback`)**: If no 64-bit Steam runtime is loaded (or Steam is offline), `Steam64Init` succeeds in offline mode and returns safe defaults:
     - `AppID = 333420` (Cossacks 3)
     - `IsSubscribed = True`, `UserHasLicenseForApp = k_EUserHasLicenseResultHasLicense`
     - `PersonaName = 'Player'`, `Language = 'english'`, deterministic local `TSteamID` (`AccountID = 1`, `k_EAccountTypeIndividual`, `k_EUniversePublic`)
     - `RestartAppIfNecessary = False`, `IsOverlayEnabled = False`, `GetFriendCount = 0`, `GetNumSubscribedItems = 0`
     - No-op `RunCallbacks`, stats, and achievement hooks (`Stub_*` matching `steamwrap.pas` `cdecl` ABI, plus `Steam64App*` matching `XSteamApp.pas`).

---

## 4. How the 64-bit Open-Source Audio Runtime DLLs Work

`tools/fetch_win64_runtime_dlls.py` stages and cryptographically verifies pure open-source `AMD64 (0x8664)` audio binaries with **zero extra runtime dependencies** (no MSVC redistributable DLLs and no MinGW `libgcc`/`libstdc++` DLLs required):

| Staged File | Upstream Project & Version | License | PE Imports (All Native Win64 System32) |
|---|---|---|---|
| `OpenAL32.dll` | [OpenAL Soft 1.25.2](https://github.com/kcat/openal-soft/releases/tag/1.25.2) (`bin/Win64/soft_oal.dll`) | LGPL-2.0-or-later | `AVRT.dll`, `KERNEL32.dll`, `msvcrt.dll`, `ole32.dll`, `SHELL32.dll`, `USER32.dll`, `WINMM.dll` |
| `ogg.dll` | Xiph `libogg` 1.3.x ([RareWares x64 build](https://www.rarewares.org/ogg-libraries.php)) | BSD-3-Clause | `KERNEL32.dll` |
| `vorbis.dll` | Xiph `libvorbis` 1.3.7 (RareWares x64 build) | BSD-3-Clause | `KERNEL32.dll` |
| `vorbisfile.dll` | Xiph `libvorbisfile` 1.3.7 (RareWares x64 build) | BSD-3-Clause | `KERNEL32.dll` |

Key technical notes:
- **Why `soft_oal.dll` is renamed to `OpenAL32.dll`**: OpenAL Soft's `router/Win64/OpenAL32.dll` is only a dispatcher that delegates to a system-installed `soft_oal.dll`. Copying `bin/Win64/soft_oal.dll` directly as `OpenAL32.dll` is OpenAL Soft's documented standalone drop-in deployment and uses Windows WASAPI natively with full OpenAL 1.1 + EFX support.
- **Why static-CRT `ogg.dll` / `vorbis.dll` / `vorbisfile.dll`**: Unlike MSYS2's `libvorbisfile-3.dll` (whose PE import table hard-codes `libvorbis-0.dll`, `libogg-0.dll`, and MinGW runtime DLLs), the staged x64 builds expose the exact filenames checked by `OSWSMOpenAL.pas` (`ogg.dll`, `vorbis.dll`, `vorbisfile.dll`), statically link their CRT (importing only `KERNEL32.dll`), and export 100% of the `vorbis_*` and `ov_*` symbols bound by `oggvorbis.pas`.
- **Offline / MSYS2 option**: If you prefer locally compiled or MSYS2 UCRT64 DLLs, pass `--from-dir <path>` (with `--allow-custom-hash` for `--check`). The verifier still enforces `AMD64 (0x8664)` headers, resolves all PE imports, and verifies required export symbols.


### 4.1 Mixing rate: sounding like the original

Players reported harsh, whistling highs in the port (for example the European house and artillery depot selection sounds, `data/sounds/interface/bldhou.ogg` and `bldart.ogg`). Findings:

- **The original mixes at 22050 Hz.** The Steam game ships Creative's old `openal32.dll` (FileVersion 0.0, device "Generic Software", OpenAL 1.0 era, DirectSound or waveOut output). Its device attributes, read with `alcGetIntegerv(ALC_ALL_ATTRIBUTES)` from a 32-bit probe: `ALC_FREQUENCY 22050`, `ALC_REFRESH 40`, `ALC_SYNC 0`, 255 mono and 1 stereo sources. The game passes no attributes to `alcCreateContext`. This is the implementation OpenAL Soft was forked from: it resamples with linear interpolation and no filter, so a 44.1 kHz sound is played as every second sample and everything above 11 kHz folds back below it.
- **The sound files carry 11-20 kHz content.** Of the 325 `.ogg` files under `data/sounds`, many are 44.1 kHz stereo (`bldhou.ogg`, `bldart.ogg`: 320 kbit/s) and some 48 kHz (`btnclick.ogg`). In the original those highs were never heard; OpenAL Soft at the device rate (48 kHz) plays them, 3-6 dB more energy above 11 kHz on those two sounds.
- **OpenAL Soft's own resampling is not the problem.** Rendered offline through the port's OpenAL Soft (wave-writer backend), the 44.1 to 48 kHz conversion matches the source spectrum.
- **What the port does.** It always writes `frequency = 22050`, `resampler = linear` and `drivers = dsound,` with `period_size = 512`, `periods = 4` (no setting). That mixes the way the original does, sample for sample, including what folds down from above 11 kHz, and outputs through DirectSound like the original, so Windows converts 22050 Hz to the device rate.
- **Why DirectSound.** Through WASAPI, OpenAL Soft converts 22050 Hz to the device rate itself (*Created converter ... dst: 48000hz, src: 22050hz*), and its converter rolls off from 8.5 kHz: -12 dB at 10 kHz, -29 dB at 11 kHz. Players heard that as cut highs. Windows' converter is flat to 11 kHz and cuts at about 11.3 kHz, as in the original. Through DirectSound the port's output matches the original's within 0.1 dB in every band; 3 x 235 frames stuttered there; 4 x 256 played cleanly here also with all CPU cores busy, but in a player's game it dropped out for 5-10 ms a few times a second (heard as wooden knocks, found by comparing a recording of the player's game with the original). 4 x 512 is used: a sound starts about 120 ms after `alSourcePlay`, as with the original's DLL (measured from the loopback recording's capture time). WinMM would not open 22050 Hz. If DirectSound fails, OpenAL Soft falls back to WASAPI. `resampler = bsinc24` was tried as well: it also rolls off 9-11 kHz and was duller still.
- **Which `alsoft.ini` counts.** OpenAL Soft reads `%AppData%\alsoft.ini`, then `alsoft.ini` next to the executable, then `ALSOFT_CONF`, each overriding the one before. `OSWSMOpenAL.pas` points `ALSOFT_CONF` at `win64\alsoft.ini`, so an `alsoft.ini` in the game root never won. The game now writes `win64\alsoft.ini` from the port settings before OpenAL loads, at every start, so the settings hold after an install puts its own copy there. All executables in one game folder share that file.

To compare with the original: play the same sound through the original `openal32.dll` (32-bit process) and through `win64\OpenAL32.dll` with the port's config (`ALSOFT_CONF`), default device and no context attributes as the game does, record each with WASAPI loopback, and compare the spectra in bands around 8-12 kHz and the waveforms (cross-correlation). Without playing anything: decode with `ffmpeg`, play the PCM through `win64\OpenAL32.dll` with `drivers = wave` (`[wave] file = out.wav`), and compare `showspectrumpic` images; this skips the conversion to the device rate. Load `alcOpenDevice` and `alcCreateContext` with pointer return types in a 64-bit harness.

---

## 5. Step-by-Step: Staging DLLs & Running `cossacks64.exe` Against an Owned Install

> **Important**: Never overwrite your original Steam/GOG Cossacks 3 directory in place. Always use an **isolated launch folder** (e.g. `.local/run_win64/`) linked to your owned game's read-only asset folders via NTFS junctions.

### Step 1 — Preview the Runtime DLL Manifest (Dry Run)

```powershell
python tools/fetch_win64_runtime_dlls.py --dry-run
```

### Step 2 — Download, SHA-256 Verify, and Stage the 64-bit DLLs

```powershell
python tools/fetch_win64_runtime_dlls.py --out-dir .local/runtime_win64
```

### Step 3 — Verify PE Headers (`AMD64 / 0x8664`), Imports, and Exports

```powershell
python tools/fetch_win64_runtime_dlls.py --check --out-dir .local/runtime_win64
```

Expected output:

```text
=== Win64 Runtime DLLs (CHECK): OK ===
Directory: <repo-root>\.local\runtime_win64
  [OK  ] OpenAL32.dll     arch=0x8664  exports=176 imports=[AVRT.dll, KERNEL32.dll, msvcrt.dll, ole32.dll, SHELL32.dll, USER32.dll, WINMM.dll]
  [OK  ] ogg.dll          arch=0x8664  exports= 66 imports=[KERNEL32.dll]
  [OK  ] vorbis.dll       arch=0x8664  exports= 46 imports=[KERNEL32.dll]
  [OK  ] vorbisfile.dll   arch=0x8664  exports= 35 imports=[KERNEL32.dll]
```

You can also inspect your compiled `cossacks64.exe` (or any DLL) directly:

```powershell
python tools/fetch_win64_runtime_dlls.py --inspect-pe .local/build_win64/exe/cossacks64.exe --out-dir .local/runtime_win64
```

### Step 4 — Assemble an Isolated Win64 Launch Directory

Assuming your legally owned Cossacks 3 installation lives at `$GameDir` (for example `C:\Program Files (x86)\Steam\steamapps\common\Cossacks 3`):

```powershell
$GameDir = "C:\Program Files (x86)\Steam\steamapps\common\Cossacks 3"
$RunDir  = ".\.local\run_win64"

New-Item -ItemType Directory -Force -Path $RunDir | Out-Null

# 1. Copy the compiled 64-bit executable and verified 64-bit audio DLLs
Copy-Item ".\.local\build_win64\exe\cossacks64.exe" "$RunDir\cossacks64.exe" -Force
Copy-Item ".\.local\runtime_win64\*.dll"            "$RunDir\"               -Force

# 2. Link read-only game asset folders and package files (do NOT copy 32-bit DLLs!)
foreach ($dir in @("data", "mods")) {
    $src = Join-Path $GameDir $dir
    $dst = Join-Path $RunDir  $dir
    if ((Test-Path $src) -and -not (Test-Path $dst)) {
        cmd /c mklink /J "`"$dst`"" "`"$src`"" | Out-Null
    }
}
Get-ChildItem -Path $GameDir -Filter "*.pak" | ForEach-Object {
    $dst = Join-Path $RunDir $_.Name
    if (-not (Test-Path $dst)) {
        New-Item -ItemType HardLink -Path $dst -Target $_.FullName | Out-Null
    }
}

# 3. Verify NO 32-bit DLLs sneaked into $RunDir
python tools/fetch_win64_runtime_dlls.py --check --out-dir $RunDir
```

> **Optional Steamworks integration**: If you want live Steam client integration instead of offline fallback, place Valve's official 64-bit `steam_api64.dll` and a `steam_appid.txt` file containing `333420` into `$RunDir` while Steam is running. Never copy 32-bit `steamwrap.dll`, `steam_api.dll`, or `steamapp.dll` into `$RunDir`.

### Step 5 — Launch `cossacks64.exe`

```powershell
Push-Location .local\run_win64
.\cossacks64.exe
Pop-Location
```

---

## 6. Troubleshooting

| Symptom | Likely Cause | Fix |
|---|---|---|
| `ERROR_BAD_EXE_FORMAT` (`193` / `0xC1`) on startup or DLL load | A 32-bit (`0x014C`) DLL from the retail install is sitting in the launch folder. | Run `python tools/fetch_win64_runtime_dlls.py --check --out-dir <run_dir>` — it explicitly lists every non-AMD64 DLL in the folder. Remove the 32-bit DLLs. |
| Game runs with no sound at all | `OpenAL32.dll` missing or wrong architecture (`IsOpenALExists` returned `False` or `InitOpenAL` failed). | Re-run `fetch_win64_runtime_dlls.py` and confirm `OpenAL32.dll` is in the same directory as `cossacks64.exe`. Set `ALSOFT_LOGLEVEL=3` in the environment to inspect OpenAL Soft diagnostics. |
| Sound effects play (`.wav`), but music / `.ogg` files are silent | One of `ogg.dll`, `vorbis.dll`, or `vorbisfile.dll` is missing, causing `IsOggVorbisExists` in `OSWSMOpenAL.pas` to return `False`. | Ensure all three `ogg.dll`, `vorbis.dll`, and `vorbisfile.dll` (x64) are staged next to `cossacks64.exe`. |
| Steam scripts fail or report offline | Running without `steam_api64.dll` / Steam client (expected in DRM-free/offline mode). | Verify `XSteamStub64` is active (`sbmOfflineFallback` returns safe defaults for AppID `333420` without crashing). |
| OpenGL window fails to initialize | Outdated GPU driver or software-only remote session. | Update the 64-bit GPU driver; confirm `C:\Windows\System32\opengl32.dll` is not shadowed by a stale DLL in the launch folder. |
