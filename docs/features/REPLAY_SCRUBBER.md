# Bi-Directional Replay Scrubber & Compressed Keyframe Engine (`XReplayScrubber`)

**Unit:** [`src/engine_ext/XReplayScrubber.pas`](../../src/engine_ext/XReplayScrubber.pas)  
**Targets:** Free Pascal 3.2.2 (`x86_64-win64`, `{$MODE DELPHI}`) **and** Borland Delphi 7.1 (`DCC32.EXE`, `i386-win32`)  
**Dependencies:** Standard RTL only (`Windows`, `SysUtils`, `Classes`, `IniFiles`) — zero external DLLs, zero VCL/LCL/OpenGL imports

---

## 1. Overview & Motivation

Original Cossacks 3 replays (`rgmReplay`) are strictly **forward-only**:
- `TXRecordManager` (`src/game/XRecordManager.pas`) stores only delta lockstep command packets (`FRecordPackages: TPersistentObjectList`), never periodic full world snapshots.
- `FRecordPackagesCursor` only increments monotonically in `TXRecordManager.EndFrame` (`:287-295`), and `FRecordedTime` only advances forward in `TXRecordManager.BeginFrame` (`:200-202`).
- Reading a `TXPackage` mutates `Packet.FReadPosition` (`src/game/XRecordPackage.pas:26`), requiring `PrepareToRead` before any packet can ever be re-executed.

`XReplayScrubber` enables **instant bi-directional replay scrubbing** (rewind, fast-forward, arbitrary timeline jumps, `±1` single-tick stepping, `0.25x..32x` variable playback speeds, and battle bookmarks) by layering a compressed keyframe snapshot store and headless turbo catch-up driver on top of the engine's deterministic simulation loop.

### Key Capabilities

1. **Pure-Pascal FastLZ-RLE Compression + Dual CRC32 (`CompressSnapshot` / `DecompressSnapshot`)**
   - Zero external DLL dependencies; produces byte-identical compressed streams on 32-bit Delphi 7 and 64-bit FPC.
   - Hybrid 16K-entry hash-table LZ77 (64 KiB sliding window) + 4-byte-accelerated RLE encoder tailored to sparse/zero-padded RTS world snapshots (fog grids, unit pools, resource tables, building slots).
   - Automatic **raw-store fallback** (`Codec = 0`) when a payload is incompressible, guaranteeing compressed size never exceeds `RawSize + 24` bytes.
   - Strict bounds checks on every token and **dual IEEE 802.3 CRC32 verification** (`PayloadCRC32` before decode + `RawCRC32` after decode) to reject corrupted or truncated keyframes.

2. **Compressed Keyframe Snapshot Store (`TKeyframeStore`)**
   - Captures periodic world snapshots during playback (default every **15 seconds / 450 ticks @ 30 Hz**), configurable via `[Replay]` INI (`KeyframeIntervalSec=15`, `MaxKeyframeMemoryMB=512` on Win64 / `128` on Win32).
   - **`O(log K)` binary search** (`FindNearestPreceding`, `FindNearestPrecedingByTime`, `FindExactTick`).
   - **Smart Alternating Thinning Eviction:** when the memory cap is reached, `TKeyframeStore` **never wipes old match history**. Instead, it preserves pinned anchors (especially Tick `0`) and the latest keyframe while progressively thinning interior keyframes (`15s → 30s → 60s → 120s`, with smallest-neighbor-gap fallback) so an entire **2-hour match** stays smoothly rewindable from start to finish while recent seconds stay densely cached.

3. **Bi-Directional Scrubber Controller (`TReplayScrubber`)**
   - **Arbitrary & Relative Seeks:** `SeekToTick`, `SeekToTimeSec`, `SeekToFraction`, `RewindSeconds` (e.g. `-10s`, `-30s`, `-5m`), `FastForwardSeconds`, `StepTicks(+1 / -1)`.
   - **Smart Forward Seek Optimization:** if a cached keyframe lies strictly between `CurrentTick` and `TargetTick`, jumps directly to that keyframe instead of simulating through the gap; otherwise fast-forwards directly and optionally caches keyframes along the way.
   - **Headless Turbo Catch-Up:** restores the nearest preceding keyframe via `OnRestoreSnapshot`, then drives `OnSimStep(Tick, RenderEnabled=False)` right up to `TargetTick`, bypassing rendering and audio until the exact destination tick is reached.
   - **Variable Playback Speeds (`0.25x` – `32x`):** presets `0.25x, 0.5x, 1x, 2x, 4x, 8x, 16x, 32x`, Pause/Resume, and a fractional frame accumulator (`Update(RealDeltaSec)`). Multi-tick fast-forward frames execute intermediate ticks headless (`RenderEnabled=False`) and render only the final tick (`RenderEnabled=True`).
   - **Timeline Bookmarks / Battle Markers:** `rmkCustom`, `rmkBattleStart`, `rmkAgeUp`, `rmkWonder`, `rmkCapture`, `rmkDesync`, `rmkVictory` — kept sorted by tick with next/previous and kind-filtered jumps plus optional `(WorldX, WorldY)` camera coordinates.

4. **Replay Frame Index & Metadata (`TReplayFrameIndex`)**
   - Maps replay timestamps, simulation ticks, and `TXRecordManager.FRecordPackagesCursor` in `O(log N)` time (`TimeToTick`, `TickToTime`, `TickToPackageCursor`), including `BuildFromPacketTimes` matching `TXPackage.FRecordedTime`.

---

## 2. Compressed Snapshot Format (`C3KF`)

Every keyframe stored in `TKeyframeStore` starts with a 24-byte packed little-endian `TKeyframeCompressionHeader`:

| Offset | Size | Field | Description |
|---:|---:|---|---|
| `0` | 4 | `Magic` | `$464B3343` (`'C3KF'`) |
| `4` | 2 | `Version` | Format version (`1`) |
| `6` | 2 | `Codec` | `0` = Raw/Store, `1` = FastLZ-RLE |
| `8` | 4 | `RawSize` | Uncompressed snapshot length in bytes |
| `12` | 4 | `CompressedSize` | Payload length in bytes (excluding 24-byte header) |
| `16` | 4 | `RawCRC32` | IEEE 802.3 CRC32 of uncompressed snapshot |
| `20` | 4 | `PayloadCRC32` | IEEE 802.3 CRC32 of compressed payload |

### FastLZ-RLE Token Stream (`Codec = 1`)
- **`00xxxxxx` (Literal run):** `Len = (Tag and $3F) + 1` (`1..63`); if `63`, LZ4-style extension bytes (`+255` while `= 255`) are added to `64`, followed by `Len` raw bytes.
- **`01xxxxxx` (RLE fill run):** `Len = (Tag and $3F) + 4` (`4..66`); if `63`, extension bytes are added to `67`, followed by `1` fill byte written `Len` times via `FillChar`.
- **`1xxxxxxx` (LZ77 back-reference):** `Len = (Tag and $7F) + 4` (`4..130`); if `127`, extension bytes are added to `131`, followed by a 16-bit little-endian `Offset` (`1..65535`). Uses block `Move` when `Offset >= Len` and byte-wise copy for overlapping repeats (`Offset < Len`).

---

## 3. Configuration (`[Replay]` INI Section)

`LoadReplayScrubberConfigFromIni` and `SaveReplayScrubberConfigToIni` persist settings in the `[Replay]` section (e.g. `cossacks.ini` or `engine_ext.ini`):

```ini
[Replay]
Enabled=1
; Periodic keyframe interval in simulation seconds (default: 15.0s = 450 ticks @ 30 Hz)
KeyframeIntervalSec=15.00
; Fixed replay simulation tick rate in Hz
TickRateHz=30.00
; Compressed keyframe RAM budget in MiB (default: 512 on Win64, 128 on Win32)
MaxKeyframeMemoryMB=512
; Pure-Pascal FastLZ-RLE snapshot compression (1=on, 0=raw store)
EnableCompression=1
; Verify IEEE 802.3 CRC32 on every keyframe restore
VerifyCRCOnRestore=1
; Automatically capture keyframes during normal playback
AutoCaptureKeyframes=1
; Also populate keyframe cache while fast-forwarding through unvisited replay regions
CaptureDuringFastForward=1
; Safety cap on catch-up ticks per seek (0 = unlimited)
MaxCatchUpTicksPerSeek=0
; Playback speed clamp range
MinSpeed=0.25
MaxSpeed=32.00
```

---

## 4. Core API Reference

| Component | Key Types & Methods |
|---|---|
| **Compression & CRC32** | `ComputeSnapshotCRC32`, `CompressSnapshot`, `CompressSnapshotBuffer`, `DecompressSnapshot`, `VerifyCompressedSnapshot` |
| **`TKeyframeStore`** | `AddKeyframe`, `AddKeyframeBuffer`, `AddKeyframeStream`, `FindNearestPreceding`, `FindNearestPrecedingByTime`, `FindExactTick`, `ExtractKeyframe`, `ExtractKeyframeToStream`, `SetPinned`, `SetMaxMemoryBytes`, `Clear(KeepPinned)`, `GetStats` |
| **`TReplayFrameIndex`** | `AddFrame`, `BuildFromPacketTimes`, `BuildFromFixedTickRate`, `TimeToTick`, `TickToTime`, `TickToPackageCursor`, `FindEntryByTick`, `Metadata` |
| **`TReplayScrubber`** | `Play`, `Pause`, `Resume`, `TogglePause`, `Stop`, `SetPlaybackSpeed`, `SetSpeedPresetIndex`, `StepSpeedUp`, `StepSpeedDown`, `Update(RealDeltaSec)`, `CaptureKeyframeNow(Pinned)` |
| **Seeking & Stepping** | `SeekToTick`, `SeekToTimeSec`, `SeekToFraction`, `RewindSeconds`, `FastForwardSeconds`, `StepTicks(DeltaTicks, PauseOnStep)` |
| **Bookmarks / Markers** | `AddBookmark`, `RemoveBookmark`, `ClearBookmarks`, `FindNextBookmark`, `FindPrevBookmark`, `JumpToNextBookmark`, `JumpToPrevBookmark`, `JumpToNextBookmarkOfKind`, `JumpToPrevBookmarkOfKind`, `GetBookmarks` |
| **Callbacks** | Method events: `OnCaptureSnapshot`, `OnRestoreSnapshot`, `OnSimStep`, `OnSeekProgress` (plus procedural alternative `SetProceduralCallbacks`) |
| **Self-Test & Telemetry** | `RunReplayScrubberSelfTest(out Report)`, `GetStats`, `FormatStatusLine`, `FormatReplayTime` |

---

## 5. Integration Guide for `XRecordManager.pas` & `XProject.pas`

> **Note:** `XReplayScrubber.pas` is a standalone Act 2 extension unit. The exact hook points below were verified against `src/game/XRecordManager.pas`, `src/game/XRecordPackage.pas`, and `src/game/XProject.pas`.

### 5.1 Replay Load & Index Initialization (`TXRecordManager.LoadFromStream`)
In `src/game/XRecordManager.pas:2134-2167`, `TXRecordManager.LoadFromStream` populates `FRecordPackages` (each `TXPackage` carries `FRecordedTime: Single`) and sets `FPlaybackTime := FRecordedTime; FRecordedTime := 0;` when `FCurrentGameMapType = gmtReplay`.

Right after the loop at `XRecordManager.pas:2166`:
1. Build the `O(log N)` frame index from `FRecordPackages`:
   ```pascal
   SetLength(PacketTimes, FRecordPackages.Count);
   for I := 0 to FRecordPackages.Count - 1 do
     PacketTimes[I] := TXPackage(FRecordPackages.Get(I)).FRecordedTime;
   FReplayScrubber.FrameIndex.BuildFromPacketTimes(PacketTimes, 30.0, FPlaybackTime);
   FReplayScrubber.SetTotalTicks(FReplayScrubber.FrameIndex.Metadata.TotalTicks);
   ```
2. Immediately after initial map/game initialization completes (`XProject.pas:1618`, `FRecordManager.EndInitialize`), capture the **pinned Tick 0 anchor** (`FReplayScrubber.CaptureKeyframeNow(True)`). Because Tick 0 is pinned, the player can **always** rewind back to the very start of the match even after hours of playback.

### 5.2 Snapshot Capture & Restore Callbacks (`OnCaptureSnapshot` / `OnRestoreSnapshot`)
`TXProject` (`src/game/XProject.pas:1251-1273`) already serializes the complete deterministic world state to a binary `TStream`:
- `DMScript.SaveToBinStream(Stream)` / `LoadFromBinStream`
- `Resources.SaveToBinStream(Stream)` / `LoadFromBinStream`
- `FMap.SaveToBinStream(Stream)` / `LoadFromBinStream`
- `GetEnvironment.SaveToBinStream(Stream)` / `LoadFromBinStream`
- `FPlayers.SaveToBinStream(Stream, cmNone)` / `LoadFromBinStream`
- `TXWallConstructor(WallConstructor).SaveToBinStream(Stream)` / `LoadFromBinStream`
- `DMScript.CallProcFinalSerial(Stream)`

Wire `OnCaptureSnapshot` to serialize those subsystems + `TXProject.Time` + `FRecordManager.FRecordedTime` + `AnimationRandomKey` into a `TMemoryStream` and hand its bytes to `Snapshot`, returning `PackageCursor := FRecordManager.FRecordPackagesCursor` and `AnimationSeed := AnimationRandomKey`.

Wire `OnRestoreSnapshot` to deserialize those subsystems from `Snapshot`, restore:
```pascal
FRecordManager.FRecordPackagesCursor := PackageCursor;
FRecordManager.FRecordedTime := FReplayScrubber.FrameIndex.TickToTime(Tick);
FRecordManager.FRecordedAnimationSeed := AnimationSeed;
AnimationSetRandomKey(AnimationSeed);
FRecordManager.ClearRequestToDestroy;
// Crucial: reset FReadPosition on replay packets from PackageCursor onward
// because TXPackage.ActionExecutePackage mutates FReadPosition!
for I := PackageCursor to FRecordManager.FRecordPackages.Count - 1 do
  TXPackage(FRecordManager.FRecordPackages.Get(I)).PrepareToRead;
```

### 5.3 Headless Turbo Catch-Up & Speed Control (`TXProject.DoProgress` & `OnSimStep`)
In `src/game/XProject.pas:773-832`:
- Normal frame progression calls `DoProgressBegin` (`FRecordManager.BeginFrame`), `FGameManager.DoProgress`, `GetAmbientSound.DoProgress`, `FMap.WaterManager.DoProgress`, `FSoundManager.DoProgress`, and `DoProgressEnd` (`FRecordManager.EndFrame`).
- When `FRecordManager.FGameMode = rgmReplay`, drive replay advancement through `FReplayScrubber.Update(RealDeltaTime)`:
  - In `OnSimStep(Sender, Tick, RenderEnabled)`:
    - Advance deterministic simulation by fixed `cSimDt = 1.0 / TickRateHz`:
      `FRecordManager.BeginFrame;` → `FGameManager.DoProgress(nil, cSimDt, SimTime);` → `FRecordManager.EndFrame;`
    - When `RenderEnabled = False` (headless catch-up during rewind/fast-forward or intermediate `4x..32x` ticks), **skip** OpenGL scene render, particle VFX, water animation (`FMap.WaterManager`), and audio (`FSoundManager` / `GetAmbientSound`) for maximum catch-up speed!
- Bind replay UI controls directly to `TReplayScrubber`:
  - **Timeline slider drag:** `SeekToFraction(SliderPos01)`
  - **Rewind / Fast-Forward buttons (`<< 10s`, `<< 30s`, `30s >>`):** `RewindSeconds(10)`, `RewindSeconds(30)`, `FastForwardSeconds(30)`
  - **Frame step (`<|` / `|>`):** `StepTicks(-1)` / `StepTicks(+1)`
  - **Speed selector (`0.25x`..`32x`):** `StepSpeedDown` / `StepSpeedUp` / `SetPlaybackSpeed`
  - **Battle Marker jump (`Prev` / `Next`):** `JumpToPrevBookmark` / `JumpToNextBookmark`
  - **Auto-markers:** hook combat/age/wonder/desync triggers (and `XDesyncInspector`) to call `AddBookmark(CurrentTick, rmkBattleStart / rmkAgeUp / rmkWonder / rmkDesync, ...)`.

---

## 6. Verification & 30-Minute Replay Benchmark Results

Both compilers compiled `src/engine_ext/XReplayScrubber.pas` + test harness with **0 errors and 0 warnings**, and executed the built-in `RunReplayScrubberSelfTest` (23 assertions including a full **30-minute / 54,000-tick @ 30 Hz** deterministic simulation with a **69,144-byte / 67.52 KiB** structured RTS world state, **100 random bi-directional seeks**, and a **2-hour constrained-RAM thinning stress test**).

### 6.1 Compiler Verification

| Compiler / Target | Command / Flags | Errors | Warnings | Self-Test Result |
|---|---|---:|---:|---|
| **FPC 3.2.2 (`x86_64-win64`)** | `tools/build_win64.py` (`-Px86_64 -Twin64 -Mdelphi -O2`) | **0** | **0** | **23 / 23 PASS** (`exit=0`) |
| **Delphi 7.1 (`i386-win32`)** | `DCC32.EXE -Q -B -W+ -H+ -$O+ -$R- -$Q-` | **0** | **0** | **23 / 23 PASS** (`exit=0`) |

### 6.2 30-Minute Replay Benchmark & Determinism Telemetry

| Metric | FPC 3.2.2 (`x86_64-win64`) | Delphi 7.1 (`i386-win32`) |
|---|---:|---:|
| Simulated Match Length | 30:00 (`54,000` ticks @ 30 Hz) | 30:00 (`54,000` ticks @ 30 Hz) |
| World Snapshot Size | `69,144 B` (`67.52 KiB`) | `69,144 B` (`67.52 KiB`) |
| Keyframes Captured (15s / 450-tick interval) | `121` | `121` |
| Total Raw -> Compressed RAM | `7.98 MiB -> 1.46 MiB` | `7.98 MiB -> 1.46 MiB` |
| Compression Ratio / RAM Saved | **`5.48x`** (**`81.7%`** saved) | **`5.48x`** (**`81.7%`** saved) |
| Pure-Pascal Codec Speed (Compress / Decompress) | `131.2 – 186.7 MB/s` / `122.5 – 268.6 MB/s` | `129.9 – 131.2 MB/s` / `135.0 – 153.3 MB/s` |
| **50 Random Backward Seeks — Avg / P95** | **`0.287 – 0.322 ms`** / `0.365 – 0.467 ms` | **`0.440 – 0.578 ms`** / `0.503 – 1.310 ms` |
| **50 Random Forward Seeks — Avg / P95** | **`0.282 – 0.734 ms`** / `0.285 – 1.238 ms` | **`0.539 ms`** / `1.028 ms` |
| Backward Seek `-10s` (`54000 -> 53700`, 150 catch-up ticks) | `0.289 ms` (hash `$3909E7FF` **EXACT**) | `0.692 ms` (hash `$3909E7FF` **EXACT**) |
| Backward Seek `-5m` (`53700 -> 44700`, 150 catch-up ticks) | `0.257 ms` (hash `$ED07219A` **EXACT**) | `0.429 ms` (hash `$ED07219A` **EXACT**) |
| Single-Tick Step Back `-1` (`450 -> 449`, worst-case 449 catch-up ticks) | `0.254 ms` (hash `$A45F92CB` **EXACT**) | `0.514 ms` (hash `$A45F92CB` **EXACT**) |
| Exact State Equality (Direct vs Rewound/Scrubbed) | **100% (100/100 + all named seeks)** | **100% (100/100 + all named seeks)** |
| Cross-Arch Determinism (Win64 vs Win32 CRC32 hashes) | **Bit-exact identical on every tick** | **Bit-exact identical on every tick** |
| 2-Hour Tight-Cap Smart Thinning (`146 KiB` cap, 120 KF fed) | Kept `16/120` KF (`144,949 B <= 146,178 B`), Evicted `104`, Full `[Tick0+Early+Mid+Late+End]` coverage | Identical (`16/120` KF, `144,949 B`, `104` evicted) |

### 6.3 Verified Edge Cases
- IEEE 802.3 CRC32 standard test vector (`'123456789'` -> `$CBF43926`).
- Empty snapshot (`0 B` -> `24 B` C3KF header), RLE+LZ77 + overlapping match (`65,536 B -> 4,389 B`, `14.93x`), incompressible PRNG raw-store fallback (`4,096 B -> 4,120 B`, `Codec=0`), and single-bit corruption rejection in both header and payload.
- `[Replay]` INI save/load round-trip with locale-invariant decimal formatting.
- `TReplayFrameIndex` `O(log N)` time-to-tick and package-cursor mapping across 54,001 entries.
- Fractional speed accumulator (`0.25x`: 4 frames advance `0, 0, 0, 1` ticks), Pause/Resume halt guarantee, and `32x` turbo frame advancing 31 headless + 1 rendered tick in a single `Update(1/30)`.
- Timeline bookmark navigation (next/prev and kind-filtered jumps: `rmkBattleStart`, `rmkAgeUp`, `rmkWonder`).
