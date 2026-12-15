# Win64 31-Bit Generational Script Handle Table (`XScriptHandleTable`)

**Unit:** [`src/engine_ext/XScriptHandleTable.pas`](../../src/engine_ext/XScriptHandleTable.pas)  
**Targets:** Free Pascal 3.2.2 (`x86_64-win64`, `{$MODE DELPHI}`) **and** Borland Delphi 7.1 (`DCC32.EXE`, `i386-win32`)  
**Static Import Footprint:** `Windows` + `SysUtils` only (**zero** VCL/Classes dependency; Vista+ `SRWLOCK` resolved dynamically from `kernel32.dll`)  
**Audit Reference:** Phase 0 of [`docs/SCRIPT_VM_X64_AUDIT.md`](../SCRIPT_VM_X64_AUDIT.md) (§3.3 "The 32-Bit Object Handle Crisis")

---

## 1. Problem Statement & Overview

Across Cossacks 3's `.script` codebase (`data/scripts/**/*.script`), community mods, and all **4,854** `XDScript*.pas` host callbacks, every engine object reference (`TXGameObject`, `TXPlayer`, `TOSWBaseGuiControl`, `TXStateMachine`, `TXBaseState`, `TXAIRegion`, `TXDecal`, `TXTrackNode`, `TXLODActor`, `TOSWParserStruct`, `TOSWLibMaterial`, `TXResults`/`TXQueries`, `TStream`, and raw pointers) is passed through a **32-bit signed `Integer`** handle ABI.

On 32-bit Windows, Cossacks 3 cast raw 32-bit object pointers directly to/from `Integer`. On 64-bit Windows (`cossacks64.exe`), ASLR places heap allocations above `4 GiB` (`> $FFFFFFFF`), so truncating a 64-bit `TObject` or `Pointer` into a 32-bit `Integer` immediately destroys the upper 32 bits and causes fatal Access Violations. Widening script `Integer` to 64-bit is not viable because it breaks all 4,854 `XDScript*.pas` `stdcall` signatures, binary savegame layouts (`SaveStreamTypeBase`), and script `sizeof(integer)` assumptions.

`XScriptHandleTable` solves this cleanly with a fast, thread-safe **31-bit generational handle registry** (`TScriptHandleTable`) that:

1. Maps arbitrary 64-bit (or 32-bit) pointers bijectively to strictly positive 31-bit `Int32` handles (`1 .. $7FFFFFFF`).
2. Preserves **100% of Cossacks 3's existing sentinel handle encodings** (`0`, `-1 .. -4`, and `$8000xxxx` `TGroupHandle`).
3. Provides **O(1)** forward lookups (`ResolveHandle` / `ResolveObject`), **O(1)** reverse lookups (`GetOrRegisterHandle` / `FindHandle`), and **O(1)** amortized unregistrations (`UnregisterPointer` / `UnregisterHandle`).
4. Detects and rejects stale/dangling handles automatically via 11-bit generation counters — eliminating raw-pointer Access Violations and replacing Delphi 7's `FastMM4.DetectClassInstance` safely on Win64.

---

## 2. 31-Bit Handle Layout & Sentinel Preservation

Every handle is a strictly 32-bit signed integer (`TScriptHandle = Int32`), partitioned into bit fields that **never** set bit 31:

```text
 31  30                 20 19                                  0
+---+---------------------+-------------------------------------+
| 0 | Generation (11-bit) |        Slot Index (20-bit)          |
+---+---------------------+-------------------------------------+
  ^      1 .. 2,047                  1 .. 1,048,575
  |     ($001 .. $7FF)             ($00001 .. $FFFFF)
  +-- Always 0 -> Handle is ALWAYS > 0 ($00100001 .. $7FFFFFFF)
```

| Field | Bits | Range | Notes |
|---|---:|---|---|
| **Sign bit** | `31` | Always `0` | Guarantees `IsObjectHandle(H) = (H > 0)` |
| **Generation** | `20..30` (11 bits) | `1 .. 2,047` (`$001 .. $7FF`) | `0` is never allocated; wraps `2,047 -> 1` |
| **Slot Index** | `0..19` (20 bits) | `1 .. 1,048,575` (`$00001 .. $FFFFF`) | Slot `0` is permanently reserved (`nil`) |

### Preserved Cossacks 3 Sentinel Values

Because allocated object handles are strictly in `$00100001 .. $7FFFFFFF` (`Handle > 0`), **zero** collision is possible with any existing Cossacks 3 special handle:

| Value / Pattern | Constant / Helper | Cossacks 3 Meaning | Table Behavior |
|---|---|---|---|
| `0` | `SCRIPT_HANDLE_NIL` / `IsNullHandle` | `nil` / invalid object | `GetOrRegisterHandle(nil) = 0`; `ResolveHandle(0) = nil` |
| `-1` | `SCRIPT_HANDLE_GUI_BOTTOM` / `IsGuiLayerSentinel` | `FProject.GetGuiBaseControl.FBottomLayer` | Never allocated; `ResolveHandle(-1) = nil` |
| `-2` | `SCRIPT_HANDLE_GUI_INPUT` / `IsGuiLayerSentinel` | `FProject.GetGuiBaseControl.FInputLayer` | Never allocated; `ResolveHandle(-2) = nil` |
| `-3` | `SCRIPT_HANDLE_GUI_TOP` / `IsGuiLayerSentinel` | `FProject.GetGuiBaseControl.FTopLayer` | Never allocated; `ResolveHandle(-3) = nil` |
| `-4` | `SCRIPT_HANDLE_GUI_ROOT` / `IsGuiLayerSentinel` | `FProject.GetGuiBaseControl` | Never allocated; `ResolveHandle(-4) = nil` |
| `$80008000` mask (`< 0`) | `SCRIPT_GROUP_HANDLE_MASK` / `IsGroupHandle` | `TGroupHandle` (`[playerIdx or $8000, groupIdx or $8000]`) | Bit 31 is always `1` (`< 0`); never allocated; `ResolveHandle = nil` |
| Positive with `Gen = 0` or `Slot = 0` | `PackScriptHandle` guard | Unallocated / forged handle | Safely rejected (`ResolveHandle = nil`) |

---

## 3. Architecture & Performance Design

### 3.1 Forward Array (`Handle -> Pointer`)
- Backed by a contiguous dynamic array `FSlots: array of TScriptHandleSlot` (`16` bytes/slot on Win64, `12` bytes/slot on Win32; grows by powers of 2 from `4,096` up to `1,048,576` entries).
- `ResolveHandle(H)` rejects `H <= 0` in one branch, extracts `SlotIdx` and `Gen` via bitmask + shift, bounds-checks `SlotIdx < FSlotCapacity`, verifies `SCRIPT_SLOT_FLAG_ALIVE` and `FSlots[SlotIdx].Gen = Gen`, and returns `FSlots[SlotIdx].Ptr`.
- **FIFO Free List (`FFreeHead` / `FFreeTail`):** Freed slots are recycled in FIFO order via an intrusive `NextFree` link inside `TScriptHandleSlot` (zero extra heap allocations). FIFO reuse maximizes elapsed time before a slot index is reused, multiplying effective protection against 11-bit generation wraparound.
- **Immediate Stale Invalidation:** `UnregisterPointer`, `UnregisterHandle`, and `Clear` clear `Ptr`/`Flags` and increment `Gen` (`1..2047`) **immediately** on release — so stale handles are rejected both while the slot sits on the free list and after the slot is reused for a new object.

### 3.2 Reverse Open-Addressed Hash Table (`Pointer -> Handle`)
- Guarantees a strict bijection: repeated calls to `GetOrRegisterHandle(Ptr)` or `RegisterObject(Obj)` for the same live pointer always return the exact same 31-bit handle.
- Uses linear probing over power-of-2 `FHashBuckets` (`{ Key: Pointer; SlotIdx: LongWord }`, empty iff `SlotIdx = 0`), maintaining load factor `<= 62.5%` (~1.3 average probes).
- **Full-Avalanche Pointer Hashing:**
  - **Win64 (`CPUX86_64`):** SplitMix64 finalizer (`$BF58476D1CE4E5B9`, `$94D049BB133111EB`) mixing all 64 address bits — eliminates clustering on 16-byte aligned heap pointers and prevents aliasing between pointers sharing identical low 32 bits above 4 GiB.
  - **Win32 (`i386`):** Thomas Mueller bijective 32-bit hash (`$045D9F3B`).
- **Knuth Algorithm R Backward-Shift Deletion (Zero Tombstones):** Deleting an entry immediately repairs its linear-probe cluster in O(1) amortized time without leaving tombstones. Probe lengths never degrade over multi-hour matches with millions of unit spawns and deaths.

### 3.3 Thread Safety & Low-Latency Hot Paths
- **Dynamic `SRWLOCK`:** Resolves `InitializeSRWLock`, `AcquireSRWLockShared`, `ReleaseSRWLockShared`, `AcquireSRWLockExclusive`, and `ReleaseSRWLockExclusive` from `kernel32.dll` at runtime (zero load-time import dependency; automatic fallback to `TRTLCriticalSection` on pre-Vista OS).
- **Pure Read-Only Lookups:** `ResolveHandle`, `TryResolveHandle`, `TryResolveHandleEx`, `IsValidHandle`, and `FindHandle` acquire a **shared reader lock** and perform **zero shared memory writes** (no lookup counter increments under shared lock), allowing scalable concurrent reads across `TScriptThread` and worker threads without cache-line ping-pong.
- **Exception-Safe & `setjmp`-Free Fast Paths:** Non-allocating operations (`ResolveHandle`, `UnregisterPointer`, `UnregisterHandle`, and non-growing `GetOrRegisterHandle`) avoid unnecessary `try..finally` SEH/`setjmp` frame setup on FPC 3.2.2 Win64, while table growth (`SetLength`) remains protected by `try..finally` and `ResolveObject` runs `is ExpectedClass` **outside** the lock inside `try..except`.

### 3.4 Type-Safe `TObject` Isolation (Replacing `FastMM4.DetectClassInstance`)
- Slots registered through `RegisterObject(Obj)` carry `SCRIPT_SLOT_FLAG_OBJECT`.
- `ResolveObject(H, ExpectedClass)` requires both `ALIVE` and `OBJECT` flags plus matching generation before running `Obj is ExpectedClass`. Raw heap buffers registered via `GetOrRegisterHandle(Ptr)` cannot accidentally be dereferenced as `TObject` instances.
- `DetectObjectClass(H)` returns `Obj.ClassType` safely for live registered objects and `nil` for stale, invalid, sentinel, or non-object handles — providing a clean, portable replacement for `FastMM4.DetectClassInstance` (`XDMScript.pas:1134,1279`).

---

## 4. Public API Reference

### Handle Classification & Bit Helpers
- `IsObjectHandle(Handle: TScriptHandle): Boolean` — `True` iff `Handle > 0`.
- `IsNullHandle(Handle: TScriptHandle): Boolean` — `True` iff `Handle = 0`.
- `IsSentinelHandle(Handle: TScriptHandle): Boolean` — `True` iff `Handle < 0`.
- `IsGuiLayerSentinel(Handle: TScriptHandle): Boolean` — `True` iff `Handle in [-4..-1]`.
- `IsGroupHandle(Handle: TScriptHandle): Boolean` — `True` iff `(LongWord(Handle) and $80008000) = $80008000`.
- `ExtractHandleSlot(Handle: TScriptHandle): LongWord` — extracts 20-bit slot index (`0` if `Handle <= 0`).
- `ExtractHandleGeneration(Handle: TScriptHandle): Word` — extracts 11-bit generation (`0` if `Handle <= 0`).
- `PackScriptHandle(SlotIdx: LongWord; Generation: Word): TScriptHandle` — encodes valid `(SlotIdx, Generation)` or returns `0`.

### `TScriptHandleTable` Methods
- `Create(InitialCapacity: LongWord = 4096; AThreadSafe: Boolean = True)`
- `GetOrRegisterHandle(Ptr: Pointer; Tag: Byte = 0): TScriptHandle`
- `FindHandle(Ptr: Pointer): TScriptHandle`
- `ResolveHandle(Handle: TScriptHandle): Pointer`
- `TryResolveHandle(Handle: TScriptHandle; out Ptr: Pointer): Boolean`
- `TryResolveHandleEx(Handle: TScriptHandle; out Ptr: Pointer; out Tag: Byte; out IsObject: Boolean): Boolean`
- `IsValidHandle(Handle: TScriptHandle): Boolean`
- `UnregisterPointer(Ptr: Pointer): Boolean`
- `UnregisterHandle(Handle: TScriptHandle): Boolean`
- `RegisterObject(Obj: TObject; Tag: Byte = 0): TScriptHandle`
- `ResolveObject(Handle: TScriptHandle; ExpectedClass: TClass = nil): TObject`
- `DetectObjectClass(Handle: TScriptHandle): TClass`
- `UnregisterObject(Obj: TObject): Boolean`
- `Clear` / `Reserve(MinCapacity: LongWord)` / `GetStats: TScriptHandleTableStats`

### Global Singleton Wrappers
- `GlobalScriptHandleTable: TScriptHandleTable`
- `ScriptPtrToHandle(Ptr: Pointer; Tag: Byte = 0): TScriptHandle`
- `ScriptHandleToPtr(Handle: TScriptHandle): Pointer`
- `ScriptObjToHandle(Obj: TObject; Tag: Byte = 0): TScriptHandle`
- `ScriptHandleToObj(Handle: TScriptHandle; ExpectedClass: TClass = nil): TObject`
- `ScriptDetectClass(Handle: TScriptHandle): TClass`
- `ScriptUnregisterPtr(Ptr: Pointer): Boolean`
- `ScriptUnregisterObj(Obj: TObject): Boolean`
- `ScriptUnregisterHandle(Handle: TScriptHandle): Boolean`

### Self-Test & Benchmark
- `RunScriptHandleTableSelfTest(out SummaryReport: string): Boolean`
- `RunScriptHandleTableSelfTest(out SummaryReport: string; out BenchResult: TScriptHandleBenchmarkResult): Boolean`

---

## 5. Engine Integration Guide (Phase 0 Wiring)

### 5.1 Replacing `XDMScript.Get*ByHandle` & `GetDetectClassInstance`

```pascal
uses
  XScriptHandleTable;

function TXDMScript.GetGameObjectByHandle(Handle: PtrInt): TXGameObject;
begin
  Result := TXGameObject(ScriptHandleToObj(TScriptHandle(Handle), TXGameObject));
end;

function TXDMScript.GetElementByHandle(Handle: PtrInt): TOSWBaseGuiControl;
begin
  case TScriptHandle(Handle) of
    SCRIPT_HANDLE_NIL:        Result := nil;
    SCRIPT_HANDLE_GUI_BOTTOM: Result := FProject.GetGuiBaseControl.FBottomLayer;
    SCRIPT_HANDLE_GUI_INPUT:  Result := FProject.GetGuiBaseControl.FInputLayer;
    SCRIPT_HANDLE_GUI_TOP:    Result := FProject.GetGuiBaseControl.FTopLayer;
    SCRIPT_HANDLE_GUI_ROOT:   Result := FProject.GetGuiBaseControl;
  else
    Result := TOSWBaseGuiControl(
      ScriptHandleToObj(TScriptHandle(Handle), TOSWBaseGuiControl));
  end;
end;

function TXDMScript.GetDetectClassInstance(Handle: PtrInt): TClass;
begin
  Result := ScriptDetectClass(TScriptHandle(Handle));
end;
```

### 5.2 Returning Handles from `XDScript*.pas` & Destructor Invalidation

```pascal
{ Returning an object handle to .script (replaces Result := PtrInt(Obj)): }
function DScriptGetPlayerByIndex(Index: Integer): Integer; stdcall;
begin
  Result := ScriptObjToHandle(gProject.FPlayers.GetPlayer(Index));
end;

{ Raw pointer round-tripping (XDScriptStateMachine.pas): }
function DScriptPointerToAddr(const p: Pointer): Integer; stdcall;
begin
  Result := ScriptPtrToHandle(p);
end;

function DScriptAddrToPointer(const addr: Integer): Pointer; stdcall;
begin
  Result := ScriptHandleToPtr(addr);
end;

{ Destructor hook (e.g. TXGameObject.Destroy, TOSWBaseGuiControl.Destroy): }
destructor TXGameObject.Destroy;
begin
  ScriptUnregisterObj(Self);
  inherited Destroy;
end;
```

---

## 6. Verification & Benchmark Results

Verified cleanly on **both** target compilers and executed live on 64-bit Windows (`SRWLock = True`, `14 passed, 0 failed`):

### Compiler Diagnostics

| Target | Compiler | Errors | Warnings | Notes / Hints |
|---|---|---:|---:|---:|
| **Win64 (`x86_64-win64`)** | FPC 3.2.2 (`tools/build_win64.py`, `-O2`) | `0` | `0` | `0` |
| **Win32 (`i386-win32`)** | Delphi 7.1 (`DCC32.EXE`, `-$O+ -W+ -H+`) | `0` | `0` | `0` |

### Self-Test Coverage (14 / 14 Passed on Both Win64 and Win32)
1. `ABI.HandleSize32Bit` — confirms `SizeOf(TScriptHandle) = 4` alongside 8-byte (Win64) and 4-byte (Win32) pointers.
2. `Sentinel.NilZero` — confirms `0 <-> nil` preservation.
3. `Sentinel.GuiLayersNeg1ToNeg4` — confirms `-1..-4` are never allocated and safely rejected.
4. `Sentinel.GroupHandleBit31` — confirms `$8000xxxx` negative `TGroupHandle` bit patterns never collide.
5. `Sentinel.InvalidPositivePatterns` — confirms `Gen=0`, `Slot=0`, and out-of-range positive values are rejected.
6. `Bijection.HighAddressRoundTrip` — confirms distinct 64-bit pointers above `4 GiB` with **identical low 32 bits** (`$0000000100000010` vs `$0000000200000010`) and high-bit Win32 LAA pointers (`$80000010`) map to distinct positive 31-bit handles and round-trip losslessly.
7. `Objects.TypeSafeResolveAndIsolation` — confirms subclass checks, `DetectObjectClass`, raw-to-object upgrade preserving the exact handle, and raw-pointer isolation from `ResolveObject`.
8. `Objects.UnregisterInvalidatesStale` — confirms immediate invalidation and idempotent double-unregister (`False`).
9. `Lifecycle.ClearBumpsGenerations` — confirms `Clear` invalidates pre-clear handles and bumps generations on reuse.
10. `Generations.Wraparound2047To1` — runs `2,100` consecutive register/unregister cycles on Slot 1, verifying generation `2,047 -> 1` wraparound with zero negative handles and 100% stale rejection.
11. `HashTable.BackwardShiftChurn10k` — registers 10,000 pointers, deletes 5,000 odd entries (mixed `UnregisterPointer`/`UnregisterHandle`), verifies intact even entries, and re-registers 5,000 new pointers with generation bump.
12. `Concurrency.MultiThreadStress` — 4 concurrent OS threads performing 4,000 register/resolve/unregister cycles each interleaved with shared-table reads (`0` errors, `SRWLock = True`).
13. `Benchmark.100kScaleAndO1Latency` — 100,000 organic registrations, 100,000 reverse lookups, 100,000 forward lookups at `N = 1,000` vs `N = 100,000`, 100,000 unregistrations, and 100,000 stale rejections.
14. `Global.SingletonWrappers` — verifies `GlobalScriptHandleTable` and `Script*` wrapper functions.

### Measured 100,000-Handle Throughput & O(1) Latency

| Operation (Thread-Safe, `SRWLock = True`) | Win64 (`ppcx64 3.2.2 -O2`) | Win32 (`DCC32.EXE -$O+`) |
|---|---:|---:|
| **Register 100k (organic growth `4k -> 100k`)** | `80.03 ns/op` (`8.00 ms`) | `79.26 ns/op` (`7.93 ms`) |
| **Reverse Map (`GetOrRegisterHandle` hit, 100k)** | `30.64 ns/op` (~32.6M/s) | `24.87 ns/op` (~40.2M/s) |
| **Forward Lookup (`ResolveHandle`, `N = 1,000`)** | `12.91 ns/op` (~77.5M/s) | `13.90 ns/op` (~71.9M/s) |
| **Forward Lookup (`ResolveHandle`, `N = 100,000`)** | `12.17 ns/op` (~82.2M/s) | `13.76 ns/op` (~72.7M/s) |
| **Unregister (`UnregisterPointer`, 100k)** | `44.69 ns/op` (~22.4M/s) | `35.05 ns/op` (~28.5M/s) |
| **Stale-Handle Rejection (`ResolveHandle`, 100k)** | `11.78 ns/op` (~84.9M/s) | `13.62 ns/op` (~73.4M/s) |

Notice that scaling the live table by **100×** (from `1,000` to `100,000` live handles) keeps `ResolveHandle` flat at **~12–14 ns/op** on both architectures — confirming true **O(1)** lookup latency.
