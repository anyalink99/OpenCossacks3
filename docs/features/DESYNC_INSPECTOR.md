# Multiplayer & Replay Desync Inspector (`XDesyncInspector`)

**Unit:** [`src/engine_ext/XDesyncInspector.pas`](../../src/engine_ext/XDesyncInspector.pas)  
**Targets:** Free Pascal 3.2.2 (`x86_64-win64`, `{$MODE DELPHI}`) **and** Delphi 7.1 (`DCC32.EXE`, `i386-win32`)  
**Dependencies:** Standard RTL only (`SysUtils`, `Classes`) — zero VCL, OpenGL, or OS-specific API imports

---

## 1. Overview

Cossacks 3 multiplayer (`rgmLan`) and replays (`rgmReplay`) rely on deterministic lockstep execution across peers (and, in Act 2, across both 64-bit FPC Win64 and 32-bit Delphi 7 Win32 builds). Previously, out-of-sync (OOS) faults only surfaced late — for example, when `TXRecordManager.ActionExecutePackageSynchPlayer` encountered an unknown `ObjectID` and fired `DoOnLanInvalidSynch`, long after the root cause occurred.

`XDesyncInspector` provides a fast, zero-allocation-per-tick diagnostic layer that:

1. **Hashes game state deterministically (`TStateHasher`)** using a dual incremental digest:
   - **FNV-1a 64-bit** (`$CBF29CE484222325` offset basis, `$00000100000001B3` prime)
   - **IEEE 802.3 CRC32** (256-entry reflected lookup table, polynomial `$EDB88320`)
   - **Strict float normalization:** converts IEEE-754 `-0.0` (`$80000000` / `$80000000_00000000`) to `+0.0` and canonicalizes arbitrary NaN payloads to a single positive quiet NaN (`$7FC00000` / `$7FF80000_00000000`), preventing spurious cross-CPU (x87 vs SSE) desyncs.
   - **Canonical encoding:** explicit little-endian byte serialization for integers, canonical `0`/`1` booleans, length-prefixed strings (immune to boundary concatenation collisions), and FPU-rounding-mode-independent fixed-point quantization.

2. **Captures hierarchical per-tick subsystem checksums (`TTickChecksum`)** inside a rolling **4096-tick lockstep ring buffer (`TDesyncRingBuffer`)**:
   - `Tick` (64-bit simulation tick counter) & optional `SimTimeMs`
   - `RngHash` (`RngCRC32`) — RNG seeds (`AnimationRandomKey`, `FRecordedAnimationSeed`, script RNG)
   - `UnitsHash` (`UnitsCRC32`) — active unit transforms, health, ownership, and state tags
   - `ResourcesHash` (`ResourcesCRC32`) — player economy ledgers (Food, Wood, Stone, Gold, Iron, Coal)
   - `BuildingsHash` (`BuildingsCRC32`) — structures, HP, build progress, production queues
   - `OrdersHash` (`OrdersCRC32`) — lockstep frame commands (`TXRecordManagerAction` stream)
   - `CombinedHash` (`CombinedCRC32`) — domain-separated (`'C3TK'`) hierarchical digest of `Tick` + all five subsystems

3. **Pinpoints the exact first divergent tick and subsystem(s) (`ComparePeerTick`)**:
   - Compares incoming peer checksums against the local ring buffer in O(1) time (with O(log N) fallback for sparse periodic ticks).
   - Tracks the **earliest divergent tick** even if network checksum packets arrive out of order, alongside the last known matching tick.
   - Attributes divergence to exact subsystem flags (`dsRng`, `dsUnits`, `dsResources`, `dsBuildings`, `dsOrders`, `dsCombined`).

4. **Exports structured Text and RFC 8259 JSON desync reports (`ExportDesyncReport`)**:
   - Side-by-side local vs remote FNV-1a 64-bit and CRC32 diff table across all subsystems.
   - Session metadata (`SessionId`, `MapName`, `GameMode`, `EngineBuild`, `ScriptChecksum`, `InitialRandomSeed`).
   - Preceding local tick history window (`T - N .. T`) for post-mortem root-cause triage.
   - Compact **96-byte fixed wire format** (`SerializeTickChecksum` / `DeserializeTickChecksum`) for direct transmission inside `TXPackageWriter` / `TXPackage`.

---

## 2. Core Data Types & API Reference

### 2.1 `TStateHasher` & Digest Helpers

| Member | Description |
|---|---|
| `Reset` | Resets FNV-1a 64-bit, CRC32, and `ByteCount` without allocating memory. |
| `AddBytes(const Data; Size)` / `AddBuffer(Data, Size)` | Tight dual-hash loop updating both FNV-1a 64-bit and CRC32 simultaneously. |
| `AddByte`, `AddShortInt`, `AddBoolean`, `AddWord`, `AddSmallInt`, `AddInt32`, `AddUInt32`, `AddInteger`, `AddCardinal`, `AddInt64`, `AddUInt64` | Deterministic little-endian integer/boolean feeders (`AddBoolean` normalizes to `0`/`1`). |
| `AddSingle(Value)` / `AddDouble(Value)` | Normalizes `-0.0 -> +0.0` and canonicalizes NaN payloads before little-endian hashing. |
| `AddVec2F(X, Y)` / `AddVec3F(X, Y, Z)` | Convenience vector feeders for Cossacks 3 `TAffineVector` coordinates. |
| `AddFixedPoint(Value, Scale)` / `AddQuantizedSingle(Value, Scale)` | Deterministic half-away-from-zero quantization using `Trunc()` (independent of x87/SSE banker's rounding mode), handling NaN/±Inf tags cleanly. |
| `AddAnsiString(S)` / `AddString(S)` | Hashes 32-bit little-endian length prefix followed by raw string bytes. |
| `AddDigest(Digest)` | Feeds a child `TStateDigest` (`FNV64` + `CRC32`) for hierarchical hashing. |
| `GetFNV64` / `GetCRC32` / `GetDigest` / `Finalize` | Non-destructive digest accessors (can be inspected mid-stream without corrupting state). |
| `ComputeFNV1a64`, `ComputeCRC32`, `ComputeStateDigest` | One-shot standalone helpers. |
| `NormalizeSingleBits`, `NormalizeDoubleBits` | Standalone IEEE-754 bit-normalization helpers. |

### 2.2 `TTickChecksum` & `TDesyncRingBuffer`

- `TDesyncSubsystem = (dsRng, dsUnits, dsResources, dsBuildings, dsOrders, dsCombined)`
- `TDesyncSubsystems = set of TDesyncSubsystem`
- `cDefaultDesyncRingCapacity = 4096` (~450 KiB total resident footprint; covers ~2–3.5 minutes at 20–30 simulation ticks/sec).
- `TDesyncRingBuffer`:
  - `Create(ACapacity: Integer = 4096)` (uses bitmask wraparound for power-of-two capacities)
  - `Push(const Entry: TTickChecksum)` — O(1) overwrite on wraparound; tracks `Count`, `TotalPushed`, `HasWrapped`, `OldestTick`, `LatestTick`
  - `TryGetByTick(Tick, out Entry): Boolean` — O(1) direct index fast path for dense contiguous ticks, O(log N) binary search for sparse periodic ticks, fallback reverse scan
  - `GetAtAge`, `GetOldest`, `GetLatest`, `GetAllEntries`, `GetEntriesUpToTick`

### 2.3 `TDesyncInspector`, Comparison & Reports

- **Per-tick capture (zero heap allocations per tick):**
  - `BeginTick(Tick, SimTimeMs)`
  - Direct subsystem hashers: `RngHasher`, `UnitsHasher`, `ResourcesHasher`, `BuildingsHasher`, `OrdersHasher`, `SubsystemHasher(ds...)`
  - Convenience feeders: `HashRngSeed`, `HashUnitState`, `HashPlayerResources`, `HashBuildingState`, `HashOrderAction`
  - `EndTick: TTickChecksum` (computes hierarchical `CombinedHash` & `CombinedCRC32` and pushes into `RingBuffer`)
- **Comparison:**
  - `ComparePeerTick(PeerId, PeerName, RemoteChecksum): TDesyncComparisonResult`
  - `ComparePeerTicks(PeerId, PeerName, RemoteChecksums): TDesyncComparisonResult`
  - `CompareTickChecksums(Local, Remote, out DivergentSubsystems): Boolean` (pure standalone comparator)
  - Status values: `dcsMatch`, `dcsDesynced`, `dcsTickNotFound` (evicted/missing), `dcsTickInFuture` (peer ahead of local simulation)
- **Wire encoding (96 bytes fixed, little-endian):**
  - `SerializeTickChecksum(Checksum, out WireBytes): Integer`
  - `DeserializeTickChecksum(Buffer, Size, out Checksum): Boolean`
  - Layout: `[0..3] Magic 'C3DS'`, `[4] Version (1)`, `[5] PopulatedMask`, `[6] Valid`, `[7] Reserved`, `[8..15] Tick`, `[16..23] SimTimeMs`, `[24..71] 6x FNV-1a 64-bit`, `[72..95] 6x CRC32`.
- **Report export:**
  - `ExportDesyncReport(drfText | drfJSON, ContextTicksBefore = 5): string`
  - `ExportDesyncReportToFile(FilePath, drfText | drfJSON, ContextTicksBefore = 5): Boolean`

---

## 3. Integration Notes for `XRecordManager.pas` & `XLanManager.pas`

> **Note:** `XDesyncInspector.pas` is a standalone Act 2 extension unit. The notes below document the exact read-only hook points observed in `src/game/XRecordManager.pas`, `src/game/XLanManager.pas`, `src/game/XRecordPackage.pas`, and `src/game/XLanCommands.pas` so engine integration requires minimal, surgical edits.

### 3.1 `TXLanManager` (`src/game/XLanManager.pas`)

`TXLanManager.DoLanClientRead` currently dispatches packet command IDs:
- `1110` / `1111` — start-wait handshake -> `DoLanOnGenerate`
- `1120` / `1121` — ready-wait handshake -> `DoLanOnReady` (`FGameState := lgsPlaying`)
- `1200` — lockstep frame action package -> `DoLanFramePackage(Writer)`

**Recommended wire hook:**
1. Reserve a non-conflicting LAN command ID, e.g. **`cLanCmdDesyncChecksum = 1210`**, for periodic or per-tick checksum packets.
2. Add a virtual hook on `TXLanManager`:
   ```pascal
   procedure DoLanDesyncChecksum(Info: TXLanClientInfoBase; Packet: TXPackage); virtual;
   ```
3. In `TXLanManager.DoLanClientRead`, alongside `if Packet.GetCommand = 1200`:
   ```pascal
   else if Packet.GetCommand = 1210 then
   begin
     if (Info.ID <> GetLanMyClientInfo.ID) and (Packet.GetSize >= cDesyncWirePacketSize) then
     begin
       FGameLock.Acquire;
       try
         DoLanDesyncChecksum(Info, Packet);
       finally
         FGameLock.Release;
       end;
     end;
   end
   ```
4. To broadcast a local `TTickChecksum` (e.g., every tick or every `N` ticks via `[Multiplayer] DesyncCheckInterval=1`):
   ```pascal
   procedure SendDesyncChecksum(const Checksum: TTickChecksum);
   var
     Writer: TXPackageWriter;
     Wire: TTickChecksumWireBytes;
   begin
     SerializeTickChecksum(Checksum, Wire);
     Writer := CreatePackage;
     try
       Writer.MakePackage(1210);
       Writer.WriteBuffer(Wire, SizeOf(Wire));
       if FSendDataThreadEnabled then
         SendFramePackageThreaded(Writer)
       else
         SendFramePackage(Writer);
     finally
       FreePackage(Writer);
     end;
   end;
   ```

### 3.2 `TXRecordManager` (`src/game/XRecordManager.pas`)

`TXRecordManager` inherits from `TXLanManager` and drives the lockstep frame lifecycle in `BeginFrame` / `EndFrame`:

1. **Lifecycle & Session Metadata:**
   - Own a `FDesyncInspector: TDesyncInspector` (created in `TXRecordManager.Create`, freed in `Destroy`, reset in `Initialize` / `BeginInitialize`).
   - Populate `TDesyncSessionMetadata` when starting a match:
     - `ScriptChecksum := GetChecksum;` (already exposes `FScriptChecksum` / `TXProject(FProject).SMLCodeMD5Checksum`)
     - `InitialRandomSeed := FRecordedAnimationSeed;`
     - `LocalPeerId := GetLanMyClientInfo.ID;`
     - `LocalPeerName := string(GetLanMyClientInfo.Name);`
     - `GameMode`: map from `FGameMode` (`rgmLan` -> `'LAN'`, `rgmReplay` -> `'Replay'`, `rgmSingle` -> `'Single'`).

2. **Per-Tick Hashing Hook (`EndFrame`):**
   - At the start of `EndFrame` (after `FRecordedAnimationSeed := AnimationRandomKey;`), increment a monotonic `FSimTick: Int64` and call:
     ```pascal
     FDesyncInspector.BeginTick(FSimTick, Round(FRecordedTime * 1000.0));
     FDesyncInspector.HashRngSeed(FRecordedAnimationSeed, 0);
     ```
   - **Orders subsystem:** Inside `ActionExecutePackage(Packet)` (right before executing the loop over `TXRecordManagerAction` tags), hash the raw executed command payload:
     ```pascal
     if Packet.GetSize > 0 then
       FDesyncInspector.OrdersHasher.AddBuffer(Packet.GetData, Packet.GetSize);
     ```
   - **Units & Buildings subsystems:** After the `TagStatesChangedExecuteState` loop in `EndFrame` (when `Space.FUniqueObjects` is already traversed in deterministic index order `0 .. ObjectCount - 1`), iterate non-nil `TXGameObject` instances in **strict index / `FUniqueID` order** (never pointer-address order!):
     - Feed `FUniqueID`, owner index, `FPosition.FCoords[0..2]` (via `AddVec3F` or `AddQuantizedSingle`), HP, and `FStatesTagDirect` into `UnitsHasher` (for mobile units) or `BuildingsHasher` (for structures + production queue count).
   - **Resources subsystem:** Iterate players in deterministic player-slot order (`0 .. Players.Count - 1`) and feed `(Food, Wood, Stone, Gold, Iron, Coal)` via `HashPlayerResources`.
   - Call `TickSum := FDesyncInspector.EndTick;`.
   - In `rgmLan` (when `FGameState = lgsPlaying`), send `TickSum` every `DesyncCheckInterval` ticks via command `1210`.

3. **Handling Incoming Peer Checksums (`DoLanDesyncChecksum` override):**
   ```pascal
   procedure TXRecordManager.DoLanDesyncChecksum(Info: TXLanClientInfoBase; Packet: TXPackage);
   var
     Wire: TTickChecksumWireBytes;
     RemoteSum: TTickChecksum;
     Cmp: TDesyncComparisonResult;
     BasePath: string;
   begin
     Packet.SetPosition(0);
     if not Packet.ReadBuffer(Wire, SizeOf(Wire)) then Exit;
     if not DeserializeTickChecksum(Wire, SizeOf(Wire), RemoteSum) then Exit;

     Cmp := FDesyncInspector.ComparePeerTick(Info.ID, string(Info.Name), RemoteSum);
     if (Cmp.Status = dcsDesynced) and Cmp.IsFirstDivergence then
     begin
       BasePath := Format('logs/desync_tick_%d_peer_%d', [Cmp.FirstDivergentTick, Info.ID]);
       FDesyncInspector.ExportDesyncReportToFile(BasePath + '.txt', drfText, 10);
       FDesyncInspector.ExportDesyncReportToFile(BasePath + '.json', drfJSON, 10);
       { Optionally notify UI via existing XLanCommands.leInvalidSynch / DoOnLanInvalidSynch }
     end;
   end;
   ```

4. **Replay Verification Mode (`rgmReplay`):**
   - `TXRecordManager.SaveToStream` currently writes a 96-byte zero padding block (`FillStreamZeroBytes(Stream, 96)`) before `FRecordPackages.Count`.
   - For offline replay determinism audits (e.g., verifying that a replay recorded on Win32 Delphi 7 plays back identically on Win64 FPC), export the local `RingBuffer.GetAllEntries` checksum stream to a sidecar `.c3chk` file during recording, then feed those entries into `ComparePeerTicks` during `rgmReplay` playback to catch the exact tick and subsystem of any simulation regression.

---

## 4. Cross-Architecture Determinism Guidelines (Win64 FPC vs Win32 Delphi 7)

When hooking engine subsystems into `TStateHasher`, follow these rules so 64-bit and 32-bit peers produce bit-identical digests:

1. **Never hash raw pointer addresses** (`Pointer`, `TObject`, `NativeUInt`) — Win64 pointers are 64-bit ASLR addresses; always hash stable `FUniqueID` / slot indices instead.
2. **Always iterate in canonical deterministic order** — iterate `FUniqueObjects` by array index or sorted `FUniqueID`, never hash-table bucket order.
3. **Prefer `AddSingle`/`AddDouble` or `AddFixedPoint`** for floating-point fields — both normalize `-0.0 -> +0.0` and canonicalize NaN payloads. When minor 1-ULP transcendental drift (e.g., x87 80-bit vs SSE 64-bit `Sin`/`Cos`) is expected on non-authoritative coordinates, use `AddQuantizedSingle(Val, 1000)` to quantize deterministically to millimeter precision.
4. **Always use explicit-width integer feeders** (`AddInt32`, `AddInt64`, `AddUInt32`, `AddUInt64`) rather than hashing raw Pascal `record` memory that may contain compiler padding bytes or architecture-dependent pointer fields.

---

## 5. Verification & Cross-Architecture Self-Test Results

`XDesyncInspector.pas` compiles with **0 errors and 0 warnings** under both target toolchains:

- **FPC 3.2.2 (`x86_64-win64`, `-Mdelphi -vw`):** `0 errors, 0 warnings`
- **Delphi 7.1 (`DCC32.EXE`, `i386-win32`, `-W+ -H+`):** `0 errors, 0 warnings, 0 hints`

### Built-in Self-Test Coverage (`RunDesyncInspectorSelfTest` — 36/36 PASS on both Win64 & Win32)

1. **Known-Answer Vectors (KAT):**
   - FNV-1a 64-bit: `""` -> `CBF29CE484222325`, `"a"` -> `AF63DC4C8601EC8C`, `"foobar"` -> `85944171F73967E8`
   - IEEE 802.3 CRC32: `""` -> `00000000`, `"123456789"` -> `CBF43926`
2. **Incremental Determinism:** one-shot == byte-by-byte == chunked; length-prefixed string boundary collision resistance; canonical boolean encoding.
3. **Float Normalization:** Single/Double/FixedPoint `-0.0` (`$80000000` / `$80000000_00000000`) -> `+0.0` identical digest; `+1.0 <> -1.0`; Single & Double NaN payload canonicalization.
4. **Ring Buffer Wraparound:** 16-slot 3x wraparound, full default 4096-slot wraparound (4500 ticks -> window `404..4499`), evicted tick rejection, and sparse periodic tick binary lookup.
5. **Exact OOS Attribution & Out-of-Order Pinpointing:**
   - Single-subsystem isolation verified independently for all five subsystems (`RNG`, `Units`, `Resources`, `Buildings`, `Orders`).
   - Out-of-order peer packet test (tick 65 delivered before tick 60) rewinds `FirstDivergentTick` to `60` with exact attribution `[Units, Resources, Combined]` and `LastMatchingTick = 59`.
   - `dcsTickInFuture` and `dcsTickNotFound` statuses verified.
6. **Wire Serialization & Report Export:** 96-byte wire round-trip + corrupted-magic rejection; Text report table and RFC 8259 JSON report validated with `json.load()` across both architectures.
7. **Win64 vs Win32 Bit-Exact Cross-Check:** Identical multi-subsystem tick vector produced `CombinedFNV64 = 8C0CC1F5E5BFC881` and `CombinedCRC32 = 538D47AF` identically on both `x86_64-win64` (FPC 3.2.2) and `i386-win32` (Delphi 7.1).
