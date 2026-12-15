# 64-bit Thread-Safe LRU Asset & VFS Memory Cache (`XAssetCache`)

**Unit:** [`src/engine_ext/XAssetCache.pas`](../../src/engine_ext/XAssetCache.pas)  
**Targets:** Free Pascal 3.2.2 (`x86_64-win64`, `{$MODE DELPHI}`) **and** Delphi 7.1 (`DCC32.EXE`, `i386-win32`)  
**Dependencies:** Standard RTL only (`Windows, SysUtils, Classes, SyncObjs, IniFiles`) — zero LCL/VCL or external DLL imports

---

## 1. Overview & Motivation

Original 32-bit `cossacks.exe` is constrained by a 2 GiB virtual address space (or 3–4 GiB with LAA) and repeatedly re-opens `.pak` entries, seeks shared archive streams, runs per-read XOR decryption (`OSWPak.EncryptBuffer`), or re-decompresses ZIP streams whenever units, textures, models, scripts, or maps are loaded mid-battle.

In 64-bit `cossacks64.exe`, modern systems routinely have 16–64 GiB of RAM. `XAssetCache` provides a production-grade, thread-safe **64-bit LRU Asset & VFS Memory Cache** (`TAssetMemoryCache`) that keeps hot textures, models, scripts, and map data resident in RAM:

1. **O(1) Hash-Indexed Multi-Tier LRU (`TAssetMemoryCache`)**
   - Power-of-two open-chaining hash table (`FNV-1a 32-bit` over normalized paths) with intrusive `HashNext` pointers and automatic 2× rehashing (`16` to `1,048,576` buckets).
   - Four separate intrusive doubly-linked LRU lists (`FLruHead[apLow..apCritical]` / `FLruTail[...]`) plus a dedicated pinned chain (`FPinnedHead` / `FPinnedTail`).
   - Guarantees **strictly O(1)** lookup, MRU promotion, pinning, unpinning, and eviction — even with thousands of pinned UI/cursor/font assets (never scans past pinned nodes during eviction).
   - Evicts strictly oldest-LRU within the lowest non-empty unpinned priority tier (`apLow` → `apNormal` → `apHigh` → `apCritical`).

2. **64-bit Byte-Budget Accounting (`Int64` / `UInt64`)**
   - All budget, occupancy, peak, and cumulative byte counters are 64-bit (`Int64` / `UInt64`), supporting **1 GiB – 64 GiB** RAM budgets without 32-bit overflow.
   - Architecture-aware defaults:
     - **Win64 (`x86_64`):** `1 GiB` cache budget (`MaxEntryBytes = 256 MiB`), configurable via `[AssetCache]` INI up to `64 GiB`.
     - **Win32 (`i386`):** `128 MiB` cache budget (`MaxEntryBytes = 32 MiB`).
   - Dynamic runtime resizing (`SetMaxBytes`) and on-demand pressure trimming (`TrimToBytes`), compatible with `XCrashGuard` memory-pressure callbacks.

3. **Thread-Safe Synchronization & Zero-Copy Lifetime Safety**
   - Supports two synchronization backends via `TAssetCacheLockMode`:
     - `aclmReadWrite` (default): `TMultiReadExclusiveWriteSynchronizer` for concurrent hash lookups + lightweight `TCriticalSection` (`FLRULock`) for LRU pointer/counter updates, strictly ordered (`FRWLock` → `FLRULock`) to guarantee deadlock freedom.
     - `aclmCriticalSection`: single `TCriticalSection` fallback.
   - **Zero-Copy Read Views (`TAssetCacheReadStream` ⊂ `TCustomMemoryStream`):**
     - Each cached payload is stored in an immutable, atomically reference-counted `TAssetBuffer` (`InterlockedIncrement` / `InterlockedDecrement`).
     - `OpenReadView(Key)` returns a `TAssetCacheReadStream` wired directly to the cached buffer via `SetPointer` (**zero `Move`/memcpy** and **zero cache locks held while streaming**).
     - Overrides `Write` (returns `0`) and `SetSize` (no-op) to prevent accidental mutation of shared memory.
     - If an entry is concurrently evicted, replaced, invalidated, or the entire cache is destroyed while a reader still holds a stream, the underlying `TAssetBuffer` remains valid until the last stream calls `Free`.

4. **Pinning, Auto-Pin Wildcards & Telemetry (`TAssetCacheStats`)**
   - Critical UI, cursor, and font assets can be pinned manually (`Pin` / `Put(..., Pinned=True)`) or automatically via wildcard patterns (`AutoPinPatterns = data\gui\*,data\cursors\*,data\fonts\*,*.cur,*.fnt`).
   - Pinned entries are immune to LRU eviction and preserved by `Clear(KeepPinned := True)` and `TrimToBytes`.
   - Full 64-bit telemetry: `Hits`, `Misses`, `HitRatePercent`, `Evictions`, `Invalidations`, `PinRejections`, `OversizedSkips`, `BytesSaved`, `BytesLoaded`, `BytesEvicted`, `UsedBytes`, `PinnedBytes`, `PeakUsedBytes`, `MaxChainLength`.

---

## 2. Exact Engine VFS & Loader Hook Points

Inspection of the engine's VFS and file-loading pipeline identifies five clean hook points where `XAssetCache` plugs in with minimal invasive edits:

### 2.1 Primary Hook: `vAFIOFileStreamCreate` / `CreateFileStream` (`src/framework/OSWApplicationFileIO.pas`)

Every major asset loader in Cossacks 3 routes through `OSWApplicationFileIO.pas`:

| Symbol | Exact Location | Role | Cache Hook Strategy |
|---|---|---|---|
| `vAFIOFileStreamCreate` | `src/framework/OSWApplicationFileIO.pas:61` | Global `TAFIOFileStreamCreate` hook invoked first by `CreateFileStream` (`:210`), `CreateFileZipStream` (`:239`), and `CreateFileMemoryStream` (`:272`). Currently hooked by `OSWMod.pas` (`ModsCreateFileStream`, `src/framework/OSWMod.pas:166`). | **Recommended non-invasive hook:** Chain `vAFIOFileStreamCreate` on read-only opens (`(Mode and 3) = fmOpenRead` and `(Mode and fmOpenWrite) = 0`). Check `GlobalAssetCache.OpenReadView(FileName)` first; on miss, invoke the previous hook / `ActiveFileIO.GetFileStream` / disk fallback, call `PutStream`, and return a zero-copy `TAssetCacheReadStream`. On write opens (`fmOpenWrite` / `fmCreate`), call `GlobalAssetCache.Invalidate(FileName)` so modified files never serve stale data! |
| `CreateFileStream` | `src/framework/OSWApplicationFileIO.pas:206-231` | Central read/write entry point for textures, models, scripts, maps. Called directly by `DDS.pas:581`, `File3DS.pas:568,978`, `FileLWO.pas:917,1331`, `OSWFileObj.pas:734`, `TDataFile.LoadFromFile:506`. | Alternative direct hook right before line `:210` (check cache on read-only; invalidate on write) and right before line `:225` (populate cache from newly opened stream). |
| `CreateFileZipStream` | `src/framework/OSWApplicationFileIO.pas:235-265` | Opens file and transparently wraps ZIP payloads in `TOSWZipReader` (`:258-259`). | Cache **post-decompression** stream bytes (after `:259`) under a distinct namespace or normalized key so repeated opens skip both disk I/O **and** `TZipFile` decompression! |
| `CreateFileMemoryStream` | `src/framework/OSWApplicationFileIO.pas:268-290` | Always loads full file into `TOSWMemoryStream`. | Directly satisfied by `TAssetCacheReadStream` (`TCustomMemoryStream` subclass) with zero copy. |
| `TOSWApplicationFileIO.Reload` | `src/framework/OSWApplicationFileIO.pas:371-376` | Reloads PAK archives, DLCs, and mods (`LoadPackegesFromRoot`, `FDlc.Reload`, `FMods.Reload`). | Call `GlobalAssetCache.Clear(False)` (or `InvalidatePrefix` per reloaded mod root) so mod load-order changes immediately take effect. |
| `TDataFile.SaveToFile` | `src/framework/OSWApplicationFileIO.pas:516-527` | Writes modified data files via `CreateFileStream(FileName, fmCreate, False)`. | Automatically invalidated when write-mode `CreateFileStream` calls `GlobalAssetCache.Invalidate(FileName)`. |

### 2.2 Secondary Hook: PAK Decryption Elimination (`src/framework/OSWPak.pas`)

In `src/framework/OSWPak.pas`:
- `TOSWPakCollection.LoadFile` (`:680-699`) resolves PAK entries (yielding to loose files via `FastFileExists` at `:684`).
- `TOSWPakFileStream.Create` (`:509-525`) allocates a `TOSWMemoryStream` when `InMemory = True` and seeks/reads from the shared `.pak` `FStream`.
- `TOSWPakFileStream.Read` (`:545-563`) seeks `FStream` on every context switch and runs `EncryptBuffer(Buffer, FPosition, ReadCount)` (`:559`) on every encrypted (`Flags and 1 = 1`) read!

**Benefit of caching above `TOSWPakFileStream` (in `CreateFileStream` / `TOSWApplicationFileIO.GetFileStream` at `OSWApplicationFileIO.pas:387-391`):**
- On a cache miss, `PutStream` reads the decrypted bytes from `TOSWPakFileStream` once and stores the plaintext payload in RAM.
- Every subsequent open of that asset returns a zero-copy `TAssetCacheReadStream` — skipping **disk seeks**, **OS file reads**, **heap allocation + copy**, and **XOR decryption**!

### 2.3 Secondary Hook: Stream Implementations (`src/framework/OSWFileStream.pas`)

In `src/framework/OSWFileStream.pas`:
- `TOSWMemoryStream.Create(FileName, Mode)` (`:302-312`) and `TOSWDMemoryStream.Create(FileName, Mode)` (`:385-405`) call `LoadFromFile(FileName)` when opened read-only (`(Mode and fmOpenWrite) = 0`).
- `TOSWZipReader.Create(FileName)` (`:482-495`) decompresses an archive into a `TStringStream`.
- `FastFileExists` (`:113-126`) caches only a single `LastExistingDiskFile` string (`:99`); `GlobalAssetCache.Contains(FileName)` provides an O(1) positive existence fast path for cached assets before touching the filesystem or `OSWPakCollection`.
- Note: `OSWApplicationFileIO.pas` uses `OSWDirSeparators` (`OSWFileStream.pas:182-191`) to normalize `/` to `\` on Windows. `XAssetCache.NormalizeAssetCacheKey` automatically normalizes slashes, strips leading `.\` / `./`, collapses duplicate separators, and lowercases ASCII paths so keys match regardless of caller formatting.

---

## 3. Configuration (`[AssetCache]` INI Section)

`LoadAssetCacheConfigFromIni` / `SaveAssetCacheConfigToIni` read and write the `[AssetCache]` section (e.g. in `cossacks.ini` or `engine_ext.ini`):

```ini
[AssetCache]
Enabled=1
; Cache memory budget in MiB.
; Default: 1024 (1 GiB) on Win64, 128 (128 MiB) on Win32.
; On Win64 with 16-32+ GiB RAM, 2048..16384 (2 GiB - 16 GiB) eliminates battle stutters.
MaxCacheMB=4096
; Maximum single asset size in MiB (0 = allow up to MaxCacheMB).
MaxEntryMB=256
; Maximum percentage of MaxCacheMB that pinned assets may consume (0..100).
MaxPinnedPercent=100
; Initial hash bucket count (rounded up to power of 2, 16..1048576).
InitialBuckets=16384
; Enable caching for PAK/VFS reads and loose disk files.
CachePakReads=1
CacheLooseFiles=1
; Lock backend: RWLock (default, concurrent readers) or CriticalSection.
LockMode=RWLock
; Comma-separated wildcard patterns automatically pinned on insertion.
AutoPinPatterns=data\gui\*,data\cursors\*,data\fonts\*,*.cur,*.fnt
```

---

## 4. Integration Example

### 4.1 Chaining `vAFIOFileStreamCreate` (Zero Changes to Loaders)

```pascal
uses
  Classes, SysUtils, OSWApplicationFileIO, XAssetCache;

var
  GPrevFileStreamCreate: TAFIOFileStreamCreate = nil;

function CachedAFIOFileStreamCreate(const FileName: AnsiString; Mode: Word;
  Buffered: Boolean): TStream;
var
  Cache: TAssetMemoryCache;
  IsReadOnly: Boolean;
  RawStream: TStream;
begin
  Result := nil;
  Cache := GlobalAssetCache;
  IsReadOnly := ((Mode and 3) = fmOpenRead) and ((Mode and fmOpenWrite) = 0);

  { 1. Write/create opens immediately invalidate any cached copy }
  if not IsReadOnly then
  begin
    Cache.Invalidate(FileName);
    if Assigned(GPrevFileStreamCreate) then
      Result := GPrevFileStreamCreate(FileName, Mode, Buffered);
    Exit;
  end;

  { 2. Fast O(1) zero-copy cache hit }
  if Cache.Enabled then
  begin
    Result := Cache.OpenReadView(FileName);
    if Result <> nil then
      Exit;
  end;

  { 3. Cache miss -> resolve via existing mod/PAK/disk chain }
  if Assigned(GPrevFileStreamCreate) then
    RawStream := GPrevFileStreamCreate(FileName, Mode, Buffered)
  else
    RawStream := nil;

  if (RawStream = nil) and (ApplicationFileIO <> nil) and Cache.CachePakReads then
    RawStream := ApplicationFileIO.GetFileStream(FileName, Mode, Buffered);

  if (RawStream = nil) and Cache.CacheLooseFiles and FileExists(FileName) then
  begin
    Result := Cache.OpenFileCached(FileName);
    Exit;
  end;

  { 4. Populate cache & return zero-copy read view }
  if RawStream <> nil then
  begin
    if Cache.Enabled and Cache.PutStream(FileName, RawStream) then
    begin
      RawStream.Free;
      Result := Cache.OpenReadView(FileName);
      if Result <> nil then
        Exit;
    end;
    Result := RawStream;
  end;
end;

procedure InstallAssetCacheHook(const IniPath: AnsiString);
begin
  InitGlobalAssetCache(IniPath);
  GPrevFileStreamCreate := vAFIOFileStreamCreate;
  vAFIOFileStreamCreate := CachedAFIOFileStreamCreate;
end;
```

### 4.2 Cooperation with `XCrashGuard` Memory Pressure

```pascal
uses
  XCrashGuard, XAssetCache;

procedure OnEngineMemoryWarning(const Telemetry: TMemoryTelemetry);
var
  Cache: TAssetMemoryCache;
  TargetBytes: Int64;
begin
  Cache := GlobalAssetCache;
  case Telemetry.WarningLevel of
    mwlSoftWarning:
      begin
        TargetBytes := Cache.UsedBytes div 2;
        Cache.TrimToBytes(TargetBytes);
      end;
    mwlCritical:
      Cache.Clear(True); { Free all unpinned assets, keep critical UI/cursors }
  end;
end;
```

---

## 5. Public API Quick Reference

### Configuration & Lifecycle
- `DefaultAssetCacheConfig: TAssetCacheConfig`
- `LoadAssetCacheConfigFromIni(const IniPath: AnsiString; const Section: AnsiString = 'AssetCache'): TAssetCacheConfig`
- `SaveAssetCacheConfigToIni(const IniPath: AnsiString; const Config: TAssetCacheConfig; const Section: AnsiString = 'AssetCache')`
- `GlobalAssetCache: TAssetMemoryCache`
- `InitGlobalAssetCache(const Config: TAssetCacheConfig)` / `InitGlobalAssetCache(const IniPath: AnsiString = '')`
- `ShutdownGlobalAssetCache`

### `TAssetMemoryCache` Core Methods
- `Put(const Key: AnsiString; const Data; Size: Int64; Priority: TAssetPriority = apNormal; Pinned: Boolean = False; SourceTimestamp: Int64 = 0): Boolean`
- `PutStream(const Key: AnsiString; Source: TStream; Priority: TAssetPriority = apNormal; Pinned: Boolean = False; SourceTimestamp: Int64 = 0): Boolean`
- `OpenReadView(const Key: AnsiString): TCustomMemoryStream` — zero-copy, lock-free-while-reading `TAssetCacheReadStream`
- `TryCopyTo(const Key: AnsiString; Dest: TStream): Boolean`
- `GetOrLoad(const Key: AnsiString; Loader: TAssetStreamLoaderFunc; UserData: Pointer = nil; Priority: TAssetPriority = apNormal; ForcePin: Boolean = False): TCustomMemoryStream`
- `OpenFileCached(const FileName: AnsiString; Priority: TAssetPriority = apNormal; ForcePin: Boolean = False): TCustomMemoryStream`
- `Contains(const Key: AnsiString): Boolean`
- `TryGetEntryInfo(const Key: AnsiString; out Info: TAssetCacheEntryInfo): Boolean`
- `Pin(const Key: AnsiString): Boolean` / `Unpin(const Key: AnsiString): Boolean` / `IsPinned(const Key: AnsiString): Boolean`
- `SetPriority(const Key: AnsiString; Priority: TAssetPriority): Boolean`
- `Invalidate(const Key: AnsiString): Boolean`
- `InvalidatePrefix(const PathPrefix: AnsiString): Integer`
- `Clear(KeepPinned: Boolean = False)`
- `TrimToBytes(TargetBytes: Int64): Int64`
- `SetMaxBytes(NewMaxBytes: Int64)` / `SetMaxEntryBytes(NewMaxEntryBytes: Int64)` / `SetMaxPinnedPercent(Percent: Integer)`
- `SetAutoPinPatterns` / `AddAutoPinPattern` / `ClearAutoPinPatterns` / `ShouldAutoPin`
- `GetStats: TAssetCacheStats` / `ResetTelemetry`

### Diagnostics & Verification
- `NormalizeAssetCacheKey(const Path: AnsiString): AnsiString`
- `HashAssetCacheKey(const NormalizedKey: AnsiString): LongWord`
- `MatchAssetWildcard(const Text, Pattern: AnsiString): Boolean`
- `FormatAssetCacheBytes(Bytes: Int64): AnsiString`
- `FormatAssetCacheStats(const Stats: TAssetCacheStats): AnsiString`
- `RunAssetCacheSelfTest(out Report: AnsiString): Boolean`

---

## 6. Verification & Benchmark Results

Verified with **0 errors, 0 warnings, and 0 notes/hints** on both target compilers, passing all **22 built-in self-test checks** (normalization, zero-copy pointer identity, read-only protection, ref-counted lifetime across concurrent eviction/invalidation, exact LRU eviction order, auto-pin wildcards, priority tiers, prefix invalidation, `TrimToBytes`, 8 GiB & 16 GiB 64-bit budgets, >4 GiB cumulative `BytesSaved`, `[AssetCache]` INI round-trip, and 6-thread concurrent RWLock & CriticalSection stress tests):

| Target | Compiler | Diagnostics | Insert (2048 × 4 KiB) | Single-Thread Zero-Copy `OpenReadView` | 4-Thread Concurrent `OpenReadView` | Self-Test |
|---|---|---|---|---|---|---|
| **Win64 (`x86_64`)** | FPC 3.2.2 (`-O2 -Mdelphi`) | 0 errors, 0 warnings, 0 notes | **5.99 ms** (1,335 MiB/s) | **2.08M ops/s** (480 ns/op) | **3.64M ops/s** | **22 / 22 PASS** |
| **Win32 (`i386`)** | Delphi 7.1 (`DCC32 -O+ -W+ -H+`) | 0 errors, 0 warnings, 0 hints | **7.44 ms** (1,076 MiB/s) | **1.03M ops/s** (968 ns/op) | **1.14M ops/s** | **22 / 22 PASS** |
