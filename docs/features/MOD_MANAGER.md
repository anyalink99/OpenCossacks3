# Modern Mod Manager: Manifest, Load-Order & VFS Conflict Resolver

`src/engine_ext/XModManager.pas` introduces a deterministic, dependency-aware **Mod Manifest, Load-Order & File-Level Conflict Resolver** for Cossacks 3 (Act 2 — dual-compiled cleanly with **0 errors and 0 warnings** under both **FPC 3.2.2 `x86_64-win64`** and **Delphi 7.1 `DCC32.EXE` Win32**).

---

## 1. Vanilla `OSWMod.pas` vs. Modern `XModManager.pas`

Vanilla Cossacks 3 (`src/framework/OSWMod.pas`: `TOSWModLibrary`, `TOSWModLib`, `TOSWModDat`) discovers subdirectories under `mods/` via raw filesystem enumeration and resolves file overrides by scanning `FItems` backwards (`Count - 1 downto 0`, so **later index = higher priority**). While simple, the legacy system has several limitations:

| Capability | Vanilla `OSWMod.pas` | Modern `XModManager.pas` |
|---|---|---|
| Discovery order | Raw OS directory order (non-deterministic) | Deterministic canonical-ID sort + Kahn's topological sort |
| Manifest metadata | Steam Workshop fields only (`TOSWModDat`) | Modern `mod.ini` (`Id`, `Version`, `Requires`, `Conflicts`, `LoadAfter`, `MinEngineVersion`, `Enabled`) **+ full legacy fallback** |
| Dependency checking | None | Missing, disabled, and SemVer constraint checks (`>=`, `>`, `=`, `<=`, `<`) |
| Cycle detection | None | Exact closed cycle chain extraction (`alpha -> beta -> gamma -> alpha`) |
| Explicit conflicts | None | Symmetric deduplicated conflict reporting |
| File override visibility | Silent last-wins | `BuildVirtualFileIndex` maps every path -> winning mod + ordered overridden mods |
| VFS file lookup | `O(M * F)` linear `SameText` scan | `O(log N)` binary search over canonical sorted index |

`XModManager.pas` intentionally preserves vanilla's priority convention: **index `0` loads first (lowest priority) and index `N-1` loads last (highest priority)**, so resolved load orders map 1-to-1 onto `TOSWModLibrary.FItems`.

---

## 2. Manifest Formats (`mod.ini` & Legacy Directories)

### Modern `mod.ini`

Modern mods place a UTF-8/ASCII `mod.ini` file in their mod root directory. Standard `[Mod]` (or `[Manifest]` / `[Metadata]` / `[Dependencies]` / top-level) keys and `#` / `;` / `//` comments are supported:

```ini
[Mod]
Id = com.c3.better_economy
Name = Better Economy
Version = 1.4.2
Author = CossacksModder
Description = Rebalances peasant gather rates and market exchange curves.
MinEngineVersion = 2.0.0
Requires = core_lib >= 1.0.0, shared_ui
Conflicts = hardcore_economy
LoadAfter = community_patch
Enabled = true
```

#### Field Reference

| Key | Type | Default | Semantics |
|---|---|---|---|
| `Id` | Canonical ID | Sanitized folder name | Normalized to lowercase `[a-z0-9._-]`; uniquely identifies the mod |
| `Name` | String | Folder name | Human-readable display title |
| `Version` | SemVer | `0.0.0` | `Major.Minor.Patch` (leading `v` and short `Major.Minor` accepted) |
| `Author` | String | `""` | Mod author (falls back to `Steam:<ownersteamid>` for legacy Workshop mods) |
| `Description` | String | `""` | Optional mod summary |
| `MinEngineVersion` | SemVer | `0.0.0` | Minimum engine version required; fails resolution if engine is older |
| `Requires` | Comma/semicolon list | Empty | Hard dependencies with optional SemVer constraint (`mod_a`, `mod_b >= 1.2.0`) |
| `Conflicts` | Comma/semicolon list | Empty | Incompatible mod IDs; fails resolution if both mods are enabled |
| `LoadAfter` | Comma/semicolon list | Empty | Soft load-order hints; enforced only if the target mod is installed and enabled |
| `Enabled` | Boolean | `true` | Accepts `true`/`false`, `1`/`0`, `yes`/`no`, `on`/`off` |

`Requires`, `Conflicts`, and `LoadAfter` can be comma/semicolon-separated on one line **or** repeated across multiple lines.

### Legacy Cossacks 3 Compatibility

1. **Legacy Steam Workshop `mod.ini` (`TOSWParserEx` format)**:
   Files containing `section.begin` / `section.end`, `publishedfileid`, `ownersteamid`, `title`, and `description : struct.begin ... struct.end` are parsed automatically, populating `Name`, `PublishedFileId`, `Author`, and `Description` with `IsLegacy = True`.
2. **Bare Legacy Mod Directories (no `mod.ini`)**:
   Any subdirectory under `mods/` without a `mod.ini` is synthesized cleanly from its folder name (`Id := NormalizeModId(FolderName)`, `Name := FolderName`, `Version := 0.0.0`, `Enabled := True`, `IsLegacy := True`) and its game files are still indexed in the VFS.

---

## 3. Semantic Versioning (`TModSemVer`)

`TModSemVer` represents a non-negative `Major.Minor.Patch` triple with a `Valid: Boolean` flag:

- `TryParseSemVer('1.10.2', V)` parses strict decimal components (rejects negative numbers, non-digits, empty strings, and 4-component strings like `1.2.3.4`; accepts optional leading `v` and short forms `2` -> `2.0.0`, `1.2` -> `1.2.0`).
- `CompareSemVer(A, B)` returns `-1`, `0`, or `+1` using numeric comparison (`1.2.3 < 1.10.0 < 2.0.0`).
- `SemVerSatisfies(Actual, Target, Op)` evaluates `vcoAny`, `vcoEq` (`=` / `==`), `vcoGte` (`>=`), `vcoGt` (`>`), `vcoLte` (`<=`), and `vcoLt` (`<`).

---

## 4. Deterministic Load-Order Resolution

`TModManager.ResolveLoadOrder` (and standalone `ResolveModLoadOrder`) computes a deterministic load order over all enabled mods:

1. **Canonical Vertex Ordering**: All enabled mods are deduplicated by canonical lowercase `Id` (emitting `mdkDuplicateId` on collision) and sorted by canonical `Id`.
2. **Validation & Graph Construction**:
   - **Engine compatibility**: Checks `EngineVersion >= MinEngineVersion` (`mdkEngineTooOld`).
   - **Hard dependencies (`Requires`)**:
     - Not installed -> `mdkMissingDependency`
     - Installed but disabled -> `mdkDisabledDependency`
     - Enabled but fails version constraint -> `mdkVersionMismatch`
     - Adds directed edge `Dependency -> Dependent` (dependency loads first, dependent overrides it).
   - **Soft hints (`LoadAfter`)**: If target mod is enabled, adds edge `Target -> Mod`. Missing or disabled `LoadAfter` targets never cause errors.
   - **Explicit conflicts (`Conflicts`)**: Checked symmetrically across enabled mods and deduplicated per unordered pair `{A, B}` (`mdkConflict`).
3. **Kahn's Topological Sort**:
   - Repeatedly selects the ready vertex (`InDegree = 0`) with the lexicographically smallest canonical `Id`.
   - Because vertex indices are sorted by canonical `Id`, the resulting load order is **100% deterministic and completely independent of disk enumeration or registration order**.
4. **Cycle Detection**:
   - If fewer than `N` enabled mods are emitted by Kahn's loop, a 3-color DFS over the remaining `InDegree > 0` subgraph extracts a closed elementary cycle (e.g., `alpha -> beta -> gamma -> alpha`), populating `Result.CycleModIds` and emitting `mdkCycle`.

---

## 5. File-Level VFS Overlay & Override Conflict Detector

`BuildVirtualFileIndex(LoadOrder, RescanDisk)` walks enabled mods in resolved load order (`0 .. N-1`), collecting all relative paths (excluding `mod.ini` and disabled mods):

1. Every path is normalized via `NormalizeVirtualPath` (converting `\` to `/`, stripping leading `./` or `/`, collapsing duplicate slashes, and lowercasing for case-insensitive Windows/Cossacks 3 matching).
2. All `(RelativePath, OrderPos)` candidates are sorted via a deterministic `O(F log F)` merge sort and coalesced in a single pass:
   - The **last** mod in load order (highest `OrderPos`) becomes `WinningModId` / `WinningFullPath`.
   - Every distinct earlier mod that also supplied that file is recorded in `OverriddenModIds` (in exact load order), setting `HasOverrideConflict := True`.
3. `FindVirtualFile(Vfs, 'DATA\Scripts\Lib\Unit.Script', Entry)` performs an `O(log N)` binary search returning the winning mod and full override chain.
4. `GetOverrideConflicts(Vfs)` returns only the files modified by two or more enabled mods, and `FormatVirtualFileReport(Vfs)` produces an actionable modder diagnostic:

```text
VFS Index: 3 file(s), 1 override conflict(s)
  [OVERRIDE] data/scripts/lib/unit.script -> winner: final_hotfix (overrides: base_scripts, balance_override)
```

---

## 6. Usage Example

```pascal
uses
  SysUtils, XModManager;

var
  Mgr: TModManager;
  Order: TModLoadOrderResult;
  Vfs: TVirtualFileIndex;
  Entry: TVirtualFileEntry;
begin
  Mgr := TModManager.Create(MakeSemVer(2, 0, 0));
  try
    Mgr.DiscoverModsInDirectory('mods');
    Order := Mgr.ResolveLoadOrder;
    WriteLn(FormatLoadOrderReport(Order));

    if Order.Success then
    begin
      Vfs := Mgr.BuildVirtualFileIndex(Order, False);
      WriteLn(FormatVirtualFileReport(Vfs));

      if FindVirtualFile(Vfs, 'data/scripts/lib/unit.script', Entry) then
        WriteLn('Resolved unit.script -> ', Entry.WinningFullPath);
    end;
  finally
    Mgr.Free;
  end;
end;
```

---

## 7. Built-In Self-Test & Dual-Compiler Verification

`RunModManagerSelfTest(Report)` exercises 24 automated checks covering:
- SemVer parsing (`1.2.3`, `v1.10.0`, `2.0`), numeric ordering, constraint operators, and malformed input rejection.
- Modern `mod.ini`, legacy Cossacks 3 `TOSWParserEx` `mod.ini`, and bare legacy directory discovery.
- Order-independent deterministic Kahn's topological sort (forward vs. scrambled registration).
- 3-node cycle and self-loop cycle rejection with closed cycle chain extraction.
- Missing dependency, disabled dependency, SemVer mismatch, engine version incompatibility, duplicate ID, and symmetric explicit conflict detection.
- End-to-end on-disk directory discovery + VFS overlay & 2-way / 3-way file override conflict reporting (creating and cleaning up an isolated temp directory).

### Verification Commands

```powershell
# FPC 3.2.2 x86_64-win64 unit check (0 errors, 0 warnings)
python tools/build_win64.py --out-dir .local/build_win64_modmgr --clean src/engine_ext/XModManager.pas

# Delphi 7.1 Win32 unit check (0 errors, 0 warnings, 0 hints)
decomp\recovered\tools\Delphi71\bin\DCC32.EXE -B '-$O+' '-$R-' '-$Q-' '-$B-' '-$C-' -W+ -H+ `
  -U"decomp\recovered\tools\Delphi71\lib;src\engine_ext" `
  -I"decomp\recovered\tools\Delphi71\lib;src\engine_ext" `
  -N".local\build_win32_modmgr\dcu" src\engine_ext\XModManager.pas
```
