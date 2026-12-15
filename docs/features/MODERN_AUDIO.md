# Modern OpenAL Soft Audio Manager & Mixer (`XAudioModern`)

`src/engine_ext/XAudioModern.pas` implements a standalone, modern audio voice manager, per-category smooth mixer, and dynamic OpenAL Soft extension prober for Cossacks 3 (Act 2). It has **zero hard DLL imports** (never statically links `openal32.dll`) and zero VCL/LCL/OpenGL dependencies, compiling with **0 errors and 0 warnings** under both **Free Pascal 3.2.2 (`x86_64-win64`, `-Mdelphi`)** and **Borland Delphi 7.1 (`DCC32.EXE`)**.

---

## Vanilla Audio Limitations Addressed

Inspection of the recovered Act 1 audio pipeline (`src/framework/OSWSound.pas`, `src/framework/OSWSMOpenAL.pas`, `src/game/XSound.pas`, `src/game/XSoundLibrary.pas`) highlights four key bottlenecks during large-scale battles:

1. **32-Voice Polyphony Cap:**
   - `TOSWSoundManager.Create` (`OSWSound.pas:1036`) initializes `FMaxChannels := 8`.
   - `TOSWSMOpenAL.Create` (`OSWSMOpenAL.pas:240`) and `TXSoundManager.Create` (`XSound.pas:1586`) cap OpenAL at `MaxChannels = 32`.
   - Large Cossacks 3 engagements with hundreds of musketeers, cannons, cavalry charges, ambient loops, music, and UI clicks easily saturate 32 sources.
2. **Naive Voice Stealing & Culling:**
   - In `TOSWSoundManager.DoUpdateWaitSource` (`OSWSound.pas:1760-1778`), stealing only runs when `FPriority <> 0` and evicts the **first** active emitter with lower priority instead of the lowest-priority / quietest / farthest voice. Equal-priority voices never steal, so nearby musket volleys can be dropped while distant sounds hold OpenAL sources.
   - `TOSWBSoundEmitter.IsInSphere` (`OSWSound.pas:2149-2163`) performs only a binary radius test without an audible gain threshold.
3. **Click-Prone Mixer & Missing Alt-Tab Focus Handling:**
   - Vanilla exposes `FMasterVolume` (`alListenerf(AL_GAIN, FMasterVolume)`) and five groups in `TOSWSoundVolumeGroup = (svgSFX, svgAmbient, svgMusic, svgInterface, svgVoice)` (`OSWSound.pas:13`), but applies volume changes instantaneously with no smooth ramp, no Alt-Tab background mute/ducking, and no dialogue ducking on Music/Ambience.
4. **Legacy OpenAL 1.0 Activation:**
   - `TOSWSMOpenAL.DoActivate` (`OSWSMOpenAL.pas:253-284`) initializes via `alutInit` and only probes `AL_EXT_vorbis` and `EAX2.0`. It never requests expanded source counts (`ALC_MONO_SOURCES` / `ALC_STEREO_SOURCES`) or probes modern OpenAL Soft extensions such as `ALC_SOFT_HRTF` and `ALC_SOFT_reopen_device`.

---

## Key Capabilities

### 1. Expanded Polyphony Budget (`128..256` Voices) & Priority Voice Stealing

`TModernAudioManager` expands the managed voice pool from vanilla's 32 channels to **`128..256` voices** (default `192`, configurable via `[ModernAudio] MaxVoices`), using generation-tagged `TAudioVoiceHandle` IDs (`(Generation shl 16) or (SlotIndex + 1)`) so evicted slots can never be accidentally mutated by stale handles.

Voice priority strictly enforces **`UI > Music > Voice > Hero > Combat > Background > Ambient`**:

| Priority Enum | Ordinal | Typical Cossacks 3 Usage |
| --- | --- | --- |
| `avpAmbient` | `0` | Wind, birds, distant crowd loops |
| `avpBackground` | `1` | Distant footsteps, environmental props |
| `avpCombat` | `2` | Musket volleys, cannons, melee clashes |
| `avpHero` | `3` | Officer/drummer/formation/hero callouts & focal combat |
| `avpVoice` | `4` | Narrator, mission briefings, dialogue |
| `avpMusic` | `5` | Background soundtrack stems |
| `avpUI` | `6` | Button clicks, unit selection/order acknowledgements, alerts |

When all `MaxVoices` slots are occupied, `FindStealVictim` selects the optimal victim deterministically:
1. Voices with strictly higher priority (`Cand.Priority > Req.Priority`) are **never** stolen.
2. Lower-priority voices are always eligible; equal-priority voices are eligible only when `AllowSamePriorityStealing=1` and the victim is fading out, has lower `SubPriority` (mapped from vanilla `TOSWBaseSoundSource.FPriority`), or has strictly lower attenuated audibility (`BaseVolume * DistanceAttenuation * FadeGain`).
3. Among eligible victims, eviction prefers: **lowest `Priority` -> fading-out voices -> lowest `SubPriority` -> quietest attenuated gain (farthest from listener) -> oldest start time**.

### 2. Distance Attenuation Models & Audibility Culling

`ComputeDistanceAttenuation` supports four selectable distance models (`TAudioDistanceModel`):
- `admInverseDistanceClamped` (`Inverse`, default — OpenAL standard `RefDist / (RefDist + Rolloff * (Clamp(d) - RefDist))`)
- `admLinearDistanceClamped` (`Linear` — `1 - Rolloff * (Clamp(d) - RefDist) / (MaxDist - RefDist)`)
- `admExponentDistanceClamped` (`Exponent` — `(Clamp(d) / RefDist)^(-Rolloff)`)
- `admVanillaSphere` (`VanillaSphere` — matches `TOSWBSoundEmitter.UpdateVolume` quadratic sphere falloff `(Span^2 - (d - RefDist)^2) / Span^2`)

3D distance respects `HeightFactor` on the vertical axis (matching `TOSWSoundManager.FHeightFactor`). Both at allocation time (`AllocateVoice`) and continuously during `Update(DeltaSeconds)`, 3D voices beyond `MaxDistance` (when `CullBeyondMaxDistance=1`) or whose attenuated gain drops below `CullGainThreshold` (default `0.005`) are culled immediately without consuming or stealing active slots. 2D voices (`Is2D=True`, default for `acUI`, `acMusic`, `acVoice`) bypass distance culling.

### 3. Per-Category Smooth Mixer, Alt-Tab Focus Ramp & Auto-Ducking

`TAudioCategory` aligns 1-to-1 with vanilla `TOSWSoundVolumeGroup`:

| `TAudioCategory` | Ordinal | Vanilla `TOSWSoundVolumeGroup` |
| --- | --- | --- |
| `acEffects` | `0` | `svgSFX` |
| `acAmbience` | `1` | `svgAmbient` |
| `acMusic` | `2` | `svgMusic` |
| `acUI` | `3` | `svgInterface` |
| `acVoice` | `4` | `svgVoice` |

Combined with the `Master` bus, effective gain is computed as:

```text
EffectiveMasterGain      = MasterCurrent * MasterMuteGain * FocusGain
EffectiveCategoryGain[c] = EffectiveMasterGain * CatCurrent[c] * CatMuteGain[c] * CatDuckGain[c]
VoiceEffectiveGain       = BaseVolume * VoiceFadeGain * DistanceAttenuation * EffectiveCategoryGain[c]
```

- **Click-Free Ramping:** Volume changes and mute toggles ramp linearly over `MixerFadeSec` (default `0.08s`), reaching exact target endpoints with zero zipper noise or asymptotic tails.
- **Alt-Tab Focus Mute/Duck Ramp:** Calling `SetWindowFocused(False)` when `MuteWhenUnfocused=1` smoothly ramps `FocusGain` from `1.0` to `UnfocusedVolumeScale` (`0.0` for full mute, or e.g. `0.15`–`0.25` for background ducking) over `FocusFadeOutSec` (`0.25s`), and smoothly ramps back to `1.0` over `FocusFadeInSec` (`0.20s`) when focus returns.
- **Automatic Voice Ducking:** When `AutoDuckOnVoice=1` and any non-fading-out `acVoice` voice is active, `acMusic` and `acAmbience` smoothly duck toward `VoiceDuckScale` (`0.45`) over `DuckAttackSec` (`0.12s`) and recover over `DuckReleaseSec` (`0.35s`) when speech ends. `acUI`, `acEffects`, and `acVoice` remain unducked.

### 4. Dynamic OpenAL Soft Extension Probing (Zero Hard DLL Imports)

All OpenAL Soft interactions resolve symbols dynamically at runtime via `GetModuleHandleA` / `LoadLibraryA` / `GetProcAddress` (and `alcGetProcAddress`), keeping `openal32.dll` completely absent from the executable's PE import table:

- `ProbeOpenALSoft(DllPath, OpenTempDevice)`: Safely probes any DLL path (missing, non-OpenAL, legacy OpenAL, or OpenAL Soft) without crashing and preserves/restores any pre-existing OpenAL context. Reports:
  - `ALC_SOFT_HRTF` (`HasHrtfExtension`, `HrtfStatus`, `HrtfSpecifierCount`, `HrtfSpecifiers`, `alcGetStringiSOFT`, `alcResetDeviceSOFT`)
  - `ALC_SOFT_reopen_device` (`HasReopenDeviceExtension`, `alcReopenDeviceSOFT`)
  - `ALC_SOFT_output_limiter` (`HasOutputLimiterExtension`) and `ALC_EXT_EFX` (`HasEfxExtension`)
  - `Vendor`, `Renderer`, `Version`, `DefaultDeviceName`, `MaxMonoSources`, `MaxStereoSources`
- `BuildOpenALSoftContextAttribs(Cfg, Probe, Attribs)`: Emits a null-terminated `ALCint` attribute list requesting `ALC_MONO_SOURCES`, `ALC_STEREO_SOURCES`, `ALC_HRTF_SOFT` (when supported), and `ALC_OUTPUT_LIMITER_SOFT` (when supported).
- `TryApplyHrtfSetting(Device, Mode, DllPath)`: Live-toggles HRTF (`Auto` / `Disabled` / `Enabled`) via `alcResetDeviceSOFT`.
- `TryReopenOpenALDevice(Device, DeviceName, Cfg, DllPath)`: Hot-swaps the active OpenAL Soft output device (e.g., speakers to headphones) via `alcReopenDeviceSOFT` without tearing down loaded buffers or playing sources.

---

## INI Configuration (`[ModernAudio]` in `cossacks.ini`)

`XAudioModern` is opt-in (`Enabled=0` when `[ModernAudio]` is absent). Floats are serialized via locale-independent `System.Str`/`System.Val` (`.` decimal separator) and sanitized by `SanitizeModernAudioConfig`.

```ini
[ModernAudio]
Enabled=1

; Expanded polyphony voice budget (clamped to 128..256 vs vanilla 32)
MaxVoices=192
StereoVoiceReserve=32
AllowSamePriorityStealing=1
CullBeyondMaxDistance=1
CullGainThreshold=0.005
DistanceModel=Inverse
RolloffFactor=1.0
HeightFactor=1.0

; Per-category mixer volumes (0.0..1.0)
MasterVolume=1.0
MusicVolume=0.8
EffectsVolume=1.0
AmbienceVolume=0.85
UIVolume=1.0
VoiceVolume=1.0

; Smooth ramping & Alt-Tab focus mute/ducking
MixerFadeSec=0.08
MuteWhenUnfocused=1
UnfocusedVolumeScale=0.0
FocusFadeOutSec=0.25
FocusFadeInSec=0.2

; Automatic Music/Ambience ducking during Voice playback
AutoDuckOnVoice=1
VoiceDuckScale=0.45
DuckAttackSec=0.12
DuckReleaseSec=0.35

; OpenAL Soft modern options
HrtfMode=Auto
EnableOutputLimiter=1
AllowDeviceHotSwap=1
OpenALDllPath=openal32.dll
```

| Key | Type | Default | Range / Notes |
| --- | --- | --- | --- |
| `Enabled` | Bool | `0` | Opt-in toggle (`0` preserves vanilla behavior). |
| `MaxVoices` | Int | `192` | Clamped to `128..256` (vanilla cap is `32`). |
| `StereoVoiceReserve` | Int | `32` | `4..(MaxVoices div 2)`, passed to `ALC_STEREO_SOURCES`. |
| `AllowSamePriorityStealing` | Bool | `1` | Allows louder/closer voice to steal quieter equal-priority voice. |
| `CullBeyondMaxDistance` | Bool | `1` | Rejects/stops 3D voices beyond `MaxDistance`. |
| `CullGainThreshold` | Float | `0.005` | `0.0..0.25`; 3D voices with `BaseVolume * Atten < Threshold` are culled. |
| `DistanceModel` | String | `Inverse` | `Inverse`, `Linear`, `Exponent`, or `VanillaSphere`. |
| `RolloffFactor` | Float | `1.0` | `0.0..10.0`. |
| `HeightFactor` | Float | `1.0` | `0.05..10.0` (matches `TOSWSoundManager.FHeightFactor`). |
| `MasterVolume` | Float | `1.0` | `0.0..1.0`. |
| `MusicVolume` | Float | `0.8` | `0.0..1.0`. |
| `EffectsVolume` | Float | `1.0` | `0.0..1.0`. |
| `AmbienceVolume` | Float | `0.85` | `0.0..1.0`. |
| `UIVolume` | Float | `1.0` | `0.0..1.0`. |
| `VoiceVolume` | Float | `1.0` | `0.0..1.0`. |
| `MixerFadeSec` | Float | `0.08` | `0.0..5.0` seconds for smooth volume/mute ramps. |
| `MuteWhenUnfocused` | Bool | `1` | Enables smooth mute/ducking on Alt-Tab / focus loss. |
| `UnfocusedVolumeScale` | Float | `0.0` | `0.0..1.0` (`0.0` = full silence, `>0` = soft ducking). |
| `FocusFadeOutSec` | Float | `0.25` | `0.0..5.0` seconds to fade out on focus loss. |
| `FocusFadeInSec` | Float | `0.20` | `0.0..5.0` seconds to fade back in on focus regain. |
| `AutoDuckOnVoice` | Bool | `1` | Ducks `Music` and `Ambience` while `Voice` plays. |
| `VoiceDuckScale` | Float | `0.45` | `0.05..1.0` duck multiplier during `Voice`. |
| `DuckAttackSec` | Float | `0.12` | `0.0..5.0` seconds to duck down. |
| `DuckReleaseSec` | Float | `0.35` | `0.0..5.0` seconds to recover. |
| `HrtfMode` | String | `Auto` | `Auto` (`ALC_DONT_CARE_SOFT`), `Disabled`, or `Enabled`. |
| `EnableOutputLimiter` | Bool | `1` | Requests `ALC_OUTPUT_LIMITER_SOFT` when supported. |
| `AllowDeviceHotSwap` | Bool | `1` | Permits `ALC_SOFT_reopen_device` hot-swaps. |
| `OpenALDllPath` | String | `openal32.dll` | Dynamic DLL name/path loaded via `LoadLibraryA`. |

---

## Engine Integration Hook Points

When wiring `TModernAudioManager` into Act 2 standalone/Win64 engine builds:

1. **Startup & Config Load (`src/game/WinMain.pas`):**
   - Call `LoadModernAudioConfig('cossacks.ini', AudioCfg)` alongside game initialization.
   - If `AudioCfg.Enabled`, probe the local OpenAL Soft DLL via `ProbeOpenALSoft(AudioCfg.OpenALDllPath, True)` and instantiate `TModernAudioManager.CreateWithConfig(AudioCfg)`.
2. **OpenAL Soft Context Creation (`src/framework/OSWSMOpenAL.pas` — `TOSWSMOpenAL.DoActivate`):**
   - Replace `alutInit` with `alcOpenDevice(nil)` + `BuildOpenALSoftContextAttribs(AudioCfg, Probe, Attribs)` + `alcCreateContext(Device, @Attribs[0])`.
   - Call `SetMaxChannels(AudioCfg.MaxVoices)` so `TOSWSoundManager` matches the `128..256` budget instead of `32`.
3. **Window Focus Hook (`src/game/WinMain.pas` — `WM_ACTIVATEAPP`):**
   - Forward `wParam <> 0` to `ModernAudio.SetWindowFocused(Focused)`.
4. **Per-Frame Update & Mixer Bridge (`src/framework/OSWSMOpenAL.pas` — `TOSWSMOpenAL.UpdateSources`):**
   - Update listener position via `ModernAudio.SetListenerPosition(Pos[0], Pos[1], Pos[2])` and call `ModernAudio.Update(FDeltaTime)`.
   - Push smoothed gains back to `TOSWSoundManager` via `ModernAudio.ExportEffectiveGains(MasterG, SfxG, AmbG, MusG, UIG, VoiceG)` (`alListenerf(AL_GAIN, MasterG)` and `FVolumeGroups[...]`).
5. **Audio Output Device Change (`WM_DEVICECHANGE` / settings menu):**
   - Invoke `TryReopenOpenALDevice(Device, NewName, AudioCfg)` and `TryApplyHrtfSetting(Device, AudioCfg.HrtfMode)` for seamless live updates.

---

## Verification & Self-Test

`XAudioModern.pas` ships with a built-in deterministic test suite (`RunModernAudioSelfTest` / `RunModernAudioSelfTestVerbose`) verifying **74 assertions** across:
- Default config values and out-of-range sanitization (`MaxVoices` clamping to `128..256`, volume clamping, DLL path fallback).
- Full `[ModernAudio]` INI round-trip via `TMemIniFile` (absent section behavior + all config fields).
- Distance attenuation math (`Inverse`, `Linear`, `Exponent`, `VanillaSphere`) and allocation-time + runtime distance culling.
- Expanded polyphony (`128` and `256` simultaneous voices), strict priority stealing (`UI > Hero > Combat > Ambient`), quietest/farthest victim selection, and generation-tagged stale handle invalidation.
- Smooth category volume ramping, `ExportEffectiveGains`, Alt-Tab focus fade-out/fade-in ramps, `UnfocusedVolumeScale` ducking, `MuteWhenUnfocused=False` bypass, and automatic Music/Ambience ducking during Voice playback.
- Safe dynamic OpenAL Soft probing when DLL is absent, when DLL lacks OpenAL exports (`kernel32.dll`), when default `openal32.dll` is probed, and context attribute generation (`ALC_MONO_SOURCES`, `ALC_STEREO_SOURCES`, `ALC_HRTF_SOFT`, `ALC_OUTPUT_LIMITER_SOFT`).

Verified builds and runtime runs:
- **FPC 3.2.2 (`x86_64-win64`)**: `0 errors, 0 warnings, 0 notes` — self-test `74 passed, 0 failed`; PE imports confirmed free of `openal32.dll`.
- **Delphi 7.1 (`DCC32.EXE`, Win32)**: `0 errors, 0 warnings, 0 hints` — self-test `74 passed, 0 failed`; PE imports confirmed free of `openal32.dll`.
