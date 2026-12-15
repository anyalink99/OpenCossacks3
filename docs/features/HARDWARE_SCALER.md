# Universal Hardware Auto-Tuner & Dynamic Runtime FPS Scaler (`XHardwareScaler`)

**Module:** [`src/engine_ext/XHardwareScaler.pas`](../../src/engine_ext/XHardwareScaler.pas)  
**Target Toolchains:** Free Pascal 3.2.2 (`x86_64-win64`, `-Mdelphi`) **and** Borland Delphi 7.1 (`DCC32.EXE`, `i386-win32`) — compiles with **0 errors and 0 warnings** on both.  
**Runtime Dependencies:** Zero hard DLL imports for modern Windows APIs or OpenGL/VCL/LCL units (`GlobalMemoryStatusEx`, `GetLogicalProcessorInformation`, `EnumDisplayDevicesA`, `EnumDisplaySettingsA`, `wglGetCurrentContext`, and `glGetString` are all dynamically resolved at runtime).

---

## 1. Motivation

Cossacks 3 must run smoothly on **every class of Windows hardware** — from 10-year-old dual-core laptops with Intel HD integrated graphics up to 4K 240 Hz RTX 5090 / RX 7900 XTX rigs — even during 15,000-unit late-game battles with dense musket smoke, artillery salvos, grass, and shadow maps.

`XHardwareScaler.pas` solves this in two complementary layers:

1. **Startup Auto-Tuning (`ProbeHostHardware` + `ClassifyHardware` + `GetTierPreset`)**: detects CPU core topology, physical RAM, display refresh rate, and OpenGL/DXGI-free GPU adapter identity, classifies the host into 5 calibrated quality tiers (`htPotato` through `htUltra`), and generates balanced presets covering graphics, audio polyphony (`XAudioModern`), asset cache memory (`XAssetCache`), and multithreaded pathfinding (`XPathfindMT`).
2. **Real-Time Dynamic Performance Governor (`TDynamicPerformanceGovernor`)**: monitors rolling frame-time EMA and 1% low stutter spikes with **zero heap allocations** on the per-frame hot path, smoothly stepping quality knobs down during massive battles and restoring full preset quality once load subsides — protected by asymmetric hysteresis, deadbands, and cooldowns so quality **never flickers**.

---

## 2. Subsystems & API Reference

### 2.1 Hardware Probing & Classification

```pascal
function ProbeHostHardware(const ExplicitGLVendor: string = '';
  const ExplicitGLRenderer: string = '';
  const ExplicitGLVersion: string = ''): THardwareProfile;

function ClassifyHardware(const Profile: THardwareProfile): THardwareClassification; overload;
function ClassifyHardware(const GLVendor, GLRenderer: string;
  LogicalCores: Integer; TotalRamMB: Int64): THardwareClassification; overload;
```

#### What `ProbeHostHardware` Collects
| Signal | Dynamic Win32/Win64 Probe | Safe Fallback |
|---|---|---|
| **CPU Cores** | `GetSystemInfo` (logical) + `kernel32.dll!GetLogicalProcessorInformation` (physical, ABI-verified `32 B` Win64 / `24 B` Win32) | `PhysicalCores := LogicalCores` |
| **System RAM** | `kernel32.dll!GlobalMemoryStatusEx` (`64 B` `MEMORYSTATUSEX`, >4 GiB accurate on Win32 & Win64) | `GlobalMemoryStatus` |
| **Display Mode** | `user32.dll!EnumDisplaySettingsA` (desktop width, height, refresh Hz) | `1920x1080 @ 60 Hz` |
| **GPU Identity** | Explicit override → active `opengl32.dll!wglGetCurrentContext` + `glGetString(GL_VENDOR/GL_RENDERER/GL_VERSION)` | Primary non-mirroring `user32.dll!EnumDisplayDevicesA` adapter string |

#### GPU Family Recognition & 5-Tier Mapping
| Tier | Enum | Representative GPUs & Renderers |
|---|---|---|
| **Potato** | `htPotato` | `Microsoft GDI Generic`, `llvmpipe`, `SwiftShader`, `softpipe`, `VMware/VirtualBox`, Intel HD 2000–530, Intel UHD 600/605, NVIDIA GT 210–730 / MX110, AMD Radeon HD / R2–R5 / Vega 3, or severely CPU/RAM-constrained 2-core ≤4 GiB laptops |
| **Low** | `htLow` | Intel UHD 610–770, Intel HD 620–630, Intel Iris Plus / Iris Xe, AMD Radeon Vega 6–11 / Ryzen iGPU / Radeon 680M / RX 460–560, NVIDIA GT 1030 / MX150–MX570 / GTX 660–960 |
| **Medium** | `htMedium` | NVIDIA GTX 1050–1070 / GTX 1650–1660 Super / RTX 2050 / RTX 3050, AMD RX 470–590 / RX 5500 / RX 6400–6500 / Radeon 780M–890M, Intel Arc A380–A580, Apple M1–M4 base |
| **High** | `htHigh` | NVIDIA RTX 2060–2080 Ti / RTX 3060–3070 Ti / RTX 4060–4070 / RTX 5060 / GTX 1080 Ti, AMD RX 5600–5700 XT / RX 6600–6800 / RX 7600–7800 XT / RX Vega 56–64, Intel Arc A750–A770 / B580 |
| **Ultra** | `htUltra` | NVIDIA RTX 3080–3090 Ti / RTX 4070 Ti–4090 / RTX 5070–5090 / TITAN RTX, AMD RX 6800 XT–6950 XT / RX 7900 GRE/XT/XTX / RX 9070 XT, Apple M3/M4 Max & Ultra |

#### System-Level Safety Clamps
- **Software renderers are immutable**: `GDI Generic`, `llvmpipe`, `SwiftShader`, and virtual adapters always remain `htPotato` even on 64-core / 128 GiB servers.
- **CPU & RAM ceilings**: a fast GPU paired with limited CPU threads or RAM is automatically clamped down (with `WasSystemClamped = True` and an explanatory `ClampReason`, e.g. `RAM < 6 GiB; 2-core + <=4 GiB RAM`), preventing memory starvation or simulation stalls.

---

### 2.2 5-Tier Calibrated Quality Preset Engine

```pascal
function GetTierPreset(Tier: THardwareTier;
  Is64Bit: Boolean = HW_SCALER_IS_64BIT;
  TotalRamMB: Int64 = 0;
  LogicalCores: Integer = 0;
  DisplayRefreshHz: Integer = 60): TQualityPreset;
```

| Setting | `htPotato` | `htLow` | `htMedium` | `htHigh` | `htUltra` |
|---|---:|---:|---:|---:|---:|
| **ShadowQuality** | `sqOff` (0 px) | `sqLow` (1024 px) | `sqMedium` (2048 px) | `sqHigh` (2048 PCF) | `sqUltra` (4096 px) |
| **TextureQuality / MipBias** | `tqLow` (+2) | `tqMedium` (+1) | `tqHigh` (0) | `tqHigh` (0) | `tqUltra` (0) |
| **MSAA / Anisotropy** | `0x` / `1x` | `0x` / `2x` | `2x` / `4x` | `4x` / `8x` | `8x` / `16x` |
| **RenderScale** | `0.75` | `1.00` | `1.00` | `1.00` | `1.00` |
| **ParticleDensity** | `0.25` | `0.55` | `0.80` | `1.00` | `1.00` |
| **GrassDistance / Density** | `0.20` / `0.20` | `0.50` / `0.50` | `0.75` / `0.80` | `1.00` / `1.00` | `1.00` / `1.00` |
| **UnitLodBias** | `+1.50` (aggressive) | `+0.75` (medium) | `+0.25` | `0.00` | `-0.25` (sharpest) |
| **ViewDistanceScale** | `0.70` | `0.85` | `1.00` | `1.15` | `1.35` (max) |
| **MaxAudioVoices (`XAudioModern`)** | `64` | `96` | `128` | `192` | `256` |
| **AssetCacheBudgetMB (Win64)** | `128 MiB` | `256 MiB` | `512 MiB` | `1024 MiB` (1 GiB) | `4096 MiB` (4 GiB) |
| **AssetCacheBudgetMB (Win32)** | `64–128 MiB` | `128–256 MiB` | `≤256 MiB` | `≤256 MiB` | `≤256 MiB` |
| **PathfindWorkerCount** | `1–2` | `1–2` | `1–4` | `1–6` | `1–8` (≤ `Cores - 1`) |
| **RecommendedFrameCapFPS** | `60` | `60` | `0` (uncapped) | `0` (uncapped) | `0` (uncapped) |

*Note:* On Win32 builds, `AssetCacheBudgetMB` is strictly capped at `256 MiB` to stay well inside the 2 GiB virtual address space, and on all builds it never exceeds 25% of reported physical RAM.

For dynamic FBO scaling, `ComputeScaledRenderResolution(W, H, RenderScale, out ScaledW, out ScaledH)` guarantees even pixel dimensions (minimum `320x200`) for artifact-free OpenGL FBO blits.

---

### 2.3 Dynamic Real-Time Performance Governor (`TDynamicPerformanceGovernor`)

```pascal
Gov := TDynamicPerformanceGovernor.Create(Preset, Config, Profile.DisplayRefreshHz);
// Per-frame hot path (zero heap allocations):
if Gov.RecordFrame(FrameTimeMs) then
  ApplyEngineQualityKnobs(Gov.CurrentKnobs);
```

#### Ordered 5-Stage Degradation Ladder (`ActiveLevel = 0..15`)
During massive battles (e.g. 15,000 units), the governor sheds GPU/CPU load in least-visually-disruptive order, automatically skipping redundant no-op levels (for example, shadow stages on `htPotato` where shadows are already off):

1. **Levels 1–3 — `ParticleDensity`**: ramps smoothly down from preset to `0.15` (reduces heavy musket/cannon smoke overdraw first).
2. **Levels 4–6 — `GrassDistance` & `GrassDensity`**: ramps smoothly down from preset to `0.10`.
3. **Levels 7–9 — `ShadowQuality` & `ShadowMapSize`** *(if `AllowShadowDowngrade = True`)*: steps cleanly from preset down to `sqOff`.
4. **Levels 10–12 — `UnitLodBias`**: ramps up toward `+2.50` so distant soldier formations switch to lower-poly LOD meshes earlier.
5. **Levels 13–15 — `RenderScale`** *(if `AllowRenderScaleDowngrade = True`)*: ramps smoothly down to `MinRenderScale` (default `0.65`, clamped `[0.50, 1.00]`).

Continuous knobs (`ParticleDensity`, `GrassDistance`, `UnitLodBias`, `RenderScale`) exponentially approach `TargetKnobs` at `KnobSmoothRate` (`6.0/s`), while discrete `ShadowQuality` transitions occur only at hysteresis-gated level changes.

#### Anti-Flicker Hysteresis & Cooldown Architecture
- **Asymmetric Deadband**:
  - **Downgrade trigger**: `EmaFrameMs > BudgetMs * 1.12` (below ~89% of target FPS) **or** recurring 1% low stutter (`OnePercentLowMs > BudgetMs * 1.55` with `≥ 3` spike frames in the 128-frame rolling window).
  - **Upgrade (recovery) trigger**: `EmaFrameMs < BudgetMs * 0.85` **and** `OnePercentLowMs < BudgetMs * 1.15`.
  - **Deadband (`0.85× .. 1.12×` budget)**: both pressure and recovery accumulators smoothly decay; **zero** level changes occur on borderline frames.
- **Sustain & Cooldown Timers**:
  - Brief 1–2 frame loading/autosave hitches are completely ignored (`DowngradeSustainSec = 0.75s` and `< 3` spikes in window).
  - Catastrophic frame drops (`> 2.2×` budget) can step 2 levels per downgrade cycle for faster recovery without bypassing cooldowns.
  - After any downgrade, `PostDowngradeHoldSec` (`3.0s`) plus `UpgradeSustainSec` (`2.5s`) and `UpgradeCooldownSec` (`2.0s`) prevent rapid ping-ponging while smoothly restoring 100% of `BasePreset` quality once the battle ends.

---

## 3. `[HardwareScaler]` INI Configuration

Stored in `cossacks.ini` (all floating-point values are serialized and parsed locale-invariantly, accepting `.` or `,`):

```ini
[HardwareScaler]
Enabled=1
AutoDetectTier=1
ForcedTier=Medium
DynamicScalingEnabled=1
TargetFPS=60
MinRenderScale=0.650
MaxRenderScale=1.000
EmaAlpha=0.120
DowngradeThresholdRatio=1.120
UpgradeThresholdRatio=0.850
OnePercentSpikeDownRatio=1.550
OnePercentSpikeUpRatio=1.150
DowngradeSustainSec=0.750
UpgradeSustainSec=2.500
DowngradeCooldownSec=0.600
UpgradeCooldownSec=2.000
PostDowngradeHoldSec=3.000
KnobSmoothRate=6.000
AllowShadowDowngrade=1
AllowRenderScaleDowngrade=1
```

Set `TargetFPS=0` to track the host display's native refresh rate (`60..240 Hz`), or set an explicit target such as `TargetFPS=60` or `TargetFPS=144`.

---

## 4. Engine Integration Pattern

```pascal
var
  Profile: THardwareProfile;
  Cls: THardwareClassification;
  Cfg: THardwareScalerConfig;
  Preset: TQualityPreset;
  Tier: THardwareTier;
  Gov: TDynamicPerformanceGovernor;
  ScaledW, ScaledH: Integer;
begin
  Cfg := LoadHardwareScalerConfig('cossacks.ini');
  Profile := ProbeHostHardware; // Call after OpenGL context init (or earlier via adapter fallback)
  Cls := ClassifyHardware(Profile);

  if Cfg.AutoDetectTier then
    Tier := Cls.Tier
  else
    Tier := Cfg.ForcedTier;

  Preset := GetTierPreset(Tier, Profile.Is64BitProcess,
    Profile.TotalRamMB, Profile.LogicalCores, Profile.DisplayRefreshHz);

  // Feed startup subsystems:
  //   XAssetCache:  Preset.AssetCacheBudgetMB
  //   XAudioModern: Preset.MaxAudioVoices
  //   XPathfindMT:  Preset.PathfindWorkerCount
  //   Renderer:     Preset.ShadowQuality, Preset.MsaaSamples, Preset.AnisoLevel

  Gov := GetGlobalHardwareGovernor;
  Gov.Configure(Preset, Cfg, Profile.DisplayRefreshHz);

  // Inside main render loop:
  Gov.RecordFrame(LastFrameMs);
  ComputeScaledRenderResolution(ViewportW, ViewportH,
    Gov.CurrentKnobs.RenderScale, ScaledW, ScaledH);
end;
```

---

## 5. Verification & Self-Test (`RunHardwareScalerSelfTest`)

`RunHardwareScalerSelfTest(out Report: string): Boolean` executes **40 deterministic & live checks**:
1. Windows struct ABI verification (`MEMORYSTATUSEX = 64 B`, `SYSTEM_LOGICAL_PROCESSOR_INFORMATION = 32 B` Win64 / `24 B` Win32).
2. GPU classification across **21 real-world GPUs** (Microsoft GDI Generic, Mesa `llvmpipe`, Intel HD 4000/520, UHD 630, Iris Xe, AMD Vega 8, GT 710, GT 1030, GTX 1050 Ti, GTX 1060, GTX 1660 SUPER, RX 570, RTX 2060, RTX 3060, RTX 3070, RX 6600 XT, RTX 3080, RTX 4090, RTX 5090, RX 7900 XTX).
3. CPU/RAM constraint clamping and software-renderer immutability.
4. 5-tier preset calibration invariants, Win32 vs Win64 asset cache safety, and even-aligned scaled resolution math.
5. Live Windows host probe (`ProbeHostHardware` + `FormatHardwareProfileSummary`).
6. `[HardwareScaler]` INI round-trip and out-of-range sanitization.
7. `TDynamicPerformanceGovernor` lifecycle: steady 60 FPS, 2-frame loading hitch anti-flicker across the full 128-frame ring, 15,000-unit battle degradation ordering (`ParticleDensity → GrassDistance → ShadowQuality → UnitLodBias → RenderScale`), `0.65` render-scale floor clamp, borderline deadband zero-oscillation verification, full recovery to Level 0, recurring 1% low stutter spike detection, and 144 FPS target enforcement.

Verified on both **FPC 3.2.2 (`x86_64-win64`)** and **Borland Delphi 7.1 (`DCC32.EXE`, `i386-win32`)**: **0 errors, 0 warnings, 40/40 self-tests PASS**.
