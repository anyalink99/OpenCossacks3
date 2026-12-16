# Act 1 Archive — 100.000000% DRM-Free `cossacks.exe` Recovery

**Status:** Complete & Frozen (15 December 2026)  
**Final Act 1 Commit:** `345abe47733ee8dde7489d6d2354fff280fafefb` (anchor & metrics finalized in `a09113252`)  
**Primary Result:** **`5,621,248 / 5,621,248 B` (`100.000000%`)** of the official DRM-free *Cossacks 3* (`2.0.0.1199`) Windows executable — **0 bytes remaining** across all game headers, code, data, imports, exports, read-only data, relocations, and resources.

Act 1 established a complete, cryptographically verifiable proof chain from human-readable Pascal/C sources and declarative data descriptions to the exact original executable. With Act 1 closed, active engineering has moved to **Act 2** (`src/`): a clean, standalone 32-bit/64-bit (`x86_64-win64`) open-source engine free from binary patches and legacy Delphi 7 constraints.

---

## 1. Frozen Reference Binaries & Cryptographic Anchor

Act 1 maintains two byte-verified reference images derived from the same `2.0.0.1199` build:

| Artifact | Path | Size | SHA-256 | Source Coverage | Role |
| --- | --- | ---: | --- | ---: | --- |
| **DRM-Free Target (Primary)** | `decomp/game-g/cossacks.exe` | `5,621,248 B` | `60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178` | **`5,621,248 / 5,621,248 B` (`100.000000%`)** | Official DRM-free release; 0 uncovered bytes |
| **Steam Baseline (Proof Input)** | `decomp/game/cossacks.exe` | `5,768,048 B` | `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040` | `5,621,248 / 5,768,048 B` (`97.454945%`) | Historical proof baseline pinned in `recovery/anchor.json` and `recovery/accepted.json` |

### Cryptographic Anchor Summary (`recovery/anchor.json`)

- **Pinned `base_rev`:** `345abe47733ee8dde7489d6d2354fff280fafefb`
- **Pinned `binary_sha256`:** `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040` (`5,768,048 B`)
- **Accepted Code Ledger (`recovery/accepted.json`):** `27,784` verified functions / **`3,813,214 B`** (`installed_pascal`, including Borland C++ 5.0/5.6 verified `zlib 1.0.4` & `IJG JPEG 6b` cores)
- **Source-Owned Data (`source_owned_data`):** **`1,808,034 B`** across **`452` installed data routes** (`440` legacy overlays + `12` declarative `data-layers`)
- **Total Physical Ownership Ranges:** `310,082` non-overlapping intervals
- **Compressed Per-Byte State Vector:** `48,676 B` zlib blob (`SHA-256: 2b3c2dd916b6041a7f55f9660e8f41652759b8935da2f105819ce386abbd3cf5`) encoding exact `(build_origin, source_availability)` nibbles for every byte `[0 .. 5,768,048)`

---

## 2. Per-Section Byte Ownership Breakdown

Every byte of the DRM-free executable `[0x00000000 .. 0x0055C600)` is accounted for with zero gaps and zero overlaps:

| Region / Section | Virtual Address | Virtual Size | File Offset | Raw Size | `installed_pascal` | `source_owned_data` | Uncovered |
| --- | :---: | ---: | :---: | ---: | ---: | ---: | ---: |
| **PE Headers** | `0x00400000` | `1,024 B` | `0x00000000` | `1,024 B` | `0 B` | `1,024 B` | `0 B` |
| **`CODE`** | `0x00401000` | `5,180,840 B` | `0x00000400` | `5,180,928 B` | `3,813,214 B` | `1,367,714 B` | `0 B` |
| **`DATA`** | `0x008F2000` | `44,580 B` | `0x004F1200` | `45,056 B` | `0 B` | `45,056 B` | `0 B` |
| **`BSS`** | `0x008FD000` | `36,977 B` | `0x004FC200` | `0 B` | `0 B` | `0 B` | `0 B` |
| **`.idata`** | `0x00907000` | `16,652 B` | `0x004FC200` | `16,896 B` | `0 B` | `16,896 B` | `0 B` |
| **`.edata`** | `0x0090C000` | `149 B` | `0x00500400` | `512 B` | `0 B` | `512 B` | `0 B` |
| **`.tls`** | `0x0090D000` | `44 B` | `0x00500600` | `0 B` | `0 B` | `0 B` | `0 B` |
| **`.rdata`** | `0x0090E000` | `24 B` | `0x00500600` | `512 B` | `0 B` | `512 B` | `0 B` |
| **`.reloc`** | `0x0090F000` | `248,196 B` | `0x00500800` | `248,320 B` | `0 B` | `248,320 B` | `0 B` |
| **`.rsrc`** | `0x0094C000` | `128,000 B` | `0x0053D200` | `128,000 B` | `0 B` | `128,000 B` | `0 B` |
| **DRM-Free Total** | — | — | `0x00000000..0x0055C600` | **`5,621,248 B`** | **`3,813,214 B`** | **`1,808,034 B`** | **`0 B`** |
| **`.bind` (SteamStub)** | `0x0096C000` | `146,800 B` | `0x0055C600` | `146,800 B` | `0 B` | `0 B` | `146,800 B` (excluded DRM wrapper) |
| **Full Steam File** | — | — | `0x00000000..0x00580370` | **`5,768,048 B`** | `3,813,214 B` | `1,808,034 B` | `146,800 B` (`.bind` only) |

---

## 3. Recovery Layer Architecture (`1,607` Layers + `12` `data-layers`)

Act 1 stores its complete proof manifest as a sharded, SHA-256-pinned structure under `decomp/recovered/`:

- **Manifest Index & Base:** `decomp/recovered/project-manifest.json` + `decomp/recovered/project-manifest/base.json` (packed/materialized by [`tools/project_manifest.py`](../tools/project_manifest.py)).
- **`1,607` Code Recovery Layers (`decomp/recovered/project-manifest/layers/*.json`):** Each shard binds verified Pascal/BASM/C functions (`27,784` unique bodies, `3,813,214 B`) with fresh `DCC32.EXE` / `BCC32.EXE` compilation, MAP bounds, full reachable CFG, ABI/relocation bindings, and exact `baseline_sha256` replay.
- **`12` Merge-Free Declarative `data-layers` (`decomp/recovered/project-manifest/data-layers/*.json`):** Introduced in Waves 3–4 (`decomp/toolchain/c3/data_layers.py`) to eliminate shared 64 KB `.asm` chunk merge conflicts and `prior_manifest` recursion. Together they closed the final **`+1,659 B`** (`451` atomic write records, `0` overlaps) from `5,619,589 B` (`99.970487%`) to **`5,621,248 B` (`100.000000%`)**:

| Data Layer (`decomp/recovered/project-manifest/data-layers/`) | Wave | Route | Writes | Bytes | Covered Artifacts |
| --- | :---: | --- | ---: | ---: | --- |
| `align-fill-data-layer-20261215.json` | 3 | `linker-alignment-fill` | 6 | 11 B | Delphi 7 linker code alignment fills |
| `cmw-data-layer-wave3-20261215.json` | 3 | `class-metadata-witness` | 17 | 68 B | `vmtInstanceSize` fields (17 classes) |
| `reloc-data-layer-20261215.json` | 3 | `relocation-data-layer` | 39 | 92 B | `.reloc` HIGHLOW entries, block sizes & padding |
| `wave4-align-final-20261215.json` | 4 | `linker-alignment-fill` | 24 | 44 B | Final 24 Delphi 7 code alignment gaps |
| `wave4-cmw-part1-20261215.json` | 4 | `class-metadata-witness` | 46 | 192 B | `vmtInstanceSize`, `vmtClassName`, `InitTable` |
| `wave4-cmw-part2-20261215.json` | 4 | `class-metadata-witness` | 34 | 136 B | `vmtInstanceSize`, `DMT` indices, `InitTable` |
| `wave4-cmw-part3-20261215.json` | 4 | `class-metadata-witness` | 28 | 160 B | `vmtInstanceSize`, `vmtClassName`, alignment |
| `wave4-cmw-part4-20261215.json` | 4 | `class-metadata-witness` | 47 | 188 B | `vmtInstanceSize`, `InitTable` entries |
| `wave4-cmw-part5-20261215.json` | 4 | `class-metadata-witness` | 40 | 204 B | `vmtInstanceSize`, `TXDebugLinesManager` `FieldTable`/`ClassTable` |
| `wave4-cmw-part6-20261215.json` | 4 | `class-metadata-witness` | 53 | 246 B | `vmtInstanceSize`, `vmtClassName`, `InitTable` |
| `wave4-data-misc-20261215.json` | 4 | `wave4-data-misc-witness` | 22 | 100 B | Final `DATA`/`CODE` globals (`DownMessage`, `HintWindowClass`, `OSMFrameName`, `ZHmgPoint`, `SysInit.Module`, `GlobalNameSpace`, `InitImports`, `InitResStringImports`, `TOSWOSMVectorFile` VMT slot, interface thunks) |
| `wave4-reloc-final-20261215.json` | 4 | `pe-base-relocations` | 95 | 218 B | Final `.reloc` HIGHLOW entries, block sizes & padding |
| **Total (12 `data-layers`)** | **3–4** | — | **451** | **`1,659 B`** | **Closes DRM-free `cossacks.exe` to `0 B` remaining** |

Every `data_layers` entry is validated by `decomp/toolchain/c3/data_layers.py` for schema integrity, pinned `inputs_sha256`, exact PE `.reloc` HIGHLOW presence on relocated pointers, strict `O(M log M)` zero-overlap, and **poisoned-opaque (`b ^ 0xFF`) inversion replay**.

---

## 4. The SteamStub `.bind` (`146,800 B`) Boundary

The historical Steam executable (`decomp/game/cossacks.exe`, `5,768,048 B`) differs from the official DRM-free release (`decomp/game-g/cossacks.exe`, `5,621,248 B`) **solely** by Valve's SteamStub DRM wrapper:

1. **All 9 game sections are bit-for-bit identical:** `CODE`, `DATA`, `BSS`, `.idata`, `.edata`, `.tls`, `.rdata`, `.reloc`, and `.rsrc` have identical virtual addresses, raw offsets, and raw contents in both executables.
2. **Exact `.bind` boundary (`146,800 B`):** Steam appends one extra executable section `.bind` at `VA 0x0096C000`, `Raw 0x0055C600..0x00580370` (`146,800 B`: `136,871 B` `retained_opaque` + `9,929 B` `native_assembly_translation` in the historical baseline). This section is third-party DRM wrapper code, not *Cossacks 3* game code, and is explicitly excluded from the DRM-free denominator.
3. **Exact 19-byte PE header delta:** Stripping `.bind` modifies exactly 19 bytes in the PE header:
   - `NumberOfSections`: `10 -> 9`
   - `SizeOfImage`: trimmed to the end of `.rsrc`
   - `AddressOfEntryPoint`: restored directly to the native Delphi program entry point (`RVA 0x004F1A08`, `VA 0x008F1A08`, passing the unit initialization table to `System.@InitExe`)
   - Trailing 10th section table slot (unused by the Windows PE loader): name and sizes zeroed, keeping original VA `0x56C000`, raw offset `0x55C600`, and flags `0x50000040`.
4. **Zero DRM interaction:** `.bind` is never decrypted, disassembled for gameplay, or executed. Applying the 19-byte transform and truncating at `0x0055C600` to the bit-exact Steam build yields the official DRM-free binary (`SHA-256: 60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178`).

See [`decomp/experiments/drm-free-reference-20261127/README.md`](../decomp/experiments/drm-free-reference-20261127/README.md) for the original transition proof and `verify.py`.

---

## 5. How to Run the `< 1 s` Act 1 Verifiers

Act 1 ships two inductive Git Merkle DAG verifiers that prove the frozen baseline in **under 1 second** with **< 50 MB RAM** and **zero disk caches** (compared to `~1,500 s` / `~8–11 GB` RAM for legacy full-replay `source-inventory-v10`):

> **Why `--head 345abe47733ee8dde7489d6d2354fff280fafefb`?**  
> `recovery/anchor.json` cryptographically pins `base_rev = 345abe47733ee8dde7489d6d2354fff280fafefb`. Subsequent Act 2 commits intentionally edit repository docs, `recovery/anchor.json`, and `src/`, which `git_merkle_anchor.classify_delta()` refuses in strict Act-1 delta mode. Passing `--head 345abe47733ee8dde7489d6d2354fff280fafefb` verifies the immutable Act 1 completion snapshot directly against `.git` and `decomp/game/cossacks.exe`.

### 5.1 Inductive Physical Inventory (`source-inventory-v13`, ~0.5–0.8 s)

Verifies every pinned Git OID in `recovery/anchor.json`, unpacks the 5,768,048-byte state vector, validates `decomp/game/cossacks.exe` (`SHA-256: 1a88936e...`), and confirms exact whole-image accounting (`5,621,248` source-owned bytes + `146,800` `.bind` bytes):

```powershell
python decomp/experiments/source-inventory-v13-20261214/inventory.py `
  --anchor recovery/anchor.json `
  --head 345abe47733ee8dde7489d6d2354fff280fafefb
```

Expected key fields in JSON output:
- `"binary_sha256": "1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040"`
- `"primary_metric.numerator": 5621248` (`100.000000%` of `5,621,248 B` DRM-free; `97.454945%` of `5,768,048 B` Steam)
- `"source_availability"`: `installed_pascal = 3813214`, `source_owned_data = 1808034`, `no_accepted_pascal = 146800` (`.bind` only)

### 5.2 Inductive Poisoned-Opaque Whole-EXE Builder (`delta_exe_build.py`, ~0.4–0.5 s)

Verifies the cryptographic anchor and Git Merkle delta, performs poisoned-opaque (`b ^ 0xFF`) inversion replay on delta spans, and proves exact whole-image byte identity (`5,768,048 B`, `SHA-256: 1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`):

```powershell
python decomp/toolchain/c3/delta_exe_build.py `
  --anchor recovery/anchor.json `
  --head 345abe47733ee8dde7489d6d2354fff280fafefb
```

Pass `--output .local/delta-cossacks.exe` to also write the verified executable and `.receipt.json` into `.local/`.

### 5.3 Re-Running Poisoned-Opaque Replay Over All 12 `data-layers`

To explicitly invert (`b ^ 0xFF`) and restore all `451` writes (`1,659 B`) of the 12 Wave 3–4 `data-layers` against the pre-Wave-3 anchor (`26a2357d8`, `5,619,589 B`), ensure `decomp/recovered/project-manifest/data-layers/` is materialized in the working tree (if using a sparse checkout, see note below) and run:

```powershell
git show 26a2357d8:recovery/anchor.json > .local/anchor-pre-wave3.json
python decomp/toolchain/c3/delta_exe_build.py `
  --anchor .local/anchor-pre-wave3.json `
  --head 345abe47733ee8dde7489d6d2354fff280fafefb
```

### 5.4 Verifying the DRM-Free 19-Byte Transform & Full Mixed Build

- **Verify Steam -> DRM-Free derivation (`decomp/game-g/cossacks.exe`):**
  ```powershell
  python decomp/experiments/drm-free-reference-20261127/verify.py
  ```
- **Verify code ledger integrity (`27,784` functions / `3,813,214 B`):**
  ```powershell
  python tools/recovery.py ledger --check
  ```
- **Sparse-worktree note:** Modern clones use Git sparse-checkout (`skip-worktree`) to keep `43,000+` frozen Act 1 shard/experiment files out of the everyday Act 2 working tree while retaining full Git history. Any historical shard can always be inspected read-only via `git show HEAD:<path>` or materialized on demand with `git sparse-checkout disable`.

---

## 6. Frozen Evidence Locations

| Path | Contents |
| --- | --- |
| [`recovery/anchor.json`](../recovery/anchor.json) | Final Act 1 cryptographic anchor (`5,621,248 / 5,621,248 B` DRM-free, 452 routes, 48.6 KB byte-state vector) |
| [`recovery/accepted.json`](../recovery/accepted.json) | Accepted function ledger (`27,784` verified bodies, `3,813,214 B`) |
| `decomp/recovered/project-manifest/layers/` | `1,607` verified code recovery layers (Git-tracked; sparse-checkout friendly) |
| `decomp/recovered/project-manifest/data-layers/` | `12` merge-free declarative data layers (`451` writes, `1,659 B`) |
| [`decomp/experiments/source-inventory-v13-20261214/`](../decomp/experiments/source-inventory-v13-20261214/README.md) | `< 1 s` inductive physical inventory verifier and test suite |
| [`decomp/toolchain/c3/delta_exe_build.py`](../decomp/toolchain/c3/delta_exe_build.py) | `< 0.5 s` inductive whole-EXE verifier with poisoned-opaque replay |
| [`decomp/toolchain/c3/data_layers.py`](../decomp/toolchain/c3/data_layers.py) | Merge-free declarative data-layer schema, PE reloc checker & `b ^ 0xFF` replay engine |
| [`decomp/experiments/semantic-coverage-map/`](../decomp/experiments/semantic-coverage-map/README.md) | Interactive HTML/SVG semantic byte-coverage map |
| [`docs/recovery-progress-history/`](recovery-progress-history/README.md) | Daily Act 1 recovery CSV & SVG progress history |
| [`archive/act1-history/PROGRESS.md`](../archive/act1-history/PROGRESS.md) | Complete chronological log of Act 1 milestones |
